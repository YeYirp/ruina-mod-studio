
.method 0x06001670 RuinaModStudio.Services.PortableUpdate::LogFile
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldstr 0x70021DAE  // "RuinaData"
  IL_0006: ldstr 0x70028738  // "Logs"
  IL_000B: ldstr 0x70028904  // "portable-update.txt"
  IL_0010: call 0x0A00045F  // System.IO.Path::Combine
  IL_0015: ret
.end

.method 0x06001671 RuinaModStudio.Services.PortableUpdate::Releases
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldstr 0x70021DAE  // "RuinaData"
  IL_0006: ldstr 0x700285B6  // "Backups"
  IL_000B: ldstr 0x700285D6  // "Releases"
  IL_0010: call 0x0A00045F  // System.IO.Path::Combine
  IL_0015: ret
.end

.method 0x06001672 RuinaModStudio.Services.PortableUpdate::Fingerprint
.header 0x301b 1 0x110003c1
  IL_0000: ldarg.0
  IL_0001: call 0x0A0002FD  // System.IO.File::OpenRead
  IL_0006: stloc.0
  IL_0007: ldloc.0
  IL_0008: call 0x0A0008E2  // System.Security.Cryptography.SHA256::HashData
  IL_000D: call 0x0A0007FD  // System.Convert::ToHexString
  IL_0012: stloc.1
  IL_0013: leave.s IL_001F
  IL_0015: ldloc.0
  IL_0016: brfalse.s IL_001E
  IL_0018: ldloc.0
  IL_0019: callvirt 0x0A00005F  // System.IDisposable::Dispose
  IL_001E: endfinally
  IL_001F: ldloc.1
  IL_0020: ret
.eh.small 2 7 14 21 10 0
.end

.method 0x06001673 RuinaModStudio.Services.PortableUpdate::CheckData
.header 0x301b 3 0x1100050a
  IL_0000: ldarg.0
  IL_0001: ldstr 0x70021DAE  // "RuinaData"
  IL_0006: ldstr 0x7002892C  // "settings.json"
  IL_000B: call 0x0A000474  // System.IO.Path::Combine
  IL_0010: stloc.0
  IL_0011: ldloc.0
  IL_0012: call 0x06000CF6  // RuinaModStudio.Services.ModProjectService::RequireWritableDestination
  IL_0017: ldloc.0
  IL_0018: call 0x0A0002AC  // System.IO.File::Exists
  IL_001D: brtrue.s IL_0020
  IL_001F: ret
  IL_0020: ldloc.0
  IL_0021: call 0x0A0002FD  // System.IO.File::OpenRead
  IL_0026: stloc.1
  IL_0027: ldloc.1
  IL_0028: callvirt 0x0A0008D5  // System.IO.Stream::get_Length
  IL_002D: ldc.i4 1048576
  IL_0032: conv.i8
  IL_0033: bgt.s IL_003E
  IL_0035: ldloc.1
  IL_0036: ldnull
  IL_0037: call 0x2B0005CF  // System.Text.Json.JsonSerializer::Deserialize
  IL_003C: brtrue.s IL_0049
  IL_003E: ldstr 0x70028948  // "偏好设置过大或损坏，请先检查 RuinaData。"
  IL_0043: newobj 0x0A0001F7  // System.IO.InvalidDataException::.ctor
  IL_0048: throw
  IL_0049: leave.s IL_0055
  IL_004B: ldloc.1
  IL_004C: brfalse.s IL_0054
  IL_004E: ldloc.1
  IL_004F: callvirt 0x0A00005F  // System.IDisposable::Dispose
  IL_0054: endfinally
  IL_0055: ret
.eh.small 2 39 36 75 10 0
.end

.method 0x06001674 RuinaModStudio.Services.PortableUpdate::Inspect
.header 0x301b 5 0x1100050b
  IL_0000: ldsfld 0x040014CE  // RuinaModStudio.Services.PortableUpdate::Files
  IL_0005: stloc.3
  IL_0006: ldc.i4.0
  IL_0007: stloc.s 4
  IL_0009: br.s IL_0069
  IL_000B: ldloc.3
  IL_000C: ldloc.s 4
  IL_000E: ldelem.ref
  IL_000F: stloc.s 5
  IL_0011: ldarg.0
  IL_0012: ldloc.s 5
  IL_0014: call 0x0A00010B  // System.IO.Path::Combine
  IL_0019: dup
  IL_001A: call 0x06000CF6  // RuinaModStudio.Services.ModProjectService::RequireWritableDestination
  IL_001F: newobj 0x0A000465  // System.IO.FileInfo::.ctor
  IL_0024: call 0x0A000466  // System.IO.FileInfo::get_Length
  IL_0029: stloc.s 6
  IL_002B: ldloc.s 6
  IL_002D: ldc.i4.0
  IL_002E: conv.i8
  IL_002F: ble.s IL_0051
  IL_0031: ldloc.s 6
  IL_0033: ldloc.s 5
  IL_0035: ldstr 0x7000E723  // "RELEASE-MANIFEST.txt"
  IL_003A: call 0x0A000062  // System.String::op_Equality
  IL_003F: brtrue.s IL_0049
  IL_0041: ldc.i4 367001600
  IL_0046: conv.i8
  IL_0047: br.s IL_004F
  IL_0049: ldc.i4 16384
  IL_004E: conv.i8
  IL_004F: ble.s IL_0063
  IL_0051: ldstr 0x7002897C  // "发行文件大小异常。"
  IL_0056: ldloc.s 5
  IL_0058: call 0x0A0000DE  // System.String::Concat
  IL_005D: newobj 0x0A0001F7  // System.IO.InvalidDataException::.ctor
  IL_0062: throw
  IL_0063: ldloc.s 4
  IL_0065: ldc.i4.1
  IL_0066: add
  IL_0067: stloc.s 4
  IL_0069: ldloc.s 4
  IL_006B: ldloc.3
  IL_006C: ldlen
  IL_006D: conv.i4
  IL_006E: blt.s IL_000B
  IL_0070: ldarg.0
  IL_0071: ldstr 0x7000E723  // "RELEASE-MANIFEST.txt"
  IL_0076: call 0x0A00010B  // System.IO.Path::Combine
  IL_007B: stloc.0
  IL_007C: call 0x0A0005B2  // System.StringComparer::get_Ordinal
  IL_0081: newobj 0x0A0008F6  // ::.ctor
  IL_0086: stloc.1
  IL_0087: ldloc.0
  IL_0088: call 0x0A000C3C  // System.IO.File::ReadAllLines
  IL_008D: stloc.3
  IL_008E: ldc.i4.0
  IL_008F: stloc.s 4
  IL_0091: br.s IL_00CA
  IL_0093: ldloc.3
  IL_0094: ldloc.s 4
  IL_0096: ldelem.ref
  IL_0097: ldc.i4.s 61
  IL_0099: ldc.i4.2
  IL_009A: ldc.i4.0
  IL_009B: callvirt 0x0A0008F9  // System.String::Split
  IL_00A0: stloc.s 7
  IL_00A2: ldloc.s 7
  IL_00A4: ldlen
  IL_00A5: conv.i4
  IL_00A6: ldc.i4.2
  IL_00A7: bne.un.s IL_00B9
  IL_00A9: ldloc.1
  IL_00AA: ldloc.s 7
  IL_00AC: ldc.i4.0
  IL_00AD: ldelem.ref
  IL_00AE: ldloc.s 7
  IL_00B0: ldc.i4.1
  IL_00B1: ldelem.ref
  IL_00B2: callvirt 0x0A0002CF  // ::TryAdd
  IL_00B7: brtrue.s IL_00C4
  IL_00B9: ldstr 0x70028990  // "便携包清单无效。"
  IL_00BE: newobj 0x0A0001F7  // System.IO.InvalidDataException::.ctor
  IL_00C3: throw
  IL_00C4: ldloc.s 4
  IL_00C6: ldc.i4.1
  IL_00C7: add
  IL_00C8: stloc.s 4
  IL_00CA: ldloc.s 4
  IL_00CC: ldloc.3
  IL_00CD: ldlen
  IL_00CE: conv.i4
  IL_00CF: blt.s IL_0093
  IL_00D1: ldloc.1
  IL_00D2: ldstr 0x700289A2  // "ProductVersion"
  IL_00D7: call 0x2B00006D  // System.Collections.Generic.CollectionExtensions::GetValueOrDefault
  IL_00DC: ldstr 0x70020D0F  // "1.0.0"
  IL_00E1: call 0x0A0002BE  // System.String::op_Inequality
  IL_00E6: brtrue.s IL_012D
  IL_00E8: ldloc.1
  IL_00E9: ldstr 0x700289C0  // "Executable"
  IL_00EE: call 0x2B00006D  // System.Collections.Generic.CollectionExtensions::GetValueOrDefault
  IL_00F3: ldstr 0x700289D6  // "RuinaModStudio.exe"
  IL_00F8: call 0x0A0002BE  // System.String::op_Inequality
  IL_00FD: brtrue.s IL_012D
  IL_00FF: ldloc.1
  IL_0100: ldstr 0x700289FC  // "RID"
  IL_0105: call 0x2B00006D  // System.Collections.Generic.CollectionExtensions::GetValueOrDefault
  IL_010A: ldstr 0x70028A04  // "win-x64"
  IL_010F: call 0x0A0002BE  // System.String::op_Inequality
  IL_0114: brtrue.s IL_012D
  IL_0116: ldloc.1
  IL_0117: ldstr 0x70028648  // "Runtime"
  IL_011C: call 0x2B00006D  // System.Collections.Generic.CollectionExtensions::GetValueOrDefault
  IL_0121: ldstr 0x70028A14  // "Self-contained"
  IL_0126: call 0x0A0002BE  // System.String::op_Inequality
  IL_012B: br.s IL_012E
  IL_012D: ldc.i4.1
  IL_012E: stloc.s 8
  IL_0130: ldloc.s 8
  IL_0132: brtrue.s IL_016C
  IL_0134: ldloc.1
  IL_0135: ldstr 0x70028A32  // "Edition"
  IL_013A: call 0x2B00006D  // System.Collections.Generic.CollectionExtensions::GetValueOrDefault
  IL_013F: stloc.s 9
  IL_0141: ldloc.s 9
  IL_0143: ldstr 0x70028A42  // "lite"
  IL_0148: call 0x0A000062  // System.String::op_Equality
  IL_014D: brtrue.s IL_015D
  IL_014F: ldloc.s 9
  IL_0151: ldstr 0x70028A4C  // "standard"
  IL_0156: call 0x0A000062  // System.String::op_Equality
  IL_015B: brfalse.s IL_0162
  IL_015D: ldc.i4.1
  IL_015E: stloc.s 10
  IL_0160: br.s IL_0165
  IL_0162: ldc.i4.0
  IL_0163: stloc.s 10
  IL_0165: ldloc.s 10
  IL_0167: ldc.i4.0
  IL_0168: ceq
  IL_016A: stloc.s 8
  IL_016C: ldloc.s 8
  IL_016E: brtrue.s IL_01B4
  IL_0170: ldloc.1
  IL_0171: ldstr 0x70028A5E  // "DataFormat"
  IL_0176: call 0x2B00006D  // System.Collections.Generic.CollectionExtensions::GetValueOrDefault
  IL_017B: ldstr 0x70004E52  // "1"
  IL_0180: call 0x0A0002BE  // System.String::op_Inequality
  IL_0185: brtrue.s IL_01B4
  IL_0187: ldloc.1
  IL_0188: ldstr 0x70028A74  // "BuildUtc"
  IL_018D: call 0x2B00006D  // System.Collections.Generic.CollectionExtensions::GetValueOrDefault
  IL_0192: ldstr 0x700007AA  // "O"
  IL_0197: call 0x0A000170  // System.Globalization.CultureInfo::get_InvariantCulture
  IL_019C: ldc.i4 128
  IL_01A1: ldloca.s 2
  IL_01A3: call 0x0A000C3D  // System.DateTime::TryParseExact
  IL_01A8: brfalse.s IL_01B4
  IL_01AA: ldloca.s 2
  IL_01AC: call 0x0A000C3E  // System.DateTime::get_Kind
  IL_01B1: ldc.i4.1
  IL_01B2: beq.s IL_01BF
  IL_01B4: ldstr 0x70028A86  // "需要含构建日期、兼容数据格式 1 的 V1.0 Windows x64 便携包。"
  IL_01B9: newobj 0x0A0001F7  // System.IO.InvalidDataException::.ctor
  IL_01BE: throw
  IL_01BF: ldsfld 0x040014CE  // RuinaModStudio.Services.PortableUpdate::Files
  IL_01C4: ldsfld 0x040014D7  // <>c::<>9__9_0
  IL_01C9: dup
  IL_01CA: brtrue.s IL_01E3
  IL_01CC: pop
  IL_01CD: ldsfld 0x040014D6  // <>c::<>9
  IL_01D2: ldftn 0x060016A6  // <>c::<Inspect>b__9_0
  IL_01D8: newobj 0x0A0000B3  // ::.ctor
  IL_01DD: dup
  IL_01DE: stsfld 0x040014D7  // <>c::<>9__9_0
  IL_01E3: call 0x2B000002  // System.Linq.Enumerable::Where
  IL_01E8: callvirt 0x0A00028A  // ::GetEnumerator
  IL_01ED: stloc.s 11
  IL_01EF: br.s IL_0248
  IL_01F1: ldloc.s 11
  IL_01F3: callvirt 0x0A00028B  // ::get_Current
  IL_01F8: stloc.s 12
  IL_01FA: ldarg.0
  IL_01FB: ldloc.s 12
  IL_01FD: call 0x0A00010B  // System.IO.Path::Combine
  IL_0202: call 0x06001672  // RuinaModStudio.Services.PortableUpdate::Fingerprint
  IL_0207: ldloc.1
  IL_0208: ldloc.s 12
  IL_020A: ldstr 0x700289D6  // "RuinaModStudio.exe"
  IL_020F: call 0x0A000062  // System.String::op_Equality
  IL_0214: brtrue.s IL_0224
  IL_0216: ldstr 0x70028AD8  // "SHA256."
  IL_021B: ldloc.s 12
  IL_021D: call 0x0A0000DE  // System.String::Concat
  IL_0222: br.s IL_0229
  IL_0224: ldstr 0x70028AE8  // "SHA256"
  IL_0229: call 0x2B00006D  // System.Collections.Generic.CollectionExtensions::GetValueOrDefault
  IL_022E: ldc.i4.5
  IL_022F: callvirt 0x0A000468  // System.String::Equals
  IL_0234: brtrue.s IL_0248
  IL_0236: ldstr 0x70028AF6  // "发行文件校验不一致。"
  IL_023B: ldloc.s 12
  IL_023D: call 0x0A0000DE  // System.String::Concat
  IL_0242: newobj 0x0A0001F7  // System.IO.InvalidDataException::.ctor
  IL_0247: throw
  IL_0248: ldloc.s 11
  IL_024A: callvirt 0x0A00005D  // System.Collections.IEnumerator::MoveNext
  IL_024F: brtrue.s IL_01F1
  IL_0251: leave.s IL_025F
  IL_0253: ldloc.s 11
  IL_0255: brfalse.s IL_025E
  IL_0257: ldloc.s 11
  IL_0259: callvirt 0x0A00005F  // System.IDisposable::Dispose
  IL_025E: endfinally
  IL_025F: ldloc.1
  IL_0260: ldstr 0x70028A32  // "Edition"
  IL_0265: callvirt 0x0A00047B  // ::get_Item
  IL_026A: ldloc.2
  IL_026B: ldloc.0
  IL_026C: call 0x06001672  // RuinaModStudio.Services.PortableUpdate::Fingerprint
  IL_0271: newobj 0x0600167D  // Release::.ctor
  IL_0276: ret
