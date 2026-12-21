
.method 0x06001554 RuinaModStudio.Services.ValidationFinding::.ctor
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x04001462  // RuinaModStudio.Services.ValidationFinding::<Severity>k__BackingField
  IL_0007: ldarg.0
  IL_0008: ldarg.2
  IL_0009: stfld 0x04001463  // RuinaModStudio.Services.ValidationFinding::<Message>k__BackingField
  IL_000E: ldarg.0
  IL_000F: ldarg.3
  IL_0010: stfld 0x04001464  // RuinaModStudio.Services.ValidationFinding::<File>k__BackingField
  IL_0015: ldarg.0
  IL_0016: ldarg.s 4
  IL_0018: stfld 0x04001465  // RuinaModStudio.Services.ValidationFinding::<Line>k__BackingField
  IL_001D: ldarg.0
  IL_001E: call 0x0A000008  // System.Object::.ctor
  IL_0023: ret
.end

.method 0x06001555 RuinaModStudio.Services.ValidationFinding::get_EqualityContract
.header 0x2 8 0x0
  IL_0000: ldtoken 0x020003AB  // RuinaModStudio.Services.ValidationFinding
  IL_0005: call 0x0A000083  // System.Type::GetTypeFromHandle
  IL_000A: ret
.end

.method 0x06001556 RuinaModStudio.Services.ValidationFinding::get_Severity
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04001462  // RuinaModStudio.Services.ValidationFinding::<Severity>k__BackingField
  IL_0006: ret
.end

.method 0x06001557 RuinaModStudio.Services.ValidationFinding::set_Severity
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x04001462  // RuinaModStudio.Services.ValidationFinding::<Severity>k__BackingField
  IL_0007: ret
.end

.method 0x06001558 RuinaModStudio.Services.ValidationFinding::get_Message
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04001463  // RuinaModStudio.Services.ValidationFinding::<Message>k__BackingField
  IL_0006: ret
.end

.method 0x06001559 RuinaModStudio.Services.ValidationFinding::set_Message
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x04001463  // RuinaModStudio.Services.ValidationFinding::<Message>k__BackingField
  IL_0007: ret
.end

.method 0x0600155A RuinaModStudio.Services.ValidationFinding::get_File
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04001464  // RuinaModStudio.Services.ValidationFinding::<File>k__BackingField
  IL_0006: ret
.end

.method 0x0600155B RuinaModStudio.Services.ValidationFinding::set_File
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x04001464  // RuinaModStudio.Services.ValidationFinding::<File>k__BackingField
  IL_0007: ret
.end

.method 0x0600155C RuinaModStudio.Services.ValidationFinding::get_Line
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04001465  // RuinaModStudio.Services.ValidationFinding::<Line>k__BackingField
  IL_0006: ret
.end

.method 0x0600155D RuinaModStudio.Services.ValidationFinding::set_Line
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x04001465  // RuinaModStudio.Services.ValidationFinding::<Line>k__BackingField
  IL_0007: ret
.end

.method 0x0600155E RuinaModStudio.Services.ValidationFinding::get_IsBlocking
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x06001556  // RuinaModStudio.Services.ValidationFinding::get_Severity
  IL_0006: ldstr 0x7001C21D  // "warning"
  IL_000B: call 0x0A0002BE  // System.String::op_Inequality
  IL_0010: ret
.end

.method 0x0600155F RuinaModStudio.Services.ValidationFinding::ToString
.header 0x3013 2 0x1100001c
  IL_0000: newobj 0x0A000174  // System.Text.StringBuilder::.ctor
  IL_0005: stloc.0
  IL_0006: ldloc.0
  IL_0007: ldstr 0x70026F67  // "ValidationFinding"
  IL_000C: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0011: pop
  IL_0012: ldloc.0
  IL_0013: ldstr 0x7000189D  // " { "
  IL_0018: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_001D: pop
  IL_001E: ldarg.0
  IL_001F: ldloc.0
  IL_0020: call 0x06001560  // RuinaModStudio.Services.ValidationFinding::PrintMembers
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

