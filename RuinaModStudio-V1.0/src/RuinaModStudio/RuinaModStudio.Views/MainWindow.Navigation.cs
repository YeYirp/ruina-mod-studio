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
	private void Navigate_Click(object? sender, RoutedEventArgs e)
	{
		if (sender is Button { Tag: string tag })
		{
			ShowPage(tag);
		}
	}

	private void ShowPage(string page)
	{
		ShowPage(page, null);
	}

	private void ShowPage(string page, InvitationTable? table)
	{
		if (!EnabledFeature(page))
		{
			SetStatus("该功能已关闭，请在偏好设置的功能管理中心重新启用。");
			return;
		}
		bool flag;
		switch (page)
		{
		case "keypages":
		case "passives":
		case "cards":
		case "receptions":
		case "code":
		case "xml":
		case "assets":
			flag = true;
			break;
		default:
			flag = false;
			break;
		}
		if (flag)
		{
			_lastEditorPage = page;
		}
		RecordPage(page);
		if (_currentPage != page)
		{
			WorkspaceScroll.Offset = default;
		}
		_currentPage = page;
		DrawTabs();
		foreach (Button item in Navigation.Children.OfType<Button>())
		{
			item.Classes.Set("active", page.Equals(item.Tag));
		}
		WorkspaceFrame.MinWidth = ((!(page == "dashboard")) ? 899 : 0);
		DashboardPage.IsVisible = page == "dashboard";
		EditorPage.IsVisible = page != "dashboard";
		CardEditor.IsVisible = page == "cards";
		KeypageEditor.IsVisible = page == "keypages";
		ReceptionEditor.IsVisible = page == "receptions";
		PassiveEditor.IsVisible = page == "passives";
		CodeEditor.IsVisible = page == "code";
		XmlEditor.IsVisible = page == "xml";
		AssetsEditor.IsVisible = page == "assets";
		RulePage.IsVisible = page == "rules";
		if (page == "rules" && !_ruleDirty)
		{
			ReadRuleList();
		}
		StoryPage.IsVisible = page == "story";
		if (page == "story")
		{
			StoryFilesRefresh();
		}
		CatalogPage.IsVisible = page == "catalog";
		CheckEditor.IsVisible = page == "check";
		PublishEditor.IsVisible = page == "publish";
		LibraryEditor.IsVisible = page == "library";
		SettingsEditor.IsVisible = page == "settings";
		TextBlock editorHeading = EditorHeading;
		editorHeading.Text = page switch
		{
			"cards" => "战斗书页编辑器", 
			"keypages" => "核心书页 / 角色编辑器", 
			"receptions" => "接待编辑器", 
			"passives" => "被动能力编辑器", 
			"code" => "C# 效果工坊", 
			"xml" => "XML 工作台", 
			"assets" => "资源管理", 
			"rules" => "可视化效果", 
			"story" => "剧情编排", 
			"catalog" => "数据浏览器", 
			"check" => "项目检查", 
			"publish" => "打包与发布", 
			"library" => "我的模板库", 
			"settings" => "偏好设置", 
			_ => "工作区", 
		};
		editorHeading = PageTitle;
		editorHeading.Text = page switch
		{
			"dashboard" => "项目总览", 
			"cards" => "战斗书页", 
			"keypages" => "核心书页 / 角色", 
			"receptions" => "接待编辑", 
			"passives" => "被动能力", 
			"code" => "C# 效果工坊", 
			"xml" => "XML 工作台", 
			"assets" => "资源管理", 
			"rules" => "可视化效果", 
			"story" => "剧情编排", 
			"catalog" => "数据浏览器", 
			"check" => "项目检查", 
			"publish" => "打包与发布", 
			"library" => "我的模板库", 
			"settings" => "偏好设置", 
			_ => "工作区", 
		};
		editorHeading = PageSubtitle;
		editorHeading.Text = page switch
		{
			"dashboard" => "设计、构建并管理你的图书馆 Mod", 
			"settings" => "主题、界面、编辑器和行为偏好", 
			"library" => "跨项目保存和复用自己的书页、被动与代码模板", 
			"receptions" => "编辑接待与关联数据，按 Ctrl + S 保存", 
			"cards" => "编辑书页和骰子，按 Ctrl + S 保存", 
			"keypages" => "调整属性、抗性和被动，按 Ctrl + S 保存", 
			"passives" => "编辑名称、脚本和描述，按 Ctrl + S 保存", 
			"xml" => "Ctrl + F 查找当前文件，Ctrl + Shift + F 搜索整个项目", 
			"code" => "生成模板或打开项目源码，按 Ctrl + S 保存", 
			"rules" => "保存规则，填入表单并编译后再打包", 
			"story" => "按对白 ID 编排演出，Ctrl + S 一起保存", 
			"catalog" => "只读查询本机数据，不启动游戏", 
			"check" => "双击检查结果可定位到对应文件", 
			"publish" => "备份工程或创建发布包", 
			_ => "浏览图片并关联到战斗书页", 
		};
		if ((page == "code" || page == "xml") ? true : false)
		{
			InstallEditorGrammars();
		}
		if (page == "xml")
		{
			_ = RefreshXmlAsync();
		}
		if (page == "receptions" && !InvitationDirty)
		{
			InvitationTable invitationTable = table ?? _invitationTable;
			string id = ((invitationTable == _invitationTable && _invitationOriginal != null) ? invitationTable.Id(_invitationOriginal.Data) : null);
			ReloadInvitation(invitationTable, id);
		}
		if (page == "assets")
		{
			RefreshAssets();
		}
		if (page == "library")
		{
			string text = _lastEditorPage switch
			{
				"cards" => "Card", 
				"keypages" => "Keypage", 
				"passives" => "Passive", 
				"code" => "Code", 
				_ => null, 
			};
			if (text != null && EnabledFeature(text))
			{
				SelectCombo(LibraryCategory, text);
			}
			RefreshTemplates();
		}
		if (page == "settings")
		{
			LoadSettingsIntoUi();
		}
		RefreshInspector();
		editorHeading = EditorHint;
		flag = ((page == "settings" || page == "library") ? true : false);
		TextBlock textBlock = editorHeading;
		string? text2;
		if (flag)
		{
			text2 = "个人设置与模板保存在程序所在文件夹。";
		}
		else
		{
			text2 = ((_project == null) ? "请先新建项目或打开已有 Mod。" : ("当前项目：" + _project.Title));
		}
		textBlock.Text = text2;
	}

	private void QuickAssets_Click(object? sender, RoutedEventArgs e)
	{
		ShowPage("assets");
	}

	private void QuickCards_Click(object? sender, RoutedEventArgs e)
	{
		ShowPage("cards");
	}

	private void QuickKeypages_Click(object? sender, RoutedEventArgs e)
	{
		ShowPage("keypages");
	}

	private void QuickPassives_Click(object? sender, RoutedEventArgs e)
	{
		ShowPage("passives");
	}

	private void QuickCode_Click(object? sender, RoutedEventArgs e)
	{
		ShowPage("code");
	}

	private void UpdateProjectUi()
	{
		ModProject project = _project;
		Button recentImport = RecentImport;
		bool isVisible = (WorkspaceActions.IsVisible = project != null);
		recentImport.IsVisible = isVisible;
		StartActions.IsVisible = project == null;
		Button searchProject = SearchProject;
		isVisible = (TranslationTable.IsEnabled = project != null);
		searchProject.IsEnabled = isVisible;
		UpdateHistory();
		SidebarProjectName.Text = project?.Title ?? "尚未打开项目";
		SidebarProjectPath.Text = project?.RootPath ?? "新建或打开一个 Mod 目录";
		ProjectTitle.Text = project?.Title ?? "创建你的第一个 Mod";
		ProjectDescription.Text = project?.Description ?? "新建项目或导入现有 Mod，开始编辑内容。";
		ProjectPath.Text = project?.RootPath ?? "";
		ProjectIdentity.Text = ((project == null) ? "LIBRARY OF RUINA    /    MOD STUDIO" : string.Join("   /   ", new string[3]
		{
			project.Id,
			project.Tag,
			project.DefaultLanguage.ToUpperInvariant()
		}.Where((string x) => !string.IsNullOrWhiteSpace(x))));
		ToolTip.SetTip(ProjectTitle, project?.Title);
		ToolTip.SetTip(ProjectDescription, string.IsNullOrEmpty(project?.Description) ? null : project.Description);
		ToolTip.SetTip(SidebarProjectPath, project?.RootPath);
		isVisible = project != null;
		if (isVisible)
		{
			string currentPage = _currentPage;
			bool flag3 = ((currentPage == "settings" || currentPage == "library") ? true : false);
			isVisible = !flag3;
		}
		if (isVisible)
		{
			EditorHint.Text = "当前项目：" + project.Title;
		}
		if (string.IsNullOrWhiteSpace(ProjectDescription.Text))
		{
			ProjectDescription.Text = "尚未填写项目简介。";
		}
		CardCount.Text = project?.CardCount.ToString() ?? "0";
		KeypageCount.Text = project?.KeypageCount.ToString() ?? "0";
		PassiveCount.Text = project?.PassiveCount.ToString() ?? "0";
		ResourceCount.Text = project?.ResourceCount.ToString() ?? "0";
		if (project != null)
		{
			_ = RefreshStatsAsync();
			RefreshEditorLists();
			try
			{
				_settingsService.RememberProject(_settings, project.RootPath);
			}
			catch (Exception ex)
			{
				SetStatus("无法记录最近项目：" + ex.Message);
			}
		}
		RefreshRecentProjects();
		RefreshTree();
	}

	private async Task RefreshStatsAsync()
	{
		ModProject project = _project;
		if (project == null)
		{
			return;
		}
		try
		{
			int request = ++_statsRequest;
			ModProject snapshot = new ModProject
			{
				RootPath = project.RootPath,
				DefaultLanguage = project.DefaultLanguage
			};
			await Task.Run(() =>
			{
				_service.RefreshStats(snapshot);
			});
			if (project == _project && request == _statsRequest)
			{
				project.CardCount = snapshot.CardCount;
				project.KeypageCount = snapshot.KeypageCount;
				project.PassiveCount = snapshot.PassiveCount;
				project.ResourceCount = snapshot.ResourceCount;
				project.XmlCount = snapshot.XmlCount;
				CardCount.Text = project.CardCount.ToString();
				KeypageCount.Text = project.KeypageCount.ToString();
				PassiveCount.Text = project.PassiveCount.ToString();
				ResourceCount.Text = project.ResourceCount.ToString();
			}
		}
		catch (Exception ex)
		{
			SetStatus("读取项目统计失败：" + ex.Message);
		}
	}
}
