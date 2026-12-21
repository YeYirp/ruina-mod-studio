
.method 0x06000097 RuinaModStudio.StageReview.ActionPlan::Code
.header 0x301b 5 0x11000037
  IL_0000: ldstr 0x70002034  // "using System.Collections.Generic;\n"
  IL_0005: newobj 0x0A0001C5  // System.Text.StringBuilder::.ctor
  IL_000A: stloc.0
  IL_000B: ldarg.0
  IL_000C: ldfld 0x04000048  // RuinaModStudio.StageReview.ActionPlan::Items
  IL_0011: ldsfld 0x04000184  // <>c::<>9__7_0
  IL_0016: dup
  IL_0017: brtrue.s IL_0030
  IL_0019: pop
  IL_001A: ldsfld 0x04000183  // <>c::<>9
  IL_001F: ldftn 0x060001D3  // <>c::<Code>b__7_0
  IL_0025: newobj 0x0A0001F7  // ::.ctor
  IL_002A: dup
  IL_002B: stsfld 0x04000184  // <>c::<>9__7_0
  IL_0030: call 0x2B000050  // System.Linq.Enumerable::GroupBy
  IL_0035: callvirt 0x0A0001F8  // ::GetEnumerator
  IL_003A: stloc.1
  IL_003B: br IL_03B8
  IL_0040: ldloc.1
  IL_0041: callvirt 0x0A0001F9  // ::get_Current
  IL_0046: stloc.2
  IL_0047: ldloc.2
  IL_0048: ldsfld 0x04000185  // <>c::<>9__7_1
  IL_004D: dup
  IL_004E: brtrue.s IL_0067
  IL_0050: pop
  IL_0051: ldsfld 0x04000183  // <>c::<>9
  IL_0056: ldftn 0x060001D4  // <>c::<Code>b__7_1
  IL_005C: newobj 0x0A0001FA  // ::.ctor
  IL_0061: dup
  IL_0062: stsfld 0x04000185  // <>c::<>9__7_1
  IL_0067: call 0x2B000051  // System.Linq.Enumerable::Count
  IL_006C: ldc.i4.1
  IL_006D: beq.s IL_00AB
  IL_006F: ldc.i4.s 15
  IL_0071: ldc.i4.1
  IL_0072: newobj 0x0A00007C  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::.ctor
  IL_0077: stloc.s 4
  IL_0079: ldloca.s 4
  IL_007B: ldstr 0x7000207A  // "第 "
  IL_0080: call 0x0A00007D  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_0085: ldloca.s 4
  IL_0087: ldloc.2
  IL_0088: callvirt 0x0A0001FB  // ::get_Key
  IL_008D: call 0x2B000017  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_0092: ldloca.s 4
  IL_0094: ldstr 0x70002080  // " 骰需要恰好一个命中时机。"
  IL_0099: call 0x0A00007D  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_009E: ldloca.s 4
  IL_00A0: call 0x0A000080  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::ToStringAndClear
  IL_00A5: newobj 0x0A000137  // System.Exception::.ctor
  IL_00AA: throw
  IL_00AB: ldloc.0
  IL_00AC: ldc.i4.5
  IL_00AD: newarr 0x0100006A  // System.String
  IL_00B2: dup
  IL_00B3: ldc.i4.0
  IL_00B4: ldstr 0x7000209C  // "public sealed class BehaviourAction_"
  IL_00B9: stelem.ref
  IL_00BA: dup
  IL_00BB: ldc.i4.1
  IL_00BC: ldarg.0
  IL_00BD: ldfld 0x04000045  // RuinaModStudio.StageReview.ActionPlan::Name
  IL_00C2: stelem.ref
  IL_00C3: dup
  IL_00C4: ldc.i4.2
  IL_00C5: ldstr 0x700020E6  // "_D"
  IL_00CA: stelem.ref
  IL_00CB: dup
  IL_00CC: ldc.i4.3
  IL_00CD: ldloc.2
  IL_00CE: callvirt 0x0A0001FB  // ::get_Key
  IL_00D3: stloc.s 5
  IL_00D5: ldloca.s 5
  IL_00D7: call 0x0A00018F  // System.Int32::ToString
  IL_00DC: stelem.ref
  IL_00DD: dup
  IL_00DE: ldc.i4.4
  IL_00DF: ldstr 0x700020EC  // " : BehaviourActionBase {"
  IL_00E4: stelem.ref
  IL_00E5: call 0x0A00016A  // System.String::Concat
  IL_00EA: callvirt 0x0A0001E5  // System.Text.StringBuilder::AppendLine
  IL_00EF: pop
  IL_00F0: ldloc.0
  IL_00F1: ldstr 0x7000211E  // " public override List<RencounterManager.MovingAction> GetMovingAction(ref RencounterManager.ActionAfterBehaviour self,ref RencounterManager.ActionAfterBehaviour other) {"
  IL_00F6: callvirt 0x0A0001E5  // System.Text.StringBuilder::AppendLine
  IL_00FB: pop
  IL_00FC: ldloc.0
  IL_00FD: ldstr 0x70002273  // "  if(self.result!=Result.Win) return base.GetMovingAction(ref self,ref other);\n  var seq=new List<RencounterManager.MovingAction>();\n  other.infoList=new List<RencounterManager.MovingAction>();"
  IL_0102: callvirt 0x0A0001E5  // System.Text.StringBuilder::AppendLine
  IL_0107: pop
  IL_0108: ldc.i4.0
  IL_0109: stloc.3
  IL_010A: ldloc.2
  IL_010B: callvirt 0x0A0001FC  // ::GetEnumerator
  IL_0110: stloc.s 6
  IL_0112: br IL_0392
  IL_0117: ldloca.s 7
  IL_0119: ldloc.s 6
  IL_011B: callvirt 0x0A0001FD  // ::get_Current
  IL_0120: stfld 0x04000186  // <>c__DisplayClass7_0::b
  IL_0125: ldloc.0
  IL_0126: stloc.s 8
  IL_0128: ldloc.s 8
  IL_012A: ldc.i4.s 74
  IL_012C: ldc.i4.4
  IL_012D: ldloc.s 8
  IL_012F: newobj 0x0A0001DF  // AppendInterpolatedStringHandler::.ctor
  IL_0134: stloc.s 9
  IL_0136: ldloca.s 9
  IL_0138: ldstr 0x700023F8  // "  var a"
  IL_013D: call 0x0A0001E0  // AppendInterpolatedStringHandler::AppendLiteral
  IL_0142: ldloca.s 9
  IL_0144: ldloc.3
  IL_0145: call 0x2B00004F  // AppendInterpolatedStringHandler::AppendFormatted
  IL_014A: ldloca.s 9
  IL_014C: ldstr 0x70002408  // "=new RencounterManager.MovingAction(ActionDetail."
  IL_0151: call 0x0A0001E0  // AppendInterpolatedStringHandler::AppendLiteral
  IL_0156: ldloca.s 9
  IL_0158: ldsfld 0x04000049  // RuinaModStudio.StageReview.ActionPlan::Poses
  IL_015D: ldloc.s 7
  IL_015F: ldfld 0x04000186  // <>c__DisplayClass7_0::b
  IL_0164: callvirt 0x06000077  // RuinaModStudio.StageReview.Beat::get_Pose
  IL_0169: ldelem.ref
  IL_016A: call 0x0A0001E1  // AppendInterpolatedStringHandler::AppendFormatted
  IL_016F: ldloca.s 9
  IL_0171: ldstr 0x7000246C  // ",CharMoveState."
  IL_0176: call 0x0A0001E0  // AppendInterpolatedStringHandler::AppendLiteral
  IL_017B: ldloca.s 9
  IL_017D: ldsfld 0x0400004A  // RuinaModStudio.StageReview.ActionPlan::Moves
  IL_0182: ldloc.s 7
  IL_0184: ldfld 0x04000186  // <>c__DisplayClass7_0::b
  IL_0189: callvirt 0x06000079  // RuinaModStudio.StageReview.Beat::get_Move
  IL_018E: ldelem.ref
  IL_018F: call 0x0A0001E1  // AppendInterpolatedStringHandler::AppendFormatted
  IL_0194: ldloca.s 9
  IL_0196: ldstr 0x7000248C  // ","
  IL_019B: call 0x0A0001E0  // AppendInterpolatedStringHandler::AppendLiteral
  IL_01A0: ldloca.s 9
  IL_01A2: ldloc.s 7
  IL_01A4: ldfld 0x04000186  // <>c__DisplayClass7_0::b
  IL_01A9: callvirt 0x0600007B  // RuinaModStudio.StageReview.Beat::get_Distance
  IL_01AE: ldloca.s 7
  IL_01B0: call 0x0600009A  // RuinaModStudio.StageReview.ActionPlan::<Code>g__Params|7_2
  IL_01B5: call 0x0A0001E1  // AppendInterpolatedStringHandler::AppendFormatted
  IL_01BA: ldloca.s 9
  IL_01BC: ldstr 0x70002490  // ");"
  IL_01C1: call 0x0A0001E0  // AppendInterpolatedStringHandler::AppendLiteral
  IL_01C6: ldloca.s 9
  IL_01C8: callvirt 0x0A0001E3  // System.Text.StringBuilder::AppendLine
  IL_01CD: pop
  IL_01CE: ldloc.0
  IL_01CF: stloc.s 8
  IL_01D1: ldloc.s 8
  IL_01D3: ldc.i4.s 78
  IL_01D5: ldc.i4.3
  IL_01D6: ldloc.s 8
  IL_01D8: newobj 0x0A0001DF  // AppendInterpolatedStringHandler::.ctor
  IL_01DD: stloc.s 9
  IL_01DF: ldloca.s 9
  IL_01E1: ldstr 0x70002496  // "  var o"
  IL_01E6: call 0x0A0001E0  // AppendInterpolatedStringHandler::AppendLiteral
  IL_01EB: ldloca.s 9
  IL_01ED: ldloc.3
  IL_01EE: call 0x2B00004F  // AppendInterpolatedStringHandler::AppendFormatted
  IL_01F3: ldloca.s 9
  IL_01F5: ldstr 0x70002408  // "=new RencounterManager.MovingAction(ActionDetail."
  IL_01FA: call 0x0A0001E0  // AppendInterpolatedStringHandler::AppendLiteral
  IL_01FF: ldloca.s 9
  IL_0201: ldsfld 0x04000049  // RuinaModStudio.StageReview.ActionPlan::Poses
  IL_0206: ldloc.s 7
  IL_0208: ldfld 0x04000186  // <>c__DisplayClass7_0::b
  IL_020D: callvirt 0x06000083  // RuinaModStudio.StageReview.Beat::get_Other
  IL_0212: ldelem.ref
  IL_0213: call 0x0A0001E1  // AppendInterpolatedStringHandler::AppendFormatted
  IL_0218: ldloca.s 9
  IL_021A: ldstr 0x700024A6  // ",CharMoveState.Stop,"
  IL_021F: call 0x0A0001E0  // AppendInterpolatedStringHandler::AppendLiteral
  IL_0224: ldloca.s 9
  IL_0226: ldc.r8 0x0.0p+0
  IL_022F: ldloca.s 7
  IL_0231: call 0x0600009A  // RuinaModStudio.StageReview.ActionPlan::<Code>g__Params|7_2
  IL_0236: call 0x0A0001E1  // AppendInterpolatedStringHandler::AppendFormatted
  IL_023B: ldloca.s 9
  IL_023D: ldstr 0x70002490  // ");"
  IL_0242: call 0x0A0001E0  // AppendInterpolatedStringHandler::AppendLiteral
  IL_0247: ldloca.s 9
  IL_0249: callvirt 0x0A0001E3  // System.Text.StringBuilder::AppendLine
  IL_024E: pop
  IL_024F: ldloc.s 7
  IL_0251: ldfld 0x04000186  // <>c__DisplayClass7_0::b
  IL_0256: callvirt 0x06000081  // RuinaModStudio.StageReview.Beat::get_Hit
  IL_025B: brfalse IL_0341
  IL_0260: ldloc.0
  IL_0261: stloc.s 8
  IL_0263: ldloc.s 8
  IL_0265: ldc.i4.s 67
  IL_0267: ldc.i4.3
  IL_0268: ldloc.s 8
  IL_026A: newobj 0x0A0001DF  // AppendInterpolatedStringHandler::.ctor
  IL_026F: stloc.s 9
  IL_0271: ldloca.s 9
  IL_0273: ldstr 0x700024D0  // "  a"
  IL_0278: call 0x0A0001E0  // AppendInterpolatedStringHandler::AppendLiteral
  IL_027D: ldloca.s 9
  IL_027F: ldloc.3
  IL_0280: call 0x2B00004F  // AppendInterpolatedStringHandler::AppendFormatted
  IL_0285: ldloca.s 9
  IL_0287: ldstr 0x700024D8  // ".SetEffectTiming(EffectTiming."
  IL_028C: call 0x0A0001E0  // AppendInterpolatedStringHandler::AppendLiteral
  IL_0291: ldloca.s 9
  IL_0293: ldsfld 0x0400004B  // RuinaModStudio.StageReview.ActionPlan::Times
  IL_0298: ldloc.s 7
  IL_029A: ldfld 0x04000186  // <>c__DisplayClass7_0::b
  IL_029F: callvirt 0x06000081  // RuinaModStudio.StageReview.Beat::get_Hit
  IL_02A4: ldelem.ref
  IL_02A5: call 0x0A0001E1  // AppendInterpolatedStringHandler::AppendFormatted
  IL_02AA: ldloca.s 9
  IL_02AC: ldstr 0x70002516  // ",EffectTiming."
  IL_02B1: call 0x0A0001E0  // AppendInterpolatedStringHandler::AppendLiteral
  IL_02B6: ldloca.s 9
  IL_02B8: ldsfld 0x0400004B  // RuinaModStudio.StageReview.ActionPlan::Times
  IL_02BD: ldloc.s 7
  IL_02BF: ldfld 0x04000186  // <>c__DisplayClass7_0::b
  IL_02C4: callvirt 0x06000081  // RuinaModStudio.StageReview.Beat::get_Hit
  IL_02C9: ldelem.ref
  IL_02CA: call 0x0A0001E1  // AppendInterpolatedStringHandler::AppendFormatted
  IL_02CF: ldloca.s 9
  IL_02D1: ldstr 0x70002534  // ",EffectTiming.NONE);"
  IL_02D6: call 0x0A0001E0  // AppendInterpolatedStringHandler::AppendLiteral
  IL_02DB: ldloca.s 9
  IL_02DD: callvirt 0x0A0001E3  // System.Text.StringBuilder::AppendLine
  IL_02E2: pop
  IL_02E3: ldloc.0
  IL_02E4: stloc.s 8
  IL_02E6: ldloc.s 8
  IL_02E8: ldc.i4.s 71
  IL_02EA: ldc.i4.2
  IL_02EB: ldloc.s 8
  IL_02ED: newobj 0x0A0001DF  // AppendInterpolatedStringHandler::.ctor
  IL_02F2: stloc.s 9
  IL_02F4: ldloca.s 9
  IL_02F6: ldstr 0x7000255E  // "  o"
  IL_02FB: call 0x0A0001E0  // AppendInterpolatedStringHandler::AppendLiteral
  IL_0300: ldloca.s 9
  IL_0302: ldloc.3
  IL_0303: call 0x2B00004F  // AppendInterpolatedStringHandler::AppendFormatted
  IL_0308: ldloca.s 9
  IL_030A: ldstr 0x70002566  // ".SetEffectTiming(EffectTiming.NONE,EffectTiming.NONE,EffectTiming."
  IL_030F: call 0x0A0001E0  // AppendInterpolatedStringHandler::AppendLiteral
  IL_0314: ldloca.s 9
  IL_0316: ldsfld 0x0400004B  // RuinaModStudio.StageReview.ActionPlan::Times
  IL_031B: ldloc.s 7
  IL_031D: ldfld 0x04000186  // <>c__DisplayClass7_0::b
  IL_0322: callvirt 0x06000081  // RuinaModStudio.StageReview.Beat::get_Hit
  IL_0327: ldelem.ref
  IL_0328: call 0x0A0001E1  // AppendInterpolatedStringHandler::AppendFormatted
  IL_032D: ldloca.s 9
  IL_032F: ldstr 0x70002490  // ");"
  IL_0334: call 0x0A0001E0  // AppendInterpolatedStringHandler::AppendLiteral
  IL_0339: ldloca.s 9
  IL_033B: callvirt 0x0A0001E3  // System.Text.StringBuilder::AppendLine
  IL_0340: pop
  IL_0341: ldloc.0
  IL_0342: stloc.s 8
  IL_0344: ldloc.s 8
  IL_0346: ldc.i4.s 36
  IL_0348: ldc.i4.2
  IL_0349: ldloc.s 8
  IL_034B: newobj 0x0A0001DF  // AppendInterpolatedStringHandler::.ctor
  IL_0350: stloc.s 9
  IL_0352: ldloca.s 9
  IL_0354: ldstr 0x700025ED  // "  seq.Add(a"
  IL_0359: call 0x0A0001E0  // AppendInterpolatedStringHandler::AppendLiteral
  IL_035E: ldloca.s 9
  IL_0360: ldloc.3
  IL_0361: call 0x2B00004F  // AppendInterpolatedStringHandler::AppendFormatted
  IL_0366: ldloca.s 9
  IL_0368: ldstr 0x70002605  // "); other.infoList.Add(o"
  IL_036D: call 0x0A0001E0  // AppendInterpolatedStringHandler::AppendLiteral
  IL_0372: ldloca.s 9
  IL_0374: ldloc.3
  IL_0375: call 0x2B00004F  // AppendInterpolatedStringHandler::AppendFormatted
  IL_037A: ldloca.s 9
  IL_037C: ldstr 0x70002490  // ");"
  IL_0381: call 0x0A0001E0  // AppendInterpolatedStringHandler::AppendLiteral
  IL_0386: ldloca.s 9
  IL_0388: callvirt 0x0A0001E3  // System.Text.StringBuilder::AppendLine
  IL_038D: pop
  IL_038E: ldloc.3
  IL_038F: ldc.i4.1
  IL_0390: add
  IL_0391: stloc.3
  IL_0392: ldloc.s 6
  IL_0394: callvirt 0x0A000012  // System.Collections.IEnumerator::MoveNext
  IL_0399: brtrue IL_0117
  IL_039E: leave.s IL_03AC
  IL_03A0: ldloc.s 6
  IL_03A2: brfalse.s IL_03AB
  IL_03A4: ldloc.s 6
  IL_03A6: callvirt 0x0A000011  // System.IDisposable::Dispose
  IL_03AB: endfinally
  IL_03AC: ldloc.0
  IL_03AD: ldstr 0x70002635  // "  return seq;\n }\n}"
  IL_03B2: callvirt 0x0A0001E5  // System.Text.StringBuilder::AppendLine
  IL_03B7: pop
  IL_03B8: ldloc.1
  IL_03B9: callvirt 0x0A000012  // System.Collections.IEnumerator::MoveNext
  IL_03BE: brtrue IL_0040
  IL_03C3: leave.s IL_03CF
  IL_03C5: ldloc.1
  IL_03C6: brfalse.s IL_03CE
  IL_03C8: ldloc.1
  IL_03C9: callvirt 0x0A000011  // System.IDisposable::Dispose
  IL_03CE: endfinally
  IL_03CF: ldloc.0
  IL_03D0: callvirt 0x0A000021  // System.Object::ToString
  IL_03D5: ret
