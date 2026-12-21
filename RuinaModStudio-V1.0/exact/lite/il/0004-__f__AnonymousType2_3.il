
.method 0x06000012 <>f__AnonymousType2`3::get_total
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x0A000023  // ::<total>i__Field
  IL_0006: ret
.end

.method 0x06000013 <>f__AnonymousType2`3::get_blocking
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x0A000024  // ::<blocking>i__Field
  IL_0006: ret
.end

.method 0x06000014 <>f__AnonymousType2`3::get_warnings
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x0A000025  // ::<warnings>i__Field
  IL_0006: ret
.end

.method 0x06000015 <>f__AnonymousType2`3::.ctor
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x0A000008  // System.Object::.ctor
  IL_0006: ldarg.0
  IL_0007: ldarg.1
  IL_0008: stfld 0x0A000023  // ::<total>i__Field
  IL_000D: ldarg.0
  IL_000E: ldarg.2
  IL_000F: stfld 0x0A000024  // ::<blocking>i__Field
  IL_0014: ldarg.0
  IL_0015: ldarg.3
  IL_0016: stfld 0x0A000025  // ::<warnings>i__Field
  IL_001B: ret
.end

.method 0x06000016 <>f__AnonymousType2`3::Equals
.header 0x3013 3 0x11000005
  IL_0000: ldarg.1
  IL_0001: isinst 0x1B00000F
  IL_0006: stloc.0
  IL_0007: ldarg.0
  IL_0008: ldloc.0
  IL_0009: beq.s IL_0057
  IL_000B: ldloc.0
  IL_000C: brfalse.s IL_0055
  IL_000E: call 0x0A00000A  // ::get_Default
  IL_0013: ldarg.0
  IL_0014: ldfld 0x0A000023  // ::<total>i__Field
  IL_0019: ldloc.0
  IL_001A: ldfld 0x0A000023  // ::<total>i__Field
  IL_001F: callvirt 0x0A00000B  // ::Equals
  IL_0024: brfalse.s IL_0055
  IL_0026: call 0x0A00000C  // ::get_Default
  IL_002B: ldarg.0
  IL_002C: ldfld 0x0A000024  // ::<blocking>i__Field
  IL_0031: ldloc.0
  IL_0032: ldfld 0x0A000024  // ::<blocking>i__Field
  IL_0037: callvirt 0x0A00000D  // ::Equals
  IL_003C: brfalse.s IL_0055
  IL_003E: call 0x0A00000E  // ::get_Default
  IL_0043: ldarg.0
  IL_0044: ldfld 0x0A000025  // ::<warnings>i__Field
  IL_0049: ldloc.0
  IL_004A: ldfld 0x0A000025  // ::<warnings>i__Field
  IL_004F: callvirt 0x0A00000F  // ::Equals
  IL_0054: ret
  IL_0055: ldc.i4.0
  IL_0056: ret
  IL_0057: ldc.i4.1
  IL_0058: ret
.end

.method 0x06000017 <>f__AnonymousType2`3::GetHashCode
.header 0x3013 3 0x0
  IL_0000: ldc.i4 1702136008
  IL_0005: ldc.i4 -1521134295
  IL_000A: mul
  IL_000B: call 0x0A00000A  // ::get_Default
  IL_0010: ldarg.0
  IL_0011: ldfld 0x0A000023  // ::<total>i__Field
  IL_0016: callvirt 0x0A000016  // ::GetHashCode
  IL_001B: add
  IL_001C: ldc.i4 -1521134295
  IL_0021: mul
  IL_0022: call 0x0A00000C  // ::get_Default
  IL_0027: ldarg.0
  IL_0028: ldfld 0x0A000024  // ::<blocking>i__Field
  IL_002D: callvirt 0x0A000017  // ::GetHashCode
  IL_0032: add
  IL_0033: ldc.i4 -1521134295
  IL_0038: mul
  IL_0039: call 0x0A00000E  // ::get_Default
  IL_003E: ldarg.0
  IL_003F: ldfld 0x0A000025  // ::<warnings>i__Field
  IL_0044: callvirt 0x0A000018  // ::GetHashCode
  IL_0049: add
  IL_004A: ret
.end

.method 0x06000018 <>f__AnonymousType2`3::ToString
.header 0x3013 7 0x11000004
  IL_0000: ldnull
  IL_0001: ldstr 0x7000012E  // "{{ total = {0}, blocking = {1}, warnings = {2} }}"
  IL_0006: ldc.i4.3
  IL_0007: newarr 0x01000001  // System.Object
  IL_000C: dup
  IL_000D: ldc.i4.0
  IL_000E: ldarg.0
  IL_000F: ldfld 0x0A000023  // ::<total>i__Field
  IL_0014: stloc.0
  IL_0015: ldloca.s 0
  IL_0017: dup
  IL_0018: ldobj 0x1B000008
  IL_001D: box 0x1B000008
  IL_0022: brtrue.s IL_0028
  IL_0024: pop
  IL_0025: ldnull
  IL_0026: br.s IL_0033
  IL_0028: constrained. 0x1B000008
  IL_002E: callvirt 0x0A00001C  // System.Object::ToString
  IL_0033: stelem.ref
  IL_0034: dup
  IL_0035: ldc.i4.1
  IL_0036: ldarg.0
  IL_0037: ldfld 0x0A000024  // ::<blocking>i__Field
  IL_003C: stloc.1
  IL_003D: ldloca.s 1
  IL_003F: dup
  IL_0040: ldobj 0x1B000009
  IL_0045: box 0x1B000009
  IL_004A: brtrue.s IL_0050
  IL_004C: pop
  IL_004D: ldnull
  IL_004E: br.s IL_005B
  IL_0050: constrained. 0x1B000009
  IL_0056: callvirt 0x0A00001C  // System.Object::ToString
  IL_005B: stelem.ref
  IL_005C: dup
  IL_005D: ldc.i4.2
  IL_005E: ldarg.0
  IL_005F: ldfld 0x0A000025  // ::<warnings>i__Field
  IL_0064: stloc.2
  IL_0065: ldloca.s 2
  IL_0067: dup
  IL_0068: ldobj 0x1B00000A
  IL_006D: box 0x1B00000A
  IL_0072: brtrue.s IL_0078
  IL_0074: pop
  IL_0075: ldnull
  IL_0076: br.s IL_0083
  IL_0078: constrained. 0x1B00000A
  IL_007E: callvirt 0x0A00001C  // System.Object::ToString
  IL_0083: stelem.ref
  IL_0084: call 0x0A00001D  // System.String::Format
  IL_0089: ret
.end
