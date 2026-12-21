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
	private bool ShowFlowOp(int op)
	{
		switch (op)
		{
		case 32:
			if (EnabledFeature("code"))
			{
				return EnabledFeature("ruleCodeNode");
			}
			return false;
		case 19:
		case 20:
		case 21:
			return EnabledFeature("ruleStatuses");
		default:
			if (FlowNode.IsMechanism(op))
			{
				return EnabledFeature("ruleMechanics");
			}
			return true;
		}
	}

	private void DraftControls(Panel host, FlowDraft draft)
	{
		FlowNode source = draft.Source;
		WrapPanel wrapPanel = new WrapPanel();
		host.Children.Add(wrapPanel);
		if (!ShowFlowOp(source.Op))
		{
			wrapPanel.Children.Add(StudioPanel.Note("该节点参数已隐藏，将原样保留。"));
			return;
		}
		int op = source.Op;
		if ((op == 34 || op == 38) ? true : false)
		{
			ComboBox target = FlowPicker((source.Op == 38) ? FlowNode.Targets : FlowNode.Results, draft.Value - 1);
			target.SelectionChanged += (object? _, SelectionChangedEventArgs _) =>
			{
				draft.Value = target.SelectedIndex + 1;
			};
			wrapPanel.Children.Add(target);
		}
		else if (source.UsesValue)
		{
			NumericUpDown n = FlowNumber(draft.Value, source.Maximum, 1);
			n.ValueChanged += (object? _, NumericUpDownValueChangedEventArgs _) =>
			{
				draft.Value = Num(n);
			};
			wrapPanel.Children.Add(n);
		}
		if (source.UsesStatus)
		{
			List<string> ids = _statusRules.Select((VisualRule r) => r.Script).ToList();
			ComboBox status = FlowPicker(_statusRules.Select((VisualRule s) => s.Status.Name + " · " + s.Script), ids.IndexOf(draft.Arg), 220);
			status.PlaceholderText = "请先保存自定义状态";
			status.SelectionChanged += (object? _, SelectionChangedEventArgs _) =>
			{
				if (status.SelectedIndex >= 0)
				{
					draft.Arg = ids[status.SelectedIndex];
				}
			};
			wrapPanel.Children.Add(status);
		}
		else if (source.NeedsText)
		{
			bool flag = source.Op == 32;
			TextBox textBox = new TextBox();
			textBox.Text = draft.Arg;
			textBox.Width = (flag ? 480 : 256);
			textBox.AcceptsReturn = flag;
			textBox.TextWrapping = TextWrapping.Wrap;
			textBox.MinHeight = (flag ? 100 : 32);
			textBox.MaxLength = (flag ? 8192 : 500);
			TextBox textBox2 = textBox;
			string placeholderText;
			switch (source.Op)
			{
			case 27:
			case 44:
				placeholderText = "游戏外观名称";
				break;
			case 28:
				placeholderText = "敌人编号 · 左侧数值为位置 1～5";
				break;
			case 29:
				placeholderText = "书页编号以逗号分隔";
				break;
			case 30:
				placeholderText = "已注册地图名称";
				break;
			case 33:
				placeholderText = "台词内容";
				break;
			case 35:
				placeholderText = "书页编号";
				break;
			default:
				placeholderText = "C# 语句，可用 owner 和 unit";
				break;
			}
			textBox2.PlaceholderText = placeholderText;
			TextBox input = textBox;
			input.TextChanged += (object? _, TextChangedEventArgs _) =>
			{
				draft.Arg = input.Text ?? "";
			};
			wrapPanel.Children.Add(input);
		}
		TextBox group = new TextBox
		{
			Text = draft.Group,
			PlaceholderText = "分组",
			Width = 104.0,
			MaxLength = 50,
			Margin = new Thickness(4.0, 0.0)
		};
		group.TextChanged += (object? _, TextChangedEventArgs _) =>
		{
			draft.Group = group.Text ?? "";
		};
		wrapPanel.Children.Add(group);
		TextBox memo = new TextBox
		{
			Text = draft.Memo,
			PlaceholderText = "备注",
			Width = 135.0,
			MaxLength = 160,
			Margin = new Thickness(4.0, 0.0)
		};
		memo.TextChanged += (object? _, TextChangedEventArgs _) =>
		{
			draft.Memo = memo.Text ?? "";
		};
		wrapPanel.Children.Add(memo);
		if (EnabledFeature("simulation") && EnabledFeature("ruleDebug"))
		{
			CheckBox stop = new CheckBox
			{
				Content = "断点",
				IsChecked = draft.Breakpoint
			};
			stop.IsCheckedChanged += (object? _, RoutedEventArgs _) =>
			{
				draft.Breakpoint = stop.IsChecked == true;
			};
			wrapPanel.Children.Add(stop);
		}
		op = source.Op;
		if (((uint)(op - 28) <= 1u || op == 35) ? true : false)
		{
			host.Children.Add(StudioPanel.Note("原版用正整数编号，其他包用 包名:编号。召唤指定位置，临时牌组另填抽牌数。"));
		}
		if (source.Op == 32)
		{
			host.Children.Add(StudioPanel.Note("仅在编译时写入语句。离线模拟忽略此节点，请只使用可信代码。"));
		}
	}

	private async void Nodes_Click(object? sender, RoutedEventArgs e)
	{
		bool graph = sender == RuleBlueprint;
		StudioPanel panel = new StudioPanel(graph ? "节点画布" : "积木与分支", graph ? "拖动标题调整位置。选中节点后编辑参数或重新连接。按箭头顺序执行，每个节点只有一个上游，条件分支结束后继续主线。" : "触发条件通过后执行基础效果，再按顺序执行积木。计数从 0 开始，最多 999。阶段从 1 开始，随被动实例保留。", 1020.0, 765.0);
		VisualRule rule = CurrentRule();
		List<FlowDraft> roots = (from n in FlowNode.Read(_ruleFlow, page: false)
			select new FlowDraft(n)).ToList();
		TextBox search = new TextBox
		{
			PlaceholderText = "搜索节点名称",
			Width = 190.0,
			Margin = new Thickness(0.0, 0.0, 8.0, 0.0)
		};
		ComboBox picker = new ComboBox
		{
			Width = 260.0
		};
		WrapPanel wrapPanel = new WrapPanel
		{
			Children = 
			{
				(Control)search,
				(Control)picker
			}
		};
		panel.Body.Children.Add(wrapPanel);
		int[] ids = Array.Empty<int>();
		search.TextChanged += (object? _, TextChangedEventArgs _) =>
		{
			Filter();
		};
		Filter();
		StackPanel tree = new StackPanel
		{
			Spacing = 7.0
		};
		Canvas board = new Canvas
		{
			Width = 840.0,
			Height = 300.0,
			Background = Brush.Parse("#1C2026")
		};
		StackPanel inspector = new StackPanel
		{
			Spacing = 5.0
		};
		ScrollViewer item = new ScrollViewer
		{
			Height = 345.0,
			HorizontalScrollBarVisibility = ScrollBarVisibility.Auto,
			VerticalScrollBarVisibility = ScrollBarVisibility.Auto,
			Content = board
		};
		if (graph)
		{
			panel.Body.Children.Add(item);
			panel.Body.Children.Add(inspector);
		}
		else
		{
			panel.Body.Children.Add(tree);
		}
		FlowDraft selected = null;
		List<FlowDraft> selectedList = null;
		(List<FlowDraft> List, FlowDraft Node)? link = null;
		if (graph)
		{
			StudioPanel.Command(wrapPanel, "触发后   ＋", () =>
			{
				Append(roots, 0);
			}, primary: true);
			StudioPanel.Command(wrapPanel, "自动整理", Arrange);
		}
		if (EnabledFeature("pluginNodes"))
		{
			EditorExtensions.Node[] array = (from n in Extensions().SelectMany((EditorExtensions.Package p) => p.Nodes ?? Array.Empty<EditorExtensions.Node>())
				where ShowFlowOp(n.Op)
				select n).ToArray();
			if (array.Length != 0)
			{
				ComboBox choice = new ComboBox
				{
					ItemsSource = array,
					SelectedIndex = 0,
					MaxWidth = 210.0
				};
				wrapPanel.Children.Add(choice);
				StudioPanel.Command(wrapPanel, "扩展加入主线", () =>
				{
					if (choice.SelectedItem is EditorExtensions.Node node)
					{
						if (roots.Sum((FlowDraft n) => n.Size) >= 96)
						{
							panel.Status.Text = "每条规则最多 96 个节点。";
						}
						else
						{
							selected = new FlowDraft(node.Create());
							roots.Add(selected);
							selectedList = roots;
							Paint();
						}
					}
				});
			}
		}
		StudioPanel.Command(wrapPanel, "粘贴到主线", () =>
		{
			if (_copiedRuleNode == null)
			{
				panel.Status.Text = "请先暂存子树。";
			}
			else
			{
				FlowDraft flowDraft = new FlowDraft(_copiedRuleNode);
				if (flowDraft.Members().Any((FlowDraft n) => !ShowFlowOp(n.Source.Op)))
				{
					panel.Status.Text = "子树包含已关闭的节点类型，请先启用相关功能。";
				}
				else if (roots.Sum((FlowDraft n) => n.Size) + flowDraft.Size > 96)
				{
					panel.Status.Text = "每条规则最多 96 个节点。";
				}
				else
				{
					flowDraft.Arrange();
					roots.Add(flowDraft);
					selected = flowDraft;
					selectedList = roots;
					Paint();
				}
			}
		});
		if (graph)
		{
			StudioPanel.Command(wrapPanel, "移动同组", () =>
			{
				if (selected == null || string.IsNullOrWhiteSpace(selected.Group))
				{
					panel.Status.Text = "请先选中节点并填写分组名。";
				}
				else
				{
					FlowDraft[] array2 = (from n in roots.SelectMany((FlowDraft r) => r.Members())
						where n.Group == selected.Group && n != selected
						select n).ToArray();
					for (int num = 0; num < array2.Length; num++)
					{
						array2[num].X = selected.X;
						array2[num].Y = Math.Min(30000, selected.Y + (num + 1) * 100);
					}
					panel.Status.Text = "已将同组节点排列在所选节点下方，执行顺序保持不变。";
					Paint();
				}
			});
		}
		Paint();
		StudioPanel.Command(panel.Actions, "应用节点", () =>
		{
			try
			{
				string text = ((roots.Count == 0) ? null : JsonSerializer.Serialize(roots.Select((FlowDraft n) => n.Save())));
				if (text != null)
				{
					(CurrentRule() with
					{
						Flow = text
					}).Validate();
				}
				_ruleFlow = text;
				ReviewRule();
				panel.Close();
			}
			catch (Exception ex)
			{
				panel.Status.Text = ex.Message;
			}
		}, primary: true);
		StudioPanel.Command(panel.Actions, "取消", () =>
		{
			panel.Close();
		});
		await panel.ShowDialog(this);
		void Append(List<FlowDraft> group, int depth)
		{
			if (link.HasValue)
			{
				(List<FlowDraft>, FlowDraft) valueOrDefault = link.GetValueOrDefault();
				if (valueOrDefault.Item2.Contains(group) || depth + valueOrDefault.Item2.Depth > 8)
				{
					panel.Status.Text = "不能形成循环或超过八层。";
				}
				else
				{
					valueOrDefault.Item1.Remove(valueOrDefault.Item2);
					group.Add(valueOrDefault.Item2);
					selected = valueOrDefault.Item2;
					selected.Arrange();
					selectedList = group;
					link = null;
					panel.Status.Text = "已连接到目标末尾。";
					Paint();
				}
			}
			else if (picker.SelectedIndex >= 0)
			{
				if (depth >= 8 || roots.Sum((FlowDraft n) => n.Size) >= 96)
				{
					panel.Status.Text = "每条规则最多 96 个节点、8 层。";
				}
				else
				{
					int num = ids[picker.SelectedIndex];
					string arg = ((num < 19 || num > 21) ? "" : (_statusRules.FirstOrDefault()?.Script ?? ""));
					selected = new FlowDraft(new FlowNode(num, (num >= 2) ? 1 : 50, null, null, "", arg));
					group.Add(selected);
					selectedList = group;
					Paint();
				}
			}
		}
		void Arrange()
		{
			foreach (FlowDraft item5 in roots)
			{
				item5.Arrange();
			}
			Paint();
		}
		void Branch(List<FlowDraft> group, string title, int depth)
		{
			WrapPanel wrapPanel2 = new WrapPanel
			{
				Margin = new Thickness(depth * 18, 0.0, 0.0, 0.0)
			};
			tree.Children.Add(wrapPanel2);
			StudioPanel.Command(wrapPanel2, title + "   ＋", () =>
			{
				Append(group, depth);
			});
			foreach (FlowDraft item6 in group)
			{
				StackPanel stackPanel = new StackPanel
				{
					Spacing = 5.0,
					Margin = new Thickness(depth * 18 + 8, 0.0, 0.0, 0.0)
				};
				tree.Children.Add(new Border
				{
					BorderThickness = new Thickness(3.0, 0.0, 0.0, 0.0),
					BorderBrush = Brush.Parse("#A8834D"),
					Child = stackPanel
				});
				WrapPanel wrapPanel3 = new WrapPanel();
				stackPanel.Children.Add(wrapPanel3);
				wrapPanel3.Children.Add(new TextBlock
				{
					Text = "↳  " + FlowNode.Titles[item6.Source.Op],
					MinWidth = 150.0,
					VerticalAlignment = VerticalAlignment.Center
				});
				Commands(wrapPanel3, group, item6);
				DraftControls(stackPanel, item6);
				if (item6.Source.Branch && !item6.Fold)
				{
					Branch(item6.Yes, "成立", depth + 1);
					Branch(item6.No, "否则", depth + 1);
				}
			}
		}
		void Commands(Panel row, List<FlowDraft> group, FlowDraft node)
		{
			StudioPanel.Command(row, "↑", () =>
			{
				Move(-1);
			});
			StudioPanel.Command(row, "↓", () =>
			{
				Move(1);
			});
			StudioPanel.Command(row, "复制", () =>
			{
				if (roots.Sum((FlowDraft n) => n.Size) + node.Size > 96)
				{
					panel.Status.Text = "最多 96 个节点。";
				}
				else
				{
					FlowDraft flowDraft = new FlowDraft(node.Save());
					flowDraft.Arrange();
					group.Insert(group.IndexOf(node) + 1, flowDraft);
					selected = flowDraft;
					selectedList = group;
					Paint();
				}
			});
			StudioPanel.Command(row, "暂存子树", () =>
			{
				_copiedRuleNode = node.Save();
				panel.Status.Text = "已暂存此节点与全部分支，可在本窗口的其他规则中复用。";
			});
			StudioPanel.Command(row, "移除", () =>
			{
				group.Remove(node);
				link = null;
				selected = null;
				Paint();
			});
			if (node.Source.Branch)
			{
				StudioPanel.Command(row, node.Fold ? "展开" : "收起", () =>
				{
					node.Fold = !node.Fold;
					Paint();
				});
			}
			void Move(int delta)
			{
				int num = group.IndexOf(node);
				if (num + delta >= 0 && num + delta < group.Count)
				{
					group.RemoveAt(num);
					group.Insert(num + delta, node);
					Arrange();
				}
			}
		}
		void Filter()
		{
			ids = (from i in Enumerable.Range(0, FlowNode.Titles.Length)
				where FlowNode.Titles[i].Contains(search.Text ?? "") && ShowFlowOp(i) && (!rule.Transient || !FlowNode.Persistent(i)) && (i != 26 || rule.Trigger == 8) && (i != 36 || rule.Trigger == 9)
				select i).ToArray();
			picker.ItemsSource = ids.Select((int i) => (FlowNode.IsBranch(i) ? "分支   ·   " : "动作   ·   ") + FlowNode.Titles[i]).ToArray();
			picker.SelectedIndex = ((ids.Length == 0) ? (-1) : 0);
		}
		void Paint()
		{
			if (graph)
			{
				PaintBoard();
			}
			else
			{
				tree.Children.Clear();
				Branch(roots, "触发后", 0);
			}
		}
		void PaintBoard()
		{
			board.Children.Clear();
			inspector.Children.Clear();
			board.Width = 840.0;
			board.Height = 300.0;
			Border border = new Border
			{
				Background = Brush.Parse("#75522F"),
				CornerRadius = new CornerRadius(6.0),
				Padding = new Thickness(10.0, 6.0),
				Child = new TextBlock
				{
					Text = "事件\u3000" + VisualRule.Labels[rule.Trigger] + "  →  基础效果",
					Foreground = Brushes.White
				}
			};
			Canvas.SetLeft(border, 24.0);
			Canvas.SetTop(border, 14.0);
			board.Children.Add(border);
			List<(Line Line, FlowDraft? Parent, FlowDraft Child)> edges = new List<(Line, FlowDraft, FlowDraft)>();
			int ordinal = 0;
			int choiceDepth = 0;
			Layout(roots, null, 0, "触发后");
			Connect();
			if (selected == null || selectedList == null)
			{
				inspector.Children.Add(StudioPanel.Note("从上方节点列表选择积木，点击「触发后 ＋」添加到主线。"));
			}
			else
			{
				FlowDraft current = selected;
				List<FlowDraft> currentList = selectedList;
				WrapPanel wrapPanel2 = new WrapPanel();
				inspector.Children.Add(wrapPanel2);
				if (current.Source.Branch)
				{
					StudioPanel.Command(wrapPanel2, "成立 ＋", () =>
					{
						current.Fold = false;
						Append(current.Yes, choiceDepth + 1);
					});
					StudioPanel.Command(wrapPanel2, "否则 ＋", () =>
					{
						current.Fold = false;
						Append(current.No, choiceDepth + 1);
					});
				}
				StudioPanel.Command(wrapPanel2, (!link.HasValue) ? "重连此节点" : "取消重连", () =>
				{
					link = ((!link.HasValue) ? new (List<FlowDraft>, FlowDraft)?((currentList, current)) : (((List<FlowDraft>, FlowDraft)?)null));
					panel.Status.Text = ((!link.HasValue) ? "" : "选择另一分支的「成立 ＋」或「否则 ＋」，也可以选择「触发后 ＋」移回主线。");
					Paint();
				});
				Commands(wrapPanel2, currentList, current);
				DraftControls(inspector, current);
			}
			void Connect()
			{
				foreach (var item7 in edges)
				{
					Line item2 = item7.Line;
					FlowDraft item3 = item7.Parent;
					FlowDraft item4 = item7.Child;
					item2.StartPoint = ((item3 == null) ? new Point(132.0, 44.0) : new Point(item3.X + 108, item3.Y + 81));
					item2.EndPoint = new Point(item4.X + 108, item4.Y);
				}
			}
			void Layout(List<FlowDraft> group, FlowDraft? parent, int depth, string label)
			{
				foreach (FlowDraft item8 in group)
				{
					FlowDraft node = item8;
					if (node.X < 0 || node.Y < 0)
					{
						node.X = 24 + depth * 235;
						node.Y = 74 + ordinal * 100;
					}
					ordinal++;
					if (selected == node)
					{
						choiceDepth = depth;
					}
					Line line = new Line
					{
						Stroke = Brush.Parse((label == "否则") ? "#D78871" : ((label == "成立") ? "#58BEA1" : "#C8AE76")),
						StrokeThickness = 2.0,
						IsHitTestVisible = false
					};
					board.Children.Insert(0, line);
					edges.Add((line, parent, node));
					StackPanel stackPanel = new StackPanel
					{
						Spacing = 4.0
					};
					TextBlock handle = new TextBlock
					{
						Text = (node.Breakpoint ? "● " : "") + label + " › " + FlowNode.Titles[node.Source.Op],
						Foreground = Brushes.White,
						FontWeight = FontWeight.Bold,
						TextTrimming = TextTrimming.CharacterEllipsis,
						Padding = new Thickness(2.0, 3.0)
					};
					stackPanel.Children.Add(handle);
					string obj = ((node.Group.Length > 0) ? ("[" + node.Group + "] ") : "");
					string? text;
					if (node.Fold)
					{
						text = "已折叠";
					}
					else
					{
						text = ((node.Memo.Length > 0) ? node.Memo : "选择与编辑");
					}
					Button button = StudioPanel.Command(stackPanel, obj + text, () =>
					{
						selected = node;
						selectedList = group;
						Paint();
					});
					button.MaxWidth = 194.0;
					button.Padding = new Thickness(8.0, 3.0);
					Border card = new Border
					{
						BorderBrush = Brush.Parse((selected == node) ? "#F7D087" : "#657388"),
						BorderThickness = new Thickness(2.0),
						CornerRadius = new CornerRadius(7.0),
						Background = Brush.Parse(node.Source.Branch ? "#284E53" : "#303D52"),
						Width = 216.0,
						Height = 81.0,
						Padding = new Thickness(8.0, 4.0),
						Child = stackPanel
					};
					Point? origin = null;
					handle.PointerPressed += (object? _, PointerPressedEventArgs args) =>
					{
						if (args.GetCurrentPoint(handle).Properties.IsLeftButtonPressed)
						{
							origin = args.GetPosition(card);
							args.Pointer.Capture(handle);
							args.Handled = true;
						}
					};
					handle.PointerMoved += (object? _, PointerEventArgs args) =>
					{
						if (origin.HasValue)
						{
							Point position = args.GetPosition(board);
							node.X = Math.Clamp((int)(position.X - origin.Value.X), 0, 30000);
							node.Y = Math.Clamp((int)(position.Y - origin.Value.Y), 0, 30000);
							Place();
							Connect();
						}
					};
					handle.PointerReleased += (object? _, PointerReleasedEventArgs args) =>
					{
						origin = null;
						args.Pointer.Capture(null);
					};
					handle.PointerCaptureLost += (object? _, PointerCaptureLostEventArgs _) =>
					{
						origin = null;
					};
					Place();
					board.Children.Add(card);
					if (node.Source.Branch && !node.Fold)
					{
						Layout(node.Yes, node, depth + 1, "成立");
						Layout(node.No, node, depth + 1, "否则");
					}
					parent = node;
					label = "然后";
					void Place()
					{
						Canvas.SetLeft(card, node.X);
						Canvas.SetTop(card, node.Y);
						board.Width = Math.Max(board.Width, node.X + 290);
						board.Height = Math.Max(board.Height, node.Y + 135);
					}
				}
			}
		}
	}
}
