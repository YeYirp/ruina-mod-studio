
.method 0x060013FD RuinaModStudio.Services.WaveClip::.ctor
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x04001436  // RuinaModStudio.Services.WaveClip::<Rate>k__BackingField
  IL_0007: ldarg.0
  IL_0008: ldarg.2
  IL_0009: stfld 0x04001437  // RuinaModStudio.Services.WaveClip::<Channels>k__BackingField
  IL_000E: ldarg.0
  IL_000F: ldarg.3
  IL_0010: stfld 0x04001438  // RuinaModStudio.Services.WaveClip::<Samples>k__BackingField
  IL_0015: ldarg.0
  IL_0016: call 0x0A000008  // System.Object::.ctor
  IL_001B: ret
.end

.method 0x060013FE RuinaModStudio.Services.WaveClip::get_EqualityContract
.header 0x2 8 0x0
  IL_0000: ldtoken 0x02000397  // RuinaModStudio.Services.WaveClip
  IL_0005: call 0x0A000083  // System.Type::GetTypeFromHandle
  IL_000A: ret
.end

.method 0x060013FF RuinaModStudio.Services.WaveClip::get_Rate
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04001436  // RuinaModStudio.Services.WaveClip::<Rate>k__BackingField
  IL_0006: ret
.end

.method 0x06001400 RuinaModStudio.Services.WaveClip::set_Rate
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x04001436  // RuinaModStudio.Services.WaveClip::<Rate>k__BackingField
  IL_0007: ret
.end

.method 0x06001401 RuinaModStudio.Services.WaveClip::get_Channels
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04001437  // RuinaModStudio.Services.WaveClip::<Channels>k__BackingField
  IL_0006: ret
.end

.method 0x06001402 RuinaModStudio.Services.WaveClip::set_Channels
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x04001437  // RuinaModStudio.Services.WaveClip::<Channels>k__BackingField
  IL_0007: ret
.end

.method 0x06001403 RuinaModStudio.Services.WaveClip::get_Samples
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04001438  // RuinaModStudio.Services.WaveClip::<Samples>k__BackingField
  IL_0006: ret
.end

.method 0x06001404 RuinaModStudio.Services.WaveClip::set_Samples
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x04001438  // RuinaModStudio.Services.WaveClip::<Samples>k__BackingField
  IL_0007: ret
.end

.method 0x06001405 RuinaModStudio.Services.WaveClip::get_Frames
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x06001403  // RuinaModStudio.Services.WaveClip::get_Samples
  IL_0006: ldlen
  IL_0007: conv.i4
  IL_0008: ldarg.0
  IL_0009: call 0x06001401  // RuinaModStudio.Services.WaveClip::get_Channels
  IL_000E: div
  IL_000F: ret
.end

.method 0x06001406 RuinaModStudio.Services.WaveClip::get_Duration
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x06001405  // RuinaModStudio.Services.WaveClip::get_Frames
  IL_0006: call 0x0A0002D4  // System.Decimal::op_Implicit
  IL_000B: ldc.i4 1000
  IL_0010: newobj 0x0A000197  // System.Decimal::.ctor
  IL_0015: call 0x0A000BD0  // System.Decimal::op_Multiply
  IL_001A: ldarg.0
  IL_001B: call 0x060013FF  // RuinaModStudio.Services.WaveClip::get_Rate
  IL_0020: call 0x0A0002D4  // System.Decimal::op_Implicit
  IL_0025: call 0x0A000198  // System.Decimal::op_Division
  IL_002A: ret
.end

.method 0x06001407 RuinaModStudio.Services.WaveClip::Edit
.header 0x3013 7 0x110004e7
  IL_0000: ldarg.1
  IL_0001: ldsfld 0x0A0006F3  // System.Decimal::Zero
  IL_0006: call 0x0A0005EA  // System.Decimal::op_LessThan
  IL_000B: brtrue.s IL_0033
  IL_000D: ldarg.2
  IL_000E: ldarg.0
  IL_000F: call 0x06001406  // RuinaModStudio.Services.WaveClip::get_Duration
  IL_0014: ldc.i4.1
  IL_0015: ldc.i4.0
  IL_0016: ldc.i4.0
  IL_0017: ldc.i4.0
  IL_0018: ldc.i4.3
  IL_0019: newobj 0x0A000BD1  // System.Decimal::.ctor
  IL_001E: call 0x0A000BD2  // System.Decimal::op_Addition
  IL_0023: call 0x0A0005EB  // System.Decimal::op_GreaterThan
  IL_0028: brtrue.s IL_0033
  IL_002A: ldarg.2
  IL_002B: ldarg.1
  IL_002C: call 0x0A000BD3  // System.Decimal::op_LessThanOrEqual
  IL_0031: br.s IL_0034
  IL_0033: ldc.i4.1
  IL_0034: stloc.s 6
  IL_0036: ldloc.s 6
  IL_0038: brtrue.s IL_0052
  IL_003A: ldarg.3
  IL_003B: ldc.i4.0
  IL_003C: blt.s IL_0046
  IL_003E: ldarg.3
  IL_003F: ldc.i4 300
  IL_0044: ble.s IL_004B
  IL_0046: ldc.i4.1
  IL_0047: stloc.s 8
  IL_0049: br.s IL_004E
  IL_004B: ldc.i4.0
  IL_004C: stloc.s 8
  IL_004E: ldloc.s 8
  IL_0050: stloc.s 6
  IL_0052: ldloc.s 6
  IL_0054: brtrue.s IL_0072
  IL_0056: ldarg.s 4
  IL_0058: ldsfld 0x0A0006F3  // System.Decimal::Zero
  IL_005D: call 0x0A0005EA  // System.Decimal::op_LessThan
  IL_0062: brtrue.s IL_0072
  IL_0064: ldarg.s 5
  IL_0066: ldsfld 0x0A0006F3  // System.Decimal::Zero
  IL_006B: call 0x0A0005EA  // System.Decimal::op_LessThan
  IL_0070: br.s IL_0073
  IL_0072: ldc.i4.1
  IL_0073: stloc.s 7
  IL_0075: ldloc.s 7
  IL_0077: brtrue.s IL_0090
  IL_0079: ldarg.s 6
  IL_007B: ldc.i4.1
  IL_007C: blt.s IL_0084
  IL_007E: ldarg.s 6
  IL_0080: ldc.i4.s 20
  IL_0082: ble.s IL_0089
  IL_0084: ldc.i4.1
  IL_0085: stloc.s 8
  IL_0087: br.s IL_008C
  IL_0089: ldc.i4.0
  IL_008A: stloc.s 8
  IL_008C: ldloc.s 8
  IL_008E: stloc.s 7
  IL_0090: ldloc.s 7
  IL_0092: brfalse.s IL_009F
  IL_0094: ldstr 0x70026CAF  // "请核对时间范围、音量和循环次数。"
  IL_0099: newobj 0x0A0001F7  // System.IO.InvalidDataException::.ctor
  IL_009E: throw
  IL_009F: ldarg.s 7
  IL_00A1: ldnull
  IL_00A2: call 0x06001412  // RuinaModStudio.Services.WaveClip::op_Inequality
  IL_00A7: brfalse.s IL_00D2
  IL_00A9: ldarg.s 7
  IL_00AB: callvirt 0x060013FF  // RuinaModStudio.Services.WaveClip::get_Rate
  IL_00B0: ldarg.0
  IL_00B1: call 0x060013FF  // RuinaModStudio.Services.WaveClip::get_Rate
  IL_00B6: bne.un.s IL_00C7
  IL_00B8: ldarg.s 7
  IL_00BA: callvirt 0x06001401  // RuinaModStudio.Services.WaveClip::get_Channels
  IL_00BF: ldarg.0
  IL_00C0: call 0x06001401  // RuinaModStudio.Services.WaveClip::get_Channels
  IL_00C5: beq.s IL_00D2
  IL_00C7: ldstr 0x70026CD1  // "拼接音频的采样率和声道数必须相同。"
  IL_00CC: newobj 0x0A0001F7  // System.IO.InvalidDataException::.ctor
  IL_00D1: throw
  IL_00D2: ldarg.0
  IL_00D3: ldarg.1
  IL_00D4: call 0x0600141A  // RuinaModStudio.Services.WaveClip::<Edit>g__Frame|19_0
  IL_00D9: stloc.0
  IL_00DA: ldarg.0
  IL_00DB: ldarg.2
  IL_00DC: call 0x0600141A  // RuinaModStudio.Services.WaveClip::<Edit>g__Frame|19_0
  IL_00E1: ldloc.0
  IL_00E2: sub
  IL_00E3: stloc.1
  IL_00E4: ldarg.0
  IL_00E5: ldarg.s 4
  IL_00E7: call 0x0600141A  // RuinaModStudio.Services.WaveClip::<Edit>g__Frame|19_0
  IL_00EC: stloc.2
  IL_00ED: ldarg.0
  IL_00EE: ldarg.s 5
  IL_00F0: call 0x0600141A  // RuinaModStudio.Services.WaveClip::<Edit>g__Frame|19_0
  IL_00F5: stloc.3
  IL_00F6: ldloc.1
  IL_00F7: conv.i8
  IL_00F8: ldarg.0
  IL_00F9: call 0x06001401  // RuinaModStudio.Services.WaveClip::get_Channels
  IL_00FE: conv.i8
  IL_00FF: mul
  IL_0100: ldarg.s 6
  IL_0102: conv.i8
  IL_0103: mul
  IL_0104: ldarg.s 7
  IL_0106: brtrue.s IL_010B
  IL_0108: ldc.i4.0
  IL_0109: br.s IL_0114
  IL_010B: ldarg.s 7
  IL_010D: call 0x06001403  // RuinaModStudio.Services.WaveClip::get_Samples
  IL_0112: ldlen
  IL_0113: conv.i4
  IL_0114: conv.i8
  IL_0115: add
  IL_0116: stloc.s 4
  IL_0118: ldloc.1
  IL_0119: ldc.i4.0
  IL_011A: ble.s IL_0126
  IL_011C: ldloc.s 4
  IL_011E: ldc.i4 52428800
  IL_0123: conv.i8
  IL_0124: ble.s IL_0131
  IL_0126: ldstr 0x70026CF5  // "输出为空或超过 100 MiB。"
  IL_012B: newobj 0x0A0001F7  // System.IO.InvalidDataException::.ctor
  IL_0130: throw
  IL_0131: ldloc.s 4
  IL_0133: conv.i4
  IL_0134: newarr 0x0100020E  // System.Int16
  IL_0139: stloc.s 5
  IL_013B: ldc.i4.0
  IL_013C: stloc.s 9
  IL_013E: br IL_01F3
  IL_0143: ldarg.3
  IL_0144: conv.r8
  IL_0145: ldc.r8 0x1.9000000000000p+6
  IL_014E: div
  IL_014F: ldc.r8 0x1.0000000000000p+0
  IL_0158: ldloc.2
  IL_0159: ldc.i4.0
  IL_015A: bgt.s IL_0167
  IL_015C: ldc.r8 0x1.0000000000000p+0
  IL_0165: br.s IL_016D
  IL_0167: ldloc.s 9
  IL_0169: conv.r8
  IL_016A: ldloc.2
  IL_016B: conv.r8
  IL_016C: div
  IL_016D: ldloc.3
  IL_016E: ldc.i4.0
  IL_016F: bgt.s IL_017C
  IL_0171: ldc.r8 0x1.0000000000000p+0
  IL_017A: br.s IL_0186
  IL_017C: ldloc.1
  IL_017D: ldc.i4.1
  IL_017E: sub
  IL_017F: ldloc.s 9
  IL_0181: sub
  IL_0182: conv.r8
  IL_0183: ldloc.3
  IL_0184: conv.r8
  IL_0185: div
  IL_0186: call 0x0A000636  // System.Math::Min
  IL_018B: call 0x0A000636  // System.Math::Min
  IL_0190: mul
  IL_0191: stloc.s 10
  IL_0193: ldc.i4.0
  IL_0194: stloc.s 11
  IL_0196: br.s IL_01E3
  IL_0198: ldloc.s 5
  IL_019A: ldloc.s 9
  IL_019C: ldarg.0
  IL_019D: call 0x06001401  // RuinaModStudio.Services.WaveClip::get_Channels
  IL_01A2: mul
  IL_01A3: ldloc.s 11
  IL_01A5: add
  IL_01A6: ldarg.0
  IL_01A7: call 0x06001403  // RuinaModStudio.Services.WaveClip::get_Samples
  IL_01AC: ldloc.s 9
  IL_01AE: ldloc.0
  IL_01AF: add
  IL_01B0: ldarg.0
  IL_01B1: call 0x06001401  // RuinaModStudio.Services.WaveClip::get_Channels
  IL_01B6: mul
  IL_01B7: ldloc.s 11
  IL_01B9: add
  IL_01BA: ldelem.i2
  IL_01BB: conv.r8
  IL_01BC: ldloc.s 10
  IL_01BE: mul
  IL_01BF: call 0x0A0005EF  // System.Math::Round
  IL_01C4: ldc.r8 -0x1.0000000000000p+15
  IL_01CD: ldc.r8 0x1.fffc000000000p+14
  IL_01D6: call 0x0A000BD4  // System.Math::Clamp
  IL_01DB: conv.i2
  IL_01DC: stelem.i2
  IL_01DD: ldloc.s 11
  IL_01DF: ldc.i4.1
  IL_01E0: add
  IL_01E1: stloc.s 11
  IL_01E3: ldloc.s 11
  IL_01E5: ldarg.0
  IL_01E6: call 0x06001401  // RuinaModStudio.Services.WaveClip::get_Channels
  IL_01EB: blt.s IL_0198
  IL_01ED: ldloc.s 9
  IL_01EF: ldc.i4.1
  IL_01F0: add
  IL_01F1: stloc.s 9
  IL_01F3: ldloc.s 9
  IL_01F5: ldloc.1
  IL_01F6: blt IL_0143
  IL_01FB: ldc.i4.1
  IL_01FC: stloc.s 12
  IL_01FE: br.s IL_0223
  IL_0200: ldloc.s 5
  IL_0202: ldc.i4.0
  IL_0203: ldloc.s 5
  IL_0205: ldloc.s 12
  IL_0207: ldloc.1
  IL_0208: mul
  IL_0209: ldarg.0
  IL_020A: call 0x06001401  // RuinaModStudio.Services.WaveClip::get_Channels
  IL_020F: mul
  IL_0210: ldloc.1
  IL_0211: ldarg.0
  IL_0212: call 0x06001401  // RuinaModStudio.Services.WaveClip::get_Channels
  IL_0217: mul
  IL_0218: call 0x0A000BD5  // System.Array::Copy
  IL_021D: ldloc.s 12
  IL_021F: ldc.i4.1
  IL_0220: add
  IL_0221: stloc.s 12
  IL_0223: ldloc.s 12
  IL_0225: ldarg.s 6
  IL_0227: blt.s IL_0200
  IL_0229: ldarg.s 7
  IL_022B: ldnull
  IL_022C: call 0x06001412  // RuinaModStudio.Services.WaveClip::op_Inequality
  IL_0231: brfalse.s IL_024C
  IL_0233: ldarg.s 7
  IL_0235: callvirt 0x06001403  // RuinaModStudio.Services.WaveClip::get_Samples
  IL_023A: ldloc.s 5
  IL_023C: ldloc.1
  IL_023D: ldarg.0
  IL_023E: call 0x06001401  // RuinaModStudio.Services.WaveClip::get_Channels
  IL_0243: mul
  IL_0244: ldarg.s 6
  IL_0246: mul
  IL_0247: callvirt 0x0A000BD6  // System.Array::CopyTo
  IL_024C: ldarg.0
  IL_024D: call 0x060013FF  // RuinaModStudio.Services.WaveClip::get_Rate
  IL_0252: ldarg.0
  IL_0253: call 0x06001401  // RuinaModStudio.Services.WaveClip::get_Channels
  IL_0258: ldloc.s 5
  IL_025A: newobj 0x060013FD  // RuinaModStudio.Services.WaveClip::.ctor
  IL_025F: ret
