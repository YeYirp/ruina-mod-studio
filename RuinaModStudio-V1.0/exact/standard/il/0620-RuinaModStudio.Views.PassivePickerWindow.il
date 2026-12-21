
.method 0x06000B2C RuinaModStudio.Views.PassivePickerWindow::.ctor
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: newobj 0x06001B16  // RuinaModStudio.Models.ModProject::.ctor
  IL_0006: ldstr 0x700012C1  // ""
  IL_000B: call 0x06000B2D  // RuinaModStudio.Views.PassivePickerWindow::.ctor
  IL_0010: ret
.end

.method 0x06000B2D RuinaModStudio.Views.PassivePickerWindow::.ctor
.header 0x301b 4 0x1100036a
  IL_0000: ldarg.0
  IL_0001: newobj 0x0A0007ED  // ::.ctor
  IL_0006: stfld 0x04000EA6  // RuinaModStudio.Views.PassivePickerWindow::_all
  IL_000B: ldarg.0
  IL_000C: call 0x0A000101  // Avalonia.Controls.Window::.ctor
  IL_0011: ldarg.0
  IL_0012: ldc.i4.1
  IL_0013: call 0x06000B33  // RuinaModStudio.Views.PassivePickerWindow::InitializeComponent
  IL_0018: ldarg.0
  IL_0019: ldarg.1
  IL_001A: stfld 0x04000EA5  // RuinaModStudio.Views.PassivePickerWindow::_project
  IL_001F: ldarg.0
  IL_0020: ldfld 0x04000EA9  // RuinaModStudio.Views.PassivePickerWindow::ResultBox
  IL_0025: ldarg.2
  IL_0026: dup
  IL_0027: brtrue.s IL_002F
  IL_0029: pop
  IL_002A: ldstr 0x700012C1  // ""
  IL_002F: callvirt 0x0A000106  // Avalonia.Controls.TextBox::set_Text
  IL_0034: ldloca.s 0
  IL_0036: ldarg.2
  IL_0037: dup
  IL_0038: brtrue.s IL_0040
  IL_003A: pop
  IL_003B: ldstr 0x700012C1  // ""
  IL_0040: ldc.i4.s 44
  IL_0042: ldc.i4.3
  IL_0043: callvirt 0x0A0001F6  // System.String::Split
  IL_0048: call 0x0A000241  // System.StringComparer::get_OrdinalIgnoreCase
  IL_004D: newobj 0x0A0007EE  // ::.ctor
  IL_0052: stfld 0x04000EB3  // <>c__DisplayClass3_0::chosen
  IL_0057: ldloca.s 0
  IL_0059: ldarg.1
  IL_005A: call 0x06000B2E  // RuinaModStudio.Views.PassivePickerWindow::LoadDetails
  IL_005F: stfld 0x04000EB1  // <>c__DisplayClass3_0::details
  IL_0064: ldloca.s 0
  IL_0066: newobj 0x0A0007ED  // ::.ctor
  IL_006B: stfld 0x04000EB2  // <>c__DisplayClass3_0::entries
  IL_0070: ldloca.s 0
  IL_0072: call 0x0A000241  // System.StringComparer::get_OrdinalIgnoreCase
  IL_0077: newobj 0x0A000242  // ::.ctor
  IL_007C: stfld 0x04000EB0  // <>c__DisplayClass3_0::seen
  IL_0081: ldarg.1
  IL_0082: ldstr 0x70002133  // "passive"
  IL_0087: call 0x060019FD  // RuinaModStudio.Services.V10Features::CollectBatchTargets
  IL_008C: callvirt 0x0A0007EF  // ::GetEnumerator
  IL_0091: stloc.1
  IL_0092: br.s IL_00AF
  IL_0094: ldloca.s 1
  IL_0096: call 0x0A0007F0  // ::get_Current
  IL_009B: stloc.2
  IL_009C: ldloc.2
  IL_009D: callvirt 0x06001A2C  // BatchTarget::get_Id
  IL_00A2: ldloc.2
  IL_00A3: callvirt 0x06001A2E  // BatchTarget::get_Name
  IL_00A8: ldloca.s 0
  IL_00AA: call 0x06000B34  // RuinaModStudio.Views.PassivePickerWindow::<.ctor>g__Add|3_0
  IL_00AF: ldloca.s 1
  IL_00B1: call 0x0A0007F1  // ::MoveNext
  IL_00B6: brtrue.s IL_0094
  IL_00B8: leave.s IL_00C8
  IL_00BA: ldloca.s 1
  IL_00BC: constrained. 0x1B00025C
  IL_00C2: callvirt 0x0A00005F  // System.IDisposable::Dispose
  IL_00C7: endfinally
  IL_00C8: call 0x060012CF  // RuinaModStudio.Services.EffectPresetService::get_All
  IL_00CD: ldsfld 0x04000EAC  // <>c::<>9__3_1
  IL_00D2: dup
  IL_00D3: brtrue.s IL_00EC
  IL_00D5: pop
  IL_00D6: ldsfld 0x04000EAB  // <>c::<>9
  IL_00DB: ldftn 0x06000B39  // <>c::<.ctor>b__3_1
  IL_00E1: newobj 0x0A000222  // ::.ctor
  IL_00E6: dup
  IL_00E7: stsfld 0x04000EAC  // <>c::<>9__3_1
  IL_00EC: call 0x2B000033  // System.Linq.Enumerable::Where
  IL_00F1: callvirt 0x0A0007F2  // ::GetEnumerator
  IL_00F6: stloc.3
  IL_00F7: br.s IL_013D
  IL_00F9: ldloc.3
  IL_00FA: callvirt 0x0A0007F3  // ::get_Current
  IL_00FF: stloc.s 4
  IL_0101: ldloc.s 4
  IL_0103: callvirt 0x06001AF9  // RuinaModStudio.Models.EffectPreset::get_Script
  IL_0108: ldstr 0x700187A4  // "(?<!\\d)(\\d{4,7})(?!\\d)"
  IL_010D: call 0x0A0007A3  // System.Text.RegularExpressions.Regex::Match
  IL_0112: stloc.s 5
  IL_0114: ldloc.s 5
  IL_0116: callvirt 0x0A0007F4  // System.Text.RegularExpressions.Group::get_Success
  IL_011B: brfalse.s IL_013D
  IL_011D: ldloc.s 5
  IL_011F: callvirt 0x0A000515  // System.Text.RegularExpressions.Match::get_Groups
  IL_0124: ldc.i4.1
  IL_0125: callvirt 0x0A000516  // System.Text.RegularExpressions.GroupCollection::get_Item
  IL_012A: callvirt 0x0A000517  // System.Text.RegularExpressions.Capture::get_Value
  IL_012F: ldloc.s 4
  IL_0131: callvirt 0x06001AF5  // RuinaModStudio.Models.EffectPreset::get_Name
  IL_0136: ldloca.s 0
  IL_0138: call 0x06000B34  // RuinaModStudio.Views.PassivePickerWindow::<.ctor>g__Add|3_0
  IL_013D: ldloc.3
  IL_013E: callvirt 0x0A00005D  // System.Collections.IEnumerator::MoveNext
  IL_0143: brtrue.s IL_00F9
  IL_0145: leave.s IL_0151
  IL_0147: ldloc.3
  IL_0148: brfalse.s IL_0150
  IL_014A: ldloc.3
  IL_014B: callvirt 0x0A00005F  // System.IDisposable::Dispose
  IL_0150: endfinally
  IL_0151: ldarg.0
  IL_0152: ldloc.0
  IL_0153: ldfld 0x04000EB2  // <>c__DisplayClass3_0::entries
  IL_0158: stfld 0x04000EA6  // RuinaModStudio.Views.PassivePickerWindow::_all
  IL_015D: ldarg.0
  IL_015E: call 0x06000B2F  // RuinaModStudio.Views.PassivePickerWindow::Refresh
  IL_0163: ret
.eh.small 2 146 40 186 14 0
.eh.small 2 247 80 327 10 0
.end

