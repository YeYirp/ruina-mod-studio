
.method 0x060016DB RuinaModStudio.Services.ProjectSearchReport::.ctor
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x040014EE  // RuinaModStudio.Services.ProjectSearchReport::<Hits>k__BackingField
  IL_0007: ldarg.0
  IL_0008: ldarg.2
  IL_0009: stfld 0x040014EF  // RuinaModStudio.Services.ProjectSearchReport::<FilesScanned>k__BackingField
  IL_000E: ldarg.0
  IL_000F: ldarg.3
  IL_0010: stfld 0x040014F0  // RuinaModStudio.Services.ProjectSearchReport::<FilesMatched>k__BackingField
  IL_0015: ldarg.0
  IL_0016: ldarg.s 4
  IL_0018: stfld 0x040014F1  // RuinaModStudio.Services.ProjectSearchReport::<FilesSkipped>k__BackingField
  IL_001D: ldarg.0
  IL_001E: ldarg.s 5
  IL_0020: stfld 0x040014F2  // RuinaModStudio.Services.ProjectSearchReport::<Truncated>k__BackingField
  IL_0025: ldarg.0
  IL_0026: call 0x0A000008  // System.Object::.ctor
  IL_002B: ret
.end

.method 0x060016DC RuinaModStudio.Services.ProjectSearchReport::get_EqualityContract
.header 0x2 8 0x0
  IL_0000: ldtoken 0x020003D6  // RuinaModStudio.Services.ProjectSearchReport
  IL_0005: call 0x0A000083  // System.Type::GetTypeFromHandle
  IL_000A: ret
.end

.method 0x060016DD RuinaModStudio.Services.ProjectSearchReport::get_Hits
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x040014EE  // RuinaModStudio.Services.ProjectSearchReport::<Hits>k__BackingField
  IL_0006: ret
.end

.method 0x060016DE RuinaModStudio.Services.ProjectSearchReport::set_Hits
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x040014EE  // RuinaModStudio.Services.ProjectSearchReport::<Hits>k__BackingField
  IL_0007: ret
.end

.method 0x060016DF RuinaModStudio.Services.ProjectSearchReport::get_FilesScanned
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x040014EF  // RuinaModStudio.Services.ProjectSearchReport::<FilesScanned>k__BackingField
  IL_0006: ret
.end

.method 0x060016E0 RuinaModStudio.Services.ProjectSearchReport::set_FilesScanned
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x040014EF  // RuinaModStudio.Services.ProjectSearchReport::<FilesScanned>k__BackingField
  IL_0007: ret
.end

.method 0x060016E1 RuinaModStudio.Services.ProjectSearchReport::get_FilesMatched
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x040014F0  // RuinaModStudio.Services.ProjectSearchReport::<FilesMatched>k__BackingField
  IL_0006: ret
.end

.method 0x060016E2 RuinaModStudio.Services.ProjectSearchReport::set_FilesMatched
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x040014F0  // RuinaModStudio.Services.ProjectSearchReport::<FilesMatched>k__BackingField
  IL_0007: ret
.end

.method 0x060016E3 RuinaModStudio.Services.ProjectSearchReport::get_FilesSkipped
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x040014F1  // RuinaModStudio.Services.ProjectSearchReport::<FilesSkipped>k__BackingField
  IL_0006: ret
.end

.method 0x060016E4 RuinaModStudio.Services.ProjectSearchReport::set_FilesSkipped
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x040014F1  // RuinaModStudio.Services.ProjectSearchReport::<FilesSkipped>k__BackingField
  IL_0007: ret
.end

.method 0x060016E5 RuinaModStudio.Services.ProjectSearchReport::get_Truncated
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x040014F2  // RuinaModStudio.Services.ProjectSearchReport::<Truncated>k__BackingField
  IL_0006: ret
.end

.method 0x060016E6 RuinaModStudio.Services.ProjectSearchReport::set_Truncated
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x040014F2  // RuinaModStudio.Services.ProjectSearchReport::<Truncated>k__BackingField
  IL_0007: ret
.end

.method 0x060016E7 RuinaModStudio.Services.ProjectSearchReport::ToString
.header 0x3013 2 0x1100001c
  IL_0000: newobj 0x0A000174  // System.Text.StringBuilder::.ctor
  IL_0005: stloc.0
  IL_0006: ldloc.0
  IL_0007: ldstr 0x70028FB4  // "ProjectSearchReport"
  IL_000C: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0011: pop
  IL_0012: ldloc.0
  IL_0013: ldstr 0x7000189D  // " { "
  IL_0018: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_001D: pop
  IL_001E: ldarg.0
  IL_001F: ldloc.0
  IL_0020: call 0x060016E8  // RuinaModStudio.Services.ProjectSearchReport::PrintMembers
  IL_0025: brfalse.s IL_0030
  IL_0027: ldloc.0
  IL_0028: ldc.i4.s 32
  IL_002A: callvirt 0x0A000176  // System.Text.StringBuilder::Append
  IL_002F: pop
  IL_0030: ldloc.0
  IL_0031: ldc.i4.s 125
  IL_0033: callvirt 0x0A000176  // System.Text.StringBuilder::Append
  IL_0038: pop
  IL_0039: ldloc.0
  IL_003A: callvirt 0x0A00001C  // System.Object::ToString
  IL_003F: ret
