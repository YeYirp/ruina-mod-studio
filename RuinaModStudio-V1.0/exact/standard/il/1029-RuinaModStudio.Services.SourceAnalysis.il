
.method 0x06001871 RuinaModStudio.Services.SourceAnalysis::get_Description
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x040015DB  // RuinaModStudio.Services.SourceAnalysis::symbol
  IL_0006: call 0x0A000CF2  // Microsoft.CodeAnalysis.SymbolDisplayFormat::get_CSharpErrorMessageFormat
  IL_000B: callvirt 0x0A000C40  // Microsoft.CodeAnalysis.ISymbol::ToDisplayString
  IL_0010: ret
.end

.method 0x06001872 RuinaModStudio.Services.SourceAnalysis::get_Hits
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x040015DC  // RuinaModStudio.Services.SourceAnalysis::<Hits>k__BackingField
  IL_0006: ret
.end

.method 0x06001873 RuinaModStudio.Services.SourceAnalysis::get_CanRename
.header 0x3013 3 0x11000547
  IL_0000: ldarg.0
  IL_0001: call 0x06001872  // RuinaModStudio.Services.SourceAnalysis::get_Hits
  IL_0006: ldsfld 0x040015DE  // <>c::<>9__8_0
  IL_000B: dup
  IL_000C: brtrue.s IL_0025
  IL_000E: pop
  IL_000F: ldsfld 0x040015DD  // <>c::<>9
  IL_0014: ldftn 0x06001879  // <>c::<get_CanRename>b__8_0
  IL_001A: newobj 0x0A0007B9  // ::.ctor
  IL_001F: dup
  IL_0020: stsfld 0x040015DE  // <>c::<>9__8_0
  IL_0025: call 0x2B000606  // System.Linq.Enumerable::Count
  IL_002A: ldc.i4.1
  IL_002B: ceq
  IL_002D: stloc.0
  IL_002E: ldloc.0
  IL_002F: brfalse.s IL_009B
  IL_0031: ldarg.0
  IL_0032: ldfld 0x040015DB  // RuinaModStudio.Services.SourceAnalysis::symbol
  IL_0037: stloc.1
  IL_0038: ldloc.1
  IL_0039: isinst 0x01000247  // Microsoft.CodeAnalysis.ILocalSymbol
  IL_003E: brtrue.s IL_0090
  IL_0040: ldloc.1
  IL_0041: isinst 0x01000248  // Microsoft.CodeAnalysis.IParameterSymbol
  IL_0046: brtrue.s IL_0090
  IL_0048: ldloc.1
  IL_0049: isinst 0x01000238  // Microsoft.CodeAnalysis.IFieldSymbol
  IL_004E: brfalse.s IL_005B
  IL_0050: ldloc.1
  IL_0051: callvirt 0x0A000C46  // Microsoft.CodeAnalysis.ISymbol::get_DeclaredAccessibility
  IL_0056: ldc.i4.1
  IL_0057: beq.s IL_0090
  IL_0059: br.s IL_0095
  IL_005B: ldloc.1
  IL_005C: isinst 0x01000227  // Microsoft.CodeAnalysis.IMethodSymbol
  IL_0061: stloc.2
  IL_0062: ldloc.2
  IL_0063: brfalse.s IL_0095
  IL_0065: ldloc.2
  IL_0066: callvirt 0x0A000C48  // Microsoft.CodeAnalysis.IMethodSymbol::get_MethodKind
  IL_006B: ldc.i4.s 10
  IL_006D: bne.un.s IL_0095
  IL_006F: ldloc.1
  IL_0070: callvirt 0x0A000C46  // Microsoft.CodeAnalysis.ISymbol::get_DeclaredAccessibility
  IL_0075: ldc.i4.1
  IL_0076: bne.un.s IL_0095
  IL_0078: ldloc.1
  IL_0079: callvirt 0x0A000CF3  // Microsoft.CodeAnalysis.ISymbol::get_IsOverride
  IL_007E: brtrue.s IL_0095
  IL_0080: ldloc.2
  IL_0081: callvirt 0x0A000CF4  // Microsoft.CodeAnalysis.IMethodSymbol::get_ExplicitInterfaceImplementations
  IL_0086: stloc.3
  IL_0087: ldloca.s 3
  IL_0089: call 0x0A000CF5  // ::get_Length
  IL_008E: brtrue.s IL_0095
  IL_0090: ldc.i4.1
  IL_0091: stloc.s 4
  IL_0093: br.s IL_0098
  IL_0095: ldc.i4.0
  IL_0096: stloc.s 4
  IL_0098: ldloc.s 4
  IL_009A: stloc.0
  IL_009B: ldloc.0
  IL_009C: ret
.end