.eh.small 2 495 100 595 12 0
.end

.method 0x06001675 RuinaModStudio.Services.PortableUpdate::CopyFiles
.header 0x3013 3 0x1100050c
  IL_0000: ldsfld 0x040014CE  // RuinaModStudio.Services.PortableUpdate::Files
  IL_0005: stloc.0
  IL_0006: ldc.i4.0
  IL_0007: stloc.1
  IL_0008: br.s IL_002E
  IL_000A: ldloc.0
  IL_000B: ldloc.1
  IL_000C: ldelem.ref
  IL_000D: stloc.2
  IL_000E: ldarg.1
  IL_000F: ldloc.2
  IL_0010: call 0x0A00010B  // System.IO.Path::Combine
  IL_0015: stloc.3
  IL_0016: ldloc.3
  IL_0017: call 0x06000CF6  // RuinaModStudio.Services.ModProjectService::RequireWritableDestination
  IL_001C: ldarg.0
  IL_001D: ldloc.2
  IL_001E: call 0x0A00010B  // System.IO.Path::Combine
  IL_0023: ldloc.3
  IL_0024: ldc.i4.0
  IL_0025: call 0x0A000AD6  // System.IO.File::Copy
  IL_002A: ldloc.1
  IL_002B: ldc.i4.1
  IL_002C: add
  IL_002D: stloc.1
  IL_002E: ldloc.1
  IL_002F: ldloc.0
  IL_0030: ldlen
  IL_0031: conv.i4
  IL_0032: blt.s IL_000A
  IL_0034: ret
.end

.method 0x06001676 RuinaModStudio.Services.PortableUpdate::Extract
.header 0x301b 4 0x1100050d
  IL_0000: newobj 0x060016A7  // <>c__DisplayClass11_0::.ctor
  IL_0005: stloc.0
  IL_0006: ldarg.0
  IL_0007: call 0x0A0002FD  // System.IO.File::OpenRead
  IL_000C: stloc.1
  IL_000D: ldloc.1
  IL_000E: callvirt 0x0A0008D5  // System.IO.Stream::get_Length
  IL_0013: ldc.i4 209715200
  IL_0018: conv.i8
  IL_0019: bgt.s IL_0034
  IL_001B: ldloc.1
  IL_001C: call 0x0A0008E2  // System.Security.Cryptography.SHA256::HashData
  IL_0021: call 0x0A0007FD  // System.Convert::ToHexString
  IL_0026: ldarg.1
  IL_0027: callvirt 0x0A000108  // System.String::Trim
  IL_002C: ldc.i4.5
  IL_002D: callvirt 0x0A000468  // System.String::Equals
  IL_0032: brtrue.s IL_003F
  IL_0034: ldstr 0x70028B0C  // "请检查便携 ZIP 大小及来自可信发布来源的 SHA-256。"
  IL_0039: newobj 0x0A0001F7  // System.IO.InvalidDataException::.ctor
  IL_003E: throw
  IL_003F: ldloc.1
  IL_0040: ldc.i4.0
  IL_0041: conv.i8
  IL_0042: callvirt 0x0A0008E3  // System.IO.Stream::set_Position
  IL_0047: ldloc.0
  IL_0048: ldloc.1
  IL_0049: ldc.i4.0
  IL_004A: newobj 0x0A00095D  // System.IO.Compression.ZipArchive::.ctor
  IL_004F: stfld 0x040014D8  // <>c__DisplayClass11_0::archive
  IL_0054: ldloc.0
  IL_0055: ldfld 0x040014D8  // <>c__DisplayClass11_0::archive
  IL_005A: callvirt 0x0A0008BA  // System.IO.Compression.ZipArchive::get_Entries
  IL_005F: callvirt 0x0A000922  // ::get_Count
  IL_0064: ldsfld 0x040014CE  // RuinaModStudio.Services.PortableUpdate::Files
  IL_0069: ldlen
  IL_006A: conv.i4
  IL_006B: bne.un.s IL_0085
  IL_006D: ldsfld 0x040014CE  // RuinaModStudio.Services.PortableUpdate::Files
  IL_0072: ldloc.0
  IL_0073: ldftn 0x060016A8  // <>c__DisplayClass11_0::<Extract>b__0
  IL_0079: newobj 0x0A0000B3  // ::.ctor
  IL_007E: call 0x2B00002E  // System.Linq.Enumerable::Any
  IL_0083: brfalse.s IL_0090
  IL_0085: ldstr 0x70028B4C  // "请选择完整的便携 ZIP，只应包含七个发行文件。"
  IL_008A: newobj 0x0A0001F7  // System.IO.InvalidDataException::.ctor
  IL_008F: throw
  IL_0090: ldc.i4 367001600
  IL_0095: conv.i8
  IL_0096: stloc.2
  IL_0097: ldsfld 0x040014CE  // RuinaModStudio.Services.PortableUpdate::Files
  IL_009C: stloc.3
  IL_009D: ldc.i4.0
  IL_009E: stloc.s 4
  IL_00A0: br IL_017F
  IL_00A5: ldloc.3
  IL_00A6: ldloc.s 4
  IL_00A8: ldelem.ref
  IL_00A9: stloc.s 5
  IL_00AB: ldloc.0
  IL_00AC: ldfld 0x040014D8  // <>c__DisplayClass11_0::archive
  IL_00B1: ldloc.s 5
  IL_00B3: callvirt 0x0A00096F  // System.IO.Compression.ZipArchive::GetEntry
  IL_00B8: stloc.s 6
  IL_00BA: ldloc.s 6
  IL_00BC: callvirt 0x0A0008C0  // System.IO.Compression.ZipArchiveEntry::get_Length
  IL_00C1: ldc.i4.0
  IL_00C2: conv.i8
  IL_00C3: ble.s IL_00CF
  IL_00C5: ldloc.s 6
  IL_00C7: callvirt 0x0A0008C0  // System.IO.Compression.ZipArchiveEntry::get_Length
  IL_00CC: ldloc.2
  IL_00CD: ble.s IL_00DA
  IL_00CF: ldstr 0x70028B7E  // "解压大小异常。"
  IL_00D4: newobj 0x0A0001F7  // System.IO.InvalidDataException::.ctor
  IL_00D9: throw
  IL_00DA: ldloc.2
  IL_00DB: ldloc.s 6
  IL_00DD: callvirt 0x0A0008C0  // System.IO.Compression.ZipArchiveEntry::get_Length
  IL_00E2: sub
  IL_00E3: stloc.2
  IL_00E4: ldloc.s 6
  IL_00E6: callvirt 0x0A0008C8  // System.IO.Compression.ZipArchiveEntry::Open
  IL_00EB: stloc.s 7
  IL_00ED: ldarg.2
  IL_00EE: ldloc.s 5
  IL_00F0: call 0x0A00010B  // System.IO.Path::Combine
  IL_00F5: ldc.i4.1
  IL_00F6: ldc.i4.2
  IL_00F7: call 0x0A000C3F  // System.IO.File::Open
  IL_00FC: stloc.s 8
  IL_00FE: ldc.i4 81920
  IL_0103: newarr 0x010001C0  // System.Byte
  IL_0108: stloc.s 9
  IL_010A: ldloc.s 6
  IL_010C: callvirt 0x0A0008C0  // System.IO.Compression.ZipArchiveEntry::get_Length
  IL_0111: stloc.s 10
  IL_0113: br.s IL_0144
  IL_0115: ldloc.s 9
  IL_0117: ldlen
  IL_0118: conv.i4
  IL_0119: conv.i8
  IL_011A: ldloc.s 10
  IL_011C: call 0x0A000924  // System.Math::Min
  IL_0121: conv.i4
  IL_0122: stloc.s 11
  IL_0124: ldloc.s 7
  IL_0126: ldloc.s 9
  IL_0128: ldc.i4.0
  IL_0129: ldloc.s 11
  IL_012B: callvirt 0x0A000925  // System.IO.Stream::ReadExactly
  IL_0130: ldloc.s 8
  IL_0132: ldloc.s 9
  IL_0134: ldc.i4.0
  IL_0135: ldloc.s 11
  IL_0137: callvirt 0x0A0008CA  // System.IO.Stream::Write
  IL_013C: ldloc.s 10
  IL_013E: ldloc.s 11
  IL_0140: conv.i8
  IL_0141: sub
  IL_0142: stloc.s 10
  IL_0144: ldloc.s 10
  IL_0146: ldc.i4.0
  IL_0147: conv.i8
  IL_0148: bgt.s IL_0115
  IL_014A: ldloc.s 7
  IL_014C: callvirt 0x0A000926  // System.IO.Stream::ReadByte
  IL_0151: ldc.i4.m1
  IL_0152: beq.s IL_015F
  IL_0154: ldstr 0x70028B8E  // "发行文件长度异常。"
  IL_0159: newobj 0x0A0001F7  // System.IO.InvalidDataException::.ctor
  IL_015E: throw
  IL_015F: leave.s IL_0179
  IL_0161: ldloc.s 8
  IL_0163: brfalse.s IL_016C
  IL_0165: ldloc.s 8
  IL_0167: callvirt 0x0A00005F  // System.IDisposable::Dispose
  IL_016C: endfinally
  IL_016D: ldloc.s 7
  IL_016F: brfalse.s IL_0178
  IL_0171: ldloc.s 7
  IL_0173: callvirt 0x0A00005F  // System.IDisposable::Dispose
  IL_0178: endfinally
  IL_0179: ldloc.s 4
  IL_017B: ldc.i4.1
  IL_017C: add
  IL_017D: stloc.s 4
  IL_017F: ldloc.s 4
  IL_0181: ldloc.3
  IL_0182: ldlen
  IL_0183: conv.i4
  IL_0184: blt IL_00A5
  IL_0189: leave.s IL_01A9
  IL_018B: ldloc.0
  IL_018C: ldfld 0x040014D8  // <>c__DisplayClass11_0::archive
  IL_0191: brfalse.s IL_019E
  IL_0193: ldloc.0
  IL_0194: ldfld 0x040014D8  // <>c__DisplayClass11_0::archive
  IL_0199: callvirt 0x0A00005F  // System.IDisposable::Dispose
  IL_019E: endfinally
  IL_019F: ldloc.1
  IL_01A0: brfalse.s IL_01A8
  IL_01A2: ldloc.1
  IL_01A3: callvirt 0x0A00005F  // System.IDisposable::Dispose
  IL_01A8: endfinally
  IL_01A9: ret
