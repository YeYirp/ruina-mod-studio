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
	private void ReviewResourceLinks(ModProject mod, List<ValidationFinding> findings)
	{
		ILookup<string, string> lookup = TransferMedia(mod).Where((string p) =>
		{
			switch (Path.GetExtension(p).ToLowerInvariant())
			{
			case ".wav":
			case ".ogg":
			case ".mp3":
				return true;
			default:
				return false;
			}
		}).SelectMany((string p) => from key in AssetKeys(p.Replace('\\', '/')).Distinct(StringComparer.OrdinalIgnoreCase)
			select (key: key, p: p)).ToLookup(((string key, string p) e) => e.key, ((string key, string p) e) => e.p, StringComparer.OrdinalIgnoreCase);
		string[] array = new string[2] { "EquipPage_Enemy.xml", "EquipPage_Librarian.xml" };
		foreach (string file in array)
		{
			string text = DataPath(mod, file);
			if (!File.Exists(text))
			{
				continue;
			}
			string relative = Path.GetRelativePath(mod.RootPath, text).Replace('\\', '/');
			foreach (XElement item4 in XElement.Load(text, LoadOptions.SetLineInfo).Elements("Book"))
			{
				string text2 = "核心书页 " + item4.Attribute("ID")?.Value;
				if (item4.Element("CharacterSkinType")?.Value.Trim() == "Custom")
				{
					foreach (XElement item5 in item4.Elements("CharacterSkin"))
					{
						string text3 = item5.Value.Trim();
						if (text3 == "" || text3 != Path.GetFileName(text3) || InvalidArchiveSegment(text3) || !File.Exists(ProjectPath(mod, "Resource", "CharacterSkin", text3, "ModInfo.xml")))
						{
							Warn(item5, text2 + " 的自定义外观 " + text3 + " 缺少本地 ModInfo.xml，请核对外观或外部来源。");
						}
					}
				}
				foreach (XElement item6 in item4.Elements("SoundInfo"))
				{
					string[] array2 = new string[2] { "Win", "Lose" };
					foreach (string text4 in array2)
					{
						if (bool.TryParse((item6.Attribute(text4 + "External") ?? item6.Attribute(text4 + "Eternal"))?.Value, out var result) && result)
						{
							XAttribute xAttribute = item6.Attribute(text4);
							string text5 = xAttribute?.Value.Trim().Replace('\\', '/') ?? "";
							int num3 = lookup[text5].Count();
							if (num3 != 1)
							{
								Warn((XObject)(((object)xAttribute) ?? ((object)item6)), $"{text2} 的 {text4} 外部音效 {text5} " + ((num3 > 1) ? "有多个同名文件，请核对相对路径。" : "未在工程资源中找到。"));
							}
						}
					}
				}
			}
			void Warn(XObject node, string message)
			{
				findings.Add(new ValidationFinding("warning", message, relative, (node != null && ((IXmlLineInfo)node).HasLineInfo()) ? new int?(((IXmlLineInfo)node).LineNumber) : ((int?)null)));
			}
		}
		if (!File.Exists(RuleFile(mod)))
		{
			return;
		}
		(string, string, string)[] array3 = ReadRules(mod, out string _).SelectMany((VisualRule rule) => FlowNode.Flatten(rule.Nodes()).Where((FlowNode n) =>
		{
			int op = n.Op;
			return ((uint)(op - 28) <= 1u || op == 35) ? true : false;
		}).SelectMany((FlowNode n) => from id in n.Arg.Split(',')
			select (Script: rule.Script, Table: (n.Op == 28) ? "EnemyUnit" : "CardInfo", Id: id.Trim()))).Distinct().ToArray();
		if (array3.Length == 0)
		{
			return;
		}
		RecordGraph recordGraph = ReadGraph(mod);
		(string, string, string)[] array4 = array3;
		for (int num = 0; num < array4.Length; num++)
		{
			(string, string, string) tuple = array4[num];
			string item = tuple.Item1;
			string item2 = tuple.Item2;
			string item3 = tuple.Item3;
			int num4 = item3.LastIndexOf(':');
			if (num4 >= 0 && !(item3.Substring(0, num4) != mod.Id))
			{
				RecordKey recordKey = new RecordKey(item2, item3.Substring(num4 + 1));
				if (!recordGraph.Rows.ContainsKey(recordKey))
				{
					findings.Add(new ValidationFinding("warning", $"规则 {item} 引用了本工程未找到的 {recordKey}，请核对改号或跨工程复制。", "Code/VisualRules.json"));
				}
			}
		}
	}

	private static void VerifySelection(string root, DeliveryKind kind, SortedDictionary<string, string> selection)
	{
		CheckArchiveDirectories(root);
		HashSet<string> seen = new HashSet<string>(StringComparer.OrdinalIgnoreCase);
		WalkArchive(root, kind == DeliveryKind.Source, new ArchiveIndex(), (string key, FileInfo? file) =>
		{
			if (kind != DeliveryKind.Media || (file != null && MediaExtensions.Contains(file.Extension)))
			{
				if (file == null)
				{
					key += "/";
				}
				if (!selection.TryGetValue(key, out string value) || (file != null && Digest(file.OpenRead()) != value))
				{
					throw new IOException("工程在预览后发生变化，请重新预览。" + key);
				}
				seen.Add(key);
			}
		});
		if (seen.Count != selection.Count)
		{
			throw new IOException("工程在预览后移除了文件或目录，请重新预览。");
		}
	}

	internal DeliverySet PreviewSet(ModProject project, DeliveryKind kind, string? baseline = null, string? storage = null)
	{
		string root = Path.TrimEndingDirectorySeparator(Path.GetFullPath(project.RootPath));
		bool source = kind == DeliveryKind.Source;
		DeliveryKind deliveryKind = kind;
		bool flag = ((deliveryKind == DeliveryKind.Runtime || deliveryKind == DeliveryKind.Workshop) ? true : false);
		bool folder = flag;
		CheckArchiveDirectories(root);
		ModProject disk = CheckArchiveProject(root);
		if (project.Id != disk.Id)
		{
			throw new InvalidDataException("项目 ID 已变化，请重新打开工程。");
		}
		if (!source && kind != DeliveryKind.Media && Inspect(project).Any((ValidationFinding f) => f.IsBlocking))
		{
			throw new InvalidDataException("请先处理项目检查中的错误。");
		}
		List<string> skipped = new List<string>();
		ArchiveIndex index = new ArchiveIndex();
		SortedDictionary<string, string> after = new SortedDictionary<string, string>(StringComparer.OrdinalIgnoreCase);
		WalkArchive(root, source, index, (string text2, FileInfo? file) =>
		{
			if (file == null)
			{
				after.Add(text2 + "/", "");
			}
			else if (kind != DeliveryKind.Media || MediaExtensions.Contains(file.Extension))
			{
				after.Add(text2, Digest(file.OpenRead()));
			}
			else
			{
				skipped.Add(text2);
			}
		}, skipped.Add);
		if (kind != DeliveryKind.Media)
		{
			CheckArchiveReferences(project, index, source);
		}
		if (kind == DeliveryKind.Media)
		{
			string[] array = after.Keys.Where((string text2) => text2.EndsWith('/')).ToArray();
			foreach (string key in array)
			{
				after.Remove(key);
			}
			if (after.Count == 0)
			{
				throw new InvalidDataException("没有符合条件的已保存媒体文件。");
			}
		}
		SortedDictionary<string, string> before = new SortedDictionary<string, string>(StringComparer.OrdinalIgnoreCase);
		string baseHash = "";
		if (kind == DeliveryKind.Delta)
		{
			if (baseline == null)
			{
				throw new IOException("请先选择上一次发布的完整 ZIP。");
			}
			CheckArchiveDirectories(baseline);
			string text = Path.Combine(storage ?? UserDataFile.StudioDirectory, "Temp", "Base-" + Guid.NewGuid().ToString("N"));
			RequireWritableDestination(text);
			if (text.StartsWith(root + Path.DirectorySeparatorChar, StringComparison.OrdinalIgnoreCase))
			{
				throw new IOException("增量临时目录不能位于项目内。");
			}
			try
			{
				Directory.CreateDirectory(text);
				using FileStream fileStream = File.OpenRead(baseline);
				baseHash = Convert.ToHexString(SHA256.HashData(fileStream));
				fileStream.Position = 0L;
				using (ZipArchive archive = new ZipArchive(fileStream, ZipArchiveMode.Read))
				{
					ExtractMod(archive, text);
				}
				if (CheckArchiveProject(text).Id != disk.Id || Directory.Exists(Path.Combine(text, "Code")) || Directory.Exists(Path.Combine(text, ".rms-artwork-v1")))
				{
					throw new InvalidDataException("请使用同一项目的发布 ZIP，不能用源码工程包。");
				}
				before = FolderMap(text);
			}
			finally
			{
				if (Directory.Exists(text))
				{
					Directory.Delete(text, recursive: true);
				}
			}
		}
		string[] removed = (from k in before.Keys.Except(after.Keys, StringComparer.OrdinalIgnoreCase)
			orderby k.Length descending
			select k).ToArray();
		string[] changed = after.Keys.Where((string k) => after[k] != before.GetValueOrDefault(k)).ToArray();
		return new DeliverySet(changed.Select((string k) => (before.ContainsKey(k) ? "修改    " : "包含    ") + k).Concat(removed.Select((string k) => "移除    " + k)).Concat(from k in after.Keys.Except(changed)
			select "未变    " + k)
			.Concat(from k in skipped.Order()
				select "排除    " + k)
			.ToArray(), removed.Length + changed.Length, (string destination) =>
		{
			string fullPath = Path.GetFullPath(destination);
			RequireWritableDestination(fullPath);
			if (fullPath.StartsWith(root + Path.DirectorySeparatorChar, StringComparison.OrdinalIgnoreCase) || fullPath.Equals(root, StringComparison.OrdinalIgnoreCase) || Directory.Exists(fullPath) || File.Exists(fullPath))
			{
				throw new IOException("请选择工程外的新位置，已有目标受到保护。");
			}
			if (!folder && !fullPath.EndsWith(".zip", StringComparison.OrdinalIgnoreCase))
			{
				throw new IOException("请使用 .zip 扩展名。");
			}
			VerifySelection(root, kind, after);
			string fullName = Directory.CreateDirectory(Path.GetDirectoryName(fullPath)).FullName;
			string text2 = Path.Combine(fullName, ".export-" + Guid.NewGuid().ToString("N") + ".zip");
			string text3 = Path.Combine(fullName, ".check-" + Guid.NewGuid().ToString("N"));
			try
			{
				using (ZipArchive zipArchive = ZipFile.Open(text2, ZipArchiveMode.Create))
				{
					string text4 = "";
					if (kind == DeliveryKind.Delta)
					{
						text4 = "files/";
						using (Stream utf8Json = zipArchive.CreateEntry("delta.json").Open())
						{
							JsonSerializer.Serialize(utf8Json, new DeliveryManifest(1, disk.Id, baseHash, new Dictionary<string, string>(before), new Dictionary<string, string>(after), removed), new JsonSerializerOptions
							{
								WriteIndented = true
							});
						}
						using StreamWriter streamWriter = new StreamWriter(zipArchive.CreateEntry("使用说明.txt").Open());
						streamWriter.WriteLine("仅在旧版发布包的独立副本上合并。先比对原 ZIP 的 SHA-256，删除 delta.json 的 Remove 清单项（目录仅清空后移除），再将 files 内容覆盖到副本，最后按 Result 逐项校验。请勿覆盖原件。");
						streamWriter.WriteLine("原 ZIP 的 SHA-256    " + baseHash);
					}
					string[] array2 = changed;
					foreach (string text5 in array2)
					{
						if (text5.EndsWith('/'))
						{
							zipArchive.CreateEntry(text4 + text5);
						}
						else
						{
							using FileStream fileStream2 = File.OpenRead((source && IsAuthoring(text5)) ? ParseAuthoringEntry(text5, project).Resolve(project) : ProjectPath(project, text5));
							if (Convert.ToHexString(SHA256.HashData(fileStream2)) != after[text5])
							{
								throw new IOException("文件在预览后被修改，请重新预览。" + text5);
							}
							fileStream2.Position = 0L;
							using Stream destination2 = zipArchive.CreateEntry(text4 + text5, CompressionLevel.Optimal).Open();
							fileStream2.CopyTo(destination2);
						}
					}
				}
				if (source)
				{
					VerifySelection(root, kind, after);
				}
				DeliveryKind deliveryKind2 = kind;
				if ((uint)(deliveryKind2 - 4) > 1u)
				{
					index.Verify(text2);
				}
				if (folder)
				{
					Directory.CreateDirectory(text3);
					using (ZipArchive archive2 = ZipFile.OpenRead(text2))
					{
						ExtractMod(archive2, text3);
					}
					if (CheckArchiveProject(text3).Id != disk.Id || !FolderMap(text3).SequenceEqual(after))
					{
						throw new IOException("导出目录与预览不符，请重新检查。");
					}
					Directory.Move(text3, fullPath);
				}
				else
				{
					File.Move(text2, fullPath);
				}
			}
			finally
			{
				if (File.Exists(text2))
				{
					File.Delete(text2);
				}
				if (Directory.Exists(text3))
				{
					Directory.Delete(text3, recursive: true);
				}
			}
		});
	}
}
