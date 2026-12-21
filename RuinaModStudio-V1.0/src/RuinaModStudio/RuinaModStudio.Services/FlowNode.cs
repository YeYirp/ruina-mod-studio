using System;
using System.Collections.Generic;
using System.Globalization;
using System.IO;
using System.Linq;
using System.Text.Json;
using System.Text.Json.Serialization;
using System.Text.RegularExpressions;

namespace RuinaModStudio.Services;

internal sealed record FlowNode(int Op, int Value, FlowNode[]? Yes = null, FlowNode[]? No = null, string Note = "", string Arg = "", string Group = "", bool Fold = false, bool Breakpoint = false, int X = -1, int Y = -1)
{
	[JsonExtensionData]
	public Dictionary<string, JsonElement>? Extra { get; init; }

	internal bool Branch => IsBranch(Op);

	internal bool UsesStatus
	{
		get
		{
			int op = Op;
			if (op >= 19)
			{
				return op <= 21;
			}
			return false;
		}
	}

	internal bool NeedsText
	{
		get
		{
			bool flag = UsesStatus;
			if (!flag)
			{
				bool flag2;
				switch (Op)
				{
				case 27:
				case 28:
				case 29:
				case 30:
				case 32:
				case 33:
				case 35:
				case 44:
					flag2 = true;
					break;
				default:
					flag2 = false;
					break;
				}
				flag = flag2;
			}
			return flag;
		}
	}

	internal bool UsesValue
	{
		get
		{
			bool flag;
			switch (Op)
			{
			case 21:
			case 24:
			case 27:
			case 30:
			case 32:
			case 35:
			case 40:
			case 41:
			case 42:
			case 43:
			case 44:
			case 45:
				flag = true;
				break;
			default:
				flag = false;
				break;
			}
			return !flag;
		}
	}

	internal int Maximum
	{
		get
		{
			switch (Op)
			{
			case 28:
				return 5;
			case 31:
			case 34:
				return 3;
			case 38:
				return Targets.Length;
			default:
				return 100;
			}
		}
	}

	internal string Label
	{
		get
		{
			string obj = Titles[Op];
			string? text;
			if (Op == 32)
			{
				text = "";
			}
			else
			{
				text = (NeedsText ? (" " + Arg) : "");
			}
			string? text2 = text;
			string? text3;
			if (Op == 38)
			{
				text3 = " " + Targets[Value - 1];
			}
			else if (Op == 34)
			{
				text3 = " " + Results[Value - 1];
			}
			else
			{
				text3 = (UsesValue ? (" " + Value) : "");
			}
			return obj + text2 + text3;
		}
	}

	internal static readonly string[] Titles = new string[46]
	{
		"体力低于 %", "命中概率 %", "计数至少", "当前阶段为", "增加计数", "消耗计数", "进入阶段", "恢复体力", "抽取书页", "恢复光芒",
		"强壮", "忍耐", "迅捷", "守护", "虚弱", "流血", "烧伤", "脆弱", "麻痹", "施加自定义状态",
		"自定义状态层数至少", "清除自定义状态", "计数乘以", "计数整除", "计数清零", "自身锁血下限", "自身死亡复活", "更换外观", "召唤同阵营敌人", "更换临时牌组并抽牌",
		"切换特殊地图", "敌方音乐序号", "自定义 C#", "气泡台词（秒）", "结束判定", "添加个人 E.G.O", "本骰威力增加", "体力至少 %", "切换后续目标", "恢复混乱抗性",
		"随机获得异想体书页", "解除自身锁血", "还原自身牌组", "还原外观", "变身为 E.G.O 外观", "结束本次触发"
	};

	private static readonly string[] Keywords = new string[9] { "Strength", "Endurance", "Quickness", "Protection", "Weak", "Bleeding", "Burn", "Vulnerable", "Paralysis" };

