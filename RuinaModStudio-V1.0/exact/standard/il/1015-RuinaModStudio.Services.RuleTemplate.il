
.method 0x06001800 RuinaModStudio.Services.RuleTemplate::.ctor
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x040015BB  // RuinaModStudio.Services.RuleTemplate::<Format>k__BackingField
  IL_0007: ldarg.0
  IL_0008: ldarg.2
  IL_0009: stfld 0x040015BC  // RuinaModStudio.Services.RuleTemplate::<Rule>k__BackingField
  IL_000E: ldarg.0
  IL_000F: ldarg.3
  IL_0010: stfld 0x040015BD  // RuinaModStudio.Services.RuleTemplate::<Dependencies>k__BackingField
  IL_0015: ldarg.0
  IL_0016: call 0x0A000008  // System.Object::.ctor
  IL_001B: ret
.end

.method 0x06001801 RuinaModStudio.Services.RuleTemplate::get_EqualityContract
.header 0x2 8 0x0
  IL_0000: ldtoken 0x020003F7  // RuinaModStudio.Services.RuleTemplate
  IL_0005: call 0x0A000083  // System.Type::GetTypeFromHandle
  IL_000A: ret
.end

.method 0x06001802 RuinaModStudio.Services.RuleTemplate::get_Format
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x040015BB  // RuinaModStudio.Services.RuleTemplate::<Format>k__BackingField
  IL_0006: ret
.end

.method 0x06001803 RuinaModStudio.Services.RuleTemplate::set_Format
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x040015BB  // RuinaModStudio.Services.RuleTemplate::<Format>k__BackingField
  IL_0007: ret
.end

.method 0x06001804 RuinaModStudio.Services.RuleTemplate::get_Rule
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x040015BC  // RuinaModStudio.Services.RuleTemplate::<Rule>k__BackingField
  IL_0006: ret
.end

.method 0x06001805 RuinaModStudio.Services.RuleTemplate::set_Rule
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x040015BC  // RuinaModStudio.Services.RuleTemplate::<Rule>k__BackingField
  IL_0007: ret
.end

.method 0x06001806 RuinaModStudio.Services.RuleTemplate::get_Dependencies
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x040015BD  // RuinaModStudio.Services.RuleTemplate::<Dependencies>k__BackingField
  IL_0006: ret
.end

.method 0x06001807 RuinaModStudio.Services.RuleTemplate::set_Dependencies
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x040015BD  // RuinaModStudio.Services.RuleTemplate::<Dependencies>k__BackingField
  IL_0007: ret
.end

.method 0x06001808 RuinaModStudio.Services.RuleTemplate::References
.header 0x3013 3 0x0
  IL_0000: ldarg.0
  IL_0001: callvirt 0x06001AA6  // RuinaModStudio.Services.VisualRule::Nodes
  IL_0006: call 0x060012A3  // RuinaModStudio.Services.FlowNode::Flatten
  IL_000B: ldsfld 0x040015C0  // <>c::<>9__16_0
  IL_0010: dup
  IL_0011: brtrue.s IL_002A
  IL_0013: pop
  IL_0014: ldsfld 0x040015BF  // <>c::<>9
  IL_0019: ldftn 0x0600181A  // <>c::<References>b__16_0
  IL_001F: newobj 0x0A000668  // ::.ctor
  IL_0024: dup
  IL_0025: stsfld 0x040015C0  // <>c::<>9__16_0
  IL_002A: call 0x2B000427  // System.Linq.Enumerable::Where
  IL_002F: ldsfld 0x040015C1  // <>c::<>9__16_1
  IL_0034: dup
  IL_0035: brtrue.s IL_004E
  IL_0037: pop
  IL_0038: ldsfld 0x040015BF  // <>c::<>9
  IL_003D: ldftn 0x0600181B  // <>c::<References>b__16_1
  IL_0043: newobj 0x0A000B6A  // ::.ctor
  IL_0048: dup
  IL_0049: stsfld 0x040015C1  // <>c::<>9__16_1
  IL_004E: call 0x2B0005AC  // System.Linq.Enumerable::Select
  IL_0053: call 0x2B00021A  // System.Linq.Enumerable::Distinct
  IL_0058: ret
.end

