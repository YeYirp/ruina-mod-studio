
.method 0x060017E7 RuinaModStudio.Services.SourceWorkspace::ReferenceFile
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldc.i4.2
  IL_0002: newarr 0x01000006  // System.String
  IL_0007: dup
  IL_0008: ldc.i4.0
  IL_0009: ldstr 0x70002DB4  // "Code"
  IL_000E: stelem.ref
  IL_000F: dup
  IL_0010: ldc.i4.1
  IL_0011: ldstr 0x7002A712  // "StudioReferences.txt"
  IL_0016: stelem.ref
  IL_0017: call 0x06000CEC  // RuinaModStudio.Services.ModProjectService::ProjectPath
  IL_001C: ret
.end

.method 0x060017E8 RuinaModStudio.Services.SourceWorkspace::Dependency
.header 0x3013 5 0x0
  IL_0000: ldarg.1
  IL_0001: call 0x0A0000F8  // System.String::IsNullOrWhiteSpace
  IL_0006: brtrue.s IL_004C
  IL_0008: ldarg.1
  IL_0009: callvirt 0x0A0000D0  // System.String::get_Length
  IL_000E: ldc.i4 255
  IL_0013: bgt.s IL_004C
  IL_0015: ldarg.1
  IL_0016: ldc.i4.5
  IL_0017: newarr 0x01000086  // System.Char
  IL_001C: dup
  IL_001D: ldtoken 0x040016E6  // <PrivateImplementationDetails>::D104C26BAB6C0E192B09C99B797592C05A3F2129A21B1D4F587CD278A5833E1C
  IL_0022: call 0x0A0001FE  // System.Runtime.CompilerServices.RuntimeHelpers::InitializeArray
  IL_0027: callvirt 0x0A0000F9  // System.String::IndexOfAny
  IL_002C: ldc.i4.0
  IL_002D: bge.s IL_004C
  IL_002F: ldarg.1
  IL_0030: ldstr 0x7001E30D  // ".dll"
  IL_0035: ldc.i4.5
  IL_0036: callvirt 0x0A000354  // System.String::EndsWith
  IL_003B: brfalse.s IL_004C
  IL_003D: ldarg.1
  IL_003E: ldarg.0
  IL_003F: call 0x060015CB  // RuinaModStudio.Services.OfflineCompiler::DllName
  IL_0044: ldc.i4.5
  IL_0045: callvirt 0x0A000468  // System.String::Equals
  IL_004A: brfalse.s IL_0057
  IL_004C: ldstr 0x7002A73C  // "引用必须是 Assemblies 下的其他 DLL 文件名。"
  IL_0051: newobj 0x0A0001F7  // System.IO.InvalidDataException::.ctor
  IL_0056: throw
  IL_0057: ldarg.0
  IL_0058: ldc.i4.2
  IL_0059: newarr 0x01000006  // System.String
  IL_005E: dup
  IL_005F: ldc.i4.0
  IL_0060: ldstr 0x700060C1  // "Assemblies"
  IL_0065: stelem.ref
  IL_0066: dup
  IL_0067: ldc.i4.1
  IL_0068: ldarg.1
  IL_0069: stelem.ref
  IL_006A: call 0x06000CEC  // RuinaModStudio.Services.ModProjectService::ProjectPath
  IL_006F: ret
.end

