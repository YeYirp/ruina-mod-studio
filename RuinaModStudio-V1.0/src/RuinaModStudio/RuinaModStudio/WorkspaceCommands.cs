using System;
using System.IO;
using System.Linq;
using System.Text.Json;
using RuinaModStudio.Models;
using RuinaModStudio.Services;

namespace RuinaModStudio;

internal static class WorkspaceCommands
{
	private static readonly JsonSerializerOptions Json = new JsonSerializerOptions(JsonSerializerDefaults.Web)
	{
		WriteIndented = true
	};

	private static int Usage()
	{
		Console.Error.WriteLine("参数不匹配。请执行 --help 查看可用命令。");
		return 64;
	}

	public static int Run(ModProjectService service, string[] args)
	{
		if (args != null)
		{
			int num = args.Length;
			if (num >= 3)
			{
				string text = args[0];
				if (text == "--search")
				{
					string folder = args[1];
					string keyword = args[2];
					return Search(service, folder, keyword, args.AsSpan(3));
				}
				if (num != 3)
				{
					if (num == 4)
					{
						if (text == "--translations-export")
						{
							string folder = args[1];
							string keyword = args[2];
							string text2 = args[3];
							string root = folder;
							string targetLanguage = keyword;
							Console.WriteLine(JsonSerializer.Serialize(new
							{
								count = service.ExportTranslations(service.Open(root), targetLanguage, text2),
								path = Path.GetFullPath(text2)
							}, Json));
							return 0;
						}
						if (text == "--translations-import")
						{
							string text2 = args[3];
							if (text2 == "--overwrite")
							{
								goto IL_00f0;
							}
						}
					}
				}
				else if (text == "--translations-preview" || text == "--translations-import")
				{
					goto IL_00f0;
				}
			}
		}
		return Usage();
		IL_00f0:
		ModProject project = service.Open(args[1]);
		ModProjectService.TranslationPlan translationPlan = service.PreviewTranslations(project, args[2]);
		if (args[0] == "--translations-import")
		{
			bool flag = args.Length == 4;
			if (!flag && translationPlan.Changes.Any((ModProjectService.TranslationChange c) => c.Overwrites))
			{
				Console.Error.WriteLine("已有译文将被替换，未写入。请先用 --translations-preview 核对，再选择是否加 --overwrite。");
				return 2;
			}
			if (translationPlan.Changes.Count > 0)
			{
				service.ApplyTranslations(project, translationPlan, flag);
			}
		}
		Console.WriteLine(JsonSerializer.Serialize(translationPlan, Json));
		return 0;
	}

	private static int Search(ModProjectService service, string folder, string keyword, ReadOnlySpan<string> options)
	{
		ProjectSearchScope scope = ProjectSearchScope.All;
		bool flag = false;
		bool flag2 = false;
		while (!options.IsEmpty)
		{
			ReadOnlySpan<string> readOnlySpan = options;
			int length = readOnlySpan.Length;
			string text;
			if (length < 2)
			{
				if (length >= 1)
				{
					text = readOnlySpan[0];
					goto IL_0056;
				}
			}
			else
			{
				text = readOnlySpan[0];
				if (!(text == "--scope"))
				{
					goto IL_0056;
				}
				string text2 = readOnlySpan[1];
				if (!flag)
				{
					bool flag3;
					switch (text2)
					{
					case "all":
					case "xml":
					case "txt":
					case "cs":
						flag3 = true;
						break;
					default:
						flag3 = false;
						break;
					}
					if (!flag3)
					{
						return Usage();
					}
					scope = text2 switch
					{
						"xml" => ProjectSearchScope.Xml, 
						"txt" => ProjectSearchScope.Localization, 
						"cs" => ProjectSearchScope.Code, 
						_ => ProjectSearchScope.All, 
					};
					flag = true;
					options = options.Slice(2);
					continue;
				}
			}
			goto IL_0115;
			IL_0115:
			return Usage();
			IL_0056:
			if (!(text == "--case-sensitive") || flag2)
			{
				goto IL_0115;
			}
			flag2 = true;
			options = options.Slice(1);
		}
		if (string.IsNullOrWhiteSpace(keyword) || keyword.Length > 512 || keyword.IndexOfAny(new char[2] { '\r', '\n' }) >= 0)
		{
			return Usage();
		}
		Console.WriteLine(JsonSerializer.Serialize(ProjectSearchService.SearchAsync(service.Open(folder), new ProjectSearchQuery(keyword, scope, flag2)).GetAwaiter().GetResult(), Json));
		return 0;
	}
}
