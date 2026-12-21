
.method 0x06001804 RuinaModStudio.Services.StartupRecovery::get_DirectoryName
.header 0x2 8 0x0
  IL_0000: call 0x060018F0  // RuinaModStudio.Services.UserDataFile::get_StudioDirectory
  IL_0005: ldstr 0x700221B4  // "Recovery"
  IL_000A: call 0x0A00010B  // System.IO.Path::Combine
  IL_000F: ret
.end

.method 0x06001805 RuinaModStudio.Services.StartupRecovery::get_Settings
.header 0x2 8 0x0
  IL_0000: call 0x060018F0  // RuinaModStudio.Services.UserDataFile::get_StudioDirectory
  IL_0005: ldstr 0x7002892C  // "settings.json"
  IL_000A: call 0x0A00010B  // System.IO.Path::Combine
  IL_000F: ret
.end

.method 0x06001806 RuinaModStudio.Services.StartupRecovery::get_Good
.header 0x2 8 0x0
  IL_0000: call 0x06001804  // RuinaModStudio.Services.StartupRecovery::get_DirectoryName
  IL_0005: ldstr 0x7002A8BB  // "last-good.json"
  IL_000A: call 0x0A00010B  // System.IO.Path::Combine
  IL_000F: ret
.end

.method 0x06001807 RuinaModStudio.Services.StartupRecovery::get_Interrupted
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04001577  // RuinaModStudio.Services.StartupRecovery::<Interrupted>k__BackingField
  IL_0006: ret
.end

.method 0x06001808 RuinaModStudio.Services.StartupRecovery::set_Interrupted
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x04001577  // RuinaModStudio.Services.StartupRecovery::<Interrupted>k__BackingField
  IL_0007: ret
.end

.method 0x06001809 RuinaModStudio.Services.StartupRecovery::get_InvalidProfile
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04001578  // RuinaModStudio.Services.StartupRecovery::<InvalidProfile>k__BackingField
  IL_0006: ret
.end

.method 0x0600180A RuinaModStudio.Services.StartupRecovery::set_InvalidProfile
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x04001578  // RuinaModStudio.Services.StartupRecovery::<InvalidProfile>k__BackingField
  IL_0007: ret
.end

.method 0x0600180B RuinaModStudio.Services.StartupRecovery::get_NeedsSafeMode
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x06001807  // RuinaModStudio.Services.StartupRecovery::get_Interrupted
  IL_0006: brtrue.s IL_000F
  IL_0008: ldarg.0
  IL_0009: call 0x06001809  // RuinaModStudio.Services.StartupRecovery::get_InvalidProfile
  IL_000E: ret
  IL_000F: ldc.i4.1
  IL_0010: ret
.end

.method 0x0600180C RuinaModStudio.Services.StartupRecovery::get_HasGood
.header 0x2 8 0x0
  IL_0000: call 0x06001806  // RuinaModStudio.Services.StartupRecovery::get_Good
  IL_0005: call 0x0A0002AC  // System.IO.File::Exists
  IL_000A: ret
.end

.method 0x0600180D RuinaModStudio.Services.StartupRecovery::ReadProfile
.header 0x301b 2 0x11000447
  IL_0000: ldarg.0
  IL_0001: call 0x06000CF6  // RuinaModStudio.Services.ModProjectService::RequireWritableDestination
  IL_0006: ldarg.0
  IL_0007: call 0x0A0002FD  // System.IO.File::OpenRead
  IL_000C: stloc.0
  IL_000D: ldloc.0
  IL_000E: callvirt 0x0A0008D5  // System.IO.Stream::get_Length
  IL_0013: ldc.i4 1048576
  IL_0018: conv.i8
  IL_0019: ble.s IL_0026
  IL_001B: ldstr 0x7002A8D9  // "设置超过 1 MiB。"
  IL_0020: newobj 0x0A0001F7  // System.IO.InvalidDataException::.ctor
  IL_0025: throw
  IL_0026: ldloc.0
  IL_0027: callvirt 0x0A0008D5  // System.IO.Stream::get_Length
  IL_002C: conv.ovf.i
  IL_002D: newarr 0x010001C0  // System.Byte
  IL_0032: stloc.1
  IL_0033: ldloc.0
  IL_0034: ldloc.1
  IL_0035: call 0x0A0008CB  // ::op_Implicit
  IL_003A: callvirt 0x0A0008D6  // System.IO.Stream::ReadExactly
  IL_003F: ldloc.1
  IL_0040: call 0x0A00045C  // ::op_Implicit
  IL_0045: ldnull
  IL_0046: call 0x2B0005DF  // System.Text.Json.JsonSerializer::Deserialize
  IL_004B: brtrue.s IL_0058
  IL_004D: ldstr 0x7002A8F1  // "无法识别设置。"
  IL_0052: newobj 0x0A0001F7  // System.IO.InvalidDataException::.ctor
  IL_0057: throw
  IL_0058: ldloc.1
  IL_0059: stloc.2
  IL_005A: leave.s IL_0066
  IL_005C: ldloc.0
  IL_005D: brfalse.s IL_0065
  IL_005F: ldloc.0
  IL_0060: callvirt 0x0A00005F  // System.IDisposable::Dispose
  IL_0065: endfinally
  IL_0066: ldloc.2
  IL_0067: ret
