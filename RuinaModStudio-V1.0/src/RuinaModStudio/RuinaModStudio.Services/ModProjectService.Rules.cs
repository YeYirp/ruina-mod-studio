using System;
using System.Collections.Generic;
using System.Globalization;
using System.IO;
using System.IO.Compression;
using System.Linq;
using System.Reflection.Metadata;
using System.Reflection.PortableExecutable;
using System.Runtime.InteropServices;
using System.Security.Cryptography;
using System.Text;
using System.Text.Json;
using System.Text.Json.Nodes;
using System.Text.RegularExpressions;
using System.Threading;
using System.Threading.Tasks;
using System.Xml;
using System.Xml.Linq;
using RuinaModStudio.Models;
using RuinaModStudio.StageReview;
using SkiaSharp;

namespace RuinaModStudio.Services;
public sealed partial class ModProjectService
{
	internal void ApplySourceChanges(ModProject project, IReadOnlyList<SourceChange> changes)
	{
		EditBatch editBatch = new EditBatch(this, project, "重命名 C# 符号");
		foreach (SourceChange change in changes)
		{
			string text = ProjectPath(project, change.File);
			if (!text.EndsWith(".cs", StringComparison.OrdinalIgnoreCase) || !text.StartsWith(ProjectPath(project, "Code") + Path.DirectorySeparatorChar, StringComparison.OrdinalIgnoreCase))
			{
				throw new InvalidDataException("只能修改工程 Code 下的 C# 文件。");
			}
			using StreamReader streamReader = new StreamReader(text, new UTF8Encoding(encoderShouldEmitUTF8Identifier: false, throwOnInvalidBytes: true), detectEncodingFromByteOrderMarks: true);
			if (streamReader.ReadToEnd() != change.Before)
			{
				throw new IOException("预览后已改变，请重新分析 " + change.File);
			}
			editBatch.Text(text, change.After, change.Before, streamReader.CurrentEncoding);
		}
		editBatch.Commit();
	}

	internal void SaveCompilerReferences(ModProject project, string[] names, string? original)
	{
		string path = SourceWorkspace.ReferenceFile(project);
		if (original == null && File.Exists(path))
		{
			throw new IOException("引用配置已创建，请重新打开。");
		}
		foreach (string name in names)
		{
			SourceWorkspace.Dependency(project, name);
		}
		EditBatch editBatch = new EditBatch(this, project, "设置 C# 引用");
		editBatch.Text(path, string.Join("\n", names.Distinct(StringComparer.OrdinalIgnoreCase)), original, new UTF8Encoding(encoderShouldEmitUTF8Identifier: false, throwOnInvalidBytes: true));
		editBatch.Commit();
	}

	internal static string RuleAssemblyName(ModProject mod)
	{
		return "StudioRules_" + Convert.ToHexString(SHA256.HashData(Encoding.UTF8.GetBytes(mod.Id))).Substring(0, 12) + ".dll";
	}

	internal static string RuleStamp(ModProject mod)
	{
		return ProjectPath(mod, "Code", "VisualRules.build");
	}

	internal static string RuleHash(ModProject mod)
	{
		return Hash(RuleFile(mod)) + " " + Hash(ProjectPath(mod, "Assemblies", RuleAssemblyName(mod)));
		static string Hash(string path)
		{
			using FileStream source = File.OpenRead(path);
			return Convert.ToHexString(SHA256.HashData(source));
		}
	}

	internal static string RuleFile(ModProject mod)
	{
		return ProjectPath(mod, "Code", "VisualRules.json");
	}

	internal static List<VisualRule> ReadRules(ModProject mod, out string? text)
	{
		string path = RuleFile(mod);
		text = (File.Exists(path) ? File.ReadAllText(path) : null);
		List<VisualRule>? obj = ((text == null) ? new List<VisualRule>() : (JsonSerializer.Deserialize<List<VisualRule>>(text) ?? new List<VisualRule>()));
		ValidateRules(obj);
		return obj;
	}

