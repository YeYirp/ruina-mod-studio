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
	private string CardNames(ModProject project, string id)
	{
		return LocalizationForId(project, "BattleCardNameInfo", "BattlesCards", "_BattleCards.txt", id);
	}

	public void AddCard(ModProject project, string id, string name, string rarity, int cost, string range, string affection, string script, string artwork, int chapter, int priority, IEnumerable<string[]> diceRows, bool? onlyPage = null, bool? exhaust = null)
	{
		SaveCard(project, id, name, rarity, cost, range, affection, script, artwork, chapter, priority, diceRows, add: true, null, onlyPage, exhaust);
	}

	public void UpdateCard(ModProject project, string id, string name, string rarity, int cost, string range, string affection, string script, string artwork, int chapter, int priority, IEnumerable<string[]> diceRows, IReadOnlyList<int?>? sourceIndices = null, bool? onlyPage = null, bool? exhaust = null)
	{
		SaveCard(project, id, name, rarity, cost, range, affection, script, artwork, chapter, priority, diceRows, add: false, sourceIndices, onlyPage, exhaust);
	}

	private void SaveCard(ModProject project, string id, string name, string rarity, int cost, string range, string affection, string script, string artwork, int chapter, int priority, IEnumerable<string[]> diceRows, bool add, IReadOnlyList<int?>? sourceIndices, bool? onlyPage, bool? exhaust)
	{
		CheckIdentity(id, name);
		if (cost < 0)
		{
			throw new InvalidDataException("光芒消耗不能为负数。");
		}
		EditBatch editBatch = new EditBatch(this, project, add ? ("新增战斗书页 " + id) : ("修改战斗书页 " + id));
		XElement xElement = editBatch.Xml(DataPath(project, "CardInfo.xml"), "DiceCardXmlRoot");
		XElement card = Record(xElement, "Card", id, add);
		if (add)
		{
			card.Add(new XElement("Name"));
		}
		if (!File.Exists(ProjectPath(project, "StageModLocalizeInfo.xml")))
		{
			Field(card, "Name", name);
		}
		Field(card, "Artwork", artwork);
		Field(card, "Rarity", rarity);
		XElement spec = Child(card, "Spec");
		spec.SetAttributeValue("Range", range);
		spec.SetAttributeValue("Cost", cost);
		spec.SetAttributeValue("Affection", string.IsNullOrEmpty(affection) ? null : affection);
		SetOption("OnlyPage", onlyPage);
		SetOption("ExhaustOnUse", exhaust);
		Field(card, "Script", script);
		if (add)
		{
			card.Add(new XElement("ScriptDesc"));
		}
		ReconcileDice(Child(card, "BehaviourList"), diceRows.ToArray(), sourceIndices);
		Field(card, "Chapter", chapter.ToString(CultureInfo.InvariantCulture));
		Field(card, "Priority", priority.ToString(CultureInfo.InvariantCulture));
		Field(Description(editBatch.Xml(CardNames(project, id), "BattleCardDescRoot", () => new XElement("BattleCardDescRoot")), "BattleCardDesc", id), "LocalizedName", name);
		editBatch.Commit();
		project.CardCount = xElement.Elements("Card").Count();
		void SetOption(string value, bool? enabled)
		{
			if (enabled.HasValue)
			{
				XElement[] array = (from x in card.Elements("Option")
					where x.Value == value
					select x).ToArray();
				if (enabled.Value && array.Length == 0)
				{
					spec.AddBeforeSelf(new XElement("Option", value));
				}
				if (!enabled.Value)
				{
					array.Remove();
				}
			}
		}
	}

	internal static int?[] MatchDiceRows(IReadOnlyList<string[]> before, IReadOnlyList<string[]> after)
	{
		List<int> list = Enumerable.Range(0, before.Count).ToList();
		int?[] array = new int?[after.Count];
		for (int i = 0; i < after.Count; i++)
		{
			string[] row = after[i];
			int num = list.FindIndex((int k) => row.Select((string value, int col) => value == (before[k].ElementAtOrDefault(col) ?? "")).All((bool equal) => equal));
			if (num >= 0)
			{
				array[i] = list[num];
				list.RemoveAt(num);
			}
		}
		int num2 = 0;
		for (int num3 = 0; num3 < array.Length; num3++)
		{
			if (num2 >= list.Count)
			{
				break;
			}
			ref int? reference = ref array[num3];
			int valueOrDefault = reference.GetValueOrDefault();
			if (!reference.HasValue)
			{
				valueOrDefault = list[num2++];
				reference = valueOrDefault;
			}
		}
		return array;
	}

	private static void ReconcileDice(XElement list, string[][] rows, IReadOnlyList<int?>? sourceIndices)
	{
		string[] keys = new string[9] { "Min", "Dice", "Type", "Detail", "Motion", "EffectRes", "Script", "Desc", "ActionScript" };
		string[] array = new string[9] { "", "", "Atk", "Slash", "J", "", "", "", "" };
		XElement[] original = list.Elements("Behaviour").ToArray();
		if (sourceIndices != null && (sourceIndices.Count != rows.Length || sourceIndices.Any((int? index) =>
		{
			if (index.HasValue)
			{
				int valueOrDefault2 = index.GetValueOrDefault();
				if (valueOrDefault2 >= 0)
				{
					return valueOrDefault2 >= original.Length;
				}
				return true;
			}
			return false;
		})))
		{
			throw new InvalidDataException("原始骰子位置无效。请先保留草稿并重新加载书页。");
		}
		if (sourceIndices == null)
		{
			sourceIndices = MatchDiceRows(original.Select((XElement die) => keys.Select((string key) => die.Attribute(key)?.Value ?? "").ToArray()).ToArray(), rows);
		}
		List<XElement> list2 = new List<XElement>();
		for (int num = 0; num < rows.Length; num++)
		{
			string[] array2 = rows[num];
			if (array2.Length < 2 || array2.Length > keys.Length || !int.TryParse(array2[0], NumberStyles.Integer, CultureInfo.InvariantCulture, out var result) || !int.TryParse(array2[1], NumberStyles.Integer, CultureInfo.InvariantCulture, out var result2))
			{
				throw new InvalidDataException($"第 {num + 1} 行骰子需填写整数范围，最多支持 {keys.Length} 列。");
			}
			if (result > result2)
			{
				throw new InvalidDataException($"第 {num + 1} 行骰子最小值大于最大值。");
			}
			int? num2 = sourceIndices[num];
			object obj;
			if (num2.HasValue)
			{
				int valueOrDefault = num2.GetValueOrDefault();
				obj = original[valueOrDefault];
			}
			else
			{
				obj = null;
			}
			XElement xElement = (XElement)obj;
			XElement xElement2 = ((xElement == null) ? new XElement("Behaviour") : new XElement(xElement));
			for (int num3 = 0; num3 < keys.Length; num3++)
			{
				if (xElement == null || num3 < rows[num].Length)
				{
					string text = rows[num].ElementAtOrDefault(num3) ?? array[num3];
					if (xElement == null || (((string?)xElement2.Attribute(keys[num3])) ?? "") != text)
					{
						xElement2.SetAttributeValue(keys[num3], text);
					}
				}
			}
			list2.Add(xElement2);
		}
		ReplaceRows(list, "Behaviour", list2);
	}

	private static void ReplaceRows(XElement list, string tag, List<XElement> rows)
	{
		XElement[] array = list.Elements(tag).ToArray();
		for (int i = 0; i < array.Length; i++)
		{
			if (i >= rows.Count)
			{
				array[i].Remove();
			}
			else if (!XNode.DeepEquals(array[i], rows[i]))
			{
				array[i].ReplaceWith(rows[i]);
			}
		}
		foreach (XElement item in rows.Skip(array.Length))
		{
			list.Add(item);
		}
	}

	public void DeleteCard(ModProject project, string id)
	{
		EditBatch editBatch = new EditBatch(this, project, "删除战斗书页 " + id);
		XElement xElement = editBatch.Xml(DataPath(project, "CardInfo.xml"), "DiceCardXmlRoot");
		Record(xElement, "Card", id, add: false).Remove();
		string path = CardNames(project, id);
		if (File.Exists(path))
		{
			FindDescription(editBatch.Xml(path, "BattleCardDescRoot"), "BattleCardDesc", id)?.Remove();
		}
		editBatch.Commit();
		project.CardCount = xElement.Elements("Card").Count();
	}

	private static string BookDataPath(ModProject project, bool enemy)
	{
		return DataPath(project, enemy ? "EquipPage_Enemy.xml" : "EquipPage_Librarian.xml");
	}

	private static string BookTextKey(XElement book)
	{
		string text = book.Element("TextId")?.Value.Trim();
		if (!string.IsNullOrEmpty(text))
		{
			return text;
		}
		return (((string?)book.Attribute("ID")) ?? "").Trim();
	}

	private string BookNames(ModProject project, string textId)
	{
		return LocalizationForId(project, "BookDescInfo", "Books", "_Books.txt", textId);
	}

	public void AddKeypage(ModProject project, string id, string name, int hp, int stagger, int speedMin, int speedMax, int startLight, int maxLight, int addedDraw, int speedDice, string icon, int chapter, string rarity, string skin, string sResist, string pResist, string hResist, string sbResist, string pbResist, string hbResist, IEnumerable<string> passives, bool enemy = false, bool? randomFace = null, string? skinType = null)
	{
		SaveKeypage(project, id, name, hp, stagger, speedMin, speedMax, startLight, maxLight, addedDraw, speedDice, icon, chapter, rarity, skin, sResist, pResist, hResist, sbResist, pbResist, hbResist, passives, enemy, add: true, randomFace, skinType);
	}

	public void UpdateKeypage(ModProject project, string id, string name, int hp, int stagger, int speedMin, int speedMax, int startLight, int maxLight, int addedDraw, int speedDice, string icon, int chapter, string rarity, string skin, string sResist, string pResist, string hResist, string sbResist, string pbResist, string hbResist, IEnumerable<string> passives, bool enemy = false, bool? randomFace = null, string? skinType = null)
	{
		SaveKeypage(project, id, name, hp, stagger, speedMin, speedMax, startLight, maxLight, addedDraw, speedDice, icon, chapter, rarity, skin, sResist, pResist, hResist, sbResist, pbResist, hbResist, passives, enemy, add: false, randomFace, skinType);
	}

	private void SaveKeypage(ModProject project, string id, string name, int hp, int stagger, int speedMin, int speedMax, int startLight, int maxLight, int addedDraw, int speedDice, string icon, int chapter, string rarity, string skin, string sResist, string pResist, string hResist, string sbResist, string pbResist, string hbResist, IEnumerable<string> passives, bool enemy, bool add, bool? randomFace, string? skinType)
	{
		CheckIdentity(id, name);
		if (hp < 1 || stagger < 1 || speedDice < 1)
		{
			throw new InvalidDataException("HP、混乱抗性与速度骰数量必须为正整数。");
		}
		if (speedMin < 1 || speedMin > speedMax)
		{
			throw new InvalidDataException("最小速度须为正数，且不能大于最大速度。");
		}
		if (startLight < 0 || startLight > maxLight)
		{
			throw new InvalidDataException("初始光芒不得小于 0 或大于最大光芒。");
		}
		EditBatch editBatch = new EditBatch(this, project, add ? ("新增核心书页 " + id) : ("修改核心书页 " + id));
		XElement xElement = editBatch.Xml(BookDataPath(project, enemy), "BookXmlRoot");
		XElement xElement2 = Record(xElement, "Book", id, add);
		bool renamed = xElement2.Element("Name")?.Value != name;
		Field(xElement2, "Name", name);
		if (string.IsNullOrWhiteSpace(xElement2.Element("TextId")?.Value))
		{
			Field(xElement2, "TextId", id);
		}
		XElement xElement3 = Child(xElement2, "EquipEffect");
		(string, int)[] array = new (string, int)[7]
		{
			("HP", hp),
			("Break", stagger),
			("SpeedMin", speedMin),
			("Speed", speedMax),
			("StartPlayPoint", startLight),
			("MaxPlayPoint", maxLight),
			("AddedStartDraw", addedDraw)
		};
		for (int i = 0; i < array.Length; i++)
		{
			var (tag, num) = array[i];
			Field(xElement3, tag, num.ToString(CultureInfo.InvariantCulture));
		}
		(string, string)[] array2 = new (string, string)[6]
		{
			("SResist", sResist),
			("PResist", pResist),
			("HResist", hResist),
			("SBResist", sbResist),
			("PBResist", pbResist),
			("HBResist", hbResist)
		};
		for (int i = 0; i < array2.Length; i++)
		{
			var (tag2, value) = array2[i];
			Field(xElement3, tag2, value);
		}
		ReconcilePassives(xElement3, passives.ToArray());
		Field(xElement2, "BookIcon", icon);
		Field(xElement2, "Chapter", chapter.ToString(CultureInfo.InvariantCulture));
		Field(xElement2, "Rarity", rarity);
		if (string.IsNullOrWhiteSpace(skin))
		{
			if (!string.IsNullOrWhiteSpace(xElement2.Element("CharacterSkin")?.Value))
			{
				xElement2.Element("CharacterSkin")?.Remove();
				xElement2.Element("CharacterSkinType")?.Remove();
			}
		}
		else
		{
			Field(xElement2, "CharacterSkin", skin);
			if (!string.IsNullOrWhiteSpace(skinType))
			{
				Field(xElement2, "CharacterSkinType", skinType.Trim());
			}
			else if (xElement2.Element("CharacterSkinType") == null)
			{
				Field(xElement2, "CharacterSkinType", "Custom");
			}
		}
		if (randomFace.HasValue && (!bool.TryParse(xElement2.Element("RandomFace")?.Value, out var result) || result != randomFace.Value))
		{
			Field(xElement2, "RandomFace", randomFace.Value ? "true" : "false");
		}
		Field(xElement2, "SpeedDiceNum", speedDice.ToString(CultureInfo.InvariantCulture));
		string textId = BookTextKey(xElement2);
		bool shared = HasOtherBook(editBatch, project, xElement, xElement2, enemy, textId, out var count);
		UpdateName(editBatch.Xml(BookNames(project, textId), "BookDescRoot", () => new XElement("BookDescRoot")));
		string path = DataPath(project, "BookStory.xml");
		if (File.Exists(path))
		{
			UpdateName(editBatch.Xml(path, "BookDescRoot"));
		}
		editBatch.Commit();
		project.KeypageCount = count;
		void UpdateName(XElement descriptions)
		{
			XElement xElement4 = Description(descriptions, "BookDesc", textId, "BookID");
			if ((renamed && !shared) || string.IsNullOrWhiteSpace(xElement4.Element("BookName")?.Value))
			{
				Field(xElement4, "BookName", name);
			}
			Child(xElement4, "TextList");
		}
	}

	private static void ReconcilePassives(XElement equip, IEnumerable<string> passives)
	{
		List<XElement> list = equip.Elements("Passive").ToList();
		List<XElement> list2 = new List<XElement>();
		foreach (string passife in passives)
		{
			string text = passife.Trim();
			if (text.Length == 0)
			{
				continue;
			}
			int num = text.LastIndexOf(':');
			string pid = ((num < 0) ? "" : text.Substring(0, num).Trim());
			string id = text.Substring(num + 1).Trim();
			if (id.Length == 0 || num == 0)
			{
				throw new InvalidDataException("请核对被动的来源及编号。");
			}
			XElement xElement = list.FirstOrDefault((XElement x) => x.Value.Trim() == id && (((string?)x.Attribute("Pid")) ?? "") == pid);
			if (xElement == null && num < 0 && !passives.Any((string x) => x.EndsWith(":" + id, StringComparison.Ordinal)))
			{
				xElement = list.FirstOrDefault((XElement x) => x.Value.Trim() == id);
			}
			if (xElement != null)
			{
				list2.Add(new XElement(xElement));
				list.Remove(xElement);
			}
			else
			{
				list2.Add(new XElement("Passive", (pid.Length > 0) ? new XAttribute("Pid", pid) : null, id));
			}
		}
		ReplaceRows(equip, "Passive", list2);
	}

	private static bool HasOtherBook(EditBatch batch, ModProject project, XElement root, XElement book, bool enemy, string textId, out int count)
	{
		string text = BookDataPath(project, !enemy);
		IEnumerable<XElement> enumerable = root.Elements("Book");
		if (File.Exists(text) && !string.Equals(text, BookDataPath(project, enemy), StringComparison.OrdinalIgnoreCase))
		{
			enumerable = enumerable.Concat(batch.Xml(text, "BookXmlRoot").Elements("Book"));
		}
		count = enumerable.Count();
		return enumerable.Any((XElement other) => other != book && BookTextKey(other) == textId);
	}

	public void DeleteKeypage(ModProject project, string id, bool enemy = false)
	{
		EditBatch editBatch = new EditBatch(this, project, "删除核心书页 " + id);
		XElement xElement = editBatch.Xml(BookDataPath(project, enemy), "BookXmlRoot");
		XElement xElement2 = Record(xElement, "Book", id, add: false);
		string text = BookTextKey(xElement2);
		bool flag = HasOtherBook(editBatch, project, xElement, xElement2, enemy, text, out var count);
		xElement2.Remove();
		if (!flag)
		{
			string[] array = new string[2]
			{
				BookNames(project, text),
				DataPath(project, "BookStory.xml")
			};
			foreach (string path in array)
			{
				if (File.Exists(path))
				{
					FindDescription(editBatch.Xml(path, "BookDescRoot"), "BookDesc", text, "BookID")?.Remove();
				}
			}
		}
		editBatch.Commit();
		project.KeypageCount = count - 1;
	}

	private string PassiveNames(ModProject project, string id)
	{
		return LocalizationForId(project, "PassiveDescInfo", "PassiveDesc", "_PassiveDesc.txt", id);
	}

	public void AddPassive(ModProject project, string id, string name, string rarity, int cost, string script, string description, bool oldInline = false)
	{
		SavePassive(project, id, name, rarity, cost, script, description, add: true, oldInline);
	}

	public void UpdatePassive(ModProject project, string id, string name, string rarity, int cost, string script, string description)
	{
		SavePassive(project, id, name, rarity, cost, script, description, add: false, oldInline: false);
	}

	private void SavePassive(ModProject project, string id, string name, string rarity, int cost, string script, string description, bool add, bool oldInline)
	{
		CheckIdentity(id, name);
		if (cost < 0)
		{
			throw new InvalidDataException("被动消耗不能为负数。");
		}
		EditBatch editBatch = new EditBatch(this, project, add ? ("新增被动 " + id) : ("修改被动 " + id));
		XElement xElement = editBatch.Xml(DataPath(project, "PassiveList.xml"), "PassiveXmlRoot");
		XElement xElement2 = Record(xElement, "Passive", id, add);
		if (add)
		{
			xElement2.Add(new XElement("Negative", "false"), new XElement("IsHide", "false"));
		}
		Field(xElement2, "Rarity", rarity);
		if (add)
		{
			xElement2.Add(new XElement("Lock", "false"), new XElement("CanGivePassive", "true"), new XElement("CanReceivePassive", "true"), new XElement("InnerType", "-1"));
		}
		Field(xElement2, "Cost", cost.ToString(CultureInfo.InvariantCulture));
		Field(xElement2, "Script", script);
		if (oldInline || xElement2.Element("Name") != null)
		{
			Field(xElement2, "Name", name);
		}
		if (oldInline || xElement2.Element("Desc") != null)
		{
			Field(xElement2, "Desc", description);
		}
		XElement parent = Description(editBatch.Xml(PassiveNames(project, id), "PassiveDescRoot", () => new XElement("PassiveDescRoot")), "PassiveDesc", id);
		Field(parent, "Name", name);
		Field(parent, "Desc", description);
		editBatch.Commit();
		project.PassiveCount = xElement.Elements("Passive").Count();
	}

	public void DeletePassive(ModProject project, string id)
	{
		EditBatch editBatch = new EditBatch(this, project, "删除被动 " + id);
		XElement xElement = editBatch.Xml(DataPath(project, "PassiveList.xml"), "PassiveXmlRoot");
		Record(xElement, "Passive", id, add: false).Remove();
		string path = PassiveNames(project, id);
		if (File.Exists(path))
		{
			FindDescription(editBatch.Xml(path, "PassiveDescRoot"), "PassiveDesc", id)?.Remove();
		}
		editBatch.Commit();
		project.PassiveCount = xElement.Elements("Passive").Count();
	}
}