.eh.small 2 13 79 92 10 0
.end

.method 0x0600180E RuinaModStudio.Services.StartupRecovery::Begin
.header 0x301b 5 0x11000534
  IL_0000: newobj 0x06001813  // RuinaModStudio.Services.StartupRecovery::.ctor
  IL_0005: stloc.0
  IL_0006: call 0x06001805  // RuinaModStudio.Services.StartupRecovery::get_Settings
  IL_000B: call 0x0A0002AC  // System.IO.File::Exists
  IL_0010: brfalse.s IL_0090
  IL_0012: call 0x06001805  // RuinaModStudio.Services.StartupRecovery::get_Settings
  IL_0017: call 0x0600180D  // RuinaModStudio.Services.StartupRecovery::ReadProfile
  IL_001C: call 0x0A00045C  // ::op_Implicit
  IL_0021: ldnull
  IL_0022: call 0x2B0005DF  // System.Text.Json.JsonSerializer::Deserialize
  IL_0027: callvirt 0x06001AB3  // RuinaModStudio.Models.UserSettings::get_DisabledFeatures
  IL_002C: dup
  IL_002D: brtrue.s IL_0033
  IL_002F: pop
  IL_0030: ldc.i4.0
  IL_0031: br.s IL_0042
  IL_0033: ldstr 0x70003D08  // "recovery"
  IL_0038: call 0x0A000241  // System.StringComparer::get_OrdinalIgnoreCase
  IL_003D: call 0x2B000209  // System.Linq.Enumerable::Contains
  IL_0042: brfalse.s IL_004B
  IL_0044: ldloc.0
  IL_0045: stloc.1
  IL_0046: leave IL_01C3
  IL_004B: leave.s IL_0090
  IL_004D: isinst 0x01000059  // System.Exception
  IL_0052: dup
  IL_0053: brtrue.s IL_0059
  IL_0055: pop
  IL_0056: ldc.i4.0
  IL_0057: br.s IL_0084
  IL_0059: stloc.2
  IL_005A: ldloc.2
  IL_005B: isinst 0x01000078  // System.IO.InvalidDataException
  IL_0060: brtrue.s IL_007A
  IL_0062: ldloc.2
  IL_0063: isinst 0x01000134  // System.IO.IOException
  IL_0068: brtrue.s IL_007A
  IL_006A: ldloc.2
  IL_006B: isinst 0x01000149  // System.UnauthorizedAccessException
  IL_0070: brtrue.s IL_007A
  IL_0072: ldloc.2
  IL_0073: isinst 0x010001CA  // System.Text.Json.JsonException
  IL_0078: brfalse.s IL_007E
  IL_007A: ldc.i4.1
  IL_007B: stloc.3
  IL_007C: br.s IL_0080
  IL_007E: ldc.i4.0
  IL_007F: stloc.3
  IL_0080: ldloc.3
  IL_0081: ldc.i4.0
  IL_0082: cgt.un
  IL_0084: endfilter
  IL_0086: pop
  IL_0087: ldloc.0
  IL_0088: ldc.i4.1
  IL_0089: callvirt 0x0600180A  // RuinaModStudio.Services.StartupRecovery::set_InvalidProfile
  IL_008E: leave.s IL_0090
  IL_0090: nop
  IL_0091: call 0x06001804  // RuinaModStudio.Services.StartupRecovery::get_DirectoryName
  IL_0096: call 0x06001646  // RuinaModStudio.Services.PortableLayout::Ensure
  IL_009B: stloc.s 4
  IL_009D: ldloc.s 4
  IL_009F: ldstr 0x7002A901  // "desktop-*.lock"
  IL_00A4: call 0x0A0009E5  // System.IO.Directory::EnumerateFiles
  IL_00A9: ldc.i4 256
  IL_00AE: call 0x2B000099  // System.Linq.Enumerable::Take
  IL_00B3: callvirt 0x0A00028A  // ::GetEnumerator
  IL_00B8: stloc.s 5
  IL_00BA: br.s IL_0127
  IL_00BC: ldloc.s 5
  IL_00BE: callvirt 0x0A00028B  // ::get_Current
  IL_00C3: stloc.s 6
  IL_00C5: ldloc.s 6
  IL_00C7: call 0x0A0002FC  // System.IO.Path::GetFileNameWithoutExtension
  IL_00CC: ldc.i4.8
  IL_00CD: callvirt 0x0A0004D3  // System.String::Substring
  IL_00D2: ldstr 0x700014BB  // "N"
  IL_00D7: ldloca.s 7
  IL_00D9: call 0x0A000AF5  // System.Guid::TryParseExact
  IL_00DE: brfalse.s IL_0127
  IL_00E0: nop
  IL_00E1: ldloc.s 6
  IL_00E3: call 0x06000CF6  // RuinaModStudio.Services.ModProjectService::RequireWritableDestination
  IL_00E8: ldloc.s 6
  IL_00EA: ldc.i4.3
  IL_00EB: ldc.i4.3
  IL_00EC: ldc.i4.0
  IL_00ED: newobj 0x0A0008C9  // System.IO.FileStream::.ctor
  IL_00F2: stloc.s 8
  IL_00F4: ldloc.s 8
  IL_00F6: callvirt 0x0A0008D5  // System.IO.Stream::get_Length
  IL_00FB: brfalse.s IL_00FF
  IL_00FD: leave.s IL_0127
  IL_00FF: ldloc.s 8
  IL_0101: callvirt 0x0A000CA3  // System.IO.Stream::Dispose
  IL_0106: ldloc.s 6
  IL_0108: call 0x0A00053D  // System.IO.File::Delete
  IL_010D: ldloc.0
  IL_010E: ldc.i4.1
  IL_010F: callvirt 0x06001808  // RuinaModStudio.Services.StartupRecovery::set_Interrupted
  IL_0114: leave.s IL_0122
  IL_0116: ldloc.s 8
  IL_0118: brfalse.s IL_0121
  IL_011A: ldloc.s 8
  IL_011C: callvirt 0x0A00005F  // System.IDisposable::Dispose
  IL_0121: endfinally
  IL_0122: leave.s IL_0127
  IL_0124: pop
  IL_0125: leave.s IL_0127
  IL_0127: ldloc.s 5
  IL_0129: callvirt 0x0A00005D  // System.Collections.IEnumerator::MoveNext
  IL_012E: brtrue.s IL_00BC
  IL_0130: leave.s IL_013E
  IL_0132: ldloc.s 5
  IL_0134: brfalse.s IL_013D
  IL_0136: ldloc.s 5
  IL_0138: callvirt 0x0A00005F  // System.IDisposable::Dispose
  IL_013D: endfinally
  IL_013E: ldloc.0
  IL_013F: ldloc.s 4
  IL_0141: ldc.i4.s 13
  IL_0143: ldc.i4.1
  IL_0144: newobj 0x0A0000C7  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::.ctor
  IL_0149: stloc.s 9
  IL_014B: ldloca.s 9
  IL_014D: ldstr 0x7002A91F  // "desktop-"
  IL_0152: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_0157: ldloca.s 9
  IL_0159: call 0x0A0000FF  // System.Guid::NewGuid
  IL_015E: ldstr 0x700014BB  // "N"
  IL_0163: call 0x2B000010  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_0168: ldloca.s 9
  IL_016A: ldstr 0x7002A931  // ".lock"
  IL_016F: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_0174: ldloca.s 9
  IL_0176: call 0x0A0000CE  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::ToStringAndClear
  IL_017B: call 0x0A00010B  // System.IO.Path::Combine
  IL_0180: ldc.i4.1
  IL_0181: ldc.i4.3
  IL_0182: ldc.i4.0
  IL_0183: newobj 0x0A0008C9  // System.IO.FileStream::.ctor
  IL_0188: stfld 0x04001576  // RuinaModStudio.Services.StartupRecovery::_lease
  IL_018D: leave.s IL_01C1
  IL_018F: isinst 0x01000059  // System.Exception
  IL_0194: dup
  IL_0195: brtrue.s IL_019B
  IL_0197: pop
  IL_0198: ldc.i4.0
  IL_0199: br.s IL_01BC
  IL_019B: stloc.s 10
  IL_019D: ldloc.s 10
  IL_019F: isinst 0x01000134  // System.IO.IOException
  IL_01A4: brtrue.s IL_01AF
  IL_01A6: ldloc.s 10
  IL_01A8: isinst 0x01000149  // System.UnauthorizedAccessException
  IL_01AD: brfalse.s IL_01B4
  IL_01AF: ldc.i4.1
  IL_01B0: stloc.s 11
  IL_01B2: br.s IL_01B7
  IL_01B4: ldc.i4.0
  IL_01B5: stloc.s 11
  IL_01B7: ldloc.s 11
  IL_01B9: ldc.i4.0
  IL_01BA: cgt.un
  IL_01BC: endfilter
  IL_01BE: pop
  IL_01BF: leave.s IL_01C1
  IL_01C1: ldloc.0
  IL_01C2: ret
  IL_01C3: ldloc.1
  IL_01C4: ret
