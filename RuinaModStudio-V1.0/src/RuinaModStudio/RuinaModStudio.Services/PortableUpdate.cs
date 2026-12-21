using System;
using System.Collections.Generic;
using System.Diagnostics;
using System.Globalization;
using System.IO;
using System.IO.Compression;
using System.Linq;
using System.Security.Cryptography;
using System.Text.Json;
using RuinaModStudio.Models;

namespace RuinaModStudio.Services;

internal static class PortableUpdate
{
	internal sealed record Release(string Edition, DateTime Built, string Fingerprint)
	{
		public override string ToString()
		{
			return $"V1.0 {((Edition == "lite") ? "精简版" : "标准版")}    ·    {Built.ToLocalTime():yyyy-MM-dd HH:mm:ss}";
		}
	}

	internal sealed record Plan(string Root, string Backup, Release Current, Release Next)
	{
		internal string Incoming => Path.Combine(Backup, "Incoming");
	}

	private const string Exe = "RuinaModStudio.exe";

	private const string Manifest = "RELEASE-MANIFEST.txt";

	internal static readonly string[] Files = new string[7] { "av_libglesv2.dll", "libHarfBuzzSharp.dll", "libonigwrap.dll", "libSkiaSharp.dll", "PORTABLE_README.txt", "RuinaModStudio.exe", "RELEASE-MANIFEST.txt" };

	internal static string LogFile(string root)
	{
		return Path.Combine(root, "RuinaData", "Logs", "portable-update.txt");
	}

	private static string Releases(string root)
	{
		return Path.Combine(root, "RuinaData", "Backups", "Releases");
	}

	private static string Fingerprint(string file)
	{
		using FileStream source = File.OpenRead(file);
		return Convert.ToHexString(SHA256.HashData(source));
	}

	private static void CheckData(string root)
	{
		string path = Path.Combine(root, "RuinaData", "settings.json");
		ModProjectService.RequireWritableDestination(path);
		if (!File.Exists(path))
		{
			return;
		}
		using FileStream fileStream = File.OpenRead(path);
		if (fileStream.Length > 1048576 || JsonSerializer.Deserialize<UserSettings>(fileStream) == null)
		{
			throw new InvalidDataException("偏好设置过大或损坏，请先检查 RuinaData。");
		}
	}

	internal static Release Inspect(string folder)
	{
		string[] files = Files;
		foreach (string text in files)
		{
			string text2 = Path.Combine(folder, text);
			ModProjectService.RequireWritableDestination(text2);
			long length = new FileInfo(text2).Length;
			if (length <= 0 || length > ((text == "RELEASE-MANIFEST.txt") ? 16384 : 367001600))
			{
				throw new InvalidDataException("发行文件大小异常。" + text);
			}
		}
		string text3 = Path.Combine(folder, "RELEASE-MANIFEST.txt");
		Dictionary<string, string> dictionary = new Dictionary<string, string>(StringComparer.Ordinal);
		files = File.ReadAllLines(text3);
		for (int i = 0; i < files.Length; i++)
		{
			string[] array = files[i].Split('=', 2);
			if (array.Length != 2 || !dictionary.TryAdd(array[0], array[1]))
			{
				throw new InvalidDataException("便携包清单无效。");
			}
		}
		bool flag = dictionary.GetValueOrDefault("ProductVersion") != "1.0.0" || dictionary.GetValueOrDefault("Executable") != "RuinaModStudio.exe" || dictionary.GetValueOrDefault("RID") != "win-x64" || dictionary.GetValueOrDefault("Runtime") != "Self-contained";
		if (!flag)
		{
			string valueOrDefault = dictionary.GetValueOrDefault("Edition");
			bool flag2 = ((valueOrDefault == "lite" || valueOrDefault == "standard") ? true : false);
			flag = !flag2;
		}
		if (flag || dictionary.GetValueOrDefault("DataFormat") != "1" || !DateTime.TryParseExact(dictionary.GetValueOrDefault("BuildUtc"), "O", CultureInfo.InvariantCulture, DateTimeStyles.RoundtripKind, out var result) || result.Kind != DateTimeKind.Utc)
		{
			throw new InvalidDataException("需要含构建日期、兼容数据格式 1 的 V1.0 Windows x64 便携包。");
		}
		foreach (string item in Files.Where((string f) => f != "RELEASE-MANIFEST.txt"))
		{
			if (!Fingerprint(Path.Combine(folder, item)).Equals(dictionary.GetValueOrDefault((item == "RuinaModStudio.exe") ? "SHA256" : ("SHA256." + item)), StringComparison.OrdinalIgnoreCase))
			{
				throw new InvalidDataException("发行文件校验不一致。" + item);
			}
		}
		return new Release(dictionary["Edition"], result, Fingerprint(text3));
	}