.eh.fat 2 274 654 928 12 0
.eh.fat 2 59 906 965 10 0
.end

.method 0x06000098 RuinaModStudio.StageReview.ActionPlan::.ctor
.header 0x3013 16 0x0
  IL_0000: ldarg.0
  IL_0001: ldstr 0x7000265B  // "RMSStrike"
  IL_0006: stfld 0x04000045  // RuinaModStudio.StageReview.ActionPlan::Name
  IL_000B: ldarg.0
  IL_000C: ldstr 0x7000015F  // ""
  IL_0011: stfld 0x04000046  // RuinaModStudio.StageReview.ActionPlan::Left
  IL_0016: ldarg.0
  IL_0017: ldstr 0x7000015F  // ""
  IL_001C: stfld 0x04000047  // RuinaModStudio.StageReview.ActionPlan::Right
  IL_0021: ldarg.0
  IL_0022: ldc.i4.3
  IL_0023: newarr 0x02000008  // RuinaModStudio.StageReview.Beat
  IL_0028: dup
  IL_0029: ldc.i4.0
  IL_002A: ldc.i4.1
  IL_002B: ldc.i4.7
  IL_002C: ldc.i4.1
  IL_002D: ldc.r8 0x1.3333333333333p-1
  IL_0036: ldc.r8 0x1.0000000000000p-2
  IL_003F: ldc.r8 0x1.0000000000000p+0
  IL_0048: ldc.i4.0
  IL_0049: ldc.i4.1
  IL_004A: ldc.i4 475
  IL_004F: ldc.i4 230
  IL_0054: ldstr 0x7000015F  // ""
  IL_0059: ldc.i4.1
  IL_005A: newobj 0x06000073  // RuinaModStudio.StageReview.Beat::.ctor
  IL_005F: stelem.ref
  IL_0060: dup
  IL_0061: ldc.i4.1
  IL_0062: ldc.i4.1
  IL_0063: ldc.i4.4
  IL_0064: ldc.i4.0
  IL_0065: ldc.r8 0x0.0p+0
  IL_006E: ldc.r8 0x1.c28f5c28f5c29p-3
  IL_0077: ldc.r8 0x1.0000000000000p+0
  IL_0080: ldc.i4.2
  IL_0081: ldc.i4.3
  IL_0082: ldc.i4 475
  IL_0087: ldc.i4 230
  IL_008C: ldstr 0x7000015F  // ""
  IL_0091: ldc.i4.1
  IL_0092: newobj 0x06000073  // RuinaModStudio.StageReview.Beat::.ctor
  IL_0097: stelem.ref
  IL_0098: dup
  IL_0099: ldc.i4.2
  IL_009A: ldc.i4.1
  IL_009B: ldc.i4.0
  IL_009C: ldc.i4.2
  IL_009D: ldc.r8 0x1.0000000000000p-1
  IL_00A6: ldc.r8 0x1.eb851eb851eb8p-3
  IL_00AF: ldc.r8 0x1.0000000000000p+0
  IL_00B8: ldc.i4.0
  IL_00B9: ldc.i4.3
  IL_00BA: ldc.i4 475
  IL_00BF: ldc.i4 230
  IL_00C4: ldstr 0x7000015F  // ""
  IL_00C9: ldc.i4.1
  IL_00CA: newobj 0x06000073  // RuinaModStudio.StageReview.Beat::.ctor
  IL_00CF: stelem.ref
  IL_00D0: stfld 0x04000048  // RuinaModStudio.StageReview.ActionPlan::Items
  IL_00D5: ldarg.0
  IL_00D6: call 0x0A00001A  // System.Object::.ctor
  IL_00DB: ret