.method 0x06001809 RuinaModStudio.Services.RuleTemplate::Capture
.header 0x3013 5 0x1100053c
  IL_0000: newobj 0x0600181E  // <>c__DisplayClass17_0::.ctor
  IL_0005: stloc.0
  IL_0006: ldloc.0
  IL_0007: ldarg.0
  IL_0008: call 0x06001808  // RuinaModStudio.Services.RuleTemplate::References
  IL_000D: call 0x2B000092  // System.Linq.Enumerable::ToHashSet
  IL_0012: stfld 0x040015C4  // <>c__DisplayClass17_0::names
  IL_0017: ldc.i4.1
  IL_0018: ldarg.0
  IL_0019: ldarg.1
  IL_001A: ldloc.0
  IL_001B: ldftn 0x0600181F  // <>c__DisplayClass17_0::<Capture>b__0
  IL_0021: newobj 0x0A000449  // ::.ctor
  IL_0026: call 0x2B00012A  // System.Linq.Enumerable::Where
  IL_002B: call 0x2B000561  // System.Linq.Enumerable::ToArray
  IL_0030: newobj 0x06001800  // RuinaModStudio.Services.RuleTemplate::.ctor
  IL_0035: dup
  IL_0036: callvirt 0x0600180A  // RuinaModStudio.Services.RuleTemplate::Validate
  IL_003B: ret
.end

.method 0x0600180A RuinaModStudio.Services.RuleTemplate::Validate
.header 0x3013 4 0x1100053d
  IL_0000: ldarg.0
  IL_0001: call 0x06001802  // RuinaModStudio.Services.RuleTemplate::get_Format
  IL_0006: ldc.i4.1
  IL_0007: bne.un.s IL_005E
  IL_0009: ldarg.0
  IL_000A: call 0x06001804  // RuinaModStudio.Services.RuleTemplate::get_Rule
  IL_000F: ldnull
  IL_0010: call 0x06001AAF  // RuinaModStudio.Services.VisualRule::op_Equality
  IL_0015: brtrue.s IL_005E
  IL_0017: ldarg.0
  IL_0018: call 0x06001804  // RuinaModStudio.Services.RuleTemplate::get_Rule
  IL_001D: callvirt 0x06001A99  // RuinaModStudio.Services.VisualRule::get_Status
  IL_0022: ldnull
  IL_0023: call 0x060017F4  // RuinaModStudio.Services.RuleStatus::op_Inequality
  IL_0028: brtrue.s IL_005E
  IL_002A: ldarg.0
  IL_002B: call 0x06001806  // RuinaModStudio.Services.RuleTemplate::get_Dependencies
  IL_0030: brfalse.s IL_005E
  IL_0032: ldarg.0
  IL_0033: call 0x06001806  // RuinaModStudio.Services.RuleTemplate::get_Dependencies
  IL_0038: ldsfld 0x040015C2  // <>c::<>9__18_0
  IL_003D: dup
  IL_003E: brtrue.s IL_0057
  IL_0040: pop
  IL_0041: ldsfld 0x040015BF  // <>c::<>9
  IL_0046: ldftn 0x0600181C  // <>c::<Validate>b__18_0
  IL_004C: newobj 0x0A000449  // ::.ctor
  IL_0051: dup
  IL_0052: stsfld 0x040015C2  // <>c::<>9__18_0
  IL_0057: call 0x2B000417  // System.Linq.Enumerable::Any
  IL_005C: brfalse.s IL_0069
  IL_005E: ldstr 0x7002AC0A  // "规则模板格式不正确。"
  IL_0063: newobj 0x0A0001F7  // System.IO.InvalidDataException::.ctor
  IL_0068: throw
  IL_0069: ldarg.0
  IL_006A: call 0x06001804  // RuinaModStudio.Services.RuleTemplate::get_Rule
  IL_006F: stloc.0
  IL_0070: ldarg.0
  IL_0071: call 0x06001806  // RuinaModStudio.Services.RuleTemplate::get_Dependencies
  IL_0076: stloc.1
  IL_0077: ldc.i4.0
  IL_0078: stloc.2
  IL_0079: ldc.i4.1
  IL_007A: ldloc.1
  IL_007B: ldlen
  IL_007C: conv.i4
  IL_007D: add
  IL_007E: newarr 0x02000449  // RuinaModStudio.Services.VisualRule
  IL_0083: stloc.3
  IL_0084: ldloc.3
  IL_0085: ldloc.2
  IL_0086: ldloc.0
  IL_0087: stelem.ref
  IL_0088: ldloc.2
  IL_0089: ldc.i4.1
  IL_008A: add
  IL_008B: stloc.2
  IL_008C: ldloca.s 4
  IL_008E: ldloc.1
  IL_008F: call 0x0A000CC1  // ::.ctor
  IL_0094: ldloca.s 4
  IL_0096: ldloc.3
  IL_0097: newobj 0x0A00066B  // ::.ctor
  IL_009C: stloc.s 5
  IL_009E: ldloca.s 5
  IL_00A0: ldloc.2
  IL_00A1: ldloca.s 4
  IL_00A3: call 0x0A000CC2  // ::get_Length
  IL_00A8: call 0x0A00066D  // ::Slice
  IL_00AD: call 0x0A000CC3  // ::CopyTo
  IL_00B2: ldloc.2
  IL_00B3: ldloca.s 4
  IL_00B5: call 0x0A000CC2  // ::get_Length
  IL_00BA: add
  IL_00BB: stloc.2
  IL_00BC: ldloc.3
  IL_00BD: newobj 0x0A00066F  // ::.ctor
  IL_00C2: call 0x06000D51  // RuinaModStudio.Services.ModProjectService::ValidateRules
  IL_00C7: ldarg.0
  IL_00C8: call 0x06001804  // RuinaModStudio.Services.RuleTemplate::get_Rule
  IL_00CD: call 0x06001808  // RuinaModStudio.Services.RuleTemplate::References
  IL_00D2: call 0x2B000092  // System.Linq.Enumerable::ToHashSet
  IL_00D7: ldarg.0
  IL_00D8: call 0x06001806  // RuinaModStudio.Services.RuleTemplate::get_Dependencies
  IL_00DD: ldsfld 0x040015C3  // <>c::<>9__18_1
  IL_00E2: dup
  IL_00E3: brtrue.s IL_00FC
  IL_00E5: pop
  IL_00E6: ldsfld 0x040015BF  // <>c::<>9
  IL_00EB: ldftn 0x0600181D  // <>c::<Validate>b__18_1
  IL_00F1: newobj 0x0A000415  // ::.ctor
  IL_00F6: dup
  IL_00F7: stsfld 0x040015C3  // <>c::<>9__18_1
  IL_00FC: call 0x2B000108  // System.Linq.Enumerable::Select
  IL_0101: callvirt 0x0A000285  // ::SetEquals
  IL_0106: brtrue.s IL_0113
  IL_0108: ldstr 0x7002AC20  // "模板中的依赖与实际使用的状态不一致。"
  IL_010D: newobj 0x0A0001F7  // System.IO.InvalidDataException::.ctor
  IL_0112: throw
  IL_0113: ret
