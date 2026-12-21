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
	private static bool IsInvitationName(XElement x)
	{
		if (!(x.Name == "Name"))
		{
			return x.Name == "CharactersName";
		}
		return true;
	}

	private Dictionary<string, (string Path, XElement Node, bool Ambiguous)> InvitationNames(ModProject project, InvitationTable table)
	{
		Dictionary<string, (string, XElement, bool)> dictionary = new Dictionary<string, (string, XElement, bool)>();
		if (table.NamesKey == null)
		{
			return dictionary;
		}
		foreach (string item in LocalizationFiles(project, table.NamesKey, table.Folder, table.NamesFile))
		{
			foreach (XElement item2 in XElement.Load(item, LoadOptions.PreserveWhitespace).Elements().Where(IsInvitationName))
			{
				string text = item2.Attribute("ID")?.Value.Trim();
				if (text != null && text.Length > 0 && !dictionary.TryAdd(text, (item, item2, false)))
				{
					dictionary[text] = ("", item2, true);
				}
			}
		}
		return dictionary;
	}

	internal List<InvitationEntry> Invitations(ModProject project, InvitationTable table)
	{
		string file = DataPath(project, table.File);
		if (!File.Exists(file))
		{
			return new List<InvitationEntry>();
		}
		XElement xElement = XElement.Load(file, LoadOptions.PreserveWhitespace);
		if (xElement.Name != table.Root)
		{
			throw new InvalidDataException(table.File + " 根节点应为 " + table.Root + "。");
		}
		Dictionary<string, (string Path, XElement Node, bool Ambiguous)> names = InvitationNames(project, table);
		return table.Rows(xElement).Select((XElement row) =>
		{
			(string, XElement, bool) valueOrDefault = names.GetValueOrDefault(table.Id(row));
			return (!valueOrDefault.Item3) ? new InvitationEntry(file, row, valueOrDefault.Item1, valueOrDefault.Item2) : new InvitationEntry(file, row, null, null, Ambiguous: true);
		}).ToList();
	}

	internal void SaveInvitation(ModProject project, InvitationTable table, XElement draft, InvitationEntry? original, string name, bool delete = false)
	{
		string id = table.Id(draft);
		if (draft.Name != table.Tag || (original != null && table.Id(original.Data) != id) || (delete && original == null))
		{
			throw new InvalidDataException("选中的记录与草稿不匹配。");
		}
		if (!delete)
		{
			if (table.NamesKey != null && original?.Name != name)
			{
				CheckIdentity(id, name);
			}
			string item = table.Problems(draft).FirstOrDefault().Message;
			if (item != null)
			{
				throw new InvalidDataException(item);
			}
		}
		if (original != null && original.Name.Trim() == name)
		{
			name = original.Name;
		}
		string text;
		if (delete)
		{
			text = "删除";
		}
		else
		{
			text = ((original == null) ? "新增" : "保存");
		}
		EditBatch editBatch = new EditBatch(this, project, text + table.Label + " " + id);
		XElement parent = editBatch.Xml(ProjectPath(project, "StageModInfo.xml"));
		string path = ProjectPath(project, "StageModLocalizeInfo.xml");
		if (File.Exists(path))
		{
			editBatch.Xml(path);
		}
		if (Open(project.RootPath).DefaultLanguage != project.DefaultLanguage)
		{
			throw new IOException("默认语言已变化，请重新打开项目。");
		}
		string text2 = DataPath(project, table.File);
		XElement xElement = editBatch.Xml(text2, table.Root, () => new XElement(table.Root, new XElement("Version", "1.1")));
		XElement[] array = (from n in table.Rows(xElement)
			where table.Id(n) == id || (int.TryParse(table.Id(n), out var result) && int.TryParse(id, out var result2) && result == result2)
			select n).Take(2).ToArray();
		if (array.Length > 1 || (original == null && array.Length != 0))
		{
			throw new InvalidDataException(table.Label + " ID " + id + " 已存在或重复。");
		}
		XElement xElement2 = array.FirstOrDefault();
		if (original != null && (original.Path != text2 || !XNode.DeepEquals(original.Data, xElement2)))
		{
			throw new IOException("数据或清单路径已在外部更改。请保留草稿后重新载入。");
		}
		XElement xElement3 = new XElement(draft);
		if (table.NamesKey != null)
		{
			(string, XElement, bool) valueOrDefault = InvitationNames(project, table).GetValueOrDefault(id);
			if (valueOrDefault.Item3 && (delete || original?.Name != name || (object)original == null || !original.Ambiguous))
			{
				throw new IOException("本地化名称 ID 重复。请先用 XML 工作台修复，再改名或删除。");
			}
			if (!valueOrDefault.Item3 && (((object)original != null && original.Ambiguous) || valueOrDefault.Item1 != original?.LocalPath || !XNode.DeepEquals(valueOrDefault.Item2, original?.Local)))
			{
				throw new IOException("本地化名称发生冲突，请重新载入。");
			}
			if ((delete && valueOrDefault.Item2 != null) || (!delete && name != original?.Name))
			{
				string path2 = valueOrDefault.Item1 ?? ResolveLocalization(project, table.NamesKey, table.Folder, table.NamesFile);
				XElement xElement4 = editBatch.Xml(path2, "CharactersNameRoot", () => new XElement("CharactersNameRoot"));
				XElement xElement5 = FindRecord(xElement4.Elements().Where(IsInvitationName), "Name", id, "ID");
				if (!XNode.DeepEquals(xElement5, valueOrDefault.Item2))
				{
					throw new IOException("本地化文件已更改。");
				}
				if (delete)
				{
					xElement5?.Remove();
				}
				else
				{
					if (xElement5 == null)
					{
						xElement4.Add(new XElement("Name", new XAttribute("ID", id), name));
					}
					else if (xElement5.Element("Name") != null)
					{
						Field(xElement5, "Name", name);
					}
					else
					{
						if (xElement5.HasElements)
						{
							throw new InvalidDataException("名称包含自定义字段，请用 XML 工作台编辑。");
						}
						xElement5.Value = name;
					}
					if (original == null || original.Local == null || xElement3.Element("Name")?.Value == original.Name)
					{
						Field(xElement3, "Name", name);
					}
				}
			}
		}
		if (delete)
		{
			xElement2.Remove();
		}
		else
		{
			XElement xElement6 = Child(Child(parent, "InvitationFile"), table.Key);
			if (string.IsNullOrWhiteSpace(xElement6.Element("Path")?.Value))
			{
				Field(xElement6, "Path", "\\Data\\" + table.File);
			}
			if (!string.Equals((string?)xElement6.Attribute("Exist"), "true", StringComparison.OrdinalIgnoreCase))
			{
				xElement6.SetAttributeValue("Exist", "true");
			}
			if (xElement2 == null)
			{
				((table.Key == "BookDesc") ? Child(xElement, "bookDescList") : xElement).Add(xElement3);
			}
			else if (!XNode.DeepEquals(xElement2, xElement3))
			{
				xElement2.ReplaceWith(xElement3);
			}
		}
		editBatch.Commit();
	}

	internal Dictionary<string, string> InvitationChoices(ModProject project, string target)
	{
		Dictionary<string, string> dictionary = new Dictionary<string, string>();
		InvitationTable invitationTable = InvitationTable.Tables.FirstOrDefault((InvitationTable t) => t.Key == target);
		if ((object)invitationTable != null)
		{
			foreach (InvitationEntry item in Invitations(project, invitationTable))
			{
				dictionary.TryAdd(invitationTable.Id(item.Data), (item.Name.Length == 0) ? invitationTable.Summary(item.Data) : item.Name);
			}
			return dictionary;
		}
		bool flag = target == "CardInfo";
		string text = DataPath(project, target + ".xml");
		if (!File.Exists(text))
		{
			return dictionary;
		}
		foreach (XElement item2 in XElement.Load(text).Elements(flag ? "Card" : "Book"))
		{
			string text2 = item2.Attribute("ID")?.Value.Trim();
			if (text2 != null)
			{
				dictionary.TryAdd(text2, item2.Element("Name")?.Value ?? "");
			}
		}
		if (flag)
		{
			foreach (string item3 in LocalizationFiles(project, "BattleCardNameInfo", "BattlesCards", "_BattleCards.txt"))
			{
				foreach (XElement item4 in XElement.Load(item3).Descendants("BattleCardDesc"))
				{
					string text3 = (string?)item4.Attribute("ID");
					if (text3 != null && dictionary.ContainsKey(text3))
					{
						string text4 = item4.Element("LocalizedName")?.Value;
						if (text4 != null && text4.Length > 0)
						{
							dictionary[text3] = text4;
						}
					}
				}
			}
		}
		return dictionary;
	}
}
