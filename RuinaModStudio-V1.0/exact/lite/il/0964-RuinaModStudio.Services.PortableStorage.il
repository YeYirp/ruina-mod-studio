
.method 0x06001650 RuinaModStudio.Services.PortableStorage::get_Thumbs
.header 0x2 8 0x0
  IL_0000: call 0x060018F0  // RuinaModStudio.Services.UserDataFile::get_StudioDirectory
  IL_0005: ldstr 0x70020B19  // "Cache"
  IL_000A: ldstr 0x70028722  // "Thumbnails"
  IL_000F: call 0x0A000474  // System.IO.Path::Combine
  IL_0014: ret
.end

.method 0x06001651 RuinaModStudio.Services.PortableStorage::get_Logs
.header 0x2 8 0x0
  IL_0000: call 0x060018F0  // RuinaModStudio.Services.UserDataFile::get_StudioDirectory
  IL_0005: ldstr 0x70028738  // "Logs"
  IL_000A: call 0x0A00010B  // System.IO.Path::Combine
  IL_000F: ret
.end

.method 0x06001652 RuinaModStudio.Services.PortableStorage::Owned
.header 0x301b 2 0x11000502
  IL_0000: ldarg.0
  IL_0001: callvirt 0x0A0008B1  // System.IO.FileSystemInfo::get_Attributes
  IL_0006: ldc.i4 1024
  IL_000B: and
  IL_000C: brfalse.s IL_0010
  IL_000E: ldc.i4.0
  IL_000F: ret
  IL_0010: ldarg.0
  IL_0011: callvirt 0x0A000467  // System.IO.FileSystemInfo::get_Name
  IL_0016: ldarg.1
  IL_0017: brtrue.s IL_0020
  IL_0019: ldstr 0x70028742  // "\\Arms-[a-f0-9]{32}\\.log\\z"
  IL_001E: br.s IL_0025
  IL_0020: ldstr 0x70028776  // "\\A[A-F0-9]{64}\\.thumb\\z"
  IL_0025: call 0x0A0009D3  // System.Text.RegularExpressions.Regex::IsMatch
  IL_002A: brtrue.s IL_002E
  IL_002C: ldc.i4.0
  IL_002D: ret
  IL_002E: ldarg.1
  IL_002F: brtrue.s IL_0038
  IL_0031: ldsfld 0x040014BB  // RuinaModStudio.Services.PortableStorage::DiagnosticHeader
  IL_0036: br.s IL_003D
  IL_0038: ldsfld 0x040014BA  // RuinaModStudio.Services.PortableStorage::ThumbnailHeader
  IL_003D: stloc.0
  IL_003E: ldarg.0
  IL_003F: callvirt 0x0A000466  // System.IO.FileInfo::get_Length
  IL_0044: ldloc.0
  IL_0045: ldlen
  IL_0046: conv.i4
  IL_0047: conv.i8
  IL_0048: bge.s IL_004C
  IL_004A: ldc.i4.0
  IL_004B: ret
  IL_004C: ldarg.0
  IL_004D: callvirt 0x0A000AC2  // System.IO.FileInfo::OpenRead
  IL_0052: stloc.1
  IL_0053: ldloc.0
  IL_0054: ldlen
  IL_0055: conv.i4
  IL_0056: newarr 0x010001C0  // System.Byte
  IL_005B: stloc.2
  IL_005C: ldloc.1
  IL_005D: ldloc.2
  IL_005E: call 0x0A0008CB  // ::op_Implicit
  IL_0063: callvirt 0x0A0008D6  // System.IO.Stream::ReadExactly
  IL_0068: ldloc.2
  IL_0069: call 0x0A00045C  // ::op_Implicit
  IL_006E: ldloc.0
  IL_006F: call 0x0A00045C  // ::op_Implicit
  IL_0074: call 0x2B000147  // System.MemoryExtensions::SequenceEqual
  IL_0079: stloc.3
  IL_007A: leave.s IL_0086
  IL_007C: ldloc.1
  IL_007D: brfalse.s IL_0085
  IL_007F: ldloc.1
  IL_0080: callvirt 0x0A00005F  // System.IDisposable::Dispose
  IL_0085: endfinally
  IL_0086: ldloc.3
  IL_0087: ret
.eh.small 2 83 41 124 10 0
.end

.method 0x06001653 RuinaModStudio.Services.PortableStorage::Trim
.header 0x301b 4 0x11000503
  IL_0000: newobj 0x06001664  // <>c__DisplayClass10_0::.ctor
  IL_0005: stloc.0
  IL_0006: ldloc.0
  IL_0007: ldarg.0
  IL_0008: stfld 0x040014C6  // <>c__DisplayClass10_0::images
  IL_000D: ldsfld 0x040014B9  // RuinaModStudio.Services.PortableStorage::Sync
  IL_0012: stloc.1
  IL_0013: ldc.i4.0
  IL_0014: stloc.2
  IL_0015: ldloc.1
  IL_0016: ldloca.s 2
  IL_0018: call 0x0A000916  // System.Threading.Monitor::Enter
  IL_001D: ldloc.0
  IL_001E: ldfld 0x040014C6  // <>c__DisplayClass10_0::images
  IL_0023: brtrue.s IL_002C
  IL_0025: call 0x06001651  // RuinaModStudio.Services.PortableStorage::get_Logs
  IL_002A: br.s IL_0031
  IL_002C: call 0x06001650  // RuinaModStudio.Services.PortableStorage::get_Thumbs
  IL_0031: stloc.3
  IL_0032: ldloc.3
  IL_0033: call 0x06000CF6  // RuinaModStudio.Services.ModProjectService::RequireWritableDestination
  IL_0038: ldloc.3
  IL_0039: call 0x0A0000DD  // System.IO.Directory::Exists
  IL_003E: brtrue.s IL_0049
  IL_0040: ldc.i4.0
  IL_0041: conv.i8
  IL_0042: stloc.s 5
  IL_0044: leave IL_0109
  IL_0049: ldloc.3
  IL_004A: newobj 0x0A0008AB  // System.IO.DirectoryInfo::.ctor
  IL_004F: call 0x0A000C2D  // System.IO.DirectoryInfo::EnumerateFiles
  IL_0054: ldloc.0
  IL_0055: ldftn 0x06001665  // <>c__DisplayClass10_0::<Trim>b__0
  IL_005B: newobj 0x0A000919  // ::.ctor
  IL_0060: call 0x2B0004DC  // System.Linq.Enumerable::Where
  IL_0065: ldsfld 0x040014BD  // <>c::<>9__10_1
  IL_006A: dup
  IL_006B: brtrue.s IL_0084
  IL_006D: pop
  IL_006E: ldsfld 0x040014BC  // <>c::<>9
  IL_0073: ldftn 0x0600165B  // <>c::<Trim>b__10_1
  IL_0079: newobj 0x0A00091A  // ::.ctor
  IL_007E: dup
  IL_007F: stsfld 0x040014BD  // <>c::<>9__10_1
  IL_0084: call 0x2B0004E1  // System.Linq.Enumerable::OrderBy
  IL_0089: call 0x2B0004E2  // System.Linq.Enumerable::ToArray
  IL_008E: dup
  IL_008F: ldsfld 0x040014BE  // <>c::<>9__10_2
  IL_0094: dup
  IL_0095: brtrue.s IL_00AE
  IL_0097: pop
  IL_0098: ldsfld 0x040014BC  // <>c::<>9
  IL_009D: ldftn 0x0600165C  // <>c::<Trim>b__10_2
  IL_00A3: newobj 0x0A00091D  // ::.ctor
  IL_00A8: dup
  IL_00A9: stsfld 0x040014BE  // <>c::<>9__10_2
  IL_00AE: call 0x2B0004E3  // System.Linq.Enumerable::Sum
  IL_00B3: stloc.s 4
  IL_00B5: stloc.s 6
  IL_00B7: ldc.i4.0
  IL_00B8: stloc.s 7
  IL_00BA: br.s IL_00F1
  IL_00BC: ldloc.s 6
  IL_00BE: ldloc.s 7
  IL_00C0: ldelem.ref
  IL_00C1: stloc.s 8
  IL_00C3: ldloc.s 4
  IL_00C5: ldarg.1
  IL_00C6: ble.s IL_00F9
  IL_00C8: ldloc.s 8
  IL_00CA: callvirt 0x0A000719  // System.IO.FileSystemInfo::get_FullName
  IL_00CF: call 0x06000CF6  // RuinaModStudio.Services.ModProjectService::RequireWritableDestination
  IL_00D4: ldloc.s 8
  IL_00D6: callvirt 0x0A000466  // System.IO.FileInfo::get_Length
  IL_00DB: stloc.s 9
  IL_00DD: ldloc.s 8
  IL_00DF: callvirt 0x0A000920  // System.IO.FileSystemInfo::Delete
  IL_00E4: ldloc.s 4
  IL_00E6: ldloc.s 9
  IL_00E8: sub
  IL_00E9: stloc.s 4
  IL_00EB: ldloc.s 7
  IL_00ED: ldc.i4.1
  IL_00EE: add
  IL_00EF: stloc.s 7
  IL_00F1: ldloc.s 7
  IL_00F3: ldloc.s 6
  IL_00F5: ldlen
  IL_00F6: conv.i4
  IL_00F7: blt.s IL_00BC
  IL_00F9: ldloc.s 4
  IL_00FB: stloc.s 5
  IL_00FD: leave.s IL_0109
  IL_00FF: ldloc.2
  IL_0100: brfalse.s IL_0108
  IL_0102: ldloc.1
  IL_0103: call 0x0A000918  // System.Threading.Monitor::Exit
  IL_0108: endfinally
  IL_0109: ldloc.s 5
  IL_010B: ret
