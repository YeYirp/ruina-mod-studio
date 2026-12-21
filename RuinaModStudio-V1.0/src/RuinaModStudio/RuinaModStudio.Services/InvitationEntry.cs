using System.Xml.Linq;

namespace RuinaModStudio.Services;

internal sealed record InvitationEntry(string Path, XElement Data, string? LocalPath, XElement? Local, bool Ambiguous = false)
{
	public string Name => Local?.Element("Name")?.Value ?? Local?.Value ?? Data.Element("Name")?.Value ?? Data.Element("BookName")?.Value ?? "";
}
