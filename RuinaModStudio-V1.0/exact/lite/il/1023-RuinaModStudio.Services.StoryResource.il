
.method 0x0600184A RuinaModStudio.Services.StoryResource::.ctor
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x0400158D  // RuinaModStudio.Services.StoryResource::<Kind>k__BackingField
  IL_0007: ldarg.0
  IL_0008: ldarg.2
  IL_0009: stfld 0x0400158E  // RuinaModStudio.Services.StoryResource::<Key>k__BackingField
  IL_000E: ldarg.0
  IL_000F: ldarg.3
  IL_0010: stfld 0x0400158F  // RuinaModStudio.Services.StoryResource::<Count>k__BackingField
  IL_0015: ldarg.0
  IL_0016: call 0x0A000008  // System.Object::.ctor
  IL_001B: ret
.end

.method 0x0600184B RuinaModStudio.Services.StoryResource::get_EqualityContract
.header 0x2 8 0x0
  IL_0000: ldtoken 0x020003FF  // RuinaModStudio.Services.StoryResource
  IL_0005: call 0x0A000083  // System.Type::GetTypeFromHandle
  IL_000A: ret
.end

.method 0x0600184C RuinaModStudio.Services.StoryResource::get_Kind
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x0400158D  // RuinaModStudio.Services.StoryResource::<Kind>k__BackingField
  IL_0006: ret
.end

.method 0x0600184D RuinaModStudio.Services.StoryResource::set_Kind
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x0400158D  // RuinaModStudio.Services.StoryResource::<Kind>k__BackingField
  IL_0007: ret
.end

.method 0x0600184E RuinaModStudio.Services.StoryResource::get_Key
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x0400158E  // RuinaModStudio.Services.StoryResource::<Key>k__BackingField
  IL_0006: ret
.end

.method 0x0600184F RuinaModStudio.Services.StoryResource::set_Key
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x0400158E  // RuinaModStudio.Services.StoryResource::<Key>k__BackingField
  IL_0007: ret
.end

.method 0x06001850 RuinaModStudio.Services.StoryResource::get_Count
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x0400158F  // RuinaModStudio.Services.StoryResource::<Count>k__BackingField
  IL_0006: ret
.end

.method 0x06001851 RuinaModStudio.Services.StoryResource::set_Count
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x0400158F  // RuinaModStudio.Services.StoryResource::<Count>k__BackingField
  IL_0007: ret
.end

.method 0x06001852 RuinaModStudio.Services.StoryResource::ToString
.header 0x3013 3 0x11000012
  IL_0000: ldloca.s 0
  IL_0002: ldc.i4.s 13
  IL_0004: ldc.i4.3
  IL_0005: call 0x0A0000C7  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::.ctor
  IL_000A: ldloca.s 0
  IL_000C: ldarg.0
  IL_000D: call 0x0600184C  // RuinaModStudio.Services.StoryResource::get_Kind
  IL_0012: call 0x0A0000CB  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_0017: ldloca.s 0
  IL_0019: ldstr 0x70003812  // "   ·   "
  IL_001E: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_0023: ldloca.s 0
  IL_0025: ldarg.0
  IL_0026: call 0x0600184E  // RuinaModStudio.Services.StoryResource::get_Key
  IL_002B: call 0x0A0000CB  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_0030: ldloca.s 0
  IL_0032: ldstr 0x7002AB21  // "    × "
  IL_0037: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_003C: ldloca.s 0
  IL_003E: ldarg.0
  IL_003F: call 0x06001850  // RuinaModStudio.Services.StoryResource::get_Count
  IL_0044: call 0x2B000006  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_0049: ldloca.s 0
  IL_004B: call 0x0A0000CE  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::ToStringAndClear
  IL_0050: ret
.end

.method 0x06001853 RuinaModStudio.Services.StoryResource::Accept
.header 0x3013 2 0x1100019f
  IL_0000: ldarg.0
  IL_0001: call 0x0600184C  // RuinaModStudio.Services.StoryResource::get_Kind
  IL_0006: stloc.0
  IL_0007: ldloc.0
  IL_0008: ldstr 0x7000D528  // "背景"
  IL_000D: call 0x0A000062  // System.String::op_Equality
  IL_0012: brtrue.s IL_0021
  IL_0014: ldloc.0
  IL_0015: ldstr 0x7002AB2F  // "模型"
  IL_001A: call 0x0A000062  // System.String::op_Equality
  IL_001F: brfalse.s IL_0025
  IL_0021: ldc.i4.1
  IL_0022: stloc.1
  IL_0023: br.s IL_0027
  IL_0025: ldc.i4.0
  IL_0026: stloc.1
  IL_0027: ldloc.1
  IL_0028: ldarg.1
  IL_0029: call 0x06001829  // RuinaModStudio.Services.ArtStore::Picture
  IL_002E: ceq
  IL_0030: ret
