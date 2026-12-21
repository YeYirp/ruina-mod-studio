using System;
using System.Collections.Generic;
using System.Linq;
using System.Xml.Linq;

namespace RuinaModStudio.Services;

internal static class CatalogReferences
{
	public static string? Key(CatalogItem item)
	{
		switch (item.Kind)
		{
		case "战斗书页":
			return "CardInfo";
		case "被动":
			return "Passive";
		case "接待":
			return "Stage";
		case "敌人":
			return "EnemyUnit";
		case "掉落书籍":
			return "DropBook";
		case "核心书页":
			if (item.Source.Contains("Enemy", StringComparison.OrdinalIgnoreCase))
			{
				return "EquipPage_Enemy";
			}
			if (item.Source.Contains("Librarian", StringComparison.OrdinalIgnoreCase))
			{
				return "EquipPage_Librarian";
			}
			break;
		}
		return null;
	}

	internal static List<CatalogItem> Find(IEnumerable<CatalogItem> items, CatalogItem item)
	{
		List<CatalogItem> list = new List<CatalogItem>();
		string target = Key(item);
		if (target == null)
		{
			return list;
		}
		foreach (CatalogItem item2 in items)
		{
			if (item2.Origin != item.Origin || !item2.Xml.Contains(item.Id, StringComparison.Ordinal))
			{
				continue;
			}
			string text;
			switch (item2.Kind)
			{
			case "掉落表":
				text = "CardDropTable";
				break;
			case "牌组":
				text = "Deck";
				break;
			case "核心书页":
				if (target == "Passive")
				{
					text = "Book";
					break;
				}
				goto default;
			case "接待":
			case "敌人":
			case "掉落书籍":
				text = Key(item2);
				break;
			default:
				text = null;
				break;
			}
			string key = text;
			if (key == null)
			{
				continue;
			}
			XElement xElement = XElement.Parse(item2.Xml);
			IEnumerable<XElement> source;
			if (!(key == "Book"))
			{
				source = from e in InvitationTable.Tables.Single((InvitationTable t) => t.Key == key).References(xElement)
					where e.Target == target
					select e.Item;
			}
			else
			{
				IEnumerable<XElement> enumerable = xElement.Elements("EquipEffect").Elements("Passive");
				source = enumerable;
			}
			if (source.Any((XElement x) => !x.HasElements && string.IsNullOrWhiteSpace((string?)x.Attribute("Pid")) && x.Value.Trim() == item.Id))
			{
				list.Add(item2);
			}
		}
		return list;
	}
}
