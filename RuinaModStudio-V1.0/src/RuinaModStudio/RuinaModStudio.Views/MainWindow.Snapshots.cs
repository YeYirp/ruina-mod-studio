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
	private async void Snapshots_Click(object? sender, RoutedEventArgs e)
	{
		bool auto = sender == AutoHistory;
		if (!EnabledFeature(auto ? "autoHistory" : "manualSnapshots"))
		{
			return;
		}
		ModProject project = _project;
		if (project == null)
		{
			SetStatus("请先打开工程。");
			return;
		}
		if (HasFormDrafts || XmlDirty || CodeDirty || _pluginBuild != null)
		{
			SetStatus("请先处理未保存草稿并等待编译完成。");
			return;
		}
		string dir = System.IO.Path.Combine(UserDataFile.StudioDirectory, "Snapshots", ModProjectService.ProjectKey(project.RootPath));
		StudioPanel panel = (auto ? new StudioPanel("自动文件历史", "选择保存时间并比较差异。左侧是当前内容，右侧是保存前的文件。只记录可撤销编辑的原文件，新建文件不会被自动删除。", 850.0, 690.0) : new StudioPanel("工程快照", "手动快照包含源码、已保存的图片方案、动作序列和剧情镜头。比较时左侧为当前工程，右侧为快照。整份恢复会创建独立副本，保留当前工程。", 850.0, 690.0));
		bool delta = !auto && EnabledFeature("deltaSnapshots");
		if (delta)
		{
			panel.Body.Children.Add(StudioPanel.Note("增量快照复用相同文件。迁移时请复制整个快照目录，包括 objects 子目录。单独分享请选择完整 ZIP。"));
		}
		ComboBox snapshots = new ComboBox
		{
			MaxWidth = 780.0,
			HorizontalAlignment = HorizontalAlignment.Left
		};
		ListBox files = new ListBox
		{
			Height = 185.0
		};
		TextBox preview = new TextBox
		{
			IsReadOnly = true,
			AcceptsReturn = true,
			TextWrapping = TextWrapping.Wrap,
			Height = 130.0
		};
		panel.Body.Children.Add(snapshots);
		panel.Body.Children.Add(files);
		panel.Body.Children.Add(preview);
		ModProjectService.SnapshotView view = null;
		snapshots.SelectionChanged += (object? _, SelectionChangedEventArgs _) =>
		{
			Clear();
		};
		files.SelectionChanged += (object? _, SelectionChangedEventArgs _) =>
		{
			preview.Text = (files.SelectedItem as ModProjectService.RestoreFile)?.Detail ?? "";
		};
		if (!auto)
		{
			panel.Run("创建快照", async () =>
			{
				await _service.CreateProjectBackupAsync(project, System.IO.Path.Combine(dir, DateTime.Now.ToString("yyyyMMdd-HHmmss-fff") + ".zip"));
				Refresh();
				panel.Status.Text = "快照已创建。";
			}, primary: true);
		}
		if (delta)
		{
			panel.Run("创建增量快照", async () =>
			{
				ModProjectService.DeltaResult deltaResult = await Task.Run(() => _service.SaveIncrement(project, dir));
				Refresh();
				snapshots.SelectedItem = System.IO.Path.GetFileName(deltaResult.File);
				panel.Status.Text = $"已保存增量快照，新增 {deltaResult.Added} 个文件对象，复用 {deltaResult.Reused} 个。";
			});
		}
		panel.Run("比较差异", Compare);
		panel.Run("恢复所选文件", async () =>
		{
			object selectedItem = files.SelectedItem;
			if (!(selectedItem is ModProjectService.RestoreFile { Restore: not null } file))
			{
				throw new InvalidOperationException("请先比较，并选择快照中存在的文件。");
			}
			StudioPanel confirm = new StudioPanel(auto ? "从自动历史恢复" : "从快照恢复", file.Name + "\n将替换该文件，其他文件保持原样。恢复 DLL 或源码前请确认来源可信。", 550.0, 390.0);
			StudioPanel.Command(confirm.Actions, "取消", () =>
			{
				confirm.Close(false);
			});
			StudioPanel.Command(confirm.Actions, "恢复文件", () =>
			{
				confirm.Close(true);
			}, primary: true);
			if (await confirm.ShowDialog<bool>(panel))
			{
				await Task.Run(file.Restore);
				AfterDataChange();
				UpdateProjectUi();
				SetStory(null);
				SetRule(null);
				ReadRuleList();
				ResetInvitations();
				if (!auto)
				{
					await Compare();
				}
				else
				{
					Refresh();
				}
				panel.Status.Text = "已恢复 " + file.Name;
			}
		});
		if (!auto)
		{
			panel.Run("还原独立副本", async () =>
			{
				string target = System.IO.Path.Combine(UserDataFile.WorkspaceDirectory, "恢复-" + DateTime.Now.ToString("yyyyMMdd-HHmmss-fff"));
				await WithZip((string zip) => _service.ExtractZipAsync(zip, target));
				panel.Status.Text = "已还原到 " + target;
			});
		}
		try
		{
			Refresh();
			await panel.ShowDialog(this);
		}
		catch (Exception ex)
		{
			await ShowErrorAsync("工程快照失败", ex.Message);
		}
		finally
		{
			view?.Dispose();
		}
		void Clear()
		{
			files.ItemsSource = null;
			preview.Text = "";
			view?.Dispose();
			view = null;
		}
		async Task Compare()
		{
			Clear();
			if (!auto)
			{
				await WithZip(async (string zip) =>
				{
					view = await _service.CompareSnapshot(project, zip);
				});
			}
			else
			{
				ModProjectService.AutoEntry entry = (snapshots.SelectedItem as ModProjectService.AutoEntry) ?? throw new InvalidOperationException("请先选择自动历史。");
				view = await Task.Run(() => _service.CompareAutomatic(project, entry));
			}
			files.ItemsSource = view.Files;
			panel.Status.Text = (auto ? $"{view.Files.Count} 处差异。仅对比本次操作前存在的文件。" : $"{view.Files.Count} 处差异，未纳入备份的临时文件也可能出现在列表中。");
		}
		void Refresh()
		{
			Clear();
			if (auto)
			{
				snapshots.ItemsSource = ModProjectService.AutoEntries(project);
			}
			else
			{
				snapshots.ItemsSource = (Directory.Exists(dir) ? (from p in Directory.GetFiles(dir)
					where p.EndsWith(".zip", StringComparison.OrdinalIgnoreCase) || (delta && p.EndsWith(".rdelta", StringComparison.Ordinal))
					select p).Select(System.IO.Path.GetFileName).OrderDescending().ToArray() : Array.Empty<string>());
			}
			snapshots.SelectedIndex = ((snapshots.ItemCount <= 0) ? (-1) : 0);
			panel.Status.Text = (auto ? $"当前工程有 {snapshots.ItemCount} 条自动历史，所有工程共用 {_settings.AutoHistoryMiB} MiB。" : dir);
		}
		string SelectedZip()
		{
			if (!(snapshots.SelectedItem is string path))
			{
				throw new InvalidOperationException("请先选择快照。");
			}
			return System.IO.Path.Combine(dir, path);
		}
		async Task WithZip(Func<string, Task> action)
		{
			string file = SelectedZip();
			if (!file.EndsWith(".rdelta", StringComparison.Ordinal))
			{
				await action(file);
				return;
			}
			string zip = System.IO.Path.Combine(UserDataFile.StudioDirectory, "Temp", $"restore-{Guid.NewGuid():N}.zip");
			await Task.Run(() =>
			{
				ModProjectService.ExpandIncrement(project, file, zip);
			});
			try
			{
				await action(zip);
			}
			finally
			{
				File.Delete(zip);
			}
		}
	}
}
