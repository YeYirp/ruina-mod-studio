
.method 0x06001492 RuinaModStudio.Services.ProjectHistoryState::.ctor
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x0400140A  // RuinaModStudio.Services.ProjectHistoryState::<Undo>k__BackingField
  IL_0007: ldarg.0
  IL_0008: ldarg.2
  IL_0009: stfld 0x0400140B  // RuinaModStudio.Services.ProjectHistoryState::<Redo>k__BackingField
  IL_000E: ldarg.0
  IL_000F: ldarg.3
  IL_0010: stfld 0x0400140C  // RuinaModStudio.Services.ProjectHistoryState::<UndoCount>k__BackingField
  IL_0015: ldarg.0
  IL_0016: ldarg.s 4
  IL_0018: stfld 0x0400140D  // RuinaModStudio.Services.ProjectHistoryState::<RedoCount>k__BackingField
  IL_001D: ldarg.0
  IL_001E: ldarg.s 5
  IL_0020: stfld 0x0400140E  // RuinaModStudio.Services.ProjectHistoryState::<Bytes>k__BackingField
  IL_0025: ldarg.0
  IL_0026: ldarg.s 6
  IL_0028: stfld 0x0400140F  // RuinaModStudio.Services.ProjectHistoryState::<Notice>k__BackingField
  IL_002D: ldarg.0
  IL_002E: call 0x0A000008  // System.Object::.ctor
  IL_0033: ret
.end

.method 0x06001493 RuinaModStudio.Services.ProjectHistoryState::get_EqualityContract
.header 0x2 8 0x0
  IL_0000: ldtoken 0x02000397  // RuinaModStudio.Services.ProjectHistoryState
  IL_0005: call 0x0A000083  // System.Type::GetTypeFromHandle
  IL_000A: ret
.end

.method 0x06001494 RuinaModStudio.Services.ProjectHistoryState::get_Undo
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x0400140A  // RuinaModStudio.Services.ProjectHistoryState::<Undo>k__BackingField
  IL_0006: ret
.end

.method 0x06001495 RuinaModStudio.Services.ProjectHistoryState::set_Undo
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x0400140A  // RuinaModStudio.Services.ProjectHistoryState::<Undo>k__BackingField
  IL_0007: ret
.end

.method 0x06001496 RuinaModStudio.Services.ProjectHistoryState::get_Redo
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x0400140B  // RuinaModStudio.Services.ProjectHistoryState::<Redo>k__BackingField
  IL_0006: ret
.end

.method 0x06001497 RuinaModStudio.Services.ProjectHistoryState::set_Redo
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x0400140B  // RuinaModStudio.Services.ProjectHistoryState::<Redo>k__BackingField
  IL_0007: ret
.end

.method 0x06001498 RuinaModStudio.Services.ProjectHistoryState::get_UndoCount
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x0400140C  // RuinaModStudio.Services.ProjectHistoryState::<UndoCount>k__BackingField
  IL_0006: ret
.end

.method 0x06001499 RuinaModStudio.Services.ProjectHistoryState::set_UndoCount
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x0400140C  // RuinaModStudio.Services.ProjectHistoryState::<UndoCount>k__BackingField
  IL_0007: ret
.end

.method 0x0600149A RuinaModStudio.Services.ProjectHistoryState::get_RedoCount
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x0400140D  // RuinaModStudio.Services.ProjectHistoryState::<RedoCount>k__BackingField
  IL_0006: ret
.end

.method 0x0600149B RuinaModStudio.Services.ProjectHistoryState::set_RedoCount
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x0400140D  // RuinaModStudio.Services.ProjectHistoryState::<RedoCount>k__BackingField
  IL_0007: ret
.end

.method 0x0600149C RuinaModStudio.Services.ProjectHistoryState::get_Bytes
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x0400140E  // RuinaModStudio.Services.ProjectHistoryState::<Bytes>k__BackingField
  IL_0006: ret
.end

.method 0x0600149D RuinaModStudio.Services.ProjectHistoryState::set_Bytes
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x0400140E  // RuinaModStudio.Services.ProjectHistoryState::<Bytes>k__BackingField
  IL_0007: ret
.end

