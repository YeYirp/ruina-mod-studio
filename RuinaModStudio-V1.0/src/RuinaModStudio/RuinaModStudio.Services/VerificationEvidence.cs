using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Text.Json;
using RuinaModStudio.Models;

namespace RuinaModStudio.Services;

internal sealed record VerificationEvidence(DateTimeOffset At, string Studio, string Project, string Scope, string Level, string Environment, string Evidence, string Limitations, string Kind = "作者手动记录")
{
	internal static readonly string[] Levels = new string[7] { "L0 未实现", "L1 基础实现", "L2 自动化通过", "L3 真实 MOD 副本验证", "L4 游戏实测", "L5 完整流程及兼容性回归", "不适用" };

	internal static string Folder(ModProject mod, string? storage = null)
	{
		return Path.Combine(storage ?? UserDataFile.StudioDirectory, "Reports", "Evidence", ModProjectService.ProjectKey(mod.RootPath));
	}

	internal static string Save(ModProject mod, string scope, int level, string environment, string evidence, string limitations, string? storage = null)
	{
		if (level < 0 || level >= Levels.Length || new string[4] { scope, environment, evidence, limitations }.Any(string.IsNullOrWhiteSpace))
		{
			throw new InvalidDataException("请填写范围、环境、证据及未验证项，无需验证的项目请说明原因。");
		}
		VerificationEvidence verificationEvidence = new VerificationEvidence(DateTimeOffset.Now, "1.0.0", mod.Id, scope, Levels[level], environment, evidence, limitations);
		string text = Path.Combine(Folder(mod, storage), $"{verificationEvidence.At:yyyyMMdd-HHmmss-fff}-{Guid.NewGuid():N}.json");
		ModProjectService.WriteOutput(ModProjectService.ReportPath(mod, text), JsonSerializer.Serialize(verificationEvidence, new JsonSerializerOptions
		{
			WriteIndented = true
		}), ".json");
		return text;
	}

	internal static VerificationEvidence[] Recent(ModProject mod, string? storage = null)
	{
		string path = Folder(mod, storage);
		ModProjectService.RequireWritableDestination(path);
		if (!Directory.Exists(path))
		{
			return Array.Empty<VerificationEvidence>();
		}
		List<VerificationEvidence> list = new List<VerificationEvidence>();
		foreach (string item in Directory.EnumerateFiles(path, "*.json").OrderDescending().Take(100))
		{
			if ((File.GetAttributes(item) & FileAttributes.ReparsePoint) != 0 || new FileInfo(item).Length > 1048576)
			{
				continue;
			}
			try
			{
				VerificationEvidence verificationEvidence = JsonSerializer.Deserialize<VerificationEvidence>(File.ReadAllText(item));
				if (verificationEvidence?.Project == mod.Id)
				{
					list.Add(verificationEvidence);
				}
			}
			catch (JsonException)
			{
			}
		}
		return list.ToArray();
	}

	public override string ToString()
	{
		return $"{At:yyyy-MM-dd HH:mm}   ·   {Level}   ·   {Scope}";
	}
}
