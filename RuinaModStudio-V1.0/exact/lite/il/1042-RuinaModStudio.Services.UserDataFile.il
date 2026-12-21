
.method 0x060018EE RuinaModStudio.Services.UserDataFile::get_BaseDirectory
.header 0x2 8 0x0
  IL_0000: ldstr 0x7002B271  // "RuinaModStudio.TestAppData"
  IL_0005: call 0x0A000CCB  // System.AppContext::GetData
  IL_000A: isinst 0x01000006  // System.String
  IL_000F: dup
  IL_0010: brtrue.s IL_0018
  IL_0012: pop
  IL_0013: call 0x060018EF  // RuinaModStudio.Services.UserDataFile::get_PortableExeDirectory
  IL_0018: ret
.end

.method 0x060018EF RuinaModStudio.Services.UserDataFile::get_PortableExeDirectory
.header 0x301b 3 0x1100054f
  IL_0000: call 0x0A000C44  // System.Environment::get_ProcessPath
  IL_0005: stloc.0
  IL_0006: ldloc.0
  IL_0007: call 0x0A0000F8  // System.String::IsNullOrWhiteSpace
  IL_000C: brtrue.s IL_0034
  IL_000E: ldloc.0
  IL_000F: call 0x0A0002FC  // System.IO.Path::GetFileNameWithoutExtension
  IL_0014: ldstr 0x70020CF1  // "RuinaModStudio"
  IL_0019: ldc.i4.5
  IL_001A: call 0x0A0000EA  // System.String::Equals
  IL_001F: brfalse.s IL_0034
  IL_0021: ldloc.0
  IL_0022: call 0x0A000414  // System.IO.Path::GetDirectoryName
  IL_0027: stloc.1
  IL_0028: ldloc.1
  IL_0029: call 0x0A0000F8  // System.String::IsNullOrWhiteSpace
  IL_002E: brtrue.s IL_0034
  IL_0030: ldloc.1
  IL_0031: stloc.2
  IL_0032: leave.s IL_003F
  IL_0034: leave.s IL_0039
  IL_0036: pop
  IL_0037: leave.s IL_0039
  IL_0039: call 0x0A000C47  // System.AppContext::get_BaseDirectory
  IL_003E: ret
  IL_003F: ldloc.2
  IL_0040: ret
.eh.small 0 0 54 54 3 16777217
.end

.method 0x060018F0 RuinaModStudio.Services.UserDataFile::get_StudioDirectory
.header 0x2 8 0x0
  IL_0000: call 0x060018EE  // RuinaModStudio.Services.UserDataFile::get_BaseDirectory
  IL_0005: ldstr 0x70021DAE  // "RuinaData"
  IL_000A: call 0x0A00010B  // System.IO.Path::Combine
  IL_000F: ret
.end

.method 0x060018F1 RuinaModStudio.Services.UserDataFile::get_WorkspaceDirectory
.header 0x2 8 0x0
  IL_0000: call 0x06001641  // RuinaModStudio.Services.PortableLayout::get_Projects
  IL_0005: call 0x06001646  // RuinaModStudio.Services.PortableLayout::Ensure
  IL_000A: ret
.end

.method 0x060018F2 RuinaModStudio.Services.UserDataFile::get_LegacyDirectory
.header 0x2 8 0x0
  IL_0000: ldc.i4.s 26
  IL_0002: ldc.i4 16384
  IL_0007: call 0x0A000CCC  // System.Environment::GetFolderPath
  IL_000C: ldstr 0x70020CF1  // "RuinaModStudio"
  IL_0011: call 0x0A00010B  // System.IO.Path::Combine
  IL_0016: ret
.end

