
.method 0x06001581 RuinaModStudio.Services.MotionFrame::.ctor
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x0400146C  // RuinaModStudio.Services.MotionFrame::<Pose>k__BackingField
  IL_0007: ldarg.0
  IL_0008: ldarg.2
  IL_0009: stfld 0x0400146D  // RuinaModStudio.Services.MotionFrame::<Duration>k__BackingField
  IL_000E: ldarg.0
  IL_000F: ldarg.3
  IL_0010: stfld 0x0400146E  // RuinaModStudio.Services.MotionFrame::<Parts>k__BackingField
  IL_0015: ldarg.0
  IL_0016: call 0x0A000008  // System.Object::.ctor
  IL_001B: ret
.end

.method 0x06001582 RuinaModStudio.Services.MotionFrame::get_EqualityContract
.header 0x2 8 0x0
  IL_0000: ldtoken 0x020003AD  // RuinaModStudio.Services.MotionFrame
  IL_0005: call 0x0A000083  // System.Type::GetTypeFromHandle
  IL_000A: ret
.end

.method 0x06001583 RuinaModStudio.Services.MotionFrame::get_Pose
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x0400146C  // RuinaModStudio.Services.MotionFrame::<Pose>k__BackingField
  IL_0006: ret
.end

.method 0x06001584 RuinaModStudio.Services.MotionFrame::set_Pose
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x0400146C  // RuinaModStudio.Services.MotionFrame::<Pose>k__BackingField
  IL_0007: ret
.end

.method 0x06001585 RuinaModStudio.Services.MotionFrame::get_Duration
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x0400146D  // RuinaModStudio.Services.MotionFrame::<Duration>k__BackingField
  IL_0006: ret
.end

.method 0x06001586 RuinaModStudio.Services.MotionFrame::set_Duration
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x0400146D  // RuinaModStudio.Services.MotionFrame::<Duration>k__BackingField
  IL_0007: ret
.end

.method 0x06001587 RuinaModStudio.Services.MotionFrame::get_Parts
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x0400146E  // RuinaModStudio.Services.MotionFrame::<Parts>k__BackingField
  IL_0006: ret
.end

.method 0x06001588 RuinaModStudio.Services.MotionFrame::set_Parts
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x0400146E  // RuinaModStudio.Services.MotionFrame::<Parts>k__BackingField
  IL_0007: ret
.end

.method 0x06001589 RuinaModStudio.Services.MotionFrame::PosePath
.header 0x3013 6 0x0
  IL_0000: ldarg.2
  IL_0001: ldarg.2
  IL_0002: call 0x06000CE9  // RuinaModStudio.Services.ModProjectService::SafeName
  IL_0007: call 0x0A0002BE  // System.String::op_Inequality
  IL_000C: brfalse.s IL_0019
  IL_000E: ldstr 0x7002701F  // "动作名无效。"
  IL_0013: newobj 0x0A0001F7  // System.IO.InvalidDataException::.ctor
  IL_0018: throw
  IL_0019: ldarg.0
  IL_001A: ldc.i4.3
  IL_001B: newarr 0x01000006  // System.String
  IL_0020: dup
  IL_0021: ldc.i4.0
  IL_0022: ldarg.0
  IL_0023: callvirt 0x06001A76  // RuinaModStudio.Models.ModProject::get_RootPath
  IL_0028: ldarg.1
  IL_0029: call 0x0A000414  // System.IO.Path::GetDirectoryName
  IL_002E: call 0x0A000353  // System.IO.Path::GetRelativePath
  IL_0033: stelem.ref
  IL_0034: dup
  IL_0035: ldc.i4.1
  IL_0036: ldstr 0x7000F8C2  // "ClothCustom"
  IL_003B: stelem.ref
  IL_003C: dup
  IL_003D: ldc.i4.2
  IL_003E: ldarg.2
  IL_003F: ldstr 0x70003654  // ".png"
  IL_0044: call 0x0A0000DE  // System.String::Concat
  IL_0049: stelem.ref
  IL_004A: call 0x06000CEC  // RuinaModStudio.Services.ModProjectService::ProjectPath
  IL_004F: ret
.end

