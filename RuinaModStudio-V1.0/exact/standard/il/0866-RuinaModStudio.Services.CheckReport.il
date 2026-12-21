
.method 0x060011C0 RuinaModStudio.Services.CheckReport::Summary
.header 0x3013 3 0x110004ad
  IL_0000: ldarg.0
  IL_0001: ldsfld 0x0400132A  // <>c::<>9__0_0
  IL_0006: dup
  IL_0007: brtrue.s IL_0020
  IL_0009: pop
  IL_000A: ldsfld 0x04001329  // <>c::<>9
  IL_000F: ldftn 0x060011C5  // <>c::<Summary>b__0_0
  IL_0015: newobj 0x0A0000E3  // ::.ctor
  IL_001A: dup
  IL_001B: stsfld 0x0400132A  // <>c::<>9__0_0
  IL_0020: call 0x2B000595  // System.Linq.Enumerable::Count
  IL_0025: stloc.0
  IL_0026: ldloca.s 1
  IL_0028: ldc.i4.s 11
  IL_002A: ldc.i4.2
  IL_002B: call 0x0A0000C7  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::.ctor
  IL_0030: ldloca.s 1
  IL_0032: ldloc.0
  IL_0033: call 0x2B000006  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_0038: ldloca.s 1
  IL_003A: ldstr 0x7002118D  // " 个错误 · "
  IL_003F: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_0044: ldloca.s 1
  IL_0046: ldarg.0
  IL_0047: callvirt 0x0A000463  // ::get_Count
  IL_004C: ldloc.0
  IL_004D: sub
  IL_004E: call 0x2B000006  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_0053: ldloca.s 1
  IL_0055: ldstr 0x7002119D  // " 个警告"
  IL_005A: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_005F: ldloca.s 1
  IL_0061: call 0x0A0000CE  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::ToStringAndClear
  IL_0066: ret
.end

.method 0x060011C1 RuinaModStudio.Services.CheckReport::Format
.header 0x3013 4 0x110004ae
  IL_0000: ldarg.0
  IL_0001: callvirt 0x06001590  // RuinaModStudio.Services.ValidationFinding::get_File
  IL_0006: stloc.0
  IL_0007: ldarg.0
  IL_0008: callvirt 0x06001592  // RuinaModStudio.Services.ValidationFinding::get_Line
  IL_000D: stloc.2
  IL_000E: ldloca.s 2
  IL_0010: call 0x0A0001D8  // ::get_HasValue
  IL_0015: brfalse.s IL_0056
  IL_0017: ldloca.s 2
  IL_0019: call 0x0A0001DA  // ::GetValueOrDefault
  IL_001E: stloc.1
  IL_001F: ldloc.0
  IL_0020: ldloca.s 3
  IL_0022: ldc.i4.7
  IL_0023: ldc.i4.1
  IL_0024: call 0x0A0000C7  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::.ctor
  IL_0029: ldloca.s 3
  IL_002B: ldstr 0x700211A7  // " (第 "
  IL_0030: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_0035: ldloca.s 3
  IL_0037: ldloc.1
  IL_0038: call 0x2B000006  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_003D: ldloca.s 3
  IL_003F: ldstr 0x700211B1  // " 行)"
  IL_0044: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_0049: ldloca.s 3
  IL_004B: call 0x0A0000CE  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::ToStringAndClear
  IL_0050: call 0x0A0000DE  // System.String::Concat
  IL_0055: stloc.0
  IL_0056: ldloca.s 4
  IL_0058: ldc.i4.5
  IL_0059: ldc.i4.3
  IL_005A: call 0x0A0000C7  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::.ctor
  IL_005F: ldloca.s 4
  IL_0061: ldstr 0x700007A6  // "["
  IL_0066: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_006B: ldloca.s 4
  IL_006D: ldarg.0
  IL_006E: callvirt 0x06001594  // RuinaModStudio.Services.ValidationFinding::get_IsBlocking
  IL_0073: brtrue.s IL_007C
  IL_0075: ldstr 0x700211B9  // "警告"
  IL_007A: br.s IL_0081
  IL_007C: ldstr 0x700211BF  // "错误"
  IL_0081: call 0x0A0000CB  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_0086: ldloca.s 4
  IL_0088: ldstr 0x700007AE  // "] "
  IL_008D: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_0092: ldloca.s 4
  IL_0094: ldloc.0
  IL_0095: call 0x0A0000CB  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_009A: ldloca.s 4
  IL_009C: ldstr 0x70004E46  // "  "
  IL_00A1: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_00A6: ldloca.s 4
  IL_00A8: ldarg.0
  IL_00A9: callvirt 0x0600158E  // RuinaModStudio.Services.ValidationFinding::get_Message
  IL_00AE: call 0x0A0000CB  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_00B3: ldloca.s 4
  IL_00B5: call 0x0A0000CE  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::ToStringAndClear
  IL_00BA: ret
