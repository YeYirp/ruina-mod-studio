
.method 0x06001956 RuinaModStudio.Services.TemplateReview::Recognize
.header 0x3013 4 0x11000563
  IL_0000: ldarg.0
  IL_0001: callvirt 0x0A0000D0  // System.String::get_Length
  IL_0006: ldc.i4 8192
  IL_000B: ble.s IL_000F
  IL_000D: ldnull
  IL_000E: ret
  IL_000F: ldarg.0
  IL_0010: ldstr 0x7002B7B9  // "public class (?:PassiveAbility|DiceCardSelfAbility|DiceCardAbility|BattleUnitBuf)_(\\w+)"
  IL_0015: call 0x0A0007A3  // System.Text.RegularExpressions.Regex::Match
  IL_001A: stloc.0
  IL_001B: ldloc.0
  IL_001C: callvirt 0x0A0007F4  // System.Text.RegularExpressions.Group::get_Success
  IL_0021: brtrue.s IL_0025
  IL_0023: ldnull
  IL_0024: ret
  IL_0025: ldloc.0
  IL_0026: callvirt 0x0A000515  // System.Text.RegularExpressions.Match::get_Groups
  IL_002B: ldc.i4.1
  IL_002C: callvirt 0x0A000516  // System.Text.RegularExpressions.GroupCollection::get_Item
  IL_0031: callvirt 0x0A000517  // System.Text.RegularExpressions.Capture::get_Value
  IL_0036: stloc.1
  IL_0037: ldarg.0
  IL_0038: ldstr 0x7002B86A  // "(?:power = |Adder\\(\\) => |ByCard\\(|DrawCards\\(|KeywordBuf\\.Burn, )(-?\\d+)"
  IL_003D: call 0x0A0007A3  // System.Text.RegularExpressions.Regex::Match
  IL_0042: callvirt 0x0A000515  // System.Text.RegularExpressions.Match::get_Groups
  IL_0047: ldc.i4.1
  IL_0048: callvirt 0x0A000516  // System.Text.RegularExpressions.GroupCollection::get_Item
  IL_004D: callvirt 0x0A000517  // System.Text.RegularExpressions.Capture::get_Value
  IL_0052: ldloca.s 2
  IL_0054: call 0x0A0000D2  // System.Int32::TryParse
  IL_0059: brtrue.s IL_005D
  IL_005B: ldc.i4.1
  IL_005C: stloc.2
  IL_005D: ldloc.2
  IL_005E: ldc.i4 -999
  IL_0063: blt.s IL_006D
  IL_0065: ldloc.2
  IL_0066: ldc.i4 999
  IL_006B: ble.s IL_0072
  IL_006D: ldc.i4.1
  IL_006E: stloc.s 4
  IL_0070: br.s IL_0075
  IL_0072: ldc.i4.0
  IL_0073: stloc.s 4
  IL_0075: ldloc.s 4
  IL_0077: brfalse.s IL_007B
  IL_0079: ldnull
  IL_007A: ret
  IL_007B: ldarg.0
  IL_007C: ldstr 0x7002B8FF  // "BehaviourDetail\\.(Slash|Penetrate|Hit)"
  IL_0081: call 0x0A0007A3  // System.Text.RegularExpressions.Regex::Match
  IL_0086: callvirt 0x0A000515  // System.Text.RegularExpressions.Match::get_Groups
  IL_008B: ldc.i4.1
  IL_008C: callvirt 0x0A000516  // System.Text.RegularExpressions.GroupCollection::get_Item
  IL_0091: callvirt 0x0A000517  // System.Text.RegularExpressions.Capture::get_Value
  IL_0096: stloc.3
  IL_0097: ldloc.3
  IL_0098: callvirt 0x0A0000D0  // System.String::get_Length
  IL_009D: brtrue.s IL_00A5
  IL_009F: ldstr 0x70001803  // "Slash"
  IL_00A4: stloc.3
  IL_00A5: ldc.i4.6
  IL_00A6: newarr 0x01000006  // System.String
  IL_00AB: dup
  IL_00AC: ldc.i4.0
  IL_00AD: ldstr 0x7000CC92  // "Passive · 斩击骰威力增加"
  IL_00B2: stelem.ref
  IL_00B3: dup
  IL_00B4: ldc.i4.1
  IL_00B5: ldstr 0x7000CCB6  // "Passive · 速度骰槽增加"
  IL_00BA: stelem.ref
  IL_00BB: dup
  IL_00BC: ldc.i4.2
  IL_00BD: ldstr 0x7000CCD8  // "Page · 使用时恢复光芒"
  IL_00C2: stelem.ref
  IL_00C3: dup
  IL_00C4: ldc.i4.3
  IL_00C5: ldstr 0x7000CCF6  // "Page · 使用时抽牌"
  IL_00CA: stelem.ref
  IL_00CB: dup
  IL_00CC: ldc.i4.4
  IL_00CD: ldstr 0x7000CD10  // "Dice · 命中施加烧伤"
  IL_00D2: stelem.ref
  IL_00D3: dup
  IL_00D4: ldc.i4.5
  IL_00D5: ldstr 0x7000CD2C  // "Buff · 幕结束时移除"
  IL_00DA: stelem.ref
  IL_00DB: stloc.s 5
  IL_00DD: ldc.i4.0
  IL_00DE: stloc.s 6
  IL_00E0: br.s IL_011F
  IL_00E2: ldloc.s 5
  IL_00E4: ldloc.s 6
  IL_00E6: ldelem.ref
  IL_00E7: stloc.s 7
  IL_00E9: ldloc.s 7
  IL_00EB: ldloc.1
  IL_00EC: ldloc.2
  IL_00ED: ldloc.3
  IL_00EE: call 0x060011C8  // RuinaModStudio.Services.CodeTemplateService::Generate
  IL_00F3: ldfld 0x0A000520  // ::Item2
  IL_00F8: stloc.s 8
  IL_00FA: ldarg.0
  IL_00FB: callvirt 0x0A000D55  // System.String::ReplaceLineEndings
  IL_0100: ldloc.s 8
  IL_0102: callvirt 0x0A000D55  // System.String::ReplaceLineEndings
  IL_0107: call 0x0A000062  // System.String::op_Equality
  IL_010C: brfalse.s IL_0119
  IL_010E: ldloc.s 7
  IL_0110: ldloc.1
  IL_0111: ldloc.2
  IL_0112: ldloc.3
  IL_0113: newobj 0x06001958  // Recognized::.ctor
  IL_0118: ret
  IL_0119: ldloc.s 6
  IL_011B: ldc.i4.1
  IL_011C: add
  IL_011D: stloc.s 6
  IL_011F: ldloc.s 6
  IL_0121: ldloc.s 5
  IL_0123: ldlen
  IL_0124: conv.i4
  IL_0125: blt.s IL_00E2
  IL_0127: ldnull
  IL_0128: ret