.eh.small 1 18 59 134 10 77
.eh.small 2 244 34 278 12 0
.eh.small 0 225 67 292 3 16777524
.eh.small 2 186 120 306 12 0
.eh.small 1 145 254 446 3 399
.end

.method 0x0600180F RuinaModStudio.Services.StartupRecovery::Finish
.header 0x301b 3 0x11000535
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04001576  // RuinaModStudio.Services.StartupRecovery::_lease
  IL_0006: brtrue.s IL_0009
  IL_0008: ret
  IL_0009: ldarg.0
  IL_000A: ldfld 0x04001576  // RuinaModStudio.Services.StartupRecovery::_lease
  IL_000F: callvirt 0x0A000CA4  // System.IO.FileStream::get_Name
  IL_0014: stloc.0
  IL_0015: ldarg.0
  IL_0016: call 0x06001810  // RuinaModStudio.Services.StartupRecovery::Dispose
  IL_001B: ldloc.0
  IL_001C: call 0x0A00053D  // System.IO.File::Delete
  IL_0021: ldarg.1
  IL_0022: brtrue.s IL_0089
  IL_0024: call 0x06001805  // RuinaModStudio.Services.StartupRecovery::get_Settings
  IL_0029: call 0x0A0002AC  // System.IO.File::Exists
  IL_002E: brfalse.s IL_0089
  IL_0030: newobj 0x0600181D  // <>c__DisplayClass21_0::.ctor
  IL_0035: stloc.1
  IL_0036: ldloc.1
  IL_0037: call 0x06001805  // RuinaModStudio.Services.StartupRecovery::get_Settings
  IL_003C: call 0x0600180D  // RuinaModStudio.Services.StartupRecovery::ReadProfile
  IL_0041: stfld 0x0400157F  // <>c__DisplayClass21_0::bytes
  IL_0046: ldloc.1
  IL_0047: ldfld 0x0400157F  // <>c__DisplayClass21_0::bytes
  IL_004C: call 0x0A00045C  // ::op_Implicit
  IL_0051: ldnull
  IL_0052: call 0x2B0005DF  // System.Text.Json.JsonSerializer::Deserialize
  IL_0057: callvirt 0x06001AB3  // RuinaModStudio.Models.UserSettings::get_DisabledFeatures
  IL_005C: dup
  IL_005D: brtrue.s IL_0063
  IL_005F: pop
  IL_0060: ldc.i4.1
  IL_0061: br.s IL_0070
  IL_0063: ldstr 0x70003D08  // "recovery"
  IL_0068: call 0x0A00042A  // ::Contains
  IL_006D: ldc.i4.0
  IL_006E: ceq
  IL_0070: brfalse.s IL_0089
  IL_0072: call 0x06001806  // RuinaModStudio.Services.StartupRecovery::get_Good
  IL_0077: ldloc.1
  IL_0078: ldftn 0x0600181E  // <>c__DisplayClass21_0::<Finish>b__0
  IL_007E: newobj 0x0A0002FE  // ::.ctor
  IL_0083: ldc.i4.1
  IL_0084: call 0x060018F4  // RuinaModStudio.Services.UserDataFile::Write
  IL_0089: leave.s IL_00C7
  IL_008B: isinst 0x01000059  // System.Exception
  IL_0090: dup
  IL_0091: brtrue.s IL_0097
  IL_0093: pop
  IL_0094: ldc.i4.0
  IL_0095: br.s IL_00C2
  IL_0097: stloc.2
  IL_0098: ldloc.2
  IL_0099: isinst 0x01000134  // System.IO.IOException
  IL_009E: brtrue.s IL_00B8
  IL_00A0: ldloc.2
  IL_00A1: isinst 0x01000149  // System.UnauthorizedAccessException
  IL_00A6: brtrue.s IL_00B8
  IL_00A8: ldloc.2
  IL_00A9: isinst 0x01000078  // System.IO.InvalidDataException
  IL_00AE: brtrue.s IL_00B8
  IL_00B0: ldloc.2
  IL_00B1: isinst 0x010001CA  // System.Text.Json.JsonException
  IL_00B6: brfalse.s IL_00BC
  IL_00B8: ldc.i4.1
  IL_00B9: stloc.3
  IL_00BA: br.s IL_00BE
  IL_00BC: ldc.i4.0
  IL_00BD: stloc.3
  IL_00BE: ldloc.3
  IL_00BF: ldc.i4.0
  IL_00C0: cgt.un
  IL_00C2: endfilter
  IL_00C4: pop
  IL_00C5: leave.s IL_00C7
  IL_00C7: ret