.method 0x0600149E RuinaModStudio.Services.ProjectHistoryState::get_Notice
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x0400140F  // RuinaModStudio.Services.ProjectHistoryState::<Notice>k__BackingField
  IL_0006: ret
.end

.method 0x0600149F RuinaModStudio.Services.ProjectHistoryState::set_Notice
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x0400140F  // RuinaModStudio.Services.ProjectHistoryState::<Notice>k__BackingField
  IL_0007: ret
.end

.method 0x060014A0 RuinaModStudio.Services.ProjectHistoryState::ToString
.header 0x3013 2 0x1100001c
  IL_0000: newobj 0x0A000174  // System.Text.StringBuilder::.ctor
  IL_0005: stloc.0
  IL_0006: ldloc.0
  IL_0007: ldstr 0x70026B33  // "ProjectHistoryState"
  IL_000C: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0011: pop
  IL_0012: ldloc.0
  IL_0013: ldstr 0x7000189D  // " { "
  IL_0018: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_001D: pop
  IL_001E: ldarg.0
  IL_001F: ldloc.0
  IL_0020: call 0x060014A1  // RuinaModStudio.Services.ProjectHistoryState::PrintMembers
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

.method 0x060014A1 RuinaModStudio.Services.ProjectHistoryState::PrintMembers
.header 0x3013 2 0x110004e2
  IL_0000: call 0x0A000177  // System.Runtime.CompilerServices.RuntimeHelpers::EnsureSufficientExecutionStack
  IL_0005: ldarg.1
  IL_0006: ldstr 0x70026B5B  // "Undo = "
  IL_000B: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0010: pop
  IL_0011: ldarg.1
  IL_0012: ldarg.0
  IL_0013: call 0x06001494  // RuinaModStudio.Services.ProjectHistoryState::get_Undo
  IL_0018: callvirt 0x0A000178  // System.Text.StringBuilder::Append
  IL_001D: pop
  IL_001E: ldarg.1
  IL_001F: ldstr 0x70026B6B  // ", Redo = "
  IL_0024: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0029: pop
  IL_002A: ldarg.1
  IL_002B: ldarg.0
  IL_002C: call 0x06001496  // RuinaModStudio.Services.ProjectHistoryState::get_Redo
  IL_0031: callvirt 0x0A000178  // System.Text.StringBuilder::Append
  IL_0036: pop
  IL_0037: ldarg.1
  IL_0038: ldstr 0x70026B7F  // ", UndoCount = "
  IL_003D: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0042: pop
  IL_0043: ldarg.1
  IL_0044: ldarg.0
  IL_0045: call 0x06001498  // RuinaModStudio.Services.ProjectHistoryState::get_UndoCount
  IL_004A: stloc.0
  IL_004B: ldloca.s 0
  IL_004D: constrained. 0x01000071  // System.Int32
  IL_0053: callvirt 0x0A00001C  // System.Object::ToString
  IL_0058: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_005D: pop
  IL_005E: ldarg.1
  IL_005F: ldstr 0x70026B9D  // ", RedoCount = "
  IL_0064: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0069: pop
  IL_006A: ldarg.1
  IL_006B: ldarg.0
  IL_006C: call 0x0600149A  // RuinaModStudio.Services.ProjectHistoryState::get_RedoCount
  IL_0071: stloc.0
  IL_0072: ldloca.s 0
  IL_0074: constrained. 0x01000071  // System.Int32
  IL_007A: callvirt 0x0A00001C  // System.Object::ToString
  IL_007F: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0084: pop
  IL_0085: ldarg.1
  IL_0086: ldstr 0x7001EF48  // ", Bytes = "
  IL_008B: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0090: pop
  IL_0091: ldarg.1
  IL_0092: ldarg.0
  IL_0093: call 0x0600149C  // RuinaModStudio.Services.ProjectHistoryState::get_Bytes
  IL_0098: stloc.1
  IL_0099: ldloca.s 1
  IL_009B: constrained. 0x010001F4  // System.Int64
  IL_00A1: callvirt 0x0A00001C  // System.Object::ToString
  IL_00A6: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_00AB: pop
  IL_00AC: ldarg.1
  IL_00AD: ldstr 0x70026BBB  // ", Notice = "
  IL_00B2: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_00B7: pop
  IL_00B8: ldarg.1
  IL_00B9: ldarg.0
  IL_00BA: call 0x0600149E  // RuinaModStudio.Services.ProjectHistoryState::get_Notice
  IL_00BF: callvirt 0x0A000178  // System.Text.StringBuilder::Append
  IL_00C4: pop
  IL_00C5: ldc.i4.1
  IL_00C6: ret
