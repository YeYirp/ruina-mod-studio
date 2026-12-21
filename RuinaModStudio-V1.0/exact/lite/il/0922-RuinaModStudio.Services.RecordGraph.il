
.method 0x060014D3 RuinaModStudio.Services.RecordGraph::Describe
.header 0x3013 3 0x110004e3
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04001417  // RuinaModStudio.Services.RecordGraph::Rows
  IL_0006: ldarg.1
  IL_0007: ldloca.s 0
  IL_0009: callvirt 0x0A00040B  // ::TryGetValue
  IL_000E: brtrue.s IL_0036
  IL_0010: ldloca.s 1
  IL_0012: ldc.i4.s 13
  IL_0014: ldc.i4.1
  IL_0015: call 0x0A0000C7  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::.ctor
  IL_001A: ldloca.s 1
  IL_001C: ldarg.1
  IL_001D: call 0x2B0000FD  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_0022: ldloca.s 1
  IL_0024: ldstr 0x70026C23  // "   ·   本工程未找到"
  IL_0029: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_002E: ldloca.s 1
  IL_0030: call 0x0A0000CE  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::ToStringAndClear
  IL_0035: ret
  IL_0036: ldloca.s 2
  IL_0038: ldc.i4.3
  IL_0039: ldc.i4.2
  IL_003A: call 0x0A0000C7  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::.ctor
  IL_003F: ldloca.s 2
  IL_0041: ldarg.1
  IL_0042: call 0x2B0000FD  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_0047: ldloca.s 2
  IL_0049: ldstr 0x70003B68  // "   "
  IL_004E: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_0053: ldloca.s 2
  IL_0055: ldloc.0
  IL_0056: ldfld 0x0A00034A  // ::Item1
  IL_005B: call 0x0A0000CB  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_0060: ldloca.s 2
  IL_0062: call 0x0A0000CE  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::ToStringAndClear
  IL_0067: ret
.end

.method 0x060014D4 RuinaModStudio.Services.RecordGraph::Related
.header 0x2 8 0x0
  IL_0000: ldc.i4.s -2
  IL_0002: newobj 0x060014F0  // <Related>d__3::.ctor
  IL_0007: dup
  IL_0008: ldarg.0
  IL_0009: stfld 0x04001435  // <Related>d__3::<>4__this
  IL_000E: dup
  IL_000F: ldarg.1
  IL_0010: stfld 0x04001434  // <Related>d__3::<>3__key
  IL_0015: ret
.end

.method 0x060014D5 RuinaModStudio.Services.RecordGraph::Impact
.header 0x3013 3 0x110004e4
  IL_0000: newobj 0x060014DF  // <>c__DisplayClass4_0::.ctor
  IL_0005: stloc.0
  IL_0006: ldloc.0
  IL_0007: ldarg.1
  IL_0008: stfld 0x0400141F  // <>c__DisplayClass4_0::key
  IL_000D: ldloc.0
  IL_000E: ldarg.0
  IL_000F: stfld 0x04001420  // <>c__DisplayClass4_0::<>4__this
  IL_0014: ldarg.0
  IL_0015: ldfld 0x04001418  // RuinaModStudio.Services.RecordGraph::Links
  IL_001A: ldloc.0
  IL_001B: ldftn 0x060014E0  // <>c__DisplayClass4_0::<Impact>b__0
  IL_0021: newobj 0x0A00072A  // ::.ctor
  IL_0026: call 0x2B00038A  // System.Linq.Enumerable::Where
  IL_002B: ldsfld 0x0400141B  // <>c::<>9__4_1
  IL_0030: dup
  IL_0031: brtrue.s IL_004A
  IL_0033: pop
  IL_0034: ldsfld 0x04001419  // <>c::<>9
  IL_0039: ldftn 0x060014DB  // <>c::<Impact>b__4_1
  IL_003F: newobj 0x0A00072B  // ::.ctor
  IL_0044: dup
  IL_0045: stsfld 0x0400141B  // <>c::<>9__4_1
  IL_004A: call 0x2B0005A8  // System.Linq.Enumerable::GroupBy
  IL_004F: ldloc.0
  IL_0050: ldftn 0x060014E1  // <>c__DisplayClass4_0::<Impact>b__2
  IL_0056: newobj 0x0A000BDD  // ::.ctor
  IL_005B: call 0x2B0005A9  // System.Linq.Enumerable::Select
  IL_0060: ret
.end

.method 0x060014D6 RuinaModStudio.Services.RecordGraph::Tree
.header 0x2 8 0x0
  IL_0000: newobj 0x060014E2  // <>c__DisplayClass5_0::.ctor
  IL_0005: dup
  IL_0006: ldarg.0
  IL_0007: stfld 0x04001422  // <>c__DisplayClass5_0::<>4__this
  IL_000C: dup
  IL_000D: newobj 0x0A00093B  // ::.ctor
  IL_0012: stfld 0x04001421  // <>c__DisplayClass5_0::visited
  IL_0017: ldarg.1
  IL_0018: ldc.i4.0
  IL_0019: callvirt 0x060014E3  // <>c__DisplayClass5_0::<Tree>g__Visit|0
  IL_001E: ret
.end