.end

.method 0x0600180B RuinaModStudio.Services.RuleTemplate::Write
.header 0x3013 5 0x1100053e
  IL_0000: newobj 0x06001820  // <>c__DisplayClass19_0::.ctor
  IL_0005: stloc.0
  IL_0006: ldarg.0
  IL_0007: call 0x0600180A  // RuinaModStudio.Services.RuleTemplate::Validate
  IL_000C: ldarg.1
  IL_000D: ldstr 0x70016782  // ".rms-rule"
  IL_0012: ldc.i4.5
  IL_0013: callvirt 0x0A000354  // System.String::EndsWith
  IL_0018: brtrue.s IL_0025
  IL_001A: ldstr 0x7002AC46  // "请使用 .rms-rule 扩展名。"
  IL_001F: newobj 0x0A00031A  // System.IO.IOException::.ctor
  IL_0024: throw
  IL_0025: ldloc.0
  IL_0026: ldarg.0
  IL_0027: newobj 0x0A000A03  // System.Text.Json.JsonSerializerOptions::.ctor
  IL_002C: dup
  IL_002D: ldc.i4.1
  IL_002E: callvirt 0x0A0000FD  // System.Text.Json.JsonSerializerOptions::set_WriteIndented
  IL_0033: call 0x2B000603  // System.Text.Json.JsonSerializer::SerializeToUtf8Bytes
  IL_0038: stfld 0x040015C5  // <>c__DisplayClass19_0::buffer
  IL_003D: ldloc.0
  IL_003E: ldfld 0x040015C5  // <>c__DisplayClass19_0::buffer
  IL_0043: ldlen
  IL_0044: conv.i4
  IL_0045: ldc.i4 2097152
  IL_004A: ble.s IL_0057
  IL_004C: ldstr 0x7002AC6C  // "模板超过 2 MiB。"
  IL_0051: newobj 0x0A0001F7  // System.IO.InvalidDataException::.ctor
  IL_0056: throw
  IL_0057: ldarg.1
  IL_0058: ldloc.0
  IL_0059: ldftn 0x06001821  // <>c__DisplayClass19_0::<Write>b__0
  IL_005F: newobj 0x0A0002FE  // ::.ctor
  IL_0064: ldc.i4.1
  IL_0065: call 0x0600197C  // RuinaModStudio.Services.UserDataFile::Write
  IL_006A: ret
