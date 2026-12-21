
.method 0x06001717 RuinaModStudio.Services.ProjectSearchHit::.ctor
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x04001546  // RuinaModStudio.Services.ProjectSearchHit::<RelativePath>k__BackingField
  IL_0007: ldarg.0
  IL_0008: ldarg.2
  IL_0009: stfld 0x04001547  // RuinaModStudio.Services.ProjectSearchHit::<Line>k__BackingField
  IL_000E: ldarg.0
  IL_000F: ldarg.3
  IL_0010: stfld 0x04001548  // RuinaModStudio.Services.ProjectSearchHit::<Column>k__BackingField
  IL_0015: ldarg.0
  IL_0016: ldarg.s 4
  IL_0018: stfld 0x04001549  // RuinaModStudio.Services.ProjectSearchHit::<Before>k__BackingField
  IL_001D: ldarg.0
  IL_001E: ldarg.s 5
  IL_0020: stfld 0x0400154A  // RuinaModStudio.Services.ProjectSearchHit::<Match>k__BackingField
  IL_0025: ldarg.0
  IL_0026: ldarg.s 6
  IL_0028: stfld 0x0400154B  // RuinaModStudio.Services.ProjectSearchHit::<After>k__BackingField
  IL_002D: ldarg.0
  IL_002E: call 0x0A000008  // System.Object::.ctor
  IL_0033: ret
.end

.method 0x06001718 RuinaModStudio.Services.ProjectSearchHit::get_EqualityContract
.header 0x2 8 0x0
  IL_0000: ldtoken 0x020003E5  // RuinaModStudio.Services.ProjectSearchHit
  IL_0005: call 0x0A000083  // System.Type::GetTypeFromHandle
  IL_000A: ret
.end

.method 0x06001719 RuinaModStudio.Services.ProjectSearchHit::get_RelativePath
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04001546  // RuinaModStudio.Services.ProjectSearchHit::<RelativePath>k__BackingField
  IL_0006: ret
.end

.method 0x0600171A RuinaModStudio.Services.ProjectSearchHit::set_RelativePath
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x04001546  // RuinaModStudio.Services.ProjectSearchHit::<RelativePath>k__BackingField
  IL_0007: ret
.end

.method 0x0600171B RuinaModStudio.Services.ProjectSearchHit::get_Line
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04001547  // RuinaModStudio.Services.ProjectSearchHit::<Line>k__BackingField
  IL_0006: ret
.end

.method 0x0600171C RuinaModStudio.Services.ProjectSearchHit::set_Line
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x04001547  // RuinaModStudio.Services.ProjectSearchHit::<Line>k__BackingField
  IL_0007: ret
.end

.method 0x0600171D RuinaModStudio.Services.ProjectSearchHit::get_Column
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04001548  // RuinaModStudio.Services.ProjectSearchHit::<Column>k__BackingField
  IL_0006: ret
.end

.method 0x0600171E RuinaModStudio.Services.ProjectSearchHit::set_Column
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x04001548  // RuinaModStudio.Services.ProjectSearchHit::<Column>k__BackingField
  IL_0007: ret
.end

.method 0x0600171F RuinaModStudio.Services.ProjectSearchHit::get_Before
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04001549  // RuinaModStudio.Services.ProjectSearchHit::<Before>k__BackingField
  IL_0006: ret
.end

.method 0x06001720 RuinaModStudio.Services.ProjectSearchHit::set_Before
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x04001549  // RuinaModStudio.Services.ProjectSearchHit::<Before>k__BackingField
  IL_0007: ret
.end

.method 0x06001721 RuinaModStudio.Services.ProjectSearchHit::get_Match
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x0400154A  // RuinaModStudio.Services.ProjectSearchHit::<Match>k__BackingField
  IL_0006: ret
.end

.method 0x06001722 RuinaModStudio.Services.ProjectSearchHit::set_Match
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x0400154A  // RuinaModStudio.Services.ProjectSearchHit::<Match>k__BackingField
  IL_0007: ret
.end

.method 0x06001723 RuinaModStudio.Services.ProjectSearchHit::get_After
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x0400154B  // RuinaModStudio.Services.ProjectSearchHit::<After>k__BackingField
  IL_0006: ret
.end

.method 0x06001724 RuinaModStudio.Services.ProjectSearchHit::set_After
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x0400154B  // RuinaModStudio.Services.ProjectSearchHit::<After>k__BackingField
  IL_0007: ret
