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
	private static LocalAssembly MetadataOnly(string file, string relative)
	{
		using FileStream fileStream = File.OpenRead(file);
		if (fileStream.Length > 134217728)
		{
			throw new InvalidDataException("单个 DLL 超过 128 MiB。");
		}
		using PEReader pEReader = new PEReader(fileStream, PEStreamOptions.LeaveOpen);
		if (!pEReader.HasMetadata)
		{
			throw new BadImageFormatException("没有托管元数据。");
		}
		MetadataReader md = pEReader.GetMetadataReader();
		if (!md.IsAssembly || md.AssemblyReferences.Count > 2048)
		{
			throw new BadImageFormatException("无效的程序集或引用过多。");
		}
		AssemblyDefinition assemblyDefinition = md.GetAssemblyDefinition();
		(string, Version)[] references = md.AssemblyReferences.Select((AssemblyReferenceHandle handle) =>
		{
			AssemblyReference assemblyReference = md.GetAssemblyReference(handle);
			return (md.GetString(assemblyReference.Name), Version: assemblyReference.Version);
		}).ToArray();
		string name = md.GetString(assemblyDefinition.Name);
		fileStream.Position = 0L;
		return new LocalAssembly(relative, name, assemblyDefinition.Version, Convert.ToHexString(SHA256.HashData(fileStream)), references);
	}

	internal static LocalMod[] Survey(IEnumerable<string> roots, CancellationToken token = default(CancellationToken))
	{
		Dictionary<string, LocalMod> found = new Dictionary<string, LocalMod>(StringComparer.OrdinalIgnoreCase);
		foreach (string root in roots)
		{
			string text = Path.TrimEndingDirectorySeparator(Path.GetFullPath(root));
			CheckArchiveDirectories(text);
			if (File.Exists(Path.Combine(text, "StageModInfo.xml")))
			{
				Add(text);
				continue;
			}
			foreach (string item in Directory.EnumerateDirectories(text))
			{
				Add(item);
			}
		}
		LocalMod[] array = found.Values.ToArray();
		ILookup<string, LocalMod> lookup = array.Where((LocalMod row) => row.Id.Length > 0).ToLookup((LocalMod row) => row.Id, StringComparer.OrdinalIgnoreCase);
		ILookup<string, LocalAssembly> lookup2 = array.SelectMany((LocalMod row) => row.Assemblies).ToLookup((LocalAssembly assembly) => assembly.Name, StringComparer.OrdinalIgnoreCase);
		LocalMod[] array2 = array;
		foreach (LocalMod localMod in array2)
		{
			token.ThrowIfCancellationRequested();
			if (lookup[localMod.Id].Skip(1).Any())
			{
				localMod.Warnings.Add("同一 Workshop/ID 出现多次，请核对副本及清单格式。" + string.Join("、", lookup[localMod.Id].Select((LocalMod x) => x.Title + " " + x.Format)));
			}
			string[] required = localMod.Required;
			foreach (string text2 in required)
			{
				if (!lookup.Contains(text2))
				{
					localMod.Warnings.Add("选定范围未找到依赖 ID " + text2 + "，请核对依赖所在目录。");
				}
			}
			foreach (LocalAssembly dll in localMod.Assemblies)
			{
				IEnumerable<LocalAssembly> source = lookup2[dll.Name];
				if (source.Any((LocalAssembly x) => x.Digest != dll.Digest))
				{
					localMod.Warnings.Add(dll.File + " 存在同名不同内容的程序集 " + dll.Name + "，请核对版本 " + string.Join("、", source.Select((LocalAssembly d) => d.Version).Distinct()));
				}
				(string, Version)[] references = dll.References;
				for (int num2 = 0; num2 < references.Length; num2++)
				{
					(string Name, Version Version) reference = references[num2];
					if (lookup2.Contains(reference.Name))
					{
						if (!lookup2[reference.Name].Any((LocalAssembly x) => x.Version == reference.Version))
						{
							localMod.Warnings.Add($"{dll.File} 引用 {reference.Name} {reference.Version}，所选目录仅见 " + string.Join("、", lookup2[reference.Name].Select((LocalAssembly x) => x.Version).Distinct()) + "，请核对兼容性。");
						}
					}
					else if (!IsGameOrRuntime(reference.Name))
					{
						localMod.Warnings.Add($"{dll.File} 引用 {reference.Name} {reference.Version}，请核对其他 MOD 或游戏是否提供它。");
					}
				}
			}
		}
		return (from x in array
			orderby x.Warnings.Count descending, x.Title
			select x).ToArray();
		void Add(string root)
		{
			token.ThrowIfCancellationRequested();
			if (!found.ContainsKey(root) && !IsLink(root))
			{
				string text3 = Path.Combine(root, "StageModInfo.xml");
				if (File.Exists(text3) && !IsLink(text3))
				{
					if (found.Count >= 2000)
					{
						throw new InvalidDataException("一次最多比较 2000 个 MOD，请分组选择。");
					}
					LocalMod localMod2 = new LocalMod
					{
						Folder = root,
						Title = Path.GetFileName(root)
					};
					found.Add(root, localMod2);
					try
					{
						using XmlReader reader = XmlReader.Create(text3, new XmlReaderSettings
						{
							DtdProcessing = DtdProcessing.Prohibit,
							MaxCharactersInDocument = 4194304L,
							XmlResolver = null
						});
						XElement xElement = XElement.Load(reader);
						XElement xElement2 = xElement.Element("Workshop");
						localMod2.Title = xElement2?.Element("Title")?.Value.Trim() ?? localMod2.Title;
						localMod2.Id = xElement2?.Element("ID")?.Value.Trim() ?? "";
						localMod2.Format = xElement.Element("Version")?.Value.Trim() ?? "未声明";
						if (localMod2.Id.Length == 0)
						{
							localMod2.Warnings.Add("清单缺少 Workshop/ID，请在副本中核对项目资料。");
						}
						localMod2.Required = (from x in xElement.Descendants().Where((XElement x) =>
							{
								switch (x.Name.LocalName)
								{
								case "Dependency":
								case "RequiredMod":
								case "DependMod":
									return true;
								default:
									return false;
								}
							})
							select (x.Attribute("ID")?.Value ?? x.Element("ID")?.Value ?? ((!x.HasElements) ? x.Value : "")).Trim() into x
							where x.Length > 0
							select x).Distinct(StringComparer.OrdinalIgnoreCase).ToArray();
						localMod2.Extensions.AddRange((from x in xElement.Elements()
							select x.Name.LocalName).Where((string x) =>
						{
							bool flag;
							switch (x)
							{
							case "Workshop":
							case "Version":
							case "InvitationFile":
								flag = true;
								break;
							default:
								flag = false;
								break;
							}
							return !flag;
						}).Distinct().Take(32));
					}
					catch (Exception ex) when ((ex is IOException || ex is XmlException || ex is UnauthorizedAccessException) ? true : false)
					{
						localMod2.Warnings.Add("请核对 StageModInfo.xml。" + ex.Message);
					}
					try
					{
						foreach (string item2 in EnumerateProjectFiles(root))
						{
							token.ThrowIfCancellationRequested();
							localMod2.Bytes += new FileInfo(item2).Length;
							string text4 = Path.GetRelativePath(root, item2).Replace('\\', '/');
							if (text4.EndsWith(".dll", StringComparison.OrdinalIgnoreCase) && text4.StartsWith("Assemblies/", StringComparison.OrdinalIgnoreCase))
							{
								try
								{
									LocalAssembly localAssembly = MetadataOnly(item2, text4);
									localMod2.Assemblies.Add(localAssembly);
									foreach (string item3 in localAssembly.References.Select(((string Name, Version Version) x) => x.Name).Append(localAssembly.Name))
									{
										if ((item3.Contains("BaseMod", StringComparison.OrdinalIgnoreCase) || item3.Contains("Harmony", StringComparison.OrdinalIgnoreCase)) && !localMod2.Extensions.Contains(item3))
										{
											localMod2.Extensions.Add(item3);
										}
									}
								}
								catch (Exception ex2) when ((ex2 is IOException || ex2 is InvalidDataException || ex2 is BadImageFormatException || ex2 is UnauthorizedAccessException || ex2 is ArgumentException || ex2 is InvalidOperationException) ? true : false)
								{
									localMod2.Warnings.Add(text4 + " 元数据读取失败，可能属于原生 DLL 或已损坏，请核对来源。" + ex2.Message);
								}
							}
						}
					}
					catch (Exception ex3) when ((ex3 is IOException || ex3 is UnauthorizedAccessException) ? true : false)
					{
						localMod2.Warnings.Add("部分文件未读取，请检查访问权限。" + ex3.Message);
					}
				}
			}
		}
	}

	private static bool IsGameOrRuntime(string name)
	{
		bool flag;
		switch (name)
		{
		case "mscorlib":
		case "netstandard":
		case "System":
		case "Assembly-CSharp":
		case "Assembly-CSharp-firstpass":
		case "Mono.Security":
			flag = true;
			break;
		default:
			flag = false;
			break;
		}
		if (!flag && !name.StartsWith("System."))
		{
			return name.StartsWith("UnityEngine");
		}
		return true;
	}

	internal IReadOnlyList<ValidationFinding> ReviewDelivery(ModProject mod)
	{
		List<ValidationFinding> findings = Inspect(mod).ToList();
		try
		{
			ReviewResourceLinks(mod, findings);
		}
		catch (Exception ex) when ((ex is IOException || ex is InvalidDataException || ex is UnauthorizedAccessException || ex is XmlException || ex is JsonException) ? true : false)
		{
			findings.Add(new ValidationFinding("warning", "未能完整核对资源引用。" + ex.Message));
		}
		try
		{
			ArchiveIndex index = new ArchiveIndex();
			CheckArchiveDirectories(mod.RootPath);
			WalkArchive(mod.RootPath, backup: false, index, (string _, FileInfo? _) =>
			{
			});
			CheckArchiveReferences(mod, index);
		}
		catch (Exception ex2) when ((ex2 is IOException || ex2 is InvalidDataException || ex2 is UnauthorizedAccessException || ex2 is XmlException) ? true : false)
		{
			findings.Add(new ValidationFinding("error", "发布结构检查失败，请核对清单路径和打包排除项。" + ex2.Message, "StageModInfo.xml"));
		}
		try
		{
			if (File.Exists(ProjectPath(mod, "StageModInfo.xml")))
			{
				LocalMod[] array = Survey(new _003C_003Ez__ReadOnlySingleElementList<string>(mod.RootPath));
				for (int num = 0; num < array.Length; num++)
				{
					foreach (string warning in array[num].Warnings)
					{
						Warn(warning);
					}
				}
			}
		}
		catch (Exception ex3) when ((ex3 is IOException || ex3 is InvalidDataException || ex3 is UnauthorizedAccessException) ? true : false)
		{
			Warn("请检查目录权限。" + ex3.Message);
		}
		try
		{
			string[] array2 = SourceWorkspace.ProjectReferences(mod);
			foreach (string path in array2)
			{
				if (!File.Exists(path))
				{
					Warn("编译引用 " + Path.GetFileName(path) + " 在 Assemblies 中不存在。请核对源码工作区的引用列表。", "Code/StudioReferences.txt");
				}
			}
		}
		catch (Exception ex4) when ((ex4 is IOException || ex4 is InvalidDataException || ex4 is UnauthorizedAccessException) ? true : false)
		{
			Warn("请核对编译引用配置。" + ex4.Message, "Code/StudioReferences.txt");
		}
		try
		{
			string path2 = ProjectPath(mod, "LocalizeManager");
			if (Directory.Exists(path2))
			{
				foreach (string item in from x in Directory.EnumerateDirectories(path2)
					where !IsLink(x)
					select x)
				{
					string fileName = Path.GetFileName(item);
					if (fileName.Equals(mod.DefaultLanguage, StringComparison.OrdinalIgnoreCase))
					{
						continue;
					}
					try
					{
						ModProject target = TranslationTarget(mod, fileName);
						List<TranslationCell> list = (from x in TranslationCells(mod, target, (string file) => XElement.Load(file, LoadOptions.PreserveWhitespace))
							where !string.IsNullOrWhiteSpace(x.Source) && string.IsNullOrWhiteSpace(x.Previous)
							select x).ToList();
						TranslationCell translationCell = list.FirstOrDefault();
						if ((object)translationCell != null)
						{
							Warn($"{fileName} 有 {list.Count} 个翻译字段缺失，例如 {translationCell.Type.Category} {translationCell.Id} {translationCell.Label}。请在翻译表核对。", "StageModLocalizeInfo.xml");
						}
					}
					catch (Exception ex5) when ((ex5 is IOException || ex5 is InvalidDataException || ex5 is XmlException || ex5 is UnauthorizedAccessException) ? true : false)
					{
						Warn(fileName + " 翻译未核对，请检查路径或语言代码。" + ex5.Message, "StageModLocalizeInfo.xml");
					}
				}
			}
		}
		catch (Exception ex6) when ((ex6 is IOException || ex6 is InvalidDataException || ex6 is UnauthorizedAccessException) ? true : false)
		{
			Warn("请检查本地化目录。" + ex6.Message);
		}
		return findings.OrderByDescending((ValidationFinding x) => x.IsBlocking).ToArray();
		void Warn(string message, string file = "StageModInfo.xml")
		{
			findings.Add(new ValidationFinding("warning", message, file));
		}
	}
}
