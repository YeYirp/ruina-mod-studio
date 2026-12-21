
.method 0x06001788 RuinaModStudio.Services.RuleSimulation::get_Unit
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04001572  // RuinaModStudio.Services.RuleSimulation::actors
  IL_0006: ldarg.0
  IL_0007: ldfld 0x04001574  // RuinaModStudio.Services.RuleSimulation::target
  IL_000C: ldc.i4.1
  IL_000D: beq.s IL_0017
  IL_000F: ldarg.0
  IL_0010: ldfld 0x04001574  // RuinaModStudio.Services.RuleSimulation::target
  IL_0015: br.s IL_0018
  IL_0017: ldc.i4.2
  IL_0018: ldelem.ref
  IL_0019: ret
.end

.method 0x06001789 RuinaModStudio.Services.RuleSimulation::get_Triggered
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x0400157B  // RuinaModStudio.Services.RuleSimulation::<Triggered>k__BackingField
  IL_0006: ret
.end

.method 0x0600178A RuinaModStudio.Services.RuleSimulation::set_Triggered
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x0400157B  // RuinaModStudio.Services.RuleSimulation::<Triggered>k__BackingField
  IL_0007: ret
.end

.method 0x0600178B RuinaModStudio.Services.RuleSimulation::get_Health
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04001572  // RuinaModStudio.Services.RuleSimulation::actors
  IL_0006: ldc.i4.0
  IL_0007: ldelem.ref
  IL_0008: ldfld 0x0400157E  // Actor::Hp
  IL_000D: ret
.end

.method 0x0600178C RuinaModStudio.Services.RuleSimulation::get_Phase
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04001576  // RuinaModStudio.Services.RuleSimulation::phase
  IL_0006: ret
.end

.method 0x0600178D RuinaModStudio.Services.RuleSimulation::get_Counter
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04001575  // RuinaModStudio.Services.RuleSimulation::counter
  IL_0006: ret
.end

.method 0x0600178E RuinaModStudio.Services.RuleSimulation::.ctor
.header 0x3013 7 0x1100052e
  IL_0000: ldarg.0
  IL_0001: call 0x0A000008  // System.Object::.ctor
  IL_0006: ldarg.0
  IL_0007: ldarg.1
  IL_0008: stfld 0x0400156E  // RuinaModStudio.Services.RuleSimulation::rule
  IL_000D: ldarg.0
  IL_000E: ldarg.3
  IL_000F: stfld 0x04001570  // RuinaModStudio.Services.RuleSimulation::input
  IL_0014: ldarg.3
  IL_0015: callvirt 0x06001754  // RuinaModStudio.Services.RuleScenario::get_Max
  IL_001A: stloc.1
  IL_001B: ldloc.1
  IL_001C: ldc.i4.1
  IL_001D: blt.s IL_0027
  IL_001F: ldloc.1
  IL_0020: ldc.i4 999999
  IL_0025: ble.s IL_002B
  IL_0027: ldc.i4.1
  IL_0028: stloc.2
  IL_0029: br.s IL_002D
  IL_002B: ldc.i4.0
  IL_002C: stloc.2
  IL_002D: ldloc.2
  IL_002E: brtrue.s IL_0049
  IL_0030: ldarg.3
  IL_0031: callvirt 0x06001752  // RuinaModStudio.Services.RuleScenario::get_Health
  IL_0036: ldc.i4.0
  IL_0037: blt.s IL_0049
  IL_0039: ldarg.3
  IL_003A: callvirt 0x06001752  // RuinaModStudio.Services.RuleScenario::get_Health
  IL_003F: ldarg.3
  IL_0040: callvirt 0x06001754  // RuinaModStudio.Services.RuleScenario::get_Max
  IL_0045: cgt
  IL_0047: br.s IL_004A
  IL_0049: ldc.i4.1
  IL_004A: stloc.3
  IL_004B: ldloc.3
  IL_004C: brtrue.s IL_006C
  IL_004E: ldarg.3
  IL_004F: callvirt 0x06001756  // RuinaModStudio.Services.RuleScenario::get_Events
  IL_0054: stloc.s 10
  IL_0056: ldloc.s 10
  IL_0058: ldc.i4.1
  IL_0059: blt.s IL_0061
  IL_005B: ldloc.s 10
  IL_005D: ldc.i4.s 100
  IL_005F: ble.s IL_0066
  IL_0061: ldc.i4.1
  IL_0062: stloc.s 11
  IL_0064: br.s IL_0069
  IL_0066: ldc.i4.0
  IL_0067: stloc.s 11
  IL_0069: ldloc.s 11
  IL_006B: stloc.3
  IL_006C: ldloc.3
  IL_006D: stloc.s 4
  IL_006F: ldloc.s 4
  IL_0071: brtrue.s IL_0095
  IL_0073: ldarg.3
  IL_0074: callvirt 0x0600176A  // RuinaModStudio.Services.RuleScenario::get_OtherMax
  IL_0079: stloc.s 10
  IL_007B: ldloc.s 10
  IL_007D: ldc.i4.1
  IL_007E: blt.s IL_0089
  IL_0080: ldloc.s 10
  IL_0082: ldc.i4 999999
  IL_0087: ble.s IL_008E
  IL_0089: ldc.i4.1
  IL_008A: stloc.s 11
  IL_008C: br.s IL_0091
  IL_008E: ldc.i4.0
  IL_008F: stloc.s 11
  IL_0091: ldloc.s 11
  IL_0093: stloc.s 4
  IL_0095: ldloc.s 4
  IL_0097: brtrue.s IL_00B2
  IL_0099: ldarg.3
  IL_009A: callvirt 0x06001758  // RuinaModStudio.Services.RuleScenario::get_Other
  IL_009F: ldc.i4.0
  IL_00A0: blt.s IL_00B2
  IL_00A2: ldarg.3
  IL_00A3: callvirt 0x06001758  // RuinaModStudio.Services.RuleScenario::get_Other
  IL_00A8: ldarg.3
  IL_00A9: callvirt 0x0600176A  // RuinaModStudio.Services.RuleScenario::get_OtherMax
  IL_00AE: cgt
  IL_00B0: br.s IL_00B3
  IL_00B2: ldc.i4.1
  IL_00B3: stloc.s 5
  IL_00B5: ldloc.s 5
  IL_00B7: brtrue.s IL_00DB
  IL_00B9: ldarg.3
  IL_00BA: callvirt 0x0600175C  // RuinaModStudio.Services.RuleScenario::get_Counter
  IL_00BF: stloc.s 10
  IL_00C1: ldloc.s 10
  IL_00C3: ldc.i4.0
  IL_00C4: blt.s IL_00CF
  IL_00C6: ldloc.s 10
  IL_00C8: ldc.i4 999
  IL_00CD: ble.s IL_00D4
  IL_00CF: ldc.i4.1
  IL_00D0: stloc.s 11
  IL_00D2: br.s IL_00D7
  IL_00D4: ldc.i4.0
  IL_00D5: stloc.s 11
  IL_00D7: ldloc.s 11
  IL_00D9: stloc.s 5
  IL_00DB: ldloc.s 5
  IL_00DD: stloc.s 6
  IL_00DF: ldloc.s 6
  IL_00E1: brtrue.s IL_0102
  IL_00E3: ldarg.3
  IL_00E4: callvirt 0x0600175E  // RuinaModStudio.Services.RuleScenario::get_Phase
  IL_00E9: stloc.s 10
  IL_00EB: ldloc.s 10
  IL_00ED: ldc.i4.1
  IL_00EE: blt.s IL_00F6
  IL_00F0: ldloc.s 10
  IL_00F2: ldc.i4.s 100
  IL_00F4: ble.s IL_00FB
  IL_00F6: ldc.i4.1
  IL_00F7: stloc.s 11
  IL_00F9: br.s IL_00FE
  IL_00FB: ldc.i4.0
  IL_00FC: stloc.s 11
  IL_00FE: ldloc.s 11
  IL_0100: stloc.s 6
  IL_0102: ldloc.s 6
  IL_0104: stloc.s 7
  IL_0106: ldloc.s 7
  IL_0108: brtrue.s IL_012C
  IL_010A: ldarg.3
  IL_010B: callvirt 0x06001764  // RuinaModStudio.Services.RuleScenario::get_Damage
  IL_0110: stloc.s 10
  IL_0112: ldloc.s 10
  IL_0114: ldc.i4.0
  IL_0115: blt.s IL_0120
  IL_0117: ldloc.s 10
  IL_0119: ldc.i4 999999
  IL_011E: ble.s IL_0125
  IL_0120: ldc.i4.1
  IL_0121: stloc.s 11
  IL_0123: br.s IL_0128
  IL_0125: ldc.i4.0
  IL_0126: stloc.s 11
  IL_0128: ldloc.s 11
  IL_012A: stloc.s 7
  IL_012C: ldloc.s 7
  IL_012E: stloc.s 8
  IL_0130: ldloc.s 8
  IL_0132: brtrue.s IL_0152
  IL_0134: ldarg.3
  IL_0135: callvirt 0x06001768  // RuinaModStudio.Services.RuleScenario::get_InitialTarget
  IL_013A: stloc.s 10
  IL_013C: ldloc.s 10
  IL_013E: ldc.i4.0
  IL_013F: blt.s IL_0146
  IL_0141: ldloc.s 10
  IL_0143: ldc.i4.3
  IL_0144: ble.s IL_014B
  IL_0146: ldc.i4.1
  IL_0147: stloc.s 11
  IL_0149: br.s IL_014E
  IL_014B: ldc.i4.0
  IL_014C: stloc.s 11
  IL_014E: ldloc.s 11
  IL_0150: stloc.s 8
  IL_0152: ldloc.s 8
  IL_0154: stloc.s 9
  IL_0156: ldloc.s 9
  IL_0158: brtrue.s IL_017C
  IL_015A: ldarg.3
  IL_015B: callvirt 0x06001762  // RuinaModStudio.Services.RuleScenario::get_Stacks
  IL_0160: stloc.s 10
  IL_0162: ldloc.s 10
  IL_0164: ldc.i4.1
  IL_0165: blt.s IL_0170
  IL_0167: ldloc.s 10
  IL_0169: ldc.i4 999
  IL_016E: ble.s IL_0175
  IL_0170: ldc.i4.1
  IL_0171: stloc.s 11
  IL_0173: br.s IL_0178
  IL_0175: ldc.i4.0
  IL_0176: stloc.s 11
  IL_0178: ldloc.s 11
  IL_017A: stloc.s 9
  IL_017C: ldloc.s 9
  IL_017E: brfalse.s IL_018B
  IL_0180: ldstr 0x7002996C  // "请核对模拟体力、阶段、状态和事件次数。"
  IL_0185: newobj 0x0A0001F7  // System.IO.InvalidDataException::.ctor
  IL_018A: throw
  IL_018B: ldarg.2
  IL_018C: ldsfld 0x04001587  // <>c::<>9__26_0
  IL_0191: dup
  IL_0192: brtrue.s IL_01AB
  IL_0194: pop
  IL_0195: ldsfld 0x04001586  // <>c::<>9
  IL_019A: ldftn 0x0600179E  // <>c::<.ctor>b__26_0
  IL_01A0: newobj 0x0A000449  // ::.ctor
  IL_01A5: dup
  IL_01A6: stsfld 0x04001587  // <>c::<>9__26_0
  IL_01AB: call 0x2B00012A  // System.Linq.Enumerable::Where
  IL_01B0: call 0x2B000561  // System.Linq.Enumerable::ToArray
  IL_01B5: stloc.0
  IL_01B6: ldloc.0
  IL_01B7: stloc.s 12
  IL_01B9: ldc.i4.0
  IL_01BA: stloc.1
  IL_01BB: ldc.i4.1
  IL_01BC: ldloc.s 12
  IL_01BE: ldlen
  IL_01BF: conv.i4
  IL_01C0: add
  IL_01C1: newarr 0x02000449  // RuinaModStudio.Services.VisualRule
  IL_01C6: stloc.s 13
  IL_01C8: ldloca.s 14
  IL_01CA: ldloc.s 12
  IL_01CC: call 0x0A000CC1  // ::.ctor
  IL_01D1: ldloca.s 14
  IL_01D3: ldloc.s 13
  IL_01D5: newobj 0x0A00066B  // ::.ctor
  IL_01DA: stloc.s 15
  IL_01DC: ldloca.s 15
  IL_01DE: ldloc.1
  IL_01DF: ldloca.s 14
  IL_01E1: call 0x0A000CC2  // ::get_Length
  IL_01E6: call 0x0A00066D  // ::Slice
  IL_01EB: call 0x0A000CC3  // ::CopyTo
  IL_01F0: ldloc.1
  IL_01F1: ldloca.s 14
  IL_01F3: call 0x0A000CC2  // ::get_Length
  IL_01F8: add
  IL_01F9: stloc.1
  IL_01FA: ldloc.s 13
  IL_01FC: ldloc.1
  IL_01FD: ldarg.1
  IL_01FE: stelem.ref
  IL_01FF: ldloc.s 13
  IL_0201: newobj 0x0A00066F  // ::.ctor
  IL_0206: call 0x06000D51  // RuinaModStudio.Services.ModProjectService::ValidateRules
  IL_020B: ldarg.1
  IL_020C: callvirt 0x06001A99  // RuinaModStudio.Services.VisualRule::get_Status
  IL_0211: ldnull
  IL_0212: call 0x060017F4  // RuinaModStudio.Services.RuleStatus::op_Inequality
  IL_0217: brfalse.s IL_0224
  IL_0219: ldstr 0x70029994  // "请选择一条普通规则。"
  IL_021E: newobj 0x0A0001F7  // System.IO.InvalidDataException::.ctor
  IL_0223: throw
  IL_0224: ldarg.0
  IL_0225: ldarg.1
  IL_0226: callvirt 0x06001AA6  // RuinaModStudio.Services.VisualRule::Nodes
  IL_022B: stfld 0x0400156F  // RuinaModStudio.Services.RuleSimulation::nodes
  IL_0230: ldarg.0
  IL_0231: ldloc.0
  IL_0232: ldsfld 0x04001588  // <>c::<>9__26_1
  IL_0237: dup
  IL_0238: brtrue.s IL_0251
  IL_023A: pop
  IL_023B: ldsfld 0x04001586  // <>c::<>9
  IL_0240: ldftn 0x0600179F  // <>c::<.ctor>b__26_1
  IL_0246: newobj 0x0A000415  // ::.ctor
  IL_024B: dup
  IL_024C: stsfld 0x04001588  // <>c::<>9__26_1
  IL_0251: ldsfld 0x04001589  // <>c::<>9__26_2
  IL_0256: dup
  IL_0257: brtrue.s IL_0270
  IL_0259: pop
  IL_025A: ldsfld 0x04001586  // <>c::<>9
  IL_025F: ldftn 0x060017A0  // <>c::<.ctor>b__26_2
  IL_0265: newobj 0x0A000CC4  // ::.ctor
  IL_026A: dup
  IL_026B: stsfld 0x04001589  // <>c::<>9__26_2
  IL_0270: call 0x2B0005FA  // System.Linq.Enumerable::ToDictionary
  IL_0275: stfld 0x04001571  // RuinaModStudio.Services.RuleSimulation::statuses
  IL_027A: ldarg.0
  IL_027B: ldarg.3
  IL_027C: callvirt 0x0600175A  // RuinaModStudio.Services.RuleScenario::get_Seed
  IL_0281: newobj 0x0A000CC5  // System.Random::.ctor
  IL_0286: stfld 0x04001573  // RuinaModStudio.Services.RuleSimulation::random
  IL_028B: ldarg.0
  IL_028C: ldarg.3
  IL_028D: callvirt 0x0600175C  // RuinaModStudio.Services.RuleScenario::get_Counter
  IL_0292: stfld 0x04001575  // RuinaModStudio.Services.RuleSimulation::counter
  IL_0297: ldarg.0
  IL_0298: ldarg.3
  IL_0299: callvirt 0x0600175E  // RuinaModStudio.Services.RuleScenario::get_Phase
  IL_029E: stfld 0x04001576  // RuinaModStudio.Services.RuleSimulation::phase
  IL_02A3: ldarg.0
  IL_02A4: ldc.i4.4
  IL_02A5: newarr 0x020003EE  // Actor
  IL_02AA: dup
  IL_02AB: ldc.i4.0
  IL_02AC: ldstr 0x700233E2  // "自身"
  IL_02B1: ldarg.3
  IL_02B2: callvirt 0x06001752  // RuinaModStudio.Services.RuleScenario::get_Health
  IL_02B7: ldarg.3
  IL_02B8: callvirt 0x06001754  // RuinaModStudio.Services.RuleScenario::get_Max
  IL_02BD: newobj 0x06001796  // Actor::.ctor
  IL_02C2: stelem.ref
  IL_02C3: dup
  IL_02C4: ldc.i4.1
  IL_02C5: ldstr 0x700299AA  // "攻击目标"
  IL_02CA: ldarg.3
  IL_02CB: callvirt 0x06001758  // RuinaModStudio.Services.RuleScenario::get_Other
  IL_02D0: ldarg.3
  IL_02D1: callvirt 0x0600176A  // RuinaModStudio.Services.RuleScenario::get_OtherMax
  IL_02D6: newobj 0x06001796  // Actor::.ctor
  IL_02DB: stelem.ref
  IL_02DC: dup
  IL_02DD: ldc.i4.2
  IL_02DE: ldstr 0x7001555E  // "对手"
  IL_02E3: ldarg.3
  IL_02E4: callvirt 0x06001758  // RuinaModStudio.Services.RuleScenario::get_Other
  IL_02E9: ldarg.3
  IL_02EA: callvirt 0x0600176A  // RuinaModStudio.Services.RuleScenario::get_OtherMax
  IL_02EF: newobj 0x06001796  // Actor::.ctor
  IL_02F4: stelem.ref
  IL_02F5: dup
  IL_02F6: ldc.i4.3
  IL_02F7: ldstr 0x7000C906  // "友方"
  IL_02FC: ldarg.3
  IL_02FD: callvirt 0x06001758  // RuinaModStudio.Services.RuleScenario::get_Other
  IL_0302: ldarg.3
  IL_0303: callvirt 0x0600176A  // RuinaModStudio.Services.RuleScenario::get_OtherMax
  IL_0308: newobj 0x06001796  // Actor::.ctor
  IL_030D: stelem.ref
  IL_030E: stfld 0x04001572  // RuinaModStudio.Services.RuleSimulation::actors
  IL_0313: ldarg.0
  IL_0314: ldarg.3
  IL_0315: callvirt 0x06001768  // RuinaModStudio.Services.RuleScenario::get_InitialTarget
  IL_031A: stfld 0x04001574  // RuinaModStudio.Services.RuleSimulation::target
  IL_031F: ldarg.3
  IL_0320: callvirt 0x06001760  // RuinaModStudio.Services.RuleScenario::get_InitialStatus
  IL_0325: callvirt 0x0A0000D0  // System.String::get_Length
  IL_032A: ldc.i4.0
  IL_032B: ble.s IL_0384
  IL_032D: ldarg.0
  IL_032E: ldfld 0x04001571  // RuinaModStudio.Services.RuleSimulation::statuses
  IL_0333: ldarg.3
  IL_0334: callvirt 0x06001760  // RuinaModStudio.Services.RuleScenario::get_InitialStatus
  IL_0339: ldloca.s 16
  IL_033B: callvirt 0x0A000CC6  // ::TryGetValue
  IL_0340: brfalse.s IL_0351
  IL_0342: ldarg.3
  IL_0343: callvirt 0x06001762  // RuinaModStudio.Services.RuleScenario::get_Stacks
  IL_0348: ldloc.s 16
  IL_034A: callvirt 0x060017DA  // RuinaModStudio.Services.RuleStatus::get_Cap
  IL_034F: ble.s IL_035C
  IL_0351: ldstr 0x700299B4  // "初始状态无效或层数超过上限。"
  IL_0356: newobj 0x0A0001F7  // System.IO.InvalidDataException::.ctor
  IL_035B: throw
  IL_035C: ldarg.0
  IL_035D: call 0x06001788  // RuinaModStudio.Services.RuleSimulation::get_Unit
  IL_0362: ldfld 0x04001581  // Actor::Effects
  IL_0367: ldarg.3
  IL_0368: callvirt 0x06001760  // RuinaModStudio.Services.RuleScenario::get_InitialStatus
  IL_036D: ldarg.3
  IL_036E: callvirt 0x06001762  // RuinaModStudio.Services.RuleScenario::get_Stacks
  IL_0373: ldloc.s 16
  IL_0375: callvirt 0x060017E0  // RuinaModStudio.Services.RuleStatus::get_Duration
  IL_037A: newobj 0x0A0008A3  // ::.ctor
  IL_037F: callvirt 0x0A000CC7  // ::set_Item
  IL_0384: ret
