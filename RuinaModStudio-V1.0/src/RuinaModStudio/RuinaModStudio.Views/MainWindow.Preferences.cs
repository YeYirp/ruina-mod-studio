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
	private void RevealSidebar_Click(object? sender, RoutedEventArgs e)
	{
		ToggleSidebar();
	}

	private void LimitToolbar(double width)
	{
		if (ToolbarScroll != null && double.IsFinite(width))
		{
			ToolbarScroll.MaxWidth = Math.Max(185.0, width * 100.0 / (double)_settings.ZoomPercent - (double)(_sidebarCollapsed ? 80 : _settings.SidebarWidth) - 175.0);
		}
	}

	private void PreferenceSection_Click(object? sender, RoutedEventArgs e)
	{
		foreach (Button item in PreferenceSections.Children.OfType<Button>())
		{
			item.Classes.Set("primary", item == sender);
		}
		PreferenceOverview.IsVisible = sender == PreferenceHome;
		PreferenceAppearance.IsVisible = sender == PreferenceLook;
		PreferenceEditor.IsVisible = sender == PreferenceEditing;
		PreferenceBehavior.IsVisible = sender == PreferenceFiles;
		PreferenceData.IsVisible = sender == PreferenceMaintenance;
	}

	private void ApplyScopeTheme()
	{
		if (_settings.ProjectScope == null)
		{
			RequestedThemeVariant = null;
			string[] array = new string[5] { "AccentBrush", "AccentForegroundBrush", "UiBaseFontSize", "ControlMinHeight", "ControlPadding" };
			foreach (string key in array)
			{
				Resources.Remove(key);
			}
			if (Application.Current is App app)
			{
				app.ApplyUserSettings(_settings);
			}
		}
		else
		{
			RequestedThemeVariant = App.Theme(_settings);
			App.SetThemeResources(Resources, _settings);
		}
	}

	private bool LoadProjectPreferences()
	{
		if (Program.SafeMode)
		{
			return false;
		}
		UserSettings userSettings = App.CurrentSettings;
		try
		{
			if (_project != null)
			{
				userSettings = _settingsService.ForProject(_project.RootPath, userSettings);
			}
		}
		catch (Exception ex)
		{
			SetStatus("工程偏好读取失败，继续使用全局配置。" + ex.Message);
		}
		if (userSettings == _settings)
		{
			return false;
		}
		_settings = userSettings;
		_temporaryFeatures.Clear();
		ApplyScopeTheme();
		LoadSettingsIntoUi();
		ApplyEditorPreferences();
		return true;
	}

	private void UsePreferences(UserSettings next, bool clearTemporary = true)
	{
		_settings = next;
		if (clearTemporary)
		{
			_temporaryFeatures.Clear();
		}
		ApplyScopeTheme();
		LoadSettingsIntoUi();
		ApplyEditorPreferences();
		RefreshFeatureVisibility();
	}

	private void SkipWelcome_Click(object? sender, RoutedEventArgs e)
	{
		_settings.OfferProfiles = false;
		try
		{
			_settingsService.Save(_settings);
			WelcomeProfiles.IsVisible = false;
		}
		catch (Exception ex)
		{
			_settings.OfferProfiles = true;
			SetStatus("未能保存选择。" + ex.Message);
		}
	}

	private void SwitchScope_Click(object? sender, RoutedEventArgs e)
	{
		if (_project == null)
		{
			return;
		}
		try
		{
			bool flag = _settings.ProjectScope != null;
			UserSettings userSettings = (flag ? _settingsService.Load() : _settingsService.ProjectDefaults(_project.RootPath, _settings));
			List<string> disabledFeatures = userSettings.DisabledFeatures;
			List<string> hiddenFeatures = userSettings.HiddenFeatures;
			int num = disabledFeatures.Count + hiddenFeatures.Count;
			List<string> list = new List<string>(num);
			CollectionsMarshal.SetCount(list, num);
			Span<string> span = CollectionsMarshal.AsSpan(list);
			int num2 = 0;
			Span<string> span2 = CollectionsMarshal.AsSpan(disabledFeatures);
			span2.CopyTo(span.Slice(num2, span2.Length));
			num2 += span2.Length;
			Span<string> span3 = CollectionsMarshal.AsSpan(hiddenFeatures);
			span3.CopyTo(span.Slice(num2, span3.Length));
			num2 += span3.Length;
			CheckFeatureChanges(list);
			if (flag)
			{
				_settingsService.SuspendProject(_settings);
			}
			else
			{
				_settingsService.Save(userSettings);
			}
			UsePreferences(userSettings);
			SetStatus(flag ? "已跟随全局设置。原工程偏好保留，随时可恢复。" : "当前工程使用独立偏好。");
		}
		catch (Exception ex)
		{
			SetStatus("无法切换设置范围。" + ex.Message);
		}
	}

	private async void BackupPreferences_Click(object? sender, RoutedEventArgs e)
	{
		try
		{
			if (sender == BackupPreferences)
			{
				IStorageProvider storageProvider = StorageProvider;
				string text = (await storageProvider.SaveFilePickerAsync(new FilePickerSaveOptions
				{
					Title = "备份偏好及个人模板",
					SuggestedFileName = "Ruina-Preferences.zip",
					DefaultExtension = "zip",
					SuggestedStartLocation = await WorkspaceStartAsync()
				}))?.TryGetLocalPath();
				if (text != null)
				{
					_settingsService.ExportBundle(text, _settings, _templateService);
					SetStatus("已备份当前偏好与个人模板。请妥善保管模板中可能包含的手写代码。");
				}
				return;
			}
			string source = await PickFileAsync("恢复偏好及个人模板", new FilePickerFileType("偏好备份")
			{
				Patterns = new _003C_003Ez__ReadOnlySingleElementList<string>("*.zip")
			});
			bool flag = source == null;
			if (!flag)
			{
				flag = !(await ConfirmAsync("恢复偏好和模板", "将替换当前范围的已保存偏好。模板导入共享的个人库，同名模板创建副本，代码不会运行。", "恢复"));
			}
			if (flag)
			{
				return;
			}
			(UserSettings, int) tuple = _settingsService.RestoreBundle(source, _settings, _templateService, (UserSettings next) =>
			{
				List<string> disabledFeatures = next.DisabledFeatures;
				List<string> hiddenFeatures = next.HiddenFeatures;
				int num = disabledFeatures.Count + hiddenFeatures.Count;
				List<string> list = new List<string>(num);
				CollectionsMarshal.SetCount(list, num);
				Span<string> span = CollectionsMarshal.AsSpan(list);
				int num2 = 0;
				Span<string> span2 = CollectionsMarshal.AsSpan(disabledFeatures);
				span2.CopyTo(span.Slice(num2, span2.Length));
				num2 += span2.Length;
				Span<string> span3 = CollectionsMarshal.AsSpan(hiddenFeatures);
				span3.CopyTo(span.Slice(num2, span3.Length));
				num2 += span3.Length;
				CheckFeatureChanges(list);
			});
			UsePreferences(tuple.Item1);
			SetStatus($"已恢复偏好，并导入 {tuple.Item2} 个模板。");
		}
		catch (Exception ex)
		{
			await ShowErrorAsync("偏好备份操作失败", ex.Message);
		}
	}

	private void RefreshPersonalization()
	{
		WelcomeProfiles.IsVisible = _settings.OfferProfiles;
		WindowZoom.LayoutTransform = ((_settings.ZoomPercent == 100) ? null : new ScaleTransform((double)_settings.ZoomPercent / 100.0, (double)_settings.ZoomPercent / 100.0));
		bool flag = _settings.ProjectScope != null;
		PreferenceScope.Text = (flag ? "工程偏好" : "全局偏好");
		PreferenceInfo.Text = (flag ? "仅影响当前工程。偏好保存在 RuinaData，跟随全局时仍保留。" : "适用于未启用独立偏好的工程。修改偏好后请先保存，再切换范围。");
		SwitchScope.Content = (flag ? "跟随全局设置" : "使用当前工程的独立偏好");
		SwitchScope.IsEnabled = _project != null;
		CheckBox settingReopenLastProject = SettingReopenLastProject;
		bool isEnabled = (SettingRecentLimit.IsEnabled = !flag);
		settingReopenLastProject.IsEnabled = isEnabled;
		Button backupPreferences = BackupPreferences;
		isEnabled = (RestorePreferences.IsVisible = EnabledFeature("prefTransfer"));
		backupPreferences.IsVisible = isEnabled;
		SourcePreferences.IsVisible = EnabledFeature("xml") || EnabledFeature("code");
		CustomizeToolbar.IsVisible = EnabledFeature("customToolbar");
		bool flag4 = ActiveFeature("customToolbar");
		Button[] toolbarButtons = ToolbarButtons;
		List<string> order = (flag4 ? _settings.ToolbarOrder : new List<string>());
		Button[] source = toolbarButtons.OrderBy((Button b) =>
		{
			int num4 = order.IndexOf(b.Name);
			return (num4 == -1) ? int.MaxValue : num4;
		}).ToArray();
		Control[] array = MainToolbar.Children.Where((Control b) => !(b is Button)).ToArray();
		List<Control> list = source.Cast<Control>().ToList();
		if (array.Length == 2)
		{
			list.Insert(5, array[0]);
			list.Insert(8, array[1]);
		}
		Control[] array2 = array;
		for (int num = 0; num < array2.Length; num++)
		{
			array2[num].IsVisible = order.Count == 0;
		}
		for (int num2 = 0; num2 < list.Count; num2++)
		{
			int num3 = MainToolbar.Children.IndexOf(list[num2]);
			if (num3 != num2 && num3 >= 0)
			{
				MainToolbar.Children.Move(num3, num2);
			}
		}
		Button[] array3 = toolbarButtons;
		foreach (Button button in array3)
		{
			if (button == UndoProject || button == RedoProject || button == ToolbarOpen || button == ToolbarNew)
			{
				button.IsVisible = true;
			}
			if (flag4 && _settings.HiddenButtons.Contains(button.Name))
			{
				button.IsVisible = false;
			}
		}
		PinnedPages.Children.Clear();
		if (EnabledFeature("customToolbar"))
		{
			foreach (string page in _settings.PinnedPages.Where(EnabledFeature))
			{
				Button button2 = Navigation.Children.OfType<Button>().FirstOrDefault((Button b) => page.Equals(b.Tag));
				if (button2 != null)
				{
					StudioPanel.Command(PinnedPages, NavigationLabel(button2), () =>
					{
						ShowPage(page);
					});
				}
			}
		}
		PinnedPages.IsVisible = PinnedPages.Children.Count > 0;
	}

	private async void CustomizeToolbar_Click(object? sender, RoutedEventArgs e)
	{
		StudioPanel panel = new StudioPanel("工具栏与快捷入口", "上移或下移调整顺序。隐藏工具栏按钮后，仍可使用已启用的快捷键和工作区。", 620.0, 690.0);
		UserSettings next = UserSettingsService.Snapshot(_settings);
		Dictionary<string, string> labels = ToolbarButtons.ToDictionary((Button b) => b.Name, (Button b) => b.Content.ToString());
		Dictionary<string, string> labels2 = (from b in Navigation.Children.OfType<Button>()
			where b.Tag is string text && !(text == "dashboard")
			select b).ToDictionary((Button b) => (string)b.Tag, NavigationLabel);
		List<Action> saveOrder = new List<Action>();
		Rows("顶部工具栏", labels, next.ToolbarOrder, next.HiddenButtons, inverted: true);
		Rows("总览快捷入口 · 仅展示已启用的工作区", labels2, next.PinnedPages, next.PinnedPages, inverted: false);
		StudioPanel.Command(panel.Actions, "恢复默认", () =>
		{
			panel.Close(2);
		});
		StudioPanel.Command(panel.Actions, "取消", () =>
		{
			panel.Close(0);
		});
		StudioPanel.Command(panel.Actions, "应用并保存", () =>
		{
			panel.Close(1);
		}, primary: true);
		int num = await panel.ShowDialog<int>(this);
		switch (num)
		{
		case 0:
			return;
		case 1:
			foreach (Action item in saveOrder)
			{
				item();
			}
			break;
		}
		if (num == 2)
		{
			next.ToolbarOrder = new List<string>();
			next.HiddenButtons = new List<string>();
			next.PinnedPages = new List<string>();
		}
		try
		{
			_settingsService.Save(next);
			UsePreferences(next, clearTemporary: false);
		}
		catch (Exception ex)
		{
			await ShowErrorAsync("工具栏保存失败", ex.Message);
		}
		void Rows(string title, Dictionary<string, string> dictionary, List<string> order, List<string> selection, bool inverted)
		{
			panel.Body.Children.Add(new TextBlock
			{
				Text = title,
				FontWeight = FontWeight.DemiBold,
				FontSize = 16.0
			});
			List<string> list = order.Concat(dictionary.Keys).Distinct().Where(dictionary.ContainsKey)
				.ToList();
			StackPanel group = new StackPanel
			{
				Spacing = 4.0
			};
			panel.Body.Children.Add(group);
			foreach (string id in list)
			{
				Grid line = new Grid
				{
					ColumnDefinitions = new ColumnDefinitions("*,Auto,Auto"),
					ColumnSpacing = 8.0
				};
				CheckBox check = new CheckBox
				{
					Content = dictionary[id],
					IsChecked = (selection.Contains(id) != inverted)
				};
				check.IsCheckedChanged += (object? _, RoutedEventArgs _) =>
				{
					selection.Remove(id);
					if (check.IsChecked == !inverted)
					{
						selection.Add(id);
					}
				};
				line.Tag = id;
				line.Children.Add(check);
				Grid.SetColumn(StudioPanel.Command(line, "上移", () =>
				{
					Move(-1);
				}), 1);
				Grid.SetColumn(StudioPanel.Command(line, "下移", () =>
				{
					Move(1);
				}), 2);
				group.Children.Add(line);
				void Move(int offset)
				{
					int num2 = group.Children.IndexOf(line);
					int num3 = Math.Clamp(num2 + offset, 0, group.Children.Count - 1);
					if (num3 != num2)
					{
						group.Children.Move(num2, num3);
					}
				}
			}
			saveOrder.Add(() =>
			{
				List<string> list2 = group.Children.Select((Control c) => (string)c.Tag).ToList();
				if (inverted)
				{
					next.ToolbarOrder = (list2.SequenceEqual(dictionary.Keys) ? new List<string>() : list2);
				}
				else
				{
					next.PinnedPages = list2.Where(selection.Contains).ToList();
				}
			});
		}
	}
}
