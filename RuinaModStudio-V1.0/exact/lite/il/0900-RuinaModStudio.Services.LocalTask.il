
.method 0x0600137D RuinaModStudio.Services.LocalTask::.ctor
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x040013B5  // RuinaModStudio.Services.LocalTask::<Action>k__BackingField
  IL_0007: ldarg.0
  IL_0008: ldarg.2
  IL_0009: stfld 0x040013B6  // RuinaModStudio.Services.LocalTask::<Condition>k__BackingField
  IL_000E: ldarg.0
  IL_000F: call 0x0A000008  // System.Object::.ctor
  IL_0014: ret
.end

.method 0x0600137E RuinaModStudio.Services.LocalTask::get_EqualityContract
.header 0x2 8 0x0
  IL_0000: ldtoken 0x02000384  // RuinaModStudio.Services.LocalTask
  IL_0005: call 0x0A000083  // System.Type::GetTypeFromHandle
  IL_000A: ret
.end

.method 0x0600137F RuinaModStudio.Services.LocalTask::get_Action
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x040013B5  // RuinaModStudio.Services.LocalTask::<Action>k__BackingField
  IL_0006: ret
.end

.method 0x06001380 RuinaModStudio.Services.LocalTask::set_Action
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x040013B5  // RuinaModStudio.Services.LocalTask::<Action>k__BackingField
  IL_0007: ret
.end

.method 0x06001381 RuinaModStudio.Services.LocalTask::get_Condition
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x040013B6  // RuinaModStudio.Services.LocalTask::<Condition>k__BackingField
  IL_0006: ret
.end

.method 0x06001382 RuinaModStudio.Services.LocalTask::set_Condition
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x040013B6  // RuinaModStudio.Services.LocalTask::<Condition>k__BackingField
  IL_0007: ret
.end

.method 0x06001383 RuinaModStudio.Services.LocalTask::Encode
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x06001381  // RuinaModStudio.Services.LocalTask::get_Condition
  IL_0006: ldsfld 0x040013BE  // RuinaModStudio.Services.LocalTask::Conditions
  IL_000B: ldc.i4.0
  IL_000C: ldelem.ref
  IL_000D: call 0x0A000062  // System.String::op_Equality
  IL_0012: brtrue.s IL_002B
  IL_0014: ldarg.0
  IL_0015: call 0x0600137F  // RuinaModStudio.Services.LocalTask::get_Action
  IL_001A: ldstr 0x7000210B  // "|"
  IL_001F: ldarg.0
  IL_0020: call 0x06001381  // RuinaModStudio.Services.LocalTask::get_Condition
  IL_0025: call 0x0A00016E  // System.String::Concat
  IL_002A: ret
  IL_002B: ldarg.0
  IL_002C: call 0x0600137F  // RuinaModStudio.Services.LocalTask::get_Action
  IL_0031: ret
.end

.method 0x06001384 RuinaModStudio.Services.LocalTask::Parse
.header 0x3013 3 0x11000099
  IL_0000: ldarg.0
  IL_0001: ldc.i4.s 124
  IL_0003: ldc.i4.0
  IL_0004: callvirt 0x0A0001F6  // System.String::Split
  IL_0009: stloc.0
  IL_000A: ldloc.0
  IL_000B: ldc.i4.0
  IL_000C: ldelem.ref
  IL_000D: ldloc.0
  IL_000E: ldlen
  IL_000F: conv.i4
  IL_0010: ldc.i4.1
  IL_0011: beq.s IL_0025
  IL_0013: ldloc.0
  IL_0014: ldlen
  IL_0015: conv.i4
  IL_0016: ldc.i4.2
  IL_0017: beq.s IL_0020
  IL_0019: ldstr 0x700012C1  // ""
  IL_001E: br.s IL_002C
  IL_0020: ldloc.0
  IL_0021: ldc.i4.1
  IL_0022: ldelem.ref
  IL_0023: br.s IL_002C
  IL_0025: ldsfld 0x040013BE  // RuinaModStudio.Services.LocalTask::Conditions
  IL_002A: ldc.i4.0
  IL_002B: ldelem.ref
  IL_002C: newobj 0x0600137D  // RuinaModStudio.Services.LocalTask::.ctor
  IL_0031: ret
.end

