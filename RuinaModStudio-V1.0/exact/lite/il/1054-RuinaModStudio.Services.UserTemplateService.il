
.method 0x06001946 RuinaModStudio.Services.UserTemplateService::.ctor
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x060018F0  // RuinaModStudio.Services.UserDataFile::get_StudioDirectory
  IL_0006: ldstr 0x7002237C  // "Templates"
  IL_000B: call 0x0A00010B  // System.IO.Path::Combine
  IL_0010: call 0x06001947  // RuinaModStudio.Services.UserTemplateService::.ctor
  IL_0015: ret
.end

.method 0x06001947 RuinaModStudio.Services.UserTemplateService::.ctor
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x0A000008  // System.Object::.ctor
  IL_0006: ldarg.0
  IL_0007: ldarg.1
  IL_0008: call 0x0A0000DA  // System.IO.Path::GetFullPath
  IL_000D: stfld 0x04001612  // RuinaModStudio.Services.UserTemplateService::_root
  IL_0012: ret
.end

.method 0x06001948 RuinaModStudio.Services.UserTemplateService::get_RootDirectory
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04001612  // RuinaModStudio.Services.UserTemplateService::_root
  IL_0006: ret
.end

.method 0x06001949 RuinaModStudio.Services.UserTemplateService::CategoryPath
.header 0x3013 3 0x0
  IL_0000: ldsfld 0x04001610  // RuinaModStudio.Services.UserTemplateService::Categories
  IL_0005: call 0x0A0005F3  // ::op_Implicit
  IL_000A: ldarg.1
  IL_000B: call 0x2B000240  // System.MemoryExtensions::Contains
  IL_0010: brtrue.s IL_0023
  IL_0012: ldstr 0x7002B4AF  // "模板分类无效："
  IL_0017: ldarg.1
  IL_0018: call 0x0A0000DE  // System.String::Concat
  IL_001D: newobj 0x0A0001F7  // System.IO.InvalidDataException::.ctor
  IL_0022: throw
  IL_0023: ldarg.0
  IL_0024: ldfld 0x04001612  // RuinaModStudio.Services.UserTemplateService::_root
  IL_0029: ldarg.1
  IL_002A: call 0x0A00010B  // System.IO.Path::Combine
  IL_002F: dup
  IL_0030: newobj 0x0A0008AB  // System.IO.DirectoryInfo::.ctor
  IL_0035: call 0x0A000CDD  // System.IO.FileSystemInfo::get_LinkTarget
  IL_003A: brfalse.s IL_004D
  IL_003C: ldstr 0x7002B4BF  // "模板目录不能是链接："
  IL_0041: ldarg.1
  IL_0042: call 0x0A0000DE  // System.String::Concat
  IL_0047: newobj 0x0A0001F7  // System.IO.InvalidDataException::.ctor
  IL_004C: throw
  IL_004D: ret
.end

.method 0x0600194A RuinaModStudio.Services.UserTemplateService::TemplatePath
.header 0x3013 3 0x1100016a
  IL_0000: ldarg.2
  IL_0001: call 0x0A0000F8  // System.String::IsNullOrWhiteSpace
  IL_0006: stloc.1
  IL_0007: ldloc.1
  IL_0008: brtrue.s IL_0033
  IL_000A: ldarg.2
  IL_000B: callvirt 0x0A000108  // System.String::Trim
  IL_0010: stloc.2
  IL_0011: ldloc.2
  IL_0012: ldstr 0x700139C2  // "."
  IL_0017: call 0x0A000062  // System.String::op_Equality
  IL_001C: brtrue.s IL_002B
  IL_001E: ldloc.2
  IL_001F: ldstr 0x7000647D  // ".."
  IL_0024: call 0x0A000062  // System.String::op_Equality
  IL_0029: brfalse.s IL_002F
  IL_002B: ldc.i4.1
  IL_002C: stloc.3
  IL_002D: br.s IL_0031
  IL_002F: ldc.i4.0
  IL_0030: stloc.3
  IL_0031: ldloc.3
  IL_0032: stloc.1
  IL_0033: ldloc.1
  IL_0034: brfalse.s IL_0041
  IL_0036: ldstr 0x7002B4D5  // "请输入有效的模板名称。"
  IL_003B: newobj 0x0A0001F7  // System.IO.InvalidDataException::.ctor
  IL_0040: throw
  IL_0041: ldarg.2
  IL_0042: callvirt 0x0A000108  // System.String::Trim
  IL_0047: ldsfld 0x04001615  // <>c::<>9__11_0
  IL_004C: dup
  IL_004D: brtrue.s IL_0066
  IL_004F: pop
  IL_0050: ldsfld 0x04001614  // <>c::<>9
  IL_0055: ldftn 0x0600195E  // <>c::<TemplatePath>b__11_0
  IL_005B: newobj 0x0A0009D0  // ::.ctor
  IL_0060: dup
  IL_0061: stsfld 0x04001615  // <>c::<>9__11_0
  IL_0066: call 0x2B00052A  // System.Linq.Enumerable::Select
  IL_006B: call 0x2B00052B  // System.Linq.Enumerable::ToArray
  IL_0070: newobj 0x0A0009D1  // System.String::.ctor
  IL_0075: stloc.0
  IL_0076: ldloc.0
  IL_0077: ldstr 0x7002B4ED  // "^(CON|PRN|AUX|NUL|COM[1-9]|LPT[1-9])(?:\\.|$)"
  IL_007C: ldc.i4 513
  IL_0081: call 0x0A000CDE  // System.Text.RegularExpressions.Regex::IsMatch
  IL_0086: brfalse.s IL_0094
  IL_0088: ldstr 0x700014DF  // "_"
  IL_008D: ldloc.0
  IL_008E: call 0x0A0000DE  // System.String::Concat
  IL_0093: stloc.0
  IL_0094: ldloc.0
  IL_0095: callvirt 0x0A0000D0  // System.String::get_Length
  IL_009A: ldc.i4 250
  IL_009F: ble.s IL_00AC
  IL_00A1: ldstr 0x7002B547  // "模板名称过长，请缩短后重试。"
  IL_00A6: newobj 0x0A0001F7  // System.IO.InvalidDataException::.ctor
  IL_00AB: throw
  IL_00AC: ldarg.0
  IL_00AD: ldarg.1
  IL_00AE: call 0x06001949  // RuinaModStudio.Services.UserTemplateService::CategoryPath
  IL_00B3: ldloc.0
  IL_00B4: ldstr 0x7000D68E  // ".json"
  IL_00B9: call 0x0A0000DE  // System.String::Concat
  IL_00BE: call 0x0A00010B  // System.IO.Path::Combine
  IL_00C3: ret
.end

.method 0x0600194B RuinaModStudio.Services.UserTemplateService::Exists
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: ldarg.2
  IL_0003: call 0x0600194A  // RuinaModStudio.Services.UserTemplateService::TemplatePath
  IL_0008: call 0x0A0002AC  // System.IO.File::Exists
  IL_000D: ret
.end

