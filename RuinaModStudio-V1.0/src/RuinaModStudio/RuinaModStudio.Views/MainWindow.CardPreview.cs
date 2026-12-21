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
	public static string ChapterName(int chapter)
	{
		if (chapter < 1 || chapter > ChapterNames.Length)
		{
			return "都市之星";
		}
		return ChapterNames[chapter - 1];
	}

	private void SetCardChapter(int value)
	{
		_cardChapterRaw = value;
		CardChapter.SelectedIndex = ((value >= 1 && value <= 7) ? (value - 1) : 5);
	}

	private int CardChapterValue()
	{
		if (!(CardChapter.SelectedItem is ComboBoxItem { Tag: var tag }) || !int.TryParse(tag?.ToString(), out var result))
		{
			return _cardChapterRaw;
		}
		return result;
	}

	private void SetKeypageChapter(int value)
	{
		_keypageChapterRaw = value;
		KeypageChapter.SelectedIndex = ((value >= 1 && value <= 7) ? (value - 1) : 5);
	}

	private int KeypageChapterValue()
	{
		if (!(KeypageChapter.SelectedItem is ComboBoxItem { Tag: var tag }) || !int.TryParse(tag?.ToString(), out var result))
		{
			return _keypageChapterRaw;
		}
		return result;
	}

	private void SetCardType(string? range, string? affection)
	{
		bool flag;
		switch (affection)
		{
		case "Clash":
		case "Clean":
		case "First":
			flag = true;
			break;
		default:
			flag = false;
			break;
		}
		if (flag)
		{
			range = ((affection == "Clash") ? "FarAreaEach" : ((affection == "Clean") ? "FarArea" : "Near"));
			affection = ((affection == "First") ? "TeamNear" : "Team");
		}
		int num;
		switch (range)
		{
		case "FarArea":
			num = 2;
			break;
		case "FarAreaEach":
			num = 1;
			break;
		case "Near":
			if ((affection == "TeamNear" || affection == "Passive") ? true : false)
			{
				num = 3;
				break;
			}
			goto default;
		default:
			num = 0;
			break;
		}
		int num2 = num;
		switch (range)
		{
		case "Instance":
			num = 2;
			break;
		case "Far":
		case "FarArea":
		case "FarAreaEach":
			num = 1;
			break;
		default:
			num = 0;
			break;
		}
		int num3 = num;
		_originalSpec = (num3, num2, range ?? "Near", affection ?? "");
		CardRange.SelectedIndex = num3;
		CardAffection.SelectedIndex = num2;
		CardRange.IsEnabled = num2 == 0;
	}

	private string CardTypeRange()
	{
		if (SameSpec)
		{
			return _originalSpec.Value.RangeValue;
		}
		string result;
		switch (CardAffection.SelectedIndex)
		{
		case 1:
			result = "FarAreaEach";
			break;
		case 2:
			result = "FarArea";
			break;
		case 3:
			result = "Near";
			break;
		default:
		{
			string text = Selected(CardRange);
			result = ((text != null && text.Length > 0) ? text : "Near");
			break;
		}
		}
		return result;
	}

	private string CardTypeAffection()
	{
		if (SameSpec)
		{
			return _originalSpec.Value.Affection;
		}
		string result;
		switch (CardAffection.SelectedIndex)
		{
		case 1:
		case 2:
			result = "Team";
			break;
		case 3:
			result = "TeamNear";
			break;
		default:
			result = "One";
			break;
		}
		return result;
	}

	private void ClearEffect_Click(object? sender, RoutedEventArgs e)
	{
		if (sender == ClearPageEffect)
		{
			CardScript.Text = "";
		}
		else
		{
			PassiveScript.Text = "";
		}
	}

	private static string CardTypeName(int index)
	{
		return index switch
		{
			1 => "交锋", 
			2 => "清算", 
			3 => "先制近战", 
			_ => "单体", 
		};
	}

	private void CardField_TextChanged(object? sender, TextChangedEventArgs e)
	{
		UpdateCardPreview();
	}

	private void CardRarity_SelectionChanged(object? sender, SelectionChangedEventArgs e)
	{
		UpdateCardPreview();
	}

	private void CardCost_ValueChanged(object? sender, NumericUpDownValueChangedEventArgs e)
	{
		UpdateCardPreview();
	}

	private void CardChapter_SelectionChanged(object? sender, SelectionChangedEventArgs e)
	{
		UpdateCardPreview();
	}

	private void CardRange_SelectionChanged(object? sender, SelectionChangedEventArgs e)
	{
		UpdateCardPreview();
	}

	private void CardAffection_SelectionChanged(object? sender, SelectionChangedEventArgs e)
	{
		if (CardRange != null && CardAffection != null)
		{
			CardRange.IsEnabled = CardAffection.SelectedIndex == 0;
			if (CardAffection.SelectedIndex > 0)
			{
				CardRange.SelectedIndex = ((CardAffection.SelectedIndex != 3) ? 1 : 0);
			}
		}
		UpdateCardPreview();
	}

	private void KeypagePassives_TextChanged(object? sender, TextChangedEventArgs e)
	{
	}

	private async void OpenPresetsFolder_Click(object? sender, RoutedEventArgs e)
	{
		string dir = EffectPresetService.PresetsDirectory;
		Directory.CreateDirectory(dir);
		IStorageProvider storageProvider = StorageProvider;
		await storageProvider.OpenFolderPickerAsync(new FolderPickerOpenOptions
		{
			Title = "效果预设目录",
			AllowMultiple = false,
			SuggestedStartLocation = await StorageProvider.TryGetFolderFromPathAsync(new Uri(dir.TrimEnd(System.IO.Path.DirectorySeparatorChar) + System.IO.Path.DirectorySeparatorChar))
		});
		SetStatus("效果预设目录：" + dir);
	}

	private void ReloadAbilityText()
	{
		try
		{
			_abilityText = ((_project == null) ? new Dictionary<string, string>() : _service.PreviewAbilities(_project));
		}
		catch (Exception ex) when ((ex is IOException || ex is InvalidDataException || ex is UnauthorizedAccessException || ex is XmlException) ? true : false)
		{
			_abilityText.Clear();
		}
	}

	private string PreviewAbility(string? script)
	{
		if (string.IsNullOrWhiteSpace(script))
		{
			return "（暂无使用时效果）";
		}
		string text = script.Trim();
		if (_abilityText.TryGetValue(text, out string value))
		{
			return value;
		}
		if (_formRevisions.TryGetValue("Card", out FormRevision value2) && value2.Data.Element("Script")?.Value.Trim() == text)
		{
			string text2 = value2.Data.Element("ScriptDesc")?.Value.Trim();
			if (text2 != null && text2.Length > 0)
			{
				return text2;
			}
		}
		return "使用时：" + PresetNameForScript(text);
	}

	private void UpdateCardPreview()
	{
		if (CardPreviewName == null || !_settings.LiveCardPreview || !ActiveFeature("cards"))
		{
			return;
		}
		CardPreviewName.Text = (string.IsNullOrWhiteSpace(CardName.Text) ? "（未命名书页）" : CardName.Text);
		CardPreviewCostText.Text = CardCost.Value.GetValueOrDefault().ToString();
		string value = ChapterName(CardChapterValue());
		string text = CardTypeName(CardAffection.SelectedIndex);
		string text2 = CardTypeRange();
		string text3;
		switch (text2)
		{
		case "Far":
		case "FarArea":
		case "FarAreaEach":
			text3 = "远程";
			break;
		case "Near":
			text3 = "近战";
			break;
		case "Instance":
			text3 = "瞬发";
			break;
		default:
			text3 = text2;
			break;
		}
		string value2 = text3;
		CardPreviewMeta.Text = $"{RarityName(Selected(CardRarity))} · {value} · {value2}";
		CardPreviewType.Text = text;
		CardPreviewFrame.BorderBrush = RarityBrush(Selected(CardRarity));
		CardPreviewCost.Background = RarityBrush(Selected(CardRarity));
		CardPreviewName.Foreground = RarityBrush(Selected(CardRarity));
		CardPreviewEffect.Text = PreviewAbility(CardScript.Text);
		List<TextBlock> list = new List<TextBlock>();
		List<string[]> list2;
		try
		{
			list2 = DiceRowCodec.Parse(DiceRows.Text ?? "", validate: false);
		}
		catch (InvalidDataException ex)
		{
			list2 = new List<string[]>();
			list.Add(new TextBlock
			{
				Text = ex.Message,
				TextWrapping = TextWrapping.Wrap,
				FontSize = 11.0
			});
		}
		foreach (string[] item in list2)
		{
			if (item.Length < 4)
			{
				continue;
			}
			string text4 = item[3];
			string text5 = _abilityText.GetValueOrDefault(item.ElementAtOrDefault(6) ?? "") ?? item.ElementAtOrDefault(7);
			if (text4.Contains("Counter", StringComparison.OrdinalIgnoreCase))
			{
				text3 = "#D9B45B";
			}
			else
			{
				bool flag;
				switch (text4)
				{
				case "Guard":
				case "Evade":
				case "Evasion":
					flag = true;
					break;
				default:
					flag = false;
					break;
				}
				text3 = (flag ? "#7FA8E8" : "#E07A7A");
			}
			string s = text3;
			list.Add(new TextBlock
			{
				Text = $"{item[0]}–{item[1]}    {DiceTypeName(text4)}" + ((!string.IsNullOrWhiteSpace(text5)) ? ("\n" + text5) : ""),
				TextWrapping = TextWrapping.Wrap,
				FontSize = 12.0,
				Foreground = new SolidColorBrush(Color.Parse(s)),
				Margin = new Thickness(0.0, 1.0)
			});
		}
		CardPreviewDice.ItemsSource = list;
		try
		{
			string text6 = CardArtwork.Text?.Trim();
			if (!string.IsNullOrWhiteSpace(text6) && _project != null)
			{
				if (System.IO.Path.GetFileName(text6) != text6)
				{
					throw new InvalidDataException();
				}
				string text7 = new string[2]
				{
					ModProjectService.ProjectPath(_project, "Resource", "CombatPageArtwork", text6),
					ModProjectService.ProjectPath(_project, "Artworks", text6)
				}.FirstOrDefault(File.Exists);
				if (text7 != null)
				{
					if (_previewArtPath != text7 || _previewArtStamp != File.GetLastWriteTimeUtc(text7))
					{
						using FileStream stream = File.OpenRead(text7);
						Bitmap source = Bitmap.DecodeToWidth(stream, 420);
						Bitmap obj = CardPreviewArt.Source as Bitmap;
						CardPreviewArt.Source = source;
						_previewArtPath = text7;
						_previewArtStamp = File.GetLastWriteTimeUtc(text7);
						obj?.Dispose();
					}
					CardPreviewArt.IsVisible = true;
					CardPreviewArtHint.IsVisible = false;
					return;
				}
			}
		}
		catch
		{
		}
		_previewArtPath = null;
		Bitmap obj3 = CardPreviewArt.Source as Bitmap;
		CardPreviewArt.Source = null;
		obj3?.Dispose();
		CardPreviewArt.IsVisible = false;
		CardPreviewArtHint.IsVisible = true;
	}

	private static string PresetNameForScript(string script)
	{
		return EffectPresetService.All.FirstOrDefault((EffectPreset p) => string.Equals(p.Script, script.Trim(), StringComparison.OrdinalIgnoreCase))?.Name ?? script;
	}

	private static string RarityName(string tag)
	{
		return tag switch
		{
			"Uncommon" => "精装", 
			"Rare" => "限定", 
			"Unique" => "艺术", 
			_ => "平装", 
		};
	}

	private static IBrush RarityBrush(string rarity)
	{
		return rarity switch
		{
			"Uncommon" => (IBrush)new SolidColorBrush(Color.Parse("#76BCEB")), 
			"Rare" => new SolidColorBrush(Color.Parse("#8B5CF6")), 
			"Unique" => new SolidColorBrush(Color.Parse("#F59E0B")), 
			_ => new SolidColorBrush(Color.Parse("#4CAF50")), 
		};
	}

	private static string DiceTypeName(string detail)
	{
		switch (detail)
		{
		case "Slash":
			return "斩击";
		case "Hit":
			return "打击";
		case "Penetrate":
			return "突刺";
		case "Guard":
			return "招架";
		case "Evade":
		case "Evasion":
			return "闪避";
		case "SlashCounter":
			return "反击·斩击";
		case "HitCounter":
			return "反击·打击";
		case "PenetrateCounter":
			return "反击·突刺";
		case "GuardCounter":
			return "反击·招架";
		case "EvadeCounter":
			return "反击·闪避";
		default:
			return detail;
		}
	}

	private async void PickPagePreset_Click(object? sender, RoutedEventArgs e)
	{
		EffectPreset effectPreset = await new EffectPresetWindow("page").ShowDialog<EffectPreset>(this);
		if (effectPreset != null)
		{
			CardScript.Text = effectPreset.Script;
			SetStatus("已应用使用时效果预设：" + effectPreset.Name);
		}
	}

	private async void PickPassivePreset_Click(object? sender, RoutedEventArgs e)
	{
		EffectPreset effectPreset = await new EffectPresetWindow("passive").ShowDialog<EffectPreset>(this);
		if (effectPreset != null)
		{
			PassiveScript.Text = effectPreset.Script;
			if (!string.IsNullOrWhiteSpace(effectPreset.Description))
			{
				PassiveDescription.Text = effectPreset.Description;
			}
			SetStatus("已应用被动预设：" + effectPreset.Name);
		}
	}

	private async void PickPassives_Click(object? sender, RoutedEventArgs e)
	{
		if (_project == null)
		{
			await ShowErrorAsync("没有项目", "请先新建或打开 Mod。");
			return;
		}
		string text = await new PassivePickerWindow(_project, KeypagePassives.Text ?? "").ShowDialog<string>(this);
		if (text != null)
		{
			KeypagePassives.Text = text;
			SetStatus("已更新核心书页的被动 ID 列表。");
		}
	}
}
