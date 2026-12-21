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
	private async void Guide_Click(object? sender, RoutedEventArgs e)
	{
		if (!EnabledFeature("help"))
		{
			return;
		}
		StudioPanel dialog = new StudioPanel("离线帮助", "从当前工作区开始，也可以按名称或内容搜索。", 790.0, 625.0);
		TextBox search = dialog.Field("搜索帮助");
		ListBox list = new ListBox
		{
			Height = 175.0
		};
		SelectableTextBlock content = new SelectableTextBlock
		{
			TextWrapping = TextWrapping.Wrap,
			FontSize = 15.0
		};
		dialog.Body.Children.Add(list);
		dialog.Body.Children.Add(content);
		List<(string Page, string Chapter, string Body)> chapters = Chapters.Where(((string Page, string Chapter, string Body) x) => EnabledFeature(x.Page)).ToList();
		if (EnabledFeature("shortcuts"))
		{
			chapters.Add(("settings", "当前快捷键", string.Join("\n", from x in ActionsMap
				where x.Id != "tasks" || EnabledFeature("tasks")
				select x.Title + "    " + _bindings.GetValueOrDefault(x.Id))));
		}
		if (EnabledFeature("lessons"))
		{
			chapters.Add(("dashboard", "拼点、威力与点数", "两枚进攻骰拼点时比较最终点数。提高下限可减少掷出较低点数的机会，威力则整体改变结果。打开拼点练习，试试把我方下限从 2 改为 4。"));
			StudioPanel.Command(dialog.Actions, "拼点练习", async () =>
			{
				await Practice(dialog);
			});
		}
		if (EnabledFeature("editorPlugins"))
		{
			chapters.Add(("settings", "安装编辑器扩展", "偏好设置的数据维护中可导出插件或英语导航示例。安装后核对摘要并授权。插件面板可转换对白、生成图片。停用后已有节点和图片仍保留。"));
		}
		(string Page, string Chapter, string Body)[] filtered = chapters.ToArray();
		list.SelectionChanged += (object? _, SelectionChangedEventArgs _) =>
		{
			content.Text = ((list.SelectedIndex < 0) ? "" : filtered[list.SelectedIndex].Body);
		};
		search.TextChanged += (object? _, TextChangedEventArgs _) =>
		{
			Filter();
		};
		Filter();
		StudioPanel.Command(dialog.Actions, "前往对应工作区", () =>
		{
			if (list.SelectedIndex >= 0)
			{
				dialog.Close(filtered[list.SelectedIndex].Page);
			}
		}, primary: true);
		if (EnabledFeature("fieldGuide"))
		{
			StudioPanel.Command(dialog.Actions, "参数速查", () =>
			{
				dialog.Close("fieldGuide");
			});
		}
		if (EnabledFeature("workflowGuide"))
		{
			StudioPanel.Command(dialog.Actions, "制作流程对照", () =>
			{
				dialog.Close("workflowGuide");
			});
		}
		StudioPanel.Command(dialog.Actions, "关闭", () =>
		{
			dialog.Close();
		});
		string text = await dialog.ShowDialog<string>(this);
		switch (text)
		{
		case "fieldGuide":
			await OpenFieldGuide();
			break;
		case "workflowGuide":
			await OpenWorkflowGuideAsync();
			break;
		default:
			ShowPage(text);
			break;
		case null:
			break;
		}
		void Filter()
		{
			filtered = chapters.Where(((string Page, string Chapter, string Body) x) => (x.Chapter + x.Body).Contains(search.Text ?? "", StringComparison.OrdinalIgnoreCase)).ToArray();
			list.ItemsSource = filtered.Select(((string Page, string Chapter, string Body) x) => x.Chapter).ToList();
			list.SelectedIndex = ((filtered.Length == 0) ? (-1) : Math.Max(0, Array.FindIndex(filtered, ((string Page, string Chapter, string Body) x) => x.Page == ((sender as string) ?? _currentPage))));
			if (list.SelectedIndex >= 0)
			{
				list.ScrollIntoView(list.SelectedIndex);
			}
		}
	}

	private async void WorkflowGuide_Click(object? sender, RoutedEventArgs e)
	{
		await OpenWorkflowGuideAsync();
	}

	private async Task OpenWorkflowGuideAsync()
	{
		if (!EnabledFeature("workflowGuide"))
		{
			return;
		}
		try
		{
			Dictionary<string, string> pages = (from b in Navigation.Children.OfType<Button>()
				where b.Tag is string
				select b).ToDictionary((Button b) => (string)b.Tag, NavigationLabel);
			WorkflowTopic workflowTopic = await new WorkflowWindow(_currentPage, pages, EnabledFeature).ShowDialog<WorkflowTopic>(this);
			if (workflowTopic == null || !EnabledFeature("workflowGuide") || !workflowTopic.Available(EnabledFeature))
			{
				return;
			}
			InvitationTable destination = workflowTopic.Destination;
			bool flag = destination != null && _invitationTable != destination;
			if (flag && InvitationDirty)
			{
				if (_currentPage != "receptions")
				{
					ShowPage("receptions");
				}
				SetStatus($"已保留「{_invitationTable.Label}」草稿。请先处理草稿，再切换到「{destination.Label}」。");
				return;
			}
			if ((_currentPage != workflowTopic.Page) | flag)
			{
				ShowPage(workflowTopic.Page, destination);
			}
			WorkspaceScroll.Offset = default;
			SetStatus(workflowTopic.Route(pages[workflowTopic.Page]) + "   ·   " + workflowTopic.Steps);
		}
		catch (Exception ex)
		{
			await ShowErrorAsync("无法打开制作流程", ex.Message);
		}
	}

	private async void PreferencesTransfer_Click(object? sender, RoutedEventArgs e)
	{
		try
		{
			if (sender == ExportPreferences)
			{
				string text = (await StorageProvider.SaveFilePickerAsync(new FilePickerSaveOptions
				{
					Title = "导出已保存的界面和功能配置",
					SuggestedFileName = "Ruina-Preferences.json",
					DefaultExtension = "json"
				}))?.TryGetLocalPath();
				if (text != null)
				{
					_settingsService.ExportPreferences(text, _settings);
					SetStatus("偏好设置已导出。未包含工程路径、游戏路径及最近项目。");
				}
				return;
			}
			string text2 = (await StorageProvider.OpenFilePickerAsync(new FilePickerOpenOptions
			{
				Title = "导入偏好设置",
				AllowMultiple = false,
				FileTypeFilter = new _003C_003Ez__ReadOnlySingleElementList<FilePickerFileType>(new FilePickerFileType("设置文件")
				{
					Patterns = new _003C_003Ez__ReadOnlySingleElementList<string>("*.json")
				})
			})).FirstOrDefault()?.TryGetLocalPath();
			if (text2 == null)
			{
				return;
			}
			UserSettings next = _settingsService.ImportPreferences(text2, _settings);
			if (!(await ConfirmAsync("导入偏好设置", "应用主题 " + next.Theme + " 及功能开关、布局和编辑偏好？不会切换当前工程。", "应用")))
			{
				return;
			}
			MainWindow mainWindow = this;
			List<string> disabledFeatures = next.DisabledFeatures;
			List<string> hiddenFeatures = next.HiddenFeatures;
			List<string> list = new List<string>(disabledFeatures.Count + hiddenFeatures.Count);
			list.AddRange(disabledFeatures);
			list.AddRange(hiddenFeatures);
			mainWindow.CheckFeatureChanges(list);
			_settingsService.Save(next);
			UsePreferences(next);
			SetStatus("已导入当前范围的偏好。");
		}
		catch (Exception ex)
		{
			await ShowErrorAsync("偏好设置传输失败", ex.Message);
		}
	}

	private async void Space_Click(object? sender, RoutedEventArgs args)
	{
		if (!EnabledFeature("space"))
		{
			return;
		}
		StudioPanel panel = new StudioPanel("本地空间", "统计发行文件和 RuinaData 中的本地数据。外部工程、链接和不可读文件另计。重复文件只列出供核对。", 780.0, 655.0);
		SelectableTextBlock results = new SelectableTextBlock
		{
			TextWrapping = TextWrapping.Wrap
		};
		panel.Body.Children.Add(StudioPanel.Note("图像预览缓存上限 32 MiB，自动诊断日志上限 4 MiB。离线索引独立限额 96 MiB，可在数据浏览器管理。SDK 的构建缓存单独保留。"));
		panel.Body.Children.Add(results);
		WrapPanel controls = new WrapPanel();
		panel.Body.Children.Insert(1, controls);
		bool paused = false;
		ManualResetEventSlim resume = new ManualResetEventSlim(initialState: true);
		CancellationTokenSource cancel;
		Button pause;
		try
		{
			cancel = new CancellationTokenSource();
			try
			{
				pause = StudioPanel.Command(controls, "暂停统计", () =>
				{
					paused = !paused;
					if (paused)
					{
						resume.Reset();
					}
					else
					{
						resume.Set();
					}
					((Button)controls.Children[0]).Content = (paused ? "继续统计" : "暂停统计");
				});
				StudioPanel.Command(controls, "停止统计", cancel.Cancel);
				panel.Opened += async (object? _, EventArgs _) =>
				{
					await Run(duplicates2: false);
				};
				Button duplicates = StudioPanel.Command(panel.Actions, "检测重复文件", async () =>
				{
					await Run(duplicates2: true);
				}, primary: true);
				cancel.Token.Register(() =>
				{
					duplicates.IsEnabled = false;
				});
				if (EnabledFeature("thumbnailCache"))
				{
					panel.Run("清除缩略图", async () =>
					{
						await Task.Run(() => PortableStorage.Trim(images: true, 0L));
						if (!cancel.IsCancellationRequested)
						{
							await Run(duplicates2: false);
						}
						panel.Status.Text = "已清除工具生成的缩略图，原图保留。";
					});
				}
				StudioPanel.Command(panel.Actions, "关闭", panel.Close);
				await panel.ShowDialog(this);
			}
			finally
			{
				if (cancel != null)
				{
					((IDisposable)cancel).Dispose();
				}
			}
		}
		finally
		{
			if (resume != null)
			{
				((IDisposable)resume).Dispose();
			}
		}
		async Task Run(bool duplicates2)
		{
			if (panel.Status.Text == "正在统计…")
			{
				return;
			}
			panel.Status.Text = "正在统计…";
			controls.IsVisible = true;
			pause.IsVisible = EnabledFeature("scanPause");
			panel.Actions.IsEnabled = false;
			try
			{
				SelectableTextBlock selectableTextBlock = results;
				selectableTextBlock.Text = await Task.Run(() => PortableStorage.Report(resume, cancel.Token, duplicates2));
				panel.Status.Text = UserDataFile.StudioDirectory;
			}
			catch (OperationCanceledException)
			{
				panel.Status.Text = "已停止统计。重新打开可再试。";
			}
			catch (Exception ex2)
			{
				panel.Status.Text = ex2.Message;
			}
			finally
			{
				resume.Set();
				paused = false;
				pause.Content = "暂停统计";
				controls.IsVisible = false;
				panel.Actions.IsEnabled = true;
			}
		}
	}

	private void ApplySidebar(bool collapsed)
	{
		_sidebarCollapsed = collapsed;
		Sidebar.IsVisible = !collapsed;
		RevealSidebar.IsVisible = collapsed;
		LimitToolbar(Width);
		MainSurface.ColumnDefinitions[0].Width = new GridLength((!collapsed) ? _settings.SidebarWidth : 0);
	}
}
