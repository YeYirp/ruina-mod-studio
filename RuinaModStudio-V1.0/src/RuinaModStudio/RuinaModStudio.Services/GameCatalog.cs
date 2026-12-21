using System;
using System.Buffers.Binary;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Runtime.CompilerServices;
using System.Text;
using System.Threading;
using System.Xml;
using System.Xml.Linq;
using RuinaModStudio.Models;

namespace RuinaModStudio.Services;

internal static class GameCatalog
{
	public const string GameData = "LibraryOfRuina_Data";

	internal static string ResourcePath(string folder)
	{
		return Path.Combine(folder, "LibraryOfRuina_Data", "resources.assets");
	}

	internal static string? Locate(string? preferred)
	{
		string[] array = new string[2]
		{
			preferred,
			Environment.GetEnvironmentVariable("LOR_GAME_DIR")
		};
		foreach (string text in array)
		{
			if (!string.IsNullOrWhiteSpace(text) && File.Exists(ResourcePath(text)))
			{
				return text;
			}
		}
		foreach (DriveInfo item in from d in DriveInfo.GetDrives()
			where d.DriveType == DriveType.Fixed
			select d)
		{
			array = new string[4] { "Steam", "SteamLibrary", "Program Files (x86)\\Steam", "game\\Steam" };
			foreach (string text2 in array)
			{
				InlineArray5<string> buffer = default;
				buffer[0] = item.Name;
				buffer[1] = text2;
				buffer[2] = "steamapps";
				buffer[3] = "common";
				buffer[4] = "Library Of Ruina";
				string text3 = Path.Combine(buffer);
				if (File.Exists(ResourcePath(text3)))
				{
					return text3;
				}
			}
		}
		return null;
	}