.method 0x060014D7 RuinaModStudio.Services.RecordGraph::.ctor
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: newobj 0x0A000BDE  // ::.ctor
  IL_0006: stfld 0x04001417  // RuinaModStudio.Services.RecordGraph::Rows
  IL_000B: ldarg.0
  IL_000C: newobj 0x0A000BDF  // ::.ctor
  IL_0011: stfld 0x04001418  // RuinaModStudio.Services.RecordGraph::Links
  IL_0016: ldarg.0
  IL_0017: call 0x0A000008  // System.Object::.ctor
  IL_001C: ret
.end

.method 0x060014D8 <>c::.cctor
.header 0x2 8 0x0
  IL_0000: newobj 0x060014D9  // <>c::.ctor
  IL_0005: stsfld 0x04001419  // <>c::<>9
  IL_000A: ret
.end

.method 0x060014DA <>c::<Related>b__3_1
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: ldfld 0x0A0005D2  // ::Item1
  IL_0006: ldarg.1
  IL_0007: ldfld 0x0A000529  // ::Item2
  IL_000C: ldarg.1
  IL_000D: ldfld 0x0A000A05  // ::Item3
  IL_0012: newobj 0x0A000BE0  // ::.ctor
  IL_0017: ret
.end

.method 0x060014DB <>c::<Impact>b__4_1
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: ldfld 0x0A0005D2  // ::Item1
  IL_0006: ret
.end

.method 0x060014DC <>c::<Tree>b__5_2
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: ldfld 0x0A000529  // ::Item2
  IL_0006: ldarg.1
  IL_0007: ldfld 0x0A000A05  // ::Item3
  IL_000C: newobj 0x0A000BE1  // ::.ctor
  IL_0011: ret
.end

.method 0x060014DE <>c__DisplayClass3_0::<Related>b__0
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: ldfld 0x0A0005D2  // ::Item1
  IL_0006: ldarg.0
  IL_0007: ldfld 0x0400141D  // <>c__DisplayClass3_0::key
  IL_000C: call 0x060014CB  // RuinaModStudio.Services.RecordKey::op_Equality
  IL_0011: brtrue.s IL_0025
  IL_0013: ldarg.1
  IL_0014: ldfld 0x0A000529  // ::Item2
  IL_0019: ldarg.0
  IL_001A: ldfld 0x0400141D  // <>c__DisplayClass3_0::key
  IL_001F: call 0x060014CB  // RuinaModStudio.Services.RecordKey::op_Equality
  IL_0024: ret
  IL_0025: ldc.i4.1
  IL_0026: ret
.end

.method 0x060014E0 <>c__DisplayClass4_0::<Impact>b__0
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: ldfld 0x0A000529  // ::Item2
  IL_0006: ldarg.0
  IL_0007: ldfld 0x0400141F  // <>c__DisplayClass4_0::key
  IL_000C: call 0x060014CB  // RuinaModStudio.Services.RecordKey::op_Equality
  IL_0011: brfalse.s IL_0025
  IL_0013: ldarg.1
  IL_0014: ldfld 0x0A0005D2  // ::Item1
  IL_0019: ldarg.0
  IL_001A: ldfld 0x0400141F  // <>c__DisplayClass4_0::key
  IL_001F: call 0x060014CA  // RuinaModStudio.Services.RecordKey::op_Inequality
  IL_0024: ret
  IL_0025: ldc.i4.0
  IL_0026: ret
.end

.method 0x060014E1 <>c__DisplayClass4_0::<Impact>b__2
.header 0x3013 3 0x11000012
  IL_0000: ldloca.s 0
  IL_0002: ldc.i4.4
  IL_0003: ldc.i4.2
  IL_0004: call 0x0A0000C7  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::.ctor
  IL_0009: ldloca.s 0
  IL_000B: ldarg.0
  IL_000C: ldfld 0x04001420  // <>c__DisplayClass4_0::<>4__this
  IL_0011: ldarg.1
  IL_0012: callvirt 0x0A000BE2  // ::get_Key
  IL_0017: call 0x060014D3  // RuinaModStudio.Services.RecordGraph::Describe
  IL_001C: call 0x0A0000CB  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_0021: ldloca.s 0
  IL_0023: ldstr 0x70026C3F  // "  × "
  IL_0028: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_002D: ldloca.s 0
  IL_002F: ldarg.1
  IL_0030: call 0x2B0005AA  // System.Linq.Enumerable::Count
  IL_0035: call 0x2B000006  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_003A: ldloca.s 0
  IL_003C: call 0x0A0000CE  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::ToStringAndClear
  IL_0041: ret
.end

.method 0x060014E3 <>c__DisplayClass5_0::<Tree>g__Visit|0
.header 0x2 8 0x0
  IL_0000: ldc.i4.s -2
  IL_0002: newobj 0x060014E4  // <<Tree>g__Visit|0>d::.ctor
  IL_0007: dup
  IL_0008: ldarg.0
  IL_0009: stfld 0x0400142A  // <<Tree>g__Visit|0>d::<>4__this
  IL_000E: dup
  IL_000F: ldarg.1
  IL_0010: stfld 0x04001427  // <<Tree>g__Visit|0>d::<>3__key
  IL_0015: dup
  IL_0016: ldarg.2
  IL_0017: stfld 0x04001429  // <<Tree>g__Visit|0>d::<>3__depth
  IL_001C: ret
.end

.method 0x060014E4 <<Tree>g__Visit|0>d::.ctor
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x0A000008  // System.Object::.ctor
  IL_0006: ldarg.0
  IL_0007: ldarg.1
  IL_0008: stfld 0x04001423  // <<Tree>g__Visit|0>d::<>1__state
  IL_000D: ldarg.0
  IL_000E: call 0x0A0004E5  // System.Environment::get_CurrentManagedThreadId
  IL_0013: stfld 0x04001425  // <<Tree>g__Visit|0>d::<>l__initialThreadId
  IL_0018: ret
