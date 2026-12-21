
.method 0x060013AA RuinaModStudio.Services.LocalLogs::Read
.header 0x301b 5 0x110004df
  IL_0000: ldarg.0
  IL_0001: ldc.i4.3
  IL_0002: ldc.i4.1
  IL_0003: ldc.i4.7
  IL_0004: newobj 0x0A0008EB  // System.IO.FileStream::.ctor
  IL_0009: stloc.1
  IL_000A: ldloc.1
  IL_000B: callvirt 0x0A0008F7  // System.IO.Stream::get_Length
  IL_0010: ldc.i4 67108864
  IL_0015: conv.i8
  IL_0016: ble.s IL_0023
  IL_0018: ldstr 0x700268AA  // "日志超过 64 MiB，请选择较小的日志分段。"
  IL_001D: newobj 0x0A0001F7  // System.IO.InvalidDataException::.ctor
  IL_0022: throw
  IL_0023: ldloc.1
  IL_0024: call 0x0A000640  // System.Text.Encoding::get_UTF8
  IL_0029: ldc.i4.1
  IL_002A: newobj 0x0A000BB2  // System.IO.StreamReader::.ctor
  IL_002F: stloc.2
  IL_0030: ldc.i4.0
  IL_0031: stloc.3
  IL_0032: ldloca.s 0
  IL_0034: ldc.i4.0
  IL_0035: stfld 0x04001404  // <>c__DisplayClass1_0::first
  IL_003A: ldloca.s 0
  IL_003C: ldnull
  IL_003D: stfld 0x04001402  // <>c__DisplayClass1_0::title
  IL_0042: ldloca.s 0
  IL_0044: newobj 0x0A000174  // System.Text.StringBuilder::.ctor
  IL_0049: stfld 0x04001405  // <>c__DisplayClass1_0::detail
  IL_004E: ldloca.s 0
  IL_0050: newobj 0x0A00074C  // ::.ctor
  IL_0055: stfld 0x04001403  // <>c__DisplayClass1_0::result
  IL_005A: ldloc.2
  IL_005B: callvirt 0x0A0001F4  // System.IO.TextReader::ReadLine
  IL_0060: stloc.s 4
  IL_0062: ldloc.s 4
  IL_0064: brfalse IL_0108
  IL_0069: ldloc.3
  IL_006A: ldc.i4.1
  IL_006B: add
  IL_006C: stloc.3
  IL_006D: ldsfld 0x040013FD  // RuinaModStudio.Services.LocalLogs::Signals
  IL_0072: ldloc.s 4
  IL_0074: callvirt 0x0A0008D7  // System.Text.RegularExpressions.Regex::IsMatch
  IL_0079: brfalse.s IL_00B5
  IL_007B: ldloca.s 0
  IL_007D: call 0x060013AD  // RuinaModStudio.Services.LocalLogs::<Read>g__Flush|1_0
  IL_0082: ldloca.s 0
  IL_0084: ldloc.s 4
  IL_0086: callvirt 0x0A000108  // System.String::Trim
  IL_008B: stfld 0x04001402  // <>c__DisplayClass1_0::title
  IL_0090: ldloca.s 0
  IL_0092: ldloc.3
  IL_0093: stfld 0x04001404  // <>c__DisplayClass1_0::first
  IL_0098: ldloc.0
  IL_0099: ldfld 0x04001403  // <>c__DisplayClass1_0::result
  IL_009E: callvirt 0x0A00057A  // ::get_Count
  IL_00A3: ldc.i4 50000
  IL_00A8: blt.s IL_00B5
  IL_00AA: ldstr 0x700268DA  // "事件超过五万条，请分段读取。"
  IL_00AF: newobj 0x0A0001F7  // System.IO.InvalidDataException::.ctor
  IL_00B4: throw
  IL_00B5: ldloc.0
  IL_00B6: ldfld 0x04001402  // <>c__DisplayClass1_0::title
  IL_00BB: brfalse.s IL_005A
  IL_00BD: ldloc.3
  IL_00BE: ldloc.0
  IL_00BF: ldfld 0x04001404  // <>c__DisplayClass1_0::first
  IL_00C4: sub
  IL_00C5: ldc.i4.s 16
  IL_00C7: bge.s IL_005A
  IL_00C9: ldloc.0
  IL_00CA: ldfld 0x04001405  // <>c__DisplayClass1_0::detail
  IL_00CF: callvirt 0x0A000A32  // System.Text.StringBuilder::get_Length
  IL_00D4: ldc.i4 8192
  IL_00D9: bge IL_005A
  IL_00DE: ldloc.0
  IL_00DF: ldfld 0x04001405  // <>c__DisplayClass1_0::detail
  IL_00E4: ldloc.s 4
  IL_00E6: ldc.i4.0
  IL_00E7: ldc.i4 1024
  IL_00EC: ldloc.s 4
  IL_00EE: callvirt 0x0A0000D0  // System.String::get_Length
  IL_00F3: call 0x0A000357  // System.Math::Min
  IL_00F8: callvirt 0x0A000100  // System.String::Substring
  IL_00FD: callvirt 0x0A000B43  // System.Text.StringBuilder::AppendLine
  IL_0102: pop
  IL_0103: br IL_005A
  IL_0108: ldloca.s 0
  IL_010A: call 0x060013AD  // RuinaModStudio.Services.LocalLogs::<Read>g__Flush|1_0
  IL_010F: ldloc.0
  IL_0110: ldfld 0x04001403  // <>c__DisplayClass1_0::result
  IL_0115: stloc.s 5
  IL_0117: leave.s IL_012D
  IL_0119: ldloc.2
  IL_011A: brfalse.s IL_0122
  IL_011C: ldloc.2
  IL_011D: callvirt 0x0A00005F  // System.IDisposable::Dispose
  IL_0122: endfinally
  IL_0123: ldloc.1
  IL_0124: brfalse.s IL_012C
  IL_0126: ldloc.1
  IL_0127: callvirt 0x0A00005F  // System.IDisposable::Dispose
  IL_012C: endfinally
  IL_012D: ldloc.s 5
  IL_012F: ret
