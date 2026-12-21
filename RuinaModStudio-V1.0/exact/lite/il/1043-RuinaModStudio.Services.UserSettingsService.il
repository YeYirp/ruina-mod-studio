
.method 0x060018F5 RuinaModStudio.Services.UserSettingsService::get_SettingsPath
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x040015EC  // RuinaModStudio.Services.UserSettingsService::_directory
  IL_0006: ldstr 0x7002892C  // "settings.json"
  IL_000B: call 0x0A00010B  // System.IO.Path::Combine
  IL_0010: ret
.end

.method 0x060018F6 RuinaModStudio.Services.UserSettingsService::.ctor
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x060018F0  // RuinaModStudio.Services.UserDataFile::get_StudioDirectory
  IL_0006: call 0x060018F7  // RuinaModStudio.Services.UserSettingsService::.ctor
  IL_000B: call 0x060018F3  // RuinaModStudio.Services.UserDataFile::MigrateLegacyOnce
  IL_0010: ret
.end

.method 0x060018F7 RuinaModStudio.Services.UserSettingsService::.ctor
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x0A000008  // System.Object::.ctor
  IL_0006: ldarg.0
  IL_0007: ldarg.1
  IL_0008: call 0x0A0000DA  // System.IO.Path::GetFullPath
  IL_000D: stfld 0x040015EC  // RuinaModStudio.Services.UserSettingsService::_directory
  IL_0012: ret
.end

.method 0x060018F8 RuinaModStudio.Services.UserSettingsService::Load
.header 0x301b 4 0x11000552
  IL_0000: ldarg.0
  IL_0001: call 0x060018F5  // RuinaModStudio.Services.UserSettingsService::get_SettingsPath
  IL_0006: call 0x0A0002AC  // System.IO.File::Exists
  IL_000B: brtrue.s IL_0039
  IL_000D: newobj 0x06001AE9  // RuinaModStudio.Models.UserSettings::.ctor
  IL_0012: dup
  IL_0013: ldsfld 0x04001352  // RuinaModStudio.Services.FeatureCatalog::Profiles
  IL_0018: ldstr 0x7000277C  // "新手"
  IL_001D: callvirt 0x0A000287  // ::get_Item
  IL_0022: call 0x2B000036  // System.Linq.Enumerable::ToList
  IL_0027: callvirt 0x06001AB4  // RuinaModStudio.Models.UserSettings::set_DisabledFeatures
  IL_002C: dup
  IL_002D: ldc.i4.1
  IL_002E: callvirt 0x06001ADE  // RuinaModStudio.Models.UserSettings::set_OfferProfiles
  IL_0033: stloc.2
  IL_0034: leave IL_011E
  IL_0039: ldarg.0
  IL_003A: call 0x060018F5  // RuinaModStudio.Services.UserSettingsService::get_SettingsPath
  IL_003F: call 0x0A0002FD  // System.IO.File::OpenRead
  IL_0044: stloc.0
  IL_0045: ldloc.0
  IL_0046: callvirt 0x0A0008D5  // System.IO.Stream::get_Length
  IL_004B: ldc.i4 1048576
  IL_0050: conv.i8
  IL_0051: ble.s IL_005E
  IL_0053: newobj 0x06001AE9  // RuinaModStudio.Models.UserSettings::.ctor
  IL_0058: stloc.2
  IL_0059: leave IL_011E
  IL_005E: ldloc.0
  IL_005F: ldnull
  IL_0060: call 0x2B0005CF  // System.Text.Json.JsonSerializer::Deserialize
  IL_0065: dup
  IL_0066: brtrue.s IL_006E
  IL_0068: pop
  IL_0069: newobj 0x06001AE9  // RuinaModStudio.Models.UserSettings::.ctor
  IL_006E: stloc.1
  IL_006F: ldloc.1
  IL_0070: call 0x060018F9  // RuinaModStudio.Services.UserSettingsService::Normalize
  IL_0075: ldloc.1
  IL_0076: call 0x060012B6  // RuinaModStudio.Services.FeatureCatalog::DetectNew
  IL_007B: ldloc.1
  IL_007C: ldarg.0
  IL_007D: ldloc.1
  IL_007E: callvirt 0x06001AD9  // RuinaModStudio.Models.UserSettings::get_LastProjectPath
  IL_0083: call 0x060018FA  // RuinaModStudio.Services.UserSettingsService::Expand
  IL_0088: callvirt 0x06001ADA  // RuinaModStudio.Models.UserSettings::set_LastProjectPath
  IL_008D: ldloc.1
  IL_008E: ldloc.1
  IL_008F: callvirt 0x06001ADB  // RuinaModStudio.Models.UserSettings::get_RecentProjects
  IL_0094: ldarg.0
  IL_0095: ldftn 0x060018FA  // RuinaModStudio.Services.UserSettingsService::Expand
  IL_009B: newobj 0x0A0001F0  // ::.ctor
  IL_00A0: call 0x2B00002F  // System.Linq.Enumerable::Select
  IL_00A5: ldsfld 0x040015F2  // <>c::<>9__5_0
  IL_00AA: dup
  IL_00AB: brtrue.s IL_00C4
  IL_00AD: pop
  IL_00AE: ldsfld 0x040015F1  // <>c::<>9
  IL_00B3: ldftn 0x0600192F  // <>c::<Load>b__5_0
  IL_00B9: newobj 0x0A0000B3  // ::.ctor
  IL_00BE: dup
  IL_00BF: stsfld 0x040015F2  // <>c::<>9__5_0
  IL_00C4: call 0x2B000002  // System.Linq.Enumerable::Where
  IL_00C9: call 0x2B000036  // System.Linq.Enumerable::ToList
  IL_00CE: callvirt 0x06001ADC  // RuinaModStudio.Models.UserSettings::set_RecentProjects
  IL_00D3: ldloc.1
  IL_00D4: stloc.2
  IL_00D5: leave.s IL_011E
  IL_00D7: ldloc.0
  IL_00D8: brfalse.s IL_00E0
  IL_00DA: ldloc.0
  IL_00DB: callvirt 0x0A00005F  // System.IDisposable::Dispose
  IL_00E0: endfinally
  IL_00E1: isinst 0x01000059  // System.Exception
  IL_00E6: dup
  IL_00E7: brtrue.s IL_00ED
  IL_00E9: pop
  IL_00EA: ldc.i4.0
  IL_00EB: br.s IL_0113
  IL_00ED: stloc.3
  IL_00EE: ldloc.3
  IL_00EF: isinst 0x01000134  // System.IO.IOException
  IL_00F4: brtrue.s IL_0106
  IL_00F6: ldloc.3
  IL_00F7: isinst 0x01000149  // System.UnauthorizedAccessException
  IL_00FC: brtrue.s IL_0106
  IL_00FE: ldloc.3
  IL_00FF: isinst 0x010001CA  // System.Text.Json.JsonException
  IL_0104: brfalse.s IL_010B
  IL_0106: ldc.i4.1
  IL_0107: stloc.s 4
  IL_0109: br.s IL_010E
  IL_010B: ldc.i4.0
  IL_010C: stloc.s 4
  IL_010E: ldloc.s 4
  IL_0110: ldc.i4.0
  IL_0111: cgt.un
  IL_0113: endfilter
  IL_0115: pop
  IL_0116: newobj 0x06001AE9  // RuinaModStudio.Models.UserSettings::.ctor
  IL_011B: stloc.2
  IL_011C: leave.s IL_011E
  IL_011E: ldloc.2
  IL_011F: ret
.eh.small 2 69 146 215 10 0
.eh.small 1 0 225 277 9 225
.end

