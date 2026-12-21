
.method 0x060013A0 RuinaModStudio.Services.MandarinSearch::Spell
.header 0x3013 3 0x110004d7
  IL_0000: newobj 0x0A000174  // System.Text.StringBuilder::.ctor
  IL_0005: stloc.0
  IL_0006: newobj 0x0A000174  // System.Text.StringBuilder::.ctor
  IL_000B: stloc.1
  IL_000C: ldarg.0
  IL_000D: stloc.2
  IL_000E: ldc.i4.0
  IL_000F: stloc.3
  IL_0010: br.s IL_0069
  IL_0012: ldloc.2
  IL_0013: ldloc.3
  IL_0014: callvirt 0x0A0000D1  // System.String::get_Chars
  IL_0019: stloc.s 4
  IL_001B: ldsfld 0x040013D9  // RuinaModStudio.Services.MandarinSearch::Readings
  IL_0020: callvirt 0x0A000BA2  // ::get_Value
  IL_0025: ldloc.s 4
  IL_0027: ldloca.s 5
  IL_0029: callvirt 0x0A000BA3  // ::TryGetValue
  IL_002E: brfalse.s IL_004A
  IL_0030: ldloc.0
  IL_0031: ldloc.s 5
  IL_0033: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0038: pop
  IL_0039: ldloc.1
  IL_003A: ldloc.s 5
  IL_003C: ldc.i4.0
  IL_003D: callvirt 0x0A0000D1  // System.String::get_Chars
  IL_0042: callvirt 0x0A000176  // System.Text.StringBuilder::Append
  IL_0047: pop
  IL_0048: br.s IL_0065
  IL_004A: ldloc.s 4
  IL_004C: call 0x0A0007FE  // System.Char::IsAsciiLetterOrDigit
  IL_0051: brfalse.s IL_0065
  IL_0053: ldloc.0
  IL_0054: ldloc.s 4
  IL_0056: callvirt 0x0A000176  // System.Text.StringBuilder::Append
  IL_005B: pop
  IL_005C: ldloc.1
  IL_005D: ldloc.s 4
  IL_005F: callvirt 0x0A000176  // System.Text.StringBuilder::Append
  IL_0064: pop
  IL_0065: ldloc.3
  IL_0066: ldc.i4.1
  IL_0067: add
  IL_0068: stloc.3
  IL_0069: ldloc.3
  IL_006A: ldloc.2
  IL_006B: callvirt 0x0A0000D0  // System.String::get_Length
  IL_0070: blt.s IL_0012
  IL_0072: ldloc.0
  IL_0073: ldc.i4.s 32
  IL_0075: callvirt 0x0A000176  // System.Text.StringBuilder::Append
  IL_007A: ldloc.1
  IL_007B: callvirt 0x0A000BA4  // System.Text.StringBuilder::Append
  IL_0080: callvirt 0x0A00001C  // System.Object::ToString
  IL_0085: ret
.end

.method 0x060013A1 RuinaModStudio.Services.MandarinSearch::.cctor
.header 0x2 8 0x0
  IL_0000: ldsfld 0x040013DA  // <>c::<>9
  IL_0005: ldftn 0x060013A4  // <>c::<.cctor>b__2_0
  IL_000B: newobj 0x0A000BA5  // ::.ctor
  IL_0010: newobj 0x0A000BA6  // ::.ctor
  IL_0015: stsfld 0x040013D9  // RuinaModStudio.Services.MandarinSearch::Readings
  IL_001A: ret
.end

.method 0x060013A2 <>c::.cctor
.header 0x2 8 0x0
  IL_0000: newobj 0x060013A3  // <>c::.ctor
  IL_0005: stsfld 0x040013DA  // <>c::<>9
  IL_000A: ret
.end

.method 0x060013A4 <>c::<.cctor>b__2_0
.header 0x301b 4 0x110004d8
  IL_0000: ldtoken 0x02000388  // RuinaModStudio.Services.MandarinSearch
  IL_0005: call 0x0A000083  // System.Type::GetTypeFromHandle
  IL_000A: callvirt 0x0A000BA7  // System.Type::get_Assembly
  IL_000F: ldstr 0x70026523  // "RuinaModStudio.Mandarin"
  IL_0014: callvirt 0x0A000BA8  // System.Reflection.Assembly::GetManifestResourceStream
  IL_0019: stloc.0
  IL_001A: ldloc.0
  IL_001B: newobj 0x0A000BA9  // System.IO.StreamReader::.ctor
  IL_0020: stloc.1
  IL_0021: newobj 0x0A000BAA  // ::.ctor
  IL_0026: stloc.2
  IL_0027: ldloc.1
  IL_0028: callvirt 0x0A0001F4  // System.IO.TextReader::ReadLine
  IL_002D: stloc.3
  IL_002E: ldloc.3
  IL_002F: brfalse.s IL_0050
  IL_0031: ldloc.3
  IL_0032: callvirt 0x0A0000D0  // System.String::get_Length
  IL_0037: ldc.i4.1
  IL_0038: ble.s IL_0050
  IL_003A: ldloc.2
  IL_003B: ldloc.3
  IL_003C: ldc.i4.0
  IL_003D: callvirt 0x0A0000D1  // System.String::get_Chars
  IL_0042: ldloc.3
  IL_0043: ldc.i4.1
  IL_0044: callvirt 0x0A0004D3  // System.String::Substring
  IL_0049: callvirt 0x0A000BAB  // ::set_Item
  IL_004E: br.s IL_0027
  IL_0050: ldloc.2
  IL_0051: stloc.s 4
  IL_0053: leave.s IL_0069
  IL_0055: ldloc.1
  IL_0056: brfalse.s IL_005E
  IL_0058: ldloc.1
  IL_0059: callvirt 0x0A00005F  // System.IDisposable::Dispose
  IL_005E: endfinally
  IL_005F: ldloc.0
  IL_0060: brfalse.s IL_0068
  IL_0062: ldloc.0
  IL_0063: callvirt 0x0A00005F  // System.IDisposable::Dispose
  IL_0068: endfinally
  IL_0069: ldloc.s 4
  IL_006B: ret
.eh.small 2 33 52 85 10 0
.eh.small 2 26 69 95 10 0
.end
