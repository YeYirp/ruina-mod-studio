using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Security.Cryptography;
using System.Text;
using System.Xml.Linq;
using RuinaModStudio.Models;

namespace RuinaModStudio.Services;

public static class V10Features
{
	public sealed record ReferenceHit(string Kind, string Id, string Name, string SourceFile, int Line);

	public sealed record DiffRow(string File, string Status, string? Detail = null);

	public sealed record BatchTarget(string Category, string Id, string Name, string SourceFile);

	public sealed record PreflightItem(string Check, bool Passed, string Detail);

	public static string NextAvailableId(ModProject project, string category, string prefix = "")
	{
		HashSet<string> hashSet = new HashSet<string>(StringComparer.OrdinalIgnoreCase);
		string[] array = new string[4] { "CardInfo.xml", "PassiveList.xml", "EquipPage_Enemy.xml", "EquipPage_Librarian.xml" };
		foreach (string text in array)
		{
			string text2 = SafeDataPath(project, text);
			if (!File.Exists(text2))
			{
				continue;
			}
			try
			{
				string text3;
				if (text == "CardInfo.xml")
				{
					text3 = "Card";
				}
				else
				{
					text3 = ((!(text == "PassiveList.xml")) ? "Book" : "Passive");
				}
				string text4 = text3;
				foreach (XElement item in XDocument.Load(text2).Descendants(text4))
				{
					string text5 = (string?)item.Attribute("ID");
					if (!string.IsNullOrWhiteSpace(text5))
					{
						hashSet.Add(text5);
					}
				}
			}
			catch
			{
			}
		}
		string path = Path.Combine(project.RootPath, "LocalizeManager");
		if (Directory.Exists(path))
		{
			foreach (string item2 in Directory.EnumerateFiles(path, "*.txt", SearchOption.AllDirectories))
			{
				try
				{
					foreach (string item3 in File.ReadLines(item2))
					{
						string[] array2 = item3.Split('\t');
						if (array2.Length != 0 && array2[0].Trim().Length > 0)
						{
							hashSet.Add(array2[0].Trim());
						}
					}
				}
				catch
				{
				}
			}
		}
		int i;
		if (category == "card")
		{
			i = 100000;
		}
		else
		{
			i = ((!(category == "keypage")) ? 900000 : 600000);
		}
		int num = i;
		string text6;
		do
		{
			text6 = prefix + num;
			num++;
		}
		while (hashSet.Contains(text6));
		return text6;
	}

	private static string SafeDataPath(ModProject project, string file)
	{
		string text = Path.Combine(project.RootPath, "Data", file);
		if (File.Exists(text))
		{
			return text;
		}
		string text2 = Path.Combine(project.RootPath, "StageModInfo.xml");
		if (File.Exists(text2))
		{
			try
			{
				XElement? root = XDocument.Load(text2).Root;
				string text3 = ((root == null) ? null : root.Elements("InvitationFile").Elements().FirstOrDefault((XElement e) => e.Name.LocalName.Contains(file.Replace(".xml", ""), StringComparison.OrdinalIgnoreCase))?.Element("Path")?.Value.Trim());
				if (!string.IsNullOrWhiteSpace(text3))
				{
					string text4 = text3.Replace('\\', '/');
					if (text4.StartsWith('/'))
					{
						text4 = text4.Substring(1);
					}
					return Path.GetFullPath(Path.Combine(project.RootPath, text4));
				}
			}
			catch
			{
			}
		}
		return text;
	}

	public static List<ReferenceHit> FindReferences(ModProject project, string id)
	{
		List<ReferenceHit> list = new List<ReferenceHit>();
		if (string.IsNullOrWhiteSpace(id))
		{
			return list;
		}
		foreach (string item in EnumerateTextFiles(project.RootPath))
		{
			string[] array;
			try
			{
				array = File.ReadAllLines(item);
			}
			catch
			{
				continue;
			}
			for (int i = 0; i < array.Length; i++)
			{
				if (array[i].Contains(id, StringComparison.OrdinalIgnoreCase))
				{
					string text;
					switch (Path.GetFileName(item))
					{
					case "CardInfo.xml":
						text = "战斗书页";
						break;
					case "EquipPage_Enemy.xml":
					case "EquipPage_Librarian.xml":
						text = "核心书页";
						break;
					case "PassiveList.xml":
						text = "被动";
						break;
					case "BookStory.xml":
						text = "书页描述";
						break;
					default:
						text = "脚本/其他";
						break;
					}
					string kind = text;
					list.Add(new ReferenceHit(kind, id, Path.GetFileName(item), Path.GetFileName(item), i + 1));
				}
			}
		}
		return list;
	}

