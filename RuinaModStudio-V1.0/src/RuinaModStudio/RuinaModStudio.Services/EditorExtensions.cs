using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Security.Cryptography;
using System.Text.Encodings.Web;
using System.Text.Json;
using System.Text.Json.Serialization;
using System.Text.RegularExpressions;
using RuinaModStudio.Models;

namespace RuinaModStudio.Services;

internal static class EditorExtensions
{
	internal sealed record Node(string Name, int Op, int Value)
	{
		public override string ToString()
		{
			return $"{Name}  ·  {FlowNode.Titles[Op]} {Value}";
		}

		internal FlowNode Create()
		{
			return new FlowNode(Op, Value, null, null, Name);
		}
	}

	internal sealed record Image(int Width, int Height, int Brightness);

	internal sealed record Package(string Product, int Format, string Id, string Title, string? Panel = null, Node[]? Nodes = null, string? Separator = null, int? MinimumCards = null, string? FrameworkDll = null, Image? Picture = null, string? Accent = null, Dictionary<string, string>? Language = null)
	{
		internal string Summary => string.Join("、", new string[8]
		{
			(Panel != null) ? "说明面板" : null,
			(Nodes != null) ? $"{Nodes.Length} 个节点预设" : null,
			(Separator != null) ? "对白格式" : null,
			MinimumCards.HasValue ? "书页数量检查" : null,
			(FrameworkDll != null) ? "框架依赖检查" : null,
			(Picture != null) ? "图片工具" : null,
			(Accent != null) ? "主题强调色" : null,
			(Language != null) ? $"{Language.Count} 个界面标签" : null
		}.Where((string x) => x != null));
	}

	internal sealed record Installed(string Id, string Hash, Package? Data, bool Enabled, string? Error = null)
	{
		public override string ToString()
		{
			return $"{((Error != null) ? "异常" : (Enabled ? "已授权" : "停用"))}   {Data?.Title ?? Id}    {Id}";
		}
	}

	private static readonly JsonSerializerOptions Strict = new JsonSerializerOptions
	{
		MaxDepth = 8,
		UnmappedMemberHandling = JsonUnmappedMemberHandling.Disallow,
		WriteIndented = true,
		Encoder = JavaScriptEncoder.UnsafeRelaxedJsonEscaping
	};

	private static readonly object Sync = new object();

	private const int Limit = 131072;

	internal static readonly IReadOnlyDictionary<string, string> English = new Dictionary<string, string>
	{
		["dashboard"] = "Overview",
		["cards"] = "Combat pages",
		["keypages"] = "Key pages",
		["receptions"] = "Receptions",
		["passives"] = "Passives",
		["story"] = "Story",
		["settings"] = "Settings",
		["assets"] = "Assets",
		["rules"] = "Effects",
		["catalog"] = "Database",
		["check"] = "Checks",
		["publish"] = "Export",
		["library"] = "Templates",
		["code"] = "C#",
		["xml"] = "XML",
		["Guide"] = "Help",
		["QuickJump"] = "Jump",
		["ToolsV10"] = "Tools",
		["SearchProject"] = "Search",
		["TranslationTable"] = "Translate",
		["UndoProject"] = "Undo",
		["RedoProject"] = "Redo",
		["ToolbarOpen"] = "Open project",
		["ToolbarNew"] = "New Mod",
		["StoryBoardButton"] = "Timeline",
		["StoryCsvButton"] = "Dialogue CSV",
		["SceneEdit"] = "Edit scene",
		["ReplayStory"] = "Play from here",
		["ImportScript"] = "Import script",
		["AssetDesk"] = "Manage assets",
		["AudioBatch"] = "Convert WAVs",
		["EditPicture"] = "Edit image",
		["EditMotion"] = "Edit motion",
		["EditWave"] = "Edit WAV",
		["MotionSounds"] = "Motion sounds",
		["KeypageLoadout"] = "Page loadout",
		["RuleBuild"] = "Build all rules",
		["RuleBlueprint"] = "Node canvas",
		["RuleStatuses"] = "Statuses",
		["RuleExport"] = "Export template",
		["RuleSimulate"] = "Simulate",
		["RuleDebug"] = "Step and batch",
		["ReviewPackage"] = "Delivery checks",
		["LocalSurvey"] = "Compare mods",
		["ValidationNote"] = "Test evidence",
		["ExportWorkshop"] = "Stage workshop files",
		["ExportSets"] = "Export options",
		["DeployLocal"] = "Preview deployment",
		["Withdraw"] = "Roll back deployment",
		["TaskList"] = "Local tasks",
		["PluginManager"] = "Plugins and languages",
		["RecoveryCenter"] = "Recovery"
	};

