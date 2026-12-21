
.method 0x06001196 RuinaModStudio.Services.DraftSnapshotService::.ctor
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x060018F0  // RuinaModStudio.Services.UserDataFile::get_StudioDirectory
  IL_0006: ldstr 0x70021D72  // "DraftSnapshots"
  IL_000B: call 0x0A00010B  // System.IO.Path::Combine
  IL_0010: call 0x06001197  // RuinaModStudio.Services.DraftSnapshotService::.ctor
  IL_0015: ret
.end

.method 0x06001197 RuinaModStudio.Services.DraftSnapshotService::.ctor
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x0A000008  // System.Object::.ctor
  IL_0006: ldarg.0
  IL_0007: ldarg.1
  IL_0008: stfld 0x040012DE  // RuinaModStudio.Services.DraftSnapshotService::_directory
  IL_000D: ret
.end

.method 0x06001198 RuinaModStudio.Services.DraftSnapshotService::SnapshotPath
.header 0x3013 3 0x0
  IL_0000: ldarg.1
  IL_0001: call 0x0A0002C5  // System.String::IsNullOrEmpty
  IL_0006: brtrue.s IL_002F
  IL_0008: ldarg.1
  IL_0009: ldsfld 0x040012E5  // <>c::<>9__4_0
  IL_000E: dup
  IL_000F: brtrue.s IL_0028
  IL_0011: pop
  IL_0012: ldsfld 0x040012E4  // <>c::<>9
  IL_0017: ldftn 0x060011B7  // <>c::<SnapshotPath>b__4_0
  IL_001D: newobj 0x0A0007FF  // ::.ctor
  IL_0022: dup
  IL_0023: stsfld 0x040012E5  // <>c::<>9__4_0
  IL_0028: call 0x2B0004CA  // System.Linq.Enumerable::Any
  IL_002D: brfalse.s IL_003A
  IL_002F: ldstr 0x70021D90  // "草稿标识无效。"
  IL_0034: newobj 0x0A000979  // System.ArgumentException::.ctor
  IL_0039: throw
  IL_003A: ldarg.0
  IL_003B: ldfld 0x040012DE  // RuinaModStudio.Services.DraftSnapshotService::_directory
  IL_0040: ldarg.1
  IL_0041: ldstr 0x7000D68E  // ".json"
  IL_0046: call 0x0A0000DE  // System.String::Concat
  IL_004B: call 0x0A00010B  // System.IO.Path::Combine
  IL_0050: dup
  IL_0051: call 0x06000CF6  // RuinaModStudio.Services.ModProjectService::RequireWritableDestination
  IL_0056: ret
.end

.method 0x06001199 RuinaModStudio.Services.DraftSnapshotService::LegacyKey
.header 0x2 8 0x0
  IL_0000: call 0x0A000635  // System.Text.Encoding::get_UTF8
  IL_0005: ldarg.0
  IL_0006: call 0x0A0000DA  // System.IO.Path::GetFullPath
  IL_000B: callvirt 0x0A000636  // System.Text.Encoding::GetBytes
  IL_0010: call 0x0A0007FC  // System.Security.Cryptography.SHA256::HashData
  IL_0015: call 0x0A0007FD  // System.Convert::ToHexString
  IL_001A: ldc.i4.0
  IL_001B: ldc.i4.s 16
  IL_001D: callvirt 0x0A000100  // System.String::Substring
  IL_0022: ret
.end

.method 0x0600119A RuinaModStudio.Services.DraftSnapshotService::StorePath
.header 0x3013 4 0x110004a4
  IL_0000: ldarg.0
  IL_0001: call 0x0A0000DA  // System.IO.Path::GetFullPath
  IL_0006: stloc.0
  IL_0007: call 0x060018F0  // RuinaModStudio.Services.UserDataFile::get_StudioDirectory
  IL_000C: ldloc.0
  IL_000D: call 0x0A000353  // System.IO.Path::GetRelativePath
  IL_0012: stloc.1
  IL_0013: ldloc.1
  IL_0014: ldstr 0x7000647D  // ".."
  IL_0019: call 0x0A000062  // System.String::op_Equality
  IL_001E: brtrue.s IL_0061
  IL_0020: ldloc.1
  IL_0021: ldstr 0x7000647D  // ".."
  IL_0026: call 0x0A000476  // System.String::op_Implicit
  IL_002B: ldsfld 0x0A000477  // System.IO.Path::DirectorySeparatorChar
  IL_0030: stloc.2
  IL_0031: ldloca.s 2
  IL_0033: newobj 0x0A000478  // ::.ctor
  IL_0038: call 0x0A000479  // System.String::Concat
  IL_003D: callvirt 0x0A00047A  // System.String::StartsWith
  IL_0042: brtrue.s IL_0061
  IL_0044: ldloc.1
  IL_0045: call 0x0A000475  // System.IO.Path::IsPathRooted
  IL_004A: brtrue.s IL_0061
  IL_004C: ldstr 0x70021DA0  // "@data/"
  IL_0051: ldloc.1
  IL_0052: ldc.i4.s 92
  IL_0054: ldc.i4.s 47
  IL_0056: callvirt 0x0A00016F  // System.String::Replace
  IL_005B: call 0x0A0000DE  // System.String::Concat
  IL_0060: ret
  IL_0061: ldloc.0
  IL_0062: ret
.end

.method 0x0600119B RuinaModStudio.Services.DraftSnapshotService::ProjectKey
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x0600119A  // RuinaModStudio.Services.DraftSnapshotService::StorePath
  IL_0006: ldstr 0x70021DA0  // "@data/"
  IL_000B: ldc.i4.4
  IL_000C: callvirt 0x0A0006DB  // System.String::StartsWith
  IL_0011: brtrue.s IL_001A
  IL_0013: ldarg.0
  IL_0014: call 0x06001199  // RuinaModStudio.Services.DraftSnapshotService::LegacyKey
  IL_0019: ret
  IL_001A: ldarg.0
  IL_001B: call 0x06000C9E  // RuinaModStudio.Services.ModProjectService::ProjectKey
  IL_0020: ret
.end

