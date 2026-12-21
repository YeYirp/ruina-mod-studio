
.method 0x060013F7 RuinaModStudio.Services.StudioAsset::.ctor
.header 0x3013 3 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x040013ED  // RuinaModStudio.Services.StudioAsset::<Relative>k__BackingField
  IL_0007: ldarg.0
  IL_0008: ldarg.2
  IL_0009: stfld 0x040013EE  // RuinaModStudio.Services.StudioAsset::<Hash>k__BackingField
  IL_000E: ldarg.0
  IL_000F: ldarg.3
  IL_0010: stfld 0x040013EF  // RuinaModStudio.Services.StudioAsset::<Size>k__BackingField
  IL_0015: ldarg.0
  IL_0016: ldarg.s 4
  IL_0018: stfld 0x040013F0  // RuinaModStudio.Services.StudioAsset::<Shared>k__BackingField
  IL_001D: ldarg.0
  IL_001E: ldc.i4.0
  IL_001F: ldstr 0x700012C1  // ""
  IL_0024: newobj 0x060013E7  // RuinaModStudio.Services.AssetTag::.ctor
  IL_0029: stfld 0x040013F1  // RuinaModStudio.Services.StudioAsset::<Tag>k__BackingField
  IL_002E: ldarg.0
  IL_002F: newobj 0x0A00016A  // ::.ctor
  IL_0034: stfld 0x040013F3  // RuinaModStudio.Services.StudioAsset::<Uses>k__BackingField
  IL_0039: ldarg.0
  IL_003A: call 0x0A000008  // System.Object::.ctor
  IL_003F: ret
.end

.method 0x060013F8 RuinaModStudio.Services.StudioAsset::get_EqualityContract
.header 0x2 8 0x0
  IL_0000: ldtoken 0x0200038F  // RuinaModStudio.Services.StudioAsset
  IL_0005: call 0x0A000083  // System.Type::GetTypeFromHandle
  IL_000A: ret
.end

.method 0x060013F9 RuinaModStudio.Services.StudioAsset::get_Relative
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x040013ED  // RuinaModStudio.Services.StudioAsset::<Relative>k__BackingField
  IL_0006: ret
.end

.method 0x060013FA RuinaModStudio.Services.StudioAsset::set_Relative
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x040013ED  // RuinaModStudio.Services.StudioAsset::<Relative>k__BackingField
  IL_0007: ret
.end

.method 0x060013FB RuinaModStudio.Services.StudioAsset::get_Hash
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x040013EE  // RuinaModStudio.Services.StudioAsset::<Hash>k__BackingField
  IL_0006: ret
.end

.method 0x060013FC RuinaModStudio.Services.StudioAsset::set_Hash
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x040013EE  // RuinaModStudio.Services.StudioAsset::<Hash>k__BackingField
  IL_0007: ret
.end

.method 0x060013FD RuinaModStudio.Services.StudioAsset::get_Size
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x040013EF  // RuinaModStudio.Services.StudioAsset::<Size>k__BackingField
  IL_0006: ret
.end

.method 0x060013FE RuinaModStudio.Services.StudioAsset::set_Size
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x040013EF  // RuinaModStudio.Services.StudioAsset::<Size>k__BackingField
  IL_0007: ret
.end

.method 0x060013FF RuinaModStudio.Services.StudioAsset::get_Shared
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x040013F0  // RuinaModStudio.Services.StudioAsset::<Shared>k__BackingField
  IL_0006: ret
.end

.method 0x06001400 RuinaModStudio.Services.StudioAsset::set_Shared
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x040013F0  // RuinaModStudio.Services.StudioAsset::<Shared>k__BackingField
  IL_0007: ret
.end

.method 0x06001401 RuinaModStudio.Services.StudioAsset::get_Tag
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x040013F1  // RuinaModStudio.Services.StudioAsset::<Tag>k__BackingField
  IL_0006: ret
.end

.method 0x06001402 RuinaModStudio.Services.StudioAsset::set_Tag
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x040013F1  // RuinaModStudio.Services.StudioAsset::<Tag>k__BackingField
  IL_0007: ret
.end

