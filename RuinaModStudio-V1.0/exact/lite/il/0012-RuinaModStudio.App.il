
.method 0x0600008D RuinaModStudio.App::get_CurrentSettings
.header 0x2 8 0x0
  IL_0000: ldsfld 0x04000019  // RuinaModStudio.App::<CurrentSettings>k__BackingField
  IL_0005: ret
.end

.method 0x0600008E RuinaModStudio.App::set_CurrentSettings
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: stsfld 0x04000019  // RuinaModStudio.App::<CurrentSettings>k__BackingField
  IL_0006: ret
.end

.method 0x0600008F RuinaModStudio.App::get_SettingsStore
.header 0x2 8 0x0
  IL_0000: ldsfld 0x0400001A  // RuinaModStudio.App::<SettingsStore>k__BackingField
  IL_0005: ret
.end

.method 0x06000090 RuinaModStudio.App::Initialize
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x06000098  // RuinaModStudio.App::!XamlIlPopulateTrampoline
  IL_0006: ret
.end

.method 0x06000091 RuinaModStudio.App::ApplyUserSettings
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: call 0x0600008E  // RuinaModStudio.App::set_CurrentSettings
  IL_0006: ldarg.0
  IL_0007: ldarg.1
  IL_0008: call 0x06000092  // RuinaModStudio.App::Theme
  IL_000D: call 0x0A000060  // Avalonia.Application::set_RequestedThemeVariant
  IL_0012: ldarg.0
  IL_0013: call 0x0A000061  // Avalonia.Application::get_Resources
  IL_0018: ldarg.1
  IL_0019: call 0x06000093  // RuinaModStudio.App::SetThemeResources
  IL_001E: ret
.end

.method 0x06000092 RuinaModStudio.App::Theme
.header 0x3013 2 0x1100000b
  IL_0000: ldarg.0
  IL_0001: callvirt 0x06001AB5  // RuinaModStudio.Models.UserSettings::get_Theme
  IL_0006: stloc.1
  IL_0007: ldloc.1
  IL_0008: ldstr 0x70000246  // "Light"
  IL_000D: call 0x0A000062  // System.String::op_Equality
  IL_0012: brtrue.s IL_0023
  IL_0014: ldloc.1
  IL_0015: ldstr 0x70000252  // "Dark"
  IL_001A: call 0x0A000062  // System.String::op_Equality
  IL_001F: brtrue.s IL_002B
  IL_0021: br.s IL_0033
  IL_0023: call 0x0A000063  // Avalonia.Styling.ThemeVariant::get_Light
  IL_0028: stloc.0
  IL_0029: br.s IL_0039
  IL_002B: call 0x0A000064  // Avalonia.Styling.ThemeVariant::get_Dark
  IL_0030: stloc.0
  IL_0031: br.s IL_0039
  IL_0033: call 0x0A000065  // Avalonia.Styling.ThemeVariant::get_Default
  IL_0038: stloc.0
  IL_0039: ldloc.0
  IL_003A: ret
.end

.method 0x06000093 RuinaModStudio.App::SetThemeResources
.header 0x3013 4 0x1100000c
  IL_0000: ldarg.1
  IL_0001: callvirt 0x06001AB7  // RuinaModStudio.Models.UserSettings::get_Accent
  IL_0006: stloc.2
  IL_0007: ldloc.2
  IL_0008: ldstr 0x7000025C  // "Blue"
  IL_000D: call 0x0A000062  // System.String::op_Equality
  IL_0012: brtrue.s IL_003D
  IL_0014: ldloc.2
  IL_0015: ldstr 0x70000266  // "Purple"
  IL_001A: call 0x0A000062  // System.String::op_Equality
  IL_001F: brtrue.s IL_0045
  IL_0021: ldloc.2
  IL_0022: ldstr 0x70000274  // "Green"
  IL_0027: call 0x0A000062  // System.String::op_Equality
  IL_002C: brtrue.s IL_004D
  IL_002E: ldloc.2
  IL_002F: ldstr 0x70000280  // "Rose"
  IL_0034: call 0x0A000062  // System.String::op_Equality
  IL_0039: brtrue.s IL_0055
  IL_003B: br.s IL_005D
  IL_003D: ldstr 0x7000028A  // "#4C8DDB"
  IL_0042: stloc.1
  IL_0043: br.s IL_0063
  IL_0045: ldstr 0x7000029A  // "#9270D8"
  IL_004A: stloc.1
  IL_004B: br.s IL_0063
  IL_004D: ldstr 0x700002AA  // "#3D9B72"
  IL_0052: stloc.1
  IL_0053: br.s IL_0063
  IL_0055: ldstr 0x700002BA  // "#D36B87"
  IL_005A: stloc.1
  IL_005B: br.s IL_0063
  IL_005D: ldstr 0x700002CA  // "#D7A64B"
  IL_0062: stloc.1
  IL_0063: ldloc.1
  IL_0064: stloc.0
  IL_0065: ldarg.0
  IL_0066: ldstr 0x700002DA  // "AccentBrush"
  IL_006B: ldloc.0
  IL_006C: call 0x0A000066  // Avalonia.Media.Color::Parse
  IL_0071: ldc.r8 0x1.0000000000000p+0
  IL_007A: newobj 0x0A000067  // Avalonia.Media.SolidColorBrush::.ctor
  IL_007F: callvirt 0x0A000068  // ::set_Item
  IL_0084: ldarg.0
  IL_0085: stloc.3
  IL_0086: ldstr 0x700002F2  // "AccentForegroundBrush"
  IL_008B: stloc.s 4
  IL_008D: ldarg.1
  IL_008E: callvirt 0x06001AB7  // RuinaModStudio.Models.UserSettings::get_Accent
  IL_0093: stloc.2
  IL_0094: ldloc.2
  IL_0095: ldstr 0x7000025C  // "Blue"
  IL_009A: call 0x0A000062  // System.String::op_Equality
  IL_009F: brtrue.s IL_00C8
  IL_00A1: ldloc.2
  IL_00A2: ldstr 0x70000266  // "Purple"
  IL_00A7: call 0x0A000062  // System.String::op_Equality
  IL_00AC: brtrue.s IL_00C8
  IL_00AE: ldloc.2
  IL_00AF: ldstr 0x70000274  // "Green"
  IL_00B4: call 0x0A000062  // System.String::op_Equality
  IL_00B9: brtrue.s IL_00C8
  IL_00BB: ldloc.2
  IL_00BC: ldstr 0x70000280  // "Rose"
  IL_00C1: call 0x0A000062  // System.String::op_Equality
  IL_00C6: brfalse.s IL_00CD
  IL_00C8: ldc.i4.1
  IL_00C9: stloc.s 5
  IL_00CB: br.s IL_00D0
  IL_00CD: ldc.i4.0
  IL_00CE: stloc.s 5
  IL_00D0: ldloc.3
  IL_00D1: ldloc.s 4
  IL_00D3: ldloc.s 5
  IL_00D5: brtrue.s IL_00DE
  IL_00D7: ldstr 0x7000031E  // "#17191F"
  IL_00DC: br.s IL_00E3
  IL_00DE: ldstr 0x7000032E  // "#FFFFFF"
  IL_00E3: call 0x0A000066  // Avalonia.Media.Color::Parse
  IL_00E8: ldc.r8 0x1.0000000000000p+0
  IL_00F1: newobj 0x0A000067  // Avalonia.Media.SolidColorBrush::.ctor
  IL_00F6: callvirt 0x0A000068  // ::set_Item
  IL_00FB: ldarg.0
  IL_00FC: stloc.3
  IL_00FD: ldstr 0x7000033E  // "UiBaseFontSize"
  IL_0102: stloc.s 4
  IL_0104: ldarg.1
  IL_0105: callvirt 0x06001ABB  // RuinaModStudio.Models.UserSettings::get_UiFontSize
  IL_010A: stloc.2
  IL_010B: ldloc.2
  IL_010C: ldstr 0x7000035C  // "Small"
  IL_0111: call 0x0A000062  // System.String::op_Equality
  IL_0116: brtrue.s IL_0127
  IL_0118: ldloc.2
  IL_0119: ldstr 0x70000368  // "Large"
  IL_011E: call 0x0A000062  // System.String::op_Equality
  IL_0123: brtrue.s IL_0134
  IL_0125: br.s IL_0141
  IL_0127: ldc.r8 0x1.8000000000000p+3
  IL_0130: stloc.s 6
  IL_0132: br.s IL_014C
  IL_0134: ldc.r8 0x1.e000000000000p+3
  IL_013D: stloc.s 6
  IL_013F: br.s IL_014C
  IL_0141: ldc.r8 0x1.a000000000000p+3
  IL_014A: stloc.s 6
  IL_014C: ldloc.3
  IL_014D: ldloc.s 4
  IL_014F: ldloc.s 6
  IL_0151: box 0x01000023  // System.Double
  IL_0156: callvirt 0x0A000068  // ::set_Item
  IL_015B: ldarg.0
  IL_015C: stloc.3
  IL_015D: ldstr 0x70000374  // "ControlMinHeight"
  IL_0162: stloc.s 4
  IL_0164: ldarg.1
  IL_0165: callvirt 0x06001AB9  // RuinaModStudio.Models.UserSettings::get_Density
  IL_016A: stloc.2
  IL_016B: ldloc.2
  IL_016C: ldstr 0x70000396  // "Compact"
  IL_0171: call 0x0A000062  // System.String::op_Equality
  IL_0176: brtrue.s IL_0187
  IL_0178: ldloc.2
  IL_0179: ldstr 0x700003A6  // "Comfortable"
  IL_017E: call 0x0A000062  // System.String::op_Equality
  IL_0183: brtrue.s IL_0194
  IL_0185: br.s IL_01A1
  IL_0187: ldc.r8 0x1.e000000000000p+4
  IL_0190: stloc.s 6
  IL_0192: br.s IL_01AC
  IL_0194: ldc.r8 0x1.3000000000000p+5
  IL_019D: stloc.s 6
  IL_019F: br.s IL_01AC
  IL_01A1: ldc.r8 0x1.7000000000000p+5
  IL_01AA: stloc.s 6
  IL_01AC: ldloc.3
  IL_01AD: ldloc.s 4
  IL_01AF: ldloc.s 6
  IL_01B1: box 0x01000023  // System.Double
  IL_01B6: callvirt 0x0A000068  // ::set_Item
  IL_01BB: ldarg.0
  IL_01BC: stloc.3
  IL_01BD: ldstr 0x700003BE  // "ControlPadding"
  IL_01C2: stloc.s 4
  IL_01C4: ldarg.1
  IL_01C5: callvirt 0x06001AB9  // RuinaModStudio.Models.UserSettings::get_Density
  IL_01CA: stloc.2
  IL_01CB: ldloc.2
  IL_01CC: ldstr 0x70000396  // "Compact"
  IL_01D1: call 0x0A000062  // System.String::op_Equality
  IL_01D6: brtrue.s IL_01E7
  IL_01D8: ldloc.2
  IL_01D9: ldstr 0x700003A6  // "Comfortable"
  IL_01DE: call 0x0A000062  // System.String::op_Equality
  IL_01E3: brtrue.s IL_0202
  IL_01E5: br.s IL_021D
  IL_01E7: ldc.r8 0x1.4000000000000p+3
  IL_01F0: ldc.r8 0x1.8000000000000p+2
  IL_01F9: newobj 0x0A000069  // Avalonia.Thickness::.ctor
  IL_01FE: stloc.s 7
  IL_0200: br.s IL_0236
  IL_0202: ldc.r8 0x1.c000000000000p+3
  IL_020B: ldc.r8 0x1.2000000000000p+3
  IL_0214: newobj 0x0A000069  // Avalonia.Thickness::.ctor
  IL_0219: stloc.s 7
  IL_021B: br.s IL_0236
  IL_021D: ldc.r8 0x1.2000000000000p+4
  IL_0226: ldc.r8 0x1.8000000000000p+3
  IL_022F: newobj 0x0A000069  // Avalonia.Thickness::.ctor
  IL_0234: stloc.s 7
  IL_0236: ldloc.3
  IL_0237: ldloc.s 4
  IL_0239: ldloc.s 7
  IL_023B: box 0x0100001F  // Avalonia.Thickness
  IL_0240: callvirt 0x0A000068  // ::set_Item
  IL_0245: ret
.end

.method 0x06000094 RuinaModStudio.App::OnFrameworkInitializationCompleted
.header 0x301b 3 0x1100000d
  IL_0000: call 0x060000C0  // RuinaModStudio.Program::get_SafeMode
  IL_0005: brtrue.s IL_0013
  IL_0007: call 0x0600008F  // RuinaModStudio.App::get_SettingsStore
  IL_000C: callvirt 0x060018F8  // RuinaModStudio.Services.UserSettingsService::Load
  IL_0011: br.s IL_0018
  IL_0013: newobj 0x06001AE9  // RuinaModStudio.Models.UserSettings::.ctor
  IL_0018: stloc.0
  IL_0019: ldarg.0
  IL_001A: ldloc.0
  IL_001B: call 0x06000091  // RuinaModStudio.App::ApplyUserSettings
  IL_0020: leave.s IL_0030
  IL_0022: pop
  IL_0023: ldarg.0
  IL_0024: newobj 0x06001AE9  // RuinaModStudio.Models.UserSettings::.ctor
  IL_0029: call 0x06000091  // RuinaModStudio.App::ApplyUserSettings
  IL_002E: leave.s IL_0030
  IL_0030: ldarg.0
  IL_0031: call 0x0A00006A  // Avalonia.Application::get_ApplicationLifetime
  IL_0036: isinst 0x01000024  // Avalonia.Controls.ApplicationLifetimes.IClassicDesktopStyleApplicationLifetime
  IL_003B: stloc.1
  IL_003C: ldloc.1
  IL_003D: brfalse.s IL_007A
  IL_003F: newobj 0x06000099  // <>c__DisplayClass11_0::.ctor
  IL_0044: stloc.2
  IL_0045: ldloc.2
  IL_0046: newobj 0x060001A6  // RuinaModStudio.Views.MainWindow::.ctor
  IL_004B: stfld 0x0400001C  // <>c__DisplayClass11_0::window
  IL_0050: ldloc.1
  IL_0051: ldloc.2
  IL_0052: ldfld 0x0400001C  // <>c__DisplayClass11_0::window
  IL_0057: callvirt 0x0A00006B  // Avalonia.Controls.ApplicationLifetimes.IClassicDesktopStyleApplicationLifetime::set_MainWindow
  IL_005C: call 0x060000C0  // RuinaModStudio.Program::get_SafeMode
  IL_0061: brfalse.s IL_007A
  IL_0063: ldloc.2
  IL_0064: ldfld 0x0400001C  // <>c__DisplayClass11_0::window
  IL_0069: ldloc.2
  IL_006A: ldftn 0x0600009A  // <>c__DisplayClass11_0::<OnFrameworkInitializationCompleted>b__0
  IL_0070: newobj 0x0A00006C  // System.EventHandler::.ctor
  IL_0075: callvirt 0x0A00006D  // Avalonia.Controls.TopLevel::add_Opened
  IL_007A: ldarg.0
  IL_007B: call 0x0A00006E  // Avalonia.Application::OnFrameworkInitializationCompleted
  IL_0080: ret
.eh.small 0 25 9 34 14 16777217
.end

.method 0x06000095 RuinaModStudio.App::.ctor
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x0A00006F  // Avalonia.Application::.ctor
  IL_0006: ret
.end

.method 0x06000096 RuinaModStudio.App::.cctor
.header 0x2 8 0x0
  IL_0000: newobj 0x06001AE9  // RuinaModStudio.Models.UserSettings::.ctor
  IL_0005: stsfld 0x04000019  // RuinaModStudio.App::<CurrentSettings>k__BackingField
  IL_000A: newobj 0x060018F6  // RuinaModStudio.Services.UserSettingsService::.ctor
  IL_000F: stsfld 0x0400001A  // RuinaModStudio.App::<SettingsStore>k__BackingField
  IL_0014: ret
.end