.method 0x0600119C RuinaModStudio.Services.DraftSnapshotService::Save
.header 0x301b 5 0x110004a5
  IL_0000: newobj 0x060011BA  // <>c__DisplayClass8_0::.ctor
  IL_0005: stloc.0
  IL_0006: ldarg.3
  IL_0007: callvirt 0x0A000473  // ::get_Count
  IL_000C: brfalse.s IL_003A
  IL_000E: ldarg.3
  IL_000F: callvirt 0x0A0007BA  // ::get_Values
  IL_0014: ldsfld 0x040012E6  // <>c::<>9__8_0
  IL_0019: dup
  IL_001A: brtrue.s IL_0033
  IL_001C: pop
  IL_001D: ldsfld 0x040012E4  // <>c::<>9
  IL_0022: ldftn 0x060011B8  // <>c::<Save>b__8_0
  IL_0028: newobj 0x0A0007BB  // ::.ctor
  IL_002D: dup
  IL_002E: stsfld 0x040012E6  // <>c::<>9__8_0
  IL_0033: call 0x2B00057B  // System.Linq.Enumerable::All
  IL_0038: brfalse.s IL_003C
  IL_003A: ldc.i4.0
  IL_003B: ret
  IL_003C: newobj 0x0A0002A5  // ::.ctor
  IL_0041: stloc.1
  IL_0042: ldarg.s 4
  IL_0044: callvirt 0x0A00028A  // ::GetEnumerator
  IL_0049: stloc.3
  IL_004A: br IL_00D4
  IL_004F: ldloc.3
  IL_0050: callvirt 0x0A00028B  // ::get_Current
  IL_0055: stloc.s 4
  IL_0057: ldarg.2
  IL_0058: ldloc.s 4
  IL_005A: call 0x0A000353  // System.IO.Path::GetRelativePath
  IL_005F: stloc.s 5
  IL_0061: newobj 0x06001A8E  // RuinaModStudio.Models.ModProject::.ctor
  IL_0066: dup
  IL_0067: ldarg.2
  IL_0068: callvirt 0x06001A77  // RuinaModStudio.Models.ModProject::set_RootPath
  IL_006D: ldc.i4.1
  IL_006E: newarr 0x01000006  // System.String
  IL_0073: dup
  IL_0074: ldc.i4.0
  IL_0075: ldloc.s 5
  IL_0077: stelem.ref
  IL_0078: call 0x06000CEC  // RuinaModStudio.Services.ModProjectService::ProjectPath
  IL_007D: pop
  IL_007E: ldloc.s 4
  IL_0080: call 0x0A0002AC  // System.IO.File::Exists
  IL_0085: brfalse.s IL_00D4
  IL_0087: nop
  IL_0088: call 0x0A000B27  // System.Security.Cryptography.SHA256::Create
  IL_008D: stloc.s 6
  IL_008F: ldloc.s 4
  IL_0091: call 0x0A0002FD  // System.IO.File::OpenRead
  IL_0096: stloc.s 7
  IL_0098: ldloc.1
  IL_0099: ldloc.s 4
  IL_009B: call 0x0600119A  // RuinaModStudio.Services.DraftSnapshotService::StorePath
  IL_00A0: ldloc.s 6
  IL_00A2: ldloc.s 7
  IL_00A4: callvirt 0x0A000B28  // System.Security.Cryptography.HashAlgorithm::ComputeHash
  IL_00A9: call 0x0A0007FD  // System.Convert::ToHexString
  IL_00AE: callvirt 0x0A000471  // ::set_Item
  IL_00B3: leave.s IL_00C1
  IL_00B5: ldloc.s 7
  IL_00B7: brfalse.s IL_00C0
  IL_00B9: ldloc.s 7
  IL_00BB: callvirt 0x0A00005F  // System.IDisposable::Dispose
  IL_00C0: endfinally
  IL_00C1: leave.s IL_00CF
  IL_00C3: ldloc.s 6
  IL_00C5: brfalse.s IL_00CE
  IL_00C7: ldloc.s 6
  IL_00C9: callvirt 0x0A00005F  // System.IDisposable::Dispose
  IL_00CE: endfinally
  IL_00CF: leave.s IL_00D4
  IL_00D1: pop
  IL_00D2: leave.s IL_00D4
  IL_00D4: ldloc.3
  IL_00D5: callvirt 0x0A00005D  // System.Collections.IEnumerator::MoveNext
  IL_00DA: brtrue IL_004F
  IL_00DF: leave.s IL_00EB
  IL_00E1: ldloc.3
  IL_00E2: brfalse.s IL_00EA
  IL_00E4: ldloc.3
  IL_00E5: callvirt 0x0A00005F  // System.IDisposable::Dispose
  IL_00EA: endfinally
  IL_00EB: ldloc.0
  IL_00EC: ldarg.1
  IL_00ED: ldarg.3
  IL_00EE: ldloc.1
  IL_00EF: call 0x0A000B29  // System.DateTime::get_UtcNow
  IL_00F4: stloc.s 8
  IL_00F6: ldloca.s 8
  IL_00F8: call 0x0A000B14  // System.DateTime::get_Ticks
  IL_00FD: newobj 0x060011A1  // Snapshot::.ctor
  IL_0102: stfld 0x040012E8  // <>c__DisplayClass8_0::snapshot
  IL_0107: ldarg.0
  IL_0108: ldarg.1
  IL_0109: call 0x06001198  // RuinaModStudio.Services.DraftSnapshotService::SnapshotPath
  IL_010E: stloc.2
  IL_010F: ldloc.2
  IL_0110: call 0x0A0002AC  // System.IO.File::Exists
  IL_0115: brfalse IL_01BB
  IL_011A: ldloc.2
  IL_011B: call 0x0A0003AF  // System.IO.File::ReadAllText
  IL_0120: ldnull
  IL_0121: call 0x2B00057C  // System.Text.Json.JsonSerializer::Deserialize
  IL_0126: stloc.s 9
  IL_0128: ldloc.s 9
  IL_012A: brtrue.s IL_012F
  IL_012C: ldnull
  IL_012D: br.s IL_0136
  IL_012F: ldloc.s 9
  IL_0131: call 0x060011A7  // Snapshot::get_FileHashes
  IL_0136: brfalse.s IL_01B6
  IL_0138: ldloc.s 9
  IL_013A: callvirt 0x060011A3  // Snapshot::get_ProjectKey
  IL_013F: ldarg.1
  IL_0140: call 0x0A000062  // System.String::op_Equality
  IL_0145: brfalse.s IL_01B6
  IL_0147: ldloc.s 9
  IL_0149: callvirt 0x060011A5  // Snapshot::get_Forms
  IL_014E: ldnull
  IL_014F: call 0x2B00057D  // System.Text.Json.JsonSerializer::Serialize
  IL_0154: ldarg.3
  IL_0155: ldnull
  IL_0156: call 0x2B00057D  // System.Text.Json.JsonSerializer::Serialize
  IL_015B: call 0x0A000062  // System.String::op_Equality
  IL_0160: brfalse.s IL_0167
  IL_0162: ldc.i4.0
  IL_0163: stloc.s 10
  IL_0165: leave.s IL_01D0
  IL_0167: ldloc.s 9
  IL_0169: callvirt 0x060011A7  // Snapshot::get_FileHashes
  IL_016E: callvirt 0x0A00037F  // ::GetEnumerator
  IL_0173: stloc.s 11
  IL_0175: br.s IL_019D
  IL_0177: ldloca.s 11
  IL_0179: call 0x0A000380  // ::get_Current
  IL_017E: stloc.s 14
  IL_0180: ldloca.s 14
  IL_0182: ldloca.s 15
  IL_0184: ldloca.s 16
  IL_0186: call 0x0A000381  // ::Deconstruct
  IL_018B: ldloc.s 15
  IL_018D: stloc.s 12
  IL_018F: ldloc.s 16
  IL_0191: stloc.s 13
  IL_0193: ldloc.1
  IL_0194: ldloc.s 12
  IL_0196: ldloc.s 13
  IL_0198: callvirt 0x0A000471  // ::set_Item
  IL_019D: ldloca.s 11
  IL_019F: call 0x0A000384  // ::MoveNext
  IL_01A4: brtrue.s IL_0177
  IL_01A6: leave.s IL_01B6
  IL_01A8: ldloca.s 11
  IL_01AA: constrained. 0x1B0000B6
  IL_01B0: callvirt 0x0A00005F  // System.IDisposable::Dispose
  IL_01B5: endfinally
  IL_01B6: leave.s IL_01BB
  IL_01B8: pop
  IL_01B9: leave.s IL_01BB
  IL_01BB: ldloc.2
  IL_01BC: ldloc.0
  IL_01BD: ldftn 0x060011BB  // <>c__DisplayClass8_0::<Save>b__1
  IL_01C3: newobj 0x0A0002FE  // ::.ctor
  IL_01C8: ldc.i4.1
  IL_01C9: call 0x060018F4  // RuinaModStudio.Services.UserDataFile::Write
  IL_01CE: ldc.i4.1
  IL_01CF: ret
  IL_01D0: ldloc.s 10
  IL_01D2: ret
