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
	private void LoadDice(XElement card)
	{
		DiceRows.Text = DiceRowCodec.FromCard(card);
		int count = card.Element("BehaviourList")?.Elements("Behaviour").Count() ?? 0;
		_diceEdit = new DiceEdit(DiceRows.Text ?? "", Enumerable.Range(0, count).Select((Func<int, int?>)((int i) => i)).ToArray());
	}

	private async void EditDice_Click(object? sender, RoutedEventArgs e)
	{
		try
		{
			string? original = DiceRows.Text ?? "";
			int?[] mapped = DiceSourceIndices;
			DiceEditorWindow diceEditorWindow = new DiceEditorWindow(original, mapped);
			if (EnabledFeature("diceGestures"))
			{
				diceEditorWindow.EnableGestures();
			}
			diceEditorWindow.ConfigureEffects(EnabledFeature("scripts"), EnabledFeature("presets"));
			DiceEdit diceEdit = await diceEditorWindow.ShowDialog<DiceEdit>(this);
			if ((object)diceEdit == null)
			{
				return;
			}
			DiceRows.Text = diceEdit.Text;
			_diceEdit = ((mapped == null) ? null : (diceEdit with
			{
				Text = (DiceRows.Text ?? "")
			}));
			QueueDraftStatus();
			SetStatus($"草稿中共 {diceEdit.Sources.Length} 颗骰子。保存书页后写入项目。");
		}
		catch (Exception ex)
		{
			await ShowErrorAsync("无法编辑骰子", ex.Message);
		}
	}

	private void SetStatus(string message)
	{
		StatusText.Text = message;
		ToolTip.SetTip(StatusText, message);
		if (ActiveFeature("output"))
		{
			_messages.Enqueue($"{DateTime.Now:HH:mm:ss}    {message}");
			while (_messages.Count > 120)
			{
				_messages.Dequeue();
			}
			if (OutputPane.IsVisible || _outputWindow != null)
			{
				ShowOutput();
			}
		}
	}

	private void ShowOutput()
	{
		OutputHistory.ItemsSource = _messages.ToArray();
		if (OutputHistory.ItemCount > 0)
		{
			OutputHistory.ScrollIntoView(OutputHistory.ItemCount - 1);
		}
	}

	private void RememberDock()
	{
		if (Program.SafeMode)
		{
			return;
		}
		try
		{
			_settingsService.Save(_settings);
		}
		catch (Exception ex)
		{
			SetStatus(ex.Message);
		}
	}

	private void ToggleOutput_Click(object? sender, RoutedEventArgs e)
	{
		if (EnabledFeature("output"))
		{
			_settings.OutputOpen = !_settings.OutputOpen;
			RefreshOutput();
			RememberDock();
		}
	}

	private void ConnectDock()
	{
		ConnectInspector();
		ToggleTree.Click += (object? _, RoutedEventArgs _) =>
		{
			MoveTree((_settings.TreeDock == "hidden") ? "left" : "hidden", save: true);
		};
		DockLeft.Click += (object? _, RoutedEventArgs _) =>
		{
			MoveTree("left", save: true);
		};
		DockRight.Click += (object? _, RoutedEventArgs _) =>
		{
			MoveTree("right", save: true);
		};
		FloatTree.Click += (object? _, RoutedEventArgs _) =>
		{
			MoveTree("float", save: true);
		};
		CloseTree.Click += (object? _, RoutedEventArgs _) =>
		{
			MoveTree("hidden", save: true);
		};
		ReloadTree.Click += (object? _, RoutedEventArgs _) =>
		{
			RefreshTree();
		};
		TreeSearch.TextChanged += (object? _, TextChangedEventArgs _) =>
		{
			DrawTree();
		};
		FloatOutput.Click += (object? _, RoutedEventArgs _) =>
		{
			_settings.FloatingOutput = !_settings.FloatingOutput;
			RefreshOutput();
			RememberDock();
		};
		ClearOutput.Click += (object? _, RoutedEventArgs _) =>
		{
			_messages.Clear();
			ShowOutput();
		};
		ProjectTree.SelectionChanged += (object? _, SelectionChangedEventArgs _) =>
		{
			TreeInfo.Text = ((ProjectTree.SelectedItem is TreeViewItem { Tag: RecordKey tag } && _treeData != null) ? (_treeData.Describe(tag) + "\n" + string.Join("\n", from x in _treeData.Related(tag).Take(5)
				select x.Text)) : "");
		};
		ProjectTree.DoubleTapped += (object? _, TappedEventArgs _) =>
		{
			OpenTreeItem();
		};
		ProjectTree.KeyDown += (object? _, KeyEventArgs e) =>
		{
			if (e.Key == Key.Return)
			{
				e.Handled = true;
				OpenTreeItem();
			}
		};
		Closed += (object? _, EventArgs _) =>
		{
			_dockClosed = true;
			_treeRequest++;
			_floatTree?.Close();
			_outputWindow?.Close();
		};
	}

	private void RefreshDock()
	{
		RefreshInspectorDock();
		ToggleTree.IsVisible = EnabledFeature("tree");
		ToggleOutput.IsVisible = EnabledFeature("output");
		Layouts.IsVisible = EnabledFeature("shortcuts") || EnabledFeature("workspaces");
		RefreshBindings();
		RefreshOutput();
		if (!ToggleOutput.IsVisible)
		{
			_messages.Clear();
		}
		ShowOutput();
		MoveTree(ToggleTree.IsVisible ? _settings.TreeDock : "hidden", save: false);
	}

	private void MoveTree(string dock, bool save)
	{
		if (_movingTree || _dockClosed)
		{
			return;
		}
		_movingTree = true;
		try
		{
			if (save)
			{
				_settings.TreeDock = dock;
				RememberDock();
			}
			_treeRequest++;
			_floatTree?.Close();
			_floatTree = null;
			Border leftHost = LeftHost;
			Control child = (RightHost.Child = null);
			leftHost.Child = child;
			LeftHost.IsVisible = dock == "left";
			RightHost.IsVisible = dock == "right";
			Border leftHost2 = LeftHost;
			double width = (RightHost.Width = _settings.TreeWidth);
			leftHost2.Width = width;
			switch (dock)
			{
			case "left":
				LeftHost.Child = TreePane;
				break;
			case "right":
				RightHost.Child = TreePane;
				break;
			case "float":
			{
				if (!IsVisible)
				{
					Avalonia.Threading.Dispatcher.UIThread.Post(() =>
					{
						if (IsVisible && EnabledFeature("tree") && _settings.TreeDock == "float")
						{
							MoveTree("float", save: false);
						}
					});
					return;
				}
				Window window = new Window
				{
					Title = "项目树",
					Content = TreePane,
					Width = 355.0,
					Height = 650.0,
					MinWidth = 285.0,
					MinHeight = 385.0
				};
				_floatTree = window;
				window.Closed += (object? _, EventArgs _) =>
				{
					window.Content = null;
					_floatTree = null;
					if (!_movingTree && !_dockClosed)
					{
						MoveTree("hidden", save: true);
					}
				};
				window.Show(this);
				break;
			}
			}
			RefreshTree();
		}
		finally
		{
			_movingTree = false;
		}
	}

	private async void RefreshTree()
	{
		int request = ++_treeRequest;
		_treeData = null;
		ProjectTree.Items.Clear();
		TreeInfo.Text = "";
		if (!EnabledFeature("tree") || _settings.TreeDock == "hidden" || _dockClosed)
		{
			return;
		}
		ModProject project = _project;
		if (project == null)
		{
			TreeInfo.Text = "请先新建或打开工程。";
			return;
		}
		TreeInfo.Text = "正在读取已保存的记录…";
		try
		{
			RecordGraph treeData = await Task.Run(() => _service.ReadGraph(project));
			if (request == _treeRequest && _project == project)
			{
				_treeData = treeData;
				DrawTree();
			}
		}
		catch (Exception ex)
		{
			if (request == _treeRequest)
			{
				TreeInfo.Text = ex.Message;
			}
		}
	}

	private void DrawTree()
	{
		RecordGraph graph = _treeData;
		if (graph == null)
		{
			return;
		}
		ProjectTree.Items.Clear();
		string filter = TreeSearch.Text?.Trim() ?? "";
		int num = 0;
		foreach (IGrouping<string, RecordKey> group in from k in graph.Rows.Keys
			group k by k.Table)
		{
			bool flag = InvitationTable.Tables.Any((InvitationTable t) => t.Key == group.Key);
			if (!EnabledFeature(flag ? "receptions" : group.First().Kind))
			{
				continue;
			}
			List<RecordKey> list = group.Where((RecordKey k) => graph.Describe(k).Contains(filter, StringComparison.OrdinalIgnoreCase)).ToList();
			if (list.Count == 0)
			{
				continue;
			}
			TreeViewItem treeViewItem = new TreeViewItem
			{
				Header = $"{group.First().Kind}   {list.Count}",
				IsExpanded = (filter.Length > 0)
			};
			foreach (RecordKey item in list)
			{
				TreeViewItem treeViewItem2 = new TreeViewItem
				{
					Header = item.Id + "   " + graph.Rows[item].Name,
					Tag = item
				};
				ToolTip.SetTip(treeViewItem2, graph.Describe(item) + "\n" + string.Join("\n", from x in graph.Related(item).Take(5)
					select x.Text));
				treeViewItem.Items.Add(treeViewItem2);
				num++;
			}
			ProjectTree.Items.Add(treeViewItem);
		}
		TreeInfo.Text = $"{num} 条已保存记录。选中查看关系，双击定位。";
	}

	private void OpenTreeItem()
	{
		if (!(ProjectTree.SelectedItem is TreeViewItem treeViewItem))
		{
			return;
		}
		object tag = treeViewItem.Tag;
		RecordKey key = tag as RecordKey;
		if ((object)key != null)
		{
			string text = (InvitationTable.Tables.Any((InvitationTable t) => t.Key == key.Table) ? key.Table : null);
			ApplyJump(new QuickJumpEntry(key.Kind, "", "", (text == null) ? "entry" : "receptions", key.Id, text));
		}
	}

	private void NewWorkspace_Click(object? sender, RoutedEventArgs e)
	{
		if (EnabledFeature("multiWindow"))
		{
			new MainWindow(reopen: false).Show();
		}
	}

	private void ShowDraftStatus()
	{
		RefreshInspector();
		List<string> list = new List<string>(5);
		if (FormChanged("Card"))
		{
			list.Add("战斗书页");
		}
		if (FormChanged("Keypage"))
		{
			list.Add("核心书页");
		}
		if (FormChanged("Passive"))
		{
			list.Add("被动");
		}
		if (_ruleDirty)
		{
			list.Add("可视化效果");
		}
		if (StoryDirty)
		{
			list.Add("剧情");
		}
		if (InvitationDirty)
		{
			list.Add(_invitationTable.Label);
		}
		if (XmlDirty)
		{
			list.Add("XML");
		}
		if (CodeDirty)
		{
			list.Add("C#");
		}
		DraftStatus.Text = ((list.Count == 0) ? "Ctrl + S  保存" : ("未保存 · " + string.Join("、", list)));
	}
}
