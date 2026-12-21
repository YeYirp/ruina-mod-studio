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
	private void RememberProjectTab()
	{
		if (_activeProjectTab != null && _projects.TryGetValue(_activeProjectTab, out ProjectTab value))
		{
			_projects[_activeProjectTab] = value with
			{
				Page = _currentPage,
				Pages = _workspaceTabs.ToArray()
			};
		}
		_activeProjectTab = null;
	}

	private void RestoreProjectTab()
	{
		if (_project != null && EnabledFeature("projectTabs") && _projects.TryGetValue(_project.RootPath, out ProjectTab value))
		{
			_workspaceTabs.Clear();
			_workspaceTabs.AddRange(value.Pages.Where(EnabledFeature));
			ShowPage(EnabledFeature(value.Page) ? value.Page : "dashboard");
		}
		DrawProjectTabs();
	}

	private void DrawProjectTabs()
	{
		ProjectTabs.Children.Clear();
		ProjectStrip.IsVisible = false;
		if (ActiveFeature("projectTabs") && !EnabledFeature("projectTabs"))
		{
			return;
		}
		if (!ActiveFeature("projectTabs"))
		{
			foreach (KeyValuePair<string, ProjectTab> project in _projects)
			{
				if (project.Key != _project?.RootPath)
				{
					_service.ClearHistory(project.Value.Project);
				}
			}
			_projects.Clear();
			_activeProjectTab = null;
			return;
		}
		if (_project != null)
		{
			_activeProjectTab = _project.RootPath;
			_projects[_activeProjectTab] = new ProjectTab(_project, _currentPage, _workspaceTabs.ToArray());
		}
		if (_projects.Count < 2)
		{
			return;
		}
		ProjectStrip.IsVisible = true;
		foreach (var (path, tab) in _projects)
		{
			bool active = string.Equals(path, _activeProjectTab, StringComparison.OrdinalIgnoreCase);
			TextBlock content = new TextBlock
			{
				Text = tab.Project.Title,
				MaxWidth = 210.0,
				TextTrimming = TextTrimming.CharacterEllipsis
			};
			Button button = new Button
			{
				Content = content,
				Padding = new Thickness(10.0, 3.0),
				MinHeight = 28.0,
				Tag = path
			};
			ToolTip.SetTip(button, path);
			button.Classes.Set("primary", active);
			button.Click += async (object? _, RoutedEventArgs _) =>
			{
				if (!active)
				{
					await SwitchProjectTabAsync(path);
				}
			};
			ProjectTabs.Children.Add(button);
			if (active)
			{
				Avalonia.Threading.Dispatcher.UIThread.Post(() =>
				{
					button.BringIntoView();
				});
			}
			Button button2 = new Button
			{
				Content = "×",
				MinHeight = 28.0,
				Padding = new Thickness(6.0, 2.0),
				Margin = new Thickness(0.0, 0.0, 6.0, 0.0)
			};
			ToolTip.SetTip(button2, "关闭工程标签并清除其撤销记录，保留工程文件");
			button2.Click += async (object? _, RoutedEventArgs _) =>
			{
				bool flag = active;
				if (flag)
				{
					flag = !(await SwitchProjectTabAsync(_projects.Keys.First((string x) => !x.Equals(path, StringComparison.OrdinalIgnoreCase))));
				}
				if (!flag)
				{
					if (_projects.Remove(path))
					{
						_service.ClearHistory(tab.Project);
					}
					DrawProjectTabs();
				}
			};
			ProjectTabs.Children.Add(button2);
		}
	}

	internal async Task<bool> SwitchProjectTabAsync(string path)
	{
		bool flag = !EnabledFeature("projectTabs") || !_projects.ContainsKey(path);
		if (!flag)
		{
			flag = !(await CanReplaceWorkspaceAsync());
		}
		if (flag)
		{
			return false;
		}
		try
		{
			if (ModProjectService.IsProtectedSource(path))
			{
				throw new IOException("请重新以独立副本方式打开此来源。");
			}
			ModProject modProject = (_project = _service.Open(path));
			ResetWorkspace();
			SetStatus("已切换工程 · " + modProject.Title);
			await TryOfferDraftRestoreAsync();
			return true;
		}
		catch (Exception ex)
		{
			SetStatus("无法切换工程。" + ex.Message);
			return false;
		}
	}
}
