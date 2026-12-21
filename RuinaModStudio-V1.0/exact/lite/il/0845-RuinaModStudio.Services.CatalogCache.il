
.method 0x06001158 RuinaModStudio.Services.CatalogCache::get_Reused
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x040012C2  // RuinaModStudio.Services.CatalogCache::<Reused>k__BackingField
  IL_0006: ret
.end

.method 0x06001159 RuinaModStudio.Services.CatalogCache::set_Reused
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x040012C2  // RuinaModStudio.Services.CatalogCache::<Reused>k__BackingField
  IL_0007: ret
.end

.method 0x0600115A RuinaModStudio.Services.CatalogCache::get_Details
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x040012C3  // RuinaModStudio.Services.CatalogCache::<Details>k__BackingField
  IL_0006: ret
.end

.method 0x0600115B RuinaModStudio.Services.CatalogCache::set_Details
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x040012C3  // RuinaModStudio.Services.CatalogCache::<Details>k__BackingField
  IL_0007: ret
.end

.method 0x0600115C RuinaModStudio.Services.CatalogCache::get_Snapshot
.header 0x2 8 0x0
  IL_0000: call 0x060018F0  // RuinaModStudio.Services.UserDataFile::get_StudioDirectory
  IL_0005: ldstr 0x70020B19  // "Cache"
  IL_000A: ldstr 0x70020B25  // "catalog-v2.json"
  IL_000F: call 0x0A000474  // System.IO.Path::Combine
  IL_0014: ret
.end

.method 0x0600115D RuinaModStudio.Services.CatalogCache::Find
.header 0x3013 3 0x11000498
  IL_0000: ldarg.0
  IL_0001: ldfld 0x040012BD  // RuinaModStudio.Services.CatalogCache::_documents
  IL_0006: ldarg.1
  IL_0007: ldloca.s 0
  IL_0009: callvirt 0x0A000B01  // ::TryGetValue
  IL_000E: brfalse.s IL_002D
  IL_0010: ldarg.2
  IL_0011: call 0x0A0007FC  // System.Security.Cryptography.SHA256::HashData
  IL_0016: call 0x0A00045C  // ::op_Implicit
  IL_001B: ldloc.0
  IL_001C: ldfld 0x0A000B02  // ::Item1
  IL_0021: call 0x0A00045C  // ::op_Implicit
  IL_0026: call 0x2B000147  // System.MemoryExtensions::SequenceEqual
  IL_002B: brtrue.s IL_002F
  IL_002D: ldnull
  IL_002E: ret
  IL_002F: ldarg.0
  IL_0030: call 0x06001158  // RuinaModStudio.Services.CatalogCache::get_Reused
  IL_0035: stloc.1
  IL_0036: ldarg.0
  IL_0037: ldloc.1
  IL_0038: ldc.i4.1
  IL_0039: add
  IL_003A: call 0x06001159  // RuinaModStudio.Services.CatalogCache::set_Reused
  IL_003F: ldloc.0
  IL_0040: ldfld 0x0A000B03  // ::Item2
  IL_0045: ret
.end

.method 0x0600115E RuinaModStudio.Services.CatalogCache::Keep
.header 0x3013 5 0x11000499
  IL_0000: ldarg.0
  IL_0001: ldfld 0x040012BD  // RuinaModStudio.Services.CatalogCache::_documents
  IL_0006: ldarg.1
  IL_0007: ldloca.s 0
  IL_0009: callvirt 0x0A000B04  // ::Remove
  IL_000E: brfalse.s IL_0024
  IL_0010: ldarg.0
  IL_0011: ldarg.0
  IL_0012: ldfld 0x040012C1  // RuinaModStudio.Services.CatalogCache::_bytes
  IL_0017: ldloc.0
  IL_0018: ldfld 0x0A000B05  // ::Item3
  IL_001D: conv.i8
  IL_001E: sub
  IL_001F: stfld 0x040012C1  // RuinaModStudio.Services.CatalogCache::_bytes
  IL_0024: ldarg.0
  IL_0025: ldfld 0x040012C1  // RuinaModStudio.Services.CatalogCache::_bytes
  IL_002A: ldarg.2
  IL_002B: ldlen
  IL_002C: conv.i4
  IL_002D: conv.i8
  IL_002E: add
  IL_002F: ldc.i4 25165824
  IL_0034: conv.i8
  IL_0035: ble.s IL_0038
  IL_0037: ret
  IL_0038: ldarg.0
  IL_0039: ldfld 0x040012BD  // RuinaModStudio.Services.CatalogCache::_documents
  IL_003E: ldarg.1
  IL_003F: ldarg.2
  IL_0040: call 0x0A0007FC  // System.Security.Cryptography.SHA256::HashData
  IL_0045: ldarg.3
  IL_0046: ldarg.2
  IL_0047: ldlen
  IL_0048: conv.i4
  IL_0049: newobj 0x0A000B06  // ::.ctor
  IL_004E: callvirt 0x0A000B07  // ::set_Item
  IL_0053: ldarg.0
  IL_0054: ldarg.0
  IL_0055: ldfld 0x040012C1  // RuinaModStudio.Services.CatalogCache::_bytes
  IL_005A: ldarg.2
  IL_005B: ldlen
  IL_005C: conv.i4
  IL_005D: conv.i8
  IL_005E: add
  IL_005F: stfld 0x040012C1  // RuinaModStudio.Services.CatalogCache::_bytes
  IL_0064: ret
