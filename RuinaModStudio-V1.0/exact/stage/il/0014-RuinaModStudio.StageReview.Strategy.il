
.method 0x060000DC RuinaModStudio.StageReview.Strategy::Code
.header 0x3013 6 0x1100003b
  IL_0000: newobj 0x0A0001E6  // System.Text.StringBuilder::.ctor
  IL_0005: stloc.0
  IL_0006: newobj 0x0A0001E6  // System.Text.StringBuilder::.ctor
  IL_000B: stloc.1
  IL_000C: ldarg.0
  IL_000D: ldfld 0x04000076  // RuinaModStudio.StageReview.Strategy::Rules
  IL_0012: stloc.2
  IL_0013: ldc.i4.0
  IL_0014: stloc.3
  IL_0015: br IL_00C5
  IL_001A: ldloc.2
  IL_001B: ldloc.3
  IL_001C: ldelem.ref
  IL_001D: stloc.s 4
  IL_001F: ldloc.0
  IL_0020: ldc.i4.5
  IL_0021: newarr 0x0100006A  // System.String
  IL_0026: dup
  IL_0027: ldc.i4.0
  IL_0028: ldstr 0x70002E81  // "        if ("
  IL_002D: stelem.ref
  IL_002E: dup
  IL_002F: ldc.i4.1
  IL_0030: ldloc.s 4
  IL_0032: ldstr 0x70000379  // "id"
  IL_0037: callvirt 0x060000D1  // RuinaModStudio.StageReview.Priority::Test
  IL_003C: stelem.ref
  IL_003D: dup
  IL_003E: ldc.i4.2
  IL_003F: ldstr 0x70002E9B  // ") score += ("
  IL_0044: stelem.ref
  IL_0045: dup
  IL_0046: ldc.i4.3
  IL_0047: ldloc.s 4
  IL_0049: callvirt 0x060000CC  // RuinaModStudio.StageReview.Priority::get_Add
  IL_004E: stloc.s 5
  IL_0050: ldloca.s 5
  IL_0052: call 0x0A00018F  // System.Int32::ToString
  IL_0057: stelem.ref
  IL_0058: dup
  IL_0059: ldc.i4.4
  IL_005A: ldstr 0x70002490  // ");"
  IL_005F: stelem.ref
  IL_0060: call 0x0A00016A  // System.String::Concat
  IL_0065: callvirt 0x0A0001E5  // System.Text.StringBuilder::AppendLine
  IL_006A: pop
  IL_006B: ldloc.s 4
  IL_006D: callvirt 0x060000CE  // RuinaModStudio.StageReview.Priority::get_Aim
  IL_0072: ldc.i4.0
  IL_0073: ble.s IL_00C1
  IL_0075: ldloc.1
  IL_0076: ldc.i4.5
  IL_0077: newarr 0x0100006A  // System.String
  IL_007C: dup
  IL_007D: ldc.i4.0
  IL_007E: ldstr 0x70002EB5  // "        if (mode==0 && "
  IL_0083: stelem.ref
  IL_0084: dup
  IL_0085: ldc.i4.1
  IL_0086: ldloc.s 4
  IL_0088: ldstr 0x70000379  // "id"
  IL_008D: callvirt 0x060000D1  // RuinaModStudio.StageReview.Priority::Test
  IL_0092: stelem.ref
  IL_0093: dup
  IL_0094: ldc.i4.2
  IL_0095: ldstr 0x70002EE5  // ") mode="
  IL_009A: stelem.ref
  IL_009B: dup
  IL_009C: ldc.i4.3
  IL_009D: ldloc.s 4
  IL_009F: callvirt 0x060000CE  // RuinaModStudio.StageReview.Priority::get_Aim
  IL_00A4: stloc.s 5
  IL_00A6: ldloca.s 5
  IL_00A8: call 0x0A00018F  // System.Int32::ToString
  IL_00AD: stelem.ref
  IL_00AE: dup
  IL_00AF: ldc.i4.4
  IL_00B0: ldstr 0x70002EF5  // ";"
  IL_00B5: stelem.ref
  IL_00B6: call 0x0A00016A  // System.String::Concat
  IL_00BB: callvirt 0x0A0001E5  // System.Text.StringBuilder::AppendLine
  IL_00C0: pop
  IL_00C1: ldloc.3
  IL_00C2: ldc.i4.1
  IL_00C3: add
  IL_00C4: stloc.3
  IL_00C5: ldloc.3
  IL_00C6: ldloc.2
  IL_00C7: ldlen
  IL_00C8: conv.i4
  IL_00C9: blt IL_001A
  IL_00CE: ldloca.s 6
  IL_00D0: ldc.i4 1462
  IL_00D5: ldc.i4.5
  IL_00D6: call 0x0A00007C  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::.ctor
  IL_00DB: ldloca.s 6
  IL_00DD: ldstr 0x70002EF9  // "using System;\npublic sealed class PassiveAbility_"
  IL_00E2: call 0x0A00007D  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_00E7: ldloca.s 6
  IL_00E9: ldarg.0
  IL_00EA: ldfld 0x04000075  // RuinaModStudio.StageReview.Strategy::Name
  IL_00EF: call 0x0A00007E  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_00F4: ldloca.s 6
  IL_00F6: ldstr 0x70002F5D  // " : PassiveAbilityBase {\n    public override int GetPriorityAdder(BattleDiceCardModel card,int slot) {\n        if (card==null || owner==null) return 0;\n        var id=card.GetID();\n        if(id.packageId!="
  IL_00FB: call 0x0A00007D  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_0100: ldloca.s 6
  IL_0102: ldarg.1
  IL_0103: call 0x0A00007E  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_0108: ldloca.s 6
  IL_010A: ldstr 0x700030FA  // ") return 0;\n        int round=Singleton<StageController>.Instance.RoundTurn, wave=Singleton<StageController>.Instance.CurrentWave, score=0;\n"
  IL_010F: call 0x0A00007D  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_0114: ldloca.s 6
  IL_0116: ldloc.0
  IL_0117: call 0x2B000056  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_011C: ldloca.s 6
  IL_011E: ldstr 0x70003215  // "\n        return score;\n    }\n    public override BattleUnitModel ChangeAttackTarget(BattleDiceCardModel card,int slot) {\n        if (card==null || owner==null) return null;\n        var id=card.GetID();\n        if(id.packageId!="
  IL_0123: call 0x0A00007D  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_0128: ldloca.s 6
  IL_012A: ldarg.1
  IL_012B: call 0x0A00007E  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_0130: ldloca.s 6
  IL_0132: ldstr 0x700033DE  // ") return null;\n        int round=Singleton<StageController>.Instance.RoundTurn, wave=Singleton<StageController>.Instance.CurrentWave, mode=0;\n"
  IL_0137: call 0x0A00007D  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_013C: ldloca.s 6
  IL_013E: ldloc.1
  IL_013F: call 0x2B000056  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_0144: ldloca.s 6
  IL_0146: ldstr 0x700034FD  // "\n        if(mode==0 || card.IsTargetableSelf() || card.IsTargetableAllUnit()) return null;\n        BattleUnitModel best=null;\n        foreach(var other in BattleObjectManager.instance.GetAliveList_opponent(owner.faction)) {\n            if(other==null || !other.IsTargetable(owner)) continue;\n            bool valid=false;\n            for(int i=0;i<other.speedDiceCount;i++) {\n                if(BattleUnitModel.IsTargetableUnit(card,owner,other,i)){valid=true;break;}\n            }\n            if(valid && (best==null || (mode==1 && other.hp<best.hp) || (mode==2 && other.hp>best.hp)\n                || (mode==3 && other.PlayPoint>best.PlayPoint))) best=other;\n        }\n        return best;\n    }\n}"
  IL_014B: call 0x0A00007D  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_0150: ldloca.s 6
  IL_0152: call 0x0A000080  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::ToStringAndClear
  IL_0157: ret