.method 0x06001385 RuinaModStudio.Services.LocalTask::Validate
.header 0x3013 3 0x1100029d
  IL_0000: ldarg.0
  IL_0001: callvirt 0x0A000B98  // ::get_Count
  IL_0006: brtrue.s IL_0013
  IL_0008: ldstr 0x70026345  // "请先添加步骤。"
  IL_000D: newobj 0x0A0002E9  // System.InvalidOperationException::.ctor
  IL_0012: throw
  IL_0013: ldarg.0
  IL_0014: ldsfld 0x040013C0  // <>c::<>9__21_0
  IL_0019: dup
  IL_001A: brtrue.s IL_0033
  IL_001C: pop
  IL_001D: ldsfld 0x040013BF  // <>c::<>9
  IL_0022: ldftn 0x06001394  // <>c::<Validate>b__21_0
  IL_0028: newobj 0x0A0006A4  // ::.ctor
  IL_002D: dup
  IL_002E: stsfld 0x040013C0  // <>c::<>9__21_0
  IL_0033: call 0x2B0002BD  // System.Linq.Enumerable::Any
  IL_0038: brfalse.s IL_0045
  IL_003A: ldstr 0x70026355  // "有未识别的步骤或条件，请移除后再试。"
  IL_003F: newobj 0x0A0002E9  // System.InvalidOperationException::.ctor
  IL_0044: throw
  IL_0045: ldarg.0
  IL_0046: ldsfld 0x040013C1  // <>c::<>9__21_1
  IL_004B: dup
  IL_004C: brtrue.s IL_0065
  IL_004E: pop
  IL_004F: ldsfld 0x040013BF  // <>c::<>9
  IL_0054: ldftn 0x06001395  // <>c::<Validate>b__21_1
  IL_005A: newobj 0x0A0006A4  // ::.ctor
  IL_005F: dup
  IL_0060: stsfld 0x040013C1  // <>c::<>9__21_1
  IL_0065: call 0x2B0002BD  // System.Linq.Enumerable::Any
  IL_006A: brfalse.s IL_007A
  IL_006C: ldarg.1
  IL_006D: brtrue.s IL_007A
  IL_006F: ldstr 0x7002637B  // "包含当前版本或偏好中不可用的步骤，请移除或先启用对应功能。"
  IL_0074: newobj 0x0A0002E9  // System.InvalidOperationException::.ctor
  IL_0079: throw
  IL_007A: ldarg.0
  IL_007B: ldsfld 0x040013C2  // <>c::<>9__21_2
  IL_0080: dup
  IL_0081: brtrue.s IL_009A
  IL_0083: pop
  IL_0084: ldsfld 0x040013BF  // <>c::<>9
  IL_0089: ldftn 0x06001396  // <>c::<Validate>b__21_2
  IL_008F: newobj 0x0A0006A5  // ::.ctor
  IL_0094: dup
  IL_0095: stsfld 0x040013C2  // <>c::<>9__21_2
  IL_009A: call 0x2B0002BE  // System.Linq.Enumerable::Select
  IL_009F: call 0x2B00020C  // System.Linq.Enumerable::Distinct
  IL_00A4: call 0x2B000102  // System.Linq.Enumerable::Count
  IL_00A9: ldarg.0
  IL_00AA: callvirt 0x0A000B98  // ::get_Count
  IL_00AF: beq.s IL_00BC
  IL_00B1: ldstr 0x700263B7  // "请勿重复安排同一输出步骤。"
  IL_00B6: newobj 0x0A0002E9  // System.InvalidOperationException::.ctor
  IL_00BB: throw
  IL_00BC: ldarg.0
  IL_00BD: ldc.i4.1
  IL_00BE: call 0x2B00059F  // System.Linq.Enumerable::Skip
  IL_00C3: ldsfld 0x040013C3  // <>c::<>9__21_3
  IL_00C8: dup
  IL_00C9: brtrue.s IL_00E2
  IL_00CB: pop
  IL_00CC: ldsfld 0x040013BF  // <>c::<>9
  IL_00D1: ldftn 0x06001397  // <>c::<Validate>b__21_3
  IL_00D7: newobj 0x0A0006A4  // ::.ctor
  IL_00DC: dup
  IL_00DD: stsfld 0x040013C3  // <>c::<>9__21_3
  IL_00E2: call 0x2B0002BD  // System.Linq.Enumerable::Any
  IL_00E7: brtrue.s IL_0118
  IL_00E9: ldarg.0
  IL_00EA: ldc.i4.0
  IL_00EB: callvirt 0x0A000783  // ::get_Item
  IL_00F0: stloc.0
  IL_00F1: ldloc.0
  IL_00F2: brfalse.s IL_0123
  IL_00F4: ldloc.0
  IL_00F5: callvirt 0x0600137F  // RuinaModStudio.Services.LocalTask::get_Action
  IL_00FA: ldstr 0x7000B228  // "保存当前页"
  IL_00FF: call 0x0A000062  // System.String::op_Equality
  IL_0104: brfalse.s IL_0123
  IL_0106: ldloc.0
  IL_0107: callvirt 0x06001381  // RuinaModStudio.Services.LocalTask::get_Condition
  IL_010C: ldstr 0x70010DC5  // "始终"
  IL_0111: call 0x0A000062  // System.String::op_Equality
  IL_0116: brtrue.s IL_0123
  IL_0118: ldstr 0x700263D3  // "保存须放在第一步并选择始终执行。"
  IL_011D: newobj 0x0A0002E9  // System.InvalidOperationException::.ctor
  IL_0122: throw
  IL_0123: ret