.method 0x0600194C RuinaModStudio.Services.UserTemplateService::Validate
.header 0x3013 4 0x11000563
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: callvirt 0x06001B10  // RuinaModStudio.Models.UserTemplate::get_Category
  IL_0007: ldarg.1
  IL_0008: callvirt 0x06001B0E  // RuinaModStudio.Models.UserTemplate::get_Name
  IL_000D: call 0x0600194A  // RuinaModStudio.Services.UserTemplateService::TemplatePath
  IL_0012: pop
  IL_0013: ldarg.2
  IL_0014: brfalse.s IL_003A
  IL_0016: ldarg.1
  IL_0017: callvirt 0x06001B10  // RuinaModStudio.Models.UserTemplate::get_Category
  IL_001C: ldarg.2
  IL_001D: call 0x0A0002BE  // System.String::op_Inequality
  IL_0022: brfalse.s IL_003A
  IL_0024: ldstr 0x7002B565  // "模板分类与所在目录不一致："
  IL_0029: ldarg.1
  IL_002A: callvirt 0x06001B0E  // RuinaModStudio.Models.UserTemplate::get_Name
  IL_002F: call 0x0A0000DE  // System.String::Concat
  IL_0034: newobj 0x0A0001F7  // System.IO.InvalidDataException::.ctor
  IL_0039: throw
  IL_003A: ldarg.1
  IL_003B: callvirt 0x06001B20  // RuinaModStudio.Models.UserTemplate::get_Fields
  IL_0040: brfalse.s IL_00A7
  IL_0042: ldarg.1
  IL_0043: callvirt 0x06001B20  // RuinaModStudio.Models.UserTemplate::get_Fields
  IL_0048: callvirt 0x0A0003A6  // ::get_Count
  IL_004D: ldc.i4 256
  IL_0052: bgt.s IL_00A7
  IL_0054: ldarg.1
  IL_0055: callvirt 0x06001B20  // RuinaModStudio.Models.UserTemplate::get_Fields
  IL_005A: ldsfld 0x04001616  // <>c::<>9__13_0
  IL_005F: dup
  IL_0060: brtrue.s IL_0079
  IL_0062: pop
  IL_0063: ldsfld 0x04001614  // <>c::<>9
  IL_0068: ldftn 0x0600195F  // <>c::<Validate>b__13_0
  IL_006E: newobj 0x0A000367  // ::.ctor
  IL_0073: dup
  IL_0074: stsfld 0x04001616  // <>c::<>9__13_0
  IL_0079: call 0x2B0000C6  // System.Linq.Enumerable::Any
  IL_007E: brtrue.s IL_00A7
  IL_0080: ldarg.1
  IL_0081: callvirt 0x06001B20  // RuinaModStudio.Models.UserTemplate::get_Fields
  IL_0086: callvirt 0x0A000499  // ::get_Keys
  IL_008B: call 0x0A000241  // System.StringComparer::get_OrdinalIgnoreCase
  IL_0090: call 0x2B000284  // System.Linq.Enumerable::Distinct
  IL_0095: call 0x2B000102  // System.Linq.Enumerable::Count
  IL_009A: ldarg.1
  IL_009B: callvirt 0x06001B20  // RuinaModStudio.Models.UserTemplate::get_Fields
  IL_00A0: callvirt 0x0A0003A6  // ::get_Count
  IL_00A5: beq.s IL_00BD
  IL_00A7: ldstr 0x7002B581  // "模板字段无效："
  IL_00AC: ldarg.1
  IL_00AD: callvirt 0x06001B0E  // RuinaModStudio.Models.UserTemplate::get_Name
  IL_00B2: call 0x0A0000DE  // System.String::Concat
  IL_00B7: newobj 0x0A0001F7  // System.IO.InvalidDataException::.ctor
  IL_00BC: throw
  IL_00BD: ldarg.1
  IL_00BE: ldarg.1
  IL_00BF: callvirt 0x06001B20  // RuinaModStudio.Models.UserTemplate::get_Fields
  IL_00C4: call 0x0A000241  // System.StringComparer::get_OrdinalIgnoreCase
  IL_00C9: newobj 0x0A00076F  // ::.ctor
  IL_00CE: callvirt 0x06001B21  // RuinaModStudio.Models.UserTemplate::set_Fields
  IL_00D3: ldarg.1
  IL_00D4: ldarg.1
  IL_00D5: callvirt 0x06001B1A  // RuinaModStudio.Models.UserTemplate::get_Tags
  IL_00DA: call 0x0600194D  // RuinaModStudio.Services.UserTemplateService::CleanLabels
  IL_00DF: callvirt 0x06001B1B  // RuinaModStudio.Models.UserTemplate::set_Tags
  IL_00E4: ldarg.1
  IL_00E5: ldarg.1
  IL_00E6: callvirt 0x06001B1C  // RuinaModStudio.Models.UserTemplate::get_Parameters
  IL_00EB: call 0x0600194D  // RuinaModStudio.Services.UserTemplateService::CleanLabels
  IL_00F0: ldarg.1
  IL_00F1: callvirt 0x06001B20  // RuinaModStudio.Models.UserTemplate::get_Fields
  IL_00F6: dup
  IL_00F7: ldvirtftn 0x0A000536  // ::ContainsKey
  IL_00FD: newobj 0x0A0000B3  // ::.ctor
  IL_0102: call 0x2B000002  // System.Linq.Enumerable::Where
  IL_0107: call 0x2B000003  // System.Linq.Enumerable::ToArray
  IL_010C: callvirt 0x06001B1D  // RuinaModStudio.Models.UserTemplate::set_Parameters
  IL_0111: ldarg.1
  IL_0112: ldarg.1
  IL_0113: callvirt 0x06001B0E  // RuinaModStudio.Models.UserTemplate::get_Name
  IL_0118: callvirt 0x0A000108  // System.String::Trim
  IL_011D: callvirt 0x06001B0F  // RuinaModStudio.Models.UserTemplate::set_Name
  IL_0122: ldarg.1
  IL_0123: stloc.0
  IL_0124: ldloc.0
  IL_0125: callvirt 0x06001B16  // RuinaModStudio.Models.UserTemplate::get_Description
  IL_012A: brtrue.s IL_0139
  IL_012C: ldloc.0
  IL_012D: ldstr 0x700012C1  // ""
  IL_0132: dup
  IL_0133: stloc.1
  IL_0134: callvirt 0x06001B17  // RuinaModStudio.Models.UserTemplate::set_Description
  IL_0139: ldarg.1
  IL_013A: callvirt 0x06001B0C  // RuinaModStudio.Models.UserTemplate::get_Id
  IL_013F: call 0x0A0000F8  // System.String::IsNullOrWhiteSpace
  IL_0144: brfalse.s IL_015E
  IL_0146: ldarg.1
  IL_0147: call 0x0A0000FF  // System.Guid::NewGuid
  IL_014C: stloc.2
  IL_014D: ldloca.s 2
  IL_014F: ldstr 0x700014BB  // "N"
  IL_0154: call 0x0A00045E  // System.Guid::ToString
  IL_0159: callvirt 0x06001B0D  // RuinaModStudio.Models.UserTemplate::set_Id
  IL_015E: ret
.end

.method 0x0600194D RuinaModStudio.Services.UserTemplateService::CleanLabels
.header 0x3013 3 0x0
  IL_0000: ldarg.0
  IL_0001: brfalse.s IL_0031
  IL_0003: ldarg.0
  IL_0004: ldlen
  IL_0005: conv.i4
  IL_0006: ldc.i4.s 32
  IL_0008: bgt.s IL_0031
  IL_000A: ldarg.0
  IL_000B: ldsfld 0x04001617  // <>c::<>9__14_0
  IL_0010: dup
  IL_0011: brtrue.s IL_002A
  IL_0013: pop
  IL_0014: ldsfld 0x04001614  // <>c::<>9
  IL_0019: ldftn 0x06001960  // <>c::<CleanLabels>b__14_0
  IL_001F: newobj 0x0A0000B3  // ::.ctor
  IL_0024: dup
  IL_0025: stsfld 0x04001617  // <>c::<>9__14_0
  IL_002A: call 0x2B00002E  // System.Linq.Enumerable::Any
  IL_002F: brfalse.s IL_003C
  IL_0031: ldstr 0x7002B591  // "最多 32 项标签或参数，每项 1～64 个字符。"
  IL_0036: newobj 0x0A0001F7  // System.IO.InvalidDataException::.ctor
  IL_003B: throw
  IL_003C: ldarg.0
  IL_003D: ldsfld 0x04001618  // <>c::<>9__14_1
  IL_0042: dup
  IL_0043: brtrue.s IL_005C
  IL_0045: pop
  IL_0046: ldsfld 0x04001614  // <>c::<>9
  IL_004B: ldftn 0x06001961  // <>c::<CleanLabels>b__14_1
  IL_0051: newobj 0x0A0001F0  // ::.ctor
  IL_0056: dup
  IL_0057: stsfld 0x04001618  // <>c::<>9__14_1
  IL_005C: call 0x2B00002F  // System.Linq.Enumerable::Select
  IL_0061: call 0x0A000241  // System.StringComparer::get_OrdinalIgnoreCase
  IL_0066: call 0x2B000284  // System.Linq.Enumerable::Distinct
  IL_006B: call 0x2B000003  // System.Linq.Enumerable::ToArray
  IL_0070: ret
.end

.method 0x0600194E RuinaModStudio.Services.UserTemplateService::SaveMetadata
.header 0x3013 4 0x11000564
  IL_0000: ldarg.0
  IL_0001: ldarg.0
  IL_0002: ldarg.1
  IL_0003: callvirt 0x06001B10  // RuinaModStudio.Models.UserTemplate::get_Category
  IL_0008: ldarg.1
  IL_0009: callvirt 0x06001B0E  // RuinaModStudio.Models.UserTemplate::get_Name
  IL_000E: call 0x0600194A  // RuinaModStudio.Services.UserTemplateService::TemplatePath
  IL_0013: ldarg.1
  IL_0014: callvirt 0x06001B10  // RuinaModStudio.Models.UserTemplate::get_Category
  IL_0019: call 0x06001950  // RuinaModStudio.Services.UserTemplateService::ReadFile
  IL_001E: stloc.0
  IL_001F: ldloc.0
  IL_0020: call 0x06001951  // RuinaModStudio.Services.UserTemplateService::Serialize
  IL_0025: call 0x0A00045C  // ::op_Implicit
  IL_002A: ldarg.1
  IL_002B: call 0x06001951  // RuinaModStudio.Services.UserTemplateService::Serialize
  IL_0030: call 0x0A00045C  // ::op_Implicit
  IL_0035: call 0x2B000147  // System.MemoryExtensions::SequenceEqual
  IL_003A: brtrue.s IL_0047
  IL_003C: ldstr 0x7002B5C5  // "模板已在其他窗口修改，请刷新列表。"
  IL_0041: newobj 0x0A00031A  // System.IO.IOException::.ctor
  IL_0046: throw
  IL_0047: ldloc.0
  IL_0048: ldarg.2
  IL_0049: callvirt 0x06001B19  // RuinaModStudio.Models.UserTemplate::set_Favorite
  IL_004E: ldloc.0
  IL_004F: ldarg.3
  IL_0050: callvirt 0x06001B1B  // RuinaModStudio.Models.UserTemplate::set_Tags
  IL_0055: ldloc.0
  IL_0056: ldarg.s 4
  IL_0058: callvirt 0x06001B1D  // RuinaModStudio.Models.UserTemplate::set_Parameters
  IL_005D: ldarg.0
  IL_005E: ldloc.0
  IL_005F: ldc.i4.0
  IL_0060: call 0x06001953  // RuinaModStudio.Services.UserTemplateService::Save
  IL_0065: pop
  IL_0066: ret
.end

