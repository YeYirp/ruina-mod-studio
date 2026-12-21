using System;
using System.Collections.Generic;
using System.IO;
using System.IO.Compression;
using System.Linq;
using System.Text;
using System.Xml;
using System.Xml.Linq;
using Microsoft.VisualBasic.FileIO;

namespace RuinaModStudio.Services;

internal sealed record ScriptLine(string Speaker, string Text, string Role = "", string Voice = "", string Background = "", string Music = "", string Model = "", string Filter = "", string Sound = "", string Transition = "", string Actor = "", string Face = "", string Position = "")
{
	internal static readonly string[] Header = new string[13]
	{
		"说话人", "对白", "称号", "语音", "背景", "配乐", "模型", "滤镜", "音效", "背景切换",
		"角色", "表情", "位置"
	};

	public override string ToString()
	{
		return $"{Speaker}    {Text.ReplaceLineEndings(" ")}    {Background}    {Music}";
	}

	internal static IEnumerable<string[]> Excel(string path, int columns = 7)
	{
		ZipArchive zip = ZipFile.OpenRead(path);
		try
		{
			XElement xElement = Read("xl/workbook.xml").Descendants().FirstOrDefault((XElement x) => x.Name.LocalName == "sheet") ?? throw new InvalidDataException("工作簿内没有工作表。");
			string id = xElement.Attributes().FirstOrDefault((XAttribute a) => a.Name.LocalName == "id")?.Value;
			string text = Read("xl/_rels/workbook.xml.rels").Elements().Single((XElement x) => x.Attribute("Id")?.Value == id).Attribute("Target")?.Value ?? "";
			text = (text.StartsWith('/') ? text.TrimStart('/') : ("xl/" + text));
			if (!text.StartsWith("xl/worksheets/") || text.Contains(".."))
			{
				throw new InvalidDataException("请使用常规 XLSX 文本工作表。");
			}
			string[] strings = ((zip.GetEntry("xl/sharedStrings.xml") == null) ? Array.Empty<string>() : Read("xl/sharedStrings.xml").Elements().Select(Text).ToArray());
			foreach (XElement item in from x in Read(text).Descendants()
				where x.Name.LocalName == "row"
				select x)
			{
				string[] array = Enumerable.Repeat("", columns).ToArray();
				foreach (XElement item2 in from x in item.Elements()
					where x.Name.LocalName == "c"
					select x)
				{
					string text2 = ((string?)item2.Attribute("r")) ?? "";
					if (text2.Length < 2 || !char.IsDigit(text2[1]) || text2[0] < 'A' || text2[0] - 65 >= columns)
					{
						continue;
					}
					if (item2.Elements().Any((XElement x) => x.Name.LocalName == "f"))
					{
						throw new InvalidDataException("不读取公式，请先在表格中粘贴为值。位置 " + text2);
					}
					string text3 = item2.Elements().FirstOrDefault((XElement x) => x.Name.LocalName == "v")?.Value ?? "";
					string[] array2 = array;
					int num = text2[0] - 65;
					string text4 = (string?)item2.Attribute("t");
					string text5;
					if (!(text4 == "inlineStr"))
					{
						if (text4 == "s")
						{
							if (!int.TryParse(text3, out var result) || result < 0 || result >= strings.Length)
							{
								throw new InvalidDataException("共享文本索引错误 " + text2);
							}
							text5 = strings[result];
						}
						else
						{
							text5 = text3;
						}
					}
					else
					{
						text5 = Text(item2);
					}
					array2[num] = text5;
				}
				yield return array;
			}
		}
		finally
		{
			if (zip != null)
			{
				((IDisposable)zip).Dispose();
			}
		}
		XElement Read(string name)
		{
			ZipArchiveEntry? zipArchiveEntry = zip.GetEntry(name) ?? throw new InvalidDataException("工作簿缺少 " + name);
			if (zipArchiveEntry.Length > 16777216)
			{
				throw new InvalidDataException("工作表过大。");
			}
			using Stream input = zipArchiveEntry.Open();
			using XmlReader reader = XmlReader.Create(input, new XmlReaderSettings
			{
				DtdProcessing = DtdProcessing.Prohibit,
				XmlResolver = null,
				MaxCharactersInDocument = 16777216L
			});
			return XElement.Load(reader);
		}
		static string Text(XElement cell)
		{
			return string.Concat(from x in cell.Descendants()
				where x.Name.LocalName == "t"
				select x.Value);
		}
	}

