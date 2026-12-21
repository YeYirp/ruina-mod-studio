
.method 0x060000B9 RuinaModStudio.StageReview.Scenario::Replay
.header 0x2 8 0x0
  IL_0000: ldc.i4.s -2
  IL_0002: newobj 0x060001D9  // <Replay>d__22::.ctor
  IL_0007: dup
  IL_0008: ldarg.0
  IL_0009: stfld 0x0400019C  // <Replay>d__22::<>4__this
  IL_000E: ret
.end

.method 0x060000BA RuinaModStudio.StageReview.Scenario::.ctor
.header 0x3013 11 0x0
  IL_0000: ldarg.0
  IL_0001: ldc.i4.4
  IL_0002: stfld 0x04000057  // RuinaModStudio.StageReview.Scenario::Light
  IL_0007: ldarg.0
  IL_0008: ldc.i4.4
  IL_0009: stfld 0x04000058  // RuinaModStudio.StageReview.Scenario::MaxLight
  IL_000E: ldarg.0
  IL_000F: ldc.i4.4
  IL_0010: stfld 0x04000059  // RuinaModStudio.StageReview.Scenario::Hand
  IL_0015: ldarg.0
  IL_0016: ldc.i4.8
  IL_0017: stfld 0x0400005A  // RuinaModStudio.StageReview.Scenario::MaxHand
  IL_001C: ldarg.0
  IL_001D: ldc.i4.s 9
  IL_001F: stfld 0x0400005B  // RuinaModStudio.StageReview.Scenario::Deck
  IL_0024: ldarg.0
  IL_0025: ldc.i4.s 100
  IL_0027: stfld 0x0400005C  // RuinaModStudio.StageReview.Scenario::HP
  IL_002C: ldarg.0
  IL_002D: ldc.i4.s 100
  IL_002F: stfld 0x0400005D  // RuinaModStudio.StageReview.Scenario::MaxHP
  IL_0034: ldarg.0
  IL_0035: ldc.i4.s 10
  IL_0037: stfld 0x0400005F  // RuinaModStudio.StageReview.Scenario::MaxMark
  IL_003C: ldarg.0
  IL_003D: ldc.i4.3
  IL_003E: stfld 0x04000060  // RuinaModStudio.StageReview.Scenario::Every
  IL_0043: ldarg.0
  IL_0044: ldc.i4.1
  IL_0045: stfld 0x04000061  // RuinaModStudio.StageReview.Scenario::Limit
  IL_004A: ldarg.0
  IL_004B: ldc.i4.s 100
  IL_004D: stfld 0x04000062  // RuinaModStudio.StageReview.Scenario::Threshold
  IL_0052: ldarg.0
  IL_0053: ldc.i4.1
  IL_0054: stfld 0x04000063  // RuinaModStudio.StageReview.Scenario::Gain
  IL_0059: ldarg.0
  IL_005A: ldc.i4.1
  IL_005B: stfld 0x04000064  // RuinaModStudio.StageReview.Scenario::Draw
  IL_0060: ldarg.0
  IL_0061: ldc.i4.1
  IL_0062: stfld 0x04000069  // RuinaModStudio.StageReview.Scenario::StartDraw
  IL_0067: ldarg.0
  IL_0068: ldc.i4.1
  IL_0069: stfld 0x0400006A  // RuinaModStudio.StageReview.Scenario::Recovery
  IL_006E: ldarg.0
  IL_006F: ldstr 0x70002CD1  // "记录"
  IL_0074: stfld 0x0400006B  // RuinaModStudio.StageReview.Scenario::Status
  IL_0079: ldarg.0
  IL_007A: ldc.i4.4
  IL_007B: newarr 0x0200000B  // RuinaModStudio.StageReview.Turn
  IL_0080: dup
  IL_0081: ldc.i4.0
  IL_0082: ldc.i4.1
  IL_0083: ldc.i4.1
  IL_0084: ldc.i4.0
  IL_0085: ldc.i4.0
  IL_0086: ldc.i4.0
  IL_0087: ldc.i4.0
  IL_0088: ldc.i4.1
  IL_0089: newobj 0x0600009F  // RuinaModStudio.StageReview.Turn::.ctor
  IL_008E: stelem.ref
  IL_008F: dup
  IL_0090: ldc.i4.1
  IL_0091: ldc.i4.2
  IL_0092: ldc.i4.2
  IL_0093: ldc.i4.0
  IL_0094: ldc.i4.0
  IL_0095: ldc.i4.0
  IL_0096: ldc.i4.0
  IL_0097: ldc.i4.1
  IL_0098: newobj 0x0600009F  // RuinaModStudio.StageReview.Turn::.ctor
  IL_009D: stelem.ref
  IL_009E: dup
  IL_009F: ldc.i4.2
  IL_00A0: ldc.i4.2
  IL_00A1: ldc.i4.1
  IL_00A2: ldc.i4.1
  IL_00A3: ldc.i4.0
  IL_00A4: ldc.i4.s 20
  IL_00A6: ldc.i4.0
  IL_00A7: ldc.i4.1
  IL_00A8: newobj 0x0600009F  // RuinaModStudio.StageReview.Turn::.ctor
  IL_00AD: stelem.ref
  IL_00AE: dup
  IL_00AF: ldc.i4.3
  IL_00B0: ldc.i4.1
  IL_00B1: ldc.i4.1
  IL_00B2: ldc.i4.0
  IL_00B3: ldc.i4.1
  IL_00B4: ldc.i4.0
  IL_00B5: ldc.i4.0
  IL_00B6: ldc.i4.1
  IL_00B7: newobj 0x0600009F  // RuinaModStudio.StageReview.Turn::.ctor
  IL_00BC: stelem.ref
  IL_00BD: stfld 0x0400006C  // RuinaModStudio.StageReview.Scenario::Turns
  IL_00C2: ldarg.0
  IL_00C3: call 0x0A00001A  // System.Object::.ctor
  IL_00C8: ret
.end