.end

.method 0x0600178F RuinaModStudio.Services.RuleSimulation::Frame
.header 0x3013 6 0x11000012
  IL_0000: ldarg.1
  IL_0001: ldloca.s 0
  IL_0003: ldc.i4.s 18
  IL_0005: ldc.i4.5
  IL_0006: call 0x0A0000C7  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::.ctor
  IL_000B: ldloca.s 0
  IL_000D: ldarg.0
  IL_000E: ldfld 0x04001572  // RuinaModStudio.Services.RuleSimulation::actors
  IL_0013: ldc.i4.0
  IL_0014: ldelem.ref
  IL_0015: callvirt 0x06001797  // Actor::Watch
  IL_001A: call 0x0A0000CB  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_001F: ldloca.s 0
  IL_0021: ldstr 0x700299D2  // "　计数 "
  IL_0026: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_002B: ldloca.s 0
  IL_002D: ldarg.0
  IL_002E: ldfld 0x04001575  // RuinaModStudio.Services.RuleSimulation::counter
  IL_0033: call 0x2B000006  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_0038: ldloca.s 0
  IL_003A: ldstr 0x700299DC  // "　阶段 "
  IL_003F: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_0044: ldloca.s 0
  IL_0046: ldarg.0
  IL_0047: ldfld 0x04001576  // RuinaModStudio.Services.RuleSimulation::phase
  IL_004C: call 0x2B000006  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_0051: ldloca.s 0
  IL_0053: ldstr 0x700299E6  // "　锁血 "
  IL_0058: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_005D: ldloca.s 0
  IL_005F: ldarg.0
  IL_0060: ldfld 0x04001578  // RuinaModStudio.Services.RuleSimulation::floor
  IL_0065: call 0x2B000006  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_006A: ldloca.s 0
  IL_006C: ldstr 0x700299F0  // "　触发 "
  IL_0071: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_0076: ldloca.s 0
  IL_0078: ldarg.0
  IL_0079: call 0x06001789  // RuinaModStudio.Services.RuleSimulation::get_Triggered
  IL_007E: call 0x2B000006  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_0083: ldloca.s 0
  IL_0085: ldstr 0x700299FA  // " 次"
  IL_008A: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_008F: ldloca.s 0
  IL_0091: call 0x0A0000CE  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::ToStringAndClear
  IL_0096: ldarg.0
  IL_0097: ldfld 0x04001574  // RuinaModStudio.Services.RuleSimulation::target
  IL_009C: brfalse.s IL_00B5
  IL_009E: ldstr 0x7000E759  // "　"
  IL_00A3: ldarg.0
  IL_00A4: call 0x06001788  // RuinaModStudio.Services.RuleSimulation::get_Unit
  IL_00A9: callvirt 0x06001797  // Actor::Watch
  IL_00AE: call 0x0A0000DE  // System.String::Concat
  IL_00B3: br.s IL_00BA
  IL_00B5: ldstr 0x700012C1  // ""
  IL_00BA: ldarg.0
  IL_00BB: ldfld 0x04001579  // RuinaModStudio.Services.RuleSimulation::result
  IL_00C0: brfalse.s IL_00DA
  IL_00C2: ldstr 0x7000E759  // "　"
  IL_00C7: ldsfld 0x0400137C  // RuinaModStudio.Services.FlowNode::Results
  IL_00CC: ldarg.0
  IL_00CD: ldfld 0x04001579  // RuinaModStudio.Services.RuleSimulation::result
  IL_00D2: ldelem.ref
  IL_00D3: call 0x0A0000DE  // System.String::Concat
  IL_00D8: br.s IL_00DF
  IL_00DA: ldstr 0x700012C1  // ""
  IL_00DF: call 0x0A00016E  // System.String::Concat
  IL_00E4: ldarg.2
  IL_00E5: newobj 0x06001776  // RuinaModStudio.Services.RuleFrame::.ctor
  IL_00EA: ret
.end

.method 0x06001790 RuinaModStudio.Services.RuleSimulation::Effect
.header 0x3013 4 0x1100052f
  IL_0000: ldarg.2
  IL_0001: ldnull
  IL_0002: call 0x060017CB  // RuinaModStudio.Services.StatusAction::op_Equality
  IL_0007: brfalse.s IL_000A
  IL_0009: ret
  IL_000A: ldarg.2
  IL_000B: callvirt 0x060017C1  // RuinaModStudio.Services.StatusAction::get_Op
  IL_0010: stloc.1
  IL_0011: ldloc.1
  IL_0012: ldc.i4.7
  IL_0013: sub
  IL_0014: switch IL_0027,IL_0046,IL_005A
  IL_0025: br.s IL_006E
  IL_0027: ldarg.1
  IL_0028: ldarg.1
  IL_0029: ldfld 0x0400157D  // Actor::Max
  IL_002E: ldarg.1
  IL_002F: ldfld 0x0400157E  // Actor::Hp
  IL_0034: ldarg.2
  IL_0035: callvirt 0x060017C3  // RuinaModStudio.Services.StatusAction::get_Value
  IL_003A: add
  IL_003B: call 0x0A000357  // System.Math::Min
  IL_0040: stfld 0x0400157E  // Actor::Hp
  IL_0045: ret
  IL_0046: ldarg.1
  IL_0047: dup
  IL_0048: ldfld 0x0400157F  // Actor::Draw
  IL_004D: ldarg.2
  IL_004E: callvirt 0x060017C3  // RuinaModStudio.Services.StatusAction::get_Value
  IL_0053: add
  IL_0054: stfld 0x0400157F  // Actor::Draw
  IL_0059: ret
  IL_005A: ldarg.1
  IL_005B: dup
  IL_005C: ldfld 0x04001580  // Actor::Light
  IL_0061: ldarg.2
  IL_0062: callvirt 0x060017C3  // RuinaModStudio.Services.StatusAction::get_Value
  IL_0067: add
  IL_0068: stfld 0x04001580  // Actor::Light
  IL_006D: ret
  IL_006E: ldsfld 0x04001379  // RuinaModStudio.Services.FlowNode::Titles
  IL_0073: ldarg.2
  IL_0074: callvirt 0x060017C1  // RuinaModStudio.Services.StatusAction::get_Op
  IL_0079: ldelem.ref
  IL_007A: stloc.0
  IL_007B: ldarg.1
  IL_007C: ldfld 0x04001582  // Actor::Keywords
  IL_0081: ldloc.0
  IL_0082: ldarg.1
  IL_0083: ldfld 0x04001582  // Actor::Keywords
  IL_0088: ldloc.0
  IL_0089: call 0x2B0005FB  // System.Collections.Generic.CollectionExtensions::GetValueOrDefault
  IL_008E: ldarg.2
  IL_008F: callvirt 0x060017C3  // RuinaModStudio.Services.StatusAction::get_Value
  IL_0094: add
  IL_0095: callvirt 0x0A000CC8  // ::set_Item
  IL_009A: ret
.end

.method 0x06001791 RuinaModStudio.Services.RuleSimulation::Lifecycle
.header 0x2 8 0x0
  IL_0000: ldc.i4.s -2
  IL_0002: newobj 0x060017AE  // <Lifecycle>d__29::.ctor
  IL_0007: dup
  IL_0008: ldarg.0
  IL_0009: stfld 0x04001594  // <Lifecycle>d__29::<>4__this
  IL_000E: dup
  IL_000F: ldarg.1
  IL_0010: stfld 0x04001596  // <Lifecycle>d__29::<>3__hook
  IL_0015: ret
.end

.method 0x06001792 RuinaModStudio.Services.RuleSimulation::Run
.header 0x2 8 0x0
  IL_0000: ldc.i4.s -2
  IL_0002: newobj 0x060017B6  // <Run>d__30::.ctor
  IL_0007: dup
  IL_0008: ldarg.0
  IL_0009: stfld 0x040015A1  // <Run>d__30::<>4__this
  IL_000E: dup
  IL_000F: ldarg.1
  IL_0010: stfld 0x040015A0  // <Run>d__30::<>3__steps
  IL_0015: ret
.end

.method 0x06001793 RuinaModStudio.Services.RuleSimulation::Frames
.header 0x2 8 0x0
  IL_0000: ldc.i4.s -2
  IL_0002: newobj 0x060017A2  // <Frames>d__31::.ctor
  IL_0007: dup
  IL_0008: ldarg.0
  IL_0009: stfld 0x0400158E  // <Frames>d__31::<>4__this
  IL_000E: ret
.end

.method 0x06001794 RuinaModStudio.Services.RuleSimulation::Trace
.header 0x2 8 0x0
  IL_0000: call 0x0A0000CC  // System.Environment::get_NewLine
  IL_0005: ldarg.0
  IL_0006: call 0x06001793  // RuinaModStudio.Services.RuleSimulation::Frames
  IL_000B: ldc.i4 1001
  IL_0010: call 0x2B0005FC  // System.Linq.Enumerable::Take
  IL_0015: ldsfld 0x0400158A  // <>c::<>9__32_0
  IL_001A: dup
  IL_001B: brtrue.s IL_0034
  IL_001D: pop
  IL_001E: ldsfld 0x04001586  // <>c::<>9
  IL_0023: ldftn 0x060017A1  // <>c::<Trace>b__32_0
  IL_0029: newobj 0x0A000CC9  // ::.ctor
  IL_002E: dup
  IL_002F: stsfld 0x0400158A  // <>c::<>9__32_0
  IL_0034: call 0x2B0005FD  // System.Linq.Enumerable::Select
  IL_0039: call 0x0A0001EE  // System.String::Join
  IL_003E: ret
.end

