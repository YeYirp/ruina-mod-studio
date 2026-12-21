using System;
using System.Collections.Generic;
using System.Globalization;
using System.IO;
using System.IO.Compression;
using System.Linq;
using System.Reflection.Metadata;
using System.Reflection.PortableExecutable;
using System.Runtime.InteropServices;
using System.Security.Cryptography;
using System.Text;
using System.Text.Json;
using System.Text.Json.Nodes;
using System.Text.RegularExpressions;
using System.Threading;
using System.Threading.Tasks;
using System.Xml;
using System.Xml.Linq;
using RuinaModStudio.Models;
using RuinaModStudio.StageReview;
using SkiaSharp;

namespace RuinaModStudio.Services;
public sealed partial class ModProjectService
{
	internal static string TranslationPath(ModProject project, string file)
	{
		string fullPath = Path.GetFullPath(file);
		if (!Path.GetExtension(fullPath).Equals(".csv", StringComparison.OrdinalIgnoreCase))
		{
			throw new InvalidDataException("翻译表仅支持 .csv 文件。");
		}
		if (IsLink(fullPath))
		{
			throw new IOException("翻译表不能使用链接文件。");
		}
		string value = Path.TrimEndingDirectorySeparator(Path.GetFullPath(project.RootPath));
		for (DirectoryInfo parent = Directory.GetParent(fullPath); parent != null; parent = parent.Parent)
		{
			if (IsLink(parent.FullName))
			{
				throw new IOException("翻译表不能通过链接目录访问。");
			}
			if (parent.FullName.Equals(value, StringComparison.OrdinalIgnoreCase) || File.Exists(Path.Combine(parent.FullName, "StageModInfo.xml")))
			{
				throw new IOException("请将翻译表放在 Mod 项目目录以外。");
			}
		}
		return fullPath;
	}

	private static string TranslationText(string value)
	{
		return value.Replace("\r\n", "\n").Replace('\r', '\n');
	}

	internal static string CsvSafe(string value)
	{
		bool flag;
		switch (value.TrimStart().FirstOrDefault())
		{
		case '\'':
		case '+':
		case '-':
		case '=':
		case '@':
		case '＋':
		case '－':
		case '＝':
		case '＠':
			flag = true;
			break;
		default:
			flag = false;
			break;
		}
		if (!flag && !value.StartsWith('\t') && !value.StartsWith('\r') && !value.StartsWith('\n'))
		{
			return value;
		}
		return "'" + value;
	}

	private static string CsvLine(IEnumerable<string> fields)
	{
		return string.Join(',', fields.Select((string v) => "\"" + v.Replace("\"", "\"\"") + "\"")) + "\r\n";
	}

	private static IEnumerable<string[]> TranslationRows(string csv, int? width = null)
	{
		int n = 1;
		int i = 0;
		while (i < csv.Length)
		{
			for (; i < csv.Length && csv[i] == '\n'; i++)
			{
			}
			if (i == csv.Length)
			{
				break;
			}
			string[] array = new string[width ?? TranslationHeader.Length];
			for (int j = 0; j < array.Length; j++)
			{
				if (i < csv.Length && csv[i] == '"')
				{
					StringBuilder stringBuilder = new StringBuilder();
					i++;
					while (true)
					{
						int num = csv.IndexOf('"', i);
						if (num < 0)
						{
							throw Invalid();
						}
						stringBuilder.Append(csv, i, num - i);
						i = num + 1;
						if (i == csv.Length || csv[i] != '"')
						{
							break;
						}
						stringBuilder.Append('"');
						i++;
					}
					array[j] = stringBuilder.ToString();
				}
				else
				{
					int num2 = i;
					while (true)
					{
						bool flag = i < csv.Length;
						if (flag)
						{
							char c = csv[i];
							bool flag2 = ((c == '\n' || c == '"' || c == ',') ? true : false);
							flag = !flag2;
						}
						if (!flag)
						{
							break;
						}
						i++;
					}
					int num3 = j;
					int num4 = num2;
					array[num3] = csv.Substring(num4, i - num4);
				}
				char c2 = ((j == array.Length - 1) ? '\n' : ',');
				if ((i < csv.Length) ? (csv[i++] != c2) : (c2 != '\n'))
				{
					throw Invalid();
				}
			}
			yield return array;
			n++;
		}
		InvalidDataException Invalid()
		{
			return new InvalidDataException($"CSV 第 {n} 条记录的引号或列数不正确，请使用逗号分隔的 UTF-8 文件。");
		}
	}

