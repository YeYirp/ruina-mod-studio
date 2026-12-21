using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Threading;
using System.Threading.Tasks;
using RuinaModStudio.Models;

namespace RuinaModStudio.Services;

internal static class ProjectSearchService
{
	private enum ScanResult
	{
		Ignored,
		Complete,
		Truncated
	}

	internal const int MaxResults = 500;

	internal const int MaxQueryLength = 512;

	private const int Context = 24;

	private static readonly HashSet<string> ExtraCaches = new HashSet<string>(StringComparer.OrdinalIgnoreCase) { ".idea", ".cache", ".vscode", "__MACOSX" };

	public static Task<ProjectSearchReport> SearchAsync(ModProject project, ProjectSearchQuery query, CancellationToken token = default(CancellationToken))
	{
		return Task.Run(() => Search(project, query, token), token);
	}

	private static ProjectSearchReport Search(ModProject project, ProjectSearchQuery query, CancellationToken token)
	{
		if (string.IsNullOrWhiteSpace(query.Text) || query.Text.IndexOfAny('\r', '\n') >= 0)
		{
			throw new ArgumentException("请输入单行搜索文本。");
		}
		if (query.Text.Length > 512)
		{
			throw new ArgumentException($"搜索文本不能超过 {512} 个字符。");
		}
		string text = ModProjectService.ProjectPath(project);
		List<string> list = new List<string>();
		foreach (string item in ModProjectService.EnumerateProjectFiles(text))
		{
			token.ThrowIfCancellationRequested();
			ProjectSearchScope? projectSearchScope = Path.GetExtension(item).ToLowerInvariant() switch
			{
				".xml" => (ProjectSearchScope?)ProjectSearchScope.Xml, 
				".txt" => ProjectSearchScope.Localization, 
				".cs" => ProjectSearchScope.Code, 
				_ => null, 
			};
			if (projectSearchScope.HasValue && (query.Scope == ProjectSearchScope.All || query.Scope == projectSearchScope))
			{
				string relativePath = Path.GetRelativePath(text, item);
				if ((OperatingSystem.IsWindows() || !relativePath.Contains('\\')) && !relativePath.Split(Path.DirectorySeparatorChar).Any(ExtraCaches.Contains))
				{
					list.Add(relativePath);
				}
			}
		}
		List<ProjectSearchHit> list2 = new List<ProjectSearchHit>();
		char[] buffer = new char[16384];
		int num = 0;
		int num2 = 0;
		int num3 = 0;
		foreach (string item2 in list.Order(StringComparer.OrdinalIgnoreCase).ThenBy((string x) => x, StringComparer.Ordinal))
		{
			token.ThrowIfCancellationRequested();
			int count = list2.Count;
			try
			{
				using StreamReader streamReader = File.OpenText(ModProjectService.ProjectPath(project, item2));
				if (streamReader.BaseStream.Length >= int.MaxValue)
				{
					num3++;
					continue;
				}
				ScanResult scanResult = Scan(streamReader, buffer, item2, query, list2, token);
				if (scanResult != ScanResult.Ignored)
				{
					num++;
					if (list2.Count > count)
					{
						num2++;
					}
					if (scanResult == ScanResult.Truncated)
					{
						return new ProjectSearchReport(list2, num, num2, num3, Truncated: true);
					}
				}
			}
			catch (Exception ex) when ((ex is IOException || ex is UnauthorizedAccessException || ex is InvalidDataException) ? true : false)
			{
				list2.RemoveRange(count, list2.Count - count);
				num3++;
			}
		}
		return new ProjectSearchReport(list2, num, num2, num3, Truncated: false);
	}

	private static ScanResult Scan(StreamReader reader, char[] buffer, string relative, ProjectSearchQuery query, List<ProjectSearchHit> hits, CancellationToken token)
	{
		StringComparison comparisonType = (query.CaseSensitive ? StringComparison.Ordinal : StringComparison.OrdinalIgnoreCase);
		bool flag = relative.EndsWith(".txt", StringComparison.OrdinalIgnoreCase) && !relative.StartsWith("LocalizeManager" + Path.DirectorySeparatorChar, StringComparison.OrdinalIgnoreCase);
		if (flag)
		{
			bool flag2;
			switch (Path.GetFileName(relative).ToLowerInvariant())
			{
			case "_battlecards.txt":
			case "_books.txt":
			case "_passivedesc.txt":
				flag2 = true;
				break;
			default:
				flag2 = false;
				break;
			}
			flag = !flag2;
		}
		bool flag3 = flag;
		int num = 1;
		int num2 = 1;
		int num3 = 0;
		bool flag4 = false;
		bool flag5 = false;
		while (true)
		{
			token.ThrowIfCancellationRequested();
			int num4 = reader.ReadBlock(buffer, num3, buffer.Length - num3);
			if (num4 == 0)
			{
				if (!flag3)
				{
					return ScanResult.Complete;
				}
				return ScanResult.Ignored;
			}
			Span<char> span = buffer.AsSpan(0, num3 + num4);
			if (flag3)
			{
				Span<char> span2 = span.TrimStart();
				if (!span2.IsEmpty)
				{
					if (span2[0] != '<')
					{
						break;
					}
					flag3 = false;
				}
			}
			num3 = 0;
			while (!span.IsEmpty)
			{
				int num5 = ((ReadOnlySpan<char>)span).IndexOfAny('\r', '\n');
				Span<char> span3 = ((num5 < 0) ? span : span.Slice(0, num5));
				int num6 = (flag5 ? (-1) : span3.IndexOf(query.Text, comparisonType));
				if (num6 >= 0 && (num5 >= 0 || num6 + query.Text.Length + 48 < span3.Length || reader.EndOfStream))
				{
					if (hits.Count == 500)
					{
						return ScanResult.Truncated;
					}
					hits.Add(Hit(relative, num, num2, span3, num6, query.Text.Length));
					flag5 = true;
				}
				if (num5 < 0)
				{
					if (!flag5)
					{
						num3 = Math.Min(span3.Length, query.Text.Length + 72);
					}
					int num7 = num3;
					span3.Slice(span3.Length - num7).CopyTo(buffer);
					num2 = checked(num2 + span3.Length - num3);
					flag4 = false;
					break;
				}
				if (!flag4 || num5 != 0 || span[num5] != '\n')
				{
					num++;
				}
				flag4 = span[num5] == '\r';
				num2 = 1;
				flag5 = false;
				span = span.Slice(num5 + 1);
			}
		}
		return ScanResult.Ignored;
	}

	private static ProjectSearchHit Hit(string path, int line, int column, ReadOnlySpan<char> text, int index, int length)
	{
		int num = Math.Max(0, index - 24);
		int num2 = Math.Min(text.Length, index + length + 48);
		if (num > 0 && char.IsLowSurrogate(text[num]))
		{
			num++;
		}
		if (num2 < text.Length && char.IsHighSurrogate(text[num2 - 1]))
		{
			num2--;
		}
		string text2 = ((num > 0 || column > 1) ? "…" : "");
		int num3 = num;
		string before = text2 + text.Slice(num3, index - num3).TrimStart().ToString();
		num3 = index + length;
		string after = text.Slice(num3, num2 - num3).TrimEnd().ToString() + ((num2 < text.Length) ? "…" : "");
		return new ProjectSearchHit(path, line, column + index, before, text.Slice(index, length).ToString(), after);
	}
}