.end

.method 0x060014E5 <<Tree>g__Visit|0>d::System.IDisposable.Dispose
.header 0x301b 2 0x11000020
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04001423  // <<Tree>g__Visit|0>d::<>1__state
  IL_0006: stloc.0
  IL_0007: ldloc.0
  IL_0008: ldc.i4.s -4
  IL_000A: sub
  IL_000B: ldc.i4.1
  IL_000C: ble.un.s IL_0014
  IL_000E: ldloc.0
  IL_000F: ldc.i4.1
  IL_0010: sub
  IL_0011: ldc.i4.1
  IL_0012: bgt.un.s IL_0031
  IL_0014: nop
  IL_0015: ldloc.0
  IL_0016: ldc.i4.s -4
  IL_0018: beq.s IL_0020
  IL_001A: ldloc.0
  IL_001B: ldc.i4.2
  IL_001C: beq.s IL_0020
  IL_001E: leave.s IL_0031
  IL_0020: nop
  IL_0021: leave.s IL_0031
  IL_0023: ldarg.0
  IL_0024: call 0x060014E8  // <<Tree>g__Visit|0>d::<>m__Finally2
  IL_0029: endfinally
  IL_002A: ldarg.0
  IL_002B: call 0x060014E7  // <<Tree>g__Visit|0>d::<>m__Finally1
  IL_0030: endfinally
  IL_0031: ldarg.0
  IL_0032: ldnull
  IL_0033: stfld 0x0400142B  // <<Tree>g__Visit|0>d::<>7__wrap1
  IL_0038: ldarg.0
  IL_0039: ldnull
  IL_003A: stfld 0x0400142C  // <<Tree>g__Visit|0>d::<next>5__3
  IL_003F: ldarg.0
  IL_0040: ldnull
  IL_0041: stfld 0x0400142D  // <<Tree>g__Visit|0>d::<>7__wrap3
  IL_0046: ldarg.0
  IL_0047: ldc.i4.s -2
  IL_0049: stfld 0x04001423  // <<Tree>g__Visit|0>d::<>1__state
  IL_004E: ret
.eh.small 2 33 2 35 7 0
.eh.small 2 21 21 42 7 0
.end