.method 0x0600194F RuinaModStudio.Services.UserTemplateService::Read
.header 0x301b 3 0x11000565
  IL_0000: ldarg.2
  IL_0001: ldc.i4.0
  IL_0002: conv.i8
  IL_0003: ble.s IL_000E
  IL_0005: ldarg.2
  IL_0006: ldc.i4 2097152
  IL_000B: conv.i8
  IL_000C: ble.s IL_0013
  IL_000E: ldc.i4.1
  IL_000F: stloc.s 5
  IL_0011: br.s IL_0016
  IL_0013: ldc.i4.0
  IL_0014: stloc.s 5
  IL_0016: ldloc.s 5
  IL_0018: brfalse.s IL_0025
  IL_001A: ldstr 0x7002B5E9  // "模板 JSON 为空或超过 2 MiB。"
  IL_001F: newobj 0x0A0001F7  // System.IO.InvalidDataException::.ctor
  IL_0024: throw
  IL_0025: ldarg.2
  IL_0026: conv.i4
  IL_0027: newarr 0x010001C0  // System.Byte
  IL_002C: stloc.0
  IL_002D: ldarg.1
  IL_002E: ldloc.0
  IL_002F: call 0x0A0008CB  // ::op_Implicit
  IL_0034: callvirt 0x0A0008D6  // System.IO.Stream::ReadExactly
  IL_0039: ldarg.1
  IL_003A: callvirt 0x0A000926  // System.IO.Stream::ReadByte
  IL_003F: ldc.i4.m1
  IL_0040: beq.s IL_004D
  IL_0042: ldstr 0x7002B613  // "模板大小与声明不符。"
  IL_0047: newobj 0x0A0001F7  // System.IO.InvalidDataException::.ctor
  IL_004C: throw
  IL_004D: ldloc.0
  IL_004E: call 0x2B0004D9  // System.MemoryExtensions::AsSpan
  IL_0053: call 0x0A000907  // ::op_Implicit
  IL_0058: call 0x0A000635  // System.Text.Encoding::get_UTF8
  IL_005D: callvirt 0x0A000CDF  // System.Text.Encoding::get_Preamble
  IL_0062: call 0x2B0005FF  // System.MemoryExtensions::StartsWith
  IL_0067: brtrue.s IL_006C
  IL_0069: ldc.i4.0
  IL_006A: br.s IL_006D
  IL_006C: ldc.i4.3
  IL_006D: stloc.1
  IL_006E: ldloc.0
  IL_006F: ldloc.1
  IL_0070: call 0x2B000600  // System.MemoryExtensions::AsMemory
  IL_0075: call 0x0A000CE2  // ::op_Implicit
  IL_007A: ldloca.s 6
  IL_007C: initobj 0x010001C7  // System.Text.Json.JsonDocumentOptions
  IL_0082: ldloca.s 6
  IL_0084: ldc.i4.0
  IL_0085: call 0x0A000C8C  // System.Text.Json.JsonDocumentOptions::set_AllowDuplicateProperties
  IL_008A: ldloca.s 6
  IL_008C: ldc.i4.s 16
  IL_008E: call 0x0A000C8D  // System.Text.Json.JsonDocumentOptions::set_MaxDepth
  IL_0093: ldloc.s 6
  IL_0095: call 0x0A0008FB  // System.Text.Json.JsonDocument::Parse
  IL_009A: stloc.2
  IL_009B: ldloc.2
  IL_009C: callvirt 0x0A0008FC  // System.Text.Json.JsonDocument::get_RootElement
  IL_00A1: stloc.3
  IL_00A2: ldloca.s 3
  IL_00A4: call 0x0A0008FD  // System.Text.Json.JsonElement::get_ValueKind
  IL_00A9: ldc.i4.1
  IL_00AA: bne.un.s IL_00DC
  IL_00AC: ldloca.s 3
  IL_00AE: ldstr 0x7000308E  // "Name"
  IL_00B3: ldloca.s 7
  IL_00B5: call 0x0A000CE3  // System.Text.Json.JsonElement::TryGetProperty
  IL_00BA: brfalse.s IL_00DC
  IL_00BC: ldloca.s 3
  IL_00BE: ldstr 0x700119DD  // "Category"
  IL_00C3: ldloca.s 7
  IL_00C5: call 0x0A000CE3  // System.Text.Json.JsonElement::TryGetProperty
  IL_00CA: brfalse.s IL_00DC
  IL_00CC: ldloca.s 3
  IL_00CE: ldstr 0x7002B629  // "Fields"
  IL_00D3: ldloca.s 7
  IL_00D5: call 0x0A000CE3  // System.Text.Json.JsonElement::TryGetProperty
  IL_00DA: brtrue.s IL_00E7
  IL_00DC: ldstr 0x7002B637  // "模板 JSON 缺少 Name、Category 或 Fields。"
  IL_00E1: newobj 0x0A0001F7  // System.IO.InvalidDataException::.ctor
  IL_00E6: throw
  IL_00E7: ldloc.3
  IL_00E8: ldnull
  IL_00E9: call 0x2B000601  // System.Text.Json.JsonSerializer::Deserialize
  IL_00EE: stloc.s 4
  IL_00F0: ldarg.0
  IL_00F1: ldloc.s 4
  IL_00F3: ldarg.3
  IL_00F4: call 0x0600194C  // RuinaModStudio.Services.UserTemplateService::Validate
  IL_00F9: ldloc.s 4
  IL_00FB: stloc.s 8
  IL_00FD: leave.s IL_0109
  IL_00FF: ldloc.2
  IL_0100: brfalse.s IL_0108
  IL_0102: ldloc.2
  IL_0103: callvirt 0x0A00005F  // System.IDisposable::Dispose
  IL_0108: endfinally
  IL_0109: ldloc.s 8
  IL_010B: ret
.eh.small 2 155 100 255 10 0
.end

.method 0x06001950 RuinaModStudio.Services.UserTemplateService::ReadFile
.header 0x301b 4 0x11000566
  IL_0000: ldarg.1
  IL_0001: newobj 0x0A000465  // System.IO.FileInfo::.ctor
  IL_0006: call 0x0A000CDD  // System.IO.FileSystemInfo::get_LinkTarget
  IL_000B: brfalse.s IL_001E
  IL_000D: ldstr 0x7002B67D  // "模板文件不能是链接："
  IL_0012: ldarg.1
  IL_0013: call 0x0A0000DE  // System.String::Concat
  IL_0018: newobj 0x0A0001F7  // System.IO.InvalidDataException::.ctor
  IL_001D: throw
  IL_001E: ldarg.1
  IL_001F: call 0x0A0002FD  // System.IO.File::OpenRead
  IL_0024: stloc.0
  IL_0025: ldarg.0
  IL_0026: ldloc.0
  IL_0027: ldloc.0
  IL_0028: callvirt 0x0A0008D5  // System.IO.Stream::get_Length
  IL_002D: ldarg.2
  IL_002E: call 0x0600194F  // RuinaModStudio.Services.UserTemplateService::Read
  IL_0033: stloc.1
  IL_0034: leave.s IL_0087
  IL_0036: isinst 0x01000059  // System.Exception
  IL_003B: dup
  IL_003C: brtrue.s IL_0042
  IL_003E: pop
  IL_003F: ldc.i4.0
  IL_0040: br.s IL_005D
  IL_0042: stloc.2
  IL_0043: ldloc.2
  IL_0044: isinst 0x01000078  // System.IO.InvalidDataException
  IL_0049: brtrue.s IL_0053
  IL_004B: ldloc.2
  IL_004C: isinst 0x010001CA  // System.Text.Json.JsonException
  IL_0051: brfalse.s IL_0057
  IL_0053: ldc.i4.1
  IL_0054: stloc.3
  IL_0055: br.s IL_0059
  IL_0057: ldc.i4.0
  IL_0058: stloc.3
  IL_0059: ldloc.3
  IL_005A: ldc.i4.0
  IL_005B: cgt.un
  IL_005D: endfilter
  IL_005F: pop
  IL_0060: ldstr 0x7002B693  // "无法读取模板 "
  IL_0065: ldarg.1
  IL_0066: ldstr 0x7000E7AD  // "："
  IL_006B: ldloc.2
  IL_006C: callvirt 0x0A0000E5  // System.Exception::get_Message
  IL_0071: call 0x0A0002D2  // System.String::Concat
  IL_0076: ldloc.2
  IL_0077: newobj 0x0A0008E1  // System.IO.InvalidDataException::.ctor
  IL_007C: throw
  IL_007D: ldloc.0
  IL_007E: brfalse.s IL_0086
  IL_0080: ldloc.0
  IL_0081: callvirt 0x0A00005F  // System.IDisposable::Dispose
  IL_0086: endfinally
  IL_0087: ldloc.1
  IL_0088: ret
.eh.small 1 37 17 95 30 54
.eh.small 2 37 88 125 10 0
.end

.method 0x06001951 RuinaModStudio.Services.UserTemplateService::Serialize
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldsfld 0x04001611  // RuinaModStudio.Services.UserTemplateService::JsonOptions
  IL_0006: call 0x2B000602  // System.Text.Json.JsonSerializer::SerializeToUtf8Bytes
  IL_000B: dup
  IL_000C: ldlen
  IL_000D: conv.i4
  IL_000E: ldc.i4 2097152
  IL_0013: ble.s IL_002B
  IL_0015: ldstr 0x7002B6A3  // "模板超过 2 MiB："
  IL_001A: ldarg.0
  IL_001B: callvirt 0x06001B0E  // RuinaModStudio.Models.UserTemplate::get_Name
  IL_0020: call 0x0A0000DE  // System.String::Concat
  IL_0025: newobj 0x0A0001F7  // System.IO.InvalidDataException::.ctor
  IL_002A: throw
  IL_002B: ret
.end

