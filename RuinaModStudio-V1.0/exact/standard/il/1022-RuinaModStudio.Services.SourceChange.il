
.method 0x0600182A RuinaModStudio.Services.SourceChange::.ctor
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x040015CA  // RuinaModStudio.Services.SourceChange::<File>k__BackingField
  IL_0007: ldarg.0
  IL_0008: ldarg.2
  IL_0009: stfld 0x040015CB  // RuinaModStudio.Services.SourceChange::<Before>k__BackingField
  IL_000E: ldarg.0
  IL_000F: ldarg.3
  IL_0010: stfld 0x040015CC  // RuinaModStudio.Services.SourceChange::<After>k__BackingField
  IL_0015: ldarg.0
  IL_0016: call 0x0A000008  // System.Object::.ctor
  IL_001B: ret
.end

.method 0x0600182B RuinaModStudio.Services.SourceChange::get_EqualityContract
.header 0x2 8 0x0
  IL_0000: ldtoken 0x020003FE  // RuinaModStudio.Services.SourceChange
  IL_0005: call 0x0A000083  // System.Type::GetTypeFromHandle
  IL_000A: ret
.end

.method 0x0600182C RuinaModStudio.Services.SourceChange::get_File
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x040015CA  // RuinaModStudio.Services.SourceChange::<File>k__BackingField
  IL_0006: ret
.end

.method 0x0600182D RuinaModStudio.Services.SourceChange::set_File
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x040015CA  // RuinaModStudio.Services.SourceChange::<File>k__BackingField
  IL_0007: ret
.end

.method 0x0600182E RuinaModStudio.Services.SourceChange::get_Before
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x040015CB  // RuinaModStudio.Services.SourceChange::<Before>k__BackingField
  IL_0006: ret
.end

.method 0x0600182F RuinaModStudio.Services.SourceChange::set_Before
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x040015CB  // RuinaModStudio.Services.SourceChange::<Before>k__BackingField
  IL_0007: ret
.end

.method 0x06001830 RuinaModStudio.Services.SourceChange::get_After
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x040015CC  // RuinaModStudio.Services.SourceChange::<After>k__BackingField
  IL_0006: ret
.end

.method 0x06001831 RuinaModStudio.Services.SourceChange::set_After
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x040015CC  // RuinaModStudio.Services.SourceChange::<After>k__BackingField
  IL_0007: ret
.end

.method 0x06001832 RuinaModStudio.Services.SourceChange::ToString
.header 0x3013 2 0x1100001c
  IL_0000: newobj 0x0A000174  // System.Text.StringBuilder::.ctor
  IL_0005: stloc.0
  IL_0006: ldloc.0
  IL_0007: ldstr 0x7002ADC0  // "SourceChange"
  IL_000C: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0011: pop
  IL_0012: ldloc.0
  IL_0013: ldstr 0x7000189D  // " { "
  IL_0018: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_001D: pop
  IL_001E: ldarg.0
  IL_001F: ldloc.0
  IL_0020: call 0x06001833  // RuinaModStudio.Services.SourceChange::PrintMembers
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

.method 0x06001833 RuinaModStudio.Services.SourceChange::PrintMembers
.header 0x3013 2 0x0
  IL_0000: call 0x0A000177  // System.Runtime.CompilerServices.RuntimeHelpers::EnsureSufficientExecutionStack
  IL_0005: ldarg.1
  IL_0006: ldstr 0x7001F3F6  // "File = "
  IL_000B: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0010: pop
  IL_0011: ldarg.1
  IL_0012: ldarg.0
  IL_0013: call 0x0600182C  // RuinaModStudio.Services.SourceChange::get_File
  IL_0018: callvirt 0x0A000178  // System.Text.StringBuilder::Append
  IL_001D: pop
  IL_001E: ldarg.1
  IL_001F: ldstr 0x7001F72E  // ", Before = "
  IL_0024: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0029: pop
  IL_002A: ldarg.1
  IL_002B: ldarg.0
  IL_002C: call 0x0600182E  // RuinaModStudio.Services.SourceChange::get_Before
  IL_0031: callvirt 0x0A000178  // System.Text.StringBuilder::Append
  IL_0036: pop
  IL_0037: ldarg.1
  IL_0038: ldstr 0x7001F746  // ", After = "
  IL_003D: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0042: pop
  IL_0043: ldarg.1
  IL_0044: ldarg.0
  IL_0045: call 0x06001830  // RuinaModStudio.Services.SourceChange::get_After
  IL_004A: callvirt 0x0A000178  // System.Text.StringBuilder::Append
  IL_004F: pop
  IL_0050: ldc.i4.1
  IL_0051: ret
.end

.method 0x06001834 RuinaModStudio.Services.SourceChange::op_Inequality
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: call 0x06001835  // RuinaModStudio.Services.SourceChange::op_Equality
  IL_0007: ldc.i4.0
  IL_0008: ceq
  IL_000A: ret
.end

.method 0x06001835 RuinaModStudio.Services.SourceChange::op_Equality
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: beq.s IL_0011
  IL_0004: ldarg.0
  IL_0005: brfalse.s IL_000F
  IL_0007: ldarg.0
  IL_0008: ldarg.1
  IL_0009: callvirt 0x06001838  // RuinaModStudio.Services.SourceChange::Equals
  IL_000E: ret
  IL_000F: ldc.i4.0
  IL_0010: ret
  IL_0011: ldc.i4.1
  IL_0012: ret
.end

