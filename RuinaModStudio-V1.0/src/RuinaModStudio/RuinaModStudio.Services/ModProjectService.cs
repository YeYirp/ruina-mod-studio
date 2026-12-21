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
	private sealed class ArchiveIndex
	{
		private readonly Dictionary<string, long> sizes = new Dictionary<string, long>(StringComparer.OrdinalIgnoreCase);

		private long total;

		public void Add(string relative, long size)
		{
			if (!sizes.TryAdd(relative, size))
			{
				throw new InvalidDataException("ZIP 包含重复路径：" + relative);
			}
			if (sizes.Count > 20000)
			{
				throw new InvalidDataException("ZIP 文件条目过多（上限 20000）。");
			}
			if (size > 536870912)
			{
				throw new InvalidDataException("ZIP 单个文件超过 512 MB：" + relative);
			}
			checked
			{
				total += size;
				if (total > 2147483648u)
				{
					throw new InvalidDataException("ZIP 解压后总大小超过 2 GB。");
				}
			}
		}

		public bool Includes(string relative)
		{
			return sizes.ContainsKey(relative);
		}

		public void Verify(string temporary)
		{
			using ZipArchive zipArchive = ZipFile.OpenRead(temporary);
			if (zipArchive.Entries.Count != sizes.Count || zipArchive.Entries.Any((ZipArchiveEntry entry) => !sizes.TryGetValue(entry.FullName.TrimEnd('/'), out var value) || entry.Length != value))
			{
				throw new IOException("打包期间项目文件发生变化，请重新导出。");
			}
		}
	}

	private sealed record ArtworkKey(string Section, string Owner)
	{
		internal string Resolve(ModProject project)
		{
			bool flag;
			switch (Section)
			{
			case "Recipes":
			case "Motion":
			case "Story":
				flag = true;
				break;
			default:
				flag = false;
				break;
			}
			if (!flag)
			{
				throw new InvalidDataException("制作参数类型无效。");
			}
			string text = ArtStore.PathFor(ProjectPath(project, Owner), Section);
			RequireWritableDestination(text);
			if (IsLink(text) || Directory.Exists(text))
			{
				throw new IOException("制作参数路径无效。");
			}
			return text;
		}
	}

	private sealed class EditBatch(ModProjectService service, ModProject project, string operation = "编辑项目")
	{
		private sealed class Change(string path, byte[]? original, Action<Stream>? write)
		{
			public readonly string Path = path;

			public readonly byte[]? Original = original;

			public readonly Action<Stream>? Write = write;

			public readonly string Staged = TemporaryPath(path);

			public readonly string Rollback = TemporaryPath(path);

			public ArtworkKey? Artwork;

			public XElement? DocumentRoot;

			public byte[]? Written;

			public bool Modified;

			private static string TemporaryPath(string path)
			{
				return System.IO.Path.Combine(System.IO.Path.GetDirectoryName(path), $".ruina-edit-{Guid.NewGuid():N}.tmp");
			}
		}

		private HashSet<string>? artworkPaths;

		private readonly List<Change> changes = new List<Change>();

		public bool RequireUndo { get; init; }

		private void RegisterArtwork(ArtworkKey key, Change item)
		{
			if (!EditPathComparer.Equals(key.Resolve(project), item.Path))
			{
				throw new InvalidDataException("制作参数位置已改变。");
			}
			if (artworkPaths == null)
			{
				artworkPaths = new HashSet<string>(EditPathComparer);
			}
			if (!artworkPaths.Add(item.Path))
			{
				throw new IOException("制作参数目标重复。");
			}
			artworkPaths.Add(item.Staged);
			artworkPaths.Add(item.Rollback);
			item.Artwork = key;
		}

		internal void TrackArtwork(ArtworkKey key, byte[]? original, byte[]? replacement)
		{
			Change item = new Change(key.Resolve(project), (original == null) ? null : SHA256.HashData(original), (replacement == null) ? null : ((Action<Stream>)((Stream output) =>
			{
				output.Write(replacement);
			})))
			{
				Modified = (original != replacement)
			};
			RegisterArtwork(key, item);
			changes.Add(item);
		}

		internal void RemoveAsset(string path, string expected)
		{
			path = CheckPath(path);
			byte[] array = Fingerprint(path);
			if (array == null || Convert.ToHexString(array) != expected)
			{
				throw Conflict(path);
			}
			changes.Add(new Change(path, array, null)
			{
				Modified = true
			});
		}

		internal void AddAsset(string path, Action<Stream> write)
		{
			path = CheckPath(path);
			if (File.Exists(path))
			{
				throw new IOException("同名文件已存在，请更换名称。" + path);
			}
			changes.Add(new Change(path, null, write)
			{
				Modified = true
			});
		}

		internal void ReplaceCover(string path, byte[] data)
		{
			path = CheckPath(path);
			changes.Add(new Change(path, Fingerprint(path), (Stream s) =>
			{
				s.Write(data);
			})
			{
				Modified = true
			});
		}

		private string CheckPath(string path)
		{
			RequireWritableDestination(project.RootPath);
			HashSet<string>? hashSet = artworkPaths;
			if (hashSet != null && hashSet.Contains(path))
			{
				RequireWritableDestination(path);
				if (IsLink(path) || Directory.Exists(path))
				{
					throw Conflict(path);
				}
				return path;
			}
			string text = ProjectPath(project, Path.GetRelativePath(project.RootPath, path));
			if (Directory.Exists(text))
			{
				throw new IOException("文件路径已被目录占用：" + text);
			}
			return text;
		}

		private static byte[]? Fingerprint(string path)
		{
			if (!File.Exists(path))
			{
				return null;
			}
			using FileStream source = File.OpenRead(path);
			return SHA256.HashData(source);
		}

		private static IOException Conflict(string path)
		{
			return new IOException("文件已在磁盘上更改或删除，请重新加载后再保存：" + path);
		}

		public XElement Xml(string path, string? expectedRoot = null, Func<XElement>? create = null)
		{
			path = CheckPath(path);
			Change change = changes.FirstOrDefault((Change change3) => EditPathComparer.Equals(change3.Path, path));
			if (change != null)
			{
				if (change.DocumentRoot == null || (expectedRoot != null && change.DocumentRoot.Name != expectedRoot))
				{
					throw new InvalidDataException("同一操作对文件提出了不兼容的编辑：" + path);
				}
				return change.DocumentRoot;
			}
			byte[] array = Fingerprint(path);
			XDocument doc = ((array == null) ? new XDocument(create?.Invoke() ?? throw new FileNotFoundException("未找到项目文件：" + path, path)) : XDocument.Load(path, LoadOptions.PreserveWhitespace));
			XElement xElement = doc.Root ?? throw new InvalidDataException("XML 无根节点：" + path);
			if (expectedRoot != null && xElement.Name != expectedRoot)
			{
				throw new InvalidDataException($"{path} 的根节点应为 {expectedRoot}，实际为 {xElement.Name}。");
			}
			Change change2 = new Change(path, array, (Stream output) =>
			{
				doc.Save(output, SaveOptions.DisableFormatting);
			})
			{
				Modified = (array == null),
				DocumentRoot = xElement
			};
			doc.Changed += (object? _, XObjectChangeEventArgs _) =>
			{
				change2.Modified = true;
			};
			changes.Add(change2);
			return xElement;
		}

		public void Text(string path, string text, string? expectedContent, Encoding encoding)
		{
			path = CheckPath(path);
			if (changes.Any((Change change) => EditPathComparer.Equals(change.Path, path)))
			{
				throw new InvalidDataException("同一操作内不能重复覆盖文本文件：" + path);
			}
			byte[] array = Fingerprint(path);
			if (expectedContent != null && (array == null || File.ReadAllText(path) != expectedContent))
			{
				throw Conflict(path);
			}
			changes.Add(new Change(path, array, (Stream output) =>
			{
				using StreamWriter streamWriter = new StreamWriter(output, encoding, -1, leaveOpen: true);
				streamWriter.Write(text);
			})
			{
				Modified = true
			});
		}

		private void Verify(string path, byte[]? expected)
		{
			byte[] array = Fingerprint(CheckPath(path));
			bool num;
			if (expected != null)
			{
				if (array == null)
				{
					goto IL_0032;
				}
				num = !expected.SequenceEqual(array);
			}
			else
			{
				num = array != null;
			}
			if (!num)
			{
				return;
			}
			goto IL_0032;
			IL_0032:
			throw Conflict(path);
		}

		private void Cleanup(string path)
		{
			try
			{
				File.Delete(CheckPath(path));
			}
			catch (InvalidDataException)
			{
			}
			catch (IOException)
			{
			}
			catch (UnauthorizedAccessException)
			{
			}
		}

		public void Commit()
		{
			Apply(replay: false);
		}

		private void Apply(bool replay)
		{
			lock (EditLock)
			{
				Change[] array = changes.Where((Change c) => c.Modified).ToArray();
				if (array.Length == 0)
				{
					return;
				}
				if (RequireUndo && service.history == null)
				{
					throw new InvalidOperationException("撤销已关闭，请重新开启后预览。");
				}
				for (DirectoryInfo directoryInfo = new DirectoryInfo(project.RootPath); directoryInfo != null; directoryInfo = directoryInfo.Parent)
				{
					if (IsLink(directoryInfo.FullName))
					{
						throw new IOException("不能通过链接目录编辑文件：" + directoryInfo.FullName);
					}
				}
				Change[] array2 = array;
				Stack<Change> stack = new Stack<Change>(array2.Length);
				EditSession editSession = null;
				try
				{
					Change[] array3;
					if (replay)
					{
						array3 = array2;
						foreach (Change change in array3)
						{
							Verify(change.Path, change.Original);
						}
					}
					array3 = array2;
					foreach (Change change2 in array3)
					{
						if (change2.Write != null)
						{
							CheckPath(change2.Path);
							Directory.CreateDirectory(Path.GetDirectoryName(change2.Path));
							using FileStream fileStream = new FileStream(change2.Staged, FileMode.CreateNew, FileAccess.Write, FileShare.None);
							change2.Write(fileStream);
							fileStream.Flush(flushToDisk: true);
						}
					}
					foreach (Change change8 in changes)
					{
						Verify(change8.Path, change8.Original);
					}
					if (!replay)
					{
						EditSession history = service.history;
						if ((object)history != null)
						{
							array3 = array;
							foreach (Change change3 in array3)
							{
								if (change3.Write != null)
								{
									change3.Written = Fingerprint(CheckPath(change3.Staged)) ?? throw Conflict(change3.Path);
								}
							}
							array2 = array.Where((Change c) => c.Original == null || c.Written == null || !c.Original.SequenceEqual(c.Written)).ToArray();
							if (array2.Length == 0)
							{
								return;
							}
							editSession = CaptureHistory(history, array2);
							if (RequireUndo && editSession.OversizedRoot == HistoryRoot(project))
							{
								throw new InvalidDataException("本批复制超过 32 MiB 撤销上限，请减少素材或记录后重试。");
							}
						}
					}
					array3 = array2;
					foreach (Change change4 in array3)
					{
						if (!replay && service.CreateBackups && change4.Original != null && (object)change4.Artwork == null)
						{
							if (!service.PortableBackups)
							{
								CheckPath(change4.Path + ".bak");
							}
							service.BackupOnce(project, change4.Path);
						}
					}
					array3 = array2;
					foreach (Change change5 in array3)
					{
						Verify(change5.Path, change5.Original);
						if (change5.Write == null)
						{
							File.Move(change5.Path, change5.Rollback);
						}
						else if (change5.Original == null)
						{
							File.Move(change5.Staged, change5.Path);
						}
						else
						{
							File.Replace(change5.Staged, change5.Path, change5.Rollback);
						}
						stack.Push(change5);
						if (((object)service.history != null || change5.Written != null) && change5.Original != null)
						{
							Verify(change5.Rollback, change5.Original);
						}
					}
					array3 = array2;
					foreach (Change change6 in array3)
					{
						if ((object)service.history != null || change6.Written != null)
						{
							Verify(change6.Path, change6.Written);
						}
					}
					if ((object)editSession != null)
					{
						service.history = editSession;
					}
				}
				catch (Exception innerException)
				{
					List<string> list = new List<string>();
					foreach (Change item in stack)
					{
						try
						{
							if ((object)service.history != null || item.Written != null)
							{
								Verify(item.Path, item.Written);
							}
							else
							{
								CheckPath(item.Path);
							}
							if (item.Original == null)
							{
								File.Delete(item.Path);
							}
							else
							{
								File.Move(item.Rollback, item.Path, item.Write != null);
							}
						}
						catch (Exception ex)
						{
							string value = ((item.Original == null) ? "请检查新文件" : ("原文件保留在 " + item.Rollback));
							list.Add($"{item.Path}（{value}）：{ex.Message}");
						}
					}
					if (list.Count > 0)
					{
						throw new IOException("保存失败，以下文件需手动恢复：" + string.Join("；", list), innerException);
					}
					throw;
				}
				finally
				{
					Change[] array3 = array;
					foreach (Change change7 in array3)
					{
						Cleanup(change7.Staged);
					}
				}
				foreach (Change item2 in stack)
				{
					Cleanup(item2.Rollback);
				}
				if ((object)editSession != null && editSession.OversizedRoot == null)
				{
					List<RecordedEdit> entries = editSession.Entries;
					if (entries != null && entries.Count > 0)
					{
						ModProjectService modProjectService = service;
						List<RecordedEdit> entries2 = editSession.Entries;
						modProjectService.TryRecordAutomatic(entries2[entries2.Count - 1]);
					}
				}
			}
		}

		private EditSession CaptureHistory(EditSession session, IReadOnlyList<Change> writes)
		{
			string text = HistoryRoot(project);
			long num = 0L;
			foreach (Change write in writes)
			{
				if (write.Original != null)
				{
					num += new FileInfo(write.Path).Length;
				}
				if (write.Write != null)
				{
					num += new FileInfo(write.Staged).Length;
				}
				if (num > 33554432)
				{
					return session.Without(text, oversized: true);
				}
			}
			FileDelta[] array = new FileDelta[writes.Count];
			string[] array2 = new string[writes.Count];
			long remaining = num;
			for (int i = 0; i < writes.Count; i++)
			{
				Change change = writes[i];
				byte[] array3 = ((change.Original == null) ? null : ReadSnapshot(change.Path));
				if (array3 != null && !SHA256.HashData(array3).SequenceEqual(change.Original))
				{
					throw Conflict(change.Path);
				}
				byte[] array4 = ((change.Write == null) ? null : ReadSnapshot(change.Staged));
				if (array4 != null && !SHA256.HashData(array4).SequenceEqual(change.Written))
				{
					throw Conflict(change.Path);
				}
				int num2 = i;
				ArtworkKey artwork = change.Artwork;
				array2[num2] = (((object)artwork != null) ? ("制作参数/" + artwork.Section + "/" + artwork.Owner) : Path.GetRelativePath(text, change.Path).Replace('\\', '/'));
				array[i] = new FileDelta(array2[i], array3, array4, change.Artwork);
			}
			if (remaining != 0L)
			{
				throw new IOException("保存期间文件大小发生变化，请重新加载。");
			}
			EditHistoryStep step = new EditHistoryStep(operation, Array.AsReadOnly(array2));
			return session.Append(new RecordedEdit(text, step, array, num));
			byte[] ReadSnapshot(string path)
			{
				using FileStream fileStream = File.OpenRead(CheckPath(path));
				long length = fileStream.Length;
				if (length > remaining)
				{
					throw Conflict(path);
				}
				byte[] array5 = new byte[(int)length];
				fileStream.ReadExactly(array5);
				remaining -= array5.Length;
				return array5;
			}
		}

		public void Replay(RecordedEdit edit, bool redo)
		{
			if (!Directory.Exists(project.RootPath))
			{
				throw new DirectoryNotFoundException("项目目录已移动。");
			}
			FileDelta[] files = edit.Files;
			foreach (FileDelta fileDelta in files)
			{
				string path = fileDelta.Artwork?.Resolve(project) ?? CheckPath(ProjectPath(project, fileDelta.RelativePath));
				byte[] array = (redo ? fileDelta.Before : fileDelta.After);
				byte[] content = (redo ? fileDelta.After : fileDelta.Before);
				Change item = new Change(path, (array == null) ? null : SHA256.HashData(array), (content == null) ? null : ((Action<Stream>)((Stream output) =>
				{
					output.Write(content);
				})))
				{
					Modified = true,
					Written = ((content == null) ? null : SHA256.HashData(content))
				};
				if (fileDelta.Artwork != null)
				{
					RegisterArtwork(fileDelta.Artwork, item);
				}
				changes.Add(item);
			}
			Apply(replay: true);
		}

		internal void BuildOutput(string path, byte[]? before, byte[] content)
		{
			path = CheckPath(path);
			Verify(path, before);
			changes.Add(new Change(path, before, (Stream output) =>
			{
				output.Write(content);
			})
			{
				Modified = true,
				Written = SHA256.HashData(content)
			});
		}

		internal void ExpectAbsent(string path)
		{
			path = CheckPath(path);
			Verify(path, null);
			changes.Add(new Change(path, null, null));
		}

		internal void ExpectText(string path, string expected)
		{
			path = CheckPath(path);
			byte[] array = Fingerprint(path);
			if (array == null || File.ReadAllText(path) != expected)
			{
				throw Conflict(path);
			}
			changes.Add(new Change(path, array, null));
		}

		internal void Restore(string path, string? expected, string input, string hash)
		{
			path = CheckPath(path);
			byte[] array = Fingerprint(path);
			if (((array == null) ? null : Convert.ToHexString(array)) != expected)
			{
				throw Conflict(path);
			}
			changes.Add(new Change(path, array, (Stream stream) =>
			{
				using FileStream fileStream = File.OpenRead(input);
				if (Convert.ToHexString(SHA256.HashData(fileStream)) != hash)
				{
					throw Conflict(input);
				}
				fileStream.Position = 0L;
				fileStream.CopyTo(stream);
			})
			{
				Modified = true
			});
		}

		internal void RequireSameAsset(string path, byte[] hash)
		{
			path = CheckPath(path);
			byte[] array = Fingerprint(path);
			if (array == null || !hash.SequenceEqual(array))
			{
				throw new IOException("同名素材内容不同，已停止。请先取消该素材或在来源副本改名。" + path);
			}
			changes.Add(new Change(path, array, null));
		}

		internal void NewArtwork(string path, byte[] bytes)
		{
			path = CheckPath(path);
			if (File.Exists(path) || changes.Any((Change c) => EditPathComparer.Equals(c.Path, path)))
			{
				throw new IOException("已有同名文件，请选择新名称。");
			}
			changes.Add(new Change(path, null, (Stream s) =>
			{
				s.Write(bytes);
			})
			{
				Modified = true
			});
		}
	}

	private sealed record AssetField(string Raw, string Label, bool Audio, Action<string> Set);

	internal sealed record AutoEntry(string File, DateTime Saved, long Bytes)
	{
		public override string ToString()
		{
			return $"{Saved:yyyy-MM-dd HH:mm:ss.fff}    ·    {(double)Bytes / 1024.0:N1} KiB";
		}
	}

	internal enum DeliveryKind
	{
		Runtime,
		Zip,
		Workshop,
		Source,
		Media,
		Delta
	}

	internal sealed record DeliverySet(string[] Rows, int Count, Action<string> Write);

	internal sealed record DeliveryManifest(int Schema, string Project, string BaseSha256, Dictionary<string, string> Base, Dictionary<string, string> Result, string[] Remove);

	private sealed record DeltaPart(string Path, long Size, string? Object);

	private sealed record DeltaManifest(string Format, string Id, DeltaPart[] Parts);

	internal sealed record DeltaResult(string File, int Added, int Reused);

	internal sealed record DeployRecord(string Target, string Project, List<string> Packages);

	internal sealed record DeployPreview(string Target, string[] Changes, Func<Task> Apply);

	internal sealed record TermIssue(string Kind, string Id, string Field, string Source, string Previous, string Note)
	{
		public override string ToString()
		{
			return $"{Kind}   {Id}   {Field}   ·   {Note}";
		}
	}

	private sealed record FileDelta(string RelativePath, byte[]? Before, byte[]? After, ArtworkKey? Artwork);

	private sealed record RecordedEdit(string Root, EditHistoryStep Step, FileDelta[] Files, long Bytes, bool Applied = true);

	private sealed record EditSession(List<RecordedEdit> Entries, string? OversizedRoot = null)
	{
		public EditSession Without(string root, bool oversized = false)
		{
			List<RecordedEdit> entries = Entries.Where((RecordedEdit e) => !EditPathComparer.Equals(root, e.Root)).ToList();
			string? oversizedRoot;
			if (oversized)
			{
				oversizedRoot = root;
			}
			else
			{
				oversizedRoot = (EditPathComparer.Equals(root, OversizedRoot) ? null : OversizedRoot);
			}
			return new EditSession(entries, oversizedRoot);
		}

		public EditSession Append(RecordedEdit edit)
		{
			List<RecordedEdit> list = Entries.Where((RecordedEdit e) => e.Applied || !EditPathComparer.Equals(edit.Root, e.Root)).ToList();
			list.Add(edit);
			long num = list.Sum((RecordedEdit e) => e.Bytes);
			while (list.Count > 40 || num > 33554432)
			{
				RecordedEdit first = list[0];
				int index = ((!first.Applied) ? list.FindLastIndex((RecordedEdit e) => EditPathComparer.Equals(first.Root, e.Root)) : 0);
				num -= list[index].Bytes;
				list.RemoveAt(index);
			}
			return new EditSession(list, EditPathComparer.Equals(edit.Root, OversizedRoot) ? null : OversizedRoot);
		}
	}

	internal sealed record IdChange(string Overview, Action Apply);

	internal sealed record LocalAssembly(string File, string Name, Version Version, string Digest, (string Name, Version Version)[] References);

	internal sealed class LocalMod
	{
		public required string Folder { get; init; }

		public string Title { get; set; } = "";

		public string Id { get; set; } = "";

		public long Bytes { get; set; }

		public string Format { get; set; } = "";

		public string[] Required { get; set; } = Array.Empty<string>();

		public List<LocalAssembly> Assemblies { get; } = new List<LocalAssembly>();

		public List<string> Warnings { get; } = new List<string>();

		public List<string> Extensions { get; } = new List<string>();

		public string Description => string.Join("\n", new string[5]
		{
			$"{Title}    {Id}    ·    清单格式 {Format}    ·    {Bytes:N0} 字节",
			Folder,
			"清单依赖    " + ((Required.Length != 0) ? string.Join("、", Required) : "未找到已识别字段"),
			"扩展线索    " + ((Extensions.Count > 0) ? string.Join("、", Extensions) : "未识别"),
			"程序集    " + ((Assemblies.Count == 0) ? "未找到托管程序集" : "仅读取元数据")
		}.Concat(Assemblies.Select((LocalAssembly dll) => $"  {dll.File}   ·   {dll.Name} {dll.Version}   ·   SHA-256 {dll.Digest}\n  引用    " + string.Join("、", dll.References.Select(((string Name, Version Version) r) => r.Name + " " + r.Version)))).Concat(Warnings.Select((string note) => "待核对    " + note)));

		public override string ToString()
		{
			return $"{((Warnings.Count == 0) ? "·" : $"⚠ {Warnings.Count}")}   {Title}   {Id}   ·   {(double)Bytes / 1048576.0:F2} MiB   ·   {Assemblies.Count} DLL";
		}
	}

	internal sealed record RestoreFile(string Name, string Status, string? Detail, Action? Restore)
	{
		public override string ToString()
		{
			return Status + "   ·   " + Name;
		}
	}

	internal sealed class SnapshotView(string path, List<RestoreFile> files) : IDisposable
	{
		public List<RestoreFile> Files => files;

		public void Dispose()
		{
			if (Directory.Exists(path))
			{
				Directory.Delete(path, recursive: true);
			}
		}
	}

	internal sealed record TransferPlan(List<string> Changes, List<string> Warnings, Action Apply);

	public sealed record TranslationChange(int Row, string Category, string Id, string Field, string Source, string Previous, string Translation, string File)
	{
		public bool Overwrites => Previous.Length != 0;

		public override string ToString()
		{
			return $"{(Overwrites ? "替换" : "新增")}   {Category}   {Id}   {Field}";
		}
	}

	public sealed class TranslationPlan
	{
		public string SourceLanguage { get; internal init; } = "";

		public string TargetLanguage { get; internal init; } = "";

		public IReadOnlyList<TranslationChange> Changes { get; internal init; } = Array.Empty<TranslationChange>();

		public int Empty { get; internal init; }

		public int Unchanged { get; internal init; }

		internal Action<ModProject> Commit { get; init; }

		internal TranslationPlan()
		{
		}
	}

	private sealed record TranslationType(string Category, string Manifest, string Folder, string File, string Tag, string Key, string RecordName, string[] DataFiles, string[] Fields);

	private sealed record TranslationCell(TranslationType Type, string Id, string Field, string Source, string Previous, string Path, XElement? Entry)
	{
		public string Label
		{
			get
			{
				if (!(Field == "Desc"))
				{
					return "名称";
				}
				return "描述";
			}
		}

		public string[] Metadata(ModProject project, string target, string previous)
		{
			string[] array = new string[8]
			{
				CsvSafe(project.Id),
				project.DefaultLanguage,
				target,
				Type.Category,
				CsvSafe(Id),
				Label,
				CsvSafe(Source),
				previous
			};
			string text = System.IO.Path.GetRelativePath(project.RootPath, Path).Replace('\\', '/');
			byte[] array2 = SHA256.HashData(Encoding.UTF8.GetBytes(string.Join('\0', array) + "\0" + text));
			string[] array3 = array;
			int num = 0;
			string[] array4 = new string[1 + array3.Length];
			ReadOnlySpan<string> readOnlySpan = new ReadOnlySpan<string>(array3);
			readOnlySpan.CopyTo(new Span<string>(array4).Slice(num, readOnlySpan.Length));
			num += readOnlySpan.Length;
			array4[num] = "v1-" + Convert.ToHexString(array2.AsSpan(0, 12));
			return array4;
		}
	}

	private sealed class Inspection(ModProjectService service, ModProject current)
	{
		private const string Manifest = "StageModInfo.xml";

		private const string LocalizeManifest = "StageModLocalizeInfo.xml";

		private readonly ModProject project = new ModProject
		{
			RootPath = current.RootPath,
			Id = current.Id,
			DefaultLanguage = current.DefaultLanguage
		};

		private readonly List<ValidationFinding> findings = new List<ValidationFinding>();

		private readonly HashSet<string> visited = new HashSet<string>(OperatingSystem.IsWindows() ? StringComparer.OrdinalIgnoreCase : StringComparer.Ordinal);

		private readonly HashSet<string> localizationFolders = new HashSet<string>(StringComparer.OrdinalIgnoreCase);

		private readonly Dictionary<string, string> data = new Dictionary<string, string>
		{
			["CardInfo"] = "Data/CardInfo.xml",
			["Passive"] = "Data/PassiveList.xml",
			["EquipPage_Librarian"] = "Data/EquipPage_Librarian.xml",
			["EquipPage_Enemy"] = "Data/EquipPage_Enemy.xml",
			["Stage"] = "Data/StageInfo.xml",
			["EnemyUnit"] = "Data/EnemyUnitInfo.xml",
			["Deck"] = "Data/Deck_Enemy.xml",
			["Dialog"] = "Data/Combat_Dialog.xml",
			["DropBook"] = "Data/Dropbook.xml",
			["CardDropTable"] = "Data/CardDropTable.xml",
			["BookDesc"] = "Data/BookStory.xml"
		};

		private static readonly HashSet<string> TextFiles = new HashSet<string>(StringComparer.OrdinalIgnoreCase) { "_BattleCards.txt", "_Books.txt", "_PassiveDesc.txt", "EnemyName.txt", "Dropbook.txt", "StageName.txt", "_BattleCardAbilities.txt", "_EffectTexts.txt", "_BattleDialog.txt" };

		private readonly Dictionary<string, HashSet<string>> referenceIds = new Dictionary<string, HashSet<string>>();

		public IReadOnlyList<ValidationFinding> Run()
		{
			CheckManifest();
			bool flag = CheckLocalizationManifest();
			HashSet<string> names = (flag ? CheckLocalizationIds("BattleCardNameInfo", "BattlesCards", "_BattleCards.txt", "BattleCardDescRoot", "BattleCardDesc", "ID") : null);
			HashSet<string> books = (flag ? CheckLocalizationIds("BookDescInfo", "Books", "_Books.txt", "BookDescRoot", "BookDesc", "BookID") : null);
			HashSet<string> ids = (flag ? CheckLocalizationIds("PassiveDescInfo", "PassiveDesc", "_PassiveDesc.txt", "PassiveDescRoot", "PassiveDesc", "ID") : null);
			HashSet<string> hashSet = new HashSet<string>(StringComparer.Ordinal);
			foreach (var (text, xElement) in Records(data["Passive"], "PassiveXmlRoot", "Passive"))
			{
				hashSet.Add(text);
				Number(data["Passive"], xElement.Element("Cost"), "被动 " + text + " 消耗", 0);
				CheckName(ids, data["Passive"], xElement, text);
			}
			CheckBooks(data["EquipPage_Librarian"], books, hashSet);
			if (data["EquipPage_Librarian"] != data["EquipPage_Enemy"])
			{
				CheckBooks(data["EquipPage_Enemy"], books, hashSet);
			}
			CheckCards(data["CardInfo"], names);
			CheckInvitations();
			try
			{
				if (File.Exists(RuleFile(current)) && (ReadRules(current, out string _).Count > 0 || File.Exists(ProjectPath(current, "Assemblies", RuleAssemblyName(current)))))
				{
					string path = RuleStamp(current);
					if (!File.Exists(ProjectPath(current, "Assemblies", RuleAssemblyName(current))) || !File.Exists(path) || File.ReadAllText(path) != RuleHash(current))
					{
						Error("Code/VisualRules.json", null, "可视化规则尚未编译或与 DLL 不一致。请在可视化效果中编译全部规则。");
					}
				}
			}
			catch (Exception ex) when ((ex is IOException || ex is InvalidDataException || ex is JsonException || ex is UnauthorizedAccessException) ? true : false)
			{
				Error("Code/VisualRules.json", null, "无法核验效果规则。" + ex.Message);
			}
			try
			{
				foreach (string item in EnumerateProjectFiles(project.RootPath).Select(Relative))
				{
					if (!visited.Contains(item))
					{
						if (item.EndsWith(".xml", StringComparison.OrdinalIgnoreCase))
						{
							ReadXml(item, syntaxOnly: true);
						}
						else if (item.EndsWith(".txt", StringComparison.OrdinalIgnoreCase) && (item.StartsWith("LocalizeManager/", StringComparison.OrdinalIgnoreCase) || localizationFolders.Contains(Path.GetDirectoryName(item) ?? "")))
						{
							ReadXml(item, syntaxOnly: true, !TextFiles.Contains(Path.GetFileName(item)));
						}
					}
				}
			}
			catch (Exception ex2) when (IsFileError(ex2))
			{
				findings.Add(new ValidationFinding("error", "项目目录读取失败：" + ex2.Message));
			}
			return (from f in findings.Distinct()
				orderby f.IsBlocking descending
				select f).ThenBy((ValidationFinding f) => f.File, StringComparer.Ordinal).ThenBy((ValidationFinding f) => f.Line).ToArray();
		}

		private string Relative(string path)
		{
			return Path.GetRelativePath(project.RootPath, path).Replace('\\', '/');
		}

		private static int? Line(XObject? node)
		{
			if (node == null || !((IXmlLineInfo)node).HasLineInfo())
			{
				return null;
			}
			return ((IXmlLineInfo)node).LineNumber;
		}

		private void Error(string file, XObject? node, string message)
		{
			findings.Add(new ValidationFinding("error", message, file, Line(node)));
		}

		private void Warn(string file, XObject? node, string message)
		{
			findings.Add(new ValidationFinding("warning", message, file, Line(node)));
		}

		private static bool IsFileError(Exception ex)
		{
			if (ex is IOException || ex is InvalidDataException || ex is UnauthorizedAccessException || ex is ArgumentException || ex is NotSupportedException || ex is InvalidOperationException)
			{
				return true;
			}
			return false;
		}

		private XElement? ReadXml(string file, bool syntaxOnly = false, bool allowPlainText = false)
		{
			visited.Add(file);
			try
			{
				string path = ProjectPath(project, file);
				if (!File.Exists(path))
				{
					if (file == "StageModInfo.xml")
					{
						Error(file, null, "缺少 StageModInfo.xml，无法识别为完整 Mod 项目。");
					}
					return null;
				}
				if (allowPlainText && !LooksLikeXml(path))
				{
					return null;
				}
				using FileStream input = File.OpenRead(path);
				using XmlReader xmlReader = XmlReader.Create(input, new XmlReaderSettings
				{
					DtdProcessing = DtdProcessing.Prohibit,
					XmlResolver = null
				});
				if (!syntaxOnly)
				{
					return XDocument.Load(xmlReader, LoadOptions.SetLineInfo).Root;
				}
				while (xmlReader.Read())
				{
				}
			}
			catch (XmlException ex)
			{
				findings.Add(new ValidationFinding("error", "XML 错误：" + file + " — " + ex.Message, file, (ex.LineNumber > 0) ? new int?(ex.LineNumber) : ((int?)null)));
			}
			catch (Exception ex2) when (IsFileError(ex2))
			{
				Error(file, null, "文件读取失败：" + file + " — " + ex2.Message);
			}
			return null;
		}

		private string? ResolvePath(string file, XElement node, string raw, string label)
		{
			try
			{
				string text = ((raw.StartsWith('\\') || raw.StartsWith('/')) ? raw.Substring(1) : raw);
				return ProjectPath(project, text);
			}
			catch (Exception ex) when (IsFileError(ex))
			{
				Error(file, node, label + "路径越界或无效：" + raw);
				return null;
			}
		}

		private void CheckManifest()
		{
			XElement xElement = ReadXml("StageModInfo.xml");
			if (xElement == null)
			{
				return;
			}
			XElement xElement2 = xElement.Element("Workshop");
			XElement xElement3 = xElement2?.Element("ID");
			project.Id = xElement3?.Value.Trim() ?? "";
			if (string.IsNullOrWhiteSpace(xElement3?.Value))
			{
				Error("StageModInfo.xml", xElement3 ?? xElement2 ?? xElement, "StageModInfo.xml 的 Workshop/ID 不能为空。");
			}
			else if (xElement3.Value.Any((char c) => !char.IsAsciiLetterOrDigit(c) && c != '_' && c != '-'))
			{
				Warn("StageModInfo.xml", xElement3, "Workshop/ID 含有非 ASCII 字母、数字、下划线或连字符的字符，请确认游戏兼容性。");
			}
			XElement xElement4 = xElement2?.Element("PreviewImage");
			if (xElement4 != null && !string.IsNullOrWhiteSpace(xElement4.Value))
			{
				string text = ResolvePath("StageModInfo.xml", xElement4, xElement4.Value.Trim(), "Workshop 预览图");
				if (text != null && !File.Exists(text))
				{
					Warn("StageModInfo.xml", xElement4, "Workshop 预览图不存在：" + xElement4.Value);
				}
			}
			foreach (XElement item in xElement.Elements("InvitationFile").Elements())
			{
				string text2 = (string?)item.Attribute("Exist");
				bool flag = text2 == "1" || string.Equals(text2, "true", StringComparison.OrdinalIgnoreCase);
				XElement xElement6 = item.Element("Path");
				string text3 = xElement6?.Value.Trim() ?? "";
				if (!flag && text3.Length == 0)
				{
					continue;
				}
				string text4 = ResolvePath("StageModInfo.xml", xElement6 ?? item, text3, "清单文件");
				if (text4 == null)
				{
					continue;
				}
				string localName = item.Name.LocalName;
				if (data.ContainsKey(localName) || localName == "BookDesc")
				{
					if (!text4.EndsWith(".xml", StringComparison.OrdinalIgnoreCase))
					{
						Error("StageModInfo.xml", xElement6, "清单中 " + localName + " 应指向 XML 数据文件。");
						continue;
					}
					if (data.ContainsKey(localName))
					{
						data[localName] = Relative(text4);
					}
				}
				if (flag && !File.Exists(text4))
				{
					Warn("StageModInfo.xml", xElement6, "清单引用文件不存在：" + text3);
				}
			}
		}

		private bool CheckLocalizationManifest()
		{
			XElement xElement = ReadXml("StageModLocalizeInfo.xml");
			if (xElement == null)
			{
				return !findings.Any((ValidationFinding f) => f.File == "StageModLocalizeInfo.xml");
			}
			XElement xElement2 = xElement.Element("LocalizationFile")?.Element("DefaultLanguage");
			string text;
			try
			{
				text = CheckLanguage(xElement2?.Value ?? project.DefaultLanguage);
			}
			catch (InvalidDataException ex)
			{
				Error("StageModLocalizeInfo.xml", xElement2 ?? xElement, "DefaultLanguage：" + ex.Message);
				return false;
			}
			project.DefaultLanguage = text;
			bool result = true;
			foreach (XElement item in xElement.Descendants().Where((XElement x) =>
			{
				switch (x.Name.LocalName)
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
				if (!string.IsNullOrWhiteSpace(item.Value))
				{
					string raw = item.Value.Trim().Replace("{0}", text).TrimEnd(new char[2] { '/', '\\' });
					string text2 = ResolvePath("StageModLocalizeInfo.xml", item, raw, "本地化清单文件");
					if (text2 == null)
					{
						result = false;
					}
					else if (item.Ancestors("LocalizationFile").Any())
					{
						localizationFolders.Add(Path.GetRelativePath(project.RootPath, text2));
					}
				}
			}
			return result;
		}

		private HashSet<string>? CheckLocalizationIds(string key, string folder, string fileName, string rootName, string tag, string attribute)
		{
			HashSet<string> hashSet = new HashSet<string>(StringComparer.Ordinal);
			string[] array;
			try
			{
				array = service.LocalizationFiles(project, key, folder, fileName).Select(Relative).ToArray();
			}
			catch (Exception ex) when (IsFileError(ex) || ex is XmlException)
			{
				Error("StageModLocalizeInfo.xml", null, "本地化路径无效（" + key + "）：" + ex.Message);
				return null;
			}
			bool flag = true;
			string[] array2 = array;
			foreach (string text in array2)
			{
				bool flag2 = Path.GetFileName(text).Equals(fileName, StringComparison.OrdinalIgnoreCase);
				XElement xElement = ReadXml(text);
				if (xElement == null)
				{
					flag = false;
					continue;
				}
				if (flag2 && xElement.Name != rootName)
				{
					Error(text, xElement, $"本地化根节点应为 {rootName}，实际为 {xElement.Name}。");
					flag = false;
					continue;
				}
				foreach (XElement item in xElement.Descendants(tag))
				{
					string text2 = ((string?)item.Attribute(attribute))?.Trim();
					if (string.IsNullOrEmpty(text2))
					{
						Error(text, item, tag + " 缺少 " + attribute + "。");
					}
					else if (!hashSet.Add(text2))
					{
						Error(text, item, $"重复 ID：{text} / {tag} / {text2}");
					}
				}
			}
			if (!flag)
			{
				return null;
			}
			return hashSet;
		}

		private void CheckName(HashSet<string>? ids, string file, XElement node, string id)
		{
			if (ids != null && !ids.Contains(id))
			{
				Warn(file, node, $"缺少本地化记录：{Path.GetFileName(file)} ID={id}（{project.DefaultLanguage}）");
			}
		}

		private IEnumerable<(string Id, XElement Node)> Records(string file, string rootName, string tag)
		{
			XElement xElement = ReadXml(file);
			if (xElement == null)
			{
				yield break;
			}
			if (xElement.Name != rootName)
			{
				Error(file, xElement, $"根节点应为 {rootName}，实际为 {xElement.Name}。");
				yield break;
			}
			HashSet<string> ids = new HashSet<string>(StringComparer.Ordinal);
			foreach (XElement item in xElement.Elements(tag))
			{
				string text = ((string?)item.Attribute("ID"))?.Trim();
				if (string.IsNullOrEmpty(text))
				{
					Error(file, item, tag + " 缺少 ID。");
				}
				else if (!ids.Add(text))
				{
					Error(file, item, $"重复 ID：{file} / {tag} / {text}");
				}
				else
				{
					yield return (Id: text, Node: item);
				}
			}
		}

		private int? Number(string file, XObject? node, string field, int? minimum = null)
		{
			if (node == null)
			{
				return null;
			}
			string text = ((node is XAttribute xAttribute) ? xAttribute.Value : ((XElement)node).Value);
			if (!int.TryParse(text, NumberStyles.Integer, CultureInfo.InvariantCulture, out var result))
			{
				Error(file, node, field + " 必须是整数：" + text);
				return null;
			}
			if (result < minimum)
			{
				Warn(file, node, $"数值超出编辑器常规范围：{field} 为 {result}，建议至少为 {minimum}。");
			}
			return result;
		}

		private HashSet<string> Ids(string file)
		{
			if (!referenceIds.TryGetValue(file, out HashSet<string> value))
			{
				value = (referenceIds[file] = new HashSet<string>());
			}
			return value;
		}

		private void CheckInvitations()
		{
			List<(InvitationTable, string, string, XElement)> list = new List<(InvitationTable, string, string, XElement)>();
			InvitationTable[] tables = InvitationTable.Tables;
			foreach (InvitationTable invitationTable in tables)
			{
				string text = data[invitationTable.Key];
				XElement xElement = ReadXml(text);
				if (xElement == null)
				{
					continue;
				}
				if (xElement.Name != invitationTable.Root)
				{
					Error(text, xElement, $"根节点应为 {invitationTable.Root}，实际为 {xElement.Name}。");
					continue;
				}
				foreach (XElement item3 in invitationTable.Rows(xElement))
				{
					string text2 = invitationTable.Id(item3);
					string item = (int.TryParse(text2, out var result) ? result.ToString() : text2);
					if (!Ids(text).Add(item))
					{
						Error(text, item3, "重复 ID：" + invitationTable.Label + " " + text2);
					}
					bool flag = invitationTable.Key == "Stage" && item3.Attribute("id") == null && item3.Attribute("ID") != null;
					if (flag)
					{
						Warn(text, item3, "接待 " + text2 + " 使用旧版结构。请在接待编辑中打开并保存以转换格式。");
					}
					XElement xElement3 = (flag ? invitationTable.Draft(item3) : item3);
					list.Add((invitationTable, text, text2, xElement3));
					foreach (var item4 in invitationTable.Problems(xElement3))
					{
						if (!InvitationTable.ValidId(text2) || item4.Message.Contains("引用的 ID 无效"))
						{
							object node;
							if (!flag)
							{
								(node, _) = item4;
							}
							else
							{
								node = item3;
							}
							Error(text, (XObject?)node, $"{invitationTable.Label} {text2} · {item4.Message}");
						}
						else
						{
							object node2;
							if (!flag)
							{
								(node2, _) = item4;
							}
							else
							{
								node2 = item3;
							}
							Warn(text, (XObject?)node2, $"{invitationTable.Label} {text2} · {item4.Message}");
						}
					}
				}
			}
			foreach (var (invitationTable2, file, value, xElement4) in list)
			{
				if (invitationTable2.Key == "Stage")
				{
					foreach (XElement item5 in from n in xElement4.Elements("Story")
						where !string.IsNullOrWhiteSpace(n.Value)
						select n)
					{
						try
						{
							StoryPair storyPair = service.OpenStory(project, item5.Value);
							if (storyPair.BaseEffect == null)
							{
								Warn(file, item5, $"接待 {value} 缺少演出文件 {Path.GetFileName(storyPair.EffectPath)}，请核对剧情目录。");
							}
							else if (storyPair.Lines.GroupBy(StoryPair.Id).Any((IGrouping<string, XElement> g) => g.Count() > 1))
							{
								Warn(file, item5, $"接待 {value} 剧情 {item5.Value} 跨场景共用编号，请核对演出对应关系。");
							}
						}
						catch (Exception ex) when ((ex is IOException || ex is UnauthorizedAccessException || ex is XmlException || ex is InvalidDataException || ex is ArgumentException) ? true : false)
						{
							Warn(file, item5, $"接待 {value} 剧情 {item5.Value} 未能读取。{ex.Message}");
						}
					}
				}
				foreach (var item6 in invitationTable2.References(xElement4))
				{
					XElement item2 = item6.Item;
					string target = item6.Target;
					string text3 = ((string?)item2.Attribute("Pid"))?.Trim();
					if (string.IsNullOrEmpty(text3) || !(text3 != project.Id))
					{
						string text4 = item2.Value.Trim();
						if (InvitationTable.ValidId(text4) && !Ids(data[target]).Contains(text4))
						{
							string value2 = target switch
							{
								"EquipPage_Enemy" => "敌方核心书页", 
								"EquipPage_Librarian" => "司书核心书页", 
								"CardInfo" => "战斗书页", 
								_ => InvitationTable.Tables.Single((InvitationTable t) => t.Key == target).Label, 
							};
							Warn(file, item2, $"{invitationTable2.Label} {value} 引用了未定义的{value2} {text4}。如果来自其他 Mod，请核对 Pid。");
						}
					}
				}
			}
		}

		private void CheckBooks(string file, HashSet<string>? books, HashSet<string> passives)
		{
			foreach (var (text, xElement) in Records(file, "BookXmlRoot", "Book"))
			{
				Ids(file).Add(text);
				string text2 = xElement.Element("TextId")?.Value.Trim();
				CheckName(books, file, xElement, string.IsNullOrEmpty(text2) ? text : text2);
				string text3 = "核心书页 " + text;
				Number(file, xElement.Element("SpeedDiceNum"), text3 + " 速度骰数", 1);
				XElement xElement2 = xElement.Element("EquipEffect");
				if (xElement2 == null)
				{
					continue;
				}
				Number(file, xElement2.Element("HP"), text3 + " HP", 1);
				Number(file, xElement2.Element("Break"), text3 + " 混乱抗性", 1);
				int? num = Number(file, xElement2.Element("SpeedMin"), text3 + " 最小速度", 1);
				int? num2 = Number(file, xElement2.Element("Speed"), text3 + " 最大速度", 1);
				if (num > num2)
				{
					Error(file, xElement2.Element("SpeedMin"), $"{text3} 速度最小值大于最大值：{num} > {num2}");
				}
				int? num3 = Number(file, xElement2.Element("StartPlayPoint"), text3 + " 初始光芒", 0);
				int? num4 = Number(file, xElement2.Element("MaxPlayPoint"), text3 + " 最大光芒", 0);
				if (num3 > num4)
				{
					Warn(file, xElement2.Element("StartPlayPoint"), $"数值超出编辑器常规范围：{text3} 初始光芒大于最大光芒：{num3} > {num4}");
				}
				foreach (XElement item in xElement2.Elements("Passive"))
				{
					string text4 = ((string?)item.Attribute("Pid"))?.Trim();
					if (string.IsNullOrEmpty(text4) || !(text4 != project.Id))
					{
						string text5 = item.Value.Trim();
						if (text5.Length > 0 && !passives.Contains(text5))
						{
							Warn(file, item, text3 + " 引用了未定义被动：" + text5);
						}
					}
				}
			}
		}

		private void CheckCards(string file, HashSet<string>? names)
		{
			foreach (var (text, xElement) in Records(file, "DiceCardXmlRoot", "Card"))
			{
				Ids(file).Add(text);
				CheckName(names, file, xElement, text);
				Number(file, xElement.Element("Spec")?.Attribute("Cost"), "书页 " + text + " 消耗", 0);
				foreach (XElement item in xElement.Elements("BehaviourList").Elements("Behaviour"))
				{
					if (item.Attribute("Min") == null || item.Attribute("Dice") == null)
					{
						Error(file, item, "书页 " + text + " 骰子缺少 Min 或 Dice。");
						continue;
					}
					int? num = Number(file, item.Attribute("Min"), "书页 " + text + " 骰子 Min");
					int? num2 = Number(file, item.Attribute("Dice"), "书页 " + text + " 骰子 Dice");
					if (num > num2)
					{
						Error(file, item, $"书页 {text} 骰子最小值大于最大值：{num} > {num2}");
					}
				}
				XElement xElement3 = xElement.Element("Artwork");
				if (xElement3 == null || string.IsNullOrWhiteSpace(xElement3.Value))
				{
					continue;
				}
				string text2 = xElement3.Value.Trim();
				string text3 = ResolvePath(file, xElement3, text2, "书页 " + text + " Artwork ");
				if (text3 == null || File.Exists(text3))
				{
					continue;
				}
				if (text2.IndexOfAny(new char[2] { '/', '\\' }) < 0)
				{
					string text4 = ResolvePath(file, xElement3, "Resource/CombatPageArtwork/" + text2, "书页 " + text + " Artwork ");
					if (text4 == null || File.Exists(text4))
					{
						continue;
					}
					if (!Path.HasExtension(text2))
					{
						string text5 = ResolvePath(file, xElement3, "Resource/CombatPageArtwork/" + text2 + ".png", "书页 " + text + " Artwork ");
						if (text5 == null || File.Exists(text5))
						{
							continue;
						}
					}
				}
				Warn(file, xElement3, "书页 " + text + " Artwork 文件不存在：" + text2);
			}
		}
	}

	private const string ArchiveManifest = "StageModInfo.xml";

	private static readonly HashSet<string> ArchiveMetadata = new HashSet<string>(StringComparer.OrdinalIgnoreCase) { "__MACOSX", ".DS_Store", "Thumbs.db", "desktop.ini" };

	private static readonly HashSet<string> ArchiveExcludedDirectories = new HashSet<string>(StringComparer.OrdinalIgnoreCase) { ".git", ".vs", ".idea", "obj", "bin" };

	private static readonly HashSet<string> ArchiveExcludedExtensions = new HashSet<string>(StringComparer.OrdinalIgnoreCase) { ".bak", ".tmp", ".user", ".suo" };

	private static readonly HashSet<string> DevelopmentExtensions = new HashSet<string>(StringComparer.OrdinalIgnoreCase) { ".pdb", ".csproj", ".sln", ".slnx" };

	private static readonly uint[] ArchiveCrcTable = BuildArchiveCrcTable();

	private const string AuthoringFolder = ".rms-artwork-v1";

	private const string AutoHeader = "RuinaModStudio/AutoHistory/v1/";

	private long autoHistoryBytes;

	private string? historyWarning;

	private static readonly string[] SheetHeader = new string[7] { "表", "ID", "新名称", "稀有度", "数值公式", "新ID", "引用改为" };

	private static readonly string[] SheetTables = new string[4] { "CardInfo", "EquipPage_Enemy", "EquipPage_Librarian", "Passive" };

	private static readonly XNamespace Xsd = "http://www.w3.org/2001/XMLSchema";

	private static readonly XNamespace Xsi = "http://www.w3.org/2001/XMLSchema-instance";

	private static readonly (string File, string Root, string[] Children)[] DataSchemas = new (string, string, string[])[11]
	{
		("BookStory.xml", "BookDescRoot", new string[1] { "bookDescList" }),
		("CardDropTable.xml", "CardDropTableXmlRoot", new string[1] { "Version" }),
		("CardInfo.xml", "DiceCardXmlRoot", new string[1] { "Version" }),
		("Combat_Dialog.xml", "BattleDialogRoot", new string[1] { "Version" }),
		("Deck_Enemy.xml", "DeckXmlRoot", new string[1] { "Version" }),
		("Dropbook.xml", "BookUseXmlRoot", new string[1] { "Version" }),
		("EnemyUnitInfo.xml", "EnemyUnitClassRoot", new string[1] { "Version" }),
		("EquipPage_Enemy.xml", "BookXmlRoot", new string[1] { "Version" }),
		("EquipPage_Librarian.xml", "BookXmlRoot", new string[1] { "Version" }),
		("PassiveList.xml", "PassiveXmlRoot", Array.Empty<string>()),
		("StageInfo.xml", "StageXmlRoot", new string[1] { "Version" })
	};

	private static readonly HashSet<string> MediaExtensions = new HashSet<string>(StringComparer.OrdinalIgnoreCase)
	{
		".png", ".jpg", ".jpeg", ".bmp", ".webp", ".gif", ".tga", ".wav", ".ogg", ".mp3",
		".flac", ".m4a", ".aac", ".mp4", ".webm"
	};

	private static readonly object DeploymentLock = new object();

	public const int HistoryStepLimit = 40;

	public const long HistoryByteLimit = 33554432L;

	private static readonly object EditLock = new object();

	private static readonly StringComparer EditPathComparer = (OperatingSystem.IsWindows() ? StringComparer.OrdinalIgnoreCase : StringComparer.Ordinal);

	private EditSession? history;

	private static readonly Regex DeviceName = new Regex("^(CON|PRN|AUX|NUL|CONIN\\$|CONOUT\\$|COM[0-9¹²³]|LPT[0-9¹²³]) *(?:\\.|$)", RegexOptions.IgnoreCase | RegexOptions.CultureInvariant);

	private static readonly InvitationTable[] RecordTypes;

	private static readonly TranslationType[] TranslationTypes;

	private static readonly string[] TranslationHeader;

	private const int TranslationLimit = 33554432;

	private static ModProject AssetStore => new ModProject
	{
		RootPath = ProjectPath(new ModProject
		{
			RootPath = UserDataFile.StudioDirectory
		}, "Data", "Media")
	};

	internal long AutoHistoryBytes
	{
		get
		{
			return autoHistoryBytes;
		}
		set
		{
			lock (EditLock)
			{
				if (value != autoHistoryBytes)
				{
					autoHistoryBytes = Math.Max(0L, value);
					historyWarning = null;
					if (autoHistoryBytes > 0)
					{
						TryRecordAutomatic(null);
					}
				}
			}
		}
	}

	public bool CreateBackups { get; set; } = true;

	internal bool PortableBackups { get; init; }

	public bool HistoryEnabled
	{
		get
		{
			lock (EditLock)
			{
				return (object)history != null;
			}
		}
		set
		{
			lock (EditLock)
			{
				if (value)
				{
					if ((object)history == null)
					{
						history = new EditSession(new List<RecordedEdit>());
					}
				}
				else
				{
					history = null;
				}
			}
		}
	}
}
