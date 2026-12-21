
.method 0x06001327 RuinaModStudio.Services.GameCatalog::ResourcePath
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldstr 0x70021033  // "LibraryOfRuina_Data"
  IL_0006: ldstr 0x700210D3  // "resources.assets"
  IL_000B: call 0x0A000474  // System.IO.Path::Combine
  IL_0010: ret
.end

.method 0x06001328 RuinaModStudio.Services.GameCatalog::Locate
.header 0x301b 4 0x110004d1
  IL_0000: ldc.i4.2
  IL_0001: newarr 0x01000006  // System.String
  IL_0006: dup
  IL_0007: ldc.i4.0
  IL_0008: ldarg.0
  IL_0009: stelem.ref
  IL_000A: dup
  IL_000B: ldc.i4.1
  IL_000C: ldstr 0x700034CA  // "LOR_GAME_DIR"
  IL_0011: call 0x0A0002F1  // System.Environment::GetEnvironmentVariable
  IL_0016: stelem.ref
  IL_0017: stloc.1
  IL_0018: ldc.i4.0
  IL_0019: stloc.2
  IL_001A: br.s IL_003B
  IL_001C: ldloc.1
  IL_001D: ldloc.2
  IL_001E: ldelem.ref
  IL_001F: stloc.3
  IL_0020: ldloc.3
  IL_0021: call 0x0A0000F8  // System.String::IsNullOrWhiteSpace
  IL_0026: brtrue.s IL_0037
  IL_0028: ldloc.3
  IL_0029: call 0x06001327  // RuinaModStudio.Services.GameCatalog::ResourcePath
  IL_002E: call 0x0A0002AC  // System.IO.File::Exists
  IL_0033: brfalse.s IL_0037
  IL_0035: ldloc.3
  IL_0036: ret
  IL_0037: ldloc.2
  IL_0038: ldc.i4.1
  IL_0039: add
  IL_003A: stloc.2
  IL_003B: ldloc.2
  IL_003C: ldloc.1
  IL_003D: ldlen
  IL_003E: conv.i4
  IL_003F: blt.s IL_001C
  IL_0041: call 0x0A000B7A  // System.IO.DriveInfo::GetDrives
  IL_0046: ldsfld 0x040013B8  // <>c::<>9__2_0
  IL_004B: dup
  IL_004C: brtrue.s IL_0065
  IL_004E: pop
  IL_004F: ldsfld 0x040013B7  // <>c::<>9
  IL_0054: ldftn 0x06001332  // <>c::<Locate>b__2_0
  IL_005A: newobj 0x0A000B7B  // ::.ctor
  IL_005F: dup
  IL_0060: stsfld 0x040013B8  // <>c::<>9__2_0
  IL_0065: call 0x2B0005B2  // System.Linq.Enumerable::Where
  IL_006A: callvirt 0x0A000B7C  // ::GetEnumerator
  IL_006F: stloc.s 4
  IL_0071: br IL_0129
  IL_0076: ldloc.s 4
  IL_0078: callvirt 0x0A000B7D  // ::get_Current
  IL_007D: stloc.s 5
  IL_007F: ldc.i4.4
  IL_0080: newarr 0x01000006  // System.String
  IL_0085: dup
  IL_0086: ldc.i4.0
  IL_0087: ldstr 0x7002604A  // "Steam"
  IL_008C: stelem.ref
  IL_008D: dup
  IL_008E: ldc.i4.1
  IL_008F: ldstr 0x70026056  // "SteamLibrary"
  IL_0094: stelem.ref
  IL_0095: dup
  IL_0096: ldc.i4.2
  IL_0097: ldstr 0x70026070  // "Program Files (x86)\\Steam"
  IL_009C: stelem.ref
  IL_009D: dup
  IL_009E: ldc.i4.3
  IL_009F: ldstr 0x700260A4  // "game\\Steam"
  IL_00A4: stelem.ref
  IL_00A5: stloc.1
  IL_00A6: ldc.i4.0
  IL_00A7: stloc.2
  IL_00A8: br.s IL_0123
  IL_00AA: ldloc.1
  IL_00AB: ldloc.2
  IL_00AC: ldelem.ref
  IL_00AD: stloc.s 6
  IL_00AF: ldloca.s 0
  IL_00B1: initobj 0x1B000132
  IL_00B7: ldloca.s 0
  IL_00B9: ldc.i4.0
  IL_00BA: call 0x2B0001A3  // <PrivateImplementationDetails>::InlineArrayElementRef
  IL_00BF: ldloc.s 5
  IL_00C1: callvirt 0x0A000B7E  // System.IO.DriveInfo::get_Name
  IL_00C6: stind.ref
  IL_00C7: ldloca.s 0
  IL_00C9: ldc.i4.1
  IL_00CA: call 0x2B0001A3  // <PrivateImplementationDetails>::InlineArrayElementRef
  IL_00CF: ldloc.s 6
  IL_00D1: stind.ref
  IL_00D2: ldloca.s 0
  IL_00D4: ldc.i4.2
  IL_00D5: call 0x2B0001A3  // <PrivateImplementationDetails>::InlineArrayElementRef
  IL_00DA: ldstr 0x700260BA  // "steamapps"
  IL_00DF: stind.ref
  IL_00E0: ldloca.s 0
  IL_00E2: ldc.i4.3
  IL_00E3: call 0x2B0001A3  // <PrivateImplementationDetails>::InlineArrayElementRef
  IL_00E8: ldstr 0x700260CE  // "common"
  IL_00ED: stind.ref
  IL_00EE: ldloca.s 0
  IL_00F0: ldc.i4.4
  IL_00F1: call 0x2B0001A3  // <PrivateImplementationDetails>::InlineArrayElementRef
  IL_00F6: ldstr 0x700260DC  // "Library Of Ruina"
  IL_00FB: stind.ref
  IL_00FC: ldloca.s 0
  IL_00FE: ldc.i4.5
  IL_00FF: call 0x2B0001A4  // <PrivateImplementationDetails>::InlineArrayAsReadOnlySpan
  IL_0104: call 0x0A00054C  // System.IO.Path::Combine
  IL_0109: stloc.s 7
  IL_010B: ldloc.s 7
  IL_010D: call 0x06001327  // RuinaModStudio.Services.GameCatalog::ResourcePath
  IL_0112: call 0x0A0002AC  // System.IO.File::Exists
  IL_0117: brfalse.s IL_011F
  IL_0119: ldloc.s 7
  IL_011B: stloc.s 8
  IL_011D: leave.s IL_0145
  IL_011F: ldloc.2
  IL_0120: ldc.i4.1
  IL_0121: add
  IL_0122: stloc.2
  IL_0123: ldloc.2
  IL_0124: ldloc.1
  IL_0125: ldlen
  IL_0126: conv.i4
  IL_0127: blt.s IL_00AA
  IL_0129: ldloc.s 4
  IL_012B: callvirt 0x0A00005D  // System.Collections.IEnumerator::MoveNext
  IL_0130: brtrue IL_0076
  IL_0135: leave.s IL_0143
  IL_0137: ldloc.s 4
  IL_0139: brfalse.s IL_0142
  IL_013B: ldloc.s 4
  IL_013D: callvirt 0x0A00005F  // System.IDisposable::Dispose
  IL_0142: endfinally
  IL_0143: ldnull
  IL_0144: ret
  IL_0145: ldloc.s 8
  IL_0147: ret
.eh.small 2 113 198 311 12 0
.end

.method 0x06001329 RuinaModStudio.Services.GameCatalog::ReadAssets
.header 0x2 8 0x0
  IL_0000: ldc.i4.s -2
  IL_0002: newobj 0x0600133B  // <ReadAssets>d__3::.ctor
  IL_0007: dup
  IL_0008: ldarg.0
  IL_0009: stfld 0x040013C5  // <ReadAssets>d__3::<>3__path
  IL_000E: dup
  IL_000F: ldarg.1
  IL_0010: stfld 0x040013C7  // <ReadAssets>d__3::<>3__token
  IL_0015: dup
  IL_0016: ldarg.2
  IL_0017: stfld 0x040013D0  // <ReadAssets>d__3::<>3__media
  IL_001C: dup
  IL_001D: ldarg.3
  IL_001E: stfld 0x040013C9  // <ReadAssets>d__3::<>3__resume
  IL_0023: dup
  IL_0024: ldarg.s 4
  IL_0026: stfld 0x040013CB  // <ReadAssets>d__3::<>3__includeText
  IL_002B: dup
  IL_002C: ldarg.s 5
  IL_002E: stfld 0x040013CD  // <ReadAssets>d__3::<>3__includeMedia
  IL_0033: ret
.end

.method 0x0600132A RuinaModStudio.Services.GameCatalog::Read
.header 0x301b 6 0x110004d2
  IL_0000: newobj 0x0A000B35  // ::.ctor
  IL_0005: stloc.0
  IL_0006: ldarg.0
  IL_0007: call 0x06001327  // RuinaModStudio.Services.GameCatalog::ResourcePath
  IL_000C: ldarg.1
  IL_000D: ldloc.0
  IL_000E: ldarg.2
  IL_000F: ldc.i4.1
  IL_0010: ldarg.3
  IL_0011: call 0x06001329  // RuinaModStudio.Services.GameCatalog::ReadAssets
  IL_0016: ldarg.1
  IL_0017: ldc.i4.1
  IL_0018: ldnull
  IL_0019: ldc.i4.1
  IL_001A: ldarg.2
  IL_001B: call 0x0600132C  // RuinaModStudio.Services.GameCatalog::Index
  IL_0020: stloc.1
  IL_0021: ldarg.3
  IL_0022: brtrue.s IL_0026
  IL_0024: ldloc.1
  IL_0025: ret
  IL_0026: ldloc.1
  IL_0027: callvirt 0x06001317  // RuinaModStudio.Services.CatalogResult::get_Items
  IL_002C: ldloc.0
  IL_002D: callvirt 0x0A000B7F  // ::AddRange
  IL_0032: ldarg.0
  IL_0033: ldstr 0x70021033  // "LibraryOfRuina_Data"
  IL_0038: call 0x0A00010B  // System.IO.Path::Combine
  IL_003D: newobj 0x0A000B80  // System.IO.EnumerationOptions::.ctor
  IL_0042: dup
  IL_0043: ldc.i4 1024
  IL_0048: callvirt 0x0A000B81  // System.IO.EnumerationOptions::set_AttributesToSkip
  IL_004D: stloc.2
  IL_004E: ldstr 0x700210F5  // "*.assets"
  IL_0053: ldloc.2
  IL_0054: call 0x0A000B82  // System.IO.Directory::EnumerateFiles
  IL_0059: call 0x0A000241  // System.StringComparer::get_OrdinalIgnoreCase
  IL_005E: call 0x2B0001D7  // System.Linq.Enumerable::Order
  IL_0063: callvirt 0x0A00028A  // ::GetEnumerator
  IL_0068: stloc.3
  IL_0069: br IL_0140
  IL_006E: ldloc.3
  IL_006F: callvirt 0x0A00028B  // ::get_Current
  IL_0074: stloc.s 4
  IL_0076: ldarga.s 1
  IL_0078: call 0x0A000779  // System.Threading.CancellationToken::ThrowIfCancellationRequested
  IL_007D: ldarg.2
  IL_007E: brfalse.s IL_0087
  IL_0080: ldarg.2
  IL_0081: ldarg.1
  IL_0082: call 0x0A000B28  // System.Threading.ManualResetEventSlim::Wait
  IL_0087: ldloc.s 4
  IL_0089: call 0x0A0000E0  // System.IO.Path::GetFileName
  IL_008E: stloc.s 5
  IL_0090: ldloc.s 5
  IL_0092: ldstr 0x700260FE  // "globalgamemanagers.assets"
  IL_0097: call 0x0A0002BE  // System.String::op_Inequality
  IL_009C: brfalse.s IL_00B0
  IL_009E: ldloc.s 5
  IL_00A0: ldstr 0x70026132  // "sharedassets"
  IL_00A5: ldc.i4.5
  IL_00A6: callvirt 0x0A0006EB  // System.String::StartsWith
  IL_00AB: brfalse IL_0140
  IL_00B0: ldloc.0
  IL_00B1: callvirt 0x0A000B83  // ::Clear
  IL_00B6: ldloc.s 4
  IL_00B8: ldarg.1
  IL_00B9: ldloc.0
  IL_00BA: ldarg.2
  IL_00BB: ldc.i4.0
  IL_00BC: ldc.i4.1
  IL_00BD: call 0x06001329  // RuinaModStudio.Services.GameCatalog::ReadAssets
  IL_00C2: callvirt 0x0A000B84  // ::GetEnumerator
  IL_00C7: stloc.s 6
  IL_00C9: br.s IL_00D3
  IL_00CB: ldloc.s 6
  IL_00CD: callvirt 0x0A000B85  // ::get_Current
  IL_00D2: pop
  IL_00D3: ldloc.s 6
  IL_00D5: callvirt 0x0A00005D  // System.Collections.IEnumerator::MoveNext
  IL_00DA: brtrue.s IL_00CB
  IL_00DC: leave.s IL_00EA
  IL_00DE: ldloc.s 6
  IL_00E0: brfalse.s IL_00E9
  IL_00E2: ldloc.s 6
  IL_00E4: callvirt 0x0A00005F  // System.IDisposable::Dispose
  IL_00E9: endfinally
  IL_00EA: ldloc.1
  IL_00EB: callvirt 0x06001317  // RuinaModStudio.Services.CatalogResult::get_Items
  IL_00F0: ldloc.0
  IL_00F1: callvirt 0x0A000B7F  // ::AddRange
  IL_00F6: leave.s IL_0140
  IL_00F8: isinst 0x01000059  // System.Exception
  IL_00FD: dup
  IL_00FE: brtrue.s IL_0104
  IL_0100: pop
  IL_0101: ldc.i4.0
  IL_0102: br.s IL_012E
  IL_0104: stloc.s 7
  IL_0106: ldloc.s 7
  IL_0108: isinst 0x01000134  // System.IO.IOException
  IL_010D: brtrue.s IL_0121
  IL_010F: ldloc.s 7
  IL_0111: isinst 0x01000078  // System.IO.InvalidDataException
  IL_0116: brtrue.s IL_0121
  IL_0118: ldloc.s 7
  IL_011A: isinst 0x01000149  // System.UnauthorizedAccessException
  IL_011F: brfalse.s IL_0126
  IL_0121: ldc.i4.1
  IL_0122: stloc.s 8
  IL_0124: br.s IL_0129
  IL_0126: ldc.i4.0
  IL_0127: stloc.s 8
  IL_0129: ldloc.s 8
  IL_012B: ldc.i4.0
  IL_012C: cgt.un
  IL_012E: endfilter
  IL_0130: pop
  IL_0131: ldloc.1
  IL_0132: callvirt 0x0600131B  // RuinaModStudio.Services.CatalogResult::get_Issues
  IL_0137: ldloc.s 5
  IL_0139: callvirt 0x0A0001FA  // ::Add
  IL_013E: leave.s IL_0140
  IL_0140: ldloc.3
  IL_0141: callvirt 0x0A00005D  // System.Collections.IEnumerator::MoveNext
  IL_0146: brtrue IL_006E
  IL_014B: leave.s IL_0157
  IL_014D: ldloc.3
  IL_014E: brfalse.s IL_0156
  IL_0150: ldloc.3
  IL_0151: callvirt 0x0A00005F  // System.IDisposable::Dispose
  IL_0156: endfinally
  IL_0157: ldloc.1
  IL_0158: ret
.eh.small 2 201 21 222 12 0
.eh.small 1 182 66 304 16 248
.eh.small 2 105 228 333 10 0
.end