.end

.method 0x0600115F RuinaModStudio.Services.CatalogCache::Load
.header 0x3013 5 0x1100049a
  IL_0000: ldloca.s 0
  IL_0002: ldarg.s 5
  IL_0004: stfld 0x040012CC  // <>c__DisplayClass17_0::includeMedia
  IL_0009: ldarga.s 3
  IL_000B: call 0x0A00075C  // System.Threading.CancellationToken::ThrowIfCancellationRequested
  IL_0010: ldarg.s 4
  IL_0012: brfalse.s IL_001C
  IL_0014: ldarg.s 4
  IL_0016: ldarg.3
  IL_0017: call 0x0A000B08  // System.Threading.ManualResetEventSlim::Wait
  IL_001C: ldarg.0
  IL_001D: ldc.i4.0
  IL_001E: call 0x06001159  // RuinaModStudio.Services.CatalogCache::set_Reused
  IL_0023: ldarg.1
  IL_0024: call 0x0A0000DA  // System.IO.Path::GetFullPath
  IL_0029: starg.s 1
  IL_002B: ldarg.2
  IL_002C: brtrue.s IL_00AB
  IL_002E: ldarg.0
  IL_002F: ldfld 0x040012BE  // RuinaModStudio.Services.CatalogCache::_source
  IL_0034: ldarg.1
  IL_0035: call 0x0A0002BE  // System.String::op_Inequality
  IL_003A: brtrue.s IL_004A
  IL_003C: ldarg.0
  IL_003D: ldfld 0x040012C1  // RuinaModStudio.Services.CatalogCache::_bytes
  IL_0042: ldc.i4 25165824
  IL_0047: conv.i8
  IL_0048: blt.s IL_005D
  IL_004A: ldarg.0
  IL_004B: ldfld 0x040012BD  // RuinaModStudio.Services.CatalogCache::_documents
  IL_0050: callvirt 0x0A000B09  // ::Clear
  IL_0055: ldarg.0
  IL_0056: ldc.i4.0
  IL_0057: conv.i8
  IL_0058: stfld 0x040012C1  // RuinaModStudio.Services.CatalogCache::_bytes
  IL_005D: ldarg.0
  IL_005E: ldarg.1
  IL_005F: stfld 0x040012BE  // RuinaModStudio.Services.CatalogCache::_source
  IL_0064: ldarg.1
  IL_0065: ldarg.3
  IL_0066: ldarg.0
  IL_0067: ldarg.s 4
  IL_0069: call 0x060012F5  // RuinaModStudio.Services.GameCatalog::FromMod
  IL_006E: ldarg.0
  IL_006F: ldloca.s 3
  IL_0071: ldc.i4.s 11
  IL_0073: ldc.i4.1
  IL_0074: call 0x0A0000C7  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::.ctor
  IL_0079: ldloca.s 3
  IL_007B: ldstr 0x70020B45  // "复用 "
  IL_0080: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_0085: ldloca.s 3
  IL_0087: ldarg.0
  IL_0088: call 0x06001158  // RuinaModStudio.Services.CatalogCache::get_Reused
  IL_008D: call 0x2B000006  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_0092: ldloca.s 3
  IL_0094: ldstr 0x70020B4D  // " 份未变化的文档"
  IL_0099: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_009E: ldloca.s 3
  IL_00A0: call 0x0A0000CE  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::ToStringAndClear
  IL_00A5: call 0x0600115B  // RuinaModStudio.Services.CatalogCache::set_Details
  IL_00AA: ret
  IL_00AB: ldloca.s 0
  IL_00AD: ldarg.1
  IL_00AE: ldstr 0x70020B5F  // "LibraryOfRuina_Data"
  IL_00B3: call 0x0A00010B  // System.IO.Path::Combine
  IL_00B8: stfld 0x040012CD  // <>c__DisplayClass17_0::dir
  IL_00BD: ldloca.s 0
  IL_00BF: call 0x06001163  // RuinaModStudio.Services.CatalogCache::<Load>g__Stamp|17_0
  IL_00C4: stloc.1
  IL_00C5: ldarg.0
  IL_00C6: ldfld 0x040012BF  // RuinaModStudio.Services.CatalogCache::_gameStamp
  IL_00CB: ldloc.1
  IL_00CC: call 0x0A000062  // System.String::op_Equality
  IL_00D1: brfalse.s IL_00F3
  IL_00D3: ldarg.0
  IL_00D4: ldfld 0x040012C0  // RuinaModStudio.Services.CatalogCache::_game
  IL_00D9: ldnull
  IL_00DA: call 0x060012E9  // RuinaModStudio.Services.CatalogResult::op_Inequality
  IL_00DF: brfalse.s IL_00F3
  IL_00E1: ldarg.0
  IL_00E2: ldstr 0x70020B87  // "复用原版索引"
  IL_00E7: call 0x0600115B  // RuinaModStudio.Services.CatalogCache::set_Details
  IL_00EC: ldarg.0
  IL_00ED: ldfld 0x040012C0  // RuinaModStudio.Services.CatalogCache::_game
  IL_00F2: ret
  IL_00F3: ldarg.1
  IL_00F4: ldarg.3
  IL_00F5: ldarg.s 4
  IL_00F7: ldloc.0
  IL_00F8: ldfld 0x040012CC  // <>c__DisplayClass17_0::includeMedia
  IL_00FD: call 0x060012F4  // RuinaModStudio.Services.GameCatalog::Read
  IL_0102: stloc.2
  IL_0103: ldarga.s 3
  IL_0105: call 0x0A00075C  // System.Threading.CancellationToken::ThrowIfCancellationRequested
  IL_010A: ldloc.1
  IL_010B: ldloca.s 0
  IL_010D: call 0x06001163  // RuinaModStudio.Services.CatalogCache::<Load>g__Stamp|17_0
  IL_0112: call 0x0A0002BE  // System.String::op_Inequality
  IL_0117: brfalse.s IL_0124
  IL_0119: ldstr 0x70020B95  // "原版文件发生变化，请重新读取。"
  IL_011E: newobj 0x0A00031A  // System.IO.IOException::.ctor
  IL_0123: throw
  IL_0124: ldarg.0
  IL_0125: ldstr 0x70020BB5  // "已更新原版索引"
  IL_012A: call 0x0600115B  // RuinaModStudio.Services.CatalogCache::set_Details
  IL_012F: ldarg.0
  IL_0130: ldloc.1
  IL_0131: stfld 0x040012BF  // RuinaModStudio.Services.CatalogCache::_gameStamp
  IL_0136: ldarg.0
  IL_0137: ldloc.2
  IL_0138: dup
  IL_0139: stloc.s 4
  IL_013B: stfld 0x040012C0  // RuinaModStudio.Services.CatalogCache::_game
  IL_0140: ldloc.s 4
  IL_0142: ret