.eh.small 1 27 112 196 3 139
.end

.method 0x06001810 RuinaModStudio.Services.StartupRecovery::Dispose
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04001576  // RuinaModStudio.Services.StartupRecovery::_lease
  IL_0006: dup
  IL_0007: brtrue.s IL_000C
  IL_0009: pop
  IL_000A: br.s IL_0011
  IL_000C: call 0x0A000CA3  // System.IO.Stream::Dispose
  IL_0011: ldarg.0
  IL_0012: ldnull
  IL_0013: stfld 0x04001576  // RuinaModStudio.Services.StartupRecovery::_lease
  IL_0018: ret
.end

.method 0x06001811 RuinaModStudio.Services.StartupRecovery::Restore
.header 0x301b 6 0x11000536
  IL_0000: newobj 0x0600181F  // <>c__DisplayClass23_0::.ctor
  IL_0005: stloc.0
  IL_0006: ldloc.0
  IL_0007: ldarg.0
  IL_0008: brtrue.s IL_0016
  IL_000A: call 0x06001806  // RuinaModStudio.Services.StartupRecovery::get_Good
  IL_000F: call 0x0600180D  // RuinaModStudio.Services.StartupRecovery::ReadProfile
  IL_0014: br.s IL_006F
  IL_0016: newobj 0x06001AE9  // RuinaModStudio.Models.UserSettings::.ctor
  IL_001B: dup
  IL_001C: ldsfld 0x04001352  // RuinaModStudio.Services.FeatureCatalog::Profiles
  IL_0021: ldstr 0x7000277C  // "新手"
  IL_0026: callvirt 0x0A000287  // ::get_Item
  IL_002B: call 0x2B000036  // System.Linq.Enumerable::ToList
  IL_0030: callvirt 0x06001AB4  // RuinaModStudio.Models.UserSettings::set_DisabledFeatures
  IL_0035: dup
  IL_0036: ldsfld 0x04001351  // RuinaModStudio.Services.FeatureCatalog::Items
  IL_003B: ldsfld 0x0400157A  // <>c::<>9__23_1
  IL_0040: dup
  IL_0041: brtrue.s IL_005A
  IL_0043: pop
  IL_0044: ldsfld 0x04001579  // <>c::<>9
  IL_0049: ldftn 0x06001818  // <>c::<Restore>b__23_1
  IL_004F: newobj 0x0A000246  // ::.ctor
  IL_0054: dup
  IL_0055: stsfld 0x0400157A  // <>c::<>9__23_1
  IL_005A: call 0x2B000049  // System.Linq.Enumerable::Select
  IL_005F: call 0x2B000036  // System.Linq.Enumerable::ToList
  IL_0064: callvirt 0x06001AAE  // RuinaModStudio.Models.UserSettings::set_KnownFeatures
  IL_0069: ldnull
  IL_006A: call 0x2B0005E0  // System.Text.Json.JsonSerializer::SerializeToUtf8Bytes
  IL_006F: stfld 0x04001580  // <>c__DisplayClass23_0::bytes
  IL_0074: call 0x06001804  // RuinaModStudio.Services.StartupRecovery::get_DirectoryName
  IL_0079: ldloca.s 2
  IL_007B: ldc.i4.s 12
  IL_007D: ldc.i4.1
  IL_007E: call 0x0A0000C7  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::.ctor
  IL_0083: ldloca.s 2
  IL_0085: ldstr 0x7002A93D  // "before-"
  IL_008A: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_008F: ldloca.s 2
  IL_0091: call 0x0A0000FF  // System.Guid::NewGuid
  IL_0096: ldstr 0x700014BB  // "N"
  IL_009B: call 0x2B000010  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_00A0: ldloca.s 2
  IL_00A2: ldstr 0x7000D68E  // ".json"
  IL_00A7: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_00AC: ldloca.s 2
  IL_00AE: call 0x0A0000CE  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::ToStringAndClear
  IL_00B3: call 0x0A00010B  // System.IO.Path::Combine
  IL_00B8: stloc.1
  IL_00B9: call 0x06001805  // RuinaModStudio.Services.StartupRecovery::get_Settings
  IL_00BE: call 0x0A0002AC  // System.IO.File::Exists
  IL_00C3: brfalse.s IL_010E
  IL_00C5: newobj 0x06001821  // <>c__DisplayClass23_1::.ctor
  IL_00CA: stloc.3
  IL_00CB: call 0x06001805  // RuinaModStudio.Services.StartupRecovery::get_Settings
  IL_00D0: call 0x06000CF6  // RuinaModStudio.Services.ModProjectService::RequireWritableDestination
  IL_00D5: ldloc.3
  IL_00D6: call 0x06001805  // RuinaModStudio.Services.StartupRecovery::get_Settings
  IL_00DB: call 0x0A0002FD  // System.IO.File::OpenRead
  IL_00E0: stfld 0x04001581  // <>c__DisplayClass23_1::original
  IL_00E5: ldloc.1
  IL_00E6: ldloc.3
  IL_00E7: ldftn 0x06001822  // <>c__DisplayClass23_1::<Restore>b__2
  IL_00ED: newobj 0x0A0002FE  // ::.ctor
  IL_00F2: ldc.i4.0
  IL_00F3: call 0x060018F4  // RuinaModStudio.Services.UserDataFile::Write
  IL_00F8: leave.s IL_010E
  IL_00FA: ldloc.3
  IL_00FB: ldfld 0x04001581  // <>c__DisplayClass23_1::original
  IL_0100: brfalse.s IL_010D
  IL_0102: ldloc.3
  IL_0103: ldfld 0x04001581  // <>c__DisplayClass23_1::original
  IL_0108: callvirt 0x0A00005F  // System.IDisposable::Dispose
  IL_010D: endfinally
  IL_010E: call 0x06001805  // RuinaModStudio.Services.StartupRecovery::get_Settings
  IL_0113: ldloc.0
  IL_0114: ldftn 0x06001820  // <>c__DisplayClass23_0::<Restore>b__0
  IL_011A: newobj 0x0A0002FE  // ::.ctor
  IL_011F: ldc.i4.1
  IL_0120: call 0x060018F4  // RuinaModStudio.Services.UserDataFile::Write
  IL_0125: ldloc.1
  IL_0126: call 0x0A0002AC  // System.IO.File::Exists
  IL_012B: brtrue.s IL_0133
  IL_012D: ldstr 0x700012C1  // ""
  IL_0132: ret
  IL_0133: ldloc.1
  IL_0134: ret