.end

.method 0x06001408 RuinaModStudio.Services.WaveClip::Write
.header 0x301b 4 0x110004e8
  IL_0000: ldarg.1
  IL_0001: call 0x0A000AF9  // System.Text.Encoding::get_ASCII
  IL_0006: ldc.i4.1
  IL_0007: newobj 0x0A000BD7  // System.IO.BinaryWriter::.ctor
  IL_000C: stloc.0
  IL_000D: ldloc.0
  IL_000E: ldsflda 0x0400175E  // <PrivateImplementationDetails>::B81FFE9A0176B5888A4651D91E4AF16BC4D56F4A24EDC8E5B3126B46EBD112B5
  IL_0013: ldc.i4.4
  IL_0014: newobj 0x0A000BD8  // ::.ctor
  IL_0019: callvirt 0x0A000BD9  // System.IO.BinaryWriter::Write
  IL_001E: ldloc.0
  IL_001F: ldc.i4.s 36
  IL_0021: ldarg.0
  IL_0022: call 0x06001403  // RuinaModStudio.Services.WaveClip::get_Samples
  IL_0027: ldlen
  IL_0028: conv.i4
  IL_0029: ldc.i4.2
  IL_002A: mul
  IL_002B: add
  IL_002C: callvirt 0x0A000BDA  // System.IO.BinaryWriter::Write
  IL_0031: ldloc.0
  IL_0032: ldsflda 0x0400175C  // <PrivateImplementationDetails>::793A8865B644794D4A19FB70832537004E3251C1B3CC775EC16745BC5544387A
  IL_0037: ldc.i4.8
  IL_0038: newobj 0x0A000BD8  // ::.ctor
  IL_003D: callvirt 0x0A000BD9  // System.IO.BinaryWriter::Write
  IL_0042: ldloc.0
  IL_0043: ldc.i4.s 16
  IL_0045: callvirt 0x0A000BDA  // System.IO.BinaryWriter::Write
  IL_004A: ldloc.0
  IL_004B: ldc.i4.1
  IL_004C: callvirt 0x0A000BDB  // System.IO.BinaryWriter::Write
  IL_0051: ldloc.0
  IL_0052: ldarg.0
  IL_0053: call 0x06001401  // RuinaModStudio.Services.WaveClip::get_Channels
  IL_0058: conv.i2
  IL_0059: callvirt 0x0A000BDB  // System.IO.BinaryWriter::Write
  IL_005E: ldloc.0
  IL_005F: ldarg.0
  IL_0060: call 0x060013FF  // RuinaModStudio.Services.WaveClip::get_Rate
  IL_0065: callvirt 0x0A000BDA  // System.IO.BinaryWriter::Write
  IL_006A: ldloc.0
  IL_006B: ldarg.0
  IL_006C: call 0x060013FF  // RuinaModStudio.Services.WaveClip::get_Rate
  IL_0071: ldarg.0
  IL_0072: call 0x06001401  // RuinaModStudio.Services.WaveClip::get_Channels
  IL_0077: mul
  IL_0078: ldc.i4.2
  IL_0079: mul
  IL_007A: callvirt 0x0A000BDA  // System.IO.BinaryWriter::Write
  IL_007F: ldloc.0
  IL_0080: ldarg.0
  IL_0081: call 0x06001401  // RuinaModStudio.Services.WaveClip::get_Channels
  IL_0086: ldc.i4.2
  IL_0087: mul
  IL_0088: conv.i2
  IL_0089: callvirt 0x0A000BDB  // System.IO.BinaryWriter::Write
  IL_008E: ldloc.0
  IL_008F: ldc.i4.s 16
  IL_0091: callvirt 0x0A000BDB  // System.IO.BinaryWriter::Write
  IL_0096: ldloc.0
  IL_0097: ldsflda 0x04001756  // <PrivateImplementationDetails>::0E8703AFC36AEC11160A11E1F9DE65A07F4622274FF5197C273FB7EC7C75FCF8
  IL_009C: ldc.i4.4
  IL_009D: newobj 0x0A000BD8  // ::.ctor
  IL_00A2: callvirt 0x0A000BD9  // System.IO.BinaryWriter::Write
  IL_00A7: ldloc.0
  IL_00A8: ldarg.0
  IL_00A9: call 0x06001403  // RuinaModStudio.Services.WaveClip::get_Samples
  IL_00AE: ldlen
  IL_00AF: conv.i4
  IL_00B0: ldc.i4.2
  IL_00B1: mul
  IL_00B2: callvirt 0x0A000BDA  // System.IO.BinaryWriter::Write
  IL_00B7: ldloc.0
  IL_00B8: ldarg.0
  IL_00B9: call 0x06001403  // RuinaModStudio.Services.WaveClip::get_Samples
  IL_00BE: call 0x2B0005C3  // System.MemoryExtensions::AsSpan
  IL_00C3: call 0x2B0005C4  // System.Runtime.InteropServices.MemoryMarshal::AsBytes
  IL_00C8: call 0x0A000929  // ::op_Implicit
  IL_00CD: callvirt 0x0A000BD9  // System.IO.BinaryWriter::Write
  IL_00D2: leave.s IL_00DE
  IL_00D4: ldloc.0
  IL_00D5: brfalse.s IL_00DD
  IL_00D7: ldloc.0
  IL_00D8: callvirt 0x0A00005F  // System.IDisposable::Dispose
  IL_00DD: endfinally
  IL_00DE: ret
