
.method 0x060014AA RuinaModStudio.Services.InvitationEntry::.ctor
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x04001410  // RuinaModStudio.Services.InvitationEntry::<Path>k__BackingField
  IL_0007: ldarg.0
  IL_0008: ldarg.2
  IL_0009: stfld 0x04001411  // RuinaModStudio.Services.InvitationEntry::<Data>k__BackingField
  IL_000E: ldarg.0
  IL_000F: ldarg.3
  IL_0010: stfld 0x04001412  // RuinaModStudio.Services.InvitationEntry::<LocalPath>k__BackingField
  IL_0015: ldarg.0
  IL_0016: ldarg.s 4
  IL_0018: stfld 0x04001413  // RuinaModStudio.Services.InvitationEntry::<Local>k__BackingField
  IL_001D: ldarg.0
  IL_001E: ldarg.s 5
  IL_0020: stfld 0x04001414  // RuinaModStudio.Services.InvitationEntry::<Ambiguous>k__BackingField
  IL_0025: ldarg.0
  IL_0026: call 0x0A000008  // System.Object::.ctor
  IL_002B: ret
.end

.method 0x060014AB RuinaModStudio.Services.InvitationEntry::get_EqualityContract
.header 0x2 8 0x0
  IL_0000: ldtoken 0x02000398  // RuinaModStudio.Services.InvitationEntry
  IL_0005: call 0x0A000083  // System.Type::GetTypeFromHandle
  IL_000A: ret
.end

.method 0x060014AC RuinaModStudio.Services.InvitationEntry::get_Path
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04001410  // RuinaModStudio.Services.InvitationEntry::<Path>k__BackingField
  IL_0006: ret
.end

.method 0x060014AD RuinaModStudio.Services.InvitationEntry::set_Path
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x04001410  // RuinaModStudio.Services.InvitationEntry::<Path>k__BackingField
  IL_0007: ret
.end

.method 0x060014AE RuinaModStudio.Services.InvitationEntry::get_Data
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04001411  // RuinaModStudio.Services.InvitationEntry::<Data>k__BackingField
  IL_0006: ret
.end

.method 0x060014AF RuinaModStudio.Services.InvitationEntry::set_Data
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x04001411  // RuinaModStudio.Services.InvitationEntry::<Data>k__BackingField
  IL_0007: ret
.end

.method 0x060014B0 RuinaModStudio.Services.InvitationEntry::get_LocalPath
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04001412  // RuinaModStudio.Services.InvitationEntry::<LocalPath>k__BackingField
  IL_0006: ret
.end

.method 0x060014B1 RuinaModStudio.Services.InvitationEntry::set_LocalPath
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x04001412  // RuinaModStudio.Services.InvitationEntry::<LocalPath>k__BackingField
  IL_0007: ret
.end

.method 0x060014B2 RuinaModStudio.Services.InvitationEntry::get_Local
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04001413  // RuinaModStudio.Services.InvitationEntry::<Local>k__BackingField
  IL_0006: ret
.end

.method 0x060014B3 RuinaModStudio.Services.InvitationEntry::set_Local
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x04001413  // RuinaModStudio.Services.InvitationEntry::<Local>k__BackingField
  IL_0007: ret
.end

.method 0x060014B4 RuinaModStudio.Services.InvitationEntry::get_Ambiguous
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04001414  // RuinaModStudio.Services.InvitationEntry::<Ambiguous>k__BackingField
  IL_0006: ret
.end

.method 0x060014B5 RuinaModStudio.Services.InvitationEntry::set_Ambiguous
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x04001414  // RuinaModStudio.Services.InvitationEntry::<Ambiguous>k__BackingField
  IL_0007: ret
.end