.method 0x060017E9 RuinaModStudio.Services.SourceWorkspace::ProjectReferences
.header 0x3013 4 0x11000531
  IL_0000: newobj 0x06001801  // <>c__DisplayClass2_0::.ctor
  IL_0005: stloc.0
  IL_0006: ldloc.0
  IL_0007: ldarg.0
  IL_0008: stfld 0x04001575  // <>c__DisplayClass2_0::project
  IL_000D: ldc.i4.3
  IL_000E: newarr 0x01000006  // System.String
  IL_0013: dup
  IL_0014: ldc.i4.0
  IL_0015: ldstr 0x700276A3  // "0Harmony.dll"
  IL_001A: stelem.ref
  IL_001B: dup
  IL_001C: ldc.i4.1
  IL_001D: ldstr 0x700276BD  // "BaseMod.dll"
  IL_0022: stelem.ref
  IL_0023: dup
  IL_0024: ldc.i4.2
  IL_0025: ldloc.0
  IL_0026: ldfld 0x04001575  // <>c__DisplayClass2_0::project
  IL_002B: call 0x06000D16  // RuinaModStudio.Services.ModProjectService::RuleAssemblyName
  IL_0030: stelem.ref
  IL_0031: stloc.1
  IL_0032: ldloc.0
  IL_0033: ldfld 0x04001575  // <>c__DisplayClass2_0::project
  IL_0038: call 0x060017E7  // RuinaModStudio.Services.SourceWorkspace::ReferenceFile
  IL_003D: stloc.2
  IL_003E: ldloc.2
  IL_003F: call 0x0A0002AC  // System.IO.File::Exists
  IL_0044: brtrue.s IL_007E
  IL_0046: ldloc.1
  IL_0047: ldloc.0
  IL_0048: ldftn 0x06001802  // <>c__DisplayClass2_0::<ProjectReferences>b__0
  IL_004E: newobj 0x0A0001F0  // ::.ctor
  IL_0053: call 0x2B00002F  // System.Linq.Enumerable::Select
  IL_0058: ldsfld 0x04001572  // <>O::<0>__Exists
  IL_005D: dup
  IL_005E: brtrue.s IL_0073
  IL_0060: pop
  IL_0061: ldnull
  IL_0062: ldftn 0x0A0002AC  // System.IO.File::Exists
  IL_0068: newobj 0x0A0000B3  // ::.ctor
  IL_006D: dup
  IL_006E: stsfld 0x04001572  // <>O::<0>__Exists
  IL_0073: call 0x2B000002  // System.Linq.Enumerable::Where
  IL_0078: call 0x2B000003  // System.Linq.Enumerable::ToArray
  IL_007D: ret
  IL_007E: ldloc.2
  IL_007F: newobj 0x0A000465  // System.IO.FileInfo::.ctor
  IL_0084: call 0x0A000466  // System.IO.FileInfo::get_Length
  IL_0089: ldc.i4 65536
  IL_008E: conv.i8
  IL_008F: ble.s IL_009C
  IL_0091: ldstr 0x7002A77A  // "引用配置超过 64 KiB。"
  IL_0096: newobj 0x0A0001F7  // System.IO.InvalidDataException::.ctor
  IL_009B: throw
  IL_009C: ldloc.2
  IL_009D: call 0x0A000C3C  // System.IO.File::ReadAllLines
  IL_00A2: ldsfld 0x04001574  // <>c::<>9__2_1
  IL_00A7: dup
  IL_00A8: brtrue.s IL_00C1
  IL_00AA: pop
  IL_00AB: ldsfld 0x04001573  // <>c::<>9
  IL_00B0: ldftn 0x06001800  // <>c::<ProjectReferences>b__2_1
  IL_00B6: newobj 0x0A0000B3  // ::.ctor
  IL_00BB: dup
  IL_00BC: stsfld 0x04001574  // <>c::<>9__2_1
  IL_00C1: call 0x2B000002  // System.Linq.Enumerable::Where
  IL_00C6: ldloc.0
  IL_00C7: ldftn 0x06001803  // <>c__DisplayClass2_0::<ProjectReferences>b__2
  IL_00CD: newobj 0x0A0001F0  // ::.ctor
  IL_00D2: call 0x2B00002F  // System.Linq.Enumerable::Select
  IL_00D7: call 0x0A000241  // System.StringComparer::get_OrdinalIgnoreCase
  IL_00DC: call 0x2B000284  // System.Linq.Enumerable::Distinct
  IL_00E1: call 0x2B000003  // System.Linq.Enumerable::ToArray
  IL_00E6: ret
.end

