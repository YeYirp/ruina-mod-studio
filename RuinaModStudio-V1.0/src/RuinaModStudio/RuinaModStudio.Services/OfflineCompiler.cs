#if LITE
using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Security.Cryptography;
using System.Text;
using RuinaModStudio.Models;

namespace RuinaModStudio.Services;

internal static class OfflineCompiler
{
	public static bool Available => false;

	public static string DllName(ModProject project)
	{
		return "StudioPlugin_" + Convert.ToHexString(SHA256.HashData(Encoding.UTF8.GetBytes(project.Id))).Substring(0, 12) + ".dll";
	}

	public static CompileResult Build(string game, ModProject project)
	{
		return Compile(game, DllName(project), Sources(project), SourceWorkspace.ProjectReferences(project));
	}

	internal static Dictionary<string, string> Sources(ModProject project)
	{
		string text = ModProjectService.ProjectPath(project, "Code");
		if (!Directory.Exists(text))
		{
			throw new IOException("请先在 Code 目录内保存 C# 脚本。");
		}
		Dictionary<string, string> dictionary = new Dictionary<string, string>();
		long num = 0L;
		foreach (string item in (from p in ModProjectService.EnumerateProjectFiles(text)
			where p.EndsWith(".cs", StringComparison.OrdinalIgnoreCase)
			select p).Order())
		{
			num += new FileInfo(item).Length;
			if (num > 16777216 || dictionary.Count >= 512)
			{
				throw new InvalidDataException("源码超过 16 MiB 或 512 个文件，请使用工程编译。");
			}
			dictionary.Add(Path.GetRelativePath(project.RootPath, item), File.ReadAllText(item));
		}
		if (dictionary.Count == 0)
		{
			throw new IOException("Code 目录内没有可编译的 C# 源码。");
		}
		return dictionary;
	}

	public static CompileResult Compile(string game, string dll, Dictionary<string, string> sources, IEnumerable<string>? extra = null)
	{
		throw new NotSupportedException("请使用含离线编译器的便携包。");
	}
}

#else
using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Security.Cryptography;
using System.Text;
using Microsoft.CodeAnalysis;
using Microsoft.CodeAnalysis.CSharp;
using Microsoft.CodeAnalysis.Emit;
using Microsoft.CodeAnalysis.Text;
using RuinaModStudio.Models;

namespace RuinaModStudio.Services;

internal static class OfflineCompiler
{
	internal sealed record Api(string Type, string Label, string Name)
	{
		public override string ToString()
		{
			return Type + "   ·   " + Label;
		}
	}

	public static bool Available => true;

	public static string DllName(ModProject project)
	{
		return "StudioPlugin_" + Convert.ToHexString(SHA256.HashData(Encoding.UTF8.GetBytes(project.Id))).Substring(0, 12) + ".dll";
	}

	public static CompileResult Build(string game, ModProject project)
	{
		return Compile(game, DllName(project), Sources(project), SourceWorkspace.ProjectReferences(project));
	}

	internal static Dictionary<string, string> Sources(ModProject project)
	{
		string text = ModProjectService.ProjectPath(project, "Code");
		if (!Directory.Exists(text))
		{
			throw new IOException("请先在 Code 目录内保存 C# 脚本。");
		}
		Dictionary<string, string> dictionary = new Dictionary<string, string>();
		long num = 0L;
		foreach (string item in (from p in ModProjectService.EnumerateProjectFiles(text)
			where p.EndsWith(".cs", StringComparison.OrdinalIgnoreCase)
			select p).Order())
		{
			num += new FileInfo(item).Length;
			if (num > 16777216 || dictionary.Count >= 512)
			{
				throw new InvalidDataException("源码超过 16 MiB 或 512 个文件，请使用工程编译。");
			}
			dictionary.Add(Path.GetRelativePath(project.RootPath, item), File.ReadAllText(item));
		}
		if (dictionary.Count == 0)
		{
			throw new IOException("Code 目录内没有可编译的 C# 源码。");
		}
		return dictionary;
	}

