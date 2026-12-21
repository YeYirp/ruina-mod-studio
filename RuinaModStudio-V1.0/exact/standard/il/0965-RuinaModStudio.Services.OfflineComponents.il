
.method 0x06001627 RuinaModStudio.Services.OfflineComponents::get_Folder
.header 0x2 8 0x0
  IL_0000: call 0x06001978  // RuinaModStudio.Services.UserDataFile::get_StudioDirectory
  IL_0005: ldstr 0x7002795D  // "Components"
  IL_000A: call 0x0A00010B  // System.IO.Path::Combine
  IL_000F: ret
.end

.method 0x06001629 RuinaModStudio.Services.OfflineComponents::ExportExample
.header 0x3013 10 0x11000509
  IL_0000: newobj 0x06001683  // <>c__DisplayClass10_0::.ctor
  IL_0005: stloc.0
  IL_0006: ldc.i4.3
  IL_0007: newarr 0x020003C7  // Field
  IL_000C: dup
  IL_000D: ldc.i4.0
  IL_000E: ldstr 0x700028F2  // "cards"
  IL_0013: ldstr 0x70002AEE  // "战斗书页"
  IL_0018: ldstr 0x7000979B  // "骰子动作"
  IL_001D: ldstr 0x700097A5  // "BehaviourList/Behaviour/@Motion"
  IL_0022: ldstr 0x70027973  // "随动作选择"
  IL_0027: ldstr 0x7002797F  // "动作代号"
  IL_002C: ldstr 0x70027989  // "检查与当前角色外观的动作贴图是否匹配。速查示例只取第一颗骰子。"
  IL_0031: newobj 0x0600164D  // Field::.ctor
  IL_0036: stelem.ref
  IL_0037: dup
  IL_0038: ldc.i4.1
  IL_0039: ldstr 0x700028F2  // "cards"
  IL_003E: ldstr 0x70002AEE  // "战斗书页"
  IL_0043: ldstr 0x700279C9  // "书页章节"
  IL_0048: ldstr 0x7000327E  // "Chapter"
  IL_004D: ldstr 0x700279D3  // "随工程设置"
  IL_0052: ldstr 0x700279DF  // "章节编号"
  IL_0057: ldstr 0x700279E9  // "和同一批次获取的其他书页对照，导出前复核掉落来源。"
  IL_005C: newobj 0x0600164D  // Field::.ctor
  IL_0061: stelem.ref
  IL_0062: dup
  IL_0063: ldc.i4.2
  IL_0064: ldstr 0x7000298A  // "receptions"
  IL_0069: ldstr 0x7000389C  // "接待"
  IL_006E: ldstr 0x70027A1D  // "第一波敌人编号"
  IL_0073: ldstr 0x70027A2D  // "Wave/Unit"
  IL_0078: ldstr 0x70027A41  // "按阵型选择"
  IL_007D: ldstr 0x70027A4D  // "工程或原版敌人编号"
  IL_0082: ldstr 0x70027A61  // "在关联预览确认首个出场敌人的牌组、掉落和核心书页。"
  IL_0087: newobj 0x0600164D  // Field::.ctor
  IL_008C: stelem.ref
  IL_008D: stloc.1
  IL_008E: ldloc.0
  IL_008F: ldloc.1
  IL_0090: ldnull
  IL_0091: call 0x2B0005E1  // System.Text.Json.JsonSerializer::SerializeToUtf8Bytes
  IL_0096: stfld 0x040014FB  // <>c__DisplayClass10_0::bytes
  IL_009B: ldloc.0
  IL_009C: ldstr 0x700211C5  // "RuinaModStudio"
  IL_00A1: ldc.i4.1
  IL_00A2: ldstr 0x70027A95  // "field-samples"
  IL_00A7: ldstr 0x70027AB1  // "书页与接待补充"
  IL_00AC: ldstr 0x700211E3  // "1.0.0"
  IL_00B1: ldloc.0
  IL_00B2: ldfld 0x040014FB  // <>c__DisplayClass10_0::bytes
  IL_00B7: call 0x06001628  // RuinaModStudio.Services.OfflineComponents::Hash
  IL_00BC: newobj 0x06001635  // Header::.ctor
  IL_00C1: stfld 0x040014FA  // <>c__DisplayClass10_0::header
  IL_00C6: ldarg.0
  IL_00C7: ldloc.0
  IL_00C8: ldftn 0x06001684  // <>c__DisplayClass10_0::<ExportExample>b__0
  IL_00CE: newobj 0x0A0002FE  // ::.ctor
  IL_00D3: ldc.i4.0
  IL_00D4: call 0x0600197C  // RuinaModStudio.Services.UserDataFile::Write
  IL_00D9: ret
.end

.method 0x0600162A RuinaModStudio.Services.OfflineComponents::ReadFile
.header 0x301b 2 0x11000455
  IL_0000: ldarg.0
  IL_0001: call 0x0A0002FD  // System.IO.File::OpenRead
  IL_0006: stloc.0
  IL_0007: ldloc.0
  IL_0008: callvirt 0x0A0008F7  // System.IO.Stream::get_Length
  IL_000D: ldc.i4 1048576
  IL_0012: conv.i8
  IL_0013: ble.s IL_0020
  IL_0015: ldstr 0x70027AC1  // "组件包超过 1 MiB。"
  IL_001A: newobj 0x0A0001F7  // System.IO.InvalidDataException::.ctor
  IL_001F: throw
  IL_0020: ldloc.0
  IL_0021: callvirt 0x0A0008F7  // System.IO.Stream::get_Length
  IL_0026: conv.i4
  IL_0027: newarr 0x010001C1  // System.Byte
  IL_002C: stloc.1
  IL_002D: ldloc.0
  IL_002E: ldloc.1
  IL_002F: call 0x0A0008ED  // ::op_Implicit
  IL_0034: callvirt 0x0A0008F8  // System.IO.Stream::ReadExactly
  IL_0039: ldloc.1
  IL_003A: stloc.2
  IL_003B: leave.s IL_0047
  IL_003D: ldloc.0
  IL_003E: brfalse.s IL_0046
  IL_0040: ldloc.0
  IL_0041: callvirt 0x0A00005F  // System.IDisposable::Dispose
  IL_0046: endfinally
  IL_0047: ldloc.2
  IL_0048: ret
.eh.small 2 7 54 61 10 0
.end