	private ModProject TranslationTarget(ModProject project, string language)
	{
		ModProject modProject = Open(project.RootPath);
		if (string.IsNullOrWhiteSpace(project.Id) || project.Id != modProject.Id || project.DefaultLanguage != modProject.DefaultLanguage)
		{
			throw new InvalidDataException("项目 ID 或默认语言为空或已更改，请先检查项目资料并重新打开项目。");
		}
		try
		{
			modProject.DefaultLanguage = CheckLanguage(language);
		}
		catch (InvalidDataException)
		{
			throw new InvalidDataException("目标语言代码无效，可填写 cn、en、jp、kr 等代码。");
		}
		HashSet<string> hashSet = TranslationTypes.Select((TranslationType t) => Path.GetDirectoryName(ResolveLocalization(project, t.Manifest, t.Folder, t.File))).ToHashSet(StringComparer.OrdinalIgnoreCase);
		HashSet<string> hashSet2 = (from name in TranslationTypes.SelectMany((TranslationType t) => t.DataFiles).Append("BookStory.xml")
			select Path.GetDirectoryName(DataPath(project, name))).ToHashSet(StringComparer.OrdinalIgnoreCase);
		hashSet2.Add(Path.TrimEndingDirectorySeparator(Path.GetFullPath(project.RootPath)));
		TranslationType[] translationTypes = TranslationTypes;
		foreach (TranslationType translationType in translationTypes)
		{
			string directoryName = Path.GetDirectoryName(ResolveLocalization(modProject, translationType.Manifest, translationType.Folder, translationType.File));
			if (hashSet.Contains(directoryName))
			{
				throw new InvalidDataException("目标语言不能与源语言相同或共用目录。请检查语言代码与本地化清单中的 {0} 占位符。");
			}
			if (hashSet2.Contains(directoryName))
			{
				throw new InvalidDataException("目标语言目录不能指向 Mod 根目录或书页、被动的数据目录。");
			}
		}
		return modProject;
	}

	private IEnumerable<string> TranslationFiles(ModProject project, ModProject target)
	{
		yield return ProjectPath(project, "StageModInfo.xml");
		string text = ProjectPath(project, "StageModLocalizeInfo.xml");
		if (File.Exists(text))
		{
			yield return text;
		}
		TranslationType[] translationTypes = TranslationTypes;
		foreach (TranslationType type in translationTypes)
		{
			foreach (string item in type.DataFiles.Select((string name) => DataPath(project, name)).Where(File.Exists))
			{
				yield return item;
			}
			ModProject[] array = new ModProject[2] { project, target };
			foreach (ModProject project2 in array)
			{
				foreach (string item2 in LocalizationFiles(project2, type.Manifest, type.Folder, type.File))
				{
					yield return item2;
				}
			}
		}
	}

