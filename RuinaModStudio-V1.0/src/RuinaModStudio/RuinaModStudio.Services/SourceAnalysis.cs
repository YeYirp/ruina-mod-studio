using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Text;
using Microsoft.CodeAnalysis;
using Microsoft.CodeAnalysis.CSharp;
using Microsoft.CodeAnalysis.CSharp.Syntax;
using Microsoft.CodeAnalysis.Text;
using RuinaModStudio.Models;

namespace RuinaModStudio.Services;

internal sealed class SourceAnalysis
{
	private readonly CSharpCompilation compilation;

	private readonly ISymbol symbol;

	internal string Description => symbol.ToDisplayString(SymbolDisplayFormat.CSharpErrorMessageFormat);

	internal List<SymbolHit> Hits { get; } = new List<SymbolHit>();

	internal bool CanRename
	{
		get
		{
			bool flag = Enumerable.Count(Hits, (SymbolHit h) => h.Definition) == 1;
			bool flag2;
			if (flag)
			{
				ISymbol symbol = this.symbol;
				if (symbol is ILocalSymbol || symbol is IParameterSymbol)
				{
					goto IL_0090;
				}
				if (symbol is IFieldSymbol)
				{
					if (symbol.DeclaredAccessibility == Accessibility.Private)
					{
						goto IL_0090;
					}
				}
				else if (symbol is IMethodSymbol { MethodKind: MethodKind.Ordinary } methodSymbol && symbol.DeclaredAccessibility == Accessibility.Private && !symbol.IsOverride && methodSymbol.ExplicitInterfaceImplementations.Length == 0)
				{
					goto IL_0090;
				}
				flag2 = false;
				goto IL_0098;
			}
			goto IL_009b;
			IL_0098:
			flag = flag2;
			goto IL_009b;
			IL_0090:
			flag2 = true;
			goto IL_0098;
			IL_009b:
			return flag;
		}
	}

	private static ISymbol? Bind(SemanticModel model, SyntaxToken token)
	{
		if (token.Parent is SimpleNameSyntax expression)
		{
			return model.GetSymbolInfo(expression).Symbol?.OriginalDefinition;
		}
		ISymbol declaredSymbol = model.GetDeclaredSymbol(token.Parent);
		if (declaredSymbol == null || !declaredSymbol.Locations.Any((Location l) => l.SourceSpan == token.Span && l.SourceTree == model.SyntaxTree))
		{
			return null;
		}
		return declaredSymbol.OriginalDefinition;
	}

	internal SourceAnalysis(string game, ModProject project, string file, int caret)
	{
		SourceAnalysis sourceAnalysis = this;
		SyntaxTree[] array = (from item in OfflineCompiler.Sources(project)
			select CSharpSyntaxTree.ParseText(item.Value, null, item.Key, Encoding.UTF8)).ToArray();
		compilation = CSharpCompilation.Create("StudioReview", array, OfflineCompiler.References(game, SourceWorkspace.ProjectReferences(project)), new CSharpCompilationOptions(OutputKind.DynamicallyLinkedLibrary, reportSuppressedDiagnostics: false, null, null, null, null, OptimizationLevel.Debug, checkOverflow: false, allowUnsafe: false, null, null, default, null, Platform.AnyCpu, ReportDiagnostic.Default, 4, null, concurrentBuild: false));
		SyntaxTree syntaxTree = array.SingleOrDefault((SyntaxTree t) => t.FilePath.Equals(file, StringComparison.OrdinalIgnoreCase)) ?? throw new InvalidDataException("请打开 Code 目录内的脚本。");
		SyntaxNode root = syntaxTree.GetRoot();
		SyntaxToken token = root.FindToken(Math.Clamp(caret, 0, root.FullSpan.Length));
		if (!token.IsKind(SyntaxKind.IdentifierToken) && caret > 0)
		{
			token = root.FindToken(caret - 1);
		}
		if (!token.IsKind(SyntaxKind.IdentifierToken))
		{
			throw new InvalidDataException("请把光标放在标识符上。");
		}
		symbol = Bind(compilation.GetSemanticModel(syntaxTree), token) ?? throw new InvalidDataException("无法确定符号，请先检查编译诊断。");
		SyntaxTree[] array2 = array;
		foreach (SyntaxTree source in array2)
		{
			SemanticModel semanticModel = compilation.GetSemanticModel(source);
			foreach (SyntaxToken token2 in from t in source.GetRoot().DescendantTokens()
				where t.IsKind(SyntaxKind.IdentifierToken) && t.ValueText == sourceAnalysis.symbol.Name
				select t)
			{
				if (SymbolEqualityComparer.Default.Equals(symbol, Bind(semanticModel, token2)))
				{
					bool definition = symbol.Locations.Any((Location l) => l.SourceTree == source && l.SourceSpan == token2.Span);
					TextLine lineFromPosition = source.GetText().Lines.GetLineFromPosition(token2.SpanStart);
					Hits.Add(new SymbolHit(source.FilePath, token2.SpanStart, token2.Span.Length, lineFromPosition.LineNumber + 1, lineFromPosition.ToString().Trim(), definition));
				}
			}
		}
		Hits.Sort((SymbolHit a, SymbolHit b) => b.Definition.CompareTo(a.Definition));
	}

	internal SourceChange[] Rename(string name)
	{
		if (!CanRename)
		{
			throw new InvalidDataException("仅允许重命名局部变量、参数、私有字段与私有普通方法。");
		}
		if (name == symbol.Name || !SyntaxFacts.IsValidIdentifier(name) || SyntaxFacts.GetKeywordKind(name) != SyntaxKind.None || SyntaxFacts.GetContextualKeywordKind(name) != SyntaxKind.None)
		{
			throw new InvalidDataException("请输入新的有效标识符。");
		}
		if (compilation.GetDiagnostics().Any((Diagnostic d) => d.Severity == DiagnosticSeverity.Error))
		{
			throw new InvalidDataException("请先解决编译错误。");
		}
		CSharpCompilation cSharpCompilation = compilation;
		List<SourceChange> list = new List<SourceChange>();
		foreach (SyntaxTree tree in compilation.SyntaxTrees)
		{
			if (tree.GetRoot().DescendantTokens().Any((SyntaxToken t) => t.ValueText == name && t.IsKind(SyntaxKind.IdentifierToken)))
			{
				throw new InvalidDataException("工程里已有该名称，请换一个名称以避免误绑定。");
			}
			TextChange[] array = (from h in Hits
				where h.File == tree.FilePath
				orderby h.Offset
				select new TextChange(new TextSpan(h.Offset, h.Length), name)).ToArray();
			if (array.Length != 0)
			{
				SourceText text = tree.GetText();
				SourceText sourceText = text.WithChanges(array);
				cSharpCompilation = cSharpCompilation.ReplaceSyntaxTree(tree, tree.WithChangedText(sourceText));
				list.Add(new SourceChange(tree.FilePath, text.ToString(), sourceText.ToString()));
			}
		}
		Diagnostic diagnostic = cSharpCompilation.GetDiagnostics().FirstOrDefault((Diagnostic d) => d.Severity == DiagnosticSeverity.Error);
		if (diagnostic != null)
		{
			throw new InvalidDataException("重命名后无法编译，已取消。" + diagnostic.GetMessage());
		}
		return list.ToArray();
	}
}
