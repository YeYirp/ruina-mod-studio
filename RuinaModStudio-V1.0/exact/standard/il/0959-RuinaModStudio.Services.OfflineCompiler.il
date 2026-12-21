
.method 0x06001601 RuinaModStudio.Services.OfflineCompiler::DllName
.header 0x2 8 0x0
  IL_0000: ldstr 0x700277D9  // "StudioPlugin_"
  IL_0005: call 0x0A000640  // System.Text.Encoding::get_UTF8
  IL_000A: ldarg.0
  IL_000B: callvirt 0x06001B02  // RuinaModStudio.Models.ModProject::get_Id
  IL_0010: callvirt 0x0A000641  // System.Text.Encoding::GetBytes
  IL_0015: call 0x0A000545  // System.Security.Cryptography.SHA256::HashData
  IL_001A: call 0x0A00081F  // System.Convert::ToHexString
  IL_001F: ldc.i4.0
  IL_0020: ldc.i4.s 12
  IL_0022: callvirt 0x0A000100  // System.String::Substring
  IL_0027: ldstr 0x7001E7E1  // ".dll"
  IL_002C: call 0x0A00016E  // System.String::Concat
  IL_0031: ret
.end

.method 0x06001602 RuinaModStudio.Services.OfflineCompiler::Build
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: call 0x06001601  // RuinaModStudio.Services.OfflineCompiler::DllName
  IL_0007: ldarg.1
  IL_0008: call 0x06001603  // RuinaModStudio.Services.OfflineCompiler::Sources
  IL_000D: ldarg.1
  IL_000E: call 0x0600183E  // RuinaModStudio.Services.SourceWorkspace::ProjectReferences
  IL_0013: call 0x06001605  // RuinaModStudio.Services.OfflineCompiler::Compile
  IL_0018: ret
.end

.method 0x06001603 RuinaModStudio.Services.OfflineCompiler::Sources
.header 0x301b 5 0x11000502
  IL_0000: ldarg.0
  IL_0001: ldc.i4.1
  IL_0002: newarr 0x01000006  // System.String
  IL_0007: dup
  IL_0008: ldc.i4.0
  IL_0009: ldstr 0x70002DB4  // "Code"
  IL_000E: stelem.ref
  IL_000F: call 0x06000D22  // RuinaModStudio.Services.ModProjectService::ProjectPath
  IL_0014: dup
  IL_0015: call 0x0A0000DD  // System.IO.Directory::Exists
  IL_001A: brtrue.s IL_0027
  IL_001C: ldstr 0x700277F5  // "请先在 Code 目录内保存 C# 脚本。"
  IL_0021: newobj 0x0A00031A  // System.IO.IOException::.ctor
  IL_0026: throw
  IL_0027: newobj 0x0A0002A5  // ::.ctor
  IL_002C: stloc.0
  IL_002D: ldc.i4.0
  IL_002E: conv.i8
  IL_002F: stloc.1
  IL_0030: call 0x06000D23  // RuinaModStudio.Services.ModProjectService::EnumerateProjectFiles
  IL_0035: ldsfld 0x040014D6  // <>c::<>9__4_0
  IL_003A: dup
  IL_003B: brtrue.s IL_0054
  IL_003D: pop
  IL_003E: ldsfld 0x040014D5  // <>c::<>9
  IL_0043: ldftn 0x0600161D  // <>c::<Sources>b__4_0
  IL_0049: newobj 0x0A0000B3  // ::.ctor
  IL_004E: dup
  IL_004F: stsfld 0x040014D6  // <>c::<>9__4_0
  IL_0054: call 0x2B000002  // System.Linq.Enumerable::Where
  IL_0059: call 0x2B00009B  // System.Linq.Enumerable::Order
  IL_005E: callvirt 0x0A00028A  // ::GetEnumerator
  IL_0063: stloc.2
  IL_0064: br.s IL_00B4
  IL_0066: ldloc.2
  IL_0067: callvirt 0x0A00028B  // ::get_Current
  IL_006C: stloc.3
  IL_006D: ldloc.1
  IL_006E: ldloc.3
  IL_006F: newobj 0x0A000465  // System.IO.FileInfo::.ctor
  IL_0074: call 0x0A000466  // System.IO.FileInfo::get_Length
  IL_0079: add
  IL_007A: stloc.1
  IL_007B: ldloc.1
  IL_007C: ldc.i4 16777216
  IL_0081: conv.i8
  IL_0082: bgt.s IL_0091
  IL_0084: ldloc.0
  IL_0085: callvirt 0x0A0003A6  // ::get_Count
  IL_008A: ldc.i4 512
  IL_008F: blt.s IL_009C
  IL_0091: ldstr 0x70027821  // "源码超过 16 MiB 或 512 个文件，请使用工程编译。"
  IL_0096: newobj 0x0A0001F7  // System.IO.InvalidDataException::.ctor
  IL_009B: throw
  IL_009C: ldloc.0
  IL_009D: ldarg.0
  IL_009E: callvirt 0x06001AFE  // RuinaModStudio.Models.ModProject::get_RootPath
  IL_00A3: ldloc.3
  IL_00A4: call 0x0A000353  // System.IO.Path::GetRelativePath
  IL_00A9: ldloc.3
  IL_00AA: call 0x0A0003AF  // System.IO.File::ReadAllText
  IL_00AF: callvirt 0x0A00091A  // ::Add
  IL_00B4: ldloc.2
  IL_00B5: callvirt 0x0A00005D  // System.Collections.IEnumerator::MoveNext
  IL_00BA: brtrue.s IL_0066
  IL_00BC: leave.s IL_00C8
  IL_00BE: ldloc.2
  IL_00BF: brfalse.s IL_00C7
  IL_00C1: ldloc.2
  IL_00C2: callvirt 0x0A00005F  // System.IDisposable::Dispose
  IL_00C7: endfinally
  IL_00C8: ldloc.0
  IL_00C9: callvirt 0x0A0003A6  // ::get_Count
  IL_00CE: brtrue.s IL_00DB
  IL_00D0: ldstr 0x7002785F  // "Code 目录内没有可编译的 C# 源码。"
  IL_00D5: newobj 0x0A00031A  // System.IO.IOException::.ctor
  IL_00DA: throw
  IL_00DB: ldloc.0
  IL_00DC: ret
