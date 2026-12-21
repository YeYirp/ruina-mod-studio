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
	private async void PortablePaths_Click(object? sender, RoutedEventArgs args)
	{
		if (!EnabledFeature("portablePaths"))
		{
			return;
		}
		StudioPanel panel = new StudioPanel("便携目录", "删除软件目录时默认工程、快照和备份也会删除。重要作品请先迁移或备份到目录外。创建空目录不会安装组件。");
		string baseDirectory = UserDataFile.BaseDirectory;
		panel.Body.Children.Add(new SelectableTextBlock
		{
			Text = baseDirectory,
			TextWrapping = TextWrapping.Wrap
		});
		foreach (var item4 in PortableLayout.Folders())
		{
			string item = item4.Name;
			string item2 = item4.Folder;
			string item3 = item4.Use;
			string relativePath = System.IO.Path.GetRelativePath(baseDirectory, item2);
			panel.Body.Children.Add(new TextBlock
			{
				Text = item + "    ·    " + relativePath,
				FontWeight = FontWeight.DemiBold
			});
			panel.Body.Children.Add(StudioPanel.Note(item3));
		}
		panel.Run("创建缺少的目录", () =>
		{
			foreach (var item5 in PortableLayout.Folders())
			{
				PortableLayout.Ensure(item5.Folder);
			}
			panel.Status.Text = "目录已就绪。已有文件保持原样。";
			return Task.CompletedTask;
		});
		StudioPanel.Command(panel.Actions, "关闭", panel.Close);
		await panel.ShowDialog(this);
	}

	private async void MigrateProject_Click(object? sender, RoutedEventArgs args)
	{
		if (!EnabledFeature("migrateProject") || _busy)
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
			SetStatus("请先处理未保存的内容并等待编译完成。");
			return;
		}
		try
		{
			string parent = await PickFolderAsync("选择迁移的父目录，建议放到软件目录以外");
			if (parent == null)
			{
				return;
			}
			string text = System.IO.Path.Combine(parent, System.IO.Path.GetFileName(System.IO.Path.TrimEndingDirectorySeparator(project.RootPath)));
			StudioPanel confirm = new StudioPanel("迁移当前工程", "将核验文件并为新路径复制制作参数。参数仍在软件目录，卸载前请另存完整工程备份。原件、历史与快照保留在原位置。", 640.0, 430.0);
			confirm.Body.Children.Add(StudioPanel.Note("当前目录"));
			confirm.Body.Children.Add(new SelectableTextBlock
			{
				Text = project.RootPath,
				TextWrapping = TextWrapping.Wrap
			});
			confirm.Body.Children.Add(StudioPanel.Note("迁移到"));
			confirm.Body.Children.Add(new SelectableTextBlock
			{
				Text = text,
				TextWrapping = TextWrapping.Wrap
			});
			StudioPanel.Command(confirm.Actions, "取消", () =>
			{
				confirm.Close(false);
			});
			StudioPanel.Command(confirm.Actions, "迁移并打开", () =>
			{
				confirm.Close(true);
			}, primary: true);
			if (!(await confirm.ShowDialog<bool>(this)))
			{
				return;
			}
			SetBusy(busy: true);
			try
			{
				SetStatus("正在复制工程并逐文件核对…");
				_project = await _service.MigrateProjectAsync(project, parent);
				ResetWorkspace();
				SetStatus("已打开迁移后的工程，原件保持不变。" + _project.RootPath);
			}
			finally
			{
				SetBusy(busy: false);
			}
		}
		catch (Exception ex)
		{
			await ShowErrorAsync("工程迁移失败", ex.Message);
		}
	}

	private async void OfflineUpdate_Click(object? sender, RoutedEventArgs args)
	{
		if (_busy || !EnabledFeature("offlineUpdate"))
		{
			return;
		}
		try
		{
			string root = UserDataFile.BaseDirectory;
			StudioPanel panel = new StudioPanel("离线更新与回退", "从可信来源取得 V1.0 便携 ZIP 和 SHA-256 校验值。仅覆盖七个发行文件，保留 RuinaData 与其他文件。更新前请另外备份重要工程。", 710.0);
			TextBlock current = StudioPanel.Note("正在检查当前构建…");
			panel.Body.Children.Add(current);
			TextBox zip = panel.Field("便携 ZIP 文件");
			StudioPanel.Command(panel.Body, "选择 ZIP", async () =>
			{
				try
				{
					string text2 = (await panel.StorageProvider.OpenFilePickerAsync(new FilePickerOpenOptions
					{
						Title = "选择可信的便携 ZIP",
						AllowMultiple = false,
						FileTypeFilter = new _003C_003Ez__ReadOnlySingleElementList<FilePickerFileType>(new FilePickerFileType("便携 ZIP")
						{
							Patterns = new _003C_003Ez__ReadOnlySingleElementList<string>("*.zip")
						})
					})).FirstOrDefault()?.TryGetLocalPath();
					if (text2 != null)
					{
						zip.Text = text2;
					}
				}
				catch (Exception ex2)
				{
					panel.Status.Text = ex2.Message;
				}
			});
			TextBox digest = panel.Field("发布方提供的 SHA-256", "", "可粘贴 .sha256 中的整行内容");
			panel.Body.Children.Add(StudioPanel.Note("回退副本（按备份时间从新到旧）"));
			ComboBox backups = new ComboBox();
			panel.Body.Children.Add(backups);
			if (Directory.Exists(PortableLayout.Releases))
			{
				ModProjectService.RequireWritableDestination(PortableLayout.Releases);
				backups.ItemsSource = (from path in Directory.EnumerateDirectories(PortableLayout.Releases)
					where File.Exists(System.IO.Path.Combine(path, "RELEASE-MANIFEST.txt"))
					select path).Select(System.IO.Path.GetFileName).OrderDescending().ToArray();
				if (backups.ItemCount != 0)
				{
					backups.SelectedIndex = 0;
				}
			}
			string text = PortableUpdate.LogFile(root);
			ModProjectService.RequireWritableDestination(text);
			if (File.Exists(text) && new FileInfo(text).Length < 4096)
			{
				panel.Body.Children.Add(StudioPanel.Note("最近一次更新\n" + File.ReadAllText(text)));
			}
			bool queued = false;
			panel.Run("检查便携包", () => Prepare(rollback: false), primary: true);
			panel.Run("检查回退副本", () => Prepare(rollback: true));
			StudioPanel.Command(panel.Actions, "关闭", panel.Close);
			panel.Opened += async (object? _, EventArgs _) =>
			{
				try
				{
					TextBlock textBlock = current;
					textBlock.Text = "当前    " + await Task.Run(() => PortableUpdate.Inspect(root));
				}
				catch (Exception ex2)
				{
					current.Text = "当前构建无法自动更新。" + ex2.Message;
				}
			};
			await panel.ShowDialog(this);
			if (queued)
			{
				Close();
			}
			async Task Prepare(bool rollback)
			{
				if (HasFormDrafts || XmlDirty || CodeDirty || _pluginBuild != null)
				{
					throw new InvalidOperationException("请先保存修改并等待编译完成。");
				}
				if (!(Application.Current?.ApplicationLifetime is IClassicDesktopStyleApplicationLifetime classicDesktopStyleApplicationLifetime) || classicDesktopStyleApplicationLifetime.Windows.OfType<MainWindow>().Any((MainWindow window) => window != this))
				{
					throw new InvalidOperationException("请在便携版中使用，并先关闭其他工作区。");
				}
				string hash = null;
				string path2;
				if (rollback)
				{
					if (!(backups.SelectedItem is string path))
					{
						throw new InvalidOperationException("请先选择回退副本。");
					}
					path2 = System.IO.Path.Combine(PortableLayout.Releases, path);
				}
				else
				{
					path2 = zip.Text?.Trim() ?? "";
					hash = digest.Text?.Split((char[]?)null, StringSplitOptions.RemoveEmptyEntries).FirstOrDefault() ?? "";
					if (!File.Exists(path2) || hash.Length != 64)
					{
						throw new InvalidOperationException("请选择便携包，并填写 SHA-256。");
					}
				}
				panel.Status.Text = "正在校验构建、数据格式和备份…";
				PortableUpdate.Plan plan = await Task.Run(() => PortableUpdate.Prepare(root, path2, hash));
				try
				{
					StudioPanel confirm = new StudioPanel(rollback ? "确认回退" : "确认更新", $"当前    {plan.Current}\n目标    {plan.Next}\n备份    {plan.Backup}\n\n确认后退出程序，由旧版本在后台替换文件。完成后手动打开。校验值用于核对内容，请确认来源可信。", 620.0, 420.0);
					StudioPanel.Command(confirm.Actions, "取消", () =>
					{
						confirm.Close(false);
					});
					StudioPanel.Command(confirm.Actions, "退出并安装", () =>
					{
						confirm.Close(true);
					}, primary: true);
					if (!(await confirm.ShowDialog<bool>(panel)))
					{
						panel.Status.Text = "已取消，原构建保持不变。";
					}
					else
					{
						PortableUpdate.Queue(plan);
						queued = true;
						panel.Actions.IsEnabled = true;
						panel.Close();
					}
				}
				finally
				{
					if (!queued)
					{
						PortableUpdate.Discard(plan.Backup);
					}
				}
			}
		}
		catch (Exception ex)
		{
			await ShowErrorAsync("离线更新失败", ex.Message);
		}
	}
}