.eh.fat 2 254 99 353 12 0
.eh.fat 2 237 128 365 12 0
.eh.fat 2 84 311 395 20 0
.eh.fat 2 13 402 415 10 0
.end

.method 0x06001677 RuinaModStudio.Services.PortableUpdate::Prepare
.header 0x301b 4 0x1100050e
  IL_0000: ldarg.0
  IL_0001: call 0x0A0000DA  // System.IO.Path::GetFullPath
  IL_0006: call 0x0A000537  // System.IO.Path::TrimEndingDirectorySeparator
  IL_000B: starg.s 0
  IL_000D: ldarg.0
  IL_000E: call 0x06001673  // RuinaModStudio.Services.PortableUpdate::CheckData
  IL_0013: ldarg.0
  IL_0014: call 0x06001674  // RuinaModStudio.Services.PortableUpdate::Inspect
  IL_0019: stloc.0
  IL_001A: ldarg.0
  IL_001B: call 0x06001671  // RuinaModStudio.Services.PortableUpdate::Releases
  IL_0020: ldloca.s 3
  IL_0022: ldc.i4.1
  IL_0023: ldc.i4.2
  IL_0024: call 0x0A0000C7  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::.ctor
  IL_0029: ldloca.s 3
  IL_002B: call 0x0A000B29  // System.DateTime::get_UtcNow
  IL_0030: ldstr 0x70028BA2  // "yyyyMMdd-HHmmss"
  IL_0035: call 0x2B000004  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_003A: ldloca.s 3
  IL_003C: ldstr 0x700036C2  // "-"
  IL_0041: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_0046: ldloca.s 3
  IL_0048: call 0x0A0000FF  // System.Guid::NewGuid
  IL_004D: ldstr 0x700014BB  // "N"
  IL_0052: call 0x2B000010  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_0057: ldloca.s 3
  IL_0059: call 0x0A0000CE  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::ToStringAndClear
  IL_005E: call 0x0A00010B  // System.IO.Path::Combine
  IL_0063: stloc.1
  IL_0064: ldloc.1
  IL_0065: ldstr 0x70028BC2  // "Incoming"
  IL_006A: call 0x0A00010B  // System.IO.Path::Combine
  IL_006F: stloc.2
  IL_0070: ldloc.2
  IL_0071: call 0x06001646  // RuinaModStudio.Services.PortableLayout::Ensure
  IL_0076: pop
  IL_0077: ldarg.2
  IL_0078: brfalse.s IL_0084
  IL_007A: ldarg.1
  IL_007B: ldarg.2
  IL_007C: ldloc.2
  IL_007D: call 0x06001676  // RuinaModStudio.Services.PortableUpdate::Extract
  IL_0082: br.s IL_00B6
  IL_0084: ldarg.1
  IL_0085: call 0x0A0000DA  // System.IO.Path::GetFullPath
  IL_008A: call 0x0A000414  // System.IO.Path::GetDirectoryName
  IL_008F: ldarg.0
  IL_0090: call 0x06001671  // RuinaModStudio.Services.PortableUpdate::Releases
  IL_0095: ldc.i4.5
  IL_0096: call 0x0A0000EA  // System.String::Equals
  IL_009B: brtrue.s IL_00A8
  IL_009D: ldstr 0x70028BD4  // "请选择本机保留的便携版回退副本。"
  IL_00A2: newobj 0x0A00031A  // System.IO.IOException::.ctor
  IL_00A7: throw
  IL_00A8: ldarg.1
  IL_00A9: call 0x06001674  // RuinaModStudio.Services.PortableUpdate::Inspect
  IL_00AE: pop
  IL_00AF: ldarg.1
  IL_00B0: ldloc.2
  IL_00B1: call 0x06001675  // RuinaModStudio.Services.PortableUpdate::CopyFiles
  IL_00B6: ldloc.2
  IL_00B7: call 0x06001674  // RuinaModStudio.Services.PortableUpdate::Inspect
  IL_00BC: stloc.s 4
  IL_00BE: ldloc.0
  IL_00BF: ldloc.s 4
  IL_00C1: call 0x06001688  // Release::op_Equality
  IL_00C6: brfalse.s IL_00D3
  IL_00C8: ldstr 0x70028BF6  // "已是同一份构建。"
  IL_00CD: newobj 0x0A0001F7  // System.IO.InvalidDataException::.ctor
  IL_00D2: throw
  IL_00D3: ldarg.0
  IL_00D4: ldloc.1
  IL_00D5: call 0x06001675  // RuinaModStudio.Services.PortableUpdate::CopyFiles
  IL_00DA: ldloc.1
  IL_00DB: call 0x06001674  // RuinaModStudio.Services.PortableUpdate::Inspect
  IL_00E0: ldloc.0
  IL_00E1: call 0x06001687  // Release::op_Inequality
  IL_00E6: brfalse.s IL_00F3
  IL_00E8: ldstr 0x70028C08  // "备份期间便携文件发生变化，请重试。"
  IL_00ED: newobj 0x0A00031A  // System.IO.IOException::.ctor
  IL_00F2: throw
  IL_00F3: ldarg.0
  IL_00F4: ldloc.1
  IL_00F5: ldloc.0
  IL_00F6: ldloc.s 4
  IL_00F8: newobj 0x0600168F  // Plan::.ctor
  IL_00FD: stloc.s 5
  IL_00FF: leave.s IL_010A
  IL_0101: pop
  IL_0102: ldloc.1
  IL_0103: call 0x06001678  // RuinaModStudio.Services.PortableUpdate::Discard
  IL_0108: rethrow
  IL_010A: ldloc.s 5
  IL_010C: ret
.eh.small 0 119 138 257 9 16777217
.end

.method 0x06001678 RuinaModStudio.Services.PortableUpdate::Discard
.header 0x301b 5 0x1100050f
  IL_0000: ldc.i4.2
  IL_0001: newarr 0x01000006  // System.String
  IL_0006: dup
  IL_0007: ldc.i4.0
  IL_0008: ldarg.0
  IL_0009: ldstr 0x70028BC2  // "Incoming"
  IL_000E: call 0x0A00010B  // System.IO.Path::Combine
  IL_0013: stelem.ref
  IL_0014: dup
  IL_0015: ldc.i4.1
  IL_0016: ldarg.0
  IL_0017: stelem.ref
  IL_0018: stloc.0
  IL_0019: ldc.i4.0
  IL_001A: stloc.1
  IL_001B: br.s IL_0064
  IL_001D: ldloc.0
  IL_001E: ldloc.1
  IL_001F: ldelem.ref
  IL_0020: stloc.2
  IL_0021: ldloc.2
  IL_0022: call 0x06000CF6  // RuinaModStudio.Services.ModProjectService::RequireWritableDestination
  IL_0027: ldsfld 0x040014CE  // RuinaModStudio.Services.PortableUpdate::Files
  IL_002C: stloc.3
  IL_002D: ldc.i4.0
  IL_002E: stloc.s 4
  IL_0030: br.s IL_004B
  IL_0032: ldloc.3
  IL_0033: ldloc.s 4
  IL_0035: ldelem.ref
  IL_0036: stloc.s 5
  IL_0038: ldloc.2
  IL_0039: ldloc.s 5
  IL_003B: call 0x0A00010B  // System.IO.Path::Combine
  IL_0040: call 0x0A00053D  // System.IO.File::Delete
  IL_0045: ldloc.s 4
  IL_0047: ldc.i4.1
  IL_0048: add
  IL_0049: stloc.s 4
  IL_004B: ldloc.s 4
  IL_004D: ldloc.3
  IL_004E: ldlen
  IL_004F: conv.i4
  IL_0050: blt.s IL_0032
  IL_0052: ldloc.2
  IL_0053: call 0x0A00090B  // System.IO.Directory::Delete
  IL_0058: leave.s IL_0060
  IL_005A: pop
  IL_005B: leave.s IL_0060
  IL_005D: pop
  IL_005E: leave.s IL_0060
  IL_0060: ldloc.1
  IL_0061: ldc.i4.1
  IL_0062: add
  IL_0063: stloc.1
  IL_0064: ldloc.1
  IL_0065: ldloc.0
  IL_0066: ldlen
  IL_0067: conv.i4
  IL_0068: blt.s IL_001D
  IL_006A: ret