.method 0x06000097 RuinaModStudio.App::!XamlIlPopulate
.header 0x3013 14 0x1100000e
  IL_0000: ldarg.0
  IL_0001: ldc.i4.1
  IL_0002: newarr 0x01000001  // System.Object
  IL_0007: dup
  IL_0008: ldc.i4.0
  IL_0009: ldsfld 0x04001717  // NamespaceInfo:/App.axaml::Singleton
  IL_000E: castclass 0x01000001  // System.Object
  IL_0013: stelem.ref
  IL_0014: ldstr 0x700003DC  // "avares://RuinaModStudio/App.axaml"
  IL_0019: newobj 0x0A000070  // ::.ctor
  IL_001E: stloc.0
  IL_001F: ldloc.0
  IL_0020: ldarg.1
  IL_0021: stfld 0x0A000071  // ::RootObject
  IL_0026: ldloc.0
  IL_0027: ldarg.1
  IL_0028: stfld 0x0A000072  // ::IntermediateRoot
  IL_002D: ldarg.1
  IL_002E: dup
  IL_002F: stloc.1
  IL_0030: ldloc.0
  IL_0031: ldloc.1
  IL_0032: callvirt 0x0A000073  // ::PushParent
  IL_0037: ldloc.1
  IL_0038: dup
  IL_0039: call 0x0A000065  // Avalonia.Styling.ThemeVariant::get_Default
  IL_003E: callvirt 0x0A000060  // Avalonia.Application::set_RequestedThemeVariant
  IL_0043: dup
  IL_0044: newobj 0x0A000074  // Avalonia.Controls.ResourceDictionary::.ctor
  IL_0049: dup
  IL_004A: dup
  IL_004B: isinst 0x01000029  // Avalonia.Controls.ResourceDictionary
  IL_0050: stloc.2
  IL_0051: ldloc.2
  IL_0052: brfalse IL_0065
  IL_0057: ldloc.2
  IL_0058: dup
  IL_0059: callvirt 0x0A000075  // Avalonia.Controls.ResourceDictionary::get_Count
  IL_005E: ldc.i4.2
  IL_005F: add
  IL_0060: callvirt 0x0A000076  // Avalonia.Controls.ResourceDictionary::EnsureCapacity
  IL_0065: dup
  IL_0066: dup
  IL_0067: callvirt 0x0A000077  // Avalonia.Controls.ResourceDictionary::get_ThemeDictionaries
  IL_006C: call 0x0A000063  // Avalonia.Styling.ThemeVariant::get_Light
  IL_0071: newobj 0x0A000074  // Avalonia.Controls.ResourceDictionary::.ctor
  IL_0076: dup
  IL_0077: dup
  IL_0078: isinst 0x01000029  // Avalonia.Controls.ResourceDictionary
  IL_007D: stloc.2
  IL_007E: ldloc.2
  IL_007F: brfalse IL_0093
  IL_0084: ldloc.2
  IL_0085: dup
  IL_0086: callvirt 0x0A000075  // Avalonia.Controls.ResourceDictionary::get_Count
  IL_008B: ldc.i4.s 17
  IL_008D: add
  IL_008E: callvirt 0x0A000076  // Avalonia.Controls.ResourceDictionary::EnsureCapacity
  IL_0093: dup
  IL_0094: call 0x0A000063  // Avalonia.Styling.ThemeVariant::get_Light
  IL_0099: callvirt 0x0A000078  // Avalonia.Controls.IThemeVariantProvider::set_Key
  IL_009E: dup
  IL_009F: ldstr 0x70000420  // "AppBackgroundBrush"
  IL_00A4: ldftn 0x0600009B  // _::Build_1
  IL_00AA: ldloc.0
  IL_00AB: call 0x2B000001  // Avalonia.Markup.Xaml.XamlIl.Runtime.XamlIlRuntimeHelpers::DeferredTransformationFactoryV3
  IL_00B0: callvirt 0x0A00007A  // Avalonia.Controls.ResourceDictionary::AddDeferred
  IL_00B5: dup
  IL_00B6: ldstr 0x70000446  // "SidebarBrush"
  IL_00BB: ldftn 0x0600009D  // _::Build_2
  IL_00C1: ldloc.0
  IL_00C2: call 0x2B000001  // Avalonia.Markup.Xaml.XamlIl.Runtime.XamlIlRuntimeHelpers::DeferredTransformationFactoryV3
  IL_00C7: callvirt 0x0A00007A  // Avalonia.Controls.ResourceDictionary::AddDeferred
  IL_00CC: dup
  IL_00CD: ldstr 0x70000460  // "TopbarBrush"
  IL_00D2: ldftn 0x0600009E  // _::Build_3
  IL_00D8: ldloc.0
  IL_00D9: call 0x2B000001  // Avalonia.Markup.Xaml.XamlIl.Runtime.XamlIlRuntimeHelpers::DeferredTransformationFactoryV3
  IL_00DE: callvirt 0x0A00007A  // Avalonia.Controls.ResourceDictionary::AddDeferred
  IL_00E3: dup
  IL_00E4: ldstr 0x70000478  // "PanelBrush"
  IL_00E9: ldftn 0x0600009F  // _::Build_4
  IL_00EF: ldloc.0
  IL_00F0: call 0x2B000001  // Avalonia.Markup.Xaml.XamlIl.Runtime.XamlIlRuntimeHelpers::DeferredTransformationFactoryV3
  IL_00F5: callvirt 0x0A00007A  // Avalonia.Controls.ResourceDictionary::AddDeferred
  IL_00FA: dup
  IL_00FB: ldstr 0x7000048E  // "PanelSecondaryBrush"
  IL_0100: ldftn 0x060000A0  // _::Build_5
  IL_0106: ldloc.0
  IL_0107: call 0x2B000001  // Avalonia.Markup.Xaml.XamlIl.Runtime.XamlIlRuntimeHelpers::DeferredTransformationFactoryV3
  IL_010C: callvirt 0x0A00007A  // Avalonia.Controls.ResourceDictionary::AddDeferred
  IL_0111: dup
  IL_0112: ldstr 0x700004B6  // "PanelBorderBrush"
  IL_0117: ldftn 0x060000A1  // _::Build_6
  IL_011D: ldloc.0
  IL_011E: call 0x2B000001  // Avalonia.Markup.Xaml.XamlIl.Runtime.XamlIlRuntimeHelpers::DeferredTransformationFactoryV3
  IL_0123: callvirt 0x0A00007A  // Avalonia.Controls.ResourceDictionary::AddDeferred
  IL_0128: dup
  IL_0129: ldstr 0x700004D8  // "TextPrimaryBrush"
  IL_012E: ldftn 0x060000A2  // _::Build_7
  IL_0134: ldloc.0
  IL_0135: call 0x2B000001  // Avalonia.Markup.Xaml.XamlIl.Runtime.XamlIlRuntimeHelpers::DeferredTransformationFactoryV3
  IL_013A: callvirt 0x0A00007A  // Avalonia.Controls.ResourceDictionary::AddDeferred
  IL_013F: dup
  IL_0140: ldstr 0x700004FA  // "TextSecondaryBrush"
  IL_0145: ldftn 0x060000A3  // _::Build_8
  IL_014B: ldloc.0
  IL_014C: call 0x2B000001  // Avalonia.Markup.Xaml.XamlIl.Runtime.XamlIlRuntimeHelpers::DeferredTransformationFactoryV3
  IL_0151: callvirt 0x0A00007A  // Avalonia.Controls.ResourceDictionary::AddDeferred
  IL_0156: dup
  IL_0157: ldstr 0x70000520  // "TextTertiaryBrush"
  IL_015C: ldftn 0x060000A4  // _::Build_9
  IL_0162: ldloc.0
  IL_0163: call 0x2B000001  // Avalonia.Markup.Xaml.XamlIl.Runtime.XamlIlRuntimeHelpers::DeferredTransformationFactoryV3
  IL_0168: callvirt 0x0A00007A  // Avalonia.Controls.ResourceDictionary::AddDeferred
  IL_016D: dup
  IL_016E: ldstr 0x70000544  // "NavHoverBrush"
  IL_0173: ldftn 0x060000A5  // _::Build_10
  IL_0179: ldloc.0
  IL_017A: call 0x2B000001  // Avalonia.Markup.Xaml.XamlIl.Runtime.XamlIlRuntimeHelpers::DeferredTransformationFactoryV3
  IL_017F: callvirt 0x0A00007A  // Avalonia.Controls.ResourceDictionary::AddDeferred
  IL_0184: dup
  IL_0185: ldstr 0x70000560  // "NavSelectedBrush"
  IL_018A: ldftn 0x060000A6  // _::Build_11
  IL_0190: ldloc.0
  IL_0191: call 0x2B000001  // Avalonia.Markup.Xaml.XamlIl.Runtime.XamlIlRuntimeHelpers::DeferredTransformationFactoryV3
  IL_0196: callvirt 0x0A00007A  // Avalonia.Controls.ResourceDictionary::AddDeferred
  IL_019B: dup
  IL_019C: ldstr 0x70000582  // "HeroBrush"
  IL_01A1: ldftn 0x060000A7  // _::Build_12
  IL_01A7: ldloc.0
  IL_01A8: call 0x2B000001  // Avalonia.Markup.Xaml.XamlIl.Runtime.XamlIlRuntimeHelpers::DeferredTransformationFactoryV3
  IL_01AD: callvirt 0x0A00007A  // Avalonia.Controls.ResourceDictionary::AddDeferred
  IL_01B2: dup
  IL_01B3: ldstr 0x70000596  // "HeroAccentBrush"
  IL_01B8: ldftn 0x060000A8  // _::Build_13
  IL_01BE: ldloc.0
  IL_01BF: call 0x2B000001  // Avalonia.Markup.Xaml.XamlIl.Runtime.XamlIlRuntimeHelpers::DeferredTransformationFactoryV3
  IL_01C4: callvirt 0x0A00007A  // Avalonia.Controls.ResourceDictionary::AddDeferred
  IL_01C9: dup
  IL_01CA: ldstr 0x700005B6  // "BadgeBrush"
  IL_01CF: ldftn 0x060000A9  // _::Build_14
  IL_01D5: ldloc.0
  IL_01D6: call 0x2B000001  // Avalonia.Markup.Xaml.XamlIl.Runtime.XamlIlRuntimeHelpers::DeferredTransformationFactoryV3
  IL_01DB: callvirt 0x0A00007A  // Avalonia.Controls.ResourceDictionary::AddDeferred
  IL_01E0: dup
  IL_01E1: ldstr 0x700005CC  // "SuccessBrush"
  IL_01E6: ldftn 0x060000AA  // _::Build_15
  IL_01EC: ldloc.0
  IL_01ED: call 0x2B000001  // Avalonia.Markup.Xaml.XamlIl.Runtime.XamlIlRuntimeHelpers::DeferredTransformationFactoryV3
  IL_01F2: callvirt 0x0A00007A  // Avalonia.Controls.ResourceDictionary::AddDeferred
  IL_01F7: dup
  IL_01F8: ldstr 0x700005E6  // "SuccessTextBrush"
  IL_01FD: ldftn 0x060000AB  // _::Build_16
  IL_0203: ldloc.0
  IL_0204: call 0x2B000001  // Avalonia.Markup.Xaml.XamlIl.Runtime.XamlIlRuntimeHelpers::DeferredTransformationFactoryV3
  IL_0209: callvirt 0x0A00007A  // Avalonia.Controls.ResourceDictionary::AddDeferred
  IL_020E: ldstr 0x70000608  // "SectionTextBrush"
  IL_0213: ldftn 0x060000AC  // _::Build_17
  IL_0219: ldloc.0
  IL_021A: call 0x2B000001  // Avalonia.Markup.Xaml.XamlIl.Runtime.XamlIlRuntimeHelpers::DeferredTransformationFactoryV3
  IL_021F: callvirt 0x0A00007A  // Avalonia.Controls.ResourceDictionary::AddDeferred
  IL_0224: callvirt 0x0A00007B  // ::Add
  IL_0229: callvirt 0x0A000077  // Avalonia.Controls.ResourceDictionary::get_ThemeDictionaries
  IL_022E: call 0x0A000064  // Avalonia.Styling.ThemeVariant::get_Dark
  IL_0233: newobj 0x0A000074  // Avalonia.Controls.ResourceDictionary::.ctor
  IL_0238: dup
  IL_0239: dup
  IL_023A: isinst 0x01000029  // Avalonia.Controls.ResourceDictionary
  IL_023F: stloc.2
  IL_0240: ldloc.2
  IL_0241: brfalse IL_0255
  IL_0246: ldloc.2
  IL_0247: dup
  IL_0248: callvirt 0x0A000075  // Avalonia.Controls.ResourceDictionary::get_Count
  IL_024D: ldc.i4.s 17
  IL_024F: add
  IL_0250: callvirt 0x0A000076  // Avalonia.Controls.ResourceDictionary::EnsureCapacity
  IL_0255: dup
  IL_0256: call 0x0A000064  // Avalonia.Styling.ThemeVariant::get_Dark
  IL_025B: callvirt 0x0A000078  // Avalonia.Controls.IThemeVariantProvider::set_Key
  IL_0260: dup
  IL_0261: ldstr 0x70000420  // "AppBackgroundBrush"
  IL_0266: ldftn 0x060000AD  // _::Build_18
  IL_026C: ldloc.0
  IL_026D: call 0x2B000001  // Avalonia.Markup.Xaml.XamlIl.Runtime.XamlIlRuntimeHelpers::DeferredTransformationFactoryV3
  IL_0272: callvirt 0x0A00007A  // Avalonia.Controls.ResourceDictionary::AddDeferred
  IL_0277: dup
  IL_0278: ldstr 0x70000446  // "SidebarBrush"
  IL_027D: ldftn 0x060000AE  // _::Build_19
  IL_0283: ldloc.0
  IL_0284: call 0x2B000001  // Avalonia.Markup.Xaml.XamlIl.Runtime.XamlIlRuntimeHelpers::DeferredTransformationFactoryV3
  IL_0289: callvirt 0x0A00007A  // Avalonia.Controls.ResourceDictionary::AddDeferred
  IL_028E: dup
  IL_028F: ldstr 0x70000460  // "TopbarBrush"
  IL_0294: ldftn 0x060000AF  // _::Build_20
  IL_029A: ldloc.0
  IL_029B: call 0x2B000001  // Avalonia.Markup.Xaml.XamlIl.Runtime.XamlIlRuntimeHelpers::DeferredTransformationFactoryV3
  IL_02A0: callvirt 0x0A00007A  // Avalonia.Controls.ResourceDictionary::AddDeferred
  IL_02A5: dup
  IL_02A6: ldstr 0x70000478  // "PanelBrush"
  IL_02AB: ldftn 0x060000B0  // _::Build_21
  IL_02B1: ldloc.0
  IL_02B2: call 0x2B000001  // Avalonia.Markup.Xaml.XamlIl.Runtime.XamlIlRuntimeHelpers::DeferredTransformationFactoryV3
  IL_02B7: callvirt 0x0A00007A  // Avalonia.Controls.ResourceDictionary::AddDeferred
  IL_02BC: dup
  IL_02BD: ldstr 0x7000048E  // "PanelSecondaryBrush"
  IL_02C2: ldftn 0x060000B1  // _::Build_22
  IL_02C8: ldloc.0
  IL_02C9: call 0x2B000001  // Avalonia.Markup.Xaml.XamlIl.Runtime.XamlIlRuntimeHelpers::DeferredTransformationFactoryV3
  IL_02CE: callvirt 0x0A00007A  // Avalonia.Controls.ResourceDictionary::AddDeferred
  IL_02D3: dup
  IL_02D4: ldstr 0x700004B6  // "PanelBorderBrush"
  IL_02D9: ldftn 0x060000B2  // _::Build_23
  IL_02DF: ldloc.0
  IL_02E0: call 0x2B000001  // Avalonia.Markup.Xaml.XamlIl.Runtime.XamlIlRuntimeHelpers::DeferredTransformationFactoryV3
  IL_02E5: callvirt 0x0A00007A  // Avalonia.Controls.ResourceDictionary::AddDeferred
  IL_02EA: dup
  IL_02EB: ldstr 0x700004D8  // "TextPrimaryBrush"
  IL_02F0: ldftn 0x060000B3  // _::Build_24
  IL_02F6: ldloc.0
  IL_02F7: call 0x2B000001  // Avalonia.Markup.Xaml.XamlIl.Runtime.XamlIlRuntimeHelpers::DeferredTransformationFactoryV3
  IL_02FC: callvirt 0x0A00007A  // Avalonia.Controls.ResourceDictionary::AddDeferred
  IL_0301: dup
  IL_0302: ldstr 0x700004FA  // "TextSecondaryBrush"
  IL_0307: ldftn 0x060000B4  // _::Build_25
  IL_030D: ldloc.0
  IL_030E: call 0x2B000001  // Avalonia.Markup.Xaml.XamlIl.Runtime.XamlIlRuntimeHelpers::DeferredTransformationFactoryV3
  IL_0313: callvirt 0x0A00007A  // Avalonia.Controls.ResourceDictionary::AddDeferred
  IL_0318: dup
  IL_0319: ldstr 0x70000520  // "TextTertiaryBrush"
  IL_031E: ldftn 0x060000B5  // _::Build_26
  IL_0324: ldloc.0
  IL_0325: call 0x2B000001  // Avalonia.Markup.Xaml.XamlIl.Runtime.XamlIlRuntimeHelpers::DeferredTransformationFactoryV3
  IL_032A: callvirt 0x0A00007A  // Avalonia.Controls.ResourceDictionary::AddDeferred
  IL_032F: dup
  IL_0330: ldstr 0x70000544  // "NavHoverBrush"
  IL_0335: ldftn 0x060000B6  // _::Build_27
  IL_033B: ldloc.0
  IL_033C: call 0x2B000001  // Avalonia.Markup.Xaml.XamlIl.Runtime.XamlIlRuntimeHelpers::DeferredTransformationFactoryV3
  IL_0341: callvirt 0x0A00007A  // Avalonia.Controls.ResourceDictionary::AddDeferred
  IL_0346: dup
  IL_0347: ldstr 0x70000560  // "NavSelectedBrush"
  IL_034C: ldftn 0x060000B7  // _::Build_28
  IL_0352: ldloc.0
  IL_0353: call 0x2B000001  // Avalonia.Markup.Xaml.XamlIl.Runtime.XamlIlRuntimeHelpers::DeferredTransformationFactoryV3
  IL_0358: callvirt 0x0A00007A  // Avalonia.Controls.ResourceDictionary::AddDeferred
  IL_035D: dup
  IL_035E: ldstr 0x70000582  // "HeroBrush"
  IL_0363: ldftn 0x060000B8  // _::Build_29
  IL_0369: ldloc.0
  IL_036A: call 0x2B000001  // Avalonia.Markup.Xaml.XamlIl.Runtime.XamlIlRuntimeHelpers::DeferredTransformationFactoryV3
  IL_036F: callvirt 0x0A00007A  // Avalonia.Controls.ResourceDictionary::AddDeferred
  IL_0374: dup
  IL_0375: ldstr 0x70000596  // "HeroAccentBrush"
  IL_037A: ldftn 0x060000B9  // _::Build_30
  IL_0380: ldloc.0
  IL_0381: call 0x2B000001  // Avalonia.Markup.Xaml.XamlIl.Runtime.XamlIlRuntimeHelpers::DeferredTransformationFactoryV3
  IL_0386: callvirt 0x0A00007A  // Avalonia.Controls.ResourceDictionary::AddDeferred
  IL_038B: dup
  IL_038C: ldstr 0x700005B6  // "BadgeBrush"
  IL_0391: ldftn 0x060000BA  // _::Build_31
  IL_0397: ldloc.0
  IL_0398: call 0x2B000001  // Avalonia.Markup.Xaml.XamlIl.Runtime.XamlIlRuntimeHelpers::DeferredTransformationFactoryV3
  IL_039D: callvirt 0x0A00007A  // Avalonia.Controls.ResourceDictionary::AddDeferred
  IL_03A2: dup
  IL_03A3: ldstr 0x700005CC  // "SuccessBrush"
  IL_03A8: ldftn 0x060000BB  // _::Build_32
  IL_03AE: ldloc.0
  IL_03AF: call 0x2B000001  // Avalonia.Markup.Xaml.XamlIl.Runtime.XamlIlRuntimeHelpers::DeferredTransformationFactoryV3
  IL_03B4: callvirt 0x0A00007A  // Avalonia.Controls.ResourceDictionary::AddDeferred
  IL_03B9: dup
  IL_03BA: ldstr 0x700005E6  // "SuccessTextBrush"
  IL_03BF: ldftn 0x060000BC  // _::Build_33
  IL_03C5: ldloc.0
  IL_03C6: call 0x2B000001  // Avalonia.Markup.Xaml.XamlIl.Runtime.XamlIlRuntimeHelpers::DeferredTransformationFactoryV3
  IL_03CB: callvirt 0x0A00007A  // Avalonia.Controls.ResourceDictionary::AddDeferred
  IL_03D0: ldstr 0x70000608  // "SectionTextBrush"
  IL_03D5: ldftn 0x060000BD  // _::Build_34
  IL_03DB: ldloc.0
  IL_03DC: call 0x2B000001  // Avalonia.Markup.Xaml.XamlIl.Runtime.XamlIlRuntimeHelpers::DeferredTransformationFactoryV3
  IL_03E1: callvirt 0x0A00007A  // Avalonia.Controls.ResourceDictionary::AddDeferred
  IL_03E6: callvirt 0x0A00007B  // ::Add
  IL_03EB: dup
  IL_03EC: ldstr 0x700002DA  // "AccentBrush"
  IL_03F1: ldftn 0x060000BE  // _::Build_35
  IL_03F7: ldloc.0
  IL_03F8: call 0x2B000001  // Avalonia.Markup.Xaml.XamlIl.Runtime.XamlIlRuntimeHelpers::DeferredTransformationFactoryV3
  IL_03FD: callvirt 0x0A00007A  // Avalonia.Controls.ResourceDictionary::AddDeferred
  IL_0402: ldstr 0x700002F2  // "AccentForegroundBrush"
  IL_0407: ldftn 0x060000BF  // _::Build_36
  IL_040D: ldloc.0
  IL_040E: call 0x2B000001  // Avalonia.Markup.Xaml.XamlIl.Runtime.XamlIlRuntimeHelpers::DeferredTransformationFactoryV3
  IL_0413: callvirt 0x0A00007A  // Avalonia.Controls.ResourceDictionary::AddDeferred
  IL_0418: callvirt 0x0A00007C  // Avalonia.Application::set_Resources
  IL_041D: dup
  IL_041E: callvirt 0x0A00007D  // Avalonia.Application::get_Styles
  IL_0423: ldloc.0
  IL_0424: newobj 0x0A00007E  // Avalonia.Themes.Fluent.FluentTheme::.ctor
  IL_0429: dup
  IL_042A: pop
  IL_042B: callvirt 0x0A00007F  // Avalonia.Styling.Styles::Add
  IL_0430: dup
  IL_0431: callvirt 0x0A00007D  // Avalonia.Application::get_Styles
  IL_0436: ldloc.0
  IL_0437: call 0x0A000080  // Avalonia.Markup.Xaml.XamlIl.Runtime.XamlIlRuntimeHelpers::CreateRootServiceProviderV3
  IL_043C: call 0x0A000081  // CompiledAvaloniaXaml.!AvaloniaResources::Build:/Themes/Fluent/AvaloniaEdit.xaml
  IL_0441: callvirt 0x0A00007F  // Avalonia.Styling.Styles::Add
  IL_0446: dup
  IL_0447: callvirt 0x0A00007D  // Avalonia.Application::get_Styles
  IL_044C: newobj 0x0A000082  // Avalonia.Styling.Style::.ctor
  IL_0451: dup
  IL_0452: stloc.3
  IL_0453: ldloc.0
  IL_0454: ldloc.3
  IL_0455: callvirt 0x0A000073  // ::PushParent
  IL_045A: ldloc.3
  IL_045B: dup
  IL_045C: ldnull
  IL_045D: ldtoken 0x01000035  // Avalonia.Controls.Button
  IL_0462: call 0x0A000083  // System.Type::GetTypeFromHandle
  IL_0467: call 0x0A000084  // Avalonia.Styling.Selectors::OfType
  IL_046C: callvirt 0x0A000085  // Avalonia.Styling.Style::set_Selector
  IL_0471: dup
  IL_0472: newobj 0x0A000086  // Avalonia.Styling.Setter::.ctor
  IL_0477: dup
  IL_0478: stloc.s 4
  IL_047A: ldloc.0
  IL_047B: ldloc.s 4
  IL_047D: callvirt 0x0A000073  // ::PushParent
  IL_0482: ldloc.s 4
  IL_0484: dup
  IL_0485: ldsfld 0x0A000087  // Avalonia.Layout.Layoutable::MinHeightProperty
  IL_048A: callvirt 0x0A000088  // Avalonia.Styling.Setter::set_Property
  IL_048F: ldstr 0x70000374  // "ControlMinHeight"
  IL_0494: newobj 0x0A000089  // Avalonia.Markup.Xaml.MarkupExtensions.DynamicResourceExtension::.ctor
  IL_0499: dup
  IL_049A: pop
  IL_049B: ldloc.0
  IL_049C: ldloc.0
  IL_049D: call 0x06001B28  // CompiledAvaloniaXaml.XamlIlHelpers::_____
  IL_04A2: stfld 0x0A00008A  // ::ProvideTargetProperty
  IL_04A7: callvirt 0x0A00008B  // Avalonia.Markup.Xaml.MarkupExtensions.DynamicResourceExtension::ProvideValue
  IL_04AC: ldloc.0
  IL_04AD: ldnull
  IL_04AE: stfld 0x0A00008A  // ::ProvideTargetProperty
  IL_04B3: callvirt 0x0A00008C  // Avalonia.Styling.Setter::set_Value
  IL_04B8: ldloc.0
  IL_04B9: callvirt 0x0A00008D  // ::PopParent
  IL_04BE: callvirt 0x0A00008E  // Avalonia.Styling.StyleBase::Add
  IL_04C3: dup
  IL_04C4: newobj 0x0A000086  // Avalonia.Styling.Setter::.ctor
  IL_04C9: dup
  IL_04CA: dup
  IL_04CB: ldsfld 0x0A00008F  // Avalonia.Controls.Primitives.TemplatedControl::PaddingProperty
  IL_04D0: callvirt 0x0A000088  // Avalonia.Styling.Setter::set_Property
  IL_04D5: ldc.r8 0x1.6000000000000p+3
  IL_04DE: ldc.r8 0x1.8000000000000p+2
  IL_04E7: ldc.r8 0x1.6000000000000p+3
  IL_04F0: ldc.r8 0x1.8000000000000p+2
  IL_04F9: newobj 0x0A000090  // Avalonia.Thickness::.ctor
  IL_04FE: box 0x0100001F  // Avalonia.Thickness
  IL_0503: callvirt 0x0A00008C  // Avalonia.Styling.Setter::set_Value
  IL_0508: callvirt 0x0A00008E  // Avalonia.Styling.StyleBase::Add
  IL_050D: dup
  IL_050E: newobj 0x0A000086  // Avalonia.Styling.Setter::.ctor
  IL_0513: dup
  IL_0514: stloc.s 4
  IL_0516: ldloc.0
  IL_0517: ldloc.s 4
  IL_0519: callvirt 0x0A000073  // ::PushParent
  IL_051E: ldloc.s 4
  IL_0520: dup
  IL_0521: ldsfld 0x0A000091  // Avalonia.Controls.Primitives.TemplatedControl::BackgroundProperty
  IL_0526: callvirt 0x0A000088  // Avalonia.Styling.Setter::set_Property
  IL_052B: ldstr 0x7000048E  // "PanelSecondaryBrush"
  IL_0530: newobj 0x0A000089  // Avalonia.Markup.Xaml.MarkupExtensions.DynamicResourceExtension::.ctor
  IL_0535: dup
  IL_0536: pop
  IL_0537: ldloc.0
  IL_0538: ldloc.0
  IL_0539: call 0x06001B28  // CompiledAvaloniaXaml.XamlIlHelpers::_____
  IL_053E: stfld 0x0A00008A  // ::ProvideTargetProperty
  IL_0543: callvirt 0x0A00008B  // Avalonia.Markup.Xaml.MarkupExtensions.DynamicResourceExtension::ProvideValue
  IL_0548: ldloc.0
  IL_0549: ldnull
  IL_054A: stfld 0x0A00008A  // ::ProvideTargetProperty
  IL_054F: callvirt 0x0A00008C  // Avalonia.Styling.Setter::set_Value
  IL_0554: ldloc.0
  IL_0555: callvirt 0x0A00008D  // ::PopParent
  IL_055A: callvirt 0x0A00008E  // Avalonia.Styling.StyleBase::Add
  IL_055F: dup
  IL_0560: newobj 0x0A000086  // Avalonia.Styling.Setter::.ctor
  IL_0565: dup
  IL_0566: stloc.s 4
  IL_0568: ldloc.0
  IL_0569: ldloc.s 4
  IL_056B: callvirt 0x0A000073  // ::PushParent
  IL_0570: ldloc.s 4
  IL_0572: dup
  IL_0573: ldsfld 0x0A000092  // Avalonia.Controls.Primitives.TemplatedControl::ForegroundProperty
  IL_0578: callvirt 0x0A000088  // Avalonia.Styling.Setter::set_Property
  IL_057D: ldstr 0x700004D8  // "TextPrimaryBrush"
  IL_0582: newobj 0x0A000089  // Avalonia.Markup.Xaml.MarkupExtensions.DynamicResourceExtension::.ctor
  IL_0587: dup
  IL_0588: pop
  IL_0589: ldloc.0
  IL_058A: ldloc.0
  IL_058B: call 0x06001B28  // CompiledAvaloniaXaml.XamlIlHelpers::_____
  IL_0590: stfld 0x0A00008A  // ::ProvideTargetProperty
  IL_0595: callvirt 0x0A00008B  // Avalonia.Markup.Xaml.MarkupExtensions.DynamicResourceExtension::ProvideValue
  IL_059A: ldloc.0
  IL_059B: ldnull
  IL_059C: stfld 0x0A00008A  // ::ProvideTargetProperty
  IL_05A1: callvirt 0x0A00008C  // Avalonia.Styling.Setter::set_Value
  IL_05A6: ldloc.0
  IL_05A7: callvirt 0x0A00008D  // ::PopParent
  IL_05AC: callvirt 0x0A00008E  // Avalonia.Styling.StyleBase::Add
  IL_05B1: dup
  IL_05B2: newobj 0x0A000086  // Avalonia.Styling.Setter::.ctor
  IL_05B7: dup
  IL_05B8: stloc.s 4
  IL_05BA: ldloc.0
  IL_05BB: ldloc.s 4
  IL_05BD: callvirt 0x0A000073  // ::PushParent
  IL_05C2: ldloc.s 4
  IL_05C4: dup
  IL_05C5: ldsfld 0x0A000093  // Avalonia.Controls.Primitives.TemplatedControl::BorderBrushProperty
  IL_05CA: callvirt 0x0A000088  // Avalonia.Styling.Setter::set_Property
  IL_05CF: ldstr 0x700004B6  // "PanelBorderBrush"
  IL_05D4: newobj 0x0A000089  // Avalonia.Markup.Xaml.MarkupExtensions.DynamicResourceExtension::.ctor
  IL_05D9: dup
  IL_05DA: pop
  IL_05DB: ldloc.0
  IL_05DC: ldloc.0
  IL_05DD: call 0x06001B28  // CompiledAvaloniaXaml.XamlIlHelpers::_____
  IL_05E2: stfld 0x0A00008A  // ::ProvideTargetProperty
  IL_05E7: callvirt 0x0A00008B  // Avalonia.Markup.Xaml.MarkupExtensions.DynamicResourceExtension::ProvideValue
  IL_05EC: ldloc.0
  IL_05ED: ldnull
  IL_05EE: stfld 0x0A00008A  // ::ProvideTargetProperty
  IL_05F3: callvirt 0x0A00008C  // Avalonia.Styling.Setter::set_Value
  IL_05F8: ldloc.0
  IL_05F9: callvirt 0x0A00008D  // ::PopParent
  IL_05FE: callvirt 0x0A00008E  // Avalonia.Styling.StyleBase::Add
  IL_0603: newobj 0x0A000086  // Avalonia.Styling.Setter::.ctor
  IL_0608: dup
  IL_0609: dup
  IL_060A: ldsfld 0x0A000094  // Avalonia.Controls.Primitives.TemplatedControl::CornerRadiusProperty
  IL_060F: callvirt 0x0A000088  // Avalonia.Styling.Setter::set_Property
  IL_0614: ldc.r8 0x1.0000000000000p+3
  IL_061D: ldc.r8 0x1.0000000000000p+3
  IL_0626: ldc.r8 0x1.0000000000000p+3
  IL_062F: ldc.r8 0x1.0000000000000p+3
  IL_0638: newobj 0x0A000095  // Avalonia.CornerRadius::.ctor
  IL_063D: box 0x01000043  // Avalonia.CornerRadius
  IL_0642: callvirt 0x0A00008C  // Avalonia.Styling.Setter::set_Value
  IL_0647: callvirt 0x0A00008E  // Avalonia.Styling.StyleBase::Add
  IL_064C: ldloc.0
  IL_064D: callvirt 0x0A00008D  // ::PopParent
  IL_0652: callvirt 0x0A00007F  // Avalonia.Styling.Styles::Add
  IL_0657: dup
  IL_0658: callvirt 0x0A00007D  // Avalonia.Application::get_Styles
  IL_065D: newobj 0x0A000082  // Avalonia.Styling.Style::.ctor
  IL_0662: dup
  IL_0663: stloc.3
  IL_0664: ldloc.0
  IL_0665: ldloc.3
  IL_0666: callvirt 0x0A000073  // ::PushParent
  IL_066B: ldloc.3
  IL_066C: dup
  IL_066D: ldnull
  IL_066E: ldtoken 0x01000035  // Avalonia.Controls.Button
  IL_0673: call 0x0A000083  // System.Type::GetTypeFromHandle
  IL_0678: call 0x0A000084  // Avalonia.Styling.Selectors::OfType
  IL_067D: ldstr 0x7000062A  // ":disabled"
  IL_0682: call 0x0A000096  // Avalonia.Styling.Selectors::Class
  IL_0687: call 0x0A000097  // Avalonia.Styling.Selectors::Template
  IL_068C: ldtoken 0x01000044  // Avalonia.Controls.Presenters.ContentPresenter
  IL_0691: call 0x0A000083  // System.Type::GetTypeFromHandle
  IL_0696: call 0x0A000084  // Avalonia.Styling.Selectors::OfType
  IL_069B: callvirt 0x0A000085  // Avalonia.Styling.Style::set_Selector
  IL_06A0: dup
  IL_06A1: newobj 0x0A000086  // Avalonia.Styling.Setter::.ctor
  IL_06A6: dup
  IL_06A7: stloc.s 4
  IL_06A9: ldloc.0
  IL_06AA: ldloc.s 4
  IL_06AC: callvirt 0x0A000073  // ::PushParent
  IL_06B1: ldloc.s 4
  IL_06B3: dup
  IL_06B4: ldsfld 0x0A000098  // Avalonia.Controls.Presenters.ContentPresenter::BackgroundProperty
  IL_06B9: callvirt 0x0A000088  // Avalonia.Styling.Setter::set_Property
  IL_06BE: ldstr 0x70000420  // "AppBackgroundBrush"
  IL_06C3: newobj 0x0A000089  // Avalonia.Markup.Xaml.MarkupExtensions.DynamicResourceExtension::.ctor
  IL_06C8: dup
  IL_06C9: pop
  IL_06CA: ldloc.0
  IL_06CB: ldloc.0
  IL_06CC: call 0x06001B28  // CompiledAvaloniaXaml.XamlIlHelpers::_____
  IL_06D1: stfld 0x0A00008A  // ::ProvideTargetProperty
  IL_06D6: callvirt 0x0A00008B  // Avalonia.Markup.Xaml.MarkupExtensions.DynamicResourceExtension::ProvideValue
  IL_06DB: ldloc.0
  IL_06DC: ldnull
  IL_06DD: stfld 0x0A00008A  // ::ProvideTargetProperty
  IL_06E2: callvirt 0x0A00008C  // Avalonia.Styling.Setter::set_Value
  IL_06E7: ldloc.0
  IL_06E8: callvirt 0x0A00008D  // ::PopParent
  IL_06ED: callvirt 0x0A00008E  // Avalonia.Styling.StyleBase::Add
  IL_06F2: dup
  IL_06F3: newobj 0x0A000086  // Avalonia.Styling.Setter::.ctor
  IL_06F8: dup
  IL_06F9: stloc.s 4
  IL_06FB: ldloc.0
  IL_06FC: ldloc.s 4
  IL_06FE: callvirt 0x0A000073  // ::PushParent
  IL_0703: ldloc.s 4
  IL_0705: dup
  IL_0706: ldsfld 0x0A000099  // Avalonia.Controls.Presenters.ContentPresenter::BorderBrushProperty
  IL_070B: callvirt 0x0A000088  // Avalonia.Styling.Setter::set_Property
  IL_0710: ldstr 0x700004B6  // "PanelBorderBrush"
  IL_0715: newobj 0x0A000089  // Avalonia.Markup.Xaml.MarkupExtensions.DynamicResourceExtension::.ctor
  IL_071A: dup
  IL_071B: pop
  IL_071C: ldloc.0
  IL_071D: ldloc.0
  IL_071E: call 0x06001B28  // CompiledAvaloniaXaml.XamlIlHelpers::_____
  IL_0723: stfld 0x0A00008A  // ::ProvideTargetProperty
  IL_0728: callvirt 0x0A00008B  // Avalonia.Markup.Xaml.MarkupExtensions.DynamicResourceExtension::ProvideValue
  IL_072D: ldloc.0
  IL_072E: ldnull
  IL_072F: stfld 0x0A00008A  // ::ProvideTargetProperty
  IL_0734: callvirt 0x0A00008C  // Avalonia.Styling.Setter::set_Value
  IL_0739: ldloc.0
  IL_073A: callvirt 0x0A00008D  // ::PopParent
  IL_073F: callvirt 0x0A00008E  // Avalonia.Styling.StyleBase::Add
  IL_0744: newobj 0x0A000086  // Avalonia.Styling.Setter::.ctor
  IL_0749: dup
  IL_074A: stloc.s 4
  IL_074C: ldloc.0
  IL_074D: ldloc.s 4
  IL_074F: callvirt 0x0A000073  // ::PushParent
  IL_0754: ldloc.s 4
  IL_0756: dup
  IL_0757: ldsfld 0x0A00009A  // Avalonia.Controls.Presenters.ContentPresenter::ForegroundProperty
  IL_075C: callvirt 0x0A000088  // Avalonia.Styling.Setter::set_Property
  IL_0761: ldstr 0x70000520  // "TextTertiaryBrush"
  IL_0766: newobj 0x0A000089  // Avalonia.Markup.Xaml.MarkupExtensions.DynamicResourceExtension::.ctor
  IL_076B: dup
  IL_076C: pop
  IL_076D: ldloc.0
  IL_076E: ldloc.0
  IL_076F: call 0x06001B28  // CompiledAvaloniaXaml.XamlIlHelpers::_____
  IL_0774: stfld 0x0A00008A  // ::ProvideTargetProperty
  IL_0779: callvirt 0x0A00008B  // Avalonia.Markup.Xaml.MarkupExtensions.DynamicResourceExtension::ProvideValue
  IL_077E: ldloc.0
  IL_077F: ldnull
  IL_0780: stfld 0x0A00008A  // ::ProvideTargetProperty
  IL_0785: callvirt 0x0A00008C  // Avalonia.Styling.Setter::set_Value
  IL_078A: ldloc.0
  IL_078B: callvirt 0x0A00008D  // ::PopParent
  IL_0790: callvirt 0x0A00008E  // Avalonia.Styling.StyleBase::Add
  IL_0795: ldloc.0
  IL_0796: callvirt 0x0A00008D  // ::PopParent
  IL_079B: callvirt 0x0A00007F  // Avalonia.Styling.Styles::Add
  IL_07A0: dup
  IL_07A1: callvirt 0x0A00007D  // Avalonia.Application::get_Styles
  IL_07A6: newobj 0x0A000082  // Avalonia.Styling.Style::.ctor
  IL_07AB: dup
  IL_07AC: stloc.3
  IL_07AD: ldloc.0
  IL_07AE: ldloc.3
  IL_07AF: callvirt 0x0A000073  // ::PushParent
  IL_07B4: ldloc.3
  IL_07B5: dup
  IL_07B6: ldnull
  IL_07B7: ldtoken 0x01000035  // Avalonia.Controls.Button
  IL_07BC: call 0x0A000083  // System.Type::GetTypeFromHandle
  IL_07C1: call 0x0A000084  // Avalonia.Styling.Selectors::OfType
  IL_07C6: ldstr 0x7000063E  // "onDark"
  IL_07CB: call 0x0A000096  // Avalonia.Styling.Selectors::Class
  IL_07D0: callvirt 0x0A000085  // Avalonia.Styling.Style::set_Selector
  IL_07D5: dup
  IL_07D6: newobj 0x0A000086  // Avalonia.Styling.Setter::.ctor
  IL_07DB: dup
  IL_07DC: dup
  IL_07DD: ldsfld 0x0A000092  // Avalonia.Controls.Primitives.TemplatedControl::ForegroundProperty
  IL_07E2: callvirt 0x0A000088  // Avalonia.Styling.Setter::set_Property
  IL_07E7: ldc.i4 -920070
  IL_07EC: newobj 0x0A00009B  // Avalonia.Media.Immutable.ImmutableSolidColorBrush::.ctor
  IL_07F1: callvirt 0x0A00008C  // Avalonia.Styling.Setter::set_Value
  IL_07F6: callvirt 0x0A00008E  // Avalonia.Styling.StyleBase::Add
  IL_07FB: dup
  IL_07FC: newobj 0x0A000086  // Avalonia.Styling.Setter::.ctor
  IL_0801: dup
  IL_0802: dup
  IL_0803: ldsfld 0x0A000091  // Avalonia.Controls.Primitives.TemplatedControl::BackgroundProperty
  IL_0808: callvirt 0x0A000088  // Avalonia.Styling.Setter::set_Property
  IL_080D: ldc.i4 -13290963
  IL_0812: newobj 0x0A00009B  // Avalonia.Media.Immutable.ImmutableSolidColorBrush::.ctor
  IL_0817: callvirt 0x0A00008C  // Avalonia.Styling.Setter::set_Value
  IL_081C: callvirt 0x0A00008E  // Avalonia.Styling.StyleBase::Add
  IL_0821: dup
  IL_0822: newobj 0x0A000086  // Avalonia.Styling.Setter::.ctor
  IL_0827: dup
  IL_0828: dup
  IL_0829: ldsfld 0x0A000093  // Avalonia.Controls.Primitives.TemplatedControl::BorderBrushProperty
  IL_082E: callvirt 0x0A000088  // Avalonia.Styling.Setter::set_Property
  IL_0833: ldc.i4 -10199988
  IL_0838: newobj 0x0A00009B  // Avalonia.Media.Immutable.ImmutableSolidColorBrush::.ctor
  IL_083D: callvirt 0x0A00008C  // Avalonia.Styling.Setter::set_Value
  IL_0842: callvirt 0x0A00008E  // Avalonia.Styling.StyleBase::Add
  IL_0847: dup
  IL_0848: newobj 0x0A000086  // Avalonia.Styling.Setter::.ctor
  IL_084D: dup
  IL_084E: dup
  IL_084F: ldsfld 0x0A000094  // Avalonia.Controls.Primitives.TemplatedControl::CornerRadiusProperty
  IL_0854: callvirt 0x0A000088  // Avalonia.Styling.Setter::set_Property
  IL_0859: ldc.r8 0x1.0000000000000p+3
  IL_0862: ldc.r8 0x1.0000000000000p+3
  IL_086B: ldc.r8 0x1.0000000000000p+3
  IL_0874: ldc.r8 0x1.0000000000000p+3
  IL_087D: newobj 0x0A000095  // Avalonia.CornerRadius::.ctor
  IL_0882: box 0x01000043  // Avalonia.CornerRadius
  IL_0887: callvirt 0x0A00008C  // Avalonia.Styling.Setter::set_Value
  IL_088C: callvirt 0x0A00008E  // Avalonia.Styling.StyleBase::Add
  IL_0891: newobj 0x0A000086  // Avalonia.Styling.Setter::.ctor
  IL_0896: dup
  IL_0897: stloc.s 4
  IL_0899: ldloc.0
  IL_089A: ldloc.s 4
  IL_089C: callvirt 0x0A000073  // ::PushParent
  IL_08A1: ldloc.s 4
  IL_08A3: dup
  IL_08A4: ldsfld 0x0A00008F  // Avalonia.Controls.Primitives.TemplatedControl::PaddingProperty
  IL_08A9: callvirt 0x0A000088  // Avalonia.Styling.Setter::set_Property
  IL_08AE: ldstr 0x700003BE  // "ControlPadding"
  IL_08B3: newobj 0x0A000089  // Avalonia.Markup.Xaml.MarkupExtensions.DynamicResourceExtension::.ctor
  IL_08B8: dup
  IL_08B9: pop
  IL_08BA: ldloc.0
  IL_08BB: ldloc.0
  IL_08BC: call 0x06001B28  // CompiledAvaloniaXaml.XamlIlHelpers::_____
  IL_08C1: stfld 0x0A00008A  // ::ProvideTargetProperty
  IL_08C6: callvirt 0x0A00008B  // Avalonia.Markup.Xaml.MarkupExtensions.DynamicResourceExtension::ProvideValue
  IL_08CB: ldloc.0
  IL_08CC: ldnull
  IL_08CD: stfld 0x0A00008A  // ::ProvideTargetProperty
  IL_08D2: callvirt 0x0A00008C  // Avalonia.Styling.Setter::set_Value
  IL_08D7: ldloc.0
  IL_08D8: callvirt 0x0A00008D  // ::PopParent
  IL_08DD: callvirt 0x0A00008E  // Avalonia.Styling.StyleBase::Add
  IL_08E2: ldloc.0
  IL_08E3: callvirt 0x0A00008D  // ::PopParent
  IL_08E8: callvirt 0x0A00007F  // Avalonia.Styling.Styles::Add
  IL_08ED: dup
  IL_08EE: callvirt 0x0A00007D  // Avalonia.Application::get_Styles
  IL_08F3: newobj 0x0A000082  // Avalonia.Styling.Style::.ctor
  IL_08F8: dup
  IL_08F9: dup
  IL_08FA: ldnull
  IL_08FB: ldtoken 0x01000035  // Avalonia.Controls.Button
  IL_0900: call 0x0A000083  // System.Type::GetTypeFromHandle
  IL_0905: call 0x0A000084  // Avalonia.Styling.Selectors::OfType
  IL_090A: ldstr 0x7000063E  // "onDark"
  IL_090F: call 0x0A000096  // Avalonia.Styling.Selectors::Class
  IL_0914: ldstr 0x7000064C  // ":pointerover"
  IL_0919: call 0x0A000096  // Avalonia.Styling.Selectors::Class
  IL_091E: call 0x0A000097  // Avalonia.Styling.Selectors::Template
  IL_0923: ldtoken 0x01000044  // Avalonia.Controls.Presenters.ContentPresenter
  IL_0928: call 0x0A000083  // System.Type::GetTypeFromHandle
  IL_092D: call 0x0A000084  // Avalonia.Styling.Selectors::OfType
  IL_0932: callvirt 0x0A000085  // Avalonia.Styling.Style::set_Selector
  IL_0937: dup
  IL_0938: newobj 0x0A000086  // Avalonia.Styling.Setter::.ctor
  IL_093D: dup
  IL_093E: dup
  IL_093F: ldsfld 0x0A000098  // Avalonia.Controls.Presenters.ContentPresenter::BackgroundProperty
  IL_0944: callvirt 0x0A000088  // Avalonia.Styling.Setter::set_Property
  IL_0949: ldc.i4 -11713222
  IL_094E: newobj 0x0A00009B  // Avalonia.Media.Immutable.ImmutableSolidColorBrush::.ctor
  IL_0953: callvirt 0x0A00008C  // Avalonia.Styling.Setter::set_Value
  IL_0958: callvirt 0x0A00008E  // Avalonia.Styling.StyleBase::Add
  IL_095D: newobj 0x0A000086  // Avalonia.Styling.Setter::.ctor
  IL_0962: dup
  IL_0963: dup
  IL_0964: ldsfld 0x0A00009A  // Avalonia.Controls.Presenters.ContentPresenter::ForegroundProperty
  IL_0969: callvirt 0x0A000088  // Avalonia.Styling.Setter::set_Property
  IL_096E: ldc.i4.m1
  IL_096F: newobj 0x0A00009B  // Avalonia.Media.Immutable.ImmutableSolidColorBrush::.ctor
  IL_0974: callvirt 0x0A00008C  // Avalonia.Styling.Setter::set_Value
  IL_0979: callvirt 0x0A00008E  // Avalonia.Styling.StyleBase::Add
  IL_097E: callvirt 0x0A00007F  // Avalonia.Styling.Styles::Add
  IL_0983: dup
  IL_0984: callvirt 0x0A00007D  // Avalonia.Application::get_Styles
  IL_0989: newobj 0x0A000082  // Avalonia.Styling.Style::.ctor
  IL_098E: dup
  IL_098F: stloc.3
  IL_0990: ldloc.0
  IL_0991: ldloc.3
  IL_0992: callvirt 0x0A000073  // ::PushParent
  IL_0997: ldloc.3
  IL_0998: dup
  IL_0999: ldnull
  IL_099A: ldtoken 0x01000035  // Avalonia.Controls.Button
  IL_099F: call 0x0A000083  // System.Type::GetTypeFromHandle
  IL_09A4: call 0x0A000084  // Avalonia.Styling.Selectors::OfType
  IL_09A9: ldstr 0x70000666  // "metric"
  IL_09AE: call 0x0A000096  // Avalonia.Styling.Selectors::Class
  IL_09B3: callvirt 0x0A000085  // Avalonia.Styling.Style::set_Selector
  IL_09B8: dup
  IL_09B9: newobj 0x0A000086  // Avalonia.Styling.Setter::.ctor
  IL_09BE: dup
  IL_09BF: dup
  IL_09C0: ldsfld 0x0A00009C  // Avalonia.Layout.Layoutable::HorizontalAlignmentProperty
  IL_09C5: callvirt 0x0A000088  // Avalonia.Styling.Setter::set_Property
  IL_09CA: ldc.i4.0
  IL_09CB: box 0x01000046  // Avalonia.Layout.HorizontalAlignment
  IL_09D0: callvirt 0x0A00008C  // Avalonia.Styling.Setter::set_Value
  IL_09D5: callvirt 0x0A00008E  // Avalonia.Styling.StyleBase::Add
  IL_09DA: dup
  IL_09DB: newobj 0x0A000086  // Avalonia.Styling.Setter::.ctor
  IL_09E0: dup
  IL_09E1: dup
  IL_09E2: ldsfld 0x0A00009D  // Avalonia.Controls.ContentControl::HorizontalContentAlignmentProperty
  IL_09E7: callvirt 0x0A000088  // Avalonia.Styling.Setter::set_Property
  IL_09EC: ldc.i4.0
  IL_09ED: box 0x01000046  // Avalonia.Layout.HorizontalAlignment
  IL_09F2: callvirt 0x0A00008C  // Avalonia.Styling.Setter::set_Value
  IL_09F7: callvirt 0x0A00008E  // Avalonia.Styling.StyleBase::Add
  IL_09FC: dup
  IL_09FD: newobj 0x0A000086  // Avalonia.Styling.Setter::.ctor
  IL_0A02: dup
  IL_0A03: stloc.s 4
  IL_0A05: ldloc.0
  IL_0A06: ldloc.s 4
  IL_0A08: callvirt 0x0A000073  // ::PushParent
  IL_0A0D: ldloc.s 4
  IL_0A0F: dup
  IL_0A10: ldsfld 0x0A000091  // Avalonia.Controls.Primitives.TemplatedControl::BackgroundProperty
  IL_0A15: callvirt 0x0A000088  // Avalonia.Styling.Setter::set_Property
  IL_0A1A: ldstr 0x70000478  // "PanelBrush"
  IL_0A1F: newobj 0x0A000089  // Avalonia.Markup.Xaml.MarkupExtensions.DynamicResourceExtension::.ctor
  IL_0A24: dup
  IL_0A25: pop
  IL_0A26: ldloc.0
  IL_0A27: ldloc.0
  IL_0A28: call 0x06001B28  // CompiledAvaloniaXaml.XamlIlHelpers::_____
  IL_0A2D: stfld 0x0A00008A  // ::ProvideTargetProperty
  IL_0A32: callvirt 0x0A00008B  // Avalonia.Markup.Xaml.MarkupExtensions.DynamicResourceExtension::ProvideValue
  IL_0A37: ldloc.0
  IL_0A38: ldnull
  IL_0A39: stfld 0x0A00008A  // ::ProvideTargetProperty
  IL_0A3E: callvirt 0x0A00008C  // Avalonia.Styling.Setter::set_Value
  IL_0A43: ldloc.0
  IL_0A44: callvirt 0x0A00008D  // ::PopParent
  IL_0A49: callvirt 0x0A00008E  // Avalonia.Styling.StyleBase::Add
  IL_0A4E: dup
  IL_0A4F: newobj 0x0A000086  // Avalonia.Styling.Setter::.ctor
  IL_0A54: dup
  IL_0A55: stloc.s 4
  IL_0A57: ldloc.0
  IL_0A58: ldloc.s 4
  IL_0A5A: callvirt 0x0A000073  // ::PushParent
  IL_0A5F: ldloc.s 4
  IL_0A61: dup
  IL_0A62: ldsfld 0x0A000093  // Avalonia.Controls.Primitives.TemplatedControl::BorderBrushProperty
  IL_0A67: callvirt 0x0A000088  // Avalonia.Styling.Setter::set_Property
  IL_0A6C: ldstr 0x700004B6  // "PanelBorderBrush"
  IL_0A71: newobj 0x0A000089  // Avalonia.Markup.Xaml.MarkupExtensions.DynamicResourceExtension::.ctor
  IL_0A76: dup
  IL_0A77: pop
  IL_0A78: ldloc.0
  IL_0A79: ldloc.0
  IL_0A7A: call 0x06001B28  // CompiledAvaloniaXaml.XamlIlHelpers::_____
  IL_0A7F: stfld 0x0A00008A  // ::ProvideTargetProperty
  IL_0A84: callvirt 0x0A00008B  // Avalonia.Markup.Xaml.MarkupExtensions.DynamicResourceExtension::ProvideValue
  IL_0A89: ldloc.0
  IL_0A8A: ldnull
  IL_0A8B: stfld 0x0A00008A  // ::ProvideTargetProperty
  IL_0A90: callvirt 0x0A00008C  // Avalonia.Styling.Setter::set_Value
  IL_0A95: ldloc.0
  IL_0A96: callvirt 0x0A00008D  // ::PopParent
  IL_0A9B: callvirt 0x0A00008E  // Avalonia.Styling.StyleBase::Add
  IL_0AA0: dup
  IL_0AA1: newobj 0x0A000086  // Avalonia.Styling.Setter::.ctor
  IL_0AA6: dup
  IL_0AA7: dup
  IL_0AA8: ldsfld 0x0A000094  // Avalonia.Controls.Primitives.TemplatedControl::CornerRadiusProperty
  IL_0AAD: callvirt 0x0A000088  // Avalonia.Styling.Setter::set_Property
  IL_0AB2: ldc.r8 0x1.4000000000000p+3
  IL_0ABB: ldc.r8 0x1.4000000000000p+3
  IL_0AC4: ldc.r8 0x1.4000000000000p+3
  IL_0ACD: ldc.r8 0x1.4000000000000p+3
  IL_0AD6: newobj 0x0A000095  // Avalonia.CornerRadius::.ctor
  IL_0ADB: box 0x01000043  // Avalonia.CornerRadius
  IL_0AE0: callvirt 0x0A00008C  // Avalonia.Styling.Setter::set_Value
  IL_0AE5: callvirt 0x0A00008E  // Avalonia.Styling.StyleBase::Add
  IL_0AEA: newobj 0x0A000086  // Avalonia.Styling.Setter::.ctor
  IL_0AEF: dup
  IL_0AF0: dup
  IL_0AF1: ldsfld 0x0A00008F  // Avalonia.Controls.Primitives.TemplatedControl::PaddingProperty
  IL_0AF6: callvirt 0x0A000088  // Avalonia.Styling.Setter::set_Property
  IL_0AFB: ldc.r8 0x1.2000000000000p+4
  IL_0B04: ldc.r8 0x1.a000000000000p+3
  IL_0B0D: ldc.r8 0x1.2000000000000p+4
  IL_0B16: ldc.r8 0x1.a000000000000p+3
  IL_0B1F: newobj 0x0A000090  // Avalonia.Thickness::.ctor
  IL_0B24: box 0x0100001F  // Avalonia.Thickness
  IL_0B29: callvirt 0x0A00008C  // Avalonia.Styling.Setter::set_Value
  IL_0B2E: callvirt 0x0A00008E  // Avalonia.Styling.StyleBase::Add
  IL_0B33: ldloc.0
  IL_0B34: callvirt 0x0A00008D  // ::PopParent
  IL_0B39: callvirt 0x0A00007F  // Avalonia.Styling.Styles::Add
  IL_0B3E: dup
  IL_0B3F: callvirt 0x0A00007D  // Avalonia.Application::get_Styles
  IL_0B44: newobj 0x0A000082  // Avalonia.Styling.Style::.ctor
  IL_0B49: dup
  IL_0B4A: stloc.3
  IL_0B4B: ldloc.0
  IL_0B4C: ldloc.3
  IL_0B4D: callvirt 0x0A000073  // ::PushParent
  IL_0B52: ldloc.3
  IL_0B53: dup
  IL_0B54: ldnull
  IL_0B55: ldtoken 0x01000035  // Avalonia.Controls.Button
  IL_0B5A: call 0x0A000083  // System.Type::GetTypeFromHandle
  IL_0B5F: call 0x0A000084  // Avalonia.Styling.Selectors::OfType
  IL_0B64: ldstr 0x70000666  // "metric"
  IL_0B69: call 0x0A000096  // Avalonia.Styling.Selectors::Class
  IL_0B6E: ldstr 0x7000064C  // ":pointerover"
  IL_0B73: call 0x0A000096  // Avalonia.Styling.Selectors::Class
  IL_0B78: call 0x0A000097  // Avalonia.Styling.Selectors::Template
  IL_0B7D: ldtoken 0x01000044  // Avalonia.Controls.Presenters.ContentPresenter
  IL_0B82: call 0x0A000083  // System.Type::GetTypeFromHandle
  IL_0B87: call 0x0A000084  // Avalonia.Styling.Selectors::OfType
  IL_0B8C: callvirt 0x0A000085  // Avalonia.Styling.Style::set_Selector
  IL_0B91: dup
  IL_0B92: newobj 0x0A000086  // Avalonia.Styling.Setter::.ctor
  IL_0B97: dup
  IL_0B98: stloc.s 4
  IL_0B9A: ldloc.0
  IL_0B9B: ldloc.s 4
  IL_0B9D: callvirt 0x0A000073  // ::PushParent
  IL_0BA2: ldloc.s 4
  IL_0BA4: dup
  IL_0BA5: ldsfld 0x0A000098  // Avalonia.Controls.Presenters.ContentPresenter::BackgroundProperty
  IL_0BAA: callvirt 0x0A000088  // Avalonia.Styling.Setter::set_Property
  IL_0BAF: ldstr 0x70000544  // "NavHoverBrush"
  IL_0BB4: newobj 0x0A000089  // Avalonia.Markup.Xaml.MarkupExtensions.DynamicResourceExtension::.ctor
  IL_0BB9: dup
  IL_0BBA: pop
  IL_0BBB: ldloc.0
  IL_0BBC: ldloc.0
  IL_0BBD: call 0x06001B28  // CompiledAvaloniaXaml.XamlIlHelpers::_____
  IL_0BC2: stfld 0x0A00008A  // ::ProvideTargetProperty
  IL_0BC7: callvirt 0x0A00008B  // Avalonia.Markup.Xaml.MarkupExtensions.DynamicResourceExtension::ProvideValue
  IL_0BCC: ldloc.0
  IL_0BCD: ldnull
  IL_0BCE: stfld 0x0A00008A  // ::ProvideTargetProperty
  IL_0BD3: callvirt 0x0A00008C  // Avalonia.Styling.Setter::set_Value
  IL_0BD8: ldloc.0
  IL_0BD9: callvirt 0x0A00008D  // ::PopParent
  IL_0BDE: callvirt 0x0A00008E  // Avalonia.Styling.StyleBase::Add
  IL_0BE3: newobj 0x0A000086  // Avalonia.Styling.Setter::.ctor
  IL_0BE8: dup
  IL_0BE9: stloc.s 4
  IL_0BEB: ldloc.0
  IL_0BEC: ldloc.s 4
  IL_0BEE: callvirt 0x0A000073  // ::PushParent
  IL_0BF3: ldloc.s 4
  IL_0BF5: dup
  IL_0BF6: ldsfld 0x0A000099  // Avalonia.Controls.Presenters.ContentPresenter::BorderBrushProperty
  IL_0BFB: callvirt 0x0A000088  // Avalonia.Styling.Setter::set_Property
  IL_0C00: ldstr 0x700002DA  // "AccentBrush"
  IL_0C05: newobj 0x0A000089  // Avalonia.Markup.Xaml.MarkupExtensions.DynamicResourceExtension::.ctor
  IL_0C0A: dup
  IL_0C0B: pop
  IL_0C0C: ldloc.0
  IL_0C0D: ldloc.0
  IL_0C0E: call 0x06001B28  // CompiledAvaloniaXaml.XamlIlHelpers::_____
  IL_0C13: stfld 0x0A00008A  // ::ProvideTargetProperty
  IL_0C18: callvirt 0x0A00008B  // Avalonia.Markup.Xaml.MarkupExtensions.DynamicResourceExtension::ProvideValue
  IL_0C1D: ldloc.0
  IL_0C1E: ldnull
  IL_0C1F: stfld 0x0A00008A  // ::ProvideTargetProperty
  IL_0C24: callvirt 0x0A00008C  // Avalonia.Styling.Setter::set_Value
  IL_0C29: ldloc.0
  IL_0C2A: callvirt 0x0A00008D  // ::PopParent
  IL_0C2F: callvirt 0x0A00008E  // Avalonia.Styling.StyleBase::Add
  IL_0C34: ldloc.0
  IL_0C35: callvirt 0x0A00008D  // ::PopParent
  IL_0C3A: callvirt 0x0A00007F  // Avalonia.Styling.Styles::Add
  IL_0C3F: dup
  IL_0C40: callvirt 0x0A00007D  // Avalonia.Application::get_Styles
  IL_0C45: newobj 0x0A000082  // Avalonia.Styling.Style::.ctor
  IL_0C4A: dup
  IL_0C4B: stloc.3
  IL_0C4C: ldloc.0
  IL_0C4D: ldloc.3
  IL_0C4E: callvirt 0x0A000073  // ::PushParent
  IL_0C53: ldloc.3
  IL_0C54: dup
  IL_0C55: ldnull
  IL_0C56: ldtoken 0x01000035  // Avalonia.Controls.Button
  IL_0C5B: call 0x0A000083  // System.Type::GetTypeFromHandle
  IL_0C60: call 0x0A000084  // Avalonia.Styling.Selectors::OfType
  IL_0C65: ldstr 0x70000674  // "nav"
  IL_0C6A: call 0x0A000096  // Avalonia.Styling.Selectors::Class
  IL_0C6F: callvirt 0x0A000085  // Avalonia.Styling.Style::set_Selector
  IL_0C74: dup
  IL_0C75: newobj 0x0A000086  // Avalonia.Styling.Setter::.ctor
  IL_0C7A: dup
  IL_0C7B: dup
  IL_0C7C: ldsfld 0x0A00009C  // Avalonia.Layout.Layoutable::HorizontalAlignmentProperty
  IL_0C81: callvirt 0x0A000088  // Avalonia.Styling.Setter::set_Property
  IL_0C86: ldc.i4.0
  IL_0C87: box 0x01000046  // Avalonia.Layout.HorizontalAlignment
  IL_0C8C: callvirt 0x0A00008C  // Avalonia.Styling.Setter::set_Value
  IL_0C91: callvirt 0x0A00008E  // Avalonia.Styling.StyleBase::Add
  IL_0C96: dup
  IL_0C97: newobj 0x0A000086  // Avalonia.Styling.Setter::.ctor
  IL_0C9C: dup
  IL_0C9D: dup
  IL_0C9E: ldsfld 0x0A00009D  // Avalonia.Controls.ContentControl::HorizontalContentAlignmentProperty
  IL_0CA3: callvirt 0x0A000088  // Avalonia.Styling.Setter::set_Property
  IL_0CA8: ldc.i4.1
  IL_0CA9: box 0x01000046  // Avalonia.Layout.HorizontalAlignment
  IL_0CAE: callvirt 0x0A00008C  // Avalonia.Styling.Setter::set_Value
  IL_0CB3: callvirt 0x0A00008E  // Avalonia.Styling.StyleBase::Add
  IL_0CB8: dup
  IL_0CB9: newobj 0x0A000086  // Avalonia.Styling.Setter::.ctor
  IL_0CBE: dup
  IL_0CBF: dup
  IL_0CC0: ldsfld 0x0A00008F  // Avalonia.Controls.Primitives.TemplatedControl::PaddingProperty
  IL_0CC5: callvirt 0x0A000088  // Avalonia.Styling.Setter::set_Property
  IL_0CCA: ldc.r8 0x1.6000000000000p+3
  IL_0CD3: ldc.r8 0x1.0000000000000p+2
  IL_0CDC: ldc.r8 0x1.6000000000000p+3
  IL_0CE5: ldc.r8 0x1.0000000000000p+2
  IL_0CEE: newobj 0x0A000090  // Avalonia.Thickness::.ctor
  IL_0CF3: box 0x0100001F  // Avalonia.Thickness
  IL_0CF8: callvirt 0x0A00008C  // Avalonia.Styling.Setter::set_Value
  IL_0CFD: callvirt 0x0A00008E  // Avalonia.Styling.StyleBase::Add
  IL_0D02: dup
  IL_0D03: newobj 0x0A000086  // Avalonia.Styling.Setter::.ctor
  IL_0D08: dup
  IL_0D09: dup
  IL_0D0A: ldsfld 0x0A000087  // Avalonia.Layout.Layoutable::MinHeightProperty
  IL_0D0F: callvirt 0x0A000088  // Avalonia.Styling.Setter::set_Property
  IL_0D14: ldc.r8 0x1.f000000000000p+4
  IL_0D1D: box 0x01000023  // System.Double
  IL_0D22: callvirt 0x0A00008C  // Avalonia.Styling.Setter::set_Value
  IL_0D27: callvirt 0x0A00008E  // Avalonia.Styling.StyleBase::Add
  IL_0D2C: dup
  IL_0D2D: newobj 0x0A000086  // Avalonia.Styling.Setter::.ctor
  IL_0D32: dup
  IL_0D33: dup
  IL_0D34: ldsfld 0x0A000094  // Avalonia.Controls.Primitives.TemplatedControl::CornerRadiusProperty
  IL_0D39: callvirt 0x0A000088  // Avalonia.Styling.Setter::set_Property
  IL_0D3E: ldc.r8 0x1.8000000000000p+2
  IL_0D47: ldc.r8 0x1.8000000000000p+2
  IL_0D50: ldc.r8 0x1.8000000000000p+2
  IL_0D59: ldc.r8 0x1.8000000000000p+2
  IL_0D62: newobj 0x0A000095  // Avalonia.CornerRadius::.ctor
  IL_0D67: box 0x01000043  // Avalonia.CornerRadius
  IL_0D6C: callvirt 0x0A00008C  // Avalonia.Styling.Setter::set_Value
  IL_0D71: callvirt 0x0A00008E  // Avalonia.Styling.StyleBase::Add
  IL_0D76: dup
  IL_0D77: newobj 0x0A000086  // Avalonia.Styling.Setter::.ctor
  IL_0D7C: dup
  IL_0D7D: dup
  IL_0D7E: ldsfld 0x0A000091  // Avalonia.Controls.Primitives.TemplatedControl::BackgroundProperty
  IL_0D83: callvirt 0x0A000088  // Avalonia.Styling.Setter::set_Property
  IL_0D88: ldc.i4 16777215
  IL_0D8D: newobj 0x0A00009B  // Avalonia.Media.Immutable.ImmutableSolidColorBrush::.ctor
  IL_0D92: callvirt 0x0A00008C  // Avalonia.Styling.Setter::set_Value
  IL_0D97: callvirt 0x0A00008E  // Avalonia.Styling.StyleBase::Add
  IL_0D9C: dup
  IL_0D9D: newobj 0x0A000086  // Avalonia.Styling.Setter::.ctor
  IL_0DA2: dup
  IL_0DA3: stloc.s 4
  IL_0DA5: ldloc.0
  IL_0DA6: ldloc.s 4
  IL_0DA8: callvirt 0x0A000073  // ::PushParent
  IL_0DAD: ldloc.s 4
  IL_0DAF: dup
  IL_0DB0: ldsfld 0x0A000092  // Avalonia.Controls.Primitives.TemplatedControl::ForegroundProperty
  IL_0DB5: callvirt 0x0A000088  // Avalonia.Styling.Setter::set_Property
  IL_0DBA: ldstr 0x700004FA  // "TextSecondaryBrush"
  IL_0DBF: newobj 0x0A000089  // Avalonia.Markup.Xaml.MarkupExtensions.DynamicResourceExtension::.ctor
  IL_0DC4: dup
  IL_0DC5: pop
  IL_0DC6: ldloc.0
  IL_0DC7: ldloc.0
  IL_0DC8: call 0x06001B28  // CompiledAvaloniaXaml.XamlIlHelpers::_____
  IL_0DCD: stfld 0x0A00008A  // ::ProvideTargetProperty
  IL_0DD2: callvirt 0x0A00008B  // Avalonia.Markup.Xaml.MarkupExtensions.DynamicResourceExtension::ProvideValue
  IL_0DD7: ldloc.0
  IL_0DD8: ldnull
  IL_0DD9: stfld 0x0A00008A  // ::ProvideTargetProperty
  IL_0DDE: callvirt 0x0A00008C  // Avalonia.Styling.Setter::set_Value
  IL_0DE3: ldloc.0
  IL_0DE4: callvirt 0x0A00008D  // ::PopParent
  IL_0DE9: callvirt 0x0A00008E  // Avalonia.Styling.StyleBase::Add
  IL_0DEE: newobj 0x0A000086  // Avalonia.Styling.Setter::.ctor
  IL_0DF3: dup
  IL_0DF4: stloc.s 4
  IL_0DF6: ldloc.0
  IL_0DF7: ldloc.s 4
  IL_0DF9: callvirt 0x0A000073  // ::PushParent
  IL_0DFE: ldloc.s 4
  IL_0E00: dup
  IL_0E01: ldsfld 0x0A00009E  // Avalonia.Controls.Primitives.TemplatedControl::FontSizeProperty
  IL_0E06: callvirt 0x0A000088  // Avalonia.Styling.Setter::set_Property
  IL_0E0B: ldstr 0x7000033E  // "UiBaseFontSize"
  IL_0E10: newobj 0x0A000089  // Avalonia.Markup.Xaml.MarkupExtensions.DynamicResourceExtension::.ctor
  IL_0E15: dup
  IL_0E16: pop
  IL_0E17: ldloc.0
  IL_0E18: ldloc.0
  IL_0E19: call 0x06001B28  // CompiledAvaloniaXaml.XamlIlHelpers::_____
  IL_0E1E: stfld 0x0A00008A  // ::ProvideTargetProperty
  IL_0E23: callvirt 0x0A00008B  // Avalonia.Markup.Xaml.MarkupExtensions.DynamicResourceExtension::ProvideValue
  IL_0E28: ldloc.0
  IL_0E29: ldnull
  IL_0E2A: stfld 0x0A00008A  // ::ProvideTargetProperty
  IL_0E2F: callvirt 0x0A00008C  // Avalonia.Styling.Setter::set_Value
  IL_0E34: ldloc.0
  IL_0E35: callvirt 0x0A00008D  // ::PopParent
  IL_0E3A: callvirt 0x0A00008E  // Avalonia.Styling.StyleBase::Add
  IL_0E3F: ldloc.0
  IL_0E40: callvirt 0x0A00008D  // ::PopParent
  IL_0E45: callvirt 0x0A00007F  // Avalonia.Styling.Styles::Add
  IL_0E4A: dup
  IL_0E4B: callvirt 0x0A00007D  // Avalonia.Application::get_Styles
  IL_0E50: newobj 0x0A000082  // Avalonia.Styling.Style::.ctor
  IL_0E55: dup
  IL_0E56: dup
  IL_0E57: ldnull
  IL_0E58: ldtoken 0x01000035  // Avalonia.Controls.Button
  IL_0E5D: call 0x0A000083  // System.Type::GetTypeFromHandle
  IL_0E62: call 0x0A000084  // Avalonia.Styling.Selectors::OfType
  IL_0E67: ldstr 0x70000674  // "nav"
  IL_0E6C: call 0x0A000096  // Avalonia.Styling.Selectors::Class
  IL_0E71: callvirt 0x0A000085  // Avalonia.Styling.Style::set_Selector
  IL_0E76: newobj 0x0A000086  // Avalonia.Styling.Setter::.ctor
  IL_0E7B: dup
  IL_0E7C: dup
  IL_0E7D: ldsfld 0x0A000093  // Avalonia.Controls.Primitives.TemplatedControl::BorderBrushProperty
  IL_0E82: callvirt 0x0A000088  // Avalonia.Styling.Setter::set_Property
  IL_0E87: ldc.i4 16777215
  IL_0E8C: newobj 0x0A00009B  // Avalonia.Media.Immutable.ImmutableSolidColorBrush::.ctor
  IL_0E91: callvirt 0x0A00008C  // Avalonia.Styling.Setter::set_Value
  IL_0E96: callvirt 0x0A00008E  // Avalonia.Styling.StyleBase::Add
  IL_0E9B: callvirt 0x0A00007F  // Avalonia.Styling.Styles::Add
  IL_0EA0: dup
  IL_0EA1: callvirt 0x0A00007D  // Avalonia.Application::get_Styles
  IL_0EA6: newobj 0x0A000082  // Avalonia.Styling.Style::.ctor
  IL_0EAB: dup
  IL_0EAC: stloc.3
  IL_0EAD: ldloc.0
  IL_0EAE: ldloc.3
  IL_0EAF: callvirt 0x0A000073  // ::PushParent
  IL_0EB4: ldloc.3
  IL_0EB5: dup
  IL_0EB6: ldnull
  IL_0EB7: ldtoken 0x01000035  // Avalonia.Controls.Button
  IL_0EBC: call 0x0A000083  // System.Type::GetTypeFromHandle
  IL_0EC1: call 0x0A000084  // Avalonia.Styling.Selectors::OfType
  IL_0EC6: ldstr 0x70000674  // "nav"
  IL_0ECB: call 0x0A000096  // Avalonia.Styling.Selectors::Class
  IL_0ED0: ldstr 0x7000067C  // "active"
  IL_0ED5: call 0x0A000096  // Avalonia.Styling.Selectors::Class
  IL_0EDA: callvirt 0x0A000085  // Avalonia.Styling.Style::set_Selector
  IL_0EDF: dup
  IL_0EE0: newobj 0x0A000086  // Avalonia.Styling.Setter::.ctor
  IL_0EE5: dup
  IL_0EE6: stloc.s 4
  IL_0EE8: ldloc.0
  IL_0EE9: ldloc.s 4
  IL_0EEB: callvirt 0x0A000073  // ::PushParent
  IL_0EF0: ldloc.s 4
  IL_0EF2: dup
  IL_0EF3: ldsfld 0x0A000091  // Avalonia.Controls.Primitives.TemplatedControl::BackgroundProperty
  IL_0EF8: callvirt 0x0A000088  // Avalonia.Styling.Setter::set_Property
  IL_0EFD: ldstr 0x70000560  // "NavSelectedBrush"
  IL_0F02: newobj 0x0A000089  // Avalonia.Markup.Xaml.MarkupExtensions.DynamicResourceExtension::.ctor
  IL_0F07: dup
  IL_0F08: pop
  IL_0F09: ldloc.0
  IL_0F0A: ldloc.0
  IL_0F0B: call 0x06001B28  // CompiledAvaloniaXaml.XamlIlHelpers::_____
  IL_0F10: stfld 0x0A00008A  // ::ProvideTargetProperty
  IL_0F15: callvirt 0x0A00008B  // Avalonia.Markup.Xaml.MarkupExtensions.DynamicResourceExtension::ProvideValue
  IL_0F1A: ldloc.0
  IL_0F1B: ldnull
  IL_0F1C: stfld 0x0A00008A  // ::ProvideTargetProperty
  IL_0F21: callvirt 0x0A00008C  // Avalonia.Styling.Setter::set_Value
  IL_0F26: ldloc.0
  IL_0F27: callvirt 0x0A00008D  // ::PopParent
  IL_0F2C: callvirt 0x0A00008E  // Avalonia.Styling.StyleBase::Add
  IL_0F31: newobj 0x0A000086  // Avalonia.Styling.Setter::.ctor
  IL_0F36: dup
  IL_0F37: dup
  IL_0F38: ldsfld 0x0A00009F  // Avalonia.Controls.Primitives.TemplatedControl::FontWeightProperty
  IL_0F3D: callvirt 0x0A000088  // Avalonia.Styling.Setter::set_Property
  IL_0F42: ldc.i4 600
  IL_0F47: box 0x01000048  // Avalonia.Media.FontWeight
  IL_0F4C: callvirt 0x0A00008C  // Avalonia.Styling.Setter::set_Value
  IL_0F51: callvirt 0x0A00008E  // Avalonia.Styling.StyleBase::Add
  IL_0F56: ldloc.0
  IL_0F57: callvirt 0x0A00008D  // ::PopParent
  IL_0F5C: callvirt 0x0A00007F  // Avalonia.Styling.Styles::Add
  IL_0F61: dup
  IL_0F62: callvirt 0x0A00007D  // Avalonia.Application::get_Styles
  IL_0F67: newobj 0x0A000082  // Avalonia.Styling.Style::.ctor
  IL_0F6C: dup
  IL_0F6D: stloc.3
  IL_0F6E: ldloc.0
  IL_0F6F: ldloc.3
  IL_0F70: callvirt 0x0A000073  // ::PushParent
  IL_0F75: ldloc.3
  IL_0F76: dup
  IL_0F77: ldnull
  IL_0F78: ldtoken 0x01000035  // Avalonia.Controls.Button
  IL_0F7D: call 0x0A000083  // System.Type::GetTypeFromHandle
  IL_0F82: call 0x0A000084  // Avalonia.Styling.Selectors::OfType
  IL_0F87: ldstr 0x70000674  // "nav"
  IL_0F8C: call 0x0A000096  // Avalonia.Styling.Selectors::Class
  IL_0F91: ldstr 0x7000067C  // "active"
  IL_0F96: call 0x0A000096  // Avalonia.Styling.Selectors::Class
  IL_0F9B: call 0x0A0000A0  // Avalonia.Styling.Selectors::Descendant
  IL_0FA0: ldtoken 0x01000049  // Avalonia.Controls.TextBlock
  IL_0FA5: call 0x0A000083  // System.Type::GetTypeFromHandle
  IL_0FAA: call 0x0A000084  // Avalonia.Styling.Selectors::OfType
  IL_0FAF: callvirt 0x0A000085  // Avalonia.Styling.Style::set_Selector
  IL_0FB4: newobj 0x0A000086  // Avalonia.Styling.Setter::.ctor
  IL_0FB9: dup
  IL_0FBA: stloc.s 4
  IL_0FBC: ldloc.0
  IL_0FBD: ldloc.s 4
  IL_0FBF: callvirt 0x0A000073  // ::PushParent
  IL_0FC4: ldloc.s 4
  IL_0FC6: dup
  IL_0FC7: ldsfld 0x0A0000A1  // Avalonia.Controls.TextBlock::ForegroundProperty
  IL_0FCC: callvirt 0x0A000088  // Avalonia.Styling.Setter::set_Property
  IL_0FD1: ldstr 0x700004D8  // "TextPrimaryBrush"
  IL_0FD6: newobj 0x0A000089  // Avalonia.Markup.Xaml.MarkupExtensions.DynamicResourceExtension::.ctor
  IL_0FDB: dup
  IL_0FDC: pop
  IL_0FDD: ldloc.0
  IL_0FDE: ldloc.0
  IL_0FDF: call 0x06001B28  // CompiledAvaloniaXaml.XamlIlHelpers::_____
  IL_0FE4: stfld 0x0A00008A  // ::ProvideTargetProperty
  IL_0FE9: callvirt 0x0A00008B  // Avalonia.Markup.Xaml.MarkupExtensions.DynamicResourceExtension::ProvideValue
  IL_0FEE: ldloc.0
  IL_0FEF: ldnull
  IL_0FF0: stfld 0x0A00008A  // ::ProvideTargetProperty
  IL_0FF5: callvirt 0x0A00008C  // Avalonia.Styling.Setter::set_Value
  IL_0FFA: ldloc.0
  IL_0FFB: callvirt 0x0A00008D  // ::PopParent
  IL_1000: callvirt 0x0A00008E  // Avalonia.Styling.StyleBase::Add
  IL_1005: ldloc.0
  IL_1006: callvirt 0x0A00008D  // ::PopParent
  IL_100B: callvirt 0x0A00007F  // Avalonia.Styling.Styles::Add
  IL_1010: dup
  IL_1011: callvirt 0x0A00007D  // Avalonia.Application::get_Styles
  IL_1016: newobj 0x0A000082  // Avalonia.Styling.Style::.ctor
  IL_101B: dup
  IL_101C: stloc.3
  IL_101D: ldloc.0
  IL_101E: ldloc.3
  IL_101F: callvirt 0x0A000073  // ::PushParent
  IL_1024: ldloc.3
  IL_1025: dup
  IL_1026: ldnull
  IL_1027: ldtoken 0x01000035  // Avalonia.Controls.Button
  IL_102C: call 0x0A000083  // System.Type::GetTypeFromHandle
  IL_1031: call 0x0A000084  // Avalonia.Styling.Selectors::OfType
  IL_1036: ldstr 0x70000674  // "nav"
  IL_103B: call 0x0A000096  // Avalonia.Styling.Selectors::Class
  IL_1040: ldstr 0x7000064C  // ":pointerover"
  IL_1045: call 0x0A000096  // Avalonia.Styling.Selectors::Class
  IL_104A: callvirt 0x0A000085  // Avalonia.Styling.Style::set_Selector
  IL_104F: dup
  IL_1050: newobj 0x0A000086  // Avalonia.Styling.Setter::.ctor
  IL_1055: dup
  IL_1056: stloc.s 4
  IL_1058: ldloc.0
  IL_1059: ldloc.s 4
  IL_105B: callvirt 0x0A000073  // ::PushParent
  IL_1060: ldloc.s 4
  IL_1062: dup
  IL_1063: ldsfld 0x0A000091  // Avalonia.Controls.Primitives.TemplatedControl::BackgroundProperty
  IL_1068: callvirt 0x0A000088  // Avalonia.Styling.Setter::set_Property
  IL_106D: ldstr 0x70000544  // "NavHoverBrush"
  IL_1072: newobj 0x0A000089  // Avalonia.Markup.Xaml.MarkupExtensions.DynamicResourceExtension::.ctor
  IL_1077: dup
  IL_1078: pop
  IL_1079: ldloc.0
  IL_107A: ldloc.0
  IL_107B: call 0x06001B28  // CompiledAvaloniaXaml.XamlIlHelpers::_____
  IL_1080: stfld 0x0A00008A  // ::ProvideTargetProperty
  IL_1085: callvirt 0x0A00008B  // Avalonia.Markup.Xaml.MarkupExtensions.DynamicResourceExtension::ProvideValue
  IL_108A: ldloc.0
  IL_108B: ldnull
  IL_108C: stfld 0x0A00008A  // ::ProvideTargetProperty
  IL_1091: callvirt 0x0A00008C  // Avalonia.Styling.Setter::set_Value
  IL_1096: ldloc.0
  IL_1097: callvirt 0x0A00008D  // ::PopParent
  IL_109C: callvirt 0x0A00008E  // Avalonia.Styling.StyleBase::Add
  IL_10A1: newobj 0x0A000086  // Avalonia.Styling.Setter::.ctor
  IL_10A6: dup
  IL_10A7: stloc.s 4
  IL_10A9: ldloc.0
  IL_10AA: ldloc.s 4
  IL_10AC: callvirt 0x0A000073  // ::PushParent
  IL_10B1: ldloc.s 4
  IL_10B3: dup
  IL_10B4: ldsfld 0x0A000092  // Avalonia.Controls.Primitives.TemplatedControl::ForegroundProperty
  IL_10B9: callvirt 0x0A000088  // Avalonia.Styling.Setter::set_Property
  IL_10BE: ldstr 0x700004D8  // "TextPrimaryBrush"
  IL_10C3: newobj 0x0A000089  // Avalonia.Markup.Xaml.MarkupExtensions.DynamicResourceExtension::.ctor
  IL_10C8: dup
  IL_10C9: pop
  IL_10CA: ldloc.0
  IL_10CB: ldloc.0
  IL_10CC: call 0x06001B28  // CompiledAvaloniaXaml.XamlIlHelpers::_____
  IL_10D1: stfld 0x0A00008A  // ::ProvideTargetProperty
  IL_10D6: callvirt 0x0A00008B  // Avalonia.Markup.Xaml.MarkupExtensions.DynamicResourceExtension::ProvideValue
  IL_10DB: ldloc.0
  IL_10DC: ldnull
  IL_10DD: stfld 0x0A00008A  // ::ProvideTargetProperty
  IL_10E2: callvirt 0x0A00008C  // Avalonia.Styling.Setter::set_Value
  IL_10E7: ldloc.0
  IL_10E8: callvirt 0x0A00008D  // ::PopParent
  IL_10ED: callvirt 0x0A00008E  // Avalonia.Styling.StyleBase::Add
  IL_10F2: ldloc.0
  IL_10F3: callvirt 0x0A00008D  // ::PopParent
  IL_10F8: callvirt 0x0A00007F  // Avalonia.Styling.Styles::Add
  IL_10FD: dup
  IL_10FE: callvirt 0x0A00007D  // Avalonia.Application::get_Styles
  IL_1103: newobj 0x0A000082  // Avalonia.Styling.Style::.ctor
  IL_1108: dup
  IL_1109: stloc.3
  IL_110A: ldloc.0
  IL_110B: ldloc.3
  IL_110C: callvirt 0x0A000073  // ::PushParent
  IL_1111: ldloc.3
  IL_1112: dup
  IL_1113: ldnull
  IL_1114: ldtoken 0x01000035  // Avalonia.Controls.Button
  IL_1119: call 0x0A000083  // System.Type::GetTypeFromHandle
  IL_111E: call 0x0A000084  // Avalonia.Styling.Selectors::OfType
  IL_1123: ldstr 0x7000068A  // "primary"
  IL_1128: call 0x0A000096  // Avalonia.Styling.Selectors::Class
  IL_112D: callvirt 0x0A000085  // Avalonia.Styling.Style::set_Selector
  IL_1132: dup
  IL_1133: newobj 0x0A000086  // Avalonia.Styling.Setter::.ctor
  IL_1138: dup
  IL_1139: dup
  IL_113A: ldsfld 0x0A000093  // Avalonia.Controls.Primitives.TemplatedControl::BorderBrushProperty
  IL_113F: callvirt 0x0A000088  // Avalonia.Styling.Setter::set_Property
  IL_1144: ldc.i4 16777215
  IL_1149: newobj 0x0A00009B  // Avalonia.Media.Immutable.ImmutableSolidColorBrush::.ctor
  IL_114E: callvirt 0x0A00008C  // Avalonia.Styling.Setter::set_Value
  IL_1153: callvirt 0x0A00008E  // Avalonia.Styling.StyleBase::Add
  IL_1158: dup
  IL_1159: newobj 0x0A000086  // Avalonia.Styling.Setter::.ctor
  IL_115E: dup
  IL_115F: stloc.s 4
  IL_1161: ldloc.0
  IL_1162: ldloc.s 4
  IL_1164: callvirt 0x0A000073  // ::PushParent
  IL_1169: ldloc.s 4
  IL_116B: dup
  IL_116C: ldsfld 0x0A000091  // Avalonia.Controls.Primitives.TemplatedControl::BackgroundProperty
  IL_1171: callvirt 0x0A000088  // Avalonia.Styling.Setter::set_Property
  IL_1176: ldstr 0x700002DA  // "AccentBrush"
  IL_117B: newobj 0x0A000089  // Avalonia.Markup.Xaml.MarkupExtensions.DynamicResourceExtension::.ctor
  IL_1180: dup
  IL_1181: pop
  IL_1182: ldloc.0
  IL_1183: ldloc.0
  IL_1184: call 0x06001B28  // CompiledAvaloniaXaml.XamlIlHelpers::_____
  IL_1189: stfld 0x0A00008A  // ::ProvideTargetProperty
  IL_118E: callvirt 0x0A00008B  // Avalonia.Markup.Xaml.MarkupExtensions.DynamicResourceExtension::ProvideValue
  IL_1193: ldloc.0
  IL_1194: ldnull
  IL_1195: stfld 0x0A00008A  // ::ProvideTargetProperty
  IL_119A: callvirt 0x0A00008C  // Avalonia.Styling.Setter::set_Value
  IL_119F: ldloc.0
  IL_11A0: callvirt 0x0A00008D  // ::PopParent
  IL_11A5: callvirt 0x0A00008E  // Avalonia.Styling.StyleBase::Add
  IL_11AA: dup
  IL_11AB: newobj 0x0A000086  // Avalonia.Styling.Setter::.ctor
  IL_11B0: dup
  IL_11B1: stloc.s 4
  IL_11B3: ldloc.0
  IL_11B4: ldloc.s 4
  IL_11B6: callvirt 0x0A000073  // ::PushParent
  IL_11BB: ldloc.s 4
  IL_11BD: dup
  IL_11BE: ldsfld 0x0A000092  // Avalonia.Controls.Primitives.TemplatedControl::ForegroundProperty
  IL_11C3: callvirt 0x0A000088  // Avalonia.Styling.Setter::set_Property
  IL_11C8: ldstr 0x700002F2  // "AccentForegroundBrush"
  IL_11CD: newobj 0x0A000089  // Avalonia.Markup.Xaml.MarkupExtensions.DynamicResourceExtension::.ctor
  IL_11D2: dup
  IL_11D3: pop
  IL_11D4: ldloc.0
  IL_11D5: ldloc.0
  IL_11D6: call 0x06001B28  // CompiledAvaloniaXaml.XamlIlHelpers::_____
  IL_11DB: stfld 0x0A00008A  // ::ProvideTargetProperty
  IL_11E0: callvirt 0x0A00008B  // Avalonia.Markup.Xaml.MarkupExtensions.DynamicResourceExtension::ProvideValue
  IL_11E5: ldloc.0
  IL_11E6: ldnull
  IL_11E7: stfld 0x0A00008A  // ::ProvideTargetProperty
  IL_11EC: callvirt 0x0A00008C  // Avalonia.Styling.Setter::set_Value
  IL_11F1: ldloc.0
  IL_11F2: callvirt 0x0A00008D  // ::PopParent
  IL_11F7: callvirt 0x0A00008E  // Avalonia.Styling.StyleBase::Add
  IL_11FC: dup
  IL_11FD: newobj 0x0A000086  // Avalonia.Styling.Setter::.ctor
  IL_1202: dup
  IL_1203: dup
  IL_1204: ldsfld 0x0A00009F  // Avalonia.Controls.Primitives.TemplatedControl::FontWeightProperty
  IL_1209: callvirt 0x0A000088  // Avalonia.Styling.Setter::set_Property
  IL_120E: ldc.i4 600
  IL_1213: box 0x01000048  // Avalonia.Media.FontWeight
  IL_1218: callvirt 0x0A00008C  // Avalonia.Styling.Setter::set_Value
  IL_121D: callvirt 0x0A00008E  // Avalonia.Styling.StyleBase::Add
  IL_1222: dup
  IL_1223: newobj 0x0A000086  // Avalonia.Styling.Setter::.ctor
  IL_1228: dup
  IL_1229: dup
  IL_122A: ldsfld 0x0A000094  // Avalonia.Controls.Primitives.TemplatedControl::CornerRadiusProperty
  IL_122F: callvirt 0x0A000088  // Avalonia.Styling.Setter::set_Property
  IL_1234: ldc.r8 0x1.2000000000000p+3
  IL_123D: ldc.r8 0x1.2000000000000p+3
  IL_1246: ldc.r8 0x1.2000000000000p+3
  IL_124F: ldc.r8 0x1.2000000000000p+3
  IL_1258: newobj 0x0A000095  // Avalonia.CornerRadius::.ctor
  IL_125D: box 0x01000043  // Avalonia.CornerRadius
  IL_1262: callvirt 0x0A00008C  // Avalonia.Styling.Setter::set_Value
  IL_1267: callvirt 0x0A00008E  // Avalonia.Styling.StyleBase::Add
  IL_126C: newobj 0x0A000086  // Avalonia.Styling.Setter::.ctor
  IL_1271: dup
  IL_1272: stloc.s 4
  IL_1274: ldloc.0
  IL_1275: ldloc.s 4
  IL_1277: callvirt 0x0A000073  // ::PushParent
  IL_127C: ldloc.s 4
  IL_127E: dup
  IL_127F: ldsfld 0x0A00008F  // Avalonia.Controls.Primitives.TemplatedControl::PaddingProperty
  IL_1284: callvirt 0x0A000088  // Avalonia.Styling.Setter::set_Property
  IL_1289: ldstr 0x700003BE  // "ControlPadding"
  IL_128E: newobj 0x0A000089  // Avalonia.Markup.Xaml.MarkupExtensions.DynamicResourceExtension::.ctor
  IL_1293: dup
  IL_1294: pop
  IL_1295: ldloc.0
  IL_1296: ldloc.0
  IL_1297: call 0x06001B28  // CompiledAvaloniaXaml.XamlIlHelpers::_____
  IL_129C: stfld 0x0A00008A  // ::ProvideTargetProperty
  IL_12A1: callvirt 0x0A00008B  // Avalonia.Markup.Xaml.MarkupExtensions.DynamicResourceExtension::ProvideValue
  IL_12A6: ldloc.0
  IL_12A7: ldnull
  IL_12A8: stfld 0x0A00008A  // ::ProvideTargetProperty
  IL_12AD: callvirt 0x0A00008C  // Avalonia.Styling.Setter::set_Value
  IL_12B2: ldloc.0
  IL_12B3: callvirt 0x0A00008D  // ::PopParent
  IL_12B8: callvirt 0x0A00008E  // Avalonia.Styling.StyleBase::Add
  IL_12BD: ldloc.0
  IL_12BE: callvirt 0x0A00008D  // ::PopParent
  IL_12C3: callvirt 0x0A00007F  // Avalonia.Styling.Styles::Add
  IL_12C8: dup
  IL_12C9: callvirt 0x0A00007D  // Avalonia.Application::get_Styles
  IL_12CE: newobj 0x0A000082  // Avalonia.Styling.Style::.ctor
  IL_12D3: dup
  IL_12D4: stloc.3
  IL_12D5: ldloc.0
  IL_12D6: ldloc.3
  IL_12D7: callvirt 0x0A000073  // ::PushParent
  IL_12DC: ldloc.3
  IL_12DD: dup
  IL_12DE: ldnull
  IL_12DF: ldtoken 0x0100004A  // Avalonia.Controls.Border
  IL_12E4: call 0x0A000083  // System.Type::GetTypeFromHandle
  IL_12E9: call 0x0A000084  // Avalonia.Styling.Selectors::OfType
  IL_12EE: ldstr 0x7000069A  // "panel"
  IL_12F3: call 0x0A000096  // Avalonia.Styling.Selectors::Class
  IL_12F8: callvirt 0x0A000085  // Avalonia.Styling.Style::set_Selector
  IL_12FD: dup
  IL_12FE: newobj 0x0A000086  // Avalonia.Styling.Setter::.ctor
  IL_1303: dup
  IL_1304: stloc.s 4
  IL_1306: ldloc.0
  IL_1307: ldloc.s 4
  IL_1309: callvirt 0x0A000073  // ::PushParent
  IL_130E: ldloc.s 4
  IL_1310: dup
  IL_1311: ldsfld 0x0A0000A2  // Avalonia.Controls.Border::BackgroundProperty
  IL_1316: callvirt 0x0A000088  // Avalonia.Styling.Setter::set_Property
  IL_131B: ldstr 0x70000478  // "PanelBrush"
  IL_1320: newobj 0x0A000089  // Avalonia.Markup.Xaml.MarkupExtensions.DynamicResourceExtension::.ctor
  IL_1325: dup
  IL_1326: pop
  IL_1327: ldloc.0
  IL_1328: ldloc.0
  IL_1329: call 0x06001B28  // CompiledAvaloniaXaml.XamlIlHelpers::_____
  IL_132E: stfld 0x0A00008A  // ::ProvideTargetProperty
  IL_1333: callvirt 0x0A00008B  // Avalonia.Markup.Xaml.MarkupExtensions.DynamicResourceExtension::ProvideValue
  IL_1338: ldloc.0
  IL_1339: ldnull
  IL_133A: stfld 0x0A00008A  // ::ProvideTargetProperty
  IL_133F: callvirt 0x0A00008C  // Avalonia.Styling.Setter::set_Value
  IL_1344: ldloc.0
  IL_1345: callvirt 0x0A00008D  // ::PopParent
  IL_134A: callvirt 0x0A00008E  // Avalonia.Styling.StyleBase::Add
  IL_134F: dup
  IL_1350: newobj 0x0A000086  // Avalonia.Styling.Setter::.ctor
  IL_1355: dup
  IL_1356: stloc.s 4
  IL_1358: ldloc.0
  IL_1359: ldloc.s 4
  IL_135B: callvirt 0x0A000073  // ::PushParent
  IL_1360: ldloc.s 4
  IL_1362: dup
  IL_1363: ldsfld 0x0A0000A3  // Avalonia.Controls.Border::BorderBrushProperty
  IL_1368: callvirt 0x0A000088  // Avalonia.Styling.Setter::set_Property
  IL_136D: ldstr 0x700004B6  // "PanelBorderBrush"
  IL_1372: newobj 0x0A000089  // Avalonia.Markup.Xaml.MarkupExtensions.DynamicResourceExtension::.ctor
  IL_1377: dup
  IL_1378: pop
  IL_1379: ldloc.0
  IL_137A: ldloc.0
  IL_137B: call 0x06001B28  // CompiledAvaloniaXaml.XamlIlHelpers::_____
  IL_1380: stfld 0x0A00008A  // ::ProvideTargetProperty
  IL_1385: callvirt 0x0A00008B  // Avalonia.Markup.Xaml.MarkupExtensions.DynamicResourceExtension::ProvideValue
  IL_138A: ldloc.0
  IL_138B: ldnull
  IL_138C: stfld 0x0A00008A  // ::ProvideTargetProperty
  IL_1391: callvirt 0x0A00008C  // Avalonia.Styling.Setter::set_Value
  IL_1396: ldloc.0
  IL_1397: callvirt 0x0A00008D  // ::PopParent
  IL_139C: callvirt 0x0A00008E  // Avalonia.Styling.StyleBase::Add
  IL_13A1: dup
  IL_13A2: newobj 0x0A000086  // Avalonia.Styling.Setter::.ctor
  IL_13A7: dup
  IL_13A8: dup
  IL_13A9: ldsfld 0x0A0000A4  // Avalonia.Controls.Border::BorderThicknessProperty
  IL_13AE: callvirt 0x0A000088  // Avalonia.Styling.Setter::set_Property
  IL_13B3: ldc.r8 0x1.0000000000000p+0
  IL_13BC: ldc.r8 0x1.0000000000000p+0
  IL_13C5: ldc.r8 0x1.0000000000000p+0
  IL_13CE: ldc.r8 0x1.0000000000000p+0
  IL_13D7: newobj 0x0A000090  // Avalonia.Thickness::.ctor
  IL_13DC: box 0x0100001F  // Avalonia.Thickness
  IL_13E1: callvirt 0x0A00008C  // Avalonia.Styling.Setter::set_Value
  IL_13E6: callvirt 0x0A00008E  // Avalonia.Styling.StyleBase::Add
  IL_13EB: dup
  IL_13EC: newobj 0x0A000086  // Avalonia.Styling.Setter::.ctor
  IL_13F1: dup
  IL_13F2: dup
  IL_13F3: ldsfld 0x0A0000A5  // Avalonia.Controls.Border::CornerRadiusProperty
  IL_13F8: callvirt 0x0A000088  // Avalonia.Styling.Setter::set_Property
  IL_13FD: ldc.r8 0x1.2000000000000p+3
  IL_1406: ldc.r8 0x1.2000000000000p+3
  IL_140F: ldc.r8 0x1.2000000000000p+3
  IL_1418: ldc.r8 0x1.2000000000000p+3
  IL_1421: newobj 0x0A000095  // Avalonia.CornerRadius::.ctor
  IL_1426: box 0x01000043  // Avalonia.CornerRadius
  IL_142B: callvirt 0x0A00008C  // Avalonia.Styling.Setter::set_Value
  IL_1430: callvirt 0x0A00008E  // Avalonia.Styling.StyleBase::Add
  IL_1435: newobj 0x0A000086  // Avalonia.Styling.Setter::.ctor
  IL_143A: dup
  IL_143B: dup
  IL_143C: ldsfld 0x0A0000A6  // Avalonia.Controls.Decorator::PaddingProperty
  IL_1441: callvirt 0x0A000088  // Avalonia.Styling.Setter::set_Property
  IL_1446: ldc.r8 0x1.2000000000000p+4
  IL_144F: ldc.r8 0x1.2000000000000p+4
  IL_1458: ldc.r8 0x1.2000000000000p+4
  IL_1461: ldc.r8 0x1.2000000000000p+4
  IL_146A: newobj 0x0A000090  // Avalonia.Thickness::.ctor
  IL_146F: box 0x0100001F  // Avalonia.Thickness
  IL_1474: callvirt 0x0A00008C  // Avalonia.Styling.Setter::set_Value
  IL_1479: callvirt 0x0A00008E  // Avalonia.Styling.StyleBase::Add
  IL_147E: ldloc.0
  IL_147F: callvirt 0x0A00008D  // ::PopParent
  IL_1484: callvirt 0x0A00007F  // Avalonia.Styling.Styles::Add
  IL_1489: dup
  IL_148A: callvirt 0x0A00007D  // Avalonia.Application::get_Styles
  IL_148F: newobj 0x0A000082  // Avalonia.Styling.Style::.ctor
  IL_1494: dup
  IL_1495: stloc.3
  IL_1496: ldloc.0
  IL_1497: ldloc.3
  IL_1498: callvirt 0x0A000073  // ::PushParent
  IL_149D: ldloc.3
  IL_149E: dup
  IL_149F: ldnull
  IL_14A0: ldtoken 0x01000049  // Avalonia.Controls.TextBlock
  IL_14A5: call 0x0A000083  // System.Type::GetTypeFromHandle
  IL_14AA: call 0x0A000084  // Avalonia.Styling.Selectors::OfType
  IL_14AF: ldstr 0x700006A6  // "muted"
  IL_14B4: call 0x0A000096  // Avalonia.Styling.Selectors::Class
  IL_14B9: callvirt 0x0A000085  // Avalonia.Styling.Style::set_Selector
  IL_14BE: newobj 0x0A000086  // Avalonia.Styling.Setter::.ctor
  IL_14C3: dup
  IL_14C4: stloc.s 4
  IL_14C6: ldloc.0
  IL_14C7: ldloc.s 4
  IL_14C9: callvirt 0x0A000073  // ::PushParent
  IL_14CE: ldloc.s 4
  IL_14D0: dup
  IL_14D1: ldsfld 0x0A0000A1  // Avalonia.Controls.TextBlock::ForegroundProperty
  IL_14D6: callvirt 0x0A000088  // Avalonia.Styling.Setter::set_Property
  IL_14DB: ldstr 0x700004FA  // "TextSecondaryBrush"
  IL_14E0: newobj 0x0A000089  // Avalonia.Markup.Xaml.MarkupExtensions.DynamicResourceExtension::.ctor
  IL_14E5: dup
  IL_14E6: pop
  IL_14E7: ldloc.0
  IL_14E8: ldloc.0
  IL_14E9: call 0x06001B28  // CompiledAvaloniaXaml.XamlIlHelpers::_____
  IL_14EE: stfld 0x0A00008A  // ::ProvideTargetProperty
  IL_14F3: callvirt 0x0A00008B  // Avalonia.Markup.Xaml.MarkupExtensions.DynamicResourceExtension::ProvideValue
  IL_14F8: ldloc.0
  IL_14F9: ldnull
  IL_14FA: stfld 0x0A00008A  // ::ProvideTargetProperty
  IL_14FF: callvirt 0x0A00008C  // Avalonia.Styling.Setter::set_Value
  IL_1504: ldloc.0
  IL_1505: callvirt 0x0A00008D  // ::PopParent
  IL_150A: callvirt 0x0A00008E  // Avalonia.Styling.StyleBase::Add
  IL_150F: ldloc.0
  IL_1510: callvirt 0x0A00008D  // ::PopParent
  IL_1515: callvirt 0x0A00007F  // Avalonia.Styling.Styles::Add
  IL_151A: dup
  IL_151B: callvirt 0x0A00007D  // Avalonia.Application::get_Styles
  IL_1520: newobj 0x0A000082  // Avalonia.Styling.Style::.ctor
  IL_1525: dup
  IL_1526: dup
  IL_1527: ldnull
  IL_1528: ldtoken 0x01000049  // Avalonia.Controls.TextBlock
  IL_152D: call 0x0A000083  // System.Type::GetTypeFromHandle
  IL_1532: call 0x0A000084  // Avalonia.Styling.Selectors::OfType
  IL_1537: ldstr 0x700006B2  // "small"
  IL_153C: call 0x0A000096  // Avalonia.Styling.Selectors::Class
  IL_1541: callvirt 0x0A000085  // Avalonia.Styling.Style::set_Selector
  IL_1546: newobj 0x0A000086  // Avalonia.Styling.Setter::.ctor
  IL_154B: dup
  IL_154C: dup
  IL_154D: ldsfld 0x0A0000A7  // Avalonia.Controls.TextBlock::FontSizeProperty
  IL_1552: callvirt 0x0A000088  // Avalonia.Styling.Setter::set_Property
  IL_1557: ldc.r8 0x1.a000000000000p+3
  IL_1560: box 0x01000023  // System.Double
  IL_1565: callvirt 0x0A00008C  // Avalonia.Styling.Setter::set_Value
  IL_156A: callvirt 0x0A00008E  // Avalonia.Styling.StyleBase::Add
  IL_156F: callvirt 0x0A00007F  // Avalonia.Styling.Styles::Add
  IL_1574: dup
  IL_1575: callvirt 0x0A00007D  // Avalonia.Application::get_Styles
  IL_157A: newobj 0x0A000082  // Avalonia.Styling.Style::.ctor
  IL_157F: dup
  IL_1580: dup
  IL_1581: ldnull
  IL_1582: ldtoken 0x0100004C  // Avalonia.Controls.ComboBoxItem
  IL_1587: call 0x0A000083  // System.Type::GetTypeFromHandle
  IL_158C: call 0x0A000084  // Avalonia.Styling.Selectors::OfType
  IL_1591: ldstr 0x700006BE  // "rarity-common"
  IL_1596: call 0x0A000096  // Avalonia.Styling.Selectors::Class
  IL_159B: callvirt 0x0A000085  // Avalonia.Styling.Style::set_Selector
  IL_15A0: newobj 0x0A000086  // Avalonia.Styling.Setter::.ctor
  IL_15A5: dup
  IL_15A6: dup
  IL_15A7: ldsfld 0x0A000092  // Avalonia.Controls.Primitives.TemplatedControl::ForegroundProperty
  IL_15AC: callvirt 0x0A000088  // Avalonia.Styling.Setter::set_Property
  IL_15B1: ldc.i4 -11751600
  IL_15B6: newobj 0x0A00009B  // Avalonia.Media.Immutable.ImmutableSolidColorBrush::.ctor
  IL_15BB: callvirt 0x0A00008C  // Avalonia.Styling.Setter::set_Value
  IL_15C0: callvirt 0x0A00008E  // Avalonia.Styling.StyleBase::Add
  IL_15C5: callvirt 0x0A00007F  // Avalonia.Styling.Styles::Add
  IL_15CA: dup
  IL_15CB: callvirt 0x0A00007D  // Avalonia.Application::get_Styles
  IL_15D0: newobj 0x0A000082  // Avalonia.Styling.Style::.ctor
  IL_15D5: dup
  IL_15D6: dup
  IL_15D7: ldnull
  IL_15D8: ldtoken 0x0100004C  // Avalonia.Controls.ComboBoxItem
  IL_15DD: call 0x0A000083  // System.Type::GetTypeFromHandle
  IL_15E2: call 0x0A000084  // Avalonia.Styling.Selectors::OfType
  IL_15E7: ldstr 0x700006DA  // "rarity-uncommon"
  IL_15EC: call 0x0A000096  // Avalonia.Styling.Selectors::Class
  IL_15F1: callvirt 0x0A000085  // Avalonia.Styling.Style::set_Selector
  IL_15F6: newobj 0x0A000086  // Avalonia.Styling.Setter::.ctor
  IL_15FB: dup
  IL_15FC: dup
  IL_15FD: ldsfld 0x0A000092  // Avalonia.Controls.Primitives.TemplatedControl::ForegroundProperty
  IL_1602: callvirt 0x0A000088  // Avalonia.Styling.Setter::set_Property
  IL_1607: ldc.i4 -12877066
  IL_160C: newobj 0x0A00009B  // Avalonia.Media.Immutable.ImmutableSolidColorBrush::.ctor
  IL_1611: callvirt 0x0A00008C  // Avalonia.Styling.Setter::set_Value
  IL_1616: callvirt 0x0A00008E  // Avalonia.Styling.StyleBase::Add
  IL_161B: callvirt 0x0A00007F  // Avalonia.Styling.Styles::Add
  IL_1620: dup
  IL_1621: callvirt 0x0A00007D  // Avalonia.Application::get_Styles
  IL_1626: newobj 0x0A000082  // Avalonia.Styling.Style::.ctor
  IL_162B: dup
  IL_162C: dup
  IL_162D: ldnull
  IL_162E: ldtoken 0x0100004C  // Avalonia.Controls.ComboBoxItem
  IL_1633: call 0x0A000083  // System.Type::GetTypeFromHandle
  IL_1638: call 0x0A000084  // Avalonia.Styling.Selectors::OfType
  IL_163D: ldstr 0x700006FA  // "rarity-rare"
  IL_1642: call 0x0A000096  // Avalonia.Styling.Selectors::Class
  IL_1647: callvirt 0x0A000085  // Avalonia.Styling.Style::set_Selector
  IL_164C: newobj 0x0A000086  // Avalonia.Styling.Setter::.ctor
  IL_1651: dup
  IL_1652: dup
  IL_1653: ldsfld 0x0A000092  // Avalonia.Controls.Primitives.TemplatedControl::ForegroundProperty
  IL_1658: callvirt 0x0A000088  // Avalonia.Styling.Setter::set_Property
  IL_165D: ldc.i4 -7643914
  IL_1662: newobj 0x0A00009B  // Avalonia.Media.Immutable.ImmutableSolidColorBrush::.ctor
  IL_1667: callvirt 0x0A00008C  // Avalonia.Styling.Setter::set_Value
  IL_166C: callvirt 0x0A00008E  // Avalonia.Styling.StyleBase::Add
  IL_1671: callvirt 0x0A00007F  // Avalonia.Styling.Styles::Add
  IL_1676: dup
  IL_1677: callvirt 0x0A00007D  // Avalonia.Application::get_Styles
  IL_167C: newobj 0x0A000082  // Avalonia.Styling.Style::.ctor
  IL_1681: dup
  IL_1682: dup
  IL_1683: ldnull
  IL_1684: ldtoken 0x0100004C  // Avalonia.Controls.ComboBoxItem
  IL_1689: call 0x0A000083  // System.Type::GetTypeFromHandle
  IL_168E: call 0x0A000084  // Avalonia.Styling.Selectors::OfType
  IL_1693: ldstr 0x70000712  // "rarity-unique"
  IL_1698: call 0x0A000096  // Avalonia.Styling.Selectors::Class
  IL_169D: callvirt 0x0A000085  // Avalonia.Styling.Style::set_Selector
  IL_16A2: newobj 0x0A000086  // Avalonia.Styling.Setter::.ctor
  IL_16A7: dup
  IL_16A8: dup
  IL_16A9: ldsfld 0x0A000092  // Avalonia.Controls.Primitives.TemplatedControl::ForegroundProperty
  IL_16AE: callvirt 0x0A000088  // Avalonia.Styling.Setter::set_Property
  IL_16B3: ldc.i4 -680437
  IL_16B8: newobj 0x0A00009B  // Avalonia.Media.Immutable.ImmutableSolidColorBrush::.ctor
  IL_16BD: callvirt 0x0A00008C  // Avalonia.Styling.Setter::set_Value
  IL_16C2: callvirt 0x0A00008E  // Avalonia.Styling.StyleBase::Add
  IL_16C7: callvirt 0x0A00007F  // Avalonia.Styling.Styles::Add
  IL_16CC: dup
  IL_16CD: callvirt 0x0A00007D  // Avalonia.Application::get_Styles
  IL_16D2: newobj 0x0A000082  // Avalonia.Styling.Style::.ctor
  IL_16D7: dup
  IL_16D8: dup
  IL_16D9: ldnull
  IL_16DA: ldtoken 0x0100004D  // Avalonia.Controls.ComboBox
  IL_16DF: call 0x0A000083  // System.Type::GetTypeFromHandle
  IL_16E4: call 0x0A000084  // Avalonia.Styling.Selectors::OfType
  IL_16E9: ldstr 0x700006BE  // "rarity-common"
  IL_16EE: call 0x0A000096  // Avalonia.Styling.Selectors::Class
  IL_16F3: callvirt 0x0A000085  // Avalonia.Styling.Style::set_Selector
  IL_16F8: newobj 0x0A000086  // Avalonia.Styling.Setter::.ctor
  IL_16FD: dup
  IL_16FE: dup
  IL_16FF: ldsfld 0x0A000092  // Avalonia.Controls.Primitives.TemplatedControl::ForegroundProperty
  IL_1704: callvirt 0x0A000088  // Avalonia.Styling.Setter::set_Property
  IL_1709: ldc.i4 -11751600
  IL_170E: newobj 0x0A00009B  // Avalonia.Media.Immutable.ImmutableSolidColorBrush::.ctor
  IL_1713: callvirt 0x0A00008C  // Avalonia.Styling.Setter::set_Value
  IL_1718: callvirt 0x0A00008E  // Avalonia.Styling.StyleBase::Add
  IL_171D: callvirt 0x0A00007F  // Avalonia.Styling.Styles::Add
  IL_1722: dup
  IL_1723: callvirt 0x0A00007D  // Avalonia.Application::get_Styles
  IL_1728: newobj 0x0A000082  // Avalonia.Styling.Style::.ctor
  IL_172D: dup
  IL_172E: dup
  IL_172F: ldnull
  IL_1730: ldtoken 0x0100004D  // Avalonia.Controls.ComboBox
  IL_1735: call 0x0A000083  // System.Type::GetTypeFromHandle
  IL_173A: call 0x0A000084  // Avalonia.Styling.Selectors::OfType
  IL_173F: ldstr 0x700006DA  // "rarity-uncommon"
  IL_1744: call 0x0A000096  // Avalonia.Styling.Selectors::Class
  IL_1749: callvirt 0x0A000085  // Avalonia.Styling.Style::set_Selector
  IL_174E: newobj 0x0A000086  // Avalonia.Styling.Setter::.ctor
  IL_1753: dup
  IL_1754: dup
  IL_1755: ldsfld 0x0A000092  // Avalonia.Controls.Primitives.TemplatedControl::ForegroundProperty
  IL_175A: callvirt 0x0A000088  // Avalonia.Styling.Setter::set_Property
  IL_175F: ldc.i4 -12877066
  IL_1764: newobj 0x0A00009B  // Avalonia.Media.Immutable.ImmutableSolidColorBrush::.ctor
  IL_1769: callvirt 0x0A00008C  // Avalonia.Styling.Setter::set_Value
  IL_176E: callvirt 0x0A00008E  // Avalonia.Styling.StyleBase::Add
  IL_1773: callvirt 0x0A00007F  // Avalonia.Styling.Styles::Add
  IL_1778: dup
  IL_1779: callvirt 0x0A00007D  // Avalonia.Application::get_Styles
  IL_177E: newobj 0x0A000082  // Avalonia.Styling.Style::.ctor
  IL_1783: dup
  IL_1784: dup
  IL_1785: ldnull
  IL_1786: ldtoken 0x0100004D  // Avalonia.Controls.ComboBox
  IL_178B: call 0x0A000083  // System.Type::GetTypeFromHandle
  IL_1790: call 0x0A000084  // Avalonia.Styling.Selectors::OfType
  IL_1795: ldstr 0x700006FA  // "rarity-rare"
  IL_179A: call 0x0A000096  // Avalonia.Styling.Selectors::Class
  IL_179F: callvirt 0x0A000085  // Avalonia.Styling.Style::set_Selector
  IL_17A4: newobj 0x0A000086  // Avalonia.Styling.Setter::.ctor
  IL_17A9: dup
  IL_17AA: dup
  IL_17AB: ldsfld 0x0A000092  // Avalonia.Controls.Primitives.TemplatedControl::ForegroundProperty
  IL_17B0: callvirt 0x0A000088  // Avalonia.Styling.Setter::set_Property
  IL_17B5: ldc.i4 -7643914
  IL_17BA: newobj 0x0A00009B  // Avalonia.Media.Immutable.ImmutableSolidColorBrush::.ctor
  IL_17BF: callvirt 0x0A00008C  // Avalonia.Styling.Setter::set_Value
  IL_17C4: callvirt 0x0A00008E  // Avalonia.Styling.StyleBase::Add
  IL_17C9: callvirt 0x0A00007F  // Avalonia.Styling.Styles::Add
  IL_17CE: dup
  IL_17CF: callvirt 0x0A00007D  // Avalonia.Application::get_Styles
  IL_17D4: newobj 0x0A000082  // Avalonia.Styling.Style::.ctor
  IL_17D9: dup
  IL_17DA: dup
  IL_17DB: ldnull
  IL_17DC: ldtoken 0x0100004D  // Avalonia.Controls.ComboBox
  IL_17E1: call 0x0A000083  // System.Type::GetTypeFromHandle
  IL_17E6: call 0x0A000084  // Avalonia.Styling.Selectors::OfType
  IL_17EB: ldstr 0x70000712  // "rarity-unique"
  IL_17F0: call 0x0A000096  // Avalonia.Styling.Selectors::Class
  IL_17F5: callvirt 0x0A000085  // Avalonia.Styling.Style::set_Selector
  IL_17FA: newobj 0x0A000086  // Avalonia.Styling.Setter::.ctor
  IL_17FF: dup
  IL_1800: dup
  IL_1801: ldsfld 0x0A000092  // Avalonia.Controls.Primitives.TemplatedControl::ForegroundProperty
  IL_1806: callvirt 0x0A000088  // Avalonia.Styling.Setter::set_Property
  IL_180B: ldc.i4 -680437
  IL_1810: newobj 0x0A00009B  // Avalonia.Media.Immutable.ImmutableSolidColorBrush::.ctor
  IL_1815: callvirt 0x0A00008C  // Avalonia.Styling.Setter::set_Value
  IL_181A: callvirt 0x0A00008E  // Avalonia.Styling.StyleBase::Add
  IL_181F: callvirt 0x0A00007F  // Avalonia.Styling.Styles::Add
  IL_1824: dup
  IL_1825: callvirt 0x0A00007D  // Avalonia.Application::get_Styles
  IL_182A: newobj 0x0A000082  // Avalonia.Styling.Style::.ctor
  IL_182F: dup
  IL_1830: stloc.3
  IL_1831: ldloc.0
  IL_1832: ldloc.3
  IL_1833: callvirt 0x0A000073  // ::PushParent
  IL_1838: ldloc.3
  IL_1839: dup
  IL_183A: ldnull
  IL_183B: ldtoken 0x01000049  // Avalonia.Controls.TextBlock
  IL_1840: call 0x0A000083  // System.Type::GetTypeFromHandle
  IL_1845: call 0x0A000084  // Avalonia.Styling.Selectors::OfType
  IL_184A: callvirt 0x0A000085  // Avalonia.Styling.Style::set_Selector
  IL_184F: newobj 0x0A000086  // Avalonia.Styling.Setter::.ctor
  IL_1854: dup
  IL_1855: stloc.s 4
  IL_1857: ldloc.0
  IL_1858: ldloc.s 4
  IL_185A: callvirt 0x0A000073  // ::PushParent
  IL_185F: ldloc.s 4
  IL_1861: dup
  IL_1862: ldsfld 0x0A0000A1  // Avalonia.Controls.TextBlock::ForegroundProperty
  IL_1867: callvirt 0x0A000088  // Avalonia.Styling.Setter::set_Property
  IL_186C: ldstr 0x700004D8  // "TextPrimaryBrush"
  IL_1871: newobj 0x0A000089  // Avalonia.Markup.Xaml.MarkupExtensions.DynamicResourceExtension::.ctor
  IL_1876: dup
  IL_1877: pop
  IL_1878: ldloc.0
  IL_1879: ldloc.0
  IL_187A: call 0x06001B28  // CompiledAvaloniaXaml.XamlIlHelpers::_____
  IL_187F: stfld 0x0A00008A  // ::ProvideTargetProperty
  IL_1884: callvirt 0x0A00008B  // Avalonia.Markup.Xaml.MarkupExtensions.DynamicResourceExtension::ProvideValue
  IL_1889: ldloc.0
  IL_188A: ldnull
  IL_188B: stfld 0x0A00008A  // ::ProvideTargetProperty
  IL_1890: callvirt 0x0A00008C  // Avalonia.Styling.Setter::set_Value
  IL_1895: ldloc.0
  IL_1896: callvirt 0x0A00008D  // ::PopParent
  IL_189B: callvirt 0x0A00008E  // Avalonia.Styling.StyleBase::Add
  IL_18A0: ldloc.0
  IL_18A1: callvirt 0x0A00008D  // ::PopParent
  IL_18A6: callvirt 0x0A00007F  // Avalonia.Styling.Styles::Add
  IL_18AB: dup
  IL_18AC: callvirt 0x0A00007D  // Avalonia.Application::get_Styles
  IL_18B1: newobj 0x0A000082  // Avalonia.Styling.Style::.ctor
  IL_18B6: dup
  IL_18B7: stloc.3
  IL_18B8: ldloc.0
  IL_18B9: ldloc.3
  IL_18BA: callvirt 0x0A000073  // ::PushParent
  IL_18BF: ldloc.3
  IL_18C0: dup
  IL_18C1: ldnull
  IL_18C2: ldtoken 0x0100004E  // Avalonia.Controls.TextBox
  IL_18C7: call 0x0A000083  // System.Type::GetTypeFromHandle
  IL_18CC: call 0x0A000084  // Avalonia.Styling.Selectors::OfType
  IL_18D1: callvirt 0x0A000085  // Avalonia.Styling.Style::set_Selector
  IL_18D6: dup
  IL_18D7: newobj 0x0A000086  // Avalonia.Styling.Setter::.ctor
  IL_18DC: dup
  IL_18DD: dup
  IL_18DE: ldsfld 0x0A000094  // Avalonia.Controls.Primitives.TemplatedControl::CornerRadiusProperty
  IL_18E3: callvirt 0x0A000088  // Avalonia.Styling.Setter::set_Property
  IL_18E8: ldc.r8 0x1.0000000000000p+3
  IL_18F1: ldc.r8 0x1.0000000000000p+3
  IL_18FA: ldc.r8 0x1.0000000000000p+3
  IL_1903: ldc.r8 0x1.0000000000000p+3
  IL_190C: newobj 0x0A000095  // Avalonia.CornerRadius::.ctor
  IL_1911: box 0x01000043  // Avalonia.CornerRadius
  IL_1916: callvirt 0x0A00008C  // Avalonia.Styling.Setter::set_Value
  IL_191B: callvirt 0x0A00008E  // Avalonia.Styling.StyleBase::Add
  IL_1920: newobj 0x0A000086  // Avalonia.Styling.Setter::.ctor
  IL_1925: dup
  IL_1926: stloc.s 4
  IL_1928: ldloc.0
  IL_1929: ldloc.s 4
  IL_192B: callvirt 0x0A000073  // ::PushParent
  IL_1930: ldloc.s 4
  IL_1932: dup
  IL_1933: ldsfld 0x0A000087  // Avalonia.Layout.Layoutable::MinHeightProperty
  IL_1938: callvirt 0x0A000088  // Avalonia.Styling.Setter::set_Property
  IL_193D: ldstr 0x70000374  // "ControlMinHeight"
  IL_1942: newobj 0x0A000089  // Avalonia.Markup.Xaml.MarkupExtensions.DynamicResourceExtension::.ctor
  IL_1947: dup
  IL_1948: pop
  IL_1949: ldloc.0
  IL_194A: ldloc.0
  IL_194B: call 0x06001B28  // CompiledAvaloniaXaml.XamlIlHelpers::_____
  IL_1950: stfld 0x0A00008A  // ::ProvideTargetProperty
  IL_1955: callvirt 0x0A00008B  // Avalonia.Markup.Xaml.MarkupExtensions.DynamicResourceExtension::ProvideValue
  IL_195A: ldloc.0
  IL_195B: ldnull
  IL_195C: stfld 0x0A00008A  // ::ProvideTargetProperty
  IL_1961: callvirt 0x0A00008C  // Avalonia.Styling.Setter::set_Value
  IL_1966: ldloc.0
  IL_1967: callvirt 0x0A00008D  // ::PopParent
  IL_196C: callvirt 0x0A00008E  // Avalonia.Styling.StyleBase::Add
  IL_1971: ldloc.0
  IL_1972: callvirt 0x0A00008D  // ::PopParent
  IL_1977: callvirt 0x0A00007F  // Avalonia.Styling.Styles::Add
  IL_197C: dup
  IL_197D: callvirt 0x0A00007D  // Avalonia.Application::get_Styles
  IL_1982: newobj 0x0A000082  // Avalonia.Styling.Style::.ctor
  IL_1987: dup
  IL_1988: stloc.3
  IL_1989: ldloc.0
  IL_198A: ldloc.3
  IL_198B: callvirt 0x0A000073  // ::PushParent
  IL_1990: ldloc.3
  IL_1991: dup
  IL_1992: ldnull
  IL_1993: ldtoken 0x0100004D  // Avalonia.Controls.ComboBox
  IL_1998: call 0x0A000083  // System.Type::GetTypeFromHandle
  IL_199D: call 0x0A000084  // Avalonia.Styling.Selectors::OfType
  IL_19A2: callvirt 0x0A000085  // Avalonia.Styling.Style::set_Selector
  IL_19A7: dup
  IL_19A8: newobj 0x0A000086  // Avalonia.Styling.Setter::.ctor
  IL_19AD: dup
  IL_19AE: dup
  IL_19AF: ldsfld 0x0A00009C  // Avalonia.Layout.Layoutable::HorizontalAlignmentProperty
  IL_19B4: callvirt 0x0A000088  // Avalonia.Styling.Setter::set_Property
  IL_19B9: ldc.i4.0
  IL_19BA: box 0x01000046  // Avalonia.Layout.HorizontalAlignment
  IL_19BF: callvirt 0x0A00008C  // Avalonia.Styling.Setter::set_Value
  IL_19C4: callvirt 0x0A00008E  // Avalonia.Styling.StyleBase::Add
  IL_19C9: newobj 0x0A000086  // Avalonia.Styling.Setter::.ctor
  IL_19CE: dup
  IL_19CF: stloc.s 4
  IL_19D1: ldloc.0
  IL_19D2: ldloc.s 4
  IL_19D4: callvirt 0x0A000073  // ::PushParent
  IL_19D9: ldloc.s 4
  IL_19DB: dup
  IL_19DC: ldsfld 0x0A000087  // Avalonia.Layout.Layoutable::MinHeightProperty
  IL_19E1: callvirt 0x0A000088  // Avalonia.Styling.Setter::set_Property
  IL_19E6: ldstr 0x70000374  // "ControlMinHeight"
  IL_19EB: newobj 0x0A000089  // Avalonia.Markup.Xaml.MarkupExtensions.DynamicResourceExtension::.ctor
  IL_19F0: dup
  IL_19F1: pop
  IL_19F2: ldloc.0
  IL_19F3: ldloc.0
  IL_19F4: call 0x06001B28  // CompiledAvaloniaXaml.XamlIlHelpers::_____
  IL_19F9: stfld 0x0A00008A  // ::ProvideTargetProperty
  IL_19FE: callvirt 0x0A00008B  // Avalonia.Markup.Xaml.MarkupExtensions.DynamicResourceExtension::ProvideValue
  IL_1A03: ldloc.0
  IL_1A04: ldnull
  IL_1A05: stfld 0x0A00008A  // ::ProvideTargetProperty
  IL_1A0A: callvirt 0x0A00008C  // Avalonia.Styling.Setter::set_Value
  IL_1A0F: ldloc.0
  IL_1A10: callvirt 0x0A00008D  // ::PopParent
  IL_1A15: callvirt 0x0A00008E  // Avalonia.Styling.StyleBase::Add
  IL_1A1A: ldloc.0
  IL_1A1B: callvirt 0x0A00008D  // ::PopParent
  IL_1A20: callvirt 0x0A00007F  // Avalonia.Styling.Styles::Add
  IL_1A25: dup
  IL_1A26: callvirt 0x0A00007D  // Avalonia.Application::get_Styles
  IL_1A2B: newobj 0x0A000082  // Avalonia.Styling.Style::.ctor
  IL_1A30: dup
  IL_1A31: stloc.3
  IL_1A32: ldloc.0
  IL_1A33: ldloc.3
  IL_1A34: callvirt 0x0A000073  // ::PushParent
  IL_1A39: ldloc.3
  IL_1A3A: dup
  IL_1A3B: ldnull
  IL_1A3C: ldtoken 0x0100004F  // Avalonia.Controls.NumericUpDown
  IL_1A41: call 0x0A000083  // System.Type::GetTypeFromHandle
  IL_1A46: call 0x0A000084  // Avalonia.Styling.Selectors::OfType
  IL_1A4B: callvirt 0x0A000085  // Avalonia.Styling.Style::set_Selector
  IL_1A50: newobj 0x0A000086  // Avalonia.Styling.Setter::.ctor
  IL_1A55: dup
  IL_1A56: stloc.s 4
  IL_1A58: ldloc.0
  IL_1A59: ldloc.s 4
  IL_1A5B: callvirt 0x0A000073  // ::PushParent
  IL_1A60: ldloc.s 4
  IL_1A62: dup
  IL_1A63: ldsfld 0x0A000087  // Avalonia.Layout.Layoutable::MinHeightProperty
  IL_1A68: callvirt 0x0A000088  // Avalonia.Styling.Setter::set_Property
  IL_1A6D: ldstr 0x70000374  // "ControlMinHeight"
  IL_1A72: newobj 0x0A000089  // Avalonia.Markup.Xaml.MarkupExtensions.DynamicResourceExtension::.ctor
  IL_1A77: dup
  IL_1A78: pop
  IL_1A79: ldloc.0
  IL_1A7A: ldloc.0
  IL_1A7B: call 0x06001B28  // CompiledAvaloniaXaml.XamlIlHelpers::_____
  IL_1A80: stfld 0x0A00008A  // ::ProvideTargetProperty
  IL_1A85: callvirt 0x0A00008B  // Avalonia.Markup.Xaml.MarkupExtensions.DynamicResourceExtension::ProvideValue
  IL_1A8A: ldloc.0
  IL_1A8B: ldnull
  IL_1A8C: stfld 0x0A00008A  // ::ProvideTargetProperty
  IL_1A91: callvirt 0x0A00008C  // Avalonia.Styling.Setter::set_Value
  IL_1A96: ldloc.0
  IL_1A97: callvirt 0x0A00008D  // ::PopParent
  IL_1A9C: callvirt 0x0A00008E  // Avalonia.Styling.StyleBase::Add
  IL_1AA1: ldloc.0
  IL_1AA2: callvirt 0x0A00008D  // ::PopParent
  IL_1AA7: callvirt 0x0A00007F  // Avalonia.Styling.Styles::Add
  IL_1AAC: dup
  IL_1AAD: callvirt 0x0A00007D  // Avalonia.Application::get_Styles
  IL_1AB2: newobj 0x0A000082  // Avalonia.Styling.Style::.ctor
  IL_1AB7: dup
  IL_1AB8: stloc.3
  IL_1AB9: ldloc.0
  IL_1ABA: ldloc.3
  IL_1ABB: callvirt 0x0A000073  // ::PushParent
  IL_1AC0: ldloc.3
  IL_1AC1: dup
  IL_1AC2: ldnull
  IL_1AC3: ldtoken 0x01000050  // Avalonia.Controls.ListBox
  IL_1AC8: call 0x0A000083  // System.Type::GetTypeFromHandle
  IL_1ACD: call 0x0A000084  // Avalonia.Styling.Selectors::OfType
  IL_1AD2: callvirt 0x0A000085  // Avalonia.Styling.Style::set_Selector
  IL_1AD7: dup
  IL_1AD8: newobj 0x0A000086  // Avalonia.Styling.Setter::.ctor
  IL_1ADD: dup
  IL_1ADE: dup
  IL_1ADF: ldsfld 0x0A000094  // Avalonia.Controls.Primitives.TemplatedControl::CornerRadiusProperty
  IL_1AE4: callvirt 0x0A000088  // Avalonia.Styling.Setter::set_Property
  IL_1AE9: ldc.r8 0x1.0000000000000p+3
  IL_1AF2: ldc.r8 0x1.0000000000000p+3
  IL_1AFB: ldc.r8 0x1.0000000000000p+3
  IL_1B04: ldc.r8 0x1.0000000000000p+3
  IL_1B0D: newobj 0x0A000095  // Avalonia.CornerRadius::.ctor
  IL_1B12: box 0x01000043  // Avalonia.CornerRadius
  IL_1B17: callvirt 0x0A00008C  // Avalonia.Styling.Setter::set_Value
  IL_1B1C: callvirt 0x0A00008E  // Avalonia.Styling.StyleBase::Add
  IL_1B21: dup
  IL_1B22: newobj 0x0A000086  // Avalonia.Styling.Setter::.ctor
  IL_1B27: dup
  IL_1B28: stloc.s 4
  IL_1B2A: ldloc.0
  IL_1B2B: ldloc.s 4
  IL_1B2D: callvirt 0x0A000073  // ::PushParent
  IL_1B32: ldloc.s 4
  IL_1B34: dup
  IL_1B35: ldsfld 0x0A000091  // Avalonia.Controls.Primitives.TemplatedControl::BackgroundProperty
  IL_1B3A: callvirt 0x0A000088  // Avalonia.Styling.Setter::set_Property
  IL_1B3F: ldstr 0x70000420  // "AppBackgroundBrush"
  IL_1B44: newobj 0x0A000089  // Avalonia.Markup.Xaml.MarkupExtensions.DynamicResourceExtension::.ctor
  IL_1B49: dup
  IL_1B4A: pop
  IL_1B4B: ldloc.0
  IL_1B4C: ldloc.0
  IL_1B4D: call 0x06001B28  // CompiledAvaloniaXaml.XamlIlHelpers::_____
  IL_1B52: stfld 0x0A00008A  // ::ProvideTargetProperty
  IL_1B57: callvirt 0x0A00008B  // Avalonia.Markup.Xaml.MarkupExtensions.DynamicResourceExtension::ProvideValue
  IL_1B5C: ldloc.0
  IL_1B5D: ldnull
  IL_1B5E: stfld 0x0A00008A  // ::ProvideTargetProperty
  IL_1B63: callvirt 0x0A00008C  // Avalonia.Styling.Setter::set_Value
  IL_1B68: ldloc.0
  IL_1B69: callvirt 0x0A00008D  // ::PopParent
  IL_1B6E: callvirt 0x0A00008E  // Avalonia.Styling.StyleBase::Add
  IL_1B73: dup
  IL_1B74: newobj 0x0A000086  // Avalonia.Styling.Setter::.ctor
  IL_1B79: dup
  IL_1B7A: stloc.s 4
  IL_1B7C: ldloc.0
  IL_1B7D: ldloc.s 4
  IL_1B7F: callvirt 0x0A000073  // ::PushParent
  IL_1B84: ldloc.s 4
  IL_1B86: dup
  IL_1B87: ldsfld 0x0A000093  // Avalonia.Controls.Primitives.TemplatedControl::BorderBrushProperty
  IL_1B8C: callvirt 0x0A000088  // Avalonia.Styling.Setter::set_Property
  IL_1B91: ldstr 0x700004B6  // "PanelBorderBrush"
  IL_1B96: newobj 0x0A000089  // Avalonia.Markup.Xaml.MarkupExtensions.DynamicResourceExtension::.ctor
  IL_1B9B: dup
  IL_1B9C: pop
  IL_1B9D: ldloc.0
  IL_1B9E: ldloc.0
  IL_1B9F: call 0x06001B28  // CompiledAvaloniaXaml.XamlIlHelpers::_____
  IL_1BA4: stfld 0x0A00008A  // ::ProvideTargetProperty
  IL_1BA9: callvirt 0x0A00008B  // Avalonia.Markup.Xaml.MarkupExtensions.DynamicResourceExtension::ProvideValue
  IL_1BAE: ldloc.0
  IL_1BAF: ldnull
  IL_1BB0: stfld 0x0A00008A  // ::ProvideTargetProperty
  IL_1BB5: callvirt 0x0A00008C  // Avalonia.Styling.Setter::set_Value
  IL_1BBA: ldloc.0
  IL_1BBB: callvirt 0x0A00008D  // ::PopParent
  IL_1BC0: callvirt 0x0A00008E  // Avalonia.Styling.StyleBase::Add
  IL_1BC5: dup
  IL_1BC6: newobj 0x0A000086  // Avalonia.Styling.Setter::.ctor
  IL_1BCB: dup
  IL_1BCC: dup
  IL_1BCD: ldsfld 0x0A0000A8  // Avalonia.Controls.Primitives.TemplatedControl::BorderThicknessProperty
  IL_1BD2: callvirt 0x0A000088  // Avalonia.Styling.Setter::set_Property
  IL_1BD7: ldc.r8 0x1.0000000000000p+0
  IL_1BE0: ldc.r8 0x1.0000000000000p+0
  IL_1BE9: ldc.r8 0x1.0000000000000p+0
  IL_1BF2: ldc.r8 0x1.0000000000000p+0
  IL_1BFB: newobj 0x0A000090  // Avalonia.Thickness::.ctor
  IL_1C00: box 0x0100001F  // Avalonia.Thickness
  IL_1C05: callvirt 0x0A00008C  // Avalonia.Styling.Setter::set_Value
  IL_1C0A: callvirt 0x0A00008E  // Avalonia.Styling.StyleBase::Add
  IL_1C0F: newobj 0x0A000086  // Avalonia.Styling.Setter::.ctor
  IL_1C14: dup
  IL_1C15: stloc.s 4
  IL_1C17: ldloc.0
  IL_1C18: ldloc.s 4
  IL_1C1A: callvirt 0x0A000073  // ::PushParent
  IL_1C1F: ldloc.s 4
  IL_1C21: dup
  IL_1C22: ldsfld 0x0A000087  // Avalonia.Layout.Layoutable::MinHeightProperty
  IL_1C27: callvirt 0x0A000088  // Avalonia.Styling.Setter::set_Property
  IL_1C2C: ldstr 0x70000374  // "ControlMinHeight"
  IL_1C31: newobj 0x0A000089  // Avalonia.Markup.Xaml.MarkupExtensions.DynamicResourceExtension::.ctor
  IL_1C36: dup
  IL_1C37: pop
  IL_1C38: ldloc.0
  IL_1C39: ldloc.0
  IL_1C3A: call 0x06001B28  // CompiledAvaloniaXaml.XamlIlHelpers::_____
  IL_1C3F: stfld 0x0A00008A  // ::ProvideTargetProperty
  IL_1C44: callvirt 0x0A00008B  // Avalonia.Markup.Xaml.MarkupExtensions.DynamicResourceExtension::ProvideValue
  IL_1C49: ldloc.0
  IL_1C4A: ldnull
  IL_1C4B: stfld 0x0A00008A  // ::ProvideTargetProperty
  IL_1C50: callvirt 0x0A00008C  // Avalonia.Styling.Setter::set_Value
  IL_1C55: ldloc.0
  IL_1C56: callvirt 0x0A00008D  // ::PopParent
  IL_1C5B: callvirt 0x0A00008E  // Avalonia.Styling.StyleBase::Add
  IL_1C60: ldloc.0
  IL_1C61: callvirt 0x0A00008D  // ::PopParent
  IL_1C66: callvirt 0x0A00007F  // Avalonia.Styling.Styles::Add
  IL_1C6B: dup
  IL_1C6C: callvirt 0x0A00007D  // Avalonia.Application::get_Styles
  IL_1C71: newobj 0x0A000082  // Avalonia.Styling.Style::.ctor
  IL_1C76: dup
  IL_1C77: stloc.3
  IL_1C78: ldloc.0
  IL_1C79: ldloc.3
  IL_1C7A: callvirt 0x0A000073  // ::PushParent
  IL_1C7F: ldloc.3
  IL_1C80: dup
  IL_1C81: ldnull
  IL_1C82: ldtoken 0x01000051  // Avalonia.Controls.ListBoxItem
  IL_1C87: call 0x0A000083  // System.Type::GetTypeFromHandle
  IL_1C8C: call 0x0A000084  // Avalonia.Styling.Selectors::OfType
  IL_1C91: ldstr 0x7000072E  // ":selected"
  IL_1C96: call 0x0A000096  // Avalonia.Styling.Selectors::Class
  IL_1C9B: call 0x0A000097  // Avalonia.Styling.Selectors::Template
  IL_1CA0: ldtoken 0x01000044  // Avalonia.Controls.Presenters.ContentPresenter
  IL_1CA5: call 0x0A000083  // System.Type::GetTypeFromHandle
  IL_1CAA: call 0x0A000084  // Avalonia.Styling.Selectors::OfType
  IL_1CAF: callvirt 0x0A000085  // Avalonia.Styling.Style::set_Selector
  IL_1CB4: dup
  IL_1CB5: newobj 0x0A000086  // Avalonia.Styling.Setter::.ctor
  IL_1CBA: dup
  IL_1CBB: stloc.s 4
  IL_1CBD: ldloc.0
  IL_1CBE: ldloc.s 4
  IL_1CC0: callvirt 0x0A000073  // ::PushParent
  IL_1CC5: ldloc.s 4
  IL_1CC7: dup
  IL_1CC8: ldsfld 0x0A000098  // Avalonia.Controls.Presenters.ContentPresenter::BackgroundProperty
  IL_1CCD: callvirt 0x0A000088  // Avalonia.Styling.Setter::set_Property
  IL_1CD2: ldstr 0x70000560  // "NavSelectedBrush"
  IL_1CD7: newobj 0x0A000089  // Avalonia.Markup.Xaml.MarkupExtensions.DynamicResourceExtension::.ctor
  IL_1CDC: dup
  IL_1CDD: pop
  IL_1CDE: ldloc.0
  IL_1CDF: ldloc.0
  IL_1CE0: call 0x06001B28  // CompiledAvaloniaXaml.XamlIlHelpers::_____
  IL_1CE5: stfld 0x0A00008A  // ::ProvideTargetProperty
  IL_1CEA: callvirt 0x0A00008B  // Avalonia.Markup.Xaml.MarkupExtensions.DynamicResourceExtension::ProvideValue
  IL_1CEF: ldloc.0
  IL_1CF0: ldnull
  IL_1CF1: stfld 0x0A00008A  // ::ProvideTargetProperty
  IL_1CF6: callvirt 0x0A00008C  // Avalonia.Styling.Setter::set_Value
  IL_1CFB: ldloc.0
  IL_1CFC: callvirt 0x0A00008D  // ::PopParent
  IL_1D01: callvirt 0x0A00008E  // Avalonia.Styling.StyleBase::Add
  IL_1D06: newobj 0x0A000086  // Avalonia.Styling.Setter::.ctor
  IL_1D0B: dup
  IL_1D0C: stloc.s 4
  IL_1D0E: ldloc.0
  IL_1D0F: ldloc.s 4
  IL_1D11: callvirt 0x0A000073  // ::PushParent
  IL_1D16: ldloc.s 4
  IL_1D18: dup
  IL_1D19: ldsfld 0x0A00009A  // Avalonia.Controls.Presenters.ContentPresenter::ForegroundProperty
  IL_1D1E: callvirt 0x0A000088  // Avalonia.Styling.Setter::set_Property
  IL_1D23: ldstr 0x700004D8  // "TextPrimaryBrush"
  IL_1D28: newobj 0x0A000089  // Avalonia.Markup.Xaml.MarkupExtensions.DynamicResourceExtension::.ctor
  IL_1D2D: dup
  IL_1D2E: pop
  IL_1D2F: ldloc.0
  IL_1D30: ldloc.0
  IL_1D31: call 0x06001B28  // CompiledAvaloniaXaml.XamlIlHelpers::_____
  IL_1D36: stfld 0x0A00008A  // ::ProvideTargetProperty
  IL_1D3B: callvirt 0x0A00008B  // Avalonia.Markup.Xaml.MarkupExtensions.DynamicResourceExtension::ProvideValue
  IL_1D40: ldloc.0
  IL_1D41: ldnull
  IL_1D42: stfld 0x0A00008A  // ::ProvideTargetProperty
  IL_1D47: callvirt 0x0A00008C  // Avalonia.Styling.Setter::set_Value
  IL_1D4C: ldloc.0
  IL_1D4D: callvirt 0x0A00008D  // ::PopParent
  IL_1D52: callvirt 0x0A00008E  // Avalonia.Styling.StyleBase::Add
  IL_1D57: ldloc.0
  IL_1D58: callvirt 0x0A00008D  // ::PopParent
  IL_1D5D: callvirt 0x0A00007F  // Avalonia.Styling.Styles::Add
  IL_1D62: callvirt 0x0A00007D  // Avalonia.Application::get_Styles
  IL_1D67: newobj 0x0A000082  // Avalonia.Styling.Style::.ctor
  IL_1D6C: dup
  IL_1D6D: stloc.3
  IL_1D6E: ldloc.0
  IL_1D6F: ldloc.3
  IL_1D70: callvirt 0x0A000073  // ::PushParent
  IL_1D75: ldloc.3
  IL_1D76: dup
  IL_1D77: ldnull
  IL_1D78: ldtoken 0x01000052  // Avalonia.Controls.CheckBox
  IL_1D7D: call 0x0A000083  // System.Type::GetTypeFromHandle
  IL_1D82: call 0x0A000084  // Avalonia.Styling.Selectors::OfType
  IL_1D87: callvirt 0x0A000085  // Avalonia.Styling.Style::set_Selector
  IL_1D8C: newobj 0x0A000086  // Avalonia.Styling.Setter::.ctor
  IL_1D91: dup
  IL_1D92: stloc.s 4
  IL_1D94: ldloc.0
  IL_1D95: ldloc.s 4
  IL_1D97: callvirt 0x0A000073  // ::PushParent
  IL_1D9C: ldloc.s 4
  IL_1D9E: dup
  IL_1D9F: ldsfld 0x0A000087  // Avalonia.Layout.Layoutable::MinHeightProperty
  IL_1DA4: callvirt 0x0A000088  // Avalonia.Styling.Setter::set_Property
  IL_1DA9: ldstr 0x70000374  // "ControlMinHeight"
  IL_1DAE: newobj 0x0A000089  // Avalonia.Markup.Xaml.MarkupExtensions.DynamicResourceExtension::.ctor
  IL_1DB3: dup
  IL_1DB4: pop
  IL_1DB5: ldloc.0
  IL_1DB6: ldloc.0
  IL_1DB7: call 0x06001B28  // CompiledAvaloniaXaml.XamlIlHelpers::_____
  IL_1DBC: stfld 0x0A00008A  // ::ProvideTargetProperty
  IL_1DC1: callvirt 0x0A00008B  // Avalonia.Markup.Xaml.MarkupExtensions.DynamicResourceExtension::ProvideValue
  IL_1DC6: ldloc.0
  IL_1DC7: ldnull
  IL_1DC8: stfld 0x0A00008A  // ::ProvideTargetProperty
  IL_1DCD: callvirt 0x0A00008C  // Avalonia.Styling.Setter::set_Value
  IL_1DD2: ldloc.0
  IL_1DD3: callvirt 0x0A00008D  // ::PopParent
  IL_1DD8: callvirt 0x0A00008E  // Avalonia.Styling.StyleBase::Add
  IL_1DDD: ldloc.0
  IL_1DDE: callvirt 0x0A00008D  // ::PopParent
  IL_1DE3: callvirt 0x0A00007F  // Avalonia.Styling.Styles::Add
  IL_1DE8: ldloc.0
  IL_1DE9: callvirt 0x0A00008D  // ::PopParent
  IL_1DEE: isinst 0x0100002C  // Avalonia.StyledElement
  IL_1DF3: dup
  IL_1DF4: stloc.s 5
  IL_1DF6: brfalse IL_1E08
  IL_1DFB: ldloc.s 5
  IL_1DFD: ldloc.0
  IL_1DFE: ldfld 0x0A0000A9  // ::AvaloniaNameScope
  IL_1E03: call 0x0A0000AA  // Avalonia.Controls.NameScope::SetNameScope
  IL_1E08: ldloc.0
  IL_1E09: ldfld 0x0A0000A9  // ::AvaloniaNameScope
  IL_1E0E: callvirt 0x0A0000AB  // Avalonia.Controls.INameScope::Complete
  IL_1E13: ret