.method 0x0600132B RuinaModStudio.Services.GameCatalog::FromMod
.header 0x301b 8 0x110004d3
  IL_0000: newobj 0x06001339  // <>c__DisplayClass5_0::.ctor
  IL_0005: stloc.0
  IL_0006: ldloc.0
  IL_0007: ldarg.0
  IL_0008: stfld 0x040013C0  // <>c__DisplayClass5_0::root
  IL_000D: ldarg.3
  IL_000E: brfalse.s IL_0017
  IL_0010: ldarg.3
  IL_0011: ldarg.1
  IL_0012: call 0x0A000B28  // System.Threading.ManualResetEventSlim::Wait
  IL_0017: newobj 0x06000D53  // RuinaModStudio.Services.ModProjectService::.ctor
  IL_001C: ldloc.0
  IL_001D: ldfld 0x040013C0  // <>c__DisplayClass5_0::root
  IL_0022: call 0x06000CCF  // RuinaModStudio.Services.ModProjectService::Open
  IL_0027: stloc.1
  IL_0028: call 0x0A000241  // System.StringComparer::get_OrdinalIgnoreCase
  IL_002D: newobj 0x0A000242  // ::.ctor
  IL_0032: stloc.2
  IL_0033: ldc.i4.3
  IL_0034: newarr 0x01000006  // System.String
  IL_0039: dup
  IL_003A: ldc.i4.0
  IL_003B: ldstr 0x7000645F  // "Data"
  IL_0040: stelem.ref
  IL_0041: dup
  IL_0042: ldc.i4.1
  IL_0043: ldstr 0x7001AC53  // "LocalizeManager/"
  IL_0048: ldloc.1
  IL_0049: callvirt 0x06001B08  // RuinaModStudio.Models.ModProject::get_DefaultLanguage
  IL_004E: call 0x0A0000DE  // System.String::Concat
  IL_0053: stelem.ref
  IL_0054: dup
  IL_0055: ldc.i4.2
  IL_0056: ldstr 0x7001AC3F  // "Localize/"
  IL_005B: ldloc.1
  IL_005C: callvirt 0x06001B08  // RuinaModStudio.Models.ModProject::get_DefaultLanguage
  IL_0061: call 0x0A0000DE  // System.String::Concat
  IL_0066: stelem.ref
  IL_0067: stloc.s 4
  IL_0069: ldc.i4.0
  IL_006A: stloc.s 5
  IL_006C: br IL_015F
  IL_0071: ldloc.s 4
  IL_0073: ldloc.s 5
  IL_0075: ldelem.ref
  IL_0076: stloc.s 6
  IL_0078: ldloc.1
  IL_0079: ldc.i4.1
  IL_007A: newarr 0x01000006  // System.String
  IL_007F: dup
  IL_0080: ldc.i4.0
  IL_0081: ldloc.s 6
  IL_0083: stelem.ref
  IL_0084: call 0x06000D22  // RuinaModStudio.Services.ModProjectService::ProjectPath
  IL_0089: stloc.s 7
  IL_008B: ldloc.s 7
  IL_008D: call 0x0A0000DD  // System.IO.Directory::Exists
  IL_0092: brfalse IL_0159
  IL_0097: ldloc.s 7
  IL_0099: ldstr 0x70016AD4  // "*"
  IL_009E: newobj 0x0A000B80  // System.IO.EnumerationOptions::.ctor
  IL_00A3: dup
  IL_00A4: ldc.i4.1
  IL_00A5: callvirt 0x0A000B86  // System.IO.EnumerationOptions::set_RecurseSubdirectories
  IL_00AA: dup
  IL_00AB: ldc.i4.4
  IL_00AC: callvirt 0x0A000B87  // System.IO.EnumerationOptions::set_MaxRecursionDepth
  IL_00B1: dup
  IL_00B2: ldc.i4 1024
  IL_00B7: callvirt 0x0A000B81  // System.IO.EnumerationOptions::set_AttributesToSkip
  IL_00BC: dup
  IL_00BD: ldc.i4.1
  IL_00BE: callvirt 0x0A000B88  // System.IO.EnumerationOptions::set_IgnoreInaccessible
  IL_00C3: call 0x0A000B82  // System.IO.Directory::EnumerateFiles
  IL_00C8: callvirt 0x0A00028A  // ::GetEnumerator
  IL_00CD: stloc.s 8
  IL_00CF: br.s IL_0142
  IL_00D1: ldloc.s 8
  IL_00D3: callvirt 0x0A00028B  // ::get_Current
  IL_00D8: stloc.s 9
  IL_00DA: ldarga.s 1
  IL_00DC: call 0x0A000779  // System.Threading.CancellationToken::ThrowIfCancellationRequested
  IL_00E1: ldarg.3
  IL_00E2: brfalse.s IL_00EB
  IL_00E4: ldarg.3
  IL_00E5: ldarg.1
  IL_00E6: call 0x0A000B28  // System.Threading.ManualResetEventSlim::Wait
  IL_00EB: ldloc.s 9
  IL_00ED: newobj 0x0A000465  // System.IO.FileInfo::.ctor
  IL_00F2: stloc.s 10
  IL_00F4: ldloc.s 10
  IL_00F6: callvirt 0x0A000469  // System.IO.FileSystemInfo::get_Extension
  IL_00FB: callvirt 0x0A0002FA  // System.String::ToLowerInvariant
  IL_0100: stloc.s 11
  IL_0102: ldloc.s 11
  IL_0104: ldstr 0x70002928  // ".xml"
  IL_0109: call 0x0A000062  // System.String::op_Equality
  IL_010E: brtrue.s IL_011E
  IL_0110: ldloc.s 11
  IL_0112: ldstr 0x70003C70  // ".txt"
  IL_0117: call 0x0A000062  // System.String::op_Equality
  IL_011C: brfalse.s IL_0123
  IL_011E: ldc.i4.1
  IL_011F: stloc.s 12
  IL_0121: br.s IL_0126
  IL_0123: ldc.i4.0
  IL_0124: stloc.s 12
  IL_0126: ldloc.s 12
  IL_0128: brfalse.s IL_0142
  IL_012A: ldloc.s 10
  IL_012C: callvirt 0x0A000466  // System.IO.FileInfo::get_Length
  IL_0131: ldc.i4 16777216
  IL_0136: conv.i8
  IL_0137: bge.s IL_0142
  IL_0139: ldloc.2
  IL_013A: ldloc.s 9
  IL_013C: callvirt 0x0A00028C  // ::Add
  IL_0141: pop
  IL_0142: ldloc.s 8
  IL_0144: callvirt 0x0A00005D  // System.Collections.IEnumerator::MoveNext
  IL_0149: brtrue.s IL_00D1
  IL_014B: leave.s IL_0159
  IL_014D: ldloc.s 8
  IL_014F: brfalse.s IL_0158
  IL_0151: ldloc.s 8
  IL_0153: callvirt 0x0A00005F  // System.IDisposable::Dispose
  IL_0158: endfinally
  IL_0159: ldloc.s 5
  IL_015B: ldc.i4.1
  IL_015C: add
  IL_015D: stloc.s 5
  IL_015F: ldloc.s 5
  IL_0161: ldloc.s 4
  IL_0163: ldlen
  IL_0164: conv.i4
  IL_0165: blt IL_0071
  IL_016A: ldloc.2
  IL_016B: ldloc.0
  IL_016C: ldftn 0x0600133A  // <>c__DisplayClass5_0::<FromMod>b__0
  IL_0172: newobj 0x0A000B89  // ::.ctor
  IL_0177: call 0x2B0005B3  // System.Linq.Enumerable::Select
  IL_017C: ldarg.1
  IL_017D: ldc.i4.1
  IL_017E: ldarg.2
  IL_017F: ldc.i4.0
  IL_0180: ldarg.3
  IL_0181: call 0x0600132C  // RuinaModStudio.Services.GameCatalog::Index
  IL_0186: stloc.3
  IL_0187: ldloc.0
  IL_0188: ldfld 0x040013C0  // <>c__DisplayClass5_0::root
  IL_018D: call 0x06000D23  // RuinaModStudio.Services.ModProjectService::EnumerateProjectFiles
  IL_0192: callvirt 0x0A00028A  // ::GetEnumerator
  IL_0197: stloc.s 8
  IL_0199: br IL_03D2
  IL_019E: ldloc.s 8
  IL_01A0: callvirt 0x0A00028B  // ::get_Current
  IL_01A5: stloc.s 13
  IL_01A7: ldarga.s 1
  IL_01A9: call 0x0A000779  // System.Threading.CancellationToken::ThrowIfCancellationRequested
  IL_01AE: ldarg.3
  IL_01AF: brfalse.s IL_01B8
  IL_01B1: ldarg.3
  IL_01B2: ldarg.1
  IL_01B3: call 0x0A000B28  // System.Threading.ManualResetEventSlim::Wait
  IL_01B8: ldloc.s 13
  IL_01BA: call 0x0A0002F9  // System.IO.Path::GetExtension
  IL_01BF: callvirt 0x0A0002FA  // System.String::ToLowerInvariant
  IL_01C4: stloc.s 16
  IL_01C6: ldloc.s 16
  IL_01C8: brfalse IL_033F
  IL_01CD: ldloc.s 16
  IL_01CF: call 0x0A0000D0  // System.String::get_Length
  IL_01D4: stloc.s 5
  IL_01D6: ldloc.s 5
  IL_01D8: ldc.i4.3
  IL_01D9: sub
  IL_01DA: switch IL_030B,IL_01F0,IL_0248
  IL_01EB: br IL_033F
  IL_01F0: ldloc.s 16
  IL_01F2: ldc.i4.1
  IL_01F3: call 0x0A0000D1  // System.String::get_Chars
  IL_01F8: stloc.s 17
  IL_01FA: ldloc.s 17
  IL_01FC: ldc.i4.s 100
  IL_01FE: bgt.un.s IL_0217
  IL_0200: ldloc.s 17
  IL_0202: ldc.i4.s 98
  IL_0204: beq IL_02CB
  IL_0209: ldloc.s 17
  IL_020B: ldc.i4.s 100
  IL_020D: beq IL_02DB
  IL_0212: br IL_033F
  IL_0217: ldloc.s 17
  IL_0219: ldc.i4.s 106
  IL_021B: sub
  IL_021C: switch IL_02A8,IL_033F,IL_033F,IL_0295,IL_033F,IL_027F,IL_02BB
  IL_023D: ldloc.s 17
  IL_023F: ldc.i4.s 119
  IL_0241: beq.s IL_0269
  IL_0243: br IL_033F
  IL_0248: ldloc.s 16
  IL_024A: ldc.i4.1
  IL_024B: call 0x0A0000D1  // System.String::get_Chars
  IL_0250: stloc.s 17
  IL_0252: ldloc.s 17
  IL_0254: ldc.i4.s 106
  IL_0256: beq IL_02EB
  IL_025B: ldloc.s 17
  IL_025D: ldc.i4.s 119
  IL_025F: beq IL_02FB
  IL_0264: br IL_033F
  IL_0269: ldloc.s 16
  IL_026B: ldstr 0x700062E9  // ".wav"
  IL_0270: call 0x0A000062  // System.String::op_Equality
  IL_0275: brtrue IL_031B
  IL_027A: br IL_033F
  IL_027F: ldloc.s 16
  IL_0281: ldstr 0x7000E7B1  // ".ogg"
  IL_0286: call 0x0A000062  // System.String::op_Equality
  IL_028B: brtrue IL_031B
  IL_0290: br IL_033F
  IL_0295: ldloc.s 16
  IL_0297: ldstr 0x7000E7BB  // ".mp3"
  IL_029C: call 0x0A000062  // System.String::op_Equality
  IL_02A1: brtrue.s IL_031B
  IL_02A3: br IL_033F
  IL_02A8: ldloc.s 16
  IL_02AA: ldstr 0x7000365E  // ".jpg"
  IL_02AF: call 0x0A000062  // System.String::op_Equality
  IL_02B4: brtrue.s IL_0324
  IL_02B6: br IL_033F
  IL_02BB: ldloc.s 16
  IL_02BD: ldstr 0x70003654  // ".png"
  IL_02C2: call 0x0A000062  // System.String::op_Equality
  IL_02C7: brtrue.s IL_0324
  IL_02C9: br.s IL_033F
  IL_02CB: ldloc.s 16
  IL_02CD: ldstr 0x70003680  // ".bmp"
  IL_02D2: call 0x0A000062  // System.String::op_Equality
  IL_02D7: brtrue.s IL_0324
  IL_02D9: br.s IL_033F
  IL_02DB: ldloc.s 16
  IL_02DD: ldstr 0x7001E7E1  // ".dll"
  IL_02E2: call 0x0A000062  // System.String::op_Equality
  IL_02E7: brtrue.s IL_0336
  IL_02E9: br.s IL_033F
  IL_02EB: ldloc.s 16
  IL_02ED: ldstr 0x70003668  // ".jpeg"
  IL_02F2: call 0x0A000062  // System.String::op_Equality
  IL_02F7: brtrue.s IL_0324
  IL_02F9: br.s IL_033F
  IL_02FB: ldloc.s 16
  IL_02FD: ldstr 0x70003674  // ".webp"
  IL_0302: call 0x0A000062  // System.String::op_Equality
  IL_0307: brtrue.s IL_0324
  IL_0309: br.s IL_033F
  IL_030B: ldloc.s 16
  IL_030D: ldstr 0x70002920  // ".cs"
  IL_0312: call 0x0A000062  // System.String::op_Equality
  IL_0317: brtrue.s IL_032D
  IL_0319: br.s IL_033F
  IL_031B: ldstr 0x70011E4B  // "音频"
  IL_0320: stloc.s 11
  IL_0322: br.s IL_0346
  IL_0324: ldstr 0x70003794  // "图像"
  IL_0329: stloc.s 11
  IL_032B: br.s IL_0346
  IL_032D: ldstr 0x700038EC  // "脚本文件"
  IL_0332: stloc.s 11
  IL_0334: br.s IL_0346
  IL_0336: ldstr 0x700038F6  // "程序集"
  IL_033B: stloc.s 11
  IL_033D: br.s IL_0346
  IL_033F: ldstr 0x700012C1  // ""
  IL_0344: stloc.s 11
  IL_0346: ldloc.s 11
  IL_0348: stloc.s 14
  IL_034A: ldloc.s 14
  IL_034C: ldstr 0x700012C1  // ""
  IL_0351: call 0x0A000062  // System.String::op_Equality
  IL_0356: brtrue.s IL_03D2
  IL_0358: ldloc.0
  IL_0359: ldfld 0x040013C0  // <>c__DisplayClass5_0::root
  IL_035E: ldloc.s 13
  IL_0360: call 0x0A000353  // System.IO.Path::GetRelativePath
  IL_0365: stloc.s 15
  IL_0367: ldloc.3
  IL_0368: callvirt 0x06001317  // RuinaModStudio.Services.CatalogResult::get_Items
  IL_036D: ldloc.s 14
  IL_036F: ldloc.s 15
  IL_0371: call 0x0A0002FC  // System.IO.Path::GetFileNameWithoutExtension
  IL_0376: ldloc.s 15
  IL_0378: call 0x0A0000E0  // System.IO.Path::GetFileName
  IL_037D: ldc.i4.4
  IL_037E: ldc.i4.1
  IL_037F: newobj 0x0A0000C7  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::.ctor
  IL_0384: stloc.s 18
  IL_0386: ldloca.s 18
  IL_0388: ldloc.s 13
  IL_038A: newobj 0x0A000465  // System.IO.FileInfo::.ctor
  IL_038F: call 0x0A000466  // System.IO.FileInfo::get_Length
  IL_0394: conv.r8
  IL_0395: ldc.r8 0x1.0000000000000p+10
  IL_039E: div
  IL_039F: ldstr 0x700062C3  // "N1"
  IL_03A4: call 0x2B000155  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_03A9: ldloca.s 18
  IL_03AB: ldstr 0x7001F3EC  // " KiB"
  IL_03B0: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_03B5: ldloca.s 18
  IL_03B7: call 0x0A0000CE  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::ToStringAndClear
  IL_03BC: ldloc.s 15
  IL_03BE: ldstr 0x700037B0  // "<Asset/>"
  IL_03C3: ldstr 0x700012C1  // ""
  IL_03C8: newobj 0x060012FA  // RuinaModStudio.Services.CatalogItem::.ctor
  IL_03CD: callvirt 0x0A000B38  // ::Add
  IL_03D2: ldloc.s 8
  IL_03D4: callvirt 0x0A00005D  // System.Collections.IEnumerator::MoveNext
  IL_03D9: brtrue IL_019E
  IL_03DE: leave.s IL_03EC
  IL_03E0: ldloc.s 8
  IL_03E2: brfalse.s IL_03EB
  IL_03E4: ldloc.s 8
  IL_03E6: callvirt 0x0A00005F  // System.IDisposable::Dispose
  IL_03EB: endfinally
  IL_03EC: ldloc.3
  IL_03ED: ret
.eh.fat 2 207 126 333 12 0
.eh.fat 2 409 583 992 12 0
.end