.method 0x06001874 RuinaModStudio.Services.SourceAnalysis::Bind
.header 0x3013 3 0x11000548
  IL_0000: newobj 0x0600188A  // <>c__DisplayClass9_0::.ctor
  IL_0005: stloc.0
  IL_0006: ldloc.0
  IL_0007: ldarg.1
  IL_0008: stfld 0x040015EE  // <>c__DisplayClass9_0::token
  IL_000D: ldloc.0
  IL_000E: ldarg.0
  IL_000F: stfld 0x040015EF  // <>c__DisplayClass9_0::model
  IL_0014: ldloc.0
  IL_0015: ldflda 0x040015EE  // <>c__DisplayClass9_0::token
  IL_001A: call 0x0A000CF6  // Microsoft.CodeAnalysis.SyntaxToken::get_Parent
  IL_001F: isinst 0x01000249  // Microsoft.CodeAnalysis.CSharp.Syntax.SimpleNameSyntax
  IL_0024: stloc.1
  IL_0025: ldloc.1
  IL_0026: brfalse.s IL_0052
  IL_0028: ldloc.0
  IL_0029: ldfld 0x040015EF  // <>c__DisplayClass9_0::model
  IL_002E: ldloc.1
  IL_002F: ldloca.s 3
  IL_0031: initobj 0x01000084  // System.Threading.CancellationToken
  IL_0037: ldloc.3
  IL_0038: call 0x0A000CF7  // Microsoft.CodeAnalysis.CSharp.CSharpExtensions::GetSymbolInfo
  IL_003D: stloc.s 4
  IL_003F: ldloca.s 4
  IL_0041: call 0x0A000CF8  // Microsoft.CodeAnalysis.SymbolInfo::get_Symbol
  IL_0046: dup
  IL_0047: brtrue.s IL_004C
  IL_0049: pop
  IL_004A: ldnull
  IL_004B: ret
  IL_004C: callvirt 0x0A000CF9  // Microsoft.CodeAnalysis.ISymbol::get_OriginalDefinition
  IL_0051: ret
  IL_0052: ldloc.0
  IL_0053: ldfld 0x040015EF  // <>c__DisplayClass9_0::model
  IL_0058: ldloc.0
  IL_0059: ldflda 0x040015EE  // <>c__DisplayClass9_0::token
  IL_005E: call 0x0A000CF6  // Microsoft.CodeAnalysis.SyntaxToken::get_Parent
  IL_0063: ldloca.s 3
  IL_0065: initobj 0x01000084  // System.Threading.CancellationToken
  IL_006B: ldloc.3
  IL_006C: call 0x0A000CFA  // Microsoft.CodeAnalysis.ModelExtensions::GetDeclaredSymbol
  IL_0071: stloc.2
  IL_0072: ldloc.2
  IL_0073: brfalse.s IL_008E
  IL_0075: ldloc.2
  IL_0076: callvirt 0x0A000CFB  // Microsoft.CodeAnalysis.ISymbol::get_Locations
  IL_007B: ldloc.0
  IL_007C: ldftn 0x0600188B  // <>c__DisplayClass9_0::<Bind>b__0
  IL_0082: newobj 0x0A000CFC  // ::.ctor
  IL_0087: call 0x2B000607  // System.Linq.ImmutableArrayExtensions::Any
  IL_008C: brtrue.s IL_0090
  IL_008E: ldnull
  IL_008F: ret
  IL_0090: ldloc.2
  IL_0091: callvirt 0x0A000CF9  // Microsoft.CodeAnalysis.ISymbol::get_OriginalDefinition
  IL_0096: ret
.end

