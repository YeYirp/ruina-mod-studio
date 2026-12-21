
.method 0x0600159E RuinaModStudio.Services.CompileIssue::.ctor
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x04001476  // RuinaModStudio.Services.CompileIssue::<File>k__BackingField
  IL_0007: ldarg.0
  IL_0008: ldarg.2
  IL_0009: stfld 0x04001477  // RuinaModStudio.Services.CompileIssue::<Line>k__BackingField
  IL_000E: ldarg.0
  IL_000F: ldarg.3
  IL_0010: stfld 0x04001478  // RuinaModStudio.Services.CompileIssue::<Column>k__BackingField
  IL_0015: ldarg.0
  IL_0016: ldarg.s 4
  IL_0018: stfld 0x04001479  // RuinaModStudio.Services.CompileIssue::<Detail>k__BackingField
  IL_001D: ldarg.0
  IL_001E: ldarg.s 5
  IL_0020: stfld 0x0400147A  // RuinaModStudio.Services.CompileIssue::<Error>k__BackingField
  IL_0025: ldarg.0
  IL_0026: call 0x0A000008  // System.Object::.ctor
  IL_002B: ret
.end

.method 0x0600159F RuinaModStudio.Services.CompileIssue::get_EqualityContract
.header 0x2 8 0x0
  IL_0000: ldtoken 0x020003B0  // RuinaModStudio.Services.CompileIssue
  IL_0005: call 0x0A000083  // System.Type::GetTypeFromHandle
  IL_000A: ret
.end

.method 0x060015A0 RuinaModStudio.Services.CompileIssue::get_File
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04001476  // RuinaModStudio.Services.CompileIssue::<File>k__BackingField
  IL_0006: ret
.end

.method 0x060015A1 RuinaModStudio.Services.CompileIssue::set_File
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x04001476  // RuinaModStudio.Services.CompileIssue::<File>k__BackingField
  IL_0007: ret
.end

.method 0x060015A2 RuinaModStudio.Services.CompileIssue::get_Line
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04001477  // RuinaModStudio.Services.CompileIssue::<Line>k__BackingField
  IL_0006: ret
.end

.method 0x060015A3 RuinaModStudio.Services.CompileIssue::set_Line
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x04001477  // RuinaModStudio.Services.CompileIssue::<Line>k__BackingField
  IL_0007: ret
.end

.method 0x060015A4 RuinaModStudio.Services.CompileIssue::get_Column
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04001478  // RuinaModStudio.Services.CompileIssue::<Column>k__BackingField
  IL_0006: ret
.end

.method 0x060015A5 RuinaModStudio.Services.CompileIssue::set_Column
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x04001478  // RuinaModStudio.Services.CompileIssue::<Column>k__BackingField
  IL_0007: ret
.end

.method 0x060015A6 RuinaModStudio.Services.CompileIssue::get_Detail
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04001479  // RuinaModStudio.Services.CompileIssue::<Detail>k__BackingField
  IL_0006: ret
.end

.method 0x060015A7 RuinaModStudio.Services.CompileIssue::set_Detail
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x04001479  // RuinaModStudio.Services.CompileIssue::<Detail>k__BackingField
  IL_0007: ret
.end

.method 0x060015A8 RuinaModStudio.Services.CompileIssue::get_Error
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x0400147A  // RuinaModStudio.Services.CompileIssue::<Error>k__BackingField
  IL_0006: ret
.end

.method 0x060015A9 RuinaModStudio.Services.CompileIssue::set_Error
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x0400147A  // RuinaModStudio.Services.CompileIssue::<Error>k__BackingField
  IL_0007: ret
.end