.method 0x06000B2E RuinaModStudio.Views.PassivePickerWindow::LoadDetails
.header 0x301b 5 0x1100036b
  IL_0000: call 0x0A000241  // System.StringComparer::get_OrdinalIgnoreCase
  IL_0005: newobj 0x0A0007F5  // ::.ctor
  IL_000A: stloc.0
  IL_000B: newobj 0x06000D53  // RuinaModStudio.Services.ModProjectService::.ctor
  IL_0010: ldarg.0
  IL_0011: ldstr 0x70002FAE  // "PassiveDescInfo"
  IL_0016: ldstr 0x70002FCE  // "PassiveDesc"
  IL_001B: ldstr 0x70002FE6  // "_PassiveDesc.txt"
  IL_0020: callvirt 0x06000D26  // RuinaModStudio.Services.ModProjectService::LocalizationFiles
  IL_0025: callvirt 0x0A00028A  // ::GetEnumerator
  IL_002A: stloc.1
  IL_002B: br IL_0168
  IL_0030: ldloc.1
  IL_0031: callvirt 0x0A00028B  // ::get_Current
  IL_0036: stloc.2
  IL_0037: ldloc.2
  IL_0038: call 0x0A0002AC  // System.IO.File::Exists
  IL_003D: brfalse IL_0168
  IL_0042: ldloc.2
  IL_0043: call 0x0A0002C9  // System.Xml.Linq.XDocument::Load
  IL_0048: ldstr 0x70002FCE  // "PassiveDesc"
  IL_004D: call 0x0A0001E9  // System.Xml.Linq.XName::op_Implicit
  IL_0052: callvirt 0x0A0002CA  // System.Xml.Linq.XContainer::Descendants
  IL_0057: callvirt 0x0A0002CB  // ::GetEnumerator
  IL_005C: stloc.3
  IL_005D: br IL_0151
  IL_0062: ldloc.3
  IL_0063: callvirt 0x0A0002CC  // ::get_Current
  IL_0068: stloc.s 4
  IL_006A: ldloc.s 4
  IL_006C: ldstr 0x70003088  // "ID"
  IL_0071: call 0x0A0001E9  // System.Xml.Linq.XName::op_Implicit
  IL_0076: callvirt 0x0A000200  // System.Xml.Linq.XElement::Attribute
  IL_007B: call 0x0A000201  // System.Xml.Linq.XAttribute::op_Explicit
  IL_0080: stloc.s 5
  IL_0082: ldloc.s 5
  IL_0084: call 0x0A0000F8  // System.String::IsNullOrWhiteSpace
  IL_0089: brtrue IL_0151
  IL_008E: ldloc.s 4
  IL_0090: ldstr 0x7000308E  // "Name"
  IL_0095: call 0x0A0001E9  // System.Xml.Linq.XName::op_Implicit
  IL_009A: callvirt 0x0A0001EA  // System.Xml.Linq.XContainer::Element
  IL_009F: dup
  IL_00A0: brtrue.s IL_00A6
  IL_00A2: pop
  IL_00A3: ldnull
  IL_00A4: br.s IL_00B7
  IL_00A6: call 0x0A0002CE  // System.Xml.Linq.XElement::get_Value
  IL_00AB: dup
  IL_00AC: brtrue.s IL_00B2
  IL_00AE: pop
  IL_00AF: ldnull
  IL_00B0: br.s IL_00B7
  IL_00B2: call 0x0A000108  // System.String::Trim
  IL_00B7: dup
  IL_00B8: brtrue.s IL_00C0
  IL_00BA: pop
  IL_00BB: ldstr 0x700012C1  // ""
  IL_00C0: stloc.s 6
  IL_00C2: ldloc.s 4
  IL_00C4: ldstr 0x700020F7  // "Desc"
  IL_00C9: call 0x0A0001E9  // System.Xml.Linq.XName::op_Implicit
  IL_00CE: callvirt 0x0A0001EA  // System.Xml.Linq.XContainer::Element
  IL_00D3: dup
  IL_00D4: brtrue.s IL_00DA
  IL_00D6: pop
  IL_00D7: ldnull
  IL_00D8: br.s IL_00EB
  IL_00DA: call 0x0A0002CE  // System.Xml.Linq.XElement::get_Value
  IL_00DF: dup
  IL_00E0: brtrue.s IL_00E6
  IL_00E2: pop
  IL_00E3: ldnull
  IL_00E4: br.s IL_00EB
  IL_00E6: call 0x0A000108  // System.String::Trim
  IL_00EB: dup
  IL_00EC: brtrue.s IL_00F4
  IL_00EE: pop
  IL_00EF: ldstr 0x700012C1  // ""
  IL_00F4: stloc.s 7
  IL_00F6: ldloc.s 6
  IL_00F8: callvirt 0x0A0000D0  // System.String::get_Length
  IL_00FD: brtrue.s IL_0108
  IL_00FF: ldloc.s 7
  IL_0101: callvirt 0x0A0000D0  // System.String::get_Length
  IL_0106: brfalse.s IL_0151
  IL_0108: ldloc.0
  IL_0109: ldloc.s 5
  IL_010B: call 0x2B000491  // System.Collections.Generic.CollectionExtensions::GetValueOrDefault
  IL_0110: stloc.s 8
  IL_0112: ldloc.0
  IL_0113: ldloc.s 5
  IL_0115: ldloc.s 8
  IL_0117: ldfld 0x0A00051F  // ::Item1
  IL_011C: call 0x0A0000F8  // System.String::IsNullOrWhiteSpace
  IL_0121: brtrue.s IL_012C
  IL_0123: ldloc.s 8
  IL_0125: ldfld 0x0A00051F  // ::Item1
  IL_012A: br.s IL_012E
  IL_012C: ldloc.s 6
  IL_012E: ldloc.s 8
  IL_0130: ldfld 0x0A000520  // ::Item2
  IL_0135: call 0x0A0000F8  // System.String::IsNullOrWhiteSpace
  IL_013A: brtrue.s IL_0145
  IL_013C: ldloc.s 8
  IL_013E: ldfld 0x0A000520  // ::Item2
  IL_0143: br.s IL_0147
  IL_0145: ldloc.s 7
  IL_0147: newobj 0x0A0003ED  // ::.ctor
  IL_014C: callvirt 0x0A0007F6  // ::set_Item
  IL_0151: ldloc.3
  IL_0152: callvirt 0x0A00005D  // System.Collections.IEnumerator::MoveNext
  IL_0157: brtrue IL_0062
  IL_015C: leave.s IL_0168
  IL_015E: ldloc.3
  IL_015F: brfalse.s IL_0167
  IL_0161: ldloc.3
  IL_0162: callvirt 0x0A00005F  // System.IDisposable::Dispose
  IL_0167: endfinally
  IL_0168: ldloc.1
  IL_0169: callvirt 0x0A00005D  // System.Collections.IEnumerator::MoveNext
  IL_016E: brtrue IL_0030
  IL_0173: leave.s IL_017F
  IL_0175: ldloc.1
  IL_0176: brfalse.s IL_017E
  IL_0178: ldloc.1
  IL_0179: callvirt 0x0A00005F  // System.IDisposable::Dispose
  IL_017E: endfinally
  IL_017F: leave.s IL_0184
  IL_0181: pop
  IL_0182: leave.s IL_0184
  IL_0184: call 0x060012CF  // RuinaModStudio.Services.EffectPresetService::get_All
  IL_0189: ldsfld 0x04000EAD  // <>c::<>9__4_0
  IL_018E: dup
  IL_018F: brtrue.s IL_01A8
  IL_0191: pop
  IL_0192: ldsfld 0x04000EAB  // <>c::<>9
  IL_0197: ldftn 0x06000B3A  // <>c::<LoadDetails>b__4_0
  IL_019D: newobj 0x0A000222  // ::.ctor
  IL_01A2: dup
  IL_01A3: stsfld 0x04000EAD  // <>c::<>9__4_0
  IL_01A8: call 0x2B000033  // System.Linq.Enumerable::Where
  IL_01AD: callvirt 0x0A0007F2  // ::GetEnumerator
  IL_01B2: stloc.s 9
  IL_01B4: br IL_0245
  IL_01B9: ldloc.s 9
  IL_01BB: callvirt 0x0A0007F3  // ::get_Current
  IL_01C0: stloc.s 10
  IL_01C2: ldloc.s 10
  IL_01C4: callvirt 0x06001AF9  // RuinaModStudio.Models.EffectPreset::get_Script
  IL_01C9: ldstr 0x700187A4  // "(?<!\\d)(\\d{4,7})(?!\\d)"
  IL_01CE: call 0x0A0007A3  // System.Text.RegularExpressions.Regex::Match
  IL_01D3: stloc.s 11
  IL_01D5: ldloc.s 11
  IL_01D7: callvirt 0x0A0007F4  // System.Text.RegularExpressions.Group::get_Success
  IL_01DC: brfalse.s IL_0245
  IL_01DE: ldloc.s 11
  IL_01E0: callvirt 0x0A000515  // System.Text.RegularExpressions.Match::get_Groups
  IL_01E5: ldc.i4.1
  IL_01E6: callvirt 0x0A000516  // System.Text.RegularExpressions.GroupCollection::get_Item
  IL_01EB: callvirt 0x0A000517  // System.Text.RegularExpressions.Capture::get_Value
  IL_01F0: stloc.s 12
  IL_01F2: ldloc.0
  IL_01F3: ldloc.s 12
  IL_01F5: call 0x2B000491  // System.Collections.Generic.CollectionExtensions::GetValueOrDefault
  IL_01FA: stloc.s 13
  IL_01FC: ldloc.0
  IL_01FD: ldloc.s 12
  IL_01FF: ldloc.s 13
  IL_0201: ldfld 0x0A00051F  // ::Item1
  IL_0206: call 0x0A0000F8  // System.String::IsNullOrWhiteSpace
  IL_020B: brtrue.s IL_0216
  IL_020D: ldloc.s 13
  IL_020F: ldfld 0x0A00051F  // ::Item1
  IL_0214: br.s IL_021D
  IL_0216: ldloc.s 10
  IL_0218: callvirt 0x06001AF5  // RuinaModStudio.Models.EffectPreset::get_Name
  IL_021D: ldloc.s 13
  IL_021F: ldfld 0x0A000520  // ::Item2
  IL_0224: call 0x0A0000F8  // System.String::IsNullOrWhiteSpace
  IL_0229: brtrue.s IL_0234
  IL_022B: ldloc.s 13
  IL_022D: ldfld 0x0A000520  // ::Item2
  IL_0232: br.s IL_023B
  IL_0234: ldloc.s 10
  IL_0236: callvirt 0x06001AF7  // RuinaModStudio.Models.EffectPreset::get_Description
  IL_023B: newobj 0x0A0003ED  // ::.ctor
  IL_0240: callvirt 0x0A0007F6  // ::set_Item
  IL_0245: ldloc.s 9
  IL_0247: callvirt 0x0A00005D  // System.Collections.IEnumerator::MoveNext
  IL_024C: brtrue IL_01B9
  IL_0251: leave.s IL_025F
  IL_0253: ldloc.s 9
  IL_0255: brfalse.s IL_025E
  IL_0257: ldloc.s 9
  IL_0259: callvirt 0x0A00005F  // System.IDisposable::Dispose
  IL_025E: endfinally
  IL_025F: ldloc.0
  IL_0260: ret
