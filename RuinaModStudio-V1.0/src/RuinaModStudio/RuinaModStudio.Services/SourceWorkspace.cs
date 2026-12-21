using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Text;
using System.Text.RegularExpressions;
using RuinaModStudio.Models;

namespace RuinaModStudio.Services;

internal static class SourceWorkspace
{
	internal sealed record Frame(string Path, int Line, string Summary)
	{
		public override string ToString()
		{
			return $"{Path}   ·   第 {Line} 行    {Summary}";
		}
	}

	internal static string ReferenceFile(ModProject project)
	{
		return ModProjectService.ProjectPath(project, "Code", "StudioReferences.txt");
	}

	internal static string Dependency(ModProject project, string name)
	{
		if (string.IsNullOrWhiteSpace(name) || name.Length > 255 || name.IndexOfAny(new char[5] { '/', '\\', ':', '\n', '\r' }) >= 0 || !name.EndsWith(".dll", StringComparison.OrdinalIgnoreCase) || name.Equals(OfflineCompiler.DllName(project), StringComparison.OrdinalIgnoreCase))
		{
			throw new InvalidDataException("引用必须是 Assemblies 下的其他 DLL 文件名。");
		}
		return ModProjectService.ProjectPath(project, "Assemblies", name);
	}

	internal static string[] ProjectReferences(ModProject project)
	{
		string[] source = new string[3]
		{
			"0Harmony.dll",
			"BaseMod.dll",
			ModProjectService.RuleAssemblyName(project)
		};
		string text = ReferenceFile(project);
		if (!File.Exists(text))
		{
			return source.Select((string name) => Dependency(project, name)).Where(File.Exists).ToArray();
		}
		if (new FileInfo(text).Length > 65536)
		{
			throw new InvalidDataException("引用配置超过 64 KiB。");
		}
		return (from name in File.ReadAllLines(text)
			where !string.IsNullOrWhiteSpace(name)
			select Dependency(project, name.Trim())).Distinct(StringComparer.OrdinalIgnoreCase).ToArray();
	}

	internal static Frame[] Trace(ModProject project, string stack)
	{
		if (stack.Length > 65536)
		{
			throw new InvalidDataException("请将调用堆栈控制在 64 KiB 以内。");
		}
		List<Frame> list = new List<Frame>();
		Dictionary<string, string> dictionary = OfflineCompiler.Sources(project);
		Regex regex = new Regex("(?<file>[\\w.\\- ]{1,255}\\.cs)\\s*(?::\\s*(?:line\\s*|行\\s*)?|\\()(?<line>[0-9]+)", RegexOptions.IgnoreCase, TimeSpan.FromMilliseconds(250L));
		string[] array = stack.ReplaceLineEndings("\n").Split('\n');
		foreach (string input in array)
		{
			Match match = regex.Match(input);
			if (!match.Success || !int.TryParse(match.Groups["line"].Value, out var result) || result <= 0)
			{
				continue;
			}
			string value = match.Groups["file"].Value.Trim();
			foreach (var (path, text3) in dictionary)
			{
				if (Path.GetFileName(path).Equals(value, StringComparison.OrdinalIgnoreCase))
				{
					string text4 = text3.ReplaceLineEndings("\n").Split('\n').ElementAtOrDefault(result - 1);
					if (text4 != null)
					{
						list.Add(new Frame(path, result, text4.Trim()));
					}
					if (list.Count == 100)
					{
						return list.ToArray();
					}
				}
			}
		}
		return list.ToArray();
	}

	internal static string Preview(string before, string after)
	{
		if (before == after)
		{
			return "没有变化。";
		}
		string[] array = before.ReplaceLineEndings("\n").Split('\n');
		string[] array2 = after.ReplaceLineEndings("\n").Split('\n');
		StringBuilder stringBuilder = new StringBuilder();
		for (int i = 0; i < Math.Max(array.Length, array2.Length); i++)
		{
			string text = array.ElementAtOrDefault(i);
			string text2 = array2.ElementAtOrDefault(i);
			if (!(text == text2))
			{
				if (text != null)
				{
					StringBuilder stringBuilder2 = stringBuilder;
					StringBuilder stringBuilder3 = stringBuilder2;
					StringBuilder.AppendInterpolatedStringHandler handler = new StringBuilder.AppendInterpolatedStringHandler(6, 2, stringBuilder2);
					handler.AppendLiteral("− ");
					handler.AppendFormatted(i + 1);
					handler.AppendLiteral("    ");
					handler.AppendFormatted(text);
					stringBuilder3.AppendLine(ref handler);
				}
				if (text2 != null)
				{
					StringBuilder stringBuilder2 = stringBuilder;
					StringBuilder stringBuilder4 = stringBuilder2;
					StringBuilder.AppendInterpolatedStringHandler handler = new StringBuilder.AppendInterpolatedStringHandler(6, 2, stringBuilder2);
					handler.AppendLiteral("+ ");
					handler.AppendFormatted(i + 1);
					handler.AppendLiteral("    ");
					handler.AppendFormatted(text2);
					stringBuilder4.AppendLine(ref handler);
				}
				if (stringBuilder.Length > 32000)
				{
					stringBuilder.AppendLine("…预览已截断");
					break;
				}
			}
		}
		if (stringBuilder.Length != 0)
		{
			return stringBuilder.ToString();
		}
		return "仅换行符发生变化。";
	}
}