.end

.method 0x06000098 RuinaModStudio.App::!XamlIlPopulateTrampoline
.header 0x2 8 0x0
  IL_0000: ldsfld 0x0400001B  // RuinaModStudio.App::!XamlIlPopulateOverride
  IL_0005: brfalse IL_0016
  IL_000A: ldsfld 0x0400001B  // RuinaModStudio.App::!XamlIlPopulateOverride
  IL_000F: ldarg.0
  IL_0010: call 0x0A0000AC  // ::Invoke
  IL_0015: ret
  IL_0016: nop
  IL_0017: ldnull
  IL_0018: call 0x0A000080  // Avalonia.Markup.Xaml.XamlIl.Runtime.XamlIlRuntimeHelpers::CreateRootServiceProviderV3
  IL_001D: ldarg.0
  IL_001E: call 0x06000097  // RuinaModStudio.App::!XamlIlPopulate
  IL_0023: ret
.end

.method 0x06000099 <>c__DisplayClass11_0::.ctor
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x0A000008  // System.Object::.ctor
  IL_0006: ret
.end

.method 0x0600009A <>c__DisplayClass11_0::<OnFrameworkInitializationCompleted>b__0
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x0400001C  // <>c__DisplayClass11_0::window
  IL_0006: callvirt 0x060002D9  // RuinaModStudio.Views.MainWindow::ShowStartupRecovery
  IL_000B: ret