.eh.small 2 13 199 212 10 0
.end

.method 0x06001409 RuinaModStudio.Services.WaveClip::Waveform
.header 0x301b 6 0x110004e9
  IL_0000: ldc.i4 690
  IL_0005: ldc.i4 160
  IL_000A: ldc.i4.0
  IL_000B: newobj 0x0A000BDD  // SkiaSharp.SKBitmap::.ctor
  IL_0010: stloc.0
  IL_0011: ldloc.0
  IL_0012: newobj 0x0A000869  // SkiaSharp.SKCanvas::.ctor
  IL_0017: stloc.1
  IL_0018: ldloc.1
  IL_0019: ldc.i4.s 27
  IL_001B: ldc.i4.s 28
  IL_001D: ldc.i4.s 32
  IL_001F: newobj 0x0A000968  // SkiaSharp.SKColor::.ctor
  IL_0024: callvirt 0x0A00086B  // SkiaSharp.SKCanvas::Clear
  IL_0029: newobj 0x0A000873  // SkiaSharp.SKPaint::.ctor
  IL_002E: dup
  IL_002F: ldc.i4 219
  IL_0034: ldc.i4 180
  IL_0039: ldc.i4.s 115
  IL_003B: newobj 0x0A000968  // SkiaSharp.SKColor::.ctor
  IL_0040: callvirt 0x0A000876  // SkiaSharp.SKPaint::set_Color
  IL_0045: stloc.2
  IL_0046: ldc.i4.0
  IL_0047: stloc.s 5
  IL_0049: br IL_00D8
  IL_004E: ldloc.s 5
  IL_0050: conv.i8
  IL_0051: ldarg.0
  IL_0052: call 0x06001403  // RuinaModStudio.Services.WaveClip::get_Samples
  IL_0057: ldlen
  IL_0058: conv.i4
  IL_0059: conv.i8
  IL_005A: mul
  IL_005B: ldc.i4 690
  IL_0060: conv.i8
  IL_0061: div
  IL_0062: conv.i4
  IL_0063: ldloc.s 5
  IL_0065: ldc.i4.1
  IL_0066: add
  IL_0067: conv.i8
  IL_0068: ldarg.0
  IL_0069: call 0x06001403  // RuinaModStudio.Services.WaveClip::get_Samples
  IL_006E: ldlen
  IL_006F: conv.i4
  IL_0070: conv.i8
  IL_0071: mul
  IL_0072: ldc.i4 690
  IL_0077: conv.i8
  IL_0078: div
  IL_0079: conv.i4
  IL_007A: stloc.s 6
  IL_007C: ldc.i4.0
  IL_007D: stloc.s 7
  IL_007F: stloc.s 9
  IL_0081: br.s IL_00A0
  IL_0083: ldloc.s 7
  IL_0085: ldarg.0
  IL_0086: call 0x06001403  // RuinaModStudio.Services.WaveClip::get_Samples
  IL_008B: ldloc.s 9
  IL_008D: ldelem.i2
  IL_008E: call 0x0A000BDE  // System.Math::Abs
  IL_0093: call 0x0A00019B  // System.Math::Max
  IL_0098: stloc.s 7
  IL_009A: ldloc.s 9
  IL_009C: ldc.i4.1
  IL_009D: add
  IL_009E: stloc.s 9
  IL_00A0: ldloc.s 9
  IL_00A2: ldloc.s 6
  IL_00A4: blt.s IL_0083
  IL_00A6: ldc.i4.1
  IL_00A7: ldloc.s 7
  IL_00A9: ldc.i4.s 78
  IL_00AB: mul
  IL_00AC: ldc.i4 32768
  IL_00B1: div
  IL_00B2: call 0x0A00019B  // System.Math::Max
  IL_00B7: stloc.s 8
  IL_00B9: ldloc.1
  IL_00BA: ldloc.s 5
  IL_00BC: conv.r4
  IL_00BD: ldc.i4.s 80
  IL_00BF: ldloc.s 8
  IL_00C1: sub
  IL_00C2: conv.r4
  IL_00C3: ldloc.s 5
  IL_00C5: conv.r4
  IL_00C6: ldc.i4.s 80
  IL_00C8: ldloc.s 8
  IL_00CA: add
  IL_00CB: conv.r4
  IL_00CC: ldloc.2
  IL_00CD: callvirt 0x0A000BDF  // SkiaSharp.SKCanvas::DrawLine
  IL_00D2: ldloc.s 5
  IL_00D4: ldc.i4.1
  IL_00D5: add
  IL_00D6: stloc.s 5
  IL_00D8: ldloc.s 5
  IL_00DA: ldc.i4 690
  IL_00DF: blt IL_004E
  IL_00E4: ldloc.0
  IL_00E5: call 0x0A00085D  // SkiaSharp.SKImage::FromBitmap
  IL_00EA: stloc.3
  IL_00EB: ldloc.3
  IL_00EC: ldc.i4.4
  IL_00ED: ldc.i4.s 100
  IL_00EF: callvirt 0x0A00085E  // SkiaSharp.SKImage::Encode
  IL_00F4: stloc.s 4
  IL_00F6: ldloc.s 4
  IL_00F8: callvirt 0x0A00085F  // SkiaSharp.SKData::ToArray
  IL_00FD: stloc.s 10
  IL_00FF: leave.s IL_0135
  IL_0101: ldloc.s 4
  IL_0103: brfalse.s IL_010C
  IL_0105: ldloc.s 4
  IL_0107: callvirt 0x0A00005F  // System.IDisposable::Dispose
  IL_010C: endfinally
  IL_010D: ldloc.3
  IL_010E: brfalse.s IL_0116
  IL_0110: ldloc.3
  IL_0111: callvirt 0x0A00005F  // System.IDisposable::Dispose
  IL_0116: endfinally
  IL_0117: ldloc.2
  IL_0118: brfalse.s IL_0120
  IL_011A: ldloc.2
  IL_011B: callvirt 0x0A00005F  // System.IDisposable::Dispose
  IL_0120: endfinally
  IL_0121: ldloc.1
  IL_0122: brfalse.s IL_012A
  IL_0124: ldloc.1
  IL_0125: callvirt 0x0A00005F  // System.IDisposable::Dispose
  IL_012A: endfinally
  IL_012B: ldloc.0
  IL_012C: brfalse.s IL_0134
  IL_012E: ldloc.0
  IL_012F: callvirt 0x0A00005F  // System.IDisposable::Dispose
  IL_0134: endfinally
  IL_0135: ldloc.s 10
  IL_0137: ret
.eh.fat 2 246 11 257 12 0
.eh.fat 2 235 34 269 10 0
.eh.fat 2 70 209 279 10 0
.eh.fat 2 24 265 289 10 0
.eh.fat 2 17 282 299 10 0
.end