.eh.small 0 33 57 90 3 16777524
.eh.small 0 33 57 93 3 16777545
.end

.method 0x06001679 RuinaModStudio.Services.PortableUpdate::Apply
.header 0x301b 5 0x11000510
  IL_0000: newobj 0x060016A9  // <>c__DisplayClass14_0::.ctor
  IL_0005: stloc.0
  IL_0006: ldloc.0
  IL_0007: ldarg.0
  IL_0008: stfld 0x040014D9  // <>c__DisplayClass14_0::plan
  IL_000D: ldloc.0
  IL_000E: ldfld 0x040014D9  // <>c__DisplayClass14_0::plan
  IL_0013: callvirt 0x06001691  // Plan::get_Root
  IL_0018: stloc.1
  IL_0019: ldloc.1
  IL_001A: call 0x06001673  // RuinaModStudio.Services.PortableUpdate::CheckData
  IL_001F: ldloc.0
  IL_0020: ldfld 0x040014D9  // <>c__DisplayClass14_0::plan
  IL_0025: callvirt 0x06001693  // Plan::get_Backup
  IL_002A: call 0x06001674  // RuinaModStudio.Services.PortableUpdate::Inspect
  IL_002F: ldloc.0
  IL_0030: ldfld 0x040014D9  // <>c__DisplayClass14_0::plan
  IL_0035: callvirt 0x06001695  // Plan::get_Current
  IL_003A: call 0x06001687  // Release::op_Inequality
  IL_003F: brtrue.s IL_007B
  IL_0041: ldloc.1
  IL_0042: call 0x06001674  // RuinaModStudio.Services.PortableUpdate::Inspect
  IL_0047: ldloc.0
  IL_0048: ldfld 0x040014D9  // <>c__DisplayClass14_0::plan
  IL_004D: callvirt 0x06001695  // Plan::get_Current
  IL_0052: call 0x06001687  // Release::op_Inequality
  IL_0057: brtrue.s IL_007B
  IL_0059: ldloc.0
  IL_005A: ldfld 0x040014D9  // <>c__DisplayClass14_0::plan
  IL_005F: callvirt 0x06001699  // Plan::get_Incoming
  IL_0064: call 0x06001674  // RuinaModStudio.Services.PortableUpdate::Inspect
  IL_0069: ldloc.0
  IL_006A: ldfld 0x040014D9  // <>c__DisplayClass14_0::plan
  IL_006F: callvirt 0x06001697  // Plan::get_Next
  IL_0074: call 0x06001687  // Release::op_Inequality
  IL_0079: brfalse.s IL_0086
  IL_007B: ldstr 0x70028C2C  // "发行文件在确认后发生变化，已取消更新。"
  IL_0080: newobj 0x0A00031A  // System.IO.IOException::.ctor
  IL_0085: throw
  IL_0086: newobj 0x0A0002AB  // ::.ctor
  IL_008B: stloc.2
  IL_008C: ldsfld 0x040014CE  // RuinaModStudio.Services.PortableUpdate::Files
  IL_0091: stloc.3
  IL_0092: ldc.i4.0
  IL_0093: stloc.s 4
  IL_0095: br IL_011F
  IL_009A: ldloc.3
  IL_009B: ldloc.s 4
  IL_009D: ldelem.ref
  IL_009E: stloc.s 5
  IL_00A0: ldloc.1
  IL_00A1: ldloc.s 5
  IL_00A3: call 0x0A00010B  // System.IO.Path::Combine
  IL_00A8: stloc.s 6
  IL_00AA: ldloc.s 6
  IL_00AC: call 0x06000CF6  // RuinaModStudio.Services.ModProjectService::RequireWritableDestination
  IL_00B1: ldloc.s 6
  IL_00B3: call 0x06001672  // RuinaModStudio.Services.PortableUpdate::Fingerprint
  IL_00B8: ldloc.0
  IL_00B9: ldfld 0x040014D9  // <>c__DisplayClass14_0::plan
  IL_00BE: callvirt 0x06001693  // Plan::get_Backup
  IL_00C3: ldloc.s 5
  IL_00C5: call 0x0A00010B  // System.IO.Path::Combine
  IL_00CA: call 0x06001672  // RuinaModStudio.Services.PortableUpdate::Fingerprint
  IL_00CF: call 0x0A0002BE  // System.String::op_Inequality
  IL_00D4: brfalse.s IL_00E8
  IL_00D6: ldstr 0x70028C54  // "目标文件已变化。"
  IL_00DB: ldloc.s 5
  IL_00DD: call 0x0A0000DE  // System.String::Concat
  IL_00E2: newobj 0x0A00031A  // System.IO.IOException::.ctor
  IL_00E7: throw
  IL_00E8: ldloc.0
  IL_00E9: ldfld 0x040014D9  // <>c__DisplayClass14_0::plan
  IL_00EE: callvirt 0x06001699  // Plan::get_Incoming
  IL_00F3: ldloc.s 5
  IL_00F5: call 0x0A00010B  // System.IO.Path::Combine
  IL_00FA: ldloc.s 6
  IL_00FC: ldc.i4.1
  IL_00FD: call 0x0A0008A9  // System.IO.File::Move
  IL_0102: ldloc.2
  IL_0103: ldloc.s 5
  IL_0105: callvirt 0x0A000455  // ::Push
  IL_010A: ldarg.1
  IL_010B: brfalse.s IL_0119
  IL_010D: ldarg.1
  IL_010E: ldloc.2
  IL_010F: callvirt 0x0A000C40  // ::get_Count
  IL_0114: callvirt 0x0A00021E  // ::Invoke
  IL_0119: ldloc.s 4
  IL_011B: ldc.i4.1
  IL_011C: add
  IL_011D: stloc.s 4
  IL_011F: ldloc.s 4
  IL_0121: ldloc.3
  IL_0122: ldlen
  IL_0123: conv.i4
  IL_0124: blt IL_009A
  IL_0129: ldloc.1
  IL_012A: call 0x06001674  // RuinaModStudio.Services.PortableUpdate::Inspect
  IL_012F: ldloc.0
  IL_0130: ldfld 0x040014D9  // <>c__DisplayClass14_0::plan
  IL_0135: callvirt 0x06001697  // Plan::get_Next
  IL_013A: call 0x06001687  // Release::op_Inequality
  IL_013F: brfalse.s IL_014C
  IL_0141: ldstr 0x70028C66  // "安装后校验失败。"
  IL_0146: newobj 0x0A00031A  // System.IO.IOException::.ctor
  IL_014B: throw
  IL_014C: leave IL_0268
  IL_0151: stloc.s 7
  IL_0153: newobj 0x0A00016A  // ::.ctor
  IL_0158: stloc.s 8
  IL_015A: ldloc.2
  IL_015B: callvirt 0x0A000C41  // ::GetEnumerator
  IL_0160: stloc.s 9
  IL_0162: br.s IL_01C6
  IL_0164: newobj 0x060016AA  // <>c__DisplayClass14_1::.ctor
  IL_0169: stloc.s 10
  IL_016B: ldloc.s 10
  IL_016D: ldloc.0
  IL_016E: stfld 0x040014DB  // <>c__DisplayClass14_1::CS$<>8__locals1
  IL_0173: ldloc.s 10
  IL_0175: ldloca.s 9
  IL_0177: call 0x0A000C42  // ::get_Current
  IL_017C: stfld 0x040014DA  // <>c__DisplayClass14_1::name
  IL_0181: ldloc.1
  IL_0182: ldloc.s 10
  IL_0184: ldfld 0x040014DA  // <>c__DisplayClass14_1::name
  IL_0189: call 0x0A00010B  // System.IO.Path::Combine
  IL_018E: ldloc.s 10
  IL_0190: ldftn 0x060016AB  // <>c__DisplayClass14_1::<Apply>b__0
  IL_0196: newobj 0x0A0002FE  // ::.ctor
  IL_019B: ldc.i4.1
  IL_019C: call 0x060018F4  // RuinaModStudio.Services.UserDataFile::Write
  IL_01A1: leave.s IL_01C6
  IL_01A3: stloc.s 11
  IL_01A5: ldloc.s 8
  IL_01A7: ldloc.s 10
  IL_01A9: ldfld 0x040014DA  // <>c__DisplayClass14_1::name
  IL_01AE: ldstr 0x70002476  // " "
  IL_01B3: ldloc.s 11
  IL_01B5: callvirt 0x0A0000E5  // System.Exception::get_Message
  IL_01BA: call 0x0A00016E  // System.String::Concat
  IL_01BF: callvirt 0x0A0001FA  // ::Add
  IL_01C4: leave.s IL_01C6
  IL_01C6: ldloca.s 9
  IL_01C8: call 0x0A000C43  // ::MoveNext
  IL_01CD: brtrue.s IL_0164
  IL_01CF: leave.s IL_01DF
  IL_01D1: ldloca.s 9
  IL_01D3: constrained. 0x1B0003DB
  IL_01D9: callvirt 0x0A00005F  // System.IDisposable::Dispose
  IL_01DE: endfinally
  IL_01DF: nop
  IL_01E0: ldloc.1
  IL_01E1: call 0x06001674  // RuinaModStudio.Services.PortableUpdate::Inspect
  IL_01E6: ldloc.0
  IL_01E7: ldfld 0x040014D9  // <>c__DisplayClass14_0::plan
  IL_01EC: callvirt 0x06001695  // Plan::get_Current
  IL_01F1: call 0x06001687  // Release::op_Inequality
  IL_01F6: brfalse.s IL_0204
  IL_01F8: ldloc.s 8
  IL_01FA: ldstr 0x70028C78  // "恢复后校验失败。"
  IL_01FF: callvirt 0x0A0001FA  // ::Add
  IL_0204: leave.s IL_0218
  IL_0206: stloc.s 12
  IL_0208: ldloc.s 8
  IL_020A: ldloc.s 12
  IL_020C: callvirt 0x0A0000E5  // System.Exception::get_Message
  IL_0211: callvirt 0x0A0001FA  // ::Add
  IL_0216: leave.s IL_0218
  IL_0218: ldloc.s 8
  IL_021A: callvirt 0x0A00034F  // ::get_Count
  IL_021F: brfalse.s IL_024F
  IL_0221: ldstr 0x70028C8A  // "回退不完整，请从 "
  IL_0226: ldloc.0
  IL_0227: ldfld 0x040014D9  // <>c__DisplayClass14_0::plan
  IL_022C: callvirt 0x06001693  // Plan::get_Backup
  IL_0231: ldstr 0x70028C9E  // " 手动还原。"
  IL_0236: ldstr 0x70017A23  // "，"
  IL_023B: ldloc.s 8
  IL_023D: call 0x0A0001EE  // System.String::Join
  IL_0242: call 0x0A0002D2  // System.String::Concat
  IL_0247: ldloc.s 7
  IL_0249: newobj 0x0A000A5A  // System.IO.IOException::.ctor
  IL_024E: throw
  IL_024F: ldstr 0x70028CAC  // "更新失败，已恢复原构建。"
  IL_0254: ldloc.s 7
  IL_0256: callvirt 0x0A0000E5  // System.Exception::get_Message
  IL_025B: call 0x0A0000DE  // System.String::Concat
  IL_0260: ldloc.s 7
  IL_0262: newobj 0x0A000A5A  // System.IO.IOException::.ctor
  IL_0267: throw
  IL_0268: ret
