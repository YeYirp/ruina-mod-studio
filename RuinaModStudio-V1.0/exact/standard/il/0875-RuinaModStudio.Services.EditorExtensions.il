
.method 0x060011F2 RuinaModStudio.Services.EditorExtensions::get_Folder
.header 0x2 8 0x0
  IL_0000: call 0x06001976  // RuinaModStudio.Services.UserDataFile::get_BaseDirectory
  IL_0005: ldstr 0x7000611F  // "Plugins"
  IL_000A: ldstr 0x70022344  // "Editor"
  IL_000F: call 0x0A000474  // System.IO.Path::Combine
  IL_0014: ret
.end

.method 0x060011F3 RuinaModStudio.Services.EditorExtensions::get_Trust
.header 0x2 8 0x0
  IL_0000: call 0x06001978  // RuinaModStudio.Services.UserDataFile::get_StudioDirectory
  IL_0005: ldstr 0x70022352  // "EditorTrust.json"
  IL_000A: call 0x0A00010B  // System.IO.Path::Combine
  IL_000F: ret
.end

.method 0x060011F4 RuinaModStudio.Services.EditorExtensions::ValidId
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: dup
  IL_0002: brtrue.s IL_000A
  IL_0004: pop
  IL_0005: ldstr 0x700012C1  // ""
  IL_000A: ldstr 0x70022374  // "\\A[a-z][a-z0-9-]{0,39}\\z"
  IL_000F: call 0x0A0009F5  // System.Text.RegularExpressions.Regex::IsMatch
  IL_0014: ret
.end

.method 0x060011F5 RuinaModStudio.Services.EditorExtensions::Location
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x060011F4  // RuinaModStudio.Services.EditorExtensions::ValidId
  IL_0006: brtrue.s IL_0013
  IL_0008: ldstr 0x700223A6  // "插件标识无效。"
  IL_000D: newobj 0x0A0001F7  // System.IO.InvalidDataException::.ctor
  IL_0012: throw
  IL_0013: call 0x060011F2  // RuinaModStudio.Services.EditorExtensions::get_Folder
  IL_0018: ldstr 0x700223B6  // "rms-"
  IL_001D: ldarg.0
  IL_001E: ldstr 0x700223C0  // ".rms-plugin"
  IL_0023: call 0x0A00016E  // System.String::Concat
  IL_0028: call 0x0A00010B  // System.IO.Path::Combine
  IL_002D: ret
.end

.method 0x060011F6 RuinaModStudio.Services.EditorExtensions::Sample
.header 0x3013 12 0x110004b5
  IL_0000: ldsfld 0x0400133D  // RuinaModStudio.Services.EditorExtensions::English
  IL_0005: call 0x2B00059F  // System.Linq.Enumerable::ToDictionary
  IL_000A: stloc.0
  IL_000B: ldarg.0
  IL_000C: brtrue.s IL_0074
  IL_000E: ldstr 0x700223D8  // "RuinaModStudio.Editor"
  IL_0013: ldc.i4.1
  IL_0014: ldstr 0x70022404  // "studio-sample"
  IL_0019: ldstr 0x70022420  // "小型接待助手"
  IL_001E: ldstr 0x7002242E  // "从 3 张战斗书页开始。按“角色 | 台词”粘贴剧本，转换后可复制到剧情工作区。"
  IL_0023: ldc.i4.2
  IL_0024: newarr 0x0200036C  // Node
  IL_0029: dup
  IL_002A: ldc.i4.0
  IL_002B: ldstr 0x70022480  // "休整"
  IL_0030: ldc.i4.7
  IL_0031: ldc.i4.3
  IL_0032: newobj 0x06001206  // Node::.ctor
  IL_0037: stelem.ref
  IL_0038: dup
  IL_0039: ldc.i4.1
  IL_003A: ldstr 0x70022486  // "准备"
  IL_003F: ldc.i4.8
  IL_0040: ldc.i4.1
  IL_0041: newobj 0x06001206  // Node::.ctor
  IL_0046: stelem.ref
  IL_0047: ldstr 0x7000210B  // "|"
  IL_004C: ldc.i4.3
  IL_004D: newobj 0x0A0001D7  // ::.ctor
  IL_0052: ldstr 0x7002248C  // "ExampleFramework.dll"
  IL_0057: ldc.i4 256
  IL_005C: ldc.i4 256
  IL_0061: ldc.i4.5
  IL_0062: newobj 0x06001219  // Image::.ctor
  IL_0067: ldstr 0x700224B6  // "#80C9C0"
  IL_006C: ldnull
  IL_006D: newobj 0x0600122B  // Package::.ctor
  IL_0072: br.s IL_009B
  IL_0074: ldstr 0x700223D8  // "RuinaModStudio.Editor"
  IL_0079: ldc.i4.1
  IL_007A: ldstr 0x700224C6  // "english"
  IL_007F: ldstr 0x700224D6  // "English · 工作区导航"
  IL_0084: ldnull
  IL_0085: ldnull
  IL_0086: ldnull
  IL_0087: ldloc.0
  IL_0088: stloc.1
  IL_0089: ldloca.s 2
  IL_008B: initobj 0x1B000040
  IL_0091: ldloc.2
  IL_0092: ldnull
  IL_0093: ldnull
  IL_0094: ldnull
  IL_0095: ldloc.1
  IL_0096: newobj 0x0600122B  // Package::.ctor
  IL_009B: ldsfld 0x0400133A  // RuinaModStudio.Services.EditorExtensions::Strict
  IL_00A0: call 0x2B0005A0  // System.Text.Json.JsonSerializer::SerializeToUtf8Bytes
  IL_00A5: ret
.end

.method 0x060011F7 RuinaModStudio.Services.EditorExtensions::Label
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x0A0000F8  // System.String::IsNullOrWhiteSpace
  IL_0006: brtrue.s IL_0036
  IL_0008: ldarg.0
  IL_0009: callvirt 0x0A0000D0  // System.String::get_Length
  IL_000E: ldarg.1
  IL_000F: bgt.s IL_0036
  IL_0011: ldarg.0
  IL_0012: ldsfld 0x04001357  // <>O::<0>__IsControl
  IL_0017: dup
  IL_0018: brtrue.s IL_002D
  IL_001A: pop
  IL_001B: ldnull
  IL_001C: ldftn 0x0A0009F1  // System.Char::IsControl
  IL_0022: newobj 0x0A000821  // ::.ctor
  IL_0027: dup
  IL_0028: stsfld 0x04001357  // <>O::<0>__IsControl
  IL_002D: call 0x2B0004EB  // System.Linq.Enumerable::Any
  IL_0032: ldc.i4.0
  IL_0033: ceq
  IL_0035: ret
  IL_0036: ldc.i4.0
  IL_0037: ret
.end

.method 0x060011F8 RuinaModStudio.Services.EditorExtensions::Parse
.header 0x3013 3 0x110004b6
  IL_0000: ldarg.0
  IL_0001: ldlen
  IL_0002: conv.i4
  IL_0003: ldc.i4 131072
  IL_0008: ble.s IL_0015
  IL_000A: ldstr 0x700224F6  // "编辑器插件不能超过 128 KiB。"
  IL_000F: newobj 0x0A0001F7  // System.IO.InvalidDataException::.ctor
  IL_0014: throw
  IL_0015: ldarg.0
  IL_0016: call 0x0A00045C  // ::op_Implicit
  IL_001B: ldsfld 0x0400133A  // RuinaModStudio.Services.EditorExtensions::Strict
  IL_0020: call 0x2B0005A1  // System.Text.Json.JsonSerializer::Deserialize
  IL_0025: stloc.0
  IL_0026: ldloc.0
  IL_0027: brfalse.s IL_008F
  IL_0029: ldloc.0
  IL_002A: callvirt 0x0600122D  // Package::get_Product
  IL_002F: ldstr 0x700223D8  // "RuinaModStudio.Editor"
  IL_0034: call 0x0A000062  // System.String::op_Equality
  IL_0039: brfalse.s IL_008F
  IL_003B: ldloc.0
  IL_003C: callvirt 0x0600122F  // Package::get_Format
  IL_0041: ldc.i4.1
  IL_0042: bne.un.s IL_008F
  IL_0044: ldloc.0
  IL_0045: callvirt 0x06001231  // Package::get_Id
  IL_004A: call 0x060011F4  // RuinaModStudio.Services.EditorExtensions::ValidId
  IL_004F: brfalse.s IL_008F
  IL_0051: ldloc.0
  IL_0052: callvirt 0x06001233  // Package::get_Title
  IL_0057: ldc.i4.s 60
  IL_0059: call 0x060011F7  // RuinaModStudio.Services.EditorExtensions::Label
  IL_005E: brfalse.s IL_008F
  IL_0060: ldloc.0
  IL_0061: callvirt 0x06001235  // Package::get_Panel
  IL_0066: brfalse.s IL_008C
  IL_0068: ldloc.0
  IL_0069: callvirt 0x06001235  // Package::get_Panel
  IL_006E: call 0x0A0000F8  // System.String::IsNullOrWhiteSpace
  IL_0073: brtrue.s IL_0089
  IL_0075: ldloc.0
  IL_0076: callvirt 0x06001235  // Package::get_Panel
  IL_007B: callvirt 0x0A0000D0  // System.String::get_Length
  IL_0080: ldc.i4 6000
  IL_0085: cgt
  IL_0087: br.s IL_0090
  IL_0089: ldc.i4.1
  IL_008A: br.s IL_0090
  IL_008C: ldc.i4.0
  IL_008D: br.s IL_0090
  IL_008F: ldc.i4.1
  IL_0090: stloc.1
  IL_0091: ldloc.1
  IL_0092: brtrue.s IL_00F6
  IL_0094: ldloc.0
  IL_0095: callvirt 0x06001237  // Package::get_Nodes
  IL_009A: ldnull
  IL_009B: cgt.un
  IL_009D: stloc.s 5
  IL_009F: ldloc.s 5
  IL_00A1: brfalse.s IL_00F3
  IL_00A3: ldloc.0
  IL_00A4: callvirt 0x06001237  // Package::get_Nodes
  IL_00A9: ldlen
  IL_00AA: conv.i4
  IL_00AB: stloc.s 6
  IL_00AD: ldloc.s 6
  IL_00AF: ldc.i4.1
  IL_00B0: blt.s IL_00B8
  IL_00B2: ldloc.s 6
  IL_00B4: ldc.i4.s 32
  IL_00B6: ble.s IL_00BD
  IL_00B8: ldc.i4.1
  IL_00B9: stloc.s 7
  IL_00BB: br.s IL_00C0
  IL_00BD: ldc.i4.0
  IL_00BE: stloc.s 7
  IL_00C0: ldloc.s 7
  IL_00C2: brtrue.s IL_00F0
  IL_00C4: ldloc.0
  IL_00C5: callvirt 0x06001237  // Package::get_Nodes
  IL_00CA: ldsfld 0x0400135B  // <>c::<>9__16_1
  IL_00CF: dup
  IL_00D0: brtrue.s IL_00E9
  IL_00D2: pop
  IL_00D3: ldsfld 0x0400135A  // <>c::<>9
  IL_00D8: ldftn 0x0600126B  // <>c::<Parse>b__16_1
  IL_00DE: newobj 0x0A000750  // ::.ctor
  IL_00E3: dup
  IL_00E4: stsfld 0x0400135B  // <>c::<>9__16_1
  IL_00E9: call 0x2B0005A2  // System.Linq.Enumerable::Any
  IL_00EE: br.s IL_00F1
  IL_00F0: ldc.i4.1
  IL_00F1: stloc.s 5
  IL_00F3: ldloc.s 5
  IL_00F5: stloc.1
  IL_00F6: ldloc.1
  IL_00F7: stloc.2
  IL_00F8: ldloc.2
  IL_00F9: brtrue.s IL_016A
  IL_00FB: ldloc.0
  IL_00FC: callvirt 0x06001239  // Package::get_Separator
  IL_0101: ldnull
  IL_0102: cgt.un
  IL_0104: stloc.s 5
  IL_0106: ldloc.s 5
  IL_0108: brfalse.s IL_0167
  IL_010A: ldloc.0
  IL_010B: callvirt 0x06001239  // Package::get_Separator
  IL_0110: stloc.s 8
  IL_0112: ldloc.s 8
  IL_0114: ldstr 0x7000210B  // "|"
  IL_0119: call 0x0A000062  // System.String::op_Equality
  IL_011E: brtrue.s IL_0158
  IL_0120: ldloc.s 8
  IL_0122: ldstr 0x7002251C  // "::"
  IL_0127: call 0x0A000062  // System.String::op_Equality
  IL_012C: brtrue.s IL_0158
  IL_012E: ldloc.s 8
  IL_0130: ldstr 0x70002129  // "\t"
  IL_0135: call 0x0A000062  // System.String::op_Equality
  IL_013A: brtrue.s IL_0158
  IL_013C: ldloc.s 8
  IL_013E: ldstr 0x70022522  // "=>"
  IL_0143: call 0x0A000062  // System.String::op_Equality
  IL_0148: brtrue.s IL_0158
  IL_014A: ldloc.s 8
  IL_014C: ldstr 0x7000E7AD  // "："
  IL_0151: call 0x0A000062  // System.String::op_Equality
  IL_0156: brfalse.s IL_015D
  IL_0158: ldc.i4.1
  IL_0159: stloc.s 7
  IL_015B: br.s IL_0160
  IL_015D: ldc.i4.0
  IL_015E: stloc.s 7
  IL_0160: ldloc.s 7
  IL_0162: ldc.i4.0
  IL_0163: ceq
  IL_0165: stloc.s 5
  IL_0167: ldloc.s 5
  IL_0169: stloc.2
  IL_016A: ldloc.2
  IL_016B: stloc.3
  IL_016C: ldloc.3
  IL_016D: brtrue.s IL_01A2
  IL_016F: ldloc.0
  IL_0170: callvirt 0x0600123B  // Package::get_MinimumCards
  IL_0175: stloc.s 9
  IL_0177: ldloca.s 9
  IL_0179: call 0x0A0001D8  // ::get_HasValue
  IL_017E: brfalse.s IL_019C
  IL_0180: ldloca.s 9
  IL_0182: call 0x0A0001DA  // ::GetValueOrDefault
  IL_0187: stloc.s 6
  IL_0189: ldloc.s 6
  IL_018B: ldc.i4.1
  IL_018C: blt.s IL_0197
  IL_018E: ldloc.s 6
  IL_0190: ldc.i4 10000
  IL_0195: ble.s IL_019C
  IL_0197: ldc.i4.1
  IL_0198: stloc.s 5
  IL_019A: br.s IL_019F
  IL_019C: ldc.i4.0
  IL_019D: stloc.s 5
  IL_019F: ldloc.s 5
  IL_01A1: stloc.3
  IL_01A2: ldloc.3
  IL_01A3: brtrue.s IL_01C5
  IL_01A5: ldloc.0
  IL_01A6: callvirt 0x0600123D  // Package::get_FrameworkDll
  IL_01AB: brfalse.s IL_01C2
  IL_01AD: ldloc.0
  IL_01AE: callvirt 0x0600123D  // Package::get_FrameworkDll
  IL_01B3: ldstr 0x70022528  // "\\A[A-Za-z][A-Za-z0-9_.-]{0,60}\\.dll\\z"
  IL_01B8: call 0x0A0009F5  // System.Text.RegularExpressions.Regex::IsMatch
  IL_01BD: ldc.i4.0
  IL_01BE: ceq
  IL_01C0: br.s IL_01C6
  IL_01C2: ldc.i4.0
  IL_01C3: br.s IL_01C6
  IL_01C5: ldc.i4.1
  IL_01C6: stloc.s 4
  IL_01C8: ldloc.s 4
  IL_01CA: brtrue.s IL_0227
  IL_01CC: ldloc.0
  IL_01CD: callvirt 0x0600123F  // Package::get_Picture
  IL_01D2: stloc.s 10
  IL_01D4: ldloc.s 10
  IL_01D6: brfalse.s IL_0220
  IL_01D8: ldloc.s 10
  IL_01DA: callvirt 0x0600121B  // Image::get_Width
  IL_01DF: stloc.s 6
  IL_01E1: ldloc.s 6
  IL_01E3: ldc.i4.1
  IL_01E4: blt.s IL_021B
  IL_01E6: ldloc.s 6
  IL_01E8: ldc.i4 4096
  IL_01ED: bgt.s IL_021B
  IL_01EF: ldloc.s 10
  IL_01F1: callvirt 0x0600121D  // Image::get_Height
  IL_01F6: stloc.s 11
  IL_01F8: ldloc.s 11
  IL_01FA: ldc.i4.1
  IL_01FB: blt.s IL_021B
  IL_01FD: ldloc.s 11
  IL_01FF: ldc.i4 4096
  IL_0204: bgt.s IL_021B
  IL_0206: ldloc.s 10
  IL_0208: callvirt 0x0600121F  // Image::get_Brightness
  IL_020D: stloc.s 12
  IL_020F: ldloc.s 12
  IL_0211: ldc.i4.s -100
  IL_0213: blt.s IL_021B
  IL_0215: ldloc.s 12
  IL_0217: ldc.i4.s 100
  IL_0219: ble.s IL_0220
  IL_021B: ldc.i4.1
  IL_021C: stloc.s 5
  IL_021E: br.s IL_0223
  IL_0220: ldc.i4.0
  IL_0221: stloc.s 5
  IL_0223: ldloc.s 5
  IL_0225: stloc.s 4
  IL_0227: ldloc.s 4
  IL_0229: brtrue IL_02AE
  IL_022E: ldloc.0
  IL_022F: callvirt 0x06001241  // Package::get_Accent
  IL_0234: brfalse.s IL_0248
  IL_0236: ldloc.0
  IL_0237: callvirt 0x06001241  // Package::get_Accent
  IL_023C: ldstr 0x70022574  // "\\A#[a-fA-F0-9]{6}\\z"
  IL_0241: call 0x0A0009F5  // System.Text.RegularExpressions.Regex::IsMatch
  IL_0246: brfalse.s IL_02AE
  IL_0248: ldloc.0
  IL_0249: callvirt 0x06001243  // Package::get_Language
  IL_024E: brfalse.s IL_02A1
  IL_0250: ldloc.0
  IL_0251: callvirt 0x06001243  // Package::get_Language
  IL_0256: callvirt 0x0A0003A6  // ::get_Count
  IL_025B: ldc.i4.1
  IL_025C: blt.s IL_02AE
  IL_025E: ldloc.0
  IL_025F: callvirt 0x06001243  // Package::get_Language
  IL_0264: callvirt 0x0A0003A6  // ::get_Count
  IL_0269: ldsfld 0x0400133D  // RuinaModStudio.Services.EditorExtensions::English
  IL_026E: callvirt 0x0A000B52  // ::get_Count
  IL_0273: bgt.s IL_02AE
  IL_0275: ldloc.0
  IL_0276: callvirt 0x06001243  // Package::get_Language
  IL_027B: ldsfld 0x0400135C  // <>c::<>9__16_0
  IL_0280: dup
  IL_0281: brtrue.s IL_029A
  IL_0283: pop
  IL_0284: ldsfld 0x0400135A  // <>c::<>9
  IL_0289: ldftn 0x0600126C  // <>c::<Parse>b__16_0
  IL_028F: newobj 0x0A000367  // ::.ctor
  IL_0294: dup
  IL_0295: stsfld 0x0400135C  // <>c::<>9__16_0
  IL_029A: call 0x2B0000C6  // System.Linq.Enumerable::Any
  IL_029F: brtrue.s IL_02AE
  IL_02A1: ldloc.0
  IL_02A2: callvirt 0x06001245  // Package::get_Summary
  IL_02A7: callvirt 0x0A0000D0  // System.String::get_Length
  IL_02AC: brtrue.s IL_02B9
  IL_02AE: ldstr 0x7002259C  // "不是受支持的编辑器插件，或包含越界字段。"
  IL_02B3: newobj 0x0A0001F7  // System.IO.InvalidDataException::.ctor
  IL_02B8: throw
  IL_02B9: ldloc.0
  IL_02BA: ret
