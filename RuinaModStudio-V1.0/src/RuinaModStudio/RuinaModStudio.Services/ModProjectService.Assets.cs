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
	private static void InspectArtwork(ModProject project, List<StudioAsset> files, List<string> issues, EditBatch? batch, Dictionary<string, string>? mapping, List<string>? preview, bool rename)
	{
		Dictionary<string, StudioAsset> pictures = files.Where((StudioAsset f) => !f.Shared && ArtStore.Picture(f.Relative)).ToDictionary((StudioAsset f) => f.Relative, StringComparer.OrdinalIgnoreCase);
		if (mapping != null && !mapping.Keys.Any(pictures.ContainsKey))
		{
			return;
		}
		foreach (ArtworkKey item in pictures.Keys.Select((string p) => new ArtworkKey("Recipes", p)).Concat(from f in EnumerateProjectFiles(project.RootPath)
			where Path.GetFileName(f).Equals("ModInfo.xml", StringComparison.OrdinalIgnoreCase)
			select new ArtworkKey("Motion", Path.GetRelativePath(project.RootPath, f).Replace('\\', '/'))))
		{
			string path = item.Resolve(project);
			bool flag = item.Section == "Recipes";
			string value = null;
			if ((flag & rename) && mapping.TryGetValue(item.Owner, out value) && File.Exists(new ArtworkKey("Recipes", value).Resolve(project)))
			{
				throw new IOException("新文件名已有图片方案，请选择其他名称。");
			}
			if (!File.Exists(path))
			{
				batch?.TrackArtwork(item, null, null);
				if (value != null)
				{
					batch?.TrackArtwork(new ArtworkKey("Recipes", value), null, null);
				}
				continue;
			}
			string label = (flag ? "图片方案  " : "动作序列  ") + item.Owner;
			try
			{
				using FileStream fileStream = File.OpenRead(path);
				if (fileStream.Length > 4194304)
				{
					throw new InvalidDataException("超过 4 MiB。");
				}
				byte[] array = new byte[(int)fileStream.Length];
				fileStream.ReadExactly(array);
				JsonNode jsonNode = JsonNode.Parse(array) ?? throw new InvalidDataException("空文件。");
				bool changed = false;
				if (flag)
				{
					foreach (var (location, jsonNode3) in jsonNode.AsObject())
					{
						JsonObject part = jsonNode3?.AsObject() ?? throw new InvalidDataException("用途为空。");
						Link(part, "Overlay", location);
						Link(part, "Mask", location);
					}
				}
				else
				{
					int num = 0;
					foreach (JsonNode item2 in jsonNode.AsArray())
					{
						num++;
						foreach (JsonNode item3 in item2?["Parts"]?.AsArray() ?? throw new InvalidDataException("动作缺少部件。"))
						{
							Link(item3?.AsObject() ?? throw new InvalidDataException("部件为空。"), "File", $"第 {num} 帧");
						}
					}
				}
				if (batch != null)
				{
					byte[] array2 = (changed ? JsonSerializer.SerializeToUtf8Bytes(jsonNode) : array);
					if (array2.Length > 4194304)
					{
						throw new InvalidDataException("改名后制作参数超过 4 MiB。");
					}
					if (value != null)
					{
						batch.TrackArtwork(new ArtworkKey("Recipes", value), null, array2);
						batch.TrackArtwork(item, array, null);
						preview.Add(label + "  →  " + value);
					}
					else
					{
						batch.TrackArtwork(item, array, array2);
					}
				}
				void Link(JsonObject jsonObject, string field, string text5)
				{
					string text3 = jsonObject[field]?.GetValue<string>()?.Replace('\\', '/');
					if (!string.IsNullOrEmpty(text3))
					{
						string text4 = label + "  " + text5 + "  " + field;
						if (!pictures.TryGetValue(text3, out var value2))
						{
							issues.Add("制作参数引用缺失  " + text4 + "  " + text3);
						}
						else
						{
							value2.Uses.Add(text4);
							if (mapping != null && mapping.TryGetValue(text3, out string value3))
							{
								jsonObject[field] = value3.Replace('/', Path.DirectorySeparatorChar);
								changed = true;
								preview.Add(text4 + "  →  " + value3);
							}
						}
					}
				}
			}
			catch (Exception ex) when ((ex is JsonException || ex is InvalidOperationException || ex is InvalidDataException || ex is ArgumentException) ? true : false)
			{
				string text2 = label + " 无法核对，" + ex.Message;
				if (batch != null)
				{
					throw new InvalidDataException(text2, ex);
				}
				issues.Add(text2);
			}
		}
	}

	private static string AssetDigest(string path)
	{
		using FileStream source = File.OpenRead(path);
		return Convert.ToHexString(SHA256.HashData(source));
	}

	private static string TagFile(StudioAsset file)
	{
		return ProjectPath(AssetStore, "Tags", file.Hash + ".json");
	}

	internal static string MediaPath(ModProject project, StudioAsset file)
	{
		bool flag = !file.Relative.StartsWith("Resource/", StringComparison.OrdinalIgnoreCase);
		string text;
		if (!flag)
		{
			text = Path.GetExtension(file.Relative).ToLowerInvariant();
			if (text != null)
			{
				int length = text.Length;
				if (length != 4)
				{
					if (length == 5)
					{
						char c = text[1];
						if (c != 'j')
						{
							if (c == 'w' && text == ".webp")
							{
								goto IL_0113;
							}
						}
						else if (text == ".jpeg")
						{
							goto IL_0113;
						}
					}
				}
				else
				{
					switch (text[1])
					{
					case 'p':
						break;
					case 'j':
						goto IL_00ac;
					case 'b':
						goto IL_00bb;
					case 'w':
						goto IL_00ca;
					case 'm':
						goto IL_00d9;
					case 'o':
						goto IL_00e8;
					default:
						goto IL_0117;
					}
					if (text == ".png")
					{
						goto IL_0113;
					}
				}
			}
			goto IL_0117;
		}
		goto IL_011e;
		IL_0117:
		bool flag2 = false;
		goto IL_0119;
		IL_0119:
		flag = !flag2;
		goto IL_011e;
		IL_0113:
		flag2 = true;
		goto IL_0119;
		IL_00bb:
		if (text == ".bmp")
		{
			goto IL_0113;
		}
		goto IL_0117;
		IL_00ac:
		if (text == ".jpg")
		{
			goto IL_0113;
		}
		goto IL_0117;
		IL_00d9:
		if (text == ".mp3")
		{
			goto IL_0113;
		}
		goto IL_0117;
		IL_00e8:
		if (text == ".ogg")
		{
			goto IL_0113;
		}
		goto IL_0117;
		IL_011e:
		if (flag)
		{
			throw new InvalidDataException("请选择 Resource 下的图像或音频。");
		}
		return ProjectPath(file.Shared ? AssetStore : project, file.Relative);
		IL_00ca:
		if (text == ".wav")
		{
			goto IL_0113;
		}
		goto IL_0117;
	}

	internal static void TagAsset(StudioAsset file, AssetTag tag)
	{
		string path = TagFile(file);
		RequireWritableDestination(path);
		UserDataFile.Write(path, (Stream s) =>
		{
			JsonSerializer.Serialize(s, tag);
		});
		file.Tag = tag;
	}

	internal static void ShareAsset(ModProject project, StudioAsset file)
	{
		if (file.Shared)
		{
			throw new InvalidOperationException("请选择工程素材。");
		}
		string path = MediaPath(project, file);
		string path2 = MediaPath(project, file with
		{
			Shared = true
		});
		RequireWritableDestination(path2);
		FileStream stream = File.OpenRead(path);
		try
		{
			if (Convert.ToHexString(SHA256.HashData(stream)) != file.Hash)
			{
				throw new IOException("素材已变化，请重新扫描。");
			}
			stream.Position = 0L;
			if (!File.Exists(path2) || !(AssetDigest(path2) == file.Hash))
			{
				UserDataFile.Write(path2, (Stream s) =>
				{
					stream.CopyTo(s);
				}, overwrite: false);
			}
		}
		finally
		{
			if (stream != null)
			{
				((IDisposable)stream).Dispose();
			}
		}
	}

	internal void TakeAssets(ModProject project, StudioAsset[] files)
	{
		if (!HistoryEnabled || files.Length == 0 || files.Any((StudioAsset x) => !x.Shared) || files.DistinctBy((StudioAsset x) => x.Relative, StringComparer.OrdinalIgnoreCase).Count() != files.Length)
		{
			throw new InvalidOperationException("请选择共享库中的不同文件，并开启工程撤销。");
		}
		if (files.Sum((StudioAsset f) => f.Size) > 33554432)
		{
			throw new IOException("所选文件超过 32 MiB，请分批复制。");
		}
		EditBatch editBatch = new EditBatch(this, project, "从共享库导入")
		{
			RequireUndo = true
		};
		foreach (StudioAsset studioAsset in files)
		{
			editBatch.Restore(MediaPath(project, studioAsset with
			{
				Shared = false
			}), null, MediaPath(project, studioAsset), studioAsset.Hash);
		}
		editBatch.Commit();
	}

	private static IEnumerable<AssetField> AssetFields(XElement root)
	{
		if (root.Name == "DiceCardXmlRoot")
		{
			foreach (XElement item in root.Elements("Card"))
			{
				foreach (AssetField item2 in Leaf(item, "Artwork", audio2: false))
				{
					yield return item2;
				}
			}
		}
		if (root.Name == "ScenarioRoot")
		{
			foreach (XElement item3 in root.Elements("Group").Elements("Episode").Elements("Place")
				.Elements("Dialog"))
			{
				foreach (AssetField item4 in Leaf(item3, "VoiceFile", audio2: true))
				{
					yield return item4;
				}
			}
		}
		if (root.Name == "SceneEffect")
		{
			foreach (XElement fx in root.Elements("Dialogue"))
			{
				foreach (AssetField item5 in Leaf(fx, "EffectSound", audio2: true))
				{
					yield return item5;
				}
				string[] array = new string[4] { "Bg", "Bgm", "Filter", "EffectSound" };
				foreach (string text in array)
				{
					XAttribute a = fx.Element(text)?.Attribute("Src");
					if (a != null)
					{
						string value = a.Value;
						string label = text + " #" + fx.Attribute("ID")?.Value;
						bool audio = ((text == "Bgm" || text == "EffectSound") ? true : false);
						yield return new AssetField(value, label, audio, (string v) =>
						{
							a.Value = v;
						});
					}
				}
			}
			XAttribute cg = root.Element("CG")?.Attribute("Src");
			if (cg != null)
			{
				yield return new AssetField(cg.Value, "CG", Audio: false, (string v) =>
				{
					cg.Value = v;
				});
			}
		}
		if (!(root.Name == "BookXmlRoot"))
		{
			yield break;
		}
		bool result = default;
		foreach (XElement fx in root.Elements("Book"))
		{
			foreach (XElement info in fx.Elements("SoundInfo"))
			{
				string[] array = new string[2] { "Win", "Lose" };
				foreach (string text2 in array)
				{
					XAttribute sound = info.Attribute(text2);
					if ((sound != null && bool.TryParse((string?)(info.Attribute(text2 + "External") ?? info.Attribute(text2 + "Eternal")), out result)) & result)
					{
						yield return new AssetField(sound.Value, text2 + " #" + fx.Attribute("ID")?.Value, Audio: true, (string v) =>
						{
							sound.Value = v;
						});
					}
				}
			}
		}
		static IEnumerable<AssetField> Leaf(XElement node, string tag, bool audio2)
		{
			XElement xElement = node.Element(tag);
			if (xElement != null)
			{
				XNode firstNode = xElement.FirstNode;
				XText t = firstNode as XText;
				if (t != null && t.NextNode == null)
				{
					yield return new AssetField(t.Value, tag + " #" + node.Attribute("ID")?.Value, audio2, (string v) =>
					{
						t.Value = v;
					});
				}
			}
		}
	}

	private static IEnumerable<string> AssetKeys(string relative)
	{
		yield return relative;
		yield return relative.Substring(9);
		yield return Path.GetFileName(relative);
		yield return Path.GetFileNameWithoutExtension(relative);
		string text = relative;
		int length = Path.GetExtension(relative).Length;
		yield return text.Substring(0, text.Length - length);
		text = relative;
		length = Path.GetExtension(relative).Length;
		yield return text.Substring(9, text.Length - length - 9);
	}

	private static AssetReport InspectAssets(ModProject project, bool shared, EditBatch? batch = null, Dictionary<string, string>? mapping = null, List<string>? preview = null, bool rename = false)
	{
		List<StudioAsset> files = new List<StudioAsset>();
		List<string> issues = new List<string>();
		HashSet<string> hashSet = new HashSet<string>(StringComparer.OrdinalIgnoreCase);
		Load(project, shelf: false);
		if (shared)
		{
			Load(AssetStore, shelf: true);
		}
		foreach (IGrouping<string, StudioAsset> item in from f in files
			group f by f.Hash into g
			where g.Count() > 1
			select g)
		{
			foreach (StudioAsset item2 in item)
			{
				item2.Duplicate = true;
			}
		}
		ILookup<string, StudioAsset> lookup = files.Where((StudioAsset f) => !f.Shared).SelectMany((StudioAsset f) => from key in AssetKeys(f.Relative).Distinct(StringComparer.OrdinalIgnoreCase)
			select (key: key, f: f)).ToLookup(((string key, StudioAsset f) x) => x.key, ((string key, StudioAsset f) x) => x.f, StringComparer.OrdinalIgnoreCase);
		foreach (string item3 in from p in EnumerateProjectFiles(project.RootPath)
			where p.EndsWith(".xml", StringComparison.OrdinalIgnoreCase)
			select p)
		{
			string text = Path.GetRelativePath(project.RootPath, item3).Replace('\\', '/');
			if (!text.StartsWith("Data/", StringComparison.OrdinalIgnoreCase) && !text.StartsWith("Localize/", StringComparison.OrdinalIgnoreCase) && !text.StartsWith("LocalizeManager/", StringComparison.OrdinalIgnoreCase) && !text.StartsWith("Story/", StringComparison.OrdinalIgnoreCase))
			{
				continue;
			}
			XElement xElement;
			try
			{
				xElement = XElement.Load(item3, LoadOptions.PreserveWhitespace);
			}
			catch (XmlException)
			{
				issues.Add("XML 无法解析  " + text);
				if (batch != null)
				{
					throw;
				}
				continue;
			}
			if (xElement.Name != "DiceCardXmlRoot" && xElement.Name != "ScenarioRoot" && xElement.Name != "SceneEffect" && xElement.Name != "BookXmlRoot")
			{
				continue;
			}
			if (batch != null)
			{
				xElement = batch.Xml(item3);
			}
			foreach (AssetField field in AssetFields(xElement))
			{
				string raw = field.Raw.Trim().Replace('\\', '/');
				string text2 = raw;
				if (((text2 != null && text2.Length == 0) || text2 == "None" || text2 == "Continue") ? true : false)
				{
					continue;
				}
				StudioAsset[] array = lookup[raw].Where((StudioAsset x) => x.Audio == field.Audio).ToArray();
				string text3 = text + "   " + field.Label + "   " + raw;
				if (array.Length != 1)
				{
					if (array.Length == 0 && raw == Path.GetFileName(raw) && SafeName(raw) == raw)
					{
						hashSet.Add((field.Audio ? "音频  " : "图像  ") + raw);
					}
					issues.Add(((array.Length == 0) ? "工程未找到，可能为内置资源  " : "同名歧义  ") + text3);
					if (mapping != null && array.Any((StudioAsset x) => mapping.ContainsKey(x.Relative)))
					{
						throw new InvalidDataException("引用不唯一，请先核对 " + text3);
					}
					continue;
				}
				StudioAsset asset = array[0];
				asset.Uses.Add(text3);
				if (mapping != null && mapping.TryGetValue(asset.Relative, out string dest))
				{
					int index = AssetKeys(asset.Relative).ToList().FindIndex((string x) => x.Equals(raw, StringComparison.OrdinalIgnoreCase));
					string result = AssetKeys(dest).ElementAt(index);
					if (files.Any((StudioAsset x) => !x.Shared && x.Audio == asset.Audio && x.Relative != dest && x.Relative != asset.Relative && AssetKeys(x.Relative).Contains(result, StringComparer.OrdinalIgnoreCase)))
					{
						throw new IOException("改名后引用不唯一  " + result);
					}
					if (field.Raw.Contains('\\'))
					{
						result = result.Replace('/', '\\');
					}
					field.Set(result);
					preview.Add(text3 + "  →  " + result);
				}
			}
		}
		InspectArtwork(project, files, issues, batch, mapping, preview, rename);
		return new AssetReport(files.ToArray(), issues, hashSet.Order().ToArray());
		void Load(ModProject source, bool shelf)
		{
			string[] array2 = TransferMedia(source);
			foreach (string text4 in array2)
			{
				string text5 = ProjectPath(source, text4);
				StudioAsset studioAsset = new StudioAsset(text4.Replace('\\', '/'), AssetDigest(text5), new FileInfo(text5).Length, shelf);
				string path = TagFile(studioAsset);
				if (File.Exists(path))
				{
					try
					{
						studioAsset.Tag = JsonSerializer.Deserialize<AssetTag>(File.ReadAllText(path)) ?? new AssetTag();
					}
					catch (JsonException)
					{
						issues.Add("标签文件损坏  " + text4);
					}
				}
				files.Add(studioAsset);
			}
		}
	}

	internal static AssetReport BrowseAssets(ModProject project, bool shared)
	{
		return InspectAssets(project, shared);
	}

	internal AssetOperation PlanRelocateAsset(ModProject project, StudioAsset selected, string missing)
	{
		if (!HistoryEnabled || !missing.StartsWith(selected.Audio ? "音频  " : "图像  ", StringComparison.Ordinal))
		{
			throw new InvalidDataException("请为缺失的文件选择同类素材。");
		}
		if (!BrowseAssets(project, shared: false).Missing.Contains(missing))
		{
			throw new IOException("待匹配项已变化，请刷新。");
		}
		string text = missing.Substring(4);
		string extension = Path.GetExtension(selected.Relative);
		if (Path.HasExtension(text) && !text.EndsWith(extension, StringComparison.OrdinalIgnoreCase))
		{
			throw new InvalidDataException("请先转换到目标格式，避免仅更换扩展名。");
		}
		if (!Path.HasExtension(text))
		{
			text += extension;
		}
		string text2 = selected.Relative.Substring(0, selected.Relative.LastIndexOf('/') + 1) + text;
		string text3 = MediaPath(project, selected);
		string path = MediaPath(project, selected with
		{
			Shared = false,
			Relative = text2
		});
		if (new FileInfo(text3).Length > 33554432)
		{
			throw new IOException("文件超过 32 MiB 撤销限额。");
		}
		EditBatch editBatch = new EditBatch(this, project, "补入缺失素材副本")
		{
			RequireUndo = true
		};
		editBatch.Restore(path, null, text3, selected.Hash);
		int num = 2;
		List<string> list = new List<string>(num);
		CollectionsMarshal.SetCount(list, num);
		Span<string> span = CollectionsMarshal.AsSpan(list);
		span[0] = $"从{(selected.Shared ? "共享库" : "工程")}复制 {selected.Relative}  →  {text2}";
		span[1] = "保留原素材及所有引用。请确认该目录符合游戏读取规则。";
		return new AssetOperation(list, editBatch.Commit);
	}

	internal AssetOperation PlanAssetChange(ModProject project, StudioAsset[] selected, string name, StudioAsset? replacement = null)
	{
		if (!HistoryEnabled || selected.Length == 0 || selected.Any((StudioAsset x) => x.Shared))
		{
			throw new InvalidDataException("请选择工程中的素材，并开启工程撤销。");
		}
		bool flag = replacement == null;
		EditBatch batch = new EditBatch(this, project, flag ? "素材改名及引用联动" : "批量替换素材引用")
		{
			RequireUndo = true
		};
		List<string> list = new List<string>();
		Dictionary<string, string> map = new Dictionary<string, string>(StringComparer.OrdinalIgnoreCase);
		HashSet<string> hashSet = new HashSet<string>(StringComparer.OrdinalIgnoreCase);
		if (flag && selected.Sum((StudioAsset f) => f.Size) > 16777216)
		{
			throw new IOException("改名前后合计超过 32 MiB，请减少文件。");
		}
		if (replacement != null)
		{
			if (replacement.Shared)
			{
				throw new InvalidDataException("请先将共享文件导入工程。");
			}
			batch.RequireSameAsset(MediaPath(project, replacement), Convert.FromHexString(replacement.Hash));
		}
		StudioAsset[] array = selected;
		foreach (StudioAsset studioAsset in array)
		{
			string text = MediaPath(project, studioAsset);
			string text2 = ((selected.Length == 1) ? name : (name + Path.GetFileNameWithoutExtension(text)));
			string text3 = replacement?.Relative ?? (studioAsset.Relative.Substring(0, studioAsset.Relative.LastIndexOf('/') + 1) + text2 + Path.GetExtension(text));
			if (text3.Equals(studioAsset.Relative, StringComparison.OrdinalIgnoreCase))
			{
				throw new IOException("目标与原素材相同。");
			}
			if (flag)
			{
				if (studioAsset.Relative.Contains("/ClothCustom/", StringComparison.OrdinalIgnoreCase) && File.Exists(Path.Combine(Path.GetDirectoryName(Path.GetDirectoryName(text)), "ModInfo.xml")))
				{
					throw new InvalidDataException("外观动作由固定文件名定位，改名会使动作失效。请从动作合成另存外观。");
				}
				if (text2 == "" || SafeName(text2) != text2 || !hashSet.Add(Path.GetFileNameWithoutExtension(text3)))
				{
					throw new InvalidDataException("新文件名无效或重复。");
				}
				batch.Restore(MediaPath(project, studioAsset with
				{
					Relative = text3
				}), null, text, studioAsset.Hash);
				batch.RemoveAsset(text, studioAsset.Hash);
				list.Add(studioAsset.Relative + "  →  " + text3);
			}
			else
			{
				if (!string.Equals(Path.GetExtension(studioAsset.Relative), Path.GetExtension(text3), StringComparison.OrdinalIgnoreCase) || studioAsset.Audio != replacement.Audio || !string.Equals(Path.GetDirectoryName(text3), Path.GetDirectoryName(studioAsset.Relative), StringComparison.OrdinalIgnoreCase))
				{
					throw new IOException("替换引用仅允许相同目录及扩展名。");
				}
				batch.RequireSameAsset(text, Convert.FromHexString(studioAsset.Hash));
			}
			map.Add(studioAsset.Relative, text3);
		}
		string[] inventory = Inventory();
		AssetReport assetReport = InspectAssets(project, shared: false, batch, map, list, flag);
		if (!flag && list.Count == 0)
		{
			throw new InvalidDataException("没有可替换的已识别引用。");
		}
		if (!assetReport.Files.Where((StudioAsset x) => map.ContainsKey(x.Relative)).All((StudioAsset x) => selected.Any((StudioAsset s) => s.Relative == x.Relative && s.Hash == x.Hash)))
		{
			throw new IOException("素材已变化，请刷新。");
		}
		return new AssetOperation(list, () =>
		{
			if (!inventory.SequenceEqual(Inventory()))
			{
				throw new IOException("资源清单已变化，请重新预览。");
			}
			batch.Commit();
		});
		string[] Inventory()
		{
			return (from p in EnumerateProjectFiles(project.RootPath)
				where p.EndsWith(".xml", StringComparison.OrdinalIgnoreCase)
				select p).Concat(TransferMedia(project)).Order(StringComparer.OrdinalIgnoreCase).ToArray();
		}
	}

	internal void ConvertWaves(ModProject project, string[] selected, string suffix, WaveOptions options, int volume, decimal fadeIn, decimal fadeOut)
	{
		if (!HistoryEnabled)
		{
			throw new InvalidOperationException("批量转换需要工程撤销记录。");
		}
		if (selected.Length == 0 || selected.Length > 100 || string.IsNullOrWhiteSpace(suffix) || SafeName("a" + suffix) != "a" + suffix)
		{
			throw new InvalidDataException("请选择 1～100 个 WAV 文件并填写有效的副本后缀。");
		}
		EditBatch editBatch = new EditBatch(this, project, "批量转换 WAV")
		{
			RequireUndo = true
		};
		long sum = 0L;
		HashSet<string> hashSet = new HashSet<string>(StringComparer.OrdinalIgnoreCase);
		foreach (string text in selected)
		{
			if (!text.Replace('\\', '/').StartsWith("Resource/", StringComparison.OrdinalIgnoreCase) || !text.EndsWith(".wav", StringComparison.OrdinalIgnoreCase))
			{
				throw new InvalidDataException("请选择工程资源目录中的 WAV。");
			}
			string input = ProjectPath(project, text);
			string text2 = Path.Combine(Path.GetDirectoryName(input), Path.GetFileNameWithoutExtension(input) + suffix + ".wav");
			if (!hashSet.Add(text2))
			{
				throw new IOException("副本名称重复。");
			}
			editBatch.RequireSameAsset(input, Convert.FromHexString(AssetDigest(input)));
			editBatch.AddAsset(text2, (Stream stream) =>
			{
				WaveClip waveClip = WaveClip.Open(input);
				WaveClip waveClip2 = options.Convert(waveClip.Edit(0m, waveClip.Duration, volume, fadeIn, fadeOut, 1));
				if ((sum += waveClip2.Samples.LongLength * ((options.Format != WaveFormat.Pcm16) ? 1 : 2) + 60) > 33554432)
				{
					throw new InvalidDataException("本批输出超过 32 MiB 撤销限额，请减少文件或单独另存。");
				}
				waveClip2.WriteAs(stream, options.Format);
			});
		}
		editBatch.Commit();
	}
}
