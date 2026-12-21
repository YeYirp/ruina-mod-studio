using System.Collections.Generic;
using System.Linq;
using System.Xml.Linq;

namespace RuinaModStudio.Services;

internal sealed class RecordGraph
{
	internal readonly Dictionary<RecordKey, (string Name, XElement Data)> Rows = new Dictionary<RecordKey, (string, XElement)>();

	internal readonly List<(RecordKey From, RecordKey To, string Field, XElement? Node)> Links = new List<(RecordKey, RecordKey, string, XElement)>();

	internal string Describe(RecordKey key)
	{
		if (Rows.TryGetValue(key, out (string, XElement) value))
		{
			return $"{key}   {value.Item1}";
		}
		return $"{key}   ·   本工程未找到";
	}

	internal IEnumerable<(RecordKey Key, string Text)> Related(RecordKey key)
	{
		foreach (IGrouping<(RecordKey, RecordKey, string), (RecordKey, RecordKey, string, XElement)> item in from e in Links
			where e.From == key || e.To == key
			group e by (From: e.From, To: e.To, Field: e.Field))
		{
			bool flag = item.Key.Item1 == key;
			RecordKey recordKey = (flag ? item.Key.Item2 : item.Key.Item1);
			yield return (Key: recordKey, Text: $"{(flag ? "引用" : "来自")}   ·   {Describe(recordKey)}   /   {item.Key.Item3}" + ((item.Count() > 1) ? $" × {item.Count()}" : ""));
		}
	}

	internal IEnumerable<string> Impact(RecordKey key)
	{
		return from e in Links
			where e.To == key && e.From != key
			group e by e.From into g
			select $"{Describe(g.Key)}  × {g.Count()}";
	}

	internal IEnumerable<(RecordKey Key, string Text)> Tree(RecordKey start)
	{
		HashSet<RecordKey> visited = new HashSet<RecordKey>();
		return Visit(start, 0);
		IEnumerable<(RecordKey, string)> Visit(RecordKey key, int depth)
		{
			if (depth <= 8 && visited.Add(key))
			{
				foreach (IGrouping<(RecordKey, string), (RecordKey, RecordKey, string, XElement)> item in from e in Links
					where e.From == key
					group e by (To: e.To, Field: e.Field))
				{
					RecordKey next = item.Key.Item1;
					yield return (next, new string(' ', depth * 5) + "↳ " + Describe(next) + "  ·  " + item.Key.Item2 + ((item.Count() > 1) ? $" × {item.Count()}" : ""));
					foreach (var item2 in Visit(next, depth + 1))
					{
						yield return item2;
					}
				}
			}
		}
	}
}