	public static List<ReferenceHit> ListReferencable(ModProject project)
	{
		List<ReferenceHit> list = new List<ReferenceHit>();
		(string, string, string)[] array = new (string, string, string)[4]
		{
			("CardInfo.xml", "Card", "战斗书页"),
			("PassiveList.xml", "Passive", "被动"),
			("EquipPage_Enemy.xml", "Book", "核心书页(敌)"),
			("EquipPage_Librarian.xml", "Book", "核心书页(友)")
		};
		for (int i = 0; i < array.Length; i++)
		{
			(string, string, string) tuple = array[i];
			string item = tuple.Item1;
			string item2 = tuple.Item2;
			string item3 = tuple.Item3;
			string text = SafeDataPath(project, item);
			if (!File.Exists(text))
			{
				continue;
			}
			try
			{
				foreach (XElement item4 in XDocument.Load(text).Descendants(item2))
				{
					string id = ((string?)item4.Attribute("ID")) ?? "";
					string name = item4.Element("Name")?.Value ?? item4.Element("TextId")?.Value ?? "";
					list.Add(new ReferenceHit(item3, id, name, Path.GetFileName(text), 0));
				}
			}
			catch
			{
			}
		}
		string path = Path.Combine(project.RootPath, "Code");
		if (Directory.Exists(path))
		{
			foreach (string item5 in Directory.EnumerateFiles(path, "*.cs", SearchOption.AllDirectories))
			{
				list.Add(new ReferenceHit("脚本", Path.GetFileNameWithoutExtension(item5), Path.GetFileName(item5), Path.GetFileName(item5), 0));
			}
		}
		string path2 = Path.Combine(project.RootPath, "Artworks");
		if (Directory.Exists(path2))
		{
			foreach (string item6 in from f in Directory.EnumerateFiles(path2, "*.*", SearchOption.AllDirectories)
				where f.EndsWith(".png", StringComparison.OrdinalIgnoreCase) || f.EndsWith(".jpg", StringComparison.OrdinalIgnoreCase)
				select f)
			{
				list.Add(new ReferenceHit("插图", Path.GetFileNameWithoutExtension(item6), Path.GetFileName(item6), Path.GetFileName(item6), 0));
			}
		}
		return list;
	}

	private static IEnumerable<string> EnumerateTextFiles(string root)
	{
		HashSet<string> skip = new HashSet<string>(new _003C_003Ez__ReadOnlyArray<string>(new string[3] { ".git", "bin", "obj" }), StringComparer.OrdinalIgnoreCase);
		HashSet<string> exts = new HashSet<string>(new _003C_003Ez__ReadOnlyArray<string>(new string[3] { ".xml", ".txt", ".cs" }), StringComparer.OrdinalIgnoreCase);
		foreach (string item in ModProjectService.EnumerateProjectFiles(root))
		{
			if (exts.Contains(Path.GetExtension(item)) && !item.Split(Path.DirectorySeparatorChar).Any((string p) => skip.Contains(p)))
			{
				yield return item;
			}
		}
	}

	public static List<DiffRow> CompareDirectories(string leftRoot, string rightRoot)
	{
		List<DiffRow> list = new List<DiffRow>();
		Dictionary<string, string> dictionary = RelativeFiles(leftRoot);
		Dictionary<string, string> dictionary2 = RelativeFiles(rightRoot);
		foreach (string item in dictionary.Keys.Union(dictionary2.Keys).OrderBy((string x) => x, StringComparer.OrdinalIgnoreCase))
		{
			if (!dictionary2.ContainsKey(item))
			{
				list.Add(new DiffRow(item, "仅左侧"));
			}
			else if (!dictionary.ContainsKey(item))
			{
				list.Add(new DiffRow(item, "仅右侧"));
			}
			else if (dictionary[item] != dictionary2[item])
			{
				string detail = LineDiff(leftRoot, rightRoot, item);
				list.Add(new DiffRow(item, "已修改", detail));
			}
		}
		return list;
	}

	private static Dictionary<string, string> RelativeFiles(string root)
	{
		Dictionary<string, string> dictionary = new Dictionary<string, string>(StringComparer.OrdinalIgnoreCase);
		if (!Directory.Exists(root))
		{
			return dictionary;
		}
		foreach (string item in ModProjectService.EnumerateProjectFiles(root))
		{
			string key = Path.GetRelativePath(root, item).Replace('\\', '/');
			dictionary[key] = ComputeHash(item);
		}
		return dictionary;
	}