.method 0x0600140A RuinaModStudio.Services.WaveClip::Open
.header 0x301b 4 0x110004ea
  IL_0000: ldarg.0
  IL_0001: call 0x0A0002FD  // System.IO.File::OpenRead
  IL_0006: stloc.1
  IL_0007: ldloca.s 0
  IL_0009: ldloc.1
  IL_000A: newobj 0x0A000B9F  // System.IO.BinaryReader::.ctor
  IL_000F: stfld 0x04001439  // <>c__DisplayClass22_0::reader
  IL_0014: ldloc.1
  IL_0015: callvirt 0x0A0008F7  // System.IO.Stream::get_Length
  IL_001A: ldc.i4 104857600
  IL_001F: conv.i8
  IL_0020: bgt.s IL_0040
  IL_0022: ldloc.1
  IL_0023: callvirt 0x0A0008F7  // System.IO.Stream::get_Length
  IL_0028: ldc.i4.s 12
  IL_002A: conv.i8
  IL_002B: blt.s IL_0040
  IL_002D: ldloca.s 0
  IL_002F: call 0x0600141B  // RuinaModStudio.Services.WaveClip::<Open>g__Magic|22_0
  IL_0034: ldstr 0x70026D17  // "RIFF"
  IL_0039: call 0x0A0002BE  // System.String::op_Inequality
  IL_003E: brfalse.s IL_004B
  IL_0040: ldstr 0x70026D21  // "请使用 100 MiB 以内的 WAV 音频。"
  IL_0045: newobj 0x0A0001F7  // System.IO.InvalidDataException::.ctor
  IL_004A: throw
  IL_004B: ldloc.0
  IL_004C: ldfld 0x04001439  // <>c__DisplayClass22_0::reader
  IL_0051: callvirt 0x0A000B9A  // System.IO.BinaryReader::ReadUInt32
  IL_0056: conv.u8
  IL_0057: ldc.i4.8
  IL_0058: conv.i8
  IL_0059: add
  IL_005A: stloc.2
  IL_005B: ldloc.2
  IL_005C: ldloc.1
  IL_005D: callvirt 0x0A0008F7  // System.IO.Stream::get_Length
  IL_0062: bgt.s IL_0077
  IL_0064: ldloca.s 0
  IL_0066: call 0x0600141B  // RuinaModStudio.Services.WaveClip::<Open>g__Magic|22_0
  IL_006B: ldstr 0x70026D51  // "WAVE"
  IL_0070: call 0x0A0002BE  // System.String::op_Inequality
  IL_0075: brfalse.s IL_0082
  IL_0077: ldstr 0x70026D5B  // "WAV 文件头无效。"
  IL_007C: newobj 0x0A0001F7  // System.IO.InvalidDataException::.ctor
  IL_0081: throw
  IL_0082: ldc.i4.0
  IL_0083: stloc.3
  IL_0084: ldc.i4.0
  IL_0085: stloc.s 4
  IL_0087: ldc.i4.0
  IL_0088: stloc.s 5
  IL_008A: ldc.i4.0
  IL_008B: stloc.s 6
  IL_008D: ldc.i4.0
  IL_008E: stloc.s 7
  IL_0090: ldc.i4.m1
  IL_0091: conv.i8
  IL_0092: stloc.s 8
  IL_0094: br IL_023D
  IL_0099: ldloca.s 0
  IL_009B: call 0x0600141B  // RuinaModStudio.Services.WaveClip::<Open>g__Magic|22_0
  IL_00A0: stloc.s 11
  IL_00A2: ldloc.0
  IL_00A3: ldfld 0x04001439  // <>c__DisplayClass22_0::reader
  IL_00A8: callvirt 0x0A000BA3  // System.IO.BinaryReader::ReadInt32
  IL_00AD: stloc.s 12
  IL_00AF: ldloc.1
  IL_00B0: callvirt 0x0A000BA0  // System.IO.Stream::get_Position
  IL_00B5: ldloc.s 12
  IL_00B7: conv.i8
  IL_00B8: add
  IL_00B9: stloc.s 13
  IL_00BB: ldloc.s 12
  IL_00BD: ldc.i4.0
  IL_00BE: blt.s IL_00C5
  IL_00C0: ldloc.s 13
  IL_00C2: ldloc.2
  IL_00C3: ble.s IL_00D0
  IL_00C5: ldstr 0x70026D71  // "音频数据块不完整。"
  IL_00CA: newobj 0x0A0001F7  // System.IO.InvalidDataException::.ctor
  IL_00CF: throw
  IL_00D0: ldloc.s 11
  IL_00D2: ldstr 0x70026D85  // "fmt "
  IL_00D7: call 0x0A000062  // System.String::op_Equality
  IL_00DC: brfalse IL_0204
  IL_00E1: ldloc.3
  IL_00E2: brtrue.s IL_00EA
  IL_00E4: ldloc.s 12
  IL_00E6: ldc.i4.s 16
  IL_00E8: bge.s IL_00F5
  IL_00EA: ldstr 0x70026D8F  // "音频格式块无效或重复。"
  IL_00EF: newobj 0x0A0001F7  // System.IO.InvalidDataException::.ctor
  IL_00F4: throw
  IL_00F5: ldloc.0
  IL_00F6: ldfld 0x04001439  // <>c__DisplayClass22_0::reader
  IL_00FB: callvirt 0x0A000BE0  // System.IO.BinaryReader::ReadUInt16
  IL_0100: stloc.s 6
  IL_0102: ldloc.0
  IL_0103: ldfld 0x04001439  // <>c__DisplayClass22_0::reader
  IL_0108: callvirt 0x0A000BE0  // System.IO.BinaryReader::ReadUInt16
  IL_010D: stloc.s 4
  IL_010F: ldloc.0
  IL_0110: ldfld 0x04001439  // <>c__DisplayClass22_0::reader
  IL_0115: callvirt 0x0A000BA3  // System.IO.BinaryReader::ReadInt32
  IL_011A: stloc.3
  IL_011B: ldloc.0
  IL_011C: ldfld 0x04001439  // <>c__DisplayClass22_0::reader
  IL_0121: callvirt 0x0A000BA3  // System.IO.BinaryReader::ReadInt32
  IL_0126: stloc.s 14
  IL_0128: ldloc.0
  IL_0129: ldfld 0x04001439  // <>c__DisplayClass22_0::reader
  IL_012E: callvirt 0x0A000BE0  // System.IO.BinaryReader::ReadUInt16
  IL_0133: stloc.s 15
  IL_0135: ldloc.0
  IL_0136: ldfld 0x04001439  // <>c__DisplayClass22_0::reader
  IL_013B: callvirt 0x0A000BE0  // System.IO.BinaryReader::ReadUInt16
  IL_0140: stloc.s 5
  IL_0142: ldloc.s 4
  IL_0144: ldc.i4.1
  IL_0145: blt.s IL_014C
  IL_0147: ldloc.s 4
  IL_0149: ldc.i4.2
  IL_014A: ble.s IL_0151
  IL_014C: ldc.i4.1
  IL_014D: stloc.s 16
  IL_014F: br.s IL_0154
  IL_0151: ldc.i4.0
  IL_0152: stloc.s 16
  IL_0154: ldloc.s 16
  IL_0156: stloc.s 17
  IL_0158: ldloc.s 17
  IL_015A: brtrue.s IL_0178
  IL_015C: ldloc.3
  IL_015D: ldc.i4 8000
  IL_0162: blt.s IL_016C
  IL_0164: ldloc.3
  IL_0165: ldc.i4 192000
  IL_016A: ble.s IL_0171
  IL_016C: ldc.i4.1
  IL_016D: stloc.s 19
  IL_016F: br.s IL_0174
  IL_0171: ldc.i4.0
  IL_0172: stloc.s 19
  IL_0174: ldloc.s 19
  IL_0176: stloc.s 17
  IL_0178: ldloc.s 17
  IL_017A: brtrue.s IL_0194
  IL_017C: ldloc.s 14
  IL_017E: ldloc.3
  IL_017F: ldloc.s 15
  IL_0181: mul
  IL_0182: bne.un.s IL_0194
  IL_0184: ldloc.s 15
  IL_0186: ldloc.s 4
  IL_0188: ldloc.s 5
  IL_018A: mul
  IL_018B: ldc.i4.8
  IL_018C: div
  IL_018D: ceq
  IL_018F: ldc.i4.0
  IL_0190: ceq
  IL_0192: br.s IL_0195
  IL_0194: ldc.i4.1
  IL_0195: stloc.s 18
  IL_0197: ldloc.s 18
  IL_0199: brtrue.s IL_01F5
  IL_019B: ldloc.s 6
  IL_019D: ldc.i4.1
  IL_019E: ceq
  IL_01A0: stloc.s 19
  IL_01A2: ldloc.s 19
  IL_01A4: brfalse.s IL_01D1
  IL_01A6: ldloc.s 5
  IL_01A8: ldc.i4.s 16
  IL_01AA: bgt.s IL_01B9
  IL_01AC: ldloc.s 5
  IL_01AE: ldc.i4.8
  IL_01AF: beq.s IL_01C5
  IL_01B1: ldloc.s 5
  IL_01B3: ldc.i4.s 16
  IL_01B5: beq.s IL_01C5
  IL_01B7: br.s IL_01CA
  IL_01B9: ldloc.s 5
  IL_01BB: ldc.i4.s 24
  IL_01BD: beq.s IL_01C5
  IL_01BF: ldloc.s 5
  IL_01C1: ldc.i4.s 32
  IL_01C3: bne.un.s IL_01CA
  IL_01C5: ldc.i4.1
  IL_01C6: stloc.s 20
  IL_01C8: br.s IL_01CD
  IL_01CA: ldc.i4.0
  IL_01CB: stloc.s 20
  IL_01CD: ldloc.s 20
  IL_01CF: stloc.s 19
  IL_01D1: ldloc.s 19
  IL_01D3: brtrue.s IL_01F2
  IL_01D5: ldloc.s 6
  IL_01D7: ldc.i4.3
  IL_01D8: bne.un.s IL_01E0
  IL_01DA: ldloc.s 5
  IL_01DC: ldc.i4.s 32
  IL_01DE: beq.s IL_01F2
  IL_01E0: ldloc.s 6
  IL_01E2: ldc.i4.7
  IL_01E3: bne.un.s IL_01EF
  IL_01E5: ldloc.s 5
  IL_01E7: ldc.i4.8
  IL_01E8: ceq
  IL_01EA: ldc.i4.0
  IL_01EB: ceq
  IL_01ED: br.s IL_01F3
  IL_01EF: ldc.i4.1
  IL_01F0: br.s IL_01F3
  IL_01F2: ldc.i4.0
  IL_01F3: stloc.s 18
  IL_01F5: ldloc.s 18
  IL_01F7: brfalse.s IL_0204
  IL_01F9: ldstr 0x70026DA7  // "支持单声道或双声道 WAV，PCM 8/16/24/32 位、32 位浮点及 μ 律。"
  IL_01FE: newobj 0x0A0001F7  // System.IO.InvalidDataException::.ctor
  IL_0203: throw
  IL_0204: ldloc.s 11
  IL_0206: ldstr 0x70026DFF  // "data"
  IL_020B: call 0x0A000062  // System.String::op_Equality
  IL_0210: brfalse.s IL_022F
  IL_0212: ldloc.s 8
  IL_0214: ldc.i4.0
  IL_0215: conv.i8
  IL_0216: blt.s IL_0223
  IL_0218: ldstr 0x70026E09  // "请先合并多个采样块。"
  IL_021D: newobj 0x0A0001F7  // System.IO.InvalidDataException::.ctor
  IL_0222: throw
  IL_0223: ldloc.1
  IL_0224: callvirt 0x0A000BA0  // System.IO.Stream::get_Position
  IL_0229: stloc.s 8
  IL_022B: ldloc.s 12
  IL_022D: stloc.s 7
  IL_022F: ldloc.1
  IL_0230: ldloc.s 13
  IL_0232: ldloc.s 12
  IL_0234: ldc.i4.1
  IL_0235: and
  IL_0236: conv.i8
  IL_0237: add
  IL_0238: callvirt 0x0A000905  // System.IO.Stream::set_Position
  IL_023D: ldloc.1
  IL_023E: callvirt 0x0A000BA0  // System.IO.Stream::get_Position
  IL_0243: ldc.i4.8
  IL_0244: conv.i8
  IL_0245: add
  IL_0246: ldloc.2
  IL_0247: ble IL_0099
  IL_024C: ldloc.s 5
  IL_024E: ldc.i4.8
  IL_024F: div
  IL_0250: stloc.s 9
  IL_0252: ldloc.3
  IL_0253: brfalse.s IL_026F
  IL_0255: ldloc.s 7
  IL_0257: brfalse.s IL_026F
  IL_0259: ldloc.s 7
  IL_025B: ldloc.s 9
  IL_025D: ldloc.s 4
  IL_025F: mul
  IL_0260: rem
  IL_0261: brtrue.s IL_026F
  IL_0263: ldloc.s 7
  IL_0265: ldloc.s 9
  IL_0267: div
  IL_0268: ldc.i4 52428800
  IL_026D: ble.s IL_027A
  IL_026F: ldstr 0x70026E1F  // "采样数据为空、不完整或解码后超过 100 MiB。"
  IL_0274: newobj 0x0A0001F7  // System.IO.InvalidDataException::.ctor
  IL_0279: throw
  IL_027A: ldloc.1
  IL_027B: ldloc.s 8
  IL_027D: callvirt 0x0A000905  // System.IO.Stream::set_Position
  IL_0282: ldloc.s 7
  IL_0284: ldloc.s 9
  IL_0286: div
  IL_0287: newarr 0x0100020E  // System.Int16
  IL_028C: stloc.s 10
  IL_028E: ldloc.s 5
  IL_0290: ldc.i4.s 16
  IL_0292: bne.un.s IL_02AB
  IL_0294: ldloc.1
  IL_0295: ldloc.s 10
  IL_0297: call 0x2B0005C3  // System.MemoryExtensions::AsSpan
  IL_029C: call 0x2B0005C4  // System.Runtime.InteropServices.MemoryMarshal::AsBytes
  IL_02A1: callvirt 0x0A0008F8  // System.IO.Stream::ReadExactly
  IL_02A6: br IL_039E
  IL_02AB: ldc.i4 12288
  IL_02B0: conv.u
  IL_02B1: localloc
  IL_02B3: ldc.i4 12288
  IL_02B8: newobj 0x0A000BE1  // ::.ctor
  IL_02BD: stloc.s 21
  IL_02BF: ldc.i4.0
  IL_02C0: stloc.s 22
  IL_02C2: br IL_0393
  IL_02C7: ldloca.s 21
  IL_02C9: ldc.i4.0
  IL_02CA: ldloc.s 10
  IL_02CC: ldlen
  IL_02CD: conv.i4
  IL_02CE: ldloc.s 22
  IL_02D0: sub
  IL_02D1: ldloc.s 9
  IL_02D3: mul
  IL_02D4: ldloca.s 21
  IL_02D6: call 0x0A000BE2  // ::get_Length
  IL_02DB: call 0x0A000357  // System.Math::Min
  IL_02E0: call 0x0A000BE3  // ::Slice
  IL_02E5: stloc.s 23
  IL_02E7: ldloc.1
  IL_02E8: ldloc.s 23
  IL_02EA: callvirt 0x0A0008F8  // System.IO.Stream::ReadExactly
  IL_02EF: ldc.i4.0
  IL_02F0: stloc.s 24
  IL_02F2: br IL_0385
  IL_02F7: ldloc.s 10
  IL_02F9: stloc.s 25
  IL_02FB: ldloc.s 22
  IL_02FD: dup
  IL_02FE: ldc.i4.1
  IL_02FF: add
  IL_0300: stloc.s 22
  IL_0302: stloc.s 26
  IL_0304: ldloc.s 6
  IL_0306: stloc.s 28
  IL_0308: ldloc.s 28
  IL_030A: ldc.i4.3
  IL_030B: beq.s IL_0325
  IL_030D: ldloc.s 28
  IL_030F: ldc.i4.7
  IL_0310: bne.un.s IL_0341
  IL_0312: ldloca.s 23
  IL_0314: ldloc.s 24
  IL_0316: call 0x0A000BE4  // ::get_Item
  IL_031B: ldind.u1
  IL_031C: call 0x0600140C  // RuinaModStudio.Services.WaveClip::Expand
  IL_0321: stloc.s 27
  IL_0323: br.s IL_0377
  IL_0325: ldloca.s 23
  IL_0327: ldloc.s 24
  IL_0329: call 0x0A000BE5  // ::Slice
  IL_032E: call 0x0A000929  // ::op_Implicit
  IL_0333: call 0x0A000BE6  // System.Buffers.Binary.BinaryPrimitives::ReadSingleLittleEndian
  IL_0338: call 0x0600140B  // RuinaModStudio.Services.WaveClip::FromFloat
  IL_033D: stloc.s 27
  IL_033F: br.s IL_0377
  IL_0341: ldloc.s 5
  IL_0343: ldc.i4.8
  IL_0344: bne.un.s IL_035D
  IL_0346: ldloca.s 23
  IL_0348: ldloc.s 24
  IL_034A: call 0x0A000BE4  // ::get_Item
  IL_034F: ldind.u1
  IL_0350: ldc.i4 128
  IL_0355: sub
  IL_0356: ldc.i4.8
  IL_0357: shl
  IL_0358: conv.i2
  IL_0359: stloc.s 27
  IL_035B: br.s IL_0377
  IL_035D: ldloca.s 23
  IL_035F: ldloc.s 24
  IL_0361: ldloc.s 9
  IL_0363: add
  IL_0364: ldc.i4.2
  IL_0365: sub
  IL_0366: call 0x0A000BE5  // ::Slice
  IL_036B: call 0x0A000929  // ::op_Implicit
  IL_0370: call 0x0A000BE7  // System.Buffers.Binary.BinaryPrimitives::ReadInt16LittleEndian
  IL_0375: stloc.s 27
  IL_0377: ldloc.s 25
  IL_0379: ldloc.s 26
  IL_037B: ldloc.s 27
  IL_037D: stelem.i2
  IL_037E: ldloc.s 24
  IL_0380: ldloc.s 9
  IL_0382: add
  IL_0383: stloc.s 24
  IL_0385: ldloc.s 24
  IL_0387: ldloca.s 23
  IL_0389: call 0x0A000BE2  // ::get_Length
  IL_038E: blt IL_02F7
  IL_0393: ldloc.s 22
  IL_0395: ldloc.s 10
  IL_0397: ldlen
  IL_0398: conv.i4
  IL_0399: blt IL_02C7
  IL_039E: ldloc.3
  IL_039F: ldloc.s 4
  IL_03A1: ldloc.s 10
  IL_03A3: newobj 0x060013FD  // RuinaModStudio.Services.WaveClip::.ctor
  IL_03A8: stloc.s 29
  IL_03AA: leave.s IL_03CA
  IL_03AC: ldloc.0
  IL_03AD: ldfld 0x04001439  // <>c__DisplayClass22_0::reader
  IL_03B2: brfalse.s IL_03BF
  IL_03B4: ldloc.0
  IL_03B5: ldfld 0x04001439  // <>c__DisplayClass22_0::reader
  IL_03BA: callvirt 0x0A00005F  // System.IDisposable::Dispose
  IL_03BF: endfinally
  IL_03C0: ldloc.1
  IL_03C1: brfalse.s IL_03C9
  IL_03C3: ldloc.1
  IL_03C4: callvirt 0x0A00005F  // System.IDisposable::Dispose
  IL_03C9: endfinally
  IL_03CA: ldloc.s 29
  IL_03CC: ret
