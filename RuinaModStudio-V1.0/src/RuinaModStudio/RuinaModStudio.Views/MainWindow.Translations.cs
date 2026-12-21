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
	private async void Translations_Click(object? sender, RoutedEventArgs e)
	{
		await WithProjectAsync("本地化翻译表", async (ModProject project) =>
		{
			if (XmlDirty || HasFormDrafts)
			{
				SetStatus("翻译表暂未打开。");
				await ShowInfoAsync("有未保存的修改", "请先保存 XML 或书页、被动表单中的修改，再使用翻译表。");
			}
			else
			{
				(bool Export, string Target)? request = await ChooseTranslationAsync(project);
				if (!request.HasValue)
				{
					SetStatus("已取消翻译表操作。");
				}
				else if (request.Value.Export)
				{
					string suggested = ModProjectService.SafeName($"{project.Id}_{project.DefaultLanguage}_{request.Value.Target}");
					string output = await SaveFileAsync("将翻译表保存到 Mod 目录外", suggested, ".csv");
					if (output == null)
					{
						SetStatus("已取消导出。");
					}
					else
					{
						bool flag = File.Exists(output);
						if (flag)
						{
							flag = !(await ConfirmAsync("替换翻译表", "此 CSV 已存在。继续导出会覆盖其中尚未导入的译文。", "替换"));
						}
						if (flag)
						{
							SetStatus("已取消导出，原 CSV 未改动。");
						}
						else
						{
							SetStatus("正在生成翻译表…");
							int value = await Task.Run(() => _service.ExportTranslations(project, request.Value.Target, output));
							SetStatus($"已导出 {value} 条翻译记录。");
							await ShowInfoAsync("翻译表已导出", $"{value} 条记录已写入 {output}\n\n仅填写最后一列「新译文」，空白项会跳过。用 UTF-8 CSV 保存后，再从「翻译表」打开预览。");
						}
					}
				}
				else
				{
					string path = await PickFileAsync("打开 UTF-8 翻译表", new FilePickerFileType("翻译表")
					{
						Patterns = new _003C_003Ez__ReadOnlySingleElementList<string>("*.csv")
					});
					if (path == null)
					{
						SetStatus("已取消导入。");
					}
					else
					{
						SetStatus("正在核对翻译表、原文和已有译文…");
						ModProjectService.TranslationPlan plan = await Task.Run(() => _service.PreviewTranslations(project, path));
						if (plan.Changes.Count == 0)
						{
							SetStatus("没有需要写入的译文。");
							await ShowInfoAsync("无需导入", $"新译文为空 {plan.Empty} 条，与已有译文相同 {plan.Unchanged} 条。项目未改动。");
						}
						else if (!(await ConfirmTranslationsAsync(plan)))
						{
							SetStatus("已取消导入，项目未改动。");
						}
						else
						{
							SetStatus("正在写入目标语言…");
							await Task.Run(() =>
							{
								_service.ApplyTranslations(project, plan, allowOverwrite: true);
							});
							RefreshAfterTranslation();
							SetStatus($"已写入 {plan.Changes.Count} 条 {plan.TargetLanguage} 译文，默认语言仍为 {plan.SourceLanguage}。");
						}
					}
				}
			}
		});
	}

	private static TextBlock TranslationHint(string text)
	{
		return new TextBlock
		{
			Text = text,
			Classes = { "muted" },
			TextWrapping = TextWrapping.Wrap
		};
	}

	private async Task<(bool Export, string Target)?> ChooseTranslationAsync(ModProject project)
	{
		Window dialog = new Window
		{
			Title = "本地化翻译表",
			Width = 610.0,
			MinWidth = 490.0,
			SizeToContent = SizeToContent.Height,
			WindowStartupLocation = WindowStartupLocation.CenterOwner
		};
		TextBox language = new TextBox
		{
			Width = 118.0,
			MaxLength = 32,
			Text = (project.DefaultLanguage.Equals("en", StringComparison.OrdinalIgnoreCase) ? "cn" : "en")
		};
		Button glossary = new Button
		{
			Content = "术语与缺失检查",
			IsVisible = EnabledFeature("glossary")
		};
		glossary.Click += async (object? _, RoutedEventArgs _) =>
		{
			await ShowGlossary(dialog, project, language.Text?.Trim() ?? "");
		};
		Button export = new Button
		{
			Content = "导出 CSV…",
			Classes = { "primary" }
		};
		Button button = new Button
		{
			Content = "打开 CSV 并预览…"
		};
		Button button2 = new Button
		{
			Content = "取消",
			IsCancel = true,
			HorizontalAlignment = HorizontalAlignment.Right
		};
		(bool Export, string Target)? request = null;
		language.TextChanged += (object? _, TextChangedEventArgs _) =>
		{
			Button button3 = glossary;
			bool isEnabled = (export.IsEnabled = !string.IsNullOrWhiteSpace(language.Text) && !project.DefaultLanguage.Equals(language.Text.Trim(), StringComparison.OrdinalIgnoreCase));
			button3.IsEnabled = isEnabled;
		};
		export.Click += (object? _, RoutedEventArgs _) =>
		{
			request = (true, language.Text?.Trim() ?? "");
			dialog.Close();
		};
		button.Click += (object? _, RoutedEventArgs _) =>
		{
			request = (false, "");
			dialog.Close();
		};
		button2.Click += (object? _, RoutedEventArgs _) =>
		{
			dialog.Close();
		};
		dialog.Content = new StackPanel
		{
			Margin = new Thickness(22.0),
			Spacing = 16.0,
			Children = 
			{
				(Control)new TextBlock
				{
					Text = "导出待翻译内容",
					FontSize = 19.0,
					FontWeight = FontWeight.DemiBold
				},
				(Control)TranslationHint("包含战斗书页名称、核心书页名称、被动名称和描述。共享 TextId 的核心书页只导出一条名称。"),
				(Control)new StackPanel
				{
					Orientation = Orientation.Horizontal,
					Spacing = 12.0,
					Children = 
					{
						(Control)new TextBlock
						{
							Text = "源语言  " + project.DefaultLanguage + "    →    目标语言",
							VerticalAlignment = VerticalAlignment.Center
						},
						(Control)language,
						(Control)export
					}
				},
				(Control)glossary,
				(Control)TranslationHint("可填写 en、cn、jp、kr 等其他语言代码。请将 CSV 保存到项目外。"),
				(Control)new Border
				{
					Classes = { "panel" },
					Child = new StackPanel
					{
						Spacing = 10.0,
						Children = 
						{
							(Control)new TextBlock
							{
								Text = "导入译文",
								FontSize = 17.0,
								FontWeight = FontWeight.DemiBold
							},
							(Control)TranslationHint("按文本格式打开 UTF-8 CSV，仅填写「新译文」列。留空会保留原值。原文开头的保护性单引号用于防止表格软件执行公式。"),
							(Control)TranslationHint("导入时从表内读取目标语言。可先核对每条改动，确认后才写入目标语言文件。"),
							(Control)button
						}
					}
				},
				(Control)button2
			}
		};
		await dialog.ShowDialog(this);
		return request;
	}

	internal async Task<bool> ConfirmTranslationsAsync(ModProjectService.TranslationPlan plan)
	{
		IReadOnlyList<ModProjectService.TranslationChange> changes = plan.Changes;
		int existing = Enumerable.Count(changes, (ModProjectService.TranslationChange c) => c.Overwrites);
		Window dialog = new Window
		{
			Title = "预览翻译改动",
			Width = 880.0,
			Height = 580.0,
			MinWidth = 670.0,
			MinHeight = 440.0,
			WindowStartupLocation = WindowStartupLocation.CenterOwner
		};
		bool accepted = false;
		ListBox list = new ListBox
		{
			ItemsSource = changes
		};
		SelectableTextBlock details = new SelectableTextBlock
		{
			TextWrapping = TextWrapping.Wrap
		};
		ScrollViewer scroll = new ScrollViewer
		{
			Content = details
		};
		TextBox search = new TextBox
		{
			PlaceholderText = "搜索 ID、原文或译文"
		};
		CheckBox onlyExisting = new CheckBox
		{
			Content = "仅看替换项",
			IsVisible = (existing > 0)
		};
		CheckBox agree = new CheckBox
		{
			Content = $"允许替换 {existing} 条已有译文",
			IsVisible = (existing > 0)
		};
		Button button = new Button
		{
			Content = "取消",
			IsCancel = true
		};
		Button apply = new Button
		{
			Content = $"写入全部 {changes.Count} 条",
			IsEnabled = (existing == 0),
			Classes = { "primary" }
		};
		list.SelectionChanged += (object? _, SelectionChangedEventArgs _) =>
		{
			if (!(list.SelectedItem is ModProjectService.TranslationChange translationChange))
			{
				details.Text = "";
			}
			else
			{
				details.Text = $"第 {translationChange.Row} 条记录    {translationChange.Category}    {translationChange.Id}    {translationChange.Field}\n{translationChange.File}\n\n原文  ·  {plan.SourceLanguage}\n{translationChange.Source}\n\n已有译文  ·  {plan.TargetLanguage}\n{(translationChange.Overwrites ? translationChange.Previous : "（空）")}\n\n新译文  ·  {plan.TargetLanguage}\n{translationChange.Translation}";
				scroll.Offset = default;
			}
		};
		onlyExisting.IsCheckedChanged += (object? _, RoutedEventArgs _) =>
		{
			Filter();
		};
		search.TextChanged += (object? _, TextChangedEventArgs _) =>
		{
			Filter();
		};
		agree.IsCheckedChanged += (object? _, RoutedEventArgs _) =>
		{
			apply.IsEnabled = agree.IsChecked == true;
		};
		button.Click += (object? _, RoutedEventArgs _) =>
		{
			dialog.Close();
		};
		apply.Click += (object? _, RoutedEventArgs _) =>
		{
			if (existing <= 0 || agree.IsChecked == true)
			{
				accepted = true;
				dialog.Close();
			}
		};
		Grid grid = new Grid
		{
			Margin = new Thickness(20.0),
			RowDefinitions = new RowDefinitions("Auto,Auto,*,Auto"),
			RowSpacing = 12.0
		};
		TextBlock textBlock = new TextBlock
		{
			Text = $"{plan.SourceLanguage}  →  {plan.TargetLanguage}     新增 {changes.Count - existing} 条 · 替换 {existing} 条",
			FontSize = 19.0,
			FontWeight = FontWeight.DemiBold
		};
		TextBlock textBlock2 = TranslationHint($"跳过空白 {plan.Empty} 条、相同译文 {plan.Unchanged} 条。筛选只影响预览，写入时会应用全部改动。");
		Grid grid2 = new Grid
		{
			ColumnDefinitions = new ColumnDefinitions("265,*"),
			ColumnSpacing = 14.0
		};
		Border border = new Border
		{
			Classes = { "panel" },
			Child = scroll
		};
		Grid.SetColumn(border, 1);
		Grid grid3 = new Grid
		{
			RowDefinitions = new RowDefinitions("Auto,*"),
			RowSpacing = 8.0
		};
		Grid.SetRow(list, 1);
		grid3.Children.Add(search);
		grid3.Children.Add(list);
		grid2.Children.Add(grid3);
		grid2.Children.Add(border);
		StackPanel stackPanel = new StackPanel
		{
			Orientation = Orientation.Horizontal,
			Spacing = 12.0,
			HorizontalAlignment = HorizontalAlignment.Right,
			Children = 
			{
				(Control)onlyExisting,
				(Control)agree,
				(Control)button,
				(Control)apply
			}
		};
		Control[] array = new Control[4] { textBlock, textBlock2, grid2, stackPanel };
		foreach (Control control in array)
		{
			Grid.SetRow(control, grid.Children.Count);
			grid.Children.Add(control);
		}
		dialog.Content = grid;
		list.SelectedIndex = 0;
		await dialog.ShowDialog(this);
		return accepted;
		void Filter()
		{
			string term = search.Text?.Trim() ?? "";
			ModProjectService.TranslationChange[] array2 = changes.Where((ModProjectService.TranslationChange c) => (onlyExisting.IsChecked != true || c.Overwrites) && (Match(c.Id) || Match(c.Source) || Match(c.Previous) || Match(c.Translation) || Match(c.Category))).ToArray();
			list.ItemsSource = array2;
			if (array2.Length != 0)
			{
				list.SelectedIndex = 0;
			}
			else
			{
				details.Text = "没有匹配的记录。筛选只影响预览，写入时会应用全部改动。";
			}
			bool Match(string value)
			{
				return value.Contains(term, StringComparison.OrdinalIgnoreCase);
			}
		}
	}
}
