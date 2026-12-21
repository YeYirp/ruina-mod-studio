
.method 0x06001433 RuinaModStudio.Services.WaveOptions::.ctor
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x040013F9  // RuinaModStudio.Services.WaveOptions::<Rate>k__BackingField
  IL_0007: ldarg.0
  IL_0008: ldarg.2
  IL_0009: stfld 0x040013FA  // RuinaModStudio.Services.WaveOptions::<Channels>k__BackingField
  IL_000E: ldarg.0
  IL_000F: ldarg.3
  IL_0010: stfld 0x040013FB  // RuinaModStudio.Services.WaveOptions::<Format>k__BackingField
  IL_0015: ldarg.0
  IL_0016: call 0x0A000008  // System.Object::.ctor
  IL_001B: ret
.end

.method 0x06001434 RuinaModStudio.Services.WaveOptions::get_EqualityContract
.header 0x2 8 0x0
  IL_0000: ldtoken 0x02000392  // RuinaModStudio.Services.WaveOptions
  IL_0005: call 0x0A000083  // System.Type::GetTypeFromHandle
  IL_000A: ret
.end

.method 0x06001435 RuinaModStudio.Services.WaveOptions::get_Rate
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x040013F9  // RuinaModStudio.Services.WaveOptions::<Rate>k__BackingField
  IL_0006: ret
.end

.method 0x06001436 RuinaModStudio.Services.WaveOptions::set_Rate
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x040013F9  // RuinaModStudio.Services.WaveOptions::<Rate>k__BackingField
  IL_0007: ret
.end

.method 0x06001437 RuinaModStudio.Services.WaveOptions::get_Channels
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x040013FA  // RuinaModStudio.Services.WaveOptions::<Channels>k__BackingField
  IL_0006: ret
.end

.method 0x06001438 RuinaModStudio.Services.WaveOptions::set_Channels
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x040013FA  // RuinaModStudio.Services.WaveOptions::<Channels>k__BackingField
  IL_0007: ret
.end

.method 0x06001439 RuinaModStudio.Services.WaveOptions::get_Format
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x040013FB  // RuinaModStudio.Services.WaveOptions::<Format>k__BackingField
  IL_0006: ret
.end

.method 0x0600143A RuinaModStudio.Services.WaveOptions::set_Format
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x040013FB  // RuinaModStudio.Services.WaveOptions::<Format>k__BackingField
  IL_0007: ret
.end

.method 0x0600143B RuinaModStudio.Services.WaveOptions::Convert
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: ldarg.0
  IL_0002: call 0x06001435  // RuinaModStudio.Services.WaveOptions::get_Rate
  IL_0007: brfalse.s IL_0011
  IL_0009: ldarg.0
  IL_000A: call 0x06001435  // RuinaModStudio.Services.WaveOptions::get_Rate
  IL_000F: br.s IL_0017
  IL_0011: ldarg.1
  IL_0012: callvirt 0x060013C9  // RuinaModStudio.Services.WaveClip::get_Rate
  IL_0017: ldarg.0
  IL_0018: call 0x06001437  // RuinaModStudio.Services.WaveOptions::get_Channels
  IL_001D: brfalse.s IL_0027
  IL_001F: ldarg.0
  IL_0020: call 0x06001437  // RuinaModStudio.Services.WaveOptions::get_Channels
  IL_0025: br.s IL_002D
  IL_0027: ldarg.1
  IL_0028: callvirt 0x060013CB  // RuinaModStudio.Services.WaveClip::get_Channels
  IL_002D: callvirt 0x060013D9  // RuinaModStudio.Services.WaveClip::ConvertTo
  IL_0032: ret
.end

.method 0x0600143C RuinaModStudio.Services.WaveOptions::ToString
.header 0x3013 2 0x1100001c
  IL_0000: newobj 0x0A000174  // System.Text.StringBuilder::.ctor
  IL_0005: stloc.0
  IL_0006: ldloc.0
  IL_0007: ldstr 0x70026A1B  // "WaveOptions"
  IL_000C: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0011: pop
  IL_0012: ldloc.0
  IL_0013: ldstr 0x7000189D  // " { "
  IL_0018: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_001D: pop
  IL_001E: ldarg.0
  IL_001F: ldloc.0
  IL_0020: call 0x0600143D  // RuinaModStudio.Services.WaveOptions::PrintMembers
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

