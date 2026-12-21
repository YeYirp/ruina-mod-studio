using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;

namespace RuinaModStudio.Services;

internal sealed class RuleSimulation
{
	private sealed class Actor(string name, int hp, int max)
	{
		internal readonly string Name = name;

		internal readonly int Max = max;

		internal int Hp = hp;

		internal int Draw;

		internal int Light;

		internal readonly Dictionary<string, (int Stack, int Remaining)> Effects = new Dictionary<string, (int, int)>();

		internal readonly Dictionary<string, int> Keywords = new Dictionary<string, int>();

		internal string Watch()
		{
			return $"{Name}体力 {Hp}/{Max}\u3000抽牌 +{Draw}\u3000光芒 +{Light}\u3000" + string.Join(" ", Effects.Select((KeyValuePair<string, (int Stack, int Remaining)> e) => e.Key + "×" + e.Value.Stack).Concat(Keywords.Select((KeyValuePair<string, int> e) => e.Key + "×" + e.Value)));
		}
	}

	private readonly VisualRule rule;

	private readonly FlowNode[] nodes;

	private readonly RuleScenario input;

	private readonly Dictionary<string, RuleStatus> statuses;

	private readonly Actor[] actors;

	private readonly Random random;

	private int target;

	private int counter;

	private int phase;

	private int uses;

	private int floor;

	private int result;

	private bool stopped;

	private Actor Unit => actors[(target == 1) ? 2 : target];

	internal int Triggered { get; private set; }

	internal int Health => actors[0].Hp;

	internal int Phase => phase;

	internal int Counter => counter;

	internal RuleSimulation(VisualRule rule, IEnumerable<VisualRule> definitions, RuleScenario input)
	{
		this.rule = rule;
		this.input = input;
		int max = input.Max;
		bool flag = ((max < 1 || max > 999999) ? true : false) || input.Health < 0 || input.Health > input.Max;
		if (!flag)
		{
			int events = input.Events;
			flag = ((events < 1 || events > 100) ? true : false);
		}
		bool flag2 = flag;
		if (!flag2)
		{
			int events = input.OtherMax;
			flag2 = ((events < 1 || events > 999999) ? true : false);
		}
		bool flag3 = flag2 || input.Other < 0 || input.Other > input.OtherMax;
		if (!flag3)
		{
			int events = input.Counter;
			flag3 = ((events < 0 || events > 999) ? true : false);
		}
		bool flag4 = flag3;
		if (!flag4)
		{
			int events = input.Phase;
			flag4 = ((events < 1 || events > 100) ? true : false);
		}
		bool flag5 = flag4;
		if (!flag5)
		{
			int events = input.Damage;
			flag5 = ((events < 0 || events > 999999) ? true : false);
		}
		bool flag6 = flag5;
		if (!flag6)
		{
			int events = input.InitialTarget;
			flag6 = ((events < 0 || events > 3) ? true : false);
		}
		bool flag7 = flag6;
		if (!flag7)
		{
			int events = input.Stacks;
			flag7 = ((events < 1 || events > 999) ? true : false);
		}
		if (flag7)
		{
			throw new InvalidDataException("请核对模拟体力、阶段、状态和事件次数。");
		}
		VisualRule[] array = definitions.Where((VisualRule r) => r.Status != null).ToArray();
		VisualRule[] array2 = array;
		max = 0;
		VisualRule[] array3 = new VisualRule[1 + array2.Length];
		ReadOnlySpan<VisualRule> readOnlySpan = new ReadOnlySpan<VisualRule>(array2);
		readOnlySpan.CopyTo(new Span<VisualRule>(array3).Slice(max, readOnlySpan.Length));
		max += readOnlySpan.Length;
		array3[max] = rule;
		ModProjectService.ValidateRules(new _003C_003Ez__ReadOnlyArray<VisualRule>(array3));
		if (rule.Status != null)
		{
			throw new InvalidDataException("请选择一条普通规则。");
		}
		nodes = rule.Nodes();
		statuses = array.ToDictionary((VisualRule r) => r.Script, (VisualRule r) => r.Status);
		random = new Random(input.Seed);
		counter = input.Counter;
		phase = input.Phase;
		actors = new Actor[4]
		{
			new Actor("自身", input.Health, input.Max),
			new Actor("攻击目标", input.Other, input.OtherMax),
			new Actor("对手", input.Other, input.OtherMax),
			new Actor("友方", input.Other, input.OtherMax)
		};
		target = input.InitialTarget;
		if (input.InitialStatus.Length > 0)
		{
			if (!statuses.TryGetValue(input.InitialStatus, out RuleStatus value) || input.Stacks > value.Cap)
			{
				throw new InvalidDataException("初始状态无效或层数超过上限。");
			}
			Unit.Effects[input.InitialStatus] = (input.Stacks, value.Duration);
		}
	}

