using System.Collections.Generic;
using System.Globalization;
using System.Linq;
using System.Xml.Linq;

namespace RuinaModStudio.Services;

internal sealed record InvitationTable(string Label, string Key, string File, string Root, string Tag, string IdKey = "ID", string? NamesKey = null, string? Folder = null, string? NamesFile = null)
{
	public static readonly InvitationTable[] Tables = new InvitationTable[7]
	{
		new InvitationTable("接待", "Stage", "StageInfo.xml", "StageXmlRoot", "Stage", "id", "StageNameInfo", "StageName", "StageName.txt"),
		new InvitationTable("敌人", "EnemyUnit", "EnemyUnitInfo.xml", "EnemyUnitClassRoot", "Enemy", "ID", "CharacterNameInfo", "CharactersName", "EnemyName.txt"),
		new InvitationTable("敌方牌组", "Deck", "Deck_Enemy.xml", "DeckXmlRoot", "Deck"),
		new InvitationTable("掉落书籍", "DropBook", "Dropbook.xml", "BookUseXmlRoot", "BookUse", "ID", "DropbookNameInfo", "Dropbooks", "Dropbook.txt"),
		new InvitationTable("书页掉落", "CardDropTable", "CardDropTable.xml", "CardDropTableXmlRoot", "DropTable"),
		new InvitationTable("战斗台词", "Dialog", "Combat_Dialog.xml", "BattleDialogRoot", "Character"),
		new InvitationTable("书页故事", "BookDesc", "BookStory.xml", "BookDescRoot", "BookDesc", "BookID")
	};

	public IEnumerable<XElement> Rows(XElement root)
	{
		if (!(Key == "BookDesc"))
		{
			return root.Elements(Tag);
		}
		return root.Descendants(Tag);
	}

	public string Id(XElement row)
	{
		return (row.Attribute(IdKey) ?? row.Attribute("ID"))?.Value.Trim() ?? "";
	}

	public string Summary(XElement node)
	{
		switch (Key)
		{
		case "Stage":
			return $"{node.Elements("Wave").Count()} 幕 · 第 {node.Element("Chapter")?.Value} 章";
		case "EnemyUnit":
			return $"核心 {node.Element("BookId")?.Value} · {node.Descendants("DropItem").Count()} 项掉落";
		case "Deck":
		case "CardDropTable":
			return $"{node.Elements("Card").Count()} 张战斗书页";
		case "DropBook":
			return $"{node.Elements("DropItem").Count()} 项奖励";
		case "Dialog":
			return $"{node.Descendants("BattleDialog").Count()} 句台词";
		default:
			return $"{node.Descendants("Desc").Count()} 段故事";
		}
	}

	public static XElement NewWave()
	{
		return new XElement("Wave", new XElement("Formation", 1), new XElement("FormationType", "Default"), new XElement("AvailableUnit", 5), new XElement("emotionCardList"));
	}

	public XElement Create(string id)
	{
		XElement xElement = new XElement(Tag, new XAttribute(IdKey, id));
		switch (Key)
		{
		case "Stage":
			xElement.Add(new XElement("Name"), NewWave(), new XElement("StageType", "Invitation"), new XElement("FloorNum", 1), new XElement("Chapter", 6), new XElement("Invitation", new XAttribute("Combine", "BookValue"), new XElement("Value", 6), new XElement("Num", 1)), new XElement("Condition", new XElement("Level", 0)), new XElement("IsChapterLast", false), new XElement("invitationtype", false));
			break;
		case "EnemyUnit":
			xElement.Add(new XElement("Name"), new XElement("FaceType", "Skin"), new XElement("NameID", -1), new XElement("MinHeight", 170), new XElement("MaxHeight", 170), new XElement("Unknown", false), new XElement("Gender", "F"), new XElement("Retreat", false), new XElement("BookId", id), new XElement("BodyId", 0), new XElement("Exp", 0), new XElement("DropBonus", 0), new XElement("AiScript"));
			break;
		case "DropBook":
			xElement.Add(new XElement("Name"), new XElement("TextId"), new XElement("BookIcon"), new XElement("Chapter", 6), new XElement("BookValue", 6));
			break;
		case "BookDesc":
			xElement.Add(new XElement("BookName"), new XElement("TextList"));
			break;
		}
		return xElement;
	}