	private static void CopyFiles(string source, string destination)
	{
		string[] files = Files;
		foreach (string path in files)
		{
			string text = Path.Combine(destination, path);
			ModProjectService.RequireWritableDestination(text);
			File.Copy(Path.Combine(source, path), text, overwrite: false);
		}
	}

	private static void Extract(string zip, string hash, string destination)
	{
		using FileStream fileStream = File.OpenRead(zip);
		if (fileStream.Length > 209715200 || !Convert.ToHexString(SHA256.HashData(fileStream)).Equals(hash.Trim(), StringComparison.OrdinalIgnoreCase))
		{
			throw new InvalidDataException("请检查便携 ZIP 大小及来自可信发布来源的 SHA-256。");
		}
		fileStream.Position = 0L;
		ZipArchive archive = new ZipArchive(fileStream, ZipArchiveMode.Read);
		try
		{
			if (archive.Entries.Count != Files.Length || Files.Any((string f) => archive.GetEntry(f) == null))
			{
				throw new InvalidDataException("请选择完整的便携 ZIP，只应包含七个发行文件。");
			}
			long num = 367001600L;
			string[] files = Files;
			foreach (string text in files)
			{
				ZipArchiveEntry entry = archive.GetEntry(text);
				if (entry.Length <= 0 || entry.Length > num)
				{
					throw new InvalidDataException("解压大小异常。");
				}
				num -= entry.Length;
				using Stream stream = entry.Open();
				using FileStream fileStream2 = File.Open(Path.Combine(destination, text), FileMode.CreateNew, FileAccess.Write);
				byte[] array = new byte[81920];
				long num3 = entry.Length;
				while (num3 > 0)
				{
					int num4 = (int)Math.Min(array.Length, num3);
					stream.ReadExactly(array, 0, num4);
					fileStream2.Write(array, 0, num4);
					num3 -= num4;
				}
				if (stream.ReadByte() != -1)
				{
					throw new InvalidDataException("发行文件长度异常。");
				}
			}
		}
		finally
		{
			if (archive != null)
			{
				((IDisposable)archive).Dispose();
			}
		}
	}

	internal static Plan Prepare(string root, string package, string? archiveHash)
	{
		root = Path.TrimEndingDirectorySeparator(Path.GetFullPath(root));
		CheckData(root);
		Release release = Inspect(root);
		string text = Path.Combine(Releases(root), $"{DateTime.UtcNow:yyyyMMdd-HHmmss}-{Guid.NewGuid():N}");
		string text2 = Path.Combine(text, "Incoming");
		PortableLayout.Ensure(text2);
		try
		{
			if (archiveHash != null)
			{
				Extract(package, archiveHash, text2);
			}
			else
			{
				if (!string.Equals(Path.GetDirectoryName(Path.GetFullPath(package)), Releases(root), StringComparison.OrdinalIgnoreCase))
				{
					throw new IOException("请选择本机保留的便携版回退副本。");
				}
				Inspect(package);
				CopyFiles(package, text2);
			}
			Release release2 = Inspect(text2);
			if (release == release2)
			{
				throw new InvalidDataException("已是同一份构建。");
			}
			CopyFiles(root, text);
			if (Inspect(text) != release)
			{
				throw new IOException("备份期间便携文件发生变化，请重试。");
			}
			return new Plan(root, text, release, release2);
		}
		catch
		{
			Discard(text);
			throw;
		}
	}

	internal static void Discard(string backup)
	{
		string[] array = new string[2]
		{
			Path.Combine(backup, "Incoming"),
			backup
		};
		foreach (string text in array)
		{
			try
			{
				ModProjectService.RequireWritableDestination(text);
				string[] files = Files;
				foreach (string path in files)
				{
					File.Delete(Path.Combine(text, path));
				}
				Directory.Delete(text);
			}
			catch (IOException)
			{
			}
			catch (UnauthorizedAccessException)
			{
			}
		}
	}