.method 0x060014B6 RuinaModStudio.Services.InvitationEntry::get_Name
.header 0x3013 2 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x060014B2  // RuinaModStudio.Services.InvitationEntry::get_Local
  IL_0006: dup
  IL_0007: brtrue.s IL_000D
  IL_0009: pop
  IL_000A: ldnull
  IL_000B: br.s IL_0028
  IL_000D: ldstr 0x7000308E  // "Name"
  IL_0012: call 0x0A0001E9  // System.Xml.Linq.XName::op_Implicit
  IL_0017: call 0x0A0001EA  // System.Xml.Linq.XContainer::Element
  IL_001C: dup
  IL_001D: brtrue.s IL_0023
  IL_001F: pop
  IL_0020: ldnull
  IL_0021: br.s IL_0028
  IL_0023: call 0x0A0002CE  // System.Xml.Linq.XElement::get_Value
  IL_0028: dup
  IL_0029: brtrue.s IL_0091
  IL_002B: pop
  IL_002C: ldarg.0
  IL_002D: call 0x060014B2  // RuinaModStudio.Services.InvitationEntry::get_Local
  IL_0032: dup
  IL_0033: brtrue.s IL_0039
  IL_0035: pop
  IL_0036: ldnull
  IL_0037: br.s IL_003E
  IL_0039: call 0x0A0002CE  // System.Xml.Linq.XElement::get_Value
  IL_003E: dup
  IL_003F: brtrue.s IL_0091
  IL_0041: pop
  IL_0042: ldarg.0
  IL_0043: call 0x060014AE  // RuinaModStudio.Services.InvitationEntry::get_Data
  IL_0048: ldstr 0x7000308E  // "Name"
  IL_004D: call 0x0A0001E9  // System.Xml.Linq.XName::op_Implicit
  IL_0052: callvirt 0x0A0001EA  // System.Xml.Linq.XContainer::Element
  IL_0057: dup
  IL_0058: brtrue.s IL_005E
  IL_005A: pop
  IL_005B: ldnull
  IL_005C: br.s IL_0063
  IL_005E: call 0x0A0002CE  // System.Xml.Linq.XElement::get_Value
  IL_0063: dup
  IL_0064: brtrue.s IL_0091
  IL_0066: pop
  IL_0067: ldarg.0
  IL_0068: call 0x060014AE  // RuinaModStudio.Services.InvitationEntry::get_Data
  IL_006D: ldstr 0x70004F94  // "BookName"
  IL_0072: call 0x0A0001E9  // System.Xml.Linq.XName::op_Implicit
  IL_0077: callvirt 0x0A0001EA  // System.Xml.Linq.XContainer::Element
  IL_007C: dup
  IL_007D: brtrue.s IL_0083
  IL_007F: pop
  IL_0080: ldnull
  IL_0081: br.s IL_0088
  IL_0083: call 0x0A0002CE  // System.Xml.Linq.XElement::get_Value
  IL_0088: dup
  IL_0089: brtrue.s IL_0091
  IL_008B: pop
  IL_008C: ldstr 0x700012C1  // ""
  IL_0091: ret
.end

.method 0x060014B7 RuinaModStudio.Services.InvitationEntry::ToString
.header 0x3013 2 0x1100001c
  IL_0000: newobj 0x0A000174  // System.Text.StringBuilder::.ctor
  IL_0005: stloc.0
  IL_0006: ldloc.0
  IL_0007: ldstr 0x70026BD3  // "InvitationEntry"
  IL_000C: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0011: pop
  IL_0012: ldloc.0
  IL_0013: ldstr 0x7000189D  // " { "
  IL_0018: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_001D: pop
  IL_001E: ldarg.0
  IL_001F: ldloc.0
  IL_0020: call 0x060014B8  // RuinaModStudio.Services.InvitationEntry::PrintMembers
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

