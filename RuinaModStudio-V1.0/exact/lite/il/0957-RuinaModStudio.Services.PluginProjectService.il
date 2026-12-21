
.method 0x06001633 RuinaModStudio.Services.PluginProjectService::CreateProject
.header 0x3013 5 0x110004fe
  IL_0000: newobj 0x0600163B  // <>c__DisplayClass1_0::.ctor
  IL_0005: stloc.0
  IL_0006: ldarg.1
  IL_0007: call 0x06000CF6  // RuinaModStudio.Services.ModProjectService::RequireWritableDestination
  IL_000C: ldloc.0
  IL_000D: ldarg.2
  IL_000E: call 0x06001635  // RuinaModStudio.Services.PluginProjectService::ResolveManagedFolder
  IL_0013: stfld 0x040014A5  // <>c__DisplayClass1_0::managed
  IL_0018: ldloc.0
  IL_0019: newobj 0x06001A8E  // RuinaModStudio.Models.ModProject::.ctor
  IL_001E: dup
  IL_001F: ldarg.1
  IL_0020: callvirt 0x06001A77  // RuinaModStudio.Models.ModProject::set_RootPath
  IL_0025: stfld 0x040014A6  // <>c__DisplayClass1_0::mod
  IL_002A: ldloc.0
  IL_002B: ldfld 0x040014A6  // <>c__DisplayClass1_0::mod
  IL_0030: ldc.i4.1
  IL_0031: newarr 0x01000006  // System.String
  IL_0036: dup
  IL_0037: ldc.i4.0
  IL_0038: ldstr 0x700060C1  // "Assemblies"
  IL_003D: stelem.ref
  IL_003E: call 0x06000CEC  // RuinaModStudio.Services.ModProjectService::ProjectPath
  IL_0043: stloc.1
  IL_0044: ldloc.0
  IL_0045: ldfld 0x040014A6  // <>c__DisplayClass1_0::mod
  IL_004A: ldc.i4.1
  IL_004B: newarr 0x01000006  // System.String
  IL_0050: dup
  IL_0051: ldc.i4.0
  IL_0052: ldstr 0x70002DB4  // "Code"
  IL_0057: stelem.ref
  IL_0058: call 0x06000CEC  // RuinaModStudio.Services.ModProjectService::ProjectPath
  IL_005D: stloc.2
  IL_005E: ldloc.0
  IL_005F: ldfld 0x040014A6  // <>c__DisplayClass1_0::mod
  IL_0064: ldc.i4.2
  IL_0065: newarr 0x01000006  // System.String
  IL_006A: dup
  IL_006B: ldc.i4.0
  IL_006C: ldstr 0x70002DB4  // "Code"
  IL_0071: stelem.ref
  IL_0072: dup
  IL_0073: ldc.i4.1
  IL_0074: ldstr 0x70012220  // "RuinaModPlugin.csproj"
  IL_0079: stelem.ref
  IL_007A: call 0x06000CEC  // RuinaModStudio.Services.ModProjectService::ProjectPath
  IL_007F: stloc.3
  IL_0080: ldloc.0
  IL_0081: ldfld 0x040014A6  // <>c__DisplayClass1_0::mod
  IL_0086: ldc.i4.2
  IL_0087: newarr 0x01000006  // System.String
  IL_008C: dup
  IL_008D: ldc.i4.0
  IL_008E: ldstr 0x70002DB4  // "Code"
  IL_0093: stelem.ref
  IL_0094: dup
  IL_0095: ldc.i4.1
  IL_0096: ldstr 0x7002767F  // "ModInitializer.cs"
  IL_009B: stelem.ref
  IL_009C: call 0x06000CEC  // RuinaModStudio.Services.ModProjectService::ProjectPath
  IL_00A1: stloc.s 4
  IL_00A3: ldsfld 0x040014A1  // RuinaModStudio.Services.PluginProjectService::CandidateReferences
  IL_00A8: ldloc.0
  IL_00A9: ldftn 0x0600163C  // <>c__DisplayClass1_0::<CreateProject>b__0
  IL_00AF: newobj 0x0A0001F0  // ::.ctor
  IL_00B4: call 0x2B00002F  // System.Linq.Enumerable::Select
  IL_00B9: ldc.i4.2
  IL_00BA: newarr 0x01000006  // System.String
  IL_00BF: dup
  IL_00C0: ldc.i4.0
  IL_00C1: ldstr 0x700276A3  // "0Harmony.dll"
  IL_00C6: stelem.ref
  IL_00C7: dup
  IL_00C8: ldc.i4.1
  IL_00C9: ldstr 0x700276BD  // "BaseMod.dll"
  IL_00CE: stelem.ref
  IL_00CF: ldloc.0
  IL_00D0: ldftn 0x0600163D  // <>c__DisplayClass1_0::<CreateProject>b__1
  IL_00D6: newobj 0x0A0001F0  // ::.ctor
  IL_00DB: call 0x2B00002F  // System.Linq.Enumerable::Select
  IL_00E0: call 0x2B0000D0  // System.Linq.Enumerable::Concat
  IL_00E5: ldsfld 0x040014A2  // <>O::<0>__Exists
  IL_00EA: dup
  IL_00EB: brtrue.s IL_0100
  IL_00ED: pop
  IL_00EE: ldnull
  IL_00EF: ldftn 0x0A0002AC  // System.IO.File::Exists
  IL_00F5: newobj 0x0A0000B3  // ::.ctor
  IL_00FA: dup
  IL_00FB: stsfld 0x040014A2  // <>O::<0>__Exists
  IL_0100: call 0x2B000002  // System.Linq.Enumerable::Where
  IL_0105: call 0x0A000241  // System.StringComparer::get_OrdinalIgnoreCase
  IL_010A: call 0x2B000284  // System.Linq.Enumerable::Distinct
  IL_010F: call 0x2B000003  // System.Linq.Enumerable::ToArray
  IL_0114: dup
  IL_0115: ldsfld 0x040014A4  // <>c::<>9__1_2
  IL_011A: dup
  IL_011B: brtrue.s IL_0134
  IL_011D: pop
  IL_011E: ldsfld 0x040014A3  // <>c::<>9
  IL_0123: ldftn 0x0600163A  // <>c::<CreateProject>b__1_2
  IL_0129: newobj 0x0A0000B3  // ::.ctor
  IL_012E: dup
  IL_012F: stsfld 0x040014A4  // <>c::<>9__1_2
  IL_0134: call 0x2B00002E  // System.Linq.Enumerable::Any
  IL_0139: brtrue.s IL_0146
  IL_013B: ldstr 0x700276D5  // "Managed 目录中没有 Assembly-CSharp.dll。"
  IL_0140: newobj 0x0A000C11  // System.IO.FileNotFoundException::.ctor
  IL_0145: throw
  IL_0146: newobj 0x0A000174  // System.Text.StringBuilder::.ctor
  IL_014B: stloc.s 5
  IL_014D: stloc.s 6
  IL_014F: ldc.i4.0
  IL_0150: stloc.s 7
  IL_0152: br.s IL_01C4
  IL_0154: ldloc.s 6
  IL_0156: ldloc.s 7
  IL_0158: ldelem.ref
  IL_0159: stloc.s 8
  IL_015B: ldloc.s 8
  IL_015D: call 0x0A0002FC  // System.IO.Path::GetFileNameWithoutExtension
  IL_0162: stloc.s 9
  IL_0164: ldloc.s 5
  IL_0166: stloc.s 10
  IL_0168: ldloc.s 10
  IL_016A: ldloca.s 11
  IL_016C: ldc.i4.s 89
  IL_016E: ldc.i4.2
  IL_016F: ldloc.s 10
  IL_0171: call 0x0A000B1D  // AppendInterpolatedStringHandler::.ctor
  IL_0176: ldloca.s 11
  IL_0178: ldstr 0x7002771B  // "<Reference Include=\""
  IL_017D: call 0x0A000B1E  // AppendInterpolatedStringHandler::AppendLiteral
  IL_0182: ldloca.s 11
  IL_0184: ldloc.s 9
  IL_0186: call 0x0A000C12  // System.Security.SecurityElement::Escape
  IL_018B: call 0x0A000B1F  // AppendInterpolatedStringHandler::AppendFormatted
  IL_0190: ldloca.s 11
  IL_0192: ldstr 0x70027745  // "\">\r\n  <HintPath>"
  IL_0197: call 0x0A000B1E  // AppendInterpolatedStringHandler::AppendLiteral
  IL_019C: ldloca.s 11
  IL_019E: ldloc.s 8
  IL_01A0: call 0x0A000C12  // System.Security.SecurityElement::Escape
  IL_01A5: call 0x0A000B1F  // AppendInterpolatedStringHandler::AppendFormatted
  IL_01AA: ldloca.s 11
  IL_01AC: ldstr 0x70027767  // "</HintPath>\r\n  <Private>False</Private>\r\n</Reference>"
  IL_01B1: call 0x0A000B1E  // AppendInterpolatedStringHandler::AppendLiteral
  IL_01B6: ldloca.s 11
  IL_01B8: callvirt 0x0A000B20  // System.Text.StringBuilder::AppendLine
  IL_01BD: pop
  IL_01BE: ldloc.s 7
  IL_01C0: ldc.i4.1
  IL_01C1: add
  IL_01C2: stloc.s 7
  IL_01C4: ldloc.s 7
  IL_01C6: ldloc.s 6
  IL_01C8: ldlen
  IL_01C9: conv.i4
  IL_01CA: blt.s IL_0154
  IL_01CC: ldloc.1
  IL_01CD: call 0x0A0002FB  // System.IO.Directory::CreateDirectory
  IL_01D2: pop
  IL_01D3: ldloc.2
  IL_01D4: call 0x0A0002FB  // System.IO.Directory::CreateDirectory
  IL_01D9: pop
  IL_01DA: ldloc.0
  IL_01DB: ldloca.s 12
  IL_01DD: ldc.i4 699
  IL_01E2: ldc.i4.1
  IL_01E3: call 0x0A0000C7  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::.ctor
  IL_01E8: ldloca.s 12
  IL_01EA: ldstr 0x700277D3  // "<Project Sdk=\"Microsoft.NET.Sdk\">\r\n  <PropertyGroup>\r\n    <TargetFramework>net472</TargetFramework>\r\n    <OutputType>Library</OutputType>\r\n    <LangVersion>latest</LangVersion>\r\n    <Nullable>disable</Nullable>\r\n    <ImplicitUsings>disable</ImplicitUsings>\r\n    <GenerateAssemblyInfo>false</GenerateAssemblyInfo>\r\n    <AppendTargetFrameworkToOutputPath>false</AppendTargetFrameworkToOutputPath>\r\n    <OutputPath>..\\Assemblies\\</OutputPath>\r\n    <PlatformTarget>AnyCPU</PlatformTarget>\r\n  </PropertyGroup>\r\n  <ItemGroup>\r\n    "
  IL_01EF: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_01F4: ldloca.s 12
  IL_01F6: ldloc.s 5
  IL_01F8: call 0x2B0005C1  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_01FD: ldloca.s 12
  IL_01FF: ldstr 0x70027BF0  // "\r\n  </ItemGroup>\r\n  <ItemGroup>\r\n    <PackageReference Include=\"Microsoft.NETFramework.ReferenceAssemblies\" Version=\"1.0.3\" PrivateAssets=\"all\" />\r\n  </ItemGroup>\r\n</Project>"
  IL_0204: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_0209: ldloca.s 12
  IL_020B: call 0x0A0000CE  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::ToStringAndClear
  IL_0210: stfld 0x040014A7  // <>c__DisplayClass1_0::xml
  IL_0215: ldloc.3
  IL_0216: call 0x0A0002AC  // System.IO.File::Exists
  IL_021B: brfalse.s IL_023B
  IL_021D: ldloc.3
  IL_021E: call 0x0A0003AF  // System.IO.File::ReadAllText
  IL_0223: ldloc.0
  IL_0224: ldfld 0x040014A7  // <>c__DisplayClass1_0::xml
  IL_0229: call 0x0A0002BE  // System.String::op_Inequality
  IL_022E: brfalse.s IL_023B
  IL_0230: ldstr 0x70027D4F  // "检测到已有且内容不同的工程文件。为保护手写依赖，请先备份并改名，或直接使用现有工程。"
  IL_0235: newobj 0x0A00031A  // System.IO.IOException::.ctor
  IL_023A: throw
  IL_023B: ldloc.3
  IL_023C: call 0x0A0002AC  // System.IO.File::Exists
  IL_0241: brtrue.s IL_0256
  IL_0243: ldloc.3
  IL_0244: ldloc.0
  IL_0245: ldftn 0x0600163E  // <>c__DisplayClass1_0::<CreateProject>b__3
  IL_024B: newobj 0x0A0002FE  // ::.ctor
  IL_0250: ldc.i4.0
  IL_0251: call 0x060018F4  // RuinaModStudio.Services.UserDataFile::Write
  IL_0256: ldloc.s 4
  IL_0258: call 0x0A0002AC  // System.IO.File::Exists
  IL_025D: brtrue.s IL_0270
  IL_025F: ldloc.s 4
  IL_0261: ldstr 0x70027DA5  // "// Minimal entry point based on the public LoR Mod examples.\r\n// Add your PassiveAbility / DiceCardSelfAbility / DiceCardAbility classes in separate files.\r\npublic sealed class MyModInitializer : ModInitializer\r\n{\r\n    public override void OnInitializeMod()\r\n    {\r\n        // TODO: register Harmony patches or initialize your custom systems here.\r\n    }\r\n}"
  IL_0266: ldstr 0x70002920  // ".cs"
  IL_026B: call 0x06000CF4  // RuinaModStudio.Services.ModProjectService::WriteOutput
  IL_0270: ldloc.3
  IL_0271: ret
