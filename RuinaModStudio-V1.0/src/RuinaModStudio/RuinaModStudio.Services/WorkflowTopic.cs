using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Text.Json;

namespace RuinaModStudio.Services;

internal sealed record WorkflowTopic(string Title, string Page, string Steps, string Output, string Limit, string? Member = null, string? Sample = null, string? Feature = null, string? Table = null)
{
	internal static IReadOnlyList<WorkflowTopic> All => Topics.Value;

	internal InvitationTable? Destination
	{
		get
		{
			if (Table != null)
			{
				return InvitationTable.Tables.Single((InvitationTable t) => t.Key == Table);
			}
			return null;
		}
	}

	private static readonly Lazy<WorkflowTopic[]> Topics = new Lazy<WorkflowTopic[]>(() =>
	{
		using Stream utf8Json = typeof(WorkflowTopic).Assembly.GetManifestResourceStream("RuinaModStudio.WorkflowGuide.json") ?? throw new InvalidDataException("缺少制作流程对照资料。");
		return JsonSerializer.Deserialize<WorkflowTopic[]>(utf8Json) ?? throw new InvalidDataException("制作流程对照资料无效。");
	});

	public override string ToString()
	{
		return Title;
	}

	internal bool Available(Func<string, bool> enabled)
	{
		if (enabled(Page))
		{
			if (Feature != null)
			{
				return enabled(Feature);
			}
			return true;
		}
		return false;
	}

	internal string Route(string pageName)
	{
		if (!(Destination == null))
		{
			return pageName + "  ›  " + Destination.Label;
		}
		return pageName;
	}

	internal bool Matches(string[] terms, string pageName)
	{
		if (terms.Length == 0)
		{
			return true;
		}
		string text = $"{Title} {Route(pageName)} {Steps} {Output} {Limit} {Member} {Sample}";
		return terms.All((string term) => text.Contains(term, StringComparison.OrdinalIgnoreCase));
	}
}
