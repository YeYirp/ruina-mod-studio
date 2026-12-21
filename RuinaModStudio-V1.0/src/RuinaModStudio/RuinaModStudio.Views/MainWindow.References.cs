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
	private async void Links_Click(object? sender, RoutedEventArgs e)
	{
		if (_project != null && EnabledFeature("links"))
		{
			await ShowLinks(_currentPage switch
			{
				"cards" => new RecordKey("CardInfo", CardId.Text ?? ""), 
				"keypages" => new RecordKey(System.IO.Path.GetFileNameWithoutExtension(KeypageFile), KeypageId.Text ?? ""), 
				"passives" => new RecordKey("Passive", PassiveId.Text ?? ""), 
				_ => new RecordKey(_invitationTable.Key, (_invitationOriginal == null) ? "" : _invitationTable.Id(_invitationOriginal.Data)), 
			});
		}
	}

	private async Task ShowLinks(RecordKey key, bool fromWave = false)
	{
		ModProject project = _project;
		if (project == null || !EnabledFeature("links"))
		{
			return;
		}
		try
		{
			RecordGraph graph = await Task.Run(() => _service.ReadGraph(project));
			if (project != _project)
			{
				return;
			}
			if (!graph.Rows.ContainsKey(key))
			{
				SetStatus("请先选择已保存的记录。");
				return;
			}
			StudioPanel panel = new StudioPanel(graph.Describe(key), "基于磁盘上已保存的项目。双击可定位到编辑表单。带外部来源的引用不计入本项目。");
			ListBox list = new ListBox
			{
				Height = (fromWave ? 200 : 296)
			};
			ComboBox view = new ComboBox
			{
				ItemsSource = new string[2] { "直接引用与反向引用", "展开关联层级" },
				SelectedIndex = (((key.Table == "Stage") | fromWave) ? 1 : 0)
			};
			SelectableTextBlock preview = new SelectableTextBlock
			{
				TextWrapping = TextWrapping.Wrap
			};
			if (fromWave)
			{
				panel.Body.Children.Add(StudioPanel.Note(PreviewRelation(graph, key)));
			}
			(RecordKey Key, string Text)[] rows = graph.Related(key).ToArray();
			list.SelectionChanged += (object? _, SelectionChangedEventArgs _) =>
			{
				Preview();
			};
			Filter();
			view.SelectionChanged += (object? _, SelectionChangedEventArgs _) =>
			{
				Filter();
			};
			panel.Body.Children.Add(view);
			panel.Body.Children.Add(list);
			if (fromWave)
			{
				panel.Body.Children.Add(preview);
			}
			if (fromWave)
			{
				StudioPanel.Command(panel.Actions, "编辑敌人", () =>
				{
					Open(key);
				});
			}
			list.DoubleTapped += (object? _, TappedEventArgs _) =>
			{
				Jump();
			};
			StudioPanel.Command(panel.Actions, "跳到所选项", Jump, primary: true);
			string table = key.Table;
			bool flag = ((table == "CardInfo" || table == "Passive") ? true : false);
			if (flag && EnabledFeature("changeId"))
			{
				TextBox id = panel.Field("修改编号并同步引用", "", "新 ID");
				if (graph.Links.Any(((RecordKey From, RecordKey To, string Field, XElement Node) l) => l.To == key && l.Node != null))
				{
					panel.Body.Children.Add(StudioPanel.Note("如需单独修改，请选择一条「来自」的直接引用，并填写新 ID。仅该来源改用副本。"));
					panel.Run("为所选来源复制", async () =>
					{
						if (HasFormDrafts || CodeDirty || XmlDirty)
						{
							throw new InvalidOperationException("请先处理未保存草稿。");
						}
						if (view.SelectedIndex != 0 || list.SelectedIndex < 0)
						{
							throw new InvalidOperationException("请选择一条直接引用来源。");
						}
						string next = id.Text?.Trim() ?? "";
						ModProjectService.IdChange plan = _service.PlanLinkedCopy(project, key, next, rows[list.SelectedIndex].Key);
						StudioPanel confirm = new StudioPanel("创建独立副本", plan.Overview, 570.0, 430.0);
						StudioPanel.Command(confirm.Actions, "取消", () =>
						{
							confirm.Close(false);
						});
						StudioPanel.Command(confirm.Actions, "确认复制", () =>
						{
							confirm.Close(true);
						}, primary: true);
						if (await confirm.ShowDialog<bool>(panel))
						{
							plan.Apply();
							RefreshAfterTranslation();
							UpdateProjectUi();
							panel.Actions.IsEnabled = true;
							panel.Close(new QuickJumpEntry(key.Kind, "", "", "entry", next));
						}
					});
				}
				panel.Run("预览编号变更", async () =>
				{
					if (HasFormDrafts || CodeDirty || XmlDirty)
					{
						throw new InvalidOperationException("请先处理未保存草稿。");
					}
					ModProjectService.IdChange plan = _service.PlanIdChange(project, key, id.Text?.Trim() ?? "");
					StudioPanel confirm = new StudioPanel("同步引用", plan.Overview, 570.0, 430.0);
					StudioPanel.Command(confirm.Actions, "取消", () =>
					{
						confirm.Close(false);
					});
					StudioPanel.Command(confirm.Actions, "确认修改", () =>
					{
						confirm.Close(true);
					}, primary: true);
					if (await confirm.ShowDialog<bool>(panel))
					{
						plan.Apply();
						RefreshRuleLinks();
						RefreshAfterTranslation();
						UpdateProjectUi();
						panel.Actions.IsEnabled = true;
						panel.Close(new QuickJumpEntry(key.Kind, "", "", "entry", id.Text?.Trim()));
					}
				});
			}
			QuickJumpEntry quickJumpEntry = await panel.ShowDialog<QuickJumpEntry>(this);
			if (quickJumpEntry != null && _project == project)
			{
				ApplyJump(quickJumpEntry);
			}
			void Filter()
			{
				rows = ((view.SelectedIndex == 0) ? graph.Related(key) : graph.Tree(key)).ToArray();
				list.ItemsSource = rows.Select(((RecordKey Key, string Text) r) =>
				{
					TextBlock textBlock = new TextBlock
					{
						Text = r.Text
					};
					ToolTip.SetTip(textBlock, PreviewRelation(graph, r.Key));
					return textBlock;
				}).ToArray();
				list.SelectedIndex = ((rows.Length == 0) ? (-1) : 0);
				Preview();
				panel.Status.Text = ((rows.Length == 0) ? "没有找到关联项。" : $"{rows.Length} 组关联");
			}
			void Jump()
			{
				if (list.SelectedIndex >= 0 && list.SelectedIndex < rows.Length)
				{
					Open(rows[list.SelectedIndex].Key);
				}
			}
			void Open(RecordKey target)
			{
				if (fromWave && InvitationDirty)
				{
					panel.Status.Text = "波次草稿仍在，请先保存接待再跳转编辑。";
				}
				else if (!graph.Rows.ContainsKey(target))
				{
					panel.Status.Text = "目标在本项目中不存在。";
				}
				else
				{
					string text = (InvitationTable.Tables.Any((InvitationTable t) => t.Key == target.Table) ? target.Table : null);
					if (!EnabledFeature((text == null) ? target.Kind : "receptions"))
					{
						panel.Status.Text = "请先在功能管理中心启用目标编辑器。";
					}
					else
					{
						panel.Close(new QuickJumpEntry(target.Kind, target.Id, "", (text == null) ? "entry" : "receptions", target.Id, text));
					}
				}
			}
			void Preview()
			{
				preview.Text = ((list.SelectedIndex >= 0 && list.SelectedIndex < rows.Length) ? PreviewRelation(graph, rows[list.SelectedIndex].Key) : "");
			}
		}
		catch (Exception ex)
		{
			await ShowErrorAsync("无法查看关联", ex.Message);
		}
	}

	private static string PreviewRelation(RecordGraph graph, RecordKey key)
	{
		XElement row;
		if (graph.Rows.TryGetValue(key, out (string, XElement) value))
		{
			row = value.Item2;
			string text;
			switch (key.Table)
			{
			case "CardInfo":
				text = $"费用 {(string?)row.Element("Spec")?.Attribute("Cost")}    {row.Element("Rarity")?.Value}\n" + string.Join("\n", from d in row.Elements("BehaviourList").Elements("Behaviour")
					select $"{DiceTypeName(((string?)d.Attribute("Detail")) ?? "")}   {(string?)d.Attribute("Min")}–{(string?)d.Attribute("Dice")}");
				break;
			case "Passive":
				text = "费用 " + row.Element("Cost")?.Value + "   " + row.Element("Desc")?.Value;
				break;
			case "EquipPage_Enemy":
			case "EquipPage_Librarian":
				text = $"体力 {Stat("HP")}   混乱 {Stat("Break")}   速度 {Stat("SpeedMin")}–{Stat("Speed")}\n被动 {row.Descendants("Passive").Count()} 项   专属 {row.Descendants("OnlyCard").Count()} 张";
				break;
			case "Deck":
				text = string.Join("  ·  ", from c in row.Elements("Card")
					group c by ((string?)c.Attribute("Pid"), Value: c.Value) into g
					select $"{g.Key.Item1} {g.Key.Value} × {g.Count()}");
				break;
			case "Dialog":
				text = string.Join("\n", from d in row.Descendants("BattleDialog").Take(6)
					select d.Value);
				break;
			case "EnemyUnit":
				text = $"身高 {row.Element("MinHeight")?.Value}–{row.Element("MaxHeight")?.Value}   核心书页 {row.Element("BookId")?.Value}   掉落 {row.Descendants("DropItem").Count()} 项";
				break;
			default:
				text = InvitationTable.Tables.Single((InvitationTable t) => t.Key == key.Table).Summary(row);
				break;
			}
			string value2 = text;
			return $"{graph.Describe(key)}\n{value2}\n本工程 · {graph.Impact(key).Count()} 个引用来源";
		}
		return $"{key} · 本工程中未找到该目标。";
		string Stat(string name)
		{
			return row.Element("EquipEffect")?.Element(name)?.Value ?? "—";
		}
	}

	private async void Loadout_Click(object? sender, RoutedEventArgs e)
	{
		ModProject project = _project;
		if (project == null || !EnabledFeature("loadout"))
		{
			return;
		}
		if (FormChanged("Keypage") || XmlDirty || !_formRevisions.TryGetValue("Keypage", out FormRevision revision))
		{
			SetStatus("请选择已保存的核心书页，先处理核心书页和 XML 草稿。");
			return;
		}
		XElement row;
		XElement equip;
		Dictionary<string, string> cards;
		StackPanel lines;
		try
		{
			row = new XElement(revision.Data);
			string id = (string?)row.Attribute("ID");
			equip = row.Elements("EquipEffect").SingleOrDefault() ?? throw new InvalidDataException("这张书页缺少装备参数。");
			RecordKey key = new RecordKey(System.IO.Path.GetFileNameWithoutExtension(KeypageFile), id);
			RecordGraph recordGraph = _service.ReadGraph(project);
			cards = _service.InvitationChoices(project, "CardInfo");
			StudioPanel panel = new StudioPanel("角色配装与专属书页", $"{key.Kind}   ·   {row.Element("Name")?.Value}   ·   {id}      {System.IO.Path.GetFileName(revision.DataPath)}\n" + "显示已保存的本工程配置。新增专属关联不会自动改变战斗书页的专属选项。外部关联保留原来源。", 790.0, 675.0);
			TextBlock child = new TextBlock
			{
				Text = PreviewRelation(recordGraph, key),
				Foreground = Brushes.Wheat,
				TextWrapping = TextWrapping.Wrap,
				FontSize = 15.0
			};
			panel.Body.Children.Add(new Border
			{
				Child = child,
				Background = Brushes.Black,
				CornerRadius = new CornerRadius(6.0),
				Padding = new Thickness(16.0, 12.0)
			});
			panel.Body.Children.Add(Subheading("专属书页"));
			ComboBox picker = new ComboBox
			{
				ItemsSource = cards.Select((KeyValuePair<string, string> c) => new EditorItem(c.Key, c.Key + "  ·  " + c.Value)).ToArray(),
				PlaceholderText = "选择工程中的战斗书页",
				HorizontalAlignment = HorizontalAlignment.Stretch
			};
			lines = new StackPanel
			{
				Spacing = 5.0
			};
			Button button = CommandButton("加入专属", () =>
			{
				object selectedItem = picker.SelectedItem;
				EditorItem selected = selectedItem as EditorItem;
				if ((object)selected == null)
				{
					panel.Status.Text = "请先选择战斗书页。";
				}
				else if (equip.Elements("OnlyCard").Any((XElement x) => (string.IsNullOrWhiteSpace((string?)x.Attribute("Pid")) || (string?)x.Attribute("Pid") == project.Id) && x.Value.Trim() == selected.Id))
				{
					panel.Status.Text = "这张书页已经加入。";
				}
				else
				{
					equip.Add(new XElement("OnlyCard", selected.Id));
					panel.Status.Text = "保存后更新专属关联。";
					Paint();
				}
			}, cards.Count > 0);
			panel.Body.Children.Add(Columns("*,Auto", picker, button));
			panel.Body.Children.Add(lines);
			Paint();
			panel.Body.Children.Add(Subheading("初始牌组与故事"));
			foreach (RecordKey target in from tuple in recordGraph.Links
				where tuple.From == key && tuple.Node == null
				select tuple.To)
			{
				XElement item = recordGraph.Rows[target].Data;
				string value = ((target.Table == "Deck") ? string.Join("  ·  ", item.Elements("Card").Select((XElement c) =>
				{
					string text = (string?)c.Attribute("Pid");
					return (text == null || text.Length <= 0 || !(text != project.Id)) ? cards.GetValueOrDefault(c.Value.Trim(), c.Value) : (text + " / " + c.Value);
				})) : string.Join("\n", from x in item.Descendants("Desc")
					select x.Value));
				panel.Body.Children.Add(StudioPanel.Note($"{recordGraph.Describe(target)}  ·  工程 {InvitationTable.Tables.Single((InvitationTable t) => t.Key == target.Table).File}\n{value}"));
				if (!EnabledFeature("receptions"))
				{
					continue;
				}
				StudioPanel.Command(panel.Body, "编辑" + target.Kind, () =>
				{
					if (Dirty())
					{
						panel.Status.Text = "请先保存专属书页的修改。";
					}
					else
					{
						panel.Close(new QuickJumpEntry(target.Kind, target.Id, "", "receptions", target.Id, target.Table));
					}
				});
			}
			if (key.Table == "EquipPage_Librarian")
			{
				panel.Body.Children.Add(StudioPanel.Note("司书核心书页不按敌方同编号牌组推断。"));
			}
			if (!recordGraph.Links.Any(((RecordKey From, RecordKey To, string Field, XElement Node) tuple) => tuple.From == key && tuple.Node == null))
			{
				panel.Body.Children.Add(StudioPanel.Note("本工程中未找到相应牌组或故事。"));
			}
			StudioPanel.Command(panel.Actions, "保存专属关联", () =>
			{
				try
				{
					CheckFormRevision(project, "Keypage", id);
					_service.SaveExtraFields(project, revision.DataPath, revision.Data, row);
					LoadFormRevision(project, "Keypage", id);
					AfterDataChange();
					panel.Close();
				}
				catch (Exception ex2)
				{
					panel.Status.Text = ex2.Message;
				}
			}, primary: true);
			StudioPanel.Command(panel.Actions, "取消", () =>
			{
				panel.Close();
			});
			QuickJumpEntry quickJumpEntry = await panel.ShowDialog<QuickJumpEntry>(this);
			if ((object)quickJumpEntry != null && _project == project)
			{
				ApplyJump(quickJumpEntry);
			}
		}
		catch (Exception ex)
		{
			await ShowErrorAsync("无法读取角色配装", ex.Message);
		}
		bool Dirty()
		{
			return !XNode.DeepEquals(row, revision.Data);
		}
		void Paint()
		{
			lines.Children.Clear();
			foreach (XElement card in equip.Elements("OnlyCard"))
			{
				string text = (string?)card.Attribute("Pid");
				bool flag = string.IsNullOrWhiteSpace(text) || text == project.Id;
				string text2;
				if (card.HasElements)
				{
					text2 = "扩展结构，已保留";
				}
				else
				{
					text2 = (flag ? ("本工程    " + card.Value + "   " + cards.GetValueOrDefault(card.Value.Trim(), "未找到")) : (text + "    " + card.Value + "   外部来源"));
				}
				Button button2 = CommandButton("移除关联", () =>
				{
					card.Remove();
					Paint();
				}, flag && !card.HasElements);
				lines.Children.Add(Columns("*,Auto", StudioPanel.Note(text2), button2));
			}
			if (lines.Children.Count == 0)
			{
				lines.Children.Add(StudioPanel.Note("尚未设置专属书页。"));
			}
		}
	}
}