.end

.method 0x060000DD RuinaModStudio.StageReview.Strategy::.ctor
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldstr 0x70003A76  // "RMSChoice"
  IL_0006: stfld 0x04000075  // RuinaModStudio.StageReview.Strategy::Name
  IL_000B: ldarg.0
  IL_000C: call 0x2B000057  // System.Array::Empty
  IL_0011: stfld 0x04000076  // RuinaModStudio.StageReview.Strategy::Rules
  IL_0016: ldarg.0
  IL_0017: ldc.i4.1
  IL_0018: stfld 0x04000077  // RuinaModStudio.StageReview.Strategy::Round
  IL_001D: ldarg.0
  IL_001E: ldc.i4.1
  IL_001F: stfld 0x04000078  // RuinaModStudio.StageReview.Strategy::Wave
  IL_0024: ldarg.0
  IL_0025: ldc.i4.s 100
  IL_0027: stfld 0x04000079  // RuinaModStudio.StageReview.Strategy::HP
  IL_002C: ldarg.0
  IL_002D: ldc.i4.4
  IL_002E: stfld 0x0400007A  // RuinaModStudio.StageReview.Strategy::Light
  IL_0033: ldarg.0
  IL_0034: call 0x0A00001A  // System.Object::.ctor
  IL_0039: ret
.end
