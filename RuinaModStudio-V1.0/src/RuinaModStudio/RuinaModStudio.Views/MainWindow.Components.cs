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
	private async void ComponentManager_Click(object? sender, RoutedEventArgs args)
	{
		if (!EnabledFeature("components"))
		{
			return;
		}
		StudioPanel panel = new StudioPanel("离线组件", "安装本地参数速查补充包。启用后重新打开“参数速查”即可查询。校验可发现文件变化，请自行确认来源可信。", 800.0, 585.0);
		ListBox list = new ListBox
		{
			Height = 200.0
		};
		SelectableTextBlock detail = new SelectableTextBlock
		{
			TextWrapping = TextWrapping.Wrap
		};
		panel.Body.Children.Add(list);
		panel.Body.Children.Add(detail);
		if (!EnabledFeature("fieldGuide"))
		{
			panel.Body.Children.Add(StudioPanel.Note("参数速查已关闭或隐藏。使用已启用的资料前，请先在功能管理中心打开帮助与参数速查。"));
		}
		list.SelectionChanged += (object? _, SelectionChangedEventArgs _) =>
		{
			detail.Text = ((list.SelectedItem is OfflineComponents.Installed installed) ? $"{installed.Error ?? $"{installed.Topics.Length} 条参数说明"}\nSHA-256    {installed.Hash}\n{installed.File}" : "尚未选择组件。可以先导出示例包，再从本地安装。");
		};
		panel.Run("安装组件", async () =>
		{
			string path = (await panel.StorageProvider.OpenFilePickerAsync(new FilePickerOpenOptions
			{
				Title = "选择离线参数速查组件",
				AllowMultiple = false,
				FileTypeFilter = new _003C_003Ez__ReadOnlySingleElementList<FilePickerFileType>(new FilePickerFileType("数据组件")
				{
					Patterns = new _003C_003Ez__ReadOnlyArray<string>(new string[2] { "*.rms-component", "*.zip" })
				})
			})).FirstOrDefault()?.TryGetLocalPath();
			if (path != null)
			{
				OfflineComponents.Installed pack = await Task.Run(() => OfflineComponents.Preview(path));
				StudioPanel confirm = new StudioPanel("安装离线组件", $"{pack.Title}   ·   {pack.Version}   ·   {pack.Id}\n将复制到 RuinaData/Components，默认停用。", 680.0, 470.0);
				confirm.Body.Children.Add(new SelectableTextBlock
				{
					Text = "SHA-256    " + pack.Hash,
					TextWrapping = TextWrapping.Wrap
				});
				confirm.Body.Children.Add(StudioPanel.Note($"共 {pack.Topics.Length} 条。以下最多预览 8 条。"));
				foreach (OfflineComponents.Field item2 in pack.Topics.Take(8))
				{
					confirm.Body.Children.Add(StudioPanel.Note($"{item2.Kind}    {item2.Label}    {item2.Path}"));
				}
				StudioPanel.Command(confirm.Actions, "取消", () =>
				{
					confirm.Close(false);
				});
				StudioPanel.Command(confirm.Actions, "安装", () =>
				{
					confirm.Close(true);
				}, primary: true);
				if (await confirm.ShowDialog<bool>(panel))
				{
					await Task.Run(() => OfflineComponents.Install(path, pack.Hash));
					await Refresh(pack.Id);
					panel.Status.Text = "已安装。选择“启用”后生效。";
				}
			}
		}, primary: true);
		(string, bool?)[] array = new (string, bool?)[3]
		{
			("启用", true),
			("停用", false),
			("移除", null)
		};
		for (int num = 0; num < array.Length; num++)
		{
			var (text, enable) = array[num];
			panel.Run(text, async () =>
			{
				OfflineComponents.Installed item = Selected();
				if (!enable.HasValue)
				{
					StudioPanel confirm = new StudioPanel("移除组件", "移除 " + item.Title + " 的已安装副本。原始安装包、偏好、工程与自定义资料均保留。", 570.0, 390.0);
					StudioPanel.Command(confirm.Actions, "取消", () =>
					{
						confirm.Close(false);
					});
					StudioPanel.Command(confirm.Actions, "移除", () =>
					{
						confirm.Close(true);
					}, primary: true);
					if (!(await confirm.ShowDialog<bool>(panel)))
					{
						return;
					}
				}
				await Task.Run(() =>
				{
					OfflineComponents.Change(item, enable);
				});
				await Refresh(item.Id);
				panel.Status.Text = $"已{text} {item.Title}。";
			});
		}
		panel.Run("校验所选", async () =>
		{
			OfflineComponents.Installed item = Selected();
			try
			{
				await Task.Run(() =>
				{
					OfflineComponents.Verify(item);
				});
			}
			finally
			{
				await Refresh(item.Id);
			}
			panel.Status.Text = "内容格式、字段表与安装文件 SHA-256 校验通过。";
		});
		panel.Run("导出示例包", async () =>
		{
			string path = (await panel.StorageProvider.SaveFilePickerAsync(new FilePickerSaveOptions
			{
				Title = "将参数速查示例保存到新文件",
				SuggestedFileName = "field-samples.rms-component",
				DefaultExtension = "rms-component"
			}))?.TryGetLocalPath();
			if (path != null)
			{
				await Task.Run(() =>
				{
					OfflineComponents.ExportExample(path);
				});
				panel.Status.Text = "已导出 " + path;
			}
		});
		StudioPanel.Command(panel.Actions, "关闭", panel.Close);
		try
		{
			await Refresh();
			await panel.ShowDialog(this);
		}
		catch (Exception ex)
		{
			await ShowErrorAsync("无法打开组件目录", ex.Message);
		}
		async Task Refresh(string? id = null)
		{
			OfflineComponents.Installed[] array2 = await Task.Run(() => OfflineComponents.List());
			list.ItemsSource = array2;
			list.SelectedItem = array2.FirstOrDefault((OfflineComponents.Installed x) => x.Id == id) ?? array2.FirstOrDefault();
			if (array2.Length == 0)
			{
				detail.Text = "尚未安装组件。可以先导出示例包，再从本地安装。";
			}
		}
		OfflineComponents.Installed Selected()
		{
			return (list.SelectedItem as OfflineComponents.Installed) ?? throw new InvalidOperationException("请先选择组件。");
		}
	}

	private async Task<List<FieldTopic>> AllFieldTopics()
	{
		List<FieldTopic> topics = FieldTopics.ToList();
		if (!ActiveFeature("components") || Program.SafeMode)
		{
			return topics;
		}
		try
		{
			OfflineComponents.Installed[] array = await Task.Run(() => OfflineComponents.List(enabledOnly: true));
			foreach (OfflineComponents.Installed pack in array)
			{
				topics.AddRange(pack.Topics.Select((OfflineComponents.Field row) => new FieldTopic(row.Page, row.Kind, row.Label, row.Path, row.Initial, row.Limits, row.Advice + "\n资料组件    " + pack.Title)));
			}
		}
		catch (Exception ex)
		{
			SetStatus("未能加载补充资料。" + ex.Message);
		}
		return topics;
	}

	private void CheckFormLanguage(ModProject project)
	{
		if (_service.Open(project.RootPath).DefaultLanguage != project.DefaultLanguage)
		{
			throw new IOException("磁盘上的默认语言已改变。请先保留草稿，再重新打开项目。");
		}
	}

	private FormRevision ReadFormRevision(ModProject project, string category, string id)
	{
		CheckFormLanguage(project);
		(string, string, string, string, string, string, string) tuple = category switch
		{
			"Card" => ("CardInfo.xml", "Card", "BattleCardNameInfo", "BattlesCards", "_BattleCards.txt", "BattleCardDesc", "ID"), 
			"Keypage" => (KeypageFile, "Book", "BookDescInfo", "Books", "_Books.txt", "BookDesc", "BookID"), 
			"Passive" => ("PassiveList.xml", "Passive", "PassiveDescInfo", "PassiveDesc", "_PassiveDesc.txt", "PassiveDesc", "ID"), 
			_ => throw new ArgumentOutOfRangeException("category"), 
		};
		string item = tuple.Item1;
		string item2 = tuple.Item2;
		string item3 = tuple.Item3;
		string item4 = tuple.Item4;
		string item5 = tuple.Item5;
		string description = tuple.Item6;
		string key = tuple.Item7;
		string text = ModProjectService.DataPath(project, item);
		XElement[] array = (from node in XDocument.Load(text, LoadOptions.PreserveWhitespace).Root.Elements(item2)
			where node.Attribute("ID")?.Value.Trim() == id
			select node).Take(2).ToArray();
		if (array.Length != 1)
		{
			throw new InvalidDataException("ID " + id + " 已移除或存在重复。请保留草稿后刷新列表，检查数据文件。");
		}
		XElement xElement = new XElement(array[0]);
		string textId = ((!(category == "Keypage")) ? id : xElement.Element("TextId")?.Value.Trim());
		if (string.IsNullOrEmpty(textId))
		{
			textId = id;
		}
		string text2 = _service.LocalizationForId(project, item3, item4, item5, textId);
		string text3 = ((category == "Keypage") ? ModProjectService.DataPath(project, "BookStory.xml") : null);
		return new FormRevision(text, xElement, text2, ReadName(text2), text3, ReadName(text3));
		XElement? ReadName(string? path)
		{
			if (path == null || !File.Exists(path))
			{
				return null;
			}
			XElement[] array2 = (from node in XDocument.Load(path).Root.Descendants(description)
				where node.Attribute(key)?.Value.Trim() == textId
				select node).Take(2).ToArray();
			if (array2.Length > 1)
			{
				throw new InvalidDataException($"{System.IO.Path.GetFileName(path)} 存在重复的 {description} ID {textId}。");
			}
			if (array2.Length != 0)
			{
				return new XElement(array2[0]);
			}
			return null;
		}
	}

	private FormRevision LoadFormRevision(ModProject project, string category, string id)
	{
		return _formRevisions[category] = ReadFormRevision(project, category, id);
	}

	private void CheckFormRevision(ModProject project, string category, string id)
	{
		if (!_formRevisions.TryGetValue(category, out FormRevision value) || !value.Matches(ReadFormRevision(project, category, id)))
		{
			throw new IOException("ID " + id + " 的数据、关联文本或文件路径已在磁盘上更改。当前草稿已保留，未写入任何文件。请复制修改或保存模板后，点击“筛选列表”重新载入。");
		}
	}
}