.end

.method 0x0600180C RuinaModStudio.Services.RuleTemplate::Read
.header 0x301b 3 0x1100053f
  IL_0000: ldarg.0
  IL_0001: call 0x0A0002FD  // System.IO.File::OpenRead
  IL_0006: stloc.0
  IL_0007: ldloc.0
  IL_0008: callvirt 0x0A0008F7  // System.IO.Stream::get_Length
  IL_000D: stloc.2
  IL_000E: ldloc.2
  IL_000F: ldc.i4.0
  IL_0010: conv.i8
  IL_0011: ble.s IL_001C
  IL_0013: ldloc.2
  IL_0014: ldc.i4 2097152
  IL_0019: conv.i8
  IL_001A: ble.s IL_0020
  IL_001C: ldc.i4.1
  IL_001D: stloc.3
  IL_001E: br.s IL_0022
  IL_0020: ldc.i4.0
  IL_0021: stloc.3
  IL_0022: ldloc.3
  IL_0023: brfalse.s IL_0030
  IL_0025: ldstr 0x7002AC84  // "模板为空或超过 2 MiB。"
  IL_002A: newobj 0x0A0001F7  // System.IO.InvalidDataException::.ctor
  IL_002F: throw
  IL_0030: ldloc.0
  IL_0031: ldloca.s 4
  IL_0033: initobj 0x010001C8  // System.Text.Json.JsonDocumentOptions
  IL_0039: ldloca.s 4
  IL_003B: ldc.i4.0
  IL_003C: call 0x0A000CDB  // System.Text.Json.JsonDocumentOptions::set_AllowDuplicateProperties
  IL_0041: ldloca.s 4
  IL_0043: ldc.i4.s 24
  IL_0045: call 0x0A000CDC  // System.Text.Json.JsonDocumentOptions::set_MaxDepth
  IL_004A: ldloc.s 4
  IL_004C: call 0x0A000CDD  // System.Text.Json.JsonDocument::Parse
  IL_0051: stloc.1
  IL_0052: ldloc.1
  IL_0053: callvirt 0x0A00091E  // System.Text.Json.JsonDocument::get_RootElement
  IL_0058: ldnull
  IL_0059: call 0x2B000604  // System.Text.Json.JsonSerializer::Deserialize
  IL_005E: dup
  IL_005F: brtrue.s IL_006D
  IL_0061: pop
  IL_0062: ldstr 0x7002ACA2  // "规则模板为空。"
  IL_0067: newobj 0x0A0001F7  // System.IO.InvalidDataException::.ctor
  IL_006C: throw
  IL_006D: dup
  IL_006E: callvirt 0x0600180A  // RuinaModStudio.Services.RuleTemplate::Validate
  IL_0073: stloc.s 5
  IL_0075: leave.s IL_008B
  IL_0077: ldloc.1
  IL_0078: brfalse.s IL_0080
  IL_007A: ldloc.1
  IL_007B: callvirt 0x0A00005F  // System.IDisposable::Dispose
  IL_0080: endfinally
  IL_0081: ldloc.0
  IL_0082: brfalse.s IL_008A
  IL_0084: ldloc.0
  IL_0085: callvirt 0x0A00005F  // System.IDisposable::Dispose
  IL_008A: endfinally
  IL_008B: ldloc.s 5
  IL_008D: ret
