using System;
using System.CodeDom.Compiler;
using System.Collections;
using System.Collections.Generic;
using System.Collections.ObjectModel;
using System.ComponentModel;
using System.Diagnostics;
using System.Diagnostics.CodeAnalysis;
using System.Globalization;
using System.IO;
using System.Linq;
using System.Runtime.CompilerServices;
using System.Runtime.InteropServices;
using System.Security.Cryptography;
using System.Text;
using System.Text.Json;
using System.Text.RegularExpressions;
using System.Threading;
using System.Threading.Tasks;
using System.Xml;
using System.Xml.Linq;
using Avalonia;
using Avalonia.Controls;
using Avalonia.Controls.ApplicationLifetimes;
using Avalonia.Controls.Primitives;
using Avalonia.Controls.Shapes;
using Avalonia.Controls.Templates;
using Avalonia.Data;
using Avalonia.Input;
using Avalonia.Input.Platform;
using Avalonia.Interactivity;
using Avalonia.Layout;
using Avalonia.LogicalTree;
using Avalonia.Markup.Xaml;
using Avalonia.Markup.Xaml.MarkupExtensions;
using Avalonia.Markup.Xaml.MarkupExtensions.CompiledBindings;
using Avalonia.Markup.Xaml.XamlIl.Runtime;
using Avalonia.Media;
using Avalonia.Media.Imaging;
using Avalonia.Media.Immutable;
using Avalonia.Platform.Storage;
using Avalonia.Threading;
using AvaloniaEdit;
using AvaloniaEdit.Document;
using AvaloniaEdit.TextMate;
using CompiledAvaloniaXaml;
using RuinaModStudio.Models;
using RuinaModStudio.Services;
using RuinaModStudio.StageReview;
using SkiaSharp;
using TextMateSharp.Grammars;

namespace RuinaModStudio.Views;
public partial class MainWindow
{
	private async void AddCard_Click(object? sender, RoutedEventArgs e)
	{
		await AddCardFromUiAsync(sender, e);
	}

	private async Task AddCardFromUiAsync(object? sender, RoutedEventArgs e)
	{
		if (_project == null)
		{
			await ShowErrorAsync("没有项目", "请先新建或打开 Mod。");
			return;
		}
		try
		{
			string id = Required(CardId.Text, "书页 ID");
			string text = Required(CardName.Text, "书页名称");
			if (!int.TryParse(CardCost.Value?.ToString(), out var result))
			{
				throw new InvalidDataException("光芒消耗无效。");
			}
			IEnumerable<string[]> diceRows = ParseDice(DiceRows.Text ?? "");
			if (CardList.SelectedItem != null)
			{
				throw new InvalidOperationException("请用“保存修改”更新选中项，或先复制为新草稿。");
			}
			CheckFormLanguage(_project);
			_service.AddCard(_project, id, text, Selected(CardRarity), result, CardTypeRange(), CardTypeAffection(), CardScript.Text ?? "", CardArtwork.Text ?? "", CardChapterValue(), (int)CardPriority.Value.GetValueOrDefault(), diceRows, CardOnly.IsChecked, CardExhaust.IsChecked);
			CardSearch.Text = "";
			ReloadList(CardList, "", "CardInfo.xml", "Card", CardId.Text?.Trim());
			AfterDataChange();
			SetStatus("已新增书页：" + text);
			await ShowInfoAsync("书页已创建", "CardInfo.xml 和本地化 BattleCardDesc 已更新。");
		}
		catch (Exception ex)
		{
			await ShowErrorAsync("创建书页失败", ex.Message);
		}
	}

	private async void AddKeypage_Click(object? sender, RoutedEventArgs e)
	{
		await AddKeypageFromUiAsync(sender, e);
	}

