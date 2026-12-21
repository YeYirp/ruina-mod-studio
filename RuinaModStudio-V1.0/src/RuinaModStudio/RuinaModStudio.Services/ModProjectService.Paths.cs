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
	private static bool InvalidCharacter(char c)
	{
		if (!char.IsControl(c))
		{
			return "<>:\"/\\|?*".Contains(c);
		}
		return true;
	}

	public static string SafeName(string value)
	{
		string text = new string(value.Select((char c) => (!InvalidCharacter(c)) ? c : '_').ToArray()).Trim().TrimEnd(new char[2] { ' ', '.' });
		if (text.Length == 0)
		{
			return "NewMod";
		}
		if (!DeviceName.IsMatch(text))
		{
			return text;
		}
		return "_" + text;
	}

	private static string CheckLanguage(string language)
	{
		string text = language.Trim();
		if (!Regex.IsMatch(text, "\\A[a-zA-Z0-9][a-zA-Z0-9_-]{0,31}\\z"))
		{
			throw new InvalidDataException("默认语言代码无效，可使用 cn、en、jp 或 kr 等代码。");
		}
		return text;
	}

	private static bool IsLink(string path)
	{
		try
		{
			return File.GetAttributes(path).HasFlag(FileAttributes.ReparsePoint);
		}
		catch (FileNotFoundException)
		{
			return false;
		}
		catch (DirectoryNotFoundException)
		{
			return false;
		}
	}

	internal static string ProjectPath(ModProject project, params string[] parts)
	{
		string text = Path.GetFullPath(project.RootPath);
		if (IsLink(text))
		{
			throw new InvalidDataException("请选择 Mod 的真实目录，不能使用链接。");
		}
		foreach (string text2 in parts)
		{
			bool flag = string.IsNullOrWhiteSpace(text2);
			if (!flag)
			{
				char c = text2[0];
				bool flag2 = ((c == '/' || c == '\\') ? true : false);
				flag = flag2;
			}
			if (flag || Path.IsPathRooted(text2))
			{
				throw new InvalidDataException("无效的项目相对路径：" + text2);
			}
			string[] array = text2.Split('/', '\\');
			foreach (string text3 in array)
			{
				if (text3.Length == 0 || text3.EndsWith('.') || text3.EndsWith(' ') || text3.Any(InvalidCharacter) || DeviceName.IsMatch(text3))
				{
					throw new InvalidDataException("项目路径越界或文件名无效：" + text2);
				}
				text = Path.Combine(text, text3);
				if (IsLink(text))
				{
					throw new InvalidDataException("项目路径不能通过链接访问：" + text2);
				}
			}
		}
		return text;
	}

	internal static IEnumerable<string> EnumerateProjectFiles(string root)
	{
		if (IsLink(root))
		{
			yield break;
		}
		HashSet<string> skip = new HashSet<string>(new _003C_003Ez__ReadOnlyArray<string>(new string[4] { ".git", ".vs", "bin", "obj" }), StringComparer.OrdinalIgnoreCase);
		Stack<string> dirs = new Stack<string>();
		dirs.Push(root);
		string result;
		while (dirs.TryPop(out result))
		{
			foreach (FileSystemInfo item in new DirectoryInfo(result).EnumerateFileSystemInfos())
			{
				if ((item.Attributes & FileAttributes.ReparsePoint) != 0)
				{
					continue;
				}
				if (item is DirectoryInfo)
				{
					if (!skip.Contains(item.Name))
					{
						dirs.Push(item.FullName);
					}
				}
				else if (!item.Name.EndsWith(".bak", StringComparison.OrdinalIgnoreCase) && !item.Name.EndsWith(".tmp", StringComparison.OrdinalIgnoreCase))
				{
					yield return item.FullName;
				}
			}
		}
	}

	public string ResolveLocalization(ModProject project, string manifestTag, string fallback, string fileName)
	{
		string text = CheckLanguage(project.DefaultLanguage);
		string text2 = ProjectPath(project, "StageModLocalizeInfo.xml");
		string text3 = ((!File.Exists(text2)) ? null : XDocument.Load(text2).Root?.Element("LocalizationFile")?.Element(manifestTag)?.Element("Path")?.Value.Trim());
		if (string.IsNullOrWhiteSpace(text3))
		{
			return ProjectPath(project, "LocalizeManager", text, fallback, fileName);
		}
		string text4 = text3.Replace('\\', '/').Replace("{0}", text).TrimEnd('/');
		if (text4.StartsWith('/'))
		{
			text4 = text4.Substring(1);
		}
		return ProjectPath(project, text4, fileName);
	}

	internal static string DataPath(ModProject project, string file)
	{
		string text = file switch
		{
			"CardInfo.xml" => "CardInfo", 
			"PassiveList.xml" => "Passive", 
			"EquipPage_Enemy.xml" => "EquipPage_Enemy", 
			"EquipPage_Librarian.xml" => "EquipPage_Librarian", 
			"BookStory.xml" => "BookDesc", 
			"StageInfo.xml" => "Stage", 
			"EnemyUnitInfo.xml" => "EnemyUnit", 
			"Deck_Enemy.xml" => "Deck", 
			"Dropbook.xml" => "DropBook", 
			"CardDropTable.xml" => "CardDropTable", 
			"Combat_Dialog.xml" => "Dialog", 
			_ => null, 
		};
		string text2 = ProjectPath(project, "StageModInfo.xml");
		if (text != null && File.Exists(text2))
		{
			string text3 = XDocument.Load(text2).Root?.Element("InvitationFile")?.Element(text)?.Element("Path")?.Value.Trim();
			if (!string.IsNullOrWhiteSpace(text3))
			{
				string text4 = text3.Replace('\\', '/');
				if (text4.StartsWith('/'))
				{
					text4 = text4.Substring(1);
				}
				if (!text4.EndsWith(".xml", StringComparison.OrdinalIgnoreCase))
				{
					throw new InvalidDataException("清单中 " + text + " 应指向 XML 数据文件。");
				}
				return ProjectPath(project, text4);
			}
		}
		return ProjectPath(project, "Data", file);
	}

	internal IEnumerable<string> LocalizationFiles(ModProject project, string manifestTag, string fallback, string fileName)
	{
		string directoryName = Path.GetDirectoryName(ResolveLocalization(project, manifestTag, fallback, fileName));
		if (!Directory.Exists(directoryName))
		{
			yield break;
		}
		foreach (string item in Directory.EnumerateFiles(directoryName).Order(StringComparer.OrdinalIgnoreCase))
		{
			string extension = Path.GetExtension(item);
			if (extension.Equals(".txt", StringComparison.OrdinalIgnoreCase) || extension.Equals(".xml", StringComparison.OrdinalIgnoreCase))
			{
				string text = ProjectPath(project, Path.GetRelativePath(project.RootPath, item));
				if (!extension.Equals(".txt", StringComparison.OrdinalIgnoreCase) || Path.GetFileName(text).Equals(fileName, StringComparison.OrdinalIgnoreCase) || LooksLikeXml(text))
				{
					yield return text;
				}
			}
		}
	}

	internal static bool LooksLikeXml(string path)
	{
		using StreamReader streamReader = File.OpenText(path);
		int num;
		do
		{
			num = streamReader.Read();
		}
		while (num >= 0 && char.IsWhiteSpace((char)num));
		return num == 60;
	}

	internal string LocalizationForId(ModProject project, string manifestTag, string fallback, string fileName, string id)
	{
		(string, string) tuple = manifestTag switch
		{
			"BattleCardNameInfo" => ("BattleCardDesc", "ID"), 
			"BookDescInfo" => ("BookDesc", "BookID"), 
			"PassiveDescInfo" => ("PassiveDesc", "ID"), 
			_ => throw new ArgumentException("未知的本地化分类。"), 
		};
		string item = tuple.Item1;
		string item2 = tuple.Item2;
		string text = null;
		foreach (string item3 in LocalizationFiles(project, manifestTag, fallback, fileName))
		{
			foreach (XElement item4 in XDocument.Load(item3).Descendants(item))
			{
				if (!(item4.Attribute(item2)?.Value.Trim() != id.Trim()))
				{
					if (text != null)
					{
						throw new InvalidDataException("本地化 ID " + id + " 重复，请先在 XML 工作台修复。");
					}
					text = item3;
				}
			}
		}
		return text ?? ResolveLocalization(project, manifestTag, fallback, fileName);
	}

	internal static string ReportPath(ModProject project, string path)
	{
		string fullPath = Path.GetFullPath(path);
		string text = Path.TrimEndingDirectorySeparator(Path.GetFullPath(project.RootPath));
		string value = (Path.EndsInDirectorySeparator(text) ? text : (text + Path.DirectorySeparatorChar));
		if (fullPath.StartsWith(value, StringComparison.OrdinalIgnoreCase) || fullPath.Equals(text, StringComparison.OrdinalIgnoreCase))
		{
			throw new IOException("检查报告含本机路径，请保存到 Mod 项目目录以外。");
		}
		string text2 = Path.GetExtension(fullPath).ToLowerInvariant();
		if ((!(text2 == ".json") && !(text2 == ".md")) || 1 == 0)
		{
			throw new InvalidDataException("检查报告仅支持 .json 或 .md 文件。");
		}
		if (IsLink(fullPath))
		{
			throw new IOException("检查报告不能覆盖链接文件。");
		}
		for (DirectoryInfo parent = Directory.GetParent(fullPath); parent != null; parent = parent.Parent)
		{
			if (IsLink(parent.FullName))
			{
				throw new IOException("检查报告不能通过链接目录写入：" + parent.FullName);
			}
		}
		return fullPath;
	}

	internal static void WriteOutput(string path, string text, string extension)
	{
		string fullPath = Path.GetFullPath(path);
		RequireWritableDestination(fullPath);
		if (!Path.GetExtension(fullPath).Equals(extension, StringComparison.OrdinalIgnoreCase))
		{
			throw new InvalidDataException("请使用 " + extension + " 扩展名。");
		}
		if (IsLink(fullPath))
		{
			throw new IOException("无法写入链接文件。");
		}
		string? directoryName = Path.GetDirectoryName(fullPath);
		Directory.CreateDirectory(directoryName);
		string text2 = Path.Combine(directoryName, $".ruina-output-{Guid.NewGuid():N}.tmp");
		try
		{
			File.WriteAllText(text2, text, new UTF8Encoding(encoderShouldEmitUTF8Identifier: false));
			File.Move(text2, fullPath, overwrite: true);
		}
		finally
		{
			if (File.Exists(text2))
			{
				File.Delete(text2);
			}
		}
	}
}