	private static IEnumerable<(string Name, byte[] Bytes)> ReadAssets(string path, CancellationToken token, List<CatalogItem> media, ManualResetEventSlim? resume, bool includeText = true, bool includeMedia = true)
	{
		using FileStream file = new FileStream(path, FileMode.Open, FileAccess.Read, FileShare.ReadWrite | FileShare.Delete);
		BinaryReader reader = new BinaryReader(file);
		try
		{
			uint num = BinaryPrimitives.ReverseEndianness(reader.ReadUInt32());
			uint num2 = BinaryPrimitives.ReverseEndianness(reader.ReadUInt32());
			uint num3 = BinaryPrimitives.ReverseEndianness(reader.ReadUInt32());
			uint num4 = BinaryPrimitives.ReverseEndianness(reader.ReadUInt32());
			if (num2 != file.Length || num3 != 21 || num4 >= num2 || num > num4 || reader.ReadUInt32() != 0)
			{
				throw new InvalidDataException("不支持此游戏资源格式，当前读取器支持本机 Windows 版 v21 资源表。");
			}
			while (reader.ReadByte() != 0)
			{
				if (file.Position > 100)
				{
					throw new InvalidDataException("资源版本信息异常。");
				}
			}
			reader.ReadUInt32();
			if (reader.ReadBoolean())
			{
				throw new InvalidDataException("暂不支持附带类型树的游戏资源。");
			}
			int num5 = reader.ReadInt32();
			if ((num5 < 1 || num5 > 16384) ? true : false)
			{
				throw new InvalidDataException("类型表长度异常。");
			}
			int[] array = new int[num5];
			for (int i = 0; i < array.Length; i++)
			{
				array[i] = reader.ReadInt32();
				file.Position += ((array[i] == 114) ? 35 : 19);
			}
			int num6 = reader.ReadInt32();
			bool flag = ((num6 < 0 || num6 > 1000000) ? true : false);
			if (flag || file.Position + (long)num6 * 20L > num4)
			{
				throw new InvalidDataException("资源记录表越界。");
			}
			List<(long, uint, int, long)> list = new List<(long, uint, int, long)>();
			for (int j = 0; j < num6; j++)
			{
				if ((j & 0x3FF) == 0)
				{
					token.ThrowIfCancellationRequested();
					resume?.Wait(token);
				}
				file.Position = (file.Position + 3) & -4;
				long item = reader.ReadInt64();
				long num7 = (long)num4 + (long)reader.ReadUInt32();
				uint num8 = reader.ReadUInt32();
				int num9 = reader.ReadInt32();
				if ((uint)num9 >= array.Length || num7 + num8 > num2)
				{
					throw new InvalidDataException("资源索引无效。");
				}
				flag = includeText && array[num9] == 49 && num8 > 8 && num8 < 16777216;
				if (!flag)
				{
					bool flag2 = includeMedia;
					if (flag2)
					{
						int num10 = array[num9];
						bool flag3 = ((num10 == 28 || num10 == 83 || num10 == 213) ? true : false);
						flag2 = flag3;
					}
					flag = flag2 && num8 >= 20;
				}
				if (flag)
				{
					list.Add((num7, num8, array[num9], item));
				}
			}
			foreach (var (num11, num12, num13, num14) in list.OrderBy(((long Offset, uint Size, int Type, long Id) e) => e.Offset))
			{
				token.ThrowIfCancellationRequested();
				resume?.Wait(token);
				file.Position = num11;
				int num15 = reader.ReadInt32();
				flag = ((num15 < 1 || num15 > 512) ? true : false);
				if (flag || num15 + 8 > num12)
				{
					continue;
				}
				string text = Encoding.UTF8.GetString(reader.ReadBytes(num15));
				file.Position = (file.Position + 3) & -4;
				if (num13 != 49)
				{
					if (file.Position + ((num13 == 83) ? 20 : 16) <= num11 + num12)
					{
						string kind;
						string summary;
						if (num13 == 83)
						{
							reader.ReadInt32();
							int num16 = reader.ReadInt32();
							int num17 = reader.ReadInt32();
							reader.ReadInt32();
							float num18 = reader.ReadSingle();
							kind = "原版音频";
							summary = ((num16 > 0 && num16 <= 32 && num17 > 0 && num17 <= 768000 && num18 >= 0f && num18 < 86400f) ? $"{num18:0.00} 秒   ·   {num16} 声道   ·   {num17:N0} Hz" : "音频头信息不完整");
						}
						else
						{
							file.Position += 8L;
							double num19 = ((num13 == 28) ? ((double)reader.ReadInt32()) : ((double)reader.ReadSingle()));
							double num20 = ((num13 == 28) ? ((double)reader.ReadInt32()) : ((double)reader.ReadSingle()));
							kind = ((num13 == 28) ? "原版贴图" : "原版精灵");
							summary = ((num19 > 0.0 && num19 <= 65536.0 && num20 > 0.0 && num20 <= 65536.0) ? $"{num19:0.##} × {num20:0.##} 像素" : "尺寸信息不完整");
						}
						media.Add(new CatalogItem(kind, num14.ToString(), text, summary, Path.GetFileName(path), "<Asset/>"));
					}
					continue;
				}
				switch (text)
				{
				case "COPYING":
				case "LICENSE":
				case "LineBreaking Leading Characters":
				case "LineBreaking Following Characters":
					flag = true;
					break;
				default:
					flag = false;
					break;
				}
				if (!flag && !text.StartsWith("EN_") && !text.StartsWith("JP_") && !text.StartsWith("KR_"))
				{
					int num21 = reader.ReadInt32();
					if (num21 > 0 && file.Position + num21 <= num11 + num12)
					{
						yield return (Name: text, Bytes: reader.ReadBytes(num21));
					}
				}
			}
		}
		finally
		{
			if (reader != null)
			{
				((IDisposable)reader).Dispose();
			}
		}
	}