.eh.small 2 82 37 119 10 0
.eh.small 2 7 122 129 10 0
.end

.method 0x0600180D RuinaModStudio.Services.RuleTemplate::Plan
.header 0x3013 4 0x11000540
  IL_0000: ldarg.0
  IL_0001: call 0x0600180A  // RuinaModStudio.Services.RuleTemplate::Validate
  IL_0006: ldarg.1
  IL_0007: call 0x2B00012B  // System.Linq.Enumerable::ToList
  IL_000C: stloc.0
  IL_000D: ldarg.0
  IL_000E: call 0x06001806  // RuinaModStudio.Services.RuleTemplate::get_Dependencies
  IL_0013: stloc.1
  IL_0014: ldc.i4.0
  IL_0015: stloc.2
  IL_0016: br.s IL_008D
  IL_0018: newobj 0x06001822  // <>c__DisplayClass21_0::.ctor
  IL_001D: stloc.3
  IL_001E: ldloc.3
  IL_001F: ldloc.1
  IL_0020: ldloc.2
  IL_0021: ldelem.ref
  IL_0022: stfld 0x040015C6  // <>c__DisplayClass21_0::status
  IL_0027: ldloc.0
  IL_0028: ldloc.3
  IL_0029: ldftn 0x06001823  // <>c__DisplayClass21_0::<Plan>b__0
  IL_002F: newobj 0x0A000449  // ::.ctor
  IL_0034: call 0x2B000129  // System.Linq.Enumerable::FirstOrDefault
  IL_0039: stloc.s 4
  IL_003B: ldloc.s 4
  IL_003D: ldnull
  IL_003E: call 0x06001AAF  // RuinaModStudio.Services.VisualRule::op_Equality
  IL_0043: brfalse.s IL_0053
  IL_0045: ldloc.0
  IL_0046: ldloc.3
  IL_0047: ldfld 0x040015C6  // <>c__DisplayClass21_0::status
  IL_004C: callvirt 0x0A00066A  // ::Add
  IL_0051: br.s IL_0089
  IL_0053: ldloc.s 4
  IL_0055: ldnull
  IL_0056: call 0x2B00015D  // System.Text.Json.JsonSerializer::Serialize
  IL_005B: ldloc.3
  IL_005C: ldfld 0x040015C6  // <>c__DisplayClass21_0::status
  IL_0061: ldnull
  IL_0062: call 0x2B00015D  // System.Text.Json.JsonSerializer::Serialize
  IL_0067: call 0x0A0002BE  // System.String::op_Inequality
  IL_006C: brfalse.s IL_0089
  IL_006E: ldstr 0x7002ACB2  // "状态标识冲突，已保留原工程的 "
  IL_0073: ldloc.3
  IL_0074: ldfld 0x040015C6  // <>c__DisplayClass21_0::status
  IL_0079: callvirt 0x06001A87  // RuinaModStudio.Services.VisualRule::get_Script
  IL_007E: call 0x0A0000DE  // System.String::Concat
  IL_0083: newobj 0x0A0001F7  // System.IO.InvalidDataException::.ctor
  IL_0088: throw
  IL_0089: ldloc.2
  IL_008A: ldc.i4.1
  IL_008B: add
  IL_008C: stloc.2
  IL_008D: ldloc.2
  IL_008E: ldloc.1
  IL_008F: ldlen
  IL_0090: conv.i4
  IL_0091: blt.s IL_0018
  IL_0093: ldarg.0
  IL_0094: call 0x06001804  // RuinaModStudio.Services.RuleTemplate::get_Rule
  IL_0099: callvirt 0x06001AA7  // RuinaModStudio.Services.VisualRule::get_HasCode
  IL_009E: brfalse.s IL_00BE
  IL_00A0: ldarg.2
  IL_00A1: ldarg.0
  IL_00A2: call 0x06001804  // RuinaModStudio.Services.RuleTemplate::get_Rule
  IL_00A7: callvirt 0x06001A87  // RuinaModStudio.Services.VisualRule::get_Script
  IL_00AC: call 0x0A0002BE  // System.String::op_Inequality
  IL_00B1: brfalse.s IL_00BE
  IL_00B3: ldstr 0x7002ACD2  // "含手写代码的模板须保留标识，以免脚本内部的名称引用失效。"
  IL_00B8: newobj 0x0A0001F7  // System.IO.InvalidDataException::.ctor
  IL_00BD: throw
  IL_00BE: ldloc.0
  IL_00BF: ldarg.0
  IL_00C0: call 0x06001804  // RuinaModStudio.Services.RuleTemplate::get_Rule
  IL_00C5: callvirt 0x06001AB3  // RuinaModStudio.Services.VisualRule::<Clone>$
  IL_00CA: dup
  IL_00CB: ldarg.2
  IL_00CC: callvirt 0x06001A88  // RuinaModStudio.Services.VisualRule::set_Script
  IL_00D1: callvirt 0x0A00066A  // ::Add
  IL_00D6: ldloc.0
  IL_00D7: call 0x06000D51  // RuinaModStudio.Services.ModProjectService::ValidateRules
  IL_00DC: ldloc.0
  IL_00DD: ret
