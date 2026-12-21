
.method 0x060018BB RuinaModStudio.Services.StoryCue::.ctor
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x04001602  // RuinaModStudio.Services.StoryCue::<Delay>k__BackingField
  IL_0007: ldarg.0
  IL_0008: ldarg.2
  IL_0009: stfld 0x04001603  // RuinaModStudio.Services.StoryCue::<Zoom>k__BackingField
  IL_000E: ldarg.0
  IL_000F: ldarg.3
  IL_0010: stfld 0x04001604  // RuinaModStudio.Services.StoryCue::<Pan>k__BackingField
  IL_0015: ldarg.0
  IL_0016: ldarg.s 4
  IL_0018: stfld 0x04001605  // RuinaModStudio.Services.StoryCue::<Fade>k__BackingField
  IL_001D: ldarg.0
  IL_001E: ldarg.s 5
  IL_0020: stfld 0x04001606  // RuinaModStudio.Services.StoryCue::<Note>k__BackingField
  IL_0025: ldarg.0
  IL_0026: call 0x0A000008  // System.Object::.ctor
  IL_002B: ret
.end

.method 0x060018BC RuinaModStudio.Services.StoryCue::get_EqualityContract
.header 0x2 8 0x0
  IL_0000: ldtoken 0x02000417  // RuinaModStudio.Services.StoryCue
  IL_0005: call 0x0A000083  // System.Type::GetTypeFromHandle
  IL_000A: ret
.end

.method 0x060018BD RuinaModStudio.Services.StoryCue::get_Delay
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04001602  // RuinaModStudio.Services.StoryCue::<Delay>k__BackingField
  IL_0006: ret
.end

.method 0x060018BE RuinaModStudio.Services.StoryCue::set_Delay
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x04001602  // RuinaModStudio.Services.StoryCue::<Delay>k__BackingField
  IL_0007: ret
.end

.method 0x060018BF RuinaModStudio.Services.StoryCue::get_Zoom
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04001603  // RuinaModStudio.Services.StoryCue::<Zoom>k__BackingField
  IL_0006: ret
.end

.method 0x060018C0 RuinaModStudio.Services.StoryCue::set_Zoom
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x04001603  // RuinaModStudio.Services.StoryCue::<Zoom>k__BackingField
  IL_0007: ret
.end

.method 0x060018C1 RuinaModStudio.Services.StoryCue::get_Pan
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04001604  // RuinaModStudio.Services.StoryCue::<Pan>k__BackingField
  IL_0006: ret
.end

.method 0x060018C2 RuinaModStudio.Services.StoryCue::set_Pan
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x04001604  // RuinaModStudio.Services.StoryCue::<Pan>k__BackingField
  IL_0007: ret
.end

.method 0x060018C3 RuinaModStudio.Services.StoryCue::get_Fade
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04001605  // RuinaModStudio.Services.StoryCue::<Fade>k__BackingField
  IL_0006: ret
.end

.method 0x060018C4 RuinaModStudio.Services.StoryCue::set_Fade
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x04001605  // RuinaModStudio.Services.StoryCue::<Fade>k__BackingField
  IL_0007: ret
.end

.method 0x060018C5 RuinaModStudio.Services.StoryCue::get_Note
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04001606  // RuinaModStudio.Services.StoryCue::<Note>k__BackingField
  IL_0006: ret
.end

.method 0x060018C6 RuinaModStudio.Services.StoryCue::set_Note
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x04001606  // RuinaModStudio.Services.StoryCue::<Note>k__BackingField
  IL_0007: ret
.end