.end

.method 0x06001957 RuinaModStudio.Services.TemplateReview::Inspect
.header 0x2 8 0x0
  IL_0000: ldc.i4.s -2
  IL_0002: newobj 0x0600196E  // <Inspect>d__2::.ctor
  IL_0007: dup
  IL_0008: ldarg.0
  IL_0009: stfld 0x04001662  // <Inspect>d__2::<>3__project
  IL_000E: dup
  IL_000F: ldarg.1
  IL_0010: stfld 0x04001660  // <Inspect>d__2::<>3__category
  IL_0015: dup
  IL_0016: ldarg.2
  IL_0017: stfld 0x04001664  // <Inspect>d__2::<>3__fields
  IL_001C: ret
.end

.method 0x06001958 Recognized::.ctor
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x04001657  // Recognized::<Kind>k__BackingField
  IL_0007: ldarg.0
  IL_0008: ldarg.2
  IL_0009: stfld 0x04001658  // Recognized::<Suffix>k__BackingField
  IL_000E: ldarg.0
  IL_000F: ldarg.3
  IL_0010: stfld 0x04001659  // Recognized::<Value>k__BackingField
  IL_0015: ldarg.0
  IL_0016: ldarg.s 4
  IL_0018: stfld 0x0400165A  // Recognized::<Dice>k__BackingField
  IL_001D: ldarg.0
  IL_001E: call 0x0A000008  // System.Object::.ctor
  IL_0023: ret
.end

.method 0x06001959 Recognized::get_EqualityContract
.header 0x2 8 0x0
  IL_0000: ldtoken 0x02000428  // Recognized
  IL_0005: call 0x0A000083  // System.Type::GetTypeFromHandle
  IL_000A: ret
