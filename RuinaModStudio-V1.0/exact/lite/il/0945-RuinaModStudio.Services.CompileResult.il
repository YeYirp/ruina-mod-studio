
.method 0x060015B4 RuinaModStudio.Services.CompileResult::.ctor
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x0400147B  // RuinaModStudio.Services.CompileResult::<Library>k__BackingField
  IL_0007: ldarg.0
  IL_0008: ldarg.2
  IL_0009: stfld 0x0400147C  // RuinaModStudio.Services.CompileResult::<Issues>k__BackingField
  IL_000E: ldarg.0
  IL_000F: ldarg.3
  IL_0010: stfld 0x0400147D  // RuinaModStudio.Services.CompileResult::<References>k__BackingField
  IL_0015: ldarg.0
  IL_0016: call 0x0A000008  // System.Object::.ctor
  IL_001B: ret
.end

.method 0x060015B5 RuinaModStudio.Services.CompileResult::get_EqualityContract
.header 0x2 8 0x0
  IL_0000: ldtoken 0x020003B1  // RuinaModStudio.Services.CompileResult
  IL_0005: call 0x0A000083  // System.Type::GetTypeFromHandle
  IL_000A: ret
.end

.method 0x060015B6 RuinaModStudio.Services.CompileResult::get_Library
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x0400147B  // RuinaModStudio.Services.CompileResult::<Library>k__BackingField
  IL_0006: ret
.end

.method 0x060015B7 RuinaModStudio.Services.CompileResult::set_Library
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x0400147B  // RuinaModStudio.Services.CompileResult::<Library>k__BackingField
  IL_0007: ret
.end

.method 0x060015B8 RuinaModStudio.Services.CompileResult::get_Issues
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x0400147C  // RuinaModStudio.Services.CompileResult::<Issues>k__BackingField
  IL_0006: ret
.end

.method 0x060015B9 RuinaModStudio.Services.CompileResult::set_Issues
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x0400147C  // RuinaModStudio.Services.CompileResult::<Issues>k__BackingField
  IL_0007: ret
.end

.method 0x060015BA RuinaModStudio.Services.CompileResult::get_References
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x0400147D  // RuinaModStudio.Services.CompileResult::<References>k__BackingField
  IL_0006: ret
.end

.method 0x060015BB RuinaModStudio.Services.CompileResult::set_References
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x0400147D  // RuinaModStudio.Services.CompileResult::<References>k__BackingField
  IL_0007: ret
.end

.method 0x060015BC RuinaModStudio.Services.CompileResult::Success
.header 0x3013 4 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x060015B6  // RuinaModStudio.Services.CompileResult::get_Library
  IL_0006: dup
  IL_0007: brtrue.s IL_004B
  IL_0009: pop
  IL_000A: ldstr 0x7000211F  // "\n"
  IL_000F: ldarg.0
  IL_0010: call 0x060015B8  // RuinaModStudio.Services.CompileResult::get_Issues
  IL_0015: ldsfld 0x0400147F  // <>c::<>9__15_0
  IL_001A: dup
  IL_001B: brtrue.s IL_0034
  IL_001D: pop
  IL_001E: ldsfld 0x0400147E  // <>c::<>9
  IL_0023: ldftn 0x060015C9  // <>c::<Success>b__15_0
  IL_0029: newobj 0x0A0000D4  // ::.ctor
  IL_002E: dup
  IL_002F: stsfld 0x0400147F  // <>c::<>9__15_0
  IL_0034: call 0x2B0005B7  // System.Linq.Enumerable::Where
  IL_0039: ldc.i4.s 16
  IL_003B: call 0x2B0005B8  // System.Linq.Enumerable::Take
  IL_0040: call 0x2B0005B9  // System.String::Join
  IL_0045: newobj 0x0A0001F7  // System.IO.InvalidDataException::.ctor
  IL_004A: throw
  IL_004B: ret
.end

.method 0x060015BD RuinaModStudio.Services.CompileResult::ToString
.header 0x3013 2 0x1100001c
  IL_0000: newobj 0x0A000174  // System.Text.StringBuilder::.ctor
  IL_0005: stloc.0
  IL_0006: ldloc.0
  IL_0007: ldstr 0x7002715B  // "CompileResult"
  IL_000C: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0011: pop
  IL_0012: ldloc.0
  IL_0013: ldstr 0x7000189D  // " { "
  IL_0018: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_001D: pop
  IL_001E: ldarg.0
  IL_001F: ldloc.0
  IL_0020: call 0x060015BE  // RuinaModStudio.Services.CompileResult::PrintMembers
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