.eh.small 2 21 234 255 10 0
.end

.method 0x06001654 RuinaModStudio.Services.PortableStorage::RecordDiagnostic
.header 0x301b 7 0x11000504
  IL_0000: ldsfld 0x040014B9  // RuinaModStudio.Services.PortableStorage::Sync
  IL_0005: stloc.0
  IL_0006: ldc.i4.0
  IL_0007: stloc.1
  IL_0008: ldloc.0
  IL_0009: ldloca.s 1
  IL_000B: call 0x0A000916  // System.Threading.Monitor::Enter
  IL_0010: newobj 0x06001666  // <>c__DisplayClass11_0::.ctor
  IL_0015: stloc.2
  IL_0016: call 0x06001651  // RuinaModStudio.Services.PortableStorage::get_Logs
  IL_001B: ldc.i4.8
  IL_001C: ldc.i4.1
  IL_001D: newobj 0x0A0000C7  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::.ctor
  IL_0022: stloc.3
  IL_0023: ldloca.s 3
  IL_0025: ldstr 0x70021EE2  // "rms-"
  IL_002A: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_002F: ldloca.s 3
  IL_0031: call 0x0A0000FF  // System.Guid::NewGuid
  IL_0036: ldstr 0x700014BB  // "N"
  IL_003B: call 0x2B000010  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_0040: ldloca.s 3
  IL_0042: ldstr 0x700287A6  // ".log"
  IL_0047: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_004C: ldloca.s 3
  IL_004E: call 0x0A0000CE  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::ToStringAndClear
  IL_0053: call 0x0A00010B  // System.IO.Path::Combine
  IL_0058: ldloc.2
  IL_0059: call 0x0A000635  // System.Text.Encoding::get_UTF8
  IL_005E: ldarg.0
  IL_005F: ldc.i4.0
  IL_0060: ldarg.0
  IL_0061: callvirt 0x0A0000D0  // System.String::get_Length
  IL_0066: ldc.i4 65536
  IL_006B: call 0x0A000357  // System.Math::Min
  IL_0070: callvirt 0x0A000100  // System.String::Substring
  IL_0075: callvirt 0x0A000636  // System.Text.Encoding::GetBytes
  IL_007A: stfld 0x040014C7  // <>c__DisplayClass11_0::bytes
  IL_007F: ldc.i4.0
  IL_0080: ldc.i4 4194304
  IL_0085: conv.i8
  IL_0086: ldloc.2
  IL_0087: ldfld 0x040014C7  // <>c__DisplayClass11_0::bytes
  IL_008C: ldlen
  IL_008D: conv.i4
  IL_008E: conv.i8
  IL_008F: sub
  IL_0090: ldsfld 0x040014BB  // RuinaModStudio.Services.PortableStorage::DiagnosticHeader
  IL_0095: ldlen
  IL_0096: conv.i4
  IL_0097: conv.i8
  IL_0098: sub
  IL_0099: call 0x06001653  // RuinaModStudio.Services.PortableStorage::Trim
  IL_009E: pop
  IL_009F: ldloc.2
  IL_00A0: ldftn 0x06001667  // <>c__DisplayClass11_0::<RecordDiagnostic>b__0
  IL_00A6: newobj 0x0A0002FE  // ::.ctor
  IL_00AB: ldc.i4.0
  IL_00AC: call 0x060018F4  // RuinaModStudio.Services.UserDataFile::Write
  IL_00B1: leave.s IL_00BD
  IL_00B3: ldloc.1
  IL_00B4: brfalse.s IL_00BC
  IL_00B6: ldloc.0
  IL_00B7: call 0x0A000918  // System.Threading.Monitor::Exit
  IL_00BC: endfinally
  IL_00BD: ret
.eh.small 2 8 171 179 10 0
.end

