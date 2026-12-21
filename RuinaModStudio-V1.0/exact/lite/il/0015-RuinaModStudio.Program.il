
.method 0x060000C0 RuinaModStudio.Program::get_SafeMode
.header 0x2 8 0x0
  IL_0000: ldsfld 0x0400001E  // RuinaModStudio.Program::<SafeMode>k__BackingField
  IL_0005: ret
.end

.method 0x060000C1 RuinaModStudio.Program::set_SafeMode
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: stsfld 0x0400001E  // RuinaModStudio.Program::<SafeMode>k__BackingField
  IL_0006: ret
.end

.method 0x060000C2 RuinaModStudio.Program::get_RecoveryReason
.header 0x2 8 0x0
  IL_0000: ldsfld 0x0400001F  // RuinaModStudio.Program::<RecoveryReason>k__BackingField
  IL_0005: ret
.end

.method 0x060000C3 RuinaModStudio.Program::set_RecoveryReason
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: stsfld 0x0400001F  // RuinaModStudio.Program::<RecoveryReason>k__BackingField
  IL_0006: ret
.end

.method 0x060000C4 RuinaModStudio.Program::Main
.header 0x301b 3 0x11000011
  IL_0000: call 0x060000C8  // RuinaModStudio.Program::ConfigureDiagnostics
  IL_0005: ldarg.0
  IL_0006: ldsfld 0x04000022  // <>c::<>9__9_0
  IL_000B: dup
  IL_000C: brtrue.s IL_0025
  IL_000E: pop
  IL_000F: ldsfld 0x04000021  // <>c::<>9
  IL_0014: ldftn 0x060000D0  // <>c::<Main>b__9_0
  IL_001A: newobj 0x0A0000B3  // ::.ctor
  IL_001F: dup
  IL_0020: stsfld 0x04000022  // <>c::<>9__9_0
  IL_0025: call 0x2B000002  // System.Linq.Enumerable::Where
  IL_002A: call 0x2B000003  // System.Linq.Enumerable::ToArray
  IL_002F: stloc.0
  IL_0030: ldloc.0
  IL_0031: ldlen
  IL_0032: conv.i4
  IL_0033: ldarg.0
  IL_0034: ldlen
  IL_0035: conv.i4
  IL_0036: ceq
  IL_0038: ldc.i4.0
  IL_0039: ceq
  IL_003B: call 0x060000C1  // RuinaModStudio.Program::set_SafeMode
  IL_0040: ldloc.0
  IL_0041: ldlen
  IL_0042: brfalse.s IL_0050
  IL_0044: call 0x060000C5  // RuinaModStudio.Program::AttachToParentConsole
  IL_0049: ldloc.0
  IL_004A: call 0x060000CB  // RuinaModStudio.Program::RunCommand
  IL_004F: ret
  IL_0050: nop
  IL_0051: call 0x0600180E  // RuinaModStudio.Services.StartupRecovery::Begin
  IL_0056: stloc.1
  IL_0057: call 0x060000C0  // RuinaModStudio.Program::get_SafeMode
  IL_005C: ldloc.1
  IL_005D: callvirt 0x0600180B  // RuinaModStudio.Services.StartupRecovery::get_NeedsSafeMode
  IL_0062: or
  IL_0063: call 0x060000C1  // RuinaModStudio.Program::set_SafeMode
  IL_0068: ldloc.1
  IL_0069: callvirt 0x06001809  // RuinaModStudio.Services.StartupRecovery::get_InvalidProfile
  IL_006E: brfalse.s IL_007C
  IL_0070: ldstr 0x70000742  // "全局设置无法读取。"
  IL_0075: call 0x060000C3  // RuinaModStudio.Program::set_RecoveryReason
  IL_007A: br.s IL_008E
  IL_007C: ldloc.1
  IL_007D: callvirt 0x06001807  // RuinaModStudio.Services.StartupRecovery::get_Interrupted
  IL_0082: brfalse.s IL_008E
  IL_0084: ldstr 0x70000756  // "检测到上次未正常退出。"
  IL_0089: call 0x060000C3  // RuinaModStudio.Program::set_RecoveryReason
  IL_008E: call 0x060000CC  // RuinaModStudio.Program::BuildAvaloniaApp
  IL_0093: ldloc.0
  IL_0094: ldnull
  IL_0095: call 0x0A0000B6  // Avalonia.ClassicDesktopStyleApplicationLifetimeExtensions::StartWithClassicDesktopLifetime
  IL_009A: pop
  IL_009B: ldloc.1
  IL_009C: call 0x060000C0  // RuinaModStudio.Program::get_SafeMode
  IL_00A1: callvirt 0x0600180F  // RuinaModStudio.Services.StartupRecovery::Finish
  IL_00A6: ldc.i4.0
  IL_00A7: stloc.2
  IL_00A8: leave.s IL_00C4
  IL_00AA: ldloc.1
  IL_00AB: brfalse.s IL_00B3
  IL_00AD: ldloc.1
  IL_00AE: callvirt 0x0A00005F  // System.IDisposable::Dispose
  IL_00B3: endfinally
  IL_00B4: stloc.3
  IL_00B5: ldstr 0x7000076E  // "Fatal desktop startup error"
  IL_00BA: ldloc.3
  IL_00BB: call 0x060000C9  // RuinaModStudio.Program::WriteDiagnostic
  IL_00C0: ldc.i4.1
  IL_00C1: stloc.2
  IL_00C2: leave.s IL_00C4
  IL_00C4: ldloc.2
  IL_00C5: ret
.eh.small 2 87 83 170 10 0
.eh.small 0 81 99 180 16 16777305
.end

.method 0x060000C5 RuinaModStudio.Program::AttachToParentConsole
.header 0x301b 3 0x0
  IL_0000: call 0x0A0000B8  // System.OperatingSystem::IsWindows
  IL_0005: brfalse.s IL_0053
  IL_0007: ldc.i4.s -11
  IL_0009: call 0x060000C7  // RuinaModStudio.Program::GetStdHandle
  IL_000E: ldsfld 0x0A0000B9  // System.IntPtr::Zero
  IL_0013: bne.un.s IL_001C
  IL_0015: ldc.i4.m1
  IL_0016: call 0x060000C6  // RuinaModStudio.Program::AttachConsole
  IL_001B: pop
  IL_001C: ldc.i4.0
  IL_001D: newobj 0x0A0000BA  // System.Text.UTF8Encoding::.ctor
  IL_0022: call 0x0A0000BB  // System.Console::set_OutputEncoding
  IL_0027: call 0x0A0000BC  // System.Console::OpenStandardOutput
  IL_002C: newobj 0x0A0000BD  // System.IO.StreamWriter::.ctor
  IL_0031: dup
  IL_0032: ldc.i4.1
  IL_0033: callvirt 0x0A0000BE  // System.IO.StreamWriter::set_AutoFlush
  IL_0038: call 0x0A0000BF  // System.Console::SetOut
  IL_003D: call 0x0A0000C0  // System.Console::OpenStandardError
  IL_0042: newobj 0x0A0000BD  // System.IO.StreamWriter::.ctor
  IL_0047: dup
  IL_0048: ldc.i4.1
  IL_0049: callvirt 0x0A0000BE  // System.IO.StreamWriter::set_AutoFlush
  IL_004E: call 0x0A0000C1  // System.Console::SetError
  IL_0053: leave.s IL_0058
  IL_0055: pop
  IL_0056: leave.s IL_0058
  IL_0058: ret