.method 0x0600158A RuinaModStudio.Services.MotionFrame::Inspect
.header 0x3013 4 0x110004f2
  IL_0000: newobj 0x0600159C  // <>c__DisplayClass18_0::.ctor
  IL_0005: stloc.0
  IL_0006: ldloc.0
  IL_0007: ldarg.0
  IL_0008: stfld 0x04001474  // <>c__DisplayClass18_0::project
  IL_000D: ldloc.0
  IL_000E: ldarg.1
  IL_000F: stfld 0x04001475  // <>c__DisplayClass18_0::modInfo
  IL_0014: ldsfld 0x0400146F  // RuinaModStudio.Services.MotionFrame::Standard
  IL_0019: ldarg.2
  IL_001A: call 0x2B00003B  // System.Linq.Enumerable::Except
  IL_001F: call 0x2B000003  // System.Linq.Enumerable::ToArray
  IL_0024: stloc.1
  IL_0025: ldarg.2
  IL_0026: ldloc.0
  IL_0027: ldftn 0x0600159D  // <>c__DisplayClass18_0::<Inspect>b__0
  IL_002D: newobj 0x0A0000B3  // ::.ctor
  IL_0032: call 0x2B000002  // System.Linq.Enumerable::Where
  IL_0037: call 0x2B000003  // System.Linq.Enumerable::ToArray
  IL_003C: stloc.2
  IL_003D: ldloc.1
  IL_003E: ldlen
  IL_003F: brtrue.s IL_0048
  IL_0041: ldstr 0x7002702D  // "示例八种动作已定义。"
  IL_0046: br.s IL_0062
  IL_0048: ldstr 0x70027043  // "与示例相比未定义 "
  IL_004D: ldstr 0x700027EC  // "、"
  IL_0052: ldloc.1
  IL_0053: call 0x0A0002E8  // System.String::Join
  IL_0058: ldstr 0x70004CBE  // "。"
  IL_005D: call 0x0A00016E  // System.String::Concat
  IL_0062: ldloc.2
  IL_0063: ldlen
  IL_0064: brtrue.s IL_006D
  IL_0066: ldstr 0x70027057  // "  已定义动作均有贴图。"
  IL_006B: br.s IL_0087
  IL_006D: ldstr 0x70027071  // "  缺少贴图 "
  IL_0072: ldstr 0x700027EC  // "、"
  IL_0077: ldloc.2
  IL_0078: call 0x0A0002E8  // System.String::Join
  IL_007D: ldstr 0x70004CBE  // "。"
  IL_0082: call 0x0A00016E  // System.String::Concat
  IL_0087: call 0x0A0000DE  // System.String::Concat
  IL_008C: ret
.end

