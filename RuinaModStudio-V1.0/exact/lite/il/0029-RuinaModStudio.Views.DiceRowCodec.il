
.method 0x06000137 RuinaModStudio.Views.DiceRowCodec::FromCard
.header 0x3013 3 0x0
  IL_0000: ldarg.0
  IL_0001: ldstr 0x70001FA3  // "BehaviourList"
  IL_0006: call 0x0A0001E9  // System.Xml.Linq.XName::op_Implicit
  IL_000B: callvirt 0x0A0001EA  // System.Xml.Linq.XContainer::Element
  IL_0010: dup
  IL_0011: brtrue.s IL_0017
  IL_0013: pop
  IL_0014: ldnull
  IL_0015: br.s IL_004A
  IL_0017: ldstr 0x70001FBF  // "Behaviour"
  IL_001C: call 0x0A0001E9  // System.Xml.Linq.XName::op_Implicit
  IL_0021: call 0x0A0001EB  // System.Xml.Linq.XContainer::Elements
  IL_0026: ldsfld 0x04000075  // <>c::<>9__1_0
  IL_002B: dup
  IL_002C: brtrue.s IL_0045
  IL_002E: pop
  IL_002F: ldsfld 0x04000074  // <>c::<>9
  IL_0034: ldftn 0x06000140  // <>c::<FromCard>b__1_0
  IL_003A: newobj 0x0A0001EC  // ::.ctor
  IL_003F: dup
  IL_0040: stsfld 0x04000075  // <>c::<>9__1_0
  IL_0045: call 0x2B00002B  // System.Linq.Enumerable::Select
  IL_004A: dup
  IL_004B: brtrue.s IL_0053
  IL_004D: pop
  IL_004E: call 0x2B00002C  // System.Array::Empty
  IL_0053: call 0x06000138  // RuinaModStudio.Views.DiceRowCodec::Format
  IL_0058: ret
.end

.method 0x06000138 RuinaModStudio.Views.DiceRowCodec::Format
.header 0x2 8 0x0
  IL_0000: call 0x0A0000CC  // System.Environment::get_NewLine
  IL_0005: ldarg.0
  IL_0006: ldsfld 0x04000073  // <>O::<0>__FormatRow
  IL_000B: dup
  IL_000C: brtrue.s IL_0021
  IL_000E: pop
  IL_000F: ldnull
  IL_0010: ldftn 0x06000139  // RuinaModStudio.Views.DiceRowCodec::FormatRow
  IL_0016: newobj 0x0A0001ED  // ::.ctor
  IL_001B: dup
  IL_001C: stsfld 0x04000073  // <>O::<0>__FormatRow
  IL_0021: call 0x2B00002D  // System.Linq.Enumerable::Select
  IL_0026: call 0x0A0001EE  // System.String::Join
  IL_002B: ret
.end

.method 0x06000139 RuinaModStudio.Views.DiceRowCodec::FormatRow
.header 0x3013 5 0x0
  IL_0000: ldarg.0
  IL_0001: ldsfld 0x04000076  // <>c::<>9__3_0
  IL_0006: dup
  IL_0007: brtrue.s IL_0020
  IL_0009: pop
  IL_000A: ldsfld 0x04000074  // <>c::<>9
  IL_000F: ldftn 0x06000141  // <>c::<FormatRow>b__3_0
  IL_0015: newobj 0x0A0000B3  // ::.ctor
  IL_001A: dup
  IL_001B: stsfld 0x04000076  // <>c::<>9__3_0
  IL_0020: call 0x2B00002E  // System.Linq.Enumerable::Any
  IL_0025: brtrue.s IL_0030
  IL_0027: ldc.i4.s 124
  IL_0029: ldarg.0
  IL_002A: call 0x0A0001EF  // System.String::Join
  IL_002F: ret
  IL_0030: ldstr 0x70001FD3  // "@"
  IL_0035: ldc.i4.s 124
  IL_0037: ldarg.0
  IL_0038: ldsfld 0x04000077  // <>c::<>9__3_1
  IL_003D: dup
  IL_003E: brtrue.s IL_0057
  IL_0040: pop
  IL_0041: ldsfld 0x04000074  // <>c::<>9
  IL_0046: ldftn 0x06000142  // <>c::<FormatRow>b__3_1
  IL_004C: newobj 0x0A0001F0  // ::.ctor
  IL_0051: dup
  IL_0052: stsfld 0x04000077  // <>c::<>9__3_1
  IL_0057: call 0x2B00002F  // System.Linq.Enumerable::Select
  IL_005C: call 0x2B000030  // System.String::Join
  IL_0061: call 0x0A0000DE  // System.String::Concat
  IL_0066: ret