.end

.method 0x06001160 RuinaModStudio.Services.CatalogCache::Save
.header 0x3013 3 0x1100049b
  IL_0000: newobj 0x0600117E  // <>c__DisplayClass19_0::.ctor
  IL_0005: stloc.0
  IL_0006: ldloc.0
  IL_0007: ldarg.0
  IL_0008: stfld 0x040012CE  // <>c__DisplayClass19_0::game
  IL_000D: ldloc.0
  IL_000E: ldarg.1
  IL_000F: stfld 0x040012CF  // <>c__DisplayClass19_0::label
  IL_0014: ldloc.0
  IL_0015: ldarg.2
  IL_0016: stfld 0x040012D0  // <>c__DisplayClass19_0::result
  IL_001B: call 0x0600115C  // RuinaModStudio.Services.CatalogCache::get_Snapshot
  IL_0020: ldloc.0
  IL_0021: ldftn 0x0600117F  // <>c__DisplayClass19_0::<Save>b__0
  IL_0027: newobj 0x0A0002FE  // ::.ctor
  IL_002C: ldc.i4.1
  IL_002D: call 0x060018F4  // RuinaModStudio.Services.UserDataFile::Write
  IL_0032: ret
.end

.method 0x06001161 RuinaModStudio.Services.CatalogCache::Open
.header 0x301b 4 0x1100049c
  IL_0000: call 0x0600115C  // RuinaModStudio.Services.CatalogCache::get_Snapshot
  IL_0005: call 0x0A0002FD  // System.IO.File::OpenRead
  IL_000A: stloc.0
  IL_000B: ldloc.0
  IL_000C: callvirt 0x0A0008D5  // System.IO.Stream::get_Length
  IL_0011: ldc.i4 100663296
  IL_0016: conv.i8
  IL_0017: bgt.s IL_0047
  IL_0019: ldloc.0
  IL_001A: ldnull
  IL_001B: call 0x2B00056E  // System.Text.Json.JsonSerializer::Deserialize
  IL_0020: stloc.1
  IL_0021: ldloc.1
  IL_0022: brfalse.s IL_0047
  IL_0024: ldloc.1
  IL_0025: callvirt 0x06001166  // Saved::get_Format
  IL_002A: ldc.i4.2
  IL_002B: bne.un.s IL_0047
  IL_002D: ldloc.1
  IL_002E: callvirt 0x0600116E  // Saved::get_Index
  IL_0033: stloc.2
  IL_0034: ldloc.2
  IL_0035: brfalse.s IL_0047
  IL_0037: ldloc.2
  IL_0038: callvirt 0x060012E1  // RuinaModStudio.Services.CatalogResult::get_Items
  IL_003D: brfalse.s IL_0047
  IL_003F: ldloc.2
  IL_0040: callvirt 0x060012E5  // RuinaModStudio.Services.CatalogResult::get_Issues
  IL_0045: brtrue.s IL_0052
  IL_0047: ldstr 0x70020BC5  // "离线索引无效，请重新保存。"
  IL_004C: newobj 0x0A0001F7  // System.IO.InvalidDataException::.ctor
  IL_0051: throw
  IL_0052: ldloc.2
  IL_0053: callvirt 0x060012E1  // RuinaModStudio.Services.CatalogResult::get_Items
  IL_0058: callvirt 0x0A000B0A  // ::GetEnumerator
  IL_005D: stloc.3
  IL_005E: br IL_0113
  IL_0063: ldloca.s 3
  IL_0065: call 0x0A000B0B  // ::get_Current
  IL_006A: stloc.s 4
  IL_006C: ldarga.s 0
  IL_006E: call 0x0A00075C  // System.Threading.CancellationToken::ThrowIfCancellationRequested
  IL_0073: ldloc.s 4
  IL_0075: brfalse.s IL_00AD
  IL_0077: ldloc.s 4
  IL_0079: callvirt 0x060012C8  // RuinaModStudio.Services.CatalogItem::get_Id
  IL_007E: brfalse.s IL_00AD
  IL_0080: ldloc.s 4
  IL_0082: callvirt 0x060012C6  // RuinaModStudio.Services.CatalogItem::get_Kind
  IL_0087: brfalse.s IL_00AD
  IL_0089: ldloc.s 4
  IL_008B: callvirt 0x060012CA  // RuinaModStudio.Services.CatalogItem::get_Name
  IL_0090: brfalse.s IL_00AD
  IL_0092: ldloc.s 4
  IL_0094: callvirt 0x060012CE  // RuinaModStudio.Services.CatalogItem::get_Source
  IL_0099: brfalse.s IL_00AD
  IL_009B: ldloc.s 4
  IL_009D: callvirt 0x060012CC  // RuinaModStudio.Services.CatalogItem::get_Summary
  IL_00A2: brfalse.s IL_00AD
  IL_00A4: ldloc.s 4
  IL_00A6: callvirt 0x060012D0  // RuinaModStudio.Services.CatalogItem::get_Xml
  IL_00AB: brtrue.s IL_00B8
  IL_00AD: ldstr 0x70020BE1  // "离线条目不完整。"
  IL_00B2: newobj 0x0A0001F7  // System.IO.InvalidDataException::.ctor
  IL_00B7: throw
  IL_00B8: ldloc.s 4
  IL_00BA: callvirt 0x060012D0  // RuinaModStudio.Services.CatalogItem::get_Xml
  IL_00BF: ldstr 0x700037B0  // "<Asset/>"
  IL_00C4: call 0x0A000062  // System.String::op_Equality
  IL_00C9: brtrue.s IL_0113
  IL_00CB: ldloc.s 4
  IL_00CD: callvirt 0x060012D0  // RuinaModStudio.Services.CatalogItem::get_Xml
  IL_00D2: newobj 0x0A0001F3  // System.IO.StringReader::.ctor
  IL_00D7: newobj 0x0A000A3A  // System.Xml.XmlReaderSettings::.ctor
  IL_00DC: dup
  IL_00DD: ldc.i4.0
  IL_00DE: callvirt 0x0A000A3B  // System.Xml.XmlReaderSettings::set_DtdProcessing
  IL_00E3: dup
  IL_00E4: ldnull
  IL_00E5: callvirt 0x0A000A3D  // System.Xml.XmlReaderSettings::set_XmlResolver
  IL_00EA: dup
  IL_00EB: ldc.i4 16777216
  IL_00F0: conv.i8
  IL_00F1: callvirt 0x0A000A3C  // System.Xml.XmlReaderSettings::set_MaxCharactersInDocument
  IL_00F6: call 0x0A000B0C  // System.Xml.XmlReader::Create
  IL_00FB: stloc.s 5
  IL_00FD: ldloc.s 5
  IL_00FF: call 0x0A000A3F  // System.Xml.Linq.XElement::Load
  IL_0104: pop
  IL_0105: leave.s IL_0113
  IL_0107: ldloc.s 5
  IL_0109: brfalse.s IL_0112
  IL_010B: ldloc.s 5
  IL_010D: callvirt 0x0A00005F  // System.IDisposable::Dispose
  IL_0112: endfinally
  IL_0113: ldloca.s 3
  IL_0115: call 0x0A000B0D  // ::MoveNext
  IL_011A: brtrue IL_0063
  IL_011F: leave.s IL_012F
  IL_0121: ldloca.s 3
  IL_0123: constrained. 0x1B00035C
  IL_0129: callvirt 0x0A00005F  // System.IDisposable::Dispose
  IL_012E: endfinally
  IL_012F: ldloc.1
  IL_0130: callvirt 0x06001168  // Saved::get_Game
  IL_0135: ldc.i4.8
  IL_0136: ldc.i4.2
  IL_0137: newobj 0x0A0000C7  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::.ctor
  IL_013C: stloc.s 6
  IL_013E: ldloca.s 6
  IL_0140: ldstr 0x70020BF3  // "离线 · "
  IL_0145: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_014A: ldloca.s 6
  IL_014C: ldloc.1
  IL_014D: callvirt 0x0600116A  // Saved::get_Label
  IL_0152: call 0x0A0000CB  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_0157: ldloca.s 6
  IL_0159: ldstr 0x7000240C  // " · "
  IL_015E: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_0163: ldloca.s 6
  IL_0165: ldloc.1
  IL_0166: callvirt 0x0600116C  // Saved::get_SavedAt
  IL_016B: ldstr 0x70017CAA  // "MM-dd HH:mm"
  IL_0170: call 0x2B000004  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_0175: ldloca.s 6
  IL_0177: call 0x0A0000CE  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::ToStringAndClear
  IL_017C: ldloc.2
  IL_017D: newobj 0x0A00075F  // ::.ctor
  IL_0182: stloc.s 7
  IL_0184: leave.s IL_0190
  IL_0186: ldloc.0
  IL_0187: brfalse.s IL_018F
  IL_0189: ldloc.0
  IL_018A: callvirt 0x0A00005F  // System.IDisposable::Dispose
  IL_018F: endfinally
  IL_0190: ldloc.s 7
  IL_0192: ret