.method 0x060018C7 RuinaModStudio.Services.StoryCue::Validate
.header 0x3013 2 0x11000552
  IL_0000: ldarg.0
  IL_0001: call 0x060018BD  // RuinaModStudio.Services.StoryCue::get_Delay
  IL_0006: stloc.0
  IL_0007: ldloc.0
  IL_0008: ldc.i4 200
  IL_000D: blt.s IL_0017
  IL_000F: ldloc.0
  IL_0010: ldc.i4 60000
  IL_0015: ble.s IL_001B
  IL_0017: ldc.i4.1
  IL_0018: stloc.1
  IL_0019: br.s IL_001D
  IL_001B: ldc.i4.0
  IL_001C: stloc.1
  IL_001D: ldloc.1
  IL_001E: stloc.2
  IL_001F: ldloc.2
  IL_0020: brtrue.s IL_0044
  IL_0022: ldarg.0
  IL_0023: call 0x060018BF  // RuinaModStudio.Services.StoryCue::get_Zoom
  IL_0028: stloc.s 4
  IL_002A: ldloc.s 4
  IL_002C: ldc.i4.s 100
  IL_002E: blt.s IL_0039
  IL_0030: ldloc.s 4
  IL_0032: ldc.i4 300
  IL_0037: ble.s IL_003E
  IL_0039: ldc.i4.1
  IL_003A: stloc.s 5
  IL_003C: br.s IL_0041
  IL_003E: ldc.i4.0
  IL_003F: stloc.s 5
  IL_0041: ldloc.s 5
  IL_0043: stloc.2
  IL_0044: ldloc.2
  IL_0045: stloc.3
  IL_0046: ldloc.3
  IL_0047: brtrue.s IL_0068
  IL_0049: ldarg.0
  IL_004A: call 0x060018C1  // RuinaModStudio.Services.StoryCue::get_Pan
  IL_004F: stloc.s 4
  IL_0051: ldloc.s 4
  IL_0053: ldc.i4.s -100
  IL_0055: blt.s IL_005D
  IL_0057: ldloc.s 4
  IL_0059: ldc.i4.s 100
  IL_005B: ble.s IL_0062
  IL_005D: ldc.i4.1
  IL_005E: stloc.s 5
  IL_0060: br.s IL_0065
  IL_0062: ldc.i4.0
  IL_0063: stloc.s 5
  IL_0065: ldloc.s 5
  IL_0067: stloc.3
  IL_0068: ldloc.3
  IL_0069: brtrue.s IL_0085
  IL_006B: ldarg.0
  IL_006C: call 0x060018C5  // RuinaModStudio.Services.StoryCue::get_Note
  IL_0071: brfalse.s IL_0085
  IL_0073: ldarg.0
  IL_0074: call 0x060018C5  // RuinaModStudio.Services.StoryCue::get_Note
  IL_0079: callvirt 0x0A0000D0  // System.String::get_Length
  IL_007E: ldc.i4 500
  IL_0083: ble.s IL_0090
  IL_0085: ldstr 0x7002B2D9  // "镜头参数越界，预览说明最多 500 字。"
  IL_008A: newobj 0x0A0001F7  // System.IO.InvalidDataException::.ctor
  IL_008F: throw
  IL_0090: ret
.end

.method 0x060018C8 RuinaModStudio.Services.StoryCue::ToString
.header 0x3013 2 0x1100001c
  IL_0000: newobj 0x0A000174  // System.Text.StringBuilder::.ctor
  IL_0005: stloc.0
  IL_0006: ldloc.0
  IL_0007: ldstr 0x7002B303  // "StoryCue"
  IL_000C: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0011: pop
  IL_0012: ldloc.0
  IL_0013: ldstr 0x7000189D  // " { "
  IL_0018: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_001D: pop
  IL_001E: ldarg.0
  IL_001F: ldloc.0
  IL_0020: call 0x060018C9  // RuinaModStudio.Services.StoryCue::PrintMembers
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