.method 0x06001952 RuinaModStudio.Services.UserTemplateService::List
.header 0x301b 4 0x11000567
  IL_0000: newobj 0x0A000CE4  // ::.ctor
  IL_0005: stloc.0
  IL_0006: ldarg.1
  IL_0007: call 0x0A0000F8  // System.String::IsNullOrWhiteSpace
  IL_000C: brtrue.s IL_001A
  IL_000E: ldc.i4.1
  IL_000F: newarr 0x01000006  // System.String
  IL_0014: dup
  IL_0015: ldc.i4.0
  IL_0016: ldarg.1
  IL_0017: stelem.ref
  IL_0018: br.s IL_001F
  IL_001A: ldsfld 0x04001610  // RuinaModStudio.Services.UserTemplateService::Categories
  IL_001F: stloc.1
  IL_0020: ldc.i4.0
  IL_0021: stloc.2
  IL_0022: br IL_010D
  IL_0027: ldloc.1
  IL_0028: ldloc.2
  IL_0029: ldelem.ref
  IL_002A: stloc.3
  IL_002B: ldarg.0
  IL_002C: ldloc.3
  IL_002D: call 0x06001949  // RuinaModStudio.Services.UserTemplateService::CategoryPath
  IL_0032: stloc.s 4
  IL_0034: ldloc.s 4
  IL_0036: call 0x0A0000DD  // System.IO.Directory::Exists
  IL_003B: brtrue.s IL_0042
  IL_003D: leave IL_0109
  IL_0042: ldloc.s 4
  IL_0044: ldstr 0x70013479  // "*.json"
  IL_0049: call 0x0A0009E5  // System.IO.Directory::EnumerateFiles
  IL_004E: callvirt 0x0A00028A  // ::GetEnumerator
  IL_0053: stloc.s 5
  IL_0055: br.s IL_00B5
  IL_0057: ldloc.s 5
  IL_0059: callvirt 0x0A00028B  // ::get_Current
  IL_005E: stloc.s 6
  IL_0060: ldloc.0
  IL_0061: ldarg.0
  IL_0062: ldloc.s 6
  IL_0064: ldloc.3
  IL_0065: call 0x06001950  // RuinaModStudio.Services.UserTemplateService::ReadFile
  IL_006A: callvirt 0x0A000CE5  // ::Add
  IL_006F: leave.s IL_00B5
  IL_0071: isinst 0x01000059  // System.Exception
  IL_0076: dup
  IL_0077: brtrue.s IL_007D
  IL_0079: pop
  IL_007A: ldc.i4.0
  IL_007B: br.s IL_00B0
  IL_007D: stloc.s 7
  IL_007F: ldloc.s 7
  IL_0081: isinst 0x01000134  // System.IO.IOException
  IL_0086: brtrue.s IL_00A3
  IL_0088: ldloc.s 7
  IL_008A: isinst 0x01000149  // System.UnauthorizedAccessException
  IL_008F: brtrue.s IL_00A3
  IL_0091: ldloc.s 7
  IL_0093: isinst 0x01000078  // System.IO.InvalidDataException
  IL_0098: brtrue.s IL_00A3
  IL_009A: ldloc.s 7
  IL_009C: isinst 0x010001CA  // System.Text.Json.JsonException
  IL_00A1: brfalse.s IL_00A8
  IL_00A3: ldc.i4.1
  IL_00A4: stloc.s 8
  IL_00A6: br.s IL_00AB
  IL_00A8: ldc.i4.0
  IL_00A9: stloc.s 8
  IL_00AB: ldloc.s 8
  IL_00AD: ldc.i4.0
  IL_00AE: cgt.un
  IL_00B0: endfilter
  IL_00B2: pop
  IL_00B3: leave.s IL_00B5
  IL_00B5: ldloc.s 5
  IL_00B7: callvirt 0x0A00005D  // System.Collections.IEnumerator::MoveNext
  IL_00BC: brtrue.s IL_0057
  IL_00BE: leave.s IL_00CC
  IL_00C0: ldloc.s 5
  IL_00C2: brfalse.s IL_00CB
  IL_00C4: ldloc.s 5
  IL_00C6: callvirt 0x0A00005F  // System.IDisposable::Dispose
  IL_00CB: endfinally
  IL_00CC: leave.s IL_0109
  IL_00CE: isinst 0x01000059  // System.Exception
  IL_00D3: dup
  IL_00D4: brtrue.s IL_00DA
  IL_00D6: pop
  IL_00D7: ldc.i4.0
  IL_00D8: br.s IL_0104
  IL_00DA: stloc.s 9
  IL_00DC: ldloc.s 9
  IL_00DE: isinst 0x01000134  // System.IO.IOException
  IL_00E3: brtrue.s IL_00F7
  IL_00E5: ldloc.s 9
  IL_00E7: isinst 0x01000149  // System.UnauthorizedAccessException
  IL_00EC: brtrue.s IL_00F7
  IL_00EE: ldloc.s 9
  IL_00F0: isinst 0x01000078  // System.IO.InvalidDataException
  IL_00F5: brfalse.s IL_00FC
  IL_00F7: ldc.i4.1
  IL_00F8: stloc.s 10
  IL_00FA: br.s IL_00FF
  IL_00FC: ldc.i4.0
  IL_00FD: stloc.s 10
  IL_00FF: ldloc.s 10
  IL_0101: ldc.i4.0
  IL_0102: cgt.un
  IL_0104: endfilter
  IL_0106: pop
  IL_0107: leave.s IL_0109
  IL_0109: ldloc.2
  IL_010A: ldc.i4.1
  IL_010B: add
  IL_010C: stloc.2
  IL_010D: ldloc.2
  IL_010E: ldloc.1
  IL_010F: ldlen
  IL_0110: conv.i4
  IL_0111: blt IL_0027
  IL_0116: ldloc.0
  IL_0117: ldsfld 0x04001619  // <>c::<>9__19_0
  IL_011C: dup
  IL_011D: brtrue.s IL_0136
  IL_011F: pop
  IL_0120: ldsfld 0x04001614  // <>c::<>9
  IL_0125: ldftn 0x06001962  // <>c::<List>b__19_0
  IL_012B: newobj 0x0A00064E  // ::.ctor
  IL_0130: dup
  IL_0131: stsfld 0x04001619  // <>c::<>9__19_0
  IL_0136: call 0x2B000603  // System.Linq.Enumerable::OrderBy
  IL_013B: ldsfld 0x0400161A  // <>c::<>9__19_1
  IL_0140: dup
  IL_0141: brtrue.s IL_015A
  IL_0143: pop
  IL_0144: ldsfld 0x04001614  // <>c::<>9
  IL_0149: ldftn 0x06001963  // <>c::<List>b__19_1
  IL_014F: newobj 0x0A00064E  // ::.ctor
  IL_0154: dup
  IL_0155: stsfld 0x0400161A  // <>c::<>9__19_1
  IL_015A: call 0x2B000604  // System.Linq.Enumerable::ThenBy
  IL_015F: call 0x2B000605  // System.Linq.Enumerable::ToArray
  IL_0164: ret
.eh.small 1 96 17 178 3 113
.eh.small 2 85 107 192 12 0
.eh.small 1 43 163 262 3 206
.end

.method 0x06001953 RuinaModStudio.Services.UserTemplateService::Save
.header 0x301b 4 0x11000568
  IL_0000: newobj 0x06001964  // <>c__DisplayClass20_0::.ctor
  IL_0005: stloc.0
  IL_0006: ldarg.0
  IL_0007: ldarg.1
  IL_0008: ldnull
  IL_0009: call 0x0600194C  // RuinaModStudio.Services.UserTemplateService::Validate
  IL_000E: ldarg.0
  IL_000F: ldarg.1
  IL_0010: callvirt 0x06001B10  // RuinaModStudio.Models.UserTemplate::get_Category
  IL_0015: ldarg.1
  IL_0016: callvirt 0x06001B0E  // RuinaModStudio.Models.UserTemplate::get_Name
  IL_001B: call 0x0600194A  // RuinaModStudio.Services.UserTemplateService::TemplatePath
  IL_0020: stloc.1
  IL_0021: ldloc.1
  IL_0022: call 0x0A0002AC  // System.IO.File::Exists
  IL_0027: stloc.2
  IL_0028: ldloc.2
  IL_0029: brfalse IL_0118
  IL_002E: ldarg.0
  IL_002F: ldloc.1
  IL_0030: ldarg.1
  IL_0031: callvirt 0x06001B10  // RuinaModStudio.Models.UserTemplate::get_Category
  IL_0036: call 0x06001950  // RuinaModStudio.Services.UserTemplateService::ReadFile
  IL_003B: stloc.3
  IL_003C: ldloc.3
  IL_003D: callvirt 0x06001B0E  // RuinaModStudio.Models.UserTemplate::get_Name
  IL_0042: ldarg.1
  IL_0043: callvirt 0x06001B0E  // RuinaModStudio.Models.UserTemplate::get_Name
  IL_0048: ldc.i4.5
  IL_0049: call 0x0A0000EA  // System.String::Equals
  IL_004E: brtrue.s IL_005B
  IL_0050: ldstr 0x7002B6BB  // "该名称与另一模板的文件名冲突，请换一个名称。"
  IL_0055: newobj 0x0A0001F7  // System.IO.InvalidDataException::.ctor
  IL_005A: throw
  IL_005B: ldarg.2
  IL_005C: brfalse IL_0100
  IL_0061: ldarg.1
  IL_0062: ldloc.3
  IL_0063: callvirt 0x06001B1A  // RuinaModStudio.Models.UserTemplate::get_Tags
  IL_0068: callvirt 0x06001B1B  // RuinaModStudio.Models.UserTemplate::set_Tags
  IL_006D: ldarg.1
  IL_006E: ldloc.3
  IL_006F: callvirt 0x06001B1C  // RuinaModStudio.Models.UserTemplate::get_Parameters
  IL_0074: ldarg.1
  IL_0075: callvirt 0x06001B20  // RuinaModStudio.Models.UserTemplate::get_Fields
  IL_007A: dup
  IL_007B: ldvirtftn 0x0A000536  // ::ContainsKey
  IL_0081: newobj 0x0A0000B3  // ::.ctor
  IL_0086: call 0x2B000002  // System.Linq.Enumerable::Where
  IL_008B: call 0x2B000003  // System.Linq.Enumerable::ToArray
  IL_0090: callvirt 0x06001B1D  // RuinaModStudio.Models.UserTemplate::set_Parameters
  IL_0095: ldarg.1
  IL_0096: ldloc.3
  IL_0097: callvirt 0x06001B18  // RuinaModStudio.Models.UserTemplate::get_Favorite
  IL_009C: callvirt 0x06001B19  // RuinaModStudio.Models.UserTemplate::set_Favorite
  IL_00A1: ldarg.1
  IL_00A2: ldloc.3
  IL_00A3: callvirt 0x06001B1E  // RuinaModStudio.Models.UserTemplate::get_Extra
  IL_00A8: callvirt 0x06001B1F  // RuinaModStudio.Models.UserTemplate::set_Extra
  IL_00AD: ldloc.3
  IL_00AE: callvirt 0x06001B20  // RuinaModStudio.Models.UserTemplate::get_Fields
  IL_00B3: callvirt 0x0A00037F  // ::GetEnumerator
  IL_00B8: stloc.s 4
  IL_00BA: br.s IL_00DF
  IL_00BC: ldloca.s 4
  IL_00BE: call 0x0A000380  // ::get_Current
  IL_00C3: stloc.s 5
  IL_00C5: ldarg.1
  IL_00C6: callvirt 0x06001B20  // RuinaModStudio.Models.UserTemplate::get_Fields
  IL_00CB: ldloca.s 5
  IL_00CD: call 0x0A000518  // ::get_Key
  IL_00D2: ldloca.s 5
  IL_00D4: call 0x0A000519  // ::get_Value
  IL_00D9: callvirt 0x0A0002CF  // ::TryAdd
  IL_00DE: pop
  IL_00DF: ldloca.s 4
  IL_00E1: call 0x0A000384  // ::MoveNext
  IL_00E6: brtrue.s IL_00BC
  IL_00E8: leave.s IL_00F8
  IL_00EA: ldloca.s 4
  IL_00EC: constrained. 0x1B0000B6
  IL_00F2: callvirt 0x0A00005F  // System.IDisposable::Dispose
  IL_00F7: endfinally
  IL_00F8: ldarg.0
  IL_00F9: ldarg.1
  IL_00FA: ldnull
  IL_00FB: call 0x0600194C  // RuinaModStudio.Services.UserTemplateService::Validate
  IL_0100: ldarg.1
  IL_0101: ldloc.3
  IL_0102: callvirt 0x06001B0C  // RuinaModStudio.Models.UserTemplate::get_Id
  IL_0107: callvirt 0x06001B0D  // RuinaModStudio.Models.UserTemplate::set_Id
  IL_010C: ldarg.1
  IL_010D: ldloc.3
  IL_010E: callvirt 0x06001B12  // RuinaModStudio.Models.UserTemplate::get_CreatedAt
  IL_0113: callvirt 0x06001B13  // RuinaModStudio.Models.UserTemplate::set_CreatedAt
  IL_0118: ldarg.1
  IL_0119: call 0x0A0000C9  // System.DateTime::get_Now
  IL_011E: callvirt 0x06001B15  // RuinaModStudio.Models.UserTemplate::set_UpdatedAt
  IL_0123: ldloc.0
  IL_0124: ldarg.1
  IL_0125: call 0x06001951  // RuinaModStudio.Services.UserTemplateService::Serialize
  IL_012A: stfld 0x0400161B  // <>c__DisplayClass20_0::data
  IL_012F: ldloc.1
  IL_0130: ldloc.0
  IL_0131: ldftn 0x06001965  // <>c__DisplayClass20_0::<Save>b__0
  IL_0137: newobj 0x0A0002FE  // ::.ctor
  IL_013C: ldloc.2
  IL_013D: call 0x060018F4  // RuinaModStudio.Services.UserDataFile::Write
  IL_0142: ldarg.1
  IL_0143: ret