.method 0x060014B8 RuinaModStudio.Services.InvitationEntry::PrintMembers
.header 0x3013 2 0x1100000a
  IL_0000: call 0x0A000177  // System.Runtime.CompilerServices.RuntimeHelpers::EnsureSufficientExecutionStack
  IL_0005: ldarg.1
  IL_0006: ldstr 0x7000E18E  // "Path = "
  IL_000B: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0010: pop
  IL_0011: ldarg.1
  IL_0012: ldarg.0
  IL_0013: call 0x060014AC  // RuinaModStudio.Services.InvitationEntry::get_Path
  IL_0018: callvirt 0x0A000178  // System.Text.StringBuilder::Append
  IL_001D: pop
  IL_001E: ldarg.1
  IL_001F: ldstr 0x7000E022  // ", Data = "
  IL_0024: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0029: pop
  IL_002A: ldarg.1
  IL_002B: ldarg.0
  IL_002C: call 0x060014AE  // RuinaModStudio.Services.InvitationEntry::get_Data
  IL_0031: callvirt 0x0A000178  // System.Text.StringBuilder::Append
  IL_0036: pop
  IL_0037: ldarg.1
  IL_0038: ldstr 0x7000E036  // ", LocalPath = "
  IL_003D: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0042: pop
  IL_0043: ldarg.1
  IL_0044: ldarg.0
  IL_0045: call 0x060014B0  // RuinaModStudio.Services.InvitationEntry::get_LocalPath
  IL_004A: callvirt 0x0A000178  // System.Text.StringBuilder::Append
  IL_004F: pop
  IL_0050: ldarg.1
  IL_0051: ldstr 0x7000E054  // ", Local = "
  IL_0056: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_005B: pop
  IL_005C: ldarg.1
  IL_005D: ldarg.0
  IL_005E: call 0x060014B2  // RuinaModStudio.Services.InvitationEntry::get_Local
  IL_0063: callvirt 0x0A000178  // System.Text.StringBuilder::Append
  IL_0068: pop
  IL_0069: ldarg.1
  IL_006A: ldstr 0x70026BF3  // ", Ambiguous = "
  IL_006F: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0074: pop
  IL_0075: ldarg.1
  IL_0076: ldarg.0
  IL_0077: call 0x060014B4  // RuinaModStudio.Services.InvitationEntry::get_Ambiguous
  IL_007C: stloc.0
  IL_007D: ldloca.s 0
  IL_007F: constrained. 0x010000D4  // System.Boolean
  IL_0085: callvirt 0x0A00001C  // System.Object::ToString
  IL_008A: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_008F: pop
  IL_0090: ldarg.1
  IL_0091: ldstr 0x7001F3AA  // ", Name = "
  IL_0096: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_009B: pop
  IL_009C: ldarg.1
  IL_009D: ldarg.0
  IL_009E: call 0x060014B6  // RuinaModStudio.Services.InvitationEntry::get_Name
  IL_00A3: callvirt 0x0A000178  // System.Text.StringBuilder::Append
  IL_00A8: pop
  IL_00A9: ldc.i4.1
  IL_00AA: ret
.end

.method 0x060014B9 RuinaModStudio.Services.InvitationEntry::op_Inequality
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: call 0x060014BA  // RuinaModStudio.Services.InvitationEntry::op_Equality
  IL_0007: ldc.i4.0
  IL_0008: ceq
  IL_000A: ret
.end

.method 0x060014BA RuinaModStudio.Services.InvitationEntry::op_Equality
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: beq.s IL_0011
  IL_0004: ldarg.0
  IL_0005: brfalse.s IL_000F
  IL_0007: ldarg.0
  IL_0008: ldarg.1
  IL_0009: callvirt 0x060014BD  // RuinaModStudio.Services.InvitationEntry::Equals
  IL_000E: ret
  IL_000F: ldc.i4.0
  IL_0010: ret
  IL_0011: ldc.i4.1
  IL_0012: ret
.end

