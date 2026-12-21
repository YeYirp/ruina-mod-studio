using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Security.Cryptography;
using System.Text;
using System.Text.RegularExpressions;
using System.Threading;
using SkiaSharp;

namespace RuinaModStudio.Services;

internal static class PortableStorage
{
	internal const long ThumbnailLimit = 33554432L;

	internal const long DiagnosticLimit = 4194304L;

	private static readonly object Sync = new object();

	private static readonly byte[] ThumbnailHeader = "RuinaModStudio/Thumbnail/1\n"u8.ToArray();

	private static readonly byte[] DiagnosticHeader = "RuinaModStudio/Diagnostic/1\n"u8.ToArray();

	internal static string Thumbs => Path.Combine(UserDataFile.StudioDirectory, "Cache", "Thumbnails");

	internal static string Logs => Path.Combine(UserDataFile.StudioDirectory, "Logs");

	private static bool Owned(FileInfo file, bool images)
	{
		if ((file.Attributes & FileAttributes.ReparsePoint) != 0)
		{
			return false;
		}
		if (!Regex.IsMatch(file.Name, images ? "\\A[A-F0-9]{64}\\.thumb\\z" : "\\Arms-[a-f0-9]{32}\\.log\\z"))
		{
			return false;
		}
		byte[] array = (images ? ThumbnailHeader : DiagnosticHeader);
		if (file.Length < array.Length)
		{
			return false;
		}
		using FileStream fileStream = file.OpenRead();
		byte[] array2 = new byte[array.Length];
		fileStream.ReadExactly(array2);
		return array2.SequenceEqual(array);
	}

	internal static long Trim(bool images, long limit)
	{
		lock (Sync)
		{
			string path = (images ? Thumbs : Logs);
			ModProjectService.RequireWritableDestination(path);
			if (!Directory.Exists(path))
			{
				return 0L;
			}
			FileInfo[] array = (from f in new DirectoryInfo(path).EnumerateFiles()
				where Owned(f, images)
				orderby f.LastWriteTimeUtc
				select f).ToArray();
			long num = array.Sum((FileInfo f) => f.Length);
			FileInfo[] array2 = array;
			foreach (FileInfo fileInfo in array2)
			{
				if (num <= limit)
				{
					break;
				}
				ModProjectService.RequireWritableDestination(fileInfo.FullName);
				long length = fileInfo.Length;
				fileInfo.Delete();
				num -= length;
			}
			return num;
		}
	}

	internal static void RecordDiagnostic(string message)
	{
		lock (Sync)
		{
			string path = Path.Combine(Logs, $"rms-{Guid.NewGuid():N}.log");
			byte[] bytes = Encoding.UTF8.GetBytes(message.Substring(0, Math.Min(message.Length, 65536)));
			Trim(images: false, 4194304L - (long)bytes.Length - DiagnosticHeader.Length);
			UserDataFile.Write(path, (Stream output) =>
			{
				output.Write(DiagnosticHeader);
				output.Write(bytes);
			}, overwrite: false);
		}
	}

	internal static byte[] Thumbnail(string path, bool cache)
	{
		using FileStream fileStream = File.OpenRead(path);
		if (fileStream.Length > 33554432)
		{
			throw new InvalidDataException("图片大于 32 MiB，已跳过缩略图。");
		}
		string text = null;
		if (cache)
		{
			string text2 = Convert.ToHexString(SHA256.HashData(fileStream));
			fileStream.Position = 0L;
			text = Path.Combine(Thumbs, text2 + ".thumb");
			try
			{
				ModProjectService.RequireWritableDestination(text);
				FileInfo fileInfo = new FileInfo(text);
				if (fileInfo.Exists && fileInfo.Length < 1048576 && Owned(fileInfo, images: true))
				{
					using FileStream fileStream2 = fileInfo.OpenRead();
					fileStream2.Position = ThumbnailHeader.Length;
					byte[] array = new byte[32];
					fileStream2.ReadExactly(array);
					byte[] array2 = new byte[fileStream2.Length - fileStream2.Position];
					fileStream2.ReadExactly(array2);
					if (SHA256.HashData(array2).SequenceEqual(array))
					{
						return array2;
					}
				}
			}
			catch (Exception ex) when ((ex is IOException || ex is UnauthorizedAccessException) ? true : false)
			{
				text = null;
			}
		}
		using SKBitmap sKBitmap = ImageEdit.Open(path);
		double num = Math.Min(1.0, 320.0 / (double)Math.Max(sKBitmap.Width, sKBitmap.Height));
		byte[] thumb = new ImageEdit(0, 0, sKBitmap.Width, sKBitmap.Height, Math.Max(1, (int)Math.Round((double)sKBitmap.Width * num)), Math.Max(1, (int)Math.Round((double)sKBitmap.Height * num)), 0, Mirror: false, Flip: false, 0).Render(sKBitmap);
		if (text != null)
		{
			try
			{
				lock (Sync)
				{
					if (!File.Exists(text))
					{
						Trim(images: true, 33554432L - (long)thumb.Length - ThumbnailHeader.Length - 32);
						UserDataFile.Write(text, (Stream output) =>
						{
							output.Write(ThumbnailHeader);
							output.Write(SHA256.HashData(thumb));
							output.Write(thumb);
						}, overwrite: false);
					}
				}
			}
			catch (Exception ex2) when ((ex2 is IOException || ex2 is UnauthorizedAccessException) ? true : false)
			{
			}
		}
		return thumb;
	}