.eh.small 2 152 29 181 12 0
.eh.small 2 143 52 195 12 0
.eh.small 0 136 73 209 3 16777217
.eh.small 2 74 151 225 10 0
.eh.small 2 373 51 424 14 0
.eh.small 0 282 158 440 3 16777674
.end

.method 0x0600119D RuinaModStudio.Services.DraftSnapshotService::FindKey
.header 0x301b 4 0x110004a6
  IL_0000: ldarg.1
  IL_0001: call 0x0600119B  // RuinaModStudio.Services.DraftSnapshotService::ProjectKey
  IL_0006: stloc.0
  IL_0007: ldarg.0
  IL_0008: ldloc.0
  IL_0009: call 0x060011A0  // RuinaModStudio.Services.DraftSnapshotService::Exists
  IL_000E: brfalse.s IL_0012
  IL_0010: ldloc.0
  IL_0011: ret
  IL_0012: ldarg.1
  IL_0013: call 0x06001199  // RuinaModStudio.Services.DraftSnapshotService::LegacyKey
  IL_0018: stloc.1
  IL_0019: ldloc.1
  IL_001A: ldloc.0
  IL_001B: call 0x0A000062  // System.String::op_Equality
  IL_0020: brfalse.s IL_0024
  IL_0022: ldnull
  IL_0023: ret
  IL_0024: ldarg.0
  IL_0025: ldloc.1
  IL_0026: call 0x060011A0  // RuinaModStudio.Services.DraftSnapshotService::Exists
  IL_002B: brfalse.s IL_002F
  IL_002D: ldloc.1
  IL_002E: ret
  IL_002F: ldarg.0
  IL_0030: ldfld 0x040012DE  // RuinaModStudio.Services.DraftSnapshotService::_directory
  IL_0035: call 0x0A0000DD  // System.IO.Directory::Exists
  IL_003A: brtrue.s IL_003E
  IL_003C: ldnull
  IL_003D: ret
  IL_003E: ldsfld 0x0A000477  // System.IO.Path::DirectorySeparatorChar
  IL_0043: stloc.s 4
  IL_0045: ldloca.s 4
  IL_0047: newobj 0x0A000478  // ::.ctor
  IL_004C: ldstr 0x70021DAE  // "RuinaData"
  IL_0051: call 0x060018F0  // RuinaModStudio.Services.UserDataFile::get_StudioDirectory
  IL_0056: ldarg.1
  IL_0057: call 0x0A000353  // System.IO.Path::GetRelativePath
  IL_005C: call 0x0A00010B  // System.IO.Path::Combine
  IL_0061: call 0x0A000476  // System.String::op_Implicit
  IL_0066: call 0x0A000479  // System.String::Concat
  IL_006B: stloc.2
  IL_006C: ldnull
  IL_006D: stloc.3
  IL_006E: ldarg.0
  IL_006F: ldfld 0x040012DE  // RuinaModStudio.Services.DraftSnapshotService::_directory
  IL_0074: ldstr 0x70021DC2  // "????????????????.json"
  IL_0079: call 0x0A0009E5  // System.IO.Directory::EnumerateFiles
  IL_007E: callvirt 0x0A00028A  // ::GetEnumerator
  IL_0083: stloc.s 5
  IL_0085: br IL_01A5
  IL_008A: ldloc.s 5
  IL_008C: callvirt 0x0A00028B  // ::get_Current
  IL_0091: call 0x0A0002FC  // System.IO.Path::GetFileNameWithoutExtension
  IL_0096: stloc.s 6
  IL_0098: ldloc.s 6
  IL_009A: callvirt 0x0A0000D0  // System.String::get_Length
  IL_009F: ldc.i4.s 16
  IL_00A1: bne.un IL_01A5
  IL_00A6: ldloc.s 6
  IL_00A8: ldsfld 0x040012E3  // <>O::<0>__IsAsciiHexDigit
  IL_00AD: dup
  IL_00AE: brtrue.s IL_00C3
  IL_00B0: pop
  IL_00B1: ldnull
  IL_00B2: ldftn 0x0A00095F  // System.Char::IsAsciiHexDigit
  IL_00B8: newobj 0x0A0007FF  // ::.ctor
  IL_00BD: dup
  IL_00BE: stsfld 0x040012E3  // <>O::<0>__IsAsciiHexDigit
  IL_00C3: call 0x2B00047A  // System.Linq.Enumerable::All
  IL_00C8: brfalse IL_01A5
  IL_00CD: nop
  IL_00CE: ldarg.0
  IL_00CF: ldloc.s 6
  IL_00D1: call 0x06001198  // RuinaModStudio.Services.DraftSnapshotService::SnapshotPath
  IL_00D6: call 0x0A0003AF  // System.IO.File::ReadAllText
  IL_00DB: ldnull
  IL_00DC: call 0x2B00057C  // System.Text.Json.JsonSerializer::Deserialize
  IL_00E1: stloc.s 7
  IL_00E3: ldloc.s 7
  IL_00E5: brtrue.s IL_00EA
  IL_00E7: ldnull
  IL_00E8: br.s IL_00F1
  IL_00EA: ldloc.s 7
  IL_00EC: call 0x060011A3  // Snapshot::get_ProjectKey
  IL_00F1: ldloc.s 6
  IL_00F3: call 0x0A0002BE  // System.String::op_Inequality
  IL_00F8: brtrue.s IL_0111
  IL_00FA: ldloc.s 7
  IL_00FC: callvirt 0x060011A7  // Snapshot::get_FileHashes
  IL_0101: stloc.s 9
  IL_0103: ldloc.s 9
  IL_0105: brfalse.s IL_0111
  IL_0107: ldloc.s 9
  IL_0109: callvirt 0x0A0003A6  // ::get_Count
  IL_010E: ldc.i4.0
  IL_010F: bgt.s IL_0116
  IL_0111: leave IL_01A5
  IL_0116: ldloc.s 7
  IL_0118: callvirt 0x060011A7  // Snapshot::get_FileHashes
  IL_011D: callvirt 0x0A000499  // ::get_Keys
  IL_0122: call 0x2B000195  // System.Linq.Enumerable::First
  IL_0127: call 0x0A000414  // System.IO.Path::GetDirectoryName
  IL_012C: call 0x0A000414  // System.IO.Path::GetDirectoryName
  IL_0131: stloc.s 8
  IL_0133: ldloc.s 8
  IL_0135: brfalse.s IL_0152
  IL_0137: ldloc.s 8
  IL_0139: ldloc.2
  IL_013A: ldc.i4.5
  IL_013B: callvirt 0x0A000354  // System.String::EndsWith
  IL_0140: brfalse.s IL_0152
  IL_0142: ldloc.s 8
  IL_0144: call 0x06001199  // RuinaModStudio.Services.DraftSnapshotService::LegacyKey
  IL_0149: ldloc.s 6
  IL_014B: call 0x0A0002BE  // System.String::op_Inequality
  IL_0150: brfalse.s IL_0154
  IL_0152: leave.s IL_01A5
  IL_0154: ldloc.3
  IL_0155: brfalse.s IL_015C
  IL_0157: ldnull
  IL_0158: stloc.s 10
  IL_015A: leave.s IL_01C1
  IL_015C: ldloc.s 6
  IL_015E: stloc.3
  IL_015F: leave.s IL_01A5
  IL_0161: isinst 0x01000059  // System.Exception
  IL_0166: dup
  IL_0167: brtrue.s IL_016D
  IL_0169: pop
  IL_016A: ldc.i4.0
  IL_016B: br.s IL_01A0
  IL_016D: stloc.s 11
  IL_016F: ldloc.s 11
  IL_0171: isinst 0x01000134  // System.IO.IOException
  IL_0176: brtrue.s IL_0193
  IL_0178: ldloc.s 11
  IL_017A: isinst 0x010001CA  // System.Text.Json.JsonException
  IL_017F: brtrue.s IL_0193
  IL_0181: ldloc.s 11
  IL_0183: isinst 0x010001CB  // System.ArgumentException
  IL_0188: brtrue.s IL_0193
  IL_018A: ldloc.s 11
  IL_018C: isinst 0x01000149  // System.UnauthorizedAccessException
  IL_0191: brfalse.s IL_0198
  IL_0193: ldc.i4.1
  IL_0194: stloc.s 12
  IL_0196: br.s IL_019B
  IL_0198: ldc.i4.0
  IL_0199: stloc.s 12
  IL_019B: ldloc.s 12
  IL_019D: ldc.i4.0
  IL_019E: cgt.un
  IL_01A0: endfilter
  IL_01A2: pop
  IL_01A3: leave.s IL_01A5
  IL_01A5: ldloc.s 5
  IL_01A7: callvirt 0x0A00005D  // System.Collections.IEnumerator::MoveNext
  IL_01AC: brtrue IL_008A
  IL_01B1: leave.s IL_01BF
  IL_01B3: ldloc.s 5
  IL_01B5: brfalse.s IL_01BE
  IL_01B7: ldloc.s 5
  IL_01B9: callvirt 0x0A00005F  // System.IDisposable::Dispose
  IL_01BE: endfinally
  IL_01BF: ldloc.3
  IL_01C0: ret
  IL_01C1: ldloc.s 10
  IL_01C3: ret