	public XElement Draft(XElement source)
	{
		XElement xElement = new XElement(source);
		if (Key != "Stage")
		{
			return xElement;
		}
		XAttribute xAttribute = xElement.Attribute("ID");
		if (xAttribute != null && xElement.Attribute("id") == null)
		{
			xElement.SetAttributeValue("id", xAttribute.Value);
			xAttribute.Remove();
		}
		XElement xElement2 = xElement.Element("Invitation");
		XElement[] array;
		if (xElement2 != null)
		{
			array = (from e in xElement2.Elements()
				where e.Name == "BookRecipe" || e.Name == "BookValue"
				select e).ToArray();
			foreach (XElement xElement3 in array)
			{
				if (xElement2.Attribute("Combine") == null)
				{
					xElement2.SetAttributeValue("Combine", xElement3.Name.LocalName);
				}
				XElement[] array2 = xElement3.Elements().Where((XElement e) =>
				{
					switch (e.Name.LocalName)
					{
					case "Book":
					case "Value":
					case "Num":
						return true;
					default:
						return false;
					}
				}).ToArray();
				foreach (XElement xElement4 in array2)
				{
					xElement4.Remove();
					xElement3.AddBeforeSelf(xElement4);
				}
				if (!xElement3.HasAttributes && xElement3.Nodes().All((XNode n) => n is XText xText && string.IsNullOrWhiteSpace(xText.Value)))
				{
					xElement3.Remove();
				}
			}
			XElement xElement5 = xElement2.Element("Condition");
			if (xElement5 != null && xElement.Element("Condition") == null)
			{
				xElement5.Remove();
				xElement2.AddAfterSelf(xElement5);
			}
		}
		array = xElement.Elements("Wave").Elements("FloorNum").ToArray();
		foreach (XElement xElement6 in array)
		{
			if (xElement.Element("FloorNum") == null)
			{
				xElement.Add(new XElement(xElement6));
			}
			if (!xElement6.HasAttributes && xElement6.Value == xElement.Element("FloorNum")?.Value)
			{
				xElement6.Remove();
			}
		}
		foreach (XElement item in xElement.Elements("Wave").Elements("Unit").Concat(xElement.Elements("Invitation").Elements("Book")))
		{
			XAttribute xAttribute2 = item.Attribute("ID");
			if (xAttribute2 != null && !item.HasElements && string.IsNullOrWhiteSpace(item.Value))
			{
				item.Add(xAttribute2.Value);
				xAttribute2.Remove();
			}
		}
		return xElement;
	}

	public static bool ValidId(string id)
	{
		if (int.TryParse(id, NumberStyles.None, CultureInfo.InvariantCulture, out var result))
		{
			return result >= 0;
		}
		return false;
	}

