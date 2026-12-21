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
	private static string ObjectFile(string folder, string hash)
	{
		if (hash.Length != 64 || !hash.All(char.IsAsciiHexDigit))
		{
			throw new InvalidDataException("快照对象编号无效。");
		}
		string text = Path.Combine(folder, "objects", hash.Substring(0, 2), hash + ".deflate");
		RequireWritableDestination(text);
		return text;
	}

	private static void ReadObject(string folder, string hash, long size, Stream destination)
	{
		using FileStream stream = File.OpenRead(ObjectFile(folder, hash));
		using DeflateStream deflateStream = new DeflateStream(stream, CompressionMode.Decompress);
		using IncrementalHash incrementalHash = IncrementalHash.CreateHash(HashAlgorithmName.SHA256);
		byte[] array = new byte[81920];
		int num;
		while ((num = deflateStream.Read(array)) != 0)
		{
			if ((size -= num) < 0)
			{
				throw new InvalidDataException("快照对象超出声明长度。");
			}
			incrementalHash.AppendData(array, 0, num);
			destination.Write(array, 0, num);
		}
		if (size != 0L || Convert.ToHexString(incrementalHash.GetHashAndReset()) != hash)
		{
			throw new InvalidDataException("快照对象校验失败。请保留快照目录并检查备份。");
		}
	}

	internal DeltaResult SaveIncrement(ModProject project, string folder)
	{
		string text = Path.TrimEndingDirectorySeparator(Path.GetFullPath(project.RootPath));
		folder = Path.TrimEndingDirectorySeparator(Path.GetFullPath(folder));
		if (folder.Equals(text, StringComparison.OrdinalIgnoreCase) || folder.StartsWith(text + Path.DirectorySeparatorChar, StringComparison.OrdinalIgnoreCase))
		{
			throw new IOException("增量快照不能放在工程内。");
		}
		CheckArchiveDirectories(text);
		RequireWritableDestination(folder);
		ModProject modProject = CheckArchiveProject(text);
		ArchiveIndex index = new ArchiveIndex();
		List<DeltaPart> parts = new List<DeltaPart>();
		int added = 0;
		int reused = 0;
		WalkArchive(text, backup: true, index, (string relative, FileInfo? file) =>
		{
			if (file == null)
			{
				parts.Add(new DeltaPart(relative, 0L, null));
				return;
			}
			FileStream input = file.OpenRead();
			try
			{
				if (input.Length != file.Length)
				{
					throw new IOException("创建快照期间文件发生变化，请重试。");
				}
				string text3 = Convert.ToHexString(SHA256.HashData(input));
				string path = ObjectFile(folder, text3);
				if (File.Exists(path))
				{
					reused++;
				}
				else
				{
					input.Position = 0L;
					UserDataFile.Write(path, (Stream output) =>
					{
						using DeflateStream destination = new DeflateStream(output, CompressionLevel.Fastest, leaveOpen: true);
						input.CopyTo(destination);
					}, overwrite: false);
					added++;
				}
				ReadObject(folder, text3, file.Length, Stream.Null);
				parts.Add(new DeltaPart(relative, file.Length, text3));
			}
			finally
			{
				if (input != null)
				{
					((IDisposable)input).Dispose();
				}
			}
		});
		CheckArchiveReferences(modProject, index, backup: true);
		byte[] bytes = JsonSerializer.SerializeToUtf8Bytes(new DeltaManifest("RuinaModStudio/increment/1", modProject.Id, parts.ToArray()));
		if (bytes.Length > 16777216)
		{
			throw new IOException("快照清单超过 16 MiB。");
		}
		string value = Convert.ToHexString(SHA256.HashData(bytes));
		string text2 = Path.Combine(folder, $"{DateTime.Now:yyyyMMdd-HHmmss-fffffff}-{value}.rdelta");
		UserDataFile.Write(text2, (Stream output) =>
		{
			output.Write(bytes);
		}, overwrite: false);
		return new DeltaResult(text2, added, reused);
	}

	internal static void ExpandIncrement(ModProject project, string manifest, string output)
	{
		RequireWritableDestination(manifest);
		using FileStream fileStream = File.OpenRead(manifest);
		if (fileStream.Length > 16777216 || !manifest.EndsWith("-" + Convert.ToHexString(SHA256.HashData(fileStream)) + ".rdelta", StringComparison.Ordinal))
		{
			throw new InvalidDataException("快照清单校验失败。");
		}
		fileStream.Position = 0L;
		DeltaManifest saved = JsonSerializer.Deserialize<DeltaManifest>(fileStream);
		if ((object)saved != null && saved.Format == "RuinaModStudio/increment/1")
		{
			DeltaPart[] parts = saved.Parts;
			if (parts != null)
			{
				int num = parts.Length;
				if (num > 0 && num <= 20000 && !(saved.Id != project.Id))
				{
					string folder = Path.GetDirectoryName(Path.GetFullPath(manifest));
					ArchiveIndex index = new ArchiveIndex();
					UserDataFile.Write(output, (Stream stream) =>
					{
						using ZipArchive zipArchive = new ZipArchive(stream, ZipArchiveMode.Create, leaveOpen: true);
						DeltaPart[] parts2 = saved.Parts;
						foreach (DeltaPart deltaPart in parts2)
						{
							if ((object)deltaPart == null || deltaPart.Path == null || deltaPart.Size < 0 || deltaPart.Path.Split('/').Any(InvalidArchiveSegment) || (deltaPart.Object == null && deltaPart.Size != 0L))
							{
								throw new InvalidDataException("快照清单包含无效条目。");
							}
							index.Add(deltaPart.Path, deltaPart.Size);
							if (deltaPart.Object == null)
							{
								zipArchive.CreateEntry(deltaPart.Path + "/");
							}
							else
							{
								using Stream destination = zipArchive.CreateEntry(deltaPart.Path, CompressionLevel.Fastest).Open();
								ReadObject(folder, deltaPart.Object, deltaPart.Size, destination);
							}
						}
						if (!index.Includes("StageModInfo.xml"))
						{
							throw new InvalidDataException("缺少工程清单。");
						}
					}, overwrite: false);
					return;
				}
			}
		}
		throw new InvalidDataException("快照格式或工程 ID 不符。");
	}

	private static string Digest(Stream input)
	{
		using (input)
		{
			return Convert.ToHexString(SHA256.HashData(input));
		}
	}

	private static SortedDictionary<string, string> FolderMap(string path)
	{
		SortedDictionary<string, string> sortedDictionary = new SortedDictionary<string, string>(StringComparer.OrdinalIgnoreCase);
		if (File.Exists(path))
		{
			throw new IOException("部署路径已被文件占用。");
		}
		if (!Directory.Exists(path))
		{
			return sortedDictionary;
		}
		Stack<DirectoryInfo> stack = new Stack<DirectoryInfo>();
		stack.Push(new DirectoryInfo(path));
		DirectoryInfo result;
		while (stack.TryPop(out result))
		{
			if (IsLink(result.FullName))
			{
				throw new IOException("部署目录包含链接。");
			}
			foreach (FileSystemInfo item2 in result.EnumerateFileSystemInfos())
			{
				if (item2.Attributes.HasFlag(FileAttributes.ReparsePoint))
				{
					throw new IOException("已拒绝部署目录中的链接。");
				}
				string text = Path.GetRelativePath(path, item2.FullName).Replace('\\', '/');
				if (item2 is DirectoryInfo item)
				{
					stack.Push(item);
					sortedDictionary.Add(text + "/", "");
				}
				else
				{
					sortedDictionary.Add(text, Digest(File.OpenRead(item2.FullName)));
				}
			}
		}
		return sortedDictionary;
	}

	internal async Task<DeployPreview> PrepareDeployment(ModProject project, string parent, bool undo, string? storage = null)
	{
		parent = Path.TrimEndingDirectorySeparator(Path.GetFullPath(parent));
		if (!Directory.Exists(parent) || !Path.GetFileName(parent).Equals("Mods", StringComparison.OrdinalIgnoreCase))
		{
			throw new IOException("请选择已有的 Mods 文件夹。仅操作其中本工具创建的独立子目录。");
		}
		CheckArchiveDirectories(parent);
		string text = parent.Replace('\\', '/') + "/";
		if (text.Contains("/workshop/", StringComparison.OrdinalIgnoreCase) || (IsProtectedSource(parent) && !text.EndsWith("/LibraryOfRuina_Data/Mods/", StringComparison.OrdinalIgnoreCase)))
		{
			throw new IOException("不能向工坊或游戏资源位置部署。");
		}
		string id = project.Id.Trim();
		int length = id.Length;
		bool flag = ((length > 100 || length == 0) ? true : false);
		if (flag || InvalidArchiveSegment(id))
		{
			throw new InvalidDataException("请先检查项目 ID。");
		}
		string target = Path.Combine(parent, "RMS_" + id);
		string source = Path.TrimEndingDirectorySeparator(Path.GetFullPath(project.RootPath));
		if (Within(source, target) || Within(parent, source) || IsProtectedSource(source))
		{
			throw new IOException("部署目录必须与工作副本分开。");
		}
		string root = Path.Combine(storage ?? UserDataFile.StudioDirectory, "Deployments", ProjectKey(target));
		if (Within(root, target) || Within(root, source))
		{
			throw new IOException("请将工程与部署备份分开放置。");
		}
		RequireWritableDestination(root);
		string stateFile = Path.Combine(root, "state.json");
		RequireWritableDestination(stateFile);
		string stamp = (File.Exists(stateFile) ? File.ReadAllText(stateFile) : null);
		DeployRecord record = ((stamp == null) ? new DeployRecord(target, ProjectKey(source), new List<string>()) : (JsonSerializer.Deserialize<DeployRecord>(stamp) ?? throw new IOException("部署记录无效。")));
		if (record.Project != ProjectKey(source) || !target.Equals(record.Target, StringComparison.OrdinalIgnoreCase) || record.Packages == null)
		{
			throw new IOException("目标由另一个工程管理，已停止操作。");
		}
		string previous = record.Packages.LastOrDefault();
		if (undo && previous == null)
		{
			throw new IOException("没有可以撤回的部署。");
		}
		if (previous == null && Directory.Exists(target))
		{
			throw new IOException("同名目录没有本工程的部署记录，已保护原件。");
		}
		SortedDictionary<string, string> before = PackageMap(previous);
		Verify();
		if (undo)
		{
			record.Packages.RemoveAt(record.Packages.Count - 1);
		}
		else
		{
			if (Inspect(project).Any((ValidationFinding f) => f.IsBlocking))
			{
				throw new InvalidDataException("请先解决项目检查中标出的错误。");
			}
			string temp = Path.Combine(root, Guid.NewGuid().ToString("N") + ".zip");
			try
			{
				await PackageAsync(project, temp);
				string text2 = Digest(File.OpenRead(temp));
				string text3 = Path.Combine(root, text2 + ".zip");
				if (!File.Exists(text3))
				{
					File.Move(temp, text3);
				}
				record.Packages.Add(text2);
			}
			finally
			{
				if (File.Exists(temp))
				{
					File.Delete(temp);
				}
			}
		}
		string current = record.Packages.LastOrDefault();
		SortedDictionary<string, string> after = PackageMap(current);
		string[] diff = (from k in before.Keys.Union(after.Keys, StringComparer.OrdinalIgnoreCase)
			where before.GetValueOrDefault(k) != after.GetValueOrDefault(k)
			select ((!before.ContainsKey(k)) ? "新增" : ((!after.ContainsKey(k)) ? "移除" : "修改")) + "    " + k).ToArray();
		return new DeployPreview(target, diff, () => Task.Run(() =>
		{
			lock (DeploymentLock)
			{
				Verify();
				if (diff.Length != 0)
				{
					if (!undo)
					{
						VerifySelection(source, DeliveryKind.Runtime, after);
					}
					if (previous == null || current == null)
					{
						string text4 = Path.Combine(parent, ".rms-stage-" + Guid.NewGuid().ToString("N"));
						string text5 = Path.Combine(parent, ".rms-previous-" + Guid.NewGuid().ToString("N"));
						bool flag2 = false;
						bool flag3 = false;
						bool flag4 = false;
						try
						{
							if (current != null)
							{
								Directory.CreateDirectory(text4);
								using (ZipArchive archive = ZipFile.OpenRead(Archive(current)))
								{
									ExtractMod(archive, text4);
								}
								if (!after.SequenceEqual(FolderMap(text4)))
								{
									throw new IOException("待部署内容校验失败。");
								}
							}
							Verify();
							if (previous != null)
							{
								Directory.Move(target, text5);
								flag2 = true;
								if (!before.SequenceEqual(FolderMap(text5)))
								{
									throw new IOException("目标刚刚被修改。");
								}
							}
							if (current != null)
							{
								Directory.Move(text4, target);
								flag3 = true;
							}
							UserDataFile.Write(stateFile, (Stream output) =>
							{
								JsonSerializer.Serialize(output, record);
							});
							flag4 = true;
							return;
						}
						catch
						{
							if (flag3 && after.SequenceEqual(FolderMap(target)))
							{
								Directory.Move(target, text4);
							}
							if (flag2 && !Directory.Exists(target))
							{
								Directory.Move(text5, target);
							}
							throw;
						}
						finally
						{
							if (Directory.Exists(text4))
							{
								Directory.Delete(text4, recursive: true);
							}
							if ((flag4 & flag2) && before.SequenceEqual(FolderMap(text5)))
							{
								Directory.Delete(text5, recursive: true);
							}
						}
					}
					ApplyChanges(target, Archive(current), before, after, Verify, () =>
					{
						UserDataFile.Write(stateFile, (Stream output) =>
						{
							JsonSerializer.Serialize(output, record);
						});
					});
				}
			}
		}));
		string Archive(string hash)
		{
			if (hash.Length != 64 || hash.Any((char x) => !Uri.IsHexDigit(x)))
			{
				throw new IOException("历史包标识无效。");
			}
			string text4 = Path.Combine(root, hash + ".zip");
			RequireWritableDestination(text4);
			if (!File.Exists(text4) || Digest(File.OpenRead(text4)) != hash)
			{
				throw new IOException("历史包丢失或已更改，拒绝替换。");
			}
			return text4;
		}
		SortedDictionary<string, string> PackageMap(string? hash)
		{
			if (hash == null)
			{
				return new SortedDictionary<string, string>(StringComparer.OrdinalIgnoreCase);
			}
			string text4 = Path.Combine(root, Guid.NewGuid().ToString("N"));
			try
			{
				Directory.CreateDirectory(text4);
				using ZipArchive archive = ZipFile.OpenRead(Archive(hash));
				ExtractMod(archive, text4);
				if (CheckArchiveProject(text4).Id != id)
				{
					throw new IOException("部署包与工程 ID 不一致。");
				}
				return FolderMap(text4);
			}
			finally
			{
				if (Directory.Exists(text4))
				{
					Directory.Delete(text4, recursive: true);
				}
			}
		}
		void Verify()
		{
			CheckArchiveDirectories(target);
			RequireWritableDestination(stateFile);
			if ((File.Exists(stateFile) ? File.ReadAllText(stateFile) : null) != stamp || Directory.Exists(target) != (previous != null) || !before.SequenceEqual(FolderMap(target)))
			{
				throw new IOException("目标内容或部署记录已变化。为保护外部更改，本次未覆盖。");
			}
		}
		static bool Within(string a, string b)
		{
			return (a + Path.DirectorySeparatorChar).StartsWith(b + Path.DirectorySeparatorChar, StringComparison.OrdinalIgnoreCase);
		}
	}

	private static void ApplyChanges(string target, string archive, SortedDictionary<string, string> before, SortedDictionary<string, string> after, Action verify, Action commit)
	{
		string transaction = Path.Combine(Path.GetDirectoryName(target), ".rms-delta-" + Guid.NewGuid().ToString("N"));
		string[] source = (from x in before
			where x.Value != after.GetValueOrDefault(x.Key)
			select x.Key).ToArray();
		string[] source2 = (from x in after
			where x.Value != before.GetValueOrDefault(x.Key)
			select x.Key).ToArray();
		Stack<Action> stack = new Stack<Action>();
		Dictionary<string, string> dictionary = new Dictionary<string, string>();
		Dictionary<string, string> temporary = new Dictionary<string, string>();
		bool flag = false;
		string key4;
		string value;
		try
		{
			Directory.CreateDirectory(transaction);
			CheckArchiveDirectories(transaction);
			using (ZipArchive zipArchive = ZipFile.OpenRead(archive))
			{
				foreach (string item2 in source2.Where((string x) => !x.EndsWith('/')))
				{
					string text = Reserve(after[item2]);
					(zipArchive.GetEntry(item2) ?? throw new IOException("已校验包中缺少 " + item2)).ExtractToFile(text);
					CheckFile(text, after[item2]);
					dictionary.Add(item2, text);
				}
			}
			verify();
			foreach (string key in source.Where((string x) => !x.EndsWith('/')))
			{
				string sourceFileName = Destination(key);
				string backup = Reserve(before[key]);
				File.Move(sourceFileName, backup);
				stack.Push(() =>
				{
					File.Move(backup, Destination(key));
				});
				CheckFile(backup, before[key]);
			}
			foreach (string key2 in from x in source
				where x.EndsWith('/')
				orderby x.Length descending
				select x)
			{
				Directory.Delete(Destination(key2));
				stack.Push(() =>
				{
					Directory.CreateDirectory(Destination(key2));
				});
			}
			foreach (string key3 in from x in source2
				where x.EndsWith('/')
				orderby x.Length
				select x)
			{
				string path = Destination(key3);
				if (Directory.Exists(path))
				{
					throw new IOException("目标出现了外部目录。");
				}
				Directory.CreateDirectory(path);
				stack.Push(() =>
				{
					Directory.Delete(Destination(key3));
				});
			}
			foreach (KeyValuePair<string, string> item3 in dictionary)
			{
				item3.Deconstruct(out key4, out value);
				string key5 = key4;
				string from = value;
				File.Move(from, Destination(key5));
				stack.Push(() =>
				{
					string text3 = Destination(key5);
					CheckFile(text3, after[key5]);
					File.Move(text3, from);
				});
			}
			if (!after.SequenceEqual(FolderMap(target)))
			{
				throw new IOException("部署后校验失败。");
			}
			commit();
		}
		catch (Exception ex)
		{
			List<Exception> list = new List<Exception>();
			Action result;
			while (stack.TryPop(out result))
			{
				try
				{
					result();
				}
				catch (Exception item)
				{
					list.Add(item);
				}
			}
			if (list.Count == 0)
			{
				throw;
			}
			flag = true;
			throw new AggregateException("外部变化阻止完整回退。请保留历史包并检查暂存目录 " + transaction, new Exception[1] { ex }.Concat(list));
		}
		finally
		{
			if (!flag && Directory.Exists(transaction) && !IsLink(transaction))
			{
				foreach (KeyValuePair<string, string> item4 in temporary)
				{
					item4.Deconstruct(out value, out key4);
					string path2 = value;
					string text2 = key4;
					if (File.Exists(path2) && !IsLink(path2) && Digest(File.OpenRead(path2)) == text2)
					{
						File.Delete(path2);
					}
				}
				if (!Directory.EnumerateFileSystemEntries(transaction).Any())
				{
					Directory.Delete(transaction);
				}
			}
		}
		static void CheckFile(string text3, string hash)
		{
			if (IsLink(text3) || Digest(File.OpenRead(text3)) != hash)
			{
				throw new IOException("部署时文件发生变化，请核对 " + text3);
			}
		}
		string Destination(string relative)
		{
			string fullPath = Path.GetFullPath(Path.Combine(target, relative.TrimEnd('/')));
			if (!fullPath.StartsWith(target + Path.DirectorySeparatorChar, StringComparison.OrdinalIgnoreCase))
			{
				throw new IOException("部署路径越界。");
			}
			CheckArchiveDirectories(Path.GetDirectoryName(fullPath));
			if (IsLink(fullPath))
			{
				throw new IOException("部署目标出现链接，操作已停止。");
			}
			return fullPath;
		}
		string Reserve(string digest)
		{
			string text3 = Path.Combine(transaction, Guid.NewGuid().ToString("N"));
			temporary.Add(text3, digest);
			return text3;
		}
	}
}
