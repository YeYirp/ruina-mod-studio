using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Text;

namespace RuinaModStudio.Services;

internal sealed class LogCursor(string path)
{
	private long offset;

	private byte[] boundary = Array.Empty<byte>();

	private readonly List<LogEvent> events = new List<LogEvent>();

	private int line;

	private bool uncommitted;

	private int oldCount;

	private LogEvent? last;

	private readonly MemoryStream pending = new MemoryStream();

	internal bool Restarted { get; private set; }

	internal long Position => offset;

	internal List<LogEvent>? Poll()
	{
		using FileStream fileStream = new FileStream(path, FileMode.Open, FileAccess.Read, FileShare.ReadWrite | FileShare.Delete);
		long length = fileStream.Length;
		if (length > 67108864)
		{
			throw new IOException("追踪上限为 64 MiB，请选择较小的日志。");
		}
		Restarted = length < offset;
		if (!Restarted && boundary.Length != 0)
		{
			byte[] array = new byte[boundary.Length];
			fileStream.Position = offset - array.Length;
			fileStream.ReadExactly(array);
			Restarted = !array.SequenceEqual(boundary);
		}
		if (Restarted)
		{
			offset = 0L;
			line = 0;
			events.Clear();
			pending.SetLength(0L);
			uncommitted = false;
		}
		if (length == offset && !Restarted)
		{
			return null;
		}
		if (uncommitted)
		{
			if (events.Count > oldCount)
			{
				events.RemoveAt(oldCount);
			}
			if (last != null)
			{
				List<LogEvent> list = events;
				list[list.Count - 1] = last;
			}
			line--;
			uncommitted = false;
		}
		fileStream.Position = offset;
		byte[] array2 = new byte[32768];
		while (offset < length)
		{
			int num = (int)Math.Min(length - offset, array2.Length);
			fileStream.ReadExactly(array2, 0, num);
			int num2 = 0;
			for (int i = 0; i < num; i++)
			{
				if (array2[i] == 10)
				{
					pending.Write(array2, num2, i - num2);
					Append();
					pending.SetLength(0L);
					num2 = i + 1;
				}
			}
			pending.Write(array2, num2, num - num2);
			if (pending.Length > 1048576)
			{
				throw new IOException("日志单行超过 1 MiB，请先分段。");
			}
			offset += num;
		}
		if (pending.Length != 0L)
		{
			uncommitted = true;
			oldCount = events.Count;
			last = events.LastOrDefault();
			Append();
		}
		boundary = new byte[Math.Min(offset, 256L)];
		fileStream.Position = offset - boundary.Length;
		fileStream.ReadExactly(boundary);
		return events.ToList();
	}

	private void Append()
	{
		string text = Encoding.UTF8.GetString(pending.GetBuffer(), 0, (int)pending.Length).TrimEnd('\r');
		if (++line == 1)
		{
			if (text.Contains('\0'))
			{
				throw new IOException("追踪需要 UTF-8 日志。其他编码请使用手动读取。");
			}
			text = text.TrimStart('\ufeff');
		}
		if (LocalLogs.Signals.IsMatch(text))
		{
			if (events.Count >= 50000)
			{
				throw new IOException("事件超过五万条，请分段追踪。");
			}
			events.Add(new LogEvent(text.Trim(), line, ""));
		}
		LogEvent logEvent = events.LastOrDefault();
		if ((object)logEvent != null && line - logEvent.Line < 16 && logEvent.Detail.Length < 8192)
		{
			List<LogEvent> list = events;
			list[list.Count - 1] = logEvent with
			{
				Detail = logEvent.Detail + text.Substring(0, Math.Min(1024, text.Length)) + Environment.NewLine
			};
		}
	}
}
