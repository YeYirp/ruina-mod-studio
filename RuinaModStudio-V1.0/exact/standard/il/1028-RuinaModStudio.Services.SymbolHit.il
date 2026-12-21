
.method 0x06001859 RuinaModStudio.Services.SymbolHit::.ctor
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x040015D4  // RuinaModStudio.Services.SymbolHit::<File>k__BackingField
  IL_0007: ldarg.0
  IL_0008: ldarg.2
  IL_0009: stfld 0x040015D5  // RuinaModStudio.Services.SymbolHit::<Offset>k__BackingField
  IL_000E: ldarg.0
  IL_000F: ldarg.3
  IL_0010: stfld 0x040015D6  // RuinaModStudio.Services.SymbolHit::<Length>k__BackingField
  IL_0015: ldarg.0
  IL_0016: ldarg.s 4
  IL_0018: stfld 0x040015D7  // RuinaModStudio.Services.SymbolHit::<Line>k__BackingField
  IL_001D: ldarg.0
  IL_001E: ldarg.s 5
  IL_0020: stfld 0x040015D8  // RuinaModStudio.Services.SymbolHit::<Text>k__BackingField
  IL_0025: ldarg.0
  IL_0026: ldarg.s 6
  IL_0028: stfld 0x040015D9  // RuinaModStudio.Services.SymbolHit::<Definition>k__BackingField
  IL_002D: ldarg.0
  IL_002E: call 0x0A000008  // System.Object::.ctor
  IL_0033: ret
.end

.method 0x0600185A RuinaModStudio.Services.SymbolHit::get_EqualityContract
.header 0x2 8 0x0
  IL_0000: ldtoken 0x02000404  // RuinaModStudio.Services.SymbolHit
  IL_0005: call 0x0A000083  // System.Type::GetTypeFromHandle
  IL_000A: ret
.end

.method 0x0600185B RuinaModStudio.Services.SymbolHit::get_File
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x040015D4  // RuinaModStudio.Services.SymbolHit::<File>k__BackingField
  IL_0006: ret
.end

.method 0x0600185C RuinaModStudio.Services.SymbolHit::set_File
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x040015D4  // RuinaModStudio.Services.SymbolHit::<File>k__BackingField
  IL_0007: ret
.end

.method 0x0600185D RuinaModStudio.Services.SymbolHit::get_Offset
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x040015D5  // RuinaModStudio.Services.SymbolHit::<Offset>k__BackingField
  IL_0006: ret
.end

.method 0x0600185E RuinaModStudio.Services.SymbolHit::set_Offset
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x040015D5  // RuinaModStudio.Services.SymbolHit::<Offset>k__BackingField
  IL_0007: ret
.end

.method 0x0600185F RuinaModStudio.Services.SymbolHit::get_Length
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x040015D6  // RuinaModStudio.Services.SymbolHit::<Length>k__BackingField
  IL_0006: ret
.end

.method 0x06001860 RuinaModStudio.Services.SymbolHit::set_Length
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x040015D6  // RuinaModStudio.Services.SymbolHit::<Length>k__BackingField
  IL_0007: ret
.end

.method 0x06001861 RuinaModStudio.Services.SymbolHit::get_Line
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x040015D7  // RuinaModStudio.Services.SymbolHit::<Line>k__BackingField
  IL_0006: ret
.end

.method 0x06001862 RuinaModStudio.Services.SymbolHit::set_Line
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x040015D7  // RuinaModStudio.Services.SymbolHit::<Line>k__BackingField
  IL_0007: ret
.end

.method 0x06001863 RuinaModStudio.Services.SymbolHit::get_Text
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x040015D8  // RuinaModStudio.Services.SymbolHit::<Text>k__BackingField
  IL_0006: ret
.end

.method 0x06001864 RuinaModStudio.Services.SymbolHit::set_Text
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x040015D8  // RuinaModStudio.Services.SymbolHit::<Text>k__BackingField
  IL_0007: ret
.end

.method 0x06001865 RuinaModStudio.Services.SymbolHit::get_Definition
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x040015D9  // RuinaModStudio.Services.SymbolHit::<Definition>k__BackingField
  IL_0006: ret
.end