	internal static string Report(ManualResetEventSlim resume, CancellationToken cancel, bool duplicates)
	{
		string root = UserDataFile.StudioDirectory;
		ModProjectService.RequireWritableDestination(root);
		List<string> list = new List<string>();
		List<FileInfo> list2 = new List<FileInfo>();
		if (Directory.Exists(root))
		{
			foreach (FileInfo item in new DirectoryInfo(root).EnumerateFiles("*", new EnumerationOptions
			{
				RecurseSubdirectories = true,
				AttributesToSkip = FileAttributes.ReparsePoint,
				IgnoreInaccessible = true
			}))
			{
				Check();
				list2.Add(item);
			}
		}
		FileInfo[] items = (from n in PortableUpdate.Files
			select new FileInfo(Path.Combine(UserDataFile.BaseDirectory, n)) into f
			where f.Exists && (f.Attributes & FileAttributes.ReparsePoint) == 0
			select f).ToArray();
		list.Add(Row("程序发行文件", items));
		list.Add(Row("自产数据合计", list2));
		ILookup<string, FileInfo> lookup = list2.ToLookup(Category);
		string[] array = new string[8] { "离线组件", "缓存", "日志", "工程", "手动快照", "自动文件历史", "备份及版本回退", "其他数据" };
		foreach (string text in array)
		{
			list.Add(Row(text, lookup[text]));
		}
		if (duplicates)
		{
			list.Add("\n自产数据中内容相同的文件（256 KiB 以上，最多 20 组，每组前 6 项）");
			List<IGrouping<string, FileInfo>> list3 = (from g in (from f in list2
					where f.Length >= 262144
					group f by f.Length into g
					where g.Count() > 1
					select g).SelectMany((IGrouping<long, FileInfo> g) => g.GroupBy(Digest))
				where g.Count() > 1
				select g).Take(20).ToList();
			foreach (IGrouping<string, FileInfo> item2 in list3)
			{
				list.Add(string.Join("\n", item2.Take(6).Select(Rel)) + "\n");
			}
			if (list3.Count == 0)
			{
				list.Add("没有发现符合条件的重复文件。");
			}
		}
		return string.Join("\n", list);
		string Category(FileInfo file)
		{
			switch (Rel(file).Split(Path.DirectorySeparatorChar)[0].ToLowerInvariant())
			{
			case "components":
				return "离线组件";
			case "cache":
				return "缓存";
			case "logs":
				return "日志";
			case "workspace":
			case "projects":
				return "工程";
			case "snapshots":
				return "手动快照";
			case "autohistory":
				return "自动文件历史";
			case "backups":
				return "备份及版本回退";
			default:
				return "其他数据";
			}
		}
		void Check()
		{
			cancel.ThrowIfCancellationRequested();
			resume.Wait(cancel);
		}
		string Digest(FileInfo f)
		{
			using FileStream fileStream = f.OpenRead();
			using IncrementalHash incrementalHash = IncrementalHash.CreateHash(HashAlgorithmName.SHA256);
			byte[] array2 = new byte[81920];
			int count;
			while ((count = fileStream.Read(array2)) != 0)
			{
				Check();
				incrementalHash.AppendData(array2, 0, count);
			}
			return Convert.ToHexString(incrementalHash.GetHashAndReset());
		}
		string Rel(FileInfo file)
		{
			return Path.GetRelativePath(root, file.FullName);
		}
		static string Row(string name, IEnumerable<FileInfo> source)
		{
			return $"{name}    {(double)source.Sum((FileInfo f) => f.Length) / 1048576.0:N2} MiB   ·   {source.Count()} 个文件";
		}
	}
}