.end

.method 0x060014A2 RuinaModStudio.Services.ProjectHistoryState::op_Inequality
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: call 0x060014A3  // RuinaModStudio.Services.ProjectHistoryState::op_Equality
  IL_0007: ldc.i4.0
  IL_0008: ceq
  IL_000A: ret
.end

.method 0x060014A3 RuinaModStudio.Services.ProjectHistoryState::op_Equality
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: beq.s IL_0011
  IL_0004: ldarg.0
  IL_0005: brfalse.s IL_000F
  IL_0007: ldarg.0
  IL_0008: ldarg.1
  IL_0009: callvirt 0x060014A6  // RuinaModStudio.Services.ProjectHistoryState::Equals
  IL_000E: ret
  IL_000F: ldc.i4.0
  IL_0010: ret
  IL_0011: ldc.i4.1
  IL_0012: ret
.end

.method 0x060014A4 RuinaModStudio.Services.ProjectHistoryState::GetHashCode
.header 0x3013 3 0x0
  IL_0000: call 0x0A000179  // ::get_Default
  IL_0005: ldarg.0
  IL_0006: call 0x06001493  // RuinaModStudio.Services.ProjectHistoryState::get_EqualityContract
  IL_000B: callvirt 0x0A00017A  // ::GetHashCode
  IL_0010: ldc.i4 -1521134295
  IL_0015: mul
  IL_0016: call 0x0A000A7E  // ::get_Default
  IL_001B: ldarg.0
  IL_001C: ldfld 0x0400140A  // RuinaModStudio.Services.ProjectHistoryState::<Undo>k__BackingField
  IL_0021: callvirt 0x0A000A7F  // ::GetHashCode
  IL_0026: add
  IL_0027: ldc.i4 -1521134295
  IL_002C: mul
  IL_002D: call 0x0A000A7E  // ::get_Default
  IL_0032: ldarg.0
  IL_0033: ldfld 0x0400140B  // RuinaModStudio.Services.ProjectHistoryState::<Redo>k__BackingField
  IL_0038: callvirt 0x0A000A7F  // ::GetHashCode
  IL_003D: add
  IL_003E: ldc.i4 -1521134295
  IL_0043: mul
  IL_0044: call 0x0A000894  // ::get_Default
  IL_0049: ldarg.0
  IL_004A: ldfld 0x0400140C  // RuinaModStudio.Services.ProjectHistoryState::<UndoCount>k__BackingField
  IL_004F: callvirt 0x0A000895  // ::GetHashCode
  IL_0054: add
  IL_0055: ldc.i4 -1521134295
  IL_005A: mul
  IL_005B: call 0x0A000894  // ::get_Default
  IL_0060: ldarg.0
  IL_0061: ldfld 0x0400140D  // RuinaModStudio.Services.ProjectHistoryState::<RedoCount>k__BackingField
  IL_0066: callvirt 0x0A000895  // ::GetHashCode
  IL_006B: add
  IL_006C: ldc.i4 -1521134295
  IL_0071: mul
  IL_0072: call 0x0A000A68  // ::get_Default
  IL_0077: ldarg.0
  IL_0078: ldfld 0x0400140E  // RuinaModStudio.Services.ProjectHistoryState::<Bytes>k__BackingField
  IL_007D: callvirt 0x0A000A69  // ::GetHashCode
  IL_0082: add
  IL_0083: ldc.i4 -1521134295
  IL_0088: mul
  IL_0089: call 0x0A00017B  // ::get_Default
  IL_008E: ldarg.0
  IL_008F: ldfld 0x0400140F  // RuinaModStudio.Services.ProjectHistoryState::<Notice>k__BackingField
  IL_0094: callvirt 0x0A00017C  // ::GetHashCode
  IL_0099: add
  IL_009A: ret
