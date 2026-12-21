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
	public Task PackageAsync(ModProject project, string destination)
	{
		return Task.Run(() =>
		{
			WriteArchive(project, destination, backup: false);
		});
	}

	public async Task ExportWorkshopAsync(ModProject project, string destination)
	{
		string target = Path.TrimEndingDirectorySeparator(Path.GetFullPath(destination));
		string text = Path.TrimEndingDirectorySeparator(Path.GetFullPath(project.RootPath));
		string path = Path.GetDirectoryName(target) ?? throw new IOException("请选择独立的工坊上传文件夹。");
		RequireWritableDestination(target);
		CheckArchiveDirectories(target);
		if (target.Equals(text, StringComparison.OrdinalIgnoreCase) || target.StartsWith(text + Path.DirectorySeparatorChar, StringComparison.OrdinalIgnoreCase))
		{
			throw new IOException("工坊上传目录不能放在工程内。");
		}
		if (File.Exists(target) || (Directory.Exists(target) && Directory.EnumerateFileSystemEntries(target).Any()))
		{
			throw new IOException("请选择空文件夹，已有内容不会被覆盖。");
		}
		string staging = Path.Combine(path, $".ruina-workshop-{Guid.NewGuid():N}.zip");
		try
		{
			if ((await Task.Run(() => Inspect(project))).Any((ValidationFinding x) => x.IsBlocking))
			{
				throw new InvalidDataException("请先解决项目检查中的阻断错误。");
			}
			await PackageAsync(project, staging);
			await ExtractZipAsync(staging, target);
		}
		finally
		{
			if (File.Exists(staging))
			{
				File.Delete(staging);
			}
		}
	}

	public Task CreateProjectBackupAsync(ModProject project, string destination)
	{
		return Task.Run(() =>
		{
			WriteArchive(project, destination, backup: true);
		});
	}

	private void WriteArchive(ModProject project, string destination, bool backup)
	{
		string fullPath = Path.GetFullPath(project.RootPath);
		string fullPath2 = Path.GetFullPath(destination);
		string? directoryName = Path.GetDirectoryName(fullPath2);
		if (directoryName == null || !Path.GetExtension(fullPath2).Equals(".zip", StringComparison.OrdinalIgnoreCase) || InvalidArchiveSegment(Path.GetFileName(fullPath2)))
		{
			throw new IOException("请指定有效的 .zip 文件名。");
		}
		string value = (Path.EndsInDirectorySeparator(fullPath) ? fullPath : (fullPath + Path.DirectorySeparatorChar));
		if (fullPath2.StartsWith(value, StringComparison.OrdinalIgnoreCase) || fullPath2.Equals(Path.TrimEndingDirectorySeparator(fullPath), StringComparison.OrdinalIgnoreCase))
		{
			throw new IOException("发布或备份 ZIP 不能保存在 Mod 项目目录内部。");
		}
		CheckArchiveDirectories(fullPath);
		RequireWritableDestination(fullPath2);
		CheckArchiveDirectories(directoryName);
		if (IsLink(fullPath2))
		{
			throw new IOException("ZIP 目标文件不能是链接。");
		}
		ModProject project2 = CheckArchiveProject(fullPath);
		ArchiveIndex archiveIndex = new ArchiveIndex();
		Directory.CreateDirectory(directoryName);
		string text = Path.Combine(directoryName, $".ruina-{Guid.NewGuid():N}.tmp");
		try
		{
			ZipArchive archive = ZipFile.Open(text, ZipArchiveMode.Create);
			try
			{
				WalkArchive(fullPath, backup, archiveIndex, (string relative, FileInfo? file) =>
				{
					if (file == null)
					{
						archive.CreateEntry(relative + "/");
					}
					else
					{
						archive.CreateEntryFromFile(file.FullName, relative, CompressionLevel.Optimal);
					}
				});
			}
			finally
			{
				if (archive != null)
				{
					((IDisposable)archive).Dispose();
				}
			}
			CheckArchiveReferences(project2, archiveIndex, backup);
			archiveIndex.Verify(text);
			File.Move(text, fullPath2, overwrite: true);
		}
		finally
		{
			if (File.Exists(text))
			{
				File.Delete(text);
			}
		}
	}

	private static void WalkArchive(string root, bool backup, ArchiveIndex index, Action<string, FileInfo?> accept, Action<string>? exclude = null)
	{
		ModProject project = new ModProject
		{
			RootPath = root
		};
		Stack<DirectoryInfo> stack = new Stack<DirectoryInfo>();
		stack.Push(new DirectoryInfo(root));
		bool flag = false;
		DirectoryInfo result;
		while (stack.TryPop(out result))
		{
			foreach (FileSystemInfo item2 in result.EnumerateFileSystemInfos())
			{
				string text = Path.GetRelativePath(root, item2.FullName).Replace(Path.DirectorySeparatorChar, '/');
				if (item2.Attributes.HasFlag(FileAttributes.ReparsePoint) || ArchiveMetadata.Contains(item2.Name))
				{
					exclude?.Invoke(text);
					continue;
				}
				bool flag2 = !text.Contains('/');
				if (flag2 && text.Equals(".rms-artwork-v1", StringComparison.OrdinalIgnoreCase))
				{
					throw new InvalidDataException("请先使用从 ZIP 导入，还原工程中的制作参数。");
				}
				if (InvalidArchiveSegment(item2.Name))
				{
					throw new IOException("不能在 Windows 上还原该文件名：" + text);
				}
				if (item2 is DirectoryInfo item)
				{
					if (ArchiveExcludedDirectories.Contains(item2.Name) || ((!backup & flag2) && item2.Name.Equals("Code", StringComparison.OrdinalIgnoreCase)))
					{
						exclude?.Invoke(text + "/");
						continue;
					}
					index.Add(text, 0L);
					accept(text, null);
					stack.Push(item);
					continue;
				}
				if (ArchiveExcludedExtensions.Contains(item2.Extension) || (flag2 && item2.Extension.Equals(".zip", StringComparison.OrdinalIgnoreCase)) || (!backup && DevelopmentExtensions.Contains(item2.Extension)))
				{
					exclude?.Invoke(text);
					continue;
				}
				if (item2.Name.Equals("StageModInfo.xml", StringComparison.OrdinalIgnoreCase))
				{
					if (!flag2 | flag)
					{
						throw new InvalidDataException("项目中含有多份或嵌套的 StageModInfo.xml，请分开导出。");
					}
					flag = true;
				}
				index.Add(text, ((FileInfo)item2).Length);
				accept(text, (FileInfo)item2);
				if (backup)
				{
					IncludeParameters(project, text, index, accept);
				}
			}
		}
		if (!flag)
		{
			throw new InvalidDataException("缺少有效的 StageModInfo.xml，不能导出。");
		}
	}

	private static void CheckArchiveDirectories(string path)
	{
		for (DirectoryInfo directoryInfo = new DirectoryInfo(path); directoryInfo != null; directoryInfo = directoryInfo.Parent)
		{
			if (IsLink(directoryInfo.FullName))
			{
				throw new IOException("ZIP 操作不能通过链接目录：" + directoryInfo.FullName);
			}
		}
	}

	private static bool InvalidArchiveSegment(string part)
	{
		bool flag = part.Length == 0;
		if (!flag)
		{
			char c = part[part.Length - 1];
			bool flag2 = ((c == ' ' || c == '.') ? true : false);
			flag = flag2;
		}
		if (!flag && !part.Any(InvalidCharacter))
		{
			return DeviceName.IsMatch(part);
		}
		return true;
	}

	public Task ExtractZipAsync(string zipPath, string destination)
	{
		return ExtractZipAsync(zipPath, destination, compareOnly: false);
	}

	private Task ExtractZipAsync(string zipPath, string destination, bool compareOnly)
	{
		return Task.Run(() =>
		{
			if (!File.Exists(zipPath))
			{
				throw new FileNotFoundException("找不到 ZIP 文件。", zipPath);
			}
			string text = Path.TrimEndingDirectorySeparator(Path.GetFullPath(destination));
			string? path = Path.GetDirectoryName(text) ?? throw new IOException("不能将 ZIP 解压到磁盘根目录。");
			RequireWritableDestination(text);
			CheckArchiveDirectories(text);
			if (File.Exists(text))
			{
				throw new IOException("解压目标是一个文件，请选择文件夹。");
			}
			bool flag = Directory.Exists(text);
			if (flag && Directory.EnumerateFileSystemEntries(text).Any())
			{
				throw new IOException("解压目标文件夹必须为空，避免覆盖已有文件。");
			}
			string text2 = Path.Combine(path, $".ruina-import-{Guid.NewGuid():N}");
			Directory.CreateDirectory(text2);
			try
			{
				using (ZipArchive archive = ZipFile.OpenRead(zipPath))
				{
					ExtractMod(archive, text2);
				}
				CheckArchiveProject(text2);
				if (compareOnly)
				{
					Directory.Move(text2, text);
				}
				else
				{
					FinishProjectCopy(text2, text, flag);
				}
			}
			finally
			{
				if (Directory.Exists(text2))
				{
					Directory.Delete(text2, recursive: true);
				}
			}
		});
	}

	private ModProject CheckArchiveProject(string root)
	{
		ModProject modProject = Open(root);
		if (XDocument.Load(ProjectPath(modProject, "StageModInfo.xml")).Root?.Element("Workshop") == null)
		{
			throw new InvalidDataException("StageModInfo.xml 缺少 Workshop 节点。");
		}
		string[] array = new string[5] { "CardInfo.xml", "EquipPage_Librarian.xml", "EquipPage_Enemy.xml", "PassiveList.xml", "BookStory.xml" };
		foreach (string file in array)
		{
			DataPath(modProject, file);
		}
		ResolveLocalization(modProject, "BattleCardNameInfo", "BattlesCards", "_BattleCards.txt");
		ResolveLocalization(modProject, "BookDescInfo", "Books", "_Books.txt");
		ResolveLocalization(modProject, "PassiveDescInfo", "PassiveDesc", "_PassiveDesc.txt");
		return modProject;
	}

	private static void CheckArchiveReferences(ModProject project, ArchiveIndex index, bool backup = false)
	{
		XElement? root = XDocument.Load(ProjectPath(project, "StageModInfo.xml")).Root;
		XElement xElement = root.Element("Workshop")?.Element("PreviewImage");
		if (xElement != null)
		{
			string text = xElement.Value.Trim();
			bool flag = Path.IsPathFullyQualified(text) || (text.Length >= 3 && char.IsAsciiLetter(text[0]) && text[1] == ':' && (text[2] == '/' || text[2] == '\\'));
			if (!backup || !flag)
			{
				Require(Relative(text));
			}
		}
		foreach (XElement item in root.Elements("InvitationFile").Elements().Where(Enabled))
		{
			XElement xElement2 = item.Element("Path");
			if (xElement2 != null)
			{
				Require(Relative(xElement2.Value));
			}
		}
		string text2 = ProjectPath(project, "StageModLocalizeInfo.xml");
		if (!File.Exists(text2))
		{
			return;
		}
		foreach (XElement item2 in (XDocument.Load(text2).Root?.Element("LocalizationFile")?.Elements() ?? Array.Empty<XElement>()).Where(Enabled))
		{
			foreach (XElement item3 in item2.Elements().Where((XElement n) =>
			{
				switch (n.Name.LocalName)
				{
				case "Path":
				case "TextPath":
				case "EffectPath":
					return true;
				default:
					return false;
				}
			}))
			{
				string text3 = Relative(item3.Value).TrimEnd('/');
				if (text3.Length == 0)
				{
					continue;
				}
				foreach (string item4 in LocalizationDirectories(project, text3))
				{
					if (index.Includes(item4))
					{
						continue;
					}
					string path = ProjectPath(project, item4);
					if (!Directory.Exists(path))
					{
						continue;
					}
					foreach (string item5 in Directory.EnumerateFiles(path))
					{
						string text4 = Path.GetExtension(item5).ToLowerInvariant();
						if ((text4 == ".xml" || text4 == ".txt") ? true : false)
						{
							Require(item4 + "/" + Path.GetFileName(item5));
						}
					}
				}
			}
		}
		static bool Enabled(XElement element)
		{
			if ((string?)element.Attribute("Exist") != "0")
			{
				return !string.Equals((string?)element.Attribute("Exist"), "false", StringComparison.OrdinalIgnoreCase);
			}
			return false;
		}
		static string Relative(string raw)
		{
			string text5 = raw.Trim().Replace('\\', '/');
			if (!text5.StartsWith('/'))
			{
				return text5;
			}
			return text5.Substring(1);
		}
		void Require(string relative)
		{
			if (relative.Length == 0 || index.Includes(relative) || !File.Exists(ProjectPath(project, relative)))
			{
				return;
			}
			throw new InvalidDataException("清单引用的文件会被打包规则排除：" + relative + "。请移到可发布目录并更新清单。");
		}
	}

	private static IEnumerable<string> LocalizationDirectories(ModProject project, string pattern)
	{
		string[] array = pattern.Split('/');
		int num = Array.IndexOf(array, "{0}");
		if (num < 0)
		{
			yield return pattern.Replace("{0}", project.DefaultLanguage);
			yield break;
		}
		string path = ProjectPath(project, array[..num]);
		if (!Directory.Exists(path))
		{
			yield break;
		}
		foreach (string item in Directory.EnumerateDirectories(path))
		{
			if (!IsLink(item))
			{
				yield return pattern.Replace("{0}", Path.GetFileName(item));
			}
		}
	}

	private static void ExtractMod(ZipArchive archive, string staging)
	{
		List<(ZipArchiveEntry, string, bool)> list = new List<(ZipArchiveEntry, string, bool)>();
		ArchiveIndex archiveIndex = new ArchiveIndex();
		string text = null;
		foreach (ZipArchiveEntry entry in archive.Entries)
		{
			string text2 = entry.FullName.Replace('\\', '/');
			bool flag = text2.EndsWith('/');
			if (flag)
			{
				string text3 = text2;
				text2 = text3.Substring(0, text3.Length - 1);
			}
			string[] array = text2.Split('/');
			if (Path.IsPathRooted(text2) || text2.Contains(':') || array.Any(InvalidArchiveSegment))
			{
				throw new InvalidDataException("ZIP 包含不安全路径：" + entry.FullName);
			}
			if (((entry.ExternalAttributes >> 16) & 0xF000) == 40960 || (entry.ExternalAttributes & 0x400) != 0)
			{
				throw new InvalidDataException("ZIP 不允许包含链接：" + entry.FullName);
			}
			archiveIndex.Add(text2, entry.Length);
			if (array.Any(ArchiveMetadata.Contains))
			{
				continue;
			}
			if (flag && entry.Length != 0L)
			{
				throw new InvalidDataException("ZIP 目录含有文件数据：" + entry.FullName);
			}
			if (!flag && array[^1].Equals("StageModInfo.xml", StringComparison.OrdinalIgnoreCase))
			{
				if (text != null)
				{
					throw new InvalidDataException("ZIP 中含有多个 Mod 清单，请分别导入。");
				}
				string text3 = text2;
				int length = "StageModInfo.xml".Length;
				text = text3.Substring(0, text3.Length - length);
			}
			list.Add((entry, text2, flag));
		}
		if (text == null)
		{
			throw new InvalidDataException("ZIP 中未找到 StageModInfo.xml。");
		}
		string value = staging + Path.DirectorySeparatorChar;
		byte[] array2 = new byte[81920];
		foreach (var (zipArchiveEntry, text4, flag2) in list)
		{
			if (flag2 && text.StartsWith(text4 + "/", StringComparison.Ordinal))
			{
				continue;
			}
			if (!text4.StartsWith(text, StringComparison.Ordinal))
			{
				throw new InvalidDataException("ZIP 在 Mod 目录外还有其他文件或目录，请只压缩一个项目。");
			}
			string fullPath = Path.GetFullPath(Path.Combine(staging, text4.Substring(text.Length)));
			if (!fullPath.StartsWith(value, StringComparison.Ordinal))
			{
				throw new InvalidDataException("ZIP 路径越界：" + zipArchiveEntry.FullName);
			}
			if (flag2)
			{
				Directory.CreateDirectory(fullPath);
				continue;
			}
			Directory.CreateDirectory(Path.GetDirectoryName(fullPath));
			using Stream stream = zipArchiveEntry.Open();
			using FileStream fileStream = new FileStream(fullPath, FileMode.CreateNew, FileAccess.Write, FileShare.None);
			long num = zipArchiveEntry.Length;
			uint num2 = uint.MaxValue;
			int num3;
			while ((num3 = stream.Read(array2)) != 0)
			{
				num -= num3;
				if (num < 0)
				{
					throw new InvalidDataException("ZIP 数据超过声明长度：" + zipArchiveEntry.FullName);
				}
				for (int i = 0; i < num3; i++)
				{
					num2 = (num2 >> 8) ^ ArchiveCrcTable[(num2 ^ array2[i]) & 0xFF];
				}
				fileStream.Write(array2, 0, num3);
			}
			if (num != 0L)
			{
				throw new InvalidDataException("ZIP 数据不完整：" + zipArchiveEntry.FullName);
			}
			if (~num2 != zipArchiveEntry.Crc32)
			{
				throw new InvalidDataException("ZIP 文件 CRC 校验失败：" + zipArchiveEntry.FullName);
			}
		}
	}

	private static uint[] BuildArchiveCrcTable()
	{
		uint[] array = new uint[256];
		for (uint num = 0u; num < array.Length; num++)
		{
			uint num2 = num;
			for (int i = 0; i < 8; i++)
			{
				num2 = (num2 >> 1) ^ (uint)(((num2 & 1) != 0) ? (-306674912) : 0);
			}
			array[num] = num2;
		}
		return array;
	}
}