.method 0x060017EA RuinaModStudio.Services.SourceWorkspace::Trace
.header 0x301b 4 0x11000532
  IL_0000: ldarg.1
  IL_0001: callvirt 0x0A0000D0  // System.String::get_Length
  IL_0006: ldc.i4 65536
  IL_000B: ble.s IL_0018
  IL_000D: ldstr 0x7002A798  // "请将调用堆栈控制在 64 KiB 以内。"
  IL_0012: newobj 0x0A0001F7  // System.IO.InvalidDataException::.ctor
  IL_0017: throw
  IL_0018: newobj 0x0A000C9C  // ::.ctor
  IL_001D: stloc.0
  IL_001E: ldarg.0
  IL_001F: call 0x060015CD  // RuinaModStudio.Services.OfflineCompiler::Sources
  IL_0024: stloc.1
  IL_0025: ldstr 0x7002A7C2  // "(?<file>[\\w.\\- ]{1,255}\\.cs)\\s*(?::\\s*(?:line\\s*|行\\s*)?|\\()(?<line>[0-9]+)"
  IL_002A: ldc.i4.1
  IL_002B: ldc.i4 250
  IL_0030: conv.i8
  IL_0031: call 0x0A00029D  // System.TimeSpan::FromMilliseconds
  IL_0036: newobj 0x0A000C9D  // System.Text.RegularExpressions.Regex::.ctor
  IL_003B: stloc.2
  IL_003C: ldarg.1
  IL_003D: ldstr 0x7000211F  // "\n"
  IL_0042: callvirt 0x0A000452  // System.String::ReplaceLineEndings
  IL_0047: ldc.i4.s 10
  IL_0049: ldc.i4.0
  IL_004A: callvirt 0x0A0001F6  // System.String::Split
  IL_004F: stloc.3
  IL_0050: ldc.i4.0
  IL_0051: stloc.s 4
  IL_0053: br IL_0161
  IL_0058: ldloc.3
  IL_0059: ldloc.s 4
  IL_005B: ldelem.ref
  IL_005C: stloc.s 5
  IL_005E: ldloc.2
  IL_005F: ldloc.s 5
  IL_0061: callvirt 0x0A000C09  // System.Text.RegularExpressions.Regex::Match
  IL_0066: stloc.s 6
  IL_0068: ldloc.s 6
  IL_006A: callvirt 0x0A0007D1  // System.Text.RegularExpressions.Group::get_Success
  IL_006F: brfalse IL_015B
  IL_0074: ldloc.s 6
  IL_0076: callvirt 0x0A000515  // System.Text.RegularExpressions.Match::get_Groups
  IL_007B: ldstr 0x7002A859  // "line"
  IL_0080: callvirt 0x0A000C9E  // System.Text.RegularExpressions.GroupCollection::get_Item
  IL_0085: callvirt 0x0A000517  // System.Text.RegularExpressions.Capture::get_Value
  IL_008A: ldloca.s 7
  IL_008C: call 0x0A0000D2  // System.Int32::TryParse
  IL_0091: brfalse IL_015B
  IL_0096: ldloc.s 7
  IL_0098: ldc.i4.0
  IL_0099: ble IL_015B
  IL_009E: ldloc.s 6
  IL_00A0: callvirt 0x0A000515  // System.Text.RegularExpressions.Match::get_Groups
  IL_00A5: ldstr 0x7002A863  // "file"
  IL_00AA: callvirt 0x0A000C9E  // System.Text.RegularExpressions.GroupCollection::get_Item
  IL_00AF: callvirt 0x0A000517  // System.Text.RegularExpressions.Capture::get_Value
  IL_00B4: callvirt 0x0A000108  // System.String::Trim
  IL_00B9: stloc.s 8
  IL_00BB: ldloc.1
  IL_00BC: callvirt 0x0A00037F  // ::GetEnumerator
  IL_00C1: stloc.s 9
  IL_00C3: br.s IL_013F
  IL_00C5: ldloca.s 9
  IL_00C7: call 0x0A000380  // ::get_Current
  IL_00CC: stloc.s 12
  IL_00CE: ldloca.s 12
  IL_00D0: ldloca.s 13
  IL_00D2: ldloca.s 14
  IL_00D4: call 0x0A000381  // ::Deconstruct
  IL_00D9: ldloc.s 13
  IL_00DB: stloc.s 10
  IL_00DD: ldloc.s 14
  IL_00DF: stloc.s 11
  IL_00E1: ldloc.s 10
  IL_00E3: call 0x0A0000E0  // System.IO.Path::GetFileName
  IL_00E8: ldloc.s 8
  IL_00EA: ldc.i4.5
  IL_00EB: callvirt 0x0A000468  // System.String::Equals
  IL_00F0: brfalse.s IL_013F
  IL_00F2: ldloc.s 11
  IL_00F4: ldstr 0x7000211F  // "\n"
  IL_00F9: callvirt 0x0A000452  // System.String::ReplaceLineEndings
  IL_00FE: ldc.i4.s 10
  IL_0100: ldc.i4.0
  IL_0101: callvirt 0x0A0001F6  // System.String::Split
  IL_0106: ldloc.s 7
  IL_0108: ldc.i4.1
  IL_0109: sub
  IL_010A: call 0x2B00001C  // System.Linq.Enumerable::ElementAtOrDefault
  IL_010F: stloc.s 15
  IL_0111: ldloc.s 15
  IL_0113: brfalse.s IL_012B
  IL_0115: ldloc.0
  IL_0116: ldloc.s 10
  IL_0118: ldloc.s 7
  IL_011A: ldloc.s 15
  IL_011C: callvirt 0x0A000108  // System.String::Trim
  IL_0121: newobj 0x060017EC  // Frame::.ctor
  IL_0126: callvirt 0x0A000C9F  // ::Add
  IL_012B: ldloc.0
  IL_012C: callvirt 0x0A000CA0  // ::get_Count
  IL_0131: ldc.i4.s 100
  IL_0133: bne.un.s IL_013F
  IL_0135: ldloc.0
  IL_0136: callvirt 0x0A000CA1  // ::ToArray
  IL_013B: stloc.s 16
  IL_013D: leave.s IL_0172
  IL_013F: ldloca.s 9
  IL_0141: call 0x0A000384  // ::MoveNext
  IL_0146: brtrue IL_00C5
  IL_014B: leave.s IL_015B
  IL_014D: ldloca.s 9
  IL_014F: constrained. 0x1B0000B6
  IL_0155: callvirt 0x0A00005F  // System.IDisposable::Dispose
  IL_015A: endfinally
  IL_015B: ldloc.s 4
  IL_015D: ldc.i4.1
  IL_015E: add
  IL_015F: stloc.s 4
  IL_0161: ldloc.s 4
  IL_0163: ldloc.3
  IL_0164: ldlen
  IL_0165: conv.i4
  IL_0166: blt IL_0058
  IL_016B: ldloc.0
  IL_016C: callvirt 0x0A000CA1  // ::ToArray
  IL_0171: ret
  IL_0172: ldloc.s 16
  IL_0174: ret