.method 0x0600162B RuinaModStudio.Services.OfflineComponents::Inspect
.header 0x301b 8 0x1100050a
  IL_0000: ldarg.0
  IL_0001: ldc.i4.0
  IL_0002: newobj 0x0A000412  // System.IO.MemoryStream::.ctor
  IL_0007: stloc.1
  IL_0008: ldloca.s 0
  IL_000A: ldloc.1
  IL_000B: ldc.i4.0
  IL_000C: newobj 0x0A00097F  // System.IO.Compression.ZipArchive::.ctor
  IL_0011: stfld 0x040014FC  // <>c__DisplayClass12_0::zip
  IL_0016: ldloc.0
  IL_0017: ldfld 0x040014FC  // <>c__DisplayClass12_0::zip
  IL_001C: callvirt 0x0A0008DC  // System.IO.Compression.ZipArchive::get_Entries
  IL_0021: callvirt 0x0A000944  // ::get_Count
  IL_0026: ldc.i4.2
  IL_0027: beq.s IL_0034
  IL_0029: ldstr 0x70027ADB  // "组件包只能有清单和字段表。"
  IL_002E: newobj 0x0A0001F7  // System.IO.InvalidDataException::.ctor
  IL_0033: throw
  IL_0034: ldstr 0x70027AF7  // "component.json"
  IL_0039: ldc.i4 8192
  IL_003E: ldloca.s 0
  IL_0040: call 0x06001633  // RuinaModStudio.Services.OfflineComponents::<Inspect>g__ReadEntry|12_0
  IL_0045: call 0x0A00045C  // ::op_Implicit
  IL_004A: ldnull
  IL_004B: call 0x2B0005E2  // System.Text.Json.JsonSerializer::Deserialize
  IL_0050: stloc.2
  IL_0051: ldstr 0x70027B15  // "fields.json"
  IL_0056: ldc.i4 1048576
  IL_005B: ldloca.s 0
  IL_005D: call 0x06001633  // RuinaModStudio.Services.OfflineComponents::<Inspect>g__ReadEntry|12_0
  IL_0062: stloc.3
  IL_0063: ldloc.2
  IL_0064: brfalse.s IL_00DD
  IL_0066: ldloc.2
  IL_0067: callvirt 0x06001637  // Header::get_Product
  IL_006C: ldstr 0x700211C5  // "RuinaModStudio"
  IL_0071: call 0x0A000062  // System.String::op_Equality
  IL_0076: brfalse.s IL_00DD
  IL_0078: ldloc.2
  IL_0079: callvirt 0x06001639  // Header::get_Format
  IL_007E: ldc.i4.1
  IL_007F: bne.un.s IL_00DD
  IL_0081: ldloc.2
  IL_0082: callvirt 0x0600163B  // Header::get_Id
  IL_0087: dup
  IL_0088: brtrue.s IL_0090
  IL_008A: pop
  IL_008B: ldstr 0x700012C1  // ""
  IL_0090: ldstr 0x70022374  // "\\A[a-z][a-z0-9-]{0,39}\\z"
  IL_0095: call 0x0A0009F5  // System.Text.RegularExpressions.Regex::IsMatch
  IL_009A: brfalse.s IL_00DD
  IL_009C: ldloc.2
  IL_009D: callvirt 0x0600163D  // Header::get_Title
  IL_00A2: ldc.i4.s 80
  IL_00A4: call 0x06001634  // RuinaModStudio.Services.OfflineComponents::<Inspect>g__Text|12_1
  IL_00A9: brfalse.s IL_00DD
  IL_00AB: ldloc.2
  IL_00AC: callvirt 0x0600163F  // Header::get_Version
  IL_00B1: ldc.i4.s 32
  IL_00B3: call 0x06001634  // RuinaModStudio.Services.OfflineComponents::<Inspect>g__Text|12_1
  IL_00B8: brfalse.s IL_00DD
  IL_00BA: ldloc.2
  IL_00BB: callvirt 0x0600163F  // Header::get_Version
  IL_00C0: ldloca.s 5
  IL_00C2: call 0x0A000C56  // System.Version::TryParse
  IL_00C7: brfalse.s IL_00DD
  IL_00C9: ldloc.3
  IL_00CA: call 0x06001628  // RuinaModStudio.Services.OfflineComponents::Hash
  IL_00CF: ldloc.2
  IL_00D0: callvirt 0x06001641  // Header::get_Sha256
  IL_00D5: ldc.i4.5
  IL_00D6: call 0x0A0000EA  // System.String::Equals
  IL_00DB: brtrue.s IL_00E8
  IL_00DD: ldstr 0x70027B2D  // "组件标识、版本或字段表 SHA-256 校验失败。"
  IL_00E2: newobj 0x0A0001F7  // System.IO.InvalidDataException::.ctor
  IL_00E7: throw
  IL_00E8: ldloc.3
  IL_00E9: call 0x0A00045C  // ::op_Implicit
  IL_00EE: ldnull
  IL_00EF: call 0x2B0005E3  // System.Text.Json.JsonSerializer::Deserialize
  IL_00F4: stloc.s 4
  IL_00F6: ldloc.s 4
  IL_00F8: brfalse.s IL_010E
  IL_00FA: ldloc.s 4
  IL_00FC: ldlen
  IL_00FD: conv.i4
  IL_00FE: stloc.s 6
  IL_0100: ldloc.s 6
  IL_0102: ldc.i4.0
  IL_0103: ble.s IL_010E
  IL_0105: ldloc.s 6
  IL_0107: ldc.i4 512
  IL_010C: ble.s IL_0119
  IL_010E: ldstr 0x70027B61  // "组件须包含 1 至 512 条字段说明。"
  IL_0113: newobj 0x0A0001F7  // System.IO.InvalidDataException::.ctor
  IL_0118: throw
  IL_0119: ldloc.s 4
  IL_011B: stloc.s 7
  IL_011D: ldc.i4.0
  IL_011E: stloc.s 6
  IL_0120: br IL_026F
  IL_0125: ldloc.s 7
  IL_0127: ldloc.s 6
  IL_0129: ldelem.ref
  IL_012A: stloc.s 8
  IL_012C: ldloc.s 8
  IL_012E: ldnull
  IL_012F: call 0x06001660  // Field::op_Equality
  IL_0134: stloc.s 10
  IL_0136: ldloc.s 10
  IL_0138: brtrue.s IL_018A
  IL_013A: ldloc.s 8
  IL_013C: callvirt 0x0600164F  // Field::get_Page
  IL_0141: stloc.s 11
  IL_0143: ldloc.s 11
  IL_0145: ldstr 0x700028F2  // "cards"
  IL_014A: call 0x0A000062  // System.String::op_Equality
  IL_014F: brtrue.s IL_017B
  IL_0151: ldloc.s 11
  IL_0153: ldstr 0x70002966  // "keypages"
  IL_0158: call 0x0A000062  // System.String::op_Equality
  IL_015D: brtrue.s IL_017B
  IL_015F: ldloc.s 11
  IL_0161: ldstr 0x7000298A  // "receptions"
  IL_0166: call 0x0A000062  // System.String::op_Equality
  IL_016B: brtrue.s IL_017B
  IL_016D: ldloc.s 11
  IL_016F: ldstr 0x70002978  // "passives"
  IL_0174: call 0x0A000062  // System.String::op_Equality
  IL_0179: brfalse.s IL_0180
  IL_017B: ldc.i4.1
  IL_017C: stloc.s 12
  IL_017E: br.s IL_0183
  IL_0180: ldc.i4.0
  IL_0181: stloc.s 12
  IL_0183: ldloc.s 12
  IL_0185: ldc.i4.0
  IL_0186: ceq
  IL_0188: stloc.s 10
  IL_018A: ldloc.s 10
  IL_018C: brtrue.s IL_01F7
  IL_018E: ldloc.s 8
  IL_0190: callvirt 0x06001653  // Field::get_Label
  IL_0195: ldc.i4.s 80
  IL_0197: call 0x06001634  // RuinaModStudio.Services.OfflineComponents::<Inspect>g__Text|12_1
  IL_019C: brfalse.s IL_01F7
  IL_019E: ldloc.s 8
  IL_01A0: callvirt 0x06001651  // Field::get_Kind
  IL_01A5: ldc.i4.s 30
  IL_01A7: call 0x06001634  // RuinaModStudio.Services.OfflineComponents::<Inspect>g__Text|12_1
  IL_01AC: brfalse.s IL_01F7
  IL_01AE: ldloc.s 8
  IL_01B0: callvirt 0x06001655  // Field::get_Path
  IL_01B5: ldc.i4 160
  IL_01BA: call 0x06001634  // RuinaModStudio.Services.OfflineComponents::<Inspect>g__Text|12_1
  IL_01BF: brfalse.s IL_01F7
  IL_01C1: ldloc.s 8
  IL_01C3: callvirt 0x06001657  // Field::get_Initial
  IL_01C8: ldc.i4.s 120
  IL_01CA: call 0x06001634  // RuinaModStudio.Services.OfflineComponents::<Inspect>g__Text|12_1
  IL_01CF: brfalse.s IL_01F7
  IL_01D1: ldloc.s 8
  IL_01D3: callvirt 0x06001659  // Field::get_Limits
  IL_01D8: ldc.i4 180
  IL_01DD: call 0x06001634  // RuinaModStudio.Services.OfflineComponents::<Inspect>g__Text|12_1
  IL_01E2: brfalse.s IL_01F7
  IL_01E4: ldloc.s 8
  IL_01E6: callvirt 0x0600165B  // Field::get_Advice
  IL_01EB: ldc.i4 1000
  IL_01F0: call 0x06001634  // RuinaModStudio.Services.OfflineComponents::<Inspect>g__Text|12_1
  IL_01F5: brtrue.s IL_0202
  IL_01F7: ldstr 0x70027B8B  // "字段说明不完整或超出限制。"
  IL_01FC: newobj 0x0A0001F7  // System.IO.InvalidDataException::.ctor
  IL_0201: throw
  IL_0202: ldloc.s 8
  IL_0204: callvirt 0x06001655  // Field::get_Path
  IL_0209: ldc.i4.s 47
  IL_020B: ldc.i4.0
  IL_020C: callvirt 0x0A0001F6  // System.String::Split
  IL_0211: stloc.s 9
  IL_0213: ldc.i4.0
  IL_0214: stloc.s 13
  IL_0216: br.s IL_0261
  IL_0218: ldloc.s 13
  IL_021A: ldloc.s 9
  IL_021C: ldlen
  IL_021D: conv.i4
  IL_021E: ldc.i4.1
  IL_021F: sub
  IL_0220: bne.un.s IL_0230
  IL_0222: ldloc.s 9
  IL_0224: ldloc.s 13
  IL_0226: ldelem.ref
  IL_0227: ldc.i4.s 64
  IL_0229: callvirt 0x0A0001F5  // System.String::StartsWith
  IL_022E: brtrue.s IL_0237
  IL_0230: ldloc.s 9
  IL_0232: ldloc.s 13
  IL_0234: ldelem.ref
  IL_0235: br.s IL_0242
  IL_0237: ldloc.s 9
  IL_0239: ldloc.s 13
  IL_023B: ldelem.ref
  IL_023C: ldc.i4.1
  IL_023D: callvirt 0x0A0004D3  // System.String::Substring
  IL_0242: dup
  IL_0243: callvirt 0x0A0000D0  // System.String::get_Length
  IL_0248: brtrue.s IL_0255
  IL_024A: ldstr 0x70027BA7  // "空字段路径。"
  IL_024F: newobj 0x0A0001F7  // System.IO.InvalidDataException::.ctor
  IL_0254: throw
  IL_0255: call 0x0A000C57  // System.Xml.XmlConvert::VerifyNCName
  IL_025A: pop
  IL_025B: ldloc.s 13
  IL_025D: ldc.i4.1
  IL_025E: add
  IL_025F: stloc.s 13
  IL_0261: ldloc.s 13
  IL_0263: ldloc.s 9
  IL_0265: ldlen
  IL_0266: conv.i4
  IL_0267: blt.s IL_0218
  IL_0269: ldloc.s 6
  IL_026B: ldc.i4.1
  IL_026C: add
  IL_026D: stloc.s 6
  IL_026F: ldloc.s 6
  IL_0271: ldloc.s 7
  IL_0273: ldlen
  IL_0274: conv.i4
  IL_0275: blt IL_0125
  IL_027A: ldstr 0x700012C1  // ""
  IL_027F: ldloc.2
  IL_0280: callvirt 0x0600163B  // Header::get_Id
  IL_0285: ldloc.2
  IL_0286: callvirt 0x0600163D  // Header::get_Title
  IL_028B: ldloc.2
  IL_028C: callvirt 0x0600163F  // Header::get_Version
  IL_0291: ldc.i4.0
  IL_0292: ldarg.0
  IL_0293: call 0x06001628  // RuinaModStudio.Services.OfflineComponents::Hash
  IL_0298: ldloc.s 4
  IL_029A: ldnull
  IL_029B: newobj 0x06001667  // Installed::.ctor
  IL_02A0: stloc.s 14
  IL_02A2: leave.s IL_02C2
  IL_02A4: ldloc.0
  IL_02A5: ldfld 0x040014FC  // <>c__DisplayClass12_0::zip
  IL_02AA: brfalse.s IL_02B7
  IL_02AC: ldloc.0
  IL_02AD: ldfld 0x040014FC  // <>c__DisplayClass12_0::zip
  IL_02B2: callvirt 0x0A00005F  // System.IDisposable::Dispose
  IL_02B7: endfinally
  IL_02B8: ldloc.1
  IL_02B9: brfalse.s IL_02C1
  IL_02BB: ldloc.1
  IL_02BC: callvirt 0x0A00005F  // System.IDisposable::Dispose
  IL_02C1: endfinally
  IL_02C2: ldloc.s 14
  IL_02C4: ret
.eh.fat 2 22 654 676 20 0
.eh.fat 2 8 688 696 10 0
.end

.method 0x0600162C RuinaModStudio.Services.OfflineComponents::Preview
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x0600162A  // RuinaModStudio.Services.OfflineComponents::ReadFile
  IL_0006: call 0x0600162B  // RuinaModStudio.Services.OfflineComponents::Inspect
  IL_000B: ret
.end

.method 0x0600162D RuinaModStudio.Services.OfflineComponents::Location
.header 0x3013 4 0x11000012
  IL_0000: call 0x06001627  // RuinaModStudio.Services.OfflineComponents::get_Folder
  IL_0005: ldloca.s 0
  IL_0007: ldc.i4.6
  IL_0008: ldc.i4.3
  IL_0009: call 0x0A0000C7  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::.ctor
  IL_000E: ldloca.s 0
  IL_0010: ldstr 0x700223B6  // "rms-"
  IL_0015: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_001A: ldloca.s 0
  IL_001C: ldarg.0
  IL_001D: callvirt 0x0600166B  // Installed::get_Id
  IL_0022: call 0x0A0000CB  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_0027: ldloca.s 0
  IL_0029: ldstr 0x70013D8C  // "."
  IL_002E: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_0033: ldloca.s 0
  IL_0035: ldarg.0
  IL_0036: callvirt 0x06001673  // Installed::get_Hash
  IL_003B: call 0x0A0000CB  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_0040: ldloca.s 0
  IL_0042: ldstr 0x70013D8C  // "."
  IL_0047: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_004C: ldloca.s 0
  IL_004E: ldarg.1
  IL_004F: brtrue.s IL_0058
  IL_0051: ldstr 0x70027BB5  // "off"
  IL_0056: br.s IL_005D
  IL_0058: ldstr 0x70027BBD  // "on"
  IL_005D: call 0x0A0000CB  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_0062: ldloca.s 0
  IL_0064: call 0x0A0000CE  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::ToStringAndClear
  IL_0069: call 0x0A00010B  // System.IO.Path::Combine
  IL_006E: ret
.end