.method 0x060018F9 RuinaModStudio.Services.UserSettingsService::Normalize
.header 0x3013 4 0x11000553
  IL_0000: ldarg.0
  IL_0001: callvirt 0x06001AB5  // RuinaModStudio.Models.UserSettings::get_Theme
  IL_0006: stloc.0
  IL_0007: ldloc.0
  IL_0008: ldstr 0x70000246  // "Light"
  IL_000D: call 0x0A000062  // System.String::op_Equality
  IL_0012: brtrue.s IL_002E
  IL_0014: ldloc.0
  IL_0015: ldstr 0x70000252  // "Dark"
  IL_001A: call 0x0A000062  // System.String::op_Equality
  IL_001F: brtrue.s IL_002E
  IL_0021: ldloc.0
  IL_0022: ldstr 0x7000DB40  // "System"
  IL_0027: call 0x0A000062  // System.String::op_Equality
  IL_002C: brfalse.s IL_0032
  IL_002E: ldc.i4.1
  IL_002F: stloc.1
  IL_0030: br.s IL_0034
  IL_0032: ldc.i4.0
  IL_0033: stloc.1
  IL_0034: ldloc.1
  IL_0035: brtrue.s IL_0042
  IL_0037: ldarg.0
  IL_0038: ldstr 0x7000DB40  // "System"
  IL_003D: callvirt 0x06001AB6  // RuinaModStudio.Models.UserSettings::set_Theme
  IL_0042: ldarg.0
  IL_0043: callvirt 0x06001AB7  // RuinaModStudio.Models.UserSettings::get_Accent
  IL_0048: stloc.0
  IL_0049: ldloc.0
  IL_004A: ldstr 0x7000DB68  // "Gold"
  IL_004F: call 0x0A000062  // System.String::op_Equality
  IL_0054: brtrue.s IL_008A
  IL_0056: ldloc.0
  IL_0057: ldstr 0x7000025C  // "Blue"
  IL_005C: call 0x0A000062  // System.String::op_Equality
  IL_0061: brtrue.s IL_008A
  IL_0063: ldloc.0
  IL_0064: ldstr 0x70000266  // "Purple"
  IL_0069: call 0x0A000062  // System.String::op_Equality
  IL_006E: brtrue.s IL_008A
  IL_0070: ldloc.0
  IL_0071: ldstr 0x70000274  // "Green"
  IL_0076: call 0x0A000062  // System.String::op_Equality
  IL_007B: brtrue.s IL_008A
  IL_007D: ldloc.0
  IL_007E: ldstr 0x70000280  // "Rose"
  IL_0083: call 0x0A000062  // System.String::op_Equality
  IL_0088: brfalse.s IL_008E
  IL_008A: ldc.i4.1
  IL_008B: stloc.1
  IL_008C: br.s IL_0090
  IL_008E: ldc.i4.0
  IL_008F: stloc.1
  IL_0090: ldloc.1
  IL_0091: brtrue.s IL_009E
  IL_0093: ldarg.0
  IL_0094: ldstr 0x7000DB68  // "Gold"
  IL_0099: callvirt 0x06001AB8  // RuinaModStudio.Models.UserSettings::set_Accent
  IL_009E: ldarg.0
  IL_009F: callvirt 0x06001AB9  // RuinaModStudio.Models.UserSettings::get_Density
  IL_00A4: stloc.0
  IL_00A5: ldloc.0
  IL_00A6: ldstr 0x70000396  // "Compact"
  IL_00AB: call 0x0A000062  // System.String::op_Equality
  IL_00B0: brtrue.s IL_00CC
  IL_00B2: ldloc.0
  IL_00B3: ldstr 0x700003A6  // "Comfortable"
  IL_00B8: call 0x0A000062  // System.String::op_Equality
  IL_00BD: brtrue.s IL_00CC
  IL_00BF: ldloc.0
  IL_00C0: ldstr 0x7000DBA8  // "Spacious"
  IL_00C5: call 0x0A000062  // System.String::op_Equality
  IL_00CA: brfalse.s IL_00D0
  IL_00CC: ldc.i4.1
  IL_00CD: stloc.1
  IL_00CE: br.s IL_00D2
  IL_00D0: ldc.i4.0
  IL_00D1: stloc.1
  IL_00D2: ldloc.1
  IL_00D3: brtrue.s IL_00E0
  IL_00D5: ldarg.0
  IL_00D6: ldstr 0x700003A6  // "Comfortable"
  IL_00DB: callvirt 0x06001ABA  // RuinaModStudio.Models.UserSettings::set_Density
  IL_00E0: ldarg.0
  IL_00E1: callvirt 0x06001ABB  // RuinaModStudio.Models.UserSettings::get_UiFontSize
  IL_00E6: stloc.0
  IL_00E7: ldloc.0
  IL_00E8: ldstr 0x7000035C  // "Small"
  IL_00ED: call 0x0A000062  // System.String::op_Equality
  IL_00F2: brtrue.s IL_010E
  IL_00F4: ldloc.0
  IL_00F5: ldstr 0x70009A0D  // "Normal"
  IL_00FA: call 0x0A000062  // System.String::op_Equality
  IL_00FF: brtrue.s IL_010E
  IL_0101: ldloc.0
  IL_0102: ldstr 0x70000368  // "Large"
  IL_0107: call 0x0A000062  // System.String::op_Equality
  IL_010C: brfalse.s IL_0112
  IL_010E: ldc.i4.1
  IL_010F: stloc.1
  IL_0110: br.s IL_0114
  IL_0112: ldc.i4.0
  IL_0113: stloc.1
  IL_0114: ldloc.1
  IL_0115: brtrue.s IL_0122
  IL_0117: ldarg.0
  IL_0118: ldstr 0x70009A0D  // "Normal"
  IL_011D: callvirt 0x06001ABC  // RuinaModStudio.Models.UserSettings::set_UiFontSize
  IL_0122: ldarg.0
  IL_0123: callvirt 0x06001ABF  // RuinaModStudio.Models.UserSettings::get_DefaultModLanguage
  IL_0128: stloc.0
  IL_0129: ldloc.0
  IL_012A: ldstr 0x700012C3  // "cn"
  IL_012F: call 0x0A000062  // System.String::op_Equality
  IL_0134: brtrue.s IL_015D
  IL_0136: ldloc.0
  IL_0137: ldstr 0x7000DC46  // "en"
  IL_013C: call 0x0A000062  // System.String::op_Equality
  IL_0141: brtrue.s IL_015D
  IL_0143: ldloc.0
  IL_0144: ldstr 0x7000DC4C  // "jp"
  IL_0149: call 0x0A000062  // System.String::op_Equality
  IL_014E: brtrue.s IL_015D
  IL_0150: ldloc.0
  IL_0151: ldstr 0x7000DC52  // "kr"
  IL_0156: call 0x0A000062  // System.String::op_Equality
  IL_015B: brfalse.s IL_0161
  IL_015D: ldc.i4.1
  IL_015E: stloc.1
  IL_015F: br.s IL_0163
  IL_0161: ldc.i4.0
  IL_0162: stloc.1
  IL_0163: ldloc.1
  IL_0164: brtrue.s IL_0171
  IL_0166: ldarg.0
  IL_0167: ldstr 0x700012C3  // "cn"
  IL_016C: callvirt 0x06001AC0  // RuinaModStudio.Models.UserSettings::set_DefaultModLanguage
  IL_0171: ldarg.0
  IL_0172: callvirt 0x06001ABD  // RuinaModStudio.Models.UserSettings::get_EditorFont
  IL_0177: stloc.0
  IL_0178: ldloc.0
  IL_0179: ldstr 0x7000DCB6  // "Cascadia Code"
  IL_017E: call 0x0A000062  // System.String::op_Equality
  IL_0183: brtrue.s IL_01AC
  IL_0185: ldloc.0
  IL_0186: ldstr 0x700023E2  // "Consolas"
  IL_018B: call 0x0A000062  // System.String::op_Equality
  IL_0190: brtrue.s IL_01AC
  IL_0192: ldloc.0
  IL_0193: ldstr 0x7000DCD2  // "JetBrains Mono"
  IL_0198: call 0x0A000062  // System.String::op_Equality
  IL_019D: brtrue.s IL_01AC
  IL_019F: ldloc.0
  IL_01A0: ldstr 0x7000DCF0  // "Courier New"
  IL_01A5: call 0x0A000062  // System.String::op_Equality
  IL_01AA: brfalse.s IL_01B0
  IL_01AC: ldc.i4.1
  IL_01AD: stloc.1
  IL_01AE: br.s IL_01B2
  IL_01B0: ldc.i4.0
  IL_01B1: stloc.1
  IL_01B2: ldloc.1
  IL_01B3: brtrue.s IL_01C0
  IL_01B5: ldarg.0
  IL_01B6: ldstr 0x7000DCB6  // "Cascadia Code"
  IL_01BB: callvirt 0x06001ABE  // RuinaModStudio.Models.UserSettings::set_EditorFont
  IL_01C0: ldarg.0
  IL_01C1: callvirt 0x06001A9D  // RuinaModStudio.Models.UserSettings::get_TreeDock
  IL_01C6: stloc.0
  IL_01C7: ldloc.0
  IL_01C8: ldstr 0x70003B30  // "hidden"
  IL_01CD: call 0x0A000062  // System.String::op_Equality
  IL_01D2: brtrue.s IL_01FB
  IL_01D4: ldloc.0
  IL_01D5: ldstr 0x70003B3E  // "left"
  IL_01DA: call 0x0A000062  // System.String::op_Equality
  IL_01DF: brtrue.s IL_01FB
  IL_01E1: ldloc.0
  IL_01E2: ldstr 0x70003B48  // "right"
  IL_01E7: call 0x0A000062  // System.String::op_Equality
  IL_01EC: brtrue.s IL_01FB
  IL_01EE: ldloc.0
  IL_01EF: ldstr 0x70003B54  // "float"
  IL_01F4: call 0x0A000062  // System.String::op_Equality
  IL_01F9: brfalse.s IL_01FF
  IL_01FB: ldc.i4.1
  IL_01FC: stloc.1
  IL_01FD: br.s IL_0201
  IL_01FF: ldc.i4.0
  IL_0200: stloc.1
  IL_0201: ldloc.1
  IL_0202: brtrue.s IL_020F
  IL_0204: ldarg.0
  IL_0205: ldstr 0x70003B30  // "hidden"
  IL_020A: callvirt 0x06001A9E  // RuinaModStudio.Models.UserSettings::set_TreeDock
  IL_020F: ldarg.0
  IL_0210: ldarg.0
  IL_0211: callvirt 0x06001AC9  // RuinaModStudio.Models.UserSettings::get_AutoHistoryMiB
  IL_0216: ldc.i4.1
  IL_0217: ldc.i4 4096
  IL_021C: call 0x0A00018E  // System.Math::Clamp
  IL_0221: callvirt 0x06001ACA  // RuinaModStudio.Models.UserSettings::set_AutoHistoryMiB
  IL_0226: ldarg.0
  IL_0227: ldarg.0
  IL_0228: callvirt 0x06001A9B  // RuinaModStudio.Models.UserSettings::get_TreeWidth
  IL_022D: ldc.i4 240
  IL_0232: ldc.i4 460
  IL_0237: call 0x0A00018E  // System.Math::Clamp
  IL_023C: callvirt 0x06001A9C  // RuinaModStudio.Models.UserSettings::set_TreeWidth
  IL_0241: ldarg.0
  IL_0242: ldarg.0
  IL_0243: callvirt 0x06001AA5  // RuinaModStudio.Models.UserSettings::get_InspectorWidth
  IL_0248: ldc.i4 240
  IL_024D: ldc.i4 440
  IL_0252: call 0x0A00018E  // System.Math::Clamp
  IL_0257: callvirt 0x06001AA6  // RuinaModStudio.Models.UserSettings::set_InspectorWidth
  IL_025C: ldarg.0
  IL_025D: ldarg.0
  IL_025E: callvirt 0x06001AA7  // RuinaModStudio.Models.UserSettings::get_SidebarWidth
  IL_0263: ldc.i4 180
  IL_0268: ldc.i4 300
  IL_026D: call 0x0A00018E  // System.Math::Clamp
  IL_0272: callvirt 0x06001AA8  // RuinaModStudio.Models.UserSettings::set_SidebarWidth
  IL_0277: ldarg.0
  IL_0278: ldarg.0
  IL_0279: callvirt 0x06001AC1  // RuinaModStudio.Models.UserSettings::get_EditorFontSize
  IL_027E: ldc.i4.s 9
  IL_0280: ldc.i4.s 24
  IL_0282: call 0x0A00018E  // System.Math::Clamp
  IL_0287: callvirt 0x06001AC2  // RuinaModStudio.Models.UserSettings::set_EditorFontSize
  IL_028C: ldarg.0
  IL_028D: ldarg.0
  IL_028E: callvirt 0x06001ACF  // RuinaModStudio.Models.UserSettings::get_RecentProjectLimit
  IL_0293: ldc.i4.3
  IL_0294: ldc.i4.s 50
  IL_0296: call 0x0A00018E  // System.Math::Clamp
  IL_029B: callvirt 0x06001AD0  // RuinaModStudio.Models.UserSettings::set_RecentProjectLimit
  IL_02A0: ldarg.0
  IL_02A1: ldarg.0
  IL_02A2: callvirt 0x06001AB3  // RuinaModStudio.Models.UserSettings::get_DisabledFeatures
  IL_02A7: dup
  IL_02A8: brtrue.s IL_02B0
  IL_02AA: pop
  IL_02AB: newobj 0x0A00016A  // ::.ctor
  IL_02B0: ldsfld 0x040015F3  // <>c::<>9__6_0
  IL_02B5: dup
  IL_02B6: brtrue.s IL_02CF
  IL_02B8: pop
  IL_02B9: ldsfld 0x040015F1  // <>c::<>9
  IL_02BE: ldftn 0x06001930  // <>c::<Normalize>b__6_0
  IL_02C4: newobj 0x0A0000B3  // ::.ctor
  IL_02C9: dup
  IL_02CA: stsfld 0x040015F3  // <>c::<>9__6_0
  IL_02CF: call 0x2B000002  // System.Linq.Enumerable::Where
  IL_02D4: call 0x0A000241  // System.StringComparer::get_OrdinalIgnoreCase
  IL_02D9: call 0x2B000284  // System.Linq.Enumerable::Distinct
  IL_02DE: call 0x2B000036  // System.Linq.Enumerable::ToList
  IL_02E3: callvirt 0x06001AB4  // RuinaModStudio.Models.UserSettings::set_DisabledFeatures
  IL_02E8: ldarg.0
  IL_02E9: ldarg.0
  IL_02EA: callvirt 0x06001AAF  // RuinaModStudio.Models.UserSettings::get_HiddenFeatures
  IL_02EF: dup
  IL_02F0: brtrue.s IL_02F8
  IL_02F2: pop
  IL_02F3: newobj 0x0A00016A  // ::.ctor
  IL_02F8: ldsfld 0x040015F4  // <>c::<>9__6_1
  IL_02FD: dup
  IL_02FE: brtrue.s IL_0317
  IL_0300: pop
  IL_0301: ldsfld 0x040015F1  // <>c::<>9
  IL_0306: ldftn 0x06001931  // <>c::<Normalize>b__6_1
  IL_030C: newobj 0x0A0000B3  // ::.ctor
  IL_0311: dup
  IL_0312: stsfld 0x040015F4  // <>c::<>9__6_1
  IL_0317: call 0x2B000002  // System.Linq.Enumerable::Where
  IL_031C: call 0x0A000241  // System.StringComparer::get_OrdinalIgnoreCase
  IL_0321: call 0x2B000284  // System.Linq.Enumerable::Distinct
  IL_0326: call 0x2B000036  // System.Linq.Enumerable::ToList
  IL_032B: callvirt 0x06001AB0  // RuinaModStudio.Models.UserSettings::set_HiddenFeatures
  IL_0330: ldarg.0
  IL_0331: ldarg.0
  IL_0332: callvirt 0x06001AB1  // RuinaModStudio.Models.UserSettings::get_PendingFeatures
  IL_0337: dup
  IL_0338: brtrue.s IL_0340
  IL_033A: pop
  IL_033B: newobj 0x0A00016A  // ::.ctor
  IL_0340: ldsfld 0x040015F5  // <>c::<>9__6_2
  IL_0345: dup
  IL_0346: brtrue.s IL_035F
  IL_0348: pop
  IL_0349: ldsfld 0x040015F1  // <>c::<>9
  IL_034E: ldftn 0x06001932  // <>c::<Normalize>b__6_2
  IL_0354: newobj 0x0A0000B3  // ::.ctor
  IL_0359: dup
  IL_035A: stsfld 0x040015F5  // <>c::<>9__6_2
  IL_035F: call 0x2B000002  // System.Linq.Enumerable::Where
  IL_0364: call 0x0A000241  // System.StringComparer::get_OrdinalIgnoreCase
  IL_0369: call 0x2B000284  // System.Linq.Enumerable::Distinct
  IL_036E: call 0x2B000036  // System.Linq.Enumerable::ToList
  IL_0373: callvirt 0x06001AB2  // RuinaModStudio.Models.UserSettings::set_PendingFeatures
  IL_0378: ldarg.0
  IL_0379: ldarg.0
  IL_037A: callvirt 0x06001A91  // RuinaModStudio.Models.UserSettings::get_JumpRecent
  IL_037F: dup
  IL_0380: brtrue.s IL_0388
  IL_0382: pop
  IL_0383: newobj 0x0A00016A  // ::.ctor
  IL_0388: ldsfld 0x040015F6  // <>c::<>9__6_3
  IL_038D: dup
  IL_038E: brtrue.s IL_03A7
  IL_0390: pop
  IL_0391: ldsfld 0x040015F1  // <>c::<>9
  IL_0396: ldftn 0x06001933  // <>c::<Normalize>b__6_3
  IL_039C: newobj 0x0A0000B3  // ::.ctor
  IL_03A1: dup
  IL_03A2: stsfld 0x040015F6  // <>c::<>9__6_3
  IL_03A7: call 0x2B000002  // System.Linq.Enumerable::Where
  IL_03AC: call 0x2B00020C  // System.Linq.Enumerable::Distinct
  IL_03B1: ldc.i4.s 30
  IL_03B3: call 0x2B000099  // System.Linq.Enumerable::Take
  IL_03B8: call 0x2B000036  // System.Linq.Enumerable::ToList
  IL_03BD: callvirt 0x06001A92  // RuinaModStudio.Models.UserSettings::set_JumpRecent
  IL_03C2: ldarg.0
  IL_03C3: ldarg.0
  IL_03C4: callvirt 0x06001A8F  // RuinaModStudio.Models.UserSettings::get_JumpFavorites
  IL_03C9: dup
  IL_03CA: brtrue.s IL_03D2
  IL_03CC: pop
  IL_03CD: newobj 0x0A00016A  // ::.ctor
  IL_03D2: ldsfld 0x040015F7  // <>c::<>9__6_4
  IL_03D7: dup
  IL_03D8: brtrue.s IL_03F1
  IL_03DA: pop
  IL_03DB: ldsfld 0x040015F1  // <>c::<>9
  IL_03E0: ldftn 0x06001934  // <>c::<Normalize>b__6_4
  IL_03E6: newobj 0x0A0000B3  // ::.ctor
  IL_03EB: dup
  IL_03EC: stsfld 0x040015F7  // <>c::<>9__6_4
  IL_03F1: call 0x2B000002  // System.Linq.Enumerable::Where
  IL_03F6: call 0x2B00020C  // System.Linq.Enumerable::Distinct
  IL_03FB: ldc.i4.s 100
  IL_03FD: call 0x2B000099  // System.Linq.Enumerable::Take
  IL_0402: call 0x2B000036  // System.Linq.Enumerable::ToList
  IL_0407: callvirt 0x06001A90  // RuinaModStudio.Models.UserSettings::set_JumpFavorites
  IL_040C: ldarg.0
  IL_040D: stloc.2
  IL_040E: ldloc.2
  IL_040F: callvirt 0x06001A93  // RuinaModStudio.Models.UserSettings::get_KeyBindings
  IL_0414: brtrue.s IL_0423
  IL_0416: ldloc.2
  IL_0417: newobj 0x0A0002A5  // ::.ctor
  IL_041C: dup
  IL_041D: stloc.3
  IL_041E: callvirt 0x06001A94  // RuinaModStudio.Models.UserSettings::set_KeyBindings
  IL_0423: ldarg.0
  IL_0424: ldarg.0
  IL_0425: callvirt 0x06001ADF  // RuinaModStudio.Models.UserSettings::get_ZoomPercent
  IL_042A: ldc.i4.s 80
  IL_042C: ldc.i4 150
  IL_0431: call 0x0A00018E  // System.Math::Clamp
  IL_0436: callvirt 0x06001AE0  // RuinaModStudio.Models.UserSettings::set_ZoomPercent
  IL_043B: ldarg.0
  IL_043C: ldarg.0
  IL_043D: callvirt 0x06001AE1  // RuinaModStudio.Models.UserSettings::get_ToolbarOrder
  IL_0442: call 0x0600190B  // RuinaModStudio.Services.UserSettingsService::<Normalize>g__Commands|6_5
  IL_0447: callvirt 0x06001AE2  // RuinaModStudio.Models.UserSettings::set_ToolbarOrder
  IL_044C: ldarg.0
  IL_044D: ldarg.0
  IL_044E: callvirt 0x06001AE3  // RuinaModStudio.Models.UserSettings::get_HiddenButtons
  IL_0453: call 0x0600190B  // RuinaModStudio.Services.UserSettingsService::<Normalize>g__Commands|6_5
  IL_0458: callvirt 0x06001AE4  // RuinaModStudio.Models.UserSettings::set_HiddenButtons
  IL_045D: ldarg.0
  IL_045E: ldarg.0
  IL_045F: callvirt 0x06001AE5  // RuinaModStudio.Models.UserSettings::get_PinnedPages
  IL_0464: call 0x0600190B  // RuinaModStudio.Services.UserSettingsService::<Normalize>g__Commands|6_5
  IL_0469: callvirt 0x06001AE6  // RuinaModStudio.Models.UserSettings::set_PinnedPages
  IL_046E: ldarg.0
  IL_046F: ldarg.0
  IL_0470: callvirt 0x06001A95  // RuinaModStudio.Models.UserSettings::get_SavedLayouts
  IL_0475: dup
  IL_0476: brtrue.s IL_047E
  IL_0478: pop
  IL_0479: newobj 0x0A000491  // ::.ctor
  IL_047E: ldsfld 0x040015F9  // <>c::<>9__6_6
  IL_0483: dup
  IL_0484: brtrue.s IL_049D
  IL_0486: pop
  IL_0487: ldsfld 0x040015F1  // <>c::<>9
  IL_048C: ldftn 0x06001936  // <>c::<Normalize>b__6_6
  IL_0492: newobj 0x0A000CCF  // ::.ctor
  IL_0497: dup
  IL_0498: stsfld 0x040015F9  // <>c::<>9__6_6
  IL_049D: call 0x2B0005F3  // System.Linq.Enumerable::Where
  IL_04A2: ldc.i4.s 24
  IL_04A4: call 0x2B0005F4  // System.Linq.Enumerable::Take
  IL_04A9: call 0x2B0005F5  // System.Linq.Enumerable::ToDictionary
  IL_04AE: callvirt 0x06001A96  // RuinaModStudio.Models.UserSettings::set_SavedLayouts
  IL_04B3: ldarg.0
  IL_04B4: ldarg.0
  IL_04B5: callvirt 0x06001A99  // RuinaModStudio.Models.UserSettings::get_OutputHeight
  IL_04BA: ldc.i4.s 80
  IL_04BC: ldc.i4 320
  IL_04C1: call 0x0A00018E  // System.Math::Clamp
  IL_04C6: callvirt 0x06001A9A  // RuinaModStudio.Models.UserSettings::set_OutputHeight
  IL_04CB: ldarg.0
  IL_04CC: ldarg.0
  IL_04CD: callvirt 0x06001AAB  // RuinaModStudio.Models.UserSettings::get_TaskSteps
  IL_04D2: dup
  IL_04D3: brtrue.s IL_04DB
  IL_04D5: pop
  IL_04D6: newobj 0x0A00016A  // ::.ctor
  IL_04DB: ldsfld 0x040015FA  // <>c::<>9__6_7
  IL_04E0: dup
  IL_04E1: brtrue.s IL_04FA
  IL_04E3: pop
  IL_04E4: ldsfld 0x040015F1  // <>c::<>9
  IL_04E9: ldftn 0x06001937  // <>c::<Normalize>b__6_7
  IL_04EF: newobj 0x0A0000B3  // ::.ctor
  IL_04F4: dup
  IL_04F5: stsfld 0x040015FA  // <>c::<>9__6_7
  IL_04FA: call 0x2B000002  // System.Linq.Enumerable::Where
  IL_04FF: call 0x2B00020C  // System.Linq.Enumerable::Distinct
  IL_0504: ldc.i4.s 12
  IL_0506: call 0x2B000099  // System.Linq.Enumerable::Take
  IL_050B: call 0x2B000036  // System.Linq.Enumerable::ToList
  IL_0510: callvirt 0x06001AAC  // RuinaModStudio.Models.UserSettings::set_TaskSteps
  IL_0515: ldarg.0
  IL_0516: stloc.2
  IL_0517: ldloc.2
  IL_0518: callvirt 0x06001AD9  // RuinaModStudio.Models.UserSettings::get_LastProjectPath
  IL_051D: brtrue.s IL_052C
  IL_051F: ldloc.2
  IL_0520: ldstr 0x700012C1  // ""
  IL_0525: dup
  IL_0526: stloc.0
  IL_0527: callvirt 0x06001ADA  // RuinaModStudio.Models.UserSettings::set_LastProjectPath
  IL_052C: ldarg.0
  IL_052D: ldarg.0
  IL_052E: callvirt 0x06001ADB  // RuinaModStudio.Models.UserSettings::get_RecentProjects
  IL_0533: dup
  IL_0534: brtrue.s IL_053C
  IL_0536: pop
  IL_0537: newobj 0x0A00016A  // ::.ctor
  IL_053C: ldsfld 0x040015FB  // <>c::<>9__6_8
  IL_0541: dup
  IL_0542: brtrue.s IL_055B
  IL_0544: pop
  IL_0545: ldsfld 0x040015F1  // <>c::<>9
  IL_054A: ldftn 0x06001938  // <>c::<Normalize>b__6_8
  IL_0550: newobj 0x0A0000B3  // ::.ctor
  IL_0555: dup
  IL_0556: stsfld 0x040015FB  // <>c::<>9__6_8
  IL_055B: call 0x2B000002  // System.Linq.Enumerable::Where
  IL_0560: call 0x0A000241  // System.StringComparer::get_OrdinalIgnoreCase
  IL_0565: call 0x2B000284  // System.Linq.Enumerable::Distinct
  IL_056A: ldarg.0
  IL_056B: callvirt 0x06001ACF  // RuinaModStudio.Models.UserSettings::get_RecentProjectLimit
  IL_0570: call 0x2B000099  // System.Linq.Enumerable::Take
  IL_0575: call 0x2B000036  // System.Linq.Enumerable::ToList
  IL_057A: callvirt 0x06001ADC  // RuinaModStudio.Models.UserSettings::set_RecentProjects
  IL_057F: ret