.eh.fat 1 206 147 418 3 353
.eh.fat 2 133 302 435 12 0
.end

.method 0x0600119E RuinaModStudio.Services.DraftSnapshotService::Load
.header 0x301b 6 0x110004a7
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: call 0x06001198  // RuinaModStudio.Services.DraftSnapshotService::SnapshotPath
  IL_0007: stloc.0
  IL_0008: ldloc.0
  IL_0009: call 0x0A0002AC  // System.IO.File::Exists
  IL_000E: brtrue.s IL_001F
  IL_0010: ldloca.s 3
  IL_0012: initobj 0x1B000240
  IL_0018: ldloc.3
  IL_0019: stloc.3
  IL_001A: leave IL_0237
  IL_001F: ldloc.0
  IL_0020: call 0x0A0003AF  // System.IO.File::ReadAllText
  IL_0025: ldnull
  IL_0026: call 0x2B00057C  // System.Text.Json.JsonSerializer::Deserialize
  IL_002B: stloc.1
  IL_002C: ldloc.1
  IL_002D: brfalse.s IL_009A
  IL_002F: ldloc.1
  IL_0030: callvirt 0x060011A3  // Snapshot::get_ProjectKey
  IL_0035: ldarg.1
  IL_0036: call 0x0A0002BE  // System.String::op_Inequality
  IL_003B: brtrue.s IL_009A
  IL_003D: ldloc.1
  IL_003E: callvirt 0x060011A9  // Snapshot::get_Timestamp
  IL_0043: ldsflda 0x0A000B2A  // System.DateTime::MinValue
  IL_0048: call 0x0A000B14  // System.DateTime::get_Ticks
  IL_004D: blt.s IL_009A
  IL_004F: ldloc.1
  IL_0050: callvirt 0x060011A9  // Snapshot::get_Timestamp
  IL_0055: ldsflda 0x0A000B2B  // System.DateTime::MaxValue
  IL_005A: call 0x0A000B14  // System.DateTime::get_Ticks
  IL_005F: bgt.s IL_009A
  IL_0061: ldloc.1
  IL_0062: callvirt 0x060011A5  // Snapshot::get_Forms
  IL_0067: brfalse.s IL_009A
  IL_0069: ldloc.1
  IL_006A: callvirt 0x060011A5  // Snapshot::get_Forms
  IL_006F: callvirt 0x0A0007BA  // ::get_Values
  IL_0074: ldsfld 0x040012E7  // <>c::<>9__10_0
  IL_0079: dup
  IL_007A: brtrue.s IL_0093
  IL_007C: pop
  IL_007D: ldsfld 0x040012E4  // <>c::<>9
  IL_0082: ldftn 0x060011B9  // <>c::<Load>b__10_0
  IL_0088: newobj 0x0A0007BB  // ::.ctor
  IL_008D: dup
  IL_008E: stsfld 0x040012E7  // <>c::<>9__10_0
  IL_0093: call 0x2B00045C  // System.Linq.Enumerable::Any
  IL_0098: brfalse.s IL_00AA
  IL_009A: ldloca.s 4
  IL_009C: initobj 0x1B000240
  IL_00A2: ldloc.s 4
  IL_00A4: stloc.3
  IL_00A5: leave IL_0237
  IL_00AA: ldc.i4.0
  IL_00AB: stloc.2
  IL_00AC: ldloc.1
  IL_00AD: callvirt 0x060011A7  // Snapshot::get_FileHashes
  IL_00B2: callvirt 0x0A00037F  // ::GetEnumerator
  IL_00B7: stloc.s 5
  IL_00B9: br IL_01F3
  IL_00BE: ldloca.s 5
  IL_00C0: call 0x0A000380  // ::get_Current
  IL_00C5: stloc.s 8
  IL_00C7: ldloca.s 8
  IL_00C9: ldloca.s 9
  IL_00CB: ldloca.s 10
  IL_00CD: call 0x0A000381  // ::Deconstruct
  IL_00D2: ldloc.s 9
  IL_00D4: stloc.s 6
  IL_00D6: ldloc.s 10
  IL_00D8: stloc.s 7
  IL_00DA: ldloc.s 6
  IL_00DC: ldstr 0x70021DA0  // "@data/"
  IL_00E1: ldc.i4.4
  IL_00E2: callvirt 0x0A0006DB  // System.String::StartsWith
  IL_00E7: brtrue.s IL_00ED
  IL_00E9: ldloc.s 6
  IL_00EB: br.s IL_0113
  IL_00ED: newobj 0x06001A8E  // RuinaModStudio.Models.ModProject::.ctor
  IL_00F2: dup
  IL_00F3: call 0x060018F0  // RuinaModStudio.Services.UserDataFile::get_StudioDirectory
  IL_00F8: callvirt 0x06001A77  // RuinaModStudio.Models.ModProject::set_RootPath
  IL_00FD: ldc.i4.1
  IL_00FE: newarr 0x01000006  // System.String
  IL_0103: dup
  IL_0104: ldc.i4.0
  IL_0105: ldloc.s 6
  IL_0107: ldc.i4.6
  IL_0108: callvirt 0x0A0004D3  // System.String::Substring
  IL_010D: stelem.ref
  IL_010E: call 0x06000CEC  // RuinaModStudio.Services.ModProjectService::ProjectPath
  IL_0113: stloc.s 11
  IL_0115: ldarg.2
  IL_0116: brfalse.s IL_0197
  IL_0118: ldarg.2
  IL_0119: stloc.s 12
  IL_011B: ldarg.2
  IL_011C: call 0x0600119B  // RuinaModStudio.Services.DraftSnapshotService::ProjectKey
  IL_0121: ldarg.1
  IL_0122: call 0x0A0002BE  // System.String::op_Inequality
  IL_0127: brfalse.s IL_016E
  IL_0129: ldarg.2
  IL_012A: call 0x06001199  // RuinaModStudio.Services.DraftSnapshotService::LegacyKey
  IL_012F: ldarg.1
  IL_0130: call 0x0A0002BE  // System.String::op_Inequality
  IL_0135: brfalse.s IL_016E
  IL_0137: ldloc.s 11
  IL_0139: call 0x0A000414  // System.IO.Path::GetDirectoryName
  IL_013E: call 0x0A000414  // System.IO.Path::GetDirectoryName
  IL_0143: dup
  IL_0144: brtrue.s IL_014D
  IL_0146: pop
  IL_0147: newobj 0x0A0003C2  // System.IO.InvalidDataException::.ctor
  IL_014C: throw
  IL_014D: stloc.s 12
  IL_014F: ldloc.s 12
  IL_0151: call 0x06001199  // RuinaModStudio.Services.DraftSnapshotService::LegacyKey
  IL_0156: ldarg.1
  IL_0157: call 0x0A0002BE  // System.String::op_Inequality
  IL_015C: brfalse.s IL_016E
  IL_015E: ldloca.s 4
  IL_0160: initobj 0x1B000240
  IL_0166: ldloc.s 4
  IL_0168: stloc.3
  IL_0169: leave IL_0237
  IL_016E: ldloc.s 12
  IL_0170: ldloc.s 11
  IL_0172: call 0x0A000353  // System.IO.Path::GetRelativePath
  IL_0177: stloc.s 13
  IL_0179: newobj 0x06001A8E  // RuinaModStudio.Models.ModProject::.ctor
  IL_017E: dup
  IL_017F: ldarg.2
  IL_0180: callvirt 0x06001A77  // RuinaModStudio.Models.ModProject::set_RootPath
  IL_0185: ldc.i4.1
  IL_0186: newarr 0x01000006  // System.String
  IL_018B: dup
  IL_018C: ldc.i4.0
  IL_018D: ldloc.s 13
  IL_018F: stelem.ref
  IL_0190: call 0x06000CEC  // RuinaModStudio.Services.ModProjectService::ProjectPath
  IL_0195: stloc.s 11
  IL_0197: ldloc.s 11
  IL_0199: call 0x0A0002AC  // System.IO.File::Exists
  IL_019E: brtrue.s IL_01A4
  IL_01A0: ldc.i4.1
  IL_01A1: stloc.2
  IL_01A2: br.s IL_01FF
  IL_01A4: nop
  IL_01A5: call 0x0A000B27  // System.Security.Cryptography.SHA256::Create
  IL_01AA: stloc.s 14
  IL_01AC: ldloc.s 11
  IL_01AE: call 0x0A0002FD  // System.IO.File::OpenRead
  IL_01B3: stloc.s 15
  IL_01B5: ldloc.s 14
  IL_01B7: ldloc.s 15
  IL_01B9: callvirt 0x0A000B28  // System.Security.Cryptography.HashAlgorithm::ComputeHash
  IL_01BE: call 0x0A0007FD  // System.Convert::ToHexString
  IL_01C3: ldloc.s 7
  IL_01C5: call 0x0A0002BE  // System.String::op_Inequality
  IL_01CA: brfalse.s IL_01D0
  IL_01CC: ldc.i4.1
  IL_01CD: stloc.2
  IL_01CE: leave.s IL_01FF
  IL_01D0: leave.s IL_01DE
  IL_01D2: ldloc.s 15
  IL_01D4: brfalse.s IL_01DD
  IL_01D6: ldloc.s 15
  IL_01D8: callvirt 0x0A00005F  // System.IDisposable::Dispose
  IL_01DD: endfinally
  IL_01DE: leave.s IL_01EC
  IL_01E0: ldloc.s 14
  IL_01E2: brfalse.s IL_01EB
  IL_01E4: ldloc.s 14
  IL_01E6: callvirt 0x0A00005F  // System.IDisposable::Dispose
  IL_01EB: endfinally
  IL_01EC: leave.s IL_01F3
  IL_01EE: pop
  IL_01EF: ldc.i4.1
  IL_01F0: stloc.2
  IL_01F1: leave.s IL_01FF
  IL_01F3: ldloca.s 5
  IL_01F5: call 0x0A000384  // ::MoveNext
  IL_01FA: brtrue IL_00BE
  IL_01FF: leave.s IL_020F
  IL_0201: ldloca.s 5
  IL_0203: constrained. 0x1B0000B6
  IL_0209: callvirt 0x0A00005F  // System.IDisposable::Dispose
  IL_020E: endfinally
  IL_020F: ldloc.1
  IL_0210: callvirt 0x060011A5  // Snapshot::get_Forms
  IL_0215: ldloc.2
  IL_0216: ldloc.1
  IL_0217: callvirt 0x060011A9  // Snapshot::get_Timestamp
  IL_021C: newobj 0x0A000B2C  // ::.ctor
  IL_0221: newobj 0x0A000B2D  // ::.ctor
  IL_0226: stloc.3
  IL_0227: leave.s IL_0237
  IL_0229: pop
  IL_022A: ldloca.s 4
  IL_022C: initobj 0x1B000240
  IL_0232: ldloc.s 4
  IL_0234: stloc.3
  IL_0235: leave.s IL_0237
  IL_0237: ldloc.3
  IL_0238: ret