.method 0x0600143D RuinaModStudio.Services.WaveOptions::PrintMembers
.header 0x3013 2 0x110004e1
  IL_0000: call 0x0A000177  // System.Runtime.CompilerServices.RuntimeHelpers::EnsureSufficientExecutionStack
  IL_0005: ldarg.1
  IL_0006: ldstr 0x70026869  // "Rate = "
  IL_000B: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0010: pop
  IL_0011: ldarg.1
  IL_0012: ldarg.0
  IL_0013: call 0x06001435  // RuinaModStudio.Services.WaveOptions::get_Rate
  IL_0018: stloc.0
  IL_0019: ldloca.s 0
  IL_001B: constrained. 0x01000071  // System.Int32
  IL_0021: callvirt 0x0A00001C  // System.Object::ToString
  IL_0026: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_002B: pop
  IL_002C: ldarg.1
  IL_002D: ldstr 0x70026879  // ", Channels = "
  IL_0032: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0037: pop
  IL_0038: ldarg.1
  IL_0039: ldarg.0
  IL_003A: call 0x06001437  // RuinaModStudio.Services.WaveOptions::get_Channels
  IL_003F: stloc.0
  IL_0040: ldloca.s 0
  IL_0042: constrained. 0x01000071  // System.Int32
  IL_0048: callvirt 0x0A00001C  // System.Object::ToString
  IL_004D: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0052: pop
  IL_0053: ldarg.1
  IL_0054: ldstr 0x700227FA  // ", Format = "
  IL_0059: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_005E: pop
  IL_005F: ldarg.1
  IL_0060: ldarg.0
  IL_0061: call 0x06001439  // RuinaModStudio.Services.WaveOptions::get_Format
  IL_0066: stloc.1
  IL_0067: ldloca.s 1
  IL_0069: constrained. 0x02000436  // RuinaModStudio.Services.WaveFormat
  IL_006F: callvirt 0x0A00001C  // System.Object::ToString
  IL_0074: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0079: pop
  IL_007A: ldc.i4.1
  IL_007B: ret
.end

.method 0x0600143E RuinaModStudio.Services.WaveOptions::op_Inequality
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: call 0x0600143F  // RuinaModStudio.Services.WaveOptions::op_Equality
  IL_0007: ldc.i4.0
  IL_0008: ceq
  IL_000A: ret
.end

.method 0x0600143F RuinaModStudio.Services.WaveOptions::op_Equality
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: beq.s IL_0011
  IL_0004: ldarg.0
  IL_0005: brfalse.s IL_000F
  IL_0007: ldarg.0
  IL_0008: ldarg.1
  IL_0009: callvirt 0x06001442  // RuinaModStudio.Services.WaveOptions::Equals
  IL_000E: ret
  IL_000F: ldc.i4.0
  IL_0010: ret
  IL_0011: ldc.i4.1
  IL_0012: ret
.end

.method 0x06001440 RuinaModStudio.Services.WaveOptions::GetHashCode
.header 0x3013 3 0x0
  IL_0000: call 0x0A000179  // ::get_Default
  IL_0005: ldarg.0
  IL_0006: call 0x06001434  // RuinaModStudio.Services.WaveOptions::get_EqualityContract
  IL_000B: callvirt 0x0A00017A  // ::GetHashCode
  IL_0010: ldc.i4 -1521134295
  IL_0015: mul
  IL_0016: call 0x0A000894  // ::get_Default
  IL_001B: ldarg.0
  IL_001C: ldfld 0x040013F9  // RuinaModStudio.Services.WaveOptions::<Rate>k__BackingField
  IL_0021: callvirt 0x0A000895  // ::GetHashCode
  IL_0026: add
  IL_0027: ldc.i4 -1521134295
  IL_002C: mul
  IL_002D: call 0x0A000894  // ::get_Default
  IL_0032: ldarg.0
  IL_0033: ldfld 0x040013FA  // RuinaModStudio.Services.WaveOptions::<Channels>k__BackingField
  IL_0038: callvirt 0x0A000895  // ::GetHashCode
  IL_003D: add
  IL_003E: ldc.i4 -1521134295
  IL_0043: mul
  IL_0044: call 0x0A000BD7  // ::get_Default
  IL_0049: ldarg.0
  IL_004A: ldfld 0x040013FB  // RuinaModStudio.Services.WaveOptions::<Format>k__BackingField
  IL_004F: callvirt 0x0A000BD8  // ::GetHashCode
  IL_0054: add
  IL_0055: ret
.end

