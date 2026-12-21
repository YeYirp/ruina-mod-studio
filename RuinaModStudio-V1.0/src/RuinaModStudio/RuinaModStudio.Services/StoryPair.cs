using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Xml.Linq;

namespace RuinaModStudio.Services;

internal sealed record StoryPair(string Name, string TextPath, string EffectPath, XElement? BaseText, XElement? BaseEffect)
{
	internal sealed record Frame(string Label, string Stage, string Actors, string Content, string Audio, string Background, string Music, string Filter);

	internal string? TranslationLanguage { get; init; }

	public XElement Text { get; } = (BaseText == null) ? new XElement("ScenarioRoot", new XElement("Chapter", new XAttribute("ID", 1), new XElement("Title", "")), new XElement("Group", new XElement("GroupName", ""), new XElement("Episode", new XElement("EpisodeName", ""), new XElement("Place", new XElement("PlaceName", ""))))) : new XElement(BaseText);

	public XElement Effect { get; } = (BaseEffect == null) ? new XElement("SceneEffect") : new XElement(BaseEffect);

	private XElement? initialLine;

	public IEnumerable<XElement> Lines => Text.Descendants("Dialog");

	internal XElement? EmptyFirstLine
	{
		get
		{
			XElement xElement = initialLine;
			if (xElement == null || BaseText != null || BaseEffect != null || Effect.Nodes().Any() || !Lines.SequenceEqual(new _003C_003Ez__ReadOnlySingleElementList<XElement>(xElement)) || !(Id(xElement) == "0") || xElement.Attributes().Count() != 2 || !((string?)xElement.Attribute("Model") == "") || xElement.Nodes().Count() != 4 || !(from x in xElement.Elements()
				select x.Name.LocalName).SequenceEqual(new _003C_003Ez__ReadOnlyArray<string>(new string[4] { "Teller", "Title", "VoiceFile", "Content" })) || !xElement.Elements().All((XElement x) => !x.HasAttributes && !x.Nodes().Any()))
			{
				return null;
			}
			return xElement;
		}
	}

	public bool Dirty
	{
		get
		{
			if (XNode.DeepEquals(Text, BaseText))
			{
				if (BaseEffect != null || Effect.HasElements)
				{
					return !XNode.DeepEquals(Effect, BaseEffect);
				}
				return false;
			}
			return true;
		}
	}

	public static string Id(XElement node)
	{
		return ((string?)node.Attribute("ID")) ?? "";
	}

	public bool Ambiguous(XElement line)
	{
		return Lines.Count((XElement x) => Id(x) == Id(line)) > 1;
	}

	public XElement? Event(XElement line)
	{
		if (!Ambiguous(line))
		{
			return Effect.Elements("Dialogue").SingleOrDefault((XElement x) => Id(x) == Id(line));
		}
		return null;
	}

	public XElement EnsureEvent(XElement line)
	{
		if (Ambiguous(line))
		{
			throw new InvalidOperationException("跨场景重复的编号无法唯一定位演出。");
		}
		XElement xElement = Event(line);
		if (xElement != null)
		{
			return xElement;
		}
		int n = int.Parse(Id(line));
		XElement xElement2 = Effect.Elements("Dialogue").FirstOrDefault((XElement x) => int.Parse(Id(x)) > n);
		XElement xElement3 = new XElement("Dialogue", new XAttribute("ID", n));
		if (xElement2 != null)
		{
			xElement2.AddBeforeSelf(xElement3);
		}
		else
		{
			XElement xElement4 = Effect.Element("CG");
			if (xElement4 != null)
			{
				xElement4.AddBeforeSelf(xElement3);
			}
			else
			{
				Effect.Add(xElement3);
			}
		}
		return xElement3;
	}

	internal void StartDraft()
	{
		initialLine = Append();
	}

	public XElement Append(string speaker = "", string words = "")
	{
		int num = checked((from n in Lines.Concat(Effect.Elements("Dialogue"))
			select int.Parse(Id(n))).DefaultIfEmpty(-1).Max() + 1);
		XElement xElement = new XElement("Dialog", new XAttribute("ID", num), new XAttribute("Model", ""), new XElement("Teller", speaker), new XElement("Title", ""), new XElement("VoiceFile", ""), new XElement("Content", words));
		(Text.Descendants("Place").LastOrDefault() ?? throw new InvalidDataException("未找到可追加对白的 Place 节点。")).Add(xElement);
		return xElement;
	}