.eh.small 2 195 138 333 14 0
.end

.method 0x060017EB RuinaModStudio.Services.SourceWorkspace::Preview
.header 0x3013 5 0x11000533
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: call 0x0A000062  // System.String::op_Equality
  IL_0007: brfalse.s IL_000F
  IL_0009: ldstr 0x7002A86D  // "没有变化。"
  IL_000E: ret
  IL_000F: ldarg.0
  IL_0010: ldstr 0x7000211F  // "\n"
  IL_0015: callvirt 0x0A000452  // System.String::ReplaceLineEndings
  IL_001A: ldc.i4.s 10
  IL_001C: ldc.i4.0
  IL_001D: callvirt 0x0A0001F6  // System.String::Split
  IL_0022: stloc.0
  IL_0023: ldarg.1
  IL_0024: ldstr 0x7000211F  // "\n"
  IL_0029: callvirt 0x0A000452  // System.String::ReplaceLineEndings
  IL_002E: ldc.i4.s 10
  IL_0030: ldc.i4.0
  IL_0031: callvirt 0x0A0001F6  // System.String::Split
  IL_0036: stloc.1
  IL_0037: newobj 0x0A000174  // System.Text.StringBuilder::.ctor
  IL_003C: stloc.2
  IL_003D: ldc.i4.0
  IL_003E: stloc.3
  IL_003F: br IL_0111
  IL_0044: ldloc.0
  IL_0045: ldloc.3
  IL_0046: call 0x2B00001C  // System.Linq.Enumerable::ElementAtOrDefault
  IL_004B: stloc.s 4
  IL_004D: ldloc.1
  IL_004E: ldloc.3
  IL_004F: call 0x2B00001C  // System.Linq.Enumerable::ElementAtOrDefault
  IL_0054: stloc.s 5
  IL_0056: ldloc.s 4
  IL_0058: ldloc.s 5
  IL_005A: call 0x0A000062  // System.String::op_Equality
  IL_005F: brtrue IL_010D
  IL_0064: ldloc.s 4
  IL_0066: brfalse.s IL_00AB
  IL_0068: ldloc.2
  IL_0069: stloc.s 6
  IL_006B: ldloc.s 6
  IL_006D: ldloca.s 7
  IL_006F: ldc.i4.6
  IL_0070: ldc.i4.2
  IL_0071: ldloc.s 6
  IL_0073: call 0x0A000B1D  // AppendInterpolatedStringHandler::.ctor
  IL_0078: ldloca.s 7
  IL_007A: ldstr 0x7002A879  // "− "
  IL_007F: call 0x0A000B1E  // AppendInterpolatedStringHandler::AppendLiteral
  IL_0084: ldloca.s 7
  IL_0086: ldloc.3
  IL_0087: ldc.i4.1
  IL_0088: add
  IL_0089: call 0x2B0005DE  // AppendInterpolatedStringHandler::AppendFormatted
  IL_008E: ldloca.s 7
  IL_0090: ldstr 0x70003AF2  // "    "
  IL_0095: call 0x0A000B1E  // AppendInterpolatedStringHandler::AppendLiteral
  IL_009A: ldloca.s 7
  IL_009C: ldloc.s 4
  IL_009E: call 0x0A000B1F  // AppendInterpolatedStringHandler::AppendFormatted
  IL_00A3: ldloca.s 7
  IL_00A5: callvirt 0x0A000B20  // System.Text.StringBuilder::AppendLine
  IL_00AA: pop
  IL_00AB: ldloc.s 5
  IL_00AD: brfalse.s IL_00F2
  IL_00AF: ldloc.2
  IL_00B0: stloc.s 6
  IL_00B2: ldloc.s 6
  IL_00B4: ldloca.s 7
  IL_00B6: ldc.i4.6
  IL_00B7: ldc.i4.2
  IL_00B8: ldloc.s 6
  IL_00BA: call 0x0A000B1D  // AppendInterpolatedStringHandler::.ctor
  IL_00BF: ldloca.s 7
  IL_00C1: ldstr 0x7002A87F  // "+ "
  IL_00C6: call 0x0A000B1E  // AppendInterpolatedStringHandler::AppendLiteral
  IL_00CB: ldloca.s 7
  IL_00CD: ldloc.3
  IL_00CE: ldc.i4.1
  IL_00CF: add
  IL_00D0: call 0x2B0005DE  // AppendInterpolatedStringHandler::AppendFormatted
  IL_00D5: ldloca.s 7
  IL_00D7: ldstr 0x70003AF2  // "    "
  IL_00DC: call 0x0A000B1E  // AppendInterpolatedStringHandler::AppendLiteral
  IL_00E1: ldloca.s 7
  IL_00E3: ldloc.s 5
  IL_00E5: call 0x0A000B1F  // AppendInterpolatedStringHandler::AppendFormatted
  IL_00EA: ldloca.s 7
  IL_00EC: callvirt 0x0A000B20  // System.Text.StringBuilder::AppendLine
  IL_00F1: pop
  IL_00F2: ldloc.2
  IL_00F3: callvirt 0x0A000A12  // System.Text.StringBuilder::get_Length
  IL_00F8: ldc.i4 32000
  IL_00FD: ble.s IL_010D
  IL_00FF: ldloc.2
  IL_0100: ldstr 0x7002A885  // "…预览已截断"
  IL_0105: callvirt 0x0A000B23  // System.Text.StringBuilder::AppendLine
  IL_010A: pop
  IL_010B: br.s IL_0122
  IL_010D: ldloc.3
  IL_010E: ldc.i4.1
  IL_010F: add
  IL_0110: stloc.3
  IL_0111: ldloc.3
  IL_0112: ldloc.0
  IL_0113: ldlen
  IL_0114: conv.i4
  IL_0115: ldloc.1
  IL_0116: ldlen
  IL_0117: conv.i4
  IL_0118: call 0x0A00019B  // System.Math::Max
  IL_011D: blt IL_0044
  IL_0122: ldloc.2
  IL_0123: callvirt 0x0A000A12  // System.Text.StringBuilder::get_Length
  IL_0128: brfalse.s IL_0131
  IL_012A: ldloc.2
  IL_012B: callvirt 0x0A00001C  // System.Object::ToString
  IL_0130: ret
  IL_0131: ldstr 0x7002A893  // "仅换行符发生变化。"
  IL_0136: ret
