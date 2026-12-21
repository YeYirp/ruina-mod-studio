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
	private void RefreshFieldHints()
	{
		Control[] array = new Control[22]
		{
			CardCost, CardRange, CardRarity, CardPriority, KeypageHp, KeypageBreak, SpeedMin, SpeedMax, SpeedDice, StartLight,
			MaxLight, AddedDraw, PassiveCost, SResist, PResist, HResist, SBResist, PBResist, HBResist, CardArtwork,
			KeypagePassives, BookIcon
		};
		string[] paths = new string[22]
		{
			"Spec/@Cost", "Spec/@Range", "Rarity", "Priority", "EquipEffect/HP", "EquipEffect/Break", "EquipEffect/SpeedMin", "EquipEffect/Speed", "SpeedDiceNum", "EquipEffect/StartPlayPoint",
			"EquipEffect/MaxPlayPoint", "EquipEffect/AddedStartDraw", "Cost", "EquipEffect/SResist", "EquipEffect/PResist", "EquipEffect/HResist", "EquipEffect/SBResist", "EquipEffect/PBResist", "EquipEffect/HBResist", "Artwork",
			"EquipEffect/Passive", "BookIcon"
		};
		bool flag = EnabledFeature("fieldHints");
		int i;
		for (i = 0; i < array.Length; i++)
		{
			ToolTip.SetTip(array[i], flag ? FieldTopics.Single((FieldTopic t) => t.Path == paths[i]).Hint : null);
		}
	}

	private async Task OpenFieldGuide()
	{
		if (!EnabledFeature("fieldGuide"))
		{
			return;
		}
		StudioPanel panel = new StudioPanel("参数速查", "默认值来自编辑器的新建模板。建议值仅供制作起步。未收录或语义不明的扩展字段建议保留原样。");
		List<FieldTopic> topics = FieldTopics.ToList();
		TextBox search = panel.Field("字段名称、含义或文件路径");
		ListBox list = new ListBox
		{
			Height = 188.0
		};
		SelectableTextBlock details = new SelectableTextBlock
		{
			TextWrapping = TextWrapping.Wrap
		};
		panel.Body.Children.Add(list);
		panel.Body.Children.Add(details);
		list.SelectionChanged += (object? _, SelectionChangedEventArgs _) =>
		{
			object selectedItem = list.SelectedItem;
			FieldTopic topic = selectedItem as FieldTopic;
			if ((object)topic == null)
			{
				details.Text = "未找到相符字段。";
			}
			else
			{
				details.Text = topic.Hint;
				if (!EnabledFeature("catalog") || _catalog == null || !_catalog.Items.Any((CatalogItem x) => x.Origin == "原版"))
				{
					details.Text += "\n\n在数据浏览器读取原版数据后，可查看本机示例。";
				}
				else
				{
					foreach (CatalogItem item in _catalog.Items.Where((CatalogItem x) => x.Origin == "原版" && x.Kind == topic.Kind))
					{
						try
						{
							string text2 = topic.Sample(item.Xml);
							if (text2 != null && text2.Length > 0)
							{
								details.Text += $"\n\n原版示例   {item.Name}   ·   ID {item.Id}   ·   {text2}";
								return;
							}
						}
						catch (XmlException)
						{
						}
					}
					details.Text += "\n\n已读取的原版数据未找到该字段。";
				}
			}
		};
		search.TextChanged += (object? _, TextChangedEventArgs _) =>
		{
			Filter();
		};
		Filter();
		StudioPanel.Command(panel.Actions, "前往工作区", () =>
		{
			if (list.SelectedItem is FieldTopic fieldTopic)
			{
				panel.Close(fieldTopic.Page);
			}
		}, primary: true);
		StudioPanel.Command(panel.Actions, "关闭", () =>
		{
			panel.Close();
		});
		if (ActiveFeature("components") && !Program.SafeMode)
		{
			panel.Opened += async (object? _, EventArgs _) =>
			{
				List<FieldTopic> list2 = await AllFieldTopics();
				if (panel.IsVisible && list2.Count != topics.Count)
				{
					object selectedItem = list.SelectedItem;
					topics = list2;
					Filter();
					if (selectedItem != null && list.Items.Contains(selectedItem))
					{
						list.SelectedItem = selectedItem;
					}
				}
			};
		}
		string text = await panel.ShowDialog<string>(this);
		if (text != null)
		{
			ShowPage(text);
		}
		void Filter()
		{
			FieldTopic[] array = topics.Where((FieldTopic t) => EnabledFeature(t.Page) && $"{t} {t.Hint}".Contains(search.Text ?? "", StringComparison.OrdinalIgnoreCase)).ToArray();
			list.ItemsSource = array;
			list.SelectedIndex = ((array.Length == 0) ? (-1) : Math.Max(0, Array.FindIndex(array, (FieldTopic t) => t.Page == _currentPage)));
			if (list.SelectedIndex >= 0)
			{
				list.ScrollIntoView(list.SelectedIndex);
			}
			else
			{
				details.Text = "未找到相符字段。";
			}
		}
	}
}