.method 0x060014BB RuinaModStudio.Services.InvitationEntry::GetHashCode
.header 0x3013 3 0x0
  IL_0000: call 0x0A000179  // ::get_Default
  IL_0005: ldarg.0
  IL_0006: call 0x060014AB  // RuinaModStudio.Services.InvitationEntry::get_EqualityContract
  IL_000B: callvirt 0x0A00017A  // ::GetHashCode
  IL_0010: ldc.i4 -1521134295
  IL_0015: mul
  IL_0016: call 0x0A00017B  // ::get_Default
  IL_001B: ldarg.0
  IL_001C: ldfld 0x04001410  // RuinaModStudio.Services.InvitationEntry::<Path>k__BackingField
  IL_0021: callvirt 0x0A00017C  // ::GetHashCode
  IL_0026: add
  IL_0027: ldc.i4 -1521134295
  IL_002C: mul
  IL_002D: call 0x0A0004D0  // ::get_Default
  IL_0032: ldarg.0
  IL_0033: ldfld 0x04001411  // RuinaModStudio.Services.InvitationEntry::<Data>k__BackingField
  IL_0038: callvirt 0x0A0004D1  // ::GetHashCode
  IL_003D: add
  IL_003E: ldc.i4 -1521134295
  IL_0043: mul
  IL_0044: call 0x0A00017B  // ::get_Default
  IL_0049: ldarg.0
  IL_004A: ldfld 0x04001412  // RuinaModStudio.Services.InvitationEntry::<LocalPath>k__BackingField
  IL_004F: callvirt 0x0A00017C  // ::GetHashCode
  IL_0054: add
  IL_0055: ldc.i4 -1521134295
  IL_005A: mul
  IL_005B: call 0x0A0004D0  // ::get_Default
  IL_0060: ldarg.0
  IL_0061: ldfld 0x04001413  // RuinaModStudio.Services.InvitationEntry::<Local>k__BackingField
  IL_0066: callvirt 0x0A0004D1  // ::GetHashCode
  IL_006B: add
  IL_006C: ldc.i4 -1521134295
  IL_0071: mul
  IL_0072: call 0x0A000896  // ::get_Default
  IL_0077: ldarg.0
  IL_0078: ldfld 0x04001414  // RuinaModStudio.Services.InvitationEntry::<Ambiguous>k__BackingField
  IL_007D: callvirt 0x0A000897  // ::GetHashCode
  IL_0082: add
  IL_0083: ret
.end

.method 0x060014BC RuinaModStudio.Services.InvitationEntry::Equals
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: isinst 0x02000398  // RuinaModStudio.Services.InvitationEntry
  IL_0007: call 0x060014BD  // RuinaModStudio.Services.InvitationEntry::Equals
  IL_000C: ret
.end

.method 0x060014BD RuinaModStudio.Services.InvitationEntry::Equals
.header 0x3013 3 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: beq IL_0099
  IL_0007: ldarg.1
  IL_0008: brfalse IL_0097
  IL_000D: ldarg.0
  IL_000E: call 0x060014AB  // RuinaModStudio.Services.InvitationEntry::get_EqualityContract
  IL_0013: ldarg.1
  IL_0014: callvirt 0x060014AB  // RuinaModStudio.Services.InvitationEntry::get_EqualityContract
  IL_0019: call 0x0A00017F  // System.Type::op_Equality
  IL_001E: brfalse.s IL_0097
  IL_0020: call 0x0A00017B  // ::get_Default
  IL_0025: ldarg.0
  IL_0026: ldfld 0x04001410  // RuinaModStudio.Services.InvitationEntry::<Path>k__BackingField
  IL_002B: ldarg.1
  IL_002C: ldfld 0x04001410  // RuinaModStudio.Services.InvitationEntry::<Path>k__BackingField
  IL_0031: callvirt 0x0A000180  // ::Equals
  IL_0036: brfalse.s IL_0097
  IL_0038: call 0x0A0004D0  // ::get_Default
  IL_003D: ldarg.0
  IL_003E: ldfld 0x04001411  // RuinaModStudio.Services.InvitationEntry::<Data>k__BackingField
  IL_0043: ldarg.1
  IL_0044: ldfld 0x04001411  // RuinaModStudio.Services.InvitationEntry::<Data>k__BackingField
  IL_0049: callvirt 0x0A0004D2  // ::Equals
  IL_004E: brfalse.s IL_0097
  IL_0050: call 0x0A00017B  // ::get_Default
  IL_0055: ldarg.0
  IL_0056: ldfld 0x04001412  // RuinaModStudio.Services.InvitationEntry::<LocalPath>k__BackingField
  IL_005B: ldarg.1
  IL_005C: ldfld 0x04001412  // RuinaModStudio.Services.InvitationEntry::<LocalPath>k__BackingField
  IL_0061: callvirt 0x0A000180  // ::Equals
  IL_0066: brfalse.s IL_0097
  IL_0068: call 0x0A0004D0  // ::get_Default
  IL_006D: ldarg.0
  IL_006E: ldfld 0x04001413  // RuinaModStudio.Services.InvitationEntry::<Local>k__BackingField
  IL_0073: ldarg.1
  IL_0074: ldfld 0x04001413  // RuinaModStudio.Services.InvitationEntry::<Local>k__BackingField
  IL_0079: callvirt 0x0A0004D2  // ::Equals
  IL_007E: brfalse.s IL_0097
  IL_0080: call 0x0A000896  // ::get_Default
  IL_0085: ldarg.0
  IL_0086: ldfld 0x04001414  // RuinaModStudio.Services.InvitationEntry::<Ambiguous>k__BackingField
  IL_008B: ldarg.1
  IL_008C: ldfld 0x04001414  // RuinaModStudio.Services.InvitationEntry::<Ambiguous>k__BackingField
  IL_0091: callvirt 0x0A00089A  // ::Equals
  IL_0096: ret
  IL_0097: ldc.i4.0
  IL_0098: ret
  IL_0099: ldc.i4.1
  IL_009A: ret