.end

.method 0x0600013A RuinaModStudio.Views.DiceRowCodec::Parse
.header 0x301b 3 0x11000031
  IL_0000: newobj 0x0A0001F2  // ::.ctor
  IL_0005: stloc.0
  IL_0006: ldarg.0
  IL_0007: newobj 0x0A0001F3  // System.IO.StringReader::.ctor
  IL_000C: stloc.1
  IL_000D: ldc.i4.0
  IL_000E: stloc.2
  IL_000F: ldloc.1
  IL_0010: callvirt 0x0A0001F4  // System.IO.TextReader::ReadLine
  IL_0015: stloc.3
  IL_0016: ldloc.3
  IL_0017: brfalse IL_010D
  IL_001C: ldloc.2
  IL_001D: ldc.i4.1
  IL_001E: add
  IL_001F: stloc.2
  IL_0020: ldloc.3
  IL_0021: call 0x0A0000F8  // System.String::IsNullOrWhiteSpace
  IL_0026: brtrue.s IL_000F
  IL_0028: ldloc.3
  IL_0029: ldc.i4.s 64
  IL_002B: callvirt 0x0A0001F5  // System.String::StartsWith
  IL_0030: brtrue.s IL_003D
  IL_0032: ldloc.3
  IL_0033: ldc.i4.s 124
  IL_0035: ldc.i4.0
  IL_0036: callvirt 0x0A0001F6  // System.String::Split
  IL_003B: br.s IL_0044
  IL_003D: ldloc.3
  IL_003E: ldloc.2
  IL_003F: call 0x0600013B  // RuinaModStudio.Views.DiceRowCodec::UnescapeRow
  IL_0044: stloc.s 4
  IL_0046: ldloc.s 4
  IL_0048: ldlen
  IL_0049: conv.i4
  IL_004A: stloc.s 6
  IL_004C: ldloc.s 6
  IL_004E: ldc.i4.5
  IL_004F: blt.s IL_0057
  IL_0051: ldloc.s 6
  IL_0053: ldc.i4.s 9
  IL_0055: ble.s IL_005C
  IL_0057: ldc.i4.1
  IL_0058: stloc.s 7
  IL_005A: br.s IL_005F
  IL_005C: ldc.i4.0
  IL_005D: stloc.s 7
  IL_005F: ldloc.s 7
  IL_0061: brfalse.s IL_00B1
  IL_0063: ldc.i4.s 39
  IL_0065: ldc.i4.2
  IL_0066: newobj 0x0A0000C7  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::.ctor
  IL_006B: stloc.s 8
  IL_006D: ldloca.s 8
  IL_006F: ldstr 0x700018F7  // "第 "
  IL_0074: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_0079: ldloca.s 8
  IL_007B: ldloc.2
  IL_007C: call 0x2B000006  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_0081: ldloca.s 8
  IL_0083: ldstr 0x70001FD7  // " 行有 "
  IL_0088: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_008D: ldloca.s 8
  IL_008F: ldloc.s 4
  IL_0091: ldlen
  IL_0092: conv.i4
  IL_0093: call 0x2B000006  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_0098: ldloca.s 8
  IL_009A: ldstr 0x70001FE1  // " 列。每行需 5 至 9 列，含竖线的文字请在可视化编辑器中填写。"
  IL_009F: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_00A4: ldloca.s 8
  IL_00A6: call 0x0A0000CE  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::ToStringAndClear
  IL_00AB: newobj 0x0A0001F7  // System.IO.InvalidDataException::.ctor
  IL_00B0: throw
  IL_00B1: ldarg.1
  IL_00B2: brfalse.s IL_0100
  IL_00B4: ldloc.s 4
  IL_00B6: call 0x0600013C  // RuinaModStudio.Views.DiceRowCodec::Error
  IL_00BB: stloc.s 5
  IL_00BD: ldloc.s 5
  IL_00BF: brfalse.s IL_0100
  IL_00C1: ldc.i4.5
  IL_00C2: ldc.i4.2
  IL_00C3: newobj 0x0A0000C7  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::.ctor
  IL_00C8: stloc.s 9
  IL_00CA: ldloca.s 9
  IL_00CC: ldstr 0x700018F7  // "第 "
  IL_00D1: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_00D6: ldloca.s 9
  IL_00D8: ldloc.2
  IL_00D9: call 0x2B000006  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_00DE: ldloca.s 9
  IL_00E0: ldstr 0x70002025  // " 行："
  IL_00E5: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_00EA: ldloca.s 9
  IL_00EC: ldloc.s 5
  IL_00EE: call 0x0A0000CB  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_00F3: ldloca.s 9
  IL_00F5: call 0x0A0000CE  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::ToStringAndClear
  IL_00FA: newobj 0x0A0001F7  // System.IO.InvalidDataException::.ctor
  IL_00FF: throw
  IL_0100: ldloc.0
  IL_0101: ldloc.s 4
  IL_0103: callvirt 0x0A0001F8  // ::Add
  IL_0108: br IL_000F
  IL_010D: ldloc.0
  IL_010E: stloc.s 10
  IL_0110: leave.s IL_011C
  IL_0112: ldloc.1
  IL_0113: brfalse.s IL_011B
  IL_0115: ldloc.1
  IL_0116: callvirt 0x0A00005F  // System.IDisposable::Dispose
  IL_011B: endfinally
  IL_011C: ldloc.s 10
  IL_011E: ret