.end

.method 0x06001725 RuinaModStudio.Services.ProjectSearchHit::get_Location
.header 0x3013 3 0x11000012
  IL_0000: ldloca.s 0
  IL_0002: ldc.i4.s 11
  IL_0004: ldc.i4.2
  IL_0005: call 0x0A0000C7  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::.ctor
  IL_000A: ldloca.s 0
  IL_000C: ldstr 0x700018F7  // "第 "
  IL_0011: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_0016: ldloca.s 0
  IL_0018: ldarg.0
  IL_0019: call 0x0600171B  // RuinaModStudio.Services.ProjectSearchHit::get_Line
  IL_001E: call 0x2B000006  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_0023: ldloca.s 0
  IL_0025: ldstr 0x70029612  // " 行 · 第 "
  IL_002A: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_002F: ldloca.s 0
  IL_0031: ldarg.0
  IL_0032: call 0x0600171D  // RuinaModStudio.Services.ProjectSearchHit::get_Column
  IL_0037: call 0x2B000006  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_003C: ldloca.s 0
  IL_003E: ldstr 0x70029622  // " 列"
  IL_0043: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_0048: ldloca.s 0
  IL_004A: call 0x0A0000CE  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::ToStringAndClear
  IL_004F: ret
.end

.method 0x06001726 RuinaModStudio.Services.ProjectSearchHit::ToString
.header 0x3013 2 0x1100001c
  IL_0000: newobj 0x0A000174  // System.Text.StringBuilder::.ctor
  IL_0005: stloc.0
  IL_0006: ldloc.0
  IL_0007: ldstr 0x70029628  // "ProjectSearchHit"
  IL_000C: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0011: pop
  IL_0012: ldloc.0
  IL_0013: ldstr 0x7000189D  // " { "
  IL_0018: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_001D: pop
  IL_001E: ldarg.0
  IL_001F: ldloc.0
  IL_0020: call 0x06001727  // RuinaModStudio.Services.ProjectSearchHit::PrintMembers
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

.method 0x06001727 RuinaModStudio.Services.ProjectSearchHit::PrintMembers
.header 0x3013 2 0x11000020
  IL_0000: call 0x0A000177  // System.Runtime.CompilerServices.RuntimeHelpers::EnsureSufficientExecutionStack
  IL_0005: ldarg.1
  IL_0006: ldstr 0x7001F70E  // "RelativePath = "
  IL_000B: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0010: pop
  IL_0011: ldarg.1
  IL_0012: ldarg.0
  IL_0013: call 0x06001719  // RuinaModStudio.Services.ProjectSearchHit::get_RelativePath
  IL_0018: callvirt 0x0A000178  // System.Text.StringBuilder::Append
  IL_001D: pop
  IL_001E: ldarg.1
  IL_001F: ldstr 0x70026896  // ", Line = "
  IL_0024: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0029: pop
  IL_002A: ldarg.1
  IL_002B: ldarg.0
  IL_002C: call 0x0600171B  // RuinaModStudio.Services.ProjectSearchHit::get_Line
  IL_0031: stloc.0
  IL_0032: ldloca.s 0
  IL_0034: constrained. 0x01000071  // System.Int32
  IL_003A: callvirt 0x0A00001C  // System.Object::ToString
  IL_003F: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0044: pop
  IL_0045: ldarg.1
  IL_0046: ldstr 0x7002778F  // ", Column = "
  IL_004B: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0050: pop
  IL_0051: ldarg.1
  IL_0052: ldarg.0
  IL_0053: call 0x0600171D  // RuinaModStudio.Services.ProjectSearchHit::get_Column
  IL_0058: stloc.0
  IL_0059: ldloca.s 0
  IL_005B: constrained. 0x01000071  // System.Int32
  IL_0061: callvirt 0x0A00001C  // System.Object::ToString
  IL_0066: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_006B: pop
  IL_006C: ldarg.1
  IL_006D: ldstr 0x7001F72E  // ", Before = "
  IL_0072: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0077: pop
  IL_0078: ldarg.1
  IL_0079: ldarg.0
  IL_007A: call 0x0600171F  // RuinaModStudio.Services.ProjectSearchHit::get_Before
  IL_007F: callvirt 0x0A000178  // System.Text.StringBuilder::Append
  IL_0084: pop
  IL_0085: ldarg.1
  IL_0086: ldstr 0x7002964A  // ", Match = "
  IL_008B: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0090: pop
  IL_0091: ldarg.1
  IL_0092: ldarg.0
  IL_0093: call 0x06001721  // RuinaModStudio.Services.ProjectSearchHit::get_Match
  IL_0098: callvirt 0x0A000178  // System.Text.StringBuilder::Append
  IL_009D: pop
  IL_009E: ldarg.1
  IL_009F: ldstr 0x7001F746  // ", After = "
  IL_00A4: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_00A9: pop
  IL_00AA: ldarg.1
  IL_00AB: ldarg.0
  IL_00AC: call 0x06001723  // RuinaModStudio.Services.ProjectSearchHit::get_After
  IL_00B1: callvirt 0x0A000178  // System.Text.StringBuilder::Append
  IL_00B6: pop
  IL_00B7: ldarg.1
  IL_00B8: ldstr 0x70029660  // ", Location = "
  IL_00BD: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_00C2: pop
  IL_00C3: ldarg.1
  IL_00C4: ldarg.0
  IL_00C5: call 0x06001725  // RuinaModStudio.Services.ProjectSearchHit::get_Location
  IL_00CA: callvirt 0x0A000178  // System.Text.StringBuilder::Append
  IL_00CF: pop
  IL_00D0: ldc.i4.1
  IL_00D1: ret