.end

.method 0x060016E8 RuinaModStudio.Services.ProjectSearchReport::PrintMembers
.header 0x3013 2 0x110003b3
  IL_0000: call 0x0A000177  // System.Runtime.CompilerServices.RuntimeHelpers::EnsureSufficientExecutionStack
  IL_0005: ldarg.1
  IL_0006: ldstr 0x70028FDC  // "Hits = "
  IL_000B: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0010: pop
  IL_0011: ldarg.1
  IL_0012: ldarg.0
  IL_0013: call 0x060016DD  // RuinaModStudio.Services.ProjectSearchReport::get_Hits
  IL_0018: callvirt 0x0A000178  // System.Text.StringBuilder::Append
  IL_001D: pop
  IL_001E: ldarg.1
  IL_001F: ldstr 0x70028FEC  // ", FilesScanned = "
  IL_0024: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0029: pop
  IL_002A: ldarg.1
  IL_002B: ldarg.0
  IL_002C: call 0x060016DF  // RuinaModStudio.Services.ProjectSearchReport::get_FilesScanned
  IL_0031: stloc.0
  IL_0032: ldloca.s 0
  IL_0034: constrained. 0x01000071  // System.Int32
  IL_003A: callvirt 0x0A00001C  // System.Object::ToString
  IL_003F: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0044: pop
  IL_0045: ldarg.1
  IL_0046: ldstr 0x70029010  // ", FilesMatched = "
  IL_004B: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0050: pop
  IL_0051: ldarg.1
  IL_0052: ldarg.0
  IL_0053: call 0x060016E1  // RuinaModStudio.Services.ProjectSearchReport::get_FilesMatched
  IL_0058: stloc.0
  IL_0059: ldloca.s 0
  IL_005B: constrained. 0x01000071  // System.Int32
  IL_0061: callvirt 0x0A00001C  // System.Object::ToString
  IL_0066: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_006B: pop
  IL_006C: ldarg.1
  IL_006D: ldstr 0x70029034  // ", FilesSkipped = "
  IL_0072: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0077: pop
  IL_0078: ldarg.1
  IL_0079: ldarg.0
  IL_007A: call 0x060016E3  // RuinaModStudio.Services.ProjectSearchReport::get_FilesSkipped
  IL_007F: stloc.0
  IL_0080: ldloca.s 0
  IL_0082: constrained. 0x01000071  // System.Int32
  IL_0088: callvirt 0x0A00001C  // System.Object::ToString
  IL_008D: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0092: pop
  IL_0093: ldarg.1
  IL_0094: ldstr 0x70029058  // ", Truncated = "
  IL_0099: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_009E: pop
  IL_009F: ldarg.1
  IL_00A0: ldarg.0
  IL_00A1: call 0x060016E5  // RuinaModStudio.Services.ProjectSearchReport::get_Truncated
  IL_00A6: stloc.1
  IL_00A7: ldloca.s 1
  IL_00A9: constrained. 0x010000D4  // System.Boolean
  IL_00AF: callvirt 0x0A00001C  // System.Object::ToString
  IL_00B4: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_00B9: pop
  IL_00BA: ldc.i4.1
  IL_00BB: ret
.end

.method 0x060016E9 RuinaModStudio.Services.ProjectSearchReport::op_Inequality
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: call 0x060016EA  // RuinaModStudio.Services.ProjectSearchReport::op_Equality
  IL_0007: ldc.i4.0
  IL_0008: ceq
  IL_000A: ret
.end

.method 0x060016EA RuinaModStudio.Services.ProjectSearchReport::op_Equality
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: beq.s IL_0011
  IL_0004: ldarg.0
  IL_0005: brfalse.s IL_000F
  IL_0007: ldarg.0
  IL_0008: ldarg.1
  IL_0009: callvirt 0x060016ED  // RuinaModStudio.Services.ProjectSearchReport::Equals
  IL_000E: ret
  IL_000F: ldc.i4.0
  IL_0010: ret
  IL_0011: ldc.i4.1
  IL_0012: ret
.end