.method 0x06001795 RuinaModStudio.Services.RuleSimulation::Batch
.header 0x301b 6 0x11000530
  IL_0000: ldarg.3
  IL_0001: ldc.i4.1
  IL_0002: blt.s IL_000C
  IL_0004: ldarg.3
  IL_0005: ldc.i4 1000
  IL_000A: ble.s IL_0011
  IL_000C: ldc.i4.1
  IL_000D: stloc.s 4
  IL_000F: br.s IL_0014
  IL_0011: ldc.i4.0
  IL_0012: stloc.s 4
  IL_0014: ldloc.s 4
  IL_0016: brtrue.s IL_0027
  IL_0018: ldarg.3
  IL_0019: ldarg.2
  IL_001A: callvirt 0x06001756  // RuinaModStudio.Services.RuleScenario::get_Events
  IL_001F: mul
  IL_0020: ldc.i4 10000
  IL_0025: ble.s IL_0032
  IL_0027: ldstr 0x70029A00  // "最多 1000 组，总事件数不能超过 10000。"
  IL_002C: newobj 0x0A0001F7  // System.IO.InvalidDataException::.ctor
  IL_0031: throw
  IL_0032: ldc.i4.0
  IL_0033: conv.i8
  IL_0034: stloc.0
  IL_0035: ldc.i4 2147483647
  IL_003A: stloc.1
  IL_003B: ldc.i4.0
  IL_003C: stloc.2
  IL_003D: ldc.i4.0
  IL_003E: stloc.3
  IL_003F: ldc.i4.0
  IL_0040: stloc.s 5
  IL_0042: br IL_00CB
  IL_0047: ldarg.0
  IL_0048: ldarg.1
  IL_0049: ldarg.2
  IL_004A: callvirt 0x06001773  // RuinaModStudio.Services.RuleScenario::<Clone>$
  IL_004F: dup
  IL_0050: ldarg.2
  IL_0051: callvirt 0x0600175A  // RuinaModStudio.Services.RuleScenario::get_Seed
  IL_0056: ldloc.s 5
  IL_0058: add
  IL_0059: callvirt 0x0600175B  // RuinaModStudio.Services.RuleScenario::set_Seed
  IL_005E: newobj 0x0600178E  // RuinaModStudio.Services.RuleSimulation::.ctor
  IL_0063: stloc.s 6
  IL_0065: ldloc.s 6
  IL_0067: callvirt 0x06001793  // RuinaModStudio.Services.RuleSimulation::Frames
  IL_006C: callvirt 0x0A000670  // ::GetEnumerator
  IL_0071: stloc.s 7
  IL_0073: br.s IL_007D
  IL_0075: ldloc.s 7
  IL_0077: callvirt 0x0A000671  // ::get_Current
  IL_007C: pop
  IL_007D: ldloc.s 7
  IL_007F: callvirt 0x0A00005D  // System.Collections.IEnumerator::MoveNext
  IL_0084: brtrue.s IL_0075
  IL_0086: leave.s IL_0094
  IL_0088: ldloc.s 7
  IL_008A: brfalse.s IL_0093
  IL_008C: ldloc.s 7
  IL_008E: callvirt 0x0A00005F  // System.IDisposable::Dispose
  IL_0093: endfinally
  IL_0094: ldloc.0
  IL_0095: ldloc.s 6
  IL_0097: callvirt 0x0600178B  // RuinaModStudio.Services.RuleSimulation::get_Health
  IL_009C: conv.i8
  IL_009D: add
  IL_009E: stloc.0
  IL_009F: ldloc.1
  IL_00A0: ldloc.s 6
  IL_00A2: callvirt 0x0600178B  // RuinaModStudio.Services.RuleSimulation::get_Health
  IL_00A7: call 0x0A000357  // System.Math::Min
  IL_00AC: stloc.1
  IL_00AD: ldloc.2
  IL_00AE: ldloc.s 6
  IL_00B0: callvirt 0x0600178B  // RuinaModStudio.Services.RuleSimulation::get_Health
  IL_00B5: call 0x0A00019B  // System.Math::Max
  IL_00BA: stloc.2
  IL_00BB: ldloc.3
  IL_00BC: ldloc.s 6
  IL_00BE: callvirt 0x06001789  // RuinaModStudio.Services.RuleSimulation::get_Triggered
  IL_00C3: add
  IL_00C4: stloc.3
  IL_00C5: ldloc.s 5
  IL_00C7: ldc.i4.1
  IL_00C8: add
  IL_00C9: stloc.s 5
  IL_00CB: ldloc.s 5
  IL_00CD: ldarg.3
  IL_00CE: blt IL_0047
  IL_00D3: ldloca.s 8
  IL_00D5: ldc.i4.s 22
  IL_00D7: ldc.i4.6
  IL_00D8: call 0x0A0000C7  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::.ctor
  IL_00DD: ldloca.s 8
  IL_00DF: ldarg.3
  IL_00E0: call 0x2B000006  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_00E5: ldloca.s 8
  IL_00E7: ldstr 0x70029A34  // " 组　触发 "
  IL_00EC: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_00F1: ldloca.s 8
  IL_00F3: ldloc.3
  IL_00F4: call 0x2B000006  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_00F9: ldloca.s 8
  IL_00FB: ldstr 0x7000E685  // "/"
  IL_0100: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_0105: ldloca.s 8
  IL_0107: ldarg.3
  IL_0108: ldarg.2
  IL_0109: callvirt 0x06001756  // RuinaModStudio.Services.RuleScenario::get_Events
  IL_010E: mul
  IL_010F: call 0x2B000006  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_0114: ldloca.s 8
  IL_0116: ldstr 0x70029A42  // "　自身最终体力均值 "
  IL_011B: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_0120: ldloca.s 8
  IL_0122: ldloc.0
  IL_0123: conv.r8
  IL_0124: ldarg.3
  IL_0125: conv.r8
  IL_0126: div
  IL_0127: ldstr 0x7001024E  // "F2"
  IL_012C: call 0x2B000155  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_0131: ldloca.s 8
  IL_0133: ldstr 0x70029A58  // "　范围 "
  IL_0138: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_013D: ldloca.s 8
  IL_013F: ldloc.1
  IL_0140: call 0x2B000006  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_0145: ldloca.s 8
  IL_0147: ldstr 0x7000E755  // "～"
  IL_014C: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_0151: ldloca.s 8
  IL_0153: ldloc.2
  IL_0154: call 0x2B000006  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_0159: ldloca.s 8
  IL_015B: call 0x0A0000CE  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::ToStringAndClear
  IL_0160: ret
.eh.small 2 115 21 136 12 0
.end

.method 0x06001796 Actor::.ctor
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x0400157C  // Actor::Name
  IL_0007: ldarg.0
  IL_0008: ldarg.3
  IL_0009: stfld 0x0400157D  // Actor::Max
  IL_000E: ldarg.0
  IL_000F: ldarg.2
  IL_0010: stfld 0x0400157E  // Actor::Hp
  IL_0015: ldarg.0
  IL_0016: newobj 0x0A000CCA  // ::.ctor
  IL_001B: stfld 0x04001581  // Actor::Effects
  IL_0020: ldarg.0
  IL_0021: newobj 0x0A000CCB  // ::.ctor
  IL_0026: stfld 0x04001582  // Actor::Keywords
  IL_002B: ldarg.0
  IL_002C: call 0x0A000008  // System.Object::.ctor
  IL_0031: ret
.end

.method 0x06001797 Actor::Watch
.header 0x3013 6 0x11000012
  IL_0000: ldloca.s 0
  IL_0002: ldc.i4.s 15
  IL_0004: ldc.i4.5
  IL_0005: call 0x0A0000C7  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::.ctor
  IL_000A: ldloca.s 0
  IL_000C: ldarg.0
  IL_000D: ldfld 0x0400157C  // Actor::Name
  IL_0012: call 0x0A0000CB  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_0017: ldloca.s 0
  IL_0019: ldstr 0x70005787  // "体力 "
  IL_001E: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_0023: ldloca.s 0
  IL_0025: ldarg.0
  IL_0026: ldfld 0x0400157E  // Actor::Hp
  IL_002B: call 0x2B000006  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_0030: ldloca.s 0
  IL_0032: ldstr 0x7000E685  // "/"
  IL_0037: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_003C: ldloca.s 0
  IL_003E: ldarg.0
  IL_003F: ldfld 0x0400157D  // Actor::Max
  IL_0044: call 0x2B000006  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_0049: ldloca.s 0
  IL_004B: ldstr 0x70029A62  // "　抽牌 +"
  IL_0050: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_0055: ldloca.s 0
  IL_0057: ldarg.0
  IL_0058: ldfld 0x0400157F  // Actor::Draw
  IL_005D: call 0x2B000006  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_0062: ldloca.s 0
  IL_0064: ldstr 0x70029A6E  // "　光芒 +"
  IL_0069: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_006E: ldloca.s 0
  IL_0070: ldarg.0
  IL_0071: ldfld 0x04001580  // Actor::Light
  IL_0076: call 0x2B000006  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_007B: ldloca.s 0
  IL_007D: ldstr 0x7000E759  // "　"
  IL_0082: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_0087: ldloca.s 0
  IL_0089: call 0x0A0000CE  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::ToStringAndClear
  IL_008E: ldstr 0x70002476  // " "
  IL_0093: ldarg.0
  IL_0094: ldfld 0x04001581  // Actor::Effects
  IL_0099: ldsfld 0x04001584  // <>c::<>9__8_0
  IL_009E: dup
  IL_009F: brtrue.s IL_00B8
  IL_00A1: pop
  IL_00A2: ldsfld 0x04001583  // <>c::<>9
  IL_00A7: ldftn 0x0600179A  // <>c::<Watch>b__8_0
  IL_00AD: newobj 0x0A000CCC  // ::.ctor
  IL_00B2: dup
  IL_00B3: stsfld 0x04001584  // <>c::<>9__8_0
  IL_00B8: call 0x2B0005FE  // System.Linq.Enumerable::Select
  IL_00BD: ldarg.0
  IL_00BE: ldfld 0x04001582  // Actor::Keywords
  IL_00C3: ldsfld 0x04001585  // <>c::<>9__8_1
  IL_00C8: dup
  IL_00C9: brtrue.s IL_00E2
  IL_00CB: pop
  IL_00CC: ldsfld 0x04001583  // <>c::<>9
  IL_00D1: ldftn 0x0600179B  // <>c::<Watch>b__8_1
  IL_00D7: newobj 0x0A000CCD  // ::.ctor
  IL_00DC: dup
  IL_00DD: stsfld 0x04001585  // <>c::<>9__8_1
  IL_00E2: call 0x2B0005FF  // System.Linq.Enumerable::Select
  IL_00E7: call 0x2B0000D0  // System.Linq.Enumerable::Concat
  IL_00EC: call 0x0A0001EE  // System.String::Join
  IL_00F1: call 0x0A0000DE  // System.String::Concat
  IL_00F6: ret
.end

.method 0x06001798 <>c::.cctor
.header 0x2 8 0x0
  IL_0000: newobj 0x06001799  // <>c::.ctor
  IL_0005: stsfld 0x04001583  // <>c::<>9
  IL_000A: ret
.end

.method 0x0600179A <>c::<Watch>b__8_0
.header 0x3013 3 0x11000531
  IL_0000: ldarga.s 1
  IL_0002: call 0x0A000CCE  // ::get_Key
  IL_0007: ldstr 0x70005BC7  // "×"
  IL_000C: ldarga.s 1
  IL_000E: call 0x0A000CCF  // ::get_Value
  IL_0013: stloc.0
  IL_0014: ldloca.s 0
  IL_0016: ldflda 0x0A000637  // ::Item1
  IL_001B: call 0x0A0002C7  // System.Int32::ToString
  IL_0020: call 0x0A00016E  // System.String::Concat
  IL_0025: ret
.end

.method 0x0600179B <>c::<Watch>b__8_1
.header 0x3013 3 0x11000020
  IL_0000: ldarga.s 1
  IL_0002: call 0x0A000CD0  // ::get_Key
  IL_0007: ldstr 0x70005BC7  // "×"
  IL_000C: ldarga.s 1
  IL_000E: call 0x0A000CD1  // ::get_Value
  IL_0013: stloc.0
  IL_0014: ldloca.s 0
  IL_0016: call 0x0A0002C7  // System.Int32::ToString
  IL_001B: call 0x0A00016E  // System.String::Concat
  IL_0020: ret
.end

.method 0x0600179C <>c::.cctor
.header 0x2 8 0x0
  IL_0000: newobj 0x0600179D  // <>c::.ctor
  IL_0005: stsfld 0x04001586  // <>c::<>9
  IL_000A: ret
.end

.method 0x060017A0 <>c::<.ctor>b__26_2
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: callvirt 0x06001A99  // RuinaModStudio.Services.VisualRule::get_Status
  IL_0006: ret
.end

.method 0x060017A1 <>c::<Trace>b__32_0
.header 0x2 8 0x0
  IL_0000: ldarg.2
  IL_0001: ldc.i4 1000
  IL_0006: beq.s IL_000F
  IL_0008: ldarg.1
  IL_0009: callvirt 0x0A00001C  // System.Object::ToString
  IL_000E: ret
  IL_000F: ldstr 0x70029A7A  // "已截断，前 1000 步。"
  IL_0014: ret
.end

.method 0x060017A2 <Frames>d__31::.ctor
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x0A000008  // System.Object::.ctor
  IL_0006: ldarg.0
  IL_0007: ldarg.1
  IL_0008: stfld 0x0400158B  // <Frames>d__31::<>1__state
  IL_000D: ldarg.0
  IL_000E: call 0x0A0004E5  // System.Environment::get_CurrentManagedThreadId
  IL_0013: stfld 0x0400158D  // <Frames>d__31::<>l__initialThreadId
  IL_0018: ret
.end

.method 0x060017A3 <Frames>d__31::System.IDisposable.Dispose
.header 0x301b 2 0x11000020
  IL_0000: ldarg.0
  IL_0001: ldfld 0x0400158B  // <Frames>d__31::<>1__state
  IL_0006: stloc.0
  IL_0007: ldloc.0
  IL_0008: ldc.i4.s -6
  IL_000A: sub
  IL_000B: switch IL_006C,IL_0062,IL_0058,IL_004E,IL_0076,IL_0076,IL_0076,IL_004E,IL_0058,IL_0076,IL_0076,IL_0076,IL_0076,IL_0062,IL_006C
  IL_004C: br.s IL_0076
  IL_004E: nop
  IL_004F: leave.s IL_0076
  IL_0051: ldarg.0
  IL_0052: call 0x060017A5  // <Frames>d__31::<>m__Finally1
  IL_0057: endfinally
  IL_0058: nop
  IL_0059: leave.s IL_0076
  IL_005B: ldarg.0
  IL_005C: call 0x060017A6  // <Frames>d__31::<>m__Finally2
  IL_0061: endfinally
  IL_0062: nop
  IL_0063: leave.s IL_0076
  IL_0065: ldarg.0
  IL_0066: call 0x060017A7  // <Frames>d__31::<>m__Finally3
  IL_006B: endfinally
  IL_006C: nop
  IL_006D: leave.s IL_0076
  IL_006F: ldarg.0
  IL_0070: call 0x060017A8  // <Frames>d__31::<>m__Finally4
  IL_0075: endfinally
  IL_0076: ldarg.0
  IL_0077: ldnull
  IL_0078: stfld 0x04001590  // <Frames>d__31::<>7__wrap2
  IL_007D: ldarg.0
  IL_007E: ldc.i4.s -2
  IL_0080: stfld 0x0400158B  // <Frames>d__31::<>1__state
  IL_0085: ret
