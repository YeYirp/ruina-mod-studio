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
	internal static bool IsProtectedSource(string folder)
	{
		string text = "/" + Path.GetFullPath(folder).TrimEnd(new char[2] { '\\', '/' }).Replace('\\', '/') + "/";
		if (!text.Contains("/workshop/content/1256670/", StringComparison.OrdinalIgnoreCase))
		{
			return text.Contains("/LibraryOfRuina_Data/", StringComparison.OrdinalIgnoreCase);
		}
		return true;
	}

	internal static void RequireWritableDestination(string path)
	{
		CheckArchiveDirectories(path);
		if (IsProtectedSource(path))
		{
			throw new IOException("请在创意工坊和游戏数据目录以外选择工作位置，原件将保持只读。");
		}
	}

	internal Task<ModProject> CreateWorkingCopyAsync(string source, string parent)
	{
		return CopyProjectAsync(source, parent, migrate: false);
	}

	internal Task<ModProject> MigrateProjectAsync(ModProject source, string parent)
	{
		return CopyProjectAsync(source.RootPath, parent, migrate: true);
	}

	private Task<ModProject> CopyProjectAsync(string source, string parent, bool migrate)
	{
		return Task.Run(() =>
		{
			string text = Path.TrimEndingDirectorySeparator(Path.GetFullPath(source));
			string text2 = Path.TrimEndingDirectorySeparator(Path.GetFullPath(parent));
			RequireWritableDestination(text2);
			CheckArchiveDirectories(text);
			CheckArchiveDirectories(text2);
			if (text2.Equals(text, StringComparison.OrdinalIgnoreCase) || text2.StartsWith(text + Path.DirectorySeparatorChar, StringComparison.OrdinalIgnoreCase))
			{
				throw new IOException("工作副本须位于原工程以外。");
			}
			ModProject modProject = CheckArchiveProject(text);
			string text3 = SafeName(modProject.Title);
			if (text3.Length > 60)
			{
				text3 = SafeName(text3.Substring(0, 60));
			}
			if (migrate)
			{
				for (DirectoryInfo directoryInfo = new DirectoryInfo(text2); directoryInfo != null; directoryInfo = directoryInfo.Parent)
				{
					if (File.Exists(Path.Combine(directoryInfo.FullName, "StageModInfo.xml")))
					{
						throw new IOException("迁移位置不能在另一个 MOD 内。");
					}
				}
			}
			string text4 = (migrate ? Path.GetFileName(text) : (text3 + "-工作副本"));
			string text5 = Path.Combine(text2, text4);
			if (migrate && (Directory.Exists(text5) || File.Exists(text5)))
			{
				throw new IOException("目标位置已有同名项目或文件，请另选父目录。");
			}
			int num = 2;
			while (Directory.Exists(text5) || File.Exists(text5))
			{
				text5 = Path.Combine(text2, $"{text4}-{num}");
				num++;
			}
			string stage = Path.Combine(text2, $".copy-{Guid.NewGuid():N}");
			Directory.CreateDirectory(stage);
			try
			{
				Stack<string> stack = new Stack<string>();
				stack.Push(text);
				string result;
				while (stack.TryPop(out result))
				{
					foreach (FileSystemInfo item in new DirectoryInfo(result).EnumerateFileSystemInfos())
					{
						if (item.Attributes.HasFlag(FileAttributes.ReparsePoint))
						{
							throw new IOException("原件含目录链接或文件链接，已停止复制。" + item.Name);
						}
						string text6 = Path.Combine(stage, Path.GetRelativePath(text, item.FullName));
						if (item is DirectoryInfo)
						{
							Directory.CreateDirectory(text6);
							stack.Push(item.FullName);
						}
						else
						{
							File.Copy(item.FullName, text6, overwrite: false);
							if (File.GetAttributes(text6).HasFlag(FileAttributes.ReadOnly))
							{
								File.SetAttributes(text6, File.GetAttributes(text6) & ~FileAttributes.ReadOnly);
							}
						}
					}
				}
				CheckArchiveProject(stage);
				if (migrate)
				{
					HashSet<string> hashSet = new HashSet<string>(from item in Directory.EnumerateFileSystemEntries(stage, "*", SearchOption.AllDirectories)
						select Path.GetRelativePath(stage, item), EditPathComparer);
					stack.Push(text);
					string result2;
					while (stack.TryPop(out result2))
					{
						foreach (FileSystemInfo item2 in new DirectoryInfo(result2).EnumerateFileSystemInfos())
						{
							string relativePath = Path.GetRelativePath(text, item2.FullName);
							if (IsLink(item2.FullName) || !hashSet.Remove(relativePath))
							{
								throw new IOException("迁移时原工程结构发生变化，请重试。");
							}
							if (item2 is DirectoryInfo)
							{
								stack.Push(item2.FullName);
							}
							else if (Digest(File.OpenRead(item2.FullName)) != Digest(File.OpenRead(Path.Combine(stage, relativePath))))
							{
								throw new IOException("迁移校验失败，请重试。" + relativePath);
							}
						}
					}
					if (hashSet.Count != 0)
					{
						throw new IOException("迁移时有文件被移除，请重试。");
					}
				}
				RequireWritableDestination(text5);
				FinishProjectCopy(stage, text5, existed: false, modProject);
				return Open(text5);
			}
			finally
			{
				if (Directory.Exists(stage))
				{
					Directory.Delete(stage, recursive: true);
				}
			}
		});
	}
}