.end

.method 0x06001854 RuinaModStudio.Services.StoryResource::PrintMembers
.header 0x3013 2 0x11000020
  IL_0000: call 0x0A000177  // System.Runtime.CompilerServices.RuntimeHelpers::EnsureSufficientExecutionStack
  IL_0005: ldarg.1
  IL_0006: ldstr 0x70018772  // "Kind = "
  IL_000B: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0010: pop
  IL_0011: ldarg.1
  IL_0012: ldarg.0
  IL_0013: call 0x0600184C  // RuinaModStudio.Services.StoryResource::get_Kind
  IL_0018: callvirt 0x0A000178  // System.Text.StringBuilder::Append
  IL_001D: pop
  IL_001E: ldarg.1
  IL_001F: ldstr 0x7000E19E  // ", Key = "
  IL_0024: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0029: pop
  IL_002A: ldarg.1
  IL_002B: ldarg.0
  IL_002C: call 0x0600184E  // RuinaModStudio.Services.StoryResource::get_Key
  IL_0031: callvirt 0x0A000178  // System.Text.StringBuilder::Append
  IL_0036: pop
  IL_0037: ldarg.1
  IL_0038: ldstr 0x7001EF86  // ", Count = "
  IL_003D: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0042: pop
  IL_0043: ldarg.1
  IL_0044: ldarg.0
  IL_0045: call 0x06001850  // RuinaModStudio.Services.StoryResource::get_Count
  IL_004A: stloc.0
  IL_004B: ldloca.s 0
  IL_004D: constrained. 0x01000071  // System.Int32
  IL_0053: callvirt 0x0A00001C  // System.Object::ToString
  IL_0058: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_005D: pop
  IL_005E: ldc.i4.1
  IL_005F: ret
.end

.method 0x06001855 RuinaModStudio.Services.StoryResource::op_Inequality
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: call 0x06001856  // RuinaModStudio.Services.StoryResource::op_Equality
  IL_0007: ldc.i4.0
  IL_0008: ceq
  IL_000A: ret
.end

.method 0x06001856 RuinaModStudio.Services.StoryResource::op_Equality
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: beq.s IL_0011
  IL_0004: ldarg.0
  IL_0005: brfalse.s IL_000F
  IL_0007: ldarg.0
  IL_0008: ldarg.1
  IL_0009: callvirt 0x06001859  // RuinaModStudio.Services.StoryResource::Equals
  IL_000E: ret
  IL_000F: ldc.i4.0
  IL_0010: ret
  IL_0011: ldc.i4.1
  IL_0012: ret
.end

.method 0x06001857 RuinaModStudio.Services.StoryResource::GetHashCode
.header 0x3013 3 0x0
  IL_0000: call 0x0A000179  // ::get_Default
  IL_0005: ldarg.0
  IL_0006: call 0x0600184B  // RuinaModStudio.Services.StoryResource::get_EqualityContract
  IL_000B: callvirt 0x0A00017A  // ::GetHashCode
  IL_0010: ldc.i4 -1521134295
  IL_0015: mul
  IL_0016: call 0x0A00017B  // ::get_Default
  IL_001B: ldarg.0
  IL_001C: ldfld 0x0400158D  // RuinaModStudio.Services.StoryResource::<Kind>k__BackingField
  IL_0021: callvirt 0x0A00017C  // ::GetHashCode
  IL_0026: add
  IL_0027: ldc.i4 -1521134295
  IL_002C: mul
  IL_002D: call 0x0A00017B  // ::get_Default
  IL_0032: ldarg.0
  IL_0033: ldfld 0x0400158E  // RuinaModStudio.Services.StoryResource::<Key>k__BackingField
  IL_0038: callvirt 0x0A00017C  // ::GetHashCode
  IL_003D: add
  IL_003E: ldc.i4 -1521134295
  IL_0043: mul
  IL_0044: call 0x0A000894  // ::get_Default
  IL_0049: ldarg.0
  IL_004A: ldfld 0x0400158F  // RuinaModStudio.Services.StoryResource::<Count>k__BackingField
  IL_004F: callvirt 0x0A000895  // ::GetHashCode
  IL_0054: add
  IL_0055: ret
.end

