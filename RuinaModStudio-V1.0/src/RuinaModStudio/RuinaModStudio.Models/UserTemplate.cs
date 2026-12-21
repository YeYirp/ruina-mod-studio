using System;
using System.Collections.Generic;
using System.Text.Json;
using System.Text.Json.Serialization;

namespace RuinaModStudio.Models;

public sealed class UserTemplate
{
	public string Id { get; set; } = Guid.NewGuid().ToString("N");

	public string Name { get; set; } = "New Template";

	public string Category { get; set; } = "Card";

	public DateTime CreatedAt { get; set; } = DateTime.Now;

	public DateTime UpdatedAt { get; set; } = DateTime.Now;

	public string Description { get; set; } = "";

	public bool Favorite { get; set; }

	public string[] Tags { get; set; } = Array.Empty<string>();

	public string[] Parameters { get; set; } = Array.Empty<string>();

	[JsonExtensionData]
	public Dictionary<string, JsonElement>? Extra { get; set; }

	public Dictionary<string, string> Fields { get; set; } = new Dictionary<string, string>(StringComparer.OrdinalIgnoreCase);

	public override string ToString()
	{
		return (Favorite ? "★  " : "") + Name + "  ·  " + Category;
	}
}
