using System;
using System.Collections.Generic;
using System.Globalization;
using System.IO;
using System.Linq;
using System.Text;
using System.Xml;
using System.Xml.Linq;

namespace RuinaModStudio.Views;

internal static class DiceRowCodec
{
	private static readonly string[] Keys = new string[9] { "Min", "Dice", "Type", "Detail", "Motion", "EffectRes", "Script", "Desc", "ActionScript" };

	internal static string FromCard(XElement card)
	{
		return Format(card.Element("BehaviourList")?.Elements("Behaviour").Select((XElement die) => Keys.Select((string key) => ((string?)die.Attribute(key)) ?? "").ToArray()) ?? Array.Empty<string[]>());
	}

	internal static string Format(IEnumerable<string[]> rows)
	{
		return string.Join(Environment.NewLine, rows.Select(FormatRow));
	}

	private static string FormatRow(string[] fields)
	{
		if (!fields.Any((string field) => field.IndexOfAny(new char[4] { '|', '\r', '\n', '\t' }) >= 0))
		{
			return string.Join('|', fields);
		}
		return "@" + string.Join('|', fields.Select((string value) => value.Replace("\\", "\\\\").Replace("|", "\\|").Replace("\r", "\\r")
			.Replace("\n", "\\n")
			.Replace("\t", "\\t")));
	}

	internal static List<string[]> Parse(string source, bool validate = true)
	{
		List<string[]> list = new List<string[]>();
		using StringReader stringReader = new StringReader(source);
		int num = 0;
		while (true)
		{
			string text = stringReader.ReadLine();
			if (text == null)
			{
				break;
			}
			num++;
			if (string.IsNullOrWhiteSpace(text))
			{
				continue;
			}
			string[] array = (text.StartsWith('@') ? UnescapeRow(text, num) : text.Split('|'));
			int num2 = array.Length;
			if ((num2 < 5 || num2 > 9) ? true : false)
			{
				throw new InvalidDataException($"第 {num} 行有 {array.Length} 列。每行需 5 至 9 列，含竖线的文字请在可视化编辑器中填写。");
			}
			if (validate)
			{
				string text2 = Error(array);
				if (text2 != null)
				{
					throw new InvalidDataException($"第 {num} 行：{text2}");
				}
			}
			list.Add(array);
		}
		return list;
	}

	private static string[] UnescapeRow(string line, int lineNumber)
	{
		List<string> list = new List<string>(9);
		StringBuilder stringBuilder = new StringBuilder();
		for (int i = 1; i < line.Length; i++)
		{
			char c = line[i];
			switch (c)
			{
			case '|':
				list.Add(stringBuilder.ToString());
				stringBuilder.Clear();
				continue;
			case '\\':
				if (++i == line.Length)
				{
					throw new InvalidDataException($"第 {lineNumber} 行末尾缺少转义字符。反斜线请写成 \\\\。");
				}
				c = line[i] switch
				{
					'\\' => '\\', 
					'|' => '|', 
					'r' => '\r', 
					'n' => '\n', 
					't' => '\t', 
					_ => throw new InvalidDataException($"第 {lineNumber} 行中有未知转义 \\{line[i]}。反斜线请写成 \\\\。"), 
				};
				break;
			}
			stringBuilder.Append(c);
		}
		list.Add(stringBuilder.ToString());
		return list.ToArray();
	}

	internal static string? Error(string[] fields)
	{
		if (!int.TryParse(fields[0], NumberStyles.Integer, CultureInfo.InvariantCulture, out var result) || !int.TryParse(fields[1], NumberStyles.Integer, CultureInfo.InvariantCulture, out var result2))
		{
			return "最小值和最大值必须是整数。";
		}
		if (result > result2)
		{
			return "最小值不能大于最大值。";
		}
		for (int i = 0; i < fields.Length; i++)
		{
			try
			{
				XmlConvert.VerifyXmlChars(fields[i]);
			}
			catch (XmlException)
			{
				return Keys[i] + " 含有 XML 不支持的字符。";
			}
		}
		return null;
	}
}
