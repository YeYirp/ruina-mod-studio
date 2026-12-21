using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Text.Json;

namespace RuinaModStudio.Services;

internal sealed record RuleTemplate(int Format, VisualRule Rule, VisualRule[] Dependencies)
{
	private const int MaxBytes = 2097152;

	private static IEnumerable<string> References(VisualRule rule)
	{
		return (from n in FlowNode.Flatten(rule.Nodes())
			where n.UsesStatus
			select n.Arg).Distinct();
	}

	internal static RuleTemplate Capture(VisualRule rule, IEnumerable<VisualRule> statuses)
	{
		HashSet<string> names = References(rule).ToHashSet();
		RuleTemplate ruleTemplate = new RuleTemplate(1, rule, statuses.Where((VisualRule s) => names.Contains(s.Script)).ToArray());
		ruleTemplate.Validate();
		return ruleTemplate;
	}

	private void Validate()
	{
		if (Format != 1 || Rule == null || Rule.Status != null || Dependencies == null || Dependencies.Any((VisualRule s) => s?.Status == null))
		{
			throw new InvalidDataException("规则模板格式不正确。");
		}
		VisualRule rule = Rule;
		VisualRule[] dependencies = Dependencies;
		int num = 0;
		VisualRule[] array = new VisualRule[1 + dependencies.Length];
		array[num] = rule;
		num++;
		ReadOnlySpan<VisualRule> readOnlySpan = new ReadOnlySpan<VisualRule>(dependencies);
		readOnlySpan.CopyTo(new Span<VisualRule>(array).Slice(num, readOnlySpan.Length));
		num += readOnlySpan.Length;
		ModProjectService.ValidateRules(new _003C_003Ez__ReadOnlyArray<VisualRule>(array));
		if (!References(Rule).ToHashSet().SetEquals(Dependencies.Select((VisualRule s) => s.Script)))
		{
			throw new InvalidDataException("模板中的依赖与实际使用的状态不一致。");
		}
	}

	internal void Write(string file)
	{
		Validate();
		if (!file.EndsWith(".rms-rule", StringComparison.OrdinalIgnoreCase))
		{
			throw new IOException("请使用 .rms-rule 扩展名。");
		}
		byte[] buffer = JsonSerializer.SerializeToUtf8Bytes(this, new JsonSerializerOptions
		{
			WriteIndented = true
		});
		if (buffer.Length > 2097152)
		{
			throw new InvalidDataException("模板超过 2 MiB。");
		}
		UserDataFile.Write(file, (Stream output) =>
		{
			output.Write(buffer);
		});
	}

	internal static RuleTemplate Read(string file)
	{
		using FileStream fileStream = File.OpenRead(file);
		long length = fileStream.Length;
		if ((length <= 0 || length > 2097152) ? true : false)
		{
			throw new InvalidDataException("模板为空或超过 2 MiB。");
		}
		using JsonDocument jsonDocument = JsonDocument.Parse(fileStream, new JsonDocumentOptions
		{
			AllowDuplicateProperties = false,
			MaxDepth = 24
		});
		RuleTemplate? ruleTemplate = jsonDocument.RootElement.Deserialize<RuleTemplate>() ?? throw new InvalidDataException("规则模板为空。");
		ruleTemplate.Validate();
		return ruleTemplate;
	}

	internal List<VisualRule> Plan(IEnumerable<VisualRule> existing, string script)
	{
		Validate();
		List<VisualRule> list = existing.ToList();
		VisualRule[] dependencies = Dependencies;
		foreach (VisualRule status in dependencies)
		{
			VisualRule visualRule = list.FirstOrDefault((VisualRule r) => string.Equals(r.Script, status.Script, StringComparison.OrdinalIgnoreCase));
			if (visualRule == null)
			{
				list.Add(status);
			}
			else if (JsonSerializer.Serialize(visualRule) != JsonSerializer.Serialize(status))
			{
				throw new InvalidDataException("状态标识冲突，已保留原工程的 " + status.Script);
			}
		}
		if (Rule.HasCode && script != Rule.Script)
		{
			throw new InvalidDataException("含手写代码的模板须保留标识，以免脚本内部的名称引用失效。");
		}
		list.Add(Rule with
		{
			Script = script
		});
		ModProjectService.ValidateRules(list);
		return list;
	}
}