.end

.method 0x0600195A Recognized::get_Kind
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04001657  // Recognized::<Kind>k__BackingField
  IL_0006: ret
.end

.method 0x0600195B Recognized::set_Kind
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x04001657  // Recognized::<Kind>k__BackingField
  IL_0007: ret
.end

.method 0x0600195C Recognized::get_Suffix
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04001658  // Recognized::<Suffix>k__BackingField
  IL_0006: ret
.end

.method 0x0600195D Recognized::set_Suffix
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x04001658  // Recognized::<Suffix>k__BackingField
  IL_0007: ret
.end

.method 0x0600195E Recognized::get_Value
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04001659  // Recognized::<Value>k__BackingField
  IL_0006: ret
.end

.method 0x0600195F Recognized::set_Value
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x04001659  // Recognized::<Value>k__BackingField
  IL_0007: ret
.end

.method 0x06001960 Recognized::get_Dice
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x0400165A  // Recognized::<Dice>k__BackingField
  IL_0006: ret
.end

.method 0x06001961 Recognized::set_Dice
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x0400165A  // Recognized::<Dice>k__BackingField
  IL_0007: ret
.end

.method 0x06001962 Recognized::ToString
.header 0x3013 2 0x1100001c
  IL_0000: newobj 0x0A000174  // System.Text.StringBuilder::.ctor
  IL_0005: stloc.0
  IL_0006: ldloc.0
  IL_0007: ldstr 0x7002B94D  // "Recognized"
  IL_000C: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0011: pop
  IL_0012: ldloc.0
  IL_0013: ldstr 0x7000189D  // " { "
  IL_0018: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_001D: pop
  IL_001E: ldarg.0
  IL_001F: ldloc.0
  IL_0020: call 0x06001963  // Recognized::PrintMembers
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

.method 0x06001963 Recognized::PrintMembers
.header 0x3013 2 0x11000020
  IL_0000: call 0x0A000177  // System.Runtime.CompilerServices.RuntimeHelpers::EnsureSufficientExecutionStack
  IL_0005: ldarg.1
  IL_0006: ldstr 0x70018C46  // "Kind = "
  IL_000B: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0010: pop
  IL_0011: ldarg.1
  IL_0012: ldarg.0
  IL_0013: call 0x0600195A  // Recognized::get_Kind
  IL_0018: callvirt 0x0A000178  // System.Text.StringBuilder::Append
  IL_001D: pop
  IL_001E: ldarg.1
  IL_001F: ldstr 0x7002B963  // ", Suffix = "
  IL_0024: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0029: pop
  IL_002A: ldarg.1
  IL_002B: ldarg.0
  IL_002C: call 0x0600195C  // Recognized::get_Suffix
  IL_0031: callvirt 0x0A000178  // System.Text.StringBuilder::Append
  IL_0036: pop
  IL_0037: ldarg.1
  IL_0038: ldstr 0x70022BDA  // ", Value = "
  IL_003D: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0042: pop
  IL_0043: ldarg.1
  IL_0044: ldarg.0
  IL_0045: call 0x0600195E  // Recognized::get_Value
  IL_004A: stloc.0
  IL_004B: ldloca.s 0
  IL_004D: constrained. 0x01000071  // System.Int32
  IL_0053: callvirt 0x0A00001C  // System.Object::ToString
  IL_0058: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_005D: pop
  IL_005E: ldarg.1
  IL_005F: ldstr 0x7002B97B  // ", Dice = "
  IL_0064: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0069: pop
  IL_006A: ldarg.1
  IL_006B: ldarg.0
  IL_006C: call 0x06001960  // Recognized::get_Dice
  IL_0071: callvirt 0x0A000178  // System.Text.StringBuilder::Append
  IL_0076: pop
  IL_0077: ldc.i4.1
  IL_0078: ret
.end

.method 0x06001964 Recognized::op_Inequality
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: call 0x06001965  // Recognized::op_Equality
  IL_0007: ldc.i4.0
  IL_0008: ceq
  IL_000A: ret
.end