	private static string ComputeHash(string path)
	{
		try
		{
			using SHA256 sHA = SHA256.Create();
			using FileStream inputStream = File.OpenRead(path);
			return Convert.ToHexString(sHA.ComputeHash(inputStream));
		}
		catch
		{
			return Guid.NewGuid().ToString("N");
		}
	}

	internal static string LineDiff(string leftRoot, string rightRoot, string rel)
	{
		try
		{
			string[] array = File.ReadAllLines(Path.Combine(leftRoot, rel.Replace('/', Path.DirectorySeparatorChar)));
			string[] array2 = File.ReadAllLines(Path.Combine(rightRoot, rel.Replace('/', Path.DirectorySeparatorChar)));
			StringBuilder stringBuilder = new StringBuilder();
			int num = Math.Max(array.Length, array2.Length);
			int num2 = 0;
			for (int i = 0; i < num; i++)
			{
				if (num2 >= 12)
				{
					break;
				}
				string text = ((i < array.Length) ? array[i] : null);
				string text2 = ((i < array2.Length) ? array2[i] : null);
				if (!(text == text2))
				{
					if (text != null)
					{
						StringBuilder stringBuilder2 = stringBuilder;
						StringBuilder stringBuilder3 = stringBuilder2;
						StringBuilder.AppendInterpolatedStringHandler handler = new StringBuilder.AppendInterpolatedStringHandler(4, 2, stringBuilder2);
						handler.AppendLiteral("- ");
						handler.AppendFormatted(i + 1);
						handler.AppendLiteral(": ");
						handler.AppendFormatted(Trim(text));
						stringBuilder3.AppendLine(ref handler);
						num2++;
					}
					if (text2 != null)
					{
						StringBuilder stringBuilder2 = stringBuilder;
						StringBuilder stringBuilder4 = stringBuilder2;
						StringBuilder.AppendInterpolatedStringHandler handler = new StringBuilder.AppendInterpolatedStringHandler(4, 2, stringBuilder2);
						handler.AppendLiteral("+ ");
						handler.AppendFormatted(i + 1);
						handler.AppendLiteral(": ");
						handler.AppendFormatted(Trim(text2));
						stringBuilder4.AppendLine(ref handler);
						num2++;
					}
				}
			}
			return stringBuilder.ToString().TrimEnd();
		}
		catch
		{
			return "";
		}
	}

	private static string Trim(string s)
	{
		if (s.Length <= 160)
		{
			return s;
		}
		return s.Substring(0, 160) + "…";
	}

	public static string ExportDiffReport(string title, IReadOnlyList<DiffRow> rows, string path)
	{
		StringBuilder stringBuilder = new StringBuilder("# 项目差异报告 · " + title + "\n\n");
		StringBuilder.AppendInterpolatedStringHandler handler = new StringBuilder.AppendInterpolatedStringHandler(7, 1, stringBuilder);
		handler.AppendLiteral("- 生成时间：");
		handler.AppendFormatted(DateTimeOffset.Now, "yyyy-MM-dd HH:mm:ss zzz");
		StringBuilder stringBuilder2 = stringBuilder.AppendLine(ref handler);
		StringBuilder stringBuilder3 = stringBuilder2;
		StringBuilder.AppendInterpolatedStringHandler handler2 = new StringBuilder.AppendInterpolatedStringHandler(9, 1, stringBuilder2);
		handler2.AppendLiteral("- 差异文件数：");
		handler2.AppendFormatted(rows.Count);
		handler2.AppendLiteral("\n");
		StringBuilder stringBuilder4 = stringBuilder3.AppendLine(ref handler2);
		foreach (DiffRow row in rows)
		{
			stringBuilder2 = stringBuilder4;
			StringBuilder stringBuilder5 = stringBuilder2;
			handler = new StringBuilder.AppendInterpolatedStringHandler(6, 2, stringBuilder2);
			handler.AppendLiteral("## [");
			handler.AppendFormatted(row.Status);
			handler.AppendLiteral("] ");
			handler.AppendFormatted(row.File);
			stringBuilder5.AppendLine(ref handler);
			if (!string.IsNullOrWhiteSpace(row.Detail))
			{
				stringBuilder4.AppendLine("```diff").AppendLine(row.Detail).AppendLine("```");
			}
			stringBuilder4.AppendLine();
		}
		ModProjectService.RequireWritableDestination(path);
		File.WriteAllText(path, stringBuilder4.ToString(), new UTF8Encoding(encoderShouldEmitUTF8Identifier: false));
		return path;
	}