.end

.method 0x060017EC Frame::.ctor
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x0400156F  // Frame::<Path>k__BackingField
  IL_0007: ldarg.0
  IL_0008: ldarg.2
  IL_0009: stfld 0x04001570  // Frame::<Line>k__BackingField
  IL_000E: ldarg.0
  IL_000F: ldarg.3
  IL_0010: stfld 0x04001571  // Frame::<Summary>k__BackingField
  IL_0015: ldarg.0
  IL_0016: call 0x0A000008  // System.Object::.ctor
  IL_001B: ret
.end

.method 0x060017ED Frame::get_EqualityContract
.header 0x2 8 0x0
  IL_0000: ldtoken 0x020003F0  // Frame
  IL_0005: call 0x0A000083  // System.Type::GetTypeFromHandle
  IL_000A: ret
.end

.method 0x060017EE Frame::get_Path
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x0400156F  // Frame::<Path>k__BackingField
  IL_0006: ret
.end

.method 0x060017EF Frame::set_Path
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x0400156F  // Frame::<Path>k__BackingField
  IL_0007: ret
.end

.method 0x060017F0 Frame::get_Line
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04001570  // Frame::<Line>k__BackingField
  IL_0006: ret
.end

.method 0x060017F1 Frame::set_Line
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x04001570  // Frame::<Line>k__BackingField
  IL_0007: ret