.end

.method 0x060011C2 RuinaModStudio.Services.CheckReport::Export
.header 0x301b 8 0x110004af
  IL_0000: ldarg.0
  IL_0001: ldarg.2
  IL_0002: call 0x06000D29  // RuinaModStudio.Services.ModProjectService::ReportPath
  IL_0007: starg.s 2
  IL_0009: ldarg.2
  IL_000A: call 0x0A0002F9  // System.IO.Path::GetExtension
  IL_000F: ldstr 0x7000D68E  // ".json"
  IL_0014: ldc.i4.5
  IL_0015: callvirt 0x0A000468  // System.String::Equals
  IL_001A: brfalse IL_00C4
  IL_001F: ldarg.1
  IL_0020: ldsfld 0x0400132B  // <>c::<>9__2_0
  IL_0025: dup
  IL_0026: brtrue.s IL_003F
  IL_0028: pop
  IL_0029: ldsfld 0x04001329  // <>c::<>9
  IL_002E: ldftn 0x060011C6  // <>c::<Export>b__2_0
  IL_0034: newobj 0x0A0000E3  // ::.ctor
  IL_0039: dup
  IL_003A: stsfld 0x0400132B  // <>c::<>9__2_0
  IL_003F: call 0x2B000595  // System.Linq.Enumerable::Count
  IL_0044: stloc.1
  IL_0045: ldc.i4.1
  IL_0046: ldstr 0x700211C5  // "RuinaModStudio"
  IL_004B: ldstr 0x700211E3  // "1.0.0"
  IL_0050: ldarg.0
  IL_0051: callvirt 0x06001B00  // RuinaModStudio.Models.ModProject::get_Title
  IL_0056: ldarg.0
  IL_0057: callvirt 0x06001B02  // RuinaModStudio.Models.ModProject::get_Id
  IL_005C: ldarg.0
  IL_005D: callvirt 0x06001AFE  // RuinaModStudio.Models.ModProject::get_RootPath
  IL_0062: newobj 0x0A000B39  // ::.ctor
  IL_0067: ldarg.1
  IL_0068: callvirt 0x0A000463  // ::get_Count
  IL_006D: ldloc.1
  IL_006E: ldarg.1
  IL_006F: callvirt 0x0A000463  // ::get_Count
  IL_0074: ldloc.1
  IL_0075: sub
  IL_0076: newobj 0x0A000B3A  // ::.ctor
  IL_007B: ldarg.1
  IL_007C: ldsfld 0x0400132C  // <>c::<>9__2_1
  IL_0081: dup
  IL_0082: brtrue.s IL_009B
  IL_0084: pop
  IL_0085: ldsfld 0x04001329  // <>c::<>9
  IL_008A: ldftn 0x060011C7  // <>c::<Export>b__2_1
  IL_0090: newobj 0x0A000B3B  // ::.ctor
  IL_0095: dup
  IL_0096: stsfld 0x0400132C  // <>c::<>9__2_1
  IL_009B: call 0x2B000596  // System.Linq.Enumerable::Select
  IL_00A0: newobj 0x0A000B3C  // ::.ctor
  IL_00A5: stloc.2
  IL_00A6: ldarg.2
  IL_00A7: ldloc.2
  IL_00A8: newobj 0x0A000A03  // System.Text.Json.JsonSerializerOptions::.ctor
  IL_00AD: dup
  IL_00AE: ldc.i4.1
  IL_00AF: callvirt 0x0A0000FD  // System.Text.Json.JsonSerializerOptions::set_WriteIndented
  IL_00B4: call 0x2B000597  // System.Text.Json.JsonSerializer::Serialize
  IL_00B9: ldstr 0x7000D68E  // ".json"
  IL_00BE: call 0x06000D2A  // RuinaModStudio.Services.ModProjectService::WriteOutput
  IL_00C3: ret
  IL_00C4: ldstr 0x700211EF  // "# Library of Ruina Mod Studio · 项目检查报告\n\n"
  IL_00C9: newobj 0x0A00094B  // System.Text.StringBuilder::.ctor
  IL_00CE: stloc.s 5
  IL_00D0: ldloc.s 5
  IL_00D2: ldloca.s 6
  IL_00D4: ldc.i4.8
  IL_00D5: ldc.i4.2
  IL_00D6: ldloc.s 5
  IL_00D8: call 0x0A000B3D  // AppendInterpolatedStringHandler::.ctor
  IL_00DD: ldloca.s 6
  IL_00DF: ldstr 0x70021241  // "- 项目 "
  IL_00E4: call 0x0A000B3E  // AppendInterpolatedStringHandler::AppendLiteral
  IL_00E9: ldloca.s 6
  IL_00EB: ldarg.0
  IL_00EC: callvirt 0x06001B00  // RuinaModStudio.Models.ModProject::get_Title
  IL_00F1: call 0x0A000B3F  // AppendInterpolatedStringHandler::AppendFormatted
  IL_00F6: ldloca.s 6
  IL_00F8: ldstr 0x70019226  // " ("
  IL_00FD: call 0x0A000B3E  // AppendInterpolatedStringHandler::AppendLiteral
  IL_0102: ldloca.s 6
  IL_0104: ldarg.0
  IL_0105: callvirt 0x06001B02  // RuinaModStudio.Models.ModProject::get_Id
  IL_010A: call 0x0A000B3F  // AppendInterpolatedStringHandler::AppendFormatted
  IL_010F: ldloca.s 6
  IL_0111: ldstr 0x7001922C  // ")"
  IL_0116: call 0x0A000B3E  // AppendInterpolatedStringHandler::AppendLiteral
  IL_011B: ldloca.s 6
  IL_011D: callvirt 0x0A000B40  // System.Text.StringBuilder::AppendLine
  IL_0122: stloc.s 4
  IL_0124: ldloc.s 4
  IL_0126: ldloca.s 7
  IL_0128: ldc.i4.7
  IL_0129: ldc.i4.1
  IL_012A: ldloc.s 4
  IL_012C: call 0x0A000B3D  // AppendInterpolatedStringHandler::.ctor
  IL_0131: ldloca.s 7
  IL_0133: ldstr 0x7002124D  // "- 检查时间 "
  IL_0138: call 0x0A000B3E  // AppendInterpolatedStringHandler::AppendLiteral
  IL_013D: ldloca.s 7
  IL_013F: call 0x0A000B41  // System.DateTimeOffset::get_Now
  IL_0144: ldstr 0x7002125D  // "yyyy-MM-dd HH:mm:ss zzz"
  IL_0149: call 0x2B000598  // AppendInterpolatedStringHandler::AppendFormatted
  IL_014E: ldloca.s 7
  IL_0150: callvirt 0x0A000B40  // System.Text.StringBuilder::AppendLine
  IL_0155: stloc.3
  IL_0156: ldloc.3
  IL_0157: ldloca.s 8
  IL_0159: ldc.i4.2
  IL_015A: ldc.i4.1
  IL_015B: ldloc.3
  IL_015C: call 0x0A000B3D  // AppendInterpolatedStringHandler::.ctor
  IL_0161: ldloca.s 8
  IL_0163: ldstr 0x7002128D  // "- "
  IL_0168: call 0x0A000B3E  // AppendInterpolatedStringHandler::AppendLiteral
  IL_016D: ldloca.s 8
  IL_016F: ldarg.1
  IL_0170: call 0x060011C0  // RuinaModStudio.Services.CheckReport::Summary
  IL_0175: call 0x0A000B3F  // AppendInterpolatedStringHandler::AppendFormatted
  IL_017A: ldloca.s 8
  IL_017C: callvirt 0x0A000B40  // System.Text.StringBuilder::AppendLine
  IL_0181: ldstr 0x70021293  // "\n## 检查结果\n"
  IL_0186: callvirt 0x0A000B43  // System.Text.StringBuilder::AppendLine
  IL_018B: stloc.0
  IL_018C: ldarg.1
  IL_018D: callvirt 0x0A000463  // ::get_Count
  IL_0192: brtrue.s IL_01A0
  IL_0194: ldloc.0
  IL_0195: ldstr 0x700212A7  // "未发现静态检查问题。"
  IL_019A: callvirt 0x0A000B43  // System.Text.StringBuilder::AppendLine
  IL_019F: pop
  IL_01A0: ldarg.1
  IL_01A1: callvirt 0x0A0000E1  // ::GetEnumerator
  IL_01A6: stloc.s 9
  IL_01A8: br.s IL_01E2
  IL_01AA: ldloc.s 9
  IL_01AC: callvirt 0x0A0000E2  // ::get_Current
  IL_01B1: stloc.s 10
  IL_01B3: ldloc.0
  IL_01B4: stloc.3
  IL_01B5: ldloc.3
  IL_01B6: ldc.i4.2
  IL_01B7: ldc.i4.1
  IL_01B8: ldloc.3
  IL_01B9: newobj 0x0A000B3D  // AppendInterpolatedStringHandler::.ctor
  IL_01BE: stloc.s 6
  IL_01C0: ldloca.s 6
  IL_01C2: ldstr 0x7002128D  // "- "
  IL_01C7: call 0x0A000B3E  // AppendInterpolatedStringHandler::AppendLiteral
  IL_01CC: ldloca.s 6
  IL_01CE: ldloc.s 10
  IL_01D0: call 0x060011C1  // RuinaModStudio.Services.CheckReport::Format
  IL_01D5: call 0x0A000B3F  // AppendInterpolatedStringHandler::AppendFormatted
  IL_01DA: ldloca.s 6
  IL_01DC: callvirt 0x0A000B40  // System.Text.StringBuilder::AppendLine
  IL_01E1: pop
  IL_01E2: ldloc.s 9
  IL_01E4: callvirt 0x0A00005D  // System.Collections.IEnumerator::MoveNext
  IL_01E9: brtrue.s IL_01AA
  IL_01EB: leave.s IL_01F9
  IL_01ED: ldloc.s 9
  IL_01EF: brfalse.s IL_01F8
  IL_01F1: ldloc.s 9
  IL_01F3: callvirt 0x0A00005F  // System.IDisposable::Dispose
  IL_01F8: endfinally
  IL_01F9: ldloc.0
  IL_01FA: ldstr 0x700212BD  // "\n请在游戏中继续验证 DLL 加载及实际效果。"
  IL_01FF: callvirt 0x0A000B43  // System.Text.StringBuilder::AppendLine
  IL_0204: pop
  IL_0205: ldarg.2
  IL_0206: ldloc.0
  IL_0207: callvirt 0x0A00001C  // System.Object::ToString
  IL_020C: ldstr 0x7000D676  // ".md"
  IL_0211: call 0x06000D2A  // RuinaModStudio.Services.ModProjectService::WriteOutput
  IL_0216: ret
.eh.small 2 424 69 493 12 0
.end

.method 0x060011C3 <>c::.cctor
.header 0x2 8 0x0
  IL_0000: newobj 0x060011C4  // <>c::.ctor
  IL_0005: stsfld 0x04001329  // <>c::<>9
  IL_000A: ret
.end

.method 0x060011C7 <>c::<Export>b__2_1
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: callvirt 0x0600158C  // RuinaModStudio.Services.ValidationFinding::get_Severity
  IL_0006: ldarg.1
  IL_0007: callvirt 0x0600158E  // RuinaModStudio.Services.ValidationFinding::get_Message
  IL_000C: ldarg.1
  IL_000D: callvirt 0x06001590  // RuinaModStudio.Services.ValidationFinding::get_File
  IL_0012: ldarg.1
  IL_0013: callvirt 0x06001592  // RuinaModStudio.Services.ValidationFinding::get_Line
  IL_0018: newobj 0x0A000B44  // ::.ctor
  IL_001D: ret
.end