.eh.small 0 0 85 85 3 16777217
.end

.method 0x060000C8 RuinaModStudio.Program::ConfigureDiagnostics
.header 0x3013 3 0x0
  IL_0000: call 0x0A0000C2  // System.AppDomain::get_CurrentDomain
  IL_0005: ldsfld 0x04000023  // <>c::<>9__13_0
  IL_000A: dup
  IL_000B: brtrue.s IL_0024
  IL_000D: pop
  IL_000E: ldsfld 0x04000021  // <>c::<>9
  IL_0013: ldftn 0x060000D1  // <>c::<ConfigureDiagnostics>b__13_0
  IL_0019: newobj 0x0A0000C3  // System.UnhandledExceptionEventHandler::.ctor
  IL_001E: dup
  IL_001F: stsfld 0x04000023  // <>c::<>9__13_0
  IL_0024: callvirt 0x0A0000C4  // System.AppDomain::add_UnhandledException
  IL_0029: ldsfld 0x04000024  // <>c::<>9__13_1
  IL_002E: dup
  IL_002F: brtrue.s IL_0048
  IL_0031: pop
  IL_0032: ldsfld 0x04000021  // <>c::<>9
  IL_0037: ldftn 0x060000D2  // <>c::<ConfigureDiagnostics>b__13_1
  IL_003D: newobj 0x0A0000C5  // ::.ctor
  IL_0042: dup
  IL_0043: stsfld 0x04000024  // <>c::<>9__13_1
  IL_0048: call 0x0A0000C6  // System.Threading.Tasks.TaskScheduler::add_UnobservedTaskException
  IL_004D: ret
.end

.method 0x060000C9 RuinaModStudio.Program::WriteDiagnostic
.header 0x301b 3 0x11000012
  IL_0000: volatile.
  IL_0002: ldsfld 0x04000020  // RuinaModStudio.Program::SaveDiagnostics
  IL_0007: brtrue.s IL_000B
  IL_0009: leave.s IL_0081
  IL_000B: ldc.i4.3
  IL_000C: ldc.i4.6
  IL_000D: newobj 0x0A0000C7  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::.ctor
  IL_0012: stloc.0
  IL_0013: ldloca.s 0
  IL_0015: ldstr 0x700007A6  // "["
  IL_001A: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_001F: ldloca.s 0
  IL_0021: call 0x0A0000C9  // System.DateTime::get_Now
  IL_0026: ldstr 0x700007AA  // "O"
  IL_002B: call 0x2B000004  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_0030: ldloca.s 0
  IL_0032: ldstr 0x700007AE  // "] "
  IL_0037: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_003C: ldloca.s 0
  IL_003E: ldarg.0
  IL_003F: call 0x0A0000CB  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_0044: ldloca.s 0
  IL_0046: call 0x0A0000CC  // System.Environment::get_NewLine
  IL_004B: call 0x0A0000CB  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_0050: ldloca.s 0
  IL_0052: ldarg.1
  IL_0053: call 0x2B000005  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_0058: ldloca.s 0
  IL_005A: call 0x0A0000CC  // System.Environment::get_NewLine
  IL_005F: call 0x0A0000CB  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_0064: ldloca.s 0
  IL_0066: call 0x0A0000CC  // System.Environment::get_NewLine
  IL_006B: call 0x0A0000CB  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_0070: ldloca.s 0
  IL_0072: call 0x0A0000CE  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::ToStringAndClear
  IL_0077: call 0x06001654  // RuinaModStudio.Services.PortableStorage::RecordDiagnostic
  IL_007C: leave.s IL_0081
  IL_007E: pop
  IL_007F: leave.s IL_0081
  IL_0081: ret
.eh.small 0 0 126 126 3 16777217
.end

.method 0x060000CA RuinaModStudio.Program::PrintHelp
.header 0x2 8 0x0
  IL_0000: call 0x060015CA  // RuinaModStudio.Services.OfflineCompiler::get_Available
  IL_0005: brfalse.s IL_0011
  IL_0007: ldstr 0x700007B4  // "--check-code <Mod目录> <游戏根目录>             离线编译检查，不写 DLL，不执行脚本"
  IL_000C: call 0x0A0000CF  // System.Console::WriteLine
  IL_0011: ldstr 0x7000082E  // "Library of Ruina Mod Studio V1.0 (1.0.0)\r\nRuinaModStudio.exe                                     启动桌面程序\r\n  --version | --help                                   版本或帮助\r\n  --print-data-dir                                     打印用户数据目录（设置/模板/草稿所在位置）\r\n  --create <父目录> <标题> <ID> [语言]                新建 Mod，默认 cn\r\n  --create-invitation <父目录> <标题> <ID> [语言]     新建带接待、敌人、掉落和台词的示例\r\n  --create-example <父目录> <标题> <ID> [语言]        新建带有三条示例数据的 Mod\r\n  --import <输入.zip> <空目录>                        导入一个 Mod\r\n  --validate <Mod目录> [--report <报告.json|报告.md>] 检查，报告保存到项目外\r\n  --package <Mod目录> <输出.zip>                      检查并发布\r\n  --backup <Mod目录> <备份.zip>                       备份项目，保留 Code\r\n  --search <Mod目录> <关键词> [--scope all|xml|txt|cs] [--case-sensitive]\r\n  --translations-export <Mod目录> <目标语言> <表.csv>   导出到项目外\r\n  --translations-preview <Mod目录> <表.csv>            查看改动，不写入\r\n  --translations-import <Mod目录> <表.csv> [--overwrite] 导入，替换已有译文需明确指定\r\n  --safe-mode           以安全模式启动桌面程序（跳过用户设置，用于界面异常时恢复）\r\n搜索和翻译表命令返回 JSON。退出码 0 成功，1 文件或运行错误，2 检查未通过或缺少覆盖许可，64 参数错误。"
  IL_0016: call 0x0A0000CF  // System.Console::WriteLine
  IL_001B: ret
.end

