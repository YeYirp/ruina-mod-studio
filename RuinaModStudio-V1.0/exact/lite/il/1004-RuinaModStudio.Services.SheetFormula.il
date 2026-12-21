
.method 0x060017CF RuinaModStudio.Services.SheetFormula::Evaluate
.header 0x301b 2 0x1100052e
  IL_0000: ldloca.s 0
  IL_0002: ldarg.0
  IL_0003: stfld 0x0400156A  // <>c__DisplayClass0_0::input
  IL_0008: ldloca.s 0
  IL_000A: ldarg.1
  IL_000B: stfld 0x0400156B  // <>c__DisplayClass0_0::original
  IL_0010: ldloc.0
  IL_0011: ldfld 0x0400156A  // <>c__DisplayClass0_0::input
  IL_0016: callvirt 0x0A0000D0  // System.String::get_Length
  IL_001B: ldc.i4.s 96
  IL_001D: ble.s IL_002A
  IL_001F: ldstr 0x7002A696  // "公式最多 96 个字符。"
  IL_0024: newobj 0x0A0001F7  // System.IO.InvalidDataException::.ctor
  IL_0029: throw
  IL_002A: ldloca.s 0
  IL_002C: ldc.i4.0
  IL_002D: stfld 0x04001569  // <>c__DisplayClass0_0::at
  IL_0032: ldloca.s 0
  IL_0034: call 0x060017D4  // RuinaModStudio.Services.SheetFormula::<Evaluate>g__Sum|0_4
  IL_0039: stloc.1
  IL_003A: ldloc.0
  IL_003B: ldfld 0x04001569  // <>c__DisplayClass0_0::at
  IL_0040: ldloc.0
  IL_0041: ldfld 0x0400156A  // <>c__DisplayClass0_0::input
  IL_0046: callvirt 0x0A0000D0  // System.String::get_Length
  IL_004B: bne.un.s IL_0055
  IL_004D: ldloc.1
  IL_004E: call 0x0A000C96  // System.Decimal::IsInteger
  IL_0053: brtrue.s IL_005D
  IL_0055: ldloca.s 0
  IL_0057: call 0x060017D1  // RuinaModStudio.Services.SheetFormula::<Evaluate>g__Invalid|0_1
  IL_005C: throw
  IL_005D: ldloc.1
  IL_005E: call 0x0A0002DF  // System.Decimal::op_Explicit
  IL_0063: stloc.2
  IL_0064: leave.s IL_006F
  IL_0066: pop
  IL_0067: ldloca.s 0
  IL_0069: call 0x060017D1  // RuinaModStudio.Services.SheetFormula::<Evaluate>g__Invalid|0_1
  IL_006E: throw
  IL_006F: ldloc.2
  IL_0070: ret
.eh.small 0 50 52 102 9 16777752
.end

.method 0x060017D0 RuinaModStudio.Services.SheetFormula::<Evaluate>g__Take|0_0
.header 0x3013 3 0x11000020
  IL_0000: br.s IL_0012
  IL_0002: ldarg.1
  IL_0003: ldfld 0x04001569  // <>c__DisplayClass0_0::at
  IL_0008: stloc.0
  IL_0009: ldarg.1
  IL_000A: ldloc.0
  IL_000B: ldc.i4.1
  IL_000C: add
  IL_000D: stfld 0x04001569  // <>c__DisplayClass0_0::at
  IL_0012: ldarg.1
  IL_0013: ldfld 0x04001569  // <>c__DisplayClass0_0::at
  IL_0018: ldarg.1
  IL_0019: ldfld 0x0400156A  // <>c__DisplayClass0_0::input
  IL_001E: callvirt 0x0A0000D0  // System.String::get_Length
  IL_0023: bge.s IL_003D
  IL_0025: ldarg.1
  IL_0026: ldfld 0x0400156A  // <>c__DisplayClass0_0::input
  IL_002B: ldarg.1
  IL_002C: ldfld 0x04001569  // <>c__DisplayClass0_0::at
  IL_0031: callvirt 0x0A0000D1  // System.String::get_Chars
  IL_0036: call 0x0A0009D9  // System.Char::IsWhiteSpace
  IL_003B: brtrue.s IL_0002
  IL_003D: ldarg.1
  IL_003E: ldfld 0x04001569  // <>c__DisplayClass0_0::at
  IL_0043: ldarg.1
  IL_0044: ldfld 0x0400156A  // <>c__DisplayClass0_0::input
  IL_0049: callvirt 0x0A0000D0  // System.String::get_Length
  IL_004E: bge.s IL_0064
  IL_0050: ldarg.1
  IL_0051: ldfld 0x0400156A  // <>c__DisplayClass0_0::input
  IL_0056: ldarg.1
  IL_0057: ldfld 0x04001569  // <>c__DisplayClass0_0::at
  IL_005C: callvirt 0x0A0000D1  // System.String::get_Chars
  IL_0061: ldarg.0
  IL_0062: beq.s IL_0066
  IL_0064: ldc.i4.0
  IL_0065: ret
  IL_0066: ldarg.1
  IL_0067: ldfld 0x04001569  // <>c__DisplayClass0_0::at
  IL_006C: stloc.0
  IL_006D: ldarg.1
  IL_006E: ldloc.0
  IL_006F: ldc.i4.1
  IL_0070: add
  IL_0071: stfld 0x04001569  // <>c__DisplayClass0_0::at
  IL_0076: ldc.i4.1
  IL_0077: ret