.method 0x06001866 RuinaModStudio.Services.SymbolHit::set_Definition
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x040015D9  // RuinaModStudio.Services.SymbolHit::<Definition>k__BackingField
  IL_0007: ret
.end

.method 0x06001867 RuinaModStudio.Services.SymbolHit::ToString
.header 0x3013 3 0x11000012
  IL_0000: ldloca.s 0
  IL_0002: ldc.i4.s 13
  IL_0004: ldc.i4.4
  IL_0005: call 0x0A0000C7  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::.ctor
  IL_000A: ldloca.s 0
  IL_000C: ldarg.0
  IL_000D: call 0x06001865  // RuinaModStudio.Services.SymbolHit::get_Definition
  IL_0012: brtrue.s IL_001B
  IL_0014: ldstr 0x700272A1  // "引用"
  IL_0019: br.s IL_0020
  IL_001B: ldstr 0x7002AF83  // "定义"
  IL_0020: call 0x0A0000CB  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_0025: ldloca.s 0
  IL_0027: ldstr 0x70003AF2  // "    "
  IL_002C: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_0031: ldloca.s 0
  IL_0033: ldarg.0
  IL_0034: call 0x0600185B  // RuinaModStudio.Services.SymbolHit::get_File
  IL_0039: call 0x0A0000CB  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_003E: ldloca.s 0
  IL_0040: ldstr 0x700030B4  // "  ·  "
  IL_0045: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_004A: ldloca.s 0
  IL_004C: ldarg.0
  IL_004D: call 0x06001861  // RuinaModStudio.Services.SymbolHit::get_Line
  IL_0052: call 0x2B000006  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_0057: ldloca.s 0
  IL_0059: ldstr 0x70003AF2  // "    "
  IL_005E: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_0063: ldloca.s 0
  IL_0065: ldarg.0
  IL_0066: call 0x06001863  // RuinaModStudio.Services.SymbolHit::get_Text
  IL_006B: call 0x0A0000CB  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_0070: ldloca.s 0
  IL_0072: call 0x0A0000CE  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::ToStringAndClear
  IL_0077: ret
.end

.method 0x06001868 RuinaModStudio.Services.SymbolHit::PrintMembers
.header 0x3013 2 0x110003c1
  IL_0000: call 0x0A000177  // System.Runtime.CompilerServices.RuntimeHelpers::EnsureSufficientExecutionStack
  IL_0005: ldarg.1
  IL_0006: ldstr 0x7001F3F6  // "File = "
  IL_000B: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0010: pop
  IL_0011: ldarg.1
  IL_0012: ldarg.0
  IL_0013: call 0x0600185B  // RuinaModStudio.Services.SymbolHit::get_File
  IL_0018: callvirt 0x0A000178  // System.Text.StringBuilder::Append
  IL_001D: pop
  IL_001E: ldarg.1
  IL_001F: ldstr 0x7002AF89  // ", Offset = "
  IL_0024: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0029: pop
  IL_002A: ldarg.1
  IL_002B: ldarg.0
  IL_002C: call 0x0600185D  // RuinaModStudio.Services.SymbolHit::get_Offset
  IL_0031: stloc.0
  IL_0032: ldloca.s 0
  IL_0034: constrained. 0x01000071  // System.Int32
  IL_003A: callvirt 0x0A00001C  // System.Object::ToString
  IL_003F: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0044: pop
  IL_0045: ldarg.1
  IL_0046: ldstr 0x7002AFA1  // ", Length = "
  IL_004B: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0050: pop
  IL_0051: ldarg.1
  IL_0052: ldarg.0
  IL_0053: call 0x0600185F  // RuinaModStudio.Services.SymbolHit::get_Length
  IL_0058: stloc.0
  IL_0059: ldloca.s 0
  IL_005B: constrained. 0x01000071  // System.Int32
  IL_0061: callvirt 0x0A00001C  // System.Object::ToString
  IL_0066: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_006B: pop
  IL_006C: ldarg.1
  IL_006D: ldstr 0x70026896  // ", Line = "
  IL_0072: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0077: pop
  IL_0078: ldarg.1
  IL_0079: ldarg.0
  IL_007A: call 0x06001861  // RuinaModStudio.Services.SymbolHit::get_Line
  IL_007F: stloc.0
  IL_0080: ldloca.s 0
  IL_0082: constrained. 0x01000071  // System.Int32
  IL_0088: callvirt 0x0A00001C  // System.Object::ToString
  IL_008D: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0092: pop
  IL_0093: ldarg.1
  IL_0094: ldstr 0x700273FD  // ", Text = "
  IL_0099: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_009E: pop
  IL_009F: ldarg.1
  IL_00A0: ldarg.0
  IL_00A1: call 0x06001863  // RuinaModStudio.Services.SymbolHit::get_Text
  IL_00A6: callvirt 0x0A000178  // System.Text.StringBuilder::Append
  IL_00AB: pop
  IL_00AC: ldarg.1
  IL_00AD: ldstr 0x7002AFB9  // ", Definition = "
  IL_00B2: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_00B7: pop
  IL_00B8: ldarg.1
  IL_00B9: ldarg.0
  IL_00BA: call 0x06001865  // RuinaModStudio.Services.SymbolHit::get_Definition
  IL_00BF: stloc.1
  IL_00C0: ldloca.s 1
  IL_00C2: constrained. 0x010000D4  // System.Boolean
  IL_00C8: callvirt 0x0A00001C  // System.Object::ToString
  IL_00CD: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_00D2: pop
  IL_00D3: ldc.i4.1
  IL_00D4: ret