.method 0x060014E6 <<Tree>g__Visit|0>d::MoveNext
.header 0x301b 8 0x110004e5
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04001423  // <<Tree>g__Visit|0>d::<>1__state
  IL_0006: stloc.1
  IL_0007: ldarg.0
  IL_0008: ldfld 0x0400142A  // <<Tree>g__Visit|0>d::<>4__this
  IL_000D: stloc.2
  IL_000E: ldloc.1
  IL_000F: switch IL_0027,IL_019C,IL_01ED
  IL_0020: ldc.i4.0
  IL_0021: stloc.0
  IL_0022: leave IL_023E
  IL_0027: ldarg.0
  IL_0028: ldc.i4.m1
  IL_0029: stfld 0x04001423  // <<Tree>g__Visit|0>d::<>1__state
  IL_002E: newobj 0x060014EE  // <>c__DisplayClass5_1::.ctor
  IL_0033: stloc.3
  IL_0034: ldloc.3
  IL_0035: ldarg.0
  IL_0036: ldfld 0x04001426  // <<Tree>g__Visit|0>d::key
  IL_003B: stfld 0x0400142E  // <>c__DisplayClass5_1::key
  IL_0040: ldarg.0
  IL_0041: ldfld 0x04001428  // <<Tree>g__Visit|0>d::depth
  IL_0046: ldc.i4.8
  IL_0047: bgt.s IL_005C
  IL_0049: ldloc.2
  IL_004A: ldfld 0x04001421  // <>c__DisplayClass5_0::visited
  IL_004F: ldloc.3
  IL_0050: ldfld 0x0400142E  // <>c__DisplayClass5_1::key
  IL_0055: callvirt 0x0A000941  // ::Add
  IL_005A: brtrue.s IL_0063
  IL_005C: ldc.i4.0
  IL_005D: stloc.0
  IL_005E: leave IL_023E
  IL_0063: ldarg.0
  IL_0064: ldloc.2
  IL_0065: ldfld 0x04001422  // <>c__DisplayClass5_0::<>4__this
  IL_006A: ldfld 0x04001418  // RuinaModStudio.Services.RecordGraph::Links
  IL_006F: ldloc.3
  IL_0070: ldfld 0x0400142F  // <>c__DisplayClass5_1::<>9__1
  IL_0075: dup
  IL_0076: brtrue.s IL_0090
  IL_0078: pop
  IL_0079: ldloc.3
  IL_007A: ldloc.3
  IL_007B: ldftn 0x060014EF  // <>c__DisplayClass5_1::<Tree>b__1
  IL_0081: newobj 0x0A00072A  // ::.ctor
  IL_0086: dup
  IL_0087: stloc.s 4
  IL_0089: stfld 0x0400142F  // <>c__DisplayClass5_1::<>9__1
  IL_008E: ldloc.s 4
  IL_0090: call 0x2B00038A  // System.Linq.Enumerable::Where
  IL_0095: ldsfld 0x0400141C  // <>c::<>9__5_2
  IL_009A: dup
  IL_009B: brtrue.s IL_00B4
  IL_009D: pop
  IL_009E: ldsfld 0x04001419  // <>c::<>9
  IL_00A3: ldftn 0x060014DC  // <>c::<Tree>b__5_2
  IL_00A9: newobj 0x0A000BE3  // ::.ctor
  IL_00AE: dup
  IL_00AF: stsfld 0x0400141C  // <>c::<>9__5_2
  IL_00B4: call 0x2B0005AB  // System.Linq.Enumerable::GroupBy
  IL_00B9: callvirt 0x0A000BE4  // ::GetEnumerator
  IL_00BE: stfld 0x0400142B  // <<Tree>g__Visit|0>d::<>7__wrap1
  IL_00C3: ldarg.0
  IL_00C4: ldc.i4.s -3
  IL_00C6: stfld 0x04001423  // <<Tree>g__Visit|0>d::<>1__state
  IL_00CB: br IL_0216
  IL_00D0: ldarg.0
  IL_00D1: ldfld 0x0400142B  // <<Tree>g__Visit|0>d::<>7__wrap1
  IL_00D6: callvirt 0x0A000BE5  // ::get_Current
  IL_00DB: stloc.s 5
  IL_00DD: ldarg.0
  IL_00DE: ldloc.s 5
  IL_00E0: callvirt 0x0A000BE6  // ::get_Key
  IL_00E5: ldfld 0x0A000531  // ::Item1
  IL_00EA: stfld 0x0400142C  // <<Tree>g__Visit|0>d::<next>5__3
  IL_00EF: ldarg.0
  IL_00F0: ldarg.0
  IL_00F1: ldfld 0x0400142C  // <<Tree>g__Visit|0>d::<next>5__3
  IL_00F6: ldc.i4.6
  IL_00F7: newarr 0x01000006  // System.String
  IL_00FC: dup
  IL_00FD: ldc.i4.0
  IL_00FE: ldc.i4.s 32
  IL_0100: ldarg.0
  IL_0101: ldfld 0x04001428  // <<Tree>g__Visit|0>d::depth
  IL_0106: ldc.i4.5
  IL_0107: mul
  IL_0108: newobj 0x0A000BE7  // System.String::.ctor
  IL_010D: stelem.ref
  IL_010E: dup
  IL_010F: ldc.i4.1
  IL_0110: ldstr 0x70026C49  // "↳ "
  IL_0115: stelem.ref
  IL_0116: dup
  IL_0117: ldc.i4.2
  IL_0118: ldloc.2
  IL_0119: ldfld 0x04001422  // <>c__DisplayClass5_0::<>4__this
  IL_011E: ldarg.0
  IL_011F: ldfld 0x0400142C  // <<Tree>g__Visit|0>d::<next>5__3
  IL_0124: call 0x060014D3  // RuinaModStudio.Services.RecordGraph::Describe
  IL_0129: stelem.ref
  IL_012A: dup
  IL_012B: ldc.i4.3
  IL_012C: ldstr 0x700030B4  // "  ·  "
  IL_0131: stelem.ref
  IL_0132: dup
  IL_0133: ldc.i4.4
  IL_0134: ldloc.s 5
  IL_0136: callvirt 0x0A000BE6  // ::get_Key
  IL_013B: ldfld 0x0A000514  // ::Item2
  IL_0140: stelem.ref
  IL_0141: dup
  IL_0142: ldc.i4.5
  IL_0143: ldloc.s 5
  IL_0145: call 0x2B0005AA  // System.Linq.Enumerable::Count
  IL_014A: ldc.i4.1
  IL_014B: bgt.s IL_0154
  IL_014D: ldstr 0x700012C1  // ""
  IL_0152: br.s IL_017E
  IL_0154: ldc.i4.3
  IL_0155: ldc.i4.1
  IL_0156: newobj 0x0A0000C7  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::.ctor
  IL_015B: stloc.s 6
  IL_015D: ldloca.s 6
  IL_015F: ldstr 0x7000E64B  // " × "
  IL_0164: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_0169: ldloca.s 6
  IL_016B: ldloc.s 5
  IL_016D: call 0x2B0005AA  // System.Linq.Enumerable::Count
  IL_0172: call 0x2B000006  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_0177: ldloca.s 6
  IL_0179: call 0x0A0000CE  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::ToStringAndClear
  IL_017E: stelem.ref
  IL_017F: call 0x0A0008F0  // System.String::Concat
  IL_0184: newobj 0x0A000BE1  // ::.ctor
  IL_0189: stfld 0x04001424  // <<Tree>g__Visit|0>d::<>2__current
  IL_018E: ldarg.0
  IL_018F: ldc.i4.1
  IL_0190: stfld 0x04001423  // <<Tree>g__Visit|0>d::<>1__state
  IL_0195: ldc.i4.1
  IL_0196: stloc.0
  IL_0197: leave IL_023E
  IL_019C: ldarg.0
  IL_019D: ldc.i4.s -3
  IL_019F: stfld 0x04001423  // <<Tree>g__Visit|0>d::<>1__state
  IL_01A4: ldarg.0
  IL_01A5: ldloc.2
  IL_01A6: ldarg.0
  IL_01A7: ldfld 0x0400142C  // <<Tree>g__Visit|0>d::<next>5__3
  IL_01AC: ldarg.0
  IL_01AD: ldfld 0x04001428  // <<Tree>g__Visit|0>d::depth
  IL_01B2: ldc.i4.1
  IL_01B3: add
  IL_01B4: call 0x060014E3  // <>c__DisplayClass5_0::<Tree>g__Visit|0
  IL_01B9: callvirt 0x0A000BE8  // ::GetEnumerator
  IL_01BE: stfld 0x0400142D  // <<Tree>g__Visit|0>d::<>7__wrap3
  IL_01C3: ldarg.0
  IL_01C4: ldc.i4.s -4
  IL_01C6: stfld 0x04001423  // <<Tree>g__Visit|0>d::<>1__state
  IL_01CB: br.s IL_01F5
  IL_01CD: ldarg.0
  IL_01CE: ldfld 0x0400142D  // <<Tree>g__Visit|0>d::<>7__wrap3
  IL_01D3: callvirt 0x0A000BE9  // ::get_Current
  IL_01D8: stloc.s 7
  IL_01DA: ldarg.0
  IL_01DB: ldloc.s 7
  IL_01DD: stfld 0x04001424  // <<Tree>g__Visit|0>d::<>2__current
  IL_01E2: ldarg.0
  IL_01E3: ldc.i4.2
  IL_01E4: stfld 0x04001423  // <<Tree>g__Visit|0>d::<>1__state
  IL_01E9: ldc.i4.1
  IL_01EA: stloc.0
  IL_01EB: leave.s IL_023E
  IL_01ED: ldarg.0
  IL_01EE: ldc.i4.s -4
  IL_01F0: stfld 0x04001423  // <<Tree>g__Visit|0>d::<>1__state
  IL_01F5: ldarg.0
  IL_01F6: ldfld 0x0400142D  // <<Tree>g__Visit|0>d::<>7__wrap3
  IL_01FB: callvirt 0x0A00005D  // System.Collections.IEnumerator::MoveNext
  IL_0200: brtrue.s IL_01CD
  IL_0202: ldarg.0
  IL_0203: call 0x060014E8  // <<Tree>g__Visit|0>d::<>m__Finally2
  IL_0208: ldarg.0
  IL_0209: ldnull
  IL_020A: stfld 0x0400142D  // <<Tree>g__Visit|0>d::<>7__wrap3
  IL_020F: ldarg.0
  IL_0210: ldnull
  IL_0211: stfld 0x0400142C  // <<Tree>g__Visit|0>d::<next>5__3
  IL_0216: ldarg.0
  IL_0217: ldfld 0x0400142B  // <<Tree>g__Visit|0>d::<>7__wrap1
  IL_021C: callvirt 0x0A00005D  // System.Collections.IEnumerator::MoveNext
  IL_0221: brtrue IL_00D0
  IL_0226: ldarg.0
  IL_0227: call 0x060014E7  // <<Tree>g__Visit|0>d::<>m__Finally1
  IL_022C: ldarg.0
  IL_022D: ldnull
  IL_022E: stfld 0x0400142B  // <<Tree>g__Visit|0>d::<>7__wrap1
  IL_0233: ldc.i4.0
  IL_0234: stloc.0
  IL_0235: leave.s IL_023E
  IL_0237: ldarg.0
  IL_0238: call 0x060014E5  // <<Tree>g__Visit|0>d::System.IDisposable.Dispose
  IL_023D: endfinally
  IL_023E: ldloc.0
  IL_023F: ret
