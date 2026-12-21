using System.Collections.Generic;
using System.Text.Json;
using System.Text.Json.Serialization;

namespace RuinaModStudio.Services;

internal sealed record StatusAction(int Op, int Value)
{
	[JsonExtensionData]
	public Dictionary<string, JsonElement>? Extra { get; init; }

	internal string Code()
	{
		return string.Join("\n", FlowNode.Code(new FlowNode[1]
		{
			new FlowNode(Op, Value)
		}));
	}
}
