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
	private void UpdateHistory()
	{
		ProjectHistoryState projectHistoryState = ((_project == null) ? null : _service.GetHistory(_project));
		UndoProject.IsEnabled = (object)projectHistoryState?.Undo != null;
		RedoProject.IsEnabled = (object)projectHistoryState?.Redo != null;
		ToolTip.SetTip(UndoProject, "撤销项目写入  ·  Ctrl + Alt + Z\n" + Describe(projectHistoryState?.Undo));
		ToolTip.SetTip(RedoProject, "重做项目写入  ·  Ctrl + Alt + Y\n" + Describe(projectHistoryState?.Redo));
		HistoryNotice.IsVisible = projectHistoryState?.Notice != null;
		ToolTip.SetTip(HistoryNotice, projectHistoryState?.Notice);
	}

	private static string Describe(EditHistoryStep? step)
	{
		if ((object)step != null)
		{
			return $"{step.Name}  ·  {step.Paths.Count} 个文件\n" + string.Join("\n", step.Paths.Take(4)) + ((step.Paths.Count > 4) ? "\n…" : "");
		}
		return "暂无记录";
	}

	private async void ViewHistory_Click(object? sender, RoutedEventArgs e)
	{
		if (_project == null)
		{
			SetStatus("请先打开项目。");
			return;
		}
		ProjectHistoryState history = _service.GetHistory(_project);
		await ShowInfoAsync("项目编辑历史", $"可撤销 {history.UndoCount} 步   ·   Ctrl + Alt + Z\n{Describe(history.Undo)}\n\n可重做 {history.RedoCount} 步   ·   Ctrl + Alt + Y\n{Describe(history.Redo)}\n\n本次会话使用 {(double)history.Bytes / 1048576.0:F2} MiB。最多保留 40 步、32 MiB。\n" + "记录表单、资料、翻译表和项目内 XML、TXT、C# 的保存。切换项目或关闭窗口时清空。素材管理和批量音频转换支持整批撤销，普通导入、单独另存和编译输出除外。" + ((history.Notice == null) ? "" : ("\n" + history.Notice)));
	}

	private async void History_Click(object? sender, RoutedEventArgs e)
	{
		if (_busy)
		{
			return;
		}
		if (_project == null)
		{
			SetStatus("请先打开项目。");
			return;
		}
		if (HasFormDrafts || XmlDirty || CodeDirty)
		{
			ShowDraftStatus();
			SetStatus("草稿已保留。先保存或放弃右侧列出的修改，再撤销或重做项目写入。");
			return;
		}
		bool redo = sender == RedoProject;
		if (!(redo ? RedoProject : UndoProject).IsEnabled)
		{
			SetStatus(redo ? "没有可重做的操作。" : "没有可撤销的操作。");
			return;
		}
		string verb = (redo ? "重做" : "撤销");
		await WithProjectAsync(verb, async (ModProject project) =>
		{
			EditHistoryStep step = await Task.Run(() => (!redo) ? _service.Undo(project) : _service.Redo(project));
			UpdateHistory();
			InvalidateChecks();
			try
			{
				Reload(_currentXmlPath, ref _detachedXml, SetXml);
				Reload(_currentCodePath, ref _detachedCode, SetCode);
				if (step.Paths.Any((string p) => (p == "StageModInfo.xml" || p == "StageModLocalizeInfo.xml") ? true : false))
				{
					try
					{
						_project = _service.Open(project.RootPath);
					}
					catch (XmlException)
					{
						_project = new ModProject
						{
							RootPath = project.RootPath,
							Title = System.IO.Path.GetFileName(project.RootPath)
						};
					}
				}
				if (Changed(ModProjectService.RuleFile(project)))
				{
					ReadRuleList();
					SetRule(_rules.FirstOrDefault());
				}
				if (_story != null && (Changed(_story.TextPath) || Changed(_story.EffectPath)))
				{
					string textPath = _story.TextPath;
					SetStory(null);
					if (File.Exists(textPath))
					{
						SetStory(_service.OpenStory(_project, System.IO.Path.GetFileName(textPath)));
					}
				}
				if (_currentPage == "story")
				{
					StoryFilesRefresh();
				}
				UpdateProjectUi();
				if (_currentPage == "assets")
				{
					RefreshAssets();
				}
				if (_currentPage == "receptions")
				{
					ReloadInvitation(_invitationTable, (_invitationDraft == null) ? null : _invitationTable.Id(_invitationDraft));
				}
				await RefreshXmlAsync();
				ShowDraftStatus();
				SetStatus($"已{verb}「{step.Name}」 · {step.Paths.Count} 个文件。");
			}
			catch (Exception ex2)
			{
				await ShowErrorAsync("已" + verb + "，界面刷新失败", "磁盘已更新。请重新打开项目核对内容。\n" + ex2.Message);
			}
			bool Changed(string path)
			{
				return step.Paths.Contains(System.IO.Path.GetRelativePath(project.RootPath, path).Replace(System.IO.Path.DirectorySeparatorChar, '/'), OperatingSystem.IsWindows() ? StringComparer.OrdinalIgnoreCase : StringComparer.Ordinal);
			}
			void Reload(string? path, ref string? detached, Action<string?, string> load)
			{
				if (path != null)
				{
					detached = null;
				}
				string text = path ?? detached;
				if (text != null && Changed(text))
				{
					if (!File.Exists(text))
					{
						detached = text;
						load(null, "");
					}
					else
					{
						string text2 = ModProjectService.ProjectPath(project, System.IO.Path.GetRelativePath(project.RootPath, text));
						load(text2, File.ReadAllText(text2));
						detached = null;
					}
				}
			}
		});
	}

	private void RefreshAfterTranslation()
	{
		UpdateHistory();
		InvalidateChecks();
		if (_currentXmlPath != null && !XmlDirty && File.Exists(_currentXmlPath))
		{
			SetXml(_currentXmlPath, File.ReadAllText(_currentXmlPath));
		}
		_ = RefreshXmlAsync();
		_ = RefreshStatsAsync();
	}
}