.end

.method 0x060014A5 RuinaModStudio.Services.ProjectHistoryState::Equals
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: isinst 0x02000397  // RuinaModStudio.Services.ProjectHistoryState
  IL_0007: call 0x060014A6  // RuinaModStudio.Services.ProjectHistoryState::Equals
  IL_000C: ret
.end

.method 0x060014A6 RuinaModStudio.Services.ProjectHistoryState::Equals
.header 0x3013 3 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: beq IL_00B4
  IL_0007: ldarg.1
  IL_0008: brfalse IL_00B2
  IL_000D: ldarg.0
  IL_000E: call 0x06001493  // RuinaModStudio.Services.ProjectHistoryState::get_EqualityContract
  IL_0013: ldarg.1
  IL_0014: callvirt 0x06001493  // RuinaModStudio.Services.ProjectHistoryState::get_EqualityContract
  IL_0019: call 0x0A00017F  // System.Type::op_Equality
  IL_001E: brfalse IL_00B2
  IL_0023: call 0x0A000A7E  // ::get_Default
  IL_0028: ldarg.0
  IL_0029: ldfld 0x0400140A  // RuinaModStudio.Services.ProjectHistoryState::<Undo>k__BackingField
  IL_002E: ldarg.1
  IL_002F: ldfld 0x0400140A  // RuinaModStudio.Services.ProjectHistoryState::<Undo>k__BackingField
  IL_0034: callvirt 0x0A000A82  // ::Equals
  IL_0039: brfalse.s IL_00B2
  IL_003B: call 0x0A000A7E  // ::get_Default
  IL_0040: ldarg.0
  IL_0041: ldfld 0x0400140B  // RuinaModStudio.Services.ProjectHistoryState::<Redo>k__BackingField
  IL_0046: ldarg.1
  IL_0047: ldfld 0x0400140B  // RuinaModStudio.Services.ProjectHistoryState::<Redo>k__BackingField
  IL_004C: callvirt 0x0A000A82  // ::Equals
  IL_0051: brfalse.s IL_00B2
  IL_0053: call 0x0A000894  // ::get_Default
  IL_0058: ldarg.0
  IL_0059: ldfld 0x0400140C  // RuinaModStudio.Services.ProjectHistoryState::<UndoCount>k__BackingField
  IL_005E: ldarg.1
  IL_005F: ldfld 0x0400140C  // RuinaModStudio.Services.ProjectHistoryState::<UndoCount>k__BackingField
  IL_0064: callvirt 0x0A000899  // ::Equals
  IL_0069: brfalse.s IL_00B2
  IL_006B: call 0x0A000894  // ::get_Default
  IL_0070: ldarg.0
  IL_0071: ldfld 0x0400140D  // RuinaModStudio.Services.ProjectHistoryState::<RedoCount>k__BackingField
  IL_0076: ldarg.1
  IL_0077: ldfld 0x0400140D  // RuinaModStudio.Services.ProjectHistoryState::<RedoCount>k__BackingField
  IL_007C: callvirt 0x0A000899  // ::Equals
  IL_0081: brfalse.s IL_00B2
  IL_0083: call 0x0A000A68  // ::get_Default
  IL_0088: ldarg.0
  IL_0089: ldfld 0x0400140E  // RuinaModStudio.Services.ProjectHistoryState::<Bytes>k__BackingField
  IL_008E: ldarg.1
  IL_008F: ldfld 0x0400140E  // RuinaModStudio.Services.ProjectHistoryState::<Bytes>k__BackingField
  IL_0094: callvirt 0x0A000A6B  // ::Equals
  IL_0099: brfalse.s IL_00B2
  IL_009B: call 0x0A00017B  // ::get_Default
  IL_00A0: ldarg.0
  IL_00A1: ldfld 0x0400140F  // RuinaModStudio.Services.ProjectHistoryState::<Notice>k__BackingField
  IL_00A6: ldarg.1
  IL_00A7: ldfld 0x0400140F  // RuinaModStudio.Services.ProjectHistoryState::<Notice>k__BackingField
  IL_00AC: callvirt 0x0A000180  // ::Equals
  IL_00B1: ret
  IL_00B2: ldc.i4.0
  IL_00B3: ret
  IL_00B4: ldc.i4.1
  IL_00B5: ret