.eh.fat 2 20 920 940 20 0
.eh.fat 2 7 953 960 10 0
.end

.method 0x0600140B RuinaModStudio.Services.WaveClip::FromFloat
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x0A000BE8  // System.Single::IsFinite
  IL_0006: brtrue.s IL_0013
  IL_0008: ldstr 0x70026E53  // "音频含有无效浮点值。"
  IL_000D: newobj 0x0A0001F7  // System.IO.InvalidDataException::.ctor
  IL_0012: throw
  IL_0013: ldarg.0
  IL_0014: conv.r8
  IL_0015: ldc.r8 0x1.0000000000000p+15
  IL_001E: mul
  IL_001F: call 0x0A0005EF  // System.Math::Round
  IL_0024: ldc.r8 -0x1.0000000000000p+15
  IL_002D: ldc.r8 0x1.fffc000000000p+14
  IL_0036: call 0x0A000BD4  // System.Math::Clamp
  IL_003B: conv.i2
  IL_003C: ret
.end

.method 0x0600140C RuinaModStudio.Services.WaveClip::Expand
.header 0x3013 3 0x11000025
  IL_0000: ldarg.0
  IL_0001: not
  IL_0002: ldc.i4 255
  IL_0007: and
  IL_0008: stloc.0
  IL_0009: ldloc.0
  IL_000A: ldc.i4.s 15
  IL_000C: and
  IL_000D: ldc.i4.8
  IL_000E: mul
  IL_000F: ldc.i4 132
  IL_0014: add
  IL_0015: ldloc.0
  IL_0016: ldc.i4.4
  IL_0017: shr
  IL_0018: ldc.i4.7
  IL_0019: and
  IL_001A: ldc.i4.s 31
  IL_001C: and
  IL_001D: shl
  IL_001E: ldc.i4 132
  IL_0023: sub
  IL_0024: stloc.1
  IL_0025: ldloc.0
  IL_0026: ldc.i4 128
  IL_002B: and
  IL_002C: brfalse.s IL_0032
  IL_002E: ldloc.1
  IL_002F: neg
  IL_0030: br.s IL_0033
  IL_0032: ldloc.1
  IL_0033: conv.i2
  IL_0034: ret
.end

.method 0x0600140D RuinaModStudio.Services.WaveClip::Compress
.header 0x3013 4 0x11000025
  IL_0000: ldc.i4 32635
  IL_0005: ldarg.0
  IL_0006: call 0x0A000BDE  // System.Math::Abs
  IL_000B: call 0x0A000357  // System.Math::Min
  IL_0010: ldc.i4 132
  IL_0015: add
  IL_0016: stloc.0
  IL_0017: ldloc.0
  IL_0018: call 0x0A000BE9  // System.Numerics.BitOperations::Log2
  IL_001D: ldc.i4.7
  IL_001E: sub
  IL_001F: stloc.1
  IL_0020: ldarg.0
  IL_0021: ldc.i4.0
  IL_0022: blt.s IL_0027
  IL_0024: ldc.i4.0
  IL_0025: br.s IL_002C
  IL_0027: ldc.i4 128
  IL_002C: ldloc.1
  IL_002D: ldc.i4.4
  IL_002E: shl
  IL_002F: or
  IL_0030: ldloc.0
  IL_0031: ldloc.1
  IL_0032: ldc.i4.3
  IL_0033: add
  IL_0034: ldc.i4.s 31
  IL_0036: and
  IL_0037: shr
  IL_0038: ldc.i4.s 15
  IL_003A: and
  IL_003B: or
  IL_003C: not
  IL_003D: conv.u1
  IL_003E: ret
.end

