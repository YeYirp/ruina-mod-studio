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
	private static bool IsAuthoring(string name)
	{
		return name.StartsWith(".rms-artwork-v1/", StringComparison.OrdinalIgnoreCase);
	}

	private static ArtworkKey? AuthoringOwner(string owner)
	{
		if (ArtStore.Picture(owner))
		{
			return new ArtworkKey("Recipes", owner);
		}
		if (Path.GetFileName(owner).Equals("ModInfo.xml", StringComparison.OrdinalIgnoreCase))
		{
			return new ArtworkKey("Motion", owner);
		}
		if (!owner.EndsWith(".xml", StringComparison.OrdinalIgnoreCase))
		{
			return null;
		}
		return new ArtworkKey("Story", owner);
	}

	private static string EntryName(ArtworkKey key)
	{
		return $"{".rms-artwork-v1"}/{key.Section}/{key.Owner}.json";
	}

	private static ArtworkKey ParseAuthoringEntry(string name, ModProject project)
	{
		string[] array = name.Split('/', 3);
		if (array.Length == 3 && name.EndsWith(".json", StringComparison.Ordinal))
		{
			string text = array[2];
			ArtworkKey artworkKey = AuthoringOwner(text.Substring(0, text.Length - 5));
			if ((object)artworkKey != null && !(EntryName(artworkKey) != name) && File.Exists(ProjectPath(project, artworkKey.Owner)))
			{
				return artworkKey;
			}
		}
		throw new InvalidDataException("制作参数类型或源文件不匹配，请核对备份。" + name);
	}

	private static byte[] ReadParameters(string path, ArtworkKey key)
	{
		RequireWritableDestination(path);
		using FileStream fileStream = File.OpenRead(path);
		if (fileStream.Length > 4194304)
		{
			throw new InvalidDataException("制作参数超过 4 MiB。" + key.Owner);
		}
		byte[] array = new byte[(int)fileStream.Length];
		fileStream.ReadExactly(array);
		using JsonDocument jsonDocument = JsonDocument.Parse(array);
		if ((int)jsonDocument.RootElement.ValueKind != ((!(key.Section == "Motion")) ? 1 : 2))
		{
			throw new InvalidDataException("制作参数格式有误。" + key.Owner);
		}
		return array;
	}

	private static void IncludeParameters(ModProject project, string owner, ArchiveIndex index, Action<string, FileInfo?> accept)
	{
		ArtworkKey artworkKey = AuthoringOwner(owner);
		if ((object)artworkKey != null && File.Exists(ArtStore.PathFor(Path.Combine(project.RootPath, owner), artworkKey.Section)))
		{
			string text = artworkKey.Resolve(project);
			byte[] array = ReadParameters(text, artworkKey);
			string text2 = EntryName(artworkKey);
			index.Add(text2, array.Length);
			accept(text2, new FileInfo(text));
		}
	}

	private static void FinishProjectCopy(string stage, string target, bool existed, ModProject? migration = null)
	{
		ModProject project = new ModProject
		{
			RootPath = stage
		};
		ModProject project2 = new ModProject
		{
			RootPath = target
		};
		string path = ProjectPath(project, ".rms-artwork-v1");
		Dictionary<ArtworkKey, string> dictionary = new Dictionary<ArtworkKey, string>();
		if (File.Exists(path))
		{
			throw new InvalidDataException("制作参数目录被同名文件占用。");
		}
		if (Directory.Exists(path))
		{
			if (migration != null)
			{
				throw new InvalidDataException("请先使用从 ZIP 导入，还原工程中的制作参数。");
			}
			foreach (string item in Directory.EnumerateFiles(path, "*", SearchOption.AllDirectories))
			{
				string name = Path.GetRelativePath(stage, item).Replace('\\', '/');
				dictionary.Add(ParseAuthoringEntry(name, project), item);
			}
			if (dictionary.Count == 0)
			{
				throw new InvalidDataException("备份制作参数目录为空。");
			}
		}
		if (migration != null)
		{
			foreach (string item2 in EnumerateProjectFiles(stage))
			{
				ArtworkKey artworkKey = AuthoringOwner(Path.GetRelativePath(stage, item2).Replace('\\', '/'));
				if ((object)artworkKey != null && File.Exists(ArtStore.PathFor(Path.Combine(migration.RootPath, artworkKey.Owner), artworkKey.Section)))
				{
					dictionary.Add(artworkKey, artworkKey.Resolve(migration));
				}
			}
		}
		List<(string, string)> list = new List<(string, string)>();
		try
		{
			foreach (var (artworkKey3, path2) in dictionary)
			{
				string text2 = artworkKey3.Resolve(project2);
				byte[] data = ReadParameters(path2, artworkKey3);
				if (File.Exists(text2))
				{
					if (!((ReadOnlySpan<byte>)ReadParameters(text2, artworkKey3).AsSpan()).SequenceEqual((ReadOnlySpan<byte>)data))
					{
						throw new IOException("该位置已有不同的制作参数，请选用其他空目录。" + artworkKey3.Owner);
					}
					continue;
				}
				UserDataFile.Write(text2, (Stream stream) =>
				{
					stream.Write(data);
				}, overwrite: false);
				string text3 = Convert.ToHexString(SHA256.HashData(data));
				list.Add((text2, text3));
				if (Digest(File.OpenRead(text2)) != text3 || Digest(File.OpenRead(path2)) != text3)
				{
					throw new IOException("复制时制作参数有变化。" + artworkKey3.Owner);
				}
			}
			if (migration == null && dictionary.Count > 0)
			{
				Directory.Delete(path, recursive: true);
			}
			if (existed)
			{
				Directory.Delete(target);
			}
			Directory.Move(stage, target);
		}
		catch
		{
			foreach (var (path3, text4) in list)
			{
				RequireWritableDestination(path3);
				if (File.Exists(path3) && Digest(File.OpenRead(path3)) == text4)
				{
					File.Delete(path3);
				}
			}
			if (existed && !Directory.Exists(target) && !File.Exists(target))
			{
				Directory.CreateDirectory(target);
			}
			throw;
		}
	}

	private RestoreFile? CompareParameters(ModProject project, ModProject snapshot, string name)
	{
		ArtworkKey key = ParseAuthoringEntry(name, snapshot);
		string path = key.Resolve(project);
		string source = ProjectPath(snapshot, name);
		string incoming = Digest(File.OpenRead(source));
		string expected = (File.Exists(path) ? Digest(File.OpenRead(path)) : null);
		if (expected == incoming)
		{
			return null;
		}
		bool flag = File.Exists(ProjectPath(project, key.Owner));
		string section = key.Section;
		string text;
		if (section == "Story")
		{
			text = "剧情镜头";
		}
		else
		{
			text = ((!(section == "Recipes")) ? "动作序列" : "图片方案");
		}
		string type = text;
		return new RestoreFile(type + "  " + key.Owner, (expected == null) ? "仅快照" : "内容变化", flag ? ("将恢复" + type + "，源文件保持原样。") : "请先还原对应源文件，再重新比较。", flag ? new Action(Restore) : null);
		void Restore()
		{
			if (!File.Exists(ProjectPath(project, key.Owner)))
			{
				throw new IOException("请先恢复源文件。");
			}
			byte[] array = (File.Exists(path) ? ReadParameters(path, key) : null);
			byte[] array2 = ReadParameters(source, key);
			if (((array == null) ? null : Convert.ToHexString(SHA256.HashData(array))) != expected || Convert.ToHexString(SHA256.HashData(array2)) != incoming)
			{
				throw new IOException("参数在比较后发生变化，请重新比较。");
			}
			EditBatch editBatch = new EditBatch(this, project, "快照恢复 " + type);
			editBatch.TrackArtwork(key, array, array2);
			editBatch.Commit();
		}
	}
}
