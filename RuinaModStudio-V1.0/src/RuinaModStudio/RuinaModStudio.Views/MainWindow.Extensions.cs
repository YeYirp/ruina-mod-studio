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
	private EditorExtensions.Package[] Extensions()
	{
		return EditorExtensions.Active(ActiveFeature("editorPlugins"));
	}

	internal void RefreshExtensions()
	{
		PluginManager.IsVisible = EnabledFeature("editorPlugins") && !Program.SafeMode;
		RecoveryCenter.IsVisible = EnabledFeature("recovery") || Program.SafeMode;
		EditorExtensions.Package[] source = Extensions();
		if (_accentFromPlugin)
		{
			if (_settings.ProjectScope != null)
			{
				App.SetThemeResources(Resources, _settings);
			}
			else
			{
				Resources.Remove("AccentBrush");
				Resources.Remove("AccentForegroundBrush");
			}
			_accentFromPlugin = false;
		}
		if (EnabledFeature("pluginThemes"))
		{
			string text = source.LastOrDefault((EditorExtensions.Package x) => x.Accent != null)?.Accent;
			if (text != null)
			{
				Color color = Color.Parse(text);
				Resources["AccentBrush"] = new SolidColorBrush(color);
				Resources["AccentForegroundBrush"] = ((color.R * 299 + color.G * 587 + color.B * 114 > 135000) ? Brushes.Black : Brushes.White);
				_accentFromPlugin = true;
			}
		}
		foreach (KeyValuePair<TextBlock, string> originalLabel in _originalLabels)
		{
			originalLabel.Key.Text = originalLabel.Value;
		}
		_originalLabels.Clear();
		foreach (KeyValuePair<Button, string> originalCommand in _originalCommands)
		{
			originalCommand.Key.Content = originalCommand.Value;
		}
		_originalCommands.Clear();
		if (!EnabledFeature("uiLanguage"))
		{
			return;
		}
		foreach (EditorExtensions.Package item in source.Where((EditorExtensions.Package p) => p.Language != null))
		{
			foreach (var (name, content) in item.Language)
			{
				Button button = this.FindControl<Button>(name);
				if (button != null && button.Content is string value)
				{
					_originalCommands.TryAdd(button, value);
					button.Content = content;
				}
			}
			foreach (Button item2 in Navigation.Children.OfType<Button>())
			{
				if (item2.Tag is string key && item.Language.TryGetValue(key, out string value2) && item2.Content is StackPanel stackPanel)
				{
					TextBlock textBlock = stackPanel.Children.OfType<TextBlock>().FirstOrDefault();
					if (textBlock != null)
					{
						_originalLabels.TryAdd(textBlock, textBlock.Text ?? "");
						textBlock.Text = value2;
					}
				}
			}
		}
	}

	private IReadOnlyList<ValidationFinding> InspectForEditor(ModProject project)
	{
		IReadOnlyList<ValidationFinding> readOnlyList = _service.Inspect(project);
		if (!ActiveFeature("pluginChecks"))
		{
			return readOnlyList;
		}
		EditorExtensions.Package[] array = Extensions();
		if (array.Length != 0)
		{
			List<ValidationFinding> list = new List<ValidationFinding>();
			list.AddRange(readOnlyList);
			list.AddRange(EditorExtensions.Check(_service.Open(project.RootPath), array));
			return new _003C_003Ez__ReadOnlyList<ValidationFinding>(list);
		}
		return readOnlyList;
	}

	private async void PluginManager_Click(object? sender, RoutedEventArgs e)
	{
		if (!EnabledFeature("editorPlugins") || Program.SafeMode)
		{
			return;
		}
		StudioPanel dialog = new StudioPanel("编辑器插件与语言包", "只接受本地声明式数据包。安装后默认停用。授权适用于本机所有启用插件功能的工程。多个包提供相同标签或强调色时，标识排序靠后的生效。", 835.0, 635.0);
		ListBox list = new ListBox
		{
			Height = 174.0
		};
		SelectableTextBlock detail = new SelectableTextBlock
		{
			TextWrapping = TextWrapping.Wrap
		};
		dialog.Body.Children.Add(list);
		dialog.Body.Children.Add(detail);
		list.SelectionChanged += (object? _, SelectionChangedEventArgs _) =>
		{
			detail.Text = ((list.SelectedItem is EditorExtensions.Installed installed) ? (installed.Error ?? ($"{installed.Data.Summary}\nSHA-256   {installed.Hash}\n{installed.Data.Panel}" + LanguageCoverage(installed.Data))) : "可以先导出示例包，再从本地安装。");
		};
		dialog.Run("安装", async () =>
		{
			string file = (await dialog.StorageProvider.OpenFilePickerAsync(new FilePickerOpenOptions
			{
				Title = "安装编辑器插件或导航语言包",
				AllowMultiple = false,
				FileTypeFilter = new _003C_003Ez__ReadOnlySingleElementList<FilePickerFileType>(new FilePickerFileType("编辑器插件")
				{
					Patterns = new _003C_003Ez__ReadOnlySingleElementList<string>("*.rms-plugin")
				})
			})).FirstOrDefault()?.TryGetLocalPath();
			if (file != null)
			{
				EditorExtensions.Installed p = EditorExtensions.Preview(file);
				if (await Ask("安装", p))
				{
					EditorExtensions.Install(file, p.Hash);
					Refresh(p.Id);
					dialog.Status.Text = "已安装，尚未授权。";
				}
			}
		}, primary: true);
		(string, bool?)[] array = new (string, bool?)[3]
		{
			("授权并启用", true),
			("停用", false),
			("移除", null)
		};
		for (int num = 0; num < array.Length; num++)
		{
			var (label, value) = array[num];
			dialog.Run(label, async () =>
			{
				EditorExtensions.Installed p = Selected();
				bool flag = value != false;
				if (flag)
				{
					flag = !(await Ask(label, p));
				}
				if (!flag)
				{
					try
					{
						EditorExtensions.Change(p, value);
					}
					finally
					{
						Refresh(p.Id);
					}
					dialog.Status.Text = p.Id + "   已" + label + "。";
				}
			});
		}
		dialog.Run("打开扩展面板", async () =>
		{
			EditorExtensions.Installed item = Selected();
			if (item.Enabled)
			{
				EditorExtensions.Package package = Extensions().FirstOrDefault((EditorExtensions.Package x) => x.Id == item.Id);
				if ((object)package != null)
				{
					await ShowExtensionPanel(dialog, package);
					return;
				}
			}
			throw new InvalidOperationException("请先核对内容并授权启用。");
		});
		dialog.Run("重新校验", () =>
		{
			Refresh();
			dialog.Status.Text = "已核对授权摘要及数据格式。";
			return Task.CompletedTask;
		});
		bool[] array2 = new bool[2] { false, true };
		foreach (bool language in array2)
		{
			if (language && !EnabledFeature("uiLanguage"))
			{
				continue;
			}
			dialog.Run(language ? "导出英语示例" : "导出插件示例", async () =>
			{
				string text = (await dialog.StorageProvider.SaveFilePickerAsync(new FilePickerSaveOptions
				{
					Title = "导出到新文件",
					DefaultExtension = "rms-plugin",
					SuggestedFileName = (language ? "english.rms-plugin" : "studio-sample.rms-plugin")
				}))?.TryGetLocalPath();
				if (text != null)
				{
					UserDataFile.Write(text, (Stream s) =>
					{
						s.Write(EditorExtensions.Sample(language));
					}, overwrite: false);
					dialog.Status.Text = "已导出 " + text;
				}
			});
		}
		StudioPanel.Command(dialog.Actions, "关闭", dialog.Close);
		try
		{
			Refresh();
			await dialog.ShowDialog(this);
		}
		catch (Exception ex)
		{
			await ShowErrorAsync("无法打开插件", ex.Message);
		}
		async Task<bool> Ask(string verb, EditorExtensions.Installed p)
		{
			StudioPanel confirm = new StudioPanel(verb + "编辑器插件", $"{p.Data?.Title}   ·   {p.Id}\n{p.Data?.Summary}", 640.0, 425.0);
			Controls children = confirm.Body.Children;
			string text;
			if (verb == "安装")
			{
				text = "将副本存入 Plugins/Editor。安装后需单独授权。";
			}
			else
			{
				text = ((!(verb == "授权并启用")) ? "只移除本机安装的插件副本和授权，保留原始安装包及已有工程。" : "请核对来源和摘要。授权后可以影响导航、外观、提示和编辑工具。不会加载 DLL、运行脚本或改动工程。");
			}
			children.Add(StudioPanel.Note(text));
			confirm.Body.Children.Add(new SelectableTextBlock
			{
				Text = "SHA-256   " + p.Hash,
				TextWrapping = TextWrapping.Wrap
			});
			StudioPanel.Command(confirm.Actions, "取消", () =>
			{
				confirm.Close(false);
			});
			StudioPanel.Command(confirm.Actions, verb, () =>
			{
				confirm.Close(true);
			}, primary: true);
			return await confirm.ShowDialog<bool>(dialog);
		}
		static string LanguageCoverage(EditorExtensions.Package data)
		{
			if (data.Language == null)
			{
				return "";
			}
			string[] array3 = EditorExtensions.English.Keys.Except(data.Language.Keys).ToArray();
			if (array3.Length != 0)
			{
				return $"\n未覆盖 {array3.Length} 个标签，将使用其他语言包或中文。\n" + string.Join("、", array3);
			}
			return "\n已覆盖全部可翻译标签。";
		}
		void Refresh(string? id = null)
		{
			EditorExtensions.Installed[] array3 = EditorExtensions.List();
			list.ItemsSource = array3;
			list.SelectedItem = array3.FirstOrDefault((EditorExtensions.Installed x) => x.Id == id) ?? array3.FirstOrDefault();
			if (array3.Length == 0)
			{
				detail.Text = "可以先导出示例包，再从本地安装。";
			}
			if (Application.Current?.ApplicationLifetime is IClassicDesktopStyleApplicationLifetime classicDesktopStyleApplicationLifetime)
			{
				{
					foreach (MainWindow item2 in classicDesktopStyleApplicationLifetime.Windows.OfType<MainWindow>())
					{
						item2.RefreshExtensions();
					}
					return;
				}
			}
			RefreshExtensions();
		}
		EditorExtensions.Installed Selected()
		{
			return (list.SelectedItem as EditorExtensions.Installed) ?? throw new InvalidOperationException("请先选择插件。");
		}
	}

	private async Task ShowExtensionPanel(Window owner, EditorExtensions.Package p)
	{
		StudioPanel panel = new StudioPanel(p.Title, p.Summary);
		if (p.Panel != null)
		{
			panel.Body.Children.Add(StudioPanel.Note(p.Panel));
		}
		if (p.Nodes != null && EnabledFeature("nodes") && EnabledFeature("pluginNodes"))
		{
			panel.Body.Children.Add(StudioPanel.Note("在积木或节点画布中选择扩展预设，可加入主线。\n" + string.Join("\n", p.Nodes.Select((EditorExtensions.Node n) => n.ToString()))));
		}
		if (EnabledFeature("pluginChecks") && _project != null)
		{
			foreach (ValidationFinding item in EditorExtensions.Check(_service.Open(_project.RootPath), new _003C_003Ez__ReadOnlySingleElementList<EditorExtensions.Package>(p)))
			{
				panel.Body.Children.Add(StudioPanel.Note(item.Message));
			}
		}
		if (p.Separator != null && EnabledFeature("story") && EnabledFeature("pluginFormats"))
		{
			TextBox input = panel.Field("对白分隔符为 " + ((p.Separator == "\t") ? "制表符" : p.Separator), "", "每行填写角色、分隔符和对白");
			TextBox output = panel.Field("转换后可复制到剧情工作区");
			TextBox textBox = input;
			TextBox textBox2 = output;
			bool flag = (output.IsReadOnly = true);
			bool acceptsReturn = (textBox2.AcceptsReturn = flag);
			textBox.AcceptsReturn = acceptsReturn;
			TextBox textBox3 = input;
			double height = (output.Height = 100.0);
			textBox3.Height = height;
			input.MaxLength = 65536;
			panel.Run("转换对白", () =>
			{
				output.Text = EditorExtensions.Dialogue(p, input.Text ?? "");
				return Task.CompletedTask;
			}, primary: true);
		}
		EditorExtensions.Image spec = p.Picture;
		if ((object)spec != null && EnabledFeature("images") && EnabledFeature("pluginMedia"))
		{
			panel.Run($"导出 {spec.Width} × {spec.Height} PNG", async () =>
			{
				string source = (await panel.StorageProvider.OpenFilePickerAsync(new FilePickerOpenOptions
				{
					Title = $"选择源图，亮度调整 {spec.Brightness}",
					AllowMultiple = false,
					FileTypeFilter = new _003C_003Ez__ReadOnlySingleElementList<FilePickerFileType>(new FilePickerFileType("图片")
					{
						Patterns = new _003C_003Ez__ReadOnlyArray<string>(new string[3] { "*.png", "*.jpg", "*.jpeg" })
					})
				})).FirstOrDefault()?.TryGetLocalPath();
				if (source != null)
				{
					string file = (await panel.StorageProvider.SaveFilePickerAsync(new FilePickerSaveOptions
					{
						Title = "另存为新图片",
						SuggestedFileName = "copy.png",
						DefaultExtension = "png"
					}))?.TryGetLocalPath();
					if (file != null)
					{
						if (!file.EndsWith(".png", StringComparison.OrdinalIgnoreCase))
						{
							throw new InvalidDataException("请选择新的 PNG 文件名。");
						}
						await Task.Run(() =>
						{
							using SKBitmap sKBitmap = ImageEdit.Open(source);
							byte[] bytes = new ImageEdit(0, 0, sKBitmap.Width, sKBitmap.Height, spec.Width, spec.Height, 0, Mirror: false, Flip: false, spec.Brightness).Render(sKBitmap);
							UserDataFile.Write(file, (Stream s) =>
							{
								s.Write(bytes);
							}, overwrite: false);
						});
						panel.Status.Text = "已输出 " + file;
					}
				}
			});
		}
		StudioPanel.Command(panel.Actions, "关闭", panel.Close);
		await panel.ShowDialog(owner);
	}
}