.end

.method 0x06001634 RuinaModStudio.Services.PluginProjectService::BuildAsync
.header 0x3013 2 0x110004ff
  IL_0000: ldloca.s 0
  IL_0002: call 0x0A000C13  // ::Create
  IL_0007: stfld 0x040014A9  // <BuildAsync>d__2::<>t__builder
  IL_000C: ldloca.s 0
  IL_000E: ldarg.1
  IL_000F: stfld 0x040014AA  // <BuildAsync>d__2::projectFile
  IL_0014: ldloca.s 0
  IL_0016: ldarg.2
  IL_0017: stfld 0x040014AB  // <BuildAsync>d__2::cancellationToken
  IL_001C: ldloca.s 0
  IL_001E: ldc.i4.m1
  IL_001F: stfld 0x040014A8  // <BuildAsync>d__2::<>1__state
  IL_0024: ldloca.s 0
  IL_0026: ldflda 0x040014A9  // <BuildAsync>d__2::<>t__builder
  IL_002B: ldloca.s 0
  IL_002D: call 0x2B0005C2  // ::Start
  IL_0032: ldloca.s 0
  IL_0034: ldflda 0x040014A9  // <BuildAsync>d__2::<>t__builder
  IL_0039: call 0x0A000C15  // ::get_Task
  IL_003E: ret