	private async Task AddKeypageFromUiAsync(object? sender, RoutedEventArgs e)
	{
		if (_project == null)
		{
			await ShowErrorAsync("没有项目", "请先新建或打开 Mod。");
			return;
		}
		try
		{
			if (KeypageList.SelectedItem != null)
			{
				throw new InvalidOperationException("请用“保存修改”更新选中项，或先复制为新草稿。");
			}
			CheckFormLanguage(_project);
			_service.AddKeypage(_project, Required(KeypageId.Text, "核心书页 ID"), Required(KeypageName.Text, "核心书页名称"), (int)(KeypageHp.Value ?? 100m), (int)(KeypageBreak.Value ?? 50m), (int)(SpeedMin.Value ?? 2m), (int)(SpeedMax.Value ?? 7m), (int)(StartLight.Value ?? 3m), (int)(MaxLight.Value ?? 3m), (int)AddedDraw.Value.GetValueOrDefault(), (int)(SpeedDice.Value ?? 1m), BookIcon.Text ?? "", KeypageChapterValue(), Selected(KeypageRarity), CharacterSkin.Text ?? "", Selected(SResist), Selected(PResist), Selected(HResist), Selected(SBResist), Selected(PBResist), Selected(HBResist), (KeypagePassives.Text ?? "").Split(',', StringSplitOptions.RemoveEmptyEntries | StringSplitOptions.TrimEntries), Selected(KeypageKind) == "Enemy", RandomFace.IsChecked, SkinSource.Text);
			KeypageSearch.Text = "";
			ReloadList(KeypageList, "", KeypageFile, "Book", KeypageId.Text?.Trim());
			AfterDataChange();
			await ShowInfoAsync("核心书页已创建", "已写入核心书页 XML、BookStory.xml 和本地化 Books 文件。");
		}
		catch (Exception ex)
		{
			await ShowErrorAsync("创建核心书页失败", ex.Message);
		}
	}

	private async void AddPassive_Click(object? sender, RoutedEventArgs e)
	{
		await AddPassiveFromUiAsync(sender, e);
	}

	private async Task AddPassiveFromUiAsync(object? sender, RoutedEventArgs e)
	{
		if (_project == null)
		{
			await ShowErrorAsync("没有项目", "请先新建或打开 Mod。");
			return;
		}
		try
		{
			if (PassiveList.SelectedItem != null)
			{
				throw new InvalidOperationException("请用“保存修改”更新选中项，或先复制为新草稿。");
			}
			CheckFormLanguage(_project);
			_service.AddPassive(_project, Required(PassiveId.Text, "被动 ID"), Required(PassiveName.Text, "被动名称"), Selected(PassiveRarity), (int)PassiveCost.Value.GetValueOrDefault(), PassiveScript.Text ?? "", PassiveDescription.Text ?? "");
			PassiveSearch.Text = "";
			ReloadList(PassiveList, "", "PassiveList.xml", "Passive", PassiveId.Text?.Trim());
			AfterDataChange();
			await ShowInfoAsync("被动已创建", "已写入 PassiveList.xml 和本地化 PassiveDesc。");
		}
		catch (Exception ex)
		{
			await ShowErrorAsync("创建被动失败", ex.Message);
		}
	}

	private void RefreshEditorLists()
	{
		ReloadList(CardList, CardSearch.Text, "CardInfo.xml", "Card");
		ReloadList(KeypageList, KeypageSearch.Text, KeypageFile, "Book");
		ReloadList(PassiveList, PassiveSearch.Text, "PassiveList.xml", "Passive");
	}