.end

.method 0x060018FA RuinaModStudio.Services.UserSettingsService::Expand
.header 0x301b 3 0x11000554
  IL_0000: ldarg.1
  IL_0001: ldstr 0x70021DA0  // "@data/"
  IL_0006: ldc.i4.4
  IL_0007: callvirt 0x0A0006DB  // System.String::StartsWith
  IL_000C: brtrue.s IL_0010
  IL_000E: ldarg.1
  IL_000F: ret
  IL_0010: nop
  IL_0011: ldarg.1
  IL_0012: ldc.i4.6
  IL_0013: callvirt 0x0A0004D3  // System.String::Substring
  IL_0018: ldarg.0
  IL_0019: ldfld 0x040015EC  // RuinaModStudio.Services.UserSettingsService::_directory
  IL_001E: call 0x0A000CD0  // System.IO.Path::GetFullPath
  IL_0023: stloc.0
  IL_0024: ldarg.0
  IL_0025: ldloc.0
  IL_0026: call 0x060018FB  // RuinaModStudio.Services.UserSettingsService::Inside
  IL_002B: brtrue.s IL_0034
  IL_002D: ldstr 0x700012C1  // ""
  IL_0032: br.s IL_0035
  IL_0034: ldloc.0
  IL_0035: stloc.1
  IL_0036: leave.s IL_0072
  IL_0038: isinst 0x01000059  // System.Exception
  IL_003D: dup
  IL_003E: brtrue.s IL_0044
  IL_0040: pop
  IL_0041: ldc.i4.0
  IL_0042: br.s IL_0067
  IL_0044: stloc.2
  IL_0045: ldloc.2
  IL_0046: isinst 0x010001CB  // System.ArgumentException
  IL_004B: brtrue.s IL_005D
  IL_004D: ldloc.2
  IL_004E: isinst 0x01000016  // System.NotSupportedException
  IL_0053: brtrue.s IL_005D
  IL_0055: ldloc.2
  IL_0056: isinst 0x01000134  // System.IO.IOException
  IL_005B: brfalse.s IL_0061
  IL_005D: ldc.i4.1
  IL_005E: stloc.3
  IL_005F: br.s IL_0063
  IL_0061: ldc.i4.0
  IL_0062: stloc.3
  IL_0063: ldloc.3
  IL_0064: ldc.i4.0
  IL_0065: cgt.un
  IL_0067: endfilter
  IL_0069: pop
  IL_006A: ldstr 0x700012C1  // ""
  IL_006F: stloc.1
  IL_0070: leave.s IL_0072
  IL_0072: ldloc.1
  IL_0073: ret
.eh.small 1 17 39 105 9 56
.end

.method 0x060018FB RuinaModStudio.Services.UserSettingsService::Inside
.header 0x3013 3 0x1100046c
  IL_0000: ldarg.1
  IL_0001: ldarg.0
  IL_0002: ldfld 0x040015EC  // RuinaModStudio.Services.UserSettingsService::_directory
  IL_0007: call 0x0A000537  // System.IO.Path::TrimEndingDirectorySeparator
  IL_000C: call 0x0A000476  // System.String::op_Implicit
  IL_0011: ldsfld 0x0A000477  // System.IO.Path::DirectorySeparatorChar
  IL_0016: stloc.0
  IL_0017: ldloca.s 0
  IL_0019: newobj 0x0A000478  // ::.ctor
  IL_001E: call 0x0A000479  // System.String::Concat
  IL_0023: ldc.i4.5
  IL_0024: callvirt 0x0A0006DB  // System.String::StartsWith
  IL_0029: ret
.end

.method 0x060018FC RuinaModStudio.Services.UserSettingsService::Store
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: call 0x060018FB  // RuinaModStudio.Services.UserSettingsService::Inside
  IL_0007: brtrue.s IL_000B
  IL_0009: ldarg.1
  IL_000A: ret
  IL_000B: ldstr 0x70021DA0  // "@data/"
  IL_0010: ldarg.0
  IL_0011: ldfld 0x040015EC  // RuinaModStudio.Services.UserSettingsService::_directory
  IL_0016: ldarg.1
  IL_0017: call 0x0A000353  // System.IO.Path::GetRelativePath
  IL_001C: ldc.i4.s 92
  IL_001E: ldc.i4.s 47
  IL_0020: callvirt 0x0A00016F  // System.String::Replace
  IL_0025: call 0x0A0000DE  // System.String::Concat
  IL_002A: ret