	public void Swap(XElement a, XElement b)
	{
		if (Ambiguous(a) || Ambiguous(b))
		{
			throw new InvalidOperationException("跨场景重复编号暂不支持移动。");
		}
		if (a.Parent != b.Parent)
		{
			throw new InvalidOperationException("只能在同一场景内调整顺序。");
		}
		XElement xElement = Event(a);
		XElement xElement2 = Event(b);
		XElement xElement3 = new XElement(a);
		XElement xElement4 = new XElement(b);
		xElement3.SetAttributeValue("ID", Id(b));
		xElement4.SetAttributeValue("ID", Id(a));
		xElement?.SetAttributeValue("ID", Id(b));
		xElement2?.SetAttributeValue("ID", Id(a));
		if (xElement != null && xElement2 != null)
		{
			XElement content = new XElement(xElement);
			xElement.ReplaceWith(new XElement(xElement2));
			xElement2.ReplaceWith(content);
		}
		a.ReplaceWith(xElement4);
		b.ReplaceWith(xElement3);
	}

	internal IEnumerable<Frame> Timeline()
	{
		Dictionary<string, int> groups = Lines.GroupBy(Id).ToDictionary((IGrouping<string, XElement> g) => g.Key, (IGrouping<string, XElement> g) => g.Count());
		Dictionary<string, XElement> effects = Effect.Elements("Dialogue").ToDictionary(Id);
		string bg = "";
		string filter = "";
		string music = "";
		string actors = "";
		XElement place = null;
		foreach (XElement line in Lines)
		{
			if (place != line.Parent)
			{
				bg = filter = music = actors = "";
				place = line.Parent;
			}
			string text2 = Id(line);
			bool flag = groups[text2] > 1;
			XElement fx = (flag ? null : effects.GetValueOrDefault(text2));
			bg = Track("Bg", bg);
			filter = Track("Filter", filter);
			if ((string?)fx?.Element("Bgm")?.Attribute("PrevBgm") == "Off")
			{
				music = "";
			}
			music = Track("Bgm", music);
			XElement xElement = fx?.Element("CharacterList");
			if (xElement != null)
			{
				actors = string.Join("     ", from a in xElement.Elements("Character")
					select $"{a.Attribute("Pos")?.Value}  {a.Attribute("Name")?.Value} · {a.Attribute("Face")?.Value}");
			}
			string value = line.Element("Teller")?.Value ?? "";
			string text3 = line.Element("Content")?.Value ?? "";
			yield return new Frame($"{text2}    {value}    {text3.ReplaceLineEndings(" ")}", flag ? "跨场景同号，本句仅显示对白" : $"背景   {bg}     /     滤镜   {filter}     /     CG   {Effect.Element("CG")?.Attribute("Src")?.Value}", flag ? "" : actors, $"{value}   {line.Element("Title")?.Value}\n{text3}", flag ? "" : $"配乐   {music}    /    音效   {fx?.Element("EffectSound")?.Value}    /    语音   {line.Element("VoiceFile")?.Value}", flag ? "" : bg, flag ? "" : music, flag ? "" : filter);
			string Track(string tag, string before)
			{
				string text4 = (string?)fx?.Element(tag)?.Attribute("Src");
				if ((text4 != null && (text4 == null || text4.Length != 0) && !(text4 == "Continue")) || 1 == 0)
				{
					if (!(text4 == "None"))
					{
						return text4;
					}
					return "";
				}
				return before;
			}
		}
	}

	public void Validate()
	{
		foreach (IEnumerable<XElement> item in (from p in Text.Descendants("Place")
			select p.Elements("Dialog")).Append(Effect.Elements("Dialogue")))
		{
			HashSet<int> hashSet = new HashSet<int>();
			foreach (XElement item2 in item)
			{
				if (!int.TryParse(Id(item2), out var result) || result < 0 || !hashSet.Add(result))
				{
					throw new InvalidDataException("存在重复或无效的剧情 ID " + Id(item2) + "。请先检查文件。");
				}
			}
		}
	}
}