.method 0x06001655 RuinaModStudio.Services.PortableStorage::Thumbnail
.header 0x301b 11 0x11000505
  IL_0000: newobj 0x06001668  // <>c__DisplayClass12_0::.ctor
  IL_0005: stloc.0
  IL_0006: ldarg.0
  IL_0007: call 0x0A0002FD  // System.IO.File::OpenRead
  IL_000C: stloc.1
  IL_000D: ldloc.1
  IL_000E: callvirt 0x0A0008D5  // System.IO.Stream::get_Length
  IL_0013: ldc.i4 33554432
  IL_0018: conv.i8
  IL_0019: ble.s IL_0026
  IL_001B: ldstr 0x700287B0  // "图片大于 32 MiB，已跳过缩略图。"
  IL_0020: newobj 0x0A0001F7  // System.IO.InvalidDataException::.ctor
  IL_0025: throw
  IL_0026: ldnull
  IL_0027: stloc.2
  IL_0028: ldarg.1
  IL_0029: brfalse IL_014E
  IL_002E: ldloc.1
  IL_002F: call 0x0A0008E2  // System.Security.Cryptography.SHA256::HashData
  IL_0034: call 0x0A0007FD  // System.Convert::ToHexString
  IL_0039: stloc.s 5
  IL_003B: ldloc.1
  IL_003C: ldc.i4.0
  IL_003D: conv.i8
  IL_003E: callvirt 0x0A0008E3  // System.IO.Stream::set_Position
  IL_0043: call 0x06001650  // RuinaModStudio.Services.PortableStorage::get_Thumbs
  IL_0048: ldloc.s 5
  IL_004A: ldstr 0x700287D8  // ".thumb"
  IL_004F: call 0x0A0000DE  // System.String::Concat
  IL_0054: call 0x0A00010B  // System.IO.Path::Combine
  IL_0059: stloc.2
  IL_005A: ldloc.2
  IL_005B: call 0x06000CF6  // RuinaModStudio.Services.ModProjectService::RequireWritableDestination
  IL_0060: ldloc.2
  IL_0061: newobj 0x0A000465  // System.IO.FileInfo::.ctor
  IL_0066: stloc.s 6
  IL_0068: ldloc.s 6
  IL_006A: callvirt 0x0A000C2E  // System.IO.FileSystemInfo::get_Exists
  IL_006F: brfalse IL_0118
  IL_0074: ldloc.s 6
  IL_0076: callvirt 0x0A000466  // System.IO.FileInfo::get_Length
  IL_007B: ldc.i4 1048576
  IL_0080: conv.i8
  IL_0081: bge IL_0118
  IL_0086: ldloc.s 6
  IL_0088: ldc.i4.1
  IL_0089: call 0x06001652  // RuinaModStudio.Services.PortableStorage::Owned
  IL_008E: brfalse IL_0118
  IL_0093: ldloc.s 6
  IL_0095: callvirt 0x0A000AC2  // System.IO.FileInfo::OpenRead
  IL_009A: stloc.s 7
  IL_009C: ldloc.s 7
  IL_009E: ldsfld 0x040014BA  // RuinaModStudio.Services.PortableStorage::ThumbnailHeader
  IL_00A3: ldlen
  IL_00A4: conv.i4
  IL_00A5: conv.i8
  IL_00A6: callvirt 0x0A0008E3  // System.IO.Stream::set_Position
  IL_00AB: ldc.i4.s 32
  IL_00AD: newarr 0x010001C0  // System.Byte
  IL_00B2: stloc.s 8
  IL_00B4: ldloc.s 7
  IL_00B6: ldloc.s 8
  IL_00B8: call 0x0A0008CB  // ::op_Implicit
  IL_00BD: callvirt 0x0A0008D6  // System.IO.Stream::ReadExactly
  IL_00C2: ldloc.s 7
  IL_00C4: callvirt 0x0A0008D5  // System.IO.Stream::get_Length
  IL_00C9: ldloc.s 7
  IL_00CB: callvirt 0x0A000B82  // System.IO.Stream::get_Position
  IL_00D0: sub
  IL_00D1: conv.ovf.i
  IL_00D2: newarr 0x010001C0  // System.Byte
  IL_00D7: stloc.s 9
  IL_00D9: ldloc.s 7
  IL_00DB: ldloc.s 9
  IL_00DD: call 0x0A0008CB  // ::op_Implicit
  IL_00E2: callvirt 0x0A0008D6  // System.IO.Stream::ReadExactly
  IL_00E7: ldloc.s 9
  IL_00E9: call 0x0A0007FC  // System.Security.Cryptography.SHA256::HashData
  IL_00EE: call 0x0A00045C  // ::op_Implicit
  IL_00F3: ldloc.s 8
  IL_00F5: call 0x0A00045C  // ::op_Implicit
  IL_00FA: call 0x2B000147  // System.MemoryExtensions::SequenceEqual
  IL_00FF: brfalse.s IL_010A
  IL_0101: ldloc.s 9
  IL_0103: stloc.s 10
  IL_0105: leave IL_0289
  IL_010A: leave.s IL_0118
  IL_010C: ldloc.s 7
  IL_010E: brfalse.s IL_0117
  IL_0110: ldloc.s 7
  IL_0112: callvirt 0x0A00005F  // System.IDisposable::Dispose
  IL_0117: endfinally
  IL_0118: leave.s IL_014E
  IL_011A: isinst 0x01000059  // System.Exception
  IL_011F: dup
  IL_0120: brtrue.s IL_0126
  IL_0122: pop
  IL_0123: ldc.i4.0
  IL_0124: br.s IL_0147
  IL_0126: stloc.s 11
  IL_0128: ldloc.s 11
  IL_012A: isinst 0x01000134  // System.IO.IOException
  IL_012F: brtrue.s IL_013A
  IL_0131: ldloc.s 11
  IL_0133: isinst 0x01000149  // System.UnauthorizedAccessException
  IL_0138: brfalse.s IL_013F
  IL_013A: ldc.i4.1
  IL_013B: stloc.s 12
  IL_013D: br.s IL_0142
  IL_013F: ldc.i4.0
  IL_0140: stloc.s 12
  IL_0142: ldloc.s 12
  IL_0144: ldc.i4.0
  IL_0145: cgt.un
  IL_0147: endfilter
  IL_0149: pop
  IL_014A: ldnull
  IL_014B: stloc.2
  IL_014C: leave.s IL_014E
  IL_014E: ldarg.0
  IL_014F: call 0x060013BB  // RuinaModStudio.Services.ImageEdit::Open
  IL_0154: stloc.3
  IL_0155: ldc.r8 0x1.0000000000000p+0
  IL_015E: ldc.r8 0x1.4000000000000p+8
  IL_0167: ldloc.3
  IL_0168: callvirt 0x0A000582  // SkiaSharp.SKBitmap::get_Width
  IL_016D: ldloc.3
  IL_016E: callvirt 0x0A000583  // SkiaSharp.SKBitmap::get_Height
  IL_0173: call 0x0A00019B  // System.Math::Max
  IL_0178: conv.r8
  IL_0179: div
  IL_017A: call 0x0A00062B  // System.Math::Min
  IL_017F: stloc.s 4
  IL_0181: ldloc.0
  IL_0182: ldc.i4.0
  IL_0183: ldc.i4.0
  IL_0184: ldloc.3
  IL_0185: callvirt 0x0A000582  // SkiaSharp.SKBitmap::get_Width
  IL_018A: ldloc.3
  IL_018B: callvirt 0x0A000583  // SkiaSharp.SKBitmap::get_Height
  IL_0190: ldc.i4.1
  IL_0191: ldloc.3
  IL_0192: callvirt 0x0A000582  // SkiaSharp.SKBitmap::get_Width
  IL_0197: conv.r8
  IL_0198: ldloc.s 4
  IL_019A: mul
  IL_019B: call 0x0A0005E3  // System.Math::Round
  IL_01A0: conv.i4
  IL_01A1: call 0x0A00019B  // System.Math::Max
  IL_01A6: ldc.i4.1
  IL_01A7: ldloc.3
  IL_01A8: callvirt 0x0A000583  // SkiaSharp.SKBitmap::get_Height
  IL_01AD: conv.r8
  IL_01AE: ldloc.s 4
  IL_01B0: mul
  IL_01B1: call 0x0A0005E3  // System.Math::Round
  IL_01B6: conv.i4
  IL_01B7: call 0x0A00019B  // System.Math::Max
  IL_01BC: ldc.i4.0
  IL_01BD: ldc.i4.0
  IL_01BE: ldc.i4.0
  IL_01BF: ldc.i4.0
  IL_01C0: newobj 0x060013A5  // RuinaModStudio.Services.ImageEdit::.ctor
  IL_01C5: ldloc.3
  IL_01C6: ldc.i4.4
  IL_01C7: call 0x060013BC  // RuinaModStudio.Services.ImageEdit::Render
  IL_01CC: stfld 0x040014C8  // <>c__DisplayClass12_0::thumb
  IL_01D1: ldloc.2
  IL_01D2: brfalse IL_026B
  IL_01D7: ldsfld 0x040014B9  // RuinaModStudio.Services.PortableStorage::Sync
  IL_01DC: stloc.s 13
  IL_01DE: ldc.i4.0
  IL_01DF: stloc.s 14
  IL_01E1: ldloc.s 13
  IL_01E3: ldloca.s 14
  IL_01E5: call 0x0A000916  // System.Threading.Monitor::Enter
  IL_01EA: ldloc.2
  IL_01EB: call 0x0A0002AC  // System.IO.File::Exists
  IL_01F0: brtrue.s IL_0229
  IL_01F2: ldc.i4.1
  IL_01F3: ldc.i4 33554432
  IL_01F8: conv.i8
  IL_01F9: ldloc.0
  IL_01FA: ldfld 0x040014C8  // <>c__DisplayClass12_0::thumb
  IL_01FF: ldlen
  IL_0200: conv.i4
  IL_0201: conv.i8
  IL_0202: sub
  IL_0203: ldsfld 0x040014BA  // RuinaModStudio.Services.PortableStorage::ThumbnailHeader
  IL_0208: ldlen
  IL_0209: conv.i4
  IL_020A: conv.i8
  IL_020B: sub
  IL_020C: ldc.i4.s 32
  IL_020E: conv.i8
  IL_020F: sub
  IL_0210: call 0x06001653  // RuinaModStudio.Services.PortableStorage::Trim
  IL_0215: pop
  IL_0216: ldloc.2
  IL_0217: ldloc.0
  IL_0218: ldftn 0x06001669  // <>c__DisplayClass12_0::<Thumbnail>b__0
  IL_021E: newobj 0x0A0002FE  // ::.ctor
  IL_0223: ldc.i4.0
  IL_0224: call 0x060018F4  // RuinaModStudio.Services.UserDataFile::Write
  IL_0229: leave.s IL_0237
  IL_022B: ldloc.s 14
  IL_022D: brfalse.s IL_0236
  IL_022F: ldloc.s 13
  IL_0231: call 0x0A000918  // System.Threading.Monitor::Exit
  IL_0236: endfinally
  IL_0237: leave.s IL_026B
  IL_0239: isinst 0x01000059  // System.Exception
  IL_023E: dup
  IL_023F: brtrue.s IL_0245
  IL_0241: pop
  IL_0242: ldc.i4.0
  IL_0243: br.s IL_0266
  IL_0245: stloc.s 15
  IL_0247: ldloc.s 15
  IL_0249: isinst 0x01000134  // System.IO.IOException
  IL_024E: brtrue.s IL_0259
  IL_0250: ldloc.s 15
  IL_0252: isinst 0x01000149  // System.UnauthorizedAccessException
  IL_0257: brfalse.s IL_025E
  IL_0259: ldc.i4.1
  IL_025A: stloc.s 14
  IL_025C: br.s IL_0261
  IL_025E: ldc.i4.0
  IL_025F: stloc.s 14
  IL_0261: ldloc.s 14
  IL_0263: ldc.i4.0
  IL_0264: cgt.un
  IL_0266: endfilter
  IL_0268: pop
  IL_0269: leave.s IL_026B
  IL_026B: ldloc.0
  IL_026C: ldfld 0x040014C8  // <>c__DisplayClass12_0::thumb
  IL_0271: stloc.s 10
  IL_0273: leave.s IL_0289
  IL_0275: ldloc.3
  IL_0276: brfalse.s IL_027E
  IL_0278: ldloc.3
  IL_0279: callvirt 0x0A00005F  // System.IDisposable::Dispose
  IL_027E: endfinally
  IL_027F: ldloc.1
  IL_0280: brfalse.s IL_0288
  IL_0282: ldloc.1
  IL_0283: callvirt 0x0A00005F  // System.IDisposable::Dispose
  IL_0288: endfinally
  IL_0289: ldloc.s 10
  IL_028B: ret
