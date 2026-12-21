using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Security.Cryptography;
using System.Text;
using System.Text.Json;
using RuinaModStudio.Models;

namespace RuinaModStudio.Services;

public sealed class DraftSnapshotService
{
	private sealed record Snapshot(string ProjectKey, Dictionary<string, Dictionary<string, string>> Forms, Dictionary<string, string> FileHashes, long Timestamp);

	private readonly string _directory;

	public DraftSnapshotService()
		: this(Path.Combine(UserDataFile.StudioDirectory, "DraftSnapshots"))
	{
	}

	public DraftSnapshotService(string directory)
	{
		_directory = directory;
	}

	private string SnapshotPath(string projectKey)
	{
		if (string.IsNullOrEmpty(projectKey) || projectKey.Any((char c) => !char.IsAsciiLetterOrDigit(c) && c != '-' && c != '_'))
		{
			throw new ArgumentException("草稿标识无效。");
		}
		string text = Path.Combine(_directory, projectKey + ".json");
		ModProjectService.RequireWritableDestination(text);
		return text;
	}

	internal static string LegacyKey(string root)
	{
		return Convert.ToHexString(SHA256.HashData(Encoding.UTF8.GetBytes(Path.GetFullPath(root)))).Substring(0, 16);
	}

	private static string StorePath(string path)
	{
		string fullPath = Path.GetFullPath(path);
		string relativePath = Path.GetRelativePath(UserDataFile.StudioDirectory, fullPath);
		if (!(relativePath == "..") && !relativePath.StartsWith(".." + Path.DirectorySeparatorChar) && !Path.IsPathRooted(relativePath))
		{
			return "@data/" + relativePath.Replace('\\', '/');
		}
		return fullPath;
	}

	public static string ProjectKey(string root)
	{
		if (!StorePath(root).StartsWith("@data/", StringComparison.Ordinal))
		{
			return LegacyKey(root);
		}
		return ModProjectService.ProjectKey(root);
	}

	public bool Save(string projectKey, string rootPath, Dictionary<string, Dictionary<string, string>> forms, IEnumerable<string> watchedFiles)
	{
		if (forms.Count == 0 || forms.Values.All((Dictionary<string, string> f) => f.Count == 0))
		{
			return false;
		}
		Dictionary<string, string> dictionary = new Dictionary<string, string>();
		foreach (string watchedFile in watchedFiles)
		{
			string relativePath = Path.GetRelativePath(rootPath, watchedFile);
			ModProjectService.ProjectPath(new ModProject
			{
				RootPath = rootPath
			}, relativePath);
			if (!File.Exists(watchedFile))
			{
				continue;
			}
			try
			{
				using SHA256 sHA = SHA256.Create();
				using FileStream inputStream = File.OpenRead(watchedFile);
				dictionary[StorePath(watchedFile)] = Convert.ToHexString(sHA.ComputeHash(inputStream));
			}
			catch
			{
			}
		}
		Snapshot snapshot = new Snapshot(projectKey, forms, dictionary, DateTime.UtcNow.Ticks);
		string path = SnapshotPath(projectKey);
		if (File.Exists(path))
		{
			try
			{
				Snapshot snapshot2 = JsonSerializer.Deserialize<Snapshot>(File.ReadAllText(path));
				if (snapshot2?.FileHashes != null && snapshot2.ProjectKey == projectKey)
				{
					if (JsonSerializer.Serialize(snapshot2.Forms) == JsonSerializer.Serialize(forms))
					{
						return false;
					}
					foreach (var (key, value) in snapshot2.FileHashes)
					{
						dictionary[key] = value;
					}
				}
			}
			catch (JsonException)
			{
			}
		}
		UserDataFile.Write(path, (Stream stream) =>
		{
			JsonSerializer.Serialize(stream, snapshot);
		});
		return true;
	}