	internal static void ValidateRules(IReadOnlyCollection<VisualRule> rules)
	{
		if (rules.Count > 512 || rules.Any((VisualRule x) => (object)x == null))
		{
			throw new InvalidDataException("规则文件超限或损坏。");
		}
		foreach (VisualRule rule in rules)
		{
			rule.Validate();
		}
		IGrouping<string, VisualRule> grouping = rules.GroupBy((VisualRule r) => r.Script, StringComparer.OrdinalIgnoreCase).FirstOrDefault((IGrouping<string, VisualRule> g) => g.Count() > 1);
		if (grouping != null)
		{
			throw new InvalidDataException("规则或状态标识冲突\u3000" + grouping.Key);
		}
		HashSet<string> hashSet = (from r in rules
			where r.Status != null
			select r.Script).ToHashSet(StringComparer.Ordinal);
		foreach (VisualRule rule2 in rules)
		{
			foreach (FlowNode item in from n in FlowNode.Flatten(rule2.Nodes())
				where n.UsesStatus
				select n)
			{
				if (!hashSet.Contains(item.Arg))
				{
					throw new InvalidDataException($"规则 {rule2.Script} 引用了未定义状态 {item.Arg}。请先保存对应状态并核对大小写。");
				}
			}
		}
	}

	internal void SaveRules(ModProject mod, IEnumerable<VisualRule> rules, string? previous)
	{
		string path = RuleFile(mod);
		if (previous == null && File.Exists(path))
		{
			throw new IOException("规则文件已由其他程序创建，请重新读取。");
		}
		VisualRule[] array = rules.ToArray();
		ValidateRules(array);
		EditBatch editBatch = new EditBatch(this, mod, "保存可视化规则");
		editBatch.Text(path, JsonSerializer.Serialize(array, new JsonSerializerOptions
		{
			WriteIndented = true
		}), previous, new UTF8Encoding(encoderShouldEmitUTF8Identifier: false));
		editBatch.Commit();
	}

	static ModProjectService()
	{
		InvitationTable[] tables = InvitationTable.Tables;
		int num = 0;
		InvitationTable[] array = new InvitationTable[4 + tables.Length];
		ReadOnlySpan<InvitationTable> readOnlySpan = new ReadOnlySpan<InvitationTable>(tables);
		readOnlySpan.CopyTo(new Span<InvitationTable>(array).Slice(num, readOnlySpan.Length));
		num += readOnlySpan.Length;
		array[num] = new InvitationTable("战斗书页", "CardInfo", "CardInfo.xml", "DiceCardXmlRoot", "Card");
		num++;
		array[num] = new InvitationTable("被动", "Passive", "PassiveList.xml", "PassiveXmlRoot", "Passive");
		num++;
		array[num] = new InvitationTable("敌方核心", "EquipPage_Enemy", "EquipPage_Enemy.xml", "BookXmlRoot", "Book");
		num++;
		array[num] = new InvitationTable("司书核心", "EquipPage_Librarian", "EquipPage_Librarian.xml", "BookXmlRoot", "Book");
		RecordTypes = array;
		TranslationTypes = new TranslationType[3]
		{
			new TranslationType("战斗书页", "BattleCardNameInfo", "BattlesCards", "_BattleCards.txt", "BattleCardDesc", "ID", "Card", new string[1] { "CardInfo.xml" }, new string[1] { "LocalizedName" }),
			new TranslationType("核心书页", "BookDescInfo", "Books", "_Books.txt", "BookDesc", "BookID", "Book", new string[2] { "EquipPage_Librarian.xml", "EquipPage_Enemy.xml" }, new string[1] { "BookName" }),
			new TranslationType("被动", "PassiveDescInfo", "PassiveDesc", "_PassiveDesc.txt", "PassiveDesc", "ID", "Passive", new string[1] { "PassiveList.xml" }, new string[2] { "Name", "Desc" })
		};
		TranslationHeader = new string[10] { "项目ID", "源语言", "目标语言", "类别", "文本ID", "字段", "原文", "已有译文", "校验码", "新译文" };
	}
}
