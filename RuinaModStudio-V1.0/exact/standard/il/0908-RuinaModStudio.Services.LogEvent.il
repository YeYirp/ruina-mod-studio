
.method 0x06001396 RuinaModStudio.Services.LogEvent::.ctor
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x040013F9  // RuinaModStudio.Services.LogEvent::<Title>k__BackingField
  IL_0007: ldarg.0
  IL_0008: ldarg.2
  IL_0009: stfld 0x040013FA  // RuinaModStudio.Services.LogEvent::<Line>k__BackingField
  IL_000E: ldarg.0
  IL_000F: ldarg.3
  IL_0010: stfld 0x040013FB  // RuinaModStudio.Services.LogEvent::<Detail>k__BackingField
  IL_0015: ldarg.0
  IL_0016: ldarg.s 4
  IL_0018: stfld 0x040013FC  // RuinaModStudio.Services.LogEvent::<Count>k__BackingField
  IL_001D: ldarg.0
  IL_001E: call 0x0A000008  // System.Object::.ctor
  IL_0023: ret
.end

.method 0x06001397 RuinaModStudio.Services.LogEvent::get_EqualityContract
.header 0x2 8 0x0
  IL_0000: ldtoken 0x0200038C  // RuinaModStudio.Services.LogEvent
  IL_0005: call 0x0A000083  // System.Type::GetTypeFromHandle
  IL_000A: ret
.end

.method 0x06001398 RuinaModStudio.Services.LogEvent::get_Title
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x040013F9  // RuinaModStudio.Services.LogEvent::<Title>k__BackingField
  IL_0006: ret
.end

.method 0x06001399 RuinaModStudio.Services.LogEvent::set_Title
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x040013F9  // RuinaModStudio.Services.LogEvent::<Title>k__BackingField
  IL_0007: ret
.end

.method 0x0600139A RuinaModStudio.Services.LogEvent::get_Line
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x040013FA  // RuinaModStudio.Services.LogEvent::<Line>k__BackingField
  IL_0006: ret
.end

.method 0x0600139B RuinaModStudio.Services.LogEvent::set_Line
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x040013FA  // RuinaModStudio.Services.LogEvent::<Line>k__BackingField
  IL_0007: ret
.end

.method 0x0600139C RuinaModStudio.Services.LogEvent::get_Detail
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x040013FB  // RuinaModStudio.Services.LogEvent::<Detail>k__BackingField
  IL_0006: ret
.end

.method 0x0600139D RuinaModStudio.Services.LogEvent::set_Detail
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x040013FB  // RuinaModStudio.Services.LogEvent::<Detail>k__BackingField
  IL_0007: ret
.end

.method 0x0600139E RuinaModStudio.Services.LogEvent::get_Count
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x040013FC  // RuinaModStudio.Services.LogEvent::<Count>k__BackingField
  IL_0006: ret
.end

.method 0x0600139F RuinaModStudio.Services.LogEvent::set_Count
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x040013FC  // RuinaModStudio.Services.LogEvent::<Count>k__BackingField
  IL_0007: ret
.end

.method 0x060013A0 RuinaModStudio.Services.LogEvent::ToString
.header 0x3013 3 0x11000012
  IL_0000: ldloca.s 0
  IL_0002: ldc.i4.s 14
  IL_0004: ldc.i4.3
  IL_0005: call 0x0A0000C7  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::.ctor
  IL_000A: ldloca.s 0
  IL_000C: ldstr 0x70026862  // "× "
  IL_0011: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_0016: ldloca.s 0
  IL_0018: ldarg.0
  IL_0019: call 0x0600139E  // RuinaModStudio.Services.LogEvent::get_Count
  IL_001E: call 0x2B000006  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_0023: ldloca.s 0
  IL_0025: ldstr 0x70026868  // "    第 "
  IL_002A: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_002F: ldloca.s 0
  IL_0031: ldarg.0
  IL_0032: call 0x0600139A  // RuinaModStudio.Services.LogEvent::get_Line
  IL_0037: call 0x2B000006  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_003C: ldloca.s 0
  IL_003E: ldstr 0x70026876  // " 行    "
  IL_0043: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_0048: ldloca.s 0
  IL_004A: ldarg.0
  IL_004B: call 0x06001398  // RuinaModStudio.Services.LogEvent::get_Title
  IL_0050: call 0x0A0000CB  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_0055: ldloca.s 0
  IL_0057: call 0x0A0000CE  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::ToStringAndClear
  IL_005C: ret
.end