.eh.small 2 100 90 190 10 0
.end

.method 0x06001604 RuinaModStudio.Services.OfflineCompiler::References
.header 0x3013 4 0x11000503
  IL_0000: newobj 0x06001625  // <>c__DisplayClass5_0::.ctor
  IL_0005: stloc.0
  IL_0006: ldloc.0
  IL_0007: ldarg.0
  IL_0008: ldstr 0x70021033  // "LibraryOfRuina_Data"
  IL_000D: ldstr 0x700139B1  // "Managed"
  IL_0012: call 0x0A000474  // System.IO.Path::Combine
  IL_0017: stfld 0x040014DE  // <>c__DisplayClass5_0::dir
  IL_001C: ldc.i4.4
  IL_001D: newarr 0x01000006  // System.String
  IL_0022: dup
  IL_0023: ldc.i4.0
  IL_0024: ldstr 0x7002788B  // "mscorlib.dll"
  IL_0029: stelem.ref
  IL_002A: dup
  IL_002B: ldc.i4.1
  IL_002C: ldstr 0x700278A5  // "System.Core.dll"
  IL_0031: stelem.ref
  IL_0032: dup
  IL_0033: ldc.i4.2
  IL_0034: ldstr 0x700278C5  // "UnityEngine.dll"
  IL_0039: stelem.ref
  IL_003A: dup
  IL_003B: ldc.i4.3
  IL_003C: ldstr 0x700278E5  // "Assembly-CSharp.dll"
  IL_0041: stelem.ref
  IL_0042: ldsfld 0x040014FF  // RuinaModStudio.Services.PluginProjectService::CandidateReferences
  IL_0047: call 0x2B0000D0  // System.Linq.Enumerable::Concat
  IL_004C: call 0x2B00021A  // System.Linq.Enumerable::Distinct
  IL_0051: ldloc.0
  IL_0052: ldftn 0x06001626  // <>c__DisplayClass5_0::<References>b__0
  IL_0058: newobj 0x0A0001F0  // ::.ctor
  IL_005D: call 0x2B00002F  // System.Linq.Enumerable::Select
  IL_0062: ldsfld 0x040014D4  // <>O::<0>__Exists
  IL_0067: dup
  IL_0068: brtrue.s IL_007D
  IL_006A: pop
  IL_006B: ldnull
  IL_006C: ldftn 0x0A0002AC  // System.IO.File::Exists
  IL_0072: newobj 0x0A0000B3  // ::.ctor
  IL_0077: dup
  IL_0078: stsfld 0x040014D4  // <>O::<0>__Exists
  IL_007D: call 0x2B000002  // System.Linq.Enumerable::Where
  IL_0082: ldarg.1
  IL_0083: dup
  IL_0084: brtrue.s IL_008C
  IL_0086: pop
  IL_0087: call 0x2B00000A  // System.Array::Empty
  IL_008C: call 0x2B0000D0  // System.Linq.Enumerable::Concat
  IL_0091: call 0x2B000036  // System.Linq.Enumerable::ToList
  IL_0096: dup
  IL_0097: ldloc.0
  IL_0098: ldfld 0x040014DE  // <>c__DisplayClass5_0::dir
  IL_009D: ldstr 0x700278E5  // "Assembly-CSharp.dll"
  IL_00A2: call 0x0A00010B  // System.IO.Path::Combine
  IL_00A7: callvirt 0x0A00042A  // ::Contains
  IL_00AC: brtrue.s IL_00B9
  IL_00AE: ldstr 0x7002790D  // "没有找到游戏程序集，请核对安装目录。"
  IL_00B3: newobj 0x0A000C23  // System.IO.FileNotFoundException::.ctor
  IL_00B8: throw
  IL_00B9: ldsfld 0x040014D7  // <>c::<>9__5_1
  IL_00BE: dup
  IL_00BF: brtrue.s IL_00D8
  IL_00C1: pop
  IL_00C2: ldsfld 0x040014D5  // <>c::<>9
  IL_00C7: ldftn 0x0600161E  // <>c::<References>b__5_1
  IL_00CD: newobj 0x0A000C24  // ::.ctor
  IL_00D2: dup
  IL_00D3: stsfld 0x040014D7  // <>c::<>9__5_1
  IL_00D8: call 0x2B0005D7  // System.Linq.Enumerable::Select
  IL_00DD: call 0x2B0005D8  // System.Linq.Enumerable::ToArray
  IL_00E2: ret