.method 0x06001858 RuinaModStudio.Services.StoryResource::Equals
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: isinst 0x020003FF  // RuinaModStudio.Services.StoryResource
  IL_0007: call 0x06001859  // RuinaModStudio.Services.StoryResource::Equals
  IL_000C: ret
.end

.method 0x06001859 RuinaModStudio.Services.StoryResource::Equals
.header 0x3013 3 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: beq.s IL_0063
  IL_0004: ldarg.1
  IL_0005: brfalse.s IL_0061
  IL_0007: ldarg.0
  IL_0008: call 0x0600184B  // RuinaModStudio.Services.StoryResource::get_EqualityContract
  IL_000D: ldarg.1
  IL_000E: callvirt 0x0600184B  // RuinaModStudio.Services.StoryResource::get_EqualityContract
  IL_0013: call 0x0A00017F  // System.Type::op_Equality
  IL_0018: brfalse.s IL_0061
  IL_001A: call 0x0A00017B  // ::get_Default
  IL_001F: ldarg.0
  IL_0020: ldfld 0x0400158D  // RuinaModStudio.Services.StoryResource::<Kind>k__BackingField
  IL_0025: ldarg.1
  IL_0026: ldfld 0x0400158D  // RuinaModStudio.Services.StoryResource::<Kind>k__BackingField
  IL_002B: callvirt 0x0A000180  // ::Equals
  IL_0030: brfalse.s IL_0061
  IL_0032: call 0x0A00017B  // ::get_Default
  IL_0037: ldarg.0
  IL_0038: ldfld 0x0400158E  // RuinaModStudio.Services.StoryResource::<Key>k__BackingField
  IL_003D: ldarg.1
  IL_003E: ldfld 0x0400158E  // RuinaModStudio.Services.StoryResource::<Key>k__BackingField
  IL_0043: callvirt 0x0A000180  // ::Equals
  IL_0048: brfalse.s IL_0061
  IL_004A: call 0x0A000894  // ::get_Default
  IL_004F: ldarg.0
  IL_0050: ldfld 0x0400158F  // RuinaModStudio.Services.StoryResource::<Count>k__BackingField
  IL_0055: ldarg.1
  IL_0056: ldfld 0x0400158F  // RuinaModStudio.Services.StoryResource::<Count>k__BackingField
  IL_005B: callvirt 0x0A000899  // ::Equals
  IL_0060: ret
  IL_0061: ldc.i4.0
  IL_0062: ret
  IL_0063: ldc.i4.1
  IL_0064: ret
.end

.method 0x0600185A RuinaModStudio.Services.StoryResource::<Clone>$
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: newobj 0x0600185B  // RuinaModStudio.Services.StoryResource::.ctor
  IL_0006: ret
.end

.method 0x0600185B RuinaModStudio.Services.StoryResource::.ctor
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x0A000008  // System.Object::.ctor
  IL_0006: ldarg.0
  IL_0007: ldarg.1
  IL_0008: ldfld 0x0400158D  // RuinaModStudio.Services.StoryResource::<Kind>k__BackingField
  IL_000D: stfld 0x0400158D  // RuinaModStudio.Services.StoryResource::<Kind>k__BackingField
  IL_0012: ldarg.0
  IL_0013: ldarg.1
  IL_0014: ldfld 0x0400158E  // RuinaModStudio.Services.StoryResource::<Key>k__BackingField
  IL_0019: stfld 0x0400158E  // RuinaModStudio.Services.StoryResource::<Key>k__BackingField
  IL_001E: ldarg.0
  IL_001F: ldarg.1
  IL_0020: ldfld 0x0400158F  // RuinaModStudio.Services.StoryResource::<Count>k__BackingField
  IL_0025: stfld 0x0400158F  // RuinaModStudio.Services.StoryResource::<Count>k__BackingField
  IL_002A: ret
.end

.method 0x0600185C RuinaModStudio.Services.StoryResource::Deconstruct
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: ldarg.0
  IL_0002: call 0x0600184C  // RuinaModStudio.Services.StoryResource::get_Kind
  IL_0007: stind.ref
  IL_0008: ldarg.2
  IL_0009: ldarg.0
  IL_000A: call 0x0600184E  // RuinaModStudio.Services.StoryResource::get_Key
  IL_000F: stind.ref
  IL_0010: ldarg.3
  IL_0011: ldarg.0
  IL_0012: call 0x06001850  // RuinaModStudio.Services.StoryResource::get_Count
  IL_0017: stind.i4
  IL_0018: ret
.end