.end

.method 0x06001386 RuinaModStudio.Services.LocalTask::Run
.header 0x3013 2 0x110004d3
  IL_0000: ldloca.s 0
  IL_0002: call 0x0A000268  // System.Runtime.CompilerServices.AsyncTaskMethodBuilder::Create
  IL_0007: stfld 0x040013C5  // <Run>d__22::<>t__builder
  IL_000C: ldloca.s 0
  IL_000E: ldarg.0
  IL_000F: stfld 0x040013C6  // <Run>d__22::steps
  IL_0014: ldloca.s 0
  IL_0016: ldarg.1
  IL_0017: stfld 0x040013C7  // <Run>d__22::codeAllowed
  IL_001C: ldloca.s 0
  IL_001E: ldarg.2
  IL_001F: stfld 0x040013C9  // <Run>d__22::matches
  IL_0024: ldloca.s 0
  IL_0026: ldarg.3
  IL_0027: stfld 0x040013CA  // <Run>d__22::run
  IL_002C: ldloca.s 0
  IL_002E: ldarg.s 4
  IL_0030: stfld 0x040013C8  // <Run>d__22::log
  IL_0035: ldloca.s 0
  IL_0037: ldc.i4.m1
  IL_0038: stfld 0x040013C4  // <Run>d__22::<>1__state
  IL_003D: ldloca.s 0
  IL_003F: ldflda 0x040013C5  // <Run>d__22::<>t__builder
  IL_0044: ldloca.s 0
  IL_0046: call 0x2B0005A0  // System.Runtime.CompilerServices.AsyncTaskMethodBuilder::Start
  IL_004B: ldloca.s 0
  IL_004D: ldflda 0x040013C5  // <Run>d__22::<>t__builder
  IL_0052: call 0x0A00026A  // System.Runtime.CompilerServices.AsyncTaskMethodBuilder::get_Task
  IL_0057: ret
.end

.method 0x06001387 RuinaModStudio.Services.LocalTask::ToString
.header 0x3013 2 0x1100001c
  IL_0000: newobj 0x0A000174  // System.Text.StringBuilder::.ctor
  IL_0005: stloc.0
  IL_0006: ldloc.0
  IL_0007: ldstr 0x700263F5  // "LocalTask"
  IL_000C: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0011: pop
  IL_0012: ldloc.0
  IL_0013: ldstr 0x7000189D  // " { "
  IL_0018: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_001D: pop
  IL_001E: ldarg.0
  IL_001F: ldloc.0
  IL_0020: call 0x06001388  // RuinaModStudio.Services.LocalTask::PrintMembers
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

.method 0x06001388 RuinaModStudio.Services.LocalTask::PrintMembers
.header 0x2 8 0x0
  IL_0000: call 0x0A000177  // System.Runtime.CompilerServices.RuntimeHelpers::EnsureSufficientExecutionStack
  IL_0005: ldarg.1
  IL_0006: ldstr 0x70026409  // "Action = "
  IL_000B: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0010: pop
  IL_0011: ldarg.1
  IL_0012: ldarg.0
  IL_0013: call 0x0600137F  // RuinaModStudio.Services.LocalTask::get_Action
  IL_0018: callvirt 0x0A000178  // System.Text.StringBuilder::Append
  IL_001D: pop
  IL_001E: ldarg.1
  IL_001F: ldstr 0x7002641D  // ", Condition = "
  IL_0024: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0029: pop
  IL_002A: ldarg.1
  IL_002B: ldarg.0
  IL_002C: call 0x06001381  // RuinaModStudio.Services.LocalTask::get_Condition
  IL_0031: callvirt 0x0A000178  // System.Text.StringBuilder::Append
  IL_0036: pop
  IL_0037: ldc.i4.1
  IL_0038: ret
.end