.eh.fat 2 253 10 263 12 0
.eh.fat 2 94 195 289 14 0
.eh.fat 2 11 379 390 10 0
.end

.method 0x06001162 RuinaModStudio.Services.CatalogCache::.ctor
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: newobj 0x0A000B0E  // ::.ctor
  IL_0006: stfld 0x040012BD  // RuinaModStudio.Services.CatalogCache::_documents
  IL_000B: ldarg.0
  IL_000C: ldstr 0x700012C1  // ""
  IL_0011: stfld 0x040012C3  // RuinaModStudio.Services.CatalogCache::<Details>k__BackingField
  IL_0016: ldarg.0
  IL_0017: call 0x0A000008  // System.Object::.ctor
  IL_001C: ret
.end

.method 0x06001163 RuinaModStudio.Services.CatalogCache::<Load>g__Stamp|17_0
.header 0x3013 6 0x0
  IL_0000: ldarg.0
  IL_0001: ldflda 0x040012CC  // <>c__DisplayClass17_0::includeMedia
  IL_0006: call 0x0A0002EE  // System.Boolean::ToString
  IL_000B: ldstr 0x7000210B  // "|"
  IL_0010: ldstr 0x7000210B  // "|"
  IL_0015: ldarg.0
  IL_0016: ldfld 0x040012CD  // <>c__DisplayClass17_0::dir
  IL_001B: ldarg.0
  IL_001C: ldfld 0x040012CC  // <>c__DisplayClass17_0::includeMedia
  IL_0021: brtrue.s IL_002A
  IL_0023: ldstr 0x70020BFF  // "resources.assets"
  IL_0028: br.s IL_002F
  IL_002A: ldstr 0x70020C21  // "*.assets"
  IL_002F: call 0x0A0009E5  // System.IO.Directory::EnumerateFiles
  IL_0034: call 0x0A000241  // System.StringComparer::get_OrdinalIgnoreCase
  IL_0039: call 0x2B0001C9  // System.Linq.Enumerable::Order
  IL_003E: ldsfld 0x040012CA  // <>c::<>9__17_1
  IL_0043: dup
  IL_0044: brtrue.s IL_005D
  IL_0046: pop
  IL_0047: ldsfld 0x040012C9  // <>c::<>9
  IL_004C: ldftn 0x0600117C  // <>c::<Load>b__17_1
  IL_0052: newobj 0x0A000B0F  // ::.ctor
  IL_0057: dup
  IL_0058: stsfld 0x040012CA  // <>c::<>9__17_1
  IL_005D: call 0x2B00056F  // System.Linq.Enumerable::Select
  IL_0062: ldsfld 0x040012CB  // <>c::<>9__17_2
  IL_0067: dup
  IL_0068: brtrue.s IL_0081
  IL_006A: pop
  IL_006B: ldsfld 0x040012C9  // <>c::<>9
  IL_0070: ldftn 0x0600117D  // <>c::<Load>b__17_2
  IL_0076: newobj 0x0A000B10  // ::.ctor
  IL_007B: dup
  IL_007C: stsfld 0x040012CB  // <>c::<>9__17_2
  IL_0081: call 0x2B000570  // System.Linq.Enumerable::Select
  IL_0086: call 0x0A0001EE  // System.String::Join
  IL_008B: call 0x0A00016E  // System.String::Concat
  IL_0090: ret
