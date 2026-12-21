namespace RuinaModStudio.Services;

internal sealed record LogEvent(string Title, int Line, string Detail, int Count = 1)
{
	public override string ToString()
	{
		return $"× {Count}    第 {Line} 行    {Title}";
	}
}
