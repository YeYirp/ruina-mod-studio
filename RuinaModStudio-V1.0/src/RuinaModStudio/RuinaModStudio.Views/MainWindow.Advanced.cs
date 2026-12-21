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
	private async void Advanced_Click(object? sender, RoutedEventArgs e)
	{
		ModProject project = _project;
		if (project == null)
		{
			return;
		}
		string currentPage = _currentPage;
		string text;
		if (currentPage == "cards")
		{
			text = "Card";
		}
		else
		{
			text = ((!(currentPage == "keypages")) ? "Passive" : "Keypage");
		}
		string category = text;
		if (FormChanged(category) || XmlDirty)
		{
			SetStatus("请先保存当前表单和 XML 草稿。");
			return;
		}
		if (!_formRevisions.TryGetValue(category, out FormRevision revision))
		{
			SetStatus("请先选择一条已保存的记录。");
			return;
		}
		XElement row = new XElement(revision.Data);
		string id = (string?)row.Attribute("ID");
		bool flag = sender == MotionSounds;
		StudioPanel panel = new StudioPanel(flag ? "动作音效" : "详细参数", System.IO.Path.GetFileName(revision.DataPath) + "   ·   ID " + id + "     仅在确认保存后写入，可使用项目撤销。");
		List<Action> validate = new List<Action>();
		StackPanel sounds;
		if (flag)
		{
			panel.Body.Children.Add(StudioPanel.Note("每行对应一种动作。胜利、失败分别使用内置资源名或外部音频。外部资源的实际播放需在游戏内确认。"));
			sounds = new StackPanel
			{
				Spacing = 10.0
			};
			panel.Body.Children.Add(sounds);
			Paint();
			StudioPanel.Command(panel.Actions, "＋ 动作", () =>
			{
				row.Add(new XElement("SoundInfo", new XAttribute("Motion", ""), new XAttribute("Win", ""), new XAttribute("Lose", ""), new XAttribute("WinExternal", "false"), new XAttribute("LoseExternal", "false")));
				Paint();
			});
			validate.Add(() =>
			{
				if ((from x in row.Elements("SoundInfo")
					group x by (string?)x.Attribute("Motion")).Any((IGrouping<string, XElement> g) => string.IsNullOrWhiteSpace(g.Key) || g.Count() > 1))
				{
					throw new InvalidDataException("每行动作标识需填写且不能重复。");
				}
			});
		}
		else if (category == "Keypage")
		{
			panel.Body.Children.Add(StudioPanel.Note("三态复选框中横线表示保留原值。速度骰加值与角色基础速度骰分开保存。"));
			Fields(row, new (string, string, string)[5]
			{
				("SkinGender", "外观性别", "text"),
				("RangeType", "射程类型", "text"),
				("Episode", "篇章", "int"),
				("SuccessionPossibleNumber", "可归属点数", "int"),
				("NotEquip", "不可装备", "flag")
			});
			XElement xElement = row.Element("EquipEffect");
			if (xElement != null)
			{
				Fields(xElement, new (string, string, string)[3]
				{
					("HpReduction", "体力削减", "int"),
					("DeadLine", "DeadLine 原始值", "int"),
					("SpeedDiceNum", "装备速度骰加值", "int")
				});
			}
		}
		else if (category == "Passive")
		{
			panel.Body.Children.Add(StudioPanel.Note("三态复选框中横线表示保留原值。"));
			Fields(row, new (string, string, string)[6]
			{
				("Negative", "负面被动", "flag"),
				("IsHide", "隐藏被动", "flag"),
				("Lock", "锁定", "flag"),
				("CanGivePassive", "可提供归属", "flag"),
				("CanReceivePassive", "可接受归属", "flag"),
				("InnerType", "内部类型", "int")
			});
		}
		else
		{
			Fields(row, new (string, string, string)[8]
			{
				("MaxNum", "数量上限", "int"),
				("MaxCooltimeForEgo", "E.G.O 冷却", "int"),
				("Category", "类别", "text"),
				("SkinChange", "外观变更", "text"),
				("SkinChangeType", "变更方式", "text"),
				("SkinHeight", "角色高度", "int"),
				("MapChange", "地图变更", "text"),
				("SpecialEffect", "特殊效果", "text")
			});
			if (EnabledFeature("scripts"))
			{
				Fields(row, new (string, string, string)[1] { ("PriorityScript", "优先级脚本", "text") });
			}
			XElement xElement2 = row.Element("Spec");
			if (xElement2 != null)
			{
				Fields(xElement2, new (string, string, string)[1] { ("EmotionLimit", "情感限制", "attr") });
			}
		}
		StudioPanel.Command(panel.Actions, "保存到工程", () =>
		{
			try
			{
				foreach (Action item2 in validate)
				{
					item2();
				}
				CheckFormRevision(project, category, id);
				_service.SaveExtraFields(project, revision.DataPath, revision.Data, row);
				LoadFormRevision(project, category, id);
				AfterDataChange();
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
		void Fields(XElement owner, params (string Field, string Label, string Type)[] names)
		{
			WrapPanel wrapPanel = new WrapPanel();
			panel.Body.Children.Add(wrapPanel);
			for (int i = 0; i < names.Length; i++)
			{
				(string, string, string) tuple = names[i];
				string key = tuple.Item1;
				string label = tuple.Item2;
				string type = tuple.Item3;
				string old = ((type == "attr") ? ((string?)owner.Attribute(key)) : owner.Element(key)?.Value);
				if (owner.Elements(key).Count() <= 1)
				{
					XElement? xElement3 = owner.Element(key);
					if (xElement3 == null || !xElement3.HasElements)
					{
						if (type == "flag" && (old == null || bool.TryParse(old, out var _)))
						{
							CheckBox toggle = new CheckBox
							{
								Content = label,
								IsThreeState = true,
								IsChecked = ((old == null) ? ((bool?)null) : new bool?(bool.Parse(old))),
								MinWidth = 155.0
							};
							wrapPanel.Children.Add(toggle);
							validate.Add(() =>
							{
								bool? isChecked = toggle.IsChecked;
								if (isChecked.HasValue)
								{
									bool valueOrDefault = isChecked == true;
									if (old == null || valueOrDefault != bool.Parse(old))
									{
										SetLeaf(EnsureNode(owner, key), valueOrDefault ? "true" : "false");
									}
								}
							});
						}
						else
						{
							TextBox box = new TextBox
							{
								Text = (old ?? ""),
								Width = 185.0,
								PlaceholderText = "未设置"
							};
							wrapPanel.Children.Add(new StackPanel
							{
								Spacing = 3.0,
								Margin = new Thickness(0.0, 0.0, 9.0, 9.0),
								Children = 
								{
									(Control)StudioPanel.Note(label),
									(Control)box
								}
							});
							ToolTip.SetTip(box, key);
							validate.Add(() =>
							{
								string text2 = box.Text?.Trim() ?? "";
								if (!(text2 == (old ?? "")))
								{
									string text3 = type;
									bool flag2 = ((text3 == "int" || text3 == "attr") ? true : false);
									if (flag2 && !int.TryParse(text2, out var _))
									{
										throw new InvalidDataException(label + " 须填写整数。");
									}
									if (type == "attr")
									{
										owner.SetAttributeValue(key, text2);
									}
									else
									{
										SetLeaf(EnsureNode(owner, key), text2);
									}
								}
							});
						}
						continue;
					}
				}
				panel.Body.Children.Add(StudioPanel.Note(label + " 含多值或扩展子项，已保护。"));
			}
		}
		void Paint()
		{
			sounds.Children.Clear();
			foreach (XElement item3 in row.Elements("SoundInfo"))
			{
				XElement item = item3;
				WrapPanel strip = new WrapPanel();
				Input("Motion", "动作", 85);
				Input("Win", "胜利音效", 162);
				Input("Lose", "失败音效", 162);
				External((item.Attribute("WinExternal") == null && item.Attribute("WinEternal") != null) ? "WinEternal" : "WinExternal", "胜用外部");
				External("LoseExternal", "负用外部");
				StudioPanel.Command(strip, "移除", () =>
				{
					item.Remove();
					Paint();
				});
				sounds.Children.Add(strip);
				void External(string attr, string title)
				{
					CheckBox check = new CheckBox
					{
						Content = title,
						IsChecked = (bool.TryParse((string?)item.Attribute(attr), out var result) & result)
					};
					check.IsCheckedChanged += (object? _, RoutedEventArgs _) =>
					{
						item.SetAttributeValue(attr, (check.IsChecked == true) ? "true" : "false");
					};
					strip.Children.Add(check);
				}
				void Input(string attr, string label, int width)
				{
					TextBox box = new TextBox
					{
						Text = (((string?)item.Attribute(attr)) ?? ""),
						Width = width
					};
					box.PropertyChanged += (object? _, AvaloniaPropertyChangedEventArgs ev) =>
					{
						if (ev.Property == TextBox.TextProperty)
						{
							item.SetAttributeValue(attr, box.Text ?? "");
						}
					};
					strip.Children.Add(new StackPanel
					{
						Margin = new Thickness(0.0, 0.0, 7.0, 0.0),
						Children = 
						{
							(Control)StudioPanel.Note(label),
							(Control)box
						}
					});
				}
			}
		}
	}

	private async void OrderPassives_Click(object? sender, RoutedEventArgs e)
	{
		StudioPanel panel = new StudioPanel("调整被动顺序", "按从上到下的顺序写入。带来源的被动保留原包标识。", 520.0, 490.0);
		List<string> items = (KeypagePassives.Text ?? "").Split(',', StringSplitOptions.RemoveEmptyEntries | StringSplitOptions.TrimEntries).ToList();
		ListBox list = new ListBox
		{
			Height = 260.0
		};
		panel.Body.Children.Add(list);
		Refresh(0);
		StudioPanel.Command(panel.Actions, "上移", () =>
		{
			Move(-1);
		});
		StudioPanel.Command(panel.Actions, "下移", () =>
		{
			Move(1);
		});
		StudioPanel.Command(panel.Actions, "移除", () =>
		{
			int selectedIndex = list.SelectedIndex;
			if (selectedIndex >= 0)
			{
				items.RemoveAt(selectedIndex);
				Refresh(selectedIndex);
			}
		});
		StudioPanel.Command(panel.Actions, "应用顺序", () =>
		{
			panel.Close(true);
		}, primary: true);
		if (await panel.ShowDialog<bool>(this))
		{
			KeypagePassives.Text = string.Join(",", items);
		}
		void Move(int delta)
		{
			int selectedIndex = list.SelectedIndex;
			int num = selectedIndex + delta;
			if (selectedIndex >= 0 && num >= 0 && num < items.Count)
			{
				List<string> list2 = items;
				int index = selectedIndex;
				List<string> list3 = items;
				int index2 = num;
				string value = items[num];
				string value2 = items[selectedIndex];
				list2[index] = value;
				list3[index2] = value2;
				Refresh(num);
			}
		}
		void Refresh(int index)
		{
			list.ItemsSource = items.Select((string id, int i) => $"{i + 1:00}     {id}").ToArray();
			list.SelectedIndex = Math.Min(index, items.Count - 1);
		}
	}

	private async void ChooseSkin_Click(object? sender, RoutedEventArgs e)
	{
		ModProject project = _project;
		if (project == null)
		{
			return;
		}
		try
		{
			StudioPanel panel = new StudioPanel("选择角色外观", "外观来自项目的 Resource/CharacterSkin 和已读取的原版核心书页。原版只列出标识。");
			List<(string Name, string Kind, string? File)> sources = new List<(string, string, string)>();
			string path = ModProjectService.ProjectPath(project, "Resource", "CharacterSkin");
			if (Directory.Exists(path))
			{
				foreach (string item2 in Directory.EnumerateDirectories(path))
				{
					string fileName = System.IO.Path.GetFileName(item2);
					string text = ModProjectService.ProjectPath(project, "Resource", "CharacterSkin", fileName, "ClothCustom", "Default.png");
					sources.Add((fileName, "Custom", File.Exists(text) ? text : null));
				}
			}
			if (_fromGame && _catalog != null)
			{
				foreach (string item3 in (from x in _catalog.Items
					where x.Kind == "核心书页" && (x.Origin == "" || x.Origin == "原版")
					select XElement.Parse(x.Xml).Element("CharacterSkin")?.Value).Distinct().Order())
				{
					if (!string.IsNullOrWhiteSpace(item3))
					{
						sources.Add((item3, "Lor", null));
					}
				}
			}
			TextBox search = panel.Field("按名称筛选");
			Image imageBox = new Image
			{
				Height = 270.0
			};
			ListBox list = new ListBox
			{
				Height = 300.0
			};
			Grid grid = new Grid
			{
				ColumnDefinitions = new ColumnDefinitions("*,*")
			};
			Grid.SetColumn(imageBox, 1);
			grid.Children.Add(list);
			grid.Children.Add(imageBox);
			panel.Body.Children.Add(grid);
			(string Name, string Kind, string? File)[] rows = sources.ToArray();
			list.SelectionChanged += (object? _, SelectionChangedEventArgs _) =>
			{
				Clear();
				int selectedIndex = list.SelectedIndex;
				if (selectedIndex >= 0)
				{
					panel.Status.Text = rows[selectedIndex].Name;
					string item = rows[selectedIndex].File;
					if (item != null)
					{
						try
						{
							using FileStream stream = File.OpenRead(item);
							imageBox.Source = Bitmap.DecodeToWidth(stream, 340);
						}
						catch (Exception ex2)
						{
							panel.Status.Text = ex2.Message;
						}
					}
				}
			};
			panel.Closed += (object? _, EventArgs _) =>
			{
				Clear();
			};
			search.TextChanged += (object? _, TextChangedEventArgs _) =>
			{
				Filter();
			};
			Filter();
			StudioPanel.Command(panel.Actions, "填入当前核心书页", () =>
			{
				if (list.SelectedIndex >= 0)
				{
					panel.Close(true);
				}
			}, primary: true);
			if (await panel.ShowDialog<bool>(this))
			{
				(string, string, string) tuple = rows[list.SelectedIndex];
				CharacterSkin.Text = tuple.Item1;
				SkinSource.Text = tuple.Item2;
			}
			void Clear()
			{
				(imageBox.Source as IDisposable)?.Dispose();
				imageBox.Source = null;
			}
			void Filter()
			{
				rows = sources.Where(((string Name, string Kind, string File) x) => x.Name.Contains(search.Text ?? "", StringComparison.OrdinalIgnoreCase)).ToArray();
				list.ItemsSource = rows.Select(((string Name, string Kind, string File) x) => ((x.Kind == "Lor") ? "原版" : "项目") + "   ·   " + x.Name).ToList();
				list.SelectedIndex = ((rows.Length == 0) ? (-1) : 0);
				if (rows.Length == 0)
				{
					panel.Status.Text = "未找到外观。可先在数据浏览器读取原版，或导入自定义外观。";
				}
			}
		}
		catch (Exception ex)
		{
			await ShowErrorAsync("读取外观失败", ex.Message);
		}
	}
}