	internal static MetadataReference[] References(string game, IEnumerable<string>? extra = null)
	{
		string dir = Path.Combine(game, "LibraryOfRuina_Data", "Managed");
		List<string> list = (from name in new string[4] { "mscorlib.dll", "System.Core.dll", "UnityEngine.dll", "Assembly-CSharp.dll" }.Concat(PluginProjectService.CandidateReferences).Distinct()
			select Path.Combine(dir, name)).Where(File.Exists).Concat(extra ?? Array.Empty<string>()).ToList();
		if (!list.Contains(Path.Combine(dir, "Assembly-CSharp.dll")))
		{
			throw new FileNotFoundException("没有找到游戏程序集，请核对安装目录。");
		}
		return ((IEnumerable<string>)list).Select((Func<string, MetadataReference>)((string p) => MetadataReference.CreateFromFile(p))).ToArray();
	}

	public static CompileResult Compile(string game, string dll, Dictionary<string, string> sources, IEnumerable<string>? extra = null)
	{
		MetadataReference[] array = References(game, extra);
		IEnumerable<SyntaxTree> syntaxTrees = sources.Select((KeyValuePair<string, string> p) => CSharpSyntaxTree.ParseText(p.Value, null, p.Key, Encoding.UTF8));
		CSharpCompilation cSharpCompilation = CSharpCompilation.Create(Path.GetFileNameWithoutExtension(dll), syntaxTrees, array, new CSharpCompilationOptions(OutputKind.DynamicallyLinkedLibrary, reportSuppressedDiagnostics: false, null, null, null, null, OptimizationLevel.Release, checkOverflow: false, allowUnsafe: false, null, null, default, null, Platform.AnyCpu, ReportDiagnostic.Default, 4, null, concurrentBuild: false, deterministic: true));
		using MemoryStream memoryStream = new MemoryStream();
		EmitResult emitResult = cSharpCompilation.Emit(memoryStream);
		return new CompileResult(Issues: emitResult.Diagnostics.Where((Diagnostic x) => x.Severity >= DiagnosticSeverity.Warning).Select((Diagnostic d) =>
		{
			FileLinePositionSpan lineSpan = d.Location.GetLineSpan();
			LinePosition startLinePosition = lineSpan.StartLinePosition;
			return new CompileIssue(lineSpan.Path ?? "", startLinePosition.Line + 1, startLinePosition.Character + 1, d.Id + "  " + d.GetMessage(), d.Severity == DiagnosticSeverity.Error);
		}).ToArray(), Library: emitResult.Success ? memoryStream.ToArray() : null, References: array.Select((MetadataReference r) => Path.GetFileName(r.Display) ?? "").ToArray());
	}

	public static string Format(string source)
	{
		SyntaxNode root = CSharpSyntaxTree.ParseText(source).GetRoot();
		if (root.ContainsDiagnostics)
		{
			throw new InvalidDataException("请先解决语法问题再格式化。");
		}
		return root.NormalizeWhitespace("    ", Environment.NewLine).ToFullString();
	}

	public static Api[] Browse(string game)
	{
		MetadataReference[] array = References(game);
		CSharpCompilation cSharpCompilation = CSharpCompilation.Create("Lookup", null, array);
		MetadataReference reference = array.Single((MetadataReference x) => Path.GetFileName(x.Display) == "Assembly-CSharp.dll");
		IAssemblySymbol assemblySymbol = (IAssemblySymbol)cSharpCompilation.GetAssemblyOrModuleSymbol(reference);
		List<Api> rows = new List<Api>();
		Scan(assemblySymbol.GlobalNamespace);
		return rows.ToArray();
		void Scan(INamespaceSymbol ns)
		{
			foreach (INamespaceSymbol namespaceMember in ns.GetNamespaceMembers())
			{
				Scan(namespaceMember);
			}
			foreach (INamedTypeSymbol item in from x in ns.GetTypeMembers()
				where x.DeclaredAccessibility == Accessibility.Public
				select x)
			{
				string type = item.ToDisplayString();
				rows.Add(new Api(type, "类型", item.Name));
				foreach (ISymbol member in item.GetMembers())
				{
					Accessibility declaredAccessibility = member.DeclaredAccessibility;
					bool flag = ((declaredAccessibility == Accessibility.Protected || (uint)(declaredAccessibility - 5) <= 1u) ? true : false);
					if (flag && !member.IsImplicitlyDeclared && !(member is IMethodSymbol { MethodKind: not MethodKind.Ordinary }) && ((member is IMethodSymbol || member is IFieldSymbol || member is IPropertySymbol) ? true : false))
					{
						rows.Add(new Api(type, member.ToDisplayString(SymbolDisplayFormat.MinimallyQualifiedFormat), member.Name));
					}
				}
			}
		}
	}
}

#endif