.method 0x06001403 RuinaModStudio.Services.StudioAsset::get_Audio
.header 0x3013 2 0x1100019f
  IL_0000: ldarg.0
  IL_0001: call 0x060013F9  // RuinaModStudio.Services.StudioAsset::get_Relative
  IL_0006: call 0x0A0002F9  // System.IO.Path::GetExtension
  IL_000B: callvirt 0x0A0002FA  // System.String::ToLowerInvariant
  IL_0010: stloc.0
  IL_0011: ldloc.0
  IL_0012: ldstr 0x700062E9  // ".wav"
  IL_0017: call 0x0A000062  // System.String::op_Equality
  IL_001C: brtrue.s IL_0038
  IL_001E: ldloc.0
  IL_001F: ldstr 0x7000E7BB  // ".mp3"
  IL_0024: call 0x0A000062  // System.String::op_Equality
  IL_0029: brtrue.s IL_0038
  IL_002B: ldloc.0
  IL_002C: ldstr 0x7000E7B1  // ".ogg"
  IL_0031: call 0x0A000062  // System.String::op_Equality
  IL_0036: brfalse.s IL_003C
  IL_0038: ldc.i4.1
  IL_0039: stloc.1
  IL_003A: br.s IL_003E
  IL_003C: ldc.i4.0
  IL_003D: stloc.1
  IL_003E: ldloc.1
  IL_003F: ret
.end

.method 0x06001404 RuinaModStudio.Services.StudioAsset::get_Duplicate
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x040013F2  // RuinaModStudio.Services.StudioAsset::<Duplicate>k__BackingField
  IL_0006: ret
.end

.method 0x06001405 RuinaModStudio.Services.StudioAsset::set_Duplicate
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x040013F2  // RuinaModStudio.Services.StudioAsset::<Duplicate>k__BackingField
  IL_0007: ret
.end

.method 0x06001406 RuinaModStudio.Services.StudioAsset::get_Uses
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x040013F3  // RuinaModStudio.Services.StudioAsset::<Uses>k__BackingField
  IL_0006: ret
.end

.method 0x06001407 RuinaModStudio.Services.StudioAsset::ToString
.header 0x3013 6 0x11000012
  IL_0000: ldc.i4.6
  IL_0001: newarr 0x01000006  // System.String
  IL_0006: dup
  IL_0007: ldc.i4.0
  IL_0008: ldarg.0
  IL_0009: call 0x06001401  // RuinaModStudio.Services.StudioAsset::get_Tag
  IL_000E: callvirt 0x060013E9  // RuinaModStudio.Services.AssetTag::get_Star
  IL_0013: brtrue.s IL_001C
  IL_0015: ldstr 0x700012C1  // ""
  IL_001A: br.s IL_0021
  IL_001C: ldstr 0x70026919  // "★ "
  IL_0021: stelem.ref
  IL_0022: dup
  IL_0023: ldc.i4.1
  IL_0024: ldarg.0
  IL_0025: call 0x060013FF  // RuinaModStudio.Services.StudioAsset::get_Shared
  IL_002A: brtrue.s IL_0033
  IL_002C: ldstr 0x7002691F  // "工程  "
  IL_0031: br.s IL_0038
  IL_0033: ldstr 0x70026929  // "库   "
  IL_0038: stelem.ref
  IL_0039: dup
  IL_003A: ldc.i4.2
  IL_003B: ldarg.0
  IL_003C: call 0x060013F9  // RuinaModStudio.Services.StudioAsset::get_Relative
  IL_0041: ldc.i4.s 9
  IL_0043: callvirt 0x0A0004D3  // System.String::Substring
  IL_0048: stelem.ref
  IL_0049: dup
  IL_004A: ldc.i4.3
  IL_004B: ldarg.0
  IL_004C: call 0x060013FF  // RuinaModStudio.Services.StudioAsset::get_Shared
  IL_0051: brtrue.s IL_0090
  IL_0053: ldloca.s 0
  IL_0055: ldc.i4.s 9
  IL_0057: ldc.i4.1
  IL_0058: call 0x0A0000C7  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::.ctor
  IL_005D: ldloca.s 0
  IL_005F: ldstr 0x70026933  // "   ·  "
  IL_0064: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_0069: ldloca.s 0
  IL_006B: ldarg.0
  IL_006C: call 0x06001406  // RuinaModStudio.Services.StudioAsset::get_Uses
  IL_0071: callvirt 0x0A00034F  // ::get_Count
  IL_0076: call 0x2B000006  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_007B: ldloca.s 0
  IL_007D: ldstr 0x70026941  // " 引用"
  IL_0082: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_0087: ldloca.s 0
  IL_0089: call 0x0A0000CE  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::ToStringAndClear
  IL_008E: br.s IL_0095
  IL_0090: ldstr 0x700012C1  // ""
  IL_0095: stelem.ref
  IL_0096: dup
  IL_0097: ldc.i4.4
  IL_0098: ldarg.0
  IL_0099: call 0x06001404  // RuinaModStudio.Services.StudioAsset::get_Duplicate
  IL_009E: brtrue.s IL_00A7
  IL_00A0: ldstr 0x700012C1  // ""
  IL_00A5: br.s IL_00AC
  IL_00A7: ldstr 0x70026949  // "   ·  重复"
  IL_00AC: stelem.ref
  IL_00AD: dup
  IL_00AE: ldc.i4.5
  IL_00AF: ldarg.0
  IL_00B0: call 0x06001401  // RuinaModStudio.Services.StudioAsset::get_Tag
  IL_00B5: callvirt 0x060013EB  // RuinaModStudio.Services.AssetTag::get_Tags
  IL_00BA: ldstr 0x700012C1  // ""
  IL_00BF: call 0x0A000062  // System.String::op_Equality
  IL_00C4: brtrue.s IL_00DD
  IL_00C6: ldstr 0x70003AF2  // "    "
  IL_00CB: ldarg.0
  IL_00CC: call 0x06001401  // RuinaModStudio.Services.StudioAsset::get_Tag
  IL_00D1: callvirt 0x060013EB  // RuinaModStudio.Services.AssetTag::get_Tags
  IL_00D6: call 0x0A0000DE  // System.String::Concat
  IL_00DB: br.s IL_00E2
  IL_00DD: ldstr 0x700012C1  // ""
  IL_00E2: stelem.ref
  IL_00E3: call 0x0A0008F0  // System.String::Concat
  IL_00E8: ret