.eh.fat 2 13 261 274 10 0
.end

.method 0x0600013B RuinaModStudio.Views.DiceRowCodec::UnescapeRow
.header 0x3013 3 0x11000032
  IL_0000: ldc.i4.s 9
  IL_0002: newobj 0x0A0001F9  // ::.ctor
  IL_0007: stloc.0
  IL_0008: newobj 0x0A000174  // System.Text.StringBuilder::.ctor
  IL_000D: stloc.1
  IL_000E: ldc.i4.1
  IL_000F: stloc.2
  IL_0010: br IL_0135
  IL_0015: ldarg.0
  IL_0016: ldloc.2
  IL_0017: callvirt 0x0A0000D1  // System.String::get_Chars
  IL_001C: stloc.3
  IL_001D: ldloc.3
  IL_001E: ldc.i4.s 124
  IL_0020: bne.un.s IL_003A
  IL_0022: ldloc.0
  IL_0023: ldloc.1
  IL_0024: callvirt 0x0A00001C  // System.Object::ToString
  IL_0029: callvirt 0x0A0001FA  // ::Add
  IL_002E: ldloc.1
  IL_002F: callvirt 0x0A0001FB  // System.Text.StringBuilder::Clear
  IL_0034: pop
  IL_0035: br IL_0131
  IL_003A: ldloc.3
  IL_003B: ldc.i4.s 92
  IL_003D: bne.un IL_0129
  IL_0042: ldloc.2
  IL_0043: ldc.i4.1
  IL_0044: add
  IL_0045: dup
  IL_0046: stloc.2
  IL_0047: ldarg.0
  IL_0048: callvirt 0x0A0000D0  // System.String::get_Length
  IL_004D: bne.un.s IL_0086
  IL_004F: ldloca.s 4
  IL_0051: ldc.i4.s 23
  IL_0053: ldc.i4.1
  IL_0054: call 0x0A0000C7  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::.ctor
  IL_0059: ldloca.s 4
  IL_005B: ldstr 0x700018F7  // "第 "
  IL_0060: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_0065: ldloca.s 4
  IL_0067: ldarg.1
  IL_0068: call 0x2B000006  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_006D: ldloca.s 4
  IL_006F: ldstr 0x7000202D  // " 行末尾缺少转义字符。反斜线请写成 \\\\。"
  IL_0074: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_0079: ldloca.s 4
  IL_007B: call 0x0A0000CE  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::ToStringAndClear
  IL_0080: newobj 0x0A0001F7  // System.IO.InvalidDataException::.ctor
  IL_0085: throw
  IL_0086: ldarg.0
  IL_0087: ldloc.2
  IL_0088: callvirt 0x0A0000D1  // System.String::get_Chars
  IL_008D: stloc.s 6
  IL_008F: ldloc.s 6
  IL_0091: ldc.i4.s 110
  IL_0093: bgt.un.s IL_00A3
  IL_0095: ldloc.s 6
  IL_0097: ldc.i4.s 92
  IL_0099: beq.s IL_00B7
  IL_009B: ldloc.s 6
  IL_009D: ldc.i4.s 110
  IL_009F: beq.s IL_00C9
  IL_00A1: br.s IL_00D5
  IL_00A3: ldloc.s 6
  IL_00A5: ldc.i4.s 114
  IL_00A7: beq.s IL_00C3
  IL_00A9: ldloc.s 6
  IL_00AB: ldc.i4.s 116
  IL_00AD: beq.s IL_00CF
  IL_00AF: ldloc.s 6
  IL_00B1: ldc.i4.s 124
  IL_00B3: beq.s IL_00BD
  IL_00B5: br.s IL_00D5
  IL_00B7: ldc.i4.s 92
  IL_00B9: stloc.s 5
  IL_00BB: br.s IL_0126
  IL_00BD: ldc.i4.s 124
  IL_00BF: stloc.s 5
  IL_00C1: br.s IL_0126
  IL_00C3: ldc.i4.s 13
  IL_00C5: stloc.s 5
  IL_00C7: br.s IL_0126
  IL_00C9: ldc.i4.s 10
  IL_00CB: stloc.s 5
  IL_00CD: br.s IL_0126
  IL_00CF: ldc.i4.s 9
  IL_00D1: stloc.s 5
  IL_00D3: br.s IL_0126
  IL_00D5: ldloca.s 7
  IL_00D7: ldc.i4.s 23
  IL_00D9: ldc.i4.2
  IL_00DA: call 0x0A0000C7  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::.ctor
  IL_00DF: ldloca.s 7
  IL_00E1: ldstr 0x700018F7  // "第 "
  IL_00E6: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_00EB: ldloca.s 7
  IL_00ED: ldarg.1
  IL_00EE: call 0x2B000006  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_00F3: ldloca.s 7
  IL_00F5: ldstr 0x70002059  // " 行中有未知转义 \\"
  IL_00FA: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_00FF: ldloca.s 7
  IL_0101: ldarg.0
  IL_0102: ldloc.2
  IL_0103: callvirt 0x0A0000D1  // System.String::get_Chars
  IL_0108: call 0x2B000031  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_010D: ldloca.s 7
  IL_010F: ldstr 0x7000206F  // "。反斜线请写成 \\\\。"
  IL_0114: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_0119: ldloca.s 7
  IL_011B: call 0x0A0000CE  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::ToStringAndClear
  IL_0120: newobj 0x0A0001F7  // System.IO.InvalidDataException::.ctor
  IL_0125: throw
  IL_0126: ldloc.s 5
  IL_0128: stloc.3
  IL_0129: ldloc.1
  IL_012A: ldloc.3
  IL_012B: callvirt 0x0A000176  // System.Text.StringBuilder::Append
  IL_0130: pop
  IL_0131: ldloc.2
  IL_0132: ldc.i4.1
  IL_0133: add
  IL_0134: stloc.2
  IL_0135: ldloc.2
  IL_0136: ldarg.0
  IL_0137: callvirt 0x0A0000D0  // System.String::get_Length
  IL_013C: blt IL_0015
  IL_0141: ldloc.0
  IL_0142: ldloc.1
  IL_0143: callvirt 0x0A00001C  // System.Object::ToString
  IL_0148: callvirt 0x0A0001FA  // ::Add
  IL_014D: ldloc.0
  IL_014E: callvirt 0x0A00016D  // ::ToArray
  IL_0153: ret