.method 0x0600158B RuinaModStudio.Services.MotionFrame::Check
.header 0x3013 3 0x110004f3
  IL_0000: ldarg.0
  IL_0001: call 0x06001583  // RuinaModStudio.Services.MotionFrame::get_Pose
  IL_0006: call 0x0A0000F8  // System.String::IsNullOrWhiteSpace
  IL_000B: brtrue.s IL_0025
  IL_000D: ldarg.0
  IL_000E: call 0x06001583  // RuinaModStudio.Services.MotionFrame::get_Pose
  IL_0013: ldarg.0
  IL_0014: call 0x06001583  // RuinaModStudio.Services.MotionFrame::get_Pose
  IL_0019: call 0x06000CE9  // RuinaModStudio.Services.ModProjectService::SafeName
  IL_001E: call 0x0A0002BE  // System.String::op_Inequality
  IL_0023: br.s IL_0026
  IL_0025: ldc.i4.1
  IL_0026: stloc.0
  IL_0027: ldloc.0
  IL_0028: brtrue.s IL_0046
  IL_002A: ldarg.0
  IL_002B: call 0x06001585  // RuinaModStudio.Services.MotionFrame::get_Duration
  IL_0030: stloc.1
  IL_0031: ldloc.1
  IL_0032: ldc.i4.s 50
  IL_0034: blt.s IL_003E
  IL_0036: ldloc.1
  IL_0037: ldc.i4 10000
  IL_003C: ble.s IL_0042
  IL_003E: ldc.i4.1
  IL_003F: stloc.2
  IL_0040: br.s IL_0044
  IL_0042: ldc.i4.0
  IL_0043: stloc.2
  IL_0044: ldloc.2
  IL_0045: stloc.0
  IL_0046: ldloc.0
  IL_0047: brtrue.s IL_0059
  IL_0049: ldarg.0
  IL_004A: call 0x06001587  // RuinaModStudio.Services.MotionFrame::get_Parts
  IL_004F: stloc.3
  IL_0050: ldloc.3
  IL_0051: brfalse.s IL_0059
  IL_0053: ldloc.3
  IL_0054: ldlen
  IL_0055: conv.i4
  IL_0056: ldc.i4.4
  IL_0057: beq.s IL_0064
  IL_0059: ldstr 0x70027081  // "请检查动作、时长和部件。"
  IL_005E: newobj 0x0A0001F7  // System.IO.InvalidDataException::.ctor
  IL_0063: throw
  IL_0064: ldarg.0
  IL_0065: call 0x06001587  // RuinaModStudio.Services.MotionFrame::get_Parts
  IL_006A: stloc.3
  IL_006B: ldc.i4.0
  IL_006C: stloc.1
  IL_006D: br IL_0187
  IL_0072: ldloc.3
  IL_0073: ldloc.1
  IL_0074: ldelem.ref
  IL_0075: stloc.s 4
  IL_0077: ldloc.s 4
  IL_0079: brtrue.s IL_007E
  IL_007B: ldnull
  IL_007C: br.s IL_0085
  IL_007E: ldloc.s 4
  IL_0080: call 0x0600156B  // RuinaModStudio.Services.MotionPart::get_File
  IL_0085: ldnull
  IL_0086: ceq
  IL_0088: stloc.0
  IL_0089: ldloc.0
  IL_008A: brtrue.s IL_00B2
  IL_008C: ldloc.s 4
  IL_008E: callvirt 0x0600156D  // RuinaModStudio.Services.MotionPart::get_X
  IL_0093: stloc.s 7
  IL_0095: ldloc.s 7
  IL_0097: ldc.i4 -1024
  IL_009C: blt.s IL_00A7
  IL_009E: ldloc.s 7
  IL_00A0: ldc.i4 1024
  IL_00A5: ble.s IL_00AC
  IL_00A7: ldc.i4.1
  IL_00A8: stloc.s 8
  IL_00AA: br.s IL_00AF
  IL_00AC: ldc.i4.0
  IL_00AD: stloc.s 8
  IL_00AF: ldloc.s 8
  IL_00B1: stloc.0
  IL_00B2: ldloc.0
  IL_00B3: stloc.2
  IL_00B4: ldloc.2
  IL_00B5: brtrue.s IL_00DD
  IL_00B7: ldloc.s 4
  IL_00B9: callvirt 0x0600156F  // RuinaModStudio.Services.MotionPart::get_Y
  IL_00BE: stloc.s 7
  IL_00C0: ldloc.s 7
  IL_00C2: ldc.i4 -1024
  IL_00C7: blt.s IL_00D2
  IL_00C9: ldloc.s 7
  IL_00CB: ldc.i4 1024
  IL_00D0: ble.s IL_00D7
  IL_00D2: ldc.i4.1
  IL_00D3: stloc.s 8
  IL_00D5: br.s IL_00DA
  IL_00D7: ldc.i4.0
  IL_00D8: stloc.s 8
  IL_00DA: ldloc.s 8
  IL_00DC: stloc.2
  IL_00DD: ldloc.2
  IL_00DE: stloc.s 5
  IL_00E0: ldloc.s 5
  IL_00E2: brtrue.s IL_010B
  IL_00E4: ldloc.s 4
  IL_00E6: callvirt 0x06001573  // RuinaModStudio.Services.MotionPart::get_Angle
  IL_00EB: stloc.s 7
  IL_00ED: ldloc.s 7
  IL_00EF: ldc.i4 -360
  IL_00F4: blt.s IL_00FF
  IL_00F6: ldloc.s 7
  IL_00F8: ldc.i4 360
  IL_00FD: ble.s IL_0104
  IL_00FF: ldc.i4.1
  IL_0100: stloc.s 8
  IL_0102: br.s IL_0107
  IL_0104: ldc.i4.0
  IL_0105: stloc.s 8
  IL_0107: ldloc.s 8
  IL_0109: stloc.s 5
  IL_010B: ldloc.s 5
  IL_010D: stloc.s 6
  IL_010F: ldloc.s 6
  IL_0111: brtrue.s IL_0136
  IL_0113: ldloc.s 4
  IL_0115: callvirt 0x06001571  // RuinaModStudio.Services.MotionPart::get_Scale
  IL_011A: stloc.s 7
  IL_011C: ldloc.s 7
  IL_011E: ldc.i4.1
  IL_011F: blt.s IL_012A
  IL_0121: ldloc.s 7
  IL_0123: ldc.i4 400
  IL_0128: ble.s IL_012F
  IL_012A: ldc.i4.1
  IL_012B: stloc.s 8
  IL_012D: br.s IL_0132
  IL_012F: ldc.i4.0
  IL_0130: stloc.s 8
  IL_0132: ldloc.s 8
  IL_0134: stloc.s 6
  IL_0136: ldloc.s 6
  IL_0138: brfalse.s IL_0145
  IL_013A: ldstr 0x7002709B  // "请检查部件位置、旋转和缩放。"
  IL_013F: newobj 0x0A0001F7  // System.IO.InvalidDataException::.ctor
  IL_0144: throw
  IL_0145: ldloc.s 4
  IL_0147: callvirt 0x0600156B  // RuinaModStudio.Services.MotionPart::get_File
  IL_014C: ldstr 0x700012C1  // ""
  IL_0151: call 0x0A0002BE  // System.String::op_Inequality
  IL_0156: brfalse.s IL_0183
  IL_0158: ldarg.1
  IL_0159: ldloc.s 4
  IL_015B: callvirt 0x0600156B  // RuinaModStudio.Services.MotionPart::get_File
  IL_0160: call 0x0600182A  // RuinaModStudio.Services.ArtStore::ImagePath
  IL_0165: call 0x0A0002AC  // System.IO.File::Exists
  IL_016A: brtrue.s IL_0183
  IL_016C: ldstr 0x700270B9  // "缺少部件 "
  IL_0171: ldloc.s 4
  IL_0173: callvirt 0x0600156B  // RuinaModStudio.Services.MotionPart::get_File
  IL_0178: call 0x0A0000DE  // System.String::Concat
  IL_017D: newobj 0x0A0001F7  // System.IO.InvalidDataException::.ctor
  IL_0182: throw
  IL_0183: ldloc.1
  IL_0184: ldc.i4.1
  IL_0185: add
  IL_0186: stloc.1
  IL_0187: ldloc.1
  IL_0188: ldloc.3
  IL_0189: ldlen
  IL_018A: conv.i4
  IL_018B: blt IL_0072
  IL_0190: ldarg.0
  IL_0191: call 0x06001587  // RuinaModStudio.Services.MotionFrame::get_Parts
  IL_0196: ldsfld 0x04001472  // <>c::<>9__19_0
  IL_019B: dup
  IL_019C: brtrue.s IL_01B5
  IL_019E: pop
  IL_019F: ldsfld 0x04001471  // <>c::<>9
  IL_01A4: ldftn 0x0600159A  // <>c::<Check>b__19_0
  IL_01AA: newobj 0x0A000BFC  // ::.ctor
  IL_01AF: dup
  IL_01B0: stsfld 0x04001472  // <>c::<>9__19_0
  IL_01B5: call 0x2B0005B5  // System.Linq.Enumerable::All
  IL_01BA: brfalse.s IL_01C7
  IL_01BC: ldstr 0x700270C5  // "至少选一张自定义贴图。"
  IL_01C1: newobj 0x0A0001F7  // System.IO.InvalidDataException::.ctor
  IL_01C6: throw
  IL_01C7: ret