.eh.fat 2 437 29 466 12 0
.eh.fat 2 428 52 480 12 0
.eh.fat 0 421 73 494 5 16777217
.eh.fat 2 185 328 513 14 0
.eh.fat 0 0 553 553 14 16777217
.end

.method 0x0600119F RuinaModStudio.Services.DraftSnapshotService::Clear
.header 0x301b 2 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: call 0x06001198  // RuinaModStudio.Services.DraftSnapshotService::SnapshotPath
  IL_0007: call 0x0A00053D  // System.IO.File::Delete
  IL_000C: leave.s IL_0014
  IL_000E: pop
  IL_000F: leave.s IL_0014
  IL_0011: pop
  IL_0012: leave.s IL_0014
  IL_0014: ret
.eh.small 0 0 14 14 3 16777524
.eh.small 0 0 14 17 3 16777545
.end

.method 0x060011A0 RuinaModStudio.Services.DraftSnapshotService::Exists
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: call 0x06001198  // RuinaModStudio.Services.DraftSnapshotService::SnapshotPath
  IL_0007: call 0x0A0002AC  // System.IO.File::Exists
  IL_000C: ret
.end

.method 0x060011A1 Snapshot::.ctor
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x040012DF  // Snapshot::<ProjectKey>k__BackingField
  IL_0007: ldarg.0
  IL_0008: ldarg.2
  IL_0009: stfld 0x040012E0  // Snapshot::<Forms>k__BackingField
  IL_000E: ldarg.0
  IL_000F: ldarg.3
  IL_0010: stfld 0x040012E1  // Snapshot::<FileHashes>k__BackingField
  IL_0015: ldarg.0
  IL_0016: ldarg.s 4
  IL_0018: stfld 0x040012E2  // Snapshot::<Timestamp>k__BackingField
  IL_001D: ldarg.0
  IL_001E: call 0x0A000008  // System.Object::.ctor
  IL_0023: ret