.method 0x060015BE RuinaModStudio.Services.CompileResult::PrintMembers
.header 0x3013 2 0x0
  IL_0000: call 0x0A000177  // System.Runtime.CompilerServices.RuntimeHelpers::EnsureSufficientExecutionStack
  IL_0005: ldarg.1
  IL_0006: ldstr 0x70027177  // "Library = "
  IL_000B: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0010: pop
  IL_0011: ldarg.1
  IL_0012: ldarg.0
  IL_0013: call 0x060015B6  // RuinaModStudio.Services.CompileResult::get_Library
  IL_0018: callvirt 0x0A000178  // System.Text.StringBuilder::Append
  IL_001D: pop
  IL_001E: ldarg.1
  IL_001F: ldstr 0x700259E6  // ", Issues = "
  IL_0024: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0029: pop
  IL_002A: ldarg.1
  IL_002B: ldarg.0
  IL_002C: call 0x060015B8  // RuinaModStudio.Services.CompileResult::get_Issues
  IL_0031: callvirt 0x0A000178  // System.Text.StringBuilder::Append
  IL_0036: pop
  IL_0037: ldarg.1
  IL_0038: ldstr 0x7001F3F0  // ", References = "
  IL_003D: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0042: pop
  IL_0043: ldarg.1
  IL_0044: ldarg.0
  IL_0045: call 0x060015BA  // RuinaModStudio.Services.CompileResult::get_References
  IL_004A: callvirt 0x0A000178  // System.Text.StringBuilder::Append
  IL_004F: pop
  IL_0050: ldc.i4.1
  IL_0051: ret
.end

.method 0x060015BF RuinaModStudio.Services.CompileResult::op_Inequality
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: call 0x060015C0  // RuinaModStudio.Services.CompileResult::op_Equality
  IL_0007: ldc.i4.0
  IL_0008: ceq
  IL_000A: ret
.end

.method 0x060015C0 RuinaModStudio.Services.CompileResult::op_Equality
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: beq.s IL_0011
  IL_0004: ldarg.0
  IL_0005: brfalse.s IL_000F
  IL_0007: ldarg.0
  IL_0008: ldarg.1
  IL_0009: callvirt 0x060015C3  // RuinaModStudio.Services.CompileResult::Equals
  IL_000E: ret
  IL_000F: ldc.i4.0
  IL_0010: ret
  IL_0011: ldc.i4.1
  IL_0012: ret
.end

.method 0x060015C1 RuinaModStudio.Services.CompileResult::GetHashCode
.header 0x3013 3 0x0
  IL_0000: call 0x0A000179  // ::get_Default
  IL_0005: ldarg.0
  IL_0006: call 0x060015B5  // RuinaModStudio.Services.CompileResult::get_EqualityContract
  IL_000B: callvirt 0x0A00017A  // ::GetHashCode
  IL_0010: ldc.i4 -1521134295
  IL_0015: mul
  IL_0016: call 0x0A000A78  // ::get_Default
  IL_001B: ldarg.0
  IL_001C: ldfld 0x0400147B  // RuinaModStudio.Services.CompileResult::<Library>k__BackingField
  IL_0021: callvirt 0x0A000A79  // ::GetHashCode
  IL_0026: add
  IL_0027: ldc.i4 -1521134295
  IL_002C: mul
  IL_002D: call 0x0A000C02  // ::get_Default
  IL_0032: ldarg.0
  IL_0033: ldfld 0x0400147C  // RuinaModStudio.Services.CompileResult::<Issues>k__BackingField
  IL_0038: callvirt 0x0A000C03  // ::GetHashCode
  IL_003D: add
  IL_003E: ldc.i4 -1521134295
  IL_0043: mul
  IL_0044: call 0x0A0004E8  // ::get_Default
  IL_0049: ldarg.0
  IL_004A: ldfld 0x0400147D  // RuinaModStudio.Services.CompileResult::<References>k__BackingField
  IL_004F: callvirt 0x0A0004E9  // ::GetHashCode
  IL_0054: add
  IL_0055: ret
.end

.method 0x060015C2 RuinaModStudio.Services.CompileResult::Equals
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: isinst 0x020003B1  // RuinaModStudio.Services.CompileResult
  IL_0007: call 0x060015C3  // RuinaModStudio.Services.CompileResult::Equals
  IL_000C: ret
.end