.end

.method 0x0600158C RuinaModStudio.Services.MotionFrame::Render
.header 0x301b 6 0x110004f4
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: call 0x0600158B  // RuinaModStudio.Services.MotionFrame::Check
  IL_0007: ldc.i4 512
  IL_000C: ldc.i4 512
  IL_0011: ldc.i4.4
  IL_0012: ldc.i4.2
  IL_0013: newobj 0x0A000846  // SkiaSharp.SKBitmap::.ctor
  IL_0018: stloc.0
  IL_0019: ldloc.0
  IL_001A: newobj 0x0A000847  // SkiaSharp.SKCanvas::.ctor
  IL_001F: stloc.1
  IL_0020: ldloc.1
  IL_0021: ldsfld 0x0A000848  // SkiaSharp.SKColors::Transparent
  IL_0026: callvirt 0x0A000849  // SkiaSharp.SKCanvas::Clear
  IL_002B: ldarg.0
  IL_002C: call 0x06001587  // RuinaModStudio.Services.MotionFrame::get_Parts
  IL_0031: stloc.s 4
  IL_0033: ldc.i4.0
  IL_0034: stloc.s 5
  IL_0036: br IL_013C
  IL_003B: ldloc.s 4
  IL_003D: ldloc.s 5
  IL_003F: ldelem.ref
  IL_0040: stloc.s 6
  IL_0042: ldloc.s 6
  IL_0044: callvirt 0x0600156B  // RuinaModStudio.Services.MotionPart::get_File
  IL_0049: ldstr 0x700012C1  // ""
  IL_004E: call 0x0A000062  // System.String::op_Equality
  IL_0053: brtrue IL_0136
  IL_0058: ldarg.1
  IL_0059: ldloc.s 6
  IL_005B: callvirt 0x0600156B  // RuinaModStudio.Services.MotionPart::get_File
  IL_0060: call 0x0600182A  // RuinaModStudio.Services.ArtStore::ImagePath
  IL_0065: call 0x060013BB  // RuinaModStudio.Services.ImageEdit::Open
  IL_006A: stloc.s 7
  IL_006C: ldloc.s 7
  IL_006E: call 0x0A00083B  // SkiaSharp.SKImage::FromBitmap
  IL_0073: stloc.s 8
  IL_0075: ldloc.s 6
  IL_0077: callvirt 0x06001571  // RuinaModStudio.Services.MotionPart::get_Scale
  IL_007C: conv.r4
  IL_007D: ldc.r4 0x1.9000000000000p+6
  IL_0082: div
  IL_0083: stloc.s 9
  IL_0085: ldloc.1
  IL_0086: callvirt 0x0A00084D  // SkiaSharp.SKCanvas::Save
  IL_008B: pop
  IL_008C: ldloc.1
  IL_008D: ldc.i4 256
  IL_0092: ldloc.s 6
  IL_0094: callvirt 0x0600156D  // RuinaModStudio.Services.MotionPart::get_X
  IL_0099: add
  IL_009A: conv.r4
  IL_009B: ldc.i4 256
  IL_00A0: ldloc.s 6
  IL_00A2: callvirt 0x0600156F  // RuinaModStudio.Services.MotionPart::get_Y
  IL_00A7: add
  IL_00A8: conv.r4
  IL_00A9: callvirt 0x0A00084A  // SkiaSharp.SKCanvas::Translate
  IL_00AE: ldloc.1
  IL_00AF: ldloc.s 6
  IL_00B1: callvirt 0x06001573  // RuinaModStudio.Services.MotionPart::get_Angle
  IL_00B6: conv.r4
  IL_00B7: callvirt 0x0A00084B  // SkiaSharp.SKCanvas::RotateDegrees
  IL_00BC: ldloc.1
  IL_00BD: ldloc.s 6
  IL_00BF: callvirt 0x06001575  // RuinaModStudio.Services.MotionPart::get_Flip
  IL_00C4: brtrue.s IL_00CA
  IL_00C6: ldloc.s 9
  IL_00C8: br.s IL_00CD
  IL_00CA: ldloc.s 9
  IL_00CC: neg
  IL_00CD: ldloc.s 9
  IL_00CF: callvirt 0x0A00084E  // SkiaSharp.SKCanvas::Scale
  IL_00D4: ldloc.1
  IL_00D5: ldloc.s 8
  IL_00D7: ldloc.s 8
  IL_00D9: callvirt 0x0A000BFD  // SkiaSharp.SKImage::get_Width
  IL_00DE: neg
  IL_00DF: conv.r4
  IL_00E0: ldc.r4 0x1.0000000000000p+1
  IL_00E5: div
  IL_00E6: ldloc.s 8
  IL_00E8: callvirt 0x0A000BFE  // SkiaSharp.SKImage::get_Height
  IL_00ED: neg
  IL_00EE: conv.r4
  IL_00EF: ldc.r4 0x1.0000000000000p+1
  IL_00F4: div
  IL_00F5: ldloc.s 8
  IL_00F7: callvirt 0x0A000BFD  // SkiaSharp.SKImage::get_Width
  IL_00FC: conv.r4
  IL_00FD: ldloc.s 8
  IL_00FF: callvirt 0x0A000BFE  // SkiaSharp.SKImage::get_Height
  IL_0104: conv.r4
  IL_0105: call 0x0A000887  // SkiaSharp.SKRect::Create
  IL_010A: ldc.i4.1
  IL_010B: newobj 0x0A000884  // SkiaSharp.SKSamplingOptions::.ctor
  IL_0110: ldnull
  IL_0111: callvirt 0x0A00089D  // SkiaSharp.SKCanvas::DrawImage
  IL_0116: ldloc.1
  IL_0117: callvirt 0x0A00084F  // SkiaSharp.SKCanvas::Restore
  IL_011C: leave.s IL_0136
  IL_011E: ldloc.s 8
  IL_0120: brfalse.s IL_0129
  IL_0122: ldloc.s 8
  IL_0124: callvirt 0x0A00005F  // System.IDisposable::Dispose
  IL_0129: endfinally
  IL_012A: ldloc.s 7
  IL_012C: brfalse.s IL_0135
  IL_012E: ldloc.s 7
  IL_0130: callvirt 0x0A00005F  // System.IDisposable::Dispose
  IL_0135: endfinally
  IL_0136: ldloc.s 5
  IL_0138: ldc.i4.1
  IL_0139: add
  IL_013A: stloc.s 5
  IL_013C: ldloc.s 5
  IL_013E: ldloc.s 4
  IL_0140: ldlen
  IL_0141: conv.i4
  IL_0142: blt IL_003B
  IL_0147: ldloc.0
  IL_0148: call 0x0A00083B  // SkiaSharp.SKImage::FromBitmap
  IL_014D: stloc.2
  IL_014E: ldloc.2
  IL_014F: ldc.i4.4
  IL_0150: ldc.i4.s 100
  IL_0152: callvirt 0x0A00083C  // SkiaSharp.SKImage::Encode
  IL_0157: dup
  IL_0158: brtrue.s IL_0166
  IL_015A: pop
  IL_015B: ldstr 0x700270DD  // "无法编码合成图。"
  IL_0160: newobj 0x0A0001F7  // System.IO.InvalidDataException::.ctor
  IL_0165: throw
  IL_0166: stloc.3
  IL_0167: ldloc.3
  IL_0168: callvirt 0x0A00083D  // SkiaSharp.SKData::ToArray
  IL_016D: stloc.s 10
  IL_016F: leave.s IL_0199
  IL_0171: ldloc.3
  IL_0172: brfalse.s IL_017A
  IL_0174: ldloc.3
  IL_0175: callvirt 0x0A00005F  // System.IDisposable::Dispose
  IL_017A: endfinally
  IL_017B: ldloc.2
  IL_017C: brfalse.s IL_0184
  IL_017E: ldloc.2
  IL_017F: callvirt 0x0A00005F  // System.IDisposable::Dispose
  IL_0184: endfinally
  IL_0185: ldloc.1
  IL_0186: brfalse.s IL_018E
  IL_0188: ldloc.1
  IL_0189: callvirt 0x0A00005F  // System.IDisposable::Dispose
  IL_018E: endfinally
  IL_018F: ldloc.0
  IL_0190: brfalse.s IL_0198
  IL_0192: ldloc.0
  IL_0193: callvirt 0x0A00005F  // System.IDisposable::Dispose
  IL_0198: endfinally
  IL_0199: ldloc.s 10
  IL_019B: ret
