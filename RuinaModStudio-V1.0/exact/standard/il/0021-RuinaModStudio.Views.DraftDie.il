
.method 0x060000E9 RuinaModStudio.Views.DraftDie::.ctor
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.2
  IL_0002: stfld 0x0400003E  // RuinaModStudio.Views.DraftDie::<SourceIndex>k__BackingField
  IL_0007: ldarg.0
  IL_0008: ldarg.1
  IL_0009: stfld 0x0400003F  // RuinaModStudio.Views.DraftDie::<Values>k__BackingField
  IL_000E: ldarg.0
  IL_000F: ldstr 0x700012C1  // ""
  IL_0014: stfld 0x04000040  // RuinaModStudio.Views.DraftDie::<Position>k__BackingField
  IL_0019: ldarg.0
  IL_001A: call 0x0A000008  // System.Object::.ctor
  IL_001F: ret
.end

.method 0x060000EA RuinaModStudio.Views.DraftDie::add_PropertyChanged
.header 0x3013 3 0x1100001b
  IL_0000: ldarg.0
  IL_0001: ldfld 0x0400003D  // RuinaModStudio.Views.DraftDie::PropertyChanged
  IL_0006: stloc.0
  IL_0007: ldloc.0
  IL_0008: stloc.1
  IL_0009: ldloc.1
  IL_000A: ldarg.1
  IL_000B: call 0x0A000167  // System.Delegate::Combine
  IL_0010: castclass 0x010000B8  // System.ComponentModel.PropertyChangedEventHandler
  IL_0015: stloc.2
  IL_0016: ldarg.0
  IL_0017: ldflda 0x0400003D  // RuinaModStudio.Views.DraftDie::PropertyChanged
  IL_001C: ldloc.2
  IL_001D: ldloc.1
  IL_001E: call 0x2B000018  // System.Threading.Interlocked::CompareExchange
  IL_0023: stloc.0
  IL_0024: ldloc.0
  IL_0025: ldloc.1
  IL_0026: bne.un.s IL_0007
  IL_0028: ret
.end

.method 0x060000EB RuinaModStudio.Views.DraftDie::remove_PropertyChanged
.header 0x3013 3 0x1100001b
  IL_0000: ldarg.0
  IL_0001: ldfld 0x0400003D  // RuinaModStudio.Views.DraftDie::PropertyChanged
  IL_0006: stloc.0
  IL_0007: ldloc.0
  IL_0008: stloc.1
  IL_0009: ldloc.1
  IL_000A: ldarg.1
  IL_000B: call 0x0A000169  // System.Delegate::Remove
  IL_0010: castclass 0x010000B8  // System.ComponentModel.PropertyChangedEventHandler
  IL_0015: stloc.2
  IL_0016: ldarg.0
  IL_0017: ldflda 0x0400003D  // RuinaModStudio.Views.DraftDie::PropertyChanged
  IL_001C: ldloc.2
  IL_001D: ldloc.1
  IL_001E: call 0x2B000018  // System.Threading.Interlocked::CompareExchange
  IL_0023: stloc.0
  IL_0024: ldloc.0
  IL_0025: ldloc.1
  IL_0026: bne.un.s IL_0007
  IL_0028: ret
.end

.method 0x060000EC RuinaModStudio.Views.DraftDie::get_SourceIndex
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x0400003E  // RuinaModStudio.Views.DraftDie::<SourceIndex>k__BackingField
  IL_0006: ret
.end

.method 0x060000ED RuinaModStudio.Views.DraftDie::get_Values
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x0400003F  // RuinaModStudio.Views.DraftDie::<Values>k__BackingField
  IL_0006: ret
.end

.method 0x060000EE RuinaModStudio.Views.DraftDie::set_Values
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x0400003F  // RuinaModStudio.Views.DraftDie::<Values>k__BackingField
  IL_0007: ret
.end