.method 0x06001389 RuinaModStudio.Services.LocalTask::op_Inequality
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: call 0x0600138A  // RuinaModStudio.Services.LocalTask::op_Equality
  IL_0007: ldc.i4.0
  IL_0008: ceq
  IL_000A: ret
.end

.method 0x0600138A RuinaModStudio.Services.LocalTask::op_Equality
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: beq.s IL_0011
  IL_0004: ldarg.0
  IL_0005: brfalse.s IL_000F
  IL_0007: ldarg.0
  IL_0008: ldarg.1
  IL_0009: callvirt 0x0600138D  // RuinaModStudio.Services.LocalTask::Equals
  IL_000E: ret
  IL_000F: ldc.i4.0
  IL_0010: ret
  IL_0011: ldc.i4.1
  IL_0012: ret
.end

.method 0x0600138B RuinaModStudio.Services.LocalTask::GetHashCode
.header 0x2 8 0x0
  IL_0000: call 0x0A000179  // ::get_Default
  IL_0005: ldarg.0
  IL_0006: call 0x0600137E  // RuinaModStudio.Services.LocalTask::get_EqualityContract
  IL_000B: callvirt 0x0A00017A  // ::GetHashCode
  IL_0010: ldc.i4 -1521134295
  IL_0015: mul
  IL_0016: call 0x0A00017B  // ::get_Default
  IL_001B: ldarg.0
  IL_001C: ldfld 0x040013B5  // RuinaModStudio.Services.LocalTask::<Action>k__BackingField
  IL_0021: callvirt 0x0A00017C  // ::GetHashCode
  IL_0026: add
  IL_0027: ldc.i4 -1521134295
  IL_002C: mul
  IL_002D: call 0x0A00017B  // ::get_Default
  IL_0032: ldarg.0
  IL_0033: ldfld 0x040013B6  // RuinaModStudio.Services.LocalTask::<Condition>k__BackingField
  IL_0038: callvirt 0x0A00017C  // ::GetHashCode
  IL_003D: add
  IL_003E: ret
.end

.method 0x0600138C RuinaModStudio.Services.LocalTask::Equals
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: isinst 0x02000384  // RuinaModStudio.Services.LocalTask
  IL_0007: call 0x0600138D  // RuinaModStudio.Services.LocalTask::Equals
  IL_000C: ret
.end

.method 0x0600138D RuinaModStudio.Services.LocalTask::Equals
.header 0x3013 3 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: beq.s IL_004B
  IL_0004: ldarg.1
  IL_0005: brfalse.s IL_0049
  IL_0007: ldarg.0
  IL_0008: call 0x0600137E  // RuinaModStudio.Services.LocalTask::get_EqualityContract
  IL_000D: ldarg.1
  IL_000E: callvirt 0x0600137E  // RuinaModStudio.Services.LocalTask::get_EqualityContract
  IL_0013: call 0x0A00017F  // System.Type::op_Equality
  IL_0018: brfalse.s IL_0049
  IL_001A: call 0x0A00017B  // ::get_Default
  IL_001F: ldarg.0
  IL_0020: ldfld 0x040013B5  // RuinaModStudio.Services.LocalTask::<Action>k__BackingField
  IL_0025: ldarg.1
  IL_0026: ldfld 0x040013B5  // RuinaModStudio.Services.LocalTask::<Action>k__BackingField
  IL_002B: callvirt 0x0A000180  // ::Equals
  IL_0030: brfalse.s IL_0049
  IL_0032: call 0x0A00017B  // ::get_Default
  IL_0037: ldarg.0
  IL_0038: ldfld 0x040013B6  // RuinaModStudio.Services.LocalTask::<Condition>k__BackingField
  IL_003D: ldarg.1
  IL_003E: ldfld 0x040013B6  // RuinaModStudio.Services.LocalTask::<Condition>k__BackingField
  IL_0043: callvirt 0x0A000180  // ::Equals
  IL_0048: ret
  IL_0049: ldc.i4.0
  IL_004A: ret
  IL_004B: ldc.i4.1
  IL_004C: ret
.end

.method 0x0600138E RuinaModStudio.Services.LocalTask::<Clone>$
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: newobj 0x0600138F  // RuinaModStudio.Services.LocalTask::.ctor
  IL_0006: ret
.end

.method 0x0600138F RuinaModStudio.Services.LocalTask::.ctor
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x0A000008  // System.Object::.ctor
  IL_0006: ldarg.0
  IL_0007: ldarg.1
  IL_0008: ldfld 0x040013B5  // RuinaModStudio.Services.LocalTask::<Action>k__BackingField
  IL_000D: stfld 0x040013B5  // RuinaModStudio.Services.LocalTask::<Action>k__BackingField
  IL_0012: ldarg.0
  IL_0013: ldarg.1
  IL_0014: ldfld 0x040013B6  // RuinaModStudio.Services.LocalTask::<Condition>k__BackingField
  IL_0019: stfld 0x040013B6  // RuinaModStudio.Services.LocalTask::<Condition>k__BackingField
  IL_001E: ret