.end

.method 0x06001408 RuinaModStudio.Services.StudioAsset::PrintMembers
.header 0x3013 2 0x1100044b
  IL_0000: call 0x0A000177  // System.Runtime.CompilerServices.RuntimeHelpers::EnsureSufficientExecutionStack
  IL_0005: ldarg.1
  IL_0006: ldstr 0x7002695B  // "Relative = "
  IL_000B: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0010: pop
  IL_0011: ldarg.1
  IL_0012: ldarg.0
  IL_0013: call 0x060013F9  // RuinaModStudio.Services.StudioAsset::get_Relative
  IL_0018: callvirt 0x0A000178  // System.Text.StringBuilder::Append
  IL_001D: pop
  IL_001E: ldarg.1
  IL_001F: ldstr 0x70022916  // ", Hash = "
  IL_0024: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0029: pop
  IL_002A: ldarg.1
  IL_002B: ldarg.0
  IL_002C: call 0x060013FB  // RuinaModStudio.Services.StudioAsset::get_Hash
  IL_0031: callvirt 0x0A000178  // System.Text.StringBuilder::Append
  IL_0036: pop
  IL_0037: ldarg.1
  IL_0038: ldstr 0x7001F07A  // ", Size = "
  IL_003D: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0042: pop
  IL_0043: ldarg.1
  IL_0044: ldarg.0
  IL_0045: call 0x060013FD  // RuinaModStudio.Services.StudioAsset::get_Size
  IL_004A: stloc.0
  IL_004B: ldloca.s 0
  IL_004D: constrained. 0x010001F4  // System.Int64
  IL_0053: callvirt 0x0A00001C  // System.Object::ToString
  IL_0058: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_005D: pop
  IL_005E: ldarg.1
  IL_005F: ldstr 0x70026973  // ", Shared = "
  IL_0064: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0069: pop
  IL_006A: ldarg.1
  IL_006B: ldarg.0
  IL_006C: call 0x060013FF  // RuinaModStudio.Services.StudioAsset::get_Shared
  IL_0071: stloc.1
  IL_0072: ldloca.s 1
  IL_0074: constrained. 0x010000D4  // System.Boolean
  IL_007A: callvirt 0x0A00001C  // System.Object::ToString
  IL_007F: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0084: pop
  IL_0085: ldc.i4.1
  IL_0086: ret