.end

.method 0x0600009B _::Build_1
.header 0x3013 3 0x1100000f
  IL_0000: ldarg.0
  IL_0001: call 0x0600009C  // _::CreateContext
  IL_0006: stloc.0
  IL_0007: newobj 0x0A0000AE  // Avalonia.Media.SolidColorBrush::.ctor
  IL_000C: dup
  IL_000D: ldc.i4 -723206
  IL_0012: call 0x0A0000AF  // Avalonia.Media.Color::FromUInt32
  IL_0017: callvirt 0x0A0000B0  // Avalonia.Media.SolidColorBrush::set_Color
  IL_001C: ret
.end

.method 0x0600009C _::CreateContext
.header 0x3013 5 0x11000010
  IL_0000: ldarg.0
  IL_0001: ldc.i4.1
  IL_0002: newarr 0x01000001  // System.Object
  IL_0007: dup
  IL_0008: ldc.i4.0
  IL_0009: ldsfld 0x04001717  // NamespaceInfo:/App.axaml::Singleton
  IL_000E: castclass 0x01000001  // System.Object
  IL_0013: stelem.ref
  IL_0014: ldstr 0x700003DC  // "avares://RuinaModStudio/App.axaml"
  IL_0019: newobj 0x0A000070  // ::.ctor
  IL_001E: stloc.0
  IL_001F: ldarg.0
  IL_0020: brfalse IL_0054
  IL_0025: ldarg.0
  IL_0026: ldtoken 0x01000057  // Avalonia.Markup.Xaml.IRootObjectProvider
  IL_002B: call 0x0A000083  // System.Type::GetTypeFromHandle
  IL_0030: callvirt 0x0A0000B1  // System.IServiceProvider::GetService
  IL_0035: stloc.1
  IL_0036: ldloc.1
  IL_0037: brfalse IL_0054
  IL_003C: ldloc.1
  IL_003D: castclass 0x01000057  // Avalonia.Markup.Xaml.IRootObjectProvider
  IL_0042: callvirt 0x0A0000B2  // Avalonia.Markup.Xaml.IRootObjectProvider::get_RootObject
  IL_0047: stloc.1
  IL_0048: ldloc.0
  IL_0049: ldloc.1
  IL_004A: castclass 0x0200000C  // RuinaModStudio.App
  IL_004F: stfld 0x0A000071  // ::RootObject
  IL_0054: ldloc.0
  IL_0055: ret