.method 0x060000CB RuinaModStudio.Program::RunCommand
.header 0x301b 9 0x11000013
  IL_0000: newobj 0x06000D1D  // RuinaModStudio.Services.ModProjectService::.ctor
  IL_0005: dup
  IL_0006: ldc.i4.1
  IL_0007: callvirt 0x06000C9D  // RuinaModStudio.Services.ModProjectService::set_PortableBackups
  IL_000C: stloc.0
  IL_000D: ldarg.0
  IL_000E: stloc.s 12
  IL_0010: ldloc.s 12
  IL_0012: brfalse IL_0707
  IL_0017: ldloc.s 12
  IL_0019: ldlen
  IL_001A: conv.i4
  IL_001B: stloc.s 16
  IL_001D: ldloc.s 16
  IL_001F: ldc.i4.1
  IL_0020: blt IL_0707
  IL_0025: ldloc.s 16
  IL_0027: ldc.i4.1
  IL_0028: sub
  IL_0029: switch IL_01BF,IL_0490,IL_033A,IL_0043
  IL_003E: br IL_0490
  IL_0043: ldloc.s 12
  IL_0045: ldc.i4.0
  IL_0046: ldelem.ref
  IL_0047: stloc.s 17
  IL_0049: ldloc.s 17
  IL_004B: brfalse IL_0707
  IL_0050: ldloc.s 17
  IL_0052: call 0x0A0000D0  // System.String::get_Length
  IL_0057: stloc.s 18
  IL_0059: ldloc.s 18
  IL_005B: ldc.i4.8
  IL_005C: beq.s IL_0092
  IL_005E: ldloc.s 18
  IL_0060: ldc.i4.s 10
  IL_0062: beq IL_0179
  IL_0067: ldloc.s 18
  IL_0069: ldc.i4.s 16
  IL_006B: sub
  IL_006C: switch IL_014D,IL_00C9,IL_0707,IL_0163,IL_0707,IL_00AD,IL_0137
  IL_008D: br IL_0707
  IL_0092: ldloc.s 17
  IL_0094: ldc.i4.2
  IL_0095: call 0x0A0000D1  // System.String::get_Chars
  IL_009A: stloc.s 19
  IL_009C: ldloc.s 19
  IL_009E: ldc.i4.s 99
  IL_00A0: beq.s IL_00F5
  IL_00A2: ldloc.s 19
  IL_00A4: ldc.i4.s 115
  IL_00A6: beq.s IL_00DF
  IL_00A8: br IL_0707
  IL_00AD: ldloc.s 17
  IL_00AF: ldc.i4.s 15
  IL_00B1: call 0x0A0000D1  // System.String::get_Chars
  IL_00B6: stloc.s 19
  IL_00B8: ldloc.s 19
  IL_00BA: ldc.i4.s 101
  IL_00BC: beq.s IL_010B
  IL_00BE: ldloc.s 19
  IL_00C0: ldc.i4.s 105
  IL_00C2: beq.s IL_0121
  IL_00C4: br IL_0707
  IL_00C9: ldloc.s 17
  IL_00CB: ldstr 0x70001065  // "--finish-portable"
  IL_00D0: call 0x0A000062  // System.String::op_Equality
  IL_00D5: brtrue IL_018C
  IL_00DA: br IL_0707
  IL_00DF: ldloc.s 17
  IL_00E1: ldstr 0x70001089  // "--search"
  IL_00E6: call 0x0A000062  // System.String::op_Equality
  IL_00EB: brtrue IL_0667
  IL_00F0: br IL_0707
  IL_00F5: ldloc.s 17
  IL_00F7: ldstr 0x7000109B  // "--create"
  IL_00FC: call 0x0A000062  // System.String::op_Equality
  IL_0101: brtrue IL_0675
  IL_0106: br IL_0707
  IL_010B: ldloc.s 17
  IL_010D: ldstr 0x700010AD  // "--translations-export"
  IL_0112: call 0x0A000062  // System.String::op_Equality
  IL_0117: brtrue IL_0667
  IL_011C: br IL_0707
  IL_0121: ldloc.s 17
  IL_0123: ldstr 0x700010D9  // "--translations-import"
  IL_0128: call 0x0A000062  // System.String::op_Equality
  IL_012D: brtrue IL_0667
  IL_0132: br IL_0707
  IL_0137: ldloc.s 17
  IL_0139: ldstr 0x70001105  // "--translations-preview"
  IL_013E: call 0x0A000062  // System.String::op_Equality
  IL_0143: brtrue IL_0667
  IL_0148: br IL_0707
  IL_014D: ldloc.s 17
  IL_014F: ldstr 0x70001133  // "--create-example"
  IL_0154: call 0x0A000062  // System.String::op_Equality
  IL_0159: brtrue IL_0675
  IL_015E: br IL_0707
  IL_0163: ldloc.s 17
  IL_0165: ldstr 0x70001155  // "--create-invitation"
  IL_016A: call 0x0A000062  // System.String::op_Equality
  IL_016F: brtrue IL_0675
  IL_0174: br IL_0707
  IL_0179: ldloc.s 17
  IL_017B: ldstr 0x7000117D  // "--validate"
  IL_0180: call 0x0A000062  // System.String::op_Equality
  IL_0185: brtrue.s IL_01A3
  IL_0187: br IL_0707
  IL_018C: ldloc.s 12
  IL_018E: ldc.i4.1
  IL_018F: ldelem.ref
  IL_0190: stloc.s 13
  IL_0192: ldloc.s 12
  IL_0194: ldc.i4.2
  IL_0195: ldelem.ref
  IL_0196: stloc.s 14
  IL_0198: ldloc.s 12
  IL_019A: ldc.i4.3
  IL_019B: ldelem.ref
  IL_019C: stloc.s 15
  IL_019E: br IL_0535
  IL_01A3: ldloc.s 12
  IL_01A5: ldc.i4.2
  IL_01A6: ldelem.ref
  IL_01A7: stloc.s 14
  IL_01A9: ldloc.s 14
  IL_01AB: ldstr 0x70001193  // "--report"
  IL_01B0: call 0x0A000062  // System.String::op_Equality
  IL_01B5: brtrue IL_0724
  IL_01BA: br IL_0707
  IL_01BF: ldloc.s 12
  IL_01C1: ldc.i4.0
  IL_01C2: ldelem.ref
  IL_01C3: stloc.s 17
  IL_01C5: ldloc.s 17
  IL_01C7: brfalse IL_0707
  IL_01CC: ldloc.s 17
  IL_01CE: call 0x0A0000D0  // System.String::get_Length
  IL_01D3: stloc.s 18
  IL_01D5: ldloc.s 18
  IL_01D7: ldc.i4.s 9
  IL_01D9: bgt.s IL_01FE
  IL_01DB: ldloc.s 18
  IL_01DD: ldc.i4.2
  IL_01DE: beq.s IL_021B
  IL_01E0: ldloc.s 18
  IL_01E2: ldc.i4.6
  IL_01E3: sub
  IL_01E4: switch IL_02CC,IL_0707,IL_02E2,IL_025E
  IL_01F9: br IL_0707
  IL_01FE: ldloc.s 18
  IL_0200: ldc.i4.s 16
  IL_0202: beq IL_02B6
  IL_0207: ldloc.s 18
  IL_0209: ldc.i4.s 21
  IL_020B: beq.s IL_023C
  IL_020D: ldloc.s 18
  IL_020F: ldc.i4.s 22
  IL_0211: beq IL_0324
  IL_0216: br IL_0707
  IL_021B: ldloc.s 17
  IL_021D: ldc.i4.1
  IL_021E: call 0x0A0000D1  // System.String::get_Chars
  IL_0223: stloc.s 19
  IL_0225: ldloc.s 19
  IL_0227: ldc.i4.s 63
  IL_0229: beq.s IL_02A0
  IL_022B: ldloc.s 19
  IL_022D: ldc.i4.s 104
  IL_022F: beq.s IL_028A
  IL_0231: ldloc.s 19
  IL_0233: ldc.i4.s 118
  IL_0235: beq.s IL_0274
  IL_0237: br IL_0707
  IL_023C: ldloc.s 17
  IL_023E: ldc.i4.s 15
  IL_0240: call 0x0A0000D1  // System.String::get_Chars
  IL_0245: stloc.s 19
  IL_0247: ldloc.s 19
  IL_0249: ldc.i4.s 101
  IL_024B: beq IL_02F8
  IL_0250: ldloc.s 19
  IL_0252: ldc.i4.s 105
  IL_0254: beq IL_030E
  IL_0259: br IL_0707
  IL_025E: ldloc.s 17
  IL_0260: ldstr 0x700011A5  // "--version"
  IL_0265: call 0x0A000062  // System.String::op_Equality
  IL_026A: brtrue IL_055D
  IL_026F: br IL_0707
  IL_0274: ldloc.s 17
  IL_0276: ldstr 0x700011B9  // "-v"
  IL_027B: call 0x0A000062  // System.String::op_Equality
  IL_0280: brtrue IL_055D
  IL_0285: br IL_0707
  IL_028A: ldloc.s 17
  IL_028C: ldstr 0x700011BF  // "-h"
  IL_0291: call 0x0A000062  // System.String::op_Equality
  IL_0296: brtrue IL_065A
  IL_029B: br IL_0707
  IL_02A0: ldloc.s 17
  IL_02A2: ldstr 0x700011C5  // "/?"
  IL_02A7: call 0x0A000062  // System.String::op_Equality
  IL_02AC: brtrue IL_065A
  IL_02B1: br IL_0707
  IL_02B6: ldloc.s 17
  IL_02B8: ldstr 0x700011CB  // "--print-data-dir"
  IL_02BD: call 0x0A000062  // System.String::op_Equality
  IL_02C2: brtrue IL_0648
  IL_02C7: br IL_0707
  IL_02CC: ldloc.s 17
  IL_02CE: ldstr 0x700011ED  // "--help"
  IL_02D3: call 0x0A000062  // System.String::op_Equality
  IL_02D8: brtrue IL_065A
  IL_02DD: br IL_0707
  IL_02E2: ldloc.s 17
  IL_02E4: ldstr 0x70001089  // "--search"
  IL_02E9: call 0x0A000062  // System.String::op_Equality
  IL_02EE: brtrue IL_0667
  IL_02F3: br IL_0707
  IL_02F8: ldloc.s 17
  IL_02FA: ldstr 0x700010AD  // "--translations-export"
  IL_02FF: call 0x0A000062  // System.String::op_Equality
  IL_0304: brtrue IL_0667
  IL_0309: br IL_0707
  IL_030E: ldloc.s 17
  IL_0310: ldstr 0x700010D9  // "--translations-import"
  IL_0315: call 0x0A000062  // System.String::op_Equality
  IL_031A: brtrue IL_0667
  IL_031F: br IL_0707
  IL_0324: ldloc.s 17
  IL_0326: ldstr 0x70001105  // "--translations-preview"
  IL_032B: call 0x0A000062  // System.String::op_Equality
  IL_0330: brtrue IL_0667
  IL_0335: br IL_0707
  IL_033A: ldloc.s 12
  IL_033C: ldc.i4.0
  IL_033D: ldelem.ref
  IL_033E: stloc.s 17
  IL_0340: ldloc.s 17
  IL_0342: brfalse IL_0707
  IL_0347: ldloc.s 17
  IL_0349: call 0x0A0000D0  // System.String::get_Length
  IL_034E: stloc.s 18
  IL_0350: ldloc.s 18
  IL_0352: ldc.i4.8
  IL_0353: sub
  IL_0354: switch IL_0381,IL_0458,IL_0707,IL_0707,IL_03BE
  IL_036D: ldloc.s 18
  IL_036F: ldc.i4.s 21
  IL_0371: beq.s IL_03A2
  IL_0373: ldloc.s 18
  IL_0375: ldc.i4.s 22
  IL_0377: beq IL_0442
  IL_037C: br IL_0707
  IL_0381: ldloc.s 17
  IL_0383: ldc.i4.2
  IL_0384: call 0x0A0000D1  // System.String::get_Chars
  IL_0389: stloc.s 19
  IL_038B: ldloc.s 19
  IL_038D: ldc.i4.s 98
  IL_038F: beq.s IL_0400
  IL_0391: ldloc.s 19
  IL_0393: ldc.i4.s 105
  IL_0395: beq.s IL_03EA
  IL_0397: ldloc.s 19
  IL_0399: ldc.i4.s 115
  IL_039B: beq.s IL_03D4
  IL_039D: br IL_0707
  IL_03A2: ldloc.s 17
  IL_03A4: ldc.i4.s 15
  IL_03A6: call 0x0A0000D1  // System.String::get_Chars
  IL_03AB: stloc.s 19
  IL_03AD: ldloc.s 19
  IL_03AF: ldc.i4.s 101
  IL_03B1: beq.s IL_0416
  IL_03B3: ldloc.s 19
  IL_03B5: ldc.i4.s 105
  IL_03B7: beq.s IL_042C
  IL_03B9: br IL_0707
  IL_03BE: ldloc.s 17
  IL_03C0: ldstr 0x700011FB  // "--check-code"
  IL_03C5: call 0x0A000062  // System.String::op_Equality
  IL_03CA: brtrue IL_046E
  IL_03CF: br IL_0707
  IL_03D4: ldloc.s 17
  IL_03D6: ldstr 0x70001089  // "--search"
  IL_03DB: call 0x0A000062  // System.String::op_Equality
  IL_03E0: brtrue IL_0667
  IL_03E5: br IL_0707
  IL_03EA: ldloc.s 17
  IL_03EC: ldstr 0x70001215  // "--import"
  IL_03F1: call 0x0A000062  // System.String::op_Equality
  IL_03F6: brtrue IL_047F
  IL_03FB: br IL_0707
  IL_0400: ldloc.s 17
  IL_0402: ldstr 0x70001227  // "--backup"
  IL_0407: call 0x0A000062  // System.String::op_Equality
  IL_040C: brtrue IL_0724
  IL_0411: br IL_0707
  IL_0416: ldloc.s 17
  IL_0418: ldstr 0x700010AD  // "--translations-export"
  IL_041D: call 0x0A000062  // System.String::op_Equality
  IL_0422: brtrue IL_0667
  IL_0427: br IL_0707
  IL_042C: ldloc.s 17
  IL_042E: ldstr 0x700010D9  // "--translations-import"
  IL_0433: call 0x0A000062  // System.String::op_Equality
  IL_0438: brtrue IL_0667
  IL_043D: br IL_0707
  IL_0442: ldloc.s 17
  IL_0444: ldstr 0x70001105  // "--translations-preview"
  IL_0449: call 0x0A000062  // System.String::op_Equality
  IL_044E: brtrue IL_0667
  IL_0453: br IL_0707
  IL_0458: ldloc.s 17
  IL_045A: ldstr 0x70001239  // "--package"
  IL_045F: call 0x0A000062  // System.String::op_Equality
  IL_0464: brtrue IL_0724
  IL_0469: br IL_0707
  IL_046E: ldloc.s 12
  IL_0470: ldc.i4.1
  IL_0471: ldelem.ref
  IL_0472: stloc.s 13
  IL_0474: ldloc.s 12
  IL_0476: ldc.i4.2
  IL_0477: ldelem.ref
  IL_0478: stloc.s 14
  IL_047A: br IL_056F
  IL_047F: ldloc.s 12
  IL_0481: ldc.i4.1
  IL_0482: ldelem.ref
  IL_0483: stloc.s 13
  IL_0485: ldloc.s 12
  IL_0487: ldc.i4.2
  IL_0488: ldelem.ref
  IL_0489: stloc.s 14
  IL_048B: br IL_06D3
  IL_0490: ldloc.s 12
  IL_0492: ldc.i4.0
  IL_0493: ldelem.ref
  IL_0494: stloc.s 17
  IL_0496: ldloc.s 17
  IL_0498: ldstr 0x70001089  // "--search"
  IL_049D: call 0x0A000062  // System.String::op_Equality
  IL_04A2: brtrue IL_0667
  IL_04A7: ldloc.s 17
  IL_04A9: ldstr 0x700010AD  // "--translations-export"
  IL_04AE: call 0x0A000062  // System.String::op_Equality
  IL_04B3: brtrue IL_0667
  IL_04B8: ldloc.s 17
  IL_04BA: ldstr 0x70001105  // "--translations-preview"
  IL_04BF: call 0x0A000062  // System.String::op_Equality
  IL_04C4: brtrue IL_0667
  IL_04C9: ldloc.s 17
  IL_04CB: ldstr 0x700010D9  // "--translations-import"
  IL_04D0: call 0x0A000062  // System.String::op_Equality
  IL_04D5: brtrue IL_0667
  IL_04DA: ldloc.s 16
  IL_04DC: ldc.i4.2
  IL_04DD: beq.s IL_051F
  IL_04DF: ldloc.s 16
  IL_04E1: ldc.i4.5
  IL_04E2: bne.un IL_0707
  IL_04E7: ldloc.s 17
  IL_04E9: ldstr 0x7000109B  // "--create"
  IL_04EE: call 0x0A000062  // System.String::op_Equality
  IL_04F3: brtrue IL_0675
  IL_04F8: ldloc.s 17
  IL_04FA: ldstr 0x70001133  // "--create-example"
  IL_04FF: call 0x0A000062  // System.String::op_Equality
  IL_0504: brtrue IL_0675
  IL_0509: ldloc.s 17
  IL_050B: ldstr 0x70001155  // "--create-invitation"
  IL_0510: call 0x0A000062  // System.String::op_Equality
  IL_0515: brtrue IL_0675
  IL_051A: br IL_0707
  IL_051F: ldloc.s 17
  IL_0521: ldstr 0x7000117D  // "--validate"
  IL_0526: call 0x0A000062  // System.String::op_Equality
  IL_052B: brtrue IL_0724
  IL_0530: br IL_0707
  IL_0535: ldloc.s 13
  IL_0537: ldloc.s 14
  IL_0539: stloc.s 5
  IL_053B: ldloc.s 15
  IL_053D: stloc.s 6
  IL_053F: ldloca.s 7
  IL_0541: call 0x0A0000D2  // System.Int32::TryParse
  IL_0546: brfalse IL_0707
  IL_054B: ldloc.s 7
  IL_054D: ldloc.s 5
  IL_054F: ldloc.s 6
  IL_0551: call 0x0600167B  // RuinaModStudio.Services.PortableUpdate::Finish
  IL_0556: stloc.s 18
  IL_0558: leave IL_08EF
  IL_055D: ldstr 0x7000124D  // "Library of Ruina Mod Studio V1.0 (1.0.0)"
  IL_0562: call 0x0A0000CF  // System.Console::WriteLine
  IL_0567: ldc.i4.0
  IL_0568: stloc.s 18
  IL_056A: leave IL_08EF
  IL_056F: ldloc.s 13
  IL_0571: stloc.s 8
  IL_0573: ldloc.s 14
  IL_0575: stloc.s 9
  IL_0577: call 0x060015CA  // RuinaModStudio.Services.OfflineCompiler::get_Available
  IL_057C: brfalse IL_0707
  IL_0581: ldloc.s 9
  IL_0583: ldloc.0
  IL_0584: ldloc.s 8
  IL_0586: callvirt 0x06000C99  // RuinaModStudio.Services.ModProjectService::Open
  IL_058B: call 0x060015CC  // RuinaModStudio.Services.OfflineCompiler::Build
  IL_0590: stloc.s 4
  IL_0592: ldloc.s 4
  IL_0594: callvirt 0x060015B8  // RuinaModStudio.Services.CompileResult::get_Issues
  IL_0599: stloc.s 20
  IL_059B: ldc.i4.0
  IL_059C: stloc.s 21
  IL_059E: br.s IL_05B0
  IL_05A0: ldloc.s 20
  IL_05A2: ldloc.s 21
  IL_05A4: ldelem.ref
  IL_05A5: call 0x0A0000D3  // System.Console::WriteLine
  IL_05AA: ldloc.s 21
  IL_05AC: ldc.i4.1
  IL_05AD: add
  IL_05AE: stloc.s 21
  IL_05B0: ldloc.s 21
  IL_05B2: ldloc.s 20
  IL_05B4: ldlen
  IL_05B5: conv.i4
  IL_05B6: blt.s IL_05A0
  IL_05B8: ldc.i4.s 14
  IL_05BA: ldc.i4.2
  IL_05BB: newobj 0x0A0000C7  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::.ctor
  IL_05C0: stloc.s 22
  IL_05C2: ldloca.s 22
  IL_05C4: ldstr 0x7000129F  // "已读取 "
  IL_05C9: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_05CE: ldloca.s 22
  IL_05D0: ldloc.s 4
  IL_05D2: callvirt 0x060015BA  // RuinaModStudio.Services.CompileResult::get_References
  IL_05D7: ldlen
  IL_05D8: conv.i4
  IL_05D9: call 0x2B000006  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_05DE: ldloca.s 22
  IL_05E0: ldstr 0x700012A9  // " 个引用。"
  IL_05E5: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_05EA: ldloca.s 22
  IL_05EC: ldloc.s 4
  IL_05EE: callvirt 0x060015B8  // RuinaModStudio.Services.CompileResult::get_Issues
  IL_05F3: ldsfld 0x04000025  // <>c::<>9__17_1
  IL_05F8: dup
  IL_05F9: brtrue.s IL_0612
  IL_05FB: pop
  IL_05FC: ldsfld 0x04000021  // <>c::<>9
  IL_0601: ldftn 0x060000D3  // <>c::<RunCommand>b__17_1
  IL_0607: newobj 0x0A0000D4  // ::.ctor
  IL_060C: dup
  IL_060D: stsfld 0x04000025  // <>c::<>9__17_1
  IL_0612: call 0x2B000007  // System.Linq.Enumerable::Count
  IL_0617: call 0x2B000006  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_061C: ldloca.s 22
  IL_061E: ldstr 0x700012B5  // " 个错误。"
  IL_0623: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_0628: ldloca.s 22
  IL_062A: call 0x0A0000CE  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::ToStringAndClear
  IL_062F: call 0x0A0000CF  // System.Console::WriteLine
  IL_0634: ldloc.s 4
  IL_0636: callvirt 0x060015B6  // RuinaModStudio.Services.CompileResult::get_Library
  IL_063B: brtrue.s IL_0640
  IL_063D: ldc.i4.2
  IL_063E: br.s IL_0641
  IL_0640: ldc.i4.0
  IL_0641: stloc.s 18
  IL_0643: leave IL_08EF
  IL_0648: call 0x060018F0  // RuinaModStudio.Services.UserDataFile::get_StudioDirectory
  IL_064D: call 0x0A0000CF  // System.Console::WriteLine
  IL_0652: ldc.i4.0
  IL_0653: stloc.s 18
  IL_0655: leave IL_08EF
  IL_065A: call 0x060000CA  // RuinaModStudio.Program::PrintHelp
  IL_065F: ldc.i4.0
  IL_0660: stloc.s 18
  IL_0662: leave IL_08EF
  IL_0667: ldloc.0
  IL_0668: ldarg.0
  IL_0669: call 0x060000D6  // RuinaModStudio.WorkspaceCommands::Run
  IL_066E: stloc.s 18
  IL_0670: leave IL_08EF
  IL_0675: ldloc.0
  IL_0676: ldarg.0
  IL_0677: ldc.i4.1
  IL_0678: ldelem.ref
  IL_0679: ldarg.0
  IL_067A: ldc.i4.2
  IL_067B: ldelem.ref
  IL_067C: ldarg.0
  IL_067D: ldc.i4.3
  IL_067E: ldelem.ref
  IL_067F: ldstr 0x700012C1  // ""
  IL_0684: ldarg.0
  IL_0685: ldlen
  IL_0686: conv.i4
  IL_0687: ldc.i4.5
  IL_0688: beq.s IL_0691
  IL_068A: ldstr 0x700012C3  // "cn"
  IL_068F: br.s IL_0694
  IL_0691: ldarg.0
  IL_0692: ldc.i4.4
  IL_0693: ldelem.ref
  IL_0694: ldarg.0
  IL_0695: ldc.i4.0
  IL_0696: ldelem.ref
  IL_0697: ldstr 0x70001133  // "--create-example"
  IL_069C: call 0x0A000062  // System.String::op_Equality
  IL_06A1: ldarg.0
  IL_06A2: ldc.i4.0
  IL_06A3: ldelem.ref
  IL_06A4: ldstr 0x70001155  // "--create-invitation"
  IL_06A9: call 0x0A000062  // System.String::op_Equality
  IL_06AE: callvirt 0x06000C93  // RuinaModStudio.Services.ModProjectService::CreateAsync
  IL_06B3: callvirt 0x0A0000D6  // ::GetAwaiter
  IL_06B8: stloc.s 23
  IL_06BA: ldloca.s 23
  IL_06BC: call 0x0A0000D7  // ::GetResult
  IL_06C1: callvirt 0x06001A76  // RuinaModStudio.Models.ModProject::get_RootPath
  IL_06C6: call 0x0A0000CF  // System.Console::WriteLine
  IL_06CB: ldc.i4.0
  IL_06CC: stloc.s 18
  IL_06CE: leave IL_08EF
  IL_06D3: ldloc.s 13
  IL_06D5: stloc.s 10
  IL_06D7: ldloc.s 14
  IL_06D9: stloc.s 11
  IL_06DB: ldloc.0
  IL_06DC: ldloc.s 10
  IL_06DE: ldloc.s 11
  IL_06E0: callvirt 0x06000C62  // RuinaModStudio.Services.ModProjectService::ExtractZipAsync
  IL_06E5: callvirt 0x0A0000D8  // System.Threading.Tasks.Task::GetAwaiter
  IL_06EA: stloc.s 24
  IL_06EC: ldloca.s 24
  IL_06EE: call 0x0A0000D9  // System.Runtime.CompilerServices.TaskAwaiter::GetResult
  IL_06F3: ldloc.s 11
  IL_06F5: call 0x0A0000DA  // System.IO.Path::GetFullPath
  IL_06FA: call 0x0A0000CF  // System.Console::WriteLine
  IL_06FF: ldc.i4.0
  IL_0700: stloc.s 18
  IL_0702: leave IL_08EF
  IL_0707: call 0x0A0000DB  // System.Console::get_Error
  IL_070C: ldstr 0x700012C9  // "命令或参数错误。"
  IL_0711: callvirt 0x0A0000DC  // System.IO.TextWriter::WriteLine
  IL_0716: call 0x060000CA  // RuinaModStudio.Program::PrintHelp
  IL_071B: ldc.i4.s 64
  IL_071D: stloc.s 18
  IL_071F: leave IL_08EF
  IL_0724: ldarg.0
  IL_0725: ldc.i4.1
  IL_0726: ldelem.ref
  IL_0727: call 0x0A0000DA  // System.IO.Path::GetFullPath
  IL_072C: stloc.1
  IL_072D: ldloc.1
  IL_072E: call 0x0A0000DD  // System.IO.Directory::Exists
  IL_0733: brtrue.s IL_0746
  IL_0735: ldstr 0x700012DB  // "Mod 目录不存在："
  IL_073A: ldloc.1
  IL_073B: call 0x0A0000DE  // System.String::Concat
  IL_0740: newobj 0x0A0000DF  // System.IO.DirectoryNotFoundException::.ctor
  IL_0745: throw
  IL_0746: nop
  IL_0747: ldloc.0
  IL_0748: ldloc.1
  IL_0749: callvirt 0x06000C99  // RuinaModStudio.Services.ModProjectService::Open
  IL_074E: stloc.2
  IL_074F: leave IL_07D4
  IL_0754: isinst 0x01000059  // System.Exception
  IL_0759: dup
  IL_075A: brtrue.s IL_0760
  IL_075C: pop
  IL_075D: ldc.i4.0
  IL_075E: br.s IL_07B6
  IL_0760: stloc.s 25
  IL_0762: ldarg.0
  IL_0763: ldc.i4.0
  IL_0764: ldelem.ref
  IL_0765: stloc.s 17
  IL_0767: ldloc.s 17
  IL_0769: ldstr 0x7000117D  // "--validate"
  IL_076E: call 0x0A000062  // System.String::op_Equality
  IL_0773: brtrue.s IL_0783
  IL_0775: ldloc.s 17
  IL_0777: ldstr 0x70001239  // "--package"
  IL_077C: call 0x0A000062  // System.String::op_Equality
  IL_0781: brfalse.s IL_0788
  IL_0783: ldc.i4.1
  IL_0784: stloc.s 26
  IL_0786: br.s IL_078B
  IL_0788: ldc.i4.0
  IL_0789: stloc.s 26
  IL_078B: ldloc.s 26
  IL_078D: stloc.s 27
  IL_078F: ldloc.s 27
  IL_0791: brfalse.s IL_07B1
  IL_0793: ldloc.s 25
  IL_0795: isinst 0x01000077  // System.Xml.XmlException
  IL_079A: brtrue.s IL_07A5
  IL_079C: ldloc.s 25
  IL_079E: isinst 0x01000078  // System.IO.InvalidDataException
  IL_07A3: brfalse.s IL_07AA
  IL_07A5: ldc.i4.1
  IL_07A6: stloc.s 28
  IL_07A8: br.s IL_07AD
  IL_07AA: ldc.i4.0
  IL_07AB: stloc.s 28
  IL_07AD: ldloc.s 28
  IL_07AF: stloc.s 27
  IL_07B1: ldloc.s 27
  IL_07B3: ldc.i4.0
  IL_07B4: cgt.un
  IL_07B6: endfilter
  IL_07B8: pop
  IL_07B9: newobj 0x06001A8E  // RuinaModStudio.Models.ModProject::.ctor
  IL_07BE: dup
  IL_07BF: ldloc.1
  IL_07C0: callvirt 0x06001A77  // RuinaModStudio.Models.ModProject::set_RootPath
  IL_07C5: dup
  IL_07C6: ldloc.1
  IL_07C7: call 0x0A0000E0  // System.IO.Path::GetFileName
  IL_07CC: callvirt 0x06001A79  // RuinaModStudio.Models.ModProject::set_Title
  IL_07D1: stloc.2
  IL_07D2: leave.s IL_07D4
  IL_07D4: ldarg.0
  IL_07D5: ldc.i4.0
  IL_07D6: ldelem.ref
  IL_07D7: ldstr 0x70001227  // "--backup"
  IL_07DC: call 0x0A000062  // System.String::op_Equality
  IL_07E1: brfalse.s IL_0810
  IL_07E3: ldloc.0
  IL_07E4: ldloc.2
  IL_07E5: ldarg.0
  IL_07E6: ldc.i4.2
  IL_07E7: ldelem.ref
  IL_07E8: callvirt 0x06000C5D  // RuinaModStudio.Services.ModProjectService::CreateProjectBackupAsync
  IL_07ED: callvirt 0x0A0000D8  // System.Threading.Tasks.Task::GetAwaiter
  IL_07F2: stloc.s 24
  IL_07F4: ldloca.s 24
  IL_07F6: call 0x0A0000D9  // System.Runtime.CompilerServices.TaskAwaiter::GetResult
  IL_07FB: ldarg.0
  IL_07FC: ldc.i4.2
  IL_07FD: ldelem.ref
  IL_07FE: call 0x0A0000DA  // System.IO.Path::GetFullPath
  IL_0803: call 0x0A0000CF  // System.Console::WriteLine
  IL_0808: ldc.i4.0
  IL_0809: stloc.s 18
  IL_080B: leave IL_08EF
  IL_0810: ldloc.0
  IL_0811: ldloc.2
  IL_0812: callvirt 0x06000D10  // RuinaModStudio.Services.ModProjectService::Inspect
  IL_0817: stloc.3
  IL_0818: ldloc.3
  IL_0819: callvirt 0x0A0000E1  // ::GetEnumerator
  IL_081E: stloc.s 29
  IL_0820: br.s IL_0833
  IL_0822: ldloc.s 29
  IL_0824: callvirt 0x0A0000E2  // ::get_Current
  IL_0829: call 0x0600118B  // RuinaModStudio.Services.CheckReport::Format
  IL_082E: call 0x0A0000CF  // System.Console::WriteLine
  IL_0833: ldloc.s 29
  IL_0835: callvirt 0x0A00005D  // System.Collections.IEnumerator::MoveNext
  IL_083A: brtrue.s IL_0822
  IL_083C: leave.s IL_084A
  IL_083E: ldloc.s 29
  IL_0840: brfalse.s IL_0849
  IL_0842: ldloc.s 29
  IL_0844: callvirt 0x0A00005F  // System.IDisposable::Dispose
  IL_0849: endfinally
  IL_084A: ldloc.3
  IL_084B: call 0x0600118A  // RuinaModStudio.Services.CheckReport::Summary
  IL_0850: call 0x0A0000CF  // System.Console::WriteLine
  IL_0855: ldarg.0
  IL_0856: ldlen
  IL_0857: conv.i4
  IL_0858: ldc.i4.4
  IL_0859: bne.un.s IL_0872
  IL_085B: ldloc.2
  IL_085C: ldloc.3
  IL_085D: ldarg.0
  IL_085E: ldc.i4.3
  IL_085F: ldelem.ref
  IL_0860: call 0x0600118C  // RuinaModStudio.Services.CheckReport::Export
  IL_0865: ldarg.0
  IL_0866: ldc.i4.3
  IL_0867: ldelem.ref
  IL_0868: call 0x0A0000DA  // System.IO.Path::GetFullPath
  IL_086D: call 0x0A0000CF  // System.Console::WriteLine
  IL_0872: ldloc.3
  IL_0873: ldsfld 0x04000026  // <>c::<>9__17_0
  IL_0878: dup
  IL_0879: brtrue.s IL_0892
  IL_087B: pop
  IL_087C: ldsfld 0x04000021  // <>c::<>9
  IL_0881: ldftn 0x060000D4  // <>c::<RunCommand>b__17_0
  IL_0887: newobj 0x0A0000E3  // ::.ctor
  IL_088C: dup
  IL_088D: stsfld 0x04000026  // <>c::<>9__17_0
  IL_0892: call 0x2B000008  // System.Linq.Enumerable::Any
  IL_0897: brfalse.s IL_089E
  IL_0899: ldc.i4.2
  IL_089A: stloc.s 18
  IL_089C: leave.s IL_08EF
  IL_089E: ldarg.0
  IL_089F: ldc.i4.0
  IL_08A0: ldelem.ref
  IL_08A1: ldstr 0x70001239  // "--package"
  IL_08A6: call 0x0A000062  // System.String::op_Equality
  IL_08AB: brfalse.s IL_08D2
  IL_08AD: ldloc.0
  IL_08AE: ldloc.2
  IL_08AF: ldarg.0
  IL_08B0: ldc.i4.2
  IL_08B1: ldelem.ref
  IL_08B2: callvirt 0x06000C5B  // RuinaModStudio.Services.ModProjectService::PackageAsync
  IL_08B7: callvirt 0x0A0000D8  // System.Threading.Tasks.Task::GetAwaiter
  IL_08BC: stloc.s 24
  IL_08BE: ldloca.s 24
  IL_08C0: call 0x0A0000D9  // System.Runtime.CompilerServices.TaskAwaiter::GetResult
  IL_08C5: ldarg.0
  IL_08C6: ldc.i4.2
  IL_08C7: ldelem.ref
  IL_08C8: call 0x0A0000DA  // System.IO.Path::GetFullPath
  IL_08CD: call 0x0A0000CF  // System.Console::WriteLine
  IL_08D2: ldc.i4.0
  IL_08D3: stloc.s 18
  IL_08D5: leave.s IL_08EF
  IL_08D7: stloc.s 30
  IL_08D9: call 0x0A0000DB  // System.Console::get_Error
  IL_08DE: ldloc.s 30
  IL_08E0: callvirt 0x0A0000E5  // System.Exception::get_Message
  IL_08E5: callvirt 0x0A0000DC  // System.IO.TextWriter::WriteLine
  IL_08EA: ldc.i4.1
  IL_08EB: stloc.s 18
  IL_08ED: leave.s IL_08EF
  IL_08EF: ldloc.s 18
  IL_08F1: ret