.end

.method 0x06001390 RuinaModStudio.Services.LocalTask::Deconstruct
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: ldarg.0
  IL_0002: call 0x0600137F  // RuinaModStudio.Services.LocalTask::get_Action
  IL_0007: stind.ref
  IL_0008: ldarg.2
  IL_0009: ldarg.0
  IL_000A: call 0x06001381  // RuinaModStudio.Services.LocalTask::get_Condition
  IL_000F: stind.ref
  IL_0010: ret
.end

.method 0x06001391 RuinaModStudio.Services.LocalTask::.cctor
.header 0x3013 4 0x0
  IL_0000: ldc.i4.6
  IL_0001: newarr 0x01000006  // System.String
  IL_0006: dup
  IL_0007: ldc.i4.0
  IL_0008: ldstr 0x7000B228  // "保存当前页"
  IL_000D: stelem.ref
  IL_000E: dup
  IL_000F: ldc.i4.1
  IL_0010: ldstr 0x70010D19  // "工程备份"
  IL_0015: stelem.ref
  IL_0016: dup
  IL_0017: ldc.i4.2
  IL_0018: ldstr 0x7000E79B  // "离线编译"
  IL_001D: stelem.ref
  IL_001E: dup
  IL_001F: ldc.i4.3
  IL_0020: ldstr 0x70010D23  // "检查并导出报告"
  IL_0025: stelem.ref
  IL_0026: dup
  IL_0027: ldc.i4.4
  IL_0028: ldstr 0x70010D33  // "发布 ZIP"
  IL_002D: stelem.ref
  IL_002E: dup
  IL_002F: ldc.i4.5
  IL_0030: ldstr 0x700103E7  // "工坊上传目录"
  IL_0035: stelem.ref
  IL_0036: stsfld 0x040013BD  // RuinaModStudio.Services.LocalTask::Actions
  IL_003B: ldc.i4.5
  IL_003C: newarr 0x01000006  // System.String
  IL_0041: dup
  IL_0042: ldc.i4.0
  IL_0043: ldstr 0x70010DC5  // "始终"
  IL_0048: stelem.ref
  IL_0049: dup
  IL_004A: ldc.i4.1
  IL_004B: ldstr 0x70010E75  // "有战斗书页"
  IL_0050: stelem.ref
  IL_0051: dup
  IL_0052: ldc.i4.2
  IL_0053: ldstr 0x70010E81  // "有素材"
  IL_0058: stelem.ref
  IL_0059: dup
  IL_005A: ldc.i4.3
  IL_005B: ldstr 0x70010E89  // "有 C# 源码"
  IL_0060: stelem.ref
  IL_0061: dup
  IL_0062: ldc.i4.4
  IL_0063: ldstr 0x70010E99  // "检查无警告或错误"
  IL_0068: stelem.ref
  IL_0069: stsfld 0x040013BE  // RuinaModStudio.Services.LocalTask::Conditions
  IL_006E: ret
.end

.method 0x06001392 <>c::.cctor
.header 0x2 8 0x0
  IL_0000: newobj 0x06001393  // <>c::.ctor
  IL_0005: stsfld 0x040013BF  // <>c::<>9
  IL_000A: ret
.end

.method 0x06001394 <>c::<Validate>b__21_0
.header 0x2 8 0x0
  IL_0000: ldsfld 0x040013BD  // RuinaModStudio.Services.LocalTask::Actions
  IL_0005: call 0x0A0005F3  // ::op_Implicit
  IL_000A: ldarg.1
  IL_000B: callvirt 0x0600137F  // RuinaModStudio.Services.LocalTask::get_Action
  IL_0010: call 0x2B000240  // System.MemoryExtensions::Contains
  IL_0015: brfalse.s IL_0030
  IL_0017: ldsfld 0x040013BE  // RuinaModStudio.Services.LocalTask::Conditions
  IL_001C: call 0x0A0005F3  // ::op_Implicit
  IL_0021: ldarg.1
  IL_0022: callvirt 0x06001381  // RuinaModStudio.Services.LocalTask::get_Condition
  IL_0027: call 0x2B000240  // System.MemoryExtensions::Contains
  IL_002C: ldc.i4.0
  IL_002D: ceq
  IL_002F: ret
  IL_0030: ldc.i4.1
  IL_0031: ret