.end

.method 0x06001869 RuinaModStudio.Services.SymbolHit::op_Inequality
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: call 0x0600186A  // RuinaModStudio.Services.SymbolHit::op_Equality
  IL_0007: ldc.i4.0
  IL_0008: ceq
  IL_000A: ret
.end

.method 0x0600186A RuinaModStudio.Services.SymbolHit::op_Equality
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: beq.s IL_0011
  IL_0004: ldarg.0
  IL_0005: brfalse.s IL_000F
  IL_0007: ldarg.0
  IL_0008: ldarg.1
  IL_0009: callvirt 0x0600186D  // RuinaModStudio.Services.SymbolHit::Equals
  IL_000E: ret
  IL_000F: ldc.i4.0
  IL_0010: ret
  IL_0011: ldc.i4.1
  IL_0012: ret
.end

.method 0x0600186B RuinaModStudio.Services.SymbolHit::GetHashCode
.header 0x3013 3 0x0
  IL_0000: call 0x0A000179  // ::get_Default
  IL_0005: ldarg.0
  IL_0006: call 0x0600185A  // RuinaModStudio.Services.SymbolHit::get_EqualityContract
  IL_000B: callvirt 0x0A00017A  // ::GetHashCode
  IL_0010: ldc.i4 -1521134295
  IL_0015: mul
  IL_0016: call 0x0A00017B  // ::get_Default
  IL_001B: ldarg.0
  IL_001C: ldfld 0x040015D4  // RuinaModStudio.Services.SymbolHit::<File>k__BackingField
  IL_0021: callvirt 0x0A00017C  // ::GetHashCode
  IL_0026: add
  IL_0027: ldc.i4 -1521134295
  IL_002C: mul
  IL_002D: call 0x0A0008B6  // ::get_Default
  IL_0032: ldarg.0
  IL_0033: ldfld 0x040015D5  // RuinaModStudio.Services.SymbolHit::<Offset>k__BackingField
  IL_0038: callvirt 0x0A0008B7  // ::GetHashCode
  IL_003D: add
  IL_003E: ldc.i4 -1521134295
  IL_0043: mul
  IL_0044: call 0x0A0008B6  // ::get_Default
  IL_0049: ldarg.0
  IL_004A: ldfld 0x040015D6  // RuinaModStudio.Services.SymbolHit::<Length>k__BackingField
  IL_004F: callvirt 0x0A0008B7  // ::GetHashCode
  IL_0054: add
  IL_0055: ldc.i4 -1521134295
  IL_005A: mul
  IL_005B: call 0x0A0008B6  // ::get_Default
  IL_0060: ldarg.0
  IL_0061: ldfld 0x040015D7  // RuinaModStudio.Services.SymbolHit::<Line>k__BackingField
  IL_0066: callvirt 0x0A0008B7  // ::GetHashCode
  IL_006B: add
  IL_006C: ldc.i4 -1521134295
  IL_0071: mul
  IL_0072: call 0x0A00017B  // ::get_Default
  IL_0077: ldarg.0
  IL_0078: ldfld 0x040015D8  // RuinaModStudio.Services.SymbolHit::<Text>k__BackingField
  IL_007D: callvirt 0x0A00017C  // ::GetHashCode
  IL_0082: add
  IL_0083: ldc.i4 -1521134295
  IL_0088: mul
  IL_0089: call 0x0A0008B8  // ::get_Default
  IL_008E: ldarg.0
  IL_008F: ldfld 0x040015D9  // RuinaModStudio.Services.SymbolHit::<Definition>k__BackingField
  IL_0094: callvirt 0x0A0008B9  // ::GetHashCode
  IL_0099: add
  IL_009A: ret