.method 0x06001965 Recognized::op_Equality
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: beq.s IL_0011
  IL_0004: ldarg.0
  IL_0005: brfalse.s IL_000F
  IL_0007: ldarg.0
  IL_0008: ldarg.1
  IL_0009: callvirt 0x06001968  // Recognized::Equals
  IL_000E: ret
  IL_000F: ldc.i4.0
  IL_0010: ret
  IL_0011: ldc.i4.1
  IL_0012: ret
.end

.method 0x06001966 Recognized::GetHashCode
.header 0x3013 3 0x0
  IL_0000: call 0x0A000179  // ::get_Default
  IL_0005: ldarg.0
  IL_0006: call 0x06001959  // Recognized::get_EqualityContract
  IL_000B: callvirt 0x0A00017A  // ::GetHashCode
  IL_0010: ldc.i4 -1521134295
  IL_0015: mul
  IL_0016: call 0x0A00017B  // ::get_Default
  IL_001B: ldarg.0
  IL_001C: ldfld 0x04001657  // Recognized::<Kind>k__BackingField
  IL_0021: callvirt 0x0A00017C  // ::GetHashCode
  IL_0026: add
  IL_0027: ldc.i4 -1521134295
  IL_002C: mul
  IL_002D: call 0x0A00017B  // ::get_Default
  IL_0032: ldarg.0
  IL_0033: ldfld 0x04001658  // Recognized::<Suffix>k__BackingField
  IL_0038: callvirt 0x0A00017C  // ::GetHashCode
  IL_003D: add
  IL_003E: ldc.i4 -1521134295
  IL_0043: mul
  IL_0044: call 0x0A0008B6  // ::get_Default
  IL_0049: ldarg.0
  IL_004A: ldfld 0x04001659  // Recognized::<Value>k__BackingField
  IL_004F: callvirt 0x0A0008B7  // ::GetHashCode
  IL_0054: add
  IL_0055: ldc.i4 -1521134295
  IL_005A: mul
  IL_005B: call 0x0A00017B  // ::get_Default
  IL_0060: ldarg.0
  IL_0061: ldfld 0x0400165A  // Recognized::<Dice>k__BackingField
  IL_0066: callvirt 0x0A00017C  // ::GetHashCode
  IL_006B: add
  IL_006C: ret
.end

.method 0x06001967 Recognized::Equals
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: isinst 0x02000428  // Recognized
  IL_0007: call 0x06001968  // Recognized::Equals
  IL_000C: ret
.end

.method 0x06001968 Recognized::Equals
.header 0x3013 3 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: beq.s IL_007B
  IL_0004: ldarg.1
  IL_0005: brfalse.s IL_0079
  IL_0007: ldarg.0
  IL_0008: call 0x06001959  // Recognized::get_EqualityContract
  IL_000D: ldarg.1
  IL_000E: callvirt 0x06001959  // Recognized::get_EqualityContract
  IL_0013: call 0x0A00017F  // System.Type::op_Equality
  IL_0018: brfalse.s IL_0079
  IL_001A: call 0x0A00017B  // ::get_Default
  IL_001F: ldarg.0
  IL_0020: ldfld 0x04001657  // Recognized::<Kind>k__BackingField
  IL_0025: ldarg.1
  IL_0026: ldfld 0x04001657  // Recognized::<Kind>k__BackingField
  IL_002B: callvirt 0x0A000180  // ::Equals
  IL_0030: brfalse.s IL_0079
  IL_0032: call 0x0A00017B  // ::get_Default
  IL_0037: ldarg.0
  IL_0038: ldfld 0x04001658  // Recognized::<Suffix>k__BackingField
  IL_003D: ldarg.1
  IL_003E: ldfld 0x04001658  // Recognized::<Suffix>k__BackingField
  IL_0043: callvirt 0x0A000180  // ::Equals
  IL_0048: brfalse.s IL_0079
  IL_004A: call 0x0A0008B6  // ::get_Default
  IL_004F: ldarg.0
  IL_0050: ldfld 0x04001659  // Recognized::<Value>k__BackingField
  IL_0055: ldarg.1
  IL_0056: ldfld 0x04001659  // Recognized::<Value>k__BackingField
  IL_005B: callvirt 0x0A0008BB  // ::Equals
  IL_0060: brfalse.s IL_0079
  IL_0062: call 0x0A00017B  // ::get_Default
  IL_0067: ldarg.0
  IL_0068: ldfld 0x0400165A  // Recognized::<Dice>k__BackingField
  IL_006D: ldarg.1
  IL_006E: ldfld 0x0400165A  // Recognized::<Dice>k__BackingField
  IL_0073: callvirt 0x0A000180  // ::Equals
  IL_0078: ret
  IL_0079: ldc.i4.0
  IL_007A: ret
  IL_007B: ldc.i4.1
  IL_007C: ret
