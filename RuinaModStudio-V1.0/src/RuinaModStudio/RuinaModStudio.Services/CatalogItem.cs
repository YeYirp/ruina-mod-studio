using System;

namespace RuinaModStudio.Services;

internal sealed record CatalogItem(string Kind, string Id, string Name, string Summary, string Source, string Xml, string Origin = "")
{
	public override string ToString()
	{
		return ((Origin.Length > 0) ? (Origin + "  /  ") : "") + $"{Kind}   ·   {Id}   {Name}";
	}

	public bool Matches(string term)
	{
		if (!string.IsNullOrEmpty(term) && !Origin.Contains(term, StringComparison.OrdinalIgnoreCase) && !Name.Contains(term, StringComparison.OrdinalIgnoreCase) && !Id.Contains(term, StringComparison.OrdinalIgnoreCase) && !Summary.Contains(term, StringComparison.OrdinalIgnoreCase) && !Source.Contains(term, StringComparison.OrdinalIgnoreCase))
		{
			return Xml.Contains(term, StringComparison.OrdinalIgnoreCase);
		}
		return true;
	}
}