	internal static string Folder => Path.Combine(UserDataFile.BaseDirectory, "Plugins", "Editor");

	private static string Trust => Path.Combine(UserDataFile.StudioDirectory, "EditorTrust.json");

	private static bool ValidId(string? id)
	{
		return Regex.IsMatch(id ?? "", "\\A[a-z][a-z0-9-]{0,39}\\z");
	}

	private static string Location(string id)
	{
		if (!ValidId(id))
		{
			throw new InvalidDataException("插件标识无效。");
		}
		return Path.Combine(Folder, "rms-" + id + ".rms-plugin");
	}

	internal static byte[] Sample(bool languageOnly = false)
	{
		Dictionary<string, string> dictionary = English.ToDictionary();
		Package value;
		if (!languageOnly)
		{
			value = new Package("RuinaModStudio.Editor", 1, "studio-sample", "小型接待助手", "从 3 张战斗书页开始。按“角色 | 台词”粘贴剧本，转换后可复制到剧情工作区。", new Node[2]
			{
				new Node("休整", 7, 3),
				new Node("准备", 8, 1)
			}, "|", 3, "ExampleFramework.dll", new Image(256, 256, 5), "#80C9C0");
		}
		else
		{
			Dictionary<string, string> language = dictionary;
			value = new Package("RuinaModStudio.Editor", 1, "english", "English · 工作区导航", null, null, null, null, null, null, null, language);
		}
		return JsonSerializer.SerializeToUtf8Bytes(value, Strict);
	}

	private static bool Label(string? text, int max)
	{
		if (!string.IsNullOrWhiteSpace(text) && text.Length <= max)
		{
			return !text.Any(char.IsControl);
		}
		return false;
	}

	internal static Package Parse(byte[] bytes)
	{
		if (bytes.Length > 131072)
		{
			throw new InvalidDataException("编辑器插件不能超过 128 KiB。");
		}
		Package package = JsonSerializer.Deserialize<Package>(bytes, Strict);
		bool flag = (object)package == null || !(package.Product == "RuinaModStudio.Editor") || package.Format != 1 || !ValidId(package.Id) || !Label(package.Title, 60) || (package.Panel != null && (string.IsNullOrWhiteSpace(package.Panel) || package.Panel.Length > 6000));
		bool flag2;
		if (!flag)
		{
			flag2 = package.Nodes != null;
			if (flag2)
			{
				int num = package.Nodes.Length;
				bool flag3 = ((num < 1 || num > 32) ? true : false);
				flag2 = flag3 || package.Nodes.Any((Node n) =>
				{
					bool flag7 = n == null || !Label(n.Name, 40);
					if (!flag7)
					{
						int op = n.Op;
						bool flag8 = ((op < 4 || op > 18) ? true : false);
						flag7 = flag8;
					}
					bool flag9 = flag7;
					if (!flag9)
					{
						int op = n.Value;
						bool flag8 = ((op < 1 || op > 100) ? true : false);
						flag9 = flag8;
					}
					return flag9;
				});
			}
			flag = flag2;
		}
		bool flag4 = flag;
		if (!flag4)
		{
			flag2 = package.Separator != null;
			if (flag2)
			{
				bool flag3;
				switch (package.Separator)
				{
				case "|":
				case "::":
				case "\t":
				case "=>":
				case "：":
					flag3 = true;
					break;
				default:
					flag3 = false;
					break;
				}
				flag2 = !flag3;
			}
			flag4 = flag2;
		}
		bool flag5 = flag4;
		if (!flag5)
		{
			int? minimumCards = package.MinimumCards;
			if (minimumCards.HasValue)
			{
				int num = minimumCards.GetValueOrDefault();
				if (num < 1 || num > 10000)
				{
					flag2 = true;
					goto IL_019f;
				}
			}
			flag2 = false;
			goto IL_019f;
		}
		goto IL_01a2;
		IL_019f:
		flag5 = flag2;
		goto IL_01a2;
		IL_0220:
		flag2 = false;
		goto IL_0223;
		IL_01a2:
		bool flag6 = flag5 || (package.FrameworkDll != null && !Regex.IsMatch(package.FrameworkDll, "\\A[A-Za-z][A-Za-z0-9_.-]{0,60}\\.dll\\z"));
		if (!flag6)
		{
			Image picture = package.Picture;
			if ((object)picture == null)
			{
				goto IL_0220;
			}
			int num = picture.Width;
			if (num >= 1 && num <= 4096)
			{
				int height = picture.Height;
				if (height >= 1 && height <= 4096)
				{
					int brightness = picture.Brightness;
					if (brightness >= -100 && brightness <= 100)
					{
						goto IL_0220;
					}
				}
			}
			flag2 = true;
			goto IL_0223;
		}
		goto IL_0227;
		IL_0223:
		flag6 = flag2;
		goto IL_0227;
		IL_0227:
		if (flag6 || (package.Accent != null && !Regex.IsMatch(package.Accent, "\\A#[a-fA-F0-9]{6}\\z")) || (package.Language != null && (package.Language.Count < 1 || package.Language.Count > English.Count || package.Language.Any((KeyValuePair<string, string> kv) => !English.ContainsKey(kv.Key) || !Label(kv.Value, 36)))) || package.Summary.Length == 0)
		{
			throw new InvalidDataException("不是受支持的编辑器插件，或包含越界字段。");
		}
		return package;
	}

