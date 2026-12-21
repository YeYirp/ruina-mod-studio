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
	private async void ProjectSearch_Click(object? sender, RoutedEventArgs e)
	{
		if (!EnabledFeature("search"))
		{
			return;
		}
		ModProject project = _project;
		if (project == null)
		{
			SetStatus("请先打开项目。");
			return;
		}
		try
		{
			(ModProject, ProjectSearchQuery)? lastSearch = _lastSearch;
			ProjectSearchQuery projectSearchQuery;
			if (lastSearch.HasValue)
			{
				(ModProject, ProjectSearchQuery) valueOrDefault = lastSearch.GetValueOrDefault();
				if (valueOrDefault.Item1 == project)
				{
					projectSearchQuery = valueOrDefault.Item2;
					goto IL_00a4;
				}
			}
			projectSearchQuery = new ProjectSearchQuery("");
			goto IL_00a4;
			IL_00a4:
			ProjectSearchQuery initial = projectSearchQuery;
			ProjectSearchWindow dialog = new ProjectSearchWindow(project, initial);
			ProjectSearchHit hit = await dialog.ShowDialog<ProjectSearchHit>(this);
			if (project != _project)
			{
				return;
			}
			_lastSearch = (project, dialog.Query);
			if ((object)hit == null)
			{
				return;
			}
			string path = ModProjectService.ProjectPath(project, hit.RelativePath);
			if (path.EndsWith(".cs", StringComparison.OrdinalIgnoreCase))
			{
				if (!EnabledFeature("code"))
				{
					SetStatus("C# 工坊已关闭，可在功能管理中心启用。");
					return;
				}
				await OpenCodeHitAsync(project, path, hit);
			}
			else
			{
				await OpenXmlAsync(hit.RelativePath, hit.Line);
				if (_currentXmlPath == path && _currentPage == "xml")
				{
					SelectSearchHit(XmlSourceEditor, hit);
				}
			}
		}
		catch (Exception ex)
		{
			await ShowErrorAsync("无法打开搜索结果", ex.Message);
		}
	}

	private async Task OpenCodeHitAsync(ModProject project, string path, ProjectSearchHit hit)
	{
		StringComparison comparisonType = (OperatingSystem.IsWindows() ? StringComparison.OrdinalIgnoreCase : StringComparison.Ordinal);
		if (!path.Equals(_currentCodePath, comparisonType) || !CodeDirty)
		{
			string code = await File.ReadAllTextAsync(path);
			bool flag = project != _project;
			if (!flag)
			{
				flag = !(await CanReplaceCodeAsync());
			}
			if (flag || project != _project)
			{
				return;
			}
			SetCode(path, code);
		}
		ShowPage("code");
		SelectSearchHit(CodePreviewEditor, hit);
	}

	private void SelectSearchHit(TextEditor editor, ProjectSearchHit hit)
	{
		TextDocument document = editor.Document;
		DocumentLine lineByNumber = document.GetLineByNumber(Math.Min(hit.Line, document.LineCount));
		int num = lineByNumber.Offset + hit.Column - 1;
		if (lineByNumber.LineNumber == hit.Line && hit.Column - 1 <= lineByNumber.Length - hit.Match.Length && document.GetText(num, hit.Match.Length) == hit.Match)
		{
			editor.Select(num, hit.Match.Length);
			editor.ScrollTo(hit.Line, hit.Column);
			SetStatus(hit.RelativePath + " · " + hit.Location);
		}
		else
		{
			editor.Select(lineByNumber.Offset, 0);
			editor.ScrollToLine(lineByNumber.LineNumber);
			SetStatus("当前草稿或文件内容已变化，未在原位置找到搜索文本。");
		}
		editor.Focus();
	}
}