.end

.method 0x06001605 RuinaModStudio.Services.OfflineCompiler::Compile
.header 0x301b 30 0x11000504
  IL_0000: ldarg.0
  IL_0001: ldarg.3
  IL_0002: call 0x06001604  // RuinaModStudio.Services.OfflineCompiler::References
  IL_0007: stloc.0
  IL_0008: ldarg.2
  IL_0009: ldsfld 0x040014D8  // <>c::<>9__6_0
  IL_000E: dup
  IL_000F: brtrue.s IL_0028
  IL_0011: pop
  IL_0012: ldsfld 0x040014D5  // <>c::<>9
  IL_0017: ldftn 0x0600161F  // <>c::<Compile>b__6_0
  IL_001D: newobj 0x0A000C25  // ::.ctor
  IL_0022: dup
  IL_0023: stsfld 0x040014D8  // <>c::<>9__6_0
  IL_0028: call 0x2B0005D9  // System.Linq.Enumerable::Select
  IL_002D: stloc.1
  IL_002E: ldarg.1
  IL_002F: call 0x0A0002FC  // System.IO.Path::GetFileNameWithoutExtension
  IL_0034: ldloc.1
  IL_0035: ldloc.0
  IL_0036: ldc.i4.2
  IL_0037: ldc.i4.0
  IL_0038: ldnull
  IL_0039: ldnull
  IL_003A: ldnull
  IL_003B: ldnull
  IL_003C: ldc.i4.1
  IL_003D: ldc.i4.0
  IL_003E: ldc.i4.0
  IL_003F: ldnull
  IL_0040: ldnull
  IL_0041: ldloca.s 5
  IL_0043: initobj 0x1B0003E3
  IL_0049: ldloc.s 5
  IL_004B: ldloca.s 6
  IL_004D: initobj 0x1B000037
  IL_0053: ldloc.s 6
  IL_0055: ldc.i4.0
  IL_0056: ldc.i4.0
  IL_0057: ldc.i4.4
  IL_0058: ldnull
  IL_0059: ldc.i4.0
  IL_005A: ldc.i4.1
  IL_005B: ldnull
  IL_005C: ldnull
  IL_005D: ldnull
  IL_005E: ldnull
  IL_005F: ldnull
  IL_0060: ldc.i4.0
  IL_0061: ldc.i4.0
  IL_0062: ldc.i4.0
  IL_0063: newobj 0x0A000C26  // Microsoft.CodeAnalysis.CSharp.CSharpCompilationOptions::.ctor
  IL_0068: call 0x0A000C27  // Microsoft.CodeAnalysis.CSharp.CSharpCompilation::Create
  IL_006D: stloc.2
  IL_006E: newobj 0x0A000933  // System.IO.MemoryStream::.ctor
  IL_0073: stloc.3
  IL_0074: ldloc.2
  IL_0075: ldloc.3
  IL_0076: ldnull
  IL_0077: ldnull
  IL_0078: ldnull
  IL_0079: ldnull
  IL_007A: ldnull
  IL_007B: ldnull
  IL_007C: ldnull
  IL_007D: ldnull
  IL_007E: ldnull
  IL_007F: ldloca.s 7
  IL_0081: initobj 0x01000084  // System.Threading.CancellationToken
  IL_0087: ldloc.s 7
  IL_0089: callvirt 0x0A000C28  // Microsoft.CodeAnalysis.Compilation::Emit
  IL_008E: dup
  IL_008F: callvirt 0x0A000C29  // Microsoft.CodeAnalysis.Emit.EmitResult::get_Diagnostics
  IL_0094: ldsfld 0x040014D9  // <>c::<>9__6_1
  IL_0099: dup
  IL_009A: brtrue.s IL_00B3
  IL_009C: pop
  IL_009D: ldsfld 0x040014D5  // <>c::<>9
  IL_00A2: ldftn 0x06001620  // <>c::<Compile>b__6_1
  IL_00A8: newobj 0x0A000C2A  // ::.ctor
  IL_00AD: dup
  IL_00AE: stsfld 0x040014D9  // <>c::<>9__6_1
  IL_00B3: call 0x2B0005DA  // System.Linq.ImmutableArrayExtensions::Where
  IL_00B8: ldsfld 0x040014DA  // <>c::<>9__6_2
  IL_00BD: dup
  IL_00BE: brtrue.s IL_00D7
  IL_00C0: pop
  IL_00C1: ldsfld 0x040014D5  // <>c::<>9
  IL_00C6: ldftn 0x06001621  // <>c::<Compile>b__6_2
  IL_00CC: newobj 0x0A000C2C  // ::.ctor
  IL_00D1: dup
  IL_00D2: stsfld 0x040014DA  // <>c::<>9__6_2
  IL_00D7: call 0x2B0005DB  // System.Linq.Enumerable::Select
  IL_00DC: call 0x2B0005DC  // System.Linq.Enumerable::ToArray
  IL_00E1: stloc.s 4
  IL_00E3: callvirt 0x0A000C2D  // Microsoft.CodeAnalysis.Emit.EmitResult::get_Success
  IL_00E8: brtrue.s IL_00ED
  IL_00EA: ldnull
  IL_00EB: br.s IL_00F3
  IL_00ED: ldloc.3
  IL_00EE: callvirt 0x0A000936  // System.IO.MemoryStream::ToArray
  IL_00F3: ldloc.s 4
  IL_00F5: ldloc.0
  IL_00F6: ldsfld 0x040014DB  // <>c::<>9__6_3
  IL_00FB: dup
  IL_00FC: brtrue.s IL_0115
  IL_00FE: pop
  IL_00FF: ldsfld 0x040014D5  // <>c::<>9
  IL_0104: ldftn 0x06001622  // <>c::<Compile>b__6_3
  IL_010A: newobj 0x0A000C2E  // ::.ctor
  IL_010F: dup
  IL_0110: stsfld 0x040014DB  // <>c::<>9__6_3
  IL_0115: call 0x2B0005DD  // System.Linq.Enumerable::Select
  IL_011A: call 0x2B000003  // System.Linq.Enumerable::ToArray
  IL_011F: newobj 0x060015EA  // RuinaModStudio.Services.CompileResult::.ctor
  IL_0124: stloc.s 8
  IL_0126: leave.s IL_0132
  IL_0128: ldloc.3
  IL_0129: brfalse.s IL_0131
  IL_012B: ldloc.3
  IL_012C: callvirt 0x0A00005F  // System.IDisposable::Dispose
  IL_0131: endfinally
  IL_0132: ldloc.s 8
  IL_0134: ret