.eh.fat 2 93 257 350 10 0
.eh.fat 2 43 330 373 10 0
.eh.fat 0 11 374 385 3 16777217
.eh.fat 2 436 159 595 12 0
.end

.method 0x06000B2F RuinaModStudio.Views.PassivePickerWindow::Refresh
.header 0x3013 4 0x1100036c
  IL_0000: newobj 0x06000B3D  // <>c__DisplayClass5_0::.ctor
  IL_0005: stloc.0
  IL_0006: ldloc.0
  IL_0007: ldarg.0
  IL_0008: ldfld 0x04000EA7  // RuinaModStudio.Views.PassivePickerWindow::SearchBox
  IL_000D: callvirt 0x0A000107  // Avalonia.Controls.TextBox::get_Text
  IL_0012: dup
  IL_0013: brtrue.s IL_0019
  IL_0015: pop
  IL_0016: ldnull
  IL_0017: br.s IL_001E
  IL_0019: call 0x0A000108  // System.String::Trim
  IL_001E: dup
  IL_001F: brtrue.s IL_0027
  IL_0021: pop
  IL_0022: ldstr 0x700012C1  // ""
  IL_0027: stfld 0x04000EB4  // <>c__DisplayClass5_0::q
  IL_002C: ldarg.0
  IL_002D: ldfld 0x04000EA8  // RuinaModStudio.Views.PassivePickerWindow::PassiveBox
  IL_0032: ldarg.0
  IL_0033: ldfld 0x04000EA6  // RuinaModStudio.Views.PassivePickerWindow::_all
  IL_0038: ldloc.0
  IL_0039: ldftn 0x06000B3E  // <>c__DisplayClass5_0::<Refresh>b__0
  IL_003F: newobj 0x0A0007F7  // ::.ctor
  IL_0044: call 0x2B000492  // System.Linq.Enumerable::Where
  IL_0049: call 0x2B000493  // System.Linq.Enumerable::ToList
  IL_004E: callvirt 0x0A000186  // Avalonia.Controls.ItemsControl::set_ItemsSource
  IL_0053: ret
.end

.method 0x06000B30 RuinaModStudio.Views.PassivePickerWindow::SearchBox_TextChanged
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x06000B2F  // RuinaModStudio.Views.PassivePickerWindow::Refresh
  IL_0006: ret
.end

.method 0x06000B31 RuinaModStudio.Views.PassivePickerWindow::Apply_Click
.header 0x3013 4 0x110000ac
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04000EA9  // RuinaModStudio.Views.PassivePickerWindow::ResultBox
  IL_0006: callvirt 0x0A000107  // Avalonia.Controls.TextBox::get_Text
  IL_000B: dup
  IL_000C: brtrue.s IL_0014
  IL_000E: pop
  IL_000F: ldstr 0x700012C1  // ""
  IL_0014: ldc.i4.s 44
  IL_0016: ldc.i4.3
  IL_0017: callvirt 0x0A0001F6  // System.String::Split
  IL_001C: ldarg.0
  IL_001D: ldfld 0x04000EA6  // RuinaModStudio.Views.PassivePickerWindow::_all
  IL_0022: ldsfld 0x04000EAE  // <>c::<>9__7_0
  IL_0027: dup
  IL_0028: brtrue.s IL_0041
  IL_002A: pop
  IL_002B: ldsfld 0x04000EAB  // <>c::<>9
  IL_0030: ldftn 0x06000B3B  // <>c::<Apply_Click>b__7_0
  IL_0036: newobj 0x0A0007F7  // ::.ctor
  IL_003B: dup
  IL_003C: stsfld 0x04000EAE  // <>c::<>9__7_0
  IL_0041: call 0x2B000492  // System.Linq.Enumerable::Where
  IL_0046: ldsfld 0x04000EAF  // <>c::<>9__7_1
  IL_004B: dup
  IL_004C: brtrue.s IL_0065
  IL_004E: pop
  IL_004F: ldsfld 0x04000EAB  // <>c::<>9
  IL_0054: ldftn 0x06000B3C  // <>c::<Apply_Click>b__7_1
  IL_005A: newobj 0x0A0007F8  // ::.ctor
  IL_005F: dup
  IL_0060: stsfld 0x04000EAF  // <>c::<>9__7_1
  IL_0065: call 0x2B000494  // System.Linq.Enumerable::Select
  IL_006A: call 0x2B0000D0  // System.Linq.Enumerable::Concat
  IL_006F: call 0x0A000241  // System.StringComparer::get_OrdinalIgnoreCase
  IL_0074: call 0x2B000292  // System.Linq.Enumerable::Distinct
  IL_0079: call 0x2B000036  // System.Linq.Enumerable::ToList
  IL_007E: stloc.0
  IL_007F: ldarg.0
  IL_0080: ldstr 0x70013FC6  // ","
  IL_0085: ldloc.0
  IL_0086: call 0x0A0001EE  // System.String::Join
  IL_008B: call 0x0A000160  // Avalonia.Controls.Window::Close
  IL_0090: ret
.end

.method 0x06000B32 RuinaModStudio.Views.PassivePickerWindow::Cancel_Click
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldnull
  IL_0002: call 0x0A000160  // Avalonia.Controls.Window::Close
  IL_0007: ret
.end

.method 0x06000B33 RuinaModStudio.Views.PassivePickerWindow::InitializeComponent
.header 0x3013 3 0x11000018
  IL_0000: ldarg.1
  IL_0001: brfalse.s IL_0009
  IL_0003: ldarg.0
  IL_0004: call 0x06000B36  // RuinaModStudio.Views.PassivePickerWindow::!XamlIlPopulateTrampoline
  IL_0009: ldarg.0
  IL_000A: call 0x0A000112  // Avalonia.Controls.NameScopeExtensions::FindNameScope
  IL_000F: stloc.0
  IL_0010: ldarg.0
  IL_0011: ldloc.0
  IL_0012: brtrue.s IL_0017
  IL_0014: ldnull
  IL_0015: br.s IL_0022
  IL_0017: ldloc.0
  IL_0018: ldstr 0x700021F4  // "SearchBox"
  IL_001D: call 0x2B000012  // Avalonia.Controls.NameScopeExtensions::Find
  IL_0022: stfld 0x04000EA7  // RuinaModStudio.Views.PassivePickerWindow::SearchBox
  IL_0027: ldarg.0
  IL_0028: ldloc.0
  IL_0029: brtrue.s IL_002E
  IL_002B: ldnull
  IL_002C: br.s IL_0039
  IL_002E: ldloc.0
  IL_002F: ldstr 0x700187D2  // "PassiveBox"
  IL_0034: call 0x2B000022  // Avalonia.Controls.NameScopeExtensions::Find
  IL_0039: stfld 0x04000EA8  // RuinaModStudio.Views.PassivePickerWindow::PassiveBox
  IL_003E: ldarg.0
  IL_003F: ldloc.0
  IL_0040: brtrue.s IL_0045
  IL_0042: ldnull
  IL_0043: br.s IL_0050
  IL_0045: ldloc.0
  IL_0046: ldstr 0x700187E8  // "ResultBox"
  IL_004B: call 0x2B000012  // Avalonia.Controls.NameScopeExtensions::Find
  IL_0050: stfld 0x04000EA9  // RuinaModStudio.Views.PassivePickerWindow::ResultBox
  IL_0055: ret