.eh.fat 2 156 112 268 12 0
.eh.fat 1 90 192 329 5 282
.eh.fat 2 481 74 555 12 0
.eh.fat 1 471 98 616 3 569
.eh.fat 2 341 288 629 10 0
.eh.fat 2 13 626 639 10 0
.end

.method 0x06001656 RuinaModStudio.Services.PortableStorage::Report
.header 0x301b 5 0x11000506
  IL_0000: newobj 0x0600166A  // <>c__DisplayClass13_0::.ctor
  IL_0005: stloc.0
  IL_0006: ldloc.0
  IL_0007: ldarg.1
  IL_0008: stfld 0x040014C9  // <>c__DisplayClass13_0::cancel
  IL_000D: ldloc.0
  IL_000E: ldarg.0
  IL_000F: stfld 0x040014CA  // <>c__DisplayClass13_0::resume
  IL_0014: ldloc.0
  IL_0015: call 0x060018F0  // RuinaModStudio.Services.UserDataFile::get_StudioDirectory
  IL_001A: stfld 0x040014CB  // <>c__DisplayClass13_0::root
  IL_001F: ldloc.0
  IL_0020: ldfld 0x040014CB  // <>c__DisplayClass13_0::root
  IL_0025: call 0x06000CF6  // RuinaModStudio.Services.ModProjectService::RequireWritableDestination
  IL_002A: newobj 0x0A00016A  // ::.ctor
  IL_002F: stloc.1
  IL_0030: newobj 0x0A000C2F  // ::.ctor
  IL_0035: stloc.2
  IL_0036: ldloc.0
  IL_0037: ldfld 0x040014CB  // <>c__DisplayClass13_0::root
  IL_003C: call 0x0A0000DD  // System.IO.Directory::Exists
  IL_0041: brfalse.s IL_00AD
  IL_0043: ldloc.0
  IL_0044: ldfld 0x040014CB  // <>c__DisplayClass13_0::root
  IL_0049: newobj 0x0A0008AB  // System.IO.DirectoryInfo::.ctor
  IL_004E: ldstr 0x7001670A  // "*"
  IL_0053: newobj 0x0A000B62  // System.IO.EnumerationOptions::.ctor
  IL_0058: dup
  IL_0059: ldc.i4.1
  IL_005A: callvirt 0x0A000B68  // System.IO.EnumerationOptions::set_RecurseSubdirectories
  IL_005F: dup
  IL_0060: ldc.i4 1024
  IL_0065: callvirt 0x0A000B63  // System.IO.EnumerationOptions::set_AttributesToSkip
  IL_006A: dup
  IL_006B: ldc.i4.1
  IL_006C: callvirt 0x0A000B6A  // System.IO.EnumerationOptions::set_IgnoreInaccessible
  IL_0071: call 0x0A000C30  // System.IO.DirectoryInfo::EnumerateFiles
  IL_0076: callvirt 0x0A000AF3  // ::GetEnumerator
  IL_007B: stloc.s 5
  IL_007D: br.s IL_0096
  IL_007F: ldloc.s 5
  IL_0081: callvirt 0x0A000AF4  // ::get_Current
  IL_0086: stloc.s 6
  IL_0088: ldloc.0
  IL_0089: callvirt 0x0600166B  // <>c__DisplayClass13_0::<Report>g__Check|0
  IL_008E: ldloc.2
  IL_008F: ldloc.s 6
  IL_0091: callvirt 0x0A000C31  // ::Add
  IL_0096: ldloc.s 5
  IL_0098: callvirt 0x0A00005D  // System.Collections.IEnumerator::MoveNext
  IL_009D: brtrue.s IL_007F
  IL_009F: leave.s IL_00AD
  IL_00A1: ldloc.s 5
  IL_00A3: brfalse.s IL_00AC
  IL_00A5: ldloc.s 5
  IL_00A7: callvirt 0x0A00005F  // System.IDisposable::Dispose
  IL_00AC: endfinally
  IL_00AD: ldsfld 0x040014CE  // RuinaModStudio.Services.PortableUpdate::Files
  IL_00B2: ldsfld 0x040014BF  // <>c::<>9__13_2
  IL_00B7: dup
  IL_00B8: brtrue.s IL_00D1
  IL_00BA: pop
  IL_00BB: ldsfld 0x040014BC  // <>c::<>9
  IL_00C0: ldftn 0x0600165D  // <>c::<Report>b__13_2
  IL_00C6: newobj 0x0A000B0F  // ::.ctor
  IL_00CB: dup
  IL_00CC: stsfld 0x040014BF  // <>c::<>9__13_2
  IL_00D1: call 0x2B00056F  // System.Linq.Enumerable::Select
  IL_00D6: ldsfld 0x040014C0  // <>c::<>9__13_3
  IL_00DB: dup
  IL_00DC: brtrue.s IL_00F5
  IL_00DE: pop
  IL_00DF: ldsfld 0x040014BC  // <>c::<>9
  IL_00E4: ldftn 0x0600165E  // <>c::<Report>b__13_3
  IL_00EA: newobj 0x0A000919  // ::.ctor
  IL_00EF: dup
  IL_00F0: stsfld 0x040014C0  // <>c::<>9__13_3
  IL_00F5: call 0x2B0004DC  // System.Linq.Enumerable::Where
  IL_00FA: call 0x2B0004E2  // System.Linq.Enumerable::ToArray
  IL_00FF: stloc.3
  IL_0100: ldloc.1
  IL_0101: ldstr 0x700287E6  // "程序发行文件"
  IL_0106: ldloc.3
  IL_0107: call 0x06001658  // RuinaModStudio.Services.PortableStorage::<Report>g__Row|13_4
  IL_010C: callvirt 0x0A0001FA  // ::Add
  IL_0111: ldloc.1
  IL_0112: ldstr 0x700287F4  // "自产数据合计"
  IL_0117: ldloc.2
  IL_0118: call 0x06001658  // RuinaModStudio.Services.PortableStorage::<Report>g__Row|13_4
  IL_011D: callvirt 0x0A0001FA  // ::Add
  IL_0122: ldloc.2
  IL_0123: ldloc.0
  IL_0124: ldftn 0x0600166D  // <>c__DisplayClass13_0::<Report>g__Category|5
  IL_012A: newobj 0x0A000B10  // ::.ctor
  IL_012F: call 0x2B0005C5  // System.Linq.Enumerable::ToLookup
  IL_0134: stloc.s 4
  IL_0136: ldc.i4.8
  IL_0137: newarr 0x01000006  // System.String
  IL_013C: dup
  IL_013D: ldc.i4.0
  IL_013E: ldstr 0x7000DE98  // "离线组件"
  IL_0143: stelem.ref
  IL_0144: dup
  IL_0145: ldc.i4.1
  IL_0146: ldstr 0x70028802  // "缓存"
  IL_014B: stelem.ref
  IL_014C: dup
  IL_014D: ldc.i4.2
  IL_014E: ldstr 0x70028808  // "日志"
  IL_0153: stelem.ref
  IL_0154: dup
  IL_0155: ldc.i4.3
  IL_0156: ldstr 0x7001A923  // "工程"
  IL_015B: stelem.ref
  IL_015C: dup
  IL_015D: ldc.i4.4
  IL_015E: ldstr 0x7002880E  // "手动快照"
  IL_0163: stelem.ref
  IL_0164: dup
  IL_0165: ldc.i4.5
  IL_0166: ldstr 0x70016EA9  // "自动文件历史"
  IL_016B: stelem.ref
  IL_016C: dup
  IL_016D: ldc.i4.6
  IL_016E: ldstr 0x70028818  // "备份及版本回退"
  IL_0173: stelem.ref
  IL_0174: dup
  IL_0175: ldc.i4.7
  IL_0176: ldstr 0x70028828  // "其他数据"
  IL_017B: stelem.ref
  IL_017C: stloc.s 7
  IL_017E: ldc.i4.0
  IL_017F: stloc.s 8
  IL_0181: br.s IL_01A6
  IL_0183: ldloc.s 7
  IL_0185: ldloc.s 8
  IL_0187: ldelem.ref
  IL_0188: stloc.s 9
  IL_018A: ldloc.1
  IL_018B: ldloc.s 9
  IL_018D: ldloc.s 4
  IL_018F: ldloc.s 9
  IL_0191: callvirt 0x0A000C33  // ::get_Item
  IL_0196: call 0x06001658  // RuinaModStudio.Services.PortableStorage::<Report>g__Row|13_4
  IL_019B: callvirt 0x0A0001FA  // ::Add
  IL_01A0: ldloc.s 8
  IL_01A2: ldc.i4.1
  IL_01A3: add
  IL_01A4: stloc.s 8
  IL_01A6: ldloc.s 8
  IL_01A8: ldloc.s 7
  IL_01AA: ldlen
  IL_01AB: conv.i4
  IL_01AC: blt.s IL_0183
  IL_01AE: ldarg.2
  IL_01AF: brfalse IL_02E3
  IL_01B4: ldloc.1
  IL_01B5: ldstr 0x70028832  // "\n自产数据中内容相同的文件（256 KiB 以上，最多 20 组，每组前 6 项）"
  IL_01BA: callvirt 0x0A0001FA  // ::Add
  IL_01BF: ldloc.2
  IL_01C0: ldsfld 0x040014C2  // <>c::<>9__13_8
  IL_01C5: dup
  IL_01C6: brtrue.s IL_01DF
  IL_01C8: pop
  IL_01C9: ldsfld 0x040014BC  // <>c::<>9
  IL_01CE: ldftn 0x06001660  // <>c::<Report>b__13_8
  IL_01D4: newobj 0x0A000919  // ::.ctor
  IL_01D9: dup
  IL_01DA: stsfld 0x040014C2  // <>c::<>9__13_8
  IL_01DF: call 0x2B0004DC  // System.Linq.Enumerable::Where
  IL_01E4: ldsfld 0x040014C3  // <>c::<>9__13_9
  IL_01E9: dup
  IL_01EA: brtrue.s IL_0203
  IL_01EC: pop
  IL_01ED: ldsfld 0x040014BC  // <>c::<>9
  IL_01F2: ldftn 0x06001661  // <>c::<Report>b__13_9
  IL_01F8: newobj 0x0A00091D  // ::.ctor
  IL_01FD: dup
  IL_01FE: stsfld 0x040014C3  // <>c::<>9__13_9
  IL_0203: call 0x2B0005C6  // System.Linq.Enumerable::GroupBy
  IL_0208: ldsfld 0x040014C4  // <>c::<>9__13_10
  IL_020D: dup
  IL_020E: brtrue.s IL_0227
  IL_0210: pop
  IL_0211: ldsfld 0x040014BC  // <>c::<>9
  IL_0216: ldftn 0x06001662  // <>c::<Report>b__13_10
  IL_021C: newobj 0x0A000C34  // ::.ctor
  IL_0221: dup
  IL_0222: stsfld 0x040014C4  // <>c::<>9__13_10
  IL_0227: call 0x2B0005C7  // System.Linq.Enumerable::Where
  IL_022C: ldloc.0
  IL_022D: ldftn 0x0600166F  // <>c__DisplayClass13_0::<Report>b__11
  IL_0233: newobj 0x0A000C35  // ::.ctor
  IL_0238: call 0x2B0005C8  // System.Linq.Enumerable::SelectMany
  IL_023D: ldsfld 0x040014C5  // <>c::<>9__13_12
  IL_0242: dup
  IL_0243: brtrue.s IL_025C
  IL_0245: pop
  IL_0246: ldsfld 0x040014BC  // <>c::<>9
  IL_024B: ldftn 0x06001663  // <>c::<Report>b__13_12
  IL_0251: newobj 0x0A000C36  // ::.ctor
  IL_0256: dup
  IL_0257: stsfld 0x040014C5  // <>c::<>9__13_12
  IL_025C: call 0x2B0005C9  // System.Linq.Enumerable::Where
  IL_0261: ldc.i4.s 20
  IL_0263: call 0x2B0005CA  // System.Linq.Enumerable::Take
  IL_0268: call 0x2B0005CB  // System.Linq.Enumerable::ToList
  IL_026D: stloc.s 10
  IL_026F: ldloc.s 10
  IL_0271: callvirt 0x0A000C37  // ::GetEnumerator
  IL_0276: stloc.s 11
  IL_0278: br.s IL_02B6
  IL_027A: ldloca.s 11
  IL_027C: call 0x0A000C38  // ::get_Current
  IL_0281: stloc.s 12
  IL_0283: ldloc.1
  IL_0284: ldstr 0x7000211F  // "\n"
  IL_0289: ldloc.s 12
  IL_028B: ldc.i4.6
  IL_028C: call 0x2B0005CC  // System.Linq.Enumerable::Take
  IL_0291: ldloc.0
  IL_0292: ldftn 0x0600166C  // <>c__DisplayClass13_0::<Report>g__Rel|1
  IL_0298: newobj 0x0A000B10  // ::.ctor
  IL_029D: call 0x2B000570  // System.Linq.Enumerable::Select
  IL_02A2: call 0x0A0001EE  // System.String::Join
  IL_02A7: ldstr 0x7000211F  // "\n"
  IL_02AC: call 0x0A0000DE  // System.String::Concat
  IL_02B1: callvirt 0x0A0001FA  // ::Add
  IL_02B6: ldloca.s 11
  IL_02B8: call 0x0A000C39  // ::MoveNext
  IL_02BD: brtrue.s IL_027A
  IL_02BF: leave.s IL_02CF
  IL_02C1: ldloca.s 11
  IL_02C3: constrained. 0x1B0003DA
  IL_02C9: callvirt 0x0A00005F  // System.IDisposable::Dispose
  IL_02CE: endfinally
  IL_02CF: ldloc.s 10
  IL_02D1: callvirt 0x0A000C3A  // ::get_Count
  IL_02D6: brtrue.s IL_02E3
  IL_02D8: ldloc.1
  IL_02D9: ldstr 0x70028886  // "没有发现符合条件的重复文件。"
  IL_02DE: callvirt 0x0A0001FA  // ::Add
  IL_02E3: ldstr 0x7000211F  // "\n"
  IL_02E8: ldloc.1
  IL_02E9: call 0x0A0001EE  // System.String::Join
  IL_02EE: ret
