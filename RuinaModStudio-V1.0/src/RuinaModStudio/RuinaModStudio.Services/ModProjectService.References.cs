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
	internal RecordGraph ReadGraph(ModProject project)
	{
		return BuildGraph(project, null);
	}

	private RecordGraph BuildGraph(ModProject project, EditBatch? batch)
	{
		RecordGraph graph = new RecordGraph();
		InvitationTable[] recordTypes = RecordTypes;
		foreach (InvitationTable invitationTable in recordTypes)
		{
			string text = DataPath(project, invitationTable.File);
			if (!File.Exists(text))
			{
				continue;
			}
			XElement xElement = batch?.Xml(text, invitationTable.Root) ?? XElement.Load(text, LoadOptions.PreserveWhitespace);
			if (xElement.Name != invitationTable.Root)
			{
				throw new InvalidDataException("请检查 " + invitationTable.File + " 根节点。");
			}
			foreach (XElement item in invitationTable.Rows(xElement))
			{
				RecordKey key = new RecordKey(invitationTable.Key, invitationTable.Id(item));
				if (!graph.Rows.TryAdd(key, (item.Element("Name")?.Value ?? item.Element("BookName")?.Value ?? invitationTable.Summary(item), item)))
				{
					throw new InvalidDataException($"编号重复，无法确定引用目标。{key}");
				}
				foreach (var item2 in invitationTable.References(item))
				{
					var (node, target) = item2;
					string text2;
					switch (node.Name.LocalName)
					{
					case "Unit":
						text2 = "第 " + (item.Elements("Wave").TakeWhile((XElement x) => x != node.Parent).Count() + 1) + " 波";
						break;
					case "DropItem":
					{
						XAttribute xAttribute = node.Attribute("Prob");
						text2 = ((xAttribute == null) ? "奖励" : ("掉落权重 " + xAttribute.Value));
						break;
					}
					case "OnlyCard":
						text2 = "专属书页";
						break;
					case "Card":
						text2 = "书页";
						break;
					case "BookId":
						text2 = "装备";
						break;
					case "Stage":
						text2 = "前置接待";
						break;
					default:
						text2 = "邀请条件";
						break;
					}
					string title = text2;
					Link(node, target, title);
				}
				if (!(item.Name == "Book"))
				{
					continue;
				}
				foreach (XElement item3 in item.Elements("EquipEffect").Elements("Passive"))
				{
					Link(item3, "Passive", "被动");
				}
				void Link(XElement xElement2, string table, string item)
				{
					string text3 = ((string?)xElement2.Attribute("Pid"))?.Trim();
					if ((string.IsNullOrEmpty(text3) || !(text3 != project.Id)) && !xElement2.HasElements && !string.IsNullOrWhiteSpace(xElement2.Value))
					{
						graph.Links.Add((key, new RecordKey(table, xElement2.Value.Trim()), item, xElement2));
					}
				}
			}
		}
		foreach (KeyValuePair<RecordKey, (string, XElement)> row in graph.Rows)
		{
			var (key2, tuple3) = row;
			if (key2.Table == "EquipPage_Enemy")
			{
				Pair("Deck", "同编号牌组");
			}
			if (key2.Table == "EquipPage_Enemy")
			{
				Pair("Dialog", "同编号台词");
			}
			if (key2.Table == "DropBook")
			{
				Pair("CardDropTable", "同编号奖励表");
			}
			if (key2.Table.StartsWith("EquipPage_"))
			{
				Pair("BookDesc", "书页故事", BookTextKey(tuple3.Item2));
			}
			void Pair(string table, string item, string? id = null)
			{
				RecordKey recordKey2 = new RecordKey(table, id ?? key2.Id);
				if (graph.Rows.ContainsKey(recordKey2))
				{
					graph.Links.Add((key2, recordKey2, item, null));
				}
			}
		}
		return graph;
	}

	internal IdChange PlanIdChange(ModProject project, RecordKey key, string next)
	{
		string table = key.Table;
		bool flag = ((table == "CardInfo" || table == "Passive") ? true : false);
		if (!flag || !int.TryParse(next, out var result) || result <= 0 || result.ToString() != next || next == key.Id)
		{
			throw new InvalidDataException("请使用未占用的新正整数 ID。");
		}
		EditBatch editBatch = new EditBatch(this, project, $"{key} → {next}");
		RecordGraph graph = BuildGraph(project, editBatch);
		IdChange idChange = StageIdChange(project, key, next, editBatch, graph);
		if (key.Table != "CardInfo")
		{
			return idChange;
		}
		editBatch.Xml(ProjectPath(project, "StageModInfo.xml"));
		if (Open(project.RootPath).Id != project.Id)
		{
			throw new IOException("工程标识已变化，请重新打开。");
		}
		string text = RelinkRuleCards(project, editBatch, new Dictionary<string, string> { { key.Id, next } });
		if (text != null)
		{
			return idChange with
			{
				Overview = idChange.Overview + "\n" + text
			};
		}
		return idChange;
	}

	internal IdChange PlanLinkedCopy(ModProject project, RecordKey key, string next, RecordKey owner)
	{
		EditBatch batch = new EditBatch(this, project, $"为 {owner} 独立复制 {key}");
		return StageIdChange(project, key, next, batch, BuildGraph(project, batch), null, owner);
	}

	private IdChange StageIdChange(ModProject project, RecordKey key, string next, EditBatch batch, RecordGraph graph, string? stagedNames = null, RecordKey? owner = null)
	{
		bool flag = !int.TryParse(next, out var n) || n <= 0 || n.ToString() != next || next == key.Id;
		if (!flag)
		{
			string table = key.Table;
			bool flag2 = ((table == "CardInfo" || table == "Passive") ? true : false);
			flag = !flag2;
		}
		if (flag)
		{
			throw new InvalidDataException("仅战斗书页与被动可分配新的正整数 ID。");
		}
		if (!graph.Rows.TryGetValue(key, out (string, XElement) value))
		{
			throw new InvalidDataException("源记录不存在。");
		}
		RecordKey dest = key with
		{
			Id = next
		};
		if (graph.Rows.Keys.Concat(graph.Links.Select(((RecordKey From, RecordKey To, string Field, XElement Node) l) => l.To)).Any((RecordKey x) => x.Table == dest.Table && int.TryParse(x.Id, out var result) && result == n))
		{
			throw new InvalidOperationException("新 ID 已有记录或引用，请换一个。");
		}
		bool card = key.Table == "CardInfo";
		string manifestTag = (card ? "BattleCardNameInfo" : "PassiveDescInfo");
		HashSet<string> hashSet = LocalizationFiles(project, manifestTag, card ? "BattlesCards" : "PassiveDesc", card ? "_BattleCards.txt" : "_PassiveDesc.txt").Where(File.Exists).ToHashSet(StringComparer.OrdinalIgnoreCase);
		if (stagedNames != null)
		{
			hashSet.Add(stagedNames);
		}
		foreach (string item in EnumerateProjectFiles(project.RootPath))
		{
			string text = Path.GetRelativePath(project.RootPath, item).Replace('\\', '/');
			if ((text.StartsWith("LocalizeManager/", StringComparison.OrdinalIgnoreCase) || text.StartsWith("Localize/", StringComparison.OrdinalIgnoreCase)) && (text.EndsWith(".txt", StringComparison.OrdinalIgnoreCase) || text.EndsWith(".xml", StringComparison.OrdinalIgnoreCase)) && LooksLikeXml(item))
			{
				hashSet.Add(item);
			}
		}
		int num = 0;
		foreach (string item2 in hashSet)
		{
			XElement xElement = batch.Xml(item2);
			if (xElement.Name != (card ? "BattleCardDescRoot" : "PassiveDescRoot"))
			{
				continue;
			}
			string tag = (card ? "BattleCardDesc" : "PassiveDesc");
			if (FindDescription(xElement, tag, next) != null)
			{
				throw new InvalidOperationException("新编号已有译文。" + Path.GetFileName(item2));
			}
			XElement xElement2 = FindDescription(xElement, tag, key.Id);
			if (xElement2 != null)
			{
				if (owner != null)
				{
					XElement xElement3 = new XElement(xElement2);
					xElement2.AddAfterSelf(xElement3);
					xElement2 = xElement3;
				}
				xElement2.SetAttributeValue("ID", next);
				num++;
			}
		}
		(RecordKey, RecordKey, string, XElement)[] array = graph.Links.Where(((RecordKey From, RecordKey To, string Field, XElement Node) e) => e.To == key && e.Node != null && (owner == null || e.From == owner)).ToArray();
		if (owner != null)
		{
			if (array.Length == 0)
			{
				throw new InvalidDataException("请选择一条直接引用本记录的来源。");
			}
			if (card)
			{
				string text2 = value.Item2.Element("TextId")?.Value.Trim();
				if (text2 != null && text2.Length > 0 && text2 != key.Id && text2 != "-1")
				{
					throw new InvalidDataException("这张书页共用其他文本编号，请先分离译文。");
				}
			}
			XElement xElement4 = new XElement(value.Item2);
			value.Item2.AddAfterSelf(xElement4);
			value = (value.Item1, xElement4);
		}
		if (((owner == null) & card) && graph.Rows.Any((KeyValuePair<RecordKey, (string Name, XElement Data)> r) => r.Key.Table == "CardInfo" && r.Key != key && r.Value.Data.Element("TextId")?.Value == key.Id))
		{
			throw new InvalidOperationException("其他书页共用此文本编号，请先分离译文。");
		}
		if (card)
		{
			XElement xElement5 = value.Item2.Element("TextId");
			if (xElement5 != null && xElement5.Value == key.Id)
			{
				xElement5.Value = next;
			}
		}
		value.Item2.SetAttributeValue("ID", next);
		(RecordKey, RecordKey, string, XElement)[] array2 = array;
		for (int num2 = 0; num2 < array2.Length; num2++)
		{
			WriteReference(array2[num2].Item4, next);
		}
		if (owner != null)
		{
			return new IdChange($"保留 {key} 并复制为 {next}，同时复制 {num} 份本地化条目。\n仅修改 {graph.Describe(owner)} 的 {array.Length} 处直接引用。\n插图、脚本和其他资源仍共用。", () =>
			{
				batch.Commit();
				if (card)
				{
					project.CardCount++;
				}
				else
				{
					project.PassiveCount++;
				}
			});
		}
		return new IdChange($"{key}  →  {next}，将同步 {array.Length} 处本地引用和 {num} 份名称或译文。\n" + string.Join("\n", graph.Impact(key).Take(8)) + "\n不会修改外部来源、手写脚本、DLL 和未识别扩展，请核对这些内容。", () =>
		{
			batch.Commit();
		});
	}
}