.end

.method 0x06000B34 RuinaModStudio.Views.PassivePickerWindow::<.ctor>g__Add|3_0
.header 0x3013 5 0x1100036d
  IL_0000: ldarg.0
  IL_0001: call 0x0A0000F8  // System.String::IsNullOrWhiteSpace
  IL_0006: brtrue.s IL_0016
  IL_0008: ldarg.2
  IL_0009: ldfld 0x04000EB0  // <>c__DisplayClass3_0::seen
  IL_000E: ldarg.0
  IL_000F: callvirt 0x0A00028C  // ::Add
  IL_0014: brtrue.s IL_0017
  IL_0016: ret
  IL_0017: ldarg.2
  IL_0018: ldfld 0x04000EB1  // <>c__DisplayClass3_0::details
  IL_001D: ldarg.0
  IL_001E: ldloca.s 0
  IL_0020: callvirt 0x0A0007F9  // ::TryGetValue
  IL_0025: pop
  IL_0026: ldarg.2
  IL_0027: ldfld 0x04000EB2  // <>c__DisplayClass3_0::entries
  IL_002C: newobj 0x06000B2B  // RuinaModStudio.Views.PassiveChoice::.ctor
  IL_0031: dup
  IL_0032: ldarg.0
  IL_0033: callvirt 0x06000B23  // RuinaModStudio.Views.PassiveChoice::set_Id
  IL_0038: dup
  IL_0039: ldloc.0
  IL_003A: ldfld 0x0A00051F  // ::Item1
  IL_003F: call 0x0A0000F8  // System.String::IsNullOrWhiteSpace
  IL_0044: brtrue.s IL_004E
  IL_0046: ldloc.0
  IL_0047: ldfld 0x0A00051F  // ::Item1
  IL_004C: br.s IL_004F
  IL_004E: ldarg.1
  IL_004F: callvirt 0x06000B25  // RuinaModStudio.Views.PassiveChoice::set_Name
  IL_0054: dup
  IL_0055: ldloc.0
  IL_0056: ldfld 0x0A000520  // ::Item2
  IL_005B: callvirt 0x06000B27  // RuinaModStudio.Views.PassiveChoice::set_Description
  IL_0060: dup
  IL_0061: ldarg.2
  IL_0062: ldfld 0x04000EB3  // <>c__DisplayClass3_0::chosen
  IL_0067: ldarg.0
  IL_0068: callvirt 0x0A00024C  // ::Contains
  IL_006D: callvirt 0x06000B29  // RuinaModStudio.Views.PassiveChoice::set_Selected
  IL_0072: callvirt 0x0A0007FA  // ::Add
  IL_0077: ret
.end