.eh.small 2 79 2 81 7 0
.eh.small 2 89 2 91 7 0
.eh.small 2 99 2 101 7 0
.eh.small 2 109 2 111 7 0
.end

.method 0x060017A4 <Frames>d__31::MoveNext
.header 0x301b 4 0x11000532
  IL_0000: ldarg.0
  IL_0001: ldfld 0x0400158B  // <Frames>d__31::<>1__state
  IL_0006: stloc.1
  IL_0007: ldarg.0
  IL_0008: ldfld 0x0400158E  // <Frames>d__31::<>4__this
  IL_000D: stloc.2
  IL_000E: ldloc.1
  IL_000F: switch IL_003F,IL_00F8,IL_017C,IL_029C,IL_02F0,IL_034C,IL_042D,IL_0478,IL_04F1
  IL_0038: ldc.i4.0
  IL_0039: stloc.0
  IL_003A: leave IL_0546
  IL_003F: ldarg.0
  IL_0040: ldc.i4.m1
  IL_0041: stfld 0x0400158B  // <Frames>d__31::<>1__state
  IL_0046: ldarg.0
  IL_0047: ldc.i4.1
  IL_0048: stfld 0x0400158F  // <Frames>d__31::<i>5__2
  IL_004D: br IL_0525
  IL_0052: ldloc.2
  IL_0053: ldc.i4.0
  IL_0054: stfld 0x0400157A  // RuinaModStudio.Services.RuleSimulation::stopped
  IL_0059: ldloc.2
  IL_005A: ldloc.2
  IL_005B: ldfld 0x0400156E  // RuinaModStudio.Services.RuleSimulation::rule
  IL_0060: callvirt 0x06001A9D  // RuinaModStudio.Services.VisualRule::get_Target
  IL_0065: stfld 0x04001574  // RuinaModStudio.Services.RuleSimulation::target
  IL_006A: ldloc.2
  IL_006B: ldfld 0x0400156E  // RuinaModStudio.Services.RuleSimulation::rule
  IL_0070: callvirt 0x06001A89  // RuinaModStudio.Services.VisualRule::get_Trigger
  IL_0075: stloc.s 5
  IL_0077: ldloc.s 5
  IL_0079: ldc.i4.3
  IL_007A: sub
  IL_007B: ldc.i4.1
  IL_007C: bgt.un.s IL_0083
  IL_007E: ldc.i4.1
  IL_007F: stloc.s 6
  IL_0081: br.s IL_0086
  IL_0083: ldc.i4.0
  IL_0084: stloc.s 6
  IL_0086: ldloc.s 6
  IL_0088: brtrue.s IL_0097
  IL_008A: ldloc.2
  IL_008B: ldfld 0x04001570  // RuinaModStudio.Services.RuleSimulation::input
  IL_0090: callvirt 0x06001766  // RuinaModStudio.Services.RuleScenario::get_NewRound
  IL_0095: brfalse.s IL_009E
  IL_0097: ldloc.2
  IL_0098: ldc.i4.0
  IL_0099: stfld 0x04001577  // RuinaModStudio.Services.RuleSimulation::uses
  IL_009E: ldloc.2
  IL_009F: ldfld 0x0400156E  // RuinaModStudio.Services.RuleSimulation::rule
  IL_00A4: callvirt 0x06001A89  // RuinaModStudio.Services.VisualRule::get_Trigger
  IL_00A9: ldc.i4.3
  IL_00AA: beq.s IL_00B9
  IL_00AC: ldloc.2
  IL_00AD: ldfld 0x04001570  // RuinaModStudio.Services.RuleSimulation::input
  IL_00B2: callvirt 0x06001766  // RuinaModStudio.Services.RuleScenario::get_NewRound
  IL_00B7: brfalse.s IL_011A
  IL_00B9: ldarg.0
  IL_00BA: ldloc.2
  IL_00BB: ldc.i4.1
  IL_00BC: call 0x06001791  // RuinaModStudio.Services.RuleSimulation::Lifecycle
  IL_00C1: callvirt 0x0A000670  // ::GetEnumerator
  IL_00C6: stfld 0x04001590  // <Frames>d__31::<>7__wrap2
  IL_00CB: ldarg.0
  IL_00CC: ldc.i4.s -3
  IL_00CE: stfld 0x0400158B  // <Frames>d__31::<>1__state
  IL_00D3: br.s IL_0100
  IL_00D5: ldarg.0
  IL_00D6: ldfld 0x04001590  // <Frames>d__31::<>7__wrap2
  IL_00DB: callvirt 0x0A000671  // ::get_Current
  IL_00E0: stloc.s 7
  IL_00E2: ldarg.0
  IL_00E3: ldloc.s 7
  IL_00E5: stfld 0x0400158C  // <Frames>d__31::<>2__current
  IL_00EA: ldarg.0
  IL_00EB: ldc.i4.1
  IL_00EC: stfld 0x0400158B  // <Frames>d__31::<>1__state
  IL_00F1: ldc.i4.1
  IL_00F2: stloc.0
  IL_00F3: leave IL_0546
  IL_00F8: ldarg.0
  IL_00F9: ldc.i4.s -3
  IL_00FB: stfld 0x0400158B  // <Frames>d__31::<>1__state
  IL_0100: ldarg.0
  IL_0101: ldfld 0x04001590  // <Frames>d__31::<>7__wrap2
  IL_0106: callvirt 0x0A00005D  // System.Collections.IEnumerator::MoveNext
  IL_010B: brtrue.s IL_00D5
  IL_010D: ldarg.0
  IL_010E: call 0x060017A5  // <Frames>d__31::<>m__Finally1
  IL_0113: ldarg.0
  IL_0114: ldnull
  IL_0115: stfld 0x04001590  // <Frames>d__31::<>7__wrap2
  IL_011A: ldloc.2
  IL_011B: ldfld 0x0400156E  // RuinaModStudio.Services.RuleSimulation::rule
  IL_0120: callvirt 0x06001A89  // RuinaModStudio.Services.VisualRule::get_Trigger
  IL_0125: stloc.s 5
  IL_0127: ldloc.s 5
  IL_0129: ldc.i4.2
  IL_012A: beq.s IL_0131
  IL_012C: ldloc.s 5
  IL_012E: ldc.i4.6
  IL_012F: bne.un.s IL_0136
  IL_0131: ldc.i4.1
  IL_0132: stloc.s 6
  IL_0134: br.s IL_0139
  IL_0136: ldc.i4.0
  IL_0137: stloc.s 6
  IL_0139: ldloc.s 6
  IL_013B: brfalse.s IL_019E
  IL_013D: ldarg.0
  IL_013E: ldloc.2
  IL_013F: ldc.i4.3
  IL_0140: call 0x06001791  // RuinaModStudio.Services.RuleSimulation::Lifecycle
  IL_0145: callvirt 0x0A000670  // ::GetEnumerator
  IL_014A: stfld 0x04001590  // <Frames>d__31::<>7__wrap2
  IL_014F: ldarg.0
  IL_0150: ldc.i4.s -4
  IL_0152: stfld 0x0400158B  // <Frames>d__31::<>1__state
  IL_0157: br.s IL_0184
  IL_0159: ldarg.0
  IL_015A: ldfld 0x04001590  // <Frames>d__31::<>7__wrap2
  IL_015F: callvirt 0x0A000671  // ::get_Current
  IL_0164: stloc.s 8
  IL_0166: ldarg.0
  IL_0167: ldloc.s 8
  IL_0169: stfld 0x0400158C  // <Frames>d__31::<>2__current
  IL_016E: ldarg.0
  IL_016F: ldc.i4.2
  IL_0170: stfld 0x0400158B  // <Frames>d__31::<>1__state
  IL_0175: ldc.i4.1
  IL_0176: stloc.0
  IL_0177: leave IL_0546
  IL_017C: ldarg.0
  IL_017D: ldc.i4.s -4
  IL_017F: stfld 0x0400158B  // <Frames>d__31::<>1__state
  IL_0184: ldarg.0
  IL_0185: ldfld 0x04001590  // <Frames>d__31::<>7__wrap2
  IL_018A: callvirt 0x0A00005D  // System.Collections.IEnumerator::MoveNext
  IL_018F: brtrue.s IL_0159
  IL_0191: ldarg.0
  IL_0192: call 0x060017A6  // <Frames>d__31::<>m__Finally2
  IL_0197: ldarg.0
  IL_0198: ldnull
  IL_0199: stfld 0x04001590  // <Frames>d__31::<>7__wrap2
  IL_019E: ldloc.2
  IL_019F: ldfld 0x04001572  // RuinaModStudio.Services.RuleSimulation::actors
  IL_01A4: ldc.i4.0
  IL_01A5: ldelem.ref
  IL_01A6: stloc.3
  IL_01A7: ldloc.3
  IL_01A8: ldloc.2
  IL_01A9: ldfld 0x0400156E  // RuinaModStudio.Services.RuleSimulation::rule
  IL_01AE: callvirt 0x06001A89  // RuinaModStudio.Services.VisualRule::get_Trigger
  IL_01B3: ldc.i4.8
  IL_01B4: beq.s IL_01E0
  IL_01B6: ldloc.3
  IL_01B7: ldfld 0x0400157E  // Actor::Hp
  IL_01BC: ldloc.2
  IL_01BD: ldfld 0x04001578  // RuinaModStudio.Services.RuleSimulation::floor
  IL_01C2: call 0x0A000357  // System.Math::Min
  IL_01C7: ldloc.3
  IL_01C8: ldfld 0x0400157E  // Actor::Hp
  IL_01CD: ldloc.2
  IL_01CE: ldfld 0x04001570  // RuinaModStudio.Services.RuleSimulation::input
  IL_01D3: callvirt 0x06001764  // RuinaModStudio.Services.RuleScenario::get_Damage
  IL_01D8: sub
  IL_01D9: call 0x0A00019B  // System.Math::Max
  IL_01DE: br.s IL_01E1
  IL_01E0: ldc.i4.0
  IL_01E1: stfld 0x0400157E  // Actor::Hp
  IL_01E6: ldc.i4.6
  IL_01E7: ldc.i4.2
  IL_01E8: newobj 0x0A0000C7  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::.ctor
  IL_01ED: stloc.s 9
  IL_01EF: ldloca.s 9
  IL_01F1: ldstr 0x700018F7  // "第 "
  IL_01F6: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_01FB: ldloca.s 9
  IL_01FD: ldarg.0
  IL_01FE: ldfld 0x0400158F  // <Frames>d__31::<i>5__2
  IL_0203: call 0x2B000006  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_0208: ldloca.s 9
  IL_020A: ldstr 0x70029A96  // " 次　"
  IL_020F: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_0214: ldloca.s 9
  IL_0216: ldsfld 0x040016D1  // RuinaModStudio.Services.VisualRule::Labels
  IL_021B: ldloc.2
  IL_021C: ldfld 0x0400156E  // RuinaModStudio.Services.RuleSimulation::rule
  IL_0221: callvirt 0x06001A89  // RuinaModStudio.Services.VisualRule::get_Trigger
  IL_0226: ldelem.ref
  IL_0227: call 0x0A0000CB  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_022C: ldloca.s 9
  IL_022E: ldstr 0x7000E759  // "　"
  IL_0233: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_0238: ldloca.s 9
  IL_023A: call 0x0A0000CE  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::ToStringAndClear
  IL_023F: stloc.s 4
  IL_0241: ldloc.2
  IL_0242: ldfld 0x0400156E  // RuinaModStudio.Services.RuleSimulation::rule
  IL_0247: callvirt 0x06001A8B  // RuinaModStudio.Services.VisualRule::get_HpBelow
  IL_024C: ldc.i4.0
  IL_024D: ble.s IL_02A8
  IL_024F: ldloc.2
  IL_0250: call 0x0600178B  // RuinaModStudio.Services.RuleSimulation::get_Health
  IL_0255: conv.i8
  IL_0256: ldc.i4.s 100
  IL_0258: conv.i8
  IL_0259: mul
  IL_025A: ldloc.2
  IL_025B: ldfld 0x04001570  // RuinaModStudio.Services.RuleSimulation::input
  IL_0260: callvirt 0x06001754  // RuinaModStudio.Services.RuleScenario::get_Max
  IL_0265: conv.i8
  IL_0266: ldloc.2
  IL_0267: ldfld 0x0400156E  // RuinaModStudio.Services.RuleSimulation::rule
  IL_026C: callvirt 0x06001A8B  // RuinaModStudio.Services.VisualRule::get_HpBelow
  IL_0271: conv.i8
  IL_0272: mul
  IL_0273: blt.s IL_02A8
  IL_0275: ldarg.0
  IL_0276: ldloc.2
  IL_0277: ldloc.s 4
  IL_0279: ldstr 0x70029A9E  // "体力不满足条件"
  IL_027E: call 0x0A0000DE  // System.String::Concat
  IL_0283: ldc.i4.0
  IL_0284: call 0x0600178F  // RuinaModStudio.Services.RuleSimulation::Frame
  IL_0289: stfld 0x0400158C  // <Frames>d__31::<>2__current
  IL_028E: ldarg.0
  IL_028F: ldc.i4.3
  IL_0290: stfld 0x0400158B  // <Frames>d__31::<>1__state
  IL_0295: ldc.i4.1
  IL_0296: stloc.0
  IL_0297: leave IL_0546
  IL_029C: ldarg.0
  IL_029D: ldc.i4.m1
  IL_029E: stfld 0x0400158B  // <Frames>d__31::<>1__state
  IL_02A3: br IL_049A
  IL_02A8: ldloc.2
  IL_02A9: ldfld 0x0400156E  // RuinaModStudio.Services.RuleSimulation::rule
  IL_02AE: callvirt 0x06001A8D  // RuinaModStudio.Services.VisualRule::get_Limit
  IL_02B3: ldc.i4.0
  IL_02B4: ble.s IL_02FC
  IL_02B6: ldloc.2
  IL_02B7: ldfld 0x04001577  // RuinaModStudio.Services.RuleSimulation::uses
  IL_02BC: ldloc.2
  IL_02BD: ldfld 0x0400156E  // RuinaModStudio.Services.RuleSimulation::rule
  IL_02C2: callvirt 0x06001A8D  // RuinaModStudio.Services.VisualRule::get_Limit
  IL_02C7: blt.s IL_02FC
  IL_02C9: ldarg.0
  IL_02CA: ldloc.2
  IL_02CB: ldloc.s 4
  IL_02CD: ldstr 0x70029AAE  // "已达到本幕上限"
  IL_02D2: call 0x0A0000DE  // System.String::Concat
  IL_02D7: ldc.i4.0
  IL_02D8: call 0x0600178F  // RuinaModStudio.Services.RuleSimulation::Frame
  IL_02DD: stfld 0x0400158C  // <Frames>d__31::<>2__current
  IL_02E2: ldarg.0
  IL_02E3: ldc.i4.4
  IL_02E4: stfld 0x0400158B  // <Frames>d__31::<>1__state
  IL_02E9: ldc.i4.1
  IL_02EA: stloc.0
  IL_02EB: leave IL_0546
  IL_02F0: ldarg.0
  IL_02F1: ldc.i4.m1
  IL_02F2: stfld 0x0400158B  // <Frames>d__31::<>1__state
  IL_02F7: br IL_049A
  IL_02FC: ldloc.2
  IL_02FD: ldfld 0x0400156E  // RuinaModStudio.Services.RuleSimulation::rule
  IL_0302: callvirt 0x06001A9B  // RuinaModStudio.Services.VisualRule::get_Chance
  IL_0307: ldc.i4.s 100
  IL_0309: bge.s IL_0358
  IL_030B: ldloc.2
  IL_030C: ldfld 0x04001573  // RuinaModStudio.Services.RuleSimulation::random
  IL_0311: ldc.i4.s 100
  IL_0313: callvirt 0x0A000CD2  // System.Random::Next
  IL_0318: ldloc.2
  IL_0319: ldfld 0x0400156E  // RuinaModStudio.Services.RuleSimulation::rule
  IL_031E: callvirt 0x06001A9B  // RuinaModStudio.Services.VisualRule::get_Chance
  IL_0323: blt.s IL_0358
  IL_0325: ldarg.0
  IL_0326: ldloc.2
  IL_0327: ldloc.s 4
  IL_0329: ldstr 0x70029ABE  // "概率未命中"
  IL_032E: call 0x0A0000DE  // System.String::Concat
  IL_0333: ldc.i4.0
  IL_0334: call 0x0600178F  // RuinaModStudio.Services.RuleSimulation::Frame
  IL_0339: stfld 0x0400158C  // <Frames>d__31::<>2__current
  IL_033E: ldarg.0
  IL_033F: ldc.i4.5
  IL_0340: stfld 0x0400158B  // <Frames>d__31::<>1__state
  IL_0345: ldc.i4.1
  IL_0346: stloc.0
  IL_0347: leave IL_0546
  IL_034C: ldarg.0
  IL_034D: ldc.i4.m1
  IL_034E: stfld 0x0400158B  // <Frames>d__31::<>1__state
  IL_0353: br IL_049A
  IL_0358: ldloc.2
  IL_0359: ldloc.2
  IL_035A: ldfld 0x04001577  // RuinaModStudio.Services.RuleSimulation::uses
  IL_035F: ldc.i4.1
  IL_0360: add
  IL_0361: stfld 0x04001577  // RuinaModStudio.Services.RuleSimulation::uses
  IL_0366: ldloc.2
  IL_0367: call 0x06001789  // RuinaModStudio.Services.RuleSimulation::get_Triggered
  IL_036C: stloc.s 5
  IL_036E: ldloc.2
  IL_036F: ldloc.s 5
  IL_0371: ldc.i4.1
  IL_0372: add
  IL_0373: call 0x0600178A  // RuinaModStudio.Services.RuleSimulation::set_Triggered
  IL_0378: ldloc.2
  IL_0379: ldfld 0x0400156E  // RuinaModStudio.Services.RuleSimulation::rule
  IL_037E: callvirt 0x06001A8F  // RuinaModStudio.Services.VisualRule::get_Strength
  IL_0383: ldc.i4.0
  IL_0384: ble.s IL_03A4
  IL_0386: ldloc.2
  IL_0387: ldloc.2
  IL_0388: call 0x06001788  // RuinaModStudio.Services.RuleSimulation::get_Unit
  IL_038D: ldc.i4.s 10
  IL_038F: ldloc.2
  IL_0390: ldfld 0x0400156E  // RuinaModStudio.Services.RuleSimulation::rule
  IL_0395: callvirt 0x06001A8F  // RuinaModStudio.Services.VisualRule::get_Strength
  IL_039A: newobj 0x060017BF  // RuinaModStudio.Services.StatusAction::.ctor
  IL_039F: call 0x06001790  // RuinaModStudio.Services.RuleSimulation::Effect
  IL_03A4: ldloc.2
  IL_03A5: call 0x06001788  // RuinaModStudio.Services.RuleSimulation::get_Unit
  IL_03AA: ldloc.2
  IL_03AB: call 0x06001788  // RuinaModStudio.Services.RuleSimulation::get_Unit
  IL_03B0: ldfld 0x0400157D  // Actor::Max
  IL_03B5: ldloc.2
  IL_03B6: call 0x06001788  // RuinaModStudio.Services.RuleSimulation::get_Unit
  IL_03BB: ldfld 0x0400157E  // Actor::Hp
  IL_03C0: ldloc.2
  IL_03C1: ldfld 0x0400156E  // RuinaModStudio.Services.RuleSimulation::rule
  IL_03C6: callvirt 0x06001A91  // RuinaModStudio.Services.VisualRule::get_Heal
  IL_03CB: add
  IL_03CC: call 0x0A000357  // System.Math::Min
  IL_03D1: stfld 0x0400157E  // Actor::Hp
  IL_03D6: ldloc.2
  IL_03D7: call 0x06001788  // RuinaModStudio.Services.RuleSimulation::get_Unit
  IL_03DC: dup
  IL_03DD: ldfld 0x0400157F  // Actor::Draw
  IL_03E2: ldloc.2
  IL_03E3: ldfld 0x0400156E  // RuinaModStudio.Services.RuleSimulation::rule
  IL_03E8: callvirt 0x06001A93  // RuinaModStudio.Services.VisualRule::get_Draw
  IL_03ED: add
  IL_03EE: stfld 0x0400157F  // Actor::Draw
  IL_03F3: ldloc.2
  IL_03F4: call 0x06001788  // RuinaModStudio.Services.RuleSimulation::get_Unit
  IL_03F9: dup
  IL_03FA: ldfld 0x04001580  // Actor::Light
  IL_03FF: ldloc.2
  IL_0400: ldfld 0x0400156E  // RuinaModStudio.Services.RuleSimulation::rule
  IL_0405: callvirt 0x06001A95  // RuinaModStudio.Services.VisualRule::get_Light
  IL_040A: add
  IL_040B: stfld 0x04001580  // Actor::Light
  IL_0410: ldarg.0
  IL_0411: ldloc.2
  IL_0412: ldloc.s 4
  IL_0414: ldc.i4.0
  IL_0415: call 0x0600178F  // RuinaModStudio.Services.RuleSimulation::Frame
  IL_041A: stfld 0x0400158C  // <Frames>d__31::<>2__current
  IL_041F: ldarg.0
  IL_0420: ldc.i4.6
  IL_0421: stfld 0x0400158B  // <Frames>d__31::<>1__state
  IL_0426: ldc.i4.1
  IL_0427: stloc.0
  IL_0428: leave IL_0546
  IL_042D: ldarg.0
  IL_042E: ldc.i4.m1
  IL_042F: stfld 0x0400158B  // <Frames>d__31::<>1__state
  IL_0434: ldarg.0
  IL_0435: ldloc.2
  IL_0436: ldloc.2
  IL_0437: ldfld 0x0400156F  // RuinaModStudio.Services.RuleSimulation::nodes
  IL_043C: call 0x06001792  // RuinaModStudio.Services.RuleSimulation::Run
  IL_0441: callvirt 0x0A000670  // ::GetEnumerator
  IL_0446: stfld 0x04001590  // <Frames>d__31::<>7__wrap2
  IL_044B: ldarg.0
  IL_044C: ldc.i4.s -5
  IL_044E: stfld 0x0400158B  // <Frames>d__31::<>1__state
  IL_0453: br.s IL_0480
  IL_0455: ldarg.0
  IL_0456: ldfld 0x04001590  // <Frames>d__31::<>7__wrap2
  IL_045B: callvirt 0x0A000671  // ::get_Current
  IL_0460: stloc.s 10
  IL_0462: ldarg.0
  IL_0463: ldloc.s 10
  IL_0465: stfld 0x0400158C  // <Frames>d__31::<>2__current
  IL_046A: ldarg.0
  IL_046B: ldc.i4.7
  IL_046C: stfld 0x0400158B  // <Frames>d__31::<>1__state
  IL_0471: ldc.i4.1
  IL_0472: stloc.0
  IL_0473: leave IL_0546
  IL_0478: ldarg.0
  IL_0479: ldc.i4.s -5
  IL_047B: stfld 0x0400158B  // <Frames>d__31::<>1__state
  IL_0480: ldarg.0
  IL_0481: ldfld 0x04001590  // <Frames>d__31::<>7__wrap2
  IL_0486: callvirt 0x0A00005D  // System.Collections.IEnumerator::MoveNext
  IL_048B: brtrue.s IL_0455
  IL_048D: ldarg.0
  IL_048E: call 0x060017A7  // <Frames>d__31::<>m__Finally3
  IL_0493: ldarg.0
  IL_0494: ldnull
  IL_0495: stfld 0x04001590  // <Frames>d__31::<>7__wrap2
  IL_049A: ldloc.2
  IL_049B: ldfld 0x0400156E  // RuinaModStudio.Services.RuleSimulation::rule
  IL_04A0: callvirt 0x06001A89  // RuinaModStudio.Services.VisualRule::get_Trigger
  IL_04A5: ldc.i4.4
  IL_04A6: beq.s IL_04B5
  IL_04A8: ldloc.2
  IL_04A9: ldfld 0x04001570  // RuinaModStudio.Services.RuleSimulation::input
  IL_04AE: callvirt 0x06001766  // RuinaModStudio.Services.RuleScenario::get_NewRound
  IL_04B3: brfalse.s IL_0513
  IL_04B5: ldarg.0
  IL_04B6: ldloc.2
  IL_04B7: ldc.i4.2
  IL_04B8: call 0x06001791  // RuinaModStudio.Services.RuleSimulation::Lifecycle
  IL_04BD: callvirt 0x0A000670  // ::GetEnumerator
  IL_04C2: stfld 0x04001590  // <Frames>d__31::<>7__wrap2
  IL_04C7: ldarg.0
  IL_04C8: ldc.i4.s -6
  IL_04CA: stfld 0x0400158B  // <Frames>d__31::<>1__state
  IL_04CF: br.s IL_04F9
  IL_04D1: ldarg.0
  IL_04D2: ldfld 0x04001590  // <Frames>d__31::<>7__wrap2
  IL_04D7: callvirt 0x0A000671  // ::get_Current
  IL_04DC: stloc.s 11
  IL_04DE: ldarg.0
  IL_04DF: ldloc.s 11
  IL_04E1: stfld 0x0400158C  // <Frames>d__31::<>2__current
  IL_04E6: ldarg.0
  IL_04E7: ldc.i4.8
  IL_04E8: stfld 0x0400158B  // <Frames>d__31::<>1__state
  IL_04ED: ldc.i4.1
  IL_04EE: stloc.0
  IL_04EF: leave.s IL_0546
  IL_04F1: ldarg.0
  IL_04F2: ldc.i4.s -6
  IL_04F4: stfld 0x0400158B  // <Frames>d__31::<>1__state
  IL_04F9: ldarg.0
  IL_04FA: ldfld 0x04001590  // <Frames>d__31::<>7__wrap2
  IL_04FF: callvirt 0x0A00005D  // System.Collections.IEnumerator::MoveNext
  IL_0504: brtrue.s IL_04D1
  IL_0506: ldarg.0
  IL_0507: call 0x060017A8  // <Frames>d__31::<>m__Finally4
  IL_050C: ldarg.0
  IL_050D: ldnull
  IL_050E: stfld 0x04001590  // <Frames>d__31::<>7__wrap2
  IL_0513: ldarg.0
  IL_0514: ldfld 0x0400158F  // <Frames>d__31::<i>5__2
  IL_0519: stloc.s 5
  IL_051B: ldarg.0
  IL_051C: ldloc.s 5
  IL_051E: ldc.i4.1
  IL_051F: add
  IL_0520: stfld 0x0400158F  // <Frames>d__31::<i>5__2
  IL_0525: ldarg.0
  IL_0526: ldfld 0x0400158F  // <Frames>d__31::<i>5__2
  IL_052B: ldloc.2
  IL_052C: ldfld 0x04001570  // RuinaModStudio.Services.RuleSimulation::input
  IL_0531: callvirt 0x06001756  // RuinaModStudio.Services.RuleScenario::get_Events
  IL_0536: ble IL_0052
  IL_053B: ldc.i4.0
  IL_053C: stloc.0
  IL_053D: leave.s IL_0546
  IL_053F: ldarg.0
  IL_0540: call 0x060017A3  // <Frames>d__31::System.IDisposable.Dispose
  IL_0545: endfinally
  IL_0546: ldloc.0
  IL_0547: ret
