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
	internal string CoverFile(ModProject project)
	{
		string text = XDocument.Load(ProjectPath(project, "StageModInfo.xml")).Root?.Element("Workshop")?.Element("PreviewImage")?.Value.Trim();
		if (string.IsNullOrEmpty(text))
		{
			throw new InvalidDataException("请先在清单中指定 PreviewImage。");
		}
		string text2 = ProjectPath(project, text.TrimStart(new char[2] { '/', '\\' }));
		bool flag;
		switch (Path.GetExtension(text2).ToLowerInvariant())
		{
		case ".jpg":
		case ".jpeg":
		case ".png":
			flag = true;
			break;
		default:
			flag = false;
			break;
		}
		if (!flag)
		{
			throw new InvalidDataException("封面目标仅支持 JPG 和 PNG。");
		}
		return text2;
	}

	internal void SetCover(ModProject project, string source, string expected)
	{
		string text = CoverFile(project);
		if (text != expected)
		{
			throw new IOException("清单的封面路径已变化，请重新选择。");
		}
		using SKBitmap bitmap = ImageEdit.Open(source);
		using SKImage sKImage = SKImage.FromBitmap(bitmap);
		using SKData sKData = sKImage.Encode(Path.GetExtension(text).Equals(".png", StringComparison.OrdinalIgnoreCase) ? SKEncodedImageFormat.Png : SKEncodedImageFormat.Jpeg, 94) ?? throw new IOException("封面编码失败。");
		EditBatch editBatch = new EditBatch(this, project, "更换项目封面")
		{
			RequireUndo = File.Exists(text)
		};
		editBatch.ReplaceCover(text, sKData.ToArray());
		editBatch.Commit();
	}

	internal string NewSkin(ModProject project, string name, string? folder)
	{
		if (string.IsNullOrWhiteSpace(name) || name.Length > 80 || InvalidArchiveSegment(name))
		{
			throw new InvalidDataException("请填写 1 至 80 字的有效外观名。");
		}
		string text = ProjectPath(project, "Resource", "CharacterSkin", name);
		if (Directory.Exists(text) || File.Exists(text))
		{
			throw new IOException("已存在同名外观。");
		}
		XElement xElement = new XElement("ClothInfo", new XElement("Name", name));
		EditBatch editBatch = new EditBatch(this, project, "新建外观 " + name);
		string[] standard = MotionFrame.Standard;
		foreach (string text2 in standard)
		{
			XElement xElement2 = xElement;
			XName name2 = text2;
			XName name3 = "Direction";
			bool flag;
			switch (text2)
			{
			case "Evade":
			case "Slash":
			case "Penetrate":
			case "Move":
				flag = true;
				break;
			default:
				flag = false;
				break;
			}
			xElement2.Add(new XElement(name2, new XElement(name3, flag ? "Side" : "Front"), new XElement("Pivot", new XAttribute("pivot_x", 0), new XAttribute("pivot_y", -175)), new XElement("Head", new XAttribute("head_x", 0), new XAttribute("head_y", 0), new XAttribute("rotation", 0), new XAttribute("head_enable", "False"))));
			if (folder == null)
			{
				continue;
			}
			string path = Path.Combine(folder, text2 + ".png");
			if (!File.Exists(path))
			{
				throw new InvalidDataException("缺少 " + text2 + ".png。未写入，请补齐或选择空白模板。");
			}
			using SKBitmap sKBitmap = ImageEdit.Open(path);
			if (sKBitmap.Width != 512 || sKBitmap.Height != 512)
			{
				throw new InvalidDataException(text2 + ".png 应为 512 × 512。");
			}
			using SKImage sKImage = SKImage.FromBitmap(sKBitmap);
			using SKData sKData = sKImage.Encode(SKEncodedImageFormat.Png, 100);
			editBatch.NewArtwork(Path.Combine(text, "ClothCustom", text2 + ".png"), sKData.ToArray());
		}
		string text3 = Path.Combine(text, "ModInfo.xml");
		using MemoryStream memoryStream = new MemoryStream();
		new XDocument(new XElement("ModInfo", xElement)).Save(memoryStream);
		editBatch.NewArtwork(text3, memoryStream.ToArray());
		editBatch.Commit();
		Directory.CreateDirectory(ProjectPath(project, "Resource", "CharacterSkin", name, "ClothCustom"));
		return text3;
	}

	internal (int Added, int Skipped) ImportFiles(ModProject project, string folder, IEnumerable<string> files)
	{
		string text = ProjectPath(project, "Resource");
		string relativePath = Path.GetRelativePath(text, folder);
		string path = ((relativePath == ".") ? text : ProjectPath(project, "Resource", relativePath));
		RequireWritableDestination(path);
		HashSet<string> hashSet = new HashSet<string>(StringComparer.OrdinalIgnoreCase);
		int num = 0;
		int num2 = 0;
		EditBatch editBatch = new EditBatch(this, project, "导入资源");
		foreach (string file in files)
		{
			string fileName = Path.GetFileName(file);
			string path2 = ProjectPath(project, Path.GetRelativePath(project.RootPath, path), fileName);
			if (!hashSet.Add(fileName) || File.Exists(path2))
			{
				num2++;
				continue;
			}
			using FileStream source = File.OpenRead(file);
			string hash = Convert.ToHexString(SHA256.HashData(source));
			editBatch.Restore(path2, null, file, hash);
			num++;
		}
		if (num > 0)
		{
			editBatch.Commit();
		}
		return (Added: num, Skipped: num2);
	}

	internal Dictionary<string, string> PreviewAbilities(ModProject project)
	{
		Dictionary<string, string> dictionary = new Dictionary<string, string>(StringComparer.Ordinal);
		string standard = ResolveLocalization(project, "BattleCardAbilityInfo", "BattleCardAbilities", "_BattleCardAbilities.txt");
		string directoryName = Path.GetDirectoryName(standard);
		if (!Directory.Exists(directoryName))
		{
			return dictionary;
		}
		foreach (string item in (from x in Directory.EnumerateFiles(directoryName)
			orderby x != standard
			select x).ThenBy((string x) => x, StringComparer.Ordinal))
		{
			string text = Path.GetExtension(item).ToLowerInvariant();
			bool flag = ((text == ".txt" || text == ".xml") ? true : false);
			if (!flag || IsLink(item))
			{
				continue;
			}
			try
			{
				if (new FileInfo(item).Length > 8388608)
				{
					continue;
				}
				foreach (XElement item2 in XDocument.Load(item).Descendants("BattleCardAbility"))
				{
					string text2 = (string?)item2.Attribute("ID");
					if (text2 != null && text2.Length > 0)
					{
						string text3 = item2.Element("Desc")?.Value.Trim();
						if (text3 != null && text3.Length > 0)
						{
							dictionary.TryAdd(text2, text3);
						}
					}
				}
			}
			catch (Exception ex) when ((ex is IOException || ex is UnauthorizedAccessException || ex is XmlException) ? true : false)
			{
			}
		}
		return dictionary;
	}
}
