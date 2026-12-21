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
	internal TransferPlan PrepareTransfer(ModProject source, ModProject destination, RecordGraph graph, IReadOnlyDictionary<RecordKey, string> mapping, IReadOnlyList<string>? media = null, bool related = false)
	{
		if (mapping.Count == 0 || mapping.Count > 500)
		{
			throw new InvalidDataException("每次请选择 1 到 500 条记录。");
		}
		if (Path.GetFullPath(source.RootPath).Equals(Path.GetFullPath(destination.RootPath), StringComparison.OrdinalIgnoreCase))
		{
			throw new InvalidDataException("请选择不同的来源和目标工程。");
		}
		EditBatch batch = new EditBatch(this, destination, $"从 {source.Title} 复制 {mapping.Count} 条记录")
		{
			RequireUndo = true
		};
		XElement parent = batch.Xml(ProjectPath(destination, "StageModInfo.xml"));
		string path = ProjectPath(destination, "StageModLocalizeInfo.xml");
		if (File.Exists(path))
		{
			batch.Xml(path);
		}
		ModProject modProject = Open(destination.RootPath);
		if (modProject.Id != destination.Id || modProject.DefaultLanguage != destination.DefaultLanguage)
		{
			throw new IOException("目标工程资料已变化，请重新打开。");
		}
		RecordKey[] selectedKeys = mapping.Keys.ToArray();
		CheckSource();
		Dictionary<string, string> texts = TextSnapshot();
		RecordGraph recordGraph = BuildGraph(destination, batch);
		HashSet<RecordKey> hashSet = recordGraph.Rows.Keys.ToHashSet();
		List<string> list = new List<string>();
		HashSet<string> hashSet2 = new HashSet<string>();
		if (source.DefaultLanguage != destination.DefaultLanguage)
		{
			hashSet2.Add($"将把来源默认语言 {source.DefaultLanguage} 的文本复制到目标 {destination.DefaultLanguage}，请核对翻译。");
		}
		RecordKey key;
		string value;
		foreach (KeyValuePair<RecordKey, string> item4 in mapping)
		{
			item4.Deconstruct(out key, out value);
			RecordKey key2 = key;
			string text = value;
			if (!graph.Rows.ContainsKey(key2) || !int.TryParse(text, out var value2) || value2 <= 0 || value2.ToString() != text)
			{
				throw new InvalidDataException($"{key2} 需要有效的正整数目标 ID。");
			}
			if (!hashSet.Add(key2 with
			{
				Id = text
			}) || recordGraph.Rows.Keys.Any((RecordKey k) => k.Table == key2.Table && int.TryParse(k.Id, out var result) && result == value2))
			{
				throw new InvalidDataException(key2.Kind + " 的目标编号 " + text + " 已占用，请另选。");
			}
		}
		string tag2 = default;
		foreach (KeyValuePair<RecordKey, string> item5 in mapping)
		{
			item5.Deconstruct(out key, out value);
			RecordKey key3 = key;
			string text2 = value;
			InvitationTable table = RecordTypes.Single((InvitationTable t) => t.Key == key3.Table);
			XElement item = graph.Rows[key3].Data;
			XElement xElement = new XElement(item);
			XElement xElement2 = Child(Child(parent, "InvitationFile"), table.Key);
			if (string.IsNullOrWhiteSpace(xElement2.Element("Path")?.Value))
			{
				Field(xElement2, "Path", "\\Data\\" + table.File);
			}
			xElement2.SetAttributeValue("Exist", "true");
			xElement.SetAttributeValue(table.IdKey, text2);
			if (table.IdKey != "ID" && item.Attribute(table.IdKey) == null)
			{
				xElement.Attribute("ID")?.Remove();
			}
			List<(XElement, string)> list2 = table.References(xElement).ToList();
			if (table.Tag == "Book")
			{
				list2.AddRange(from x in xElement.Elements("EquipEffect").Elements("Passive")
					select (x: x, "Passive"));
			}
			foreach (var item6 in list2)
			{
				XElement item2 = item6.Item1;
				string item3 = item6.Item2;
				string text3 = ((string?)item2.Attribute("Pid"))?.Trim();
				if (!string.IsNullOrEmpty(text3) && text3 != source.Id)
				{
					hashSet2.Add("保留外部来源 " + text3);
					continue;
				}
				RecordKey recordKey = new RecordKey(item3, item2.Value.Trim());
				if (mapping.TryGetValue(recordKey, out string value3))
				{
					if (item2.HasElements)
					{
						throw new InvalidDataException("引用中含扩展子节点，不能重写。");
					}
					item2.Value = value3;
				}
				else
				{
					if (!recordGraph.Rows.ContainsKey(recordKey))
					{
						throw new InvalidDataException($"{key3} 依赖 {recordKey}，请勾选该记录或先补齐目标。");
					}
					hashSet2.Add($"复用目标已有记录 {recordKey}");
				}
				if (!string.IsNullOrEmpty(text3))
				{
					item2.SetAttributeValue("Pid", destination.Id);
				}
			}
			foreach (var item7 in graph.Links.Where(((RecordKey From, RecordKey To, string Field, XElement Node) l) => l.From == key3 && l.Node == null))
			{
				string text4 = ((item7.To.Table == "BookDesc" && item7.To.Id != key3.Id) ? item7.To.Id : text2);
				if (mapping.TryGetValue(item7.To, out string value4))
				{
					if (value4 != text4 && item7.To.Table != "BookDesc")
					{
						throw new InvalidDataException($"{key3} 和 {item7.To} 需要同一目标编号。");
					}
					if (item7.To.Table == "BookDesc" && value4 != text4)
					{
						xElement.SetElementValue("TextId", value4);
					}
				}
				else
				{
					hashSet2.Add($"未选择{item7.Field} {item7.To.Id}，请检查目标项目的关联。");
				}
			}
			string text5 = ((key3.Table == "EnemyUnit") ? "NameID" : "TextId");
			XElement xElement3 = xElement.Element(text5);
			if (xElement3 != null && xElement3.Value.Trim() == key3.Id)
			{
				xElement3.Value = text2;
			}
			foreach (string item8 in from x in (from x in xElement.Descendants().Where((XElement x) =>
					{
						switch (x.Name.LocalName)
						{
						case "Artwork":
						case "CharacterSkin":
						case "Script":
						case "Story":
						case "AiScript":
							return true;
						default:
							return false;
						}
					})
					select x.Value).Concat(from a in xElement.Descendants().Attributes("Script")
					select a.Value)
				where x.Length > 0
				select x)
			{
				hashSet2.Add("请另行核对资源或脚本 " + item8);
			}
			XElement xElement4 = batch.Xml(DataPath(destination, table.File), table.Root, () => new XElement(table.Root, new XElement("Version", "1.1")));
			((table.Key == "BookDesc") ? Child(xElement4, "bookDescList") : xElement4).Add(xElement);
			if (table.NamesKey != null)
			{
				(string, XElement, bool) valueOrDefault = InvitationNames(source, table).GetValueOrDefault(key3.Id);
				if (valueOrDefault.Item3)
				{
					throw new InvalidDataException($"{key3} 来源名称重复。");
				}
				if (InvitationNames(destination, table).ContainsKey(text2))
				{
					throw new InvalidDataException($"{key3} 对应的目标名称已存在。");
				}
				if (valueOrDefault.Item2 != null)
				{
					string path2 = ResolveLocalization(destination, table.NamesKey, table.Folder, table.NamesFile);
					XElement xElement5 = batch.Xml(path2, "CharactersNameRoot", () => new XElement("CharactersNameRoot"));
					XElement xElement6 = new XElement(valueOrDefault.Item2);
					xElement6.SetAttributeValue("ID", text2);
					xElement5.Add(xElement6);
				}
			}
			value = table.Tag;
			bool flag;
			switch (value)
			{
			case "Book":
			case "Card":
			case "Passive":
				flag = true;
				break;
			default:
				flag = false;
				break;
			}
			if (flag)
			{
				string text6 = ((table.Tag == "Book") ? BookTextKey(item) : key3.Id);
				string text7 = ((table.Tag == "Book") ? BookTextKey(xElement) : text2);
				switch (text6)
				{
				default:
					if (text6.Length == 0)
					{
						goto case "-1";
					}
					goto case null;
				case "-1":
				case "0":
					flag = true;
					break;
				case null:
					flag = false;
					break;
				}
				if (!flag)
				{
					string tag = table.Tag;
					ref string reference = ref tag2;
					string text8;
					if (tag == "Book")
					{
						text8 = "BookDesc";
					}
					else
					{
						text8 = ((!(tag == "Card")) ? "PassiveDesc" : "BattleCardDesc");
					}
					value = (reference = text8);
					string text9 = ((table.Tag == "Book") ? "BookID" : "ID");
					string text10 = NameFile(source, text6);
					if (File.Exists(text10))
					{
						XElement xElement7 = FindDescription(XElement.Load(text10, LoadOptions.PreserveWhitespace), tag2, text6, text9);
						if (xElement7 != null)
						{
							XElement root = batch.Xml(NameFile(destination, text7), tag2 + "Root", () => new XElement(tag2 + "Root"));
							XElement xElement8 = new XElement(xElement7);
							xElement8.SetAttributeValue(text9, text7);
							XElement xElement9 = FindDescription(root, tag2, text7, text9);
							if (xElement9 != null)
							{
								if (!XNode.DeepEquals(xElement9, xElement8))
								{
									throw new InvalidDataException($"{key3} 目标译文 {text7} 已存在且内容不同。");
								}
							}
							else
							{
								Description(root, tag2, text7, text9).ReplaceWith(xElement8);
							}
						}
					}
				}
			}
			list.Add(graph.Describe(key3) + "   →   " + text2);
			string NameFile(ModProject project, string code)
			{
				string tag3 = table.Tag;
				if (tag3 == "Book")
				{
					return BookNames(project, code);
				}
				if (tag3 == "Card")
				{
					return CardNames(project, code);
				}
				return PassiveNames(project, code);
			}
		}
		HashSet<string> hashSet3 = (media ?? Array.Empty<string>()).ToHashSet(EditPathComparer);
		HashSet<string> dependencies = (related ? TransferDependencies(source, destination, graph, selectedKeys, hashSet2) : new HashSet<string>());
		Dictionary<string, string> reused = new Dictionary<string, string>(EditPathComparer);
		if (hashSet3.Count > 0 || dependencies.Count > 0)
		{
			HashSet<string> hashSet4 = TransferMedia(source).ToHashSet(EditPathComparer);
			if (!hashSet3.IsSubsetOf(hashSet4))
			{
				throw new InvalidDataException("手动选择的文件不在工程素材列表中。");
			}
			hashSet4.UnionWith(dependencies);
			foreach (string item9 in hashSet3.Union(dependencies, EditPathComparer))
			{
				if (!hashSet4.Contains(item9))
				{
					throw new InvalidDataException("素材不在工程资源列表中。" + item9);
				}
				string text11 = ProjectPath(source, item9);
				string path3 = ProjectPath(destination, item9);
				if (new FileInfo(text11).Length > 33554432)
				{
					throw new InvalidDataException("素材超出单步撤销上限，请单独导入。" + item9);
				}
				using FileStream source2 = File.OpenRead(text11);
				byte[] array = SHA256.HashData(source2);
				if (File.Exists(path3))
				{
					batch.RequireSameAsset(path3, array);
					reused.Add(item9, Convert.ToHexString(array));
					list.Add("复用相同素材  " + item9);
				}
				else
				{
					batch.Restore(path3, null, text11, Convert.ToHexString(array));
					list.Add("新增素材  " + item9);
				}
			}
		}
		return new TransferPlan(list, hashSet2.ToList(), () =>
		{
			CheckSource();
			Dictionary<string, string> current5 = TextSnapshot();
			if (current5.Count != texts.Count || texts.Any((KeyValuePair<string, string> p) => current5.GetValueOrDefault(p.Key) != p.Value))
			{
				throw new IOException("来源清单或译文已变化，请重新预览。");
			}
			if (reused.Any((KeyValuePair<string, string> p) => AssetDigest(ProjectPath(source, p.Key)) != p.Value))
			{
				throw new IOException("复用素材已变化，请重新预览。");
			}
			if (related && !dependencies.SetEquals(TransferDependencies(source, destination, graph, selectedKeys, new HashSet<string>())))
			{
				throw new IOException("关联素材列表已变化，请重新预览。");
			}
			batch.Commit();
		});
		void CheckSource()
		{
			ModProject modProject2 = Open(source.RootPath);
			RecordGraph now = ReadGraph(modProject2);
			if (source.Id != modProject2.Id || source.DefaultLanguage != modProject2.DefaultLanguage || selectedKeys.Any((RecordKey k) => !graph.Rows.ContainsKey(k) || !now.Rows.ContainsKey(k) || !XNode.DeepEquals(now.Rows[k].Data, graph.Rows[k].Data)))
			{
				throw new IOException("来源记录已变化，请重新选择来源并预览。");
			}
		}
		Dictionary<string, string> TextSnapshot()
		{
			HashSet<string> hashSet5 = new HashSet<string>(EditPathComparer)
			{
				ProjectPath(source, "StageModInfo.xml"),
				ProjectPath(source, "StageModLocalizeInfo.xml")
			};
			foreach (InvitationTable item10 in selectedKeys.Select((RecordKey k) => RecordTypes.Single((InvitationTable t) => t.Key == k.Table)).Distinct())
			{
				if (item10.NamesKey != null)
				{
					hashSet5.UnionWith(LocalizationFiles(source, item10.NamesKey, item10.Folder, item10.NamesFile));
				}
				if (item10.Tag == "Book")
				{
					hashSet5.UnionWith(LocalizationFiles(source, "BookDescInfo", "Books", "_Books.txt"));
				}
				if (item10.Tag == "Card")
				{
					hashSet5.UnionWith(LocalizationFiles(source, "BattleCardNameInfo", "BattlesCards", "_BattleCards.txt"));
				}
				if (item10.Tag == "Passive")
				{
					hashSet5.UnionWith(LocalizationFiles(source, "PassiveDescInfo", "PassiveDesc", "_PassiveDesc.txt"));
				}
			}
			return hashSet5.Where(File.Exists).ToDictionary((string f) => f, AssetDigest, EditPathComparer);
		}
	}

	internal static string[] TransferMedia(ModProject project)
	{
		string text = ProjectPath(project, "Resource");
		if (!Directory.Exists(text))
		{
			return Array.Empty<string>();
		}
		return (from f in EnumerateProjectFiles(text).Where((string f) =>
			{
				string text2 = Path.GetExtension(f).ToLowerInvariant();
				if (text2 != null)
				{
					int length = text2.Length;
					if (length != 4)
					{
						if (length == 5)
						{
							char c = text2[1];
							if (c != 'j')
							{
								if (c == 'w' && text2 == ".webp")
								{
									goto IL_00ec;
								}
							}
							else if (text2 == ".jpeg")
							{
								goto IL_00ec;
							}
						}
					}
					else
					{
						switch (text2[1])
						{
						case 'j':
							break;
						case 'p':
							goto IL_0085;
						case 'b':
							goto IL_0094;
						case 'w':
							goto IL_00a3;
						case 'm':
							goto IL_00b2;
						case 'o':
							goto IL_00c1;
						default:
							goto IL_00f0;
						}
						if (text2 == ".jpg")
						{
							goto IL_00ec;
						}
					}
				}
				goto IL_00f0;
				IL_00a3:
				if (text2 == ".wav")
				{
					goto IL_00ec;
				}
				goto IL_00f0;
				IL_00ec:
				return true;
				IL_0094:
				if (text2 == ".bmp")
				{
					goto IL_00ec;
				}
				goto IL_00f0;
				IL_00f0:
				return false;
				IL_00b2:
				if (text2 == ".mp3")
				{
					goto IL_00ec;
				}
				goto IL_00f0;
				IL_00c1:
				if (text2 == ".ogg")
				{
					goto IL_00ec;
				}
				goto IL_00f0;
				IL_0085:
				if (text2 == ".png")
				{
					goto IL_00ec;
				}
				goto IL_00f0;
			})
			select Path.GetRelativePath(project.RootPath, f)).Order(StringComparer.OrdinalIgnoreCase).ToArray();
	}

	private HashSet<string> TransferDependencies(ModProject source, ModProject destination, RecordGraph graph, RecordKey[] selected, HashSet<string> warnings)
	{
		HashSet<string> result = new HashSet<string>(EditPathComparer);
		string[] all = TransferMedia(source);
		ILookup<string, string> lookup = all.SelectMany((string p) => from k in AssetKeys(p.Replace('\\', '/')).Distinct(StringComparer.OrdinalIgnoreCase)
			select (k: k, p: p)).ToLookup(((string k, string p) e) => e.k, ((string k, string p) e) => e.p, StringComparer.OrdinalIgnoreCase);
		foreach (RecordKey recordKey in selected)
		{
			XElement item = graph.Rows[recordKey].Data;
			if (item.Name == "Book" || item.Name == "Card")
			{
				AddUses(new XElement((item.Name == "Book") ? "BookXmlRoot" : "DiceCardXmlRoot", new XElement(item)));
			}
			if (item.Name == "Book" && item.Element("CharacterSkinType")?.Value == "Custom")
			{
				foreach (XElement item2 in item.Elements("CharacterSkin"))
				{
					AddSkin(item2.Value.Trim());
				}
			}
			if (!(recordKey.Table == "Stage"))
			{
				continue;
			}
			foreach (XElement item3 in from s in item.Elements("Story")
				where !string.IsNullOrWhiteSpace(s.Value)
				select s)
			{
				string text = item3.Attribute("Pid")?.Value.Trim();
				if (!string.IsNullOrEmpty(text) && text != source.Id)
				{
					warnings.Add("保留外部剧情来源 " + text);
				}
				else
				{
					AddStory(item3.Value.Trim());
				}
			}
		}
		return result;
		void AddSkin(string name)
		{
			if (InvalidArchiveSegment(name) || name != Path.GetFileName(name))
			{
				warnings.Add("无法定位外观 " + name);
			}
			else
			{
				string path = ProjectPath(source, "Resource", "CharacterSkin", name);
				string text2 = ProjectPath(source, "Resource", "CharacterSkin", name, "ModInfo.xml");
				if (!File.Exists(text2) || XElement.Load(text2).Element("ClothInfo") == null)
				{
					warnings.Add("外观缺少可识别的 ModInfo.xml  " + name);
				}
				else
				{
					result.Add(Relative(text2));
					string prefix = Relative(path) + Path.DirectorySeparatorChar;
					string[] array = all.Where((string p) => p.StartsWith(prefix, StringComparison.OrdinalIgnoreCase)).ToArray();
					if (array.Length == 0)
					{
						warnings.Add("外观未找到贴图  " + name);
					}
					result.UnionWith(array);
				}
			}
		}
		void AddStory(string name)
		{
			if (source.DefaultLanguage != destination.DefaultLanguage || !Standard(source) || !Standard(destination))
			{
				warnings.Add("语言或剧情路径不一致，请另行迁移剧情 " + name);
			}
			else
			{
				StoryPair storyPair;
				try
				{
					storyPair = OpenStory(source, name);
				}
				catch (FileNotFoundException)
				{
					warnings.Add("缺少剧情 " + name);
					return;
				}
				result.Add(Relative(storyPair.TextPath));
				AddUses(storyPair.Text);
				if (storyPair.BaseEffect != null)
				{
					result.Add(Relative(storyPair.EffectPath));
					AddUses(storyPair.Effect);
				}
				else
				{
					warnings.Add("缺少演出 " + name);
				}
				string text2 = "_" + storyPair.Name;
				string[] array = StoryFiles(source);
				foreach (string text3 in array)
				{
					if (text3.Length > text2.Length && text3.EndsWith(text2, StringComparison.OrdinalIgnoreCase))
					{
						string text4 = text3;
						int length = text2.Length;
						string text5 = text4.Substring(0, text4.Length - length);
						if (text5.Length <= 32 && text5.All((char c) => char.IsAsciiLetterOrDigit(c) || c == '-'))
						{
							string text6 = ProjectPath(source, "Data", "StoryText", text3);
							if (!EditPathComparer.Equals(text6, storyPair.TextPath))
							{
								if (File.Exists(ProjectPath(source, "Data", "StoryEffect", text3)))
								{
									warnings.Add("存在独立演出，未当作译文复制 " + text3);
								}
								else
								{
									XElement xElement = XElement.Load(text6);
									IEnumerable<(string, string, string)> first = from r in StoryBoard.Rows(storyPair.Text, source.DefaultLanguage)
										select (r.Cells[0], r.Cells[2], r.Cells[9]);
									IEnumerable<(string, string, string)> second = from r in StoryBoard.Rows(xElement, text5)
										select (r.Cells[0], r.Cells[2], r.Cells[9]);
									if (xElement.Name != "ScenarioRoot" || !first.SequenceEqual(second))
									{
										warnings.Add("译文场景、编号或模型不对应，已跳过 " + text3);
									}
									else
									{
										result.Add(Relative(text6));
										AddUses(xElement);
									}
								}
							}
						}
					}
				}
			}
		}
		void AddUses(XElement root)
		{
			foreach (AssetField field in AssetFields(root))
			{
				string text2 = field.Raw.Trim().Replace('\\', '/');
				if (((text2 == null || text2.Length != 0) && !(text2 == "None") && !(text2 == "Continue")) || 1 == 0)
				{
					string[] array = lookup[text2].Where((string p) => new StudioAsset(p, "", 0L, Shared: false).Audio == field.Audio).ToArray();
					if (array.Length == 1)
					{
						result.Add(array[0]);
					}
					else
					{
						warnings.Add(field.Label + "  " + text2 + "  " + ((array.Length == 0) ? "未在来源找到，可能是内置资源" : "存在同名素材，请手选核对"));
					}
				}
			}
		}
		string Relative(string path)
		{
			return Path.GetRelativePath(source.RootPath, path);
		}
		static bool Standard(ModProject mod)
		{
			(string, string, string, string) tuple = StoryPaths(mod);
			if (tuple.Item3 == "{0}_{1}" && tuple.Item4 == "{1}" && EditPathComparer.Equals(tuple.Item1, ProjectPath(mod, "Data", "StoryText")))
			{
				return EditPathComparer.Equals(tuple.Item2, ProjectPath(mod, "Data", "StoryEffect"));
			}
			return false;
		}
	}
}