	private static byte[] Read(string path)
	{
		ModProjectService.RequireWritableDestination(path);
		using FileStream fileStream = File.OpenRead(path);
		if (fileStream.Length > 131072)
		{
			throw new InvalidDataException("文件超过 128 KiB。");
		}
		byte[] array = new byte[fileStream.Length];
		fileStream.ReadExactly(array);
		return array;
	}

	private static string Hash(byte[] bytes)
	{
		return Convert.ToHexString(SHA256.HashData(bytes));
	}

	internal static Installed Preview(string file)
	{
		byte[] bytes = Read(file);
		Package package = Parse(bytes);
		return new Installed(package.Id, Hash(bytes), package, Enabled: false);
	}

	private static Dictionary<string, string> Grants()
	{
		if (!File.Exists(Trust))
		{
			return new Dictionary<string, string>();
		}
		Dictionary<string, string> dictionary = JsonSerializer.Deserialize<Dictionary<string, string>>(Read(Trust), Strict) ?? new Dictionary<string, string>();
		if (dictionary.Count > 64 || dictionary.Any((KeyValuePair<string, string> kv) =>
		{
			if (ValidId(kv.Key))
			{
				string value = kv.Value;
				if (value == null)
				{
					return true;
				}
				return value.Length != 64;
			}
			return true;
		}))
		{
			throw new InvalidDataException("插件授权记录无效，已拒绝加载。");
		}
		return dictionary;
	}

	private static void Save(Dictionary<string, string> map)
	{
		UserDataFile.Write(Trust, (Stream s) =>
		{
			JsonSerializer.Serialize(s, map, Strict);
		});
	}

	internal static Installed[] List(bool authorizedOnly = false)
	{
		lock (Sync)
		{
			if (!Directory.Exists(Folder))
			{
				return Array.Empty<Installed>();
			}
			ModProjectService.RequireWritableDestination(Folder);
			Dictionary<string, string> dictionary = Grants();
			string[] array = (from f in Directory.EnumerateFiles(Folder, "rms-*.rms-plugin")
				select Path.GetFileNameWithoutExtension(f).Substring(4)).Where(ValidId).Take(65).Order(StringComparer.Ordinal)
				.ToArray();
			if (array.Length > 64)
			{
				throw new InvalidDataException("编辑器插件最多安装 64 个。");
			}
			List<Installed> list = new List<Installed>();
			string[] array2 = array;
			foreach (string text in array2)
			{
				string valueOrDefault = dictionary.GetValueOrDefault(text);
				if (authorizedOnly && valueOrDefault == null)
				{
					continue;
				}
				try
				{
					byte[] bytes = Read(Location(text));
					string text2 = Hash(bytes);
					if (valueOrDefault != null && text2 != valueOrDefault)
					{
						throw new InvalidDataException("文件已改变。先停用，再核对内容并重新授权。");
					}
					Package package = Parse(bytes);
					if (package.Id != text)
					{
						throw new InvalidDataException("插件与文件标识不一致。");
					}
					list.Add(new Installed(text, text2, package, valueOrDefault != null));
				}
				catch (Exception ex) when ((ex is IOException || ex is InvalidDataException || ex is UnauthorizedAccessException || ex is JsonException) ? true : false)
				{
					if (!authorizedOnly)
					{
						list.Add(new Installed(text, "", null, Enabled: false, ex.Message));
					}
				}
			}
			return list.ToArray();
		}
	}