.eh.small 2 125 36 161 12 0
.eh.small 2 632 73 705 14 0
.end

.method 0x06001657 RuinaModStudio.Services.PortableStorage::.cctor
.header 0x3013 2 0x11000507
  IL_0000: newobj 0x0A000008  // System.Object::.ctor
  IL_0005: stsfld 0x040014B9  // RuinaModStudio.Services.PortableStorage::Sync
  IL_000A: ldsflda 0x040016E3  // <PrivateImplementationDetails>::974F152BD8F6D978FB1751901C39FF8D8547F642C2FDC438BFFA2EBF68CF48B6
  IL_000F: ldc.i4.s 27
  IL_0011: newobj 0x0A000BBA  // ::.ctor
  IL_0016: stloc.0
  IL_0017: ldloca.s 0
  IL_0019: call 0x0A000C3B  // ::ToArray
  IL_001E: stsfld 0x040014BA  // RuinaModStudio.Services.PortableStorage::ThumbnailHeader
  IL_0023: ldsflda 0x040016E1  // <PrivateImplementationDetails>::70881F92905B332A83CA2A40FFFF8A1D281932BF2471DE6FCDBD0086D7EC6AD8
  IL_0028: ldc.i4.s 28
  IL_002A: newobj 0x0A000BBA  // ::.ctor
  IL_002F: stloc.0
  IL_0030: ldloca.s 0
  IL_0032: call 0x0A000C3B  // ::ToArray
  IL_0037: stsfld 0x040014BB  // RuinaModStudio.Services.PortableStorage::DiagnosticHeader
  IL_003C: ret