.method 0x060018C9 RuinaModStudio.Services.StoryCue::PrintMembers
.header 0x3013 2 0x110003c1
  IL_0000: call 0x0A000177  // System.Runtime.CompilerServices.RuntimeHelpers::EnsureSufficientExecutionStack
  IL_0005: ldarg.1
  IL_0006: ldstr 0x7002B315  // "Delay = "
  IL_000B: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0010: pop
  IL_0011: ldarg.1
  IL_0012: ldarg.0
  IL_0013: call 0x060018BD  // RuinaModStudio.Services.StoryCue::get_Delay
  IL_0018: stloc.0
  IL_0019: ldloca.s 0
  IL_001B: constrained. 0x01000071  // System.Int32
  IL_0021: callvirt 0x0A00001C  // System.Object::ToString
  IL_0026: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_002B: pop
  IL_002C: ldarg.1
  IL_002D: ldstr 0x7002B327  // ", Zoom = "
  IL_0032: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0037: pop
  IL_0038: ldarg.1
  IL_0039: ldarg.0
  IL_003A: call 0x060018BF  // RuinaModStudio.Services.StoryCue::get_Zoom
  IL_003F: stloc.0
  IL_0040: ldloca.s 0
  IL_0042: constrained. 0x01000071  // System.Int32
  IL_0048: callvirt 0x0A00001C  // System.Object::ToString
  IL_004D: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0052: pop
  IL_0053: ldarg.1
  IL_0054: ldstr 0x7002B33B  // ", Pan = "
  IL_0059: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_005E: pop
  IL_005F: ldarg.1
  IL_0060: ldarg.0
  IL_0061: call 0x060018C1  // RuinaModStudio.Services.StoryCue::get_Pan
  IL_0066: stloc.0
  IL_0067: ldloca.s 0
  IL_0069: constrained. 0x01000071  // System.Int32
  IL_006F: callvirt 0x0A00001C  // System.Object::ToString
  IL_0074: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0079: pop
  IL_007A: ldarg.1
  IL_007B: ldstr 0x7002B34D  // ", Fade = "
  IL_0080: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0085: pop
  IL_0086: ldarg.1
  IL_0087: ldarg.0
  IL_0088: call 0x060018C3  // RuinaModStudio.Services.StoryCue::get_Fade
  IL_008D: stloc.1
  IL_008E: ldloca.s 1
  IL_0090: constrained. 0x010000D4  // System.Boolean
  IL_0096: callvirt 0x0A00001C  // System.Object::ToString
  IL_009B: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_00A0: pop
  IL_00A1: ldarg.1
  IL_00A2: ldstr 0x7001F6E6  // ", Note = "
  IL_00A7: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_00AC: pop
  IL_00AD: ldarg.1
  IL_00AE: ldarg.0
  IL_00AF: call 0x060018C5  // RuinaModStudio.Services.StoryCue::get_Note
  IL_00B4: callvirt 0x0A000178  // System.Text.StringBuilder::Append
  IL_00B9: pop
  IL_00BA: ldc.i4.1
  IL_00BB: ret
.end

.method 0x060018CA RuinaModStudio.Services.StoryCue::op_Inequality
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: call 0x060018CB  // RuinaModStudio.Services.StoryCue::op_Equality
  IL_0007: ldc.i4.0
  IL_0008: ceq
  IL_000A: ret
.end

.method 0x060018CB RuinaModStudio.Services.StoryCue::op_Equality
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: beq.s IL_0011
  IL_0004: ldarg.0
  IL_0005: brfalse.s IL_000F
  IL_0007: ldarg.0
  IL_0008: ldarg.1
  IL_0009: callvirt 0x060018CE  // RuinaModStudio.Services.StoryCue::Equals
  IL_000E: ret
  IL_000F: ldc.i4.0
  IL_0010: ret
  IL_0011: ldc.i4.1
  IL_0012: ret
.end