.eh.small 2 116 180 296 10 0
.end

.method 0x06001606 RuinaModStudio.Services.OfflineCompiler::Format
.header 0x3013 5 0x1100019b
  IL_0000: ldarg.0
  IL_0001: ldnull
  IL_0002: ldstr 0x700012C1  // ""
  IL_0007: ldnull
  IL_0008: ldloca.s 0
  IL_000A: initobj 0x01000084  // System.Threading.CancellationToken
  IL_0010: ldloc.0
  IL_0011: call 0x0A000C2F  // Microsoft.CodeAnalysis.CSharp.CSharpSyntaxTree::ParseText
  IL_0016: ldloca.s 0
  IL_0018: initobj 0x01000084  // System.Threading.CancellationToken
  IL_001E: ldloc.0
  IL_001F: callvirt 0x0A000C30  // Microsoft.CodeAnalysis.SyntaxTree::GetRoot
  IL_0024: dup
  IL_0025: callvirt 0x0A000C31  // Microsoft.CodeAnalysis.SyntaxNode::get_ContainsDiagnostics
  IL_002A: brfalse.s IL_0037
  IL_002C: ldstr 0x70027933  // "请先解决语法问题再格式化。"
  IL_0031: newobj 0x0A0001F7  // System.IO.InvalidDataException::.ctor
  IL_0036: throw
  IL_0037: ldstr 0x70003AF2  // "    "
  IL_003C: call 0x0A0000CC  // System.Environment::get_NewLine
  IL_0041: ldc.i4.0
  IL_0042: call 0x2B0005DE  // Microsoft.CodeAnalysis.SyntaxNodeExtensions::NormalizeWhitespace
  IL_0047: callvirt 0x0A000C33  // Microsoft.CodeAnalysis.SyntaxNode::ToFullString
  IL_004C: ret
.end

.method 0x06001607 RuinaModStudio.Services.OfflineCompiler::Browse
.header 0x3013 4 0x11000505
  IL_0000: ldarg.0
  IL_0001: ldnull
  IL_0002: call 0x06001604  // RuinaModStudio.Services.OfflineCompiler::References
  IL_0007: stloc.1
  IL_0008: ldstr 0x7002794F  // "Lookup"
  IL_000D: ldnull
  IL_000E: ldloc.1
  IL_000F: ldnull
  IL_0010: call 0x0A000C27  // Microsoft.CodeAnalysis.CSharp.CSharpCompilation::Create
  IL_0015: ldloc.1
  IL_0016: ldsfld 0x040014DC  // <>c::<>9__9_0
  IL_001B: dup
  IL_001C: brtrue.s IL_0035
  IL_001E: pop
  IL_001F: ldsfld 0x040014D5  // <>c::<>9
  IL_0024: ldftn 0x06001623  // <>c::<Browse>b__9_0
  IL_002A: newobj 0x0A000C34  // ::.ctor
  IL_002F: dup
  IL_0030: stsfld 0x040014DC  // <>c::<>9__9_0
  IL_0035: call 0x2B0005DF  // System.Linq.Enumerable::Single
  IL_003A: stloc.2
  IL_003B: ldloc.2
  IL_003C: callvirt 0x0A000C35  // Microsoft.CodeAnalysis.Compilation::GetAssemblyOrModuleSymbol
  IL_0041: castclass 0x01000230  // Microsoft.CodeAnalysis.IAssemblySymbol
  IL_0046: ldloca.s 0
  IL_0048: newobj 0x0A000C36  // ::.ctor
  IL_004D: stfld 0x040014DF  // <>c__DisplayClass9_0::rows
  IL_0052: callvirt 0x0A000C37  // Microsoft.CodeAnalysis.IAssemblySymbol::get_GlobalNamespace
  IL_0057: ldloca.s 0
  IL_0059: call 0x06001608  // RuinaModStudio.Services.OfflineCompiler::<Browse>g__Scan|9_1
  IL_005E: ldloc.0
  IL_005F: ldfld 0x040014DF  // <>c__DisplayClass9_0::rows
  IL_0064: callvirt 0x0A000C38  // ::ToArray
  IL_0069: ret
.end

