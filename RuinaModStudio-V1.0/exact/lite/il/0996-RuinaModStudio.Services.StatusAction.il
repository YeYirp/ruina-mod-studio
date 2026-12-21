
.method 0x0600176A RuinaModStudio.Services.StatusAction::.ctor
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x04001549  // RuinaModStudio.Services.StatusAction::<Op>k__BackingField
  IL_0007: ldarg.0
  IL_0008: ldarg.2
  IL_0009: stfld 0x0400154A  // RuinaModStudio.Services.StatusAction::<Value>k__BackingField
  IL_000E: ldarg.0
  IL_000F: call 0x0A000008  // System.Object::.ctor
  IL_0014: ret
.end

.method 0x0600176B RuinaModStudio.Services.StatusAction::get_EqualityContract
.header 0x2 8 0x0
  IL_0000: ldtoken 0x020003E4  // RuinaModStudio.Services.StatusAction
  IL_0005: call 0x0A000083  // System.Type::GetTypeFromHandle
  IL_000A: ret
.end

.method 0x0600176C RuinaModStudio.Services.StatusAction::get_Op
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04001549  // RuinaModStudio.Services.StatusAction::<Op>k__BackingField
  IL_0006: ret
.end

.method 0x0600176D RuinaModStudio.Services.StatusAction::set_Op
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x04001549  // RuinaModStudio.Services.StatusAction::<Op>k__BackingField
  IL_0007: ret
.end

.method 0x0600176E RuinaModStudio.Services.StatusAction::get_Value
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x0400154A  // RuinaModStudio.Services.StatusAction::<Value>k__BackingField
  IL_0006: ret
.end

.method 0x0600176F RuinaModStudio.Services.StatusAction::set_Value
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x0400154A  // RuinaModStudio.Services.StatusAction::<Value>k__BackingField
  IL_0007: ret
.end

.method 0x06001770 RuinaModStudio.Services.StatusAction::get_Extra
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x0400154B  // RuinaModStudio.Services.StatusAction::<Extra>k__BackingField
  IL_0006: ret
.end

.method 0x06001771 RuinaModStudio.Services.StatusAction::set_Extra
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x0400154B  // RuinaModStudio.Services.StatusAction::<Extra>k__BackingField
  IL_0007: ret
.end

.method 0x06001772 RuinaModStudio.Services.StatusAction::Code
.header 0x3013 15 0x0
  IL_0000: ldstr 0x7000211F  // "\n"
  IL_0005: ldc.i4.1
  IL_0006: newarr 0x0200036A  // RuinaModStudio.Services.FlowNode
  IL_000B: dup
  IL_000C: ldc.i4.0
  IL_000D: ldarg.0
  IL_000E: call 0x0600176C  // RuinaModStudio.Services.StatusAction::get_Op
  IL_0013: ldarg.0
  IL_0014: call 0x0600176E  // RuinaModStudio.Services.StatusAction::get_Value
  IL_0019: ldnull
  IL_001A: ldnull
  IL_001B: ldstr 0x700012C1  // ""
  IL_0020: ldstr 0x700012C1  // ""
  IL_0025: ldstr 0x700012C1  // ""
  IL_002A: ldc.i4.0
  IL_002B: ldc.i4.0
  IL_002C: ldc.i4.m1
  IL_002D: ldc.i4.m1
  IL_002E: newobj 0x06001249  // RuinaModStudio.Services.FlowNode::.ctor
  IL_0033: stelem.ref
  IL_0034: ldstr 0x70029446  // "        "
  IL_0039: ldstr 0x70022A5A  // "owner"
  IL_003E: ldstr 0x70029458  // "null"
  IL_0043: call 0x06001272  // RuinaModStudio.Services.FlowNode::Code
  IL_0048: call 0x0A0001EE  // System.String::Join
  IL_004D: ret
.end

.method 0x06001773 RuinaModStudio.Services.StatusAction::ToString
.header 0x3013 2 0x1100001c
  IL_0000: newobj 0x0A000174  // System.Text.StringBuilder::.ctor
  IL_0005: stloc.0
  IL_0006: ldloc.0
  IL_0007: ldstr 0x70029462  // "StatusAction"
  IL_000C: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0011: pop
  IL_0012: ldloc.0
  IL_0013: ldstr 0x7000189D  // " { "
  IL_0018: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_001D: pop
  IL_001E: ldarg.0
  IL_001F: ldloc.0
  IL_0020: call 0x06001774  // RuinaModStudio.Services.StatusAction::PrintMembers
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