.end

.method 0x06001969 Recognized::<Clone>$
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: newobj 0x0600196A  // Recognized::.ctor
  IL_0006: ret
.end

.method 0x0600196A Recognized::.ctor
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x0A000008  // System.Object::.ctor
  IL_0006: ldarg.0
  IL_0007: ldarg.1
  IL_0008: ldfld 0x04001657  // Recognized::<Kind>k__BackingField
  IL_000D: stfld 0x04001657  // Recognized::<Kind>k__BackingField
  IL_0012: ldarg.0
  IL_0013: ldarg.1
  IL_0014: ldfld 0x04001658  // Recognized::<Suffix>k__BackingField
  IL_0019: stfld 0x04001658  // Recognized::<Suffix>k__BackingField
  IL_001E: ldarg.0
  IL_001F: ldarg.1
  IL_0020: ldfld 0x04001659  // Recognized::<Value>k__BackingField
  IL_0025: stfld 0x04001659  // Recognized::<Value>k__BackingField
  IL_002A: ldarg.0
  IL_002B: ldarg.1
  IL_002C: ldfld 0x0400165A  // Recognized::<Dice>k__BackingField
  IL_0031: stfld 0x0400165A  // Recognized::<Dice>k__BackingField
  IL_0036: ret
.end

.method 0x0600196B Recognized::Deconstruct
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: ldarg.0
  IL_0002: call 0x0600195A  // Recognized::get_Kind
  IL_0007: stind.ref
  IL_0008: ldarg.2
  IL_0009: ldarg.0
  IL_000A: call 0x0600195C  // Recognized::get_Suffix
  IL_000F: stind.ref
  IL_0010: ldarg.3
  IL_0011: ldarg.0
  IL_0012: call 0x0600195E  // Recognized::get_Value
  IL_0017: stind.i4
  IL_0018: ldarg.s 4
  IL_001A: ldarg.0
  IL_001B: call 0x06001960  // Recognized::get_Dice
  IL_0020: stind.ref
  IL_0021: ret
.end

.method 0x0600196D <>c__DisplayClass2_0::<Inspect>b__0
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: callvirt 0x06001A87  // RuinaModStudio.Services.VisualRule::get_Script
  IL_0006: ldarg.0
  IL_0007: ldfld 0x0400165B  // <>c__DisplayClass2_0::script
  IL_000C: call 0x0A000062  // System.String::op_Equality
  IL_0011: brtrue.s IL_0025
  IL_0013: ldarg.1
  IL_0014: callvirt 0x06001AA5  // RuinaModStudio.Services.VisualRule::get_ClassName
  IL_0019: ldarg.0
  IL_001A: ldfld 0x0400165B  // <>c__DisplayClass2_0::script
  IL_001F: call 0x0A000062  // System.String::op_Equality
  IL_0024: ret
  IL_0025: ldc.i4.1
  IL_0026: ret
.end

.method 0x0600196E <Inspect>d__2::.ctor
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x0A000008  // System.Object::.ctor
  IL_0006: ldarg.0
  IL_0007: ldarg.1
  IL_0008: stfld 0x0400165C  // <Inspect>d__2::<>1__state
  IL_000D: ldarg.0
  IL_000E: call 0x0A0004E5  // System.Environment::get_CurrentManagedThreadId
  IL_0013: stfld 0x0400165E  // <Inspect>d__2::<>l__initialThreadId
  IL_0018: ret
.end

.method 0x0600196F <Inspect>d__2::System.IDisposable.Dispose
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldnull
  IL_0002: stfld 0x04001665  // <Inspect>d__2::<>8__1
  IL_0007: ldarg.0
  IL_0008: ldc.i4.s -2
  IL_000A: stfld 0x0400165C  // <Inspect>d__2::<>1__state
  IL_000F: ret
.end