.eh.small 2 229 21 250 20 0
.end

.method 0x06001812 RuinaModStudio.Services.StartupRecovery::Report
.header 0x3013 3 0x11000416
  IL_0000: ldarg.0
  IL_0001: brtrue.s IL_000A
  IL_0003: ldstr 0x7002A94D  // "已跳过"
  IL_0008: br.s IL_002E
  IL_000A: ldsfld 0x0400157C  // <>c::<>9__24_2
  IL_000F: dup
  IL_0010: brtrue.s IL_0029
  IL_0012: pop
  IL_0013: ldsfld 0x04001579  // <>c::<>9
  IL_0018: ldftn 0x06001819  // <>c::<Report>b__24_2
  IL_001E: newobj 0x0A0005AC  // ::.ctor
  IL_0023: dup
  IL_0024: stsfld 0x0400157C  // <>c::<>9__24_2
  IL_0029: call 0x06001814  // RuinaModStudio.Services.StartupRecovery::<Report>g__State|24_0
  IL_002E: stloc.0
  IL_002F: ldarg.1
  IL_0030: brtrue.s IL_0039
  IL_0032: ldstr 0x7002A94D  // "已跳过"
  IL_0037: br.s IL_005D
  IL_0039: ldsfld 0x0400157E  // <>c::<>9__24_3
  IL_003E: dup
  IL_003F: brtrue.s IL_0058
  IL_0041: pop
  IL_0042: ldsfld 0x04001579  // <>c::<>9
  IL_0047: ldftn 0x0600181B  // <>c::<Report>b__24_3
  IL_004D: newobj 0x0A0005AC  // ::.ctor
  IL_0052: dup
  IL_0053: stsfld 0x0400157E  // <>c::<>9__24_3
  IL_0058: call 0x06001814  // RuinaModStudio.Services.StartupRecovery::<Report>g__State|24_0
  IL_005D: stloc.1
  IL_005E: ldloca.s 2
  IL_0060: ldc.i4.s 80
  IL_0062: ldc.i4.8
  IL_0063: call 0x0A0000C7  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::.ctor
  IL_0068: ldloca.s 2
  IL_006A: ldstr 0x7002A955  // "Ruina Mod Studio V1.0   "
  IL_006F: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_0074: ldloca.s 2
  IL_0076: call 0x0A0000C9  // System.DateTime::get_Now
  IL_007B: ldstr 0x70028E14  // "yyyy-MM-dd HH:mm:ss"
  IL_0080: call 0x2B000004  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_0085: ldloca.s 2
  IL_0087: ldstr 0x7000211F  // "\n"
  IL_008C: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_0091: ldloca.s 2
  IL_0093: call 0x0A0007C3  // System.Environment::get_OSVersion
  IL_0098: callvirt 0x0A000CA5  // System.OperatingSystem::get_Platform
  IL_009D: call 0x2B0005E1  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_00A2: ldloca.s 2
  IL_00A4: ldstr 0x7002A987  // "   .NET "
  IL_00A9: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_00AE: ldloca.s 2
  IL_00B0: call 0x0A0007C4  // System.Environment::get_Version
  IL_00B5: call 0x2B000521  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_00BA: ldloca.s 2
  IL_00BC: ldstr 0x7000211F  // "\n"
  IL_00C1: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_00C6: ldloca.s 2
  IL_00C8: ldstr 0x7002A999  // "安全模式   "
  IL_00CD: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_00D2: ldloca.s 2
  IL_00D4: call 0x060000C0  // RuinaModStudio.Program::get_SafeMode
  IL_00D9: brtrue.s IL_00E2
  IL_00DB: ldstr 0x70004EB4  // "否"
  IL_00E0: br.s IL_00E7
  IL_00E2: ldstr 0x70004EA4  // "是"
  IL_00E7: call 0x0A0000CB  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_00EC: ldloca.s 2
  IL_00EE: ldstr 0x7002A9A9  // "\n全局设置   "
  IL_00F3: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_00F8: ldloca.s 2
  IL_00FA: call 0x06001805  // RuinaModStudio.Services.StartupRecovery::get_Settings
  IL_00FF: call 0x06001815  // RuinaModStudio.Services.StartupRecovery::<Report>g__Profile|24_1
  IL_0104: call 0x0A0000CB  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_0109: ldloca.s 2
  IL_010B: ldstr 0x7002A9BB  // "\n上次可用配置   "
  IL_0110: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_0115: ldloca.s 2
  IL_0117: call 0x06001806  // RuinaModStudio.Services.StartupRecovery::get_Good
  IL_011C: call 0x06001815  // RuinaModStudio.Services.StartupRecovery::<Report>g__Profile|24_1
  IL_0121: call 0x0A0000CB  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_0126: ldloca.s 2
  IL_0128: ldstr 0x7000211F  // "\n"
  IL_012D: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_0132: ldloca.s 2
  IL_0134: ldstr 0x7002A9D1  // "编辑器插件（仅核对文件）\n"
  IL_0139: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_013E: ldloca.s 2
  IL_0140: ldloc.0
  IL_0141: call 0x0A0000CB  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_0146: ldloca.s 2
  IL_0148: ldstr 0x7002A9ED  // "\n离线组件\n"
  IL_014D: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_0152: ldloca.s 2
  IL_0154: ldloc.1
  IL_0155: call 0x0A0000CB  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_015A: ldloca.s 2
  IL_015C: ldstr 0x7000211F  // "\n"
  IL_0161: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_0166: ldloca.s 2
  IL_0168: call 0x0A0000CE  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::ToStringAndClear
  IL_016D: ret