.method 0x06001441 RuinaModStudio.Services.WaveOptions::Equals
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: isinst 0x02000392  // RuinaModStudio.Services.WaveOptions
  IL_0007: call 0x06001442  // RuinaModStudio.Services.WaveOptions::Equals
  IL_000C: ret
.end

.method 0x06001442 RuinaModStudio.Services.WaveOptions::Equals
.header 0x3013 3 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: beq.s IL_0063
  IL_0004: ldarg.1
  IL_0005: brfalse.s IL_0061
  IL_0007: ldarg.0
  IL_0008: call 0x06001434  // RuinaModStudio.Services.WaveOptions::get_EqualityContract
  IL_000D: ldarg.1
  IL_000E: callvirt 0x06001434  // RuinaModStudio.Services.WaveOptions::get_EqualityContract
  IL_0013: call 0x0A00017F  // System.Type::op_Equality
  IL_0018: brfalse.s IL_0061
  IL_001A: call 0x0A000894  // ::get_Default
  IL_001F: ldarg.0
  IL_0020: ldfld 0x040013F9  // RuinaModStudio.Services.WaveOptions::<Rate>k__BackingField
  IL_0025: ldarg.1
  IL_0026: ldfld 0x040013F9  // RuinaModStudio.Services.WaveOptions::<Rate>k__BackingField
  IL_002B: callvirt 0x0A000899  // ::Equals
  IL_0030: brfalse.s IL_0061
  IL_0032: call 0x0A000894  // ::get_Default
  IL_0037: ldarg.0
  IL_0038: ldfld 0x040013FA  // RuinaModStudio.Services.WaveOptions::<Channels>k__BackingField
  IL_003D: ldarg.1
  IL_003E: ldfld 0x040013FA  // RuinaModStudio.Services.WaveOptions::<Channels>k__BackingField
  IL_0043: callvirt 0x0A000899  // ::Equals
  IL_0048: brfalse.s IL_0061
  IL_004A: call 0x0A000BD7  // ::get_Default
  IL_004F: ldarg.0
  IL_0050: ldfld 0x040013FB  // RuinaModStudio.Services.WaveOptions::<Format>k__BackingField
  IL_0055: ldarg.1
  IL_0056: ldfld 0x040013FB  // RuinaModStudio.Services.WaveOptions::<Format>k__BackingField
  IL_005B: callvirt 0x0A000BD9  // ::Equals
  IL_0060: ret
  IL_0061: ldc.i4.0
  IL_0062: ret
  IL_0063: ldc.i4.1
  IL_0064: ret
.end

.method 0x06001443 RuinaModStudio.Services.WaveOptions::<Clone>$
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: newobj 0x06001444  // RuinaModStudio.Services.WaveOptions::.ctor
  IL_0006: ret
.end

.method 0x06001444 RuinaModStudio.Services.WaveOptions::.ctor
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x0A000008  // System.Object::.ctor
  IL_0006: ldarg.0
  IL_0007: ldarg.1
  IL_0008: ldfld 0x040013F9  // RuinaModStudio.Services.WaveOptions::<Rate>k__BackingField
  IL_000D: stfld 0x040013F9  // RuinaModStudio.Services.WaveOptions::<Rate>k__BackingField
  IL_0012: ldarg.0
  IL_0013: ldarg.1
  IL_0014: ldfld 0x040013FA  // RuinaModStudio.Services.WaveOptions::<Channels>k__BackingField
  IL_0019: stfld 0x040013FA  // RuinaModStudio.Services.WaveOptions::<Channels>k__BackingField
  IL_001E: ldarg.0
  IL_001F: ldarg.1
  IL_0020: ldfld 0x040013FB  // RuinaModStudio.Services.WaveOptions::<Format>k__BackingField
  IL_0025: stfld 0x040013FB  // RuinaModStudio.Services.WaveOptions::<Format>k__BackingField
  IL_002A: ret
.end

.method 0x06001445 RuinaModStudio.Services.WaveOptions::Deconstruct
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: ldarg.0
  IL_0002: call 0x06001435  // RuinaModStudio.Services.WaveOptions::get_Rate
  IL_0007: stind.i4
  IL_0008: ldarg.2
  IL_0009: ldarg.0
  IL_000A: call 0x06001437  // RuinaModStudio.Services.WaveOptions::get_Channels
  IL_000F: stind.i4
  IL_0010: ldarg.3
  IL_0011: ldarg.0
  IL_0012: call 0x06001439  // RuinaModStudio.Services.WaveOptions::get_Format
  IL_0017: stind.i4
  IL_0018: ret
.end