.end

.method 0x06001395 <>c::<Validate>b__21_1
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: callvirt 0x0600137F  // RuinaModStudio.Services.LocalTask::get_Action
  IL_0006: ldstr 0x7000E79B  // "离线编译"
  IL_000B: call 0x0A000062  // System.String::op_Equality
  IL_0010: brtrue.s IL_0025
  IL_0012: ldarg.1
  IL_0013: callvirt 0x06001381  // RuinaModStudio.Services.LocalTask::get_Condition
  IL_0018: ldsfld 0x040013BE  // RuinaModStudio.Services.LocalTask::Conditions
  IL_001D: ldc.i4.3
  IL_001E: ldelem.ref
  IL_001F: call 0x0A000062  // System.String::op_Equality
  IL_0024: ret
  IL_0025: ldc.i4.1
  IL_0026: ret
.end

.method 0x06001396 <>c::<Validate>b__21_2
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: callvirt 0x0600137F  // RuinaModStudio.Services.LocalTask::get_Action
  IL_0006: ret
.end

.method 0x06001397 <>c::<Validate>b__21_3
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: callvirt 0x0600137F  // RuinaModStudio.Services.LocalTask::get_Action
  IL_0006: ldstr 0x7000B228  // "保存当前页"
  IL_000B: call 0x0A000062  // System.String::op_Equality
  IL_0010: ret
.end