.end

.method 0x060017F2 Frame::get_Summary
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04001571  // Frame::<Summary>k__BackingField
  IL_0006: ret
.end

.method 0x060017F3 Frame::set_Summary
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x04001571  // Frame::<Summary>k__BackingField
  IL_0007: ret
.end

.method 0x060017F4 Frame::ToString
.header 0x3013 3 0x11000012
  IL_0000: ldloca.s 0
  IL_0002: ldc.i4.s 15
  IL_0004: ldc.i4.3
  IL_0005: call 0x0A0000C7  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::.ctor
  IL_000A: ldloca.s 0
  IL_000C: ldarg.0
  IL_000D: call 0x060017EE  // Frame::get_Path
  IL_0012: call 0x0A0000CB  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_0017: ldloca.s 0
  IL_0019: ldstr 0x7002A8A7  // "   ·   第 "
  IL_001E: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_0023: ldloca.s 0
  IL_0025: ldarg.0
  IL_0026: call 0x060017F0  // Frame::get_Line
  IL_002B: call 0x2B000006  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_0030: ldloca.s 0
  IL_0032: ldstr 0x7002622A  // " 行    "
  IL_0037: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_003C: ldloca.s 0
  IL_003E: ldarg.0
  IL_003F: call 0x060017F2  // Frame::get_Summary
  IL_0044: call 0x0A0000CB  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_0049: ldloca.s 0
  IL_004B: call 0x0A0000CE  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::ToStringAndClear
  IL_0050: ret
.end