.method 0x0600132C RuinaModStudio.Services.GameCatalog::Index
.header 0x301b 8 0x110004d4
  IL_0000: newobj 0x0A000B8A  // ::.ctor
  IL_0005: stloc.0
  IL_0006: newobj 0x0A000B8B  // ::.ctor
  IL_000B: stloc.1
  IL_000C: ldc.i4.0
  IL_000D: stloc.2
  IL_000E: newobj 0x0A00016A  // ::.ctor
  IL_0013: stloc.3
  IL_0014: ldarg.0
  IL_0015: callvirt 0x0A000B84  // ::GetEnumerator
  IL_001A: stloc.s 5
  IL_001C: br IL_0849
  IL_0021: ldloc.s 5
  IL_0023: callvirt 0x0A000B85  // ::get_Current
  IL_0028: dup
  IL_0029: ldfld 0x0A000B8C  // ::Item1
  IL_002E: stloc.s 6
  IL_0030: ldfld 0x0A000B8D  // ::Item2
  IL_0035: stloc.s 7
  IL_0037: ldarga.s 1
  IL_0039: call 0x0A000779  // System.Threading.CancellationToken::ThrowIfCancellationRequested
  IL_003E: ldarg.s 5
  IL_0040: brfalse.s IL_004A
  IL_0042: ldarg.s 5
  IL_0044: ldarg.1
  IL_0045: call 0x0A000B28  // System.Threading.ManualResetEventSlim::Wait
  IL_004A: ldarg.3
  IL_004B: brtrue.s IL_0050
  IL_004D: ldnull
  IL_004E: br.s IL_005A
  IL_0050: ldarg.3
  IL_0051: ldloc.s 6
  IL_0053: ldloc.s 7
  IL_0055: call 0x06001193  // RuinaModStudio.Services.CatalogCache::Find
  IL_005A: stloc.s 9
  IL_005C: ldloc.s 9
  IL_005E: brfalse.s IL_0069
  IL_0060: ldloc.s 9
  IL_0062: stloc.s 8
  IL_0064: br IL_015B
  IL_0069: nop
  IL_006A: ldloc.s 7
  IL_006C: ldc.i4.0
  IL_006D: newobj 0x0A000412  // System.IO.MemoryStream::.ctor
  IL_0072: stloc.s 12
  IL_0074: ldloc.s 12
  IL_0076: newobj 0x0A000A5A  // System.Xml.XmlReaderSettings::.ctor
  IL_007B: dup
  IL_007C: ldc.i4.0
  IL_007D: callvirt 0x0A000A5B  // System.Xml.XmlReaderSettings::set_DtdProcessing
  IL_0082: dup
  IL_0083: ldnull
  IL_0084: callvirt 0x0A000A5D  // System.Xml.XmlReaderSettings::set_XmlResolver
  IL_0089: dup
  IL_008A: ldc.i4 16777216
  IL_008F: conv.i8
  IL_0090: callvirt 0x0A000A5C  // System.Xml.XmlReaderSettings::set_MaxCharactersInDocument
  IL_0095: call 0x0A000ABF  // System.Xml.XmlReader::Create
  IL_009A: stloc.s 13
  IL_009C: ldloc.s 13
  IL_009E: callvirt 0x0A000B8E  // System.Xml.XmlReader::MoveToContent
  IL_00A3: pop
  IL_00A4: ldarg.2
  IL_00A5: ldc.i4.0
  IL_00A6: ceq
  IL_00A8: stloc.s 14
  IL_00AA: ldloc.s 14
  IL_00AC: brfalse.s IL_00ED
  IL_00AE: ldloc.s 13
  IL_00B0: callvirt 0x0A000B8F  // System.Xml.XmlReader::get_LocalName
  IL_00B5: stloc.s 15
  IL_00B7: ldloc.s 15
  IL_00B9: ldstr 0x7001827C  // "SceneEffect"
  IL_00BE: call 0x0A000062  // System.String::op_Equality
  IL_00C3: brtrue.s IL_00E1
  IL_00C5: ldloc.s 15
  IL_00C7: ldstr 0x7001C1D3  // "BattleDialogRoot"
  IL_00CC: call 0x0A000062  // System.String::op_Equality
  IL_00D1: brtrue.s IL_00E1
  IL_00D3: ldloc.s 15
  IL_00D5: ldstr 0x70018262  // "ScenarioRoot"
  IL_00DA: call 0x0A000062  // System.String::op_Equality
  IL_00DF: brfalse.s IL_00E6
  IL_00E1: ldc.i4.1
  IL_00E2: stloc.s 16
  IL_00E4: br.s IL_00E9
  IL_00E6: ldc.i4.0
  IL_00E7: stloc.s 16
  IL_00E9: ldloc.s 16
  IL_00EB: stloc.s 14
  IL_00ED: ldloc.s 14
  IL_00EF: brtrue.s IL_0112
  IL_00F1: ldloc.s 13
  IL_00F3: callvirt 0x0A000B8F  // System.Xml.XmlReader::get_LocalName
  IL_00F8: ldstr 0x7002614C  // "localize"
  IL_00FD: call 0x0A000062  // System.String::op_Equality
  IL_0102: brfalse.s IL_0117
  IL_0104: ldloc.s 6
  IL_0106: ldstr 0x7002615E  // "CN_Dropbook"
  IL_010B: call 0x0A0002BE  // System.String::op_Inequality
  IL_0110: brfalse.s IL_0117
  IL_0112: leave IL_0849
  IL_0117: ldloc.s 13
  IL_0119: call 0x0A000A5F  // System.Xml.Linq.XElement::Load
  IL_011E: stloc.s 8
  IL_0120: ldarg.3
  IL_0121: brfalse.s IL_012F
  IL_0123: ldarg.3
  IL_0124: ldloc.s 6
  IL_0126: ldloc.s 7
  IL_0128: ldloc.s 8
  IL_012A: call 0x06001194  // RuinaModStudio.Services.CatalogCache::Keep
  IL_012F: leave.s IL_013D
  IL_0131: ldloc.s 13
  IL_0133: brfalse.s IL_013C
  IL_0135: ldloc.s 13
  IL_0137: callvirt 0x0A00005F  // System.IDisposable::Dispose
  IL_013C: endfinally
  IL_013D: leave.s IL_014B
  IL_013F: ldloc.s 12
  IL_0141: brfalse.s IL_014A
  IL_0143: ldloc.s 12
  IL_0145: callvirt 0x0A00005F  // System.IDisposable::Dispose
  IL_014A: endfinally
  IL_014B: leave.s IL_015B
  IL_014D: pop
  IL_014E: ldloc.3
  IL_014F: ldloc.s 6
  IL_0151: callvirt 0x0A0001FA  // ::Add
  IL_0156: leave IL_0849
  IL_015B: ldarg.s 4
  IL_015D: brfalse.s IL_018B
  IL_015F: ldloc.s 6
  IL_0161: ldstr 0x70026176  // "_backup"
  IL_0166: ldc.i4.5
  IL_0167: callvirt 0x0A000354  // System.String::EndsWith
  IL_016C: brfalse.s IL_018B
  IL_016E: ldloc.1
  IL_016F: ldloc.s 6
  IL_0171: ldstr 0x700037A8  // "备份表"
  IL_0176: ldloc.s 8
  IL_0178: newobj 0x0A000B90  // ::.ctor
  IL_017D: callvirt 0x0A000B91  // ::Add
  IL_0182: ldloc.2
  IL_0183: ldc.i4.1
  IL_0184: add
  IL_0185: stloc.2
  IL_0186: br IL_0849
  IL_018B: ldloc.s 8
  IL_018D: callvirt 0x0A00047D  // System.Xml.Linq.XElement::get_Name
  IL_0192: callvirt 0x0A00052A  // System.Xml.Linq.XName::get_LocalName
  IL_0197: stloc.s 15
  IL_0199: ldloc.s 15
  IL_019B: brfalse IL_05A1
  IL_01A0: ldloc.s 15
  IL_01A2: call 0x0A0000D0  // System.String::get_Length
  IL_01A7: stloc.s 18
  IL_01A9: ldloc.s 18
  IL_01AB: ldc.i4.s 11
  IL_01AD: sub
  IL_01AE: switch IL_0236,IL_01F4,IL_05A1,IL_0260,IL_0361,IL_0215,IL_0411,IL_0281,IL_05A1,IL_02A2,IL_05A1,IL_05A1,IL_05A1,IL_05A1,IL_0427
  IL_01EF: br IL_05A1
  IL_01F4: ldloc.s 15
  IL_01F6: ldc.i4.1
  IL_01F7: call 0x0A0000D1  // System.String::get_Chars
  IL_01FC: stloc.s 19
  IL_01FE: ldloc.s 19
  IL_0200: ldc.i4.s 99
  IL_0202: beq IL_02C7
  IL_0207: ldloc.s 19
  IL_0209: ldc.i4.s 116
  IL_020B: beq IL_02DD
  IL_0210: br IL_05A1
  IL_0215: ldloc.s 15
  IL_0217: ldc.i4.0
  IL_0218: call 0x0A0000D1  // System.String::get_Chars
  IL_021D: stloc.s 19
  IL_021F: ldloc.s 19
  IL_0221: ldc.i4.s 66
  IL_0223: beq IL_02F3
  IL_0228: ldloc.s 19
  IL_022A: ldc.i4.s 70
  IL_022C: beq IL_0309
  IL_0231: br IL_05A1
  IL_0236: ldloc.s 15
  IL_0238: ldc.i4.0
  IL_0239: call 0x0A0000D1  // System.String::get_Chars
  IL_023E: stloc.s 19
  IL_0240: ldloc.s 19
  IL_0242: ldc.i4.s 66
  IL_0244: beq IL_0335
  IL_0249: ldloc.s 19
  IL_024B: ldc.i4.s 68
  IL_024D: beq IL_034B
  IL_0252: ldloc.s 19
  IL_0254: ldc.i4.s 83
  IL_0256: beq IL_031F
  IL_025B: br IL_05A1
  IL_0260: ldloc.s 15
  IL_0262: ldc.i4.0
  IL_0263: call 0x0A0000D1  // System.String::get_Chars
  IL_0268: stloc.s 19
  IL_026A: ldloc.s 19
  IL_026C: ldc.i4.s 66
  IL_026E: beq IL_038D
  IL_0273: ldloc.s 19
  IL_0275: ldc.i4.s 80
  IL_0277: beq IL_0377
  IL_027C: br IL_05A1
  IL_0281: ldloc.s 15
  IL_0283: ldc.i4.1
  IL_0284: call 0x0A0000D1  // System.String::get_Chars
  IL_0289: stloc.s 19
  IL_028B: ldloc.s 19
  IL_028D: ldc.i4.s 109
  IL_028F: beq IL_03B9
  IL_0294: ldloc.s 19
  IL_0296: ldc.i4.s 110
  IL_0298: beq IL_03A3
  IL_029D: br IL_05A1
  IL_02A2: ldloc.s 15
  IL_02A4: ldc.i4.0
  IL_02A5: call 0x0A0000D1  // System.String::get_Chars
  IL_02AA: stloc.s 19
  IL_02AC: ldloc.s 19
  IL_02AE: ldc.i4.s 65
  IL_02B0: sub
  IL_02B1: switch IL_03FB,IL_03E5,IL_03CF
  IL_02C2: br IL_05A1
  IL_02C7: ldloc.s 15
  IL_02C9: ldstr 0x70018262  // "ScenarioRoot"
  IL_02CE: call 0x0A000062  // System.String::op_Equality
  IL_02D3: brtrue IL_043D
  IL_02D8: br IL_05A1
  IL_02DD: ldloc.s 15
  IL_02DF: ldstr 0x7001EAD7  // "StageXmlRoot"
  IL_02E4: call 0x0A000062  // System.String::op_Equality
  IL_02E9: brtrue IL_04ED
  IL_02EE: br IL_05A1
  IL_02F3: ldloc.s 15
  IL_02F5: ldstr 0x7001C1D3  // "BattleDialogRoot"
  IL_02FA: call 0x0A000062  // System.String::op_Equality
  IL_02FF: brtrue IL_0453
  IL_0304: br IL_05A1
  IL_0309: ldloc.s 15
  IL_030B: ldstr 0x70026186  // "FormationXmlRoot"
  IL_0310: call 0x0A000062  // System.String::op_Equality
  IL_0315: brtrue IL_052F
  IL_031A: br IL_05A1
  IL_031F: ldloc.s 15
  IL_0321: ldstr 0x7001827C  // "SceneEffect"
  IL_0326: call 0x0A000062  // System.String::op_Equality
  IL_032B: brtrue IL_0469
  IL_0330: br IL_05A1
  IL_0335: ldloc.s 15
  IL_0337: ldstr 0x7001ACB9  // "BookXmlRoot"
  IL_033C: call 0x0A000062  // System.String::op_Equality
  IL_0341: brtrue IL_0495
  IL_0346: br IL_05A1
  IL_034B: ldloc.s 15
  IL_034D: ldstr 0x7001EA7B  // "DeckXmlRoot"
  IL_0352: call 0x0A000062  // System.String::op_Equality
  IL_0357: brtrue IL_04D7
  IL_035C: br IL_05A1
  IL_0361: ldloc.s 15
  IL_0363: ldstr 0x7001AC99  // "DiceCardXmlRoot"
  IL_0368: call 0x0A000062  // System.String::op_Equality
  IL_036D: brtrue IL_047F
  IL_0372: br IL_05A1
  IL_0377: ldloc.s 15
  IL_0379: ldstr 0x7001CE3F  // "PassiveXmlRoot"
  IL_037E: call 0x0A000062  // System.String::op_Equality
  IL_0383: brtrue IL_04AB
  IL_0388: br IL_05A1
  IL_038D: ldloc.s 15
  IL_038F: ldstr 0x7001EA93  // "BookUseXmlRoot"
  IL_0394: call 0x0A000062  // System.String::op_Equality
  IL_0399: brtrue IL_0503
  IL_039E: br IL_05A1
  IL_03A3: ldloc.s 15
  IL_03A5: ldstr 0x7001EAB1  // "EnemyUnitClassRoot"
  IL_03AA: call 0x0A000062  // System.String::op_Equality
  IL_03AF: brtrue IL_04C1
  IL_03B4: br IL_05A1
  IL_03B9: ldloc.s 15
  IL_03BB: ldstr 0x700261A8  // "EmotionCardXmlRoot"
  IL_03C0: call 0x0A000062  // System.String::op_Equality
  IL_03C5: brtrue IL_0542
  IL_03CA: br IL_05A1
  IL_03CF: ldloc.s 15
  IL_03D1: ldstr 0x7001EA51  // "CardDropTableXmlRoot"
  IL_03D6: call 0x0A000062  // System.String::op_Equality
  IL_03DB: brtrue IL_0519
  IL_03E0: br IL_05A1
  IL_03E5: ldloc.s 15
  IL_03E7: ldstr 0x7001C145  // "BattleEffectTextRoot"
  IL_03EC: call 0x0A000062  // System.String::op_Equality
  IL_03F1: brtrue IL_0568
  IL_03F6: br IL_05A1
  IL_03FB: ldloc.s 15
  IL_03FD: ldstr 0x700261CE  // "AbnormalityCardsRoot"
  IL_0402: call 0x0A000062  // System.String::op_Equality
  IL_0407: brtrue IL_057B
  IL_040C: br IL_05A1
  IL_0411: ldloc.s 15
  IL_0413: ldstr 0x700261F8  // "EmotionEgoXmlRoot"
  IL_0418: call 0x0A000062  // System.String::op_Equality
  IL_041D: brtrue IL_0555
  IL_0422: br IL_05A1
  IL_0427: ldloc.s 15
  IL_0429: ldstr 0x7001C0D5  // "BattleCardAbilityDescRoot"
  IL_042E: call 0x0A000062  // System.String::op_Equality
  IL_0433: brtrue IL_058E
  IL_0438: br IL_05A1
  IL_043D: ldstr 0x700038CE  // "剧情对白"
  IL_0442: ldstr 0x70004EDA  // "Dialog"
  IL_0447: newobj 0x0A0003ED  // ::.ctor
  IL_044C: stloc.s 17
  IL_044E: br IL_05B2
  IL_0453: ldstr 0x700038D8  // "战斗台词"
  IL_0458: ldstr 0x70005FD9  // "Character"
  IL_045D: newobj 0x0A0003ED  // ::.ctor
  IL_0462: stloc.s 17
  IL_0464: br IL_05B2
  IL_0469: ldstr 0x700038E2  // "剧情演出"
  IL_046E: ldstr 0x7000604B  // "Dialogue"
  IL_0473: newobj 0x0A0003ED  // ::.ctor
  IL_0478: stloc.s 17
  IL_047A: br IL_05B2
  IL_047F: ldstr 0x70002AEE  // "战斗书页"
  IL_0484: ldstr 0x70002D8A  // "Card"
  IL_0489: newobj 0x0A0003ED  // ::.ctor
  IL_048E: stloc.s 17
  IL_0490: br IL_05B2
  IL_0495: ldstr 0x700038AC  // "核心书页"
  IL_049A: ldstr 0x70002F20  // "Book"
  IL_049F: newobj 0x0A0003ED  // ::.ctor
  IL_04A4: stloc.s 17
  IL_04A6: br IL_05B2
  IL_04AB: ldstr 0x70003BC4  // "被动"
  IL_04B0: ldstr 0x70002DA4  // "Passive"
  IL_04B5: newobj 0x0A0003ED  // ::.ctor
  IL_04BA: stloc.s 17
  IL_04BC: br IL_05B2
  IL_04C1: ldstr 0x70009F71  // "敌人"
  IL_04C6: ldstr 0x70002F4A  // "Enemy"
  IL_04CB: newobj 0x0A0003ED  // ::.ctor
  IL_04D0: stloc.s 17
  IL_04D2: br IL_05B2
  IL_04D7: ldstr 0x70021187  // "牌组"
  IL_04DC: ldstr 0x70004ED0  // "Deck"
  IL_04E1: newobj 0x0A0003ED  // ::.ctor
  IL_04E6: stloc.s 17
  IL_04E8: br IL_05B2
  IL_04ED: ldstr 0x7000389C  // "接待"
  IL_04F2: ldstr 0x700043A4  // "Stage"
  IL_04F7: newobj 0x0A0003ED  // ::.ctor
  IL_04FC: stloc.s 17
  IL_04FE: br IL_05B2
  IL_0503: ldstr 0x7000A111  // "掉落书籍"
  IL_0508: ldstr 0x7002621C  // "BookUse"
  IL_050D: newobj 0x0A0003ED  // ::.ctor
  IL_0512: stloc.s 17
  IL_0514: br IL_05B2
  IL_0519: ldstr 0x7002117F  // "掉落表"
  IL_051E: ldstr 0x70005619  // "DropTable"
  IL_0523: newobj 0x0A0003ED  // ::.ctor
  IL_0528: stloc.s 17
  IL_052A: br IL_05B2
  IL_052F: ldstr 0x7000F4B0  // "阵型"
  IL_0534: ldstr 0x700053D1  // "Formation"
  IL_0539: newobj 0x0A0003ED  // ::.ctor
  IL_053E: stloc.s 17
  IL_0540: br.s IL_05B2
  IL_0542: ldstr 0x7002622C  // "异想体书页"
  IL_0547: ldstr 0x70026238  // "EmotionCard"
  IL_054C: newobj 0x0A0003ED  // ::.ctor
  IL_0551: stloc.s 17
  IL_0553: br.s IL_05B2
  IL_0555: ldstr 0x70026250  // "E.G.O"
  IL_055A: ldstr 0x7002625C  // "EmotionEgo"
  IL_055F: newobj 0x0A0003ED  // ::.ctor
  IL_0564: stloc.s 17
  IL_0566: br.s IL_05B2
  IL_0568: ldstr 0x70026272  // "状态"
  IL_056D: ldstr 0x70026278  // "BattleEffectText"
  IL_0572: newobj 0x0A0003ED  // ::.ctor
  IL_0577: stloc.s 17
  IL_0579: br.s IL_05B2
  IL_057B: ldstr 0x7002629A  // "异想体说明"
  IL_0580: ldstr 0x700262A6  // "AbnormalityCard"
  IL_0585: newobj 0x0A0003ED  // ::.ctor
  IL_058A: stloc.s 17
  IL_058C: br.s IL_05B2
  IL_058E: ldstr 0x7000D17E  // "能力说明"
  IL_0593: ldstr 0x7001B371  // "BattleCardAbility"
  IL_0598: newobj 0x0A0003ED  // ::.ctor
  IL_059D: stloc.s 17
  IL_059F: br.s IL_05B2
  IL_05A1: ldstr 0x700012C1  // ""
  IL_05A6: ldstr 0x700012C1  // ""
  IL_05AB: newobj 0x0A0003ED  // ::.ctor
  IL_05B0: stloc.s 17
  IL_05B2: ldloc.s 17
  IL_05B4: stloc.s 10
  IL_05B6: ldloc.s 8
  IL_05B8: callvirt 0x0A00047D  // System.Xml.Linq.XElement::get_Name
  IL_05BD: callvirt 0x0A00052A  // System.Xml.Linq.XName::get_LocalName
  IL_05C2: stloc.s 15
  IL_05C4: ldloc.s 15
  IL_05C6: ldstr 0x7002614C  // "localize"
  IL_05CB: call 0x0A000062  // System.String::op_Equality
  IL_05D0: brtrue.s IL_0612
  IL_05D2: ldloc.s 15
  IL_05D4: ldstr 0x7001BEC1  // "BattleCardDescRoot"
  IL_05D9: call 0x0A000062  // System.String::op_Equality
  IL_05DE: brtrue.s IL_063E
  IL_05E0: ldloc.s 15
  IL_05E2: ldstr 0x7001BF25  // "BookDescRoot"
  IL_05E7: call 0x0A000062  // System.String::op_Equality
  IL_05EC: brtrue.s IL_0659
  IL_05EE: ldloc.s 15
  IL_05F0: ldstr 0x7001BF95  // "PassiveDescRoot"
  IL_05F5: call 0x0A000062  // System.String::op_Equality
  IL_05FA: brtrue.s IL_0674
  IL_05FC: ldloc.s 15
  IL_05FE: ldstr 0x7001BFF1  // "CharactersNameRoot"
  IL_0603: call 0x0A000062  // System.String::op_Equality
  IL_0608: brtrue IL_068F
  IL_060D: br IL_0703
  IL_0612: ldloc.s 6
  IL_0614: ldstr 0x7002615E  // "CN_Dropbook"
  IL_0619: call 0x0A000062  // System.String::op_Equality
  IL_061E: brfalse IL_0703
  IL_0623: ldstr 0x7000A111  // "掉落书籍"
  IL_0628: ldstr 0x70011903  // "text"
  IL_062D: ldstr 0x700012C1  // ""
  IL_0632: newobj 0x0A000490  // ::.ctor
  IL_0637: stloc.s 20
  IL_0639: br IL_0719
  IL_063E: ldstr 0x70002AEE  // "战斗书页"
  IL_0643: ldstr 0x7000306A  // "BattleCardDesc"
  IL_0648: ldstr 0x70003098  // "LocalizedName"
  IL_064D: newobj 0x0A000490  // ::.ctor
  IL_0652: stloc.s 20
  IL_0654: br IL_0719
  IL_0659: ldstr 0x700038AC  // "核心书页"
  IL_065E: ldstr 0x700039B4  // "BookDesc"
  IL_0663: ldstr 0x70004F94  // "BookName"
  IL_0668: newobj 0x0A000490  // ::.ctor
  IL_066D: stloc.s 20
  IL_066F: br IL_0719
  IL_0674: ldstr 0x70003BC4  // "被动"
  IL_0679: ldstr 0x70002FCE  // "PassiveDesc"
  IL_067E: ldstr 0x7000308E  // "Name"
  IL_0683: newobj 0x0A000490  // ::.ctor
  IL_0688: stloc.s 20
  IL_068A: br IL_0719
  IL_068F: ldloc.s 6
  IL_0691: ldstr 0x7001C30D  // "StageName"
  IL_0696: ldc.i4.5
  IL_0697: callvirt 0x0A000238  // System.String::Contains
  IL_069C: brfalse.s IL_06B6
  IL_069E: ldstr 0x7000389C  // "接待"
  IL_06A3: ldstr 0x7000308E  // "Name"
  IL_06A8: ldstr 0x700012C1  // ""
  IL_06AD: newobj 0x0A000490  // ::.ctor
  IL_06B2: stloc.s 20
  IL_06B4: br.s IL_0719
  IL_06B6: ldloc.s 6
  IL_06B8: ldstr 0x700262C6  // "Dropbook"
  IL_06BD: ldc.i4.5
  IL_06BE: callvirt 0x0A000238  // System.String::Contains
  IL_06C3: brfalse.s IL_06DD
  IL_06C5: ldstr 0x7000A111  // "掉落书籍"
  IL_06CA: ldstr 0x7000308E  // "Name"
  IL_06CF: ldstr 0x700012C1  // ""
  IL_06D4: newobj 0x0A000490  // ::.ctor
  IL_06D9: stloc.s 20
  IL_06DB: br.s IL_0719
  IL_06DD: ldloc.s 6
  IL_06DF: ldstr 0x700262D8  // "NormalLibrarian"
  IL_06E4: callvirt 0x0A000602  // System.String::Contains
  IL_06E9: brtrue.s IL_0703
  IL_06EB: ldstr 0x70009F71  // "敌人"
  IL_06F0: ldstr 0x7000308E  // "Name"
  IL_06F5: ldstr 0x700012C1  // ""
  IL_06FA: newobj 0x0A000490  // ::.ctor
  IL_06FF: stloc.s 20
  IL_0701: br.s IL_0719
  IL_0703: ldstr 0x700012C1  // ""
  IL_0708: ldstr 0x700012C1  // ""
  IL_070D: ldstr 0x700012C1  // ""
  IL_0712: newobj 0x0A000490  // ::.ctor
  IL_0717: stloc.s 20
  IL_0719: ldloc.s 20
  IL_071B: stloc.s 11
  IL_071D: ldloc.s 11
  IL_071F: ldfld 0x0A0003FA  // ::Item1
  IL_0724: callvirt 0x0A0000D0  // System.String::get_Length
  IL_0729: ldc.i4.0
  IL_072A: ble IL_07D6
  IL_072F: ldloc.s 8
  IL_0731: ldloc.s 11
  IL_0733: ldfld 0x0A0003FD  // ::Item2
  IL_0738: call 0x0A0001E9  // System.Xml.Linq.XName::op_Implicit
  IL_073D: callvirt 0x0A0002CA  // System.Xml.Linq.XContainer::Descendants
  IL_0742: callvirt 0x0A0002CB  // ::GetEnumerator
  IL_0747: stloc.s 21
  IL_0749: br.s IL_07BF
  IL_074B: ldloc.s 21
  IL_074D: callvirt 0x0A0002CC  // ::get_Current
  IL_0752: stloc.s 22
  IL_0754: ldloc.s 22
  IL_0756: call 0x0600132D  // RuinaModStudio.Services.GameCatalog::Id
  IL_075B: stloc.s 23
  IL_075D: ldloc.s 23
  IL_075F: callvirt 0x0A0000D0  // System.String::get_Length
  IL_0764: brfalse.s IL_07BF
  IL_0766: ldloc.s 11
  IL_0768: ldfld 0x0A0003FB  // ::Item3
  IL_076D: ldstr 0x700012C1  // ""
  IL_0772: call 0x0A000062  // System.String::op_Equality
  IL_0777: brtrue.s IL_0789
  IL_0779: ldloc.s 22
  IL_077B: ldloc.s 11
  IL_077D: ldfld 0x0A0003FB  // ::Item3
  IL_0782: call 0x0600132E  // RuinaModStudio.Services.GameCatalog::Value
  IL_0787: br.s IL_0790
  IL_0789: ldloc.s 22
  IL_078B: callvirt 0x0A0002CE  // System.Xml.Linq.XElement::get_Value
  IL_0790: stloc.s 24
  IL_0792: ldloc.0
  IL_0793: ldloc.s 11
  IL_0795: ldfld 0x0A0003FA  // ::Item1
  IL_079A: ldloc.s 23
  IL_079C: newobj 0x0A0003ED  // ::.ctor
  IL_07A1: ldloc.s 24
  IL_07A3: callvirt 0x0A000108  // System.String::Trim
  IL_07A8: ldloc.s 22
  IL_07AA: ldstr 0x700020F7  // "Desc"
  IL_07AF: call 0x0600132E  // RuinaModStudio.Services.GameCatalog::Value
  IL_07B4: newobj 0x0A0003ED  // ::.ctor
  IL_07B9: callvirt 0x0A000B92  // ::TryAdd
  IL_07BE: pop
  IL_07BF: ldloc.s 21
  IL_07C1: callvirt 0x0A00005D  // System.Collections.IEnumerator::MoveNext
  IL_07C6: brtrue.s IL_074B
  IL_07C8: leave.s IL_0845
  IL_07CA: ldloc.s 21
  IL_07CC: brfalse.s IL_07D5
  IL_07CE: ldloc.s 21
  IL_07D0: callvirt 0x0A00005F  // System.IDisposable::Dispose
  IL_07D5: endfinally
  IL_07D6: ldloc.s 10
  IL_07D8: ldfld 0x0A00051F  // ::Item1
  IL_07DD: callvirt 0x0A0000D0  // System.String::get_Length
  IL_07E2: ldc.i4.0
  IL_07E3: ble.s IL_0849
  IL_07E5: ldloc.s 8
  IL_07E7: ldloc.s 10
  IL_07E9: ldfld 0x0A000520  // ::Item2
  IL_07EE: call 0x0A0001E9  // System.Xml.Linq.XName::op_Implicit
  IL_07F3: callvirt 0x0A0002CA  // System.Xml.Linq.XContainer::Descendants
  IL_07F8: callvirt 0x0A0002CB  // ::GetEnumerator
  IL_07FD: stloc.s 21
  IL_07FF: br.s IL_082E
  IL_0801: ldloc.s 21
  IL_0803: callvirt 0x0A0002CC  // ::get_Current
  IL_0808: stloc.s 25
  IL_080A: ldloc.s 25
  IL_080C: call 0x0600132D  // RuinaModStudio.Services.GameCatalog::Id
  IL_0811: call 0x0A0002C5  // System.String::IsNullOrEmpty
  IL_0816: brtrue.s IL_082E
  IL_0818: ldloc.1
  IL_0819: ldloc.s 6
  IL_081B: ldloc.s 10
  IL_081D: ldfld 0x0A00051F  // ::Item1
  IL_0822: ldloc.s 25
  IL_0824: newobj 0x0A000B90  // ::.ctor
  IL_0829: callvirt 0x0A000B91  // ::Add
  IL_082E: ldloc.s 21
  IL_0830: callvirt 0x0A00005D  // System.Collections.IEnumerator::MoveNext
  IL_0835: brtrue.s IL_0801
  IL_0837: leave.s IL_0845
  IL_0839: ldloc.s 21
  IL_083B: brfalse.s IL_0844
  IL_083D: ldloc.s 21
  IL_083F: callvirt 0x0A00005F  // System.IDisposable::Dispose
  IL_0844: endfinally
  IL_0845: ldloc.2
  IL_0846: ldc.i4.1
  IL_0847: add
  IL_0848: stloc.2
  IL_0849: ldloc.s 5
  IL_084B: callvirt 0x0A00005D  // System.Collections.IEnumerator::MoveNext
  IL_0850: brtrue IL_0021
  IL_0855: leave.s IL_0863
  IL_0857: ldloc.s 5
  IL_0859: brfalse.s IL_0862
  IL_085B: ldloc.s 5
  IL_085D: callvirt 0x0A00005F  // System.IDisposable::Dispose
  IL_0862: endfinally
  IL_0863: newobj 0x0A000B35  // ::.ctor
  IL_0868: stloc.s 4
  IL_086A: ldloc.1
  IL_086B: callvirt 0x0A000B93  // ::GetEnumerator
  IL_0870: stloc.s 26
  IL_0872: br IL_0E5E
  IL_0877: ldloca.s 26
  IL_0879: call 0x0A000B94  // ::get_Current
  IL_087E: dup
  IL_087F: ldfld 0x0A000B95  // ::Item1
  IL_0884: stloc.s 27
  IL_0886: dup
  IL_0887: ldfld 0x0A000B96  // ::Item2
  IL_088C: stloc.s 28
  IL_088E: ldfld 0x0A000B97  // ::Item3
  IL_0893: stloc.s 29
  IL_0895: ldarga.s 1
  IL_0897: call 0x0A000779  // System.Threading.CancellationToken::ThrowIfCancellationRequested
  IL_089C: ldarg.s 5
  IL_089E: brfalse.s IL_08A8
  IL_08A0: ldarg.s 5
  IL_08A2: ldarg.1
  IL_08A3: call 0x0A000B28  // System.Threading.ManualResetEventSlim::Wait
  IL_08A8: ldloc.s 28
  IL_08AA: ldstr 0x700037A8  // "备份表"
  IL_08AF: call 0x0A000062  // System.String::op_Equality
  IL_08B4: brfalse.s IL_0925
  IL_08B6: ldc.i4.s 29
  IL_08B8: ldc.i4.1
  IL_08B9: newobj 0x0A0000C7  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::.ctor
  IL_08BE: stloc.s 36
  IL_08C0: ldloca.s 36
  IL_08C2: ldstr 0x700262F8  // "备份标记   ·   "
  IL_08C7: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_08CC: ldloca.s 36
  IL_08CE: ldloc.s 29
  IL_08D0: callvirt 0x0A00030C  // System.Xml.Linq.XContainer::Elements
  IL_08D5: call 0x2B0000A8  // System.Linq.Enumerable::Count
  IL_08DA: call 0x2B000006  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_08DF: ldloca.s 36
  IL_08E1: ldstr 0x70026310  // " 个直属节点。游戏是否加载尚未确定。"
  IL_08E6: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_08EB: ldloca.s 36
  IL_08ED: call 0x0A0000CE  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::ToStringAndClear
  IL_08F2: stloc.s 35
  IL_08F4: ldloc.s 4
  IL_08F6: ldloc.s 28
  IL_08F8: ldloc.s 29
  IL_08FA: callvirt 0x0A00047D  // System.Xml.Linq.XElement::get_Name
  IL_08FF: callvirt 0x0A00052A  // System.Xml.Linq.XName::get_LocalName
  IL_0904: ldloc.s 27
  IL_0906: ldloc.s 35
  IL_0908: ldloc.s 27
  IL_090A: ldloc.s 29
  IL_090C: callvirt 0x0A00001C  // System.Object::ToString
  IL_0911: ldstr 0x700012C1  // ""
  IL_0916: newobj 0x060012FA  // RuinaModStudio.Services.CatalogItem::.ctor
  IL_091B: callvirt 0x0A000B38  // ::Add
  IL_0920: br IL_0E5E
  IL_0925: ldloc.s 29
  IL_0927: call 0x0600132D  // RuinaModStudio.Services.GameCatalog::Id
  IL_092C: stloc.s 30
  IL_092E: ldloc.s 29
  IL_0930: ldloc.s 28
  IL_0932: ldstr 0x70009F71  // "敌人"
  IL_0937: call 0x0A000062  // System.String::op_Equality
  IL_093C: brtrue.s IL_0945
  IL_093E: ldstr 0x70003A28  // "TextId"
  IL_0943: br.s IL_094A
  IL_0945: ldstr 0x7000555B  // "NameID"
  IL_094A: call 0x0600132E  // RuinaModStudio.Services.GameCatalog::Value
  IL_094F: stloc.s 31
  IL_0951: ldloc.s 31
  IL_0953: brfalse.s IL_095E
  IL_0955: ldloc.s 31
  IL_0957: call 0x0A0000D0  // System.String::get_Length
  IL_095C: brfalse.s IL_097A
  IL_095E: ldloc.s 31
  IL_0960: ldstr 0x7001B677  // "-1"
  IL_0965: call 0x0A000062  // System.String::op_Equality
  IL_096A: brtrue.s IL_097A
  IL_096C: ldloc.s 31
  IL_096E: ldstr 0x70002EEE  // "0"
  IL_0973: call 0x0A000062  // System.String::op_Equality
  IL_0978: brfalse.s IL_097F
  IL_097A: ldc.i4.1
  IL_097B: stloc.s 14
  IL_097D: br.s IL_0982
  IL_097F: ldc.i4.0
  IL_0980: stloc.s 14
  IL_0982: ldloc.s 14
  IL_0984: brtrue.s IL_0999
  IL_0986: ldloc.0
  IL_0987: ldloc.s 28
  IL_0989: ldloc.s 31
  IL_098B: newobj 0x0A0003ED  // ::.ctor
  IL_0990: ldloca.s 32
  IL_0992: callvirt 0x0A000B98  // ::TryGetValue
  IL_0997: brtrue.s IL_09AB
  IL_0999: ldloc.0
  IL_099A: ldloc.s 28
  IL_099C: ldloc.s 30
  IL_099E: newobj 0x0A0003ED  // ::.ctor
  IL_09A3: ldloca.s 32
  IL_09A5: callvirt 0x0A000B98  // ::TryGetValue
  IL_09AA: pop
  IL_09AB: ldc.i4.6
  IL_09AC: newarr 0x01000006  // System.String
  IL_09B1: dup
  IL_09B2: ldc.i4.0
  IL_09B3: ldloc.s 32
  IL_09B5: ldfld 0x0A00051F  // ::Item1
  IL_09BA: stelem.ref
  IL_09BB: dup
  IL_09BC: ldc.i4.1
  IL_09BD: ldloc.s 29
  IL_09BF: ldstr 0x70005F13  // "Teller"
  IL_09C4: call 0x0600132E  // RuinaModStudio.Services.GameCatalog::Value
  IL_09C9: stelem.ref
  IL_09CA: dup
  IL_09CB: ldc.i4.2
  IL_09CC: ldloc.s 29
  IL_09CE: ldstr 0x7000308E  // "Name"
  IL_09D3: call 0x0600132E  // RuinaModStudio.Services.GameCatalog::Value
  IL_09D8: stelem.ref
  IL_09D9: dup
  IL_09DA: ldc.i4.3
  IL_09DB: ldloc.s 29
  IL_09DD: ldstr 0x70007231  // "CardName"
  IL_09E2: call 0x0600132E  // RuinaModStudio.Services.GameCatalog::Value
  IL_09E7: stelem.ref
  IL_09E8: dup
  IL_09E9: ldc.i4.4
  IL_09EA: ldloc.s 29
  IL_09EC: ldstr 0x70004F94  // "BookName"
  IL_09F1: call 0x0600132E  // RuinaModStudio.Services.GameCatalog::Value
  IL_09F6: stelem.ref
  IL_09F7: dup
  IL_09F8: ldc.i4.5
  IL_09F9: ldloc.s 29
  IL_09FB: ldstr 0x70026336  // "Sephirah"
  IL_0A00: call 0x0600132E  // RuinaModStudio.Services.GameCatalog::Value
  IL_0A05: stelem.ref
  IL_0A06: ldsfld 0x040013BA  // <>c::<>9__6_0
  IL_0A0B: dup
  IL_0A0C: brtrue.s IL_0A25
  IL_0A0E: pop
  IL_0A0F: ldsfld 0x040013B7  // <>c::<>9
  IL_0A14: ldftn 0x06001334  // <>c::<Index>b__6_0
  IL_0A1A: newobj 0x0A0000B3  // ::.ctor
  IL_0A1F: dup
  IL_0A20: stsfld 0x040013BA  // <>c::<>9__6_0
  IL_0A25: call 0x2B0000E3  // System.Linq.Enumerable::FirstOrDefault
  IL_0A2A: dup
  IL_0A2B: brtrue.s IL_0A30
  IL_0A2D: pop
  IL_0A2E: ldloc.s 30
  IL_0A30: stloc.s 33
  IL_0A32: ldloc.s 28
  IL_0A34: brfalse IL_0DDB
  IL_0A39: ldloc.s 28
  IL_0A3B: call 0x0A0000D0  // System.String::get_Length
  IL_0A40: stloc.s 18
  IL_0A42: ldloc.s 18
  IL_0A44: ldc.i4.2
  IL_0A45: sub
  IL_0A46: switch IL_0AA0,IL_0B59,IL_0A5C
  IL_0A57: br IL_0DDB
  IL_0A5C: ldloc.s 28
  IL_0A5E: ldc.i4.2
  IL_0A5F: call 0x0A0000D1  // System.String::get_Chars
  IL_0A64: stloc.s 19
  IL_0A66: ldloc.s 19
  IL_0A68: ldc.i4 21488
  IL_0A6D: bgt.un.s IL_0A89
  IL_0A6F: ldloc.s 19
  IL_0A71: ldc.i4 20070
  IL_0A76: beq IL_0B06
  IL_0A7B: ldloc.s 19
  IL_0A7D: ldc.i4 21488
  IL_0A82: beq.s IL_0ADA
  IL_0A84: br IL_0DDB
  IL_0A89: ldloc.s 19
  IL_0A8B: ldc.i4 23545
  IL_0A90: beq.s IL_0AC4
  IL_0A92: ldloc.s 19
  IL_0A94: ldc.i4 28436
  IL_0A99: beq.s IL_0AF0
  IL_0A9B: br IL_0DDB
  IL_0AA0: ldloc.s 28
  IL_0AA2: ldc.i4.0
  IL_0AA3: call 0x0A0000D1  // System.String::get_Chars
  IL_0AA8: stloc.s 19
  IL_0AAA: ldloc.s 19
  IL_0AAC: ldc.i4 25509
  IL_0AB1: beq.s IL_0B2D
  IL_0AB3: ldloc.s 19
  IL_0AB5: ldc.i4 29260
  IL_0ABA: beq IL_0B43
  IL_0ABF: br IL_0DDB
  IL_0AC4: ldloc.s 28
  IL_0AC6: ldstr 0x700038CE  // "剧情对白"
  IL_0ACB: call 0x0A000062  // System.String::op_Equality
  IL_0AD0: brtrue IL_0B6F
  IL_0AD5: br IL_0DDB
  IL_0ADA: ldloc.s 28
  IL_0ADC: ldstr 0x700038D8  // "战斗台词"
  IL_0AE1: call 0x0A000062  // System.String::op_Equality
  IL_0AE6: brtrue IL_0B82
  IL_0AEB: br IL_0DDB
  IL_0AF0: ldloc.s 28
  IL_0AF2: ldstr 0x700038E2  // "剧情演出"
  IL_0AF7: call 0x0A000062  // System.String::op_Equality
  IL_0AFC: brtrue IL_0BC8
  IL_0B01: br IL_0DDB
  IL_0B06: ldloc.s 28
  IL_0B08: ldstr 0x70002AEE  // "战斗书页"
  IL_0B0D: call 0x0A000062  // System.String::op_Equality
  IL_0B12: brtrue IL_0C13
  IL_0B17: ldloc.s 28
  IL_0B19: ldstr 0x700038AC  // "核心书页"
  IL_0B1E: call 0x0A000062  // System.String::op_Equality
  IL_0B23: brtrue IL_0D62
  IL_0B28: br IL_0DDB
  IL_0B2D: ldloc.s 28
  IL_0B2F: ldstr 0x7000389C  // "接待"
  IL_0B34: call 0x0A000062  // System.String::op_Equality
  IL_0B39: brtrue IL_0CB2
  IL_0B3E: br IL_0DDB
  IL_0B43: ldloc.s 28
  IL_0B45: ldstr 0x70021187  // "牌组"
  IL_0B4A: call 0x0A000062  // System.String::op_Equality
  IL_0B4F: brtrue IL_0D1C
  IL_0B54: br IL_0DDB
  IL_0B59: ldloc.s 28
  IL_0B5B: ldstr 0x7002117F  // "掉落表"
  IL_0B60: call 0x0A000062  // System.String::op_Equality
  IL_0B65: brtrue IL_0D1C
  IL_0B6A: br IL_0DDB
  IL_0B6F: ldloc.s 29
  IL_0B71: ldstr 0x70005F21  // "Content"
  IL_0B76: call 0x0600132E  // RuinaModStudio.Services.GameCatalog::Value
  IL_0B7B: stloc.s 15
  IL_0B7D: br IL_0E38
  IL_0B82: ldstr 0x70004E46  // "  "
  IL_0B87: ldloc.s 29
  IL_0B89: ldstr 0x70004E26  // "BattleDialog"
  IL_0B8E: call 0x0A0001E9  // System.Xml.Linq.XName::op_Implicit
  IL_0B93: callvirt 0x0A0002CA  // System.Xml.Linq.XContainer::Descendants
  IL_0B98: ldsfld 0x040013BB  // <>c::<>9__6_1
  IL_0B9D: dup
  IL_0B9E: brtrue.s IL_0BB7
  IL_0BA0: pop
  IL_0BA1: ldsfld 0x040013B7  // <>c::<>9
  IL_0BA6: ldftn 0x06001335  // <>c::<Index>b__6_1
  IL_0BAC: newobj 0x0A00030E  // ::.ctor
  IL_0BB1: dup
  IL_0BB2: stsfld 0x040013BB  // <>c::<>9__6_1
  IL_0BB7: call 0x2B000097  // System.Linq.Enumerable::Select
  IL_0BBC: call 0x0A0001EE  // System.String::Join
  IL_0BC1: stloc.s 15
  IL_0BC3: br IL_0E38
  IL_0BC8: ldstr 0x70004E46  // "  "
  IL_0BCD: ldloc.s 29
  IL_0BCF: callvirt 0x0A000A27  // System.Xml.Linq.XContainer::Descendants
  IL_0BD4: ldstr 0x70005F9F  // "Src"
  IL_0BD9: call 0x0A0001E9  // System.Xml.Linq.XName::op_Implicit
  IL_0BDE: call 0x0A000A28  // System.Xml.Linq.Extensions::Attributes
  IL_0BE3: ldsfld 0x040013BC  // <>c::<>9__6_2
  IL_0BE8: dup
  IL_0BE9: brtrue.s IL_0C02
  IL_0BEB: pop
  IL_0BEC: ldsfld 0x040013B7  // <>c::<>9
  IL_0BF1: ldftn 0x06001336  // <>c::<Index>b__6_2
  IL_0BF7: newobj 0x0A000A29  // ::.ctor
  IL_0BFC: dup
  IL_0BFD: stsfld 0x040013BC  // <>c::<>9__6_2
  IL_0C02: call 0x2B000558  // System.Linq.Enumerable::Select
  IL_0C07: call 0x0A0001EE  // System.String::Join
  IL_0C0C: stloc.s 15
  IL_0C0E: br IL_0E38
  IL_0C13: ldc.i4.s 17
  IL_0C15: ldc.i4.3
  IL_0C16: newobj 0x0A0000C7  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::.ctor
  IL_0C1B: stloc.s 37
  IL_0C1D: ldloca.s 37
  IL_0C1F: ldstr 0x70005775  // "费用 "
  IL_0C24: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_0C29: ldloca.s 37
  IL_0C2B: ldloc.s 29
  IL_0C2D: ldstr 0x7000577D  // "Spec"
  IL_0C32: call 0x0A0001E9  // System.Xml.Linq.XName::op_Implicit
  IL_0C37: callvirt 0x0A0001EA  // System.Xml.Linq.XContainer::Element
  IL_0C3C: dup
  IL_0C3D: brtrue.s IL_0C43
  IL_0C3F: pop
  IL_0C40: ldnull
  IL_0C41: br.s IL_0C52
  IL_0C43: ldstr 0x70003228  // "Cost"
  IL_0C48: call 0x0A0001E9  // System.Xml.Linq.XName::op_Implicit
  IL_0C4D: call 0x0A000200  // System.Xml.Linq.XElement::Attribute
  IL_0C52: call 0x0A000201  // System.Xml.Linq.XAttribute::op_Explicit
  IL_0C57: call 0x0A0000CB  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_0C5C: ldloca.s 37
  IL_0C5E: ldstr 0x700030B4  // "  ·  "
  IL_0C63: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_0C68: ldloca.s 37
  IL_0C6A: ldloc.s 29
  IL_0C6C: ldstr 0x70001FBF  // "Behaviour"
  IL_0C71: call 0x0A0001E9  // System.Xml.Linq.XName::op_Implicit
  IL_0C76: callvirt 0x0A0002CA  // System.Xml.Linq.XContainer::Descendants
  IL_0C7B: call 0x2B0000A8  // System.Linq.Enumerable::Count
  IL_0C80: call 0x2B000006  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_0C85: ldloca.s 37
  IL_0C87: ldstr 0x70026348  // " 颗骰子  ·  "
  IL_0C8C: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_0C91: ldloca.s 37
  IL_0C93: ldloc.s 29
  IL_0C95: ldstr 0x70001B7B  // "Script"
  IL_0C9A: call 0x0600132E  // RuinaModStudio.Services.GameCatalog::Value
  IL_0C9F: call 0x0A0000CB  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_0CA4: ldloca.s 37
  IL_0CA6: call 0x0A0000CE  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::ToStringAndClear
  IL_0CAB: stloc.s 15
  IL_0CAD: br IL_0E38
  IL_0CB2: ldc.i4.s 11
  IL_0CB4: ldc.i4.2
  IL_0CB5: newobj 0x0A0000C7  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::.ctor
  IL_0CBA: stloc.s 38
  IL_0CBC: ldloca.s 38
  IL_0CBE: ldloc.s 29
  IL_0CC0: ldstr 0x700038A2  // "Wave"
  IL_0CC5: call 0x0A0001E9  // System.Xml.Linq.XName::op_Implicit
  IL_0CCA: callvirt 0x0A0001EB  // System.Xml.Linq.XContainer::Elements
  IL_0CCF: call 0x2B0000A8  // System.Linq.Enumerable::Count
  IL_0CD4: call 0x2B000006  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_0CD9: ldloca.s 38
  IL_0CDB: ldstr 0x7002635C  // " 波  ·  "
  IL_0CE0: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_0CE5: ldloca.s 38
  IL_0CE7: ldloc.s 29
  IL_0CE9: ldstr 0x70004E0A  // "Unit"
  IL_0CEE: call 0x0A0001E9  // System.Xml.Linq.XName::op_Implicit
  IL_0CF3: callvirt 0x0A0002CA  // System.Xml.Linq.XContainer::Descendants
  IL_0CF8: call 0x2B0000A8  // System.Linq.Enumerable::Count
  IL_0CFD: call 0x2B000006  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_0D02: ldloca.s 38
  IL_0D04: ldstr 0x7002636C  // " 名敌人"
  IL_0D09: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_0D0E: ldloca.s 38
  IL_0D10: call 0x0A0000CE  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::ToStringAndClear
  IL_0D15: stloc.s 15
  IL_0D17: br IL_0E38
  IL_0D1C: ldstr 0x70004E46  // "  "
  IL_0D21: ldloc.s 29
  IL_0D23: ldstr 0x70002D8A  // "Card"
  IL_0D28: call 0x0A0001E9  // System.Xml.Linq.XName::op_Implicit
  IL_0D2D: callvirt 0x0A0001EB  // System.Xml.Linq.XContainer::Elements
  IL_0D32: ldsfld 0x040013BD  // <>c::<>9__6_3
  IL_0D37: dup
  IL_0D38: brtrue.s IL_0D51
  IL_0D3A: pop
  IL_0D3B: ldsfld 0x040013B7  // <>c::<>9
  IL_0D40: ldftn 0x06001337  // <>c::<Index>b__6_3
  IL_0D46: newobj 0x0A00030E  // ::.ctor
  IL_0D4B: dup
  IL_0D4C: stsfld 0x040013BD  // <>c::<>9__6_3
  IL_0D51: call 0x2B000097  // System.Linq.Enumerable::Select
  IL_0D56: call 0x0A0001EE  // System.String::Join
  IL_0D5B: stloc.s 15
  IL_0D5D: br IL_0E38
  IL_0D62: ldstr 0x70005787  // "体力 "
  IL_0D67: ldloc.s 29
  IL_0D69: ldstr 0x700038B6  // "EquipEffect"
  IL_0D6E: call 0x0A0001E9  // System.Xml.Linq.XName::op_Implicit
  IL_0D73: callvirt 0x0A0001EA  // System.Xml.Linq.XContainer::Element
  IL_0D78: dup
  IL_0D79: brtrue.s IL_0D7F
  IL_0D7B: pop
  IL_0D7C: ldnull
  IL_0D7D: br.s IL_0D9A
  IL_0D7F: ldstr 0x700032EA  // "HP"
  IL_0D84: call 0x0A0001E9  // System.Xml.Linq.XName::op_Implicit
  IL_0D89: call 0x0A0001EA  // System.Xml.Linq.XContainer::Element
  IL_0D8E: dup
  IL_0D8F: brtrue.s IL_0D95
  IL_0D91: pop
  IL_0D92: ldnull
  IL_0D93: br.s IL_0D9A
  IL_0D95: call 0x0A0002CE  // System.Xml.Linq.XElement::get_Value
  IL_0D9A: ldstr 0x7000578F  // "   混乱 "
  IL_0D9F: ldloc.s 29
  IL_0DA1: ldstr 0x700038B6  // "EquipEffect"
  IL_0DA6: call 0x0A0001E9  // System.Xml.Linq.XName::op_Implicit
  IL_0DAB: callvirt 0x0A0001EA  // System.Xml.Linq.XContainer::Element
  IL_0DB0: dup
  IL_0DB1: brtrue.s IL_0DB7
  IL_0DB3: pop
  IL_0DB4: ldnull
  IL_0DB5: br.s IL_0DD2
  IL_0DB7: ldstr 0x700032F0  // "Break"
  IL_0DBC: call 0x0A0001E9  // System.Xml.Linq.XName::op_Implicit
  IL_0DC1: call 0x0A0001EA  // System.Xml.Linq.XContainer::Element
  IL_0DC6: dup
  IL_0DC7: brtrue.s IL_0DCD
  IL_0DC9: pop
  IL_0DCA: ldnull
  IL_0DCB: br.s IL_0DD2
  IL_0DCD: call 0x0A0002CE  // System.Xml.Linq.XElement::get_Value
  IL_0DD2: call 0x0A0002D2  // System.String::Concat
  IL_0DD7: stloc.s 15
  IL_0DD9: br.s IL_0E38
  IL_0DDB: ldc.i4.3
  IL_0DDC: newarr 0x01000006  // System.String
  IL_0DE1: dup
  IL_0DE2: ldc.i4.0
  IL_0DE3: ldloc.s 32
  IL_0DE5: ldfld 0x0A000520  // ::Item2
  IL_0DEA: stelem.ref
  IL_0DEB: dup
  IL_0DEC: ldc.i4.1
  IL_0DED: ldloc.s 29
  IL_0DEF: ldstr 0x700020F7  // "Desc"
  IL_0DF4: call 0x0600132E  // RuinaModStudio.Services.GameCatalog::Value
  IL_0DF9: stelem.ref
  IL_0DFA: dup
  IL_0DFB: ldc.i4.2
  IL_0DFC: ldloc.s 29
  IL_0DFE: ldstr 0x70026376  // "AbilityDesc"
  IL_0E03: call 0x0600132E  // RuinaModStudio.Services.GameCatalog::Value
  IL_0E08: stelem.ref
  IL_0E09: ldsfld 0x040013BE  // <>c::<>9__6_4
  IL_0E0E: dup
  IL_0E0F: brtrue.s IL_0E28
  IL_0E11: pop
  IL_0E12: ldsfld 0x040013B7  // <>c::<>9
  IL_0E17: ldftn 0x06001338  // <>c::<Index>b__6_4
  IL_0E1D: newobj 0x0A0000B3  // ::.ctor
  IL_0E22: dup
  IL_0E23: stsfld 0x040013BE  // <>c::<>9__6_4
  IL_0E28: call 0x2B0000E3  // System.Linq.Enumerable::FirstOrDefault
  IL_0E2D: dup
  IL_0E2E: brtrue.s IL_0E36
  IL_0E30: pop
  IL_0E31: ldstr 0x700012C1  // ""
  IL_0E36: stloc.s 15
  IL_0E38: ldloc.s 15
  IL_0E3A: stloc.s 34
  IL_0E3C: ldloc.s 4
  IL_0E3E: ldloc.s 28
  IL_0E40: ldloc.s 30
  IL_0E42: ldloc.s 33
  IL_0E44: ldloc.s 34
  IL_0E46: ldloc.s 27
  IL_0E48: ldloc.s 29
  IL_0E4A: callvirt 0x0A00001C  // System.Object::ToString
  IL_0E4F: ldstr 0x700012C1  // ""
  IL_0E54: newobj 0x060012FA  // RuinaModStudio.Services.CatalogItem::.ctor
  IL_0E59: callvirt 0x0A000B38  // ::Add
  IL_0E5E: ldloca.s 26
  IL_0E60: call 0x0A000B99  // ::MoveNext
  IL_0E65: brtrue IL_0877
  IL_0E6A: leave.s IL_0E7A
  IL_0E6C: ldloca.s 26
  IL_0E6E: constrained. 0x1B00039D
  IL_0E74: callvirt 0x0A00005F  // System.IDisposable::Dispose
  IL_0E79: endfinally
  IL_0E7A: ldloc.s 4
  IL_0E7C: ldloc.2
  IL_0E7D: ldloc.3
  IL_0E7E: newobj 0x06001315  // RuinaModStudio.Services.CatalogResult::.ctor
  IL_0E83: ret