.end

.method 0x06001658 RuinaModStudio.Services.PortableStorage::<Report>g__Row|13_4
.header 0x3013 4 0x11000012
  IL_0000: ldloca.s 0
  IL_0002: ldc.i4.s 19
  IL_0004: ldc.i4.3
  IL_0005: call 0x0A0000C7  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::.ctor
  IL_000A: ldloca.s 0
  IL_000C: ldarg.0
  IL_000D: call 0x0A0000CB  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_0012: ldloca.s 0
  IL_0014: ldstr 0x70003AF2  // "    "
  IL_0019: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_001E: ldloca.s 0
  IL_0020: ldarg.1
  IL_0021: ldsfld 0x040014C1  // <>c::<>9__13_6
  IL_0026: dup
  IL_0027: brtrue.s IL_0040
  IL_0029: pop
  IL_002A: ldsfld 0x040014BC  // <>c::<>9
  IL_002F: ldftn 0x0600165F  // <>c::<Report>b__13_6
  IL_0035: newobj 0x0A00091D  // ::.ctor
  IL_003A: dup
  IL_003B: stsfld 0x040014C1  // <>c::<>9__13_6
  IL_0040: call 0x2B0004E3  // System.Linq.Enumerable::Sum
  IL_0045: conv.r8
  IL_0046: ldc.r8 0x1.0000000000000p+20
  IL_004F: div
  IL_0050: ldstr 0x700288A4  // "N2"
  IL_0055: call 0x2B000154  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_005A: ldloca.s 0
  IL_005C: ldstr 0x7001F4A6  // " MiB   ·   "
  IL_0061: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_0066: ldloca.s 0
  IL_0068: ldarg.1
  IL_0069: call 0x2B0005CD  // System.Linq.Enumerable::Count
  IL_006E: call 0x2B000006  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_0073: ldloca.s 0
  IL_0075: ldstr 0x70018624  // " 个文件"
  IL_007A: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_007F: ldloca.s 0
  IL_0081: call 0x0A0000CE  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::ToStringAndClear
  IL_0086: ret
