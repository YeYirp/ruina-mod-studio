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
	internal static Dictionary<string, KeyGesture> ParseBindings(IReadOnlyDictionary<string, string> input)
	{
		Dictionary<string, KeyGesture> dictionary = new Dictionary<string, KeyGesture>();
		HashSet<(Key, KeyModifiers)> hashSet = new HashSet<(Key, KeyModifiers)>();
		(string, string, string)[] actionsMap = ActionsMap;
		for (int i = 0; i < actionsMap.Length; i++)
		{
			(string, string, string) tuple = actionsMap[i];
			KeyGesture keyGesture;
			try
			{
				keyGesture = KeyGesture.Parse(input.GetValueOrDefault(tuple.Item1) ?? tuple.Item3);
			}
			catch (Exception)
			{
				throw new InvalidDataException("无法识别「" + tuple.Item2 + "」的组合键。");
			}
			Key key = keyGesture.Key;
			bool flag = key >= Key.F1 && key <= Key.F12 && keyGesture.KeyModifiers == KeyModifiers.None;
			key = keyGesture.Key;
			bool flag2 = key >= Key.A && key <= Key.Z;
			if (flag2)
			{
				KeyModifiers keyModifiers = keyGesture.KeyModifiers;
				bool flag3 = (((uint)(keyModifiers - 2) <= 1u || keyModifiers == (KeyModifiers.Control | KeyModifiers.Shift)) ? true : false);
				flag2 = flag3;
			}
			bool flag4 = flag2;
			flag2 = !(flag | flag4);
			if (!flag2)
			{
				bool flag3 = keyGesture.KeyModifiers == KeyModifiers.Control;
				if (flag3)
				{
					bool flag5;
					switch (keyGesture.Key)
					{
					case Key.A:
					case Key.C:
					case Key.F:
					case Key.V:
					case Key.X:
					case Key.Y:
					case Key.Z:
						flag5 = true;
						break;
					default:
						flag5 = false;
						break;
					}
					flag3 = flag5;
				}
				flag2 = flag3;
			}
			if (flag2)
			{
				throw new InvalidDataException("「" + tuple.Item2 + "」不能覆盖常用文本编辑键。请选择 F1～F12 或 Ctrl 加字母，可再加 Shift 或 Alt。");
			}
			if (!hashSet.Add((keyGesture.Key, keyGesture.KeyModifiers)))
			{
				throw new InvalidDataException("组合键重复，请检查「" + tuple.Item2 + "」。");
			}
			dictionary.Add(tuple.Item1, keyGesture);
		}
		return dictionary;
	}

	private bool MatchesShortcut(string id, KeyEventArgs e)
	{
		if (_bindings.TryGetValue(id, out KeyGesture value))
		{
			return value.Matches(e);
		}
		return false;
	}

	private void RefreshBindings()
	{
		try
		{
			_bindings = ParseBindings(EnabledFeature("shortcuts") ? _settings.KeyBindings : new Dictionary<string, string>());
		}
		catch (InvalidDataException)
		{
			_bindings = ParseBindings(new Dictionary<string, string>());
		}
		(Button, string)[] array = new (Button, string)[6]
		{
			(QuickJump, "jump"),
			(SearchProject, "search"),
			(Guide, "help"),
			(ToggleTree, "tree"),
			(UndoProject, "undo"),
			(RedoProject, "redo")
		};
		for (int i = 0; i < array.Length; i++)
		{
			var (element, id) = array[i];
			ToolTip.SetTip(element, ActionsMap.First(((string Id, string Title, string Default) x) => x.Id == id).Title + "   " + _bindings[id]);
		}
	}

	internal void ApplyLayout(StudioLayout layout)
	{
		if (EnabledFeature("workspaces"))
		{
			if (!Navigation.Children.OfType<Button>().Any((Button x) => object.Equals(x.Tag, layout.Page)) || !EnabledFeature(layout.Page))
			{
				throw new InvalidDataException("布局的目标工作区未启用，请先在功能管理中心确认。");
			}
			_settings.SidebarWidth = Math.Clamp(layout.Sidebar, 180, 300);
			_settings.SidebarCollapsed = layout.Collapse;
			UserSettings settings = _settings;
			bool flag;
			switch (layout.Dock)
			{
			case "left":
			case "right":
			case "float":
				flag = true;
				break;
			default:
				flag = false;
				break;
			}
			settings.TreeDock = (flag ? layout.Dock : "hidden");
			_settings.TreeWidth = Math.Clamp(layout.Width, 240, 460);
			_settings.InspectorOpen = layout.Inspector;
			_settings.InspectorWidth = Math.Clamp(layout.InspectorWidth, 240, 440);
			_settings.InspectorFloating = layout.InspectorFloating;
			_settings.OutputOpen = layout.Output;
			_settings.FloatingOutput = layout.Floating;
			_settings.OutputHeight = Math.Clamp(layout.Height, 80, 320);
			SidebarSize.Value = _settings.SidebarWidth;
			TreeSize.Value = _settings.TreeWidth;
			ApplySidebar(layout.Collapse);
			RefreshDock();
			ShowPage(layout.Page);
			RememberDock();
		}
	}

	private async void Layouts_Click(object? sender, RoutedEventArgs e)
	{
		StudioPanel panel = new StudioPanel("布局与快捷键", "布局只调整已有面板。已关闭的工具保持关闭，未保存草稿留在原页面。", 710.0, 700.0);
		ComboBox layouts = new ComboBox();
		NumericUpDown height = new NumericUpDown
		{
			Minimum = 80m,
			Maximum = 320m,
			Increment = 10m,
			Value = _settings.OutputHeight
		};
		if (EnabledFeature("workspaces"))
		{
			List(null);
			panel.Body.Children.Add(StudioPanel.Note("切换工作区"));
			panel.Body.Children.Add(layouts);
			WrapPanel wrapPanel = new WrapPanel();
			panel.Body.Children.Add(wrapPanel);
			StudioPanel.Command(wrapPanel, "使用布局", () =>
			{
				try
				{
					if (layouts.SelectedItem is string key)
					{
						ApplyLayout(BuiltInLayouts.TryGetValue(key, out StudioLayout value) ? value : _settings.SavedLayouts[key]);
						panel.Close();
					}
				}
				catch (Exception ex)
				{
					panel.Status.Text = ex.Message;
				}
			}, primary: true);
			StudioPanel.Command(wrapPanel, "恢复标准布局", () =>
			{
				ApplyLayout(BuiltInLayouts["标准"]);
				panel.Close();
			});
			StudioPanel.Command(wrapPanel, "删除自定义布局", () =>
			{
				if (layouts.SelectedItem is string key && _settings.SavedLayouts.Remove(key))
				{
					List(null);
					RememberDock();
				}
			});
			panel.Body.Children.Add(StudioPanel.Note("底部输出高度"));
			panel.Body.Children.Add(height);
			TextBox nameField = panel.Field("保存当前工作区", "", "输入新名称，最多 32 个字");
			StudioPanel.Command(panel.Body, "另存当前布局", () =>
			{
				string text = nameField.Text?.Trim() ?? "";
				int length = text.Length;
				bool flag = ((length > 32 || length == 0) ? true : false);
				if (flag || BuiltInLayouts.ContainsKey(text) || _settings.SavedLayouts.ContainsKey(text) || _settings.SavedLayouts.Count >= 24)
				{
					panel.Status.Text = "请输入未使用的名称，最多 24 套自定义布局。";
				}
				else
				{
					_settings.SavedLayouts[text] = new StudioLayout(_currentPage, _sidebarCollapsed, _settings.SidebarWidth, _settings.TreeDock, _settings.TreeWidth, _settings.OutputOpen, _settings.FloatingOutput, (int)(height.Value ?? 122m), _settings.InspectorOpen, _settings.InspectorWidth, _settings.InspectorFloating);
					RememberDock();
					List(text);
					panel.Status.Text = "已保存布局 · " + text;
				}
			});
		}
		Dictionary<string, TextBox> keys = new Dictionary<string, TextBox>();
		if (EnabledFeature("shortcuts"))
		{
			panel.Body.Children.Add(StudioPanel.Note("输入 F1～F12 或 Ctrl 加字母，可再加 Shift 或 Alt。常用文本编辑键保留。"));
			(string, string, string)[] actionsMap = ActionsMap;
			for (int num = 0; num < actionsMap.Length; num++)
			{
				(string, string, string) tuple = actionsMap[num];
				if (!(tuple.Item1 == "tasks") || EnabledFeature("tasks"))
				{
					Grid grid = new Grid
					{
						ColumnDefinitions = new ColumnDefinitions("150,*")
					};
					grid.Children.Add(new TextBlock
					{
						Text = tuple.Item2,
						VerticalAlignment = VerticalAlignment.Center
					});
					TextBox textBox = new TextBox
					{
						Text = (_settings.KeyBindings.GetValueOrDefault(tuple.Item1) ?? tuple.Item3)
					};
					keys.Add(tuple.Item1, textBox);
					Grid.SetColumn(textBox, 1);
					grid.Children.Add(textBox);
					panel.Body.Children.Add(grid);
				}
			}
			StudioPanel.Command(panel.Body, "填入默认快捷键", () =>
			{
				(string, string, string)[] actionsMap2 = ActionsMap;
				for (int i = 0; i < actionsMap2.Length; i++)
				{
					(string, string, string) tuple2 = actionsMap2[i];
					if (keys.TryGetValue(tuple2.Item1, out TextBox value))
					{
						value.Text = tuple2.Item3;
					}
				}
			});
		}
		StudioPanel.Command(panel.Actions, "保存高度与按键", () =>
		{
			try
			{
				if (keys.Count > 0)
				{
					Dictionary<string, string> dictionary = keys.ToDictionary((KeyValuePair<string, TextBox> x) => x.Key, (KeyValuePair<string, TextBox> x) => x.Value.Text?.Trim() ?? "");
					if (!keys.ContainsKey("tasks") && _settings.KeyBindings.TryGetValue("tasks", out string value))
					{
						dictionary["tasks"] = value;
					}
					ParseBindings(dictionary);
					_settings.KeyBindings = dictionary;
				}
				_settings.OutputHeight = (int)(height.Value ?? 122m);
				RememberDock();
				RefreshBindings();
				RefreshOutput();
				panel.Close();
			}
			catch (Exception ex)
			{
				panel.Status.Text = ex.Message;
			}
		}, primary: true);
		StudioPanel.Command(panel.Actions, "关闭", panel.Close);
		await panel.ShowDialog(this);
		void List(string? pick)
		{
			layouts.ItemsSource = BuiltInLayouts.Keys.Concat(_settings.SavedLayouts.Keys).Distinct().ToArray();
			layouts.SelectedItem = pick ?? "标准";
		}
	}
}
