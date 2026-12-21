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
	private void LoadSettingsIntoUi()
	{
		PreferenceZoom.Value = _settings.ZoomPercent;
		SelectCombo(SettingTheme, _settings.Theme);
		SelectCombo(SettingAccent, _settings.Accent);
		TreeSize.Value = _settings.TreeWidth;
		SidebarSize.Value = _settings.SidebarWidth;
		SelectCombo(SettingDensity, _settings.Density);
		SelectCombo(SettingUiFontSize, _settings.UiFontSize);
		SelectCombo(SettingEditorFont, _settings.EditorFont);
		SelectCombo(SettingDefaultLanguage, _settings.DefaultModLanguage);
		SettingEditorFontSize.Value = _settings.EditorFontSize;
		SettingWordWrap.IsChecked = _settings.EditorWordWrap;
		SettingLineNumbers.IsChecked = _settings.ShowEditorLineNumbers;
		SettingConfirmDeletes.IsChecked = _settings.ConfirmDeletes;
		SettingBackups.IsChecked = _settings.CreateBackups;
		HistoryBudget.Value = _settings.AutoHistoryMiB;
		SettingReopenLastProject.IsChecked = _settings.ReopenLastProject;
		SettingRecentLimit.Value = _settings.RecentProjectLimit;
		SettingLivePreview.IsChecked = _settings.LiveCardPreview;
		SettingRarityColors.IsChecked = _settings.RarityColors;
		SettingFrameLength.Value = _settings.DefaultFrameLength;
		RefreshRecentProjects();
	}

	private void ApplyEditorPreferences()
	{
		TextEditor xmlSourceEditor = XmlSourceEditor;
		bool wordWrap = (CodePreviewEditor.WordWrap = _settings.EditorWordWrap);
		xmlSourceEditor.WordWrap = wordWrap;
		CodePreviewEditor.ShowLineNumbers = _settings.ShowEditorLineNumbers;
		XmlSourceEditor.ShowLineNumbers = _settings.ShowEditorLineNumbers;
		CodePreviewEditor.FontSize = _settings.EditorFontSize;
		XmlSourceEditor.FontSize = _settings.EditorFontSize;
		FontFamily fontFamily = new FontFamily(_settings.EditorFont);
		CodePreviewEditor.FontFamily = fontFamily;
		XmlSourceEditor.FontFamily = fontFamily;
		_service.CreateBackups = _settings.CreateBackups;
	}

	private void SaveSettings_Click(object? sender, RoutedEventArgs e)
	{
		UserSettings settings = _settings;
		_settings = UserSettingsService.Snapshot(_settings);
		_settings.ZoomPercent = (int)(PreferenceZoom.Value ?? 100m);
		_settings.Theme = Selected(SettingTheme);
		_settings.Accent = Selected(SettingAccent);
		_settings.TreeWidth = (int)(TreeSize.Value ?? 270m);
		_settings.SidebarWidth = (int)(SidebarSize.Value ?? 218m);
		_settings.Density = Selected(SettingDensity);
		_settings.UiFontSize = Selected(SettingUiFontSize);
		_settings.EditorFont = Selected(SettingEditorFont);
		_settings.DefaultModLanguage = Selected(SettingDefaultLanguage);
		_settings.EditorFontSize = (int)(SettingEditorFontSize.Value ?? 13m);
		_settings.EditorWordWrap = SettingWordWrap.IsChecked == true;
		_settings.ShowEditorLineNumbers = SettingLineNumbers.IsChecked ?? true;
		_settings.ConfirmDeletes = SettingConfirmDeletes.IsChecked ?? true;
		_settings.CreateBackups = SettingBackups.IsChecked ?? true;
		_settings.AutoHistoryMiB = (int)(HistoryBudget.Value ?? 128m);
		_settings.ReopenLastProject = SettingReopenLastProject.IsChecked ?? true;
		_settings.RecentProjectLimit = (int)(SettingRecentLimit.Value ?? 10m);
		_settings.LiveCardPreview = SettingLivePreview.IsChecked ?? true;
		_settings.RarityColors = SettingRarityColors.IsChecked ?? true;
		_settings.DefaultFrameLength = (int)(SettingFrameLength.Value ?? 36m);
		try
		{
			_settingsService.Save(_settings);
		}
		catch (Exception ex)
		{
			_settings = settings;
			ShowErrorAsync("设置保存失败", ex.Message);
			return;
		}
		UsePreferences(_settings, clearTemporary: false);
		SetStatus("偏好设置已应用并保存。");
	}

	private async void ResetSettings_Click(object? sender, RoutedEventArgs e)
	{
		if (!(await ConfirmAsync("恢复默认设置", "当前范围的功能开关、工具栏、界面和快捷键将恢复为新手方案。保留工程、模板、收藏和最近项目。", "恢复默认")))
		{
			return;
		}
		try
		{
			UserSettings userSettings = new UserSettings
			{
				LastProjectPath = _settings.LastProjectPath,
				RecentProjects = _settings.RecentProjects.ToList(),
				ProjectScope = _settings.ProjectScope,
				GameDirectory = _settings.GameDirectory,
				JumpFavorites = _settings.JumpFavorites.ToList(),
				DisabledFeatures = FeatureCatalog.Profiles["新手"].ToList()
			};
			CheckFeatureChanges(userSettings.DisabledFeatures);
			_settingsService.Save(userSettings);
			UsePreferences(userSettings);
			SetStatus("已恢复新手默认设置。");
		}
		catch (Exception ex)
		{
			await ShowErrorAsync("无法重置设置", ex.Message);
		}
	}

	private void RefreshRecentProjects()
	{
		DashboardRecent.Items.Clear();
		RecentProjectsList.Items.Clear();
		foreach (string recentProject in _settings.RecentProjects)
		{
			if (Directory.Exists(recentProject))
			{
				RecentProjectsList.Items.Add(recentProject);
				DashboardRecent.Items.Add(recentProject);
			}
		}
		EmptyRecent.IsVisible = DashboardRecent.ItemCount == 0;
		OpenRecent.IsEnabled = DashboardRecent.SelectedItem is string;
	}

	private async void OpenRecentProject_Click(object? sender, RoutedEventArgs e)
	{
		object selectedItem = ((_currentPage == "dashboard") ? DashboardRecent : RecentProjectsList).SelectedItem;
		string path = selectedItem as string;
		bool flag = path == null;
		if (!flag)
		{
			flag = !(await CanReplaceWorkspaceAsync());
		}
		if (!flag)
		{
			try
			{
				await OpenForEditingAsync(path);
			}
			catch (Exception ex)
			{
				await ShowErrorAsync("打开最近项目失败", ex.Message);
			}
		}
	}
}
