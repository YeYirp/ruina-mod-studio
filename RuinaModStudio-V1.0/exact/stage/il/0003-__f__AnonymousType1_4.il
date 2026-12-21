
.method 0x06000007 <>f__AnonymousType1`4::get_Name
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x0A000023  // ::<Name>i__Field
  IL_0006: ret
.end

.method 0x06000008 <>f__AnonymousType1`4::get_Offsets
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x0A000024  // ::<Offsets>i__Field
  IL_0006: ret
.end

.method 0x06000009 <>f__AnonymousType1`4::get_Layers
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x0A000025  // ::<Layers>i__Field
  IL_0006: ret
.end

.method 0x0600000A <>f__AnonymousType1`4::get_Music
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x0A000026  // ::<Music>i__Field
  IL_0006: ret
.end

.method 0x0600000B <>f__AnonymousType1`4::.ctor
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x0A00001A  // System.Object::.ctor
  IL_0006: ldarg.0
  IL_0007: ldarg.1
  IL_0008: stfld 0x0A000023  // ::<Name>i__Field
  IL_000D: ldarg.0
  IL_000E: ldarg.2
  IL_000F: stfld 0x0A000024  // ::<Offsets>i__Field
  IL_0014: ldarg.0
  IL_0015: ldarg.3
  IL_0016: stfld 0x0A000025  // ::<Layers>i__Field
  IL_001B: ldarg.0
  IL_001C: ldarg.s 4
  IL_001E: stfld 0x0A000026  // ::<Music>i__Field
  IL_0023: ret
.end

.method 0x0600000C <>f__AnonymousType1`4::Equals
.header 0x3013 3 0x11000003
  IL_0000: ldarg.1
  IL_0001: isinst 0x1B00000D
  IL_0006: stloc.0
  IL_0007: ldarg.0
  IL_0008: ldloc.0
  IL_0009: beq.s IL_006F
  IL_000B: ldloc.0
  IL_000C: brfalse.s IL_006D
  IL_000E: call 0x0A00001B  // ::get_Default
  IL_0013: ldarg.0
  IL_0014: ldfld 0x0A000023  // ::<Name>i__Field
  IL_0019: ldloc.0
  IL_001A: ldfld 0x0A000023  // ::<Name>i__Field
  IL_001F: callvirt 0x0A00001C  // ::Equals
  IL_0024: brfalse.s IL_006D
  IL_0026: call 0x0A00001D  // ::get_Default
  IL_002B: ldarg.0
  IL_002C: ldfld 0x0A000024  // ::<Offsets>i__Field
  IL_0031: ldloc.0
  IL_0032: ldfld 0x0A000024  // ::<Offsets>i__Field
  IL_0037: callvirt 0x0A00001E  // ::Equals
  IL_003C: brfalse.s IL_006D
  IL_003E: call 0x0A000027  // ::get_Default
  IL_0043: ldarg.0
  IL_0044: ldfld 0x0A000025  // ::<Layers>i__Field
  IL_0049: ldloc.0
  IL_004A: ldfld 0x0A000025  // ::<Layers>i__Field
  IL_004F: callvirt 0x0A000028  // ::Equals
  IL_0054: brfalse.s IL_006D
  IL_0056: call 0x0A000029  // ::get_Default
  IL_005B: ldarg.0
  IL_005C: ldfld 0x0A000026  // ::<Music>i__Field
  IL_0061: ldloc.0
  IL_0062: ldfld 0x0A000026  // ::<Music>i__Field
  IL_0067: callvirt 0x0A00002A  // ::Equals
  IL_006C: ret
  IL_006D: ldc.i4.0
  IL_006E: ret
  IL_006F: ldc.i4.1
  IL_0070: ret
.end