.end

.method 0x0600186C RuinaModStudio.Services.SymbolHit::Equals
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: isinst 0x02000404  // RuinaModStudio.Services.SymbolHit
  IL_0007: call 0x0600186D  // RuinaModStudio.Services.SymbolHit::Equals
  IL_000C: ret
.end

.method 0x0600186D RuinaModStudio.Services.SymbolHit::Equals
.header 0x3013 3 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: beq IL_00B4
  IL_0007: ldarg.1
  IL_0008: brfalse IL_00B2
  IL_000D: ldarg.0
  IL_000E: call 0x0600185A  // RuinaModStudio.Services.SymbolHit::get_EqualityContract
  IL_0013: ldarg.1
  IL_0014: callvirt 0x0600185A  // RuinaModStudio.Services.SymbolHit::get_EqualityContract
  IL_0019: call 0x0A00017F  // System.Type::op_Equality
  IL_001E: brfalse IL_00B2
  IL_0023: call 0x0A00017B  // ::get_Default
  IL_0028: ldarg.0
  IL_0029: ldfld 0x040015D4  // RuinaModStudio.Services.SymbolHit::<File>k__BackingField
  IL_002E: ldarg.1
  IL_002F: ldfld 0x040015D4  // RuinaModStudio.Services.SymbolHit::<File>k__BackingField
  IL_0034: callvirt 0x0A000180  // ::Equals
  IL_0039: brfalse.s IL_00B2
  IL_003B: call 0x0A0008B6  // ::get_Default
  IL_0040: ldarg.0
  IL_0041: ldfld 0x040015D5  // RuinaModStudio.Services.SymbolHit::<Offset>k__BackingField
  IL_0046: ldarg.1
  IL_0047: ldfld 0x040015D5  // RuinaModStudio.Services.SymbolHit::<Offset>k__BackingField
  IL_004C: callvirt 0x0A0008BB  // ::Equals
  IL_0051: brfalse.s IL_00B2
  IL_0053: call 0x0A0008B6  // ::get_Default
  IL_0058: ldarg.0
  IL_0059: ldfld 0x040015D6  // RuinaModStudio.Services.SymbolHit::<Length>k__BackingField
  IL_005E: ldarg.1
  IL_005F: ldfld 0x040015D6  // RuinaModStudio.Services.SymbolHit::<Length>k__BackingField
  IL_0064: callvirt 0x0A0008BB  // ::Equals
  IL_0069: brfalse.s IL_00B2
  IL_006B: call 0x0A0008B6  // ::get_Default
  IL_0070: ldarg.0
  IL_0071: ldfld 0x040015D7  // RuinaModStudio.Services.SymbolHit::<Line>k__BackingField
  IL_0076: ldarg.1
  IL_0077: ldfld 0x040015D7  // RuinaModStudio.Services.SymbolHit::<Line>k__BackingField
  IL_007C: callvirt 0x0A0008BB  // ::Equals
  IL_0081: brfalse.s IL_00B2
  IL_0083: call 0x0A00017B  // ::get_Default
  IL_0088: ldarg.0
  IL_0089: ldfld 0x040015D8  // RuinaModStudio.Services.SymbolHit::<Text>k__BackingField
  IL_008E: ldarg.1
  IL_008F: ldfld 0x040015D8  // RuinaModStudio.Services.SymbolHit::<Text>k__BackingField
  IL_0094: callvirt 0x0A000180  // ::Equals
  IL_0099: brfalse.s IL_00B2
  IL_009B: call 0x0A0008B8  // ::get_Default
  IL_00A0: ldarg.0
  IL_00A1: ldfld 0x040015D9  // RuinaModStudio.Services.SymbolHit::<Definition>k__BackingField
  IL_00A6: ldarg.1
  IL_00A7: ldfld 0x040015D9  // RuinaModStudio.Services.SymbolHit::<Definition>k__BackingField
  IL_00AC: callvirt 0x0A0008BC  // ::Equals
  IL_00B1: ret
  IL_00B2: ldc.i4.0
  IL_00B3: ret
  IL_00B4: ldc.i4.1
  IL_00B5: ret