.end

.method 0x0600009D _::Build_2
.header 0x3013 3 0x1100000f
  IL_0000: ldarg.0
  IL_0001: call 0x0600009C  // _::CreateContext
  IL_0006: stloc.0
  IL_0007: newobj 0x0A0000AE  // Avalonia.Media.SolidColorBrush::.ctor
  IL_000C: dup
  IL_000D: ldc.i4.m1
  IL_000E: call 0x0A0000AF  // Avalonia.Media.Color::FromUInt32
  IL_0013: callvirt 0x0A0000B0  // Avalonia.Media.SolidColorBrush::set_Color
  IL_0018: ret
.end

.method 0x0600009E _::Build_3
.header 0x3013 3 0x1100000f
  IL_0000: ldarg.0
  IL_0001: call 0x0600009C  // _::CreateContext
  IL_0006: stloc.0
  IL_0007: newobj 0x0A0000AE  // Avalonia.Media.SolidColorBrush::.ctor
  IL_000C: dup
  IL_000D: ldc.i4.m1
  IL_000E: call 0x0A0000AF  // Avalonia.Media.Color::FromUInt32
  IL_0013: callvirt 0x0A0000B0  // Avalonia.Media.SolidColorBrush::set_Color
  IL_0018: ret
.end

.method 0x0600009F _::Build_4
.header 0x3013 3 0x1100000f
  IL_0000: ldarg.0
  IL_0001: call 0x0600009C  // _::CreateContext
  IL_0006: stloc.0
  IL_0007: newobj 0x0A0000AE  // Avalonia.Media.SolidColorBrush::.ctor
  IL_000C: dup
  IL_000D: ldc.i4.m1
  IL_000E: call 0x0A0000AF  // Avalonia.Media.Color::FromUInt32
  IL_0013: callvirt 0x0A0000B0  // Avalonia.Media.SolidColorBrush::set_Color
  IL_0018: ret