.method 0x06001608 RuinaModStudio.Services.OfflineCompiler::<Browse>g__Scan|9_1
.header 0x301b 4 0x11000506
  IL_0000: ldarg.0
  IL_0001: callvirt 0x0A000C39  // Microsoft.CodeAnalysis.INamespaceSymbol::GetNamespaceMembers
  IL_0006: callvirt 0x0A000C3A  // ::GetEnumerator
  IL_000B: stloc.0
  IL_000C: br.s IL_001A
  IL_000E: ldloc.0
  IL_000F: callvirt 0x0A000C3B  // ::get_Current
  IL_0014: ldarg.1
  IL_0015: call 0x06001608  // RuinaModStudio.Services.OfflineCompiler::<Browse>g__Scan|9_1
  IL_001A: ldloc.0
  IL_001B: callvirt 0x0A00005D  // System.Collections.IEnumerator::MoveNext
  IL_0020: brtrue.s IL_000E
  IL_0022: leave.s IL_002E
  IL_0024: ldloc.0
  IL_0025: brfalse.s IL_002D
  IL_0027: ldloc.0
  IL_0028: callvirt 0x0A00005F  // System.IDisposable::Dispose
  IL_002D: endfinally
  IL_002E: ldarg.0
  IL_002F: callvirt 0x0A000C3C  // Microsoft.CodeAnalysis.INamespaceOrTypeSymbol::GetTypeMembers
  IL_0034: ldsfld 0x040014DD  // <>c::<>9__9_2
  IL_0039: dup
  IL_003A: brtrue.s IL_0053
  IL_003C: pop
  IL_003D: ldsfld 0x040014D5  // <>c::<>9
  IL_0042: ldftn 0x06001624  // <>c::<Browse>b__9_2
  IL_0048: newobj 0x0A000C3D  // ::.ctor
  IL_004D: dup
  IL_004E: stsfld 0x040014DD  // <>c::<>9__9_2
  IL_0053: call 0x2B0005E0  // System.Linq.ImmutableArrayExtensions::Where
  IL_0058: callvirt 0x0A000C3E  // ::GetEnumerator
  IL_005D: stloc.1
  IL_005E: br IL_0146
  IL_0063: ldloc.1
  IL_0064: callvirt 0x0A000C3F  // ::get_Current
  IL_0069: stloc.2
  IL_006A: ldloc.2
  IL_006B: ldnull
  IL_006C: callvirt 0x0A000C40  // Microsoft.CodeAnalysis.ISymbol::ToDisplayString
  IL_0071: stloc.3
  IL_0072: ldarg.1
  IL_0073: ldfld 0x040014DF  // <>c__DisplayClass9_0::rows
  IL_0078: ldloc.3
  IL_0079: ldstr 0x7000F5B6  // "类型"
  IL_007E: ldloc.2
  IL_007F: callvirt 0x0A000C41  // Microsoft.CodeAnalysis.ISymbol::get_Name
  IL_0084: newobj 0x06001609  // Api::.ctor
  IL_0089: callvirt 0x0A000C42  // ::Add
  IL_008E: ldloc.2
  IL_008F: callvirt 0x0A000C43  // Microsoft.CodeAnalysis.INamespaceOrTypeSymbol::GetMembers
  IL_0094: stloc.s 5
  IL_0096: ldloca.s 5
  IL_0098: call 0x0A000C44  // ::GetEnumerator
  IL_009D: stloc.s 4
  IL_009F: br IL_013A
  IL_00A4: ldloca.s 4
  IL_00A6: call 0x0A000C45  // ::get_Current
  IL_00AB: stloc.s 6
  IL_00AD: ldloc.s 6
  IL_00AF: callvirt 0x0A000C46  // Microsoft.CodeAnalysis.ISymbol::get_DeclaredAccessibility
  IL_00B4: stloc.s 7
  IL_00B6: ldloc.s 7
  IL_00B8: ldc.i4.3
  IL_00B9: beq.s IL_00C2
  IL_00BB: ldloc.s 7
  IL_00BD: ldc.i4.5
  IL_00BE: sub
  IL_00BF: ldc.i4.1
  IL_00C0: bgt.un.s IL_00C7
  IL_00C2: ldc.i4.1
  IL_00C3: stloc.s 8
  IL_00C5: br.s IL_00CA
  IL_00C7: ldc.i4.0
  IL_00C8: stloc.s 8
  IL_00CA: ldloc.s 8
  IL_00CC: brfalse.s IL_013A
  IL_00CE: ldloc.s 6
  IL_00D0: callvirt 0x0A000C47  // Microsoft.CodeAnalysis.ISymbol::get_IsImplicitlyDeclared
  IL_00D5: brtrue.s IL_013A
  IL_00D7: ldloc.s 6
  IL_00D9: isinst 0x01000227  // Microsoft.CodeAnalysis.IMethodSymbol
  IL_00DE: stloc.s 9
  IL_00E0: ldloc.s 9
  IL_00E2: brfalse.s IL_00EF
  IL_00E4: ldloc.s 9
  IL_00E6: callvirt 0x0A000C48  // Microsoft.CodeAnalysis.IMethodSymbol::get_MethodKind
  IL_00EB: ldc.i4.s 10
  IL_00ED: bne.un.s IL_013A
  IL_00EF: ldloc.s 6
  IL_00F1: isinst 0x01000227  // Microsoft.CodeAnalysis.IMethodSymbol
  IL_00F6: brtrue.s IL_010A
  IL_00F8: ldloc.s 6
  IL_00FA: isinst 0x01000238  // Microsoft.CodeAnalysis.IFieldSymbol
  IL_00FF: brtrue.s IL_010A
  IL_0101: ldloc.s 6
  IL_0103: isinst 0x01000239  // Microsoft.CodeAnalysis.IPropertySymbol
  IL_0108: brfalse.s IL_010F
  IL_010A: ldc.i4.1
  IL_010B: stloc.s 8
  IL_010D: br.s IL_0112
  IL_010F: ldc.i4.0
  IL_0110: stloc.s 8
  IL_0112: ldloc.s 8
  IL_0114: brfalse.s IL_013A
  IL_0116: ldarg.1
  IL_0117: ldfld 0x040014DF  // <>c__DisplayClass9_0::rows
  IL_011C: ldloc.3
  IL_011D: ldloc.s 6
  IL_011F: call 0x0A000C49  // Microsoft.CodeAnalysis.SymbolDisplayFormat::get_MinimallyQualifiedFormat
  IL_0124: callvirt 0x0A000C40  // Microsoft.CodeAnalysis.ISymbol::ToDisplayString
  IL_0129: ldloc.s 6
  IL_012B: callvirt 0x0A000C41  // Microsoft.CodeAnalysis.ISymbol::get_Name
  IL_0130: newobj 0x06001609  // Api::.ctor
  IL_0135: callvirt 0x0A000C42  // ::Add
  IL_013A: ldloca.s 4
  IL_013C: call 0x0A000C4A  // ::MoveNext
  IL_0141: brtrue IL_00A4
  IL_0146: ldloc.1
  IL_0147: callvirt 0x0A00005D  // System.Collections.IEnumerator::MoveNext
  IL_014C: brtrue IL_0063
  IL_0151: leave.s IL_015D
  IL_0153: ldloc.1
  IL_0154: brfalse.s IL_015C
  IL_0156: ldloc.1
  IL_0157: callvirt 0x0A00005F  // System.IDisposable::Dispose
  IL_015C: endfinally
  IL_015D: ret
