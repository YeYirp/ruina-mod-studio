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
	internal async Task<SnapshotView> CompareSnapshot(ModProject project, string zip, string? cache = null)
	{
		string temp = Path.Combine(cache ?? Path.Combine(UserDataFile.StudioDirectory, "Temp"), "restore-" + Guid.NewGuid().ToString("N"));
		await ExtractZipAsync(zip, temp, compareOnly: true);
		try
		{
			if (Open(temp).Id != project.Id)
			{
				throw new InvalidDataException("备份和当前工程的 ID 不一致，请还原为独立副本。");
			}
			List<RestoreFile> files = await Task.Run(() =>
			{
				List<RestoreFile> list = new List<RestoreFile>();
				foreach (V10Features.DiffRow item2 in V10Features.CompareDirectories(project.RootPath, temp))
				{
					V10Features.DiffRow item = item2;
					string dest;
					string input;
					string hash;
					string incoming;
					if (IsAuthoring(item.File))
					{
						RestoreFile restoreFile = CompareParameters(project, new ModProject
						{
							RootPath = temp
						}, item.File);
						if ((object)restoreFile != null)
						{
							list.Add(restoreFile);
						}
					}
					else
					{
						dest = ProjectPath(project, item.File);
						input = ProjectPath(new ModProject
						{
							RootPath = temp
						}, item.File);
						if (!File.Exists(input))
						{
							list.Add(new RestoreFile(item.File, "仅当前工程", null, null));
						}
						else
						{
							bool flag = File.Exists(dest);
							hash = (flag ? Digest(File.OpenRead(dest)) : null);
							incoming = Digest(File.OpenRead(input));
							list.Add(new RestoreFile(item.File, flag ? "内容变化" : "仅快照", item.Detail, Restore));
						}
					}
					void Restore()
					{
						EditBatch editBatch = new EditBatch(this, project, "快照恢复 " + item.File);
						editBatch.Restore(dest, hash, input, incoming);
						editBatch.Commit();
					}
				}
				return list;
			});
			return new SnapshotView(temp, files);
		}
		catch
		{
			if (Directory.Exists(temp))
			{
				Directory.Delete(temp, recursive: true);
			}
			throw;
		}
	}

	private static (string Text, string Effect, string Pattern, string EffectsPattern) StoryPaths(ModProject project)
	{
		string text = ProjectPath(project, "StageModLocalizeInfo.xml");
		XElement info = (File.Exists(text) ? XElement.Load(text).Descendants("StoryInfo").FirstOrDefault() : null);
		return (Text: Folder("TextPath", "Data/StoryText"), Effect: Folder("EffectPath", "Data/StoryEffect"), Pattern: info?.Element("TextFile")?.Value ?? "{1}", EffectsPattern: info?.Element("EffectFile")?.Value ?? "{1}");
		string Folder(string field, string fallback)
		{
			return ProjectPath(project, (info?.Element(field)?.Value ?? fallback).Trim().TrimStart(new char[2] { '\\', '/' }).Replace("{0}", project.DefaultLanguage));
		}
	}

	internal string[] StoryFiles(ModProject project)
	{
		(string, string, string, string) tuple = StoryPaths(project);
		if (!Directory.Exists(tuple.Item1))
		{
			return Array.Empty<string>();
		}
		return (from x in Directory.EnumerateFiles(tuple.Item1, "*.xml")
			select Path.GetFileName(x)).Order().ToArray();
	}

	internal StoryPair OpenStory(ModProject project, string file, bool create = false)
	{
		string text = file.Trim();
		if (!text.EndsWith(".xml", StringComparison.OrdinalIgnoreCase))
		{
			text += ".xml";
		}
		if (text.Length <= 4 || text != Path.GetFileName(text) || InvalidArchiveSegment(text))
		{
			throw new InvalidDataException("请填写不含路径的剧情文件名。");
		}
		(string, string, string, string) tuple = StoryPaths(project);
		string text2 = project.DefaultLanguage + "_";
		string key = (text.StartsWith(text2, StringComparison.OrdinalIgnoreCase) ? text.Substring(text2.Length) : text);
		string text3 = Safe(tuple.Item1, text);
		string text4 = (File.Exists(text3) ? text3 : Safe(tuple.Item1, Expand(tuple.Item3)));
		string translationLanguage = null;
		if (!create && tuple.Item3 == "{0}_{1}" && tuple.Item4 == "{1}" && key == text && File.Exists(text3))
		{
			int num = text.IndexOf('_');
			if (num > 0 && num <= 32 && text.Length - num > 5 && text.Substring(0, num).All((char c) => char.IsAsciiLetterOrDigit(c) || c == '-') && !File.Exists(Safe(tuple.Item2, text)))
			{
				string text5 = text.Substring(num + 1);
				if (File.Exists(Safe(tuple.Item1, text2 + text5)) || (File.Exists(Safe(tuple.Item1, text5)) && File.Exists(Safe(tuple.Item2, text5))))
				{
					translationLanguage = text.Substring(0, num);
					key = text5;
				}
			}
		}
		string text6 = Safe(tuple.Item2, Expand(tuple.Item4));
		if (create && (File.Exists(text4) || File.Exists(text6)))
		{
			throw new IOException("同名对白或演出已存在，请直接打开。");
		}
		if (!create && !File.Exists(text4))
		{
			throw new FileNotFoundException("未找到对白文本。", text4);
		}
		StoryPair storyPair = new StoryPair(key, text4, text6, create ? null : XElement.Load(text4, LoadOptions.PreserveWhitespace), File.Exists(text6) ? XElement.Load(text6, LoadOptions.PreserveWhitespace) : null)
		{
			TranslationLanguage = translationLanguage
		};
		if (storyPair.Text.Name != "ScenarioRoot" || storyPair.Effect.Name != "SceneEffect")
		{
			throw new InvalidDataException("剧情文件根节点不受支持。");
		}
		if (create)
		{
			storyPair.StartDraft();
		}
		storyPair.Validate();
		return storyPair;
		string Expand(string pattern)
		{
			return pattern.Replace("{0}", project.DefaultLanguage).Replace("{1}", key);
		}
		string Safe(string dir, string leaf)
		{
			return ProjectPath(project, Path.GetRelativePath(project.RootPath, dir), leaf);
		}
	}

	internal void SaveStory(ModProject project, StoryPair pair)
	{
		pair.Validate();
		if (pair.TranslationLanguage != null && (((pair.BaseEffect != null || pair.Effect.HasElements) && !XNode.DeepEquals(pair.Effect, pair.BaseEffect)) || pair.BaseText == null || !Structure(pair.BaseText).SequenceEqual(Structure(pair.Text))))
		{
			throw new InvalidDataException("译文共用原文的演出，请在默认语言中调整场景、模型和演出。");
		}
		EditBatch batch = new EditBatch(this, project, "剧情 " + pair.Name);
		Apply(pair.TextPath, pair.BaseText, pair.Text);
		if (pair.BaseEffect != null || pair.Effect.HasElements || pair.BaseText == null)
		{
			Apply(pair.EffectPath, pair.BaseEffect, pair.Effect);
		}
		batch.Commit();
		void Apply(string path, XElement? baseline, XElement draft)
		{
			if (baseline == null && File.Exists(path))
			{
				throw new IOException("磁盘上出现同名文件，请重新加载。");
			}
			XElement xElement = batch.Xml(path, draft.Name.LocalName, (baseline == null) ? ((Func<XElement>)(() => new XElement(draft))) : null);
			if (baseline != null)
			{
				if (!XNode.DeepEquals(xElement, baseline))
				{
					throw new IOException("剧情文件已在外部更改，本次未覆盖。");
				}
				if (!XNode.DeepEquals(xElement, draft))
				{
					object[] content = new XElement(draft).Nodes().ToArray();
					xElement.ReplaceNodes(content);
				}
			}
		}
		static IEnumerable<(string, string, string)> Structure(XElement root)
		{
			return from r in StoryBoard.Rows(root, "")
				select (r.Cells[0], r.Cells[2], r.Cells[9]);
		}
	}

	internal TranslationPlan PreviewStoryTranslations(ModProject project, StoryPair pair, string language, string csv)
	{
		if (pair.TranslationLanguage != null)
		{
			throw new InvalidDataException("请打开默认语言的原文导入译文。");
		}
		if (pair.Dirty)
		{
			throw new InvalidDataException("请先保存对白和演出，再导入译文。");
		}
		string text = CheckLanguage(language);
		string source = project.DefaultLanguage;
		string id = project.Id;
		if (text.Equals(source, StringComparison.OrdinalIgnoreCase))
		{
			throw new InvalidDataException("请选择与工程默认语言不同的目标语言。");
		}
		EditBatch batch = new EditBatch(this, project, "剧情翻译 " + pair.Name + " → " + text);
		batch.Xml(ProjectPath(project, "StageModInfo.xml"));
		batch.Xml(ProjectPath(project, "StageModLocalizeInfo.xml"));
		ModProject disk = Open(project.RootPath);
		if (disk.Id != id || disk.DefaultLanguage != source)
		{
			throw new IOException("工程标识或语言已更改，请重新打开。");
		}
		StoryPair current = OpenStory(project, Path.GetFileName(pair.TextPath));
		XElement original = batch.Xml(current.TextPath, "ScenarioRoot");
		if (current.TranslationLanguage != null || !EditPathComparer.Equals(pair.TextPath, current.TextPath) || pair.Name != current.Name || !XNode.DeepEquals(pair.Text, original) || !XNode.DeepEquals(current.BaseEffect, pair.BaseEffect))
		{
			throw new IOException("剧情已更改，请重新打开。");
		}
		disk.DefaultLanguage = text;
		(string Text, string Effect, string Pattern, string EffectsPattern) paths = StoryPaths(disk);
		string leaf = paths.Pattern.Replace("{0}", text).Replace("{1}", current.Name);
		string name = paths.Pattern.Replace("{0}", source).Replace("{1}", current.Name);
		if (!paths.Pattern.Contains("{1}") || leaf != Path.GetFileName(leaf) || InvalidArchiveSegment(leaf) || !leaf.EndsWith(".xml", StringComparison.OrdinalIgnoreCase) || leaf.Contains('{') || leaf.Contains('}'))
		{
			throw new InvalidDataException("清单中的剧情文件名模板无法唯一定位目标文件。");
		}
		string text2 = FileIn(paths.Text, leaf);
		string sourceRoute = FileIn(StoryPaths(project).Text, name);
		if (EditPathComparer.Equals(text2, current.TextPath) || EditPathComparer.Equals(text2, sourceRoute) || EditPathComparer.Equals(text2, current.EffectPath) || EditPathComparer.Equals(paths.Text, paths.Effect) || (!EditPathComparer.Equals(sourceRoute, current.TextPath) && File.Exists(sourceRoute)))
		{
			throw new InvalidDataException("剧情路径有冲突。请检查语言占位符 {0}、默认语言文件及同名文件。");
		}
		if (paths.Pattern == "{0}_{1}" && paths.EffectsPattern == "{1}" && File.Exists(FileIn(paths.Effect, leaf)))
		{
			throw new InvalidDataException("目标文件已有独立演出，请先核对是否为另一份剧情。");
		}
		if (current.BaseEffect != null)
		{
			if (!XNode.DeepEquals(batch.Xml(current.EffectPath, "SceneEffect"), current.BaseEffect))
			{
				throw new IOException("演出文件已更改，请重新打开。");
			}
		}
		else
		{
			batch.ExpectAbsent(current.EffectPath);
		}
		string relativePath = Path.GetRelativePath(project.RootPath, text2);
		bool flag = File.Exists(text2);
		XElement xElement = batch.Xml(text2, "ScenarioRoot", flag ? null : ((Func<XElement>)(() => new XElement(original))));
		new StoryPair(pair.Name, text2, current.EffectPath, xElement, null).Validate();
		Dictionary<(string, string), (XElement, string[])> dictionary = StoryBoard.Rows(original, source).ToDictionary(((XElement Line, string[] Cells) r) => (r.Cells[0], r.Cells[2]));
		Dictionary<(string, string), (XElement Line, string[] Cells)> targets = StoryBoard.Rows(xElement, text).ToDictionary(((XElement Line, string[] Cells) r) => (r.Cells[0], r.Cells[2]));
		if (dictionary.Count != targets.Count || dictionary.Any((KeyValuePair<(string, string), (XElement Line, string[] Cells)> k) => !targets.TryGetValue(k.Key, out (XElement, string[]) value) || value.Item2[9] != k.Value.Cells[9]))
		{
			throw new InvalidDataException("两种语言的场景、对白编号或模型不对应，请先核对目标文件。");
		}
		string path = TranslationPath(project, csv);
		if (new FileInfo(path).Length > 33554432)
		{
			throw new InvalidDataException("对白表超过 32 MiB。");
		}
		byte[] array = File.ReadAllBytes(path);
		byte[] digest = SHA256.HashData(array);
		string csv2;
		try
		{
			csv2 = TranslationText(new UTF8Encoding(encoderShouldEmitUTF8Identifier: false, throwOnInvalidBytes: true).GetString(array)).TrimStart('\ufeff');
		}
		catch (DecoderFallbackException)
		{
			throw new InvalidDataException("请用 UTF-8 保存对白表。");
		}
		using (IEnumerator<string[]> enumerator = TranslationRows(csv2, 10).GetEnumerator())
		{
			if (!enumerator.MoveNext() || !enumerator.Current.SequenceEqual("场景序号,场景名,ID,语言,说话人,称号,原文,译文,语音,模型".Split(',')))
			{
				throw new InvalidDataException("表头不匹配，请在剧情工作区导出对白翻译表，只填写「译文」列。");
			}
			List<TranslationChange> list = new List<TranslationChange>();
			HashSet<(string, string)> hashSet = new HashSet<(string, string)>();
			int num = 1;
			int num2 = 0;
			int num3 = 0;
			while (enumerator.MoveNext())
			{
				num++;
				string[] current2 = enumerator.Current;
				(string, string) tuple = (current2[0], current2[2]);
				if (!dictionary.TryGetValue(tuple, out (XElement Line, string[] Cells) entry) || !hashSet.Add(tuple) || current2.Where((string v, int i) => i != 7 && v != TranslationText(entry.Cells[i])).Any())
				{
					throw new InvalidDataException($"第 {num} 条记录重复或与当前剧情不符，请检查场景、ID、原文和其他列。");
				}
				if (string.IsNullOrWhiteSpace(current2[7]))
				{
					num2++;
					continue;
				}
				string text3 = XmlConvert.VerifyXmlChars(current2[7]);
				XElement item = targets[tuple].Line;
				if (item.Elements("Content").Skip(1).Any())
				{
					throw new InvalidDataException($"第 {num} 条对白存在多个正文节点，无法安全替换。");
				}
				XElement xElement2 = item.Element("Content");
				if (xElement2 != null && xElement2.Nodes().Any((XNode n) => !(n is XText)))
				{
					throw new InvalidDataException($"第 {num} 条对白含扩展节点，无法安全替换。");
				}
				string text4 = ((!flag) ? "" : (xElement2?.Value ?? ""));
				if (text3 == text4)
				{
					num3++;
					continue;
				}
				item.SetElementValue("Content", text3);
				list.Add(new TranslationChange(num, "场景 " + current2[0], current2[2], "对白", entry.Line.Element("Content")?.Value ?? "", text4, text3, relativePath));
			}
			if (num == 1)
			{
				throw new InvalidDataException("对白表没有数据行。");
			}
			return new TranslationPlan
			{
				SourceLanguage = source,
				TargetLanguage = text,
				Changes = list.AsReadOnly(),
				Empty = num2,
				Unchanged = num3,
				Commit = (ModProject active) =>
				{
					if (active != project || active.Id != id || active.DefaultLanguage != source || pair.Dirty || !EditPathComparer.Equals(active.RootPath, disk.RootPath) || (paths.Pattern == "{0}_{1}" && paths.EffectsPattern == "{1}" && File.Exists(FileIn(paths.Effect, leaf))) || (!EditPathComparer.Equals(sourceRoute, current.TextPath) && File.Exists(sourceRoute)))
					{
						throw new IOException("工程或当前剧情已更改，请重新预览。");
					}
					using FileStream source2 = File.OpenRead(TranslationPath(active, path));
					if (!((ReadOnlySpan<byte>)digest.AsSpan()).SequenceEqual((ReadOnlySpan<byte>)SHA256.HashData(source2)))
					{
						throw new IOException("对白表已被修改，请重新预览。");
					}
					batch.Commit();
				}
			};
		}
		string FileIn(string folder, string text5)
		{
			return ProjectPath(project, Path.GetRelativePath(project.RootPath, folder), text5);
		}
	}
}