.end

.method 0x06001409 RuinaModStudio.Services.StudioAsset::op_Inequality
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: call 0x0600140A  // RuinaModStudio.Services.StudioAsset::op_Equality
  IL_0007: ldc.i4.0
  IL_0008: ceq
  IL_000A: ret
.end

.method 0x0600140A RuinaModStudio.Services.StudioAsset::op_Equality
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: beq.s IL_0011
  IL_0004: ldarg.0
  IL_0005: brfalse.s IL_000F
  IL_0007: ldarg.0
  IL_0008: ldarg.1
  IL_0009: callvirt 0x0600140D  // RuinaModStudio.Services.StudioAsset::Equals
  IL_000E: ret
  IL_000F: ldc.i4.0
  IL_0010: ret
  IL_0011: ldc.i4.1
  IL_0012: ret
.end

.method 0x0600140B RuinaModStudio.Services.StudioAsset::GetHashCode
.header 0x3013 3 0x0
  IL_0000: call 0x0A000179  // ::get_Default
  IL_0005: ldarg.0
  IL_0006: call 0x060013F8  // RuinaModStudio.Services.StudioAsset::get_EqualityContract
  IL_000B: callvirt 0x0A00017A  // ::GetHashCode
  IL_0010: ldc.i4 -1521134295
  IL_0015: mul
  IL_0016: call 0x0A00017B  // ::get_Default
  IL_001B: ldarg.0
  IL_001C: ldfld 0x040013ED  // RuinaModStudio.Services.StudioAsset::<Relative>k__BackingField
  IL_0021: callvirt 0x0A00017C  // ::GetHashCode
  IL_0026: add
  IL_0027: ldc.i4 -1521134295
  IL_002C: mul
  IL_002D: call 0x0A00017B  // ::get_Default
  IL_0032: ldarg.0
  IL_0033: ldfld 0x040013EE  // RuinaModStudio.Services.StudioAsset::<Hash>k__BackingField
  IL_0038: callvirt 0x0A00017C  // ::GetHashCode
  IL_003D: add
  IL_003E: ldc.i4 -1521134295
  IL_0043: mul
  IL_0044: call 0x0A000A68  // ::get_Default
  IL_0049: ldarg.0
  IL_004A: ldfld 0x040013EF  // RuinaModStudio.Services.StudioAsset::<Size>k__BackingField
  IL_004F: callvirt 0x0A000A69  // ::GetHashCode
  IL_0054: add
  IL_0055: ldc.i4 -1521134295
  IL_005A: mul
  IL_005B: call 0x0A000896  // ::get_Default
  IL_0060: ldarg.0
  IL_0061: ldfld 0x040013F0  // RuinaModStudio.Services.StudioAsset::<Shared>k__BackingField
  IL_0066: callvirt 0x0A000897  // ::GetHashCode
  IL_006B: add
  IL_006C: ldc.i4 -1521134295
  IL_0071: mul
  IL_0072: call 0x0A000BD1  // ::get_Default
  IL_0077: ldarg.0
  IL_0078: ldfld 0x040013F1  // RuinaModStudio.Services.StudioAsset::<Tag>k__BackingField
  IL_007D: callvirt 0x0A000BD2  // ::GetHashCode
  IL_0082: add
  IL_0083: ldc.i4 -1521134295
  IL_0088: mul
  IL_0089: call 0x0A000896  // ::get_Default
  IL_008E: ldarg.0
  IL_008F: ldfld 0x040013F2  // RuinaModStudio.Services.StudioAsset::<Duplicate>k__BackingField
  IL_0094: callvirt 0x0A000897  // ::GetHashCode
  IL_0099: add
  IL_009A: ldc.i4 -1521134295
  IL_009F: mul
  IL_00A0: call 0x0A000A72  // ::get_Default
  IL_00A5: ldarg.0
  IL_00A6: ldfld 0x040013F3  // RuinaModStudio.Services.StudioAsset::<Uses>k__BackingField
  IL_00AB: callvirt 0x0A000A73  // ::GetHashCode
  IL_00B0: add
  IL_00B1: ret