.method 0x06001560 RuinaModStudio.Services.ValidationFinding::PrintMembers
.header 0x3013 2 0x110004f1
  IL_0000: call 0x0A000177  // System.Runtime.CompilerServices.RuntimeHelpers::EnsureSufficientExecutionStack
  IL_0005: ldarg.1
  IL_0006: ldstr 0x70026F8B  // "Severity = "
  IL_000B: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0010: pop
  IL_0011: ldarg.1
  IL_0012: ldarg.0
  IL_0013: call 0x06001556  // RuinaModStudio.Services.ValidationFinding::get_Severity
  IL_0018: callvirt 0x0A000178  // System.Text.StringBuilder::Append
  IL_001D: pop
  IL_001E: ldarg.1
  IL_001F: ldstr 0x70026FA3  // ", Message = "
  IL_0024: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0029: pop
  IL_002A: ldarg.1
  IL_002B: ldarg.0
  IL_002C: call 0x06001558  // RuinaModStudio.Services.ValidationFinding::get_Message
  IL_0031: callvirt 0x0A000178  // System.Text.StringBuilder::Append
  IL_0036: pop
  IL_0037: ldarg.1
  IL_0038: ldstr 0x7001F5E6  // ", File = "
  IL_003D: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0042: pop
  IL_0043: ldarg.1
  IL_0044: ldarg.0
  IL_0045: call 0x0600155A  // RuinaModStudio.Services.ValidationFinding::get_File
  IL_004A: callvirt 0x0A000178  // System.Text.StringBuilder::Append
  IL_004F: pop
  IL_0050: ldarg.1
  IL_0051: ldstr 0x7002624A  // ", Line = "
  IL_0056: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_005B: pop
  IL_005C: ldarg.1
  IL_005D: ldarg.0
  IL_005E: call 0x0600155C  // RuinaModStudio.Services.ValidationFinding::get_Line
  IL_0063: stloc.0
  IL_0064: ldloca.s 0
  IL_0066: constrained. 0x1B000040
  IL_006C: callvirt 0x0A00001C  // System.Object::ToString
  IL_0071: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0076: pop
  IL_0077: ldarg.1
  IL_0078: ldstr 0x70026FBD  // ", IsBlocking = "
  IL_007D: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0082: pop
  IL_0083: ldarg.1
  IL_0084: ldarg.0
  IL_0085: call 0x0600155E  // RuinaModStudio.Services.ValidationFinding::get_IsBlocking
  IL_008A: stloc.1
  IL_008B: ldloca.s 1
  IL_008D: constrained. 0x010000D4  // System.Boolean
  IL_0093: callvirt 0x0A00001C  // System.Object::ToString
  IL_0098: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_009D: pop
  IL_009E: ldc.i4.1
  IL_009F: ret
.end

.method 0x06001561 RuinaModStudio.Services.ValidationFinding::op_Inequality
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: call 0x06001562  // RuinaModStudio.Services.ValidationFinding::op_Equality
  IL_0007: ldc.i4.0
  IL_0008: ceq
  IL_000A: ret
.end

.method 0x06001562 RuinaModStudio.Services.ValidationFinding::op_Equality
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: beq.s IL_0011
  IL_0004: ldarg.0
  IL_0005: brfalse.s IL_000F
  IL_0007: ldarg.0
  IL_0008: ldarg.1
  IL_0009: callvirt 0x06001565  // RuinaModStudio.Services.ValidationFinding::Equals
  IL_000E: ret
  IL_000F: ldc.i4.0
  IL_0010: ret
  IL_0011: ldc.i4.1
  IL_0012: ret
.end

.method 0x06001563 RuinaModStudio.Services.ValidationFinding::GetHashCode
.header 0x3013 3 0x0
  IL_0000: call 0x0A000179  // ::get_Default
  IL_0005: ldarg.0
  IL_0006: call 0x06001555  // RuinaModStudio.Services.ValidationFinding::get_EqualityContract
  IL_000B: callvirt 0x0A00017A  // ::GetHashCode
  IL_0010: ldc.i4 -1521134295
  IL_0015: mul
  IL_0016: call 0x0A00017B  // ::get_Default
  IL_001B: ldarg.0
  IL_001C: ldfld 0x04001462  // RuinaModStudio.Services.ValidationFinding::<Severity>k__BackingField
  IL_0021: callvirt 0x0A00017C  // ::GetHashCode
  IL_0026: add
  IL_0027: ldc.i4 -1521134295
  IL_002C: mul
  IL_002D: call 0x0A00017B  // ::get_Default
  IL_0032: ldarg.0
  IL_0033: ldfld 0x04001463  // RuinaModStudio.Services.ValidationFinding::<Message>k__BackingField
  IL_0038: callvirt 0x0A00017C  // ::GetHashCode
  IL_003D: add
  IL_003E: ldc.i4 -1521134295
  IL_0043: mul
  IL_0044: call 0x0A00017B  // ::get_Default
  IL_0049: ldarg.0
  IL_004A: ldfld 0x04001464  // RuinaModStudio.Services.ValidationFinding::<File>k__BackingField
  IL_004F: callvirt 0x0A00017C  // ::GetHashCode
  IL_0054: add
  IL_0055: ldc.i4 -1521134295
  IL_005A: mul
  IL_005B: call 0x0A000B40  // ::get_Default
  IL_0060: ldarg.0
  IL_0061: ldfld 0x04001465  // RuinaModStudio.Services.ValidationFinding::<Line>k__BackingField
  IL_0066: callvirt 0x0A000B41  // ::GetHashCode
  IL_006B: add
  IL_006C: ret
.end

.method 0x06001564 RuinaModStudio.Services.ValidationFinding::Equals
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: isinst 0x020003AB  // RuinaModStudio.Services.ValidationFinding
  IL_0007: call 0x06001565  // RuinaModStudio.Services.ValidationFinding::Equals
  IL_000C: ret
.end

