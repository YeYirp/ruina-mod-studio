using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Text.Json;
using System.Text.RegularExpressions;
using Avalonia.Platform;
using RuinaModStudio.Models;

namespace RuinaModStudio.Services;

internal static class EffectPresetService
{
	private static List<EffectPreset>? _all;

	internal static string PresetsDirectory => Path.Combine(UserDataFile.StudioDirectory, "Presets");

	public static IReadOnlyList<EffectPreset> All
	{
		get
		{
			if (_all != null)
			{
				return _all;
			}
			List<EffectPreset> list = LoadEmbedded();
			try
			{
				string path = Path.Combine(PresetsDirectory, "effect-presets.json");
				if (File.Exists(path))
				{
					List<EffectPreset> list2 = JsonSerializer.Deserialize<List<EffectPreset>>(File.ReadAllText(path));
					if (list2 != null)
					{
						list.AddRange(list2);
					}
				}
			}
			catch
			{
			}
			_all = (from g in list.GroupBy((EffectPreset p) => Normalize(p.Description), StringComparer.OrdinalIgnoreCase)
				select g.First()).ToList();
			return _all;
		}
	}

	public static string CategoryName(string category)
	{
		return category switch
		{
			"page" => "书页使用时效果", 
			"dice" => "骰子效果", 
			"passive" => "被动能力 / 状态", 
			_ => category, 
		};
	}

	private static string Normalize(string text)
	{
		return Regex.Replace(Regex.Replace(text, "\\d+~?\\d*%?", "#"), "[\\s“”\"（）()·、，,；;。：:\\-—~!！?？\\[\\]]", "");
	}

	private static List<EffectPreset> LoadEmbedded()
	{
		try
		{
			using Stream utf8Json = AssetLoader.Open(new Uri("avares://RuinaModStudio/Presets/effect-presets.json"));
			return JsonSerializer.Deserialize<List<EffectPreset>>(utf8Json) ?? new List<EffectPreset>();
		}
		catch
		{
			return new List<EffectPreset>();
		}
	}

	public static void Reload()
	{
		_all = null;
	}
}