.end

.method 0x0600013C RuinaModStudio.Views.DiceRowCodec::Error
.header 0x301b 4 0x11000033
  IL_0000: ldarg.0
  IL_0001: ldc.i4.0
  IL_0002: ldelem.ref
  IL_0003: ldc.i4.7
  IL_0004: call 0x0A000170  // System.Globalization.CultureInfo::get_InvariantCulture
  IL_0009: ldloca.s 0
  IL_000B: call 0x0A0001FC  // System.Int32::TryParse
  IL_0010: brfalse.s IL_0024
  IL_0012: ldarg.0
  IL_0013: ldc.i4.1
  IL_0014: ldelem.ref
  IL_0015: ldc.i4.7
  IL_0016: call 0x0A000170  // System.Globalization.CultureInfo::get_InvariantCulture
  IL_001B: ldloca.s 1
  IL_001D: call 0x0A0001FC  // System.Int32::TryParse
  IL_0022: brtrue.s IL_002A
  IL_0024: ldstr 0x70002087  // "最小值和最大值必须是整数。"
  IL_0029: ret
  IL_002A: ldloc.0
  IL_002B: ldloc.1
  IL_002C: ble.s IL_0034
  IL_002E: ldstr 0x700020A3  // "最小值不能大于最大值。"
  IL_0033: ret
  IL_0034: ldc.i4.0
  IL_0035: stloc.2
  IL_0036: br.s IL_005D
  IL_0038: nop
  IL_0039: ldarg.0
  IL_003A: ldloc.2
  IL_003B: ldelem.ref
  IL_003C: call 0x0A0001FD  // System.Xml.XmlConvert::VerifyXmlChars
  IL_0041: pop
  IL_0042: leave.s IL_0059
  IL_0044: pop
  IL_0045: ldsfld 0x04000072  // RuinaModStudio.Views.DiceRowCodec::Keys
  IL_004A: ldloc.2
  IL_004B: ldelem.ref
  IL_004C: ldstr 0x700020BB  // " 含有 XML 不支持的字符。"
  IL_0051: call 0x0A0000DE  // System.String::Concat
  IL_0056: stloc.3
  IL_0057: leave.s IL_0065
  IL_0059: ldloc.2
  IL_005A: ldc.i4.1
  IL_005B: add
  IL_005C: stloc.2
  IL_005D: ldloc.2
  IL_005E: ldarg.0
  IL_005F: ldlen
  IL_0060: conv.i4
  IL_0061: blt.s IL_0038
  IL_0063: ldnull
  IL_0064: ret
  IL_0065: ldloc.3
  IL_0066: ret