.end

.method 0x06001635 RuinaModStudio.Services.PluginProjectService::ResolveManagedFolder
.header 0x3013 3 0x11000016
  IL_0000: ldarg.0
  IL_0001: call 0x0A0000DA  // System.IO.Path::GetFullPath
  IL_0006: stloc.0
  IL_0007: ldloc.0
  IL_0008: call 0x0A0000E0  // System.IO.Path::GetFileName
  IL_000D: ldstr 0x700135E7  // "Managed"
  IL_0012: ldc.i4.5
  IL_0013: callvirt 0x0A000468  // System.String::Equals
  IL_0018: brfalse.s IL_001C
  IL_001A: ldloc.0
  IL_001B: ret
  IL_001C: ldloc.0
  IL_001D: ldstr 0x70020B5F  // "LibraryOfRuina_Data"
  IL_0022: ldstr 0x700135E7  // "Managed"
  IL_0027: call 0x0A000474  // System.IO.Path::Combine
  IL_002C: stloc.1
  IL_002D: ldloc.1
  IL_002E: call 0x0A0000DD  // System.IO.Directory::Exists
  IL_0033: brfalse.s IL_0037
  IL_0035: ldloc.1
  IL_0036: ret
  IL_0037: ldstr 0x70028072  // "未找到游戏 Managed 目录："
  IL_003C: ldloc.1
  IL_003D: call 0x0A0000DE  // System.String::Concat
  IL_0042: newobj 0x0A0000DF  // System.IO.DirectoryNotFoundException::.ctor
  IL_0047: throw
.end