.method 0x060000BB RuinaModStudio.StageReview.Scenario::<Replay>g__Energy|22_0
.header 0x3013 4 0x11000039
  IL_0000: ldarg.2
  IL_0001: ldfld 0x0400018A  // <>c__DisplayClass22_0::light
  IL_0006: stloc.0
  IL_0007: ldarg.2
  IL_0008: ldarg.2
  IL_0009: ldfld 0x0400018A  // <>c__DisplayClass22_0::light
  IL_000E: ldarg.1
  IL_000F: add
  IL_0010: ldc.i4.0
  IL_0011: ldarg.0
  IL_0012: ldfld 0x04000058  // RuinaModStudio.StageReview.Scenario::MaxLight
  IL_0017: call 0x0A0000CB  // System.Math::Clamp
  IL_001C: stfld 0x0400018A  // <>c__DisplayClass22_0::light
  IL_0021: ldarg.3
  IL_0022: ldarg.3
  IL_0023: ldfld 0x04000193  // <>c__DisplayClass22_2::energy
  IL_0028: ldarg.2
  IL_0029: ldfld 0x0400018A  // <>c__DisplayClass22_0::light
  IL_002E: ldloc.0
  IL_002F: sub
  IL_0030: add
  IL_0031: stfld 0x04000193  // <>c__DisplayClass22_2::energy
  IL_0036: ldarg.1
  IL_0037: ldarg.2
  IL_0038: ldfld 0x0400018A  // <>c__DisplayClass22_0::light
  IL_003D: ldloc.0
  IL_003E: sub
  IL_003F: ble.s IL_0068
  IL_0041: ldarg.3
  IL_0042: ldfld 0x04000194  // <>c__DisplayClass22_2::note
  IL_0047: ldstr 0x70002CD7  // "溢出光芒 "
  IL_004C: ldarg.1
  IL_004D: ldarg.2
  IL_004E: ldfld 0x0400018A  // <>c__DisplayClass22_0::light
  IL_0053: sub
  IL_0054: ldloc.0
  IL_0055: add
  IL_0056: stloc.1
  IL_0057: ldloca.s 1
  IL_0059: call 0x0A00018F  // System.Int32::ToString
  IL_005E: call 0x0A000088  // System.String::Concat
  IL_0063: callvirt 0x0A0000CF  // ::Add
  IL_0068: ret
.end

.method 0x060000BC RuinaModStudio.StageReview.Scenario::<Replay>g__DrawN|22_1
.header 0x3013 4 0x11000026
  IL_0000: br IL_00B1
  IL_0005: ldarg.2
  IL_0006: ldfld 0x0400018C  // <>c__DisplayClass22_0::hand
  IL_000B: ldarg.0
  IL_000C: ldfld 0x0400005A  // RuinaModStudio.StageReview.Scenario::MaxHand
  IL_0011: blt.s IL_0024
  IL_0013: ldarg.3
  IL_0014: ldarg.3
  IL_0015: ldfld 0x04000195  // <>c__DisplayClass22_2::lost
  IL_001A: ldarg.1
  IL_001B: ldc.i4.1
  IL_001C: add
  IL_001D: add
  IL_001E: stfld 0x04000195  // <>c__DisplayClass22_2::lost
  IL_0023: ret
  IL_0024: ldarg.2
  IL_0025: ldfld 0x0400018D  // <>c__DisplayClass22_0::pile
  IL_002A: brtrue.s IL_0068
  IL_002C: ldarg.2
  IL_002D: ldarg.2
  IL_002E: ldfld 0x0400018E  // <>c__DisplayClass22_0::discard
  IL_0033: stfld 0x0400018D  // <>c__DisplayClass22_0::pile
  IL_0038: ldarg.2
  IL_0039: ldc.i4.0
  IL_003A: stfld 0x0400018E  // <>c__DisplayClass22_0::discard
  IL_003F: ldarg.2
  IL_0040: ldfld 0x0400018D  // <>c__DisplayClass22_0::pile
  IL_0045: ldc.i4.0
  IL_0046: ble.s IL_0068
  IL_0048: ldarg.3
  IL_0049: ldfld 0x04000194  // <>c__DisplayClass22_2::note
  IL_004E: ldstr 0x70002CE3  // "重洗 "
  IL_0053: ldarg.2
  IL_0054: ldflda 0x0400018D  // <>c__DisplayClass22_0::pile
  IL_0059: call 0x0A00018F  // System.Int32::ToString
  IL_005E: call 0x0A000088  // System.String::Concat
  IL_0063: callvirt 0x0A0000CF  // ::Add
  IL_0068: ldarg.2
  IL_0069: ldfld 0x0400018D  // <>c__DisplayClass22_0::pile
  IL_006E: brtrue.s IL_0081
  IL_0070: ldarg.3
  IL_0071: ldarg.3
  IL_0072: ldfld 0x04000195  // <>c__DisplayClass22_2::lost
  IL_0077: ldarg.1
  IL_0078: ldc.i4.1
  IL_0079: add
  IL_007A: add
  IL_007B: stfld 0x04000195  // <>c__DisplayClass22_2::lost
  IL_0080: ret
  IL_0081: ldarg.2
  IL_0082: ldfld 0x0400018C  // <>c__DisplayClass22_0::hand
  IL_0087: stloc.0
  IL_0088: ldarg.2
  IL_0089: ldloc.0
  IL_008A: ldc.i4.1
  IL_008B: add
  IL_008C: stfld 0x0400018C  // <>c__DisplayClass22_0::hand
  IL_0091: ldarg.2
  IL_0092: ldfld 0x0400018D  // <>c__DisplayClass22_0::pile
  IL_0097: stloc.0
  IL_0098: ldarg.2
  IL_0099: ldloc.0
  IL_009A: ldc.i4.1
  IL_009B: sub
  IL_009C: stfld 0x0400018D  // <>c__DisplayClass22_0::pile
  IL_00A1: ldarg.3
  IL_00A2: ldfld 0x04000196  // <>c__DisplayClass22_2::newCards
  IL_00A7: stloc.0
  IL_00A8: ldarg.3
  IL_00A9: ldloc.0
  IL_00AA: ldc.i4.1
  IL_00AB: add
  IL_00AC: stfld 0x04000196  // <>c__DisplayClass22_2::newCards
  IL_00B1: ldarg.1
  IL_00B2: dup
  IL_00B3: ldc.i4.1
  IL_00B4: sub
  IL_00B5: starg.s 1
  IL_00B7: ldc.i4.0
  IL_00B8: bgt IL_0005
  IL_00BD: ret
.end