.end

.method 0x0600180E RuinaModStudio.Services.RuleTemplate::ToString
.header 0x3013 2 0x1100001c
  IL_0000: newobj 0x0A000174  // System.Text.StringBuilder::.ctor
  IL_0005: stloc.0
  IL_0006: ldloc.0
  IL_0007: ldstr 0x7002AD0C  // "RuleTemplate"
  IL_000C: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0011: pop
  IL_0012: ldloc.0
  IL_0013: ldstr 0x7000189D  // " { "
  IL_0018: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_001D: pop
  IL_001E: ldarg.0
  IL_001F: ldloc.0
  IL_0020: call 0x0600180F  // RuinaModStudio.Services.RuleTemplate::PrintMembers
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

.method 0x0600180F RuinaModStudio.Services.RuleTemplate::PrintMembers
.header 0x3013 2 0x11000020
  IL_0000: call 0x0A000177  // System.Runtime.CompilerServices.RuntimeHelpers::EnsureSufficientExecutionStack
  IL_0005: ldarg.1
  IL_0006: ldstr 0x7001F596  // "Format = "
  IL_000B: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0010: pop
  IL_0011: ldarg.1
  IL_0012: ldarg.0
  IL_0013: call 0x06001802  // RuinaModStudio.Services.RuleTemplate::get_Format
  IL_0018: stloc.0
  IL_0019: ldloca.s 0
  IL_001B: constrained. 0x01000071  // System.Int32
  IL_0021: callvirt 0x0A00001C  // System.Object::ToString
  IL_0026: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_002B: pop
  IL_002C: ldarg.1
  IL_002D: ldstr 0x7002AD26  // ", Rule = "
  IL_0032: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0037: pop
  IL_0038: ldarg.1
  IL_0039: ldarg.0
  IL_003A: call 0x06001804  // RuinaModStudio.Services.RuleTemplate::get_Rule
  IL_003F: callvirt 0x0A000178  // System.Text.StringBuilder::Append
  IL_0044: pop
  IL_0045: ldarg.1
  IL_0046: ldstr 0x7002AD3A  // ", Dependencies = "
  IL_004B: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0050: pop
  IL_0051: ldarg.1
  IL_0052: ldarg.0
  IL_0053: call 0x06001806  // RuinaModStudio.Services.RuleTemplate::get_Dependencies
  IL_0058: callvirt 0x0A000178  // System.Text.StringBuilder::Append
  IL_005D: pop
  IL_005E: ldc.i4.1
  IL_005F: ret
.end

.method 0x06001810 RuinaModStudio.Services.RuleTemplate::op_Inequality
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: call 0x06001811  // RuinaModStudio.Services.RuleTemplate::op_Equality
  IL_0007: ldc.i4.0
  IL_0008: ceq
  IL_000A: ret
.end

.method 0x06001811 RuinaModStudio.Services.RuleTemplate::op_Equality
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: beq.s IL_0011
  IL_0004: ldarg.0
  IL_0005: brfalse.s IL_000F
  IL_0007: ldarg.0
  IL_0008: ldarg.1
  IL_0009: callvirt 0x06001814  // RuinaModStudio.Services.RuleTemplate::Equals
  IL_000E: ret
  IL_000F: ldc.i4.0
  IL_0010: ret
  IL_0011: ldc.i4.1
  IL_0012: ret
.end