.method 0x060017F5 Frame::PrintMembers
.header 0x3013 2 0x11000020
  IL_0000: call 0x0A000177  // System.Runtime.CompilerServices.RuntimeHelpers::EnsureSufficientExecutionStack
  IL_0005: ldarg.1
  IL_0006: ldstr 0x7000E18E  // "Path = "
  IL_000B: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0010: pop
  IL_0011: ldarg.1
  IL_0012: ldarg.0
  IL_0013: call 0x060017EE  // Frame::get_Path
  IL_0018: callvirt 0x0A000178  // System.Text.StringBuilder::Append
  IL_001D: pop
  IL_001E: ldarg.1
  IL_001F: ldstr 0x7002624A  // ", Line = "
  IL_0024: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0029: pop
  IL_002A: ldarg.1
  IL_002B: ldarg.0
  IL_002C: call 0x060017F0  // Frame::get_Line
  IL_0031: stloc.0
  IL_0032: ldloca.s 0
  IL_0034: constrained. 0x01000071  // System.Int32
  IL_003A: callvirt 0x0A00001C  // System.Object::ToString
  IL_003F: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0044: pop
  IL_0045: ldarg.1
  IL_0046: ldstr 0x7002598C  // ", Summary = "
  IL_004B: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0050: pop
  IL_0051: ldarg.1
  IL_0052: ldarg.0
  IL_0053: call 0x060017F2  // Frame::get_Summary
  IL_0058: callvirt 0x0A000178  // System.Text.StringBuilder::Append
  IL_005D: pop
  IL_005E: ldc.i4.1
  IL_005F: ret
.end

.method 0x060017F6 Frame::op_Inequality
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: call 0x060017F7  // Frame::op_Equality
  IL_0007: ldc.i4.0
  IL_0008: ceq
  IL_000A: ret
.end

.method 0x060017F7 Frame::op_Equality
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: beq.s IL_0011
  IL_0004: ldarg.0
  IL_0005: brfalse.s IL_000F
  IL_0007: ldarg.0
  IL_0008: ldarg.1
  IL_0009: callvirt 0x060017FA  // Frame::Equals
  IL_000E: ret
  IL_000F: ldc.i4.0
  IL_0010: ret
  IL_0011: ldc.i4.1
  IL_0012: ret
.end

.method 0x060017F8 Frame::GetHashCode
.header 0x3013 3 0x0
  IL_0000: call 0x0A000179  // ::get_Default
  IL_0005: ldarg.0
  IL_0006: call 0x060017ED  // Frame::get_EqualityContract
  IL_000B: callvirt 0x0A00017A  // ::GetHashCode
  IL_0010: ldc.i4 -1521134295
  IL_0015: mul
  IL_0016: call 0x0A00017B  // ::get_Default
  IL_001B: ldarg.0
  IL_001C: ldfld 0x0400156F  // Frame::<Path>k__BackingField
  IL_0021: callvirt 0x0A00017C  // ::GetHashCode
  IL_0026: add
  IL_0027: ldc.i4 -1521134295
  IL_002C: mul
  IL_002D: call 0x0A000894  // ::get_Default
  IL_0032: ldarg.0
  IL_0033: ldfld 0x04001570  // Frame::<Line>k__BackingField
  IL_0038: callvirt 0x0A000895  // ::GetHashCode
  IL_003D: add
  IL_003E: ldc.i4 -1521134295
  IL_0043: mul
  IL_0044: call 0x0A00017B  // ::get_Default
  IL_0049: ldarg.0
  IL_004A: ldfld 0x04001571  // Frame::<Summary>k__BackingField
  IL_004F: callvirt 0x0A00017C  // ::GetHashCode
  IL_0054: add
  IL_0055: ret
.end

.method 0x060017F9 Frame::Equals
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: isinst 0x020003F0  // Frame
  IL_0007: call 0x060017FA  // Frame::Equals
  IL_000C: ret
.end