.method 0x06001637 RuinaModStudio.Services.PluginProjectService::.cctor
.header 0x3013 4 0x0
  IL_0000: ldc.i4.s 13
  IL_0002: newarr 0x01000006  // System.String
  IL_0007: dup
  IL_0008: ldc.i4.0
  IL_0009: ldstr 0x70028096  // "Assembly-CSharp.dll"
  IL_000E: stelem.ref
  IL_000F: dup
  IL_0010: ldc.i4.1
  IL_0011: ldstr 0x700280BE  // "System.dll"
  IL_0016: stelem.ref
  IL_0017: dup
  IL_0018: ldc.i4.2
  IL_0019: ldstr 0x700280D4  // "System.Xml.dll"
  IL_001E: stelem.ref
  IL_001F: dup
  IL_0020: ldc.i4.3
  IL_0021: ldstr 0x700280F2  // "Unity.TextMeshPro.dll"
  IL_0026: stelem.ref
  IL_0027: dup
  IL_0028: ldc.i4.4
  IL_0029: ldstr 0x7002811E  // "UnityEngine.AnimationModule.dll"
  IL_002E: stelem.ref
  IL_002F: dup
  IL_0030: ldc.i4.5
  IL_0031: ldstr 0x7002815E  // "UnityEngine.AudioModule.dll"
  IL_0036: stelem.ref
  IL_0037: dup
  IL_0038: ldc.i4.6
  IL_0039: ldstr 0x70028196  // "UnityEngine.CoreModule.dll"
  IL_003E: stelem.ref
  IL_003F: dup
  IL_0040: ldc.i4.7
  IL_0041: ldstr 0x700281CC  // "UnityEngine.ImageConversionModule.dll"
  IL_0046: stelem.ref
  IL_0047: dup
  IL_0048: ldc.i4.8
  IL_0049: ldstr 0x70028218  // "UnityEngine.UI.dll"
  IL_004E: stelem.ref
  IL_004F: dup
  IL_0050: ldc.i4.s 9
  IL_0052: ldstr 0x7002823E  // "UnityEngine.UIModule.dll"
  IL_0057: stelem.ref
  IL_0058: dup
  IL_0059: ldc.i4.s 10
  IL_005B: ldstr 0x70028270  // "UnityEngine.PhysicsModule.dll"
  IL_0060: stelem.ref
  IL_0061: dup
  IL_0062: ldc.i4.s 11
  IL_0064: ldstr 0x700282AC  // "UnityEngine.ParticleSystemModule.dll"
  IL_0069: stelem.ref
  IL_006A: dup
  IL_006B: ldc.i4.s 12
  IL_006D: ldstr 0x700282F6  // "UnityEngine.TextRenderingModule.dll"
  IL_0072: stelem.ref
  IL_0073: stsfld 0x040014A1  // RuinaModStudio.Services.PluginProjectService::CandidateReferences
  IL_0078: ret
.end

.method 0x06001638 <>c::.cctor
.header 0x2 8 0x0
  IL_0000: newobj 0x06001639  // <>c::.ctor
  IL_0005: stsfld 0x040014A3  // <>c::<>9
  IL_000A: ret
.end

.method 0x0600163A <>c::<CreateProject>b__1_2
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: call 0x0A0000E0  // System.IO.Path::GetFileName
  IL_0006: ldstr 0x70028096  // "Assembly-CSharp.dll"
  IL_000B: ldc.i4.5
  IL_000C: callvirt 0x0A000468  // System.String::Equals
  IL_0011: ret
.end

.method 0x0600163C <>c__DisplayClass1_0::<CreateProject>b__0
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x040014A5  // <>c__DisplayClass1_0::managed
  IL_0006: ldarg.1
  IL_0007: call 0x0A00010B  // System.IO.Path::Combine
  IL_000C: ret
.end

.method 0x0600163D <>c__DisplayClass1_0::<CreateProject>b__1
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x040014A6  // <>c__DisplayClass1_0::mod
  IL_0006: ldc.i4.2
  IL_0007: newarr 0x01000006  // System.String
  IL_000C: dup
  IL_000D: ldc.i4.0
  IL_000E: ldstr 0x700060C1  // "Assemblies"
  IL_0013: stelem.ref
  IL_0014: dup
  IL_0015: ldc.i4.1
  IL_0016: ldarg.1
  IL_0017: stelem.ref
  IL_0018: call 0x06000CEC  // RuinaModStudio.Services.ModProjectService::ProjectPath
  IL_001D: ret
.end

.method 0x0600163E <>c__DisplayClass1_0::<CreateProject>b__3
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: call 0x0A000635  // System.Text.Encoding::get_UTF8
  IL_0006: ldarg.0
  IL_0007: ldfld 0x040014A7  // <>c__DisplayClass1_0::xml
  IL_000C: callvirt 0x0A000636  // System.Text.Encoding::GetBytes
  IL_0011: call 0x0A00045C  // ::op_Implicit
  IL_0016: callvirt 0x0A000581  // System.IO.Stream::Write
  IL_001B: ret
.end