.end

.method 0x060018FD RuinaModStudio.Services.UserSettingsService::Save
.header 0x3013 4 0x11000555
  IL_0000: newobj 0x0600193A  // <>c__DisplayClass10_0::.ctor
  IL_0005: stloc.0
  IL_0006: call 0x060000C0  // RuinaModStudio.Program::get_SafeMode
  IL_000B: brfalse.s IL_000E
  IL_000D: ret
  IL_000E: ldarg.1
  IL_000F: call 0x060018F9  // RuinaModStudio.Services.UserSettingsService::Normalize
  IL_0014: ldarg.1
  IL_0015: stloc.1
  IL_0016: ldloc.1
  IL_0017: callvirt 0x06001AAD  // RuinaModStudio.Models.UserSettings::get_KnownFeatures
  IL_001C: brtrue.s IL_0054
  IL_001E: ldloc.1
  IL_001F: ldsfld 0x04001351  // RuinaModStudio.Services.FeatureCatalog::Items
  IL_0024: ldsfld 0x040015FC  // <>c::<>9__10_1
  IL_0029: dup
  IL_002A: brtrue.s IL_0043
  IL_002C: pop
  IL_002D: ldsfld 0x040015F1  // <>c::<>9
  IL_0032: ldftn 0x06001939  // <>c::<Save>b__10_1
  IL_0038: newobj 0x0A000246  // ::.ctor
  IL_003D: dup
  IL_003E: stsfld 0x040015FC  // <>c::<>9__10_1
  IL_0043: call 0x2B000049  // System.Linq.Enumerable::Select
  IL_0048: call 0x2B000036  // System.Linq.Enumerable::ToList
  IL_004D: dup
  IL_004E: stloc.2
  IL_004F: callvirt 0x06001AAE  // RuinaModStudio.Models.UserSettings::set_KnownFeatures
  IL_0054: ldarg.1
  IL_0055: callvirt 0x06001AE7  // RuinaModStudio.Models.UserSettings::get_ProjectScope
  IL_005A: brfalse.s IL_0065
  IL_005C: ldarg.0
  IL_005D: ldarg.1
  IL_005E: ldc.i4.1
  IL_005F: call 0x06001904  // RuinaModStudio.Services.UserSettingsService::StoreProjectProfile
  IL_0064: ret
  IL_0065: ldloc.0
  IL_0066: ldarg.1
  IL_0067: ldnull
  IL_0068: call 0x2B0005F6  // System.Text.Json.JsonSerializer::Serialize
  IL_006D: ldnull
  IL_006E: call 0x2B0005F7  // System.Text.Json.JsonSerializer::Deserialize
  IL_0073: stfld 0x040015FD  // <>c__DisplayClass10_0::disk
  IL_0078: ldloc.0
  IL_0079: ldfld 0x040015FD  // <>c__DisplayClass10_0::disk
  IL_007E: ldarg.0
  IL_007F: ldarg.1
  IL_0080: callvirt 0x06001AD9  // RuinaModStudio.Models.UserSettings::get_LastProjectPath
  IL_0085: call 0x060018FC  // RuinaModStudio.Services.UserSettingsService::Store
  IL_008A: callvirt 0x06001ADA  // RuinaModStudio.Models.UserSettings::set_LastProjectPath
  IL_008F: ldloc.0
  IL_0090: ldfld 0x040015FD  // <>c__DisplayClass10_0::disk
  IL_0095: ldarg.1
  IL_0096: callvirt 0x06001ADB  // RuinaModStudio.Models.UserSettings::get_RecentProjects
  IL_009B: ldarg.0
  IL_009C: ldftn 0x060018FC  // RuinaModStudio.Services.UserSettingsService::Store
  IL_00A2: newobj 0x0A0001F0  // ::.ctor
  IL_00A7: call 0x2B00002F  // System.Linq.Enumerable::Select
  IL_00AC: call 0x2B000036  // System.Linq.Enumerable::ToList
  IL_00B1: callvirt 0x06001ADC  // RuinaModStudio.Models.UserSettings::set_RecentProjects
  IL_00B6: ldarg.0
  IL_00B7: call 0x060018F5  // RuinaModStudio.Services.UserSettingsService::get_SettingsPath
  IL_00BC: ldloc.0
  IL_00BD: ldftn 0x0600193B  // <>c__DisplayClass10_0::<Save>b__0
  IL_00C3: newobj 0x0A0002FE  // ::.ctor
  IL_00C8: ldc.i4.1
  IL_00C9: call 0x060018F4  // RuinaModStudio.Services.UserDataFile::Write
  IL_00CE: ret
.end

.method 0x060018FE RuinaModStudio.Services.UserSettingsService::RememberProject
.header 0x3013 3 0x11000556
  IL_0000: ldarg.1
  IL_0001: ldarg.2
  IL_0002: callvirt 0x06001ADA  // RuinaModStudio.Models.UserSettings::set_LastProjectPath
  IL_0007: ldarg.1
  IL_0008: callvirt 0x06001AE7  // RuinaModStudio.Models.UserSettings::get_ProjectScope
  IL_000D: brfalse.s IL_0030
  IL_000F: ldarg.0
  IL_0010: call 0x060018F8  // RuinaModStudio.Services.UserSettingsService::Load
  IL_0015: stloc.0
  IL_0016: ldarg.0
  IL_0017: ldloc.0
  IL_0018: ldarg.2
  IL_0019: call 0x060018FE  // RuinaModStudio.Services.UserSettingsService::RememberProject
  IL_001E: ldarg.1
  IL_001F: ldloc.0
  IL_0020: callvirt 0x06001ADB  // RuinaModStudio.Models.UserSettings::get_RecentProjects
  IL_0025: call 0x2B000036  // System.Linq.Enumerable::ToList
  IL_002A: callvirt 0x06001ADC  // RuinaModStudio.Models.UserSettings::set_RecentProjects
  IL_002F: ret
  IL_0030: ldarg.1
  IL_0031: stloc.1
  IL_0032: ldloc.1
  IL_0033: callvirt 0x06001ADB  // RuinaModStudio.Models.UserSettings::get_RecentProjects
  IL_0038: dup
  IL_0039: brtrue.s IL_004A
  IL_003B: pop
  IL_003C: ldloc.1
  IL_003D: newobj 0x0A00016A  // ::.ctor
  IL_0042: dup
  IL_0043: stloc.2
  IL_0044: callvirt 0x06001ADC  // RuinaModStudio.Models.UserSettings::set_RecentProjects
  IL_0049: ldloc.2
  IL_004A: ldc.i4.0
  IL_004B: ldarg.2
  IL_004C: callvirt 0x0A00080E  // ::Insert
  IL_0051: ldarg.0
  IL_0052: ldarg.1
  IL_0053: call 0x060018FD  // RuinaModStudio.Services.UserSettingsService::Save
  IL_0058: ret
.end

.method 0x060018FF RuinaModStudio.Services.UserSettingsService::ExportPreferences
.header 0x3013 4 0x11000557
  IL_0000: newobj 0x0600193C  // <>c__DisplayClass13_0::.ctor
  IL_0005: stloc.0
  IL_0006: ldloc.0
  IL_0007: ldarg.2
  IL_0008: ldnull
  IL_0009: call 0x2B0005F6  // System.Text.Json.JsonSerializer::Serialize
  IL_000E: ldnull
  IL_000F: call 0x2B0005F7  // System.Text.Json.JsonSerializer::Deserialize
  IL_0014: stfld 0x040015FE  // <>c__DisplayClass13_0::copy
  IL_0019: ldloc.0
  IL_001A: ldfld 0x040015FE  // <>c__DisplayClass13_0::copy
  IL_001F: ldloc.0
  IL_0020: ldfld 0x040015FE  // <>c__DisplayClass13_0::copy
  IL_0025: ldstr 0x700012C1  // ""
  IL_002A: dup
  IL_002B: stloc.1
  IL_002C: callvirt 0x06001AD8  // RuinaModStudio.Models.UserSettings::set_GameDirectory
  IL_0031: ldloc.1
  IL_0032: callvirt 0x06001ADA  // RuinaModStudio.Models.UserSettings::set_LastProjectPath
  IL_0037: ldloc.0
  IL_0038: ldfld 0x040015FE  // <>c__DisplayClass13_0::copy
  IL_003D: newobj 0x0A00016A  // ::.ctor
  IL_0042: callvirt 0x06001ADC  // RuinaModStudio.Models.UserSettings::set_RecentProjects
  IL_0047: ldloc.0
  IL_0048: ldfld 0x040015FE  // <>c__DisplayClass13_0::copy
  IL_004D: newobj 0x0A00016A  // ::.ctor
  IL_0052: callvirt 0x06001A92  // RuinaModStudio.Models.UserSettings::set_JumpRecent
  IL_0057: ldloc.0
  IL_0058: ldfld 0x040015FE  // <>c__DisplayClass13_0::copy
  IL_005D: ldc.i4.0
  IL_005E: callvirt 0x06001ADE  // RuinaModStudio.Models.UserSettings::set_OfferProfiles
  IL_0063: ldarg.1
  IL_0064: call 0x0A0002AC  // System.IO.File::Exists
  IL_0069: brfalse.s IL_0076
  IL_006B: ldstr 0x7002B2CD  // "请选择尚未使用的导出文件名。"
  IL_0070: newobj 0x0A00031A  // System.IO.IOException::.ctor
  IL_0075: throw
  IL_0076: ldarg.1
  IL_0077: ldstr 0x7000D68E  // ".json"
  IL_007C: ldc.i4.5
  IL_007D: callvirt 0x0A000354  // System.String::EndsWith
  IL_0082: brtrue.s IL_008F
  IL_0084: ldstr 0x7002B2EB  // "请选择 JSON 文件。"
  IL_0089: newobj 0x0A00031A  // System.IO.IOException::.ctor
  IL_008E: throw
  IL_008F: ldarg.1
  IL_0090: ldloc.0
  IL_0091: ldftn 0x0600193D  // <>c__DisplayClass13_0::<ExportPreferences>b__0
  IL_0097: newobj 0x0A0002FE  // ::.ctor
  IL_009C: ldc.i4.0
  IL_009D: call 0x060018F4  // RuinaModStudio.Services.UserDataFile::Write
  IL_00A2: ret
.end

.method 0x06001900 RuinaModStudio.Services.UserSettingsService::ImportPreferences
.header 0x301b 2 0x11000558
  IL_0000: ldarg.1
  IL_0001: call 0x0A0002FD  // System.IO.File::OpenRead
  IL_0006: stloc.0
  IL_0007: ldloc.0
  IL_0008: callvirt 0x0A0008D5  // System.IO.Stream::get_Length
  IL_000D: ldc.i4 1048576
  IL_0012: conv.i8
  IL_0013: ble.s IL_0020
  IL_0015: ldstr 0x7002B305  // "偏好设置文件过大。"
  IL_001A: newobj 0x0A00031A  // System.IO.IOException::.ctor
  IL_001F: throw
  IL_0020: ldloc.0
  IL_0021: ldnull
  IL_0022: call 0x2B0005F8  // System.Text.Json.JsonSerializer::Deserialize
  IL_0027: stloc.2
  IL_0028: ldloc.2
  IL_0029: brfalse.s IL_0047
  IL_002B: ldloc.2
  IL_002C: callvirt 0x0600190F  // Profile::get_Product
  IL_0031: ldstr 0x70020CF1  // "RuinaModStudio"
  IL_0036: call 0x0A000062  // System.String::op_Equality
  IL_003B: brfalse.s IL_0047
  IL_003D: ldloc.2
  IL_003E: callvirt 0x06001911  // Profile::get_Settings
  IL_0043: stloc.1
  IL_0044: ldloc.1
  IL_0045: brtrue.s IL_0052
  IL_0047: ldstr 0x7002B319  // "请使用从本工具导出的偏好文件。"
  IL_004C: newobj 0x0A0001F7  // System.IO.InvalidDataException::.ctor
  IL_0051: throw
  IL_0052: ldloc.1
  IL_0053: ldarg.2
  IL_0054: callvirt 0x06001AE7  // RuinaModStudio.Models.UserSettings::get_ProjectScope
  IL_0059: callvirt 0x06001AE8  // RuinaModStudio.Models.UserSettings::set_ProjectScope
  IL_005E: ldloc.1
  IL_005F: ldc.i4.0
  IL_0060: callvirt 0x06001ADE  // RuinaModStudio.Models.UserSettings::set_OfferProfiles
  IL_0065: ldloc.1
  IL_0066: ldarg.2
  IL_0067: callvirt 0x06001AD9  // RuinaModStudio.Models.UserSettings::get_LastProjectPath
  IL_006C: callvirt 0x06001ADA  // RuinaModStudio.Models.UserSettings::set_LastProjectPath
  IL_0071: ldloc.1
  IL_0072: ldarg.2
  IL_0073: callvirt 0x06001ADB  // RuinaModStudio.Models.UserSettings::get_RecentProjects
  IL_0078: call 0x2B000036  // System.Linq.Enumerable::ToList
  IL_007D: callvirt 0x06001ADC  // RuinaModStudio.Models.UserSettings::set_RecentProjects
  IL_0082: ldloc.1
  IL_0083: ldarg.2
  IL_0084: callvirt 0x06001AD7  // RuinaModStudio.Models.UserSettings::get_GameDirectory
  IL_0089: callvirt 0x06001AD8  // RuinaModStudio.Models.UserSettings::set_GameDirectory
  IL_008E: ldloc.1
  IL_008F: ldarg.2
  IL_0090: callvirt 0x06001A91  // RuinaModStudio.Models.UserSettings::get_JumpRecent
  IL_0095: callvirt 0x06001A92  // RuinaModStudio.Models.UserSettings::set_JumpRecent
  IL_009A: ldloc.1
  IL_009B: call 0x060018F9  // RuinaModStudio.Services.UserSettingsService::Normalize
  IL_00A0: ldloc.1
  IL_00A1: call 0x060012B6  // RuinaModStudio.Services.FeatureCatalog::DetectNew
  IL_00A6: ldloc.1
  IL_00A7: stloc.3
  IL_00A8: leave.s IL_00B4
  IL_00AA: ldloc.0
  IL_00AB: brfalse.s IL_00B3
  IL_00AD: ldloc.0
  IL_00AE: callvirt 0x0A00005F  // System.IDisposable::Dispose
  IL_00B3: endfinally
  IL_00B4: ldloc.3
  IL_00B5: ret