.method 0x06001875 RuinaModStudio.Services.SourceAnalysis::.ctor
.header 0x301b 31 0x11000549
  IL_0000: ldarg.0
  IL_0001: newobj 0x0A000CFE  // ::.ctor
  IL_0006: stfld 0x040015DC  // RuinaModStudio.Services.SourceAnalysis::<Hits>k__BackingField
  IL_000B: newobj 0x0600187F  // <>c__DisplayClass10_0::.ctor
  IL_0010: stloc.0
  IL_0011: ldloc.0
  IL_0012: ldarg.3
  IL_0013: stfld 0x040015E4  // <>c__DisplayClass10_0::file
  IL_0018: ldarg.0
  IL_0019: call 0x0A000008  // System.Object::.ctor
  IL_001E: ldloc.0
  IL_001F: ldarg.0
  IL_0020: stfld 0x040015E5  // <>c__DisplayClass10_0::<>4__this
  IL_0025: ldarg.2
  IL_0026: call 0x06001603  // RuinaModStudio.Services.OfflineCompiler::Sources
  IL_002B: ldsfld 0x040015DF  // <>c::<>9__10_0
  IL_0030: dup
  IL_0031: brtrue.s IL_004A
  IL_0033: pop
  IL_0034: ldsfld 0x040015DD  // <>c::<>9
  IL_0039: ldftn 0x0600187A  // <>c::<.ctor>b__10_0
  IL_003F: newobj 0x0A000C25  // ::.ctor
  IL_0044: dup
  IL_0045: stsfld 0x040015DF  // <>c::<>9__10_0
  IL_004A: call 0x2B0005D9  // System.Linq.Enumerable::Select
  IL_004F: call 0x2B000608  // System.Linq.Enumerable::ToArray
  IL_0054: stloc.1
  IL_0055: ldarg.0
  IL_0056: ldstr 0x7002AFD9  // "StudioReview"
  IL_005B: ldloc.1
  IL_005C: ldarg.1
  IL_005D: ldarg.2
  IL_005E: call 0x0600183E  // RuinaModStudio.Services.SourceWorkspace::ProjectReferences
  IL_0063: call 0x06001604  // RuinaModStudio.Services.OfflineCompiler::References
  IL_0068: ldc.i4.2
  IL_0069: ldc.i4.0
  IL_006A: ldnull
  IL_006B: ldnull
  IL_006C: ldnull
  IL_006D: ldnull
  IL_006E: ldc.i4.0
  IL_006F: ldc.i4.0
  IL_0070: ldc.i4.0
  IL_0071: ldnull
  IL_0072: ldnull
  IL_0073: ldloca.s 5
  IL_0075: initobj 0x1B0003E3
  IL_007B: ldloc.s 5
  IL_007D: ldloca.s 6
  IL_007F: initobj 0x1B000037
  IL_0085: ldloc.s 6
  IL_0087: ldc.i4.0
  IL_0088: ldc.i4.0
  IL_0089: ldc.i4.4
  IL_008A: ldnull
  IL_008B: ldc.i4.0
  IL_008C: ldc.i4.0
  IL_008D: ldnull
  IL_008E: ldnull
  IL_008F: ldnull
  IL_0090: ldnull
  IL_0091: ldnull
  IL_0092: ldc.i4.0
  IL_0093: ldc.i4.0
  IL_0094: ldc.i4.0
  IL_0095: newobj 0x0A000C26  // Microsoft.CodeAnalysis.CSharp.CSharpCompilationOptions::.ctor
  IL_009A: call 0x0A000C27  // Microsoft.CodeAnalysis.CSharp.CSharpCompilation::Create
  IL_009F: stfld 0x040015DA  // RuinaModStudio.Services.SourceAnalysis::compilation
  IL_00A4: ldloc.1
  IL_00A5: ldloc.0
  IL_00A6: ldftn 0x06001880  // <>c__DisplayClass10_0::<.ctor>b__1
  IL_00AC: newobj 0x0A000CFF  // ::.ctor
  IL_00B1: call 0x2B000609  // System.Linq.Enumerable::SingleOrDefault
  IL_00B6: dup
  IL_00B7: brtrue.s IL_00C5
  IL_00B9: pop
  IL_00BA: ldstr 0x7002AFF3  // "请打开 Code 目录内的脚本。"
  IL_00BF: newobj 0x0A0001F7  // System.IO.InvalidDataException::.ctor
  IL_00C4: throw
  IL_00C5: stloc.2
  IL_00C6: ldloc.2
  IL_00C7: ldloca.s 7
  IL_00C9: initobj 0x01000084  // System.Threading.CancellationToken
  IL_00CF: ldloc.s 7
  IL_00D1: callvirt 0x0A000C30  // Microsoft.CodeAnalysis.SyntaxTree::GetRoot
  IL_00D6: stloc.3
  IL_00D7: ldloc.3
  IL_00D8: ldarg.s 4
  IL_00DA: ldc.i4.0
  IL_00DB: ldloc.3
  IL_00DC: callvirt 0x0A000D00  // Microsoft.CodeAnalysis.SyntaxNode::get_FullSpan
  IL_00E1: stloc.s 8
  IL_00E3: ldloca.s 8
  IL_00E5: call 0x0A000D01  // Microsoft.CodeAnalysis.Text.TextSpan::get_Length
  IL_00EA: call 0x0A00018E  // System.Math::Clamp
  IL_00EF: ldc.i4.0
  IL_00F0: callvirt 0x0A000D02  // Microsoft.CodeAnalysis.SyntaxNode::FindToken
  IL_00F5: stloc.s 4
  IL_00F7: ldloc.s 4
  IL_00F9: ldc.i4 8508
  IL_00FE: call 0x0A000D03  // Microsoft.CodeAnalysis.CSharpExtensions::IsKind
  IL_0103: brtrue.s IL_0117
  IL_0105: ldarg.s 4
  IL_0107: ldc.i4.0
  IL_0108: ble.s IL_0117
  IL_010A: ldloc.3
  IL_010B: ldarg.s 4
  IL_010D: ldc.i4.1
  IL_010E: sub
  IL_010F: ldc.i4.0
  IL_0110: callvirt 0x0A000D02  // Microsoft.CodeAnalysis.SyntaxNode::FindToken
  IL_0115: stloc.s 4
  IL_0117: ldloc.s 4
  IL_0119: ldc.i4 8508
  IL_011E: call 0x0A000D03  // Microsoft.CodeAnalysis.CSharpExtensions::IsKind
  IL_0123: brtrue.s IL_0130
  IL_0125: ldstr 0x7002B015  // "请把光标放在标识符上。"
  IL_012A: newobj 0x0A0001F7  // System.IO.InvalidDataException::.ctor
  IL_012F: throw
  IL_0130: ldarg.0
  IL_0131: ldarg.0
  IL_0132: ldfld 0x040015DA  // RuinaModStudio.Services.SourceAnalysis::compilation
  IL_0137: ldloc.2
  IL_0138: ldc.i4.0
  IL_0139: callvirt 0x0A000D04  // Microsoft.CodeAnalysis.Compilation::GetSemanticModel
  IL_013E: ldloc.s 4
  IL_0140: call 0x06001874  // RuinaModStudio.Services.SourceAnalysis::Bind
  IL_0145: dup
  IL_0146: brtrue.s IL_0154
  IL_0148: pop
  IL_0149: ldstr 0x7002B02D  // "无法确定符号，请先检查编译诊断。"
  IL_014E: newobj 0x0A0001F7  // System.IO.InvalidDataException::.ctor
  IL_0153: throw
  IL_0154: stfld 0x040015DB  // RuinaModStudio.Services.SourceAnalysis::symbol
  IL_0159: ldloc.1
  IL_015A: stloc.s 9
  IL_015C: ldc.i4.0
  IL_015D: stloc.s 10
  IL_015F: br IL_02ED
  IL_0164: newobj 0x06001882  // <>c__DisplayClass10_1::.ctor
  IL_0169: stloc.s 11
  IL_016B: ldloc.s 11
  IL_016D: ldloc.s 9
  IL_016F: ldloc.s 10
  IL_0171: ldelem.ref
  IL_0172: stfld 0x040015E7  // <>c__DisplayClass10_1::source
  IL_0177: ldarg.0
  IL_0178: ldfld 0x040015DA  // RuinaModStudio.Services.SourceAnalysis::compilation
  IL_017D: ldloc.s 11
  IL_017F: ldfld 0x040015E7  // <>c__DisplayClass10_1::source
  IL_0184: ldc.i4.0
  IL_0185: callvirt 0x0A000D04  // Microsoft.CodeAnalysis.Compilation::GetSemanticModel
  IL_018A: stloc.s 12
  IL_018C: ldloc.s 11
  IL_018E: ldfld 0x040015E7  // <>c__DisplayClass10_1::source
  IL_0193: ldloca.s 7
  IL_0195: initobj 0x01000084  // System.Threading.CancellationToken
  IL_019B: ldloc.s 7
  IL_019D: callvirt 0x0A000C30  // Microsoft.CodeAnalysis.SyntaxTree::GetRoot
  IL_01A2: ldnull
  IL_01A3: ldc.i4.0
  IL_01A4: callvirt 0x0A000D05  // Microsoft.CodeAnalysis.SyntaxNode::DescendantTokens
  IL_01A9: ldloc.0
  IL_01AA: ldfld 0x040015E6  // <>c__DisplayClass10_0::<>9__3
  IL_01AF: dup
  IL_01B0: brtrue.s IL_01CA
  IL_01B2: pop
  IL_01B3: ldloc.0
  IL_01B4: ldloc.0
  IL_01B5: ldftn 0x06001881  // <>c__DisplayClass10_0::<.ctor>b__3
  IL_01BB: newobj 0x0A000D06  // ::.ctor
  IL_01C0: dup
  IL_01C1: stloc.s 14
  IL_01C3: stfld 0x040015E6  // <>c__DisplayClass10_0::<>9__3
  IL_01C8: ldloc.s 14
  IL_01CA: call 0x2B00060A  // System.Linq.Enumerable::Where
  IL_01CF: callvirt 0x0A000D07  // ::GetEnumerator
  IL_01D4: stloc.s 13
  IL_01D6: br IL_02CD
  IL_01DB: newobj 0x06001883  // <>c__DisplayClass10_2::.ctor
  IL_01E0: stloc.s 15
  IL_01E2: ldloc.s 15
  IL_01E4: ldloc.s 11
  IL_01E6: stfld 0x040015E9  // <>c__DisplayClass10_2::CS$<>8__locals1
  IL_01EB: ldloc.s 15
  IL_01ED: ldloc.s 13
  IL_01EF: callvirt 0x0A000D08  // ::get_Current
  IL_01F4: stfld 0x040015E8  // <>c__DisplayClass10_2::token
  IL_01F9: ldsfld 0x0A000D09  // Microsoft.CodeAnalysis.SymbolEqualityComparer::Default
  IL_01FE: ldarg.0
  IL_01FF: ldfld 0x040015DB  // RuinaModStudio.Services.SourceAnalysis::symbol
  IL_0204: ldloc.s 12
  IL_0206: ldloc.s 15
  IL_0208: ldfld 0x040015E8  // <>c__DisplayClass10_2::token
  IL_020D: call 0x06001874  // RuinaModStudio.Services.SourceAnalysis::Bind
  IL_0212: callvirt 0x0A000D0A  // Microsoft.CodeAnalysis.SymbolEqualityComparer::Equals
  IL_0217: brfalse IL_02CD
  IL_021C: ldarg.0
  IL_021D: ldfld 0x040015DB  // RuinaModStudio.Services.SourceAnalysis::symbol
  IL_0222: callvirt 0x0A000CFB  // Microsoft.CodeAnalysis.ISymbol::get_Locations
  IL_0227: ldloc.s 15
  IL_0229: ldftn 0x06001884  // <>c__DisplayClass10_2::<.ctor>b__4
  IL_022F: newobj 0x0A000CFC  // ::.ctor
  IL_0234: call 0x2B000607  // System.Linq.ImmutableArrayExtensions::Any
  IL_0239: stloc.s 16
  IL_023B: ldloc.s 15
  IL_023D: ldfld 0x040015E9  // <>c__DisplayClass10_2::CS$<>8__locals1
  IL_0242: ldfld 0x040015E7  // <>c__DisplayClass10_1::source
  IL_0247: ldloca.s 7
  IL_0249: initobj 0x01000084  // System.Threading.CancellationToken
  IL_024F: ldloc.s 7
  IL_0251: callvirt 0x0A000D0B  // Microsoft.CodeAnalysis.SyntaxTree::GetText
  IL_0256: callvirt 0x0A000D0C  // Microsoft.CodeAnalysis.Text.SourceText::get_Lines
  IL_025B: ldloc.s 15
  IL_025D: ldflda 0x040015E8  // <>c__DisplayClass10_2::token
  IL_0262: call 0x0A000D0D  // Microsoft.CodeAnalysis.SyntaxToken::get_SpanStart
  IL_0267: callvirt 0x0A000D0E  // Microsoft.CodeAnalysis.Text.TextLineCollection::GetLineFromPosition
  IL_026C: stloc.s 17
  IL_026E: ldarg.0
  IL_026F: call 0x06001872  // RuinaModStudio.Services.SourceAnalysis::get_Hits
  IL_0274: ldloc.s 15
  IL_0276: ldfld 0x040015E9  // <>c__DisplayClass10_2::CS$<>8__locals1
  IL_027B: ldfld 0x040015E7  // <>c__DisplayClass10_1::source
  IL_0280: callvirt 0x0A000D0F  // Microsoft.CodeAnalysis.SyntaxTree::get_FilePath
  IL_0285: ldloc.s 15
  IL_0287: ldflda 0x040015E8  // <>c__DisplayClass10_2::token
  IL_028C: call 0x0A000D0D  // Microsoft.CodeAnalysis.SyntaxToken::get_SpanStart
  IL_0291: ldloc.s 15
  IL_0293: ldflda 0x040015E8  // <>c__DisplayClass10_2::token
  IL_0298: call 0x0A000D10  // Microsoft.CodeAnalysis.SyntaxToken::get_Span
  IL_029D: stloc.s 8
  IL_029F: ldloca.s 8
  IL_02A1: call 0x0A000D01  // Microsoft.CodeAnalysis.Text.TextSpan::get_Length
  IL_02A6: ldloca.s 17
  IL_02A8: call 0x0A000D11  // Microsoft.CodeAnalysis.Text.TextLine::get_LineNumber
  IL_02AD: ldc.i4.1
  IL_02AE: add
  IL_02AF: ldloca.s 17
  IL_02B1: constrained. 0x01000251  // Microsoft.CodeAnalysis.Text.TextLine
  IL_02B7: callvirt 0x0A00001C  // System.Object::ToString
  IL_02BC: callvirt 0x0A000108  // System.String::Trim
  IL_02C1: ldloc.s 16
  IL_02C3: newobj 0x06001859  // RuinaModStudio.Services.SymbolHit::.ctor
  IL_02C8: callvirt 0x0A000D12  // ::Add
  IL_02CD: ldloc.s 13
  IL_02CF: callvirt 0x0A00005D  // System.Collections.IEnumerator::MoveNext
  IL_02D4: brtrue IL_01DB
  IL_02D9: leave.s IL_02E7
  IL_02DB: ldloc.s 13
  IL_02DD: brfalse.s IL_02E6
  IL_02DF: ldloc.s 13
  IL_02E1: callvirt 0x0A00005F  // System.IDisposable::Dispose
  IL_02E6: endfinally
  IL_02E7: ldloc.s 10
  IL_02E9: ldc.i4.1
  IL_02EA: add
  IL_02EB: stloc.s 10
  IL_02ED: ldloc.s 10
  IL_02EF: ldloc.s 9
  IL_02F1: ldlen
  IL_02F2: conv.i4
  IL_02F3: blt IL_0164
  IL_02F8: ldarg.0
  IL_02F9: call 0x06001872  // RuinaModStudio.Services.SourceAnalysis::get_Hits
  IL_02FE: ldsfld 0x040015E0  // <>c::<>9__10_2
  IL_0303: dup
  IL_0304: brtrue.s IL_031D
  IL_0306: pop
  IL_0307: ldsfld 0x040015DD  // <>c::<>9
  IL_030C: ldftn 0x0600187B  // <>c::<.ctor>b__10_2
  IL_0312: newobj 0x0A000D13  // ::.ctor
  IL_0317: dup
  IL_0318: stsfld 0x040015E0  // <>c::<>9__10_2
  IL_031D: callvirt 0x0A000D14  // ::Sort
  IL_0322: ret
