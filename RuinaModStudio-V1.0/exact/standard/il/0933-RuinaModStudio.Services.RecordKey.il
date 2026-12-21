
.method 0x060014F7 RuinaModStudio.Services.RecordKey::.ctor
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x04001466  // RuinaModStudio.Services.RecordKey::<Table>k__BackingField
  IL_0007: ldarg.0
  IL_0008: ldarg.2
  IL_0009: stfld 0x04001467  // RuinaModStudio.Services.RecordKey::<Id>k__BackingField
  IL_000E: ldarg.0
  IL_000F: call 0x0A000008  // System.Object::.ctor
  IL_0014: ret
.end

.method 0x060014F8 RuinaModStudio.Services.RecordKey::get_EqualityContract
.header 0x2 8 0x0
  IL_0000: ldtoken 0x020003A5  // RuinaModStudio.Services.RecordKey
  IL_0005: call 0x0A000083  // System.Type::GetTypeFromHandle
  IL_000A: ret
.end

.method 0x060014F9 RuinaModStudio.Services.RecordKey::get_Table
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04001466  // RuinaModStudio.Services.RecordKey::<Table>k__BackingField
  IL_0006: ret
.end

.method 0x060014FA RuinaModStudio.Services.RecordKey::set_Table
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x04001466  // RuinaModStudio.Services.RecordKey::<Table>k__BackingField
  IL_0007: ret
.end

.method 0x060014FB RuinaModStudio.Services.RecordKey::get_Id
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04001467  // RuinaModStudio.Services.RecordKey::<Id>k__BackingField
  IL_0006: ret
.end

.method 0x060014FC RuinaModStudio.Services.RecordKey::set_Id
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x04001467  // RuinaModStudio.Services.RecordKey::<Id>k__BackingField
  IL_0007: ret
.end

.method 0x060014FD RuinaModStudio.Services.RecordKey::get_Kind
.header 0x3013 3 0x11000016
  IL_0000: ldarg.0
  IL_0001: call 0x060014F9  // RuinaModStudio.Services.RecordKey::get_Table
  IL_0006: stloc.1
  IL_0007: ldloc.1
  IL_0008: ldstr 0x70004B1A  // "CardInfo"
  IL_000D: call 0x0A000062  // System.String::op_Equality
  IL_0012: brtrue.s IL_003D
  IL_0014: ldloc.1
  IL_0015: ldstr 0x70002DA4  // "Passive"
  IL_001A: call 0x0A000062  // System.String::op_Equality
  IL_001F: brtrue.s IL_0045
  IL_0021: ldloc.1
  IL_0022: ldstr 0x70004FB0  // "EquipPage_Enemy"
  IL_0027: call 0x0A000062  // System.String::op_Equality
  IL_002C: brtrue.s IL_004D
  IL_002E: ldloc.1
  IL_002F: ldstr 0x7000574D  // "EquipPage_Librarian"
  IL_0034: call 0x0A000062  // System.String::op_Equality
  IL_0039: brtrue.s IL_0055
  IL_003B: br.s IL_005D
  IL_003D: ldstr 0x70002AEE  // "战斗书页"
  IL_0042: stloc.0
  IL_0043: br.s IL_0079
  IL_0045: ldstr 0x70003BC4  // "被动"
  IL_004A: stloc.0
  IL_004B: br.s IL_0079
  IL_004D: ldstr 0x70011D23  // "核心书页(敌)"
  IL_0052: stloc.0
  IL_0053: br.s IL_0079
  IL_0055: ldstr 0x7002414A  // "核心书页(友)"
  IL_005A: stloc.0
  IL_005B: br.s IL_0079
  IL_005D: ldsfld 0x040013DC  // RuinaModStudio.Services.InvitationTable::Tables
  IL_0062: ldarg.0
  IL_0063: ldftn 0x06001508  // RuinaModStudio.Services.RecordKey::<get_Kind>b__12_0
  IL_0069: newobj 0x0A000340  // ::.ctor
  IL_006E: call 0x2B000101  // System.Linq.Enumerable::Single
  IL_0073: callvirt 0x06001348  // RuinaModStudio.Services.InvitationTable::get_Label
  IL_0078: stloc.0
  IL_0079: ldloc.0
  IL_007A: ret