.end

.method 0x06001164 Saved::.ctor
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x040012C4  // Saved::<Format>k__BackingField
  IL_0007: ldarg.0
  IL_0008: ldarg.2
  IL_0009: stfld 0x040012C5  // Saved::<Game>k__BackingField
  IL_000E: ldarg.0
  IL_000F: ldarg.3
  IL_0010: stfld 0x040012C6  // Saved::<Label>k__BackingField
  IL_0015: ldarg.0
  IL_0016: ldarg.s 4
  IL_0018: stfld 0x040012C7  // Saved::<SavedAt>k__BackingField
  IL_001D: ldarg.0
  IL_001E: ldarg.s 5
  IL_0020: stfld 0x040012C8  // Saved::<Index>k__BackingField
  IL_0025: ldarg.0
  IL_0026: call 0x0A000008  // System.Object::.ctor
  IL_002B: ret
.end

.method 0x06001165 Saved::get_EqualityContract
.header 0x2 8 0x0
  IL_0000: ldtoken 0x0200034E  // Saved
  IL_0005: call 0x0A000083  // System.Type::GetTypeFromHandle
  IL_000A: ret
.end

.method 0x06001166 Saved::get_Format
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x040012C4  // Saved::<Format>k__BackingField
  IL_0006: ret
.end

.method 0x06001167 Saved::set_Format
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x040012C4  // Saved::<Format>k__BackingField
  IL_0007: ret
.end

