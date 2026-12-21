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
	private async void Transfer_Click(object? sender, RoutedEventArgs e)
	{
		ModProject project = _project;
		if (project == null)
		{
			SetStatus("请先打开目标项目。");
			return;
		}
		if (HasFormDrafts || CodeDirty || XmlDirty)
		{
			SetStatus("请先保存当前草稿。");
			return;
		}
		try
		{
			string text = await PickFolderAsync("选择来源 MOD，仅读取记录和默认语言，不执行代码");
			if (text == null)
			{
				return;
			}
			ModProject source = _service.Open(text);
			StudioPanel panel = new StudioPanel("跨工程复制", source.Title + "   →   " + project.Title + "\n复制选中记录和默认语言文本。脚本、DLL 和编辑器制作参数需另行处理。", 840.0, 710.0);
			RecordGraph graph = await Task.Run(() => _service.ReadGraph(source));
			RecordGraph dest = await Task.Run(() => _service.ReadGraph(project));
			if (_project != project || HasFormDrafts || CodeDirty || XmlDirty)
			{
				return;
			}
			TextBox search = panel.Field("选择起点", "", "搜索接待、书页、被动等");
			ComboBox list = new ComboBox();
			StackPanel fields = new StackPanel
			{
				Spacing = 6.0
			};
			panel.Body.Children.Add(list);
			panel.Body.Children.Add(fields);
			ListBox media = new ListBox
			{
				SelectionMode = SelectionMode.Multiple,
				Height = 155.0
			};
			CheckBox related = new CheckBox
			{
				Content = "自动附带已识别的插图、音效、自定义外观和接待剧情（含匹配的译文）"
			};
			if (EnabledFeature("transferMedia"))
			{
				panel.Body.Children.Add(related);
				string[] array = await Task.Run(() => ModProjectService.TransferMedia(source));
				if (array.Length != 0)
				{
					media.ItemsSource = array;
					panel.Body.Children.Add(new Expander
					{
						Header = $"附带素材 · {array.Length} 个可选，点击多选，保留相对路径",
						Content = media
					});
				}
			}
			RecordKey[] choices = graph.Rows.Keys.ToArray();
			Dictionary<RecordKey, (CheckBox Toggle, TextBox Id)> boxes = new Dictionary<RecordKey, (CheckBox, TextBox)>();
			list.SelectionChanged += (object? _, SelectionChangedEventArgs _) =>
			{
				Dependencies();
			};
			search.TextChanged += (object? _, TextChangedEventArgs _) =>
			{
				Refresh();
			};
			Refresh();
			panel.Run("预览复制", async () =>
			{
				Dictionary<RecordKey, string> mapping = boxes.Where((KeyValuePair<RecordKey, (CheckBox Toggle, TextBox Id)> b) => b.Value.Toggle.IsChecked == true).ToDictionary((KeyValuePair<RecordKey, (CheckBox Toggle, TextBox Id)> b) => b.Key, (KeyValuePair<RecordKey, (CheckBox Toggle, TextBox Id)> b) => b.Value.Id.Text?.Trim() ?? "");
				IList? selectedItems = media.SelectedItems;
				string[] assets = ((selectedItems != null) ? selectedItems.OfType<string>().ToArray() : null) ?? Array.Empty<string>();
				bool includeRelated = EnabledFeature("transferMedia") && related.IsChecked == true;
				ModProjectService.TransferPlan plan = await Task.Run(() => _service.PrepareTransfer(source, project, graph, mapping, assets, includeRelated));
				StudioPanel review = new StudioPanel("确认复制", $"{mapping.Count} 条新增记录，将作为一次项目操作写入。请核对编号和缺失依赖。");
				review.Body.Children.Add(new ListBox
				{
					ItemsSource = plan.Changes,
					Height = 210.0
				});
				review.Body.Children.Add(StudioPanel.Note(string.Join("\n", plan.Warnings)));
				StudioPanel.Command(review.Actions, "返回调整", () =>
				{
					review.Close(false);
				});
				StudioPanel.Command(review.Actions, "确认写入", () =>
				{
					review.Close(true);
				}, primary: true);
				if (await review.ShowDialog<bool>(panel))
				{
					if (_project != project || HasFormDrafts || CodeDirty || XmlDirty)
					{
						throw new IOException("工程已切换或有未保存草稿，请重新预览。");
					}
					await Task.Run(plan.Apply);
					AfterDataChange();
					UpdateProjectUi();
					ResetInvitations();
					panel.Actions.IsEnabled = true;
					panel.Close();
					SetStatus($"已复制 {mapping.Count} 条记录，可撤销。请执行项目检查。");
				}
			}, primary: true);
			await panel.ShowDialog(this);
			void Dependencies()
			{
				boxes.Clear();
				fields.Children.Clear();
				if (list.SelectedIndex < 0)
				{
					return;
				}
				RecordKey recordKey = choices[list.SelectedIndex];
				List<RecordKey> source2 = (from x in graph.Tree(recordKey)
					select x.Key).Prepend(recordKey).Distinct().ToList();
				HashSet<string> hashSet = dest.Rows.Keys.Select((RecordKey x) => x.Id).Concat(source2.Select((RecordKey x) => x.Id)).ToHashSet();
				int num = 1;
				foreach (IGrouping<string, RecordKey> item in from x in source2
					group x by x.Id)
				{
					string text2 = item.Key;
					bool flag = item.Any((RecordKey k) => dest.Rows.ContainsKey(k));
					if (flag)
					{
						while (hashSet.Contains(num.ToString()))
						{
							num++;
						}
						text2 = num.ToString();
						hashSet.Add(text2);
					}
					foreach (RecordKey item2 in item)
					{
						bool flag2 = graph.Rows.ContainsKey(item2);
						CheckBox checkBox = new CheckBox
						{
							Content = graph.Describe(item2),
							IsChecked = flag2,
							IsEnabled = flag2
						};
						TextBox textBox = new TextBox
						{
							Text = text2,
							IsEnabled = flag2
						};
						Grid grid = new Grid
						{
							ColumnDefinitions = new ColumnDefinitions("*,135,120"),
							ColumnSpacing = 8.0
						};
						string text3;
						if (flag2)
						{
							text3 = (flag ? "冲突，建议改号" : "目标 ID");
						}
						else
						{
							text3 = "来源缺项";
						}
						TextBlock textBlock = StudioPanel.Note(text3);
						Grid.SetColumn(textBlock, 1);
						Grid.SetColumn(textBox, 2);
						grid.Children.Add(checkBox);
						grid.Children.Add(textBlock);
						grid.Children.Add(textBox);
						fields.Children.Add(grid);
						boxes[item2] = (checkBox, textBox);
					}
				}
			}
			void Refresh()
			{
				choices = graph.Rows.Keys.Where((RecordKey k) => graph.Describe(k).Contains(search.Text ?? "", StringComparison.OrdinalIgnoreCase)).ToArray();
				list.ItemsSource = choices.Select(graph.Describe).ToArray();
				list.SelectedIndex = ((choices.Length == 0) ? (-1) : 0);
				Dependencies();
			}
		}
		catch (Exception ex)
		{
			await ShowErrorAsync("跨工程复制失败", ex.Message);
		}
	}
}
