
.method 0x06001746 RuinaModStudio.Services.ProjectSearchService::SearchAsync
.header 0x3013 2 0x1100052a
  IL_0000: newobj 0x0600174E  // <>c__DisplayClass5_0::.ctor
  IL_0005: stloc.0
  IL_0006: ldloc.0
  IL_0007: ldarg.0
  IL_0008: stfld 0x0400155B  // <>c__DisplayClass5_0::project
  IL_000D: ldloc.0
  IL_000E: ldarg.1
  IL_000F: stfld 0x0400155C  // <>c__DisplayClass5_0::query
  IL_0014: ldloc.0
  IL_0015: ldarg.2
  IL_0016: stfld 0x0400155D  // <>c__DisplayClass5_0::token
  IL_001B: ldloc.0
  IL_001C: ldftn 0x0600174F  // <>c__DisplayClass5_0::<SearchAsync>b__0
  IL_0022: newobj 0x0A000CA2  // ::.ctor
  IL_0027: ldloc.0
  IL_0028: ldfld 0x0400155D  // <>c__DisplayClass5_0::token
  IL_002D: call 0x2B0005F7  // System.Threading.Tasks.Task::Run
  IL_0032: ret
.end

.method 0x06001747 RuinaModStudio.Services.ProjectSearchService::Search
.header 0x301b 6 0x1100052b
  IL_0000: ldarg.1
  IL_0001: callvirt 0x06001707  // RuinaModStudio.Services.ProjectSearchQuery::get_Text
  IL_0006: call 0x0A0000F8  // System.String::IsNullOrWhiteSpace
  IL_000B: brtrue.s IL_0024
  IL_000D: ldarg.1
  IL_000E: callvirt 0x06001707  // RuinaModStudio.Services.ProjectSearchQuery::get_Text
  IL_0013: call 0x0A000CA4  // System.MemoryExtensions::AsSpan
  IL_0018: ldc.i4.s 13
  IL_001A: ldc.i4.s 10
  IL_001C: call 0x2B0005F8  // System.MemoryExtensions::IndexOfAny
  IL_0021: ldc.i4.0
  IL_0022: blt.s IL_002F
  IL_0024: ldstr 0x7002973E  // "请输入单行搜索文本。"
  IL_0029: newobj 0x0A00099B  // System.ArgumentException::.ctor
  IL_002E: throw
  IL_002F: ldarg.1
  IL_0030: callvirt 0x06001707  // RuinaModStudio.Services.ProjectSearchQuery::get_Text
  IL_0035: callvirt 0x0A0000D0  // System.String::get_Length
  IL_003A: ldc.i4 512
  IL_003F: ble.s IL_007C
  IL_0041: ldloca.s 7
  IL_0043: ldc.i4.s 14
  IL_0045: ldc.i4.1
  IL_0046: call 0x0A0000C7  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::.ctor
  IL_004B: ldloca.s 7
  IL_004D: ldstr 0x70029754  // "搜索文本不能超过 "
  IL_0052: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_0057: ldloca.s 7
  IL_0059: ldc.i4 512
  IL_005E: call 0x2B000006  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_0063: ldloca.s 7
  IL_0065: ldstr 0x70029768  // " 个字符。"
  IL_006A: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_006F: ldloca.s 7
  IL_0071: call 0x0A0000CE  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::ToStringAndClear
  IL_0076: newobj 0x0A00099B  // System.ArgumentException::.ctor
  IL_007B: throw
  IL_007C: ldarg.0
  IL_007D: call 0x2B00000A  // System.Array::Empty
  IL_0082: call 0x06000D22  // RuinaModStudio.Services.ModProjectService::ProjectPath
  IL_0087: stloc.0
  IL_0088: newobj 0x0A00016A  // ::.ctor
  IL_008D: stloc.1
  IL_008E: ldloc.0
  IL_008F: call 0x06000D23  // RuinaModStudio.Services.ModProjectService::EnumerateProjectFiles
  IL_0094: callvirt 0x0A00028A  // ::GetEnumerator
  IL_0099: stloc.s 8
  IL_009B: br IL_018F
  IL_00A0: ldloc.s 8
  IL_00A2: callvirt 0x0A00028B  // ::get_Current
  IL_00A7: stloc.s 9
  IL_00A9: ldarga.s 2
  IL_00AB: call 0x0A000779  // System.Threading.CancellationToken::ThrowIfCancellationRequested
  IL_00B0: ldloc.s 9
  IL_00B2: call 0x0A0002F9  // System.IO.Path::GetExtension
  IL_00B7: callvirt 0x0A0002FA  // System.String::ToLowerInvariant
  IL_00BC: stloc.s 13
  IL_00BE: ldloc.s 13
  IL_00C0: ldstr 0x70002928  // ".xml"
  IL_00C5: call 0x0A000062  // System.String::op_Equality
  IL_00CA: brtrue.s IL_00EA
  IL_00CC: ldloc.s 13
  IL_00CE: ldstr 0x70003C70  // ".txt"
  IL_00D3: call 0x0A000062  // System.String::op_Equality
  IL_00D8: brtrue.s IL_00F4
  IL_00DA: ldloc.s 13
  IL_00DC: ldstr 0x70002920  // ".cs"
  IL_00E1: call 0x0A000062  // System.String::op_Equality
  IL_00E6: brtrue.s IL_00FE
  IL_00E8: br.s IL_0108
  IL_00EA: ldc.i4.1
  IL_00EB: newobj 0x0A000CA6  // ::.ctor
  IL_00F0: stloc.s 12
  IL_00F2: br.s IL_0114
  IL_00F4: ldc.i4.2
  IL_00F5: newobj 0x0A000CA6  // ::.ctor
  IL_00FA: stloc.s 12
  IL_00FC: br.s IL_0114
  IL_00FE: ldc.i4.3
  IL_00FF: newobj 0x0A000CA6  // ::.ctor
  IL_0104: stloc.s 12
  IL_0106: br.s IL_0114
  IL_0108: ldloca.s 14
  IL_010A: initobj 0x1B000409
  IL_0110: ldloc.s 14
  IL_0112: stloc.s 12
  IL_0114: ldloc.s 12
  IL_0116: stloc.s 10
  IL_0118: ldloca.s 10
  IL_011A: call 0x0A000CA7  // ::get_HasValue
  IL_011F: brfalse.s IL_018F
  IL_0121: ldarg.1
  IL_0122: callvirt 0x06001709  // RuinaModStudio.Services.ProjectSearchQuery::get_Scope
  IL_0127: brfalse.s IL_0146
  IL_0129: ldarg.1
  IL_012A: callvirt 0x06001709  // RuinaModStudio.Services.ProjectSearchQuery::get_Scope
  IL_012F: ldloc.s 10
  IL_0131: stloc.s 12
  IL_0133: ldloca.s 12
  IL_0135: call 0x0A000CA8  // ::GetValueOrDefault
  IL_013A: ceq
  IL_013C: ldloca.s 12
  IL_013E: call 0x0A000CA7  // ::get_HasValue
  IL_0143: and
  IL_0144: brfalse.s IL_018F
  IL_0146: ldloc.0
  IL_0147: ldloc.s 9
  IL_0149: call 0x0A000353  // System.IO.Path::GetRelativePath
  IL_014E: stloc.s 11
  IL_0150: call 0x0A0000B8  // System.OperatingSystem::IsWindows
  IL_0155: brtrue.s IL_0162
  IL_0157: ldloc.s 11
  IL_0159: ldc.i4.s 92
  IL_015B: callvirt 0x0A0008D5  // System.String::Contains
  IL_0160: brtrue.s IL_018F
  IL_0162: ldloc.s 11
  IL_0164: ldsfld 0x0A000477  // System.IO.Path::DirectorySeparatorChar
  IL_0169: ldc.i4.0
  IL_016A: callvirt 0x0A0001F6  // System.String::Split
  IL_016F: ldsfld 0x04001554  // RuinaModStudio.Services.ProjectSearchService::ExtraCaches
  IL_0174: dup
  IL_0175: ldvirtftn 0x0A00024C  // ::Contains
  IL_017B: newobj 0x0A0000B3  // ::.ctor
  IL_0180: call 0x2B00002E  // System.Linq.Enumerable::Any
  IL_0185: brtrue.s IL_018F
  IL_0187: ldloc.1
  IL_0188: ldloc.s 11
  IL_018A: callvirt 0x0A0001FA  // ::Add
  IL_018F: ldloc.s 8
  IL_0191: callvirt 0x0A00005D  // System.Collections.IEnumerator::MoveNext
  IL_0196: brtrue IL_00A0
  IL_019B: leave.s IL_01A9
  IL_019D: ldloc.s 8
  IL_019F: brfalse.s IL_01A8
  IL_01A1: ldloc.s 8
  IL_01A3: callvirt 0x0A00005F  // System.IDisposable::Dispose
  IL_01A8: endfinally
  IL_01A9: newobj 0x0A000CA9  // ::.ctor
  IL_01AE: stloc.2
  IL_01AF: ldc.i4 16384
  IL_01B4: newarr 0x01000086  // System.Char
  IL_01B9: stloc.3
  IL_01BA: ldc.i4.0
  IL_01BB: stloc.s 4
  IL_01BD: ldc.i4.0
  IL_01BE: stloc.s 5
  IL_01C0: ldc.i4.0
  IL_01C1: stloc.s 6
  IL_01C3: ldloc.1
  IL_01C4: call 0x0A000241  // System.StringComparer::get_OrdinalIgnoreCase
  IL_01C9: call 0x2B0001D7  // System.Linq.Enumerable::Order
  IL_01CE: ldsfld 0x0400155A  // <>c::<>9__6_0
  IL_01D3: dup
  IL_01D4: brtrue.s IL_01ED
  IL_01D6: pop
  IL_01D7: ldsfld 0x04001559  // <>c::<>9
  IL_01DC: ldftn 0x0600174D  // <>c::<Search>b__6_0
  IL_01E2: newobj 0x0A0001F0  // ::.ctor
  IL_01E7: dup
  IL_01E8: stsfld 0x0400155A  // <>c::<>9__6_0
  IL_01ED: call 0x0A0005BE  // System.StringComparer::get_Ordinal
  IL_01F2: call 0x2B0004FC  // System.Linq.Enumerable::ThenBy
  IL_01F7: callvirt 0x0A00028A  // ::GetEnumerator
  IL_01FC: stloc.s 8
  IL_01FE: br IL_02FB
  IL_0203: ldloc.s 8
  IL_0205: callvirt 0x0A00028B  // ::get_Current
  IL_020A: stloc.s 15
  IL_020C: ldarga.s 2
  IL_020E: call 0x0A000779  // System.Threading.CancellationToken::ThrowIfCancellationRequested
  IL_0213: ldloc.2
  IL_0214: callvirt 0x0A000CAA  // ::get_Count
  IL_0219: stloc.s 16
  IL_021B: ldarg.0
  IL_021C: ldc.i4.1
  IL_021D: newarr 0x01000006  // System.String
  IL_0222: dup
  IL_0223: ldc.i4.0
  IL_0224: ldloc.s 15
  IL_0226: stelem.ref
  IL_0227: call 0x06000D22  // RuinaModStudio.Services.ModProjectService::ProjectPath
  IL_022C: call 0x0A0009F9  // System.IO.File::OpenText
  IL_0231: stloc.s 17
  IL_0233: ldloc.s 17
  IL_0235: callvirt 0x0A000CAB  // System.IO.StreamReader::get_BaseStream
  IL_023A: callvirt 0x0A0008F7  // System.IO.Stream::get_Length
  IL_023F: ldc.i4 2147483647
  IL_0244: conv.i8
  IL_0245: blt.s IL_0252
  IL_0247: ldloc.s 6
  IL_0249: ldc.i4.1
  IL_024A: add
  IL_024B: stloc.s 6
  IL_024D: leave IL_02FB
  IL_0252: ldloc.s 17
  IL_0254: ldloc.3
  IL_0255: ldloc.s 15
  IL_0257: ldarg.1
  IL_0258: ldloc.2
  IL_0259: ldarg.2
  IL_025A: call 0x06001748  // RuinaModStudio.Services.ProjectSearchService::Scan
  IL_025F: stloc.s 18
  IL_0261: ldloc.s 18
  IL_0263: brtrue.s IL_026A
  IL_0265: leave IL_02FB
  IL_026A: ldloc.s 4
  IL_026C: ldc.i4.1
  IL_026D: add
  IL_026E: stloc.s 4
  IL_0270: ldloc.2
  IL_0271: callvirt 0x0A000CAA  // ::get_Count
  IL_0276: ldloc.s 16
  IL_0278: ble.s IL_0280
  IL_027A: ldloc.s 5
  IL_027C: ldc.i4.1
  IL_027D: add
  IL_027E: stloc.s 5
  IL_0280: ldloc.s 18
  IL_0282: ldc.i4.2
  IL_0283: bne.un.s IL_0299
  IL_0285: ldloc.2
  IL_0286: ldloc.s 4
  IL_0288: ldloc.s 5
  IL_028A: ldloc.s 6
  IL_028C: ldc.i4.1
  IL_028D: newobj 0x06001730  // RuinaModStudio.Services.ProjectSearchReport::.ctor
  IL_0292: stloc.s 19
  IL_0294: leave IL_0323
  IL_0299: leave.s IL_02A7
  IL_029B: ldloc.s 17
  IL_029D: brfalse.s IL_02A6
  IL_029F: ldloc.s 17
  IL_02A1: callvirt 0x0A00005F  // System.IDisposable::Dispose
  IL_02A6: endfinally
  IL_02A7: leave.s IL_02FB
  IL_02A9: isinst 0x01000059  // System.Exception
  IL_02AE: dup
  IL_02AF: brtrue.s IL_02B5
  IL_02B1: pop
  IL_02B2: ldc.i4.0
  IL_02B3: br.s IL_02DF
  IL_02B5: stloc.s 20
  IL_02B7: ldloc.s 20
  IL_02B9: isinst 0x01000134  // System.IO.IOException
  IL_02BE: brtrue.s IL_02D2
  IL_02C0: ldloc.s 20
  IL_02C2: isinst 0x01000149  // System.UnauthorizedAccessException
  IL_02C7: brtrue.s IL_02D2
  IL_02C9: ldloc.s 20
  IL_02CB: isinst 0x01000078  // System.IO.InvalidDataException
  IL_02D0: brfalse.s IL_02D7
  IL_02D2: ldc.i4.1
  IL_02D3: stloc.s 21
  IL_02D5: br.s IL_02DA
  IL_02D7: ldc.i4.0
  IL_02D8: stloc.s 21
  IL_02DA: ldloc.s 21
  IL_02DC: ldc.i4.0
  IL_02DD: cgt.un
  IL_02DF: endfilter
  IL_02E1: pop
  IL_02E2: ldloc.2
  IL_02E3: ldloc.s 16
  IL_02E5: ldloc.2
  IL_02E6: callvirt 0x0A000CAA  // ::get_Count
  IL_02EB: ldloc.s 16
  IL_02ED: sub
  IL_02EE: callvirt 0x0A000CAC  // ::RemoveRange
  IL_02F3: ldloc.s 6
  IL_02F5: ldc.i4.1
  IL_02F6: add
  IL_02F7: stloc.s 6
  IL_02F9: leave.s IL_02FB
  IL_02FB: ldloc.s 8
  IL_02FD: callvirt 0x0A00005D  // System.Collections.IEnumerator::MoveNext
  IL_0302: brtrue IL_0203
  IL_0307: leave.s IL_0315
  IL_0309: ldloc.s 8
  IL_030B: brfalse.s IL_0314
  IL_030D: ldloc.s 8
  IL_030F: callvirt 0x0A00005F  // System.IDisposable::Dispose
  IL_0314: endfinally
  IL_0315: ldloc.2
  IL_0316: ldloc.s 4
  IL_0318: ldloc.s 5
  IL_031A: ldloc.s 6
  IL_031C: ldc.i4.0
  IL_031D: newobj 0x06001730  // RuinaModStudio.Services.ProjectSearchReport::.ctor
  IL_0322: ret
  IL_0323: ldloc.s 19
  IL_0325: ret
