
.method 0x06000001 <>f__AnonymousType0`6::get_schemaVersion
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x0A000002  // ::<schemaVersion>i__Field
  IL_0006: ret
.end

.method 0x06000002 <>f__AnonymousType0`6::get_application
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x0A000003  // ::<application>i__Field
  IL_0006: ret
.end

.method 0x06000003 <>f__AnonymousType0`6::get_version
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x0A000004  // ::<version>i__Field
  IL_0006: ret
.end

.method 0x06000004 <>f__AnonymousType0`6::get_project
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x0A000005  // ::<project>i__Field
  IL_0006: ret
.end

.method 0x06000005 <>f__AnonymousType0`6::get_summary
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x0A000006  // ::<summary>i__Field
  IL_0006: ret
.end

.method 0x06000006 <>f__AnonymousType0`6::get_findings
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x0A000007  // ::<findings>i__Field
  IL_0006: ret
.end

.method 0x06000007 <>f__AnonymousType0`6::.ctor
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x0A000008  // System.Object::.ctor
  IL_0006: ldarg.0
  IL_0007: ldarg.1
  IL_0008: stfld 0x0A000002  // ::<schemaVersion>i__Field
  IL_000D: ldarg.0
  IL_000E: ldarg.2
  IL_000F: stfld 0x0A000003  // ::<application>i__Field
  IL_0014: ldarg.0
  IL_0015: ldarg.3
  IL_0016: stfld 0x0A000004  // ::<version>i__Field
  IL_001B: ldarg.0
  IL_001C: ldarg.s 4
  IL_001E: stfld 0x0A000005  // ::<project>i__Field
  IL_0023: ldarg.0
  IL_0024: ldarg.s 5
  IL_0026: stfld 0x0A000006  // ::<summary>i__Field
  IL_002B: ldarg.0
  IL_002C: ldarg.s 6
  IL_002E: stfld 0x0A000007  // ::<findings>i__Field
  IL_0033: ret
.end

.method 0x06000008 <>f__AnonymousType0`6::Equals
.header 0x3013 3 0x11000001
  IL_0000: ldarg.1
  IL_0001: isinst 0x1B000001
  IL_0006: stloc.0
  IL_0007: ldarg.0
  IL_0008: ldloc.0
  IL_0009: beq IL_00A5
  IL_000E: ldloc.0
  IL_000F: brfalse IL_00A3
  IL_0014: call 0x0A00000A  // ::get_Default
  IL_0019: ldarg.0
  IL_001A: ldfld 0x0A000002  // ::<schemaVersion>i__Field
  IL_001F: ldloc.0
  IL_0020: ldfld 0x0A000002  // ::<schemaVersion>i__Field
  IL_0025: callvirt 0x0A00000B  // ::Equals
  IL_002A: brfalse.s IL_00A3
  IL_002C: call 0x0A00000C  // ::get_Default
  IL_0031: ldarg.0
  IL_0032: ldfld 0x0A000003  // ::<application>i__Field
  IL_0037: ldloc.0
  IL_0038: ldfld 0x0A000003  // ::<application>i__Field
  IL_003D: callvirt 0x0A00000D  // ::Equals
  IL_0042: brfalse.s IL_00A3
  IL_0044: call 0x0A00000E  // ::get_Default
  IL_0049: ldarg.0
  IL_004A: ldfld 0x0A000004  // ::<version>i__Field
  IL_004F: ldloc.0
  IL_0050: ldfld 0x0A000004  // ::<version>i__Field
  IL_0055: callvirt 0x0A00000F  // ::Equals
  IL_005A: brfalse.s IL_00A3
  IL_005C: call 0x0A000010  // ::get_Default
  IL_0061: ldarg.0
  IL_0062: ldfld 0x0A000005  // ::<project>i__Field
  IL_0067: ldloc.0
  IL_0068: ldfld 0x0A000005  // ::<project>i__Field
  IL_006D: callvirt 0x0A000011  // ::Equals
  IL_0072: brfalse.s IL_00A3
  IL_0074: call 0x0A000012  // ::get_Default
  IL_0079: ldarg.0
  IL_007A: ldfld 0x0A000006  // ::<summary>i__Field
  IL_007F: ldloc.0
  IL_0080: ldfld 0x0A000006  // ::<summary>i__Field
  IL_0085: callvirt 0x0A000013  // ::Equals
  IL_008A: brfalse.s IL_00A3
  IL_008C: call 0x0A000014  // ::get_Default
  IL_0091: ldarg.0
  IL_0092: ldfld 0x0A000007  // ::<findings>i__Field
  IL_0097: ldloc.0
  IL_0098: ldfld 0x0A000007  // ::<findings>i__Field
  IL_009D: callvirt 0x0A000015  // ::Equals
  IL_00A2: ret
  IL_00A3: ldc.i4.0
  IL_00A4: ret
  IL_00A5: ldc.i4.1
  IL_00A6: ret
.end

