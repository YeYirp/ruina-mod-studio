
.method 0x06001459 RuinaModStudio.Services.AssetOperation::.ctor
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x04001448  // RuinaModStudio.Services.AssetOperation::<Preview>k__BackingField
  IL_0007: ldarg.0
  IL_0008: ldarg.2
  IL_0009: stfld 0x04001449  // RuinaModStudio.Services.AssetOperation::<Commit>k__BackingField
  IL_000E: ldarg.0
  IL_000F: call 0x0A000008  // System.Object::.ctor
  IL_0014: ret
.end

.method 0x0600145A RuinaModStudio.Services.AssetOperation::get_EqualityContract
.header 0x2 8 0x0
  IL_0000: ldtoken 0x0200039D  // RuinaModStudio.Services.AssetOperation
  IL_0005: call 0x0A000083  // System.Type::GetTypeFromHandle
  IL_000A: ret
.end

.method 0x0600145B RuinaModStudio.Services.AssetOperation::get_Preview
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04001448  // RuinaModStudio.Services.AssetOperation::<Preview>k__BackingField
  IL_0006: ret
.end

.method 0x0600145C RuinaModStudio.Services.AssetOperation::set_Preview
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x04001448  // RuinaModStudio.Services.AssetOperation::<Preview>k__BackingField
  IL_0007: ret
.end

.method 0x0600145D RuinaModStudio.Services.AssetOperation::get_Commit
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04001449  // RuinaModStudio.Services.AssetOperation::<Commit>k__BackingField
  IL_0006: ret
.end

.method 0x0600145E RuinaModStudio.Services.AssetOperation::set_Commit
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x04001449  // RuinaModStudio.Services.AssetOperation::<Commit>k__BackingField
  IL_0007: ret
.end

.method 0x0600145F RuinaModStudio.Services.AssetOperation::ToString
.header 0x3013 2 0x1100001c
  IL_0000: newobj 0x0A000174  // System.Text.StringBuilder::.ctor
  IL_0005: stloc.0
  IL_0006: ldloc.0
  IL_0007: ldstr 0x7002701B  // "AssetOperation"
  IL_000C: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0011: pop
  IL_0012: ldloc.0
  IL_0013: ldstr 0x7000189D  // " { "
  IL_0018: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_001D: pop
  IL_001E: ldarg.0
  IL_001F: ldloc.0
  IL_0020: call 0x06001460  // RuinaModStudio.Services.AssetOperation::PrintMembers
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

.method 0x06001460 RuinaModStudio.Services.AssetOperation::PrintMembers
.header 0x2 8 0x0
  IL_0000: call 0x0A000177  // System.Runtime.CompilerServices.RuntimeHelpers::EnsureSufficientExecutionStack
  IL_0005: ldarg.1
  IL_0006: ldstr 0x70027039  // "Preview = "
  IL_000B: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0010: pop
  IL_0011: ldarg.1
  IL_0012: ldarg.0
  IL_0013: call 0x0600145B  // RuinaModStudio.Services.AssetOperation::get_Preview
  IL_0018: callvirt 0x0A000178  // System.Text.StringBuilder::Append
  IL_001D: pop
  IL_001E: ldarg.1
  IL_001F: ldstr 0x7002704F  // ", Commit = "
  IL_0024: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0029: pop
  IL_002A: ldarg.1
  IL_002B: ldarg.0
  IL_002C: call 0x0600145D  // RuinaModStudio.Services.AssetOperation::get_Commit
  IL_0031: callvirt 0x0A000178  // System.Text.StringBuilder::Append
  IL_0036: pop
  IL_0037: ldc.i4.1
  IL_0038: ret
.end

.method 0x06001461 RuinaModStudio.Services.AssetOperation::op_Inequality
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: call 0x06001462  // RuinaModStudio.Services.AssetOperation::op_Equality
  IL_0007: ldc.i4.0
  IL_0008: ceq
  IL_000A: ret
.end

.method 0x06001462 RuinaModStudio.Services.AssetOperation::op_Equality
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: beq.s IL_0011
  IL_0004: ldarg.0
  IL_0005: brfalse.s IL_000F
  IL_0007: ldarg.0
  IL_0008: ldarg.1
  IL_0009: callvirt 0x06001465  // RuinaModStudio.Services.AssetOperation::Equals
  IL_000E: ret
  IL_000F: ldc.i4.0
  IL_0010: ret
  IL_0011: ldc.i4.1
  IL_0012: ret
.end

