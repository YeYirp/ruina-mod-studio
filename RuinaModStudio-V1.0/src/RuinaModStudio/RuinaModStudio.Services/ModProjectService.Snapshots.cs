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
	private static IEnumerable<FileInfo> HistoryFiles()
	{
		string path = PortableLayout.History;
		RequireWritableDestination(path);
		if (!Directory.Exists(path))
		{
			yield break;
		}
		foreach (FileInfo item in new DirectoryInfo(path).EnumerateFiles("*.rhistory"))
		{
			string fileNameWithoutExtension = Path.GetFileNameWithoutExtension(item.Name);
			if (fileNameWithoutExtension.Length == 57 && fileNameWithoutExtension[24] == '-' && fileNameWithoutExtension.Substring(0, 24).All(char.IsAsciiHexDigit) && Guid.TryParseExact(fileNameWithoutExtension.Substring(25), "N", out var _) && !IsLink(item.FullName))
			{
				yield return item;
			}
		}
	}

	internal static AutoEntry[] AutoEntries(ModProject project)
	{
		string key = ProjectKey(project.RootPath) + "-";
		lock (EditLock)
		{
			return (from f in HistoryFiles()
				where f.Name.StartsWith(key, StringComparison.Ordinal)
				orderby f.LastWriteTimeUtc descending
				select new AutoEntry(f.FullName, f.LastWriteTime, f.Length)).ToArray();
		}
	}

	private void TryRecordAutomatic(RecordedEdit? edit)
	{
		if (autoHistoryBytes == 0L)
		{
			return;
		}
		try
		{
			historyWarning = null;
			if (edit != null && edit.Files.Any((FileDelta f) => f.Before != null && f.Artwork == null))
			{
				string key = ProjectKey(edit.Root);
				string text = Path.Combine(PortableLayout.History, $"{key}-{Guid.NewGuid():N}.rhistory");
				UserDataFile.Write(text, (Stream stream) =>
				{
					using ZipArchive zipArchive2 = new ZipArchive(stream, ZipArchiveMode.Create, leaveOpen: true);
					zipArchive2.Comment = "RuinaModStudio/AutoHistory/v1/" + key;
					foreach (FileDelta item in edit.Files.Where((FileDelta x) => x.Before != null && x.Artwork == null))
					{
						using Stream stream2 = zipArchive2.CreateEntry(item.RelativePath, CompressionLevel.Fastest).Open();
						stream2.Write(item.Before);
					}
				}, overwrite: false);
				if (new FileInfo(text).Length > autoHistoryBytes)
				{
					File.Delete(text);
					historyWarning = "本次自动历史超过空间限额，保留已有记录。";
				}
			}
			FileInfo[] array = (from f in HistoryFiles()
				orderby f.LastWriteTimeUtc
				select f).ToArray();
			long num = array.Sum((FileInfo f) => f.Length);
			FileInfo[] array2 = array;
			foreach (FileInfo fileInfo in array2)
			{
				if (num <= autoHistoryBytes)
				{
					break;
				}
				try
				{
					using ZipArchive zipArchive = ZipFile.OpenRead(fileInfo.FullName);
					if (zipArchive.Comment != "RuinaModStudio/AutoHistory/v1/" + fileInfo.Name.Substring(0, 24))
					{
						continue;
					}
				}
				catch (InvalidDataException)
				{
					continue;
				}
				RequireWritableDestination(fileInfo.FullName);
				long length = fileInfo.Length;
				fileInfo.Delete();
				num -= length;
			}
		}
		catch (Exception ex2)
		{
			historyWarning = "自动历史未完整保存或清理，请检查空间和权限。" + ex2.Message;
		}
	}

	internal SnapshotView CompareAutomatic(ModProject project, AutoEntry entry)
	{
		string text = ProjectKey(project.RootPath);
		if (!AutoEntries(project).Contains(entry))
		{
			throw new IOException("历史记录已变化，请刷新列表。");
		}
		RequireWritableDestination(entry.File);
		string text2 = Path.Combine(UserDataFile.StudioDirectory, "Temp", $"history-{Guid.NewGuid():N}");
		PortableLayout.Ensure(text2);
		try
		{
			using ZipArchive zipArchive = ZipFile.OpenRead(entry.File);
			if (zipArchive.Comment != "RuinaModStudio/AutoHistory/v1/" + text || zipArchive.Entries.Count > 10000)
			{
				throw new InvalidDataException("无法识别此自动历史。");
			}
			List<RestoreFile> list = new List<RestoreFile>();
			long num = 33554432L;
			foreach (ZipArchiveEntry entry2 in zipArchive.Entries)
			{
				if (entry2.Length > num)
				{
					throw new InvalidDataException("历史记录过大。");
				}
				num -= entry2.Length;
				string name = entry2.FullName;
				string dest = ProjectPath(project, name);
				string prior = ProjectPath(new ModProject
				{
					RootPath = text2
				}, name);
				Directory.CreateDirectory(Path.GetDirectoryName(prior));
				using (Stream stream = entry2.Open())
				{
					using FileStream fileStream = new FileStream(prior, FileMode.CreateNew, FileAccess.Write, FileShare.None);
					byte[] array = new byte[81920];
					long num2 = entry2.Length;
					while (num2 > 0)
					{
						int num3 = (int)Math.Min(num2, array.Length);
						stream.ReadExactly(array, 0, num3);
						fileStream.Write(array, 0, num3);
						num2 -= num3;
					}
					if (stream.ReadByte() != -1)
					{
						throw new InvalidDataException("历史文件长度异常。");
					}
				}
				string expected = (File.Exists(dest) ? Digest(File.OpenRead(dest)) : null);
				string incoming = Digest(File.OpenRead(prior));
				if (expected == incoming)
				{
					continue;
				}
				bool flag = expected != null && entry2.Length < 524288 && new FileInfo(dest).Length < 524288;
				if (flag)
				{
					bool flag2;
					switch (Path.GetExtension(dest).ToLowerInvariant())
					{
					case ".xml":
					case ".txt":
					case ".cs":
					case ".json":
						flag2 = true;
						break;
					default:
						flag2 = false;
						break;
					}
					flag = flag2;
				}
				string detail = (flag ? V10Features.LineDiff(project.RootPath, text2, name) : $"历史文件大小 {entry2.Length:N0} 字节");
				list.Add(new RestoreFile(name, (expected == null) ? "已移除" : "内容变化", detail, Restore));
				void Restore()
				{
					EditBatch editBatch = new EditBatch(this, project, "恢复历史 " + name);
					editBatch.Restore(dest, expected, prior, incoming);
					editBatch.Commit();
				}
			}
			return new SnapshotView(text2, list);
		}
		catch
		{
			if (Directory.Exists(text2))
			{
				Directory.Delete(text2, recursive: true);
			}
			throw;
		}
	}
}