.method 0x06000009 <>f__AnonymousType0`6::GetHashCode
.header 0x3013 3 0x0
  IL_0000: ldc.i4 926826440
  IL_0005: ldc.i4 -1521134295
  IL_000A: mul
  IL_000B: call 0x0A00000A  // ::get_Default
  IL_0010: ldarg.0
  IL_0011: ldfld 0x0A000002  // ::<schemaVersion>i__Field
  IL_0016: callvirt 0x0A000016  // ::GetHashCode
  IL_001B: add
  IL_001C: ldc.i4 -1521134295
  IL_0021: mul
  IL_0022: call 0x0A00000C  // ::get_Default
  IL_0027: ldarg.0
  IL_0028: ldfld 0x0A000003  // ::<application>i__Field
  IL_002D: callvirt 0x0A000017  // ::GetHashCode
  IL_0032: add
  IL_0033: ldc.i4 -1521134295
  IL_0038: mul
  IL_0039: call 0x0A00000E  // ::get_Default
  IL_003E: ldarg.0
  IL_003F: ldfld 0x0A000004  // ::<version>i__Field
  IL_0044: callvirt 0x0A000018  // ::GetHashCode
  IL_0049: add
  IL_004A: ldc.i4 -1521134295
  IL_004F: mul
  IL_0050: call 0x0A000010  // ::get_Default
  IL_0055: ldarg.0
  IL_0056: ldfld 0x0A000005  // ::<project>i__Field
  IL_005B: callvirt 0x0A000019  // ::GetHashCode
  IL_0060: add
  IL_0061: ldc.i4 -1521134295
  IL_0066: mul
  IL_0067: call 0x0A000012  // ::get_Default
  IL_006C: ldarg.0
  IL_006D: ldfld 0x0A000006  // ::<summary>i__Field
  IL_0072: callvirt 0x0A00001A  // ::GetHashCode
  IL_0077: add
  IL_0078: ldc.i4 -1521134295
  IL_007D: mul
  IL_007E: call 0x0A000014  // ::get_Default
  IL_0083: ldarg.0
  IL_0084: ldfld 0x0A000007  // ::<findings>i__Field
  IL_0089: callvirt 0x0A00001B  // ::GetHashCode
  IL_008E: add
  IL_008F: ret
.end

.method 0x0600000A <>f__AnonymousType0`6::ToString
.header 0x3013 7 0x11000002
  IL_0000: ldnull
  IL_0001: ldstr 0x70000001  // "{{ schemaVersion = {0}, application = {1}, version = {2}, project = {3}, summary = {4}, findings = {5} }}"
  IL_0006: ldc.i4.6
  IL_0007: newarr 0x01000001  // System.Object
  IL_000C: dup
  IL_000D: ldc.i4.0
  IL_000E: ldarg.0
  IL_000F: ldfld 0x0A000002  // ::<schemaVersion>i__Field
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
  IL_0037: ldfld 0x0A000003  // ::<application>i__Field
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
  IL_005F: ldfld 0x0A000004  // ::<version>i__Field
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
  IL_0084: dup
  IL_0085: ldc.i4.3
  IL_0086: ldarg.0
  IL_0087: ldfld 0x0A000005  // ::<project>i__Field
  IL_008C: stloc.3
  IL_008D: ldloca.s 3
  IL_008F: dup
  IL_0090: ldobj 0x1B00000B
  IL_0095: box 0x1B00000B
  IL_009A: brtrue.s IL_00A0
  IL_009C: pop
  IL_009D: ldnull
  IL_009E: br.s IL_00AB
  IL_00A0: constrained. 0x1B00000B
  IL_00A6: callvirt 0x0A00001C  // System.Object::ToString
  IL_00AB: stelem.ref
  IL_00AC: dup
  IL_00AD: ldc.i4.4
  IL_00AE: ldarg.0
  IL_00AF: ldfld 0x0A000006  // ::<summary>i__Field
  IL_00B4: stloc.s 4
  IL_00B6: ldloca.s 4
  IL_00B8: dup
  IL_00B9: ldobj 0x1B00000C
  IL_00BE: box 0x1B00000C
  IL_00C3: brtrue.s IL_00C9
  IL_00C5: pop
  IL_00C6: ldnull
  IL_00C7: br.s IL_00D4
  IL_00C9: constrained. 0x1B00000C
  IL_00CF: callvirt 0x0A00001C  // System.Object::ToString
  IL_00D4: stelem.ref
  IL_00D5: dup
  IL_00D6: ldc.i4.5
  IL_00D7: ldarg.0
  IL_00D8: ldfld 0x0A000007  // ::<findings>i__Field
  IL_00DD: stloc.s 5
  IL_00DF: ldloca.s 5
  IL_00E1: dup
  IL_00E2: ldobj 0x1B00000D
  IL_00E7: box 0x1B00000D
  IL_00EC: brtrue.s IL_00F2
  IL_00EE: pop
  IL_00EF: ldnull
  IL_00F0: br.s IL_00FD
  IL_00F2: constrained. 0x1B00000D
  IL_00F8: callvirt 0x0A00001C  // System.Object::ToString
  IL_00FD: stelem.ref
  IL_00FE: call 0x0A00001D  // System.String::Format
  IL_0103: ret
.end