.eh.fat 1 1863 13 1976 28 1876
.eh.fat 2 2080 30 2110 12 0
.eh.fat 0 0 2263 2263 24 16777305
.end

.method 0x060000CC RuinaModStudio.Program::BuildAvaloniaApp
.header 0x2 8 0x0
  IL_0000: call 0x2B000009  // Avalonia.AppBuilder::Configure
  IL_0005: call 0x0A0000E7  // Avalonia.AppBuilderDesktopExtensions::UsePlatformDetect
  IL_000A: ldc.i4.3
  IL_000B: call 0x2B00000A  // System.Array::Empty
  IL_0010: call 0x0A0000E9  // Avalonia.LoggingExtensions::LogToTrace
  IL_0015: ret
.end

.method 0x060000CD RuinaModStudio.Program::.cctor
.header 0x2 8 0x0
  IL_0000: ldstr 0x700012F1  // "手动安全模式。"
  IL_0005: stsfld 0x0400001F  // RuinaModStudio.Program::<RecoveryReason>k__BackingField
  IL_000A: ldc.i4.1
  IL_000B: volatile.
  IL_000D: stsfld 0x04000020  // RuinaModStudio.Program::SaveDiagnostics
  IL_0012: ret
.end

.method 0x060000CE <>c::.cctor
.header 0x2 8 0x0
  IL_0000: newobj 0x060000CF  // <>c::.ctor
  IL_0005: stsfld 0x04000021  // <>c::<>9
  IL_000A: ret