.eh.small 2 186 48 234 14 0
.end

.method 0x06001954 RuinaModStudio.Services.UserTemplateService::Delete
.header 0x3013 3 0x110000dc
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: callvirt 0x06001B10  // RuinaModStudio.Models.UserTemplate::get_Category
  IL_0007: ldarg.1
  IL_0008: callvirt 0x06001B0E  // RuinaModStudio.Models.UserTemplate::get_Name
  IL_000D: call 0x0600194A  // RuinaModStudio.Services.UserTemplateService::TemplatePath
  IL_0012: stloc.0
  IL_0013: ldloc.0
  IL_0014: call 0x0A0002AC  // System.IO.File::Exists
  IL_0019: brtrue.s IL_001C
  IL_001B: ret
  IL_001C: ldarg.0
  IL_001D: ldloc.0
  IL_001E: ldarg.1
  IL_001F: callvirt 0x06001B10  // RuinaModStudio.Models.UserTemplate::get_Category
  IL_0024: call 0x06001950  // RuinaModStudio.Services.UserTemplateService::ReadFile
  IL_0029: callvirt 0x06001B0C  // RuinaModStudio.Models.UserTemplate::get_Id
  IL_002E: ldarg.1
  IL_002F: callvirt 0x06001B0C  // RuinaModStudio.Models.UserTemplate::get_Id
  IL_0034: call 0x0A0002BE  // System.String::op_Inequality
  IL_0039: brfalse.s IL_0046
  IL_003B: ldstr 0x7002B6E9  // "模板已更改，请刷新后重试。"
  IL_0040: newobj 0x0A00031A  // System.IO.IOException::.ctor
  IL_0045: throw
  IL_0046: ldloc.0
  IL_0047: call 0x0A00053D  // System.IO.File::Delete
  IL_004C: ret
.end

.method 0x06001955 RuinaModStudio.Services.UserTemplateService::Export
.header 0x3013 3 0x11000569
  IL_0000: newobj 0x06001966  // <>c__DisplayClass22_0::.ctor
  IL_0005: stloc.0
  IL_0006: ldarg.2
  IL_0007: call 0x0A0002F9  // System.IO.Path::GetExtension
  IL_000C: ldstr 0x7000D68E  // ".json"
  IL_0011: ldc.i4.5
  IL_0012: callvirt 0x0A000468  // System.String::Equals
  IL_0017: brtrue.s IL_0024
  IL_0019: ldstr 0x7002B705  // "请将模板导出为 .json 文件。"
  IL_001E: newobj 0x0A0001F7  // System.IO.InvalidDataException::.ctor
  IL_0023: throw
  IL_0024: ldarg.0
  IL_0025: ldarg.1
  IL_0026: ldnull
  IL_0027: call 0x0600194C  // RuinaModStudio.Services.UserTemplateService::Validate
  IL_002C: ldloc.0
  IL_002D: ldarg.1
  IL_002E: call 0x06001951  // RuinaModStudio.Services.UserTemplateService::Serialize
  IL_0033: stfld 0x0400161C  // <>c__DisplayClass22_0::data
  IL_0038: ldarg.2
  IL_0039: ldloc.0
  IL_003A: ldftn 0x06001967  // <>c__DisplayClass22_0::<Export>b__0
  IL_0040: newobj 0x0A0002FE  // ::.ctor
  IL_0045: ldc.i4.1
  IL_0046: call 0x060018F4  // RuinaModStudio.Services.UserDataFile::Write
  IL_004B: ret
.end

.method 0x06001956 RuinaModStudio.Services.UserTemplateService::Import
.header 0x3013 3 0x11000564
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: ldnull
  IL_0003: call 0x06001950  // RuinaModStudio.Services.UserTemplateService::ReadFile
  IL_0008: stloc.0
  IL_0009: ldarg.0
  IL_000A: ldloc.0
  IL_000B: call 0x06001957  // RuinaModStudio.Services.UserTemplateService::ImportCopy
  IL_0010: pop
  IL_0011: ldloc.0
  IL_0012: ret
.end

.method 0x06001957 RuinaModStudio.Services.UserTemplateService::ImportCopy
.header 0x3013 4 0x1100056a
  IL_0000: newobj 0x06001968  // <>c__DisplayClass24_0::.ctor
  IL_0005: stloc.0
  IL_0006: ldarg.1
  IL_0007: callvirt 0x06001B0E  // RuinaModStudio.Models.UserTemplate::get_Name
  IL_000C: stloc.1
  IL_000D: ldarg.0
  IL_000E: ldarg.1
  IL_000F: callvirt 0x06001B10  // RuinaModStudio.Models.UserTemplate::get_Category
  IL_0014: ldloc.1
  IL_0015: call 0x0600194A  // RuinaModStudio.Services.UserTemplateService::TemplatePath
  IL_001A: stloc.2
  IL_001B: ldc.i4.2
  IL_001C: stloc.3
  IL_001D: br.s IL_008D
  IL_001F: ldarg.1
  IL_0020: ldloca.s 4
  IL_0022: ldc.i4.3
  IL_0023: ldc.i4.2
  IL_0024: call 0x0A0000C7  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::.ctor
  IL_0029: ldloca.s 4
  IL_002B: ldloc.1
  IL_002C: call 0x0A0000CB  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_0031: ldloca.s 4
  IL_0033: ldstr 0x70018D52  // " ("
  IL_0038: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_003D: ldloca.s 4
  IL_003F: ldloc.3
  IL_0040: call 0x2B000006  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_0045: ldloca.s 4
  IL_0047: ldstr 0x70018D58  // ")"
  IL_004C: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_0051: ldloca.s 4
  IL_0053: call 0x0A0000CE  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::ToStringAndClear
  IL_0058: callvirt 0x06001B0F  // RuinaModStudio.Models.UserTemplate::set_Name
  IL_005D: ldarg.1
  IL_005E: call 0x0A0000FF  // System.Guid::NewGuid
  IL_0063: stloc.s 5
  IL_0065: ldloca.s 5
  IL_0067: ldstr 0x700014BB  // "N"
  IL_006C: call 0x0A00045E  // System.Guid::ToString
  IL_0071: callvirt 0x06001B0D  // RuinaModStudio.Models.UserTemplate::set_Id
  IL_0076: ldarg.0
  IL_0077: ldarg.1
  IL_0078: callvirt 0x06001B10  // RuinaModStudio.Models.UserTemplate::get_Category
  IL_007D: ldarg.1
  IL_007E: callvirt 0x06001B0E  // RuinaModStudio.Models.UserTemplate::get_Name
  IL_0083: call 0x0600194A  // RuinaModStudio.Services.UserTemplateService::TemplatePath
  IL_0088: stloc.2
  IL_0089: ldloc.3
  IL_008A: ldc.i4.1
  IL_008B: add
  IL_008C: stloc.3
  IL_008D: ldloc.2
  IL_008E: call 0x0A0002AC  // System.IO.File::Exists
  IL_0093: brtrue.s IL_001F
  IL_0095: ldloc.0
  IL_0096: ldarg.1
  IL_0097: call 0x06001951  // RuinaModStudio.Services.UserTemplateService::Serialize
  IL_009C: stfld 0x0400161D  // <>c__DisplayClass24_0::data
  IL_00A1: ldloc.2
  IL_00A2: ldloc.0
  IL_00A3: ldftn 0x06001969  // <>c__DisplayClass24_0::<ImportCopy>b__0
  IL_00A9: newobj 0x0A0002FE  // ::.ctor
  IL_00AE: ldc.i4.0
  IL_00AF: call 0x060018F4  // RuinaModStudio.Services.UserDataFile::Write
  IL_00B4: ldloc.2
  IL_00B5: ret
