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
	private async void GeneratePluginProject_Click(object? sender, RoutedEventArgs e)
	{
		if (_project == null)
		{
			await ShowErrorAsync("没有项目", "请先新建或打开 Mod。");
			return;
		}
		string game = await PickFolderAsync("选择《废墟图书馆》游戏根目录，或直接选择 Managed 文件夹");
		if (game == null)
		{
			return;
		}
		try
		{
			bool flag = File.Exists(ModProjectService.ProjectPath(_project, "Code", "RuinaModPlugin.csproj"));
			if (flag)
			{
				flag = !(await ConfirmAsync("重新生成工程", "这会替换已有的 RuinaModPlugin.csproj。是否继续？", "重新生成"));
			}
			if (flag)
			{
				return;
			}
			_gameRoot = ((!System.IO.Path.GetFileName(game).Equals("Managed", StringComparison.OrdinalIgnoreCase)) ? game : Directory.GetParent(game)?.Parent?.FullName);
			_pluginProjectPath = _pluginService.CreateProject(_project.RootPath, game);
			await ShowInfoAsync("DLL 工程已生成", $"工程：{_pluginProjectPath}\n目标框架：.NET Framework 4.7.2\n输出：{System.IO.Path.Combine(_project.RootPath, "Assemblies")}\n\n请在 Code 目录添加/编辑 C# 文件，再点击“编译 DLL”。");
		}
		catch (Exception ex)
		{
			await ShowErrorAsync("生成 DLL 工程失败", ex.Message);
		}
	}

	private async void BuildPlugin_Click(object? sender, RoutedEventArgs e)
	{
		if (_pluginBuild != null)
		{
			return;
		}
		if (_project == null)
		{
			await ShowErrorAsync("没有项目", "请先新建或打开 Mod。");
			return;
		}
		try
		{
			_pluginProjectPath = ModProjectService.ProjectPath(_project, "Code", "RuinaModPlugin.csproj");
		}
		catch (Exception ex)
		{
			await ShowErrorAsync("无法读取工程", ex.Message);
			return;
		}
		if (!File.Exists(_pluginProjectPath))
		{
			await ShowErrorAsync("尚未生成工程", "请先点击“生成游戏 DLL 工程”，并选择游戏 Managed 目录。");
		}
		else if (CodeDirty)
		{
			await ShowErrorAsync("尚未保存代码", "请先保存 C# 文件。");
		}
		else
		{
			if (!(await ConfirmAsync("编译插件", "MSBuild 能运行工程中的构建脚本。请仅编译你信任的项目。", "编译")))
			{
				return;
			}
			using CancellationTokenSource build = new CancellationTokenSource();
			_pluginBuild = build;
			StartBuild.IsVisible = false;
			CancelBuild.IsVisible = true;
			SetStatus("正在编译 Mod DLL…");
			try
			{
				ModProject project = _project;
				(int ExitCode, string Output) result = await _pluginService.BuildAsync(_pluginProjectPath, build.Token);
				if (_project != project)
				{
					return;
				}
				SetFindings(Array.Empty<ValidationFinding>());
				CheckSummary.Text = "插件编译日志";
				CheckOutput.Text = result.Output;
				ShowPage("check");
				if (result.ExitCode != 0)
				{
					await ShowErrorAsync("DLL 编译失败", "请查看项目检查页的 MSBuild 输出。");
				}
				else
				{
					await ShowInfoAsync("DLL 编译成功", "已输出到：" + System.IO.Path.Combine(_project.RootPath, "Assemblies"));
				}
				SetStatus((result.ExitCode == 0) ? "DLL 编译成功。" : "DLL 编译失败。");
			}
			catch (OperationCanceledException)
			{
				SetStatus("已取消插件编译。");
			}
			catch (Win32Exception ex3)
			{
				await ShowErrorAsync("无法启动编译器", "编译插件需要可用的 .NET SDK。" + ex3.Message);
			}
			catch (Exception ex4)
			{
				await ShowErrorAsync("编译失败", ex4.Message);
			}
			finally
			{
				_pluginBuild = null;
				StartBuild.IsVisible = true;
				CancelBuild.IsVisible = false;
			}
		}
	}

	private void CancelBuild_Click(object? sender, RoutedEventArgs e)
	{
		_pluginBuild?.Cancel();
	}

	private void LaunchInvitationEditor_Click(object? sender, RoutedEventArgs e)
	{
		string text = _gameRoot ?? Environment.GetEnvironmentVariable("LOR_GAME_DIR");
		if (string.IsNullOrWhiteSpace(text))
		{
			SetStatus("请设置 LOR_GAME_DIR 环境变量，或手动从游戏目录启动 -invtool。");
			return;
		}
		string text2 = System.IO.Path.Combine(text, "LibraryOfRuina.exe");
		if (!File.Exists(text2))
		{
			SetStatus("游戏目录下未找到 LibraryOfRuina.exe。");
			return;
		}
		try
		{
			Process.Start(new ProcessStartInfo(text2, "-invtool")
			{
				WorkingDirectory = text,
				UseShellExecute = true
			});
		}
		catch (Exception ex)
		{
			SetStatus("无法启动游戏编辑器：" + ex.Message);
		}
	}

	private static IEnumerable<string[]> ParseDice(string raw)
	{
		return DiceRowCodec.Parse(raw);
	}

	private static string Selected(ComboBox box)
	{
		if (!(box.SelectedItem is ComboBoxItem { Tag: var tag } comboBoxItem))
		{
			return "";
		}
		return tag?.ToString() ?? comboBoxItem.Content?.ToString() ?? "";
	}

	private static string Required(string? value, string field)
	{
		if (!string.IsNullOrWhiteSpace(value))
		{
			return value.Trim();
		}
		throw new InvalidDataException(field + " 不能为空。");
	}

	private async Task<bool> ConfirmAsync(string title, string message, string accept = "删除")
	{
		Window dialog = new Window
		{
			Title = title,
			Width = 520.0,
			Height = 220.0,
			WindowStartupLocation = WindowStartupLocation.CenterOwner
		};
		bool result = false;
		Button button = new Button
		{
			Content = accept,
			Classes = { "primary" }
		};
		Button button2 = new Button
		{
			Content = "取消"
		};
		button.Click += (object? _, RoutedEventArgs _) =>
		{
			result = true;
			dialog.Close();
		};
		button2.Click += (object? _, RoutedEventArgs _) =>
		{
			dialog.Close();
		};
		StackPanel item = new StackPanel
		{
			Orientation = Orientation.Horizontal,
			HorizontalAlignment = HorizontalAlignment.Right,
			Spacing = 8.0,
			Children = 
			{
				(Control)button2,
				(Control)button
			}
		};
		dialog.Content = new StackPanel
		{
			Margin = new Thickness(20.0),
			Spacing = 16.0,
			Children = 
			{
				(Control)new TextBlock
				{
					Text = message,
					TextWrapping = TextWrapping.Wrap
				},
				(Control)item
			}
		};
		await dialog.ShowDialog(this);
		return result;
	}

	private Task ShowErrorAsync(string title, string message)
	{
		return ShowMessageAsync(title, message, "关闭");
	}

	private Task ShowInfoAsync(string title, string message)
	{
		return ShowMessageAsync(title, message, "确定");
	}

	private async Task ShowMessageAsync(string title, string message, string action)
	{
		Window window = new Window();
		window.Title = title;
		window.Width = 540.0;
		Window window2 = window;
		bool flag = ((title == "项目编辑历史" || title == "上手指南与快捷键") ? true : false);
		window2.Height = (flag ? 470 : 250);
		window.WindowStartupLocation = WindowStartupLocation.CenterOwner;
		Window dialog = window;
		Button button = new Button
		{
			Content = action,
			HorizontalAlignment = HorizontalAlignment.Right
		};
		button.Click += (object? _, RoutedEventArgs _) =>
		{
			dialog.Close();
		};
		Grid grid = new Grid
		{
			Margin = new Thickness(20.0),
			RowDefinitions = new RowDefinitions("*,Auto"),
			RowSpacing = 14.0
		};
		grid.Children.Add(new ScrollViewer
		{
			Content = new SelectableTextBlock
			{
				Text = message,
				TextWrapping = TextWrapping.Wrap
			}
		});
		Grid.SetRow(button, 1);
		grid.Children.Add(button);
		dialog.Content = grid;
		await dialog.ShowDialog(this);
	}
}