.method 0x0600000D <>f__AnonymousType1`4::GetHashCode
.header 0x3013 3 0x0
  IL_0000: ldc.i4 -755725668
  IL_0005: ldc.i4 -1521134295
  IL_000A: mul
  IL_000B: call 0x0A00001B  // ::get_Default
  IL_0010: ldarg.0
  IL_0011: ldfld 0x0A000023  // ::<Name>i__Field
  IL_0016: callvirt 0x0A00001F  // ::GetHashCode
  IL_001B: add
  IL_001C: ldc.i4 -1521134295
  IL_0021: mul
  IL_0022: call 0x0A00001D  // ::get_Default
  IL_0027: ldarg.0
  IL_0028: ldfld 0x0A000024  // ::<Offsets>i__Field
  IL_002D: callvirt 0x0A000020  // ::GetHashCode
  IL_0032: add
  IL_0033: ldc.i4 -1521134295
  IL_0038: mul
  IL_0039: call 0x0A000027  // ::get_Default
  IL_003E: ldarg.0
  IL_003F: ldfld 0x0A000025  // ::<Layers>i__Field
  IL_0044: callvirt 0x0A00002B  // ::GetHashCode
  IL_0049: add
  IL_004A: ldc.i4 -1521134295
  IL_004F: mul
  IL_0050: call 0x0A000029  // ::get_Default
  IL_0055: ldarg.0
  IL_0056: ldfld 0x0A000026  // ::<Music>i__Field
  IL_005B: callvirt 0x0A00002C  // ::GetHashCode
  IL_0060: add
  IL_0061: ret
.end

.method 0x0600000E <>f__AnonymousType1`4::ToString
.header 0x3013 7 0x11000004
  IL_0000: ldnull
  IL_0001: ldstr 0x7000003D  // "{{ Name = {0}, Offsets = {1}, Layers = {2}, Music = {3} }}"
  IL_0006: ldc.i4.4
  IL_0007: newarr 0x01000007  // System.Object
  IL_000C: dup
  IL_000D: ldc.i4.0
  IL_000E: ldarg.0
  IL_000F: ldfld 0x0A000023  // ::<Name>i__Field
  IL_0014: stloc.0
  IL_0015: ldloca.s 0
  IL_0017: dup
  IL_0018: ldobj 0x1B00000B
  IL_001D: box 0x1B00000B
  IL_0022: brtrue.s IL_0028
  IL_0024: pop
  IL_0025: ldnull
  IL_0026: br.s IL_0033
  IL_0028: constrained. 0x1B00000B
  IL_002E: callvirt 0x0A000021  // System.Object::ToString
  IL_0033: stelem.ref
  IL_0034: dup
  IL_0035: ldc.i4.1
  IL_0036: ldarg.0
  IL_0037: ldfld 0x0A000024  // ::<Offsets>i__Field
  IL_003C: stloc.1
  IL_003D: ldloca.s 1
  IL_003F: dup
  IL_0040: ldobj 0x1B00000C
  IL_0045: box 0x1B00000C
  IL_004A: brtrue.s IL_0050
  IL_004C: pop
  IL_004D: ldnull
  IL_004E: br.s IL_005B
  IL_0050: constrained. 0x1B00000C
  IL_0056: callvirt 0x0A000021  // System.Object::ToString
  IL_005B: stelem.ref
  IL_005C: dup
  IL_005D: ldc.i4.2
  IL_005E: ldarg.0
  IL_005F: ldfld 0x0A000025  // ::<Layers>i__Field
  IL_0064: stloc.2
  IL_0065: ldloca.s 2
  IL_0067: dup
  IL_0068: ldobj 0x1B000010
  IL_006D: box 0x1B000010
  IL_0072: brtrue.s IL_0078
  IL_0074: pop
  IL_0075: ldnull
  IL_0076: br.s IL_0083
  IL_0078: constrained. 0x1B000010
  IL_007E: callvirt 0x0A000021  // System.Object::ToString
  IL_0083: stelem.ref
  IL_0084: dup
  IL_0085: ldc.i4.3
  IL_0086: ldarg.0
  IL_0087: ldfld 0x0A000026  // ::<Music>i__Field
  IL_008C: stloc.3
  IL_008D: ldloca.s 3
  IL_008F: dup
  IL_0090: ldobj 0x1B000011
  IL_0095: box 0x1B000011
  IL_009A: brtrue.s IL_00A0
  IL_009C: pop
  IL_009D: ldnull
  IL_009E: br.s IL_00AB
  IL_00A0: constrained. 0x1B000011
  IL_00A6: callvirt 0x0A000021  // System.Object::ToString
  IL_00AB: stelem.ref
  IL_00AC: call 0x0A000022  // System.String::Format
  IL_00B1: ret
.end