.method 0x060017FA Frame::Equals
.header 0x3013 3 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: beq.s IL_0063
  IL_0004: ldarg.1
  IL_0005: brfalse.s IL_0061
  IL_0007: ldarg.0
  IL_0008: call 0x060017ED  // Frame::get_EqualityContract
  IL_000D: ldarg.1
  IL_000E: callvirt 0x060017ED  // Frame::get_EqualityContract
  IL_0013: call 0x0A00017F  // System.Type::op_Equality
  IL_0018: brfalse.s IL_0061
  IL_001A: call 0x0A00017B  // ::get_Default
  IL_001F: ldarg.0
  IL_0020: ldfld 0x0400156F  // Frame::<Path>k__BackingField
  IL_0025: ldarg.1
  IL_0026: ldfld 0x0400156F  // Frame::<Path>k__BackingField
  IL_002B: callvirt 0x0A000180  // ::Equals
  IL_0030: brfalse.s IL_0061
  IL_0032: call 0x0A000894  // ::get_Default
  IL_0037: ldarg.0
  IL_0038: ldfld 0x04001570  // Frame::<Line>k__BackingField
  IL_003D: ldarg.1
  IL_003E: ldfld 0x04001570  // Frame::<Line>k__BackingField
  IL_0043: callvirt 0x0A000899  // ::Equals
  IL_0048: brfalse.s IL_0061
  IL_004A: call 0x0A00017B  // ::get_Default
  IL_004F: ldarg.0
  IL_0050: ldfld 0x04001571  // Frame::<Summary>k__BackingField
  IL_0055: ldarg.1
  IL_0056: ldfld 0x04001571  // Frame::<Summary>k__BackingField
  IL_005B: callvirt 0x0A000180  // ::Equals
  IL_0060: ret
  IL_0061: ldc.i4.0
  IL_0062: ret
  IL_0063: ldc.i4.1
  IL_0064: ret
.end

.method 0x060017FB Frame::<Clone>$
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: newobj 0x060017FC  // Frame::.ctor
  IL_0006: ret
.end

.method 0x060017FC Frame::.ctor
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x0A000008  // System.Object::.ctor
  IL_0006: ldarg.0
  IL_0007: ldarg.1
  IL_0008: ldfld 0x0400156F  // Frame::<Path>k__BackingField
  IL_000D: stfld 0x0400156F  // Frame::<Path>k__BackingField
  IL_0012: ldarg.0
  IL_0013: ldarg.1
  IL_0014: ldfld 0x04001570  // Frame::<Line>k__BackingField
  IL_0019: stfld 0x04001570  // Frame::<Line>k__BackingField
  IL_001E: ldarg.0
  IL_001F: ldarg.1
  IL_0020: ldfld 0x04001571  // Frame::<Summary>k__BackingField
  IL_0025: stfld 0x04001571  // Frame::<Summary>k__BackingField
  IL_002A: ret
.end

.method 0x060017FD Frame::Deconstruct
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: ldarg.0
  IL_0002: call 0x060017EE  // Frame::get_Path
  IL_0007: stind.ref
  IL_0008: ldarg.2
  IL_0009: ldarg.0
  IL_000A: call 0x060017F0  // Frame::get_Line
  IL_000F: stind.i4
  IL_0010: ldarg.3
  IL_0011: ldarg.0
  IL_0012: call 0x060017F2  // Frame::get_Summary
  IL_0017: stind.ref
  IL_0018: ret
.end

.method 0x060017FE <>c::.cctor
.header 0x2 8 0x0
  IL_0000: newobj 0x060017FF  // <>c::.ctor
  IL_0005: stsfld 0x04001573  // <>c::<>9
  IL_000A: ret
.end

.method 0x06001802 <>c__DisplayClass2_0::<ProjectReferences>b__0
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04001575  // <>c__DisplayClass2_0::project
  IL_0006: ldarg.1
  IL_0007: call 0x060017E8  // RuinaModStudio.Services.SourceWorkspace::Dependency
  IL_000C: ret
.end

.method 0x06001803 <>c__DisplayClass2_0::<ProjectReferences>b__2
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04001575  // <>c__DisplayClass2_0::project
  IL_0006: ldarg.1
  IL_0007: callvirt 0x0A000108  // System.String::Trim
  IL_000C: call 0x060017E8  // RuinaModStudio.Services.SourceWorkspace::Dependency
  IL_0011: ret
.end
