
.method 0x06000AEC RuinaModStudio.Views.PassiveChoice::get_Id
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04000E50  // RuinaModStudio.Views.PassiveChoice::<Id>k__BackingField
  IL_0006: ret
.end

.method 0x06000AED RuinaModStudio.Views.PassiveChoice::set_Id
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x04000E50  // RuinaModStudio.Views.PassiveChoice::<Id>k__BackingField
  IL_0007: ret
.end

.method 0x06000AEE RuinaModStudio.Views.PassiveChoice::get_Name
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04000E51  // RuinaModStudio.Views.PassiveChoice::<Name>k__BackingField
  IL_0006: ret
.end

.method 0x06000AEF RuinaModStudio.Views.PassiveChoice::set_Name
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x04000E51  // RuinaModStudio.Views.PassiveChoice::<Name>k__BackingField
  IL_0007: ret
.end

.method 0x06000AF0 RuinaModStudio.Views.PassiveChoice::get_Description
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04000E52  // RuinaModStudio.Views.PassiveChoice::<Description>k__BackingField
  IL_0006: ret
.end

.method 0x06000AF1 RuinaModStudio.Views.PassiveChoice::set_Description
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x04000E52  // RuinaModStudio.Views.PassiveChoice::<Description>k__BackingField
  IL_0007: ret
.end

.method 0x06000AF2 RuinaModStudio.Views.PassiveChoice::get_Selected
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04000E53  // RuinaModStudio.Views.PassiveChoice::<Selected>k__BackingField
  IL_0006: ret
.end

.method 0x06000AF3 RuinaModStudio.Views.PassiveChoice::set_Selected
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x04000E53  // RuinaModStudio.Views.PassiveChoice::<Selected>k__BackingField
  IL_0007: ret
.end

.method 0x06000AF4 RuinaModStudio.Views.PassiveChoice::get_Label
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x06000AEE  // RuinaModStudio.Views.PassiveChoice::get_Name
  IL_0006: call 0x0A0000F8  // System.String::IsNullOrWhiteSpace
  IL_000B: brtrue.s IL_0024
  IL_000D: ldarg.0
  IL_000E: call 0x06000AEC  // RuinaModStudio.Views.PassiveChoice::get_Id
  IL_0013: ldstr 0x700030B4  // "  ·  "
  IL_0018: ldarg.0
  IL_0019: call 0x06000AEE  // RuinaModStudio.Views.PassiveChoice::get_Name
  IL_001E: call 0x0A00016E  // System.String::Concat
  IL_0023: ret
  IL_0024: ldarg.0
  IL_0025: call 0x06000AEC  // RuinaModStudio.Views.PassiveChoice::get_Id
  IL_002A: ret
.end

.method 0x06000AF5 RuinaModStudio.Views.PassiveChoice::.ctor
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldstr 0x700012C1  // ""
  IL_0006: stfld 0x04000E50  // RuinaModStudio.Views.PassiveChoice::<Id>k__BackingField
  IL_000B: ldarg.0
  IL_000C: ldstr 0x700012C1  // ""
  IL_0011: stfld 0x04000E51  // RuinaModStudio.Views.PassiveChoice::<Name>k__BackingField
  IL_0016: ldarg.0
  IL_0017: ldstr 0x700012C1  // ""
  IL_001C: stfld 0x04000E52  // RuinaModStudio.Views.PassiveChoice::<Description>k__BackingField
  IL_0021: ldarg.0
  IL_0022: call 0x0A000008  // System.Object::.ctor
  IL_0027: ret
.end