.method 0x060018CC RuinaModStudio.Services.StoryCue::GetHashCode
.header 0x3013 3 0x0
  IL_0000: call 0x0A000179  // ::get_Default
  IL_0005: ldarg.0
  IL_0006: call 0x060018BC  // RuinaModStudio.Services.StoryCue::get_EqualityContract
  IL_000B: callvirt 0x0A00017A  // ::GetHashCode
  IL_0010: ldc.i4 -1521134295
  IL_0015: mul
  IL_0016: call 0x0A0008B6  // ::get_Default
  IL_001B: ldarg.0
  IL_001C: ldfld 0x04001602  // RuinaModStudio.Services.StoryCue::<Delay>k__BackingField
  IL_0021: callvirt 0x0A0008B7  // ::GetHashCode
  IL_0026: add
  IL_0027: ldc.i4 -1521134295
  IL_002C: mul
  IL_002D: call 0x0A0008B6  // ::get_Default
  IL_0032: ldarg.0
  IL_0033: ldfld 0x04001603  // RuinaModStudio.Services.StoryCue::<Zoom>k__BackingField
  IL_0038: callvirt 0x0A0008B7  // ::GetHashCode
  IL_003D: add
  IL_003E: ldc.i4 -1521134295
  IL_0043: mul
  IL_0044: call 0x0A0008B6  // ::get_Default
  IL_0049: ldarg.0
  IL_004A: ldfld 0x04001604  // RuinaModStudio.Services.StoryCue::<Pan>k__BackingField
  IL_004F: callvirt 0x0A0008B7  // ::GetHashCode
  IL_0054: add
  IL_0055: ldc.i4 -1521134295
  IL_005A: mul
  IL_005B: call 0x0A0008B8  // ::get_Default
  IL_0060: ldarg.0
  IL_0061: ldfld 0x04001605  // RuinaModStudio.Services.StoryCue::<Fade>k__BackingField
  IL_0066: callvirt 0x0A0008B9  // ::GetHashCode
  IL_006B: add
  IL_006C: ldc.i4 -1521134295
  IL_0071: mul
  IL_0072: call 0x0A00017B  // ::get_Default
  IL_0077: ldarg.0
  IL_0078: ldfld 0x04001606  // RuinaModStudio.Services.StoryCue::<Note>k__BackingField
  IL_007D: callvirt 0x0A00017C  // ::GetHashCode
  IL_0082: add
  IL_0083: ret
.end

.method 0x060018CD RuinaModStudio.Services.StoryCue::Equals
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: isinst 0x02000417  // RuinaModStudio.Services.StoryCue
  IL_0007: call 0x060018CE  // RuinaModStudio.Services.StoryCue::Equals
  IL_000C: ret
.end

.method 0x060018CE RuinaModStudio.Services.StoryCue::Equals
.header 0x3013 3 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: beq IL_0099
  IL_0007: ldarg.1
  IL_0008: brfalse IL_0097
  IL_000D: ldarg.0
  IL_000E: call 0x060018BC  // RuinaModStudio.Services.StoryCue::get_EqualityContract
  IL_0013: ldarg.1
  IL_0014: callvirt 0x060018BC  // RuinaModStudio.Services.StoryCue::get_EqualityContract
  IL_0019: call 0x0A00017F  // System.Type::op_Equality
  IL_001E: brfalse.s IL_0097
  IL_0020: call 0x0A0008B6  // ::get_Default
  IL_0025: ldarg.0
  IL_0026: ldfld 0x04001602  // RuinaModStudio.Services.StoryCue::<Delay>k__BackingField
  IL_002B: ldarg.1
  IL_002C: ldfld 0x04001602  // RuinaModStudio.Services.StoryCue::<Delay>k__BackingField
  IL_0031: callvirt 0x0A0008BB  // ::Equals
  IL_0036: brfalse.s IL_0097
  IL_0038: call 0x0A0008B6  // ::get_Default
  IL_003D: ldarg.0
  IL_003E: ldfld 0x04001603  // RuinaModStudio.Services.StoryCue::<Zoom>k__BackingField
  IL_0043: ldarg.1
  IL_0044: ldfld 0x04001603  // RuinaModStudio.Services.StoryCue::<Zoom>k__BackingField
  IL_0049: callvirt 0x0A0008BB  // ::Equals
  IL_004E: brfalse.s IL_0097
  IL_0050: call 0x0A0008B6  // ::get_Default
  IL_0055: ldarg.0
  IL_0056: ldfld 0x04001604  // RuinaModStudio.Services.StoryCue::<Pan>k__BackingField
  IL_005B: ldarg.1
  IL_005C: ldfld 0x04001604  // RuinaModStudio.Services.StoryCue::<Pan>k__BackingField
  IL_0061: callvirt 0x0A0008BB  // ::Equals
  IL_0066: brfalse.s IL_0097
  IL_0068: call 0x0A0008B8  // ::get_Default
  IL_006D: ldarg.0
  IL_006E: ldfld 0x04001605  // RuinaModStudio.Services.StoryCue::<Fade>k__BackingField
  IL_0073: ldarg.1
  IL_0074: ldfld 0x04001605  // RuinaModStudio.Services.StoryCue::<Fade>k__BackingField
  IL_0079: callvirt 0x0A0008BC  // ::Equals
  IL_007E: brfalse.s IL_0097
  IL_0080: call 0x0A00017B  // ::get_Default
  IL_0085: ldarg.0
  IL_0086: ldfld 0x04001606  // RuinaModStudio.Services.StoryCue::<Note>k__BackingField
  IL_008B: ldarg.1
  IL_008C: ldfld 0x04001606  // RuinaModStudio.Services.StoryCue::<Note>k__BackingField
  IL_0091: callvirt 0x0A000180  // ::Equals
  IL_0096: ret
  IL_0097: ldc.i4.0
  IL_0098: ret
  IL_0099: ldc.i4.1
  IL_009A: ret