.eh.small 0 57 11 68 21 16777335
.end

.method 0x0600013D RuinaModStudio.Views.DiceRowCodec::.cctor
.header 0x3013 4 0x0
  IL_0000: ldc.i4.s 9
  IL_0002: newarr 0x01000006  // System.String
  IL_0007: dup
  IL_0008: ldc.i4.0
  IL_0009: ldstr 0x700020DB  // "Min"
  IL_000E: stelem.ref
  IL_000F: dup
  IL_0010: ldc.i4.1
  IL_0011: ldstr 0x700020E3  // "Dice"
  IL_0016: stelem.ref
  IL_0017: dup
  IL_0018: ldc.i4.2
  IL_0019: ldstr 0x700020ED  // "Type"
  IL_001E: stelem.ref
  IL_001F: dup
  IL_0020: ldc.i4.3
  IL_0021: ldstr 0x70001B33  // "Detail"
  IL_0026: stelem.ref
  IL_0027: dup
  IL_0028: ldc.i4.4
  IL_0029: ldstr 0x70001B41  // "Motion"
  IL_002E: stelem.ref
  IL_002F: dup
  IL_0030: ldc.i4.5
  IL_0031: ldstr 0x70001B4F  // "EffectRes"
  IL_0036: stelem.ref
  IL_0037: dup
  IL_0038: ldc.i4.6
  IL_0039: ldstr 0x70001B7B  // "Script"
  IL_003E: stelem.ref
  IL_003F: dup
  IL_0040: ldc.i4.7
  IL_0041: ldstr 0x700020F7  // "Desc"
  IL_0046: stelem.ref
  IL_0047: dup
  IL_0048: ldc.i4.8
  IL_0049: ldstr 0x70001BAD  // "ActionScript"
  IL_004E: stelem.ref
  IL_004F: stsfld 0x04000072  // RuinaModStudio.Views.DiceRowCodec::Keys
  IL_0054: ret