	private void ReloadList(ListBox list, string? query, string file, string tag, string? selectedId = null)
	{
		if (selectedId == null)
		{
			selectedId = (list.SelectedItem as EditorItem)?.Id;
		}
		list.Items.Clear();
		if (_project == null)
		{
			return;
		}
		try
		{
			string text = ModProjectService.DataPath(_project, file);
			if (!File.Exists(text))
			{
				return;
			}
			Dictionary<string, string> dictionary = new Dictionary<string, string>();
			if (tag != "Book")
			{
				bool flag = tag == "Card";
				foreach (string item in flag ? _service.LocalizationFiles(_project, "BattleCardNameInfo", "BattlesCards", "_BattleCards.txt") : _service.LocalizationFiles(_project, "PassiveDescInfo", "PassiveDesc", "_PassiveDesc.txt"))
				{
					foreach (XElement item2 in XDocument.Load(item).Descendants(flag ? "BattleCardDesc" : "PassiveDesc"))
					{
						XAttribute xAttribute = item2.Attribute("ID");
						if (xAttribute != null)
						{
							XElement xElement = item2.Element(flag ? "LocalizedName" : "Name");
							if (xElement != null)
							{
								dictionary.TryAdd(xAttribute.Value.Trim(), xElement.Value);
							}
						}
					}
				}
			}
			foreach (XElement item3 in XDocument.Load(text).Root?.Elements(tag) ?? Array.Empty<XElement>())
			{
				string text2 = item3.Attribute("ID")?.Value.Trim() ?? "";
				EditorItem editorItem = new EditorItem(text2, text2 + "  ·  " + (dictionary.GetValueOrDefault(text2) ?? item3.Element("Name")?.Value ?? text2));
				if (!Matches(editorItem, query))
				{
					continue;
				}
				list.Items.Add(editorItem);
				if (selectedId == text2)
				{
					_reloadingList = true;
					try
					{
						list.SelectedItem = editorItem;
					}
					finally
					{
						_reloadingList = false;
					}
				}
			}
		}
		catch (Exception ex)
		{
			SetStatus("读取 " + file + " 失败，请检查 XML。" + ex.Message);
		}
		finally
		{
			if (list.SelectedItem == null && selectedId != null)
			{
				if (list == CardList)
				{
					NewCard_Click(null, new RoutedEventArgs());
				}
				else if (list == KeypageList)
				{
					NewKeypage_Click(null, new RoutedEventArgs());
				}
				else
				{
					NewPassive_Click(null, new RoutedEventArgs());
				}
			}
		}
	}

	private async void RefreshEditorLists_Click(object? sender, RoutedEventArgs e)
	{
		string currentPage = _currentPage;
		string text;
		if (currentPage == "cards")
		{
			text = "Card";
		}
		else
		{
			text = ((!(currentPage == "keypages")) ? "Passive" : "Keypage");
		}
		string category = text;
		if (await CanDiscardFormAsync(category))
		{
			if (_currentPage == "cards")
			{
				ReloadList(CardList, CardSearch.Text, "CardInfo.xml", "Card");
			}
			if (_currentPage == "keypages")
			{
				ReloadList(KeypageList, KeypageSearch.Text, KeypageFile, "Book");
			}
			if (_currentPage == "passives")
			{
				ReloadList(PassiveList, PassiveSearch.Text, "PassiveList.xml", "Passive");
			}
		}
	}

	private async void KeypageKind_SelectionChanged(object? sender, SelectionChangedEventArgs e)
	{
		if (_restoringSelection || _project == null || KeypageList == null || KeypageId == null)
		{
			return;
		}
		if (!(await CanDiscardFormAsync("Keypage")))
		{
			_restoringSelection = true;
			try
			{
				KeypageKind.SelectedItem = e.RemovedItems.OfType<ComboBoxItem>().FirstOrDefault();
				return;
			}
			finally
			{
				_restoringSelection = false;
			}
		}
		NewKeypage_Click(null, new RoutedEventArgs());
		ReloadList(KeypageList, KeypageSearch.Text, KeypageFile, "Book");
	}

	private void NewCard_Click(object? sender, RoutedEventArgs e)
	{
		_formRevisions.Remove("Card");
		ReloadAbilityText();
		_diceEdit = null;
		CardList.SelectedItem = null;
		CardId.IsEnabled = true;
		CardId.Text = "";
		CardName.Text = "";
		CardRarity.SelectedIndex = 1;
		CardCost.Value = 1;
		SetCardChapter(6);
		CardPriority.Value = 0m;
		SetCardType("Near", "One");
		CheckBox cardOnly = CardOnly;
		bool? isChecked = (CardExhaust.IsChecked = false);
		cardOnly.IsChecked = isChecked;
		CardScript.Text = "";
		CardArtwork.Text = "";
		DiceRows.Text = "2|6|Atk|Slash|J||||\n3|7|Atk|Hit|H||||";
		UpdateCardPreview();
		MarkFormClean("Card");
	}

