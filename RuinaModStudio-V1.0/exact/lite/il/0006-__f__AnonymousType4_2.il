
.method 0x06000021 <>f__AnonymousType4`2::get_count
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x0A00002A  // ::<count>i__Field
  IL_0006: ret
.end

.method 0x06000022 <>f__AnonymousType4`2::get_path
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x0A00002B  // ::<path>i__Field
  IL_0006: ret
.end

.method 0x06000023 <>f__AnonymousType4`2::.ctor
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x0A000008  // System.Object::.ctor
  IL_0006: ldarg.0
  IL_0007: ldarg.1
  IL_0008: stfld 0x0A00002A  // ::<count>i__Field
  IL_000D: ldarg.0
  IL_000E: ldarg.2
  IL_000F: stfld 0x0A00002B  // ::<path>i__Field
  IL_0014: ret
.end

.method 0x06000024 <>f__AnonymousType4`2::Equals
.header 0x3013 3 0x11000008
  IL_0000: ldarg.1
  IL_0001: isinst 0x1B000011
  IL_0006: stloc.0
  IL_0007: ldarg.0
  IL_0008: ldloc.0
  IL_0009: beq.s IL_003F
  IL_000B: ldloc.0
  IL_000C: brfalse.s IL_003D
  IL_000E: call 0x0A00000A  // ::get_Default
  IL_0013: ldarg.0
  IL_0014: ldfld 0x0A00002A  // ::<count>i__Field
  IL_0019: ldloc.0
  IL_001A: ldfld 0x0A00002A  // ::<count>i__Field
  IL_001F: callvirt 0x0A00000B  // ::Equals
  IL_0024: brfalse.s IL_003D
  IL_0026: call 0x0A00000C  // ::get_Default
  IL_002B: ldarg.0
  IL_002C: ldfld 0x0A00002B  // ::<path>i__Field
  IL_0031: ldloc.0
  IL_0032: ldfld 0x0A00002B  // ::<path>i__Field
  IL_0037: callvirt 0x0A00000D  // ::Equals
  IL_003C: ret
  IL_003D: ldc.i4.0
  IL_003E: ret
  IL_003F: ldc.i4.1
  IL_0040: ret
.end

.method 0x06000025 <>f__AnonymousType4`2::GetHashCode
.header 0x2 8 0x0
  IL_0000: ldc.i4 2059927004
  IL_0005: ldc.i4 -1521134295
  IL_000A: mul
  IL_000B: call 0x0A00000A  // ::get_Default
  IL_0010: ldarg.0
  IL_0011: ldfld 0x0A00002A  // ::<count>i__Field
  IL_0016: callvirt 0x0A000016  // ::GetHashCode
  IL_001B: add
  IL_001C: ldc.i4 -1521134295
  IL_0021: mul
  IL_0022: call 0x0A00000C  // ::get_Default
  IL_0027: ldarg.0
  IL_0028: ldfld 0x0A00002B  // ::<path>i__Field
  IL_002D: callvirt 0x0A000017  // ::GetHashCode
  IL_0032: add
  IL_0033: ret
.end

.method 0x06000026 <>f__AnonymousType4`2::ToString
.header 0x3013 7 0x11000009
  IL_0000: ldnull
  IL_0001: ldstr 0x7000020A  // "{{ count = {0}, path = {1} }}"
  IL_0006: ldc.i4.2
  IL_0007: newarr 0x01000001  // System.Object
  IL_000C: dup
  IL_000D: ldc.i4.0
  IL_000E: ldarg.0
  IL_000F: ldfld 0x0A00002A  // ::<count>i__Field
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
  IL_0037: ldfld 0x0A00002B  // ::<path>i__Field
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
  IL_005C: call 0x0A00001D  // System.String::Format
  IL_0061: ret
.end
