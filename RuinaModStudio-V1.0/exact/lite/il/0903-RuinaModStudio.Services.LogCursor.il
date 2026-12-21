
.method 0x0600139A RuinaModStudio.Services.LogCursor::.ctor
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x040013CF  // RuinaModStudio.Services.LogCursor::<path>P
  IL_0007: ldarg.0
  IL_0008: call 0x2B0005A3  // System.Array::Empty
  IL_000D: stfld 0x040013D1  // RuinaModStudio.Services.LogCursor::boundary
  IL_0012: ldarg.0
  IL_0013: newobj 0x0A00072F  // ::.ctor
  IL_0018: stfld 0x040013D2  // RuinaModStudio.Services.LogCursor::events
  IL_001D: ldarg.0
  IL_001E: newobj 0x0A000911  // System.IO.MemoryStream::.ctor
  IL_0023: stfld 0x040013D8  // RuinaModStudio.Services.LogCursor::pending
  IL_0028: ldarg.0
  IL_0029: call 0x0A000008  // System.Object::.ctor
  IL_002E: ret
.end

.method 0x0600139B RuinaModStudio.Services.LogCursor::get_Restarted
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x040013D7  // RuinaModStudio.Services.LogCursor::<Restarted>k__BackingField
  IL_0006: ret
.end

.method 0x0600139C RuinaModStudio.Services.LogCursor::set_Restarted
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x040013D7  // RuinaModStudio.Services.LogCursor::<Restarted>k__BackingField
  IL_0007: ret
.end

.method 0x0600139D RuinaModStudio.Services.LogCursor::get_Position
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x040013D0  // RuinaModStudio.Services.LogCursor::offset
  IL_0006: ret
.end