.end

.method 0x060000A0 _::Build_5
.header 0x3013 3 0x1100000f
  IL_0000: ldarg.0
  IL_0001: call 0x0600009C  // _::CreateContext
  IL_0006: stloc.0
  IL_0007: newobj 0x0A0000AE  // Avalonia.Media.SolidColorBrush::.ctor
  IL_000C: dup
  IL_000D: ldc.i4 -1183241
  IL_0012: call 0x0A0000AF  // Avalonia.Media.Color::FromUInt32
  IL_0017: callvirt 0x0A0000B0  // Avalonia.Media.SolidColorBrush::set_Color
  IL_001C: ret
.end

.method 0x060000A1 _::Build_6
.header 0x3013 3 0x1100000f
  IL_0000: ldarg.0
  IL_0001: call 0x0600009C  // _::CreateContext
  IL_0006: stloc.0
  IL_0007: newobj 0x0A0000AE  // Avalonia.Media.SolidColorBrush::.ctor
  IL_000C: dup
  IL_000D: ldc.i4 -2300947
  IL_0012: call 0x0A0000AF  // Avalonia.Media.Color::FromUInt32
  IL_0017: callvirt 0x0A0000B0  // Avalonia.Media.SolidColorBrush::set_Color
  IL_001C: ret
.end