.method 0x0600162E RuinaModStudio.Services.OfflineComponents::List
.header 0x301b 9 0x1100050b
  IL_0000: ldsfld 0x040014E2  // RuinaModStudio.Services.OfflineComponents::Sync
  IL_0005: stloc.0
  IL_0006: ldc.i4.0
  IL_0007: stloc.1
  IL_0008: ldloc.0
  IL_0009: ldloca.s 1
  IL_000B: call 0x0A000938  // System.Threading.Monitor::Enter
  IL_0010: call 0x06001627  // RuinaModStudio.Services.OfflineComponents::get_Folder
  IL_0015: call 0x06000D2C  // RuinaModStudio.Services.ModProjectService::RequireWritableDestination
  IL_001A: call 0x06001627  // RuinaModStudio.Services.OfflineComponents::get_Folder
  IL_001F: call 0x0A0000DD  // System.IO.Directory::Exists
  IL_0024: brtrue.s IL_0031
  IL_0026: call 0x2B0005E4  // System.Array::Empty
  IL_002B: stloc.3
  IL_002C: leave IL_018A
  IL_0031: newobj 0x0A000C58  // ::.ctor
  IL_0036: stloc.2
  IL_0037: call 0x06001627  // RuinaModStudio.Services.OfflineComponents::get_Folder
  IL_003C: ldstr 0x70027BC3  // "rms-*"
  IL_0041: call 0x0A000726  // System.IO.Directory::EnumerateFiles
  IL_0046: callvirt 0x0A00028A  // ::GetEnumerator
  IL_004B: stloc.s 4
  IL_004D: br IL_015D
  IL_0052: ldloc.s 4
  IL_0054: callvirt 0x0A00028B  // ::get_Current
  IL_0059: stloc.s 5
  IL_005B: ldsfld 0x040014E3  // RuinaModStudio.Services.OfflineComponents::Leaf
  IL_0060: ldloc.s 5
  IL_0062: call 0x0A0000E0  // System.IO.Path::GetFileName
  IL_0067: callvirt 0x0A000C59  // System.Text.RegularExpressions.Regex::Match
  IL_006C: stloc.s 6
  IL_006E: ldloc.s 6
  IL_0070: callvirt 0x0A0007F4  // System.Text.RegularExpressions.Group::get_Success
  IL_0075: brfalse IL_015D
  IL_007A: ldloc.s 6
  IL_007C: callvirt 0x0A000515  // System.Text.RegularExpressions.Match::get_Groups
  IL_0081: ldc.i4.3
  IL_0082: callvirt 0x0A000516  // System.Text.RegularExpressions.GroupCollection::get_Item
  IL_0087: callvirt 0x0A000517  // System.Text.RegularExpressions.Capture::get_Value
  IL_008C: ldstr 0x70027BBD  // "on"
  IL_0091: call 0x0A000062  // System.String::op_Equality
  IL_0096: stloc.s 7
  IL_0098: ldarg.0
  IL_0099: brfalse.s IL_00A2
  IL_009B: ldloc.s 7
  IL_009D: brfalse IL_015D
  IL_00A2: ldloc.s 6
  IL_00A4: callvirt 0x0A000515  // System.Text.RegularExpressions.Match::get_Groups
  IL_00A9: ldc.i4.1
  IL_00AA: callvirt 0x0A000516  // System.Text.RegularExpressions.GroupCollection::get_Item
  IL_00AF: callvirt 0x0A000517  // System.Text.RegularExpressions.Capture::get_Value
  IL_00B4: stloc.s 8
  IL_00B6: ldloc.s 6
  IL_00B8: callvirt 0x0A000515  // System.Text.RegularExpressions.Match::get_Groups
  IL_00BD: ldc.i4.2
  IL_00BE: callvirt 0x0A000516  // System.Text.RegularExpressions.GroupCollection::get_Item
  IL_00C3: callvirt 0x0A000517  // System.Text.RegularExpressions.Capture::get_Value
  IL_00C8: stloc.s 9
  IL_00CA: ldloc.s 5
  IL_00CC: call 0x06000D2C  // RuinaModStudio.Services.ModProjectService::RequireWritableDestination
  IL_00D1: ldloc.s 5
  IL_00D3: call 0x0600162C  // RuinaModStudio.Services.OfflineComponents::Preview
  IL_00D8: stloc.s 10
  IL_00DA: ldloc.s 10
  IL_00DC: callvirt 0x0600166B  // Installed::get_Id
  IL_00E1: ldloc.s 8
  IL_00E3: call 0x0A0002BE  // System.String::op_Inequality
  IL_00E8: brtrue.s IL_00FA
  IL_00EA: ldloc.s 10
  IL_00EC: callvirt 0x06001673  // Installed::get_Hash
  IL_00F1: ldloc.s 9
  IL_00F3: call 0x0A0002BE  // System.String::op_Inequality
  IL_00F8: brfalse.s IL_0105
  IL_00FA: ldstr 0x70027BCF  // "安装后组件内容发生变化。"
  IL_00FF: newobj 0x0A0001F7  // System.IO.InvalidDataException::.ctor
  IL_0104: throw
  IL_0105: ldloc.2
  IL_0106: ldloc.s 10
  IL_0108: callvirt 0x06001680  // Installed::<Clone>$
  IL_010D: dup
  IL_010E: ldloc.s 5
  IL_0110: callvirt 0x0600166A  // Installed::set_File
  IL_0115: dup
  IL_0116: ldloc.s 7
  IL_0118: callvirt 0x06001672  // Installed::set_Enabled
  IL_011D: callvirt 0x0A000C5A  // ::Add
  IL_0122: leave.s IL_0151
  IL_0124: stloc.s 11
  IL_0126: ldarg.0
  IL_0127: brtrue.s IL_014F
  IL_0129: ldloc.2
  IL_012A: ldloc.s 5
  IL_012C: ldloc.s 8
  IL_012E: ldloc.s 8
  IL_0130: ldstr 0x700012C1  // ""
  IL_0135: ldloc.s 7
  IL_0137: ldloc.s 9
  IL_0139: call 0x2B0005E5  // System.Array::Empty
  IL_013E: ldloc.s 11
  IL_0140: callvirt 0x0A0000E5  // System.Exception::get_Message
  IL_0145: newobj 0x06001667  // Installed::.ctor
  IL_014A: callvirt 0x0A000C5A  // ::Add
  IL_014F: leave.s IL_0151
  IL_0151: ldloc.2
  IL_0152: callvirt 0x0A000C5B  // ::get_Count
  IL_0157: ldc.i4.s 32
  IL_0159: blt.s IL_015D
  IL_015B: leave.s IL_0177
  IL_015D: ldloc.s 4
  IL_015F: callvirt 0x0A00005D  // System.Collections.IEnumerator::MoveNext
  IL_0164: brtrue IL_0052
  IL_0169: leave.s IL_0177
  IL_016B: ldloc.s 4
  IL_016D: brfalse.s IL_0176
  IL_016F: ldloc.s 4
  IL_0171: callvirt 0x0A00005F  // System.IDisposable::Dispose
  IL_0176: endfinally
  IL_0177: ldloc.2
  IL_0178: callvirt 0x0A000C5C  // ::ToArray
  IL_017D: stloc.3
  IL_017E: leave.s IL_018A
  IL_0180: ldloc.1
  IL_0181: brfalse.s IL_0189
  IL_0183: ldloc.0
  IL_0184: call 0x0A00093A  // System.Threading.Monitor::Exit
  IL_0189: endfinally
  IL_018A: ldloc.3
  IL_018B: ret
.eh.fat 0 202 90 292 45 16777305
.eh.fat 2 77 286 363 12 0
.eh.fat 2 8 376 384 10 0
.end

.method 0x0600162F RuinaModStudio.Services.OfflineComponents::Install
.header 0x301b 3 0x1100050c
  IL_0000: ldsfld 0x040014E2  // RuinaModStudio.Services.OfflineComponents::Sync
  IL_0005: stloc.0
  IL_0006: ldc.i4.0
  IL_0007: stloc.1
  IL_0008: ldloc.0
  IL_0009: ldloca.s 1
  IL_000B: call 0x0A000938  // System.Threading.Monitor::Enter
  IL_0010: newobj 0x06001685  // <>c__DisplayClass16_0::.ctor
  IL_0015: stloc.2
  IL_0016: ldloc.2
  IL_0017: ldarg.0
  IL_0018: call 0x0600162A  // RuinaModStudio.Services.OfflineComponents::ReadFile
  IL_001D: stfld 0x040014FE  // <>c__DisplayClass16_0::bytes
  IL_0022: ldloc.2
  IL_0023: ldloc.2
  IL_0024: ldfld 0x040014FE  // <>c__DisplayClass16_0::bytes
  IL_0029: call 0x0600162B  // RuinaModStudio.Services.OfflineComponents::Inspect
  IL_002E: stfld 0x040014FD  // <>c__DisplayClass16_0::pack
  IL_0033: ldloc.2
  IL_0034: ldfld 0x040014FD  // <>c__DisplayClass16_0::pack
  IL_0039: callvirt 0x06001673  // Installed::get_Hash
  IL_003E: ldarg.1
  IL_003F: call 0x0A0002BE  // System.String::op_Inequality
  IL_0044: brfalse.s IL_0051
  IL_0046: ldstr 0x70027BE9  // "预览后文件已变更，请重新选择。"
  IL_004B: newobj 0x0A00031A  // System.IO.IOException::.ctor
  IL_0050: throw
  IL_0051: ldc.i4.0
  IL_0052: call 0x0600162E  // RuinaModStudio.Services.OfflineComponents::List
  IL_0057: dup
  IL_0058: ldlen
  IL_0059: conv.i4
  IL_005A: ldc.i4.s 32
  IL_005C: blt.s IL_0069
  IL_005E: ldstr 0x70027C09  // "最多安装 32 个数据组件。"
  IL_0063: newobj 0x0A00031A  // System.IO.IOException::.ctor
  IL_0068: throw
  IL_0069: ldloc.2
  IL_006A: ldftn 0x06001686  // <>c__DisplayClass16_0::<Install>b__0
  IL_0070: newobj 0x0A000570  // ::.ctor
  IL_0075: call 0x2B0005E6  // System.Linq.Enumerable::Any
  IL_007A: brfalse.s IL_0087
  IL_007C: ldstr 0x70027C27  // "该组件已存在。请先移除已安装的版本。"
  IL_0081: newobj 0x0A00031A  // System.IO.IOException::.ctor
  IL_0086: throw
  IL_0087: ldloc.2
  IL_0088: ldfld 0x040014FD  // <>c__DisplayClass16_0::pack
  IL_008D: ldc.i4.0
  IL_008E: call 0x0600162D  // RuinaModStudio.Services.OfflineComponents::Location
  IL_0093: stloc.3
  IL_0094: ldloc.3
  IL_0095: ldloc.2
  IL_0096: ldftn 0x06001687  // <>c__DisplayClass16_0::<Install>b__1
  IL_009C: newobj 0x0A0002FE  // ::.ctor
  IL_00A1: ldc.i4.0
  IL_00A2: call 0x0600197C  // RuinaModStudio.Services.UserDataFile::Write
  IL_00A7: ldloc.2
  IL_00A8: ldfld 0x040014FD  // <>c__DisplayClass16_0::pack
  IL_00AD: callvirt 0x06001680  // Installed::<Clone>$
  IL_00B2: dup
  IL_00B3: ldloc.3
  IL_00B4: callvirt 0x0600166A  // Installed::set_File
  IL_00B9: stloc.s 4
  IL_00BB: leave.s IL_00C7
  IL_00BD: ldloc.1
  IL_00BE: brfalse.s IL_00C6
  IL_00C0: ldloc.0
  IL_00C1: call 0x0A00093A  // System.Threading.Monitor::Exit
  IL_00C6: endfinally
  IL_00C7: ldloc.s 4
  IL_00C9: ret
.eh.small 2 8 181 189 10 0
.end

.method 0x06001630 RuinaModStudio.Services.OfflineComponents::Verify
.header 0x301b 3 0x1100050d
  IL_0000: ldsfld 0x040014E2  // RuinaModStudio.Services.OfflineComponents::Sync
  IL_0005: stloc.0
  IL_0006: ldc.i4.0
  IL_0007: stloc.1
  IL_0008: ldloc.0
  IL_0009: ldloca.s 1
  IL_000B: call 0x0A000938  // System.Threading.Monitor::Enter
  IL_0010: ldsfld 0x040014E3  // RuinaModStudio.Services.OfflineComponents::Leaf
  IL_0015: ldarg.0
  IL_0016: callvirt 0x06001669  // Installed::get_File
  IL_001B: call 0x0A0000E0  // System.IO.Path::GetFileName
  IL_0020: callvirt 0x0A0008D7  // System.Text.RegularExpressions.Regex::IsMatch
  IL_0025: brfalse.s IL_0040
  IL_0027: ldarg.0
  IL_0028: callvirt 0x06001669  // Installed::get_File
  IL_002D: ldarg.0
  IL_002E: ldarg.0
  IL_002F: callvirt 0x06001671  // Installed::get_Enabled
  IL_0034: call 0x0600162D  // RuinaModStudio.Services.OfflineComponents::Location
  IL_0039: call 0x0A0002BE  // System.String::op_Inequality
  IL_003E: brfalse.s IL_004B
  IL_0040: ldstr 0x70027C4D  // "无效的组件位置。"
  IL_0045: newobj 0x0A00031A  // System.IO.IOException::.ctor
  IL_004A: throw
  IL_004B: ldarg.0
  IL_004C: callvirt 0x06001669  // Installed::get_File
  IL_0051: call 0x06000D2C  // RuinaModStudio.Services.ModProjectService::RequireWritableDestination
  IL_0056: ldarg.0
  IL_0057: callvirt 0x06001669  // Installed::get_File
  IL_005C: call 0x0600162C  // RuinaModStudio.Services.OfflineComponents::Preview
  IL_0061: stloc.2
  IL_0062: ldloc.2
  IL_0063: callvirt 0x06001673  // Installed::get_Hash
  IL_0068: ldarg.0
  IL_0069: callvirt 0x06001673  // Installed::get_Hash
  IL_006E: call 0x0A0002BE  // System.String::op_Inequality
  IL_0073: brtrue.s IL_0088
  IL_0075: ldloc.2
  IL_0076: callvirt 0x0600166B  // Installed::get_Id
  IL_007B: ldarg.0
  IL_007C: callvirt 0x0600166B  // Installed::get_Id
  IL_0081: call 0x0A0002BE  // System.String::op_Inequality
  IL_0086: brfalse.s IL_0093
  IL_0088: ldstr 0x70027C5F  // "组件校验失败，已保留原文件。"
  IL_008D: newobj 0x0A0001F7  // System.IO.InvalidDataException::.ctor
  IL_0092: throw
  IL_0093: leave.s IL_009F
  IL_0095: ldloc.1
  IL_0096: brfalse.s IL_009E
  IL_0098: ldloc.0
  IL_0099: call 0x0A00093A  // System.Threading.Monitor::Exit
  IL_009E: endfinally
  IL_009F: ret
.eh.small 2 8 141 149 10 0
.end