.eh.fat 2 156 149 305 12 0
.eh.fat 2 116 203 319 12 0
.eh.fat 0 106 227 333 14 16777335
.eh.fat 2 1865 129 1994 12 0
.eh.fat 2 2047 58 2105 12 0
.eh.fat 2 28 2107 2135 12 0
.eh.fat 2 2162 1530 3692 14 0
.end

.method 0x0600132D RuinaModStudio.Services.GameCatalog::Id
.header 0x3013 2 0x0
  IL_0000: ldarg.0
  IL_0001: ldstr 0x70003088  // "ID"
  IL_0006: call 0x0A0001E9  // System.Xml.Linq.XName::op_Implicit
  IL_000B: callvirt 0x0A000200  // System.Xml.Linq.XElement::Attribute
  IL_0010: call 0x0A000201  // System.Xml.Linq.XAttribute::op_Explicit
  IL_0015: dup
  IL_0016: brtrue.s IL_0050
  IL_0018: pop
  IL_0019: ldarg.0
  IL_001A: ldstr 0x700200CA  // "id"
  IL_001F: call 0x0A0001E9  // System.Xml.Linq.XName::op_Implicit
  IL_0024: callvirt 0x0A000200  // System.Xml.Linq.XElement::Attribute
  IL_0029: call 0x0A000201  // System.Xml.Linq.XAttribute::op_Explicit
  IL_002E: dup
  IL_002F: brtrue.s IL_0050
  IL_0031: pop
  IL_0032: ldarg.0
  IL_0033: ldstr 0x700039C6  // "BookID"
  IL_0038: call 0x0A0001E9  // System.Xml.Linq.XName::op_Implicit
  IL_003D: callvirt 0x0A000200  // System.Xml.Linq.XElement::Attribute
  IL_0042: call 0x0A000201  // System.Xml.Linq.XAttribute::op_Explicit
  IL_0047: dup
  IL_0048: brtrue.s IL_0050
  IL_004A: pop
  IL_004B: ldstr 0x700012C1  // ""
  IL_0050: callvirt 0x0A000108  // System.String::Trim
  IL_0055: ret
