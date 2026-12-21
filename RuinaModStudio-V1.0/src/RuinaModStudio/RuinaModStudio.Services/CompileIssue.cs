using System.IO;

namespace RuinaModStudio.Services;

internal sealed record CompileIssue(string File, int Line, int Column, string Detail, bool Error)
{
	public override string ToString()
	{
		return $"{(Error ? "错误" : "警告")}   {Path.GetFileName(File)}  ({Line}, {Column})   {Detail}";
	}
}