.method 0x06001463 RuinaModStudio.Services.AssetOperation::GetHashCode
.header 0x2 8 0x0
  IL_0000: call 0x0A000179  // ::get_Default
  IL_0005: ldarg.0
  IL_0006: call 0x0600145A  // RuinaModStudio.Services.AssetOperation::get_EqualityContract
  IL_000B: callvirt 0x0A00017A  // ::GetHashCode
  IL_0010: ldc.i4 -1521134295
  IL_0015: mul
  IL_0016: call 0x0A000A92  // ::get_Default
  IL_001B: ldarg.0
  IL_001C: ldfld 0x04001448  // RuinaModStudio.Services.AssetOperation::<Preview>k__BackingField
  IL_0021: callvirt 0x0A000A93  // ::GetHashCode
  IL_0026: add
  IL_0027: ldc.i4 -1521134295
  IL_002C: mul
  IL_002D: call 0x0A000AA9  // ::get_Default
  IL_0032: ldarg.0
  IL_0033: ldfld 0x04001449  // RuinaModStudio.Services.AssetOperation::<Commit>k__BackingField
  IL_0038: callvirt 0x0A000AAA  // ::GetHashCode
  IL_003D: add
  IL_003E: ret
.end

.method 0x06001464 RuinaModStudio.Services.AssetOperation::Equals
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: isinst 0x0200039D  // RuinaModStudio.Services.AssetOperation
  IL_0007: call 0x06001465  // RuinaModStudio.Services.AssetOperation::Equals
  IL_000C: ret
.end

.method 0x06001465 RuinaModStudio.Services.AssetOperation::Equals
.header 0x3013 3 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: beq.s IL_004B
  IL_0004: ldarg.1
  IL_0005: brfalse.s IL_0049
  IL_0007: ldarg.0
  IL_0008: call 0x0600145A  // RuinaModStudio.Services.AssetOperation::get_EqualityContract
  IL_000D: ldarg.1
  IL_000E: callvirt 0x0600145A  // RuinaModStudio.Services.AssetOperation::get_EqualityContract
  IL_0013: call 0x0A00017F  // System.Type::op_Equality
  IL_0018: brfalse.s IL_0049
  IL_001A: call 0x0A000A92  // ::get_Default
  IL_001F: ldarg.0
  IL_0020: ldfld 0x04001448  // RuinaModStudio.Services.AssetOperation::<Preview>k__BackingField
  IL_0025: ldarg.1
  IL_0026: ldfld 0x04001448  // RuinaModStudio.Services.AssetOperation::<Preview>k__BackingField
  IL_002B: callvirt 0x0A000A94  // ::Equals
  IL_0030: brfalse.s IL_0049
  IL_0032: call 0x0A000AA9  // ::get_Default
  IL_0037: ldarg.0
  IL_0038: ldfld 0x04001449  // RuinaModStudio.Services.AssetOperation::<Commit>k__BackingField
  IL_003D: ldarg.1
  IL_003E: ldfld 0x04001449  // RuinaModStudio.Services.AssetOperation::<Commit>k__BackingField
  IL_0043: callvirt 0x0A000AAB  // ::Equals
  IL_0048: ret
  IL_0049: ldc.i4.0
  IL_004A: ret
  IL_004B: ldc.i4.1
  IL_004C: ret
.end

.method 0x06001466 RuinaModStudio.Services.AssetOperation::<Clone>$
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: newobj 0x06001467  // RuinaModStudio.Services.AssetOperation::.ctor
  IL_0006: ret
.end

.method 0x06001467 RuinaModStudio.Services.AssetOperation::.ctor
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x0A000008  // System.Object::.ctor
  IL_0006: ldarg.0
  IL_0007: ldarg.1
  IL_0008: ldfld 0x04001448  // RuinaModStudio.Services.AssetOperation::<Preview>k__BackingField
  IL_000D: stfld 0x04001448  // RuinaModStudio.Services.AssetOperation::<Preview>k__BackingField
  IL_0012: ldarg.0
  IL_0013: ldarg.1
  IL_0014: ldfld 0x04001449  // RuinaModStudio.Services.AssetOperation::<Commit>k__BackingField
  IL_0019: stfld 0x04001449  // RuinaModStudio.Services.AssetOperation::<Commit>k__BackingField
  IL_001E: ret
.end

.method 0x06001468 RuinaModStudio.Services.AssetOperation::Deconstruct
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: ldarg.0
  IL_0002: call 0x0600145B  // RuinaModStudio.Services.AssetOperation::get_Preview
  IL_0007: stind.ref
  IL_0008: ldarg.2
  IL_0009: ldarg.0
  IL_000A: call 0x0600145D  // RuinaModStudio.Services.AssetOperation::get_Commit
  IL_000F: stind.ref
  IL_0010: ret
.end