.eh.fat 2 117 169 286 12 0
.eh.fat 2 108 190 298 12 0
.eh.fat 2 359 10 369 10 0
.eh.fat 2 334 45 379 10 0
.eh.fat 2 32 357 389 10 0
.eh.fat 2 25 374 399 10 0
.end

.method 0x0600158D RuinaModStudio.Services.MotionFrame::ToString
.header 0x3013 4 0x11000012
  IL_0000: ldloca.s 0
  IL_0002: ldc.i4.s 19
  IL_0004: ldc.i4.3
  IL_0005: call 0x0A0000C7  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::.ctor
  IL_000A: ldloca.s 0
  IL_000C: ldarg.0
  IL_000D: call 0x06001583  // RuinaModStudio.Services.MotionFrame::get_Pose
  IL_0012: call 0x0A0000CB  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_0017: ldloca.s 0
  IL_0019: ldstr 0x70003812  // "   ·   "
  IL_001E: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_0023: ldloca.s 0
  IL_0025: ldarg.0
  IL_0026: call 0x06001585  // RuinaModStudio.Services.MotionFrame::get_Duration
  IL_002B: call 0x2B000006  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_0030: ldloca.s 0
  IL_0032: ldstr 0x70010CAB  // " ms   ·   "
  IL_0037: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_003C: ldloca.s 0
  IL_003E: ldarg.0
  IL_003F: call 0x06001587  // RuinaModStudio.Services.MotionFrame::get_Parts
  IL_0044: ldsfld 0x04001473  // <>c::<>9__21_0
  IL_0049: dup
  IL_004A: brtrue.s IL_0063
  IL_004C: pop
  IL_004D: ldsfld 0x04001471  // <>c::<>9
  IL_0052: ldftn 0x0600159B  // <>c::<ToString>b__21_0
  IL_0058: newobj 0x0A000BFC  // ::.ctor
  IL_005D: dup
  IL_005E: stsfld 0x04001473  // <>c::<>9__21_0
  IL_0063: call 0x2B0005B6  // System.Linq.Enumerable::Count
  IL_0068: call 0x2B000006  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_006D: ldloca.s 0
  IL_006F: ldstr 0x700270EF  // " 层"
  IL_0074: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_0079: ldloca.s 0
  IL_007B: call 0x0A0000CE  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::ToStringAndClear
  IL_0080: ret