.end

.method 0x0600132E RuinaModStudio.Services.GameCatalog::Value
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: call 0x0A0001E9  // System.Xml.Linq.XName::op_Implicit
  IL_0007: callvirt 0x0A0001EA  // System.Xml.Linq.XContainer::Element
  IL_000C: dup
  IL_000D: brtrue.s IL_0013
  IL_000F: pop
  IL_0010: ldnull
  IL_0011: br.s IL_001D
  IL_0013: call 0x0A0002CE  // System.Xml.Linq.XElement::get_Value
  IL_0018: callvirt 0x0A000108  // System.String::Trim
  IL_001D: dup
  IL_001E: brtrue.s IL_0026
  IL_0020: pop
  IL_0021: ldstr 0x700012C1  // ""
  IL_0026: ret
.end

.method 0x0600132F RuinaModStudio.Services.GameCatalog::<ReadAssets>g__Big|3_0
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x040013BF  // <>c__DisplayClass3_0::reader
  IL_0006: callvirt 0x0A000B9A  // System.IO.BinaryReader::ReadUInt32
  IL_000B: call 0x0A000B9B  // System.Buffers.Binary.BinaryPrimitives::ReverseEndianness
  IL_0010: ret
.end

.method 0x06001330 <>c::.cctor
.header 0x2 8 0x0
  IL_0000: newobj 0x06001331  // <>c::.ctor
  IL_0005: stsfld 0x040013B7  // <>c::<>9
  IL_000A: ret
