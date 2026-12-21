namespace RuinaModStudio.Services;

internal sealed record ProjectSearchHit(string RelativePath, int Line, int Column, string Before, string Match, string After)
{
	public string Location => $"第 {Line} 行 · 第 {Column} 列";
}