.end

.method 0x0600158E RuinaModStudio.Services.MotionFrame::PrintMembers
.header 0x3013 2 0x11000020
  IL_0000: call 0x0A000177  // System.Runtime.CompilerServices.RuntimeHelpers::EnsureSufficientExecutionStack
  IL_0005: ldarg.1
  IL_0006: ldstr 0x700270F5  // "Pose = "
  IL_000B: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0010: pop
  IL_0011: ldarg.1
  IL_0012: ldarg.0
  IL_0013: call 0x06001583  // RuinaModStudio.Services.MotionFrame::get_Pose
  IL_0018: callvirt 0x0A000178  // System.Text.StringBuilder::Append
  IL_001D: pop
  IL_001E: ldarg.1
  IL_001F: ldstr 0x700268C7  // ", Duration = "
  IL_0024: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0029: pop
  IL_002A: ldarg.1
  IL_002B: ldarg.0
  IL_002C: call 0x06001585  // RuinaModStudio.Services.MotionFrame::get_Duration
  IL_0031: stloc.0
  IL_0032: ldloca.s 0
  IL_0034: constrained. 0x01000071  // System.Int32
  IL_003A: callvirt 0x0A00001C  // System.Object::ToString
  IL_003F: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0044: pop
  IL_0045: ldarg.1
  IL_0046: ldstr 0x7001F0D6  // ", Parts = "
  IL_004B: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0050: pop
  IL_0051: ldarg.1
  IL_0052: ldarg.0
  IL_0053: call 0x06001587  // RuinaModStudio.Services.MotionFrame::get_Parts
  IL_0058: callvirt 0x0A000178  // System.Text.StringBuilder::Append
  IL_005D: pop
  IL_005E: ldc.i4.1
  IL_005F: ret
.end

.method 0x0600158F RuinaModStudio.Services.MotionFrame::op_Inequality
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: call 0x06001590  // RuinaModStudio.Services.MotionFrame::op_Equality
  IL_0007: ldc.i4.0
  IL_0008: ceq
  IL_000A: ret
.end

.method 0x06001590 RuinaModStudio.Services.MotionFrame::op_Equality
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: beq.s IL_0011
  IL_0004: ldarg.0
  IL_0005: brfalse.s IL_000F
  IL_0007: ldarg.0
  IL_0008: ldarg.1
  IL_0009: callvirt 0x06001593  // RuinaModStudio.Services.MotionFrame::Equals
  IL_000E: ret
  IL_000F: ldc.i4.0
  IL_0010: ret
  IL_0011: ldc.i4.1
  IL_0012: ret
.end