.method 0x06001812 RuinaModStudio.Services.RuleTemplate::GetHashCode
.header 0x3013 3 0x0
  IL_0000: call 0x0A000179  // ::get_Default
  IL_0005: ldarg.0
  IL_0006: call 0x06001801  // RuinaModStudio.Services.RuleTemplate::get_EqualityContract
  IL_000B: callvirt 0x0A00017A  // ::GetHashCode
  IL_0010: ldc.i4 -1521134295
  IL_0015: mul
  IL_0016: call 0x0A0008B6  // ::get_Default
  IL_001B: ldarg.0
  IL_001C: ldfld 0x040015BB  // RuinaModStudio.Services.RuleTemplate::<Format>k__BackingField
  IL_0021: callvirt 0x0A0008B7  // ::GetHashCode
  IL_0026: add
  IL_0027: ldc.i4 -1521134295
  IL_002C: mul
  IL_002D: call 0x0A000CDF  // ::get_Default
  IL_0032: ldarg.0
  IL_0033: ldfld 0x040015BC  // RuinaModStudio.Services.RuleTemplate::<Rule>k__BackingField
  IL_0038: callvirt 0x0A000CE0  // ::GetHashCode
  IL_003D: add
  IL_003E: ldc.i4 -1521134295
  IL_0043: mul
  IL_0044: call 0x0A000CE1  // ::get_Default
  IL_0049: ldarg.0
  IL_004A: ldfld 0x040015BD  // RuinaModStudio.Services.RuleTemplate::<Dependencies>k__BackingField
  IL_004F: callvirt 0x0A000CE2  // ::GetHashCode
  IL_0054: add
  IL_0055: ret
.end

.method 0x06001813 RuinaModStudio.Services.RuleTemplate::Equals
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: isinst 0x020003F7  // RuinaModStudio.Services.RuleTemplate
  IL_0007: call 0x06001814  // RuinaModStudio.Services.RuleTemplate::Equals
  IL_000C: ret
.end

.method 0x06001814 RuinaModStudio.Services.RuleTemplate::Equals
.header 0x3013 3 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: beq.s IL_0063
  IL_0004: ldarg.1
  IL_0005: brfalse.s IL_0061
  IL_0007: ldarg.0
  IL_0008: call 0x06001801  // RuinaModStudio.Services.RuleTemplate::get_EqualityContract
  IL_000D: ldarg.1
  IL_000E: callvirt 0x06001801  // RuinaModStudio.Services.RuleTemplate::get_EqualityContract
  IL_0013: call 0x0A00017F  // System.Type::op_Equality
  IL_0018: brfalse.s IL_0061
  IL_001A: call 0x0A0008B6  // ::get_Default
  IL_001F: ldarg.0
  IL_0020: ldfld 0x040015BB  // RuinaModStudio.Services.RuleTemplate::<Format>k__BackingField
  IL_0025: ldarg.1
  IL_0026: ldfld 0x040015BB  // RuinaModStudio.Services.RuleTemplate::<Format>k__BackingField
  IL_002B: callvirt 0x0A0008BB  // ::Equals
  IL_0030: brfalse.s IL_0061
  IL_0032: call 0x0A000CDF  // ::get_Default
  IL_0037: ldarg.0
  IL_0038: ldfld 0x040015BC  // RuinaModStudio.Services.RuleTemplate::<Rule>k__BackingField
  IL_003D: ldarg.1
  IL_003E: ldfld 0x040015BC  // RuinaModStudio.Services.RuleTemplate::<Rule>k__BackingField
  IL_0043: callvirt 0x0A000CE3  // ::Equals
  IL_0048: brfalse.s IL_0061
  IL_004A: call 0x0A000CE1  // ::get_Default
  IL_004F: ldarg.0
  IL_0050: ldfld 0x040015BD  // RuinaModStudio.Services.RuleTemplate::<Dependencies>k__BackingField
  IL_0055: ldarg.1
  IL_0056: ldfld 0x040015BD  // RuinaModStudio.Services.RuleTemplate::<Dependencies>k__BackingField
  IL_005B: callvirt 0x0A000CE4  // ::Equals
  IL_0060: ret
  IL_0061: ldc.i4.0
  IL_0062: ret
  IL_0063: ldc.i4.1
  IL_0064: ret
.end