.eh.fat 2 470 261 731 12 0
.end

.method 0x06001876 RuinaModStudio.Services.SourceAnalysis::Rename
.header 0x3013 4 0x1100054a
  IL_0000: newobj 0x06001885  // <>c__DisplayClass11_0::.ctor
  IL_0005: stloc.0
  IL_0006: ldloc.0
  IL_0007: ldarg.1
  IL_0008: stfld 0x040015EA  // <>c__DisplayClass11_0::name
  IL_000D: ldarg.0
  IL_000E: call 0x06001873  // RuinaModStudio.Services.SourceAnalysis::get_CanRename
  IL_0013: brtrue.s IL_0020
  IL_0015: ldstr 0x7002B04F  // "仅允许重命名局部变量、参数、私有字段与私有普通方法。"
  IL_001A: newobj 0x0A0001F7  // System.IO.InvalidDataException::.ctor
  IL_001F: throw
  IL_0020: ldloc.0
  IL_0021: ldfld 0x040015EA  // <>c__DisplayClass11_0::name
  IL_0026: ldarg.0
  IL_0027: ldfld 0x040015DB  // RuinaModStudio.Services.SourceAnalysis::symbol
  IL_002C: callvirt 0x0A000C41  // Microsoft.CodeAnalysis.ISymbol::get_Name
  IL_0031: call 0x0A000062  // System.String::op_Equality
  IL_0036: brtrue.s IL_005F
  IL_0038: ldloc.0
  IL_0039: ldfld 0x040015EA  // <>c__DisplayClass11_0::name
  IL_003E: call 0x0A000D15  // Microsoft.CodeAnalysis.CSharp.SyntaxFacts::IsValidIdentifier
  IL_0043: brfalse.s IL_005F
  IL_0045: ldloc.0
  IL_0046: ldfld 0x040015EA  // <>c__DisplayClass11_0::name
  IL_004B: call 0x0A000D16  // Microsoft.CodeAnalysis.CSharp.SyntaxFacts::GetKeywordKind
  IL_0050: brtrue.s IL_005F
  IL_0052: ldloc.0
  IL_0053: ldfld 0x040015EA  // <>c__DisplayClass11_0::name
  IL_0058: call 0x0A000D17  // Microsoft.CodeAnalysis.CSharp.SyntaxFacts::GetContextualKeywordKind
  IL_005D: brfalse.s IL_006A
  IL_005F: ldstr 0x7002B085  // "请输入新的有效标识符。"
  IL_0064: newobj 0x0A0001F7  // System.IO.InvalidDataException::.ctor
  IL_0069: throw
  IL_006A: ldarg.0
  IL_006B: ldfld 0x040015DA  // RuinaModStudio.Services.SourceAnalysis::compilation
  IL_0070: ldloca.s 4
  IL_0072: initobj 0x01000084  // System.Threading.CancellationToken
  IL_0078: ldloc.s 4
  IL_007A: callvirt 0x0A000D18  // Microsoft.CodeAnalysis.Compilation::GetDiagnostics
  IL_007F: ldsfld 0x040015E1  // <>c::<>9__11_0
  IL_0084: dup
  IL_0085: brtrue.s IL_009E
  IL_0087: pop
  IL_0088: ldsfld 0x040015DD  // <>c::<>9
  IL_008D: ldftn 0x0600187C  // <>c::<Rename>b__11_0
  IL_0093: newobj 0x0A000C2A  // ::.ctor
  IL_0098: dup
  IL_0099: stsfld 0x040015E1  // <>c::<>9__11_0
  IL_009E: call 0x2B00060B  // System.Linq.ImmutableArrayExtensions::Any
  IL_00A3: brfalse.s IL_00B0
  IL_00A5: ldstr 0x7002B09D  // "请先解决编译错误。"
  IL_00AA: newobj 0x0A0001F7  // System.IO.InvalidDataException::.ctor
  IL_00AF: throw
  IL_00B0: ldarg.0
  IL_00B1: ldfld 0x040015DA  // RuinaModStudio.Services.SourceAnalysis::compilation
  IL_00B6: stloc.1
  IL_00B7: newobj 0x0A000D19  // ::.ctor
  IL_00BC: stloc.2
  IL_00BD: ldarg.0
  IL_00BE: ldfld 0x040015DA  // RuinaModStudio.Services.SourceAnalysis::compilation
  IL_00C3: callvirt 0x0A000D1A  // Microsoft.CodeAnalysis.CSharp.CSharpCompilation::get_SyntaxTrees
  IL_00C8: stloc.s 6
  IL_00CA: ldloca.s 6
  IL_00CC: call 0x0A000D1B  // ::GetEnumerator
  IL_00D1: stloc.s 5
  IL_00D3: br IL_020F
  IL_00D8: newobj 0x06001888  // <>c__DisplayClass11_1::.ctor
  IL_00DD: stloc.s 7
  IL_00DF: ldloc.s 7
  IL_00E1: ldloca.s 5
  IL_00E3: call 0x0A000D1C  // ::get_Current
  IL_00E8: stfld 0x040015ED  // <>c__DisplayClass11_1::tree
  IL_00ED: ldloc.s 7
  IL_00EF: ldfld 0x040015ED  // <>c__DisplayClass11_1::tree
  IL_00F4: ldloca.s 4
  IL_00F6: initobj 0x01000084  // System.Threading.CancellationToken
  IL_00FC: ldloc.s 4
  IL_00FE: callvirt 0x0A000C30  // Microsoft.CodeAnalysis.SyntaxTree::GetRoot
  IL_0103: ldnull
  IL_0104: ldc.i4.0
  IL_0105: callvirt 0x0A000D05  // Microsoft.CodeAnalysis.SyntaxNode::DescendantTokens
  IL_010A: ldloc.0
  IL_010B: ldfld 0x040015EB  // <>c__DisplayClass11_0::<>9__2
  IL_0110: dup
  IL_0111: brtrue.s IL_012B
  IL_0113: pop
  IL_0114: ldloc.0
  IL_0115: ldloc.0
  IL_0116: ldftn 0x06001886  // <>c__DisplayClass11_0::<Rename>b__2
  IL_011C: newobj 0x0A000D06  // ::.ctor
  IL_0121: dup
  IL_0122: stloc.s 11
  IL_0124: stfld 0x040015EB  // <>c__DisplayClass11_0::<>9__2
  IL_0129: ldloc.s 11
  IL_012B: call 0x2B00060C  // System.Linq.Enumerable::Any
  IL_0130: brfalse.s IL_013D
  IL_0132: ldstr 0x7002B0B1  // "工程里已有该名称，请换一个名称以避免误绑定。"
  IL_0137: newobj 0x0A0001F7  // System.IO.InvalidDataException::.ctor
  IL_013C: throw
  IL_013D: ldarg.0
  IL_013E: call 0x06001872  // RuinaModStudio.Services.SourceAnalysis::get_Hits
  IL_0143: ldloc.s 7
  IL_0145: ldftn 0x06001889  // <>c__DisplayClass11_1::<Rename>b__3
  IL_014B: newobj 0x0A0007B9  // ::.ctor
  IL_0150: call 0x2B00060D  // System.Linq.Enumerable::Where
  IL_0155: ldsfld 0x040015E2  // <>c::<>9__11_4
  IL_015A: dup
  IL_015B: brtrue.s IL_0174
  IL_015D: pop
  IL_015E: ldsfld 0x040015DD  // <>c::<>9
  IL_0163: ldftn 0x0600187D  // <>c::<Rename>b__11_4
  IL_0169: newobj 0x0A000D1D  // ::.ctor
  IL_016E: dup
  IL_016F: stsfld 0x040015E2  // <>c::<>9__11_4
  IL_0174: call 0x2B00060E  // System.Linq.Enumerable::OrderBy
  IL_0179: ldloc.0
  IL_017A: ldfld 0x040015EC  // <>c__DisplayClass11_0::<>9__5
  IL_017F: dup
  IL_0180: brtrue.s IL_019A
  IL_0182: pop
  IL_0183: ldloc.0
  IL_0184: ldloc.0
  IL_0185: ldftn 0x06001887  // <>c__DisplayClass11_0::<Rename>b__5
  IL_018B: newobj 0x0A000D1E  // ::.ctor
  IL_0190: dup
  IL_0191: stloc.s 12
  IL_0193: stfld 0x040015EC  // <>c__DisplayClass11_0::<>9__5
  IL_0198: ldloc.s 12
  IL_019A: call 0x2B00060F  // System.Linq.Enumerable::Select
  IL_019F: call 0x2B000610  // System.Linq.Enumerable::ToArray
  IL_01A4: stloc.s 8
  IL_01A6: ldloc.s 8
  IL_01A8: ldlen
  IL_01A9: brfalse.s IL_020F
  IL_01AB: ldloc.s 7
  IL_01AD: ldfld 0x040015ED  // <>c__DisplayClass11_1::tree
  IL_01B2: ldloca.s 4
  IL_01B4: initobj 0x01000084  // System.Threading.CancellationToken
  IL_01BA: ldloc.s 4
  IL_01BC: callvirt 0x0A000D0B  // Microsoft.CodeAnalysis.SyntaxTree::GetText
  IL_01C1: stloc.s 9
  IL_01C3: ldloc.s 9
  IL_01C5: ldloc.s 8
  IL_01C7: callvirt 0x0A000D1F  // Microsoft.CodeAnalysis.Text.SourceText::WithChanges
  IL_01CC: stloc.s 10
  IL_01CE: ldloc.1
  IL_01CF: ldloc.s 7
  IL_01D1: ldfld 0x040015ED  // <>c__DisplayClass11_1::tree
  IL_01D6: ldloc.s 7
  IL_01D8: ldfld 0x040015ED  // <>c__DisplayClass11_1::tree
  IL_01DD: ldloc.s 10
  IL_01DF: callvirt 0x0A000D20  // Microsoft.CodeAnalysis.SyntaxTree::WithChangedText
  IL_01E4: callvirt 0x0A000D21  // Microsoft.CodeAnalysis.CSharp.CSharpCompilation::ReplaceSyntaxTree
  IL_01E9: stloc.1
  IL_01EA: ldloc.2
  IL_01EB: ldloc.s 7
  IL_01ED: ldfld 0x040015ED  // <>c__DisplayClass11_1::tree
  IL_01F2: callvirt 0x0A000D0F  // Microsoft.CodeAnalysis.SyntaxTree::get_FilePath
  IL_01F7: ldloc.s 9
  IL_01F9: callvirt 0x0A00001C  // System.Object::ToString
  IL_01FE: ldloc.s 10
  IL_0200: callvirt 0x0A00001C  // System.Object::ToString
  IL_0205: newobj 0x0600182A  // RuinaModStudio.Services.SourceChange::.ctor
  IL_020A: callvirt 0x0A000D22  // ::Add
  IL_020F: ldloca.s 5
  IL_0211: call 0x0A000D23  // ::MoveNext
  IL_0216: brtrue IL_00D8
  IL_021B: ldloc.1
  IL_021C: ldloca.s 4
  IL_021E: initobj 0x01000084  // System.Threading.CancellationToken
  IL_0224: ldloc.s 4
  IL_0226: callvirt 0x0A000D18  // Microsoft.CodeAnalysis.Compilation::GetDiagnostics
  IL_022B: ldsfld 0x040015E3  // <>c::<>9__11_1
  IL_0230: dup
  IL_0231: brtrue.s IL_024A
  IL_0233: pop
  IL_0234: ldsfld 0x040015DD  // <>c::<>9
  IL_0239: ldftn 0x0600187E  // <>c::<Rename>b__11_1
  IL_023F: newobj 0x0A000C2A  // ::.ctor
  IL_0244: dup
  IL_0245: stsfld 0x040015E3  // <>c::<>9__11_1
  IL_024A: call 0x2B000611  // System.Linq.ImmutableArrayExtensions::FirstOrDefault
  IL_024F: stloc.3
  IL_0250: ldloc.3
  IL_0251: brfalse.s IL_026A
  IL_0253: ldstr 0x7002B0DF  // "重命名后无法编译，已取消。"
  IL_0258: ldloc.3
  IL_0259: ldnull
  IL_025A: callvirt 0x0A000C54  // Microsoft.CodeAnalysis.Diagnostic::GetMessage
  IL_025F: call 0x0A0000DE  // System.String::Concat
  IL_0264: newobj 0x0A0001F7  // System.IO.InvalidDataException::.ctor
  IL_0269: throw
  IL_026A: ldloc.2
  IL_026B: callvirt 0x0A000D25  // ::ToArray
  IL_0270: ret