.method 0x060000A2 _::Build_7
.header 0x3013 3 0x1100000f
  IL_0000: ldarg.0
  IL_0001: call 0x0600009C  // _::CreateContext
  IL_0006: stloc.0
  IL_0007: newobj 0x0A0000AE  // Avalonia.Media.SolidColorBrush::.ctor
  IL_000C: dup
  IL_000D: ldc.i4 -15195600
  IL_0012: call 0x0A0000AF  // Avalonia.Media.Color::FromUInt32
  IL_0017: callvirt 0x0A0000B0  // Avalonia.Media.SolidColorBrush::set_Color
  IL_001C: ret
.end

.method 0x060000A3 _::Build_8
.header 0x3013 3 0x1100000f
  IL_0000: ldarg.0
  IL_0001: call 0x0600009C  // _::CreateContext
  IL_0006: stloc.0
  IL_0007: newobj 0x0A0000AE  // Avalonia.Media.SolidColorBrush::.ctor
  IL_000C: dup
  IL_000D: ldc.i4 -10193781
  IL_0012: call 0x0A0000AF  // Avalonia.Media.Color::FromUInt32
  IL_0017: callvirt 0x0A0000B0  // Avalonia.Media.SolidColorBrush::set_Color
  IL_001C: ret
.end

.method 0x060000A4 _::Build_9
.header 0x3013 3 0x1100000f
  IL_0000: ldarg.0
  IL_0001: call 0x0600009C  // _::CreateContext
  IL_0006: stloc.0
  IL_0007: newobj 0x0A0000AE  // Avalonia.Media.SolidColorBrush::.ctor
  IL_000C: dup
  IL_000D: ldc.i4 -8220509
  IL_0012: call 0x0A0000AF  // Avalonia.Media.Color::FromUInt32
  IL_0017: callvirt 0x0A0000B0  // Avalonia.Media.SolidColorBrush::set_Color
  IL_001C: ret