.method 0x06001631 RuinaModStudio.Services.OfflineComponents::Change
.header 0x301b 3 0x1100050e
  IL_0000: ldsfld 0x040014E2  // RuinaModStudio.Services.OfflineComponents::Sync
  IL_0005: stloc.0
  IL_0006: ldc.i4.0
  IL_0007: stloc.1
  IL_0008: ldloc.0
  IL_0009: ldloca.s 1
  IL_000B: call 0x0A000938  // System.Threading.Monitor::Enter
  IL_0010: ldarg.0
  IL_0011: call 0x06001630  // RuinaModStudio.Services.OfflineComponents::Verify
  IL_0016: ldarga.s 1
  IL_0018: call 0x0A0002ED  // ::get_HasValue
  IL_001D: brtrue.s IL_002C
  IL_001F: ldarg.0
  IL_0020: callvirt 0x06001669  // Installed::get_File
  IL_0025: call 0x0A00053D  // System.IO.File::Delete
  IL_002A: leave.s IL_006E
  IL_002C: ldarg.1
  IL_002D: stloc.2
  IL_002E: ldarg.0
  IL_002F: callvirt 0x06001671  // Installed::get_Enabled
  IL_0034: stloc.3
  IL_0035: ldloca.s 2
  IL_0037: call 0x0A00015D  // ::GetValueOrDefault
  IL_003C: ldloc.3
  IL_003D: ceq
  IL_003F: ldloca.s 2
  IL_0041: call 0x0A0002ED  // ::get_HasValue
  IL_0046: and
  IL_0047: brtrue.s IL_0062
  IL_0049: ldarg.0
  IL_004A: callvirt 0x06001669  // Installed::get_File
  IL_004F: ldarg.0
  IL_0050: ldarga.s 1
  IL_0052: call 0x0A0009AE  // ::get_Value
  IL_0057: call 0x0600162D  // RuinaModStudio.Services.OfflineComponents::Location
  IL_005C: ldc.i4.0
  IL_005D: call 0x0A0008CB  // System.IO.File::Move
  IL_0062: leave.s IL_006E
  IL_0064: ldloc.1
  IL_0065: brfalse.s IL_006D
  IL_0067: ldloc.0
  IL_0068: call 0x0A00093A  // System.Threading.Monitor::Exit
  IL_006D: endfinally
  IL_006E: ret
.eh.small 2 8 92 100 10 0
.end

.method 0x06001632 RuinaModStudio.Services.OfflineComponents::.cctor
.header 0x2 8 0x0
  IL_0000: newobj 0x0A000008  // System.Object::.ctor
  IL_0005: stsfld 0x040014E2  // RuinaModStudio.Services.OfflineComponents::Sync
  IL_000A: ldstr 0x70027C7D  // "\\Arms-([a-z][a-z0-9-]{0,39})\\.([A-F0-9]{64})\\.(on|off)\\z"
  IL_000F: newobj 0x0A000C5D  // System.Text.RegularExpressions.Regex::.ctor
  IL_0014: stsfld 0x040014E3  // RuinaModStudio.Services.OfflineComponents::Leaf
  IL_0019: ret
.end

.method 0x06001633 RuinaModStudio.Services.OfflineComponents::<Inspect>g__ReadEntry|12_0
.header 0x301b 2 0x1100050f
  IL_0000: ldarg.2
  IL_0001: ldfld 0x040014FC  // <>c__DisplayClass12_0::zip
  IL_0006: ldarg.0
  IL_0007: callvirt 0x0A000991  // System.IO.Compression.ZipArchive::GetEntry
  IL_000C: stloc.0
  IL_000D: ldloc.0
  IL_000E: brfalse.s IL_001A
  IL_0010: ldloc.0
  IL_0011: callvirt 0x0A0008E2  // System.IO.Compression.ZipArchiveEntry::get_Length
  IL_0016: ldarg.1
  IL_0017: conv.i8
  IL_0018: ble.s IL_002B
  IL_001A: ldstr 0x70027CEF  // "缺失或过大的组件文件 "
  IL_001F: ldarg.0
  IL_0020: call 0x0A0000DE  // System.String::Concat
  IL_0025: newobj 0x0A0001F7  // System.IO.InvalidDataException::.ctor
  IL_002A: throw
  IL_002B: ldloc.0
  IL_002C: callvirt 0x0A0008EA  // System.IO.Compression.ZipArchiveEntry::Open
  IL_0031: stloc.1
  IL_0032: ldloc.0
  IL_0033: callvirt 0x0A0008E2  // System.IO.Compression.ZipArchiveEntry::get_Length
  IL_0038: conv.i4
  IL_0039: newarr 0x010001C1  // System.Byte
  IL_003E: stloc.2
  IL_003F: ldloc.1
  IL_0040: ldloc.2
  IL_0041: call 0x0A0008ED  // ::op_Implicit
  IL_0046: callvirt 0x0A0008F8  // System.IO.Stream::ReadExactly
  IL_004B: ldloc.1
  IL_004C: callvirt 0x0A000948  // System.IO.Stream::ReadByte
  IL_0051: ldc.i4.m1
  IL_0052: beq.s IL_005F
  IL_0054: ldstr 0x70027D07  // "组件文件长度不符。"
  IL_0059: newobj 0x0A0001F7  // System.IO.InvalidDataException::.ctor
  IL_005E: throw
  IL_005F: ldloc.2
  IL_0060: stloc.3
  IL_0061: leave.s IL_006D
  IL_0063: ldloc.1
  IL_0064: brfalse.s IL_006C
  IL_0066: ldloc.1
  IL_0067: callvirt 0x0A00005F  // System.IDisposable::Dispose
  IL_006C: endfinally
  IL_006D: ldloc.3
  IL_006E: ret
.eh.small 2 50 49 99 10 0
.end

.method 0x06001634 RuinaModStudio.Services.OfflineComponents::<Inspect>g__Text|12_1
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x0A0000F8  // System.String::IsNullOrWhiteSpace
  IL_0006: brtrue.s IL_0036
  IL_0008: ldarg.0
  IL_0009: callvirt 0x0A0000D0  // System.String::get_Length
  IL_000E: ldarg.1
  IL_000F: bgt.s IL_0036
  IL_0011: ldarg.0
  IL_0012: ldsfld 0x040014F9  // <>O::<0>__IsControl
  IL_0017: dup
  IL_0018: brtrue.s IL_002D
  IL_001A: pop
  IL_001B: ldnull
  IL_001C: ldftn 0x0A0009F1  // System.Char::IsControl
  IL_0022: newobj 0x0A000821  // ::.ctor
  IL_0027: dup
  IL_0028: stsfld 0x040014F9  // <>O::<0>__IsControl
  IL_002D: call 0x2B0004EB  // System.Linq.Enumerable::Any
  IL_0032: ldc.i4.0
  IL_0033: ceq
  IL_0035: ret
  IL_0036: ldc.i4.0
  IL_0037: ret
.end

.method 0x06001635 Header::.ctor
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x040014E4  // Header::<Product>k__BackingField
  IL_0007: ldarg.0
  IL_0008: ldarg.2
  IL_0009: stfld 0x040014E5  // Header::<Format>k__BackingField
  IL_000E: ldarg.0
  IL_000F: ldarg.3
  IL_0010: stfld 0x040014E6  // Header::<Id>k__BackingField
  IL_0015: ldarg.0
  IL_0016: ldarg.s 4
  IL_0018: stfld 0x040014E7  // Header::<Title>k__BackingField
  IL_001D: ldarg.0
  IL_001E: ldarg.s 5
  IL_0020: stfld 0x040014E8  // Header::<Version>k__BackingField
  IL_0025: ldarg.0
  IL_0026: ldarg.s 6
  IL_0028: stfld 0x040014E9  // Header::<Sha256>k__BackingField
  IL_002D: ldarg.0
  IL_002E: call 0x0A000008  // System.Object::.ctor
  IL_0033: ret
.end

.method 0x06001636 Header::get_EqualityContract
.header 0x2 8 0x0
  IL_0000: ldtoken 0x020003C6  // Header
  IL_0005: call 0x0A000083  // System.Type::GetTypeFromHandle
  IL_000A: ret
.end

.method 0x06001637 Header::get_Product
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x040014E4  // Header::<Product>k__BackingField
  IL_0006: ret
.end

.method 0x06001638 Header::set_Product
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x040014E4  // Header::<Product>k__BackingField
  IL_0007: ret
.end

.method 0x06001639 Header::get_Format
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x040014E5  // Header::<Format>k__BackingField
  IL_0006: ret
.end

.method 0x0600163A Header::set_Format
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x040014E5  // Header::<Format>k__BackingField
  IL_0007: ret
.end

.method 0x0600163B Header::get_Id
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x040014E6  // Header::<Id>k__BackingField
  IL_0006: ret
.end

.method 0x0600163C Header::set_Id
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x040014E6  // Header::<Id>k__BackingField
  IL_0007: ret
.end

.method 0x0600163D Header::get_Title
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x040014E7  // Header::<Title>k__BackingField
  IL_0006: ret
.end

.method 0x0600163E Header::set_Title
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x040014E7  // Header::<Title>k__BackingField
  IL_0007: ret
.end

.method 0x0600163F Header::get_Version
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x040014E8  // Header::<Version>k__BackingField
  IL_0006: ret
.end

.method 0x06001640 Header::set_Version
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x040014E8  // Header::<Version>k__BackingField
  IL_0007: ret
.end

.method 0x06001641 Header::get_Sha256
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x040014E9  // Header::<Sha256>k__BackingField
  IL_0006: ret
.end

.method 0x06001642 Header::set_Sha256
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x040014E9  // Header::<Sha256>k__BackingField
  IL_0007: ret
.end

.method 0x06001643 Header::ToString
.header 0x3013 2 0x1100001c
  IL_0000: newobj 0x0A000174  // System.Text.StringBuilder::.ctor
  IL_0005: stloc.0
  IL_0006: ldloc.0
  IL_0007: ldstr 0x70027D1B  // "Header"
  IL_000C: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0011: pop
  IL_0012: ldloc.0
  IL_0013: ldstr 0x7000189D  // " { "
  IL_0018: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_001D: pop
  IL_001E: ldarg.0
  IL_001F: ldloc.0
  IL_0020: call 0x06001644  // Header::PrintMembers
  IL_0025: brfalse.s IL_0030
  IL_0027: ldloc.0
  IL_0028: ldc.i4.s 32
  IL_002A: callvirt 0x0A000176  // System.Text.StringBuilder::Append
  IL_002F: pop
  IL_0030: ldloc.0
  IL_0031: ldc.i4.s 125
  IL_0033: callvirt 0x0A000176  // System.Text.StringBuilder::Append
  IL_0038: pop
  IL_0039: ldloc.0
  IL_003A: callvirt 0x0A00001C  // System.Object::ToString
  IL_003F: ret
.end

.method 0x06001644 Header::PrintMembers
.header 0x3013 2 0x11000020
  IL_0000: call 0x0A000177  // System.Runtime.CompilerServices.RuntimeHelpers::EnsureSufficientExecutionStack
  IL_0005: ldarg.1
  IL_0006: ldstr 0x70022CB8  // "Product = "
  IL_000B: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0010: pop
  IL_0011: ldarg.1
  IL_0012: ldarg.0
  IL_0013: call 0x06001637  // Header::get_Product
  IL_0018: callvirt 0x0A000178  // System.Text.StringBuilder::Append
  IL_001D: pop
  IL_001E: ldarg.1
  IL_001F: ldstr 0x70022CCE  // ", Format = "
  IL_0024: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0029: pop
  IL_002A: ldarg.1
  IL_002B: ldarg.0
  IL_002C: call 0x06001639  // Header::get_Format
  IL_0031: stloc.0
  IL_0032: ldloca.s 0
  IL_0034: constrained. 0x01000071  // System.Int32
  IL_003A: callvirt 0x0A00001C  // System.Object::ToString
  IL_003F: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0044: pop
  IL_0045: ldarg.1
  IL_0046: ldstr 0x70018C86  // ", Id = "
  IL_004B: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0050: pop
  IL_0051: ldarg.1
  IL_0052: ldarg.0
  IL_0053: call 0x0600163B  // Header::get_Id
  IL_0058: callvirt 0x0A000178  // System.Text.StringBuilder::Append
  IL_005D: pop
  IL_005E: ldarg.1
  IL_005F: ldstr 0x70022CE6  // ", Title = "
  IL_0064: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0069: pop
  IL_006A: ldarg.1
  IL_006B: ldarg.0
  IL_006C: call 0x0600163D  // Header::get_Title
  IL_0071: callvirt 0x0A000178  // System.Text.StringBuilder::Append
  IL_0076: pop
  IL_0077: ldarg.1
  IL_0078: ldstr 0x7001F892  // ", Version = "
  IL_007D: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0082: pop
  IL_0083: ldarg.1
  IL_0084: ldarg.0
  IL_0085: call 0x0600163F  // Header::get_Version
  IL_008A: callvirt 0x0A000178  // System.Text.StringBuilder::Append
  IL_008F: pop
  IL_0090: ldarg.1
  IL_0091: ldstr 0x70027D29  // ", Sha256 = "
  IL_0096: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_009B: pop
  IL_009C: ldarg.1
  IL_009D: ldarg.0
  IL_009E: call 0x06001641  // Header::get_Sha256
  IL_00A3: callvirt 0x0A000178  // System.Text.StringBuilder::Append
  IL_00A8: pop
  IL_00A9: ldc.i4.1
  IL_00AA: ret
.end

.method 0x06001645 Header::op_Inequality
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: call 0x06001646  // Header::op_Equality
  IL_0007: ldc.i4.0
  IL_0008: ceq
  IL_000A: ret