.method 0x060015AA RuinaModStudio.Services.CompileIssue::ToString
.header 0x3013 3 0x11000012
  IL_0000: ldloca.s 0
  IL_0002: ldc.i4.s 12
  IL_0004: ldc.i4.5
  IL_0005: call 0x0A0000C7  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::.ctor
  IL_000A: ldloca.s 0
  IL_000C: ldarg.0
  IL_000D: call 0x060015A8  // RuinaModStudio.Services.CompileIssue::get_Error
  IL_0012: brtrue.s IL_001B
  IL_0014: ldstr 0x70020CE5  // "警告"
  IL_0019: br.s IL_0020
  IL_001B: ldstr 0x70020CEB  // "错误"
  IL_0020: call 0x0A0000CB  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_0025: ldloca.s 0
  IL_0027: ldstr 0x70003B68  // "   "
  IL_002C: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_0031: ldloca.s 0
  IL_0033: ldarg.0
  IL_0034: call 0x060015A0  // RuinaModStudio.Services.CompileIssue::get_File
  IL_0039: call 0x0A0000E0  // System.IO.Path::GetFileName
  IL_003E: call 0x0A0000CB  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_0043: ldloca.s 0
  IL_0045: ldstr 0x70027131  // "  ("
  IL_004A: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_004F: ldloca.s 0
  IL_0051: ldarg.0
  IL_0052: call 0x060015A2  // RuinaModStudio.Services.CompileIssue::get_Line
  IL_0057: call 0x2B000006  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_005C: ldloca.s 0
  IL_005E: ldstr 0x70022A24  // ", "
  IL_0063: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_0068: ldloca.s 0
  IL_006A: ldarg.0
  IL_006B: call 0x060015A4  // RuinaModStudio.Services.CompileIssue::get_Column
  IL_0070: call 0x2B000006  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_0075: ldloca.s 0
  IL_0077: ldstr 0x70027139  // ")   "
  IL_007C: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_0081: ldloca.s 0
  IL_0083: ldarg.0
  IL_0084: call 0x060015A6  // RuinaModStudio.Services.CompileIssue::get_Detail
  IL_0089: call 0x0A0000CB  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_008E: ldloca.s 0
  IL_0090: call 0x0A0000CE  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::ToStringAndClear
  IL_0095: ret
.end

.method 0x060015AB RuinaModStudio.Services.CompileIssue::PrintMembers
.header 0x3013 2 0x110003b3
  IL_0000: call 0x0A000177  // System.Runtime.CompilerServices.RuntimeHelpers::EnsureSufficientExecutionStack
  IL_0005: ldarg.1
  IL_0006: ldstr 0x7001EF22  // "File = "
  IL_000B: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0010: pop
  IL_0011: ldarg.1
  IL_0012: ldarg.0
  IL_0013: call 0x060015A0  // RuinaModStudio.Services.CompileIssue::get_File
  IL_0018: callvirt 0x0A000178  // System.Text.StringBuilder::Append
  IL_001D: pop
  IL_001E: ldarg.1
  IL_001F: ldstr 0x7002624A  // ", Line = "
  IL_0024: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0029: pop
  IL_002A: ldarg.1
  IL_002B: ldarg.0
  IL_002C: call 0x060015A2  // RuinaModStudio.Services.CompileIssue::get_Line
  IL_0031: stloc.0
  IL_0032: ldloca.s 0
  IL_0034: constrained. 0x01000071  // System.Int32
  IL_003A: callvirt 0x0A00001C  // System.Object::ToString
  IL_003F: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0044: pop
  IL_0045: ldarg.1
  IL_0046: ldstr 0x70027143  // ", Column = "
  IL_004B: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0050: pop
  IL_0051: ldarg.1
  IL_0052: ldarg.0
  IL_0053: call 0x060015A4  // RuinaModStudio.Services.CompileIssue::get_Column
  IL_0058: stloc.0
  IL_0059: ldloca.s 0
  IL_005B: constrained. 0x01000071  // System.Int32
  IL_0061: callvirt 0x0A00001C  // System.Object::ToString
  IL_0066: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_006B: pop
  IL_006C: ldarg.1
  IL_006D: ldstr 0x70018782  // ", Detail = "
  IL_0072: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0077: pop
  IL_0078: ldarg.1
  IL_0079: ldarg.0
  IL_007A: call 0x060015A6  // RuinaModStudio.Services.CompileIssue::get_Detail
  IL_007F: callvirt 0x0A000178  // System.Text.StringBuilder::Append
  IL_0084: pop
  IL_0085: ldarg.1
  IL_0086: ldstr 0x70022944  // ", Error = "
  IL_008B: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0090: pop
  IL_0091: ldarg.1
  IL_0092: ldarg.0
  IL_0093: call 0x060015A8  // RuinaModStudio.Services.CompileIssue::get_Error
  IL_0098: stloc.1
  IL_0099: ldloca.s 1
  IL_009B: constrained. 0x010000D4  // System.Boolean
  IL_00A1: callvirt 0x0A00001C  // System.Object::ToString
  IL_00A6: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_00AB: pop
  IL_00AC: ldc.i4.1
  IL_00AD: ret
.end

.method 0x060015AC RuinaModStudio.Services.CompileIssue::op_Inequality
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: call 0x060015AD  // RuinaModStudio.Services.CompileIssue::op_Equality
  IL_0007: ldc.i4.0
  IL_0008: ceq
  IL_000A: ret
.end