	private async void CardList_SelectionChanged(object? sender, SelectionChangedEventArgs e)
	{
		if (_project == null)
		{
			return;
		}
		object selectedItem = CardList.SelectedItem;
		if (!(selectedItem is EditorItem item) || !(await CanSelectAsync("Card", CardList, e)))
		{
			return;
		}
		try
		{
			FormRevision formRevision = LoadFormRevision(_project, "Card", item.Id);
			XElement data = formRevision.Data;
			ReloadAbilityText();
			XElement xElement = data.Element("Spec");
			SetCardChapter(Int(data.Element("Chapter")?.Value, 6));
			CardPriority.Value = Int(data.Element("Priority")?.Value, 0);
			CardId.Text = item.Id;
			CardId.IsEnabled = false;
			CardName.Text = formRevision.Local?.Element("LocalizedName")?.Value ?? data.Element("Name")?.Value ?? "";
			SelectCombo(CardRarity, data.Element("Rarity")?.Value);
			CardCost.Value = ((!int.TryParse((string?)xElement?.Attribute("Cost"), out var result)) ? 1 : result);
			CardOnly.IsChecked = data.Elements("Option").Any((XElement x) => x.Value == "OnlyPage");
			CardExhaust.IsChecked = data.Elements("Option").Any((XElement x) => x.Value == "ExhaustOnUse");
			SetCardType((string?)xElement?.Attribute("Range"), (string?)xElement?.Attribute("Affection"));
			CardScript.Text = data.Element("Script")?.Value ?? "";
			CardArtwork.Text = data.Element("Artwork")?.Value ?? "";
			LoadDice(data);
			UpdateCardPreview();
			MarkFormClean("Card");
		}
		catch (Exception ex)
		{
			NewCard_Click(null, new RoutedEventArgs());
			SetStatus("读取书页失败：" + ex.Message);
		}
	}

	private async void UpdateCard_Click(object? sender, RoutedEventArgs e)
	{
		await UpdateCardFromUiAsync(sender, e);
	}

	private async Task UpdateCardFromUiAsync(object? sender, RoutedEventArgs e)
	{
		if (_project == null || !(CardList.SelectedItem is EditorItem editorItem))
		{
			await ShowErrorAsync("未选择书页", "请先从左侧列表选择要更新的书页。");
			return;
		}
		try
		{
			IEnumerable<string[]> diceRows = ParseDice(DiceRows.Text ?? "");
			CheckFormRevision(_project, "Card", editorItem.Id);
			_service.UpdateCard(_project, editorItem.Id, Required(CardName.Text, "书页名称"), Selected(CardRarity), (int)(CardCost.Value ?? 1m), CardTypeRange(), CardTypeAffection(), CardScript.Text ?? "", CardArtwork.Text ?? "", CardChapterValue(), (int)CardPriority.Value.GetValueOrDefault(), diceRows, DiceSourceIndices, CardOnly.IsChecked, CardExhaust.IsChecked);
			CardSearch.Text = "";
			ReloadList(CardList, "", "CardInfo.xml", "Card", CardId.Text?.Trim());
			AfterDataChange();
			SetStatus("书页已更新，未知 XML 节点已保留。");
		}
		catch (Exception ex)
		{
			await ShowErrorAsync("更新书页失败", ex.Message);
		}
	}

	private async void DeleteCard_Click(object? sender, RoutedEventArgs e)
	{
		if (_project == null)
		{
			return;
		}
		object selectedItem = CardList.SelectedItem;
		if (!(selectedItem is EditorItem item) || !(await AllowDelete(new RecordKey("CardInfo", item.Id))))
		{
			return;
		}
		try
		{
			CheckFormRevision(_project, "Card", item.Id);
			_service.DeleteCard(_project, item.Id);
			NewCard_Click(null, new RoutedEventArgs());
			CardSearch.Text = "";
			ReloadList(CardList, "", "CardInfo.xml", "Card", CardId.Text?.Trim());
			AfterDataChange();
			SetStatus("书页已删除。");
		}
		catch (Exception ex)
		{
			await ShowErrorAsync("删除书页失败", ex.Message);
		}
	}