.end

.method 0x0600186E RuinaModStudio.Services.SymbolHit::<Clone>$
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: newobj 0x0600186F  // RuinaModStudio.Services.SymbolHit::.ctor
  IL_0006: ret
.end

.method 0x0600186F RuinaModStudio.Services.SymbolHit::.ctor
.header 0x3013 2 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x0A000008  // System.Object::.ctor
  IL_0006: ldarg.0
  IL_0007: ldarg.1
  IL_0008: ldfld 0x040015D4  // RuinaModStudio.Services.SymbolHit::<File>k__BackingField
  IL_000D: stfld 0x040015D4  // RuinaModStudio.Services.SymbolHit::<File>k__BackingField
  IL_0012: ldarg.0
  IL_0013: ldarg.1
  IL_0014: ldfld 0x040015D5  // RuinaModStudio.Services.SymbolHit::<Offset>k__BackingField
  IL_0019: stfld 0x040015D5  // RuinaModStudio.Services.SymbolHit::<Offset>k__BackingField
  IL_001E: ldarg.0
  IL_001F: ldarg.1
  IL_0020: ldfld 0x040015D6  // RuinaModStudio.Services.SymbolHit::<Length>k__BackingField
  IL_0025: stfld 0x040015D6  // RuinaModStudio.Services.SymbolHit::<Length>k__BackingField
  IL_002A: ldarg.0
  IL_002B: ldarg.1
  IL_002C: ldfld 0x040015D7  // RuinaModStudio.Services.SymbolHit::<Line>k__BackingField
  IL_0031: stfld 0x040015D7  // RuinaModStudio.Services.SymbolHit::<Line>k__BackingField
  IL_0036: ldarg.0
  IL_0037: ldarg.1
  IL_0038: ldfld 0x040015D8  // RuinaModStudio.Services.SymbolHit::<Text>k__BackingField
  IL_003D: stfld 0x040015D8  // RuinaModStudio.Services.SymbolHit::<Text>k__BackingField
  IL_0042: ldarg.0
  IL_0043: ldarg.1
  IL_0044: ldfld 0x040015D9  // RuinaModStudio.Services.SymbolHit::<Definition>k__BackingField
  IL_0049: stfld 0x040015D9  // RuinaModStudio.Services.SymbolHit::<Definition>k__BackingField
  IL_004E: ret
.end

.method 0x06001870 RuinaModStudio.Services.SymbolHit::Deconstruct
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: ldarg.0
  IL_0002: call 0x0600185B  // RuinaModStudio.Services.SymbolHit::get_File
  IL_0007: stind.ref
  IL_0008: ldarg.2
  IL_0009: ldarg.0
  IL_000A: call 0x0600185D  // RuinaModStudio.Services.SymbolHit::get_Offset
  IL_000F: stind.i4
  IL_0010: ldarg.3
  IL_0011: ldarg.0
  IL_0012: call 0x0600185F  // RuinaModStudio.Services.SymbolHit::get_Length
  IL_0017: stind.i4
  IL_0018: ldarg.s 4
  IL_001A: ldarg.0
  IL_001B: call 0x06001861  // RuinaModStudio.Services.SymbolHit::get_Line
  IL_0020: stind.i4
  IL_0021: ldarg.s 5
  IL_0023: ldarg.0
  IL_0024: call 0x06001863  // RuinaModStudio.Services.SymbolHit::get_Text
  IL_0029: stind.ref
  IL_002A: ldarg.s 6
  IL_002C: ldarg.0
  IL_002D: call 0x06001865  // RuinaModStudio.Services.SymbolHit::get_Definition
  IL_0032: stind.i1
  IL_0033: ret
.end