.eh.fat 0 385 34 419 35 16777305
.eh.fat 2 354 111 465 14 0
.eh.fat 0 480 38 518 18 16777305
.eh.fat 0 140 197 337 279 16777305
.end

.method 0x0600167A RuinaModStudio.Services.PortableUpdate::Queue
.header 0x301b 3 0x11000511
  IL_0000: call 0x0A000C44  // System.Environment::get_ProcessPath
  IL_0005: ldarg.0
  IL_0006: callvirt 0x06001691  // Plan::get_Root
  IL_000B: ldstr 0x700289D6  // "RuinaModStudio.exe"
  IL_0010: call 0x0A00010B  // System.IO.Path::Combine
  IL_0015: ldc.i4.5
  IL_0016: call 0x0A0000EA  // System.String::Equals
  IL_001B: brfalse.s IL_0035
  IL_001D: ldarg.0
  IL_001E: callvirt 0x06001693  // Plan::get_Backup
  IL_0023: call 0x06001674  // RuinaModStudio.Services.PortableUpdate::Inspect
  IL_0028: ldarg.0
  IL_0029: callvirt 0x06001695  // Plan::get_Current
  IL_002E: call 0x06001687  // Release::op_Inequality
  IL_0033: brfalse.s IL_0040
  IL_0035: ldstr 0x70028CC6  // "请在完整解压的便携版中更新。"
  IL_003A: newobj 0x0A00031A  // System.IO.IOException::.ctor
  IL_003F: throw
  IL_0040: ldarg.0
  IL_0041: callvirt 0x06001693  // Plan::get_Backup
  IL_0046: ldstr 0x700289D6  // "RuinaModStudio.exe"
  IL_004B: call 0x0A00010B  // System.IO.Path::Combine
  IL_0050: newobj 0x0A00048F  // System.Diagnostics.ProcessStartInfo::.ctor
  IL_0055: dup
  IL_0056: ldarg.0
  IL_0057: callvirt 0x06001693  // Plan::get_Backup
  IL_005C: callvirt 0x0A0002F3  // System.Diagnostics.ProcessStartInfo::set_WorkingDirectory
  IL_0061: dup
  IL_0062: ldc.i4.0
  IL_0063: callvirt 0x0A0002F4  // System.Diagnostics.ProcessStartInfo::set_UseShellExecute
  IL_0068: dup
  IL_0069: ldc.i4.1
  IL_006A: callvirt 0x0A000C1B  // System.Diagnostics.ProcessStartInfo::set_CreateNoWindow
  IL_006F: dup
  IL_0070: ldc.i4.1
  IL_0071: callvirt 0x0A000C45  // System.Diagnostics.ProcessStartInfo::set_WindowStyle
  IL_0076: dup
  IL_0077: callvirt 0x0A000C18  // System.Diagnostics.ProcessStartInfo::get_ArgumentList
  IL_007C: ldstr 0x70001065  // "--finish-portable"
  IL_0081: callvirt 0x0A000454  // ::Add
  IL_0086: dup
  IL_0087: callvirt 0x0A000C18  // System.Diagnostics.ProcessStartInfo::get_ArgumentList
  IL_008C: call 0x0A000C46  // System.Environment::get_ProcessId
  IL_0091: stloc.1
  IL_0092: ldloca.s 1
  IL_0094: call 0x0A0002C7  // System.Int32::ToString
  IL_0099: callvirt 0x0A000454  // ::Add
  IL_009E: dup
  IL_009F: callvirt 0x0A000C18  // System.Diagnostics.ProcessStartInfo::get_ArgumentList
  IL_00A4: ldarg.0
  IL_00A5: callvirt 0x06001695  // Plan::get_Current
  IL_00AA: callvirt 0x06001683  // Release::get_Fingerprint
  IL_00AF: callvirt 0x0A000454  // ::Add
  IL_00B4: dup
  IL_00B5: callvirt 0x0A000C18  // System.Diagnostics.ProcessStartInfo::get_ArgumentList
  IL_00BA: ldarg.0
  IL_00BB: callvirt 0x06001697  // Plan::get_Next
  IL_00C0: callvirt 0x06001683  // Release::get_Fingerprint
  IL_00C5: callvirt 0x0A000454  // ::Add
  IL_00CA: call 0x0A0002F5  // System.Diagnostics.Process::Start
  IL_00CF: dup
  IL_00D0: brtrue.s IL_00DE
  IL_00D2: pop
  IL_00D3: ldstr 0x70028CE4  // "无法启动更新助手。"
  IL_00D8: newobj 0x0A00031A  // System.IO.IOException::.ctor
  IL_00DD: throw
  IL_00DE: stloc.0
  IL_00DF: leave.s IL_00EB
  IL_00E1: ldloc.0
  IL_00E2: brfalse.s IL_00EA
  IL_00E4: ldloc.0
  IL_00E5: callvirt 0x0A00005F  // System.IDisposable::Dispose
  IL_00EA: endfinally
  IL_00EB: ret
.eh.small 2 223 2 225 10 0
.end

.method 0x0600167B RuinaModStudio.Services.PortableUpdate::Finish
.header 0x301b 4 0x11000512
  IL_0000: newobj 0x060016AC  // <>c__DisplayClass16_0::.ctor
  IL_0005: stloc.0
  IL_0006: ldloc.0
  IL_0007: call 0x0A000C47  // System.AppContext::get_BaseDirectory
  IL_000C: newobj 0x0A0008AB  // System.IO.DirectoryInfo::.ctor
  IL_0011: stfld 0x040014DD  // <>c__DisplayClass16_0::backup
  IL_0016: ldloc.0
  IL_0017: ldloc.0
  IL_0018: ldfld 0x040014DD  // <>c__DisplayClass16_0::backup
  IL_001D: callvirt 0x0A000718  // System.IO.DirectoryInfo::get_Parent
  IL_0022: dup
  IL_0023: brtrue.s IL_0029
  IL_0025: pop
  IL_0026: ldnull
  IL_0027: br.s IL_0052
  IL_0029: call 0x0A000718  // System.IO.DirectoryInfo::get_Parent
  IL_002E: dup
  IL_002F: brtrue.s IL_0035
  IL_0031: pop
  IL_0032: ldnull
  IL_0033: br.s IL_0052
  IL_0035: call 0x0A000718  // System.IO.DirectoryInfo::get_Parent
  IL_003A: dup
  IL_003B: brtrue.s IL_0041
  IL_003D: pop
  IL_003E: ldnull
  IL_003F: br.s IL_0052
  IL_0041: call 0x0A000718  // System.IO.DirectoryInfo::get_Parent
  IL_0046: dup
  IL_0047: brtrue.s IL_004D
  IL_0049: pop
  IL_004A: ldnull
  IL_004B: br.s IL_0052
  IL_004D: callvirt 0x0A000719  // System.IO.FileSystemInfo::get_FullName
  IL_0052: stfld 0x040014DC  // <>c__DisplayClass16_0::root
  IL_0057: ldloc.0
  IL_0058: ldfld 0x040014DC  // <>c__DisplayClass16_0::root
  IL_005D: brfalse.s IL_00B6
  IL_005F: ldloc.0
  IL_0060: ldfld 0x040014DD  // <>c__DisplayClass16_0::backup
  IL_0065: callvirt 0x0A000718  // System.IO.DirectoryInfo::get_Parent
  IL_006A: callvirt 0x0A000719  // System.IO.FileSystemInfo::get_FullName
  IL_006F: ldloc.0
  IL_0070: ldfld 0x040014DC  // <>c__DisplayClass16_0::root
  IL_0075: call 0x06001671  // RuinaModStudio.Services.PortableUpdate::Releases
  IL_007A: ldc.i4.5
  IL_007B: call 0x0A0000EA  // System.String::Equals
  IL_0080: brfalse.s IL_00B6
  IL_0082: ldloc.0
  IL_0083: ldfld 0x040014DD  // <>c__DisplayClass16_0::backup
  IL_0088: callvirt 0x0A000467  // System.IO.FileSystemInfo::get_Name
  IL_008D: callvirt 0x0A0000D0  // System.String::get_Length
  IL_0092: ldc.i4.s 48
  IL_0094: bne.un.s IL_00B6
  IL_0096: ldloc.0
  IL_0097: ldfld 0x040014DD  // <>c__DisplayClass16_0::backup
  IL_009C: callvirt 0x0A000467  // System.IO.FileSystemInfo::get_Name
  IL_00A1: ldc.i4.s 16
  IL_00A3: callvirt 0x0A0004D3  // System.String::Substring
  IL_00A8: ldstr 0x700014BB  // "N"
  IL_00AD: ldloca.s 2
  IL_00AF: call 0x0A000AF5  // System.Guid::TryParseExact
  IL_00B4: brtrue.s IL_00B9
  IL_00B6: ldc.i4.s 64
  IL_00B8: ret
  IL_00B9: ldloc.0
  IL_00BA: ldfld 0x040014DD  // <>c__DisplayClass16_0::backup
  IL_00BF: callvirt 0x0A000719  // System.IO.FileSystemInfo::get_FullName
  IL_00C4: ldstr 0x70028BC2  // "Incoming"
  IL_00C9: call 0x0A00010B  // System.IO.Path::Combine
  IL_00CE: stloc.1
  IL_00CF: ldloc.0
  IL_00D0: ldfld 0x040014DC  // <>c__DisplayClass16_0::root
  IL_00D5: ldloc.0
  IL_00D6: ldfld 0x040014DD  // <>c__DisplayClass16_0::backup
  IL_00DB: callvirt 0x0A000719  // System.IO.FileSystemInfo::get_FullName
  IL_00E0: ldloc.0
  IL_00E1: ldfld 0x040014DD  // <>c__DisplayClass16_0::backup
  IL_00E6: callvirt 0x0A000719  // System.IO.FileSystemInfo::get_FullName
  IL_00EB: call 0x06001674  // RuinaModStudio.Services.PortableUpdate::Inspect
  IL_00F0: ldloc.1
  IL_00F1: call 0x06001674  // RuinaModStudio.Services.PortableUpdate::Inspect
  IL_00F6: newobj 0x0600168F  // Plan::.ctor
  IL_00FB: stloc.3
  IL_00FC: ldloc.3
  IL_00FD: callvirt 0x06001695  // Plan::get_Current
  IL_0102: callvirt 0x06001683  // Release::get_Fingerprint
  IL_0107: ldarg.1
  IL_0108: call 0x0A0002BE  // System.String::op_Inequality
  IL_010D: brtrue.s IL_0122
  IL_010F: ldloc.3
  IL_0110: callvirt 0x06001697  // Plan::get_Next
  IL_0115: callvirt 0x06001683  // Release::get_Fingerprint
  IL_011A: ldarg.2
  IL_011B: call 0x0A0002BE  // System.String::op_Inequality
  IL_0120: brfalse.s IL_012B
  IL_0122: ldc.i4.s 64
  IL_0124: stloc.s 5
  IL_0126: leave IL_0209
  IL_012B: nop
  IL_012C: ldarg.0
  IL_012D: call 0x0A000C48  // System.Diagnostics.Process::GetProcessById
  IL_0132: stloc.s 4
  IL_0134: leave.s IL_013C
  IL_0136: pop
  IL_0137: ldnull
  IL_0138: stloc.s 4
  IL_013A: leave.s IL_013C
  IL_013C: ldloc.s 4
  IL_013E: stloc.s 6
  IL_0140: ldloc.s 4
  IL_0142: brfalse.s IL_015D
  IL_0144: ldloc.s 4
  IL_0146: ldc.i4 300000
  IL_014B: callvirt 0x0A000C49  // System.Diagnostics.Process::WaitForExit
  IL_0150: brtrue.s IL_015D
  IL_0152: ldstr 0x70028CF8  // "工作区仍在运行，已取消更新。"
  IL_0157: newobj 0x0A00031A  // System.IO.IOException::.ctor
  IL_015C: throw
  IL_015D: leave.s IL_016B
  IL_015F: ldloc.s 6
  IL_0161: brfalse.s IL_016A
  IL_0163: ldloc.s 6
  IL_0165: callvirt 0x0A00005F  // System.IDisposable::Dispose
  IL_016A: endfinally
  IL_016B: ldloc.0
  IL_016C: ldstr 0x70028D16  // "正在核对并安装，请稍后重新打开。"
  IL_0171: callvirt 0x060016AD  // <>c__DisplayClass16_0::<Finish>g__Report|0
  IL_0176: ldloc.3
  IL_0177: ldnull
  IL_0178: call 0x06001679  // RuinaModStudio.Services.PortableUpdate::Apply
  IL_017D: ldloc.0
  IL_017E: ldc.i4.4
  IL_017F: ldc.i4.1
  IL_0180: newobj 0x0A0000C7  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::.ctor
  IL_0185: stloc.s 7
  IL_0187: ldloca.s 7
  IL_0189: ldstr 0x70028D38  // "已安装 "
  IL_018E: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_0193: ldloca.s 7
  IL_0195: ldloc.3
  IL_0196: callvirt 0x06001697  // Plan::get_Next
  IL_019B: call 0x2B000254  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_01A0: ldloca.s 7
  IL_01A2: call 0x0A0000CE  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::ToStringAndClear
  IL_01A7: callvirt 0x060016AD  // <>c__DisplayClass16_0::<Finish>g__Report|0
  IL_01AC: ldc.i4.0
  IL_01AD: stloc.s 5
  IL_01AF: leave.s IL_0209
  IL_01B1: stloc.s 8
  IL_01B3: ldloc.0
  IL_01B4: ldloc.s 8
  IL_01B6: callvirt 0x0A0000E5  // System.Exception::get_Message
  IL_01BB: callvirt 0x060016AD  // <>c__DisplayClass16_0::<Finish>g__Report|0
  IL_01C0: ldc.i4.1
  IL_01C1: stloc.s 5
  IL_01C3: leave.s IL_0209
  IL_01C5: nop
  IL_01C6: ldloc.1
  IL_01C7: call 0x06000CF6  // RuinaModStudio.Services.ModProjectService::RequireWritableDestination
  IL_01CC: ldsfld 0x040014CE  // RuinaModStudio.Services.PortableUpdate::Files
  IL_01D1: stloc.s 9
  IL_01D3: ldc.i4.0
  IL_01D4: stloc.s 10
  IL_01D6: br.s IL_01F2
  IL_01D8: ldloc.s 9
  IL_01DA: ldloc.s 10
  IL_01DC: ldelem.ref
  IL_01DD: stloc.s 11
  IL_01DF: ldloc.1
  IL_01E0: ldloc.s 11
  IL_01E2: call 0x0A00010B  // System.IO.Path::Combine
  IL_01E7: call 0x0A00053D  // System.IO.File::Delete
  IL_01EC: ldloc.s 10
  IL_01EE: ldc.i4.1
  IL_01EF: add
  IL_01F0: stloc.s 10
  IL_01F2: ldloc.s 10
  IL_01F4: ldloc.s 9
  IL_01F6: ldlen
  IL_01F7: conv.i4
  IL_01F8: blt.s IL_01D8
  IL_01FA: ldloc.1
  IL_01FB: call 0x0A00090B  // System.IO.Directory::Delete
  IL_0200: leave.s IL_0208
  IL_0202: pop
  IL_0203: leave.s IL_0208
  IL_0205: pop
  IL_0206: leave.s IL_0208
  IL_0208: endfinally
  IL_0209: ldloc.s 5
  IL_020B: ret