.method 0x06001168 Saved::get_Game
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x040012C5  // Saved::<Game>k__BackingField
  IL_0006: ret
.end

.method 0x06001169 Saved::set_Game
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x040012C5  // Saved::<Game>k__BackingField
  IL_0007: ret
.end

.method 0x0600116A Saved::get_Label
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x040012C6  // Saved::<Label>k__BackingField
  IL_0006: ret
.end

.method 0x0600116B Saved::set_Label
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x040012C6  // Saved::<Label>k__BackingField
  IL_0007: ret
.end

.method 0x0600116C Saved::get_SavedAt
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x040012C7  // Saved::<SavedAt>k__BackingField
  IL_0006: ret
.end

.method 0x0600116D Saved::set_SavedAt
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x040012C7  // Saved::<SavedAt>k__BackingField
  IL_0007: ret
.end

.method 0x0600116E Saved::get_Index
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x040012C8  // Saved::<Index>k__BackingField
  IL_0006: ret
.end

.method 0x0600116F Saved::set_Index
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x040012C8  // Saved::<Index>k__BackingField
  IL_0007: ret
.end

.method 0x06001170 Saved::ToString
.header 0x3013 2 0x1100001c
  IL_0000: newobj 0x0A000174  // System.Text.StringBuilder::.ctor
  IL_0005: stloc.0
  IL_0006: ldloc.0
  IL_0007: ldstr 0x70020C33  // "Saved"
  IL_000C: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0011: pop
  IL_0012: ldloc.0
  IL_0013: ldstr 0x7000189D  // " { "
  IL_0018: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_001D: pop
  IL_001E: ldarg.0
  IL_001F: ldloc.0
  IL_0020: call 0x06001171  // Saved::PrintMembers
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

.method 0x06001171 Saved::PrintMembers
.header 0x3013 2 0x1100049d
  IL_0000: call 0x0A000177  // System.Runtime.CompilerServices.RuntimeHelpers::EnsureSufficientExecutionStack
  IL_0005: ldarg.1
  IL_0006: ldstr 0x7001F0C2  // "Format = "
  IL_000B: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0010: pop
  IL_0011: ldarg.1
  IL_0012: ldarg.0
  IL_0013: call 0x06001166  // Saved::get_Format
  IL_0018: stloc.0
  IL_0019: ldloca.s 0
  IL_001B: constrained. 0x01000071  // System.Int32
  IL_0021: callvirt 0x0A00001C  // System.Object::ToString
  IL_0026: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_002B: pop
  IL_002C: ldarg.1
  IL_002D: ldstr 0x70020C3F  // ", Game = "
  IL_0032: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0037: pop
  IL_0038: ldarg.1
  IL_0039: ldarg.0
  IL_003A: call 0x06001168  // Saved::get_Game
  IL_003F: stloc.1
  IL_0040: ldloca.s 1
  IL_0042: constrained. 0x010000D4  // System.Boolean
  IL_0048: callvirt 0x0A00001C  // System.Object::ToString
  IL_004D: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0052: pop
  IL_0053: ldarg.1
  IL_0054: ldstr 0x7000DFDA  // ", Label = "
  IL_0059: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_005E: pop
  IL_005F: ldarg.1
  IL_0060: ldarg.0
  IL_0061: call 0x0600116A  // Saved::get_Label
  IL_0066: callvirt 0x0A000178  // System.Text.StringBuilder::Append
  IL_006B: pop
  IL_006C: ldarg.1
  IL_006D: ldstr 0x70020C53  // ", SavedAt = "
  IL_0072: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0077: pop
  IL_0078: ldarg.1
  IL_0079: ldarg.0
  IL_007A: call 0x0600116C  // Saved::get_SavedAt
  IL_007F: stloc.2
  IL_0080: ldloca.s 2
  IL_0082: constrained. 0x0100006D  // System.DateTime
  IL_0088: callvirt 0x0A00001C  // System.Object::ToString
  IL_008D: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0092: pop
  IL_0093: ldarg.1
  IL_0094: ldstr 0x70020C6D  // ", Index = "
  IL_0099: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_009E: pop
  IL_009F: ldarg.1
  IL_00A0: ldarg.0
  IL_00A1: call 0x0600116E  // Saved::get_Index
  IL_00A6: callvirt 0x0A000178  // System.Text.StringBuilder::Append
  IL_00AB: pop
  IL_00AC: ldc.i4.1
  IL_00AD: ret
.end

.method 0x06001172 Saved::op_Inequality
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: call 0x06001173  // Saved::op_Equality
  IL_0007: ldc.i4.0
  IL_0008: ceq
  IL_000A: ret
.end

.method 0x06001173 Saved::op_Equality
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: beq.s IL_0011
  IL_0004: ldarg.0
  IL_0005: brfalse.s IL_000F
  IL_0007: ldarg.0
  IL_0008: ldarg.1
  IL_0009: callvirt 0x06001176  // Saved::Equals
  IL_000E: ret
  IL_000F: ldc.i4.0
  IL_0010: ret
  IL_0011: ldc.i4.1
  IL_0012: ret
.end