.method 0x060000BD RuinaModStudio.StageReview.Scenario::<Replay>g__Trigger|22_2
.header 0x3013 4 0x11000039
  IL_0000: ldarg.3
  IL_0001: ldfld 0x04000192  // <>c__DisplayClass22_1::i
  IL_0006: ldarg.0
  IL_0007: ldfld 0x04000060  // RuinaModStudio.StageReview.Scenario::Every
  IL_000C: rem
  IL_000D: brfalse.s IL_0021
  IL_000F: ldarg.s 4
  IL_0011: ldfld 0x04000194  // <>c__DisplayClass22_2::note
  IL_0016: ldstr 0x70002CEB  // "未到间隔"
  IL_001B: callvirt 0x0A0000CF  // ::Add
  IL_0020: ret
  IL_0021: ldarg.1
  IL_0022: brtrue.s IL_0036
  IL_0024: ldarg.s 4
  IL_0026: ldfld 0x04000194  // <>c__DisplayClass22_2::note
  IL_002B: ldstr 0x70002CF5  // "无触发事件"
  IL_0030: callvirt 0x0A0000CF  // ::Add
  IL_0035: ret
  IL_0036: ldc.i4.0
  IL_0037: stloc.0
  IL_0038: br IL_0128
  IL_003D: ldarg.2
  IL_003E: ldfld 0x0400018F  // <>c__DisplayClass22_0::hp
  IL_0043: ldc.i4.s 100
  IL_0045: mul
  IL_0046: ldarg.0
  IL_0047: ldfld 0x0400005D  // RuinaModStudio.StageReview.Scenario::MaxHP
  IL_004C: ldarg.0
  IL_004D: ldfld 0x04000062  // RuinaModStudio.StageReview.Scenario::Threshold
  IL_0052: mul
  IL_0053: ble.s IL_0067
  IL_0055: ldarg.s 4
  IL_0057: ldfld 0x04000194  // <>c__DisplayClass22_2::note
  IL_005C: ldstr 0x70002D01  // "体力高于阈值"
  IL_0061: callvirt 0x0A0000CF  // ::Add
  IL_0066: ret
  IL_0067: ldarg.0
  IL_0068: ldfld 0x04000061  // RuinaModStudio.StageReview.Scenario::Limit
  IL_006D: ldc.i4.0
  IL_006E: ble.s IL_0091
  IL_0070: ldarg.s 4
  IL_0072: ldfld 0x04000197  // <>c__DisplayClass22_2::count
  IL_0077: ldarg.0
  IL_0078: ldfld 0x04000061  // RuinaModStudio.StageReview.Scenario::Limit
  IL_007D: blt.s IL_0091
  IL_007F: ldarg.s 4
  IL_0081: ldfld 0x04000194  // <>c__DisplayClass22_2::note
  IL_0086: ldstr 0x70002D0F  // "已到本幕上限"
  IL_008B: callvirt 0x0A0000CF  // ::Add
  IL_0090: ret
  IL_0091: ldarg.s 4
  IL_0093: ldfld 0x04000197  // <>c__DisplayClass22_2::count
  IL_0098: stloc.1
  IL_0099: ldarg.s 4
  IL_009B: ldloc.1
  IL_009C: ldc.i4.1
  IL_009D: add
  IL_009E: stfld 0x04000197  // <>c__DisplayClass22_2::count
  IL_00A3: ldarg.2
  IL_00A4: ldfld 0x04000190  // <>c__DisplayClass22_0::total
  IL_00A9: stloc.1
  IL_00AA: ldarg.2
  IL_00AB: ldloc.1
  IL_00AC: ldc.i4.1
  IL_00AD: add
  IL_00AE: stfld 0x04000190  // <>c__DisplayClass22_0::total
  IL_00B3: ldarg.0
  IL_00B4: ldarg.0
  IL_00B5: ldfld 0x04000063  // RuinaModStudio.StageReview.Scenario::Gain
  IL_00BA: ldarg.2
  IL_00BB: ldarg.s 4
  IL_00BD: call 0x060000BB  // RuinaModStudio.StageReview.Scenario::<Replay>g__Energy|22_0
  IL_00C2: ldarg.0
  IL_00C3: ldarg.0
  IL_00C4: ldfld 0x04000064  // RuinaModStudio.StageReview.Scenario::Draw
  IL_00C9: ldarg.2
  IL_00CA: ldarg.s 4
  IL_00CC: call 0x060000BC  // RuinaModStudio.StageReview.Scenario::<Replay>g__DrawN|22_1
  IL_00D1: ldarg.s 4
  IL_00D3: ldarg.s 4
  IL_00D5: ldfld 0x04000198  // <>c__DisplayClass22_2::power
  IL_00DA: ldarg.0
  IL_00DB: ldfld 0x04000067  // RuinaModStudio.StageReview.Scenario::Strength
  IL_00E0: add
  IL_00E1: stfld 0x04000198  // <>c__DisplayClass22_2::power
  IL_00E6: ldarg.2
  IL_00E7: ldarg.2
  IL_00E8: ldfld 0x0400018F  // <>c__DisplayClass22_0::hp
  IL_00ED: ldarg.0
  IL_00EE: ldfld 0x04000065  // RuinaModStudio.StageReview.Scenario::Heal
  IL_00F3: add
  IL_00F4: ldc.i4.0
  IL_00F5: ldarg.0
  IL_00F6: ldfld 0x0400005D  // RuinaModStudio.StageReview.Scenario::MaxHP
  IL_00FB: call 0x0A0000CB  // System.Math::Clamp
  IL_0100: stfld 0x0400018F  // <>c__DisplayClass22_0::hp
  IL_0105: ldarg.2
  IL_0106: ldarg.2
  IL_0107: ldfld 0x04000191  // <>c__DisplayClass22_0::mark
  IL_010C: ldarg.0
  IL_010D: ldfld 0x04000066  // RuinaModStudio.StageReview.Scenario::Stack
  IL_0112: add
  IL_0113: ldc.i4.0
  IL_0114: ldarg.0
  IL_0115: ldfld 0x0400005F  // RuinaModStudio.StageReview.Scenario::MaxMark
  IL_011A: call 0x0A0000CB  // System.Math::Clamp
  IL_011F: stfld 0x04000191  // <>c__DisplayClass22_0::mark
  IL_0124: ldloc.0
  IL_0125: ldc.i4.1
  IL_0126: add
  IL_0127: stloc.0
  IL_0128: ldloc.0
  IL_0129: ldarg.1
  IL_012A: blt IL_003D
  IL_012F: ret
.end

.method 0x060001D9 <Replay>d__22::.ctor
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x0A00001A  // System.Object::.ctor
  IL_0006: ldarg.0
  IL_0007: ldarg.1
  IL_0008: stfld 0x04000199  // <Replay>d__22::<>1__state
  IL_000D: ldarg.0
  IL_000E: call 0x0A000273  // System.Environment::get_CurrentManagedThreadId
  IL_0013: stfld 0x0400019B  // <Replay>d__22::<>l__initialThreadId
  IL_0018: ret
.end

.method 0x060001DA <Replay>d__22::System.IDisposable.Dispose
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldflda 0x0400019D  // <Replay>d__22::<>8__1
  IL_0006: initobj 0x02000042  // <>c__DisplayClass22_0
  IL_000C: ldarg.0
  IL_000D: ldc.i4.s -2
  IL_000F: stfld 0x04000199  // <Replay>d__22::<>1__state
  IL_0014: ret
.end