.end

.method 0x060011F9 RuinaModStudio.Services.EditorExtensions::Read
.header 0x301b 2 0x11000455
  IL_0000: ldarg.0
  IL_0001: call 0x06000D2C  // RuinaModStudio.Services.ModProjectService::RequireWritableDestination
  IL_0006: ldarg.0
  IL_0007: call 0x0A0002FD  // System.IO.File::OpenRead
  IL_000C: stloc.0
  IL_000D: ldloc.0
  IL_000E: callvirt 0x0A0008F7  // System.IO.Stream::get_Length
  IL_0013: ldc.i4 131072
  IL_0018: conv.i8
  IL_0019: ble.s IL_0026
  IL_001B: ldstr 0x700225C6  // "文件超过 128 KiB。"
  IL_0020: newobj 0x0A0001F7  // System.IO.InvalidDataException::.ctor
  IL_0025: throw
  IL_0026: ldloc.0
  IL_0027: callvirt 0x0A0008F7  // System.IO.Stream::get_Length
  IL_002C: conv.ovf.i
  IL_002D: newarr 0x010001C1  // System.Byte
  IL_0032: stloc.1
  IL_0033: ldloc.0
  IL_0034: ldloc.1
  IL_0035: call 0x0A0008ED  // ::op_Implicit
  IL_003A: callvirt 0x0A0008F8  // System.IO.Stream::ReadExactly
  IL_003F: ldloc.1
  IL_0040: stloc.2
  IL_0041: leave.s IL_004D
  IL_0043: ldloc.0
  IL_0044: brfalse.s IL_004C
  IL_0046: ldloc.0
  IL_0047: callvirt 0x0A00005F  // System.IDisposable::Dispose
  IL_004C: endfinally
  IL_004D: ldloc.2
  IL_004E: ret
.eh.small 2 13 54 67 10 0
.end

.method 0x060011FA RuinaModStudio.Services.EditorExtensions::Hash
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x0A000545  // System.Security.Cryptography.SHA256::HashData
  IL_0006: call 0x0A00081F  // System.Convert::ToHexString
  IL_000B: ret
.end

.method 0x060011FB RuinaModStudio.Services.EditorExtensions::Preview
.header 0x3013 5 0x110004b7
  IL_0000: ldarg.0
  IL_0001: call 0x060011F9  // RuinaModStudio.Services.EditorExtensions::Read
  IL_0006: stloc.0
  IL_0007: ldloc.0
  IL_0008: call 0x060011F8  // RuinaModStudio.Services.EditorExtensions::Parse
  IL_000D: stloc.1
  IL_000E: ldloc.1
  IL_000F: callvirt 0x06001231  // Package::get_Id
  IL_0014: ldloc.0
  IL_0015: call 0x060011FA  // RuinaModStudio.Services.EditorExtensions::Hash
  IL_001A: ldloc.1
  IL_001B: ldc.i4.0
  IL_001C: ldnull
  IL_001D: newobj 0x06001253  // Installed::.ctor
  IL_0022: ret
.end

.method 0x060011FC RuinaModStudio.Services.EditorExtensions::Grants
.header 0x3013 3 0x110004b8
  IL_0000: call 0x060011F3  // RuinaModStudio.Services.EditorExtensions::get_Trust
  IL_0005: call 0x0A0002AC  // System.IO.File::Exists
  IL_000A: brtrue.s IL_0012
  IL_000C: newobj 0x0A0002A5  // ::.ctor
  IL_0011: ret
  IL_0012: call 0x060011F3  // RuinaModStudio.Services.EditorExtensions::get_Trust
  IL_0017: call 0x060011F9  // RuinaModStudio.Services.EditorExtensions::Read
  IL_001C: call 0x0A00045C  // ::op_Implicit
  IL_0021: ldsfld 0x0400133A  // RuinaModStudio.Services.EditorExtensions::Strict
  IL_0026: call 0x2B0005A3  // System.Text.Json.JsonSerializer::Deserialize
  IL_002B: dup
  IL_002C: brtrue.s IL_0034
  IL_002E: pop
  IL_002F: newobj 0x0A0002A5  // ::.ctor
  IL_0034: stloc.0
  IL_0035: ldloc.0
  IL_0036: callvirt 0x0A0003A6  // ::get_Count
  IL_003B: ldc.i4.s 64
  IL_003D: bgt.s IL_0066
  IL_003F: ldloc.0
  IL_0040: ldsfld 0x0400135D  // <>c::<>9__20_0
  IL_0045: dup
  IL_0046: brtrue.s IL_005F
  IL_0048: pop
  IL_0049: ldsfld 0x0400135A  // <>c::<>9
  IL_004E: ldftn 0x0600126D  // <>c::<Grants>b__20_0
  IL_0054: newobj 0x0A000367  // ::.ctor
  IL_0059: dup
  IL_005A: stsfld 0x0400135D  // <>c::<>9__20_0
  IL_005F: call 0x2B0000C6  // System.Linq.Enumerable::Any
  IL_0064: brfalse.s IL_0071
  IL_0066: ldstr 0x700225E2  // "插件授权记录无效，已拒绝加载。"
  IL_006B: newobj 0x0A0001F7  // System.IO.InvalidDataException::.ctor
  IL_0070: throw
  IL_0071: ldloc.0
  IL_0072: ret
.end

.method 0x060011FD RuinaModStudio.Services.EditorExtensions::Save
.header 0x3013 3 0x110004b9
  IL_0000: newobj 0x06001271  // <>c__DisplayClass21_0::.ctor
  IL_0005: stloc.0
  IL_0006: ldloc.0
  IL_0007: ldarg.0
  IL_0008: stfld 0x04001361  // <>c__DisplayClass21_0::map
  IL_000D: call 0x060011F3  // RuinaModStudio.Services.EditorExtensions::get_Trust
  IL_0012: ldloc.0
  IL_0013: ldftn 0x06001272  // <>c__DisplayClass21_0::<Save>b__0
  IL_0019: newobj 0x0A0002FE  // ::.ctor
  IL_001E: ldc.i4.1
  IL_001F: call 0x0600197C  // RuinaModStudio.Services.UserDataFile::Write
  IL_0024: ret
.end

.method 0x060011FE RuinaModStudio.Services.EditorExtensions::List
.header 0x301b 6 0x110004ba
  IL_0000: ldsfld 0x0400133B  // RuinaModStudio.Services.EditorExtensions::Sync
  IL_0005: stloc.0
  IL_0006: ldc.i4.0
  IL_0007: stloc.1
  IL_0008: ldloc.0
  IL_0009: ldloca.s 1
  IL_000B: call 0x0A000938  // System.Threading.Monitor::Enter
  IL_0010: call 0x060011F2  // RuinaModStudio.Services.EditorExtensions::get_Folder
  IL_0015: call 0x0A0000DD  // System.IO.Directory::Exists
  IL_001A: brtrue.s IL_0028
  IL_001C: call 0x2B0005A4  // System.Array::Empty
  IL_0021: stloc.s 4
  IL_0023: leave IL_01CF
  IL_0028: call 0x060011F2  // RuinaModStudio.Services.EditorExtensions::get_Folder
  IL_002D: call 0x06000D2C  // RuinaModStudio.Services.ModProjectService::RequireWritableDestination
  IL_0032: call 0x060011FC  // RuinaModStudio.Services.EditorExtensions::Grants
  IL_0037: stloc.2
  IL_0038: call 0x060011F2  // RuinaModStudio.Services.EditorExtensions::get_Folder
  IL_003D: ldstr 0x70022602  // "rms-*.rms-plugin"
  IL_0042: call 0x0A000726  // System.IO.Directory::EnumerateFiles
  IL_0047: ldsfld 0x0400135E  // <>c::<>9__22_0
  IL_004C: dup
  IL_004D: brtrue.s IL_0066
  IL_004F: pop
  IL_0050: ldsfld 0x0400135A  // <>c::<>9
  IL_0055: ldftn 0x0600126E  // <>c::<List>b__22_0
  IL_005B: newobj 0x0A0001F0  // ::.ctor
  IL_0060: dup
  IL_0061: stsfld 0x0400135E  // <>c::<>9__22_0
  IL_0066: call 0x2B00002F  // System.Linq.Enumerable::Select
  IL_006B: ldsfld 0x04001358  // <>O::<1>__ValidId
  IL_0070: dup
  IL_0071: brtrue.s IL_0086
  IL_0073: pop
  IL_0074: ldnull
  IL_0075: ldftn 0x060011F4  // RuinaModStudio.Services.EditorExtensions::ValidId
  IL_007B: newobj 0x0A0000B3  // ::.ctor
  IL_0080: dup
  IL_0081: stsfld 0x04001358  // <>O::<1>__ValidId
  IL_0086: call 0x2B000002  // System.Linq.Enumerable::Where
  IL_008B: ldc.i4.s 65
  IL_008D: call 0x2B000099  // System.Linq.Enumerable::Take
  IL_0092: call 0x0A0005BE  // System.StringComparer::get_Ordinal
  IL_0097: call 0x2B0001D7  // System.Linq.Enumerable::Order
  IL_009C: call 0x2B000003  // System.Linq.Enumerable::ToArray
  IL_00A1: dup
  IL_00A2: ldlen
  IL_00A3: conv.i4
  IL_00A4: ldc.i4.s 64
  IL_00A6: ble.s IL_00B3
  IL_00A8: ldstr 0x70022624  // "编辑器插件最多安装 64 个。"
  IL_00AD: newobj 0x0A0001F7  // System.IO.InvalidDataException::.ctor
  IL_00B2: throw
  IL_00B3: newobj 0x0A000B53  // ::.ctor
  IL_00B8: stloc.3
  IL_00B9: stloc.s 5
  IL_00BB: ldc.i4.0
  IL_00BC: stloc.s 6
  IL_00BE: br IL_01B0
  IL_00C3: ldloc.s 5
  IL_00C5: ldloc.s 6
  IL_00C7: ldelem.ref
  IL_00C8: stloc.s 7
  IL_00CA: ldloc.2
  IL_00CB: ldloc.s 7
  IL_00CD: call 0x2B00006D  // System.Collections.Generic.CollectionExtensions::GetValueOrDefault
  IL_00D2: stloc.s 8
  IL_00D4: ldarg.0
  IL_00D5: brfalse.s IL_00DE
  IL_00D7: ldloc.s 8
  IL_00D9: brfalse IL_01AA
  IL_00DE: nop
  IL_00DF: ldloc.s 7
  IL_00E1: call 0x060011F5  // RuinaModStudio.Services.EditorExtensions::Location
  IL_00E6: call 0x060011F9  // RuinaModStudio.Services.EditorExtensions::Read
  IL_00EB: dup
  IL_00EC: call 0x060011FA  // RuinaModStudio.Services.EditorExtensions::Hash
  IL_00F1: stloc.s 9
  IL_00F3: ldloc.s 8
  IL_00F5: brfalse.s IL_010D
  IL_00F7: ldloc.s 9
  IL_00F9: ldloc.s 8
  IL_00FB: call 0x0A0002BE  // System.String::op_Inequality
  IL_0100: brfalse.s IL_010D
  IL_0102: ldstr 0x70022644  // "文件已改变。先停用，再核对内容并重新授权。"
  IL_0107: newobj 0x0A0001F7  // System.IO.InvalidDataException::.ctor
  IL_010C: throw
  IL_010D: call 0x060011F8  // RuinaModStudio.Services.EditorExtensions::Parse
  IL_0112: stloc.s 10
  IL_0114: ldloc.s 10
  IL_0116: callvirt 0x06001231  // Package::get_Id
  IL_011B: ldloc.s 7
  IL_011D: call 0x0A0002BE  // System.String::op_Inequality
  IL_0122: brfalse.s IL_012F
  IL_0124: ldstr 0x70022670  // "插件与文件标识不一致。"
  IL_0129: newobj 0x0A0001F7  // System.IO.InvalidDataException::.ctor
  IL_012E: throw
  IL_012F: ldloc.3
  IL_0130: ldloc.s 7
  IL_0132: ldloc.s 9
  IL_0134: ldloc.s 10
  IL_0136: ldloc.s 8
  IL_0138: ldnull
  IL_0139: cgt.un
  IL_013B: ldnull
  IL_013C: newobj 0x06001253  // Installed::.ctor
  IL_0141: callvirt 0x0A000B54  // ::Add
  IL_0146: leave.s IL_01AA
  IL_0148: isinst 0x01000059  // System.Exception
  IL_014D: dup
  IL_014E: brtrue.s IL_0154
  IL_0150: pop
  IL_0151: ldc.i4.0
  IL_0152: br.s IL_0187
  IL_0154: stloc.s 11
  IL_0156: ldloc.s 11
  IL_0158: isinst 0x01000134  // System.IO.IOException
  IL_015D: brtrue.s IL_017A
  IL_015F: ldloc.s 11
  IL_0161: isinst 0x01000078  // System.IO.InvalidDataException
  IL_0166: brtrue.s IL_017A
  IL_0168: ldloc.s 11
  IL_016A: isinst 0x01000149  // System.UnauthorizedAccessException
  IL_016F: brtrue.s IL_017A
  IL_0171: ldloc.s 11
  IL_0173: isinst 0x010001CB  // System.Text.Json.JsonException
  IL_0178: brfalse.s IL_017F
  IL_017A: ldc.i4.1
  IL_017B: stloc.s 12
  IL_017D: br.s IL_0182
  IL_017F: ldc.i4.0
  IL_0180: stloc.s 12
  IL_0182: ldloc.s 12
  IL_0184: ldc.i4.0
  IL_0185: cgt.un
  IL_0187: endfilter
  IL_0189: pop
  IL_018A: ldarg.0
  IL_018B: brtrue.s IL_01A8
  IL_018D: ldloc.3
  IL_018E: ldloc.s 7
  IL_0190: ldstr 0x700012C1  // ""
  IL_0195: ldnull
  IL_0196: ldc.i4.0
  IL_0197: ldloc.s 11
  IL_0199: callvirt 0x0A0000E5  // System.Exception::get_Message
  IL_019E: newobj 0x06001253  // Installed::.ctor
  IL_01A3: callvirt 0x0A000B54  // ::Add
  IL_01A8: leave.s IL_01AA
  IL_01AA: ldloc.s 6
  IL_01AC: ldc.i4.1
  IL_01AD: add
  IL_01AE: stloc.s 6
  IL_01B0: ldloc.s 6
  IL_01B2: ldloc.s 5
  IL_01B4: ldlen
  IL_01B5: conv.i4
  IL_01B6: blt IL_00C3
  IL_01BB: ldloc.3
  IL_01BC: callvirt 0x0A000B55  // ::ToArray
  IL_01C1: stloc.s 4
  IL_01C3: leave.s IL_01CF
  IL_01C5: ldloc.1
  IL_01C6: brfalse.s IL_01CE
  IL_01C8: ldloc.0
  IL_01C9: call 0x0A00093A  // System.Threading.Monitor::Exit
  IL_01CE: endfinally
  IL_01CF: ldloc.s 4
  IL_01D1: ret
.eh.fat 1 223 105 393 33 328
.eh.fat 2 8 445 453 10 0
.end

.method 0x060011FF RuinaModStudio.Services.EditorExtensions::Active
.header 0x301b 3 0x110004bb
  IL_0000: ldarg.0
  IL_0001: brfalse.s IL_0016
  IL_0003: call 0x060000C0  // RuinaModStudio.Program::get_SafeMode
  IL_0008: brtrue.s IL_0016
  IL_000A: call 0x060011F3  // RuinaModStudio.Services.EditorExtensions::get_Trust
  IL_000F: call 0x0A0002AC  // System.IO.File::Exists
  IL_0014: brtrue.s IL_001C
  IL_0016: call 0x2B0005A5  // System.Array::Empty
  IL_001B: ret
  IL_001C: nop
  IL_001D: ldc.i4.1
  IL_001E: call 0x060011FE  // RuinaModStudio.Services.EditorExtensions::List
  IL_0023: ldsfld 0x0400135F  // <>c::<>9__23_0
  IL_0028: dup
  IL_0029: brtrue.s IL_0042
  IL_002B: pop
  IL_002C: ldsfld 0x0400135A  // <>c::<>9
  IL_0031: ldftn 0x0600126F  // <>c::<Active>b__23_0
  IL_0037: newobj 0x0A000B56  // ::.ctor
  IL_003C: dup
  IL_003D: stsfld 0x0400135F  // <>c::<>9__23_0
  IL_0042: call 0x2B0005A6  // System.Linq.Enumerable::Select
  IL_0047: call 0x2B0005A7  // System.Linq.Enumerable::ToArray
  IL_004C: stloc.0
  IL_004D: leave.s IL_0091
  IL_004F: isinst 0x01000059  // System.Exception
  IL_0054: dup
  IL_0055: brtrue.s IL_005B
  IL_0057: pop
  IL_0058: ldc.i4.0
  IL_0059: br.s IL_0086
  IL_005B: stloc.1
  IL_005C: ldloc.1
  IL_005D: isinst 0x01000134  // System.IO.IOException
  IL_0062: brtrue.s IL_007C
  IL_0064: ldloc.1
  IL_0065: isinst 0x01000078  // System.IO.InvalidDataException
  IL_006A: brtrue.s IL_007C
  IL_006C: ldloc.1
  IL_006D: isinst 0x01000149  // System.UnauthorizedAccessException
  IL_0072: brtrue.s IL_007C
  IL_0074: ldloc.1
  IL_0075: isinst 0x010001CB  // System.Text.Json.JsonException
  IL_007A: brfalse.s IL_0080
  IL_007C: ldc.i4.1
  IL_007D: stloc.2
  IL_007E: br.s IL_0082
  IL_0080: ldc.i4.0
  IL_0081: stloc.2
  IL_0082: ldloc.2
  IL_0083: ldc.i4.0
  IL_0084: cgt.un
  IL_0086: endfilter
  IL_0088: pop
  IL_0089: call 0x2B0005A5  // System.Array::Empty
  IL_008E: stloc.0
  IL_008F: leave.s IL_0091
  IL_0091: ldloc.0
  IL_0092: ret
.eh.small 1 29 50 136 9 79
.end

