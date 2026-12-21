
.method 0x060000D5 RuinaModStudio.WorkspaceCommands::Usage
.header 0x2 8 0x0
  IL_0000: call 0x0A0000DB  // System.Console::get_Error
  IL_0005: ldstr 0x70001399  // "参数不匹配。请执行 --help 查看可用命令。"
  IL_000A: callvirt 0x0A0000DC  // System.IO.TextWriter::WriteLine
  IL_000F: ldc.i4.s 64
  IL_0011: ret
.end

.method 0x060000D6 RuinaModStudio.WorkspaceCommands::Run
.header 0x3013 5 0x11000014
  IL_0000: ldarg.1
  IL_0001: brfalse IL_0187
  IL_0006: ldarg.1
  IL_0007: ldlen
  IL_0008: conv.i4
  IL_0009: stloc.s 7
  IL_000B: ldloc.s 7
  IL_000D: ldc.i4.3
  IL_000E: blt IL_0187
  IL_0013: ldarg.1
  IL_0014: ldc.i4.0
  IL_0015: ldelem.ref
  IL_0016: stloc.s 8
  IL_0018: ldloc.s 8
  IL_001A: ldstr 0x70001089  // "--search"
  IL_001F: call 0x0A000062  // System.String::op_Equality
  IL_0024: brfalse.s IL_0030
  IL_0026: ldarg.1
  IL_0027: ldc.i4.1
  IL_0028: ldelem.ref
  IL_0029: stloc.2
  IL_002A: ldarg.1
  IL_002B: ldc.i4.2
  IL_002C: ldelem.ref
  IL_002D: stloc.3
  IL_002E: br.s IL_00A6
  IL_0030: ldloc.s 7
  IL_0032: ldc.i4.3
  IL_0033: beq.s IL_0085
  IL_0035: ldloc.s 7
  IL_0037: ldc.i4.4
  IL_0038: bne.un IL_0187
  IL_003D: ldloc.s 8
  IL_003F: ldstr 0x700010AD  // "--translations-export"
  IL_0044: call 0x0A000062  // System.String::op_Equality
  IL_0049: brtrue.s IL_005E
  IL_004B: ldloc.s 8
  IL_004D: ldstr 0x700010D9  // "--translations-import"
  IL_0052: call 0x0A000062  // System.String::op_Equality
  IL_0057: brtrue.s IL_006D
  IL_0059: br IL_0187
  IL_005E: ldarg.1
  IL_005F: ldc.i4.1
  IL_0060: ldelem.ref
  IL_0061: stloc.2
  IL_0062: ldarg.1
  IL_0063: ldc.i4.2
  IL_0064: ldelem.ref
  IL_0065: stloc.3
  IL_0066: ldarg.1
  IL_0067: ldc.i4.3
  IL_0068: ldelem.ref
  IL_0069: stloc.s 6
  IL_006B: br.s IL_00BB
  IL_006D: ldarg.1
  IL_006E: ldc.i4.3
  IL_006F: ldelem.ref
  IL_0070: stloc.s 6
  IL_0072: ldloc.s 6
  IL_0074: ldstr 0x700013CB  // "--overwrite"
  IL_0079: call 0x0A000062  // System.String::op_Equality
  IL_007E: brtrue.s IL_00F0
  IL_0080: br IL_0187
  IL_0085: ldloc.s 8
  IL_0087: ldstr 0x70001105  // "--translations-preview"
  IL_008C: call 0x0A000062  // System.String::op_Equality
  IL_0091: brtrue.s IL_00F0
  IL_0093: ldloc.s 8
  IL_0095: ldstr 0x700010D9  // "--translations-import"
  IL_009A: call 0x0A000062  // System.String::op_Equality
  IL_009F: brtrue.s IL_00F0
  IL_00A1: br IL_0187
  IL_00A6: ldarg.0
  IL_00A7: ldloc.2
  IL_00A8: ldloc.3
  IL_00A9: ldarg.1
  IL_00AA: ldc.i4.3
  IL_00AB: call 0x2B00000B  // System.MemoryExtensions::AsSpan
  IL_00B0: call 0x0A0000EF  // ::op_Implicit
  IL_00B5: call 0x060000D7  // RuinaModStudio.WorkspaceCommands::Search
  IL_00BA: ret
  IL_00BB: ldloc.2
  IL_00BC: stloc.s 4
  IL_00BE: ldloc.3
  IL_00BF: stloc.s 5
  IL_00C1: ldarg.0
  IL_00C2: ldarg.0
  IL_00C3: ldloc.s 4
  IL_00C5: callvirt 0x06000CCF  // RuinaModStudio.Services.ModProjectService::Open
  IL_00CA: ldloc.s 5
  IL_00CC: ldloc.s 6
  IL_00CE: callvirt 0x06000D43  // RuinaModStudio.Services.ModProjectService::ExportTranslations
  IL_00D3: ldloc.s 6
  IL_00D5: call 0x0A0000DA  // System.IO.Path::GetFullPath
  IL_00DA: newobj 0x0A0000F0  // ::.ctor
  IL_00DF: ldsfld 0x04000027  // RuinaModStudio.WorkspaceCommands::Json
  IL_00E4: call 0x2B00000C  // System.Text.Json.JsonSerializer::Serialize
  IL_00E9: call 0x0A0000CF  // System.Console::WriteLine
  IL_00EE: ldc.i4.0
  IL_00EF: ret
  IL_00F0: ldarg.0
  IL_00F1: ldarg.1
  IL_00F2: ldc.i4.1
  IL_00F3: ldelem.ref
  IL_00F4: callvirt 0x06000CCF  // RuinaModStudio.Services.ModProjectService::Open
  IL_00F9: stloc.0
  IL_00FA: ldarg.0
  IL_00FB: ldloc.0
  IL_00FC: ldarg.1
  IL_00FD: ldc.i4.2
  IL_00FE: ldelem.ref
  IL_00FF: callvirt 0x06000D44  // RuinaModStudio.Services.ModProjectService::PreviewTranslations
  IL_0104: stloc.1
  IL_0105: ldarg.1
  IL_0106: ldc.i4.0
  IL_0107: ldelem.ref
  IL_0108: ldstr 0x700010D9  // "--translations-import"
  IL_010D: call 0x0A000062  // System.String::op_Equality
  IL_0112: brfalse.s IL_0175
  IL_0114: ldarg.1
  IL_0115: ldlen
  IL_0116: conv.i4
  IL_0117: ldc.i4.4
  IL_0118: ceq
  IL_011A: stloc.s 9
  IL_011C: ldloc.s 9
  IL_011E: brtrue.s IL_015D
  IL_0120: ldloc.1
  IL_0121: callvirt 0x06000F4A  // TranslationPlan::get_Changes
  IL_0126: ldsfld 0x04000029  // <>c::<>9__2_0
  IL_012B: dup
  IL_012C: brtrue.s IL_0145
  IL_012E: pop
  IL_012F: ldsfld 0x04000028  // <>c::<>9
  IL_0134: ldftn 0x060000DB  // <>c::<Run>b__2_0
  IL_013A: newobj 0x0A0000F2  // ::.ctor
  IL_013F: dup
  IL_0140: stsfld 0x04000029  // <>c::<>9__2_0
  IL_0145: call 0x2B00000D  // System.Linq.Enumerable::Any
  IL_014A: brfalse.s IL_015D
  IL_014C: call 0x0A0000DB  // System.Console::get_Error
  IL_0151: ldstr 0x700013E3  // "已有译文将被替换，未写入。请先用 --translations-preview 核对，再选择是否加 --overwrite。"
  IL_0156: callvirt 0x0A0000DC  // System.IO.TextWriter::WriteLine
  IL_015B: ldc.i4.2
  IL_015C: ret
  IL_015D: ldloc.1
  IL_015E: callvirt 0x06000F4A  // TranslationPlan::get_Changes
  IL_0163: callvirt 0x0A0000F3  // ::get_Count
  IL_0168: ldc.i4.0
  IL_0169: ble.s IL_0175
  IL_016B: ldarg.0
  IL_016C: ldloc.0
  IL_016D: ldloc.1
  IL_016E: ldloc.s 9
  IL_0170: callvirt 0x06000D45  // RuinaModStudio.Services.ModProjectService::ApplyTranslations
  IL_0175: ldloc.1
  IL_0176: ldsfld 0x04000027  // RuinaModStudio.WorkspaceCommands::Json
  IL_017B: call 0x2B00000E  // System.Text.Json.JsonSerializer::Serialize
  IL_0180: call 0x0A0000CF  // System.Console::WriteLine
  IL_0185: ldc.i4.0
  IL_0186: ret
  IL_0187: call 0x060000D5  // RuinaModStudio.WorkspaceCommands::Usage
  IL_018C: ret