.eh.small 2 7 163 170 10 0
.end

.method 0x06001901 RuinaModStudio.Services.UserSettingsService::get_RootDirectory
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x040015EC  // RuinaModStudio.Services.UserSettingsService::_directory
  IL_0006: ret
.end

.method 0x06001902 RuinaModStudio.Services.UserSettingsService::ProjectFile
.header 0x3013 5 0x11000016
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: call 0x0A0000DA  // System.IO.Path::GetFullPath
  IL_0007: call 0x0A000537  // System.IO.Path::TrimEndingDirectorySeparator
  IL_000C: call 0x060018FC  // RuinaModStudio.Services.UserSettingsService::Store
  IL_0011: callvirt 0x0A0002C4  // System.String::ToUpperInvariant
  IL_0016: stloc.0
  IL_0017: call 0x0A000635  // System.Text.Encoding::get_UTF8
  IL_001C: ldloc.0
  IL_001D: callvirt 0x0A000636  // System.Text.Encoding::GetBytes
  IL_0022: call 0x0A0007FC  // System.Security.Cryptography.SHA256::HashData
  IL_0027: call 0x0A0007FD  // System.Convert::ToHexString
  IL_002C: stloc.1
  IL_002D: ldarg.0
  IL_002E: ldfld 0x040015EC  // RuinaModStudio.Services.UserSettingsService::_directory
  IL_0033: ldstr 0x7002B339  // "Preferences"
  IL_0038: ldstr 0x700285A4  // "Projects"
  IL_003D: ldloc.1
  IL_003E: ldstr 0x7000D68E  // ".json"
  IL_0043: call 0x0A0000DE  // System.String::Concat
  IL_0048: call 0x0A00045F  // System.IO.Path::Combine
  IL_004D: ret
.end

.method 0x06001903 RuinaModStudio.Services.UserSettingsService::Snapshot
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldnull
  IL_0002: call 0x2B0005E0  // System.Text.Json.JsonSerializer::SerializeToUtf8Bytes
  IL_0007: call 0x0A00045C  // ::op_Implicit
  IL_000C: ldnull
  IL_000D: call 0x2B0005DF  // System.Text.Json.JsonSerializer::Deserialize
  IL_0012: dup
  IL_0013: ldarg.0
  IL_0014: callvirt 0x06001AE7  // RuinaModStudio.Models.UserSettings::get_ProjectScope
  IL_0019: callvirt 0x06001AE8  // RuinaModStudio.Models.UserSettings::set_ProjectScope
  IL_001E: ret
.end

.method 0x06001904 RuinaModStudio.Services.UserSettingsService::StoreProjectProfile
.header 0x3013 4 0x11000559
  IL_0000: newobj 0x0600193E  // <>c__DisplayClass20_0::.ctor
  IL_0005: stloc.0
  IL_0006: ldloc.0
  IL_0007: ldarg.2
  IL_0008: stfld 0x040015FF  // <>c__DisplayClass20_0::enabled
  IL_000D: ldloc.0
  IL_000E: ldarg.1
  IL_000F: call 0x06001903  // RuinaModStudio.Services.UserSettingsService::Snapshot
  IL_0014: stfld 0x04001600  // <>c__DisplayClass20_0::profile
  IL_0019: ldloc.0
  IL_001A: ldfld 0x04001600  // <>c__DisplayClass20_0::profile
  IL_001F: ldloc.0
  IL_0020: ldfld 0x04001600  // <>c__DisplayClass20_0::profile
  IL_0025: ldstr 0x700012C1  // ""
  IL_002A: dup
  IL_002B: stloc.1
  IL_002C: callvirt 0x06001ADA  // RuinaModStudio.Models.UserSettings::set_LastProjectPath
  IL_0031: ldloc.1
  IL_0032: callvirt 0x06001AD8  // RuinaModStudio.Models.UserSettings::set_GameDirectory
  IL_0037: ldloc.0
  IL_0038: ldfld 0x04001600  // <>c__DisplayClass20_0::profile
  IL_003D: newobj 0x0A00016A  // ::.ctor
  IL_0042: callvirt 0x06001ADC  // RuinaModStudio.Models.UserSettings::set_RecentProjects
  IL_0047: ldloc.0
  IL_0048: ldfld 0x04001600  // <>c__DisplayClass20_0::profile
  IL_004D: ldc.i4.0
  IL_004E: callvirt 0x06001ADE  // RuinaModStudio.Models.UserSettings::set_OfferProfiles
  IL_0053: ldarg.0
  IL_0054: ldarg.1
  IL_0055: callvirt 0x06001AE7  // RuinaModStudio.Models.UserSettings::get_ProjectScope
  IL_005A: call 0x06001902  // RuinaModStudio.Services.UserSettingsService::ProjectFile
  IL_005F: ldloc.0
  IL_0060: ldftn 0x0600193F  // <>c__DisplayClass20_0::<StoreProjectProfile>b__0
  IL_0066: newobj 0x0A0002FE  // ::.ctor
  IL_006B: ldc.i4.1
  IL_006C: call 0x060018F4  // RuinaModStudio.Services.UserDataFile::Write
  IL_0071: ret
.end

.method 0x06001905 RuinaModStudio.Services.UserSettingsService::ForProject
.header 0x301b 2 0x1100055a
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: call 0x06001902  // RuinaModStudio.Services.UserSettingsService::ProjectFile
  IL_0007: stloc.0
  IL_0008: ldloc.0
  IL_0009: call 0x0A0002AC  // System.IO.File::Exists
  IL_000E: brtrue.s IL_0012
  IL_0010: ldarg.2
  IL_0011: ret
  IL_0012: ldloc.0
  IL_0013: call 0x0A0002FD  // System.IO.File::OpenRead
  IL_0018: stloc.1
  IL_0019: ldloc.1
  IL_001A: callvirt 0x0A0008D5  // System.IO.Stream::get_Length
  IL_001F: ldc.i4 1048576
  IL_0024: conv.i8
  IL_0025: bgt.s IL_003C
  IL_0027: ldloc.1
  IL_0028: ldnull
  IL_0029: call 0x2B0005F9  // System.Text.Json.JsonSerializer::Deserialize
  IL_002E: stloc.2
  IL_002F: ldloc.2
  IL_0030: brfalse.s IL_003C
  IL_0032: ldloc.2
  IL_0033: callvirt 0x06001921  // ProjectProfile::get_Settings
  IL_0038: stloc.3
  IL_0039: ldloc.3
  IL_003A: brtrue.s IL_0047
  IL_003C: ldstr 0x7002B351  // "工程偏好无效，请恢复备份或使用全局设置。"
  IL_0041: newobj 0x0A0001F7  // System.IO.InvalidDataException::.ctor
  IL_0046: throw
  IL_0047: ldloc.2
  IL_0048: callvirt 0x0600191F  // ProjectProfile::get_Enabled
  IL_004D: brtrue.s IL_0057
  IL_004F: ldarg.3
  IL_0050: brtrue.s IL_0057
  IL_0052: ldarg.2
  IL_0053: stloc.s 4
  IL_0055: leave.s IL_00C1
  IL_0057: ldloc.3
  IL_0058: call 0x060018F9  // RuinaModStudio.Services.UserSettingsService::Normalize
  IL_005D: ldloc.3
  IL_005E: call 0x060012B6  // RuinaModStudio.Services.FeatureCatalog::DetectNew
  IL_0063: ldloc.3
  IL_0064: ldarg.1
  IL_0065: callvirt 0x06001AE8  // RuinaModStudio.Models.UserSettings::set_ProjectScope
  IL_006A: ldloc.3
  IL_006B: ldarg.2
  IL_006C: callvirt 0x06001AD7  // RuinaModStudio.Models.UserSettings::get_GameDirectory
  IL_0071: callvirt 0x06001AD8  // RuinaModStudio.Models.UserSettings::set_GameDirectory
  IL_0076: ldloc.3
  IL_0077: ldarg.2
  IL_0078: callvirt 0x06001AD9  // RuinaModStudio.Models.UserSettings::get_LastProjectPath
  IL_007D: callvirt 0x06001ADA  // RuinaModStudio.Models.UserSettings::set_LastProjectPath
  IL_0082: ldloc.3
  IL_0083: ldarg.2
  IL_0084: callvirt 0x06001ADB  // RuinaModStudio.Models.UserSettings::get_RecentProjects
  IL_0089: call 0x2B000036  // System.Linq.Enumerable::ToList
  IL_008E: callvirt 0x06001ADC  // RuinaModStudio.Models.UserSettings::set_RecentProjects
  IL_0093: ldloc.3
  IL_0094: ldarg.2
  IL_0095: callvirt 0x06001ACD  // RuinaModStudio.Models.UserSettings::get_ReopenLastProject
  IL_009A: callvirt 0x06001ACE  // RuinaModStudio.Models.UserSettings::set_ReopenLastProject
  IL_009F: ldloc.3
  IL_00A0: ldarg.2
  IL_00A1: callvirt 0x06001ACF  // RuinaModStudio.Models.UserSettings::get_RecentProjectLimit
  IL_00A6: callvirt 0x06001AD0  // RuinaModStudio.Models.UserSettings::set_RecentProjectLimit
  IL_00AB: ldloc.3
  IL_00AC: ldc.i4.0
  IL_00AD: callvirt 0x06001ADE  // RuinaModStudio.Models.UserSettings::set_OfferProfiles
  IL_00B2: ldloc.3
  IL_00B3: stloc.s 4
  IL_00B5: leave.s IL_00C1
  IL_00B7: ldloc.1
  IL_00B8: brfalse.s IL_00C0
  IL_00BA: ldloc.1
  IL_00BB: callvirt 0x0A00005F  // System.IDisposable::Dispose
  IL_00C0: endfinally
  IL_00C1: ldloc.s 4
  IL_00C3: ret
.eh.small 2 25 158 183 10 0
.end

.method 0x06001906 RuinaModStudio.Services.UserSettingsService::ProjectDefaults
.header 0x3013 4 0x1100055b
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: ldarg.2
  IL_0003: ldc.i4.1
  IL_0004: call 0x06001905  // RuinaModStudio.Services.UserSettingsService::ForProject
  IL_0009: stloc.0
  IL_000A: ldloc.0
  IL_000B: ldarg.2
  IL_000C: bne.un.s IL_0015
  IL_000E: ldarg.2
  IL_000F: call 0x06001903  // RuinaModStudio.Services.UserSettingsService::Snapshot
  IL_0014: stloc.0
  IL_0015: ldloc.0
  IL_0016: ldarg.1
  IL_0017: callvirt 0x06001AE8  // RuinaModStudio.Models.UserSettings::set_ProjectScope
  IL_001C: ldloc.0
  IL_001D: ldc.i4.0
  IL_001E: callvirt 0x06001ADE  // RuinaModStudio.Models.UserSettings::set_OfferProfiles
  IL_0023: ldloc.0
  IL_0024: ret
.end

.method 0x06001907 RuinaModStudio.Services.UserSettingsService::SuspendProject
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: callvirt 0x06001AE7  // RuinaModStudio.Models.UserSettings::get_ProjectScope
  IL_0006: brfalse.s IL_0010
  IL_0008: ldarg.0
  IL_0009: ldarg.1
  IL_000A: ldc.i4.0
  IL_000B: call 0x06001904  // RuinaModStudio.Services.UserSettingsService::StoreProjectProfile
  IL_0010: ret
.end

