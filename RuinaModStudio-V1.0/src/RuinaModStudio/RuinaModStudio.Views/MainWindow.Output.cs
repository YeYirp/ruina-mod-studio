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
	private void RefreshOutput()
	{
		bool flag = ToggleOutput.IsVisible && _settings.OutputOpen;
		bool flag2 = flag && _settings.FloatingOutput && EnabledFeature("workspaces");
		FloatOutput.IsVisible = EnabledFeature("workspaces");
		FloatOutput.Content = (flag2 ? "停靠" : "浮动");
		OutputPane.IsVisible = flag && !flag2;
		OutputHistory.Height = (flag2 ? double.NaN : ((double)_settings.OutputHeight));
		if (!flag2)
		{
			Window outputWindow = _outputWindow;
			if (outputWindow != null)
			{
				_outputWindow = null;
				outputWindow.Close();
			}
		}
		if (flag2 && _outputWindow == null && !_dockClosed)
		{
			if (!IsVisible)
			{
				Avalonia.Threading.Dispatcher.UIThread.Post(() =>
				{
					if (IsVisible)
					{
						RefreshOutput();
					}
				});
				return;
			}
			OutputPane.Child = null;
			Window window = new Window
			{
				Title = "输出记录",
				Width = 760.0,
				Height = 350.0,
				MinWidth = 380.0,
				MinHeight = 160.0,
				Content = OutputBody
			};
			_outputWindow = window;
			window.Closed += (object? _, EventArgs _) =>
			{
				window.Content = null;
				OutputPane.Child = OutputBody;
				if (_outputWindow == window && !_dockClosed)
				{
					_outputWindow = null;
					_settings.OutputOpen = false;
					_settings.FloatingOutput = false;
					RememberDock();
				}
			};
			window.Show(this);
		}
		if (flag)
		{
			ShowOutput();
		}
	}

	private async Task ShowGlossary(Window owner, ModProject project, string target)
	{
		string source = project.DefaultLanguage;
		StudioPanel panel = new StudioPanel("术语与缺失检查", source + "   →   " + target + "    同一语言对共用术语。检查读取工程中的译文，按字面匹配，所有建议需人工核对。");
		TextBox terms = panel.Field("每行输入 原文=译文，留空时只检查缺失项。", "", "光芒=Light");
		terms.AcceptsReturn = true;
		terms.Height = 115.0;
		terms.MaxLength = 65536;
		ListBox list = new ListBox
		{
			Height = 140.0
		};
		SelectableTextBlock details = new SelectableTextBlock
		{
			TextWrapping = TextWrapping.Wrap
		};
		panel.Body.Children.Add(list);
		panel.Body.Children.Add(details);
		list.SelectionChanged += (object? _, SelectionChangedEventArgs _) =>
		{
			details.Text = ((list.SelectedItem is ModProjectService.TermIssue termIssue) ? $"原文    {termIssue.Source}\n现有译文    {termIssue.Previous}\n{termIssue.Note}" : "");
		};
		string previous = "";
		panel.Run("检查当前译文", Review, primary: true);
		panel.Run("保存术语库", () =>
		{
			string text = terms.Text ?? "";
			ModProjectService.SaveTerms(source, target, text, previous);
			previous = text;
			panel.Status.Text = "已保存到 RuinaData/Glossaries。";
			return Task.CompletedTask;
		});
		StudioPanel.Command(panel.Actions, "关闭", panel.Close);
		try
		{
			terms.Text = (previous = ModProjectService.LoadTerms(source, target));
			await Review();
			await panel.ShowDialog(owner);
		}
		catch (Exception ex)
		{
			StudioPanel studioPanel = new StudioPanel("无法检查译文", ex.Message, 550.0, 390.0);
			StudioPanel.Command(studioPanel.Actions, "关闭", studioPanel.Close);
			await studioPanel.ShowDialog(owner);
		}
		async Task Review()
		{
			string data = terms.Text ?? "";
			ModProjectService.TermIssue[] array = await Task.Run(() => _service.ReviewTerms(project, target, data));
			list.ItemsSource = array;
			list.SelectedIndex = ((array.Length == 0) ? (-1) : 0);
			panel.Status.Text = $"待核对 {array.Length} 项，其中缺少译文 {array.Count((ModProjectService.TermIssue x) => string.IsNullOrWhiteSpace(x.Previous))} 项。";
		}
	}

	private async Task Practice(Window owner)
	{
		StudioPanel studioPanel = new StudioPanel("拼点练习", "两颗进攻骰各掷一次，点数较高者获胜。修改上下限和威力，观察胜率随参数的变化。这里仅演示等概率的基础点数，不计被动、状态及特殊机制。", 630.0, 530.0);
		Grid row = new Grid
		{
			ColumnDefinitions = new ColumnDefinitions("*,*,*,*"),
			RowDefinitions = new RowDefinitions("Auto,Auto,Auto"),
			ColumnSpacing = 8.0,
			RowSpacing = 7.0
		};
		Add(StudioPanel.Note("下限"), 1, 0);
		Add(StudioPanel.Note("上限"), 2, 0);
		Add(StudioPanel.Note("威力"), 3, 0);
		Add(StudioPanel.Note("我方"), 0, 1);
		Add(StudioPanel.Note("对手"), 0, 2);
		List<NumericUpDown> inputs = new List<NumericUpDown>();
		int[] defaults = new int[6] { 2, 6, 0, 3, 5, 0 };
		for (int i = 0; i < 6; i++)
		{
			NumericUpDown numericUpDown = new NumericUpDown
			{
				Minimum = ((i % 3 != 2) ? 1 : 0),
				Maximum = 100m,
				Increment = 1m,
				FormatString = "0",
				Value = defaults[i]
			};
			Add(numericUpDown, 1 + i % 3, 1 + i / 3);
			inputs.Add(numericUpDown);
		}
		SelectableTextBlock result = new SelectableTextBlock
		{
			TextWrapping = TextWrapping.Wrap,
			FontSize = 17.0
		};
		studioPanel.Body.Children.Add(row);
		studioPanel.Body.Children.Add(result);
		foreach (NumericUpDown item in inputs)
		{
			item.ValueChanged += (object? _, NumericUpDownValueChangedEventArgs _) =>
			{
				Preview();
			};
		}
		Preview();
		StudioPanel.Command(studioPanel.Actions, "还原练习", () =>
		{
			for (int j = 0; j < inputs.Count; j++)
			{
				inputs[j].Value = defaults[j];
			}
		});
		StudioPanel.Command(studioPanel.Actions, "关闭", studioPanel.Close, primary: true);
		await studioPanel.ShowDialog(owner);
		void Add(Control control, int x, int y)
		{
			Grid.SetColumn(control, x);
			Grid.SetRow(control, y);
			row.Children.Add(control);
		}
		void Preview()
		{
			if (inputs.Any((NumericUpDown n) => !n.Value.HasValue || !(n.Value == (decimal?)decimal.Truncate(n.Value.Value))))
			{
				result.Text = "请输入整数。";
			}
			else
			{
				int[] array = inputs.Select((NumericUpDown n) => (int)n.Value.Value).ToArray();
				if (array[0] > array[1] || array[3] > array[4])
				{
					result.Text = "下限不能大于上限。";
				}
				else
				{
					int num = 0;
					int num2 = 0;
					int num3 = 0;
					for (int num4 = array[0]; num4 <= array[1]; num4++)
					{
						for (int num5 = array[3]; num5 <= array[4]; num5++)
						{
							int num6 = num4 + array[2] - num5 - array[5];
							num3++;
							if (num6 > 0)
							{
								num++;
							}
							if (num6 == 0)
							{
								num2++;
							}
						}
					}
					result.Text = $"共 {num3} 种掷骰组合\n我方胜 {(double)num / (double)num3:P1}    平局 {(double)num2 / (double)num3:P1}    对手胜 {(double)(num3 - num - num2) / (double)num3:P1}";
				}
			}
		}
	}

	private async Task<bool> AllowDelete(RecordKey key, bool draft = false)
	{
		if (_project == null)
		{
			return false;
		}
		string text = "";
		try
		{
			string[] array = _service.ReadGraph(_project).Impact(key).ToArray();
			if (array.Length != 0)
			{
				text = $"\n以下 {array.Length} 项仍会引用它或与它共用编号。\n" + string.Join("\n", array.Take(8)) + ((array.Length > 8) ? "\n…" : "");
			}
		}
		catch (Exception ex)
		{
			text = "\n无法完整检查引用。" + ex.Message;
		}
		bool flag = !_settings.ConfirmDeletes && text == "" && !draft && _service.HistoryEnabled;
		if (!flag)
		{
			flag = await ConfirmAsync("删除记录", $"删除 {key} 和对应的默认语言条目？其他记录不会自动更改。" + text);
		}
		return flag;
	}
}