	public IEnumerable<(XObject Node, string Message)> Problems(XElement row)
	{
		string id = Id(row);
		if (!ValidId(id))
		{
			yield return (Node: row, Message: "ID 必须是非负整数。");
		}
		if (row.Attribute("id") != null && row.Attribute("ID") != null)
		{
			yield return (Node: row, Message: "同时存在 id 和 ID，请在 XML 工作台确认。");
		}
		if (Key == "Stage")
		{
			if (!row.Elements("Wave").Any())
			{
				yield return (Node: row, Message: "接待至少需要一幕。");
			}
			int i = 0;
			foreach (XElement wave in row.Elements("Wave"))
			{
				i++;
				if (!wave.Elements("Unit").Any() && string.IsNullOrWhiteSpace(wave.Element("ManagerScript")?.Value))
				{
					yield return (Node: wave, Message: $"第 {i} 幕缺少敌人或管理脚本。");
				}
				foreach (XElement item2 in wave.Elements().Where((XElement x) =>
				{
					string localName2 = x.Name.LocalName;
					return (localName2 == "Formation" || localName2 == "AvailableUnit") ? true : false;
				}))
				{
					if (!ValidId(item2.Value.Trim()) || (item2.Name == "AvailableUnit" && int.Parse(item2.Value.Trim()) == 0))
					{
						yield return (Node: item2, Message: $"第 {i} 幕的 {item2.Name} 数值无效。");
					}
				}
			}
			XElement invite = row.Element("Invitation");
			string mode = (string?)invite?.Attribute("Combine");
			bool flag = mode == "BookRecipe";
			if (flag)
			{
				int num = invite.Elements("Book").Count();
				bool flag2 = ((num < 1 || num > 3) ? true : false);
				flag = flag2;
			}
			if (flag)
			{
				yield return (Node: invite, Message: "指定书籍需要 1 至 3 本书。");
			}
			if (mode == "BookValue")
			{
				flag = !int.TryParse(invite.Element("Num")?.Value, out var result);
				if (!flag)
				{
					bool flag2 = ((result < 1 || result > 3) ? true : false);
					flag = flag2;
				}
				if (flag)
				{
					yield return (Node: invite, Message: "邀请需要 1 至 3 本书。");
				}
				if (!int.TryParse(invite.Element("Value")?.Value, out var result2) || result2 < 0)
				{
					yield return (Node: invite, Message: "书籍价值必须是非负整数。");
				}
			}
			foreach (XElement item3 in row.Elements("Condition").Elements("Stage"))
			{
				if (item3.Value.Trim() == id && string.IsNullOrEmpty((string?)item3.Attribute("Pid")))
				{
					yield return (Node: item3, Message: "不能将当前接待设为自身的前置接待。");
				}
			}
		}
		if (Key == "EnemyUnit")
		{
			if (!ValidId(row.Element("BookId")?.Value.Trim() ?? ""))
			{
				yield return (Node: row, Message: "请指定敌方核心书页 ID。");
			}
			if (int.TryParse(row.Element("MinHeight")?.Value, out var result3) && int.TryParse(row.Element("MaxHeight")?.Value, out var result4) && result3 > result4)
			{
				yield return (Node: row, Message: "身高下限不能超过上限。");
			}
			foreach (XElement invite in row.Elements("DropTable"))
			{
				if (!ValidId(((string?)invite.Attribute("Level")) ?? ""))
				{
					yield return (Node: invite, Message: "掉落情感等级无效。");
				}
				foreach (XElement item4 in invite.Elements("DropItem"))
				{
					if (!decimal.TryParse((string?)item4.Attribute("Prob"), NumberStyles.AllowDecimalPoint, CultureInfo.InvariantCulture, out var result5) || result5 < 0m)
					{
						yield return (Node: item4, Message: "掉落权重必须是非负数。");
					}
				}
			}
		}
		foreach (XElement item5 in row.Elements("Type").Append(row))
		{
			string mode = ((item5 == row) ? "Type" : "BattleDialog");
			HashSet<string> seen = new HashSet<string>();
			foreach (XElement item6 in item5.Elements(mode))
			{
				if (!seen.Add(((string?)item6.Attribute("ID")) ?? "") || string.IsNullOrWhiteSpace((string?)item6.Attribute("ID")))
				{
					yield return (Node: item6, Message: "台词 " + mode + " 的 ID 为空或重复。");
				}
			}
		}
		foreach (XElement item7 in row.Elements().Where((XElement e) =>
		{
			switch (e.Name.LocalName)
			{
			case "Chapter":
			case "FloorNum":
			case "MinHeight":
			case "MaxHeight":
			case "BookValue":
			case "DropNum":
				return true;
			default:
				return false;
			}
		}).Concat(row.Elements("Condition").Elements("Level")))
		{
			bool flag = !ValidId(item7.Value.Trim());
			if (!flag)
			{
				string localName = item7.Name.LocalName;
				bool flag2 = ((localName == "Chapter" || localName == "FloorNum") ? true : false);
				flag = flag2 && int.Parse(item7.Value.Trim()) == 0;
			}
			if (flag)
			{
				yield return (Node: item7, Message: $"{item7.Name} 的数值无效。");
			}
		}
		foreach (var item8 in References(row))
		{
			XElement item = item8.Item;
			if (!ValidId(item.Value.Trim()))
			{
				yield return (Node: item, Message: $"{item.Name} 引用的 ID 无效。");
			}
		}
	}

	public IEnumerable<(XElement Item, string Target)> References(XElement row)
	{
		if (Key == "Stage")
		{
			foreach (XElement item in row.Elements("Wave").Elements("Unit"))
			{
				yield return (Item: item, Target: "EnemyUnit");
			}
			foreach (XElement item2 in row.Elements("Condition").Elements("Stage"))
			{
				yield return (Item: item2, Target: "Stage");
			}
			if ((string?)row.Element("Invitation")?.Attribute("Combine") == "BookRecipe")
			{
				foreach (XElement item3 in row.Elements("Invitation").Elements("Book"))
				{
					yield return (Item: item3, Target: "DropBook");
				}
			}
		}
		if (Key == "EnemyUnit")
		{
			foreach (XElement item4 in row.Elements("BookId"))
			{
				yield return (Item: item4, Target: "EquipPage_Enemy");
			}
			foreach (XElement item5 in row.Elements("DropTable").Elements("DropItem"))
			{
				yield return (Item: item5, Target: "DropBook");
			}
		}
		string key = Key;
		if ((key == "EquipPage_Enemy" || key == "EquipPage_Librarian") ? true : false)
		{
			foreach (XElement item6 in row.Elements("EquipEffect").Elements("OnlyCard"))
			{
				yield return (Item: item6, Target: "CardInfo");
			}
		}
		key = Key;
		if ((key == "Deck" || key == "CardDropTable") ? true : false)
		{
			foreach (XElement item7 in row.Elements("Card"))
			{
				yield return (Item: item7, Target: "CardInfo");
			}
		}
		if (!(Key == "DropBook"))
		{
			yield break;
		}
		foreach (XElement item8 in row.Elements("DropItem"))
		{
			key = (string?)item8.Attribute("Type");
			if ((key == "Equip" || key == "Card") ? true : false)
			{
				yield return (Item: item8, Target: ((string?)item8.Attribute("Type") == "Equip") ? "EquipPage_Librarian" : "CardInfo");
			}
		}
	}
}