.eh.small 2 12 24 36 10 0
.eh.small 2 94 245 339 10 0
.end

.method 0x06001609 Api::.ctor
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x040014D1  // Api::<Type>k__BackingField
  IL_0007: ldarg.0
  IL_0008: ldarg.2
  IL_0009: stfld 0x040014D2  // Api::<Label>k__BackingField
  IL_000E: ldarg.0
  IL_000F: ldarg.3
  IL_0010: stfld 0x040014D3  // Api::<Name>k__BackingField
  IL_0015: ldarg.0
  IL_0016: call 0x0A000008  // System.Object::.ctor
  IL_001B: ret
.end

.method 0x0600160A Api::get_EqualityContract
.header 0x2 8 0x0
  IL_0000: ldtoken 0x020003C0  // Api
  IL_0005: call 0x0A000083  // System.Type::GetTypeFromHandle
  IL_000A: ret
.end

.method 0x0600160B Api::get_Type
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x040014D1  // Api::<Type>k__BackingField
  IL_0006: ret
.end

.method 0x0600160C Api::set_Type
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x040014D1  // Api::<Type>k__BackingField
  IL_0007: ret
.end

.method 0x0600160D Api::get_Label
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x040014D2  // Api::<Label>k__BackingField
  IL_0006: ret
.end

.method 0x0600160E Api::set_Label
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x040014D2  // Api::<Label>k__BackingField
  IL_0007: ret
.end

.method 0x0600160F Api::get_Name
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x040014D3  // Api::<Name>k__BackingField
  IL_0006: ret
.end

.method 0x06001610 Api::set_Name
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x040014D3  // Api::<Name>k__BackingField
  IL_0007: ret
.end

.method 0x06001611 Api::ToString
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x0600160B  // Api::get_Type
  IL_0006: ldstr 0x70003812  // "   ·   "
  IL_000B: ldarg.0
  IL_000C: call 0x0600160D  // Api::get_Label
  IL_0011: call 0x0A00016E  // System.String::Concat
  IL_0016: ret
.end

.method 0x06001612 Api::PrintMembers
.header 0x3013 2 0x0
  IL_0000: call 0x0A000177  // System.Runtime.CompilerServices.RuntimeHelpers::EnsureSufficientExecutionStack
  IL_0005: ldarg.1
  IL_0006: ldstr 0x7001FBEE  // "Type = "
  IL_000B: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0010: pop
  IL_0011: ldarg.1
  IL_0012: ldarg.0
  IL_0013: call 0x0600160B  // Api::get_Type
  IL_0018: callvirt 0x0A000178  // System.Text.StringBuilder::Append
  IL_001D: pop
  IL_001E: ldarg.1
  IL_001F: ldstr 0x7000DFDA  // ", Label = "
  IL_0024: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0029: pop
  IL_002A: ldarg.1
  IL_002B: ldarg.0
  IL_002C: call 0x0600160D  // Api::get_Label
  IL_0031: callvirt 0x0A000178  // System.Text.StringBuilder::Append
  IL_0036: pop
  IL_0037: ldarg.1
  IL_0038: ldstr 0x7001F87E  // ", Name = "
  IL_003D: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0042: pop
  IL_0043: ldarg.1
  IL_0044: ldarg.0
  IL_0045: call 0x0600160F  // Api::get_Name
  IL_004A: callvirt 0x0A000178  // System.Text.StringBuilder::Append
  IL_004F: pop
  IL_0050: ldc.i4.1
  IL_0051: ret