.end

.method 0x06001659 <>c::.cctor
.header 0x2 8 0x0
  IL_0000: newobj 0x0600165A  // <>c::.ctor
  IL_0005: stsfld 0x040014BC  // <>c::<>9
  IL_000A: ret
.end

.method 0x0600165D <>c::<Report>b__13_2
.header 0x2 8 0x0
  IL_0000: call 0x060018EE  // RuinaModStudio.Services.UserDataFile::get_BaseDirectory
  IL_0005: ldarg.1
  IL_0006: call 0x0A00010B  // System.IO.Path::Combine
  IL_000B: newobj 0x0A000465  // System.IO.FileInfo::.ctor
  IL_0010: ret
.end

.method 0x0600165E <>c::<Report>b__13_3
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: callvirt 0x0A000C2E  // System.IO.FileSystemInfo::get_Exists
  IL_0006: brfalse.s IL_0018
  IL_0008: ldarg.1
  IL_0009: callvirt 0x0A0008B1  // System.IO.FileSystemInfo::get_Attributes
  IL_000E: ldc.i4 1024
  IL_0013: and
  IL_0014: ldc.i4.0
  IL_0015: ceq
  IL_0017: ret
  IL_0018: ldc.i4.0
  IL_0019: ret
.end

.method 0x06001660 <>c::<Report>b__13_8
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: callvirt 0x0A000466  // System.IO.FileInfo::get_Length
  IL_0006: ldc.i4 262144
  IL_000B: conv.i8
  IL_000C: clt
  IL_000E: ldc.i4.0
  IL_000F: ceq
  IL_0011: ret
.end

.method 0x06001662 <>c::<Report>b__13_10
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: call 0x2B0005CD  // System.Linq.Enumerable::Count
  IL_0006: ldc.i4.1
  IL_0007: cgt
  IL_0009: ret
.end

.method 0x06001665 <>c__DisplayClass10_0::<Trim>b__0
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: ldarg.0
  IL_0002: ldfld 0x040014C6  // <>c__DisplayClass10_0::images
  IL_0007: call 0x06001652  // RuinaModStudio.Services.PortableStorage::Owned
  IL_000C: ret
.end

.method 0x06001667 <>c__DisplayClass11_0::<RecordDiagnostic>b__0
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: ldsfld 0x040014BB  // RuinaModStudio.Services.PortableStorage::DiagnosticHeader
  IL_0006: call 0x0A00045C  // ::op_Implicit
  IL_000B: callvirt 0x0A000581  // System.IO.Stream::Write
  IL_0010: ldarg.1
  IL_0011: ldarg.0
  IL_0012: ldfld 0x040014C7  // <>c__DisplayClass11_0::bytes
  IL_0017: call 0x0A00045C  // ::op_Implicit
  IL_001C: callvirt 0x0A000581  // System.IO.Stream::Write
  IL_0021: ret
.end

.method 0x06001669 <>c__DisplayClass12_0::<Thumbnail>b__0
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: ldsfld 0x040014BA  // RuinaModStudio.Services.PortableStorage::ThumbnailHeader
  IL_0006: call 0x0A00045C  // ::op_Implicit
  IL_000B: callvirt 0x0A000581  // System.IO.Stream::Write
  IL_0010: ldarg.1
  IL_0011: ldarg.0
  IL_0012: ldfld 0x040014C8  // <>c__DisplayClass12_0::thumb
  IL_0017: call 0x0A0007FC  // System.Security.Cryptography.SHA256::HashData
  IL_001C: call 0x0A00045C  // ::op_Implicit
  IL_0021: callvirt 0x0A000581  // System.IO.Stream::Write
  IL_0026: ldarg.1
  IL_0027: ldarg.0
  IL_0028: ldfld 0x040014C8  // <>c__DisplayClass12_0::thumb
  IL_002D: call 0x0A00045C  // ::op_Implicit
  IL_0032: callvirt 0x0A000581  // System.IO.Stream::Write
  IL_0037: ret
.end

.method 0x0600166B <>c__DisplayClass13_0::<Report>g__Check|0
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldflda 0x040014C9  // <>c__DisplayClass13_0::cancel
  IL_0006: call 0x0A00075C  // System.Threading.CancellationToken::ThrowIfCancellationRequested
  IL_000B: ldarg.0
  IL_000C: ldfld 0x040014CA  // <>c__DisplayClass13_0::resume
  IL_0011: ldarg.0
  IL_0012: ldfld 0x040014C9  // <>c__DisplayClass13_0::cancel
  IL_0017: callvirt 0x0A000B08  // System.Threading.ManualResetEventSlim::Wait
  IL_001C: ret
.end

.method 0x0600166C <>c__DisplayClass13_0::<Report>g__Rel|1
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x040014CB  // <>c__DisplayClass13_0::root
  IL_0006: ldarg.1
  IL_0007: callvirt 0x0A000719  // System.IO.FileSystemInfo::get_FullName
  IL_000C: call 0x0A000353  // System.IO.Path::GetRelativePath
  IL_0011: ret
.end