	private void NewKeypage_Click(object? sender, RoutedEventArgs e)
	{
		_formRevisions.Remove("Keypage");
		KeypageList.SelectedItem = null;
		KeypageId.IsEnabled = true;
		KeypageId.Text = "";
		KeypageName.Text = "";
		KeypageHp.Value = 100;
		KeypageBreak.Value = 50;
		SpeedMin.Value = 2;
		SpeedMax.Value = 7;
		StartLight.Value = 3;
		MaxLight.Value = 3;
		AddedDraw.Value = 0m;
		SpeedDice.Value = 1;
		BookIcon.Text = "";
		CharacterSkin.Text = "";
		SkinSource.Text = "";
		RandomFace.IsChecked = null;
		KeypagePassives.Text = "";
		KeypageRarity.SelectedIndex = 3;
		SetKeypageChapter(6);
		ComboBox[] array = new ComboBox[6] { SResist, PResist, HResist, SBResist, PBResist, HBResist };
		for (int i = 0; i < array.Length; i++)
		{
			array[i].SelectedIndex = 2;
		}
		MarkFormClean("Keypage");
	}

	private async void KeypageList_SelectionChanged(object? sender, SelectionChangedEventArgs e)
	{
		if (_project == null)
		{
			return;
		}
		object selectedItem = KeypageList.SelectedItem;
		if (!(selectedItem is EditorItem item) || !(await CanSelectAsync("Keypage", KeypageList, e)))
		{
			return;
		}
		try
		{
			XElement data = LoadFormRevision(_project, "Keypage", item.Id).Data;
			XElement effect = data.Element("EquipEffect");
			KeypageId.Text = item.Id;
			KeypageId.IsEnabled = false;
			KeypageName.Text = data.Element("Name")?.Value ?? "";
			SetKeypageChapter(Int(data.Element("Chapter")?.Value, 6));
			SelectCombo(SResist, Value("SResist", "Normal"));
			SelectCombo(PResist, Value("PResist", "Normal"));
			SelectCombo(HResist, Value("HResist", "Normal"));
			SelectCombo(SBResist, Value("SBResist", "Normal"));
			SelectCombo(PBResist, Value("PBResist", "Normal"));
			SelectCombo(HBResist, Value("HBResist", "Normal"));
			KeypageHp.Value = Int(Value("HP"), 100);
			KeypageBreak.Value = Int(Value("Break"), 50);
			SpeedMin.Value = Int(Value("SpeedMin"), 2);
			SpeedMax.Value = Int(Value("Speed"), 7);
			StartLight.Value = Int(Value("StartPlayPoint"), 3);
			MaxLight.Value = Int(Value("MaxPlayPoint"), 3);
			AddedDraw.Value = Int(Value("AddedStartDraw"), 0);
			SpeedDice.Value = Int(data.Element("SpeedDiceNum")?.Value, 1);
			BookIcon.Text = data.Element("BookIcon")?.Value ?? "";
			CharacterSkin.Text = data.Element("CharacterSkin")?.Value ?? "";
			SkinSource.Text = data.Element("CharacterSkinType")?.Value ?? "";
			RandomFace.IsChecked = (bool.TryParse(data.Element("RandomFace")?.Value, out var result) ? new bool?(result) : ((bool?)null));
			SelectCombo(KeypageRarity, data.Element("Rarity")?.Value);
			KeypagePassives.Text = string.Join(",", effect?.Elements("Passive").Select((XElement x) =>
			{
				string text = x.Attribute("Pid")?.Value;
				return ((text != null && text.Length > 0) ? (text + ":") : "") + x.Value;
			}) ?? Array.Empty<string>());
			MarkFormClean("Keypage");
			string Value(string name, string fallback = "")
			{
				return effect?.Element(name)?.Value ?? fallback;
			}
		}
		catch (Exception ex)
		{
			NewKeypage_Click(null, new RoutedEventArgs());
			SetStatus("读取核心书页失败：" + ex.Message);
		}
	}