	private IEnumerable<TranslationCell> TranslationCells(ModProject project, ModProject target, Func<string, XElement> read)
	{
		TranslationType[] translationTypes = TranslationTypes;
		for (int i = 0; i < translationTypes.Length; i++)
		{
			var type = translationTypes[i];
			var fallback = ResolveLocalization(target, type.Manifest, type.Folder, type.File);
			Dictionary<string, (string Path, XElement Node)> originals = Index(project);
			Dictionary<string, (string Path, XElement Node)> translated = Index(target);
			HashSet<string> seen = new HashSet<string>();
			foreach (string path in type.DataFiles.Select((string file) => DataPath(project, file)).Where(File.Exists))
			{
				foreach (XElement record in read(path).Elements(type.RecordName))
				{
					string id = ((type.RecordName == "Book") ? BookTextKey(record) : (record.Attribute("ID")?.Value.Trim() ?? ""));
					if (id.Length == 0)
					{
						throw new InvalidDataException(path + " 中包含空 ID。");
					}
					if (!seen.Add(id))
					{
						if (!(type.RecordName == "Book"))
						{
							throw new InvalidDataException(path + " 中 ID " + id + " 重复。");
						}
						continue;
					}
					originals.TryGetValue(id, out var original);
					translated.TryGetValue(id, out var current);
					string[] fields = type.Fields;
					foreach (string text in fields)
					{
						XElement xElement = current.Node?.Element(text);
						XElement xElement2 = original.Node?.Element(text);
						if ((xElement != null && xElement.Nodes().Any((XNode n) => !(n is XText))) || (xElement != null && xElement.ElementsAfterSelf(text).Any()) || (xElement2 != null && xElement2.ElementsAfterSelf(text).Any()))
						{
							throw new InvalidDataException($"{type.Category} {id} 的 {text} 包含子节点或重复字段，请在 XML 工作台检查。");
						}
						string value = xElement2?.Value ?? record.Element((text == "Desc") ? "Desc" : "Name")?.Value ?? "";
						yield return new TranslationCell(type, id, text, TranslationText(value), TranslationText(xElement?.Value ?? ""), current.Path ?? fallback, current.Node);
					}
					original = default;
					current = default;
				}
			}
			Dictionary<string, (string Path, XElement Node)> Index(ModProject language)
			{
				Dictionary<string, (string, XElement)> dictionary = new Dictionary<string, (string, XElement)>();
				HashSet<string> hashSet = new HashSet<string>(StringComparer.OrdinalIgnoreCase);
				foreach (string item in LocalizationFiles(language, type.Manifest, type.Folder, type.File))
				{
					if (!hashSet.Add(item))
					{
						throw new InvalidDataException("存在仅大小写不同的本地化文件：" + item);
					}
					XElement xElement3 = read(item);
					if (Path.GetFileName(item).Equals(type.File, StringComparison.OrdinalIgnoreCase))
					{
						if (xElement3.Name != type.Tag + "Root")
						{
							throw new InvalidDataException(item + " 的根节点应为 " + type.Tag + "Root。");
						}
						if (language == target)
						{
							fallback = item;
						}
					}
					foreach (XElement item2 in xElement3.Descendants(type.Tag))
					{
						string text2 = item2.Attribute(type.Key)?.Value.Trim() ?? "";
						if (text2.Length == 0 || !dictionary.TryAdd(text2, (item, item2)))
						{
							throw new InvalidDataException($"{language.DefaultLanguage} 的{type.Category}文本 ID「{text2}」为空或重复。");
						}
					}
				}
				return dictionary;
			}
		}
	}

	public int ExportTranslations(ModProject project, string targetLanguage, string csvPath)
	{
		string path = TranslationPath(project, csvPath);
		ModProject modProject = TranslationTarget(project, targetLanguage);
		StringBuilder stringBuilder = new StringBuilder("\ufeff").Append(CsvLine(TranslationHeader));
		int num = 0;
		foreach (TranslationCell item in TranslationCells(project, modProject, (string uri) => XElement.Load(uri, LoadOptions.PreserveWhitespace)))
		{
			string[] array = item.Metadata(project, modProject.DefaultLanguage, CsvSafe(item.Previous));
			int num2 = 0;
			string[] array2 = new string[1 + array.Length];
			ReadOnlySpan<string> readOnlySpan = new ReadOnlySpan<string>(array);
			readOnlySpan.CopyTo(new Span<string>(array2).Slice(num2, readOnlySpan.Length));
			num2 += readOnlySpan.Length;
			array2[num2] = "";
			stringBuilder.Append(CsvLine(new _003C_003Ez__ReadOnlyArray<string>(array2)));
			if (stringBuilder.Length > 33554432)
			{
				throw new InvalidDataException("翻译表超过 32 MiB。");
			}
			num++;
		}
		if (num == 0)
		{
			throw new InvalidDataException("当前项目没有可导出的书页或被动。");
		}
		string text = stringBuilder.ToString();
		if (Encoding.UTF8.GetByteCount(text) > 33554432)
		{
			throw new InvalidDataException("翻译表超过 32 MiB。");
		}
		WriteOutput(path, text, ".csv");
		return num;
	}