.eh.small 0 300 10 310 6 16777675
.eh.small 2 320 31 351 12 0
.eh.small 0 207 226 433 20 16777305
.eh.small 0 454 60 514 3 16777524
.eh.small 0 454 60 517 3 16777545
.eh.small 2 207 246 453 68 0
.end

.method 0x0600167C RuinaModStudio.Services.PortableUpdate::.cctor
.header 0x3013 4 0x0
  IL_0000: ldc.i4.7
  IL_0001: newarr 0x01000006  // System.String
  IL_0006: dup
  IL_0007: ldc.i4.0
  IL_0008: ldstr 0x70028D42  // "av_libglesv2.dll"
  IL_000D: stelem.ref
  IL_000E: dup
  IL_000F: ldc.i4.1
  IL_0010: ldstr 0x70028D64  // "libHarfBuzzSharp.dll"
  IL_0015: stelem.ref
  IL_0016: dup
  IL_0017: ldc.i4.2
  IL_0018: ldstr 0x70028D8E  // "libonigwrap.dll"
  IL_001D: stelem.ref
  IL_001E: dup
  IL_001F: ldc.i4.3
  IL_0020: ldstr 0x70028DAE  // "libSkiaSharp.dll"
  IL_0025: stelem.ref
  IL_0026: dup
  IL_0027: ldc.i4.4
  IL_0028: ldstr 0x70028DD0  // "PORTABLE_README.txt"
  IL_002D: stelem.ref
  IL_002E: dup
  IL_002F: ldc.i4.5
  IL_0030: ldstr 0x700289D6  // "RuinaModStudio.exe"
  IL_0035: stelem.ref
  IL_0036: dup
  IL_0037: ldc.i4.6
  IL_0038: ldstr 0x7000E723  // "RELEASE-MANIFEST.txt"
  IL_003D: stelem.ref
  IL_003E: stsfld 0x040014CE  // RuinaModStudio.Services.PortableUpdate::Files
  IL_0043: ret
.end

.method 0x0600167D Release::.ctor
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x040014CF  // Release::<Edition>k__BackingField
  IL_0007: ldarg.0
  IL_0008: ldarg.2
  IL_0009: stfld 0x040014D0  // Release::<Built>k__BackingField
  IL_000E: ldarg.0
  IL_000F: ldarg.3
  IL_0010: stfld 0x040014D1  // Release::<Fingerprint>k__BackingField
  IL_0015: ldarg.0
  IL_0016: call 0x0A000008  // System.Object::.ctor
  IL_001B: ret
.end

.method 0x0600167E Release::get_EqualityContract
.header 0x2 8 0x0
  IL_0000: ldtoken 0x020003CB  // Release
  IL_0005: call 0x0A000083  // System.Type::GetTypeFromHandle
  IL_000A: ret
.end

.method 0x0600167F Release::get_Edition
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x040014CF  // Release::<Edition>k__BackingField
  IL_0006: ret
.end

.method 0x06001680 Release::set_Edition
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x040014CF  // Release::<Edition>k__BackingField
  IL_0007: ret
.end

.method 0x06001681 Release::get_Built
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x040014D0  // Release::<Built>k__BackingField
  IL_0006: ret
.end

.method 0x06001682 Release::set_Built
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x040014D0  // Release::<Built>k__BackingField
  IL_0007: ret
.end

.method 0x06001683 Release::get_Fingerprint
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x040014D1  // Release::<Fingerprint>k__BackingField
  IL_0006: ret
.end

.method 0x06001684 Release::set_Fingerprint
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x040014D1  // Release::<Fingerprint>k__BackingField
  IL_0007: ret
.end

.method 0x06001685 Release::ToString
.header 0x3013 3 0x1100049e
  IL_0000: ldloca.s 0
  IL_0002: ldc.i4.s 14
  IL_0004: ldc.i4.2
  IL_0005: call 0x0A0000C7  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::.ctor
  IL_000A: ldloca.s 0
  IL_000C: ldstr 0x70028DF8  // "V1.0 "
  IL_0011: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_0016: ldloca.s 0
  IL_0018: ldarg.0
  IL_0019: call 0x0600167F  // Release::get_Edition
  IL_001E: ldstr 0x70028A42  // "lite"
  IL_0023: call 0x0A000062  // System.String::op_Equality
  IL_0028: brtrue.s IL_0031
  IL_002A: ldstr 0x70028E04  // "标准版"
  IL_002F: br.s IL_0036
  IL_0031: ldstr 0x70028E0C  // "精简版"
  IL_0036: call 0x0A0000CB  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_003B: ldloca.s 0
  IL_003D: ldstr 0x7000ED46  // "    ·    "
  IL_0042: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_0047: ldloca.s 0
  IL_0049: ldarg.0
  IL_004A: call 0x06001681  // Release::get_Built
  IL_004F: stloc.1
  IL_0050: ldloca.s 1
  IL_0052: call 0x0A0007B9  // System.DateTime::ToLocalTime
  IL_0057: ldstr 0x70028E14  // "yyyy-MM-dd HH:mm:ss"
  IL_005C: call 0x2B000004  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_0061: ldloca.s 0
  IL_0063: call 0x0A0000CE  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::ToStringAndClear
  IL_0068: ret
.end

.method 0x06001686 Release::PrintMembers
.header 0x3013 2 0x11000513
  IL_0000: call 0x0A000177  // System.Runtime.CompilerServices.RuntimeHelpers::EnsureSufficientExecutionStack
  IL_0005: ldarg.1
  IL_0006: ldstr 0x70028E3C  // "Edition = "
  IL_000B: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0010: pop
  IL_0011: ldarg.1
  IL_0012: ldarg.0
  IL_0013: call 0x0600167F  // Release::get_Edition
  IL_0018: callvirt 0x0A000178  // System.Text.StringBuilder::Append
  IL_001D: pop
  IL_001E: ldarg.1
  IL_001F: ldstr 0x70028E52  // ", Built = "
  IL_0024: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0029: pop
  IL_002A: ldarg.1
  IL_002B: ldarg.0
  IL_002C: call 0x06001681  // Release::get_Built
  IL_0031: stloc.0
  IL_0032: ldloca.s 0
  IL_0034: constrained. 0x0100006D  // System.DateTime
  IL_003A: callvirt 0x0A00001C  // System.Object::ToString
  IL_003F: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0044: pop
  IL_0045: ldarg.1
  IL_0046: ldstr 0x70028E68  // ", Fingerprint = "
  IL_004B: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0050: pop
  IL_0051: ldarg.1
  IL_0052: ldarg.0
  IL_0053: call 0x06001683  // Release::get_Fingerprint
  IL_0058: callvirt 0x0A000178  // System.Text.StringBuilder::Append
  IL_005D: pop
  IL_005E: ldc.i4.1
  IL_005F: ret
.end