.end

.method 0x060000D7 RuinaModStudio.WorkspaceCommands::Search
.header 0x3013 5 0x11000015
  IL_0000: ldc.i4.0
  IL_0001: stloc.0
  IL_0002: ldc.i4.0
  IL_0003: stloc.1
  IL_0004: ldc.i4.0
  IL_0005: stloc.2
  IL_0006: br IL_011B
  IL_000B: ldarg.3
  IL_000C: stloc.s 4
  IL_000E: ldloca.s 4
  IL_0010: call 0x0A0000F4  // ::get_Length
  IL_0015: stloc.s 5
  IL_0017: ldloc.s 5
  IL_0019: ldc.i4.2
  IL_001A: bge.s IL_0026
  IL_001C: ldloc.s 5
  IL_001E: ldc.i4.1
  IL_001F: bge.s IL_004B
  IL_0021: br IL_0115
  IL_0026: ldloca.s 4
  IL_0028: ldc.i4.0
  IL_0029: call 0x0A0000F5  // ::get_Item
  IL_002E: ldind.ref
  IL_002F: stloc.s 6
  IL_0031: ldloc.s 6
  IL_0033: ldstr 0x70001461  // "--scope"
  IL_0038: call 0x0A000062  // System.String::op_Equality
  IL_003D: brfalse.s IL_0056
  IL_003F: ldloca.s 4
  IL_0041: ldc.i4.1
  IL_0042: call 0x0A0000F5  // ::get_Item
  IL_0047: ldind.ref
  IL_0048: stloc.3
  IL_0049: br.s IL_006C
  IL_004B: ldloca.s 4
  IL_004D: ldc.i4.0
  IL_004E: call 0x0A0000F5  // ::get_Item
  IL_0053: ldind.ref
  IL_0054: stloc.s 6
  IL_0056: ldloc.s 6
  IL_0058: ldstr 0x70001471  // "--case-sensitive"
  IL_005D: call 0x0A000062  // System.String::op_Equality
  IL_0062: brtrue IL_0104
  IL_0067: br IL_0115
  IL_006C: ldloc.1
  IL_006D: brtrue IL_0115
  IL_0072: ldloc.3
  IL_0073: ldstr 0x70001493  // "all"
  IL_0078: call 0x0A000062  // System.String::op_Equality
  IL_007D: brtrue.s IL_00A6
  IL_007F: ldloc.3
  IL_0080: ldstr 0x7000149B  // "xml"
  IL_0085: call 0x0A000062  // System.String::op_Equality
  IL_008A: brtrue.s IL_00A6
  IL_008C: ldloc.3
  IL_008D: ldstr 0x700014A3  // "txt"
  IL_0092: call 0x0A000062  // System.String::op_Equality
  IL_0097: brtrue.s IL_00A6
  IL_0099: ldloc.3
  IL_009A: ldstr 0x700014AB  // "cs"
  IL_009F: call 0x0A000062  // System.String::op_Equality
  IL_00A4: brfalse.s IL_00AB
  IL_00A6: ldc.i4.1
  IL_00A7: stloc.s 7
  IL_00A9: br.s IL_00AE
  IL_00AB: ldc.i4.0
  IL_00AC: stloc.s 7
  IL_00AE: ldloc.s 7
  IL_00B0: brtrue.s IL_00B8
  IL_00B2: call 0x060000D5  // RuinaModStudio.WorkspaceCommands::Usage
  IL_00B7: ret
  IL_00B8: ldloc.3
  IL_00B9: ldstr 0x7000149B  // "xml"
  IL_00BE: call 0x0A000062  // System.String::op_Equality
  IL_00C3: brtrue.s IL_00E1
  IL_00C5: ldloc.3
  IL_00C6: ldstr 0x700014A3  // "txt"
  IL_00CB: call 0x0A000062  // System.String::op_Equality
  IL_00D0: brtrue.s IL_00E6
  IL_00D2: ldloc.3
  IL_00D3: ldstr 0x700014AB  // "cs"
  IL_00D8: call 0x0A000062  // System.String::op_Equality
  IL_00DD: brtrue.s IL_00EB
  IL_00DF: br.s IL_00F0
  IL_00E1: ldc.i4.1
  IL_00E2: stloc.s 8
  IL_00E4: br.s IL_00F3
  IL_00E6: ldc.i4.2
  IL_00E7: stloc.s 8
  IL_00E9: br.s IL_00F3
  IL_00EB: ldc.i4.3
  IL_00EC: stloc.s 8
  IL_00EE: br.s IL_00F3
  IL_00F0: ldc.i4.0
  IL_00F1: stloc.s 8
  IL_00F3: ldloc.s 8
  IL_00F5: stloc.0
  IL_00F6: ldc.i4.1
  IL_00F7: stloc.1
  IL_00F8: ldarga.s 3
  IL_00FA: ldc.i4.2
  IL_00FB: call 0x0A0000F6  // ::Slice
  IL_0100: starg.s 3
  IL_0102: br.s IL_011B
  IL_0104: ldloc.2
  IL_0105: brtrue.s IL_0115
  IL_0107: ldc.i4.1
  IL_0108: stloc.2
  IL_0109: ldarga.s 3
  IL_010B: ldc.i4.1
  IL_010C: call 0x0A0000F6  // ::Slice
  IL_0111: starg.s 3
  IL_0113: br.s IL_011B
  IL_0115: call 0x060000D5  // RuinaModStudio.WorkspaceCommands::Usage
  IL_011A: ret
  IL_011B: ldarga.s 3
  IL_011D: call 0x0A0000F7  // ::get_IsEmpty
  IL_0122: brfalse IL_000B
  IL_0127: ldarg.2
  IL_0128: call 0x0A0000F8  // System.String::IsNullOrWhiteSpace
  IL_012D: brtrue.s IL_0155
  IL_012F: ldarg.2
  IL_0130: callvirt 0x0A0000D0  // System.String::get_Length
  IL_0135: ldc.i4 512
  IL_013A: bgt.s IL_0155
  IL_013C: ldarg.2
  IL_013D: ldc.i4.2
  IL_013E: newarr 0x01000086  // System.Char
  IL_0143: dup
  IL_0144: ldc.i4.0
  IL_0145: ldc.i4.s 13
  IL_0147: stelem.i2
  IL_0148: dup
  IL_0149: ldc.i4.1
  IL_014A: ldc.i4.s 10
  IL_014C: stelem.i2
  IL_014D: callvirt 0x0A0000F9  // System.String::IndexOfAny
  IL_0152: ldc.i4.0
  IL_0153: blt.s IL_015B
  IL_0155: call 0x060000D5  // RuinaModStudio.WorkspaceCommands::Usage
  IL_015A: ret
  IL_015B: ldarg.0
  IL_015C: ldarg.1
  IL_015D: callvirt 0x06000CCF  // RuinaModStudio.Services.ModProjectService::Open
  IL_0162: ldarg.2
  IL_0163: ldloc.0
  IL_0164: ldloc.2
  IL_0165: newobj 0x06001705  // RuinaModStudio.Services.ProjectSearchQuery::.ctor
  IL_016A: ldloca.s 9
  IL_016C: initobj 0x01000084  // System.Threading.CancellationToken
  IL_0172: ldloc.s 9
  IL_0174: call 0x06001746  // RuinaModStudio.Services.ProjectSearchService::SearchAsync
  IL_0179: callvirt 0x0A0000FA  // ::GetAwaiter
  IL_017E: stloc.s 10
  IL_0180: ldloca.s 10
  IL_0182: call 0x0A0000FB  // ::GetResult
  IL_0187: ldsfld 0x04000027  // RuinaModStudio.WorkspaceCommands::Json
  IL_018C: call 0x2B00000F  // System.Text.Json.JsonSerializer::Serialize
  IL_0191: call 0x0A0000CF  // System.Console::WriteLine
  IL_0196: ldc.i4.0
  IL_0197: ret
.end

.method 0x060000D8 RuinaModStudio.WorkspaceCommands::.cctor
.header 0x2 8 0x0
  IL_0000: ldc.i4.1
  IL_0001: newobj 0x0A0000FC  // System.Text.Json.JsonSerializerOptions::.ctor
  IL_0006: dup
  IL_0007: ldc.i4.1
  IL_0008: callvirt 0x0A0000FD  // System.Text.Json.JsonSerializerOptions::set_WriteIndented
  IL_000D: stsfld 0x04000027  // RuinaModStudio.WorkspaceCommands::Json
  IL_0012: ret
.end

.method 0x060000D9 <>c::.cctor
.header 0x2 8 0x0
  IL_0000: newobj 0x060000DA  // <>c::.ctor
  IL_0005: stsfld 0x04000028  // <>c::<>9
  IL_000A: ret
.end

.method 0x060000DB <>c::<Run>b__2_0
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: callvirt 0x06000F3A  // TranslationChange::get_Overwrites
  IL_0006: ret
.end
