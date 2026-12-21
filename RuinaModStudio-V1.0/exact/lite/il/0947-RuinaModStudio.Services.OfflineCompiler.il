
.method 0x060015CB RuinaModStudio.Services.OfflineCompiler::DllName
.header 0x2 8 0x0
  IL_0000: ldstr 0x7002718D  // "StudioPlugin_"
  IL_0005: call 0x0A000635  // System.Text.Encoding::get_UTF8
  IL_000A: ldarg.0
  IL_000B: callvirt 0x06001A7A  // RuinaModStudio.Models.ModProject::get_Id
  IL_0010: callvirt 0x0A000636  // System.Text.Encoding::GetBytes
  IL_0015: call 0x0A0007FC  // System.Security.Cryptography.SHA256::HashData
  IL_001A: call 0x0A0007FD  // System.Convert::ToHexString
  IL_001F: ldc.i4.0
  IL_0020: ldc.i4.s 12
  IL_0022: callvirt 0x0A000100  // System.String::Substring
  IL_0027: ldstr 0x7001E30D  // ".dll"
  IL_002C: call 0x0A00016E  // System.String::Concat
  IL_0031: ret
.end

.method 0x060015CC RuinaModStudio.Services.OfflineCompiler::Build
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: call 0x060015CB  // RuinaModStudio.Services.OfflineCompiler::DllName
  IL_0007: ldarg.1
  IL_0008: call 0x060015CD  // RuinaModStudio.Services.OfflineCompiler::Sources
  IL_000D: ldarg.1
  IL_000E: call 0x060017E9  // RuinaModStudio.Services.SourceWorkspace::ProjectReferences
  IL_0013: call 0x060015CE  // RuinaModStudio.Services.OfflineCompiler::Compile
  IL_0018: ret
.end

.method 0x060015CD RuinaModStudio.Services.OfflineCompiler::Sources
.header 0x301b 5 0x110004f5
  IL_0000: ldarg.0
  IL_0001: ldc.i4.1
  IL_0002: newarr 0x01000006  // System.String
  IL_0007: dup
  IL_0008: ldc.i4.0
  IL_0009: ldstr 0x70002DB4  // "Code"
  IL_000E: stelem.ref
  IL_000F: call 0x06000CEC  // RuinaModStudio.Services.ModProjectService::ProjectPath
  IL_0014: dup
  IL_0015: call 0x0A0000DD  // System.IO.Directory::Exists
  IL_001A: brtrue.s IL_0027
  IL_001C: ldstr 0x700271A9  // "请先在 Code 目录内保存 C# 脚本。"
  IL_0021: newobj 0x0A00031A  // System.IO.IOException::.ctor
  IL_0026: throw
  IL_0027: newobj 0x0A0002A5  // ::.ctor
  IL_002C: stloc.0
  IL_002D: ldc.i4.0
  IL_002E: conv.i8
  IL_002F: stloc.1
  IL_0030: call 0x06000CED  // RuinaModStudio.Services.ModProjectService::EnumerateProjectFiles
  IL_0035: ldsfld 0x04001481  // <>c::<>9__4_0
  IL_003A: dup
  IL_003B: brtrue.s IL_0054
  IL_003D: pop
  IL_003E: ldsfld 0x04001480  // <>c::<>9
  IL_0043: ldftn 0x060015D1  // <>c::<Sources>b__4_0
  IL_0049: newobj 0x0A0000B3  // ::.ctor
  IL_004E: dup
  IL_004F: stsfld 0x04001481  // <>c::<>9__4_0
  IL_0054: call 0x2B000002  // System.Linq.Enumerable::Where
  IL_0059: call 0x2B00009B  // System.Linq.Enumerable::Order
  IL_005E: callvirt 0x0A00028A  // ::GetEnumerator
  IL_0063: stloc.2
  IL_0064: br.s IL_00B4
  IL_0066: ldloc.2
  IL_0067: callvirt 0x0A00028B  // ::get_Current
  IL_006C: stloc.3
  IL_006D: ldloc.1
  IL_006E: ldloc.3
  IL_006F: newobj 0x0A000465  // System.IO.FileInfo::.ctor
  IL_0074: call 0x0A000466  // System.IO.FileInfo::get_Length
  IL_0079: add
  IL_007A: stloc.1
  IL_007B: ldloc.1
  IL_007C: ldc.i4 16777216
  IL_0081: conv.i8
  IL_0082: bgt.s IL_0091
  IL_0084: ldloc.0
  IL_0085: callvirt 0x0A0003A6  // ::get_Count
  IL_008A: ldc.i4 512
  IL_008F: blt.s IL_009C
  IL_0091: ldstr 0x700271D5  // "源码超过 16 MiB 或 512 个文件，请使用工程编译。"
  IL_0096: newobj 0x0A0001F7  // System.IO.InvalidDataException::.ctor
  IL_009B: throw
  IL_009C: ldloc.0
  IL_009D: ldarg.0
  IL_009E: callvirt 0x06001A76  // RuinaModStudio.Models.ModProject::get_RootPath
  IL_00A3: ldloc.3
  IL_00A4: call 0x0A000353  // System.IO.Path::GetRelativePath
  IL_00A9: ldloc.3
  IL_00AA: call 0x0A0003AF  // System.IO.File::ReadAllText
  IL_00AF: callvirt 0x0A0008F8  // ::Add
  IL_00B4: ldloc.2
  IL_00B5: callvirt 0x0A00005D  // System.Collections.IEnumerator::MoveNext
  IL_00BA: brtrue.s IL_0066
  IL_00BC: leave.s IL_00C8
  IL_00BE: ldloc.2
  IL_00BF: brfalse.s IL_00C7
  IL_00C1: ldloc.2
  IL_00C2: callvirt 0x0A00005F  // System.IDisposable::Dispose
  IL_00C7: endfinally
  IL_00C8: ldloc.0
  IL_00C9: callvirt 0x0A0003A6  // ::get_Count
  IL_00CE: brtrue.s IL_00DB
  IL_00D0: ldstr 0x70027213  // "Code 目录内没有可编译的 C# 源码。"
  IL_00D5: newobj 0x0A00031A  // System.IO.IOException::.ctor
  IL_00DA: throw
  IL_00DB: ldloc.0
  IL_00DC: ret
.eh.small 2 100 90 190 10 0
.end

.method 0x060015CE RuinaModStudio.Services.OfflineCompiler::Compile
.header 0x2 8 0x0
  IL_0000: ldstr 0x7002723F  // "请使用含离线编译器的便携包。"
  IL_0005: newobj 0x0A000C05  // System.NotSupportedException::.ctor
  IL_000A: throw
.end

.method 0x060015CF <>c::.cctor
.header 0x2 8 0x0
  IL_0000: newobj 0x060015D0  // <>c::.ctor
  IL_0005: stsfld 0x04001480  // <>c::<>9
  IL_000A: ret
.end