	internal static IEnumerable<string[]> Csv(string path)
	{
		using TextFieldParser input = new TextFieldParser(path, new UTF8Encoding(encoderShouldEmitUTF8Identifier: false, throwOnInvalidBytes: true), detectEncoding: true)
		{
			HasFieldsEnclosedInQuotes = true,
			TrimWhiteSpace = false
		};
		input.SetDelimiters(",");
		while (!input.EndOfData)
		{
			yield return input.ReadFields() ?? Array.Empty<string>();
		}
	}

	internal static ScriptLine[] Read(string path, bool commands = false)
	{
		if (new FileInfo(path).Length > 16777216)
		{
			throw new InvalidDataException("剧本文件超过 16 MiB。");
		}
		return Parse(Path.GetExtension(path).ToLowerInvariant() switch
		{
			".csv" => Csv(path), 
			".xlsx" => Excel(path, Header.Length), 
			".txt" => from line in File.ReadLines(path, new UTF8Encoding(encoderShouldEmitUTF8Identifier: false, throwOnInvalidBytes: true))
				select new string[1] { line }, 
			_ => throw new InvalidDataException("请选择 TXT、CSV 或 XLSX。"), 
		}, Path.GetExtension(path).Equals(".txt", StringComparison.OrdinalIgnoreCase), commands);
	}

	internal static ScriptLine[] Parse(IEnumerable<string[]> rows, bool plain, bool commands)
	{
		List<ScriptLine> list = new List<ScriptLine>();
		int num = 0;
		foreach (string[] row2 in rows)
		{
			num++;
			string[] row = row2;
			if (plain)
			{
				string text = row2[0].Trim();
				if (text.Length == 0)
				{
					continue;
				}
				row = Enumerable.Repeat("", Header.Length).ToArray();
				if (commands && text.StartsWith("@[", StringComparison.Ordinal))
				{
					int num2 = text.IndexOf(']');
					if (num2 < 0)
					{
						throw new InvalidDataException($"第 {num} 行指令缺少 ]。");
					}
					string[] array = text.Substring(2, num2 - 2).Split(';', '；');
					foreach (string text2 in array)
					{
						int num3 = text2.IndexOf('=');
						int num4 = ((num3 < 1) ? (-1) : Array.IndexOf(Header, text2.Substring(0, num3).Trim()));
						if (num4 < 2 || row[num4] != "" || string.IsNullOrWhiteSpace(text2.Substring(num3 + 1)))
						{
							throw new InvalidDataException($"第 {num} 行指令未知、为空或重复。请检查 {text2}");
						}
						row[num4] = text2.Substring(num3 + 1).Trim();
					}
					text = text.Substring(num2 + 1).Trim();
					if (text == "")
					{
						throw new InvalidDataException($"第 {num} 行指令后缺少对白。");
					}
				}
				int num5 = text.IndexOfAny(new char[2] { '：', ':' });
				if (num5 > 0)
				{
					row[0] = text.Substring(0, num5).Trim();
					row[1] = text.Substring(num5 + 1).Trim();
				}
				else
				{
					row[1] = text;
				}
			}
			if (row.All(string.IsNullOrWhiteSpace) || (num == 1 && row.Length > 1 && row[1] == "对白" && row[0] == "说话人"))
			{
				continue;
			}
			if (row.Length < 2 || row.Length > Header.Length || (!commands && row.Skip(7).Any((string x) => x != "")) || string.IsNullOrWhiteSpace(row[1]))
			{
				throw new InvalidDataException($"第 {num} 行缺少对白或列数有误。请按模板准备 2～7 列，扩展列需开启演出指令。");
			}
			try
			{
				string[] array = row;
				for (int i = 0; i < array.Length; i++)
				{
					XmlConvert.VerifyXmlChars(array[i]);
				}
			}
			catch (XmlException innerException)
			{
				throw new InvalidDataException($"第 {num} 行包含 XML 不支持的字符。", innerException);
			}
			if (At(10) == "" && (At(11) != "" || At(12) != ""))
			{
				throw new InvalidDataException($"第 {num} 行指定了表情或位置，请同时指定角色。");
			}
			list.Add(new ScriptLine(row[0], row[1], At(2), At(3), At(4), At(5), At(6), At(7), At(8), At(9), At(10), At(11), At(12)));
			if (list.Count > 5000)
			{
				throw new InvalidDataException("每次最多导入 5000 行。");
			}
			string At(int index)
			{
				return row.ElementAtOrDefault(index) ?? "";
			}
		}
		if (list.Count == 0)
		{
			throw new InvalidDataException("未读到任何对白。");
		}
		return list.ToArray();
	}