.method 0x06001774 RuinaModStudio.Services.StatusAction::PrintMembers
.header 0x3013 2 0x11000020
  IL_0000: call 0x0A000177  // System.Runtime.CompilerServices.RuntimeHelpers::EnsureSufficientExecutionStack
  IL_0005: ldarg.1
  IL_0006: ldstr 0x70022BC6  // "Op = "
  IL_000B: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0010: pop
  IL_0011: ldarg.1
  IL_0012: ldarg.0
  IL_0013: call 0x0600176C  // RuinaModStudio.Services.StatusAction::get_Op
  IL_0018: stloc.0
  IL_0019: ldloca.s 0
  IL_001B: constrained. 0x01000071  // System.Int32
  IL_0021: callvirt 0x0A00001C  // System.Object::ToString
  IL_0026: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_002B: pop
  IL_002C: ldarg.1
  IL_002D: ldstr 0x70022706  // ", Value = "
  IL_0032: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0037: pop
  IL_0038: ldarg.1
  IL_0039: ldarg.0
  IL_003A: call 0x0600176E  // RuinaModStudio.Services.StatusAction::get_Value
  IL_003F: stloc.0
  IL_0040: ldloca.s 0
  IL_0042: constrained. 0x01000071  // System.Int32
  IL_0048: callvirt 0x0A00001C  // System.Object::ToString
  IL_004D: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0052: pop
  IL_0053: ldarg.1
  IL_0054: ldstr 0x700187F6  // ", Extra = "
  IL_0059: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_005E: pop
  IL_005F: ldarg.1
  IL_0060: ldarg.0
  IL_0061: call 0x06001770  // RuinaModStudio.Services.StatusAction::get_Extra
  IL_0066: callvirt 0x0A000178  // System.Text.StringBuilder::Append
  IL_006B: pop
  IL_006C: ldc.i4.1
  IL_006D: ret
.end

.method 0x06001775 RuinaModStudio.Services.StatusAction::op_Inequality
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: call 0x06001776  // RuinaModStudio.Services.StatusAction::op_Equality
  IL_0007: ldc.i4.0
  IL_0008: ceq
  IL_000A: ret
.end

.method 0x06001776 RuinaModStudio.Services.StatusAction::op_Equality
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: beq.s IL_0011
  IL_0004: ldarg.0
  IL_0005: brfalse.s IL_000F
  IL_0007: ldarg.0
  IL_0008: ldarg.1
  IL_0009: callvirt 0x06001779  // RuinaModStudio.Services.StatusAction::Equals
  IL_000E: ret
  IL_000F: ldc.i4.0
  IL_0010: ret
  IL_0011: ldc.i4.1
  IL_0012: ret
.end

.method 0x06001777 RuinaModStudio.Services.StatusAction::GetHashCode
.header 0x3013 3 0x0
  IL_0000: call 0x0A000179  // ::get_Default
  IL_0005: ldarg.0
  IL_0006: call 0x0600176B  // RuinaModStudio.Services.StatusAction::get_EqualityContract
  IL_000B: callvirt 0x0A00017A  // ::GetHashCode
  IL_0010: ldc.i4 -1521134295
  IL_0015: mul
  IL_0016: call 0x0A000894  // ::get_Default
  IL_001B: ldarg.0
  IL_001C: ldfld 0x04001549  // RuinaModStudio.Services.StatusAction::<Op>k__BackingField
  IL_0021: callvirt 0x0A000895  // ::GetHashCode
  IL_0026: add
  IL_0027: ldc.i4 -1521134295
  IL_002C: mul
  IL_002D: call 0x0A000894  // ::get_Default
  IL_0032: ldarg.0
  IL_0033: ldfld 0x0400154A  // RuinaModStudio.Services.StatusAction::<Value>k__BackingField
  IL_0038: callvirt 0x0A000895  // ::GetHashCode
  IL_003D: add
  IL_003E: ldc.i4 -1521134295
  IL_0043: mul
  IL_0044: call 0x0A000B4E  // ::get_Default
  IL_0049: ldarg.0
  IL_004A: ldfld 0x0400154B  // RuinaModStudio.Services.StatusAction::<Extra>k__BackingField
  IL_004F: callvirt 0x0A000B4F  // ::GetHashCode
  IL_0054: add
  IL_0055: ret
