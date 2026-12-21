
.method 0x06001825 RuinaModStudio.Services.ArtStore::PathFor
.header 0x2 8 0x0
  IL_0000: call 0x060018F0  // RuinaModStudio.Services.UserDataFile::get_StudioDirectory
  IL_0005: ldstr 0x700032A0  // "Artwork"
  IL_000A: ldarg.1
  IL_000B: ldarg.0
  IL_000C: call 0x06000C9E  // RuinaModStudio.Services.ModProjectService::ProjectKey
  IL_0011: ldstr 0x7000D68E  // ".json"
  IL_0016: call 0x0A0000DE  // System.String::Concat
  IL_001B: call 0x0A00045F  // System.IO.Path::Combine
  IL_0020: ret
.end

.method 0x06001826 RuinaModStudio.Services.ArtStore::Load
.header 0x301b 2 0x11000538
  IL_0000: ldarg.0
  IL_0001: call 0x0A0002AC  // System.IO.File::Exists
  IL_0006: brtrue.s IL_0012
  IL_0008: ldloca.s 1
  IL_000A: initobj 0x1B0003FF
  IL_0010: ldloc.1
  IL_0011: ret
  IL_0012: ldarg.0
  IL_0013: call 0x06000CF6  // RuinaModStudio.Services.ModProjectService::RequireWritableDestination
  IL_0018: ldarg.0
  IL_0019: call 0x0A0002FD  // System.IO.File::OpenRead
  IL_001E: stloc.0
  IL_001F: ldloc.0
  IL_0020: callvirt 0x0A0008D5  // System.IO.Stream::get_Length
  IL_0025: ldc.i4 4194304
  IL_002A: conv.i8
  IL_002B: ble.s IL_0038
  IL_002D: ldstr 0x7002AA1B  // "制作参数超过 4 MiB，请检查参数文件。"
  IL_0032: newobj 0x0A0001F7  // System.IO.InvalidDataException::.ctor
  IL_0037: throw
  IL_0038: ldloc.0
  IL_0039: ldnull
  IL_003A: call 0x2B0005E4  // System.Text.Json.JsonSerializer::Deserialize
  IL_003F: dup
  IL_0040: box 0x1B0003FF
  IL_0045: brtrue.s IL_0053
  IL_0047: pop
  IL_0048: ldstr 0x7002AA47  // "制作参数为空。"
  IL_004D: newobj 0x0A0001F7  // System.IO.InvalidDataException::.ctor
  IL_0052: throw
  IL_0053: stloc.1
  IL_0054: leave.s IL_0060
  IL_0056: ldloc.0
  IL_0057: brfalse.s IL_005F
  IL_0059: ldloc.0
  IL_005A: callvirt 0x0A00005F  // System.IDisposable::Dispose
  IL_005F: endfinally
  IL_0060: ldloc.1
  IL_0061: ret
.eh.small 2 31 55 86 10 0
.end

.method 0x06001827 RuinaModStudio.Services.ArtStore::Save
.header 0x3013 3 0x11000539
  IL_0000: newobj 0x0A000CAB  // ::.ctor
  IL_0005: stloc.0
  IL_0006: ldloc.0
  IL_0007: ldarg.1
  IL_0008: ldnull
  IL_0009: call 0x2B0005E5  // System.Text.Json.JsonSerializer::SerializeToUtf8Bytes
  IL_000E: stfld 0x0A000CAC  // ::bytes
  IL_0013: ldloc.0
  IL_0014: ldfld 0x0A000CAC  // ::bytes
  IL_0019: ldlen
  IL_001A: conv.i4
  IL_001B: ldc.i4 4194304
  IL_0020: ble.s IL_002D
  IL_0022: ldstr 0x7002AA57  // "制作参数超过 4 MiB，请减少条目。"
  IL_0027: newobj 0x0A0001F7  // System.IO.InvalidDataException::.ctor
  IL_002C: throw
  IL_002D: ldarg.0
  IL_002E: ldloc.0
  IL_002F: ldftn 0x0A000CAD  // ::<Save>b__0
  IL_0035: newobj 0x0A0002FE  // ::.ctor
  IL_003A: ldc.i4.1
  IL_003B: call 0x060018F4  // RuinaModStudio.Services.UserDataFile::Write
  IL_0040: ret
.end