.method 0x06001174 Saved::GetHashCode
.header 0x3013 3 0x0
  IL_0000: call 0x0A000179  // ::get_Default
  IL_0005: ldarg.0
  IL_0006: call 0x06001165  // Saved::get_EqualityContract
  IL_000B: callvirt 0x0A00017A  // ::GetHashCode
  IL_0010: ldc.i4 -1521134295
  IL_0015: mul
  IL_0016: call 0x0A000894  // ::get_Default
  IL_001B: ldarg.0
  IL_001C: ldfld 0x040012C4  // Saved::<Format>k__BackingField
  IL_0021: callvirt 0x0A000895  // ::GetHashCode
  IL_0026: add
  IL_0027: ldc.i4 -1521134295
  IL_002C: mul
  IL_002D: call 0x0A000896  // ::get_Default
  IL_0032: ldarg.0
  IL_0033: ldfld 0x040012C5  // Saved::<Game>k__BackingField
  IL_0038: callvirt 0x0A000897  // ::GetHashCode
  IL_003D: add
  IL_003E: ldc.i4 -1521134295
  IL_0043: mul
  IL_0044: call 0x0A00017B  // ::get_Default
  IL_0049: ldarg.0
  IL_004A: ldfld 0x040012C6  // Saved::<Label>k__BackingField
  IL_004F: callvirt 0x0A00017C  // ::GetHashCode
  IL_0054: add
  IL_0055: ldc.i4 -1521134295
  IL_005A: mul
  IL_005B: call 0x0A000A66  // ::get_Default
  IL_0060: ldarg.0
  IL_0061: ldfld 0x040012C7  // Saved::<SavedAt>k__BackingField
  IL_0066: callvirt 0x0A000A67  // ::GetHashCode
  IL_006B: add
  IL_006C: ldc.i4 -1521134295
  IL_0071: mul
  IL_0072: call 0x0A000B11  // ::get_Default
  IL_0077: ldarg.0
  IL_0078: ldfld 0x040012C8  // Saved::<Index>k__BackingField
  IL_007D: callvirt 0x0A000B12  // ::GetHashCode
  IL_0082: add
  IL_0083: ret
.end

.method 0x06001175 Saved::Equals
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: isinst 0x0200034E  // Saved
  IL_0007: call 0x06001176  // Saved::Equals
  IL_000C: ret
.end

.method 0x06001176 Saved::Equals
.header 0x3013 3 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: beq IL_0099
  IL_0007: ldarg.1
  IL_0008: brfalse IL_0097
  IL_000D: ldarg.0
  IL_000E: call 0x06001165  // Saved::get_EqualityContract
  IL_0013: ldarg.1
  IL_0014: callvirt 0x06001165  // Saved::get_EqualityContract
  IL_0019: call 0x0A00017F  // System.Type::op_Equality
  IL_001E: brfalse.s IL_0097
  IL_0020: call 0x0A000894  // ::get_Default
  IL_0025: ldarg.0
  IL_0026: ldfld 0x040012C4  // Saved::<Format>k__BackingField
  IL_002B: ldarg.1
  IL_002C: ldfld 0x040012C4  // Saved::<Format>k__BackingField
  IL_0031: callvirt 0x0A000899  // ::Equals
  IL_0036: brfalse.s IL_0097
  IL_0038: call 0x0A000896  // ::get_Default
  IL_003D: ldarg.0
  IL_003E: ldfld 0x040012C5  // Saved::<Game>k__BackingField
  IL_0043: ldarg.1
  IL_0044: ldfld 0x040012C5  // Saved::<Game>k__BackingField
  IL_0049: callvirt 0x0A00089A  // ::Equals
  IL_004E: brfalse.s IL_0097
  IL_0050: call 0x0A00017B  // ::get_Default
  IL_0055: ldarg.0
  IL_0056: ldfld 0x040012C6  // Saved::<Label>k__BackingField
  IL_005B: ldarg.1
  IL_005C: ldfld 0x040012C6  // Saved::<Label>k__BackingField
  IL_0061: callvirt 0x0A000180  // ::Equals
  IL_0066: brfalse.s IL_0097
  IL_0068: call 0x0A000A66  // ::get_Default
  IL_006D: ldarg.0
  IL_006E: ldfld 0x040012C7  // Saved::<SavedAt>k__BackingField
  IL_0073: ldarg.1
  IL_0074: ldfld 0x040012C7  // Saved::<SavedAt>k__BackingField
  IL_0079: callvirt 0x0A000A6A  // ::Equals
  IL_007E: brfalse.s IL_0097
  IL_0080: call 0x0A000B11  // ::get_Default
  IL_0085: ldarg.0
  IL_0086: ldfld 0x040012C8  // Saved::<Index>k__BackingField
  IL_008B: ldarg.1
  IL_008C: ldfld 0x040012C8  // Saved::<Index>k__BackingField
  IL_0091: callvirt 0x0A000B13  // ::Equals
  IL_0096: ret
  IL_0097: ldc.i4.0
  IL_0098: ret
  IL_0099: ldc.i4.1
  IL_009A: ret
.end

.method 0x06001177 Saved::<Clone>$
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: newobj 0x06001178  // Saved::.ctor
  IL_0006: ret
.end