.end

.method 0x06001958 RuinaModStudio.Services.UserTemplateService::ExportAll
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: call 0x0A0002F9  // System.IO.Path::GetExtension
  IL_0006: ldstr 0x7000E280  // ".zip"
  IL_000B: ldc.i4.5
  IL_000C: callvirt 0x0A000468  // System.String::Equals
  IL_0011: brtrue.s IL_001E
  IL_0013: ldstr 0x7002B729  // "请将模板库备份为 .zip 文件。"
  IL_0018: newobj 0x0A0001F7  // System.IO.InvalidDataException::.ctor
  IL_001D: throw
  IL_001E: ldarg.1
  IL_001F: ldarg.0
  IL_0020: ldftn 0x0600195B  // RuinaModStudio.Services.UserTemplateService::<ExportAll>b__25_0
  IL_0026: newobj 0x0A0002FE  // ::.ctor
  IL_002B: ldc.i4.1
  IL_002C: call 0x060018F4  // RuinaModStudio.Services.UserDataFile::Write
  IL_0031: ret
.end

.method 0x06001959 RuinaModStudio.Services.UserTemplateService::ImportAll
.header 0x301b 5 0x1100056b
  IL_0000: ldarg.1
  IL_0001: call 0x0A0002FD  // System.IO.File::OpenRead
  IL_0006: stloc.0
  IL_0007: ldloc.0
  IL_0008: callvirt 0x0A0008D5  // System.IO.Stream::get_Length
  IL_000D: ldc.i4 71303168
  IL_0012: conv.i8
  IL_0013: ble.s IL_0020
  IL_0015: ldstr 0x7002B74D  // "模板 ZIP 超出大小限制。"
  IL_001A: newobj 0x0A0001F7  // System.IO.InvalidDataException::.ctor
  IL_001F: throw
  IL_0020: ldloc.0
  IL_0021: ldc.i4.0
  IL_0022: newobj 0x0A00095D  // System.IO.Compression.ZipArchive::.ctor
  IL_0027: stloc.1
  IL_0028: ldloc.1
  IL_0029: callvirt 0x0A0008BA  // System.IO.Compression.ZipArchive::get_Entries
  IL_002E: callvirt 0x0A000922  // ::get_Count
  IL_0033: ldc.i4 2000
  IL_0038: ldsfld 0x04001610  // RuinaModStudio.Services.UserTemplateService::Categories
  IL_003D: ldlen
  IL_003E: conv.i4
  IL_003F: add
  IL_0040: ble.s IL_004D
  IL_0042: ldstr 0x7002B76B  // "模板 ZIP 条目过多。"
  IL_0047: newobj 0x0A0001F7  // System.IO.InvalidDataException::.ctor
  IL_004C: throw
  IL_004D: newobj 0x0A000CE4  // ::.ctor
  IL_0052: stloc.2
  IL_0053: call 0x0A000241  // System.StringComparer::get_OrdinalIgnoreCase
  IL_0058: newobj 0x0A000242  // ::.ctor
  IL_005D: stloc.3
  IL_005E: call 0x0A000241  // System.StringComparer::get_OrdinalIgnoreCase
  IL_0063: newobj 0x0A000242  // ::.ctor
  IL_0068: stloc.s 4
  IL_006A: ldc.i4.0
  IL_006B: conv.i8
  IL_006C: stloc.s 5
  IL_006E: ldloc.1
  IL_006F: callvirt 0x0A0008BA  // System.IO.Compression.ZipArchive::get_Entries
  IL_0074: callvirt 0x0A0008BB  // ::GetEnumerator
  IL_0079: stloc.s 7
  IL_007B: br IL_01E6
  IL_0080: ldloc.s 7
  IL_0082: callvirt 0x0A0008BC  // ::get_Current
  IL_0087: stloc.s 8
  IL_0089: ldloc.s 8
  IL_008B: callvirt 0x0A0008BD  // System.IO.Compression.ZipArchiveEntry::get_FullName
  IL_0090: ldc.i4.s 92
  IL_0092: ldc.i4.s 47
  IL_0094: callvirt 0x0A00016F  // System.String::Replace
  IL_0099: stloc.s 9
  IL_009B: ldloc.s 9
  IL_009D: ldc.i4.s 47
  IL_009F: ldc.i4.0
  IL_00A0: callvirt 0x0A0001F6  // System.String::Split
  IL_00A5: stloc.s 10
  IL_00A7: ldloc.s 10
  IL_00A9: ldlen
  IL_00AA: conv.i4
  IL_00AB: ldc.i4.2
  IL_00AC: bne.un.s IL_00F3
  IL_00AE: ldsfld 0x04001610  // RuinaModStudio.Services.UserTemplateService::Categories
  IL_00B3: call 0x0A0005F3  // ::op_Implicit
  IL_00B8: ldloc.s 10
  IL_00BA: ldc.i4.0
  IL_00BB: ldelem.ref
  IL_00BC: call 0x2B000240  // System.MemoryExtensions::Contains
  IL_00C1: brfalse.s IL_00F3
  IL_00C3: ldloc.3
  IL_00C4: ldloc.s 9
  IL_00C6: callvirt 0x0A00028C  // ::Add
  IL_00CB: brfalse.s IL_00F3
  IL_00CD: ldloc.s 8
  IL_00CF: callvirt 0x0A0008BF  // System.IO.Compression.ZipArchiveEntry::get_ExternalAttributes
  IL_00D4: ldc.i4.s 16
  IL_00D6: shr
  IL_00D7: ldc.i4 61440
  IL_00DC: and
  IL_00DD: ldc.i4 40960
  IL_00E2: beq.s IL_00F3
  IL_00E4: ldloc.s 8
  IL_00E6: callvirt 0x0A0008BF  // System.IO.Compression.ZipArchiveEntry::get_ExternalAttributes
  IL_00EB: ldc.i4 1024
  IL_00F0: and
  IL_00F1: brfalse.s IL_0105
  IL_00F3: ldstr 0x7002B785  // "不支持的模板 ZIP 条目："
  IL_00F8: ldloc.s 9
  IL_00FA: call 0x0A0000DE  // System.String::Concat
  IL_00FF: newobj 0x0A0001F7  // System.IO.InvalidDataException::.ctor
  IL_0104: throw
  IL_0105: ldloc.s 10
  IL_0107: ldc.i4.1
  IL_0108: ldelem.ref
  IL_0109: callvirt 0x0A0000D0  // System.String::get_Length
  IL_010E: brtrue.s IL_011C
  IL_0110: ldloc.s 8
  IL_0112: callvirt 0x0A0008C0  // System.IO.Compression.ZipArchiveEntry::get_Length
  IL_0117: brfalse IL_01E6
  IL_011C: ldloc.s 9
  IL_011E: ldstr 0x7000D68E  // ".json"
  IL_0123: ldc.i4.5
  IL_0124: callvirt 0x0A000354  // System.String::EndsWith
  IL_0129: brfalse.s IL_0136
  IL_012B: ldloc.s 9
  IL_012D: ldc.i4.s 58
  IL_012F: callvirt 0x0A0008B3  // System.String::Contains
  IL_0134: brfalse.s IL_0148
  IL_0136: ldstr 0x7002B7A3  // "模板库只能包含分类目录中的 JSON 文件："
  IL_013B: ldloc.s 9
  IL_013D: call 0x0A0000DE  // System.String::Concat
  IL_0142: newobj 0x0A0001F7  // System.IO.InvalidDataException::.ctor
  IL_0147: throw
  IL_0148: ldloc.2
  IL_0149: callvirt 0x0A000CE6  // ::get_Count
  IL_014E: ldc.i4 2000
  IL_0153: bge.s IL_0167
  IL_0155: ldloc.s 8
  IL_0157: callvirt 0x0A0008C0  // System.IO.Compression.ZipArchiveEntry::get_Length
  IL_015C: ldc.i4 67108864
  IL_0161: conv.i8
  IL_0162: ldloc.s 5
  IL_0164: sub
  IL_0165: ble.s IL_0172
  IL_0167: ldstr 0x7002B7D1  // "模板库超过 2000 个模板或 64 MiB。"
  IL_016C: newobj 0x0A0001F7  // System.IO.InvalidDataException::.ctor
  IL_0171: throw
  IL_0172: ldloc.s 5
  IL_0174: ldloc.s 8
  IL_0176: callvirt 0x0A0008C0  // System.IO.Compression.ZipArchiveEntry::get_Length
  IL_017B: add
  IL_017C: stloc.s 5
  IL_017E: ldloc.s 8
  IL_0180: callvirt 0x0A0008C8  // System.IO.Compression.ZipArchiveEntry::Open
  IL_0185: stloc.s 11
  IL_0187: ldarg.0
  IL_0188: ldloc.s 11
  IL_018A: ldloc.s 8
  IL_018C: callvirt 0x0A0008C0  // System.IO.Compression.ZipArchiveEntry::get_Length
  IL_0191: ldloc.s 10
  IL_0193: ldc.i4.0
  IL_0194: ldelem.ref
  IL_0195: call 0x0600194F  // RuinaModStudio.Services.UserTemplateService::Read
  IL_019A: stloc.s 12
  IL_019C: ldloc.s 4
  IL_019E: ldarg.0
  IL_019F: ldloc.s 12
  IL_01A1: callvirt 0x06001B10  // RuinaModStudio.Models.UserTemplate::get_Category
  IL_01A6: ldloc.s 12
  IL_01A8: callvirt 0x06001B0E  // RuinaModStudio.Models.UserTemplate::get_Name
  IL_01AD: call 0x0600194A  // RuinaModStudio.Services.UserTemplateService::TemplatePath
  IL_01B2: callvirt 0x0A00028C  // ::Add
  IL_01B7: brtrue.s IL_01D0
  IL_01B9: ldstr 0x7002B801  // "ZIP 中存在同名模板："
  IL_01BE: ldloc.s 12
  IL_01C0: callvirt 0x06001B0E  // RuinaModStudio.Models.UserTemplate::get_Name
  IL_01C5: call 0x0A0000DE  // System.String::Concat
  IL_01CA: newobj 0x0A0001F7  // System.IO.InvalidDataException::.ctor
  IL_01CF: throw
  IL_01D0: ldloc.2
  IL_01D1: ldloc.s 12
  IL_01D3: callvirt 0x0A000CE5  // ::Add
  IL_01D8: leave.s IL_01E6
  IL_01DA: ldloc.s 11
  IL_01DC: brfalse.s IL_01E5
  IL_01DE: ldloc.s 11
  IL_01E0: callvirt 0x0A00005F  // System.IDisposable::Dispose
  IL_01E5: endfinally
  IL_01E6: ldloc.s 7
  IL_01E8: callvirt 0x0A00005D  // System.Collections.IEnumerator::MoveNext
  IL_01ED: brtrue IL_0080
  IL_01F2: leave.s IL_0200
  IL_01F4: ldloc.s 7
  IL_01F6: brfalse.s IL_01FF
  IL_01F8: ldloc.s 7
  IL_01FA: callvirt 0x0A00005F  // System.IDisposable::Dispose
  IL_01FF: endfinally
  IL_0200: newobj 0x0A00016A  // ::.ctor
  IL_0205: stloc.s 6
  IL_0207: ldloc.2
  IL_0208: callvirt 0x0A000CE7  // ::GetEnumerator
  IL_020D: stloc.s 13
  IL_020F: br.s IL_0229
  IL_0211: ldloca.s 13
  IL_0213: call 0x0A000CE8  // ::get_Current
  IL_0218: stloc.s 14
  IL_021A: ldloc.s 6
  IL_021C: ldarg.0
  IL_021D: ldloc.s 14
  IL_021F: call 0x06001957  // RuinaModStudio.Services.UserTemplateService::ImportCopy
  IL_0224: callvirt 0x0A0001FA  // ::Add
  IL_0229: ldloca.s 13
  IL_022B: call 0x0A000CE9  // ::MoveNext
  IL_0230: brtrue.s IL_0211
  IL_0232: leave.s IL_0242
  IL_0234: ldloca.s 13
  IL_0236: constrained. 0x1B00041A
  IL_023C: callvirt 0x0A00005F  // System.IDisposable::Dispose
  IL_0241: endfinally
  IL_0242: ldloc.s 6
  IL_0244: callvirt 0x0A00034F  // ::get_Count
  IL_0249: stloc.s 15
  IL_024B: leave IL_0308
  IL_0250: stloc.s 16
  IL_0252: newobj 0x0A00016A  // ::.ctor
  IL_0257: stloc.s 17
  IL_0259: ldloc.s 6
  IL_025B: callvirt 0x0A0002E1  // ::GetEnumerator
  IL_0260: stloc.s 18
  IL_0262: br.s IL_02B1
  IL_0264: ldloca.s 18
  IL_0266: call 0x0A0002E2  // ::get_Current
  IL_026B: stloc.s 19
  IL_026D: ldloc.s 19
  IL_026F: call 0x0A00053D  // System.IO.File::Delete
  IL_0274: leave.s IL_02B1
  IL_0276: isinst 0x01000059  // System.Exception
  IL_027B: dup
  IL_027C: brtrue.s IL_0282
  IL_027E: pop
  IL_027F: ldc.i4.0
  IL_0280: br.s IL_02A3
  IL_0282: stloc.s 20
  IL_0284: ldloc.s 20
  IL_0286: isinst 0x01000134  // System.IO.IOException
  IL_028B: brtrue.s IL_0296
  IL_028D: ldloc.s 20
  IL_028F: isinst 0x01000149  // System.UnauthorizedAccessException
  IL_0294: brfalse.s IL_029B
  IL_0296: ldc.i4.1
  IL_0297: stloc.s 21
  IL_0299: br.s IL_029E
  IL_029B: ldc.i4.0
  IL_029C: stloc.s 21
  IL_029E: ldloc.s 21
  IL_02A0: ldc.i4.0
  IL_02A1: cgt.un
  IL_02A3: endfilter
  IL_02A5: pop
  IL_02A6: ldloc.s 17
  IL_02A8: ldloc.s 19
  IL_02AA: callvirt 0x0A0001FA  // ::Add
  IL_02AF: leave.s IL_02B1
  IL_02B1: ldloca.s 18
  IL_02B3: call 0x0A0002E3  // ::MoveNext
  IL_02B8: brtrue.s IL_0264
  IL_02BA: leave.s IL_02CA
  IL_02BC: ldloca.s 18
  IL_02BE: constrained. 0x1B00008F
  IL_02C4: callvirt 0x0A00005F  // System.IDisposable::Dispose
  IL_02C9: endfinally
  IL_02CA: ldloc.s 17
  IL_02CC: callvirt 0x0A00034F  // ::get_Count
  IL_02D1: ldc.i4.0
  IL_02D2: ble.s IL_02F2
  IL_02D4: ldstr 0x7002B81B  // "导入失败，以下新增模板未能撤回："
  IL_02D9: ldstr 0x70022A24  // ", "
  IL_02DE: ldloc.s 17
  IL_02E0: call 0x0A0001EE  // System.String::Join
  IL_02E5: call 0x0A0000DE  // System.String::Concat
  IL_02EA: ldloc.s 16
  IL_02EC: newobj 0x0A000A5A  // System.IO.IOException::.ctor
  IL_02F1: throw
  IL_02F2: rethrow
  IL_02F4: ldloc.1
  IL_02F5: brfalse.s IL_02FD
  IL_02F7: ldloc.1
  IL_02F8: callvirt 0x0A00005F  // System.IDisposable::Dispose
  IL_02FD: endfinally
  IL_02FE: ldloc.0
  IL_02FF: brfalse.s IL_0307
  IL_0301: ldloc.0
  IL_0302: callvirt 0x0A00005F  // System.IDisposable::Dispose
  IL_0307: endfinally
  IL_0308: ldloc.s 15
  IL_030A: ret