.method 0x0600140E RuinaModStudio.Services.WaveClip::WriteAs
.header 0x301b 5 0x110004eb
  IL_0000: ldarg.2
  IL_0001: brtrue.s IL_000B
  IL_0003: ldarg.0
  IL_0004: ldarg.1
  IL_0005: call 0x06001408  // RuinaModStudio.Services.WaveClip::Write
  IL_000A: ret
  IL_000B: ldarg.1
  IL_000C: call 0x0A000AF9  // System.Text.Encoding::get_ASCII
  IL_0011: ldc.i4.1
  IL_0012: newobj 0x0A000BD7  // System.IO.BinaryWriter::.ctor
  IL_0017: stloc.0
  IL_0018: ldarg.2
  IL_0019: ldc.i4.2
  IL_001A: ceq
  IL_001C: stloc.1
  IL_001D: ldarg.0
  IL_001E: call 0x06001403  // RuinaModStudio.Services.WaveClip::get_Samples
  IL_0023: ldlen
  IL_0024: conv.i4
  IL_0025: ldc.i4.1
  IL_0026: and
  IL_0027: stloc.2
  IL_0028: ldloc.0
  IL_0029: ldsflda 0x0400175E  // <PrivateImplementationDetails>::B81FFE9A0176B5888A4651D91E4AF16BC4D56F4A24EDC8E5B3126B46EBD112B5
  IL_002E: ldc.i4.4
  IL_002F: newobj 0x0A000BD8  // ::.ctor
  IL_0034: callvirt 0x0A000BD9  // System.IO.BinaryWriter::Write
  IL_0039: ldloc.0
  IL_003A: ldloc.1
  IL_003B: brtrue.s IL_0041
  IL_003D: ldc.i4.s 36
  IL_003F: br.s IL_0043
  IL_0041: ldc.i4.s 50
  IL_0043: ldarg.0
  IL_0044: call 0x06001403  // RuinaModStudio.Services.WaveClip::get_Samples
  IL_0049: ldlen
  IL_004A: conv.i4
  IL_004B: add
  IL_004C: ldloc.2
  IL_004D: add
  IL_004E: callvirt 0x0A000BDA  // System.IO.BinaryWriter::Write
  IL_0053: ldloc.0
  IL_0054: ldsflda 0x0400175C  // <PrivateImplementationDetails>::793A8865B644794D4A19FB70832537004E3251C1B3CC775EC16745BC5544387A
  IL_0059: ldc.i4.8
  IL_005A: newobj 0x0A000BD8  // ::.ctor
  IL_005F: callvirt 0x0A000BD9  // System.IO.BinaryWriter::Write
  IL_0064: ldloc.0
  IL_0065: ldloc.1
  IL_0066: brtrue.s IL_006C
  IL_0068: ldc.i4.s 16
  IL_006A: br.s IL_006E
  IL_006C: ldc.i4.s 18
  IL_006E: callvirt 0x0A000BDA  // System.IO.BinaryWriter::Write
  IL_0073: ldloc.0
  IL_0074: ldloc.1
  IL_0075: brtrue.s IL_007A
  IL_0077: ldc.i4.1
  IL_0078: br.s IL_007B
  IL_007A: ldc.i4.7
  IL_007B: conv.i2
  IL_007C: callvirt 0x0A000BDB  // System.IO.BinaryWriter::Write
  IL_0081: ldloc.0
  IL_0082: ldarg.0
  IL_0083: call 0x06001401  // RuinaModStudio.Services.WaveClip::get_Channels
  IL_0088: conv.i2
  IL_0089: callvirt 0x0A000BDB  // System.IO.BinaryWriter::Write
  IL_008E: ldloc.0
  IL_008F: ldarg.0
  IL_0090: call 0x060013FF  // RuinaModStudio.Services.WaveClip::get_Rate
  IL_0095: callvirt 0x0A000BDA  // System.IO.BinaryWriter::Write
  IL_009A: ldloc.0
  IL_009B: ldarg.0
  IL_009C: call 0x060013FF  // RuinaModStudio.Services.WaveClip::get_Rate
  IL_00A1: ldarg.0
  IL_00A2: call 0x06001401  // RuinaModStudio.Services.WaveClip::get_Channels
  IL_00A7: mul
  IL_00A8: callvirt 0x0A000BDA  // System.IO.BinaryWriter::Write
  IL_00AD: ldloc.0
  IL_00AE: ldarg.0
  IL_00AF: call 0x06001401  // RuinaModStudio.Services.WaveClip::get_Channels
  IL_00B4: conv.i2
  IL_00B5: callvirt 0x0A000BDB  // System.IO.BinaryWriter::Write
  IL_00BA: ldloc.0
  IL_00BB: ldc.i4.8
  IL_00BC: callvirt 0x0A000BDB  // System.IO.BinaryWriter::Write
  IL_00C1: ldloc.1
  IL_00C2: brfalse.s IL_00EF
  IL_00C4: ldloc.0
  IL_00C5: ldc.i4.0
  IL_00C6: callvirt 0x0A000BDB  // System.IO.BinaryWriter::Write
  IL_00CB: ldloc.0
  IL_00CC: ldsflda 0x04001759  // <PrivateImplementationDetails>::5B0BE128CA716487F5969D9CF8D17A99ADF001E9968B61F9185BDF55A061E59A
  IL_00D1: ldc.i4.4
  IL_00D2: newobj 0x0A000BD8  // ::.ctor
  IL_00D7: callvirt 0x0A000BD9  // System.IO.BinaryWriter::Write
  IL_00DC: ldloc.0
  IL_00DD: ldc.i4.4
  IL_00DE: callvirt 0x0A000BDA  // System.IO.BinaryWriter::Write
  IL_00E3: ldloc.0
  IL_00E4: ldarg.0
  IL_00E5: call 0x06001405  // RuinaModStudio.Services.WaveClip::get_Frames
  IL_00EA: callvirt 0x0A000BDA  // System.IO.BinaryWriter::Write
  IL_00EF: ldloc.0
  IL_00F0: ldsflda 0x04001756  // <PrivateImplementationDetails>::0E8703AFC36AEC11160A11E1F9DE65A07F4622274FF5197C273FB7EC7C75FCF8
  IL_00F5: ldc.i4.4
  IL_00F6: newobj 0x0A000BD8  // ::.ctor
  IL_00FB: callvirt 0x0A000BD9  // System.IO.BinaryWriter::Write
  IL_0100: ldloc.0
  IL_0101: ldarg.0
  IL_0102: call 0x06001403  // RuinaModStudio.Services.WaveClip::get_Samples
  IL_0107: ldlen
  IL_0108: conv.i4
  IL_0109: callvirt 0x0A000BDA  // System.IO.BinaryWriter::Write
  IL_010E: ldc.i4 8192
  IL_0113: conv.u
  IL_0114: localloc
  IL_0116: ldc.i4 8192
  IL_011B: newobj 0x0A000BE1  // ::.ctor
  IL_0120: stloc.3
  IL_0121: ldc.i4.0
  IL_0122: stloc.s 4
  IL_0124: br.s IL_01A5
  IL_0126: ldloca.s 3
  IL_0128: ldc.i4.0
  IL_0129: ldloca.s 3
  IL_012B: call 0x0A000BE2  // ::get_Length
  IL_0130: ldarg.0
  IL_0131: call 0x06001403  // RuinaModStudio.Services.WaveClip::get_Samples
  IL_0136: ldlen
  IL_0137: conv.i4
  IL_0138: ldloc.s 4
  IL_013A: sub
  IL_013B: call 0x0A000357  // System.Math::Min
  IL_0140: call 0x0A000BE3  // ::Slice
  IL_0145: stloc.s 5
  IL_0147: ldc.i4.0
  IL_0148: stloc.s 6
  IL_014A: br.s IL_0181
  IL_014C: ldarg.0
  IL_014D: call 0x06001403  // RuinaModStudio.Services.WaveClip::get_Samples
  IL_0152: ldloc.s 4
  IL_0154: ldloc.s 6
  IL_0156: add
  IL_0157: ldelem.i2
  IL_0158: stloc.s 7
  IL_015A: ldloca.s 5
  IL_015C: ldloc.s 6
  IL_015E: call 0x0A000BE4  // ::get_Item
  IL_0163: ldloc.1
  IL_0164: brtrue.s IL_0173
  IL_0166: ldloc.s 7
  IL_0168: ldc.i4.8
  IL_0169: shr
  IL_016A: ldc.i4 128
  IL_016F: add
  IL_0170: conv.u1
  IL_0171: br.s IL_017A
  IL_0173: ldloc.s 7
  IL_0175: call 0x0600140D  // RuinaModStudio.Services.WaveClip::Compress
  IL_017A: stind.i1
  IL_017B: ldloc.s 6
  IL_017D: ldc.i4.1
  IL_017E: add
  IL_017F: stloc.s 6
  IL_0181: ldloc.s 6
  IL_0183: ldloca.s 5
  IL_0185: call 0x0A000BE2  // ::get_Length
  IL_018A: blt.s IL_014C
  IL_018C: ldarg.1
  IL_018D: ldloc.s 5
  IL_018F: call 0x0A000929  // ::op_Implicit
  IL_0194: callvirt 0x0A000546  // System.IO.Stream::Write
  IL_0199: ldloc.s 4
  IL_019B: ldloca.s 3
  IL_019D: call 0x0A000BE2  // ::get_Length
  IL_01A2: add
  IL_01A3: stloc.s 4
  IL_01A5: ldloc.s 4
  IL_01A7: ldarg.0
  IL_01A8: call 0x06001403  // RuinaModStudio.Services.WaveClip::get_Samples
  IL_01AD: ldlen
  IL_01AE: conv.i4
  IL_01AF: blt IL_0126
  IL_01B4: ldloc.2
  IL_01B5: brfalse.s IL_01BE
  IL_01B7: ldloc.0
  IL_01B8: ldc.i4.0
  IL_01B9: callvirt 0x0A000BEA  // System.IO.BinaryWriter::Write
  IL_01BE: leave.s IL_01CA
  IL_01C0: ldloc.0
  IL_01C1: brfalse.s IL_01C9
  IL_01C3: ldloc.0
  IL_01C4: callvirt 0x0A00005F  // System.IDisposable::Dispose
  IL_01C9: endfinally
  IL_01CA: ret
.eh.fat 2 24 424 448 10 0
.end