.eh.fat 4 0 567 567 7 0
.end

.method 0x060014E7 <<Tree>g__Visit|0>d::<>m__Finally1
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldc.i4.m1
  IL_0002: stfld 0x04001423  // <<Tree>g__Visit|0>d::<>1__state
  IL_0007: ldarg.0
  IL_0008: ldfld 0x0400142B  // <<Tree>g__Visit|0>d::<>7__wrap1
  IL_000D: brfalse.s IL_001A
  IL_000F: ldarg.0
  IL_0010: ldfld 0x0400142B  // <<Tree>g__Visit|0>d::<>7__wrap1
  IL_0015: callvirt 0x0A00005F  // System.IDisposable::Dispose
  IL_001A: ret
.end

.method 0x060014E8 <<Tree>g__Visit|0>d::<>m__Finally2
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldc.i4.s -3
  IL_0003: stfld 0x04001423  // <<Tree>g__Visit|0>d::<>1__state
  IL_0008: ldarg.0
  IL_0009: ldfld 0x0400142D  // <<Tree>g__Visit|0>d::<>7__wrap3
  IL_000E: brfalse.s IL_001B
  IL_0010: ldarg.0
  IL_0011: ldfld 0x0400142D  // <<Tree>g__Visit|0>d::<>7__wrap3
  IL_0016: callvirt 0x0A00005F  // System.IDisposable::Dispose
  IL_001B: ret
.end

.method 0x060014E9 <<Tree>g__Visit|0>d::System.Collections.Generic.IEnumerator<System.ValueTuple<RuinaModStudio.Services.RecordKey,System.String>>.get_Current
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04001424  // <<Tree>g__Visit|0>d::<>2__current
  IL_0006: ret
.end

.method 0x060014EB <<Tree>g__Visit|0>d::System.Collections.IEnumerator.get_Current
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04001424  // <<Tree>g__Visit|0>d::<>2__current
  IL_0006: box 0x1B000123
  IL_000B: ret
.end

