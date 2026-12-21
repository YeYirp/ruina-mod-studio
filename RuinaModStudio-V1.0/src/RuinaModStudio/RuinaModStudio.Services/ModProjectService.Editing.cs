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
	public void SaveText(ModProject project, string absolutePath, string text, string? expectedContent = null)
	{
		if (!Path.IsPathFullyQualified(absolutePath))
		{
			throw new ArgumentException("请指定项目内的完整文件路径。");
		}
		Encoding encoding = new UTF8Encoding(encoderShouldEmitUTF8Identifier: false, throwOnInvalidBytes: true);
		switch (Path.GetExtension(absolutePath).ToLowerInvariant())
		{
		case ".xml":
		case ".txt":
		{
			string text2 = XDocument.Parse(text).Declaration?.Encoding;
			if (!string.IsNullOrWhiteSpace(text2) && !text2.Equals("utf-8", StringComparison.OrdinalIgnoreCase))
			{
				encoding = Encoding.GetEncoding(text2, EncoderFallback.ExceptionFallback, DecoderFallback.ExceptionFallback);
			}
			break;
		}
		default:
			throw new InvalidDataException("仅支持保存 XML、本地化 TXT 或 C# 文件。");
		case ".cs":
			break;
		}
		EditBatch editBatch = new EditBatch(this, project, "保存 " + Path.GetFileName(absolutePath));
		editBatch.Text(absolutePath, text, expectedContent, encoding);
		editBatch.Commit();
	}

	internal void SaveExtraFields(ModProject project, string file, XElement baseline, XElement row)
	{
		string text = ((string?)baseline.Attribute("ID")) ?? "";
		bool flag = row.Name != baseline.Name || (string?)row.Attribute("ID") != text;
		if (!flag)
		{
			bool flag2;
			switch (row.Name.LocalName)
			{
			case "Card":
			case "Passive":
			case "Book":
				flag2 = true;
				break;
			default:
				flag2 = false;
				break;
			}
			flag = !flag2;
		}
		if (flag)
		{
			throw new InvalidDataException("详细参数的记录标识不匹配。");
		}
		EditBatch editBatch = new EditBatch(this, project, "详细参数 " + text);
		XElement xElement = Record(editBatch.Xml(file), row.Name.LocalName, text, add: false);
		if (!XNode.DeepEquals(xElement, baseline))
		{
			throw new IOException("磁盘记录发生变化，请重新读取。");
		}
		if (!XNode.DeepEquals(xElement, row))
		{
			xElement.ReplaceWith(new XElement(row));
			editBatch.Commit();
		}
	}

	public void SaveMetadata(ModProject project, ModProject? expected = null)
	{
		CheckIdentity(project.Id, project.Title);
		string language = CheckLanguage(project.DefaultLanguage);
		EditBatch editBatch = new EditBatch(this, project, "编辑项目资料");
		XElement? parent = editBatch.Xml(ProjectPath(project, "StageModInfo.xml")).Element("Workshop") ?? throw new InvalidDataException("缺少 Workshop 节点。");
		Field(parent, "ID", project.Id);
		Field(parent, "Title", project.Title);
		Field(parent, "Description", project.Description);
		Field(parent, "Tag", project.Tag);
		Field(editBatch.Xml(ProjectPath(project, "StageModLocalizeInfo.xml"), null, () => CreateLocalizationManifest(language)).Element("LocalizationFile") ?? throw new InvalidDataException("本地化清单缺少 LocalizationFile 节点。"), "DefaultLanguage", language);
		if (expected != null)
		{
			ModProject modProject = Open(project.RootPath);
			if (modProject.Id != expected.Id || modProject.Title != expected.Title || modProject.Description != expected.Description || modProject.Tag != expected.Tag || modProject.DefaultLanguage != expected.DefaultLanguage)
			{
				throw new IOException("项目资料已被其他程序修改。请复制当前草稿，重新打开项目后再编辑。");
			}
		}
		editBatch.Commit();
	}

	private static void CheckIdentity(string id, string name)
	{
		if (string.IsNullOrWhiteSpace(id) || id != id.Trim())
		{
			throw new InvalidDataException("ID 不能为空或带有首尾空白。");
		}
		if (string.IsNullOrWhiteSpace(name))
		{
			throw new InvalidDataException("名称不能为空。");
		}
	}

	private static XElement Child(XElement parent, string tag)
	{
		XElement xElement = parent.Element(tag);
		if (xElement != null)
		{
			return xElement;
		}
		XElement xElement2 = new XElement(tag);
		parent.Add(xElement2);
		return xElement2;
	}

	private static void Field(XElement parent, string tag, string value)
	{
		XElement xElement = parent.Element(tag);
		if (!(xElement?.Value == value))
		{
			if (xElement != null && xElement.HasElements)
			{
				throw new InvalidDataException(tag + " 包含自定义子节点，请在 XML 工作台中编辑。");
			}
			Set(parent, tag, value);
		}
	}

	private static XElement? FindRecord(IEnumerable<XElement> candidates, string tag, string id, string key)
	{
		if (string.IsNullOrWhiteSpace(id))
		{
			throw new InvalidDataException("ID 不能为空。");
		}
		XElement[] array = candidates.Where((XElement x) => x.Attribute(key)?.Value.Trim() == id.Trim()).Take(2).ToArray();
		if (array.Length > 1)
		{
			throw new InvalidDataException($"存在重复的 {tag} ID {id}，请先在 XML 工作台中消除重复。");
		}
		return array.FirstOrDefault();
	}

	private static XElement Record(XElement parent, string tag, string id, bool add)
	{
		XElement xElement = FindRecord(parent.Elements(tag), tag, id, "ID");
		if (!add)
		{
			return xElement ?? throw new InvalidOperationException($"找不到 {tag} ID {id}。");
		}
		if (xElement != null)
		{
			throw new InvalidOperationException(tag + " ID " + id + " 已存在。");
		}
		XElement xElement2 = new XElement(tag, new XAttribute("ID", id));
		parent.Add(xElement2);
		return xElement2;
	}

	private static XElement? FindDescription(XElement root, string tag, string id, string key = "ID")
	{
		return FindRecord(root.Descendants(tag), tag, id, key);
	}

	private static XElement Description(XElement root, string tag, string id, string key = "ID")
	{
		XElement xElement = FindDescription(root, tag, id, key);
		if (xElement != null)
		{
			return xElement;
		}
		XElement xElement2;
		if (tag == "BattleCardDesc")
		{
			xElement2 = Child(root, "cardDescList");
		}
		else
		{
			xElement2 = ((!(tag == "BookDesc")) ? root : Child(root, "bookDescList"));
		}
		XElement xElement3 = xElement2;
		XElement xElement4 = new XElement(tag, new XAttribute(key, id));
		xElement3.Add(xElement4);
		return xElement4;
	}
}