.end

.method 0x060014A7 RuinaModStudio.Services.ProjectHistoryState::<Clone>$
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: newobj 0x060014A8  // RuinaModStudio.Services.ProjectHistoryState::.ctor
  IL_0006: ret
.end

.method 0x060014A8 RuinaModStudio.Services.ProjectHistoryState::.ctor
.header 0x3013 2 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x0A000008  // System.Object::.ctor
  IL_0006: ldarg.0
  IL_0007: ldarg.1
  IL_0008: ldfld 0x0400140A  // RuinaModStudio.Services.ProjectHistoryState::<Undo>k__BackingField
  IL_000D: stfld 0x0400140A  // RuinaModStudio.Services.ProjectHistoryState::<Undo>k__BackingField
  IL_0012: ldarg.0
  IL_0013: ldarg.1
  IL_0014: ldfld 0x0400140B  // RuinaModStudio.Services.ProjectHistoryState::<Redo>k__BackingField
  IL_0019: stfld 0x0400140B  // RuinaModStudio.Services.ProjectHistoryState::<Redo>k__BackingField
  IL_001E: ldarg.0
  IL_001F: ldarg.1
  IL_0020: ldfld 0x0400140C  // RuinaModStudio.Services.ProjectHistoryState::<UndoCount>k__BackingField
  IL_0025: stfld 0x0400140C  // RuinaModStudio.Services.ProjectHistoryState::<UndoCount>k__BackingField
  IL_002A: ldarg.0
  IL_002B: ldarg.1
  IL_002C: ldfld 0x0400140D  // RuinaModStudio.Services.ProjectHistoryState::<RedoCount>k__BackingField
  IL_0031: stfld 0x0400140D  // RuinaModStudio.Services.ProjectHistoryState::<RedoCount>k__BackingField
  IL_0036: ldarg.0
  IL_0037: ldarg.1
  IL_0038: ldfld 0x0400140E  // RuinaModStudio.Services.ProjectHistoryState::<Bytes>k__BackingField
  IL_003D: stfld 0x0400140E  // RuinaModStudio.Services.ProjectHistoryState::<Bytes>k__BackingField
  IL_0042: ldarg.0
  IL_0043: ldarg.1
  IL_0044: ldfld 0x0400140F  // RuinaModStudio.Services.ProjectHistoryState::<Notice>k__BackingField
  IL_0049: stfld 0x0400140F  // RuinaModStudio.Services.ProjectHistoryState::<Notice>k__BackingField
  IL_004E: ret
.end

.method 0x060014A9 RuinaModStudio.Services.ProjectHistoryState::Deconstruct
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: ldarg.0
  IL_0002: call 0x06001494  // RuinaModStudio.Services.ProjectHistoryState::get_Undo
  IL_0007: stind.ref
  IL_0008: ldarg.2
  IL_0009: ldarg.0
  IL_000A: call 0x06001496  // RuinaModStudio.Services.ProjectHistoryState::get_Redo
  IL_000F: stind.ref
  IL_0010: ldarg.3
  IL_0011: ldarg.0
  IL_0012: call 0x06001498  // RuinaModStudio.Services.ProjectHistoryState::get_UndoCount
  IL_0017: stind.i4
  IL_0018: ldarg.s 4
  IL_001A: ldarg.0
  IL_001B: call 0x0600149A  // RuinaModStudio.Services.ProjectHistoryState::get_RedoCount
  IL_0020: stind.i4
  IL_0021: ldarg.s 5
  IL_0023: ldarg.0
  IL_0024: call 0x0600149C  // RuinaModStudio.Services.ProjectHistoryState::get_Bytes
  IL_0029: stind.i8
  IL_002A: ldarg.s 6
  IL_002C: ldarg.0
  IL_002D: call 0x0600149E  // RuinaModStudio.Services.ProjectHistoryState::get_Notice
  IL_0032: stind.ref
  IL_0033: ret
.end