.method 0x060000EF RuinaModStudio.Views.DraftDie::Change
.header 0x3013 6 0x0
  IL_0000: ldarg.1
  IL_0001: ldarg.0
  IL_0002: call 0x060000ED  // RuinaModStudio.Views.DraftDie::get_Values
  IL_0007: ldlen
  IL_0008: conv.i4
  IL_0009: blt.s IL_0043
  IL_000B: ldarg.0
  IL_000C: newobj 0x0A00016A  // ::.ctor
  IL_0011: dup
  IL_0012: ldarg.0
  IL_0013: call 0x060000ED  // RuinaModStudio.Views.DraftDie::get_Values
  IL_0018: callvirt 0x0A00016B  // ::AddRange
  IL_001D: dup
  IL_001E: ldstr 0x700012C1  // ""
  IL_0023: ldarg.1
  IL_0024: ldc.i4.1
  IL_0025: add
  IL_0026: ldarg.0
  IL_0027: call 0x060000ED  // RuinaModStudio.Views.DraftDie::get_Values
  IL_002C: ldlen
  IL_002D: conv.i4
  IL_002E: sub
  IL_002F: call 0x2B000019  // System.Linq.Enumerable::Repeat
  IL_0034: callvirt 0x0A00016B  // ::AddRange
  IL_0039: callvirt 0x0A00016D  // ::ToArray
  IL_003E: call 0x060000EE  // RuinaModStudio.Views.DraftDie::set_Values
  IL_0043: ldarg.0
  IL_0044: call 0x060000ED  // RuinaModStudio.Views.DraftDie::get_Values
  IL_0049: ldarg.1
  IL_004A: ldarg.2
  IL_004B: stelem.ref
  IL_004C: ret
.end

.method 0x060000F0 RuinaModStudio.Views.DraftDie::get_Position
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04000040  // RuinaModStudio.Views.DraftDie::<Position>k__BackingField
  IL_0006: ret
.end

.method 0x060000F1 RuinaModStudio.Views.DraftDie::set_Position
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x04000040  // RuinaModStudio.Views.DraftDie::<Position>k__BackingField
  IL_0007: ret
.end

.method 0x060000F2 RuinaModStudio.Views.DraftDie::get_Heading
.header 0x3013 2 0x11000016
  IL_0000: ldarg.0
  IL_0001: call 0x060000ED  // RuinaModStudio.Views.DraftDie::get_Values
  IL_0006: ldc.i4.3
  IL_0007: ldelem.ref
  IL_0008: stloc.1
  IL_0009: ldloc.1
  IL_000A: ldstr 0x70001803  // "Slash"
  IL_000F: call 0x0A000062  // System.String::op_Equality
  IL_0014: brtrue.s IL_0057
  IL_0016: ldloc.1
  IL_0017: ldstr 0x7000180F  // "Penetrate"
  IL_001C: call 0x0A000062  // System.String::op_Equality
  IL_0021: brtrue.s IL_005F
  IL_0023: ldloc.1
  IL_0024: ldstr 0x70001823  // "Hit"
  IL_0029: call 0x0A000062  // System.String::op_Equality
  IL_002E: brtrue.s IL_0067
  IL_0030: ldloc.1
  IL_0031: ldstr 0x7000182B  // "Guard"
  IL_0036: call 0x0A000062  // System.String::op_Equality
  IL_003B: brtrue.s IL_006F
  IL_003D: ldloc.1
  IL_003E: ldstr 0x70001837  // "Evasion"
  IL_0043: call 0x0A000062  // System.String::op_Equality
  IL_0048: brtrue.s IL_0077
  IL_004A: ldloc.1
  IL_004B: brfalse.s IL_0087
  IL_004D: ldloc.1
  IL_004E: call 0x0A0000D0  // System.String::get_Length
  IL_0053: brfalse.s IL_007F
  IL_0055: br.s IL_0087
  IL_0057: ldstr 0x70001847  // "斩击"
  IL_005C: stloc.0
  IL_005D: br.s IL_0095
  IL_005F: ldstr 0x7000184D  // "贯穿"
  IL_0064: stloc.0
  IL_0065: br.s IL_0095
  IL_0067: ldstr 0x70001853  // "打击"
  IL_006C: stloc.0
  IL_006D: br.s IL_0095
  IL_006F: ldstr 0x70001859  // "格挡"
  IL_0074: stloc.0
  IL_0075: br.s IL_0095
  IL_0077: ldstr 0x7000185F  // "闪避"
  IL_007C: stloc.0
  IL_007D: br.s IL_0095
  IL_007F: ldstr 0x70001865  // "未指定"
  IL_0084: stloc.0
  IL_0085: br.s IL_0095
  IL_0087: ldarg.0
  IL_0088: call 0x060000ED  // RuinaModStudio.Views.DraftDie::get_Values
  IL_008D: ldc.i4.3
  IL_008E: ldelem.ref
  IL_008F: call 0x060000F5  // RuinaModStudio.Views.DraftDie::Brief
  IL_0094: stloc.0
  IL_0095: ldloc.0
  IL_0096: ret
