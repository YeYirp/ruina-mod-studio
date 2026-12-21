using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Text;
using System.Text.Json;
using RuinaModStudio.Models;

namespace RuinaModStudio.Services;

internal static class CheckReport
{
	public static string Summary(IReadOnlyList<ValidationFinding> findings)
	{
		int num = Enumerable.Count(findings, (ValidationFinding f) => f.IsBlocking);
		return $"{num} 个错误 · {findings.Count - num} 个警告";
	}

	public static string Format(ValidationFinding finding)
	{
		string text = finding.File;
		int? line = finding.Line;
		if (line.HasValue)
		{
			int valueOrDefault = line.GetValueOrDefault();
			text += $" (第 {valueOrDefault} 行)";
		}
		return $"[{(finding.IsBlocking ? "错误" : "警告")}] {text}  {finding.Message}";
	}

	public static void Export(ModProject project, IReadOnlyList<ValidationFinding> findings, string path)
	{
		path = ModProjectService.ReportPath(project, path);
		if (Path.GetExtension(path).Equals(".json", StringComparison.OrdinalIgnoreCase))
		{
			int num = Enumerable.Count(findings, (ValidationFinding f) => f.IsBlocking);
			var value = new
			{
				schemaVersion = 1,
				application = "RuinaModStudio",
				version = "1.0.0",
				project = new
				{
					Title = project.Title,
					Id = project.Id,
					rootPath = project.RootPath
				},
				summary = new
				{
					total = findings.Count,
					blocking = num,
					warnings = findings.Count - num
				},
				findings = findings.Select((ValidationFinding f) => new
				{
					severity = f.Severity,
					message = f.Message,
					file = f.File,
					line = f.Line
				})
			};
			ModProjectService.WriteOutput(path, JsonSerializer.Serialize(value, new JsonSerializerOptions
			{
				WriteIndented = true
			}), ".json");
			return;
		}
		StringBuilder stringBuilder = new StringBuilder("# Library of Ruina Mod Studio · 项目检查报告\n\n");
		StringBuilder.AppendInterpolatedStringHandler handler = new StringBuilder.AppendInterpolatedStringHandler(8, 2, stringBuilder);
		handler.AppendLiteral("- 项目 ");
		handler.AppendFormatted(project.Title);
		handler.AppendLiteral(" (");
		handler.AppendFormatted(project.Id);
		handler.AppendLiteral(")");
		StringBuilder stringBuilder2 = stringBuilder.AppendLine(ref handler);
		StringBuilder.AppendInterpolatedStringHandler handler2 = new StringBuilder.AppendInterpolatedStringHandler(7, 1, stringBuilder2);
		handler2.AppendLiteral("- 检查时间 ");
		handler2.AppendFormatted(DateTimeOffset.Now, "yyyy-MM-dd HH:mm:ss zzz");
		StringBuilder stringBuilder3 = stringBuilder2.AppendLine(ref handler2);
		StringBuilder stringBuilder4 = stringBuilder3;
		StringBuilder.AppendInterpolatedStringHandler handler3 = new StringBuilder.AppendInterpolatedStringHandler(2, 1, stringBuilder3);
		handler3.AppendLiteral("- ");
		handler3.AppendFormatted(Summary(findings));
		StringBuilder stringBuilder5 = stringBuilder4.AppendLine(ref handler3).AppendLine("\n## 检查结果\n");
		if (findings.Count == 0)
		{
			stringBuilder5.AppendLine("未发现静态检查问题。");
		}
		foreach (ValidationFinding finding in findings)
		{
			stringBuilder3 = stringBuilder5;
			StringBuilder stringBuilder6 = stringBuilder3;
			handler = new StringBuilder.AppendInterpolatedStringHandler(2, 1, stringBuilder3);
			handler.AppendLiteral("- ");
			handler.AppendFormatted(Format(finding));
			stringBuilder6.AppendLine(ref handler);
		}
		stringBuilder5.AppendLine("\n请在游戏中继续验证 DLL 加载及实际效果。");
		ModProjectService.WriteOutput(path, stringBuilder5.ToString(), ".md");
	}
}
