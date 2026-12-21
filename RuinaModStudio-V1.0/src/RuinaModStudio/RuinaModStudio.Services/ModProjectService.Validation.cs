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
	public IReadOnlyList<ValidationFinding> Inspect(ModProject project)
	{
		return Tools.Review(new Inspection(this, project).Run(), this, project);
	}

	public IReadOnlyList<string> Validate(ModProject project)
	{
		return (from item in Inspect(project)
			select item.Message).ToArray();
	}

	public static bool IsBlockingFinding(string finding)
	{
		string[] source = new string[6] { "缺少本地化记录", "Workshop 预览图不存在", "清单引用文件不存在", "本地化关联检查跳过", "Workshop/ID 含有", "数值超出编辑器常规范围" };
		if (finding.StartsWith("书页 ", StringComparison.Ordinal) && finding.Contains("Artwork 文件不存在"))
		{
			return false;
		}
		if ((finding.StartsWith("EquipPage_", StringComparison.Ordinal) || finding.StartsWith("核心书页 ", StringComparison.Ordinal)) && finding.Contains("引用了未定义被动"))
		{
			return false;
		}
		return !source.Any((string prefix) => finding.StartsWith(prefix, StringComparison.Ordinal));
	}

	internal string ExportSkin(ModProject project, string info, string baseline, XDocument design, string name, MotionFrame frame)
	{
		if (InvalidArchiveSegment(name) || name.Length > 80)
		{
			throw new InvalidDataException("请填写有效的新外观名称。");
		}
		string text = ProjectPath(project, "Resource", "CharacterSkin", name);
		if (Directory.Exists(text) || File.Exists(text))
		{
			throw new IOException("外观目录已存在，请换名。");
		}
		string path = ProjectPath(project, Path.GetRelativePath(project.RootPath, info));
		if (!Path.GetFileName(path).Equals("ModInfo.xml", StringComparison.OrdinalIgnoreCase) || File.ReadAllText(path) != baseline)
		{
			throw new IOException("外观资料已变化，请重新打开。");
		}
		byte[] bytes = frame.Render(project);
		XDocument xDocument = new XDocument(design);
		XElement? obj = xDocument.Root?.Element("ClothInfo") ?? throw new InvalidDataException("缺少 ClothInfo。");
		XElement xElement = obj.Elements().SingleOrDefault((XElement p) => p.Name.LocalName == frame.Pose && p.Element("Pivot") != null) ?? throw new InvalidDataException("找不到目标动作。");
		XElement xElement2 = obj.Element("Name");
		if (xElement2 != null && !xElement2.HasElements)
		{
			xElement2.Value = name;
		}
		if (frame.Parts[1].File != "")
		{
			xElement.Element("Head")?.SetAttributeValue("head_enable", "False");
		}
		EditBatch editBatch = new EditBatch(this, project, "新建外观 " + name)
		{
			RequireUndo = true
		};
		using (MemoryStream memoryStream = new MemoryStream())
		{
			xDocument.Save(memoryStream, SaveOptions.DisableFormatting);
			editBatch.NewArtwork(Path.Combine(text, "ModInfo.xml"), memoryStream.ToArray());
		}
		editBatch.NewArtwork(Path.Combine(text, "ClothCustom", frame.Pose + ".png"), bytes);
		string text2 = ProjectPath(project, Path.GetRelativePath(project.RootPath, Path.GetDirectoryName(path)), "ClothCustom");
		if (Directory.Exists(text2))
		{
			foreach (string item in from f in EnumerateProjectFiles(text2)
				where Path.GetExtension(f).Equals(".png", StringComparison.OrdinalIgnoreCase)
				select f)
			{
				string relativePath = Path.GetRelativePath(text2, item);
				if (relativePath.Equals(frame.Pose + ".png", StringComparison.OrdinalIgnoreCase))
				{
					continue;
				}
				using FileStream fileStream = File.OpenRead(item);
				if (fileStream.Length > 33554432)
				{
					throw new InvalidDataException("外观贴图过大，请先缩小贴图。");
				}
				string hash = Convert.ToHexString(SHA256.HashData(fileStream));
				editBatch.Restore(Path.Combine(text, "ClothCustom", relativePath), null, item, hash);
			}
		}
		editBatch.Commit();
		return text;
	}
}