.method 0x06001200 RuinaModStudio.Services.EditorExtensions::RevokeAll
.header 0x301b 5 0x110004bc
  IL_0000: ldsfld 0x0400133B  // RuinaModStudio.Services.EditorExtensions::Sync
  IL_0005: stloc.0
  IL_0006: ldc.i4.0
  IL_0007: stloc.1
  IL_0008: ldloc.0
  IL_0009: ldloca.s 1
  IL_000B: call 0x0A000938  // System.Threading.Monitor::Enter
  IL_0010: call 0x060011F3  // RuinaModStudio.Services.EditorExtensions::get_Trust
  IL_0015: call 0x0A0002AC  // System.IO.File::Exists
  IL_001A: brfalse.s IL_0093
  IL_001C: call 0x060011F3  // RuinaModStudio.Services.EditorExtensions::get_Trust
  IL_0021: call 0x06000D2C  // RuinaModStudio.Services.ModProjectService::RequireWritableDestination
  IL_0026: call 0x06001978  // RuinaModStudio.Services.UserDataFile::get_StudioDirectory
  IL_002B: ldstr 0x70022688  // "Recovery"
  IL_0030: ldc.i4.s 12
  IL_0032: ldc.i4.1
  IL_0033: newobj 0x0A0000C7  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::.ctor
  IL_0038: stloc.2
  IL_0039: ldloca.s 2
  IL_003B: ldstr 0x7002269A  // "grants-"
  IL_0040: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_0045: ldloca.s 2
  IL_0047: call 0x0A0000FF  // System.Guid::NewGuid
  IL_004C: ldstr 0x700014BB  // "N"
  IL_0051: call 0x2B000010  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_0056: ldloca.s 2
  IL_0058: ldstr 0x7000D68E  // ".json"
  IL_005D: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_0062: ldloca.s 2
  IL_0064: call 0x0A0000CE  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::ToStringAndClear
  IL_0069: call 0x0A000474  // System.IO.Path::Combine
  IL_006E: ldsfld 0x04001360  // <>c::<>9__24_0
  IL_0073: dup
  IL_0074: brtrue.s IL_008D
  IL_0076: pop
  IL_0077: ldsfld 0x0400135A  // <>c::<>9
  IL_007C: ldftn 0x06001270  // <>c::<RevokeAll>b__24_0
  IL_0082: newobj 0x0A0002FE  // ::.ctor
  IL_0087: dup
  IL_0088: stsfld 0x04001360  // <>c::<>9__24_0
  IL_008D: ldc.i4.0
  IL_008E: call 0x0600197C  // RuinaModStudio.Services.UserDataFile::Write
  IL_0093: newobj 0x0A0002A5  // ::.ctor
  IL_0098: call 0x060011FD  // RuinaModStudio.Services.EditorExtensions::Save
  IL_009D: leave.s IL_00A9
  IL_009F: ldloc.1
  IL_00A0: brfalse.s IL_00A8
  IL_00A2: ldloc.0
  IL_00A3: call 0x0A00093A  // System.Threading.Monitor::Exit
  IL_00A8: endfinally
  IL_00A9: ret
.eh.small 2 8 151 159 10 0
.end

.method 0x06001201 RuinaModStudio.Services.EditorExtensions::Install
.header 0x301b 3 0x110004bd
  IL_0000: ldsfld 0x0400133B  // RuinaModStudio.Services.EditorExtensions::Sync
  IL_0005: stloc.0
  IL_0006: ldc.i4.0
  IL_0007: stloc.1
  IL_0008: ldloc.0
  IL_0009: ldloca.s 1
  IL_000B: call 0x0A000938  // System.Threading.Monitor::Enter
  IL_0010: newobj 0x06001273  // <>c__DisplayClass25_0::.ctor
  IL_0015: stloc.2
  IL_0016: ldloc.2
  IL_0017: ldarg.0
  IL_0018: call 0x060011F9  // RuinaModStudio.Services.EditorExtensions::Read
  IL_001D: stfld 0x04001363  // <>c__DisplayClass25_0::bytes
  IL_0022: ldloc.2
  IL_0023: ldloc.2
  IL_0024: ldfld 0x04001363  // <>c__DisplayClass25_0::bytes
  IL_0029: call 0x060011F8  // RuinaModStudio.Services.EditorExtensions::Parse
  IL_002E: stfld 0x04001362  // <>c__DisplayClass25_0::p
  IL_0033: ldloc.2
  IL_0034: ldfld 0x04001363  // <>c__DisplayClass25_0::bytes
  IL_0039: call 0x060011FA  // RuinaModStudio.Services.EditorExtensions::Hash
  IL_003E: ldarg.1
  IL_003F: call 0x0A0002BE  // System.String::op_Inequality
  IL_0044: brfalse.s IL_0051
  IL_0046: ldstr 0x700226AA  // "预览后安装包发生变化。"
  IL_004B: newobj 0x0A00031A  // System.IO.IOException::.ctor
  IL_0050: throw
  IL_0051: ldc.i4.0
  IL_0052: call 0x060011FE  // RuinaModStudio.Services.EditorExtensions::List
  IL_0057: stloc.3
  IL_0058: ldloc.3
  IL_0059: ldlen
  IL_005A: conv.i4
  IL_005B: ldc.i4.s 64
  IL_005D: bge.s IL_0073
  IL_005F: ldloc.3
  IL_0060: ldloc.2
  IL_0061: ldftn 0x06001274  // <>c__DisplayClass25_0::<Install>b__0
  IL_0067: newobj 0x0A000586  // ::.ctor
  IL_006C: call 0x2B0005A8  // System.Linq.Enumerable::Any
  IL_0071: brfalse.s IL_007E
  IL_0073: ldstr 0x700226C2  // "插件已存在或已达安装上限，请先移除旧副本。"
  IL_0078: newobj 0x0A00031A  // System.IO.IOException::.ctor
  IL_007D: throw
  IL_007E: call 0x060011FC  // RuinaModStudio.Services.EditorExtensions::Grants
  IL_0083: stloc.s 4
  IL_0085: ldloc.s 4
  IL_0087: ldloc.2
  IL_0088: ldfld 0x04001362  // <>c__DisplayClass25_0::p
  IL_008D: callvirt 0x06001231  // Package::get_Id
  IL_0092: callvirt 0x0A000B57  // ::Remove
  IL_0097: brfalse.s IL_00A0
  IL_0099: ldloc.s 4
  IL_009B: call 0x060011FD  // RuinaModStudio.Services.EditorExtensions::Save
  IL_00A0: ldloc.2
  IL_00A1: ldfld 0x04001362  // <>c__DisplayClass25_0::p
  IL_00A6: callvirt 0x06001231  // Package::get_Id
  IL_00AB: call 0x060011F5  // RuinaModStudio.Services.EditorExtensions::Location
  IL_00B0: ldloc.2
  IL_00B1: ldftn 0x06001275  // <>c__DisplayClass25_0::<Install>b__1
  IL_00B7: newobj 0x0A0002FE  // ::.ctor
  IL_00BC: ldc.i4.0
  IL_00BD: call 0x0600197C  // RuinaModStudio.Services.UserDataFile::Write
  IL_00C2: leave.s IL_00CE
  IL_00C4: ldloc.1
  IL_00C5: brfalse.s IL_00CD
  IL_00C7: ldloc.0
  IL_00C8: call 0x0A00093A  // System.Threading.Monitor::Exit
  IL_00CD: endfinally
  IL_00CE: ret
.eh.small 2 8 188 196 10 0
.end

.method 0x06001202 RuinaModStudio.Services.EditorExtensions::Change
.header 0x301b 3 0x110004be
  IL_0000: ldsfld 0x0400133B  // RuinaModStudio.Services.EditorExtensions::Sync
  IL_0005: stloc.0
  IL_0006: ldc.i4.0
  IL_0007: stloc.1
  IL_0008: ldloc.0
  IL_0009: ldloca.s 1
  IL_000B: call 0x0A000938  // System.Threading.Monitor::Enter
  IL_0010: ldarg.0
  IL_0011: callvirt 0x06001255  // Installed::get_Id
  IL_0016: call 0x060011F5  // RuinaModStudio.Services.EditorExtensions::Location
  IL_001B: stloc.2
  IL_001C: ldloc.2
  IL_001D: call 0x06000D2C  // RuinaModStudio.Services.ModProjectService::RequireWritableDestination
  IL_0022: call 0x060011FC  // RuinaModStudio.Services.EditorExtensions::Grants
  IL_0027: stloc.3
  IL_0028: ldarga.s 1
  IL_002A: call 0x0A00015D  // ::GetValueOrDefault
  IL_002F: brfalse.s IL_0094
  IL_0031: call 0x060000C0  // RuinaModStudio.Program::get_SafeMode
  IL_0036: brfalse.s IL_0043
  IL_0038: ldstr 0x700226EE  // "安全模式不能授权加载。"
  IL_003D: newobj 0x0A0002E9  // System.InvalidOperationException::.ctor
  IL_0042: throw
  IL_0043: ldloc.2
  IL_0044: call 0x060011FB  // RuinaModStudio.Services.EditorExtensions::Preview
  IL_0049: stloc.s 4
  IL_004B: ldloc.s 4
  IL_004D: callvirt 0x06001257  // Installed::get_Hash
  IL_0052: ldarg.0
  IL_0053: callvirt 0x06001257  // Installed::get_Hash
  IL_0058: call 0x0A0002BE  // System.String::op_Inequality
  IL_005D: brtrue.s IL_0073
  IL_005F: ldloc.s 4
  IL_0061: callvirt 0x06001255  // Installed::get_Id
  IL_0066: ldarg.0
  IL_0067: callvirt 0x06001255  // Installed::get_Id
  IL_006C: call 0x0A0002BE  // System.String::op_Inequality
  IL_0071: brfalse.s IL_007E
  IL_0073: ldstr 0x70022706  // "文件已更改，请重新检查。"
  IL_0078: newobj 0x0A00031A  // System.IO.IOException::.ctor
  IL_007D: throw
  IL_007E: ldloc.3
  IL_007F: ldloc.s 4
  IL_0081: callvirt 0x06001255  // Installed::get_Id
  IL_0086: ldloc.s 4
  IL_0088: callvirt 0x06001257  // Installed::get_Hash
  IL_008D: callvirt 0x0A000471  // ::set_Item
  IL_0092: br.s IL_00A1
  IL_0094: ldloc.3
  IL_0095: ldarg.0
  IL_0096: callvirt 0x06001255  // Installed::get_Id
  IL_009B: callvirt 0x0A000B57  // ::Remove
  IL_00A0: pop
  IL_00A1: ldloc.3
  IL_00A2: call 0x060011FD  // RuinaModStudio.Services.EditorExtensions::Save
  IL_00A7: ldarga.s 1
  IL_00A9: call 0x0A0002ED  // ::get_HasValue
  IL_00AE: brtrue.s IL_00EB
  IL_00B0: ldarg.0
  IL_00B1: callvirt 0x06001257  // Installed::get_Hash
  IL_00B6: ldstr 0x700012C1  // ""
  IL_00BB: call 0x0A000062  // System.String::op_Equality
  IL_00C0: brtrue.s IL_00DA
  IL_00C2: ldloc.2
  IL_00C3: call 0x060011F9  // RuinaModStudio.Services.EditorExtensions::Read
  IL_00C8: call 0x060011FA  // RuinaModStudio.Services.EditorExtensions::Hash
  IL_00CD: ldarg.0
  IL_00CE: callvirt 0x06001257  // Installed::get_Hash
  IL_00D3: call 0x0A0002BE  // System.String::op_Inequality
  IL_00D8: brfalse.s IL_00E5
  IL_00DA: ldstr 0x70022720  // "已撤销授权，异常文件请在插件目录手动核对。"
  IL_00DF: newobj 0x0A00031A  // System.IO.IOException::.ctor
  IL_00E4: throw
  IL_00E5: ldloc.2
  IL_00E6: call 0x0A00053D  // System.IO.File::Delete
  IL_00EB: leave.s IL_00F7
  IL_00ED: ldloc.1
  IL_00EE: brfalse.s IL_00F6
  IL_00F0: ldloc.0
  IL_00F1: call 0x0A00093A  // System.Threading.Monitor::Exit
  IL_00F6: endfinally
  IL_00F7: ret
.eh.small 2 8 229 237 10 0
.end

.method 0x06001203 RuinaModStudio.Services.EditorExtensions::Check
.header 0x2 8 0x0
  IL_0000: ldc.i4.s -2
  IL_0002: newobj 0x06001276  // <Check>d__27::.ctor
  IL_0007: dup
  IL_0008: ldarg.0
  IL_0009: stfld 0x0400136A  // <Check>d__27::<>3__project
  IL_000E: dup
  IL_000F: ldarg.1
  IL_0010: stfld 0x04001368  // <Check>d__27::<>3__packages
  IL_0015: ret
.end

.method 0x06001204 RuinaModStudio.Services.EditorExtensions::Dialogue
.header 0x3013 5 0x110004bf
  IL_0000: ldarg.0
  IL_0001: callvirt 0x06001239  // Package::get_Separator
  IL_0006: brfalse.s IL_0015
  IL_0008: ldarg.1
  IL_0009: callvirt 0x0A0000D0  // System.String::get_Length
  IL_000E: ldc.i4 65536
  IL_0013: ble.s IL_0020
  IL_0015: ldstr 0x7002274C  // "请使用有效的对白格式，最多 65536 个字符。"
  IL_001A: newobj 0x0A0001F7  // System.IO.InvalidDataException::.ctor
  IL_001F: throw
  IL_0020: ldarg.1
  IL_0021: ldstr 0x7000211F  // "\n"
  IL_0026: callvirt 0x0A000452  // System.String::ReplaceLineEndings
  IL_002B: ldc.i4.s 10
  IL_002D: ldc.i4.0
  IL_002E: callvirt 0x0A0001F6  // System.String::Split
  IL_0033: stloc.0
  IL_0034: newobj 0x0A00016A  // ::.ctor
  IL_0039: stloc.1
  IL_003A: ldc.i4.0
  IL_003B: stloc.2
  IL_003C: br IL_00DB
  IL_0041: ldloc.0
  IL_0042: ldloc.2
  IL_0043: ldelem.ref
  IL_0044: call 0x0A0000F8  // System.String::IsNullOrWhiteSpace
  IL_0049: brtrue IL_00D7
  IL_004E: ldloc.0
  IL_004F: ldloc.2
  IL_0050: ldelem.ref
  IL_0051: ldarg.0
  IL_0052: callvirt 0x06001239  // Package::get_Separator
  IL_0057: ldc.i4.2
  IL_0058: ldc.i4.2
  IL_0059: callvirt 0x0A000B58  // System.String::Split
  IL_005E: stloc.3
  IL_005F: ldloc.3
  IL_0060: ldlen
  IL_0061: conv.i4
  IL_0062: ldc.i4.2
  IL_0063: bne.un.s IL_0088
  IL_0065: ldloc.3
  IL_0066: ldsfld 0x04001359  // <>O::<2>__IsNullOrEmpty
  IL_006B: dup
  IL_006C: brtrue.s IL_0081
  IL_006E: pop
  IL_006F: ldnull
  IL_0070: ldftn 0x0A0002C5  // System.String::IsNullOrEmpty
  IL_0076: newobj 0x0A0000B3  // ::.ctor
  IL_007B: dup
  IL_007C: stsfld 0x04001359  // <>O::<2>__IsNullOrEmpty
  IL_0081: call 0x2B00002E  // System.Linq.Enumerable::Any
  IL_0086: brfalse.s IL_00C1
  IL_0088: ldloca.s 4
  IL_008A: ldc.i4.s 16
  IL_008C: ldc.i4.1
  IL_008D: call 0x0A0000C7  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::.ctor
  IL_0092: ldloca.s 4
  IL_0094: ldstr 0x700018F7  // "第 "
  IL_0099: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_009E: ldloca.s 4
  IL_00A0: ldloc.2
  IL_00A1: ldc.i4.1
  IL_00A2: add
  IL_00A3: call 0x2B000006  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_00A8: ldloca.s 4
  IL_00AA: ldstr 0x7002277E  // " 行缺少角色、分隔符或对白。"
  IL_00AF: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_00B4: ldloca.s 4
  IL_00B6: call 0x0A0000CE  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::ToStringAndClear
  IL_00BB: newobj 0x0A0001F7  // System.IO.InvalidDataException::.ctor
  IL_00C0: throw
  IL_00C1: ldloc.1
  IL_00C2: ldloc.3
  IL_00C3: ldc.i4.0
  IL_00C4: ldelem.ref
  IL_00C5: ldstr 0x7000E7AD  // "："
  IL_00CA: ldloc.3
  IL_00CB: ldc.i4.1
  IL_00CC: ldelem.ref
  IL_00CD: call 0x0A00016E  // System.String::Concat
  IL_00D2: callvirt 0x0A0001FA  // ::Add
  IL_00D7: ldloc.2
  IL_00D8: ldc.i4.1
  IL_00D9: add
  IL_00DA: stloc.2
  IL_00DB: ldloc.2
  IL_00DC: ldloc.0
  IL_00DD: ldlen
  IL_00DE: conv.i4
  IL_00DF: blt IL_0041
  IL_00E4: call 0x0A0000CC  // System.Environment::get_NewLine
  IL_00E9: ldloc.1
  IL_00EA: call 0x0A0001EE  // System.String::Join
  IL_00EF: ret
.end