.method 0x060016EB RuinaModStudio.Services.ProjectSearchReport::GetHashCode
.header 0x3013 3 0x0
  IL_0000: call 0x0A000179  // ::get_Default
  IL_0005: ldarg.0
  IL_0006: call 0x060016DC  // RuinaModStudio.Services.ProjectSearchReport::get_EqualityContract
  IL_000B: callvirt 0x0A00017A  // ::GetHashCode
  IL_0010: ldc.i4 -1521134295
  IL_0015: mul
  IL_0016: call 0x0A000C50  // ::get_Default
  IL_001B: ldarg.0
  IL_001C: ldfld 0x040014EE  // RuinaModStudio.Services.ProjectSearchReport::<Hits>k__BackingField
  IL_0021: callvirt 0x0A000C51  // ::GetHashCode
  IL_0026: add
  IL_0027: ldc.i4 -1521134295
  IL_002C: mul
  IL_002D: call 0x0A000894  // ::get_Default
  IL_0032: ldarg.0
  IL_0033: ldfld 0x040014EF  // RuinaModStudio.Services.ProjectSearchReport::<FilesScanned>k__BackingField
  IL_0038: callvirt 0x0A000895  // ::GetHashCode
  IL_003D: add
  IL_003E: ldc.i4 -1521134295
  IL_0043: mul
  IL_0044: call 0x0A000894  // ::get_Default
  IL_0049: ldarg.0
  IL_004A: ldfld 0x040014F0  // RuinaModStudio.Services.ProjectSearchReport::<FilesMatched>k__BackingField
  IL_004F: callvirt 0x0A000895  // ::GetHashCode
  IL_0054: add
  IL_0055: ldc.i4 -1521134295
  IL_005A: mul
  IL_005B: call 0x0A000894  // ::get_Default
  IL_0060: ldarg.0
  IL_0061: ldfld 0x040014F1  // RuinaModStudio.Services.ProjectSearchReport::<FilesSkipped>k__BackingField
  IL_0066: callvirt 0x0A000895  // ::GetHashCode
  IL_006B: add
  IL_006C: ldc.i4 -1521134295
  IL_0071: mul
  IL_0072: call 0x0A000896  // ::get_Default
  IL_0077: ldarg.0
  IL_0078: ldfld 0x040014F2  // RuinaModStudio.Services.ProjectSearchReport::<Truncated>k__BackingField
  IL_007D: callvirt 0x0A000897  // ::GetHashCode
  IL_0082: add
  IL_0083: ret
.end

.method 0x060016EC RuinaModStudio.Services.ProjectSearchReport::Equals
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: isinst 0x020003D6  // RuinaModStudio.Services.ProjectSearchReport
  IL_0007: call 0x060016ED  // RuinaModStudio.Services.ProjectSearchReport::Equals
  IL_000C: ret
.end

.method 0x060016ED RuinaModStudio.Services.ProjectSearchReport::Equals
.header 0x3013 3 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: beq IL_0099
  IL_0007: ldarg.1
  IL_0008: brfalse IL_0097
  IL_000D: ldarg.0
  IL_000E: call 0x060016DC  // RuinaModStudio.Services.ProjectSearchReport::get_EqualityContract
  IL_0013: ldarg.1
  IL_0014: callvirt 0x060016DC  // RuinaModStudio.Services.ProjectSearchReport::get_EqualityContract
  IL_0019: call 0x0A00017F  // System.Type::op_Equality
  IL_001E: brfalse.s IL_0097
  IL_0020: call 0x0A000C50  // ::get_Default
  IL_0025: ldarg.0
  IL_0026: ldfld 0x040014EE  // RuinaModStudio.Services.ProjectSearchReport::<Hits>k__BackingField
  IL_002B: ldarg.1
  IL_002C: ldfld 0x040014EE  // RuinaModStudio.Services.ProjectSearchReport::<Hits>k__BackingField
  IL_0031: callvirt 0x0A000C52  // ::Equals
  IL_0036: brfalse.s IL_0097
  IL_0038: call 0x0A000894  // ::get_Default
  IL_003D: ldarg.0
  IL_003E: ldfld 0x040014EF  // RuinaModStudio.Services.ProjectSearchReport::<FilesScanned>k__BackingField
  IL_0043: ldarg.1
  IL_0044: ldfld 0x040014EF  // RuinaModStudio.Services.ProjectSearchReport::<FilesScanned>k__BackingField
  IL_0049: callvirt 0x0A000899  // ::Equals
  IL_004E: brfalse.s IL_0097
  IL_0050: call 0x0A000894  // ::get_Default
  IL_0055: ldarg.0
  IL_0056: ldfld 0x040014F0  // RuinaModStudio.Services.ProjectSearchReport::<FilesMatched>k__BackingField
  IL_005B: ldarg.1
  IL_005C: ldfld 0x040014F0  // RuinaModStudio.Services.ProjectSearchReport::<FilesMatched>k__BackingField
  IL_0061: callvirt 0x0A000899  // ::Equals
  IL_0066: brfalse.s IL_0097
  IL_0068: call 0x0A000894  // ::get_Default
  IL_006D: ldarg.0
  IL_006E: ldfld 0x040014F1  // RuinaModStudio.Services.ProjectSearchReport::<FilesSkipped>k__BackingField
  IL_0073: ldarg.1
  IL_0074: ldfld 0x040014F1  // RuinaModStudio.Services.ProjectSearchReport::<FilesSkipped>k__BackingField
  IL_0079: callvirt 0x0A000899  // ::Equals
  IL_007E: brfalse.s IL_0097
  IL_0080: call 0x0A000896  // ::get_Default
  IL_0085: ldarg.0
  IL_0086: ldfld 0x040014F2  // RuinaModStudio.Services.ProjectSearchReport::<Truncated>k__BackingField
  IL_008B: ldarg.1
  IL_008C: ldfld 0x040014F2  // RuinaModStudio.Services.ProjectSearchReport::<Truncated>k__BackingField
  IL_0091: callvirt 0x0A00089A  // ::Equals
  IL_0096: ret
  IL_0097: ldc.i4.0
  IL_0098: ret
  IL_0099: ldc.i4.1
  IL_009A: ret