	internal static CatalogResult Read(string folder, CancellationToken token = default(CancellationToken), ManualResetEventSlim? resume = null, bool includeMedia = true)
	{
		List<CatalogItem> list = new List<CatalogItem>();
		CatalogResult catalogResult = Index(ReadAssets(ResourcePath(folder), token, list, resume, includeText: true, includeMedia), token, withStory: true, null, game: true, resume);
		if (!includeMedia)
		{
			return catalogResult;
		}
		catalogResult.Items.AddRange(list);
		string path = Path.Combine(folder, "LibraryOfRuina_Data");
		EnumerationOptions enumerationOptions = new EnumerationOptions
		{
			AttributesToSkip = FileAttributes.ReparsePoint
		};
		foreach (string item in Directory.EnumerateFiles(path, "*.assets", enumerationOptions).Order(StringComparer.OrdinalIgnoreCase))
		{
			token.ThrowIfCancellationRequested();
			resume?.Wait(token);
			string fileName = Path.GetFileName(item);
			if (fileName != "globalgamemanagers.assets" && !fileName.StartsWith("sharedassets", StringComparison.OrdinalIgnoreCase))
			{
				continue;
			}
			list.Clear();
			try
			{
				foreach (var item2 in ReadAssets(item, token, list, resume, includeText: false))
				{
					_ = item2;
				}
				catalogResult.Items.AddRange(list);
			}
			catch (Exception ex) when ((ex is IOException || ex is InvalidDataException || ex is UnauthorizedAccessException) ? true : false)
			{
				catalogResult.Issues.Add(fileName);
			}
		}
		return catalogResult;
	}

	internal static CatalogResult FromMod(string root, CancellationToken token = default(CancellationToken), CatalogCache? cache = null, ManualResetEventSlim? resume = null)
	{
		resume?.Wait(token);
		ModProject modProject = new ModProjectService().Open(root);
		HashSet<string> hashSet = new HashSet<string>(StringComparer.OrdinalIgnoreCase);
		string[] array = new string[3]
		{
			"Data",
			"LocalizeManager/" + modProject.DefaultLanguage,
			"Localize/" + modProject.DefaultLanguage
		};
		foreach (string text in array)
		{
			string path = ModProjectService.ProjectPath(modProject, text);
			if (!Directory.Exists(path))
			{
				continue;
			}
			foreach (string item in Directory.EnumerateFiles(path, "*", new EnumerationOptions
			{
				RecurseSubdirectories = true,
				MaxRecursionDepth = 4,
				AttributesToSkip = FileAttributes.ReparsePoint,
				IgnoreInaccessible = true
			}))
			{
				token.ThrowIfCancellationRequested();
				resume?.Wait(token);
				FileInfo fileInfo = new FileInfo(item);
				string text2 = fileInfo.Extension.ToLowerInvariant();
				bool flag = ((text2 == ".xml" || text2 == ".txt") ? true : false);
				if (flag && fileInfo.Length < 16777216)
				{
					hashSet.Add(item);
				}
			}
		}
		CatalogResult catalogResult = Index(hashSet.Select((string p) => (Path.GetRelativePath(root, p), File.ReadAllBytes(p))), token, withStory: true, cache, game: false, resume);
		foreach (string item2 in ModProjectService.EnumerateProjectFiles(root))
		{
			token.ThrowIfCancellationRequested();
			resume?.Wait(token);
			string text2;
			switch (Path.GetExtension(item2).ToLowerInvariant())
			{
			case ".wav":
			case ".ogg":
			case ".mp3":
				text2 = "音频";
				break;
			case ".jpg":
			case ".png":
			case ".bmp":
			case ".jpeg":
			case ".webp":
				text2 = "图像";
				break;
			case ".cs":
				text2 = "脚本文件";
				break;
			case ".dll":
				text2 = "程序集";
				break;
			default:
				text2 = "";
				break;
			}
			string text3 = text2;
			if (!(text3 == ""))
			{
				string relativePath = Path.GetRelativePath(root, item2);
				catalogResult.Items.Add(new CatalogItem(text3, Path.GetFileNameWithoutExtension(relativePath), Path.GetFileName(relativePath), $"{(double)new FileInfo(item2).Length / 1024.0:N1} KiB", relativePath, "<Asset/>"));
			}
		}
		return catalogResult;
	}