.method 0x06001687 Release::op_Inequality
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: call 0x06001688  // Release::op_Equality
  IL_0007: ldc.i4.0
  IL_0008: ceq
  IL_000A: ret
.end

.method 0x06001688 Release::op_Equality
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: beq.s IL_0011
  IL_0004: ldarg.0
  IL_0005: brfalse.s IL_000F
  IL_0007: ldarg.0
  IL_0008: ldarg.1
  IL_0009: callvirt 0x0600168B  // Release::Equals
  IL_000E: ret
  IL_000F: ldc.i4.0
  IL_0010: ret
  IL_0011: ldc.i4.1
  IL_0012: ret
.end

.method 0x06001689 Release::GetHashCode
.header 0x3013 3 0x0
  IL_0000: call 0x0A000179  // ::get_Default
  IL_0005: ldarg.0
  IL_0006: call 0x0600167E  // Release::get_EqualityContract
  IL_000B: callvirt 0x0A00017A  // ::GetHashCode
  IL_0010: ldc.i4 -1521134295
  IL_0015: mul
  IL_0016: call 0x0A00017B  // ::get_Default
  IL_001B: ldarg.0
  IL_001C: ldfld 0x040014CF  // Release::<Edition>k__BackingField
  IL_0021: callvirt 0x0A00017C  // ::GetHashCode
  IL_0026: add
  IL_0027: ldc.i4 -1521134295
  IL_002C: mul
  IL_002D: call 0x0A000A66  // ::get_Default
  IL_0032: ldarg.0
  IL_0033: ldfld 0x040014D0  // Release::<Built>k__BackingField
  IL_0038: callvirt 0x0A000A67  // ::GetHashCode
  IL_003D: add
  IL_003E: ldc.i4 -1521134295
  IL_0043: mul
  IL_0044: call 0x0A00017B  // ::get_Default
  IL_0049: ldarg.0
  IL_004A: ldfld 0x040014D1  // Release::<Fingerprint>k__BackingField
  IL_004F: callvirt 0x0A00017C  // ::GetHashCode
  IL_0054: add
  IL_0055: ret
.end

.method 0x0600168A Release::Equals
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: isinst 0x020003CB  // Release
  IL_0007: call 0x0600168B  // Release::Equals
  IL_000C: ret
.end

.method 0x0600168B Release::Equals
.header 0x3013 3 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: beq.s IL_0063
  IL_0004: ldarg.1
  IL_0005: brfalse.s IL_0061
  IL_0007: ldarg.0
  IL_0008: call 0x0600167E  // Release::get_EqualityContract
  IL_000D: ldarg.1
  IL_000E: callvirt 0x0600167E  // Release::get_EqualityContract
  IL_0013: call 0x0A00017F  // System.Type::op_Equality
  IL_0018: brfalse.s IL_0061
  IL_001A: call 0x0A00017B  // ::get_Default
  IL_001F: ldarg.0
  IL_0020: ldfld 0x040014CF  // Release::<Edition>k__BackingField
  IL_0025: ldarg.1
  IL_0026: ldfld 0x040014CF  // Release::<Edition>k__BackingField
  IL_002B: callvirt 0x0A000180  // ::Equals
  IL_0030: brfalse.s IL_0061
  IL_0032: call 0x0A000A66  // ::get_Default
  IL_0037: ldarg.0
  IL_0038: ldfld 0x040014D0  // Release::<Built>k__BackingField
  IL_003D: ldarg.1
  IL_003E: ldfld 0x040014D0  // Release::<Built>k__BackingField
  IL_0043: callvirt 0x0A000A6A  // ::Equals
  IL_0048: brfalse.s IL_0061
  IL_004A: call 0x0A00017B  // ::get_Default
  IL_004F: ldarg.0
  IL_0050: ldfld 0x040014D1  // Release::<Fingerprint>k__BackingField
  IL_0055: ldarg.1
  IL_0056: ldfld 0x040014D1  // Release::<Fingerprint>k__BackingField
  IL_005B: callvirt 0x0A000180  // ::Equals
  IL_0060: ret
  IL_0061: ldc.i4.0
  IL_0062: ret
  IL_0063: ldc.i4.1
  IL_0064: ret
.end

.method 0x0600168C Release::<Clone>$
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: newobj 0x0600168D  // Release::.ctor
  IL_0006: ret
.end

.method 0x0600168D Release::.ctor
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x0A000008  // System.Object::.ctor
  IL_0006: ldarg.0
  IL_0007: ldarg.1
  IL_0008: ldfld 0x040014CF  // Release::<Edition>k__BackingField
  IL_000D: stfld 0x040014CF  // Release::<Edition>k__BackingField
  IL_0012: ldarg.0
  IL_0013: ldarg.1
  IL_0014: ldfld 0x040014D0  // Release::<Built>k__BackingField
  IL_0019: stfld 0x040014D0  // Release::<Built>k__BackingField
  IL_001E: ldarg.0
  IL_001F: ldarg.1
  IL_0020: ldfld 0x040014D1  // Release::<Fingerprint>k__BackingField
  IL_0025: stfld 0x040014D1  // Release::<Fingerprint>k__BackingField
  IL_002A: ret
.end

.method 0x0600168E Release::Deconstruct
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: ldarg.0
  IL_0002: call 0x0600167F  // Release::get_Edition
  IL_0007: stind.ref
  IL_0008: ldarg.2
  IL_0009: ldarg.0
  IL_000A: call 0x06001681  // Release::get_Built
  IL_000F: stobj 0x0100006D  // System.DateTime
  IL_0014: ldarg.3
  IL_0015: ldarg.0
  IL_0016: call 0x06001683  // Release::get_Fingerprint
  IL_001B: stind.ref
  IL_001C: ret
.end

.method 0x0600168F Plan::.ctor
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x040014D2  // Plan::<Root>k__BackingField
  IL_0007: ldarg.0
  IL_0008: ldarg.2
  IL_0009: stfld 0x040014D3  // Plan::<Backup>k__BackingField
  IL_000E: ldarg.0
  IL_000F: ldarg.3
  IL_0010: stfld 0x040014D4  // Plan::<Current>k__BackingField
  IL_0015: ldarg.0
  IL_0016: ldarg.s 4
  IL_0018: stfld 0x040014D5  // Plan::<Next>k__BackingField
  IL_001D: ldarg.0
  IL_001E: call 0x0A000008  // System.Object::.ctor
  IL_0023: ret
.end

.method 0x06001690 Plan::get_EqualityContract
.header 0x2 8 0x0
  IL_0000: ldtoken 0x020003CC  // Plan
  IL_0005: call 0x0A000083  // System.Type::GetTypeFromHandle
  IL_000A: ret
.end

.method 0x06001691 Plan::get_Root
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x040014D2  // Plan::<Root>k__BackingField
  IL_0006: ret
.end

.method 0x06001692 Plan::set_Root
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x040014D2  // Plan::<Root>k__BackingField
  IL_0007: ret
.end

.method 0x06001693 Plan::get_Backup
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x040014D3  // Plan::<Backup>k__BackingField
  IL_0006: ret
.end

.method 0x06001694 Plan::set_Backup
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x040014D3  // Plan::<Backup>k__BackingField
  IL_0007: ret
.end

.method 0x06001695 Plan::get_Current
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x040014D4  // Plan::<Current>k__BackingField
  IL_0006: ret
.end

.method 0x06001696 Plan::set_Current
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x040014D4  // Plan::<Current>k__BackingField
  IL_0007: ret
.end

.method 0x06001697 Plan::get_Next
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x040014D5  // Plan::<Next>k__BackingField
  IL_0006: ret
.end

.method 0x06001698 Plan::set_Next
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x040014D5  // Plan::<Next>k__BackingField
  IL_0007: ret
.end

.method 0x06001699 Plan::get_Incoming
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x06001693  // Plan::get_Backup
  IL_0006: ldstr 0x70028BC2  // "Incoming"
  IL_000B: call 0x0A00010B  // System.IO.Path::Combine
  IL_0010: ret
.end

.method 0x0600169A Plan::ToString
.header 0x3013 2 0x1100001c
  IL_0000: newobj 0x0A000174  // System.Text.StringBuilder::.ctor
  IL_0005: stloc.0
  IL_0006: ldloc.0
  IL_0007: ldstr 0x70028E8A  // "Plan"
  IL_000C: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0011: pop
  IL_0012: ldloc.0
  IL_0013: ldstr 0x7000189D  // " { "
  IL_0018: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_001D: pop
  IL_001E: ldarg.0
  IL_001F: ldloc.0
  IL_0020: call 0x0600169B  // Plan::PrintMembers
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

.method 0x0600169B Plan::PrintMembers
.header 0x3013 2 0x0
  IL_0000: call 0x0A000177  // System.Runtime.CompilerServices.RuntimeHelpers::EnsureSufficientExecutionStack
  IL_0005: ldarg.1
  IL_0006: ldstr 0x7001F2BC  // "Root = "
  IL_000B: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0010: pop
  IL_0011: ldarg.1
  IL_0012: ldarg.0
  IL_0013: call 0x06001691  // Plan::get_Root
  IL_0018: callvirt 0x0A000178  // System.Text.StringBuilder::Append
  IL_001D: pop
  IL_001E: ldarg.1
  IL_001F: ldstr 0x70028E94  // ", Backup = "
  IL_0024: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0029: pop
  IL_002A: ldarg.1
  IL_002B: ldarg.0
  IL_002C: call 0x06001693  // Plan::get_Backup
  IL_0031: callvirt 0x0A000178  // System.Text.StringBuilder::Append
  IL_0036: pop
  IL_0037: ldarg.1
  IL_0038: ldstr 0x70028EAC  // ", Current = "
  IL_003D: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0042: pop
  IL_0043: ldarg.1
  IL_0044: ldarg.0
  IL_0045: call 0x06001695  // Plan::get_Current
  IL_004A: callvirt 0x0A000178  // System.Text.StringBuilder::Append
  IL_004F: pop
  IL_0050: ldarg.1
  IL_0051: ldstr 0x70028EC6  // ", Next = "
  IL_0056: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_005B: pop
  IL_005C: ldarg.1
  IL_005D: ldarg.0
  IL_005E: call 0x06001697  // Plan::get_Next
  IL_0063: callvirt 0x0A000178  // System.Text.StringBuilder::Append
  IL_0068: pop
  IL_0069: ldc.i4.1
  IL_006A: ret
.end

.method 0x0600169C Plan::op_Inequality
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: call 0x0600169D  // Plan::op_Equality
  IL_0007: ldc.i4.0
  IL_0008: ceq
  IL_000A: ret
.end

.method 0x0600169D Plan::op_Equality
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: beq.s IL_0011
  IL_0004: ldarg.0
  IL_0005: brfalse.s IL_000F
  IL_0007: ldarg.0
  IL_0008: ldarg.1
  IL_0009: callvirt 0x060016A0  // Plan::Equals
  IL_000E: ret
  IL_000F: ldc.i4.0
  IL_0010: ret
  IL_0011: ldc.i4.1
  IL_0012: ret
.end