.method 0x06001970 <Inspect>d__2::MoveNext
.header 0x3013 5 0x11000564
  IL_0000: ldarg.0
  IL_0001: ldfld 0x0400165C  // <Inspect>d__2::<>1__state
  IL_0006: stloc.0
  IL_0007: ldloc.0
  IL_0008: switch IL_0027,IL_005F,IL_0082,IL_0161,IL_01D0,IL_0207
  IL_0025: ldc.i4.0
  IL_0026: ret
  IL_0027: ldarg.0
  IL_0028: ldc.i4.m1
  IL_0029: stfld 0x0400165C  // <Inspect>d__2::<>1__state
  IL_002E: ldarg.0
  IL_002F: newobj 0x0600196C  // <>c__DisplayClass2_0::.ctor
  IL_0034: stfld 0x04001665  // <Inspect>d__2::<>8__1
  IL_0039: ldarg.0
  IL_003A: ldfld 0x0400165F  // <Inspect>d__2::category
  IL_003F: ldstr 0x70002DB4  // "Code"
  IL_0044: call 0x0A000062  // System.String::op_Equality
  IL_0049: brfalse.s IL_0066
  IL_004B: ldarg.0
  IL_004C: ldstr 0x7002B98F  // "代码只会载入草稿。请先检查源码与 DLL 引用，确认可信后再自行编译。"
  IL_0051: stfld 0x0400165D  // <Inspect>d__2::<>2__current
  IL_0056: ldarg.0
  IL_0057: ldc.i4.1
  IL_0058: stfld 0x0400165C  // <Inspect>d__2::<>1__state
  IL_005D: ldc.i4.1
  IL_005E: ret
  IL_005F: ldarg.0
  IL_0060: ldc.i4.m1
  IL_0061: stfld 0x0400165C  // <Inspect>d__2::<>1__state
  IL_0066: ldarg.0
  IL_0067: ldfld 0x04001661  // <Inspect>d__2::project
  IL_006C: brtrue.s IL_008B
  IL_006E: ldarg.0
  IL_006F: ldstr 0x7002B9D7  // "尚未打开工程，无法检查项目依赖。"
  IL_0074: stfld 0x0400165D  // <Inspect>d__2::<>2__current
  IL_0079: ldarg.0
  IL_007A: ldc.i4.2
  IL_007B: stfld 0x0400165C  // <Inspect>d__2::<>1__state
  IL_0080: ldc.i4.1
  IL_0081: ret
  IL_0082: ldarg.0
  IL_0083: ldc.i4.m1
  IL_0084: stfld 0x0400165C  // <Inspect>d__2::<>1__state
  IL_0089: ldc.i4.0
  IL_008A: ret
  IL_008B: ldarg.0
  IL_008C: ldfld 0x04001663  // <Inspect>d__2::fields
  IL_0091: ldstr 0x700032A0  // "Artwork"
  IL_0096: ldloca.s 1
  IL_0098: callvirt 0x0A000385  // ::TryGetValue
  IL_009D: brfalse IL_0168
  IL_00A2: ldloc.1
  IL_00A3: call 0x0A0000F8  // System.String::IsNullOrWhiteSpace
  IL_00A8: brtrue IL_0168
  IL_00AD: ldloc.1
  IL_00AE: callvirt 0x0A000108  // System.String::Trim
  IL_00B3: stloc.3
  IL_00B4: ldarg.0
  IL_00B5: ldfld 0x04001661  // <Inspect>d__2::project
  IL_00BA: ldc.i4.1
  IL_00BB: newarr 0x01000006  // System.String
  IL_00C0: dup
  IL_00C1: ldc.i4.0
  IL_00C2: ldloc.3
  IL_00C3: stelem.ref
  IL_00C4: call 0x06000D22  // RuinaModStudio.Services.ModProjectService::ProjectPath
  IL_00C9: call 0x0A0002AC  // System.IO.File::Exists
  IL_00CE: stloc.s 4
  IL_00D0: ldloc.s 4
  IL_00D2: brtrue.s IL_013E
  IL_00D4: ldloc.3
  IL_00D5: ldc.i4.2
  IL_00D6: newarr 0x01000086  // System.Char
  IL_00DB: dup
  IL_00DC: ldc.i4.0
  IL_00DD: ldc.i4.s 47
  IL_00DF: stelem.i2
  IL_00E0: dup
  IL_00E1: ldc.i4.1
  IL_00E2: ldc.i4.s 92
  IL_00E4: stelem.i2
  IL_00E5: callvirt 0x0A0000F9  // System.String::IndexOfAny
  IL_00EA: ldc.i4.0
  IL_00EB: bge.s IL_013E
  IL_00ED: ldarg.0
  IL_00EE: ldfld 0x04001661  // <Inspect>d__2::project
  IL_00F3: ldc.i4.3
  IL_00F4: newarr 0x01000006  // System.String
  IL_00F9: dup
  IL_00FA: ldc.i4.0
  IL_00FB: ldstr 0x7000361E  // "Resource"
  IL_0100: stelem.ref
  IL_0101: dup
  IL_0102: ldc.i4.1
  IL_0103: ldstr 0x70003630  // "CombatPageArtwork"
  IL_0108: stelem.ref
  IL_0109: dup
  IL_010A: ldc.i4.2
  IL_010B: ldloc.3
  IL_010C: stelem.ref
  IL_010D: call 0x06000D22  // RuinaModStudio.Services.ModProjectService::ProjectPath
  IL_0112: stloc.s 5
  IL_0114: ldloc.s 5
  IL_0116: call 0x0A0002AC  // System.IO.File::Exists
  IL_011B: brtrue.s IL_013B
  IL_011D: ldloc.3
  IL_011E: call 0x0A000697  // System.IO.Path::HasExtension
  IL_0123: brtrue.s IL_0138
  IL_0125: ldloc.s 5
  IL_0127: ldstr 0x70003654  // ".png"
  IL_012C: call 0x0A0000DE  // System.String::Concat
  IL_0131: call 0x0A0002AC  // System.IO.File::Exists
  IL_0136: br.s IL_013C
  IL_0138: ldc.i4.0
  IL_0139: br.s IL_013C
  IL_013B: ldc.i4.1
  IL_013C: stloc.s 4
  IL_013E: ldloc.s 4
  IL_0140: brtrue.s IL_0168
  IL_0142: ldarg.0
  IL_0143: ldstr 0x7002B9F9  // "工程内未找到插图 "
  IL_0148: ldloc.3
  IL_0149: ldstr 0x7002BA0D  // "，请确认是否来自原版或其他 MOD。"
  IL_014E: call 0x0A00016E  // System.String::Concat
  IL_0153: stfld 0x0400165D  // <Inspect>d__2::<>2__current
  IL_0158: ldarg.0
  IL_0159: ldc.i4.3
  IL_015A: stfld 0x0400165C  // <Inspect>d__2::<>1__state
  IL_015F: ldc.i4.1
  IL_0160: ret
  IL_0161: ldarg.0
  IL_0162: ldc.i4.m1
  IL_0163: stfld 0x0400165C  // <Inspect>d__2::<>1__state
  IL_0168: ldarg.0
  IL_0169: ldfld 0x04001663  // <Inspect>d__2::fields
  IL_016E: ldstr 0x70001B7B  // "Script"
  IL_0173: ldarg.0
  IL_0174: ldfld 0x04001665  // <Inspect>d__2::<>8__1
  IL_0179: ldflda 0x0400165B  // <>c__DisplayClass2_0::script
  IL_017E: callvirt 0x0A000385  // ::TryGetValue
  IL_0183: brfalse.s IL_01D7
  IL_0185: ldarg.0
  IL_0186: ldfld 0x04001665  // <Inspect>d__2::<>8__1
  IL_018B: ldfld 0x0400165B  // <>c__DisplayClass2_0::script
  IL_0190: call 0x0A0000F8  // System.String::IsNullOrWhiteSpace
  IL_0195: brtrue.s IL_01D7
  IL_0197: ldarg.0
  IL_0198: ldfld 0x04001661  // <Inspect>d__2::project
  IL_019D: ldloca.s 6
  IL_019F: call 0x06000D50  // RuinaModStudio.Services.ModProjectService::ReadRules
  IL_01A4: ldarg.0
  IL_01A5: ldfld 0x04001665  // <Inspect>d__2::<>8__1
  IL_01AA: ldftn 0x0600196D  // <>c__DisplayClass2_0::<Inspect>b__0
  IL_01B0: newobj 0x0A000449  // ::.ctor
  IL_01B5: call 0x2B000417  // System.Linq.Enumerable::Any
  IL_01BA: brtrue.s IL_01D7
  IL_01BC: ldarg.0
  IL_01BD: ldstr 0x7002BA33  // "本工程可视化规则未匹配该效果，请核对原版索引或脚本 DLL。"
  IL_01C2: stfld 0x0400165D  // <Inspect>d__2::<>2__current
  IL_01C7: ldarg.0
  IL_01C8: ldc.i4.4
  IL_01C9: stfld 0x0400165C  // <Inspect>d__2::<>1__state
  IL_01CE: ldc.i4.1
  IL_01CF: ret
  IL_01D0: ldarg.0
  IL_01D1: ldc.i4.m1
  IL_01D2: stfld 0x0400165C  // <Inspect>d__2::<>1__state
  IL_01D7: ldarg.0
  IL_01D8: ldfld 0x04001663  // <Inspect>d__2::fields
  IL_01DD: ldstr 0x700033C6  // "Passives"
  IL_01E2: ldloca.s 2
  IL_01E4: callvirt 0x0A000385  // ::TryGetValue
  IL_01E9: brfalse.s IL_020E
  IL_01EB: ldloc.2
  IL_01EC: call 0x0A0000F8  // System.String::IsNullOrWhiteSpace
  IL_01F1: brtrue.s IL_020E
  IL_01F3: ldarg.0
  IL_01F4: ldstr 0x7002BA71  // "核心书页含被动引用，请在写入后运行工程检查以确认来源和 ID。"
  IL_01F9: stfld 0x0400165D  // <Inspect>d__2::<>2__current
  IL_01FE: ldarg.0
  IL_01FF: ldc.i4.5
  IL_0200: stfld 0x0400165C  // <Inspect>d__2::<>1__state
  IL_0205: ldc.i4.1
  IL_0206: ret
  IL_0207: ldarg.0
  IL_0208: ldc.i4.m1
  IL_0209: stfld 0x0400165C  // <Inspect>d__2::<>1__state
  IL_020E: ldc.i4.0
  IL_020F: ret