.end

.method 0x060014FE RuinaModStudio.Services.RecordKey::ToString
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x060014FD  // RuinaModStudio.Services.RecordKey::get_Kind
  IL_0006: ldstr 0x70004E46  // "  "
  IL_000B: ldarg.0
  IL_000C: call 0x060014FB  // RuinaModStudio.Services.RecordKey::get_Id
  IL_0011: call 0x0A00016E  // System.String::Concat
  IL_0016: ret
.end

.method 0x060014FF RuinaModStudio.Services.RecordKey::PrintMembers
.header 0x3013 2 0x0
  IL_0000: call 0x0A000177  // System.Runtime.CompilerServices.RuntimeHelpers::EnsureSufficientExecutionStack
  IL_0005: ldarg.1
  IL_0006: ldstr 0x7002725D  // "Table = "
  IL_000B: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0010: pop
  IL_0011: ldarg.1
  IL_0012: ldarg.0
  IL_0013: call 0x060014F9  // RuinaModStudio.Services.RecordKey::get_Table
  IL_0018: callvirt 0x0A000178  // System.Text.StringBuilder::Append
  IL_001D: pop
  IL_001E: ldarg.1
  IL_001F: ldstr 0x70018C86  // ", Id = "
  IL_0024: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0029: pop
  IL_002A: ldarg.1
  IL_002B: ldarg.0
  IL_002C: call 0x060014FB  // RuinaModStudio.Services.RecordKey::get_Id
  IL_0031: callvirt 0x0A000178  // System.Text.StringBuilder::Append
  IL_0036: pop
  IL_0037: ldarg.1
  IL_0038: ldstr 0x7000E0E8  // ", Kind = "
  IL_003D: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0042: pop
  IL_0043: ldarg.1
  IL_0044: ldarg.0
  IL_0045: call 0x060014FD  // RuinaModStudio.Services.RecordKey::get_Kind
  IL_004A: callvirt 0x0A000178  // System.Text.StringBuilder::Append
  IL_004F: pop
  IL_0050: ldc.i4.1
  IL_0051: ret
.end

.method 0x06001500 RuinaModStudio.Services.RecordKey::op_Inequality
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: call 0x06001501  // RuinaModStudio.Services.RecordKey::op_Equality
  IL_0007: ldc.i4.0
  IL_0008: ceq
  IL_000A: ret
.end

.method 0x06001501 RuinaModStudio.Services.RecordKey::op_Equality
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: beq.s IL_0011
  IL_0004: ldarg.0
  IL_0005: brfalse.s IL_000F
  IL_0007: ldarg.0
  IL_0008: ldarg.1
  IL_0009: callvirt 0x06001504  // RuinaModStudio.Services.RecordKey::Equals
  IL_000E: ret
  IL_000F: ldc.i4.0
  IL_0010: ret
  IL_0011: ldc.i4.1
  IL_0012: ret
.end

.method 0x06001502 RuinaModStudio.Services.RecordKey::GetHashCode
.header 0x2 8 0x0
  IL_0000: call 0x0A000179  // ::get_Default
  IL_0005: ldarg.0
  IL_0006: call 0x060014F8  // RuinaModStudio.Services.RecordKey::get_EqualityContract
  IL_000B: callvirt 0x0A00017A  // ::GetHashCode
  IL_0010: ldc.i4 -1521134295
  IL_0015: mul
  IL_0016: call 0x0A00017B  // ::get_Default
  IL_001B: ldarg.0
  IL_001C: ldfld 0x04001466  // RuinaModStudio.Services.RecordKey::<Table>k__BackingField
  IL_0021: callvirt 0x0A00017C  // ::GetHashCode
  IL_0026: add
  IL_0027: ldc.i4 -1521134295
  IL_002C: mul
  IL_002D: call 0x0A00017B  // ::get_Default
  IL_0032: ldarg.0
  IL_0033: ldfld 0x04001467  // RuinaModStudio.Services.RecordKey::<Id>k__BackingField
  IL_0038: callvirt 0x0A00017C  // ::GetHashCode
  IL_003D: add
  IL_003E: ret