.end

.method 0x06001877 <>c::.cctor
.header 0x2 8 0x0
  IL_0000: newobj 0x06001878  // <>c::.ctor
  IL_0005: stsfld 0x040015DD  // <>c::<>9
  IL_000A: ret
.end

.method 0x0600187A <>c::<.ctor>b__10_0
.header 0x3013 5 0x1100019b
  IL_0000: ldarga.s 1
  IL_0002: call 0x0A000519  // ::get_Value
  IL_0007: ldnull
  IL_0008: ldarga.s 1
  IL_000A: call 0x0A000518  // ::get_Key
  IL_000F: call 0x0A000640  // System.Text.Encoding::get_UTF8
  IL_0014: ldloca.s 0
  IL_0016: initobj 0x01000084  // System.Threading.CancellationToken
  IL_001C: ldloc.0
  IL_001D: call 0x0A000C2F  // Microsoft.CodeAnalysis.CSharp.CSharpSyntaxTree::ParseText
  IL_0022: ret
.end

.method 0x0600187B <>c::<.ctor>b__10_2
.header 0x3013 2 0x1100000a
  IL_0000: ldarg.2
  IL_0001: callvirt 0x06001865  // RuinaModStudio.Services.SymbolHit::get_Definition
  IL_0006: stloc.0
  IL_0007: ldloca.s 0
  IL_0009: ldarg.1
  IL_000A: callvirt 0x06001865  // RuinaModStudio.Services.SymbolHit::get_Definition
  IL_000F: call 0x0A000D26  // System.Boolean::CompareTo
  IL_0014: ret