.method 0x0600169E Plan::GetHashCode
.header 0x3013 3 0x0
  IL_0000: call 0x0A000179  // ::get_Default
  IL_0005: ldarg.0
  IL_0006: call 0x06001690  // Plan::get_EqualityContract
  IL_000B: callvirt 0x0A00017A  // ::GetHashCode
  IL_0010: ldc.i4 -1521134295
  IL_0015: mul
  IL_0016: call 0x0A00017B  // ::get_Default
  IL_001B: ldarg.0
  IL_001C: ldfld 0x040014D2  // Plan::<Root>k__BackingField
  IL_0021: callvirt 0x0A00017C  // ::GetHashCode
  IL_0026: add
  IL_0027: ldc.i4 -1521134295
  IL_002C: mul
  IL_002D: call 0x0A00017B  // ::get_Default
  IL_0032: ldarg.0
  IL_0033: ldfld 0x040014D3  // Plan::<Backup>k__BackingField
  IL_0038: callvirt 0x0A00017C  // ::GetHashCode
  IL_003D: add
  IL_003E: ldc.i4 -1521134295
  IL_0043: mul
  IL_0044: call 0x0A000C4A  // ::get_Default
  IL_0049: ldarg.0
  IL_004A: ldfld 0x040014D4  // Plan::<Current>k__BackingField
  IL_004F: callvirt 0x0A000C4B  // ::GetHashCode
  IL_0054: add
  IL_0055: ldc.i4 -1521134295
  IL_005A: mul
  IL_005B: call 0x0A000C4A  // ::get_Default
  IL_0060: ldarg.0
  IL_0061: ldfld 0x040014D5  // Plan::<Next>k__BackingField
  IL_0066: callvirt 0x0A000C4B  // ::GetHashCode
  IL_006B: add
  IL_006C: ret
.end

.method 0x0600169F Plan::Equals
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: isinst 0x020003CC  // Plan
  IL_0007: call 0x060016A0  // Plan::Equals
  IL_000C: ret
.end

.method 0x060016A0 Plan::Equals
.header 0x3013 3 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: beq.s IL_007B
  IL_0004: ldarg.1
  IL_0005: brfalse.s IL_0079
  IL_0007: ldarg.0
  IL_0008: call 0x06001690  // Plan::get_EqualityContract
  IL_000D: ldarg.1
  IL_000E: callvirt 0x06001690  // Plan::get_EqualityContract
  IL_0013: call 0x0A00017F  // System.Type::op_Equality
  IL_0018: brfalse.s IL_0079
  IL_001A: call 0x0A00017B  // ::get_Default
  IL_001F: ldarg.0
  IL_0020: ldfld 0x040014D2  // Plan::<Root>k__BackingField
  IL_0025: ldarg.1
  IL_0026: ldfld 0x040014D2  // Plan::<Root>k__BackingField
  IL_002B: callvirt 0x0A000180  // ::Equals
  IL_0030: brfalse.s IL_0079
  IL_0032: call 0x0A00017B  // ::get_Default
  IL_0037: ldarg.0
  IL_0038: ldfld 0x040014D3  // Plan::<Backup>k__BackingField
  IL_003D: ldarg.1
  IL_003E: ldfld 0x040014D3  // Plan::<Backup>k__BackingField
  IL_0043: callvirt 0x0A000180  // ::Equals
  IL_0048: brfalse.s IL_0079
  IL_004A: call 0x0A000C4A  // ::get_Default
  IL_004F: ldarg.0
  IL_0050: ldfld 0x040014D4  // Plan::<Current>k__BackingField
  IL_0055: ldarg.1
  IL_0056: ldfld 0x040014D4  // Plan::<Current>k__BackingField
  IL_005B: callvirt 0x0A000C4C  // ::Equals
  IL_0060: brfalse.s IL_0079
  IL_0062: call 0x0A000C4A  // ::get_Default
  IL_0067: ldarg.0
  IL_0068: ldfld 0x040014D5  // Plan::<Next>k__BackingField
  IL_006D: ldarg.1
  IL_006E: ldfld 0x040014D5  // Plan::<Next>k__BackingField
  IL_0073: callvirt 0x0A000C4C  // ::Equals
  IL_0078: ret
  IL_0079: ldc.i4.0
  IL_007A: ret
  IL_007B: ldc.i4.1
  IL_007C: ret
.end

.method 0x060016A1 Plan::<Clone>$
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: newobj 0x060016A2  // Plan::.ctor
  IL_0006: ret
.end

.method 0x060016A2 Plan::.ctor
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x0A000008  // System.Object::.ctor
  IL_0006: ldarg.0
  IL_0007: ldarg.1
  IL_0008: ldfld 0x040014D2  // Plan::<Root>k__BackingField
  IL_000D: stfld 0x040014D2  // Plan::<Root>k__BackingField
  IL_0012: ldarg.0
  IL_0013: ldarg.1
  IL_0014: ldfld 0x040014D3  // Plan::<Backup>k__BackingField
  IL_0019: stfld 0x040014D3  // Plan::<Backup>k__BackingField
  IL_001E: ldarg.0
  IL_001F: ldarg.1
  IL_0020: ldfld 0x040014D4  // Plan::<Current>k__BackingField
  IL_0025: stfld 0x040014D4  // Plan::<Current>k__BackingField
  IL_002A: ldarg.0
  IL_002B: ldarg.1
  IL_002C: ldfld 0x040014D5  // Plan::<Next>k__BackingField
  IL_0031: stfld 0x040014D5  // Plan::<Next>k__BackingField
  IL_0036: ret
.end

.method 0x060016A3 Plan::Deconstruct
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: ldarg.0
  IL_0002: call 0x06001691  // Plan::get_Root
  IL_0007: stind.ref
  IL_0008: ldarg.2
  IL_0009: ldarg.0
  IL_000A: call 0x06001693  // Plan::get_Backup
  IL_000F: stind.ref
  IL_0010: ldarg.3
  IL_0011: ldarg.0
  IL_0012: call 0x06001695  // Plan::get_Current
  IL_0017: stind.ref
  IL_0018: ldarg.s 4
  IL_001A: ldarg.0
  IL_001B: call 0x06001697  // Plan::get_Next
  IL_0020: stind.ref
  IL_0021: ret
.end

.method 0x060016A4 <>c::.cctor
.header 0x2 8 0x0
  IL_0000: newobj 0x060016A5  // <>c::.ctor
  IL_0005: stsfld 0x040014D6  // <>c::<>9
  IL_000A: ret
.end

.method 0x060016A6 <>c::<Inspect>b__9_0
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: ldstr 0x7000E723  // "RELEASE-MANIFEST.txt"
  IL_0006: call 0x0A0002BE  // System.String::op_Inequality
  IL_000B: ret
.end

.method 0x060016A8 <>c__DisplayClass11_0::<Extract>b__0
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x040014D8  // <>c__DisplayClass11_0::archive
  IL_0006: ldarg.1
  IL_0007: callvirt 0x0A00096F  // System.IO.Compression.ZipArchive::GetEntry
  IL_000C: ldnull
  IL_000D: ceq
  IL_000F: ret
.end

.method 0x060016AB <>c__DisplayClass14_1::<Apply>b__0
.header 0x301b 2 0x11000449
  IL_0000: ldarg.0
  IL_0001: ldfld 0x040014DB  // <>c__DisplayClass14_1::CS$<>8__locals1
  IL_0006: ldfld 0x040014D9  // <>c__DisplayClass14_0::plan
  IL_000B: callvirt 0x06001693  // Plan::get_Backup
  IL_0010: ldarg.0
  IL_0011: ldfld 0x040014DA  // <>c__DisplayClass14_1::name
  IL_0016: call 0x0A00010B  // System.IO.Path::Combine
  IL_001B: call 0x0A0002FD  // System.IO.File::OpenRead
  IL_0020: stloc.0
  IL_0021: ldloc.0
  IL_0022: ldarg.1
  IL_0023: callvirt 0x0A00053B  // System.IO.Stream::CopyTo
  IL_0028: leave.s IL_0034
  IL_002A: ldloc.0
  IL_002B: brfalse.s IL_0033
  IL_002D: ldloc.0
  IL_002E: callvirt 0x0A00005F  // System.IDisposable::Dispose
  IL_0033: endfinally
  IL_0034: ret
.eh.small 2 33 9 42 10 0
.end

.method 0x060016AD <>c__DisplayClass16_0::<Finish>g__Report|0
.header 0x3013 3 0x11000514
  IL_0000: newobj 0x060016AE  // <>c__DisplayClass16_1::.ctor
  IL_0005: stloc.0
  IL_0006: ldloc.0
  IL_0007: ldarg.0
  IL_0008: stfld 0x040014DF  // <>c__DisplayClass16_1::CS$<>8__locals1
  IL_000D: ldloc.0
  IL_000E: ldarg.1
  IL_000F: stfld 0x040014DE  // <>c__DisplayClass16_1::message
  IL_0014: ldarg.0
  IL_0015: ldfld 0x040014DC  // <>c__DisplayClass16_0::root
  IL_001A: call 0x06001670  // RuinaModStudio.Services.PortableUpdate::LogFile
  IL_001F: ldloc.0
  IL_0020: ldftn 0x060016AF  // <>c__DisplayClass16_1::<Finish>b__1
  IL_0026: newobj 0x0A0002FE  // ::.ctor
  IL_002B: ldc.i4.1
  IL_002C: call 0x060018F4  // RuinaModStudio.Services.UserDataFile::Write
  IL_0031: ret
.end

.method 0x060016AF <>c__DisplayClass16_1::<Finish>b__1
.header 0x301b 4 0x11000515
  IL_0000: ldarg.1
  IL_0001: ldnull
  IL_0002: ldc.i4.m1
  IL_0003: ldc.i4.1
  IL_0004: newobj 0x0A000A61  // System.IO.StreamWriter::.ctor
  IL_0009: stloc.0
  IL_000A: ldloc.0
  IL_000B: ldc.i4.s 10
  IL_000D: ldc.i4.3
  IL_000E: newobj 0x0A0000C7  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::.ctor
  IL_0013: stloc.1
  IL_0014: ldloca.s 1
  IL_0016: call 0x0A0000C9  // System.DateTime::get_Now
  IL_001B: ldstr 0x70028E14  // "yyyy-MM-dd HH:mm:ss"
  IL_0020: call 0x2B000004  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_0025: ldloca.s 1
  IL_0027: ldstr 0x70003AF2  // "    "
  IL_002C: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_0031: ldloca.s 1
  IL_0033: ldarg.0
  IL_0034: ldfld 0x040014DE  // <>c__DisplayClass16_1::message
  IL_0039: call 0x0A0000CB  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_003E: ldloca.s 1
  IL_0040: ldstr 0x70028EDA  // "\n回退副本 "
  IL_0045: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_004A: ldloca.s 1
  IL_004C: ldarg.0
  IL_004D: ldfld 0x040014DF  // <>c__DisplayClass16_1::CS$<>8__locals1
  IL_0052: ldfld 0x040014DD  // <>c__DisplayClass16_0::backup
  IL_0057: callvirt 0x0A000719  // System.IO.FileSystemInfo::get_FullName
  IL_005C: call 0x0A0000CB  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_0061: ldloca.s 1
  IL_0063: call 0x0A0000CE  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::ToStringAndClear
  IL_0068: callvirt 0x0A000A62  // System.IO.TextWriter::Write
  IL_006D: leave.s IL_0079
  IL_006F: ldloc.0
  IL_0070: brfalse.s IL_0078
  IL_0072: ldloc.0
  IL_0073: callvirt 0x0A00005F  // System.IDisposable::Dispose
  IL_0078: endfinally
  IL_0079: ret
.eh.small 2 10 101 111 10 0
.end