.eh.fat 4 0 1343 1343 7 0
.end

.method 0x060017A5 <Frames>d__31::<>m__Finally1
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldc.i4.m1
  IL_0002: stfld 0x0400158B  // <Frames>d__31::<>1__state
  IL_0007: ldarg.0
  IL_0008: ldfld 0x04001590  // <Frames>d__31::<>7__wrap2
  IL_000D: brfalse.s IL_001A
  IL_000F: ldarg.0
  IL_0010: ldfld 0x04001590  // <Frames>d__31::<>7__wrap2
  IL_0015: callvirt 0x0A00005F  // System.IDisposable::Dispose
  IL_001A: ret
.end

.method 0x060017A9 <Frames>d__31::System.Collections.Generic.IEnumerator<RuinaModStudio.Services.RuleFrame>.get_Current
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x0400158C  // <Frames>d__31::<>2__current
  IL_0006: ret
.end

.method 0x060017AC <Frames>d__31::System.Collections.Generic.IEnumerable<RuinaModStudio.Services.RuleFrame>.GetEnumerator
.header 0x3013 2 0x11000533
  IL_0000: ldarg.0
  IL_0001: ldfld 0x0400158B  // <Frames>d__31::<>1__state
  IL_0006: ldc.i4.s -2
  IL_0008: bne.un.s IL_0022
  IL_000A: ldarg.0
  IL_000B: ldfld 0x0400158D  // <Frames>d__31::<>l__initialThreadId
  IL_0010: call 0x0A0004E5  // System.Environment::get_CurrentManagedThreadId
  IL_0015: bne.un.s IL_0022
  IL_0017: ldarg.0
  IL_0018: ldc.i4.0
  IL_0019: stfld 0x0400158B  // <Frames>d__31::<>1__state
  IL_001E: ldarg.0
  IL_001F: stloc.0
  IL_0020: br.s IL_0035
  IL_0022: ldc.i4.0
  IL_0023: newobj 0x060017A2  // <Frames>d__31::.ctor
  IL_0028: stloc.0
  IL_0029: ldloc.0
  IL_002A: ldarg.0
  IL_002B: ldfld 0x0400158E  // <Frames>d__31::<>4__this
  IL_0030: stfld 0x0400158E  // <Frames>d__31::<>4__this
  IL_0035: ldloc.0
  IL_0036: ret
.end

.method 0x060017AD <Frames>d__31::System.Collections.IEnumerable.GetEnumerator
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x060017AC  // <Frames>d__31::System.Collections.Generic.IEnumerable<RuinaModStudio.Services.RuleFrame>.GetEnumerator
  IL_0006: ret