.end

.method 0x06001646 Header::op_Equality
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: beq.s IL_0011
  IL_0004: ldarg.0
  IL_0005: brfalse.s IL_000F
  IL_0007: ldarg.0
  IL_0008: ldarg.1
  IL_0009: callvirt 0x06001649  // Header::Equals
  IL_000E: ret
  IL_000F: ldc.i4.0
  IL_0010: ret
  IL_0011: ldc.i4.1
  IL_0012: ret
.end

.method 0x06001647 Header::GetHashCode
.header 0x3013 3 0x0
  IL_0000: call 0x0A000179  // ::get_Default
  IL_0005: ldarg.0
  IL_0006: call 0x06001636  // Header::get_EqualityContract
  IL_000B: callvirt 0x0A00017A  // ::GetHashCode
  IL_0010: ldc.i4 -1521134295
  IL_0015: mul
  IL_0016: call 0x0A00017B  // ::get_Default
  IL_001B: ldarg.0
  IL_001C: ldfld 0x040014E4  // Header::<Product>k__BackingField
  IL_0021: callvirt 0x0A00017C  // ::GetHashCode
  IL_0026: add
  IL_0027: ldc.i4 -1521134295
  IL_002C: mul
  IL_002D: call 0x0A0008B6  // ::get_Default
  IL_0032: ldarg.0
  IL_0033: ldfld 0x040014E5  // Header::<Format>k__BackingField
  IL_0038: callvirt 0x0A0008B7  // ::GetHashCode
  IL_003D: add
  IL_003E: ldc.i4 -1521134295
  IL_0043: mul
  IL_0044: call 0x0A00017B  // ::get_Default
  IL_0049: ldarg.0
  IL_004A: ldfld 0x040014E6  // Header::<Id>k__BackingField
  IL_004F: callvirt 0x0A00017C  // ::GetHashCode
  IL_0054: add
  IL_0055: ldc.i4 -1521134295
  IL_005A: mul
  IL_005B: call 0x0A00017B  // ::get_Default
  IL_0060: ldarg.0
  IL_0061: ldfld 0x040014E7  // Header::<Title>k__BackingField
  IL_0066: callvirt 0x0A00017C  // ::GetHashCode
  IL_006B: add
  IL_006C: ldc.i4 -1521134295
  IL_0071: mul
  IL_0072: call 0x0A00017B  // ::get_Default
  IL_0077: ldarg.0
  IL_0078: ldfld 0x040014E8  // Header::<Version>k__BackingField
  IL_007D: callvirt 0x0A00017C  // ::GetHashCode
  IL_0082: add
  IL_0083: ldc.i4 -1521134295
  IL_0088: mul
  IL_0089: call 0x0A00017B  // ::get_Default
  IL_008E: ldarg.0
  IL_008F: ldfld 0x040014E9  // Header::<Sha256>k__BackingField
  IL_0094: callvirt 0x0A00017C  // ::GetHashCode
  IL_0099: add
  IL_009A: ret
.end

.method 0x06001648 Header::Equals
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: isinst 0x020003C6  // Header
  IL_0007: call 0x06001649  // Header::Equals
  IL_000C: ret
.end

.method 0x06001649 Header::Equals
.header 0x3013 3 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: beq IL_00B4
  IL_0007: ldarg.1
  IL_0008: brfalse IL_00B2
  IL_000D: ldarg.0
  IL_000E: call 0x06001636  // Header::get_EqualityContract
  IL_0013: ldarg.1
  IL_0014: callvirt 0x06001636  // Header::get_EqualityContract
  IL_0019: call 0x0A00017F  // System.Type::op_Equality
  IL_001E: brfalse IL_00B2
  IL_0023: call 0x0A00017B  // ::get_Default
  IL_0028: ldarg.0
  IL_0029: ldfld 0x040014E4  // Header::<Product>k__BackingField
  IL_002E: ldarg.1
  IL_002F: ldfld 0x040014E4  // Header::<Product>k__BackingField
  IL_0034: callvirt 0x0A000180  // ::Equals
  IL_0039: brfalse.s IL_00B2
  IL_003B: call 0x0A0008B6  // ::get_Default
  IL_0040: ldarg.0
  IL_0041: ldfld 0x040014E5  // Header::<Format>k__BackingField
  IL_0046: ldarg.1
  IL_0047: ldfld 0x040014E5  // Header::<Format>k__BackingField
  IL_004C: callvirt 0x0A0008BB  // ::Equals
  IL_0051: brfalse.s IL_00B2
  IL_0053: call 0x0A00017B  // ::get_Default
  IL_0058: ldarg.0
  IL_0059: ldfld 0x040014E6  // Header::<Id>k__BackingField
  IL_005E: ldarg.1
  IL_005F: ldfld 0x040014E6  // Header::<Id>k__BackingField
  IL_0064: callvirt 0x0A000180  // ::Equals
  IL_0069: brfalse.s IL_00B2
  IL_006B: call 0x0A00017B  // ::get_Default
  IL_0070: ldarg.0
  IL_0071: ldfld 0x040014E7  // Header::<Title>k__BackingField
  IL_0076: ldarg.1
  IL_0077: ldfld 0x040014E7  // Header::<Title>k__BackingField
  IL_007C: callvirt 0x0A000180  // ::Equals
  IL_0081: brfalse.s IL_00B2
  IL_0083: call 0x0A00017B  // ::get_Default
  IL_0088: ldarg.0
  IL_0089: ldfld 0x040014E8  // Header::<Version>k__BackingField
  IL_008E: ldarg.1
  IL_008F: ldfld 0x040014E8  // Header::<Version>k__BackingField
  IL_0094: callvirt 0x0A000180  // ::Equals
  IL_0099: brfalse.s IL_00B2
  IL_009B: call 0x0A00017B  // ::get_Default
  IL_00A0: ldarg.0
  IL_00A1: ldfld 0x040014E9  // Header::<Sha256>k__BackingField
  IL_00A6: ldarg.1
  IL_00A7: ldfld 0x040014E9  // Header::<Sha256>k__BackingField
  IL_00AC: callvirt 0x0A000180  // ::Equals
  IL_00B1: ret
  IL_00B2: ldc.i4.0
  IL_00B3: ret
  IL_00B4: ldc.i4.1
  IL_00B5: ret
.end

.method 0x0600164A Header::<Clone>$
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: newobj 0x0600164B  // Header::.ctor
  IL_0006: ret
.end

.method 0x0600164B Header::.ctor
.header 0x3013 2 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x0A000008  // System.Object::.ctor
  IL_0006: ldarg.0
  IL_0007: ldarg.1
  IL_0008: ldfld 0x040014E4  // Header::<Product>k__BackingField
  IL_000D: stfld 0x040014E4  // Header::<Product>k__BackingField
  IL_0012: ldarg.0
  IL_0013: ldarg.1
  IL_0014: ldfld 0x040014E5  // Header::<Format>k__BackingField
  IL_0019: stfld 0x040014E5  // Header::<Format>k__BackingField
  IL_001E: ldarg.0
  IL_001F: ldarg.1
  IL_0020: ldfld 0x040014E6  // Header::<Id>k__BackingField
  IL_0025: stfld 0x040014E6  // Header::<Id>k__BackingField
  IL_002A: ldarg.0
  IL_002B: ldarg.1
  IL_002C: ldfld 0x040014E7  // Header::<Title>k__BackingField
  IL_0031: stfld 0x040014E7  // Header::<Title>k__BackingField
  IL_0036: ldarg.0
  IL_0037: ldarg.1
  IL_0038: ldfld 0x040014E8  // Header::<Version>k__BackingField
  IL_003D: stfld 0x040014E8  // Header::<Version>k__BackingField
  IL_0042: ldarg.0
  IL_0043: ldarg.1
  IL_0044: ldfld 0x040014E9  // Header::<Sha256>k__BackingField
  IL_0049: stfld 0x040014E9  // Header::<Sha256>k__BackingField
  IL_004E: ret
.end

.method 0x0600164C Header::Deconstruct
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: ldarg.0
  IL_0002: call 0x06001637  // Header::get_Product
  IL_0007: stind.ref
  IL_0008: ldarg.2
  IL_0009: ldarg.0
  IL_000A: call 0x06001639  // Header::get_Format
  IL_000F: stind.i4
  IL_0010: ldarg.3
  IL_0011: ldarg.0
  IL_0012: call 0x0600163B  // Header::get_Id
  IL_0017: stind.ref
  IL_0018: ldarg.s 4
  IL_001A: ldarg.0
  IL_001B: call 0x0600163D  // Header::get_Title
  IL_0020: stind.ref
  IL_0021: ldarg.s 5
  IL_0023: ldarg.0
  IL_0024: call 0x0600163F  // Header::get_Version
  IL_0029: stind.ref
  IL_002A: ldarg.s 6
  IL_002C: ldarg.0
  IL_002D: call 0x06001641  // Header::get_Sha256
  IL_0032: stind.ref
  IL_0033: ret
.end

.method 0x0600164D Field::.ctor
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x040014EA  // Field::<Page>k__BackingField
  IL_0007: ldarg.0
  IL_0008: ldarg.2
  IL_0009: stfld 0x040014EB  // Field::<Kind>k__BackingField
  IL_000E: ldarg.0
  IL_000F: ldarg.3
  IL_0010: stfld 0x040014EC  // Field::<Label>k__BackingField
  IL_0015: ldarg.0
  IL_0016: ldarg.s 4
  IL_0018: stfld 0x040014ED  // Field::<Path>k__BackingField
  IL_001D: ldarg.0
  IL_001E: ldarg.s 5
  IL_0020: stfld 0x040014EE  // Field::<Initial>k__BackingField
  IL_0025: ldarg.0
  IL_0026: ldarg.s 6
  IL_0028: stfld 0x040014EF  // Field::<Limits>k__BackingField
  IL_002D: ldarg.0
  IL_002E: ldarg.s 7
  IL_0030: stfld 0x040014F0  // Field::<Advice>k__BackingField
  IL_0035: ldarg.0
  IL_0036: call 0x0A000008  // System.Object::.ctor
  IL_003B: ret
.end

.method 0x0600164E Field::get_EqualityContract
.header 0x2 8 0x0
  IL_0000: ldtoken 0x020003C7  // Field
  IL_0005: call 0x0A000083  // System.Type::GetTypeFromHandle
  IL_000A: ret
.end

.method 0x0600164F Field::get_Page
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x040014EA  // Field::<Page>k__BackingField
  IL_0006: ret
.end

.method 0x06001650 Field::set_Page
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x040014EA  // Field::<Page>k__BackingField
  IL_0007: ret
.end

.method 0x06001651 Field::get_Kind
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x040014EB  // Field::<Kind>k__BackingField
  IL_0006: ret
.end

.method 0x06001652 Field::set_Kind
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x040014EB  // Field::<Kind>k__BackingField
  IL_0007: ret
.end

.method 0x06001653 Field::get_Label
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x040014EC  // Field::<Label>k__BackingField
  IL_0006: ret
.end

.method 0x06001654 Field::set_Label
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x040014EC  // Field::<Label>k__BackingField
  IL_0007: ret
.end

.method 0x06001655 Field::get_Path
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x040014ED  // Field::<Path>k__BackingField
  IL_0006: ret
.end

.method 0x06001656 Field::set_Path
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x040014ED  // Field::<Path>k__BackingField
  IL_0007: ret
.end

.method 0x06001657 Field::get_Initial
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x040014EE  // Field::<Initial>k__BackingField
  IL_0006: ret
.end

.method 0x06001658 Field::set_Initial
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x040014EE  // Field::<Initial>k__BackingField
  IL_0007: ret
.end

.method 0x06001659 Field::get_Limits
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x040014EF  // Field::<Limits>k__BackingField
  IL_0006: ret
.end

.method 0x0600165A Field::set_Limits
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x040014EF  // Field::<Limits>k__BackingField
  IL_0007: ret
.end

.method 0x0600165B Field::get_Advice
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x040014F0  // Field::<Advice>k__BackingField
  IL_0006: ret
.end

.method 0x0600165C Field::set_Advice
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x040014F0  // Field::<Advice>k__BackingField
  IL_0007: ret
.end

