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
	internal static Action<byte[]> PrepareRuleBuild(ModProject project, string? saved)
	{
		string source = RuleFile(project);
		string name = RuleAssemblyName(project);
		string dll = ProjectPath(project, "Assemblies", name);
		string stamp = RuleStamp(project);
		string manifest = ProjectPath(project, "StageModInfo.xml");
		byte[] oldDll = Fingerprint(dll);
		byte[] oldStamp = Fingerprint(stamp);
		byte[] oldManifest = Fingerprint(manifest);
		byte[] rules = Fingerprint(source);
		if (rules == null || saved == null || File.ReadAllText(source) != saved || oldManifest == null || new ModProjectService().Open(project.RootPath).Id != project.Id)
		{
			throw new IOException("工程或规则已变化，请重新打开后编译。");
		}
		return (byte[] bytes) =>
		{
			if (bytes.Length < 2 || bytes[0] != 77 || bytes[1] != 90)
			{
				throw new InvalidDataException("规则编译输出无效。");
			}
			if (source != RuleFile(project) || RuleAssemblyName(project) != name)
			{
				throw new IOException("工程已切换。");
			}
			EditBatch editBatch = new EditBatch(new ModProjectService
			{
				CreateBackups = false
			}, project, "编译可视化规则");
			editBatch.RequireSameAsset(source, rules);
			editBatch.RequireSameAsset(manifest, oldManifest);
			editBatch.BuildOutput(dll, oldDll, bytes);
			string s = Convert.ToHexString(rules) + " " + Convert.ToHexString(SHA256.HashData(bytes));
			editBatch.BuildOutput(stamp, oldStamp, Encoding.ASCII.GetBytes(s));
			if (oldDll != null)
			{
				string path = Path.Combine(PortableLayout.Backups, "Rules", Guid.NewGuid().ToString("N"), name);
				FileStream input = File.OpenRead(dll);
				try
				{
					if (!oldDll.SequenceEqual(SHA256.HashData(input)))
					{
						throw new IOException("规则 DLL 已被修改。");
					}
					input.Position = 0L;
					UserDataFile.Write(path, (Stream output) =>
					{
						input.CopyTo(output);
					}, overwrite: false);
				}
				finally
				{
					if (input != null)
					{
						((IDisposable)input).Dispose();
					}
				}
			}
			editBatch.Commit();
		};
		static byte[]? Fingerprint(string path)
		{
			if (!File.Exists(path))
			{
				return null;
			}
			return Convert.FromHexString(AssetDigest(path));
		}
	}

	private static string? RelinkRuleCards(ModProject project, EditBatch batch, Dictionary<string, string> mapping)
	{
		string path = RuleFile(project);
		if (!File.Exists(path))
		{
			batch.ExpectAbsent(path);
			return null;
		}
		List<VisualRule> list = ReadRules(project, out string text);
		if (text == null)
		{
			throw new IOException("规则文件已变化，请重新预览。");
		}
		JsonArray jsonArray = JsonNode.Parse(text)?.AsArray() ?? throw new InvalidDataException("规则文件为空。");
		int edits = 0;
		List<string> list2 = new List<string>();
		for (int i = 0; i < list.Count; i++)
		{
			if (!string.IsNullOrWhiteSpace(list[i].Flow))
			{
				JsonArray jsonArray2 = JsonNode.Parse(list[i].Flow).AsArray();
				int num = edits;
				Visit(jsonArray2);
				if (num != edits)
				{
					list2.Add(list[i].Script);
					jsonArray[i]["Flow"] = jsonArray2.ToJsonString();
				}
			}
		}
		if (edits == 0)
		{
			batch.ExpectText(path, text);
			return null;
		}
		string text2 = jsonArray.ToJsonString(new JsonSerializerOptions
		{
			WriteIndented = true
		});
		ValidateRules(JsonSerializer.Deserialize<List<VisualRule>>(text2));
		batch.Text(path, text2, text, new UTF8Encoding(encoderShouldEmitUTF8Identifier: false));
		return $"将同步 {edits} 处临时牌组或个人 E.G.O 引用，涉及 {string.Join("、", list2)}。请在交付前重新编译全部规则。";
		void Visit(JsonArray nodes)
		{
			foreach (JsonNode node in nodes)
			{
				JsonObject jsonObject = node.AsObject();
				int num2 = jsonObject["Op"]?.GetValue<int>() ?? 0;
				if ((num2 == 29 || num2 == 35) ? true : false)
				{
					string[] array = jsonObject["Arg"].GetValue<string>().Split(',');
					int num3 = edits;
					for (int j = 0; j < array.Length; j++)
					{
						string text3 = array[j].Trim();
						int num4 = text3.LastIndexOf(':');
						if (num4 >= 1 && !(text3.Substring(0, num4) != project.Id) && int.TryParse(text3.Substring(num4 + 1), out var result) && mapping.TryGetValue(result.ToString(), out string value))
						{
							array[j] = project.Id + ":" + value;
							edits++;
						}
					}
					if (edits != num3)
					{
						jsonObject["Arg"] = string.Join(",", array);
					}
				}
				if (jsonObject["Yes"] is JsonArray nodes2)
				{
					Visit(nodes2);
				}
				if (jsonObject["No"] is JsonArray nodes3)
				{
					Visit(nodes3);
				}
			}
		}
	}
}
