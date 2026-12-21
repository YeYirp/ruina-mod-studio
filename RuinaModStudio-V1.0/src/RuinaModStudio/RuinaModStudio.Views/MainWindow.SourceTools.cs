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
	private async void SourceTools_Click(object? sender, RoutedEventArgs e)
	{
		if (_busy || _pluginBuild != null || !EnabledFeature("code") || !(sender is Button { IsVisible: not false }))
		{
			return;
		}
#if LITE
		try
		{
			ModProject project = _project;
			if (project == null)
			{
				SetStatus("请先打开工程。");
				return;
			}
			if (sender == CodeTrace)
			{
				if (CodeDirty)
				{
					SetStatus("请先保存 C# 草稿。");
				}
				else
				{
					await TraceSource(project);
				}
				return;
			}
			string file = _currentCodePath;
			if (file == null)
			{
				SetStatus("请先打开或保存工程内的脚本。");
				return;
			}
			string relativePath = System.IO.Path.GetRelativePath(project.RootPath, file);
			file = ModProjectService.ProjectPath(project, relativePath);
			if (!file.EndsWith(".cs", StringComparison.OrdinalIgnoreCase))
			{
				throw new InvalidDataException("请选择 C# 文件。");
			}
			if (sender == SourceDiff)
			{
				await CompareSource(project, file, relativePath);
				return;
			}
			if (CodeDirty || File.ReadAllText(file) != _originalCode)
			{
				throw new IOException("请先保存草稿或重新加载磁盘版本。");
			}
			if (sender == SourceIde && await ConfirmAsync("使用外部编辑器", "将交给系统关联的程序打开 " + relativePath + "。修改后请重新载入。", "打开"))
			{
				Process.Start(new ProcessStartInfo(file)
				{
					UseShellExecute = true
				});
			}
		}
		catch (Exception ex)
		{
			await ShowErrorAsync("C# 工作区", ex.Message);
		}
#else
		StudioPanel panel;
		ListBox list;
		try
		{
			ModProject project = _project;
			if (project == null)
			{
				SetStatus("请先打开工程。");
				return;
			}
			if (sender == CompilerRefs)
			{
				await EditReferences(project);
				return;
			}
			if (sender == CodeTrace)
			{
				if (CodeDirty)
				{
					SetStatus("请先保存 C# 草稿。");
				}
				else
				{
					await TraceSource(project);
				}
				return;
			}
			string file = _currentCodePath;
			if (file == null)
			{
				SetStatus("请先打开或保存工程内的脚本。");
				return;
			}
			string relative = System.IO.Path.GetRelativePath(project.RootPath, file);
			file = ModProjectService.ProjectPath(project, relative);
			if (!file.EndsWith(".cs", StringComparison.OrdinalIgnoreCase))
			{
				throw new InvalidDataException("请选择 C# 文件。");
			}
			if (sender == SourceDiff)
			{
				await CompareSource(project, file, relative);
				return;
			}
			if (CodeDirty || File.ReadAllText(file) != _originalCode)
			{
				throw new IOException("请先保存草稿或重新加载磁盘版本。");
			}
			if (sender == SourceIde)
			{
				if (await ConfirmAsync("使用外部编辑器", "将交给系统关联的程序打开 " + relative + "。修改后请重新载入。", "打开"))
				{
					Process.Start(new ProcessStartInfo(file)
					{
						UseShellExecute = true
					});
				}
				return;
			}
			string text = GameCatalog.Locate(_settings.GameDirectory);
			if (text == null)
			{
				text = await PickFolderAsync("请选择游戏根目录");
			}
			string game = text;
			if (game == null)
			{
				return;
			}
			int caret = CodePreviewEditor.CaretOffset;
			SetBusy(busy: true);
			SourceAnalysis analysis;
			try
			{
				analysis = await Task.Run(() => new SourceAnalysis(game, project, relative, caret));
			}
			finally
			{
				SetBusy(busy: false);
			}
			if (CodeDirty || project != _project || _currentCodePath != file)
			{
				return;
			}
			panel = new StudioPanel("定义与引用", analysis.Description + "   ·   仅列出工程 Code 内可解析的标识符。", 880.0, 660.0);
			list = new ListBox
			{
				ItemsSource = analysis.Hits,
				Height = 190.0,
				SelectedIndex = 0
			};
			panel.Body.Children.Add(list);
			if (!analysis.Hits.Any((SymbolHit h) => h.Definition))
			{
				panel.Body.Children.Add(StudioPanel.Note("工程外的定义可通过游戏 API 检索。"));
			}
			list.DoubleTapped += (object? _, TappedEventArgs _) =>
			{
				Navigate();
			};
			StudioPanel.Command(panel.Actions, "跳到选中位置", Navigate, primary: true);
			if (analysis.CanRename)
			{
				TextBox field = panel.Field("新名称    ·    不改动字符串、反射引用、注释或工程外调用");
				SelectableTextBlock preview = new SelectableTextBlock
				{
					TextWrapping = TextWrapping.Wrap
				};
				panel.Body.Children.Add(preview);
				SourceChange[] changes = null;
				Button apply = null;
				field.TextChanged += (object? _, TextChangedEventArgs _) =>
				{
					changes = null;
					preview.Text = "";
					apply.IsEnabled = false;
				};
				panel.Run("预览重命名", async () =>
				{
					string name = field.Text?.Trim() ?? "";
					SourceChange[] array = await Task.Run(() => analysis.Rename(name));
					if (!(name != field.Text?.Trim()))
					{
						changes = array;
						preview.Text = string.Join("\n", array.Select((SourceChange edit) => edit.File + "\n" + SourceWorkspace.Preview(edit.Before, edit.After)));
						apply.IsEnabled = true;
						panel.Status.Text = $"预览通过，将改动 {array.Length} 个文件。";
					}
				});
				apply = StudioPanel.Command(panel.Actions, "确认改名并保存", () =>
				{
					if (changes == null || CodeDirty || _project != project)
					{
						return;
					}
					try
					{
						_service.ApplySourceChanges(project, changes);
						SetCode(file, File.ReadAllText(file));
						UpdateHistory();
						InvalidateChecks();
						panel.Close();
						SetStatus("已保存重命名结果。请检查反射引用、外部调用和编译输出。");
					}
					catch (Exception ex2)
					{
						panel.Status.Text = ex2.Message;
					}
				});
				apply.IsEnabled = false;
			}
			else
			{
				panel.Status.Text = "公开符号、类和游戏回调只提供导航。";
			}
			StudioPanel.Command(panel.Actions, "关闭", () =>
			{
				panel.Close();
			});
			SymbolHit symbolHit = await panel.ShowDialog<SymbolHit>(this);
			if ((object)symbolHit != null && !CodeDirty && project == _project)
			{
				string path = ModProjectService.ProjectPath(project, symbolHit.File);
				string text2 = File.ReadAllText(path);
				if (symbolHit.Offset + symbolHit.Length > text2.Length)
				{
					throw new IOException("源码已改变，请重新定位。");
				}
				SetCode(path, text2);
				CodePreviewEditor.Select(symbolHit.Offset, symbolHit.Length);
				CodePreviewEditor.ScrollTo(symbolHit.Line, 1);
				CodePreviewEditor.Focus();
			}
		}
		catch (Exception ex)
		{
			await ShowErrorAsync("C# 工作区", ex.Message);
		}
		void Navigate()
		{
			if (list.SelectedItem is SymbolHit dialogResult)
			{
				panel.Close(dialogResult);
			}
		}
	}

	private async Task EditReferences(ModProject project)
	{
		string path = SourceWorkspace.ReferenceFile(project);
		HashSet<string> hashSet = SourceWorkspace.ProjectReferences(project).ToHashSet(StringComparer.OrdinalIgnoreCase);
		string original = (File.Exists(path) ? File.ReadAllText(path) : null);
		string path2 = ModProjectService.ProjectPath(project, "Assemblies");
		IEnumerable<string> enumerable2;
		if (!Directory.Exists(path2))
		{
			IEnumerable<string> enumerable = Array.Empty<string>();
			enumerable2 = enumerable;
		}
		else
		{
			enumerable2 = from f in Directory.EnumerateFiles(path2, "*.dll")
				where !string.Equals(System.IO.Path.GetFileName(f), OfflineCompiler.DllName(project), StringComparison.OrdinalIgnoreCase)
				select f;
		}
		IEnumerable<string> second = enumerable2;
		StudioPanel panel = new StudioPanel("离线编译引用", "游戏基础引用自动加载。以下选择仅影响内置 C# 编译和符号分析，不运行 DLL 或更改外部工程。");
		List<CheckBox> choices = new List<CheckBox>();
		foreach (string item2 in hashSet.Union(second, StringComparer.OrdinalIgnoreCase).Order())
		{
			bool flag = File.Exists(item2);
			CheckBox item = new CheckBox
			{
				Content = System.IO.Path.GetFileName(item2) + (flag ? "" : "  ·  缺失"),
				Tag = System.IO.Path.GetFileName(item2),
				IsChecked = (hashSet.Contains(item2) & flag),
				IsEnabled = flag
			};
			panel.Body.Children.Add(item);
			choices.Add(item);
		}
		if (choices.Count == 0)
		{
			panel.Body.Children.Add(StudioPanel.Note("Assemblies 下暂无可选 DLL。"));
		}
		StudioPanel.Command(panel.Actions, "保存选择", () =>
		{
			try
			{
				_service.SaveCompilerReferences(project, (from x in choices
					where x.IsChecked == true
					select (string)x.Tag).ToArray(), original);
				UpdateHistory();
				InvalidateChecks();
				panel.Close();
			}
			catch (Exception ex)
			{
				panel.Status.Text = ex.Message;
			}
		}, primary: true);
		StudioPanel.Command(panel.Actions, "取消", () =>
		{
			panel.Close();
		});
		await panel.ShowDialog(this);
#endif
	}

	private async Task TraceSource(ModProject project, string? stackText = null)
	{
		StudioPanel panel = new StudioPanel("堆栈定位", "粘贴含 .cs:line 12、.cs:12 或 .cs(12,3) 的调用堆栈。按文件名匹配工程 Code 下的脚本，同名时请核对路径。");
		TextBox input = new TextBox
		{
			AcceptsReturn = true,
			MinHeight = 120.0,
			MaxHeight = 170.0,
			MaxLength = 65536
		};
		ListBox hits = new ListBox
		{
			Height = 200.0
		};
		panel.Body.Children.Add(input);
		panel.Body.Children.Add(hits);
		if (stackText != null)
		{
			input.Text = stackText;
			SourceWorkspace.Frame[] array = await Task.Run(() => SourceWorkspace.Trace(project, stackText));
			hits.ItemsSource = array;
			hits.SelectedIndex = ((array.Length == 0) ? (-1) : 0);
			panel.Status.Text = $"找到 {array.Length} 处候选位置。匹配文件名无法判定错误来源。";
		}
		panel.Run("查找", async () =>
		{
			string stack = input.Text ?? "";
			SourceWorkspace.Frame[] array2 = await Task.Run(() => SourceWorkspace.Trace(project, stack));
			hits.ItemsSource = array2;
			hits.SelectedIndex = ((array2.Length == 0) ? (-1) : 0);
			panel.Status.Text = $"找到 {array2.Length} 处候选位置，最多显示 100 条。";
		}, primary: true);
		hits.DoubleTapped += (object? _, TappedEventArgs _) =>
		{
			Select();
		};
		StudioPanel.Command(panel.Actions, "跳到选中行", Select);
		StudioPanel.Command(panel.Actions, "关闭", () =>
		{
			panel.Close();
		});
		SourceWorkspace.Frame frame = await panel.ShowDialog<SourceWorkspace.Frame>(this);
		if ((object)frame != null && project == _project && !CodeDirty)
		{
			string path = ModProjectService.ProjectPath(project, frame.Path);
			SetCode(path, File.ReadAllText(path));
			ShowPage("code");
			TextDocument document = CodePreviewEditor.Document;
			DocumentLine lineByNumber = document.GetLineByNumber(Math.Min(frame.Line, document.LineCount));
			CodePreviewEditor.Select(lineByNumber.Offset, lineByNumber.Length);
			CodePreviewEditor.ScrollTo(lineByNumber.LineNumber, 1);
			CodePreviewEditor.Focus();
		}
		void Select()
		{
			if (hits.SelectedItem is SourceWorkspace.Frame dialogResult)
			{
				panel.Close(dialogResult);
			}
		}
	}

	private async Task CompareSource(ModProject project, string file, string relative)
	{
		string draft = CodePreviewEditor.Text;
		StudioPanel dialog = new StudioPanel("脚本差异与快照", relative + "    ·    左侧标记 − 为所选版本，+ 为当前草稿。恢复后仍需手动保存。", 880.0, 620.0);
		string folder = System.IO.Path.Combine(PortableLayout.Backups, "Source", ModProjectService.ProjectKey(project.RootPath), ModProjectService.ProjectKey(file));
		ModProjectService.RequireWritableDestination(folder);
		string[] copies = (Directory.Exists(folder) ? Directory.GetFiles(folder, "*.snapshot").OrderDescending().ToArray() : Array.Empty<string>());
		ComboBox versions = new ComboBox
		{
			ItemsSource = new string[1] { "当前磁盘文件" }.Concat(copies.Select((string x) => System.IO.Path.GetFileNameWithoutExtension(x))).ToArray()
		};
		SelectableTextBlock diff = new SelectableTextBlock
		{
			TextWrapping = TextWrapping.Wrap
		};
		dialog.Body.Children.Add(versions);
		dialog.Body.Children.Add(diff);
		string source = null;
		versions.SelectionChanged += (object? _, SelectionChangedEventArgs _) =>
		{
			try
			{
				source = null;
				string path = ((versions.SelectedIndex <= 0) ? file : copies[versions.SelectedIndex - 1]);
				ModProjectService.RequireWritableDestination(path);
				source = File.ReadAllText(path);
				diff.Text = SourceWorkspace.Preview(source, draft);
			}
			catch (Exception ex)
			{
				diff.Text = ex.Message;
			}
		};
		versions.SelectedIndex = 0;
		StudioPanel.Command(dialog.Actions, "保存草稿快照", () =>
		{
			try
			{
				string text2 = System.IO.Path.Combine(folder, DateTime.Now.ToString("yyyy-MM-dd_HH-mm-ss-fff") + ".snapshot");
				UserDataFile.Write(text2, (Stream stream) =>
				{
					stream.Write(Encoding.UTF8.GetBytes(draft));
				}, overwrite: false);
				SetStatus("已保存快照 " + text2);
				dialog.Close();
			}
			catch (Exception ex)
			{
				dialog.Status.Text = ex.Message;
			}
		});
		StudioPanel.Command(dialog.Actions, "恢复到编辑器", () =>
		{
			if (source != null)
			{
				dialog.Close(source);
			}
		}, primary: true);
		StudioPanel.Command(dialog.Actions, "关闭", () =>
		{
			dialog.Close();
		});
		string text = await dialog.ShowDialog<string>(this);
		if (text != null && CodePreviewEditor.Text == draft && project == _project && file == _currentCodePath)
		{
			TextDocument document = CodePreviewEditor.Document;
			document.Replace(0, document.TextLength, text);
			if (File.ReadAllText(file) == text)
			{
				_originalCode = text;
			}
			ShowDraftStatus();
			SetStatus("已恢复到编辑器，Ctrl + Z 可撤销。");
		}
	}
}