.end

.method 0x060017AE <Lifecycle>d__29::.ctor
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x0A000008  // System.Object::.ctor
  IL_0006: ldarg.0
  IL_0007: ldarg.1
  IL_0008: stfld 0x04001591  // <Lifecycle>d__29::<>1__state
  IL_000D: ldarg.0
  IL_000E: call 0x0A0004E5  // System.Environment::get_CurrentManagedThreadId
  IL_0013: stfld 0x04001593  // <Lifecycle>d__29::<>l__initialThreadId
  IL_0018: ret
.end

.method 0x060017AF <Lifecycle>d__29::System.IDisposable.Dispose
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldnull
  IL_0002: stfld 0x04001597  // <Lifecycle>d__29::<>7__wrap1
  IL_0007: ldarg.0
  IL_0008: ldnull
  IL_0009: stfld 0x04001599  // <Lifecycle>d__29::<actor>5__4
  IL_000E: ldarg.0
  IL_000F: ldnull
  IL_0010: stfld 0x0400159A  // <Lifecycle>d__29::<>7__wrap4
  IL_0015: ldarg.0
  IL_0016: ldc.i4.s -2
  IL_0018: stfld 0x04001591  // <Lifecycle>d__29::<>1__state
  IL_001D: ret
.end

.method 0x060017B0 <Lifecycle>d__29::MoveNext
.header 0x3013 7 0x11000534
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04001591  // <Lifecycle>d__29::<>1__state
  IL_0006: stloc.0
  IL_0007: ldarg.0
  IL_0008: ldfld 0x04001594  // <Lifecycle>d__29::<>4__this
  IL_000D: stloc.1
  IL_000E: ldloc.0
  IL_000F: switch IL_0022,IL_0177,IL_01F8
  IL_0020: ldc.i4.0
  IL_0021: ret
  IL_0022: ldarg.0
  IL_0023: ldc.i4.m1
  IL_0024: stfld 0x04001591  // <Lifecycle>d__29::<>1__state
  IL_0029: ldarg.0
  IL_002A: ldloc.1
  IL_002B: ldfld 0x04001572  // RuinaModStudio.Services.RuleSimulation::actors
  IL_0030: stfld 0x04001597  // <Lifecycle>d__29::<>7__wrap1
  IL_0035: ldarg.0
  IL_0036: ldc.i4.0
  IL_0037: stfld 0x04001598  // <Lifecycle>d__29::<>7__wrap2
  IL_003C: br IL_023C
  IL_0041: ldarg.0
  IL_0042: ldarg.0
  IL_0043: ldfld 0x04001597  // <Lifecycle>d__29::<>7__wrap1
  IL_0048: ldarg.0
  IL_0049: ldfld 0x04001598  // <Lifecycle>d__29::<>7__wrap2
  IL_004E: ldelem.ref
  IL_004F: stfld 0x04001599  // <Lifecycle>d__29::<actor>5__4
  IL_0054: ldarg.0
  IL_0055: ldfld 0x04001595  // <Lifecycle>d__29::hook
  IL_005A: ldc.i4.1
  IL_005B: bne.un.s IL_006D
  IL_005D: ldarg.0
  IL_005E: ldfld 0x04001599  // <Lifecycle>d__29::<actor>5__4
  IL_0063: ldfld 0x04001582  // Actor::Keywords
  IL_0068: callvirt 0x0A000CD3  // ::Clear
  IL_006D: ldarg.0
  IL_006E: ldfld 0x04001595  // <Lifecycle>d__29::hook
  IL_0073: ldc.i4.3
  IL_0074: bne.un.s IL_0089
  IL_0076: ldarg.0
  IL_0077: ldfld 0x04001599  // <Lifecycle>d__29::<actor>5__4
  IL_007C: ldloc.1
  IL_007D: ldfld 0x04001572  // RuinaModStudio.Services.RuleSimulation::actors
  IL_0082: ldc.i4.0
  IL_0083: ldelem.ref
  IL_0084: bne.un IL_022E
  IL_0089: ldarg.0
  IL_008A: ldarg.0
  IL_008B: ldfld 0x04001599  // <Lifecycle>d__29::<actor>5__4
  IL_0090: ldfld 0x04001581  // Actor::Effects
  IL_0095: call 0x2B000600  // System.Linq.Enumerable::ToArray
  IL_009A: stfld 0x0400159A  // <Lifecycle>d__29::<>7__wrap4
  IL_009F: ldarg.0
  IL_00A0: ldc.i4.0
  IL_00A1: stfld 0x0400159B  // <Lifecycle>d__29::<>7__wrap5
  IL_00A6: br IL_020D
  IL_00AB: ldarg.0
  IL_00AC: ldfld 0x0400159A  // <Lifecycle>d__29::<>7__wrap4
  IL_00B1: ldarg.0
  IL_00B2: ldfld 0x0400159B  // <Lifecycle>d__29::<>7__wrap5
  IL_00B7: ldelem 0x1B000415
  IL_00BC: stloc.s 4
  IL_00BE: ldloca.s 4
  IL_00C0: ldloca.s 5
  IL_00C2: ldloca.s 6
  IL_00C4: call 0x0A000CD4  // ::Deconstruct
  IL_00C9: ldloc.s 5
  IL_00CB: stloc.2
  IL_00CC: ldloc.s 6
  IL_00CE: stloc.3
  IL_00CF: ldloc.1
  IL_00D0: ldfld 0x04001571  // RuinaModStudio.Services.RuleSimulation::statuses
  IL_00D5: ldloc.2
  IL_00D6: callvirt 0x0A000CD5  // ::get_Item
  IL_00DB: stloc.s 7
  IL_00DD: ldloc.1
  IL_00DE: ldarg.0
  IL_00DF: ldfld 0x04001599  // <Lifecycle>d__29::<actor>5__4
  IL_00E4: ldloc.s 7
  IL_00E6: callvirt 0x060017EE  // RuinaModStudio.Services.RuleStatus::Effects
  IL_00EB: ldarg.0
  IL_00EC: ldfld 0x04001595  // <Lifecycle>d__29::hook
  IL_00F1: ldelem.ref
  IL_00F2: call 0x06001790  // RuinaModStudio.Services.RuleSimulation::Effect
  IL_00F7: ldarg.0
  IL_00F8: ldfld 0x04001595  // <Lifecycle>d__29::hook
  IL_00FD: ldc.i4.2
  IL_00FE: bne.un IL_01A6
  IL_0103: ldloc.3
  IL_0104: ldfld 0x0A000637  // ::Item1
  IL_0109: ldloc.s 7
  IL_010B: callvirt 0x060017DE  // RuinaModStudio.Services.RuleStatus::get_Decay
  IL_0110: sub
  IL_0111: stloc.s 8
  IL_0113: ldloc.s 8
  IL_0115: ldc.i4.0
  IL_0116: ble.s IL_0121
  IL_0118: ldloc.3
  IL_0119: ldfld 0x0A000638  // ::Item2
  IL_011E: ldc.i4.1
  IL_011F: bne.un.s IL_0180
  IL_0121: ldarg.0
  IL_0122: ldfld 0x04001599  // <Lifecycle>d__29::<actor>5__4
  IL_0127: ldfld 0x04001581  // Actor::Effects
  IL_012C: ldloc.2
  IL_012D: callvirt 0x0A000CD6  // ::Remove
  IL_0132: pop
  IL_0133: ldloc.1
  IL_0134: ldarg.0
  IL_0135: ldfld 0x04001599  // <Lifecycle>d__29::<actor>5__4
  IL_013A: ldloc.s 7
  IL_013C: callvirt 0x060017EA  // RuinaModStudio.Services.RuleStatus::get_Expire
  IL_0141: call 0x06001790  // RuinaModStudio.Services.RuleSimulation::Effect
  IL_0146: ldarg.0
  IL_0147: ldloc.1
  IL_0148: ldarg.0
  IL_0149: ldfld 0x04001599  // <Lifecycle>d__29::<actor>5__4
  IL_014E: ldfld 0x0400157C  // Actor::Name
  IL_0153: ldstr 0x70002476  // " "
  IL_0158: ldloc.2
  IL_0159: ldstr 0x70029ACA  // " 消失"
  IL_015E: call 0x0A0002D2  // System.String::Concat
  IL_0163: ldc.i4.0
  IL_0164: call 0x0600178F  // RuinaModStudio.Services.RuleSimulation::Frame
  IL_0169: stfld 0x04001592  // <Lifecycle>d__29::<>2__current
  IL_016E: ldarg.0
  IL_016F: ldc.i4.1
  IL_0170: stfld 0x04001591  // <Lifecycle>d__29::<>1__state
  IL_0175: ldc.i4.1
  IL_0176: ret
  IL_0177: ldarg.0
  IL_0178: ldc.i4.m1
  IL_0179: stfld 0x04001591  // <Lifecycle>d__29::<>1__state
  IL_017E: br.s IL_01FF
  IL_0180: ldarg.0
  IL_0181: ldfld 0x04001599  // <Lifecycle>d__29::<actor>5__4
  IL_0186: ldfld 0x04001581  // Actor::Effects
  IL_018B: ldloc.2
  IL_018C: ldloc.s 8
  IL_018E: ldc.i4.0
  IL_018F: ldloc.3
  IL_0190: ldfld 0x0A000638  // ::Item2
  IL_0195: ldc.i4.1
  IL_0196: sub
  IL_0197: call 0x0A00019B  // System.Math::Max
  IL_019C: newobj 0x0A0008A3  // ::.ctor
  IL_01A1: callvirt 0x0A000CC7  // ::set_Item
  IL_01A6: ldarg.0
  IL_01A7: ldloc.1
  IL_01A8: ldc.i4.5
  IL_01A9: newarr 0x01000006  // System.String
  IL_01AE: dup
  IL_01AF: ldc.i4.0
  IL_01B0: ldarg.0
  IL_01B1: ldfld 0x04001599  // <Lifecycle>d__29::<actor>5__4
  IL_01B6: ldfld 0x0400157C  // Actor::Name
  IL_01BB: stelem.ref
  IL_01BC: dup
  IL_01BD: ldc.i4.1
  IL_01BE: ldstr 0x70002476  // " "
  IL_01C3: stelem.ref
  IL_01C4: dup
  IL_01C5: ldc.i4.2
  IL_01C6: ldloc.2
  IL_01C7: stelem.ref
  IL_01C8: dup
  IL_01C9: ldc.i4.3
  IL_01CA: ldstr 0x70002476  // " "
  IL_01CF: stelem.ref
  IL_01D0: dup
  IL_01D1: ldc.i4.4
  IL_01D2: ldsfld 0x040015B8  // RuinaModStudio.Services.RuleStatus::Hooks
  IL_01D7: ldarg.0
  IL_01D8: ldfld 0x04001595  // <Lifecycle>d__29::hook
  IL_01DD: ldelem.ref
  IL_01DE: stelem.ref
  IL_01DF: call 0x0A000912  // System.String::Concat
  IL_01E4: ldc.i4.0
  IL_01E5: call 0x0600178F  // RuinaModStudio.Services.RuleSimulation::Frame
  IL_01EA: stfld 0x04001592  // <Lifecycle>d__29::<>2__current
  IL_01EF: ldarg.0
  IL_01F0: ldc.i4.2
  IL_01F1: stfld 0x04001591  // <Lifecycle>d__29::<>1__state
  IL_01F6: ldc.i4.1
  IL_01F7: ret
  IL_01F8: ldarg.0
  IL_01F9: ldc.i4.m1
  IL_01FA: stfld 0x04001591  // <Lifecycle>d__29::<>1__state
  IL_01FF: ldarg.0
  IL_0200: ldarg.0
  IL_0201: ldfld 0x0400159B  // <Lifecycle>d__29::<>7__wrap5
  IL_0206: ldc.i4.1
  IL_0207: add
  IL_0208: stfld 0x0400159B  // <Lifecycle>d__29::<>7__wrap5
  IL_020D: ldarg.0
  IL_020E: ldfld 0x0400159B  // <Lifecycle>d__29::<>7__wrap5
  IL_0213: ldarg.0
  IL_0214: ldfld 0x0400159A  // <Lifecycle>d__29::<>7__wrap4
  IL_0219: ldlen
  IL_021A: conv.i4
  IL_021B: blt IL_00AB
  IL_0220: ldarg.0
  IL_0221: ldnull
  IL_0222: stfld 0x0400159A  // <Lifecycle>d__29::<>7__wrap4
  IL_0227: ldarg.0
  IL_0228: ldnull
  IL_0229: stfld 0x04001599  // <Lifecycle>d__29::<actor>5__4
  IL_022E: ldarg.0
  IL_022F: ldarg.0
  IL_0230: ldfld 0x04001598  // <Lifecycle>d__29::<>7__wrap2
  IL_0235: ldc.i4.1
  IL_0236: add
  IL_0237: stfld 0x04001598  // <Lifecycle>d__29::<>7__wrap2
  IL_023C: ldarg.0
  IL_023D: ldfld 0x04001598  // <Lifecycle>d__29::<>7__wrap2
  IL_0242: ldarg.0
  IL_0243: ldfld 0x04001597  // <Lifecycle>d__29::<>7__wrap1
  IL_0248: ldlen
  IL_0249: conv.i4
  IL_024A: blt IL_0041
  IL_024F: ldarg.0
  IL_0250: ldnull
  IL_0251: stfld 0x04001597  // <Lifecycle>d__29::<>7__wrap1
  IL_0256: ldc.i4.0
  IL_0257: ret
.end

.method 0x060017B1 <Lifecycle>d__29::System.Collections.Generic.IEnumerator<RuinaModStudio.Services.RuleFrame>.get_Current
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04001592  // <Lifecycle>d__29::<>2__current
  IL_0006: ret
.end

.method 0x060017B4 <Lifecycle>d__29::System.Collections.Generic.IEnumerable<RuinaModStudio.Services.RuleFrame>.GetEnumerator
.header 0x3013 2 0x11000535
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04001591  // <Lifecycle>d__29::<>1__state
  IL_0006: ldc.i4.s -2
  IL_0008: bne.un.s IL_0022
  IL_000A: ldarg.0
  IL_000B: ldfld 0x04001593  // <Lifecycle>d__29::<>l__initialThreadId
  IL_0010: call 0x0A0004E5  // System.Environment::get_CurrentManagedThreadId
  IL_0015: bne.un.s IL_0022
  IL_0017: ldarg.0
  IL_0018: ldc.i4.0
  IL_0019: stfld 0x04001591  // <Lifecycle>d__29::<>1__state
  IL_001E: ldarg.0
  IL_001F: stloc.0
  IL_0020: br.s IL_0035
  IL_0022: ldc.i4.0
  IL_0023: newobj 0x060017AE  // <Lifecycle>d__29::.ctor
  IL_0028: stloc.0
  IL_0029: ldloc.0
  IL_002A: ldarg.0
  IL_002B: ldfld 0x04001594  // <Lifecycle>d__29::<>4__this
  IL_0030: stfld 0x04001594  // <Lifecycle>d__29::<>4__this
  IL_0035: ldloc.0
  IL_0036: ldarg.0
  IL_0037: ldfld 0x04001596  // <Lifecycle>d__29::<>3__hook
  IL_003C: stfld 0x04001595  // <Lifecycle>d__29::hook
  IL_0041: ldloc.0
  IL_0042: ret