.method 0x0600140F RuinaModStudio.Services.WaveClip::ConvertTo
.header 0x3013 7 0x110004ec
  IL_0000: ldloca.s 0
  IL_0002: ldarg.0
  IL_0003: stfld 0x0400143A  // <>c__DisplayClass27_0::<>4__this
  IL_0008: ldloca.s 0
  IL_000A: ldarg.2
  IL_000B: stfld 0x0400143B  // <>c__DisplayClass27_0::channels
  IL_0010: ldarg.0
  IL_0011: call 0x060013FF  // RuinaModStudio.Services.WaveClip::get_Rate
  IL_0016: ldarg.1
  IL_0017: bne.un.s IL_0029
  IL_0019: ldarg.0
  IL_001A: call 0x06001401  // RuinaModStudio.Services.WaveClip::get_Channels
  IL_001F: ldloc.0
  IL_0020: ldfld 0x0400143B  // <>c__DisplayClass27_0::channels
  IL_0025: bne.un.s IL_0029
  IL_0027: ldarg.0
  IL_0028: ret
  IL_0029: ldarg.1
  IL_002A: ldc.i4 8000
  IL_002F: blt.s IL_0039
  IL_0031: ldarg.1
  IL_0032: ldc.i4 192000
  IL_0037: ble.s IL_003D
  IL_0039: ldc.i4.1
  IL_003A: stloc.3
  IL_003B: br.s IL_003F
  IL_003D: ldc.i4.0
  IL_003E: stloc.3
  IL_003F: ldloc.3
  IL_0040: stloc.s 4
  IL_0042: ldloc.s 4
  IL_0044: brtrue.s IL_0064
  IL_0046: ldloc.0
  IL_0047: ldfld 0x0400143B  // <>c__DisplayClass27_0::channels
  IL_004C: ldc.i4.1
  IL_004D: blt.s IL_0058
  IL_004F: ldloc.0
  IL_0050: ldfld 0x0400143B  // <>c__DisplayClass27_0::channels
  IL_0055: ldc.i4.2
  IL_0056: ble.s IL_005D
  IL_0058: ldc.i4.1
  IL_0059: stloc.s 5
  IL_005B: br.s IL_0060
  IL_005D: ldc.i4.0
  IL_005E: stloc.s 5
  IL_0060: ldloc.s 5
  IL_0062: stloc.s 4
  IL_0064: ldloc.s 4
  IL_0066: brfalse.s IL_0073
  IL_0068: ldstr 0x70026E69  // "采样率或声道数无效。"
  IL_006D: newobj 0x0A0001F7  // System.IO.InvalidDataException::.ctor
  IL_0072: throw
  IL_0073: ldarg.0
  IL_0074: call 0x06001405  // RuinaModStudio.Services.WaveClip::get_Frames
  IL_0079: conv.i8
  IL_007A: ldarg.1
  IL_007B: conv.i8
  IL_007C: mul
  IL_007D: ldarg.0
  IL_007E: call 0x060013FF  // RuinaModStudio.Services.WaveClip::get_Rate
  IL_0083: ldc.i4.2
  IL_0084: div
  IL_0085: conv.i8
  IL_0086: add
  IL_0087: ldarg.0
  IL_0088: call 0x060013FF  // RuinaModStudio.Services.WaveClip::get_Rate
  IL_008D: conv.i8
  IL_008E: div
  IL_008F: stloc.1
  IL_0090: ldloc.1
  IL_0091: ldc.i4.1
  IL_0092: conv.i8
  IL_0093: blt.s IL_00A6
  IL_0095: ldloc.1
  IL_0096: ldloc.0
  IL_0097: ldfld 0x0400143B  // <>c__DisplayClass27_0::channels
  IL_009C: conv.i8
  IL_009D: mul
  IL_009E: ldc.i4 52428800
  IL_00A3: conv.i8
  IL_00A4: ble.s IL_00B1
  IL_00A6: ldstr 0x70026E7F  // "转换后为空或超过 100 MiB。"
  IL_00AB: newobj 0x0A0001F7  // System.IO.InvalidDataException::.ctor
  IL_00B0: throw
  IL_00B1: ldloc.1
  IL_00B2: ldloc.0
  IL_00B3: ldfld 0x0400143B  // <>c__DisplayClass27_0::channels
  IL_00B8: conv.i8
  IL_00B9: mul
  IL_00BA: conv.ovf.i
  IL_00BB: newarr 0x0100020E  // System.Int16
  IL_00C0: stloc.2
  IL_00C1: ldc.i4.0
  IL_00C2: stloc.s 6
  IL_00C4: br IL_0154
  IL_00C9: ldloc.s 6
  IL_00CB: conv.r8
  IL_00CC: ldarg.0
  IL_00CD: call 0x060013FF  // RuinaModStudio.Services.WaveClip::get_Rate
  IL_00D2: conv.r8
  IL_00D3: mul
  IL_00D4: ldarg.1
  IL_00D5: conv.r8
  IL_00D6: div
  IL_00D7: stloc.s 7
  IL_00D9: ldarg.0
  IL_00DA: call 0x06001405  // RuinaModStudio.Services.WaveClip::get_Frames
  IL_00DF: ldc.i4.1
  IL_00E0: sub
  IL_00E1: ldloc.s 7
  IL_00E3: conv.i4
  IL_00E4: call 0x0A000357  // System.Math::Min
  IL_00E9: stloc.s 8
  IL_00EB: ldarg.0
  IL_00EC: call 0x06001405  // RuinaModStudio.Services.WaveClip::get_Frames
  IL_00F1: ldc.i4.1
  IL_00F2: sub
  IL_00F3: ldloc.s 8
  IL_00F5: ldc.i4.1
  IL_00F6: add
  IL_00F7: call 0x0A000357  // System.Math::Min
  IL_00FC: stloc.s 9
  IL_00FE: ldc.i4.0
  IL_00FF: stloc.s 10
  IL_0101: br.s IL_0144
  IL_0103: ldarg.0
  IL_0104: ldloc.s 8
  IL_0106: ldloc.s 10
  IL_0108: ldloca.s 0
  IL_010A: call 0x0600141C  // RuinaModStudio.Services.WaveClip::<ConvertTo>g__Sample|27_0
  IL_010F: stloc.s 11
  IL_0111: ldloc.2
  IL_0112: ldloc.s 6
  IL_0114: ldloc.0
  IL_0115: ldfld 0x0400143B  // <>c__DisplayClass27_0::channels
  IL_011A: mul
  IL_011B: ldloc.s 10
  IL_011D: add
  IL_011E: ldloc.s 11
  IL_0120: ldarg.0
  IL_0121: ldloc.s 9
  IL_0123: ldloc.s 10
  IL_0125: ldloca.s 0
  IL_0127: call 0x0600141C  // RuinaModStudio.Services.WaveClip::<ConvertTo>g__Sample|27_0
  IL_012C: ldloc.s 11
  IL_012E: sub
  IL_012F: ldloc.s 7
  IL_0131: ldloc.s 8
  IL_0133: conv.r8
  IL_0134: sub
  IL_0135: mul
  IL_0136: add
  IL_0137: call 0x0A0005EF  // System.Math::Round
  IL_013C: conv.i2
  IL_013D: stelem.i2
  IL_013E: ldloc.s 10
  IL_0140: ldc.i4.1
  IL_0141: add
  IL_0142: stloc.s 10
  IL_0144: ldloc.s 10
  IL_0146: ldloc.0
  IL_0147: ldfld 0x0400143B  // <>c__DisplayClass27_0::channels
  IL_014C: blt.s IL_0103
  IL_014E: ldloc.s 6
  IL_0150: ldc.i4.1
  IL_0151: add
  IL_0152: stloc.s 6
  IL_0154: ldloc.s 6
  IL_0156: conv.i8
  IL_0157: ldloc.1
  IL_0158: blt IL_00C9
  IL_015D: ldarg.1
  IL_015E: ldloc.0
  IL_015F: ldfld 0x0400143B  // <>c__DisplayClass27_0::channels
  IL_0164: ldloc.2
  IL_0165: newobj 0x060013FD  // RuinaModStudio.Services.WaveClip::.ctor
  IL_016A: ret
.end

.method 0x06001410 RuinaModStudio.Services.WaveClip::ToString
.header 0x3013 2 0x1100001c
  IL_0000: newobj 0x0A000174  // System.Text.StringBuilder::.ctor
  IL_0005: stloc.0
  IL_0006: ldloc.0
  IL_0007: ldstr 0x70026EA3  // "WaveClip"
  IL_000C: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0011: pop
  IL_0012: ldloc.0
  IL_0013: ldstr 0x7000189D  // " { "
  IL_0018: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_001D: pop
  IL_001E: ldarg.0
  IL_001F: ldloc.0
  IL_0020: call 0x06001411  // RuinaModStudio.Services.WaveClip::PrintMembers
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

.method 0x06001411 RuinaModStudio.Services.WaveClip::PrintMembers
.header 0x3013 2 0x110004ed
  IL_0000: call 0x0A000177  // System.Runtime.CompilerServices.RuntimeHelpers::EnsureSufficientExecutionStack
  IL_0005: ldarg.1
  IL_0006: ldstr 0x70026EB5  // "Rate = "
  IL_000B: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0010: pop
  IL_0011: ldarg.1
  IL_0012: ldarg.0
  IL_0013: call 0x060013FF  // RuinaModStudio.Services.WaveClip::get_Rate
  IL_0018: stloc.0
  IL_0019: ldloca.s 0
  IL_001B: constrained. 0x01000071  // System.Int32
  IL_0021: callvirt 0x0A00001C  // System.Object::ToString
  IL_0026: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_002B: pop
  IL_002C: ldarg.1
  IL_002D: ldstr 0x70026EC5  // ", Channels = "
  IL_0032: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0037: pop
  IL_0038: ldarg.1
  IL_0039: ldarg.0
  IL_003A: call 0x06001401  // RuinaModStudio.Services.WaveClip::get_Channels
  IL_003F: stloc.0
  IL_0040: ldloca.s 0
  IL_0042: constrained. 0x01000071  // System.Int32
  IL_0048: callvirt 0x0A00001C  // System.Object::ToString
  IL_004D: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0052: pop
  IL_0053: ldarg.1
  IL_0054: ldstr 0x70026EE1  // ", Samples = "
  IL_0059: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_005E: pop
  IL_005F: ldarg.1
  IL_0060: ldarg.0
  IL_0061: call 0x06001403  // RuinaModStudio.Services.WaveClip::get_Samples
  IL_0066: callvirt 0x0A000178  // System.Text.StringBuilder::Append
  IL_006B: pop
  IL_006C: ldarg.1
  IL_006D: ldstr 0x70026EFB  // ", Frames = "
  IL_0072: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0077: pop
  IL_0078: ldarg.1
  IL_0079: ldarg.0
  IL_007A: call 0x06001405  // RuinaModStudio.Services.WaveClip::get_Frames
  IL_007F: stloc.0
  IL_0080: ldloca.s 0
  IL_0082: constrained. 0x01000071  // System.Int32
  IL_0088: callvirt 0x0A00001C  // System.Object::ToString
  IL_008D: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0092: pop
  IL_0093: ldarg.1
  IL_0094: ldstr 0x70026F13  // ", Duration = "
  IL_0099: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_009E: pop
  IL_009F: ldarg.1
  IL_00A0: ldarg.0
  IL_00A1: call 0x06001406  // RuinaModStudio.Services.WaveClip::get_Duration
  IL_00A6: stloc.1
  IL_00A7: ldloca.s 1
  IL_00A9: constrained. 0x010000C9  // System.Decimal
  IL_00AF: callvirt 0x0A00001C  // System.Object::ToString
  IL_00B4: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_00B9: pop
  IL_00BA: ldc.i4.1
  IL_00BB: ret