.method 0x060013A1 RuinaModStudio.Services.LogEvent::PrintMembers
.header 0x3013 2 0x11000020
  IL_0000: call 0x0A000177  // System.Runtime.CompilerServices.RuntimeHelpers::EnsureSufficientExecutionStack
  IL_0005: ldarg.1
  IL_0006: ldstr 0x70026884  // "Title = "
  IL_000B: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0010: pop
  IL_0011: ldarg.1
  IL_0012: ldarg.0
  IL_0013: call 0x06001398  // RuinaModStudio.Services.LogEvent::get_Title
  IL_0018: callvirt 0x0A000178  // System.Text.StringBuilder::Append
  IL_001D: pop
  IL_001E: ldarg.1
  IL_001F: ldstr 0x70026896  // ", Line = "
  IL_0024: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0029: pop
  IL_002A: ldarg.1
  IL_002B: ldarg.0
  IL_002C: call 0x0600139A  // RuinaModStudio.Services.LogEvent::get_Line
  IL_0031: stloc.0
  IL_0032: ldloca.s 0
  IL_0034: constrained. 0x01000071  // System.Int32
  IL_003A: callvirt 0x0A00001C  // System.Object::ToString
  IL_003F: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0044: pop
  IL_0045: ldarg.1
  IL_0046: ldstr 0x70018C56  // ", Detail = "
  IL_004B: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0050: pop
  IL_0051: ldarg.1
  IL_0052: ldarg.0
  IL_0053: call 0x0600139C  // RuinaModStudio.Services.LogEvent::get_Detail
  IL_0058: callvirt 0x0A000178  // System.Text.StringBuilder::Append
  IL_005D: pop
  IL_005E: ldarg.1
  IL_005F: ldstr 0x7001F45A  // ", Count = "
  IL_0064: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0069: pop
  IL_006A: ldarg.1
  IL_006B: ldarg.0
  IL_006C: call 0x0600139E  // RuinaModStudio.Services.LogEvent::get_Count
  IL_0071: stloc.0
  IL_0072: ldloca.s 0
  IL_0074: constrained. 0x01000071  // System.Int32
  IL_007A: callvirt 0x0A00001C  // System.Object::ToString
  IL_007F: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0084: pop
  IL_0085: ldc.i4.1
  IL_0086: ret
.end

.method 0x060013A2 RuinaModStudio.Services.LogEvent::op_Inequality
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: call 0x060013A3  // RuinaModStudio.Services.LogEvent::op_Equality
  IL_0007: ldc.i4.0
  IL_0008: ceq
  IL_000A: ret
.end

.method 0x060013A3 RuinaModStudio.Services.LogEvent::op_Equality
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: beq.s IL_0011
  IL_0004: ldarg.0
  IL_0005: brfalse.s IL_000F
  IL_0007: ldarg.0
  IL_0008: ldarg.1
  IL_0009: callvirt 0x060013A6  // RuinaModStudio.Services.LogEvent::Equals
  IL_000E: ret
  IL_000F: ldc.i4.0
  IL_0010: ret
  IL_0011: ldc.i4.1
  IL_0012: ret
.end

.method 0x060013A4 RuinaModStudio.Services.LogEvent::GetHashCode
.header 0x3013 3 0x0
  IL_0000: call 0x0A000179  // ::get_Default
  IL_0005: ldarg.0
  IL_0006: call 0x06001397  // RuinaModStudio.Services.LogEvent::get_EqualityContract
  IL_000B: callvirt 0x0A00017A  // ::GetHashCode
  IL_0010: ldc.i4 -1521134295
  IL_0015: mul
  IL_0016: call 0x0A00017B  // ::get_Default
  IL_001B: ldarg.0
  IL_001C: ldfld 0x040013F9  // RuinaModStudio.Services.LogEvent::<Title>k__BackingField
  IL_0021: callvirt 0x0A00017C  // ::GetHashCode
  IL_0026: add
  IL_0027: ldc.i4 -1521134295
  IL_002C: mul
  IL_002D: call 0x0A0008B6  // ::get_Default
  IL_0032: ldarg.0
  IL_0033: ldfld 0x040013FA  // RuinaModStudio.Services.LogEvent::<Line>k__BackingField
  IL_0038: callvirt 0x0A0008B7  // ::GetHashCode
  IL_003D: add
  IL_003E: ldc.i4 -1521134295
  IL_0043: mul
  IL_0044: call 0x0A00017B  // ::get_Default
  IL_0049: ldarg.0
  IL_004A: ldfld 0x040013FB  // RuinaModStudio.Services.LogEvent::<Detail>k__BackingField
  IL_004F: callvirt 0x0A00017C  // ::GetHashCode
  IL_0054: add
  IL_0055: ldc.i4 -1521134295
  IL_005A: mul
  IL_005B: call 0x0A0008B6  // ::get_Default
  IL_0060: ldarg.0
  IL_0061: ldfld 0x040013FC  // RuinaModStudio.Services.LogEvent::<Count>k__BackingField
  IL_0066: callvirt 0x0A0008B7  // ::GetHashCode
  IL_006B: add
  IL_006C: ret
.end

.method 0x060013A5 RuinaModStudio.Services.LogEvent::Equals
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: isinst 0x0200038C  // RuinaModStudio.Services.LogEvent
  IL_0007: call 0x060013A6  // RuinaModStudio.Services.LogEvent::Equals
  IL_000C: ret
.end