.method 0x06000B35 RuinaModStudio.Views.PassivePickerWindow::!XamlIlPopulate
.header 0x3013 12 0x1100036e
  IL_0000: ldarg.0
  IL_0001: ldc.i4.1
  IL_0002: newarr 0x01000001  // System.Object
  IL_0007: dup
  IL_0008: ldc.i4.0
  IL_0009: ldsfld 0x0400179D  // NamespaceInfo:/Views/PassivePickerWindow.axaml::Singleton
  IL_000E: castclass 0x01000001  // System.Object
  IL_0013: stelem.ref
  IL_0014: ldstr 0x700187FC  // "avares://RuinaModStudio/Views/PassivePickerWindow.axaml"
  IL_0019: newobj 0x0A0007FB  // ::.ctor
  IL_001E: stloc.0
  IL_001F: ldloc.0
  IL_0020: ldarg.1
  IL_0021: stfld 0x0A0007FC  // ::RootObject
  IL_0026: ldloc.0
  IL_0027: ldarg.1
  IL_0028: stfld 0x0A0007FD  // ::IntermediateRoot
  IL_002D: ldarg.1
  IL_002E: dup
  IL_002F: dup
  IL_0030: dup
  IL_0031: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_0036: stloc.1
  IL_0037: ldloc.0
  IL_0038: ldloc.1
  IL_0039: callvirt 0x0A0007FE  // ::PushParent
  IL_003E: ldloc.1
  IL_003F: dup
  IL_0040: ldstr 0x7001886C  // "可视化选择被动"
  IL_0045: callvirt 0x0A00011C  // Avalonia.Controls.Window::set_Title
  IL_004A: dup
  IL_004B: ldc.r8 0x1.3600000000000p+9
  IL_0054: callvirt 0x0A00011D  // Avalonia.Layout.Layoutable::set_Width
  IL_0059: dup
  IL_005A: ldc.r8 0x1.1800000000000p+9
  IL_0063: callvirt 0x0A00011E  // Avalonia.Layout.Layoutable::set_Height
  IL_0068: dup
  IL_0069: ldc.r8 0x1.e000000000000p+8
  IL_0072: callvirt 0x0A00011F  // Avalonia.Layout.Layoutable::set_MinWidth
  IL_0077: dup
  IL_0078: ldc.r8 0x1.9000000000000p+8
  IL_0081: callvirt 0x0A000120  // Avalonia.Layout.Layoutable::set_MinHeight
  IL_0086: dup
  IL_0087: ldsfld 0x0A000091  // Avalonia.Controls.Primitives.TemplatedControl::BackgroundProperty
  IL_008C: ldstr 0x70000420  // "AppBackgroundBrush"
  IL_0091: newobj 0x0A000089  // Avalonia.Markup.Xaml.MarkupExtensions.DynamicResourceExtension::.ctor
  IL_0096: dup
  IL_0097: pop
  IL_0098: ldloc.0
  IL_0099: ldloc.0
  IL_009A: ldsfld 0x0A000091  // Avalonia.Controls.Primitives.TemplatedControl::BackgroundProperty
  IL_009F: stfld 0x0A0007FF  // ::ProvideTargetProperty
  IL_00A4: callvirt 0x0A00008B  // Avalonia.Markup.Xaml.MarkupExtensions.DynamicResourceExtension::ProvideValue
  IL_00A9: ldloc.0
  IL_00AA: ldnull
  IL_00AB: stfld 0x0A0007FF  // ::ProvideTargetProperty
  IL_00B0: callvirt 0x0A000122  // Avalonia.AvaloniaObject::Bind
  IL_00B5: pop
  IL_00B6: dup
  IL_00B7: ldc.i4.2
  IL_00B8: callvirt 0x0A000123  // Avalonia.Controls.Window::set_WindowStartupLocation
  IL_00BD: dup
  IL_00BE: newobj 0x0A000124  // Avalonia.Controls.Grid::.ctor
  IL_00C3: dup
  IL_00C4: stloc.2
  IL_00C5: dup
  IL_00C6: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_00CB: callvirt 0x0A000125  // Avalonia.Controls.ContentControl::set_Content
  IL_00D0: pop
  IL_00D1: ldloc.2
  IL_00D2: dup
  IL_00D3: stloc.3
  IL_00D4: ldloc.0
  IL_00D5: ldloc.3
  IL_00D6: callvirt 0x0A0007FE  // ::PushParent
  IL_00DB: ldloc.3
  IL_00DC: dup
  IL_00DD: ldc.r8 0x1.2000000000000p+4
  IL_00E6: ldc.r8 0x1.2000000000000p+4
  IL_00EF: ldc.r8 0x1.2000000000000p+4
  IL_00F8: ldc.r8 0x1.2000000000000p+4
  IL_0101: newobj 0x0A000090  // Avalonia.Thickness::.ctor
  IL_0106: callvirt 0x0A000126  // Avalonia.Layout.Layoutable::set_Margin
  IL_010B: dup
  IL_010C: newobj 0x0A000127  // Avalonia.Controls.RowDefinitions::.ctor
  IL_0111: dup
  IL_0112: ldc.i4.4
  IL_0113: callvirt 0x0A000128  // ::set_Capacity
  IL_0118: dup
  IL_0119: ldc.r8 0x0.0p+0
  IL_0122: ldc.i4.0
  IL_0123: newobj 0x0A000129  // Avalonia.Controls.GridLength::.ctor
  IL_0128: newobj 0x0A00012A  // Avalonia.Controls.RowDefinition::.ctor
  IL_012D: callvirt 0x0A00012B  // ::Add
  IL_0132: dup
  IL_0133: ldc.r8 0x0.0p+0
  IL_013C: ldc.i4.0
  IL_013D: newobj 0x0A000129  // Avalonia.Controls.GridLength::.ctor
  IL_0142: newobj 0x0A00012A  // Avalonia.Controls.RowDefinition::.ctor
  IL_0147: callvirt 0x0A00012B  // ::Add
  IL_014C: dup
  IL_014D: ldc.r8 0x1.0000000000000p+0
  IL_0156: ldc.i4.2
  IL_0157: newobj 0x0A000129  // Avalonia.Controls.GridLength::.ctor
  IL_015C: newobj 0x0A00012A  // Avalonia.Controls.RowDefinition::.ctor
  IL_0161: callvirt 0x0A00012B  // ::Add
  IL_0166: dup
  IL_0167: ldc.r8 0x0.0p+0
  IL_0170: ldc.i4.0
  IL_0171: newobj 0x0A000129  // Avalonia.Controls.GridLength::.ctor
  IL_0176: newobj 0x0A00012A  // Avalonia.Controls.RowDefinition::.ctor
  IL_017B: callvirt 0x0A00012B  // ::Add
  IL_0180: callvirt 0x0A00012C  // Avalonia.Controls.Grid::set_RowDefinitions
  IL_0185: dup
  IL_0186: ldc.r8 0x1.4000000000000p+3
  IL_018F: callvirt 0x0A00012D  // Avalonia.Controls.Grid::set_RowSpacing
  IL_0194: dup
  IL_0195: dup
  IL_0196: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_019B: newobj 0x0A000132  // Avalonia.Controls.TextBlock::.ctor
  IL_01A0: dup
  IL_01A1: stloc.s 4
  IL_01A3: dup
  IL_01A4: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_01A9: callvirt 0x0A000130  // ::Add
  IL_01AE: pop
  IL_01AF: ldloc.s 4
  IL_01B1: dup
  IL_01B2: dup
  IL_01B3: ldc.i4.1
  IL_01B4: callvirt 0x0A000136  // Avalonia.Controls.TextBlock::set_TextWrapping
  IL_01B9: dup
  IL_01BA: callvirt 0x0A000137  // Avalonia.StyledElement::get_Classes
  IL_01BF: ldstr 0x700006A6  // "muted"
  IL_01C4: callvirt 0x0A000138  // Avalonia.Controls.Classes::Add
  IL_01C9: ldstr 0x7001887C  // "勾选被动能力或官方预设，按名称与效果筛选后自动生成逗号分隔的被动 ID 列表。也可手动编辑下方文本框。"
  IL_01CE: callvirt 0x0A00010C  // Avalonia.Controls.TextBlock::set_Text
  IL_01D3: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_01D8: dup
  IL_01D9: dup
  IL_01DA: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_01DF: newobj 0x0A00013B  // Avalonia.Controls.TextBox::.ctor
  IL_01E4: dup
  IL_01E5: stloc.s 5
  IL_01E7: dup
  IL_01E8: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_01ED: callvirt 0x0A000130  // ::Add
  IL_01F2: pop
  IL_01F3: ldloc.s 5
  IL_01F5: dup
  IL_01F6: dup
  IL_01F7: dup
  IL_01F8: ldstr 0x700021F4  // "SearchBox"
  IL_01FD: callvirt 0x0A00013C  // Avalonia.StyledElement::set_Name
  IL_0202: stloc.s 6
  IL_0204: ldloc.0
  IL_0205: ldfld 0x0A000800  // ::AvaloniaNameScope
  IL_020A: ldstr 0x700021F4  // "SearchBox"
  IL_020F: ldloc.s 6
  IL_0211: callvirt 0x0A00013E  // Avalonia.Controls.INameScope::Register
  IL_0216: dup
  IL_0217: ldc.i4.1
  IL_0218: call 0x0A00013A  // Avalonia.Controls.Grid::SetRow
  IL_021D: dup
  IL_021E: ldc.i4.2
  IL_021F: callvirt 0x0A00022E  // Avalonia.Controls.TextBox::set_VerticalContentAlignment
  IL_0224: dup
  IL_0225: ldstr 0x700188E4  // "搜索被动 ID 或名称"
  IL_022A: callvirt 0x0A00013F  // Avalonia.Controls.TextBox::set_PlaceholderText
  IL_022F: ldloc.s 7
  IL_0231: ldfld 0x0A00022F  // Avalonia.Controls.TextBox::TextChangedEvent
  IL_0236: ldloc.0
  IL_0237: ldfld 0x0A0007FC  // ::RootObject
  IL_023C: ldftn 0x06000B30  // RuinaModStudio.Views.PassivePickerWindow::SearchBox_TextChanged
  IL_0242: newobj 0x0A000102  // ::.ctor
  IL_0247: ldc.i4.5
  IL_0248: ldc.i4.0
  IL_0249: callvirt 0x2B000038  // Avalonia.Interactivity.Interactive::AddHandler
  IL_024E: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_0253: dup
  IL_0254: dup
  IL_0255: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_025A: newobj 0x0A0001C2  // Avalonia.Controls.ListBox::.ctor
  IL_025F: dup
  IL_0260: stloc.s 8
  IL_0262: dup
  IL_0263: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_0268: callvirt 0x0A000130  // ::Add
  IL_026D: pop
  IL_026E: ldloc.s 8
  IL_0270: dup
  IL_0271: stloc.s 9
  IL_0273: ldloc.0
  IL_0274: ldloc.s 9
  IL_0276: callvirt 0x0A0007FE  // ::PushParent
  IL_027B: ldloc.s 9
  IL_027D: dup
  IL_027E: dup
  IL_027F: ldstr 0x700187D2  // "PassiveBox"
  IL_0284: callvirt 0x0A00013C  // Avalonia.StyledElement::set_Name
  IL_0289: stloc.s 6
  IL_028B: ldloc.0
  IL_028C: ldfld 0x0A000800  // ::AvaloniaNameScope
  IL_0291: ldstr 0x700187D2  // "PassiveBox"
  IL_0296: ldloc.s 6
  IL_0298: callvirt 0x0A00013E  // Avalonia.Controls.INameScope::Register
  IL_029D: dup
  IL_029E: ldc.i4.2
  IL_029F: call 0x0A00013A  // Avalonia.Controls.Grid::SetRow
  IL_02A4: dup
  IL_02A5: ldc.i4.1
  IL_02A6: callvirt 0x0A0006EF  // Avalonia.Controls.ListBox::set_SelectionMode
  IL_02AB: dup
  IL_02AC: ldsfld 0x0A000093  // Avalonia.Controls.Primitives.TemplatedControl::BorderBrushProperty
  IL_02B1: ldstr 0x700004B6  // "PanelBorderBrush"
  IL_02B6: newobj 0x0A000089  // Avalonia.Markup.Xaml.MarkupExtensions.DynamicResourceExtension::.ctor
  IL_02BB: dup
  IL_02BC: pop
  IL_02BD: ldloc.0
  IL_02BE: ldloc.0
  IL_02BF: ldsfld 0x0A000093  // Avalonia.Controls.Primitives.TemplatedControl::BorderBrushProperty
  IL_02C4: stfld 0x0A0007FF  // ::ProvideTargetProperty
  IL_02C9: callvirt 0x0A00008B  // Avalonia.Markup.Xaml.MarkupExtensions.DynamicResourceExtension::ProvideValue
  IL_02CE: ldloc.0
  IL_02CF: ldnull
  IL_02D0: stfld 0x0A0007FF  // ::ProvideTargetProperty
  IL_02D5: callvirt 0x0A000122  // Avalonia.AvaloniaObject::Bind
  IL_02DA: pop
  IL_02DB: dup
  IL_02DC: ldc.r8 0x1.0000000000000p+0
  IL_02E5: ldc.r8 0x1.0000000000000p+0
  IL_02EE: ldc.r8 0x1.0000000000000p+0
  IL_02F7: ldc.r8 0x1.0000000000000p+0
  IL_0300: newobj 0x0A000090  // Avalonia.Thickness::.ctor
  IL_0305: callvirt 0x0A0001C6  // Avalonia.Controls.Primitives.TemplatedControl::set_BorderThickness
  IL_030A: dup
  IL_030B: ldc.r8 0x1.0000000000000p+3
  IL_0314: ldc.r8 0x1.0000000000000p+3
  IL_031D: ldc.r8 0x1.0000000000000p+3
  IL_0326: ldc.r8 0x1.0000000000000p+3
  IL_032F: newobj 0x0A000095  // Avalonia.CornerRadius::.ctor
  IL_0334: callvirt 0x0A000230  // Avalonia.Controls.Primitives.TemplatedControl::set_CornerRadius
  IL_0339: dup
  IL_033A: ldc.i4.0
  IL_033B: call 0x0A000231  // Avalonia.Controls.ScrollViewer::SetHorizontalScrollBarVisibility
  IL_0340: dup
  IL_0341: newobj 0x0A0001C7  // Avalonia.Markup.Xaml.Templates.DataTemplate::.ctor
  IL_0346: dup
  IL_0347: stloc.s 10
  IL_0349: ldloc.0
  IL_034A: ldloc.s 10
  IL_034C: callvirt 0x0A0007FE  // ::PushParent
  IL_0351: ldloc.s 10
  IL_0353: dup
  IL_0354: ldtoken 0x0200026B  // RuinaModStudio.Views.PassiveChoice
  IL_0359: call 0x0A000083  // System.Type::GetTypeFromHandle
  IL_035E: callvirt 0x0A0001C8  // Avalonia.Markup.Xaml.Templates.DataTemplate::set_DataType
  IL_0363: ldftn 0x06000B3F  // _______________________::Build_1
  IL_0369: ldloc.0
  IL_036A: call 0x2B000026  // Avalonia.Markup.Xaml.XamlIl.Runtime.XamlIlRuntimeHelpers::DeferredTransformationFactoryV3
  IL_036F: callvirt 0x0A0001C9  // Avalonia.Markup.Xaml.Templates.DataTemplate::set_Content
  IL_0374: ldloc.0
  IL_0375: callvirt 0x0A000801  // ::PopParent
  IL_037A: callvirt 0x0A0001CA  // Avalonia.Controls.ItemsControl::set_ItemTemplate
  IL_037F: pop
  IL_0380: ldloc.0
  IL_0381: callvirt 0x0A000801  // ::PopParent
  IL_0386: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_038B: dup
  IL_038C: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_0391: newobj 0x0A00012F  // Avalonia.Controls.StackPanel::.ctor
  IL_0396: dup
  IL_0397: stloc.s 11
  IL_0399: dup
  IL_039A: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_039F: callvirt 0x0A000130  // ::Add
  IL_03A4: pop
  IL_03A5: ldloc.s 11
  IL_03A7: dup
  IL_03A8: dup
  IL_03A9: ldc.i4.3
  IL_03AA: call 0x0A00013A  // Avalonia.Controls.Grid::SetRow
  IL_03AF: dup
  IL_03B0: ldc.r8 0x1.0000000000000p+3
  IL_03B9: callvirt 0x0A000131  // Avalonia.Controls.StackPanel::set_Spacing
  IL_03BE: dup
  IL_03BF: dup
  IL_03C0: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_03C5: newobj 0x0A000132  // Avalonia.Controls.TextBlock::.ctor
  IL_03CA: dup
  IL_03CB: stloc.s 12
  IL_03CD: dup
  IL_03CE: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_03D3: callvirt 0x0A000130  // ::Add
  IL_03D8: pop
  IL_03D9: ldloc.s 12
  IL_03DB: dup
  IL_03DC: dup
  IL_03DD: ldstr 0x700188FC  // "被动 ID 列表"
  IL_03E2: callvirt 0x0A00010C  // Avalonia.Controls.TextBlock::set_Text
  IL_03E7: dup
  IL_03E8: ldc.r8 0x1.a000000000000p+3
  IL_03F1: callvirt 0x0A000133  // Avalonia.Controls.TextBlock::set_FontSize
  IL_03F6: ldc.i4 600
  IL_03FB: callvirt 0x0A000134  // Avalonia.Controls.TextBlock::set_FontWeight
  IL_0400: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_0405: dup
  IL_0406: dup
  IL_0407: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_040C: newobj 0x0A00013B  // Avalonia.Controls.TextBox::.ctor
  IL_0411: dup
  IL_0412: stloc.s 13
  IL_0414: dup
  IL_0415: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_041A: callvirt 0x0A000130  // ::Add
  IL_041F: pop
  IL_0420: ldloc.s 13
  IL_0422: dup
  IL_0423: dup
  IL_0424: dup
  IL_0425: ldstr 0x700187E8  // "ResultBox"
  IL_042A: callvirt 0x0A00013C  // Avalonia.StyledElement::set_Name
  IL_042F: stloc.s 6
  IL_0431: ldloc.0
  IL_0432: ldfld 0x0A000800  // ::AvaloniaNameScope
  IL_0437: ldstr 0x700187E8  // "ResultBox"
  IL_043C: ldloc.s 6
  IL_043E: callvirt 0x0A00013E  // Avalonia.Controls.INameScope::Register
  IL_0443: dup
  IL_0444: ldc.i4.1
  IL_0445: callvirt 0x0A000149  // Avalonia.Controls.TextBox::set_TextWrapping
  IL_044A: dup
  IL_044B: ldc.i4.0
  IL_044C: call 0x0A000231  // Avalonia.Controls.ScrollViewer::SetHorizontalScrollBarVisibility
  IL_0451: ldc.r8 0x1.e000000000000p+5
  IL_045A: callvirt 0x0A000120  // Avalonia.Layout.Layoutable::set_MinHeight
  IL_045F: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_0464: dup
  IL_0465: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_046A: newobj 0x0A00012F  // Avalonia.Controls.StackPanel::.ctor
  IL_046F: dup
  IL_0470: stloc.s 14
  IL_0472: dup
  IL_0473: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_0478: callvirt 0x0A000130  // ::Add
  IL_047D: pop
  IL_047E: ldloc.s 14
  IL_0480: dup
  IL_0481: dup
  IL_0482: ldc.i4.0
  IL_0483: callvirt 0x0A000152  // Avalonia.Controls.StackPanel::set_Orientation
  IL_0488: dup
  IL_0489: ldc.i4.3
  IL_048A: callvirt 0x0A000153  // Avalonia.Layout.Layoutable::set_HorizontalAlignment
  IL_048F: dup
  IL_0490: ldc.r8 0x1.4000000000000p+3
  IL_0499: callvirt 0x0A000131  // Avalonia.Controls.StackPanel::set_Spacing
  IL_049E: dup
  IL_049F: dup
  IL_04A0: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_04A5: newobj 0x0A000154  // Avalonia.Controls.Button::.ctor
  IL_04AA: dup
  IL_04AB: stloc.s 15
  IL_04AD: dup
  IL_04AE: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_04B3: callvirt 0x0A000130  // ::Add
  IL_04B8: pop
  IL_04B9: ldloc.s 15
  IL_04BB: dup
  IL_04BC: dup
  IL_04BD: ldstr 0x700017F3  // "取消"
  IL_04C2: callvirt 0x0A000125  // Avalonia.Controls.ContentControl::set_Content
  IL_04C7: ldloc.s 16
  IL_04C9: ldfld 0x0A000156  // Avalonia.Controls.Button::ClickEvent
  IL_04CE: ldloc.0
  IL_04CF: ldfld 0x0A0007FC  // ::RootObject
  IL_04D4: ldftn 0x06000B32  // RuinaModStudio.Views.PassivePickerWindow::Cancel_Click
  IL_04DA: newobj 0x0A000157  // ::.ctor
  IL_04DF: ldc.i4.5
  IL_04E0: ldc.i4.0
  IL_04E1: callvirt 0x0A000158  // Avalonia.Interactivity.Interactive::AddHandler
  IL_04E6: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_04EB: dup
  IL_04EC: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_04F1: newobj 0x0A000154  // Avalonia.Controls.Button::.ctor
  IL_04F6: dup
  IL_04F7: stloc.s 17
  IL_04F9: dup
  IL_04FA: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_04FF: callvirt 0x0A000130  // ::Add
  IL_0504: pop
  IL_0505: ldloc.s 17
  IL_0507: dup
  IL_0508: dup
  IL_0509: callvirt 0x0A000137  // Avalonia.StyledElement::get_Classes
  IL_050E: ldstr 0x7000068A  // "primary"
  IL_0513: callvirt 0x0A000138  // Avalonia.Controls.Classes::Add
  IL_0518: dup
  IL_0519: ldstr 0x7001890E  // "应用到核心书页"
  IL_051E: callvirt 0x0A000125  // Avalonia.Controls.ContentControl::set_Content
  IL_0523: ldloc.s 16
  IL_0525: ldfld 0x0A000156  // Avalonia.Controls.Button::ClickEvent
  IL_052A: ldloc.0
  IL_052B: ldfld 0x0A0007FC  // ::RootObject
  IL_0530: ldftn 0x06000B31  // RuinaModStudio.Views.PassivePickerWindow::Apply_Click
  IL_0536: newobj 0x0A000157  // ::.ctor
  IL_053B: ldc.i4.5
  IL_053C: ldc.i4.0
  IL_053D: callvirt 0x0A000158  // Avalonia.Interactivity.Interactive::AddHandler
  IL_0542: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_0547: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_054C: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_0551: ldloc.0
  IL_0552: callvirt 0x0A000801  // ::PopParent
  IL_0557: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_055C: ldloc.0
  IL_055D: callvirt 0x0A000801  // ::PopParent
  IL_0562: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_0567: isinst 0x0100002C  // Avalonia.StyledElement
  IL_056C: dup
  IL_056D: stloc.s 18
  IL_056F: brfalse IL_0581
  IL_0574: ldloc.s 18
  IL_0576: ldloc.0
  IL_0577: ldfld 0x0A000800  // ::AvaloniaNameScope
  IL_057C: call 0x0A0000AA  // Avalonia.Controls.NameScope::SetNameScope
  IL_0581: ldloc.0
  IL_0582: ldfld 0x0A000800  // ::AvaloniaNameScope
  IL_0587: callvirt 0x0A0000AB  // Avalonia.Controls.INameScope::Complete
  IL_058C: ret