.method 0x06001205 RuinaModStudio.Services.EditorExtensions::.cctor
.header 0x3013 4 0x0
  IL_0000: newobj 0x0A000A03  // System.Text.Json.JsonSerializerOptions::.ctor
  IL_0005: dup
  IL_0006: ldc.i4.8
  IL_0007: callvirt 0x0A000B59  // System.Text.Json.JsonSerializerOptions::set_MaxDepth
  IL_000C: dup
  IL_000D: ldc.i4.1
  IL_000E: callvirt 0x0A000B5A  // System.Text.Json.JsonSerializerOptions::set_UnmappedMemberHandling
  IL_0013: dup
  IL_0014: ldc.i4.1
  IL_0015: callvirt 0x0A0000FD  // System.Text.Json.JsonSerializerOptions::set_WriteIndented
  IL_001A: dup
  IL_001B: call 0x0A000B5B  // System.Text.Encodings.Web.JavaScriptEncoder::get_UnsafeRelaxedJsonEscaping
  IL_0020: callvirt 0x0A000B5C  // System.Text.Json.JsonSerializerOptions::set_Encoder
  IL_0025: stsfld 0x0400133A  // RuinaModStudio.Services.EditorExtensions::Strict
  IL_002A: newobj 0x0A000008  // System.Object::.ctor
  IL_002F: stsfld 0x0400133B  // RuinaModStudio.Services.EditorExtensions::Sync
  IL_0034: newobj 0x0A0002A5  // ::.ctor
  IL_0039: dup
  IL_003A: ldstr 0x700028DE  // "dashboard"
  IL_003F: ldstr 0x7002279C  // "Overview"
  IL_0044: callvirt 0x0A000471  // ::set_Item
  IL_0049: dup
  IL_004A: ldstr 0x700028F2  // "cards"
  IL_004F: ldstr 0x700227AE  // "Combat pages"
  IL_0054: callvirt 0x0A000471  // ::set_Item
  IL_0059: dup
  IL_005A: ldstr 0x70002966  // "keypages"
  IL_005F: ldstr 0x700227C8  // "Key pages"
  IL_0064: callvirt 0x0A000471  // ::set_Item
  IL_0069: dup
  IL_006A: ldstr 0x7000298A  // "receptions"
  IL_006F: ldstr 0x700227DC  // "Receptions"
  IL_0074: callvirt 0x0A000471  // ::set_Item
  IL_0079: dup
  IL_007A: ldstr 0x70002978  // "passives"
  IL_007F: ldstr 0x700033C6  // "Passives"
  IL_0084: callvirt 0x0A000471  // ::set_Item
  IL_0089: dup
  IL_008A: ldstr 0x700029C4  // "story"
  IL_008F: ldstr 0x7000539F  // "Story"
  IL_0094: callvirt 0x0A000471  // ::set_Item
  IL_0099: dup
  IL_009A: ldstr 0x70002A0C  // "settings"
  IL_009F: ldstr 0x700227F2  // "Settings"
  IL_00A4: callvirt 0x0A000471  // ::set_Item
  IL_00A9: dup
  IL_00AA: ldstr 0x700029AA  // "assets"
  IL_00AF: ldstr 0x70022804  // "Assets"
  IL_00B4: callvirt 0x0A000471  // ::set_Item
  IL_00B9: dup
  IL_00BA: ldstr 0x700029B8  // "rules"
  IL_00BF: ldstr 0x70022812  // "Effects"
  IL_00C4: callvirt 0x0A000471  // ::set_Item
  IL_00C9: dup
  IL_00CA: ldstr 0x700029D0  // "catalog"
  IL_00CF: ldstr 0x70022822  // "Database"
  IL_00D4: callvirt 0x0A000471  // ::set_Item
  IL_00D9: dup
  IL_00DA: ldstr 0x700029E0  // "check"
  IL_00DF: ldstr 0x70022834  // "Checks"
  IL_00E4: callvirt 0x0A000471  // ::set_Item
  IL_00E9: dup
  IL_00EA: ldstr 0x700029EC  // "publish"
  IL_00EF: ldstr 0x70022842  // "Export"
  IL_00F4: callvirt 0x0A000471  // ::set_Item
  IL_00F9: dup
  IL_00FA: ldstr 0x700029FC  // "library"
  IL_00FF: ldstr 0x70022850  // "Templates"
  IL_0104: callvirt 0x0A000471  // ::set_Item
  IL_0109: dup
  IL_010A: ldstr 0x700029A0  // "code"
  IL_010F: ldstr 0x70003BD8  // "C#"
  IL_0114: callvirt 0x0A000471  // ::set_Item
  IL_0119: dup
  IL_011A: ldstr 0x7000149B  // "xml"
  IL_011F: ldstr 0x70003BD0  // "XML"
  IL_0124: callvirt 0x0A000471  // ::set_Item
  IL_0129: dup
  IL_012A: ldstr 0x7000673F  // "Guide"
  IL_012F: ldstr 0x70022864  // "Help"
  IL_0134: callvirt 0x0A000471  // ::set_Item
  IL_0139: dup
  IL_013A: ldstr 0x7000674B  // "QuickJump"
  IL_013F: ldstr 0x7002286E  // "Jump"
  IL_0144: callvirt 0x0A000471  // ::set_Item
  IL_0149: dup
  IL_014A: ldstr 0x7000675F  // "ToolsV10"
  IL_014F: ldstr 0x70022878  // "Tools"
  IL_0154: callvirt 0x0A000471  // ::set_Item
  IL_0159: dup
  IL_015A: ldstr 0x70006771  // "SearchProject"
  IL_015F: ldstr 0x7000261A  // "Search"
  IL_0164: callvirt 0x0A000471  // ::set_Item
  IL_0169: dup
  IL_016A: ldstr 0x7000678D  // "TranslationTable"
  IL_016F: ldstr 0x70022884  // "Translate"
  IL_0174: callvirt 0x0A000471  // ::set_Item
  IL_0179: dup
  IL_017A: ldstr 0x700067AF  // "UndoProject"
  IL_017F: ldstr 0x70022898  // "Undo"
  IL_0184: callvirt 0x0A000471  // ::set_Item
  IL_0189: dup
  IL_018A: ldstr 0x700067C7  // "RedoProject"
  IL_018F: ldstr 0x700228A2  // "Redo"
  IL_0194: callvirt 0x0A000471  // ::set_Item
  IL_0199: dup
  IL_019A: ldstr 0x700067DF  // "ToolbarOpen"
  IL_019F: ldstr 0x700228AC  // "Open project"
  IL_01A4: callvirt 0x0A000471  // ::set_Item
  IL_01A9: dup
  IL_01AA: ldstr 0x700067F7  // "ToolbarNew"
  IL_01AF: ldstr 0x700228C6  // "New Mod"
  IL_01B4: callvirt 0x0A000471  // ::set_Item
  IL_01B9: dup
  IL_01BA: ldstr 0x70008097  // "StoryBoardButton"
  IL_01BF: ldstr 0x700228D6  // "Timeline"
  IL_01C4: callvirt 0x0A000471  // ::set_Item
  IL_01C9: dup
  IL_01CA: ldstr 0x700080B9  // "StoryCsvButton"
  IL_01CF: ldstr 0x700228E8  // "Dialogue CSV"
  IL_01D4: callvirt 0x0A000471  // ::set_Item
  IL_01D9: dup
  IL_01DA: ldstr 0x70008083  // "SceneEdit"
  IL_01DF: ldstr 0x70022902  // "Edit scene"
  IL_01E4: callvirt 0x0A000471  // ::set_Item
  IL_01E9: dup
  IL_01EA: ldstr 0x700080D7  // "ReplayStory"
  IL_01EF: ldstr 0x70022918  // "Play from here"
  IL_01F4: callvirt 0x0A000471  // ::set_Item
  IL_01F9: dup
  IL_01FA: ldstr 0x70008037  // "ImportScript"
  IL_01FF: ldstr 0x70022936  // "Import script"
  IL_0204: callvirt 0x0A000471  // ::set_Item
  IL_0209: dup
  IL_020A: ldstr 0x70007BBB  // "AssetDesk"
  IL_020F: ldstr 0x70022952  // "Manage assets"
  IL_0214: callvirt 0x0A000471  // ::set_Item
  IL_0219: dup
  IL_021A: ldstr 0x70007BCF  // "AudioBatch"
  IL_021F: ldstr 0x7002296E  // "Convert WAVs"
  IL_0224: callvirt 0x0A000471  // ::set_Item
  IL_0229: dup
  IL_022A: ldstr 0x70007C41  // "EditPicture"
  IL_022F: ldstr 0x70022988  // "Edit image"
  IL_0234: callvirt 0x0A000471  // ::set_Item
  IL_0239: dup
  IL_023A: ldstr 0x70007C6B  // "EditMotion"
  IL_023F: ldstr 0x7002299E  // "Edit motion"
  IL_0244: callvirt 0x0A000471  // ::set_Item
  IL_0249: dup
  IL_024A: ldstr 0x70007C59  // "EditWave"
  IL_024F: ldstr 0x700229B6  // "Edit WAV"
  IL_0254: callvirt 0x0A000471  // ::set_Item
  IL_0259: dup
  IL_025A: ldstr 0x70007477  // "MotionSounds"
  IL_025F: ldstr 0x700229C8  // "Motion sounds"
  IL_0264: callvirt 0x0A000471  // ::set_Item
  IL_0269: dup
  IL_026A: ldstr 0x70007423  // "KeypageLoadout"
  IL_026F: ldstr 0x700229E4  // "Page loadout"
  IL_0274: callvirt 0x0A000471  // ::set_Item
  IL_0279: dup
  IL_027A: ldstr 0x70007D05  // "RuleBuild"
  IL_027F: ldstr 0x700229FE  // "Build all rules"
  IL_0284: callvirt 0x0A000471  // ::set_Item
  IL_0289: dup
  IL_028A: ldstr 0x70007D5F  // "RuleBlueprint"
  IL_028F: ldstr 0x70022A1E  // "Node canvas"
  IL_0294: callvirt 0x0A000471  // ::set_Item
  IL_0299: dup
  IL_029A: ldstr 0x70007D7B  // "RuleStatuses"
  IL_029F: ldstr 0x70022A36  // "Statuses"
  IL_02A4: callvirt 0x0A000471  // ::set_Item
  IL_02A9: dup
  IL_02AA: ldstr 0x70007CDB  // "RuleExport"
  IL_02AF: ldstr 0x70022A48  // "Export template"
  IL_02B4: callvirt 0x0A000471  // ::set_Item
  IL_02B9: dup
  IL_02BA: ldstr 0x70007F37  // "RuleSimulate"
  IL_02BF: ldstr 0x70022A68  // "Simulate"
  IL_02C4: callvirt 0x0A000471  // ::set_Item
  IL_02C9: dup
  IL_02CA: ldstr 0x70007F51  // "RuleDebug"
  IL_02CF: ldstr 0x70022A7A  // "Step and batch"
  IL_02D4: callvirt 0x0A000471  // ::set_Item
  IL_02D9: dup
  IL_02DA: ldstr 0x700084E7  // "ReviewPackage"
  IL_02DF: ldstr 0x70022A98  // "Delivery checks"
  IL_02E4: callvirt 0x0A000471  // ::set_Item
  IL_02E9: dup
  IL_02EA: ldstr 0x70008503  // "LocalSurvey"
  IL_02EF: ldstr 0x70022AB8  // "Compare mods"
  IL_02F4: callvirt 0x0A000471  // ::set_Item
  IL_02F9: dup
  IL_02FA: ldstr 0x7000851B  // "ValidationNote"
  IL_02FF: ldstr 0x70022AD2  // "Test evidence"
  IL_0304: callvirt 0x0A000471  // ::set_Item
  IL_0309: dup
  IL_030A: ldstr 0x700085DF  // "ExportWorkshop"
  IL_030F: ldstr 0x70022AEE  // "Stage workshop files"
  IL_0314: callvirt 0x0A000471  // ::set_Item
  IL_0319: dup
  IL_031A: ldstr 0x70008637  // "ExportSets"
  IL_031F: ldstr 0x70022B18  // "Export options"
  IL_0324: callvirt 0x0A000471  // ::set_Item
  IL_0329: dup
  IL_032A: ldstr 0x7000864D  // "DeployLocal"
  IL_032F: ldstr 0x70022B36  // "Preview deployment"
  IL_0334: callvirt 0x0A000471  // ::set_Item
  IL_0339: dup
  IL_033A: ldstr 0x70008665  // "Withdraw"
  IL_033F: ldstr 0x70022B5C  // "Roll back deployment"
  IL_0344: callvirt 0x0A000471  // ::set_Item
  IL_0349: dup
  IL_034A: ldstr 0x70008677  // "TaskList"
  IL_034F: ldstr 0x70022B86  // "Local tasks"
  IL_0354: callvirt 0x0A000471  // ::set_Item
  IL_0359: dup
  IL_035A: ldstr 0x70008E47  // "PluginManager"
  IL_035F: ldstr 0x70022B9E  // "Plugins and languages"
  IL_0364: callvirt 0x0A000471  // ::set_Item
  IL_0369: dup
  IL_036A: ldstr 0x70008E63  // "RecoveryCenter"
  IL_036F: ldstr 0x70022688  // "Recovery"
  IL_0374: callvirt 0x0A000471  // ::set_Item
  IL_0379: stsfld 0x0400133D  // RuinaModStudio.Services.EditorExtensions::English
  IL_037E: ret
.end

.method 0x06001206 Node::.ctor
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x0400133E  // Node::<Name>k__BackingField
  IL_0007: ldarg.0
  IL_0008: ldarg.2
  IL_0009: stfld 0x0400133F  // Node::<Op>k__BackingField
  IL_000E: ldarg.0
  IL_000F: ldarg.3
  IL_0010: stfld 0x04001340  // Node::<Value>k__BackingField
  IL_0015: ldarg.0
  IL_0016: call 0x0A000008  // System.Object::.ctor
  IL_001B: ret
.end

.method 0x06001207 Node::get_EqualityContract
.header 0x2 8 0x0
  IL_0000: ldtoken 0x0200036C  // Node
  IL_0005: call 0x0A000083  // System.Type::GetTypeFromHandle
  IL_000A: ret
.end

.method 0x06001208 Node::get_Name
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x0400133E  // Node::<Name>k__BackingField
  IL_0006: ret
.end

.method 0x06001209 Node::set_Name
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x0400133E  // Node::<Name>k__BackingField
  IL_0007: ret
.end

.method 0x0600120A Node::get_Op
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x0400133F  // Node::<Op>k__BackingField
  IL_0006: ret
.end

.method 0x0600120B Node::set_Op
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x0400133F  // Node::<Op>k__BackingField
  IL_0007: ret
.end

.method 0x0600120C Node::get_Value
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04001340  // Node::<Value>k__BackingField
  IL_0006: ret
.end

.method 0x0600120D Node::set_Value
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x04001340  // Node::<Value>k__BackingField
  IL_0007: ret
.end

.method 0x0600120E Node::ToString
.header 0x3013 3 0x11000012
  IL_0000: ldloca.s 0
  IL_0002: ldc.i4.6
  IL_0003: ldc.i4.3
  IL_0004: call 0x0A0000C7  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::.ctor
  IL_0009: ldloca.s 0
  IL_000B: ldarg.0
  IL_000C: call 0x06001208  // Node::get_Name
  IL_0011: call 0x0A0000CB  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_0016: ldloca.s 0
  IL_0018: ldstr 0x700030B4  // "  ·  "
  IL_001D: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_0022: ldloca.s 0
  IL_0024: ldsfld 0x04001379  // RuinaModStudio.Services.FlowNode::Titles
  IL_0029: ldarg.0
  IL_002A: call 0x0600120A  // Node::get_Op
  IL_002F: ldelem.ref
  IL_0030: call 0x0A0000CB  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_0035: ldloca.s 0
  IL_0037: ldstr 0x70002476  // " "
  IL_003C: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_0041: ldloca.s 0
  IL_0043: ldarg.0
  IL_0044: call 0x0600120C  // Node::get_Value
  IL_0049: call 0x2B000006  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_004E: ldloca.s 0
  IL_0050: call 0x0A0000CE  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::ToStringAndClear
  IL_0055: ret
.end

.method 0x0600120F Node::Create
.header 0x3013 11 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x0600120A  // Node::get_Op
  IL_0006: ldarg.0
  IL_0007: call 0x0600120C  // Node::get_Value
  IL_000C: ldnull
  IL_000D: ldnull
  IL_000E: ldarg.0
  IL_000F: call 0x06001208  // Node::get_Name
  IL_0014: ldstr 0x700012C1  // ""
  IL_0019: ldstr 0x700012C1  // ""
  IL_001E: ldc.i4.0
  IL_001F: ldc.i4.0
  IL_0020: ldc.i4.m1
  IL_0021: ldc.i4.m1
  IL_0022: newobj 0x0600127F  // RuinaModStudio.Services.FlowNode::.ctor
  IL_0027: ret
.end

.method 0x06001210 Node::PrintMembers
.header 0x3013 2 0x11000020
  IL_0000: call 0x0A000177  // System.Runtime.CompilerServices.RuntimeHelpers::EnsureSufficientExecutionStack
  IL_0005: ldarg.1
  IL_0006: ldstr 0x7001F9E0  // "Name = "
  IL_000B: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0010: pop
  IL_0011: ldarg.1
  IL_0012: ldarg.0
  IL_0013: call 0x06001208  // Node::get_Name
  IL_0018: callvirt 0x0A000178  // System.Text.StringBuilder::Append
  IL_001D: pop
  IL_001E: ldarg.1
  IL_001F: ldstr 0x70022BCA  // ", Op = "
  IL_0024: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0029: pop
  IL_002A: ldarg.1
  IL_002B: ldarg.0
  IL_002C: call 0x0600120A  // Node::get_Op
  IL_0031: stloc.0
  IL_0032: ldloca.s 0
  IL_0034: constrained. 0x01000071  // System.Int32
  IL_003A: callvirt 0x0A00001C  // System.Object::ToString
  IL_003F: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0044: pop
  IL_0045: ldarg.1
  IL_0046: ldstr 0x70022BDA  // ", Value = "
  IL_004B: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0050: pop
  IL_0051: ldarg.1
  IL_0052: ldarg.0
  IL_0053: call 0x0600120C  // Node::get_Value
  IL_0058: stloc.0
  IL_0059: ldloca.s 0
  IL_005B: constrained. 0x01000071  // System.Int32
  IL_0061: callvirt 0x0A00001C  // System.Object::ToString
  IL_0066: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_006B: pop
  IL_006C: ldc.i4.1
  IL_006D: ret
.end

.method 0x06001211 Node::op_Inequality
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: call 0x06001212  // Node::op_Equality
  IL_0007: ldc.i4.0
  IL_0008: ceq
  IL_000A: ret
.end

.method 0x06001212 Node::op_Equality
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: beq.s IL_0011
  IL_0004: ldarg.0
  IL_0005: brfalse.s IL_000F
  IL_0007: ldarg.0
  IL_0008: ldarg.1
  IL_0009: callvirt 0x06001215  // Node::Equals
  IL_000E: ret
  IL_000F: ldc.i4.0
  IL_0010: ret
  IL_0011: ldc.i4.1
  IL_0012: ret
.end

.method 0x06001213 Node::GetHashCode
.header 0x3013 3 0x0
  IL_0000: call 0x0A000179  // ::get_Default
  IL_0005: ldarg.0
  IL_0006: call 0x06001207  // Node::get_EqualityContract
  IL_000B: callvirt 0x0A00017A  // ::GetHashCode
  IL_0010: ldc.i4 -1521134295
  IL_0015: mul
  IL_0016: call 0x0A00017B  // ::get_Default
  IL_001B: ldarg.0
  IL_001C: ldfld 0x0400133E  // Node::<Name>k__BackingField
  IL_0021: callvirt 0x0A00017C  // ::GetHashCode
  IL_0026: add
  IL_0027: ldc.i4 -1521134295
  IL_002C: mul
  IL_002D: call 0x0A0008B6  // ::get_Default
  IL_0032: ldarg.0
  IL_0033: ldfld 0x0400133F  // Node::<Op>k__BackingField
  IL_0038: callvirt 0x0A0008B7  // ::GetHashCode
  IL_003D: add
  IL_003E: ldc.i4 -1521134295
  IL_0043: mul
  IL_0044: call 0x0A0008B6  // ::get_Default
  IL_0049: ldarg.0
  IL_004A: ldfld 0x04001340  // Node::<Value>k__BackingField
  IL_004F: callvirt 0x0A0008B7  // ::GetHashCode
  IL_0054: add
  IL_0055: ret
.end

.method 0x06001214 Node::Equals
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: isinst 0x0200036C  // Node
  IL_0007: call 0x06001215  // Node::Equals
  IL_000C: ret
.end

.method 0x06001215 Node::Equals
.header 0x3013 3 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: beq.s IL_0063
  IL_0004: ldarg.1
  IL_0005: brfalse.s IL_0061
  IL_0007: ldarg.0
  IL_0008: call 0x06001207  // Node::get_EqualityContract
  IL_000D: ldarg.1
  IL_000E: callvirt 0x06001207  // Node::get_EqualityContract
  IL_0013: call 0x0A00017F  // System.Type::op_Equality
  IL_0018: brfalse.s IL_0061
  IL_001A: call 0x0A00017B  // ::get_Default
  IL_001F: ldarg.0
  IL_0020: ldfld 0x0400133E  // Node::<Name>k__BackingField
  IL_0025: ldarg.1
  IL_0026: ldfld 0x0400133E  // Node::<Name>k__BackingField
  IL_002B: callvirt 0x0A000180  // ::Equals
  IL_0030: brfalse.s IL_0061
  IL_0032: call 0x0A0008B6  // ::get_Default
  IL_0037: ldarg.0
  IL_0038: ldfld 0x0400133F  // Node::<Op>k__BackingField
  IL_003D: ldarg.1
  IL_003E: ldfld 0x0400133F  // Node::<Op>k__BackingField
  IL_0043: callvirt 0x0A0008BB  // ::Equals
  IL_0048: brfalse.s IL_0061
  IL_004A: call 0x0A0008B6  // ::get_Default
  IL_004F: ldarg.0
  IL_0050: ldfld 0x04001340  // Node::<Value>k__BackingField
  IL_0055: ldarg.1
  IL_0056: ldfld 0x04001340  // Node::<Value>k__BackingField
  IL_005B: callvirt 0x0A0008BB  // ::Equals
  IL_0060: ret
  IL_0061: ldc.i4.0
  IL_0062: ret
  IL_0063: ldc.i4.1
  IL_0064: ret
.end