.method 0x06001565 RuinaModStudio.Services.ValidationFinding::Equals
.header 0x3013 3 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: beq.s IL_007B
  IL_0004: ldarg.1
  IL_0005: brfalse.s IL_0079
  IL_0007: ldarg.0
  IL_0008: call 0x06001555  // RuinaModStudio.Services.ValidationFinding::get_EqualityContract
  IL_000D: ldarg.1
  IL_000E: callvirt 0x06001555  // RuinaModStudio.Services.ValidationFinding::get_EqualityContract
  IL_0013: call 0x0A00017F  // System.Type::op_Equality
  IL_0018: brfalse.s IL_0079
  IL_001A: call 0x0A00017B  // ::get_Default
  IL_001F: ldarg.0
  IL_0020: ldfld 0x04001462  // RuinaModStudio.Services.ValidationFinding::<Severity>k__BackingField
  IL_0025: ldarg.1
  IL_0026: ldfld 0x04001462  // RuinaModStudio.Services.ValidationFinding::<Severity>k__BackingField
  IL_002B: callvirt 0x0A000180  // ::Equals
  IL_0030: brfalse.s IL_0079
  IL_0032: call 0x0A00017B  // ::get_Default
  IL_0037: ldarg.0
  IL_0038: ldfld 0x04001463  // RuinaModStudio.Services.ValidationFinding::<Message>k__BackingField
  IL_003D: ldarg.1
  IL_003E: ldfld 0x04001463  // RuinaModStudio.Services.ValidationFinding::<Message>k__BackingField
  IL_0043: callvirt 0x0A000180  // ::Equals
  IL_0048: brfalse.s IL_0079
  IL_004A: call 0x0A00017B  // ::get_Default
  IL_004F: ldarg.0
  IL_0050: ldfld 0x04001464  // RuinaModStudio.Services.ValidationFinding::<File>k__BackingField
  IL_0055: ldarg.1
  IL_0056: ldfld 0x04001464  // RuinaModStudio.Services.ValidationFinding::<File>k__BackingField
  IL_005B: callvirt 0x0A000180  // ::Equals
  IL_0060: brfalse.s IL_0079
  IL_0062: call 0x0A000B40  // ::get_Default
  IL_0067: ldarg.0
  IL_0068: ldfld 0x04001465  // RuinaModStudio.Services.ValidationFinding::<Line>k__BackingField
  IL_006D: ldarg.1
  IL_006E: ldfld 0x04001465  // RuinaModStudio.Services.ValidationFinding::<Line>k__BackingField
  IL_0073: callvirt 0x0A000B45  // ::Equals
  IL_0078: ret
  IL_0079: ldc.i4.0
  IL_007A: ret
  IL_007B: ldc.i4.1
  IL_007C: ret
.end

.method 0x06001566 RuinaModStudio.Services.ValidationFinding::<Clone>$
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: newobj 0x06001567  // RuinaModStudio.Services.ValidationFinding::.ctor
  IL_0006: ret
.end

.method 0x06001567 RuinaModStudio.Services.ValidationFinding::.ctor
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x0A000008  // System.Object::.ctor
  IL_0006: ldarg.0
  IL_0007: ldarg.1
  IL_0008: ldfld 0x04001462  // RuinaModStudio.Services.ValidationFinding::<Severity>k__BackingField
  IL_000D: stfld 0x04001462  // RuinaModStudio.Services.ValidationFinding::<Severity>k__BackingField
  IL_0012: ldarg.0
  IL_0013: ldarg.1
  IL_0014: ldfld 0x04001463  // RuinaModStudio.Services.ValidationFinding::<Message>k__BackingField
  IL_0019: stfld 0x04001463  // RuinaModStudio.Services.ValidationFinding::<Message>k__BackingField
  IL_001E: ldarg.0
  IL_001F: ldarg.1
  IL_0020: ldfld 0x04001464  // RuinaModStudio.Services.ValidationFinding::<File>k__BackingField
  IL_0025: stfld 0x04001464  // RuinaModStudio.Services.ValidationFinding::<File>k__BackingField
  IL_002A: ldarg.0
  IL_002B: ldarg.1
  IL_002C: ldfld 0x04001465  // RuinaModStudio.Services.ValidationFinding::<Line>k__BackingField
  IL_0031: stfld 0x04001465  // RuinaModStudio.Services.ValidationFinding::<Line>k__BackingField
  IL_0036: ret
.end

.method 0x06001568 RuinaModStudio.Services.ValidationFinding::Deconstruct
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: ldarg.0
  IL_0002: call 0x06001556  // RuinaModStudio.Services.ValidationFinding::get_Severity
  IL_0007: stind.ref
  IL_0008: ldarg.2
  IL_0009: ldarg.0
  IL_000A: call 0x06001558  // RuinaModStudio.Services.ValidationFinding::get_Message
  IL_000F: stind.ref
  IL_0010: ldarg.3
  IL_0011: ldarg.0
  IL_0012: call 0x0600155A  // RuinaModStudio.Services.ValidationFinding::get_File
  IL_0017: stind.ref
  IL_0018: ldarg.s 4
  IL_001A: ldarg.0
  IL_001B: call 0x0600155C  // RuinaModStudio.Services.ValidationFinding::get_Line
  IL_0020: stobj 0x1B000040
  IL_0025: ret
.end