.end

.method 0x0600187C <>c::<Rename>b__11_0
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: callvirt 0x0A000C4C  // Microsoft.CodeAnalysis.Diagnostic::get_Severity
  IL_0006: ldc.i4.3
  IL_0007: ceq
  IL_0009: ret
.end

.method 0x0600187D <>c::<Rename>b__11_4
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: callvirt 0x0600185D  // RuinaModStudio.Services.SymbolHit::get_Offset
  IL_0006: ret
.end

.method 0x06001880 <>c__DisplayClass10_0::<.ctor>b__1
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: callvirt 0x0A000D0F  // Microsoft.CodeAnalysis.SyntaxTree::get_FilePath
  IL_0006: ldarg.0
  IL_0007: ldfld 0x040015E4  // <>c__DisplayClass10_0::file
  IL_000C: ldc.i4.5
  IL_000D: callvirt 0x0A000468  // System.String::Equals
  IL_0012: ret
.end

.method 0x06001881 <>c__DisplayClass10_0::<.ctor>b__3
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: ldc.i4 8508
  IL_0006: call 0x0A000D03  // Microsoft.CodeAnalysis.CSharpExtensions::IsKind
  IL_000B: brfalse.s IL_002A
  IL_000D: ldarga.s 1
  IL_000F: call 0x0A000D27  // Microsoft.CodeAnalysis.SyntaxToken::get_ValueText
  IL_0014: ldarg.0
  IL_0015: ldfld 0x040015E5  // <>c__DisplayClass10_0::<>4__this
  IL_001A: ldfld 0x040015DB  // RuinaModStudio.Services.SourceAnalysis::symbol
  IL_001F: callvirt 0x0A000C41  // Microsoft.CodeAnalysis.ISymbol::get_Name
  IL_0024: call 0x0A000062  // System.String::op_Equality
  IL_0029: ret
  IL_002A: ldc.i4.0
  IL_002B: ret