.eh.fat 2 391 83 474 12 0
.eh.fat 2 123 377 500 12 0
.eh.fat 2 527 37 564 14 0
.eh.fat 1 621 9 677 12 630
.eh.fat 2 610 90 700 14 0
.eh.fat 0 519 73 592 164 16777305
.eh.fat 2 40 716 756 10 0
.eh.fat 2 7 759 766 10 0
.end

.method 0x0600195A RuinaModStudio.Services.UserTemplateService::.cctor
.header 0x2 8 0x0
  IL_0000: ldc.i4.4
  IL_0001: newarr 0x01000006  // System.String
  IL_0006: dup
  IL_0007: ldc.i4.0
  IL_0008: ldstr 0x70002D8A  // "Card"
  IL_000D: stelem.ref
  IL_000E: dup
  IL_000F: ldc.i4.1
  IL_0010: ldstr 0x70002D94  // "Keypage"
  IL_0015: stelem.ref
  IL_0016: dup
  IL_0017: ldc.i4.2
  IL_0018: ldstr 0x70002DA4  // "Passive"
  IL_001D: stelem.ref
  IL_001E: dup
  IL_001F: ldc.i4.3
  IL_0020: ldstr 0x70002DB4  // "Code"
  IL_0025: stelem.ref
  IL_0026: stsfld 0x04001610  // RuinaModStudio.Services.UserTemplateService::Categories
  IL_002B: newobj 0x0A0009E1  // System.Text.Json.JsonSerializerOptions::.ctor
  IL_0030: dup
  IL_0031: ldc.i4.1
  IL_0032: callvirt 0x0A0000FD  // System.Text.Json.JsonSerializerOptions::set_WriteIndented
  IL_0037: stsfld 0x04001611  // RuinaModStudio.Services.UserTemplateService::JsonOptions
  IL_003C: ret
.end