.end

.method 0x06001613 Api::op_Inequality
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: call 0x06001614  // Api::op_Equality
  IL_0007: ldc.i4.0
  IL_0008: ceq
  IL_000A: ret
.end

.method 0x06001614 Api::op_Equality
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: beq.s IL_0011
  IL_0004: ldarg.0
  IL_0005: brfalse.s IL_000F
  IL_0007: ldarg.0
  IL_0008: ldarg.1
  IL_0009: callvirt 0x06001617  // Api::Equals
  IL_000E: ret
  IL_000F: ldc.i4.0
  IL_0010: ret
  IL_0011: ldc.i4.1
  IL_0012: ret
.end

.method 0x06001615 Api::GetHashCode
.header 0x3013 3 0x0
  IL_0000: call 0x0A000179  // ::get_Default
  IL_0005: ldarg.0
  IL_0006: call 0x0600160A  // Api::get_EqualityContract
  IL_000B: callvirt 0x0A00017A  // ::GetHashCode
  IL_0010: ldc.i4 -1521134295
  IL_0015: mul
  IL_0016: call 0x0A00017B  // ::get_Default
  IL_001B: ldarg.0
  IL_001C: ldfld 0x040014D1  // Api::<Type>k__BackingField
  IL_0021: callvirt 0x0A00017C  // ::GetHashCode
  IL_0026: add
  IL_0027: ldc.i4 -1521134295
  IL_002C: mul
  IL_002D: call 0x0A00017B  // ::get_Default
  IL_0032: ldarg.0
  IL_0033: ldfld 0x040014D2  // Api::<Label>k__BackingField
  IL_0038: callvirt 0x0A00017C  // ::GetHashCode
  IL_003D: add
  IL_003E: ldc.i4 -1521134295
  IL_0043: mul
  IL_0044: call 0x0A00017B  // ::get_Default
  IL_0049: ldarg.0
  IL_004A: ldfld 0x040014D3  // Api::<Name>k__BackingField
  IL_004F: callvirt 0x0A00017C  // ::GetHashCode
  IL_0054: add
  IL_0055: ret
.end

.method 0x06001616 Api::Equals
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: isinst 0x020003C0  // Api
  IL_0007: call 0x06001617  // Api::Equals
  IL_000C: ret
.end

.method 0x06001617 Api::Equals
.header 0x3013 3 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: beq.s IL_0063
  IL_0004: ldarg.1
  IL_0005: brfalse.s IL_0061
  IL_0007: ldarg.0
  IL_0008: call 0x0600160A  // Api::get_EqualityContract
  IL_000D: ldarg.1
  IL_000E: callvirt 0x0600160A  // Api::get_EqualityContract
  IL_0013: call 0x0A00017F  // System.Type::op_Equality
  IL_0018: brfalse.s IL_0061
  IL_001A: call 0x0A00017B  // ::get_Default
  IL_001F: ldarg.0
  IL_0020: ldfld 0x040014D1  // Api::<Type>k__BackingField
  IL_0025: ldarg.1
  IL_0026: ldfld 0x040014D1  // Api::<Type>k__BackingField
  IL_002B: callvirt 0x0A000180  // ::Equals
  IL_0030: brfalse.s IL_0061
  IL_0032: call 0x0A00017B  // ::get_Default
  IL_0037: ldarg.0
  IL_0038: ldfld 0x040014D2  // Api::<Label>k__BackingField
  IL_003D: ldarg.1
  IL_003E: ldfld 0x040014D2  // Api::<Label>k__BackingField
  IL_0043: callvirt 0x0A000180  // ::Equals
  IL_0048: brfalse.s IL_0061
  IL_004A: call 0x0A00017B  // ::get_Default
  IL_004F: ldarg.0
  IL_0050: ldfld 0x040014D3  // Api::<Name>k__BackingField
  IL_0055: ldarg.1
  IL_0056: ldfld 0x040014D3  // Api::<Name>k__BackingField
  IL_005B: callvirt 0x0A000180  // ::Equals
  IL_0060: ret
  IL_0061: ldc.i4.0
  IL_0062: ret
  IL_0063: ldc.i4.1
  IL_0064: ret
.end

.method 0x06001618 Api::<Clone>$
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: newobj 0x06001619  // Api::.ctor
  IL_0006: ret
.end

.method 0x06001619 Api::.ctor
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x0A000008  // System.Object::.ctor
  IL_0006: ldarg.0
  IL_0007: ldarg.1
  IL_0008: ldfld 0x040014D1  // Api::<Type>k__BackingField
  IL_000D: stfld 0x040014D1  // Api::<Type>k__BackingField
  IL_0012: ldarg.0
  IL_0013: ldarg.1
  IL_0014: ldfld 0x040014D2  // Api::<Label>k__BackingField
  IL_0019: stfld 0x040014D2  // Api::<Label>k__BackingField
  IL_001E: ldarg.0
  IL_001F: ldarg.1
  IL_0020: ldfld 0x040014D3  // Api::<Name>k__BackingField
  IL_0025: stfld 0x040014D3  // Api::<Name>k__BackingField
  IL_002A: ret