.end

.method 0x060014BE RuinaModStudio.Services.InvitationEntry::<Clone>$
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: newobj 0x060014BF  // RuinaModStudio.Services.InvitationEntry::.ctor
  IL_0006: ret
.end

.method 0x060014BF RuinaModStudio.Services.InvitationEntry::.ctor
.header 0x3013 2 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x0A000008  // System.Object::.ctor
  IL_0006: ldarg.0
  IL_0007: ldarg.1
  IL_0008: ldfld 0x04001410  // RuinaModStudio.Services.InvitationEntry::<Path>k__BackingField
  IL_000D: stfld 0x04001410  // RuinaModStudio.Services.InvitationEntry::<Path>k__BackingField
  IL_0012: ldarg.0
  IL_0013: ldarg.1
  IL_0014: ldfld 0x04001411  // RuinaModStudio.Services.InvitationEntry::<Data>k__BackingField
  IL_0019: stfld 0x04001411  // RuinaModStudio.Services.InvitationEntry::<Data>k__BackingField
  IL_001E: ldarg.0
  IL_001F: ldarg.1
  IL_0020: ldfld 0x04001412  // RuinaModStudio.Services.InvitationEntry::<LocalPath>k__BackingField
  IL_0025: stfld 0x04001412  // RuinaModStudio.Services.InvitationEntry::<LocalPath>k__BackingField
  IL_002A: ldarg.0
  IL_002B: ldarg.1
  IL_002C: ldfld 0x04001413  // RuinaModStudio.Services.InvitationEntry::<Local>k__BackingField
  IL_0031: stfld 0x04001413  // RuinaModStudio.Services.InvitationEntry::<Local>k__BackingField
  IL_0036: ldarg.0
  IL_0037: ldarg.1
  IL_0038: ldfld 0x04001414  // RuinaModStudio.Services.InvitationEntry::<Ambiguous>k__BackingField
  IL_003D: stfld 0x04001414  // RuinaModStudio.Services.InvitationEntry::<Ambiguous>k__BackingField
  IL_0042: ret
.end

.method 0x060014C0 RuinaModStudio.Services.InvitationEntry::Deconstruct
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: ldarg.0
  IL_0002: call 0x060014AC  // RuinaModStudio.Services.InvitationEntry::get_Path
  IL_0007: stind.ref
  IL_0008: ldarg.2
  IL_0009: ldarg.0
  IL_000A: call 0x060014AE  // RuinaModStudio.Services.InvitationEntry::get_Data
  IL_000F: stind.ref
  IL_0010: ldarg.3
  IL_0011: ldarg.0
  IL_0012: call 0x060014B0  // RuinaModStudio.Services.InvitationEntry::get_LocalPath
  IL_0017: stind.ref
  IL_0018: ldarg.s 4
  IL_001A: ldarg.0
  IL_001B: call 0x060014B2  // RuinaModStudio.Services.InvitationEntry::get_Local
  IL_0020: stind.ref
  IL_0021: ldarg.s 5
  IL_0023: ldarg.0
  IL_0024: call 0x060014B4  // RuinaModStudio.Services.InvitationEntry::get_Ambiguous
  IL_0029: stind.i1
  IL_002A: ret
.end