.method 0x0600165D Field::ToString
.header 0x3013 2 0x1100001c
  IL_0000: newobj 0x0A000174  // System.Text.StringBuilder::.ctor
  IL_0005: stloc.0
  IL_0006: ldloc.0
  IL_0007: ldstr 0x70027D41  // "Field"
  IL_000C: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0011: pop
  IL_0012: ldloc.0
  IL_0013: ldstr 0x7000189D  // " { "
  IL_0018: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_001D: pop
  IL_001E: ldarg.0
  IL_001F: ldloc.0
  IL_0020: call 0x0600165E  // Field::PrintMembers
  IL_0025: brfalse.s IL_0030
  IL_0027: ldloc.0
  IL_0028: ldc.i4.s 32
  IL_002A: callvirt 0x0A000176  // System.Text.StringBuilder::Append
  IL_002F: pop
  IL_0030: ldloc.0
  IL_0031: ldc.i4.s 125
  IL_0033: callvirt 0x0A000176  // System.Text.StringBuilder::Append
  IL_0038: pop
  IL_0039: ldloc.0
  IL_003A: callvirt 0x0A00001C  // System.Object::ToString
  IL_003F: ret
.end

.method 0x0600165E Field::PrintMembers
.header 0x3013 2 0x0
  IL_0000: call 0x0A000177  // System.Runtime.CompilerServices.RuntimeHelpers::EnsureSufficientExecutionStack
  IL_0005: ldarg.1
  IL_0006: ldstr 0x7000E0D8  // "Page = "
  IL_000B: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0010: pop
  IL_0011: ldarg.1
  IL_0012: ldarg.0
  IL_0013: call 0x0600164F  // Field::get_Page
  IL_0018: callvirt 0x0A000178  // System.Text.StringBuilder::Append
  IL_001D: pop
  IL_001E: ldarg.1
  IL_001F: ldstr 0x7000E0E8  // ", Kind = "
  IL_0024: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0029: pop
  IL_002A: ldarg.1
  IL_002B: ldarg.0
  IL_002C: call 0x06001651  // Field::get_Kind
  IL_0031: callvirt 0x0A000178  // System.Text.StringBuilder::Append
  IL_0036: pop
  IL_0037: ldarg.1
  IL_0038: ldstr 0x7000DFDA  // ", Label = "
  IL_003D: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0042: pop
  IL_0043: ldarg.1
  IL_0044: ldarg.0
  IL_0045: call 0x06001653  // Field::get_Label
  IL_004A: callvirt 0x0A000178  // System.Text.StringBuilder::Append
  IL_004F: pop
  IL_0050: ldarg.1
  IL_0051: ldstr 0x7000E0FC  // ", Path = "
  IL_0056: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_005B: pop
  IL_005C: ldarg.1
  IL_005D: ldarg.0
  IL_005E: call 0x06001655  // Field::get_Path
  IL_0063: callvirt 0x0A000178  // System.Text.StringBuilder::Append
  IL_0068: pop
  IL_0069: ldarg.1
  IL_006A: ldstr 0x7000E110  // ", Initial = "
  IL_006F: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0074: pop
  IL_0075: ldarg.1
  IL_0076: ldarg.0
  IL_0077: call 0x06001657  // Field::get_Initial
  IL_007C: callvirt 0x0A000178  // System.Text.StringBuilder::Append
  IL_0081: pop
  IL_0082: ldarg.1
  IL_0083: ldstr 0x7000E12A  // ", Limits = "
  IL_0088: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_008D: pop
  IL_008E: ldarg.1
  IL_008F: ldarg.0
  IL_0090: call 0x06001659  // Field::get_Limits
  IL_0095: callvirt 0x0A000178  // System.Text.StringBuilder::Append
  IL_009A: pop
  IL_009B: ldarg.1
  IL_009C: ldstr 0x7000E142  // ", Advice = "
  IL_00A1: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_00A6: pop
  IL_00A7: ldarg.1
  IL_00A8: ldarg.0
  IL_00A9: call 0x0600165B  // Field::get_Advice
  IL_00AE: callvirt 0x0A000178  // System.Text.StringBuilder::Append
  IL_00B3: pop
  IL_00B4: ldc.i4.1
  IL_00B5: ret
.end

.method 0x0600165F Field::op_Inequality
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: call 0x06001660  // Field::op_Equality
  IL_0007: ldc.i4.0
  IL_0008: ceq
  IL_000A: ret
.end

.method 0x06001660 Field::op_Equality
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: beq.s IL_0011
  IL_0004: ldarg.0
  IL_0005: brfalse.s IL_000F
  IL_0007: ldarg.0
  IL_0008: ldarg.1
  IL_0009: callvirt 0x06001663  // Field::Equals
  IL_000E: ret
  IL_000F: ldc.i4.0
  IL_0010: ret
  IL_0011: ldc.i4.1
  IL_0012: ret
.end

.method 0x06001661 Field::GetHashCode
.header 0x3013 3 0x0
  IL_0000: call 0x0A000179  // ::get_Default
  IL_0005: ldarg.0
  IL_0006: call 0x0600164E  // Field::get_EqualityContract
  IL_000B: callvirt 0x0A00017A  // ::GetHashCode
  IL_0010: ldc.i4 -1521134295
  IL_0015: mul
  IL_0016: call 0x0A00017B  // ::get_Default
  IL_001B: ldarg.0
  IL_001C: ldfld 0x040014EA  // Field::<Page>k__BackingField
  IL_0021: callvirt 0x0A00017C  // ::GetHashCode
  IL_0026: add
  IL_0027: ldc.i4 -1521134295
  IL_002C: mul
  IL_002D: call 0x0A00017B  // ::get_Default
  IL_0032: ldarg.0
  IL_0033: ldfld 0x040014EB  // Field::<Kind>k__BackingField
  IL_0038: callvirt 0x0A00017C  // ::GetHashCode
  IL_003D: add
  IL_003E: ldc.i4 -1521134295
  IL_0043: mul
  IL_0044: call 0x0A00017B  // ::get_Default
  IL_0049: ldarg.0
  IL_004A: ldfld 0x040014EC  // Field::<Label>k__BackingField
  IL_004F: callvirt 0x0A00017C  // ::GetHashCode
  IL_0054: add
  IL_0055: ldc.i4 -1521134295
  IL_005A: mul
  IL_005B: call 0x0A00017B  // ::get_Default
  IL_0060: ldarg.0
  IL_0061: ldfld 0x040014ED  // Field::<Path>k__BackingField
  IL_0066: callvirt 0x0A00017C  // ::GetHashCode
  IL_006B: add
  IL_006C: ldc.i4 -1521134295
  IL_0071: mul
  IL_0072: call 0x0A00017B  // ::get_Default
  IL_0077: ldarg.0
  IL_0078: ldfld 0x040014EE  // Field::<Initial>k__BackingField
  IL_007D: callvirt 0x0A00017C  // ::GetHashCode
  IL_0082: add
  IL_0083: ldc.i4 -1521134295
  IL_0088: mul
  IL_0089: call 0x0A00017B  // ::get_Default
  IL_008E: ldarg.0
  IL_008F: ldfld 0x040014EF  // Field::<Limits>k__BackingField
  IL_0094: callvirt 0x0A00017C  // ::GetHashCode
  IL_0099: add
  IL_009A: ldc.i4 -1521134295
  IL_009F: mul
  IL_00A0: call 0x0A00017B  // ::get_Default
  IL_00A5: ldarg.0
  IL_00A6: ldfld 0x040014F0  // Field::<Advice>k__BackingField
  IL_00AB: callvirt 0x0A00017C  // ::GetHashCode
  IL_00B0: add
  IL_00B1: ret
.end

.method 0x06001662 Field::Equals
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: isinst 0x020003C7  // Field
  IL_0007: call 0x06001663  // Field::Equals
  IL_000C: ret
.end

.method 0x06001663 Field::Equals
.header 0x3013 3 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: beq IL_00CF
  IL_0007: ldarg.1
  IL_0008: brfalse IL_00CD
  IL_000D: ldarg.0
  IL_000E: call 0x0600164E  // Field::get_EqualityContract
  IL_0013: ldarg.1
  IL_0014: callvirt 0x0600164E  // Field::get_EqualityContract
  IL_0019: call 0x0A00017F  // System.Type::op_Equality
  IL_001E: brfalse IL_00CD
  IL_0023: call 0x0A00017B  // ::get_Default
  IL_0028: ldarg.0
  IL_0029: ldfld 0x040014EA  // Field::<Page>k__BackingField
  IL_002E: ldarg.1
  IL_002F: ldfld 0x040014EA  // Field::<Page>k__BackingField
  IL_0034: callvirt 0x0A000180  // ::Equals
  IL_0039: brfalse IL_00CD
  IL_003E: call 0x0A00017B  // ::get_Default
  IL_0043: ldarg.0
  IL_0044: ldfld 0x040014EB  // Field::<Kind>k__BackingField
  IL_0049: ldarg.1
  IL_004A: ldfld 0x040014EB  // Field::<Kind>k__BackingField
  IL_004F: callvirt 0x0A000180  // ::Equals
  IL_0054: brfalse.s IL_00CD
  IL_0056: call 0x0A00017B  // ::get_Default
  IL_005B: ldarg.0
  IL_005C: ldfld 0x040014EC  // Field::<Label>k__BackingField
  IL_0061: ldarg.1
  IL_0062: ldfld 0x040014EC  // Field::<Label>k__BackingField
  IL_0067: callvirt 0x0A000180  // ::Equals
  IL_006C: brfalse.s IL_00CD
  IL_006E: call 0x0A00017B  // ::get_Default
  IL_0073: ldarg.0
  IL_0074: ldfld 0x040014ED  // Field::<Path>k__BackingField
  IL_0079: ldarg.1
  IL_007A: ldfld 0x040014ED  // Field::<Path>k__BackingField
  IL_007F: callvirt 0x0A000180  // ::Equals
  IL_0084: brfalse.s IL_00CD
  IL_0086: call 0x0A00017B  // ::get_Default
  IL_008B: ldarg.0
  IL_008C: ldfld 0x040014EE  // Field::<Initial>k__BackingField
  IL_0091: ldarg.1
  IL_0092: ldfld 0x040014EE  // Field::<Initial>k__BackingField
  IL_0097: callvirt 0x0A000180  // ::Equals
  IL_009C: brfalse.s IL_00CD
  IL_009E: call 0x0A00017B  // ::get_Default
  IL_00A3: ldarg.0
  IL_00A4: ldfld 0x040014EF  // Field::<Limits>k__BackingField
  IL_00A9: ldarg.1
  IL_00AA: ldfld 0x040014EF  // Field::<Limits>k__BackingField
  IL_00AF: callvirt 0x0A000180  // ::Equals
  IL_00B4: brfalse.s IL_00CD
  IL_00B6: call 0x0A00017B  // ::get_Default
  IL_00BB: ldarg.0
  IL_00BC: ldfld 0x040014F0  // Field::<Advice>k__BackingField
  IL_00C1: ldarg.1
  IL_00C2: ldfld 0x040014F0  // Field::<Advice>k__BackingField
  IL_00C7: callvirt 0x0A000180  // ::Equals
  IL_00CC: ret
  IL_00CD: ldc.i4.0
  IL_00CE: ret
  IL_00CF: ldc.i4.1
  IL_00D0: ret
.end

.method 0x06001664 Field::<Clone>$
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: newobj 0x06001665  // Field::.ctor
  IL_0006: ret
.end

.method 0x06001665 Field::.ctor
.header 0x3013 2 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x0A000008  // System.Object::.ctor
  IL_0006: ldarg.0
  IL_0007: ldarg.1
  IL_0008: ldfld 0x040014EA  // Field::<Page>k__BackingField
  IL_000D: stfld 0x040014EA  // Field::<Page>k__BackingField
  IL_0012: ldarg.0
  IL_0013: ldarg.1
  IL_0014: ldfld 0x040014EB  // Field::<Kind>k__BackingField
  IL_0019: stfld 0x040014EB  // Field::<Kind>k__BackingField
  IL_001E: ldarg.0
  IL_001F: ldarg.1
  IL_0020: ldfld 0x040014EC  // Field::<Label>k__BackingField
  IL_0025: stfld 0x040014EC  // Field::<Label>k__BackingField
  IL_002A: ldarg.0
  IL_002B: ldarg.1
  IL_002C: ldfld 0x040014ED  // Field::<Path>k__BackingField
  IL_0031: stfld 0x040014ED  // Field::<Path>k__BackingField
  IL_0036: ldarg.0
  IL_0037: ldarg.1
  IL_0038: ldfld 0x040014EE  // Field::<Initial>k__BackingField
  IL_003D: stfld 0x040014EE  // Field::<Initial>k__BackingField
  IL_0042: ldarg.0
  IL_0043: ldarg.1
  IL_0044: ldfld 0x040014EF  // Field::<Limits>k__BackingField
  IL_0049: stfld 0x040014EF  // Field::<Limits>k__BackingField
  IL_004E: ldarg.0
  IL_004F: ldarg.1
  IL_0050: ldfld 0x040014F0  // Field::<Advice>k__BackingField
  IL_0055: stfld 0x040014F0  // Field::<Advice>k__BackingField
  IL_005A: ret
.end