.method 0x06001908 RuinaModStudio.Services.UserSettingsService::StagePreferences
.header 0x301b 5 0x1100055c
  IL_0000: ldarg.0
  IL_0001: ldfld 0x040015EC  // RuinaModStudio.Services.UserSettingsService::_directory
  IL_0006: ldstr 0x7002B339  // "Preferences"
  IL_000B: ldstr 0x70006F89  // "Transfer"
  IL_0010: call 0x0A0000FF  // System.Guid::NewGuid
  IL_0015: stloc.3
  IL_0016: ldloca.s 3
  IL_0018: ldstr 0x700014BB  // "N"
  IL_001D: call 0x0A00045E  // System.Guid::ToString
  IL_0022: call 0x0A00045F  // System.IO.Path::Combine
  IL_0027: stloc.0
  IL_0028: ldloc.0
  IL_0029: call 0x0A0002FB  // System.IO.Directory::CreateDirectory
  IL_002E: pop
  IL_002F: ldloc.0
  IL_0030: ldstr 0x7002B37B  // "preferences.json"
  IL_0035: call 0x0A00010B  // System.IO.Path::Combine
  IL_003A: stloc.1
  IL_003B: ldloc.0
  IL_003C: ldstr 0x7002B39D  // "templates.zip"
  IL_0041: call 0x0A00010B  // System.IO.Path::Combine
  IL_0046: stloc.2
  IL_0047: ldarg.1
  IL_0048: ldloc.1
  IL_0049: ldloc.2
  IL_004A: callvirt 0x0A000CD1  // ::Invoke
  IL_004F: stloc.s 4
  IL_0051: leave.s IL_0066
  IL_0053: ldloc.1
  IL_0054: call 0x0A00053D  // System.IO.File::Delete
  IL_0059: ldloc.2
  IL_005A: call 0x0A00053D  // System.IO.File::Delete
  IL_005F: ldloc.0
  IL_0060: call 0x0A00090B  // System.IO.Directory::Delete
  IL_0065: endfinally
  IL_0066: ldloc.s 4
  IL_0068: ret
.eh.small 2 71 12 83 19 0
.end

.method 0x06001909 RuinaModStudio.Services.UserSettingsService::ExportBundle
.header 0x3013 3 0x1100055d
  IL_0000: newobj 0x06001940  // <>c__DisplayClass25_0::.ctor
  IL_0005: stloc.0
  IL_0006: ldloc.0
  IL_0007: ldarg.0
  IL_0008: stfld 0x04001601  // <>c__DisplayClass25_0::<>4__this
  IL_000D: ldloc.0
  IL_000E: ldarg.2
  IL_000F: stfld 0x04001602  // <>c__DisplayClass25_0::current
  IL_0014: ldloc.0
  IL_0015: ldarg.3
  IL_0016: stfld 0x04001603  // <>c__DisplayClass25_0::library
  IL_001B: ldloc.0
  IL_001C: ldarg.1
  IL_001D: stfld 0x04001604  // <>c__DisplayClass25_0::path
  IL_0022: ldloc.0
  IL_0023: ldfld 0x04001604  // <>c__DisplayClass25_0::path
  IL_0028: ldstr 0x7000E280  // ".zip"
  IL_002D: ldc.i4.5
  IL_002E: callvirt 0x0A000354  // System.String::EndsWith
  IL_0033: brtrue.s IL_0040
  IL_0035: ldstr 0x7002B3B9  // "请选择 ZIP 文件。"
  IL_003A: newobj 0x0A0001F7  // System.IO.InvalidDataException::.ctor
  IL_003F: throw
  IL_0040: ldarg.0
  IL_0041: ldloc.0
  IL_0042: ldftn 0x06001941  // <>c__DisplayClass25_0::<ExportBundle>b__0
  IL_0048: newobj 0x0A000CD2  // ::.ctor
  IL_004D: call 0x2B0005FA  // RuinaModStudio.Services.UserSettingsService::StagePreferences
  IL_0052: pop
  IL_0053: ret
.end

.method 0x0600190A RuinaModStudio.Services.UserSettingsService::RestoreBundle
.header 0x3013 3 0x1100055e
  IL_0000: newobj 0x06001944  // <>c__DisplayClass26_0::.ctor
  IL_0005: stloc.0
  IL_0006: ldloc.0
  IL_0007: ldarg.1
  IL_0008: stfld 0x04001607  // <>c__DisplayClass26_0::path
  IL_000D: ldloc.0
  IL_000E: ldarg.0
  IL_000F: stfld 0x04001608  // <>c__DisplayClass26_0::<>4__this
  IL_0014: ldloc.0
  IL_0015: ldarg.2
  IL_0016: stfld 0x04001609  // <>c__DisplayClass26_0::existing
  IL_001B: ldloc.0
  IL_001C: ldarg.s 4
  IL_001E: stfld 0x0400160A  // <>c__DisplayClass26_0::validate
  IL_0023: ldloc.0
  IL_0024: ldarg.3
  IL_0025: stfld 0x0400160B  // <>c__DisplayClass26_0::library
  IL_002A: ldarg.0
  IL_002B: ldloc.0
  IL_002C: ldftn 0x06001945  // <>c__DisplayClass26_0::<RestoreBundle>b__0
  IL_0032: newobj 0x0A000CD3  // ::.ctor
  IL_0037: call 0x2B0005FB  // RuinaModStudio.Services.UserSettingsService::StagePreferences
  IL_003C: ret
.end

.method 0x0600190B RuinaModStudio.Services.UserSettingsService::<Normalize>g__Commands|6_5
.header 0x3013 3 0x0
  IL_0000: ldarg.0
  IL_0001: dup
  IL_0002: brtrue.s IL_000A
  IL_0004: pop
  IL_0005: newobj 0x0A00016A  // ::.ctor
  IL_000A: ldsfld 0x040015F8  // <>c::<>9__6_9
  IL_000F: dup
  IL_0010: brtrue.s IL_0029
  IL_0012: pop
  IL_0013: ldsfld 0x040015F1  // <>c::<>9
  IL_0018: ldftn 0x06001935  // <>c::<Normalize>b__6_9
  IL_001E: newobj 0x0A0000B3  // ::.ctor
  IL_0023: dup
  IL_0024: stsfld 0x040015F8  // <>c::<>9__6_9
  IL_0029: call 0x2B000002  // System.Linq.Enumerable::Where
  IL_002E: call 0x0A000241  // System.StringComparer::get_OrdinalIgnoreCase
  IL_0033: call 0x2B000284  // System.Linq.Enumerable::Distinct
  IL_0038: ldc.i4 128
  IL_003D: call 0x2B000099  // System.Linq.Enumerable::Take
  IL_0042: call 0x2B000036  // System.Linq.Enumerable::ToList
  IL_0047: ret
.end

.method 0x0600190C RuinaModStudio.Services.UserSettingsService::<RestoreBundle>g__Extract|26_1
.header 0x301b 4 0x1100055f
  IL_0000: ldarg.2
  IL_0001: ldfld 0x0400160C  // <>c__DisplayClass26_1::archive
  IL_0006: ldarg.0
  IL_0007: call 0x0A0000E0  // System.IO.Path::GetFileName
  IL_000C: callvirt 0x0A00096F  // System.IO.Compression.ZipArchive::GetEntry
  IL_0011: stloc.0
  IL_0012: ldloc.0
  IL_0013: brfalse.s IL_001F
  IL_0015: ldloc.0
  IL_0016: callvirt 0x0A0008C0  // System.IO.Compression.ZipArchiveEntry::get_Length
  IL_001B: ldarg.1
  IL_001C: conv.i8
  IL_001D: ble.s IL_002A
  IL_001F: ldstr 0x7002B3D1  // "偏好备份缺失或超出大小限制。"
  IL_0024: newobj 0x0A0001F7  // System.IO.InvalidDataException::.ctor
  IL_0029: throw
  IL_002A: ldloc.0
  IL_002B: callvirt 0x0A0008C8  // System.IO.Compression.ZipArchiveEntry::Open
  IL_0030: stloc.1
  IL_0031: ldarg.0
  IL_0032: ldc.i4.1
  IL_0033: ldc.i4.2
  IL_0034: newobj 0x0A000CD4  // System.IO.FileStream::.ctor
  IL_0039: stloc.2
  IL_003A: ldc.i4 65536
  IL_003F: newarr 0x010001C0  // System.Byte
  IL_0044: stloc.3
  IL_0045: br.s IL_006E
  IL_0047: ldloc.2
  IL_0048: callvirt 0x0A0008D5  // System.IO.Stream::get_Length
  IL_004D: ldloc.s 4
  IL_004F: conv.i8
  IL_0050: add
  IL_0051: ldloc.0
  IL_0052: callvirt 0x0A0008C0  // System.IO.Compression.ZipArchiveEntry::get_Length
  IL_0057: ble.s IL_0064
  IL_0059: ldstr 0x7002B3EF  // "备份长度不符。"
  IL_005E: newobj 0x0A0001F7  // System.IO.InvalidDataException::.ctor
  IL_0063: throw
  IL_0064: ldloc.2
  IL_0065: ldloc.3
  IL_0066: ldc.i4.0
  IL_0067: ldloc.s 4
  IL_0069: callvirt 0x0A0008CA  // System.IO.Stream::Write
  IL_006E: ldloc.1
  IL_006F: ldloc.3
  IL_0070: call 0x0A0008CB  // ::op_Implicit
  IL_0075: callvirt 0x0A0008CC  // System.IO.Stream::Read
  IL_007A: dup
  IL_007B: stloc.s 4
  IL_007D: ldc.i4.0
  IL_007E: bgt.s IL_0047
  IL_0080: ldloc.2
  IL_0081: callvirt 0x0A0008D5  // System.IO.Stream::get_Length
  IL_0086: ldloc.0
  IL_0087: callvirt 0x0A0008C0  // System.IO.Compression.ZipArchiveEntry::get_Length
  IL_008C: beq.s IL_0099
  IL_008E: ldstr 0x7002B3FF  // "偏好备份不完整。"
  IL_0093: newobj 0x0A0001F7  // System.IO.InvalidDataException::.ctor
  IL_0098: throw
  IL_0099: leave.s IL_00AF
  IL_009B: ldloc.2
  IL_009C: brfalse.s IL_00A4
  IL_009E: ldloc.2
  IL_009F: callvirt 0x0A00005F  // System.IDisposable::Dispose
  IL_00A4: endfinally
  IL_00A5: ldloc.1
  IL_00A6: brfalse.s IL_00AE
  IL_00A8: ldloc.1
  IL_00A9: callvirt 0x0A00005F  // System.IDisposable::Dispose
  IL_00AE: endfinally
  IL_00AF: ret
.eh.small 2 58 97 155 10 0
.eh.small 2 49 116 165 10 0
.end

.method 0x0600190D Profile::.ctor
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x040015ED  // Profile::<Product>k__BackingField
  IL_0007: ldarg.0
  IL_0008: ldarg.2
  IL_0009: stfld 0x040015EE  // Profile::<Settings>k__BackingField
  IL_000E: ldarg.0
  IL_000F: call 0x0A000008  // System.Object::.ctor
  IL_0014: ret
.end

.method 0x0600190E Profile::get_EqualityContract
.header 0x2 8 0x0
  IL_0000: ldtoken 0x02000414  // Profile
  IL_0005: call 0x0A000083  // System.Type::GetTypeFromHandle
  IL_000A: ret
.end

.method 0x0600190F Profile::get_Product
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x040015ED  // Profile::<Product>k__BackingField
  IL_0006: ret
.end

.method 0x06001910 Profile::set_Product
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x040015ED  // Profile::<Product>k__BackingField
  IL_0007: ret
.end

.method 0x06001911 Profile::get_Settings
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x040015EE  // Profile::<Settings>k__BackingField
  IL_0006: ret
.end

.method 0x06001912 Profile::set_Settings
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x040015EE  // Profile::<Settings>k__BackingField
  IL_0007: ret
.end

.method 0x06001913 Profile::ToString
.header 0x3013 2 0x1100001c
  IL_0000: newobj 0x0A000174  // System.Text.StringBuilder::.ctor
  IL_0005: stloc.0
  IL_0006: ldloc.0
  IL_0007: ldstr 0x7002B411  // "Profile"
  IL_000C: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0011: pop
  IL_0012: ldloc.0
  IL_0013: ldstr 0x7000189D  // " { "
  IL_0018: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_001D: pop
  IL_001E: ldarg.0
  IL_001F: ldloc.0
  IL_0020: call 0x06001914  // Profile::PrintMembers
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

.method 0x06001914 Profile::PrintMembers
.header 0x2 8 0x0
  IL_0000: call 0x0A000177  // System.Runtime.CompilerServices.RuntimeHelpers::EnsureSufficientExecutionStack
  IL_0005: ldarg.1
  IL_0006: ldstr 0x700227E4  // "Product = "
  IL_000B: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0010: pop
  IL_0011: ldarg.1
  IL_0012: ldarg.0
  IL_0013: call 0x0600190F  // Profile::get_Product
  IL_0018: callvirt 0x0A000178  // System.Text.StringBuilder::Append
  IL_001D: pop
  IL_001E: ldarg.1
  IL_001F: ldstr 0x7002B421  // ", Settings = "
  IL_0024: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0029: pop
  IL_002A: ldarg.1
  IL_002B: ldarg.0
  IL_002C: call 0x06001911  // Profile::get_Settings
  IL_0031: callvirt 0x0A000178  // System.Text.StringBuilder::Append
  IL_0036: pop
  IL_0037: ldc.i4.1
  IL_0038: ret
.end