.method 0x060015C3 RuinaModStudio.Services.CompileResult::Equals
.header 0x3013 3 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: beq.s IL_0063
  IL_0004: ldarg.1
  IL_0005: brfalse.s IL_0061
  IL_0007: ldarg.0
  IL_0008: call 0x060015B5  // RuinaModStudio.Services.CompileResult::get_EqualityContract
  IL_000D: ldarg.1
  IL_000E: callvirt 0x060015B5  // RuinaModStudio.Services.CompileResult::get_EqualityContract
  IL_0013: call 0x0A00017F  // System.Type::op_Equality
  IL_0018: brfalse.s IL_0061
  IL_001A: call 0x0A000A78  // ::get_Default
  IL_001F: ldarg.0
  IL_0020: ldfld 0x0400147B  // RuinaModStudio.Services.CompileResult::<Library>k__BackingField
  IL_0025: ldarg.1
  IL_0026: ldfld 0x0400147B  // RuinaModStudio.Services.CompileResult::<Library>k__BackingField
  IL_002B: callvirt 0x0A000A7C  // ::Equals
  IL_0030: brfalse.s IL_0061
  IL_0032: call 0x0A000C02  // ::get_Default
  IL_0037: ldarg.0
  IL_0038: ldfld 0x0400147C  // RuinaModStudio.Services.CompileResult::<Issues>k__BackingField
  IL_003D: ldarg.1
  IL_003E: ldfld 0x0400147C  // RuinaModStudio.Services.CompileResult::<Issues>k__BackingField
  IL_0043: callvirt 0x0A000C04  // ::Equals
  IL_0048: brfalse.s IL_0061
  IL_004A: call 0x0A0004E8  // ::get_Default
  IL_004F: ldarg.0
  IL_0050: ldfld 0x0400147D  // RuinaModStudio.Services.CompileResult::<References>k__BackingField
  IL_0055: ldarg.1
  IL_0056: ldfld 0x0400147D  // RuinaModStudio.Services.CompileResult::<References>k__BackingField
  IL_005B: callvirt 0x0A0004EB  // ::Equals
  IL_0060: ret
  IL_0061: ldc.i4.0
  IL_0062: ret
  IL_0063: ldc.i4.1
  IL_0064: ret
.end

.method 0x060015C4 RuinaModStudio.Services.CompileResult::<Clone>$
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: newobj 0x060015C5  // RuinaModStudio.Services.CompileResult::.ctor
  IL_0006: ret
.end

.method 0x060015C5 RuinaModStudio.Services.CompileResult::.ctor
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x0A000008  // System.Object::.ctor
  IL_0006: ldarg.0
  IL_0007: ldarg.1
  IL_0008: ldfld 0x0400147B  // RuinaModStudio.Services.CompileResult::<Library>k__BackingField
  IL_000D: stfld 0x0400147B  // RuinaModStudio.Services.CompileResult::<Library>k__BackingField
  IL_0012: ldarg.0
  IL_0013: ldarg.1
  IL_0014: ldfld 0x0400147C  // RuinaModStudio.Services.CompileResult::<Issues>k__BackingField
  IL_0019: stfld 0x0400147C  // RuinaModStudio.Services.CompileResult::<Issues>k__BackingField
  IL_001E: ldarg.0
  IL_001F: ldarg.1
  IL_0020: ldfld 0x0400147D  // RuinaModStudio.Services.CompileResult::<References>k__BackingField
  IL_0025: stfld 0x0400147D  // RuinaModStudio.Services.CompileResult::<References>k__BackingField
  IL_002A: ret
.end

.method 0x060015C6 RuinaModStudio.Services.CompileResult::Deconstruct
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: ldarg.0
  IL_0002: call 0x060015B6  // RuinaModStudio.Services.CompileResult::get_Library
  IL_0007: stind.ref
  IL_0008: ldarg.2
  IL_0009: ldarg.0
  IL_000A: call 0x060015B8  // RuinaModStudio.Services.CompileResult::get_Issues
  IL_000F: stind.ref
  IL_0010: ldarg.3
  IL_0011: ldarg.0
  IL_0012: call 0x060015BA  // RuinaModStudio.Services.CompileResult::get_References
  IL_0017: stind.ref
  IL_0018: ret
.end

.method 0x060015C7 <>c::.cctor
.header 0x2 8 0x0
  IL_0000: newobj 0x060015C8  // <>c::.ctor
  IL_0005: stsfld 0x0400147E  // <>c::<>9
  IL_000A: ret
.end