.end

.method 0x060017B5 <Lifecycle>d__29::System.Collections.IEnumerable.GetEnumerator
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x060017B4  // <Lifecycle>d__29::System.Collections.Generic.IEnumerable<RuinaModStudio.Services.RuleFrame>.GetEnumerator
  IL_0006: ret
.end

.method 0x060017B6 <Run>d__30::.ctor
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x0A000008  // System.Object::.ctor
  IL_0006: ldarg.0
  IL_0007: ldarg.1
  IL_0008: stfld 0x0400159C  // <Run>d__30::<>1__state
  IL_000D: ldarg.0
  IL_000E: call 0x0A0004E5  // System.Environment::get_CurrentManagedThreadId
  IL_0013: stfld 0x0400159E  // <Run>d__30::<>l__initialThreadId
  IL_0018: ret
.end

.method 0x060017B7 <Run>d__30::System.IDisposable.Dispose
.header 0x301b 2 0x11000020
  IL_0000: ldarg.0
  IL_0001: ldfld 0x0400159C  // <Run>d__30::<>1__state
  IL_0006: stloc.0
  IL_0007: ldloc.0
  IL_0008: ldc.i4.s -3
  IL_000A: beq.s IL_0010
  IL_000C: ldloc.0
  IL_000D: ldc.i4.3
  IL_000E: bne.un.s IL_001A
  IL_0010: nop
  IL_0011: leave.s IL_001A
  IL_0013: ldarg.0
  IL_0014: call 0x060017B9  // <Run>d__30::<>m__Finally1
  IL_0019: endfinally
  IL_001A: ldarg.0
  IL_001B: ldnull
  IL_001C: stfld 0x040015A2  // <Run>d__30::<>7__wrap1
  IL_0021: ldarg.0
  IL_0022: ldnull
  IL_0023: stfld 0x040015A4  // <Run>d__30::<n>5__4
  IL_0028: ldarg.0
  IL_0029: ldnull
  IL_002A: stfld 0x040015A6  // <Run>d__30::<>7__wrap5
  IL_002F: ldarg.0
  IL_0030: ldc.i4.s -2
  IL_0032: stfld 0x0400159C  // <Run>d__30::<>1__state
  IL_0037: ret
.eh.small 2 17 2 19 7 0
.end

.method 0x060017B8 <Run>d__30::MoveNext
.header 0x301b 5 0x11000536
  IL_0000: ldarg.0
  IL_0001: ldfld 0x0400159C  // <Run>d__30::<>1__state
  IL_0006: stloc.1
  IL_0007: ldarg.0
  IL_0008: ldfld 0x040015A1  // <Run>d__30::<>4__this
  IL_000D: stloc.2
  IL_000E: ldloc.1
  IL_000F: switch IL_002F,IL_00AD,IL_01F4,IL_0262,IL_0530
  IL_0028: ldc.i4.0
  IL_0029: stloc.0
  IL_002A: leave IL_0571
  IL_002F: ldarg.0
  IL_0030: ldc.i4.m1
  IL_0031: stfld 0x0400159C  // <Run>d__30::<>1__state
  IL_0036: ldarg.0
  IL_0037: ldarg.0
  IL_0038: ldfld 0x0400159F  // <Run>d__30::steps
  IL_003D: stfld 0x040015A2  // <Run>d__30::<>7__wrap1
  IL_0042: ldarg.0
  IL_0043: ldc.i4.0
  IL_0044: stfld 0x040015A3  // <Run>d__30::<>7__wrap2
  IL_0049: br IL_054C
  IL_004E: ldarg.0
  IL_004F: ldarg.0
  IL_0050: ldfld 0x040015A2  // <Run>d__30::<>7__wrap1
  IL_0055: ldarg.0
  IL_0056: ldfld 0x040015A3  // <Run>d__30::<>7__wrap2
  IL_005B: ldelem.ref
  IL_005C: stfld 0x040015A4  // <Run>d__30::<n>5__4
  IL_0061: ldloc.2
  IL_0062: ldfld 0x0400157A  // RuinaModStudio.Services.RuleSimulation::stopped
  IL_0067: brfalse.s IL_0070
  IL_0069: ldc.i4.0
  IL_006A: stloc.0
  IL_006B: leave IL_0571
  IL_0070: ldarg.0
  IL_0071: ldfld 0x040015A4  // <Run>d__30::<n>5__4
  IL_0076: callvirt 0x06001291  // RuinaModStudio.Services.FlowNode::get_Breakpoint
  IL_007B: brfalse.s IL_00B4
  IL_007D: ldarg.0
  IL_007E: ldloc.2
  IL_007F: ldstr 0x70029AD2  // "断点 · "
  IL_0084: ldarg.0
  IL_0085: ldfld 0x040015A4  // <Run>d__30::<n>5__4
  IL_008A: callvirt 0x060012A1  // RuinaModStudio.Services.FlowNode::get_Label
  IL_008F: call 0x0A0000DE  // System.String::Concat
  IL_0094: ldc.i4.1
  IL_0095: call 0x0600178F  // RuinaModStudio.Services.RuleSimulation::Frame
  IL_009A: stfld 0x0400159D  // <Run>d__30::<>2__current
  IL_009F: ldarg.0
  IL_00A0: ldc.i4.1
  IL_00A1: stfld 0x0400159C  // <Run>d__30::<>1__state
  IL_00A6: ldc.i4.1
  IL_00A7: stloc.0
  IL_00A8: leave IL_0571
  IL_00AD: ldarg.0
  IL_00AE: ldc.i4.m1
  IL_00AF: stfld 0x0400159C  // <Run>d__30::<>1__state
  IL_00B4: ldarg.0
  IL_00B5: ldfld 0x040015A4  // <Run>d__30::<n>5__4
  IL_00BA: callvirt 0x06001283  // RuinaModStudio.Services.FlowNode::get_Value
  IL_00BF: stloc.3
  IL_00C0: ldarg.0
  IL_00C1: ldfld 0x040015A4  // <Run>d__30::<n>5__4
  IL_00C6: callvirt 0x0600129C  // RuinaModStudio.Services.FlowNode::get_Branch
  IL_00CB: brfalse IL_0289
  IL_00D0: ldarg.0
  IL_00D1: ldfld 0x040015A4  // <Run>d__30::<n>5__4
  IL_00D6: callvirt 0x06001281  // RuinaModStudio.Services.FlowNode::get_Op
  IL_00DB: stloc.s 6
  IL_00DD: ldloc.s 6
  IL_00DF: switch IL_00FF,IL_0127,IL_013B,IL_014B
  IL_00F4: ldloc.s 6
  IL_00F6: ldc.i4.s 20
  IL_00F8: beq.s IL_0158
  IL_00FA: br IL_0182
  IL_00FF: ldloc.2
  IL_0100: call 0x06001788  // RuinaModStudio.Services.RuleSimulation::get_Unit
  IL_0105: ldfld 0x0400157E  // Actor::Hp
  IL_010A: conv.i8
  IL_010B: ldc.i4.s 100
  IL_010D: conv.i8
  IL_010E: mul
  IL_010F: ldloc.2
  IL_0110: call 0x06001788  // RuinaModStudio.Services.RuleSimulation::get_Unit
  IL_0115: ldfld 0x0400157D  // Actor::Max
  IL_011A: conv.i8
  IL_011B: ldloc.3
  IL_011C: conv.i8
  IL_011D: mul
  IL_011E: clt
  IL_0120: stloc.s 5
  IL_0122: br IL_01A8
  IL_0127: ldloc.2
  IL_0128: ldfld 0x04001573  // RuinaModStudio.Services.RuleSimulation::random
  IL_012D: ldc.i4.s 100
  IL_012F: callvirt 0x0A000CD2  // System.Random::Next
  IL_0134: ldloc.3
  IL_0135: clt
  IL_0137: stloc.s 5
  IL_0139: br.s IL_01A8
  IL_013B: ldloc.2
  IL_013C: ldfld 0x04001575  // RuinaModStudio.Services.RuleSimulation::counter
  IL_0141: ldloc.3
  IL_0142: clt
  IL_0144: ldc.i4.0
  IL_0145: ceq
  IL_0147: stloc.s 5
  IL_0149: br.s IL_01A8
  IL_014B: ldloc.2
  IL_014C: ldfld 0x04001576  // RuinaModStudio.Services.RuleSimulation::phase
  IL_0151: ldloc.3
  IL_0152: ceq
  IL_0154: stloc.s 5
  IL_0156: br.s IL_01A8
  IL_0158: ldloc.2
  IL_0159: call 0x06001788  // RuinaModStudio.Services.RuleSimulation::get_Unit
  IL_015E: ldfld 0x04001581  // Actor::Effects
  IL_0163: ldarg.0
  IL_0164: ldfld 0x040015A4  // <Run>d__30::<n>5__4
  IL_0169: callvirt 0x0600128B  // RuinaModStudio.Services.FlowNode::get_Arg
  IL_016E: call 0x2B000601  // System.Collections.Generic.CollectionExtensions::GetValueOrDefault
  IL_0173: ldfld 0x0A000637  // ::Item1
  IL_0178: ldloc.3
  IL_0179: clt
  IL_017B: ldc.i4.0
  IL_017C: ceq
  IL_017E: stloc.s 5
  IL_0180: br.s IL_01A8
  IL_0182: ldloc.2
  IL_0183: call 0x06001788  // RuinaModStudio.Services.RuleSimulation::get_Unit
  IL_0188: ldfld 0x0400157E  // Actor::Hp
  IL_018D: conv.i8
  IL_018E: ldc.i4.s 100
  IL_0190: conv.i8
  IL_0191: mul
  IL_0192: ldloc.2
  IL_0193: call 0x06001788  // RuinaModStudio.Services.RuleSimulation::get_Unit
  IL_0198: ldfld 0x0400157D  // Actor::Max
  IL_019D: conv.i8
  IL_019E: ldloc.3
  IL_019F: conv.i8
  IL_01A0: mul
  IL_01A1: clt
  IL_01A3: ldc.i4.0
  IL_01A4: ceq
  IL_01A6: stloc.s 5
  IL_01A8: ldarg.0
  IL_01A9: ldloc.s 5
  IL_01AB: stfld 0x040015A5  // <Run>d__30::<yes>5__5
  IL_01B0: ldarg.0
  IL_01B1: ldloc.2
  IL_01B2: ldarg.0
  IL_01B3: ldfld 0x040015A4  // <Run>d__30::<n>5__4
  IL_01B8: callvirt 0x060012A1  // RuinaModStudio.Services.FlowNode::get_Label
  IL_01BD: ldstr 0x7001B6F5  // " → "
  IL_01C2: ldarg.0
  IL_01C3: ldfld 0x040015A5  // <Run>d__30::<yes>5__5
  IL_01C8: brtrue.s IL_01D1
  IL_01CA: ldstr 0x70029ADE  // "不成立"
  IL_01CF: br.s IL_01D6
  IL_01D1: ldstr 0x7000FB7C  // "成立"
  IL_01D6: call 0x0A00016E  // System.String::Concat
  IL_01DB: ldc.i4.0
  IL_01DC: call 0x0600178F  // RuinaModStudio.Services.RuleSimulation::Frame
  IL_01E1: stfld 0x0400159D  // <Run>d__30::<>2__current
  IL_01E6: ldarg.0
  IL_01E7: ldc.i4.2
  IL_01E8: stfld 0x0400159C  // <Run>d__30::<>1__state
  IL_01ED: ldc.i4.1
  IL_01EE: stloc.0
  IL_01EF: leave IL_0571
  IL_01F4: ldarg.0
  IL_01F5: ldc.i4.m1
  IL_01F6: stfld 0x0400159C  // <Run>d__30::<>1__state
  IL_01FB: ldarg.0
  IL_01FC: ldloc.2
  IL_01FD: ldarg.0
  IL_01FE: ldfld 0x040015A5  // <Run>d__30::<yes>5__5
  IL_0203: brtrue.s IL_0212
  IL_0205: ldarg.0
  IL_0206: ldfld 0x040015A4  // <Run>d__30::<n>5__4
  IL_020B: callvirt 0x06001287  // RuinaModStudio.Services.FlowNode::get_No
  IL_0210: br.s IL_021D
  IL_0212: ldarg.0
  IL_0213: ldfld 0x040015A4  // <Run>d__30::<n>5__4
  IL_0218: callvirt 0x06001285  // RuinaModStudio.Services.FlowNode::get_Yes
  IL_021D: dup
  IL_021E: brtrue.s IL_0226
  IL_0220: pop
  IL_0221: call 0x2B000179  // System.Array::Empty
  IL_0226: call 0x06001792  // RuinaModStudio.Services.RuleSimulation::Run
  IL_022B: callvirt 0x0A000670  // ::GetEnumerator
  IL_0230: stfld 0x040015A6  // <Run>d__30::<>7__wrap5
  IL_0235: ldarg.0
  IL_0236: ldc.i4.s -3
  IL_0238: stfld 0x0400159C  // <Run>d__30::<>1__state
  IL_023D: br.s IL_026A
  IL_023F: ldarg.0
  IL_0240: ldfld 0x040015A6  // <Run>d__30::<>7__wrap5
  IL_0245: callvirt 0x0A000671  // ::get_Current
  IL_024A: stloc.s 7
  IL_024C: ldarg.0
  IL_024D: ldloc.s 7
  IL_024F: stfld 0x0400159D  // <Run>d__30::<>2__current
  IL_0254: ldarg.0
  IL_0255: ldc.i4.3
  IL_0256: stfld 0x0400159C  // <Run>d__30::<>1__state
  IL_025B: ldc.i4.1
  IL_025C: stloc.0
  IL_025D: leave IL_0571
  IL_0262: ldarg.0
  IL_0263: ldc.i4.s -3
  IL_0265: stfld 0x0400159C  // <Run>d__30::<>1__state
  IL_026A: ldarg.0
  IL_026B: ldfld 0x040015A6  // <Run>d__30::<>7__wrap5
  IL_0270: callvirt 0x0A00005D  // System.Collections.IEnumerator::MoveNext
  IL_0275: brtrue.s IL_023F
  IL_0277: ldarg.0
  IL_0278: call 0x060017B9  // <Run>d__30::<>m__Finally1
  IL_027D: ldarg.0
  IL_027E: ldnull
  IL_027F: stfld 0x040015A6  // <Run>d__30::<>7__wrap5
  IL_0284: br IL_053E
  IL_0289: ldarg.0
  IL_028A: ldfld 0x040015A4  // <Run>d__30::<n>5__4
  IL_028F: callvirt 0x060012A1  // RuinaModStudio.Services.FlowNode::get_Label
  IL_0294: stloc.s 4
  IL_0296: ldarg.0
  IL_0297: ldfld 0x040015A4  // <Run>d__30::<n>5__4
  IL_029C: callvirt 0x06001281  // RuinaModStudio.Services.FlowNode::get_Op
  IL_02A1: stloc.s 6
  IL_02A3: ldloc.s 6
  IL_02A5: ldc.i4.7
  IL_02A6: blt.s IL_0326
  IL_02A8: ldloc.s 6
  IL_02AA: ldc.i4.s 18
  IL_02AC: ble IL_0382
  IL_02B1: ldloc.s 6
  IL_02B3: ldc.i4.s 38
  IL_02B5: bgt.s IL_030F
  IL_02B7: ldloc.s 6
  IL_02B9: ldc.i4.s 19
  IL_02BB: sub
  IL_02BC: switch IL_03A4,IL_0508,IL_0423,IL_046F,IL_048C,IL_049C,IL_04A5,IL_04AE,IL_0508,IL_0508,IL_0508,IL_0508,IL_0508,IL_04D0,IL_0508,IL_04E0
  IL_0301: ldloc.s 6
  IL_0303: ldc.i4.s 38
  IL_0305: beq IL_04EB
  IL_030A: br IL_0508
  IL_030F: ldloc.s 6
  IL_0311: ldc.i4.s 41
  IL_0313: beq IL_04F6
  IL_0318: ldloc.s 6
  IL_031A: ldc.i4.s 45
  IL_031C: beq IL_04FF
  IL_0321: br IL_0508
  IL_0326: ldloc.s 6
  IL_0328: ldc.i4.4
  IL_0329: sub
  IL_032A: switch IL_0340,IL_035D,IL_0376
  IL_033B: br IL_0508
  IL_0340: ldloc.2
  IL_0341: ldc.i4 999
  IL_0346: ldloc.2
  IL_0347: ldfld 0x04001575  // RuinaModStudio.Services.RuleSimulation::counter
  IL_034C: ldloc.3
  IL_034D: add
  IL_034E: call 0x0A000357  // System.Math::Min
  IL_0353: stfld 0x04001575  // RuinaModStudio.Services.RuleSimulation::counter
  IL_0358: br IL_0516
  IL_035D: ldloc.2
  IL_035E: ldc.i4.0
  IL_035F: ldloc.2
  IL_0360: ldfld 0x04001575  // RuinaModStudio.Services.RuleSimulation::counter
  IL_0365: ldloc.3
  IL_0366: sub
  IL_0367: call 0x0A00019B  // System.Math::Max
  IL_036C: stfld 0x04001575  // RuinaModStudio.Services.RuleSimulation::counter
  IL_0371: br IL_0516
  IL_0376: ldloc.2
  IL_0377: ldloc.3
  IL_0378: stfld 0x04001576  // RuinaModStudio.Services.RuleSimulation::phase
  IL_037D: br IL_0516
  IL_0382: ldloc.2
  IL_0383: ldloc.2
  IL_0384: call 0x06001788  // RuinaModStudio.Services.RuleSimulation::get_Unit
  IL_0389: ldarg.0
  IL_038A: ldfld 0x040015A4  // <Run>d__30::<n>5__4
  IL_038F: callvirt 0x06001281  // RuinaModStudio.Services.FlowNode::get_Op
  IL_0394: ldloc.3
  IL_0395: newobj 0x060017BF  // RuinaModStudio.Services.StatusAction::.ctor
  IL_039A: call 0x06001790  // RuinaModStudio.Services.RuleSimulation::Effect
  IL_039F: br IL_0516
  IL_03A4: ldloc.2
  IL_03A5: ldfld 0x04001571  // RuinaModStudio.Services.RuleSimulation::statuses
  IL_03AA: ldarg.0
  IL_03AB: ldfld 0x040015A4  // <Run>d__30::<n>5__4
  IL_03B0: callvirt 0x0600128B  // RuinaModStudio.Services.FlowNode::get_Arg
  IL_03B5: callvirt 0x0A000CD5  // ::get_Item
  IL_03BA: stloc.s 8
  IL_03BC: ldloc.2
  IL_03BD: call 0x06001788  // RuinaModStudio.Services.RuleSimulation::get_Unit
  IL_03C2: ldfld 0x04001581  // Actor::Effects
  IL_03C7: ldarg.0
  IL_03C8: ldfld 0x040015A4  // <Run>d__30::<n>5__4
  IL_03CD: callvirt 0x0600128B  // RuinaModStudio.Services.FlowNode::get_Arg
  IL_03D2: ldloc.s 8
  IL_03D4: ldloc.2
  IL_03D5: call 0x06001788  // RuinaModStudio.Services.RuleSimulation::get_Unit
  IL_03DA: ldfld 0x04001581  // Actor::Effects
  IL_03DF: ldarg.0
  IL_03E0: ldfld 0x040015A4  // <Run>d__30::<n>5__4
  IL_03E5: callvirt 0x0600128B  // RuinaModStudio.Services.FlowNode::get_Arg
  IL_03EA: call 0x2B000601  // System.Collections.Generic.CollectionExtensions::GetValueOrDefault
  IL_03EF: ldfld 0x0A000637  // ::Item1
  IL_03F4: ldloc.3
  IL_03F5: callvirt 0x060017F0  // RuinaModStudio.Services.RuleStatus::Combine
  IL_03FA: ldloc.s 8
  IL_03FC: callvirt 0x060017E0  // RuinaModStudio.Services.RuleStatus::get_Duration
  IL_0401: newobj 0x0A0008A3  // ::.ctor
  IL_0406: callvirt 0x0A000CC7  // ::set_Item
  IL_040B: ldloc.2
  IL_040C: ldloc.2
  IL_040D: call 0x06001788  // RuinaModStudio.Services.RuleSimulation::get_Unit
  IL_0412: ldloc.s 8
  IL_0414: callvirt 0x060017E2  // RuinaModStudio.Services.RuleStatus::get_Acquire
  IL_0419: call 0x06001790  // RuinaModStudio.Services.RuleSimulation::Effect
  IL_041E: br IL_0516
  IL_0423: ldloc.2
  IL_0424: call 0x06001788  // RuinaModStudio.Services.RuleSimulation::get_Unit
  IL_0429: ldfld 0x04001581  // Actor::Effects
  IL_042E: ldarg.0
  IL_042F: ldfld 0x040015A4  // <Run>d__30::<n>5__4
  IL_0434: callvirt 0x0600128B  // RuinaModStudio.Services.FlowNode::get_Arg
  IL_0439: callvirt 0x0A000CD6  // ::Remove
  IL_043E: brfalse IL_0516
  IL_0443: ldloc.2
  IL_0444: ldloc.2
  IL_0445: call 0x06001788  // RuinaModStudio.Services.RuleSimulation::get_Unit
  IL_044A: ldloc.2
  IL_044B: ldfld 0x04001571  // RuinaModStudio.Services.RuleSimulation::statuses
  IL_0450: ldarg.0
  IL_0451: ldfld 0x040015A4  // <Run>d__30::<n>5__4
  IL_0456: callvirt 0x0600128B  // RuinaModStudio.Services.FlowNode::get_Arg
  IL_045B: callvirt 0x0A000CD5  // ::get_Item
  IL_0460: callvirt 0x060017EA  // RuinaModStudio.Services.RuleStatus::get_Expire
  IL_0465: call 0x06001790  // RuinaModStudio.Services.RuleSimulation::Effect
  IL_046A: br IL_0516
  IL_046F: ldloc.2
  IL_0470: ldc.i4 999
  IL_0475: ldloc.2
  IL_0476: ldfld 0x04001575  // RuinaModStudio.Services.RuleSimulation::counter
  IL_047B: ldloc.3
  IL_047C: mul
  IL_047D: call 0x0A000357  // System.Math::Min
  IL_0482: stfld 0x04001575  // RuinaModStudio.Services.RuleSimulation::counter
  IL_0487: br IL_0516
  IL_048C: ldloc.2
  IL_048D: ldloc.2
  IL_048E: ldfld 0x04001575  // RuinaModStudio.Services.RuleSimulation::counter
  IL_0493: ldloc.3
  IL_0494: div
  IL_0495: stfld 0x04001575  // RuinaModStudio.Services.RuleSimulation::counter
  IL_049A: br.s IL_0516
  IL_049C: ldloc.2
  IL_049D: ldc.i4.0
  IL_049E: stfld 0x04001575  // RuinaModStudio.Services.RuleSimulation::counter
  IL_04A3: br.s IL_0516
  IL_04A5: ldloc.2
  IL_04A6: ldloc.3
  IL_04A7: stfld 0x04001578  // RuinaModStudio.Services.RuleSimulation::floor
  IL_04AC: br.s IL_0516
  IL_04AE: ldloc.2
  IL_04AF: ldfld 0x04001572  // RuinaModStudio.Services.RuleSimulation::actors
  IL_04B4: ldc.i4.0
  IL_04B5: ldelem.ref
  IL_04B6: ldloc.2
  IL_04B7: ldfld 0x04001572  // RuinaModStudio.Services.RuleSimulation::actors
  IL_04BC: ldc.i4.0
  IL_04BD: ldelem.ref
  IL_04BE: ldfld 0x0400157D  // Actor::Max
  IL_04C3: ldloc.3
  IL_04C4: call 0x0A000357  // System.Math::Min
  IL_04C9: stfld 0x0400157E  // Actor::Hp
  IL_04CE: br.s IL_0516
  IL_04D0: ldloc.s 4
  IL_04D2: ldstr 0x70029AE6  // " · 已跳过，未执行"
  IL_04D7: call 0x0A0000DE  // System.String::Concat
  IL_04DC: stloc.s 4
  IL_04DE: br.s IL_0516
  IL_04E0: ldloc.2
  IL_04E1: ldloc.3
  IL_04E2: ldc.i4.1
  IL_04E3: sub
  IL_04E4: stfld 0x04001579  // RuinaModStudio.Services.RuleSimulation::result
  IL_04E9: br.s IL_0516
  IL_04EB: ldloc.2
  IL_04EC: ldloc.3
  IL_04ED: ldc.i4.1
  IL_04EE: sub
  IL_04EF: stfld 0x04001574  // RuinaModStudio.Services.RuleSimulation::target
  IL_04F4: br.s IL_0516
  IL_04F6: ldloc.2
  IL_04F7: ldc.i4.0
  IL_04F8: stfld 0x04001578  // RuinaModStudio.Services.RuleSimulation::floor
  IL_04FD: br.s IL_0516
  IL_04FF: ldloc.2
  IL_0500: ldc.i4.1
  IL_0501: stfld 0x0400157A  // RuinaModStudio.Services.RuleSimulation::stopped
  IL_0506: br.s IL_0516
  IL_0508: ldloc.s 4
  IL_050A: ldstr 0x70029AFC  // " · 仅记录请求"
  IL_050F: call 0x0A0000DE  // System.String::Concat
  IL_0514: stloc.s 4
  IL_0516: ldarg.0
  IL_0517: ldloc.2
  IL_0518: ldloc.s 4
  IL_051A: ldc.i4.0
  IL_051B: call 0x0600178F  // RuinaModStudio.Services.RuleSimulation::Frame
  IL_0520: stfld 0x0400159D  // <Run>d__30::<>2__current
  IL_0525: ldarg.0
  IL_0526: ldc.i4.4
  IL_0527: stfld 0x0400159C  // <Run>d__30::<>1__state
  IL_052C: ldc.i4.1
  IL_052D: stloc.0
  IL_052E: leave.s IL_0571
  IL_0530: ldarg.0
  IL_0531: ldc.i4.m1
  IL_0532: stfld 0x0400159C  // <Run>d__30::<>1__state
  IL_0537: ldarg.0
  IL_0538: ldnull
  IL_0539: stfld 0x040015A4  // <Run>d__30::<n>5__4
  IL_053E: ldarg.0
  IL_053F: ldarg.0
  IL_0540: ldfld 0x040015A3  // <Run>d__30::<>7__wrap2
  IL_0545: ldc.i4.1
  IL_0546: add
  IL_0547: stfld 0x040015A3  // <Run>d__30::<>7__wrap2
  IL_054C: ldarg.0
  IL_054D: ldfld 0x040015A3  // <Run>d__30::<>7__wrap2
  IL_0552: ldarg.0
  IL_0553: ldfld 0x040015A2  // <Run>d__30::<>7__wrap1
  IL_0558: ldlen
  IL_0559: conv.i4
  IL_055A: blt IL_004E
  IL_055F: ldarg.0
  IL_0560: ldnull
  IL_0561: stfld 0x040015A2  // <Run>d__30::<>7__wrap1
  IL_0566: ldc.i4.0
  IL_0567: stloc.0
  IL_0568: leave.s IL_0571
  IL_056A: ldarg.0
  IL_056B: call 0x060017B7  // <Run>d__30::System.IDisposable.Dispose
  IL_0570: endfinally
  IL_0571: ldloc.0
  IL_0572: ret