.method 0x060013A6 RuinaModStudio.Services.LogEvent::Equals
.header 0x3013 3 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: beq.s IL_007B
  IL_0004: ldarg.1
  IL_0005: brfalse.s IL_0079
  IL_0007: ldarg.0
  IL_0008: call 0x06001397  // RuinaModStudio.Services.LogEvent::get_EqualityContract
  IL_000D: ldarg.1
  IL_000E: callvirt 0x06001397  // RuinaModStudio.Services.LogEvent::get_EqualityContract
  IL_0013: call 0x0A00017F  // System.Type::op_Equality
  IL_0018: brfalse.s IL_0079
  IL_001A: call 0x0A00017B  // ::get_Default
  IL_001F: ldarg.0
  IL_0020: ldfld 0x040013F9  // RuinaModStudio.Services.LogEvent::<Title>k__BackingField
  IL_0025: ldarg.1
  IL_0026: ldfld 0x040013F9  // RuinaModStudio.Services.LogEvent::<Title>k__BackingField
  IL_002B: callvirt 0x0A000180  // ::Equals
  IL_0030: brfalse.s IL_0079
  IL_0032: call 0x0A0008B6  // ::get_Default
  IL_0037: ldarg.0
  IL_0038: ldfld 0x040013FA  // RuinaModStudio.Services.LogEvent::<Line>k__BackingField
  IL_003D: ldarg.1
  IL_003E: ldfld 0x040013FA  // RuinaModStudio.Services.LogEvent::<Line>k__BackingField
  IL_0043: callvirt 0x0A0008BB  // ::Equals
  IL_0048: brfalse.s IL_0079
  IL_004A: call 0x0A00017B  // ::get_Default
  IL_004F: ldarg.0
  IL_0050: ldfld 0x040013FB  // RuinaModStudio.Services.LogEvent::<Detail>k__BackingField
  IL_0055: ldarg.1
  IL_0056: ldfld 0x040013FB  // RuinaModStudio.Services.LogEvent::<Detail>k__BackingField
  IL_005B: callvirt 0x0A000180  // ::Equals
  IL_0060: brfalse.s IL_0079
  IL_0062: call 0x0A0008B6  // ::get_Default
  IL_0067: ldarg.0
  IL_0068: ldfld 0x040013FC  // RuinaModStudio.Services.LogEvent::<Count>k__BackingField
  IL_006D: ldarg.1
  IL_006E: ldfld 0x040013FC  // RuinaModStudio.Services.LogEvent::<Count>k__BackingField
  IL_0073: callvirt 0x0A0008BB  // ::Equals
  IL_0078: ret
  IL_0079: ldc.i4.0
  IL_007A: ret
  IL_007B: ldc.i4.1
  IL_007C: ret
.end

.method 0x060013A7 RuinaModStudio.Services.LogEvent::<Clone>$
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: newobj 0x060013A8  // RuinaModStudio.Services.LogEvent::.ctor
  IL_0006: ret
.end

.method 0x060013A8 RuinaModStudio.Services.LogEvent::.ctor
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x0A000008  // System.Object::.ctor
  IL_0006: ldarg.0
  IL_0007: ldarg.1
  IL_0008: ldfld 0x040013F9  // RuinaModStudio.Services.LogEvent::<Title>k__BackingField
  IL_000D: stfld 0x040013F9  // RuinaModStudio.Services.LogEvent::<Title>k__BackingField
  IL_0012: ldarg.0
  IL_0013: ldarg.1
  IL_0014: ldfld 0x040013FA  // RuinaModStudio.Services.LogEvent::<Line>k__BackingField
  IL_0019: stfld 0x040013FA  // RuinaModStudio.Services.LogEvent::<Line>k__BackingField
  IL_001E: ldarg.0
  IL_001F: ldarg.1
  IL_0020: ldfld 0x040013FB  // RuinaModStudio.Services.LogEvent::<Detail>k__BackingField
  IL_0025: stfld 0x040013FB  // RuinaModStudio.Services.LogEvent::<Detail>k__BackingField
  IL_002A: ldarg.0
  IL_002B: ldarg.1
  IL_002C: ldfld 0x040013FC  // RuinaModStudio.Services.LogEvent::<Count>k__BackingField
  IL_0031: stfld 0x040013FC  // RuinaModStudio.Services.LogEvent::<Count>k__BackingField
  IL_0036: ret
.end

.method 0x060013A9 RuinaModStudio.Services.LogEvent::Deconstruct
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: ldarg.0
  IL_0002: call 0x06001398  // RuinaModStudio.Services.LogEvent::get_Title
  IL_0007: stind.ref
  IL_0008: ldarg.2
  IL_0009: ldarg.0
  IL_000A: call 0x0600139A  // RuinaModStudio.Services.LogEvent::get_Line
  IL_000F: stind.i4
  IL_0010: ldarg.3
  IL_0011: ldarg.0
  IL_0012: call 0x0600139C  // RuinaModStudio.Services.LogEvent::get_Detail
  IL_0017: stind.ref
  IL_0018: ldarg.s 4
  IL_001A: ldarg.0
  IL_001B: call 0x0600139E  // RuinaModStudio.Services.LogEvent::get_Count
  IL_0020: stind.i4
  IL_0021: ret
.end
