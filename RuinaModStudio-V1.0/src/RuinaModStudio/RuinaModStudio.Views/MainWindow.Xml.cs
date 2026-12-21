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
	private void SetXml(string? path, string text)
	{
		_currentXmlPath = path;
		_originalXml = text;
		XmlSourceEditor.IsReadOnly = path == null;
		XmlSourceEditor.Text = text;
		XmlLocation.Text = ((path == null || _project == null) ? "请选择 XML 或本地化 TXT 文件" : System.IO.Path.GetRelativePath(_project.RootPath, path));
		ShowDraftStatus();
	}

	private static bool IsXmlFile(string path)
	{
		bool flag = path.EndsWith(".xml", StringComparison.OrdinalIgnoreCase);
		if (!flag)
		{
			bool flag2 = path.EndsWith(".txt", StringComparison.OrdinalIgnoreCase);
			if (flag2)
			{
				bool flag3;
				switch (System.IO.Path.GetFileName(path))
				{
				case "_BattleCards.txt":
				case "_Books.txt":
				case "_PassiveDesc.txt":
					flag3 = true;
					break;
				default:
					flag3 = false;
					break;
				}
				flag2 = flag3 || ModProjectService.LooksLikeXml(path);
			}
			flag = flag2;
		}
		return flag;
	}

	private async Task RefreshXmlAsync()
	{
		ModProject project = _project;
		if (project == null)
		{
			return;
		}
		int version = ++_xmlScan;
		try
		{
			string[] xmlFiles = await Task.Run(() => (from x in ModProjectService.EnumerateProjectFiles(project.RootPath).Where(IsXmlFile)
				select System.IO.Path.GetRelativePath(project.RootPath, x)).Order(StringComparer.OrdinalIgnoreCase).ToArray());
			if (project == _project && version == _xmlScan)
			{
				_xmlFiles = xmlFiles;
				FilterXmlFiles();
			}
		}
		catch (Exception ex)
		{
			SetStatus("无法列出 XML 文件：" + ex.Message);
		}
	}

	private void FilterXmlFiles()
	{
		_filtering = true;
		try
		{
			string query = XmlFileFilter.Text?.Trim() ?? "";
			XmlFileList.ItemsSource = _xmlFiles.Where((string f) => f.Contains(query, StringComparison.OrdinalIgnoreCase)).ToArray();
			XmlFileList.SelectedItem = ((_currentXmlPath != null && _project != null) ? System.IO.Path.GetRelativePath(_project.RootPath, _currentXmlPath) : null);
		}
		finally
		{
			_filtering = false;
		}
	}

	private async void XmlFileList_SelectionChanged(object? sender, SelectionChangedEventArgs e)
	{
		if (!_filtering && !_loadingXml && XmlFileList.SelectedItem is string relative)
		{
			await OpenXmlAsync(relative);
		}
	}

	private async Task OpenXmlAsync(string relative, int? line = null, bool reload = false)
	{
		if (!EnabledFeature("xml"))
		{
			SetStatus("XML 工作台已关闭，可在功能管理中心启用。");
		}
		else
		{
			if (_project == null || _loadingXml)
			{
				return;
			}
			_loadingXml = true;
			try
			{
				string path = ModProjectService.ProjectPath(_project, relative);
				if (!File.Exists(path))
				{
					throw new FileNotFoundException("文件尚不存在，请检查清单。", path);
				}
				string text = System.IO.Path.GetExtension(path).ToLowerInvariant();
				if ((!(text == ".xml") && !(text == ".txt")) || 1 == 0)
				{
					throw new InvalidDataException("工作台只打开 XML 和本地化 TXT。");
				}
				if (((path != _currentXmlPath) | reload) || (!XmlDirty && line.HasValue))
				{
					bool flag = XmlDirty;
					if (flag)
					{
						flag = !(await ConfirmAsync("未保存的 XML", "放弃当前文件的修改，重新读取磁盘内容吗？", "放弃修改"));
					}
					if (flag)
					{
						return;
					}
					SetXml(path, File.ReadAllText(path));
					SetStatus("已读取 " + XmlLocation.Text + "。");
				}
				if (_currentPage != "xml")
				{
					ShowPage("xml");
				}
				if (line.HasValue)
				{
					int valueOrDefault = line.GetValueOrDefault();
					XmlFileFilter.Text = "";
					DocumentLine lineByNumber = XmlSourceEditor.Document.GetLineByNumber(Math.Clamp(valueOrDefault, 1, XmlSourceEditor.Document.LineCount));
					XmlSourceEditor.Select(lineByNumber.Offset, lineByNumber.Length);
					XmlSourceEditor.ScrollToLine(lineByNumber.LineNumber);
					XmlSourceEditor.Focus();
					SetStatus($"已定位到第 {lineByNumber.LineNumber} 行。");
				}
			}
			catch (Exception ex)
			{
				await ShowErrorAsync("读取 XML 失败", ex.Message);
			}
			finally
			{
				_loadingXml = false;
				FilterXmlFiles();
			}
		}
	}

	private async void RefreshXml_Click(object? sender, RoutedEventArgs e)
	{
		await RefreshXmlAsync();
	}

	private async void ReloadXml_Click(object? sender, RoutedEventArgs e)
	{
		if (_currentXmlPath != null && _project != null)
		{
			await OpenXmlAsync(System.IO.Path.GetRelativePath(_project.RootPath, _currentXmlPath), null, reload: true);
		}
	}

	private async void SaveXml_Click(object? sender, RoutedEventArgs e)
	{
		await SaveXmlFromUiAsync(sender, e);
	}

	private async Task SaveXmlFromUiAsync(object? sender, RoutedEventArgs e)
	{
		if (_currentXmlPath == null || _project == null)
		{
			SetStatus("请先选择要保存的文件。");
			return;
		}
		try
		{
			bool flag = HasFormDrafts;
			if (flag)
			{
				flag = !(await ConfirmAsync("表单有未保存的修改", "保存 XML 会从磁盘重新载入书页和被动表单。确定继续吗？", "保存并刷新"));
			}
			if (flag)
			{
				return;
			}
			string text = XmlSourceEditor.Text;
			_service.SaveText(_project, _currentXmlPath, text, _originalXml);
			_originalXml = text;
			UpdateHistory();
			ShowDraftStatus();
			string fileName = System.IO.Path.GetFileName(_currentXmlPath);
			if ((fileName == "StageModInfo.xml" || fileName == "StageModLocalizeInfo.xml") ? true : false)
			{
				_project = _service.Open(_project.RootPath);
				UpdateProjectUi();
			}
			else
			{
				RefreshEditorLists();
				_ = RefreshStatsAsync();
			}
			InvalidateChecks();
			SetStatus("已保存 " + XmlLocation.Text + "。");
		}
		catch (Exception ex)
		{
			await ShowErrorAsync("XML 无效或保存失败", ex.Message);
		}
	}

	private async void ValidateXml_Click(object? sender, RoutedEventArgs e)
	{
		try
		{
			XDocument.Parse(XmlSourceEditor.Text);
			SetStatus("当前文档 XML 语法正确。");
		}
		catch (Exception ex)
		{
			await ShowErrorAsync("XML 语法错误", ex.Message);
		}
	}

	private async void FormatXml_Click(object? sender, RoutedEventArgs e)
	{
		if (_currentXmlPath == null)
		{
			return;
		}
		try
		{
			XDocument xDocument = XDocument.Parse(XmlSourceEditor.Text);
			string text = ((xDocument.Declaration == null) ? "" : (xDocument.Declaration?.ToString() + Environment.NewLine)) + xDocument;
			XmlSourceEditor.Document.Replace(0, XmlSourceEditor.Text.Length, text);
			SetStatus("已格式化草稿，Ctrl + Z 可撤销。");
		}
		catch (Exception ex)
		{
			await ShowErrorAsync("无法格式化", ex.Message);
		}
	}

	private void FindXml_Click(object? sender, RoutedEventArgs e)
	{
		string text = XmlQuery.Text;
		if (string.IsNullOrEmpty(text))
		{
			XmlQuery.Focus();
			return;
		}
		string text2 = XmlSourceEditor.Text;
		int startIndex = Math.Min(text2.Length, XmlSourceEditor.SelectionStart + XmlSourceEditor.SelectionLength);
		int num = text2.IndexOf(text, startIndex, StringComparison.OrdinalIgnoreCase);
		if (num < 0)
		{
			num = text2.IndexOf(text, StringComparison.OrdinalIgnoreCase);
		}
		if (num < 0)
		{
			SetStatus("文档中没有找到该文本。");
			return;
		}
		XmlSourceEditor.Select(num, text.Length);
		int lineNumber = XmlSourceEditor.Document.GetLineByOffset(num).LineNumber;
		XmlSourceEditor.ScrollToLine(lineNumber);
		XmlSourceEditor.Focus();
		SetStatus($"匹配位于第 {lineNumber} 行。");
	}
}
