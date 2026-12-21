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
	private void LibraryCategory_SelectionChanged(object? sender, SelectionChangedEventArgs e)
	{
		if (TemplateList != null && TemplateDetails != null)
		{
			RefreshTemplates();
		}
	}

	private void RefreshTemplates_Click(object? sender, RoutedEventArgs e)
	{
		RefreshTemplates();
	}

	private void RefreshTemplates()
	{
		TemplateList.Items.Clear();
		_selectedTemplate = null;
		string text = Selected(LibraryCategory);
		if (string.IsNullOrEmpty(text) || !EnabledFeature(text) || !EnabledFeature("library"))
		{
			TemplateDetails.Text = "请先启用对应的编辑功能。";
			return;
		}
		IReadOnlyList<UserTemplate> source;
		try
		{
			source = _templateService.List(text);
		}
		catch (Exception ex)
		{
			TemplateDetails.Text = "无法读取模板库：" + ex.Message;
			return;
		}
		bool tools = EnabledFeature("templateTools");
		foreach (UserTemplate item in source.Where((UserTemplate t) => !tools || OnlyFavorites.IsChecked != true || t.Favorite))
		{
			if (string.IsNullOrWhiteSpace(TemplateSearch.Text) || (tools && item.Tags.Any((string tag) => tag.Contains(TemplateSearch.Text.Trim(), StringComparison.OrdinalIgnoreCase))) || item.Name.Contains(TemplateSearch.Text.Trim(), StringComparison.OrdinalIgnoreCase) || item.Description.Contains(TemplateSearch.Text.Trim(), StringComparison.OrdinalIgnoreCase))
			{
				TemplateList.Items.Add(item);
			}
		}
		TemplateDetails.Text = "模板存储位置：" + _templateService.RootDirectory;
	}

	private async void ExportAllTemplates_Click(object? sender, RoutedEventArgs e)
	{
		IStorageProvider storageProvider = StorageProvider;
		string path = (await storageProvider.SaveFilePickerAsync(new FilePickerSaveOptions
		{
			Title = "备份整个个人模板库",
			SuggestedFileName = "RuinaModStudio-Templates.zip",
			DefaultExtension = "zip",
			FileTypeChoices = new _003C_003Ez__ReadOnlySingleElementList<FilePickerFileType>(new FilePickerFileType("ZIP archive")
			{
				Patterns = new _003C_003Ez__ReadOnlySingleElementList<string>("*.zip")
			}),
			SuggestedStartLocation = await WorkspaceStartAsync()
		}))?.TryGetLocalPath();
		if (path == null)
		{
			return;
		}
		try
		{
			await Task.Run(() =>
			{
				_templateService.ExportAll(path);
			});
			await ShowInfoAsync("模板库备份完成", "已导出至：" + path);
		}
		catch (Exception ex)
		{
			await ShowErrorAsync("模板库备份失败", ex.Message);
		}
	}

	private async void ImportAllTemplates_Click(object? sender, RoutedEventArgs e)
	{
		string path = await PickFileAsync("恢复模板库 ZIP", new FilePickerFileType("ZIP archive")
		{
			Patterns = new _003C_003Ez__ReadOnlySingleElementList<string>("*.zip")
		});
		if (path == null)
		{
			return;
		}
		try
		{
			int value = await Task.Run(() => _templateService.ImportAll(path));
			RefreshTemplates();
			await ShowInfoAsync("模板库恢复完成", $"新增 {value} 个模板，同名模板已另存。");
		}
		catch (Exception ex)
		{
			await ShowErrorAsync("模板库恢复失败", ex.Message);
		}
	}

	private void TemplateList_SelectionChanged(object? sender, SelectionChangedEventArgs e)
	{
		_selectedTemplate = TemplateList.SelectedItem as UserTemplate;
		if (_selectedTemplate != null)
		{
			TemplateDetails.Text = $"{_selectedTemplate.Name}\n分类：{_selectedTemplate.Category}\n创建：{_selectedTemplate.CreatedAt:g}\n更新：{_selectedTemplate.UpdatedAt:g}\n{_selectedTemplate.Description}";
			if (EnabledFeature("templateTools") && _selectedTemplate.Tags.Length != 0)
			{
				TextBlock templateDetails = TemplateDetails;
				templateDetails.Text = templateDetails.Text + "\n标签  " + string.Join(" · ", _selectedTemplate.Tags);
			}
			LibraryTemplateName.Text = _selectedTemplate.Name;
			LibraryTemplateDescription.Text = _selectedTemplate.Description;
		}
	}

	private UserTemplate CaptureCurrentTemplate(string category, bool requireActive = true)
	{
		UserTemplate item = new UserTemplate
		{
			Name = (LibraryTemplateName.Text?.Trim() ?? ""),
			Category = category,
			Description = (LibraryTemplateDescription.Text ?? "")
		};
		switch (category)
		{
		case "Card":
			if (requireActive && _lastEditorPage != "cards")
			{
				throw new InvalidOperationException("请先编辑一张战斗书页，再从模板库保存。");
			}
			Add("Id", CardId.Text);
			Add("Name", CardName.Text);
			Add("Rarity", Selected(CardRarity));
			Add("Cost", CardCost.Value?.ToString());
			Add("Range", CardTypeRange());
			Add("Affection", CardTypeAffection());
			Add("OnlyPage", CardOnly.IsChecked.ToString());
			Add("ExhaustOnUse", CardExhaust.IsChecked.ToString());
			Add("Script", CardScript.Text);
			Add("Chapter", CardChapterValue().ToString());
			Add("Priority", CardPriority.Value?.ToString());
			Add("Artwork", CardArtwork.Text);
			Add("DiceRows", DiceRows.Text);
			break;
		case "Keypage":
			if (requireActive && _lastEditorPage != "keypages")
			{
				throw new InvalidOperationException("请先编辑一个核心书页，再从模板库保存。");
			}
			Add("Kind", Selected(KeypageKind));
			Add("Id", KeypageId.Text);
			Add("Name", KeypageName.Text);
			Add("Chapter", KeypageChapterValue().ToString());
			Add("HP", KeypageHp.Value?.ToString());
			Add("Break", KeypageBreak.Value?.ToString());
			Add("SpeedMin", SpeedMin.Value?.ToString());
			Add("SpeedMax", SpeedMax.Value?.ToString());
			Add("StartLight", StartLight.Value?.ToString());
			Add("MaxLight", MaxLight.Value?.ToString());
			Add("AddedDraw", AddedDraw.Value?.ToString());
			Add("SpeedDice", SpeedDice.Value?.ToString());
			Add("BookIcon", BookIcon.Text);
			Add("CharacterSkin", CharacterSkin.Text);
			Add("SkinType", SkinSource.Text);
			Add("RandomFace", RandomFace.IsChecked?.ToString() ?? "");
			Add("Rarity", Selected(KeypageRarity));
			Add("Passives", KeypagePassives.Text);
			Add("SResist", Selected(SResist));
			Add("PResist", Selected(PResist));
			Add("HResist", Selected(HResist));
			Add("SBResist", Selected(SBResist));
			Add("PBResist", Selected(PBResist));
			Add("HBResist", Selected(HBResist));
			break;
		case "Passive":
			if (requireActive && _lastEditorPage != "passives")
			{
				throw new InvalidOperationException("请先编辑一个被动，再从模板库保存。");
			}
			Add("Id", PassiveId.Text);
			Add("Name", PassiveName.Text);
			Add("Rarity", Selected(PassiveRarity));
			Add("Cost", PassiveCost.Value?.ToString());
			Add("Script", PassiveScript.Text);
			Add("Description", PassiveDescription.Text);
			break;
		case "Code":
			if (requireActive && _lastEditorPage != "code")
			{
				throw new InvalidOperationException("请先编辑一段代码，再从模板库保存。");
			}
			Add("ClassName", CodeClassName.Text);
			Add("Code", CodePreviewEditor.Text);
			Add("Template", Selected(CodeTemplate));
			Add("Value", CodeValue.Value?.ToString());
			Add("DiceType", Selected(CodeDiceType));
			break;
		}
		return item;
		void Add(string key, string? value)
		{
			item.Fields[key] = value ?? "";
		}
	}

	private async void SaveCurrentTemplate_Click(object? sender, RoutedEventArgs e)
	{
		try
		{
			string category = Selected(LibraryCategory);
			UserTemplate template = CaptureCurrentTemplate(category);
			if (string.IsNullOrWhiteSpace(template.Name))
			{
				throw new InvalidOperationException("请填写模板名称。");
			}
			bool flag = _templateService.Exists(category, template.Name);
			if (flag)
			{
				flag = !(await ConfirmAsync("更新模板", "同名模板已存在，是否覆盖？", "覆盖"));
			}
			if (!flag)
			{
				_templateService.Save(template, keepMetadata: true);
				RefreshTemplates();
				SetStatus("模板已保存到个人模板库：" + template.Name);
			}
		}
		catch (Exception ex)
		{
			_ = ShowErrorAsync("保存模板失败", ex.Message);
		}
	}

	private async void ApplyTemplate_Click(object? sender, RoutedEventArgs e)
	{
		UserTemplate template = _selectedTemplate;
		if (template == null || !EnabledFeature(template.Category))
		{
			return;
		}
		try
		{
			Dictionary<string, string> dictionary = ((!EnabledFeature("templateTools")) ? template.Fields : (await ReviewTemplate(template)));
			Dictionary<string, string> fields = dictionary;
			if (fields == null)
			{
				return;
			}
			bool flag = template.Category != "Code";
			if (flag)
			{
				flag = !(await CanDiscardFormAsync(template.Category));
			}
			if (flag)
			{
				return;
			}
			await ApplyFieldsAsync(template.Category, fields);
			SetStatus("已处理模板 " + template.Name + "，请核对草稿后再写入项目。");
		}
		catch (Exception ex)
		{
			await ShowErrorAsync("应用模板失败", ex.Message);
		}
	}

	private async Task ApplyFieldsAsync(string category, Dictionary<string, string> f, bool editing = false)
	{
		switch (category)
		{
		case "Card":
			ShowPage("cards");
			if (!editing)
			{
				NewCard_Click(null, new RoutedEventArgs());
			}
			SetCardChapter(Number("Chapter", 6));
			CardPriority.Value = Number("Priority", 0);
			CardId.IsEnabled = !editing;
			CardId.Text = Get("Id");
			CardName.Text = Get("Name");
			SelectCombo(CardRarity, Get("Rarity"));
			CardCost.Value = Number("Cost", 1);
			SetCardType(Get("Range"), Get("Affection"));
			CardOnly.IsChecked = Get("OnlyPage") == "True";
			CardExhaust.IsChecked = Get("ExhaustOnUse") == "True";
			CardScript.Text = Get("Script");
			CardArtwork.Text = Get("Artwork");
			DiceRows.Text = Get("DiceRows");
			break;
		case "Keypage":
		{
			ShowPage("keypages");
			if (!editing)
			{
				NewKeypage_Click(null, new RoutedEventArgs());
			}
			SelectCombo(KeypageKind, Get("Kind"));
			KeypageId.IsEnabled = !editing;
			SetKeypageChapter(Number("Chapter", 6));
			KeypageId.Text = Get("Id");
			KeypageName.Text = Get("Name");
			KeypageHp.Value = Number("HP", 100);
			KeypageBreak.Value = Number("Break", 50);
			SpeedMin.Value = Number("SpeedMin", 2);
			SpeedMax.Value = Number("SpeedMax", 7);
			StartLight.Value = Number("StartLight", 3);
			MaxLight.Value = Number("MaxLight", 3);
			AddedDraw.Value = Number("AddedDraw", 0);
			SpeedDice.Value = Number("SpeedDice", 1);
			BookIcon.Text = Get("BookIcon");
			CharacterSkin.Text = Get("CharacterSkin");
			SkinSource.Text = Get("SkinType");
			RandomFace.IsChecked = (bool.TryParse(Get("RandomFace"), out var result) ? new bool?(result) : ((bool?)null));
			SelectCombo(KeypageRarity, Get("Rarity"));
			KeypagePassives.Text = Get("Passives");
			SelectCombo(SResist, Get("SResist", "Normal"));
			SelectCombo(PResist, Get("PResist", "Normal"));
			SelectCombo(HResist, Get("HResist", "Normal"));
			SelectCombo(SBResist, Get("SBResist", "Normal"));
			SelectCombo(PBResist, Get("PBResist", "Normal"));
			SelectCombo(HBResist, Get("HBResist", "Normal"));
			break;
		}
		case "Passive":
			ShowPage("passives");
			if (!editing)
			{
				NewPassive_Click(null, new RoutedEventArgs());
			}
			PassiveId.IsEnabled = !editing;
			PassiveId.Text = Get("Id");
			PassiveName.Text = Get("Name");
			SelectCombo(PassiveRarity, Get("Rarity"));
			PassiveCost.Value = Number("Cost", 0);
			PassiveScript.Text = Get("Script");
			PassiveDescription.Text = Get("Description");
			break;
		case "Code":
			if (await CanReplaceCodeAsync())
			{
				ShowPage("code");
				CodeClassName.Text = Get("ClassName");
				SelectCombo(CodeTemplate, Get("Template"));
				CodeValue.Value = Number("Value", 1);
				SelectCombo(CodeDiceType, Get("DiceType"));
				SetCode(null, Get("Code"));
			}
			break;
		}
		string Get(string key, string fallback = "")
		{
			if (!f.TryGetValue(key, out string value))
			{
				return fallback;
			}
			return value;
		}
		int Number(string key, int fallback)
		{
			if (!int.TryParse(Get(key), out var result2))
			{
				return fallback;
			}
			return result2;
		}
	}

	private async void DeleteTemplate_Click(object? sender, RoutedEventArgs e)
	{
		if (_selectedTemplate != null && await ConfirmAsync("删除个人模板", "确定删除模板“" + _selectedTemplate.Name + "”？"))
		{
			try
			{
				_templateService.Delete(_selectedTemplate);
			}
			catch (Exception ex)
			{
				await ShowErrorAsync("删除模板失败", ex.Message);
				return;
			}
			RefreshTemplates();
		}
	}

	private async void ImportTemplate_Click(object? sender, RoutedEventArgs e)
	{
		string text = await PickFileAsync("导入模板 JSON", new FilePickerFileType("JSON")
		{
			Patterns = new _003C_003Ez__ReadOnlySingleElementList<string>("*.json")
		});
		if (text == null)
		{
			return;
		}
		try
		{
			UserTemplate userTemplate = _templateService.Import(text);
			SelectCombo(LibraryCategory, userTemplate.Category);
			RefreshTemplates();
			SetStatus("已导入模板：" + userTemplate.Name);
		}
		catch (Exception ex)
		{
			await ShowErrorAsync("导入模板失败", ex.Message);
		}
	}

	private async void ExportTemplate_Click(object? sender, RoutedEventArgs e)
	{
		if (_selectedTemplate == null)
		{
			return;
		}
		IStorageProvider storageProvider = StorageProvider;
		string text = (await storageProvider.SaveFilePickerAsync(new FilePickerSaveOptions
		{
			Title = "导出模板 JSON",
			SuggestedFileName = ModProjectService.SafeName(_selectedTemplate.Name) + ".json",
			DefaultExtension = "json",
			FileTypeChoices = new _003C_003Ez__ReadOnlySingleElementList<FilePickerFileType>(new FilePickerFileType("JSON")
			{
				Patterns = new _003C_003Ez__ReadOnlySingleElementList<string>("*.json")
			}),
			SuggestedStartLocation = await WorkspaceStartAsync()
		}))?.TryGetLocalPath();
		if (text != null)
		{
			try
			{
				_templateService.Export(_selectedTemplate, text);
			}
			catch (Exception ex)
			{
				await ShowErrorAsync("导出模板失败", ex.Message);
				return;
			}
			SetStatus("模板 JSON 已导出。");
		}
	}
}
