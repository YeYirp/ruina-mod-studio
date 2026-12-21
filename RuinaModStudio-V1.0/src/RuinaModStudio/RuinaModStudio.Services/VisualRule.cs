using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Text.Json;
using System.Text.Json.Serialization;
using System.Text.RegularExpressions;

namespace RuinaModStudio.Services;

internal sealed record VisualRule(string Script, int Trigger, int HpBelow, int Limit, int Strength, int Heal, int Draw, int Light, string? Flow = null, RuleStatus? Status = null, int Chance = 100, int Target = 0)
{
	[JsonExtensionData]
	public Dictionary<string, JsonElement>? Extra { get; init; }

	internal bool IsPage => Trigger == 5;

	internal bool IsDice
	{
		get
		{
			int trigger = Trigger;
			if (trigger == 6 || trigger == 9)
			{
				return true;
			}
			return false;
		}
	}

	internal bool Transient
	{
		get
		{
			if (!IsPage)
			{
				return IsDice;
			}
			return true;
		}
	}

	internal string ClassName
	{
		get
		{
			string text;
			if (Status != null)
			{
				text = "BattleUnitBuf_";
			}
			else if (IsDice)
			{
				text = "DiceCardAbility_";
			}
			else
			{
				text = (IsPage ? "DiceCardSelfAbility_" : "PassiveAbility_");
			}
			return text + Script;
		}
	}

	internal bool HasCode => FlowNode.Flatten(Nodes()).Any((FlowNode n) => n.Op == 32);

	internal static readonly string[] Labels = new string[10] { "拼点胜利", "拼点失败", "成功命中", "每幕开始", "每幕结束", "使用书页", "骰子命中", "波次开始", "死亡时", "骰子投掷前" };

	internal static readonly string[] Hooks = new string[10] { "OnWinParrying(BattleDiceBehavior behavior)", "OnLoseParrying(BattleDiceBehavior behavior)", "OnSucceedAttack(BattleDiceBehavior behavior)", "OnRoundStart()", "OnRoundEnd()", "OnUseCard()", "OnSucceedAttack()", "OnWaveStart()", "OnDie()", "BeforeRollDice()" };

	internal static bool HasAttack(int trigger)
	{
		switch (trigger)
		{
		case 0:
		case 1:
		case 2:
		case 5:
		case 6:
		case 9:
			return true;
		default:
			return false;
		}
	}

	internal FlowNode[] Nodes()
	{
		return FlowNode.Read(Flow, Transient);
	}

	public void Validate()
	{
		if (Script == null || !Regex.IsMatch(Script, "\\A[A-Za-z][A-Za-z0-9_]{0,63}\\z"))
		{
			throw new InvalidDataException("请用英文字母开头，标识只允许英文、数字和下划线，最多 64 位。");
		}
		int chance = Chance;
		bool flag = ((chance < 0 || chance > 100) ? true : false);
		bool flag2 = flag;
		if (!flag2)
		{
			int target = Target;
			bool flag3 = ((target < 0 || target > 3) ? true : false);
			flag2 = flag3;
		}
		bool flag4 = flag2 || Trigger < 0 || Trigger >= Labels.Length;
		if (!flag4)
		{
			int target = HpBelow;
			bool flag3 = ((target < 0 || target > 100) ? true : false);
			flag4 = flag3;
		}
		bool flag5 = flag4;
		if (!flag5)
		{
			int target = Limit;
			bool flag3 = ((target < 0 || target > 99) ? true : false);
			flag5 = flag3;
		}
		if (flag5 || new int[4] { Strength, Heal, Draw, Light }.Any((int n) => n < 0 || n > 99))
		{
			throw new InvalidDataException("效果参数超出允许范围。");
		}
		if (Status != null)
		{
			Status.Validate();
			if (Flow != null || Limit + Strength + Heal + Draw + Light + Trigger + HpBelow + Target != 0 || Chance != 100)
			{
				throw new InvalidDataException("状态定义不能混入普通规则。");
			}
			return;
		}
		if (Transient && Limit != 0)
		{
			throw new InvalidDataException("每幕次数限制只适用于被动。");
		}
		FlowNode[] array = Nodes();
		if (array.Length == 0 && Strength + Heal + Draw + Light == 0)
		{
			throw new InvalidDataException("请至少设置一项效果。");
		}
		FlowNode[] source = FlowNode.Flatten(array).ToArray();
		if (!HasAttack(Trigger) && (Target == 1 || source.Any((FlowNode n) => n.Op == 38 && n.Value == 2)))
		{
			throw new InvalidDataException("该触发时机没有攻击目标。");
		}
		if (Trigger != 8 && source.Any((FlowNode n) => n.Op == 26))
		{
			throw new InvalidDataException("复活节点仅在「死亡时」触发。");
		}
		if (Trigger == 9 || !source.Any((FlowNode n) => n.Op == 36))
		{
			return;
		}
		throw new InvalidDataException("本骰威力增加仅在「骰子投掷前」触发。");
	}