.end

.method 0x06000B36 RuinaModStudio.Views.PassivePickerWindow::!XamlIlPopulateTrampoline
.header 0x2 8 0x0
  IL_0000: ldsfld 0x04000EAA  // RuinaModStudio.Views.PassivePickerWindow::!XamlIlPopulateOverride
  IL_0005: brfalse IL_0016
  IL_000A: ldsfld 0x04000EAA  // RuinaModStudio.Views.PassivePickerWindow::!XamlIlPopulateOverride
  IL_000F: ldarg.0
  IL_0010: call 0x0A0000AC  // ::Invoke
  IL_0015: ret
  IL_0016: nop
  IL_0017: ldnull
  IL_0018: call 0x0A000080  // Avalonia.Markup.Xaml.XamlIl.Runtime.XamlIlRuntimeHelpers::CreateRootServiceProviderV3
  IL_001D: ldarg.0
  IL_001E: call 0x06000B35  // RuinaModStudio.Views.PassivePickerWindow::!XamlIlPopulate
  IL_0023: ret
.end

.method 0x06000B37 <>c::.cctor
.header 0x2 8 0x0
  IL_0000: newobj 0x06000B38  // <>c::.ctor
  IL_0005: stsfld 0x04000EAB  // <>c::<>9
  IL_000A: ret