	private async void UpdateKeypage_Click(object? sender, RoutedEventArgs e)
	{
		await UpdateKeypageFromUiAsync(sender, e);
	}

	private async Task UpdateKeypageFromUiAsync(object? sender, RoutedEventArgs e)
	{
		if (_project == null || !(KeypageList.SelectedItem is EditorItem editorItem))
		{
			await ShowErrorAsync("未选择核心书页", "请先从左侧列表选择要更新的核心书页。");
			return;
		}
		try
		{
			CheckFormRevision(_project, "Keypage", editorItem.Id);
			_service.UpdateKeypage(_project, editorItem.Id, Required(KeypageName.Text, "核心书页名称"), (int)(KeypageHp.Value ?? 100m), (int)(KeypageBreak.Value ?? 50m), (int)(SpeedMin.Value ?? 2m), (int)(SpeedMax.Value ?? 7m), (int)(StartLight.Value ?? 3m), (int)(MaxLight.Value ?? 3m), (int)AddedDraw.Value.GetValueOrDefault(), (int)(SpeedDice.Value ?? 1m), BookIcon.Text ?? "", KeypageChapterValue(), Selected(KeypageRarity), CharacterSkin.Text ?? "", Selected(SResist), Selected(PResist), Selected(HResist), Selected(SBResist), Selected(PBResist), Selected(HBResist), (KeypagePassives.Text ?? "").Split(',', StringSplitOptions.RemoveEmptyEntries | StringSplitOptions.TrimEntries), Selected(KeypageKind) == "Enemy", RandomFace.IsChecked, SkinSource.Text);
			KeypageSearch.Text = "";
			ReloadList(KeypageList, "", KeypageFile, "Book", KeypageId.Text?.Trim());
			AfterDataChange();
			SetStatus("核心书页已更新。");
		}
		catch (Exception ex)
		{
			await ShowErrorAsync("更新核心书页失败", ex.Message);
		}
	}

	private async void DeleteKeypage_Click(object? sender, RoutedEventArgs e)
	{
		if (_project == null)
		{
			return;
		}
		object selectedItem = KeypageList.SelectedItem;
		if (!(selectedItem is EditorItem item) || !(await AllowDelete(new RecordKey(System.IO.Path.GetFileNameWithoutExtension(KeypageFile), item.Id))))
		{
			return;
		}
		try
		{
			CheckFormRevision(_project, "Keypage", item.Id);
			_service.DeleteKeypage(_project, item.Id, Selected(KeypageKind) == "Enemy");
			NewKeypage_Click(null, new RoutedEventArgs());
			KeypageSearch.Text = "";
			ReloadList(KeypageList, "", KeypageFile, "Book", KeypageId.Text?.Trim());
			AfterDataChange();
		}
		catch (Exception ex)
		{
			await ShowErrorAsync("删除核心书页失败", ex.Message);
		}
	}

	private void NewPassive_Click(object? sender, RoutedEventArgs e)
	{
		_formRevisions.Remove("Passive");
		PassiveList.SelectedItem = null;
		PassiveId.IsEnabled = true;
		PassiveId.Text = "";
		PassiveName.Text = "";
		PassiveScript.Text = "";
		PassiveDescription.Text = "";
		PassiveRarity.SelectedIndex = 2;
		PassiveCost.Value = 2;
		MarkFormClean("Passive");
	}

