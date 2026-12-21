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
	private void RecognizeCode_Click(object? sender, RoutedEventArgs e)
	{
		if (EnabledFeature("recognizeCode") && EnabledFeature("code"))
		{
			TemplateReview.Recognized recognized = TemplateReview.Recognize(CodePreviewEditor.Text);
			if ((object)recognized == null)
			{
				SetStatus("与六种内置模板均不完全一致，已保留原文和参数。");
				return;
			}
			SelectCombo(CodeTemplate, recognized.Kind);
			CodeClassName.Text = recognized.Suffix;
			CodeValue.Value = recognized.Value;
			SelectCombo(CodeDiceType, recognized.Dice);
			SetStatus("已回填模板参数，源码保持原样。");
		}
	}

	private bool AllowField(string key)
	{
		return key switch
		{
			"Script" => EnabledFeature("scripts"), 
			"DiceRows" => EnabledFeature("diceText"), 
			"Code" => false, 
			_ => true, 
		};
	}

	private async void TemplateOptions_Click(object? sender, RoutedEventArgs e)
	{
		if (!EnabledFeature("templateTools"))
		{
			return;
		}
		UserTemplate item = _selectedTemplate;
		if (item == null)
		{
			SetStatus("请先选中一个模板。");
			return;
		}
		StudioPanel panel = new StudioPanel(item.Name, "勾选常改的字段，以后每次复用时都能单独填写。模板原值保持不变。");
		CheckBox star = new CheckBox
		{
			Content = "收藏模板",
			IsChecked = item.Favorite
		};
		panel.Body.Children.Add(star);
		TextBox tags = panel.Field("标签    ·    用逗号分隔", string.Join("，", item.Tags));
		List<CheckBox> boxes = new List<CheckBox>();
		foreach (string item3 in item.Fields.Keys.Where(AllowField))
		{
			CheckBox item2 = new CheckBox
			{
				Content = FieldLabel(item3),
				Tag = item3,
				IsChecked = item.Parameters.Contains(item3)
			};
			panel.Body.Children.Add(item2);
			boxes.Add(item2);
		}
		StudioPanel.Command(panel.Actions, "保存", () =>
		{
			try
			{
				string[] parameters = (from x in boxes
					where x.IsChecked == true
					select (string)x.Tag).Concat(item.Parameters.Where((string key) => !AllowField(key))).ToArray();
				_templateService.SaveMetadata(item, star.IsChecked == true, (tags.Text ?? "").Split(new char[2] { ',', '，' }, StringSplitOptions.RemoveEmptyEntries | StringSplitOptions.TrimEntries), parameters);
				panel.Close(true);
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
		if (await panel.ShowDialog<bool>(this))
		{
			RefreshTemplates();
		}
	}

	private static string FieldLabel(string key)
	{
		return key switch
		{
			"Id" => "编号", 
			"Name" => "名称", 
			"ClassName" => "类名后缀", 
			"Cost" => "费用", 
			"Chapter" => "章节", 
			"Range" => "射程", 
			"Rarity" => "稀有度", 
			"Script" => "效果脚本", 
			"Artwork" => "插图", 
			"DiceRows" => "骰子", 
			"Break" => "混乱抗性", 
			"HP" => "体力", 
			"Description" => "描述", 
			"Passives" => "被动", 
			"Value" => "数值", 
			"Priority" => "优先度", 
			"BookIcon" => "图标", 
			"CharacterSkin" => "外观", 
			"AddedDraw" => "额外抽牌", 
			"StartLight" => "初始光芒", 
			"MaxLight" => "最大光芒", 
			"SpeedMin" => "最低速度", 
			"SpeedMax" => "最高速度", 
			"SpeedDice" => "速度骰数量", 
			"OnlyPage" => "唯一", 
			"ExhaustOnUse" => "使用后销毁", 
			"DiceType" => "骰子类型", 
			_ => key, 
		};
	}

	private async Task<Dictionary<string, string>?> ReviewTemplate(UserTemplate item)
	{
		StudioPanel panel = new StudioPanel("复用模板", item.Name + "   ·   只填入编辑器草稿。代码模板的参数需要手动重新生成才能改变源码。");
		Dictionary<string, string> fields = new Dictionary<string, string>(item.Fields, StringComparer.OrdinalIgnoreCase);
		Dictionary<string, TextBox> inputs = item.Parameters.Where(AllowField).ToDictionary((string key) => key, (string key) => panel.Field(FieldLabel(key), fields[key]));
		TextBlock report = StudioPanel.Note("");
		panel.Body.Children.Add(report);
		bool approved = false;
		Check();
		foreach (TextBox value in inputs.Values)
		{
			value.TextChanged += (object? _, TextChangedEventArgs _) =>
			{
				approved = false;
				report.Text = "参数已更改，请重新检查。";
			};
		}
		StudioPanel.Command(panel.Actions, "填入草稿", () =>
		{
			try
			{
				if (!approved)
				{
					Check();
					panel.Status.Text = "已更新检查结果，请核对后再次确认。";
				}
				else
				{
					panel.Close(fields);
				}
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
		return await panel.ShowDialog<Dictionary<string, string>>(this);
		void Check()
		{
			foreach (var (key, textBox2) in inputs)
			{
				fields[key] = textBox2.Text ?? "";
			}
			string[] array = TemplateReview.Inspect(_project, item.Category, fields).ToArray();
			report.Text = ((array.Length == 0) ? "未发现插图或规则引用提示。写入后仍需检查工程。" : string.Join("\n", array));
			approved = true;
		}
	}
}
