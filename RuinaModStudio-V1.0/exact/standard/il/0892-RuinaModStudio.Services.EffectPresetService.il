
.method 0x060012CD RuinaModStudio.Services.EffectPresetService::get_PresetsDirectory
.header 0x2 8 0x0
  IL_0000: call 0x06001978  // RuinaModStudio.Services.UserDataFile::get_StudioDirectory
  IL_0005: ldstr 0x70023EBE  // "Presets"
  IL_000A: call 0x0A00010B  // System.IO.Path::Combine
  IL_000F: ret
.end

.method 0x060012CE RuinaModStudio.Services.EffectPresetService::CategoryName
.header 0x3013 2 0x110000dc
  IL_0000: ldarg.0
  IL_0001: ldstr 0x70002143  // "page"
  IL_0006: call 0x0A000062  // System.String::op_Equality
  IL_000B: brtrue.s IL_0029
  IL_000D: ldarg.0
  IL_000E: ldstr 0x70001F99  // "dice"
  IL_0013: call 0x0A000062  // System.String::op_Equality
  IL_0018: brtrue.s IL_0031
  IL_001A: ldarg.0
  IL_001B: ldstr 0x70002133  // "passive"
  IL_0020: call 0x0A000062  // System.String::op_Equality
  IL_0025: brtrue.s IL_0039
  IL_0027: br.s IL_0041
  IL_0029: ldstr 0x7000235E  // "书页使用时效果"
  IL_002E: stloc.0
  IL_002F: br.s IL_0043
  IL_0031: ldstr 0x7000236E  // "骰子效果"
  IL_0036: stloc.0
  IL_0037: br.s IL_0043
  IL_0039: ldstr 0x70023ECE  // "被动能力 / 状态"
  IL_003E: stloc.0
  IL_003F: br.s IL_0043
  IL_0041: ldarg.0
  IL_0042: stloc.0
  IL_0043: ldloc.0
  IL_0044: ret
.end

.method 0x060012CF RuinaModStudio.Services.EffectPresetService::get_All
.header 0x301b 3 0x110004cc
  IL_0000: ldsfld 0x0400139A  // RuinaModStudio.Services.EffectPresetService::_all
  IL_0005: brfalse.s IL_000D
  IL_0007: ldsfld 0x0400139A  // RuinaModStudio.Services.EffectPresetService::_all
  IL_000C: ret
  IL_000D: call 0x060012D1  // RuinaModStudio.Services.EffectPresetService::LoadEmbedded
  IL_0012: stloc.0
  IL_0013: call 0x060012CD  // RuinaModStudio.Services.EffectPresetService::get_PresetsDirectory
  IL_0018: ldstr 0x70023EE2  // "effect-presets.json"
  IL_001D: call 0x0A00010B  // System.IO.Path::Combine
  IL_0022: stloc.1
  IL_0023: ldloc.1
  IL_0024: call 0x0A0002AC  // System.IO.File::Exists
  IL_0029: brfalse.s IL_0042
  IL_002B: ldloc.1
  IL_002C: call 0x0A0003AF  // System.IO.File::ReadAllText
  IL_0031: ldnull
  IL_0032: call 0x2B0005AD  // System.Text.Json.JsonSerializer::Deserialize
  IL_0037: stloc.2
  IL_0038: ldloc.2
  IL_0039: brfalse.s IL_0042
  IL_003B: ldloc.0
  IL_003C: ldloc.2
  IL_003D: callvirt 0x0A000B72  // ::AddRange
  IL_0042: leave.s IL_0047
  IL_0044: pop
  IL_0045: leave.s IL_0047
  IL_0047: ldloc.0
  IL_0048: ldsfld 0x0400139C  // <>c::<>9__5_0
  IL_004D: dup
  IL_004E: brtrue.s IL_0067
  IL_0050: pop
  IL_0051: ldsfld 0x0400139B  // <>c::<>9
  IL_0056: ldftn 0x060012D5  // <>c::<get_All>b__5_0
  IL_005C: newobj 0x0A000224  // ::.ctor
  IL_0061: dup
  IL_0062: stsfld 0x0400139C  // <>c::<>9__5_0
  IL_0067: call 0x0A000241  // System.StringComparer::get_OrdinalIgnoreCase
  IL_006C: call 0x2B0005AE  // System.Linq.Enumerable::GroupBy
  IL_0071: ldsfld 0x0400139D  // <>c::<>9__5_1
  IL_0076: dup
  IL_0077: brtrue.s IL_0090
  IL_0079: pop
  IL_007A: ldsfld 0x0400139B  // <>c::<>9
  IL_007F: ldftn 0x060012D6  // <>c::<get_All>b__5_1
  IL_0085: newobj 0x0A000B73  // ::.ctor
  IL_008A: dup
  IL_008B: stsfld 0x0400139D  // <>c::<>9__5_1
  IL_0090: call 0x2B0005AF  // System.Linq.Enumerable::Select
  IL_0095: call 0x2B000034  // System.Linq.Enumerable::ToList
  IL_009A: stsfld 0x0400139A  // RuinaModStudio.Services.EffectPresetService::_all
  IL_009F: ldsfld 0x0400139A  // RuinaModStudio.Services.EffectPresetService::_all
  IL_00A4: ret