.method 0x060014EC <<Tree>g__Visit|0>d::System.Collections.Generic.IEnumerable<System.ValueTuple<RuinaModStudio.Services.RecordKey,System.String>>.GetEnumerator
.header 0x3013 2 0x110004e6
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04001423  // <<Tree>g__Visit|0>d::<>1__state
  IL_0006: ldc.i4.s -2
  IL_0008: bne.un.s IL_0022
  IL_000A: ldarg.0
  IL_000B: ldfld 0x04001425  // <<Tree>g__Visit|0>d::<>l__initialThreadId
  IL_0010: call 0x0A0004E5  // System.Environment::get_CurrentManagedThreadId
  IL_0015: bne.un.s IL_0022
  IL_0017: ldarg.0
  IL_0018: ldc.i4.0
  IL_0019: stfld 0x04001423  // <<Tree>g__Visit|0>d::<>1__state
  IL_001E: ldarg.0
  IL_001F: stloc.0
  IL_0020: br.s IL_0035
  IL_0022: ldc.i4.0
  IL_0023: newobj 0x060014E4  // <<Tree>g__Visit|0>d::.ctor
  IL_0028: stloc.0
  IL_0029: ldloc.0
  IL_002A: ldarg.0
  IL_002B: ldfld 0x0400142A  // <<Tree>g__Visit|0>d::<>4__this
  IL_0030: stfld 0x0400142A  // <<Tree>g__Visit|0>d::<>4__this
  IL_0035: ldloc.0
  IL_0036: ldarg.0
  IL_0037: ldfld 0x04001427  // <<Tree>g__Visit|0>d::<>3__key
  IL_003C: stfld 0x04001426  // <<Tree>g__Visit|0>d::key
  IL_0041: ldloc.0
  IL_0042: ldarg.0
  IL_0043: ldfld 0x04001429  // <<Tree>g__Visit|0>d::<>3__depth
  IL_0048: stfld 0x04001428  // <<Tree>g__Visit|0>d::depth
  IL_004D: ldloc.0
  IL_004E: ret
.end

.method 0x060014ED <<Tree>g__Visit|0>d::System.Collections.IEnumerable.GetEnumerator
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x060014EC  // <<Tree>g__Visit|0>d::System.Collections.Generic.IEnumerable<System.ValueTuple<RuinaModStudio.Services.RecordKey,System.String>>.GetEnumerator
  IL_0006: ret
.end

.method 0x060014EF <>c__DisplayClass5_1::<Tree>b__1
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: ldfld 0x0A0005D2  // ::Item1
  IL_0006: ldarg.0
  IL_0007: ldfld 0x0400142E  // <>c__DisplayClass5_1::key
  IL_000C: call 0x060014CB  // RuinaModStudio.Services.RecordKey::op_Equality
  IL_0011: ret
.end

.method 0x060014F0 <Related>d__3::.ctor
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x0A000008  // System.Object::.ctor
  IL_0006: ldarg.0
  IL_0007: ldarg.1
  IL_0008: stfld 0x04001430  // <Related>d__3::<>1__state
  IL_000D: ldarg.0
  IL_000E: call 0x0A0004E5  // System.Environment::get_CurrentManagedThreadId
  IL_0013: stfld 0x04001432  // <Related>d__3::<>l__initialThreadId
  IL_0018: ret
.end

.method 0x060014F1 <Related>d__3::System.IDisposable.Dispose
.header 0x301b 2 0x11000020
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04001430  // <Related>d__3::<>1__state
  IL_0006: stloc.0
  IL_0007: ldloc.0
  IL_0008: ldc.i4.s -3
  IL_000A: beq.s IL_0010
  IL_000C: ldloc.0
  IL_000D: ldc.i4.1
  IL_000E: bne.un.s IL_001A
  IL_0010: nop
  IL_0011: leave.s IL_001A
  IL_0013: ldarg.0
  IL_0014: call 0x060014F3  // <Related>d__3::<>m__Finally1
  IL_0019: endfinally
  IL_001A: ldarg.0
  IL_001B: ldnull
  IL_001C: stfld 0x04001436  // <Related>d__3::<>8__1
  IL_0021: ldarg.0
  IL_0022: ldnull
  IL_0023: stfld 0x04001437  // <Related>d__3::<>7__wrap1
  IL_0028: ldarg.0
  IL_0029: ldc.i4.s -2
  IL_002B: stfld 0x04001430  // <Related>d__3::<>1__state
  IL_0030: ret
.eh.small 2 17 2 19 7 0
.end