.end

.method 0x06001728 RuinaModStudio.Services.ProjectSearchHit::op_Inequality
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: call 0x06001729  // RuinaModStudio.Services.ProjectSearchHit::op_Equality
  IL_0007: ldc.i4.0
  IL_0008: ceq
  IL_000A: ret
.end

.method 0x06001729 RuinaModStudio.Services.ProjectSearchHit::op_Equality
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: beq.s IL_0011
  IL_0004: ldarg.0
  IL_0005: brfalse.s IL_000F
  IL_0007: ldarg.0
  IL_0008: ldarg.1
  IL_0009: callvirt 0x0600172C  // RuinaModStudio.Services.ProjectSearchHit::Equals
  IL_000E: ret
  IL_000F: ldc.i4.0
  IL_0010: ret
  IL_0011: ldc.i4.1
  IL_0012: ret
.end

.method 0x0600172A RuinaModStudio.Services.ProjectSearchHit::GetHashCode
.header 0x3013 3 0x0
  IL_0000: call 0x0A000179  // ::get_Default
  IL_0005: ldarg.0
  IL_0006: call 0x06001718  // RuinaModStudio.Services.ProjectSearchHit::get_EqualityContract
  IL_000B: callvirt 0x0A00017A  // ::GetHashCode
  IL_0010: ldc.i4 -1521134295
  IL_0015: mul
  IL_0016: call 0x0A00017B  // ::get_Default
  IL_001B: ldarg.0
  IL_001C: ldfld 0x04001546  // RuinaModStudio.Services.ProjectSearchHit::<RelativePath>k__BackingField
  IL_0021: callvirt 0x0A00017C  // ::GetHashCode
  IL_0026: add
  IL_0027: ldc.i4 -1521134295
  IL_002C: mul
  IL_002D: call 0x0A0008B6  // ::get_Default
  IL_0032: ldarg.0
  IL_0033: ldfld 0x04001547  // RuinaModStudio.Services.ProjectSearchHit::<Line>k__BackingField
  IL_0038: callvirt 0x0A0008B7  // ::GetHashCode
  IL_003D: add
  IL_003E: ldc.i4 -1521134295
  IL_0043: mul
  IL_0044: call 0x0A0008B6  // ::get_Default
  IL_0049: ldarg.0
  IL_004A: ldfld 0x04001548  // RuinaModStudio.Services.ProjectSearchHit::<Column>k__BackingField
  IL_004F: callvirt 0x0A0008B7  // ::GetHashCode
  IL_0054: add
  IL_0055: ldc.i4 -1521134295
  IL_005A: mul
  IL_005B: call 0x0A00017B  // ::get_Default
  IL_0060: ldarg.0
  IL_0061: ldfld 0x04001549  // RuinaModStudio.Services.ProjectSearchHit::<Before>k__BackingField
  IL_0066: callvirt 0x0A00017C  // ::GetHashCode
  IL_006B: add
  IL_006C: ldc.i4 -1521134295
  IL_0071: mul
  IL_0072: call 0x0A00017B  // ::get_Default
  IL_0077: ldarg.0
  IL_0078: ldfld 0x0400154A  // RuinaModStudio.Services.ProjectSearchHit::<Match>k__BackingField
  IL_007D: callvirt 0x0A00017C  // ::GetHashCode
  IL_0082: add
  IL_0083: ldc.i4 -1521134295
  IL_0088: mul
  IL_0089: call 0x0A00017B  // ::get_Default
  IL_008E: ldarg.0
  IL_008F: ldfld 0x0400154B  // RuinaModStudio.Services.ProjectSearchHit::<After>k__BackingField
  IL_0094: callvirt 0x0A00017C  // ::GetHashCode
  IL_0099: add
  IL_009A: ret
