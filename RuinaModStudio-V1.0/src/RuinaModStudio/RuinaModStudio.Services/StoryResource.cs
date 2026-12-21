namespace RuinaModStudio.Services;

internal sealed record StoryResource(string Kind, string Key, int Count)
{
	public override string ToString()
	{
		return $"{Kind}   ·   {Key}    × {Count}";
	}

	internal bool Accept(string path)
	{
		string kind = Kind;
		bool flag = ((kind == "背景" || kind == "模型") ? true : false);
		return flag == ArtStore.Picture(path);
	}
}