	private RuleFrame Frame(string label, bool bp = false)
	{
		return new RuleFrame(label, $"{actors[0].Watch()}\u3000计数 {counter}\u3000阶段 {phase}\u3000锁血 {floor}\u3000触发 {Triggered} 次" + ((target == 0) ? "" : ("\u3000" + Unit.Watch())) + ((result == 0) ? "" : ("\u3000" + FlowNode.Results[result])), bp);
	}

	private void Effect(Actor actor, StatusAction? effect)
	{
		if (!(effect == null))
		{
			switch (effect.Op)
			{
			case 7:
				actor.Hp = Math.Min(actor.Max, actor.Hp + effect.Value);
				break;
			case 8:
				actor.Draw += effect.Value;
				break;
			case 9:
				actor.Light += effect.Value;
				break;
			default:
			{
				string key = FlowNode.Titles[effect.Op];
				actor.Keywords[key] = actor.Keywords.GetValueOrDefault(key) + effect.Value;
				break;
			}
			}
		}
	}

	private IEnumerable<RuleFrame> Lifecycle(int hook)
	{
		Actor[] array = actors;
		foreach (Actor actor in array)
		{
			if (hook == 1)
			{
				actor.Keywords.Clear();
			}
			if (hook == 3 && actor != actors[0])
			{
				continue;
			}
			KeyValuePair<string, (int Stack, int Remaining)>[] array2 = actor.Effects.ToArray();
			for (int j = 0; j < array2.Length; j++)
			{
				var (text2, tuple2) = array2[j];
				RuleStatus ruleStatus = statuses[text2];
				Effect(actor, ruleStatus.Effects()[hook]);
				if (hook == 2)
				{
					int num = tuple2.Item1 - ruleStatus.Decay;
					if (num <= 0 || tuple2.Item2 == 1)
					{
						actor.Effects.Remove(text2);
						Effect(actor, ruleStatus.Expire);
						yield return Frame(actor.Name + " " + text2 + " 消失");
						continue;
					}
					actor.Effects[text2] = (num, Math.Max(0, tuple2.Item2 - 1));
				}
				yield return Frame(actor.Name + " " + text2 + " " + RuleStatus.Hooks[hook]);
			}
		}
	}

	private IEnumerable<RuleFrame> Run(FlowNode[] steps)
	{
		foreach (FlowNode n in steps)
		{
			if (stopped)
			{
				break;
			}
			if (n.Breakpoint)
			{
				yield return Frame("断点 · " + n.Label, bp: true);
			}
			int value = n.Value;
			if (n.Branch)
			{
				bool yes = n.Op switch
				{
					0 => (long)Unit.Hp * 100L < (long)Unit.Max * (long)value, 
					1 => random.Next(100) < value, 
					2 => counter >= value, 
					3 => phase == value, 
					20 => Unit.Effects.GetValueOrDefault(n.Arg).Stack >= value, 
					_ => (long)Unit.Hp * 100L >= (long)Unit.Max * (long)value, 
				};
				yield return Frame(n.Label + " → " + (yes ? "成立" : "不成立"));
				foreach (RuleFrame item in Run((yes ? n.Yes : n.No) ?? Array.Empty<FlowNode>()))
				{
					yield return item;
				}
				continue;
			}
			string text = n.Label;
			switch (n.Op)
			{
			case 4:
				counter = Math.Min(999, counter + value);
				break;
			case 5:
				counter = Math.Max(0, counter - value);
				break;
			case 6:
				phase = value;
				break;
			case 7:
			case 8:
			case 9:
			case 10:
			case 11:
			case 12:
			case 13:
			case 14:
			case 15:
			case 16:
			case 17:
			case 18:
				Effect(Unit, new StatusAction(n.Op, value));
				break;
			case 19:
			{
				RuleStatus ruleStatus = statuses[n.Arg];
				Unit.Effects[n.Arg] = (ruleStatus.Combine(Unit.Effects.GetValueOrDefault(n.Arg).Stack, value), ruleStatus.Duration);
				Effect(Unit, ruleStatus.Acquire);
				break;
			}
			case 21:
				if (Unit.Effects.Remove(n.Arg))
				{
					Effect(Unit, statuses[n.Arg].Expire);
				}
				break;
			case 22:
				counter = Math.Min(999, counter * value);
				break;
			case 23:
				counter /= value;
				break;
			case 24:
				counter = 0;
				break;
			case 25:
				floor = value;
				break;
			case 26:
				actors[0].Hp = Math.Min(actors[0].Max, value);
				break;
			case 32:
				text += " · 已跳过，未执行";
				break;
			case 34:
				result = value - 1;
				break;
			case 38:
				target = value - 1;
				break;
			case 41:
				floor = 0;
				break;
			case 45:
				stopped = true;
				break;
			default:
				text += " · 仅记录请求";
				break;
			}
			yield return Frame(text);
		}
	}