.end

.method 0x06000B39 <>c::<.ctor>b__3_1
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: callvirt 0x06001AF3  // RuinaModStudio.Models.EffectPreset::get_Category
  IL_0006: ldstr 0x70002133  // "passive"
  IL_000B: call 0x0A000062  // System.String::op_Equality
  IL_0010: ret
.end

.method 0x06000B3B <>c::<Apply_Click>b__7_0
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: callvirt 0x06000B28  // RuinaModStudio.Views.PassiveChoice::get_Selected
  IL_0006: ret
.end

.method 0x06000B3C <>c::<Apply_Click>b__7_1
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: callvirt 0x06000B22  // RuinaModStudio.Views.PassiveChoice::get_Id
  IL_0006: ret
.end

.method 0x06000B3E <>c__DisplayClass5_0::<Refresh>b__0
.header 0x3013 3 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04000EB4  // <>c__DisplayClass5_0::q
  IL_0006: callvirt 0x0A0000D0  // System.String::get_Length
  IL_000B: brfalse.s IL_0048
  IL_000D: ldarg.1
  IL_000E: callvirt 0x06000B22  // RuinaModStudio.Views.PassiveChoice::get_Id
  IL_0013: ldarg.0
  IL_0014: ldfld 0x04000EB4  // <>c__DisplayClass5_0::q
  IL_0019: ldc.i4.5
  IL_001A: callvirt 0x0A000238  // System.String::Contains
  IL_001F: brtrue.s IL_0048
  IL_0021: ldarg.1
  IL_0022: callvirt 0x06000B24  // RuinaModStudio.Views.PassiveChoice::get_Name
  IL_0027: ldarg.0
  IL_0028: ldfld 0x04000EB4  // <>c__DisplayClass5_0::q
  IL_002D: ldc.i4.5
  IL_002E: callvirt 0x0A000238  // System.String::Contains
  IL_0033: brtrue.s IL_0048
  IL_0035: ldarg.1
  IL_0036: callvirt 0x06000B26  // RuinaModStudio.Views.PassiveChoice::get_Description
  IL_003B: ldarg.0
  IL_003C: ldfld 0x04000EB4  // <>c__DisplayClass5_0::q
  IL_0041: ldc.i4.5
  IL_0042: callvirt 0x0A000238  // System.String::Contains
  IL_0047: ret
  IL_0048: ldc.i4.1
  IL_0049: ret
.end