.method 0x06001666 Field::Deconstruct
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: ldarg.0
  IL_0002: call 0x0600164F  // Field::get_Page
  IL_0007: stind.ref
  IL_0008: ldarg.2
  IL_0009: ldarg.0
  IL_000A: call 0x06001651  // Field::get_Kind
  IL_000F: stind.ref
  IL_0010: ldarg.3
  IL_0011: ldarg.0
  IL_0012: call 0x06001653  // Field::get_Label
  IL_0017: stind.ref
  IL_0018: ldarg.s 4
  IL_001A: ldarg.0
  IL_001B: call 0x06001655  // Field::get_Path
  IL_0020: stind.ref
  IL_0021: ldarg.s 5
  IL_0023: ldarg.0
  IL_0024: call 0x06001657  // Field::get_Initial
  IL_0029: stind.ref
  IL_002A: ldarg.s 6
  IL_002C: ldarg.0
  IL_002D: call 0x06001659  // Field::get_Limits
  IL_0032: stind.ref
  IL_0033: ldarg.s 7
  IL_0035: ldarg.0
  IL_0036: call 0x0600165B  // Field::get_Advice
  IL_003B: stind.ref
  IL_003C: ret
.end

.method 0x06001667 Installed::.ctor
.header 0x3013 2 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x040014F1  // Installed::<File>k__BackingField
  IL_0007: ldarg.0
  IL_0008: ldarg.2
  IL_0009: stfld 0x040014F2  // Installed::<Id>k__BackingField
  IL_000E: ldarg.0
  IL_000F: ldarg.3
  IL_0010: stfld 0x040014F3  // Installed::<Title>k__BackingField
  IL_0015: ldarg.0
  IL_0016: ldarg.s 4
  IL_0018: stfld 0x040014F4  // Installed::<Version>k__BackingField
  IL_001D: ldarg.0
  IL_001E: ldarg.s 5
  IL_0020: stfld 0x040014F5  // Installed::<Enabled>k__BackingField
  IL_0025: ldarg.0
  IL_0026: ldarg.s 6
  IL_0028: stfld 0x040014F6  // Installed::<Hash>k__BackingField
  IL_002D: ldarg.0
  IL_002E: ldarg.s 7
  IL_0030: stfld 0x040014F7  // Installed::<Topics>k__BackingField
  IL_0035: ldarg.0
  IL_0036: ldarg.s 8
  IL_0038: stfld 0x040014F8  // Installed::<Error>k__BackingField
  IL_003D: ldarg.0
  IL_003E: call 0x0A000008  // System.Object::.ctor
  IL_0043: ret
.end

.method 0x06001668 Installed::get_EqualityContract
.header 0x2 8 0x0
  IL_0000: ldtoken 0x020003C8  // Installed
  IL_0005: call 0x0A000083  // System.Type::GetTypeFromHandle
  IL_000A: ret
.end

.method 0x06001669 Installed::get_File
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x040014F1  // Installed::<File>k__BackingField
  IL_0006: ret
.end

.method 0x0600166A Installed::set_File
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x040014F1  // Installed::<File>k__BackingField
  IL_0007: ret
.end

.method 0x0600166B Installed::get_Id
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x040014F2  // Installed::<Id>k__BackingField
  IL_0006: ret
.end

.method 0x0600166C Installed::set_Id
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x040014F2  // Installed::<Id>k__BackingField
  IL_0007: ret
.end

.method 0x0600166D Installed::get_Title
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x040014F3  // Installed::<Title>k__BackingField
  IL_0006: ret
.end

.method 0x0600166E Installed::set_Title
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x040014F3  // Installed::<Title>k__BackingField
  IL_0007: ret
.end

.method 0x0600166F Installed::get_Version
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x040014F4  // Installed::<Version>k__BackingField
  IL_0006: ret
.end

.method 0x06001670 Installed::set_Version
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x040014F4  // Installed::<Version>k__BackingField
  IL_0007: ret
.end

.method 0x06001671 Installed::get_Enabled
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x040014F5  // Installed::<Enabled>k__BackingField
  IL_0006: ret
.end

.method 0x06001672 Installed::set_Enabled
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x040014F5  // Installed::<Enabled>k__BackingField
  IL_0007: ret
.end

.method 0x06001673 Installed::get_Hash
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x040014F6  // Installed::<Hash>k__BackingField
  IL_0006: ret
.end

.method 0x06001674 Installed::set_Hash
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x040014F6  // Installed::<Hash>k__BackingField
  IL_0007: ret
.end

.method 0x06001675 Installed::get_Topics
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x040014F7  // Installed::<Topics>k__BackingField
  IL_0006: ret
.end

.method 0x06001676 Installed::set_Topics
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x040014F7  // Installed::<Topics>k__BackingField
  IL_0007: ret
.end

.method 0x06001677 Installed::get_Error
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x040014F8  // Installed::<Error>k__BackingField
  IL_0006: ret
.end

.method 0x06001678 Installed::set_Error
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x040014F8  // Installed::<Error>k__BackingField
  IL_0007: ret
.end

.method 0x06001679 Installed::ToString
.header 0x3013 3 0x11000012
  IL_0000: ldloca.s 0
  IL_0002: ldc.i4.s 14
  IL_0004: ldc.i4.4
  IL_0005: call 0x0A0000C7  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::.ctor
  IL_000A: ldloca.s 0
  IL_000C: ldarg.0
  IL_000D: call 0x06001677  // Installed::get_Error
  IL_0012: brtrue.s IL_002A
  IL_0014: ldarg.0
  IL_0015: call 0x06001671  // Installed::get_Enabled
  IL_001A: brtrue.s IL_0023
  IL_001C: ldstr 0x70027D4D  // "已停用"
  IL_0021: br.s IL_002F
  IL_0023: ldstr 0x70027D55  // "已启用"
  IL_0028: br.s IL_002F
  IL_002A: ldstr 0x70027D5D  // "校验失败"
  IL_002F: call 0x0A0000CB  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_0034: ldloca.s 0
  IL_0036: ldstr 0x70003AF2  // "    "
  IL_003B: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_0040: ldloca.s 0
  IL_0042: ldarg.0
  IL_0043: call 0x0600166D  // Installed::get_Title
  IL_0048: call 0x0A0000CB  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_004D: ldloca.s 0
  IL_004F: ldstr 0x70003B68  // "   "
  IL_0054: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_0059: ldloca.s 0
  IL_005B: ldarg.0
  IL_005C: call 0x0600166F  // Installed::get_Version
  IL_0061: call 0x0A0000CB  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_0066: ldloca.s 0
  IL_0068: ldstr 0x70003812  // "   ·   "
  IL_006D: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_0072: ldloca.s 0
  IL_0074: ldarg.0
  IL_0075: call 0x0600166B  // Installed::get_Id
  IL_007A: call 0x0A0000CB  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_007F: ldloca.s 0
  IL_0081: call 0x0A0000CE  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::ToStringAndClear
  IL_0086: ret
.end

.method 0x0600167A Installed::PrintMembers
.header 0x3013 2 0x1100000a
  IL_0000: call 0x0A000177  // System.Runtime.CompilerServices.RuntimeHelpers::EnsureSufficientExecutionStack
  IL_0005: ldarg.1
  IL_0006: ldstr 0x7001F3F6  // "File = "
  IL_000B: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0010: pop
  IL_0011: ldarg.1
  IL_0012: ldarg.0
  IL_0013: call 0x06001669  // Installed::get_File
  IL_0018: callvirt 0x0A000178  // System.Text.StringBuilder::Append
  IL_001D: pop
  IL_001E: ldarg.1
  IL_001F: ldstr 0x70018C86  // ", Id = "
  IL_0024: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0029: pop
  IL_002A: ldarg.1
  IL_002B: ldarg.0
  IL_002C: call 0x0600166B  // Installed::get_Id
  IL_0031: callvirt 0x0A000178  // System.Text.StringBuilder::Append
  IL_0036: pop
  IL_0037: ldarg.1
  IL_0038: ldstr 0x70022CE6  // ", Title = "
  IL_003D: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0042: pop
  IL_0043: ldarg.1
  IL_0044: ldarg.0
  IL_0045: call 0x0600166D  // Installed::get_Title
  IL_004A: callvirt 0x0A000178  // System.Text.StringBuilder::Append
  IL_004F: pop
  IL_0050: ldarg.1
  IL_0051: ldstr 0x7001F892  // ", Version = "
  IL_0056: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_005B: pop
  IL_005C: ldarg.1
  IL_005D: ldarg.0
  IL_005E: call 0x0600166F  // Installed::get_Version
  IL_0063: callvirt 0x0A000178  // System.Text.StringBuilder::Append
  IL_0068: pop
  IL_0069: ldarg.1
  IL_006A: ldstr 0x70022DFE  // ", Enabled = "
  IL_006F: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0074: pop
  IL_0075: ldarg.1
  IL_0076: ldarg.0
  IL_0077: call 0x06001671  // Installed::get_Enabled
  IL_007C: stloc.0
  IL_007D: ldloca.s 0
  IL_007F: constrained. 0x010000D4  // System.Boolean
  IL_0085: callvirt 0x0A00001C  // System.Object::ToString
  IL_008A: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_008F: pop
  IL_0090: ldarg.1
  IL_0091: ldstr 0x70022DEA  // ", Hash = "
  IL_0096: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_009B: pop
  IL_009C: ldarg.1
  IL_009D: ldarg.0
  IL_009E: call 0x06001673  // Installed::get_Hash
  IL_00A3: callvirt 0x0A000178  // System.Text.StringBuilder::Append
  IL_00A8: pop
  IL_00A9: ldarg.1
  IL_00AA: ldstr 0x70027D67  // ", Topics = "
  IL_00AF: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_00B4: pop
  IL_00B5: ldarg.1
  IL_00B6: ldarg.0
  IL_00B7: call 0x06001675  // Installed::get_Topics
  IL_00BC: callvirt 0x0A000178  // System.Text.StringBuilder::Append
  IL_00C1: pop
  IL_00C2: ldarg.1
  IL_00C3: ldstr 0x70022E18  // ", Error = "
  IL_00C8: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_00CD: pop
  IL_00CE: ldarg.1
  IL_00CF: ldarg.0
  IL_00D0: call 0x06001677  // Installed::get_Error
  IL_00D5: callvirt 0x0A000178  // System.Text.StringBuilder::Append
  IL_00DA: pop
  IL_00DB: ldc.i4.1
  IL_00DC: ret
.end

.method 0x0600167B Installed::op_Inequality
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: call 0x0600167C  // Installed::op_Equality
  IL_0007: ldc.i4.0
  IL_0008: ceq
  IL_000A: ret
.end

.method 0x0600167C Installed::op_Equality
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: beq.s IL_0011
  IL_0004: ldarg.0
  IL_0005: brfalse.s IL_000F
  IL_0007: ldarg.0
  IL_0008: ldarg.1
  IL_0009: callvirt 0x0600167F  // Installed::Equals
  IL_000E: ret
  IL_000F: ldc.i4.0
  IL_0010: ret
  IL_0011: ldc.i4.1
  IL_0012: ret
.end

.method 0x0600167D Installed::GetHashCode
.header 0x3013 3 0x0
  IL_0000: call 0x0A000179  // ::get_Default
  IL_0005: ldarg.0
  IL_0006: call 0x06001668  // Installed::get_EqualityContract
  IL_000B: callvirt 0x0A00017A  // ::GetHashCode
  IL_0010: ldc.i4 -1521134295
  IL_0015: mul
  IL_0016: call 0x0A00017B  // ::get_Default
  IL_001B: ldarg.0
  IL_001C: ldfld 0x040014F1  // Installed::<File>k__BackingField
  IL_0021: callvirt 0x0A00017C  // ::GetHashCode
  IL_0026: add
  IL_0027: ldc.i4 -1521134295
  IL_002C: mul
  IL_002D: call 0x0A00017B  // ::get_Default
  IL_0032: ldarg.0
  IL_0033: ldfld 0x040014F2  // Installed::<Id>k__BackingField
  IL_0038: callvirt 0x0A00017C  // ::GetHashCode
  IL_003D: add
  IL_003E: ldc.i4 -1521134295
  IL_0043: mul
  IL_0044: call 0x0A00017B  // ::get_Default
  IL_0049: ldarg.0
  IL_004A: ldfld 0x040014F3  // Installed::<Title>k__BackingField
  IL_004F: callvirt 0x0A00017C  // ::GetHashCode
  IL_0054: add
  IL_0055: ldc.i4 -1521134295
  IL_005A: mul
  IL_005B: call 0x0A00017B  // ::get_Default
  IL_0060: ldarg.0
  IL_0061: ldfld 0x040014F4  // Installed::<Version>k__BackingField
  IL_0066: callvirt 0x0A00017C  // ::GetHashCode
  IL_006B: add
  IL_006C: ldc.i4 -1521134295
  IL_0071: mul
  IL_0072: call 0x0A0008B8  // ::get_Default
  IL_0077: ldarg.0
  IL_0078: ldfld 0x040014F5  // Installed::<Enabled>k__BackingField
  IL_007D: callvirt 0x0A0008B9  // ::GetHashCode
  IL_0082: add
  IL_0083: ldc.i4 -1521134295
  IL_0088: mul
  IL_0089: call 0x0A00017B  // ::get_Default
  IL_008E: ldarg.0
  IL_008F: ldfld 0x040014F6  // Installed::<Hash>k__BackingField
  IL_0094: callvirt 0x0A00017C  // ::GetHashCode
  IL_0099: add
  IL_009A: ldc.i4 -1521134295
  IL_009F: mul
  IL_00A0: call 0x0A000C5E  // ::get_Default
  IL_00A5: ldarg.0
  IL_00A6: ldfld 0x040014F7  // Installed::<Topics>k__BackingField
  IL_00AB: callvirt 0x0A000C5F  // ::GetHashCode
  IL_00B0: add
  IL_00B1: ldc.i4 -1521134295
  IL_00B6: mul
  IL_00B7: call 0x0A00017B  // ::get_Default
  IL_00BC: ldarg.0
  IL_00BD: ldfld 0x040014F8  // Installed::<Error>k__BackingField
  IL_00C2: callvirt 0x0A00017C  // ::GetHashCode
  IL_00C7: add
  IL_00C8: ret
