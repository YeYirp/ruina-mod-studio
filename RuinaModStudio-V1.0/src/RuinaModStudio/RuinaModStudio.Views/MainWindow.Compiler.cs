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
	private async void Compiler_Click(object? sender, RoutedEventArgs e)
	{
#if LITE
		await Task.CompletedTask;
#else
		if (_busy || _pluginBuild != null || !EnabledFeature("code"))
		{
			return;
		}
		try
		{
			if (sender == FormatCode)
			{
				TextDocument document = CodePreviewEditor.Document;
				string text = OfflineCompiler.Format(document.Text);
				if (!(text == document.Text))
				{
					document.Replace(0, document.TextLength, text);
					SetStatus("已整理当前草稿，Ctrl + Z 可撤销。");
				}
				return;
			}
			string text2 = await Task.Run(() => GameCatalog.Locate(_settings.GameDirectory));
			if (text2 == null)
			{
				text2 = await PickFolderAsync("请选择游戏根目录");
			}
			string game = text2;
			if (string.IsNullOrEmpty(game))
			{
				return;
			}
			StudioPanel panel;
			TextBox query;
			ListBox list;
			OfflineCompiler.Api[] entries;
			if (sender == GameApi)
			{
				int end = CodePreviewEditor.CaretOffset;
				int start = end;
				string source = CodePreviewEditor.Text;
				while (start > 0 && (char.IsLetterOrDigit(source[start - 1]) || source[start - 1] == '_'))
				{
					start--;
				}
				panel = new StudioPanel("游戏 API 检索", "仅读取本地 Assembly-CSharp.dll 元数据。搜索类型、方法或参数。" + (EnabledFeature("completion") ? "双击将名称补到光标位置。" : ""), 900.0, 645.0);
				StudioPanel studioPanel = panel;
				int num = start;
				query = studioPanel.Field("类型或成员", source.Substring(num, end - num));
				list = new ListBox
				{
					Height = 320.0
				};
				SelectableTextBlock details = new SelectableTextBlock
				{
					TextWrapping = TextWrapping.Wrap
				};
				panel.Body.Children.Add(list);
				panel.Body.Children.Add(details);
				entries = Array.Empty<OfflineCompiler.Api>();
				list.SelectionChanged += (object? _, SelectionChangedEventArgs _) =>
				{
					details.Text = list.SelectedItem?.ToString() ?? "";
				};
				query.TextChanged += (object? _, TextChangedEventArgs _) =>
				{
					Refresh();
				};
				if (EnabledFeature("completion"))
				{
					list.DoubleTapped += (object? _, TappedEventArgs _) =>
					{
						Insert();
					};
					StudioPanel.Command(panel.Actions, "补全名称", Insert, primary: true);
				}
				StudioPanel.Command(panel.Actions, "关闭", () =>
				{
					panel.Close();
				});
				panel.Opened += async (object? _, EventArgs _) =>
				{
					panel.Status.Text = "正在读取本地 API…";
					try
					{
						entries = await Task.Run(() => OfflineCompiler.Browse(game));
						Refresh();
						query.Focus();
						query.SelectAll();
					}
					catch (Exception ex2)
					{
						panel.Status.Text = ex2.Message;
					}
				};
				string text3 = await panel.ShowDialog<string>(this);
				if (text3 != null && source == CodePreviewEditor.Text)
				{
					CodePreviewEditor.Document.Replace(start, end - start, text3);
					CodePreviewEditor.CaretOffset = start + text3.Length;
					CodePreviewEditor.Focus();
				}
				return;
			}
			ModProject project = _project;
			if (project == null)
			{
				SetStatus("请先打开工程。");
				return;
			}
			if (CodeDirty)
			{
				SetStatus("请先将脚本保存到 Code 目录。");
				return;
			}
			string dll = OfflineCompiler.DllName(project);
			string path = ModProjectService.ProjectPath(project, "Assemblies", dll);
			byte[] before = Fingerprint();
			SetBusy(busy: true);
			CompileResult result;
			try
			{
				result = await Task.Run(() => OfflineCompiler.Build(game, project));
			}
			finally
			{
				SetBusy(busy: false);
			}
			StudioPanel dialog = new StudioPanel("离线编译检查", (result.Library == null) ? "存在编译错误。双击诊断项跳转到脚本。" : ("检查通过，尚未写入。确认后生成 Assemblies/" + dll + "。请勿与同一源码的 SDK 输出重复部署。只编译受信任的源码。"));
			ListBox issues = new ListBox
			{
				ItemsSource = result.Issues,
				Height = 210.0
			};
			dialog.Body.Children.Add(issues);
			dialog.Body.Children.Add(StudioPanel.Note("引用程序集\n" + string.Join("   ·   ", result.References)));
			dialog.Status.Text = $"错误 {result.Issues.Count((CompileIssue x) => x.Error)}   ·   警告 {result.Issues.Count((CompileIssue x) => !x.Error)}";
			issues.DoubleTapped += (object? _, TappedEventArgs _) =>
			{
				if (issues.SelectedItem is CompileIssue dialogResult)
				{
					dialog.Close(dialogResult);
				}
			};
			byte[] bytes = result.Library;
			if (bytes != null)
			{
				if (sender == CompileAndSave)
				{
					SetBusy(busy: true);
					try
					{
						await SaveLibrary();
					}
					finally
					{
						SetBusy(busy: false);
					}
					if (result.Issues.Count() != 0)
					{
						await ShowErrorAsync("已写入 DLL，含编译警告", path + "\n" + string.Join("\n", result.Issues.Select((CompileIssue x) => x.ToString())));
					}
					return;
				}
				dialog.Run((before == null) ? "写入 DLL" : "备份并更新 DLL", SaveLibrary, primary: true);
			}
			StudioPanel.Command(dialog.Actions, "关闭", () =>
			{
				dialog.Close();
			});
			CompileIssue compileIssue = await dialog.ShowDialog<CompileIssue>(this);
			if ((object)compileIssue != null)
			{
				text2 = compileIssue.File;
				if (text2 != null && text2.Length > 0)
				{
					string path2 = ModProjectService.ProjectPath(project, compileIssue.File);
					SetCode(path2, File.ReadAllText(path2));
					TextDocument document2 = CodePreviewEditor.Document;
					DocumentLine lineByNumber = document2.GetLineByNumber(Math.Clamp(compileIssue.Line, 1, document2.LineCount));
					CodePreviewEditor.CaretOffset = lineByNumber.Offset + Math.Clamp(compileIssue.Column - 1, 0, lineByNumber.Length);
					CodePreviewEditor.ScrollTo(lineByNumber.LineNumber, 1);
					CodePreviewEditor.Focus();
				}
			}
			byte[]? Fingerprint()
			{
				if (!File.Exists(path))
				{
					return null;
				}
				return SHA256.HashData(File.ReadAllBytes(path));
			}
			void Insert()
			{
				if (list.SelectedItem is OfflineCompiler.Api api)
				{
					panel.Close(api.Name);
				}
			}
			void Refresh()
			{
				string[] terms = (query.Text ?? "").Split(' ', StringSplitOptions.RemoveEmptyEntries | StringSplitOptions.TrimEntries);
				OfflineCompiler.Api[] array = entries.Where((OfflineCompiler.Api a) => terms.All((string t) => a.Type.Contains(t, StringComparison.OrdinalIgnoreCase) || a.Label.Contains(t, StringComparison.OrdinalIgnoreCase))).Take(250).ToArray();
				list.ItemsSource = array;
				list.SelectedIndex = ((array.Length == 0) ? (-1) : 0);
				panel.Status.Text = $"已索引 {entries.Length:N0} 项   ·   最多列出前 250 项";
			}
			async Task SaveLibrary()
			{
				if (!Enumerable.SequenceEqual(before ?? Array.Empty<byte>(), Fingerprint() ?? Array.Empty<byte>()) || File.Exists(path) != (before != null))
				{
					throw new IOException("目标已在外部改变，请重新编译。");
				}
				if (!(await Task.Run(() => OfflineCompiler.Build(game, project))).Success().SequenceEqual(bytes))
				{
					throw new IOException("源码或依赖已发生变化，请重新检查。");
				}
				if (before != null)
				{
					InlineArray5<string> buffer = default;
					buffer[0] = UserDataFile.StudioDirectory;
					buffer[1] = "Backups";
					buffer[2] = "Plugins";
					buffer[3] = Guid.NewGuid().ToString("N");
					buffer[4] = dll;
					UserDataFile.Write(System.IO.Path.Combine(buffer), (Stream output) =>
					{
						using FileStream fileStream = File.OpenRead(path);
						fileStream.CopyTo(output);
					}, overwrite: false);
				}
				UserDataFile.Write(path, (Stream output) =>
				{
					output.Write(bytes);
				}, before != null);
				dialog.Status.Text = "已写入 " + path;
				SetStatus(dialog.Status.Text);
				InvalidateChecks();
			}
		}
		catch (Exception ex)
		{
			await ShowErrorAsync("C# 工具", ex.Message);
		}
#endif
	}
}