.method 0x060015AD RuinaModStudio.Services.CompileIssue::op_Equality
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: beq.s IL_0011
  IL_0004: ldarg.0
  IL_0005: brfalse.s IL_000F
  IL_0007: ldarg.0
  IL_0008: ldarg.1
  IL_0009: callvirt 0x060015B0  // RuinaModStudio.Services.CompileIssue::Equals
  IL_000E: ret
  IL_000F: ldc.i4.0
  IL_0010: ret
  IL_0011: ldc.i4.1
  IL_0012: ret
.end

.method 0x060015AE RuinaModStudio.Services.CompileIssue::GetHashCode
.header 0x3013 3 0x0
  IL_0000: call 0x0A000179  // ::get_Default
  IL_0005: ldarg.0
  IL_0006: call 0x0600159F  // RuinaModStudio.Services.CompileIssue::get_EqualityContract
  IL_000B: callvirt 0x0A00017A  // ::GetHashCode
  IL_0010: ldc.i4 -1521134295
  IL_0015: mul
  IL_0016: call 0x0A00017B  // ::get_Default
  IL_001B: ldarg.0
  IL_001C: ldfld 0x04001476  // RuinaModStudio.Services.CompileIssue::<File>k__BackingField
  IL_0021: callvirt 0x0A00017C  // ::GetHashCode
  IL_0026: add
  IL_0027: ldc.i4 -1521134295
  IL_002C: mul
  IL_002D: call 0x0A000894  // ::get_Default
  IL_0032: ldarg.0
  IL_0033: ldfld 0x04001477  // RuinaModStudio.Services.CompileIssue::<Line>k__BackingField
  IL_0038: callvirt 0x0A000895  // ::GetHashCode
  IL_003D: add
  IL_003E: ldc.i4 -1521134295
  IL_0043: mul
  IL_0044: call 0x0A000894  // ::get_Default
  IL_0049: ldarg.0
  IL_004A: ldfld 0x04001478  // RuinaModStudio.Services.CompileIssue::<Column>k__BackingField
  IL_004F: callvirt 0x0A000895  // ::GetHashCode
  IL_0054: add
  IL_0055: ldc.i4 -1521134295
  IL_005A: mul
  IL_005B: call 0x0A00017B  // ::get_Default
  IL_0060: ldarg.0
  IL_0061: ldfld 0x04001479  // RuinaModStudio.Services.CompileIssue::<Detail>k__BackingField
  IL_0066: callvirt 0x0A00017C  // ::GetHashCode
  IL_006B: add
  IL_006C: ldc.i4 -1521134295
  IL_0071: mul
  IL_0072: call 0x0A000896  // ::get_Default
  IL_0077: ldarg.0
  IL_0078: ldfld 0x0400147A  // RuinaModStudio.Services.CompileIssue::<Error>k__BackingField
  IL_007D: callvirt 0x0A000897  // ::GetHashCode
  IL_0082: add
  IL_0083: ret
.end

.method 0x060015AF RuinaModStudio.Services.CompileIssue::Equals
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: isinst 0x020003B0  // RuinaModStudio.Services.CompileIssue
  IL_0007: call 0x060015B0  // RuinaModStudio.Services.CompileIssue::Equals
  IL_000C: ret
.end

.method 0x060015B0 RuinaModStudio.Services.CompileIssue::Equals
.header 0x3013 3 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: beq IL_0099
  IL_0007: ldarg.1
  IL_0008: brfalse IL_0097
  IL_000D: ldarg.0
  IL_000E: call 0x0600159F  // RuinaModStudio.Services.CompileIssue::get_EqualityContract
  IL_0013: ldarg.1
  IL_0014: callvirt 0x0600159F  // RuinaModStudio.Services.CompileIssue::get_EqualityContract
  IL_0019: call 0x0A00017F  // System.Type::op_Equality
  IL_001E: brfalse.s IL_0097
  IL_0020: call 0x0A00017B  // ::get_Default
  IL_0025: ldarg.0
  IL_0026: ldfld 0x04001476  // RuinaModStudio.Services.CompileIssue::<File>k__BackingField
  IL_002B: ldarg.1
  IL_002C: ldfld 0x04001476  // RuinaModStudio.Services.CompileIssue::<File>k__BackingField
  IL_0031: callvirt 0x0A000180  // ::Equals
  IL_0036: brfalse.s IL_0097
  IL_0038: call 0x0A000894  // ::get_Default
  IL_003D: ldarg.0
  IL_003E: ldfld 0x04001477  // RuinaModStudio.Services.CompileIssue::<Line>k__BackingField
  IL_0043: ldarg.1
  IL_0044: ldfld 0x04001477  // RuinaModStudio.Services.CompileIssue::<Line>k__BackingField
  IL_0049: callvirt 0x0A000899  // ::Equals
  IL_004E: brfalse.s IL_0097
  IL_0050: call 0x0A000894  // ::get_Default
  IL_0055: ldarg.0
  IL_0056: ldfld 0x04001478  // RuinaModStudio.Services.CompileIssue::<Column>k__BackingField
  IL_005B: ldarg.1
  IL_005C: ldfld 0x04001478  // RuinaModStudio.Services.CompileIssue::<Column>k__BackingField
  IL_0061: callvirt 0x0A000899  // ::Equals
  IL_0066: brfalse.s IL_0097
  IL_0068: call 0x0A00017B  // ::get_Default
  IL_006D: ldarg.0
  IL_006E: ldfld 0x04001479  // RuinaModStudio.Services.CompileIssue::<Detail>k__BackingField
  IL_0073: ldarg.1
  IL_0074: ldfld 0x04001479  // RuinaModStudio.Services.CompileIssue::<Detail>k__BackingField
  IL_0079: callvirt 0x0A000180  // ::Equals
  IL_007E: brfalse.s IL_0097
  IL_0080: call 0x0A000896  // ::get_Default
  IL_0085: ldarg.0
  IL_0086: ldfld 0x0400147A  // RuinaModStudio.Services.CompileIssue::<Error>k__BackingField
  IL_008B: ldarg.1
  IL_008C: ldfld 0x0400147A  // RuinaModStudio.Services.CompileIssue::<Error>k__BackingField
  IL_0091: callvirt 0x0A00089A  // ::Equals
  IL_0096: ret
  IL_0097: ldc.i4.0
  IL_0098: ret
  IL_0099: ldc.i4.1
  IL_009A: ret
