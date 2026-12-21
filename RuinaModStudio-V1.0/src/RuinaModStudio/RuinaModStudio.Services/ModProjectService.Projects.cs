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
	public Task<ModProject> CreateAsync(string parent, string title, string id, string description, string language = "cn", bool includeExample = false, bool includeInvitation = false)
	{
		if (string.IsNullOrWhiteSpace(title) || string.IsNullOrWhiteSpace(id))
		{
			throw new InvalidDataException("项目标题和 ID 不能为空。");
		}
		language = CheckLanguage(language);
		parent = Path.GetFullPath(parent);
		RequireWritableDestination(parent);
		string root = Path.Combine(parent, SafeName(title));
		string stage = Path.Combine(parent, $".ruina-create-{Guid.NewGuid():N}");
		return Task.Run(() =>
		{
			if (File.Exists(root) || (Directory.Exists(root) && (IsLink(root) || Directory.EnumerateFileSystemEntries(root).Any())))
			{
				throw new IOException("目标位置已被占用，请更换项目名称或选择其他目录。");
			}
			try
			{
				Directory.CreateDirectory(stage);
				CreateLayout(stage, title.Trim(), id.Trim(), description, language);
				if (includeExample | includeInvitation)
				{
					AddExample(stage);
				}
				if (includeInvitation)
				{
					AddInvitationExample(stage);
				}
				if (Directory.Exists(root))
				{
					Directory.Delete(root);
				}
				Directory.Move(stage, root);
				return Open(root);
			}
			finally
			{
				if (Directory.Exists(stage))
				{
					Directory.Delete(stage, recursive: true);
				}
			}
		});
	}

	private static void AddExample(string stage)
	{
		ModProjectService modProjectService = new ModProjectService
		{
			CreateBackups = false
		};
		ModProject modProject = modProjectService.Open(stage);
		var (name, name2, name3, description) = modProject.DefaultLanguage.ToLowerInvariant() switch
		{
			"cn" => ("灯下长谈", "夜班记录员", "页边笔记", "示例被动。可在效果工坊中生成并关联自己的脚本。"), 
			"jp" => ("灯の下の対話", "夜勤の記録係", "余白のメモ", "サンプル用のパッシブです。スクリプトは未設定です。"), 
			"kr" => ("등불 아래의 대화", "야간 기록원", "여백의 메모", "스크립트가 연결되지 않은 예시 패시브입니다."), 
			_ => ("By Lamplight", "Night Archivist", "Margin Notes", "Example passive. No script is assigned yet."), 
		};
		modProjectService.AddCard(modProject, "71001", name, "Common", 1, "Near", "One", "", "", 1, 0, new _003C_003Ez__ReadOnlyArray<string[]>(new string[2][]
		{
			new string[9] { "2", "6", "Atk", "Slash", "J", "", "", "", "" },
			new string[9] { "3", "7", "Def", "Guard", "G", "", "", "", "" }
		}));
		modProjectService.AddPassive(modProject, "71002", name3, "Common", 1, "", description);
		modProjectService.AddKeypage(modProject, "71003", name2, 85, 42, 2, 5, 3, 3, 0, 1, "", 1, "Common", "", "Normal", "Normal", "Normal", "Normal", "Normal", "Normal", new _003C_003Ez__ReadOnlySingleElementList<string>("71002"));
		CreateExampleArtwork(stage);
	}

	private static void CreateExampleArtwork(string stage)
	{
		try
		{
			string text = Path.Combine(stage, "Resource", "CombatPageArtwork");
			Directory.CreateDirectory(text);
			using SKBitmap bitmap = new SKBitmap(420, 600, SKColorType.Rgba8888, SKAlphaType.Premul);
			using SKCanvas sKCanvas = new SKCanvas(bitmap);
			using SKPaint sKPaint = new SKPaint
			{
				Style = SKPaintStyle.Fill,
				IsAntialias = true
			};
			sKPaint.Shader = SKShader.CreateLinearGradient(new SKPoint(0f, 0f), new SKPoint(0f, 600f), new SKColor[2]
			{
				new SKColor(24, 34, 52),
				new SKColor(58, 44, 30)
			}, null, SKShaderTileMode.Clamp);
			sKCanvas.DrawRect(new SKRect(0f, 0f, 420f, 600f), sKPaint);
			using SKPaint paint = new SKPaint
			{
				Style = SKPaintStyle.Stroke,
				Color = new SKColor(212, 167, 75),
				StrokeWidth = 10f,
				IsAntialias = true
			};
			sKCanvas.DrawRect(new SKRect(14f, 14f, 406f, 586f), paint);
			using SKPaint paint2 = new SKPaint
			{
				Color = new SKColor(235, 225, 200),
				IsAntialias = true
			};
			sKCanvas.DrawRect(new SKRect(206f, 180f, 214f, 400f), new SKPaint
			{
				Color = new SKColor(212, 167, 75)
			});
			sKCanvas.DrawRect(new SKRect(110f, 190f, 198f, 390f), paint2);
			sKCanvas.DrawRect(new SKRect(222f, 190f, 310f, 390f), paint2);
			using SKFont font = new SKFont
			{
				Size = 40f
			};
			using SKPaint paint3 = new SKPaint
			{
				Color = SKColors.Gold,
				IsAntialias = true
			};
			sKCanvas.DrawText("SAMPLE", 132f, 130f, font, paint3);
			using SKFont font2 = new SKFont
			{
				Size = 22f
			};
			sKCanvas.DrawText("Replace me", 150f, 470f, font2, paint3);
			using SKImage sKImage = SKImage.FromBitmap(bitmap);
			using SKData sKData = sKImage.Encode(SKEncodedImageFormat.Png, 92);
			using (FileStream target = File.Create(Path.Combine(text, "SampleCover.png")))
			{
				sKData.SaveTo(target);
			}
			using SKData sKData2 = sKImage.Encode(SKEncodedImageFormat.Jpeg, 88);
			using FileStream target2 = File.Create(Path.Combine(stage, "preview.jpg"));
			sKData2.SaveTo(target2);
		}
		catch
		{
		}
	}

	private static void CreateLayout(string root, string title, string id, string description, string language)
	{
		string[] array = new string[17]
		{
			"Assemblies",
			"Data",
			"Resource/CombatPageArtwork",
			"Resource/CharacterSkin",
			"Resource/MotionSound",
			"Resource/BufIcons",
			"Resource/StoryIcons",
			"LocalizeManager/" + language + "/BattlesCards",
			"LocalizeManager/" + language + "/Books",
			"LocalizeManager/" + language + "/PassiveDesc",
			"LocalizeManager/" + language + "/CharactersName",
			"LocalizeManager/" + language + "/Dropbooks",
			"LocalizeManager/" + language + "/StageName",
			"LocalizeManager/" + language + "/BattleCardAbilities",
			"LocalizeManager/" + language + "/EffectTexts",
			"LocalizeManager/" + language + "/BattleDialogues",
			"LocalizeManager/" + language + "/etc"
		};
		foreach (string path in array)
		{
			Directory.CreateDirectory(Path.Combine(root, path));
		}
		XElement root2 = new XElement("NormalInvitation", new XAttribute(XNamespace.Xmlns + "xsd", Xsd), new XAttribute(XNamespace.Xmlns + "xsi", Xsi), new XElement("Version", "1.1"), new XElement("Workshop", new XElement("ID", id), new XElement("Title", title), new XElement("Description", description), new XElement("Tag", "Invitation"), new XElement("PreviewImage", "preview.jpg")), new XElement("InvitationFile", new XElement("Stage", new XAttribute("Exist", "true"), new XElement("Path", "\\Data\\StageInfo.xml")), new XElement("EnemyUnit", new XAttribute("Exist", "true"), new XElement("Path", "\\Data\\EnemyUnitInfo.xml")), new XElement("EquipPage_Enemy", new XAttribute("Exist", "true"), new XElement("Path", "\\Data\\EquipPage_Enemy.xml")), new XElement("EquipPage_Librarian", new XAttribute("Exist", "true"), new XElement("Path", "\\Data\\EquipPage_Librarian.xml")), new XElement("DropBook", new XAttribute("Exist", "true"), new XElement("Path", "\\Data\\Dropbook.xml")), new XElement("CardDropTable", new XAttribute("Exist", "true"), new XElement("Path", "\\Data\\CardDropTable.xml")), new XElement("CardInfo", new XAttribute("Exist", "true"), new XElement("Path", "\\Data\\CardInfo.xml")), new XElement("Deck", new XAttribute("Exist", "true"), new XElement("Path", "\\Data\\Deck_Enemy.xml")), new XElement("Dialog", new XAttribute("Exist", "true"), new XElement("Path", "\\Data\\Combat_Dialog.xml")), new XElement("BookDesc", new XAttribute("Exist", "true"), new XElement("Path", "\\Data\\BookStory.xml")), new XElement("Passive", new XAttribute("Exist", "true"), new XElement("Path", "\\Data\\PassiveList.xml"))));
		SaveXml(Path.Combine(root, "StageModInfo.xml"), root2);
		SaveXml(Path.Combine(root, "StageModLocalizeInfo.xml"), CreateLocalizationManifest(language));
		(string, string, string[])[] dataSchemas = DataSchemas;
		for (int i = 0; i < dataSchemas.Length; i++)
		{
			(string, string, string[]) tuple = dataSchemas[i];
			XElement xElement = new XElement(tuple.Item2, new XAttribute(XNamespace.Xmlns + "xsd", Xsd), new XAttribute(XNamespace.Xmlns + "xsi", Xsi));
			array = tuple.Item3;
			foreach (string text in array)
			{
				xElement.Add(new XElement(text, (text == "Version") ? "1.1" : null));
			}
			SaveXml(Path.Combine(root, "Data", tuple.Item1), xElement);
		}
		CreateLocalizationFile(root, language + "/BattlesCards/_BattleCards.txt", "BattleCardDescRoot", new XElement("cardDescList"));
		CreateLocalizationFile(root, language + "/Books/_Books.txt", "BookDescRoot", new XElement("bookDescList"));
		CreateLocalizationFile(root, language + "/PassiveDesc/_PassiveDesc.txt", "PassiveDescRoot");
		CreateLocalizationFile(root, language + "/CharactersName/EnemyName.txt", "CharactersNameRoot");
		CreateLocalizationFile(root, language + "/Dropbooks/Dropbook.txt", "CharactersNameRoot");
		CreateLocalizationFile(root, language + "/StageName/StageName.txt", "CharactersNameRoot");
		CreateLocalizationFile(root, language + "/BattleCardAbilities/_BattleCardAbilities.txt", "BattleCardAbilityDescRoot");
		CreateLocalizationFile(root, language + "/EffectTexts/_EffectTexts.txt", "BattleEffectTextRoot", new XElement("effectTextList"));
		CreateLocalizationFile(root, language + "/BattleDialogues/_BattleDialog.txt", "BattleDialogRoot");
	}

	private static XElement CreateLocalizationManifest(string language)
	{
		(string, string)[] source = new (string, string)[10]
		{
			("BattleCardAbilityInfo", "BattleCardAbilities"),
			("BattleCardNameInfo", "BattlesCards"),
			("BattleDialogInfo", "BattleDialogues"),
			("BattleEffectTextInfo", "EffectTexts"),
			("BookDescInfo", "Books"),
			("CharacterNameInfo", "CharactersName"),
			("DropbookNameInfo", "Dropbooks"),
			("PassiveDescInfo", "PassiveDesc"),
			("StageNameInfo", "StageName"),
			("TextDataInfo", "etc")
		};
		return new XElement("LocalizationInfo", new XAttribute(XNamespace.Xmlns + "xsd", Xsd), new XAttribute(XNamespace.Xmlns + "xsi", Xsi), new XElement("LocalizationFile", new XElement("DefaultLanguage", language), source.Select(((string, string) f) => new XElement(f.Item1, new XAttribute("Exist", "true"), new XElement("Path", "\\LocalizeManager\\{0}\\" + f.Item2))), new XElement("StoryInfo", new XAttribute("Exist", "true"), new XElement("TextPath", "Data\\StoryText"), new XElement("TextFile", "{0}_{1}"), new XElement("EffectPath", "Data\\StoryEffect"), new XElement("EffectFile", "{1}"))), new XElement("ExtraFile", new XElement("EpisodeInfo", new XAttribute("Enable", "true"), new XElement("DefaultName", "workshop {0}"), new XElement("EpisodeName", "{2}")), new XElement("BufIconInfo", new XAttribute("Enable", "true"), new XElement("Path", "\\Resource\\BufIcons")), new XElement("StoryIconInfo", new XAttribute("Enable", "true"), new XAttribute("IconPostfix", "_Icon"), new XAttribute("IconGlowPostfix", "_Glow"), new XElement("Path", "\\Resource\\StoryIcons"))));
	}

	private static void CreateLocalizationFile(string root, string relative, string rootTag, params XElement[] children)
	{
		SaveXml(Path.Combine(root, "LocalizeManager", relative.Replace('/', Path.DirectorySeparatorChar)), new XElement(rootTag, children));
	}

	public ModProject Open(string root)
	{
		root = Path.GetFullPath(root);
		ModProject project = new ModProject
		{
			RootPath = root
		};
		string text = ProjectPath(project, "StageModInfo.xml");
		if (!File.Exists(text))
		{
			throw new InvalidDataException("选定目录不包含 StageModInfo.xml。");
		}
		XElement xElement = XDocument.Load(text).Root?.Element("Workshop");
		string text2 = ProjectPath(project, "StageModLocalizeInfo.xml");
		string text3 = ((!File.Exists(text2)) ? "cn" : (XDocument.Load(text2).Root?.Element("LocalizationFile")?.Element("DefaultLanguage")?.Value ?? "cn"));
		return new ModProject
		{
			RootPath = root,
			Title = (xElement?.Element("Title")?.Value ?? Path.GetFileName(root)),
			Id = (xElement?.Element("ID")?.Value ?? ""),
			Description = (xElement?.Element("Description")?.Value ?? ""),
			Tag = (xElement?.Element("Tag")?.Value ?? ""),
			DefaultLanguage = text3.Trim()
		};
	}

	public void RefreshStats(ModProject project)
	{
		string rootPath = project.RootPath;
		project.XmlCount = (Directory.Exists(rootPath) ? EnumerateProjectFiles(rootPath).Count((string p) => p.EndsWith(".xml", StringComparison.OrdinalIgnoreCase)) : 0);
		project.ResourceCount = (Directory.Exists(ProjectPath(project, "Resource")) ? EnumerateProjectFiles(ProjectPath(project, "Resource")).Count() : 0);
		project.CardCount = CountElements(DataPath(project, "CardInfo.xml"), "Card");
		project.KeypageCount = CountElements(DataPath(project, "EquipPage_Librarian.xml"), "Book") + CountElements(DataPath(project, "EquipPage_Enemy.xml"), "Book");
		project.PassiveCount = CountElements(DataPath(project, "PassiveList.xml"), "Passive");
	}

	private static int CountElements(string path, string name)
	{
		if (!File.Exists(path))
		{
			return 0;
		}
		try
		{
			return XDocument.Load(path).Root?.Elements(name).Count() ?? 0;
		}
		catch
		{
			return 0;
		}
	}

	internal static string ProjectKey(string root)
	{
		string text = Path.TrimEndingDirectorySeparator(Path.GetFullPath(root));
		string relativePath = Path.GetRelativePath(UserDataFile.StudioDirectory, text);
		string text2 = ((relativePath == ".." || relativePath.StartsWith(".." + Path.DirectorySeparatorChar) || Path.IsPathRooted(relativePath)) ? text : ("portable/" + relativePath));
		return Convert.ToHexString(SHA256.HashData(Encoding.UTF8.GetBytes(text2.ToUpperInvariant()))).Substring(0, 24);
	}

	private void BackupOnce(ModProject project, string path)
	{
		if (CreateBackups && File.Exists(path))
		{
			string text = path + ".bak";
			if (PortableBackups)
			{
				text = Path.Combine(PortableLayout.Backups, ProjectKey(project.RootPath), Path.GetRelativePath(project.RootPath, path) + ".bak");
				RequireWritableDestination(text);
				Directory.CreateDirectory(Path.GetDirectoryName(text));
			}
			if (!File.Exists(text))
			{
				File.Copy(path, text);
			}
		}
	}

	private static void Set(XElement parent, string name, string value)
	{
		XElement xElement = parent.Element(name);
		if (xElement == null)
		{
			parent.Add(new XElement(name, value));
		}
		else
		{
			xElement.Value = value;
		}
	}

	private static void SaveXml(string path, XElement root)
	{
		Directory.CreateDirectory(Path.GetDirectoryName(path));
		new XDocument(new XDeclaration("1.0", "utf-8", null), root).Save(path, SaveOptions.None);
	}
}