	public TranslationPlan PreviewTranslations(ModProject project, string csvPath)
	{
		string path = TranslationPath(project, csvPath);
		if (new FileInfo(path).Length > 33554432)
		{
			throw new InvalidDataException("翻译表超过 32 MiB。");
		}
		byte[] array = File.ReadAllBytes(path);
		byte[] digest = SHA256.HashData(array);
		string value;
		try
		{
			value = new UTF8Encoding(encoderShouldEmitUTF8Identifier: false, throwOnInvalidBytes: true).GetString(array).TrimStart('\ufeff');
		}
		catch (DecoderFallbackException)
		{
			throw new InvalidDataException("翻译表需要以 UTF-8 编码保存。");
		}
		EditBatch batch;
		Dictionary<string, XElement> docs;
		using (IEnumerator<string[]> enumerator = TranslationRows(TranslationText(value)).GetEnumerator())
		{
			if (!enumerator.MoveNext() || !enumerator.Current.SequenceEqual(TranslationHeader))
			{
				throw new InvalidDataException("翻译表表头不匹配，请使用本工具导出的 CSV，保留原始列和顺序。");
			}
			if (!enumerator.MoveNext())
			{
				throw new InvalidDataException("翻译表没有数据行。");
			}
			batch = new EditBatch(this, project, "导入翻译表");
			docs = new Dictionary<string, XElement>();
			Read(ProjectPath(project, "StageModInfo.xml"));
			string text = ProjectPath(project, "StageModLocalizeInfo.xml");
			if (File.Exists(text))
			{
				Read(text);
			}
			ModProject target = TranslationTarget(project, enumerator.Current[2]);
			string sourceLanguage = project.DefaultLanguage;
			string projectId = project.Id;
			string[] files = TranslationFiles(project, target).ToArray();
			Dictionary<(string, string, string), TranslationCell> dictionary = TranslationCells(project, target, Read).ToDictionary((TranslationCell c) => (Category: c.Type.Category, CsvSafe(c.Id), Label: c.Label));
			List<TranslationChange> list = new List<TranslationChange>();
			Dictionary<(string, string), XElement> dictionary2 = new Dictionary<(string, string), XElement>();
			int num = 1;
			int num2 = 0;
			int num3 = 0;
			do
			{
				num++;
				string[] current = enumerator.Current;
				if (!dictionary.Remove((current[3], current[4], current[5]), out var value2))
				{
					throw new InvalidDataException($"第 {num} 条记录重复或不属于此项目，请检查类别、文本 ID 和字段。");
				}
				if (!((ReadOnlySpan<string>)current.AsSpan(0, current.Length - 1)).SequenceEqual((ReadOnlySpan<string>)value2.Metadata(project, target.DefaultLanguage, current[7])))
				{
					throw new InvalidDataException($"第 {num} 条记录与项目或原文不匹配，请重新导出并只填写「新译文」。");
				}
				string text2 = current[^1];
				if (text2.StartsWith('\'') && CsvSafe(text2.Substring(1)) == text2)
				{
					text2 = text2.Substring(1);
				}
				if (string.IsNullOrWhiteSpace(text2))
				{
					num2++;
					continue;
				}
				if (text2 == value2.Previous)
				{
					num3++;
					continue;
				}
				if (current[7] != CsvSafe(value2.Previous))
				{
					throw new InvalidDataException($"第 {num} 条记录的已有译文已更改，请重新导出并核对。");
				}
				try
				{
					XmlConvert.VerifyXmlChars(text2);
				}
				catch (XmlException)
				{
					throw new InvalidDataException($"第 {num} 条译文包含 XML 不支持的字符。");
				}
				TranslationType type = value2.Type;
				XElement value3 = value2.Entry;
				string tag;
				if (value3 == null && !dictionary2.TryGetValue((value2.Path, value2.Id), out value3))
				{
					string rootTag = type.Tag + "Root";
					if (!docs.TryGetValue(value2.Path, out XElement value4))
					{
						value4 = (docs[value2.Path] = batch.Xml(value2.Path, rootTag, () => new XElement(rootTag)));
					}
					tag = type.Tag;
					XElement xElement2;
					if (tag == "BattleCardDesc")
					{
						xElement2 = Child(value4, "cardDescList");
					}
					else
					{
						xElement2 = ((!(tag == "BookDesc")) ? value4 : Child(value4, "bookDescList"));
					}
					XElement xElement3 = xElement2;
					value3 = (dictionary2[(value2.Path, value2.Id)] = new XElement(type.Tag, new XAttribute(type.Key, value2.Id)));
					xElement3.Add(value3);
				}
				string field = value2.Field;
				if (field == "Name")
				{
					tag = "Desc";
				}
				else
				{
					tag = ((!(field == "BookName")) ? null : "TextList");
				}
				string text3 = tag;
				if (text3 != null && value3.Element(value2.Field) == null)
				{
					XElement xElement5 = value3.Element(text3);
					if (xElement5 != null)
					{
						xElement5.AddBeforeSelf(new XElement(value2.Field, text2));
						goto IL_05b0;
					}
				}
				Field(value3, value2.Field, text2);
				goto IL_05b0;
				IL_05b0:
				if (type.Tag == "BookDesc" && value2.Entry == null)
				{
					Child(value3, "TextList");
				}
				list.Add(new TranslationChange(num, type.Category, value2.Id, value2.Label, value2.Source, value2.Previous, text2, Path.GetRelativePath(project.RootPath, value2.Path)));
			}
			while (enumerator.MoveNext());
			return new TranslationPlan
			{
				SourceLanguage = project.DefaultLanguage,
				TargetLanguage = target.DefaultLanguage,
				Changes = list.AsReadOnly(),
				Empty = num2,
				Unchanged = num3,
				Commit = (ModProject modProject) =>
				{
					if (modProject != project || modProject.Id != projectId || modProject.DefaultLanguage != sourceLanguage || !files.SequenceEqual(TranslationFiles(modProject, target)))
					{
						throw new IOException("项目或本地化文件列表已更改，请重新预览。");
					}
					using FileStream source = File.OpenRead(TranslationPath(modProject, path));
					if (!((ReadOnlySpan<byte>)digest.AsSpan()).SequenceEqual((ReadOnlySpan<byte>)SHA256.HashData(source)))
					{
						throw new IOException("CSV 在预览后已更改，请重新预览。");
					}
					batch.Commit();
				}
			};
		}
		XElement Read(string file)
		{
			if (!docs.TryGetValue(file, out XElement value5))
			{
				return docs[file] = batch.Xml(file);
			}
			return value5;
		}
	}

	public void ApplyTranslations(ModProject project, TranslationPlan plan, bool allowOverwrite = false)
	{
		if (!allowOverwrite && plan.Changes.Any((TranslationChange c) => c.Overwrites))
		{
			throw new InvalidDataException("本次导入会替换已有译文，请先在预览中确认。");
		}
		if (plan.Changes.Count > 0)
		{
			plan.Commit(project);
		}
	}
}