.end

.method 0x06001778 RuinaModStudio.Services.StatusAction::Equals
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: isinst 0x020003E4  // RuinaModStudio.Services.StatusAction
  IL_0007: call 0x06001779  // RuinaModStudio.Services.StatusAction::Equals
  IL_000C: ret
.end

.method 0x06001779 RuinaModStudio.Services.StatusAction::Equals
.header 0x3013 3 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: beq.s IL_0063
  IL_0004: ldarg.1
  IL_0005: brfalse.s IL_0061
  IL_0007: ldarg.0
  IL_0008: call 0x0600176B  // RuinaModStudio.Services.StatusAction::get_EqualityContract
  IL_000D: ldarg.1
  IL_000E: callvirt 0x0600176B  // RuinaModStudio.Services.StatusAction::get_EqualityContract
  IL_0013: call 0x0A00017F  // System.Type::op_Equality
  IL_0018: brfalse.s IL_0061
  IL_001A: call 0x0A000894  // ::get_Default
  IL_001F: ldarg.0
  IL_0020: ldfld 0x04001549  // RuinaModStudio.Services.StatusAction::<Op>k__BackingField
  IL_0025: ldarg.1
  IL_0026: ldfld 0x04001549  // RuinaModStudio.Services.StatusAction::<Op>k__BackingField
  IL_002B: callvirt 0x0A000899  // ::Equals
  IL_0030: brfalse.s IL_0061
  IL_0032: call 0x0A000894  // ::get_Default
  IL_0037: ldarg.0
  IL_0038: ldfld 0x0400154A  // RuinaModStudio.Services.StatusAction::<Value>k__BackingField
  IL_003D: ldarg.1
  IL_003E: ldfld 0x0400154A  // RuinaModStudio.Services.StatusAction::<Value>k__BackingField
  IL_0043: callvirt 0x0A000899  // ::Equals
  IL_0048: brfalse.s IL_0061
  IL_004A: call 0x0A000B4E  // ::get_Default
  IL_004F: ldarg.0
  IL_0050: ldfld 0x0400154B  // RuinaModStudio.Services.StatusAction::<Extra>k__BackingField
  IL_0055: ldarg.1
  IL_0056: ldfld 0x0400154B  // RuinaModStudio.Services.StatusAction::<Extra>k__BackingField
  IL_005B: callvirt 0x0A000B51  // ::Equals
  IL_0060: ret
  IL_0061: ldc.i4.0
  IL_0062: ret
  IL_0063: ldc.i4.1
  IL_0064: ret
.end

.method 0x0600177A RuinaModStudio.Services.StatusAction::<Clone>$
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: newobj 0x0600177B  // RuinaModStudio.Services.StatusAction::.ctor
  IL_0006: ret
.end

.method 0x0600177B RuinaModStudio.Services.StatusAction::.ctor
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x0A000008  // System.Object::.ctor
  IL_0006: ldarg.0
  IL_0007: ldarg.1
  IL_0008: ldfld 0x04001549  // RuinaModStudio.Services.StatusAction::<Op>k__BackingField
  IL_000D: stfld 0x04001549  // RuinaModStudio.Services.StatusAction::<Op>k__BackingField
  IL_0012: ldarg.0
  IL_0013: ldarg.1
  IL_0014: ldfld 0x0400154A  // RuinaModStudio.Services.StatusAction::<Value>k__BackingField
  IL_0019: stfld 0x0400154A  // RuinaModStudio.Services.StatusAction::<Value>k__BackingField
  IL_001E: ldarg.0
  IL_001F: ldarg.1
  IL_0020: ldfld 0x0400154B  // RuinaModStudio.Services.StatusAction::<Extra>k__BackingField
  IL_0025: stfld 0x0400154B  // RuinaModStudio.Services.StatusAction::<Extra>k__BackingField
  IL_002A: ret
.end

.method 0x0600177C RuinaModStudio.Services.StatusAction::Deconstruct
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: ldarg.0
  IL_0002: call 0x0600176C  // RuinaModStudio.Services.StatusAction::get_Op
  IL_0007: stind.i4
  IL_0008: ldarg.2
  IL_0009: ldarg.0
  IL_000A: call 0x0600176E  // RuinaModStudio.Services.StatusAction::get_Value
  IL_000F: stind.i4
  IL_0010: ret
.end