.end

.method 0x06000099 RuinaModStudio.StageReview.ActionPlan::.cctor
.header 0x3013 4 0x0
  IL_0000: ldc.i4.s 16
  IL_0002: newarr 0x0100006A  // System.String
  IL_0007: dup
  IL_0008: ldc.i4.0
  IL_0009: ldstr 0x7000266F  // "Default"
  IL_000E: stelem.ref
  IL_000F: dup
  IL_0010: ldc.i4.1
  IL_0011: ldstr 0x7000267F  // "Guard"
  IL_0016: stelem.ref
  IL_0017: dup
  IL_0018: ldc.i4.2
  IL_0019: ldstr 0x7000268B  // "Evade"
  IL_001E: stelem.ref
  IL_001F: dup
  IL_0020: ldc.i4.3
  IL_0021: ldstr 0x70002697  // "Damaged"
  IL_0026: stelem.ref
  IL_0027: dup
  IL_0028: ldc.i4.4
  IL_0029: ldstr 0x700026A7  // "Slash"
  IL_002E: stelem.ref
  IL_002F: dup
  IL_0030: ldc.i4.5
  IL_0031: ldstr 0x700026B3  // "Penetrate"
  IL_0036: stelem.ref
  IL_0037: dup
  IL_0038: ldc.i4.6
  IL_0039: ldstr 0x700026C7  // "Hit"
  IL_003E: stelem.ref
  IL_003F: dup
  IL_0040: ldc.i4.7
  IL_0041: ldstr 0x700026CF  // "Move"
  IL_0046: stelem.ref
  IL_0047: dup
  IL_0048: ldc.i4.8
  IL_0049: ldstr 0x700026D9  // "Fire"
  IL_004E: stelem.ref
  IL_004F: dup
  IL_0050: ldc.i4.s 9
  IL_0052: ldstr 0x700026E3  // "Aim"
  IL_0057: stelem.ref
  IL_0058: dup
  IL_0059: ldc.i4.s 10
  IL_005B: ldstr 0x700026EB  // "Special"
  IL_0060: stelem.ref
  IL_0061: dup
  IL_0062: ldc.i4.s 11
  IL_0064: ldstr 0x700026FB  // "S1"
  IL_0069: stelem.ref
  IL_006A: dup
  IL_006B: ldc.i4.s 12
  IL_006D: ldstr 0x70002701  // "S2"
  IL_0072: stelem.ref
  IL_0073: dup
  IL_0074: ldc.i4.s 13
  IL_0076: ldstr 0x70002707  // "S3"
  IL_007B: stelem.ref
  IL_007C: dup
  IL_007D: ldc.i4.s 14
  IL_007F: ldstr 0x7000270D  // "S4"
  IL_0084: stelem.ref
  IL_0085: dup
  IL_0086: ldc.i4.s 15
  IL_0088: ldstr 0x70002713  // "S5"
  IL_008D: stelem.ref
  IL_008E: stsfld 0x04000049  // RuinaModStudio.StageReview.ActionPlan::Poses
  IL_0093: ldc.i4.6
  IL_0094: newarr 0x0100006A  // System.String
  IL_0099: dup
  IL_009A: ldc.i4.0
  IL_009B: ldstr 0x70002719  // "Stop"
  IL_00A0: stelem.ref
  IL_00A1: dup
  IL_00A2: ldc.i4.1
  IL_00A3: ldstr 0x70002723  // "MoveForward"
  IL_00A8: stelem.ref
  IL_00A9: dup
  IL_00AA: ldc.i4.2
  IL_00AB: ldstr 0x7000273B  // "MoveBack"
  IL_00B0: stelem.ref
  IL_00B1: dup
  IL_00B2: ldc.i4.3
  IL_00B3: ldstr 0x7000274D  // "MoveOpponent"
  IL_00B8: stelem.ref
  IL_00B9: dup
  IL_00BA: ldc.i4.4
  IL_00BB: ldstr 0x70002767  // "MoveOpponent_Near"
  IL_00C0: stelem.ref
  IL_00C1: dup
  IL_00C2: ldc.i4.5
  IL_00C3: ldstr 0x7000278B  // "Knockback"
  IL_00C8: stelem.ref
  IL_00C9: stsfld 0x0400004A  // RuinaModStudio.StageReview.ActionPlan::Moves
  IL_00CE: ldc.i4.3
  IL_00CF: newarr 0x0100006A  // System.String
  IL_00D4: dup
  IL_00D5: ldc.i4.0
  IL_00D6: ldstr 0x7000279F  // "NONE"
  IL_00DB: stelem.ref
  IL_00DC: dup
  IL_00DD: ldc.i4.1
  IL_00DE: ldstr 0x700027A9  // "PRE"
  IL_00E3: stelem.ref
  IL_00E4: dup
  IL_00E5: ldc.i4.2
  IL_00E6: ldstr 0x700027B1  // "POST"
  IL_00EB: stelem.ref
  IL_00EC: stsfld 0x0400004B  // RuinaModStudio.StageReview.ActionPlan::Times
  IL_00F1: ret
