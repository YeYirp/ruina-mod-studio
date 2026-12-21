namespace RuinaModStudio.Services;

internal sealed record RuleFrame(string Action, string Watch, bool Breakpoint = false)
{
	public override string ToString()
	{
		return (Breakpoint ? "● " : "") + Action + "    ·    " + Watch;
	}
}
