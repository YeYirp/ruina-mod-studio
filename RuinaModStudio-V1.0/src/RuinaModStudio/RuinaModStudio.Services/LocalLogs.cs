using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Text;
using System.Text.RegularExpressions;

namespace RuinaModStudio.Services;

internal static class LocalLogs
{
	internal static readonly Regex Signals = new Regex("exception|\\berror\\b|\\bfatal\\b|\\bwarning\\b|failed to|could not load|错误|警告|异常", RegexOptions.IgnoreCase);

	public static List<LogEvent> Read(string path)
	{
		using FileStream fileStream = new FileStream(path, FileMode.Open, FileAccess.Read, FileShare.ReadWrite | FileShare.Delete);
		if (fileStream.Length > 67108864)
		{
			throw new InvalidDataException("日志超过 64 MiB，请选择较小的日志分段。");
		}
		using StreamReader streamReader = new StreamReader(fileStream, Encoding.UTF8, detectEncodingFromByteOrderMarks: true);
		int num = 0;
		int first = 0;
		string title = null;
		StringBuilder detail = new StringBuilder();
		List<LogEvent> result = new List<LogEvent>();
		while (true)
		{
			string text = streamReader.ReadLine();
			if (text == null)
			{
				break;
			}
			num++;
			if (Signals.IsMatch(text))
			{
				Flush();
				title = text.Trim();
				first = num;
				if (result.Count >= 50000)
				{
					throw new InvalidDataException("事件超过五万条，请分段读取。");
				}
			}
			if (title != null && num - first < 16 && detail.Length < 8192)
			{
				detail.AppendLine(text.Substring(0, Math.Min(1024, text.Length)));
			}
		}
		Flush();
		return result;
		void Flush()
		{
			if (title != null)
			{
				result.Add(new LogEvent(title, first, detail.ToString()));
			}
			detail.Clear();
		}
	}

	public static IEnumerable<LogEvent> Group(IEnumerable<LogEvent> entries)
	{
		return from x in entries
			group x by x.Title into g
			select g.First() with
			{
				Count = g.Count()
			} into e
			orderby e.Count descending
			select e;
	}
}