.end

.method 0x06001503 RuinaModStudio.Services.RecordKey::Equals
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: isinst 0x020003A5  // RuinaModStudio.Services.RecordKey
  IL_0007: call 0x06001504  // RuinaModStudio.Services.RecordKey::Equals
  IL_000C: ret
.end

.method 0x06001504 RuinaModStudio.Services.RecordKey::Equals
.header 0x3013 3 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: beq.s IL_004B
  IL_0004: ldarg.1
  IL_0005: brfalse.s IL_0049
  IL_0007: ldarg.0
  IL_0008: call 0x060014F8  // RuinaModStudio.Services.RecordKey::get_EqualityContract
  IL_000D: ldarg.1
  IL_000E: callvirt 0x060014F8  // RuinaModStudio.Services.RecordKey::get_EqualityContract
  IL_0013: call 0x0A00017F  // System.Type::op_Equality
  IL_0018: brfalse.s IL_0049
  IL_001A: call 0x0A00017B  // ::get_Default
  IL_001F: ldarg.0
  IL_0020: ldfld 0x04001466  // RuinaModStudio.Services.RecordKey::<Table>k__BackingField
  IL_0025: ldarg.1
  IL_0026: ldfld 0x04001466  // RuinaModStudio.Services.RecordKey::<Table>k__BackingField
  IL_002B: callvirt 0x0A000180  // ::Equals
  IL_0030: brfalse.s IL_0049
  IL_0032: call 0x0A00017B  // ::get_Default
  IL_0037: ldarg.0
  IL_0038: ldfld 0x04001467  // RuinaModStudio.Services.RecordKey::<Id>k__BackingField
  IL_003D: ldarg.1
  IL_003E: ldfld 0x04001467  // RuinaModStudio.Services.RecordKey::<Id>k__BackingField
  IL_0043: callvirt 0x0A000180  // ::Equals
  IL_0048: ret
  IL_0049: ldc.i4.0
  IL_004A: ret
  IL_004B: ldc.i4.1
  IL_004C: ret
.end

.method 0x06001505 RuinaModStudio.Services.RecordKey::<Clone>$
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: newobj 0x06001506  // RuinaModStudio.Services.RecordKey::.ctor
  IL_0006: ret
.end

.method 0x06001506 RuinaModStudio.Services.RecordKey::.ctor
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x0A000008  // System.Object::.ctor
  IL_0006: ldarg.0
  IL_0007: ldarg.1
  IL_0008: ldfld 0x04001466  // RuinaModStudio.Services.RecordKey::<Table>k__BackingField
  IL_000D: stfld 0x04001466  // RuinaModStudio.Services.RecordKey::<Table>k__BackingField
  IL_0012: ldarg.0
  IL_0013: ldarg.1
  IL_0014: ldfld 0x04001467  // RuinaModStudio.Services.RecordKey::<Id>k__BackingField
  IL_0019: stfld 0x04001467  // RuinaModStudio.Services.RecordKey::<Id>k__BackingField
  IL_001E: ret
.end

.method 0x06001507 RuinaModStudio.Services.RecordKey::Deconstruct
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: ldarg.0
  IL_0002: call 0x060014F9  // RuinaModStudio.Services.RecordKey::get_Table
  IL_0007: stind.ref
  IL_0008: ldarg.2
  IL_0009: ldarg.0
  IL_000A: call 0x060014FB  // RuinaModStudio.Services.RecordKey::get_Id
  IL_000F: stind.ref
  IL_0010: ret
.end

.method 0x06001508 RuinaModStudio.Services.RecordKey::<get_Kind>b__12_0
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: callvirt 0x0600134A  // RuinaModStudio.Services.InvitationTable::get_Key
  IL_0006: ldarg.0
  IL_0007: call 0x060014F9  // RuinaModStudio.Services.RecordKey::get_Table
  IL_000C: call 0x0A000062  // System.String::op_Equality
  IL_0011: ret
.end