	private async void PassiveList_SelectionChanged(object? sender, SelectionChangedEventArgs e)
	{
		if (_project == null)
		{
			return;
		}
		object selectedItem = PassiveList.SelectedItem;
		if (!(selectedItem is EditorItem item) || !(await CanSelectAsync("Passive", PassiveList, e)))
		{
			return;
		}
		try
		{
			FormRevision formRevision = LoadFormRevision(_project, "Passive", item.Id);
			XElement data = formRevision.Data;
			XElement local = formRevision.Local;
			PassiveId.Text = item.Id;
			PassiveId.IsEnabled = false;
			PassiveName.Text = local?.Element("Name")?.Value ?? data.Element("Name")?.Value ?? "";
			PassiveDescription.Text = local?.Element("Desc")?.Value ?? data.Element("Desc")?.Value ?? "";
			SelectCombo(PassiveRarity, data.Element("Rarity")?.Value);
			PassiveCost.Value = Int(data.Element("Cost")?.Value, 0);
			PassiveScript.Text = data.Element("Script")?.Value ?? "";
			MarkFormClean("Passive");
		}
		catch (Exception ex)
		{
			NewPassive_Click(null, new RoutedEventArgs());
			SetStatus("读取被动失败：" + ex.Message);
		}
	}

	private async void UpdatePassive_Click(object? sender, RoutedEventArgs e)
	{
		await UpdatePassiveFromUiAsync(sender, e);
	}

	private async Task UpdatePassiveFromUiAsync(object? sender, RoutedEventArgs e)
	{
		if (_project == null || !(PassiveList.SelectedItem is EditorItem editorItem))
		{
			await ShowErrorAsync("未选择被动", "请先从左侧列表选择要更新的被动。");
			return;
		}
		try
		{
			CheckFormRevision(_project, "Passive", editorItem.Id);
			_service.UpdatePassive(_project, editorItem.Id, Required(PassiveName.Text, "被动名称"), Selected(PassiveRarity), (int)PassiveCost.Value.GetValueOrDefault(), PassiveScript.Text ?? "", PassiveDescription.Text ?? "");
			PassiveSearch.Text = "";
			ReloadList(PassiveList, "", "PassiveList.xml", "Passive", PassiveId.Text?.Trim());
			AfterDataChange();
			SetStatus("被动和本地化描述已更新。");
		}
		catch (Exception ex)
		{
			await ShowErrorAsync("更新被动失败", ex.Message);
		}
	}

	private async void DeletePassive_Click(object? sender, RoutedEventArgs e)
	{
		if (_project == null)
		{
			return;
		}
		object selectedItem = PassiveList.SelectedItem;
		if (!(selectedItem is EditorItem item) || !(await AllowDelete(new RecordKey("Passive", item.Id))))
		{
			return;
		}
		try
		{
			CheckFormRevision(_project, "Passive", item.Id);
			_service.DeletePassive(_project, item.Id);
			NewPassive_Click(null, new RoutedEventArgs());
			PassiveSearch.Text = "";
			ReloadList(PassiveList, "", "PassiveList.xml", "Passive", PassiveId.Text?.Trim());
			AfterDataChange();
		}
		catch (Exception ex)
		{
			await ShowErrorAsync("删除被动失败", ex.Message);
		}
	}

	private static bool Matches(EditorItem item, string? query)
	{
		if (!string.IsNullOrWhiteSpace(query) && !item.Id.Contains(query.Trim(), StringComparison.OrdinalIgnoreCase))
		{
			return item.Label.Contains(query.Trim(), StringComparison.OrdinalIgnoreCase);
		}
		return true;
	}

	private static int Int(string? value, int fallback)
	{
		if (!int.TryParse(value, out var result))
		{
			return fallback;
		}
		return result;
	}

	private static void SelectCombo(ComboBox box, string? value)
	{
		for (int i = 0; i < box.Items.Count; i++)
		{
			if (box.Items[i] is ComboBoxItem { Tag: var tag } comboBoxItem)
			{
				string text = tag?.ToString();
				string text2 = comboBoxItem.Content?.ToString();
				if (text == value || text2 == value)
				{
					box.SelectedIndex = i;
					return;
				}
			}
		}
		if (!string.IsNullOrWhiteSpace(value))
		{
			box.Items.Add(new ComboBoxItem
			{
				Content = value,
				Tag = value
			});
			box.SelectedIndex = box.Items.Count - 1;
		}
		else if (box.Items.Count > 0)
		{
			box.SelectedIndex = 0;
		}
	}
}