.eh.fat 2 155 258 413 12 0
.eh.fat 2 563 104 667 12 0
.eh.fat 1 539 142 737 26 681
.eh.fat 2 510 267 777 12 0
.end

.method 0x06001748 RuinaModStudio.Services.ProjectSearchService::Scan
.header 0x3013 7 0x1100052c
  IL_0000: ldarg.3
  IL_0001: callvirt 0x0600170B  // RuinaModStudio.Services.ProjectSearchQuery::get_CaseSensitive
  IL_0006: brtrue.s IL_000B
  IL_0008: ldc.i4.5
  IL_0009: br.s IL_000C
  IL_000B: ldc.i4.4
  IL_000C: stloc.0
  IL_000D: ldarg.2
  IL_000E: ldstr 0x70003C70  // ".txt"
  IL_0013: ldc.i4.5
  IL_0014: callvirt 0x0A000354  // System.String::EndsWith
  IL_0019: brfalse.s IL_0044
  IL_001B: ldarg.2
  IL_001C: ldstr 0x7001C5A1  // "LocalizeManager"
  IL_0021: call 0x0A000476  // System.String::op_Implicit
  IL_0026: ldsfld 0x0A000477  // System.IO.Path::DirectorySeparatorChar
  IL_002B: stloc.s 8
  IL_002D: ldloca.s 8
  IL_002F: newobj 0x0A000478  // ::.ctor
  IL_0034: call 0x0A000479  // System.String::Concat
  IL_0039: ldc.i4.5
  IL_003A: callvirt 0x0A0006EB  // System.String::StartsWith
  IL_003F: ldc.i4.0
  IL_0040: ceq
  IL_0042: br.s IL_0045
  IL_0044: ldc.i4.0
  IL_0045: stloc.s 7
  IL_0047: ldloc.s 7
  IL_0049: brfalse.s IL_0091
  IL_004B: ldarg.2
  IL_004C: call 0x0A0000E0  // System.IO.Path::GetFileName
  IL_0051: callvirt 0x0A0002FA  // System.String::ToLowerInvariant
  IL_0056: stloc.s 9
  IL_0058: ldloc.s 9
  IL_005A: ldstr 0x70029774  // "_battlecards.txt"
  IL_005F: call 0x0A000062  // System.String::op_Equality
  IL_0064: brtrue.s IL_0082
  IL_0066: ldloc.s 9
  IL_0068: ldstr 0x70029796  // "_books.txt"
  IL_006D: call 0x0A000062  // System.String::op_Equality
  IL_0072: brtrue.s IL_0082
  IL_0074: ldloc.s 9
  IL_0076: ldstr 0x700297AC  // "_passivedesc.txt"
  IL_007B: call 0x0A000062  // System.String::op_Equality
  IL_0080: brfalse.s IL_0087
  IL_0082: ldc.i4.1
  IL_0083: stloc.s 10
  IL_0085: br.s IL_008A
  IL_0087: ldc.i4.0
  IL_0088: stloc.s 10
  IL_008A: ldloc.s 10
  IL_008C: ldc.i4.0
  IL_008D: ceq
  IL_008F: stloc.s 7
  IL_0091: ldloc.s 7
  IL_0093: stloc.1
  IL_0094: ldc.i4.1
  IL_0095: stloc.2
  IL_0096: ldc.i4.1
  IL_0097: stloc.3
  IL_0098: ldc.i4.0
  IL_0099: stloc.s 4
  IL_009B: ldc.i4.0
  IL_009C: stloc.s 5
  IL_009E: ldc.i4.0
  IL_009F: stloc.s 6
  IL_00A1: ldarga.s 5
  IL_00A3: call 0x0A000779  // System.Threading.CancellationToken::ThrowIfCancellationRequested
  IL_00A8: ldarg.0
  IL_00A9: ldarg.1
  IL_00AA: ldloc.s 4
  IL_00AC: ldarg.1
  IL_00AD: ldlen
  IL_00AE: conv.i4
  IL_00AF: ldloc.s 4
  IL_00B1: sub
  IL_00B2: callvirt 0x0A000CAD  // System.IO.TextReader::ReadBlock
  IL_00B7: stloc.s 11
  IL_00B9: ldloc.s 11
  IL_00BB: brtrue.s IL_00C4
  IL_00BD: ldloc.1
  IL_00BE: brtrue.s IL_00C2
  IL_00C0: ldc.i4.1
  IL_00C1: ret
  IL_00C2: ldc.i4.0
  IL_00C3: ret
  IL_00C4: ldarg.1
  IL_00C5: ldc.i4.0
  IL_00C6: ldloc.s 4
  IL_00C8: ldloc.s 11
  IL_00CA: add
  IL_00CB: call 0x2B0005F9  // System.MemoryExtensions::AsSpan
  IL_00D0: stloc.s 12
  IL_00D2: ldloc.1
  IL_00D3: brfalse.s IL_00F8
  IL_00D5: ldloc.s 12
  IL_00D7: call 0x0A000CAE  // System.MemoryExtensions::TrimStart
  IL_00DC: stloc.s 13
  IL_00DE: ldloca.s 13
  IL_00E0: call 0x0A000CAF  // ::get_IsEmpty
  IL_00E5: brtrue.s IL_00F8
  IL_00E7: ldloca.s 13
  IL_00E9: ldc.i4.0
  IL_00EA: call 0x0A000CB0  // ::get_Item
  IL_00EF: ldind.u2
  IL_00F0: ldc.i4.s 60
  IL_00F2: beq.s IL_00F6
  IL_00F4: ldc.i4.0
  IL_00F5: ret
  IL_00F6: ldc.i4.0
  IL_00F7: stloc.1
  IL_00F8: ldc.i4.0
  IL_00F9: stloc.s 4
  IL_00FB: br IL_0243
  IL_0100: ldloc.s 12
  IL_0102: call 0x0A000CB1  // ::op_Implicit
  IL_0107: ldc.i4.s 13
  IL_0109: ldc.i4.s 10
  IL_010B: call 0x2B0005F8  // System.MemoryExtensions::IndexOfAny
  IL_0110: stloc.s 14
  IL_0112: ldloc.s 14
  IL_0114: ldc.i4.0
  IL_0115: blt.s IL_0123
  IL_0117: ldloca.s 12
  IL_0119: ldc.i4.0
  IL_011A: ldloc.s 14
  IL_011C: call 0x0A000CB2  // ::Slice
  IL_0121: br.s IL_0125
  IL_0123: ldloc.s 12
  IL_0125: stloc.s 15
  IL_0127: ldloc.s 6
  IL_0129: brtrue.s IL_0145
  IL_012B: ldloc.s 15
  IL_012D: call 0x0A000CB1  // ::op_Implicit
  IL_0132: ldarg.3
  IL_0133: callvirt 0x06001707  // RuinaModStudio.Services.ProjectSearchQuery::get_Text
  IL_0138: call 0x0A000CA4  // System.MemoryExtensions::AsSpan
  IL_013D: ldloc.0
  IL_013E: call 0x0A000CB3  // System.MemoryExtensions::IndexOf
  IL_0143: br.s IL_0146
  IL_0145: ldc.i4.m1
  IL_0146: stloc.s 16
  IL_0148: ldloc.s 16
  IL_014A: ldc.i4.0
  IL_014B: blt.s IL_01AA
  IL_014D: ldloc.s 14
  IL_014F: ldc.i4.0
  IL_0150: bge.s IL_0174
  IL_0152: ldloc.s 16
  IL_0154: ldarg.3
  IL_0155: callvirt 0x06001707  // RuinaModStudio.Services.ProjectSearchQuery::get_Text
  IL_015A: callvirt 0x0A0000D0  // System.String::get_Length
  IL_015F: add
  IL_0160: ldc.i4.s 48
  IL_0162: add
  IL_0163: ldloca.s 15
  IL_0165: call 0x0A000CB4  // ::get_Length
  IL_016A: blt.s IL_0174
  IL_016C: ldarg.0
  IL_016D: callvirt 0x0A000CB5  // System.IO.StreamReader::get_EndOfStream
  IL_0172: brfalse.s IL_01AA
  IL_0174: ldarg.s 4
  IL_0176: callvirt 0x0A000CAA  // ::get_Count
  IL_017B: ldc.i4 500
  IL_0180: bne.un.s IL_0184
  IL_0182: ldc.i4.2
  IL_0183: ret
  IL_0184: ldarg.s 4
  IL_0186: ldarg.2
  IL_0187: ldloc.2
  IL_0188: ldloc.3
  IL_0189: ldloc.s 15
  IL_018B: call 0x0A000CB1  // ::op_Implicit
  IL_0190: ldloc.s 16
  IL_0192: ldarg.3
  IL_0193: callvirt 0x06001707  // RuinaModStudio.Services.ProjectSearchQuery::get_Text
  IL_0198: callvirt 0x0A0000D0  // System.String::get_Length
  IL_019D: call 0x06001749  // RuinaModStudio.Services.ProjectSearchService::Hit
  IL_01A2: callvirt 0x0A000CB6  // ::Add
  IL_01A7: ldc.i4.1
  IL_01A8: stloc.s 6
  IL_01AA: ldloc.s 14
  IL_01AC: ldc.i4.0
  IL_01AD: bge.s IL_0207
  IL_01AF: ldloc.s 6
  IL_01B1: brtrue.s IL_01CF
  IL_01B3: ldloca.s 15
  IL_01B5: call 0x0A000CB4  // ::get_Length
  IL_01BA: ldarg.3
  IL_01BB: callvirt 0x06001707  // RuinaModStudio.Services.ProjectSearchQuery::get_Text
  IL_01C0: callvirt 0x0A0000D0  // System.String::get_Length
  IL_01C5: ldc.i4.s 72
  IL_01C7: add
  IL_01C8: call 0x0A000357  // System.Math::Min
  IL_01CD: stloc.s 4
  IL_01CF: ldloca.s 15
  IL_01D1: ldloc.s 4
  IL_01D3: stloc.s 17
  IL_01D5: dup
  IL_01D6: call 0x0A000CB4  // ::get_Length
  IL_01DB: ldloc.s 17
  IL_01DD: sub
  IL_01DE: call 0x0A000CB7  // ::Slice
  IL_01E3: stloc.s 18
  IL_01E5: ldloca.s 18
  IL_01E7: ldarg.1
  IL_01E8: call 0x0A000CB8  // ::op_Implicit
  IL_01ED: call 0x0A000CB9  // ::CopyTo
  IL_01F2: ldloc.3
  IL_01F3: ldloca.s 15
  IL_01F5: call 0x0A000CB4  // ::get_Length
  IL_01FA: add.ovf
  IL_01FB: ldloc.s 4
  IL_01FD: sub.ovf
  IL_01FE: stloc.3
  IL_01FF: ldc.i4.0
  IL_0200: stloc.s 5
  IL_0202: br IL_00A1
  IL_0207: ldloc.s 5
  IL_0209: brfalse.s IL_021D
  IL_020B: ldloc.s 14
  IL_020D: brtrue.s IL_021D
  IL_020F: ldloca.s 12
  IL_0211: ldloc.s 14
  IL_0213: call 0x0A000CB0  // ::get_Item
  IL_0218: ldind.u2
  IL_0219: ldc.i4.s 10
  IL_021B: beq.s IL_0221
  IL_021D: ldloc.2
  IL_021E: ldc.i4.1
  IL_021F: add
  IL_0220: stloc.2
  IL_0221: ldloca.s 12
  IL_0223: ldloc.s 14
  IL_0225: call 0x0A000CB0  // ::get_Item
  IL_022A: ldind.u2
  IL_022B: ldc.i4.s 13
  IL_022D: ceq
  IL_022F: stloc.s 5
  IL_0231: ldc.i4.1
  IL_0232: stloc.3
  IL_0233: ldc.i4.0
  IL_0234: stloc.s 6
  IL_0236: ldloca.s 12
  IL_0238: ldloc.s 14
  IL_023A: ldc.i4.1
  IL_023B: add
  IL_023C: call 0x0A000CB7  // ::Slice
  IL_0241: stloc.s 12
  IL_0243: ldloca.s 12
  IL_0245: call 0x0A000CAF  // ::get_IsEmpty
  IL_024A: brfalse IL_0100
  IL_024F: br IL_00A1