.method 0x060001DB <Replay>d__22::MoveNext
.header 0x3013 5 0x1100005b
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04000199  // <Replay>d__22::<>1__state
  IL_0006: stloc.0
  IL_0007: ldarg.0
  IL_0008: ldfld 0x0400019C  // <Replay>d__22::<>4__this
  IL_000D: stloc.1
  IL_000E: ldloc.0
  IL_000F: brfalse.s IL_001A
  IL_0011: ldloc.0
  IL_0012: ldc.i4.1
  IL_0013: beq IL_0661
  IL_0018: ldc.i4.0
  IL_0019: ret
  IL_001A: ldarg.0
  IL_001B: ldc.i4.m1
  IL_001C: stfld 0x04000199  // <Replay>d__22::<>1__state
  IL_0021: ldarg.0
  IL_0022: ldflda 0x0400019D  // <Replay>d__22::<>8__1
  IL_0027: ldarg.0
  IL_0028: ldfld 0x0400019C  // <Replay>d__22::<>4__this
  IL_002D: stfld 0x0400018B  // <>c__DisplayClass22_0::<>4__this
  IL_0032: ldloc.1
  IL_0033: ldfld 0x04000059  // RuinaModStudio.StageReview.Scenario::Hand
  IL_0038: ldloc.1
  IL_0039: ldfld 0x0400005A  // RuinaModStudio.StageReview.Scenario::MaxHand
  IL_003E: bgt.s IL_008C
  IL_0040: ldloc.1
  IL_0041: ldfld 0x04000059  // RuinaModStudio.StageReview.Scenario::Hand
  IL_0046: ldloc.1
  IL_0047: ldfld 0x0400005B  // RuinaModStudio.StageReview.Scenario::Deck
  IL_004C: bgt.s IL_008C
  IL_004E: ldloc.1
  IL_004F: ldfld 0x04000057  // RuinaModStudio.StageReview.Scenario::Light
  IL_0054: ldloc.1
  IL_0055: ldfld 0x04000058  // RuinaModStudio.StageReview.Scenario::MaxLight
  IL_005A: bgt.s IL_008C
  IL_005C: ldloc.1
  IL_005D: ldfld 0x0400005E  // RuinaModStudio.StageReview.Scenario::Mark
  IL_0062: ldloc.1
  IL_0063: ldfld 0x0400005F  // RuinaModStudio.StageReview.Scenario::MaxMark
  IL_0068: bgt.s IL_008C
  IL_006A: ldloc.1
  IL_006B: ldfld 0x0400005C  // RuinaModStudio.StageReview.Scenario::HP
  IL_0070: ldloc.1
  IL_0071: ldfld 0x0400005D  // RuinaModStudio.StageReview.Scenario::MaxHP
  IL_0076: bgt.s IL_008C
  IL_0078: ldloc.1
  IL_0079: ldfld 0x04000060  // RuinaModStudio.StageReview.Scenario::Every
  IL_007E: ldc.i4.1
  IL_007F: blt.s IL_008C
  IL_0081: ldloc.1
  IL_0082: ldfld 0x0400006C  // RuinaModStudio.StageReview.Scenario::Turns
  IL_0087: ldlen
  IL_0088: conv.i4
  IL_0089: ldc.i4.1
  IL_008A: bge.s IL_0097
  IL_008C: ldstr 0x70004504  // "请检查初值、牌组张数和资源上限。"
  IL_0091: newobj 0x0A000137  // System.Exception::.ctor
  IL_0096: throw
  IL_0097: ldarg.0
  IL_0098: ldflda 0x0400019D  // <Replay>d__22::<>8__1
  IL_009D: ldloc.1
  IL_009E: ldfld 0x0400005C  // RuinaModStudio.StageReview.Scenario::HP
  IL_00A3: stfld 0x0400018F  // <>c__DisplayClass22_0::hp
  IL_00A8: ldarg.0
  IL_00A9: ldflda 0x0400019D  // <Replay>d__22::<>8__1
  IL_00AE: ldloc.1
  IL_00AF: ldfld 0x04000057  // RuinaModStudio.StageReview.Scenario::Light
  IL_00B4: stfld 0x0400018A  // <>c__DisplayClass22_0::light
  IL_00B9: ldarg.0
  IL_00BA: ldflda 0x0400019D  // <Replay>d__22::<>8__1
  IL_00BF: ldloc.1
  IL_00C0: ldfld 0x04000059  // RuinaModStudio.StageReview.Scenario::Hand
  IL_00C5: stfld 0x0400018C  // <>c__DisplayClass22_0::hand
  IL_00CA: ldarg.0
  IL_00CB: ldflda 0x0400019D  // <Replay>d__22::<>8__1
  IL_00D0: ldloc.1
  IL_00D1: ldfld 0x0400005E  // RuinaModStudio.StageReview.Scenario::Mark
  IL_00D6: stfld 0x04000191  // <>c__DisplayClass22_0::mark
  IL_00DB: ldarg.0
  IL_00DC: ldflda 0x0400019D  // <Replay>d__22::<>8__1
  IL_00E1: ldloc.1
  IL_00E2: ldfld 0x0400005B  // RuinaModStudio.StageReview.Scenario::Deck
  IL_00E7: ldloc.1
  IL_00E8: ldfld 0x04000059  // RuinaModStudio.StageReview.Scenario::Hand
  IL_00ED: sub
  IL_00EE: stfld 0x0400018D  // <>c__DisplayClass22_0::pile
  IL_00F3: ldarg.0
  IL_00F4: ldflda 0x0400019D  // <Replay>d__22::<>8__1
  IL_00F9: ldc.i4.0
  IL_00FA: stfld 0x0400018E  // <>c__DisplayClass22_0::discard
  IL_00FF: ldarg.0
  IL_0100: ldflda 0x0400019D  // <Replay>d__22::<>8__1
  IL_0105: ldc.i4.0
  IL_0106: stfld 0x04000190  // <>c__DisplayClass22_0::total
  IL_010B: ldarg.0
  IL_010C: ldc.i4.0
  IL_010D: stfld 0x0400019F  // <Replay>d__22::<history>5__2
  IL_0112: ldarg.0
  IL_0113: ldflda 0x0400019E  // <Replay>d__22::<>8__2
  IL_0118: ldc.i4.1
  IL_0119: stfld 0x04000192  // <>c__DisplayClass22_1::i
  IL_011E: br IL_0693
  IL_0123: ldloc.1
  IL_0124: ldfld 0x0400006C  // RuinaModStudio.StageReview.Scenario::Turns
  IL_0129: ldarg.0
  IL_012A: ldflda 0x0400019E  // <Replay>d__22::<>8__2
  IL_012F: ldfld 0x04000192  // <>c__DisplayClass22_1::i
  IL_0134: ldc.i4.1
  IL_0135: sub
  IL_0136: ldelem.ref
  IL_0137: stloc.3
  IL_0138: ldloca.s 2
  IL_013A: ldc.i4.0
  IL_013B: stfld 0x04000197  // <>c__DisplayClass22_2::count
  IL_0140: ldloca.s 2
  IL_0142: ldc.i4.0
  IL_0143: stfld 0x04000196  // <>c__DisplayClass22_2::newCards
  IL_0148: ldloca.s 2
  IL_014A: ldc.i4.0
  IL_014B: stfld 0x04000195  // <>c__DisplayClass22_2::lost
  IL_0150: ldloca.s 2
  IL_0152: ldc.i4.0
  IL_0153: stfld 0x04000193  // <>c__DisplayClass22_2::energy
  IL_0158: ldloca.s 2
  IL_015A: ldc.i4.0
  IL_015B: stfld 0x04000198  // <>c__DisplayClass22_2::power
  IL_0160: ldloca.s 2
  IL_0162: newobj 0x0A0000A8  // ::.ctor
  IL_0167: stfld 0x04000194  // <>c__DisplayClass22_2::note
  IL_016C: ldarg.0
  IL_016D: ldflda 0x0400019E  // <Replay>d__22::<>8__2
  IL_0172: ldfld 0x04000192  // <>c__DisplayClass22_1::i
  IL_0177: ldc.i4.1
  IL_0178: ble.s IL_01A2
  IL_017A: ldloc.1
  IL_017B: ldloc.1
  IL_017C: ldfld 0x0400006A  // RuinaModStudio.StageReview.Scenario::Recovery
  IL_0181: ldarg.0
  IL_0182: ldflda 0x0400019D  // <Replay>d__22::<>8__1
  IL_0187: ldloca.s 2
  IL_0189: call 0x060000BB  // RuinaModStudio.StageReview.Scenario::<Replay>g__Energy|22_0
  IL_018E: ldloc.1
  IL_018F: ldloc.1
  IL_0190: ldfld 0x04000069  // RuinaModStudio.StageReview.Scenario::StartDraw
  IL_0195: ldarg.0
  IL_0196: ldflda 0x0400019D  // <Replay>d__22::<>8__1
  IL_019B: ldloca.s 2
  IL_019D: call 0x060000BC  // RuinaModStudio.StageReview.Scenario::<Replay>g__DrawN|22_1
  IL_01A2: ldloc.1
  IL_01A3: ldfld 0x04000068  // RuinaModStudio.StageReview.Scenario::Condition
  IL_01A8: brtrue.s IL_01BF
  IL_01AA: ldloc.1
  IL_01AB: ldc.i4.1
  IL_01AC: ldarg.0
  IL_01AD: ldflda 0x0400019D  // <Replay>d__22::<>8__1
  IL_01B2: ldarg.0
  IL_01B3: ldflda 0x0400019E  // <Replay>d__22::<>8__2
  IL_01B8: ldloca.s 2
  IL_01BA: call 0x060000BD  // RuinaModStudio.StageReview.Scenario::<Replay>g__Trigger|22_2
  IL_01BF: ldloc.3
  IL_01C0: callvirt 0x060000A1  // RuinaModStudio.StageReview.Turn::get_Cost
  IL_01C5: ldarg.0
  IL_01C6: ldflda 0x0400019D  // <Replay>d__22::<>8__1
  IL_01CB: ldfld 0x0400018A  // <>c__DisplayClass22_0::light
  IL_01D0: bgt.s IL_01F0
  IL_01D2: ldloc.3
  IL_01D3: callvirt 0x060000A3  // RuinaModStudio.StageReview.Turn::get_Use
  IL_01D8: ldarg.0
  IL_01D9: ldflda 0x0400019D  // <Replay>d__22::<>8__1
  IL_01DE: ldfld 0x0400018C  // <>c__DisplayClass22_0::hand
  IL_01E3: bgt.s IL_01F0
  IL_01E5: ldloc.3
  IL_01E6: callvirt 0x060000A3  // RuinaModStudio.StageReview.Turn::get_Use
  IL_01EB: ldc.i4.0
  IL_01EC: cgt
  IL_01EE: br.s IL_01F1
  IL_01F0: ldc.i4.0
  IL_01F1: stloc.s 4
  IL_01F3: ldloc.s 4
  IL_01F5: brfalse IL_02EA
  IL_01FA: ldarg.0
  IL_01FB: ldflda 0x0400019D  // <Replay>d__22::<>8__1
  IL_0200: ldarg.0
  IL_0201: ldflda 0x0400019D  // <Replay>d__22::<>8__1
  IL_0206: ldfld 0x0400018C  // <>c__DisplayClass22_0::hand
  IL_020B: ldloc.3
  IL_020C: callvirt 0x060000A3  // RuinaModStudio.StageReview.Turn::get_Use
  IL_0211: sub
  IL_0212: stfld 0x0400018C  // <>c__DisplayClass22_0::hand
  IL_0217: ldarg.0
  IL_0218: ldflda 0x0400019D  // <Replay>d__22::<>8__1
  IL_021D: ldarg.0
  IL_021E: ldflda 0x0400019D  // <Replay>d__22::<>8__1
  IL_0223: ldfld 0x0400018A  // <>c__DisplayClass22_0::light
  IL_0228: ldloc.3
  IL_0229: callvirt 0x060000A1  // RuinaModStudio.StageReview.Turn::get_Cost
  IL_022E: sub
  IL_022F: stfld 0x0400018A  // <>c__DisplayClass22_0::light
  IL_0234: ldloc.1
  IL_0235: ldfld 0x04000068  // RuinaModStudio.StageReview.Scenario::Condition
  IL_023A: ldc.i4.1
  IL_023B: bne.un.s IL_0257
  IL_023D: ldloc.1
  IL_023E: ldloc.3
  IL_023F: callvirt 0x060000A3  // RuinaModStudio.StageReview.Turn::get_Use
  IL_0244: ldarg.0
  IL_0245: ldflda 0x0400019D  // <Replay>d__22::<>8__1
  IL_024A: ldarg.0
  IL_024B: ldflda 0x0400019E  // <Replay>d__22::<>8__2
  IL_0250: ldloca.s 2
  IL_0252: call 0x060000BD  // RuinaModStudio.StageReview.Scenario::<Replay>g__Trigger|22_2
  IL_0257: ldloc.1
  IL_0258: ldfld 0x04000068  // RuinaModStudio.StageReview.Scenario::Condition
  IL_025D: ldc.i4.2
  IL_025E: bne.un.s IL_027A
  IL_0260: ldloc.1
  IL_0261: ldloc.3
  IL_0262: callvirt 0x060000AD  // RuinaModStudio.StageReview.Turn::get_Hits
  IL_0267: ldarg.0
  IL_0268: ldflda 0x0400019D  // <Replay>d__22::<>8__1
  IL_026D: ldarg.0
  IL_026E: ldflda 0x0400019E  // <Replay>d__22::<>8__2
  IL_0273: ldloca.s 2
  IL_0275: call 0x060000BD  // RuinaModStudio.StageReview.Scenario::<Replay>g__Trigger|22_2
  IL_027A: ldloc.1
  IL_027B: ldloc.3
  IL_027C: callvirt 0x060000A5  // RuinaModStudio.StageReview.Turn::get_Draw
  IL_0281: ldarg.0
  IL_0282: ldflda 0x0400019D  // <Replay>d__22::<>8__1
  IL_0287: ldloca.s 2
  IL_0289: call 0x060000BC  // RuinaModStudio.StageReview.Scenario::<Replay>g__DrawN|22_1
  IL_028E: ldloc.1
  IL_028F: ldloc.3
  IL_0290: callvirt 0x060000A7  // RuinaModStudio.StageReview.Turn::get_Light
  IL_0295: ldarg.0
  IL_0296: ldflda 0x0400019D  // <Replay>d__22::<>8__1
  IL_029B: ldloca.s 2
  IL_029D: call 0x060000BB  // RuinaModStudio.StageReview.Scenario::<Replay>g__Energy|22_0
  IL_02A2: ldarg.0
  IL_02A3: ldflda 0x0400019D  // <Replay>d__22::<>8__1
  IL_02A8: ldarg.0
  IL_02A9: ldflda 0x0400019D  // <Replay>d__22::<>8__1
  IL_02AE: ldfld 0x04000191  // <>c__DisplayClass22_0::mark
  IL_02B3: ldloc.3
  IL_02B4: callvirt 0x060000AB  // RuinaModStudio.StageReview.Turn::get_Mark
  IL_02B9: add
  IL_02BA: ldc.i4.0
  IL_02BB: ldloc.1
  IL_02BC: ldfld 0x0400005F  // RuinaModStudio.StageReview.Scenario::MaxMark
  IL_02C1: call 0x0A0000CB  // System.Math::Clamp
  IL_02C6: stfld 0x04000191  // <>c__DisplayClass22_0::mark
  IL_02CB: ldarg.0
  IL_02CC: ldflda 0x0400019D  // <Replay>d__22::<>8__1
  IL_02D1: ldarg.0
  IL_02D2: ldflda 0x0400019D  // <Replay>d__22::<>8__1
  IL_02D7: ldfld 0x0400018E  // <>c__DisplayClass22_0::discard
  IL_02DC: ldloc.3
  IL_02DD: callvirt 0x060000A3  // RuinaModStudio.StageReview.Turn::get_Use
  IL_02E2: add
  IL_02E3: stfld 0x0400018E  // <>c__DisplayClass22_0::discard
  IL_02E8: br.s IL_0323
  IL_02EA: ldloc.2
  IL_02EB: ldfld 0x04000194  // <>c__DisplayClass22_2::note
  IL_02F0: ldloc.3
  IL_02F1: callvirt 0x060000A3  // RuinaModStudio.StageReview.Turn::get_Use
  IL_02F6: brfalse.s IL_0319
  IL_02F8: ldloc.3
  IL_02F9: callvirt 0x060000A1  // RuinaModStudio.StageReview.Turn::get_Cost
  IL_02FE: ldarg.0
  IL_02FF: ldflda 0x0400019D  // <Replay>d__22::<>8__1
  IL_0304: ldfld 0x0400018A  // <>c__DisplayClass22_0::light
  IL_0309: bgt.s IL_0312
  IL_030B: ldstr 0x70004526  // "手牌不足，跳过整组"
  IL_0310: br.s IL_031E
  IL_0312: ldstr 0x7000453A  // "光芒不足，跳过整组"
  IL_0317: br.s IL_031E
  IL_0319: ldstr 0x7000454E  // "待机"
  IL_031E: callvirt 0x0A0000CF  // ::Add
  IL_0323: ldarg.0
  IL_0324: ldflda 0x0400019D  // <Replay>d__22::<>8__1
  IL_0329: ldc.i4.0
  IL_032A: ldarg.0
  IL_032B: ldflda 0x0400019D  // <Replay>d__22::<>8__1
  IL_0330: ldfld 0x0400018F  // <>c__DisplayClass22_0::hp
  IL_0335: ldloc.3
  IL_0336: callvirt 0x060000A9  // RuinaModStudio.StageReview.Turn::get_Damage
  IL_033B: sub
  IL_033C: call 0x0A0000C1  // System.Math::Max
  IL_0341: stfld 0x0400018F  // <>c__DisplayClass22_0::hp
  IL_0346: ldarg.0
  IL_0347: ldflda 0x0400019D  // <Replay>d__22::<>8__1
  IL_034C: ldfld 0x0400018F  // <>c__DisplayClass22_0::hp
  IL_0351: ldc.i4.0
  IL_0352: ble.s IL_0372
  IL_0354: ldloc.1
  IL_0355: ldfld 0x04000068  // RuinaModStudio.StageReview.Scenario::Condition
  IL_035A: ldc.i4.3
  IL_035B: bne.un.s IL_0372
  IL_035D: ldloc.1
  IL_035E: ldc.i4.1
  IL_035F: ldarg.0
  IL_0360: ldflda 0x0400019D  // <Replay>d__22::<>8__1
  IL_0365: ldarg.0
  IL_0366: ldflda 0x0400019E  // <Replay>d__22::<>8__2
  IL_036B: ldloca.s 2
  IL_036D: call 0x060000BD  // RuinaModStudio.StageReview.Scenario::<Replay>g__Trigger|22_2
  IL_0372: ldloc.2
  IL_0373: ldfld 0x04000195  // <>c__DisplayClass22_2::lost
  IL_0378: ldc.i4.0
  IL_0379: ble.s IL_039C
  IL_037B: ldloc.2
  IL_037C: ldfld 0x04000194  // <>c__DisplayClass22_2::note
  IL_0381: ldstr 0x70004554  // "未抽到 "
  IL_0386: ldloca.s 2
  IL_0388: ldflda 0x04000195  // <>c__DisplayClass22_2::lost
  IL_038D: call 0x0A00018F  // System.Int32::ToString
  IL_0392: call 0x0A000088  // System.String::Concat
  IL_0397: callvirt 0x0A0000CF  // ::Add
  IL_039C: ldarg.0
  IL_039D: ldarg.0
  IL_039E: ldfld 0x0400019F  // <Replay>d__22::<history>5__2
  IL_03A3: ldloc.2
  IL_03A4: ldfld 0x04000196  // <>c__DisplayClass22_2::newCards
  IL_03A9: add
  IL_03AA: stfld 0x0400019F  // <Replay>d__22::<history>5__2
  IL_03AF: ldarg.0
  IL_03B0: ldloca.s 5
  IL_03B2: ldc.i4.s 88
  IL_03B4: ldc.i4.s 19
  IL_03B6: call 0x0A00007C  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::.ctor
  IL_03BB: ldloca.s 5
  IL_03BD: ldstr 0x7000207A  // "第 "
  IL_03C2: call 0x0A00007D  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_03C7: ldloca.s 5
  IL_03C9: ldarg.0
  IL_03CA: ldflda 0x0400019E  // <Replay>d__22::<>8__2
  IL_03CF: ldfld 0x04000192  // <>c__DisplayClass22_1::i
  IL_03D4: call 0x2B000017  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_03D9: ldloca.s 5
  IL_03DB: ldstr 0x7000455E  // " 幕    "
  IL_03E0: call 0x0A00007D  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_03E5: ldloca.s 5
  IL_03E7: ldloc.s 4
  IL_03E9: brtrue.s IL_03F2
  IL_03EB: ldstr 0x7000456C  // "未出牌"
  IL_03F0: br.s IL_0441
  IL_03F2: ldloca.s 6
  IL_03F4: ldc.i4.s 11
  IL_03F6: ldc.i4.2
  IL_03F7: call 0x0A00007C  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::.ctor
  IL_03FC: ldloca.s 6
  IL_03FE: ldstr 0x70004574  // "用 "
  IL_0403: call 0x0A00007D  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_0408: ldloca.s 6
  IL_040A: ldloc.3
  IL_040B: callvirt 0x060000A3  // RuinaModStudio.StageReview.Turn::get_Use
  IL_0410: call 0x2B000017  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_0415: ldloca.s 6
  IL_0417: ldstr 0x7000457A  // " 张 / 耗 "
  IL_041C: call 0x0A00007D  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_0421: ldloca.s 6
  IL_0423: ldloc.3
  IL_0424: callvirt 0x060000A1  // RuinaModStudio.StageReview.Turn::get_Cost
  IL_0429: call 0x2B000017  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_042E: ldloca.s 6
  IL_0430: ldstr 0x7000458A  // " 光"
  IL_0435: call 0x0A00007D  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_043A: ldloca.s 6
  IL_043C: call 0x0A000080  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::ToStringAndClear
  IL_0441: call 0x0A00007E  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_0446: ldloca.s 5
  IL_0448: ldstr 0x70004590  // "    ·    触发 "
  IL_044D: call 0x0A00007D  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_0452: ldloca.s 5
  IL_0454: ldloc.2
  IL_0455: ldfld 0x04000197  // <>c__DisplayClass22_2::count
  IL_045A: call 0x2B000017  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_045F: ldloca.s 5
  IL_0461: ldstr 0x700045AA  // " 次，累计 "
  IL_0466: call 0x0A00007D  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_046B: ldloca.s 5
  IL_046D: ldarg.0
  IL_046E: ldflda 0x0400019D  // <Replay>d__22::<>8__1
  IL_0473: ldfld 0x04000190  // <>c__DisplayClass22_0::total
  IL_0478: call 0x2B000017  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_047D: ldloca.s 5
  IL_047F: ldstr 0x700045B8  // "\n体力 "
  IL_0484: call 0x0A00007D  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_0489: ldloca.s 5
  IL_048B: ldarg.0
  IL_048C: ldflda 0x0400019D  // <Replay>d__22::<>8__1
  IL_0491: ldfld 0x0400018F  // <>c__DisplayClass22_0::hp
  IL_0496: call 0x2B000017  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_049B: ldloca.s 5
  IL_049D: ldstr 0x7000056D  // "/"
  IL_04A2: call 0x0A00007D  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_04A7: ldloca.s 5
  IL_04A9: ldloc.1
  IL_04AA: ldfld 0x0400005D  // RuinaModStudio.StageReview.Scenario::MaxHP
  IL_04AF: call 0x2B000017  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_04B4: ldloca.s 5
  IL_04B6: ldstr 0x700045C2  // "    光芒 "
  IL_04BB: call 0x0A00007D  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_04C0: ldloca.s 5
  IL_04C2: ldarg.0
  IL_04C3: ldflda 0x0400019D  // <Replay>d__22::<>8__1
  IL_04C8: ldfld 0x0400018A  // <>c__DisplayClass22_0::light
  IL_04CD: call 0x2B000017  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_04D2: ldloca.s 5
  IL_04D4: ldstr 0x7000056D  // "/"
  IL_04D9: call 0x0A00007D  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_04DE: ldloca.s 5
  IL_04E0: ldloc.1
  IL_04E1: ldfld 0x04000058  // RuinaModStudio.StageReview.Scenario::MaxLight
  IL_04E6: call 0x2B000017  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_04EB: ldloca.s 5
  IL_04ED: ldstr 0x700045D2  // "（回 "
  IL_04F2: call 0x0A00007D  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_04F7: ldloca.s 5
  IL_04F9: ldloc.2
  IL_04FA: ldfld 0x04000193  // <>c__DisplayClass22_2::energy
  IL_04FF: call 0x2B000017  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_0504: ldloca.s 5
  IL_0506: ldstr 0x700045DA  // "）    手牌 "
  IL_050B: call 0x0A00007D  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_0510: ldloca.s 5
  IL_0512: ldarg.0
  IL_0513: ldflda 0x0400019D  // <Replay>d__22::<>8__1
  IL_0518: ldfld 0x0400018C  // <>c__DisplayClass22_0::hand
  IL_051D: call 0x2B000017  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_0522: ldloca.s 5
  IL_0524: ldstr 0x7000056D  // "/"
  IL_0529: call 0x0A00007D  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_052E: ldloca.s 5
  IL_0530: ldloc.1
  IL_0531: ldfld 0x0400005A  // RuinaModStudio.StageReview.Scenario::MaxHand
  IL_0536: call 0x2B000017  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_053B: ldloca.s 5
  IL_053D: ldstr 0x700045EC  // "\n抽 "
  IL_0542: call 0x0A00007D  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_0547: ldloca.s 5
  IL_0549: ldloc.2
  IL_054A: ldfld 0x04000196  // <>c__DisplayClass22_2::newCards
  IL_054F: call 0x2B000017  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_0554: ldloca.s 5
  IL_0556: ldstr 0x700045F4  // "（共 "
  IL_055B: call 0x0A00007D  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_0560: ldloca.s 5
  IL_0562: ldarg.0
  IL_0563: ldfld 0x0400019F  // <Replay>d__22::<history>5__2
  IL_0568: call 0x2B000017  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_056D: ldloca.s 5
  IL_056F: ldstr 0x700045FC  // "）    牌库 "
  IL_0574: call 0x0A00007D  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_0579: ldloca.s 5
  IL_057B: ldarg.0
  IL_057C: ldflda 0x0400019D  // <Replay>d__22::<>8__1
  IL_0581: ldfld 0x0400018D  // <>c__DisplayClass22_0::pile
  IL_0586: call 0x2B000017  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_058B: ldloca.s 5
  IL_058D: ldstr 0x7000460E  // "    弃牌 "
  IL_0592: call 0x0A00007D  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_0597: ldloca.s 5
  IL_0599: ldarg.0
  IL_059A: ldflda 0x0400019D  // <Replay>d__22::<>8__1
  IL_059F: ldfld 0x0400018E  // <>c__DisplayClass22_0::discard
  IL_05A4: call 0x2B000017  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_05A9: ldloca.s 5
  IL_05AB: ldstr 0x700006E5  // "    "
  IL_05B0: call 0x0A00007D  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_05B5: ldloca.s 5
  IL_05B7: ldloc.1
  IL_05B8: ldfld 0x0400006B  // RuinaModStudio.StageReview.Scenario::Status
  IL_05BD: call 0x0A00007E  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_05C2: ldloca.s 5
  IL_05C4: ldstr 0x700018F0  // " "
  IL_05C9: call 0x0A00007D  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_05CE: ldloca.s 5
  IL_05D0: ldarg.0
  IL_05D1: ldflda 0x0400019D  // <Replay>d__22::<>8__1
  IL_05D6: ldfld 0x04000191  // <>c__DisplayClass22_0::mark
  IL_05DB: call 0x2B000017  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_05E0: ldloca.s 5
  IL_05E2: ldstr 0x7000056D  // "/"
  IL_05E7: call 0x0A00007D  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_05EC: ldloca.s 5
  IL_05EE: ldloc.1
  IL_05EF: ldfld 0x0400005F  // RuinaModStudio.StageReview.Scenario::MaxMark
  IL_05F4: call 0x2B000017  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_05F9: ldloca.s 5
  IL_05FB: ldstr 0x7000461E  // "    本幕力量 "
  IL_0600: call 0x0A00007D  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_0605: ldloca.s 5
  IL_0607: ldloc.2
  IL_0608: ldfld 0x04000198  // <>c__DisplayClass22_2::power
  IL_060D: ldstr 0x700042F5  // "+0;-0;0"
  IL_0612: call 0x2B000088  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_0617: ldloca.s 5
  IL_0619: ldstr 0x70001C60  // "\n"
  IL_061E: call 0x0A00007D  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_0623: ldloca.s 5
  IL_0625: call 0x0A000080  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::ToStringAndClear
  IL_062A: ldloc.2
  IL_062B: ldfld 0x04000194  // <>c__DisplayClass22_2::note
  IL_0630: callvirt 0x0A000120  // ::get_Count
  IL_0635: brfalse.s IL_0649
  IL_0637: ldstr 0x70000869  // "  ·  "
  IL_063C: ldloc.2
  IL_063D: ldfld 0x04000194  // <>c__DisplayClass22_2::note
  IL_0642: call 0x0A00007A  // System.String::Join
  IL_0647: br.s IL_064E
  IL_0649: ldstr 0x70004632  // "按条件完成"
  IL_064E: call 0x0A000088  // System.String::Concat
  IL_0653: stfld 0x0400019A  // <Replay>d__22::<>2__current
  IL_0658: ldarg.0
  IL_0659: ldc.i4.1
  IL_065A: stfld 0x04000199  // <Replay>d__22::<>1__state
  IL_065F: ldc.i4.1
  IL_0660: ret
  IL_0661: ldarg.0
  IL_0662: ldc.i4.m1
  IL_0663: stfld 0x04000199  // <Replay>d__22::<>1__state
  IL_0668: ldarg.0
  IL_0669: ldflda 0x0400019D  // <Replay>d__22::<>8__1
  IL_066E: ldfld 0x0400018F  // <>c__DisplayClass22_0::hp
  IL_0673: brtrue.s IL_0677
  IL_0675: ldc.i4.0
  IL_0676: ret
  IL_0677: ldarg.0
  IL_0678: ldflda 0x0400019E  // <Replay>d__22::<>8__2
  IL_067D: ldfld 0x04000192  // <>c__DisplayClass22_1::i
  IL_0682: stloc.s 7
  IL_0684: ldarg.0
  IL_0685: ldflda 0x0400019E  // <Replay>d__22::<>8__2
  IL_068A: ldloc.s 7
  IL_068C: ldc.i4.1
  IL_068D: add
  IL_068E: stfld 0x04000192  // <>c__DisplayClass22_1::i
  IL_0693: ldarg.0
  IL_0694: ldflda 0x0400019E  // <Replay>d__22::<>8__2
  IL_0699: ldfld 0x04000192  // <>c__DisplayClass22_1::i
  IL_069E: ldloc.1
  IL_069F: ldfld 0x0400006C  // RuinaModStudio.StageReview.Scenario::Turns
  IL_06A4: ldlen
  IL_06A5: conv.i4
  IL_06A6: ble IL_0123
  IL_06AB: ldc.i4.0
  IL_06AC: ret