.method 0x06001591 RuinaModStudio.Services.MotionFrame::GetHashCode
.header 0x3013 3 0x0
  IL_0000: call 0x0A000179  // ::get_Default
  IL_0005: ldarg.0
  IL_0006: call 0x06001582  // RuinaModStudio.Services.MotionFrame::get_EqualityContract
  IL_000B: callvirt 0x0A00017A  // ::GetHashCode
  IL_0010: ldc.i4 -1521134295
  IL_0015: mul
  IL_0016: call 0x0A00017B  // ::get_Default
  IL_001B: ldarg.0
  IL_001C: ldfld 0x0400146C  // RuinaModStudio.Services.MotionFrame::<Pose>k__BackingField
  IL_0021: callvirt 0x0A00017C  // ::GetHashCode
  IL_0026: add
  IL_0027: ldc.i4 -1521134295
  IL_002C: mul
  IL_002D: call 0x0A000894  // ::get_Default
  IL_0032: ldarg.0
  IL_0033: ldfld 0x0400146D  // RuinaModStudio.Services.MotionFrame::<Duration>k__BackingField
  IL_0038: callvirt 0x0A000895  // ::GetHashCode
  IL_003D: add
  IL_003E: ldc.i4 -1521134295
  IL_0043: mul
  IL_0044: call 0x0A000BFF  // ::get_Default
  IL_0049: ldarg.0
  IL_004A: ldfld 0x0400146E  // RuinaModStudio.Services.MotionFrame::<Parts>k__BackingField
  IL_004F: callvirt 0x0A000C00  // ::GetHashCode
  IL_0054: add
  IL_0055: ret
.end

.method 0x06001592 RuinaModStudio.Services.MotionFrame::Equals
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: isinst 0x020003AD  // RuinaModStudio.Services.MotionFrame
  IL_0007: call 0x06001593  // RuinaModStudio.Services.MotionFrame::Equals
  IL_000C: ret
.end

.method 0x06001593 RuinaModStudio.Services.MotionFrame::Equals
.header 0x3013 3 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: beq.s IL_0063
  IL_0004: ldarg.1
  IL_0005: brfalse.s IL_0061
  IL_0007: ldarg.0
  IL_0008: call 0x06001582  // RuinaModStudio.Services.MotionFrame::get_EqualityContract
  IL_000D: ldarg.1
  IL_000E: callvirt 0x06001582  // RuinaModStudio.Services.MotionFrame::get_EqualityContract
  IL_0013: call 0x0A00017F  // System.Type::op_Equality
  IL_0018: brfalse.s IL_0061
  IL_001A: call 0x0A00017B  // ::get_Default
  IL_001F: ldarg.0
  IL_0020: ldfld 0x0400146C  // RuinaModStudio.Services.MotionFrame::<Pose>k__BackingField
  IL_0025: ldarg.1
  IL_0026: ldfld 0x0400146C  // RuinaModStudio.Services.MotionFrame::<Pose>k__BackingField
  IL_002B: callvirt 0x0A000180  // ::Equals
  IL_0030: brfalse.s IL_0061
  IL_0032: call 0x0A000894  // ::get_Default
  IL_0037: ldarg.0
  IL_0038: ldfld 0x0400146D  // RuinaModStudio.Services.MotionFrame::<Duration>k__BackingField
  IL_003D: ldarg.1
  IL_003E: ldfld 0x0400146D  // RuinaModStudio.Services.MotionFrame::<Duration>k__BackingField
  IL_0043: callvirt 0x0A000899  // ::Equals
  IL_0048: brfalse.s IL_0061
  IL_004A: call 0x0A000BFF  // ::get_Default
  IL_004F: ldarg.0
  IL_0050: ldfld 0x0400146E  // RuinaModStudio.Services.MotionFrame::<Parts>k__BackingField
  IL_0055: ldarg.1
  IL_0056: ldfld 0x0400146E  // RuinaModStudio.Services.MotionFrame::<Parts>k__BackingField
  IL_005B: callvirt 0x0A000C01  // ::Equals
  IL_0060: ret
  IL_0061: ldc.i4.0
  IL_0062: ret
  IL_0063: ldc.i4.1
  IL_0064: ret
.end

.method 0x06001594 RuinaModStudio.Services.MotionFrame::<Clone>$
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: newobj 0x06001595  // RuinaModStudio.Services.MotionFrame::.ctor
  IL_0006: ret
.end

.method 0x06001595 RuinaModStudio.Services.MotionFrame::.ctor
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x0A000008  // System.Object::.ctor
  IL_0006: ldarg.0
  IL_0007: ldarg.1
  IL_0008: ldfld 0x0400146C  // RuinaModStudio.Services.MotionFrame::<Pose>k__BackingField
  IL_000D: stfld 0x0400146C  // RuinaModStudio.Services.MotionFrame::<Pose>k__BackingField
  IL_0012: ldarg.0
  IL_0013: ldarg.1
  IL_0014: ldfld 0x0400146D  // RuinaModStudio.Services.MotionFrame::<Duration>k__BackingField
  IL_0019: stfld 0x0400146D  // RuinaModStudio.Services.MotionFrame::<Duration>k__BackingField
  IL_001E: ldarg.0
  IL_001F: ldarg.1
  IL_0020: ldfld 0x0400146E  // RuinaModStudio.Services.MotionFrame::<Parts>k__BackingField
  IL_0025: stfld 0x0400146E  // RuinaModStudio.Services.MotionFrame::<Parts>k__BackingField
  IL_002A: ret