.method 0x06001216 Node::<Clone>$
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: newobj 0x06001217  // Node::.ctor
  IL_0006: ret
.end

.method 0x06001217 Node::.ctor
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x0A000008  // System.Object::.ctor
  IL_0006: ldarg.0
  IL_0007: ldarg.1
  IL_0008: ldfld 0x0400133E  // Node::<Name>k__BackingField
  IL_000D: stfld 0x0400133E  // Node::<Name>k__BackingField
  IL_0012: ldarg.0
  IL_0013: ldarg.1
  IL_0014: ldfld 0x0400133F  // Node::<Op>k__BackingField
  IL_0019: stfld 0x0400133F  // Node::<Op>k__BackingField
  IL_001E: ldarg.0
  IL_001F: ldarg.1
  IL_0020: ldfld 0x04001340  // Node::<Value>k__BackingField
  IL_0025: stfld 0x04001340  // Node::<Value>k__BackingField
  IL_002A: ret
.end

.method 0x06001218 Node::Deconstruct
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: ldarg.0
  IL_0002: call 0x06001208  // Node::get_Name
  IL_0007: stind.ref
  IL_0008: ldarg.2
  IL_0009: ldarg.0
  IL_000A: call 0x0600120A  // Node::get_Op
  IL_000F: stind.i4
  IL_0010: ldarg.3
  IL_0011: ldarg.0
  IL_0012: call 0x0600120C  // Node::get_Value
  IL_0017: stind.i4
  IL_0018: ret
.end

.method 0x06001219 Image::.ctor
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x04001341  // Image::<Width>k__BackingField
  IL_0007: ldarg.0
  IL_0008: ldarg.2
  IL_0009: stfld 0x04001342  // Image::<Height>k__BackingField
  IL_000E: ldarg.0
  IL_000F: ldarg.3
  IL_0010: stfld 0x04001343  // Image::<Brightness>k__BackingField
  IL_0015: ldarg.0
  IL_0016: call 0x0A000008  // System.Object::.ctor
  IL_001B: ret
.end

.method 0x0600121A Image::get_EqualityContract
.header 0x2 8 0x0
  IL_0000: ldtoken 0x0200036D  // Image
  IL_0005: call 0x0A000083  // System.Type::GetTypeFromHandle
  IL_000A: ret
.end

.method 0x0600121B Image::get_Width
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04001341  // Image::<Width>k__BackingField
  IL_0006: ret
.end

.method 0x0600121C Image::set_Width
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x04001341  // Image::<Width>k__BackingField
  IL_0007: ret
.end

.method 0x0600121D Image::get_Height
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04001342  // Image::<Height>k__BackingField
  IL_0006: ret
.end

.method 0x0600121E Image::set_Height
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x04001342  // Image::<Height>k__BackingField
  IL_0007: ret
.end

.method 0x0600121F Image::get_Brightness
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04001343  // Image::<Brightness>k__BackingField
  IL_0006: ret
.end

.method 0x06001220 Image::set_Brightness
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x04001343  // Image::<Brightness>k__BackingField
  IL_0007: ret
.end

.method 0x06001221 Image::ToString
.header 0x3013 2 0x1100001c
  IL_0000: newobj 0x0A000174  // System.Text.StringBuilder::.ctor
  IL_0005: stloc.0
  IL_0006: ldloc.0
  IL_0007: ldstr 0x70022BF0  // "Image"
  IL_000C: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0011: pop
  IL_0012: ldloc.0
  IL_0013: ldstr 0x7000189D  // " { "
  IL_0018: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_001D: pop
  IL_001E: ldarg.0
  IL_001F: ldloc.0
  IL_0020: call 0x06001222  // Image::PrintMembers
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

.method 0x06001222 Image::PrintMembers
.header 0x3013 2 0x11000020
  IL_0000: call 0x0A000177  // System.Runtime.CompilerServices.RuntimeHelpers::EnsureSufficientExecutionStack
  IL_0005: ldarg.1
  IL_0006: ldstr 0x70022BFC  // "Width = "
  IL_000B: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0010: pop
  IL_0011: ldarg.1
  IL_0012: ldarg.0
  IL_0013: call 0x0600121B  // Image::get_Width
  IL_0018: stloc.0
  IL_0019: ldloca.s 0
  IL_001B: constrained. 0x01000071  // System.Int32
  IL_0021: callvirt 0x0A00001C  // System.Object::ToString
  IL_0026: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_002B: pop
  IL_002C: ldarg.1
  IL_002D: ldstr 0x70022C0E  // ", Height = "
  IL_0032: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0037: pop
  IL_0038: ldarg.1
  IL_0039: ldarg.0
  IL_003A: call 0x0600121D  // Image::get_Height
  IL_003F: stloc.0
  IL_0040: ldloca.s 0
  IL_0042: constrained. 0x01000071  // System.Int32
  IL_0048: callvirt 0x0A00001C  // System.Object::ToString
  IL_004D: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0052: pop
  IL_0053: ldarg.1
  IL_0054: ldstr 0x70022C26  // ", Brightness = "
  IL_0059: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_005E: pop
  IL_005F: ldarg.1
  IL_0060: ldarg.0
  IL_0061: call 0x0600121F  // Image::get_Brightness
  IL_0066: stloc.0
  IL_0067: ldloca.s 0
  IL_0069: constrained. 0x01000071  // System.Int32
  IL_006F: callvirt 0x0A00001C  // System.Object::ToString
  IL_0074: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0079: pop
  IL_007A: ldc.i4.1
  IL_007B: ret
.end

.method 0x06001223 Image::op_Inequality
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: call 0x06001224  // Image::op_Equality
  IL_0007: ldc.i4.0
  IL_0008: ceq
  IL_000A: ret
.end

.method 0x06001224 Image::op_Equality
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: beq.s IL_0011
  IL_0004: ldarg.0
  IL_0005: brfalse.s IL_000F
  IL_0007: ldarg.0
  IL_0008: ldarg.1
  IL_0009: callvirt 0x06001227  // Image::Equals
  IL_000E: ret
  IL_000F: ldc.i4.0
  IL_0010: ret
  IL_0011: ldc.i4.1
  IL_0012: ret
.end

.method 0x06001225 Image::GetHashCode
.header 0x3013 3 0x0
  IL_0000: call 0x0A000179  // ::get_Default
  IL_0005: ldarg.0
  IL_0006: call 0x0600121A  // Image::get_EqualityContract
  IL_000B: callvirt 0x0A00017A  // ::GetHashCode
  IL_0010: ldc.i4 -1521134295
  IL_0015: mul
  IL_0016: call 0x0A0008B6  // ::get_Default
  IL_001B: ldarg.0
  IL_001C: ldfld 0x04001341  // Image::<Width>k__BackingField
  IL_0021: callvirt 0x0A0008B7  // ::GetHashCode
  IL_0026: add
  IL_0027: ldc.i4 -1521134295
  IL_002C: mul
  IL_002D: call 0x0A0008B6  // ::get_Default
  IL_0032: ldarg.0
  IL_0033: ldfld 0x04001342  // Image::<Height>k__BackingField
  IL_0038: callvirt 0x0A0008B7  // ::GetHashCode
  IL_003D: add
  IL_003E: ldc.i4 -1521134295
  IL_0043: mul
  IL_0044: call 0x0A0008B6  // ::get_Default
  IL_0049: ldarg.0
  IL_004A: ldfld 0x04001343  // Image::<Brightness>k__BackingField
  IL_004F: callvirt 0x0A0008B7  // ::GetHashCode
  IL_0054: add
  IL_0055: ret
.end

.method 0x06001226 Image::Equals
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: isinst 0x0200036D  // Image
  IL_0007: call 0x06001227  // Image::Equals
  IL_000C: ret
.end

.method 0x06001227 Image::Equals
.header 0x3013 3 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: beq.s IL_0063
  IL_0004: ldarg.1
  IL_0005: brfalse.s IL_0061
  IL_0007: ldarg.0
  IL_0008: call 0x0600121A  // Image::get_EqualityContract
  IL_000D: ldarg.1
  IL_000E: callvirt 0x0600121A  // Image::get_EqualityContract
  IL_0013: call 0x0A00017F  // System.Type::op_Equality
  IL_0018: brfalse.s IL_0061
  IL_001A: call 0x0A0008B6  // ::get_Default
  IL_001F: ldarg.0
  IL_0020: ldfld 0x04001341  // Image::<Width>k__BackingField
  IL_0025: ldarg.1
  IL_0026: ldfld 0x04001341  // Image::<Width>k__BackingField
  IL_002B: callvirt 0x0A0008BB  // ::Equals
  IL_0030: brfalse.s IL_0061
  IL_0032: call 0x0A0008B6  // ::get_Default
  IL_0037: ldarg.0
  IL_0038: ldfld 0x04001342  // Image::<Height>k__BackingField
  IL_003D: ldarg.1
  IL_003E: ldfld 0x04001342  // Image::<Height>k__BackingField
  IL_0043: callvirt 0x0A0008BB  // ::Equals
  IL_0048: brfalse.s IL_0061
  IL_004A: call 0x0A0008B6  // ::get_Default
  IL_004F: ldarg.0
  IL_0050: ldfld 0x04001343  // Image::<Brightness>k__BackingField
  IL_0055: ldarg.1
  IL_0056: ldfld 0x04001343  // Image::<Brightness>k__BackingField
  IL_005B: callvirt 0x0A0008BB  // ::Equals
  IL_0060: ret
  IL_0061: ldc.i4.0
  IL_0062: ret
  IL_0063: ldc.i4.1
  IL_0064: ret
.end

.method 0x06001228 Image::<Clone>$
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: newobj 0x06001229  // Image::.ctor
  IL_0006: ret
.end

.method 0x06001229 Image::.ctor
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x0A000008  // System.Object::.ctor
  IL_0006: ldarg.0
  IL_0007: ldarg.1
  IL_0008: ldfld 0x04001341  // Image::<Width>k__BackingField
  IL_000D: stfld 0x04001341  // Image::<Width>k__BackingField
  IL_0012: ldarg.0
  IL_0013: ldarg.1
  IL_0014: ldfld 0x04001342  // Image::<Height>k__BackingField
  IL_0019: stfld 0x04001342  // Image::<Height>k__BackingField
  IL_001E: ldarg.0
  IL_001F: ldarg.1
  IL_0020: ldfld 0x04001343  // Image::<Brightness>k__BackingField
  IL_0025: stfld 0x04001343  // Image::<Brightness>k__BackingField
  IL_002A: ret
.end

.method 0x0600122A Image::Deconstruct
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: ldarg.0
  IL_0002: call 0x0600121B  // Image::get_Width
  IL_0007: stind.i4
  IL_0008: ldarg.2
  IL_0009: ldarg.0
  IL_000A: call 0x0600121D  // Image::get_Height
  IL_000F: stind.i4
  IL_0010: ldarg.3
  IL_0011: ldarg.0
  IL_0012: call 0x0600121F  // Image::get_Brightness
  IL_0017: stind.i4
  IL_0018: ret
.end

.method 0x0600122B Package::.ctor
.header 0x3013 2 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x04001344  // Package::<Product>k__BackingField
  IL_0007: ldarg.0
  IL_0008: ldarg.2
  IL_0009: stfld 0x04001345  // Package::<Format>k__BackingField
  IL_000E: ldarg.0
  IL_000F: ldarg.3
  IL_0010: stfld 0x04001346  // Package::<Id>k__BackingField
  IL_0015: ldarg.0
  IL_0016: ldarg.s 4
  IL_0018: stfld 0x04001347  // Package::<Title>k__BackingField
  IL_001D: ldarg.0
  IL_001E: ldarg.s 5
  IL_0020: stfld 0x04001348  // Package::<Panel>k__BackingField
  IL_0025: ldarg.0
  IL_0026: ldarg.s 6
  IL_0028: stfld 0x04001349  // Package::<Nodes>k__BackingField
  IL_002D: ldarg.0
  IL_002E: ldarg.s 7
  IL_0030: stfld 0x0400134A  // Package::<Separator>k__BackingField
  IL_0035: ldarg.0
  IL_0036: ldarg.s 8
  IL_0038: stfld 0x0400134B  // Package::<MinimumCards>k__BackingField
  IL_003D: ldarg.0
  IL_003E: ldarg.s 9
  IL_0040: stfld 0x0400134C  // Package::<FrameworkDll>k__BackingField
  IL_0045: ldarg.0
  IL_0046: ldarg.s 10
  IL_0048: stfld 0x0400134D  // Package::<Picture>k__BackingField
  IL_004D: ldarg.0
  IL_004E: ldarg.s 11
  IL_0050: stfld 0x0400134E  // Package::<Accent>k__BackingField
  IL_0055: ldarg.0
  IL_0056: ldarg.s 12
  IL_0058: stfld 0x0400134F  // Package::<Language>k__BackingField
  IL_005D: ldarg.0
  IL_005E: call 0x0A000008  // System.Object::.ctor
  IL_0063: ret
.end

.method 0x0600122C Package::get_EqualityContract
.header 0x2 8 0x0
  IL_0000: ldtoken 0x0200036E  // Package
  IL_0005: call 0x0A000083  // System.Type::GetTypeFromHandle
  IL_000A: ret
.end

.method 0x0600122D Package::get_Product
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04001344  // Package::<Product>k__BackingField
  IL_0006: ret
.end

.method 0x0600122E Package::set_Product
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x04001344  // Package::<Product>k__BackingField
  IL_0007: ret
.end

.method 0x0600122F Package::get_Format
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04001345  // Package::<Format>k__BackingField
  IL_0006: ret
.end

.method 0x06001230 Package::set_Format
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x04001345  // Package::<Format>k__BackingField
  IL_0007: ret
.end

.method 0x06001231 Package::get_Id
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04001346  // Package::<Id>k__BackingField
  IL_0006: ret
.end

.method 0x06001232 Package::set_Id
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x04001346  // Package::<Id>k__BackingField
  IL_0007: ret
.end

.method 0x06001233 Package::get_Title
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04001347  // Package::<Title>k__BackingField
  IL_0006: ret
.end

.method 0x06001234 Package::set_Title
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x04001347  // Package::<Title>k__BackingField
  IL_0007: ret
.end

.method 0x06001235 Package::get_Panel
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04001348  // Package::<Panel>k__BackingField
  IL_0006: ret
.end

.method 0x06001236 Package::set_Panel
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x04001348  // Package::<Panel>k__BackingField
  IL_0007: ret
.end

.method 0x06001237 Package::get_Nodes
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04001349  // Package::<Nodes>k__BackingField
  IL_0006: ret
.end

.method 0x06001238 Package::set_Nodes
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x04001349  // Package::<Nodes>k__BackingField
  IL_0007: ret
.end

.method 0x06001239 Package::get_Separator
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x0400134A  // Package::<Separator>k__BackingField
  IL_0006: ret
.end

.method 0x0600123A Package::set_Separator
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x0400134A  // Package::<Separator>k__BackingField
  IL_0007: ret
.end

.method 0x0600123B Package::get_MinimumCards
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x0400134B  // Package::<MinimumCards>k__BackingField
  IL_0006: ret
.end

.method 0x0600123C Package::set_MinimumCards
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x0400134B  // Package::<MinimumCards>k__BackingField
  IL_0007: ret
.end

.method 0x0600123D Package::get_FrameworkDll
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x0400134C  // Package::<FrameworkDll>k__BackingField
  IL_0006: ret
.end

.method 0x0600123E Package::set_FrameworkDll
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x0400134C  // Package::<FrameworkDll>k__BackingField
  IL_0007: ret
.end

.method 0x0600123F Package::get_Picture
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x0400134D  // Package::<Picture>k__BackingField
  IL_0006: ret
.end

.method 0x06001240 Package::set_Picture
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x0400134D  // Package::<Picture>k__BackingField
  IL_0007: ret
.end

.method 0x06001241 Package::get_Accent
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x0400134E  // Package::<Accent>k__BackingField
  IL_0006: ret
.end

.method 0x06001242 Package::set_Accent
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x0400134E  // Package::<Accent>k__BackingField
  IL_0007: ret
.end

.method 0x06001243 Package::get_Language
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x0400134F  // Package::<Language>k__BackingField
  IL_0006: ret
.end

.method 0x06001244 Package::set_Language
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x0400134F  // Package::<Language>k__BackingField
  IL_0007: ret
.end

.method 0x06001245 Package::get_Summary
.header 0x3013 7 0x110004c0
  IL_0000: ldstr 0x700027EC  // "、"
  IL_0005: ldc.i4.8
  IL_0006: newarr 0x01000006  // System.String
  IL_000B: dup
  IL_000C: ldc.i4.0
  IL_000D: ldarg.0
  IL_000E: call 0x06001235  // Package::get_Panel
  IL_0013: brtrue.s IL_0018
  IL_0015: ldnull
  IL_0016: br.s IL_001D
  IL_0018: ldstr 0x70022C46  // "说明面板"
  IL_001D: stelem.ref
  IL_001E: dup
  IL_001F: ldc.i4.1
  IL_0020: ldarg.0
  IL_0021: call 0x06001237  // Package::get_Nodes
  IL_0026: brtrue.s IL_002B
  IL_0028: ldnull
  IL_0029: br.s IL_0056
  IL_002B: ldloca.s 0
  IL_002D: ldc.i4.6
  IL_002E: ldc.i4.1
  IL_002F: call 0x0A0000C7  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::.ctor
  IL_0034: ldloca.s 0
  IL_0036: ldarg.0
  IL_0037: call 0x06001237  // Package::get_Nodes
  IL_003C: ldlen
  IL_003D: conv.i4
  IL_003E: call 0x2B000006  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_0043: ldloca.s 0
  IL_0045: ldstr 0x70022C50  // " 个节点预设"
  IL_004A: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_004F: ldloca.s 0
  IL_0051: call 0x0A0000CE  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::ToStringAndClear
  IL_0056: stelem.ref
  IL_0057: dup
  IL_0058: ldc.i4.2
  IL_0059: ldarg.0
  IL_005A: call 0x06001239  // Package::get_Separator
  IL_005F: brtrue.s IL_0064
  IL_0061: ldnull
  IL_0062: br.s IL_0069
  IL_0064: ldstr 0x70022C5E  // "对白格式"
  IL_0069: stelem.ref
  IL_006A: dup
  IL_006B: ldc.i4.3
  IL_006C: ldarg.0
  IL_006D: call 0x0600123B  // Package::get_MinimumCards
  IL_0072: stloc.1
  IL_0073: ldloca.s 1
  IL_0075: call 0x0A0001D8  // ::get_HasValue
  IL_007A: brtrue.s IL_007F
  IL_007C: ldnull
  IL_007D: br.s IL_0084
  IL_007F: ldstr 0x70022C68  // "书页数量检查"
  IL_0084: stelem.ref
  IL_0085: dup
  IL_0086: ldc.i4.4
  IL_0087: ldarg.0
  IL_0088: call 0x0600123D  // Package::get_FrameworkDll
  IL_008D: brtrue.s IL_0092
  IL_008F: ldnull
  IL_0090: br.s IL_0097
  IL_0092: ldstr 0x70022C76  // "框架依赖检查"
  IL_0097: stelem.ref
  IL_0098: dup
  IL_0099: ldc.i4.5
  IL_009A: ldarg.0
  IL_009B: call 0x0600123F  // Package::get_Picture
  IL_00A0: ldnull
  IL_00A1: call 0x06001223  // Image::op_Inequality
  IL_00A6: brtrue.s IL_00AB
  IL_00A8: ldnull
  IL_00A9: br.s IL_00B0
  IL_00AB: ldstr 0x70022C84  // "图片工具"
  IL_00B0: stelem.ref
  IL_00B1: dup
  IL_00B2: ldc.i4.6
  IL_00B3: ldarg.0
  IL_00B4: call 0x06001241  // Package::get_Accent
  IL_00B9: brtrue.s IL_00BE
  IL_00BB: ldnull
  IL_00BC: br.s IL_00C3
  IL_00BE: ldstr 0x70022C8E  // "主题强调色"
  IL_00C3: stelem.ref
  IL_00C4: dup
  IL_00C5: ldc.i4.7
  IL_00C6: ldarg.0
  IL_00C7: call 0x06001243  // Package::get_Language
  IL_00CC: brtrue.s IL_00D1
  IL_00CE: ldnull
  IL_00CF: br.s IL_00FF
  IL_00D1: ldloca.s 2
  IL_00D3: ldc.i4.6
  IL_00D4: ldc.i4.1
  IL_00D5: call 0x0A0000C7  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::.ctor
  IL_00DA: ldloca.s 2
  IL_00DC: ldarg.0
  IL_00DD: call 0x06001243  // Package::get_Language
  IL_00E2: callvirt 0x0A0003A6  // ::get_Count
  IL_00E7: call 0x2B000006  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_00EC: ldloca.s 2
  IL_00EE: ldstr 0x70022C9A  // " 个界面标签"
  IL_00F3: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_00F8: ldloca.s 2
  IL_00FA: call 0x0A0000CE  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::ToStringAndClear
  IL_00FF: stelem.ref
  IL_0100: ldsfld 0x04001351  // <>c::<>9__52_0
  IL_0105: dup
  IL_0106: brtrue.s IL_011F
  IL_0108: pop
  IL_0109: ldsfld 0x04001350  // <>c::<>9
  IL_010E: ldftn 0x06001252  // <>c::<get_Summary>b__52_0
  IL_0114: newobj 0x0A0000B3  // ::.ctor
  IL_0119: dup
  IL_011A: stsfld 0x04001351  // <>c::<>9__52_0
  IL_011F: call 0x2B000002  // System.Linq.Enumerable::Where
  IL_0124: call 0x0A0001EE  // System.String::Join
  IL_0129: ret