.method 0x0600139E RuinaModStudio.Services.LogCursor::Poll
.header 0x301b 5 0x110004d5
  IL_0000: ldarg.0
  IL_0001: ldfld 0x040013CF  // RuinaModStudio.Services.LogCursor::<path>P
  IL_0006: ldc.i4.3
  IL_0007: ldc.i4.1
  IL_0008: ldc.i4.7
  IL_0009: newobj 0x0A0008C9  // System.IO.FileStream::.ctor
  IL_000E: stloc.0
  IL_000F: ldloc.0
  IL_0010: callvirt 0x0A0008D5  // System.IO.Stream::get_Length
  IL_0015: stloc.1
  IL_0016: ldloc.1
  IL_0017: ldc.i4 67108864
  IL_001C: conv.i8
  IL_001D: ble.s IL_002A
  IL_001F: ldstr 0x7002647B  // "追踪上限为 64 MiB，请选择较小的日志。"
  IL_0024: newobj 0x0A00031A  // System.IO.IOException::.ctor
  IL_0029: throw
  IL_002A: ldarg.0
  IL_002B: ldloc.1
  IL_002C: ldarg.0
  IL_002D: ldfld 0x040013D0  // RuinaModStudio.Services.LogCursor::offset
  IL_0032: clt
  IL_0034: call 0x0600139C  // RuinaModStudio.Services.LogCursor::set_Restarted
  IL_0039: ldarg.0
  IL_003A: call 0x0600139B  // RuinaModStudio.Services.LogCursor::get_Restarted
  IL_003F: brtrue.s IL_0094
  IL_0041: ldarg.0
  IL_0042: ldfld 0x040013D1  // RuinaModStudio.Services.LogCursor::boundary
  IL_0047: ldlen
  IL_0048: brfalse.s IL_0094
  IL_004A: ldarg.0
  IL_004B: ldfld 0x040013D1  // RuinaModStudio.Services.LogCursor::boundary
  IL_0050: ldlen
  IL_0051: conv.i4
  IL_0052: newarr 0x010001C0  // System.Byte
  IL_0057: stloc.3
  IL_0058: ldloc.0
  IL_0059: ldarg.0
  IL_005A: ldfld 0x040013D0  // RuinaModStudio.Services.LogCursor::offset
  IL_005F: ldloc.3
  IL_0060: ldlen
  IL_0061: conv.i4
  IL_0062: conv.i8
  IL_0063: sub
  IL_0064: callvirt 0x0A0008E3  // System.IO.Stream::set_Position
  IL_0069: ldloc.0
  IL_006A: ldloc.3
  IL_006B: call 0x0A0008CB  // ::op_Implicit
  IL_0070: callvirt 0x0A0008D6  // System.IO.Stream::ReadExactly
  IL_0075: ldarg.0
  IL_0076: ldloc.3
  IL_0077: call 0x0A00045C  // ::op_Implicit
  IL_007C: ldarg.0
  IL_007D: ldfld 0x040013D1  // RuinaModStudio.Services.LogCursor::boundary
  IL_0082: call 0x0A00045C  // ::op_Implicit
  IL_0087: call 0x2B000147  // System.MemoryExtensions::SequenceEqual
  IL_008C: ldc.i4.0
  IL_008D: ceq
  IL_008F: call 0x0600139C  // RuinaModStudio.Services.LogCursor::set_Restarted
  IL_0094: ldarg.0
  IL_0095: call 0x0600139B  // RuinaModStudio.Services.LogCursor::get_Restarted
  IL_009A: brfalse.s IL_00CA
  IL_009C: ldarg.0
  IL_009D: ldc.i4.0
  IL_009E: conv.i8
  IL_009F: stfld 0x040013D0  // RuinaModStudio.Services.LogCursor::offset
  IL_00A4: ldarg.0
  IL_00A5: ldc.i4.0
  IL_00A6: stfld 0x040013D3  // RuinaModStudio.Services.LogCursor::line
  IL_00AB: ldarg.0
  IL_00AC: ldfld 0x040013D2  // RuinaModStudio.Services.LogCursor::events
  IL_00B1: callvirt 0x0A000B9C  // ::Clear
  IL_00B6: ldarg.0
  IL_00B7: ldfld 0x040013D8  // RuinaModStudio.Services.LogCursor::pending
  IL_00BC: ldc.i4.0
  IL_00BD: conv.i8
  IL_00BE: callvirt 0x0A000B9D  // System.IO.Stream::SetLength
  IL_00C3: ldarg.0
  IL_00C4: ldc.i4.0
  IL_00C5: stfld 0x040013D4  // RuinaModStudio.Services.LogCursor::uncommitted
  IL_00CA: ldloc.1
  IL_00CB: ldarg.0
  IL_00CC: ldfld 0x040013D0  // RuinaModStudio.Services.LogCursor::offset
  IL_00D1: bne.un.s IL_00E3
  IL_00D3: ldarg.0
  IL_00D4: call 0x0600139B  // RuinaModStudio.Services.LogCursor::get_Restarted
  IL_00D9: brtrue.s IL_00E3
  IL_00DB: ldnull
  IL_00DC: stloc.s 4
  IL_00DE: leave IL_02B3
  IL_00E3: ldarg.0
  IL_00E4: ldfld 0x040013D4  // RuinaModStudio.Services.LogCursor::uncommitted
  IL_00E9: brfalse.s IL_014B
  IL_00EB: ldarg.0
  IL_00EC: ldfld 0x040013D2  // RuinaModStudio.Services.LogCursor::events
  IL_00F1: callvirt 0x0A00056D  // ::get_Count
  IL_00F6: ldarg.0
  IL_00F7: ldfld 0x040013D5  // RuinaModStudio.Services.LogCursor::oldCount
  IL_00FC: ble.s IL_010F
  IL_00FE: ldarg.0
  IL_00FF: ldfld 0x040013D2  // RuinaModStudio.Services.LogCursor::events
  IL_0104: ldarg.0
  IL_0105: ldfld 0x040013D5  // RuinaModStudio.Services.LogCursor::oldCount
  IL_010A: callvirt 0x0A000B9E  // ::RemoveAt
  IL_010F: ldarg.0
  IL_0110: ldfld 0x040013D6  // RuinaModStudio.Services.LogCursor::last
  IL_0115: ldnull
  IL_0116: call 0x0600136C  // RuinaModStudio.Services.LogEvent::op_Inequality
  IL_011B: brfalse.s IL_0136
  IL_011D: ldarg.0
  IL_011E: ldfld 0x040013D2  // RuinaModStudio.Services.LogCursor::events
  IL_0123: dup
  IL_0124: callvirt 0x0A00056D  // ::get_Count
  IL_0129: ldc.i4.1
  IL_012A: sub
  IL_012B: ldarg.0
  IL_012C: ldfld 0x040013D6  // RuinaModStudio.Services.LogCursor::last
  IL_0131: callvirt 0x0A000B9F  // ::set_Item
  IL_0136: ldarg.0
  IL_0137: ldarg.0
  IL_0138: ldfld 0x040013D3  // RuinaModStudio.Services.LogCursor::line
  IL_013D: ldc.i4.1
  IL_013E: sub
  IL_013F: stfld 0x040013D3  // RuinaModStudio.Services.LogCursor::line
  IL_0144: ldarg.0
  IL_0145: ldc.i4.0
  IL_0146: stfld 0x040013D4  // RuinaModStudio.Services.LogCursor::uncommitted
  IL_014B: ldloc.0
  IL_014C: ldarg.0
  IL_014D: ldfld 0x040013D0  // RuinaModStudio.Services.LogCursor::offset
  IL_0152: callvirt 0x0A0008E3  // System.IO.Stream::set_Position
  IL_0157: ldc.i4 32768
  IL_015C: newarr 0x010001C0  // System.Byte
  IL_0161: stloc.2
  IL_0162: br IL_020E
  IL_0167: ldloc.1
  IL_0168: ldarg.0
  IL_0169: ldfld 0x040013D0  // RuinaModStudio.Services.LogCursor::offset
  IL_016E: sub
  IL_016F: ldloc.2
  IL_0170: ldlen
  IL_0171: conv.i4
  IL_0172: conv.i8
  IL_0173: call 0x0A000924  // System.Math::Min
  IL_0178: conv.i4
  IL_0179: stloc.s 5
  IL_017B: ldloc.0
  IL_017C: ldloc.2
  IL_017D: ldc.i4.0
  IL_017E: ldloc.s 5
  IL_0180: callvirt 0x0A000925  // System.IO.Stream::ReadExactly
  IL_0185: ldc.i4.0
  IL_0186: stloc.s 6
  IL_0188: ldc.i4.0
  IL_0189: stloc.s 7
  IL_018B: br.s IL_01C7
  IL_018D: ldloc.2
  IL_018E: ldloc.s 7
  IL_0190: ldelem.u1
  IL_0191: ldc.i4.s 10
  IL_0193: bne.un.s IL_01C1
  IL_0195: ldarg.0
  IL_0196: ldfld 0x040013D8  // RuinaModStudio.Services.LogCursor::pending
  IL_019B: ldloc.2
  IL_019C: ldloc.s 6
  IL_019E: ldloc.s 7
  IL_01A0: ldloc.s 6
  IL_01A2: sub
  IL_01A3: callvirt 0x0A0008CA  // System.IO.Stream::Write
  IL_01A8: ldarg.0
  IL_01A9: call 0x0600139F  // RuinaModStudio.Services.LogCursor::Append
  IL_01AE: ldarg.0
  IL_01AF: ldfld 0x040013D8  // RuinaModStudio.Services.LogCursor::pending
  IL_01B4: ldc.i4.0
  IL_01B5: conv.i8
  IL_01B6: callvirt 0x0A000B9D  // System.IO.Stream::SetLength
  IL_01BB: ldloc.s 7
  IL_01BD: ldc.i4.1
  IL_01BE: add
  IL_01BF: stloc.s 6
  IL_01C1: ldloc.s 7
  IL_01C3: ldc.i4.1
  IL_01C4: add
  IL_01C5: stloc.s 7
  IL_01C7: ldloc.s 7
  IL_01C9: ldloc.s 5
  IL_01CB: blt.s IL_018D
  IL_01CD: ldarg.0
  IL_01CE: ldfld 0x040013D8  // RuinaModStudio.Services.LogCursor::pending
  IL_01D3: ldloc.2
  IL_01D4: ldloc.s 6
  IL_01D6: ldloc.s 5
  IL_01D8: ldloc.s 6
  IL_01DA: sub
  IL_01DB: callvirt 0x0A0008CA  // System.IO.Stream::Write
  IL_01E0: ldarg.0
  IL_01E1: ldfld 0x040013D8  // RuinaModStudio.Services.LogCursor::pending
  IL_01E6: callvirt 0x0A0008D5  // System.IO.Stream::get_Length
  IL_01EB: ldc.i4 1048576
  IL_01F0: conv.i8
  IL_01F1: ble.s IL_01FE
  IL_01F3: ldstr 0x700264A9  // "日志单行超过 1 MiB，请先分段。"
  IL_01F8: newobj 0x0A00031A  // System.IO.IOException::.ctor
  IL_01FD: throw
  IL_01FE: ldarg.0
  IL_01FF: ldarg.0
  IL_0200: ldfld 0x040013D0  // RuinaModStudio.Services.LogCursor::offset
  IL_0205: ldloc.s 5
  IL_0207: conv.i8
  IL_0208: add
  IL_0209: stfld 0x040013D0  // RuinaModStudio.Services.LogCursor::offset
  IL_020E: ldarg.0
  IL_020F: ldfld 0x040013D0  // RuinaModStudio.Services.LogCursor::offset
  IL_0214: ldloc.1
  IL_0215: blt IL_0167
  IL_021A: ldarg.0
  IL_021B: ldfld 0x040013D8  // RuinaModStudio.Services.LogCursor::pending
  IL_0220: callvirt 0x0A0008D5  // System.IO.Stream::get_Length
  IL_0225: brfalse.s IL_0256
  IL_0227: ldarg.0
  IL_0228: ldc.i4.1
  IL_0229: stfld 0x040013D4  // RuinaModStudio.Services.LogCursor::uncommitted
  IL_022E: ldarg.0
  IL_022F: ldarg.0
  IL_0230: ldfld 0x040013D2  // RuinaModStudio.Services.LogCursor::events
  IL_0235: callvirt 0x0A00056D  // ::get_Count
  IL_023A: stfld 0x040013D5  // RuinaModStudio.Services.LogCursor::oldCount
  IL_023F: ldarg.0
  IL_0240: ldarg.0
  IL_0241: ldfld 0x040013D2  // RuinaModStudio.Services.LogCursor::events
  IL_0246: call 0x2B0005A4  // System.Linq.Enumerable::LastOrDefault
  IL_024B: stfld 0x040013D6  // RuinaModStudio.Services.LogCursor::last
  IL_0250: ldarg.0
  IL_0251: call 0x0600139F  // RuinaModStudio.Services.LogCursor::Append
  IL_0256: ldarg.0
  IL_0257: ldarg.0
  IL_0258: ldfld 0x040013D0  // RuinaModStudio.Services.LogCursor::offset
  IL_025D: ldc.i4 256
  IL_0262: conv.i8
  IL_0263: call 0x0A000924  // System.Math::Min
  IL_0268: conv.ovf.i
  IL_0269: newarr 0x010001C0  // System.Byte
  IL_026E: stfld 0x040013D1  // RuinaModStudio.Services.LogCursor::boundary
  IL_0273: ldloc.0
  IL_0274: ldarg.0
  IL_0275: ldfld 0x040013D0  // RuinaModStudio.Services.LogCursor::offset
  IL_027A: ldarg.0
  IL_027B: ldfld 0x040013D1  // RuinaModStudio.Services.LogCursor::boundary
  IL_0280: ldlen
  IL_0281: conv.i4
  IL_0282: conv.i8
  IL_0283: sub
  IL_0284: callvirt 0x0A0008E3  // System.IO.Stream::set_Position
  IL_0289: ldloc.0
  IL_028A: ldarg.0
  IL_028B: ldfld 0x040013D1  // RuinaModStudio.Services.LogCursor::boundary
  IL_0290: call 0x0A0008CB  // ::op_Implicit
  IL_0295: callvirt 0x0A0008D6  // System.IO.Stream::ReadExactly
  IL_029A: ldarg.0
  IL_029B: ldfld 0x040013D2  // RuinaModStudio.Services.LogCursor::events
  IL_02A0: call 0x2B0005A5  // System.Linq.Enumerable::ToList
  IL_02A5: stloc.s 4
  IL_02A7: leave.s IL_02B3
  IL_02A9: ldloc.0
  IL_02AA: brfalse.s IL_02B2
  IL_02AC: ldloc.0
  IL_02AD: callvirt 0x0A00005F  // System.IDisposable::Dispose
  IL_02B2: endfinally
  IL_02B3: ldloc.s 4
  IL_02B5: ret