.end

.method 0x060011A2 Snapshot::get_EqualityContract
.header 0x2 8 0x0
  IL_0000: ldtoken 0x0200035B  // Snapshot
  IL_0005: call 0x0A000083  // System.Type::GetTypeFromHandle
  IL_000A: ret
.end

.method 0x060011A3 Snapshot::get_ProjectKey
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x040012DF  // Snapshot::<ProjectKey>k__BackingField
  IL_0006: ret
.end

.method 0x060011A4 Snapshot::set_ProjectKey
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x040012DF  // Snapshot::<ProjectKey>k__BackingField
  IL_0007: ret
.end

.method 0x060011A5 Snapshot::get_Forms
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x040012E0  // Snapshot::<Forms>k__BackingField
  IL_0006: ret
.end

.method 0x060011A6 Snapshot::set_Forms
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x040012E0  // Snapshot::<Forms>k__BackingField
  IL_0007: ret
.end

.method 0x060011A7 Snapshot::get_FileHashes
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x040012E1  // Snapshot::<FileHashes>k__BackingField
  IL_0006: ret
.end

.method 0x060011A8 Snapshot::set_FileHashes
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x040012E1  // Snapshot::<FileHashes>k__BackingField
  IL_0007: ret
.end

.method 0x060011A9 Snapshot::get_Timestamp
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x040012E2  // Snapshot::<Timestamp>k__BackingField
  IL_0006: ret