.eh.fat 4 0 1386 1386 7 0
.end

.method 0x060017B9 <Run>d__30::<>m__Finally1
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldc.i4.m1
  IL_0002: stfld 0x0400159C  // <Run>d__30::<>1__state
  IL_0007: ldarg.0
  IL_0008: ldfld 0x040015A6  // <Run>d__30::<>7__wrap5
  IL_000D: brfalse.s IL_001A
  IL_000F: ldarg.0
  IL_0010: ldfld 0x040015A6  // <Run>d__30::<>7__wrap5
  IL_0015: callvirt 0x0A00005F  // System.IDisposable::Dispose
  IL_001A: ret
.end

.method 0x060017BA <Run>d__30::System.Collections.Generic.IEnumerator<RuinaModStudio.Services.RuleFrame>.get_Current
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x0400159D  // <Run>d__30::<>2__current
  IL_0006: ret
.end

.method 0x060017BD <Run>d__30::System.Collections.Generic.IEnumerable<RuinaModStudio.Services.RuleFrame>.GetEnumerator
.header 0x3013 2 0x11000537
  IL_0000: ldarg.0
  IL_0001: ldfld 0x0400159C  // <Run>d__30::<>1__state
  IL_0006: ldc.i4.s -2
  IL_0008: bne.un.s IL_0022
  IL_000A: ldarg.0
  IL_000B: ldfld 0x0400159E  // <Run>d__30::<>l__initialThreadId
  IL_0010: call 0x0A0004E5  // System.Environment::get_CurrentManagedThreadId
  IL_0015: bne.un.s IL_0022
  IL_0017: ldarg.0
  IL_0018: ldc.i4.0
  IL_0019: stfld 0x0400159C  // <Run>d__30::<>1__state
  IL_001E: ldarg.0
  IL_001F: stloc.0
  IL_0020: br.s IL_0035
  IL_0022: ldc.i4.0
  IL_0023: newobj 0x060017B6  // <Run>d__30::.ctor
  IL_0028: stloc.0
  IL_0029: ldloc.0
  IL_002A: ldarg.0
  IL_002B: ldfld 0x040015A1  // <Run>d__30::<>4__this
  IL_0030: stfld 0x040015A1  // <Run>d__30::<>4__this
  IL_0035: ldloc.0
  IL_0036: ldarg.0
  IL_0037: ldfld 0x040015A0  // <Run>d__30::<>3__steps
  IL_003C: stfld 0x0400159F  // <Run>d__30::steps
  IL_0041: ldloc.0
  IL_0042: ret
.end

.method 0x060017BE <Run>d__30::System.Collections.IEnumerable.GetEnumerator
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x060017BD  // <Run>d__30::System.Collections.Generic.IEnumerable<RuinaModStudio.Services.RuleFrame>.GetEnumerator
  IL_0006: ret
.end