.method 0x0600163F <BuildAsync>d__2::MoveNext
.header 0x301b 5 0x11000500
  IL_0000: ldarg.0
  IL_0001: ldfld 0x040014A8  // <BuildAsync>d__2::<>1__state
  IL_0006: stloc.0
  IL_0007: ldloc.0
  IL_0008: ldc.i4.2
  IL_0009: ble.un IL_0227
  IL_000E: ldarg.0
  IL_000F: ldfld 0x040014AA  // <BuildAsync>d__2::projectFile
  IL_0014: call 0x06000CF6  // RuinaModStudio.Services.ModProjectService::RequireWritableDestination
  IL_0019: newobj 0x0A000C16  // System.Diagnostics.ProcessStartInfo::.ctor
  IL_001E: dup
  IL_001F: ldstr 0x7002833E  // "dotnet"
  IL_0024: callvirt 0x0A000C17  // System.Diagnostics.ProcessStartInfo::set_FileName
  IL_0029: dup
  IL_002A: callvirt 0x0A000C18  // System.Diagnostics.ProcessStartInfo::get_ArgumentList
  IL_002F: ldstr 0x7002834C  // "build"
  IL_0034: callvirt 0x0A000454  // ::Add
  IL_0039: dup
  IL_003A: callvirt 0x0A000C18  // System.Diagnostics.ProcessStartInfo::get_ArgumentList
  IL_003F: ldarg.0
  IL_0040: ldfld 0x040014AA  // <BuildAsync>d__2::projectFile
  IL_0045: call 0x0A0000DA  // System.IO.Path::GetFullPath
  IL_004A: callvirt 0x0A000454  // ::Add
  IL_004F: dup
  IL_0050: callvirt 0x0A000C18  // System.Diagnostics.ProcessStartInfo::get_ArgumentList
  IL_0055: ldstr 0x70028358  // "--configuration"
  IL_005A: callvirt 0x0A000454  // ::Add
  IL_005F: dup
  IL_0060: callvirt 0x0A000C18  // System.Diagnostics.ProcessStartInfo::get_ArgumentList
  IL_0065: ldstr 0x70028378  // "Release"
  IL_006A: callvirt 0x0A000454  // ::Add
  IL_006F: dup
  IL_0070: ldarg.0
  IL_0071: ldfld 0x040014AA  // <BuildAsync>d__2::projectFile
  IL_0076: call 0x0A000414  // System.IO.Path::GetDirectoryName
  IL_007B: callvirt 0x0A0002F3  // System.Diagnostics.ProcessStartInfo::set_WorkingDirectory
  IL_0080: dup
  IL_0081: ldc.i4.0
  IL_0082: callvirt 0x0A0002F4  // System.Diagnostics.ProcessStartInfo::set_UseShellExecute
  IL_0087: dup
  IL_0088: ldc.i4.1
  IL_0089: callvirt 0x0A000C19  // System.Diagnostics.ProcessStartInfo::set_RedirectStandardOutput
  IL_008E: dup
  IL_008F: ldc.i4.1
  IL_0090: callvirt 0x0A000C1A  // System.Diagnostics.ProcessStartInfo::set_RedirectStandardError
  IL_0095: dup
  IL_0096: ldc.i4.1
  IL_0097: callvirt 0x0A000C1B  // System.Diagnostics.ProcessStartInfo::set_CreateNoWindow
  IL_009C: stloc.2
  IL_009D: call 0x060018F0  // RuinaModStudio.Services.UserDataFile::get_StudioDirectory
  IL_00A2: ldstr 0x70020B19  // "Cache"
  IL_00A7: ldstr 0x70028388  // "Build"
  IL_00AC: call 0x0A000474  // System.IO.Path::Combine
  IL_00B1: stloc.3
  IL_00B2: ldloc.3
  IL_00B3: call 0x0A0002FB  // System.IO.Directory::CreateDirectory
  IL_00B8: pop
  IL_00B9: newobj 0x0A0002A5  // ::.ctor
  IL_00BE: dup
  IL_00BF: ldstr 0x70028394  // "DOTNET_CLI_HOME"
  IL_00C4: ldstr 0x700283B4  // "Dotnet"
  IL_00C9: callvirt 0x0A000471  // ::set_Item
  IL_00CE: dup
  IL_00CF: ldstr 0x700283C2  // "NUGET_PACKAGES"
  IL_00D4: ldstr 0x700283E0  // "Packages"
  IL_00D9: callvirt 0x0A000471  // ::set_Item
  IL_00DE: dup
  IL_00DF: ldstr 0x700283F2  // "NUGET_HTTP_CACHE_PATH"
  IL_00E4: ldstr 0x7002841E  // "Http"
  IL_00E9: callvirt 0x0A000471  // ::set_Item
  IL_00EE: dup
  IL_00EF: ldstr 0x70028428  // "NUGET_PLUGINS_CACHE_PATH"
  IL_00F4: ldstr 0x7000611F  // "Plugins"
  IL_00F9: callvirt 0x0A000471  // ::set_Item
  IL_00FE: dup
  IL_00FF: ldstr 0x7002845A  // "NUGET_SCRATCH"
  IL_0104: ldstr 0x70028476  // "Scratch"
  IL_0109: callvirt 0x0A000471  // ::set_Item
  IL_010E: dup
  IL_010F: ldstr 0x70028486  // "TMP"
  IL_0114: ldstr 0x70010B03  // "Temp"
  IL_0119: callvirt 0x0A000471  // ::set_Item
  IL_011E: dup
  IL_011F: ldstr 0x7002848E  // "TEMP"
  IL_0124: ldstr 0x70010B03  // "Temp"
  IL_0129: callvirt 0x0A000471  // ::set_Item
  IL_012E: dup
  IL_012F: ldstr 0x70028498  // "TMPDIR"
  IL_0134: ldstr 0x70010B03  // "Temp"
  IL_0139: callvirt 0x0A000471  // ::set_Item
  IL_013E: callvirt 0x0A00037F  // ::GetEnumerator
  IL_0143: stloc.s 5
  IL_0145: br.s IL_0179
  IL_0147: ldloca.s 5
  IL_0149: call 0x0A000380  // ::get_Current
  IL_014E: stloc.s 6
  IL_0150: ldloc.2
  IL_0151: callvirt 0x0A000C1C  // System.Diagnostics.ProcessStartInfo::get_Environment
  IL_0156: ldloca.s 6
  IL_0158: call 0x0A000518  // ::get_Key
  IL_015D: ldloc.3
  IL_015E: ldloca.s 6
  IL_0160: call 0x0A000519  // ::get_Value
  IL_0165: call 0x0A00010B  // System.IO.Path::Combine
  IL_016A: call 0x0A0002FB  // System.IO.Directory::CreateDirectory
  IL_016F: callvirt 0x0A000719  // System.IO.FileSystemInfo::get_FullName
  IL_0174: callvirt 0x0A000C1D  // ::set_Item
  IL_0179: ldloca.s 5
  IL_017B: call 0x0A000384  // ::MoveNext
  IL_0180: brtrue.s IL_0147
  IL_0182: leave.s IL_0196
  IL_0184: ldloc.0
  IL_0185: ldc.i4.0
  IL_0186: bge.s IL_0195
  IL_0188: ldloca.s 5
  IL_018A: constrained. 0x1B0000B6
  IL_0190: callvirt 0x0A00005F  // System.IDisposable::Dispose
  IL_0195: endfinally
  IL_0196: ldloc.2
  IL_0197: callvirt 0x0A000C1C  // System.Diagnostics.ProcessStartInfo::get_Environment
  IL_019C: ldstr 0x700284A6  // "DOTNET_CLI_TELEMETRY_OPTOUT"
  IL_01A1: ldstr 0x70004E52  // "1"
  IL_01A6: callvirt 0x0A000C1D  // ::set_Item
  IL_01AB: ldloc.2
  IL_01AC: callvirt 0x0A000C1C  // System.Diagnostics.ProcessStartInfo::get_Environment
  IL_01B1: ldstr 0x700284DE  // "DOTNET_NOLOGO"
  IL_01B6: ldstr 0x70004E52  // "1"
  IL_01BB: callvirt 0x0A000C1D  // ::set_Item
  IL_01C0: ldloc.2
  IL_01C1: callvirt 0x0A000C18  // System.Diagnostics.ProcessStartInfo::get_ArgumentList
  IL_01C6: ldstr 0x700284FA  // "--disable-build-servers"
  IL_01CB: callvirt 0x0A000454  // ::Add
  IL_01D0: ldloc.2
  IL_01D1: callvirt 0x0A000C18  // System.Diagnostics.ProcessStartInfo::get_ArgumentList
  IL_01D6: ldstr 0x7002852A  // "-p:BaseIntermediateOutputPath="
  IL_01DB: ldloc.3
  IL_01DC: ldstr 0x7001E469  // "obj"
  IL_01E1: ldarg.0
  IL_01E2: ldfld 0x040014AA  // <BuildAsync>d__2::projectFile
  IL_01E7: call 0x0A000414  // System.IO.Path::GetDirectoryName
  IL_01EC: call 0x06000C9E  // RuinaModStudio.Services.ModProjectService::ProjectKey
  IL_01F1: call 0x0A000474  // System.IO.Path::Combine
  IL_01F6: ldstr 0x7000E685  // "/"
  IL_01FB: call 0x0A00016E  // System.String::Concat
  IL_0200: callvirt 0x0A000454  // ::Add
  IL_0205: ldloc.2
  IL_0206: callvirt 0x0A000C18  // System.Diagnostics.ProcessStartInfo::get_ArgumentList
  IL_020B: ldstr 0x70028568  // "-p:NuGetAudit=false"
  IL_0210: callvirt 0x0A000454  // ::Add
  IL_0215: ldarg.0
  IL_0216: newobj 0x0A000C1E  // System.Diagnostics.Process::.ctor
  IL_021B: dup
  IL_021C: ldloc.2
  IL_021D: callvirt 0x0A000C1F  // System.Diagnostics.Process::set_StartInfo
  IL_0222: stfld 0x040014AC  // <BuildAsync>d__2::<process>5__2
  IL_0227: nop
  IL_0228: ldloc.0
  IL_0229: switch IL_027E,IL_0343,IL_03B2
  IL_023A: ldarg.0
  IL_023B: ldfld 0x040014AC  // <BuildAsync>d__2::<process>5__2
  IL_0240: callvirt 0x0A000C20  // System.Diagnostics.Process::Start
  IL_0245: pop
  IL_0246: ldarg.0
  IL_0247: ldarg.0
  IL_0248: ldfld 0x040014AC  // <BuildAsync>d__2::<process>5__2
  IL_024D: callvirt 0x0A000C21  // System.Diagnostics.Process::get_StandardOutput
  IL_0252: ldarg.0
  IL_0253: ldfld 0x040014AB  // <BuildAsync>d__2::cancellationToken
  IL_0258: callvirt 0x0A000C22  // System.IO.TextReader::ReadToEndAsync
  IL_025D: stfld 0x040014AD  // <BuildAsync>d__2::<stdout>5__3
  IL_0262: ldarg.0
  IL_0263: ldarg.0
  IL_0264: ldfld 0x040014AC  // <BuildAsync>d__2::<process>5__2
  IL_0269: callvirt 0x0A000C23  // System.Diagnostics.Process::get_StandardError
  IL_026E: ldarg.0
  IL_026F: ldfld 0x040014AB  // <BuildAsync>d__2::cancellationToken
  IL_0274: callvirt 0x0A000C22  // System.IO.TextReader::ReadToEndAsync
  IL_0279: stfld 0x040014AE  // <BuildAsync>d__2::<stderr>5__4
  IL_027E: nop
  IL_027F: ldloc.0
  IL_0280: brfalse.s IL_02C7
  IL_0282: ldarg.0
  IL_0283: ldfld 0x040014AC  // <BuildAsync>d__2::<process>5__2
  IL_0288: ldarg.0
  IL_0289: ldfld 0x040014AB  // <BuildAsync>d__2::cancellationToken
  IL_028E: callvirt 0x0A000C24  // System.Diagnostics.Process::WaitForExitAsync
  IL_0293: callvirt 0x0A0000D8  // System.Threading.Tasks.Task::GetAwaiter
  IL_0298: stloc.s 7
  IL_029A: ldloca.s 7
  IL_029C: call 0x0A00023C  // System.Runtime.CompilerServices.TaskAwaiter::get_IsCompleted
  IL_02A1: brtrue.s IL_02E4
  IL_02A3: ldarg.0
  IL_02A4: ldc.i4.0
  IL_02A5: dup
  IL_02A6: stloc.0
  IL_02A7: stfld 0x040014A8  // <BuildAsync>d__2::<>1__state
  IL_02AC: ldarg.0
  IL_02AD: ldloc.s 7
  IL_02AF: stfld 0x040014AF  // <BuildAsync>d__2::<>u__1
  IL_02B4: ldarg.0
  IL_02B5: ldflda 0x040014A9  // <BuildAsync>d__2::<>t__builder
  IL_02BA: ldloca.s 7
  IL_02BC: ldarg.0
  IL_02BD: call 0x2B0005C3  // ::AwaitUnsafeOnCompleted
  IL_02C2: leave IL_047F
  IL_02C7: ldarg.0
  IL_02C8: ldfld 0x040014AF  // <BuildAsync>d__2::<>u__1
  IL_02CD: stloc.s 7
  IL_02CF: ldarg.0
  IL_02D0: ldflda 0x040014AF  // <BuildAsync>d__2::<>u__1
  IL_02D5: initobj 0x01000070  // System.Runtime.CompilerServices.TaskAwaiter
  IL_02DB: ldarg.0
  IL_02DC: ldc.i4.m1
  IL_02DD: dup
  IL_02DE: stloc.0
  IL_02DF: stfld 0x040014A8  // <BuildAsync>d__2::<>1__state
  IL_02E4: ldloca.s 7
  IL_02E6: call 0x0A0000D9  // System.Runtime.CompilerServices.TaskAwaiter::GetResult
  IL_02EB: leave.s IL_0309
  IL_02ED: pop
  IL_02EE: ldarg.0
  IL_02EF: ldfld 0x040014AC  // <BuildAsync>d__2::<process>5__2
  IL_02F4: callvirt 0x0A000C26  // System.Diagnostics.Process::get_HasExited
  IL_02F9: brtrue.s IL_0307
  IL_02FB: ldarg.0
  IL_02FC: ldfld 0x040014AC  // <BuildAsync>d__2::<process>5__2
  IL_0301: ldc.i4.1
  IL_0302: callvirt 0x0A000C27  // System.Diagnostics.Process::Kill
  IL_0307: rethrow
  IL_0309: ldarg.0
  IL_030A: ldfld 0x040014AD  // <BuildAsync>d__2::<stdout>5__3
  IL_030F: callvirt 0x0A0004EF  // ::GetAwaiter
  IL_0314: stloc.s 9
  IL_0316: ldloca.s 9
  IL_0318: call 0x0A0004F0  // ::get_IsCompleted
  IL_031D: brtrue.s IL_0360
  IL_031F: ldarg.0
  IL_0320: ldc.i4.1
  IL_0321: dup
  IL_0322: stloc.0
  IL_0323: stfld 0x040014A8  // <BuildAsync>d__2::<>1__state
  IL_0328: ldarg.0
  IL_0329: ldloc.s 9
  IL_032B: stfld 0x040014B2  // <BuildAsync>d__2::<>u__2
  IL_0330: ldarg.0
  IL_0331: ldflda 0x040014A9  // <BuildAsync>d__2::<>t__builder
  IL_0336: ldloca.s 9
  IL_0338: ldarg.0
  IL_0339: call 0x2B0005C4  // ::AwaitUnsafeOnCompleted
  IL_033E: leave IL_047F
  IL_0343: ldarg.0
  IL_0344: ldfld 0x040014B2  // <BuildAsync>d__2::<>u__2
  IL_0349: stloc.s 9
  IL_034B: ldarg.0
  IL_034C: ldflda 0x040014B2  // <BuildAsync>d__2::<>u__2
  IL_0351: initobj 0x1B00010F
  IL_0357: ldarg.0
  IL_0358: ldc.i4.m1
  IL_0359: dup
  IL_035A: stloc.0
  IL_035B: stfld 0x040014A8  // <BuildAsync>d__2::<>1__state
  IL_0360: ldarg.0
  IL_0361: ldloca.s 9
  IL_0363: call 0x0A0004F1  // ::GetResult
  IL_0368: stfld 0x040014B0  // <BuildAsync>d__2::<>7__wrap4
  IL_036D: ldarg.0
  IL_036E: call 0x0A0000CC  // System.Environment::get_NewLine
  IL_0373: stfld 0x040014B1  // <BuildAsync>d__2::<>7__wrap5
  IL_0378: ldarg.0
  IL_0379: ldfld 0x040014AE  // <BuildAsync>d__2::<stderr>5__4
  IL_037E: callvirt 0x0A0004EF  // ::GetAwaiter
  IL_0383: stloc.s 9
  IL_0385: ldloca.s 9
  IL_0387: call 0x0A0004F0  // ::get_IsCompleted
  IL_038C: brtrue.s IL_03CF
  IL_038E: ldarg.0
  IL_038F: ldc.i4.2
  IL_0390: dup
  IL_0391: stloc.0
  IL_0392: stfld 0x040014A8  // <BuildAsync>d__2::<>1__state
  IL_0397: ldarg.0
  IL_0398: ldloc.s 9
  IL_039A: stfld 0x040014B2  // <BuildAsync>d__2::<>u__2
  IL_039F: ldarg.0
  IL_03A0: ldflda 0x040014A9  // <BuildAsync>d__2::<>t__builder
  IL_03A5: ldloca.s 9
  IL_03A7: ldarg.0
  IL_03A8: call 0x2B0005C4  // ::AwaitUnsafeOnCompleted
  IL_03AD: leave IL_047F
  IL_03B2: ldarg.0
  IL_03B3: ldfld 0x040014B2  // <BuildAsync>d__2::<>u__2
  IL_03B8: stloc.s 9
  IL_03BA: ldarg.0
  IL_03BB: ldflda 0x040014B2  // <BuildAsync>d__2::<>u__2
  IL_03C0: initobj 0x1B00010F
  IL_03C6: ldarg.0
  IL_03C7: ldc.i4.m1
  IL_03C8: dup
  IL_03C9: stloc.0
  IL_03CA: stfld 0x040014A8  // <BuildAsync>d__2::<>1__state
  IL_03CF: ldloca.s 9
  IL_03D1: call 0x0A0004F1  // ::GetResult
  IL_03D6: stloc.s 8
  IL_03D8: ldarg.0
  IL_03D9: ldfld 0x040014B0  // <BuildAsync>d__2::<>7__wrap4
  IL_03DE: ldarg.0
  IL_03DF: ldfld 0x040014B1  // <BuildAsync>d__2::<>7__wrap5
  IL_03E4: ldloc.s 8
  IL_03E6: call 0x0A00016E  // System.String::Concat
  IL_03EB: stloc.s 4
  IL_03ED: ldarg.0
  IL_03EE: ldnull
  IL_03EF: stfld 0x040014B0  // <BuildAsync>d__2::<>7__wrap4
  IL_03F4: ldarg.0
  IL_03F5: ldnull
  IL_03F6: stfld 0x040014B1  // <BuildAsync>d__2::<>7__wrap5
  IL_03FB: ldarg.0
  IL_03FC: ldfld 0x040014AC  // <BuildAsync>d__2::<process>5__2
  IL_0401: callvirt 0x0A000C28  // System.Diagnostics.Process::get_ExitCode
  IL_0406: ldloc.s 4
  IL_0408: newobj 0x0A000C29  // ::.ctor
  IL_040D: stloc.1
  IL_040E: leave.s IL_0456
  IL_0410: ldloc.0
  IL_0411: ldc.i4.0
  IL_0412: bge.s IL_0427
  IL_0414: ldarg.0
  IL_0415: ldfld 0x040014AC  // <BuildAsync>d__2::<process>5__2
  IL_041A: brfalse.s IL_0427
  IL_041C: ldarg.0
  IL_041D: ldfld 0x040014AC  // <BuildAsync>d__2::<process>5__2
  IL_0422: callvirt 0x0A00005F  // System.IDisposable::Dispose
  IL_0427: endfinally
  IL_0428: stloc.s 10
  IL_042A: ldarg.0
  IL_042B: ldc.i4.s -2
  IL_042D: stfld 0x040014A8  // <BuildAsync>d__2::<>1__state
  IL_0432: ldarg.0
  IL_0433: ldnull
  IL_0434: stfld 0x040014AC  // <BuildAsync>d__2::<process>5__2
  IL_0439: ldarg.0
  IL_043A: ldnull
  IL_043B: stfld 0x040014AD  // <BuildAsync>d__2::<stdout>5__3
  IL_0440: ldarg.0
  IL_0441: ldnull
  IL_0442: stfld 0x040014AE  // <BuildAsync>d__2::<stderr>5__4
  IL_0447: ldarg.0
  IL_0448: ldflda 0x040014A9  // <BuildAsync>d__2::<>t__builder
  IL_044D: ldloc.s 10
  IL_044F: call 0x0A000C2A  // ::SetException
  IL_0454: leave.s IL_047F
  IL_0456: ldarg.0
  IL_0457: ldc.i4.s -2
  IL_0459: stfld 0x040014A8  // <BuildAsync>d__2::<>1__state
  IL_045E: ldarg.0
  IL_045F: ldnull
  IL_0460: stfld 0x040014AC  // <BuildAsync>d__2::<process>5__2
  IL_0465: ldarg.0
  IL_0466: ldnull
  IL_0467: stfld 0x040014AD  // <BuildAsync>d__2::<stdout>5__3
  IL_046C: ldarg.0
  IL_046D: ldnull
  IL_046E: stfld 0x040014AE  // <BuildAsync>d__2::<stderr>5__4
  IL_0473: ldarg.0
  IL_0474: ldflda 0x040014A9  // <BuildAsync>d__2::<>t__builder
  IL_0479: ldloc.1
  IL_047A: call 0x0A000C2B  // ::SetResult
  IL_047F: ret
.eh.fat 2 325 63 388 18 0
.eh.fat 0 639 110 749 28 16777591
.eh.fat 2 552 488 1040 24 0
.eh.fat 0 7 1057 1064 46 16777305
.end

.method 0x06001640 <BuildAsync>d__2::SetStateMachine
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldflda 0x040014A9  // <BuildAsync>d__2::<>t__builder
  IL_0006: ldarg.1
  IL_0007: call 0x0A000C2C  // ::SetStateMachine
  IL_000C: ret
.end