.end

.method 0x0600140C RuinaModStudio.Services.StudioAsset::Equals
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: isinst 0x0200038F  // RuinaModStudio.Services.StudioAsset
  IL_0007: call 0x0600140D  // RuinaModStudio.Services.StudioAsset::Equals
  IL_000C: ret
.end

.method 0x0600140D RuinaModStudio.Services.StudioAsset::Equals
.header 0x3013 3 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: beq IL_00CF
  IL_0007: ldarg.1
  IL_0008: brfalse IL_00CD
  IL_000D: ldarg.0
  IL_000E: call 0x060013F8  // RuinaModStudio.Services.StudioAsset::get_EqualityContract
  IL_0013: ldarg.1
  IL_0014: callvirt 0x060013F8  // RuinaModStudio.Services.StudioAsset::get_EqualityContract
  IL_0019: call 0x0A00017F  // System.Type::op_Equality
  IL_001E: brfalse IL_00CD
  IL_0023: call 0x0A00017B  // ::get_Default
  IL_0028: ldarg.0
  IL_0029: ldfld 0x040013ED  // RuinaModStudio.Services.StudioAsset::<Relative>k__BackingField
  IL_002E: ldarg.1
  IL_002F: ldfld 0x040013ED  // RuinaModStudio.Services.StudioAsset::<Relative>k__BackingField
  IL_0034: callvirt 0x0A000180  // ::Equals
  IL_0039: brfalse IL_00CD
  IL_003E: call 0x0A00017B  // ::get_Default
  IL_0043: ldarg.0
  IL_0044: ldfld 0x040013EE  // RuinaModStudio.Services.StudioAsset::<Hash>k__BackingField
  IL_0049: ldarg.1
  IL_004A: ldfld 0x040013EE  // RuinaModStudio.Services.StudioAsset::<Hash>k__BackingField
  IL_004F: callvirt 0x0A000180  // ::Equals
  IL_0054: brfalse.s IL_00CD
  IL_0056: call 0x0A000A68  // ::get_Default
  IL_005B: ldarg.0
  IL_005C: ldfld 0x040013EF  // RuinaModStudio.Services.StudioAsset::<Size>k__BackingField
  IL_0061: ldarg.1
  IL_0062: ldfld 0x040013EF  // RuinaModStudio.Services.StudioAsset::<Size>k__BackingField
  IL_0067: callvirt 0x0A000A6B  // ::Equals
  IL_006C: brfalse.s IL_00CD
  IL_006E: call 0x0A000896  // ::get_Default
  IL_0073: ldarg.0
  IL_0074: ldfld 0x040013F0  // RuinaModStudio.Services.StudioAsset::<Shared>k__BackingField
  IL_0079: ldarg.1
  IL_007A: ldfld 0x040013F0  // RuinaModStudio.Services.StudioAsset::<Shared>k__BackingField
  IL_007F: callvirt 0x0A00089A  // ::Equals
  IL_0084: brfalse.s IL_00CD
  IL_0086: call 0x0A000BD1  // ::get_Default
  IL_008B: ldarg.0
  IL_008C: ldfld 0x040013F1  // RuinaModStudio.Services.StudioAsset::<Tag>k__BackingField
  IL_0091: ldarg.1
  IL_0092: ldfld 0x040013F1  // RuinaModStudio.Services.StudioAsset::<Tag>k__BackingField
  IL_0097: callvirt 0x0A000BD3  // ::Equals
  IL_009C: brfalse.s IL_00CD
  IL_009E: call 0x0A000896  // ::get_Default
  IL_00A3: ldarg.0
  IL_00A4: ldfld 0x040013F2  // RuinaModStudio.Services.StudioAsset::<Duplicate>k__BackingField
  IL_00A9: ldarg.1
  IL_00AA: ldfld 0x040013F2  // RuinaModStudio.Services.StudioAsset::<Duplicate>k__BackingField
  IL_00AF: callvirt 0x0A00089A  // ::Equals
  IL_00B4: brfalse.s IL_00CD
  IL_00B6: call 0x0A000A72  // ::get_Default
  IL_00BB: ldarg.0
  IL_00BC: ldfld 0x040013F3  // RuinaModStudio.Services.StudioAsset::<Uses>k__BackingField
  IL_00C1: ldarg.1
  IL_00C2: ldfld 0x040013F3  // RuinaModStudio.Services.StudioAsset::<Uses>k__BackingField
  IL_00C7: callvirt 0x0A000A74  // ::Equals
  IL_00CC: ret
  IL_00CD: ldc.i4.0
  IL_00CE: ret
  IL_00CF: ldc.i4.1
  IL_00D0: ret