	public static List<BatchTarget> CollectBatchTargets(ModProject project, string category)
	{
		List<BatchTarget> list = new List<BatchTarget>();
		(string, string)[] array;
		if (category == "card")
		{
			array = new (string, string)[1] { ("CardInfo.xml", "Card") };
		}
		else
		{
			array = ((!(category == "keypage")) ? new (string, string)[1] { ("PassiveList.xml", "Passive") } : new (string, string)[2]
			{
				("EquipPage_Enemy.xml", "Book"),
				("EquipPage_Librarian.xml", "Book")
			});
		}
		for (int i = 0; i < array.Length; i++)
		{
			(string, string) tuple = array[i];
			string item = tuple.Item1;
			string item2 = tuple.Item2;
			string text = SafeDataPath(project, item);
			if (!File.Exists(text))
			{
				continue;
			}
			try
			{
				foreach (XElement item3 in XDocument.Load(text).Descendants(item2))
				{
					list.Add(new BatchTarget(category, ((string?)item3.Attribute("ID")) ?? "", item3.Element("Name")?.Value ?? "", Path.GetFileName(text)));
				}
			}
			catch
			{
			}
		}
		return list;
	}

	public static List<(string Id, string Field, string Old, string New)> PreviewBatchEdit(ModProject project, string category, IEnumerable<string> ids, string? namePattern, string? rarity, int? cost)
	{
		List<(string, string, string, string)> list = new List<(string, string, string, string)>();
		HashSet<string> idSet = new HashSet<string>(ids, StringComparer.OrdinalIgnoreCase);
		foreach (BatchTarget item in from t in CollectBatchTargets(project, category)
			where idSet.Contains(t.Id)
			select t)
		{
			if (!string.IsNullOrWhiteSpace(namePattern) && namePattern.Contains("{n}"))
			{
				list.Add((item.Id, "名称", item.Name, namePattern.Replace("{n}", item.Name)));
			}
			if (!string.IsNullOrWhiteSpace(rarity))
			{
				list.Add((item.Id, "稀有度", "(原值)", rarity));
			}
			if (cost.HasValue)
			{
				int valueOrDefault = cost.GetValueOrDefault();
				list.Add((item.Id, "费用", "(原值)", valueOrDefault.ToString()));
			}
		}
		return list;
	}

	public static List<PreflightItem> PackagePreflight(ModProject project)
	{
		List<PreflightItem> list = new List<PreflightItem>();
		list.Add(new PreflightItem("项目清单", File.Exists(Path.Combine(project.RootPath, "StageModInfo.xml")), File.Exists(Path.Combine(project.RootPath, "StageModInfo.xml")) ? "StageModInfo.xml 存在" : "缺少 StageModInfo.xml"));
		List<string> list2 = Directory.EnumerateFiles(project.RootPath, "*.*", SearchOption.AllDirectories).ToList();
		List<string> list3 = list2.Where((string f) => f.EndsWith(".pdb", StringComparison.OrdinalIgnoreCase) || (f.EndsWith(".dll", StringComparison.OrdinalIgnoreCase) && f.Contains("obj", StringComparison.OrdinalIgnoreCase))).ToList();
		list.Add(new PreflightItem("调试产物", list3.Count == 0, (list3.Count == 0) ? "无" : $"发现 {list3.Count} 个（将被排除）"));
		List<string> list4 = list2.Where((string f) => f.EndsWith(".bak", StringComparison.OrdinalIgnoreCase) || f.EndsWith(".tmp", StringComparison.OrdinalIgnoreCase)).ToList();
		list.Add(new PreflightItem("临时文件", list4.Count == 0, (list4.Count == 0) ? "无" : $"发现 {list4.Count} 个（将被排除）"));
		long num = 0L;
		string text = null;
		long num2 = 0L;
		foreach (string item in list2)
		{
			try
			{
				long length = new FileInfo(item).Length;
				num += length;
				if (length > num2)
				{
					num2 = length;
					text = Path.GetFileName(item);
				}
			}
			catch
			{
			}
		}
		list.Add(new PreflightItem("文件体积", num <= 2147483648u, $"总计 {num / 1024 / 1024} MB，最大 {text ?? "-"} ({num2 / 1024 / 1024} MB)"));
		return list;
	}
}