.method 0x060014F2 <Related>d__3::MoveNext
.header 0x301b 5 0x110004e7
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04001430  // <Related>d__3::<>1__state
  IL_0006: stloc.1
  IL_0007: ldarg.0
  IL_0008: ldfld 0x04001435  // <Related>d__3::<>4__this
  IL_000D: stloc.2
  IL_000E: ldloc.1
  IL_000F: brfalse.s IL_001F
  IL_0011: ldloc.1
  IL_0012: ldc.i4.1
  IL_0013: beq IL_01BC
  IL_0018: ldc.i4.0
  IL_0019: stloc.0
  IL_001A: leave IL_01EC
  IL_001F: ldarg.0
  IL_0020: ldc.i4.m1
  IL_0021: stfld 0x04001430  // <Related>d__3::<>1__state
  IL_0026: ldarg.0
  IL_0027: newobj 0x060014DD  // <>c__DisplayClass3_0::.ctor
  IL_002C: stfld 0x04001436  // <Related>d__3::<>8__1
  IL_0031: ldarg.0
  IL_0032: ldfld 0x04001436  // <Related>d__3::<>8__1
  IL_0037: ldarg.0
  IL_0038: ldfld 0x04001433  // <Related>d__3::key
  IL_003D: stfld 0x0400141D  // <>c__DisplayClass3_0::key
  IL_0042: ldarg.0
  IL_0043: ldloc.2
  IL_0044: ldfld 0x04001418  // RuinaModStudio.Services.RecordGraph::Links
  IL_0049: ldarg.0
  IL_004A: ldfld 0x04001436  // <Related>d__3::<>8__1
  IL_004F: ldfld 0x0400141E  // <>c__DisplayClass3_0::<>9__0
  IL_0054: dup
  IL_0055: brtrue.s IL_0077
  IL_0057: pop
  IL_0058: ldarg.0
  IL_0059: ldfld 0x04001436  // <Related>d__3::<>8__1
  IL_005E: ldarg.0
  IL_005F: ldfld 0x04001436  // <Related>d__3::<>8__1
  IL_0064: ldftn 0x060014DE  // <>c__DisplayClass3_0::<Related>b__0
  IL_006A: newobj 0x0A00072A  // ::.ctor
  IL_006F: dup
  IL_0070: stloc.3
  IL_0071: stfld 0x0400141E  // <>c__DisplayClass3_0::<>9__0
  IL_0076: ldloc.3
  IL_0077: call 0x2B00038A  // System.Linq.Enumerable::Where
  IL_007C: ldsfld 0x0400141A  // <>c::<>9__3_1
  IL_0081: dup
  IL_0082: brtrue.s IL_009B
  IL_0084: pop
  IL_0085: ldsfld 0x04001419  // <>c::<>9
  IL_008A: ldftn 0x060014DA  // <>c::<Related>b__3_1
  IL_0090: newobj 0x0A000BEA  // ::.ctor
  IL_0095: dup
  IL_0096: stsfld 0x0400141A  // <>c::<>9__3_1
  IL_009B: call 0x2B0005AC  // System.Linq.Enumerable::GroupBy
  IL_00A0: callvirt 0x0A000BEB  // ::GetEnumerator
  IL_00A5: stfld 0x04001437  // <Related>d__3::<>7__wrap1
  IL_00AA: ldarg.0
  IL_00AB: ldc.i4.s -3
  IL_00AD: stfld 0x04001430  // <Related>d__3::<>1__state
  IL_00B2: br IL_01C4
  IL_00B7: ldarg.0
  IL_00B8: ldfld 0x04001437  // <Related>d__3::<>7__wrap1
  IL_00BD: callvirt 0x0A000BEC  // ::get_Current
  IL_00C2: stloc.s 4
  IL_00C4: ldloc.s 4
  IL_00C6: callvirt 0x0A000BED  // ::get_Key
  IL_00CB: ldfld 0x0A000BEE  // ::Item1
  IL_00D0: ldarg.0
  IL_00D1: ldfld 0x04001436  // <Related>d__3::<>8__1
  IL_00D6: ldfld 0x0400141D  // <>c__DisplayClass3_0::key
  IL_00DB: call 0x060014CB  // RuinaModStudio.Services.RecordKey::op_Equality
  IL_00E0: stloc.s 5
  IL_00E2: ldloc.s 5
  IL_00E4: brtrue.s IL_00F4
  IL_00E6: ldloc.s 4
  IL_00E8: callvirt 0x0A000BED  // ::get_Key
  IL_00ED: ldfld 0x0A000BEE  // ::Item1
  IL_00F2: br.s IL_0100
  IL_00F4: ldloc.s 4
  IL_00F6: callvirt 0x0A000BED  // ::get_Key
  IL_00FB: ldfld 0x0A000BEF  // ::Item2
  IL_0100: stloc.s 6
  IL_0102: ldarg.0
  IL_0103: ldloc.s 6
  IL_0105: ldc.i4.s 14
  IL_0107: ldc.i4.3
  IL_0108: newobj 0x0A0000C7  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::.ctor
  IL_010D: stloc.s 7
  IL_010F: ldloca.s 7
  IL_0111: ldloc.s 5
  IL_0113: brtrue.s IL_011C
  IL_0115: ldstr 0x70026C4F  // "来自"
  IL_011A: br.s IL_0121
  IL_011C: ldstr 0x70026C55  // "引用"
  IL_0121: call 0x0A0000CB  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_0126: ldloca.s 7
  IL_0128: ldstr 0x70003812  // "   ·   "
  IL_012D: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_0132: ldloca.s 7
  IL_0134: ldloc.2
  IL_0135: ldloc.s 6
  IL_0137: call 0x060014D3  // RuinaModStudio.Services.RecordGraph::Describe
  IL_013C: call 0x0A0000CB  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_0141: ldloca.s 7
  IL_0143: ldstr 0x70002E82  // "   /   "
  IL_0148: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_014D: ldloca.s 7
  IL_014F: ldloc.s 4
  IL_0151: callvirt 0x0A000BED  // ::get_Key
  IL_0156: ldfld 0x0A000BF0  // ::Item3
  IL_015B: call 0x0A0000CB  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_0160: ldloca.s 7
  IL_0162: call 0x0A0000CE  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::ToStringAndClear
  IL_0167: ldloc.s 4
  IL_0169: call 0x2B0005AA  // System.Linq.Enumerable::Count
  IL_016E: ldc.i4.1
  IL_016F: bgt.s IL_0178
  IL_0171: ldstr 0x700012C1  // ""
  IL_0176: br.s IL_01A2
  IL_0178: ldc.i4.3
  IL_0179: ldc.i4.1
  IL_017A: newobj 0x0A0000C7  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::.ctor
  IL_017F: stloc.s 8
  IL_0181: ldloca.s 8
  IL_0183: ldstr 0x7000E64B  // " × "
  IL_0188: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_018D: ldloca.s 8
  IL_018F: ldloc.s 4
  IL_0191: call 0x2B0005AA  // System.Linq.Enumerable::Count
  IL_0196: call 0x2B000006  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_019B: ldloca.s 8
  IL_019D: call 0x0A0000CE  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::ToStringAndClear
  IL_01A2: call 0x0A0000DE  // System.String::Concat
  IL_01A7: newobj 0x0A000BE1  // ::.ctor
  IL_01AC: stfld 0x04001431  // <Related>d__3::<>2__current
  IL_01B1: ldarg.0
  IL_01B2: ldc.i4.1
  IL_01B3: stfld 0x04001430  // <Related>d__3::<>1__state
  IL_01B8: ldc.i4.1
  IL_01B9: stloc.0
  IL_01BA: leave.s IL_01EC
  IL_01BC: ldarg.0
  IL_01BD: ldc.i4.s -3
  IL_01BF: stfld 0x04001430  // <Related>d__3::<>1__state
  IL_01C4: ldarg.0
  IL_01C5: ldfld 0x04001437  // <Related>d__3::<>7__wrap1
  IL_01CA: callvirt 0x0A00005D  // System.Collections.IEnumerator::MoveNext
  IL_01CF: brtrue IL_00B7
  IL_01D4: ldarg.0
  IL_01D5: call 0x060014F3  // <Related>d__3::<>m__Finally1
  IL_01DA: ldarg.0
  IL_01DB: ldnull
  IL_01DC: stfld 0x04001437  // <Related>d__3::<>7__wrap1
  IL_01E1: ldc.i4.0
  IL_01E2: stloc.0
  IL_01E3: leave.s IL_01EC
  IL_01E5: ldarg.0
  IL_01E6: call 0x060014F1  // <Related>d__3::System.IDisposable.Dispose
  IL_01EB: endfinally
  IL_01EC: ldloc.0
  IL_01ED: ret