.end

.method 0x0600009A RuinaModStudio.StageReview.ActionPlan::<Code>g__Params|7_2
.header 0x3013 5 0x0
  IL_0000: ldstr 0x700027BB  // "{0:0.###}f,true,{1:0.###}f,{2:0.###}f"
  IL_0005: ldc.i4.3
  IL_0006: newarr 0x01000007  // System.Object
  IL_000B: dup
  IL_000C: ldc.i4.0
  IL_000D: ldarg.0
  IL_000E: box 0x010000AE  // System.Double
  IL_0013: stelem.ref
  IL_0014: dup
  IL_0015: ldc.i4.1
  IL_0016: ldarg.1
  IL_0017: ldfld 0x04000186  // <>c__DisplayClass7_0::b
  IL_001C: callvirt 0x0600007D  // RuinaModStudio.StageReview.Beat::get_Delay
  IL_0021: box 0x010000AE  // System.Double
  IL_0026: stelem.ref
  IL_0027: dup
  IL_0028: ldc.i4.2
  IL_0029: ldarg.1
  IL_002A: ldfld 0x04000186  // <>c__DisplayClass7_0::b
  IL_002F: callvirt 0x0600007F  // RuinaModStudio.StageReview.Beat::get_Speed
  IL_0034: box 0x010000AE  // System.Double
  IL_0039: stelem.ref
  IL_003A: call 0x0A0001FE  // System.Runtime.CompilerServices.FormattableStringFactory::Create
  IL_003F: call 0x0A0001FF  // System.FormattableString::Invariant
  IL_0044: ret
.end

.method 0x060001D1 <>c::.cctor
.header 0x2 8 0x0
  IL_0000: newobj 0x060001D2  // <>c::.ctor
  IL_0005: stsfld 0x04000183  // <>c::<>9
  IL_000A: ret
.end

.method 0x060001D2 <>c::.ctor
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x0A00001A  // System.Object::.ctor
  IL_0006: ret
.end

.method 0x060001D3 <>c::<Code>b__7_0
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: callvirt 0x06000075  // RuinaModStudio.StageReview.Beat::get_Dice
  IL_0006: ret
.end

.method 0x060001D4 <>c::<Code>b__7_1
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: callvirt 0x06000081  // RuinaModStudio.StageReview.Beat::get_Hit
  IL_0006: ldc.i4.0
  IL_0007: cgt.un
  IL_0009: ret
.end
