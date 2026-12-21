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
	private async void Deployment_Click(object? sender, RoutedEventArgs e)
	{
		if (_project == null)
		{
			SetStatus("请先打开工程。");
			return;
		}
		if (HasFormDrafts || XmlDirty || CodeDirty)
		{
			SetStatus("请先保存或放弃未写入的草稿。");
			return;
		}
		string parent = await PickFolderAsync("选择本地 Mods 目录。仅管理以 RMS_ 开头的本工程副本");
		if (parent == null)
		{
			return;
		}
		bool undo = sender == Withdraw;
		await WithProjectAsync(undo ? "撤回部署" : "检查部署", async (ModProject project) =>
		{
			ModProjectService.DeployPreview plan = await Task.Run(() => _service.PrepareDeployment(project, parent, undo));
			if (plan.Changes.Length == 0)
			{
				SetStatus("已部署内容与发布包相同。");
			}
			else
			{
				StudioPanel panel = new StudioPanel(undo ? "确认撤回" : "确认本地部署", plan.Target + "\n更新和回退仅写入变更项，其他文件保持原样。请先退出游戏，部署时请勿编辑目标副本。历史包保存在 RuinaData/Deployments。" + (undo ? "首次部署撤回后会移除该副本。" : "不会启动游戏。"));
				panel.Body.Children.Add(new ListBox
				{
					Height = 310.0,
					ItemsSource = plan.Changes
				});
				panel.Status.Text = $"{plan.Changes.Length} 个文件或目录将变化。请确认所有 DLL 来源可信。";
				StudioPanel.Command(panel.Actions, "取消", () =>
				{
					panel.Close(false);
				});
				StudioPanel.Command(panel.Actions, undo ? "撤回上次部署" : "确认部署", () =>
				{
					panel.Close(true);
				}, primary: true);
				if (await panel.ShowDialog<bool>(this))
				{
					await plan.Apply();
					SetStatus((undo ? "已撤回上次部署。" : "部署完成。") + plan.Target);
				}
			}
		});
	}

	private async void Log_Click(object? sender, RoutedEventArgs e)
	{
		StudioPanel panel = new StudioPanel("本地日志", "选择已有的 Player.log 或文本。按关键字提取，显示原文及其后最多 15 行。重复标题只表示记录相同，无法据此判定责任 MOD。", 870.0, 730.0);
		TextBox query = panel.Field("筛选异常、脚本名或 MOD 标识");
		CheckBox grouped = new CheckBox
		{
			Content = "合并相同标题（关闭后按原文时间线）",
			IsChecked = true
		};
		CheckBox follow = new CheckBox
		{
			Content = "追踪新增行 · UTF-8",
			IsVisible = EnabledFeature("logFollow")
		};
		CheckBox onlyNew = new CheckBox
		{
			Content = "只看上次日志中没有的标题"
		};
		WrapPanel item = new WrapPanel
		{
			Children = 
			{
				(Control)grouped,
				(Control)onlyNew,
				(Control)follow
			}
		};
		ListBox list = new ListBox
		{
			Height = 160.0
		};
		TextBox detail = new TextBox
		{
			Height = 185.0,
			AcceptsReturn = true,
			IsReadOnly = true,
			TextWrapping = TextWrapping.Wrap
		};
		panel.Body.Children.Add(item);
		panel.Body.Children.Add(list);
		panel.Body.Children.Add(detail);
		List<LogEvent> events = new List<LogEvent>();
		string source = null;
		HashSet<string> previous = null;
		list.SelectionChanged += (object? _, SelectionChangedEventArgs _) =>
		{
			detail.Text = (list.SelectedItem as LogEvent)?.Detail ?? "";
		};
		query.TextChanged += (object? _, TextChangedEventArgs _) =>
		{
			Filter();
		};
		grouped.IsCheckedChanged += (object? _, RoutedEventArgs _) =>
		{
			Filter();
		};
		onlyNew.IsCheckedChanged += (object? _, RoutedEventArgs _) =>
		{
			Filter();
		};
		DispatcherTimer timer = new DispatcherTimer
		{
			Interval = TimeSpan.FromSeconds(1L)
		};
		LogCursor cursor = null;
		bool polling = false;
		follow.IsCheckedChanged += (object? _, RoutedEventArgs _) =>
		{
			timer.Stop();
			cursor = null;
			if (follow.IsChecked == true && source != null && EnabledFeature("logFollow"))
			{
				previous = events.Select((LogEvent x) => x.Title).ToHashSet();
				cursor = new LogCursor(source);
				timer.Start();
			}
		};
		panel.Closed += (object? _, EventArgs _) =>
		{
			timer.Stop();
			cursor = null;
		};
		timer.Tick += async (object? _, EventArgs _) =>
		{
			if (polling || !panel.Actions.IsEnabled || cursor == null)
			{
				return;
			}
			LogCursor active = cursor;
			polling = true;
			try
			{
				List<LogEvent> list2 = await Task.Run((Func<List<LogEvent>>)active.Poll);
				if (active == cursor && list2 != null)
				{
					events = list2;
					Filter();
					if (active.Restarted)
					{
						panel.Status.Text += "    ·    检测到日志截断或替换，已重读";
					}
				}
			}
			catch (Exception ex2)
			{
				if (active == cursor)
				{
					follow.IsChecked = false;
					panel.Status.Text = "追踪已停止。" + ex2.Message;
				}
			}
			finally
			{
				polling = false;
			}
		};
		panel.Run("打开日志", async () =>
		{
			string text2 = (await panel.StorageProvider.OpenFilePickerAsync(new FilePickerOpenOptions
			{
				Title = "选择日志",
				AllowMultiple = false,
				FileTypeFilter = new _003C_003Ez__ReadOnlySingleElementList<FilePickerFileType>(new FilePickerFileType("日志或文本")
				{
					Patterns = new _003C_003Ez__ReadOnlyArray<string>(new string[2] { "*.log", "*.txt" })
				})
			})).FirstOrDefault()?.TryGetLocalPath();
			if (text2 != null)
			{
				await Read(text2);
			}
		}, primary: true);
		panel.Run("重新读取", async () =>
		{
			if (source != null)
			{
				await Read(source);
			}
		});
		panel.Run("导出显示项", async () =>
		{
			if (source != null)
			{
				string report = string.Join("\n\n", from logEvent in list.Items.OfType<LogEvent>()
					select logEvent?.ToString() + "\n" + logEvent.Detail);
				string path = System.IO.Path.Combine(UserDataFile.StudioDirectory, "Reports");
				string path2 = System.IO.Path.Combine(path, $"日志-{DateTime.Now:yyyyMMdd-HHmmss-fff}.txt");
				await Task.Run(() =>
				{
					ModProjectService.WriteOutput(path2, report, ".txt");
				});
				panel.Status.Text = "报告可能含本机路径。已保存至 " + path2;
			}
		});
		ModProject project = _project;
		if (project != null && EnabledFeature("codeTrace") && EnabledFeature("code") && !CodeDirty)
		{
			StudioPanel.Command(panel.Actions, "定位堆栈", () =>
			{
				if (list.SelectedItem is LogEvent logEvent)
				{
					panel.Close(logEvent.Detail);
				}
				else
				{
					panel.Status.Text = "请先选中一条含脚本名和行号的日志。";
				}
			});
		}
		Filter();
		string text = await panel.ShowDialog<string>(this);
		if (text != null && project != null && project == _project && !CodeDirty)
		{
			try
			{
				await TraceSource(project, text);
			}
			catch (Exception ex)
			{
				SetStatus(ex.Message);
			}
		}
		void Filter()
		{
			int? selected = (list.SelectedItem as LogEvent)?.Line;
			IEnumerable<LogEvent> enumerable = events.Where((LogEvent x) => x.Detail.Contains(query.Text ?? "", StringComparison.OrdinalIgnoreCase) && (onlyNew.IsChecked != true || previous == null || !previous.Contains(x.Title)));
			IEnumerable<LogEvent> source2;
			if (grouped.IsChecked != true)
			{
				source2 = enumerable;
			}
			else
			{
				IEnumerable<LogEvent> enumerable2 = LocalLogs.Group(enumerable);
				source2 = enumerable2;
			}
			LogEvent[] array = source2.ToArray();
			list.ItemsSource = array;
			list.SelectedIndex = ((array.Length != 0) ? Math.Max(0, Array.FindIndex(array, (LogEvent m) => m.Line == selected)) : (-1));
			follow.IsEnabled = source != null;
			panel.Status.Text = $"{source}    ·    {events.Count} 条原始事件    /    显示 {array.Length} 项";
			onlyNew.IsEnabled = previous != null;
		}
		async Task Read(string path)
		{
			follow.IsChecked = false;
			List<LogEvent> list2 = await Task.Run(() => LocalLogs.Read(path));
			if (source != null)
			{
				previous = events.Select((LogEvent logEvent) => logEvent.Title).ToHashSet();
			}
			events = list2;
			source = path;
			Filter();
		}
	}
}