.eh.fat 4 0 485 485 7 0
.end

.method 0x060014F3 <Related>d__3::<>m__Finally1
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldc.i4.m1
  IL_0002: stfld 0x04001430  // <Related>d__3::<>1__state
  IL_0007: ldarg.0
  IL_0008: ldfld 0x04001437  // <Related>d__3::<>7__wrap1
  IL_000D: brfalse.s IL_001A
  IL_000F: ldarg.0
  IL_0010: ldfld 0x04001437  // <Related>d__3::<>7__wrap1
  IL_0015: callvirt 0x0A00005F  // System.IDisposable::Dispose
  IL_001A: ret
.end

.method 0x060014F4 <Related>d__3::System.Collections.Generic.IEnumerator<System.ValueTuple<RuinaModStudio.Services.RecordKey,System.String>>.get_Current
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04001431  // <Related>d__3::<>2__current
  IL_0006: ret
.end

.method 0x060014F6 <Related>d__3::System.Collections.IEnumerator.get_Current
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04001431  // <Related>d__3::<>2__current
  IL_0006: box 0x1B000123
  IL_000B: ret
.end

.method 0x060014F7 <Related>d__3::System.Collections.Generic.IEnumerable<System.ValueTuple<RuinaModStudio.Services.RecordKey,System.String>>.GetEnumerator
.header 0x3013 2 0x110004e8
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04001430  // <Related>d__3::<>1__state
  IL_0006: ldc.i4.s -2
  IL_0008: bne.un.s IL_0022
  IL_000A: ldarg.0
  IL_000B: ldfld 0x04001432  // <Related>d__3::<>l__initialThreadId
  IL_0010: call 0x0A0004E5  // System.Environment::get_CurrentManagedThreadId
  IL_0015: bne.un.s IL_0022
  IL_0017: ldarg.0
  IL_0018: ldc.i4.0
  IL_0019: stfld 0x04001430  // <Related>d__3::<>1__state
  IL_001E: ldarg.0
  IL_001F: stloc.0
  IL_0020: br.s IL_0035
  IL_0022: ldc.i4.0
  IL_0023: newobj 0x060014F0  // <Related>d__3::.ctor
  IL_0028: stloc.0
  IL_0029: ldloc.0
  IL_002A: ldarg.0
  IL_002B: ldfld 0x04001435  // <Related>d__3::<>4__this
  IL_0030: stfld 0x04001435  // <Related>d__3::<>4__this
  IL_0035: ldloc.0
  IL_0036: ldarg.0
  IL_0037: ldfld 0x04001434  // <Related>d__3::<>3__key
  IL_003C: stfld 0x04001433  // <Related>d__3::key
  IL_0041: ldloc.0
  IL_0042: ret
.end

.method 0x060014F8 <Related>d__3::System.Collections.IEnumerable.GetEnumerator
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x060014F7  // <Related>d__3::System.Collections.Generic.IEnumerable<System.ValueTuple<RuinaModStudio.Services.RecordKey,System.String>>.GetEnumerator
  IL_0006: ret
.end
