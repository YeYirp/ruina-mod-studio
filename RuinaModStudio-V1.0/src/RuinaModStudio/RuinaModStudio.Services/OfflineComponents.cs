using System;
using System.Collections.Generic;
using System.IO;
using System.IO.Compression;
using System.Linq;
using System.Security.Cryptography;
using System.Text.Json;
using System.Text.RegularExpressions;
using System.Xml;

namespace RuinaModStudio.Services;

internal static class OfflineComponents
{
	private sealed record Header(string Product, int Format, string Id, string Title, string Version, string Sha256);

	internal sealed record Field(string Page, string Kind, string Label, string Path, string Initial, string Limits, string Advice);

	internal sealed record Installed(string File, string Id, string Title, string Version, bool Enabled, string Hash, Field[] Topics, string? Error)
	{
		public override string ToString()
		{
			return $"{((Error != null) ? "校验失败" : (Enabled ? "已启用" : "已停用"))}    {Title}   {Version}   ·   {Id}";
		}
	}

	private const int MaxPackage = 1048576;

	private const int MaxInstalled = 32;

	private static readonly object Sync = new object();

	private static readonly Regex Leaf = new Regex("\\Arms-([a-z][a-z0-9-]{0,39})\\.([A-F0-9]{64})\\.(on|off)\\z");

	internal static string Folder => Path.Combine(UserDataFile.StudioDirectory, "Components");

	private static string Hash(byte[] bytes)
	{
		return Convert.ToHexString(SHA256.HashData(bytes));
	}

	internal static void ExportExample(string path)
	{
		Field[] value = new Field[3]
		{
			new Field("cards", "战斗书页", "骰子动作", "BehaviourList/Behaviour/@Motion", "随动作选择", "动作代号", "检查与当前角色外观的动作贴图是否匹配。速查示例只取第一颗骰子。"),
			new Field("cards", "战斗书页", "书页章节", "Chapter", "随工程设置", "章节编号", "和同一批次获取的其他书页对照，导出前复核掉落来源。"),
			new Field("receptions", "接待", "第一波敌人编号", "Wave/Unit", "按阵型选择", "工程或原版敌人编号", "在关联预览确认首个出场敌人的牌组、掉落和核心书页。")
		};
		byte[] bytes = JsonSerializer.SerializeToUtf8Bytes(value);
		Header header = new Header("RuinaModStudio", 1, "field-samples", "书页与接待补充", "1.0.0", Hash(bytes));
		UserDataFile.Write(path, (Stream stream) =>
		{
			using ZipArchive zipArchive = new ZipArchive(stream, ZipArchiveMode.Create, leaveOpen: true);
			using (Stream utf8Json = zipArchive.CreateEntry("component.json").Open())
			{
				JsonSerializer.Serialize(utf8Json, header);
			}
			using Stream stream2 = zipArchive.CreateEntry("fields.json").Open();
			stream2.Write(bytes);
		}, overwrite: false);
	}

	private static byte[] ReadFile(string path)
	{
		using FileStream fileStream = File.OpenRead(path);
		if (fileStream.Length > 1048576)
		{
			throw new InvalidDataException("组件包超过 1 MiB。");
		}
		byte[] array = new byte[(int)fileStream.Length];
		fileStream.ReadExactly(array);
		return array;
	}

	private static Installed Inspect(byte[] bytes)
	{
		using (MemoryStream stream = new MemoryStream(bytes, writable: false))
		{
			ZipArchive zip = new ZipArchive(stream, ZipArchiveMode.Read);
			try
			{
				if (zip.Entries.Count != 2)
				{
					throw new InvalidDataException("组件包只能有清单和字段表。");
				}
				Header header = JsonSerializer.Deserialize<Header>(ReadEntry("component.json", 8192));
				byte[] array = ReadEntry("fields.json", 1048576);
				if ((object)header == null || !(header.Product == "RuinaModStudio") || header.Format != 1 || !Regex.IsMatch(header.Id ?? "", "\\A[a-z][a-z0-9-]{0,39}\\z") || !Text(header.Title, 80) || !Text(header.Version, 32) || !Version.TryParse(header.Version, out Version _) || !string.Equals(Hash(array), header.Sha256, StringComparison.OrdinalIgnoreCase))
				{
					throw new InvalidDataException("组件标识、版本或字段表 SHA-256 校验失败。");
				}
				Field[] array2 = JsonSerializer.Deserialize<Field[]>(array);
				if (array2 != null)
				{
					int num = array2.Length;
					if (num > 0 && num <= 512)
					{
						Field[] array3 = array2;
						foreach (Field field in array3)
						{
							bool flag = field == null;
							if (!flag)
							{
								bool flag2;
								switch (field.Page)
								{
								case "cards":
								case "keypages":
								case "receptions":
								case "passives":
									flag2 = true;
									break;
								default:
									flag2 = false;
									break;
								}
								flag = !flag2;
							}
							if (flag || !Text(field.Label, 80) || !Text(field.Kind, 30) || !Text(field.Path, 160) || !Text(field.Initial, 120) || !Text(field.Limits, 180) || !Text(field.Advice, 1000))
							{
								throw new InvalidDataException("字段说明不完整或超出限制。");
							}
							string[] array4 = field.Path.Split('/');
							for (int i = 0; i < array4.Length; i++)
							{
								string obj = ((i == array4.Length - 1 && array4[i].StartsWith('@')) ? array4[i].Substring(1) : array4[i]);
								if (obj.Length == 0)
								{
									throw new InvalidDataException("空字段路径。");
								}
								XmlConvert.VerifyNCName(obj);
							}
						}
						return new Installed("", header.Id, header.Title, header.Version, Enabled: false, Hash(bytes), array2, null);
					}
				}
				throw new InvalidDataException("组件须包含 1 至 512 条字段说明。");
			}
			finally
			{
				if (zip != null)
				{
					((IDisposable)zip).Dispose();
				}
			}
			byte[] ReadEntry(string name, int max)
			{
				ZipArchiveEntry entry = zip.GetEntry(name);
				if (entry == null || entry.Length > max)
				{
					throw new InvalidDataException("缺失或过大的组件文件 " + name);
				}
				using Stream stream2 = entry.Open();
				byte[] array5 = new byte[(int)entry.Length];
				stream2.ReadExactly(array5);
				if (stream2.ReadByte() != -1)
				{
					throw new InvalidDataException("组件文件长度不符。");
				}
				return array5;
			}
		}
		static bool Text(string? s, int max)
		{
			if (!string.IsNullOrWhiteSpace(s) && s.Length <= max)
			{
				return !s.Any(char.IsControl);
			}
			return false;
		}
	}