.end

.method 0x06001332 <>c::<Locate>b__2_0
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: callvirt 0x0A000B9C  // System.IO.DriveInfo::get_DriveType
  IL_0006: ldc.i4.3
  IL_0007: ceq
  IL_0009: ret
.end

.method 0x06001333 <>c::<ReadAssets>b__3_1
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: ldfld 0x0A000B9D  // ::Item1
  IL_0006: ret
.end

.method 0x0600133A <>c__DisplayClass5_0::<FromMod>b__0
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x040013C0  // <>c__DisplayClass5_0::root
  IL_0006: ldarg.1
  IL_0007: call 0x0A000353  // System.IO.Path::GetRelativePath
  IL_000C: ldarg.1
  IL_000D: call 0x0A00045B  // System.IO.File::ReadAllBytes
  IL_0012: newobj 0x0A000B9E  // ::.ctor
  IL_0017: ret
.end

.method 0x0600133B <ReadAssets>d__3::.ctor
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x0A000008  // System.Object::.ctor
  IL_0006: ldarg.0
  IL_0007: ldarg.1
  IL_0008: stfld 0x040013C1  // <ReadAssets>d__3::<>1__state
  IL_000D: ldarg.0
  IL_000E: call 0x0A0004E5  // System.Environment::get_CurrentManagedThreadId
  IL_0013: stfld 0x040013C3  // <ReadAssets>d__3::<>l__initialThreadId
  IL_0018: ret
.end

.method 0x0600133C <ReadAssets>d__3::System.IDisposable.Dispose
.header 0x301b 2 0x11000020
  IL_0000: ldarg.0
  IL_0001: ldfld 0x040013C1  // <ReadAssets>d__3::<>1__state
  IL_0006: stloc.0
  IL_0007: ldloc.0
  IL_0008: ldc.i4.s -5
  IL_000A: sub
  IL_000B: ldc.i4.2
  IL_000C: ble.un.s IL_0012
  IL_000E: ldloc.0
  IL_000F: ldc.i4.1
  IL_0010: bne.un.s IL_0044
  IL_0012: nop
  IL_0013: ldloc.0
  IL_0014: ldc.i4.s -5
  IL_0016: sub
  IL_0017: ldc.i4.1
  IL_0018: ble.un.s IL_0020
  IL_001A: ldloc.0
  IL_001B: ldc.i4.1
  IL_001C: beq.s IL_0020
  IL_001E: leave.s IL_0044
  IL_0020: nop
  IL_0021: ldloc.0
  IL_0022: ldc.i4.s -5
  IL_0024: beq.s IL_002C
  IL_0026: ldloc.0
  IL_0027: ldc.i4.1
  IL_0028: beq.s IL_002C
  IL_002A: leave.s IL_0044
  IL_002C: nop
  IL_002D: leave.s IL_0044
  IL_002F: ldarg.0
  IL_0030: call 0x06001340  // <ReadAssets>d__3::<>m__Finally3
  IL_0035: endfinally
  IL_0036: ldarg.0
  IL_0037: call 0x0600133F  // <ReadAssets>d__3::<>m__Finally2
  IL_003C: endfinally
  IL_003D: ldarg.0
  IL_003E: call 0x0600133E  // <ReadAssets>d__3::<>m__Finally1
  IL_0043: endfinally
  IL_0044: ldarg.0
  IL_0045: ldflda 0x040013CE  // <ReadAssets>d__3::<>8__1
  IL_004A: initobj 0x02000385  // <>c__DisplayClass3_0
  IL_0050: ldarg.0
  IL_0051: ldnull
  IL_0052: stfld 0x040013D1  // <ReadAssets>d__3::<file>5__2
  IL_0057: ldarg.0
  IL_0058: ldnull
  IL_0059: stfld 0x040013D2  // <ReadAssets>d__3::<>7__wrap2
  IL_005E: ldarg.0
  IL_005F: ldc.i4.s -2
  IL_0061: stfld 0x040013C1  // <ReadAssets>d__3::<>1__state
  IL_0066: ret
.eh.small 2 45 2 47 7 0
.eh.small 2 33 21 54 7 0
.eh.small 2 19 42 61 7 0
.end