.end

.method 0x060000D0 <>c::<Main>b__9_0
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: ldstr 0x70001301  // "--safe-mode"
  IL_0006: ldc.i4.5
  IL_0007: call 0x0A0000EA  // System.String::Equals
  IL_000C: brtrue.s IL_001E
  IL_000E: ldarg.1
  IL_000F: ldstr 0x70001319  // "/safe"
  IL_0014: ldc.i4.5
  IL_0015: call 0x0A0000EA  // System.String::Equals
  IL_001A: ldc.i4.0
  IL_001B: ceq
  IL_001D: ret
  IL_001E: ldc.i4.0
  IL_001F: ret
.end

.method 0x060000D1 <>c::<ConfigureDiagnostics>b__13_0
.header 0x2 8 0x0
  IL_0000: ldstr 0x70001325  // "Unhandled application exception"
  IL_0005: ldarg.2
  IL_0006: callvirt 0x0A0000EB  // System.UnhandledExceptionEventArgs::get_ExceptionObject
  IL_000B: isinst 0x01000059  // System.Exception
  IL_0010: call 0x060000C9  // RuinaModStudio.Program::WriteDiagnostic
  IL_0015: ret
.end

.method 0x060000D2 <>c::<ConfigureDiagnostics>b__13_1
.header 0x2 8 0x0
  IL_0000: ldstr 0x70001365  // "Unobserved task exception"
  IL_0005: ldarg.2
  IL_0006: callvirt 0x0A0000EC  // System.Threading.Tasks.UnobservedTaskExceptionEventArgs::get_Exception
  IL_000B: call 0x060000C9  // RuinaModStudio.Program::WriteDiagnostic
  IL_0010: ldarg.2
  IL_0011: callvirt 0x0A0000ED  // System.Threading.Tasks.UnobservedTaskExceptionEventArgs::SetObserved
  IL_0016: ret
.end

.method 0x060000D3 <>c::<RunCommand>b__17_1
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: callvirt 0x060015A8  // RuinaModStudio.Services.CompileIssue::get_Error
  IL_0006: ret
.end

.method 0x060000D4 <>c::<RunCommand>b__17_0
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: callvirt 0x0600155E  // RuinaModStudio.Services.ValidationFinding::get_IsBlocking
  IL_0006: ret
.end