.end

.method 0x060001DC <Replay>d__22::System.Collections.Generic.IEnumerator<System.String>.get_Current
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x0400019A  // <Replay>d__22::<>2__current
  IL_0006: ret
.end

.method 0x060001DD <Replay>d__22::System.Collections.IEnumerator.Reset
.header 0x2 8 0x0
  IL_0000: newobj 0x0A000274  // System.NotSupportedException::.ctor
  IL_0005: throw
.end

.method 0x060001DE <Replay>d__22::System.Collections.IEnumerator.get_Current
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x0400019A  // <Replay>d__22::<>2__current
  IL_0006: ret
.end

.method 0x060001DF <Replay>d__22::System.Collections.Generic.IEnumerable<System.String>.GetEnumerator
.header 0x3013 2 0x1100005c
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04000199  // <Replay>d__22::<>1__state
  IL_0006: ldc.i4.s -2
  IL_0008: bne.un.s IL_0022
  IL_000A: ldarg.0
  IL_000B: ldfld 0x0400019B  // <Replay>d__22::<>l__initialThreadId
  IL_0010: call 0x0A000273  // System.Environment::get_CurrentManagedThreadId
  IL_0015: bne.un.s IL_0022
  IL_0017: ldarg.0
  IL_0018: ldc.i4.0
  IL_0019: stfld 0x04000199  // <Replay>d__22::<>1__state
  IL_001E: ldarg.0
  IL_001F: stloc.0
  IL_0020: br.s IL_0035
  IL_0022: ldc.i4.0
  IL_0023: newobj 0x060001D9  // <Replay>d__22::.ctor
  IL_0028: stloc.0
  IL_0029: ldloc.0
  IL_002A: ldarg.0
  IL_002B: ldfld 0x0400019C  // <Replay>d__22::<>4__this
  IL_0030: stfld 0x0400019C  // <Replay>d__22::<>4__this
  IL_0035: ldloc.0
  IL_0036: ret
.end

.method 0x060001E0 <Replay>d__22::System.Collections.IEnumerable.GetEnumerator
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x060001DF  // <Replay>d__22::System.Collections.Generic.IEnumerable<System.String>.GetEnumerator
  IL_0006: ret
.end