.method 0x0600195B RuinaModStudio.Services.UserTemplateService::<ExportAll>b__25_0
.header 0x301b 4 0x1100056c
  IL_0000: ldarg.1
  IL_0001: ldc.i4.1
  IL_0002: ldc.i4.1
  IL_0003: newobj 0x0A000ACB  // System.IO.Compression.ZipArchive::.ctor
  IL_0008: stloc.0
  IL_0009: call 0x0A000241  // System.StringComparer::get_OrdinalIgnoreCase
  IL_000E: newobj 0x0A000242  // ::.ctor
  IL_0013: stloc.1
  IL_0014: ldc.i4.0
  IL_0015: conv.i8
  IL_0016: stloc.2
  IL_0017: ldsfld 0x04001610  // RuinaModStudio.Services.UserTemplateService::Categories
  IL_001C: stloc.3
  IL_001D: ldc.i4.0
  IL_001E: stloc.s 4
  IL_0020: br IL_012B
  IL_0025: ldloc.3
  IL_0026: ldloc.s 4
  IL_0028: ldelem.ref
  IL_0029: stloc.s 5
  IL_002B: ldarg.0
  IL_002C: ldloc.s 5
  IL_002E: call 0x06001949  // RuinaModStudio.Services.UserTemplateService::CategoryPath
  IL_0033: stloc.s 6
  IL_0035: ldloc.s 6
  IL_0037: call 0x0A0000DD  // System.IO.Directory::Exists
  IL_003C: brfalse IL_0125
  IL_0041: ldloc.s 6
  IL_0043: ldstr 0x70013479  // "*.json"
  IL_0048: call 0x0A0009E5  // System.IO.Directory::EnumerateFiles
  IL_004D: callvirt 0x0A00028A  // ::GetEnumerator
  IL_0052: stloc.s 7
  IL_0054: br IL_010B
  IL_0059: ldloc.s 7
  IL_005B: callvirt 0x0A00028B  // ::get_Current
  IL_0060: stloc.s 8
  IL_0062: ldarg.0
  IL_0063: ldloc.s 8
  IL_0065: ldloc.s 5
  IL_0067: call 0x06001950  // RuinaModStudio.Services.UserTemplateService::ReadFile
  IL_006C: stloc.s 9
  IL_006E: ldloc.1
  IL_006F: ldarg.0
  IL_0070: ldloc.s 5
  IL_0072: ldloc.s 9
  IL_0074: callvirt 0x06001B0E  // RuinaModStudio.Models.UserTemplate::get_Name
  IL_0079: call 0x0600194A  // RuinaModStudio.Services.UserTemplateService::TemplatePath
  IL_007E: callvirt 0x0A00028C  // ::Add
  IL_0083: brtrue.s IL_009C
  IL_0085: ldstr 0x7002B83D  // "模板库中存在同名模板："
  IL_008A: ldloc.s 9
  IL_008C: callvirt 0x06001B0E  // RuinaModStudio.Models.UserTemplate::get_Name
  IL_0091: call 0x0A0000DE  // System.String::Concat
  IL_0096: newobj 0x0A0001F7  // System.IO.InvalidDataException::.ctor
  IL_009B: throw
  IL_009C: ldloc.s 9
  IL_009E: call 0x06001951  // RuinaModStudio.Services.UserTemplateService::Serialize
  IL_00A3: stloc.s 10
  IL_00A5: ldloc.2
  IL_00A6: ldloc.s 10
  IL_00A8: ldlen
  IL_00A9: conv.i4
  IL_00AA: conv.i8
  IL_00AB: add
  IL_00AC: stloc.2
  IL_00AD: ldloc.1
  IL_00AE: callvirt 0x0A000244  // ::get_Count
  IL_00B3: ldc.i4 2000
  IL_00B8: bgt.s IL_00C3
  IL_00BA: ldloc.2
  IL_00BB: ldc.i4 67108864
  IL_00C0: conv.i8
  IL_00C1: ble.s IL_00CE
  IL_00C3: ldstr 0x7002B7D1  // "模板库超过 2000 个模板或 64 MiB。"
  IL_00C8: newobj 0x0A0001F7  // System.IO.InvalidDataException::.ctor
  IL_00CD: throw
  IL_00CE: ldloc.0
  IL_00CF: ldloc.s 5
  IL_00D1: ldstr 0x7000E685  // "/"
  IL_00D6: ldloc.s 8
  IL_00D8: call 0x0A0000E0  // System.IO.Path::GetFileName
  IL_00DD: call 0x0A00016E  // System.String::Concat
  IL_00E2: ldc.i4.0
  IL_00E3: callvirt 0x0A000AC7  // System.IO.Compression.ZipArchive::CreateEntry
  IL_00E8: callvirt 0x0A0008C8  // System.IO.Compression.ZipArchiveEntry::Open
  IL_00ED: stloc.s 11
  IL_00EF: ldloc.s 11
  IL_00F1: ldloc.s 10
  IL_00F3: call 0x0A00045C  // ::op_Implicit
  IL_00F8: callvirt 0x0A000581  // System.IO.Stream::Write
  IL_00FD: leave.s IL_010B
  IL_00FF: ldloc.s 11
  IL_0101: brfalse.s IL_010A
  IL_0103: ldloc.s 11
  IL_0105: callvirt 0x0A00005F  // System.IDisposable::Dispose
  IL_010A: endfinally
  IL_010B: ldloc.s 7
  IL_010D: callvirt 0x0A00005D  // System.Collections.IEnumerator::MoveNext
  IL_0112: brtrue IL_0059
  IL_0117: leave.s IL_0125
  IL_0119: ldloc.s 7
  IL_011B: brfalse.s IL_0124
  IL_011D: ldloc.s 7
  IL_011F: callvirt 0x0A00005F  // System.IDisposable::Dispose
  IL_0124: endfinally
  IL_0125: ldloc.s 4
  IL_0127: ldc.i4.1
  IL_0128: add
  IL_0129: stloc.s 4
  IL_012B: ldloc.s 4
  IL_012D: ldloc.3
  IL_012E: ldlen
  IL_012F: conv.i4
  IL_0130: blt IL_0025
  IL_0135: leave.s IL_0141
  IL_0137: ldloc.0
  IL_0138: brfalse.s IL_0140
  IL_013A: ldloc.0
  IL_013B: callvirt 0x0A00005F  // System.IDisposable::Dispose
  IL_0140: endfinally
  IL_0141: ret
.eh.fat 2 239 16 255 12 0
.eh.fat 2 84 197 281 12 0
.eh.fat 2 9 302 311 10 0
.end

.method 0x0600195C <>c::.cctor
.header 0x2 8 0x0
  IL_0000: newobj 0x0600195D  // <>c::.ctor
  IL_0005: stsfld 0x04001614  // <>c::<>9
  IL_000A: ret
.end

.method 0x0600195E <>c::<TemplatePath>b__11_0
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: call 0x0A0009CF  // System.Char::IsControl
  IL_0006: brtrue.s IL_0017
  IL_0008: ldstr 0x7001D257  // "<>:\"/\\|?*"
  IL_000D: ldarg.1
  IL_000E: call 0x0A0008B3  // System.String::Contains
  IL_0013: brtrue.s IL_0017
  IL_0015: ldarg.1
  IL_0016: ret
  IL_0017: ldc.i4.s 95
  IL_0019: ret
.end

.method 0x0600195F <>c::<Validate>b__13_0
.header 0x2 8 0x0
  IL_0000: ldarga.s 1
  IL_0002: call 0x0A000518  // ::get_Key
  IL_0007: call 0x0A0000F8  // System.String::IsNullOrWhiteSpace
  IL_000C: brtrue.s IL_0019
  IL_000E: ldarga.s 1
  IL_0010: call 0x0A000519  // ::get_Value
  IL_0015: ldnull
  IL_0016: ceq
  IL_0018: ret
  IL_0019: ldc.i4.1
  IL_001A: ret
.end

.method 0x06001960 <>c::<CleanLabels>b__14_0
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: call 0x0A0000F8  // System.String::IsNullOrWhiteSpace
  IL_0006: brtrue.s IL_0034
  IL_0008: ldarg.1
  IL_0009: callvirt 0x0A0000D0  // System.String::get_Length
  IL_000E: ldc.i4.s 64
  IL_0010: bgt.s IL_0034
  IL_0012: ldarg.1
  IL_0013: ldsfld 0x04001613  // <>O::<0>__IsControl
  IL_0018: dup
  IL_0019: brtrue.s IL_002E
  IL_001B: pop
  IL_001C: ldnull
  IL_001D: ldftn 0x0A0009CF  // System.Char::IsControl
  IL_0023: newobj 0x0A0007FF  // ::.ctor
  IL_0028: dup
  IL_0029: stsfld 0x04001613  // <>O::<0>__IsControl
  IL_002E: call 0x2B0004CA  // System.Linq.Enumerable::Any
  IL_0033: ret
  IL_0034: ldc.i4.1
  IL_0035: ret
.end

.method 0x06001961 <>c::<CleanLabels>b__14_1
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: callvirt 0x0A000108  // System.String::Trim
  IL_0006: ret
.end

.method 0x06001962 <>c::<List>b__19_0
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: callvirt 0x06001B10  // RuinaModStudio.Models.UserTemplate::get_Category
  IL_0006: ret
.end

.method 0x06001963 <>c::<List>b__19_1
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: callvirt 0x06001B0E  // RuinaModStudio.Models.UserTemplate::get_Name
  IL_0006: ret
.end

.method 0x06001965 <>c__DisplayClass20_0::<Save>b__0
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: ldarg.0
  IL_0002: ldfld 0x0400161B  // <>c__DisplayClass20_0::data
  IL_0007: call 0x0A00045C  // ::op_Implicit
  IL_000C: callvirt 0x0A000581  // System.IO.Stream::Write
  IL_0011: ret
.end

.method 0x06001967 <>c__DisplayClass22_0::<Export>b__0
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: ldarg.0
  IL_0002: ldfld 0x0400161C  // <>c__DisplayClass22_0::data
  IL_0007: call 0x0A00045C  // ::op_Implicit
  IL_000C: callvirt 0x0A000581  // System.IO.Stream::Write
  IL_0011: ret
.end

.method 0x06001969 <>c__DisplayClass24_0::<ImportCopy>b__0
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: ldarg.0
  IL_0002: ldfld 0x0400161D  // <>c__DisplayClass24_0::data
  IL_0007: call 0x0A00045C  // ::op_Implicit
  IL_000C: callvirt 0x0A000581  // System.IO.Stream::Write
  IL_0011: ret
.end
