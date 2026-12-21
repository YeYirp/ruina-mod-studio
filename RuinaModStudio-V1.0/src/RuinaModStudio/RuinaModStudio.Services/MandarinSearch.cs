using System;
using System.Collections.Generic;
using System.IO;
using System.Text;

namespace RuinaModStudio.Services;

internal static class MandarinSearch
{
	private static readonly Lazy<Dictionary<char, string>> Readings = new Lazy<Dictionary<char, string>>(() =>
	{
		using Stream stream = typeof(MandarinSearch).Assembly.GetManifestResourceStream("RuinaModStudio.Mandarin");
		using StreamReader streamReader = new StreamReader(stream);
		Dictionary<char, string> dictionary = new Dictionary<char, string>();
		while (true)
		{
			string text = streamReader.ReadLine();
			if (text == null || text.Length <= 1)
			{
				break;
			}
			dictionary[text[0]] = text.Substring(1);
		}
		return dictionary;
	});

	internal static string Spell(string name)
	{
		StringBuilder stringBuilder = new StringBuilder();
		StringBuilder stringBuilder2 = new StringBuilder();
		foreach (char c in name)
		{
			if (Readings.Value.TryGetValue(c, out string value))
			{
				stringBuilder.Append(value);
				stringBuilder2.Append(value[0]);
			}
			else if (char.IsAsciiLetterOrDigit(c))
			{
				stringBuilder.Append(c);
				stringBuilder2.Append(c);
			}
		}
		return stringBuilder.Append(' ').Append(stringBuilder2).ToString();
	}
}
