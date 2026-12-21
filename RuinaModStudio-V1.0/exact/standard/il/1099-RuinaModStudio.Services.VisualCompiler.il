
.method 0x06001AC0 RuinaModStudio.Services.VisualCompiler::Compile
.header 0x3013 2 0x11000598
  IL_0000: ldloca.s 0
  IL_0002: call 0x0A000D92  // ::Create
  IL_0007: stfld 0x040016E2  // <Compile>d__0::<>t__builder
  IL_000C: ldloca.s 0
  IL_000E: ldarg.0
  IL_000F: stfld 0x040016E3  // <Compile>d__0::game
  IL_0014: ldloca.s 0
  IL_0016: ldarg.1
  IL_0017: stfld 0x040016E4  // <Compile>d__0::dllName
  IL_001C: ldloca.s 0
  IL_001E: ldarg.2
  IL_001F: stfld 0x040016E5  // <Compile>d__0::rules
  IL_0024: ldloca.s 0
  IL_0026: ldc.i4.m1
  IL_0027: stfld 0x040016E1  // <Compile>d__0::<>1__state
  IL_002C: ldloca.s 0
  IL_002E: ldflda 0x040016E2  // <Compile>d__0::<>t__builder
  IL_0033: ldloca.s 0
  IL_0035: call 0x2B000642  // ::Start
  IL_003A: ldloca.s 0
  IL_003C: ldflda 0x040016E2  // <Compile>d__0::<>t__builder
  IL_0041: call 0x0A000D94  // ::get_Task
  IL_0046: ret
.end

.method 0x06001AC1 <>c::.cctor
.header 0x2 8 0x0
  IL_0000: newobj 0x06001AC2  // <>c::.ctor
  IL_0005: stsfld 0x040016DB  // <>c::<>9
  IL_000A: ret
.end

.method 0x06001AC3 <>c::<Compile>b__0_0
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: callvirt 0x06001AAB  // RuinaModStudio.Services.VisualRule::Generate
  IL_0006: ret
.end

.method 0x06001AC4 <>c::<Compile>b__0_1
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: ldarg.1
  IL_0002: ldc.i4.s 10
  IL_0004: callvirt 0x0A000A07  // System.String::IndexOf
  IL_0009: ldc.i4.1
  IL_000A: add
  IL_000B: callvirt 0x0A0004D3  // System.String::Substring
  IL_0010: ret
.end

.method 0x06001AC6 <>c__DisplayClass0_0::<Compile>b__2
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x040016DE  // <>c__DisplayClass0_0::game
  IL_0006: ldarg.0
  IL_0007: ldfld 0x040016DF  // <>c__DisplayClass0_0::dllName
  IL_000C: newobj 0x0A0002A5  // ::.ctor
  IL_0011: dup
  IL_0012: ldstr 0x7002D183  // "Rules.cs"
  IL_0017: ldarg.0
  IL_0018: ldfld 0x040016E0  // <>c__DisplayClass0_0::script
  IL_001D: callvirt 0x0A000471  // ::set_Item
  IL_0022: ldnull
  IL_0023: call 0x06001605  // RuinaModStudio.Services.OfflineCompiler::Compile
  IL_0028: callvirt 0x060015F2  // RuinaModStudio.Services.CompileResult::Success
  IL_002D: ret
.end