.end

.method 0x06001814 RuinaModStudio.Services.StartupRecovery::<Report>g__State|24_0
.header 0x301b 2 0x11000239
  IL_0000: ldarg.0
  IL_0001: callvirt 0x0A000CA6  // ::Invoke
  IL_0006: stloc.0
  IL_0007: leave.s IL_0022
  IL_0009: stloc.1
  IL_000A: ldstr 0x7002A9FB  // "异常 "
  IL_000F: ldloc.1
  IL_0010: callvirt 0x0A000CA7  // System.Exception::GetType
  IL_0015: callvirt 0x0A000CA8  // System.Reflection.MemberInfo::get_Name
  IL_001A: call 0x0A0000DE  // System.String::Concat
  IL_001F: stloc.0
  IL_0020: leave.s IL_0022
  IL_0022: ldloc.0
  IL_0023: ret
.eh.small 0 0 9 9 25 16777305
.end

.method 0x06001815 RuinaModStudio.Services.StartupRecovery::<Report>g__Profile|24_1
.header 0x3013 2 0x11000537
  IL_0000: newobj 0x06001823  // <>c__DisplayClass24_0::.ctor
  IL_0005: stloc.0
  IL_0006: ldloc.0
  IL_0007: ldarg.0
  IL_0008: stfld 0x04001582  // <>c__DisplayClass24_0::path
  IL_000D: ldloc.0
  IL_000E: ldfld 0x04001582  // <>c__DisplayClass24_0::path
  IL_0013: call 0x0A0002AC  // System.IO.File::Exists
  IL_0018: brfalse.s IL_002C
  IL_001A: ldloc.0
  IL_001B: ldftn 0x06001824  // <>c__DisplayClass24_0::<Report>b__4
  IL_0021: newobj 0x0A0005AC  // ::.ctor
  IL_0026: call 0x06001814  // RuinaModStudio.Services.StartupRecovery::<Report>g__State|24_0
  IL_002B: ret
  IL_002C: ldstr 0x7002AA03  // "尚无记录"
  IL_0031: ret