	internal IEnumerable<RuleFrame> Frames()
	{
		for (int i = 1; i <= input.Events; i++)
		{
			stopped = false;
			target = rule.Target;
			int trigger = rule.Trigger;
			bool flag = (uint)(trigger - 3) <= 1u;
			if (flag || input.NewRound)
			{
				uses = 0;
			}
			if (rule.Trigger == 3 || input.NewRound)
			{
				foreach (RuleFrame item in Lifecycle(1))
				{
					yield return item;
				}
			}
			trigger = rule.Trigger;
			if ((trigger == 2 || trigger == 6) ? true : false)
			{
				foreach (RuleFrame item2 in Lifecycle(3))
				{
					yield return item2;
				}
			}
			Actor actor = actors[0];
			actor.Hp = ((rule.Trigger != 8) ? Math.Max(Math.Min(actor.Hp, floor), actor.Hp - input.Damage) : 0);
			string text = $"第 {i} 次\u3000{VisualRule.Labels[rule.Trigger]}\u3000";
			if (rule.HpBelow > 0 && (long)Health * 100L >= (long)input.Max * (long)rule.HpBelow)
			{
				yield return Frame(text + "体力不满足条件");
			}
			else if (rule.Limit > 0 && uses >= rule.Limit)
			{
				yield return Frame(text + "已达到本幕上限");
			}
			else if (rule.Chance < 100 && random.Next(100) >= rule.Chance)
			{
				yield return Frame(text + "概率未命中");
			}
			else
			{
				uses++;
				Triggered++;
				if (rule.Strength > 0)
				{
					Effect(Unit, new StatusAction(10, rule.Strength));
				}
				Unit.Hp = Math.Min(Unit.Max, Unit.Hp + rule.Heal);
				Unit.Draw += rule.Draw;
				Unit.Light += rule.Light;
				yield return Frame(text);
				foreach (RuleFrame item3 in Run(nodes))
				{
					yield return item3;
				}
			}
			if (rule.Trigger != 4 && !input.NewRound)
			{
				continue;
			}
			foreach (RuleFrame item4 in Lifecycle(2))
			{
				yield return item4;
			}
		}
	}

	internal string Trace()
	{
		return string.Join(Environment.NewLine, Frames().Take(1001).Select((RuleFrame x, int i) => (i != 1000) ? x.ToString() : "已截断，前 1000 步。"));
	}

	internal static string Batch(VisualRule rule, VisualRule[] defs, RuleScenario input, int trials)
	{
		bool flag = ((trials < 1 || trials > 1000) ? true : false);
		if (flag || trials * input.Events > 10000)
		{
			throw new InvalidDataException("最多 1000 组，总事件数不能超过 10000。");
		}
		long num = 0L;
		int num2 = int.MaxValue;
		int num3 = 0;
		int num4 = 0;
		for (int i = 0; i < trials; i++)
		{
			RuleSimulation ruleSimulation = new RuleSimulation(rule, defs, input with
			{
				Seed = input.Seed + i
			});
			foreach (RuleFrame item in ruleSimulation.Frames())
			{
				_ = item;
			}
			num += ruleSimulation.Health;
			num2 = Math.Min(num2, ruleSimulation.Health);
			num3 = Math.Max(num3, ruleSimulation.Health);
			num4 += ruleSimulation.Triggered;
		}
		return $"{trials} 组\u3000触发 {num4}/{trials * input.Events}\u3000自身最终体力均值 {(double)num / (double)trials:F2}\u3000范围 {num2}～{num3}";
	}
}