.end

.method 0x06001412 RuinaModStudio.Services.WaveClip::op_Inequality
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: call 0x06001413  // RuinaModStudio.Services.WaveClip::op_Equality
  IL_0007: ldc.i4.0
  IL_0008: ceq
  IL_000A: ret
.end

.method 0x06001413 RuinaModStudio.Services.WaveClip::op_Equality
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: beq.s IL_0011
  IL_0004: ldarg.0
  IL_0005: brfalse.s IL_000F
  IL_0007: ldarg.0
  IL_0008: ldarg.1
  IL_0009: callvirt 0x06001416  // RuinaModStudio.Services.WaveClip::Equals
  IL_000E: ret
  IL_000F: ldc.i4.0
  IL_0010: ret
  IL_0011: ldc.i4.1
  IL_0012: ret
.end

.method 0x06001414 RuinaModStudio.Services.WaveClip::GetHashCode
.header 0x3013 3 0x0
  IL_0000: call 0x0A000179  // ::get_Default
  IL_0005: ldarg.0
  IL_0006: call 0x060013FE  // RuinaModStudio.Services.WaveClip::get_EqualityContract
  IL_000B: callvirt 0x0A00017A  // ::GetHashCode
  IL_0010: ldc.i4 -1521134295
  IL_0015: mul
  IL_0016: call 0x0A0008B6  // ::get_Default
  IL_001B: ldarg.0
  IL_001C: ldfld 0x04001436  // RuinaModStudio.Services.WaveClip::<Rate>k__BackingField
  IL_0021: callvirt 0x0A0008B7  // ::GetHashCode
  IL_0026: add
  IL_0027: ldc.i4 -1521134295
  IL_002C: mul
  IL_002D: call 0x0A0008B6  // ::get_Default
  IL_0032: ldarg.0
  IL_0033: ldfld 0x04001437  // RuinaModStudio.Services.WaveClip::<Channels>k__BackingField
  IL_0038: callvirt 0x0A0008B7  // ::GetHashCode
  IL_003D: add
  IL_003E: ldc.i4 -1521134295
  IL_0043: mul
  IL_0044: call 0x0A000BEB  // ::get_Default
  IL_0049: ldarg.0
  IL_004A: ldfld 0x04001438  // RuinaModStudio.Services.WaveClip::<Samples>k__BackingField
  IL_004F: callvirt 0x0A000BEC  // ::GetHashCode
  IL_0054: add
  IL_0055: ret
.end

.method 0x06001415 RuinaModStudio.Services.WaveClip::Equals
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: isinst 0x02000397  // RuinaModStudio.Services.WaveClip
  IL_0007: call 0x06001416  // RuinaModStudio.Services.WaveClip::Equals
  IL_000C: ret
.end

.method 0x06001416 RuinaModStudio.Services.WaveClip::Equals
.header 0x3013 3 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: beq.s IL_0063
  IL_0004: ldarg.1
  IL_0005: brfalse.s IL_0061
  IL_0007: ldarg.0
  IL_0008: call 0x060013FE  // RuinaModStudio.Services.WaveClip::get_EqualityContract
  IL_000D: ldarg.1
  IL_000E: callvirt 0x060013FE  // RuinaModStudio.Services.WaveClip::get_EqualityContract
  IL_0013: call 0x0A00017F  // System.Type::op_Equality
  IL_0018: brfalse.s IL_0061
  IL_001A: call 0x0A0008B6  // ::get_Default
  IL_001F: ldarg.0
  IL_0020: ldfld 0x04001436  // RuinaModStudio.Services.WaveClip::<Rate>k__BackingField
  IL_0025: ldarg.1
  IL_0026: ldfld 0x04001436  // RuinaModStudio.Services.WaveClip::<Rate>k__BackingField
  IL_002B: callvirt 0x0A0008BB  // ::Equals
  IL_0030: brfalse.s IL_0061
  IL_0032: call 0x0A0008B6  // ::get_Default
  IL_0037: ldarg.0
  IL_0038: ldfld 0x04001437  // RuinaModStudio.Services.WaveClip::<Channels>k__BackingField
  IL_003D: ldarg.1
  IL_003E: ldfld 0x04001437  // RuinaModStudio.Services.WaveClip::<Channels>k__BackingField
  IL_0043: callvirt 0x0A0008BB  // ::Equals
  IL_0048: brfalse.s IL_0061
  IL_004A: call 0x0A000BEB  // ::get_Default
  IL_004F: ldarg.0
  IL_0050: ldfld 0x04001438  // RuinaModStudio.Services.WaveClip::<Samples>k__BackingField
  IL_0055: ldarg.1
  IL_0056: ldfld 0x04001438  // RuinaModStudio.Services.WaveClip::<Samples>k__BackingField
  IL_005B: callvirt 0x0A000BED  // ::Equals
  IL_0060: ret
  IL_0061: ldc.i4.0
  IL_0062: ret
  IL_0063: ldc.i4.1
  IL_0064: ret
.end

.method 0x06001417 RuinaModStudio.Services.WaveClip::<Clone>$
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: newobj 0x06001418  // RuinaModStudio.Services.WaveClip::.ctor
  IL_0006: ret
.end

.method 0x06001418 RuinaModStudio.Services.WaveClip::.ctor
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x0A000008  // System.Object::.ctor
  IL_0006: ldarg.0
  IL_0007: ldarg.1
  IL_0008: ldfld 0x04001436  // RuinaModStudio.Services.WaveClip::<Rate>k__BackingField
  IL_000D: stfld 0x04001436  // RuinaModStudio.Services.WaveClip::<Rate>k__BackingField
  IL_0012: ldarg.0
  IL_0013: ldarg.1
  IL_0014: ldfld 0x04001437  // RuinaModStudio.Services.WaveClip::<Channels>k__BackingField
  IL_0019: stfld 0x04001437  // RuinaModStudio.Services.WaveClip::<Channels>k__BackingField
  IL_001E: ldarg.0
  IL_001F: ldarg.1
  IL_0020: ldfld 0x04001438  // RuinaModStudio.Services.WaveClip::<Samples>k__BackingField
  IL_0025: stfld 0x04001438  // RuinaModStudio.Services.WaveClip::<Samples>k__BackingField
  IL_002A: ret
.end

.method 0x06001419 RuinaModStudio.Services.WaveClip::Deconstruct
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: ldarg.0
  IL_0002: call 0x060013FF  // RuinaModStudio.Services.WaveClip::get_Rate
  IL_0007: stind.i4
  IL_0008: ldarg.2
  IL_0009: ldarg.0
  IL_000A: call 0x06001401  // RuinaModStudio.Services.WaveClip::get_Channels
  IL_000F: stind.i4
  IL_0010: ldarg.3
  IL_0011: ldarg.0
  IL_0012: call 0x06001403  // RuinaModStudio.Services.WaveClip::get_Samples
  IL_0017: stind.ref
  IL_0018: ret
.end

.method 0x0600141A RuinaModStudio.Services.WaveClip::<Edit>g__Frame|19_0
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: ldarg.0
  IL_0002: call 0x060013FF  // RuinaModStudio.Services.WaveClip::get_Rate
  IL_0007: call 0x0A0002D4  // System.Decimal::op_Implicit
  IL_000C: call 0x0A000BD0  // System.Decimal::op_Multiply
  IL_0011: ldc.i4 1000
  IL_0016: newobj 0x0A000197  // System.Decimal::.ctor
  IL_001B: call 0x0A000198  // System.Decimal::op_Division
  IL_0020: call 0x0A000BEE  // System.Math::Round
  IL_0025: call 0x0A0002DF  // System.Decimal::op_Explicit
  IL_002A: ret
.end

.method 0x0600141B RuinaModStudio.Services.WaveClip::<Open>g__Magic|22_0
.header 0x2 8 0x0
  IL_0000: call 0x0A000AF9  // System.Text.Encoding::get_ASCII
  IL_0005: ldarg.0
  IL_0006: ldfld 0x04001439  // <>c__DisplayClass22_0::reader
  IL_000B: ldc.i4.4
  IL_000C: callvirt 0x0A000BAE  // System.IO.BinaryReader::ReadBytes
  IL_0011: callvirt 0x0A000A0B  // System.Text.Encoding::GetString
  IL_0016: ret
.end

.method 0x0600141C RuinaModStudio.Services.WaveClip::<ConvertTo>g__Sample|27_0
.header 0x3013 4 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x06001401  // RuinaModStudio.Services.WaveClip::get_Channels
  IL_0006: ldc.i4.1
  IL_0007: beq.s IL_0043
  IL_0009: ldarg.3
  IL_000A: ldfld 0x0400143B  // <>c__DisplayClass27_0::channels
  IL_000F: ldc.i4.1
  IL_0010: beq.s IL_0020
  IL_0012: ldarg.0
  IL_0013: call 0x06001403  // RuinaModStudio.Services.WaveClip::get_Samples
  IL_0018: ldarg.1
  IL_0019: ldc.i4.2
  IL_001A: mul
  IL_001B: ldarg.2
  IL_001C: add
  IL_001D: ldelem.i2
  IL_001E: conv.r8
  IL_001F: ret
  IL_0020: ldarg.0
  IL_0021: call 0x06001403  // RuinaModStudio.Services.WaveClip::get_Samples
  IL_0026: ldarg.1
  IL_0027: ldc.i4.2
  IL_0028: mul
  IL_0029: ldelem.i2
  IL_002A: ldarg.0
  IL_002B: call 0x06001403  // RuinaModStudio.Services.WaveClip::get_Samples
  IL_0030: ldarg.1
  IL_0031: ldc.i4.2
  IL_0032: mul
  IL_0033: ldc.i4.1
  IL_0034: add
  IL_0035: ldelem.i2
  IL_0036: add
  IL_0037: conv.r8
  IL_0038: ldc.r8 0x1.0000000000000p+1
  IL_0041: div
  IL_0042: ret
  IL_0043: ldarg.0
  IL_0044: call 0x06001403  // RuinaModStudio.Services.WaveClip::get_Samples
  IL_0049: ldarg.1
  IL_004A: ldelem.i2
  IL_004B: conv.r8
  IL_004C: ret
.end