.method 0x06001398 <Run>d__22::MoveNext
.header 0x301b 5 0x110004d4
  IL_0000: ldarg.0
  IL_0001: ldfld 0x040013C4  // <Run>d__22::<>1__state
  IL_0006: stloc.0
  IL_0007: ldloc.0
  IL_0008: ldc.i4.1
  IL_0009: ble.un.s IL_002D
  IL_000B: ldarg.0
  IL_000C: ldfld 0x040013C6  // <Run>d__22::steps
  IL_0011: ldarg.0
  IL_0012: ldfld 0x040013C7  // <Run>d__22::codeAllowed
  IL_0017: call 0x06001385  // RuinaModStudio.Services.LocalTask::Validate
  IL_001C: ldarg.0
  IL_001D: ldarg.0
  IL_001E: ldfld 0x040013C6  // <Run>d__22::steps
  IL_0023: callvirt 0x0A000B99  // ::GetEnumerator
  IL_0028: stfld 0x040013CB  // <Run>d__22::<>7__wrap1
  IL_002D: nop
  IL_002E: ldloc.0
  IL_002F: ldc.i4.1
  IL_0030: ble.un.s IL_0068
  IL_0032: br IL_01E9
  IL_0037: ldarg.0
  IL_0038: ldarg.0
  IL_0039: ldfld 0x040013CB  // <Run>d__22::<>7__wrap1
  IL_003E: callvirt 0x0A000B9A  // ::get_Current
  IL_0043: stfld 0x040013CC  // <Run>d__22::<step>5__3
  IL_0048: ldarg.0
  IL_0049: ldfld 0x040013C8  // <Run>d__22::log
  IL_004E: ldstr 0x7002643B  // "开始   "
  IL_0053: ldarg.0
  IL_0054: ldfld 0x040013CC  // <Run>d__22::<step>5__3
  IL_0059: callvirt 0x0600137F  // RuinaModStudio.Services.LocalTask::get_Action
  IL_005E: call 0x0A0000DE  // System.String::Concat
  IL_0063: callvirt 0x0A0005B6  // ::Invoke
  IL_0068: nop
  IL_0069: ldloc.0
  IL_006A: brfalse.s IL_00D6
  IL_006C: ldloc.0
  IL_006D: ldc.i4.1
  IL_006E: beq IL_016D
  IL_0073: ldarg.0
  IL_0074: ldfld 0x040013CC  // <Run>d__22::<step>5__3
  IL_0079: callvirt 0x06001381  // RuinaModStudio.Services.LocalTask::get_Condition
  IL_007E: ldsfld 0x040013BE  // RuinaModStudio.Services.LocalTask::Conditions
  IL_0083: ldc.i4.0
  IL_0084: ldelem.ref
  IL_0085: call 0x0A0002BE  // System.String::op_Inequality
  IL_008A: stloc.1
  IL_008B: ldloc.1
  IL_008C: brfalse.s IL_00FD
  IL_008E: ldarg.0
  IL_008F: ldfld 0x040013C9  // <Run>d__22::matches
  IL_0094: ldarg.0
  IL_0095: ldfld 0x040013CC  // <Run>d__22::<step>5__3
  IL_009A: callvirt 0x06001381  // RuinaModStudio.Services.LocalTask::get_Condition
  IL_009F: callvirt 0x0A000B9B  // ::Invoke
  IL_00A4: callvirt 0x0A0004FE  // ::GetAwaiter
  IL_00A9: stloc.2
  IL_00AA: ldloca.s 2
  IL_00AC: call 0x0A0004FF  // ::get_IsCompleted
  IL_00B1: brtrue.s IL_00F2
  IL_00B3: ldarg.0
  IL_00B4: ldc.i4.0
  IL_00B5: dup
  IL_00B6: stloc.0
  IL_00B7: stfld 0x040013C4  // <Run>d__22::<>1__state
  IL_00BC: ldarg.0
  IL_00BD: ldloc.2
  IL_00BE: stfld 0x040013CD  // <Run>d__22::<>u__1
  IL_00C3: ldarg.0
  IL_00C4: ldflda 0x040013C5  // <Run>d__22::<>t__builder
  IL_00C9: ldloca.s 2
  IL_00CB: ldarg.0
  IL_00CC: call 0x2B0005A1  // System.Runtime.CompilerServices.AsyncTaskMethodBuilder::AwaitUnsafeOnCompleted
  IL_00D1: leave IL_0248
  IL_00D6: ldarg.0
  IL_00D7: ldfld 0x040013CD  // <Run>d__22::<>u__1
  IL_00DC: stloc.2
  IL_00DD: ldarg.0
  IL_00DE: ldflda 0x040013CD  // <Run>d__22::<>u__1
  IL_00E3: initobj 0x1B000118
  IL_00E9: ldarg.0
  IL_00EA: ldc.i4.m1
  IL_00EB: dup
  IL_00EC: stloc.0
  IL_00ED: stfld 0x040013C4  // <Run>d__22::<>1__state
  IL_00F2: ldloca.s 2
  IL_00F4: call 0x0A000500  // ::GetResult
  IL_00F9: ldc.i4.0
  IL_00FA: ceq
  IL_00FC: stloc.1
  IL_00FD: ldloc.1
  IL_00FE: brfalse.s IL_0125
  IL_0100: ldarg.0
  IL_0101: ldfld 0x040013C8  // <Run>d__22::log
  IL_0106: ldstr 0x70026447  // "跳过   条件未满足 · "
  IL_010B: ldarg.0
  IL_010C: ldfld 0x040013CC  // <Run>d__22::<step>5__3
  IL_0111: callvirt 0x06001381  // RuinaModStudio.Services.LocalTask::get_Condition
  IL_0116: call 0x0A0000DE  // System.String::Concat
  IL_011B: callvirt 0x0A0005B6  // ::Invoke
  IL_0120: leave IL_01E9
  IL_0125: ldarg.0
  IL_0126: ldfld 0x040013CA  // <Run>d__22::run
  IL_012B: ldarg.0
  IL_012C: ldfld 0x040013CC  // <Run>d__22::<step>5__3
  IL_0131: callvirt 0x0600137F  // RuinaModStudio.Services.LocalTask::get_Action
  IL_0136: callvirt 0x0A00067E  // ::Invoke
  IL_013B: callvirt 0x0A0000D8  // System.Threading.Tasks.Task::GetAwaiter
  IL_0140: stloc.3
  IL_0141: ldloca.s 3
  IL_0143: call 0x0A00023C  // System.Runtime.CompilerServices.TaskAwaiter::get_IsCompleted
  IL_0148: brtrue.s IL_0189
  IL_014A: ldarg.0
  IL_014B: ldc.i4.1
  IL_014C: dup
  IL_014D: stloc.0
  IL_014E: stfld 0x040013C4  // <Run>d__22::<>1__state
  IL_0153: ldarg.0
  IL_0154: ldloc.3
  IL_0155: stfld 0x040013CE  // <Run>d__22::<>u__2
  IL_015A: ldarg.0
  IL_015B: ldflda 0x040013C5  // <Run>d__22::<>t__builder
  IL_0160: ldloca.s 3
  IL_0162: ldarg.0
  IL_0163: call 0x2B0005A2  // System.Runtime.CompilerServices.AsyncTaskMethodBuilder::AwaitUnsafeOnCompleted
  IL_0168: leave IL_0248
  IL_016D: ldarg.0
  IL_016E: ldfld 0x040013CE  // <Run>d__22::<>u__2
  IL_0173: stloc.3
  IL_0174: ldarg.0
  IL_0175: ldflda 0x040013CE  // <Run>d__22::<>u__2
  IL_017A: initobj 0x01000070  // System.Runtime.CompilerServices.TaskAwaiter
  IL_0180: ldarg.0
  IL_0181: ldc.i4.m1
  IL_0182: dup
  IL_0183: stloc.0
  IL_0184: stfld 0x040013C4  // <Run>d__22::<>1__state
  IL_0189: ldloca.s 3
  IL_018B: call 0x0A0000D9  // System.Runtime.CompilerServices.TaskAwaiter::GetResult
  IL_0190: ldarg.0
  IL_0191: ldfld 0x040013C8  // <Run>d__22::log
  IL_0196: ldstr 0x70026463  // "完成   "
  IL_019B: ldarg.0
  IL_019C: ldfld 0x040013CC  // <Run>d__22::<step>5__3
  IL_01A1: callvirt 0x0600137F  // RuinaModStudio.Services.LocalTask::get_Action
  IL_01A6: call 0x0A0000DE  // System.String::Concat
  IL_01AB: callvirt 0x0A0005B6  // ::Invoke
  IL_01B0: leave.s IL_01E2
  IL_01B2: stloc.s 4
  IL_01B4: ldarg.0
  IL_01B5: ldfld 0x040013C8  // <Run>d__22::log
  IL_01BA: ldstr 0x7002646F  // "停止   "
  IL_01BF: ldarg.0
  IL_01C0: ldfld 0x040013CC  // <Run>d__22::<step>5__3
  IL_01C5: callvirt 0x0600137F  // RuinaModStudio.Services.LocalTask::get_Action
  IL_01CA: ldstr 0x70003B68  // "   "
  IL_01CF: ldloc.s 4
  IL_01D1: callvirt 0x0A0000E5  // System.Exception::get_Message
  IL_01D6: call 0x0A0002D2  // System.String::Concat
  IL_01DB: callvirt 0x0A0005B6  // ::Invoke
  IL_01E0: rethrow
  IL_01E2: ldarg.0
  IL_01E3: ldnull
  IL_01E4: stfld 0x040013CC  // <Run>d__22::<step>5__3
  IL_01E9: ldarg.0
  IL_01EA: ldfld 0x040013CB  // <Run>d__22::<>7__wrap1
  IL_01EF: callvirt 0x0A00005D  // System.Collections.IEnumerator::MoveNext
  IL_01F4: brtrue IL_0037
  IL_01F9: leave.s IL_0213
  IL_01FB: ldloc.0
  IL_01FC: ldc.i4.0
  IL_01FD: bge.s IL_0212
  IL_01FF: ldarg.0
  IL_0200: ldfld 0x040013CB  // <Run>d__22::<>7__wrap1
  IL_0205: brfalse.s IL_0212
  IL_0207: ldarg.0
  IL_0208: ldfld 0x040013CB  // <Run>d__22::<>7__wrap1
  IL_020D: callvirt 0x0A00005F  // System.IDisposable::Dispose
  IL_0212: endfinally
  IL_0213: ldarg.0
  IL_0214: ldnull
  IL_0215: stfld 0x040013CB  // <Run>d__22::<>7__wrap1
  IL_021A: leave.s IL_0235
  IL_021C: stloc.s 5
  IL_021E: ldarg.0
  IL_021F: ldc.i4.s -2
  IL_0221: stfld 0x040013C4  // <Run>d__22::<>1__state
  IL_0226: ldarg.0
  IL_0227: ldflda 0x040013C5  // <Run>d__22::<>t__builder
  IL_022C: ldloc.s 5
  IL_022E: call 0x0A000295  // System.Runtime.CompilerServices.AsyncTaskMethodBuilder::SetException
  IL_0233: leave.s IL_0248
  IL_0235: ldarg.0
  IL_0236: ldc.i4.s -2
  IL_0238: stfld 0x040013C4  // <Run>d__22::<>1__state
  IL_023D: ldarg.0
  IL_023E: ldflda 0x040013C5  // <Run>d__22::<>t__builder
  IL_0243: call 0x0A000296  // System.Runtime.CompilerServices.AsyncTaskMethodBuilder::SetResult
  IL_0248: ret
.eh.fat 0 105 329 434 48 16777305
.eh.fat 2 46 461 507 24 0
.eh.fat 0 7 533 540 25 16777305
.end

.method 0x06001399 <Run>d__22::SetStateMachine
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldflda 0x040013C5  // <Run>d__22::<>t__builder
  IL_0006: ldarg.1
  IL_0007: call 0x0A000297  // System.Runtime.CompilerServices.AsyncTaskMethodBuilder::SetStateMachine
  IL_000C: ret
.end
