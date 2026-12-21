
.method 0x06001A6B RuinaModStudio.Models.EffectPreset::get_Category
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04001688  // RuinaModStudio.Models.EffectPreset::<Category>k__BackingField
  IL_0006: ret
.end

.method 0x06001A6C RuinaModStudio.Models.EffectPreset::set_Category
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x04001688  // RuinaModStudio.Models.EffectPreset::<Category>k__BackingField
  IL_0007: ret
.end

.method 0x06001A6D RuinaModStudio.Models.EffectPreset::get_Name
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04001689  // RuinaModStudio.Models.EffectPreset::<Name>k__BackingField
  IL_0006: ret
.end

.method 0x06001A6E RuinaModStudio.Models.EffectPreset::set_Name
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x04001689  // RuinaModStudio.Models.EffectPreset::<Name>k__BackingField
  IL_0007: ret
.end

.method 0x06001A6F RuinaModStudio.Models.EffectPreset::get_Description
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x0400168A  // RuinaModStudio.Models.EffectPreset::<Description>k__BackingField
  IL_0006: ret
.end

.method 0x06001A70 RuinaModStudio.Models.EffectPreset::set_Description
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x0400168A  // RuinaModStudio.Models.EffectPreset::<Description>k__BackingField
  IL_0007: ret
.end

.method 0x06001A71 RuinaModStudio.Models.EffectPreset::get_Script
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x0400168B  // RuinaModStudio.Models.EffectPreset::<Script>k__BackingField
  IL_0006: ret
.end

.method 0x06001A72 RuinaModStudio.Models.EffectPreset::set_Script
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x0400168B  // RuinaModStudio.Models.EffectPreset::<Script>k__BackingField
  IL_0007: ret
.end

.method 0x06001A73 RuinaModStudio.Models.EffectPreset::get_Source
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x0400168C  // RuinaModStudio.Models.EffectPreset::<Source>k__BackingField
  IL_0006: ret
.end

.method 0x06001A74 RuinaModStudio.Models.EffectPreset::set_Source
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x0400168C  // RuinaModStudio.Models.EffectPreset::<Source>k__BackingField
  IL_0007: ret
.end

.method 0x06001A75 RuinaModStudio.Models.EffectPreset::.ctor
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldstr 0x70002143  // "page"
  IL_0006: stfld 0x04001688  // RuinaModStudio.Models.EffectPreset::<Category>k__BackingField
  IL_000B: ldarg.0
  IL_000C: ldstr 0x700012C1  // ""
  IL_0011: stfld 0x04001689  // RuinaModStudio.Models.EffectPreset::<Name>k__BackingField
  IL_0016: ldarg.0
  IL_0017: ldstr 0x700012C1  // ""
  IL_001C: stfld 0x0400168A  // RuinaModStudio.Models.EffectPreset::<Description>k__BackingField
  IL_0021: ldarg.0
  IL_0022: ldstr 0x700012C1  // ""
  IL_0027: stfld 0x0400168B  // RuinaModStudio.Models.EffectPreset::<Script>k__BackingField
  IL_002C: ldarg.0
  IL_002D: ldstr 0x7002CD10  // "官方效果名称"
  IL_0032: stfld 0x0400168C  // RuinaModStudio.Models.EffectPreset::<Source>k__BackingField
  IL_0037: ldarg.0
  IL_0038: call 0x0A000008  // System.Object::.ctor
  IL_003D: ret
.end