.end

.method 0x060011AA Snapshot::set_Timestamp
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x040012E2  // Snapshot::<Timestamp>k__BackingField
  IL_0007: ret
.end

.method 0x060011AB Snapshot::ToString
.header 0x3013 2 0x1100001c
  IL_0000: newobj 0x0A000174  // System.Text.StringBuilder::.ctor
  IL_0005: stloc.0
  IL_0006: ldloc.0
  IL_0007: ldstr 0x70021DEE  // "Snapshot"
  IL_000C: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0011: pop
  IL_0012: ldloc.0
  IL_0013: ldstr 0x7000189D  // " { "
  IL_0018: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_001D: pop
  IL_001E: ldarg.0
  IL_001F: ldloc.0
  IL_0020: call 0x060011AC  // Snapshot::PrintMembers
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

.method 0x060011AC Snapshot::PrintMembers
.header 0x3013 2 0x11000439
  IL_0000: call 0x0A000177  // System.Runtime.CompilerServices.RuntimeHelpers::EnsureSufficientExecutionStack
  IL_0005: ldarg.1
  IL_0006: ldstr 0x70021E00  // "ProjectKey = "
  IL_000B: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0010: pop
  IL_0011: ldarg.1
  IL_0012: ldarg.0
  IL_0013: call 0x060011A3  // Snapshot::get_ProjectKey
  IL_0018: callvirt 0x0A000178  // System.Text.StringBuilder::Append
  IL_001D: pop
  IL_001E: ldarg.1
  IL_001F: ldstr 0x70021E1C  // ", Forms = "
  IL_0024: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0029: pop
  IL_002A: ldarg.1
  IL_002B: ldarg.0
  IL_002C: call 0x060011A5  // Snapshot::get_Forms
  IL_0031: callvirt 0x0A000178  // System.Text.StringBuilder::Append
  IL_0036: pop
  IL_0037: ldarg.1
  IL_0038: ldstr 0x70021E32  // ", FileHashes = "
  IL_003D: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0042: pop
  IL_0043: ldarg.1
  IL_0044: ldarg.0
  IL_0045: call 0x060011A7  // Snapshot::get_FileHashes
  IL_004A: callvirt 0x0A000178  // System.Text.StringBuilder::Append
  IL_004F: pop
  IL_0050: ldarg.1
  IL_0051: ldstr 0x70021E52  // ", Timestamp = "
  IL_0056: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_005B: pop
  IL_005C: ldarg.1
  IL_005D: ldarg.0
  IL_005E: call 0x060011A9  // Snapshot::get_Timestamp
  IL_0063: stloc.0
  IL_0064: ldloca.s 0
  IL_0066: constrained. 0x010001F4  // System.Int64
  IL_006C: callvirt 0x0A00001C  // System.Object::ToString
  IL_0071: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0076: pop
  IL_0077: ldc.i4.1
  IL_0078: ret
.end

.method 0x060011AD Snapshot::op_Inequality
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: call 0x060011AE  // Snapshot::op_Equality
  IL_0007: ldc.i4.0
  IL_0008: ceq
  IL_000A: ret
.end

.method 0x060011AE Snapshot::op_Equality
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: beq.s IL_0011
  IL_0004: ldarg.0
  IL_0005: brfalse.s IL_000F
  IL_0007: ldarg.0
  IL_0008: ldarg.1
  IL_0009: callvirt 0x060011B1  // Snapshot::Equals
  IL_000E: ret
  IL_000F: ldc.i4.0
  IL_0010: ret
  IL_0011: ldc.i4.1
  IL_0012: ret
.end

.method 0x060011AF Snapshot::GetHashCode
.header 0x3013 3 0x0
  IL_0000: call 0x0A000179  // ::get_Default
  IL_0005: ldarg.0
  IL_0006: call 0x060011A2  // Snapshot::get_EqualityContract
  IL_000B: callvirt 0x0A00017A  // ::GetHashCode
  IL_0010: ldc.i4 -1521134295
  IL_0015: mul
  IL_0016: call 0x0A00017B  // ::get_Default
  IL_001B: ldarg.0
  IL_001C: ldfld 0x040012DF  // Snapshot::<ProjectKey>k__BackingField
  IL_0021: callvirt 0x0A00017C  // ::GetHashCode
  IL_0026: add
  IL_0027: ldc.i4 -1521134295
  IL_002C: mul
  IL_002D: call 0x0A000B2E  // ::get_Default
  IL_0032: ldarg.0
  IL_0033: ldfld 0x040012E0  // Snapshot::<Forms>k__BackingField
  IL_0038: callvirt 0x0A000B2F  // ::GetHashCode
  IL_003D: add
  IL_003E: ldc.i4 -1521134295
  IL_0043: mul
  IL_0044: call 0x0A000A6C  // ::get_Default
  IL_0049: ldarg.0
  IL_004A: ldfld 0x040012E1  // Snapshot::<FileHashes>k__BackingField
  IL_004F: callvirt 0x0A000A6D  // ::GetHashCode
  IL_0054: add
  IL_0055: ldc.i4 -1521134295
  IL_005A: mul
  IL_005B: call 0x0A000A68  // ::get_Default
  IL_0060: ldarg.0
  IL_0061: ldfld 0x040012E2  // Snapshot::<Timestamp>k__BackingField
  IL_0066: callvirt 0x0A000A69  // ::GetHashCode
  IL_006B: add
  IL_006C: ret
