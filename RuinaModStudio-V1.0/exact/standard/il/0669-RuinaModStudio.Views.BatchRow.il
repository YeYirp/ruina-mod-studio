
.method 0x06000C38 RuinaModStudio.Views.BatchRow::get_Item
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04000FA7  // RuinaModStudio.Views.BatchRow::<Item>k__BackingField
  IL_0006: ret
.end

.method 0x06000C39 RuinaModStudio.Views.BatchRow::set_Item
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x04000FA7  // RuinaModStudio.Views.BatchRow::<Item>k__BackingField
  IL_0007: ret
.end

.method 0x06000C3A RuinaModStudio.Views.BatchRow::get_Include
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04000FA8  // RuinaModStudio.Views.BatchRow::<Include>k__BackingField
  IL_0006: ret
.end

.method 0x06000C3B RuinaModStudio.Views.BatchRow::set_Include
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x04000FA8  // RuinaModStudio.Views.BatchRow::<Include>k__BackingField
  IL_0007: ret
.end

.method 0x06000C3C RuinaModStudio.Views.BatchRow::get_Kind
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x06000C38  // RuinaModStudio.Views.BatchRow::get_Item
  IL_0006: callvirt 0x06001496  // RuinaModStudio.Services.SheetItem::get_Key
  IL_000B: callvirt 0x060014FD  // RuinaModStudio.Services.RecordKey::get_Kind
  IL_0010: ret
.end

.method 0x06000C3D RuinaModStudio.Views.BatchRow::get_Id
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x06000C38  // RuinaModStudio.Views.BatchRow::get_Item
  IL_0006: callvirt 0x06001496  // RuinaModStudio.Services.SheetItem::get_Key
  IL_000B: callvirt 0x060014FB  // RuinaModStudio.Services.RecordKey::get_Id
  IL_0010: ret
.end

.method 0x06000C3E RuinaModStudio.Views.BatchRow::get_Name
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x06000C38  // RuinaModStudio.Views.BatchRow::get_Item
  IL_0006: callvirt 0x06001498  // RuinaModStudio.Services.SheetItem::get_Name
  IL_000B: ret
.end

.method 0x06000C3F RuinaModStudio.Views.BatchRow::get_Rarity
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x06000C38  // RuinaModStudio.Views.BatchRow::get_Item
  IL_0006: callvirt 0x0600149A  // RuinaModStudio.Services.SheetItem::get_Rarity
  IL_000B: ret
.end

.method 0x06000C40 RuinaModStudio.Views.BatchRow::get_Value
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x06000C38  // RuinaModStudio.Views.BatchRow::get_Item
  IL_0006: callvirt 0x06001496  // RuinaModStudio.Services.SheetItem::get_Key
  IL_000B: callvirt 0x060014F9  // RuinaModStudio.Services.RecordKey::get_Table
  IL_0010: ldstr 0x70019B58  // "EquipPage_"
  IL_0015: callvirt 0x0A00047A  // System.String::StartsWith
  IL_001A: brtrue.s IL_0023
  IL_001C: ldstr 0x70005775  // "费用 "
  IL_0021: br.s IL_0028
  IL_0023: ldstr 0x70005787  // "体力 "
  IL_0028: ldarg.0
  IL_0029: call 0x06000C38  // RuinaModStudio.Views.BatchRow::get_Item
  IL_002E: callvirt 0x0600149C  // RuinaModStudio.Services.SheetItem::get_Value
  IL_0033: call 0x0A0000DE  // System.String::Concat
  IL_0038: ret
.end

.method 0x06000C41 RuinaModStudio.Views.BatchRow::get_ReplaceBy
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04000FA9  // RuinaModStudio.Views.BatchRow::<ReplaceBy>k__BackingField
  IL_0006: ret
.end

.method 0x06000C42 RuinaModStudio.Views.BatchRow::set_ReplaceBy
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x04000FA9  // RuinaModStudio.Views.BatchRow::<ReplaceBy>k__BackingField
  IL_0007: ret
.end

.method 0x06000C43 RuinaModStudio.Views.BatchRow::get_CanReplace
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04000FAA  // RuinaModStudio.Views.BatchRow::<CanReplace>k__BackingField
  IL_0006: ret
.end

.method 0x06000C44 RuinaModStudio.Views.BatchRow::set_CanReplace
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x04000FAA  // RuinaModStudio.Views.BatchRow::<CanReplace>k__BackingField
  IL_0007: ret
.end

.method 0x06000C45 RuinaModStudio.Views.BatchRow::.ctor
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldstr 0x700012C1  // ""
  IL_0006: stfld 0x04000FA9  // RuinaModStudio.Views.BatchRow::<ReplaceBy>k__BackingField
  IL_000B: ldarg.0
  IL_000C: call 0x0A000008  // System.Object::.ctor
  IL_0011: ret
.end
