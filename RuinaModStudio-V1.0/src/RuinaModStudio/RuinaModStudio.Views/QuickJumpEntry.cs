using System;
using System.Linq;
using System.Security.Cryptography;
using System.Text;
using RuinaModStudio.Services;

namespace RuinaModStudio.Views;

public sealed record QuickJumpEntry(string Kind, string Label, string Detail, string Target, string? Id = null, string? TableKey = null, string Origin = "命令", string Extra = "")
{
	internal CatalogItem? Item { get; init; }

	internal string Context { get; init; } = "";

	internal string Key => _key ?? (_key = Convert.ToHexString(SHA256.HashData(Encoding.UTF8.GetBytes($"{Context}|{Origin}|{Target}|{Kind}|{TableKey}|{Id ?? Label}|{Item?.Source}"))));

	private string? _key;

	private string? _spelling;

	internal int Score(string[] terms, bool phonetic)
	{
		int num = 0;
		foreach (string text in terms)
		{
			if (text.Equals(Id, StringComparison.OrdinalIgnoreCase) || text.Equals(Label, StringComparison.OrdinalIgnoreCase))
			{
				num += 10;
				continue;
			}
			if (Label.StartsWith(text, StringComparison.OrdinalIgnoreCase))
			{
				num += 7;
				continue;
			}
			if (!Label.Contains(text, StringComparison.OrdinalIgnoreCase) && !Kind.Contains(text, StringComparison.OrdinalIgnoreCase))
			{
				string? id = Id;
				if (id == null || !id.Contains(text, StringComparison.OrdinalIgnoreCase))
				{
					if (Detail.Contains(text, StringComparison.OrdinalIgnoreCase) || Extra.Contains(text, StringComparison.OrdinalIgnoreCase))
					{
						num += 2;
						continue;
					}
					if (phonetic && text.All(char.IsAsciiLetterOrDigit) && (_spelling ?? (_spelling = MandarinSearch.Spell(Kind + " " + Label))).Contains(text, StringComparison.OrdinalIgnoreCase))
					{
						num += 3;
						continue;
					}
					return -1;
				}
			}
			num += 5;
		}
		return num;
	}
}