.end

.method 0x060017D1 RuinaModStudio.Services.SheetFormula::<Evaluate>g__Invalid|0_1
.header 0x2 8 0x0
  IL_0000: ldstr 0x7002A6B0  // "公式「"
  IL_0005: ldarg.0
  IL_0006: ldfld 0x0400156A  // <>c__DisplayClass0_0::input
  IL_000B: ldstr 0x7002A6B8  // "」无效。仅支持整数、x、括号和 + - * /，结果须为整数。"
  IL_0010: call 0x0A00016E  // System.String::Concat
  IL_0015: newobj 0x0A0001F7  // System.IO.InvalidDataException::.ctor
  IL_001A: ret
.end

.method 0x060017D2 RuinaModStudio.Services.SheetFormula::<Evaluate>g__Term|0_2
.header 0x3013 4 0x1100052f
  IL_0000: ldc.i4.s 40
  IL_0002: ldarg.0
  IL_0003: call 0x060017D0  // RuinaModStudio.Services.SheetFormula::<Evaluate>g__Take|0_0
  IL_0008: brfalse.s IL_0022
  IL_000A: ldarg.0
  IL_000B: call 0x060017D4  // RuinaModStudio.Services.SheetFormula::<Evaluate>g__Sum|0_4
  IL_0010: ldc.i4.s 41
  IL_0012: ldarg.0
  IL_0013: call 0x060017D0  // RuinaModStudio.Services.SheetFormula::<Evaluate>g__Take|0_0
  IL_0018: brtrue.s IL_0021
  IL_001A: ldarg.0
  IL_001B: call 0x060017D1  // RuinaModStudio.Services.SheetFormula::<Evaluate>g__Invalid|0_1
  IL_0020: throw
  IL_0021: ret
  IL_0022: ldc.i4.s 120
  IL_0024: ldarg.0
  IL_0025: call 0x060017D0  // RuinaModStudio.Services.SheetFormula::<Evaluate>g__Take|0_0
  IL_002A: brtrue.s IL_0036
  IL_002C: ldc.i4.s 88
  IL_002E: ldarg.0
  IL_002F: call 0x060017D0  // RuinaModStudio.Services.SheetFormula::<Evaluate>g__Take|0_0
  IL_0034: brfalse.s IL_0042
  IL_0036: ldarg.0
  IL_0037: ldfld 0x0400156B  // <>c__DisplayClass0_0::original
  IL_003C: call 0x0A0002D4  // System.Decimal::op_Implicit
  IL_0041: ret
  IL_0042: ldc.i4.s 45
  IL_0044: ldarg.0
  IL_0045: call 0x060017D0  // RuinaModStudio.Services.SheetFormula::<Evaluate>g__Take|0_0
  IL_004A: brfalse.s IL_0058
  IL_004C: ldarg.0
  IL_004D: call 0x060017D2  // RuinaModStudio.Services.SheetFormula::<Evaluate>g__Term|0_2
  IL_0052: call 0x0A000C97  // System.Decimal::op_UnaryNegation
  IL_0057: ret
  IL_0058: ldc.i4.s 43
  IL_005A: ldarg.0
  IL_005B: call 0x060017D0  // RuinaModStudio.Services.SheetFormula::<Evaluate>g__Take|0_0
  IL_0060: brfalse.s IL_0069
  IL_0062: ldarg.0
  IL_0063: call 0x060017D2  // RuinaModStudio.Services.SheetFormula::<Evaluate>g__Term|0_2
  IL_0068: ret
  IL_0069: ldarg.0
  IL_006A: ldfld 0x04001569  // <>c__DisplayClass0_0::at
  IL_006F: stloc.0
  IL_0070: br.s IL_0082
  IL_0072: ldarg.0
  IL_0073: ldfld 0x04001569  // <>c__DisplayClass0_0::at
  IL_0078: stloc.2
  IL_0079: ldarg.0
  IL_007A: ldloc.2
  IL_007B: ldc.i4.1
  IL_007C: add
  IL_007D: stfld 0x04001569  // <>c__DisplayClass0_0::at
  IL_0082: ldarg.0
  IL_0083: ldfld 0x04001569  // <>c__DisplayClass0_0::at
  IL_0088: ldarg.0
  IL_0089: ldfld 0x0400156A  // <>c__DisplayClass0_0::input
  IL_008E: callvirt 0x0A0000D0  // System.String::get_Length
  IL_0093: bge.s IL_00AD
  IL_0095: ldarg.0
  IL_0096: ldfld 0x0400156A  // <>c__DisplayClass0_0::input
  IL_009B: ldarg.0
  IL_009C: ldfld 0x04001569  // <>c__DisplayClass0_0::at
  IL_00A1: callvirt 0x0A0000D1  // System.String::get_Chars
  IL_00A6: call 0x0A000C98  // System.Char::IsAsciiDigit
  IL_00AB: brtrue.s IL_0072
  IL_00AD: ldarg.0
  IL_00AE: ldfld 0x0400156A  // <>c__DisplayClass0_0::input
  IL_00B3: ldloc.0
  IL_00B4: ldarg.0
  IL_00B5: ldfld 0x04001569  // <>c__DisplayClass0_0::at
  IL_00BA: ldloc.0
  IL_00BB: sub
  IL_00BC: call 0x0A000C99  // System.MemoryExtensions::AsSpan
  IL_00C1: ldc.i4.0
  IL_00C2: call 0x0A000170  // System.Globalization.CultureInfo::get_InvariantCulture
  IL_00C7: ldloca.s 1
  IL_00C9: call 0x0A000C9A  // System.Decimal::TryParse
  IL_00CE: brtrue.s IL_00D7
  IL_00D0: ldarg.0
  IL_00D1: call 0x060017D1  // RuinaModStudio.Services.SheetFormula::<Evaluate>g__Invalid|0_1
  IL_00D6: throw
  IL_00D7: ldloc.1
  IL_00D8: ret