.end

.method 0x06001816 <>c::.cctor
.header 0x2 8 0x0
  IL_0000: newobj 0x06001817  // <>c::.ctor
  IL_0005: stsfld 0x04001579  // <>c::<>9
  IL_000A: ret
.end

.method 0x06001819 <>c::<Report>b__24_2
.header 0x2 8 0x0
  IL_0000: ldstr 0x7000211F  // "\n"
  IL_0005: ldc.i4.0
  IL_0006: call 0x060011C8  // RuinaModStudio.Services.EditorExtensions::List
  IL_000B: ldsfld 0x0400157B  // <>c::<>9__24_5
  IL_0010: dup
  IL_0011: brtrue.s IL_002A
  IL_0013: pop
  IL_0014: ldsfld 0x04001579  // <>c::<>9
  IL_0019: ldftn 0x0600181A  // <>c::<Report>b__24_5
  IL_001F: newobj 0x0A000CA9  // ::.ctor
  IL_0024: dup
  IL_0025: stsfld 0x0400157B  // <>c::<>9__24_5
  IL_002A: call 0x2B0005E2  // System.Linq.Enumerable::Select
  IL_002F: call 0x0A0001EE  // System.String::Join
  IL_0034: ret
.end

.method 0x0600181A <>c::<Report>b__24_5
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: callvirt 0x0600121F  // Installed::get_Id
  IL_0006: ldstr 0x70003B68  // "   "
  IL_000B: ldarg.1
  IL_000C: callvirt 0x06001227  // Installed::get_Error
  IL_0011: brtrue.s IL_0029
  IL_0013: ldarg.1
  IL_0014: callvirt 0x06001225  // Installed::get_Enabled
  IL_0019: brtrue.s IL_0022
  IL_001B: ldstr 0x70012A88  // "停用"
  IL_0020: br.s IL_002E
  IL_0022: ldstr 0x70022908  // "已授权"
  IL_0027: br.s IL_002E
  IL_0029: ldstr 0x70022910  // "异常"
  IL_002E: call 0x0A00016E  // System.String::Concat
  IL_0033: ret