.end

.method 0x06001246 Package::ToString
.header 0x3013 2 0x1100001c
  IL_0000: newobj 0x0A000174  // System.Text.StringBuilder::.ctor
  IL_0005: stloc.0
  IL_0006: ldloc.0
  IL_0007: ldstr 0x70022CA8  // "Package"
  IL_000C: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0011: pop
  IL_0012: ldloc.0
  IL_0013: ldstr 0x7000189D  // " { "
  IL_0018: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_001D: pop
  IL_001E: ldarg.0
  IL_001F: ldloc.0
  IL_0020: call 0x06001247  // Package::PrintMembers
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

.method 0x06001247 Package::PrintMembers
.header 0x3013 2 0x110001d2
  IL_0000: call 0x0A000177  // System.Runtime.CompilerServices.RuntimeHelpers::EnsureSufficientExecutionStack
  IL_0005: ldarg.1
  IL_0006: ldstr 0x70022CB8  // "Product = "
  IL_000B: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0010: pop
  IL_0011: ldarg.1
  IL_0012: ldarg.0
  IL_0013: call 0x0600122D  // Package::get_Product
  IL_0018: callvirt 0x0A000178  // System.Text.StringBuilder::Append
  IL_001D: pop
  IL_001E: ldarg.1
  IL_001F: ldstr 0x70022CCE  // ", Format = "
  IL_0024: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0029: pop
  IL_002A: ldarg.1
  IL_002B: ldarg.0
  IL_002C: call 0x0600122F  // Package::get_Format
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
  IL_0053: call 0x06001231  // Package::get_Id
  IL_0058: callvirt 0x0A000178  // System.Text.StringBuilder::Append
  IL_005D: pop
  IL_005E: ldarg.1
  IL_005F: ldstr 0x70022CE6  // ", Title = "
  IL_0064: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0069: pop
  IL_006A: ldarg.1
  IL_006B: ldarg.0
  IL_006C: call 0x06001233  // Package::get_Title
  IL_0071: callvirt 0x0A000178  // System.Text.StringBuilder::Append
  IL_0076: pop
  IL_0077: ldarg.1
  IL_0078: ldstr 0x70022CFC  // ", Panel = "
  IL_007D: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0082: pop
  IL_0083: ldarg.1
  IL_0084: ldarg.0
  IL_0085: call 0x06001235  // Package::get_Panel
  IL_008A: callvirt 0x0A000178  // System.Text.StringBuilder::Append
  IL_008F: pop
  IL_0090: ldarg.1
  IL_0091: ldstr 0x70022D12  // ", Nodes = "
  IL_0096: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_009B: pop
  IL_009C: ldarg.1
  IL_009D: ldarg.0
  IL_009E: call 0x06001237  // Package::get_Nodes
  IL_00A3: callvirt 0x0A000178  // System.Text.StringBuilder::Append
  IL_00A8: pop
  IL_00A9: ldarg.1
  IL_00AA: ldstr 0x70022D28  // ", Separator = "
  IL_00AF: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_00B4: pop
  IL_00B5: ldarg.1
  IL_00B6: ldarg.0
  IL_00B7: call 0x06001239  // Package::get_Separator
  IL_00BC: callvirt 0x0A000178  // System.Text.StringBuilder::Append
  IL_00C1: pop
  IL_00C2: ldarg.1
  IL_00C3: ldstr 0x70022D46  // ", MinimumCards = "
  IL_00C8: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_00CD: pop
  IL_00CE: ldarg.1
  IL_00CF: ldarg.0
  IL_00D0: call 0x0600123B  // Package::get_MinimumCards
  IL_00D5: stloc.1
  IL_00D6: ldloca.s 1
  IL_00D8: constrained. 0x1B000040
  IL_00DE: callvirt 0x0A00001C  // System.Object::ToString
  IL_00E3: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_00E8: pop
  IL_00E9: ldarg.1
  IL_00EA: ldstr 0x70022D6A  // ", FrameworkDll = "
  IL_00EF: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_00F4: pop
  IL_00F5: ldarg.1
  IL_00F6: ldarg.0
  IL_00F7: call 0x0600123D  // Package::get_FrameworkDll
  IL_00FC: callvirt 0x0A000178  // System.Text.StringBuilder::Append
  IL_0101: pop
  IL_0102: ldarg.1
  IL_0103: ldstr 0x70022D8E  // ", Picture = "
  IL_0108: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_010D: pop
  IL_010E: ldarg.1
  IL_010F: ldarg.0
  IL_0110: call 0x0600123F  // Package::get_Picture
  IL_0115: callvirt 0x0A000178  // System.Text.StringBuilder::Append
  IL_011A: pop
  IL_011B: ldarg.1
  IL_011C: ldstr 0x70022DA8  // ", Accent = "
  IL_0121: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0126: pop
  IL_0127: ldarg.1
  IL_0128: ldarg.0
  IL_0129: call 0x06001241  // Package::get_Accent
  IL_012E: callvirt 0x0A000178  // System.Text.StringBuilder::Append
  IL_0133: pop
  IL_0134: ldarg.1
  IL_0135: ldstr 0x70022DC0  // ", Language = "
  IL_013A: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_013F: pop
  IL_0140: ldarg.1
  IL_0141: ldarg.0
  IL_0142: call 0x06001243  // Package::get_Language
  IL_0147: callvirt 0x0A000178  // System.Text.StringBuilder::Append
  IL_014C: pop
  IL_014D: ldc.i4.1
  IL_014E: ret
.end

.method 0x06001248 Package::op_Inequality
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: call 0x06001249  // Package::op_Equality
  IL_0007: ldc.i4.0
  IL_0008: ceq
  IL_000A: ret
.end

.method 0x06001249 Package::op_Equality
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: beq.s IL_0011
  IL_0004: ldarg.0
  IL_0005: brfalse.s IL_000F
  IL_0007: ldarg.0
  IL_0008: ldarg.1
  IL_0009: callvirt 0x0600124C  // Package::Equals
  IL_000E: ret
  IL_000F: ldc.i4.0
  IL_0010: ret
  IL_0011: ldc.i4.1
  IL_0012: ret
.end

.method 0x0600124A Package::GetHashCode
.header 0x3013 3 0x0
  IL_0000: call 0x0A000179  // ::get_Default
  IL_0005: ldarg.0
  IL_0006: call 0x0600122C  // Package::get_EqualityContract
  IL_000B: callvirt 0x0A00017A  // ::GetHashCode
  IL_0010: ldc.i4 -1521134295
  IL_0015: mul
  IL_0016: call 0x0A00017B  // ::get_Default
  IL_001B: ldarg.0
  IL_001C: ldfld 0x04001344  // Package::<Product>k__BackingField
  IL_0021: callvirt 0x0A00017C  // ::GetHashCode
  IL_0026: add
  IL_0027: ldc.i4 -1521134295
  IL_002C: mul
  IL_002D: call 0x0A0008B6  // ::get_Default
  IL_0032: ldarg.0
  IL_0033: ldfld 0x04001345  // Package::<Format>k__BackingField
  IL_0038: callvirt 0x0A0008B7  // ::GetHashCode
  IL_003D: add
  IL_003E: ldc.i4 -1521134295
  IL_0043: mul
  IL_0044: call 0x0A00017B  // ::get_Default
  IL_0049: ldarg.0
  IL_004A: ldfld 0x04001346  // Package::<Id>k__BackingField
  IL_004F: callvirt 0x0A00017C  // ::GetHashCode
  IL_0054: add
  IL_0055: ldc.i4 -1521134295
  IL_005A: mul
  IL_005B: call 0x0A00017B  // ::get_Default
  IL_0060: ldarg.0
  IL_0061: ldfld 0x04001347  // Package::<Title>k__BackingField
  IL_0066: callvirt 0x0A00017C  // ::GetHashCode
  IL_006B: add
  IL_006C: ldc.i4 -1521134295
  IL_0071: mul
  IL_0072: call 0x0A00017B  // ::get_Default
  IL_0077: ldarg.0
  IL_0078: ldfld 0x04001348  // Package::<Panel>k__BackingField
  IL_007D: callvirt 0x0A00017C  // ::GetHashCode
  IL_0082: add
  IL_0083: ldc.i4 -1521134295
  IL_0088: mul
  IL_0089: call 0x0A000B5D  // ::get_Default
  IL_008E: ldarg.0
  IL_008F: ldfld 0x04001349  // Package::<Nodes>k__BackingField
  IL_0094: callvirt 0x0A000B5E  // ::GetHashCode
  IL_0099: add
  IL_009A: ldc.i4 -1521134295
  IL_009F: mul
  IL_00A0: call 0x0A00017B  // ::get_Default
  IL_00A5: ldarg.0
  IL_00A6: ldfld 0x0400134A  // Package::<Separator>k__BackingField
  IL_00AB: callvirt 0x0A00017C  // ::GetHashCode
  IL_00B0: add
  IL_00B1: ldc.i4 -1521134295
  IL_00B6: mul
  IL_00B7: call 0x0A000B5F  // ::get_Default
  IL_00BC: ldarg.0
  IL_00BD: ldfld 0x0400134B  // Package::<MinimumCards>k__BackingField
  IL_00C2: callvirt 0x0A000B60  // ::GetHashCode
  IL_00C7: add
  IL_00C8: ldc.i4 -1521134295
  IL_00CD: mul
  IL_00CE: call 0x0A00017B  // ::get_Default
  IL_00D3: ldarg.0
  IL_00D4: ldfld 0x0400134C  // Package::<FrameworkDll>k__BackingField
  IL_00D9: callvirt 0x0A00017C  // ::GetHashCode
  IL_00DE: add
  IL_00DF: ldc.i4 -1521134295
  IL_00E4: mul
  IL_00E5: call 0x0A000B61  // ::get_Default
  IL_00EA: ldarg.0
  IL_00EB: ldfld 0x0400134D  // Package::<Picture>k__BackingField
  IL_00F0: callvirt 0x0A000B62  // ::GetHashCode
  IL_00F5: add
  IL_00F6: ldc.i4 -1521134295
  IL_00FB: mul
  IL_00FC: call 0x0A00017B  // ::get_Default
  IL_0101: ldarg.0
  IL_0102: ldfld 0x0400134E  // Package::<Accent>k__BackingField
  IL_0107: callvirt 0x0A00017C  // ::GetHashCode
  IL_010C: add
  IL_010D: ldc.i4 -1521134295
  IL_0112: mul
  IL_0113: call 0x0A000A8C  // ::get_Default
  IL_0118: ldarg.0
  IL_0119: ldfld 0x0400134F  // Package::<Language>k__BackingField
  IL_011E: callvirt 0x0A000A8D  // ::GetHashCode
  IL_0123: add
  IL_0124: ret
.end

.method 0x0600124B Package::Equals
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: isinst 0x0200036E  // Package
  IL_0007: call 0x0600124C  // Package::Equals
  IL_000C: ret
.end

.method 0x0600124C Package::Equals
.header 0x3013 3 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: beq IL_0156
  IL_0007: ldarg.1
  IL_0008: brfalse IL_0154
  IL_000D: ldarg.0
  IL_000E: call 0x0600122C  // Package::get_EqualityContract
  IL_0013: ldarg.1
  IL_0014: callvirt 0x0600122C  // Package::get_EqualityContract
  IL_0019: call 0x0A00017F  // System.Type::op_Equality
  IL_001E: brfalse IL_0154
  IL_0023: call 0x0A00017B  // ::get_Default
  IL_0028: ldarg.0
  IL_0029: ldfld 0x04001344  // Package::<Product>k__BackingField
  IL_002E: ldarg.1
  IL_002F: ldfld 0x04001344  // Package::<Product>k__BackingField
  IL_0034: callvirt 0x0A000180  // ::Equals
  IL_0039: brfalse IL_0154
  IL_003E: call 0x0A0008B6  // ::get_Default
  IL_0043: ldarg.0
  IL_0044: ldfld 0x04001345  // Package::<Format>k__BackingField
  IL_0049: ldarg.1
  IL_004A: ldfld 0x04001345  // Package::<Format>k__BackingField
  IL_004F: callvirt 0x0A0008BB  // ::Equals
  IL_0054: brfalse IL_0154
  IL_0059: call 0x0A00017B  // ::get_Default
  IL_005E: ldarg.0
  IL_005F: ldfld 0x04001346  // Package::<Id>k__BackingField
  IL_0064: ldarg.1
  IL_0065: ldfld 0x04001346  // Package::<Id>k__BackingField
  IL_006A: callvirt 0x0A000180  // ::Equals
  IL_006F: brfalse IL_0154
  IL_0074: call 0x0A00017B  // ::get_Default
  IL_0079: ldarg.0
  IL_007A: ldfld 0x04001347  // Package::<Title>k__BackingField
  IL_007F: ldarg.1
  IL_0080: ldfld 0x04001347  // Package::<Title>k__BackingField
  IL_0085: callvirt 0x0A000180  // ::Equals
  IL_008A: brfalse IL_0154
  IL_008F: call 0x0A00017B  // ::get_Default
  IL_0094: ldarg.0
  IL_0095: ldfld 0x04001348  // Package::<Panel>k__BackingField
  IL_009A: ldarg.1
  IL_009B: ldfld 0x04001348  // Package::<Panel>k__BackingField
  IL_00A0: callvirt 0x0A000180  // ::Equals
  IL_00A5: brfalse IL_0154
  IL_00AA: call 0x0A000B5D  // ::get_Default
  IL_00AF: ldarg.0
  IL_00B0: ldfld 0x04001349  // Package::<Nodes>k__BackingField
  IL_00B5: ldarg.1
  IL_00B6: ldfld 0x04001349  // Package::<Nodes>k__BackingField
  IL_00BB: callvirt 0x0A000B63  // ::Equals
  IL_00C0: brfalse IL_0154
  IL_00C5: call 0x0A00017B  // ::get_Default
  IL_00CA: ldarg.0
  IL_00CB: ldfld 0x0400134A  // Package::<Separator>k__BackingField
  IL_00D0: ldarg.1
  IL_00D1: ldfld 0x0400134A  // Package::<Separator>k__BackingField
  IL_00D6: callvirt 0x0A000180  // ::Equals
  IL_00DB: brfalse.s IL_0154
  IL_00DD: call 0x0A000B5F  // ::get_Default
  IL_00E2: ldarg.0
  IL_00E3: ldfld 0x0400134B  // Package::<MinimumCards>k__BackingField
  IL_00E8: ldarg.1
  IL_00E9: ldfld 0x0400134B  // Package::<MinimumCards>k__BackingField
  IL_00EE: callvirt 0x0A000B64  // ::Equals
  IL_00F3: brfalse.s IL_0154
  IL_00F5: call 0x0A00017B  // ::get_Default
  IL_00FA: ldarg.0
  IL_00FB: ldfld 0x0400134C  // Package::<FrameworkDll>k__BackingField
  IL_0100: ldarg.1
  IL_0101: ldfld 0x0400134C  // Package::<FrameworkDll>k__BackingField
  IL_0106: callvirt 0x0A000180  // ::Equals
  IL_010B: brfalse.s IL_0154
  IL_010D: call 0x0A000B61  // ::get_Default
  IL_0112: ldarg.0
  IL_0113: ldfld 0x0400134D  // Package::<Picture>k__BackingField
  IL_0118: ldarg.1
  IL_0119: ldfld 0x0400134D  // Package::<Picture>k__BackingField
  IL_011E: callvirt 0x0A000B65  // ::Equals
  IL_0123: brfalse.s IL_0154
  IL_0125: call 0x0A00017B  // ::get_Default
  IL_012A: ldarg.0
  IL_012B: ldfld 0x0400134E  // Package::<Accent>k__BackingField
  IL_0130: ldarg.1
  IL_0131: ldfld 0x0400134E  // Package::<Accent>k__BackingField
  IL_0136: callvirt 0x0A000180  // ::Equals
  IL_013B: brfalse.s IL_0154
  IL_013D: call 0x0A000A8C  // ::get_Default
  IL_0142: ldarg.0
  IL_0143: ldfld 0x0400134F  // Package::<Language>k__BackingField
  IL_0148: ldarg.1
  IL_0149: ldfld 0x0400134F  // Package::<Language>k__BackingField
  IL_014E: callvirt 0x0A000A8E  // ::Equals
  IL_0153: ret
  IL_0154: ldc.i4.0
  IL_0155: ret
  IL_0156: ldc.i4.1
  IL_0157: ret
.end

.method 0x0600124D Package::<Clone>$
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: newobj 0x0600124E  // Package::.ctor
  IL_0006: ret
.end