.method 0x060018F3 RuinaModStudio.Services.UserDataFile::MigrateLegacyOnce
.header 0x301b 3 0x11000550
  IL_0000: ldstr 0x7002B271  // "RuinaModStudio.TestAppData"
  IL_0005: call 0x0A000CCB  // System.AppContext::GetData
  IL_000A: brfalse.s IL_000D
  IL_000C: ret
  IL_000D: call 0x060018F2  // RuinaModStudio.Services.UserDataFile::get_LegacyDirectory
  IL_0012: stloc.0
  IL_0013: call 0x060018F0  // RuinaModStudio.Services.UserDataFile::get_StudioDirectory
  IL_0018: stloc.1
  IL_0019: ldloc.1
  IL_001A: ldstr 0x7002B2A7  // ".portable-migrated"
  IL_001F: call 0x0A00010B  // System.IO.Path::Combine
  IL_0024: stloc.2
  IL_0025: ldloc.0
  IL_0026: call 0x0A0000DD  // System.IO.Directory::Exists
  IL_002B: brfalse.s IL_0035
  IL_002D: ldloc.2
  IL_002E: call 0x0A0002AC  // System.IO.File::Exists
  IL_0033: brfalse.s IL_0036
  IL_0035: ret
  IL_0036: nop
  IL_0037: ldloc.1
  IL_0038: call 0x0A0002FB  // System.IO.Directory::CreateDirectory
  IL_003D: pop
  IL_003E: ldloc.0
  IL_003F: ldstr 0x7001670A  // "*"
  IL_0044: ldc.i4.1
  IL_0045: call 0x0A000CCD  // System.IO.Directory::GetFiles
  IL_004A: stloc.3
  IL_004B: ldc.i4.0
  IL_004C: stloc.s 4
  IL_004E: br.s IL_008C
  IL_0050: ldloc.3
  IL_0051: ldloc.s 4
  IL_0053: ldelem.ref
  IL_0054: stloc.s 5
  IL_0056: ldloc.1
  IL_0057: ldloc.0
  IL_0058: ldloc.s 5
  IL_005A: call 0x0A000353  // System.IO.Path::GetRelativePath
  IL_005F: call 0x0A00010B  // System.IO.Path::Combine
  IL_0064: stloc.s 6
  IL_0066: ldloc.s 6
  IL_0068: call 0x0A000414  // System.IO.Path::GetDirectoryName
  IL_006D: call 0x0A0002FB  // System.IO.Directory::CreateDirectory
  IL_0072: pop
  IL_0073: ldloc.s 6
  IL_0075: call 0x0A0002AC  // System.IO.File::Exists
  IL_007A: brtrue.s IL_0086
  IL_007C: ldloc.s 5
  IL_007E: ldloc.s 6
  IL_0080: ldc.i4.0
  IL_0081: call 0x0A000AD6  // System.IO.File::Copy
  IL_0086: ldloc.s 4
  IL_0088: ldc.i4.1
  IL_0089: add
  IL_008A: stloc.s 4
  IL_008C: ldloc.s 4
  IL_008E: ldloc.3
  IL_008F: ldlen
  IL_0090: conv.i4
  IL_0091: blt.s IL_0050
  IL_0093: ldloc.2
  IL_0094: call 0x0A000B29  // System.DateTime::get_UtcNow
  IL_0099: stloc.s 7
  IL_009B: ldloca.s 7
  IL_009D: ldstr 0x700007AA  // "O"
  IL_00A2: call 0x0A000673  // System.DateTime::ToString
  IL_00A7: call 0x0A000CCE  // System.IO.File::WriteAllText
  IL_00AC: leave.s IL_00B1
  IL_00AE: pop
  IL_00AF: leave.s IL_00B1
  IL_00B1: ret
.eh.small 0 55 119 174 3 16777217
.end

.method 0x060018F4 RuinaModStudio.Services.UserDataFile::Write
.header 0x301b 4 0x11000551
  IL_0000: ldarg.0
  IL_0001: call 0x0A0000DA  // System.IO.Path::GetFullPath
  IL_0006: starg.s 0
  IL_0008: ldarg.0
  IL_0009: call 0x06000CF6  // RuinaModStudio.Services.ModProjectService::RequireWritableDestination
  IL_000E: ldarg.0
  IL_000F: call 0x0A000414  // System.IO.Path::GetDirectoryName
  IL_0014: dup
  IL_0015: call 0x0A0002FB  // System.IO.Directory::CreateDirectory
  IL_001A: pop
  IL_001B: ldloca.s 1
  IL_001D: ldc.i4.s 11
  IL_001F: ldc.i4.1
  IL_0020: call 0x0A0000C7  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::.ctor
  IL_0025: ldloca.s 1
  IL_0027: ldstr 0x7001A269  // ".ruina-"
  IL_002C: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_0031: ldloca.s 1
  IL_0033: call 0x0A0000FF  // System.Guid::NewGuid
  IL_0038: ldstr 0x700014BB  // "N"
  IL_003D: call 0x2B000010  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_0042: ldloca.s 1
  IL_0044: ldstr 0x7001A279  // ".tmp"
  IL_0049: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_004E: ldloca.s 1
  IL_0050: call 0x0A0000CE  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::ToStringAndClear
  IL_0055: call 0x0A00010B  // System.IO.Path::Combine
  IL_005A: stloc.0
  IL_005B: ldloc.0
  IL_005C: ldc.i4.1
  IL_005D: ldc.i4.2
  IL_005E: ldc.i4.0
  IL_005F: newobj 0x0A0008C9  // System.IO.FileStream::.ctor
  IL_0064: stloc.2
  IL_0065: ldarg.1
  IL_0066: ldloc.2
  IL_0067: callvirt 0x0A000A50  // ::Invoke
  IL_006C: leave.s IL_0078
  IL_006E: ldloc.2
  IL_006F: brfalse.s IL_0077
  IL_0071: ldloc.2
  IL_0072: callvirt 0x0A00005F  // System.IDisposable::Dispose
  IL_0077: endfinally
  IL_0078: ldloc.0
  IL_0079: ldarg.0
  IL_007A: ldarg.2
  IL_007B: call 0x0A0008A9  // System.IO.File::Move
  IL_0080: leave.s IL_0091
  IL_0082: ldloc.0
  IL_0083: call 0x0A0002AC  // System.IO.File::Exists
  IL_0088: brfalse.s IL_0090
  IL_008A: ldloc.0
  IL_008B: call 0x0A00053D  // System.IO.File::Delete
  IL_0090: endfinally
  IL_0091: ret
.eh.small 2 101 9 110 10 0
.eh.small 2 91 39 130 15 0
.end