.end

.method 0x060017D3 RuinaModStudio.Services.SheetFormula::<Evaluate>g__Product|0_3
.header 0x3013 2 0x11000530
  IL_0000: ldarg.0
  IL_0001: call 0x060017D2  // RuinaModStudio.Services.SheetFormula::<Evaluate>g__Term|0_2
  IL_0006: stloc.0
  IL_0007: ldc.i4.s 42
  IL_0009: ldarg.0
  IL_000A: call 0x060017D0  // RuinaModStudio.Services.SheetFormula::<Evaluate>g__Take|0_0
  IL_000F: brfalse.s IL_0020
  IL_0011: ldloc.0
  IL_0012: ldarg.0
  IL_0013: call 0x060017D2  // RuinaModStudio.Services.SheetFormula::<Evaluate>g__Term|0_2
  IL_0018: call 0x0A000BB2  // System.Decimal::op_Multiply
  IL_001D: stloc.0
  IL_001E: br.s IL_0007
  IL_0020: ldc.i4.s 47
  IL_0022: ldarg.0
  IL_0023: call 0x060017D0  // RuinaModStudio.Services.SheetFormula::<Evaluate>g__Take|0_0
  IL_0028: brfalse.s IL_0039
  IL_002A: ldloc.0
  IL_002B: ldarg.0
  IL_002C: call 0x060017D2  // RuinaModStudio.Services.SheetFormula::<Evaluate>g__Term|0_2
  IL_0031: call 0x0A000198  // System.Decimal::op_Division
  IL_0036: stloc.0
  IL_0037: br.s IL_0007
  IL_0039: ldloc.0
  IL_003A: ret
.end

.method 0x060017D4 RuinaModStudio.Services.SheetFormula::<Evaluate>g__Sum|0_4
.header 0x3013 2 0x11000530
  IL_0000: ldarg.0
  IL_0001: call 0x060017D3  // RuinaModStudio.Services.SheetFormula::<Evaluate>g__Product|0_3
  IL_0006: stloc.0
  IL_0007: ldc.i4.s 43
  IL_0009: ldarg.0
  IL_000A: call 0x060017D0  // RuinaModStudio.Services.SheetFormula::<Evaluate>g__Take|0_0
  IL_000F: brfalse.s IL_0020
  IL_0011: ldloc.0
  IL_0012: ldarg.0
  IL_0013: call 0x060017D3  // RuinaModStudio.Services.SheetFormula::<Evaluate>g__Product|0_3
  IL_0018: call 0x0A000BB4  // System.Decimal::op_Addition
  IL_001D: stloc.0
  IL_001E: br.s IL_0007
  IL_0020: ldc.i4.s 45
  IL_0022: ldarg.0
  IL_0023: call 0x060017D0  // RuinaModStudio.Services.SheetFormula::<Evaluate>g__Take|0_0
  IL_0028: brfalse.s IL_0039
  IL_002A: ldloc.0
  IL_002B: ldarg.0
  IL_002C: call 0x060017D3  // RuinaModStudio.Services.SheetFormula::<Evaluate>g__Product|0_3
  IL_0031: call 0x0A000C9B  // System.Decimal::op_Subtraction
  IL_0036: stloc.0
  IL_0037: br.s IL_0007
  IL_0039: ldloc.0
  IL_003A: ret
.end
