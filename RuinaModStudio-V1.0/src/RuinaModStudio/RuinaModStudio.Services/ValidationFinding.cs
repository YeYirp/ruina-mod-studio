namespace RuinaModStudio.Services;

public sealed record ValidationFinding(string Severity, string Message, string? File = null, int? Line = null)
{
	public bool IsBlocking => Severity != "warning";
}
