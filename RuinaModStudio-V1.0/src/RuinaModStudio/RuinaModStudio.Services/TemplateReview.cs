using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Text.RegularExpressions;
using RuinaModStudio.Models;

namespace RuinaModStudio.Services;

internal static class TemplateReview
{
	internal sealed record Recognized(string Kind, string Suffix, int Value, string Dice);

	internal static Recognized? Recognize(string source)
	{
		if (source.Length > 8192)
		{
			return null;
		}
		Match match = Regex.Match(source, "public class (?:PassiveAbility|DiceCardSelfAbility|DiceCardAbility|BattleUnitBuf)_(\\w+)");
		if (!match.Success)
		{
			return null;
		}
		string value = match.Groups[1].Value;
		if (!int.TryParse(Regex.Match(source, "(?:power = |Adder\\(\\) => |ByCard\\(|DrawCards\\(|KeywordBuf\\.Burn, )(-?\\d+)").Groups[1].Value, out var result))
		{
			result = 1;
		}
		if ((result < -999 || result > 999) ? true : false)
		{
			return null;
		}
		string text = Regex.Match(source, "BehaviourDetail\\.(Slash|Penetrate|Hit)").Groups[1].Value;
		if (text.Length == 0)
		{
			text = "Slash";
		}
		string[] array = new string[6] { "Passive · 斩击骰威力增加", "Passive · 速度骰槽增加", "Page · 使用时恢复光芒", "Page · 使用时抽牌", "Dice · 命中施加烧伤", "Buff · 幕结束时移除" };
		foreach (string text2 in array)
		{
			string item = CodeTemplateService.Generate(text2, value, result, text).Code;
			if (source.ReplaceLineEndings() == item.ReplaceLineEndings())
			{
				return new Recognized(text2, value, result, text);
			}
		}
		return null;
	}

	internal static IEnumerable<string> Inspect(ModProject? project, string category, Dictionary<string, string> fields)
	{
		if (category == "Code")
		{
			yield return "代码只会载入草稿。请先检查源码与 DLL 引用，确认可信后再自行编译。";
		}
		if (project == null)
		{
			yield return "尚未打开工程，无法检查项目依赖。";
			yield break;
		}
		if (fields.TryGetValue("Artwork", out string value) && !string.IsNullOrWhiteSpace(value))
		{
			string text = value.Trim();
			bool flag = File.Exists(ModProjectService.ProjectPath(project, text));
			if (!flag && text.IndexOfAny(new char[2] { '/', '\\' }) < 0)
			{
				string text2 = ModProjectService.ProjectPath(project, "Resource", "CombatPageArtwork", text);
				flag = File.Exists(text2) || (!Path.HasExtension(text) && File.Exists(text2 + ".png"));
			}
			if (!flag)
			{
				yield return "工程内未找到插图 " + text + "，请确认是否来自原版或其他 MOD。";
			}
		}
		if (fields.TryGetValue("Script", out string script) && !string.IsNullOrWhiteSpace(script) && !ModProjectService.ReadRules(project, out string _).Any((VisualRule rule) => rule.Script == script || rule.ClassName == script))
		{
			yield return "本工程可视化规则未匹配该效果，请核对原版索引或脚本 DLL。";
		}
		if (fields.TryGetValue("Passives", out string value2) && !string.IsNullOrWhiteSpace(value2))
		{
			yield return "核心书页含被动引用，请在写入后运行工程检查以确认来源和 ID。";
		}
	}
}