.end

.method 0x060018CF RuinaModStudio.Services.StoryCue::<Clone>$
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: newobj 0x060018D0  // RuinaModStudio.Services.StoryCue::.ctor
  IL_0006: ret
.end

.method 0x060018D0 RuinaModStudio.Services.StoryCue::.ctor
.header 0x3013 2 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x0A000008  // System.Object::.ctor
  IL_0006: ldarg.0
  IL_0007: ldarg.1
  IL_0008: ldfld 0x04001602  // RuinaModStudio.Services.StoryCue::<Delay>k__BackingField
  IL_000D: stfld 0x04001602  // RuinaModStudio.Services.StoryCue::<Delay>k__BackingField
  IL_0012: ldarg.0
  IL_0013: ldarg.1
  IL_0014: ldfld 0x04001603  // RuinaModStudio.Services.StoryCue::<Zoom>k__BackingField
  IL_0019: stfld 0x04001603  // RuinaModStudio.Services.StoryCue::<Zoom>k__BackingField
  IL_001E: ldarg.0
  IL_001F: ldarg.1
  IL_0020: ldfld 0x04001604  // RuinaModStudio.Services.StoryCue::<Pan>k__BackingField
  IL_0025: stfld 0x04001604  // RuinaModStudio.Services.StoryCue::<Pan>k__BackingField
  IL_002A: ldarg.0
  IL_002B: ldarg.1
  IL_002C: ldfld 0x04001605  // RuinaModStudio.Services.StoryCue::<Fade>k__BackingField
  IL_0031: stfld 0x04001605  // RuinaModStudio.Services.StoryCue::<Fade>k__BackingField
  IL_0036: ldarg.0
  IL_0037: ldarg.1
  IL_0038: ldfld 0x04001606  // RuinaModStudio.Services.StoryCue::<Note>k__BackingField
  IL_003D: stfld 0x04001606  // RuinaModStudio.Services.StoryCue::<Note>k__BackingField
  IL_0042: ret
.end

.method 0x060018D1 RuinaModStudio.Services.StoryCue::Deconstruct
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: ldarg.0
  IL_0002: call 0x060018BD  // RuinaModStudio.Services.StoryCue::get_Delay
  IL_0007: stind.i4
  IL_0008: ldarg.2
  IL_0009: ldarg.0
  IL_000A: call 0x060018BF  // RuinaModStudio.Services.StoryCue::get_Zoom
  IL_000F: stind.i4
  IL_0010: ldarg.3
  IL_0011: ldarg.0
  IL_0012: call 0x060018C1  // RuinaModStudio.Services.StoryCue::get_Pan
  IL_0017: stind.i4
  IL_0018: ldarg.s 4
  IL_001A: ldarg.0
  IL_001B: call 0x060018C3  // RuinaModStudio.Services.StoryCue::get_Fade
  IL_0020: stind.i1
  IL_0021: ldarg.s 5
  IL_0023: ldarg.0
  IL_0024: call 0x060018C5  // RuinaModStudio.Services.StoryCue::get_Note
  IL_0029: stind.ref
  IL_002A: ret
.end