	internal static void Append(StoryPair story, IEnumerable<ScriptLine> lines)
	{
		ScriptLine[] array = lines.ToArray();
		XElement xElement = story.Text.Descendants("Place").LastOrDefault() ?? throw new InvalidDataException("剧情缺少场景。");
		XElement xElement2 = ((array.Length == 0) ? null : story.EmptyFirstLine);
		int num = ((xElement2 == null) ? checked((from x in story.Lines.Concat(story.Effect.Elements("Dialogue"))
			select int.Parse(StoryPair.Id(x))).DefaultIfEmpty(-1).Max() + 1) : 0);
		if (num > int.MaxValue - array.Length)
		{
			throw new InvalidDataException("剧情 ID 超出范围。");
		}
		List<XElement> list = new List<XElement>();
		List<XElement> list2 = new List<XElement>();
		ScriptLine[] array2 = array;
		foreach (ScriptLine scriptLine in array2)
		{
			int num3 = num++;
			list2.Add(new XElement("Dialog", new XAttribute("ID", num3), new XAttribute("Model", scriptLine.Model), new XElement("Teller", scriptLine.Speaker), new XElement("Title", scriptLine.Role), new XElement("VoiceFile", scriptLine.Voice), new XElement("Content", scriptLine.Text)));
			if (scriptLine.Background != "" || scriptLine.Music != "" || scriptLine.Filter != "" || scriptLine.Sound != "" || scriptLine.Transition != "" || scriptLine.Actor != "")
			{
				list.Add(new XElement("Dialogue", new XAttribute("ID", num3), (scriptLine.Background == "") ? null : new XElement("Bg", new XAttribute("Src", scriptLine.Background)), (scriptLine.Filter == "") ? null : new XElement("Filter", new XAttribute("Src", scriptLine.Filter)), (scriptLine.Music == "") ? null : new XElement("Bgm", new XAttribute("Src", scriptLine.Music), new XAttribute("Effect", "On"), new XAttribute("PrevBgm", "Off")), (scriptLine.Actor == "") ? null : new XElement("CharacterList", new XElement("Character", new XAttribute("Name", scriptLine.Actor), new XAttribute("Pos", (scriptLine.Position == "") ? "L1" : scriptLine.Position), (scriptLine.Face == "") ? null : new XAttribute("Face", scriptLine.Face), new XAttribute("Emotion", "NONE"), new XAttribute("Telling", "true"))), (scriptLine.Sound == "") ? null : new XElement("EffectSound", scriptLine.Sound), (scriptLine.Transition == "") ? null : new XElement("BgChangeState", scriptLine.Transition)));
			}
		}
		xElement2?.Remove();
		xElement.Add(list2);
		XElement xElement3 = story.Effect.Element("CG");
		if (xElement3 != null)
		{
			xElement3.AddBeforeSelf(list);
		}
		else
		{
			story.Effect.Add(list);
		}
	}
}
