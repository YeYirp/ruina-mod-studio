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
	private void SetFindings(IReadOnlyList<ValidationFinding> findings)
	{
		_findings = findings;
		CheckSummary.Text = CheckReport.Summary(findings);
		CheckOutput.Text = ((findings.Count == 0) ? "未发现静态检查问题。请在游戏内测试 DLL 加载与战斗效果。" : "选择一项查看详情，双击可打开对应的 XML 或本地化文件。");
		OnlyErrors.IsChecked = false;
		FilterFindings();
	}

	private void FilterFindings()
	{
		FindingList.ItemsSource = (from f in _findings
			where OnlyErrors.IsChecked != true || f.IsBlocking
			select new FindingItem(f)).ToArray();
	}

	private async void GoToFinding_Click(object? sender, RoutedEventArgs e)
	{
		if (FindingList.SelectedItem is FindingItem findingItem)
		{
			string file = findingItem.Finding.File;
			if (file != null)
			{
				await OpenXmlAsync(file, findingItem.Finding.Line ?? 1);
				return;
			}
		}
		SetStatus("请选择带有文件位置的检查结果。");
	}

	private void SetBusy(bool busy)
	{
		_busy = busy;
		if (Content is Control control)
		{
			control.IsEnabled = !busy;
		}
	}

	private async Task WithProjectAsync(string label, Func<ModProject, Task> action)
	{
		if (_busy)
		{
			return;
		}
		if (_pluginBuild != null)
		{
			SetStatus("请等待 DLL 编译结束或先取消编译。");
			return;
		}
		if (_project == null)
		{
			SetStatus("请先新建或打开项目。");
			return;
		}
		SetBusy(busy: true);
		try
		{
			SetStatus(label + "中…");
			await action(_project);
		}
		catch (Exception ex)
		{
			SetStatus(label + "失败。");
			await ShowErrorAsync(label + "失败", ex.Message);
		}
		finally
		{
			SetBusy(busy: false);
		}
	}

	private async void RunChecks_Click(object? sender, RoutedEventArgs e)
	{
		await WithProjectAsync("项目检查", async (ModProject p) =>
		{
			IReadOnlyList<ValidationFinding> findings = await Task.Run(() => InspectForEditor(p));
			SetFindings(findings);
			ShowPage("check");
			SetStatus("磁盘文件检查完成，" + CheckReport.Summary(findings) + "。");
		});
	}

	private async void ExportCheckReport_Click(object? sender, RoutedEventArgs e)
	{
		if (!EnabledFeature("checkExport"))
		{
			return;
		}
		string extension = ((sender as Button)?.Tag as string) ?? ".md";
		await WithProjectAsync("导出报告", async (ModProject p) =>
		{
			string path = await SaveFileAsync("导出检查报告（请选择项目外的位置）", ModProjectService.SafeName(p.Title) + "-check", extension);
			if (path == null)
			{
				SetStatus("已取消导出。");
			}
			else
			{
				IReadOnlyList<ValidationFinding> findings = await Task.Run(() => InspectForEditor(p));
				SetFindings(findings);
				CheckReport.Export(p, findings, path);
				SetStatus("检查报告已导出至 " + path);
			}
		});
	}

	private async void BackupProject_Click(object? sender, RoutedEventArgs e)
	{
		if (!EnabledFeature("sourceBackup"))
		{
			return;
		}
		bool flag = XmlDirty || CodeDirty || HasFormDrafts;
		if (flag)
		{
			flag = !(await ConfirmAsync("有未保存的草稿", "备份只包含已保存的文件及制作参数。要继续吗？", "继续备份"));
		}
		if (flag)
		{
			return;
		}
		await WithProjectAsync("备份项目", async (ModProject p) =>
		{
			string path = await SaveFileAsync("备份已保存的项目文件（请选择项目外的位置）", ModProjectService.SafeName(p.Title) + "-backup", ".zip", backup: true);
			if (path == null)
			{
				SetStatus("已取消备份。");
			}
			else
			{
				await _service.CreateProjectBackupAsync(p, path);
				SetStatus("项目备份已创建。");
				await ShowInfoAsync("备份完成", path);
			}
		});
	}

	private async void Package_Click(object? sender, RoutedEventArgs e)
	{
		if (!EnabledFeature((sender == ExportWorkshop) ? "workshopFolder" : "runtimeZip") || ((XmlDirty || CodeDirty || HasFormDrafts) && !(await ConfirmAsync("有未保存的草稿", "只打包磁盘上已保存的文件，继续吗？", "继续打包"))))
		{
			return;
		}
		await WithProjectAsync("打包", async (ModProject p) =>
		{
			IReadOnlyList<ValidationFinding> findings = await Task.Run(() => InspectForEditor(p));
			SetFindings(findings);
			if (findings.Any((ValidationFinding f) => f.IsBlocking))
			{
				ShowPage("check");
				OnlyErrors.IsChecked = true;
				SetStatus("已停止打包，请先修复检查列表中的错误。");
			}
			else
			{
				List<V10Features.PreflightItem> source = await Task.Run(() => V10Features.PackagePreflight(p));
				if (source.Where((V10Features.PreflightItem x) => !x.Passed).ToList().Count > 0)
				{
					string text = string.Join("\n", source.Select((V10Features.PreflightItem x) => $"{(x.Passed ? "✓" : "!")} {x.Check}：{x.Detail}"));
					if (!(await ConfirmAsync("打包前预检", text + "\n\n仍然继续打包吗？", "继续打包")))
					{
						return;
					}
				}
				if (sender == ExportWorkshop)
				{
					string folder = await PickFolderAsync("选择空文件夹生成工坊上传目录（仅本地）");
					if (folder == null)
					{
						SetStatus("已取消生成工坊目录。");
					}
					else
					{
						await _service.ExportWorkshopAsync(p, folder);
						SetStatus("工坊目录已在本地生成。");
						await ShowInfoAsync("工坊目录已生成", folder + "\n已检查导出结构，请自行上传。未连接 Steam。");
					}
				}
				else
				{
					string path = await SaveFileAsync("发布 ZIP（请选择项目外的位置）", ModProjectService.SafeName(p.Title), ".zip");
					if (path == null)
					{
						SetStatus("已取消打包。");
					}
					else
					{
						await _service.PackageAsync(p, path);
						SetStatus("Mod ZIP 发布包已创建。");
						await ShowInfoAsync("打包完成", path + "\n" + CheckReport.Summary(findings) + "。可在项目检查页查看详情。");
					}
				}
			}
		});
	}
}