.method 0x0600124E Package::.ctor
.header 0x3013 2 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x0A000008  // System.Object::.ctor
  IL_0006: ldarg.0
  IL_0007: ldarg.1
  IL_0008: ldfld 0x04001344  // Package::<Product>k__BackingField
  IL_000D: stfld 0x04001344  // Package::<Product>k__BackingField
  IL_0012: ldarg.0
  IL_0013: ldarg.1
  IL_0014: ldfld 0x04001345  // Package::<Format>k__BackingField
  IL_0019: stfld 0x04001345  // Package::<Format>k__BackingField
  IL_001E: ldarg.0
  IL_001F: ldarg.1
  IL_0020: ldfld 0x04001346  // Package::<Id>k__BackingField
  IL_0025: stfld 0x04001346  // Package::<Id>k__BackingField
  IL_002A: ldarg.0
  IL_002B: ldarg.1
  IL_002C: ldfld 0x04001347  // Package::<Title>k__BackingField
  IL_0031: stfld 0x04001347  // Package::<Title>k__BackingField
  IL_0036: ldarg.0
  IL_0037: ldarg.1
  IL_0038: ldfld 0x04001348  // Package::<Panel>k__BackingField
  IL_003D: stfld 0x04001348  // Package::<Panel>k__BackingField
  IL_0042: ldarg.0
  IL_0043: ldarg.1
  IL_0044: ldfld 0x04001349  // Package::<Nodes>k__BackingField
  IL_0049: stfld 0x04001349  // Package::<Nodes>k__BackingField
  IL_004E: ldarg.0
  IL_004F: ldarg.1
  IL_0050: ldfld 0x0400134A  // Package::<Separator>k__BackingField
  IL_0055: stfld 0x0400134A  // Package::<Separator>k__BackingField
  IL_005A: ldarg.0
  IL_005B: ldarg.1
  IL_005C: ldfld 0x0400134B  // Package::<MinimumCards>k__BackingField
  IL_0061: stfld 0x0400134B  // Package::<MinimumCards>k__BackingField
  IL_0066: ldarg.0
  IL_0067: ldarg.1
  IL_0068: ldfld 0x0400134C  // Package::<FrameworkDll>k__BackingField
  IL_006D: stfld 0x0400134C  // Package::<FrameworkDll>k__BackingField
  IL_0072: ldarg.0
  IL_0073: ldarg.1
  IL_0074: ldfld 0x0400134D  // Package::<Picture>k__BackingField
  IL_0079: stfld 0x0400134D  // Package::<Picture>k__BackingField
  IL_007E: ldarg.0
  IL_007F: ldarg.1
  IL_0080: ldfld 0x0400134E  // Package::<Accent>k__BackingField
  IL_0085: stfld 0x0400134E  // Package::<Accent>k__BackingField
  IL_008A: ldarg.0
  IL_008B: ldarg.1
  IL_008C: ldfld 0x0400134F  // Package::<Language>k__BackingField
  IL_0091: stfld 0x0400134F  // Package::<Language>k__BackingField
  IL_0096: ret
.end

.method 0x0600124F Package::Deconstruct
.header 0x3013 2 0x0
  IL_0000: ldarg.1
  IL_0001: ldarg.0
  IL_0002: call 0x0600122D  // Package::get_Product
  IL_0007: stind.ref
  IL_0008: ldarg.2
  IL_0009: ldarg.0
  IL_000A: call 0x0600122F  // Package::get_Format
  IL_000F: stind.i4
  IL_0010: ldarg.3
  IL_0011: ldarg.0
  IL_0012: call 0x06001231  // Package::get_Id
  IL_0017: stind.ref
  IL_0018: ldarg.s 4
  IL_001A: ldarg.0
  IL_001B: call 0x06001233  // Package::get_Title
  IL_0020: stind.ref
  IL_0021: ldarg.s 5
  IL_0023: ldarg.0
  IL_0024: call 0x06001235  // Package::get_Panel
  IL_0029: stind.ref
  IL_002A: ldarg.s 6
  IL_002C: ldarg.0
  IL_002D: call 0x06001237  // Package::get_Nodes
  IL_0032: stind.ref
  IL_0033: ldarg.s 7
  IL_0035: ldarg.0
  IL_0036: call 0x06001239  // Package::get_Separator
  IL_003B: stind.ref
  IL_003C: ldarg.s 8
  IL_003E: ldarg.0
  IL_003F: call 0x0600123B  // Package::get_MinimumCards
  IL_0044: stobj 0x1B000040
  IL_0049: ldarg.s 9
  IL_004B: ldarg.0
  IL_004C: call 0x0600123D  // Package::get_FrameworkDll
  IL_0051: stind.ref
  IL_0052: ldarg.s 10
  IL_0054: ldarg.0
  IL_0055: call 0x0600123F  // Package::get_Picture
  IL_005A: stind.ref
  IL_005B: ldarg.s 11
  IL_005D: ldarg.0
  IL_005E: call 0x06001241  // Package::get_Accent
  IL_0063: stind.ref
  IL_0064: ldarg.s 12
  IL_0066: ldarg.0
  IL_0067: call 0x06001243  // Package::get_Language
  IL_006C: stind.ref
  IL_006D: ret
.end

.method 0x06001250 <>c::.cctor
.header 0x2 8 0x0
  IL_0000: newobj 0x06001251  // <>c::.ctor
  IL_0005: stsfld 0x04001350  // <>c::<>9
  IL_000A: ret
.end

.method 0x06001252 <>c::<get_Summary>b__52_0
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: ldnull
  IL_0002: cgt.un
  IL_0004: ret
.end

.method 0x06001253 Installed::.ctor
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x04001352  // Installed::<Id>k__BackingField
  IL_0007: ldarg.0
  IL_0008: ldarg.2
  IL_0009: stfld 0x04001353  // Installed::<Hash>k__BackingField
  IL_000E: ldarg.0
  IL_000F: ldarg.3
  IL_0010: stfld 0x04001354  // Installed::<Data>k__BackingField
  IL_0015: ldarg.0
  IL_0016: ldarg.s 4
  IL_0018: stfld 0x04001355  // Installed::<Enabled>k__BackingField
  IL_001D: ldarg.0
  IL_001E: ldarg.s 5
  IL_0020: stfld 0x04001356  // Installed::<Error>k__BackingField
  IL_0025: ldarg.0
  IL_0026: call 0x0A000008  // System.Object::.ctor
  IL_002B: ret
.end

.method 0x06001254 Installed::get_EqualityContract
.header 0x2 8 0x0
  IL_0000: ldtoken 0x02000370  // Installed
  IL_0005: call 0x0A000083  // System.Type::GetTypeFromHandle
  IL_000A: ret
.end

.method 0x06001255 Installed::get_Id
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04001352  // Installed::<Id>k__BackingField
  IL_0006: ret
.end

.method 0x06001256 Installed::set_Id
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x04001352  // Installed::<Id>k__BackingField
  IL_0007: ret
.end

.method 0x06001257 Installed::get_Hash
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04001353  // Installed::<Hash>k__BackingField
  IL_0006: ret
.end

.method 0x06001258 Installed::set_Hash
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x04001353  // Installed::<Hash>k__BackingField
  IL_0007: ret
.end

.method 0x06001259 Installed::get_Data
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04001354  // Installed::<Data>k__BackingField
  IL_0006: ret
.end

.method 0x0600125A Installed::set_Data
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x04001354  // Installed::<Data>k__BackingField
  IL_0007: ret
.end

.method 0x0600125B Installed::get_Enabled
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04001355  // Installed::<Enabled>k__BackingField
  IL_0006: ret
.end

.method 0x0600125C Installed::set_Enabled
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x04001355  // Installed::<Enabled>k__BackingField
  IL_0007: ret
.end

.method 0x0600125D Installed::get_Error
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04001356  // Installed::<Error>k__BackingField
  IL_0006: ret
.end

.method 0x0600125E Installed::set_Error
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x04001356  // Installed::<Error>k__BackingField
  IL_0007: ret
.end

.method 0x0600125F Installed::ToString
.header 0x3013 3 0x11000012
  IL_0000: ldloca.s 0
  IL_0002: ldc.i4.7
  IL_0003: ldc.i4.3
  IL_0004: call 0x0A0000C7  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::.ctor
  IL_0009: ldloca.s 0
  IL_000B: ldarg.0
  IL_000C: call 0x0600125D  // Installed::get_Error
  IL_0011: brtrue.s IL_0029
  IL_0013: ldarg.0
  IL_0014: call 0x0600125B  // Installed::get_Enabled
  IL_0019: brtrue.s IL_0022
  IL_001B: ldstr 0x70012D90  // "停用"
  IL_0020: br.s IL_002E
  IL_0022: ldstr 0x70022DDC  // "已授权"
  IL_0027: br.s IL_002E
  IL_0029: ldstr 0x70022DE4  // "异常"
  IL_002E: call 0x0A0000CB  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_0033: ldloca.s 0
  IL_0035: ldstr 0x70003B68  // "   "
  IL_003A: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_003F: ldloca.s 0
  IL_0041: ldarg.0
  IL_0042: call 0x06001259  // Installed::get_Data
  IL_0047: dup
  IL_0048: brtrue.s IL_004E
  IL_004A: pop
  IL_004B: ldnull
  IL_004C: br.s IL_0053
  IL_004E: call 0x06001233  // Package::get_Title
  IL_0053: dup
  IL_0054: brtrue.s IL_005D
  IL_0056: pop
  IL_0057: ldarg.0
  IL_0058: call 0x06001255  // Installed::get_Id
  IL_005D: call 0x0A0000CB  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_0062: ldloca.s 0
  IL_0064: ldstr 0x70003AF2  // "    "
  IL_0069: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_006E: ldloca.s 0
  IL_0070: ldarg.0
  IL_0071: call 0x06001255  // Installed::get_Id
  IL_0076: call 0x0A0000CB  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_007B: ldloca.s 0
  IL_007D: call 0x0A0000CE  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::ToStringAndClear
  IL_0082: ret
.end

.method 0x06001260 Installed::PrintMembers
.header 0x3013 2 0x1100000a
  IL_0000: call 0x0A000177  // System.Runtime.CompilerServices.RuntimeHelpers::EnsureSufficientExecutionStack
  IL_0005: ldarg.1
  IL_0006: ldstr 0x7000DFCE  // "Id = "
  IL_000B: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0010: pop
  IL_0011: ldarg.1
  IL_0012: ldarg.0
  IL_0013: call 0x06001255  // Installed::get_Id
  IL_0018: callvirt 0x0A000178  // System.Text.StringBuilder::Append
  IL_001D: pop
  IL_001E: ldarg.1
  IL_001F: ldstr 0x70022DEA  // ", Hash = "
  IL_0024: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0029: pop
  IL_002A: ldarg.1
  IL_002B: ldarg.0
  IL_002C: call 0x06001257  // Installed::get_Hash
  IL_0031: callvirt 0x0A000178  // System.Text.StringBuilder::Append
  IL_0036: pop
  IL_0037: ldarg.1
  IL_0038: ldstr 0x7000E022  // ", Data = "
  IL_003D: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0042: pop
  IL_0043: ldarg.1
  IL_0044: ldarg.0
  IL_0045: call 0x06001259  // Installed::get_Data
  IL_004A: callvirt 0x0A000178  // System.Text.StringBuilder::Append
  IL_004F: pop
  IL_0050: ldarg.1
  IL_0051: ldstr 0x70022DFE  // ", Enabled = "
  IL_0056: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_005B: pop
  IL_005C: ldarg.1
  IL_005D: ldarg.0
  IL_005E: call 0x0600125B  // Installed::get_Enabled
  IL_0063: stloc.0
  IL_0064: ldloca.s 0
  IL_0066: constrained. 0x010000D4  // System.Boolean
  IL_006C: callvirt 0x0A00001C  // System.Object::ToString
  IL_0071: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0076: pop
  IL_0077: ldarg.1
  IL_0078: ldstr 0x70022E18  // ", Error = "
  IL_007D: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0082: pop
  IL_0083: ldarg.1
  IL_0084: ldarg.0
  IL_0085: call 0x0600125D  // Installed::get_Error
  IL_008A: callvirt 0x0A000178  // System.Text.StringBuilder::Append
  IL_008F: pop
  IL_0090: ldc.i4.1
  IL_0091: ret
.end

.method 0x06001261 Installed::op_Inequality
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: call 0x06001262  // Installed::op_Equality
  IL_0007: ldc.i4.0
  IL_0008: ceq
  IL_000A: ret
.end

.method 0x06001262 Installed::op_Equality
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: beq.s IL_0011
  IL_0004: ldarg.0
  IL_0005: brfalse.s IL_000F
  IL_0007: ldarg.0
  IL_0008: ldarg.1
  IL_0009: callvirt 0x06001265  // Installed::Equals
  IL_000E: ret
  IL_000F: ldc.i4.0
  IL_0010: ret
  IL_0011: ldc.i4.1
  IL_0012: ret
.end

.method 0x06001263 Installed::GetHashCode
.header 0x3013 3 0x0
  IL_0000: call 0x0A000179  // ::get_Default
  IL_0005: ldarg.0
  IL_0006: call 0x06001254  // Installed::get_EqualityContract
  IL_000B: callvirt 0x0A00017A  // ::GetHashCode
  IL_0010: ldc.i4 -1521134295
  IL_0015: mul
  IL_0016: call 0x0A00017B  // ::get_Default
  IL_001B: ldarg.0
  IL_001C: ldfld 0x04001352  // Installed::<Id>k__BackingField
  IL_0021: callvirt 0x0A00017C  // ::GetHashCode
  IL_0026: add
  IL_0027: ldc.i4 -1521134295
  IL_002C: mul
  IL_002D: call 0x0A00017B  // ::get_Default
  IL_0032: ldarg.0
  IL_0033: ldfld 0x04001353  // Installed::<Hash>k__BackingField
  IL_0038: callvirt 0x0A00017C  // ::GetHashCode
  IL_003D: add
  IL_003E: ldc.i4 -1521134295
  IL_0043: mul
  IL_0044: call 0x0A000B66  // ::get_Default
  IL_0049: ldarg.0
  IL_004A: ldfld 0x04001354  // Installed::<Data>k__BackingField
  IL_004F: callvirt 0x0A000B67  // ::GetHashCode
  IL_0054: add
  IL_0055: ldc.i4 -1521134295
  IL_005A: mul
  IL_005B: call 0x0A0008B8  // ::get_Default
  IL_0060: ldarg.0
  IL_0061: ldfld 0x04001355  // Installed::<Enabled>k__BackingField
  IL_0066: callvirt 0x0A0008B9  // ::GetHashCode
  IL_006B: add
  IL_006C: ldc.i4 -1521134295
  IL_0071: mul
  IL_0072: call 0x0A00017B  // ::get_Default
  IL_0077: ldarg.0
  IL_0078: ldfld 0x04001356  // Installed::<Error>k__BackingField
  IL_007D: callvirt 0x0A00017C  // ::GetHashCode
  IL_0082: add
  IL_0083: ret
.end

.method 0x06001264 Installed::Equals
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: isinst 0x02000370  // Installed
  IL_0007: call 0x06001265  // Installed::Equals
  IL_000C: ret
.end

.method 0x06001265 Installed::Equals
.header 0x3013 3 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: beq IL_0099
  IL_0007: ldarg.1
  IL_0008: brfalse IL_0097
  IL_000D: ldarg.0
  IL_000E: call 0x06001254  // Installed::get_EqualityContract
  IL_0013: ldarg.1
  IL_0014: callvirt 0x06001254  // Installed::get_EqualityContract
  IL_0019: call 0x0A00017F  // System.Type::op_Equality
  IL_001E: brfalse.s IL_0097
  IL_0020: call 0x0A00017B  // ::get_Default
  IL_0025: ldarg.0
  IL_0026: ldfld 0x04001352  // Installed::<Id>k__BackingField
  IL_002B: ldarg.1
  IL_002C: ldfld 0x04001352  // Installed::<Id>k__BackingField
  IL_0031: callvirt 0x0A000180  // ::Equals
  IL_0036: brfalse.s IL_0097
  IL_0038: call 0x0A00017B  // ::get_Default
  IL_003D: ldarg.0
  IL_003E: ldfld 0x04001353  // Installed::<Hash>k__BackingField
  IL_0043: ldarg.1
  IL_0044: ldfld 0x04001353  // Installed::<Hash>k__BackingField
  IL_0049: callvirt 0x0A000180  // ::Equals
  IL_004E: brfalse.s IL_0097
  IL_0050: call 0x0A000B66  // ::get_Default
  IL_0055: ldarg.0
  IL_0056: ldfld 0x04001354  // Installed::<Data>k__BackingField
  IL_005B: ldarg.1
  IL_005C: ldfld 0x04001354  // Installed::<Data>k__BackingField
  IL_0061: callvirt 0x0A000B68  // ::Equals
  IL_0066: brfalse.s IL_0097
  IL_0068: call 0x0A0008B8  // ::get_Default
  IL_006D: ldarg.0
  IL_006E: ldfld 0x04001355  // Installed::<Enabled>k__BackingField
  IL_0073: ldarg.1
  IL_0074: ldfld 0x04001355  // Installed::<Enabled>k__BackingField
  IL_0079: callvirt 0x0A0008BC  // ::Equals
  IL_007E: brfalse.s IL_0097
  IL_0080: call 0x0A00017B  // ::get_Default
  IL_0085: ldarg.0
  IL_0086: ldfld 0x04001356  // Installed::<Error>k__BackingField
  IL_008B: ldarg.1
  IL_008C: ldfld 0x04001356  // Installed::<Error>k__BackingField
  IL_0091: callvirt 0x0A000180  // ::Equals
  IL_0096: ret
  IL_0097: ldc.i4.0
  IL_0098: ret
  IL_0099: ldc.i4.1
  IL_009A: ret
.end

.method 0x06001266 Installed::<Clone>$
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: newobj 0x06001267  // Installed::.ctor
  IL_0006: ret
.end

.method 0x06001267 Installed::.ctor
.header 0x3013 2 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x0A000008  // System.Object::.ctor
  IL_0006: ldarg.0
  IL_0007: ldarg.1
  IL_0008: ldfld 0x04001352  // Installed::<Id>k__BackingField
  IL_000D: stfld 0x04001352  // Installed::<Id>k__BackingField
  IL_0012: ldarg.0
  IL_0013: ldarg.1
  IL_0014: ldfld 0x04001353  // Installed::<Hash>k__BackingField
  IL_0019: stfld 0x04001353  // Installed::<Hash>k__BackingField
  IL_001E: ldarg.0
  IL_001F: ldarg.1
  IL_0020: ldfld 0x04001354  // Installed::<Data>k__BackingField
  IL_0025: stfld 0x04001354  // Installed::<Data>k__BackingField
  IL_002A: ldarg.0
  IL_002B: ldarg.1
  IL_002C: ldfld 0x04001355  // Installed::<Enabled>k__BackingField
  IL_0031: stfld 0x04001355  // Installed::<Enabled>k__BackingField
  IL_0036: ldarg.0
  IL_0037: ldarg.1
  IL_0038: ldfld 0x04001356  // Installed::<Error>k__BackingField
  IL_003D: stfld 0x04001356  // Installed::<Error>k__BackingField
  IL_0042: ret
.end

.method 0x06001268 Installed::Deconstruct
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: ldarg.0
  IL_0002: call 0x06001255  // Installed::get_Id
  IL_0007: stind.ref
  IL_0008: ldarg.2
  IL_0009: ldarg.0
  IL_000A: call 0x06001257  // Installed::get_Hash
  IL_000F: stind.ref
  IL_0010: ldarg.3
  IL_0011: ldarg.0
  IL_0012: call 0x06001259  // Installed::get_Data
  IL_0017: stind.ref
  IL_0018: ldarg.s 4
  IL_001A: ldarg.0
  IL_001B: call 0x0600125B  // Installed::get_Enabled
  IL_0020: stind.i1
  IL_0021: ldarg.s 5
  IL_0023: ldarg.0
  IL_0024: call 0x0600125D  // Installed::get_Error
  IL_0029: stind.ref
  IL_002A: ret
.end

.method 0x06001269 <>c::.cctor
.header 0x2 8 0x0
  IL_0000: newobj 0x0600126A  // <>c::.ctor
  IL_0005: stsfld 0x0400135A  // <>c::<>9
  IL_000A: ret
.end