.method 0x06001836 RuinaModStudio.Services.SourceChange::GetHashCode
.header 0x3013 3 0x0
  IL_0000: call 0x0A000179  // ::get_Default
  IL_0005: ldarg.0
  IL_0006: call 0x0600182B  // RuinaModStudio.Services.SourceChange::get_EqualityContract
  IL_000B: callvirt 0x0A00017A  // ::GetHashCode
  IL_0010: ldc.i4 -1521134295
  IL_0015: mul
  IL_0016: call 0x0A00017B  // ::get_Default
  IL_001B: ldarg.0
  IL_001C: ldfld 0x040015CA  // RuinaModStudio.Services.SourceChange::<File>k__BackingField
  IL_0021: callvirt 0x0A00017C  // ::GetHashCode
  IL_0026: add
  IL_0027: ldc.i4 -1521134295
  IL_002C: mul
  IL_002D: call 0x0A00017B  // ::get_Default
  IL_0032: ldarg.0
  IL_0033: ldfld 0x040015CB  // RuinaModStudio.Services.SourceChange::<Before>k__BackingField
  IL_0038: callvirt 0x0A00017C  // ::GetHashCode
  IL_003D: add
  IL_003E: ldc.i4 -1521134295
  IL_0043: mul
  IL_0044: call 0x0A00017B  // ::get_Default
  IL_0049: ldarg.0
  IL_004A: ldfld 0x040015CC  // RuinaModStudio.Services.SourceChange::<After>k__BackingField
  IL_004F: callvirt 0x0A00017C  // ::GetHashCode
  IL_0054: add
  IL_0055: ret
.end

.method 0x06001837 RuinaModStudio.Services.SourceChange::Equals
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: isinst 0x020003FE  // RuinaModStudio.Services.SourceChange
  IL_0007: call 0x06001838  // RuinaModStudio.Services.SourceChange::Equals
  IL_000C: ret
.end

.method 0x06001838 RuinaModStudio.Services.SourceChange::Equals
.header 0x3013 3 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: beq.s IL_0063
  IL_0004: ldarg.1
  IL_0005: brfalse.s IL_0061
  IL_0007: ldarg.0
  IL_0008: call 0x0600182B  // RuinaModStudio.Services.SourceChange::get_EqualityContract
  IL_000D: ldarg.1
  IL_000E: callvirt 0x0600182B  // RuinaModStudio.Services.SourceChange::get_EqualityContract
  IL_0013: call 0x0A00017F  // System.Type::op_Equality
  IL_0018: brfalse.s IL_0061
  IL_001A: call 0x0A00017B  // ::get_Default
  IL_001F: ldarg.0
  IL_0020: ldfld 0x040015CA  // RuinaModStudio.Services.SourceChange::<File>k__BackingField
  IL_0025: ldarg.1
  IL_0026: ldfld 0x040015CA  // RuinaModStudio.Services.SourceChange::<File>k__BackingField
  IL_002B: callvirt 0x0A000180  // ::Equals
  IL_0030: brfalse.s IL_0061
  IL_0032: call 0x0A00017B  // ::get_Default
  IL_0037: ldarg.0
  IL_0038: ldfld 0x040015CB  // RuinaModStudio.Services.SourceChange::<Before>k__BackingField
  IL_003D: ldarg.1
  IL_003E: ldfld 0x040015CB  // RuinaModStudio.Services.SourceChange::<Before>k__BackingField
  IL_0043: callvirt 0x0A000180  // ::Equals
  IL_0048: brfalse.s IL_0061
  IL_004A: call 0x0A00017B  // ::get_Default
  IL_004F: ldarg.0
  IL_0050: ldfld 0x040015CC  // RuinaModStudio.Services.SourceChange::<After>k__BackingField
  IL_0055: ldarg.1
  IL_0056: ldfld 0x040015CC  // RuinaModStudio.Services.SourceChange::<After>k__BackingField
  IL_005B: callvirt 0x0A000180  // ::Equals
  IL_0060: ret
  IL_0061: ldc.i4.0
  IL_0062: ret
  IL_0063: ldc.i4.1
  IL_0064: ret
.end

.method 0x06001839 RuinaModStudio.Services.SourceChange::<Clone>$
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: newobj 0x0600183A  // RuinaModStudio.Services.SourceChange::.ctor
  IL_0006: ret
.end

.method 0x0600183A RuinaModStudio.Services.SourceChange::.ctor
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x0A000008  // System.Object::.ctor
  IL_0006: ldarg.0
  IL_0007: ldarg.1
  IL_0008: ldfld 0x040015CA  // RuinaModStudio.Services.SourceChange::<File>k__BackingField
  IL_000D: stfld 0x040015CA  // RuinaModStudio.Services.SourceChange::<File>k__BackingField
  IL_0012: ldarg.0
  IL_0013: ldarg.1
  IL_0014: ldfld 0x040015CB  // RuinaModStudio.Services.SourceChange::<Before>k__BackingField
  IL_0019: stfld 0x040015CB  // RuinaModStudio.Services.SourceChange::<Before>k__BackingField
  IL_001E: ldarg.0
  IL_001F: ldarg.1
  IL_0020: ldfld 0x040015CC  // RuinaModStudio.Services.SourceChange::<After>k__BackingField
  IL_0025: stfld 0x040015CC  // RuinaModStudio.Services.SourceChange::<After>k__BackingField
  IL_002A: ret
.end

.method 0x0600183B RuinaModStudio.Services.SourceChange::Deconstruct
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: ldarg.0
  IL_0002: call 0x0600182C  // RuinaModStudio.Services.SourceChange::get_File
  IL_0007: stind.ref
  IL_0008: ldarg.2
  IL_0009: ldarg.0
  IL_000A: call 0x0600182E  // RuinaModStudio.Services.SourceChange::get_Before
  IL_000F: stind.ref
  IL_0010: ldarg.3
  IL_0011: ldarg.0
  IL_0012: call 0x06001830  // RuinaModStudio.Services.SourceChange::get_After
  IL_0017: stind.ref
  IL_0018: ret
.end
