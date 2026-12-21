using System.IO;
using System.Linq;

namespace RuinaModStudio.Services;

internal sealed record CompileResult(byte[]? Library, CompileIssue[] Issues, string[] References)
{
	public byte[] Success()
	{
		return Library ?? throw new InvalidDataException(string.Join("\n", Issues.Where((CompileIssue x) => x.Error).Take(16)));
	}
}
