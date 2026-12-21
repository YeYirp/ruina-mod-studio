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
	private static string TermsFile(string source, string target)
	{
		string text = Convert.ToHexString(SHA256.HashData(Encoding.UTF8.GetBytes(source.ToLowerInvariant() + "\n" + target.ToLowerInvariant())));
		return Path.Combine(UserDataFile.StudioDirectory, "Glossaries", text + ".txt");
	}

	internal static Dictionary<string, string> ParseTerms(string text)
	{
		Dictionary<string, string> dictionary = new Dictionary<string, string>(StringComparer.OrdinalIgnoreCase);
		int num = 0;
		if (text.Length > 65536)
		{
			throw new InvalidDataException("术语库最多保存 65536 个字符。");
		}
		string[] array = text.ReplaceLineEndings("\n").Split('\n');
		foreach (string text2 in array)
		{
			num++;
			if (!string.IsNullOrWhiteSpace(text2))
			{
				string[] array2 = text2.Split('=', 2, StringSplitOptions.TrimEntries);
				if (array2.Length != 2 || array2.Any((string x) =>
				{
					int length = x.Length;
					return (length < 1 || length > 160) ? true : false;
				}) || !dictionary.TryAdd(array2[0], array2[1]))
				{
					throw new InvalidDataException($"第 {num} 行原文重复、过长或格式不符，请填写 原文=译文。");
				}
				if (dictionary.Count > 500)
				{
					throw new InvalidDataException("每对语言最多保存 500 个术语。");
				}
			}
		}
		return dictionary;
	}

	internal static string LoadTerms(string source, string target)
	{
		string text = TermsFile(source, target);
		if (!File.Exists(text))
		{
			return "";
		}
		RequireWritableDestination(text);
		if (new FileInfo(text).Length > 262144)
		{
			throw new InvalidDataException("术语文件过大。");
		}
		return File.ReadAllText(text);
	}

	internal static void SaveTerms(string source, string target, string text, string original)
	{
		ParseTerms(text);
		if (LoadTerms(source, target) != original)
		{
			throw new IOException("术语库已在其他窗口更改，请重新打开。");
		}
		UserDataFile.Write(TermsFile(source, target), (Stream s) =>
		{
			s.Write(Encoding.UTF8.GetBytes(text));
		});
	}

	internal TermIssue[] ReviewTerms(ModProject project, string targetLanguage, string text)
	{
		Dictionary<string, string> source = ParseTerms(text);
		ModProject target = TranslationTarget(project, targetLanguage);
		List<TermIssue> list = new List<TermIssue>();
		foreach (TranslationCell cell in TranslationCells(project, target, (string path) => XElement.Load(path, LoadOptions.PreserveWhitespace)))
		{
			if (!string.IsNullOrWhiteSpace(cell.Source))
			{
				string[] array = (from kv in source
					where cell.Source.Contains(kv.Key, StringComparison.OrdinalIgnoreCase) && !cell.Previous.Contains(kv.Value, StringComparison.OrdinalIgnoreCase)
					select kv.Value).ToArray();
				bool flag = string.IsNullOrWhiteSpace(cell.Previous);
				if (flag || array.Length != 0)
				{
					list.Add(new TermIssue(cell.Type.Category, cell.Id, cell.Label, cell.Source, cell.Previous, (flag ? "缺少译文  " : "") + ((array.Length != 0) ? ("建议核对 " + string.Join("、", array)) : "")));
				}
			}
		}
		return list.ToArray();
	}
}