.eh.fat 2 48 233 281 10 0
.eh.fat 2 10 281 291 10 0
.end

.method 0x060013AB RuinaModStudio.Services.LocalLogs::Group
.header 0x3013 3 0x0
  IL_0000: ldarg.0
  IL_0001: ldsfld 0x040013FF  // <>c::<>9__2_0
  IL_0006: dup
  IL_0007: brtrue.s IL_0020
  IL_0009: pop
  IL_000A: ldsfld 0x040013FE  // <>c::<>9
  IL_000F: ldftn 0x060013B0  // <>c::<Group>b__2_0
  IL_0015: newobj 0x0A00057B  // ::.ctor
  IL_001A: dup
  IL_001B: stsfld 0x040013FF  // <>c::<>9__2_0
  IL_0020: call 0x2B0005B8  // System.Linq.Enumerable::GroupBy
  IL_0025: ldsfld 0x04001400  // <>c::<>9__2_1
  IL_002A: dup
  IL_002B: brtrue.s IL_0044
  IL_002D: pop
  IL_002E: ldsfld 0x040013FE  // <>c::<>9
  IL_0033: ldftn 0x060013B1  // <>c::<Group>b__2_1
  IL_0039: newobj 0x0A000BB3  // ::.ctor
  IL_003E: dup
  IL_003F: stsfld 0x04001400  // <>c::<>9__2_1
  IL_0044: call 0x2B0005B9  // System.Linq.Enumerable::Select
  IL_0049: ldsfld 0x04001401  // <>c::<>9__2_2
  IL_004E: dup
  IL_004F: brtrue.s IL_0068
  IL_0051: pop
  IL_0052: ldsfld 0x040013FE  // <>c::<>9
  IL_0057: ldftn 0x060013B2  // <>c::<Group>b__2_2
  IL_005D: newobj 0x0A000BB4  // ::.ctor
  IL_0062: dup
  IL_0063: stsfld 0x04001401  // <>c::<>9__2_2
  IL_0068: call 0x2B0005BA  // System.Linq.Enumerable::OrderByDescending
  IL_006D: ret
.end

.method 0x060013AC RuinaModStudio.Services.LocalLogs::.cctor
.header 0x2 8 0x0
  IL_0000: ldstr 0x700268F8  // "exception|\\berror\\b|\\bfatal\\b|\\bwarning\\b|failed to|could not load|错误|警告|异常"
  IL_0005: ldc.i4.1
  IL_0006: newobj 0x0A000A4D  // System.Text.RegularExpressions.Regex::.ctor
  IL_000B: stsfld 0x040013FD  // RuinaModStudio.Services.LocalLogs::Signals
  IL_0010: ret
.end

.method 0x060013AD RuinaModStudio.Services.LocalLogs::<Read>g__Flush|1_0
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04001402  // <>c__DisplayClass1_0::title
  IL_0006: brfalse.s IL_0030
  IL_0008: ldarg.0
  IL_0009: ldfld 0x04001403  // <>c__DisplayClass1_0::result
  IL_000E: ldarg.0
  IL_000F: ldfld 0x04001402  // <>c__DisplayClass1_0::title
  IL_0014: ldarg.0
  IL_0015: ldfld 0x04001404  // <>c__DisplayClass1_0::first
  IL_001A: ldarg.0
  IL_001B: ldfld 0x04001405  // <>c__DisplayClass1_0::detail
  IL_0020: callvirt 0x0A00001C  // System.Object::ToString
  IL_0025: ldc.i4.1
  IL_0026: newobj 0x06001396  // RuinaModStudio.Services.LogEvent::.ctor
  IL_002B: callvirt 0x0A000BB5  // ::Add
  IL_0030: ldarg.0
  IL_0031: ldfld 0x04001405  // <>c__DisplayClass1_0::detail
  IL_0036: callvirt 0x0A0001FB  // System.Text.StringBuilder::Clear
  IL_003B: pop
  IL_003C: ret
.end

.method 0x060013AE <>c::.cctor
.header 0x2 8 0x0
  IL_0000: newobj 0x060013AF  // <>c::.ctor
  IL_0005: stsfld 0x040013FE  // <>c::<>9
  IL_000A: ret
.end

.method 0x060013B1 <>c::<Group>b__2_1
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: call 0x2B0005BB  // System.Linq.Enumerable::First
  IL_0006: callvirt 0x060013A7  // RuinaModStudio.Services.LogEvent::<Clone>$
  IL_000B: dup
  IL_000C: ldarg.1
  IL_000D: call 0x2B0005BC  // System.Linq.Enumerable::Count
  IL_0012: callvirt 0x0600139F  // RuinaModStudio.Services.LogEvent::set_Count
  IL_0017: ret
.end

.method 0x060013B2 <>c::<Group>b__2_2
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: callvirt 0x0600139E  // RuinaModStudio.Services.LogEvent::get_Count
  IL_0006: ret
.end