.end

.method 0x0600172B RuinaModStudio.Services.ProjectSearchHit::Equals
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: isinst 0x020003E5  // RuinaModStudio.Services.ProjectSearchHit
  IL_0007: call 0x0600172C  // RuinaModStudio.Services.ProjectSearchHit::Equals
  IL_000C: ret
.end

.method 0x0600172C RuinaModStudio.Services.ProjectSearchHit::Equals
.header 0x3013 3 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: beq IL_00B4
  IL_0007: ldarg.1
  IL_0008: brfalse IL_00B2
  IL_000D: ldarg.0
  IL_000E: call 0x06001718  // RuinaModStudio.Services.ProjectSearchHit::get_EqualityContract
  IL_0013: ldarg.1
  IL_0014: callvirt 0x06001718  // RuinaModStudio.Services.ProjectSearchHit::get_EqualityContract
  IL_0019: call 0x0A00017F  // System.Type::op_Equality
  IL_001E: brfalse IL_00B2
  IL_0023: call 0x0A00017B  // ::get_Default
  IL_0028: ldarg.0
  IL_0029: ldfld 0x04001546  // RuinaModStudio.Services.ProjectSearchHit::<RelativePath>k__BackingField
  IL_002E: ldarg.1
  IL_002F: ldfld 0x04001546  // RuinaModStudio.Services.ProjectSearchHit::<RelativePath>k__BackingField
  IL_0034: callvirt 0x0A000180  // ::Equals
  IL_0039: brfalse.s IL_00B2
  IL_003B: call 0x0A0008B6  // ::get_Default
  IL_0040: ldarg.0
  IL_0041: ldfld 0x04001547  // RuinaModStudio.Services.ProjectSearchHit::<Line>k__BackingField
  IL_0046: ldarg.1
  IL_0047: ldfld 0x04001547  // RuinaModStudio.Services.ProjectSearchHit::<Line>k__BackingField
  IL_004C: callvirt 0x0A0008BB  // ::Equals
  IL_0051: brfalse.s IL_00B2
  IL_0053: call 0x0A0008B6  // ::get_Default
  IL_0058: ldarg.0
  IL_0059: ldfld 0x04001548  // RuinaModStudio.Services.ProjectSearchHit::<Column>k__BackingField
  IL_005E: ldarg.1
  IL_005F: ldfld 0x04001548  // RuinaModStudio.Services.ProjectSearchHit::<Column>k__BackingField
  IL_0064: callvirt 0x0A0008BB  // ::Equals
  IL_0069: brfalse.s IL_00B2
  IL_006B: call 0x0A00017B  // ::get_Default
  IL_0070: ldarg.0
  IL_0071: ldfld 0x04001549  // RuinaModStudio.Services.ProjectSearchHit::<Before>k__BackingField
  IL_0076: ldarg.1
  IL_0077: ldfld 0x04001549  // RuinaModStudio.Services.ProjectSearchHit::<Before>k__BackingField
  IL_007C: callvirt 0x0A000180  // ::Equals
  IL_0081: brfalse.s IL_00B2
  IL_0083: call 0x0A00017B  // ::get_Default
  IL_0088: ldarg.0
  IL_0089: ldfld 0x0400154A  // RuinaModStudio.Services.ProjectSearchHit::<Match>k__BackingField
  IL_008E: ldarg.1
  IL_008F: ldfld 0x0400154A  // RuinaModStudio.Services.ProjectSearchHit::<Match>k__BackingField
  IL_0094: callvirt 0x0A000180  // ::Equals
  IL_0099: brfalse.s IL_00B2
  IL_009B: call 0x0A00017B  // ::get_Default
  IL_00A0: ldarg.0
  IL_00A1: ldfld 0x0400154B  // RuinaModStudio.Services.ProjectSearchHit::<After>k__BackingField
  IL_00A6: ldarg.1
  IL_00A7: ldfld 0x0400154B  // RuinaModStudio.Services.ProjectSearchHit::<After>k__BackingField
  IL_00AC: callvirt 0x0A000180  // ::Equals
  IL_00B1: ret
  IL_00B2: ldc.i4.0
  IL_00B3: ret
  IL_00B4: ldc.i4.1
  IL_00B5: ret
