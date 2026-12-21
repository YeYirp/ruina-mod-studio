using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Runtime.CompilerServices;
using System.Security.Cryptography;
using System.Text;
using System.Xml.Linq;

namespace RuinaModStudio.Services;

internal static class StoryBoard
{
	internal const string Header = "场景序号,场景名,ID,语言,说话人,称号,原文,译文,语音,模型";

	internal static string[] Associations(StoryPair pair)
	{
		pair.Validate();
		Dictionary<string, int> dictionary = pair.Lines.GroupBy(StoryPair.Id).ToDictionary((IGrouping<string, XElement> g) => g.Key, (IGrouping<string, XElement> g) => g.Count());
		List<string> list = (from p in dictionary
			where p.Value > 1
			select $"ID {p.Key} 在 {p.Value} 个场景中重复，已保护关联演出。").ToList();
		foreach (XElement item in pair.Effect.Elements("Dialogue"))
		{
			if (!dictionary.ContainsKey(StoryPair.Id(item)))
			{
				list.Add("演出 ID " + StoryPair.Id(item) + " 没有关联对白，请核对。");
			}
		}
		return list.ToArray();
	}

	internal static string CueKey(XElement line)
	{
		InlineArray4<string> buffer = default;
		buffer[0] = string.Join("/", from p in line.Ancestors().Reverse()
			select p.ElementsBeforeSelf(p.Name).Count());
		buffer[1] = StoryPair.Id(line);
		buffer[2] = line.Element("Teller")?.Value;
		buffer[3] = line.Element("Content")?.Value;
		string s = string.Join("\n", (ReadOnlySpan<string?>)buffer);
		return Convert.ToHexString(SHA256.HashData(Encoding.UTF8.GetBytes(s)));
	}

	internal static StoryResource[] Missing(IEnumerable<ScriptLine> rows, string[] assets)
	{
		HashSet<string> pictures = new HashSet<string>(StringComparer.OrdinalIgnoreCase);
		HashSet<string> sounds = new HashSet<string>(StringComparer.OrdinalIgnoreCase);
		foreach (string path in assets)
		{
			HashSet<string> hashSet = (ArtStore.Picture(path) ? pictures : sounds);
			hashSet.Add(Path.GetFileName(path));
			hashSet.Add(Path.GetFileNameWithoutExtension(path));
		}
		return (from x in rows.SelectMany((ScriptLine row) => new (string, string)[5]
			{
				("背景", row.Background),
				("语音", row.Voice),
				("配乐", row.Music),
				("音效", row.Sound),
				("模型", row.Model)
			}).Where(((string, string) x) =>
			{
				string item = x.Item2;
				bool flag = (((item != null && item.Length == 0) || item == "None" || item == "Continue") ? true : false);
				bool flag2 = !flag;
				if (flag2)
				{
					string item2 = x.Item1;
					bool flag3 = ((item2 == "背景" || item2 == "模型") ? true : false);
					flag2 = !(flag3 ? pictures : sounds).Contains(x.Item2);
				}
				return flag2;
			})
			group x by x into g
			select new StoryResource(g.Key.Item1, g.Key.Item2, g.Count())).ToArray();
	}

	internal static ScriptLine Match(ScriptLine row, StoryResource resource, string replacement)
	{
		return row with
		{
			Background = Replace("背景", row.Background),
			Voice = Replace("语音", row.Voice),
			Music = Replace("配乐", row.Music),
			Sound = Replace("音效", row.Sound),
			Model = Replace("模型", row.Model)
		};
		string Replace(string type, string key)
		{
			if (!(type == resource.Kind) || !(key == resource.Key))
			{
				return key;
			}
			return replacement;
		}
	}

	internal static IEnumerable<(XElement Line, string[] Cells)> Rows(XElement root, string language)
	{
		int index = 0;
		foreach (XElement place in root.Descendants("Place"))
		{
			index++;
			foreach (XElement item in place.Elements("Dialog"))
			{
				string[] source = new string[10]
				{
					index.ToString(),
					place.Element("PlaceName")?.Value ?? "",
					StoryPair.Id(item),
					language,
					item.Element("Teller")?.Value ?? "",
					item.Element("Title")?.Value ?? "",
					item.Element("Content")?.Value ?? "",
					"",
					item.Element("VoiceFile")?.Value ?? "",
					item.Attribute("Model")?.Value ?? ""
				};
				yield return (Line: item, Cells: source.Select(ModProjectService.CsvSafe).ToArray());
			}
		}
	}

	internal static void Translate(StoryPair pair, string file, string language)
	{
		pair.Validate();
		UserDataFile.Write(file, (Stream stream) =>
		{
			using StreamWriter streamWriter = new StreamWriter(stream, new UTF8Encoding(encoderShouldEmitUTF8Identifier: true), -1, leaveOpen: true);
			streamWriter.WriteLine("场景序号,场景名,ID,语言,说话人,称号,原文,译文,语音,模型");
			foreach (var item2 in Rows(pair.Text, language))
			{
				string[] item = item2.Cells;
				streamWriter.WriteLine(string.Join(",", item.Select((string text) => "\"" + text.Replace("\"", "\"\"") + "\"")));
			}
		}, overwrite: false);
	}
}