.end

.method 0x0600013E <>c::.cctor
.header 0x2 8 0x0
  IL_0000: newobj 0x0600013F  // <>c::.ctor
  IL_0005: stsfld 0x04000074  // <>c::<>9
  IL_000A: ret
.end

.method 0x06000140 <>c::<FromCard>b__1_0
.header 0x3013 3 0x11000034
  IL_0000: newobj 0x06000143  // <>c__DisplayClass1_0::.ctor
  IL_0005: stloc.0
  IL_0006: ldloc.0
  IL_0007: ldarg.1
  IL_0008: stfld 0x04000078  // <>c__DisplayClass1_0::die
  IL_000D: ldsfld 0x04000072  // RuinaModStudio.Views.DiceRowCodec::Keys
  IL_0012: ldloc.0
  IL_0013: ldftn 0x06000144  // <>c__DisplayClass1_0::<FromCard>b__1
  IL_0019: newobj 0x0A0001F0  // ::.ctor
  IL_001E: call 0x2B00002F  // System.Linq.Enumerable::Select
  IL_0023: call 0x2B000003  // System.Linq.Enumerable::ToArray
  IL_0028: ret
.end

.method 0x06000141 <>c::<FormatRow>b__3_0
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: ldc.i4.4
  IL_0002: newarr 0x01000086  // System.Char
  IL_0007: dup
  IL_0008: ldtoken 0x040016E7  // <PrivateImplementationDetails>::E1C31FC77B2963A4E81468D9F5950CDDEE6EC98BDCFBDF1A2D32FF0AAFEA6B0B
  IL_000D: call 0x0A0001FE  // System.Runtime.CompilerServices.RuntimeHelpers::InitializeArray
  IL_0012: callvirt 0x0A0000F9  // System.String::IndexOfAny
  IL_0017: ldc.i4.0
  IL_0018: clt
  IL_001A: ldc.i4.0
  IL_001B: ceq
  IL_001D: ret
.end

.method 0x06000142 <>c::<FormatRow>b__3_1
.header 0x3013 3 0x0
  IL_0000: ldarg.1
  IL_0001: ldstr 0x70002101  // "\\"
  IL_0006: ldstr 0x70002105  // "\\\\"
  IL_000B: callvirt 0x0A0001FF  // System.String::Replace
  IL_0010: ldstr 0x7000210B  // "|"
  IL_0015: ldstr 0x7000210F  // "\\|"
  IL_001A: callvirt 0x0A0001FF  // System.String::Replace
  IL_001F: ldstr 0x70002115  // "\r"
  IL_0024: ldstr 0x70002119  // "\\r"
  IL_0029: callvirt 0x0A0001FF  // System.String::Replace
  IL_002E: ldstr 0x7000211F  // "\n"
  IL_0033: ldstr 0x70002123  // "\\n"
  IL_0038: callvirt 0x0A0001FF  // System.String::Replace
  IL_003D: ldstr 0x70002129  // "\t"
  IL_0042: ldstr 0x7000212D  // "\\t"
  IL_0047: callvirt 0x0A0001FF  // System.String::Replace
  IL_004C: ret
.end

.method 0x06000144 <>c__DisplayClass1_0::<FromCard>b__1
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04000078  // <>c__DisplayClass1_0::die
  IL_0006: ldarg.1
  IL_0007: call 0x0A0001E9  // System.Xml.Linq.XName::op_Implicit
  IL_000C: callvirt 0x0A000200  // System.Xml.Linq.XElement::Attribute
  IL_0011: call 0x0A000201  // System.Xml.Linq.XAttribute::op_Explicit
  IL_0016: dup
  IL_0017: brtrue.s IL_001F
  IL_0019: pop
  IL_001A: ldstr 0x700012C1  // ""
  IL_001F: ret
.end