.method 0x06001915 Profile::op_Inequality
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: call 0x06001916  // Profile::op_Equality
  IL_0007: ldc.i4.0
  IL_0008: ceq
  IL_000A: ret
.end

.method 0x06001916 Profile::op_Equality
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: beq.s IL_0011
  IL_0004: ldarg.0
  IL_0005: brfalse.s IL_000F
  IL_0007: ldarg.0
  IL_0008: ldarg.1
  IL_0009: callvirt 0x06001919  // Profile::Equals
  IL_000E: ret
  IL_000F: ldc.i4.0
  IL_0010: ret
  IL_0011: ldc.i4.1
  IL_0012: ret
.end

.method 0x06001917 Profile::GetHashCode
.header 0x2 8 0x0
  IL_0000: call 0x0A000179  // ::get_Default
  IL_0005: ldarg.0
  IL_0006: call 0x0600190E  // Profile::get_EqualityContract
  IL_000B: callvirt 0x0A00017A  // ::GetHashCode
  IL_0010: ldc.i4 -1521134295
  IL_0015: mul
  IL_0016: call 0x0A00017B  // ::get_Default
  IL_001B: ldarg.0
  IL_001C: ldfld 0x040015ED  // Profile::<Product>k__BackingField
  IL_0021: callvirt 0x0A00017C  // ::GetHashCode
  IL_0026: add
  IL_0027: ldc.i4 -1521134295
  IL_002C: mul
  IL_002D: call 0x0A000CD5  // ::get_Default
  IL_0032: ldarg.0
  IL_0033: ldfld 0x040015EE  // Profile::<Settings>k__BackingField
  IL_0038: callvirt 0x0A000CD6  // ::GetHashCode
  IL_003D: add
  IL_003E: ret
.end

.method 0x06001918 Profile::Equals
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: isinst 0x02000414  // Profile
  IL_0007: call 0x06001919  // Profile::Equals
  IL_000C: ret
.end

.method 0x06001919 Profile::Equals
.header 0x3013 3 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: beq.s IL_004B
  IL_0004: ldarg.1
  IL_0005: brfalse.s IL_0049
  IL_0007: ldarg.0
  IL_0008: call 0x0600190E  // Profile::get_EqualityContract
  IL_000D: ldarg.1
  IL_000E: callvirt 0x0600190E  // Profile::get_EqualityContract
  IL_0013: call 0x0A00017F  // System.Type::op_Equality
  IL_0018: brfalse.s IL_0049
  IL_001A: call 0x0A00017B  // ::get_Default
  IL_001F: ldarg.0
  IL_0020: ldfld 0x040015ED  // Profile::<Product>k__BackingField
  IL_0025: ldarg.1
  IL_0026: ldfld 0x040015ED  // Profile::<Product>k__BackingField
  IL_002B: callvirt 0x0A000180  // ::Equals
  IL_0030: brfalse.s IL_0049
  IL_0032: call 0x0A000CD5  // ::get_Default
  IL_0037: ldarg.0
  IL_0038: ldfld 0x040015EE  // Profile::<Settings>k__BackingField
  IL_003D: ldarg.1
  IL_003E: ldfld 0x040015EE  // Profile::<Settings>k__BackingField
  IL_0043: callvirt 0x0A000CD7  // ::Equals
  IL_0048: ret
  IL_0049: ldc.i4.0
  IL_004A: ret
  IL_004B: ldc.i4.1
  IL_004C: ret
.end

.method 0x0600191A Profile::<Clone>$
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: newobj 0x0600191B  // Profile::.ctor
  IL_0006: ret
.end

.method 0x0600191B Profile::.ctor
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x0A000008  // System.Object::.ctor
  IL_0006: ldarg.0
  IL_0007: ldarg.1
  IL_0008: ldfld 0x040015ED  // Profile::<Product>k__BackingField
  IL_000D: stfld 0x040015ED  // Profile::<Product>k__BackingField
  IL_0012: ldarg.0
  IL_0013: ldarg.1
  IL_0014: ldfld 0x040015EE  // Profile::<Settings>k__BackingField
  IL_0019: stfld 0x040015EE  // Profile::<Settings>k__BackingField
  IL_001E: ret
.end

.method 0x0600191C Profile::Deconstruct
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: ldarg.0
  IL_0002: call 0x0600190F  // Profile::get_Product
  IL_0007: stind.ref
  IL_0008: ldarg.2
  IL_0009: ldarg.0
  IL_000A: call 0x06001911  // Profile::get_Settings
  IL_000F: stind.ref
  IL_0010: ret
.end

.method 0x0600191D ProjectProfile::.ctor
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x040015EF  // ProjectProfile::<Enabled>k__BackingField
  IL_0007: ldarg.0
  IL_0008: ldarg.2
  IL_0009: stfld 0x040015F0  // ProjectProfile::<Settings>k__BackingField
  IL_000E: ldarg.0
  IL_000F: call 0x0A000008  // System.Object::.ctor
  IL_0014: ret
.end

.method 0x0600191E ProjectProfile::get_EqualityContract
.header 0x2 8 0x0
  IL_0000: ldtoken 0x02000415  // ProjectProfile
  IL_0005: call 0x0A000083  // System.Type::GetTypeFromHandle
  IL_000A: ret
.end

.method 0x0600191F ProjectProfile::get_Enabled
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x040015EF  // ProjectProfile::<Enabled>k__BackingField
  IL_0006: ret
.end

.method 0x06001920 ProjectProfile::set_Enabled
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x040015EF  // ProjectProfile::<Enabled>k__BackingField
  IL_0007: ret
.end

.method 0x06001921 ProjectProfile::get_Settings
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x040015F0  // ProjectProfile::<Settings>k__BackingField
  IL_0006: ret
.end

.method 0x06001922 ProjectProfile::set_Settings
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x040015F0  // ProjectProfile::<Settings>k__BackingField
  IL_0007: ret
.end

.method 0x06001923 ProjectProfile::ToString
.header 0x3013 2 0x1100001c
  IL_0000: newobj 0x0A000174  // System.Text.StringBuilder::.ctor
  IL_0005: stloc.0
  IL_0006: ldloc.0
  IL_0007: ldstr 0x7002B43D  // "ProjectProfile"
  IL_000C: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0011: pop
  IL_0012: ldloc.0
  IL_0013: ldstr 0x7000189D  // " { "
  IL_0018: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_001D: pop
  IL_001E: ldarg.0
  IL_001F: ldloc.0
  IL_0020: call 0x06001924  // ProjectProfile::PrintMembers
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

.method 0x06001924 ProjectProfile::PrintMembers
.header 0x3013 2 0x1100000a
  IL_0000: call 0x0A000177  // System.Runtime.CompilerServices.RuntimeHelpers::EnsureSufficientExecutionStack
  IL_0005: ldarg.1
  IL_0006: ldstr 0x7002B45B  // "Enabled = "
  IL_000B: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0010: pop
  IL_0011: ldarg.1
  IL_0012: ldarg.0
  IL_0013: call 0x0600191F  // ProjectProfile::get_Enabled
  IL_0018: stloc.0
  IL_0019: ldloca.s 0
  IL_001B: constrained. 0x010000D4  // System.Boolean
  IL_0021: callvirt 0x0A00001C  // System.Object::ToString
  IL_0026: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_002B: pop
  IL_002C: ldarg.1
  IL_002D: ldstr 0x7002B421  // ", Settings = "
  IL_0032: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0037: pop
  IL_0038: ldarg.1
  IL_0039: ldarg.0
  IL_003A: call 0x06001921  // ProjectProfile::get_Settings
  IL_003F: callvirt 0x0A000178  // System.Text.StringBuilder::Append
  IL_0044: pop
  IL_0045: ldc.i4.1
  IL_0046: ret
.end

.method 0x06001925 ProjectProfile::op_Inequality
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: call 0x06001926  // ProjectProfile::op_Equality
  IL_0007: ldc.i4.0
  IL_0008: ceq
  IL_000A: ret
.end

.method 0x06001926 ProjectProfile::op_Equality
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: beq.s IL_0011
  IL_0004: ldarg.0
  IL_0005: brfalse.s IL_000F
  IL_0007: ldarg.0
  IL_0008: ldarg.1
  IL_0009: callvirt 0x06001929  // ProjectProfile::Equals
  IL_000E: ret
  IL_000F: ldc.i4.0
  IL_0010: ret
  IL_0011: ldc.i4.1
  IL_0012: ret
.end

.method 0x06001927 ProjectProfile::GetHashCode
.header 0x2 8 0x0
  IL_0000: call 0x0A000179  // ::get_Default
  IL_0005: ldarg.0
  IL_0006: call 0x0600191E  // ProjectProfile::get_EqualityContract
  IL_000B: callvirt 0x0A00017A  // ::GetHashCode
  IL_0010: ldc.i4 -1521134295
  IL_0015: mul
  IL_0016: call 0x0A000896  // ::get_Default
  IL_001B: ldarg.0
  IL_001C: ldfld 0x040015EF  // ProjectProfile::<Enabled>k__BackingField
  IL_0021: callvirt 0x0A000897  // ::GetHashCode
  IL_0026: add
  IL_0027: ldc.i4 -1521134295
  IL_002C: mul
  IL_002D: call 0x0A000CD5  // ::get_Default
  IL_0032: ldarg.0
  IL_0033: ldfld 0x040015F0  // ProjectProfile::<Settings>k__BackingField
  IL_0038: callvirt 0x0A000CD6  // ::GetHashCode
  IL_003D: add
  IL_003E: ret
.end

.method 0x06001928 ProjectProfile::Equals
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: isinst 0x02000415  // ProjectProfile
  IL_0007: call 0x06001929  // ProjectProfile::Equals
  IL_000C: ret
.end

.method 0x06001929 ProjectProfile::Equals
.header 0x3013 3 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: beq.s IL_004B
  IL_0004: ldarg.1
  IL_0005: brfalse.s IL_0049
  IL_0007: ldarg.0
  IL_0008: call 0x0600191E  // ProjectProfile::get_EqualityContract
  IL_000D: ldarg.1
  IL_000E: callvirt 0x0600191E  // ProjectProfile::get_EqualityContract
  IL_0013: call 0x0A00017F  // System.Type::op_Equality
  IL_0018: brfalse.s IL_0049
  IL_001A: call 0x0A000896  // ::get_Default
  IL_001F: ldarg.0
  IL_0020: ldfld 0x040015EF  // ProjectProfile::<Enabled>k__BackingField
  IL_0025: ldarg.1
  IL_0026: ldfld 0x040015EF  // ProjectProfile::<Enabled>k__BackingField
  IL_002B: callvirt 0x0A00089A  // ::Equals
  IL_0030: brfalse.s IL_0049
  IL_0032: call 0x0A000CD5  // ::get_Default
  IL_0037: ldarg.0
  IL_0038: ldfld 0x040015F0  // ProjectProfile::<Settings>k__BackingField
  IL_003D: ldarg.1
  IL_003E: ldfld 0x040015F0  // ProjectProfile::<Settings>k__BackingField
  IL_0043: callvirt 0x0A000CD7  // ::Equals
  IL_0048: ret
  IL_0049: ldc.i4.0
  IL_004A: ret
  IL_004B: ldc.i4.1
  IL_004C: ret
.end

.method 0x0600192A ProjectProfile::<Clone>$
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: newobj 0x0600192B  // ProjectProfile::.ctor
  IL_0006: ret
.end

.method 0x0600192B ProjectProfile::.ctor
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x0A000008  // System.Object::.ctor
  IL_0006: ldarg.0
  IL_0007: ldarg.1
  IL_0008: ldfld 0x040015EF  // ProjectProfile::<Enabled>k__BackingField
  IL_000D: stfld 0x040015EF  // ProjectProfile::<Enabled>k__BackingField
  IL_0012: ldarg.0
  IL_0013: ldarg.1
  IL_0014: ldfld 0x040015F0  // ProjectProfile::<Settings>k__BackingField
  IL_0019: stfld 0x040015F0  // ProjectProfile::<Settings>k__BackingField
  IL_001E: ret
.end

.method 0x0600192C ProjectProfile::Deconstruct
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: ldarg.0
  IL_0002: call 0x0600191F  // ProjectProfile::get_Enabled
  IL_0007: stind.i1
  IL_0008: ldarg.2
  IL_0009: ldarg.0
  IL_000A: call 0x06001921  // ProjectProfile::get_Settings
  IL_000F: stind.ref
  IL_0010: ret
.end

.method 0x0600192D <>c::.cctor
.header 0x2 8 0x0
  IL_0000: newobj 0x0600192E  // <>c::.ctor
  IL_0005: stsfld 0x040015F1  // <>c::<>9
  IL_000A: ret
.end

.method 0x06001933 <>c::<Normalize>b__6_3
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: brtrue.s IL_0005
  IL_0003: ldc.i4.0
  IL_0004: ret
  IL_0005: ldarg.1
  IL_0006: call 0x0A0000D0  // System.String::get_Length
  IL_000B: ldc.i4.s 64
  IL_000D: ceq
  IL_000F: ret
.end