.method 0x06001AC7 <Compile>d__0::MoveNext
.header 0x301b 6 0x11000599
  IL_0000: ldarg.0
  IL_0001: ldfld 0x040016E1  // <Compile>d__0::<>1__state
  IL_0006: stloc.0
  IL_0007: ldloc.0
  IL_0008: brfalse IL_00FA
  IL_000D: ldloc.0
  IL_000E: ldc.i4.1
  IL_000F: sub
  IL_0010: ldc.i4.4
  IL_0011: ble.un IL_01F8
  IL_0016: newobj 0x06001AC5  // <>c__DisplayClass0_0::.ctor
  IL_001B: stloc.2
  IL_001C: ldloc.2
  IL_001D: ldarg.0
  IL_001E: ldfld 0x040016E3  // <Compile>d__0::game
  IL_0023: stfld 0x040016DE  // <>c__DisplayClass0_0::game
  IL_0028: ldloc.2
  IL_0029: ldarg.0
  IL_002A: ldfld 0x040016E4  // <Compile>d__0::dllName
  IL_002F: stfld 0x040016DF  // <>c__DisplayClass0_0::dllName
  IL_0034: ldarg.0
  IL_0035: ldfld 0x040016E5  // <Compile>d__0::rules
  IL_003A: call 0x2B000561  // System.Linq.Enumerable::ToArray
  IL_003F: dup
  IL_0040: call 0x06000D51  // RuinaModStudio.Services.ModProjectService::ValidateRules
  IL_0045: ldsfld 0x040016DC  // <>c::<>9__0_0
  IL_004A: dup
  IL_004B: brtrue.s IL_0064
  IL_004D: pop
  IL_004E: ldsfld 0x040016DB  // <>c::<>9
  IL_0053: ldftn 0x06001AC3  // <>c::<Compile>b__0_0
  IL_0059: newobj 0x0A000415  // ::.ctor
  IL_005E: dup
  IL_005F: stsfld 0x040016DC  // <>c::<>9__0_0
  IL_0064: call 0x2B000108  // System.Linq.Enumerable::Select
  IL_0069: call 0x2B000003  // System.Linq.Enumerable::ToArray
  IL_006E: stloc.3
  IL_006F: ldloc.2
  IL_0070: ldstr 0x7002D195  // "using LOR_DiceSystem;\npublic sealed class StudioRuleInitializer : ModInitializer { public override void OnInitializeMod() { } }\n"
  IL_0075: ldstr 0x7000211F  // "\n"
  IL_007A: ldloc.3
  IL_007B: ldsfld 0x040016DD  // <>c::<>9__0_1
  IL_0080: dup
  IL_0081: brtrue.s IL_009A
  IL_0083: pop
  IL_0084: ldsfld 0x040016DB  // <>c::<>9
  IL_0089: ldftn 0x06001AC4  // <>c::<Compile>b__0_1
  IL_008F: newobj 0x0A0001F0  // ::.ctor
  IL_0094: dup
  IL_0095: stsfld 0x040016DD  // <>c::<>9__0_1
  IL_009A: call 0x2B00002F  // System.Linq.Enumerable::Select
  IL_009F: call 0x0A0001EE  // System.String::Join
  IL_00A4: call 0x0A0000DE  // System.String::Concat
  IL_00A9: stfld 0x040016E0  // <>c__DisplayClass0_0::script
  IL_00AE: call 0x06001600  // RuinaModStudio.Services.OfflineCompiler::get_Available
  IL_00B3: brfalse.s IL_0124
  IL_00B5: ldloc.2
  IL_00B6: ldftn 0x06001AC6  // <>c__DisplayClass0_0::<Compile>b__2
  IL_00BC: newobj 0x0A0005F1  // ::.ctor
  IL_00C1: call 0x2B000243  // System.Threading.Tasks.Task::Run
  IL_00C6: callvirt 0x0A0005F2  // ::GetAwaiter
  IL_00CB: stloc.s 5
  IL_00CD: ldloca.s 5
  IL_00CF: call 0x0A0005F3  // ::get_IsCompleted
  IL_00D4: brtrue.s IL_0117
  IL_00D6: ldarg.0
  IL_00D7: ldc.i4.0
  IL_00D8: dup
  IL_00D9: stloc.0
  IL_00DA: stfld 0x040016E1  // <Compile>d__0::<>1__state
  IL_00DF: ldarg.0
  IL_00E0: ldloc.s 5
  IL_00E2: stfld 0x040016E9  // <Compile>d__0::<>u__1
  IL_00E7: ldarg.0
  IL_00E8: ldflda 0x040016E2  // <Compile>d__0::<>t__builder
  IL_00ED: ldloca.s 5
  IL_00EF: ldarg.0
  IL_00F0: call 0x2B000643  // ::AwaitUnsafeOnCompleted
  IL_00F5: leave IL_06D9
  IL_00FA: ldarg.0
  IL_00FB: ldfld 0x040016E9  // <Compile>d__0::<>u__1
  IL_0100: stloc.s 5
  IL_0102: ldarg.0
  IL_0103: ldflda 0x040016E9  // <Compile>d__0::<>u__1
  IL_0108: initobj 0x1B00017E
  IL_010E: ldarg.0
  IL_010F: ldc.i4.m1
  IL_0110: dup
  IL_0111: stloc.0
  IL_0112: stfld 0x040016E1  // <Compile>d__0::<>1__state
  IL_0117: ldloca.s 5
  IL_0119: call 0x0A0005F4  // ::GetResult
  IL_011E: stloc.1
  IL_011F: leave IL_06B0
  IL_0124: ldarg.0
  IL_0125: ldloca.s 4
  IL_0127: initobj 0x1B000132
  IL_012D: ldloca.s 4
  IL_012F: ldc.i4.0
  IL_0130: call 0x2B0001A3  // <PrivateImplementationDetails>::InlineArrayElementRef
  IL_0135: ldc.i4.s 36
  IL_0137: call 0x0A000D96  // System.Environment::GetFolderPath
  IL_013C: stind.ref
  IL_013D: ldloca.s 4
  IL_013F: ldc.i4.1
  IL_0140: call 0x2B0001A3  // <PrivateImplementationDetails>::InlineArrayElementRef
  IL_0145: ldstr 0x7002D298  // "Microsoft.NET"
  IL_014A: stind.ref
  IL_014B: ldloca.s 4
  IL_014D: ldc.i4.2
  IL_014E: call 0x2B0001A3  // <PrivateImplementationDetails>::InlineArrayElementRef
  IL_0153: ldstr 0x7002D2B4  // "Framework64"
  IL_0158: stind.ref
  IL_0159: ldloca.s 4
  IL_015B: ldc.i4.3
  IL_015C: call 0x2B0001A3  // <PrivateImplementationDetails>::InlineArrayElementRef
  IL_0161: ldstr 0x7002D2CC  // "v4.0.30319"
  IL_0166: stind.ref
  IL_0167: ldloca.s 4
  IL_0169: ldc.i4.4
  IL_016A: call 0x2B0001A3  // <PrivateImplementationDetails>::InlineArrayElementRef
  IL_016F: ldstr 0x7002D2E2  // "csc.exe"
  IL_0174: stind.ref
  IL_0175: ldloca.s 4
  IL_0177: ldc.i4.5
  IL_0178: call 0x2B0001A4  // <PrivateImplementationDetails>::InlineArrayAsReadOnlySpan
  IL_017D: call 0x0A00054C  // System.IO.Path::Combine
  IL_0182: stfld 0x040016E6  // <Compile>d__0::<compiler>5__2
  IL_0187: ldarg.0
  IL_0188: ldfld 0x040016E6  // <Compile>d__0::<compiler>5__2
  IL_018D: call 0x0A0002AC  // System.IO.File::Exists
  IL_0192: brtrue.s IL_019F
  IL_0194: ldstr 0x7002D2F2  // "未找到 Windows .NET Framework 编译器，仍可保存规则。"
  IL_0199: newobj 0x0A000C23  // System.IO.FileNotFoundException::.ctor
  IL_019E: throw
  IL_019F: ldarg.0
  IL_01A0: ldloc.2
  IL_01A1: ldfld 0x040016DE  // <>c__DisplayClass0_0::game
  IL_01A6: ldstr 0x70021033  // "LibraryOfRuina_Data"
  IL_01AB: ldstr 0x700139B1  // "Managed"
  IL_01B0: call 0x0A000474  // System.IO.Path::Combine
  IL_01B5: stfld 0x040016E7  // <Compile>d__0::<managed>5__3
  IL_01BA: ldarg.0
  IL_01BB: call 0x06001978  // RuinaModStudio.Services.UserDataFile::get_StudioDirectory
  IL_01C0: ldstr 0x70010BA3  // "Temp"
  IL_01C5: ldstr 0x7002D340  // "Rules-"
  IL_01CA: call 0x0A0000FF  // System.Guid::NewGuid
  IL_01CF: stloc.s 6
  IL_01D1: ldloca.s 6
  IL_01D3: ldstr 0x700014BB  // "N"
  IL_01D8: call 0x0A00045E  // System.Guid::ToString
  IL_01DD: call 0x0A0000DE  // System.String::Concat
  IL_01E2: call 0x0A000474  // System.IO.Path::Combine
  IL_01E7: stfld 0x040016E8  // <Compile>d__0::<cache>5__4
  IL_01EC: ldarg.0
  IL_01ED: ldfld 0x040016E8  // <Compile>d__0::<cache>5__4
  IL_01F2: call 0x0A0002FB  // System.IO.Directory::CreateDirectory
  IL_01F7: pop
  IL_01F8: nop
  IL_01F9: ldloc.0
  IL_01FA: ldc.i4.1
  IL_01FB: beq IL_028B
  IL_0200: ldloc.0
  IL_0201: ldc.i4.2
  IL_0202: sub
  IL_0203: ldc.i4.3
  IL_0204: ble.un IL_043E
  IL_0209: ldarg.0
  IL_020A: ldarg.0
  IL_020B: ldfld 0x040016E8  // <Compile>d__0::<cache>5__4
  IL_0210: ldstr 0x7002D183  // "Rules.cs"
  IL_0215: call 0x0A00010B  // System.IO.Path::Combine
  IL_021A: stfld 0x040016EA  // <Compile>d__0::<file>5__5
  IL_021F: ldarg.0
  IL_0220: ldarg.0
  IL_0221: ldfld 0x040016E8  // <Compile>d__0::<cache>5__4
  IL_0226: ldloc.2
  IL_0227: ldfld 0x040016DF  // <>c__DisplayClass0_0::dllName
  IL_022C: call 0x0A00010B  // System.IO.Path::Combine
  IL_0231: stfld 0x040016EB  // <Compile>d__0::<output>5__6
  IL_0236: ldarg.0
  IL_0237: ldfld 0x040016EA  // <Compile>d__0::<file>5__5
  IL_023C: ldloc.2
  IL_023D: ldfld 0x040016E0  // <>c__DisplayClass0_0::script
  IL_0242: ldc.i4.1
  IL_0243: newobj 0x0A0000BA  // System.Text.UTF8Encoding::.ctor
  IL_0248: ldloca.s 9
  IL_024A: initobj 0x01000084  // System.Threading.CancellationToken
  IL_0250: ldloc.s 9
  IL_0252: call 0x0A000D97  // System.IO.File::WriteAllTextAsync
  IL_0257: callvirt 0x0A0000D8  // System.Threading.Tasks.Task::GetAwaiter
  IL_025C: stloc.s 8
  IL_025E: ldloca.s 8
  IL_0260: call 0x0A00023C  // System.Runtime.CompilerServices.TaskAwaiter::get_IsCompleted
  IL_0265: brtrue.s IL_02A8
  IL_0267: ldarg.0
  IL_0268: ldc.i4.1
  IL_0269: dup
  IL_026A: stloc.0
  IL_026B: stfld 0x040016E1  // <Compile>d__0::<>1__state
  IL_0270: ldarg.0
  IL_0271: ldloc.s 8
  IL_0273: stfld 0x040016EF  // <Compile>d__0::<>u__2
  IL_0278: ldarg.0
  IL_0279: ldflda 0x040016E2  // <Compile>d__0::<>t__builder
  IL_027E: ldloca.s 8
  IL_0280: ldarg.0
  IL_0281: call 0x2B000644  // ::AwaitUnsafeOnCompleted
  IL_0286: leave IL_06D9
  IL_028B: ldarg.0
  IL_028C: ldfld 0x040016EF  // <Compile>d__0::<>u__2
  IL_0291: stloc.s 8
  IL_0293: ldarg.0
  IL_0294: ldflda 0x040016EF  // <Compile>d__0::<>u__2
  IL_0299: initobj 0x01000070  // System.Runtime.CompilerServices.TaskAwaiter
  IL_029F: ldarg.0
  IL_02A0: ldc.i4.m1
  IL_02A1: dup
  IL_02A2: stloc.0
  IL_02A3: stfld 0x040016E1  // <Compile>d__0::<>1__state
  IL_02A8: ldloca.s 8
  IL_02AA: call 0x0A0000D9  // System.Runtime.CompilerServices.TaskAwaiter::GetResult
  IL_02AF: ldarg.0
  IL_02B0: ldfld 0x040016E6  // <Compile>d__0::<compiler>5__2
  IL_02B5: newobj 0x0A00048F  // System.Diagnostics.ProcessStartInfo::.ctor
  IL_02BA: dup
  IL_02BB: ldarg.0
  IL_02BC: ldfld 0x040016E8  // <Compile>d__0::<cache>5__4
  IL_02C1: callvirt 0x0A0002F3  // System.Diagnostics.ProcessStartInfo::set_WorkingDirectory
  IL_02C6: dup
  IL_02C7: ldc.i4.0
  IL_02C8: callvirt 0x0A0002F4  // System.Diagnostics.ProcessStartInfo::set_UseShellExecute
  IL_02CD: dup
  IL_02CE: ldc.i4.1
  IL_02CF: callvirt 0x0A000C6A  // System.Diagnostics.ProcessStartInfo::set_CreateNoWindow
  IL_02D4: dup
  IL_02D5: ldc.i4.1
  IL_02D6: callvirt 0x0A000C68  // System.Diagnostics.ProcessStartInfo::set_RedirectStandardOutput
  IL_02DB: dup
  IL_02DC: ldc.i4.1
  IL_02DD: callvirt 0x0A000C69  // System.Diagnostics.ProcessStartInfo::set_RedirectStandardError
  IL_02E2: dup
  IL_02E3: callvirt 0x0A000C67  // System.Diagnostics.ProcessStartInfo::get_ArgumentList
  IL_02E8: ldstr 0x7002D34E  // "/nologo"
  IL_02ED: callvirt 0x0A000454  // ::Add
  IL_02F2: dup
  IL_02F3: callvirt 0x0A000C67  // System.Diagnostics.ProcessStartInfo::get_ArgumentList
  IL_02F8: ldstr 0x7002D35E  // "/noconfig"
  IL_02FD: callvirt 0x0A000454  // ::Add
  IL_0302: dup
  IL_0303: callvirt 0x0A000C67  // System.Diagnostics.ProcessStartInfo::get_ArgumentList
  IL_0308: ldstr 0x7002D372  // "/nostdlib+"
  IL_030D: callvirt 0x0A000454  // ::Add
  IL_0312: dup
  IL_0313: callvirt 0x0A000C67  // System.Diagnostics.ProcessStartInfo::get_ArgumentList
  IL_0318: ldstr 0x7002D388  // "/target:library"
  IL_031D: callvirt 0x0A000454  // ::Add
  IL_0322: dup
  IL_0323: callvirt 0x0A000C67  // System.Diagnostics.ProcessStartInfo::get_ArgumentList
  IL_0328: ldstr 0x7002D3A8  // "/optimize+"
  IL_032D: callvirt 0x0A000454  // ::Add
  IL_0332: dup
  IL_0333: callvirt 0x0A000C67  // System.Diagnostics.ProcessStartInfo::get_ArgumentList
  IL_0338: ldstr 0x7002D3BE  // "/out:"
  IL_033D: ldarg.0
  IL_033E: ldfld 0x040016EB  // <Compile>d__0::<output>5__6
  IL_0343: call 0x0A0000DE  // System.String::Concat
  IL_0348: callvirt 0x0A000454  // ::Add
  IL_034D: stloc.s 7
  IL_034F: ldloc.s 7
  IL_0351: callvirt 0x0A000C6B  // System.Diagnostics.ProcessStartInfo::get_Environment
  IL_0356: ldstr 0x70028B66  // "TEMP"
  IL_035B: ldloc.s 7
  IL_035D: callvirt 0x0A000C6B  // System.Diagnostics.ProcessStartInfo::get_Environment
  IL_0362: ldstr 0x70028B5E  // "TMP"
  IL_0367: ldarg.0
  IL_0368: ldfld 0x040016E8  // <Compile>d__0::<cache>5__4
  IL_036D: dup
  IL_036E: stloc.s 10
  IL_0370: callvirt 0x0A000C6C  // ::set_Item
  IL_0375: ldloc.s 10
  IL_0377: callvirt 0x0A000C6C  // ::set_Item
  IL_037C: ldc.i4.7
  IL_037D: newarr 0x01000006  // System.String
  IL_0382: dup
  IL_0383: ldc.i4.0
  IL_0384: ldstr 0x7001D4F9  // "mscorlib"
  IL_0389: stelem.ref
  IL_038A: dup
  IL_038B: ldc.i4.1
  IL_038C: ldstr 0x7000DB40  // "System"
  IL_0391: stelem.ref
  IL_0392: dup
  IL_0393: ldc.i4.2
  IL_0394: ldstr 0x7002D3CA  // "System.Core"
  IL_0399: stelem.ref
  IL_039A: dup
  IL_039B: ldc.i4.3
  IL_039C: ldstr 0x7001D523  // "Assembly-CSharp"
  IL_03A1: stelem.ref
  IL_03A2: dup
  IL_03A3: ldc.i4.4
  IL_03A4: ldstr 0x7001D5A3  // "UnityEngine"
  IL_03A9: stelem.ref
  IL_03AA: dup
  IL_03AB: ldc.i4.5
  IL_03AC: ldstr 0x7002D3E2  // "UnityEngine.CoreModule"
  IL_03B1: stelem.ref
  IL_03B2: dup
  IL_03B3: ldc.i4.6
  IL_03B4: ldstr 0x7002D410  // "UnityEngine.UI"
  IL_03B9: stelem.ref
  IL_03BA: stloc.s 11
  IL_03BC: ldc.i4.0
  IL_03BD: stloc.s 12
  IL_03BF: br.s IL_0408
  IL_03C1: ldloc.s 11
  IL_03C3: ldloc.s 12
  IL_03C5: ldelem.ref
  IL_03C6: stloc.s 13
  IL_03C8: ldarg.0
  IL_03C9: ldfld 0x040016E7  // <Compile>d__0::<managed>5__3
  IL_03CE: ldloc.s 13
  IL_03D0: ldstr 0x7001E7E1  // ".dll"
  IL_03D5: call 0x0A0000DE  // System.String::Concat
  IL_03DA: call 0x0A00010B  // System.IO.Path::Combine
  IL_03DF: stloc.s 14
  IL_03E1: ldloc.s 14
  IL_03E3: call 0x0A0002AC  // System.IO.File::Exists
  IL_03E8: brfalse.s IL_0402
  IL_03EA: ldloc.s 7
  IL_03EC: callvirt 0x0A000C67  // System.Diagnostics.ProcessStartInfo::get_ArgumentList
  IL_03F1: ldstr 0x7002D42E  // "/reference:"
  IL_03F6: ldloc.s 14
  IL_03F8: call 0x0A0000DE  // System.String::Concat
  IL_03FD: callvirt 0x0A000454  // ::Add
  IL_0402: ldloc.s 12
  IL_0404: ldc.i4.1
  IL_0405: add
  IL_0406: stloc.s 12
  IL_0408: ldloc.s 12
  IL_040A: ldloc.s 11
  IL_040C: ldlen
  IL_040D: conv.i4
  IL_040E: blt.s IL_03C1
  IL_0410: ldloc.s 7
  IL_0412: callvirt 0x0A000C67  // System.Diagnostics.ProcessStartInfo::get_ArgumentList
  IL_0417: ldarg.0
  IL_0418: ldfld 0x040016EA  // <Compile>d__0::<file>5__5
  IL_041D: callvirt 0x0A000454  // ::Add
  IL_0422: ldarg.0
  IL_0423: ldloc.s 7
  IL_0425: call 0x0A0002F5  // System.Diagnostics.Process::Start
  IL_042A: dup
  IL_042B: brtrue.s IL_0439
  IL_042D: pop
  IL_042E: ldstr 0x7002D446  // "无法启动编译器。"
  IL_0433: newobj 0x0A00031A  // System.IO.IOException::.ctor
  IL_0438: throw
  IL_0439: stfld 0x040016EC  // <Compile>d__0::<proc>5__7
  IL_043E: nop
  IL_043F: ldloc.0
  IL_0440: ldc.i4.2
  IL_0441: sub
  IL_0442: switch IL_04CC,IL_053A,IL_059E,IL_0625
  IL_0457: ldarg.0
  IL_0458: ldarg.0
  IL_0459: ldfld 0x040016EC  // <Compile>d__0::<proc>5__7
  IL_045E: callvirt 0x0A000C70  // System.Diagnostics.Process::get_StandardOutput
  IL_0463: callvirt 0x0A000D98  // System.IO.TextReader::ReadToEndAsync
  IL_0468: stfld 0x040016ED  // <Compile>d__0::<stdout>5__8
  IL_046D: ldarg.0
  IL_046E: ldarg.0
  IL_046F: ldfld 0x040016EC  // <Compile>d__0::<proc>5__7
  IL_0474: callvirt 0x0A000C72  // System.Diagnostics.Process::get_StandardError
  IL_0479: callvirt 0x0A000D98  // System.IO.TextReader::ReadToEndAsync
  IL_047E: stfld 0x040016EE  // <Compile>d__0::<stderr>5__9
  IL_0483: ldarg.0
  IL_0484: ldfld 0x040016EC  // <Compile>d__0::<proc>5__7
  IL_0489: ldloca.s 9
  IL_048B: initobj 0x01000084  // System.Threading.CancellationToken
  IL_0491: ldloc.s 9
  IL_0493: callvirt 0x0A000C73  // System.Diagnostics.Process::WaitForExitAsync
  IL_0498: callvirt 0x0A0000D8  // System.Threading.Tasks.Task::GetAwaiter
  IL_049D: stloc.s 8
  IL_049F: ldloca.s 8
  IL_04A1: call 0x0A00023C  // System.Runtime.CompilerServices.TaskAwaiter::get_IsCompleted
  IL_04A6: brtrue.s IL_04E9
  IL_04A8: ldarg.0
  IL_04A9: ldc.i4.2
  IL_04AA: dup
  IL_04AB: stloc.0
  IL_04AC: stfld 0x040016E1  // <Compile>d__0::<>1__state
  IL_04B1: ldarg.0
  IL_04B2: ldloc.s 8
  IL_04B4: stfld 0x040016EF  // <Compile>d__0::<>u__2
  IL_04B9: ldarg.0
  IL_04BA: ldflda 0x040016E2  // <Compile>d__0::<>t__builder
  IL_04BF: ldloca.s 8
  IL_04C1: ldarg.0
  IL_04C2: call 0x2B000644  // ::AwaitUnsafeOnCompleted
  IL_04C7: leave IL_06D9
  IL_04CC: ldarg.0
  IL_04CD: ldfld 0x040016EF  // <Compile>d__0::<>u__2
  IL_04D2: stloc.s 8
  IL_04D4: ldarg.0
  IL_04D5: ldflda 0x040016EF  // <Compile>d__0::<>u__2
  IL_04DA: initobj 0x01000070  // System.Runtime.CompilerServices.TaskAwaiter
  IL_04E0: ldarg.0
  IL_04E1: ldc.i4.m1
  IL_04E2: dup
  IL_04E3: stloc.0
  IL_04E4: stfld 0x040016E1  // <Compile>d__0::<>1__state
  IL_04E9: ldloca.s 8
  IL_04EB: call 0x0A0000D9  // System.Runtime.CompilerServices.TaskAwaiter::GetResult
  IL_04F0: ldarg.0
  IL_04F1: ldfld 0x040016EC  // <Compile>d__0::<proc>5__7
  IL_04F6: callvirt 0x0A000C77  // System.Diagnostics.Process::get_ExitCode
  IL_04FB: brfalse IL_05DC
  IL_0500: ldarg.0
  IL_0501: ldfld 0x040016ED  // <Compile>d__0::<stdout>5__8
  IL_0506: callvirt 0x0A0004EF  // ::GetAwaiter
  IL_050B: stloc.s 15
  IL_050D: ldloca.s 15
  IL_050F: call 0x0A0004F0  // ::get_IsCompleted
  IL_0514: brtrue.s IL_0557
  IL_0516: ldarg.0
  IL_0517: ldc.i4.3
  IL_0518: dup
  IL_0519: stloc.0
  IL_051A: stfld 0x040016E1  // <Compile>d__0::<>1__state
  IL_051F: ldarg.0
  IL_0520: ldloc.s 15
  IL_0522: stfld 0x040016F1  // <Compile>d__0::<>u__3
  IL_0527: ldarg.0
  IL_0528: ldflda 0x040016E2  // <Compile>d__0::<>t__builder
  IL_052D: ldloca.s 15
  IL_052F: ldarg.0
  IL_0530: call 0x2B000645  // ::AwaitUnsafeOnCompleted
  IL_0535: leave IL_06D9
  IL_053A: ldarg.0
  IL_053B: ldfld 0x040016F1  // <Compile>d__0::<>u__3
  IL_0540: stloc.s 15
  IL_0542: ldarg.0
  IL_0543: ldflda 0x040016F1  // <Compile>d__0::<>u__3
  IL_0548: initobj 0x1B00010F
  IL_054E: ldarg.0
  IL_054F: ldc.i4.m1
  IL_0550: dup
  IL_0551: stloc.0
  IL_0552: stfld 0x040016E1  // <Compile>d__0::<>1__state
  IL_0557: ldarg.0
  IL_0558: ldloca.s 15
  IL_055A: call 0x0A0004F1  // ::GetResult
  IL_055F: stfld 0x040016F0  // <Compile>d__0::<>7__wrap9
  IL_0564: ldarg.0
  IL_0565: ldfld 0x040016EE  // <Compile>d__0::<stderr>5__9
  IL_056A: callvirt 0x0A0004EF  // ::GetAwaiter
  IL_056F: stloc.s 15
  IL_0571: ldloca.s 15
  IL_0573: call 0x0A0004F0  // ::get_IsCompleted
  IL_0578: brtrue.s IL_05BB
  IL_057A: ldarg.0
  IL_057B: ldc.i4.4
  IL_057C: dup
  IL_057D: stloc.0
  IL_057E: stfld 0x040016E1  // <Compile>d__0::<>1__state
  IL_0583: ldarg.0
  IL_0584: ldloc.s 15
  IL_0586: stfld 0x040016F1  // <Compile>d__0::<>u__3
  IL_058B: ldarg.0
  IL_058C: ldflda 0x040016E2  // <Compile>d__0::<>t__builder
  IL_0591: ldloca.s 15
  IL_0593: ldarg.0
  IL_0594: call 0x2B000645  // ::AwaitUnsafeOnCompleted
  IL_0599: leave IL_06D9
  IL_059E: ldarg.0
  IL_059F: ldfld 0x040016F1  // <Compile>d__0::<>u__3
  IL_05A4: stloc.s 15
  IL_05A6: ldarg.0
  IL_05A7: ldflda 0x040016F1  // <Compile>d__0::<>u__3
  IL_05AC: initobj 0x1B00010F
  IL_05B2: ldarg.0
  IL_05B3: ldc.i4.m1
  IL_05B4: dup
  IL_05B5: stloc.0
  IL_05B6: stfld 0x040016E1  // <Compile>d__0::<>1__state
  IL_05BB: ldloca.s 15
  IL_05BD: call 0x0A0004F1  // ::GetResult
  IL_05C2: stloc.s 10
  IL_05C4: ldarg.0
  IL_05C5: ldfld 0x040016F0  // <Compile>d__0::<>7__wrap9
  IL_05CA: ldstr 0x7000211F  // "\n"
  IL_05CF: ldloc.s 10
  IL_05D1: call 0x0A00016E  // System.String::Concat
  IL_05D6: newobj 0x0A0001F7  // System.IO.InvalidDataException::.ctor
  IL_05DB: throw
  IL_05DC: ldarg.0
  IL_05DD: ldfld 0x040016EB  // <Compile>d__0::<output>5__6
  IL_05E2: ldloca.s 9
  IL_05E4: initobj 0x01000084  // System.Threading.CancellationToken
  IL_05EA: ldloc.s 9
  IL_05EC: call 0x0A000D99  // System.IO.File::ReadAllBytesAsync
  IL_05F1: callvirt 0x0A0005F2  // ::GetAwaiter
  IL_05F6: stloc.s 5
  IL_05F8: ldloca.s 5
  IL_05FA: call 0x0A0005F3  // ::get_IsCompleted
  IL_05FF: brtrue.s IL_0642
  IL_0601: ldarg.0
  IL_0602: ldc.i4.5
  IL_0603: dup
  IL_0604: stloc.0
  IL_0605: stfld 0x040016E1  // <Compile>d__0::<>1__state
  IL_060A: ldarg.0
  IL_060B: ldloc.s 5
  IL_060D: stfld 0x040016E9  // <Compile>d__0::<>u__1
  IL_0612: ldarg.0
  IL_0613: ldflda 0x040016E2  // <Compile>d__0::<>t__builder
  IL_0618: ldloca.s 5
  IL_061A: ldarg.0
  IL_061B: call 0x2B000643  // ::AwaitUnsafeOnCompleted
  IL_0620: leave IL_06D9
  IL_0625: ldarg.0
  IL_0626: ldfld 0x040016E9  // <Compile>d__0::<>u__1
  IL_062B: stloc.s 5
  IL_062D: ldarg.0
  IL_062E: ldflda 0x040016E9  // <Compile>d__0::<>u__1
  IL_0633: initobj 0x1B00017E
  IL_0639: ldarg.0
  IL_063A: ldc.i4.m1
  IL_063B: dup
  IL_063C: stloc.0
  IL_063D: stfld 0x040016E1  // <Compile>d__0::<>1__state
  IL_0642: ldloca.s 5
  IL_0644: call 0x0A0005F4  // ::GetResult
  IL_0649: stloc.1
  IL_064A: leave.s IL_06B0
  IL_064C: ldloc.0
  IL_064D: ldc.i4.0
  IL_064E: bge.s IL_0663
  IL_0650: ldarg.0
  IL_0651: ldfld 0x040016EC  // <Compile>d__0::<proc>5__7
  IL_0656: brfalse.s IL_0663
  IL_0658: ldarg.0
  IL_0659: ldfld 0x040016EC  // <Compile>d__0::<proc>5__7
  IL_065E: callvirt 0x0A00005F  // System.IDisposable::Dispose
  IL_0663: endfinally
  IL_0664: ldloc.0
  IL_0665: ldc.i4.0
  IL_0666: bge.s IL_0681
  IL_0668: ldarg.0
  IL_0669: ldfld 0x040016E8  // <Compile>d__0::<cache>5__4
  IL_066E: call 0x0A0000DD  // System.IO.Directory::Exists
  IL_0673: brfalse.s IL_0681
  IL_0675: ldarg.0
  IL_0676: ldfld 0x040016E8  // <Compile>d__0::<cache>5__4
  IL_067B: ldc.i4.1
  IL_067C: call 0x0A00092C  // System.IO.Directory::Delete
  IL_0681: endfinally
  IL_0682: stloc.s 16
  IL_0684: ldarg.0
  IL_0685: ldc.i4.s -2
  IL_0687: stfld 0x040016E1  // <Compile>d__0::<>1__state
  IL_068C: ldarg.0
  IL_068D: ldnull
  IL_068E: stfld 0x040016E6  // <Compile>d__0::<compiler>5__2
  IL_0693: ldarg.0
  IL_0694: ldnull
  IL_0695: stfld 0x040016E7  // <Compile>d__0::<managed>5__3
  IL_069A: ldarg.0
  IL_069B: ldnull
  IL_069C: stfld 0x040016E8  // <Compile>d__0::<cache>5__4
  IL_06A1: ldarg.0
  IL_06A2: ldflda 0x040016E2  // <Compile>d__0::<>t__builder
  IL_06A7: ldloc.s 16
  IL_06A9: call 0x0A000D9A  // ::SetException
  IL_06AE: leave.s IL_06D9
  IL_06B0: ldarg.0
  IL_06B1: ldc.i4.s -2
  IL_06B3: stfld 0x040016E1  // <Compile>d__0::<>1__state
  IL_06B8: ldarg.0
  IL_06B9: ldnull
  IL_06BA: stfld 0x040016E6  // <Compile>d__0::<compiler>5__2
  IL_06BF: ldarg.0
  IL_06C0: ldnull
  IL_06C1: stfld 0x040016E7  // <Compile>d__0::<managed>5__3
  IL_06C6: ldarg.0
  IL_06C7: ldnull
  IL_06C8: stfld 0x040016E8  // <Compile>d__0::<cache>5__4
  IL_06CD: ldarg.0
  IL_06CE: ldflda 0x040016E2  // <Compile>d__0::<>t__builder
  IL_06D3: ldloc.1
  IL_06D4: call 0x0A000D9B  // ::SetResult
  IL_06D9: ret
.eh.fat 2 1087 525 1612 24 0
.eh.fat 2 505 1131 1636 30 0
.eh.fat 0 7 1659 1666 46 16777305
.end

.method 0x06001AC8 <Compile>d__0::SetStateMachine
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldflda 0x040016E2  // <Compile>d__0::<>t__builder
  IL_0006: ldarg.1
  IL_0007: call 0x0A000D9C  // ::SetStateMachine
  IL_000C: ret
.end