.eh.small 0 19 49 68 3 16777217
.end

.method 0x060012D0 RuinaModStudio.Services.EffectPresetService::Normalize
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldstr 0x70023F0A  // "\\d+~?\\d*%?"
  IL_0006: ldstr 0x70019E52  // "#"
  IL_000B: call 0x0A000109  // System.Text.RegularExpressions.Regex::Replace
  IL_0010: ldstr 0x70023F20  // "[\\s“”\"（）()·、，,；;。：:\\-—~!！?？\\[\\]]"
  IL_0015: ldstr 0x700012C1  // ""
  IL_001A: call 0x0A000109  // System.Text.RegularExpressions.Regex::Replace
  IL_001F: ret
.end

.method 0x060012D1 RuinaModStudio.Services.EffectPresetService::LoadEmbedded
.header 0x301b 2 0x110004cd
  IL_0000: ldstr 0x70023F62  // "avares://RuinaModStudio/Presets/effect-presets.json"
  IL_0005: newobj 0x0A000753  // System.Uri::.ctor
  IL_000A: ldnull
  IL_000B: call 0x0A000B74  // Avalonia.Platform.AssetLoader::Open
  IL_0010: stloc.0
  IL_0011: ldloc.0
  IL_0012: ldnull
  IL_0013: call 0x2B0005B0  // System.Text.Json.JsonSerializer::Deserialize
  IL_0018: dup
  IL_0019: brtrue.s IL_0021
  IL_001B: pop
  IL_001C: newobj 0x0A000220  // ::.ctor
  IL_0021: stloc.1
  IL_0022: leave.s IL_0037
  IL_0024: ldloc.0
  IL_0025: brfalse.s IL_002D
  IL_0027: ldloc.0
  IL_0028: callvirt 0x0A00005F  // System.IDisposable::Dispose
  IL_002D: endfinally
  IL_002E: pop
  IL_002F: newobj 0x0A000220  // ::.ctor
  IL_0034: stloc.1
  IL_0035: leave.s IL_0037
  IL_0037: ldloc.1
  IL_0038: ret
.eh.small 2 17 19 36 10 0
.eh.small 0 0 46 46 9 16777217
.end

.method 0x060012D2 RuinaModStudio.Services.EffectPresetService::Reload
.header 0x2 8 0x0
  IL_0000: ldnull
  IL_0001: stsfld 0x0400139A  // RuinaModStudio.Services.EffectPresetService::_all
  IL_0006: ret
.end

.method 0x060012D3 <>c::.cctor
.header 0x2 8 0x0
  IL_0000: newobj 0x060012D4  // <>c::.ctor
  IL_0005: stsfld 0x0400139B  // <>c::<>9
  IL_000A: ret
.end

.method 0x060012D5 <>c::<get_All>b__5_0
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: callvirt 0x06001AF7  // RuinaModStudio.Models.EffectPreset::get_Description
  IL_0006: call 0x060012D0  // RuinaModStudio.Services.EffectPresetService::Normalize
  IL_000B: ret
.end

.method 0x060012D6 <>c::<get_All>b__5_1
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: call 0x2B0005B1  // System.Linq.Enumerable::First
  IL_0006: ret
.end