.end

.method 0x0600140E RuinaModStudio.Services.StudioAsset::<Clone>$
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: newobj 0x0600140F  // RuinaModStudio.Services.StudioAsset::.ctor
  IL_0006: ret
.end

.method 0x0600140F RuinaModStudio.Services.StudioAsset::.ctor
.header 0x3013 2 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x0A000008  // System.Object::.ctor
  IL_0006: ldarg.0
  IL_0007: ldarg.1
  IL_0008: ldfld 0x040013ED  // RuinaModStudio.Services.StudioAsset::<Relative>k__BackingField
  IL_000D: stfld 0x040013ED  // RuinaModStudio.Services.StudioAsset::<Relative>k__BackingField
  IL_0012: ldarg.0
  IL_0013: ldarg.1
  IL_0014: ldfld 0x040013EE  // RuinaModStudio.Services.StudioAsset::<Hash>k__BackingField
  IL_0019: stfld 0x040013EE  // RuinaModStudio.Services.StudioAsset::<Hash>k__BackingField
  IL_001E: ldarg.0
  IL_001F: ldarg.1
  IL_0020: ldfld 0x040013EF  // RuinaModStudio.Services.StudioAsset::<Size>k__BackingField
  IL_0025: stfld 0x040013EF  // RuinaModStudio.Services.StudioAsset::<Size>k__BackingField
  IL_002A: ldarg.0
  IL_002B: ldarg.1
  IL_002C: ldfld 0x040013F0  // RuinaModStudio.Services.StudioAsset::<Shared>k__BackingField
  IL_0031: stfld 0x040013F0  // RuinaModStudio.Services.StudioAsset::<Shared>k__BackingField
  IL_0036: ldarg.0
  IL_0037: ldarg.1
  IL_0038: ldfld 0x040013F1  // RuinaModStudio.Services.StudioAsset::<Tag>k__BackingField
  IL_003D: stfld 0x040013F1  // RuinaModStudio.Services.StudioAsset::<Tag>k__BackingField
  IL_0042: ldarg.0
  IL_0043: ldarg.1
  IL_0044: ldfld 0x040013F2  // RuinaModStudio.Services.StudioAsset::<Duplicate>k__BackingField
  IL_0049: stfld 0x040013F2  // RuinaModStudio.Services.StudioAsset::<Duplicate>k__BackingField
  IL_004E: ldarg.0
  IL_004F: ldarg.1
  IL_0050: ldfld 0x040013F3  // RuinaModStudio.Services.StudioAsset::<Uses>k__BackingField
  IL_0055: stfld 0x040013F3  // RuinaModStudio.Services.StudioAsset::<Uses>k__BackingField
  IL_005A: ret
.end

.method 0x06001410 RuinaModStudio.Services.StudioAsset::Deconstruct
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: ldarg.0
  IL_0002: call 0x060013F9  // RuinaModStudio.Services.StudioAsset::get_Relative
  IL_0007: stind.ref
  IL_0008: ldarg.2
  IL_0009: ldarg.0
  IL_000A: call 0x060013FB  // RuinaModStudio.Services.StudioAsset::get_Hash
  IL_000F: stind.ref
  IL_0010: ldarg.3
  IL_0011: ldarg.0
  IL_0012: call 0x060013FD  // RuinaModStudio.Services.StudioAsset::get_Size
  IL_0017: stind.i8
  IL_0018: ldarg.s 4
  IL_001A: ldarg.0
  IL_001B: call 0x060013FF  // RuinaModStudio.Services.StudioAsset::get_Shared
  IL_0020: stind.i1
  IL_0021: ret
.end