.end

.method 0x060011B0 Snapshot::Equals
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: isinst 0x0200035B  // Snapshot
  IL_0007: call 0x060011B1  // Snapshot::Equals
  IL_000C: ret
.end

.method 0x060011B1 Snapshot::Equals
.header 0x3013 3 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: beq.s IL_007B
  IL_0004: ldarg.1
  IL_0005: brfalse.s IL_0079
  IL_0007: ldarg.0
  IL_0008: call 0x060011A2  // Snapshot::get_EqualityContract
  IL_000D: ldarg.1
  IL_000E: callvirt 0x060011A2  // Snapshot::get_EqualityContract
  IL_0013: call 0x0A00017F  // System.Type::op_Equality
  IL_0018: brfalse.s IL_0079
  IL_001A: call 0x0A00017B  // ::get_Default
  IL_001F: ldarg.0
  IL_0020: ldfld 0x040012DF  // Snapshot::<ProjectKey>k__BackingField
  IL_0025: ldarg.1
  IL_0026: ldfld 0x040012DF  // Snapshot::<ProjectKey>k__BackingField
  IL_002B: callvirt 0x0A000180  // ::Equals
  IL_0030: brfalse.s IL_0079
  IL_0032: call 0x0A000B2E  // ::get_Default
  IL_0037: ldarg.0
  IL_0038: ldfld 0x040012E0  // Snapshot::<Forms>k__BackingField
  IL_003D: ldarg.1
  IL_003E: ldfld 0x040012E0  // Snapshot::<Forms>k__BackingField
  IL_0043: callvirt 0x0A000B30  // ::Equals
  IL_0048: brfalse.s IL_0079
  IL_004A: call 0x0A000A6C  // ::get_Default
  IL_004F: ldarg.0
  IL_0050: ldfld 0x040012E1  // Snapshot::<FileHashes>k__BackingField
  IL_0055: ldarg.1
  IL_0056: ldfld 0x040012E1  // Snapshot::<FileHashes>k__BackingField
  IL_005B: callvirt 0x0A000A6E  // ::Equals
  IL_0060: brfalse.s IL_0079
  IL_0062: call 0x0A000A68  // ::get_Default
  IL_0067: ldarg.0
  IL_0068: ldfld 0x040012E2  // Snapshot::<Timestamp>k__BackingField
  IL_006D: ldarg.1
  IL_006E: ldfld 0x040012E2  // Snapshot::<Timestamp>k__BackingField
  IL_0073: callvirt 0x0A000A6B  // ::Equals
  IL_0078: ret
  IL_0079: ldc.i4.0
  IL_007A: ret
  IL_007B: ldc.i4.1
  IL_007C: ret
.end

.method 0x060011B2 Snapshot::<Clone>$
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: newobj 0x060011B3  // Snapshot::.ctor
  IL_0006: ret
.end

.method 0x060011B3 Snapshot::.ctor
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x0A000008  // System.Object::.ctor
  IL_0006: ldarg.0
  IL_0007: ldarg.1
  IL_0008: ldfld 0x040012DF  // Snapshot::<ProjectKey>k__BackingField
  IL_000D: stfld 0x040012DF  // Snapshot::<ProjectKey>k__BackingField
  IL_0012: ldarg.0
  IL_0013: ldarg.1
  IL_0014: ldfld 0x040012E0  // Snapshot::<Forms>k__BackingField
  IL_0019: stfld 0x040012E0  // Snapshot::<Forms>k__BackingField
  IL_001E: ldarg.0
  IL_001F: ldarg.1
  IL_0020: ldfld 0x040012E1  // Snapshot::<FileHashes>k__BackingField
  IL_0025: stfld 0x040012E1  // Snapshot::<FileHashes>k__BackingField
  IL_002A: ldarg.0
  IL_002B: ldarg.1
  IL_002C: ldfld 0x040012E2  // Snapshot::<Timestamp>k__BackingField
  IL_0031: stfld 0x040012E2  // Snapshot::<Timestamp>k__BackingField
  IL_0036: ret
.end

.method 0x060011B4 Snapshot::Deconstruct
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: ldarg.0
  IL_0002: call 0x060011A3  // Snapshot::get_ProjectKey
  IL_0007: stind.ref
  IL_0008: ldarg.2
  IL_0009: ldarg.0
  IL_000A: call 0x060011A5  // Snapshot::get_Forms
  IL_000F: stind.ref
  IL_0010: ldarg.3
  IL_0011: ldarg.0
  IL_0012: call 0x060011A7  // Snapshot::get_FileHashes
  IL_0017: stind.ref
  IL_0018: ldarg.s 4
  IL_001A: ldarg.0
  IL_001B: call 0x060011A9  // Snapshot::get_Timestamp
  IL_0020: stind.i8
  IL_0021: ret
.end

.method 0x060011B5 <>c::.cctor
.header 0x2 8 0x0
  IL_0000: newobj 0x060011B6  // <>c::.ctor
  IL_0005: stsfld 0x040012E4  // <>c::<>9
  IL_000A: ret
.end

.method 0x060011B7 <>c::<SnapshotPath>b__4_0
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: call 0x0A0007FE  // System.Char::IsAsciiLetterOrDigit
  IL_0006: brtrue.s IL_0018
  IL_0008: ldarg.1
  IL_0009: ldc.i4.s 45
  IL_000B: beq.s IL_0016
  IL_000D: ldarg.1
  IL_000E: ldc.i4.s 95
  IL_0010: ceq
  IL_0012: ldc.i4.0
  IL_0013: ceq
  IL_0015: ret
  IL_0016: ldc.i4.0
  IL_0017: ret
  IL_0018: ldc.i4.0
  IL_0019: ret
.end

.method 0x060011B8 <>c::<Save>b__8_0
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: callvirt 0x0A0003A6  // ::get_Count
  IL_0006: ldc.i4.0
  IL_0007: ceq
  IL_0009: ret
.end

.method 0x060011BB <>c__DisplayClass8_0::<Save>b__1
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: ldarg.0
  IL_0002: ldfld 0x040012E8  // <>c__DisplayClass8_0::snapshot
  IL_0007: ldnull
  IL_0008: call 0x2B00057E  // System.Text.Json.JsonSerializer::Serialize
  IL_000D: ret
.end