.end

.method 0x0600167E Installed::Equals
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: isinst 0x020003C8  // Installed
  IL_0007: call 0x0600167F  // Installed::Equals
  IL_000C: ret
.end

.method 0x0600167F Installed::Equals
.header 0x3013 3 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: beq IL_00EA
  IL_0007: ldarg.1
  IL_0008: brfalse IL_00E8
  IL_000D: ldarg.0
  IL_000E: call 0x06001668  // Installed::get_EqualityContract
  IL_0013: ldarg.1
  IL_0014: callvirt 0x06001668  // Installed::get_EqualityContract
  IL_0019: call 0x0A00017F  // System.Type::op_Equality
  IL_001E: brfalse IL_00E8
  IL_0023: call 0x0A00017B  // ::get_Default
  IL_0028: ldarg.0
  IL_0029: ldfld 0x040014F1  // Installed::<File>k__BackingField
  IL_002E: ldarg.1
  IL_002F: ldfld 0x040014F1  // Installed::<File>k__BackingField
  IL_0034: callvirt 0x0A000180  // ::Equals
  IL_0039: brfalse IL_00E8
  IL_003E: call 0x0A00017B  // ::get_Default
  IL_0043: ldarg.0
  IL_0044: ldfld 0x040014F2  // Installed::<Id>k__BackingField
  IL_0049: ldarg.1
  IL_004A: ldfld 0x040014F2  // Installed::<Id>k__BackingField
  IL_004F: callvirt 0x0A000180  // ::Equals
  IL_0054: brfalse IL_00E8
  IL_0059: call 0x0A00017B  // ::get_Default
  IL_005E: ldarg.0
  IL_005F: ldfld 0x040014F3  // Installed::<Title>k__BackingField
  IL_0064: ldarg.1
  IL_0065: ldfld 0x040014F3  // Installed::<Title>k__BackingField
  IL_006A: callvirt 0x0A000180  // ::Equals
  IL_006F: brfalse.s IL_00E8
  IL_0071: call 0x0A00017B  // ::get_Default
  IL_0076: ldarg.0
  IL_0077: ldfld 0x040014F4  // Installed::<Version>k__BackingField
  IL_007C: ldarg.1
  IL_007D: ldfld 0x040014F4  // Installed::<Version>k__BackingField
  IL_0082: callvirt 0x0A000180  // ::Equals
  IL_0087: brfalse.s IL_00E8
  IL_0089: call 0x0A0008B8  // ::get_Default
  IL_008E: ldarg.0
  IL_008F: ldfld 0x040014F5  // Installed::<Enabled>k__BackingField
  IL_0094: ldarg.1
  IL_0095: ldfld 0x040014F5  // Installed::<Enabled>k__BackingField
  IL_009A: callvirt 0x0A0008BC  // ::Equals
  IL_009F: brfalse.s IL_00E8
  IL_00A1: call 0x0A00017B  // ::get_Default
  IL_00A6: ldarg.0
  IL_00A7: ldfld 0x040014F6  // Installed::<Hash>k__BackingField
  IL_00AC: ldarg.1
  IL_00AD: ldfld 0x040014F6  // Installed::<Hash>k__BackingField
  IL_00B2: callvirt 0x0A000180  // ::Equals
  IL_00B7: brfalse.s IL_00E8
  IL_00B9: call 0x0A000C5E  // ::get_Default
  IL_00BE: ldarg.0
  IL_00BF: ldfld 0x040014F7  // Installed::<Topics>k__BackingField
  IL_00C4: ldarg.1
  IL_00C5: ldfld 0x040014F7  // Installed::<Topics>k__BackingField
  IL_00CA: callvirt 0x0A000C60  // ::Equals
  IL_00CF: brfalse.s IL_00E8
  IL_00D1: call 0x0A00017B  // ::get_Default
  IL_00D6: ldarg.0
  IL_00D7: ldfld 0x040014F8  // Installed::<Error>k__BackingField
  IL_00DC: ldarg.1
  IL_00DD: ldfld 0x040014F8  // Installed::<Error>k__BackingField
  IL_00E2: callvirt 0x0A000180  // ::Equals
  IL_00E7: ret
  IL_00E8: ldc.i4.0
  IL_00E9: ret
  IL_00EA: ldc.i4.1
  IL_00EB: ret
.end

.method 0x06001680 Installed::<Clone>$
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: newobj 0x06001681  // Installed::.ctor
  IL_0006: ret
.end

.method 0x06001681 Installed::.ctor
.header 0x3013 2 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x0A000008  // System.Object::.ctor
  IL_0006: ldarg.0
  IL_0007: ldarg.1
  IL_0008: ldfld 0x040014F1  // Installed::<File>k__BackingField
  IL_000D: stfld 0x040014F1  // Installed::<File>k__BackingField
  IL_0012: ldarg.0
  IL_0013: ldarg.1
  IL_0014: ldfld 0x040014F2  // Installed::<Id>k__BackingField
  IL_0019: stfld 0x040014F2  // Installed::<Id>k__BackingField
  IL_001E: ldarg.0
  IL_001F: ldarg.1
  IL_0020: ldfld 0x040014F3  // Installed::<Title>k__BackingField
  IL_0025: stfld 0x040014F3  // Installed::<Title>k__BackingField
  IL_002A: ldarg.0
  IL_002B: ldarg.1
  IL_002C: ldfld 0x040014F4  // Installed::<Version>k__BackingField
  IL_0031: stfld 0x040014F4  // Installed::<Version>k__BackingField
  IL_0036: ldarg.0
  IL_0037: ldarg.1
  IL_0038: ldfld 0x040014F5  // Installed::<Enabled>k__BackingField
  IL_003D: stfld 0x040014F5  // Installed::<Enabled>k__BackingField
  IL_0042: ldarg.0
  IL_0043: ldarg.1
  IL_0044: ldfld 0x040014F6  // Installed::<Hash>k__BackingField
  IL_0049: stfld 0x040014F6  // Installed::<Hash>k__BackingField
  IL_004E: ldarg.0
  IL_004F: ldarg.1
  IL_0050: ldfld 0x040014F7  // Installed::<Topics>k__BackingField
  IL_0055: stfld 0x040014F7  // Installed::<Topics>k__BackingField
  IL_005A: ldarg.0
  IL_005B: ldarg.1
  IL_005C: ldfld 0x040014F8  // Installed::<Error>k__BackingField
  IL_0061: stfld 0x040014F8  // Installed::<Error>k__BackingField
  IL_0066: ret
.end

.method 0x06001682 Installed::Deconstruct
.header 0x3013 2 0x0
  IL_0000: ldarg.1
  IL_0001: ldarg.0
  IL_0002: call 0x06001669  // Installed::get_File
  IL_0007: stind.ref
  IL_0008: ldarg.2
  IL_0009: ldarg.0
  IL_000A: call 0x0600166B  // Installed::get_Id
  IL_000F: stind.ref
  IL_0010: ldarg.3
  IL_0011: ldarg.0
  IL_0012: call 0x0600166D  // Installed::get_Title
  IL_0017: stind.ref
  IL_0018: ldarg.s 4
  IL_001A: ldarg.0
  IL_001B: call 0x0600166F  // Installed::get_Version
  IL_0020: stind.ref
  IL_0021: ldarg.s 5
  IL_0023: ldarg.0
  IL_0024: call 0x06001671  // Installed::get_Enabled
  IL_0029: stind.i1
  IL_002A: ldarg.s 6
  IL_002C: ldarg.0
  IL_002D: call 0x06001673  // Installed::get_Hash
  IL_0032: stind.ref
  IL_0033: ldarg.s 7
  IL_0035: ldarg.0
  IL_0036: call 0x06001675  // Installed::get_Topics
  IL_003B: stind.ref
  IL_003C: ldarg.s 8
  IL_003E: ldarg.0
  IL_003F: call 0x06001677  // Installed::get_Error
  IL_0044: stind.ref
  IL_0045: ret
.end

.method 0x06001684 <>c__DisplayClass10_0::<ExportExample>b__0
.header 0x301b 3 0x11000510
  IL_0000: ldarg.1
  IL_0001: ldc.i4.1
  IL_0002: ldc.i4.1
  IL_0003: newobj 0x0A000AEB  // System.IO.Compression.ZipArchive::.ctor
  IL_0008: stloc.0
  IL_0009: ldloc.0
  IL_000A: ldstr 0x70027AF7  // "component.json"
  IL_000F: callvirt 0x0A000AE4  // System.IO.Compression.ZipArchive::CreateEntry
  IL_0014: callvirt 0x0A0008EA  // System.IO.Compression.ZipArchiveEntry::Open
  IL_0019: stloc.1
  IL_001A: ldloc.1
  IL_001B: ldarg.0
  IL_001C: ldfld 0x040014FA  // <>c__DisplayClass10_0::header
  IL_0021: ldnull
  IL_0022: call 0x2B0005E7  // System.Text.Json.JsonSerializer::Serialize
  IL_0027: leave.s IL_0033
  IL_0029: ldloc.1
  IL_002A: brfalse.s IL_0032
  IL_002C: ldloc.1
  IL_002D: callvirt 0x0A00005F  // System.IDisposable::Dispose
  IL_0032: endfinally
  IL_0033: ldloc.0
  IL_0034: ldstr 0x70027B15  // "fields.json"
  IL_0039: callvirt 0x0A000AE4  // System.IO.Compression.ZipArchive::CreateEntry
  IL_003E: callvirt 0x0A0008EA  // System.IO.Compression.ZipArchiveEntry::Open
  IL_0043: stloc.2
  IL_0044: ldloc.2
  IL_0045: ldarg.0
  IL_0046: ldfld 0x040014FB  // <>c__DisplayClass10_0::bytes
  IL_004B: call 0x0A00045C  // ::op_Implicit
  IL_0050: callvirt 0x0A000546  // System.IO.Stream::Write
  IL_0055: leave.s IL_006B
  IL_0057: ldloc.2
  IL_0058: brfalse.s IL_0060
  IL_005A: ldloc.2
  IL_005B: callvirt 0x0A00005F  // System.IDisposable::Dispose
  IL_0060: endfinally
  IL_0061: ldloc.0
  IL_0062: brfalse.s IL_006A
  IL_0064: ldloc.0
  IL_0065: callvirt 0x0A00005F  // System.IDisposable::Dispose
  IL_006A: endfinally
  IL_006B: ret
.eh.small 2 26 15 41 10 0
.eh.small 2 68 19 87 10 0
.eh.small 2 9 88 97 10 0
.end

.method 0x06001686 <>c__DisplayClass16_0::<Install>b__0
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: callvirt 0x0600166B  // Installed::get_Id
  IL_0006: ldarg.0
  IL_0007: ldfld 0x040014FD  // <>c__DisplayClass16_0::pack
  IL_000C: callvirt 0x0600166B  // Installed::get_Id
  IL_0011: call 0x0A000062  // System.String::op_Equality
  IL_0016: ret
.end

.method 0x06001687 <>c__DisplayClass16_0::<Install>b__1
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: ldarg.0
  IL_0002: ldfld 0x040014FE  // <>c__DisplayClass16_0::bytes
  IL_0007: call 0x0A00045C  // ::op_Implicit
  IL_000C: callvirt 0x0A000546  // System.IO.Stream::Write
  IL_0011: ret
.end