.end

.method 0x06001884 <>c__DisplayClass10_2::<.ctor>b__4
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: callvirt 0x0A000D28  // Microsoft.CodeAnalysis.Location::get_SourceTree
  IL_0006: ldarg.0
  IL_0007: ldfld 0x040015E9  // <>c__DisplayClass10_2::CS$<>8__locals1
  IL_000C: ldfld 0x040015E7  // <>c__DisplayClass10_1::source
  IL_0011: bne.un.s IL_002A
  IL_0013: ldarg.1
  IL_0014: callvirt 0x0A000D29  // Microsoft.CodeAnalysis.Location::get_SourceSpan
  IL_0019: ldarg.0
  IL_001A: ldflda 0x040015E8  // <>c__DisplayClass10_2::token
  IL_001F: call 0x0A000D10  // Microsoft.CodeAnalysis.SyntaxToken::get_Span
  IL_0024: call 0x0A000D2A  // Microsoft.CodeAnalysis.Text.TextSpan::op_Equality
  IL_0029: ret
  IL_002A: ldc.i4.0
  IL_002B: ret
.end

.method 0x06001886 <>c__DisplayClass11_0::<Rename>b__2
.header 0x2 8 0x0
  IL_0000: ldarga.s 1
  IL_0002: call 0x0A000D27  // Microsoft.CodeAnalysis.SyntaxToken::get_ValueText
  IL_0007: ldarg.0
  IL_0008: ldfld 0x040015EA  // <>c__DisplayClass11_0::name
  IL_000D: call 0x0A000062  // System.String::op_Equality
  IL_0012: brfalse.s IL_0020
  IL_0014: ldarg.1
  IL_0015: ldc.i4 8508
  IL_001A: call 0x0A000D03  // Microsoft.CodeAnalysis.CSharpExtensions::IsKind
  IL_001F: ret
  IL_0020: ldc.i4.0
  IL_0021: ret