.method 0x0600133D <ReadAssets>d__3::MoveNext
.header 0x301b 8 0x110004d5
  IL_0000: ldarg.0
  IL_0001: ldfld 0x040013C1  // <ReadAssets>d__3::<>1__state
  IL_0006: stloc.1
  IL_0007: ldloc.1
  IL_0008: brfalse.s IL_0018
  IL_000A: ldloc.1
  IL_000B: ldc.i4.1
  IL_000C: beq IL_0791
  IL_0011: ldc.i4.0
  IL_0012: stloc.0
  IL_0013: leave IL_07CD
  IL_0018: ldarg.0
  IL_0019: ldc.i4.m1
  IL_001A: stfld 0x040013C1  // <ReadAssets>d__3::<>1__state
  IL_001F: ldarg.0
  IL_0020: ldarg.0
  IL_0021: ldfld 0x040013C4  // <ReadAssets>d__3::path
  IL_0026: ldc.i4.3
  IL_0027: ldc.i4.1
  IL_0028: ldc.i4.7
  IL_0029: newobj 0x0A0008EB  // System.IO.FileStream::.ctor
  IL_002E: stfld 0x040013D1  // <ReadAssets>d__3::<file>5__2
  IL_0033: ldarg.0
  IL_0034: ldc.i4.s -3
  IL_0036: stfld 0x040013C1  // <ReadAssets>d__3::<>1__state
  IL_003B: ldarg.0
  IL_003C: ldflda 0x040013CE  // <ReadAssets>d__3::<>8__1
  IL_0041: ldarg.0
  IL_0042: ldfld 0x040013D1  // <ReadAssets>d__3::<file>5__2
  IL_0047: newobj 0x0A000B9F  // System.IO.BinaryReader::.ctor
  IL_004C: stfld 0x040013BF  // <>c__DisplayClass3_0::reader
  IL_0051: ldarg.0
  IL_0052: ldc.i4.s -4
  IL_0054: stfld 0x040013C1  // <ReadAssets>d__3::<>1__state
  IL_0059: ldarg.0
  IL_005A: ldflda 0x040013CE  // <ReadAssets>d__3::<>8__1
  IL_005F: call 0x0600132F  // RuinaModStudio.Services.GameCatalog::<ReadAssets>g__Big|3_0
  IL_0064: stloc.2
  IL_0065: ldarg.0
  IL_0066: ldflda 0x040013CE  // <ReadAssets>d__3::<>8__1
  IL_006B: call 0x0600132F  // RuinaModStudio.Services.GameCatalog::<ReadAssets>g__Big|3_0
  IL_0070: stloc.3
  IL_0071: ldarg.0
  IL_0072: ldflda 0x040013CE  // <ReadAssets>d__3::<>8__1
  IL_0077: call 0x0600132F  // RuinaModStudio.Services.GameCatalog::<ReadAssets>g__Big|3_0
  IL_007C: stloc.s 4
  IL_007E: ldarg.0
  IL_007F: ldflda 0x040013CE  // <ReadAssets>d__3::<>8__1
  IL_0084: call 0x0600132F  // RuinaModStudio.Services.GameCatalog::<ReadAssets>g__Big|3_0
  IL_0089: stloc.s 5
  IL_008B: ldloc.3
  IL_008C: conv.u8
  IL_008D: ldarg.0
  IL_008E: ldfld 0x040013D1  // <ReadAssets>d__3::<file>5__2
  IL_0093: callvirt 0x0A0008F7  // System.IO.Stream::get_Length
  IL_0098: bne.un.s IL_00BC
  IL_009A: ldloc.s 4
  IL_009C: ldc.i4.s 21
  IL_009E: bne.un.s IL_00BC
  IL_00A0: ldloc.s 5
  IL_00A2: ldloc.3
  IL_00A3: bge.un.s IL_00BC
  IL_00A5: ldloc.2
  IL_00A6: ldloc.s 5
  IL_00A8: bgt.un.s IL_00BC
  IL_00AA: ldarg.0
  IL_00AB: ldflda 0x040013CE  // <ReadAssets>d__3::<>8__1
  IL_00B0: ldfld 0x040013BF  // <>c__DisplayClass3_0::reader
  IL_00B5: callvirt 0x0A000B9A  // System.IO.BinaryReader::ReadUInt32
  IL_00BA: brfalse.s IL_00E2
  IL_00BC: ldstr 0x7002638E  // "不支持此游戏资源格式，当前读取器支持本机 Windows 版 v21 资源表。"
  IL_00C1: newobj 0x0A0001F7  // System.IO.InvalidDataException::.ctor
  IL_00C6: throw
  IL_00C7: ldarg.0
  IL_00C8: ldfld 0x040013D1  // <ReadAssets>d__3::<file>5__2
  IL_00CD: callvirt 0x0A000BA0  // System.IO.Stream::get_Position
  IL_00D2: ldc.i4.s 100
  IL_00D4: conv.i8
  IL_00D5: ble.s IL_00E2
  IL_00D7: ldstr 0x700263DE  // "资源版本信息异常。"
  IL_00DC: newobj 0x0A0001F7  // System.IO.InvalidDataException::.ctor
  IL_00E1: throw
  IL_00E2: ldarg.0
  IL_00E3: ldflda 0x040013CE  // <ReadAssets>d__3::<>8__1
  IL_00E8: ldfld 0x040013BF  // <>c__DisplayClass3_0::reader
  IL_00ED: callvirt 0x0A000BA1  // System.IO.BinaryReader::ReadByte
  IL_00F2: brtrue.s IL_00C7
  IL_00F4: ldarg.0
  IL_00F5: ldflda 0x040013CE  // <ReadAssets>d__3::<>8__1
  IL_00FA: ldfld 0x040013BF  // <>c__DisplayClass3_0::reader
  IL_00FF: callvirt 0x0A000B9A  // System.IO.BinaryReader::ReadUInt32
  IL_0104: pop
  IL_0105: ldarg.0
  IL_0106: ldflda 0x040013CE  // <ReadAssets>d__3::<>8__1
  IL_010B: ldfld 0x040013BF  // <>c__DisplayClass3_0::reader
  IL_0110: callvirt 0x0A000BA2  // System.IO.BinaryReader::ReadBoolean
  IL_0115: brfalse.s IL_0122
  IL_0117: ldstr 0x700263F2  // "暂不支持附带类型树的游戏资源。"
  IL_011C: newobj 0x0A0001F7  // System.IO.InvalidDataException::.ctor
  IL_0121: throw
  IL_0122: ldarg.0
  IL_0123: ldflda 0x040013CE  // <ReadAssets>d__3::<>8__1
  IL_0128: ldfld 0x040013BF  // <>c__DisplayClass3_0::reader
  IL_012D: callvirt 0x0A000BA3  // System.IO.BinaryReader::ReadInt32
  IL_0132: stloc.s 6
  IL_0134: ldloc.s 6
  IL_0136: ldc.i4.1
  IL_0137: blt.s IL_0142
  IL_0139: ldloc.s 6
  IL_013B: ldc.i4 16384
  IL_0140: ble.s IL_0147
  IL_0142: ldc.i4.1
  IL_0143: stloc.s 10
  IL_0145: br.s IL_014A
  IL_0147: ldc.i4.0
  IL_0148: stloc.s 10
  IL_014A: ldloc.s 10
  IL_014C: brfalse.s IL_0159
  IL_014E: ldstr 0x70026412  // "类型表长度异常。"
  IL_0153: newobj 0x0A0001F7  // System.IO.InvalidDataException::.ctor
  IL_0158: throw
  IL_0159: ldloc.s 6
  IL_015B: newarr 0x01000071  // System.Int32
  IL_0160: stloc.s 7
  IL_0162: ldc.i4.0
  IL_0163: stloc.s 11
  IL_0165: br.s IL_01A4
  IL_0167: ldloc.s 7
  IL_0169: ldloc.s 11
  IL_016B: ldarg.0
  IL_016C: ldflda 0x040013CE  // <ReadAssets>d__3::<>8__1
  IL_0171: ldfld 0x040013BF  // <>c__DisplayClass3_0::reader
  IL_0176: callvirt 0x0A000BA3  // System.IO.BinaryReader::ReadInt32
  IL_017B: stelem.i4
  IL_017C: ldarg.0
  IL_017D: ldfld 0x040013D1  // <ReadAssets>d__3::<file>5__2
  IL_0182: dup
  IL_0183: callvirt 0x0A000BA0  // System.IO.Stream::get_Position
  IL_0188: ldloc.s 7
  IL_018A: ldloc.s 11
  IL_018C: ldelem.i4
  IL_018D: ldc.i4.s 114
  IL_018F: beq.s IL_0195
  IL_0191: ldc.i4.s 19
  IL_0193: br.s IL_0197
  IL_0195: ldc.i4.s 35
  IL_0197: conv.i8
  IL_0198: add
  IL_0199: callvirt 0x0A000905  // System.IO.Stream::set_Position
  IL_019E: ldloc.s 11
  IL_01A0: ldc.i4.1
  IL_01A1: add
  IL_01A2: stloc.s 11
  IL_01A4: ldloc.s 11
  IL_01A6: ldloc.s 7
  IL_01A8: ldlen
  IL_01A9: conv.i4
  IL_01AA: blt.s IL_0167
  IL_01AC: ldarg.0
  IL_01AD: ldflda 0x040013CE  // <ReadAssets>d__3::<>8__1
  IL_01B2: ldfld 0x040013BF  // <>c__DisplayClass3_0::reader
  IL_01B7: callvirt 0x0A000BA3  // System.IO.BinaryReader::ReadInt32
  IL_01BC: stloc.s 8
  IL_01BE: ldloc.s 8
  IL_01C0: ldc.i4.0
  IL_01C1: blt.s IL_01CC
  IL_01C3: ldloc.s 8
  IL_01C5: ldc.i4 1000000
  IL_01CA: ble.s IL_01D1
  IL_01CC: ldc.i4.1
  IL_01CD: stloc.s 10
  IL_01CF: br.s IL_01D4
  IL_01D1: ldc.i4.0
  IL_01D2: stloc.s 10
  IL_01D4: ldloc.s 10
  IL_01D6: brtrue.s IL_01F0
  IL_01D8: ldarg.0
  IL_01D9: ldfld 0x040013D1  // <ReadAssets>d__3::<file>5__2
  IL_01DE: callvirt 0x0A000BA0  // System.IO.Stream::get_Position
  IL_01E3: ldloc.s 8
  IL_01E5: conv.i8
  IL_01E6: ldc.i4.s 20
  IL_01E8: conv.i8
  IL_01E9: mul
  IL_01EA: add
  IL_01EB: ldloc.s 5
  IL_01ED: conv.u8
  IL_01EE: ble.s IL_01FB
  IL_01F0: ldstr 0x70026424  // "资源记录表越界。"
  IL_01F5: newobj 0x0A0001F7  // System.IO.InvalidDataException::.ctor
  IL_01FA: throw
  IL_01FB: newobj 0x0A000BA4  // ::.ctor
  IL_0200: stloc.s 9
  IL_0202: ldc.i4.0
  IL_0203: stloc.s 12
  IL_0205: br IL_0351
  IL_020A: ldloc.s 12
  IL_020C: ldc.i4 1023
  IL_0211: and
  IL_0212: brtrue.s IL_0236
  IL_0214: ldarg.0
  IL_0215: ldflda 0x040013C6  // <ReadAssets>d__3::token
  IL_021A: call 0x0A000779  // System.Threading.CancellationToken::ThrowIfCancellationRequested
  IL_021F: ldarg.0
  IL_0220: ldfld 0x040013C8  // <ReadAssets>d__3::resume
  IL_0225: dup
  IL_0226: brtrue.s IL_022B
  IL_0228: pop
  IL_0229: br.s IL_0236
  IL_022B: ldarg.0
  IL_022C: ldfld 0x040013C6  // <ReadAssets>d__3::token
  IL_0231: call 0x0A000B28  // System.Threading.ManualResetEventSlim::Wait
  IL_0236: ldarg.0
  IL_0237: ldfld 0x040013D1  // <ReadAssets>d__3::<file>5__2
  IL_023C: ldarg.0
  IL_023D: ldfld 0x040013D1  // <ReadAssets>d__3::<file>5__2
  IL_0242: callvirt 0x0A000BA0  // System.IO.Stream::get_Position
  IL_0247: ldc.i4.3
  IL_0248: conv.i8
  IL_0249: add
  IL_024A: ldc.i4.s -4
  IL_024C: conv.i8
  IL_024D: and
  IL_024E: callvirt 0x0A000905  // System.IO.Stream::set_Position
  IL_0253: ldarg.0
  IL_0254: ldflda 0x040013CE  // <ReadAssets>d__3::<>8__1
  IL_0259: ldfld 0x040013BF  // <>c__DisplayClass3_0::reader
  IL_025E: callvirt 0x0A000BA5  // System.IO.BinaryReader::ReadInt64
  IL_0263: stloc.s 13
  IL_0265: ldloc.s 5
  IL_0267: conv.u8
  IL_0268: ldarg.0
  IL_0269: ldflda 0x040013CE  // <ReadAssets>d__3::<>8__1
  IL_026E: ldfld 0x040013BF  // <>c__DisplayClass3_0::reader
  IL_0273: callvirt 0x0A000B9A  // System.IO.BinaryReader::ReadUInt32
  IL_0278: conv.u8
  IL_0279: add
  IL_027A: stloc.s 14
  IL_027C: ldarg.0
  IL_027D: ldflda 0x040013CE  // <ReadAssets>d__3::<>8__1
  IL_0282: ldfld 0x040013BF  // <>c__DisplayClass3_0::reader
  IL_0287: callvirt 0x0A000B9A  // System.IO.BinaryReader::ReadUInt32
  IL_028C: stloc.s 15
  IL_028E: ldarg.0
  IL_028F: ldflda 0x040013CE  // <ReadAssets>d__3::<>8__1
  IL_0294: ldfld 0x040013BF  // <>c__DisplayClass3_0::reader
  IL_0299: callvirt 0x0A000BA3  // System.IO.BinaryReader::ReadInt32
  IL_029E: stloc.s 16
  IL_02A0: ldloc.s 16
  IL_02A2: conv.u8
  IL_02A3: ldloc.s 7
  IL_02A5: ldlen
  IL_02A6: conv.i4
  IL_02A7: conv.i8
  IL_02A8: bge.s IL_02B4
  IL_02AA: ldloc.s 14
  IL_02AC: ldloc.s 15
  IL_02AE: conv.u8
  IL_02AF: add
  IL_02B0: ldloc.3
  IL_02B1: conv.u8
  IL_02B2: ble.s IL_02BF
  IL_02B4: ldstr 0x70026436  // "资源索引无效。"
  IL_02B9: newobj 0x0A0001F7  // System.IO.InvalidDataException::.ctor
  IL_02BE: throw
  IL_02BF: ldarg.0
  IL_02C0: ldfld 0x040013CA  // <ReadAssets>d__3::includeText
  IL_02C5: brfalse.s IL_02E3
  IL_02C7: ldloc.s 7
  IL_02C9: ldloc.s 16
  IL_02CB: ldelem.i4
  IL_02CC: ldc.i4.s 49
  IL_02CE: bne.un.s IL_02E3
  IL_02D0: ldloc.s 15
  IL_02D2: ldc.i4.8
  IL_02D3: ble.un.s IL_02E0
  IL_02D5: ldloc.s 15
  IL_02D7: ldc.i4 16777216
  IL_02DC: clt.un
  IL_02DE: br.s IL_02E4
  IL_02E0: ldc.i4.0
  IL_02E1: br.s IL_02E4
  IL_02E3: ldc.i4.0
  IL_02E4: stloc.s 10
  IL_02E6: ldloc.s 10
  IL_02E8: brtrue.s IL_0330
  IL_02EA: ldarg.0
  IL_02EB: ldfld 0x040013CC  // <ReadAssets>d__3::includeMedia
  IL_02F0: stloc.s 17
  IL_02F2: ldloc.s 17
  IL_02F4: brfalse.s IL_031E
  IL_02F6: ldloc.s 7
  IL_02F8: ldloc.s 16
  IL_02FA: ldelem.i4
  IL_02FB: stloc.s 18
  IL_02FD: ldloc.s 18
  IL_02FF: ldc.i4.s 28
  IL_0301: beq.s IL_0312
  IL_0303: ldloc.s 18
  IL_0305: ldc.i4.s 83
  IL_0307: beq.s IL_0312
  IL_0309: ldloc.s 18
  IL_030B: ldc.i4 213
  IL_0310: bne.un.s IL_0317
  IL_0312: ldc.i4.1
  IL_0313: stloc.s 19
  IL_0315: br.s IL_031A
  IL_0317: ldc.i4.0
  IL_0318: stloc.s 19
  IL_031A: ldloc.s 19
  IL_031C: stloc.s 17
  IL_031E: ldloc.s 17
  IL_0320: brfalse.s IL_032D
  IL_0322: ldloc.s 15
  IL_0324: ldc.i4.s 20
  IL_0326: clt.un
  IL_0328: ldc.i4.0
  IL_0329: ceq
  IL_032B: br.s IL_032E
  IL_032D: ldc.i4.0
  IL_032E: stloc.s 10
  IL_0330: ldloc.s 10
  IL_0332: brfalse.s IL_034B
  IL_0334: ldloc.s 9
  IL_0336: ldloc.s 14
  IL_0338: ldloc.s 15
  IL_033A: ldloc.s 7
  IL_033C: ldloc.s 16
  IL_033E: ldelem.i4
  IL_033F: ldloc.s 13
  IL_0341: newobj 0x0A000BA6  // ::.ctor
  IL_0346: callvirt 0x0A000BA7  // ::Add
  IL_034B: ldloc.s 12
  IL_034D: ldc.i4.1
  IL_034E: add
  IL_034F: stloc.s 12
  IL_0351: ldloc.s 12
  IL_0353: ldloc.s 8
  IL_0355: blt IL_020A
  IL_035A: ldarg.0
  IL_035B: ldloc.s 9
  IL_035D: ldsfld 0x040013B9  // <>c::<>9__3_1
  IL_0362: dup
  IL_0363: brtrue.s IL_037C
  IL_0365: pop
  IL_0366: ldsfld 0x040013B7  // <>c::<>9
  IL_036B: ldftn 0x06001333  // <>c::<ReadAssets>b__3_1
  IL_0371: newobj 0x0A000BA8  // ::.ctor
  IL_0376: dup
  IL_0377: stsfld 0x040013B9  // <>c::<>9__3_1
  IL_037C: call 0x2B0005B4  // System.Linq.Enumerable::OrderBy
  IL_0381: callvirt 0x0A000BA9  // ::GetEnumerator
  IL_0386: stfld 0x040013D2  // <ReadAssets>d__3::<>7__wrap2
  IL_038B: ldarg.0
  IL_038C: ldc.i4.s -5
  IL_038E: stfld 0x040013C1  // <ReadAssets>d__3::<>1__state
  IL_0393: br IL_0799
  IL_0398: ldarg.0
  IL_0399: ldfld 0x040013D2  // <ReadAssets>d__3::<>7__wrap2
  IL_039E: callvirt 0x0A000BAA  // ::get_Current
  IL_03A3: dup
  IL_03A4: ldfld 0x0A000B9D  // ::Item1
  IL_03A9: stloc.s 20
  IL_03AB: dup
  IL_03AC: ldfld 0x0A000BAB  // ::Item2
  IL_03B1: stloc.s 21
  IL_03B3: dup
  IL_03B4: ldfld 0x0A000BAC  // ::Item3
  IL_03B9: stloc.s 22
  IL_03BB: ldfld 0x0A000BAD  // ::Item4
  IL_03C0: stloc.s 23
  IL_03C2: ldarg.0
  IL_03C3: ldflda 0x040013C6  // <ReadAssets>d__3::token
  IL_03C8: call 0x0A000779  // System.Threading.CancellationToken::ThrowIfCancellationRequested
  IL_03CD: ldarg.0
  IL_03CE: ldfld 0x040013C8  // <ReadAssets>d__3::resume
  IL_03D3: dup
  IL_03D4: brtrue.s IL_03D9
  IL_03D6: pop
  IL_03D7: br.s IL_03E4
  IL_03D9: ldarg.0
  IL_03DA: ldfld 0x040013C6  // <ReadAssets>d__3::token
  IL_03DF: call 0x0A000B28  // System.Threading.ManualResetEventSlim::Wait
  IL_03E4: ldarg.0
  IL_03E5: ldfld 0x040013D1  // <ReadAssets>d__3::<file>5__2
  IL_03EA: ldloc.s 20
  IL_03EC: callvirt 0x0A000905  // System.IO.Stream::set_Position
  IL_03F1: ldarg.0
  IL_03F2: ldflda 0x040013CE  // <ReadAssets>d__3::<>8__1
  IL_03F7: ldfld 0x040013BF  // <>c__DisplayClass3_0::reader
  IL_03FC: callvirt 0x0A000BA3  // System.IO.BinaryReader::ReadInt32
  IL_0401: stloc.s 24
  IL_0403: ldloc.s 24
  IL_0405: ldc.i4.1
  IL_0406: blt.s IL_0411
  IL_0408: ldloc.s 24
  IL_040A: ldc.i4 512
  IL_040F: ble.s IL_0416
  IL_0411: ldc.i4.1
  IL_0412: stloc.s 10
  IL_0414: br.s IL_0419
  IL_0416: ldc.i4.0
  IL_0417: stloc.s 10
  IL_0419: ldloc.s 10
  IL_041B: brtrue IL_0799
  IL_0420: ldloc.s 24
  IL_0422: ldc.i4.8
  IL_0423: add
  IL_0424: conv.i8
  IL_0425: ldloc.s 21
  IL_0427: conv.u8
  IL_0428: bgt IL_0799
  IL_042D: call 0x0A000640  // System.Text.Encoding::get_UTF8
  IL_0432: ldarg.0
  IL_0433: ldflda 0x040013CE  // <ReadAssets>d__3::<>8__1
  IL_0438: ldfld 0x040013BF  // <>c__DisplayClass3_0::reader
  IL_043D: ldloc.s 24
  IL_043F: callvirt 0x0A000BAE  // System.IO.BinaryReader::ReadBytes
  IL_0444: callvirt 0x0A000A0B  // System.Text.Encoding::GetString
  IL_0449: stloc.s 25
  IL_044B: ldarg.0
  IL_044C: ldfld 0x040013D1  // <ReadAssets>d__3::<file>5__2
  IL_0451: ldarg.0
  IL_0452: ldfld 0x040013D1  // <ReadAssets>d__3::<file>5__2
  IL_0457: callvirt 0x0A000BA0  // System.IO.Stream::get_Position
  IL_045C: ldc.i4.3
  IL_045D: conv.i8
  IL_045E: add
  IL_045F: ldc.i4.s -4
  IL_0461: conv.i8
  IL_0462: and
  IL_0463: callvirt 0x0A000905  // System.IO.Stream::set_Position
  IL_0468: ldloc.s 22
  IL_046A: ldc.i4.s 49
  IL_046C: beq IL_06C8
  IL_0471: ldarg.0
  IL_0472: ldfld 0x040013D1  // <ReadAssets>d__3::<file>5__2
  IL_0477: callvirt 0x0A000BA0  // System.IO.Stream::get_Position
  IL_047C: ldloc.s 22
  IL_047E: ldc.i4.s 83
  IL_0480: beq.s IL_0486
  IL_0482: ldc.i4.s 16
  IL_0484: br.s IL_0488
  IL_0486: ldc.i4.s 20
  IL_0488: conv.i8
  IL_0489: add
  IL_048A: ldloc.s 20
  IL_048C: ldloc.s 21
  IL_048E: conv.u8
  IL_048F: add
  IL_0490: bgt IL_0799
  IL_0495: ldloc.s 22
  IL_0497: ldc.i4.s 83
  IL_0499: bne.un IL_0590
  IL_049E: ldarg.0
  IL_049F: ldflda 0x040013CE  // <ReadAssets>d__3::<>8__1
  IL_04A4: ldfld 0x040013BF  // <>c__DisplayClass3_0::reader
  IL_04A9: callvirt 0x0A000BA3  // System.IO.BinaryReader::ReadInt32
  IL_04AE: pop
  IL_04AF: ldarg.0
  IL_04B0: ldflda 0x040013CE  // <ReadAssets>d__3::<>8__1
  IL_04B5: ldfld 0x040013BF  // <>c__DisplayClass3_0::reader
  IL_04BA: callvirt 0x0A000BA3  // System.IO.BinaryReader::ReadInt32
  IL_04BF: stloc.s 29
  IL_04C1: ldarg.0
  IL_04C2: ldflda 0x040013CE  // <ReadAssets>d__3::<>8__1
  IL_04C7: ldfld 0x040013BF  // <>c__DisplayClass3_0::reader
  IL_04CC: callvirt 0x0A000BA3  // System.IO.BinaryReader::ReadInt32
  IL_04D1: stloc.s 30
  IL_04D3: ldarg.0
  IL_04D4: ldflda 0x040013CE  // <ReadAssets>d__3::<>8__1
  IL_04D9: ldfld 0x040013BF  // <>c__DisplayClass3_0::reader
  IL_04DE: callvirt 0x0A000BA3  // System.IO.BinaryReader::ReadInt32
  IL_04E3: pop
  IL_04E4: ldarg.0
  IL_04E5: ldflda 0x040013CE  // <ReadAssets>d__3::<>8__1
  IL_04EA: ldfld 0x040013BF  // <>c__DisplayClass3_0::reader
  IL_04EF: callvirt 0x0A000BAF  // System.IO.BinaryReader::ReadSingle
  IL_04F4: stloc.s 31
  IL_04F6: ldstr 0x70003822  // "原版音频"
  IL_04FB: stloc.s 27
  IL_04FD: ldloc.s 29
  IL_04FF: ldc.i4.0
  IL_0500: ble.s IL_0528
  IL_0502: ldloc.s 29
  IL_0504: ldc.i4.s 32
  IL_0506: bgt.s IL_0528
  IL_0508: ldloc.s 30
  IL_050A: ldc.i4.0
  IL_050B: ble.s IL_0528
  IL_050D: ldloc.s 30
  IL_050F: ldc.i4 768000
  IL_0514: bgt.s IL_0528
  IL_0516: ldloc.s 31
  IL_0518: ldc.r4 0x0.0p+0
  IL_051D: blt.un.s IL_0528
  IL_051F: ldloc.s 31
  IL_0521: ldc.r4 0x1.5180000000000p+16
  IL_0526: blt.s IL_052F
  IL_0528: ldstr 0x70026446  // "音频头信息不完整"
  IL_052D: br.s IL_0589
  IL_052F: ldc.i4.s 22
  IL_0531: ldc.i4.3
  IL_0532: newobj 0x0A0000C7  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::.ctor
  IL_0537: stloc.s 32
  IL_0539: ldloca.s 32
  IL_053B: ldloc.s 31
  IL_053D: ldstr 0x70026458  // "0.00"
  IL_0542: call 0x2B0005B5  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_0547: ldloca.s 32
  IL_0549: ldstr 0x70026462  // " 秒   ·   "
  IL_054E: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_0553: ldloca.s 32
  IL_0555: ldloc.s 29
  IL_0557: call 0x2B000006  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_055C: ldloca.s 32
  IL_055E: ldstr 0x70026476  // " 声道   ·   "
  IL_0563: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_0568: ldloca.s 32
  IL_056A: ldloc.s 30
  IL_056C: ldstr 0x70003756  // "N0"
  IL_0571: call 0x2B000095  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_0576: ldloca.s 32
  IL_0578: ldstr 0x7000E653  // " Hz"
  IL_057D: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_0582: ldloca.s 32
  IL_0584: call 0x0A0000CE  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::ToStringAndClear
  IL_0589: stloc.s 28
  IL_058B: br IL_0691
  IL_0590: ldarg.0
  IL_0591: ldfld 0x040013D1  // <ReadAssets>d__3::<file>5__2
  IL_0596: dup
  IL_0597: callvirt 0x0A000BA0  // System.IO.Stream::get_Position
  IL_059C: ldc.i4.8
  IL_059D: conv.i8
  IL_059E: add
  IL_059F: callvirt 0x0A000905  // System.IO.Stream::set_Position
  IL_05A4: ldloc.s 22
  IL_05A6: ldc.i4.s 28
  IL_05A8: beq.s IL_05BD
  IL_05AA: ldarg.0
  IL_05AB: ldflda 0x040013CE  // <ReadAssets>d__3::<>8__1
  IL_05B0: ldfld 0x040013BF  // <>c__DisplayClass3_0::reader
  IL_05B5: callvirt 0x0A000BAF  // System.IO.BinaryReader::ReadSingle
  IL_05BA: conv.r8
  IL_05BB: br.s IL_05CE
  IL_05BD: ldarg.0
  IL_05BE: ldflda 0x040013CE  // <ReadAssets>d__3::<>8__1
  IL_05C3: ldfld 0x040013BF  // <>c__DisplayClass3_0::reader
  IL_05C8: callvirt 0x0A000BA3  // System.IO.BinaryReader::ReadInt32
  IL_05CD: conv.r8
  IL_05CE: stloc.s 33
  IL_05D0: ldloc.s 22
  IL_05D2: ldc.i4.s 28
  IL_05D4: beq.s IL_05E9
  IL_05D6: ldarg.0
  IL_05D7: ldflda 0x040013CE  // <ReadAssets>d__3::<>8__1
  IL_05DC: ldfld 0x040013BF  // <>c__DisplayClass3_0::reader
  IL_05E1: callvirt 0x0A000BAF  // System.IO.BinaryReader::ReadSingle
  IL_05E6: conv.r8
  IL_05E7: br.s IL_05FA
  IL_05E9: ldarg.0
  IL_05EA: ldflda 0x040013CE  // <ReadAssets>d__3::<>8__1
  IL_05EF: ldfld 0x040013BF  // <>c__DisplayClass3_0::reader
  IL_05F4: callvirt 0x0A000BA3  // System.IO.BinaryReader::ReadInt32
  IL_05F9: conv.r8
  IL_05FA: stloc.s 34
  IL_05FC: ldloc.s 22
  IL_05FE: ldc.i4.s 28
  IL_0600: beq.s IL_0609
  IL_0602: ldstr 0x70003836  // "原版精灵"
  IL_0607: br.s IL_060E
  IL_0609: ldstr 0x7000382C  // "原版贴图"
  IL_060E: stloc.s 27
  IL_0610: ldloc.s 33
  IL_0612: ldc.r8 0x0.0p+0
  IL_061B: ble.un.s IL_0644
  IL_061D: ldloc.s 33
  IL_061F: ldc.r8 0x1.0000000000000p+16
  IL_0628: bgt.un.s IL_0644
  IL_062A: ldloc.s 34
  IL_062C: ldc.r8 0x0.0p+0
  IL_0635: ble.un.s IL_0644
  IL_0637: ldloc.s 34
  IL_0639: ldc.r8 0x1.0000000000000p+16
  IL_0642: ble.s IL_064B
  IL_0644: ldstr 0x7002648C  // "尺寸信息不完整"
  IL_0649: br.s IL_068F
  IL_064B: ldc.i4.6
  IL_064C: ldc.i4.2
  IL_064D: newobj 0x0A0000C7  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::.ctor
  IL_0652: stloc.s 35
  IL_0654: ldloca.s 35
  IL_0656: ldloc.s 33
  IL_0658: ldstr 0x7002649C  // "0.##"
  IL_065D: call 0x2B000155  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_0662: ldloca.s 35
  IL_0664: ldstr 0x7000E64B  // " × "
  IL_0669: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_066E: ldloca.s 35
  IL_0670: ldloc.s 34
  IL_0672: ldstr 0x7002649C  // "0.##"
  IL_0677: call 0x2B000155  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_067C: ldloca.s 35
  IL_067E: ldstr 0x700264A6  // " 像素"
  IL_0683: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_0688: ldloca.s 35
  IL_068A: call 0x0A0000CE  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::ToStringAndClear
  IL_068F: stloc.s 28
  IL_0691: ldarg.0
  IL_0692: ldfld 0x040013CF  // <ReadAssets>d__3::media
  IL_0697: ldloc.s 27
  IL_0699: ldloca.s 23
  IL_069B: call 0x0A000BB0  // System.Int64::ToString
  IL_06A0: ldloc.s 25
  IL_06A2: ldloc.s 28
  IL_06A4: ldarg.0
  IL_06A5: ldfld 0x040013C4  // <ReadAssets>d__3::path
  IL_06AA: call 0x0A0000E0  // System.IO.Path::GetFileName
  IL_06AF: ldstr 0x700037B0  // "<Asset/>"
  IL_06B4: ldstr 0x700012C1  // ""
  IL_06B9: newobj 0x060012FA  // RuinaModStudio.Services.CatalogItem::.ctor
  IL_06BE: callvirt 0x0A000B38  // ::Add
  IL_06C3: br IL_0799
  IL_06C8: ldloc.s 25
  IL_06CA: ldstr 0x700264AE  // "COPYING"
  IL_06CF: call 0x0A000062  // System.String::op_Equality
  IL_06D4: brtrue.s IL_0700
  IL_06D6: ldloc.s 25
  IL_06D8: ldstr 0x700264BE  // "LICENSE"
  IL_06DD: call 0x0A000062  // System.String::op_Equality
  IL_06E2: brtrue.s IL_0700
  IL_06E4: ldloc.s 25
  IL_06E6: ldstr 0x700264CE  // "LineBreaking Leading Characters"
  IL_06EB: call 0x0A000062  // System.String::op_Equality
  IL_06F0: brtrue.s IL_0700
  IL_06F2: ldloc.s 25
  IL_06F4: ldstr 0x7002650E  // "LineBreaking Following Characters"
  IL_06F9: call 0x0A000062  // System.String::op_Equality
  IL_06FE: brfalse.s IL_0705
  IL_0700: ldc.i4.1
  IL_0701: stloc.s 10
  IL_0703: br.s IL_0708
  IL_0705: ldc.i4.0
  IL_0706: stloc.s 10
  IL_0708: ldloc.s 10
  IL_070A: brtrue IL_0799
  IL_070F: ldloc.s 25
  IL_0711: ldstr 0x70026552  // "EN_"
  IL_0716: callvirt 0x0A00047A  // System.String::StartsWith
  IL_071B: brtrue.s IL_0799
  IL_071D: ldloc.s 25
  IL_071F: ldstr 0x7002655A  // "JP_"
  IL_0724: callvirt 0x0A00047A  // System.String::StartsWith
  IL_0729: brtrue.s IL_0799
  IL_072B: ldloc.s 25
  IL_072D: ldstr 0x70026562  // "KR_"
  IL_0732: callvirt 0x0A00047A  // System.String::StartsWith
  IL_0737: brtrue.s IL_0799
  IL_0739: ldarg.0
  IL_073A: ldflda 0x040013CE  // <ReadAssets>d__3::<>8__1
  IL_073F: ldfld 0x040013BF  // <>c__DisplayClass3_0::reader
  IL_0744: callvirt 0x0A000BA3  // System.IO.BinaryReader::ReadInt32
  IL_0749: stloc.s 26
  IL_074B: ldloc.s 26
  IL_074D: ldc.i4.0
  IL_074E: ble.s IL_0799
  IL_0750: ldarg.0
  IL_0751: ldfld 0x040013D1  // <ReadAssets>d__3::<file>5__2
  IL_0756: callvirt 0x0A000BA0  // System.IO.Stream::get_Position
  IL_075B: ldloc.s 26
  IL_075D: conv.i8
  IL_075E: add
  IL_075F: ldloc.s 20
  IL_0761: ldloc.s 21
  IL_0763: conv.u8
  IL_0764: add
  IL_0765: bgt.s IL_0799
  IL_0767: ldarg.0
  IL_0768: ldloc.s 25
  IL_076A: ldarg.0
  IL_076B: ldflda 0x040013CE  // <ReadAssets>d__3::<>8__1
  IL_0770: ldfld 0x040013BF  // <>c__DisplayClass3_0::reader
  IL_0775: ldloc.s 26
  IL_0777: callvirt 0x0A000BAE  // System.IO.BinaryReader::ReadBytes
  IL_077C: newobj 0x0A000B9E  // ::.ctor
  IL_0781: stfld 0x040013C2  // <ReadAssets>d__3::<>2__current
  IL_0786: ldarg.0
  IL_0787: ldc.i4.1
  IL_0788: stfld 0x040013C1  // <ReadAssets>d__3::<>1__state
  IL_078D: ldc.i4.1
  IL_078E: stloc.0
  IL_078F: leave.s IL_07CD
  IL_0791: ldarg.0
  IL_0792: ldc.i4.s -5
  IL_0794: stfld 0x040013C1  // <ReadAssets>d__3::<>1__state
  IL_0799: ldarg.0
  IL_079A: ldfld 0x040013D2  // <ReadAssets>d__3::<>7__wrap2
  IL_079F: callvirt 0x0A00005D  // System.Collections.IEnumerator::MoveNext
  IL_07A4: brtrue IL_0398
  IL_07A9: ldarg.0
  IL_07AA: call 0x06001340  // <ReadAssets>d__3::<>m__Finally3
  IL_07AF: ldarg.0
  IL_07B0: ldnull
  IL_07B1: stfld 0x040013D2  // <ReadAssets>d__3::<>7__wrap2
  IL_07B6: ldc.i4.0
  IL_07B7: stloc.0
  IL_07B8: ldarg.0
  IL_07B9: call 0x0600133F  // <ReadAssets>d__3::<>m__Finally2
  IL_07BE: ldarg.0
  IL_07BF: call 0x0600133E  // <ReadAssets>d__3::<>m__Finally1
  IL_07C4: leave.s IL_07CD
  IL_07C6: ldarg.0
  IL_07C7: call 0x0600133C  // <ReadAssets>d__3::System.IDisposable.Dispose
  IL_07CC: endfinally
  IL_07CD: ldloc.0
  IL_07CE: ret