.method 0x06000B3F _______________________::Build_1
.header 0x3013 12 0x1100036f
  IL_0000: ldarg.0
  IL_0001: call 0x06000B40  // _______________________::CreateContext
  IL_0006: stloc.0
  IL_0007: ldloc.0
  IL_0008: newobj 0x0A00014A  // Avalonia.Controls.CheckBox::.ctor
  IL_000D: stfld 0x0A0007FD  // ::IntermediateRoot
  IL_0012: ldloc.0
  IL_0013: ldfld 0x0A0007FD  // ::IntermediateRoot
  IL_0018: dup
  IL_0019: dup
  IL_001A: dup
  IL_001B: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_0020: stloc.1
  IL_0021: ldloc.0
  IL_0022: ldloc.1
  IL_0023: callvirt 0x0A0007FE  // ::PushParent
  IL_0028: ldloc.1
  IL_0029: dup
  IL_002A: ldsfld 0x0A000802  // Avalonia.Controls.Primitives.ToggleButton::IsCheckedProperty
  IL_002F: newobj 0x0A0001E1  // Avalonia.Data.CompiledBindingPathBuilder::.ctor
  IL_0034: call 0x06001BBE  // CompiledAvaloniaXaml.XamlIlHelpers::___________________________
  IL_0039: ldnull
  IL_003A: ldftn 0x0A0001E2  // Avalonia.Markup.Xaml.MarkupExtensions.CompiledBindings.PropertyInfoAccessorFactory::CreateInpcPropertyAccessor
  IL_0040: newobj 0x0A0001E3  // ::.ctor
  IL_0045: ldc.i4.0
  IL_0046: callvirt 0x2B000495  // Avalonia.Data.CompiledBindingPathBuilder::Property
  IL_004B: callvirt 0x0A0001E5  // Avalonia.Data.CompiledBindingPathBuilder::Build
  IL_0050: newobj 0x0A0001E6  // Avalonia.Markup.Xaml.MarkupExtensions.CompiledBindingExtension::.ctor
  IL_0055: dup
  IL_0056: pop
  IL_0057: ldloc.0
  IL_0058: ldloc.0
  IL_0059: ldsfld 0x0A000802  // Avalonia.Controls.Primitives.ToggleButton::IsCheckedProperty
  IL_005E: stfld 0x0A0007FF  // ::ProvideTargetProperty
  IL_0063: callvirt 0x0A0001E7  // Avalonia.Markup.Xaml.MarkupExtensions.CompiledBindingExtension::ProvideValue
  IL_0068: ldloc.0
  IL_0069: ldnull
  IL_006A: stfld 0x0A0007FF  // ::ProvideTargetProperty
  IL_006F: callvirt 0x0A000122  // Avalonia.AvaloniaObject::Bind
  IL_0074: pop
  IL_0075: dup
  IL_0076: ldc.i4.0
  IL_0077: callvirt 0x0A000153  // Avalonia.Layout.Layoutable::set_HorizontalAlignment
  IL_007C: dup
  IL_007D: ldc.i4.1
  IL_007E: callvirt 0x0A0001C0  // Avalonia.Layout.Layoutable::set_VerticalAlignment
  IL_0083: dup
  IL_0084: newobj 0x0A00012F  // Avalonia.Controls.StackPanel::.ctor
  IL_0089: dup
  IL_008A: stloc.2
  IL_008B: dup
  IL_008C: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_0091: callvirt 0x0A000125  // Avalonia.Controls.ContentControl::set_Content
  IL_0096: pop
  IL_0097: ldloc.2
  IL_0098: dup
  IL_0099: stloc.3
  IL_009A: ldloc.0
  IL_009B: ldloc.3
  IL_009C: callvirt 0x0A0007FE  // ::PushParent
  IL_00A1: ldloc.3
  IL_00A2: dup
  IL_00A3: ldc.i4.0
  IL_00A4: callvirt 0x0A000152  // Avalonia.Controls.StackPanel::set_Orientation
  IL_00A9: dup
  IL_00AA: ldc.r8 0x1.0000000000000p+3
  IL_00B3: callvirt 0x0A000131  // Avalonia.Controls.StackPanel::set_Spacing
  IL_00B8: dup
  IL_00B9: dup
  IL_00BA: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_00BF: newobj 0x0A000132  // Avalonia.Controls.TextBlock::.ctor
  IL_00C4: dup
  IL_00C5: stloc.s 4
  IL_00C7: dup
  IL_00C8: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_00CD: callvirt 0x0A000130  // ::Add
  IL_00D2: pop
  IL_00D3: ldloc.s 4
  IL_00D5: dup
  IL_00D6: stloc.s 5
  IL_00D8: ldloc.0
  IL_00D9: ldloc.s 5
  IL_00DB: callvirt 0x0A0007FE  // ::PushParent
  IL_00E0: ldloc.s 5
  IL_00E2: dup
  IL_00E3: ldsfld 0x0A0001E0  // Avalonia.Controls.TextBlock::TextProperty
  IL_00E8: newobj 0x0A0001E1  // Avalonia.Data.CompiledBindingPathBuilder::.ctor
  IL_00ED: call 0x06001BC0  // CompiledAvaloniaXaml.XamlIlHelpers::______________________________
  IL_00F2: ldnull
  IL_00F3: ldftn 0x0A0001E2  // Avalonia.Markup.Xaml.MarkupExtensions.CompiledBindings.PropertyInfoAccessorFactory::CreateInpcPropertyAccessor
  IL_00F9: newobj 0x0A0001E3  // ::.ctor
  IL_00FE: ldc.i4.0
  IL_00FF: callvirt 0x2B000496  // Avalonia.Data.CompiledBindingPathBuilder::Property
  IL_0104: callvirt 0x0A0001E5  // Avalonia.Data.CompiledBindingPathBuilder::Build
  IL_0109: newobj 0x0A0001E6  // Avalonia.Markup.Xaml.MarkupExtensions.CompiledBindingExtension::.ctor
  IL_010E: dup
  IL_010F: pop
  IL_0110: ldloc.0
  IL_0111: ldloc.0
  IL_0112: ldsfld 0x0A0001E0  // Avalonia.Controls.TextBlock::TextProperty
  IL_0117: stfld 0x0A0007FF  // ::ProvideTargetProperty
  IL_011C: callvirt 0x0A0001E7  // Avalonia.Markup.Xaml.MarkupExtensions.CompiledBindingExtension::ProvideValue
  IL_0121: ldloc.0
  IL_0122: ldnull
  IL_0123: stfld 0x0A0007FF  // ::ProvideTargetProperty
  IL_0128: callvirt 0x0A000122  // Avalonia.AvaloniaObject::Bind
  IL_012D: pop
  IL_012E: dup
  IL_012F: ldc.i4.2
  IL_0130: callvirt 0x0A0001C0  // Avalonia.Layout.Layoutable::set_VerticalAlignment
  IL_0135: ldc.i4.1
  IL_0136: callvirt 0x0A000136  // Avalonia.Controls.TextBlock::set_TextWrapping
  IL_013B: ldloc.0
  IL_013C: callvirt 0x0A000801  // ::PopParent
  IL_0141: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_0146: dup
  IL_0147: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_014C: newobj 0x0A000132  // Avalonia.Controls.TextBlock::.ctor
  IL_0151: dup
  IL_0152: stloc.s 6
  IL_0154: dup
  IL_0155: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_015A: callvirt 0x0A000130  // ::Add
  IL_015F: pop
  IL_0160: ldloc.s 6
  IL_0162: dup
  IL_0163: stloc.s 5
  IL_0165: ldloc.0
  IL_0166: ldloc.s 5
  IL_0168: callvirt 0x0A0007FE  // ::PushParent
  IL_016D: ldloc.s 5
  IL_016F: dup
  IL_0170: ldsfld 0x0A0001E0  // Avalonia.Controls.TextBlock::TextProperty
  IL_0175: newobj 0x0A0001E1  // Avalonia.Data.CompiledBindingPathBuilder::.ctor
  IL_017A: call 0x06001BC3  // CompiledAvaloniaXaml.XamlIlHelpers::__________________________________
  IL_017F: ldnull
  IL_0180: ldftn 0x0A0001E2  // Avalonia.Markup.Xaml.MarkupExtensions.CompiledBindings.PropertyInfoAccessorFactory::CreateInpcPropertyAccessor
  IL_0186: newobj 0x0A0001E3  // ::.ctor
  IL_018B: ldc.i4.0
  IL_018C: callvirt 0x2B000496  // Avalonia.Data.CompiledBindingPathBuilder::Property
  IL_0191: callvirt 0x0A0001E5  // Avalonia.Data.CompiledBindingPathBuilder::Build
  IL_0196: newobj 0x0A0001E6  // Avalonia.Markup.Xaml.MarkupExtensions.CompiledBindingExtension::.ctor
  IL_019B: dup
  IL_019C: pop
  IL_019D: ldloc.0
  IL_019E: ldloc.0
  IL_019F: ldsfld 0x0A0001E0  // Avalonia.Controls.TextBlock::TextProperty
  IL_01A4: stfld 0x0A0007FF  // ::ProvideTargetProperty
  IL_01A9: callvirt 0x0A0001E7  // Avalonia.Markup.Xaml.MarkupExtensions.CompiledBindingExtension::ProvideValue
  IL_01AE: ldloc.0
  IL_01AF: ldnull
  IL_01B0: stfld 0x0A0007FF  // ::ProvideTargetProperty
  IL_01B5: callvirt 0x0A000122  // Avalonia.AvaloniaObject::Bind
  IL_01BA: pop
  IL_01BB: dup
  IL_01BC: dup
  IL_01BD: callvirt 0x0A000137  // Avalonia.StyledElement::get_Classes
  IL_01C2: ldstr 0x700006A6  // "muted"
  IL_01C7: callvirt 0x0A000138  // Avalonia.Controls.Classes::Add
  IL_01CC: callvirt 0x0A000137  // Avalonia.StyledElement::get_Classes
  IL_01D1: ldstr 0x700006B2  // "small"
  IL_01D6: callvirt 0x0A000138  // Avalonia.Controls.Classes::Add
  IL_01DB: dup
  IL_01DC: ldc.i4.2
  IL_01DD: callvirt 0x0A0001C0  // Avalonia.Layout.Layoutable::set_VerticalAlignment
  IL_01E2: dup
  IL_01E3: ldc.i4.1
  IL_01E4: callvirt 0x0A000136  // Avalonia.Controls.TextBlock::set_TextWrapping
  IL_01E9: ldc.r8 0x1.9000000000000p+8
  IL_01F2: callvirt 0x0A0001E8  // Avalonia.Layout.Layoutable::set_MaxWidth
  IL_01F7: ldloc.0
  IL_01F8: callvirt 0x0A000801  // ::PopParent
  IL_01FD: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_0202: ldloc.0
  IL_0203: callvirt 0x0A000801  // ::PopParent
  IL_0208: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_020D: ldloc.0
  IL_020E: callvirt 0x0A000801  // ::PopParent
  IL_0213: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_0218: ret
.end

.method 0x06000B40 _______________________::CreateContext
.header 0x3013 5 0x11000370
  IL_0000: ldarg.0
  IL_0001: ldc.i4.1
  IL_0002: newarr 0x01000001  // System.Object
  IL_0007: dup
  IL_0008: ldc.i4.0
  IL_0009: ldsfld 0x0400179D  // NamespaceInfo:/Views/PassivePickerWindow.axaml::Singleton
  IL_000E: castclass 0x01000001  // System.Object
  IL_0013: stelem.ref
  IL_0014: ldstr 0x700187FC  // "avares://RuinaModStudio/Views/PassivePickerWindow.axaml"
  IL_0019: newobj 0x0A0007FB  // ::.ctor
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
  IL_004A: castclass 0x0200026C  // RuinaModStudio.Views.PassivePickerWindow
  IL_004F: stfld 0x0A0007FC  // ::RootObject
  IL_0054: ldloc.0
  IL_0055: ret
.end