.end

.method 0x06001749 RuinaModStudio.Services.ProjectSearchService::Hit
.header 0x3013 7 0x1100052d
  IL_0000: ldc.i4.0
  IL_0001: ldarg.s 4
  IL_0003: ldc.i4.s 24
  IL_0005: sub
  IL_0006: call 0x0A00019B  // System.Math::Max
  IL_000B: stloc.0
  IL_000C: ldarga.s 3
  IL_000E: call 0x0A000CBA  // ::get_Length
  IL_0013: ldarg.s 4
  IL_0015: ldarg.s 5
  IL_0017: add
  IL_0018: ldc.i4.s 48
  IL_001A: add
  IL_001B: call 0x0A000357  // System.Math::Min
  IL_0020: stloc.1
  IL_0021: ldloc.0
  IL_0022: ldc.i4.0
  IL_0023: ble.s IL_0039
  IL_0025: ldarga.s 3
  IL_0027: ldloc.0
  IL_0028: call 0x0A000CBB  // ::get_Item
  IL_002D: ldind.u2
  IL_002E: call 0x0A000CBC  // System.Char::IsLowSurrogate
  IL_0033: brfalse.s IL_0039
  IL_0035: ldloc.0
  IL_0036: ldc.i4.1
  IL_0037: add
  IL_0038: stloc.0
  IL_0039: ldloc.1
  IL_003A: ldarga.s 3
  IL_003C: call 0x0A000CBA  // ::get_Length
  IL_0041: bge.s IL_0059
  IL_0043: ldarga.s 3
  IL_0045: ldloc.1
  IL_0046: ldc.i4.1
  IL_0047: sub
  IL_0048: call 0x0A000CBB  // ::get_Item
  IL_004D: ldind.u2
  IL_004E: call 0x0A000CBD  // System.Char::IsHighSurrogate
  IL_0053: brfalse.s IL_0059
  IL_0055: ldloc.1
  IL_0056: ldc.i4.1
  IL_0057: sub
  IL_0058: stloc.1
  IL_0059: ldloc.0
  IL_005A: ldc.i4.0
  IL_005B: bgt.s IL_0068
  IL_005D: ldarg.2
  IL_005E: ldc.i4.1
  IL_005F: bgt.s IL_0068
  IL_0061: ldstr 0x700012C1  // ""
  IL_0066: br.s IL_006D
  IL_0068: ldstr 0x700297CE  // "…"
  IL_006D: ldarga.s 3
  IL_006F: ldloc.0
  IL_0070: stloc.s 4
  IL_0072: ldloc.s 4
  IL_0074: ldarg.s 4
  IL_0076: ldloc.s 4
  IL_0078: sub
  IL_0079: call 0x0A000CBE  // ::Slice
  IL_007E: call 0x0A000CBF  // System.MemoryExtensions::TrimStart
  IL_0083: stloc.s 5
  IL_0085: ldloca.s 5
  IL_0087: constrained. 0x1B0000F1
  IL_008D: callvirt 0x0A00001C  // System.Object::ToString
  IL_0092: call 0x0A0000DE  // System.String::Concat
  IL_0097: stloc.2
  IL_0098: ldarga.s 3
  IL_009A: ldarg.s 4
  IL_009C: ldarg.s 5
  IL_009E: add
  IL_009F: stloc.s 4
  IL_00A1: ldloc.s 4
  IL_00A3: ldloc.1
  IL_00A4: ldloc.s 4
  IL_00A6: sub
  IL_00A7: call 0x0A000CBE  // ::Slice
  IL_00AC: call 0x0A000CC0  // System.MemoryExtensions::TrimEnd
  IL_00B1: stloc.s 5
  IL_00B3: ldloca.s 5
  IL_00B5: constrained. 0x1B0000F1
  IL_00BB: callvirt 0x0A00001C  // System.Object::ToString
  IL_00C0: ldloc.1
  IL_00C1: ldarga.s 3
  IL_00C3: call 0x0A000CBA  // ::get_Length
  IL_00C8: blt.s IL_00D1
  IL_00CA: ldstr 0x700012C1  // ""
  IL_00CF: br.s IL_00D6
  IL_00D1: ldstr 0x700297CE  // "…"
  IL_00D6: call 0x0A0000DE  // System.String::Concat
  IL_00DB: stloc.3
  IL_00DC: ldarg.0
  IL_00DD: ldarg.1
  IL_00DE: ldarg.2
  IL_00DF: ldarg.s 4
  IL_00E1: add
  IL_00E2: ldloc.2
  IL_00E3: ldarga.s 3
  IL_00E5: ldarg.s 4
  IL_00E7: ldarg.s 5
  IL_00E9: call 0x0A000CBE  // ::Slice
  IL_00EE: stloc.s 5
  IL_00F0: ldloca.s 5
  IL_00F2: constrained. 0x1B0000F1
  IL_00F8: callvirt 0x0A00001C  // System.Object::ToString
  IL_00FD: ldloc.3
  IL_00FE: newobj 0x06001717  // RuinaModStudio.Services.ProjectSearchHit::.ctor
  IL_0103: ret