.end

.method 0x0600161A Api::Deconstruct
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: ldarg.0
  IL_0002: call 0x0600160B  // Api::get_Type
  IL_0007: stind.ref
  IL_0008: ldarg.2
  IL_0009: ldarg.0
  IL_000A: call 0x0600160D  // Api::get_Label
  IL_000F: stind.ref
  IL_0010: ldarg.3
  IL_0011: ldarg.0
  IL_0012: call 0x0600160F  // Api::get_Name
  IL_0017: stind.ref
  IL_0018: ret
.end

.method 0x0600161B <>c::.cctor
.header 0x2 8 0x0
  IL_0000: newobj 0x0600161C  // <>c::.ctor
  IL_0005: stsfld 0x040014D5  // <>c::<>9
  IL_000A: ret
.end

.method 0x0600161E <>c::<References>b__5_1
.header 0x3013 3 0x11000507
  IL_0000: ldarg.1
  IL_0001: ldloca.s 0
  IL_0003: initobj 0x0100023A  // Microsoft.CodeAnalysis.MetadataReferenceProperties
  IL_0009: ldloc.0
  IL_000A: ldnull
  IL_000B: call 0x0A000C4B  // Microsoft.CodeAnalysis.MetadataReference::CreateFromFile
  IL_0010: ret
.end

.method 0x0600161F <>c::<Compile>b__6_0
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

.method 0x06001620 <>c::<Compile>b__6_1
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: callvirt 0x0A000C4C  // Microsoft.CodeAnalysis.Diagnostic::get_Severity
  IL_0006: ldc.i4.2
  IL_0007: clt
  IL_0009: ldc.i4.0
  IL_000A: ceq
  IL_000C: ret
.end

.method 0x06001621 <>c::<Compile>b__6_2
.header 0x3013 7 0x11000508
  IL_0000: ldarg.1
  IL_0001: callvirt 0x0A000C4D  // Microsoft.CodeAnalysis.Diagnostic::get_Location
  IL_0006: callvirt 0x0A000C4E  // Microsoft.CodeAnalysis.Location::GetLineSpan
  IL_000B: stloc.0
  IL_000C: ldloca.s 0
  IL_000E: call 0x0A000C4F  // Microsoft.CodeAnalysis.FileLinePositionSpan::get_StartLinePosition
  IL_0013: stloc.1
  IL_0014: ldloca.s 0
  IL_0016: call 0x0A000C50  // Microsoft.CodeAnalysis.FileLinePositionSpan::get_Path
  IL_001B: dup
  IL_001C: brtrue.s IL_0024
  IL_001E: pop
  IL_001F: ldstr 0x700012C1  // ""
  IL_0024: ldloca.s 1
  IL_0026: call 0x0A000C51  // Microsoft.CodeAnalysis.Text.LinePosition::get_Line
  IL_002B: ldc.i4.1
  IL_002C: add
  IL_002D: ldloca.s 1
  IL_002F: call 0x0A000C52  // Microsoft.CodeAnalysis.Text.LinePosition::get_Character
  IL_0034: ldc.i4.1
  IL_0035: add
  IL_0036: ldarg.1
  IL_0037: callvirt 0x0A000C53  // Microsoft.CodeAnalysis.Diagnostic::get_Id
  IL_003C: ldstr 0x70004E46  // "  "
  IL_0041: ldarg.1
  IL_0042: ldnull
  IL_0043: callvirt 0x0A000C54  // Microsoft.CodeAnalysis.Diagnostic::GetMessage
  IL_0048: call 0x0A00016E  // System.String::Concat
  IL_004D: ldarg.1
  IL_004E: callvirt 0x0A000C4C  // Microsoft.CodeAnalysis.Diagnostic::get_Severity
  IL_0053: ldc.i4.3
  IL_0054: ceq
  IL_0056: newobj 0x060015D4  // RuinaModStudio.Services.CompileIssue::.ctor
  IL_005B: ret
.end

.method 0x06001622 <>c::<Compile>b__6_3
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: callvirt 0x0A000C55  // Microsoft.CodeAnalysis.MetadataReference::get_Display
  IL_0006: call 0x0A0000E0  // System.IO.Path::GetFileName
  IL_000B: dup
  IL_000C: brtrue.s IL_0014
  IL_000E: pop
  IL_000F: ldstr 0x700012C1  // ""
  IL_0014: ret
.end

.method 0x06001623 <>c::<Browse>b__9_0
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: callvirt 0x0A000C55  // Microsoft.CodeAnalysis.MetadataReference::get_Display
  IL_0006: call 0x0A0000E0  // System.IO.Path::GetFileName
  IL_000B: ldstr 0x700278E5  // "Assembly-CSharp.dll"
  IL_0010: call 0x0A000062  // System.String::op_Equality
  IL_0015: ret
.end

.method 0x06001624 <>c::<Browse>b__9_2
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: callvirt 0x0A000C46  // Microsoft.CodeAnalysis.ISymbol::get_DeclaredAccessibility
  IL_0006: ldc.i4.6
  IL_0007: ceq
  IL_0009: ret
.end

.method 0x06001626 <>c__DisplayClass5_0::<References>b__0
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x040014DE  // <>c__DisplayClass5_0::dir
  IL_0006: ldarg.1
  IL_0007: call 0x0A00010B  // System.IO.Path::Combine
  IL_000C: ret
.end
