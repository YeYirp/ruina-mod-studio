namespace RuinaModStudio.Services;

internal sealed record SymbolHit(string File, int Offset, int Length, int Line, string Text, bool Definition)
{
	public override string ToString()
	{
		return $"{(Definition ? "定义" : "引用")}    {File}  ·  {Line}    {Text}";
	}
}