.method 0x06001828 RuinaModStudio.Services.ArtStore::Assets
.header 0x3013 5 0x1100053a
  IL_0000: newobj 0x06001831  // <>c__DisplayClass3_0::.ctor
  IL_0005: stloc.0
  IL_0006: ldloc.0
  IL_0007: ldarg.0
  IL_0008: stfld 0x04001587  // <>c__DisplayClass3_0::project
  IL_000D: ldloc.0
  IL_000E: ldfld 0x04001587  // <>c__DisplayClass3_0::project
  IL_0013: ldc.i4.1
  IL_0014: newarr 0x01000006  // System.String
  IL_0019: dup
  IL_001A: ldc.i4.0
  IL_001B: ldstr 0x7000361E  // "Resource"
  IL_0020: stelem.ref
  IL_0021: call 0x06000CEC  // RuinaModStudio.Services.ModProjectService::ProjectPath
  IL_0026: stloc.1
  IL_0027: ldloc.1
  IL_0028: call 0x0A0000DD  // System.IO.Directory::Exists
  IL_002D: brtrue.s IL_0035
  IL_002F: call 0x2B00000A  // System.Array::Empty
  IL_0034: ret
  IL_0035: ldloc.1
  IL_0036: call 0x06000CED  // RuinaModStudio.Services.ModProjectService::EnumerateProjectFiles
  IL_003B: ldsfld 0x04001584  // <>c::<>9__3_0
  IL_0040: dup
  IL_0041: brtrue.s IL_005A
  IL_0043: pop
  IL_0044: ldsfld 0x04001583  // <>c::<>9
  IL_0049: ldftn 0x0600182D  // <>c::<Assets>b__3_0
  IL_004F: newobj 0x0A0000B3  // ::.ctor
  IL_0054: dup
  IL_0055: stsfld 0x04001584  // <>c::<>9__3_0
  IL_005A: call 0x2B000002  // System.Linq.Enumerable::Where
  IL_005F: ldloc.0
  IL_0060: ldftn 0x06001832  // <>c__DisplayClass3_0::<Assets>b__1
  IL_0066: newobj 0x0A0001F0  // ::.ctor
  IL_006B: call 0x2B00002F  // System.Linq.Enumerable::Select
  IL_0070: call 0x0A000241  // System.StringComparer::get_OrdinalIgnoreCase
  IL_0075: call 0x2B0001C9  // System.Linq.Enumerable::Order
  IL_007A: call 0x2B000003  // System.Linq.Enumerable::ToArray
  IL_007F: ret
.end

.method 0x06001829 RuinaModStudio.Services.ArtStore::Picture
.header 0x3013 2 0x1100019f
  IL_0000: ldarg.0
  IL_0001: call 0x0A0002F9  // System.IO.Path::GetExtension
  IL_0006: callvirt 0x0A0002FA  // System.String::ToLowerInvariant
  IL_000B: stloc.0
  IL_000C: ldloc.0
  IL_000D: ldstr 0x70003654  // ".png"
  IL_0012: call 0x0A000062  // System.String::op_Equality
  IL_0017: brtrue.s IL_0033
  IL_0019: ldloc.0
  IL_001A: ldstr 0x7000365E  // ".jpg"
  IL_001F: call 0x0A000062  // System.String::op_Equality
  IL_0024: brtrue.s IL_0033
  IL_0026: ldloc.0
  IL_0027: ldstr 0x70003668  // ".jpeg"
  IL_002C: call 0x0A000062  // System.String::op_Equality
  IL_0031: brfalse.s IL_0037
  IL_0033: ldc.i4.1
  IL_0034: stloc.1
  IL_0035: br.s IL_0039
  IL_0037: ldc.i4.0
  IL_0038: stloc.1
  IL_0039: ldloc.1
  IL_003A: ret
.end

.method 0x0600182A RuinaModStudio.Services.ArtStore::ImagePath
.header 0x3013 5 0x1100046c
  IL_0000: ldarg.1
  IL_0001: call 0x06001829  // RuinaModStudio.Services.ArtStore::Picture
  IL_0006: brfalse.s IL_0063
  IL_0008: ldarg.1
  IL_0009: ldstr 0x7000361E  // "Resource"
  IL_000E: call 0x0A000476  // System.String::op_Implicit
  IL_0013: ldsfld 0x0A000477  // System.IO.Path::DirectorySeparatorChar
  IL_0018: stloc.0
  IL_0019: ldloca.s 0
  IL_001B: newobj 0x0A000478  // ::.ctor
  IL_0020: call 0x0A000479  // System.String::Concat
  IL_0025: ldc.i4.5
  IL_0026: callvirt 0x0A0006DB  // System.String::StartsWith
  IL_002B: brfalse.s IL_0063
  IL_002D: ldarg.1
  IL_002E: ldtoken 0x040016E5  // <PrivateImplementationDetails>::C307DE5C9AE9F7BA0F419546F2AB4C767642FCDC67431E87DF2F13DDD3AEDA532
  IL_0033: call 0x2B00052C  // System.Runtime.CompilerServices.RuntimeHelpers::CreateSpan
  IL_0038: callvirt 0x0A0009D6  // System.String::Split
  IL_003D: ldsfld 0x04001585  // <>c::<>9__5_0
  IL_0042: dup
  IL_0043: brtrue.s IL_005C
  IL_0045: pop
  IL_0046: ldsfld 0x04001583  // <>c::<>9
  IL_004B: ldftn 0x0600182E  // <>c::<ImagePath>b__5_0
  IL_0051: newobj 0x0A0000B3  // ::.ctor
  IL_0056: dup
  IL_0057: stsfld 0x04001585  // <>c::<>9__5_0
  IL_005C: call 0x2B00002E  // System.Linq.Enumerable::Any
  IL_0061: brfalse.s IL_006E
  IL_0063: ldstr 0x7002AA7F  // "请选择工程资源内的图片。"
  IL_0068: newobj 0x0A0001F7  // System.IO.InvalidDataException::.ctor
  IL_006D: throw
  IL_006E: ldarg.0
  IL_006F: ldc.i4.1
  IL_0070: newarr 0x01000006  // System.String
  IL_0075: dup
  IL_0076: ldc.i4.0
  IL_0077: ldarg.1
  IL_0078: stelem.ref
  IL_0079: call 0x06000CEC  // RuinaModStudio.Services.ModProjectService::ProjectPath
  IL_007E: ret