.method 0x0600166D <>c__DisplayClass13_0::<Report>g__Category|5
.header 0x3013 3 0x11000508
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: call 0x0600166C  // <>c__DisplayClass13_0::<Report>g__Rel|1
  IL_0007: ldsfld 0x0A000477  // System.IO.Path::DirectorySeparatorChar
  IL_000C: ldc.i4.0
  IL_000D: callvirt 0x0A0001F6  // System.String::Split
  IL_0012: ldc.i4.0
  IL_0013: ldelem.ref
  IL_0014: callvirt 0x0A0002FA  // System.String::ToLowerInvariant
  IL_0019: stloc.1
  IL_001A: ldloc.1
  IL_001B: brfalse IL_0124
  IL_0020: ldloc.1
  IL_0021: call 0x0A0000D0  // System.String::get_Length
  IL_0026: stloc.2
  IL_0027: ldloc.2
  IL_0028: ldc.i4.4
  IL_0029: sub
  IL_002A: switch IL_008F,IL_007D,IL_0124,IL_00DD,IL_00A1,IL_0054,IL_006B,IL_00CE
  IL_004F: br IL_0124
  IL_0054: ldloc.1
  IL_0055: ldc.i4.0
  IL_0056: call 0x0A0000D1  // System.String::get_Chars
  IL_005B: stloc.3
  IL_005C: ldloc.3
  IL_005D: ldc.i4.s 115
  IL_005F: beq.s IL_00BF
  IL_0061: ldloc.3
  IL_0062: ldc.i4.s 119
  IL_0064: beq.s IL_00B0
  IL_0066: br IL_0124
  IL_006B: ldloc.1
  IL_006C: ldstr 0x70003F1C  // "components"
  IL_0071: call 0x0A000062  // System.String::op_Equality
  IL_0076: brtrue.s IL_00EC
  IL_0078: br IL_0124
  IL_007D: ldloc.1
  IL_007E: ldstr 0x700288AA  // "cache"
  IL_0083: call 0x0A000062  // System.String::op_Equality
  IL_0088: brtrue.s IL_00F4
  IL_008A: br IL_0124
  IL_008F: ldloc.1
  IL_0090: ldstr 0x70003E6E  // "logs"
  IL_0095: call 0x0A000062  // System.String::op_Equality
  IL_009A: brtrue.s IL_00FC
  IL_009C: br IL_0124
  IL_00A1: ldloc.1
  IL_00A2: ldstr 0x700288B6  // "projects"
  IL_00A7: call 0x0A000062  // System.String::op_Equality
  IL_00AC: brtrue.s IL_0104
  IL_00AE: br.s IL_0124
  IL_00B0: ldloc.1
  IL_00B1: ldstr 0x700288C8  // "workspace"
  IL_00B6: call 0x0A000062  // System.String::op_Equality
  IL_00BB: brtrue.s IL_0104
  IL_00BD: br.s IL_0124
  IL_00BF: ldloc.1
  IL_00C0: ldstr 0x7000247A  // "snapshots"
  IL_00C5: call 0x0A000062  // System.String::op_Equality
  IL_00CA: brtrue.s IL_010C
  IL_00CC: br.s IL_0124
  IL_00CE: ldloc.1
  IL_00CF: ldstr 0x700288DC  // "autohistory"
  IL_00D4: call 0x0A000062  // System.String::op_Equality
  IL_00D9: brtrue.s IL_0114
  IL_00DB: br.s IL_0124
  IL_00DD: ldloc.1
  IL_00DE: ldstr 0x700288F4  // "backups"
  IL_00E3: call 0x0A000062  // System.String::op_Equality
  IL_00E8: brtrue.s IL_011C
  IL_00EA: br.s IL_0124
  IL_00EC: ldstr 0x7000DE98  // "离线组件"
  IL_00F1: stloc.0
  IL_00F2: br.s IL_012A
  IL_00F4: ldstr 0x70028802  // "缓存"
  IL_00F9: stloc.0
  IL_00FA: br.s IL_012A
  IL_00FC: ldstr 0x70028808  // "日志"
  IL_0101: stloc.0
  IL_0102: br.s IL_012A
  IL_0104: ldstr 0x7001A923  // "工程"
  IL_0109: stloc.0
  IL_010A: br.s IL_012A
  IL_010C: ldstr 0x7002880E  // "手动快照"
  IL_0111: stloc.0
  IL_0112: br.s IL_012A
  IL_0114: ldstr 0x70016EA9  // "自动文件历史"
  IL_0119: stloc.0
  IL_011A: br.s IL_012A
  IL_011C: ldstr 0x70028818  // "备份及版本回退"
  IL_0121: stloc.0
  IL_0122: br.s IL_012A
  IL_0124: ldstr 0x70028828  // "其他数据"
  IL_0129: stloc.0
  IL_012A: ldloc.0
  IL_012B: ret
.end

.method 0x0600166E <>c__DisplayClass13_0::<Report>g__Digest|7
.header 0x301b 4 0x11000509
  IL_0000: ldarg.1
  IL_0001: callvirt 0x0A000AC2  // System.IO.FileInfo::OpenRead
  IL_0006: stloc.0
  IL_0007: call 0x0A000961  // System.Security.Cryptography.HashAlgorithmName::get_SHA256
  IL_000C: call 0x0A000962  // System.Security.Cryptography.IncrementalHash::CreateHash
  IL_0011: stloc.1
  IL_0012: ldc.i4 81920
  IL_0017: newarr 0x010001C0  // System.Byte
  IL_001C: stloc.2
  IL_001D: br.s IL_002E
  IL_001F: ldarg.0
  IL_0020: call 0x0600166B  // <>c__DisplayClass13_0::<Report>g__Check|0
  IL_0025: ldloc.1
  IL_0026: ldloc.2
  IL_0027: ldc.i4.0
  IL_0028: ldloc.3
  IL_0029: callvirt 0x0A000963  // System.Security.Cryptography.IncrementalHash::AppendData
  IL_002E: ldloc.0
  IL_002F: ldloc.2
  IL_0030: call 0x0A0008CB  // ::op_Implicit
  IL_0035: callvirt 0x0A0008CC  // System.IO.Stream::Read
  IL_003A: dup
  IL_003B: stloc.3
  IL_003C: brtrue.s IL_001F
  IL_003E: ldloc.1
  IL_003F: callvirt 0x0A000964  // System.Security.Cryptography.IncrementalHash::GetHashAndReset
  IL_0044: call 0x0A0007FD  // System.Convert::ToHexString
  IL_0049: stloc.s 4
  IL_004B: leave.s IL_0061
  IL_004D: ldloc.1
  IL_004E: brfalse.s IL_0056
  IL_0050: ldloc.1
  IL_0051: callvirt 0x0A00005F  // System.IDisposable::Dispose
  IL_0056: endfinally
  IL_0057: ldloc.0
  IL_0058: brfalse.s IL_0060
  IL_005A: ldloc.0
  IL_005B: callvirt 0x0A00005F  // System.IDisposable::Dispose
  IL_0060: endfinally
  IL_0061: ldloc.s 4
  IL_0063: ret
.eh.small 2 18 59 77 10 0
.eh.small 2 7 80 87 10 0
.end

.method 0x0600166F <>c__DisplayClass13_0::<Report>b__11
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: ldarg.0
  IL_0002: ldftn 0x0600166E  // <>c__DisplayClass13_0::<Report>g__Digest|7
  IL_0008: newobj 0x0A000B10  // ::.ctor
  IL_000D: call 0x2B0005CE  // System.Linq.Enumerable::GroupBy
  IL_0012: ret
.end