.end

.method 0x06001596 RuinaModStudio.Services.MotionFrame::Deconstruct
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: ldarg.0
  IL_0002: call 0x06001583  // RuinaModStudio.Services.MotionFrame::get_Pose
  IL_0007: stind.ref
  IL_0008: ldarg.2
  IL_0009: ldarg.0
  IL_000A: call 0x06001585  // RuinaModStudio.Services.MotionFrame::get_Duration
  IL_000F: stind.i4
  IL_0010: ldarg.3
  IL_0011: ldarg.0
  IL_0012: call 0x06001587  // RuinaModStudio.Services.MotionFrame::get_Parts
  IL_0017: stind.ref
  IL_0018: ret
.end

.method 0x06001597 RuinaModStudio.Services.MotionFrame::.cctor
.header 0x3013 4 0x0
  IL_0000: ldc.i4.8
  IL_0001: newarr 0x01000006  // System.String
  IL_0006: dup
  IL_0007: ldc.i4.0
  IL_0008: ldstr 0x70005411  // "Default"
  IL_000D: stelem.ref
  IL_000E: dup
  IL_000F: ldc.i4.1
  IL_0010: ldstr 0x7000182B  // "Guard"
  IL_0015: stelem.ref
  IL_0016: dup
  IL_0017: ldc.i4.2
  IL_0018: ldstr 0x70004946  // "Evade"
  IL_001D: stelem.ref
  IL_001E: dup
  IL_001F: ldc.i4.3
  IL_0020: ldstr 0x70027105  // "Damaged"
  IL_0025: stelem.ref
  IL_0026: dup
  IL_0027: ldc.i4.4
  IL_0028: ldstr 0x70001803  // "Slash"
  IL_002D: stelem.ref
  IL_002E: dup
  IL_002F: ldc.i4.5
  IL_0030: ldstr 0x7000180F  // "Penetrate"
  IL_0035: stelem.ref
  IL_0036: dup
  IL_0037: ldc.i4.6
  IL_0038: ldstr 0x70001823  // "Hit"
  IL_003D: stelem.ref
  IL_003E: dup
  IL_003F: ldc.i4.7
  IL_0040: ldstr 0x7001AD99  // "Move"
  IL_0045: stelem.ref
  IL_0046: stsfld 0x0400146F  // RuinaModStudio.Services.MotionFrame::Standard
  IL_004B: ldc.i4.4
  IL_004C: newarr 0x01000006  // System.String
  IL_0051: dup
  IL_0052: ldc.i4.0
  IL_0053: ldstr 0x70027115  // "身体"
  IL_0058: stelem.ref
  IL_0059: dup
  IL_005A: ldc.i4.1
  IL_005B: ldstr 0x7002711B  // "头部"
  IL_0060: stelem.ref
  IL_0061: dup
  IL_0062: ldc.i4.2
  IL_0063: ldstr 0x70027121  // "武器"
  IL_0068: stelem.ref
  IL_0069: dup
  IL_006A: ldc.i4.3
  IL_006B: ldstr 0x70027127  // "攻击特效"
  IL_0070: stelem.ref
  IL_0071: stsfld 0x04001470  // RuinaModStudio.Services.MotionFrame::Labels
  IL_0076: ret
.end

.method 0x06001598 <>c::.cctor
.header 0x2 8 0x0
  IL_0000: newobj 0x06001599  // <>c::.ctor
  IL_0005: stsfld 0x04001471  // <>c::<>9
  IL_000A: ret
.end

.method 0x0600159A <>c::<Check>b__19_0
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: callvirt 0x0600156B  // RuinaModStudio.Services.MotionPart::get_File
  IL_0006: ldstr 0x700012C1  // ""
  IL_000B: call 0x0A000062  // System.String::op_Equality
  IL_0010: ret
.end

.method 0x0600159B <>c::<ToString>b__21_0
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: callvirt 0x0600156B  // RuinaModStudio.Services.MotionPart::get_File
  IL_0006: ldstr 0x700012C1  // ""
  IL_000B: call 0x0A0002BE  // System.String::op_Inequality
  IL_0010: ret
.end

.method 0x0600159D <>c__DisplayClass18_0::<Inspect>b__0
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04001474  // <>c__DisplayClass18_0::project
  IL_0006: ldarg.0
  IL_0007: ldfld 0x04001475  // <>c__DisplayClass18_0::modInfo
  IL_000C: ldarg.1
  IL_000D: call 0x06001589  // RuinaModStudio.Services.MotionFrame::PosePath
  IL_0012: call 0x0A0002AC  // System.IO.File::Exists
  IL_0017: ldc.i4.0
  IL_0018: ceq
  IL_001A: ret
.end