.method 0x06001178 Saved::.ctor
.header 0x3013 2 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x0A000008  // System.Object::.ctor
  IL_0006: ldarg.0
  IL_0007: ldarg.1
  IL_0008: ldfld 0x040012C4  // Saved::<Format>k__BackingField
  IL_000D: stfld 0x040012C4  // Saved::<Format>k__BackingField
  IL_0012: ldarg.0
  IL_0013: ldarg.1
  IL_0014: ldfld 0x040012C5  // Saved::<Game>k__BackingField
  IL_0019: stfld 0x040012C5  // Saved::<Game>k__BackingField
  IL_001E: ldarg.0
  IL_001F: ldarg.1
  IL_0020: ldfld 0x040012C6  // Saved::<Label>k__BackingField
  IL_0025: stfld 0x040012C6  // Saved::<Label>k__BackingField
  IL_002A: ldarg.0
  IL_002B: ldarg.1
  IL_002C: ldfld 0x040012C7  // Saved::<SavedAt>k__BackingField
  IL_0031: stfld 0x040012C7  // Saved::<SavedAt>k__BackingField
  IL_0036: ldarg.0
  IL_0037: ldarg.1
  IL_0038: ldfld 0x040012C8  // Saved::<Index>k__BackingField
  IL_003D: stfld 0x040012C8  // Saved::<Index>k__BackingField
  IL_0042: ret
.end

.method 0x06001179 Saved::Deconstruct
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: ldarg.0
  IL_0002: call 0x06001166  // Saved::get_Format
  IL_0007: stind.i4
  IL_0008: ldarg.2
  IL_0009: ldarg.0
  IL_000A: call 0x06001168  // Saved::get_Game
  IL_000F: stind.i1
  IL_0010: ldarg.3
  IL_0011: ldarg.0
  IL_0012: call 0x0600116A  // Saved::get_Label
  IL_0017: stind.ref
  IL_0018: ldarg.s 4
  IL_001A: ldarg.0
  IL_001B: call 0x0600116C  // Saved::get_SavedAt
  IL_0020: stobj 0x0100006D  // System.DateTime
  IL_0025: ldarg.s 5
  IL_0027: ldarg.0
  IL_0028: call 0x0600116E  // Saved::get_Index
  IL_002D: stind.ref
  IL_002E: ret
.end

.method 0x0600117A <>c::.cctor
.header 0x2 8 0x0
  IL_0000: newobj 0x0600117B  // <>c::.ctor
  IL_0005: stsfld 0x040012C9  // <>c::<>9
  IL_000A: ret
.end

.method 0x0600117C <>c::<Load>b__17_1
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: newobj 0x0A000465  // System.IO.FileInfo::.ctor
  IL_0006: ret
.end

.method 0x0600117D <>c::<Load>b__17_2
.header 0x3013 3 0x1100049e
  IL_0000: ldloca.s 0
  IL_0002: ldc.i4.2
  IL_0003: ldc.i4.3
  IL_0004: call 0x0A0000C7  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::.ctor
  IL_0009: ldloca.s 0
  IL_000B: ldarg.1
  IL_000C: callvirt 0x0A000719  // System.IO.FileSystemInfo::get_FullName
  IL_0011: call 0x0A0000CB  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_0016: ldloca.s 0
  IL_0018: ldstr 0x7000E685  // "/"
  IL_001D: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_0022: ldloca.s 0
  IL_0024: ldarg.1
  IL_0025: callvirt 0x0A000466  // System.IO.FileInfo::get_Length
  IL_002A: call 0x2B000571  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_002F: ldloca.s 0
  IL_0031: ldstr 0x7000E685  // "/"
  IL_0036: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_003B: ldloca.s 0
  IL_003D: ldarg.1
  IL_003E: callvirt 0x0A000ABA  // System.IO.FileSystemInfo::get_LastWriteTimeUtc
  IL_0043: stloc.1
  IL_0044: ldloca.s 1
  IL_0046: call 0x0A000B14  // System.DateTime::get_Ticks
  IL_004B: call 0x2B000571  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_0050: ldloca.s 0
  IL_0052: call 0x0A0000CE  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::ToStringAndClear
  IL_0057: ret
.end

.method 0x0600117F <>c__DisplayClass19_0::<Save>b__0
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: ldc.i4.2
  IL_0002: ldarg.0
  IL_0003: ldfld 0x040012CE  // <>c__DisplayClass19_0::game
  IL_0008: ldarg.0
  IL_0009: ldfld 0x040012CF  // <>c__DisplayClass19_0::label
  IL_000E: call 0x0A0000C9  // System.DateTime::get_Now
  IL_0013: ldarg.0
  IL_0014: ldfld 0x040012D0  // <>c__DisplayClass19_0::result
  IL_0019: newobj 0x06001164  // Saved::.ctor
  IL_001E: ldnull
  IL_001F: call 0x2B000572  // System.Text.Json.JsonSerializer::Serialize
  IL_0024: ldarg.1
  IL_0025: callvirt 0x0A0008D5  // System.IO.Stream::get_Length
  IL_002A: ldc.i4 100663296
  IL_002F: conv.i8
  IL_0030: ble.s IL_003D
  IL_0032: ldstr 0x70020C83  // "索引超过 96 MiB，保留上次副本。"
  IL_0037: newobj 0x0A00031A  // System.IO.IOException::.ctor
  IL_003C: throw
  IL_003D: ret
.end