.end

.method 0x060000A5 _::Build_10
.header 0x3013 3 0x1100000f
  IL_0000: ldarg.0
  IL_0001: call 0x0600009C  // _::CreateContext
  IL_0006: stloc.0
  IL_0007: newobj 0x0A0000AE  // Avalonia.Media.SolidColorBrush::.ctor
  IL_000C: dup
  IL_000D: ldc.i4 -1511947
  IL_0012: call 0x0A0000AF  // Avalonia.Media.Color::FromUInt32
  IL_0017: callvirt 0x0A0000B0  // Avalonia.Media.SolidColorBrush::set_Color
  IL_001C: ret
.end

.method 0x060000A6 _::Build_11
.header 0x3013 3 0x1100000f
  IL_0000: ldarg.0
  IL_0001: call 0x0600009C  // _::CreateContext
  IL_0006: stloc.0
  IL_0007: newobj 0x0A0000AE  // Avalonia.Media.SolidColorBrush::.ctor
  IL_000C: dup
  IL_000D: ldc.i4 -1774861
  IL_0012: call 0x0A0000AF  // Avalonia.Media.Color::FromUInt32
  IL_0017: callvirt 0x0A0000B0  // Avalonia.Media.SolidColorBrush::set_Color
  IL_001C: ret
.end

.method 0x060000A7 _::Build_12
.header 0x3013 3 0x1100000f
  IL_0000: ldarg.0
  IL_0001: call 0x0600009C  // _::CreateContext
  IL_0006: stloc.0
  IL_0007: newobj 0x0A0000AE  // Avalonia.Media.SolidColorBrush::.ctor
  IL_000C: dup
  IL_000D: ldc.i4 -1577482
  IL_0012: call 0x0A0000AF  // Avalonia.Media.Color::FromUInt32
  IL_0017: callvirt 0x0A0000B0  // Avalonia.Media.SolidColorBrush::set_Color
  IL_001C: ret
.end

.method 0x060000A8 _::Build_13
.header 0x3013 3 0x1100000f
  IL_0000: ldarg.0
  IL_0001: call 0x0600009C  // _::CreateContext
  IL_0006: stloc.0
  IL_0007: newobj 0x0A0000AE  // Avalonia.Media.SolidColorBrush::.ctor
  IL_000C: dup
  IL_000D: ldc.i4 -2629394
  IL_0012: call 0x0A0000AF  // Avalonia.Media.Color::FromUInt32
  IL_0017: callvirt 0x0A0000B0  // Avalonia.Media.SolidColorBrush::set_Color
  IL_001C: ret
.end

.method 0x060000A9 _::Build_14
.header 0x3013 3 0x1100000f
  IL_0000: ldarg.0
  IL_0001: call 0x0600009C  // _::CreateContext
  IL_0006: stloc.0
  IL_0007: newobj 0x0A0000AE  // Avalonia.Media.SolidColorBrush::.ctor
  IL_000C: dup
  IL_000D: ldc.i4 -2300431
  IL_0012: call 0x0A0000AF  // Avalonia.Media.Color::FromUInt32
  IL_0017: callvirt 0x0A0000B0  // Avalonia.Media.SolidColorBrush::set_Color
  IL_001C: ret
.end

.method 0x060000AA _::Build_15
.header 0x3013 3 0x1100000f
  IL_0000: ldarg.0
  IL_0001: call 0x0600009C  // _::CreateContext
  IL_0006: stloc.0
  IL_0007: newobj 0x0A0000AE  // Avalonia.Media.SolidColorBrush::.ctor
  IL_000C: dup
  IL_000D: ldc.i4 -2231066
  IL_0012: call 0x0A0000AF  // Avalonia.Media.Color::FromUInt32
  IL_0017: callvirt 0x0A0000B0  // Avalonia.Media.SolidColorBrush::set_Color
  IL_001C: ret
.end

.method 0x060000AB _::Build_16
.header 0x3013 3 0x1100000f
  IL_0000: ldarg.0
  IL_0001: call 0x0600009C  // _::CreateContext
  IL_0006: stloc.0
  IL_0007: newobj 0x0A0000AE  // Avalonia.Media.SolidColorBrush::.ctor
  IL_000C: dup
  IL_000D: ldc.i4 -15244486
  IL_0012: call 0x0A0000AF  // Avalonia.Media.Color::FromUInt32
  IL_0017: callvirt 0x0A0000B0  // Avalonia.Media.SolidColorBrush::set_Color
  IL_001C: ret
.end

.method 0x060000AC _::Build_17
.header 0x3013 3 0x1100000f
  IL_0000: ldarg.0
  IL_0001: call 0x0600009C  // _::CreateContext
  IL_0006: stloc.0
  IL_0007: newobj 0x0A0000AE  // Avalonia.Media.SolidColorBrush::.ctor
  IL_000C: dup
  IL_000D: ldc.i4 -9338730
  IL_0012: call 0x0A0000AF  // Avalonia.Media.Color::FromUInt32
  IL_0017: callvirt 0x0A0000B0  // Avalonia.Media.SolidColorBrush::set_Color
  IL_001C: ret
.end

.method 0x060000AD _::Build_18
.header 0x3013 3 0x1100000f
  IL_0000: ldarg.0
  IL_0001: call 0x0600009C  // _::CreateContext
  IL_0006: stloc.0
  IL_0007: newobj 0x0A0000AE  // Avalonia.Media.SolidColorBrush::.ctor
  IL_000C: dup
  IL_000D: ldc.i4 -15592684
  IL_0012: call 0x0A0000AF  // Avalonia.Media.Color::FromUInt32
  IL_0017: callvirt 0x0A0000B0  // Avalonia.Media.SolidColorBrush::set_Color
  IL_001C: ret
.end

.method 0x060000AE _::Build_19
.header 0x3013 3 0x1100000f
  IL_0000: ldarg.0
  IL_0001: call 0x0600009C  // _::CreateContext
  IL_0006: stloc.0
  IL_0007: newobj 0x0A0000AE  // Avalonia.Media.SolidColorBrush::.ctor
  IL_000C: dup
  IL_000D: ldc.i4 -15197926
  IL_0012: call 0x0A0000AF  // Avalonia.Media.Color::FromUInt32
  IL_0017: callvirt 0x0A0000B0  // Avalonia.Media.SolidColorBrush::set_Color
  IL_001C: ret
.end

.method 0x060000AF _::Build_20
.header 0x3013 3 0x1100000f
  IL_0000: ldarg.0
  IL_0001: call 0x0600009C  // _::CreateContext
  IL_0006: stloc.0
  IL_0007: newobj 0x0A0000AE  // Avalonia.Media.SolidColorBrush::.ctor
  IL_000C: dup
  IL_000D: ldc.i4 -15197926
  IL_0012: call 0x0A0000AF  // Avalonia.Media.Color::FromUInt32
  IL_0017: callvirt 0x0A0000B0  // Avalonia.Media.SolidColorBrush::set_Color
  IL_001C: ret
.end

.method 0x060000B0 _::Build_21
.header 0x3013 3 0x1100000f
  IL_0000: ldarg.0
  IL_0001: call 0x0600009C  // _::CreateContext
  IL_0006: stloc.0
  IL_0007: newobj 0x0A0000AE  // Avalonia.Media.SolidColorBrush::.ctor
  IL_000C: dup
  IL_000D: ldc.i4 -14868960
  IL_0012: call 0x0A0000AF  // Avalonia.Media.Color::FromUInt32
  IL_0017: callvirt 0x0A0000B0  // Avalonia.Media.SolidColorBrush::set_Color
  IL_001C: ret
.end

.method 0x060000B1 _::Build_22
.header 0x3013 3 0x1100000f
  IL_0000: ldarg.0
  IL_0001: call 0x0600009C  // _::CreateContext
  IL_0006: stloc.0
  IL_0007: newobj 0x0A0000AE  // Avalonia.Media.SolidColorBrush::.ctor
  IL_000C: dup
  IL_000D: ldc.i4 -14408409
  IL_0012: call 0x0A0000AF  // Avalonia.Media.Color::FromUInt32
  IL_0017: callvirt 0x0A0000B0  // Avalonia.Media.SolidColorBrush::set_Color
  IL_001C: ret
.end

.method 0x060000B2 _::Build_23
.header 0x3013 3 0x1100000f
  IL_0000: ldarg.0
  IL_0001: call 0x0600009C  // _::CreateContext
  IL_0006: stloc.0
  IL_0007: newobj 0x0A0000AE  // Avalonia.Media.SolidColorBrush::.ctor
  IL_000C: dup
  IL_000D: ldc.i4 -13092550
  IL_0012: call 0x0A0000AF  // Avalonia.Media.Color::FromUInt32
  IL_0017: callvirt 0x0A0000B0  // Avalonia.Media.SolidColorBrush::set_Color
  IL_001C: ret
.end

.method 0x060000B3 _::Build_24
.header 0x3013 3 0x1100000f
  IL_0000: ldarg.0
  IL_0001: call 0x0600009C  // _::CreateContext
  IL_0006: stloc.0
  IL_0007: newobj 0x0A0000AE  // Avalonia.Media.SolidColorBrush::.ctor
  IL_000C: dup
  IL_000D: ldc.i4 -922139
  IL_0012: call 0x0A0000AF  // Avalonia.Media.Color::FromUInt32
  IL_0017: callvirt 0x0A0000B0  // Avalonia.Media.SolidColorBrush::set_Color
  IL_001C: ret
.end

.method 0x060000B4 _::Build_25
.header 0x3013 3 0x1100000f
  IL_0000: ldarg.0
  IL_0001: call 0x0600009C  // _::CreateContext
  IL_0006: stloc.0
  IL_0007: newobj 0x0A0000AE  // Avalonia.Media.SolidColorBrush::.ctor
  IL_000C: dup
  IL_000D: ldc.i4 -4343117
  IL_0012: call 0x0A0000AF  // Avalonia.Media.Color::FromUInt32
  IL_0017: callvirt 0x0A0000B0  // Avalonia.Media.SolidColorBrush::set_Color
  IL_001C: ret
.end

.method 0x060000B5 _::Build_26
.header 0x3013 3 0x1100000f
  IL_0000: ldarg.0
  IL_0001: call 0x0600009C  // _::CreateContext
  IL_0006: stloc.0
  IL_0007: newobj 0x0A0000AE  // Avalonia.Media.SolidColorBrush::.ctor
  IL_000C: dup
  IL_000D: ldc.i4 -6974064
  IL_0012: call 0x0A0000AF  // Avalonia.Media.Color::FromUInt32
  IL_0017: callvirt 0x0A0000B0  // Avalonia.Media.SolidColorBrush::set_Color
  IL_001C: ret
.end

.method 0x060000B6 _::Build_27
.header 0x3013 3 0x1100000f
  IL_0000: ldarg.0
  IL_0001: call 0x0600009C  // _::CreateContext
  IL_0006: stloc.0
  IL_0007: newobj 0x0A0000AE  // Avalonia.Media.SolidColorBrush::.ctor
  IL_000C: dup
  IL_000D: ldc.i4 -14079444
  IL_0012: call 0x0A0000AF  // Avalonia.Media.Color::FromUInt32
  IL_0017: callvirt 0x0A0000B0  // Avalonia.Media.SolidColorBrush::set_Color
  IL_001C: ret
.end

.method 0x060000B7 _::Build_28
.header 0x3013 3 0x1100000f
  IL_0000: ldarg.0
  IL_0001: call 0x0600009C  // _::CreateContext
  IL_0006: stloc.0
  IL_0007: newobj 0x0A0000AE  // Avalonia.Media.SolidColorBrush::.ctor
  IL_000C: dup
  IL_000D: ldc.i4 -13029085
  IL_0012: call 0x0A0000AF  // Avalonia.Media.Color::FromUInt32
  IL_0017: callvirt 0x0A0000B0  // Avalonia.Media.SolidColorBrush::set_Color
  IL_001C: ret
.end

.method 0x060000B8 _::Build_29
.header 0x3013 3 0x1100000f
  IL_0000: ldarg.0
  IL_0001: call 0x0600009C  // _::CreateContext
  IL_0006: stloc.0
  IL_0007: newobj 0x0A0000AE  // Avalonia.Media.SolidColorBrush::.ctor
  IL_000C: dup
  IL_000D: ldc.i4 -14997190
  IL_0012: call 0x0A0000AF  // Avalonia.Media.Color::FromUInt32
  IL_0017: callvirt 0x0A0000B0  // Avalonia.Media.SolidColorBrush::set_Color
  IL_001C: ret
.end

.method 0x060000B9 _::Build_30
.header 0x3013 3 0x1100000f
  IL_0000: ldarg.0
  IL_0001: call 0x0600009C  // _::CreateContext
  IL_0006: stloc.0
  IL_0007: newobj 0x0A0000AE  // Avalonia.Media.SolidColorBrush::.ctor
  IL_000C: dup
  IL_000D: ldc.i4 -14338485
  IL_0012: call 0x0A0000AF  // Avalonia.Media.Color::FromUInt32
  IL_0017: callvirt 0x0A0000B0  // Avalonia.Media.SolidColorBrush::set_Color
  IL_001C: ret
.end

.method 0x060000BA _::Build_31
.header 0x3013 3 0x1100000f
  IL_0000: ldarg.0
  IL_0001: call 0x0600009C  // _::CreateContext
  IL_0006: stloc.0
  IL_0007: newobj 0x0A0000AE  // Avalonia.Media.SolidColorBrush::.ctor
  IL_000C: dup
  IL_000D: ldc.i4 -13417382
  IL_0012: call 0x0A0000AF  // Avalonia.Media.Color::FromUInt32
  IL_0017: callvirt 0x0A0000B0  // Avalonia.Media.SolidColorBrush::set_Color
  IL_001C: ret
.end

.method 0x060000BB _::Build_32
.header 0x3013 3 0x1100000f
  IL_0000: ldarg.0
  IL_0001: call 0x0600009C  // _::CreateContext
  IL_0006: stloc.0
  IL_0007: newobj 0x0A0000AE  // Avalonia.Media.SolidColorBrush::.ctor
  IL_000C: dup
  IL_000D: ldc.i4 -14333382
  IL_0012: call 0x0A0000AF  // Avalonia.Media.Color::FromUInt32
  IL_0017: callvirt 0x0A0000B0  // Avalonia.Media.SolidColorBrush::set_Color
  IL_001C: ret
.end

.method 0x060000BC _::Build_33
.header 0x3013 3 0x1100000f
  IL_0000: ldarg.0
  IL_0001: call 0x0600009C  // _::CreateContext
  IL_0006: stloc.0
  IL_0007: newobj 0x0A0000AE  // Avalonia.Media.SolidColorBrush::.ctor
  IL_000C: dup
  IL_000D: ldc.i4 -6627146
  IL_0012: call 0x0A0000AF  // Avalonia.Media.Color::FromUInt32
  IL_0017: callvirt 0x0A0000B0  // Avalonia.Media.SolidColorBrush::set_Color
  IL_001C: ret
.end

.method 0x060000BD _::Build_34
.header 0x3013 3 0x1100000f
  IL_0000: ldarg.0
  IL_0001: call 0x0600009C  // _::CreateContext
  IL_0006: stloc.0
  IL_0007: newobj 0x0A0000AE  // Avalonia.Media.SolidColorBrush::.ctor
  IL_000C: dup
  IL_000D: ldc.i4 -4874378
  IL_0012: call 0x0A0000AF  // Avalonia.Media.Color::FromUInt32
  IL_0017: callvirt 0x0A0000B0  // Avalonia.Media.SolidColorBrush::set_Color
  IL_001C: ret
.end

.method 0x060000BE _::Build_35
.header 0x3013 3 0x1100000f
  IL_0000: ldarg.0
  IL_0001: call 0x0600009C  // _::CreateContext
  IL_0006: stloc.0
  IL_0007: newobj 0x0A0000AE  // Avalonia.Media.SolidColorBrush::.ctor
  IL_000C: dup
  IL_000D: ldc.i4 -680437
  IL_0012: call 0x0A0000AF  // Avalonia.Media.Color::FromUInt32
  IL_0017: callvirt 0x0A0000B0  // Avalonia.Media.SolidColorBrush::set_Color
  IL_001C: ret
.end

.method 0x060000BF _::Build_36
.header 0x3013 3 0x1100000f
  IL_0000: ldarg.0
  IL_0001: call 0x0600009C  // _::CreateContext
  IL_0006: stloc.0
  IL_0007: newobj 0x0A0000AE  // Avalonia.Media.SolidColorBrush::.ctor
  IL_000C: dup
  IL_000D: ldc.i4 -15263457
  IL_0012: call 0x0A0000AF  // Avalonia.Media.Color::FromUInt32
  IL_0017: callvirt 0x0A0000B0  // Avalonia.Media.SolidColorBrush::set_Color
  IL_001C: ret
.end