	internal static CatalogResult Index(IEnumerable<(string Name, byte[] Bytes)> files, CancellationToken token, bool withStory = false, CatalogCache? cache = null, bool game = false, ManualResetEventSlim? resume = null)
	{
		Dictionary<(string, string), (string, string)> dictionary = new Dictionary<(string, string), (string, string)>();
		List<(string, string, XElement)> list = new List<(string, string, XElement)>();
		int num = 0;
		List<string> list2 = new List<string>();
		foreach (var (text, array) in files)
		{
			token.ThrowIfCancellationRequested();
			resume?.Wait(token);
			XElement xElement = cache?.Find(text, array);
			XElement xElement2;
			if (xElement != null)
			{
				xElement2 = xElement;
				goto IL_015b;
			}
			try
			{
				using MemoryStream input = new MemoryStream(array, writable: false);
				using XmlReader xmlReader = XmlReader.Create(input, new XmlReaderSettings
				{
					DtdProcessing = DtdProcessing.Prohibit,
					XmlResolver = null,
					MaxCharactersInDocument = 16777216L
				});
				xmlReader.MoveToContent();
				bool flag = !withStory;
				if (flag)
				{
					bool flag2;
					switch (xmlReader.LocalName)
					{
					case "SceneEffect":
					case "BattleDialogRoot":
					case "ScenarioRoot":
						flag2 = true;
						break;
					default:
						flag2 = false;
						break;
					}
					flag = flag2;
				}
				if (flag || (xmlReader.LocalName == "localize" && text != "CN_Dropbook"))
				{
					continue;
				}
				xElement2 = XElement.Load(xmlReader);
				cache?.Keep(text, array, xElement2);
				goto IL_015b;
			}
			catch (XmlException)
			{
				list2.Add(text);
			}
			continue;
			IL_015b:
			if (game && text.EndsWith("_backup", StringComparison.OrdinalIgnoreCase))
			{
				list.Add((text, "备份表", xElement2));
				num++;
				continue;
			}
			(string, string) tuple2 = xElement2.Name.LocalName switch
			{
				"ScenarioRoot" => ("剧情对白", "Dialog"), 
				"BattleDialogRoot" => ("战斗台词", "Character"), 
				"SceneEffect" => ("剧情演出", "Dialogue"), 
				"DiceCardXmlRoot" => ("战斗书页", "Card"), 
				"BookXmlRoot" => ("核心书页", "Book"), 
				"PassiveXmlRoot" => ("被动", "Passive"), 
				"EnemyUnitClassRoot" => ("敌人", "Enemy"), 
				"DeckXmlRoot" => ("牌组", "Deck"), 
				"StageXmlRoot" => ("接待", "Stage"), 
				"BookUseXmlRoot" => ("掉落书籍", "BookUse"), 
				"CardDropTableXmlRoot" => ("掉落表", "DropTable"), 
				"FormationXmlRoot" => ("阵型", "Formation"), 
				"EmotionCardXmlRoot" => ("异想体书页", "EmotionCard"), 
				"EmotionEgoXmlRoot" => ("E.G.O", "EmotionEgo"), 
				"BattleEffectTextRoot" => ("状态", "BattleEffectText"), 
				"AbnormalityCardsRoot" => ("异想体说明", "AbnormalityCard"), 
				"BattleCardAbilityDescRoot" => ("能力说明", "BattleCardAbility"), 
				_ => ("", ""), 
			};
			(string, string, string) tuple3;
			switch (xElement2.Name.LocalName)
			{
			case "localize":
				if (text == "CN_Dropbook")
				{
					tuple3 = ("掉落书籍", "text", "");
					break;
				}
				goto default;
			case "BattleCardDescRoot":
				tuple3 = ("战斗书页", "BattleCardDesc", "LocalizedName");
				break;
			case "BookDescRoot":
				tuple3 = ("核心书页", "BookDesc", "BookName");
				break;
			case "PassiveDescRoot":
				tuple3 = ("被动", "PassiveDesc", "Name");
				break;
			case "CharactersNameRoot":
				if (text.Contains("StageName", StringComparison.OrdinalIgnoreCase))
				{
					tuple3 = ("接待", "Name", "");
					break;
				}
				if (text.Contains("Dropbook", StringComparison.OrdinalIgnoreCase))
				{
					tuple3 = ("掉落书籍", "Name", "");
					break;
				}
				if (!text.Contains("NormalLibrarian"))
				{
					tuple3 = ("敌人", "Name", "");
					break;
				}
				goto default;
			default:
				tuple3 = ("", "", "");
				break;
			}
			(string, string, string) tuple4 = tuple3;
			if (tuple4.Item1.Length > 0)
			{
				foreach (XElement item in xElement2.Descendants(tuple4.Item2))
				{
					string text2 = Id(item);
					if (text2.Length != 0)
					{
						string text3 = ((tuple4.Item3 == "") ? item.Value : Value(item, tuple4.Item3));
						dictionary.TryAdd((tuple4.Item1, text2), (text3.Trim(), Value(item, "Desc")));
					}
				}
			}
			else
			{
				if (tuple2.Item1.Length <= 0)
				{
					continue;
				}
				foreach (XElement item2 in xElement2.Descendants(tuple2.Item2))
				{
					if (!string.IsNullOrEmpty(Id(item2)))
					{
						list.Add((text, tuple2.Item1, item2));
					}
				}
			}
			num++;
		}
		List<CatalogItem> list3 = new List<CatalogItem>();
		foreach (var (text4, text5, xElement3) in list)
		{
			token.ThrowIfCancellationRequested();
			resume?.Wait(token);
			if (text5 == "备份表")
			{
				string summary = $"备份标记   ·   {xElement3.Elements().Count()} 个直属节点。游戏是否加载尚未确定。";
				list3.Add(new CatalogItem(text5, xElement3.Name.LocalName, text4, summary, text4, xElement3.ToString()));
				continue;
			}
			string text6 = Id(xElement3);
			string text7 = Value(xElement3, (text5 == "敌人") ? "NameID" : "TextId");
			bool flag = (((text7 != null && text7.Length == 0) || text7 == "-1" || text7 == "0") ? true : false);
			if (flag || !dictionary.TryGetValue((text5, text7), out var value))
			{
				dictionary.TryGetValue((text5, text6), out value);
			}
			string name = new string[6]
			{
				value.Item1,
				Value(xElement3, "Teller"),
				Value(xElement3, "Name"),
				Value(xElement3, "CardName"),
				Value(xElement3, "BookName"),
				Value(xElement3, "Sephirah")
			}.FirstOrDefault((string s) => !string.IsNullOrWhiteSpace(s)) ?? text6;
			string text8;
			switch (text5)
			{
			case "剧情对白":
				text8 = Value(xElement3, "Content");
				break;
			case "战斗台词":
				text8 = string.Join("  ", from n in xElement3.Descendants("BattleDialog")
					select n.Value);
				break;
			case "剧情演出":
				text8 = string.Join("  ", from n in xElement3.Descendants().Attributes("Src")
					select n.Value);
				break;
			case "战斗书页":
				text8 = $"费用 {(string?)xElement3.Element("Spec")?.Attribute("Cost")}  ·  {xElement3.Descendants("Behaviour").Count()} 颗骰子  ·  {Value(xElement3, "Script")}";
				break;
			case "接待":
				text8 = $"{xElement3.Elements("Wave").Count()} 波  ·  {xElement3.Descendants("Unit").Count()} 名敌人";
				break;
			case "牌组":
			case "掉落表":
				text8 = string.Join("  ", from c in xElement3.Elements("Card")
					select c.Value);
				break;
			case "核心书页":
				text8 = "体力 " + xElement3.Element("EquipEffect")?.Element("HP")?.Value + "   混乱 " + xElement3.Element("EquipEffect")?.Element("Break")?.Value;
				break;
			default:
				text8 = new string[3]
				{
					value.Item2,
					Value(xElement3, "Desc"),
					Value(xElement3, "AbilityDesc")
				}.FirstOrDefault((string s) => !string.IsNullOrWhiteSpace(s)) ?? "";
				break;
			}
			string summary2 = text8;
			list3.Add(new CatalogItem(text5, text6, name, summary2, text4, xElement3.ToString()));
		}
		return new CatalogResult(list3, num, list2);
	}

	private static string Id(XElement x)
	{
		return (((string?)x.Attribute("ID")) ?? ((string?)x.Attribute("id")) ?? ((string?)x.Attribute("BookID")) ?? "").Trim();
	}

	private static string Value(XElement x, string key)
	{
		return x.Element(key)?.Value.Trim() ?? "";
	}
}