.end

.method 0x0600182B <>c::.cctor
.header 0x2 8 0x0
  IL_0000: newobj 0x0600182C  // <>c::.ctor
  IL_0005: stsfld 0x04001583  // <>c::<>9
  IL_000A: ret
.end

.method 0x0600182D <>c::<Assets>b__3_0
.header 0x3013 2 0x1100019f
  IL_0000: ldarg.1
  IL_0001: call 0x0A0002F9  // System.IO.Path::GetExtension
  IL_0006: callvirt 0x0A0002FA  // System.String::ToLowerInvariant
  IL_000B: stloc.0
  IL_000C: ldloc.0
  IL_000D: ldstr 0x70003654  // ".png"
  IL_0012: call 0x0A000062  // System.String::op_Equality
  IL_0017: brtrue.s IL_005A
  IL_0019: ldloc.0
  IL_001A: ldstr 0x7000365E  // ".jpg"
  IL_001F: call 0x0A000062  // System.String::op_Equality
  IL_0024: brtrue.s IL_005A
  IL_0026: ldloc.0
  IL_0027: ldstr 0x70003668  // ".jpeg"
  IL_002C: call 0x0A000062  // System.String::op_Equality
  IL_0031: brtrue.s IL_005A
  IL_0033: ldloc.0
  IL_0034: ldstr 0x700062E9  // ".wav"
  IL_0039: call 0x0A000062  // System.String::op_Equality
  IL_003E: brtrue.s IL_005A
  IL_0040: ldloc.0
  IL_0041: ldstr 0x7000E7B1  // ".ogg"
  IL_0046: call 0x0A000062  // System.String::op_Equality
  IL_004B: brtrue.s IL_005A
  IL_004D: ldloc.0
  IL_004E: ldstr 0x7000E7BB  // ".mp3"
  IL_0053: call 0x0A000062  // System.String::op_Equality
  IL_0058: brfalse.s IL_005E
  IL_005A: ldc.i4.1
  IL_005B: stloc.1
  IL_005C: br.s IL_0060
  IL_005E: ldc.i4.0
  IL_005F: stloc.1
  IL_0060: ldloc.1
  IL_0061: ret
.end

.method 0x0600182E <>c::<ImagePath>b__5_0
.header 0x3013 2 0x1100000a
  IL_0000: ldarg.1
  IL_0001: ldstr 0x700139C2  // "."
  IL_0006: call 0x0A000062  // System.String::op_Equality
  IL_000B: brtrue.s IL_001A
  IL_000D: ldarg.1
  IL_000E: ldstr 0x7000647D  // ".."
  IL_0013: call 0x0A000062  // System.String::op_Equality
  IL_0018: brfalse.s IL_001E
  IL_001A: ldc.i4.1
  IL_001B: stloc.0
  IL_001C: br.s IL_0020
  IL_001E: ldc.i4.0
  IL_001F: stloc.0
  IL_0020: ldloc.0
  IL_0021: ret
.end

.method 0x06001830 <>c__DisplayClass2_0`1::<Save>b__0
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: ldarg.0
  IL_0002: ldfld 0x0A000CAE  // ::bytes
  IL_0007: call 0x0A00045C  // ::op_Implicit
  IL_000C: callvirt 0x0A000581  // System.IO.Stream::Write
  IL_0011: ret
.end

.method 0x06001832 <>c__DisplayClass3_0::<Assets>b__1
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04001587  // <>c__DisplayClass3_0::project
  IL_0006: callvirt 0x06001A76  // RuinaModStudio.Models.ModProject::get_RootPath
  IL_000B: ldarg.1
  IL_000C: call 0x0A000353  // System.IO.Path::GetRelativePath
  IL_0011: ret
.end