	internal static readonly string[] Targets = new string[4] { "自身", "本次攻击目标", "首位存活对手", "首位其他友方" };

	internal static readonly string[] Results = new string[3] { "恢复正常判定", "司书胜利", "司书失败" };

	internal const int CodeOp = 32;

	internal static bool IsBranch(int op)
	{
		if (op < 4 || op == 20 || op == 37)
		{
			return true;
		}
		return false;
	}

	internal static bool IsMechanism(int op)
	{
		switch (op)
		{
		case 3:
		case 6:
		case 25:
		case 26:
		case 27:
		case 28:
		case 29:
		case 30:
		case 31:
		case 33:
		case 34:
		case 41:
		case 42:
		case 43:
		case 44:
			return true;
		default:
			return false;
		}
	}

	internal static bool Persistent(int op)
	{
		switch (op)
		{
		case 2:
		case 3:
		case 4:
		case 5:
		case 6:
		case 22:
		case 23:
		case 24:
		case 25:
		case 26:
		case 34:
		case 41:
			return true;
		default:
			return false;
		}
	}

	internal static string Literal(string s)
	{
		return JsonSerializer.Serialize(s);
	}

	internal static IEnumerable<FlowNode> Flatten(IEnumerable<FlowNode> nodes)
	{
		foreach (FlowNode n in nodes)
		{
			yield return n;
			foreach (FlowNode item in Flatten(n.Yes ?? Array.Empty<FlowNode>()))
			{
				yield return item;
			}
			foreach (FlowNode item2 in Flatten(n.No ?? Array.Empty<FlowNode>()))
			{
				yield return item2;
			}
		}
	}

	private static string Id(string arg)
	{
		string[] array = arg.Trim().Split(':');
		if (array.Length > 2 || (array.Length == 2 && string.IsNullOrWhiteSpace(array[0])) || !int.TryParse(array[^1], out var result) || result <= 0)
		{
			throw new InvalidDataException("编号应为正整数，跨包使用 包名:编号。");
		}
		return "new LorId(" + ((array.Length == 2) ? (Literal(array[0]) + ", ") : "") + result + ")";
	}

	internal static FlowNode[] Read(string? program, bool page)
	{
		if (string.IsNullOrWhiteSpace(program))
		{
			return Array.Empty<FlowNode>();
		}
		if (program.Length > 64000)
		{
			throw new InvalidDataException("节点文件超限。");
		}
		FlowNode[] array;
		try
		{
			array = JsonSerializer.Deserialize<FlowNode[]>(program) ?? throw new InvalidDataException("节点格式错误。");
		}
		catch (JsonException ex)
		{
			throw new InvalidDataException("无法读取节点。" + ex.Message, ex);
		}
		int count = 0;
		Check(array, 1);
		return array;
		void Check(IEnumerable<FlowNode> nodes, int depth)
		{
			foreach (FlowNode node in nodes)
			{
				bool flag = node == null || ++count > 96 || depth > 8 || node.Op < 0 || node.Op >= Titles.Length || node.Value < 1 || node.Value > node.Maximum || node.Note == null || node.Note.Length > 160 || node.Arg == null || node.Arg.Length > ((node.Op == 32) ? 8192 : 500) || node.Group == null || node.Group.Length > 50;
				int x;
				if (!flag)
				{
					x = node.X;
					bool flag2 = ((x < -1 || x > 30000) ? true : false);
					flag = flag2;
				}
				bool flag3 = flag;
				if (!flag3)
				{
					x = node.Y;
					bool flag2 = ((x < -1 || x > 30000) ? true : false);
					flag3 = flag2;
				}
				if (flag3)
				{
					throw new InvalidDataException("节点需在 96 个、8 层内，请检查数值、参数及备注。");
				}
				if (page && Persistent(node.Op))
				{
					throw new InvalidDataException("计数、阶段、锁血、复活和结束判定仅支持被动。");
				}
				if (node.NeedsText && string.IsNullOrWhiteSpace(node.Arg))
				{
					throw new InvalidDataException(Titles[node.Op] + " 需要填写参数。");
				}
				if (node.UsesStatus && !Regex.IsMatch(node.Arg, "\\A[A-Za-z][A-Za-z0-9_]{0,63}\\z"))
				{
					throw new InvalidDataException("状态标识无效。");
				}
				x = node.Op;
				if ((x == 28 || x == 35) ? true : false)
				{
					Id(node.Arg);
				}
				if (node.Op == 29)
				{
					string[] array2 = node.Arg.Split(',');
					if (array2.Length > 30)
					{
						throw new InvalidDataException("临时牌组最多填入 30 张书页。");
					}
					string[] array3 = array2;
					for (x = 0; x < array3.Length; x++)
					{
						Id(array3[x]);
					}
				}
				if (!node.Branch)
				{
					FlowNode[]? yes = node.Yes;
					if (yes == null || yes.Length == 0)
					{
						FlowNode[]? no = node.No;
						if (no == null || no.Length == 0)
						{
							continue;
						}
					}
					throw new InvalidDataException("动作下不能嵌套分支。");
				}
				if ((node.Yes?.Length ?? 0) + (node.No?.Length ?? 0) == 0)
				{
					throw new InvalidDataException("请在分支下至少添加一个节点。");
				}
				Check(node.Yes ?? Array.Empty<FlowNode>(), depth + 1);
				Check(node.No ?? Array.Empty<FlowNode>(), depth + 1);
			}
		}
	}