	internal static Package[] Active(bool allowed)
	{
		if (!allowed || Program.SafeMode || !File.Exists(Trust))
		{
			return Array.Empty<Package>();
		}
		try
		{
			return (from x in List(authorizedOnly: true)
				select x.Data).ToArray();
		}
		catch (Exception ex) when ((ex is IOException || ex is InvalidDataException || ex is UnauthorizedAccessException || ex is JsonException) ? true : false)
		{
			return Array.Empty<Package>();
		}
	}

	internal static void RevokeAll()
	{
		lock (Sync)
		{
			if (File.Exists(Trust))
			{
				ModProjectService.RequireWritableDestination(Trust);
				UserDataFile.Write(Path.Combine(UserDataFile.StudioDirectory, "Recovery", $"grants-{Guid.NewGuid():N}.json"), (Stream s) =>
				{
					using FileStream fileStream = File.OpenRead(Trust);
					fileStream.CopyTo(s);
				}, overwrite: false);
			}
			Save(new Dictionary<string, string>());
		}
	}

	internal static void Install(string file, string expectedHash)
	{
		lock (Sync)
		{
			byte[] bytes = Read(file);
			Package p = Parse(bytes);
			if (Hash(bytes) != expectedHash)
			{
				throw new IOException("预览后安装包发生变化。");
			}
			Installed[] array = List();
			if (array.Length >= 64 || array.Any((Installed x) => x.Id == p.Id))
			{
				throw new IOException("插件已存在或已达安装上限，请先移除旧副本。");
			}
			Dictionary<string, string> dictionary = Grants();
			if (dictionary.Remove(p.Id))
			{
				Save(dictionary);
			}
			UserDataFile.Write(Location(p.Id), (Stream s) =>
			{
				s.Write(bytes);
			}, overwrite: false);
		}
	}

	internal static void Change(Installed item, bool? enabled)
	{
		lock (Sync)
		{
			string text = Location(item.Id);
			ModProjectService.RequireWritableDestination(text);
			Dictionary<string, string> dictionary = Grants();
			if (enabled == true)
			{
				if (Program.SafeMode)
				{
					throw new InvalidOperationException("安全模式不能授权加载。");
				}
				Installed installed = Preview(text);
				if (installed.Hash != item.Hash || installed.Id != item.Id)
				{
					throw new IOException("文件已更改，请重新检查。");
				}
				dictionary[installed.Id] = installed.Hash;
			}
			else
			{
				dictionary.Remove(item.Id);
			}
			Save(dictionary);
			if (!enabled.HasValue)
			{
				if (item.Hash == "" || Hash(Read(text)) != item.Hash)
				{
					throw new IOException("已撤销授权，异常文件请在插件目录手动核对。");
				}
				File.Delete(text);
			}
		}
	}

	internal static IEnumerable<ValidationFinding> Check(ModProject project, IEnumerable<Package> packages)
	{
		foreach (Package p in packages)
		{
			if (project.CardCount < p.MinimumCards)
			{
				yield return new ValidationFinding("warning", $"扩展 {p.Id} 建议至少制作 {p.MinimumCards} 张战斗书页，现有 {project.CardCount} 张。");
			}
			if (p.FrameworkDll != null && !File.Exists(ModProjectService.ProjectPath(project, "Assemblies", p.FrameworkDll)))
			{
				yield return new ValidationFinding("warning", $"扩展 {p.Id} 未在工程 Assemblies 中找到 {p.FrameworkDll}。若由其他 MOD 提供，请另行确认。");
			}
		}
	}

	internal static string Dialogue(Package p, string input)
	{
		if (p.Separator == null || input.Length > 65536)
		{
			throw new InvalidDataException("请使用有效的对白格式，最多 65536 个字符。");
		}
		string[] array = input.ReplaceLineEndings("\n").Split('\n');
		List<string> list = new List<string>();
		for (int i = 0; i < array.Length; i++)
		{
			if (!string.IsNullOrWhiteSpace(array[i]))
			{
				string[] array2 = array[i].Split(p.Separator, 2, StringSplitOptions.TrimEntries);
				if (array2.Length != 2 || array2.Any(string.IsNullOrEmpty))
				{
					throw new InvalidDataException($"第 {i + 1} 行缺少角色、分隔符或对白。");
				}
				list.Add(array2[0] + "：" + array2[1]);
			}
		}
		return string.Join(Environment.NewLine, list);
	}
}
