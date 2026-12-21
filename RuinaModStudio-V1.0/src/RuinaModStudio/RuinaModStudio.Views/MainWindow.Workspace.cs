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
	private void ToggleSidebar()
	{
		ApplySidebar(!_sidebarCollapsed);
		if (!EnabledFeature("layout") || Width < CollapseThreshold || Program.SafeMode)
		{
			return;
		}
		_settings.SidebarCollapsed = _sidebarCollapsed;
		try
		{
			_settingsService.Save(_settings);
		}
		catch (Exception ex)
		{
			SetStatus(ex.Message);
		}
	}

	private void Window_SizeChanged(object? sender, SizeChangedEventArgs e)
	{
		if (Sidebar != null && !(e.NewSize.Width <= 0.0))
		{
			LimitToolbar(e.NewSize.Width);
			bool flag = e.NewSize.Width < CollapseThreshold;
			if (flag != e.PreviousSize.Width < CollapseThreshold)
			{
				ApplySidebar(flag || (EnabledFeature("layout") && _settings.SidebarCollapsed));
			}
		}
	}

	private void ConnectWorkspace()
	{
		BackPage.Click += (object? _, RoutedEventArgs _) =>
		{
			BrowsePage(forward: false);
		};
		ForwardPage.Click += (object? _, RoutedEventArgs _) =>
		{
			BrowsePage(forward: true);
		};
		WatchForms();
		DashboardRecent.ItemTemplate = new FuncDataTemplate<string>((string path, INameScope _) =>
		{
			StackPanel stackPanel = new StackPanel
			{
				Spacing = 2.0,
				Children = 
				{
					(Control)new TextBlock
					{
						Text = System.IO.Path.GetFileName(System.IO.Path.TrimEndingDirectorySeparator(path)),
						FontWeight = FontWeight.DemiBold,
						TextTrimming = TextTrimming.CharacterEllipsis
					},
					(Control)new TextBlock
					{
						Text = path,
						Classes = { "muted" },
						FontSize = 11.0,
						TextTrimming = TextTrimming.CharacterEllipsis
					}
				}
			};
			ToolTip.SetTip(stackPanel, path);
			return stackPanel;
		});
		DashboardRecent.SelectionChanged += (object? _, SelectionChangedEventArgs _) =>
		{
			OpenRecent.IsEnabled = DashboardRecent.SelectedItem is string;
		};
		TextBox[] array = new TextBox[3] { CardSearch, KeypageSearch, PassiveSearch };
		foreach (TextBox filter in array)
		{
			filter.KeyDown += (object? _, KeyEventArgs e) =>
			{
				if (e.Key == Key.Return && e.KeyModifiers == KeyModifiers.None && !_busy)
				{
					e.Handled = true;
					RefreshEditorLists_Click(filter, e);
				}
			};
		}
		TemplateSearch.KeyDown += (object? _, KeyEventArgs e) =>
		{
			if (e.Key == Key.Return)
			{
				RefreshTemplates();
				e.Handled = true;
			}
		};
		OnlyFavorites.IsCheckedChanged += (object? _, RoutedEventArgs _) =>
		{
			RefreshTemplates();
		};
		XmlSourceEditor.TextChanged += (object? _, EventArgs _) =>
		{
			QueueDraftStatus();
		};
		CodePreviewEditor.TextChanged += (object? _, EventArgs _) =>
		{
			QueueDraftStatus();
		};
		XmlFileFilter.TextChanged += (object? _, TextChangedEventArgs _) =>
		{
			FilterXmlFiles();
		};
		OnlyErrors.IsCheckedChanged += (object? _, RoutedEventArgs _) =>
		{
			FilterFindings();
		};
		FindingList.SelectionChanged += (object? _, SelectionChangedEventArgs _) =>
		{
			if (FindingList.SelectedItem is FindingItem findingItem)
			{
				CheckOutput.Text = findingItem.ToString();
			}
		};
		FindingList.DoubleTapped += (object? _, TappedEventArgs _) =>
		{
			GoToFinding_Click(null, new RoutedEventArgs());
		};
		DashboardRecent.DoubleTapped += (object? _, TappedEventArgs _) =>
		{
			OpenRecentProject_Click(null, new RoutedEventArgs());
		};
		RecentProjectsList.DoubleTapped += (object? _, TappedEventArgs _) =>
		{
			OpenRecentProject_Click(null, new RoutedEventArgs());
		};
		Closing += Window_Closing;
		Closed += (object? _, EventArgs _) =>
		{
			_draftTimer?.Stop();
			ReleaseGrammars();
			ClearSavedSnapshot();
			_pluginBuild?.Cancel();
			_preview?.Dispose();
			(CardPreviewArt.Source as IDisposable)?.Dispose();
		};
		AddHandler(InputElement.KeyDownEvent, WorkspaceKeyDown, RoutingStrategies.Tunnel);
	}

	private void WorkspaceKeyDown(object? sender, KeyEventArgs e)
	{
		if (_busy)
		{
			return;
		}
		if (MatchesShortcut("tasks", e) && EnabledFeature("tasks"))
		{
			e.Handled = true;
			TaskList_Click(sender, e);
		}
		else if (MatchesShortcut("help", e) && EnabledFeature("help"))
		{
			e.Handled = true;
			Guide_Click(sender, e);
		}
		else if (e.Key == Key.Space && e.KeyModifiers == KeyModifiers.Control && _currentPage == "code" && GameApi.IsVisible && EnabledFeature("completion") && CodePreviewEditor.IsKeyboardFocusWithin)
		{
			e.Handled = true;
			Compiler_Click(GameApi, e);
		}
		else if (MatchesShortcut("tree", e) && EnabledFeature("tree"))
		{
			e.Handled = true;
			MoveTree((_settings.TreeDock == "hidden") ? "left" : "hidden", save: true);
		}
		else if (HandleTabKeys(e))
		{
			e.Handled = true;
		}
		else if (MatchesShortcut("jump", e) && EnabledFeature("quickFind"))
		{
			e.Handled = true;
			QuickJump_Click(sender, e);
		}
		else if (MatchesShortcut("sidebar", e))
		{
			e.Handled = true;
			ToggleSidebar();
		}
		else if (EnabledFeature("search") && MatchesShortcut("search", e))
		{
			e.Handled = true;
			ProjectSearch_Click(sender, e);
		}
		else if (MatchesShortcut("undo", e) || MatchesShortcut("redo", e))
		{
			e.Handled = true;
			History_Click(MatchesShortcut("undo", e) ? UndoProject : RedoProject, e);
		}
		else if (e.KeyModifiers == KeyModifiers.Control && e.Key == Key.F && _currentPage == "xml")
		{
			e.Handled = true;
			XmlQuery.Focus();
			XmlQuery.SelectAll();
		}
		else
		{
			if (!MatchesShortcut("save", e))
			{
				return;
			}
			e.Handled = true;
			switch (_currentPage)
			{
			case "xml":
				SaveXml_Click(sender, e);
				break;
			case "code":
				SaveCode_Click(sender, e);
				break;
			case "cards":
				if (CardList.SelectedItem == null)
				{
					AddCard_Click(sender, e);
				}
				else
				{
					UpdateCard_Click(sender, e);
				}
				break;
			case "keypages":
				if (KeypageList.SelectedItem == null)
				{
					AddKeypage_Click(sender, e);
				}
				else
				{
					UpdateKeypage_Click(sender, e);
				}
				break;
			case "passives":
				if (PassiveList.SelectedItem == null)
				{
					AddPassive_Click(sender, e);
				}
				else
				{
					UpdatePassive_Click(sender, e);
				}
				break;
			case "rules":
				RuleAction_Click(null, e);
				break;
			case "story":
				StoryAction_Click(null, e);
				break;
			case "receptions":
				SaveReception_Click(sender, e);
				break;
			case "settings":
				SaveSettings_Click(sender, e);
				break;
			default:
				e.Handled = false;
				break;
			}
		}
	}

	private async void Window_Closing(object? sender, WindowClosingEventArgs e)
	{
		if (_closingApproved)
		{
			return;
		}
		if (_busy)
		{
			e.Cancel = true;
			SetStatus("操作正在进行，请稍后关闭。");
		}
		else
		{
			if (!XmlDirty && !CodeDirty && !HasFormDrafts)
			{
				return;
			}
			e.Cancel = true;
			if (_confirmingClose)
			{
				return;
			}
			_confirmingClose = true;
			try
			{
				if (await ConfirmAsync("关闭工作区", "当前项目有未保存的内容。放弃修改并退出？", "放弃并退出"))
				{
					_closingApproved = true;
					Close();
				}
			}
			finally
			{
				_confirmingClose = false;
			}
		}
	}

	private Task<bool> CanReplaceWorkspaceAsync()
	{
		if (_pluginBuild != null || _busy)
		{
			SetStatus("请先完成当前操作或取消插件编译。");
			return Task.FromResult(result: false);
		}
		if (!XmlDirty && !CodeDirty && !HasFormDrafts)
		{
			return Task.FromResult(result: true);
		}
		return ConfirmAsync("切换项目", "当前项目有未保存的内容。切换成功后将清空编辑器，继续吗？", "继续切换");
	}

	private void ResetWorkspace()
	{
		RememberProjectTab();
		bool flag = LoadProjectPreferences();
		_lastSearch = null;
		_inspectorReturn = null;
		_rules.Clear();
		_statusRules.Clear();
		_rulesFile = null;
		SetRule(null);
		RuleSaved.ItemsSource = null;
		SetStory(null);
		TextBox scriptInput = ScriptInput;
		string text = (StoryNewName.Text = "");
		scriptInput.Text = text;
		StoryFile.ItemsSource = null;
		ResetTabs();
		ReleaseCatalog();
		if (!ActiveFeature("projectTabs"))
		{
			_service.ClearHistory();
		}
		ClearSavedSnapshot();
		_detachedCode = (_detachedXml = null);
		_savedForms.Clear();
		ResetInvitations();
		_pluginProjectPath = (_gameRoot = null);
		_xmlFiles = Array.Empty<string>();
		_xmlScan++;
		SetXml(null, "");
		TextBox xmlFileFilter = XmlFileFilter;
		text = (XmlQuery.Text = "");
		xmlFileFilter.Text = text;
		FilterXmlFiles();
		SetCode(null, "");
		SetFindings(Array.Empty<ValidationFinding>());
		CheckSummary.Text = "请执行项目检查。";
		CheckOutput.Text = "";
		AssetList.Items.Clear();
		AssetSummary.Text = "";
		ClearPreview();
		TextBox cardSearch = CardSearch;
		TextBox keypageSearch = KeypageSearch;
		string text4 = (PassiveSearch.Text = "");
		text = (keypageSearch.Text = text4);
		cardSearch.Text = text;
		CardList.Items.Clear();
		KeypageList.Items.Clear();
		PassiveList.Items.Clear();
		RoutedEventArgs e = new RoutedEventArgs();
		NewCard_Click(null, e);
		NewPassive_Click(null, e);
		KeypageKind.SelectedIndex = 0;
		NewKeypage_Click(null, e);
		UpdateProjectUi();
		ShowPage("dashboard");
		if (_project != null)
		{
			StartDraftSnapshots();
		}
		if (flag)
		{
			RefreshFeatureVisibility();
		}
		RestoreProjectTab();
	}

	private void AfterDataChange()
	{
		RefreshTree();
		UpdateHistory();
		_ = RefreshStatsAsync();
		InvalidateChecks();
		if (_currentXmlPath != null && !XmlDirty && File.Exists(_currentXmlPath))
		{
			try
			{
				SetXml(_currentXmlPath, File.ReadAllText(_currentXmlPath));
			}
			catch (Exception ex)
			{
				SetStatus("XML 工作台需要重新读取：" + ex.Message);
			}
		}
	}

	private void InvalidateChecks()
	{
		SetFindings(Array.Empty<ValidationFinding>());
		CheckSummary.Text = "项目已修改，请重新检查。";
		CheckOutput.Text = "";
	}

	private void Duplicate_Click(object? sender, RoutedEventArgs e)
	{
		var (listBox, textBox, textBox2) = ((sender as Button)?.Tag as string) switch
		{
			"Card" => (CardList, CardId, CardName), 
			"Keypage" => (KeypageList, KeypageId, KeypageName), 
			_ => (PassiveList, PassiveId, PassiveName), 
		};
		if (listBox.SelectedItem == null)
		{
			SetStatus("请先选中一项。");
			return;
		}
		listBox.SelectedItem = null;
		textBox.IsEnabled = true;
		textBox.Text = "";
		textBox2.Text += " · 副本";
		textBox.Focus();
		SetStatus("已复制表单。请填写新 ID 后点击“新增”。");
	}

	private void RevealProject_Click(object? sender, RoutedEventArgs e)
	{
		if (_project == null)
		{
			OpenProject_Click(sender, e);
			return;
		}
		try
		{
			if (!Directory.Exists(_project.RootPath))
			{
				throw new DirectoryNotFoundException(_project.RootPath);
			}
			Process.Start(new ProcessStartInfo(_project.RootPath)
			{
				UseShellExecute = true
			});
		}
		catch (Exception ex)
		{
			SetStatus("无法打开项目文件夹：" + ex.Message);
		}
	}

	private async void EditMetadata_Click(object? sender, RoutedEventArgs e)
	{
		ModProject project = _project;
		if (project == null)
		{
			SetStatus("请先打开项目。");
			return;
		}
		if (XmlDirty || HasFormDrafts)
		{
			await ShowErrorAsync("有未保存的修改", "修改项目语言会刷新表单。请先保存 XML 或书页、被动表单。");
			return;
		}
		Window dialog = new Window
		{
			Title = "编辑项目资料",
			Width = 525.0,
			Height = 580.0,
			MinHeight = 400.0,
			WindowStartupLocation = WindowStartupLocation.CenterOwner
		};
		TextBox title = new TextBox
		{
			Text = project.Title
		};
		TextBox id = new TextBox
		{
			Text = project.Id
		};
		TextBox tag = new TextBox
		{
			Text = project.Tag
		};
		TextBox description = new TextBox
		{
			Text = project.Description,
			AcceptsReturn = true,
			Height = 98.0,
			TextWrapping = TextWrapping.Wrap
		};
		TextBox lang = new TextBox
		{
			Text = project.DefaultLanguage
		};
		Button button = new Button
		{
			Content = "取消"
		};
		Button button2 = new Button
		{
			Content = "保存资料",
			Classes = { "primary" }
		};
		TextBlock hint = new TextBlock
		{
			Text = "修改标题不会重命名文件夹。切换默认语言不会复制或翻译已有文本。",
			Classes = { "muted" },
			TextWrapping = TextWrapping.Wrap
		};
		button.Click += (object? _, RoutedEventArgs _) =>
		{
			dialog.Close();
		};
		button2.Click += (object? _, RoutedEventArgs _) =>
		{
			try
			{
				ModProject modProject = new ModProject
				{
					RootPath = project.RootPath,
					Title = Required(title.Text, "标题"),
					Id = Required(id.Text, "ID"),
					Tag = (tag.Text?.Trim() ?? ""),
					Description = (description.Text ?? ""),
					DefaultLanguage = Required(lang.Text, "语言")
				};
				_service.SaveMetadata(modProject, project);
				project.Title = modProject.Title;
				project.Id = modProject.Id;
				project.Description = modProject.Description;
				project.Tag = modProject.Tag;
				project.DefaultLanguage = modProject.DefaultLanguage;
				dialog.Close();
				UpdateProjectUi();
				AfterDataChange();
				SetStatus("项目资料已保存。");
			}
			catch (Exception ex)
			{
				hint.Text = ex.Message;
			}
		};
		StackPanel stackPanel = new StackPanel
		{
			Margin = new Thickness(22.0),
			Spacing = 8.0
		};
		(string, TextBox)[] array = new (string, TextBox)[5]
		{
			("项目标题", title),
			("Workshop ID", id),
			("标签", tag),
			("简介", description),
			("默认语言", lang)
		};
		for (int num = 0; num < array.Length; num++)
		{
			var (text, item) = array[num];
			stackPanel.Children.Add(new TextBlock
			{
				Text = text
			});
			stackPanel.Children.Add(item);
		}
		stackPanel.Children.Add(hint);
		stackPanel.Children.Add(new StackPanel
		{
			Orientation = Orientation.Horizontal,
			HorizontalAlignment = HorizontalAlignment.Right,
			Spacing = 8.0,
			Children = 
			{
				(Control)button,
				(Control)button2
			}
		});
		dialog.Content = new ScrollViewer
		{
			Content = stackPanel
		};
		await dialog.ShowDialog(this);
	}
}
