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
	private VisualRule CurrentRule()
	{
		string script = RuleName.Text?.Trim() ?? "";
		int selectedIndex = RuleTrigger.SelectedIndex;
		int hpBelow = (int)RuleHp.Value.GetValueOrDefault();
		int selectedIndex2 = RuleTrigger.SelectedIndex;
		bool flag = (((uint)(selectedIndex2 - 5) <= 1u || selectedIndex2 == 9) ? true : false);
		return new VisualRule(script, selectedIndex, hpBelow, (!flag) ? ((int)RuleLimit.Value.GetValueOrDefault()) : 0, (int)RuleStrength.Value.GetValueOrDefault(), (int)RuleHeal.Value.GetValueOrDefault(), (int)RuleDraw.Value.GetValueOrDefault(), (int)RuleLight.Value.GetValueOrDefault(), _ruleFlow, null, (int)(RuleChance.Value ?? 100m), RuleTarget.SelectedIndex)
		{
			Extra = _ruleExtra
		};
	}

	private void ConnectRules()
	{
		RuleTarget.ItemsSource = FlowNode.Targets;
		RuleTarget.SelectionChanged += (object? _, SelectionChangedEventArgs _) =>
		{
			ReviewRule();
		};
		RuleTrigger.ItemsSource = VisualRule.Labels;
		RuleTrigger.SelectionChanged += (object? _, SelectionChangedEventArgs _) =>
		{
			ReviewRule();
		};
		RuleName.PropertyChanged += (object? _, AvaloniaPropertyChangedEventArgs e) =>
		{
			if (e.Property == TextBox.TextProperty)
			{
				ReviewRule();
			}
		};
		NumericUpDown[] array = new NumericUpDown[7] { RuleChance, RuleHp, RuleLimit, RuleStrength, RuleHeal, RuleDraw, RuleLight };
		for (int num = 0; num < array.Length; num++)
		{
			array[num].ValueChanged += (object? _, NumericUpDownValueChangedEventArgs _) =>
			{
				ReviewRule();
			};
		}
	}

	private void ReviewRule()
	{
		if (_ruleLoading)
		{
			return;
		}
		VisualRule visualRule = CurrentRule();
		RuleLimit.IsEnabled = !visualRule.Transient;
		_ruleDirty = _ruleBaseline != null && _ruleBaseline != visualRule;
		QueueDraftStatus();
		RuleDescription.IsVisible = EnabledFeature("liveReview");
		if (RuleDescription.IsVisible)
		{
			try
			{
				RuleDescription.Text = visualRule.Describe();
			}
			catch (InvalidDataException ex)
			{
				RuleDescription.Text = ex.Message;
			}
		}
		else
		{
			RuleDescription.Text = "";
		}
		RuleOutput.Text = "";
		RuleApply.IsVisible = EnabledFeature(visualRule.Transient ? "cards" : "passives");
		Button ruleApply = RuleApply;
		string content;
		if (visualRule.IsDice)
		{
			content = "填入当前书页的骰子";
		}
		else
		{
			content = (visualRule.IsPage ? "填入当前战斗书页" : "填入当前被动");
		}
		ruleApply.Content = content;
	}

	private void SetRule(VisualRule? item)
	{
		_ruleLoading = true;
		VisualRule visualRule = item ?? new VisualRule("LastStand", 0, 50, 2, 2, 3, 0, 0);
		RuleName.Text = visualRule.Script;
		RuleTrigger.SelectedIndex = visualRule.Trigger;
		RuleHp.Value = visualRule.HpBelow;
		RuleLimit.Value = visualRule.Limit;
		RuleStrength.Value = visualRule.Strength;
		RuleHeal.Value = visualRule.Heal;
		RuleDraw.Value = visualRule.Draw;
		RuleLight.Value = visualRule.Light;
		RuleChance.Value = visualRule.Chance;
		RuleTarget.SelectedIndex = visualRule.Target;
		_ruleExtra = visualRule.Extra;
		_ruleFlow = visualRule.Flow;
		_ruleBaseline = visualRule;
		_ruleLoading = false;
		ReviewRule();
	}

	private void RefreshRuleLinks()
	{
		if (_ruleDirty || _project == null || !EnabledFeature("rules") || _rulesFile == null)
		{
			return;
		}
		string script = _ruleBaseline?.Script;
		string? rulesFile = _rulesFile;
		ReadRuleList();
		if (!(rulesFile == _rulesFile))
		{
			VisualRule visualRule = _rules.FirstOrDefault((VisualRule r) => r.Script == script);
			SetRule(visualRule);
			if (visualRule != null)
			{
				RuleSaved.SelectedItem = visualRule.Script;
			}
			RuleOutput.Text = "规则文件已变化，请核对关联并重新编译全部规则。";
		}
	}

	private void ReadRuleList()
	{
		_rules = new List<VisualRule>();
		_statusRules = new List<VisualRule>();
		_rulesFile = null;
		RuleSaved.ItemsSource = null;
		if (_project == null || !EnabledFeature("rules"))
		{
			return;
		}
		try
		{
			List<VisualRule> source = ModProjectService.ReadRules(_project, out _rulesFile);
			_rules = source.Where((VisualRule r) => r.Status == null).ToList();
			_statusRules = source.Where((VisualRule r) => r.Status != null).ToList();
			RuleSaved.ItemsSource = _rules.Select((VisualRule x) => x.Script).ToList();
			RuleSaved.SelectedIndex = ((_rules.Count <= 0) ? (-1) : 0);
		}
		catch (Exception ex)
		{
			SetStatus("规则文件读取失败。" + ex.Message);
		}
	}

	private async void RuleAction_Click(object? sender, RoutedEventArgs e)
	{
		await RuleActionFromUiAsync(sender, e);
	}

	private async Task RuleActionFromUiAsync(object? sender, RoutedEventArgs e)
	{
		string cmd = ((sender as Button)?.Tag as string) ?? "saveRule";
		try
		{
			string text = cmd;
			bool flag;
			if ((text == "newRule" || text == "loadRule") ? true : false)
			{
				flag = _ruleDirty;
				if (flag)
				{
					flag = !(await ConfirmAsync("规则未保存", "放弃本次更改并切换规则？", "切换"));
				}
				if (!flag)
				{
					if (cmd == "newRule")
					{
						SetRule(null);
					}
					else if (RuleSaved.SelectedIndex >= 0)
					{
						SetRule(_rules[RuleSaved.SelectedIndex]);
					}
				}
				return;
			}
			VisualRule rule = CurrentRule();
			if (cmd == "simulate")
			{
				RuleOutput.Text = new RuleSimulation(rule, _statusRules, SimulationInput()).Trace();
				return;
			}
			if (_project == null)
			{
				SetStatus("请先创建或打开项目。");
				return;
			}
			if (cmd == "compileRules")
			{
				if (_ruleDirty)
				{
					throw new InvalidOperationException("先保存当前规则，然后编译。");
				}
				text = GameCatalog.Locate(_settings.GameDirectory);
				if (text == null)
				{
					text = await PickFolderAsync("选择游戏安装目录");
				}
				string game = text;
				if (game == null)
				{
					return;
				}
				ModProject project = _project;
				List<VisualRule> rules = ModProjectService.ReadRules(project, out string saved);
				if (rules.Any((VisualRule r) => r.HasCode))
				{
					if (!ActiveFeature("ruleCodeNode"))
					{
						throw new InvalidOperationException("规则包含手写代码，需先启用手写代码节点。");
					}
					if (!(await ConfirmAsync("规则包含手写代码", "这会将自定义 C# 节点编入游戏插件。请仅编译已审阅并信任的代码。", "继续编译")))
					{
						return;
					}
				}
				string dllName = ModProjectService.RuleAssemblyName(project);
				string file = ModProjectService.ProjectPath(project, "Assemblies", dllName);
				if (rules.Count == 0 && (saved == null || !File.Exists(file)))
				{
					throw new InvalidOperationException("尚无已保存的效果规则。");
				}
				Action<byte[]> publish = ModProjectService.PrepareRuleBuild(project, saved);
				string message = ((rules.Count == 0) ? ("规则与状态已清空。将备份 " + dllName + " 并生成不包含任何效果的 DLL，以停用旧效果。") : ("将更新 " + dllName + "，原版本会保留在工程备份中。"));
				flag = File.Exists(file);
				if (flag)
				{
					flag = !(await ConfirmAsync("替换规则程序集", message, "备份并更新"));
				}
				if (flag)
				{
					return;
				}
				SetBusy(busy: true);
				try
				{
					byte[] bytes = await VisualCompiler.Compile(game, dllName, rules);
					if (project != _project || _ruleDirty || (rules.Any((VisualRule r) => r.HasCode) && !ActiveFeature("ruleCodeNode")))
					{
						throw new IOException("工程、草稿或手写节点权限已变化，请重新核对。");
					}
					await Task.Run(() =>
					{
						publish(bytes);
					});
					RuleOutput.Text = $"已编译 {rules.Count} 条规则\n{file}\n请在游戏内验证效果。";
					InvalidateChecks();
					return;
				}
				finally
				{
					SetBusy(busy: false);
				}
			}
			rule.Validate();
			VisualRule match = _rules.FirstOrDefault((VisualRule x) => string.Equals(x.Script, rule.Script, StringComparison.OrdinalIgnoreCase));
			if (cmd == "linkRule")
			{
				if (match != rule)
				{
					throw new InvalidOperationException("请先保存规则。");
				}
				if (rule.IsDice)
				{
					await LinkRuleDie(rule);
					return;
				}
				TextBox field = (rule.IsPage ? CardScript : PassiveScript);
				flag = !string.IsNullOrWhiteSpace(field.Text) && field.Text != rule.Script;
				if (flag)
				{
					flag = !(await ConfirmAsync("替换效果", "将替换当前草稿的脚本关联。继续吗？", "填入"));
				}
				if (!flag)
				{
					field.Text = rule.Script;
					if (ActiveFeature("autoDescription") && !rule.IsPage && string.IsNullOrWhiteSpace(PassiveDescription.Text))
					{
						PassiveDescription.Text = rule.Describe();
					}
					ShowPage(rule.IsPage ? "cards" : "passives");
					SetStatus("已应用规则。请保存表单，并在打包前编译全部规则。");
				}
				return;
			}
			flag = match != null && match != rule;
			if (flag)
			{
				flag = !(await ConfirmAsync("更新已有规则", "将更新所有引用 " + match.Script + " 的效果。", "更新"));
			}
			if (!flag)
			{
				List<VisualRule> list = _rules.Where((VisualRule x) => x != match).Append(rule).ToList();
				ModProjectService service = _service;
				ModProject? project2 = _project;
				List<VisualRule> statusRules = _statusRules;
				int num = 0;
				VisualRule[] array = new VisualRule[list.Count + statusRules.Count];
				Span<VisualRule> span = CollectionsMarshal.AsSpan(list);
				span.CopyTo(new Span<VisualRule>(array).Slice(num, span.Length));
				num += span.Length;
				Span<VisualRule> span2 = CollectionsMarshal.AsSpan(statusRules);
				span2.CopyTo(new Span<VisualRule>(array).Slice(num, span2.Length));
				_ = num + span2.Length;
				service.SaveRules(project2, new _003C_003Ez__ReadOnlyArray<VisualRule>(array), _rulesFile);
				ReadRuleList();
				RuleSaved.SelectedItem = rule.Script;
				SetRule(rule);
				AfterDataChange();
				RuleOutput.Text = "已保存可视化规则。修改后请编译全部规则。";
			}
		}
		catch (Exception ex)
		{
			RuleOutput.Text = ex.Message;
		}
	}

	private void RefreshRuleFeatures()
	{
		RuleParams.IsVisible = EnabledFeature("ruleParams");
		RuleSamples.IsVisible = EnabledFeature("ruleSamples");
		RuleSentence.IsVisible = EnabledFeature("ruleSentence");
		RuleStatuses.IsVisible = EnabledFeature("ruleStatuses");
		RuleApi.IsVisible = EnabledFeature("ruleApi");
		RuleBlueprint.IsVisible = EnabledFeature("blueprint");
		RuleDebug.IsVisible = EnabledFeature("simulation") && EnabledFeature("ruleDebug");
	}

	private static NumericUpDown FlowNumber(int n, int max = 100, int min = 0)
	{
		return new NumericUpDown
		{
			Minimum = min,
			Maximum = max,
			Value = n,
			Width = 105.0,
			FormatString = "0"
		};
	}

	private static int Num(NumericUpDown control)
	{
		return (int)(control.Value ?? control.Minimum);
	}

	private static ComboBox FlowPicker(IEnumerable<string> labels, int i, int width = 180)
	{
		return new ComboBox
		{
			ItemsSource = labels.ToArray(),
			SelectedIndex = i,
			Width = width
		};
	}

	private static void FlowField(Panel row, string title, Control field)
	{
		row.Children.Add(new StackPanel
		{
			Spacing = 4.0,
			Margin = new Thickness(0.0, 0.0, 10.0, 8.0),
			Children = 
			{
				(Control)StudioPanel.Note(title),
				field
			}
		});
	}

	private async Task LinkRuleDie(VisualRule rule)
	{
		List<string[]> rows = DiceRowCodec.Parse(DiceRows.Text ?? "");
		if (rows.Count == 0)
		{
			throw new InvalidOperationException("请先在战斗书页添加骰子。");
		}
		StudioPanel panel = new StudioPanel("选择骰子", "将更新当前书页草稿中所选骰子的效果。原有的动作脚本和其他文字保持不变。", 570.0, 420.0);
		ComboBox picker = FlowPicker(rows.Select((string[] r, int i) => $"第 {i + 1} 颗\u3000{r[0]}～{r[1]}\u3000{r[3]}\u3000" + ((r.Length > 6 && r[6].Length > 0) ? "已有脚本" : "空")), 0, 350);
		panel.Body.Children.Add(picker);
		StudioPanel.Command(panel.Actions, "填入并替换效果", () =>
		{
			string[] array = rows[picker.SelectedIndex].Concat(Enumerable.Repeat("", 9)).Take(9).ToArray();
			array[6] = rule.Script;
			if (array[7].Length == 0)
			{
				array[7] = rule.Describe();
			}
			rows[picker.SelectedIndex] = array;
			DiceRows.Text = DiceRowCodec.Format(rows);
			panel.Close();
			ShowPage("cards");
			SetStatus("骰子已更新。请保存书页，再编译全部规则。");
		}, primary: true);
		StudioPanel.Command(panel.Actions, "取消", panel.Close);
		await panel.ShowDialog(this);
	}

	private async void RuleSamples_Click(object? sender, RoutedEventArgs e)
	{
		bool flag = _ruleDirty;
		if (flag)
		{
			flag = !(await ConfirmAsync("规则未保存", "载入预设会放弃当前草稿。继续？", "载入"));
		}
		StudioPanel panel;
		if (!flag)
		{
			panel = new StudioPanel("规则预设", "选择后载入为草稿，再修改参数、积木或节点。保存前可更改效果标识。", 620.0, 530.0);
			Sample("濒危反击", new VisualRule("LastStand", 0, 50, 2, 2, 3, 0, 0));
			Sample("使用书页补给", new VisualRule("Resupply", 5, 0, 0, 0, 0, 1, 1));
			Sample("命中时施加烧伤", new VisualRule("Ignite", 6, 0, 0, 0, 0, 0, 0, JsonSerializer.Serialize(new FlowNode[1]
			{
				new FlowNode(16, 3)
			}), null, 100, 1));
			Sample("投掷前强化", new VisualRule("Power", 9, 0, 0, 0, 0, 0, 0, JsonSerializer.Serialize(new FlowNode[1]
			{
				new FlowNode(36, 1)
			})));
			if (EnabledFeature("ruleMechanics"))
			{
				Sample("二阶段 · 低体力觉醒", new VisualRule("Awaken", 3, 0, 0, 0, 0, 0, 0, JsonSerializer.Serialize(new FlowNode[1]
				{
					new FlowNode(3, 1, new FlowNode[1]
					{
						new FlowNode(0, 50, new FlowNode[3]
						{
							new FlowNode(6, 2),
							new FlowNode(10, 3),
							new FlowNode(25, 1)
						})
					}, new FlowNode[1]
					{
						new FlowNode(8, 1)
					})
				})));
			}
			StudioPanel.Command(panel.Actions, "取消", panel.Close);
			await panel.ShowDialog(this);
		}
		void Sample(string title, VisualRule rule)
		{
			StudioPanel.Command(panel.Body, title, () =>
			{
				VisualRule ruleBaseline = _ruleBaseline;
				SetRule(rule);
				_ruleBaseline = ruleBaseline;
				ReviewRule();
				panel.Close();
			});
			panel.Body.Children.Add(StudioPanel.Note(rule.Describe()));
		}
	}

	private async void RuleSentence_Click(object? sender, RoutedEventArgs e)
	{
		StudioPanel panel = new StudioPanel("中文句式", "修改高亮字段生成描述。体力、次数或效果数值为 0 时忽略该项。嵌套条件与积木、画布共用。", 790.0, 540.0);
		VisualRule rule = CurrentRule();
		ComboBox trigger = FlowPicker(VisualRule.Labels, rule.Trigger);
		ComboBox target = FlowPicker(FlowNode.Targets, rule.Target);
		NumericUpDown hp = FlowNumber(rule.HpBelow);
		NumericUpDown chance = FlowNumber(rule.Chance);
		NumericUpDown limit = FlowNumber(rule.Limit, 99);
		NumericUpDown power = FlowNumber(rule.Strength, 99);
		NumericUpDown heal = FlowNumber(rule.Heal, 99);
		NumericUpDown draw = FlowNumber(rule.Draw, 99);
		NumericUpDown light = FlowNumber(rule.Light, 99);
		WrapPanel wrapPanel = new WrapPanel();
		panel.Body.Children.Add(wrapPanel);
		(string, Control)[] array = new (string, Control)[9]
		{
			("当", trigger),
			("且自身体力低于 %", hp),
			("以此概率 %", chance),
			("对", target),
			("施加强壮", power),
			("恢复体力", heal),
			("抽取书页", draw),
			("恢复光芒", light),
			("每幕最多触发", limit)
		};
		for (int i = 0; i < array.Length; i++)
		{
			var (title, field) = array[i];
			FlowField(wrapPanel, title, field);
		}
		TextBlock output = new TextBlock
		{
			TextWrapping = TextWrapping.Wrap,
			FontSize = 16.0
		};
		panel.Body.Children.Add(output);
		NumericUpDown[] array2 = new NumericUpDown[7] { hp, chance, limit, power, heal, draw, light };
		for (int i = 0; i < array2.Length; i++)
		{
			array2[i].ValueChanged += (object? _, NumericUpDownValueChangedEventArgs _) =>
			{
				Review();
			};
		}
		trigger.SelectionChanged += (object? _, SelectionChangedEventArgs _) =>
		{
			Review();
		};
		target.SelectionChanged += (object? _, SelectionChangedEventArgs _) =>
		{
			Review();
		};
		Review();
		StudioPanel.Command(panel.Actions, "应用句式", () =>
		{
			Apply(nested: false);
		}, primary: true);
		if (EnabledFeature("nodes") || EnabledFeature("blueprint"))
		{
			StudioPanel.Command(panel.Actions, "应用并编辑条件", () =>
			{
				Apply(nested: true);
			});
		}
		StudioPanel.Command(panel.Actions, "取消", panel.Close);
		await panel.ShowDialog(this);
		void Apply(bool nested)
		{
			VisualRule ruleBaseline = _ruleBaseline;
			SetRule(Read());
			_ruleBaseline = ruleBaseline;
			ReviewRule();
			panel.Close();
			if (nested)
			{
				Nodes_Click(EnabledFeature("nodes") ? EditNodes : RuleBlueprint, e);
			}
		}
		VisualRule Read()
		{
			return rule with
			{
				Trigger = trigger.SelectedIndex,
				Target = target.SelectedIndex,
				Chance = Num(chance),
				HpBelow = Num(hp),
				Limit = (limit.IsEnabled ? Num(limit) : 0),
				Strength = Num(power),
				Heal = Num(heal),
				Draw = Num(draw),
				Light = Num(light)
			};
		}
		void Review()
		{
			NumericUpDown numericUpDown = limit;
			int selectedIndex = trigger.SelectedIndex;
			bool flag = (((uint)(selectedIndex - 5) <= 1u || selectedIndex == 9) ? true : false);
			numericUpDown.IsEnabled = !flag;
			try
			{
				output.Text = Read().Describe();
			}
			catch (Exception ex)
			{
				output.Text = ex.Message;
			}
		}
	}

	private async void RuleStatuses_Click(object? sender, RoutedEventArgs e)
	{
		if (_project == null)
		{
			RuleOutput.Text = "请先打开工程。";
			return;
		}
		StudioPanel panel = new StudioPanel("自定义状态", "选择状态后载入，或填写新标识创建。图标使用游戏已有的图标键。再次施加会刷新持续时间，归零或到期时消失。", 860.0, 730.0);
		ComboBox saved = FlowPicker(_statusRules.Select((VisualRule r) => r.Script + "\u3000" + r.Status.Name), (_statusRules.Count == 0) ? (-1) : 0, 270);
		WrapPanel wrapPanel = new WrapPanel();
		panel.Body.Children.Add(wrapPanel);
		wrapPanel.Children.Add(saved);
		TextBox id = panel.Field("状态标识 · 英文字母开头，状态和效果不可重名", "Frost");
		TextBox name = panel.Field("名称", "寒霜");
		TextBox desc = panel.Field("描述 · 用 {层数} 插入实时数值", "当前有 {层数} 层寒霜。");
		TextBox icon = panel.Field("图标键 · 请核对游戏中已有的图标", "Burn");
		WrapPanel row = new WrapPanel();
		panel.Body.Children.Add(row);
		NumericUpDown cap = FlowNumber(10, 999, 1);
		ComboBox stack = FlowPicker(RuleStatus.StackModes, 0, 140);
		NumericUpDown decay = FlowNumber(1, 999);
		NumericUpDown duration = FlowNumber(0, 999);
		FlowField(row, "叠加方式", stack);
		FlowField(row, "层数上限", cap);
		FlowField(row, "每幕结束衰减", decay);
		FlowField(row, "持续幕数 · 0 不限", duration);
		(ComboBox op, NumericUpDown value)[] hooks = RuleStatus.Hooks.Select((string label) =>
		{
			ComboBox comboBox = FlowPicker(new string[1] { "无动作" }.Concat(FlowNode.Titles.Skip(7).Take(12)), 0, 155);
			NumericUpDown numericUpDown = FlowNumber(1, 100, 1);
			WrapPanel field = new WrapPanel
			{
				Children = 
				{
					(Control)comboBox,
					(Control)numericUpDown
				}
			};
			FlowField(row, label, field);
			return (op: comboBox, value: numericUpDown);
		}).ToArray();
		CheckBox confirm = new CheckBox
		{
			Content = "确认更新或删除已载入的状态"
		};
		VisualRule loaded = null;
		TextBlock details = StudioPanel.Note("");
		panel.Body.Children.Add(details);
		StudioPanel.Command(wrapPanel, "载入", Load);
		panel.Body.Children.Add(confirm);
		StudioPanel.Command(panel.Actions, "保存状态", () =>
		{
			Save(remove: false);
		}, primary: true);
		StudioPanel.Command(panel.Actions, "删除状态", () =>
		{
			Save(remove: true);
		});
		StudioPanel.Command(panel.Actions, "取消", panel.Close);
		await panel.ShowDialog(this);
		void Load()
		{
			if (saved.SelectedIndex >= 0)
			{
				loaded = _statusRules[saved.SelectedIndex];
				confirm.IsChecked = false;
				RuleStatus status = loaded.Status;
				id.Text = loaded.Script;
				name.Text = status.Name;
				desc.Text = status.Description;
				icon.Text = status.Icon;
				cap.Value = status.Cap;
				stack.SelectedIndex = status.StackMode;
				decay.Value = status.Decay;
				duration.Value = status.Duration;
				StatusAction[] array = status.Effects();
				for (int i = 0; i < hooks.Length; i++)
				{
					ComboBox item = hooks[i].op;
					StatusAction obj = array[i];
					item.SelectedIndex = (((object)obj != null) ? (obj.Op - 6) : 0);
					hooks[i].value.Value = array[i]?.Value ?? 1;
				}
				IEnumerable<string> source = from r in _rules
					where FlowNode.Flatten(r.Nodes()).Any((FlowNode n) => n.UsesStatus && n.Arg == loaded.Script)
					select r.Script;
				details.Text = "引用规则\u3000" + string.Join("、", source.DefaultIfEmpty("无"));
			}
		}
		StatusAction? Read(int i)
		{
			if (hooks[i].op.SelectedIndex != 0)
			{
				StatusAction statusAction = new StatusAction(hooks[i].op.SelectedIndex + 6, Num(hooks[i].value));
				VisualRule visualRule = loaded;
				object extra;
				if ((object)visualRule == null)
				{
					extra = null;
				}
				else
				{
					RuleStatus? status = visualRule.Status;
					extra = (((object)status == null) ? null : status.Effects()[i]?.Extra);
				}
				return statusAction with { Extra = (Dictionary<string, JsonElement>?)extra };
			}
			return null;
		}
		void Save(bool remove)
		{
			try
			{
				string script = id.Text?.Trim() ?? "";
				VisualRule found = _statusRules.SingleOrDefault((VisualRule r) => r.Script.Equals(script, StringComparison.OrdinalIgnoreCase));
				if (remove && found == null)
				{
					throw new InvalidOperationException("请先载入已保存状态。");
				}
				if (found != null && (found != loaded || confirm.IsChecked != true))
				{
					throw new InvalidOperationException("状态标识冲突。请先载入目标，并勾选确认更新或删除。");
				}
				List<VisualRule> list = _statusRules.Where((VisualRule r) => r != found).ToList();
				if (!remove)
				{
					RuleStatus status = new RuleStatus(name.Text?.Trim() ?? "", desc.Text ?? "", icon.Text?.Trim() ?? "", Num(cap), stack.SelectedIndex, Num(decay), Num(duration), Read(0), Read(1), Read(2), Read(3), Read(4))
					{
						Extra = loaded?.Status?.Extra
					};
					list.Add(new VisualRule(script, 0, 0, 0, 0, 0, 0, 0, null, status)
					{
						Extra = loaded?.Extra
					});
				}
				else if (FlowNode.Flatten(FlowNode.Read(_ruleFlow, page: false)).Any((FlowNode n) => n.UsesStatus && n.Arg.Equals(script, StringComparison.OrdinalIgnoreCase)))
				{
					throw new InvalidOperationException("当前草稿仍引用此状态。");
				}
				ModProjectService service = _service;
				ModProject? project = _project;
				List<VisualRule> rules = _rules;
				List<VisualRule> list2 = list;
				int num = 0;
				VisualRule[] array = new VisualRule[rules.Count + list2.Count];
				Span<VisualRule> span = CollectionsMarshal.AsSpan(rules);
				span.CopyTo(new Span<VisualRule>(array).Slice(num, span.Length));
				num += span.Length;
				Span<VisualRule> span2 = CollectionsMarshal.AsSpan(list2);
				span2.CopyTo(new Span<VisualRule>(array).Slice(num, span2.Length));
				num += span2.Length;
				service.SaveRules(project, new _003C_003Ez__ReadOnlyArray<VisualRule>(array), _rulesFile);
				object selectedItem = RuleSaved.SelectedItem;
				ReadRuleList();
				RuleSaved.SelectedItem = selectedItem;
				AfterDataChange();
				QueueDraftStatus();
				RuleOutput.Text = (remove ? "已移除状态，请重新编译。" : "已保存状态。通过积木或画布引用状态，保存规则后重新编译。");
				panel.Close();
			}
			catch (Exception ex)
			{
				panel.Status.Text = ex.Message;
			}
		}
	}

	private RuleScenario SimulationInput()
	{
		return new RuleScenario(Num(SimHealth), Num(SimMax), Num(SimEvents));
	}

	private async void RuleDebug_Click(object? sender, RoutedEventArgs e)
	{
		VisualRule rule = CurrentRule();
		VisualRule[] defs = _statusRules.ToArray();
		StudioPanel panel = new StudioPanel("离线模拟 · " + rule.Script, "沿用主面板体力与事件次数。攻击目标按首位对手计算。状态生命周期按所选触发时机处理。手写代码跳过，地图、召唤、外观等仅记录请求。", 880.0, 680.0);
		WrapPanel wrapPanel = new WrapPanel();
		panel.Body.Children.Add(wrapPanel);
		NumericUpDown other = FlowNumber(80, 999999);
		NumericUpDown otherMax = FlowNumber(100, 999999, 1);
		NumericUpDown seed = FlowNumber(100, 999999);
		NumericUpDown counter = FlowNumber(0, 999);
		NumericUpDown phase = FlowNumber(1, 100, 1);
		NumericUpDown damage = FlowNumber(0, 999999);
		ComboBox status = FlowPicker(new string[1] { "无" }.Concat(defs.Select((VisualRule s) => s.Script)), 0);
		ComboBox who = FlowPicker(FlowNode.Targets, 0);
		NumericUpDown stacks = FlowNumber(1, 999, 1);
		NumericUpDown trials = FlowNumber(100, 1000, 1);
		(string, Control)[] array = new (string, Control)[10]
		{
			("友敌体力", other),
			("友敌上限", otherMax),
			("随机种子", seed),
			("初始计数", counter),
			("起始阶段", phase),
			("事件前自身受伤", damage),
			("初始状态", status),
			("持有者", who),
			("层数", stacks),
			("批量组数", trials)
		};
		for (int num = 0; num < array.Length; num++)
		{
			var (title, field) = array[num];
			FlowField(wrapPanel, title, field);
		}
		CheckBox rounds = new CheckBox
		{
			Content = "每次事件单独模拟一幕，含幕首与幕末状态处理"
		};
		panel.Body.Children.Add(rounds);
		SelectableTextBlock output = new SelectableTextBlock
		{
			TextWrapping = TextWrapping.Wrap
		};
		panel.Body.Children.Add(output);
		IEnumerator<RuleFrame> iterator = null;
		RuleScenario snapshot = null;
		Queue<string> lines = new Queue<string>();
		StudioPanel.Command(panel.Actions, "单步", () =>
		{
			Next(run: false);
		}, primary: true);
		StudioPanel.Command(panel.Actions, "运行到断点", () =>
		{
			Next(run: true);
		});
		StudioPanel.Command(panel.Actions, "重置", Reset);
		panel.Run("批量统计", async () =>
		{
			Reset();
			RuleScenario input = Input();
			int n = Num(trials);
			SelectableTextBlock selectableTextBlock = output;
			selectableTextBlock.Text = await Task.Run(() => RuleSimulation.Batch(rule, defs, input, n));
		});
		StudioPanel.Command(panel.Actions, "关闭", panel.Close);
		panel.Closed += (object? _, EventArgs _) =>
		{
			iterator?.Dispose();
		};
		await panel.ShowDialog(this);
		RuleScenario Input()
		{
			return SimulationInput() with
			{
				Other = Num(other),
				OtherMax = Num(otherMax),
				Seed = Num(seed),
				Counter = Num(counter),
				Phase = Num(phase),
				InitialStatus = ((status.SelectedIndex <= 0) ? "" : defs[status.SelectedIndex - 1].Script),
				InitialTarget = who.SelectedIndex,
				Stacks = Num(stacks),
				NewRound = (rounds.IsChecked == true),
				Damage = Num(damage)
			};
		}
		void Next(bool run)
		{
			try
			{
				RuleScenario ruleScenario = Input();
				if (snapshot != ruleScenario)
				{
					Reset();
				}
				snapshot = ruleScenario;
				if (iterator == null)
				{
					iterator = new RuleSimulation(rule, defs, ruleScenario).Frames().GetEnumerator();
				}
				do
				{
					if (!iterator.MoveNext())
					{
						panel.Status.Text = "模拟结束。修改参数或点击重置以重新运行。";
						break;
					}
					lines.Enqueue(iterator.Current.ToString());
					if (lines.Count > 6)
					{
						lines.Dequeue();
					}
					panel.Status.Text = (iterator.Current.Breakpoint ? "断点已命中，再次单步执行此节点。" : "观察最近六步");
				}
				while (!iterator.Current.Breakpoint && run);
				output.Text = string.Join("\n", lines);
			}
			catch (Exception ex)
			{
				panel.Status.Text = ex.Message;
			}
		}
		void Reset()
		{
			iterator?.Dispose();
			iterator = null;
			lines.Clear();
			output.Text = "";
			panel.Status.Text = "";
		}
	}

	private async void RuleApi_Click(object? sender, RoutedEventArgs e)
	{
		StudioPanel studioPanel = new StudioPanel("效果能力说明", "以下节点使用原版接口，需要将规则编译为 DLL，未依赖额外插件。接口已在本机离线编译，游戏内行为、地图及资源仍需实测。", 770.0, 630.0);
		string[] array = new string[7] { "书页与骰子\u3000使用书页、骰子命中、投掷前分别通过 OnUseCard、OnSucceedAttack、BeforeRollDice 触发。可直接关联书页和骰子。", "被动与敌人\u3000拼点、命中、幕首、幕末、波次和死亡事件来自 PassiveAbilityBase。条件、计数与阶段在同一被动实例中保留。需要清空时添加计数清零。", "状态与关键词\u3000BattleUnitBuf 提供获得、幕首、幕末、命中和消失事件。图标复用已有键。内置关键词使用 AddKeywordBufThisRoundByEtc。", "异想体与 E.G.O\u3000支持 PickRandomEmotionCard 和 personalEgoDetail.AddCard。未提供自定义异想体池或完整 E.G.O 演出。", "阶段与战斗\u3000通过 GetMinHp 锁血，死亡事件中 Revive 复活。ChangeTemporaryDeck 更换牌组。AddNewUnit 召唤同阵营单位，已占用位置跳过。OnCheckEndBattle 修改胜负判定。", "地图与接待\u3000ChangeToSpecialMap 切换已注册地图，ChangeEnemyTheme 切换已有曲序。支持变更外观和气泡台词。新地图注册、整套敌人数据替换及复杂接待流程需另写插件。", "模拟边界\u3000不运行外来代码，不模拟抗性、卡牌数量上限与其他被动。目标不存在时实际规则提前结束。" };
		foreach (string text in array)
		{
			studioPanel.Body.Children.Add(new TextBlock
			{
				Text = text,
				TextWrapping = TextWrapping.Wrap
			});
		}
		StudioPanel.Command(studioPanel.Actions, "关闭", studioPanel.Close);
		await studioPanel.ShowDialog(this);
	}

	private async void RuleTemplate_Click(object? sender, RoutedEventArgs e)
	{
		if (!EnabledFeature("ruleTemplates") || !EnabledFeature("rules") || _busy)
		{
			return;
		}
		ModProject project = _project;
		if (project == null)
		{
			SetStatus("请先打开工程。");
			return;
		}
		try
		{
			FilePickerFileType filePickerFileType = new FilePickerFileType("效果规则模板")
			{
				Patterns = new _003C_003Ez__ReadOnlySingleElementList<string>("*.rms-rule")
			};
			if (sender == RuleExport)
			{
				RuleTemplate data = RuleTemplate.Capture(CurrentRule(), _statusRules);
				string text = (await StorageProvider.SaveFilePickerAsync(new FilePickerSaveOptions
				{
					Title = "导出当前规则和依赖状态",
					SuggestedFileName = data.Rule.Script + ".rms-rule",
					DefaultExtension = "rms-rule",
					FileTypeChoices = new _003C_003Ez__ReadOnlySingleElementList<FilePickerFileType>(filePickerFileType)
				}))?.TryGetLocalPath();
				if (text != null)
				{
					data.Write(text);
					RuleOutput.Text = $"已导出规则及 {data.Dependencies.Length} 项状态。图片、音频等资源需另行复制。";
				}
				return;
			}
			if (_ruleDirty)
			{
				SetStatus("请先保存或放弃当前规则草稿。");
				return;
			}
			string text2 = await PickFileAsync("载入效果规则模板", filePickerFileType);
			if (text2 == null || _project != project)
			{
				return;
			}
			RuleTemplate imported = RuleTemplate.Read(text2);
			VisualRule rule = imported.Rule;
			if (rule.HasCode && !EnabledFeature("ruleCodeNode"))
			{
				throw new InvalidDataException("模板含手写 C#，请先开启代码工作区和手写代码节点以检查内容。");
			}
			StudioPanel panel = new StudioPanel("导入规则模板", "将追加到当前工程。重用相同状态，遇到冲突时不覆盖。导入不会编译或执行代码。");
			TextBox name = panel.Field("规则标识", rule.Script);
			name.IsReadOnly = rule.HasCode;
			panel.Body.Children.Add(StudioPanel.Note(rule.Describe()));
			VisualRule[] dependencies = imported.Dependencies;
			foreach (VisualRule visualRule in dependencies)
			{
				panel.Body.Children.Add(StudioPanel.Note(visualRule.Script + "    ·    " + visualRule.Describe()));
			}
			panel.Body.Children.Add(StudioPanel.Note("请单独检查插图、外观、音乐和其他外部引用。"));
			if (rule.HasCode)
			{
				panel.Body.Children.Add(StudioPanel.Note("含手写代码，请核对全部内容。只导入可信来源。"));
				foreach (FlowNode item in from n in FlowNode.Flatten(rule.Nodes())
					where n.Op == 32
					select n)
				{
					panel.Body.Children.Add(new SelectableTextBlock
					{
						Text = item.Arg,
						TextWrapping = TextWrapping.Wrap
					});
				}
			}
			StudioPanel.Command(panel.Actions, rule.HasCode ? "我已核对代码并导入" : "确认导入", () =>
			{
				try
				{
					RuleTemplate ruleTemplate = imported;
					List<VisualRule> rules = _rules;
					List<VisualRule> statusRules = _statusRules;
					int num = 0;
					VisualRule[] array = new VisualRule[rules.Count + statusRules.Count];
					Span<VisualRule> span = CollectionsMarshal.AsSpan(rules);
					span.CopyTo(new Span<VisualRule>(array).Slice(num, span.Length));
					num += span.Length;
					Span<VisualRule> span2 = CollectionsMarshal.AsSpan(statusRules);
					span2.CopyTo(new Span<VisualRule>(array).Slice(num, span2.Length));
					num += span2.Length;
					List<VisualRule> list = ruleTemplate.Plan(new _003C_003Ez__ReadOnlyArray<VisualRule>(array), name.Text?.Trim() ?? "");
					_service.SaveRules(project, list, _rulesFile);
					panel.Close(list[list.Count - 1]);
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
			VisualRule visualRule2 = await panel.ShowDialog<VisualRule>(this);
			if ((object)visualRule2 != null)
			{
				ReadRuleList();
				RuleSaved.SelectedItem = visualRule2.Script;
				SetRule(visualRule2);
				AfterDataChange();
				RuleOutput.Text = "规则模板已导入，请核对参数及外部资源，编译后再打包。";
			}
		}
		catch (Exception ex)
		{
			RuleOutput.Text = ex.Message;
		}
	}

	private async void Scene_Click(object? sender, RoutedEventArgs e)
	{
		StoryPair story = _story;
		if ((object)story == null)
		{
			return;
		}
		XElement line = StoryLine;
		if (line == null)
		{
			return;
		}
		XElement fx;
		StackPanel cast;
		List<XElement> actors;
		try
		{
			if (story.Ambiguous(line))
			{
				throw new InvalidOperationException("跨场景重复编号，演出已保护。");
			}
			XElement xElement = story.Event(line);
			fx = ((xElement != null) ? new XElement(xElement) : new XElement("Dialogue", new XAttribute("ID", StoryPair.Id(line))));
			StudioPanel panel = new StudioPanel("对白演出   ·   " + StoryPair.Id(line), "编辑本句中的角色和音画参数。留空的可选字段不写入。应用后仍需保存剧情。", 790.0, 700.0);
			cast = new StackPanel
			{
				Spacing = 8.0
			};
			panel.Body.Children.Add(cast);
			actors = fx.Element("CharacterList")?.Elements("Character").ToList() ?? new List<XElement>();
			Paint();
			XElement music = fx.Element("Bgm") ?? new XElement("Bgm");
			WrapPanel wrapPanel = new WrapPanel();
			Attribute(wrapPanel, music, "Src", "背景音乐");
			Attribute(wrapPanel, music, "Effect", "音乐效果，如 On");
			Attribute(wrapPanel, music, "PrevBgm", "前段，如 Off");
			panel.Body.Children.Add(wrapPanel);
			TextBox sound = panel.Field("音效", fx.Element("EffectSound")?.Value ?? "");
			TextBox state = panel.Field("背景切换方式", fx.Element("BgChangeState")?.Value ?? "", "如 Default");
			TextBox cg = panel.Field("整份演出的 CG", story.Effect.Element("CG")?.Attribute("Src")?.Value ?? "");
			StudioPanel.Command(panel.Actions, "应用到草稿", () =>
			{
				if (actors.Any((XElement a) => string.IsNullOrWhiteSpace((string?)a.Attribute("Name"))))
				{
					panel.Status.Text = "请补齐角色名称。";
				}
				else if (actors.Any((XElement a) =>
				{
					XAttribute xAttribute = a.Attribute("Telling");
					bool result;
					return xAttribute != null && !bool.TryParse(xAttribute.Value, out result);
				}))
				{
					panel.Status.Text = "发言只接受 true 或 false。";
				}
				else
				{
					foreach (XElement item in (from a in actors.Elements("Active")
						where !a.HasAttributes && !a.Nodes().Any()
						select a).ToList())
					{
						item.Remove();
					}
					if (music.Parent == null && music.HasAttributes)
					{
						fx.Add(music);
					}
					Leaf("EffectSound", sound.Text);
					Leaf("BgChangeState", state.Text);
					if (story.Event(line) != null || fx.HasElements)
					{
						story.EnsureEvent(line).ReplaceWith(fx);
					}
					if ((story.Effect.Element("CG")?.Attribute("Src")?.Value ?? "") != (cg.Text ?? ""))
					{
						EnsureNode(story.Effect, "CG").SetAttributeValue("Src", string.IsNullOrEmpty(cg.Text) ? null : cg.Text);
					}
					panel.Close(true);
				}
			}, primary: true);
			if (await panel.ShowDialog<bool>(this))
			{
				FillLine();
			}
		}
		catch (Exception ex)
		{
			await ShowErrorAsync("演出编辑失败", ex.Message);
		}
		static void Attribute(Panel group, XElement node, string key, string title)
		{
			TextBox box = new TextBox
			{
				Text = (((string?)node.Attribute(key)) ?? ""),
				PlaceholderText = title,
				MinWidth = 112.0
			};
			box.PropertyChanged += (object? _, AvaloniaPropertyChangedEventArgs args) =>
			{
				if (args.Property == TextBox.TextProperty)
				{
					node.SetAttributeValue(key, string.IsNullOrWhiteSpace(box.Text) ? null : box.Text.Trim());
				}
			};
			group.Children.Add(new StackPanel
			{
				Margin = new Thickness(0.0, 0.0, 6.0, 4.0),
				Children = 
				{
					(Control)StudioPanel.Note(title),
					(Control)box
				}
			});
		}
		void Leaf(string tag, string? value)
		{
			XElement xElement2 = fx.Element(tag);
			if (!((xElement2?.Value ?? "") == value))
			{
				if (string.IsNullOrWhiteSpace(value) && xElement2 != null && !xElement2.HasAttributes && !xElement2.HasElements)
				{
					xElement2.Remove();
				}
				else
				{
					SetLeaf(EnsureNode(fx, tag), value ?? "");
				}
			}
		}
		void Paint()
		{
			cast.Children.Clear();
			cast.Children.Add(StudioPanel.Note($"角色列表   ·   {actors.Count} 人"));
			foreach (XElement actor in actors)
			{
				WrapPanel wrapPanel2 = new WrapPanel();
				(string, string)[] array = new (string, string)[6]
				{
					("Name", "角色"),
					("Pos", "位置，如 L2"),
					("Face", "表情"),
					("Body", "姿势"),
					("Emotion", "情绪"),
					("Telling", "发言 true/false")
				};
				for (int i = 0; i < array.Length; i++)
				{
					var (key, title) = array[i];
					Attribute(wrapPanel2, actor, key, title);
				}
				XElement xElement2 = actor.Element("Active") ?? new XElement("Active");
				if (xElement2.Parent == null)
				{
					actor.Add(xElement2);
				}
				Attribute(wrapPanel2, xElement2, "Effect", "动作效果");
				Attribute(wrapPanel2, xElement2, "Ratio", "动作比例");
				StudioPanel.Command(wrapPanel2, "移除角色", () =>
				{
					actors.Remove(actor);
					actor.Remove();
					Paint();
				});
				cast.Children.Add(wrapPanel2);
			}
			StudioPanel.Command(cast, "＋ 添加角色", () =>
			{
				XElement xElement3 = new XElement("Character", new XAttribute("Pos", "L1"), new XAttribute("Emotion", "NONE"), new XAttribute("Telling", "false"), new XElement("Active", new XAttribute("Effect", "NORMAL"), new XAttribute("Ratio", 0)));
				EnsureNode(fx, "CharacterList").Add(xElement3);
				actors.Add(xElement3);
				Paint();
			});
		}
	}

	private async void Replay_Click(object? sender, RoutedEventArgs e)
	{
		StoryPair story = _story;
		if ((object)story == null || StoryLine == null)
		{
			return;
		}
		List<StoryPair.Frame> frames = story.Timeline().ToList();
		StudioPanel panel = new StudioPanel("剧情回放", "对白、舞台和声音轨同步浏览。此处用文字显示资源名，播放间隔只用于预览。", 820.0, 665.0);
		TextBlock title = StudioPanel.Note("");
		TextBlock cast = StudioPanel.Note("");
		TextBlock sound = StudioPanel.Note("");
		TextBlock words = new TextBlock
		{
			FontSize = 19.0,
			MinHeight = 88.0,
			TextWrapping = TextWrapping.Wrap
		};
		ListBox list = new ListBox
		{
			ItemsSource = frames.Select((StoryPair.Frame f) => f.Label).ToArray(),
			Height = 216.0
		};
		Control[] array = new Control[5] { title, cast, words, sound, list };
		foreach (Control item in array)
		{
			panel.Body.Children.Add(item);
		}
		DispatcherTimer timer = new DispatcherTimer
		{
			Interval = TimeSpan.FromSeconds(3L)
		};
		Button button = StudioPanel.Command(panel.Actions, "播放", () =>
		{
		});
		timer.Tick += (object? _, EventArgs _) =>
		{
			Step(1);
		};
		button.Click += (object? _, RoutedEventArgs _) =>
		{
			if (timer.IsEnabled)
			{
				Pause();
			}
			else
			{
				if (list.SelectedIndex == frames.Count - 1)
				{
					list.SelectedIndex = 0;
				}
				button.Content = "暂停";
				timer.Start();
			}
		};
		StudioPanel.Command(panel.Actions, "上一句", () =>
		{
			Step(-1);
		});
		StudioPanel.Command(panel.Actions, "下一句", () =>
		{
			Step(1);
		});
		StudioPanel.Command(panel.Actions, "定位到这句", () =>
		{
			panel.Close(list.SelectedIndex);
		}, primary: true);
		list.SelectionChanged += (object? _, SelectionChangedEventArgs _) =>
		{
			if (list.SelectedIndex >= 0)
			{
				StoryPair.Frame frame = frames[list.SelectedIndex];
				title.Text = frame.Stage;
				cast.Text = frame.Actors;
				words.Text = frame.Content;
				sound.Text = frame.Audio;
				panel.Status.Text = $"第 {list.SelectedIndex + 1} / {frames.Count} 句";
				list.ScrollIntoView(list.SelectedIndex);
			}
		};
		panel.Closed += (object? _, EventArgs _) =>
		{
			Pause();
		};
		list.SelectedIndex = StoryLines.SelectedIndex;
		int? num2 = await panel.ShowDialog<int?>(this);
		if (num2.HasValue)
		{
			int valueOrDefault = num2.GetValueOrDefault();
			StoryLines.SelectedIndex = valueOrDefault;
			StoryLines.ScrollIntoView(valueOrDefault);
		}
		void Pause()
		{
			timer.Stop();
			button.Content = "播放";
		}
		void Step(int delta)
		{
			int num3 = list.SelectedIndex + delta;
			if (num3 >= frames.Count)
			{
				Pause();
			}
			else
			{
				list.SelectedIndex = Math.Max(0, num3);
			}
		}
	}
}
