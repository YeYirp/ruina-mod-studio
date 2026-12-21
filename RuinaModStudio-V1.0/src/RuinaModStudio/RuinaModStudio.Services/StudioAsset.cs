using System.Collections.Generic;
using System.IO;

namespace RuinaModStudio.Services;

internal sealed record StudioAsset(string Relative, string Hash, long Size, bool Shared)
{
	internal AssetTag Tag { get; set; } = new AssetTag();

	internal bool Audio
	{
		get
		{
			switch (Path.GetExtension(Relative).ToLowerInvariant())
			{
			case ".wav":
			case ".mp3":
			case ".ogg":
				return true;
			default:
				return false;
			}
		}
	}

	internal bool Duplicate { get; set; }

	internal List<string> Uses { get; } = new List<string>();

	public override string ToString()
	{
		return (Tag.Star ? "★ " : "") + (Shared ? "库   " : "工程  ") + Relative.Substring(9) + (Shared ? "" : $"   ·  {Uses.Count} 引用") + (Duplicate ? "   ·  重复" : "") + ((Tag.Tags == "") ? "" : ("    " + Tag.Tags));
	}
}
