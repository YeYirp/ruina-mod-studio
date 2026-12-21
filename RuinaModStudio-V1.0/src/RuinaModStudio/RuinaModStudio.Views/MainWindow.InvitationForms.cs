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
	private static Grid Columns(string widths, params Control[] fields)
	{
		Grid grid = new Grid
		{
			ColumnDefinitions = new ColumnDefinitions(widths),
			ColumnSpacing = 8.0
		};
		for (int i = 0; i < fields.Length; i++)
		{
			Grid.SetColumn(fields[i], i);
			grid.Children.Add(fields[i]);
		}
		return grid;
	}

	private static StackPanel Labeled(string title, Control field)
	{
		return new StackPanel
		{
			Spacing = 4.0,
			Children = 
			{
				(Control)new TextBlock
				{
					Text = title,
					Classes = { "muted", "small" }
				},
				field
			}
		};
	}

	private static TextBlock Guidance(string value)
	{
		return new TextBlock
		{
			Text = value,
			TextWrapping = TextWrapping.Wrap,
			Classes = { "muted", "small" }
		};
	}

	private static TextBlock Subheading(string value)
	{
		return new TextBlock
		{
			Text = value,
			FontWeight = FontWeight.DemiBold,
			FontSize = 15.0,
			VerticalAlignment = VerticalAlignment.Center
		};
	}

	private static Button CommandButton(string label, Action click, bool enabled = true)
	{
		Button button = new Button();
		button.Content = label;
		button.IsEnabled = enabled;
		button.VerticalAlignment = VerticalAlignment.Bottom;
		button.Click += (object? _, RoutedEventArgs _) =>
		{
			click();
		};
		return button;
	}

	private TextBox EntryBox(string? value, Action<string> write, string? hint = null, bool multiline = false)
	{
		TextBox box = new TextBox
		{
			Text = (value ?? ""),
			PlaceholderText = hint,
			AcceptsReturn = multiline,
			MinHeight = (multiline ? 84 : 32),
			TextWrapping = (multiline ? TextWrapping.Wrap : TextWrapping.NoWrap)
		};
		box.PropertyChanged += (object? _, AvaloniaPropertyChangedEventArgs args) =>
		{
			if (!(args.Property != TextBox.TextProperty))
			{
				write(box.Text ?? "");
				RefreshInvitationSummary();
			}
		};
		return box;
	}

	private TextBox NodeBox(XElement node, bool multiline = false)
	{
		if (node.HasElements)
		{
			return new TextBox
			{
				Text = "含扩展节点，请用 XML 工作台编辑",
				IsReadOnly = true
			};
		}
		return EntryBox(node.Value, (string value) =>
		{
			SetLeaf(node, value);
		}, null, multiline);
	}

	private static void SetLeaf(XElement node, string value)
	{
		if (node.HasElements)
		{
			return;
		}
		XText[] array = node.Nodes().OfType<XText>().ToArray();
		if (array.Length == 0)
		{
			node.Add(new XText(value));
			return;
		}
		array[0].Value = value;
		foreach (XText item in array.Skip(1))
		{
			item.Remove();
		}
	}

	private Control Scalar(XElement node, string field, string title, string? hint = null)
	{
		XElement xElement = node.Element(field);
		if (xElement != null)
		{
			return Labeled(title, NodeBox(xElement));
		}
		return Labeled(title, EntryBox(null, (string value) =>
		{
			if (value.Length == 0)
			{
				node.Element(field)?.Remove();
			}
			else
			{
				node.SetElementValue(field, value);
			}
		}, hint));
	}

	private TextBox AttributeBox(XElement node, string key, string? hint = null)
	{
		return EntryBox((string?)node.Attribute(key), (string v) =>
		{
			node.SetAttributeValue(key, (v.Length == 0) ? null : v);
		}, hint);
	}

	private static ComboBox Options(string current, IEnumerable<(string Key, string Label)> choices, Action<string> apply)
	{
		List<EditorItem> list = choices.Select(((string Key, string Label) x) => new EditorItem(x.Key, x.Label)).ToList();
		if (list.All((EditorItem x) => x.Id != current))
		{
			list.Insert(0, new EditorItem(current, (current.Length > 0) ? current : "未设置"));
		}
		ComboBox combo = new ComboBox
		{
			ItemsSource = list,
			SelectedItem = list.First((EditorItem x) => x.Id == current),
			HorizontalAlignment = HorizontalAlignment.Stretch,
			MaxDropDownHeight = 290.0
		};
		combo.SelectionChanged += (object? _, SelectionChangedEventArgs _) =>
		{
			if (combo.SelectedItem is EditorItem editorItem && editorItem.Id != current)
			{
				current = editorItem.Id;
				apply(current);
			}
		};
		return combo;
	}

	private Control Choice(XElement node, string field, string title, params (string Key, string Label)[] options)
	{
		return Labeled(title, Options(node.Element(field)?.Value ?? "", options, (string value) =>
		{
			XElement xElement = node.Element(field);
			if (xElement == null || !xElement.HasElements)
			{
				node.SetElementValue(field, (value.Length == 0) ? null : value);
			}
			RefreshInvitationSummary();
		}));
	}

	private static XElement EnsureNode(XElement parent, string tag)
	{
		XElement xElement = parent.Element(tag);
		if (xElement != null)
		{
			return xElement;
		}
		XElement xElement2 = new XElement(tag);
		parent.Add(xElement2);
		return xElement2;
	}

	private Dictionary<string, string> ChoicesFor(string target)
	{
		if (_invitationChoices.TryGetValue(target, out Dictionary<string, string> value))
		{
			return value;
		}
		try
		{
			return _invitationChoices[target] = _service.InvitationChoices(_project, target);
		}
		catch (Exception ex)
		{
			SetStatus("无法读取候选项，可手动输入 ID。" + ex.Message);
			return _invitationChoices[target] = new Dictionary<string, string>();
		}
	}

	private Control ReferenceEditor(XElement node, string target, string label, bool allowPid = true)
	{
		TextBox id = NodeBox(node);
		TextBox pid = AttributeBox(node, "Pid", "本地留空");
		Dictionary<string, string> dictionary = ChoicesFor(target);
		ComboBox picker = new ComboBox
		{
			PlaceholderText = ((dictionary.Count == 0) ? "暂无本地记录" : "选择本地记录"),
			ItemsSource = dictionary.Select((KeyValuePair<string, string> x) => new EditorItem(x.Key, x.Key + "  ·  " + x.Value)).ToList(),
			HorizontalAlignment = HorizontalAlignment.Stretch,
			MaxDropDownHeight = 290.0,
			IsEnabled = (dictionary.Count != 0 && !node.HasElements)
		};
		bool updating = false;
		Sync();
		picker.SelectionChanged += (object? _, SelectionChangedEventArgs _) =>
		{
			if (!updating && picker.SelectedItem is EditorItem editorItem)
			{
				pid.Text = "";
				id.Text = editorItem.Id;
			}
		};
		id.PropertyChanged += (object? _, AvaloniaPropertyChangedEventArgs e) =>
		{
			if (e.Property == TextBox.TextProperty)
			{
				Sync();
			}
		};
		pid.PropertyChanged += (object? _, AvaloniaPropertyChangedEventArgs e) =>
		{
			if (e.Property == TextBox.TextProperty)
			{
				Sync();
			}
		};
		if (!allowPid)
		{
			return Columns("*,110", Labeled(label, picker), Labeled("ID", id));
		}
		return Columns("*,95,111", Labeled(label, picker), Labeled("ID", id), Labeled("来源 Pid", pid));
		void Sync()
		{
			updating = true;
			picker.SelectedItem = ((string.IsNullOrWhiteSpace(pid.Text) || pid.Text == _project?.Id) ? picker.Items.OfType<EditorItem>().FirstOrDefault((EditorItem i) => i.Id == id.Text) : null);
			updating = false;
		}
	}

	private StackPanel Rows(XElement parent, string tag, string title, Func<XElement> create, Func<XElement, int, Control> render, bool compact = false)
	{
		StackPanel stackPanel = new StackPanel
		{
			Spacing = 8.0
		};
		XElement[] nodes = parent.Elements(tag).ToArray();
		stackPanel.Children.Add(Columns("*,Auto", Subheading($"{title}  ·  {nodes.Length}"), CommandButton("＋ 添加" + title, () =>
		{
			Append(create());
		})));
		for (int num = 0; num < nodes.Length; num++)
		{
			int index = num;
			XElement item = nodes[index];
			StackPanel stackPanel2 = new StackPanel
			{
				Orientation = Orientation.Horizontal,
				Spacing = 3.0,
				VerticalAlignment = VerticalAlignment.Bottom
			};
			stackPanel2.Children.Add(CommandButton("↑", () =>
			{
				Move(-1);
			}, index > 0));
			stackPanel2.Children.Add(CommandButton("↓", () =>
			{
				Move(1);
			}, index + 1 < nodes.Length));
			bool flag;
			switch (tag)
			{
			case "Wave":
			case "Card":
			case "Unit":
			case "DropItem":
			case "BattleDialog":
				flag = true;
				break;
			default:
				flag = false;
				break;
			}
			if (flag)
			{
				stackPanel2.Children.Add(CommandButton("复制", () =>
				{
					XElement xElement = new XElement(item);
					if (tag == "BattleDialog")
					{
						xElement.SetAttributeValue("ID", NextDialogId(parent));
					}
					item.AddAfterSelf(xElement);
					RenderInvitation();
				}));
			}
			stackPanel2.Children.Add(CommandButton("移除", () =>
			{
				item.Remove();
				RenderInvitation();
			}));
			Control control = render(item, index);
			if (compact)
			{
				stackPanel.Children.Add(Columns("*,Auto", control, stackPanel2));
				continue;
			}
			StackPanel stackPanel3 = new StackPanel
			{
				Spacing = 9.0
			};
			stackPanel3.Children.Add(Columns("*,Auto", Subheading($"{title}  {num + 1}"), stackPanel2));
			stackPanel3.Children.Add(control);
			Border border = new Border
			{
				Child = stackPanel3,
				Padding = new Thickness(12.0),
				CornerRadius = new CornerRadius(9.0),
				BorderThickness = new Thickness(1.0)
			};
			border.Bind(Border.BorderBrushProperty, border.GetResourceObservable("PanelBorderBrush"));
			stackPanel.Children.Add(border);
			void Move(int direction)
			{
				XElement xElement = nodes[index + direction];
				item.Remove();
				if (direction < 0)
				{
					xElement.AddBeforeSelf(item);
				}
				else
				{
					xElement.AddAfterSelf(item);
				}
				RenderInvitation();
			}
		}
		return stackPanel;
		void Append(XElement fresh)
		{
			if (nodes.Length != 0)
			{
				nodes[^1].AddAfterSelf(fresh);
			}
			else
			{
				string text = tag;
				if ((text == "Unit" || text == "Book") ? true : false)
				{
					parent.AddFirst(fresh);
				}
				else
				{
					if (tag == "Wave")
					{
						XElement xElement = parent.Element("Name");
						if (xElement != null)
						{
							xElement.AddAfterSelf(fresh);
							goto IL_0095;
						}
					}
					parent.Add(fresh);
				}
			}
			goto IL_0095;
			IL_0095:
			RenderInvitation();
		}
	}

	private static string NextDialogId(XElement parent)
	{
		return NextNumber(from x in parent.Elements("BattleDialog")
			select ((string?)x.Attribute("ID")) ?? "", 0);
	}

	private Control ChapterChoice(XElement row)
	{
		return Choice(row, "Chapter", "章节", ("1", "传闻"), ("2", "都市怪谈"), ("3", "都市传说"), ("4", "都市恶疾"), ("5", "都市梦魇"), ("6", "都市之星"), ("7", "杂质"));
	}

	private Control Flag(XElement row, string field, string title)
	{
		return Choice(row, field, title, ("true", "是"), ("false", "否"));
	}

	private void RenderInvitation()
	{
		XElement row = _invitationDraft;
		if (row == null)
		{
			return;
		}
		Controls children = InvitationFields.Children;
		_waveUpdates.Clear();
		children.Clear();
		InvitationTable invitationTable = _invitationTable;
		TextBox id = AttributeBox(row, invitationTable.IdKey);
		id.Name = "ReceptionId";
		id.IsReadOnly = _invitationOriginal != null;
		StackPanel stackPanel = Labeled(invitationTable.Key switch
		{
			"Deck" => "敌方核心书页 ID", 
			"Dialog" => "核心书页 ID", 
			"CardDropTable" => "掉落书籍 ID", 
			"BookDesc" => "书页文本 ID", 
			_ => invitationTable.Label + " ID", 
		}, id);
		if (invitationTable.NamesKey != null)
		{
			TextBox textBox = EntryBox(_invitationName, (string value) =>
			{
				_invitationName = value;
			});
			textBox.Name = "ReceptionName";
			children.Add(Columns("126,*", stackPanel, Labeled(invitationTable.Label + "名称  ·  " + _project?.DefaultLanguage, textBox)));
		}
		else if (invitationTable.Key == "BookDesc")
		{
			children.Add(Columns("136,*", stackPanel, Scalar(row, "BookName", "书页名称")));
		}
		else
		{
			string key = invitationTable.Key;
			string text;
			if (key == "Deck")
			{
				text = "EquipPage_Enemy";
			}
			else
			{
				text = ((!(key == "Dialog")) ? "DropBook" : "EquipPage_Enemy");
			}
			string target = text;
			(string, string)[] choices = (from x in ChoicesFor(target)
				select (Key: x.Key, x.Key + "  ·  " + x.Value)).ToArray();
			ComboBox comboBox = Options(id.Text ?? "", choices, (string value) =>
			{
				id.Text = value;
			});
			comboBox.IsEnabled = !id.IsReadOnly;
			children.Add(Columns("136,*", stackPanel, Labeled("按名称选择关联项", comboBox)));
		}
		switch (invitationTable.Key)
		{
		case "Stage":
			RenderStage(row);
			break;
		case "EnemyUnit":
			RenderEnemy(row);
			break;
		case "Deck":
		case "CardDropTable":
			children.Add(Guidance((invitationTable.Key == "Deck") ? "每行一张书页，复制可增加同名书页。原版书页的来源填写 @origin。" : "同一编号的掉落书籍使用这张表。可直接选本地书页，或填写来源与编号。"));
			children.Add(Rows(row, "Card", "战斗书页", () => new XElement("Card"), (XElement card, int i) => ReferenceEditor(card, "CardInfo", $"第 {i + 1} 张"), compact: true));
			break;
		case "DropBook":
			children.Add(Columns("*,*,*", ChapterChoice(row), Scalar(row, "BookValue", "书籍价值"), Scalar(row, "BookIcon", "图标")));
			children.Add(Columns("*,*,*", Scalar(row, "TextId", "文本 ID"), Scalar(row, "DropNum", "掉落数量"), Scalar(row, "EquipProb", "核心书页权重")));
			children.Add(Rows(row, "DropItem", "奖励", () => new XElement("DropItem", new XAttribute("Type", "Equip")), (XElement drop, int _) => Columns("126,*", Labeled("类型", Options(((string?)drop.Attribute("Type")) ?? "", new _003C_003Ez__ReadOnlyArray<(string, string)>(new (string, string)[2]
			{
				("Equip", "核心书页"),
				("Card", "战斗书页")
			}), (string value) =>
			{
				drop.SetAttributeValue("Type", value);
				RenderInvitation();
			})), ReferenceEditor(drop, ((string?)drop.Attribute("Type") == "Equip") ? "EquipPage_Librarian" : "CardInfo", "选择奖励"))));
			break;
		case "Dialog":
			children.Add(Guidance("敌方台词按核心书页 ID 读取。不同来宾共用一本核心时也共用台词。要独立发言，分别复制敌方核心和同编号牌组，再关联不同的台词组。每个时机可添加多句。"));
			children.Add(Rows(row, "Type", "触发时机", () =>
			{
				(string, string) tuple = DialogEvents.FirstOrDefault(((string Key, string Label) x) => !row.Elements("Type").Any((XElement t) => (string?)t.Attribute("ID") == x.Key));
				return new XElement("Type", new XAttribute("ID", tuple.Item1 ?? ""), new XElement("BattleDialog", new XAttribute("ID", 0)));
			}, (XElement group, int _) => new StackPanel
			{
				Spacing = 8.0,
				Children = 
				{
					(Control)Options(((string?)group.Attribute("ID")) ?? "", DialogEvents, (string value) =>
					{
						group.SetAttributeValue("ID", value);
						RefreshInvitationSummary();
					}),
					(Control)Rows(group, "BattleDialog", "台词", () => new XElement("BattleDialog", new XAttribute("ID", NextDialogId(group))), (XElement line, int num) => Columns("80,*", Labeled("台词 ID", AttributeBox(line, "ID")), Labeled("内容", NodeBox(line, multiline: true))), compact: true)
				}
			}));
			break;
		case "BookDesc":
			children.Add(Guidance("编辑 BookStory.xml 中的原始故事。译文可在对应语言的 Books 目录查看。"));
			children.Add(ChildRows(row, "TextList", "Desc", "故事段落", () => new XElement("Desc"), (XElement p, int _) => NodeBox(p, multiline: true)));
			break;
		}
		RefreshInvitationSummary();
	}

	private Control ChildRows(XElement row, string group, string tag, string label, Func<XElement> create, Func<XElement, int, Control> render)
	{
		XElement xElement = row.Element(group);
		if (xElement != null)
		{
			return Rows(xElement, tag, label, create, render);
		}
		return CommandButton("＋ 添加" + label, () =>
		{
			row.Add(new XElement(group, create()));
			RenderInvitation();
		});
	}

	private void RenderStage(XElement row)
	{
		Controls children = InvitationFields.Children;
		XElement xElement = row.Element("Invitation");
		XElement xElement2 = row.Element("Condition");
		string text = ((string?)xElement?.Attribute("Combine")) ?? "";
		children.Add(Columns("*,*,*,*", ChapterChoice(row), Scalar(row, "FloorNum", "可用楼层"), (xElement2 == null) ? Labeled("等级条件", EntryBox(null, (string value) =>
		{
			EnsureNode(row, "Condition").SetElementValue("Level", value);
		})) : Scalar(xElement2, "Level", "等级条件"), Labeled("邀请方式", Options(text, new _003C_003Ez__ReadOnlyArray<(string, string)>(new (string, string)[3]
		{
			("BookValue", "书籍价值"),
			("BookRecipe", "指定书籍"),
			("BookSpecial", "特殊邀请")
		}), (string v) =>
		{
			XElement xElement3 = EnsureNode(row, "Invitation");
			xElement3.SetAttributeValue("Combine", v);
			if (v == "BookValue")
			{
				if (!int.TryParse(xElement3.Element("Num")?.Value, out var result) || result == 0)
				{
					xElement3.SetElementValue("Num", 1);
				}
				if (xElement3.Element("Value") == null)
				{
					xElement3.SetElementValue("Value", 6);
				}
			}
			RenderInvitation();
		}))));
		if (text == "BookValue")
		{
			children.Add(Columns("*,*", Scalar(xElement, "Value", "所需价值"), Scalar(xElement, "Num", "所需数量  ·  1 至 3")));
		}
		if (text == "BookRecipe")
		{
			children.Add(Rows(xElement, "Book", "指定书籍", () => new XElement("Book"), (XElement book, int i) => ReferenceEditor(book, "DropBook", $"第 {i + 1} 本"), compact: true));
		}
		children.Add(Rows(row, "Wave", "波次", InvitationTable.NewWave, (XElement wave, int _) => new StackPanel
		{
			Spacing = 9.0,
			Children = 
			{
				(Control)WaveFields(wave),
				FormationView(wave),
				(Control)Rows(wave, "Unit", "敌人", () => new XElement("Unit"), (XElement enemy, int i) => ReferenceEditor(enemy, "EnemyUnit", $"位置 {i + 1}", allowPid: false), compact: true)
			}
		}));
		children.Add(ChildRows(row, "Condition", "Stage", "前置接待", () => new XElement("Stage"), (XElement s, int _) => ReferenceEditor(s, "Stage", "前置接待")));
		children.Add(Columns("*,*,*", Scalar(row, "StageType", "关卡类型"), Scalar(row, "StoryType", "剧情类型"), Flag(row, "IsChapterLast", "章节末尾")));
		children.Add(Rows(row, "MapInfo", "地图", () => new XElement("MapInfo"), (XElement map, int _) => NodeBox(map), compact: true));
		children.Add(Rows(row, "Story", "剧情", () => new XElement("Story", new XAttribute("Condition", row.Elements("Story").Any((XElement n) => (string?)n.Attribute("Condition") == "Start") ? "End" : "Start")), (XElement story, int _) => Columns("135,*", Labeled("播放条件", Options(((string?)story.Attribute("Condition")) ?? "", new _003C_003Ez__ReadOnlyArray<(string, string)>(new (string, string)[2]
		{
			("Start", "战前"),
			("End", "战后")
		}), (string v) =>
		{
			story.SetAttributeValue("Condition", v);
			RefreshInvitationSummary();
		})), Labeled("剧情文件", NodeBox(story))), compact: true));
	}

	private Grid WaveFields(XElement wave)
	{
		List<Control> list = new List<Control>();
		list.Add(Scalar(wave, "AvailableUnit", "可用司书"));
		list.Add(Scalar(wave, "Formation", "阵型编号"));
		list.Add(Choice(wave, "FormationType", "排列", ("Default", "默认"), ("AscendingOrder", "升序")));
		List<Control> list2 = list;
		if (EnabledFeature("scripts"))
		{
			list2.Add(Scalar(wave, "ManagerScript", "管理脚本"));
		}
		return Columns((list2.Count == 4) ? "*,*,1.45*,1.5*" : "*,*,1.45*", list2.ToArray());
	}

	private void RenderEnemy(XElement row)
	{
		Controls children = InvitationFields.Children;
		XElement xElement = row.Element("BookId");
		if (xElement != null)
		{
			children.Add(ReferenceEditor(xElement, "EquipPage_Enemy", "敌方核心书页", allowPid: false));
		}
		else
		{
			children.Add(Scalar(row, "BookId", "敌方核心书页 ID"));
		}
		children.Add(Columns("*,*,*,*", Choice(row, "FaceType", "外观", ("Skin", "皮肤"), ("Random", "随机")), Choice(row, "Gender", "性别", ("F", "女"), ("M", "男")), Scalar(row, "MinHeight", "身高下限"), Scalar(row, "MaxHeight", "身高上限")));
		children.Add(Columns("*,*,*,*", Scalar(row, "NameID", "名称 ID"), Scalar(row, "BodyId", "身体 ID"), Flag(row, "Retreat", "可撤退"), Flag(row, "Unknown", "隐藏身份")));
		Control control = Scalar(row, "Exp", "经验");
		Control control2 = Scalar(row, "DropBonus", "额外掉落");
		children.Add(EnabledFeature("scripts") ? Columns("*,*,2*", control, control2, Scalar(row, "AiScript", "AI 脚本")) : Columns("*,*", control, control2));
		children.Add(Rows(row, "DropTable", "掉落等级", () => new XElement("DropTable", new XAttribute("Level", NextNumber(from t in row.Elements("DropTable")
			select ((string?)t.Attribute("Level")) ?? "", 0))), (XElement table, int _) => new StackPanel
		{
			Spacing = 8.0,
			Children = 
			{
				(Control)Labeled("情感等级", AttributeBox(table, "Level")),
				(Control)Rows(table, "DropItem", "掉落书籍", () => new XElement("DropItem", new XAttribute("Prob", 1)), (XElement drop, int num) => Columns("*,86", ReferenceEditor(drop, "DropBook", "书籍", allowPid: false), Labeled("权重", AttributeBox(drop, "Prob"))), compact: true)
			}
		}));
	}
}