.eh.fat 4 0 1990 1990 7 0
.end

.method 0x0600133E <ReadAssets>d__3::<>m__Finally1
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldc.i4.m1
  IL_0002: stfld 0x040013C1  // <ReadAssets>d__3::<>1__state
  IL_0007: ldarg.0
  IL_0008: ldfld 0x040013D1  // <ReadAssets>d__3::<file>5__2
  IL_000D: brfalse.s IL_001A
  IL_000F: ldarg.0
  IL_0010: ldfld 0x040013D1  // <ReadAssets>d__3::<file>5__2
  IL_0015: callvirt 0x0A00005F  // System.IDisposable::Dispose
  IL_001A: ret
.end

.method 0x0600133F <ReadAssets>d__3::<>m__Finally2
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldc.i4.s -3
  IL_0003: stfld 0x040013C1  // <ReadAssets>d__3::<>1__state
  IL_0008: ldarg.0
  IL_0009: ldflda 0x040013CE  // <ReadAssets>d__3::<>8__1
  IL_000E: ldfld 0x040013BF  // <>c__DisplayClass3_0::reader
  IL_0013: brfalse.s IL_0025
  IL_0015: ldarg.0
  IL_0016: ldflda 0x040013CE  // <ReadAssets>d__3::<>8__1
  IL_001B: ldfld 0x040013BF  // <>c__DisplayClass3_0::reader
  IL_0020: callvirt 0x0A00005F  // System.IDisposable::Dispose
  IL_0025: ret
.end

.method 0x06001340 <ReadAssets>d__3::<>m__Finally3
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldc.i4.s -4
  IL_0003: stfld 0x040013C1  // <ReadAssets>d__3::<>1__state
  IL_0008: ldarg.0
  IL_0009: ldfld 0x040013D2  // <ReadAssets>d__3::<>7__wrap2
  IL_000E: brfalse.s IL_001B
  IL_0010: ldarg.0
  IL_0011: ldfld 0x040013D2  // <ReadAssets>d__3::<>7__wrap2
  IL_0016: callvirt 0x0A00005F  // System.IDisposable::Dispose
  IL_001B: ret
.end

.method 0x06001341 <ReadAssets>d__3::System.Collections.Generic.IEnumerator<System.ValueTuple<System.String,System.Byte[]>>.get_Current
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x040013C2  // <ReadAssets>d__3::<>2__current
  IL_0006: ret
.end

.method 0x06001343 <ReadAssets>d__3::System.Collections.IEnumerator.get_Current
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x040013C2  // <ReadAssets>d__3::<>2__current
  IL_0006: box 0x1B00039B
  IL_000B: ret
.end

.method 0x06001344 <ReadAssets>d__3::System.Collections.Generic.IEnumerable<System.ValueTuple<System.String,System.Byte[]>>.GetEnumerator
.header 0x3013 2 0x110004d6
  IL_0000: ldarg.0
  IL_0001: ldfld 0x040013C1  // <ReadAssets>d__3::<>1__state
  IL_0006: ldc.i4.s -2
  IL_0008: bne.un.s IL_0022
  IL_000A: ldarg.0
  IL_000B: ldfld 0x040013C3  // <ReadAssets>d__3::<>l__initialThreadId
  IL_0010: call 0x0A0004E5  // System.Environment::get_CurrentManagedThreadId
  IL_0015: bne.un.s IL_0022
  IL_0017: ldarg.0
  IL_0018: ldc.i4.0
  IL_0019: stfld 0x040013C1  // <ReadAssets>d__3::<>1__state
  IL_001E: ldarg.0
  IL_001F: stloc.0
  IL_0020: br.s IL_0029
  IL_0022: ldc.i4.0
  IL_0023: newobj 0x0600133B  // <ReadAssets>d__3::.ctor
  IL_0028: stloc.0
  IL_0029: ldloc.0
  IL_002A: ldarg.0
  IL_002B: ldfld 0x040013C5  // <ReadAssets>d__3::<>3__path
  IL_0030: stfld 0x040013C4  // <ReadAssets>d__3::path
  IL_0035: ldloc.0
  IL_0036: ldarg.0
  IL_0037: ldfld 0x040013C7  // <ReadAssets>d__3::<>3__token
  IL_003C: stfld 0x040013C6  // <ReadAssets>d__3::token
  IL_0041: ldloc.0
  IL_0042: ldarg.0
  IL_0043: ldfld 0x040013D0  // <ReadAssets>d__3::<>3__media
  IL_0048: stfld 0x040013CF  // <ReadAssets>d__3::media
  IL_004D: ldloc.0
  IL_004E: ldarg.0
  IL_004F: ldfld 0x040013C9  // <ReadAssets>d__3::<>3__resume
  IL_0054: stfld 0x040013C8  // <ReadAssets>d__3::resume
  IL_0059: ldloc.0
  IL_005A: ldarg.0
  IL_005B: ldfld 0x040013CB  // <ReadAssets>d__3::<>3__includeText
  IL_0060: stfld 0x040013CA  // <ReadAssets>d__3::includeText
  IL_0065: ldloc.0
  IL_0066: ldarg.0
  IL_0067: ldfld 0x040013CD  // <ReadAssets>d__3::<>3__includeMedia
  IL_006C: stfld 0x040013CC  // <ReadAssets>d__3::includeMedia
  IL_0071: ldloc.0
  IL_0072: ret
.end

.method 0x06001345 <ReadAssets>d__3::System.Collections.IEnumerable.GetEnumerator
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x06001344  // <ReadAssets>d__3::System.Collections.Generic.IEnumerable<System.ValueTuple<System.String,System.Byte[]>>.GetEnumerator
  IL_0006: ret
.end
