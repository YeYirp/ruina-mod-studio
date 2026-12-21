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
	private static string HistoryRoot(ModProject project)
	{
		return Path.TrimEndingDirectorySeparator(Path.GetFullPath(project.RootPath));
	}

	public void ClearHistory(ModProject? project = null)
	{
		lock (EditLock)
		{
			if ((object)history != null)
			{
				history = ((project == null) ? new EditSession(new List<RecordedEdit>()) : history.Without(HistoryRoot(project)));
			}
		}
	}

	public ProjectHistoryState GetHistory(ModProject project)
	{
		lock (EditLock)
		{
			if ((object)history == null)
			{
				return new ProjectHistoryState(null, null, 0, 0, 0L, null);
			}
			string root = HistoryRoot(project);
			RecordedEdit[] array = history.Entries.Where((RecordedEdit e) => EditPathComparer.Equals(root, e.Root)).ToArray();
			int num = array.Count((RecordedEdit e) => e.Applied);
			return new ProjectHistoryState((num == 0) ? null : array[num - 1].Step, (num == array.Length) ? null : array[num].Step, num, array.Length - num, array.Sum((RecordedEdit e) => e.Bytes), EditPathComparer.Equals(history.OversizedRoot, root) ? "本次保存的文件快照超过 32 MiB，文件已保存，当前项目的撤销记录已清空。" : historyWarning);
		}
	}

	public EditHistoryStep Undo(ModProject project)
	{
		return MoveHistory(project, redo: false);
	}

	public EditHistoryStep Redo(ModProject project)
	{
		return MoveHistory(project, redo: true);
	}

	private EditHistoryStep MoveHistory(ModProject project, bool redo)
	{
		lock (EditLock)
		{
			if ((object)history == null)
			{
				throw new InvalidOperationException("尚未启用项目编辑历史。");
			}
			string root = HistoryRoot(project);
			List<RecordedEdit> entries = history.Entries;
			int num = (redo ? entries.FindIndex((RecordedEdit e) => !e.Applied && EditPathComparer.Equals(e.Root, root)) : entries.FindLastIndex((RecordedEdit e) => e.Applied && EditPathComparer.Equals(e.Root, root)));
			if (num < 0)
			{
				throw new InvalidOperationException(redo ? "没有可重做的操作。" : "没有可撤销的操作。");
			}
			RecordedEdit recordedEdit = entries[num];
			RecordedEdit value = recordedEdit with
			{
				Applied = redo
			};
			new EditBatch(this, project).Replay(recordedEdit, redo);
			entries[num] = value;
			return recordedEdit.Step;
		}
	}
}