	internal static Installed Preview(string path)
	{
		return Inspect(ReadFile(path));
	}

	private static string Location(Installed pack, bool enabled)
	{
		return Path.Combine(Folder, $"rms-{pack.Id}.{pack.Hash}.{(enabled ? "on" : "off")}");
	}

	internal static Installed[] List(bool enabledOnly = false)
	{
		lock (Sync)
		{
			ModProjectService.RequireWritableDestination(Folder);
			if (!Directory.Exists(Folder))
			{
				return Array.Empty<Installed>();
			}
			List<Installed> list = new List<Installed>();
			foreach (string item in Directory.EnumerateFiles(Folder, "rms-*"))
			{
				Match match = Leaf.Match(Path.GetFileName(item));
				if (!match.Success)
				{
					continue;
				}
				bool flag = match.Groups[3].Value == "on";
				if (enabledOnly && !flag)
				{
					continue;
				}
				string value = match.Groups[1].Value;
				string value2 = match.Groups[2].Value;
				try
				{
					ModProjectService.RequireWritableDestination(item);
					Installed installed = Preview(item);
					if (installed.Id != value || installed.Hash != value2)
					{
						throw new InvalidDataException("安装后组件内容发生变化。");
					}
					list.Add(installed with
					{
						File = item,
						Enabled = flag
					});
				}
				catch (Exception ex)
				{
					if (!enabledOnly)
					{
						list.Add(new Installed(item, value, value, "", flag, value2, Array.Empty<Field>(), ex.Message));
					}
				}
				if (list.Count >= 32)
				{
					break;
				}
			}
			return list.ToArray();
		}
	}

	internal static Installed Install(string path, string expectedHash)
	{
		lock (Sync)
		{
			byte[] bytes = ReadFile(path);
			Installed pack = Inspect(bytes);
			if (pack.Hash != expectedHash)
			{
				throw new IOException("预览后文件已变更，请重新选择。");
			}
			Installed[] array = List();
			if (array.Length >= 32)
			{
				throw new IOException("最多安装 32 个数据组件。");
			}
			if (array.Any((Installed i) => i.Id == pack.Id))
			{
				throw new IOException("该组件已存在。请先移除已安装的版本。");
			}
			string text = Location(pack, enabled: false);
			UserDataFile.Write(text, (Stream s) =>
			{
				s.Write(bytes);
			}, overwrite: false);
			return pack with
			{
				File = text
			};
		}
	}

	internal static void Verify(Installed pack)
	{
		lock (Sync)
		{
			if (!Leaf.IsMatch(Path.GetFileName(pack.File)) || pack.File != Location(pack, pack.Enabled))
			{
				throw new IOException("无效的组件位置。");
			}
			ModProjectService.RequireWritableDestination(pack.File);
			Installed installed = Preview(pack.File);
			if (installed.Hash != pack.Hash || installed.Id != pack.Id)
			{
				throw new InvalidDataException("组件校验失败，已保留原文件。");
			}
		}
	}

	internal static void Change(Installed pack, bool? enabled)
	{
		lock (Sync)
		{
			Verify(pack);
			if (!enabled.HasValue)
			{
				File.Delete(pack.File);
			}
			else if (enabled != pack.Enabled)
			{
				File.Move(pack.File, Location(pack, enabled.Value), overwrite: false);
			}
		}
	}
}