.method 0x06001815 RuinaModStudio.Services.RuleTemplate::<Clone>$
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: newobj 0x06001816  // RuinaModStudio.Services.RuleTemplate::.ctor
  IL_0006: ret
.end

.method 0x06001816 RuinaModStudio.Services.RuleTemplate::.ctor
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x0A000008  // System.Object::.ctor
  IL_0006: ldarg.0
  IL_0007: ldarg.1
  IL_0008: ldfld 0x040015BB  // RuinaModStudio.Services.RuleTemplate::<Format>k__BackingField
  IL_000D: stfld 0x040015BB  // RuinaModStudio.Services.RuleTemplate::<Format>k__BackingField
  IL_0012: ldarg.0
  IL_0013: ldarg.1
  IL_0014: ldfld 0x040015BC  // RuinaModStudio.Services.RuleTemplate::<Rule>k__BackingField
  IL_0019: stfld 0x040015BC  // RuinaModStudio.Services.RuleTemplate::<Rule>k__BackingField
  IL_001E: ldarg.0
  IL_001F: ldarg.1
  IL_0020: ldfld 0x040015BD  // RuinaModStudio.Services.RuleTemplate::<Dependencies>k__BackingField
  IL_0025: stfld 0x040015BD  // RuinaModStudio.Services.RuleTemplate::<Dependencies>k__BackingField
  IL_002A: ret
.end

.method 0x06001817 RuinaModStudio.Services.RuleTemplate::Deconstruct
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: ldarg.0
  IL_0002: call 0x06001802  // RuinaModStudio.Services.RuleTemplate::get_Format
  IL_0007: stind.i4
  IL_0008: ldarg.2
  IL_0009: ldarg.0
  IL_000A: call 0x06001804  // RuinaModStudio.Services.RuleTemplate::get_Rule
  IL_000F: stind.ref
  IL_0010: ldarg.3
  IL_0011: ldarg.0
  IL_0012: call 0x06001806  // RuinaModStudio.Services.RuleTemplate::get_Dependencies
  IL_0017: stind.ref
  IL_0018: ret
.end

.method 0x06001818 <>c::.cctor
.header 0x2 8 0x0
  IL_0000: newobj 0x06001819  // <>c::.ctor
  IL_0005: stsfld 0x040015BF  // <>c::<>9
  IL_000A: ret
.end

.method 0x0600181B <>c::<References>b__16_1
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: callvirt 0x0600128B  // RuinaModStudio.Services.FlowNode::get_Arg
  IL_0006: ret
.end

.method 0x0600181C <>c::<Validate>b__18_0
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: brtrue.s IL_0006
  IL_0003: ldnull
  IL_0004: br.s IL_000C
  IL_0006: ldarg.1
  IL_0007: call 0x06001A99  // RuinaModStudio.Services.VisualRule::get_Status
  IL_000C: ldnull
  IL_000D: call 0x060017F5  // RuinaModStudio.Services.RuleStatus::op_Equality
  IL_0012: ret
.end

.method 0x0600181F <>c__DisplayClass17_0::<Capture>b__0
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x040015C4  // <>c__DisplayClass17_0::names
  IL_0006: ldarg.1
  IL_0007: callvirt 0x06001A87  // RuinaModStudio.Services.VisualRule::get_Script
  IL_000C: callvirt 0x0A00024C  // ::Contains
  IL_0011: ret
.end

.method 0x06001821 <>c__DisplayClass19_0::<Write>b__0
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: ldarg.0
  IL_0002: ldfld 0x040015C5  // <>c__DisplayClass19_0::buffer
  IL_0007: call 0x0A00045C  // ::op_Implicit
  IL_000C: callvirt 0x0A000546  // System.IO.Stream::Write
  IL_0011: ret
.end

.method 0x06001823 <>c__DisplayClass21_0::<Plan>b__0
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: callvirt 0x06001A87  // RuinaModStudio.Services.VisualRule::get_Script
  IL_0006: ldarg.0
  IL_0007: ldfld 0x040015C6  // <>c__DisplayClass21_0::status
  IL_000C: callvirt 0x06001A87  // RuinaModStudio.Services.VisualRule::get_Script
  IL_0011: ldc.i4.5
  IL_0012: call 0x0A0000EA  // System.String::Equals
  IL_0017: ret
.end
