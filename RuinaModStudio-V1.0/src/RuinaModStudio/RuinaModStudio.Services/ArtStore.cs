using System;
using System.IO;
using System.Linq;
using System.Text.Json;
using RuinaModStudio.Models;

namespace RuinaModStudio.Services;

internal static class ArtStore
{
	internal static string PathFor(string source, string section)
	{
		return Path.Combine(UserDataFile.StudioDirectory, "Artwork", section, ModProjectService.ProjectKey(source) + ".json");
	}

	internal static T? Load<T>(string file) where T : class
	{
		if (!File.Exists(file))
		{
			return null;
		}
		ModProjectService.RequireWritableDestination(file);
		using FileStream fileStream = File.OpenRead(file);
		if (fileStream.Length > 4194304)
		{
			throw new InvalidDataException("制作参数超过 4 MiB，请检查参数文件。");
		}
		return JsonSerializer.Deserialize<T>(fileStream) ?? throw new InvalidDataException("制作参数为空。");
	}

	internal static void Save<T>(string file, T value)
	{
		byte[] bytes = JsonSerializer.SerializeToUtf8Bytes(value);
		if (bytes.Length > 4194304)
		{
			throw new InvalidDataException("制作参数超过 4 MiB，请减少条目。");
		}
		UserDataFile.Write(file, (Stream s) =>
		{
			s.Write(bytes);
		});
	}

	internal static string[] Assets(ModProject project)
	{
		string text = ModProjectService.ProjectPath(project, "Resource");
		if (!Directory.Exists(text))
		{
			return Array.Empty<string>();
		}
		return (from p in ModProjectService.EnumerateProjectFiles(text).Where((string p) =>
			{
				switch (Path.GetExtension(p).ToLowerInvariant())
				{
				case ".png":
				case ".jpg":
				case ".jpeg":
				case ".wav":
				case ".ogg":
				case ".mp3":
					return true;
				default:
					return false;
				}
			})
			select Path.GetRelativePath(project.RootPath, p)).Order(StringComparer.OrdinalIgnoreCase).ToArray();
	}

	internal static bool Picture(string path)
	{
		switch (Path.GetExtension(path).ToLowerInvariant())
		{
		case ".png":
		case ".jpg":
		case ".jpeg":
			return true;
		default:
			return false;
		}
	}

	internal static string ImagePath(ModProject project, string key)
	{
		if (!Picture(key) || !key.StartsWith("Resource" + Path.DirectorySeparatorChar, StringComparison.OrdinalIgnoreCase) || key.Split('\\', '/').Any((string v) => (v == "." || v == "..") ? true : false))
		{
			throw new InvalidDataException("请选择工程资源内的图片。");
		}
		return ModProjectService.ProjectPath(project, key);
	}
}