	internal string? FindKey(string root)
	{
		string text = ProjectKey(root);
		if (Exists(text))
		{
			return text;
		}
		string text2 = LegacyKey(root);
		if (text2 == text)
		{
			return null;
		}
		if (Exists(text2))
		{
			return text2;
		}
		if (!Directory.Exists(_directory))
		{
			return null;
		}
		string value = Path.DirectorySeparatorChar + Path.Combine("RuinaData", Path.GetRelativePath(UserDataFile.StudioDirectory, root));
		string text3 = null;
		foreach (string item in Directory.EnumerateFiles(_directory, "????????????????.json"))
		{
			string fileNameWithoutExtension = Path.GetFileNameWithoutExtension(item);
			if (fileNameWithoutExtension.Length != 16 || !fileNameWithoutExtension.All(char.IsAsciiHexDigit))
			{
				continue;
			}
			try
			{
				Snapshot snapshot = JsonSerializer.Deserialize<Snapshot>(File.ReadAllText(SnapshotPath(fileNameWithoutExtension)));
				if (snapshot?.ProjectKey != fileNameWithoutExtension)
				{
					continue;
				}
				Dictionary<string, string> fileHashes = snapshot.FileHashes;
				if (fileHashes == null || fileHashes.Count <= 0)
				{
					continue;
				}
				string directoryName = Path.GetDirectoryName(Path.GetDirectoryName(snapshot.FileHashes.Keys.First()));
				if (directoryName != null && directoryName.EndsWith(value, StringComparison.OrdinalIgnoreCase) && !(LegacyKey(directoryName) != fileNameWithoutExtension))
				{
					if (text3 != null)
					{
						return null;
					}
					text3 = fileNameWithoutExtension;
				}
			}
			catch (Exception ex) when ((ex is IOException || ex is JsonException || ex is ArgumentException || ex is UnauthorizedAccessException) ? true : false)
			{
			}
		}
		return text3;
	}

	public (Dictionary<string, Dictionary<string, string>> Forms, bool HasConflict, long Timestamp)? Load(string projectKey, string? root = null)
	{
		try
		{
			string path = SnapshotPath(projectKey);
			if (!File.Exists(path))
			{
				return null;
			}
			Snapshot snapshot = JsonSerializer.Deserialize<Snapshot>(File.ReadAllText(path));
			if ((object)snapshot == null || snapshot.ProjectKey != projectKey || snapshot.Timestamp < DateTime.MinValue.Ticks || snapshot.Timestamp > DateTime.MaxValue.Ticks || snapshot.Forms == null || snapshot.Forms.Values.Any((Dictionary<string, string> x) => x == null))
			{
				return null;
			}
			bool item = false;
			foreach (var (text3, text4) in snapshot.FileHashes)
			{
				string path2 = (text3.StartsWith("@data/", StringComparison.Ordinal) ? ModProjectService.ProjectPath(new ModProject
				{
					RootPath = UserDataFile.StudioDirectory
				}, text3.Substring(6)) : text3);
				if (root != null)
				{
					string text5 = root;
					if (ProjectKey(root) != projectKey && LegacyKey(root) != projectKey)
					{
						text5 = Path.GetDirectoryName(Path.GetDirectoryName(path2)) ?? throw new InvalidDataException();
						if (LegacyKey(text5) != projectKey)
						{
							return null;
						}
					}
					string relativePath = Path.GetRelativePath(text5, path2);
					path2 = ModProjectService.ProjectPath(new ModProject
					{
						RootPath = root
					}, relativePath);
				}
				if (!File.Exists(path2))
				{
					item = true;
					break;
				}
				try
				{
					using SHA256 sHA = SHA256.Create();
					using FileStream inputStream = File.OpenRead(path2);
					if (Convert.ToHexString(sHA.ComputeHash(inputStream)) != text4)
					{
						item = true;
						break;
					}
				}
				catch
				{
					item = true;
					break;
				}
			}
			return (snapshot.Forms, item, snapshot.Timestamp);
		}
		catch
		{
			return null;
		}
	}

	public void Clear(string projectKey)
	{
		try
		{
			File.Delete(SnapshotPath(projectKey));
		}
		catch (IOException)
		{
		}
		catch (UnauthorizedAccessException)
		{
		}
	}

	public bool Exists(string projectKey)
	{
		return File.Exists(SnapshotPath(projectKey));
	}
}