.end

.method 0x06001887 <>c__DisplayClass11_0::<Rename>b__5
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: callvirt 0x0600185D  // RuinaModStudio.Services.SymbolHit::get_Offset
  IL_0006: ldarg.1
  IL_0007: callvirt 0x0600185F  // RuinaModStudio.Services.SymbolHit::get_Length
  IL_000C: newobj 0x0A000D2B  // Microsoft.CodeAnalysis.Text.TextSpan::.ctor
  IL_0011: ldarg.0
  IL_0012: ldfld 0x040015EA  // <>c__DisplayClass11_0::name
  IL_0017: newobj 0x0A000D2C  // Microsoft.CodeAnalysis.Text.TextChange::.ctor
  IL_001C: ret
.end

.method 0x06001889 <>c__DisplayClass11_1::<Rename>b__3
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: callvirt 0x0600185B  // RuinaModStudio.Services.SymbolHit::get_File
  IL_0006: ldarg.0
  IL_0007: ldfld 0x040015ED  // <>c__DisplayClass11_1::tree
  IL_000C: callvirt 0x0A000D0F  // Microsoft.CodeAnalysis.SyntaxTree::get_FilePath
  IL_0011: call 0x0A000062  // System.String::op_Equality
  IL_0016: ret
.end

.method 0x0600188B <>c__DisplayClass9_0::<Bind>b__0
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: callvirt 0x0A000D29  // Microsoft.CodeAnalysis.Location::get_SourceSpan
  IL_0006: ldarg.0
  IL_0007: ldflda 0x040015EE  // <>c__DisplayClass9_0::token
  IL_000C: call 0x0A000D10  // Microsoft.CodeAnalysis.SyntaxToken::get_Span
  IL_0011: call 0x0A000D2A  // Microsoft.CodeAnalysis.Text.TextSpan::op_Equality
  IL_0016: brfalse.s IL_002C
  IL_0018: ldarg.1
  IL_0019: callvirt 0x0A000D28  // Microsoft.CodeAnalysis.Location::get_SourceTree
  IL_001E: ldarg.0
  IL_001F: ldfld 0x040015EF  // <>c__DisplayClass9_0::model
  IL_0024: callvirt 0x0A000D2D  // Microsoft.CodeAnalysis.SemanticModel::get_SyntaxTree
  IL_0029: ceq
  IL_002B: ret
  IL_002C: ldc.i4.0
  IL_002D: ret
.end