.end

.method 0x060000F3 RuinaModStudio.Views.DraftDie::get_Caption
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x060000ED  // RuinaModStudio.Views.DraftDie::get_Values
  IL_0006: ldc.i4.2
  IL_0007: ldelem.ref
  IL_0008: call 0x060000F5  // RuinaModStudio.Views.DraftDie::Brief
  IL_000D: ldstr 0x7000186D  // "  /  "
  IL_0012: ldarg.0
  IL_0013: call 0x060000ED  // RuinaModStudio.Views.DraftDie::get_Values
  IL_0018: ldc.i4.4
  IL_0019: ldelem.ref
  IL_001A: call 0x060000F5  // RuinaModStudio.Views.DraftDie::Brief
  IL_001F: call 0x0A00016E  // System.String::Concat
  IL_0024: ret
.end

.method 0x060000F4 RuinaModStudio.Views.DraftDie::get_Range
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x060000ED  // RuinaModStudio.Views.DraftDie::get_Values
  IL_0006: call 0x0600013C  // RuinaModStudio.Views.DiceRowCodec::Error
  IL_000B: brfalse.s IL_0013
  IL_000D: ldstr 0x70001879  // "待修正"
  IL_0012: ret
  IL_0013: ldarg.0
  IL_0014: call 0x060000ED  // RuinaModStudio.Views.DraftDie::get_Values
  IL_0019: ldc.i4.0
  IL_001A: ldelem.ref
  IL_001B: ldstr 0x70001881  // "–"
  IL_0020: ldarg.0
  IL_0021: call 0x060000ED  // RuinaModStudio.Views.DraftDie::get_Values
  IL_0026: ldc.i4.1
  IL_0027: ldelem.ref
  IL_0028: call 0x0A00016E  // System.String::Concat
  IL_002D: ret
.end

.method 0x060000F5 RuinaModStudio.Views.DraftDie::Brief
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldc.i4.s 13
  IL_0003: ldc.i4.s 32
  IL_0005: callvirt 0x0A00016F  // System.String::Replace
  IL_000A: ldc.i4.s 10
  IL_000C: ldc.i4.s 32
  IL_000E: callvirt 0x0A00016F  // System.String::Replace
  IL_0013: ret
.end

.method 0x060000F6 RuinaModStudio.Views.DraftDie::Refresh
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarga.s 1
  IL_0003: ldstr 0x70001885  // "00"
  IL_0008: call 0x0A000170  // System.Globalization.CultureInfo::get_InvariantCulture
  IL_000D: call 0x0A000171  // System.Int32::ToString
  IL_0012: call 0x060000F1  // RuinaModStudio.Views.DraftDie::set_Position
  IL_0017: ldarg.0
  IL_0018: ldfld 0x0400003D  // RuinaModStudio.Views.DraftDie::PropertyChanged
  IL_001D: dup
  IL_001E: brtrue.s IL_0022
  IL_0020: pop
  IL_0021: ret
  IL_0022: ldarg.0
  IL_0023: ldnull
  IL_0024: newobj 0x0A000172  // System.ComponentModel.PropertyChangedEventArgs::.ctor
  IL_0029: callvirt 0x0A000173  // System.ComponentModel.PropertyChangedEventHandler::Invoke
  IL_002E: ret
.end