.method 0x0600126B <>c::<Parse>b__16_1
.header 0x3013 2 0x110004c1
  IL_0000: ldarg.1
  IL_0001: ldnull
  IL_0002: call 0x06001212  // Node::op_Equality
  IL_0007: brtrue.s IL_001B
  IL_0009: ldarg.1
  IL_000A: callvirt 0x06001208  // Node::get_Name
  IL_000F: ldc.i4.s 40
  IL_0011: call 0x060011F7  // RuinaModStudio.Services.EditorExtensions::Label
  IL_0016: ldc.i4.0
  IL_0017: ceq
  IL_0019: br.s IL_001C
  IL_001B: ldc.i4.1
  IL_001C: stloc.0
  IL_001D: ldloc.0
  IL_001E: brtrue.s IL_0038
  IL_0020: ldarg.1
  IL_0021: callvirt 0x0600120A  // Node::get_Op
  IL_0026: stloc.2
  IL_0027: ldloc.2
  IL_0028: ldc.i4.4
  IL_0029: blt.s IL_0030
  IL_002B: ldloc.2
  IL_002C: ldc.i4.s 18
  IL_002E: ble.s IL_0034
  IL_0030: ldc.i4.1
  IL_0031: stloc.3
  IL_0032: br.s IL_0036
  IL_0034: ldc.i4.0
  IL_0035: stloc.3
  IL_0036: ldloc.3
  IL_0037: stloc.0
  IL_0038: ldloc.0
  IL_0039: stloc.1
  IL_003A: ldloc.1
  IL_003B: brtrue.s IL_0055
  IL_003D: ldarg.1
  IL_003E: callvirt 0x0600120C  // Node::get_Value
  IL_0043: stloc.2
  IL_0044: ldloc.2
  IL_0045: ldc.i4.1
  IL_0046: blt.s IL_004D
  IL_0048: ldloc.2
  IL_0049: ldc.i4.s 100
  IL_004B: ble.s IL_0051
  IL_004D: ldc.i4.1
  IL_004E: stloc.3
  IL_004F: br.s IL_0053
  IL_0051: ldc.i4.0
  IL_0052: stloc.3
  IL_0053: ldloc.3
  IL_0054: stloc.1
  IL_0055: ldloc.1
  IL_0056: ret
.end

.method 0x0600126C <>c::<Parse>b__16_0
.header 0x2 8 0x0
  IL_0000: ldsfld 0x0400133D  // RuinaModStudio.Services.EditorExtensions::English
  IL_0005: ldarga.s 1
  IL_0007: call 0x0A000518  // ::get_Key
  IL_000C: callvirt 0x0A000B69  // ::ContainsKey
  IL_0011: brfalse.s IL_0025
  IL_0013: ldarga.s 1
  IL_0015: call 0x0A000519  // ::get_Value
  IL_001A: ldc.i4.s 36
  IL_001C: call 0x060011F7  // RuinaModStudio.Services.EditorExtensions::Label
  IL_0021: ldc.i4.0
  IL_0022: ceq
  IL_0024: ret
  IL_0025: ldc.i4.1
  IL_0026: ret
.end

.method 0x0600126D <>c::<Grants>b__20_0
.header 0x2 8 0x0
  IL_0000: ldarga.s 1
  IL_0002: call 0x0A000518  // ::get_Key
  IL_0007: call 0x060011F4  // RuinaModStudio.Services.EditorExtensions::ValidId
  IL_000C: brfalse.s IL_0028
  IL_000E: ldarga.s 1
  IL_0010: call 0x0A000519  // ::get_Value
  IL_0015: dup
  IL_0016: brtrue.s IL_001B
  IL_0018: pop
  IL_0019: ldc.i4.1
  IL_001A: ret
  IL_001B: call 0x0A0000D0  // System.String::get_Length
  IL_0020: ldc.i4.s 64
  IL_0022: ceq
  IL_0024: ldc.i4.0
  IL_0025: ceq
  IL_0027: ret
  IL_0028: ldc.i4.1
  IL_0029: ret
.end

.method 0x0600126E <>c::<List>b__22_0
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: call 0x0A0002FC  // System.IO.Path::GetFileNameWithoutExtension
  IL_0006: ldc.i4.4
  IL_0007: callvirt 0x0A0004D3  // System.String::Substring
  IL_000C: ret
.end

.method 0x0600126F <>c::<Active>b__23_0
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: callvirt 0x06001259  // Installed::get_Data
  IL_0006: ret
.end

.method 0x06001270 <>c::<RevokeAll>b__24_0
.header 0x301b 2 0x110001b1
  IL_0000: call 0x060011F3  // RuinaModStudio.Services.EditorExtensions::get_Trust
  IL_0005: call 0x0A0002FD  // System.IO.File::OpenRead
  IL_000A: stloc.0
  IL_000B: ldloc.0
  IL_000C: ldarg.1
  IL_000D: callvirt 0x0A00053B  // System.IO.Stream::CopyTo
  IL_0012: leave.s IL_001E
  IL_0014: ldloc.0
  IL_0015: brfalse.s IL_001D
  IL_0017: ldloc.0
  IL_0018: callvirt 0x0A00005F  // System.IDisposable::Dispose
  IL_001D: endfinally
  IL_001E: ret
.eh.small 2 11 9 20 10 0
.end

.method 0x06001272 <>c__DisplayClass21_0::<Save>b__0
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: ldarg.0
  IL_0002: ldfld 0x04001361  // <>c__DisplayClass21_0::map
  IL_0007: ldsfld 0x0400133A  // RuinaModStudio.Services.EditorExtensions::Strict
  IL_000C: call 0x2B0005A9  // System.Text.Json.JsonSerializer::Serialize
  IL_0011: ret
.end

.method 0x06001274 <>c__DisplayClass25_0::<Install>b__0
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: callvirt 0x06001255  // Installed::get_Id
  IL_0006: ldarg.0
  IL_0007: ldfld 0x04001362  // <>c__DisplayClass25_0::p
  IL_000C: callvirt 0x06001231  // Package::get_Id
  IL_0011: call 0x0A000062  // System.String::op_Equality
  IL_0016: ret
.end

.method 0x06001275 <>c__DisplayClass25_0::<Install>b__1
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: ldarg.0
  IL_0002: ldfld 0x04001363  // <>c__DisplayClass25_0::bytes
  IL_0007: call 0x0A00045C  // ::op_Implicit
  IL_000C: callvirt 0x0A000546  // System.IO.Stream::Write
  IL_0011: ret
.end

.method 0x06001276 <Check>d__27::.ctor
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x0A000008  // System.Object::.ctor
  IL_0006: ldarg.0
  IL_0007: ldarg.1
  IL_0008: stfld 0x04001364  // <Check>d__27::<>1__state
  IL_000D: ldarg.0
  IL_000E: call 0x0A0004E5  // System.Environment::get_CurrentManagedThreadId
  IL_0013: stfld 0x04001366  // <Check>d__27::<>l__initialThreadId
  IL_0018: ret
.end

.method 0x06001277 <Check>d__27::System.IDisposable.Dispose
.header 0x301b 2 0x11000020
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04001364  // <Check>d__27::<>1__state
  IL_0006: stloc.0
  IL_0007: ldloc.0
  IL_0008: ldc.i4.s -3
  IL_000A: beq.s IL_0012
  IL_000C: ldloc.0
  IL_000D: ldc.i4.1
  IL_000E: sub
  IL_000F: ldc.i4.1
  IL_0010: bgt.un.s IL_001C
  IL_0012: nop
  IL_0013: leave.s IL_001C
  IL_0015: ldarg.0
  IL_0016: call 0x06001279  // <Check>d__27::<>m__Finally1
  IL_001B: endfinally
  IL_001C: ldarg.0
  IL_001D: ldnull
  IL_001E: stfld 0x0400136B  // <Check>d__27::<>7__wrap1
  IL_0023: ldarg.0
  IL_0024: ldnull
  IL_0025: stfld 0x0400136C  // <Check>d__27::<p>5__3
  IL_002A: ldarg.0
  IL_002B: ldc.i4.s -2
  IL_002D: stfld 0x04001364  // <Check>d__27::<>1__state
  IL_0032: ret
.eh.small 2 19 2 21 7 0
.end

.method 0x06001278 <Check>d__27::MoveNext
.header 0x301b 5 0x110004c2
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04001364  // <Check>d__27::<>1__state
  IL_0006: stloc.1
  IL_0007: ldloc.1
  IL_0008: switch IL_0020,IL_0121,IL_01E8
  IL_0019: ldc.i4.0
  IL_001A: stloc.0
  IL_001B: leave IL_021F
  IL_0020: ldarg.0
  IL_0021: ldc.i4.m1
  IL_0022: stfld 0x04001364  // <Check>d__27::<>1__state
  IL_0027: ldarg.0
  IL_0028: ldarg.0
  IL_0029: ldfld 0x04001367  // <Check>d__27::packages
  IL_002E: callvirt 0x0A00037D  // ::GetEnumerator
  IL_0033: stfld 0x0400136B  // <Check>d__27::<>7__wrap1
  IL_0038: ldarg.0
  IL_0039: ldc.i4.s -3
  IL_003B: stfld 0x04001364  // <Check>d__27::<>1__state
  IL_0040: br IL_01F7
  IL_0045: ldarg.0
  IL_0046: ldarg.0
  IL_0047: ldfld 0x0400136B  // <Check>d__27::<>7__wrap1
  IL_004C: callvirt 0x0A00037E  // ::get_Current
  IL_0051: stfld 0x0400136C  // <Check>d__27::<p>5__3
  IL_0056: ldarg.0
  IL_0057: ldfld 0x04001369  // <Check>d__27::project
  IL_005C: callvirt 0x06001B0A  // RuinaModStudio.Models.ModProject::get_CardCount
  IL_0061: ldarg.0
  IL_0062: ldfld 0x0400136C  // <Check>d__27::<p>5__3
  IL_0067: callvirt 0x0600123B  // Package::get_MinimumCards
  IL_006C: stloc.2
  IL_006D: ldloca.s 2
  IL_006F: call 0x0A0001DA  // ::GetValueOrDefault
  IL_0074: clt
  IL_0076: ldloca.s 2
  IL_0078: call 0x0A0001D8  // ::get_HasValue
  IL_007D: and
  IL_007E: brfalse IL_0129
  IL_0083: ldarg.0
  IL_0084: ldstr 0x7001C6F1  // "warning"
  IL_0089: ldc.i4.s 24
  IL_008B: ldc.i4.3
  IL_008C: newobj 0x0A0000C7  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::.ctor
  IL_0091: stloc.3
  IL_0092: ldloca.s 3
  IL_0094: ldstr 0x70022E2E  // "扩展 "
  IL_0099: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_009E: ldloca.s 3
  IL_00A0: ldarg.0
  IL_00A1: ldfld 0x0400136C  // <Check>d__27::<p>5__3
  IL_00A6: callvirt 0x06001231  // Package::get_Id
  IL_00AB: call 0x0A0000CB  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_00B0: ldloca.s 3
  IL_00B2: ldstr 0x70022E36  // " 建议至少制作 "
  IL_00B7: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_00BC: ldloca.s 3
  IL_00BE: ldarg.0
  IL_00BF: ldfld 0x0400136C  // <Check>d__27::<p>5__3
  IL_00C4: callvirt 0x0600123B  // Package::get_MinimumCards
  IL_00C9: call 0x2B000027  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_00CE: ldloca.s 3
  IL_00D0: ldstr 0x70022E48  // " 张战斗书页，现有 "
  IL_00D5: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_00DA: ldloca.s 3
  IL_00DC: ldarg.0
  IL_00DD: ldfld 0x04001369  // <Check>d__27::project
  IL_00E2: callvirt 0x06001B0A  // RuinaModStudio.Models.ModProject::get_CardCount
  IL_00E7: call 0x2B000006  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_00EC: ldloca.s 3
  IL_00EE: ldstr 0x70022E5E  // " 张。"
  IL_00F3: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_00F8: ldloca.s 3
  IL_00FA: call 0x0A0000CE  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::ToStringAndClear
  IL_00FF: ldnull
  IL_0100: ldloca.s 2
  IL_0102: initobj 0x1B000040
  IL_0108: ldloc.2
  IL_0109: newobj 0x0600158A  // RuinaModStudio.Services.ValidationFinding::.ctor
  IL_010E: stfld 0x04001365  // <Check>d__27::<>2__current
  IL_0113: ldarg.0
  IL_0114: ldc.i4.1
  IL_0115: stfld 0x04001364  // <Check>d__27::<>1__state
  IL_011A: ldc.i4.1
  IL_011B: stloc.0
  IL_011C: leave IL_021F
  IL_0121: ldarg.0
  IL_0122: ldc.i4.s -3
  IL_0124: stfld 0x04001364  // <Check>d__27::<>1__state
  IL_0129: ldarg.0
  IL_012A: ldfld 0x0400136C  // <Check>d__27::<p>5__3
  IL_012F: callvirt 0x0600123D  // Package::get_FrameworkDll
  IL_0134: brfalse IL_01F0
  IL_0139: ldarg.0
  IL_013A: ldfld 0x04001369  // <Check>d__27::project
  IL_013F: ldc.i4.2
  IL_0140: newarr 0x01000006  // System.String
  IL_0145: dup
  IL_0146: ldc.i4.0
  IL_0147: ldstr 0x700060C1  // "Assemblies"
  IL_014C: stelem.ref
  IL_014D: dup
  IL_014E: ldc.i4.1
  IL_014F: ldarg.0
  IL_0150: ldfld 0x0400136C  // <Check>d__27::<p>5__3
  IL_0155: callvirt 0x0600123D  // Package::get_FrameworkDll
  IL_015A: stelem.ref
  IL_015B: call 0x06000D22  // RuinaModStudio.Services.ModProjectService::ProjectPath
  IL_0160: call 0x0A0002AC  // System.IO.File::Exists
  IL_0165: brtrue IL_01F0
  IL_016A: ldarg.0
  IL_016B: ldstr 0x7001C6F1  // "warning"
  IL_0170: ldc.i4.s 43
  IL_0172: ldc.i4.2
  IL_0173: newobj 0x0A0000C7  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::.ctor
  IL_0178: stloc.s 4
  IL_017A: ldloca.s 4
  IL_017C: ldstr 0x70022E2E  // "扩展 "
  IL_0181: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_0186: ldloca.s 4
  IL_0188: ldarg.0
  IL_0189: ldfld 0x0400136C  // <Check>d__27::<p>5__3
  IL_018E: callvirt 0x06001231  // Package::get_Id
  IL_0193: call 0x0A0000CB  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_0198: ldloca.s 4
  IL_019A: ldstr 0x70022E66  // " 未在工程 Assemblies 中找到 "
  IL_019F: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_01A4: ldloca.s 4
  IL_01A6: ldarg.0
  IL_01A7: ldfld 0x0400136C  // <Check>d__27::<p>5__3
  IL_01AC: callvirt 0x0600123D  // Package::get_FrameworkDll
  IL_01B1: call 0x0A0000CB  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_01B6: ldloca.s 4
  IL_01B8: ldstr 0x70022E92  // "。若由其他 MOD 提供，请另行确认。"
  IL_01BD: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_01C2: ldloca.s 4
  IL_01C4: call 0x0A0000CE  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::ToStringAndClear
  IL_01C9: ldnull
  IL_01CA: ldloca.s 2
  IL_01CC: initobj 0x1B000040
  IL_01D2: ldloc.2
  IL_01D3: newobj 0x0600158A  // RuinaModStudio.Services.ValidationFinding::.ctor
  IL_01D8: stfld 0x04001365  // <Check>d__27::<>2__current
  IL_01DD: ldarg.0
  IL_01DE: ldc.i4.2
  IL_01DF: stfld 0x04001364  // <Check>d__27::<>1__state
  IL_01E4: ldc.i4.1
  IL_01E5: stloc.0
  IL_01E6: leave.s IL_021F
  IL_01E8: ldarg.0
  IL_01E9: ldc.i4.s -3
  IL_01EB: stfld 0x04001364  // <Check>d__27::<>1__state
  IL_01F0: ldarg.0
  IL_01F1: ldnull
  IL_01F2: stfld 0x0400136C  // <Check>d__27::<p>5__3
  IL_01F7: ldarg.0
  IL_01F8: ldfld 0x0400136B  // <Check>d__27::<>7__wrap1
  IL_01FD: callvirt 0x0A00005D  // System.Collections.IEnumerator::MoveNext
  IL_0202: brtrue IL_0045
  IL_0207: ldarg.0
  IL_0208: call 0x06001279  // <Check>d__27::<>m__Finally1
  IL_020D: ldarg.0
  IL_020E: ldnull
  IL_020F: stfld 0x0400136B  // <Check>d__27::<>7__wrap1
  IL_0214: ldc.i4.0
  IL_0215: stloc.0
  IL_0216: leave.s IL_021F
  IL_0218: ldarg.0
  IL_0219: call 0x06001277  // <Check>d__27::System.IDisposable.Dispose
  IL_021E: endfinally
  IL_021F: ldloc.0
  IL_0220: ret
.eh.fat 4 0 536 536 7 0
.end

.method 0x06001279 <Check>d__27::<>m__Finally1
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldc.i4.m1
  IL_0002: stfld 0x04001364  // <Check>d__27::<>1__state
  IL_0007: ldarg.0
  IL_0008: ldfld 0x0400136B  // <Check>d__27::<>7__wrap1
  IL_000D: brfalse.s IL_001A
  IL_000F: ldarg.0
  IL_0010: ldfld 0x0400136B  // <Check>d__27::<>7__wrap1
  IL_0015: callvirt 0x0A00005F  // System.IDisposable::Dispose
  IL_001A: ret
.end

.method 0x0600127A <Check>d__27::System.Collections.Generic.IEnumerator<RuinaModStudio.Services.ValidationFinding>.get_Current
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04001365  // <Check>d__27::<>2__current
  IL_0006: ret
.end

.method 0x0600127D <Check>d__27::System.Collections.Generic.IEnumerable<RuinaModStudio.Services.ValidationFinding>.GetEnumerator
.header 0x3013 2 0x110004c3
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04001364  // <Check>d__27::<>1__state
  IL_0006: ldc.i4.s -2
  IL_0008: bne.un.s IL_0022
  IL_000A: ldarg.0
  IL_000B: ldfld 0x04001366  // <Check>d__27::<>l__initialThreadId
  IL_0010: call 0x0A0004E5  // System.Environment::get_CurrentManagedThreadId
  IL_0015: bne.un.s IL_0022
  IL_0017: ldarg.0
  IL_0018: ldc.i4.0
  IL_0019: stfld 0x04001364  // <Check>d__27::<>1__state
  IL_001E: ldarg.0
  IL_001F: stloc.0
  IL_0020: br.s IL_0029
  IL_0022: ldc.i4.0
  IL_0023: newobj 0x06001276  // <Check>d__27::.ctor
  IL_0028: stloc.0
  IL_0029: ldloc.0
  IL_002A: ldarg.0
  IL_002B: ldfld 0x0400136A  // <Check>d__27::<>3__project
  IL_0030: stfld 0x04001369  // <Check>d__27::project
  IL_0035: ldloc.0
  IL_0036: ldarg.0
  IL_0037: ldfld 0x04001368  // <Check>d__27::<>3__packages
  IL_003C: stfld 0x04001367  // <Check>d__27::packages
  IL_0041: ldloc.0
  IL_0042: ret
.end

.method 0x0600127E <Check>d__27::System.Collections.IEnumerable.GetEnumerator
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x0600127D  // <Check>d__27::System.Collections.Generic.IEnumerable<RuinaModStudio.Services.ValidationFinding>.GetEnumerator
  IL_0006: ret
.end