	internal static void Apply(Plan plan, Action<int>? afterWrite = null)
	{
		string root = plan.Root;
		CheckData(root);
		if (Inspect(plan.Backup) != plan.Current || Inspect(root) != plan.Current || Inspect(plan.Incoming) != plan.Next)
		{
			throw new IOException("发行文件在确认后发生变化，已取消更新。");
		}
		Stack<string> stack = new Stack<string>();
		try
		{
			string[] files = Files;
			foreach (string text in files)
			{
				string text2 = Path.Combine(root, text);
				ModProjectService.RequireWritableDestination(text2);
				if (Fingerprint(text2) != Fingerprint(Path.Combine(plan.Backup, text)))
				{
					throw new IOException("目标文件已变化。" + text);
				}
				File.Move(Path.Combine(plan.Incoming, text), text2, overwrite: true);
				stack.Push(text);
				afterWrite?.Invoke(stack.Count);
			}
			if (Inspect(root) != plan.Next)
			{
				throw new IOException("安装后校验失败。");
			}
		}
		catch (Exception ex)
		{
			List<string> list = new List<string>();
			foreach (string name in stack)
			{
				try
				{
					UserDataFile.Write(Path.Combine(root, name), (Stream output) =>
					{
						using FileStream fileStream = File.OpenRead(Path.Combine(plan.Backup, name));
						fileStream.CopyTo(output);
					});
				}
				catch (Exception ex2)
				{
					list.Add(name + " " + ex2.Message);
				}
			}
			try
			{
				if (Inspect(root) != plan.Current)
				{
					list.Add("恢复后校验失败。");
				}
			}
			catch (Exception ex3)
			{
				list.Add(ex3.Message);
			}
			if (list.Count != 0)
			{
				throw new IOException("回退不完整，请从 " + plan.Backup + " 手动还原。" + string.Join("，", list), ex);
			}
			throw new IOException("更新失败，已恢复原构建。" + ex.Message, ex);
		}
	}

	internal static void Queue(Plan plan)
	{
		if (!string.Equals(Environment.ProcessPath, Path.Combine(plan.Root, "RuinaModStudio.exe"), StringComparison.OrdinalIgnoreCase) || Inspect(plan.Backup) != plan.Current)
		{
			throw new IOException("请在完整解压的便携版中更新。");
		}
		using (Process.Start(new ProcessStartInfo(Path.Combine(plan.Backup, "RuinaModStudio.exe"))
		{
			WorkingDirectory = plan.Backup,
			UseShellExecute = false,
			CreateNoWindow = true,
			WindowStyle = ProcessWindowStyle.Hidden,
			ArgumentList = 
			{
				"--finish-portable",
				Environment.ProcessId.ToString(),
				plan.Current.Fingerprint,
				plan.Next.Fingerprint
			}
		}) ?? throw new IOException("无法启动更新助手。"))
		{
		}
	}

	internal static int Finish(int pid, string previous, string next)
	{
		DirectoryInfo backup = new DirectoryInfo(AppContext.BaseDirectory);
		string root = backup.Parent?.Parent?.Parent?.Parent?.FullName;
		if (root == null || !string.Equals(backup.Parent.FullName, Releases(root), StringComparison.OrdinalIgnoreCase) || backup.Name.Length != 48 || !Guid.TryParseExact(backup.Name.Substring(16), "N", out var _))
		{
			return 64;
		}
		string text = Path.Combine(backup.FullName, "Incoming");
		try
		{
			Plan plan = new Plan(root, backup.FullName, Inspect(backup.FullName), Inspect(text));
			if (plan.Current.Fingerprint != previous || plan.Next.Fingerprint != next)
			{
				return 64;
			}
			Process process;
			try
			{
				process = Process.GetProcessById(pid);
			}
			catch (ArgumentException)
			{
				process = null;
			}
			using (process)
			{
				if (process != null && !process.WaitForExit(300000))
				{
					throw new IOException("工作区仍在运行，已取消更新。");
				}
			}
			Report("正在核对并安装，请稍后重新打开。");
			Apply(plan);
			Report($"已安装 {plan.Next}");
			return 0;
		}
		catch (Exception ex2)
		{
			Report(ex2.Message);
			return 1;
		}
		finally
		{
			try
			{
				ModProjectService.RequireWritableDestination(text);
				string[] files = Files;
				foreach (string path in files)
				{
					File.Delete(Path.Combine(text, path));
				}
				Directory.Delete(text);
			}
			catch (IOException)
			{
			}
			catch (UnauthorizedAccessException)
			{
			}
		}
		void Report(string message)
		{
			UserDataFile.Write(LogFile(root), (Stream output) =>
			{
				using StreamWriter streamWriter = new StreamWriter(output, null, -1, leaveOpen: true);
				streamWriter.Write($"{DateTime.Now:yyyy-MM-dd HH:mm:ss}    {message}\n回退副本 {backup.FullName}");
			});
		}
	}
}