.end

.method 0x0600181B <>c::<Report>b__24_3
.header 0x2 8 0x0
  IL_0000: ldstr 0x7000211F  // "\n"
  IL_0005: ldc.i4.0
  IL_0006: call 0x060015D9  // RuinaModStudio.Services.OfflineComponents::List
  IL_000B: ldsfld 0x0400157D  // <>c::<>9__24_6
  IL_0010: dup
  IL_0011: brtrue.s IL_002A
  IL_0013: pop
  IL_0014: ldsfld 0x04001579  // <>c::<>9
  IL_0019: ldftn 0x0600181C  // <>c::<Report>b__24_6
  IL_001F: newobj 0x0A000CAA  // ::.ctor
  IL_0024: dup
  IL_0025: stsfld 0x0400157D  // <>c::<>9__24_6
  IL_002A: call 0x2B0005E3  // System.Linq.Enumerable::Select
  IL_002F: call 0x0A0001EE  // System.String::Join
  IL_0034: ret
.end

.method 0x0600181C <>c::<Report>b__24_6
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: callvirt 0x06001616  // Installed::get_Id
  IL_0006: ldstr 0x70003B68  // "   "
  IL_000B: ldarg.1
  IL_000C: callvirt 0x06001622  // Installed::get_Error
  IL_0011: brtrue.s IL_0029
  IL_0013: ldarg.1
  IL_0014: callvirt 0x0600161C  // Installed::get_Enabled
  IL_0019: brtrue.s IL_0022
  IL_001B: ldstr 0x70012A88  // "停用"
  IL_0020: br.s IL_002E
  IL_0022: ldstr 0x70012A82  // "启用"
  IL_0027: br.s IL_002E
  IL_0029: ldstr 0x70022910  // "异常"
  IL_002E: call 0x0A00016E  // System.String::Concat
  IL_0033: ret
.end

.method 0x0600181E <>c__DisplayClass21_0::<Finish>b__0
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: ldarg.0
  IL_0002: ldfld 0x0400157F  // <>c__DisplayClass21_0::bytes
  IL_0007: call 0x0A00045C  // ::op_Implicit
  IL_000C: callvirt 0x0A000581  // System.IO.Stream::Write
  IL_0011: ret
.end

.method 0x06001820 <>c__DisplayClass23_0::<Restore>b__0
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: ldarg.0
  IL_0002: ldfld 0x04001580  // <>c__DisplayClass23_0::bytes
  IL_0007: call 0x0A00045C  // ::op_Implicit
  IL_000C: callvirt 0x0A000581  // System.IO.Stream::Write
  IL_0011: ret
.end

.method 0x06001822 <>c__DisplayClass23_1::<Restore>b__2
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04001581  // <>c__DisplayClass23_1::original
  IL_0006: ldarg.1
  IL_0007: callvirt 0x0A00053B  // System.IO.Stream::CopyTo
  IL_000C: ret
.end

.method 0x06001824 <>c__DisplayClass24_0::<Report>b__4
.header 0x3013 3 0x11000020
  IL_0000: ldstr 0x7002AA0D  // "可读取 · "
  IL_0005: ldarg.0
  IL_0006: ldfld 0x04001582  // <>c__DisplayClass24_0::path
  IL_000B: call 0x0600180D  // RuinaModStudio.Services.StartupRecovery::ReadProfile
  IL_0010: ldlen
  IL_0011: conv.i4
  IL_0012: stloc.0
  IL_0013: ldloca.s 0
  IL_0015: call 0x0A0002C7  // System.Int32::ToString
  IL_001A: ldstr 0x7001AFE5  // " 字节"
  IL_001F: call 0x0A00016E  // System.String::Concat
  IL_0024: ret
.end