	internal string Describe()
	{
		Validate();
		if (Status != null)
		{
			return Status.Name + "\u3000" + Status.Description;
		}
		List<string> list = new List<string>();
		if (Strength > 0)
		{
			list.Add($"本幕获得 {Strength} 层强壮");
		}
		if (Heal > 0)
		{
			list.Add($"恢复 {Heal} 点体力");
		}
		if (Draw > 0)
		{
			list.Add($"抽取 {Draw} 张书页");
		}
		if (Light > 0)
		{
			list.Add($"恢复 {Light} 点光芒");
		}
		FlowNode[] array = Nodes();
		if (array != null && array.Length > 0)
		{
			list.Add(FlowNode.Describe(array));
		}
		return "【" + Labels[Trigger] + "】" + ((HpBelow > 0) ? $"若自身体力低于 {HpBelow}%，" : "") + ((Chance == 100) ? "" : $"以 {Chance}% 的概率，") + "对" + FlowNode.Targets[Target] + "，" + string.Join("，", list) + "。" + ((Limit > 0) ? $"每幕最多触发 {Limit} 次。" : "");
	}

	public string Simulate(int health, int maximum, int events)
	{
		return new RuleSimulation(this, Array.Empty<VisualRule>(), new RuleScenario(health, maximum, events)).Trace();
	}

	internal string Generate()
	{
		string s = Describe();
		if (Status != null)
		{
			return Status.Generate(Script);
		}
		FlowNode[] nodes = Nodes();
		FlowNode[] source = FlowNode.Flatten(nodes).ToArray();
		List<string> list = new List<string>
		{
			"using LOR_DiceSystem;",
			"public sealed class " + ClassName + " : " + (IsDice ? "DiceCardAbilityBase" : (IsPage ? "DiceCardSelfAbilityBase" : "PassiveAbilityBase")),
			"{",
			"    public static string Desc = " + FlowNode.Literal(s) + ";"
		};
		if (Flow != null && !Transient)
		{
			list.Add("    private int counter, phase = 1;");
		}
		if (source.Any((FlowNode n) =>
		{
			int op = n.Op;
			return (op == 25 || op == 41) ? true : false;
		}))
		{
			list.Add("    private int hpFloor; public override int GetMinHp() { return hpFloor; }");
		}
		if (source.Any((FlowNode n) => n.Op == 34))
		{
			list.Add("    private int result; public override void OnCheckEndBattle(ref bool librarianExists, ref bool enemyExists) { if (result == 0) return; librarianExists = result == 1; enemyExists = result == 2; }");
		}
		if (Limit > 0)
		{
			list.Add("    private int uses;");
			if (Trigger != 3)
			{
				list.Add("    public override void OnRoundStart() { uses = 0; }");
			}
		}
		list.Add("    public override void " + Hooks[Trigger]);
		list.Add("    {");
		if (Limit > 0 && Trigger == 3)
		{
			list.Add("        uses = 0;");
		}
		if (Limit > 0)
		{
			list.Add($"        if (uses >= {Limit}) return;");
		}
		if (HpBelow > 0)
		{
			list.Add($"        if (owner.hp * 100f >= owner.MaxHp * {HpBelow}f) return;");
		}
		string attack = (Transient ? "(card == null ? null : card.target)" : "(behavior == null || behavior.card == null ? null : behavior.card.target)");
		list.Add("        BattleUnitModel unit = " + FlowNode.Select(Target, attack) + ";");
		list.Add("        if (unit == null) return;");
		if (Chance < 100)
		{
			list.Add($"        if (UnityEngine.Random.Range(0, 100) >= {Chance}) return;");
		}
		if (Limit > 0)
		{
			list.Add("        uses++;");
		}
		if (Strength > 0)
		{
			list.Add($"        unit.bufListDetail.AddKeywordBufThisRoundByEtc(KeywordBuf.Strength, {Strength}, owner);");
		}
		if (Heal > 0)
		{
			list.Add($"        unit.RecoverHP({Heal});");
		}
		if (Draw > 0)
		{
			list.Add($"        unit.allyCardDetail.DrawCards({Draw});");
		}
		if (Light > 0)
		{
			list.Add($"        unit.cardSlotDetail.RecoverPlayPointByCard({Light});");
		}
		list.AddRange(FlowNode.Code(nodes, "        ", "unit", attack));
		list.Add("    }");
		list.Add("}");
		return string.Join(Environment.NewLine, list);
	}
}