	internal static string Describe(FlowNode[] nodes)
	{
		return string.Join("，", nodes.Select((FlowNode n) =>
		{
			if (!n.Branch)
			{
				return n.Label;
			}
			string text = $"若{n.Label}（{Describe(n.Yes ?? Array.Empty<FlowNode>())}）";
			FlowNode[]? no = n.No;
			return text + ((no != null && no.Length != 0) ? ("，否则（" + Describe(n.No) + "）") : "");
		}));
	}

	internal static string Select(int mode, string attack)
	{
		return mode switch
		{
			0 => "owner", 
			1 => attack, 
			2 => "BattleObjectManager.instance.GetAliveList_opponent(owner.faction).Find(u => u != null)", 
			_ => "BattleObjectManager.instance.GetAliveList(owner.faction).Find(u => u != owner)", 
		};
	}

	internal static IEnumerable<string> Code(FlowNode[] nodes, string indent = "        ", string unit = "owner", string attack = "null")
	{
		foreach (FlowNode n in nodes)
		{
			string text = n.Value.ToString(CultureInfo.InvariantCulture);
			string text2 = Literal(n.Arg);
			string text3;
			switch (n.Op)
			{
			case 0:
				text3 = $"{unit}.hp * 100f < {unit}.MaxHp * {text}f";
				break;
			case 1:
				text3 = "UnityEngine.Random.Range(0, 100) < " + text;
				break;
			case 2:
				text3 = "counter >= " + text;
				break;
			case 3:
				text3 = "phase == " + text;
				break;
			case 4:
				text3 = "counter = System.Math.Min(999, counter + " + text + ")";
				break;
			case 5:
				text3 = "counter = System.Math.Max(0, counter - " + text + ")";
				break;
			case 6:
				text3 = "phase = " + text;
				break;
			case 7:
				text3 = unit + ".RecoverHP(" + text + ")";
				break;
			case 8:
				text3 = unit + ".allyCardDetail.DrawCards(" + text + ")";
				break;
			case 9:
				text3 = unit + ".cardSlotDetail.RecoverPlayPointByCard(" + text + ")";
				break;
			case 10:
			case 11:
			case 12:
			case 13:
			case 14:
			case 15:
			case 16:
			case 17:
			case 18:
				text3 = $"{unit}.bufListDetail.AddKeywordBufThisRoundByEtc(KeywordBuf.{Keywords[n.Op - 10]}, {text}, owner)";
				break;
			case 19:
				text3 = $"BattleUnitBuf_{n.Arg}.Apply({unit}, {text})";
				break;
			case 20:
				text3 = $"BattleUnitBuf_{n.Arg}.Count({unit}) >= {text}";
				break;
			case 21:
				text3 = $"BattleUnitBuf_{n.Arg}.Remove({unit})";
				break;
			case 22:
				text3 = "counter = System.Math.Min(999, counter * " + text + ")";
				break;
			case 23:
				text3 = "counter /= " + text;
				break;
			case 24:
				text3 = "counter = 0";
				break;
			case 25:
				text3 = "hpFloor = " + text;
				break;
			case 26:
				text3 = "owner.Revive(" + text + ")";
				break;
			case 27:
				text3 = unit + ".view.ChangeSkin(" + text2 + ")";
				break;
			case 28:
				text3 = $"if (!BattleObjectManager.instance.GetAliveList(owner.faction).Exists(u => u.index == {n.Value - 1})) Singleton<StageController>.Instance.AddNewUnit(owner.faction, {Id(n.Arg)}, {n.Value - 1}, -1)";
				break;
			case 29:
				text3 = $"{unit}.ChangeTemporaryDeck(new System.Collections.Generic.List<LorId> {{ {string.Join(", ", n.Arg.Split(',').Select(Id))} }}, {text})";
				break;
			case 30:
				text3 = "SingletonBehavior<BattleSceneRoot>.Instance.ChangeToSpecialMap(" + text2 + ", true, true)";
				break;
			case 31:
				text3 = $"SingletonBehavior<BattleSoundManager>.Instance.ChangeEnemyTheme({n.Value - 1})";
				break;
			case 32:
				text3 = "{\n" + n.Arg + "\n" + indent + "}";
				break;
			case 33:
				text3 = $"{unit}.view.dialogUI.TurnOnDialog({text2}, {text}f)";
				break;
			case 34:
				text3 = $"result = {n.Value - 1}";
				break;
			case 35:
				text3 = unit + ".personalEgoDetail.AddCard(" + Id(n.Arg) + ")";
				break;
			case 36:
				text3 = "behavior.ApplyDiceStatBonus(new DiceStatBonus { power = " + text + " })";
				break;
			case 37:
				text3 = $"{unit}.hp * 100f >= {unit}.MaxHp * {text}f";
				break;
			case 38:
				text3 = $"{unit} = {Select(n.Value - 1, attack)}; if ({unit} == null) return";
				break;
			case 39:
				text3 = unit + ".breakDetail.RecoverBreak(" + text + ")";
				break;
			case 40:
				text3 = unit + ".emotionDetail.PickRandomEmotionCard()";
				break;
			case 41:
				text3 = "hpFloor = 0";
				break;
			case 42:
				text3 = "owner.ReturnToOriginalDeck()";
				break;
			case 43:
				text3 = unit + ".view.ResetSkin()";
				break;
			case 44:
				text3 = unit + ".view.ChangeEgoSkin(" + text2 + ", false)";
				break;
			case 45:
				text3 = "return";
				break;
			default:
				throw new InvalidDataException("不支持的节点。");
			}
			string text4 = text3;
			if (!n.Branch)
			{
				yield return indent + text4 + ((n.Op == 32) ? "" : ";");
				continue;
			}
			yield return indent + "if (" + text4 + ") {";
			foreach (string item in Code(n.Yes ?? Array.Empty<FlowNode>(), indent + "    ", unit, attack))
			{
				yield return item;
			}
			FlowNode[]? no = n.No;
			if (no != null && no.Length != 0)
			{
				yield return indent + "} else {";
				foreach (string item2 in Code(n.No, indent + "    ", unit, attack))
				{
					yield return item2;
				}
			}
			yield return indent + "}";
		}
	}
}