.end

.method 0x06001971 <Inspect>d__2::System.Collections.Generic.IEnumerator<System.String>.get_Current
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x0400165D  // <Inspect>d__2::<>2__current
  IL_0006: ret
.end

.method 0x06001974 <Inspect>d__2::System.Collections.Generic.IEnumerable<System.String>.GetEnumerator
.header 0x3013 2 0x11000565
  IL_0000: ldarg.0
  IL_0001: ldfld 0x0400165C  // <Inspect>d__2::<>1__state
  IL_0006: ldc.i4.s -2
  IL_0008: bne.un.s IL_0022
  IL_000A: ldarg.0
  IL_000B: ldfld 0x0400165E  // <Inspect>d__2::<>l__initialThreadId
  IL_0010: call 0x0A0004E5  // System.Environment::get_CurrentManagedThreadId
  IL_0015: bne.un.s IL_0022
  IL_0017: ldarg.0
  IL_0018: ldc.i4.0
  IL_0019: stfld 0x0400165C  // <Inspect>d__2::<>1__state
  IL_001E: ldarg.0
  IL_001F: stloc.0
  IL_0020: br.s IL_0029
  IL_0022: ldc.i4.0
  IL_0023: newobj 0x0600196E  // <Inspect>d__2::.ctor
  IL_0028: stloc.0
  IL_0029: ldloc.0
  IL_002A: ldarg.0
  IL_002B: ldfld 0x04001662  // <Inspect>d__2::<>3__project
  IL_0030: stfld 0x04001661  // <Inspect>d__2::project
  IL_0035: ldloc.0
  IL_0036: ldarg.0
  IL_0037: ldfld 0x04001660  // <Inspect>d__2::<>3__category
  IL_003C: stfld 0x0400165F  // <Inspect>d__2::category
  IL_0041: ldloc.0
  IL_0042: ldarg.0
  IL_0043: ldfld 0x04001664  // <Inspect>d__2::<>3__fields
  IL_0048: stfld 0x04001663  // <Inspect>d__2::fields
  IL_004D: ldloc.0
  IL_004E: ret
.end

.method 0x06001975 <Inspect>d__2::System.Collections.IEnumerable.GetEnumerator
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x06001974  // <Inspect>d__2::System.Collections.Generic.IEnumerable<System.String>.GetEnumerator
  IL_0006: ret
.end