.end

.method 0x060016EE RuinaModStudio.Services.ProjectSearchReport::<Clone>$
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: newobj 0x060016EF  // RuinaModStudio.Services.ProjectSearchReport::.ctor
  IL_0006: ret
.end

.method 0x060016EF RuinaModStudio.Services.ProjectSearchReport::.ctor
.header 0x3013 2 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x0A000008  // System.Object::.ctor
  IL_0006: ldarg.0
  IL_0007: ldarg.1
  IL_0008: ldfld 0x040014EE  // RuinaModStudio.Services.ProjectSearchReport::<Hits>k__BackingField
  IL_000D: stfld 0x040014EE  // RuinaModStudio.Services.ProjectSearchReport::<Hits>k__BackingField
  IL_0012: ldarg.0
  IL_0013: ldarg.1
  IL_0014: ldfld 0x040014EF  // RuinaModStudio.Services.ProjectSearchReport::<FilesScanned>k__BackingField
  IL_0019: stfld 0x040014EF  // RuinaModStudio.Services.ProjectSearchReport::<FilesScanned>k__BackingField
  IL_001E: ldarg.0
  IL_001F: ldarg.1
  IL_0020: ldfld 0x040014F0  // RuinaModStudio.Services.ProjectSearchReport::<FilesMatched>k__BackingField
  IL_0025: stfld 0x040014F0  // RuinaModStudio.Services.ProjectSearchReport::<FilesMatched>k__BackingField
  IL_002A: ldarg.0
  IL_002B: ldarg.1
  IL_002C: ldfld 0x040014F1  // RuinaModStudio.Services.ProjectSearchReport::<FilesSkipped>k__BackingField
  IL_0031: stfld 0x040014F1  // RuinaModStudio.Services.ProjectSearchReport::<FilesSkipped>k__BackingField
  IL_0036: ldarg.0
  IL_0037: ldarg.1
  IL_0038: ldfld 0x040014F2  // RuinaModStudio.Services.ProjectSearchReport::<Truncated>k__BackingField
  IL_003D: stfld 0x040014F2  // RuinaModStudio.Services.ProjectSearchReport::<Truncated>k__BackingField
  IL_0042: ret
.end

.method 0x060016F0 RuinaModStudio.Services.ProjectSearchReport::Deconstruct
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: ldarg.0
  IL_0002: call 0x060016DD  // RuinaModStudio.Services.ProjectSearchReport::get_Hits
  IL_0007: stind.ref
  IL_0008: ldarg.2
  IL_0009: ldarg.0
  IL_000A: call 0x060016DF  // RuinaModStudio.Services.ProjectSearchReport::get_FilesScanned
  IL_000F: stind.i4
  IL_0010: ldarg.3
  IL_0011: ldarg.0
  IL_0012: call 0x060016E1  // RuinaModStudio.Services.ProjectSearchReport::get_FilesMatched
  IL_0017: stind.i4
  IL_0018: ldarg.s 4
  IL_001A: ldarg.0
  IL_001B: call 0x060016E3  // RuinaModStudio.Services.ProjectSearchReport::get_FilesSkipped
  IL_0020: stind.i4
  IL_0021: ldarg.s 5
  IL_0023: ldarg.0
  IL_0024: call 0x060016E5  // RuinaModStudio.Services.ProjectSearchReport::get_Truncated
  IL_0029: stind.i1
  IL_002A: ret
.end