.end

.method 0x0600172D RuinaModStudio.Services.ProjectSearchHit::<Clone>$
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: newobj 0x0600172E  // RuinaModStudio.Services.ProjectSearchHit::.ctor
  IL_0006: ret
.end

.method 0x0600172E RuinaModStudio.Services.ProjectSearchHit::.ctor
.header 0x3013 2 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x0A000008  // System.Object::.ctor
  IL_0006: ldarg.0
  IL_0007: ldarg.1
  IL_0008: ldfld 0x04001546  // RuinaModStudio.Services.ProjectSearchHit::<RelativePath>k__BackingField
  IL_000D: stfld 0x04001546  // RuinaModStudio.Services.ProjectSearchHit::<RelativePath>k__BackingField
  IL_0012: ldarg.0
  IL_0013: ldarg.1
  IL_0014: ldfld 0x04001547  // RuinaModStudio.Services.ProjectSearchHit::<Line>k__BackingField
  IL_0019: stfld 0x04001547  // RuinaModStudio.Services.ProjectSearchHit::<Line>k__BackingField
  IL_001E: ldarg.0
  IL_001F: ldarg.1
  IL_0020: ldfld 0x04001548  // RuinaModStudio.Services.ProjectSearchHit::<Column>k__BackingField
  IL_0025: stfld 0x04001548  // RuinaModStudio.Services.ProjectSearchHit::<Column>k__BackingField
  IL_002A: ldarg.0
  IL_002B: ldarg.1
  IL_002C: ldfld 0x04001549  // RuinaModStudio.Services.ProjectSearchHit::<Before>k__BackingField
  IL_0031: stfld 0x04001549  // RuinaModStudio.Services.ProjectSearchHit::<Before>k__BackingField
  IL_0036: ldarg.0
  IL_0037: ldarg.1
  IL_0038: ldfld 0x0400154A  // RuinaModStudio.Services.ProjectSearchHit::<Match>k__BackingField
  IL_003D: stfld 0x0400154A  // RuinaModStudio.Services.ProjectSearchHit::<Match>k__BackingField
  IL_0042: ldarg.0
  IL_0043: ldarg.1
  IL_0044: ldfld 0x0400154B  // RuinaModStudio.Services.ProjectSearchHit::<After>k__BackingField
  IL_0049: stfld 0x0400154B  // RuinaModStudio.Services.ProjectSearchHit::<After>k__BackingField
  IL_004E: ret
.end

.method 0x0600172F RuinaModStudio.Services.ProjectSearchHit::Deconstruct
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: ldarg.0
  IL_0002: call 0x06001719  // RuinaModStudio.Services.ProjectSearchHit::get_RelativePath
  IL_0007: stind.ref
  IL_0008: ldarg.2
  IL_0009: ldarg.0
  IL_000A: call 0x0600171B  // RuinaModStudio.Services.ProjectSearchHit::get_Line
  IL_000F: stind.i4
  IL_0010: ldarg.3
  IL_0011: ldarg.0
  IL_0012: call 0x0600171D  // RuinaModStudio.Services.ProjectSearchHit::get_Column
  IL_0017: stind.i4
  IL_0018: ldarg.s 4
  IL_001A: ldarg.0
  IL_001B: call 0x0600171F  // RuinaModStudio.Services.ProjectSearchHit::get_Before
  IL_0020: stind.ref
  IL_0021: ldarg.s 5
  IL_0023: ldarg.0
  IL_0024: call 0x06001721  // RuinaModStudio.Services.ProjectSearchHit::get_Match
  IL_0029: stind.ref
  IL_002A: ldarg.s 6
  IL_002C: ldarg.0
  IL_002D: call 0x06001723  // RuinaModStudio.Services.ProjectSearchHit::get_After
  IL_0032: stind.ref
  IL_0033: ret
.end