.end

.method 0x0600174A RuinaModStudio.Services.ProjectSearchService::.cctor
.header 0x3013 3 0x0
  IL_0000: call 0x0A000241  // System.StringComparer::get_OrdinalIgnoreCase
  IL_0005: newobj 0x0A000242  // ::.ctor
  IL_000A: dup
  IL_000B: ldstr 0x7001E931  // ".idea"
  IL_0010: callvirt 0x0A00028C  // ::Add
  IL_0015: pop
  IL_0016: dup
  IL_0017: ldstr 0x700297D2  // ".cache"
  IL_001C: callvirt 0x0A00028C  // ::Add
  IL_0021: pop
  IL_0022: dup
  IL_0023: ldstr 0x700297E0  // ".vscode"
  IL_0028: callvirt 0x0A00028C  // ::Add
  IL_002D: pop
  IL_002E: dup
  IL_002F: ldstr 0x7001E8CD  // "__MACOSX"
  IL_0034: callvirt 0x0A00028C  // ::Add
  IL_0039: pop
  IL_003A: stsfld 0x04001554  // RuinaModStudio.Services.ProjectSearchService::ExtraCaches
  IL_003F: ret
.end

.method 0x0600174B <>c::.cctor
.header 0x2 8 0x0
  IL_0000: newobj 0x0600174C  // <>c::.ctor
  IL_0005: stsfld 0x04001559  // <>c::<>9
  IL_000A: ret
.end

.method 0x0600174F <>c__DisplayClass5_0::<SearchAsync>b__0
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x0400155B  // <>c__DisplayClass5_0::project
  IL_0006: ldarg.0
  IL_0007: ldfld 0x0400155C  // <>c__DisplayClass5_0::query
  IL_000C: ldarg.0
  IL_000D: ldfld 0x0400155D  // <>c__DisplayClass5_0::token
  IL_0012: call 0x06001747  // RuinaModStudio.Services.ProjectSearchService::Search
  IL_0017: ret
.end
