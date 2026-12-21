using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Text.Json;
using System.Text.Json.Serialization;

namespace RuinaModStudio.Services;

internal sealed record RuleStatus(string Name, string Description, string Icon, int Cap, int StackMode, int Decay, int Duration, StatusAction? Acquire = null, StatusAction? Start = null, StatusAction? End = null, StatusAction? Hit = null, StatusAction? Expire = null)
{
	[JsonExtensionData]
	public Dictionary<string, JsonElement>? Extra { get; init; }

	internal static readonly string[] StackModes = new string[3] { "累加", "覆盖", "取较高值" };

	internal static readonly string[] Hooks = new string[5] { "获得或再次施加", "每幕开始", "每幕结束", "成功命中", "消失" };

	internal StatusAction?[] Effects()
	{
		return new StatusAction[5] { Acquire, Start, End, Hit, Expire };
	}

	internal void Validate()
	{
		bool flag = string.IsNullOrWhiteSpace(Name) || Name.Length > 64 || Description == null || Description.Length > 1000 || string.IsNullOrWhiteSpace(Icon) || Icon.Length > 128;
		if (!flag)
		{
			int cap = Cap;
			bool flag2 = ((cap < 1 || cap > 999) ? true : false);
			flag = flag2;
		}
		bool flag3 = flag;
		if (!flag3)
		{
			int cap = StackMode;
			bool flag2 = ((cap < 0 || cap > 2) ? true : false);
			flag3 = flag2;
		}
		bool flag4 = flag3;
		if (!flag4)
		{
			int cap = Decay;
			bool flag2 = ((cap < 0 || cap > 999) ? true : false);
			flag4 = flag2;
		}
		bool flag5 = flag4;
		if (!flag5)
		{
			int cap = Duration;
			bool flag2 = ((cap < 0 || cap > 999) ? true : false);
			flag5 = flag2;
		}
		if (flag5 || Effects().Any((StatusAction a) =>
		{
			bool flag6 = a != null;
			if (flag6)
			{
				int op = a.Op;
				bool flag7 = ((op < 7 || op > 18) ? true : false);
				bool flag8 = flag7;
				if (!flag8)
				{
					int value = a.Value;
					bool flag9 = ((value < 1 || value > 100) ? true : false);
					flag8 = flag9;
				}
				flag6 = flag8;
			}
			return flag6;
		}))
		{
			throw new InvalidDataException("状态名称、描述、图标或生命周期参数无效。层数上限为 1～999，衰减和持续幕数为 0～999。");
		}
	}

	internal int Combine(int old, int value)
	{
		int cap = Cap;
		return Math.Min(cap, StackMode switch
		{
			1 => value, 
			2 => Math.Max(old, value), 
			_ => old + value, 
		});
	}

	internal string Generate(string script)
	{
		string value = "BattleUnitBuf_" + script;
		string value2 = StackMode switch
		{
			1 => "amount", 
			2 => "System.Math.Max(buf.stack, amount)", 
			_ => "buf.stack + amount", 
		};
		return $"using LOR_DiceSystem;\r\npublic sealed class {value} : BattleUnitBuf\r\n{{\r\n    private int remaining;\r\n    protected override string keywordId {{ get {{ return {FlowNode.Literal(script)}; }} }}\r\n    protected override string keywordIconId {{ get {{ return {FlowNode.Literal(Icon)}; }} }}\r\n    public override string bufActivatedText {{ get {{ return {FlowNode.Literal(Name + "\u3000" + Description)}.Replace(\"{{层数}}\", stack.ToString()); }} }}\r\n    private static {value} Find(BattleUnitModel unit)\r\n    {{\r\n        foreach (BattleUnitBuf item in unit.bufListDetail.GetActivatedBufList())\r\n            if (item is {value} && !item.IsDestroyed()) return ({value})item;\r\n        return null;\r\n    }}\r\n    public static int Count(BattleUnitModel unit)\r\n    {{\r\n        var buf = Find(unit);\r\n        return buf == null ? 0 : buf.stack;\r\n    }}\r\n    public static void Remove(BattleUnitModel unit)\r\n    {{\r\n        var buf = Find(unit);\r\n        if (buf != null) buf.Destroy();\r\n    }}\r\n    public static void Apply(BattleUnitModel unit, int amount)\r\n    {{\r\n        var buf = Find(unit);\r\n        bool fresh = buf == null;\r\n        if (fresh) buf = new {value} {{ stack = 0 }};\r\n        buf.stack = System.Math.Min({Cap}, {value2});\r\n        buf.remaining = {Duration};\r\n        if (fresh) unit.bufListDetail.AddBuf(buf);\r\n        if (buf._owner != null && !buf.IsDestroyed()) buf.Acquired();\r\n    }}\r\n    private void Acquired()\r\n    {{\r\n        var owner = _owner;\r\n{Acquire?.Code()}\r\n    }}\r\n    public override void OnRoundStart()\r\n    {{\r\n        var owner = _owner;\r\n{Start?.Code()}\r\n    }}\r\n    public override void OnSuccessAttack(BattleDiceBehavior behavior)\r\n    {{\r\n        var owner = _owner;\r\n{Hit?.Code()}\r\n    }}\r\n    public override void OnRoundEnd()\r\n    {{\r\n        var owner = _owner;\r\n{End?.Code()}\r\n        stack = System.Math.Max(0, stack - {Decay});\r\n        if (stack == 0 || (remaining > 0 && --remaining == 0)) Destroy();\r\n    }}\r\n    public override void Destroy()\r\n    {{\r\n        if (IsDestroyed()) return;\r\n        var owner = _owner;\r\n        base.Destroy();\r\n        if (owner == null) return;\r\n{Expire?.Code()}\r\n    }}\r\n}}";
	}
}
