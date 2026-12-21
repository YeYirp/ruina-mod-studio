using System;
using System.Collections.Generic;
using System.Linq;
using System.Threading.Tasks;

namespace RuinaModStudio.Services;

internal sealed record LocalTask(string Action, string Condition = "始终")
{
	internal const string Save = "保存当前页";

	internal const string Compile = "离线编译";

	internal const string Backup = "工程备份";

	internal const string Report = "检查并导出报告";

	internal const string Zip = "发布 ZIP";

	internal const string Workshop = "工坊上传目录";

	internal static readonly string[] Actions = new string[6] { "保存当前页", "工程备份", "离线编译", "检查并导出报告", "发布 ZIP", "工坊上传目录" };

	internal static readonly string[] Conditions = new string[5] { "始终", "有战斗书页", "有素材", "有 C# 源码", "检查无警告或错误" };

	internal string Encode()
	{
		if (!(Condition == Conditions[0]))
		{
			return Action + "|" + Condition;
		}
		return Action;
	}

	internal static LocalTask Parse(string text)
	{
		string[] array = text.Split('|');
		string action = array[0];
		string condition;
		if (array.Length == 1)
		{
			condition = Conditions[0];
		}
		else
		{
			condition = ((array.Length == 2) ? array[1] : "");
		}
		return new LocalTask(action, condition);
	}

	internal static void Validate(IReadOnlyList<LocalTask> steps, bool codeAllowed)
	{
		if (steps.Count == 0)
		{
			throw new InvalidOperationException("请先添加步骤。");
		}
		if (steps.Any((LocalTask s) => !Actions.Contains(s.Action) || !Conditions.Contains(s.Condition)))
		{
			throw new InvalidOperationException("有未识别的步骤或条件，请移除后再试。");
		}
		if (steps.Any((LocalTask s) => s.Action == "离线编译" || s.Condition == Conditions[3]) && !codeAllowed)
		{
			throw new InvalidOperationException("包含当前版本或偏好中不可用的步骤，请移除或先启用对应功能。");
		}
		if (steps.Select((LocalTask s) => s.Action).Distinct().Count() != steps.Count)
		{
			throw new InvalidOperationException("请勿重复安排同一输出步骤。");
		}
		if (!steps.Skip(1).Any((LocalTask s) => s.Action == "保存当前页"))
		{
			LocalTask localTask = steps[0];
			if ((object)localTask == null || !(localTask.Action == "保存当前页") || localTask.Condition == "始终")
			{
				return;
			}
		}
		throw new InvalidOperationException("保存须放在第一步并选择始终执行。");
	}

	internal static async Task Run(IReadOnlyList<LocalTask> steps, bool codeAllowed, Func<string, Task<bool>> matches, Func<string, Task> run, Action<string> log)
	{
		Validate(steps, codeAllowed);
		foreach (LocalTask step in steps)
		{
			log("开始   " + step.Action);
			try
			{
				bool flag = step.Condition != Conditions[0];
				if (flag)
				{
					flag = !(await matches(step.Condition));
				}
				if (flag)
				{
					log("跳过   条件未满足 · " + step.Condition);
					continue;
				}
				await run(step.Action);
				log("完成   " + step.Action);
			}
			catch (Exception ex)
			{
				log("停止   " + step.Action + "   " + ex.Message);
				throw;
			}
		}
	}
}