.method 0x06001935 <>c::<Normalize>b__6_9
.header 0x3013 2 0x11000560
  IL_0000: ldarg.1
  IL_0001: brtrue.s IL_000E
  IL_0003: ldloca.s 2
  IL_0005: initobj 0x1B000040
  IL_000B: ldloc.2
  IL_000C: br.s IL_0019
  IL_000E: ldarg.1
  IL_000F: call 0x0A0000D0  // System.String::get_Length
  IL_0014: newobj 0x0A0001D7  // ::.ctor
  IL_0019: stloc.0
  IL_001A: ldloca.s 0
  IL_001C: call 0x0A0001D8  // ::get_HasValue
  IL_0021: brfalse.s IL_0038
  IL_0023: ldloca.s 0
  IL_0025: call 0x0A0001DA  // ::GetValueOrDefault
  IL_002A: stloc.1
  IL_002B: ldloc.1
  IL_002C: ldc.i4.0
  IL_002D: ble.s IL_0038
  IL_002F: ldloc.1
  IL_0030: ldc.i4.s 64
  IL_0032: cgt
  IL_0034: ldc.i4.0
  IL_0035: ceq
  IL_0037: ret
  IL_0038: ldc.i4.0
  IL_0039: ret
.end

.method 0x06001936 <>c::<Normalize>b__6_6
.header 0x3013 2 0x11000020
  IL_0000: ldarga.s 1
  IL_0002: call 0x0A000CD8  // ::get_Key
  IL_0007: callvirt 0x0A0000D0  // System.String::get_Length
  IL_000C: stloc.0
  IL_000D: ldloc.0
  IL_000E: ldc.i4.0
  IL_000F: ble.s IL_0024
  IL_0011: ldloc.0
  IL_0012: ldc.i4.s 32
  IL_0014: bgt.s IL_0024
  IL_0016: ldarga.s 1
  IL_0018: call 0x0A000CD9  // ::get_Value
  IL_001D: ldnull
  IL_001E: call 0x06001B04  // RuinaModStudio.Models.StudioLayout::op_Inequality
  IL_0023: ret
  IL_0024: ldc.i4.0
  IL_0025: ret
.end

.method 0x06001937 <>c::<Normalize>b__6_7
.header 0x3013 2 0x11000560
  IL_0000: ldarg.1
  IL_0001: brtrue.s IL_000E
  IL_0003: ldloca.s 2
  IL_0005: initobj 0x1B000040
  IL_000B: ldloc.2
  IL_000C: br.s IL_0019
  IL_000E: ldarg.1
  IL_000F: call 0x0A0000D0  // System.String::get_Length
  IL_0014: newobj 0x0A0001D7  // ::.ctor
  IL_0019: stloc.0
  IL_001A: ldloca.s 0
  IL_001C: call 0x0A0001D8  // ::get_HasValue
  IL_0021: brfalse.s IL_003B
  IL_0023: ldloca.s 0
  IL_0025: call 0x0A0001DA  // ::GetValueOrDefault
  IL_002A: stloc.1
  IL_002B: ldloc.1
  IL_002C: ldc.i4.0
  IL_002D: ble.s IL_003B
  IL_002F: ldloc.1
  IL_0030: ldc.i4 128
  IL_0035: cgt
  IL_0037: ldc.i4.0
  IL_0038: ceq
  IL_003A: ret
  IL_003B: ldc.i4.0
  IL_003C: ret
.end

.method 0x0600193B <>c__DisplayClass10_0::<Save>b__0
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: ldarg.0
  IL_0002: ldfld 0x040015FD  // <>c__DisplayClass10_0::disk
  IL_0007: newobj 0x0A0009E1  // System.Text.Json.JsonSerializerOptions::.ctor
  IL_000C: dup
  IL_000D: ldc.i4.1
  IL_000E: callvirt 0x0A0000FD  // System.Text.Json.JsonSerializerOptions::set_WriteIndented
  IL_0013: call 0x2B0005FC  // System.Text.Json.JsonSerializer::Serialize
  IL_0018: ret
.end

.method 0x0600193D <>c__DisplayClass13_0::<ExportPreferences>b__0
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: ldstr 0x70020CF1  // "RuinaModStudio"
  IL_0006: ldarg.0
  IL_0007: ldfld 0x040015FE  // <>c__DisplayClass13_0::copy
  IL_000C: newobj 0x0600190D  // Profile::.ctor
  IL_0011: ldnull
  IL_0012: call 0x2B0005FD  // System.Text.Json.JsonSerializer::Serialize
  IL_0017: ret
.end

.method 0x0600193F <>c__DisplayClass20_0::<StoreProjectProfile>b__0
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: ldarg.0
  IL_0002: ldfld 0x040015FF  // <>c__DisplayClass20_0::enabled
  IL_0007: ldarg.0
  IL_0008: ldfld 0x04001600  // <>c__DisplayClass20_0::profile
  IL_000D: newobj 0x0600191D  // ProjectProfile::.ctor
  IL_0012: ldnull
  IL_0013: call 0x2B0005FE  // System.Text.Json.JsonSerializer::Serialize
  IL_0018: ret
.end

.method 0x06001941 <>c__DisplayClass25_0::<ExportBundle>b__0
.header 0x3013 3 0x11000561
  IL_0000: newobj 0x06001942  // <>c__DisplayClass25_1::.ctor
  IL_0005: stloc.0
  IL_0006: ldloc.0
  IL_0007: ldarg.1
  IL_0008: stfld 0x04001605  // <>c__DisplayClass25_1::prefs
  IL_000D: ldloc.0
  IL_000E: ldarg.2
  IL_000F: stfld 0x04001606  // <>c__DisplayClass25_1::templates
  IL_0014: ldarg.0
  IL_0015: ldfld 0x04001601  // <>c__DisplayClass25_0::<>4__this
  IL_001A: ldloc.0
  IL_001B: ldfld 0x04001605  // <>c__DisplayClass25_1::prefs
  IL_0020: ldarg.0
  IL_0021: ldfld 0x04001602  // <>c__DisplayClass25_0::current
  IL_0026: call 0x060018FF  // RuinaModStudio.Services.UserSettingsService::ExportPreferences
  IL_002B: ldarg.0
  IL_002C: ldfld 0x04001603  // <>c__DisplayClass25_0::library
  IL_0031: ldloc.0
  IL_0032: ldfld 0x04001606  // <>c__DisplayClass25_1::templates
  IL_0037: callvirt 0x06001958  // RuinaModStudio.Services.UserTemplateService::ExportAll
  IL_003C: ldarg.0
  IL_003D: ldfld 0x04001604  // <>c__DisplayClass25_0::path
  IL_0042: ldloc.0
  IL_0043: ldftn 0x06001943  // <>c__DisplayClass25_1::<ExportBundle>b__1
  IL_0049: newobj 0x0A0002FE  // ::.ctor
  IL_004E: ldc.i4.0
  IL_004F: call 0x060018F4  // RuinaModStudio.Services.UserDataFile::Write
  IL_0054: ldc.i4.1
  IL_0055: ret
.end

.method 0x06001943 <>c__DisplayClass25_1::<ExportBundle>b__1
.header 0x301b 4 0x11000438
  IL_0000: ldarg.1
  IL_0001: ldc.i4.1
  IL_0002: ldc.i4.1
  IL_0003: newobj 0x0A000ACB  // System.IO.Compression.ZipArchive::.ctor
  IL_0008: stloc.0
  IL_0009: ldloc.0
  IL_000A: ldarg.0
  IL_000B: ldfld 0x04001605  // <>c__DisplayClass25_1::prefs
  IL_0010: ldstr 0x7002B37B  // "preferences.json"
  IL_0015: call 0x0A000CDA  // System.IO.Compression.ZipFileExtensions::CreateEntryFromFile
  IL_001A: pop
  IL_001B: ldloc.0
  IL_001C: ldarg.0
  IL_001D: ldfld 0x04001606  // <>c__DisplayClass25_1::templates
  IL_0022: ldstr 0x7002B39D  // "templates.zip"
  IL_0027: ldc.i4.2
  IL_0028: call 0x0A000ACC  // System.IO.Compression.ZipFileExtensions::CreateEntryFromFile
  IL_002D: pop
  IL_002E: leave.s IL_003A
  IL_0030: ldloc.0
  IL_0031: brfalse.s IL_0039
  IL_0033: ldloc.0
  IL_0034: callvirt 0x0A00005F  // System.IDisposable::Dispose
  IL_0039: endfinally
  IL_003A: ret
.eh.small 2 9 39 48 10 0
.end

.method 0x06001945 <>c__DisplayClass26_0::<RestoreBundle>b__0
.header 0x301b 3 0x11000562
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04001607  // <>c__DisplayClass26_0::path
  IL_0006: call 0x0A0002FD  // System.IO.File::OpenRead
  IL_000B: stloc.1
  IL_000C: ldloc.1
  IL_000D: callvirt 0x0A0008D5  // System.IO.Stream::get_Length
  IL_0012: ldc.i4 73400320
  IL_0017: conv.i8
  IL_0018: ble.s IL_0025
  IL_001A: ldstr 0x7002B471  // "偏好备份超过 70 MiB。"
  IL_001F: newobj 0x0A0001F7  // System.IO.InvalidDataException::.ctor
  IL_0024: throw
  IL_0025: ldloca.s 0
  IL_0027: ldloc.1
  IL_0028: ldc.i4.0
  IL_0029: newobj 0x0A00095D  // System.IO.Compression.ZipArchive::.ctor
  IL_002E: stfld 0x0400160C  // <>c__DisplayClass26_1::archive
  IL_0033: ldloc.0
  IL_0034: ldfld 0x0400160C  // <>c__DisplayClass26_1::archive
  IL_0039: callvirt 0x0A0008BA  // System.IO.Compression.ZipArchive::get_Entries
  IL_003E: callvirt 0x0A000922  // ::get_Count
  IL_0043: ldc.i4.2
  IL_0044: beq.s IL_0051
  IL_0046: ldstr 0x7002B48F  // "备份应包含偏好和个人模板两项。"
  IL_004B: newobj 0x0A0001F7  // System.IO.InvalidDataException::.ctor
  IL_0050: throw
  IL_0051: ldarg.1
  IL_0052: ldc.i4 1048576
  IL_0057: ldloca.s 0
  IL_0059: call 0x0600190C  // RuinaModStudio.Services.UserSettingsService::<RestoreBundle>g__Extract|26_1
  IL_005E: ldarg.2
  IL_005F: ldc.i4 71303168
  IL_0064: ldloca.s 0
  IL_0066: call 0x0600190C  // RuinaModStudio.Services.UserSettingsService::<RestoreBundle>g__Extract|26_1
  IL_006B: ldarg.0
  IL_006C: ldfld 0x04001608  // <>c__DisplayClass26_0::<>4__this
  IL_0071: ldarg.1
  IL_0072: ldarg.0
  IL_0073: ldfld 0x04001609  // <>c__DisplayClass26_0::existing
  IL_0078: call 0x06001900  // RuinaModStudio.Services.UserSettingsService::ImportPreferences
  IL_007D: stloc.2
  IL_007E: ldarg.0
  IL_007F: ldfld 0x0400160A  // <>c__DisplayClass26_0::validate
  IL_0084: ldloc.2
  IL_0085: callvirt 0x0A000CDB  // ::Invoke
  IL_008A: ldarg.0
  IL_008B: ldfld 0x04001608  // <>c__DisplayClass26_0::<>4__this
  IL_0090: ldloc.2
  IL_0091: call 0x060018FD  // RuinaModStudio.Services.UserSettingsService::Save
  IL_0096: ldloc.2
  IL_0097: ldarg.0
  IL_0098: ldfld 0x0400160B  // <>c__DisplayClass26_0::library
  IL_009D: ldarg.2
  IL_009E: callvirt 0x06001959  // RuinaModStudio.Services.UserTemplateService::ImportAll
  IL_00A3: newobj 0x0A000CDC  // ::.ctor
  IL_00A8: stloc.3
  IL_00A9: leave.s IL_00DD
  IL_00AB: pop
  IL_00AC: ldarg.0
  IL_00AD: ldfld 0x04001608  // <>c__DisplayClass26_0::<>4__this
  IL_00B2: ldarg.0
  IL_00B3: ldfld 0x04001609  // <>c__DisplayClass26_0::existing
  IL_00B8: call 0x060018FD  // RuinaModStudio.Services.UserSettingsService::Save
  IL_00BD: rethrow
  IL_00BF: ldloc.0
  IL_00C0: ldfld 0x0400160C  // <>c__DisplayClass26_1::archive
  IL_00C5: brfalse.s IL_00D2
  IL_00C7: ldloc.0
  IL_00C8: ldfld 0x0400160C  // <>c__DisplayClass26_1::archive
  IL_00CD: callvirt 0x0A00005F  // System.IDisposable::Dispose
  IL_00D2: endfinally
  IL_00D3: ldloc.1
  IL_00D4: brfalse.s IL_00DC
  IL_00D6: ldloc.1
  IL_00D7: callvirt 0x0A00005F  // System.IDisposable::Dispose
  IL_00DC: endfinally
  IL_00DD: ldloc.3
  IL_00DE: ret
.eh.small 0 150 21 171 20 16777217
.eh.small 2 51 140 191 20 0
.eh.small 2 12 199 211 10 0
.end