.eh.fat 2 15 666 681 10 0
.end

.method 0x0600139F RuinaModStudio.Services.LogCursor::Append
.header 0x3013 9 0x110004d6
  IL_0000: call 0x0A000635  // System.Text.Encoding::get_UTF8
  IL_0005: ldarg.0
  IL_0006: ldfld 0x040013D8  // RuinaModStudio.Services.LogCursor::pending
  IL_000B: callvirt 0x0A000BA0  // System.IO.MemoryStream::GetBuffer
  IL_0010: ldc.i4.0
  IL_0011: ldarg.0
  IL_0012: ldfld 0x040013D8  // RuinaModStudio.Services.LogCursor::pending
  IL_0017: callvirt 0x0A0008D5  // System.IO.Stream::get_Length
  IL_001C: conv.i4
  IL_001D: callvirt 0x0A000BA1  // System.Text.Encoding::GetString
  IL_0022: ldc.i4.s 13
  IL_0024: callvirt 0x0A000735  // System.String::TrimEnd
  IL_0029: stloc.0
  IL_002A: ldarg.0
  IL_002B: ldarg.0
  IL_002C: ldfld 0x040013D3  // RuinaModStudio.Services.LogCursor::line
  IL_0031: ldc.i4.1
  IL_0032: add
  IL_0033: stloc.2
  IL_0034: ldloc.2
  IL_0035: stfld 0x040013D3  // RuinaModStudio.Services.LogCursor::line
  IL_003A: ldloc.2
  IL_003B: ldc.i4.1
  IL_003C: bne.un.s IL_005E
  IL_003E: ldloc.0
  IL_003F: ldc.i4.0
  IL_0040: callvirt 0x0A0008B3  // System.String::Contains
  IL_0045: brfalse.s IL_0052
  IL_0047: ldstr 0x700264CF  // "追踪需要 UTF-8 日志。其他编码请使用手动读取。"
  IL_004C: newobj 0x0A00031A  // System.IO.IOException::.ctor
  IL_0051: throw
  IL_0052: ldloc.0
  IL_0053: ldc.i4 65279
  IL_0058: callvirt 0x0A000787  // System.String::TrimStart
  IL_005D: stloc.0
  IL_005E: ldsfld 0x040013AC  // RuinaModStudio.Services.LocalLogs::Signals
  IL_0063: ldloc.0
  IL_0064: callvirt 0x0A0008B5  // System.Text.RegularExpressions.Regex::IsMatch
  IL_0069: brfalse.s IL_00AA
  IL_006B: ldarg.0
  IL_006C: ldfld 0x040013D2  // RuinaModStudio.Services.LogCursor::events
  IL_0071: callvirt 0x0A00056D  // ::get_Count
  IL_0076: ldc.i4 50000
  IL_007B: blt.s IL_0088
  IL_007D: ldstr 0x70026505  // "事件超过五万条，请分段追踪。"
  IL_0082: newobj 0x0A00031A  // System.IO.IOException::.ctor
  IL_0087: throw
  IL_0088: ldarg.0
  IL_0089: ldfld 0x040013D2  // RuinaModStudio.Services.LogCursor::events
  IL_008E: ldloc.0
  IL_008F: callvirt 0x0A000108  // System.String::Trim
  IL_0094: ldarg.0
  IL_0095: ldfld 0x040013D3  // RuinaModStudio.Services.LogCursor::line
  IL_009A: ldstr 0x700012C1  // ""
  IL_009F: ldc.i4.1
  IL_00A0: newobj 0x06001360  // RuinaModStudio.Services.LogEvent::.ctor
  IL_00A5: callvirt 0x0A000B97  // ::Add
  IL_00AA: ldarg.0
  IL_00AB: ldfld 0x040013D2  // RuinaModStudio.Services.LogCursor::events
  IL_00B0: call 0x2B0005A4  // System.Linq.Enumerable::LastOrDefault
  IL_00B5: stloc.1
  IL_00B6: ldloc.1
  IL_00B7: brfalse.s IL_0122
  IL_00B9: ldarg.0
  IL_00BA: ldfld 0x040013D3  // RuinaModStudio.Services.LogCursor::line
  IL_00BF: ldloc.1
  IL_00C0: callvirt 0x06001364  // RuinaModStudio.Services.LogEvent::get_Line
  IL_00C5: sub
  IL_00C6: ldc.i4.s 16
  IL_00C8: bge.s IL_0122
  IL_00CA: ldloc.1
  IL_00CB: callvirt 0x06001366  // RuinaModStudio.Services.LogEvent::get_Detail
  IL_00D0: callvirt 0x0A0000D0  // System.String::get_Length
  IL_00D5: ldc.i4 8192
  IL_00DA: bge.s IL_0122
  IL_00DC: ldarg.0
  IL_00DD: ldfld 0x040013D2  // RuinaModStudio.Services.LogCursor::events
  IL_00E2: dup
  IL_00E3: callvirt 0x0A00056D  // ::get_Count
  IL_00E8: ldc.i4.1
  IL_00E9: sub
  IL_00EA: ldloc.1
  IL_00EB: callvirt 0x06001371  // RuinaModStudio.Services.LogEvent::<Clone>$
  IL_00F0: dup
  IL_00F1: ldloc.1
  IL_00F2: callvirt 0x06001366  // RuinaModStudio.Services.LogEvent::get_Detail
  IL_00F7: ldloc.0
  IL_00F8: ldc.i4.0
  IL_00F9: ldc.i4 1024
  IL_00FE: ldloc.0
  IL_00FF: callvirt 0x0A0000D0  // System.String::get_Length
  IL_0104: call 0x0A000357  // System.Math::Min
  IL_0109: callvirt 0x0A000100  // System.String::Substring
  IL_010E: call 0x0A0000CC  // System.Environment::get_NewLine
  IL_0113: call 0x0A00016E  // System.String::Concat
  IL_0118: callvirt 0x06001367  // RuinaModStudio.Services.LogEvent::set_Detail
  IL_011D: callvirt 0x0A000B9F  // ::set_Item
  IL_0122: ret
.end