.end

.method 0x060015B1 RuinaModStudio.Services.CompileIssue::<Clone>$
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: newobj 0x060015B2  // RuinaModStudio.Services.CompileIssue::.ctor
  IL_0006: ret
.end

.method 0x060015B2 RuinaModStudio.Services.CompileIssue::.ctor
.header 0x3013 2 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x0A000008  // System.Object::.ctor
  IL_0006: ldarg.0
  IL_0007: ldarg.1
  IL_0008: ldfld 0x04001476  // RuinaModStudio.Services.CompileIssue::<File>k__BackingField
  IL_000D: stfld 0x04001476  // RuinaModStudio.Services.CompileIssue::<File>k__BackingField
  IL_0012: ldarg.0
  IL_0013: ldarg.1
  IL_0014: ldfld 0x04001477  // RuinaModStudio.Services.CompileIssue::<Line>k__BackingField
  IL_0019: stfld 0x04001477  // RuinaModStudio.Services.CompileIssue::<Line>k__BackingField
  IL_001E: ldarg.0
  IL_001F: ldarg.1
  IL_0020: ldfld 0x04001478  // RuinaModStudio.Services.CompileIssue::<Column>k__BackingField
  IL_0025: stfld 0x04001478  // RuinaModStudio.Services.CompileIssue::<Column>k__BackingField
  IL_002A: ldarg.0
  IL_002B: ldarg.1
  IL_002C: ldfld 0x04001479  // RuinaModStudio.Services.CompileIssue::<Detail>k__BackingField
  IL_0031: stfld 0x04001479  // RuinaModStudio.Services.CompileIssue::<Detail>k__BackingField
  IL_0036: ldarg.0
  IL_0037: ldarg.1
  IL_0038: ldfld 0x0400147A  // RuinaModStudio.Services.CompileIssue::<Error>k__BackingField
  IL_003D: stfld 0x0400147A  // RuinaModStudio.Services.CompileIssue::<Error>k__BackingField
  IL_0042: ret
.end

.method 0x060015B3 RuinaModStudio.Services.CompileIssue::Deconstruct
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: ldarg.0
  IL_0002: call 0x060015A0  // RuinaModStudio.Services.CompileIssue::get_File
  IL_0007: stind.ref
  IL_0008: ldarg.2
  IL_0009: ldarg.0
  IL_000A: call 0x060015A2  // RuinaModStudio.Services.CompileIssue::get_Line
  IL_000F: stind.i4
  IL_0010: ldarg.3
  IL_0011: ldarg.0
  IL_0012: call 0x060015A4  // RuinaModStudio.Services.CompileIssue::get_Column
  IL_0017: stind.i4
  IL_0018: ldarg.s 4
  IL_001A: ldarg.0
  IL_001B: call 0x060015A6  // RuinaModStudio.Services.CompileIssue::get_Detail
  IL_0020: stind.ref
  IL_0021: ldarg.s 5
  IL_0023: ldarg.0
  IL_0024: call 0x060015A8  // RuinaModStudio.Services.CompileIssue::get_Error
  IL_0029: stind.i1
  IL_002A: ret
.end
