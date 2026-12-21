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
	internal string[] ExportArtworkBatch(ModProject project, ArtRecipe recipe, string[] selection, string suffix)
	{
		int num = selection.Length;
		if ((num < 1 || num > 64) ? true : false)
		{
			throw new InvalidDataException("请选择 1～64 张工程图片。");
		}
		if (string.IsNullOrWhiteSpace(suffix) || InvalidArchiveSegment(suffix) || suffix.Length > 40)
		{
			throw new InvalidDataException("请填写 1～40 个字符的有效副本后缀。");
		}
		EditBatch editBatch = new EditBatch(this, project, "批量另存图片")
		{
			RequireUndo = true
		};
		List<string> list = new List<string>();
		int num2 = 0;
		foreach (string text in selection)
		{
			string path = ArtStore.ImagePath(project, text);
			string text2 = Path.Combine(path2: Path.GetFileNameWithoutExtension(text) + suffix + (recipe.Jpeg ? ".jpg" : ".png"), path1: Path.GetDirectoryName(path));
			using SKBitmap source = ImageEdit.Open(path);
			byte[] array = recipe.Render(source, project);
			num2 = checked(num2 + array.Length);
			if ((long)num2 > 33554432L)
			{
				throw new InvalidDataException("本批输出超过 32 MiB 撤销限额，请减少文件数量。");
			}
			editBatch.NewArtwork(text2, array);
			list.Add(text2);
		}
		editBatch.Commit();
		return list.ToArray();
	}

	private static void AddInvitationExample(string stage)
	{
		ModProjectService editor = new ModProjectService
		{
			CreateBackups = false
		};
		ModProject project = editor.Open(stage);
		var (name, name2, name3, start, win, content) = project.DefaultLanguage switch
		{
			"cn" => ("末班车的来信", "夜班信使", "信使之书", "最后一封信，送到了。", "赶上末班车了。", "我总在最后一班车熄灯之前，把信送到收件人手里。"), 
			"jp" => ("終電からの手紙", "夜の配達人", "配達人の本", "最後の手紙です。", "終電に間に合った。", "終電の明かりが消える前に、最後の一通を届ける。"), 
			"kr" => ("막차에서 온 편지", "야간 배달원", "배달원의 책", "마지막 편지입니다.", "막차를 탔어.", "막차의 불이 꺼지기 전에 마지막 편지를 전한다."), 
			_ => ("Last Train Letters", "Night Courier", "Book of the Courier", "One last letter.", "Just in time.", "I deliver the last letter before the lights on the last train go dark."), 
		};
		editor.AddKeypage(project, "71004", name2, 60, 30, 2, 5, 3, 3, 0, 1, "", 1, "Common", "", "Normal", "Normal", "Normal", "Normal", "Normal", "Normal", Array.Empty<string>(), enemy: true);
		Insert("Deck", "71004", "", (XElement row) =>
		{
			row.Add(from _ in Enumerable.Range(0, 9)
				select new XElement("Card", 71001));
		});
		Insert("DropBook", "71005", name3, (XElement row) =>
		{
			row.Add(new XElement("DropItem", new XAttribute("Type", "Equip"), 71003));
		});
		Insert("CardDropTable", "71005", "", (XElement row) =>
		{
			row.Add(new XElement("Card", 71001));
		});
		Insert("EnemyUnit", "71004", name2, (XElement row) =>
		{
			row.Add(new XElement("DropTable", new XAttribute("Level", 0), new XElement("DropItem", new XAttribute("Prob", 1), "71005")));
		});
		Insert("Dialog", "71004", "", (XElement row) =>
		{
			(string, string)[] array = new (string, string)[2]
			{
				("START_BATTLE", start),
				("BATTLE_VICTORY", win)
			};
			for (int i = 0; i < array.Length; i++)
			{
				var (value, text) = array[i];
				row.Add(new XElement("Type", new XAttribute("ID", value), new XElement("BattleDialog", new XAttribute("ID", 0), text)));
			}
		});
		Insert("Stage", "71006", name, (XElement row) =>
		{
			XElement? xElement2 = row.Element("Wave");
			xElement2.AddFirst(new XElement("Unit", "71004"));
			xElement2.SetElementValue("AvailableUnit", 1);
		});
		InvitationTable desc = InvitationTable.Tables.Single((InvitationTable t) => t.Key == "BookDesc");
		InvitationEntry invitationEntry = editor.Invitations(project, desc).Single((InvitationEntry x) => desc.Id(x.Data) == "71003");
		XElement xElement = desc.Draft(invitationEntry.Data);
		xElement.Element("TextList").Add(new XElement("Desc", content));
		editor.SaveInvitation(project, desc, xElement, invitationEntry, invitationEntry.Name);
		void Insert(string type, string id, string name4, Action<XElement> populate)
		{
			InvitationTable invitationTable = InvitationTable.Tables.Single((InvitationTable t) => t.Key == type);
			XElement xElement2 = invitationTable.Create(id);
			populate(xElement2);
			editor.SaveInvitation(project, invitationTable, xElement2, null, name4);
		}
	}
}
