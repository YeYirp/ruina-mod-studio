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
	internal static void SaveSheet(ModProject project, string path, IReadOnlyList<SheetRow> rows)
	{
		int count = rows.Count;
		if ((count < 1 || count > 500) ? true : false)
		{
			throw new InvalidDataException("每份任务须包含 1 至 500 项。");
		}
		string relativePath = Path.GetRelativePath(project.RootPath, Path.GetFullPath(path));
		if (!Path.IsPathRooted(relativePath) && !relativePath.StartsWith(".." + Path.DirectorySeparatorChar, StringComparison.Ordinal))
		{
			throw new InvalidDataException("请把任务保存在工程目录外。");
		}
		StringBuilder stringBuilder = new StringBuilder("\ufeff").Append(CsvLine(new _003C_003Ez__ReadOnlyArray<string>(new string[2]
		{
			"RMS-V1.0",
			CsvSafe(project.Id)
		}))).Append(CsvLine(SheetHeader));
		foreach (SheetRow row in rows)
		{
			stringBuilder.Append(CsvLine(new string[7]
			{
				row.Key.Table,
				row.Key.Id,
				row.Pattern,
				row.Rarity,
				row.Formula,
				row.NextId,
				row.ReplaceBy
			}.Select(CsvSafe)));
		}
		WriteOutput(path, stringBuilder.ToString(), ".csv");
	}

	internal static SheetRow[] LoadSheet(ModProject project, string path)
	{
		if (new FileInfo(path).Length > 16777216)
		{
			throw new InvalidDataException("批量任务不能超过 16 MiB。");
		}
		string text = Path.GetExtension(path).ToLowerInvariant();
		IEnumerable<string[]> source;
		if (!(text == ".csv"))
		{
			if (!(text == ".xlsx"))
			{
				throw new InvalidDataException("请选择 CSV 或 XLSX。");
			}
			source = ScriptLine.Excel(path, SheetHeader.Length);
		}
		else
		{
			source = ScriptLine.Csv(path);
		}
		string[][] array = source.Where((string[] r) => r.Any((string t) => t.Length > 0)).Take(503).ToArray();
		int num = array.Length;
		bool flag = ((num < 3 || num > 502) ? true : false);
		if (flag || array[0].Length < 2 || array[0][0] != "RMS-V1.0" || array[0][1] != CsvSafe(project.Id) || !array[1].SequenceEqual(SheetHeader))
		{
			throw new InvalidDataException("请使用当前工程导出的任务表，保留前两行，填写 1 至 500 项。");
		}
		List<SheetRow> list = new List<SheetRow>();
		foreach (string[] item in array.Skip(2))
		{
			if (item.Length != 7 || !SheetTables.Contains(item[0]) || !InvitationTable.ValidId(item[1]))
			{
				throw new InvalidDataException($"第 {list.Count + 3} 行的表、编号或列数无效。");
			}
			list.Add(new SheetRow(new RecordKey(item[0], item[1]), Text(item[2]), item[3].Trim(), Text(item[4]).Trim(), item[5].Trim(), item[6].Trim()));
		}
		return list.ToArray();
		static string Text(string t)
		{
			if (!t.StartsWith('\'') || !(CsvSafe(t.Substring(1)) == t))
			{
				return t;
			}
			return t.Substring(1);
		}
	}

	private static void WriteReference(XElement node, string value)
	{
		if (node.HasElements || node.Nodes().OfType<XText>().Count() != 1)
		{
			throw new InvalidDataException($"引用 {node.Name} 含扩展结构，请在 XML 工作台检查。");
		}
		node.Nodes().OfType<XText>().Single()
			.Value = value;
	}

	private static string SheetNumber(XElement row)
	{
		string localName = row.Name.LocalName;
		if (!(localName == "Card"))
		{
			if (localName == "Book")
			{
				return row.Element("EquipEffect")?.Element("HP")?.Value ?? "";
			}
			return row.Element("Cost")?.Value ?? "";
		}
		return ((string?)row.Element("Spec")?.Attribute("Cost")) ?? "";
	}

	internal SheetItem[] SheetItems(ModProject project)
	{
		List<SheetItem> list = new List<SheetItem>();
		foreach (InvitationTable item in RecordTypes.Where((InvitationTable t) => SheetTables.Contains(t.Key)))
		{
			string text = DataPath(project, item.File);
			if (!File.Exists(text))
			{
				continue;
			}
			Dictionary<string, string> dictionary = new Dictionary<string, string>();
			bool flag = item.Key == "CardInfo";
			if (flag || item.Key == "Passive")
			{
				foreach (string item2 in LocalizationFiles(project, flag ? "BattleCardNameInfo" : "PassiveDescInfo", flag ? "BattlesCards" : "PassiveDesc", flag ? "_BattleCards.txt" : "_PassiveDesc.txt"))
				{
					foreach (XElement item3 in XElement.Load(item2).Descendants(flag ? "BattleCardDesc" : "PassiveDesc"))
					{
						XAttribute xAttribute = item3.Attribute("ID");
						if (xAttribute != null)
						{
							XElement xElement = item3.Element(flag ? "LocalizedName" : "Name");
							if (xElement != null)
							{
								dictionary[xAttribute.Value.Trim()] = xElement.Value;
							}
						}
					}
				}
			}
			foreach (XElement item4 in item.Rows(XElement.Load(text)))
			{
				string text2 = item.Id(item4);
				list.Add(new SheetItem(new RecordKey(item.Key, text2), dictionary.GetValueOrDefault(text2, item4.Element("Name")?.Value ?? ""), item4.Element("Rarity")?.Value ?? "", SheetNumber(item4)));
			}
		}
		return list.ToArray();
	}

	internal SheetPlan PlanSheet(ModProject project, IReadOnlyList<SheetRow> rows)
	{
		int count = rows.Count;
		bool flag = ((count < 1 || count > 500) ? true : false);
		if (flag || rows.DistinctBy((SheetRow r) => r.Key).Count() != rows.Count)
		{
			throw new InvalidDataException("请选择 1 至 500 项，同一表内的 ID 不可重复。");
		}
		EditBatch editBatch = new EditBatch(this, project, $"批量编辑 · {rows.Count} 项");
		editBatch.Xml(ProjectPath(project, "StageModInfo.xml"));
		string path = ProjectPath(project, "StageModLocalizeInfo.xml");
		if (File.Exists(path))
		{
			editBatch.Xml(path);
		}
		ModProject modProject = Open(project.RootPath);
		if (modProject.DefaultLanguage != project.DefaultLanguage || modProject.Id != project.Id)
		{
			throw new IOException("工程资料已变化，请重新打开。");
		}
		RecordGraph recordGraph = BuildGraph(project, editBatch);
		List<string> list = new List<string>();
		HashSet<RecordKey> hashSet = new HashSet<RecordKey>();
		Dictionary<RecordKey, string> dictionary = new Dictionary<RecordKey, string>();
		HashSet<RecordKey> hashSet2 = (from r in rows
			where r.NextId != "" || r.ReplaceBy != ""
			select r.Key).ToHashSet();
		string tag = default;
		foreach (SheetRow row in rows)
		{
			RecordKey key = row.Key;
			if (!SheetTables.Contains(key.Table) || !recordGraph.Rows.TryGetValue(key, out (string, XElement) value))
			{
				throw new InvalidDataException($"未找到记录 {key.Table} {key.Id}。");
			}
			XElement item = value.Item2;
			bool flag2 = item.Name == "Book";
			bool flag3 = item.Name == "Card";
			if (row.Pattern != "")
			{
				string textId = (flag2 ? BookTextKey(item) : key.Id);
				if (flag3)
				{
					string text = item.Element("TextId")?.Value.Trim();
					if (text != null && text.Length > 0 && text != key.Id && text != "-1")
					{
						throw new InvalidDataException($"{key} 使用独立文本编号，请单独编辑。");
					}
				}
				string text2;
				if (flag2)
				{
					text2 = BookNames(project, textId);
				}
				else
				{
					text2 = (flag3 ? CardNames(project, textId) : PassiveNames(project, textId));
				}
				dictionary[key] = text2;
				ref string reference = ref tag;
				string text3;
				if (flag2)
				{
					text3 = "BookDesc";
				}
				else
				{
					text3 = (flag3 ? "BattleCardDesc" : "PassiveDesc");
				}
				reference = text3;
				XElement xElement = Description(editBatch.Xml(text2, tag + "Root", () => new XElement(tag + "Root")), tag, textId, flag2 ? "BookID" : "ID");
				string text4;
				if (flag2)
				{
					text4 = "BookName";
				}
				else
				{
					text4 = (flag3 ? "LocalizedName" : "Name");
				}
				string text5 = (flag2 ? null : xElement.Element(text4)?.Value) ?? item.Element("Name")?.Value ?? "";
				string text6 = row.Pattern.Replace("{id}", key.Id).Replace("{n}", text5);
				CheckIdentity(key.Id, text6);
				if (text6 != text5)
				{
					if (flag2 && recordGraph.Rows.Any((KeyValuePair<RecordKey, (string Name, XElement Data)> x) => x.Key != key && x.Value.Data.Name == "Book" && BookTextKey(x.Value.Data) == textId))
					{
						throw new InvalidDataException($"{key} 与其他核心书页共用名称，先分离文本编号。");
					}
					if (flag2 || (!flag3 && item.Element("Name") != null) || (flag3 && !File.Exists(path)))
					{
						Field(item, "Name", text6);
					}
					Field(xElement, text4, text6);
					if (flag2 && recordGraph.Rows.TryGetValue(new RecordKey("BookDesc", textId), out (string, XElement) value2))
					{
						Field(value2.Item2, "BookName", text6);
					}
					list.Add($"{key}  名称  {text5} → {text6}");
				}
			}
			if (row.Rarity != "")
			{
				switch (row.Rarity)
				{
				case "Common":
				case "Uncommon":
				case "Rare":
				case "Unique":
					flag = true;
					break;
				default:
					flag = false;
					break;
				}
				if (!flag)
				{
					throw new InvalidDataException($"稀有度无效。{key}");
				}
				string text7 = item.Element("Rarity")?.Value ?? "";
				if (text7 != row.Rarity)
				{
					Field(item, "Rarity", row.Rarity);
					list.Add($"{key}  稀有度  {text7} → {row.Rarity}");
				}
			}
			if (row.Formula != "")
			{
				if (!int.TryParse(SheetNumber(item), out var result))
				{
					throw new InvalidDataException($"{key} 缺少原始数值。");
				}
				int num = SheetFormula.Evaluate(row.Formula, result);
				if (num < (flag2 ? 1 : 0))
				{
					throw new InvalidDataException($"{key} 的体力必须为正，费用不可为负。");
				}
				if (num != result)
				{
					if (flag3)
					{
						item.Element("Spec").SetAttributeValue("Cost", num);
					}
					else
					{
						Field(flag2 ? item.Element("EquipEffect") : item, flag2 ? "HP" : "Cost", num.ToString(CultureInfo.InvariantCulture));
					}
					list.Add($"{key}  {(flag2 ? "体力" : "费用")}  {result} → {num}");
				}
			}
			if (row.ReplaceBy != "")
			{
				RecordKey recordKey = key with
				{
					Id = row.ReplaceBy
				};
				if (row.NextId != "" || hashSet2.Contains(recordKey) || !recordGraph.Rows.ContainsKey(recordKey))
				{
					throw new InvalidDataException($"{key} 的替换目标必须是同表内本次不改号、不替换引用的另一条记录。");
				}
				(RecordKey, RecordKey, string, XElement)[] array = recordGraph.Links.Where(((RecordKey From, RecordKey To, string Field, XElement Node) l) => l.To == key && l.Node != null).ToArray();
				(RecordKey, RecordKey, string, XElement)[] array2 = array;
				for (count = 0; count < array2.Length; count++)
				{
					WriteReference(array2[count].Item4, row.ReplaceBy);
				}
				if (array.Length != 0)
				{
					list.Add($"{key}  {array.Length} 处本地引用改为 {recordKey}，保留源记录\n" + string.Join("\n", recordGraph.Impact(key)));
				}
			}
			if (row.NextId != "" && !hashSet.Add(key with
			{
				Id = row.NextId
			}))
			{
				throw new InvalidDataException("多个条目分配到同一编号 " + row.NextId + "。");
			}
		}
		foreach (SheetRow item2 in rows.Where((SheetRow r) => r.NextId != ""))
		{
			list.Add(StageIdChange(project, item2.Key, item2.NextId, editBatch, recordGraph, dictionary.GetValueOrDefault(item2.Key)).Overview);
		}
		Dictionary<string, string> dictionary2 = rows.Where((SheetRow r) => r.Key.Table == "CardInfo" && (r.NextId != "" || r.ReplaceBy != "")).ToDictionary((SheetRow r) => r.Key.Id, (SheetRow r) => (!(r.NextId != "")) ? r.ReplaceBy : r.NextId);
		if (dictionary2.Count > 0)
		{
			string text8 = RelinkRuleCards(project, editBatch, dictionary2);
			if (text8 != null)
			{
				list.Add(text8);
			}
		}
		if (list.Count == 0)
		{
			throw new InvalidDataException("当前设置不会产生改动。");
		}
		return new SheetPlan(list, editBatch.Commit);
	}
}
