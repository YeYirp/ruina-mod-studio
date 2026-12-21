
.method 0x06000BCA RuinaModStudio.Views.V10PanelWindow::.ctor
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldnull
  IL_0002: ldnull
  IL_0003: ldnull
  IL_0004: ldc.i4.0
  IL_0005: ldnull
  IL_0006: call 0x06000BCB  // RuinaModStudio.Views.V10PanelWindow::.ctor
  IL_000B: ret
.end

.method 0x06000BCB RuinaModStudio.Views.V10PanelWindow::.ctor
.header 0x3013 3 0x1100038e
  IL_0000: ldarg.0
  IL_0001: newobj 0x0A000851  // ::.ctor
  IL_0006: stfld 0x04000F14  // RuinaModStudio.Views.V10PanelWindow::_diffRows
  IL_000B: ldarg.0
  IL_000C: call 0x0A000101  // Avalonia.Controls.Window::.ctor
  IL_0011: ldarg.0
  IL_0012: ldc.i4.1
  IL_0013: call 0x06000BF7  // RuinaModStudio.Views.V10PanelWindow::InitializeComponent
  IL_0018: ldarg.0
  IL_0019: ldarg.1
  IL_001A: stfld 0x04000F12  // RuinaModStudio.Views.V10PanelWindow::_project
  IL_001F: ldarg.0
  IL_0020: ldarg.2
  IL_0021: dup
  IL_0022: brtrue.s IL_002A
  IL_0024: pop
  IL_0025: newobj 0x06000D53  // RuinaModStudio.Services.ModProjectService::.ctor
  IL_002A: stfld 0x04000F13  // RuinaModStudio.Views.V10PanelWindow::_service
  IL_002F: ldarg.0
  IL_0030: ldarg.3
  IL_0031: dup
  IL_0032: brtrue.s IL_0054
  IL_0034: pop
  IL_0035: ldsfld 0x04000F40  // <>c::<>9__7_0
  IL_003A: dup
  IL_003B: brtrue.s IL_0054
  IL_003D: pop
  IL_003E: ldsfld 0x04000F3F  // <>c::<>9
  IL_0043: ldftn 0x06000C01  // <>c::<.ctor>b__7_0
  IL_0049: newobj 0x0A0000B3  // ::.ctor
  IL_004E: dup
  IL_004F: stsfld 0x04000F40  // <>c::<>9__7_0
  IL_0054: stfld 0x04000F18  // RuinaModStudio.Views.V10PanelWindow::_enabled
  IL_0059: ldarg.0
  IL_005A: ldarg.s 4
  IL_005C: stfld 0x04000F19  // RuinaModStudio.Views.V10PanelWindow::_draft
  IL_0061: ldarg.0
  IL_0062: ldfld 0x04000F21  // RuinaModStudio.Views.V10PanelWindow::BatchTab
  IL_0067: ldarg.0
  IL_0068: ldfld 0x04000F18  // RuinaModStudio.Views.V10PanelWindow::_enabled
  IL_006D: ldstr 0x70014E20  // "batchSheet"
  IL_0072: callvirt 0x0A00082D  // ::Invoke
  IL_0077: callvirt 0x0A00010D  // Avalonia.Visual::set_IsVisible
  IL_007C: ldarg.0
  IL_007D: ldfld 0x04000F27  // RuinaModStudio.Views.V10PanelWindow::BatchFirstId
  IL_0082: ldarg.0
  IL_0083: call 0x06000BE7  // RuinaModStudio.Views.V10PanelWindow::get_CanChangeId
  IL_0088: callvirt 0x0A00010D  // Avalonia.Visual::set_IsVisible
  IL_008D: ldarg.0
  IL_008E: ldfld 0x04000F1C  // RuinaModStudio.Views.V10PanelWindow::ToolsTabs
  IL_0093: stloc.0
  IL_0094: ldarg.s 5
  IL_0096: stloc.2
  IL_0097: ldloc.2
  IL_0098: ldstr 0x70011CE3  // "batch"
  IL_009D: call 0x0A000062  // System.String::op_Equality
  IL_00A2: brtrue.s IL_00CD
  IL_00A4: ldloc.2
  IL_00A5: ldstr 0x70011CCD  // "references"
  IL_00AA: call 0x0A000062  // System.String::op_Equality
  IL_00AF: brtrue.s IL_00DE
  IL_00B1: ldloc.2
  IL_00B2: ldstr 0x70011CC3  // "diff"
  IL_00B7: call 0x0A000062  // System.String::op_Equality
  IL_00BC: brtrue.s IL_00E2
  IL_00BE: ldloc.2
  IL_00BF: ldstr 0x70011CB3  // "artwork"
  IL_00C4: call 0x0A000062  // System.String::op_Equality
  IL_00C9: brtrue.s IL_00E6
  IL_00CB: br.s IL_00EA
  IL_00CD: ldarg.0
  IL_00CE: ldfld 0x04000F21  // RuinaModStudio.Views.V10PanelWindow::BatchTab
  IL_00D3: callvirt 0x0A00026C  // Avalonia.Visual::get_IsVisible
  IL_00D8: brfalse.s IL_00EA
  IL_00DA: ldc.i4.1
  IL_00DB: stloc.1
  IL_00DC: br.s IL_00EC
  IL_00DE: ldc.i4.2
  IL_00DF: stloc.1
  IL_00E0: br.s IL_00EC
  IL_00E2: ldc.i4.3
  IL_00E3: stloc.1
  IL_00E4: br.s IL_00EC
  IL_00E6: ldc.i4.4
  IL_00E7: stloc.1
  IL_00E8: br.s IL_00EC
  IL_00EA: ldc.i4.0
  IL_00EB: stloc.1
  IL_00EC: ldloc.0
  IL_00ED: ldloc.1
  IL_00EE: callvirt 0x0A000187  // Avalonia.Controls.Primitives.SelectingItemsControl::set_SelectedIndex
  IL_00F3: ldarg.0
  IL_00F4: ldfld 0x04000F38  // RuinaModStudio.Views.V10PanelWindow::FrameLength
  IL_00F9: call 0x0600008D  // RuinaModStudio.App::get_CurrentSettings
  IL_00FE: callvirt 0x06001B5D  // RuinaModStudio.Models.UserSettings::get_DefaultFrameLength
  IL_0103: stloc.1
  IL_0104: ldloca.s 1
  IL_0106: call 0x0A0002C7  // System.Int32::ToString
  IL_010B: callvirt 0x0A000106  // Avalonia.Controls.TextBox::set_Text
  IL_0110: ldarg.0
  IL_0111: ldarg.1
  IL_0112: brfalse.s IL_0126
  IL_0114: ldstr 0x7001919A  // "增强工具箱 · V1.0 · "
  IL_0119: ldarg.1
  IL_011A: callvirt 0x06001B00  // RuinaModStudio.Models.ModProject::get_Title
  IL_011F: call 0x0A0000DE  // System.String::Concat
  IL_0124: br.s IL_012B
  IL_0126: ldstr 0x700191BA  // "增强工具箱 · V1.0（未打开项目）"
  IL_012B: call 0x0A00011C  // Avalonia.Controls.Window::set_Title
  IL_0130: ldarg.0
  IL_0131: ldarg.0
  IL_0132: ldftn 0x06000BF8  // RuinaModStudio.Views.V10PanelWindow::<.ctor>b__7_1
  IL_0138: newobj 0x0A000157  // ::.ctor
  IL_013D: call 0x0A000221  // Avalonia.Controls.Control::add_Loaded
  IL_0142: ldarg.0
  IL_0143: ldfld 0x04000F1C  // RuinaModStudio.Views.V10PanelWindow::ToolsTabs
  IL_0148: ldarg.0
  IL_0149: ldftn 0x06000BF9  // RuinaModStudio.Views.V10PanelWindow::<.ctor>b__7_2
  IL_014F: newobj 0x0A0001C4  // ::.ctor
  IL_0154: callvirt 0x0A00025D  // Avalonia.Controls.Primitives.SelectingItemsControl::add_SelectionChanged
  IL_0159: ret
.end

.method 0x06000BCC RuinaModStudio.Views.V10PanelWindow::RefreshPresetList
.header 0x3013 4 0x1100038f
  IL_0000: newobj 0x06000C19  // <>c__DisplayClass8_0::.ctor
  IL_0005: stloc.0
  IL_0006: ldarg.0
  IL_0007: ldfld 0x04000F3D  // RuinaModStudio.Views.V10PanelWindow::PresetList
  IL_000C: brfalse.s IL_001E
  IL_000E: ldarg.0
  IL_000F: ldfld 0x04000F3B  // RuinaModStudio.Views.V10PanelWindow::PresetSearch
  IL_0014: brfalse.s IL_001E
  IL_0016: ldarg.0
  IL_0017: ldfld 0x04000F3A  // RuinaModStudio.Views.V10PanelWindow::PresetCategory
  IL_001C: brtrue.s IL_001F
  IL_001E: ret
  IL_001F: ldloc.0
  IL_0020: ldarg.0
  IL_0021: ldfld 0x04000F3B  // RuinaModStudio.Views.V10PanelWindow::PresetSearch
  IL_0026: callvirt 0x0A000107  // Avalonia.Controls.TextBox::get_Text
  IL_002B: dup
  IL_002C: brtrue.s IL_0032
  IL_002E: pop
  IL_002F: ldnull
  IL_0030: br.s IL_0037
  IL_0032: call 0x0A000108  // System.String::Trim
  IL_0037: dup
  IL_0038: brtrue.s IL_0040
  IL_003A: pop
  IL_003B: ldstr 0x700012C1  // ""
  IL_0040: stfld 0x04000F54  // <>c__DisplayClass8_0::query
  IL_0045: ldarg.0
  IL_0046: ldfld 0x04000F3A  // RuinaModStudio.Views.V10PanelWindow::PresetCategory
  IL_004B: callvirt 0x0A000191  // Avalonia.Controls.Primitives.SelectingItemsControl::get_SelectedIndex
  IL_0050: stloc.2
  IL_0051: ldloc.2
  IL_0052: switch IL_0065,IL_006D,IL_0075
  IL_0063: br.s IL_007D
  IL_0065: ldstr 0x70002143  // "page"
  IL_006A: stloc.1
  IL_006B: br.s IL_0083
  IL_006D: ldstr 0x70001F99  // "dice"
  IL_0072: stloc.1
  IL_0073: br.s IL_0083
  IL_0075: ldstr 0x70002133  // "passive"
  IL_007A: stloc.1
  IL_007B: br.s IL_0083
  IL_007D: ldstr 0x700012C1  // ""
  IL_0082: stloc.1
  IL_0083: ldloc.0
  IL_0084: ldloc.1
  IL_0085: stfld 0x04000F53  // <>c__DisplayClass8_0::category
  IL_008A: ldarg.0
  IL_008B: ldfld 0x04000F3D  // RuinaModStudio.Views.V10PanelWindow::PresetList
  IL_0090: call 0x060012CF  // RuinaModStudio.Services.EffectPresetService::get_All
  IL_0095: ldloc.0
  IL_0096: ldftn 0x06000C1A  // <>c__DisplayClass8_0::<RefreshPresetList>b__0
  IL_009C: newobj 0x0A000222  // ::.ctor
  IL_00A1: call 0x2B000033  // System.Linq.Enumerable::Where
  IL_00A6: ldloc.0
  IL_00A7: ldftn 0x06000C1B  // <>c__DisplayClass8_0::<RefreshPresetList>b__1
  IL_00AD: newobj 0x0A000222  // ::.ctor
  IL_00B2: call 0x2B000033  // System.Linq.Enumerable::Where
  IL_00B7: ldsfld 0x04000F41  // <>c::<>9__8_2
  IL_00BC: dup
  IL_00BD: brtrue.s IL_00D6
  IL_00BF: pop
  IL_00C0: ldsfld 0x04000F3F  // <>c::<>9
  IL_00C5: ldftn 0x06000C02  // <>c::<RefreshPresetList>b__8_2
  IL_00CB: newobj 0x0A000224  // ::.ctor
  IL_00D0: dup
  IL_00D1: stsfld 0x04000F41  // <>c::<>9__8_2
  IL_00D6: call 0x2B000035  // System.Linq.Enumerable::Select
  IL_00DB: call 0x2B000036  // System.Linq.Enumerable::ToList
  IL_00E0: callvirt 0x0A000186  // Avalonia.Controls.ItemsControl::set_ItemsSource
  IL_00E5: ret
.end

.method 0x06000BCD RuinaModStudio.Views.V10PanelWindow::OpenPresets_Click
.header 0x3013 2 0x11000390
  IL_0000: ldloca.s 0
  IL_0002: call 0x0A00010F  // System.Runtime.CompilerServices.AsyncVoidMethodBuilder::Create
  IL_0007: stfld 0x04000F6B  // <OpenPresets_Click>d__9::<>t__builder
  IL_000C: ldloca.s 0
  IL_000E: ldarg.0
  IL_000F: stfld 0x04000F6C  // <OpenPresets_Click>d__9::<>4__this
  IL_0014: ldloca.s 0
  IL_0016: ldc.i4.m1
  IL_0017: stfld 0x04000F6A  // <OpenPresets_Click>d__9::<>1__state
  IL_001C: ldloca.s 0
  IL_001E: ldflda 0x04000F6B  // <OpenPresets_Click>d__9::<>t__builder
  IL_0023: ldloca.s 0
  IL_0025: call 0x2B0004AF  // System.Runtime.CompilerServices.AsyncVoidMethodBuilder::Start
  IL_002A: ret
.end

.method 0x06000BCE RuinaModStudio.Views.V10PanelWindow::PresetCategory_SelectionChanged
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04000F17  // RuinaModStudio.Views.V10PanelWindow::_loaded
  IL_0006: brfalse.s IL_000E
  IL_0008: ldarg.0
  IL_0009: call 0x06000BCC  // RuinaModStudio.Views.V10PanelWindow::RefreshPresetList
  IL_000E: ret
.end

.method 0x06000BCF RuinaModStudio.Views.V10PanelWindow::PresetSearch_TextChanged
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x06000BCC  // RuinaModStudio.Views.V10PanelWindow::RefreshPresetList
  IL_0006: ret
.end

.method 0x06000BD0 RuinaModStudio.Views.V10PanelWindow::GenId_Click
.header 0x3013 4 0x110000da
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04000F12  // RuinaModStudio.Views.V10PanelWindow::_project
  IL_0006: brtrue.s IL_0019
  IL_0008: ldarg.0
  IL_0009: ldfld 0x04000F20  // RuinaModStudio.Views.V10PanelWindow::IdResult
  IL_000E: ldstr 0x700125FE  // "请先打开项目。"
  IL_0013: callvirt 0x0A000106  // Avalonia.Controls.TextBox::set_Text
  IL_0018: ret
  IL_0019: ldarg.0
  IL_001A: ldfld 0x04000F1D  // RuinaModStudio.Views.V10PanelWindow::IdCategory
  IL_001F: callvirt 0x0A000191  // Avalonia.Controls.Primitives.SelectingItemsControl::get_SelectedIndex
  IL_0024: stloc.3
  IL_0025: ldloc.3
  IL_0026: ldc.i4.1
  IL_0027: beq.s IL_002F
  IL_0029: ldloc.3
  IL_002A: ldc.i4.2
  IL_002B: beq.s IL_0037
  IL_002D: br.s IL_003F
  IL_002F: ldstr 0x700191E2  // "keypage"
  IL_0034: stloc.2
  IL_0035: br.s IL_0045
  IL_0037: ldstr 0x70002133  // "passive"
  IL_003C: stloc.2
  IL_003D: br.s IL_0045
  IL_003F: ldstr 0x700191F2  // "card"
  IL_0044: stloc.2
  IL_0045: ldloc.2
  IL_0046: stloc.0
  IL_0047: ldarg.0
  IL_0048: ldfld 0x04000F12  // RuinaModStudio.Views.V10PanelWindow::_project
  IL_004D: ldloc.0
  IL_004E: ldarg.0
  IL_004F: ldfld 0x04000F1E  // RuinaModStudio.Views.V10PanelWindow::IdPrefix
  IL_0054: callvirt 0x0A000107  // Avalonia.Controls.TextBox::get_Text
  IL_0059: dup
  IL_005A: brtrue.s IL_0060
  IL_005C: pop
  IL_005D: ldnull
  IL_005E: br.s IL_0065
  IL_0060: call 0x0A000108  // System.String::Trim
  IL_0065: dup
  IL_0066: brtrue.s IL_006E
  IL_0068: pop
  IL_0069: ldstr 0x700012C1  // ""
  IL_006E: call 0x060019F2  // RuinaModStudio.Services.V10Features::NextAvailableId
  IL_0073: stloc.1
  IL_0074: ldarg.0
  IL_0075: ldfld 0x04000F20  // RuinaModStudio.Views.V10PanelWindow::IdResult
  IL_007A: ldloc.1
  IL_007B: callvirt 0x0A000106  // Avalonia.Controls.TextBox::set_Text
  IL_0080: ret
.end

.method 0x06000BD1 RuinaModStudio.Views.V10PanelWindow::RefFind_Click
.header 0x301b 4 0x11000391
  IL_0000: newobj 0x06000C09  // <>c__DisplayClass13_0::.ctor
  IL_0005: stloc.0
  IL_0006: ldarg.0
  IL_0007: ldfld 0x04000F12  // RuinaModStudio.Views.V10PanelWindow::_project
  IL_000C: brtrue.s IL_001F
  IL_000E: ldarg.0
  IL_000F: ldfld 0x04000F2D  // RuinaModStudio.Views.V10PanelWindow::RefSummary
  IL_0014: ldstr 0x700125FE  // "请先打开项目。"
  IL_0019: callvirt 0x0A00010C  // Avalonia.Controls.TextBlock::set_Text
  IL_001E: ret
  IL_001F: ldloc.0
  IL_0020: ldarg.0
  IL_0021: ldfld 0x04000F2C  // RuinaModStudio.Views.V10PanelWindow::RefQuery
  IL_0026: callvirt 0x0A000107  // Avalonia.Controls.TextBox::get_Text
  IL_002B: dup
  IL_002C: brtrue.s IL_0032
  IL_002E: pop
  IL_002F: ldnull
  IL_0030: br.s IL_0037
  IL_0032: call 0x0A000108  // System.String::Trim
  IL_0037: dup
  IL_0038: brtrue.s IL_0040
  IL_003A: pop
  IL_003B: ldstr 0x700012C1  // ""
  IL_0040: stfld 0x04000F48  // <>c__DisplayClass13_0::q
  IL_0045: ldloc.0
  IL_0046: ldfld 0x04000F48  // <>c__DisplayClass13_0::q
  IL_004B: callvirt 0x0A0000D0  // System.String::get_Length
  IL_0050: brtrue.s IL_0063
  IL_0052: ldarg.0
  IL_0053: ldfld 0x04000F2D  // RuinaModStudio.Views.V10PanelWindow::RefSummary
  IL_0058: ldstr 0x700191FC  // "请输入 ID 或名称。"
  IL_005D: callvirt 0x0A00010C  // Avalonia.Controls.TextBlock::set_Text
  IL_0062: ret
  IL_0063: ldarg.0
  IL_0064: ldfld 0x04000F12  // RuinaModStudio.Views.V10PanelWindow::_project
  IL_0069: call 0x060019F5  // RuinaModStudio.Services.V10Features::ListReferencable
  IL_006E: ldloc.0
  IL_006F: ldftn 0x06000C0A  // <>c__DisplayClass13_0::<RefFind_Click>b__0
  IL_0075: newobj 0x0A000852  // ::.ctor
  IL_007A: call 0x2B0004B0  // System.Linq.Enumerable::Where
  IL_007F: call 0x2B0004B1  // System.Linq.Enumerable::ToList
  IL_0084: stloc.1
  IL_0085: ldloc.1
  IL_0086: callvirt 0x0A000853  // ::get_Count
  IL_008B: brtrue.s IL_00AE
  IL_008D: ldarg.0
  IL_008E: ldfld 0x04000F2E  // RuinaModStudio.Views.V10PanelWindow::RefResults
  IL_0093: call 0x2B00000A  // System.Array::Empty
  IL_0098: callvirt 0x0A000186  // Avalonia.Controls.ItemsControl::set_ItemsSource
  IL_009D: ldarg.0
  IL_009E: ldfld 0x04000F2D  // RuinaModStudio.Views.V10PanelWindow::RefSummary
  IL_00A3: ldstr 0x70019214  // "没有匹配的条目。"
  IL_00A8: callvirt 0x0A00010C  // Avalonia.Controls.TextBlock::set_Text
  IL_00AD: ret
  IL_00AE: newobj 0x0A00016A  // ::.ctor
  IL_00B3: stloc.2
  IL_00B4: ldloc.1
  IL_00B5: callvirt 0x0A000854  // ::GetEnumerator
  IL_00BA: stloc.3
  IL_00BB: br IL_01CD
  IL_00C0: ldloca.s 3
  IL_00C2: call 0x0A000855  // ::get_Current
  IL_00C7: stloc.s 4
  IL_00C9: ldloc.2
  IL_00CA: ldc.i4.6
  IL_00CB: ldc.i4.3
  IL_00CC: newobj 0x0A0000C7  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::.ctor
  IL_00D1: stloc.s 5
  IL_00D3: ldloca.s 5
  IL_00D5: ldstr 0x700007A6  // "["
  IL_00DA: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_00DF: ldloca.s 5
  IL_00E1: ldloc.s 4
  IL_00E3: callvirt 0x06001A02  // ReferenceHit::get_Kind
  IL_00E8: call 0x0A0000CB  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_00ED: ldloca.s 5
  IL_00EF: ldstr 0x700007AE  // "] "
  IL_00F4: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_00F9: ldloca.s 5
  IL_00FB: ldloc.s 4
  IL_00FD: callvirt 0x06001A06  // ReferenceHit::get_Name
  IL_0102: call 0x0A0000CB  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_0107: ldloca.s 5
  IL_0109: ldstr 0x70019226  // " ("
  IL_010E: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_0113: ldloca.s 5
  IL_0115: ldloc.s 4
  IL_0117: callvirt 0x06001A04  // ReferenceHit::get_Id
  IL_011C: call 0x0A0000CB  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_0121: ldloca.s 5
  IL_0123: ldstr 0x7001922C  // ")"
  IL_0128: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_012D: ldloca.s 5
  IL_012F: call 0x0A0000CE  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::ToStringAndClear
  IL_0134: callvirt 0x0A0001FA  // ::Add
  IL_0139: ldarg.0
  IL_013A: ldfld 0x04000F12  // RuinaModStudio.Views.V10PanelWindow::_project
  IL_013F: ldloc.s 4
  IL_0141: callvirt 0x06001A04  // ReferenceHit::get_Id
  IL_0146: call 0x060019F4  // RuinaModStudio.Services.V10Features::FindReferences
  IL_014B: callvirt 0x0A000854  // ::GetEnumerator
  IL_0150: stloc.s 6
  IL_0152: br.s IL_01B4
  IL_0154: ldloca.s 6
  IL_0156: call 0x0A000855  // ::get_Current
  IL_015B: stloc.s 7
  IL_015D: ldloc.2
  IL_015E: ldc.i4.s 15
  IL_0160: ldc.i4.2
  IL_0161: newobj 0x0A0000C7  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::.ctor
  IL_0166: stloc.s 8
  IL_0168: ldloca.s 8
  IL_016A: ldstr 0x70019230  // "    ↳ 被引用："
  IL_016F: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_0174: ldloca.s 8
  IL_0176: ldloc.s 7
  IL_0178: callvirt 0x06001A08  // ReferenceHit::get_SourceFile
  IL_017D: call 0x0A0000CB  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_0182: ldloca.s 8
  IL_0184: ldstr 0x70019246  // " 第 "
  IL_0189: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_018E: ldloca.s 8
  IL_0190: ldloc.s 7
  IL_0192: callvirt 0x06001A0A  // ReferenceHit::get_Line
  IL_0197: call 0x2B000006  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_019C: ldloca.s 8
  IL_019E: ldstr 0x7001924E  // " 行"
  IL_01A3: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_01A8: ldloca.s 8
  IL_01AA: call 0x0A0000CE  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::ToStringAndClear
  IL_01AF: callvirt 0x0A0001FA  // ::Add
  IL_01B4: ldloca.s 6
  IL_01B6: call 0x0A000856  // ::MoveNext
  IL_01BB: brtrue.s IL_0154
  IL_01BD: leave.s IL_01CD
  IL_01BF: ldloca.s 6
  IL_01C1: constrained. 0x1B000280
  IL_01C7: callvirt 0x0A00005F  // System.IDisposable::Dispose
  IL_01CC: endfinally
  IL_01CD: ldloca.s 3
  IL_01CF: call 0x0A000856  // ::MoveNext
  IL_01D4: brtrue IL_00C0
  IL_01D9: leave.s IL_01E9
  IL_01DB: ldloca.s 3
  IL_01DD: constrained. 0x1B000280
  IL_01E3: callvirt 0x0A00005F  // System.IDisposable::Dispose
  IL_01E8: endfinally
  IL_01E9: ldarg.0
  IL_01EA: ldfld 0x04000F2E  // RuinaModStudio.Views.V10PanelWindow::RefResults
  IL_01EF: ldloc.2
  IL_01F0: callvirt 0x0A000186  // Avalonia.Controls.ItemsControl::set_ItemsSource
  IL_01F5: ldarg.0
  IL_01F6: ldfld 0x04000F2D  // RuinaModStudio.Views.V10PanelWindow::RefSummary
  IL_01FB: ldloca.s 9
  IL_01FD: ldc.i4.8
  IL_01FE: ldc.i4.1
  IL_01FF: call 0x0A0000C7  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::.ctor
  IL_0204: ldloca.s 9
  IL_0206: ldstr 0x70010C0B  // "找到 "
  IL_020B: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_0210: ldloca.s 9
  IL_0212: ldloc.1
  IL_0213: callvirt 0x0A000853  // ::get_Count
  IL_0218: call 0x2B000006  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_021D: ldloca.s 9
  IL_021F: ldstr 0x70019254  // " 个条目。"
  IL_0224: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_0229: ldloca.s 9
  IL_022B: call 0x0A0000CE  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::ToStringAndClear
  IL_0230: callvirt 0x0A00010C  // Avalonia.Controls.TextBlock::set_Text
  IL_0235: ret
.eh.fat 2 338 109 447 14 0
.eh.fat 2 187 288 475 14 0
.end

.method 0x06000BD2 RuinaModStudio.Views.V10PanelWindow::WorkspaceStartAsync
.header 0x3013 2 0x11000392
  IL_0000: ldloca.s 0
  IL_0002: call 0x0A0002B6  // ::Create
  IL_0007: stfld 0x04000FA4  // <WorkspaceStartAsync>d__14::<>t__builder
  IL_000C: ldloca.s 0
  IL_000E: ldarg.0
  IL_000F: stfld 0x04000FA5  // <WorkspaceStartAsync>d__14::<>4__this
  IL_0014: ldloca.s 0
  IL_0016: ldc.i4.m1
  IL_0017: stfld 0x04000FA3  // <WorkspaceStartAsync>d__14::<>1__state
  IL_001C: ldloca.s 0
  IL_001E: ldflda 0x04000FA4  // <WorkspaceStartAsync>d__14::<>t__builder
  IL_0023: ldloca.s 0
  IL_0025: call 0x2B0004B2  // ::Start
  IL_002A: ldloca.s 0
  IL_002C: ldflda 0x04000FA4  // <WorkspaceStartAsync>d__14::<>t__builder
  IL_0031: call 0x0A0002B8  // ::get_Task
  IL_0036: ret
.end

.method 0x06000BD3 RuinaModStudio.Views.V10PanelWindow::PickCompare_Click
.header 0x3013 2 0x11000393
  IL_0000: ldloca.s 0
  IL_0002: call 0x0A00010F  // System.Runtime.CompilerServices.AsyncVoidMethodBuilder::Create
  IL_0007: stfld 0x04000F77  // <PickCompare_Click>d__15::<>t__builder
  IL_000C: ldloca.s 0
  IL_000E: ldarg.0
  IL_000F: stfld 0x04000F78  // <PickCompare_Click>d__15::<>4__this
  IL_0014: ldloca.s 0
  IL_0016: ldc.i4.m1
  IL_0017: stfld 0x04000F76  // <PickCompare_Click>d__15::<>1__state
  IL_001C: ldloca.s 0
  IL_001E: ldflda 0x04000F77  // <PickCompare_Click>d__15::<>t__builder
  IL_0023: ldloca.s 0
  IL_0025: call 0x2B0004B3  // System.Runtime.CompilerServices.AsyncVoidMethodBuilder::Start
  IL_002A: ret
.end

.method 0x06000BD4 RuinaModStudio.Views.V10PanelWindow::RunCompare_Click
.header 0x301b 4 0x1100012c
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04000F12  // RuinaModStudio.Views.V10PanelWindow::_project
  IL_0006: brtrue.s IL_0019
  IL_0008: ldarg.0
  IL_0009: ldfld 0x04000F33  // RuinaModStudio.Views.V10PanelWindow::DiffSummary
  IL_000E: ldstr 0x700125FE  // "请先打开项目。"
  IL_0013: callvirt 0x0A00010C  // Avalonia.Controls.TextBlock::set_Text
  IL_0018: ret
  IL_0019: ldarg.0
  IL_001A: ldfld 0x04000F2F  // RuinaModStudio.Views.V10PanelWindow::ComparePath
  IL_001F: callvirt 0x0A000107  // Avalonia.Controls.TextBox::get_Text
  IL_0024: dup
  IL_0025: brtrue.s IL_002B
  IL_0027: pop
  IL_0028: ldnull
  IL_0029: br.s IL_0030
  IL_002B: call 0x0A000108  // System.String::Trim
  IL_0030: dup
  IL_0031: brtrue.s IL_0039
  IL_0033: pop
  IL_0034: ldstr 0x700012C1  // ""
  IL_0039: stloc.0
  IL_003A: ldloc.0
  IL_003B: call 0x0A0000DD  // System.IO.Directory::Exists
  IL_0040: brtrue.s IL_0053
  IL_0042: ldarg.0
  IL_0043: ldfld 0x04000F33  // RuinaModStudio.Views.V10PanelWindow::DiffSummary
  IL_0048: ldstr 0x70019260  // "目录不存在。"
  IL_004D: callvirt 0x0A00010C  // Avalonia.Controls.TextBlock::set_Text
  IL_0052: ret
  IL_0053: nop
  IL_0054: ldarg.0
  IL_0055: ldfld 0x04000F14  // RuinaModStudio.Views.V10PanelWindow::_diffRows
  IL_005A: callvirt 0x0A000857  // ::Clear
  IL_005F: ldarg.0
  IL_0060: ldfld 0x04000F14  // RuinaModStudio.Views.V10PanelWindow::_diffRows
  IL_0065: ldloc.0
  IL_0066: ldarg.0
  IL_0067: ldfld 0x04000F12  // RuinaModStudio.Views.V10PanelWindow::_project
  IL_006C: callvirt 0x06001AFE  // RuinaModStudio.Models.ModProject::get_RootPath
  IL_0071: call 0x060019F7  // RuinaModStudio.Services.V10Features::CompareDirectories
  IL_0076: callvirt 0x0A000858  // ::AddRange
  IL_007B: ldarg.0
  IL_007C: ldfld 0x04000F34  // RuinaModStudio.Views.V10PanelWindow::DiffResults
  IL_0081: ldarg.0
  IL_0082: ldfld 0x04000F14  // RuinaModStudio.Views.V10PanelWindow::_diffRows
  IL_0087: ldsfld 0x04000F42  // <>c::<>9__16_0
  IL_008C: dup
  IL_008D: brtrue.s IL_00A6
  IL_008F: pop
  IL_0090: ldsfld 0x04000F3F  // <>c::<>9
  IL_0095: ldftn 0x06000C03  // <>c::<RunCompare_Click>b__16_0
  IL_009B: newobj 0x0A000859  // ::.ctor
  IL_00A0: dup
  IL_00A1: stsfld 0x04000F42  // <>c::<>9__16_0
  IL_00A6: call 0x2B0004B4  // System.Linq.Enumerable::Select
  IL_00AB: call 0x2B000036  // System.Linq.Enumerable::ToList
  IL_00B0: callvirt 0x0A000186  // Avalonia.Controls.ItemsControl::set_ItemsSource
  IL_00B5: ldarg.0
  IL_00B6: ldfld 0x04000F33  // RuinaModStudio.Views.V10PanelWindow::DiffSummary
  IL_00BB: ldc.i4.8
  IL_00BC: ldc.i4.1
  IL_00BD: newobj 0x0A0000C7  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::.ctor
  IL_00C2: stloc.1
  IL_00C3: ldloca.s 1
  IL_00C5: ldarg.0
  IL_00C6: ldfld 0x04000F14  // RuinaModStudio.Views.V10PanelWindow::_diffRows
  IL_00CB: callvirt 0x0A00085A  // ::get_Count
  IL_00D0: call 0x2B000006  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_00D5: ldloca.s 1
  IL_00D7: ldstr 0x7001926E  // " 个文件有差异。"
  IL_00DC: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_00E1: ldloca.s 1
  IL_00E3: call 0x0A0000CE  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::ToStringAndClear
  IL_00E8: callvirt 0x0A00010C  // Avalonia.Controls.TextBlock::set_Text
  IL_00ED: leave.s IL_010D
  IL_00EF: stloc.2
  IL_00F0: ldarg.0
  IL_00F1: ldfld 0x04000F33  // RuinaModStudio.Views.V10PanelWindow::DiffSummary
  IL_00F6: ldstr 0x70019280  // "对比失败："
  IL_00FB: ldloc.2
  IL_00FC: callvirt 0x0A0000E5  // System.Exception::get_Message
  IL_0101: call 0x0A0000DE  // System.String::Concat
  IL_0106: callvirt 0x0A00010C  // Avalonia.Controls.TextBlock::set_Text
  IL_010B: leave.s IL_010D
  IL_010D: ret
.eh.small 0 84 155 239 30 16777305
.end

.method 0x06000BD5 RuinaModStudio.Views.V10PanelWindow::ExportDiff_Click
.header 0x3013 2 0x11000394
  IL_0000: ldloca.s 0
  IL_0002: call 0x0A00010F  // System.Runtime.CompilerServices.AsyncVoidMethodBuilder::Create
  IL_0007: stfld 0x04000F5F  // <ExportDiff_Click>d__17::<>t__builder
  IL_000C: ldloca.s 0
  IL_000E: ldarg.0
  IL_000F: stfld 0x04000F60  // <ExportDiff_Click>d__17::<>4__this
  IL_0014: ldloca.s 0
  IL_0016: ldc.i4.m1
  IL_0017: stfld 0x04000F5E  // <ExportDiff_Click>d__17::<>1__state
  IL_001C: ldloca.s 0
  IL_001E: ldflda 0x04000F5F  // <ExportDiff_Click>d__17::<>t__builder
  IL_0023: ldloca.s 0
  IL_0025: call 0x2B0004B5  // System.Runtime.CompilerServices.AsyncVoidMethodBuilder::Start
  IL_002A: ret
.end

.method 0x06000BD6 RuinaModStudio.Views.V10PanelWindow::PickArt_Click
.header 0x3013 2 0x11000395
  IL_0000: ldloca.s 0
  IL_0002: call 0x0A00010F  // System.Runtime.CompilerServices.AsyncVoidMethodBuilder::Create
  IL_0007: stfld 0x04000F6F  // <PickArt_Click>d__18::<>t__builder
  IL_000C: ldloca.s 0
  IL_000E: ldarg.0
  IL_000F: stfld 0x04000F70  // <PickArt_Click>d__18::<>4__this
  IL_0014: ldloca.s 0
  IL_0016: ldc.i4.m1
  IL_0017: stfld 0x04000F6E  // <PickArt_Click>d__18::<>1__state
  IL_001C: ldloca.s 0
  IL_001E: ldflda 0x04000F6F  // <PickArt_Click>d__18::<>t__builder
  IL_0023: ldloca.s 0
  IL_0025: call 0x2B0004B6  // System.Runtime.CompilerServices.AsyncVoidMethodBuilder::Start
  IL_002A: ret
.end

.method 0x06000BD7 RuinaModStudio.Views.V10PanelWindow::LoadArt
.header 0x301b 3 0x11000396
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04000F15  // RuinaModStudio.Views.V10PanelWindow::_art
  IL_0006: dup
  IL_0007: brtrue.s IL_000C
  IL_0009: pop
  IL_000A: br.s IL_0011
  IL_000C: call 0x0A00085B  // SkiaSharp.SKNativeObject::Dispose
  IL_0011: ldarg.0
  IL_0012: ldarg.1
  IL_0013: call 0x0A00085C  // SkiaSharp.SKBitmap::Decode
  IL_0018: stfld 0x04000F15  // RuinaModStudio.Views.V10PanelWindow::_art
  IL_001D: ldarg.0
  IL_001E: ldarg.1
  IL_001F: stfld 0x04000F16  // RuinaModStudio.Views.V10PanelWindow::_artPath
  IL_0024: ldarg.0
  IL_0025: ldfld 0x04000F35  // RuinaModStudio.Views.V10PanelWindow::ArtPath
  IL_002A: ldarg.1
  IL_002B: callvirt 0x0A000106  // Avalonia.Controls.TextBox::set_Text
  IL_0030: ldarg.0
  IL_0031: call 0x06000BD8  // RuinaModStudio.Views.V10PanelWindow::ShowArt
  IL_0036: ldarg.0
  IL_0037: ldfld 0x04000F39  // RuinaModStudio.Views.V10PanelWindow::ArtStatus
  IL_003C: ldc.i4.3
  IL_003D: ldc.i4.2
  IL_003E: newobj 0x0A0000C7  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::.ctor
  IL_0043: stloc.0
  IL_0044: ldloca.s 0
  IL_0046: ldarg.0
  IL_0047: ldfld 0x04000F15  // RuinaModStudio.Views.V10PanelWindow::_art
  IL_004C: callvirt 0x0A00058E  // SkiaSharp.SKBitmap::get_Width
  IL_0051: call 0x2B000006  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_0056: ldloca.s 0
  IL_0058: ldstr 0x7000E64B  // " × "
  IL_005D: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_0062: ldloca.s 0
  IL_0064: ldarg.0
  IL_0065: ldfld 0x04000F15  // RuinaModStudio.Views.V10PanelWindow::_art
  IL_006A: callvirt 0x0A00058F  // SkiaSharp.SKBitmap::get_Height
  IL_006F: call 0x2B000006  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_0074: ldloca.s 0
  IL_0076: call 0x0A0000CE  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::ToStringAndClear
  IL_007B: callvirt 0x0A00010C  // Avalonia.Controls.TextBlock::set_Text
  IL_0080: leave.s IL_00A0
  IL_0082: stloc.1
  IL_0083: ldarg.0
  IL_0084: ldfld 0x04000F39  // RuinaModStudio.Views.V10PanelWindow::ArtStatus
  IL_0089: ldstr 0x7001928C  // "加载失败："
  IL_008E: ldloc.1
  IL_008F: callvirt 0x0A0000E5  // System.Exception::get_Message
  IL_0094: call 0x0A0000DE  // System.String::Concat
  IL_0099: callvirt 0x0A00010C  // Avalonia.Controls.TextBlock::set_Text
  IL_009E: leave.s IL_00A0
  IL_00A0: ret
.eh.small 0 0 130 130 30 16777305
.end

.method 0x06000BD8 RuinaModStudio.Views.V10PanelWindow::ShowArt
.header 0x301b 3 0x11000397
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04000F15  // RuinaModStudio.Views.V10PanelWindow::_art
  IL_0006: brtrue.s IL_0015
  IL_0008: ldarg.0
  IL_0009: ldfld 0x04000F37  // RuinaModStudio.Views.V10PanelWindow::ArtPreview
  IL_000E: ldnull
  IL_000F: callvirt 0x0A000316  // Avalonia.Controls.Image::set_Source
  IL_0014: ret
  IL_0015: ldarg.0
  IL_0016: ldfld 0x04000F15  // RuinaModStudio.Views.V10PanelWindow::_art
  IL_001B: call 0x0A00085D  // SkiaSharp.SKImage::FromBitmap
  IL_0020: stloc.0
  IL_0021: ldloc.0
  IL_0022: ldc.i4.4
  IL_0023: ldc.i4.s 100
  IL_0025: callvirt 0x0A00085E  // SkiaSharp.SKImage::Encode
  IL_002A: stloc.1
  IL_002B: ldloc.1
  IL_002C: callvirt 0x0A00085F  // SkiaSharp.SKData::ToArray
  IL_0031: newobj 0x0A000860  // System.IO.MemoryStream::.ctor
  IL_0036: stloc.2
  IL_0037: ldarg.0
  IL_0038: ldfld 0x04000F37  // RuinaModStudio.Views.V10PanelWindow::ArtPreview
  IL_003D: ldloc.2
  IL_003E: newobj 0x0A000413  // Avalonia.Media.Imaging.Bitmap::.ctor
  IL_0043: callvirt 0x0A000316  // Avalonia.Controls.Image::set_Source
  IL_0048: leave.s IL_0068
  IL_004A: ldloc.2
  IL_004B: brfalse.s IL_0053
  IL_004D: ldloc.2
  IL_004E: callvirt 0x0A00005F  // System.IDisposable::Dispose
  IL_0053: endfinally
  IL_0054: ldloc.1
  IL_0055: brfalse.s IL_005D
  IL_0057: ldloc.1
  IL_0058: callvirt 0x0A00005F  // System.IDisposable::Dispose
  IL_005D: endfinally
  IL_005E: ldloc.0
  IL_005F: brfalse.s IL_0067
  IL_0061: ldloc.0
  IL_0062: callvirt 0x0A00005F  // System.IDisposable::Dispose
  IL_0067: endfinally
  IL_0068: ret
.eh.small 2 55 19 74 10 0
.eh.small 2 43 41 84 10 0
.eh.small 2 33 61 94 10 0
.end

.method 0x06000BD9 RuinaModStudio.Views.V10PanelWindow::TransformArt
.header 0x301b 3 0x11000398
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04000F15  // RuinaModStudio.Views.V10PanelWindow::_art
  IL_0006: brtrue.s IL_0019
  IL_0008: ldarg.0
  IL_0009: ldfld 0x04000F39  // RuinaModStudio.Views.V10PanelWindow::ArtStatus
  IL_000E: ldstr 0x70019298  // "请先选择图片。"
  IL_0013: callvirt 0x0A00010C  // Avalonia.Controls.TextBlock::set_Text
  IL_0018: ret
  IL_0019: nop
  IL_001A: ldarg.1
  IL_001B: ldarg.0
  IL_001C: ldfld 0x04000F15  // RuinaModStudio.Views.V10PanelWindow::_art
  IL_0021: callvirt 0x0A000861  // ::Invoke
  IL_0026: stloc.0
  IL_0027: ldarg.0
  IL_0028: ldfld 0x04000F15  // RuinaModStudio.Views.V10PanelWindow::_art
  IL_002D: callvirt 0x0A00085B  // SkiaSharp.SKNativeObject::Dispose
  IL_0032: ldarg.0
  IL_0033: ldloc.0
  IL_0034: stfld 0x04000F15  // RuinaModStudio.Views.V10PanelWindow::_art
  IL_0039: ldarg.0
  IL_003A: call 0x06000BD8  // RuinaModStudio.Views.V10PanelWindow::ShowArt
  IL_003F: ldarg.0
  IL_0040: ldfld 0x04000F39  // RuinaModStudio.Views.V10PanelWindow::ArtStatus
  IL_0045: ldc.i4.s 9
  IL_0047: ldc.i4.2
  IL_0048: newobj 0x0A0000C7  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::.ctor
  IL_004D: stloc.1
  IL_004E: ldloca.s 1
  IL_0050: ldstr 0x700192A8  // "已处理 · "
  IL_0055: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_005A: ldloca.s 1
  IL_005C: ldarg.0
  IL_005D: ldfld 0x04000F15  // RuinaModStudio.Views.V10PanelWindow::_art
  IL_0062: callvirt 0x0A00058E  // SkiaSharp.SKBitmap::get_Width
  IL_0067: call 0x2B000006  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_006C: ldloca.s 1
  IL_006E: ldstr 0x7000E64B  // " × "
  IL_0073: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_0078: ldloca.s 1
  IL_007A: ldarg.0
  IL_007B: ldfld 0x04000F15  // RuinaModStudio.Views.V10PanelWindow::_art
  IL_0080: callvirt 0x0A00058F  // SkiaSharp.SKBitmap::get_Height
  IL_0085: call 0x2B000006  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_008A: ldloca.s 1
  IL_008C: call 0x0A0000CE  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::ToStringAndClear
  IL_0091: callvirt 0x0A00010C  // Avalonia.Controls.TextBlock::set_Text
  IL_0096: leave.s IL_00B6
  IL_0098: stloc.2
  IL_0099: ldarg.0
  IL_009A: ldfld 0x04000F39  // RuinaModStudio.Views.V10PanelWindow::ArtStatus
  IL_009F: ldstr 0x700192B6  // "处理失败："
  IL_00A4: ldloc.2
  IL_00A5: callvirt 0x0A0000E5  // System.Exception::get_Message
  IL_00AA: call 0x0A0000DE  // System.String::Concat
  IL_00AF: callvirt 0x0A00010C  // Avalonia.Controls.TextBlock::set_Text
  IL_00B4: leave.s IL_00B6
  IL_00B6: ret
.eh.small 0 26 126 152 30 16777305
.end

.method 0x06000BDA RuinaModStudio.Views.V10PanelWindow::RotateLeft_Click
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldsfld 0x04000F43  // <>c::<>9__22_0
  IL_0006: dup
  IL_0007: brtrue.s IL_0020
  IL_0009: pop
  IL_000A: ldsfld 0x04000F3F  // <>c::<>9
  IL_000F: ldftn 0x06000C04  // <>c::<RotateLeft_Click>b__22_0
  IL_0015: newobj 0x0A000862  // ::.ctor
  IL_001A: dup
  IL_001B: stsfld 0x04000F43  // <>c::<>9__22_0
  IL_0020: call 0x06000BD9  // RuinaModStudio.Views.V10PanelWindow::TransformArt
  IL_0025: ret
.end

.method 0x06000BDB RuinaModStudio.Views.V10PanelWindow::RotateRight_Click
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldsfld 0x04000F44  // <>c::<>9__23_0
  IL_0006: dup
  IL_0007: brtrue.s IL_0020
  IL_0009: pop
  IL_000A: ldsfld 0x04000F3F  // <>c::<>9
  IL_000F: ldftn 0x06000C05  // <>c::<RotateRight_Click>b__23_0
  IL_0015: newobj 0x0A000862  // ::.ctor
  IL_001A: dup
  IL_001B: stsfld 0x04000F44  // <>c::<>9__23_0
  IL_0020: call 0x06000BD9  // RuinaModStudio.Views.V10PanelWindow::TransformArt
  IL_0025: ret
.end

.method 0x06000BDC RuinaModStudio.Views.V10PanelWindow::FlipH_Click
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldsfld 0x04000F45  // <>c::<>9__24_0
  IL_0006: dup
  IL_0007: brtrue.s IL_0020
  IL_0009: pop
  IL_000A: ldsfld 0x04000F3F  // <>c::<>9
  IL_000F: ldftn 0x06000C06  // <>c::<FlipH_Click>b__24_0
  IL_0015: newobj 0x0A000862  // ::.ctor
  IL_001A: dup
  IL_001B: stsfld 0x04000F45  // <>c::<>9__24_0
  IL_0020: call 0x06000BD9  // RuinaModStudio.Views.V10PanelWindow::TransformArt
  IL_0025: ret
.end

.method 0x06000BDD RuinaModStudio.Views.V10PanelWindow::Rotate
.header 0x301b 5 0x11000399
  IL_0000: ldarg.1
  IL_0001: ldc.r4 0x1.921fb60000000p+1
  IL_0006: mul
  IL_0007: ldc.r4 0x1.6800000000000p+7
  IL_000C: div
  IL_000D: dup
  IL_000E: conv.r8
  IL_000F: call 0x0A000863  // System.Math::Cos
  IL_0014: conv.r4
  IL_0015: stloc.0
  IL_0016: conv.r8
  IL_0017: call 0x0A000864  // System.Math::Sin
  IL_001C: conv.r4
  IL_001D: stloc.1
  IL_001E: ldarg.0
  IL_001F: callvirt 0x0A00058E  // SkiaSharp.SKBitmap::get_Width
  IL_0024: stloc.2
  IL_0025: ldarg.0
  IL_0026: callvirt 0x0A00058F  // SkiaSharp.SKBitmap::get_Height
  IL_002B: stloc.3
  IL_002C: ldloc.2
  IL_002D: conv.r4
  IL_002E: ldloc.0
  IL_002F: mul
  IL_0030: call 0x0A000865  // System.Math::Abs
  IL_0035: ldloc.3
  IL_0036: conv.r4
  IL_0037: ldloc.1
  IL_0038: mul
  IL_0039: call 0x0A000865  // System.Math::Abs
  IL_003E: add
  IL_003F: conv.r8
  IL_0040: call 0x0A0005EF  // System.Math::Round
  IL_0045: conv.i4
  IL_0046: stloc.s 4
  IL_0048: ldloc.2
  IL_0049: conv.r4
  IL_004A: ldloc.1
  IL_004B: mul
  IL_004C: call 0x0A000865  // System.Math::Abs
  IL_0051: ldloc.3
  IL_0052: conv.r4
  IL_0053: ldloc.0
  IL_0054: mul
  IL_0055: call 0x0A000865  // System.Math::Abs
  IL_005A: add
  IL_005B: conv.r8
  IL_005C: call 0x0A0005EF  // System.Math::Round
  IL_0061: conv.i4
  IL_0062: stloc.s 5
  IL_0064: ldloc.s 4
  IL_0066: ldloc.s 5
  IL_0068: ldarg.0
  IL_0069: callvirt 0x0A000866  // SkiaSharp.SKBitmap::get_ColorType
  IL_006E: ldarg.0
  IL_006F: callvirt 0x0A000867  // SkiaSharp.SKBitmap::get_AlphaType
  IL_0074: newobj 0x0A000868  // SkiaSharp.SKBitmap::.ctor
  IL_0079: stloc.s 6
  IL_007B: ldloc.s 6
  IL_007D: newobj 0x0A000869  // SkiaSharp.SKCanvas::.ctor
  IL_0082: stloc.s 7
  IL_0084: ldloc.s 7
  IL_0086: ldsfld 0x0A00086A  // SkiaSharp.SKColors::Transparent
  IL_008B: callvirt 0x0A00086B  // SkiaSharp.SKCanvas::Clear
  IL_0090: ldloc.s 7
  IL_0092: ldloc.s 4
  IL_0094: conv.r4
  IL_0095: ldc.r4 0x1.0000000000000p+1
  IL_009A: div
  IL_009B: ldloc.s 5
  IL_009D: conv.r4
  IL_009E: ldc.r4 0x1.0000000000000p+1
  IL_00A3: div
  IL_00A4: callvirt 0x0A00086C  // SkiaSharp.SKCanvas::Translate
  IL_00A9: ldloc.s 7
  IL_00AB: ldarg.1
  IL_00AC: callvirt 0x0A00086D  // SkiaSharp.SKCanvas::RotateDegrees
  IL_00B1: ldloc.s 7
  IL_00B3: ldloc.2
  IL_00B4: neg
  IL_00B5: conv.r4
  IL_00B6: ldc.r4 0x1.0000000000000p+1
  IL_00BB: div
  IL_00BC: ldloc.3
  IL_00BD: neg
  IL_00BE: conv.r4
  IL_00BF: ldc.r4 0x1.0000000000000p+1
  IL_00C4: div
  IL_00C5: callvirt 0x0A00086C  // SkiaSharp.SKCanvas::Translate
  IL_00CA: ldloc.s 7
  IL_00CC: ldarg.0
  IL_00CD: ldc.r4 0x0.0p+0
  IL_00D2: ldc.r4 0x0.0p+0
  IL_00D7: ldnull
  IL_00D8: callvirt 0x0A00086E  // SkiaSharp.SKCanvas::DrawBitmap
  IL_00DD: ldloc.s 6
  IL_00DF: stloc.s 8
  IL_00E1: leave.s IL_00EF
  IL_00E3: ldloc.s 7
  IL_00E5: brfalse.s IL_00EE
  IL_00E7: ldloc.s 7
  IL_00E9: callvirt 0x0A00005F  // System.IDisposable::Dispose
  IL_00EE: endfinally
  IL_00EF: ldloc.s 8
  IL_00F1: ret
.eh.small 2 132 95 227 12 0
.end

.method 0x06000BDE RuinaModStudio.Views.V10PanelWindow::Flip
.header 0x301b 5 0x1100039a
  IL_0000: ldarg.0
  IL_0001: callvirt 0x0A00058E  // SkiaSharp.SKBitmap::get_Width
  IL_0006: ldarg.0
  IL_0007: callvirt 0x0A00058F  // SkiaSharp.SKBitmap::get_Height
  IL_000C: ldarg.0
  IL_000D: callvirt 0x0A000866  // SkiaSharp.SKBitmap::get_ColorType
  IL_0012: ldarg.0
  IL_0013: callvirt 0x0A000867  // SkiaSharp.SKBitmap::get_AlphaType
  IL_0018: newobj 0x0A000868  // SkiaSharp.SKBitmap::.ctor
  IL_001D: stloc.0
  IL_001E: ldloc.0
  IL_001F: newobj 0x0A000869  // SkiaSharp.SKCanvas::.ctor
  IL_0024: stloc.1
  IL_0025: ldloc.1
  IL_0026: ldsfld 0x0A00086A  // SkiaSharp.SKColors::Transparent
  IL_002B: callvirt 0x0A00086B  // SkiaSharp.SKCanvas::Clear
  IL_0030: ldloc.1
  IL_0031: callvirt 0x0A00086F  // SkiaSharp.SKCanvas::Save
  IL_0036: pop
  IL_0037: ldarg.1
  IL_0038: brfalse.s IL_005E
  IL_003A: ldloc.1
  IL_003B: ldarg.0
  IL_003C: callvirt 0x0A00058E  // SkiaSharp.SKBitmap::get_Width
  IL_0041: conv.r4
  IL_0042: ldc.r4 0x0.0p+0
  IL_0047: callvirt 0x0A00086C  // SkiaSharp.SKCanvas::Translate
  IL_004C: ldloc.1
  IL_004D: ldc.r4 -0x1.0000000000000p+0
  IL_0052: ldc.r4 0x1.0000000000000p+0
  IL_0057: callvirt 0x0A000870  // SkiaSharp.SKCanvas::Scale
  IL_005C: br.s IL_0080
  IL_005E: ldloc.1
  IL_005F: ldc.r4 0x0.0p+0
  IL_0064: ldarg.0
  IL_0065: callvirt 0x0A00058F  // SkiaSharp.SKBitmap::get_Height
  IL_006A: conv.r4
  IL_006B: callvirt 0x0A00086C  // SkiaSharp.SKCanvas::Translate
  IL_0070: ldloc.1
  IL_0071: ldc.r4 0x1.0000000000000p+0
  IL_0076: ldc.r4 -0x1.0000000000000p+0
  IL_007B: callvirt 0x0A000870  // SkiaSharp.SKCanvas::Scale
  IL_0080: ldloc.1
  IL_0081: ldarg.0
  IL_0082: ldc.r4 0x0.0p+0
  IL_0087: ldc.r4 0x0.0p+0
  IL_008C: ldnull
  IL_008D: callvirt 0x0A00086E  // SkiaSharp.SKCanvas::DrawBitmap
  IL_0092: ldloc.1
  IL_0093: callvirt 0x0A000871  // SkiaSharp.SKCanvas::Restore
  IL_0098: ldloc.0
  IL_0099: stloc.2
  IL_009A: leave.s IL_00A6
  IL_009C: ldloc.1
  IL_009D: brfalse.s IL_00A5
  IL_009F: ldloc.1
  IL_00A0: callvirt 0x0A00005F  // System.IDisposable::Dispose
  IL_00A5: endfinally
  IL_00A6: ldloc.2
  IL_00A7: ret
.eh.small 2 37 119 156 10 0
.end

.method 0x06000BDF RuinaModStudio.Views.V10PanelWindow::AddTitle_Click
.header 0x3013 2 0x1100039b
  IL_0000: ldloca.s 0
  IL_0002: call 0x0A00010F  // System.Runtime.CompilerServices.AsyncVoidMethodBuilder::Create
  IL_0007: stfld 0x04000F56  // <AddTitle_Click>d__27::<>t__builder
  IL_000C: ldloca.s 0
  IL_000E: ldarg.0
  IL_000F: stfld 0x04000F57  // <AddTitle_Click>d__27::<>4__this
  IL_0014: ldloca.s 0
  IL_0016: ldc.i4.m1
  IL_0017: stfld 0x04000F55  // <AddTitle_Click>d__27::<>1__state
  IL_001C: ldloca.s 0
  IL_001E: ldflda 0x04000F56  // <AddTitle_Click>d__27::<>t__builder
  IL_0023: ldloca.s 0
  IL_0025: call 0x2B0004B7  // System.Runtime.CompilerServices.AsyncVoidMethodBuilder::Start
  IL_002A: ret
.end

.method 0x06000BE0 RuinaModStudio.Views.V10PanelWindow::ApplyFrame_Click
.header 0x3013 3 0x1100039c
  IL_0000: newobj 0x06000C0D  // <>c__DisplayClass28_0::.ctor
  IL_0005: stloc.0
  IL_0006: ldarg.0
  IL_0007: ldfld 0x04000F15  // RuinaModStudio.Views.V10PanelWindow::_art
  IL_000C: brtrue.s IL_001F
  IL_000E: ldarg.0
  IL_000F: ldfld 0x04000F39  // RuinaModStudio.Views.V10PanelWindow::ArtStatus
  IL_0014: ldstr 0x70019298  // "请先选择图片。"
  IL_0019: callvirt 0x0A00010C  // Avalonia.Controls.TextBlock::set_Text
  IL_001E: ret
  IL_001F: ldloc.0
  IL_0020: ldarg.0
  IL_0021: ldfld 0x04000F38  // RuinaModStudio.Views.V10PanelWindow::FrameLength
  IL_0026: callvirt 0x0A000107  // Avalonia.Controls.TextBox::get_Text
  IL_002B: ldloca.s 1
  IL_002D: call 0x0A0000D2  // System.Int32::TryParse
  IL_0032: brtrue.s IL_0038
  IL_0034: ldc.i4.s 36
  IL_0036: br.s IL_0039
  IL_0038: ldloc.1
  IL_0039: stfld 0x04000F4A  // <>c__DisplayClass28_0::length
  IL_003E: ldarg.0
  IL_003F: ldloc.0
  IL_0040: ldftn 0x06000C0E  // <>c__DisplayClass28_0::<ApplyFrame_Click>b__0
  IL_0046: newobj 0x0A000862  // ::.ctor
  IL_004B: call 0x06000BD9  // RuinaModStudio.Views.V10PanelWindow::TransformArt
  IL_0050: ret
.end

.method 0x06000BE1 RuinaModStudio.Views.V10PanelWindow::DrawFrame
.header 0x301b 6 0x1100039d
  IL_0000: ldarg.1
  IL_0001: ldc.i4.0
  IL_0002: ldarg.0
  IL_0003: callvirt 0x0A00058E  // SkiaSharp.SKBitmap::get_Width
  IL_0008: ldarg.0
  IL_0009: callvirt 0x0A00058F  // SkiaSharp.SKBitmap::get_Height
  IL_000E: call 0x0A000357  // System.Math::Min
  IL_0013: ldc.i4.2
  IL_0014: div
  IL_0015: call 0x0A00018E  // System.Math::Clamp
  IL_001A: starg.s 1
  IL_001C: ldarg.1
  IL_001D: brtrue.s IL_0026
  IL_001F: ldarg.0
  IL_0020: callvirt 0x0A000872  // SkiaSharp.SKBitmap::Copy
  IL_0025: ret
  IL_0026: ldarg.0
  IL_0027: callvirt 0x0A00058E  // SkiaSharp.SKBitmap::get_Width
  IL_002C: ldarg.0
  IL_002D: callvirt 0x0A00058F  // SkiaSharp.SKBitmap::get_Height
  IL_0032: ldarg.0
  IL_0033: callvirt 0x0A000866  // SkiaSharp.SKBitmap::get_ColorType
  IL_0038: ldarg.0
  IL_0039: callvirt 0x0A000867  // SkiaSharp.SKBitmap::get_AlphaType
  IL_003E: newobj 0x0A000868  // SkiaSharp.SKBitmap::.ctor
  IL_0043: stloc.0
  IL_0044: ldloc.0
  IL_0045: newobj 0x0A000869  // SkiaSharp.SKCanvas::.ctor
  IL_004A: stloc.1
  IL_004B: ldloc.1
  IL_004C: ldsfld 0x0A00086A  // SkiaSharp.SKColors::Transparent
  IL_0051: callvirt 0x0A00086B  // SkiaSharp.SKCanvas::Clear
  IL_0056: ldloc.1
  IL_0057: ldarg.0
  IL_0058: ldc.r4 0x0.0p+0
  IL_005D: ldc.r4 0x0.0p+0
  IL_0062: ldnull
  IL_0063: callvirt 0x0A00086E  // SkiaSharp.SKCanvas::DrawBitmap
  IL_0068: newobj 0x0A000873  // SkiaSharp.SKPaint::.ctor
  IL_006D: dup
  IL_006E: ldc.i4.0
  IL_006F: callvirt 0x0A000874  // SkiaSharp.SKPaint::set_Style
  IL_0074: dup
  IL_0075: ldsfld 0x0A000875  // SkiaSharp.SKColors::Black
  IL_007A: callvirt 0x0A000876  // SkiaSharp.SKPaint::set_Color
  IL_007F: dup
  IL_0080: ldc.i4.0
  IL_0081: callvirt 0x0A000877  // SkiaSharp.SKPaint::set_IsAntialias
  IL_0086: stloc.2
  IL_0087: ldloc.1
  IL_0088: ldc.r4 0x0.0p+0
  IL_008D: ldc.r4 0x0.0p+0
  IL_0092: ldarg.0
  IL_0093: callvirt 0x0A00058E  // SkiaSharp.SKBitmap::get_Width
  IL_0098: conv.r4
  IL_0099: ldarg.1
  IL_009A: conv.r4
  IL_009B: newobj 0x0A000878  // SkiaSharp.SKRect::.ctor
  IL_00A0: ldloc.2
  IL_00A1: callvirt 0x0A000879  // SkiaSharp.SKCanvas::DrawRect
  IL_00A6: ldloc.1
  IL_00A7: ldc.r4 0x0.0p+0
  IL_00AC: ldarg.0
  IL_00AD: callvirt 0x0A00058F  // SkiaSharp.SKBitmap::get_Height
  IL_00B2: ldarg.1
  IL_00B3: sub
  IL_00B4: conv.r4
  IL_00B5: ldarg.0
  IL_00B6: callvirt 0x0A00058E  // SkiaSharp.SKBitmap::get_Width
  IL_00BB: conv.r4
  IL_00BC: ldarg.0
  IL_00BD: callvirt 0x0A00058F  // SkiaSharp.SKBitmap::get_Height
  IL_00C2: conv.r4
  IL_00C3: newobj 0x0A000878  // SkiaSharp.SKRect::.ctor
  IL_00C8: ldloc.2
  IL_00C9: callvirt 0x0A000879  // SkiaSharp.SKCanvas::DrawRect
  IL_00CE: ldloc.1
  IL_00CF: ldc.r4 0x0.0p+0
  IL_00D4: ldarg.1
  IL_00D5: conv.r4
  IL_00D6: ldarg.1
  IL_00D7: conv.r4
  IL_00D8: ldarg.0
  IL_00D9: callvirt 0x0A00058F  // SkiaSharp.SKBitmap::get_Height
  IL_00DE: ldarg.1
  IL_00DF: sub
  IL_00E0: conv.r4
  IL_00E1: newobj 0x0A000878  // SkiaSharp.SKRect::.ctor
  IL_00E6: ldloc.2
  IL_00E7: callvirt 0x0A000879  // SkiaSharp.SKCanvas::DrawRect
  IL_00EC: ldloc.1
  IL_00ED: ldarg.0
  IL_00EE: callvirt 0x0A00058E  // SkiaSharp.SKBitmap::get_Width
  IL_00F3: ldarg.1
  IL_00F4: sub
  IL_00F5: conv.r4
  IL_00F6: ldarg.1
  IL_00F7: conv.r4
  IL_00F8: ldarg.0
  IL_00F9: callvirt 0x0A00058E  // SkiaSharp.SKBitmap::get_Width
  IL_00FE: conv.r4
  IL_00FF: ldarg.0
  IL_0100: callvirt 0x0A00058F  // SkiaSharp.SKBitmap::get_Height
  IL_0105: ldarg.1
  IL_0106: sub
  IL_0107: conv.r4
  IL_0108: newobj 0x0A000878  // SkiaSharp.SKRect::.ctor
  IL_010D: ldloc.2
  IL_010E: callvirt 0x0A000879  // SkiaSharp.SKCanvas::DrawRect
  IL_0113: ldloc.0
  IL_0114: stloc.3
  IL_0115: leave.s IL_012B
  IL_0117: ldloc.2
  IL_0118: brfalse.s IL_0120
  IL_011A: ldloc.2
  IL_011B: callvirt 0x0A00005F  // System.IDisposable::Dispose
  IL_0120: endfinally
  IL_0121: ldloc.1
  IL_0122: brfalse.s IL_012A
  IL_0124: ldloc.1
  IL_0125: callvirt 0x0A00005F  // System.IDisposable::Dispose
  IL_012A: endfinally
  IL_012B: ldloc.3
  IL_012C: ret
.eh.small 2 135 144 279 10 0
.eh.small 2 75 214 289 10 0
.end

.method 0x06000BE2 RuinaModStudio.Views.V10PanelWindow::DrawText
.header 0x301b 6 0x1100039e
  IL_0000: ldarg.0
  IL_0001: callvirt 0x0A00058E  // SkiaSharp.SKBitmap::get_Width
  IL_0006: ldarg.0
  IL_0007: callvirt 0x0A00058F  // SkiaSharp.SKBitmap::get_Height
  IL_000C: ldarg.0
  IL_000D: callvirt 0x0A000866  // SkiaSharp.SKBitmap::get_ColorType
  IL_0012: ldarg.0
  IL_0013: callvirt 0x0A000867  // SkiaSharp.SKBitmap::get_AlphaType
  IL_0018: newobj 0x0A000868  // SkiaSharp.SKBitmap::.ctor
  IL_001D: stloc.0
  IL_001E: ldloc.0
  IL_001F: newobj 0x0A000869  // SkiaSharp.SKCanvas::.ctor
  IL_0024: stloc.1
  IL_0025: ldloc.1
  IL_0026: ldarg.0
  IL_0027: ldc.r4 0x0.0p+0
  IL_002C: ldc.r4 0x0.0p+0
  IL_0031: ldnull
  IL_0032: callvirt 0x0A00086E  // SkiaSharp.SKCanvas::DrawBitmap
  IL_0037: ldc.r4 0x1.0000000000000p+4
  IL_003C: ldarg.0
  IL_003D: callvirt 0x0A00058F  // SkiaSharp.SKBitmap::get_Height
  IL_0042: conv.r4
  IL_0043: ldc.r4 0x1.1eb8520000000p-4
  IL_0048: mul
  IL_0049: call 0x0A00087A  // System.Math::Max
  IL_004E: stloc.2
  IL_004F: newobj 0x0A00087B  // SkiaSharp.SKFont::.ctor
  IL_0054: dup
  IL_0055: ldloc.2
  IL_0056: callvirt 0x0A00087C  // SkiaSharp.SKFont::set_Size
  IL_005B: stloc.3
  IL_005C: newobj 0x0A000873  // SkiaSharp.SKPaint::.ctor
  IL_0061: dup
  IL_0062: ldsfld 0x0A00087D  // SkiaSharp.SKColors::White
  IL_0067: callvirt 0x0A000876  // SkiaSharp.SKPaint::set_Color
  IL_006C: dup
  IL_006D: ldc.i4.1
  IL_006E: callvirt 0x0A000877  // SkiaSharp.SKPaint::set_IsAntialias
  IL_0073: stloc.s 4
  IL_0075: newobj 0x0A000873  // SkiaSharp.SKPaint::.ctor
  IL_007A: dup
  IL_007B: ldsfld 0x0A000875  // SkiaSharp.SKColors::Black
  IL_0080: callvirt 0x0A000876  // SkiaSharp.SKPaint::set_Color
  IL_0085: dup
  IL_0086: ldc.i4.1
  IL_0087: callvirt 0x0A000877  // SkiaSharp.SKPaint::set_IsAntialias
  IL_008C: stloc.s 5
  IL_008E: ldc.r4 0x1.8000000000000p+3
  IL_0093: stloc.s 6
  IL_0095: ldloc.2
  IL_0096: ldc.r4 0x1.0000000000000p+3
  IL_009B: add
  IL_009C: stloc.s 7
  IL_009E: ldloc.1
  IL_009F: ldarg.1
  IL_00A0: ldloc.s 6
  IL_00A2: ldc.r4 0x1.0000000000000p+1
  IL_00A7: add
  IL_00A8: ldloc.s 7
  IL_00AA: ldc.r4 0x1.0000000000000p+1
  IL_00AF: add
  IL_00B0: ldloc.3
  IL_00B1: ldloc.s 5
  IL_00B3: callvirt 0x0A00087E  // SkiaSharp.SKCanvas::DrawText
  IL_00B8: ldloc.1
  IL_00B9: ldarg.1
  IL_00BA: ldloc.s 6
  IL_00BC: ldloc.s 7
  IL_00BE: ldloc.3
  IL_00BF: ldloc.s 4
  IL_00C1: callvirt 0x0A00087E  // SkiaSharp.SKCanvas::DrawText
  IL_00C6: ldloc.0
  IL_00C7: stloc.s 8
  IL_00C9: leave.s IL_00F7
  IL_00CB: ldloc.s 5
  IL_00CD: brfalse.s IL_00D6
  IL_00CF: ldloc.s 5
  IL_00D1: callvirt 0x0A00005F  // System.IDisposable::Dispose
  IL_00D6: endfinally
  IL_00D7: ldloc.s 4
  IL_00D9: brfalse.s IL_00E2
  IL_00DB: ldloc.s 4
  IL_00DD: callvirt 0x0A00005F  // System.IDisposable::Dispose
  IL_00E2: endfinally
  IL_00E3: ldloc.3
  IL_00E4: brfalse.s IL_00EC
  IL_00E6: ldloc.3
  IL_00E7: callvirt 0x0A00005F  // System.IDisposable::Dispose
  IL_00EC: endfinally
  IL_00ED: ldloc.1
  IL_00EE: brfalse.s IL_00F6
  IL_00F0: ldloc.1
  IL_00F1: callvirt 0x0A00005F  // System.IDisposable::Dispose
  IL_00F6: endfinally
  IL_00F7: ldloc.s 8
  IL_00F9: ret
.eh.small 2 142 61 203 12 0
.eh.small 2 117 98 215 12 0
.eh.small 2 92 135 227 10 0
.eh.small 2 37 200 237 10 0
.end

.method 0x06000BE3 RuinaModStudio.Views.V10PanelWindow::AddBorder_Click
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldsfld 0x04000F46  // <>c::<>9__31_0
  IL_0006: dup
  IL_0007: brtrue.s IL_0020
  IL_0009: pop
  IL_000A: ldsfld 0x04000F3F  // <>c::<>9
  IL_000F: ldftn 0x06000C07  // <>c::<AddBorder_Click>b__31_0
  IL_0015: newobj 0x0A000862  // ::.ctor
  IL_001A: dup
  IL_001B: stsfld 0x04000F46  // <>c::<>9__31_0
  IL_0020: call 0x06000BD9  // RuinaModStudio.Views.V10PanelWindow::TransformArt
  IL_0025: ret
.end

.method 0x06000BE4 RuinaModStudio.Views.V10PanelWindow::DrawBorder
.header 0x301b 6 0x1100039f
  IL_0000: ldarg.0
  IL_0001: callvirt 0x0A00058E  // SkiaSharp.SKBitmap::get_Width
  IL_0006: ldarg.0
  IL_0007: callvirt 0x0A00058F  // SkiaSharp.SKBitmap::get_Height
  IL_000C: ldarg.0
  IL_000D: callvirt 0x0A000866  // SkiaSharp.SKBitmap::get_ColorType
  IL_0012: ldarg.0
  IL_0013: callvirt 0x0A000867  // SkiaSharp.SKBitmap::get_AlphaType
  IL_0018: newobj 0x0A000868  // SkiaSharp.SKBitmap::.ctor
  IL_001D: stloc.0
  IL_001E: ldloc.0
  IL_001F: newobj 0x0A000869  // SkiaSharp.SKCanvas::.ctor
  IL_0024: stloc.1
  IL_0025: ldloc.1
  IL_0026: ldarg.0
  IL_0027: ldc.r4 0x0.0p+0
  IL_002C: ldc.r4 0x0.0p+0
  IL_0031: ldnull
  IL_0032: callvirt 0x0A00086E  // SkiaSharp.SKCanvas::DrawBitmap
  IL_0037: newobj 0x0A000873  // SkiaSharp.SKPaint::.ctor
  IL_003C: dup
  IL_003D: ldc.i4.1
  IL_003E: callvirt 0x0A000874  // SkiaSharp.SKPaint::set_Style
  IL_0043: dup
  IL_0044: ldarg.1
  IL_0045: callvirt 0x0A000876  // SkiaSharp.SKPaint::set_Color
  IL_004A: dup
  IL_004B: ldarg.2
  IL_004C: conv.r4
  IL_004D: callvirt 0x0A00087F  // SkiaSharp.SKPaint::set_StrokeWidth
  IL_0052: dup
  IL_0053: ldc.i4.1
  IL_0054: callvirt 0x0A000877  // SkiaSharp.SKPaint::set_IsAntialias
  IL_0059: stloc.2
  IL_005A: ldarg.2
  IL_005B: conv.r4
  IL_005C: ldc.r4 0x1.0000000000000p+1
  IL_0061: div
  IL_0062: stloc.3
  IL_0063: ldloc.1
  IL_0064: ldloc.3
  IL_0065: ldloc.3
  IL_0066: ldarg.0
  IL_0067: callvirt 0x0A00058E  // SkiaSharp.SKBitmap::get_Width
  IL_006C: conv.r4
  IL_006D: ldloc.3
  IL_006E: sub
  IL_006F: ldarg.0
  IL_0070: callvirt 0x0A00058F  // SkiaSharp.SKBitmap::get_Height
  IL_0075: conv.r4
  IL_0076: ldloc.3
  IL_0077: sub
  IL_0078: newobj 0x0A000878  // SkiaSharp.SKRect::.ctor
  IL_007D: ldloc.2
  IL_007E: callvirt 0x0A000879  // SkiaSharp.SKCanvas::DrawRect
  IL_0083: ldloc.0
  IL_0084: stloc.s 4
  IL_0086: leave.s IL_009C
  IL_0088: ldloc.2
  IL_0089: brfalse.s IL_0091
  IL_008B: ldloc.2
  IL_008C: callvirt 0x0A00005F  // System.IDisposable::Dispose
  IL_0091: endfinally
  IL_0092: ldloc.1
  IL_0093: brfalse.s IL_009B
  IL_0095: ldloc.1
  IL_0096: callvirt 0x0A00005F  // System.IDisposable::Dispose
  IL_009B: endfinally
  IL_009C: ldloc.s 4
  IL_009E: ret
.eh.small 2 90 46 136 10 0
.eh.small 2 37 109 146 10 0
.end

.method 0x06000BE5 RuinaModStudio.Views.V10PanelWindow::SaveArt_Click
.header 0x3013 2 0x110003a0
  IL_0000: ldloca.s 0
  IL_0002: call 0x0A00010F  // System.Runtime.CompilerServices.AsyncVoidMethodBuilder::Create
  IL_0007: stfld 0x04000F8C  // <SaveArt_Click>d__33::<>t__builder
  IL_000C: ldloca.s 0
  IL_000E: ldarg.0
  IL_000F: stfld 0x04000F8D  // <SaveArt_Click>d__33::<>4__this
  IL_0014: ldloca.s 0
  IL_0016: ldc.i4.m1
  IL_0017: stfld 0x04000F8B  // <SaveArt_Click>d__33::<>1__state
  IL_001C: ldloca.s 0
  IL_001E: ldflda 0x04000F8C  // <SaveArt_Click>d__33::<>t__builder
  IL_0023: ldloca.s 0
  IL_0025: call 0x2B0004B8  // System.Runtime.CompilerServices.AsyncVoidMethodBuilder::Start
  IL_002A: ret
.end

.method 0x06000BE6 RuinaModStudio.Views.V10PanelWindow::ShowMessage
.header 0x3013 2 0x110003a1
  IL_0000: ldloca.s 0
  IL_0002: call 0x0A000268  // System.Runtime.CompilerServices.AsyncTaskMethodBuilder::Create
  IL_0007: stfld 0x04000F9E  // <ShowMessage>d__34::<>t__builder
  IL_000C: ldloca.s 0
  IL_000E: ldarg.0
  IL_000F: stfld 0x04000FA1  // <ShowMessage>d__34::<>4__this
  IL_0014: ldloca.s 0
  IL_0016: ldarg.1
  IL_0017: stfld 0x04000F9F  // <ShowMessage>d__34::title
  IL_001C: ldloca.s 0
  IL_001E: ldarg.2
  IL_001F: stfld 0x04000FA0  // <ShowMessage>d__34::message
  IL_0024: ldloca.s 0
  IL_0026: ldc.i4.m1
  IL_0027: stfld 0x04000F9D  // <ShowMessage>d__34::<>1__state
  IL_002C: ldloca.s 0
  IL_002E: ldflda 0x04000F9E  // <ShowMessage>d__34::<>t__builder
  IL_0033: ldloca.s 0
  IL_0035: call 0x2B0004B9  // System.Runtime.CompilerServices.AsyncTaskMethodBuilder::Start
  IL_003A: ldloca.s 0
  IL_003C: ldflda 0x04000F9E  // <ShowMessage>d__34::<>t__builder
  IL_0041: call 0x0A00026A  // System.Runtime.CompilerServices.AsyncTaskMethodBuilder::get_Task
  IL_0046: ret
.end

.method 0x06000BE7 RuinaModStudio.Views.V10PanelWindow::get_CanChangeId
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04000F18  // RuinaModStudio.Views.V10PanelWindow::_enabled
  IL_0006: ldstr 0x700037D6  // "links"
  IL_000B: callvirt 0x0A00082D  // ::Invoke
  IL_0010: brfalse.s IL_0023
  IL_0012: ldarg.0
  IL_0013: ldfld 0x04000F18  // RuinaModStudio.Views.V10PanelWindow::_enabled
  IL_0018: ldstr 0x70017002  // "changeId"
  IL_001D: callvirt 0x0A00082D  // ::Invoke
  IL_0022: ret
  IL_0023: ldc.i4.0
  IL_0024: ret
.end

.method 0x06000BE8 RuinaModStudio.Views.V10PanelWindow::get_SheetCommitted
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04000F1B  // RuinaModStudio.Views.V10PanelWindow::<SheetCommitted>k__BackingField
  IL_0006: ret
.end

.method 0x06000BE9 RuinaModStudio.Views.V10PanelWindow::set_SheetCommitted
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x04000F1B  // RuinaModStudio.Views.V10PanelWindow::<SheetCommitted>k__BackingField
  IL_0007: ret
.end

.method 0x06000BEA RuinaModStudio.Views.V10PanelWindow::RefreshBatch
.header 0x301b 4 0x110000a7
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04000F12  // RuinaModStudio.Views.V10PanelWindow::_project
  IL_0006: brfalse.s IL_0015
  IL_0008: ldarg.0
  IL_0009: ldfld 0x04000F21  // RuinaModStudio.Views.V10PanelWindow::BatchTab
  IL_000E: callvirt 0x0A00026C  // Avalonia.Visual::get_IsVisible
  IL_0013: brtrue.s IL_0026
  IL_0015: ldarg.0
  IL_0016: ldfld 0x04000F29  // RuinaModStudio.Views.V10PanelWindow::BatchStatus
  IL_001B: ldstr 0x70011D6B  // "请先打开工程。"
  IL_0020: callvirt 0x0A00010C  // Avalonia.Controls.TextBlock::set_Text
  IL_0025: ret
  IL_0026: nop
  IL_0027: ldarg.0
  IL_0028: ldarg.0
  IL_0029: ldfld 0x04000F13  // RuinaModStudio.Views.V10PanelWindow::_service
  IL_002E: ldarg.0
  IL_002F: ldfld 0x04000F12  // RuinaModStudio.Views.V10PanelWindow::_project
  IL_0034: callvirt 0x06000CC5  // RuinaModStudio.Services.ModProjectService::SheetItems
  IL_0039: ldarg.0
  IL_003A: ldftn 0x06000BFA  // RuinaModStudio.Views.V10PanelWindow::<RefreshBatch>b__44_0
  IL_0040: newobj 0x0A000880  // ::.ctor
  IL_0045: call 0x2B0004BA  // System.Linq.Enumerable::Where
  IL_004A: ldarg.0
  IL_004B: ldftn 0x06000BFB  // RuinaModStudio.Views.V10PanelWindow::<RefreshBatch>b__44_1
  IL_0051: newobj 0x0A000881  // ::.ctor
  IL_0056: call 0x2B0004BB  // System.Linq.Enumerable::Select
  IL_005B: call 0x2B0004BC  // System.Linq.Enumerable::ToArray
  IL_0060: stfld 0x04000F1A  // RuinaModStudio.Views.V10PanelWindow::_batchTargets
  IL_0065: ldarg.0
  IL_0066: call 0x06000BED  // RuinaModStudio.Views.V10PanelWindow::ApplyBatchFilter
  IL_006B: leave.s IL_0081
  IL_006D: stloc.0
  IL_006E: ldarg.0
  IL_006F: ldfld 0x04000F29  // RuinaModStudio.Views.V10PanelWindow::BatchStatus
  IL_0074: ldloc.0
  IL_0075: callvirt 0x0A0000E5  // System.Exception::get_Message
  IL_007A: callvirt 0x0A00010C  // Avalonia.Controls.TextBlock::set_Text
  IL_007F: leave.s IL_0081
  IL_0081: ret
.eh.small 0 39 70 109 20 16777305
.end

.method 0x06000BEB RuinaModStudio.Views.V10PanelWindow::BatchCategory_SelectionChanged
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x06000BED  // RuinaModStudio.Views.V10PanelWindow::ApplyBatchFilter
  IL_0006: ret
.end

.method 0x06000BED RuinaModStudio.Views.V10PanelWindow::ApplyBatchFilter
.header 0x3013 4 0x110003a2
  IL_0000: newobj 0x06000C11  // <>c__DisplayClass47_0::.ctor
  IL_0005: stloc.0
  IL_0006: ldloc.0
  IL_0007: ldarg.0
  IL_0008: stfld 0x04000F4C  // <>c__DisplayClass47_0::<>4__this
  IL_000D: ldarg.0
  IL_000E: ldfld 0x04000F17  // RuinaModStudio.Views.V10PanelWindow::_loaded
  IL_0013: brfalse.s IL_001D
  IL_0015: ldarg.0
  IL_0016: ldfld 0x04000F1A  // RuinaModStudio.Views.V10PanelWindow::_batchTargets
  IL_001B: brtrue.s IL_001E
  IL_001D: ret
  IL_001E: ldloc.0
  IL_001F: ldarg.0
  IL_0020: ldfld 0x04000F23  // RuinaModStudio.Views.V10PanelWindow::BatchFilter
  IL_0025: callvirt 0x0A000107  // Avalonia.Controls.TextBox::get_Text
  IL_002A: dup
  IL_002B: brtrue.s IL_0031
  IL_002D: pop
  IL_002E: ldnull
  IL_002F: br.s IL_0036
  IL_0031: call 0x0A000108  // System.String::Trim
  IL_0036: dup
  IL_0037: brtrue.s IL_003F
  IL_0039: pop
  IL_003A: ldstr 0x700012C1  // ""
  IL_003F: stfld 0x04000F4D  // <>c__DisplayClass47_0::filter
  IL_0044: ldarg.0
  IL_0045: ldfld 0x04000F1A  // RuinaModStudio.Views.V10PanelWindow::_batchTargets
  IL_004A: ldloc.0
  IL_004B: ldftn 0x06000C12  // <>c__DisplayClass47_0::<ApplyBatchFilter>b__0
  IL_0051: newobj 0x0A000882  // ::.ctor
  IL_0056: call 0x2B0004BD  // System.Linq.Enumerable::Where
  IL_005B: ldloc.0
  IL_005C: ldftn 0x06000C13  // <>c__DisplayClass47_0::<ApplyBatchFilter>b__1
  IL_0062: newobj 0x0A000882  // ::.ctor
  IL_0067: call 0x2B0004BD  // System.Linq.Enumerable::Where
  IL_006C: call 0x2B0004BC  // System.Linq.Enumerable::ToArray
  IL_0071: stloc.1
  IL_0072: ldarg.0
  IL_0073: ldfld 0x04000F28  // RuinaModStudio.Views.V10PanelWindow::BatchGrid
  IL_0078: ldloc.1
  IL_0079: callvirt 0x0A000186  // Avalonia.Controls.ItemsControl::set_ItemsSource
  IL_007E: ldarg.0
  IL_007F: ldfld 0x04000F29  // RuinaModStudio.Views.V10PanelWindow::BatchStatus
  IL_0084: ldarg.0
  IL_0085: ldfld 0x04000F19  // RuinaModStudio.Views.V10PanelWindow::_draft
  IL_008A: brtrue.s IL_00C1
  IL_008C: ldloca.s 2
  IL_008E: ldc.i4.s 33
  IL_0090: ldc.i4.1
  IL_0091: call 0x0A0000C7  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::.ctor
  IL_0096: ldloca.s 2
  IL_0098: ldstr 0x700192C2  // "当前 "
  IL_009D: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_00A2: ldloca.s 2
  IL_00A4: ldloc.1
  IL_00A5: ldlen
  IL_00A6: conv.i4
  IL_00A7: call 0x2B000006  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_00AC: ldloca.s 2
  IL_00AE: ldstr 0x700192CA  // " 条结果。仅处理当前结果中勾选的条目。导入任务使用表内设置。"
  IL_00B3: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_00B8: ldloca.s 2
  IL_00BA: call 0x0A0000CE  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::ToStringAndClear
  IL_00BF: br.s IL_00C6
  IL_00C1: ldstr 0x70019308  // "请先处理主窗口的未保存草稿。当前仅支持预览和保存任务。"
  IL_00C6: callvirt 0x0A00010C  // Avalonia.Controls.TextBlock::set_Text
  IL_00CB: ret
.end

.method 0x06000BEE RuinaModStudio.Views.V10PanelWindow::SelectResults
.header 0x3013 2 0x110003a3
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04000F28  // RuinaModStudio.Views.V10PanelWindow::BatchGrid
  IL_0006: callvirt 0x0A0001A2  // Avalonia.Controls.ItemsControl::get_Items
  IL_000B: call 0x2B0004BE  // System.Linq.Enumerable::OfType
  IL_0010: call 0x2B0004BC  // System.Linq.Enumerable::ToArray
  IL_0015: stloc.0
  IL_0016: ldloc.0
  IL_0017: stloc.1
  IL_0018: ldc.i4.0
  IL_0019: stloc.2
  IL_001A: br.s IL_0029
  IL_001C: ldloc.1
  IL_001D: ldloc.2
  IL_001E: ldelem.ref
  IL_001F: ldarg.1
  IL_0020: callvirt 0x06000C3B  // RuinaModStudio.Views.BatchRow::set_Include
  IL_0025: ldloc.2
  IL_0026: ldc.i4.1
  IL_0027: add
  IL_0028: stloc.2
  IL_0029: ldloc.2
  IL_002A: ldloc.1
  IL_002B: ldlen
  IL_002C: conv.i4
  IL_002D: blt.s IL_001C
  IL_002F: ldarg.0
  IL_0030: ldfld 0x04000F28  // RuinaModStudio.Views.V10PanelWindow::BatchGrid
  IL_0035: ldloc.0
  IL_0036: callvirt 0x0A000186  // Avalonia.Controls.ItemsControl::set_ItemsSource
  IL_003B: ret
.end

.method 0x06000BEF RuinaModStudio.Views.V10PanelWindow::BatchSelect_Click
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldc.i4.1
  IL_0002: call 0x06000BEE  // RuinaModStudio.Views.V10PanelWindow::SelectResults
  IL_0007: ret
.end

.method 0x06000BF0 RuinaModStudio.Views.V10PanelWindow::BatchClear_Click
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldc.i4.0
  IL_0002: call 0x06000BEE  // RuinaModStudio.Views.V10PanelWindow::SelectResults
  IL_0007: ret
.end

.method 0x06000BF1 RuinaModStudio.Views.V10PanelWindow::Edits
.header 0x3013 4 0x110003a4
  IL_0000: newobj 0x06000C14  // <>c__DisplayClass51_0::.ctor
  IL_0005: stloc.0
  IL_0006: ldloc.0
  IL_0007: ldarg.0
  IL_0008: stfld 0x04000F4E  // <>c__DisplayClass51_0::<>4__this
  IL_000D: ldarg.0
  IL_000E: ldfld 0x04000F28  // RuinaModStudio.Views.V10PanelWindow::BatchGrid
  IL_0013: callvirt 0x0A0001A2  // Avalonia.Controls.ItemsControl::get_Items
  IL_0018: call 0x2B0004BE  // System.Linq.Enumerable::OfType
  IL_001D: ldsfld 0x04000F47  // <>c::<>9__51_0
  IL_0022: dup
  IL_0023: brtrue.s IL_003C
  IL_0025: pop
  IL_0026: ldsfld 0x04000F3F  // <>c::<>9
  IL_002B: ldftn 0x06000C08  // <>c::<Edits>b__51_0
  IL_0031: newobj 0x0A000882  // ::.ctor
  IL_0036: dup
  IL_0037: stsfld 0x04000F47  // <>c::<>9__51_0
  IL_003C: call 0x2B0004BD  // System.Linq.Enumerable::Where
  IL_0041: call 0x2B0004BC  // System.Linq.Enumerable::ToArray
  IL_0046: dup
  IL_0047: ldlen
  IL_0048: brtrue.s IL_0055
  IL_004A: ldstr 0x70019340  // "请勾选当前结果中的条目。"
  IL_004F: newobj 0x0A0001F7  // System.IO.InvalidDataException::.ctor
  IL_0054: throw
  IL_0055: ldloc.0
  IL_0056: ldarg.0
  IL_0057: ldfld 0x04000F25  // RuinaModStudio.Views.V10PanelWindow::BatchRarity
  IL_005C: callvirt 0x0A000190  // Avalonia.Controls.Primitives.SelectingItemsControl::get_SelectedItem
  IL_0061: isinst 0x0100004C  // Avalonia.Controls.ComboBoxItem
  IL_0066: dup
  IL_0067: brtrue.s IL_006D
  IL_0069: pop
  IL_006A: ldnull
  IL_006B: br.s IL_007E
  IL_006D: call 0x0A0002BD  // Avalonia.Controls.Control::get_Tag
  IL_0072: dup
  IL_0073: brtrue.s IL_0079
  IL_0075: pop
  IL_0076: ldnull
  IL_0077: br.s IL_007E
  IL_0079: callvirt 0x0A00001C  // System.Object::ToString
  IL_007E: dup
  IL_007F: brtrue.s IL_0087
  IL_0081: pop
  IL_0082: ldstr 0x700012C1  // ""
  IL_0087: stfld 0x04000F4F  // <>c__DisplayClass51_0::rarity
  IL_008C: ldloc.0
  IL_008D: ldarg.0
  IL_008E: call 0x06000BE7  // RuinaModStudio.Views.V10PanelWindow::get_CanChangeId
  IL_0093: brtrue.s IL_009C
  IL_0095: ldstr 0x700012C1  // ""
  IL_009A: br.s IL_00BC
  IL_009C: ldarg.0
  IL_009D: ldfld 0x04000F27  // RuinaModStudio.Views.V10PanelWindow::BatchFirstId
  IL_00A2: callvirt 0x0A000107  // Avalonia.Controls.TextBox::get_Text
  IL_00A7: dup
  IL_00A8: brtrue.s IL_00AE
  IL_00AA: pop
  IL_00AB: ldnull
  IL_00AC: br.s IL_00B3
  IL_00AE: call 0x0A000108  // System.String::Trim
  IL_00B3: dup
  IL_00B4: brtrue.s IL_00BC
  IL_00B6: pop
  IL_00B7: ldstr 0x700012C1  // ""
  IL_00BC: stfld 0x04000F50  // <>c__DisplayClass51_0::first
  IL_00C1: ldloc.0
  IL_00C2: ldc.i4.0
  IL_00C3: stfld 0x04000F51  // <>c__DisplayClass51_0::start
  IL_00C8: ldloc.0
  IL_00C9: ldfld 0x04000F50  // <>c__DisplayClass51_0::first
  IL_00CE: ldstr 0x700012C1  // ""
  IL_00D3: call 0x0A0002BE  // System.String::op_Inequality
  IL_00D8: brfalse.s IL_0101
  IL_00DA: ldloc.0
  IL_00DB: ldfld 0x04000F50  // <>c__DisplayClass51_0::first
  IL_00E0: ldloc.0
  IL_00E1: ldflda 0x04000F51  // <>c__DisplayClass51_0::start
  IL_00E6: call 0x0A0000D2  // System.Int32::TryParse
  IL_00EB: brfalse.s IL_00F6
  IL_00ED: ldloc.0
  IL_00EE: ldfld 0x04000F51  // <>c__DisplayClass51_0::start
  IL_00F3: ldc.i4.0
  IL_00F4: bgt.s IL_0101
  IL_00F6: ldstr 0x7001935A  // "起始编号须为正整数。"
  IL_00FB: newobj 0x0A0001F7  // System.IO.InvalidDataException::.ctor
  IL_0100: throw
  IL_0101: ldloc.0
  IL_0102: ldftn 0x06000C15  // <>c__DisplayClass51_0::<Edits>b__1
  IL_0108: newobj 0x0A000883  // ::.ctor
  IL_010D: call 0x2B0004BF  // System.Linq.Enumerable::Select
  IL_0112: call 0x2B0004C0  // System.Linq.Enumerable::ToArray
  IL_0117: ret
.end

.method 0x06000BF2 RuinaModStudio.Views.V10PanelWindow::PreviewSheet
.header 0x3013 2 0x110003a5
  IL_0000: ldloca.s 0
  IL_0002: call 0x0A000268  // System.Runtime.CompilerServices.AsyncTaskMethodBuilder::Create
  IL_0007: stfld 0x04000F83  // <PreviewSheet>d__52::<>t__builder
  IL_000C: ldloca.s 0
  IL_000E: ldarg.0
  IL_000F: stfld 0x04000F84  // <PreviewSheet>d__52::<>4__this
  IL_0014: ldloca.s 0
  IL_0016: ldarg.1
  IL_0017: stfld 0x04000F87  // <PreviewSheet>d__52::allowApply
  IL_001C: ldloca.s 0
  IL_001E: ldarg.2
  IL_001F: stfld 0x04000F85  // <PreviewSheet>d__52::import
  IL_0024: ldloca.s 0
  IL_0026: ldc.i4.m1
  IL_0027: stfld 0x04000F82  // <PreviewSheet>d__52::<>1__state
  IL_002C: ldloca.s 0
  IL_002E: ldflda 0x04000F83  // <PreviewSheet>d__52::<>t__builder
  IL_0033: ldloca.s 0
  IL_0035: call 0x2B0004C1  // System.Runtime.CompilerServices.AsyncTaskMethodBuilder::Start
  IL_003A: ldloca.s 0
  IL_003C: ldflda 0x04000F83  // <PreviewSheet>d__52::<>t__builder
  IL_0041: call 0x0A00026A  // System.Runtime.CompilerServices.AsyncTaskMethodBuilder::get_Task
  IL_0046: ret
.end

.method 0x06000BF3 RuinaModStudio.Views.V10PanelWindow::PreviewBatch_Click
.header 0x3013 2 0x110003a6
  IL_0000: ldloca.s 0
  IL_0002: call 0x0A00010F  // System.Runtime.CompilerServices.AsyncVoidMethodBuilder::Create
  IL_0007: stfld 0x04000F7F  // <PreviewBatch_Click>d__53::<>t__builder
  IL_000C: ldloca.s 0
  IL_000E: ldarg.0
  IL_000F: stfld 0x04000F80  // <PreviewBatch_Click>d__53::<>4__this
  IL_0014: ldloca.s 0
  IL_0016: ldc.i4.m1
  IL_0017: stfld 0x04000F7E  // <PreviewBatch_Click>d__53::<>1__state
  IL_001C: ldloca.s 0
  IL_001E: ldflda 0x04000F7F  // <PreviewBatch_Click>d__53::<>t__builder
  IL_0023: ldloca.s 0
  IL_0025: call 0x2B0004C2  // System.Runtime.CompilerServices.AsyncVoidMethodBuilder::Start
  IL_002A: ret
.end

.method 0x06000BF4 RuinaModStudio.Views.V10PanelWindow::ApplyBatch_Click
.header 0x3013 2 0x110003a7
  IL_0000: ldloca.s 0
  IL_0002: call 0x0A00010F  // System.Runtime.CompilerServices.AsyncVoidMethodBuilder::Create
  IL_0007: stfld 0x04000F5B  // <ApplyBatch_Click>d__54::<>t__builder
  IL_000C: ldloca.s 0
  IL_000E: ldarg.0
  IL_000F: stfld 0x04000F5C  // <ApplyBatch_Click>d__54::<>4__this
  IL_0014: ldloca.s 0
  IL_0016: ldc.i4.m1
  IL_0017: stfld 0x04000F5A  // <ApplyBatch_Click>d__54::<>1__state
  IL_001C: ldloca.s 0
  IL_001E: ldflda 0x04000F5B  // <ApplyBatch_Click>d__54::<>t__builder
  IL_0023: ldloca.s 0
  IL_0025: call 0x2B0004C3  // System.Runtime.CompilerServices.AsyncVoidMethodBuilder::Start
  IL_002A: ret
.end

.method 0x06000BF5 RuinaModStudio.Views.V10PanelWindow::LoadBatch_Click
.header 0x3013 2 0x110003a8
  IL_0000: ldloca.s 0
  IL_0002: call 0x0A00010F  // System.Runtime.CompilerServices.AsyncVoidMethodBuilder::Create
  IL_0007: stfld 0x04000F67  // <LoadBatch_Click>d__55::<>t__builder
  IL_000C: ldloca.s 0
  IL_000E: ldarg.0
  IL_000F: stfld 0x04000F68  // <LoadBatch_Click>d__55::<>4__this
  IL_0014: ldloca.s 0
  IL_0016: ldc.i4.m1
  IL_0017: stfld 0x04000F66  // <LoadBatch_Click>d__55::<>1__state
  IL_001C: ldloca.s 0
  IL_001E: ldflda 0x04000F67  // <LoadBatch_Click>d__55::<>t__builder
  IL_0023: ldloca.s 0
  IL_0025: call 0x2B0004C4  // System.Runtime.CompilerServices.AsyncVoidMethodBuilder::Start
  IL_002A: ret
.end

.method 0x06000BF6 RuinaModStudio.Views.V10PanelWindow::SaveBatch_Click
.header 0x3013 2 0x110003a9
  IL_0000: ldloca.s 0
  IL_0002: call 0x0A00010F  // System.Runtime.CompilerServices.AsyncVoidMethodBuilder::Create
  IL_0007: stfld 0x04000F99  // <SaveBatch_Click>d__56::<>t__builder
  IL_000C: ldloca.s 0
  IL_000E: ldarg.0
  IL_000F: stfld 0x04000F9A  // <SaveBatch_Click>d__56::<>4__this
  IL_0014: ldloca.s 0
  IL_0016: ldc.i4.m1
  IL_0017: stfld 0x04000F98  // <SaveBatch_Click>d__56::<>1__state
  IL_001C: ldloca.s 0
  IL_001E: ldflda 0x04000F99  // <SaveBatch_Click>d__56::<>t__builder
  IL_0023: ldloca.s 0
  IL_0025: call 0x2B0004C5  // System.Runtime.CompilerServices.AsyncVoidMethodBuilder::Start
  IL_002A: ret
.end

.method 0x06000BF7 RuinaModStudio.Views.V10PanelWindow::InitializeComponent
.header 0x3013 3 0x11000018
  IL_0000: ldarg.1
  IL_0001: brfalse.s IL_0009
  IL_0003: ldarg.0
  IL_0004: call 0x06000BFE  // RuinaModStudio.Views.V10PanelWindow::!XamlIlPopulateTrampoline
  IL_0009: ldarg.0
  IL_000A: call 0x0A000112  // Avalonia.Controls.NameScopeExtensions::FindNameScope
  IL_000F: stloc.0
  IL_0010: ldarg.0
  IL_0011: ldloc.0
  IL_0012: brtrue.s IL_0017
  IL_0014: ldnull
  IL_0015: br.s IL_0022
  IL_0017: ldloc.0
  IL_0018: ldstr 0x70019370  // "ToolsTabs"
  IL_001D: call 0x2B0004C6  // Avalonia.Controls.NameScopeExtensions::Find
  IL_0022: stfld 0x04000F1C  // RuinaModStudio.Views.V10PanelWindow::ToolsTabs
  IL_0027: ldarg.0
  IL_0028: ldloc.0
  IL_0029: brtrue.s IL_002E
  IL_002B: ldnull
  IL_002C: br.s IL_0039
  IL_002E: ldloc.0
  IL_002F: ldstr 0x70019384  // "IdCategory"
  IL_0034: call 0x2B000021  // Avalonia.Controls.NameScopeExtensions::Find
  IL_0039: stfld 0x04000F1D  // RuinaModStudio.Views.V10PanelWindow::IdCategory
  IL_003E: ldarg.0
  IL_003F: ldloc.0
  IL_0040: brtrue.s IL_0045
  IL_0042: ldnull
  IL_0043: br.s IL_0050
  IL_0045: ldloc.0
  IL_0046: ldstr 0x7001939A  // "IdPrefix"
  IL_004B: call 0x2B000012  // Avalonia.Controls.NameScopeExtensions::Find
  IL_0050: stfld 0x04000F1E  // RuinaModStudio.Views.V10PanelWindow::IdPrefix
  IL_0055: ldarg.0
  IL_0056: ldloc.0
  IL_0057: brtrue.s IL_005C
  IL_0059: ldnull
  IL_005A: br.s IL_0067
  IL_005C: ldloc.0
  IL_005D: ldstr 0x700193AC  // "GenId"
  IL_0062: call 0x2B000016  // Avalonia.Controls.NameScopeExtensions::Find
  IL_0067: stfld 0x04000F1F  // RuinaModStudio.Views.V10PanelWindow::GenId
  IL_006C: ldarg.0
  IL_006D: ldloc.0
  IL_006E: brtrue.s IL_0073
  IL_0070: ldnull
  IL_0071: br.s IL_007E
  IL_0073: ldloc.0
  IL_0074: ldstr 0x700193B8  // "IdResult"
  IL_0079: call 0x2B000012  // Avalonia.Controls.NameScopeExtensions::Find
  IL_007E: stfld 0x04000F20  // RuinaModStudio.Views.V10PanelWindow::IdResult
  IL_0083: ldarg.0
  IL_0084: ldloc.0
  IL_0085: brtrue.s IL_008A
  IL_0087: ldnull
  IL_0088: br.s IL_0095
  IL_008A: ldloc.0
  IL_008B: ldstr 0x700193CA  // "BatchTab"
  IL_0090: call 0x2B0004C7  // Avalonia.Controls.NameScopeExtensions::Find
  IL_0095: stfld 0x04000F21  // RuinaModStudio.Views.V10PanelWindow::BatchTab
  IL_009A: ldarg.0
  IL_009B: ldloc.0
  IL_009C: brtrue.s IL_00A1
  IL_009E: ldnull
  IL_009F: br.s IL_00AC
  IL_00A1: ldloc.0
  IL_00A2: ldstr 0x700193DC  // "BatchCategory"
  IL_00A7: call 0x2B000021  // Avalonia.Controls.NameScopeExtensions::Find
  IL_00AC: stfld 0x04000F22  // RuinaModStudio.Views.V10PanelWindow::BatchCategory
  IL_00B1: ldarg.0
  IL_00B2: ldloc.0
  IL_00B3: brtrue.s IL_00B8
  IL_00B5: ldnull
  IL_00B6: br.s IL_00C3
  IL_00B8: ldloc.0
  IL_00B9: ldstr 0x700193F8  // "BatchFilter"
  IL_00BE: call 0x2B000012  // Avalonia.Controls.NameScopeExtensions::Find
  IL_00C3: stfld 0x04000F23  // RuinaModStudio.Views.V10PanelWindow::BatchFilter
  IL_00C8: ldarg.0
  IL_00C9: ldloc.0
  IL_00CA: brtrue.s IL_00CF
  IL_00CC: ldnull
  IL_00CD: br.s IL_00DA
  IL_00CF: ldloc.0
  IL_00D0: ldstr 0x70019410  // "BatchNamePattern"
  IL_00D5: call 0x2B000012  // Avalonia.Controls.NameScopeExtensions::Find
  IL_00DA: stfld 0x04000F24  // RuinaModStudio.Views.V10PanelWindow::BatchNamePattern
  IL_00DF: ldarg.0
  IL_00E0: ldloc.0
  IL_00E1: brtrue.s IL_00E6
  IL_00E3: ldnull
  IL_00E4: br.s IL_00F1
  IL_00E6: ldloc.0
  IL_00E7: ldstr 0x70019432  // "BatchRarity"
  IL_00EC: call 0x2B000021  // Avalonia.Controls.NameScopeExtensions::Find
  IL_00F1: stfld 0x04000F25  // RuinaModStudio.Views.V10PanelWindow::BatchRarity
  IL_00F6: ldarg.0
  IL_00F7: ldloc.0
  IL_00F8: brtrue.s IL_00FD
  IL_00FA: ldnull
  IL_00FB: br.s IL_0108
  IL_00FD: ldloc.0
  IL_00FE: ldstr 0x7001944A  // "BatchFormula"
  IL_0103: call 0x2B000012  // Avalonia.Controls.NameScopeExtensions::Find
  IL_0108: stfld 0x04000F26  // RuinaModStudio.Views.V10PanelWindow::BatchFormula
  IL_010D: ldarg.0
  IL_010E: ldloc.0
  IL_010F: brtrue.s IL_0114
  IL_0111: ldnull
  IL_0112: br.s IL_011F
  IL_0114: ldloc.0
  IL_0115: ldstr 0x70019464  // "BatchFirstId"
  IL_011A: call 0x2B000012  // Avalonia.Controls.NameScopeExtensions::Find
  IL_011F: stfld 0x04000F27  // RuinaModStudio.Views.V10PanelWindow::BatchFirstId
  IL_0124: ldarg.0
  IL_0125: ldloc.0
  IL_0126: brtrue.s IL_012B
  IL_0128: ldnull
  IL_0129: br.s IL_0136
  IL_012B: ldloc.0
  IL_012C: ldstr 0x7001947E  // "BatchGrid"
  IL_0131: call 0x2B000022  // Avalonia.Controls.NameScopeExtensions::Find
  IL_0136: stfld 0x04000F28  // RuinaModStudio.Views.V10PanelWindow::BatchGrid
  IL_013B: ldarg.0
  IL_013C: ldloc.0
  IL_013D: brtrue.s IL_0142
  IL_013F: ldnull
  IL_0140: br.s IL_014D
  IL_0142: ldloc.0
  IL_0143: ldstr 0x70019492  // "BatchStatus"
  IL_0148: call 0x2B000015  // Avalonia.Controls.NameScopeExtensions::Find
  IL_014D: stfld 0x04000F29  // RuinaModStudio.Views.V10PanelWindow::BatchStatus
  IL_0152: ldarg.0
  IL_0153: ldloc.0
  IL_0154: brtrue.s IL_0159
  IL_0156: ldnull
  IL_0157: br.s IL_0164
  IL_0159: ldloc.0
  IL_015A: ldstr 0x700194AA  // "PreviewBatch"
  IL_015F: call 0x2B000016  // Avalonia.Controls.NameScopeExtensions::Find
  IL_0164: stfld 0x04000F2A  // RuinaModStudio.Views.V10PanelWindow::PreviewBatch
  IL_0169: ldarg.0
  IL_016A: ldloc.0
  IL_016B: brtrue.s IL_0170
  IL_016D: ldnull
  IL_016E: br.s IL_017B
  IL_0170: ldloc.0
  IL_0171: ldstr 0x700194C4  // "ApplyBatch"
  IL_0176: call 0x2B000016  // Avalonia.Controls.NameScopeExtensions::Find
  IL_017B: stfld 0x04000F2B  // RuinaModStudio.Views.V10PanelWindow::ApplyBatch
  IL_0180: ldarg.0
  IL_0181: ldloc.0
  IL_0182: brtrue.s IL_0187
  IL_0184: ldnull
  IL_0185: br.s IL_0192
  IL_0187: ldloc.0
  IL_0188: ldstr 0x700194DA  // "RefQuery"
  IL_018D: call 0x2B000012  // Avalonia.Controls.NameScopeExtensions::Find
  IL_0192: stfld 0x04000F2C  // RuinaModStudio.Views.V10PanelWindow::RefQuery
  IL_0197: ldarg.0
  IL_0198: ldloc.0
  IL_0199: brtrue.s IL_019E
  IL_019B: ldnull
  IL_019C: br.s IL_01A9
  IL_019E: ldloc.0
  IL_019F: ldstr 0x700194EC  // "RefSummary"
  IL_01A4: call 0x2B000015  // Avalonia.Controls.NameScopeExtensions::Find
  IL_01A9: stfld 0x04000F2D  // RuinaModStudio.Views.V10PanelWindow::RefSummary
  IL_01AE: ldarg.0
  IL_01AF: ldloc.0
  IL_01B0: brtrue.s IL_01B5
  IL_01B2: ldnull
  IL_01B3: br.s IL_01C0
  IL_01B5: ldloc.0
  IL_01B6: ldstr 0x70019502  // "RefResults"
  IL_01BB: call 0x2B000022  // Avalonia.Controls.NameScopeExtensions::Find
  IL_01C0: stfld 0x04000F2E  // RuinaModStudio.Views.V10PanelWindow::RefResults
  IL_01C5: ldarg.0
  IL_01C6: ldloc.0
  IL_01C7: brtrue.s IL_01CC
  IL_01C9: ldnull
  IL_01CA: br.s IL_01D7
  IL_01CC: ldloc.0
  IL_01CD: ldstr 0x70019518  // "ComparePath"
  IL_01D2: call 0x2B000012  // Avalonia.Controls.NameScopeExtensions::Find
  IL_01D7: stfld 0x04000F2F  // RuinaModStudio.Views.V10PanelWindow::ComparePath
  IL_01DC: ldarg.0
  IL_01DD: ldloc.0
  IL_01DE: brtrue.s IL_01E3
  IL_01E0: ldnull
  IL_01E1: br.s IL_01EE
  IL_01E3: ldloc.0
  IL_01E4: ldstr 0x70019530  // "PickCompare"
  IL_01E9: call 0x2B000016  // Avalonia.Controls.NameScopeExtensions::Find
  IL_01EE: stfld 0x04000F30  // RuinaModStudio.Views.V10PanelWindow::PickCompare
  IL_01F3: ldarg.0
  IL_01F4: ldloc.0
  IL_01F5: brtrue.s IL_01FA
  IL_01F7: ldnull
  IL_01F8: br.s IL_0205
  IL_01FA: ldloc.0
  IL_01FB: ldstr 0x70019548  // "RunCompare"
  IL_0200: call 0x2B000016  // Avalonia.Controls.NameScopeExtensions::Find
  IL_0205: stfld 0x04000F31  // RuinaModStudio.Views.V10PanelWindow::RunCompare
  IL_020A: ldarg.0
  IL_020B: ldloc.0
  IL_020C: brtrue.s IL_0211
  IL_020E: ldnull
  IL_020F: br.s IL_021C
  IL_0211: ldloc.0
  IL_0212: ldstr 0x7001955E  // "ExportDiff"
  IL_0217: call 0x2B000016  // Avalonia.Controls.NameScopeExtensions::Find
  IL_021C: stfld 0x04000F32  // RuinaModStudio.Views.V10PanelWindow::ExportDiff
  IL_0221: ldarg.0
  IL_0222: ldloc.0
  IL_0223: brtrue.s IL_0228
  IL_0225: ldnull
  IL_0226: br.s IL_0233
  IL_0228: ldloc.0
  IL_0229: ldstr 0x70019574  // "DiffSummary"
  IL_022E: call 0x2B000015  // Avalonia.Controls.NameScopeExtensions::Find
  IL_0233: stfld 0x04000F33  // RuinaModStudio.Views.V10PanelWindow::DiffSummary
  IL_0238: ldarg.0
  IL_0239: ldloc.0
  IL_023A: brtrue.s IL_023F
  IL_023C: ldnull
  IL_023D: br.s IL_024A
  IL_023F: ldloc.0
  IL_0240: ldstr 0x7001958C  // "DiffResults"
  IL_0245: call 0x2B000022  // Avalonia.Controls.NameScopeExtensions::Find
  IL_024A: stfld 0x04000F34  // RuinaModStudio.Views.V10PanelWindow::DiffResults
  IL_024F: ldarg.0
  IL_0250: ldloc.0
  IL_0251: brtrue.s IL_0256
  IL_0253: ldnull
  IL_0254: br.s IL_0261
  IL_0256: ldloc.0
  IL_0257: ldstr 0x700195A4  // "ArtPath"
  IL_025C: call 0x2B000012  // Avalonia.Controls.NameScopeExtensions::Find
  IL_0261: stfld 0x04000F35  // RuinaModStudio.Views.V10PanelWindow::ArtPath
  IL_0266: ldarg.0
  IL_0267: ldloc.0
  IL_0268: brtrue.s IL_026D
  IL_026A: ldnull
  IL_026B: br.s IL_0278
  IL_026D: ldloc.0
  IL_026E: ldstr 0x700195B4  // "PickArt"
  IL_0273: call 0x2B000016  // Avalonia.Controls.NameScopeExtensions::Find
  IL_0278: stfld 0x04000F36  // RuinaModStudio.Views.V10PanelWindow::PickArt
  IL_027D: ldarg.0
  IL_027E: ldloc.0
  IL_027F: brtrue.s IL_0284
  IL_0281: ldnull
  IL_0282: br.s IL_028F
  IL_0284: ldloc.0
  IL_0285: ldstr 0x700195C4  // "ArtPreview"
  IL_028A: call 0x2B00016E  // Avalonia.Controls.NameScopeExtensions::Find
  IL_028F: stfld 0x04000F37  // RuinaModStudio.Views.V10PanelWindow::ArtPreview
  IL_0294: ldarg.0
  IL_0295: ldloc.0
  IL_0296: brtrue.s IL_029B
  IL_0298: ldnull
  IL_0299: br.s IL_02A6
  IL_029B: ldloc.0
  IL_029C: ldstr 0x700195DA  // "FrameLength"
  IL_02A1: call 0x2B000012  // Avalonia.Controls.NameScopeExtensions::Find
  IL_02A6: stfld 0x04000F38  // RuinaModStudio.Views.V10PanelWindow::FrameLength
  IL_02AB: ldarg.0
  IL_02AC: ldloc.0
  IL_02AD: brtrue.s IL_02B2
  IL_02AF: ldnull
  IL_02B0: br.s IL_02BD
  IL_02B2: ldloc.0
  IL_02B3: ldstr 0x700195F2  // "ArtStatus"
  IL_02B8: call 0x2B000015  // Avalonia.Controls.NameScopeExtensions::Find
  IL_02BD: stfld 0x04000F39  // RuinaModStudio.Views.V10PanelWindow::ArtStatus
  IL_02C2: ldarg.0
  IL_02C3: ldloc.0
  IL_02C4: brtrue.s IL_02C9
  IL_02C6: ldnull
  IL_02C7: br.s IL_02D4
  IL_02C9: ldloc.0
  IL_02CA: ldstr 0x70019606  // "PresetCategory"
  IL_02CF: call 0x2B000021  // Avalonia.Controls.NameScopeExtensions::Find
  IL_02D4: stfld 0x04000F3A  // RuinaModStudio.Views.V10PanelWindow::PresetCategory
  IL_02D9: ldarg.0
  IL_02DA: ldloc.0
  IL_02DB: brtrue.s IL_02E0
  IL_02DD: ldnull
  IL_02DE: br.s IL_02EB
  IL_02E0: ldloc.0
  IL_02E1: ldstr 0x70019624  // "PresetSearch"
  IL_02E6: call 0x2B000012  // Avalonia.Controls.NameScopeExtensions::Find
  IL_02EB: stfld 0x04000F3B  // RuinaModStudio.Views.V10PanelWindow::PresetSearch
  IL_02F0: ldarg.0
  IL_02F1: ldloc.0
  IL_02F2: brtrue.s IL_02F7
  IL_02F4: ldnull
  IL_02F5: br.s IL_0302
  IL_02F7: ldloc.0
  IL_02F8: ldstr 0x7001963E  // "PresetHint"
  IL_02FD: call 0x2B000015  // Avalonia.Controls.NameScopeExtensions::Find
  IL_0302: stfld 0x04000F3C  // RuinaModStudio.Views.V10PanelWindow::PresetHint
  IL_0307: ldarg.0
  IL_0308: ldloc.0
  IL_0309: brtrue.s IL_030E
  IL_030B: ldnull
  IL_030C: br.s IL_0319
  IL_030E: ldloc.0
  IL_030F: ldstr 0x70019654  // "PresetList"
  IL_0314: call 0x2B000022  // Avalonia.Controls.NameScopeExtensions::Find
  IL_0319: stfld 0x04000F3D  // RuinaModStudio.Views.V10PanelWindow::PresetList
  IL_031E: ret
.end

.method 0x06000BF8 RuinaModStudio.Views.V10PanelWindow::<.ctor>b__7_1
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldc.i4.1
  IL_0002: stfld 0x04000F17  // RuinaModStudio.Views.V10PanelWindow::_loaded
  IL_0007: ldarg.0
  IL_0008: ldfld 0x04000F1C  // RuinaModStudio.Views.V10PanelWindow::ToolsTabs
  IL_000D: callvirt 0x0A000191  // Avalonia.Controls.Primitives.SelectingItemsControl::get_SelectedIndex
  IL_0012: ldc.i4.1
  IL_0013: bne.un.s IL_001B
  IL_0015: ldarg.0
  IL_0016: call 0x06000BEA  // RuinaModStudio.Views.V10PanelWindow::RefreshBatch
  IL_001B: ldarg.0
  IL_001C: call 0x06000BCC  // RuinaModStudio.Views.V10PanelWindow::RefreshPresetList
  IL_0021: ret
.end

.method 0x06000BF9 RuinaModStudio.Views.V10PanelWindow::<.ctor>b__7_2
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04000F17  // RuinaModStudio.Views.V10PanelWindow::_loaded
  IL_0006: brfalse.s IL_0024
  IL_0008: ldarg.0
  IL_0009: ldfld 0x04000F1C  // RuinaModStudio.Views.V10PanelWindow::ToolsTabs
  IL_000E: callvirt 0x0A000191  // Avalonia.Controls.Primitives.SelectingItemsControl::get_SelectedIndex
  IL_0013: ldc.i4.1
  IL_0014: bne.un.s IL_0024
  IL_0016: ldarg.0
  IL_0017: ldfld 0x04000F1A  // RuinaModStudio.Views.V10PanelWindow::_batchTargets
  IL_001C: brtrue.s IL_0024
  IL_001E: ldarg.0
  IL_001F: call 0x06000BEA  // RuinaModStudio.Views.V10PanelWindow::RefreshBatch
  IL_0024: ret
.end

.method 0x06000BFA RuinaModStudio.Views.V10PanelWindow::<RefreshBatch>b__44_0
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04000F18  // RuinaModStudio.Views.V10PanelWindow::_enabled
  IL_0006: ldarg.1
  IL_0007: callvirt 0x06001496  // RuinaModStudio.Services.SheetItem::get_Key
  IL_000C: callvirt 0x060014FD  // RuinaModStudio.Services.RecordKey::get_Kind
  IL_0011: callvirt 0x0A00082D  // ::Invoke
  IL_0016: ret
.end

.method 0x06000BFB RuinaModStudio.Views.V10PanelWindow::<RefreshBatch>b__44_1
.header 0x2 8 0x0
  IL_0000: newobj 0x06000C45  // RuinaModStudio.Views.BatchRow::.ctor
  IL_0005: dup
  IL_0006: ldarg.1
  IL_0007: callvirt 0x06000C39  // RuinaModStudio.Views.BatchRow::set_Item
  IL_000C: dup
  IL_000D: ldarg.0
  IL_000E: call 0x06000BE7  // RuinaModStudio.Views.V10PanelWindow::get_CanChangeId
  IL_0013: callvirt 0x06000C44  // RuinaModStudio.Views.BatchRow::set_CanReplace
  IL_0018: ret
.end

.method 0x06000BFC RuinaModStudio.Views.V10PanelWindow::<PreviewSheet>b__52_0
.header 0x3013 2 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04000F18  // RuinaModStudio.Views.V10PanelWindow::_enabled
  IL_0006: ldarg.1
  IL_0007: callvirt 0x0600147E  // RuinaModStudio.Services.SheetRow::get_Key
  IL_000C: callvirt 0x060014FD  // RuinaModStudio.Services.RecordKey::get_Kind
  IL_0011: callvirt 0x0A00082D  // ::Invoke
  IL_0016: brfalse.s IL_0047
  IL_0018: ldarg.0
  IL_0019: call 0x06000BE7  // RuinaModStudio.Views.V10PanelWindow::get_CanChangeId
  IL_001E: brtrue.s IL_0045
  IL_0020: ldarg.1
  IL_0021: callvirt 0x06001486  // RuinaModStudio.Services.SheetRow::get_NextId
  IL_0026: ldstr 0x700012C1  // ""
  IL_002B: call 0x0A0002BE  // System.String::op_Inequality
  IL_0030: brtrue.s IL_0043
  IL_0032: ldarg.1
  IL_0033: callvirt 0x06001488  // RuinaModStudio.Services.SheetRow::get_ReplaceBy
  IL_0038: ldstr 0x700012C1  // ""
  IL_003D: call 0x0A0002BE  // System.String::op_Inequality
  IL_0042: ret
  IL_0043: ldc.i4.1
  IL_0044: ret
  IL_0045: ldc.i4.0
  IL_0046: ret
  IL_0047: ldc.i4.1
  IL_0048: ret
.end

.method 0x06000BFD RuinaModStudio.Views.V10PanelWindow::!XamlIlPopulate
.header 0x3013 19 0x110003aa
  IL_0000: ldarg.0
  IL_0001: ldc.i4.1
  IL_0002: newarr 0x01000001  // System.Object
  IL_0007: dup
  IL_0008: ldc.i4.0
  IL_0009: ldsfld 0x040017A5  // NamespaceInfo:/Views/V10PanelWindow.axaml::Singleton
  IL_000E: castclass 0x01000001  // System.Object
  IL_0013: stelem.ref
  IL_0014: ldstr 0x7001966A  // "avares://RuinaModStudio/Views/V10PanelWindow.axaml"
  IL_0019: newobj 0x0A000884  // ::.ctor
  IL_001E: stloc.0
  IL_001F: ldloc.0
  IL_0020: ldarg.1
  IL_0021: stfld 0x0A000885  // ::RootObject
  IL_0026: ldloc.0
  IL_0027: ldarg.1
  IL_0028: stfld 0x0A000886  // ::IntermediateRoot
  IL_002D: ldarg.1
  IL_002E: dup
  IL_002F: dup
  IL_0030: dup
  IL_0031: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_0036: stloc.1
  IL_0037: ldloc.0
  IL_0038: ldloc.1
  IL_0039: callvirt 0x0A000887  // ::PushParent
  IL_003E: ldloc.1
  IL_003F: dup
  IL_0040: ldstr 0x700196D0  // "增强工具箱"
  IL_0045: callvirt 0x0A00011C  // Avalonia.Controls.Window::set_Title
  IL_004A: dup
  IL_004B: ldc.r8 0x1.c200000000000p+9
  IL_0054: callvirt 0x0A00011D  // Avalonia.Layout.Layoutable::set_Width
  IL_0059: dup
  IL_005A: ldc.r8 0x1.3600000000000p+9
  IL_0063: callvirt 0x0A00011E  // Avalonia.Layout.Layoutable::set_Height
  IL_0068: dup
  IL_0069: ldc.r8 0x1.6800000000000p+9
  IL_0072: callvirt 0x0A00011F  // Avalonia.Layout.Layoutable::set_MinWidth
  IL_0077: dup
  IL_0078: ldc.r8 0x1.cc00000000000p+8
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
  IL_009F: stfld 0x0A000888  // ::ProvideTargetProperty
  IL_00A4: callvirt 0x0A00008B  // Avalonia.Markup.Xaml.MarkupExtensions.DynamicResourceExtension::ProvideValue
  IL_00A9: ldloc.0
  IL_00AA: ldnull
  IL_00AB: stfld 0x0A000888  // ::ProvideTargetProperty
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
  IL_00D6: callvirt 0x0A000887  // ::PushParent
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
  IL_0112: ldc.i4.2
  IL_0113: callvirt 0x0A000128  // ::set_Capacity
  IL_0118: dup
  IL_0119: ldc.r8 0x0.0p+0
  IL_0122: ldc.i4.0
  IL_0123: newobj 0x0A000129  // Avalonia.Controls.GridLength::.ctor
  IL_0128: newobj 0x0A00012A  // Avalonia.Controls.RowDefinition::.ctor
  IL_012D: callvirt 0x0A00012B  // ::Add
  IL_0132: dup
  IL_0133: ldc.r8 0x1.0000000000000p+0
  IL_013C: ldc.i4.2
  IL_013D: newobj 0x0A000129  // Avalonia.Controls.GridLength::.ctor
  IL_0142: newobj 0x0A00012A  // Avalonia.Controls.RowDefinition::.ctor
  IL_0147: callvirt 0x0A00012B  // ::Add
  IL_014C: callvirt 0x0A00012C  // Avalonia.Controls.Grid::set_RowDefinitions
  IL_0151: dup
  IL_0152: ldc.r8 0x1.8000000000000p+3
  IL_015B: callvirt 0x0A00012D  // Avalonia.Controls.Grid::set_RowSpacing
  IL_0160: dup
  IL_0161: dup
  IL_0162: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_0167: newobj 0x0A000132  // Avalonia.Controls.TextBlock::.ctor
  IL_016C: dup
  IL_016D: stloc.s 4
  IL_016F: dup
  IL_0170: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_0175: callvirt 0x0A000130  // ::Add
  IL_017A: pop
  IL_017B: ldloc.s 4
  IL_017D: dup
  IL_017E: dup
  IL_017F: ldstr 0x700196DC  // "增强工具箱  ·  V1.0"
  IL_0184: callvirt 0x0A00010C  // Avalonia.Controls.TextBlock::set_Text
  IL_0189: dup
  IL_018A: ldc.r8 0x1.2000000000000p+4
  IL_0193: callvirt 0x0A000133  // Avalonia.Controls.TextBlock::set_FontSize
  IL_0198: ldc.i4 600
  IL_019D: callvirt 0x0A000134  // Avalonia.Controls.TextBlock::set_FontWeight
  IL_01A2: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_01A7: dup
  IL_01A8: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_01AD: newobj 0x0A000889  // Avalonia.Controls.TabControl::.ctor
  IL_01B2: dup
  IL_01B3: stloc.s 5
  IL_01B5: dup
  IL_01B6: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_01BB: callvirt 0x0A000130  // ::Add
  IL_01C0: pop
  IL_01C1: ldloc.s 5
  IL_01C3: dup
  IL_01C4: stloc.s 6
  IL_01C6: ldloc.0
  IL_01C7: ldloc.s 6
  IL_01C9: callvirt 0x0A000887  // ::PushParent
  IL_01CE: ldloc.s 6
  IL_01D0: dup
  IL_01D1: dup
  IL_01D2: ldstr 0x70019370  // "ToolsTabs"
  IL_01D7: callvirt 0x0A00013C  // Avalonia.StyledElement::set_Name
  IL_01DC: stloc.s 7
  IL_01DE: ldloc.0
  IL_01DF: ldfld 0x0A00088A  // ::AvaloniaNameScope
  IL_01E4: ldstr 0x70019370  // "ToolsTabs"
  IL_01E9: ldloc.s 7
  IL_01EB: callvirt 0x0A00013E  // Avalonia.Controls.INameScope::Register
  IL_01F0: dup
  IL_01F1: ldc.i4.1
  IL_01F2: call 0x0A00013A  // Avalonia.Controls.Grid::SetRow
  IL_01F7: dup
  IL_01F8: dup
  IL_01F9: callvirt 0x0A0001A2  // Avalonia.Controls.ItemsControl::get_Items
  IL_01FE: newobj 0x0A00088B  // Avalonia.Controls.TabItem::.ctor
  IL_0203: dup
  IL_0204: stloc.s 8
  IL_0206: dup
  IL_0207: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_020C: callvirt 0x0A0001A4  // Avalonia.Controls.ItemCollection::Add
  IL_0211: pop
  IL_0212: pop
  IL_0213: ldloc.s 8
  IL_0215: dup
  IL_0216: dup
  IL_0217: ldstr 0x700196FA  // "可用 ID"
  IL_021C: callvirt 0x0A000763  // Avalonia.Controls.Primitives.HeaderedContentControl::set_Header
  IL_0221: dup
  IL_0222: newobj 0x0A000124  // Avalonia.Controls.Grid::.ctor
  IL_0227: dup
  IL_0228: stloc.s 9
  IL_022A: dup
  IL_022B: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_0230: callvirt 0x0A000125  // Avalonia.Controls.ContentControl::set_Content
  IL_0235: pop
  IL_0236: ldloc.s 9
  IL_0238: dup
  IL_0239: dup
  IL_023A: ldc.r8 0x1.8000000000000p+3
  IL_0243: ldc.r8 0x1.8000000000000p+3
  IL_024C: ldc.r8 0x1.8000000000000p+3
  IL_0255: ldc.r8 0x1.8000000000000p+3
  IL_025E: newobj 0x0A000090  // Avalonia.Thickness::.ctor
  IL_0263: callvirt 0x0A000126  // Avalonia.Layout.Layoutable::set_Margin
  IL_0268: dup
  IL_0269: newobj 0x0A000127  // Avalonia.Controls.RowDefinitions::.ctor
  IL_026E: dup
  IL_026F: ldc.i4.3
  IL_0270: callvirt 0x0A000128  // ::set_Capacity
  IL_0275: dup
  IL_0276: ldc.r8 0x0.0p+0
  IL_027F: ldc.i4.0
  IL_0280: newobj 0x0A000129  // Avalonia.Controls.GridLength::.ctor
  IL_0285: newobj 0x0A00012A  // Avalonia.Controls.RowDefinition::.ctor
  IL_028A: callvirt 0x0A00012B  // ::Add
  IL_028F: dup
  IL_0290: ldc.r8 0x0.0p+0
  IL_0299: ldc.i4.0
  IL_029A: newobj 0x0A000129  // Avalonia.Controls.GridLength::.ctor
  IL_029F: newobj 0x0A00012A  // Avalonia.Controls.RowDefinition::.ctor
  IL_02A4: callvirt 0x0A00012B  // ::Add
  IL_02A9: dup
  IL_02AA: ldc.r8 0x1.0000000000000p+0
  IL_02B3: ldc.i4.2
  IL_02B4: newobj 0x0A000129  // Avalonia.Controls.GridLength::.ctor
  IL_02B9: newobj 0x0A00012A  // Avalonia.Controls.RowDefinition::.ctor
  IL_02BE: callvirt 0x0A00012B  // ::Add
  IL_02C3: callvirt 0x0A00012C  // Avalonia.Controls.Grid::set_RowDefinitions
  IL_02C8: dup
  IL_02C9: ldc.r8 0x1.4000000000000p+3
  IL_02D2: callvirt 0x0A00012D  // Avalonia.Controls.Grid::set_RowSpacing
  IL_02D7: dup
  IL_02D8: dup
  IL_02D9: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_02DE: newobj 0x0A000132  // Avalonia.Controls.TextBlock::.ctor
  IL_02E3: dup
  IL_02E4: stloc.s 10
  IL_02E6: dup
  IL_02E7: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_02EC: callvirt 0x0A000130  // ::Add
  IL_02F1: pop
  IL_02F2: ldloc.s 10
  IL_02F4: dup
  IL_02F5: dup
  IL_02F6: ldc.i4.1
  IL_02F7: callvirt 0x0A000136  // Avalonia.Controls.TextBlock::set_TextWrapping
  IL_02FC: dup
  IL_02FD: callvirt 0x0A000137  // Avalonia.StyledElement::get_Classes
  IL_0302: ldstr 0x700006A6  // "muted"
  IL_0307: callvirt 0x0A000138  // Avalonia.Controls.Classes::Add
  IL_030C: ldstr 0x70019706  // "自动生成未被占用的条目 ID，避开已有条目和本地化文件里的占用编号。"
  IL_0311: callvirt 0x0A00010C  // Avalonia.Controls.TextBlock::set_Text
  IL_0316: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_031B: dup
  IL_031C: dup
  IL_031D: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_0322: newobj 0x0A00012F  // Avalonia.Controls.StackPanel::.ctor
  IL_0327: dup
  IL_0328: stloc.s 11
  IL_032A: dup
  IL_032B: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_0330: callvirt 0x0A000130  // ::Add
  IL_0335: pop
  IL_0336: ldloc.s 11
  IL_0338: dup
  IL_0339: dup
  IL_033A: ldc.i4.1
  IL_033B: call 0x0A00013A  // Avalonia.Controls.Grid::SetRow
  IL_0340: dup
  IL_0341: ldc.i4.0
  IL_0342: callvirt 0x0A000152  // Avalonia.Controls.StackPanel::set_Orientation
  IL_0347: dup
  IL_0348: ldc.r8 0x1.4000000000000p+3
  IL_0351: callvirt 0x0A000131  // Avalonia.Controls.StackPanel::set_Spacing
  IL_0356: dup
  IL_0357: dup
  IL_0358: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_035D: newobj 0x0A0001C1  // Avalonia.Controls.ComboBox::.ctor
  IL_0362: dup
  IL_0363: stloc.s 12
  IL_0365: dup
  IL_0366: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_036B: callvirt 0x0A000130  // ::Add
  IL_0370: pop
  IL_0371: ldloc.s 12
  IL_0373: dup
  IL_0374: dup
  IL_0375: dup
  IL_0376: ldstr 0x70019384  // "IdCategory"
  IL_037B: callvirt 0x0A00013C  // Avalonia.StyledElement::set_Name
  IL_0380: stloc.s 7
  IL_0382: ldloc.0
  IL_0383: ldfld 0x0A00088A  // ::AvaloniaNameScope
  IL_0388: ldstr 0x70019384  // "IdCategory"
  IL_038D: ldloc.s 7
  IL_038F: callvirt 0x0A00013E  // Avalonia.Controls.INameScope::Register
  IL_0394: dup
  IL_0395: ldc.i4.0
  IL_0396: callvirt 0x0A000187  // Avalonia.Controls.Primitives.SelectingItemsControl::set_SelectedIndex
  IL_039B: dup
  IL_039C: ldc.r8 0x1.4000000000000p+7
  IL_03A5: callvirt 0x0A00011D  // Avalonia.Layout.Layoutable::set_Width
  IL_03AA: dup
  IL_03AB: dup
  IL_03AC: callvirt 0x0A0001A2  // Avalonia.Controls.ItemsControl::get_Items
  IL_03B1: newobj 0x0A00022D  // Avalonia.Controls.ComboBoxItem::.ctor
  IL_03B6: dup
  IL_03B7: stloc.s 13
  IL_03B9: dup
  IL_03BA: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_03BF: callvirt 0x0A0001A4  // Avalonia.Controls.ItemCollection::Add
  IL_03C4: pop
  IL_03C5: pop
  IL_03C6: ldloc.s 13
  IL_03C8: dup
  IL_03C9: ldstr 0x70002AEE  // "战斗书页"
  IL_03CE: callvirt 0x0A000125  // Avalonia.Controls.ContentControl::set_Content
  IL_03D3: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_03D8: dup
  IL_03D9: dup
  IL_03DA: callvirt 0x0A0001A2  // Avalonia.Controls.ItemsControl::get_Items
  IL_03DF: newobj 0x0A00022D  // Avalonia.Controls.ComboBoxItem::.ctor
  IL_03E4: dup
  IL_03E5: stloc.s 14
  IL_03E7: dup
  IL_03E8: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_03ED: callvirt 0x0A0001A4  // Avalonia.Controls.ItemCollection::Add
  IL_03F2: pop
  IL_03F3: pop
  IL_03F4: ldloc.s 14
  IL_03F6: dup
  IL_03F7: ldstr 0x700038AC  // "核心书页"
  IL_03FC: callvirt 0x0A000125  // Avalonia.Controls.ContentControl::set_Content
  IL_0401: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_0406: dup
  IL_0407: callvirt 0x0A0001A2  // Avalonia.Controls.ItemsControl::get_Items
  IL_040C: newobj 0x0A00022D  // Avalonia.Controls.ComboBoxItem::.ctor
  IL_0411: dup
  IL_0412: stloc.s 15
  IL_0414: dup
  IL_0415: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_041A: callvirt 0x0A0001A4  // Avalonia.Controls.ItemCollection::Add
  IL_041F: pop
  IL_0420: pop
  IL_0421: ldloc.s 15
  IL_0423: dup
  IL_0424: ldstr 0x70002378  // "被动能力"
  IL_0429: callvirt 0x0A000125  // Avalonia.Controls.ContentControl::set_Content
  IL_042E: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_0433: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_0438: dup
  IL_0439: dup
  IL_043A: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_043F: newobj 0x0A00013B  // Avalonia.Controls.TextBox::.ctor
  IL_0444: dup
  IL_0445: stloc.s 16
  IL_0447: dup
  IL_0448: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_044D: callvirt 0x0A000130  // ::Add
  IL_0452: pop
  IL_0453: ldloc.s 16
  IL_0455: dup
  IL_0456: dup
  IL_0457: dup
  IL_0458: ldstr 0x7001939A  // "IdPrefix"
  IL_045D: callvirt 0x0A00013C  // Avalonia.StyledElement::set_Name
  IL_0462: stloc.s 7
  IL_0464: ldloc.0
  IL_0465: ldfld 0x0A00088A  // ::AvaloniaNameScope
  IL_046A: ldstr 0x7001939A  // "IdPrefix"
  IL_046F: ldloc.s 7
  IL_0471: callvirt 0x0A00013E  // Avalonia.Controls.INameScope::Register
  IL_0476: dup
  IL_0477: ldc.r8 0x1.e000000000000p+6
  IL_0480: callvirt 0x0A00011D  // Avalonia.Layout.Layoutable::set_Width
  IL_0485: ldstr 0x7001974C  // "前缀(可选)"
  IL_048A: callvirt 0x0A00013F  // Avalonia.Controls.TextBox::set_PlaceholderText
  IL_048F: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_0494: dup
  IL_0495: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_049A: newobj 0x0A000154  // Avalonia.Controls.Button::.ctor
  IL_049F: dup
  IL_04A0: stloc.s 17
  IL_04A2: dup
  IL_04A3: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_04A8: callvirt 0x0A000130  // ::Add
  IL_04AD: pop
  IL_04AE: ldloc.s 17
  IL_04B0: dup
  IL_04B1: dup
  IL_04B2: dup
  IL_04B3: ldstr 0x700193AC  // "GenId"
  IL_04B8: callvirt 0x0A00013C  // Avalonia.StyledElement::set_Name
  IL_04BD: stloc.s 7
  IL_04BF: ldloc.0
  IL_04C0: ldfld 0x0A00088A  // ::AvaloniaNameScope
  IL_04C5: ldstr 0x700193AC  // "GenId"
  IL_04CA: ldloc.s 7
  IL_04CC: callvirt 0x0A00013E  // Avalonia.Controls.INameScope::Register
  IL_04D1: dup
  IL_04D2: callvirt 0x0A000137  // Avalonia.StyledElement::get_Classes
  IL_04D7: ldstr 0x7000068A  // "primary"
  IL_04DC: callvirt 0x0A000138  // Avalonia.Controls.Classes::Add
  IL_04E1: dup
  IL_04E2: ldstr 0x7001975A  // "生成 ID"
  IL_04E7: callvirt 0x0A000125  // Avalonia.Controls.ContentControl::set_Content
  IL_04EC: ldloc.s 18
  IL_04EE: ldfld 0x0A000156  // Avalonia.Controls.Button::ClickEvent
  IL_04F3: ldloc.0
  IL_04F4: ldfld 0x0A000885  // ::RootObject
  IL_04F9: ldftn 0x06000BD0  // RuinaModStudio.Views.V10PanelWindow::GenId_Click
  IL_04FF: newobj 0x0A000157  // ::.ctor
  IL_0504: ldc.i4.5
  IL_0505: ldc.i4.0
  IL_0506: callvirt 0x0A000158  // Avalonia.Interactivity.Interactive::AddHandler
  IL_050B: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_0510: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_0515: dup
  IL_0516: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_051B: newobj 0x0A00013B  // Avalonia.Controls.TextBox::.ctor
  IL_0520: dup
  IL_0521: stloc.s 19
  IL_0523: dup
  IL_0524: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_0529: callvirt 0x0A000130  // ::Add
  IL_052E: pop
  IL_052F: ldloc.s 19
  IL_0531: dup
  IL_0532: dup
  IL_0533: dup
  IL_0534: ldstr 0x700193B8  // "IdResult"
  IL_0539: callvirt 0x0A00013C  // Avalonia.StyledElement::set_Name
  IL_053E: stloc.s 7
  IL_0540: ldloc.0
  IL_0541: ldfld 0x0A00088A  // ::AvaloniaNameScope
  IL_0546: ldstr 0x700193B8  // "IdResult"
  IL_054B: ldloc.s 7
  IL_054D: callvirt 0x0A00013E  // Avalonia.Controls.INameScope::Register
  IL_0552: dup
  IL_0553: ldc.i4.2
  IL_0554: call 0x0A00013A  // Avalonia.Controls.Grid::SetRow
  IL_0559: dup
  IL_055A: ldc.i4.1
  IL_055B: callvirt 0x0A000234  // Avalonia.Controls.TextBox::set_IsReadOnly
  IL_0560: dup
  IL_0561: ldloc.0
  IL_0562: castclass 0x010000F9  // Avalonia.Markup.Xaml.IUriContext
  IL_0567: callvirt 0x0A000235  // Avalonia.Markup.Xaml.IUriContext::get_BaseUri
  IL_056C: ldstr 0x700023E2  // "Consolas"
  IL_0571: newobj 0x0A000236  // Avalonia.Media.FontFamily::.ctor
  IL_0576: callvirt 0x0A000237  // Avalonia.Controls.Primitives.TemplatedControl::set_FontFamily
  IL_057B: dup
  IL_057C: ldc.r8 0x1.0000000000000p+4
  IL_0585: callvirt 0x0A0002DB  // Avalonia.Controls.Primitives.TemplatedControl::set_FontSize
  IL_058A: dup
  IL_058B: ldc.i4.1
  IL_058C: callvirt 0x0A0001C0  // Avalonia.Layout.Layoutable::set_VerticalAlignment
  IL_0591: ldstr 0x70019766  // "生成的 ID 显示在这里"
  IL_0596: callvirt 0x0A00013F  // Avalonia.Controls.TextBox::set_PlaceholderText
  IL_059B: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_05A0: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_05A5: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_05AA: dup
  IL_05AB: dup
  IL_05AC: callvirt 0x0A0001A2  // Avalonia.Controls.ItemsControl::get_Items
  IL_05B1: newobj 0x0A00088B  // Avalonia.Controls.TabItem::.ctor
  IL_05B6: dup
  IL_05B7: stloc.s 20
  IL_05B9: dup
  IL_05BA: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_05BF: callvirt 0x0A0001A4  // Avalonia.Controls.ItemCollection::Add
  IL_05C4: pop
  IL_05C5: pop
  IL_05C6: ldloc.s 20
  IL_05C8: dup
  IL_05C9: stloc.s 21
  IL_05CB: ldloc.0
  IL_05CC: ldloc.s 21
  IL_05CE: callvirt 0x0A000887  // ::PushParent
  IL_05D3: ldloc.s 21
  IL_05D5: dup
  IL_05D6: dup
  IL_05D7: ldstr 0x700193CA  // "BatchTab"
  IL_05DC: callvirt 0x0A00013C  // Avalonia.StyledElement::set_Name
  IL_05E1: stloc.s 7
  IL_05E3: ldloc.0
  IL_05E4: ldfld 0x0A00088A  // ::AvaloniaNameScope
  IL_05E9: ldstr 0x700193CA  // "BatchTab"
  IL_05EE: ldloc.s 7
  IL_05F0: callvirt 0x0A00013E  // Avalonia.Controls.INameScope::Register
  IL_05F5: dup
  IL_05F6: ldstr 0x70018F2A  // "批量编辑"
  IL_05FB: callvirt 0x0A000763  // Avalonia.Controls.Primitives.HeaderedContentControl::set_Header
  IL_0600: dup
  IL_0601: newobj 0x0A000124  // Avalonia.Controls.Grid::.ctor
  IL_0606: dup
  IL_0607: stloc.s 22
  IL_0609: dup
  IL_060A: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_060F: callvirt 0x0A000125  // Avalonia.Controls.ContentControl::set_Content
  IL_0614: pop
  IL_0615: ldloc.s 22
  IL_0617: dup
  IL_0618: stloc.3
  IL_0619: ldloc.0
  IL_061A: ldloc.3
  IL_061B: callvirt 0x0A000887  // ::PushParent
  IL_0620: ldloc.3
  IL_0621: dup
  IL_0622: ldc.r8 0x1.8000000000000p+3
  IL_062B: ldc.r8 0x1.8000000000000p+3
  IL_0634: ldc.r8 0x1.8000000000000p+3
  IL_063D: ldc.r8 0x1.8000000000000p+3
  IL_0646: newobj 0x0A000090  // Avalonia.Thickness::.ctor
  IL_064B: callvirt 0x0A000126  // Avalonia.Layout.Layoutable::set_Margin
  IL_0650: dup
  IL_0651: newobj 0x0A000127  // Avalonia.Controls.RowDefinitions::.ctor
  IL_0656: dup
  IL_0657: ldc.i4.6
  IL_0658: callvirt 0x0A000128  // ::set_Capacity
  IL_065D: dup
  IL_065E: ldc.r8 0x0.0p+0
  IL_0667: ldc.i4.0
  IL_0668: newobj 0x0A000129  // Avalonia.Controls.GridLength::.ctor
  IL_066D: newobj 0x0A00012A  // Avalonia.Controls.RowDefinition::.ctor
  IL_0672: callvirt 0x0A00012B  // ::Add
  IL_0677: dup
  IL_0678: ldc.r8 0x0.0p+0
  IL_0681: ldc.i4.0
  IL_0682: newobj 0x0A000129  // Avalonia.Controls.GridLength::.ctor
  IL_0687: newobj 0x0A00012A  // Avalonia.Controls.RowDefinition::.ctor
  IL_068C: callvirt 0x0A00012B  // ::Add
  IL_0691: dup
  IL_0692: ldc.r8 0x0.0p+0
  IL_069B: ldc.i4.0
  IL_069C: newobj 0x0A000129  // Avalonia.Controls.GridLength::.ctor
  IL_06A1: newobj 0x0A00012A  // Avalonia.Controls.RowDefinition::.ctor
  IL_06A6: callvirt 0x0A00012B  // ::Add
  IL_06AB: dup
  IL_06AC: ldc.r8 0x1.0000000000000p+0
  IL_06B5: ldc.i4.2
  IL_06B6: newobj 0x0A000129  // Avalonia.Controls.GridLength::.ctor
  IL_06BB: newobj 0x0A00012A  // Avalonia.Controls.RowDefinition::.ctor
  IL_06C0: callvirt 0x0A00012B  // ::Add
  IL_06C5: dup
  IL_06C6: ldc.r8 0x0.0p+0
  IL_06CF: ldc.i4.0
  IL_06D0: newobj 0x0A000129  // Avalonia.Controls.GridLength::.ctor
  IL_06D5: newobj 0x0A00012A  // Avalonia.Controls.RowDefinition::.ctor
  IL_06DA: callvirt 0x0A00012B  // ::Add
  IL_06DF: dup
  IL_06E0: ldc.r8 0x0.0p+0
  IL_06E9: ldc.i4.0
  IL_06EA: newobj 0x0A000129  // Avalonia.Controls.GridLength::.ctor
  IL_06EF: newobj 0x0A00012A  // Avalonia.Controls.RowDefinition::.ctor
  IL_06F4: callvirt 0x0A00012B  // ::Add
  IL_06F9: callvirt 0x0A00012C  // Avalonia.Controls.Grid::set_RowDefinitions
  IL_06FE: dup
  IL_06FF: ldc.r8 0x1.2000000000000p+3
  IL_0708: callvirt 0x0A00012D  // Avalonia.Controls.Grid::set_RowSpacing
  IL_070D: dup
  IL_070E: dup
  IL_070F: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_0714: newobj 0x0A000132  // Avalonia.Controls.TextBlock::.ctor
  IL_0719: dup
  IL_071A: stloc.s 23
  IL_071C: dup
  IL_071D: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_0722: callvirt 0x0A000130  // ::Add
  IL_0727: pop
  IL_0728: ldloc.s 23
  IL_072A: dup
  IL_072B: dup
  IL_072C: callvirt 0x0A000137  // Avalonia.StyledElement::get_Classes
  IL_0731: ldstr 0x700006A6  // "muted"
  IL_0736: callvirt 0x0A000138  // Avalonia.Controls.Classes::Add
  IL_073B: dup
  IL_073C: ldc.i4.1
  IL_073D: callvirt 0x0A000136  // Avalonia.Controls.TextBlock::set_TextWrapping
  IL_0742: ldstr 0x70019780  // "勾选条目后填写改动。名称中 {n} 代表原名，{id} 代表旧编号。数值为战斗书页或被动的费用、核心书页的体力。用 x 表示原值，如 (x+1)*2。留空不改。"
  IL_0747: callvirt 0x0A00010C  // Avalonia.Controls.TextBlock::set_Text
  IL_074C: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_0751: dup
  IL_0752: dup
  IL_0753: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_0758: newobj 0x0A000124  // Avalonia.Controls.Grid::.ctor
  IL_075D: dup
  IL_075E: stloc.s 24
  IL_0760: dup
  IL_0761: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_0766: callvirt 0x0A000130  // ::Add
  IL_076B: pop
  IL_076C: ldloc.s 24
  IL_076E: dup
  IL_076F: dup
  IL_0770: ldc.i4.1
  IL_0771: call 0x0A00013A  // Avalonia.Controls.Grid::SetRow
  IL_0776: dup
  IL_0777: newobj 0x0A000140  // Avalonia.Controls.ColumnDefinitions::.ctor
  IL_077C: dup
  IL_077D: ldc.i4.4
  IL_077E: callvirt 0x0A000141  // ::set_Capacity
  IL_0783: dup
  IL_0784: ldc.r8 0x1.0000000000000p+7
  IL_078D: ldc.i4.1
  IL_078E: newobj 0x0A000129  // Avalonia.Controls.GridLength::.ctor
  IL_0793: newobj 0x0A000142  // Avalonia.Controls.ColumnDefinition::.ctor
  IL_0798: callvirt 0x0A000143  // ::Add
  IL_079D: dup
  IL_079E: ldc.r8 0x1.0000000000000p+0
  IL_07A7: ldc.i4.2
  IL_07A8: newobj 0x0A000129  // Avalonia.Controls.GridLength::.ctor
  IL_07AD: newobj 0x0A000142  // Avalonia.Controls.ColumnDefinition::.ctor
  IL_07B2: callvirt 0x0A000143  // ::Add
  IL_07B7: dup
  IL_07B8: ldc.r8 0x1.0000000000000p+0
  IL_07C1: ldc.i4.2
  IL_07C2: newobj 0x0A000129  // Avalonia.Controls.GridLength::.ctor
  IL_07C7: newobj 0x0A000142  // Avalonia.Controls.ColumnDefinition::.ctor
  IL_07CC: callvirt 0x0A000143  // ::Add
  IL_07D1: dup
  IL_07D2: ldc.r8 0x1.f000000000000p+6
  IL_07DB: ldc.i4.1
  IL_07DC: newobj 0x0A000129  // Avalonia.Controls.GridLength::.ctor
  IL_07E1: newobj 0x0A000142  // Avalonia.Controls.ColumnDefinition::.ctor
  IL_07E6: callvirt 0x0A000143  // ::Add
  IL_07EB: callvirt 0x0A000144  // Avalonia.Controls.Grid::set_ColumnDefinitions
  IL_07F0: dup
  IL_07F1: ldc.r8 0x1.0000000000000p+3
  IL_07FA: callvirt 0x0A000145  // Avalonia.Controls.Grid::set_ColumnSpacing
  IL_07FF: dup
  IL_0800: dup
  IL_0801: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_0806: newobj 0x0A0001C1  // Avalonia.Controls.ComboBox::.ctor
  IL_080B: dup
  IL_080C: stloc.s 25
  IL_080E: dup
  IL_080F: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_0814: callvirt 0x0A000130  // ::Add
  IL_0819: pop
  IL_081A: ldloc.s 25
  IL_081C: dup
  IL_081D: dup
  IL_081E: dup
  IL_081F: ldstr 0x700193DC  // "BatchCategory"
  IL_0824: callvirt 0x0A00013C  // Avalonia.StyledElement::set_Name
  IL_0829: stloc.s 7
  IL_082B: ldloc.0
  IL_082C: ldfld 0x0A00088A  // ::AvaloniaNameScope
  IL_0831: ldstr 0x700193DC  // "BatchCategory"
  IL_0836: ldloc.s 7
  IL_0838: callvirt 0x0A00013E  // Avalonia.Controls.INameScope::Register
  IL_083D: dup
  IL_083E: ldc.i4.0
  IL_083F: callvirt 0x0A000187  // Avalonia.Controls.Primitives.SelectingItemsControl::set_SelectedIndex
  IL_0844: dup
  IL_0845: ldc.i4.0
  IL_0846: callvirt 0x0A000153  // Avalonia.Layout.Layoutable::set_HorizontalAlignment
  IL_084B: dup
  IL_084C: ldloc.s 26
  IL_084E: ldfld 0x0A0001C3  // Avalonia.Controls.Primitives.SelectingItemsControl::SelectionChangedEvent
  IL_0853: ldloc.0
  IL_0854: ldfld 0x0A000885  // ::RootObject
  IL_0859: ldftn 0x06000BEB  // RuinaModStudio.Views.V10PanelWindow::BatchCategory_SelectionChanged
  IL_085F: newobj 0x0A0001C4  // ::.ctor
  IL_0864: ldc.i4.5
  IL_0865: ldc.i4.0
  IL_0866: callvirt 0x2B000025  // Avalonia.Interactivity.Interactive::AddHandler
  IL_086B: dup
  IL_086C: dup
  IL_086D: callvirt 0x0A0001A2  // Avalonia.Controls.ItemsControl::get_Items
  IL_0872: newobj 0x0A00022D  // Avalonia.Controls.ComboBoxItem::.ctor
  IL_0877: dup
  IL_0878: stloc.s 27
  IL_087A: dup
  IL_087B: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_0880: callvirt 0x0A0001A4  // Avalonia.Controls.ItemCollection::Add
  IL_0885: pop
  IL_0886: pop
  IL_0887: ldloc.s 27
  IL_0889: dup
  IL_088A: ldstr 0x70002AEE  // "战斗书页"
  IL_088F: callvirt 0x0A000125  // Avalonia.Controls.ContentControl::set_Content
  IL_0894: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_0899: dup
  IL_089A: dup
  IL_089B: callvirt 0x0A0001A2  // Avalonia.Controls.ItemsControl::get_Items
  IL_08A0: newobj 0x0A00022D  // Avalonia.Controls.ComboBoxItem::.ctor
  IL_08A5: dup
  IL_08A6: stloc.s 28
  IL_08A8: dup
  IL_08A9: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_08AE: callvirt 0x0A0001A4  // Avalonia.Controls.ItemCollection::Add
  IL_08B3: pop
  IL_08B4: pop
  IL_08B5: ldloc.s 28
  IL_08B7: dup
  IL_08B8: ldstr 0x700038AC  // "核心书页"
  IL_08BD: callvirt 0x0A000125  // Avalonia.Controls.ContentControl::set_Content
  IL_08C2: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_08C7: dup
  IL_08C8: dup
  IL_08C9: callvirt 0x0A0001A2  // Avalonia.Controls.ItemsControl::get_Items
  IL_08CE: newobj 0x0A00022D  // Avalonia.Controls.ComboBoxItem::.ctor
  IL_08D3: dup
  IL_08D4: stloc.s 29
  IL_08D6: dup
  IL_08D7: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_08DC: callvirt 0x0A0001A4  // Avalonia.Controls.ItemCollection::Add
  IL_08E1: pop
  IL_08E2: pop
  IL_08E3: ldloc.s 29
  IL_08E5: dup
  IL_08E6: ldstr 0x70002378  // "被动能力"
  IL_08EB: callvirt 0x0A000125  // Avalonia.Controls.ContentControl::set_Content
  IL_08F0: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_08F5: dup
  IL_08F6: callvirt 0x0A0001A2  // Avalonia.Controls.ItemsControl::get_Items
  IL_08FB: newobj 0x0A00022D  // Avalonia.Controls.ComboBoxItem::.ctor
  IL_0900: dup
  IL_0901: stloc.s 30
  IL_0903: dup
  IL_0904: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_0909: callvirt 0x0A0001A4  // Avalonia.Controls.ItemCollection::Add
  IL_090E: pop
  IL_090F: pop
  IL_0910: ldloc.s 30
  IL_0912: dup
  IL_0913: ldstr 0x70003936  // "全部类型"
  IL_0918: callvirt 0x0A000125  // Avalonia.Controls.ContentControl::set_Content
  IL_091D: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_0922: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_0927: dup
  IL_0928: dup
  IL_0929: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_092E: newobj 0x0A00013B  // Avalonia.Controls.TextBox::.ctor
  IL_0933: dup
  IL_0934: stloc.s 31
  IL_0936: dup
  IL_0937: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_093C: callvirt 0x0A000130  // ::Add
  IL_0941: pop
  IL_0942: ldloc.s 31
  IL_0944: dup
  IL_0945: dup
  IL_0946: ldc.i4.1
  IL_0947: call 0x0A000146  // Avalonia.Controls.Grid::SetColumn
  IL_094C: dup
  IL_094D: dup
  IL_094E: ldstr 0x700193F8  // "BatchFilter"
  IL_0953: callvirt 0x0A00013C  // Avalonia.StyledElement::set_Name
  IL_0958: stloc.s 7
  IL_095A: ldloc.0
  IL_095B: ldfld 0x0A00088A  // ::AvaloniaNameScope
  IL_0960: ldstr 0x700193F8  // "BatchFilter"
  IL_0965: ldloc.s 7
  IL_0967: callvirt 0x0A00013E  // Avalonia.Controls.INameScope::Register
  IL_096C: dup
  IL_096D: ldstr 0x70019823  // "筛选名称或 ID"
  IL_0972: callvirt 0x0A00013F  // Avalonia.Controls.TextBox::set_PlaceholderText
  IL_0977: ldloc.s 32
  IL_0979: ldfld 0x0A00022F  // Avalonia.Controls.TextBox::TextChangedEvent
  IL_097E: ldloc.0
  IL_097F: ldfld 0x0A000885  // ::RootObject
  IL_0984: ldftn 0x06000BEC  // RuinaModStudio.Views.V10PanelWindow::BatchFilter_Changed
  IL_098A: newobj 0x0A000102  // ::.ctor
  IL_098F: ldc.i4.5
  IL_0990: ldc.i4.0
  IL_0991: callvirt 0x2B000038  // Avalonia.Interactivity.Interactive::AddHandler
  IL_0996: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_099B: dup
  IL_099C: dup
  IL_099D: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_09A2: newobj 0x0A00013B  // Avalonia.Controls.TextBox::.ctor
  IL_09A7: dup
  IL_09A8: stloc.s 33
  IL_09AA: dup
  IL_09AB: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_09B0: callvirt 0x0A000130  // ::Add
  IL_09B5: pop
  IL_09B6: ldloc.s 33
  IL_09B8: dup
  IL_09B9: dup
  IL_09BA: ldc.i4.2
  IL_09BB: call 0x0A000146  // Avalonia.Controls.Grid::SetColumn
  IL_09C0: dup
  IL_09C1: dup
  IL_09C2: ldstr 0x70019410  // "BatchNamePattern"
  IL_09C7: callvirt 0x0A00013C  // Avalonia.StyledElement::set_Name
  IL_09CC: stloc.s 7
  IL_09CE: ldloc.0
  IL_09CF: ldfld 0x0A00088A  // ::AvaloniaNameScope
  IL_09D4: ldstr 0x70019410  // "BatchNamePattern"
  IL_09D9: ldloc.s 7
  IL_09DB: callvirt 0x0A00013E  // Avalonia.Controls.INameScope::Register
  IL_09E0: ldstr 0x70019835  // "新名 {n}"
  IL_09E5: callvirt 0x0A00013F  // Avalonia.Controls.TextBox::set_PlaceholderText
  IL_09EA: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_09EF: dup
  IL_09F0: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_09F5: newobj 0x0A0001C1  // Avalonia.Controls.ComboBox::.ctor
  IL_09FA: dup
  IL_09FB: stloc.s 34
  IL_09FD: dup
  IL_09FE: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_0A03: callvirt 0x0A000130  // ::Add
  IL_0A08: pop
  IL_0A09: ldloc.s 34
  IL_0A0B: dup
  IL_0A0C: dup
  IL_0A0D: ldc.i4.3
  IL_0A0E: call 0x0A000146  // Avalonia.Controls.Grid::SetColumn
  IL_0A13: dup
  IL_0A14: dup
  IL_0A15: ldstr 0x70019432  // "BatchRarity"
  IL_0A1A: callvirt 0x0A00013C  // Avalonia.StyledElement::set_Name
  IL_0A1F: stloc.s 7
  IL_0A21: ldloc.0
  IL_0A22: ldfld 0x0A00088A  // ::AvaloniaNameScope
  IL_0A27: ldstr 0x70019432  // "BatchRarity"
  IL_0A2C: ldloc.s 7
  IL_0A2E: callvirt 0x0A00013E  // Avalonia.Controls.INameScope::Register
  IL_0A33: dup
  IL_0A34: ldc.i4.0
  IL_0A35: callvirt 0x0A000187  // Avalonia.Controls.Primitives.SelectingItemsControl::set_SelectedIndex
  IL_0A3A: dup
  IL_0A3B: ldc.i4.0
  IL_0A3C: callvirt 0x0A000153  // Avalonia.Layout.Layoutable::set_HorizontalAlignment
  IL_0A41: dup
  IL_0A42: dup
  IL_0A43: callvirt 0x0A0001A2  // Avalonia.Controls.ItemsControl::get_Items
  IL_0A48: newobj 0x0A00022D  // Avalonia.Controls.ComboBoxItem::.ctor
  IL_0A4D: dup
  IL_0A4E: stloc.s 35
  IL_0A50: dup
  IL_0A51: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_0A56: callvirt 0x0A0001A4  // Avalonia.Controls.ItemCollection::Add
  IL_0A5B: pop
  IL_0A5C: pop
  IL_0A5D: ldloc.s 35
  IL_0A5F: dup
  IL_0A60: ldstr 0x70019843  // "保留稀有度"
  IL_0A65: callvirt 0x0A000125  // Avalonia.Controls.ContentControl::set_Content
  IL_0A6A: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_0A6F: dup
  IL_0A70: dup
  IL_0A71: callvirt 0x0A0001A2  // Avalonia.Controls.ItemsControl::get_Items
  IL_0A76: newobj 0x0A00022D  // Avalonia.Controls.ComboBoxItem::.ctor
  IL_0A7B: dup
  IL_0A7C: stloc.s 36
  IL_0A7E: dup
  IL_0A7F: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_0A84: callvirt 0x0A0001A4  // Avalonia.Controls.ItemCollection::Add
  IL_0A89: pop
  IL_0A8A: pop
  IL_0A8B: ldloc.s 36
  IL_0A8D: dup
  IL_0A8E: dup
  IL_0A8F: ldstr 0x700049C0  // "平装"
  IL_0A94: callvirt 0x0A000125  // Avalonia.Controls.ContentControl::set_Content
  IL_0A99: ldstr 0x7000C723  // "Common"
  IL_0A9E: callvirt 0x0A00024E  // Avalonia.Controls.Control::set_Tag
  IL_0AA3: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_0AA8: dup
  IL_0AA9: dup
  IL_0AAA: callvirt 0x0A0001A2  // Avalonia.Controls.ItemsControl::get_Items
  IL_0AAF: newobj 0x0A00022D  // Avalonia.Controls.ComboBoxItem::.ctor
  IL_0AB4: dup
  IL_0AB5: stloc.s 37
  IL_0AB7: dup
  IL_0AB8: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_0ABD: callvirt 0x0A0001A4  // Avalonia.Controls.ItemCollection::Add
  IL_0AC2: pop
  IL_0AC3: pop
  IL_0AC4: ldloc.s 37
  IL_0AC6: dup
  IL_0AC7: dup
  IL_0AC8: ldstr 0x700049AE  // "精装"
  IL_0ACD: callvirt 0x0A000125  // Avalonia.Controls.ContentControl::set_Content
  IL_0AD2: ldstr 0x70004984  // "Uncommon"
  IL_0AD7: callvirt 0x0A00024E  // Avalonia.Controls.Control::set_Tag
  IL_0ADC: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_0AE1: dup
  IL_0AE2: dup
  IL_0AE3: callvirt 0x0A0001A2  // Avalonia.Controls.ItemsControl::get_Items
  IL_0AE8: newobj 0x0A00022D  // Avalonia.Controls.ComboBoxItem::.ctor
  IL_0AED: dup
  IL_0AEE: stloc.s 38
  IL_0AF0: dup
  IL_0AF1: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_0AF6: callvirt 0x0A0001A4  // Avalonia.Controls.ItemCollection::Add
  IL_0AFB: pop
  IL_0AFC: pop
  IL_0AFD: ldloc.s 38
  IL_0AFF: dup
  IL_0B00: dup
  IL_0B01: ldstr 0x700049B4  // "限定"
  IL_0B06: callvirt 0x0A000125  // Avalonia.Controls.ContentControl::set_Content
  IL_0B0B: ldstr 0x70004996  // "Rare"
  IL_0B10: callvirt 0x0A00024E  // Avalonia.Controls.Control::set_Tag
  IL_0B15: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_0B1A: dup
  IL_0B1B: callvirt 0x0A0001A2  // Avalonia.Controls.ItemsControl::get_Items
  IL_0B20: newobj 0x0A00022D  // Avalonia.Controls.ComboBoxItem::.ctor
  IL_0B25: dup
  IL_0B26: stloc.s 39
  IL_0B28: dup
  IL_0B29: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_0B2E: callvirt 0x0A0001A4  // Avalonia.Controls.ItemCollection::Add
  IL_0B33: pop
  IL_0B34: pop
  IL_0B35: ldloc.s 39
  IL_0B37: dup
  IL_0B38: dup
  IL_0B39: ldstr 0x700049BA  // "艺术"
  IL_0B3E: callvirt 0x0A000125  // Avalonia.Controls.ContentControl::set_Content
  IL_0B43: ldstr 0x700049A0  // "Unique"
  IL_0B48: callvirt 0x0A00024E  // Avalonia.Controls.Control::set_Tag
  IL_0B4D: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_0B52: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_0B57: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_0B5C: dup
  IL_0B5D: dup
  IL_0B5E: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_0B63: newobj 0x0A000124  // Avalonia.Controls.Grid::.ctor
  IL_0B68: dup
  IL_0B69: stloc.s 40
  IL_0B6B: dup
  IL_0B6C: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_0B71: callvirt 0x0A000130  // ::Add
  IL_0B76: pop
  IL_0B77: ldloc.s 40
  IL_0B79: dup
  IL_0B7A: dup
  IL_0B7B: ldc.i4.2
  IL_0B7C: call 0x0A00013A  // Avalonia.Controls.Grid::SetRow
  IL_0B81: dup
  IL_0B82: newobj 0x0A000140  // Avalonia.Controls.ColumnDefinitions::.ctor
  IL_0B87: dup
  IL_0B88: ldc.i4.4
  IL_0B89: callvirt 0x0A000141  // ::set_Capacity
  IL_0B8E: dup
  IL_0B8F: ldc.r8 0x1.0000000000000p+0
  IL_0B98: ldc.i4.2
  IL_0B99: newobj 0x0A000129  // Avalonia.Controls.GridLength::.ctor
  IL_0B9E: newobj 0x0A000142  // Avalonia.Controls.ColumnDefinition::.ctor
  IL_0BA3: callvirt 0x0A000143  // ::Add
  IL_0BA8: dup
  IL_0BA9: ldc.r8 0x1.0000000000000p+0
  IL_0BB2: ldc.i4.2
  IL_0BB3: newobj 0x0A000129  // Avalonia.Controls.GridLength::.ctor
  IL_0BB8: newobj 0x0A000142  // Avalonia.Controls.ColumnDefinition::.ctor
  IL_0BBD: callvirt 0x0A000143  // ::Add
  IL_0BC2: dup
  IL_0BC3: ldc.r8 0x0.0p+0
  IL_0BCC: ldc.i4.0
  IL_0BCD: newobj 0x0A000129  // Avalonia.Controls.GridLength::.ctor
  IL_0BD2: newobj 0x0A000142  // Avalonia.Controls.ColumnDefinition::.ctor
  IL_0BD7: callvirt 0x0A000143  // ::Add
  IL_0BDC: dup
  IL_0BDD: ldc.r8 0x0.0p+0
  IL_0BE6: ldc.i4.0
  IL_0BE7: newobj 0x0A000129  // Avalonia.Controls.GridLength::.ctor
  IL_0BEC: newobj 0x0A000142  // Avalonia.Controls.ColumnDefinition::.ctor
  IL_0BF1: callvirt 0x0A000143  // ::Add
  IL_0BF6: callvirt 0x0A000144  // Avalonia.Controls.Grid::set_ColumnDefinitions
  IL_0BFB: dup
  IL_0BFC: ldc.r8 0x1.0000000000000p+3
  IL_0C05: callvirt 0x0A000145  // Avalonia.Controls.Grid::set_ColumnSpacing
  IL_0C0A: dup
  IL_0C0B: dup
  IL_0C0C: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_0C11: newobj 0x0A00013B  // Avalonia.Controls.TextBox::.ctor
  IL_0C16: dup
  IL_0C17: stloc.s 41
  IL_0C19: dup
  IL_0C1A: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_0C1F: callvirt 0x0A000130  // ::Add
  IL_0C24: pop
  IL_0C25: ldloc.s 41
  IL_0C27: dup
  IL_0C28: dup
  IL_0C29: dup
  IL_0C2A: ldstr 0x7001944A  // "BatchFormula"
  IL_0C2F: callvirt 0x0A00013C  // Avalonia.StyledElement::set_Name
  IL_0C34: stloc.s 7
  IL_0C36: ldloc.0
  IL_0C37: ldfld 0x0A00088A  // ::AvaloniaNameScope
  IL_0C3C: ldstr 0x7001944A  // "BatchFormula"
  IL_0C41: ldloc.s 7
  IL_0C43: callvirt 0x0A00013E  // Avalonia.Controls.INameScope::Register
  IL_0C48: ldstr 0x7001984F  // "数值公式，如 x+1"
  IL_0C4D: callvirt 0x0A00013F  // Avalonia.Controls.TextBox::set_PlaceholderText
  IL_0C52: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_0C57: dup
  IL_0C58: dup
  IL_0C59: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_0C5E: newobj 0x0A00013B  // Avalonia.Controls.TextBox::.ctor
  IL_0C63: dup
  IL_0C64: stloc.s 42
  IL_0C66: dup
  IL_0C67: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_0C6C: callvirt 0x0A000130  // ::Add
  IL_0C71: pop
  IL_0C72: ldloc.s 42
  IL_0C74: dup
  IL_0C75: dup
  IL_0C76: ldc.i4.1
  IL_0C77: call 0x0A000146  // Avalonia.Controls.Grid::SetColumn
  IL_0C7C: dup
  IL_0C7D: dup
  IL_0C7E: ldstr 0x70019464  // "BatchFirstId"
  IL_0C83: callvirt 0x0A00013C  // Avalonia.StyledElement::set_Name
  IL_0C88: stloc.s 7
  IL_0C8A: ldloc.0
  IL_0C8B: ldfld 0x0A00088A  // ::AvaloniaNameScope
  IL_0C90: ldstr 0x70019464  // "BatchFirstId"
  IL_0C95: ldloc.s 7
  IL_0C97: callvirt 0x0A00013E  // Avalonia.Controls.INameScope::Register
  IL_0C9C: dup
  IL_0C9D: ldstr 0x70019865  // "起始新 ID（战斗书页、被动）"
  IL_0CA2: callvirt 0x0A00013F  // Avalonia.Controls.TextBox::set_PlaceholderText
  IL_0CA7: ldstr 0x70019885  // "按勾选结果依次分配正整数。遇到占用将取消整批。"
  IL_0CAC: call 0x0A00014B  // Avalonia.Controls.ToolTip::SetTip
  IL_0CB1: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_0CB6: dup
  IL_0CB7: dup
  IL_0CB8: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_0CBD: newobj 0x0A000154  // Avalonia.Controls.Button::.ctor
  IL_0CC2: dup
  IL_0CC3: stloc.s 43
  IL_0CC5: dup
  IL_0CC6: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_0CCB: callvirt 0x0A000130  // ::Add
  IL_0CD0: pop
  IL_0CD1: ldloc.s 43
  IL_0CD3: dup
  IL_0CD4: dup
  IL_0CD5: ldc.i4.2
  IL_0CD6: call 0x0A000146  // Avalonia.Controls.Grid::SetColumn
  IL_0CDB: dup
  IL_0CDC: ldstr 0x700198B5  // "全选结果"
  IL_0CE1: callvirt 0x0A000125  // Avalonia.Controls.ContentControl::set_Content
  IL_0CE6: ldloc.s 18
  IL_0CE8: ldfld 0x0A000156  // Avalonia.Controls.Button::ClickEvent
  IL_0CED: ldloc.0
  IL_0CEE: ldfld 0x0A000885  // ::RootObject
  IL_0CF3: ldftn 0x06000BEF  // RuinaModStudio.Views.V10PanelWindow::BatchSelect_Click
  IL_0CF9: newobj 0x0A000157  // ::.ctor
  IL_0CFE: ldc.i4.5
  IL_0CFF: ldc.i4.0
  IL_0D00: callvirt 0x0A000158  // Avalonia.Interactivity.Interactive::AddHandler
  IL_0D05: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_0D0A: dup
  IL_0D0B: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_0D10: newobj 0x0A000154  // Avalonia.Controls.Button::.ctor
  IL_0D15: dup
  IL_0D16: stloc.s 44
  IL_0D18: dup
  IL_0D19: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_0D1E: callvirt 0x0A000130  // ::Add
  IL_0D23: pop
  IL_0D24: ldloc.s 44
  IL_0D26: dup
  IL_0D27: dup
  IL_0D28: ldc.i4.3
  IL_0D29: call 0x0A000146  // Avalonia.Controls.Grid::SetColumn
  IL_0D2E: dup
  IL_0D2F: ldstr 0x700198BF  // "取消全选"
  IL_0D34: callvirt 0x0A000125  // Avalonia.Controls.ContentControl::set_Content
  IL_0D39: ldloc.s 18
  IL_0D3B: ldfld 0x0A000156  // Avalonia.Controls.Button::ClickEvent
  IL_0D40: ldloc.0
  IL_0D41: ldfld 0x0A000885  // ::RootObject
  IL_0D46: ldftn 0x06000BF0  // RuinaModStudio.Views.V10PanelWindow::BatchClear_Click
  IL_0D4C: newobj 0x0A000157  // ::.ctor
  IL_0D51: ldc.i4.5
  IL_0D52: ldc.i4.0
  IL_0D53: callvirt 0x0A000158  // Avalonia.Interactivity.Interactive::AddHandler
  IL_0D58: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_0D5D: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_0D62: dup
  IL_0D63: dup
  IL_0D64: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_0D69: newobj 0x0A0001C2  // Avalonia.Controls.ListBox::.ctor
  IL_0D6E: dup
  IL_0D6F: stloc.s 45
  IL_0D71: dup
  IL_0D72: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_0D77: callvirt 0x0A000130  // ::Add
  IL_0D7C: pop
  IL_0D7D: ldloc.s 45
  IL_0D7F: dup
  IL_0D80: stloc.s 46
  IL_0D82: ldloc.0
  IL_0D83: ldloc.s 46
  IL_0D85: callvirt 0x0A000887  // ::PushParent
  IL_0D8A: ldloc.s 46
  IL_0D8C: dup
  IL_0D8D: dup
  IL_0D8E: ldstr 0x7001947E  // "BatchGrid"
  IL_0D93: callvirt 0x0A00013C  // Avalonia.StyledElement::set_Name
  IL_0D98: stloc.s 7
  IL_0D9A: ldloc.0
  IL_0D9B: ldfld 0x0A00088A  // ::AvaloniaNameScope
  IL_0DA0: ldstr 0x7001947E  // "BatchGrid"
  IL_0DA5: ldloc.s 7
  IL_0DA7: callvirt 0x0A00013E  // Avalonia.Controls.INameScope::Register
  IL_0DAC: dup
  IL_0DAD: ldc.i4.3
  IL_0DAE: call 0x0A00013A  // Avalonia.Controls.Grid::SetRow
  IL_0DB3: dup
  IL_0DB4: ldsfld 0x0A000093  // Avalonia.Controls.Primitives.TemplatedControl::BorderBrushProperty
  IL_0DB9: ldstr 0x700004B6  // "PanelBorderBrush"
  IL_0DBE: newobj 0x0A000089  // Avalonia.Markup.Xaml.MarkupExtensions.DynamicResourceExtension::.ctor
  IL_0DC3: dup
  IL_0DC4: pop
  IL_0DC5: ldloc.0
  IL_0DC6: ldloc.0
  IL_0DC7: ldsfld 0x0A000093  // Avalonia.Controls.Primitives.TemplatedControl::BorderBrushProperty
  IL_0DCC: stfld 0x0A000888  // ::ProvideTargetProperty
  IL_0DD1: callvirt 0x0A00008B  // Avalonia.Markup.Xaml.MarkupExtensions.DynamicResourceExtension::ProvideValue
  IL_0DD6: ldloc.0
  IL_0DD7: ldnull
  IL_0DD8: stfld 0x0A000888  // ::ProvideTargetProperty
  IL_0DDD: callvirt 0x0A000122  // Avalonia.AvaloniaObject::Bind
  IL_0DE2: pop
  IL_0DE3: dup
  IL_0DE4: ldc.r8 0x1.0000000000000p+0
  IL_0DED: ldc.r8 0x1.0000000000000p+0
  IL_0DF6: ldc.r8 0x1.0000000000000p+0
  IL_0DFF: ldc.r8 0x1.0000000000000p+0
  IL_0E08: newobj 0x0A000090  // Avalonia.Thickness::.ctor
  IL_0E0D: callvirt 0x0A0001C6  // Avalonia.Controls.Primitives.TemplatedControl::set_BorderThickness
  IL_0E12: dup
  IL_0E13: ldc.r8 0x1.0000000000000p+3
  IL_0E1C: ldc.r8 0x1.0000000000000p+3
  IL_0E25: ldc.r8 0x1.0000000000000p+3
  IL_0E2E: ldc.r8 0x1.0000000000000p+3
  IL_0E37: newobj 0x0A000095  // Avalonia.CornerRadius::.ctor
  IL_0E3C: callvirt 0x0A000230  // Avalonia.Controls.Primitives.TemplatedControl::set_CornerRadius
  IL_0E41: dup
  IL_0E42: ldc.i4.0
  IL_0E43: call 0x0A000231  // Avalonia.Controls.ScrollViewer::SetHorizontalScrollBarVisibility
  IL_0E48: dup
  IL_0E49: callvirt 0x0A0001BA  // Avalonia.StyledElement::get_Styles
  IL_0E4E: newobj 0x0A000082  // Avalonia.Styling.Style::.ctor
  IL_0E53: dup
  IL_0E54: dup
  IL_0E55: ldnull
  IL_0E56: ldtoken 0x01000051  // Avalonia.Controls.ListBoxItem
  IL_0E5B: call 0x0A000083  // System.Type::GetTypeFromHandle
  IL_0E60: call 0x0A000084  // Avalonia.Styling.Selectors::OfType
  IL_0E65: callvirt 0x0A000085  // Avalonia.Styling.Style::set_Selector
  IL_0E6A: dup
  IL_0E6B: newobj 0x0A000086  // Avalonia.Styling.Setter::.ctor
  IL_0E70: dup
  IL_0E71: dup
  IL_0E72: ldsfld 0x0A00009D  // Avalonia.Controls.ContentControl::HorizontalContentAlignmentProperty
  IL_0E77: callvirt 0x0A000088  // Avalonia.Styling.Setter::set_Property
  IL_0E7C: ldc.i4.0
  IL_0E7D: box 0x01000046  // Avalonia.Layout.HorizontalAlignment
  IL_0E82: callvirt 0x0A00008C  // Avalonia.Styling.Setter::set_Value
  IL_0E87: callvirt 0x0A00008E  // Avalonia.Styling.StyleBase::Add
  IL_0E8C: newobj 0x0A000086  // Avalonia.Styling.Setter::.ctor
  IL_0E91: dup
  IL_0E92: dup
  IL_0E93: ldsfld 0x0A00008F  // Avalonia.Controls.Primitives.TemplatedControl::PaddingProperty
  IL_0E98: callvirt 0x0A000088  // Avalonia.Styling.Setter::set_Property
  IL_0E9D: ldc.r8 0x1.0000000000000p+3
  IL_0EA6: ldc.r8 0x1.0000000000000p+2
  IL_0EAF: ldc.r8 0x1.0000000000000p+3
  IL_0EB8: ldc.r8 0x1.0000000000000p+2
  IL_0EC1: newobj 0x0A000090  // Avalonia.Thickness::.ctor
  IL_0EC6: box 0x0100001F  // Avalonia.Thickness
  IL_0ECB: callvirt 0x0A00008C  // Avalonia.Styling.Setter::set_Value
  IL_0ED0: callvirt 0x0A00008E  // Avalonia.Styling.StyleBase::Add
  IL_0ED5: callvirt 0x0A00007F  // Avalonia.Styling.Styles::Add
  IL_0EDA: dup
  IL_0EDB: newobj 0x0A0001C7  // Avalonia.Markup.Xaml.Templates.DataTemplate::.ctor
  IL_0EE0: dup
  IL_0EE1: stloc.s 47
  IL_0EE3: ldloc.0
  IL_0EE4: ldloc.s 47
  IL_0EE6: callvirt 0x0A000887  // ::PushParent
  IL_0EEB: ldloc.s 47
  IL_0EED: dup
  IL_0EEE: ldtoken 0x0200029D  // RuinaModStudio.Views.BatchRow
  IL_0EF3: call 0x0A000083  // System.Type::GetTypeFromHandle
  IL_0EF8: callvirt 0x0A0001C8  // Avalonia.Markup.Xaml.Templates.DataTemplate::set_DataType
  IL_0EFD: ldftn 0x06000C36  // ________::Build_1
  IL_0F03: ldloc.0
  IL_0F04: call 0x2B000026  // Avalonia.Markup.Xaml.XamlIl.Runtime.XamlIlRuntimeHelpers::DeferredTransformationFactoryV3
  IL_0F09: callvirt 0x0A0001C9  // Avalonia.Markup.Xaml.Templates.DataTemplate::set_Content
  IL_0F0E: ldloc.0
  IL_0F0F: callvirt 0x0A00088C  // ::PopParent
  IL_0F14: callvirt 0x0A0001CA  // Avalonia.Controls.ItemsControl::set_ItemTemplate
  IL_0F19: pop
  IL_0F1A: ldloc.0
  IL_0F1B: callvirt 0x0A00088C  // ::PopParent
  IL_0F20: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_0F25: dup
  IL_0F26: dup
  IL_0F27: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_0F2C: newobj 0x0A000132  // Avalonia.Controls.TextBlock::.ctor
  IL_0F31: dup
  IL_0F32: stloc.s 48
  IL_0F34: dup
  IL_0F35: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_0F3A: callvirt 0x0A000130  // ::Add
  IL_0F3F: pop
  IL_0F40: ldloc.s 48
  IL_0F42: dup
  IL_0F43: dup
  IL_0F44: ldc.i4.4
  IL_0F45: call 0x0A00013A  // Avalonia.Controls.Grid::SetRow
  IL_0F4A: dup
  IL_0F4B: dup
  IL_0F4C: ldstr 0x70019492  // "BatchStatus"
  IL_0F51: callvirt 0x0A00013C  // Avalonia.StyledElement::set_Name
  IL_0F56: stloc.s 7
  IL_0F58: ldloc.0
  IL_0F59: ldfld 0x0A00088A  // ::AvaloniaNameScope
  IL_0F5E: ldstr 0x70019492  // "BatchStatus"
  IL_0F63: ldloc.s 7
  IL_0F65: callvirt 0x0A00013E  // Avalonia.Controls.INameScope::Register
  IL_0F6A: dup
  IL_0F6B: ldc.i4.1
  IL_0F6C: callvirt 0x0A000136  // Avalonia.Controls.TextBlock::set_TextWrapping
  IL_0F71: callvirt 0x0A000137  // Avalonia.StyledElement::get_Classes
  IL_0F76: ldstr 0x700006A6  // "muted"
  IL_0F7B: callvirt 0x0A000138  // Avalonia.Controls.Classes::Add
  IL_0F80: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_0F85: dup
  IL_0F86: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_0F8B: newobj 0x0A00029A  // Avalonia.Controls.WrapPanel::.ctor
  IL_0F90: dup
  IL_0F91: stloc.s 49
  IL_0F93: dup
  IL_0F94: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_0F99: callvirt 0x0A000130  // ::Add
  IL_0F9E: pop
  IL_0F9F: ldloc.s 49
  IL_0FA1: dup
  IL_0FA2: dup
  IL_0FA3: ldc.i4.5
  IL_0FA4: call 0x0A00013A  // Avalonia.Controls.Grid::SetRow
  IL_0FA9: dup
  IL_0FAA: ldc.i4.3
  IL_0FAB: callvirt 0x0A000153  // Avalonia.Layout.Layoutable::set_HorizontalAlignment
  IL_0FB0: dup
  IL_0FB1: dup
  IL_0FB2: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_0FB7: newobj 0x0A000154  // Avalonia.Controls.Button::.ctor
  IL_0FBC: dup
  IL_0FBD: stloc.s 50
  IL_0FBF: dup
  IL_0FC0: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_0FC5: callvirt 0x0A000130  // ::Add
  IL_0FCA: pop
  IL_0FCB: ldloc.s 50
  IL_0FCD: dup
  IL_0FCE: dup
  IL_0FCF: ldstr 0x700198C9  // "保存任务 CSV"
  IL_0FD4: callvirt 0x0A000125  // Avalonia.Controls.ContentControl::set_Content
  IL_0FD9: dup
  IL_0FDA: ldloc.s 18
  IL_0FDC: ldfld 0x0A000156  // Avalonia.Controls.Button::ClickEvent
  IL_0FE1: ldloc.0
  IL_0FE2: ldfld 0x0A000885  // ::RootObject
  IL_0FE7: ldftn 0x06000BF6  // RuinaModStudio.Views.V10PanelWindow::SaveBatch_Click
  IL_0FED: newobj 0x0A000157  // ::.ctor
  IL_0FF2: ldc.i4.5
  IL_0FF3: ldc.i4.0
  IL_0FF4: callvirt 0x0A000158  // Avalonia.Interactivity.Interactive::AddHandler
  IL_0FF9: ldc.r8 0x0.0p+0
  IL_1002: ldc.r8 0x0.0p+0
  IL_100B: ldc.r8 0x1.0000000000000p+3
  IL_1014: ldc.r8 0x1.4000000000000p+2
  IL_101D: newobj 0x0A000090  // Avalonia.Thickness::.ctor
  IL_1022: callvirt 0x0A000126  // Avalonia.Layout.Layoutable::set_Margin
  IL_1027: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_102C: dup
  IL_102D: dup
  IL_102E: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_1033: newobj 0x0A000154  // Avalonia.Controls.Button::.ctor
  IL_1038: dup
  IL_1039: stloc.s 51
  IL_103B: dup
  IL_103C: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_1041: callvirt 0x0A000130  // ::Add
  IL_1046: pop
  IL_1047: ldloc.s 51
  IL_1049: dup
  IL_104A: dup
  IL_104B: ldstr 0x700198DB  // "导入 CSV / XLSX"
  IL_1050: callvirt 0x0A000125  // Avalonia.Controls.ContentControl::set_Content
  IL_1055: dup
  IL_1056: ldloc.s 18
  IL_1058: ldfld 0x0A000156  // Avalonia.Controls.Button::ClickEvent
  IL_105D: ldloc.0
  IL_105E: ldfld 0x0A000885  // ::RootObject
  IL_1063: ldftn 0x06000BF5  // RuinaModStudio.Views.V10PanelWindow::LoadBatch_Click
  IL_1069: newobj 0x0A000157  // ::.ctor
  IL_106E: ldc.i4.5
  IL_106F: ldc.i4.0
  IL_1070: callvirt 0x0A000158  // Avalonia.Interactivity.Interactive::AddHandler
  IL_1075: ldc.r8 0x0.0p+0
  IL_107E: ldc.r8 0x0.0p+0
  IL_1087: ldc.r8 0x1.0000000000000p+3
  IL_1090: ldc.r8 0x1.4000000000000p+2
  IL_1099: newobj 0x0A000090  // Avalonia.Thickness::.ctor
  IL_109E: callvirt 0x0A000126  // Avalonia.Layout.Layoutable::set_Margin
  IL_10A3: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_10A8: dup
  IL_10A9: dup
  IL_10AA: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_10AF: newobj 0x0A000154  // Avalonia.Controls.Button::.ctor
  IL_10B4: dup
  IL_10B5: stloc.s 52
  IL_10B7: dup
  IL_10B8: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_10BD: callvirt 0x0A000130  // ::Add
  IL_10C2: pop
  IL_10C3: ldloc.s 52
  IL_10C5: dup
  IL_10C6: dup
  IL_10C7: dup
  IL_10C8: ldstr 0x700194AA  // "PreviewBatch"
  IL_10CD: callvirt 0x0A00013C  // Avalonia.StyledElement::set_Name
  IL_10D2: stloc.s 7
  IL_10D4: ldloc.0
  IL_10D5: ldfld 0x0A00088A  // ::AvaloniaNameScope
  IL_10DA: ldstr 0x700194AA  // "PreviewBatch"
  IL_10DF: ldloc.s 7
  IL_10E1: callvirt 0x0A00013E  // Avalonia.Controls.INameScope::Register
  IL_10E6: dup
  IL_10E7: ldstr 0x700198F7  // "预览改动"
  IL_10EC: callvirt 0x0A000125  // Avalonia.Controls.ContentControl::set_Content
  IL_10F1: dup
  IL_10F2: ldloc.s 18
  IL_10F4: ldfld 0x0A000156  // Avalonia.Controls.Button::ClickEvent
  IL_10F9: ldloc.0
  IL_10FA: ldfld 0x0A000885  // ::RootObject
  IL_10FF: ldftn 0x06000BF3  // RuinaModStudio.Views.V10PanelWindow::PreviewBatch_Click
  IL_1105: newobj 0x0A000157  // ::.ctor
  IL_110A: ldc.i4.5
  IL_110B: ldc.i4.0
  IL_110C: callvirt 0x0A000158  // Avalonia.Interactivity.Interactive::AddHandler
  IL_1111: ldc.r8 0x0.0p+0
  IL_111A: ldc.r8 0x0.0p+0
  IL_1123: ldc.r8 0x1.0000000000000p+3
  IL_112C: ldc.r8 0x1.4000000000000p+2
  IL_1135: newobj 0x0A000090  // Avalonia.Thickness::.ctor
  IL_113A: callvirt 0x0A000126  // Avalonia.Layout.Layoutable::set_Margin
  IL_113F: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_1144: dup
  IL_1145: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_114A: newobj 0x0A000154  // Avalonia.Controls.Button::.ctor
  IL_114F: dup
  IL_1150: stloc.s 53
  IL_1152: dup
  IL_1153: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_1158: callvirt 0x0A000130  // ::Add
  IL_115D: pop
  IL_115E: ldloc.s 53
  IL_1160: dup
  IL_1161: dup
  IL_1162: dup
  IL_1163: ldstr 0x700194C4  // "ApplyBatch"
  IL_1168: callvirt 0x0A00013C  // Avalonia.StyledElement::set_Name
  IL_116D: stloc.s 7
  IL_116F: ldloc.0
  IL_1170: ldfld 0x0A00088A  // ::AvaloniaNameScope
  IL_1175: ldstr 0x700194C4  // "ApplyBatch"
  IL_117A: ldloc.s 7
  IL_117C: callvirt 0x0A00013E  // Avalonia.Controls.INameScope::Register
  IL_1181: dup
  IL_1182: callvirt 0x0A000137  // Avalonia.StyledElement::get_Classes
  IL_1187: ldstr 0x7000068A  // "primary"
  IL_118C: callvirt 0x0A000138  // Avalonia.Controls.Classes::Add
  IL_1191: dup
  IL_1192: ldstr 0x70019901  // "预览并提交"
  IL_1197: callvirt 0x0A000125  // Avalonia.Controls.ContentControl::set_Content
  IL_119C: dup
  IL_119D: ldloc.s 18
  IL_119F: ldfld 0x0A000156  // Avalonia.Controls.Button::ClickEvent
  IL_11A4: ldloc.0
  IL_11A5: ldfld 0x0A000885  // ::RootObject
  IL_11AA: ldftn 0x06000BF4  // RuinaModStudio.Views.V10PanelWindow::ApplyBatch_Click
  IL_11B0: newobj 0x0A000157  // ::.ctor
  IL_11B5: ldc.i4.5
  IL_11B6: ldc.i4.0
  IL_11B7: callvirt 0x0A000158  // Avalonia.Interactivity.Interactive::AddHandler
  IL_11BC: ldc.r8 0x0.0p+0
  IL_11C5: ldc.r8 0x0.0p+0
  IL_11CE: ldc.r8 0x0.0p+0
  IL_11D7: ldc.r8 0x1.4000000000000p+2
  IL_11E0: newobj 0x0A000090  // Avalonia.Thickness::.ctor
  IL_11E5: callvirt 0x0A000126  // Avalonia.Layout.Layoutable::set_Margin
  IL_11EA: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_11EF: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_11F4: ldloc.0
  IL_11F5: callvirt 0x0A00088C  // ::PopParent
  IL_11FA: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_11FF: ldloc.0
  IL_1200: callvirt 0x0A00088C  // ::PopParent
  IL_1205: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_120A: dup
  IL_120B: dup
  IL_120C: callvirt 0x0A0001A2  // Avalonia.Controls.ItemsControl::get_Items
  IL_1211: newobj 0x0A00088B  // Avalonia.Controls.TabItem::.ctor
  IL_1216: dup
  IL_1217: stloc.s 54
  IL_1219: dup
  IL_121A: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_121F: callvirt 0x0A0001A4  // Avalonia.Controls.ItemCollection::Add
  IL_1224: pop
  IL_1225: pop
  IL_1226: ldloc.s 54
  IL_1228: dup
  IL_1229: stloc.s 21
  IL_122B: ldloc.0
  IL_122C: ldloc.s 21
  IL_122E: callvirt 0x0A000887  // ::PushParent
  IL_1233: ldloc.s 21
  IL_1235: dup
  IL_1236: ldstr 0x70018F46  // "引用追踪"
  IL_123B: callvirt 0x0A000763  // Avalonia.Controls.Primitives.HeaderedContentControl::set_Header
  IL_1240: dup
  IL_1241: newobj 0x0A000124  // Avalonia.Controls.Grid::.ctor
  IL_1246: dup
  IL_1247: stloc.s 55
  IL_1249: dup
  IL_124A: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_124F: callvirt 0x0A000125  // Avalonia.Controls.ContentControl::set_Content
  IL_1254: pop
  IL_1255: ldloc.s 55
  IL_1257: dup
  IL_1258: stloc.3
  IL_1259: ldloc.0
  IL_125A: ldloc.3
  IL_125B: callvirt 0x0A000887  // ::PushParent
  IL_1260: ldloc.3
  IL_1261: dup
  IL_1262: ldc.r8 0x1.8000000000000p+3
  IL_126B: ldc.r8 0x1.8000000000000p+3
  IL_1274: ldc.r8 0x1.8000000000000p+3
  IL_127D: ldc.r8 0x1.8000000000000p+3
  IL_1286: newobj 0x0A000090  // Avalonia.Thickness::.ctor
  IL_128B: callvirt 0x0A000126  // Avalonia.Layout.Layoutable::set_Margin
  IL_1290: dup
  IL_1291: newobj 0x0A000127  // Avalonia.Controls.RowDefinitions::.ctor
  IL_1296: dup
  IL_1297: ldc.i4.3
  IL_1298: callvirt 0x0A000128  // ::set_Capacity
  IL_129D: dup
  IL_129E: ldc.r8 0x0.0p+0
  IL_12A7: ldc.i4.0
  IL_12A8: newobj 0x0A000129  // Avalonia.Controls.GridLength::.ctor
  IL_12AD: newobj 0x0A00012A  // Avalonia.Controls.RowDefinition::.ctor
  IL_12B2: callvirt 0x0A00012B  // ::Add
  IL_12B7: dup
  IL_12B8: ldc.r8 0x0.0p+0
  IL_12C1: ldc.i4.0
  IL_12C2: newobj 0x0A000129  // Avalonia.Controls.GridLength::.ctor
  IL_12C7: newobj 0x0A00012A  // Avalonia.Controls.RowDefinition::.ctor
  IL_12CC: callvirt 0x0A00012B  // ::Add
  IL_12D1: dup
  IL_12D2: ldc.r8 0x1.0000000000000p+0
  IL_12DB: ldc.i4.2
  IL_12DC: newobj 0x0A000129  // Avalonia.Controls.GridLength::.ctor
  IL_12E1: newobj 0x0A00012A  // Avalonia.Controls.RowDefinition::.ctor
  IL_12E6: callvirt 0x0A00012B  // ::Add
  IL_12EB: callvirt 0x0A00012C  // Avalonia.Controls.Grid::set_RowDefinitions
  IL_12F0: dup
  IL_12F1: ldc.r8 0x1.4000000000000p+3
  IL_12FA: callvirt 0x0A00012D  // Avalonia.Controls.Grid::set_RowSpacing
  IL_12FF: dup
  IL_1300: dup
  IL_1301: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_1306: newobj 0x0A000124  // Avalonia.Controls.Grid::.ctor
  IL_130B: dup
  IL_130C: stloc.s 56
  IL_130E: dup
  IL_130F: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_1314: callvirt 0x0A000130  // ::Add
  IL_1319: pop
  IL_131A: ldloc.s 56
  IL_131C: dup
  IL_131D: dup
  IL_131E: newobj 0x0A000140  // Avalonia.Controls.ColumnDefinitions::.ctor
  IL_1323: dup
  IL_1324: ldc.i4.2
  IL_1325: callvirt 0x0A000141  // ::set_Capacity
  IL_132A: dup
  IL_132B: ldc.r8 0x1.0000000000000p+0
  IL_1334: ldc.i4.2
  IL_1335: newobj 0x0A000129  // Avalonia.Controls.GridLength::.ctor
  IL_133A: newobj 0x0A000142  // Avalonia.Controls.ColumnDefinition::.ctor
  IL_133F: callvirt 0x0A000143  // ::Add
  IL_1344: dup
  IL_1345: ldc.r8 0x0.0p+0
  IL_134E: ldc.i4.0
  IL_134F: newobj 0x0A000129  // Avalonia.Controls.GridLength::.ctor
  IL_1354: newobj 0x0A000142  // Avalonia.Controls.ColumnDefinition::.ctor
  IL_1359: callvirt 0x0A000143  // ::Add
  IL_135E: callvirt 0x0A000144  // Avalonia.Controls.Grid::set_ColumnDefinitions
  IL_1363: dup
  IL_1364: ldc.r8 0x1.0000000000000p+3
  IL_136D: callvirt 0x0A000145  // Avalonia.Controls.Grid::set_ColumnSpacing
  IL_1372: dup
  IL_1373: dup
  IL_1374: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_1379: newobj 0x0A00013B  // Avalonia.Controls.TextBox::.ctor
  IL_137E: dup
  IL_137F: stloc.s 57
  IL_1381: dup
  IL_1382: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_1387: callvirt 0x0A000130  // ::Add
  IL_138C: pop
  IL_138D: ldloc.s 57
  IL_138F: dup
  IL_1390: dup
  IL_1391: dup
  IL_1392: ldstr 0x700194DA  // "RefQuery"
  IL_1397: callvirt 0x0A00013C  // Avalonia.StyledElement::set_Name
  IL_139C: stloc.s 7
  IL_139E: ldloc.0
  IL_139F: ldfld 0x0A00088A  // ::AvaloniaNameScope
  IL_13A4: ldstr 0x700194DA  // "RefQuery"
  IL_13A9: ldloc.s 7
  IL_13AB: callvirt 0x0A00013E  // Avalonia.Controls.INameScope::Register
  IL_13B0: ldstr 0x7001990D  // "输入 ID 或名称查找引用"
  IL_13B5: callvirt 0x0A00013F  // Avalonia.Controls.TextBox::set_PlaceholderText
  IL_13BA: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_13BF: dup
  IL_13C0: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_13C5: newobj 0x0A000154  // Avalonia.Controls.Button::.ctor
  IL_13CA: dup
  IL_13CB: stloc.s 58
  IL_13CD: dup
  IL_13CE: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_13D3: callvirt 0x0A000130  // ::Add
  IL_13D8: pop
  IL_13D9: ldloc.s 58
  IL_13DB: dup
  IL_13DC: dup
  IL_13DD: ldc.i4.1
  IL_13DE: call 0x0A000146  // Avalonia.Controls.Grid::SetColumn
  IL_13E3: dup
  IL_13E4: callvirt 0x0A000137  // Avalonia.StyledElement::get_Classes
  IL_13E9: ldstr 0x7000068A  // "primary"
  IL_13EE: callvirt 0x0A000138  // Avalonia.Controls.Classes::Add
  IL_13F3: dup
  IL_13F4: ldstr 0x70017FB4  // "查找"
  IL_13F9: callvirt 0x0A000125  // Avalonia.Controls.ContentControl::set_Content
  IL_13FE: ldloc.s 18
  IL_1400: ldfld 0x0A000156  // Avalonia.Controls.Button::ClickEvent
  IL_1405: ldloc.0
  IL_1406: ldfld 0x0A000885  // ::RootObject
  IL_140B: ldftn 0x06000BD1  // RuinaModStudio.Views.V10PanelWindow::RefFind_Click
  IL_1411: newobj 0x0A000157  // ::.ctor
  IL_1416: ldc.i4.5
  IL_1417: ldc.i4.0
  IL_1418: callvirt 0x0A000158  // Avalonia.Interactivity.Interactive::AddHandler
  IL_141D: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_1422: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_1427: dup
  IL_1428: dup
  IL_1429: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_142E: newobj 0x0A000132  // Avalonia.Controls.TextBlock::.ctor
  IL_1433: dup
  IL_1434: stloc.s 59
  IL_1436: dup
  IL_1437: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_143C: callvirt 0x0A000130  // ::Add
  IL_1441: pop
  IL_1442: ldloc.s 59
  IL_1444: dup
  IL_1445: dup
  IL_1446: dup
  IL_1447: ldstr 0x700194EC  // "RefSummary"
  IL_144C: callvirt 0x0A00013C  // Avalonia.StyledElement::set_Name
  IL_1451: stloc.s 7
  IL_1453: ldloc.0
  IL_1454: ldfld 0x0A00088A  // ::AvaloniaNameScope
  IL_1459: ldstr 0x700194EC  // "RefSummary"
  IL_145E: ldloc.s 7
  IL_1460: callvirt 0x0A00013E  // Avalonia.Controls.INameScope::Register
  IL_1465: dup
  IL_1466: ldc.i4.1
  IL_1467: call 0x0A00013A  // Avalonia.Controls.Grid::SetRow
  IL_146C: callvirt 0x0A000137  // Avalonia.StyledElement::get_Classes
  IL_1471: ldstr 0x700006A6  // "muted"
  IL_1476: callvirt 0x0A000138  // Avalonia.Controls.Classes::Add
  IL_147B: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_1480: dup
  IL_1481: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_1486: newobj 0x0A0001C2  // Avalonia.Controls.ListBox::.ctor
  IL_148B: dup
  IL_148C: stloc.s 60
  IL_148E: dup
  IL_148F: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_1494: callvirt 0x0A000130  // ::Add
  IL_1499: pop
  IL_149A: ldloc.s 60
  IL_149C: dup
  IL_149D: stloc.s 46
  IL_149F: ldloc.0
  IL_14A0: ldloc.s 46
  IL_14A2: callvirt 0x0A000887  // ::PushParent
  IL_14A7: ldloc.s 46
  IL_14A9: dup
  IL_14AA: dup
  IL_14AB: ldstr 0x70019502  // "RefResults"
  IL_14B0: callvirt 0x0A00013C  // Avalonia.StyledElement::set_Name
  IL_14B5: stloc.s 7
  IL_14B7: ldloc.0
  IL_14B8: ldfld 0x0A00088A  // ::AvaloniaNameScope
  IL_14BD: ldstr 0x70019502  // "RefResults"
  IL_14C2: ldloc.s 7
  IL_14C4: callvirt 0x0A00013E  // Avalonia.Controls.INameScope::Register
  IL_14C9: dup
  IL_14CA: ldc.i4.2
  IL_14CB: call 0x0A00013A  // Avalonia.Controls.Grid::SetRow
  IL_14D0: dup
  IL_14D1: ldsfld 0x0A000093  // Avalonia.Controls.Primitives.TemplatedControl::BorderBrushProperty
  IL_14D6: ldstr 0x700004B6  // "PanelBorderBrush"
  IL_14DB: newobj 0x0A000089  // Avalonia.Markup.Xaml.MarkupExtensions.DynamicResourceExtension::.ctor
  IL_14E0: dup
  IL_14E1: pop
  IL_14E2: ldloc.0
  IL_14E3: ldloc.0
  IL_14E4: ldsfld 0x0A000093  // Avalonia.Controls.Primitives.TemplatedControl::BorderBrushProperty
  IL_14E9: stfld 0x0A000888  // ::ProvideTargetProperty
  IL_14EE: callvirt 0x0A00008B  // Avalonia.Markup.Xaml.MarkupExtensions.DynamicResourceExtension::ProvideValue
  IL_14F3: ldloc.0
  IL_14F4: ldnull
  IL_14F5: stfld 0x0A000888  // ::ProvideTargetProperty
  IL_14FA: callvirt 0x0A000122  // Avalonia.AvaloniaObject::Bind
  IL_14FF: pop
  IL_1500: dup
  IL_1501: ldc.r8 0x1.0000000000000p+0
  IL_150A: ldc.r8 0x1.0000000000000p+0
  IL_1513: ldc.r8 0x1.0000000000000p+0
  IL_151C: ldc.r8 0x1.0000000000000p+0
  IL_1525: newobj 0x0A000090  // Avalonia.Thickness::.ctor
  IL_152A: callvirt 0x0A0001C6  // Avalonia.Controls.Primitives.TemplatedControl::set_BorderThickness
  IL_152F: ldc.r8 0x1.0000000000000p+3
  IL_1538: ldc.r8 0x1.0000000000000p+3
  IL_1541: ldc.r8 0x1.0000000000000p+3
  IL_154A: ldc.r8 0x1.0000000000000p+3
  IL_1553: newobj 0x0A000095  // Avalonia.CornerRadius::.ctor
  IL_1558: callvirt 0x0A000230  // Avalonia.Controls.Primitives.TemplatedControl::set_CornerRadius
  IL_155D: ldloc.0
  IL_155E: callvirt 0x0A00088C  // ::PopParent
  IL_1563: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_1568: ldloc.0
  IL_1569: callvirt 0x0A00088C  // ::PopParent
  IL_156E: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_1573: ldloc.0
  IL_1574: callvirt 0x0A00088C  // ::PopParent
  IL_1579: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_157E: dup
  IL_157F: dup
  IL_1580: callvirt 0x0A0001A2  // Avalonia.Controls.ItemsControl::get_Items
  IL_1585: newobj 0x0A00088B  // Avalonia.Controls.TabItem::.ctor
  IL_158A: dup
  IL_158B: stloc.s 61
  IL_158D: dup
  IL_158E: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_1593: callvirt 0x0A0001A4  // Avalonia.Controls.ItemCollection::Add
  IL_1598: pop
  IL_1599: pop
  IL_159A: ldloc.s 61
  IL_159C: dup
  IL_159D: stloc.s 21
  IL_159F: ldloc.0
  IL_15A0: ldloc.s 21
  IL_15A2: callvirt 0x0A000887  // ::PushParent
  IL_15A7: ldloc.s 21
  IL_15A9: dup
  IL_15AA: ldstr 0x70018F62  // "项目差异对比"
  IL_15AF: callvirt 0x0A000763  // Avalonia.Controls.Primitives.HeaderedContentControl::set_Header
  IL_15B4: dup
  IL_15B5: newobj 0x0A000124  // Avalonia.Controls.Grid::.ctor
  IL_15BA: dup
  IL_15BB: stloc.s 62
  IL_15BD: dup
  IL_15BE: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_15C3: callvirt 0x0A000125  // Avalonia.Controls.ContentControl::set_Content
  IL_15C8: pop
  IL_15C9: ldloc.s 62
  IL_15CB: dup
  IL_15CC: stloc.3
  IL_15CD: ldloc.0
  IL_15CE: ldloc.3
  IL_15CF: callvirt 0x0A000887  // ::PushParent
  IL_15D4: ldloc.3
  IL_15D5: dup
  IL_15D6: ldc.r8 0x1.8000000000000p+3
  IL_15DF: ldc.r8 0x1.8000000000000p+3
  IL_15E8: ldc.r8 0x1.8000000000000p+3
  IL_15F1: ldc.r8 0x1.8000000000000p+3
  IL_15FA: newobj 0x0A000090  // Avalonia.Thickness::.ctor
  IL_15FF: callvirt 0x0A000126  // Avalonia.Layout.Layoutable::set_Margin
  IL_1604: dup
  IL_1605: newobj 0x0A000127  // Avalonia.Controls.RowDefinitions::.ctor
  IL_160A: dup
  IL_160B: ldc.i4.4
  IL_160C: callvirt 0x0A000128  // ::set_Capacity
  IL_1611: dup
  IL_1612: ldc.r8 0x0.0p+0
  IL_161B: ldc.i4.0
  IL_161C: newobj 0x0A000129  // Avalonia.Controls.GridLength::.ctor
  IL_1621: newobj 0x0A00012A  // Avalonia.Controls.RowDefinition::.ctor
  IL_1626: callvirt 0x0A00012B  // ::Add
  IL_162B: dup
  IL_162C: ldc.r8 0x0.0p+0
  IL_1635: ldc.i4.0
  IL_1636: newobj 0x0A000129  // Avalonia.Controls.GridLength::.ctor
  IL_163B: newobj 0x0A00012A  // Avalonia.Controls.RowDefinition::.ctor
  IL_1640: callvirt 0x0A00012B  // ::Add
  IL_1645: dup
  IL_1646: ldc.r8 0x0.0p+0
  IL_164F: ldc.i4.0
  IL_1650: newobj 0x0A000129  // Avalonia.Controls.GridLength::.ctor
  IL_1655: newobj 0x0A00012A  // Avalonia.Controls.RowDefinition::.ctor
  IL_165A: callvirt 0x0A00012B  // ::Add
  IL_165F: dup
  IL_1660: ldc.r8 0x1.0000000000000p+0
  IL_1669: ldc.i4.2
  IL_166A: newobj 0x0A000129  // Avalonia.Controls.GridLength::.ctor
  IL_166F: newobj 0x0A00012A  // Avalonia.Controls.RowDefinition::.ctor
  IL_1674: callvirt 0x0A00012B  // ::Add
  IL_1679: callvirt 0x0A00012C  // Avalonia.Controls.Grid::set_RowDefinitions
  IL_167E: dup
  IL_167F: ldc.r8 0x1.4000000000000p+3
  IL_1688: callvirt 0x0A00012D  // Avalonia.Controls.Grid::set_RowSpacing
  IL_168D: dup
  IL_168E: dup
  IL_168F: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_1694: newobj 0x0A000132  // Avalonia.Controls.TextBlock::.ctor
  IL_1699: dup
  IL_169A: stloc.s 63
  IL_169C: dup
  IL_169D: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_16A2: callvirt 0x0A000130  // ::Add
  IL_16A7: pop
  IL_16A8: ldloc.s 63
  IL_16AA: dup
  IL_16AB: dup
  IL_16AC: ldc.i4.1
  IL_16AD: callvirt 0x0A000136  // Avalonia.Controls.TextBlock::set_TextWrapping
  IL_16B2: dup
  IL_16B3: callvirt 0x0A000137  // Avalonia.StyledElement::get_Classes
  IL_16B8: ldstr 0x700006A6  // "muted"
  IL_16BD: callvirt 0x0A000138  // Avalonia.Controls.Classes::Add
  IL_16C2: ldstr 0x70019929  // "把旧版本项目目录或备份 ZIP 解压后的目录填进来，与当前项目逐文件比对，可导出差异报告。"
  IL_16C7: callvirt 0x0A00010C  // Avalonia.Controls.TextBlock::set_Text
  IL_16CC: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_16D1: dup
  IL_16D2: dup
  IL_16D3: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_16D8: newobj 0x0A000124  // Avalonia.Controls.Grid::.ctor
  IL_16DD: dup
  IL_16DE: stloc.s 64
  IL_16E0: dup
  IL_16E1: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_16E6: callvirt 0x0A000130  // ::Add
  IL_16EB: pop
  IL_16EC: ldloc.s 64
  IL_16EE: dup
  IL_16EF: dup
  IL_16F0: ldc.i4.1
  IL_16F1: call 0x0A00013A  // Avalonia.Controls.Grid::SetRow
  IL_16F6: dup
  IL_16F7: newobj 0x0A000140  // Avalonia.Controls.ColumnDefinitions::.ctor
  IL_16FC: dup
  IL_16FD: ldc.i4.3
  IL_16FE: callvirt 0x0A000141  // ::set_Capacity
  IL_1703: dup
  IL_1704: ldc.r8 0x1.4000000000000p+6
  IL_170D: ldc.i4.1
  IL_170E: newobj 0x0A000129  // Avalonia.Controls.GridLength::.ctor
  IL_1713: newobj 0x0A000142  // Avalonia.Controls.ColumnDefinition::.ctor
  IL_1718: callvirt 0x0A000143  // ::Add
  IL_171D: dup
  IL_171E: ldc.r8 0x1.0000000000000p+0
  IL_1727: ldc.i4.2
  IL_1728: newobj 0x0A000129  // Avalonia.Controls.GridLength::.ctor
  IL_172D: newobj 0x0A000142  // Avalonia.Controls.ColumnDefinition::.ctor
  IL_1732: callvirt 0x0A000143  // ::Add
  IL_1737: dup
  IL_1738: ldc.r8 0x1.6800000000000p+6
  IL_1741: ldc.i4.1
  IL_1742: newobj 0x0A000129  // Avalonia.Controls.GridLength::.ctor
  IL_1747: newobj 0x0A000142  // Avalonia.Controls.ColumnDefinition::.ctor
  IL_174C: callvirt 0x0A000143  // ::Add
  IL_1751: callvirt 0x0A000144  // Avalonia.Controls.Grid::set_ColumnDefinitions
  IL_1756: dup
  IL_1757: ldc.r8 0x1.0000000000000p+3
  IL_1760: callvirt 0x0A000145  // Avalonia.Controls.Grid::set_ColumnSpacing
  IL_1765: dup
  IL_1766: dup
  IL_1767: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_176C: newobj 0x0A000132  // Avalonia.Controls.TextBlock::.ctor
  IL_1771: dup
  IL_1772: stloc.s 65
  IL_1774: dup
  IL_1775: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_177A: callvirt 0x0A000130  // ::Add
  IL_177F: pop
  IL_1780: ldloc.s 65
  IL_1782: dup
  IL_1783: dup
  IL_1784: ldc.i4.0
  IL_1785: call 0x0A000146  // Avalonia.Controls.Grid::SetColumn
  IL_178A: dup
  IL_178B: ldstr 0x70019985  // "对比目录"
  IL_1790: callvirt 0x0A00010C  // Avalonia.Controls.TextBlock::set_Text
  IL_1795: ldc.i4.2
  IL_1796: callvirt 0x0A0001C0  // Avalonia.Layout.Layoutable::set_VerticalAlignment
  IL_179B: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_17A0: dup
  IL_17A1: dup
  IL_17A2: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_17A7: newobj 0x0A00013B  // Avalonia.Controls.TextBox::.ctor
  IL_17AC: dup
  IL_17AD: stloc.s 66
  IL_17AF: dup
  IL_17B0: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_17B5: callvirt 0x0A000130  // ::Add
  IL_17BA: pop
  IL_17BB: ldloc.s 66
  IL_17BD: dup
  IL_17BE: dup
  IL_17BF: dup
  IL_17C0: ldstr 0x70019518  // "ComparePath"
  IL_17C5: callvirt 0x0A00013C  // Avalonia.StyledElement::set_Name
  IL_17CA: stloc.s 7
  IL_17CC: ldloc.0
  IL_17CD: ldfld 0x0A00088A  // ::AvaloniaNameScope
  IL_17D2: ldstr 0x70019518  // "ComparePath"
  IL_17D7: ldloc.s 7
  IL_17D9: callvirt 0x0A00013E  // Avalonia.Controls.INameScope::Register
  IL_17DE: dup
  IL_17DF: ldc.i4.1
  IL_17E0: call 0x0A000146  // Avalonia.Controls.Grid::SetColumn
  IL_17E5: dup
  IL_17E6: ldc.i4.2
  IL_17E7: callvirt 0x0A00022E  // Avalonia.Controls.TextBox::set_VerticalContentAlignment
  IL_17EC: ldstr 0x7001998F  // "旧项目目录或备份解压目录"
  IL_17F1: callvirt 0x0A00013F  // Avalonia.Controls.TextBox::set_PlaceholderText
  IL_17F6: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_17FB: dup
  IL_17FC: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_1801: newobj 0x0A000154  // Avalonia.Controls.Button::.ctor
  IL_1806: dup
  IL_1807: stloc.s 67
  IL_1809: dup
  IL_180A: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_180F: callvirt 0x0A000130  // ::Add
  IL_1814: pop
  IL_1815: ldloc.s 67
  IL_1817: dup
  IL_1818: dup
  IL_1819: dup
  IL_181A: ldstr 0x70019530  // "PickCompare"
  IL_181F: callvirt 0x0A00013C  // Avalonia.StyledElement::set_Name
  IL_1824: stloc.s 7
  IL_1826: ldloc.0
  IL_1827: ldfld 0x0A00088A  // ::AvaloniaNameScope
  IL_182C: ldstr 0x70019530  // "PickCompare"
  IL_1831: ldloc.s 7
  IL_1833: callvirt 0x0A00013E  // Avalonia.Controls.INameScope::Register
  IL_1838: dup
  IL_1839: ldc.i4.2
  IL_183A: call 0x0A000146  // Avalonia.Controls.Grid::SetColumn
  IL_183F: dup
  IL_1840: ldstr 0x700199A9  // "选择…"
  IL_1845: callvirt 0x0A000125  // Avalonia.Controls.ContentControl::set_Content
  IL_184A: ldloc.s 18
  IL_184C: ldfld 0x0A000156  // Avalonia.Controls.Button::ClickEvent
  IL_1851: ldloc.0
  IL_1852: ldfld 0x0A000885  // ::RootObject
  IL_1857: ldftn 0x06000BD3  // RuinaModStudio.Views.V10PanelWindow::PickCompare_Click
  IL_185D: newobj 0x0A000157  // ::.ctor
  IL_1862: ldc.i4.5
  IL_1863: ldc.i4.0
  IL_1864: callvirt 0x0A000158  // Avalonia.Interactivity.Interactive::AddHandler
  IL_1869: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_186E: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_1873: dup
  IL_1874: dup
  IL_1875: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_187A: newobj 0x0A00012F  // Avalonia.Controls.StackPanel::.ctor
  IL_187F: dup
  IL_1880: stloc.s 68
  IL_1882: dup
  IL_1883: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_1888: callvirt 0x0A000130  // ::Add
  IL_188D: pop
  IL_188E: ldloc.s 68
  IL_1890: dup
  IL_1891: dup
  IL_1892: ldc.i4.2
  IL_1893: call 0x0A00013A  // Avalonia.Controls.Grid::SetRow
  IL_1898: dup
  IL_1899: ldc.i4.0
  IL_189A: callvirt 0x0A000152  // Avalonia.Controls.StackPanel::set_Orientation
  IL_189F: dup
  IL_18A0: ldc.r8 0x1.4000000000000p+3
  IL_18A9: callvirt 0x0A000131  // Avalonia.Controls.StackPanel::set_Spacing
  IL_18AE: dup
  IL_18AF: dup
  IL_18B0: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_18B5: newobj 0x0A000154  // Avalonia.Controls.Button::.ctor
  IL_18BA: dup
  IL_18BB: stloc.s 69
  IL_18BD: dup
  IL_18BE: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_18C3: callvirt 0x0A000130  // ::Add
  IL_18C8: pop
  IL_18C9: ldloc.s 69
  IL_18CB: dup
  IL_18CC: dup
  IL_18CD: dup
  IL_18CE: ldstr 0x70019548  // "RunCompare"
  IL_18D3: callvirt 0x0A00013C  // Avalonia.StyledElement::set_Name
  IL_18D8: stloc.s 7
  IL_18DA: ldloc.0
  IL_18DB: ldfld 0x0A00088A  // ::AvaloniaNameScope
  IL_18E0: ldstr 0x70019548  // "RunCompare"
  IL_18E5: ldloc.s 7
  IL_18E7: callvirt 0x0A00013E  // Avalonia.Controls.INameScope::Register
  IL_18EC: dup
  IL_18ED: callvirt 0x0A000137  // Avalonia.StyledElement::get_Classes
  IL_18F2: ldstr 0x7000068A  // "primary"
  IL_18F7: callvirt 0x0A000138  // Avalonia.Controls.Classes::Add
  IL_18FC: dup
  IL_18FD: ldstr 0x700199B1  // "开始对比"
  IL_1902: callvirt 0x0A000125  // Avalonia.Controls.ContentControl::set_Content
  IL_1907: ldloc.s 18
  IL_1909: ldfld 0x0A000156  // Avalonia.Controls.Button::ClickEvent
  IL_190E: ldloc.0
  IL_190F: ldfld 0x0A000885  // ::RootObject
  IL_1914: ldftn 0x06000BD4  // RuinaModStudio.Views.V10PanelWindow::RunCompare_Click
  IL_191A: newobj 0x0A000157  // ::.ctor
  IL_191F: ldc.i4.5
  IL_1920: ldc.i4.0
  IL_1921: callvirt 0x0A000158  // Avalonia.Interactivity.Interactive::AddHandler
  IL_1926: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_192B: dup
  IL_192C: dup
  IL_192D: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_1932: newobj 0x0A000154  // Avalonia.Controls.Button::.ctor
  IL_1937: dup
  IL_1938: stloc.s 70
  IL_193A: dup
  IL_193B: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_1940: callvirt 0x0A000130  // ::Add
  IL_1945: pop
  IL_1946: ldloc.s 70
  IL_1948: dup
  IL_1949: dup
  IL_194A: dup
  IL_194B: ldstr 0x7001955E  // "ExportDiff"
  IL_1950: callvirt 0x0A00013C  // Avalonia.StyledElement::set_Name
  IL_1955: stloc.s 7
  IL_1957: ldloc.0
  IL_1958: ldfld 0x0A00088A  // ::AvaloniaNameScope
  IL_195D: ldstr 0x7001955E  // "ExportDiff"
  IL_1962: ldloc.s 7
  IL_1964: callvirt 0x0A00013E  // Avalonia.Controls.INameScope::Register
  IL_1969: dup
  IL_196A: ldstr 0x700199BB  // "导出差异报告"
  IL_196F: callvirt 0x0A000125  // Avalonia.Controls.ContentControl::set_Content
  IL_1974: ldloc.s 18
  IL_1976: ldfld 0x0A000156  // Avalonia.Controls.Button::ClickEvent
  IL_197B: ldloc.0
  IL_197C: ldfld 0x0A000885  // ::RootObject
  IL_1981: ldftn 0x06000BD5  // RuinaModStudio.Views.V10PanelWindow::ExportDiff_Click
  IL_1987: newobj 0x0A000157  // ::.ctor
  IL_198C: ldc.i4.5
  IL_198D: ldc.i4.0
  IL_198E: callvirt 0x0A000158  // Avalonia.Interactivity.Interactive::AddHandler
  IL_1993: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_1998: dup
  IL_1999: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_199E: newobj 0x0A000132  // Avalonia.Controls.TextBlock::.ctor
  IL_19A3: dup
  IL_19A4: stloc.s 71
  IL_19A6: dup
  IL_19A7: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_19AC: callvirt 0x0A000130  // ::Add
  IL_19B1: pop
  IL_19B2: ldloc.s 71
  IL_19B4: dup
  IL_19B5: dup
  IL_19B6: dup
  IL_19B7: ldstr 0x70019574  // "DiffSummary"
  IL_19BC: callvirt 0x0A00013C  // Avalonia.StyledElement::set_Name
  IL_19C1: stloc.s 7
  IL_19C3: ldloc.0
  IL_19C4: ldfld 0x0A00088A  // ::AvaloniaNameScope
  IL_19C9: ldstr 0x70019574  // "DiffSummary"
  IL_19CE: ldloc.s 7
  IL_19D0: callvirt 0x0A00013E  // Avalonia.Controls.INameScope::Register
  IL_19D5: dup
  IL_19D6: callvirt 0x0A000137  // Avalonia.StyledElement::get_Classes
  IL_19DB: ldstr 0x700006A6  // "muted"
  IL_19E0: callvirt 0x0A000138  // Avalonia.Controls.Classes::Add
  IL_19E5: ldc.i4.2
  IL_19E6: callvirt 0x0A0001C0  // Avalonia.Layout.Layoutable::set_VerticalAlignment
  IL_19EB: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_19F0: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_19F5: dup
  IL_19F6: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_19FB: newobj 0x0A0001C2  // Avalonia.Controls.ListBox::.ctor
  IL_1A00: dup
  IL_1A01: stloc.s 72
  IL_1A03: dup
  IL_1A04: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_1A09: callvirt 0x0A000130  // ::Add
  IL_1A0E: pop
  IL_1A0F: ldloc.s 72
  IL_1A11: dup
  IL_1A12: stloc.s 46
  IL_1A14: ldloc.0
  IL_1A15: ldloc.s 46
  IL_1A17: callvirt 0x0A000887  // ::PushParent
  IL_1A1C: ldloc.s 46
  IL_1A1E: dup
  IL_1A1F: dup
  IL_1A20: ldstr 0x7001958C  // "DiffResults"
  IL_1A25: callvirt 0x0A00013C  // Avalonia.StyledElement::set_Name
  IL_1A2A: stloc.s 7
  IL_1A2C: ldloc.0
  IL_1A2D: ldfld 0x0A00088A  // ::AvaloniaNameScope
  IL_1A32: ldstr 0x7001958C  // "DiffResults"
  IL_1A37: ldloc.s 7
  IL_1A39: callvirt 0x0A00013E  // Avalonia.Controls.INameScope::Register
  IL_1A3E: dup
  IL_1A3F: ldc.i4.3
  IL_1A40: call 0x0A00013A  // Avalonia.Controls.Grid::SetRow
  IL_1A45: dup
  IL_1A46: ldsfld 0x0A000093  // Avalonia.Controls.Primitives.TemplatedControl::BorderBrushProperty
  IL_1A4B: ldstr 0x700004B6  // "PanelBorderBrush"
  IL_1A50: newobj 0x0A000089  // Avalonia.Markup.Xaml.MarkupExtensions.DynamicResourceExtension::.ctor
  IL_1A55: dup
  IL_1A56: pop
  IL_1A57: ldloc.0
  IL_1A58: ldloc.0
  IL_1A59: ldsfld 0x0A000093  // Avalonia.Controls.Primitives.TemplatedControl::BorderBrushProperty
  IL_1A5E: stfld 0x0A000888  // ::ProvideTargetProperty
  IL_1A63: callvirt 0x0A00008B  // Avalonia.Markup.Xaml.MarkupExtensions.DynamicResourceExtension::ProvideValue
  IL_1A68: ldloc.0
  IL_1A69: ldnull
  IL_1A6A: stfld 0x0A000888  // ::ProvideTargetProperty
  IL_1A6F: callvirt 0x0A000122  // Avalonia.AvaloniaObject::Bind
  IL_1A74: pop
  IL_1A75: dup
  IL_1A76: ldc.r8 0x1.0000000000000p+0
  IL_1A7F: ldc.r8 0x1.0000000000000p+0
  IL_1A88: ldc.r8 0x1.0000000000000p+0
  IL_1A91: ldc.r8 0x1.0000000000000p+0
  IL_1A9A: newobj 0x0A000090  // Avalonia.Thickness::.ctor
  IL_1A9F: callvirt 0x0A0001C6  // Avalonia.Controls.Primitives.TemplatedControl::set_BorderThickness
  IL_1AA4: ldc.r8 0x1.0000000000000p+3
  IL_1AAD: ldc.r8 0x1.0000000000000p+3
  IL_1AB6: ldc.r8 0x1.0000000000000p+3
  IL_1ABF: ldc.r8 0x1.0000000000000p+3
  IL_1AC8: newobj 0x0A000095  // Avalonia.CornerRadius::.ctor
  IL_1ACD: callvirt 0x0A000230  // Avalonia.Controls.Primitives.TemplatedControl::set_CornerRadius
  IL_1AD2: ldloc.0
  IL_1AD3: callvirt 0x0A00088C  // ::PopParent
  IL_1AD8: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_1ADD: ldloc.0
  IL_1ADE: callvirt 0x0A00088C  // ::PopParent
  IL_1AE3: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_1AE8: ldloc.0
  IL_1AE9: callvirt 0x0A00088C  // ::PopParent
  IL_1AEE: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_1AF3: dup
  IL_1AF4: dup
  IL_1AF5: callvirt 0x0A0001A2  // Avalonia.Controls.ItemsControl::get_Items
  IL_1AFA: newobj 0x0A00088B  // Avalonia.Controls.TabItem::.ctor
  IL_1AFF: dup
  IL_1B00: stloc.s 73
  IL_1B02: dup
  IL_1B03: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_1B08: callvirt 0x0A0001A4  // Avalonia.Controls.ItemCollection::Add
  IL_1B0D: pop
  IL_1B0E: pop
  IL_1B0F: ldloc.s 73
  IL_1B11: dup
  IL_1B12: stloc.s 21
  IL_1B14: ldloc.0
  IL_1B15: ldloc.s 21
  IL_1B17: callvirt 0x0A000887  // ::PushParent
  IL_1B1C: ldloc.s 21
  IL_1B1E: dup
  IL_1B1F: ldstr 0x70018F88  // "封面与插图"
  IL_1B24: callvirt 0x0A000763  // Avalonia.Controls.Primitives.HeaderedContentControl::set_Header
  IL_1B29: dup
  IL_1B2A: newobj 0x0A000124  // Avalonia.Controls.Grid::.ctor
  IL_1B2F: dup
  IL_1B30: stloc.s 74
  IL_1B32: dup
  IL_1B33: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_1B38: callvirt 0x0A000125  // Avalonia.Controls.ContentControl::set_Content
  IL_1B3D: pop
  IL_1B3E: ldloc.s 74
  IL_1B40: dup
  IL_1B41: stloc.3
  IL_1B42: ldloc.0
  IL_1B43: ldloc.3
  IL_1B44: callvirt 0x0A000887  // ::PushParent
  IL_1B49: ldloc.3
  IL_1B4A: dup
  IL_1B4B: ldc.r8 0x1.8000000000000p+3
  IL_1B54: ldc.r8 0x1.8000000000000p+3
  IL_1B5D: ldc.r8 0x1.8000000000000p+3
  IL_1B66: ldc.r8 0x1.8000000000000p+3
  IL_1B6F: newobj 0x0A000090  // Avalonia.Thickness::.ctor
  IL_1B74: callvirt 0x0A000126  // Avalonia.Layout.Layoutable::set_Margin
  IL_1B79: dup
  IL_1B7A: newobj 0x0A000127  // Avalonia.Controls.RowDefinitions::.ctor
  IL_1B7F: dup
  IL_1B80: ldc.i4.3
  IL_1B81: callvirt 0x0A000128  // ::set_Capacity
  IL_1B86: dup
  IL_1B87: ldc.r8 0x0.0p+0
  IL_1B90: ldc.i4.0
  IL_1B91: newobj 0x0A000129  // Avalonia.Controls.GridLength::.ctor
  IL_1B96: newobj 0x0A00012A  // Avalonia.Controls.RowDefinition::.ctor
  IL_1B9B: callvirt 0x0A00012B  // ::Add
  IL_1BA0: dup
  IL_1BA1: ldc.r8 0x1.0000000000000p+0
  IL_1BAA: ldc.i4.2
  IL_1BAB: newobj 0x0A000129  // Avalonia.Controls.GridLength::.ctor
  IL_1BB0: newobj 0x0A00012A  // Avalonia.Controls.RowDefinition::.ctor
  IL_1BB5: callvirt 0x0A00012B  // ::Add
  IL_1BBA: dup
  IL_1BBB: ldc.r8 0x0.0p+0
  IL_1BC4: ldc.i4.0
  IL_1BC5: newobj 0x0A000129  // Avalonia.Controls.GridLength::.ctor
  IL_1BCA: newobj 0x0A00012A  // Avalonia.Controls.RowDefinition::.ctor
  IL_1BCF: callvirt 0x0A00012B  // ::Add
  IL_1BD4: callvirt 0x0A00012C  // Avalonia.Controls.Grid::set_RowDefinitions
  IL_1BD9: dup
  IL_1BDA: ldc.r8 0x1.4000000000000p+3
  IL_1BE3: callvirt 0x0A00012D  // Avalonia.Controls.Grid::set_RowSpacing
  IL_1BE8: dup
  IL_1BE9: dup
  IL_1BEA: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_1BEF: newobj 0x0A000124  // Avalonia.Controls.Grid::.ctor
  IL_1BF4: dup
  IL_1BF5: stloc.s 75
  IL_1BF7: dup
  IL_1BF8: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_1BFD: callvirt 0x0A000130  // ::Add
  IL_1C02: pop
  IL_1C03: ldloc.s 75
  IL_1C05: dup
  IL_1C06: dup
  IL_1C07: newobj 0x0A000140  // Avalonia.Controls.ColumnDefinitions::.ctor
  IL_1C0C: dup
  IL_1C0D: ldc.i4.3
  IL_1C0E: callvirt 0x0A000141  // ::set_Capacity
  IL_1C13: dup
  IL_1C14: ldc.r8 0x1.4000000000000p+6
  IL_1C1D: ldc.i4.1
  IL_1C1E: newobj 0x0A000129  // Avalonia.Controls.GridLength::.ctor
  IL_1C23: newobj 0x0A000142  // Avalonia.Controls.ColumnDefinition::.ctor
  IL_1C28: callvirt 0x0A000143  // ::Add
  IL_1C2D: dup
  IL_1C2E: ldc.r8 0x1.0000000000000p+0
  IL_1C37: ldc.i4.2
  IL_1C38: newobj 0x0A000129  // Avalonia.Controls.GridLength::.ctor
  IL_1C3D: newobj 0x0A000142  // Avalonia.Controls.ColumnDefinition::.ctor
  IL_1C42: callvirt 0x0A000143  // ::Add
  IL_1C47: dup
  IL_1C48: ldc.r8 0x1.6800000000000p+6
  IL_1C51: ldc.i4.1
  IL_1C52: newobj 0x0A000129  // Avalonia.Controls.GridLength::.ctor
  IL_1C57: newobj 0x0A000142  // Avalonia.Controls.ColumnDefinition::.ctor
  IL_1C5C: callvirt 0x0A000143  // ::Add
  IL_1C61: callvirt 0x0A000144  // Avalonia.Controls.Grid::set_ColumnDefinitions
  IL_1C66: dup
  IL_1C67: ldc.r8 0x1.0000000000000p+3
  IL_1C70: callvirt 0x0A000145  // Avalonia.Controls.Grid::set_ColumnSpacing
  IL_1C75: dup
  IL_1C76: dup
  IL_1C77: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_1C7C: newobj 0x0A000132  // Avalonia.Controls.TextBlock::.ctor
  IL_1C81: dup
  IL_1C82: stloc.s 76
  IL_1C84: dup
  IL_1C85: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_1C8A: callvirt 0x0A000130  // ::Add
  IL_1C8F: pop
  IL_1C90: ldloc.s 76
  IL_1C92: dup
  IL_1C93: dup
  IL_1C94: ldc.i4.0
  IL_1C95: call 0x0A000146  // Avalonia.Controls.Grid::SetColumn
  IL_1C9A: dup
  IL_1C9B: ldstr 0x7000C3FA  // "资源文件"
  IL_1CA0: callvirt 0x0A00010C  // Avalonia.Controls.TextBlock::set_Text
  IL_1CA5: ldc.i4.2
  IL_1CA6: callvirt 0x0A0001C0  // Avalonia.Layout.Layoutable::set_VerticalAlignment
  IL_1CAB: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_1CB0: dup
  IL_1CB1: dup
  IL_1CB2: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_1CB7: newobj 0x0A00013B  // Avalonia.Controls.TextBox::.ctor
  IL_1CBC: dup
  IL_1CBD: stloc.s 77
  IL_1CBF: dup
  IL_1CC0: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_1CC5: callvirt 0x0A000130  // ::Add
  IL_1CCA: pop
  IL_1CCB: ldloc.s 77
  IL_1CCD: dup
  IL_1CCE: dup
  IL_1CCF: dup
  IL_1CD0: ldstr 0x700195A4  // "ArtPath"
  IL_1CD5: callvirt 0x0A00013C  // Avalonia.StyledElement::set_Name
  IL_1CDA: stloc.s 7
  IL_1CDC: ldloc.0
  IL_1CDD: ldfld 0x0A00088A  // ::AvaloniaNameScope
  IL_1CE2: ldstr 0x700195A4  // "ArtPath"
  IL_1CE7: ldloc.s 7
  IL_1CE9: callvirt 0x0A00013E  // Avalonia.Controls.INameScope::Register
  IL_1CEE: dup
  IL_1CEF: ldc.i4.1
  IL_1CF0: call 0x0A000146  // Avalonia.Controls.Grid::SetColumn
  IL_1CF5: dup
  IL_1CF6: ldc.i4.2
  IL_1CF7: callvirt 0x0A00022E  // Avalonia.Controls.TextBox::set_VerticalContentAlignment
  IL_1CFC: ldstr 0x700199C9  // "项目中的图片文件（PNG/JPG）"
  IL_1D01: callvirt 0x0A00013F  // Avalonia.Controls.TextBox::set_PlaceholderText
  IL_1D06: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_1D0B: dup
  IL_1D0C: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_1D11: newobj 0x0A000154  // Avalonia.Controls.Button::.ctor
  IL_1D16: dup
  IL_1D17: stloc.s 78
  IL_1D19: dup
  IL_1D1A: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_1D1F: callvirt 0x0A000130  // ::Add
  IL_1D24: pop
  IL_1D25: ldloc.s 78
  IL_1D27: dup
  IL_1D28: dup
  IL_1D29: dup
  IL_1D2A: ldstr 0x700195B4  // "PickArt"
  IL_1D2F: callvirt 0x0A00013C  // Avalonia.StyledElement::set_Name
  IL_1D34: stloc.s 7
  IL_1D36: ldloc.0
  IL_1D37: ldfld 0x0A00088A  // ::AvaloniaNameScope
  IL_1D3C: ldstr 0x700195B4  // "PickArt"
  IL_1D41: ldloc.s 7
  IL_1D43: callvirt 0x0A00013E  // Avalonia.Controls.INameScope::Register
  IL_1D48: dup
  IL_1D49: ldc.i4.2
  IL_1D4A: call 0x0A000146  // Avalonia.Controls.Grid::SetColumn
  IL_1D4F: dup
  IL_1D50: ldstr 0x700199A9  // "选择…"
  IL_1D55: callvirt 0x0A000125  // Avalonia.Controls.ContentControl::set_Content
  IL_1D5A: ldloc.s 18
  IL_1D5C: ldfld 0x0A000156  // Avalonia.Controls.Button::ClickEvent
  IL_1D61: ldloc.0
  IL_1D62: ldfld 0x0A000885  // ::RootObject
  IL_1D67: ldftn 0x06000BD6  // RuinaModStudio.Views.V10PanelWindow::PickArt_Click
  IL_1D6D: newobj 0x0A000157  // ::.ctor
  IL_1D72: ldc.i4.5
  IL_1D73: ldc.i4.0
  IL_1D74: callvirt 0x0A000158  // Avalonia.Interactivity.Interactive::AddHandler
  IL_1D79: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_1D7E: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_1D83: dup
  IL_1D84: dup
  IL_1D85: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_1D8A: newobj 0x0A00014C  // Avalonia.Controls.Border::.ctor
  IL_1D8F: dup
  IL_1D90: stloc.s 79
  IL_1D92: dup
  IL_1D93: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_1D98: callvirt 0x0A000130  // ::Add
  IL_1D9D: pop
  IL_1D9E: ldloc.s 79
  IL_1DA0: dup
  IL_1DA1: stloc.s 80
  IL_1DA3: ldloc.0
  IL_1DA4: ldloc.s 80
  IL_1DA6: callvirt 0x0A000887  // ::PushParent
  IL_1DAB: ldloc.s 80
  IL_1DAD: dup
  IL_1DAE: ldc.i4.1
  IL_1DAF: call 0x0A00013A  // Avalonia.Controls.Grid::SetRow
  IL_1DB4: dup
  IL_1DB5: ldsfld 0x0A0000A3  // Avalonia.Controls.Border::BorderBrushProperty
  IL_1DBA: ldstr 0x700004B6  // "PanelBorderBrush"
  IL_1DBF: newobj 0x0A000089  // Avalonia.Markup.Xaml.MarkupExtensions.DynamicResourceExtension::.ctor
  IL_1DC4: dup
  IL_1DC5: pop
  IL_1DC6: ldloc.0
  IL_1DC7: ldloc.0
  IL_1DC8: ldsfld 0x0A0000A3  // Avalonia.Controls.Border::BorderBrushProperty
  IL_1DCD: stfld 0x0A000888  // ::ProvideTargetProperty
  IL_1DD2: callvirt 0x0A00008B  // Avalonia.Markup.Xaml.MarkupExtensions.DynamicResourceExtension::ProvideValue
  IL_1DD7: ldloc.0
  IL_1DD8: ldnull
  IL_1DD9: stfld 0x0A000888  // ::ProvideTargetProperty
  IL_1DDE: callvirt 0x0A000122  // Avalonia.AvaloniaObject::Bind
  IL_1DE3: pop
  IL_1DE4: dup
  IL_1DE5: ldc.r8 0x1.0000000000000p+0
  IL_1DEE: ldc.r8 0x1.0000000000000p+0
  IL_1DF7: ldc.r8 0x1.0000000000000p+0
  IL_1E00: ldc.r8 0x1.0000000000000p+0
  IL_1E09: newobj 0x0A000090  // Avalonia.Thickness::.ctor
  IL_1E0E: callvirt 0x0A000233  // Avalonia.Controls.Border::set_BorderThickness
  IL_1E13: dup
  IL_1E14: ldc.r8 0x1.8000000000000p+2
  IL_1E1D: ldc.r8 0x1.8000000000000p+2
  IL_1E26: ldc.r8 0x1.8000000000000p+2
  IL_1E2F: ldc.r8 0x1.8000000000000p+2
  IL_1E38: newobj 0x0A000095  // Avalonia.CornerRadius::.ctor
  IL_1E3D: callvirt 0x0A00014D  // Avalonia.Controls.Border::set_CornerRadius
  IL_1E42: dup
  IL_1E43: newobj 0x0A0004C0  // Avalonia.Controls.Image::.ctor
  IL_1E48: dup
  IL_1E49: stloc.s 81
  IL_1E4B: dup
  IL_1E4C: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_1E51: callvirt 0x0A00014F  // Avalonia.Controls.Decorator::set_Child
  IL_1E56: pop
  IL_1E57: ldloc.s 81
  IL_1E59: dup
  IL_1E5A: dup
  IL_1E5B: dup
  IL_1E5C: ldstr 0x700195C4  // "ArtPreview"
  IL_1E61: callvirt 0x0A00013C  // Avalonia.StyledElement::set_Name
  IL_1E66: stloc.s 7
  IL_1E68: ldloc.0
  IL_1E69: ldfld 0x0A00088A  // ::AvaloniaNameScope
  IL_1E6E: ldstr 0x700195C4  // "ArtPreview"
  IL_1E73: ldloc.s 7
  IL_1E75: callvirt 0x0A00013E  // Avalonia.Controls.INameScope::Register
  IL_1E7A: ldc.i4.2
  IL_1E7B: callvirt 0x0A0004C1  // Avalonia.Controls.Image::set_Stretch
  IL_1E80: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_1E85: ldloc.0
  IL_1E86: callvirt 0x0A00088C  // ::PopParent
  IL_1E8B: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_1E90: dup
  IL_1E91: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_1E96: newobj 0x0A00029A  // Avalonia.Controls.WrapPanel::.ctor
  IL_1E9B: dup
  IL_1E9C: stloc.s 82
  IL_1E9E: dup
  IL_1E9F: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_1EA4: callvirt 0x0A000130  // ::Add
  IL_1EA9: pop
  IL_1EAA: ldloc.s 82
  IL_1EAC: dup
  IL_1EAD: dup
  IL_1EAE: ldc.i4.2
  IL_1EAF: call 0x0A00013A  // Avalonia.Controls.Grid::SetRow
  IL_1EB4: dup
  IL_1EB5: ldc.i4.0
  IL_1EB6: callvirt 0x0A0004C8  // Avalonia.Controls.WrapPanel::set_Orientation
  IL_1EBB: dup
  IL_1EBC: dup
  IL_1EBD: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_1EC2: newobj 0x0A000154  // Avalonia.Controls.Button::.ctor
  IL_1EC7: dup
  IL_1EC8: stloc.s 83
  IL_1ECA: dup
  IL_1ECB: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_1ED0: callvirt 0x0A000130  // ::Add
  IL_1ED5: pop
  IL_1ED6: ldloc.s 83
  IL_1ED8: dup
  IL_1ED9: dup
  IL_1EDA: ldstr 0x700199ED  // "左转 90°"
  IL_1EDF: callvirt 0x0A000125  // Avalonia.Controls.ContentControl::set_Content
  IL_1EE4: dup
  IL_1EE5: ldloc.s 18
  IL_1EE7: ldfld 0x0A000156  // Avalonia.Controls.Button::ClickEvent
  IL_1EEC: ldloc.0
  IL_1EED: ldfld 0x0A000885  // ::RootObject
  IL_1EF2: ldftn 0x06000BDA  // RuinaModStudio.Views.V10PanelWindow::RotateLeft_Click
  IL_1EF8: newobj 0x0A000157  // ::.ctor
  IL_1EFD: ldc.i4.5
  IL_1EFE: ldc.i4.0
  IL_1EFF: callvirt 0x0A000158  // Avalonia.Interactivity.Interactive::AddHandler
  IL_1F04: ldc.r8 0x0.0p+0
  IL_1F0D: ldc.r8 0x0.0p+0
  IL_1F16: ldc.r8 0x1.0000000000000p+3
  IL_1F1F: ldc.r8 0x0.0p+0
  IL_1F28: newobj 0x0A000090  // Avalonia.Thickness::.ctor
  IL_1F2D: callvirt 0x0A000126  // Avalonia.Layout.Layoutable::set_Margin
  IL_1F32: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_1F37: dup
  IL_1F38: dup
  IL_1F39: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_1F3E: newobj 0x0A000154  // Avalonia.Controls.Button::.ctor
  IL_1F43: dup
  IL_1F44: stloc.s 84
  IL_1F46: dup
  IL_1F47: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_1F4C: callvirt 0x0A000130  // ::Add
  IL_1F51: pop
  IL_1F52: ldloc.s 84
  IL_1F54: dup
  IL_1F55: dup
  IL_1F56: ldstr 0x700199FB  // "右转 90°"
  IL_1F5B: callvirt 0x0A000125  // Avalonia.Controls.ContentControl::set_Content
  IL_1F60: dup
  IL_1F61: ldloc.s 18
  IL_1F63: ldfld 0x0A000156  // Avalonia.Controls.Button::ClickEvent
  IL_1F68: ldloc.0
  IL_1F69: ldfld 0x0A000885  // ::RootObject
  IL_1F6E: ldftn 0x06000BDB  // RuinaModStudio.Views.V10PanelWindow::RotateRight_Click
  IL_1F74: newobj 0x0A000157  // ::.ctor
  IL_1F79: ldc.i4.5
  IL_1F7A: ldc.i4.0
  IL_1F7B: callvirt 0x0A000158  // Avalonia.Interactivity.Interactive::AddHandler
  IL_1F80: ldc.r8 0x0.0p+0
  IL_1F89: ldc.r8 0x0.0p+0
  IL_1F92: ldc.r8 0x1.0000000000000p+3
  IL_1F9B: ldc.r8 0x0.0p+0
  IL_1FA4: newobj 0x0A000090  // Avalonia.Thickness::.ctor
  IL_1FA9: callvirt 0x0A000126  // Avalonia.Layout.Layoutable::set_Margin
  IL_1FAE: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_1FB3: dup
  IL_1FB4: dup
  IL_1FB5: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_1FBA: newobj 0x0A000154  // Avalonia.Controls.Button::.ctor
  IL_1FBF: dup
  IL_1FC0: stloc.s 85
  IL_1FC2: dup
  IL_1FC3: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_1FC8: callvirt 0x0A000130  // ::Add
  IL_1FCD: pop
  IL_1FCE: ldloc.s 85
  IL_1FD0: dup
  IL_1FD1: dup
  IL_1FD2: ldstr 0x70012E9D  // "水平翻转"
  IL_1FD7: callvirt 0x0A000125  // Avalonia.Controls.ContentControl::set_Content
  IL_1FDC: dup
  IL_1FDD: ldloc.s 18
  IL_1FDF: ldfld 0x0A000156  // Avalonia.Controls.Button::ClickEvent
  IL_1FE4: ldloc.0
  IL_1FE5: ldfld 0x0A000885  // ::RootObject
  IL_1FEA: ldftn 0x06000BDC  // RuinaModStudio.Views.V10PanelWindow::FlipH_Click
  IL_1FF0: newobj 0x0A000157  // ::.ctor
  IL_1FF5: ldc.i4.5
  IL_1FF6: ldc.i4.0
  IL_1FF7: callvirt 0x0A000158  // Avalonia.Interactivity.Interactive::AddHandler
  IL_1FFC: ldc.r8 0x0.0p+0
  IL_2005: ldc.r8 0x0.0p+0
  IL_200E: ldc.r8 0x1.0000000000000p+3
  IL_2017: ldc.r8 0x0.0p+0
  IL_2020: newobj 0x0A000090  // Avalonia.Thickness::.ctor
  IL_2025: callvirt 0x0A000126  // Avalonia.Layout.Layoutable::set_Margin
  IL_202A: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_202F: dup
  IL_2030: dup
  IL_2031: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_2036: newobj 0x0A000154  // Avalonia.Controls.Button::.ctor
  IL_203B: dup
  IL_203C: stloc.s 86
  IL_203E: dup
  IL_203F: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_2044: callvirt 0x0A000130  // ::Add
  IL_2049: pop
  IL_204A: ldloc.s 86
  IL_204C: dup
  IL_204D: dup
  IL_204E: ldstr 0x70019A09  // "加标题…"
  IL_2053: callvirt 0x0A000125  // Avalonia.Controls.ContentControl::set_Content
  IL_2058: dup
  IL_2059: ldloc.s 18
  IL_205B: ldfld 0x0A000156  // Avalonia.Controls.Button::ClickEvent
  IL_2060: ldloc.0
  IL_2061: ldfld 0x0A000885  // ::RootObject
  IL_2066: ldftn 0x06000BDF  // RuinaModStudio.Views.V10PanelWindow::AddTitle_Click
  IL_206C: newobj 0x0A000157  // ::.ctor
  IL_2071: ldc.i4.5
  IL_2072: ldc.i4.0
  IL_2073: callvirt 0x0A000158  // Avalonia.Interactivity.Interactive::AddHandler
  IL_2078: ldc.r8 0x0.0p+0
  IL_2081: ldc.r8 0x0.0p+0
  IL_208A: ldc.r8 0x1.0000000000000p+3
  IL_2093: ldc.r8 0x0.0p+0
  IL_209C: newobj 0x0A000090  // Avalonia.Thickness::.ctor
  IL_20A1: callvirt 0x0A000126  // Avalonia.Layout.Layoutable::set_Margin
  IL_20A6: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_20AB: dup
  IL_20AC: dup
  IL_20AD: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_20B2: newobj 0x0A000154  // Avalonia.Controls.Button::.ctor
  IL_20B7: dup
  IL_20B8: stloc.s 87
  IL_20BA: dup
  IL_20BB: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_20C0: callvirt 0x0A000130  // ::Add
  IL_20C5: pop
  IL_20C6: ldloc.s 87
  IL_20C8: dup
  IL_20C9: dup
  IL_20CA: ldstr 0x70019A13  // "加边框"
  IL_20CF: callvirt 0x0A000125  // Avalonia.Controls.ContentControl::set_Content
  IL_20D4: dup
  IL_20D5: ldloc.s 18
  IL_20D7: ldfld 0x0A000156  // Avalonia.Controls.Button::ClickEvent
  IL_20DC: ldloc.0
  IL_20DD: ldfld 0x0A000885  // ::RootObject
  IL_20E2: ldftn 0x06000BE3  // RuinaModStudio.Views.V10PanelWindow::AddBorder_Click
  IL_20E8: newobj 0x0A000157  // ::.ctor
  IL_20ED: ldc.i4.5
  IL_20EE: ldc.i4.0
  IL_20EF: callvirt 0x0A000158  // Avalonia.Interactivity.Interactive::AddHandler
  IL_20F4: ldc.r8 0x0.0p+0
  IL_20FD: ldc.r8 0x0.0p+0
  IL_2106: ldc.r8 0x1.0000000000000p+3
  IL_210F: ldc.r8 0x0.0p+0
  IL_2118: newobj 0x0A000090  // Avalonia.Thickness::.ctor
  IL_211D: callvirt 0x0A000126  // Avalonia.Layout.Layoutable::set_Margin
  IL_2122: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_2127: dup
  IL_2128: dup
  IL_2129: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_212E: newobj 0x0A000132  // Avalonia.Controls.TextBlock::.ctor
  IL_2133: dup
  IL_2134: stloc.s 88
  IL_2136: dup
  IL_2137: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_213C: callvirt 0x0A000130  // ::Add
  IL_2141: pop
  IL_2142: ldloc.s 88
  IL_2144: dup
  IL_2145: dup
  IL_2146: ldstr 0x70019A1B  // "黑框长度(px)"
  IL_214B: callvirt 0x0A00010C  // Avalonia.Controls.TextBlock::set_Text
  IL_2150: dup
  IL_2151: ldc.i4.2
  IL_2152: callvirt 0x0A0001C0  // Avalonia.Layout.Layoutable::set_VerticalAlignment
  IL_2157: ldc.r8 0x0.0p+0
  IL_2160: ldc.r8 0x0.0p+0
  IL_2169: ldc.r8 0x1.0000000000000p+2
  IL_2172: ldc.r8 0x0.0p+0
  IL_217B: newobj 0x0A000090  // Avalonia.Thickness::.ctor
  IL_2180: callvirt 0x0A000126  // Avalonia.Layout.Layoutable::set_Margin
  IL_2185: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_218A: dup
  IL_218B: dup
  IL_218C: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_2191: newobj 0x0A00013B  // Avalonia.Controls.TextBox::.ctor
  IL_2196: dup
  IL_2197: stloc.s 89
  IL_2199: dup
  IL_219A: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_219F: callvirt 0x0A000130  // ::Add
  IL_21A4: pop
  IL_21A5: ldloc.s 89
  IL_21A7: dup
  IL_21A8: dup
  IL_21A9: dup
  IL_21AA: ldstr 0x700195DA  // "FrameLength"
  IL_21AF: callvirt 0x0A00013C  // Avalonia.StyledElement::set_Name
  IL_21B4: stloc.s 7
  IL_21B6: ldloc.0
  IL_21B7: ldfld 0x0A00088A  // ::AvaloniaNameScope
  IL_21BC: ldstr 0x700195DA  // "FrameLength"
  IL_21C1: ldloc.s 7
  IL_21C3: callvirt 0x0A00013E  // Avalonia.Controls.INameScope::Register
  IL_21C8: dup
  IL_21C9: ldc.r8 0x1.4000000000000p+6
  IL_21D2: callvirt 0x0A00011D  // Avalonia.Layout.Layoutable::set_Width
  IL_21D7: dup
  IL_21D8: ldc.i4.2
  IL_21D9: callvirt 0x0A00022E  // Avalonia.Controls.TextBox::set_VerticalContentAlignment
  IL_21DE: dup
  IL_21DF: ldstr 0x7000DCA4  // "36"
  IL_21E4: callvirt 0x0A000106  // Avalonia.Controls.TextBox::set_Text
  IL_21E9: ldc.r8 0x0.0p+0
  IL_21F2: ldc.r8 0x0.0p+0
  IL_21FB: ldc.r8 0x1.0000000000000p+3
  IL_2204: ldc.r8 0x0.0p+0
  IL_220D: newobj 0x0A000090  // Avalonia.Thickness::.ctor
  IL_2212: callvirt 0x0A000126  // Avalonia.Layout.Layoutable::set_Margin
  IL_2217: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_221C: dup
  IL_221D: dup
  IL_221E: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_2223: newobj 0x0A000154  // Avalonia.Controls.Button::.ctor
  IL_2228: dup
  IL_2229: stloc.s 90
  IL_222B: dup
  IL_222C: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_2231: callvirt 0x0A000130  // ::Add
  IL_2236: pop
  IL_2237: ldloc.s 90
  IL_2239: dup
  IL_223A: dup
  IL_223B: ldstr 0x70019A2D  // "应用黑框"
  IL_2240: callvirt 0x0A000125  // Avalonia.Controls.ContentControl::set_Content
  IL_2245: dup
  IL_2246: ldloc.s 18
  IL_2248: ldfld 0x0A000156  // Avalonia.Controls.Button::ClickEvent
  IL_224D: ldloc.0
  IL_224E: ldfld 0x0A000885  // ::RootObject
  IL_2253: ldftn 0x06000BE0  // RuinaModStudio.Views.V10PanelWindow::ApplyFrame_Click
  IL_2259: newobj 0x0A000157  // ::.ctor
  IL_225E: ldc.i4.5
  IL_225F: ldc.i4.0
  IL_2260: callvirt 0x0A000158  // Avalonia.Interactivity.Interactive::AddHandler
  IL_2265: ldc.r8 0x0.0p+0
  IL_226E: ldc.r8 0x0.0p+0
  IL_2277: ldc.r8 0x1.0000000000000p+3
  IL_2280: ldc.r8 0x0.0p+0
  IL_2289: newobj 0x0A000090  // Avalonia.Thickness::.ctor
  IL_228E: callvirt 0x0A000126  // Avalonia.Layout.Layoutable::set_Margin
  IL_2293: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_2298: dup
  IL_2299: dup
  IL_229A: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_229F: newobj 0x0A000154  // Avalonia.Controls.Button::.ctor
  IL_22A4: dup
  IL_22A5: stloc.s 91
  IL_22A7: dup
  IL_22A8: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_22AD: callvirt 0x0A000130  // ::Add
  IL_22B2: pop
  IL_22B3: ldloc.s 91
  IL_22B5: dup
  IL_22B6: dup
  IL_22B7: callvirt 0x0A000137  // Avalonia.StyledElement::get_Classes
  IL_22BC: ldstr 0x7000068A  // "primary"
  IL_22C1: callvirt 0x0A000138  // Avalonia.Controls.Classes::Add
  IL_22C6: dup
  IL_22C7: ldstr 0x70019A37  // "保存为新图片"
  IL_22CC: callvirt 0x0A000125  // Avalonia.Controls.ContentControl::set_Content
  IL_22D1: dup
  IL_22D2: ldloc.s 18
  IL_22D4: ldfld 0x0A000156  // Avalonia.Controls.Button::ClickEvent
  IL_22D9: ldloc.0
  IL_22DA: ldfld 0x0A000885  // ::RootObject
  IL_22DF: ldftn 0x06000BE5  // RuinaModStudio.Views.V10PanelWindow::SaveArt_Click
  IL_22E5: newobj 0x0A000157  // ::.ctor
  IL_22EA: ldc.i4.5
  IL_22EB: ldc.i4.0
  IL_22EC: callvirt 0x0A000158  // Avalonia.Interactivity.Interactive::AddHandler
  IL_22F1: ldc.r8 0x0.0p+0
  IL_22FA: ldc.r8 0x0.0p+0
  IL_2303: ldc.r8 0x1.0000000000000p+3
  IL_230C: ldc.r8 0x0.0p+0
  IL_2315: newobj 0x0A000090  // Avalonia.Thickness::.ctor
  IL_231A: callvirt 0x0A000126  // Avalonia.Layout.Layoutable::set_Margin
  IL_231F: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_2324: dup
  IL_2325: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_232A: newobj 0x0A000132  // Avalonia.Controls.TextBlock::.ctor
  IL_232F: dup
  IL_2330: stloc.s 92
  IL_2332: dup
  IL_2333: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_2338: callvirt 0x0A000130  // ::Add
  IL_233D: pop
  IL_233E: ldloc.s 92
  IL_2340: dup
  IL_2341: dup
  IL_2342: dup
  IL_2343: ldstr 0x700195F2  // "ArtStatus"
  IL_2348: callvirt 0x0A00013C  // Avalonia.StyledElement::set_Name
  IL_234D: stloc.s 7
  IL_234F: ldloc.0
  IL_2350: ldfld 0x0A00088A  // ::AvaloniaNameScope
  IL_2355: ldstr 0x700195F2  // "ArtStatus"
  IL_235A: ldloc.s 7
  IL_235C: callvirt 0x0A00013E  // Avalonia.Controls.INameScope::Register
  IL_2361: dup
  IL_2362: callvirt 0x0A000137  // Avalonia.StyledElement::get_Classes
  IL_2367: ldstr 0x700006A6  // "muted"
  IL_236C: callvirt 0x0A000138  // Avalonia.Controls.Classes::Add
  IL_2371: ldc.i4.2
  IL_2372: callvirt 0x0A0001C0  // Avalonia.Layout.Layoutable::set_VerticalAlignment
  IL_2377: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_237C: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_2381: ldloc.0
  IL_2382: callvirt 0x0A00088C  // ::PopParent
  IL_2387: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_238C: ldloc.0
  IL_238D: callvirt 0x0A00088C  // ::PopParent
  IL_2392: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_2397: dup
  IL_2398: callvirt 0x0A0001A2  // Avalonia.Controls.ItemsControl::get_Items
  IL_239D: newobj 0x0A00088B  // Avalonia.Controls.TabItem::.ctor
  IL_23A2: dup
  IL_23A3: stloc.s 93
  IL_23A5: dup
  IL_23A6: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_23AB: callvirt 0x0A0001A4  // Avalonia.Controls.ItemCollection::Add
  IL_23B0: pop
  IL_23B1: pop
  IL_23B2: ldloc.s 93
  IL_23B4: dup
  IL_23B5: stloc.s 21
  IL_23B7: ldloc.0
  IL_23B8: ldloc.s 21
  IL_23BA: callvirt 0x0A000887  // ::PushParent
  IL_23BF: ldloc.s 21
  IL_23C1: dup
  IL_23C2: ldstr 0x70019A45  // "效果预设库"
  IL_23C7: callvirt 0x0A000763  // Avalonia.Controls.Primitives.HeaderedContentControl::set_Header
  IL_23CC: dup
  IL_23CD: newobj 0x0A000124  // Avalonia.Controls.Grid::.ctor
  IL_23D2: dup
  IL_23D3: stloc.s 94
  IL_23D5: dup
  IL_23D6: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_23DB: callvirt 0x0A000125  // Avalonia.Controls.ContentControl::set_Content
  IL_23E0: pop
  IL_23E1: ldloc.s 94
  IL_23E3: dup
  IL_23E4: stloc.3
  IL_23E5: ldloc.0
  IL_23E6: ldloc.3
  IL_23E7: callvirt 0x0A000887  // ::PushParent
  IL_23EC: ldloc.3
  IL_23ED: dup
  IL_23EE: ldc.r8 0x1.8000000000000p+3
  IL_23F7: ldc.r8 0x1.8000000000000p+3
  IL_2400: ldc.r8 0x1.8000000000000p+3
  IL_2409: ldc.r8 0x1.8000000000000p+3
  IL_2412: newobj 0x0A000090  // Avalonia.Thickness::.ctor
  IL_2417: callvirt 0x0A000126  // Avalonia.Layout.Layoutable::set_Margin
  IL_241C: dup
  IL_241D: newobj 0x0A000127  // Avalonia.Controls.RowDefinitions::.ctor
  IL_2422: dup
  IL_2423: ldc.i4.4
  IL_2424: callvirt 0x0A000128  // ::set_Capacity
  IL_2429: dup
  IL_242A: ldc.r8 0x0.0p+0
  IL_2433: ldc.i4.0
  IL_2434: newobj 0x0A000129  // Avalonia.Controls.GridLength::.ctor
  IL_2439: newobj 0x0A00012A  // Avalonia.Controls.RowDefinition::.ctor
  IL_243E: callvirt 0x0A00012B  // ::Add
  IL_2443: dup
  IL_2444: ldc.r8 0x0.0p+0
  IL_244D: ldc.i4.0
  IL_244E: newobj 0x0A000129  // Avalonia.Controls.GridLength::.ctor
  IL_2453: newobj 0x0A00012A  // Avalonia.Controls.RowDefinition::.ctor
  IL_2458: callvirt 0x0A00012B  // ::Add
  IL_245D: dup
  IL_245E: ldc.r8 0x0.0p+0
  IL_2467: ldc.i4.0
  IL_2468: newobj 0x0A000129  // Avalonia.Controls.GridLength::.ctor
  IL_246D: newobj 0x0A00012A  // Avalonia.Controls.RowDefinition::.ctor
  IL_2472: callvirt 0x0A00012B  // ::Add
  IL_2477: dup
  IL_2478: ldc.r8 0x1.0000000000000p+0
  IL_2481: ldc.i4.2
  IL_2482: newobj 0x0A000129  // Avalonia.Controls.GridLength::.ctor
  IL_2487: newobj 0x0A00012A  // Avalonia.Controls.RowDefinition::.ctor
  IL_248C: callvirt 0x0A00012B  // ::Add
  IL_2491: callvirt 0x0A00012C  // Avalonia.Controls.Grid::set_RowDefinitions
  IL_2496: dup
  IL_2497: ldc.r8 0x1.4000000000000p+3
  IL_24A0: callvirt 0x0A00012D  // Avalonia.Controls.Grid::set_RowSpacing
  IL_24A5: dup
  IL_24A6: dup
  IL_24A7: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_24AC: newobj 0x0A000132  // Avalonia.Controls.TextBlock::.ctor
  IL_24B1: dup
  IL_24B2: stloc.s 95
  IL_24B4: dup
  IL_24B5: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_24BA: callvirt 0x0A000130  // ::Add
  IL_24BF: pop
  IL_24C0: ldloc.s 95
  IL_24C2: dup
  IL_24C3: dup
  IL_24C4: ldc.i4.1
  IL_24C5: callvirt 0x0A000136  // Avalonia.Controls.TextBlock::set_TextWrapping
  IL_24CA: dup
  IL_24CB: callvirt 0x0A000137  // Avalonia.StyledElement::get_Classes
  IL_24D0: ldstr 0x700006A6  // "muted"
  IL_24D5: callvirt 0x0A000138  // Avalonia.Controls.Classes::Add
  IL_24DA: ldstr 0x70019A51  // "内置官方书页使用时效果、骰子效果与被动能力预设，随程序保存在 RuinaData/Presets。可检索、查看说明，并快速写入当前编辑的书页或被动。"
  IL_24DF: callvirt 0x0A00010C  // Avalonia.Controls.TextBlock::set_Text
  IL_24E4: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_24E9: dup
  IL_24EA: dup
  IL_24EB: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_24F0: newobj 0x0A00012F  // Avalonia.Controls.StackPanel::.ctor
  IL_24F5: dup
  IL_24F6: stloc.s 96
  IL_24F8: dup
  IL_24F9: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_24FE: callvirt 0x0A000130  // ::Add
  IL_2503: pop
  IL_2504: ldloc.s 96
  IL_2506: dup
  IL_2507: dup
  IL_2508: ldc.i4.1
  IL_2509: call 0x0A00013A  // Avalonia.Controls.Grid::SetRow
  IL_250E: dup
  IL_250F: ldc.i4.0
  IL_2510: callvirt 0x0A000152  // Avalonia.Controls.StackPanel::set_Orientation
  IL_2515: dup
  IL_2516: ldc.r8 0x1.4000000000000p+3
  IL_251F: callvirt 0x0A000131  // Avalonia.Controls.StackPanel::set_Spacing
  IL_2524: dup
  IL_2525: dup
  IL_2526: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_252B: newobj 0x0A0001C1  // Avalonia.Controls.ComboBox::.ctor
  IL_2530: dup
  IL_2531: stloc.s 97
  IL_2533: dup
  IL_2534: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_2539: callvirt 0x0A000130  // ::Add
  IL_253E: pop
  IL_253F: ldloc.s 97
  IL_2541: dup
  IL_2542: dup
  IL_2543: dup
  IL_2544: ldstr 0x70019606  // "PresetCategory"
  IL_2549: callvirt 0x0A00013C  // Avalonia.StyledElement::set_Name
  IL_254E: stloc.s 7
  IL_2550: ldloc.0
  IL_2551: ldfld 0x0A00088A  // ::AvaloniaNameScope
  IL_2556: ldstr 0x70019606  // "PresetCategory"
  IL_255B: ldloc.s 7
  IL_255D: callvirt 0x0A00013E  // Avalonia.Controls.INameScope::Register
  IL_2562: dup
  IL_2563: ldc.r8 0x1.6800000000000p+7
  IL_256C: callvirt 0x0A00011D  // Avalonia.Layout.Layoutable::set_Width
  IL_2571: dup
  IL_2572: ldc.i4.0
  IL_2573: callvirt 0x0A000187  // Avalonia.Controls.Primitives.SelectingItemsControl::set_SelectedIndex
  IL_2578: dup
  IL_2579: ldloc.s 26
  IL_257B: ldfld 0x0A0001C3  // Avalonia.Controls.Primitives.SelectingItemsControl::SelectionChangedEvent
  IL_2580: ldloc.0
  IL_2581: ldfld 0x0A000885  // ::RootObject
  IL_2586: ldftn 0x06000BCE  // RuinaModStudio.Views.V10PanelWindow::PresetCategory_SelectionChanged
  IL_258C: newobj 0x0A0001C4  // ::.ctor
  IL_2591: ldc.i4.5
  IL_2592: ldc.i4.0
  IL_2593: callvirt 0x2B000025  // Avalonia.Interactivity.Interactive::AddHandler
  IL_2598: dup
  IL_2599: dup
  IL_259A: callvirt 0x0A0001A2  // Avalonia.Controls.ItemsControl::get_Items
  IL_259F: newobj 0x0A00022D  // Avalonia.Controls.ComboBoxItem::.ctor
  IL_25A4: dup
  IL_25A5: stloc.s 98
  IL_25A7: dup
  IL_25A8: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_25AD: callvirt 0x0A0001A4  // Avalonia.Controls.ItemCollection::Add
  IL_25B2: pop
  IL_25B3: pop
  IL_25B4: ldloc.s 98
  IL_25B6: dup
  IL_25B7: ldstr 0x7000235E  // "书页使用时效果"
  IL_25BC: callvirt 0x0A000125  // Avalonia.Controls.ContentControl::set_Content
  IL_25C1: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_25C6: dup
  IL_25C7: dup
  IL_25C8: callvirt 0x0A0001A2  // Avalonia.Controls.ItemsControl::get_Items
  IL_25CD: newobj 0x0A00022D  // Avalonia.Controls.ComboBoxItem::.ctor
  IL_25D2: dup
  IL_25D3: stloc.s 99
  IL_25D5: dup
  IL_25D6: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_25DB: callvirt 0x0A0001A4  // Avalonia.Controls.ItemCollection::Add
  IL_25E0: pop
  IL_25E1: pop
  IL_25E2: ldloc.s 99
  IL_25E4: dup
  IL_25E5: ldstr 0x7000236E  // "骰子效果"
  IL_25EA: callvirt 0x0A000125  // Avalonia.Controls.ContentControl::set_Content
  IL_25EF: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_25F4: dup
  IL_25F5: dup
  IL_25F6: callvirt 0x0A0001A2  // Avalonia.Controls.ItemsControl::get_Items
  IL_25FB: newobj 0x0A00022D  // Avalonia.Controls.ComboBoxItem::.ctor
  IL_2600: dup
  IL_2601: stloc.s 100
  IL_2603: dup
  IL_2604: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_2609: callvirt 0x0A0001A4  // Avalonia.Controls.ItemCollection::Add
  IL_260E: pop
  IL_260F: pop
  IL_2610: ldloc.s 100
  IL_2612: dup
  IL_2613: ldstr 0x70002378  // "被动能力"
  IL_2618: callvirt 0x0A000125  // Avalonia.Controls.ContentControl::set_Content
  IL_261D: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_2622: dup
  IL_2623: callvirt 0x0A0001A2  // Avalonia.Controls.ItemsControl::get_Items
  IL_2628: newobj 0x0A00022D  // Avalonia.Controls.ComboBoxItem::.ctor
  IL_262D: dup
  IL_262E: stloc.s 101
  IL_2630: dup
  IL_2631: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_2636: callvirt 0x0A0001A4  // Avalonia.Controls.ItemCollection::Add
  IL_263B: pop
  IL_263C: pop
  IL_263D: ldloc.s 101
  IL_263F: dup
  IL_2640: ldstr 0x70002382  // "全部"
  IL_2645: callvirt 0x0A000125  // Avalonia.Controls.ContentControl::set_Content
  IL_264A: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_264F: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_2654: dup
  IL_2655: dup
  IL_2656: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_265B: newobj 0x0A00013B  // Avalonia.Controls.TextBox::.ctor
  IL_2660: dup
  IL_2661: stloc.s 102
  IL_2663: dup
  IL_2664: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_2669: callvirt 0x0A000130  // ::Add
  IL_266E: pop
  IL_266F: ldloc.s 102
  IL_2671: dup
  IL_2672: dup
  IL_2673: dup
  IL_2674: ldstr 0x70019624  // "PresetSearch"
  IL_2679: callvirt 0x0A00013C  // Avalonia.StyledElement::set_Name
  IL_267E: stloc.s 7
  IL_2680: ldloc.0
  IL_2681: ldfld 0x0A00088A  // ::AvaloniaNameScope
  IL_2686: ldstr 0x70019624  // "PresetSearch"
  IL_268B: ldloc.s 7
  IL_268D: callvirt 0x0A00013E  // Avalonia.Controls.INameScope::Register
  IL_2692: dup
  IL_2693: ldc.r8 0x1.0400000000000p+8
  IL_269C: callvirt 0x0A00011D  // Avalonia.Layout.Layoutable::set_Width
  IL_26A1: dup
  IL_26A2: ldc.i4.2
  IL_26A3: callvirt 0x0A00022E  // Avalonia.Controls.TextBox::set_VerticalContentAlignment
  IL_26A8: dup
  IL_26A9: ldstr 0x70019AE8  // "搜索名称、说明或脚本类名"
  IL_26AE: callvirt 0x0A00013F  // Avalonia.Controls.TextBox::set_PlaceholderText
  IL_26B3: ldloc.s 32
  IL_26B5: ldfld 0x0A00022F  // Avalonia.Controls.TextBox::TextChangedEvent
  IL_26BA: ldloc.0
  IL_26BB: ldfld 0x0A000885  // ::RootObject
  IL_26C0: ldftn 0x06000BCF  // RuinaModStudio.Views.V10PanelWindow::PresetSearch_TextChanged
  IL_26C6: newobj 0x0A000102  // ::.ctor
  IL_26CB: ldc.i4.5
  IL_26CC: ldc.i4.0
  IL_26CD: callvirt 0x2B000038  // Avalonia.Interactivity.Interactive::AddHandler
  IL_26D2: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_26D7: dup
  IL_26D8: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_26DD: newobj 0x0A000154  // Avalonia.Controls.Button::.ctor
  IL_26E2: dup
  IL_26E3: stloc.s 103
  IL_26E5: dup
  IL_26E6: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_26EB: callvirt 0x0A000130  // ::Add
  IL_26F0: pop
  IL_26F1: ldloc.s 103
  IL_26F3: dup
  IL_26F4: dup
  IL_26F5: callvirt 0x0A000137  // Avalonia.StyledElement::get_Classes
  IL_26FA: ldstr 0x7000068A  // "primary"
  IL_26FF: callvirt 0x0A000138  // Avalonia.Controls.Classes::Add
  IL_2704: dup
  IL_2705: ldstr 0x70019B02  // "打开预设库"
  IL_270A: callvirt 0x0A000125  // Avalonia.Controls.ContentControl::set_Content
  IL_270F: ldloc.s 18
  IL_2711: ldfld 0x0A000156  // Avalonia.Controls.Button::ClickEvent
  IL_2716: ldloc.0
  IL_2717: ldfld 0x0A000885  // ::RootObject
  IL_271C: ldftn 0x06000BCD  // RuinaModStudio.Views.V10PanelWindow::OpenPresets_Click
  IL_2722: newobj 0x0A000157  // ::.ctor
  IL_2727: ldc.i4.5
  IL_2728: ldc.i4.0
  IL_2729: callvirt 0x0A000158  // Avalonia.Interactivity.Interactive::AddHandler
  IL_272E: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_2733: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_2738: dup
  IL_2739: dup
  IL_273A: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_273F: newobj 0x0A000132  // Avalonia.Controls.TextBlock::.ctor
  IL_2744: dup
  IL_2745: stloc.s 104
  IL_2747: dup
  IL_2748: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_274D: callvirt 0x0A000130  // ::Add
  IL_2752: pop
  IL_2753: ldloc.s 104
  IL_2755: dup
  IL_2756: dup
  IL_2757: dup
  IL_2758: ldstr 0x7001963E  // "PresetHint"
  IL_275D: callvirt 0x0A00013C  // Avalonia.StyledElement::set_Name
  IL_2762: stloc.s 7
  IL_2764: ldloc.0
  IL_2765: ldfld 0x0A00088A  // ::AvaloniaNameScope
  IL_276A: ldstr 0x7001963E  // "PresetHint"
  IL_276F: ldloc.s 7
  IL_2771: callvirt 0x0A00013E  // Avalonia.Controls.INameScope::Register
  IL_2776: dup
  IL_2777: ldc.i4.2
  IL_2778: call 0x0A00013A  // Avalonia.Controls.Grid::SetRow
  IL_277D: dup
  IL_277E: callvirt 0x0A000137  // Avalonia.StyledElement::get_Classes
  IL_2783: ldstr 0x700006A6  // "muted"
  IL_2788: callvirt 0x0A000138  // Avalonia.Controls.Classes::Add
  IL_278D: ldstr 0x70019B0E  // "预设库窗口可把条目应用到当前编辑的书页脚本、骰子说明或被动描述。"
  IL_2792: callvirt 0x0A00010C  // Avalonia.Controls.TextBlock::set_Text
  IL_2797: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_279C: dup
  IL_279D: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_27A2: newobj 0x0A0001C2  // Avalonia.Controls.ListBox::.ctor
  IL_27A7: dup
  IL_27A8: stloc.s 105
  IL_27AA: dup
  IL_27AB: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_27B0: callvirt 0x0A000130  // ::Add
  IL_27B5: pop
  IL_27B6: ldloc.s 105
  IL_27B8: dup
  IL_27B9: stloc.s 46
  IL_27BB: ldloc.0
  IL_27BC: ldloc.s 46
  IL_27BE: callvirt 0x0A000887  // ::PushParent
  IL_27C3: ldloc.s 46
  IL_27C5: dup
  IL_27C6: dup
  IL_27C7: ldstr 0x70019654  // "PresetList"
  IL_27CC: callvirt 0x0A00013C  // Avalonia.StyledElement::set_Name
  IL_27D1: stloc.s 7
  IL_27D3: ldloc.0
  IL_27D4: ldfld 0x0A00088A  // ::AvaloniaNameScope
  IL_27D9: ldstr 0x70019654  // "PresetList"
  IL_27DE: ldloc.s 7
  IL_27E0: callvirt 0x0A00013E  // Avalonia.Controls.INameScope::Register
  IL_27E5: dup
  IL_27E6: ldc.i4.3
  IL_27E7: call 0x0A00013A  // Avalonia.Controls.Grid::SetRow
  IL_27EC: dup
  IL_27ED: ldsfld 0x0A000093  // Avalonia.Controls.Primitives.TemplatedControl::BorderBrushProperty
  IL_27F2: ldstr 0x700004B6  // "PanelBorderBrush"
  IL_27F7: newobj 0x0A000089  // Avalonia.Markup.Xaml.MarkupExtensions.DynamicResourceExtension::.ctor
  IL_27FC: dup
  IL_27FD: pop
  IL_27FE: ldloc.0
  IL_27FF: ldloc.0
  IL_2800: ldsfld 0x0A000093  // Avalonia.Controls.Primitives.TemplatedControl::BorderBrushProperty
  IL_2805: stfld 0x0A000888  // ::ProvideTargetProperty
  IL_280A: callvirt 0x0A00008B  // Avalonia.Markup.Xaml.MarkupExtensions.DynamicResourceExtension::ProvideValue
  IL_280F: ldloc.0
  IL_2810: ldnull
  IL_2811: stfld 0x0A000888  // ::ProvideTargetProperty
  IL_2816: callvirt 0x0A000122  // Avalonia.AvaloniaObject::Bind
  IL_281B: pop
  IL_281C: dup
  IL_281D: ldc.r8 0x1.0000000000000p+0
  IL_2826: ldc.r8 0x1.0000000000000p+0
  IL_282F: ldc.r8 0x1.0000000000000p+0
  IL_2838: ldc.r8 0x1.0000000000000p+0
  IL_2841: newobj 0x0A000090  // Avalonia.Thickness::.ctor
  IL_2846: callvirt 0x0A0001C6  // Avalonia.Controls.Primitives.TemplatedControl::set_BorderThickness
  IL_284B: dup
  IL_284C: ldc.r8 0x1.0000000000000p+3
  IL_2855: ldc.r8 0x1.0000000000000p+3
  IL_285E: ldc.r8 0x1.0000000000000p+3
  IL_2867: ldc.r8 0x1.0000000000000p+3
  IL_2870: newobj 0x0A000095  // Avalonia.CornerRadius::.ctor
  IL_2875: callvirt 0x0A000230  // Avalonia.Controls.Primitives.TemplatedControl::set_CornerRadius
  IL_287A: ldc.i4.0
  IL_287B: call 0x0A000231  // Avalonia.Controls.ScrollViewer::SetHorizontalScrollBarVisibility
  IL_2880: ldloc.0
  IL_2881: callvirt 0x0A00088C  // ::PopParent
  IL_2886: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_288B: ldloc.0
  IL_288C: callvirt 0x0A00088C  // ::PopParent
  IL_2891: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_2896: ldloc.0
  IL_2897: callvirt 0x0A00088C  // ::PopParent
  IL_289C: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_28A1: ldloc.0
  IL_28A2: callvirt 0x0A00088C  // ::PopParent
  IL_28A7: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_28AC: ldloc.0
  IL_28AD: callvirt 0x0A00088C  // ::PopParent
  IL_28B2: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_28B7: ldloc.0
  IL_28B8: callvirt 0x0A00088C  // ::PopParent
  IL_28BD: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_28C2: isinst 0x0100002C  // Avalonia.StyledElement
  IL_28C7: dup
  IL_28C8: stloc.s 106
  IL_28CA: brfalse IL_28DC
  IL_28CF: ldloc.s 106
  IL_28D1: ldloc.0
  IL_28D2: ldfld 0x0A00088A  // ::AvaloniaNameScope
  IL_28D7: call 0x0A0000AA  // Avalonia.Controls.NameScope::SetNameScope
  IL_28DC: ldloc.0
  IL_28DD: ldfld 0x0A00088A  // ::AvaloniaNameScope
  IL_28E2: callvirt 0x0A0000AB  // Avalonia.Controls.INameScope::Complete
  IL_28E7: ret
.end

.method 0x06000BFE RuinaModStudio.Views.V10PanelWindow::!XamlIlPopulateTrampoline
.header 0x2 8 0x0
  IL_0000: ldsfld 0x04000F3E  // RuinaModStudio.Views.V10PanelWindow::!XamlIlPopulateOverride
  IL_0005: brfalse IL_0016
  IL_000A: ldsfld 0x04000F3E  // RuinaModStudio.Views.V10PanelWindow::!XamlIlPopulateOverride
  IL_000F: ldarg.0
  IL_0010: call 0x0A0000AC  // ::Invoke
  IL_0015: ret
  IL_0016: nop
  IL_0017: ldnull
  IL_0018: call 0x0A000080  // Avalonia.Markup.Xaml.XamlIl.Runtime.XamlIlRuntimeHelpers::CreateRootServiceProviderV3
  IL_001D: ldarg.0
  IL_001E: call 0x06000BFD  // RuinaModStudio.Views.V10PanelWindow::!XamlIlPopulate
  IL_0023: ret
.end

.method 0x06000BFF <>c::.cctor
.header 0x2 8 0x0
  IL_0000: newobj 0x06000C00  // <>c::.ctor
  IL_0005: stsfld 0x04000F3F  // <>c::<>9
  IL_000A: ret
.end

.method 0x06000C02 <>c::<RefreshPresetList>b__8_2
.header 0x3013 3 0x11000012
  IL_0000: ldloca.s 0
  IL_0002: ldc.i4.6
  IL_0003: ldc.i4.3
  IL_0004: call 0x0A0000C7  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::.ctor
  IL_0009: ldloca.s 0
  IL_000B: ldstr 0x700007A6  // "["
  IL_0010: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_0015: ldloca.s 0
  IL_0017: ldarg.1
  IL_0018: callvirt 0x06001AF3  // RuinaModStudio.Models.EffectPreset::get_Category
  IL_001D: call 0x060012CE  // RuinaModStudio.Services.EffectPresetService::CategoryName
  IL_0022: call 0x0A0000CB  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_0027: ldloca.s 0
  IL_0029: ldstr 0x700007AE  // "] "
  IL_002E: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_0033: ldloca.s 0
  IL_0035: ldarg.1
  IL_0036: callvirt 0x06001AF5  // RuinaModStudio.Models.EffectPreset::get_Name
  IL_003B: call 0x0A0000CB  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_0040: ldloca.s 0
  IL_0042: ldstr 0x70019B50  // " — "
  IL_0047: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_004C: ldloca.s 0
  IL_004E: ldarg.1
  IL_004F: callvirt 0x06001AF7  // RuinaModStudio.Models.EffectPreset::get_Description
  IL_0054: call 0x0A0000CB  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_0059: ldloca.s 0
  IL_005B: call 0x0A0000CE  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::ToStringAndClear
  IL_0060: ret
.end

.method 0x06000C03 <>c::<RunCompare_Click>b__16_0
.header 0x2 8 0x0
  IL_0000: ldstr 0x700007A6  // "["
  IL_0005: ldarg.1
  IL_0006: callvirt 0x06001A1A  // DiffRow::get_Status
  IL_000B: ldstr 0x700007AE  // "] "
  IL_0010: ldarg.1
  IL_0011: callvirt 0x06001A18  // DiffRow::get_File
  IL_0016: call 0x0A0002D2  // System.String::Concat
  IL_001B: ret
.end

.method 0x06000C04 <>c::<RotateLeft_Click>b__22_0
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: ldc.r4 -0x1.6800000000000p+6
  IL_0006: call 0x06000BDD  // RuinaModStudio.Views.V10PanelWindow::Rotate
  IL_000B: ret
.end

.method 0x06000C05 <>c::<RotateRight_Click>b__23_0
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: ldc.r4 0x1.6800000000000p+6
  IL_0006: call 0x06000BDD  // RuinaModStudio.Views.V10PanelWindow::Rotate
  IL_000B: ret
.end

.method 0x06000C06 <>c::<FlipH_Click>b__24_0
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: ldc.i4.1
  IL_0002: call 0x06000BDE  // RuinaModStudio.Views.V10PanelWindow::Flip
  IL_0007: ret
.end

.method 0x06000C07 <>c::<AddBorder_Click>b__31_0
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: ldsfld 0x0A00088D  // SkiaSharp.SKColors::DarkGoldenrod
  IL_0006: ldc.i4.2
  IL_0007: ldarg.1
  IL_0008: callvirt 0x0A00058E  // SkiaSharp.SKBitmap::get_Width
  IL_000D: ldc.i4.s 100
  IL_000F: div
  IL_0010: call 0x0A00019B  // System.Math::Max
  IL_0015: call 0x06000BE4  // RuinaModStudio.Views.V10PanelWindow::DrawBorder
  IL_001A: ret
.end

.method 0x06000C08 <>c::<Edits>b__51_0
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: callvirt 0x06000C3A  // RuinaModStudio.Views.BatchRow::get_Include
  IL_0006: ret
.end

.method 0x06000C0A <>c__DisplayClass13_0::<RefFind_Click>b__0
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: callvirt 0x06001A04  // ReferenceHit::get_Id
  IL_0006: ldarg.0
  IL_0007: ldfld 0x04000F48  // <>c__DisplayClass13_0::q
  IL_000C: ldc.i4.5
  IL_000D: callvirt 0x0A000238  // System.String::Contains
  IL_0012: brtrue.s IL_0027
  IL_0014: ldarg.1
  IL_0015: callvirt 0x06001A06  // ReferenceHit::get_Name
  IL_001A: ldarg.0
  IL_001B: ldfld 0x04000F48  // <>c__DisplayClass13_0::q
  IL_0020: ldc.i4.5
  IL_0021: callvirt 0x0A000238  // System.String::Contains
  IL_0026: ret
  IL_0027: ldc.i4.1
  IL_0028: ret
.end

.method 0x06000C0C <>c__DisplayClass27_0::<AddTitle_Click>b__0
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: ldarg.0
  IL_0002: ldfld 0x04000F49  // <>c__DisplayClass27_0::title
  IL_0007: call 0x06000BE2  // RuinaModStudio.Views.V10PanelWindow::DrawText
  IL_000C: ret
.end

.method 0x06000C0E <>c__DisplayClass28_0::<ApplyFrame_Click>b__0
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: ldarg.0
  IL_0002: ldfld 0x04000F4A  // <>c__DisplayClass28_0::length
  IL_0007: call 0x06000BE1  // RuinaModStudio.Views.V10PanelWindow::DrawFrame
  IL_000C: ret
.end

.method 0x06000C10 <>c__DisplayClass34_0::<ShowMessage>b__0
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04000F4B  // <>c__DisplayClass34_0::dialog
  IL_0006: callvirt 0x0A00010E  // Avalonia.Controls.Window::Close
  IL_000B: ret
.end

.method 0x06000C12 <>c__DisplayClass47_0::<ApplyBatchFilter>b__0
.header 0x3013 2 0x110003ab
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04000F4C  // <>c__DisplayClass47_0::<>4__this
  IL_0006: ldfld 0x04000F22  // RuinaModStudio.Views.V10PanelWindow::BatchCategory
  IL_000B: callvirt 0x0A000191  // Avalonia.Controls.Primitives.SelectingItemsControl::get_SelectedIndex
  IL_0010: stloc.1
  IL_0011: ldloc.1
  IL_0012: switch IL_0025,IL_0042,IL_005F
  IL_0023: br.s IL_007C
  IL_0025: ldarg.1
  IL_0026: callvirt 0x06000C38  // RuinaModStudio.Views.BatchRow::get_Item
  IL_002B: callvirt 0x06001496  // RuinaModStudio.Services.SheetItem::get_Key
  IL_0030: callvirt 0x060014F9  // RuinaModStudio.Services.RecordKey::get_Table
  IL_0035: ldstr 0x70004B1A  // "CardInfo"
  IL_003A: call 0x0A000062  // System.String::op_Equality
  IL_003F: stloc.0
  IL_0040: br.s IL_007E
  IL_0042: ldarg.1
  IL_0043: callvirt 0x06000C38  // RuinaModStudio.Views.BatchRow::get_Item
  IL_0048: callvirt 0x06001496  // RuinaModStudio.Services.SheetItem::get_Key
  IL_004D: callvirt 0x060014F9  // RuinaModStudio.Services.RecordKey::get_Table
  IL_0052: ldstr 0x70019B58  // "EquipPage_"
  IL_0057: callvirt 0x0A00047A  // System.String::StartsWith
  IL_005C: stloc.0
  IL_005D: br.s IL_007E
  IL_005F: ldarg.1
  IL_0060: callvirt 0x06000C38  // RuinaModStudio.Views.BatchRow::get_Item
  IL_0065: callvirt 0x06001496  // RuinaModStudio.Services.SheetItem::get_Key
  IL_006A: callvirt 0x060014F9  // RuinaModStudio.Services.RecordKey::get_Table
  IL_006F: ldstr 0x70002DA4  // "Passive"
  IL_0074: call 0x0A000062  // System.String::op_Equality
  IL_0079: stloc.0
  IL_007A: br.s IL_007E
  IL_007C: ldc.i4.1
  IL_007D: stloc.0
  IL_007E: ldloc.0
  IL_007F: ret
.end

.method 0x06000C13 <>c__DisplayClass47_0::<ApplyBatchFilter>b__1
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: callvirt 0x06000C3D  // RuinaModStudio.Views.BatchRow::get_Id
  IL_0006: ldarg.0
  IL_0007: ldfld 0x04000F4D  // <>c__DisplayClass47_0::filter
  IL_000C: ldc.i4.5
  IL_000D: callvirt 0x0A000238  // System.String::Contains
  IL_0012: brtrue.s IL_0027
  IL_0014: ldarg.1
  IL_0015: callvirt 0x06000C3E  // RuinaModStudio.Views.BatchRow::get_Name
  IL_001A: ldarg.0
  IL_001B: ldfld 0x04000F4D  // <>c__DisplayClass47_0::filter
  IL_0020: ldc.i4.5
  IL_0021: callvirt 0x0A000238  // System.String::Contains
  IL_0026: ret
  IL_0027: ldc.i4.1
  IL_0028: ret
.end

.method 0x06000C15 <>c__DisplayClass51_0::<Edits>b__1
.header 0x3013 7 0x11000020
  IL_0000: ldarg.1
  IL_0001: callvirt 0x06000C38  // RuinaModStudio.Views.BatchRow::get_Item
  IL_0006: callvirt 0x06001496  // RuinaModStudio.Services.SheetItem::get_Key
  IL_000B: ldarg.0
  IL_000C: ldfld 0x04000F4E  // <>c__DisplayClass51_0::<>4__this
  IL_0011: ldfld 0x04000F24  // RuinaModStudio.Views.V10PanelWindow::BatchNamePattern
  IL_0016: callvirt 0x0A000107  // Avalonia.Controls.TextBox::get_Text
  IL_001B: dup
  IL_001C: brtrue.s IL_0024
  IL_001E: pop
  IL_001F: ldstr 0x700012C1  // ""
  IL_0024: ldarg.0
  IL_0025: ldfld 0x04000F4F  // <>c__DisplayClass51_0::rarity
  IL_002A: ldarg.0
  IL_002B: ldfld 0x04000F4E  // <>c__DisplayClass51_0::<>4__this
  IL_0030: ldfld 0x04000F26  // RuinaModStudio.Views.V10PanelWindow::BatchFormula
  IL_0035: callvirt 0x0A000107  // Avalonia.Controls.TextBox::get_Text
  IL_003A: dup
  IL_003B: brtrue.s IL_0041
  IL_003D: pop
  IL_003E: ldnull
  IL_003F: br.s IL_0046
  IL_0041: call 0x0A000108  // System.String::Trim
  IL_0046: dup
  IL_0047: brtrue.s IL_004F
  IL_0049: pop
  IL_004A: ldstr 0x700012C1  // ""
  IL_004F: ldarg.0
  IL_0050: ldfld 0x04000F50  // <>c__DisplayClass51_0::first
  IL_0055: ldstr 0x700012C1  // ""
  IL_005A: call 0x0A000062  // System.String::op_Equality
  IL_005F: brtrue.s IL_0073
  IL_0061: ldarg.0
  IL_0062: ldfld 0x04000F51  // <>c__DisplayClass51_0::start
  IL_0067: ldarg.2
  IL_0068: add.ovf
  IL_0069: stloc.0
  IL_006A: ldloca.s 0
  IL_006C: call 0x0A0002C7  // System.Int32::ToString
  IL_0071: br.s IL_0078
  IL_0073: ldstr 0x700012C1  // ""
  IL_0078: ldarg.1
  IL_0079: callvirt 0x06000C41  // RuinaModStudio.Views.BatchRow::get_ReplaceBy
  IL_007E: dup
  IL_007F: brtrue.s IL_0085
  IL_0081: pop
  IL_0082: ldnull
  IL_0083: br.s IL_008A
  IL_0085: call 0x0A000108  // System.String::Trim
  IL_008A: dup
  IL_008B: brtrue.s IL_0093
  IL_008D: pop
  IL_008E: ldstr 0x700012C1  // ""
  IL_0093: newobj 0x0600147C  // RuinaModStudio.Services.SheetRow::.ctor
  IL_0098: ret
.end

.method 0x06000C17 <>c__DisplayClass52_0::<PreviewSheet>b__1
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04000F52  // <>c__DisplayClass52_0::panel
  IL_0006: ldc.i4.0
  IL_0007: box 0x010000D4  // System.Boolean
  IL_000C: callvirt 0x0A000160  // Avalonia.Controls.Window::Close
  IL_0011: ret
.end

.method 0x06000C18 <>c__DisplayClass52_0::<PreviewSheet>b__2
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04000F52  // <>c__DisplayClass52_0::panel
  IL_0006: ldc.i4.1
  IL_0007: box 0x010000D4  // System.Boolean
  IL_000C: callvirt 0x0A000160  // Avalonia.Controls.Window::Close
  IL_0011: ret
.end

.method 0x06000C1A <>c__DisplayClass8_0::<RefreshPresetList>b__0
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04000F53  // <>c__DisplayClass8_0::category
  IL_0006: callvirt 0x0A0000D0  // System.String::get_Length
  IL_000B: brfalse.s IL_001F
  IL_000D: ldarg.1
  IL_000E: callvirt 0x06001AF3  // RuinaModStudio.Models.EffectPreset::get_Category
  IL_0013: ldarg.0
  IL_0014: ldfld 0x04000F53  // <>c__DisplayClass8_0::category
  IL_0019: call 0x0A000062  // System.String::op_Equality
  IL_001E: ret
  IL_001F: ldc.i4.1
  IL_0020: ret
.end

.method 0x06000C1B <>c__DisplayClass8_0::<RefreshPresetList>b__1
.header 0x3013 3 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04000F54  // <>c__DisplayClass8_0::query
  IL_0006: callvirt 0x0A0000D0  // System.String::get_Length
  IL_000B: brfalse.s IL_0048
  IL_000D: ldarg.1
  IL_000E: callvirt 0x06001AF5  // RuinaModStudio.Models.EffectPreset::get_Name
  IL_0013: ldarg.0
  IL_0014: ldfld 0x04000F54  // <>c__DisplayClass8_0::query
  IL_0019: ldc.i4.5
  IL_001A: callvirt 0x0A000238  // System.String::Contains
  IL_001F: brtrue.s IL_0048
  IL_0021: ldarg.1
  IL_0022: callvirt 0x06001AF7  // RuinaModStudio.Models.EffectPreset::get_Description
  IL_0027: ldarg.0
  IL_0028: ldfld 0x04000F54  // <>c__DisplayClass8_0::query
  IL_002D: ldc.i4.5
  IL_002E: callvirt 0x0A000238  // System.String::Contains
  IL_0033: brtrue.s IL_0048
  IL_0035: ldarg.1
  IL_0036: callvirt 0x06001AF9  // RuinaModStudio.Models.EffectPreset::get_Script
  IL_003B: ldarg.0
  IL_003C: ldfld 0x04000F54  // <>c__DisplayClass8_0::query
  IL_0041: ldc.i4.5
  IL_0042: callvirt 0x0A000238  // System.String::Contains
  IL_0047: ret
  IL_0048: ldc.i4.1
  IL_0049: ret
.end

.method 0x06000C1C <AddTitle_Click>d__27::MoveNext
.header 0x301b 3 0x110003ac
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04000F55  // <AddTitle_Click>d__27::<>1__state
  IL_0006: stloc.0
  IL_0007: ldarg.0
  IL_0008: ldfld 0x04000F57  // <AddTitle_Click>d__27::<>4__this
  IL_000D: stloc.1
  IL_000E: ldloc.0
  IL_000F: brfalse.s IL_008C
  IL_0011: ldarg.0
  IL_0012: newobj 0x06000C0B  // <>c__DisplayClass27_0::.ctor
  IL_0017: stfld 0x04000F58  // <AddTitle_Click>d__27::<>8__1
  IL_001C: ldloc.1
  IL_001D: ldfld 0x04000F15  // RuinaModStudio.Views.V10PanelWindow::_art
  IL_0022: brtrue.s IL_0039
  IL_0024: ldloc.1
  IL_0025: ldfld 0x04000F39  // RuinaModStudio.Views.V10PanelWindow::ArtStatus
  IL_002A: ldstr 0x70019298  // "请先选择图片。"
  IL_002F: callvirt 0x0A00010C  // Avalonia.Controls.TextBlock::set_Text
  IL_0034: leave IL_0109
  IL_0039: ldstr 0x70019B6E  // "加标题"
  IL_003E: ldstr 0x70019B76  // "输入要叠加的标题文字："
  IL_0043: ldstr 0x70019B8E  // "My Card"
  IL_0048: newobj 0x06000B5B  // RuinaModStudio.Views.PromptWindow::.ctor
  IL_004D: dup
  IL_004E: ldc.i4.2
  IL_004F: callvirt 0x0A000123  // Avalonia.Controls.Window::set_WindowStartupLocation
  IL_0054: ldloc.1
  IL_0055: callvirt 0x2B000348  // Avalonia.Controls.Window::ShowDialog
  IL_005A: callvirt 0x0A0004EF  // ::GetAwaiter
  IL_005F: stloc.3
  IL_0060: ldloca.s 3
  IL_0062: call 0x0A0004F0  // ::get_IsCompleted
  IL_0067: brtrue.s IL_00A8
  IL_0069: ldarg.0
  IL_006A: ldc.i4.0
  IL_006B: dup
  IL_006C: stloc.0
  IL_006D: stfld 0x04000F55  // <AddTitle_Click>d__27::<>1__state
  IL_0072: ldarg.0
  IL_0073: ldloc.3
  IL_0074: stfld 0x04000F59  // <AddTitle_Click>d__27::<>u__1
  IL_0079: ldarg.0
  IL_007A: ldflda 0x04000F56  // <AddTitle_Click>d__27::<>t__builder
  IL_007F: ldloca.s 3
  IL_0081: ldarg.0
  IL_0082: call 0x2B0004C8  // System.Runtime.CompilerServices.AsyncVoidMethodBuilder::AwaitUnsafeOnCompleted
  IL_0087: leave IL_0123
  IL_008C: ldarg.0
  IL_008D: ldfld 0x04000F59  // <AddTitle_Click>d__27::<>u__1
  IL_0092: stloc.3
  IL_0093: ldarg.0
  IL_0094: ldflda 0x04000F59  // <AddTitle_Click>d__27::<>u__1
  IL_0099: initobj 0x1B00010F
  IL_009F: ldarg.0
  IL_00A0: ldc.i4.m1
  IL_00A1: dup
  IL_00A2: stloc.0
  IL_00A3: stfld 0x04000F55  // <AddTitle_Click>d__27::<>1__state
  IL_00A8: ldloca.s 3
  IL_00AA: call 0x0A0004F1  // ::GetResult
  IL_00AF: stloc.2
  IL_00B0: ldarg.0
  IL_00B1: ldfld 0x04000F58  // <AddTitle_Click>d__27::<>8__1
  IL_00B6: ldloc.2
  IL_00B7: stfld 0x04000F49  // <>c__DisplayClass27_0::title
  IL_00BC: ldarg.0
  IL_00BD: ldfld 0x04000F58  // <AddTitle_Click>d__27::<>8__1
  IL_00C2: ldfld 0x04000F49  // <>c__DisplayClass27_0::title
  IL_00C7: call 0x0A0000F8  // System.String::IsNullOrWhiteSpace
  IL_00CC: brfalse.s IL_00D0
  IL_00CE: leave.s IL_0109
  IL_00D0: ldloc.1
  IL_00D1: ldarg.0
  IL_00D2: ldfld 0x04000F58  // <AddTitle_Click>d__27::<>8__1
  IL_00D7: ldftn 0x06000C0C  // <>c__DisplayClass27_0::<AddTitle_Click>b__0
  IL_00DD: newobj 0x0A000862  // ::.ctor
  IL_00E2: call 0x06000BD9  // RuinaModStudio.Views.V10PanelWindow::TransformArt
  IL_00E7: leave.s IL_0109
  IL_00E9: stloc.s 4
  IL_00EB: ldarg.0
  IL_00EC: ldc.i4.s -2
  IL_00EE: stfld 0x04000F55  // <AddTitle_Click>d__27::<>1__state
  IL_00F3: ldarg.0
  IL_00F4: ldnull
  IL_00F5: stfld 0x04000F58  // <AddTitle_Click>d__27::<>8__1
  IL_00FA: ldarg.0
  IL_00FB: ldflda 0x04000F56  // <AddTitle_Click>d__27::<>t__builder
  IL_0100: ldloc.s 4
  IL_0102: call 0x0A000162  // System.Runtime.CompilerServices.AsyncVoidMethodBuilder::SetException
  IL_0107: leave.s IL_0123
  IL_0109: ldarg.0
  IL_010A: ldc.i4.s -2
  IL_010C: stfld 0x04000F55  // <AddTitle_Click>d__27::<>1__state
  IL_0111: ldarg.0
  IL_0112: ldnull
  IL_0113: stfld 0x04000F58  // <AddTitle_Click>d__27::<>8__1
  IL_0118: ldarg.0
  IL_0119: ldflda 0x04000F56  // <AddTitle_Click>d__27::<>t__builder
  IL_011E: call 0x0A000163  // System.Runtime.CompilerServices.AsyncVoidMethodBuilder::SetResult
  IL_0123: ret
.eh.small 0 14 219 233 32 16777305
.end

.method 0x06000C1D <AddTitle_Click>d__27::SetStateMachine
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldflda 0x04000F56  // <AddTitle_Click>d__27::<>t__builder
  IL_0006: ldarg.1
  IL_0007: call 0x0A000165  // System.Runtime.CompilerServices.AsyncVoidMethodBuilder::SetStateMachine
  IL_000C: ret
.end

.method 0x06000C1E <ApplyBatch_Click>d__54::MoveNext
.header 0x301b 3 0x110003ad
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04000F5A  // <ApplyBatch_Click>d__54::<>1__state
  IL_0006: stloc.0
  IL_0007: ldarg.0
  IL_0008: ldfld 0x04000F5C  // <ApplyBatch_Click>d__54::<>4__this
  IL_000D: stloc.1
  IL_000E: ldloc.0
  IL_000F: brfalse.s IL_0048
  IL_0011: ldloc.1
  IL_0012: ldc.i4.1
  IL_0013: ldc.i4.0
  IL_0014: call 0x06000BF2  // RuinaModStudio.Views.V10PanelWindow::PreviewSheet
  IL_0019: callvirt 0x0A0000D8  // System.Threading.Tasks.Task::GetAwaiter
  IL_001E: stloc.2
  IL_001F: ldloca.s 2
  IL_0021: call 0x0A00023C  // System.Runtime.CompilerServices.TaskAwaiter::get_IsCompleted
  IL_0026: brtrue.s IL_0064
  IL_0028: ldarg.0
  IL_0029: ldc.i4.0
  IL_002A: dup
  IL_002B: stloc.0
  IL_002C: stfld 0x04000F5A  // <ApplyBatch_Click>d__54::<>1__state
  IL_0031: ldarg.0
  IL_0032: ldloc.2
  IL_0033: stfld 0x04000F5D  // <ApplyBatch_Click>d__54::<>u__1
  IL_0038: ldarg.0
  IL_0039: ldflda 0x04000F5B  // <ApplyBatch_Click>d__54::<>t__builder
  IL_003E: ldloca.s 2
  IL_0040: ldarg.0
  IL_0041: call 0x2B0004C9  // System.Runtime.CompilerServices.AsyncVoidMethodBuilder::AwaitUnsafeOnCompleted
  IL_0046: leave.s IL_0097
  IL_0048: ldarg.0
  IL_0049: ldfld 0x04000F5D  // <ApplyBatch_Click>d__54::<>u__1
  IL_004E: stloc.2
  IL_004F: ldarg.0
  IL_0050: ldflda 0x04000F5D  // <ApplyBatch_Click>d__54::<>u__1
  IL_0055: initobj 0x01000070  // System.Runtime.CompilerServices.TaskAwaiter
  IL_005B: ldarg.0
  IL_005C: ldc.i4.m1
  IL_005D: dup
  IL_005E: stloc.0
  IL_005F: stfld 0x04000F5A  // <ApplyBatch_Click>d__54::<>1__state
  IL_0064: ldloca.s 2
  IL_0066: call 0x0A0000D9  // System.Runtime.CompilerServices.TaskAwaiter::GetResult
  IL_006B: leave.s IL_0084
  IL_006D: stloc.3
  IL_006E: ldarg.0
  IL_006F: ldc.i4.s -2
  IL_0071: stfld 0x04000F5A  // <ApplyBatch_Click>d__54::<>1__state
  IL_0076: ldarg.0
  IL_0077: ldflda 0x04000F5B  // <ApplyBatch_Click>d__54::<>t__builder
  IL_007C: ldloc.3
  IL_007D: call 0x0A000162  // System.Runtime.CompilerServices.AsyncVoidMethodBuilder::SetException
  IL_0082: leave.s IL_0097
  IL_0084: ldarg.0
  IL_0085: ldc.i4.s -2
  IL_0087: stfld 0x04000F5A  // <ApplyBatch_Click>d__54::<>1__state
  IL_008C: ldarg.0
  IL_008D: ldflda 0x04000F5B  // <ApplyBatch_Click>d__54::<>t__builder
  IL_0092: call 0x0A000163  // System.Runtime.CompilerServices.AsyncVoidMethodBuilder::SetResult
  IL_0097: ret
.eh.small 0 14 95 109 23 16777305
.end

.method 0x06000C1F <ApplyBatch_Click>d__54::SetStateMachine
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldflda 0x04000F5B  // <ApplyBatch_Click>d__54::<>t__builder
  IL_0006: ldarg.1
  IL_0007: call 0x0A000165  // System.Runtime.CompilerServices.AsyncVoidMethodBuilder::SetStateMachine
  IL_000C: ret
.end

.method 0x06000C20 <ExportDiff_Click>d__17::MoveNext
.header 0x301b 9 0x110003ae
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04000F5E  // <ExportDiff_Click>d__17::<>1__state
  IL_0006: stloc.0
  IL_0007: ldarg.0
  IL_0008: ldfld 0x04000F60  // <ExportDiff_Click>d__17::<>4__this
  IL_000D: stloc.1
  IL_000E: ldloc.0
  IL_000F: brfalse IL_0101
  IL_0014: ldloc.0
  IL_0015: ldc.i4.1
  IL_0016: beq IL_0177
  IL_001B: ldloc.1
  IL_001C: ldfld 0x04000F14  // RuinaModStudio.Views.V10PanelWindow::_diffRows
  IL_0021: callvirt 0x0A00085A  // ::get_Count
  IL_0026: brtrue.s IL_003D
  IL_0028: ldloc.1
  IL_0029: ldfld 0x04000F33  // RuinaModStudio.Views.V10PanelWindow::DiffSummary
  IL_002E: ldstr 0x70019B9E  // "请先运行对比。"
  IL_0033: callvirt 0x0A00010C  // Avalonia.Controls.TextBlock::set_Text
  IL_0038: leave IL_0220
  IL_003D: ldarg.0
  IL_003E: ldloc.1
  IL_003F: call 0x0A000552  // Avalonia.Controls.TopLevel::get_StorageProvider
  IL_0044: stfld 0x04000F61  // <ExportDiff_Click>d__17::<>7__wrap1
  IL_0049: ldarg.0
  IL_004A: newobj 0x0A000565  // Avalonia.Platform.Storage.FilePickerSaveOptions::.ctor
  IL_004F: stfld 0x04000F63  // <ExportDiff_Click>d__17::<>7__wrap3
  IL_0054: ldarg.0
  IL_0055: ldfld 0x04000F63  // <ExportDiff_Click>d__17::<>7__wrap3
  IL_005A: ldstr 0x700199BB  // "导出差异报告"
  IL_005F: callvirt 0x0A000554  // Avalonia.Platform.Storage.PickerOptions::set_Title
  IL_0064: ldarg.0
  IL_0065: ldfld 0x04000F63  // <ExportDiff_Click>d__17::<>7__wrap3
  IL_006A: ldstr 0x70019BAE  // "md"
  IL_006F: callvirt 0x0A000567  // Avalonia.Platform.Storage.FilePickerSaveOptions::set_DefaultExtension
  IL_0074: ldarg.0
  IL_0075: ldfld 0x04000F63  // <ExportDiff_Click>d__17::<>7__wrap3
  IL_007A: ldstr 0x70019BB4  // "差异报告.md"
  IL_007F: callvirt 0x0A000566  // Avalonia.Platform.Storage.PickerOptions::set_SuggestedFileName
  IL_0084: ldarg.0
  IL_0085: ldfld 0x04000F63  // <ExportDiff_Click>d__17::<>7__wrap3
  IL_008A: ldc.i4.1
  IL_008B: newarr 0x01000127  // Avalonia.Platform.Storage.FilePickerFileType
  IL_0090: dup
  IL_0091: ldc.i4.0
  IL_0092: ldstr 0x70019BC4  // "Markdown"
  IL_0097: newobj 0x0A000502  // Avalonia.Platform.Storage.FilePickerFileType::.ctor
  IL_009C: stloc.s 4
  IL_009E: ldloc.s 4
  IL_00A0: ldc.i4.1
  IL_00A1: newarr 0x01000006  // System.String
  IL_00A6: dup
  IL_00A7: ldc.i4.0
  IL_00A8: ldstr 0x70019BD6  // "*.md"
  IL_00AD: stelem.ref
  IL_00AE: callvirt 0x0A000504  // Avalonia.Platform.Storage.FilePickerFileType::set_Patterns
  IL_00B3: ldloc.s 4
  IL_00B5: stelem.ref
  IL_00B6: callvirt 0x0A00072B  // Avalonia.Platform.Storage.FilePickerSaveOptions::set_FileTypeChoices
  IL_00BB: ldarg.0
  IL_00BC: ldarg.0
  IL_00BD: ldfld 0x04000F63  // <ExportDiff_Click>d__17::<>7__wrap3
  IL_00C2: stfld 0x04000F62  // <ExportDiff_Click>d__17::<>7__wrap2
  IL_00C7: ldloc.1
  IL_00C8: call 0x06000BD2  // RuinaModStudio.Views.V10PanelWindow::WorkspaceStartAsync
  IL_00CD: callvirt 0x0A0006F5  // ::GetAwaiter
  IL_00D2: stloc.s 5
  IL_00D4: ldloca.s 5
  IL_00D6: call 0x0A0006F6  // ::get_IsCompleted
  IL_00DB: brtrue.s IL_011E
  IL_00DD: ldarg.0
  IL_00DE: ldc.i4.0
  IL_00DF: dup
  IL_00E0: stloc.0
  IL_00E1: stfld 0x04000F5E  // <ExportDiff_Click>d__17::<>1__state
  IL_00E6: ldarg.0
  IL_00E7: ldloc.s 5
  IL_00E9: stfld 0x04000F64  // <ExportDiff_Click>d__17::<>u__1
  IL_00EE: ldarg.0
  IL_00EF: ldflda 0x04000F5F  // <ExportDiff_Click>d__17::<>t__builder
  IL_00F4: ldloca.s 5
  IL_00F6: ldarg.0
  IL_00F7: call 0x2B0004CA  // System.Runtime.CompilerServices.AsyncVoidMethodBuilder::AwaitUnsafeOnCompleted
  IL_00FC: leave IL_0233
  IL_0101: ldarg.0
  IL_0102: ldfld 0x04000F64  // <ExportDiff_Click>d__17::<>u__1
  IL_0107: stloc.s 5
  IL_0109: ldarg.0
  IL_010A: ldflda 0x04000F64  // <ExportDiff_Click>d__17::<>u__1
  IL_010F: initobj 0x1B0001F3
  IL_0115: ldarg.0
  IL_0116: ldc.i4.m1
  IL_0117: dup
  IL_0118: stloc.0
  IL_0119: stfld 0x04000F5E  // <ExportDiff_Click>d__17::<>1__state
  IL_011E: ldloca.s 5
  IL_0120: call 0x0A0006F7  // ::GetResult
  IL_0125: stloc.3
  IL_0126: ldarg.0
  IL_0127: ldfld 0x04000F62  // <ExportDiff_Click>d__17::<>7__wrap2
  IL_012C: ldloc.3
  IL_012D: callvirt 0x0A0006F8  // Avalonia.Platform.Storage.PickerOptions::set_SuggestedStartLocation
  IL_0132: ldarg.0
  IL_0133: ldfld 0x04000F61  // <ExportDiff_Click>d__17::<>7__wrap1
  IL_0138: ldarg.0
  IL_0139: ldfld 0x04000F63  // <ExportDiff_Click>d__17::<>7__wrap3
  IL_013E: callvirt 0x0A000568  // Avalonia.Platform.Storage.IStorageProvider::SaveFilePickerAsync
  IL_0143: callvirt 0x0A000569  // ::GetAwaiter
  IL_0148: stloc.s 6
  IL_014A: ldloca.s 6
  IL_014C: call 0x0A00056A  // ::get_IsCompleted
  IL_0151: brtrue.s IL_0194
  IL_0153: ldarg.0
  IL_0154: ldc.i4.1
  IL_0155: dup
  IL_0156: stloc.0
  IL_0157: stfld 0x04000F5E  // <ExportDiff_Click>d__17::<>1__state
  IL_015C: ldarg.0
  IL_015D: ldloc.s 6
  IL_015F: stfld 0x04000F65  // <ExportDiff_Click>d__17::<>u__2
  IL_0164: ldarg.0
  IL_0165: ldflda 0x04000F5F  // <ExportDiff_Click>d__17::<>t__builder
  IL_016A: ldloca.s 6
  IL_016C: ldarg.0
  IL_016D: call 0x2B0004CB  // System.Runtime.CompilerServices.AsyncVoidMethodBuilder::AwaitUnsafeOnCompleted
  IL_0172: leave IL_0233
  IL_0177: ldarg.0
  IL_0178: ldfld 0x04000F65  // <ExportDiff_Click>d__17::<>u__2
  IL_017D: stloc.s 6
  IL_017F: ldarg.0
  IL_0180: ldflda 0x04000F65  // <ExportDiff_Click>d__17::<>u__2
  IL_0185: initobj 0x1B000141
  IL_018B: ldarg.0
  IL_018C: ldc.i4.m1
  IL_018D: dup
  IL_018E: stloc.0
  IL_018F: stfld 0x04000F5E  // <ExportDiff_Click>d__17::<>1__state
  IL_0194: ldloca.s 6
  IL_0196: call 0x0A00056B  // ::GetResult
  IL_019B: ldarg.0
  IL_019C: ldnull
  IL_019D: stfld 0x04000F61  // <ExportDiff_Click>d__17::<>7__wrap1
  IL_01A2: ldarg.0
  IL_01A3: ldnull
  IL_01A4: stfld 0x04000F62  // <ExportDiff_Click>d__17::<>7__wrap2
  IL_01A9: ldarg.0
  IL_01AA: ldnull
  IL_01AB: stfld 0x04000F63  // <ExportDiff_Click>d__17::<>7__wrap3
  IL_01B0: dup
  IL_01B1: brtrue.s IL_01B7
  IL_01B3: pop
  IL_01B4: ldnull
  IL_01B5: br.s IL_01BC
  IL_01B7: call 0x0A00052C  // Avalonia.Platform.Storage.StorageProviderExtensions::TryGetLocalPath
  IL_01BC: stloc.2
  IL_01BD: ldloc.2
  IL_01BE: call 0x0A0000F8  // System.String::IsNullOrWhiteSpace
  IL_01C3: brfalse.s IL_01C7
  IL_01C5: leave.s IL_0220
  IL_01C7: ldloc.1
  IL_01C8: ldfld 0x04000F12  // RuinaModStudio.Views.V10PanelWindow::_project
  IL_01CD: dup
  IL_01CE: brtrue.s IL_01D4
  IL_01D0: pop
  IL_01D1: ldnull
  IL_01D2: br.s IL_01D9
  IL_01D4: call 0x06001B00  // RuinaModStudio.Models.ModProject::get_Title
  IL_01D9: dup
  IL_01DA: brtrue.s IL_01E2
  IL_01DC: pop
  IL_01DD: ldstr 0x7000E645  // "项目"
  IL_01E2: ldloc.1
  IL_01E3: ldfld 0x04000F14  // RuinaModStudio.Views.V10PanelWindow::_diffRows
  IL_01E8: ldloc.2
  IL_01E9: call 0x060019FC  // RuinaModStudio.Services.V10Features::ExportDiffReport
  IL_01EE: pop
  IL_01EF: ldloc.1
  IL_01F0: ldfld 0x04000F33  // RuinaModStudio.Views.V10PanelWindow::DiffSummary
  IL_01F5: ldstr 0x70019BE0  // "已导出："
  IL_01FA: ldloc.2
  IL_01FB: call 0x0A0000DE  // System.String::Concat
  IL_0200: callvirt 0x0A00010C  // Avalonia.Controls.TextBlock::set_Text
  IL_0205: leave.s IL_0220
  IL_0207: stloc.s 7
  IL_0209: ldarg.0
  IL_020A: ldc.i4.s -2
  IL_020C: stfld 0x04000F5E  // <ExportDiff_Click>d__17::<>1__state
  IL_0211: ldarg.0
  IL_0212: ldflda 0x04000F5F  // <ExportDiff_Click>d__17::<>t__builder
  IL_0217: ldloc.s 7
  IL_0219: call 0x0A000162  // System.Runtime.CompilerServices.AsyncVoidMethodBuilder::SetException
  IL_021E: leave.s IL_0233
  IL_0220: ldarg.0
  IL_0221: ldc.i4.s -2
  IL_0223: stfld 0x04000F5E  // <ExportDiff_Click>d__17::<>1__state
  IL_0228: ldarg.0
  IL_0229: ldflda 0x04000F5F  // <ExportDiff_Click>d__17::<>t__builder
  IL_022E: call 0x0A000163  // System.Runtime.CompilerServices.AsyncVoidMethodBuilder::SetResult
  IL_0233: ret
.eh.fat 0 14 505 519 25 16777305
.end

.method 0x06000C21 <ExportDiff_Click>d__17::SetStateMachine
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldflda 0x04000F5F  // <ExportDiff_Click>d__17::<>t__builder
  IL_0006: ldarg.1
  IL_0007: call 0x0A000165  // System.Runtime.CompilerServices.AsyncVoidMethodBuilder::SetStateMachine
  IL_000C: ret
.end

.method 0x06000C22 <LoadBatch_Click>d__55::MoveNext
.header 0x301b 3 0x110003ad
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04000F66  // <LoadBatch_Click>d__55::<>1__state
  IL_0006: stloc.0
  IL_0007: ldarg.0
  IL_0008: ldfld 0x04000F68  // <LoadBatch_Click>d__55::<>4__this
  IL_000D: stloc.1
  IL_000E: ldloc.0
  IL_000F: brfalse.s IL_0048
  IL_0011: ldloc.1
  IL_0012: ldc.i4.1
  IL_0013: ldc.i4.1
  IL_0014: call 0x06000BF2  // RuinaModStudio.Views.V10PanelWindow::PreviewSheet
  IL_0019: callvirt 0x0A0000D8  // System.Threading.Tasks.Task::GetAwaiter
  IL_001E: stloc.2
  IL_001F: ldloca.s 2
  IL_0021: call 0x0A00023C  // System.Runtime.CompilerServices.TaskAwaiter::get_IsCompleted
  IL_0026: brtrue.s IL_0064
  IL_0028: ldarg.0
  IL_0029: ldc.i4.0
  IL_002A: dup
  IL_002B: stloc.0
  IL_002C: stfld 0x04000F66  // <LoadBatch_Click>d__55::<>1__state
  IL_0031: ldarg.0
  IL_0032: ldloc.2
  IL_0033: stfld 0x04000F69  // <LoadBatch_Click>d__55::<>u__1
  IL_0038: ldarg.0
  IL_0039: ldflda 0x04000F67  // <LoadBatch_Click>d__55::<>t__builder
  IL_003E: ldloca.s 2
  IL_0040: ldarg.0
  IL_0041: call 0x2B0004CC  // System.Runtime.CompilerServices.AsyncVoidMethodBuilder::AwaitUnsafeOnCompleted
  IL_0046: leave.s IL_0097
  IL_0048: ldarg.0
  IL_0049: ldfld 0x04000F69  // <LoadBatch_Click>d__55::<>u__1
  IL_004E: stloc.2
  IL_004F: ldarg.0
  IL_0050: ldflda 0x04000F69  // <LoadBatch_Click>d__55::<>u__1
  IL_0055: initobj 0x01000070  // System.Runtime.CompilerServices.TaskAwaiter
  IL_005B: ldarg.0
  IL_005C: ldc.i4.m1
  IL_005D: dup
  IL_005E: stloc.0
  IL_005F: stfld 0x04000F66  // <LoadBatch_Click>d__55::<>1__state
  IL_0064: ldloca.s 2
  IL_0066: call 0x0A0000D9  // System.Runtime.CompilerServices.TaskAwaiter::GetResult
  IL_006B: leave.s IL_0084
  IL_006D: stloc.3
  IL_006E: ldarg.0
  IL_006F: ldc.i4.s -2
  IL_0071: stfld 0x04000F66  // <LoadBatch_Click>d__55::<>1__state
  IL_0076: ldarg.0
  IL_0077: ldflda 0x04000F67  // <LoadBatch_Click>d__55::<>t__builder
  IL_007C: ldloc.3
  IL_007D: call 0x0A000162  // System.Runtime.CompilerServices.AsyncVoidMethodBuilder::SetException
  IL_0082: leave.s IL_0097
  IL_0084: ldarg.0
  IL_0085: ldc.i4.s -2
  IL_0087: stfld 0x04000F66  // <LoadBatch_Click>d__55::<>1__state
  IL_008C: ldarg.0
  IL_008D: ldflda 0x04000F67  // <LoadBatch_Click>d__55::<>t__builder
  IL_0092: call 0x0A000163  // System.Runtime.CompilerServices.AsyncVoidMethodBuilder::SetResult
  IL_0097: ret
.eh.small 0 14 95 109 23 16777305
.end

.method 0x06000C23 <LoadBatch_Click>d__55::SetStateMachine
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldflda 0x04000F67  // <LoadBatch_Click>d__55::<>t__builder
  IL_0006: ldarg.1
  IL_0007: call 0x0A000165  // System.Runtime.CompilerServices.AsyncVoidMethodBuilder::SetStateMachine
  IL_000C: ret
.end

.method 0x06000C24 <OpenPresets_Click>d__9::MoveNext
.header 0x301b 3 0x110003ad
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04000F6A  // <OpenPresets_Click>d__9::<>1__state
  IL_0006: stloc.0
  IL_0007: ldarg.0
  IL_0008: ldfld 0x04000F6C  // <OpenPresets_Click>d__9::<>4__this
  IL_000D: stloc.1
  IL_000E: ldloc.0
  IL_000F: brfalse.s IL_004B
  IL_0011: newobj 0x0600014D  // RuinaModStudio.Views.EffectPresetWindow::.ctor
  IL_0016: ldloc.1
  IL_0017: callvirt 0x0A0006E4  // Avalonia.Controls.Window::ShowDialog
  IL_001C: callvirt 0x0A0000D8  // System.Threading.Tasks.Task::GetAwaiter
  IL_0021: stloc.2
  IL_0022: ldloca.s 2
  IL_0024: call 0x0A00023C  // System.Runtime.CompilerServices.TaskAwaiter::get_IsCompleted
  IL_0029: brtrue.s IL_0067
  IL_002B: ldarg.0
  IL_002C: ldc.i4.0
  IL_002D: dup
  IL_002E: stloc.0
  IL_002F: stfld 0x04000F6A  // <OpenPresets_Click>d__9::<>1__state
  IL_0034: ldarg.0
  IL_0035: ldloc.2
  IL_0036: stfld 0x04000F6D  // <OpenPresets_Click>d__9::<>u__1
  IL_003B: ldarg.0
  IL_003C: ldflda 0x04000F6B  // <OpenPresets_Click>d__9::<>t__builder
  IL_0041: ldloca.s 2
  IL_0043: ldarg.0
  IL_0044: call 0x2B0004CD  // System.Runtime.CompilerServices.AsyncVoidMethodBuilder::AwaitUnsafeOnCompleted
  IL_0049: leave.s IL_00A0
  IL_004B: ldarg.0
  IL_004C: ldfld 0x04000F6D  // <OpenPresets_Click>d__9::<>u__1
  IL_0051: stloc.2
  IL_0052: ldarg.0
  IL_0053: ldflda 0x04000F6D  // <OpenPresets_Click>d__9::<>u__1
  IL_0058: initobj 0x01000070  // System.Runtime.CompilerServices.TaskAwaiter
  IL_005E: ldarg.0
  IL_005F: ldc.i4.m1
  IL_0060: dup
  IL_0061: stloc.0
  IL_0062: stfld 0x04000F6A  // <OpenPresets_Click>d__9::<>1__state
  IL_0067: ldloca.s 2
  IL_0069: call 0x0A0000D9  // System.Runtime.CompilerServices.TaskAwaiter::GetResult
  IL_006E: ldloc.1
  IL_006F: call 0x06000BCC  // RuinaModStudio.Views.V10PanelWindow::RefreshPresetList
  IL_0074: leave.s IL_008D
  IL_0076: stloc.3
  IL_0077: ldarg.0
  IL_0078: ldc.i4.s -2
  IL_007A: stfld 0x04000F6A  // <OpenPresets_Click>d__9::<>1__state
  IL_007F: ldarg.0
  IL_0080: ldflda 0x04000F6B  // <OpenPresets_Click>d__9::<>t__builder
  IL_0085: ldloc.3
  IL_0086: call 0x0A000162  // System.Runtime.CompilerServices.AsyncVoidMethodBuilder::SetException
  IL_008B: leave.s IL_00A0
  IL_008D: ldarg.0
  IL_008E: ldc.i4.s -2
  IL_0090: stfld 0x04000F6A  // <OpenPresets_Click>d__9::<>1__state
  IL_0095: ldarg.0
  IL_0096: ldflda 0x04000F6B  // <OpenPresets_Click>d__9::<>t__builder
  IL_009B: call 0x0A000163  // System.Runtime.CompilerServices.AsyncVoidMethodBuilder::SetResult
  IL_00A0: ret
.eh.small 0 14 104 118 23 16777305
.end

.method 0x06000C25 <OpenPresets_Click>d__9::SetStateMachine
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldflda 0x04000F6B  // <OpenPresets_Click>d__9::<>t__builder
  IL_0006: ldarg.1
  IL_0007: call 0x0A000165  // System.Runtime.CompilerServices.AsyncVoidMethodBuilder::SetStateMachine
  IL_000C: ret
.end

.method 0x06000C26 <PickArt_Click>d__18::MoveNext
.header 0x301b 9 0x110003af
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04000F6E  // <PickArt_Click>d__18::<>1__state
  IL_0006: stloc.0
  IL_0007: ldarg.0
  IL_0008: ldfld 0x04000F70  // <PickArt_Click>d__18::<>4__this
  IL_000D: stloc.1
  IL_000E: ldloc.0
  IL_000F: brfalse IL_00E3
  IL_0014: ldloc.0
  IL_0015: ldc.i4.1
  IL_0016: beq IL_0159
  IL_001B: ldarg.0
  IL_001C: ldloc.1
  IL_001D: call 0x0A000552  // Avalonia.Controls.TopLevel::get_StorageProvider
  IL_0022: stfld 0x04000F71  // <PickArt_Click>d__18::<>7__wrap1
  IL_0027: ldarg.0
  IL_0028: newobj 0x0A000553  // Avalonia.Platform.Storage.FilePickerOpenOptions::.ctor
  IL_002D: stfld 0x04000F73  // <PickArt_Click>d__18::<>7__wrap3
  IL_0032: ldarg.0
  IL_0033: ldfld 0x04000F73  // <PickArt_Click>d__18::<>7__wrap3
  IL_0038: ldstr 0x70019BEA  // "选择图片"
  IL_003D: callvirt 0x0A000554  // Avalonia.Platform.Storage.PickerOptions::set_Title
  IL_0042: ldarg.0
  IL_0043: ldfld 0x04000F73  // <PickArt_Click>d__18::<>7__wrap3
  IL_0048: ldc.i4.0
  IL_0049: callvirt 0x0A000555  // Avalonia.Platform.Storage.FilePickerOpenOptions::set_AllowMultiple
  IL_004E: ldarg.0
  IL_004F: ldfld 0x04000F73  // <PickArt_Click>d__18::<>7__wrap3
  IL_0054: ldc.i4.1
  IL_0055: newarr 0x01000127  // Avalonia.Platform.Storage.FilePickerFileType
  IL_005A: dup
  IL_005B: ldc.i4.0
  IL_005C: ldstr 0x7000F19C  // "图片"
  IL_0061: newobj 0x0A000502  // Avalonia.Platform.Storage.FilePickerFileType::.ctor
  IL_0066: stloc.s 4
  IL_0068: ldloc.s 4
  IL_006A: ldc.i4.4
  IL_006B: newarr 0x01000006  // System.String
  IL_0070: dup
  IL_0071: ldc.i4.0
  IL_0072: ldstr 0x7000F1A2  // "*.png"
  IL_0077: stelem.ref
  IL_0078: dup
  IL_0079: ldc.i4.1
  IL_007A: ldstr 0x7000F1AE  // "*.jpg"
  IL_007F: stelem.ref
  IL_0080: dup
  IL_0081: ldc.i4.2
  IL_0082: ldstr 0x7000F1BA  // "*.jpeg"
  IL_0087: stelem.ref
  IL_0088: dup
  IL_0089: ldc.i4.3
  IL_008A: ldstr 0x700126A8  // "*.bmp"
  IL_008F: stelem.ref
  IL_0090: callvirt 0x0A000504  // Avalonia.Platform.Storage.FilePickerFileType::set_Patterns
  IL_0095: ldloc.s 4
  IL_0097: stelem.ref
  IL_0098: callvirt 0x0A000558  // Avalonia.Platform.Storage.FilePickerOpenOptions::set_FileTypeFilter
  IL_009D: ldarg.0
  IL_009E: ldarg.0
  IL_009F: ldfld 0x04000F73  // <PickArt_Click>d__18::<>7__wrap3
  IL_00A4: stfld 0x04000F72  // <PickArt_Click>d__18::<>7__wrap2
  IL_00A9: ldloc.1
  IL_00AA: call 0x06000BD2  // RuinaModStudio.Views.V10PanelWindow::WorkspaceStartAsync
  IL_00AF: callvirt 0x0A0006F5  // ::GetAwaiter
  IL_00B4: stloc.s 5
  IL_00B6: ldloca.s 5
  IL_00B8: call 0x0A0006F6  // ::get_IsCompleted
  IL_00BD: brtrue.s IL_0100
  IL_00BF: ldarg.0
  IL_00C0: ldc.i4.0
  IL_00C1: dup
  IL_00C2: stloc.0
  IL_00C3: stfld 0x04000F6E  // <PickArt_Click>d__18::<>1__state
  IL_00C8: ldarg.0
  IL_00C9: ldloc.s 5
  IL_00CB: stfld 0x04000F74  // <PickArt_Click>d__18::<>u__1
  IL_00D0: ldarg.0
  IL_00D1: ldflda 0x04000F6F  // <PickArt_Click>d__18::<>t__builder
  IL_00D6: ldloca.s 5
  IL_00D8: ldarg.0
  IL_00D9: call 0x2B0004CE  // System.Runtime.CompilerServices.AsyncVoidMethodBuilder::AwaitUnsafeOnCompleted
  IL_00DE: leave IL_01E1
  IL_00E3: ldarg.0
  IL_00E4: ldfld 0x04000F74  // <PickArt_Click>d__18::<>u__1
  IL_00E9: stloc.s 5
  IL_00EB: ldarg.0
  IL_00EC: ldflda 0x04000F74  // <PickArt_Click>d__18::<>u__1
  IL_00F1: initobj 0x1B0001F3
  IL_00F7: ldarg.0
  IL_00F8: ldc.i4.m1
  IL_00F9: dup
  IL_00FA: stloc.0
  IL_00FB: stfld 0x04000F6E  // <PickArt_Click>d__18::<>1__state
  IL_0100: ldloca.s 5
  IL_0102: call 0x0A0006F7  // ::GetResult
  IL_0107: stloc.3
  IL_0108: ldarg.0
  IL_0109: ldfld 0x04000F72  // <PickArt_Click>d__18::<>7__wrap2
  IL_010E: ldloc.3
  IL_010F: callvirt 0x0A0006F8  // Avalonia.Platform.Storage.PickerOptions::set_SuggestedStartLocation
  IL_0114: ldarg.0
  IL_0115: ldfld 0x04000F71  // <PickArt_Click>d__18::<>7__wrap1
  IL_011A: ldarg.0
  IL_011B: ldfld 0x04000F73  // <PickArt_Click>d__18::<>7__wrap3
  IL_0120: callvirt 0x0A000559  // Avalonia.Platform.Storage.IStorageProvider::OpenFilePickerAsync
  IL_0125: callvirt 0x0A00055A  // ::GetAwaiter
  IL_012A: stloc.s 6
  IL_012C: ldloca.s 6
  IL_012E: call 0x0A00055B  // ::get_IsCompleted
  IL_0133: brtrue.s IL_0176
  IL_0135: ldarg.0
  IL_0136: ldc.i4.1
  IL_0137: dup
  IL_0138: stloc.0
  IL_0139: stfld 0x04000F6E  // <PickArt_Click>d__18::<>1__state
  IL_013E: ldarg.0
  IL_013F: ldloc.s 6
  IL_0141: stfld 0x04000F75  // <PickArt_Click>d__18::<>u__2
  IL_0146: ldarg.0
  IL_0147: ldflda 0x04000F6F  // <PickArt_Click>d__18::<>t__builder
  IL_014C: ldloca.s 6
  IL_014E: ldarg.0
  IL_014F: call 0x2B0004CF  // System.Runtime.CompilerServices.AsyncVoidMethodBuilder::AwaitUnsafeOnCompleted
  IL_0154: leave IL_01E1
  IL_0159: ldarg.0
  IL_015A: ldfld 0x04000F75  // <PickArt_Click>d__18::<>u__2
  IL_015F: stloc.s 6
  IL_0161: ldarg.0
  IL_0162: ldflda 0x04000F75  // <PickArt_Click>d__18::<>u__2
  IL_0167: initobj 0x1B00013A
  IL_016D: ldarg.0
  IL_016E: ldc.i4.m1
  IL_016F: dup
  IL_0170: stloc.0
  IL_0171: stfld 0x04000F6E  // <PickArt_Click>d__18::<>1__state
  IL_0176: ldloca.s 6
  IL_0178: call 0x0A00055C  // ::GetResult
  IL_017D: ldarg.0
  IL_017E: ldnull
  IL_017F: stfld 0x04000F71  // <PickArt_Click>d__18::<>7__wrap1
  IL_0184: ldarg.0
  IL_0185: ldnull
  IL_0186: stfld 0x04000F72  // <PickArt_Click>d__18::<>7__wrap2
  IL_018B: ldarg.0
  IL_018C: ldnull
  IL_018D: stfld 0x04000F73  // <PickArt_Click>d__18::<>7__wrap3
  IL_0192: call 0x2B0001B0  // System.Linq.Enumerable::FirstOrDefault
  IL_0197: dup
  IL_0198: brtrue.s IL_019E
  IL_019A: pop
  IL_019B: ldnull
  IL_019C: br.s IL_01A3
  IL_019E: call 0x0A00052C  // Avalonia.Platform.Storage.StorageProviderExtensions::TryGetLocalPath
  IL_01A3: stloc.2
  IL_01A4: ldloc.2
  IL_01A5: call 0x0A0000F8  // System.String::IsNullOrWhiteSpace
  IL_01AA: brtrue.s IL_01B3
  IL_01AC: ldloc.1
  IL_01AD: ldloc.2
  IL_01AE: call 0x06000BD7  // RuinaModStudio.Views.V10PanelWindow::LoadArt
  IL_01B3: leave.s IL_01CE
  IL_01B5: stloc.s 7
  IL_01B7: ldarg.0
  IL_01B8: ldc.i4.s -2
  IL_01BA: stfld 0x04000F6E  // <PickArt_Click>d__18::<>1__state
  IL_01BF: ldarg.0
  IL_01C0: ldflda 0x04000F6F  // <PickArt_Click>d__18::<>t__builder
  IL_01C5: ldloc.s 7
  IL_01C7: call 0x0A000162  // System.Runtime.CompilerServices.AsyncVoidMethodBuilder::SetException
  IL_01CC: leave.s IL_01E1
  IL_01CE: ldarg.0
  IL_01CF: ldc.i4.s -2
  IL_01D1: stfld 0x04000F6E  // <PickArt_Click>d__18::<>1__state
  IL_01D6: ldarg.0
  IL_01D7: ldflda 0x04000F6F  // <PickArt_Click>d__18::<>t__builder
  IL_01DC: call 0x0A000163  // System.Runtime.CompilerServices.AsyncVoidMethodBuilder::SetResult
  IL_01E1: ret
.eh.fat 0 14 423 437 25 16777305
.end

.method 0x06000C27 <PickArt_Click>d__18::SetStateMachine
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldflda 0x04000F6F  // <PickArt_Click>d__18::<>t__builder
  IL_0006: ldarg.1
  IL_0007: call 0x0A000165  // System.Runtime.CompilerServices.AsyncVoidMethodBuilder::SetStateMachine
  IL_000C: ret
.end

.method 0x06000C28 <PickCompare_Click>d__15::MoveNext
.header 0x301b 3 0x110003b0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04000F76  // <PickCompare_Click>d__15::<>1__state
  IL_0006: stloc.0
  IL_0007: ldarg.0
  IL_0008: ldfld 0x04000F78  // <PickCompare_Click>d__15::<>4__this
  IL_000D: stloc.1
  IL_000E: ldloc.0
  IL_000F: brfalse IL_0094
  IL_0014: ldloc.0
  IL_0015: ldc.i4.1
  IL_0016: beq IL_010A
  IL_001B: ldarg.0
  IL_001C: ldloc.1
  IL_001D: call 0x0A000552  // Avalonia.Controls.TopLevel::get_StorageProvider
  IL_0022: stfld 0x04000F79  // <PickCompare_Click>d__15::<>7__wrap1
  IL_0027: ldarg.0
  IL_0028: newobj 0x0A000646  // Avalonia.Platform.Storage.FolderPickerOpenOptions::.ctor
  IL_002D: stfld 0x04000F7B  // <PickCompare_Click>d__15::<>7__wrap3
  IL_0032: ldarg.0
  IL_0033: ldfld 0x04000F7B  // <PickCompare_Click>d__15::<>7__wrap3
  IL_0038: ldstr 0x70019BF4  // "选择对比目录"
  IL_003D: callvirt 0x0A000554  // Avalonia.Platform.Storage.PickerOptions::set_Title
  IL_0042: ldarg.0
  IL_0043: ldfld 0x04000F7B  // <PickCompare_Click>d__15::<>7__wrap3
  IL_0048: ldc.i4.0
  IL_0049: callvirt 0x0A000647  // Avalonia.Platform.Storage.FolderPickerOpenOptions::set_AllowMultiple
  IL_004E: ldarg.0
  IL_004F: ldarg.0
  IL_0050: ldfld 0x04000F7B  // <PickCompare_Click>d__15::<>7__wrap3
  IL_0055: stfld 0x04000F7A  // <PickCompare_Click>d__15::<>7__wrap2
  IL_005A: ldloc.1
  IL_005B: call 0x06000BD2  // RuinaModStudio.Views.V10PanelWindow::WorkspaceStartAsync
  IL_0060: callvirt 0x0A0006F5  // ::GetAwaiter
  IL_0065: stloc.s 4
  IL_0067: ldloca.s 4
  IL_0069: call 0x0A0006F6  // ::get_IsCompleted
  IL_006E: brtrue.s IL_00B1
  IL_0070: ldarg.0
  IL_0071: ldc.i4.0
  IL_0072: dup
  IL_0073: stloc.0
  IL_0074: stfld 0x04000F76  // <PickCompare_Click>d__15::<>1__state
  IL_0079: ldarg.0
  IL_007A: ldloc.s 4
  IL_007C: stfld 0x04000F7C  // <PickCompare_Click>d__15::<>u__1
  IL_0081: ldarg.0
  IL_0082: ldflda 0x04000F77  // <PickCompare_Click>d__15::<>t__builder
  IL_0087: ldloca.s 4
  IL_0089: ldarg.0
  IL_008A: call 0x2B0004D0  // System.Runtime.CompilerServices.AsyncVoidMethodBuilder::AwaitUnsafeOnCompleted
  IL_008F: leave IL_0197
  IL_0094: ldarg.0
  IL_0095: ldfld 0x04000F7C  // <PickCompare_Click>d__15::<>u__1
  IL_009A: stloc.s 4
  IL_009C: ldarg.0
  IL_009D: ldflda 0x04000F7C  // <PickCompare_Click>d__15::<>u__1
  IL_00A2: initobj 0x1B0001F3
  IL_00A8: ldarg.0
  IL_00A9: ldc.i4.m1
  IL_00AA: dup
  IL_00AB: stloc.0
  IL_00AC: stfld 0x04000F76  // <PickCompare_Click>d__15::<>1__state
  IL_00B1: ldloca.s 4
  IL_00B3: call 0x0A0006F7  // ::GetResult
  IL_00B8: stloc.3
  IL_00B9: ldarg.0
  IL_00BA: ldfld 0x04000F7A  // <PickCompare_Click>d__15::<>7__wrap2
  IL_00BF: ldloc.3
  IL_00C0: callvirt 0x0A0006F8  // Avalonia.Platform.Storage.PickerOptions::set_SuggestedStartLocation
  IL_00C5: ldarg.0
  IL_00C6: ldfld 0x04000F79  // <PickCompare_Click>d__15::<>7__wrap1
  IL_00CB: ldarg.0
  IL_00CC: ldfld 0x04000F7B  // <PickCompare_Click>d__15::<>7__wrap3
  IL_00D1: callvirt 0x0A000648  // Avalonia.Platform.Storage.IStorageProvider::OpenFolderPickerAsync
  IL_00D6: callvirt 0x0A000649  // ::GetAwaiter
  IL_00DB: stloc.s 5
  IL_00DD: ldloca.s 5
  IL_00DF: call 0x0A00064A  // ::get_IsCompleted
  IL_00E4: brtrue.s IL_0127
  IL_00E6: ldarg.0
  IL_00E7: ldc.i4.1
  IL_00E8: dup
  IL_00E9: stloc.0
  IL_00EA: stfld 0x04000F76  // <PickCompare_Click>d__15::<>1__state
  IL_00EF: ldarg.0
  IL_00F0: ldloc.s 5
  IL_00F2: stfld 0x04000F7D  // <PickCompare_Click>d__15::<>u__2
  IL_00F7: ldarg.0
  IL_00F8: ldflda 0x04000F77  // <PickCompare_Click>d__15::<>t__builder
  IL_00FD: ldloca.s 5
  IL_00FF: ldarg.0
  IL_0100: call 0x2B0004D1  // System.Runtime.CompilerServices.AsyncVoidMethodBuilder::AwaitUnsafeOnCompleted
  IL_0105: leave IL_0197
  IL_010A: ldarg.0
  IL_010B: ldfld 0x04000F7D  // <PickCompare_Click>d__15::<>u__2
  IL_0110: stloc.s 5
  IL_0112: ldarg.0
  IL_0113: ldflda 0x04000F7D  // <PickCompare_Click>d__15::<>u__2
  IL_0118: initobj 0x1B00019E
  IL_011E: ldarg.0
  IL_011F: ldc.i4.m1
  IL_0120: dup
  IL_0121: stloc.0
  IL_0122: stfld 0x04000F76  // <PickCompare_Click>d__15::<>1__state
  IL_0127: ldloca.s 5
  IL_0129: call 0x0A00064B  // ::GetResult
  IL_012E: ldarg.0
  IL_012F: ldnull
  IL_0130: stfld 0x04000F79  // <PickCompare_Click>d__15::<>7__wrap1
  IL_0135: ldarg.0
  IL_0136: ldnull
  IL_0137: stfld 0x04000F7A  // <PickCompare_Click>d__15::<>7__wrap2
  IL_013C: ldarg.0
  IL_013D: ldnull
  IL_013E: stfld 0x04000F7B  // <PickCompare_Click>d__15::<>7__wrap3
  IL_0143: call 0x2B00028A  // System.Linq.Enumerable::FirstOrDefault
  IL_0148: dup
  IL_0149: brtrue.s IL_014F
  IL_014B: pop
  IL_014C: ldnull
  IL_014D: br.s IL_0154
  IL_014F: call 0x0A00052C  // Avalonia.Platform.Storage.StorageProviderExtensions::TryGetLocalPath
  IL_0154: stloc.2
  IL_0155: ldloc.2
  IL_0156: call 0x0A0000F8  // System.String::IsNullOrWhiteSpace
  IL_015B: brtrue.s IL_0169
  IL_015D: ldloc.1
  IL_015E: ldfld 0x04000F2F  // RuinaModStudio.Views.V10PanelWindow::ComparePath
  IL_0163: ldloc.2
  IL_0164: callvirt 0x0A000106  // Avalonia.Controls.TextBox::set_Text
  IL_0169: leave.s IL_0184
  IL_016B: stloc.s 6
  IL_016D: ldarg.0
  IL_016E: ldc.i4.s -2
  IL_0170: stfld 0x04000F76  // <PickCompare_Click>d__15::<>1__state
  IL_0175: ldarg.0
  IL_0176: ldflda 0x04000F77  // <PickCompare_Click>d__15::<>t__builder
  IL_017B: ldloc.s 6
  IL_017D: call 0x0A000162  // System.Runtime.CompilerServices.AsyncVoidMethodBuilder::SetException
  IL_0182: leave.s IL_0197
  IL_0184: ldarg.0
  IL_0185: ldc.i4.s -2
  IL_0187: stfld 0x04000F76  // <PickCompare_Click>d__15::<>1__state
  IL_018C: ldarg.0
  IL_018D: ldflda 0x04000F77  // <PickCompare_Click>d__15::<>t__builder
  IL_0192: call 0x0A000163  // System.Runtime.CompilerServices.AsyncVoidMethodBuilder::SetResult
  IL_0197: ret
.eh.fat 0 14 349 363 25 16777305
.end

.method 0x06000C29 <PickCompare_Click>d__15::SetStateMachine
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldflda 0x04000F77  // <PickCompare_Click>d__15::<>t__builder
  IL_0006: ldarg.1
  IL_0007: call 0x0A000165  // System.Runtime.CompilerServices.AsyncVoidMethodBuilder::SetStateMachine
  IL_000C: ret
.end

.method 0x06000C2A <PreviewBatch_Click>d__53::MoveNext
.header 0x301b 3 0x110003ad
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04000F7E  // <PreviewBatch_Click>d__53::<>1__state
  IL_0006: stloc.0
  IL_0007: ldarg.0
  IL_0008: ldfld 0x04000F80  // <PreviewBatch_Click>d__53::<>4__this
  IL_000D: stloc.1
  IL_000E: ldloc.0
  IL_000F: brfalse.s IL_0048
  IL_0011: ldloc.1
  IL_0012: ldc.i4.0
  IL_0013: ldc.i4.0
  IL_0014: call 0x06000BF2  // RuinaModStudio.Views.V10PanelWindow::PreviewSheet
  IL_0019: callvirt 0x0A0000D8  // System.Threading.Tasks.Task::GetAwaiter
  IL_001E: stloc.2
  IL_001F: ldloca.s 2
  IL_0021: call 0x0A00023C  // System.Runtime.CompilerServices.TaskAwaiter::get_IsCompleted
  IL_0026: brtrue.s IL_0064
  IL_0028: ldarg.0
  IL_0029: ldc.i4.0
  IL_002A: dup
  IL_002B: stloc.0
  IL_002C: stfld 0x04000F7E  // <PreviewBatch_Click>d__53::<>1__state
  IL_0031: ldarg.0
  IL_0032: ldloc.2
  IL_0033: stfld 0x04000F81  // <PreviewBatch_Click>d__53::<>u__1
  IL_0038: ldarg.0
  IL_0039: ldflda 0x04000F7F  // <PreviewBatch_Click>d__53::<>t__builder
  IL_003E: ldloca.s 2
  IL_0040: ldarg.0
  IL_0041: call 0x2B0004D2  // System.Runtime.CompilerServices.AsyncVoidMethodBuilder::AwaitUnsafeOnCompleted
  IL_0046: leave.s IL_0097
  IL_0048: ldarg.0
  IL_0049: ldfld 0x04000F81  // <PreviewBatch_Click>d__53::<>u__1
  IL_004E: stloc.2
  IL_004F: ldarg.0
  IL_0050: ldflda 0x04000F81  // <PreviewBatch_Click>d__53::<>u__1
  IL_0055: initobj 0x01000070  // System.Runtime.CompilerServices.TaskAwaiter
  IL_005B: ldarg.0
  IL_005C: ldc.i4.m1
  IL_005D: dup
  IL_005E: stloc.0
  IL_005F: stfld 0x04000F7E  // <PreviewBatch_Click>d__53::<>1__state
  IL_0064: ldloca.s 2
  IL_0066: call 0x0A0000D9  // System.Runtime.CompilerServices.TaskAwaiter::GetResult
  IL_006B: leave.s IL_0084
  IL_006D: stloc.3
  IL_006E: ldarg.0
  IL_006F: ldc.i4.s -2
  IL_0071: stfld 0x04000F7E  // <PreviewBatch_Click>d__53::<>1__state
  IL_0076: ldarg.0
  IL_0077: ldflda 0x04000F7F  // <PreviewBatch_Click>d__53::<>t__builder
  IL_007C: ldloc.3
  IL_007D: call 0x0A000162  // System.Runtime.CompilerServices.AsyncVoidMethodBuilder::SetException
  IL_0082: leave.s IL_0097
  IL_0084: ldarg.0
  IL_0085: ldc.i4.s -2
  IL_0087: stfld 0x04000F7E  // <PreviewBatch_Click>d__53::<>1__state
  IL_008C: ldarg.0
  IL_008D: ldflda 0x04000F7F  // <PreviewBatch_Click>d__53::<>t__builder
  IL_0092: call 0x0A000163  // System.Runtime.CompilerServices.AsyncVoidMethodBuilder::SetResult
  IL_0097: ret
.eh.small 0 14 95 109 23 16777305
.end

.method 0x06000C2B <PreviewBatch_Click>d__53::SetStateMachine
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldflda 0x04000F7F  // <PreviewBatch_Click>d__53::<>t__builder
  IL_0006: ldarg.1
  IL_0007: call 0x0A000165  // System.Runtime.CompilerServices.AsyncVoidMethodBuilder::SetStateMachine
  IL_000C: ret
.end

.method 0x06000C2C <PreviewSheet>d__52::MoveNext
.header 0x301b 7 0x110003b1
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04000F82  // <PreviewSheet>d__52::<>1__state
  IL_0006: stloc.0
  IL_0007: ldarg.0
  IL_0008: ldfld 0x04000F84  // <PreviewSheet>d__52::<>4__this
  IL_000D: stloc.1
  IL_000E: ldloc.0
  IL_000F: ldc.i4.1
  IL_0010: ble.un.s IL_001F
  IL_0012: ldloc.1
  IL_0013: ldfld 0x04000F12  // RuinaModStudio.Views.V10PanelWindow::_project
  IL_0018: brtrue.s IL_001F
  IL_001A: leave IL_03AC
  IL_001F: nop
  IL_0020: ldloc.0
  IL_0021: brfalse IL_00D3
  IL_0026: ldloc.0
  IL_0027: ldc.i4.1
  IL_0028: beq IL_02D8
  IL_002D: ldarg.0
  IL_002E: newobj 0x06000C16  // <>c__DisplayClass52_0::.ctor
  IL_0033: stfld 0x04000F86  // <PreviewSheet>d__52::<>8__1
  IL_0038: ldarg.0
  IL_0039: ldfld 0x04000F85  // <PreviewSheet>d__52::import
  IL_003E: brfalse IL_0120
  IL_0043: ldloc.1
  IL_0044: call 0x0A000552  // Avalonia.Controls.TopLevel::get_StorageProvider
  IL_0049: newobj 0x0A000553  // Avalonia.Platform.Storage.FilePickerOpenOptions::.ctor
  IL_004E: stloc.s 5
  IL_0050: ldloc.s 5
  IL_0052: ldstr 0x70019C02  // "选择按导出模板制作的任务表"
  IL_0057: callvirt 0x0A000554  // Avalonia.Platform.Storage.PickerOptions::set_Title
  IL_005C: ldloc.s 5
  IL_005E: ldstr 0x70019C1E  // "批量任务"
  IL_0063: newobj 0x0A000502  // Avalonia.Platform.Storage.FilePickerFileType::.ctor
  IL_0068: stloc.s 6
  IL_006A: ldloc.s 6
  IL_006C: ldc.i4.2
  IL_006D: newarr 0x01000006  // System.String
  IL_0072: dup
  IL_0073: ldc.i4.0
  IL_0074: ldstr 0x7000E549  // "*.csv"
  IL_0079: stelem.ref
  IL_007A: dup
  IL_007B: ldc.i4.1
  IL_007C: ldstr 0x70016CB4  // "*.xlsx"
  IL_0081: stelem.ref
  IL_0082: newobj 0x0A000556  // ::.ctor
  IL_0087: callvirt 0x0A000504  // Avalonia.Platform.Storage.FilePickerFileType::set_Patterns
  IL_008C: ldloc.s 6
  IL_008E: newobj 0x0A000557  // ::.ctor
  IL_0093: callvirt 0x0A000558  // Avalonia.Platform.Storage.FilePickerOpenOptions::set_FileTypeFilter
  IL_0098: ldloc.s 5
  IL_009A: callvirt 0x0A000559  // Avalonia.Platform.Storage.IStorageProvider::OpenFilePickerAsync
  IL_009F: callvirt 0x0A00055A  // ::GetAwaiter
  IL_00A4: stloc.s 4
  IL_00A6: ldloca.s 4
  IL_00A8: call 0x0A00055B  // ::get_IsCompleted
  IL_00AD: brtrue.s IL_00F0
  IL_00AF: ldarg.0
  IL_00B0: ldc.i4.0
  IL_00B1: dup
  IL_00B2: stloc.0
  IL_00B3: stfld 0x04000F82  // <PreviewSheet>d__52::<>1__state
  IL_00B8: ldarg.0
  IL_00B9: ldloc.s 4
  IL_00BB: stfld 0x04000F89  // <PreviewSheet>d__52::<>u__1
  IL_00C0: ldarg.0
  IL_00C1: ldflda 0x04000F83  // <PreviewSheet>d__52::<>t__builder
  IL_00C6: ldloca.s 4
  IL_00C8: ldarg.0
  IL_00C9: call 0x2B0004D3  // System.Runtime.CompilerServices.AsyncTaskMethodBuilder::AwaitUnsafeOnCompleted
  IL_00CE: leave IL_03BF
  IL_00D3: ldarg.0
  IL_00D4: ldfld 0x04000F89  // <PreviewSheet>d__52::<>u__1
  IL_00D9: stloc.s 4
  IL_00DB: ldarg.0
  IL_00DC: ldflda 0x04000F89  // <PreviewSheet>d__52::<>u__1
  IL_00E1: initobj 0x1B00013A
  IL_00E7: ldarg.0
  IL_00E8: ldc.i4.m1
  IL_00E9: dup
  IL_00EA: stloc.0
  IL_00EB: stfld 0x04000F82  // <PreviewSheet>d__52::<>1__state
  IL_00F0: ldloca.s 4
  IL_00F2: call 0x0A00055C  // ::GetResult
  IL_00F7: call 0x2B0001B0  // System.Linq.Enumerable::FirstOrDefault
  IL_00FC: dup
  IL_00FD: brtrue.s IL_0103
  IL_00FF: pop
  IL_0100: ldnull
  IL_0101: br.s IL_0108
  IL_0103: call 0x0A00052C  // Avalonia.Platform.Storage.StorageProviderExtensions::TryGetLocalPath
  IL_0108: stloc.3
  IL_0109: ldloc.3
  IL_010A: brtrue.s IL_0111
  IL_010C: leave IL_03AC
  IL_0111: ldloc.1
  IL_0112: ldfld 0x04000F12  // RuinaModStudio.Views.V10PanelWindow::_project
  IL_0117: ldloc.3
  IL_0118: call 0x06000CC2  // RuinaModStudio.Services.ModProjectService::LoadSheet
  IL_011D: stloc.2
  IL_011E: br.s IL_0127
  IL_0120: ldloc.1
  IL_0121: call 0x06000BF1  // RuinaModStudio.Views.V10PanelWindow::Edits
  IL_0126: stloc.2
  IL_0127: ldloc.2
  IL_0128: ldloc.1
  IL_0129: ldftn 0x06000BFC  // RuinaModStudio.Views.V10PanelWindow::<PreviewSheet>b__52_0
  IL_012F: newobj 0x0A00088E  // ::.ctor
  IL_0134: call 0x2B0004D4  // System.Linq.Enumerable::Any
  IL_0139: brfalse.s IL_0146
  IL_013B: ldstr 0x70019C28  // "请先启用对应内容编辑器和所需的编号功能。"
  IL_0140: newobj 0x0A0001F7  // System.IO.InvalidDataException::.ctor
  IL_0145: throw
  IL_0146: ldarg.0
  IL_0147: ldloc.1
  IL_0148: ldfld 0x04000F13  // RuinaModStudio.Views.V10PanelWindow::_service
  IL_014D: ldloc.1
  IL_014E: ldfld 0x04000F12  // RuinaModStudio.Views.V10PanelWindow::_project
  IL_0153: ldloc.2
  IL_0154: callvirt 0x06000CC6  // RuinaModStudio.Services.ModProjectService::PlanSheet
  IL_0159: stfld 0x04000F88  // <PreviewSheet>d__52::<plan>5__2
  IL_015E: ldarg.0
  IL_015F: ldfld 0x04000F86  // <PreviewSheet>d__52::<>8__1
  IL_0164: ldstr 0x70019C52  // "核对批量改动"
  IL_0169: ldc.i4.s 34
  IL_016B: ldc.i4.2
  IL_016C: newobj 0x0A0000C7  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::.ctor
  IL_0171: stloc.s 7
  IL_0173: ldloca.s 7
  IL_0175: ldloc.2
  IL_0176: ldlen
  IL_0177: conv.i4
  IL_0178: call 0x2B000006  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_017D: ldloca.s 7
  IL_017F: ldstr 0x70019C60  // " 条记录，"
  IL_0184: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_0189: ldloca.s 7
  IL_018B: ldarg.0
  IL_018C: ldfld 0x04000F88  // <PreviewSheet>d__52::<plan>5__2
  IL_0191: callvirt 0x060014AA  // RuinaModStudio.Services.SheetPlan::get_Changes
  IL_0196: callvirt 0x0A0003AE  // ::get_Count
  IL_019B: call 0x2B000006  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_01A0: ldloca.s 7
  IL_01A2: ldstr 0x70019C6C  // " 组改动。仅同步识别出的本地引用，另请核对脚本和外部来源。"
  IL_01A7: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_01AC: ldloca.s 7
  IL_01AE: call 0x0A0000CE  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::ToStringAndClear
  IL_01B3: ldloc.1
  IL_01B4: ldfld 0x04000F19  // RuinaModStudio.Views.V10PanelWindow::_draft
  IL_01B9: brtrue.s IL_01C2
  IL_01BB: ldstr 0x700012C1  // ""
  IL_01C0: br.s IL_01C7
  IL_01C2: ldstr 0x70019CA8  // "请先在主窗口处理草稿。"
  IL_01C7: call 0x0A0000DE  // System.String::Concat
  IL_01CC: ldc.r8 0x1.7200000000000p+9
  IL_01D5: ldc.r8 0x1.3100000000000p+9
  IL_01DE: newobj 0x06000BBE  // RuinaModStudio.Views.StudioPanel::.ctor
  IL_01E3: stfld 0x04000F52  // <>c__DisplayClass52_0::panel
  IL_01E8: ldarg.0
  IL_01E9: ldfld 0x04000F86  // <PreviewSheet>d__52::<>8__1
  IL_01EE: ldfld 0x04000F52  // <>c__DisplayClass52_0::panel
  IL_01F3: callvirt 0x06000BBB  // RuinaModStudio.Views.StudioPanel::get_Body
  IL_01F8: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_01FD: newobj 0x0A000150  // Avalonia.Controls.SelectableTextBlock::.ctor
  IL_0202: dup
  IL_0203: ldstr 0x7000EE58  // "\n\n"
  IL_0208: ldarg.0
  IL_0209: ldfld 0x04000F88  // <PreviewSheet>d__52::<plan>5__2
  IL_020E: callvirt 0x060014AA  // RuinaModStudio.Services.SheetPlan::get_Changes
  IL_0213: call 0x0A0001EE  // System.String::Join
  IL_0218: callvirt 0x0A00010C  // Avalonia.Controls.TextBlock::set_Text
  IL_021D: dup
  IL_021E: ldc.i4.1
  IL_021F: callvirt 0x0A000136  // Avalonia.Controls.TextBlock::set_TextWrapping
  IL_0224: callvirt 0x0A000130  // ::Add
  IL_0229: ldarg.0
  IL_022A: ldfld 0x04000F86  // <PreviewSheet>d__52::<>8__1
  IL_022F: ldfld 0x04000F52  // <>c__DisplayClass52_0::panel
  IL_0234: callvirt 0x06000BBC  // RuinaModStudio.Views.StudioPanel::get_Actions
  IL_0239: ldstr 0x70019CC0  // "返回"
  IL_023E: ldarg.0
  IL_023F: ldfld 0x04000F86  // <PreviewSheet>d__52::<>8__1
  IL_0244: ldftn 0x06000C17  // <>c__DisplayClass52_0::<PreviewSheet>b__1
  IL_024A: newobj 0x0A0001A3  // System.Action::.ctor
  IL_024F: ldc.i4.0
  IL_0250: call 0x06000BC0  // RuinaModStudio.Views.StudioPanel::Command
  IL_0255: pop
  IL_0256: ldarg.0
  IL_0257: ldfld 0x04000F87  // <PreviewSheet>d__52::allowApply
  IL_025C: brfalse.s IL_0293
  IL_025E: ldloc.1
  IL_025F: ldfld 0x04000F19  // RuinaModStudio.Views.V10PanelWindow::_draft
  IL_0264: brtrue.s IL_0293
  IL_0266: ldarg.0
  IL_0267: ldfld 0x04000F86  // <PreviewSheet>d__52::<>8__1
  IL_026C: ldfld 0x04000F52  // <>c__DisplayClass52_0::panel
  IL_0271: callvirt 0x06000BBC  // RuinaModStudio.Views.StudioPanel::get_Actions
  IL_0276: ldstr 0x70019CC6  // "确认整批写入"
  IL_027B: ldarg.0
  IL_027C: ldfld 0x04000F86  // <PreviewSheet>d__52::<>8__1
  IL_0281: ldftn 0x06000C18  // <>c__DisplayClass52_0::<PreviewSheet>b__2
  IL_0287: newobj 0x0A0001A3  // System.Action::.ctor
  IL_028C: ldc.i4.1
  IL_028D: call 0x06000BC0  // RuinaModStudio.Views.StudioPanel::Command
  IL_0292: pop
  IL_0293: ldarg.0
  IL_0294: ldfld 0x04000F86  // <PreviewSheet>d__52::<>8__1
  IL_0299: ldfld 0x04000F52  // <>c__DisplayClass52_0::panel
  IL_029E: ldloc.1
  IL_029F: callvirt 0x2B0001B4  // Avalonia.Controls.Window::ShowDialog
  IL_02A4: callvirt 0x0A0004FE  // ::GetAwaiter
  IL_02A9: stloc.s 8
  IL_02AB: ldloca.s 8
  IL_02AD: call 0x0A0004FF  // ::get_IsCompleted
  IL_02B2: brtrue.s IL_02F5
  IL_02B4: ldarg.0
  IL_02B5: ldc.i4.1
  IL_02B6: dup
  IL_02B7: stloc.0
  IL_02B8: stfld 0x04000F82  // <PreviewSheet>d__52::<>1__state
  IL_02BD: ldarg.0
  IL_02BE: ldloc.s 8
  IL_02C0: stfld 0x04000F8A  // <PreviewSheet>d__52::<>u__2
  IL_02C5: ldarg.0
  IL_02C6: ldflda 0x04000F83  // <PreviewSheet>d__52::<>t__builder
  IL_02CB: ldloca.s 8
  IL_02CD: ldarg.0
  IL_02CE: call 0x2B0004D5  // System.Runtime.CompilerServices.AsyncTaskMethodBuilder::AwaitUnsafeOnCompleted
  IL_02D3: leave IL_03BF
  IL_02D8: ldarg.0
  IL_02D9: ldfld 0x04000F8A  // <PreviewSheet>d__52::<>u__2
  IL_02DE: stloc.s 8
  IL_02E0: ldarg.0
  IL_02E1: ldflda 0x04000F8A  // <PreviewSheet>d__52::<>u__2
  IL_02E6: initobj 0x1B000118
  IL_02EC: ldarg.0
  IL_02ED: ldc.i4.m1
  IL_02EE: dup
  IL_02EF: stloc.0
  IL_02F0: stfld 0x04000F82  // <PreviewSheet>d__52::<>1__state
  IL_02F5: ldloca.s 8
  IL_02F7: call 0x0A000500  // ::GetResult
  IL_02FC: brtrue.s IL_0303
  IL_02FE: leave IL_03AC
  IL_0303: ldarg.0
  IL_0304: ldfld 0x04000F88  // <PreviewSheet>d__52::<plan>5__2
  IL_0309: callvirt 0x060014AC  // RuinaModStudio.Services.SheetPlan::get_Apply
  IL_030E: callvirt 0x0A0001DB  // System.Action::Invoke
  IL_0313: ldloc.1
  IL_0314: ldc.i4.1
  IL_0315: call 0x06000BE9  // RuinaModStudio.Views.V10PanelWindow::set_SheetCommitted
  IL_031A: ldloc.1
  IL_031B: call 0x06000BEA  // RuinaModStudio.Views.V10PanelWindow::RefreshBatch
  IL_0320: ldloc.1
  IL_0321: ldfld 0x04000F29  // RuinaModStudio.Views.V10PanelWindow::BatchStatus
  IL_0326: ldc.i4.s 22
  IL_0328: ldc.i4.1
  IL_0329: newobj 0x0A0000C7  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::.ctor
  IL_032E: stloc.s 9
  IL_0330: ldloca.s 9
  IL_0332: ldstr 0x70019CD4  // "已提交 "
  IL_0337: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_033C: ldloca.s 9
  IL_033E: ldarg.0
  IL_033F: ldfld 0x04000F88  // <PreviewSheet>d__52::<plan>5__2
  IL_0344: callvirt 0x060014AA  // RuinaModStudio.Services.SheetPlan::get_Changes
  IL_0349: callvirt 0x0A0003AE  // ::get_Count
  IL_034E: call 0x2B000006  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_0353: ldloca.s 9
  IL_0355: ldstr 0x70019CDE  // " 组改动。返回主窗口可查看项目历史。"
  IL_035A: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_035F: ldloca.s 9
  IL_0361: call 0x0A0000CE  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::ToStringAndClear
  IL_0366: callvirt 0x0A00010C  // Avalonia.Controls.TextBlock::set_Text
  IL_036B: ldarg.0
  IL_036C: ldnull
  IL_036D: stfld 0x04000F86  // <PreviewSheet>d__52::<>8__1
  IL_0372: ldarg.0
  IL_0373: ldnull
  IL_0374: stfld 0x04000F88  // <PreviewSheet>d__52::<plan>5__2
  IL_0379: leave.s IL_0391
  IL_037B: stloc.s 10
  IL_037D: ldloc.1
  IL_037E: ldfld 0x04000F29  // RuinaModStudio.Views.V10PanelWindow::BatchStatus
  IL_0383: ldloc.s 10
  IL_0385: callvirt 0x0A0000E5  // System.Exception::get_Message
  IL_038A: callvirt 0x0A00010C  // Avalonia.Controls.TextBlock::set_Text
  IL_038F: leave.s IL_0391
  IL_0391: leave.s IL_03AC
  IL_0393: stloc.s 11
  IL_0395: ldarg.0
  IL_0396: ldc.i4.s -2
  IL_0398: stfld 0x04000F82  // <PreviewSheet>d__52::<>1__state
  IL_039D: ldarg.0
  IL_039E: ldflda 0x04000F83  // <PreviewSheet>d__52::<>t__builder
  IL_03A3: ldloc.s 11
  IL_03A5: call 0x0A000295  // System.Runtime.CompilerServices.AsyncTaskMethodBuilder::SetException
  IL_03AA: leave.s IL_03BF
  IL_03AC: ldarg.0
  IL_03AD: ldc.i4.s -2
  IL_03AF: stfld 0x04000F82  // <PreviewSheet>d__52::<>1__state
  IL_03B4: ldarg.0
  IL_03B5: ldflda 0x04000F83  // <PreviewSheet>d__52::<>t__builder
  IL_03BA: call 0x0A000296  // System.Runtime.CompilerServices.AsyncTaskMethodBuilder::SetResult
  IL_03BF: ret
.eh.fat 0 32 859 891 22 16777305
.eh.fat 0 14 901 915 25 16777305
.end

.method 0x06000C2D <PreviewSheet>d__52::SetStateMachine
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldflda 0x04000F83  // <PreviewSheet>d__52::<>t__builder
  IL_0006: ldarg.1
  IL_0007: call 0x0A000297  // System.Runtime.CompilerServices.AsyncTaskMethodBuilder::SetStateMachine
  IL_000C: ret
.end

.method 0x06000C2E <SaveArt_Click>d__33::MoveNext
.header 0x301b 9 0x110003b2
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04000F8B  // <SaveArt_Click>d__33::<>1__state
  IL_0006: stloc.0
  IL_0007: ldarg.0
  IL_0008: ldfld 0x04000F8D  // <SaveArt_Click>d__33::<>4__this
  IL_000D: stloc.1
  IL_000E: ldloc.0
  IL_000F: switch IL_0101,IL_0177,IL_01CA
  IL_0020: ldloc.1
  IL_0021: ldfld 0x04000F15  // RuinaModStudio.Views.V10PanelWindow::_art
  IL_0026: brtrue.s IL_003D
  IL_0028: ldloc.1
  IL_0029: ldfld 0x04000F39  // RuinaModStudio.Views.V10PanelWindow::ArtStatus
  IL_002E: ldstr 0x70019298  // "请先选择图片。"
  IL_0033: callvirt 0x0A00010C  // Avalonia.Controls.TextBlock::set_Text
  IL_0038: leave IL_0358
  IL_003D: ldarg.0
  IL_003E: ldloc.1
  IL_003F: call 0x0A000552  // Avalonia.Controls.TopLevel::get_StorageProvider
  IL_0044: stfld 0x04000F8E  // <SaveArt_Click>d__33::<>7__wrap1
  IL_0049: ldarg.0
  IL_004A: newobj 0x0A000565  // Avalonia.Platform.Storage.FilePickerSaveOptions::.ctor
  IL_004F: stfld 0x04000F90  // <SaveArt_Click>d__33::<>7__wrap3
  IL_0054: ldarg.0
  IL_0055: ldfld 0x04000F90  // <SaveArt_Click>d__33::<>7__wrap3
  IL_005A: ldstr 0x70019D04  // "保存图片"
  IL_005F: callvirt 0x0A000554  // Avalonia.Platform.Storage.PickerOptions::set_Title
  IL_0064: ldarg.0
  IL_0065: ldfld 0x04000F90  // <SaveArt_Click>d__33::<>7__wrap3
  IL_006A: ldstr 0x7000F1E8  // "png"
  IL_006F: callvirt 0x0A000567  // Avalonia.Platform.Storage.FilePickerSaveOptions::set_DefaultExtension
  IL_0074: ldarg.0
  IL_0075: ldfld 0x04000F90  // <SaveArt_Click>d__33::<>7__wrap3
  IL_007A: ldstr 0x70019D0E  // "edited.png"
  IL_007F: callvirt 0x0A000566  // Avalonia.Platform.Storage.PickerOptions::set_SuggestedFileName
  IL_0084: ldarg.0
  IL_0085: ldfld 0x04000F90  // <SaveArt_Click>d__33::<>7__wrap3
  IL_008A: ldc.i4.1
  IL_008B: newarr 0x01000127  // Avalonia.Platform.Storage.FilePickerFileType
  IL_0090: dup
  IL_0091: ldc.i4.0
  IL_0092: ldstr 0x700151AE  // "PNG"
  IL_0097: newobj 0x0A000502  // Avalonia.Platform.Storage.FilePickerFileType::.ctor
  IL_009C: stloc.s 4
  IL_009E: ldloc.s 4
  IL_00A0: ldc.i4.1
  IL_00A1: newarr 0x01000006  // System.String
  IL_00A6: dup
  IL_00A7: ldc.i4.0
  IL_00A8: ldstr 0x7000F1A2  // "*.png"
  IL_00AD: stelem.ref
  IL_00AE: callvirt 0x0A000504  // Avalonia.Platform.Storage.FilePickerFileType::set_Patterns
  IL_00B3: ldloc.s 4
  IL_00B5: stelem.ref
  IL_00B6: callvirt 0x0A00072B  // Avalonia.Platform.Storage.FilePickerSaveOptions::set_FileTypeChoices
  IL_00BB: ldarg.0
  IL_00BC: ldarg.0
  IL_00BD: ldfld 0x04000F90  // <SaveArt_Click>d__33::<>7__wrap3
  IL_00C2: stfld 0x04000F8F  // <SaveArt_Click>d__33::<>7__wrap2
  IL_00C7: ldloc.1
  IL_00C8: call 0x06000BD2  // RuinaModStudio.Views.V10PanelWindow::WorkspaceStartAsync
  IL_00CD: callvirt 0x0A0006F5  // ::GetAwaiter
  IL_00D2: stloc.s 5
  IL_00D4: ldloca.s 5
  IL_00D6: call 0x0A0006F6  // ::get_IsCompleted
  IL_00DB: brtrue.s IL_011E
  IL_00DD: ldarg.0
  IL_00DE: ldc.i4.0
  IL_00DF: dup
  IL_00E0: stloc.0
  IL_00E1: stfld 0x04000F8B  // <SaveArt_Click>d__33::<>1__state
  IL_00E6: ldarg.0
  IL_00E7: ldloc.s 5
  IL_00E9: stfld 0x04000F91  // <SaveArt_Click>d__33::<>u__1
  IL_00EE: ldarg.0
  IL_00EF: ldflda 0x04000F8C  // <SaveArt_Click>d__33::<>t__builder
  IL_00F4: ldloca.s 5
  IL_00F6: ldarg.0
  IL_00F7: call 0x2B0004D6  // System.Runtime.CompilerServices.AsyncVoidMethodBuilder::AwaitUnsafeOnCompleted
  IL_00FC: leave IL_036B
  IL_0101: ldarg.0
  IL_0102: ldfld 0x04000F91  // <SaveArt_Click>d__33::<>u__1
  IL_0107: stloc.s 5
  IL_0109: ldarg.0
  IL_010A: ldflda 0x04000F91  // <SaveArt_Click>d__33::<>u__1
  IL_010F: initobj 0x1B0001F3
  IL_0115: ldarg.0
  IL_0116: ldc.i4.m1
  IL_0117: dup
  IL_0118: stloc.0
  IL_0119: stfld 0x04000F8B  // <SaveArt_Click>d__33::<>1__state
  IL_011E: ldloca.s 5
  IL_0120: call 0x0A0006F7  // ::GetResult
  IL_0125: stloc.3
  IL_0126: ldarg.0
  IL_0127: ldfld 0x04000F8F  // <SaveArt_Click>d__33::<>7__wrap2
  IL_012C: ldloc.3
  IL_012D: callvirt 0x0A0006F8  // Avalonia.Platform.Storage.PickerOptions::set_SuggestedStartLocation
  IL_0132: ldarg.0
  IL_0133: ldfld 0x04000F8E  // <SaveArt_Click>d__33::<>7__wrap1
  IL_0138: ldarg.0
  IL_0139: ldfld 0x04000F90  // <SaveArt_Click>d__33::<>7__wrap3
  IL_013E: callvirt 0x0A000568  // Avalonia.Platform.Storage.IStorageProvider::SaveFilePickerAsync
  IL_0143: callvirt 0x0A000569  // ::GetAwaiter
  IL_0148: stloc.s 6
  IL_014A: ldloca.s 6
  IL_014C: call 0x0A00056A  // ::get_IsCompleted
  IL_0151: brtrue.s IL_0194
  IL_0153: ldarg.0
  IL_0154: ldc.i4.1
  IL_0155: dup
  IL_0156: stloc.0
  IL_0157: stfld 0x04000F8B  // <SaveArt_Click>d__33::<>1__state
  IL_015C: ldarg.0
  IL_015D: ldloc.s 6
  IL_015F: stfld 0x04000F92  // <SaveArt_Click>d__33::<>u__2
  IL_0164: ldarg.0
  IL_0165: ldflda 0x04000F8C  // <SaveArt_Click>d__33::<>t__builder
  IL_016A: ldloca.s 6
  IL_016C: ldarg.0
  IL_016D: call 0x2B0004D7  // System.Runtime.CompilerServices.AsyncVoidMethodBuilder::AwaitUnsafeOnCompleted
  IL_0172: leave IL_036B
  IL_0177: ldarg.0
  IL_0178: ldfld 0x04000F92  // <SaveArt_Click>d__33::<>u__2
  IL_017D: stloc.s 6
  IL_017F: ldarg.0
  IL_0180: ldflda 0x04000F92  // <SaveArt_Click>d__33::<>u__2
  IL_0185: initobj 0x1B000141
  IL_018B: ldarg.0
  IL_018C: ldc.i4.m1
  IL_018D: dup
  IL_018E: stloc.0
  IL_018F: stfld 0x04000F8B  // <SaveArt_Click>d__33::<>1__state
  IL_0194: ldloca.s 6
  IL_0196: call 0x0A00056B  // ::GetResult
  IL_019B: ldarg.0
  IL_019C: ldnull
  IL_019D: stfld 0x04000F8E  // <SaveArt_Click>d__33::<>7__wrap1
  IL_01A2: ldarg.0
  IL_01A3: ldnull
  IL_01A4: stfld 0x04000F8F  // <SaveArt_Click>d__33::<>7__wrap2
  IL_01A9: ldarg.0
  IL_01AA: ldnull
  IL_01AB: stfld 0x04000F90  // <SaveArt_Click>d__33::<>7__wrap3
  IL_01B0: dup
  IL_01B1: brtrue.s IL_01B7
  IL_01B3: pop
  IL_01B4: ldnull
  IL_01B5: br.s IL_01BC
  IL_01B7: call 0x0A00052C  // Avalonia.Platform.Storage.StorageProviderExtensions::TryGetLocalPath
  IL_01BC: stloc.2
  IL_01BD: ldloc.2
  IL_01BE: call 0x0A0000F8  // System.String::IsNullOrWhiteSpace
  IL_01C3: brfalse.s IL_01CA
  IL_01C5: leave IL_0358
  IL_01CA: nop
  IL_01CB: ldloc.0
  IL_01CC: ldc.i4.2
  IL_01CD: beq.s IL_01E0
  IL_01CF: ldarg.0
  IL_01D0: ldloc.1
  IL_01D1: ldfld 0x04000F15  // RuinaModStudio.Views.V10PanelWindow::_art
  IL_01D6: call 0x0A00085D  // SkiaSharp.SKImage::FromBitmap
  IL_01DB: stfld 0x04000F93  // <SaveArt_Click>d__33::<image>5__5
  IL_01E0: nop
  IL_01E1: ldloc.0
  IL_01E2: ldc.i4.2
  IL_01E3: beq.s IL_01F9
  IL_01E5: ldarg.0
  IL_01E6: ldarg.0
  IL_01E7: ldfld 0x04000F93  // <SaveArt_Click>d__33::<image>5__5
  IL_01EC: ldc.i4.4
  IL_01ED: ldc.i4.s 100
  IL_01EF: callvirt 0x0A00085E  // SkiaSharp.SKImage::Encode
  IL_01F4: stfld 0x04000F94  // <SaveArt_Click>d__33::<data>5__6
  IL_01F9: nop
  IL_01FA: ldloc.0
  IL_01FB: ldc.i4.2
  IL_01FC: beq IL_028B
  IL_0201: ldloc.2
  IL_0202: call 0x0A00088F  // System.IO.File::Create
  IL_0207: stloc.s 7
  IL_0209: ldarg.0
  IL_020A: ldnull
  IL_020B: stfld 0x04000F95  // <SaveArt_Click>d__33::<>7__wrap6
  IL_0210: ldarg.0
  IL_0211: ldc.i4.0
  IL_0212: stfld 0x04000F96  // <SaveArt_Click>d__33::<>7__wrap7
  IL_0217: ldarg.0
  IL_0218: ldfld 0x04000F94  // <SaveArt_Click>d__33::<data>5__6
  IL_021D: ldloc.s 7
  IL_021F: callvirt 0x0A000890  // SkiaSharp.SKData::SaveTo
  IL_0224: ldloc.1
  IL_0225: ldfld 0x04000F39  // RuinaModStudio.Views.V10PanelWindow::ArtStatus
  IL_022A: ldstr 0x70019D24  // "已保存："
  IL_022F: ldloc.2
  IL_0230: call 0x0A0000DE  // System.String::Concat
  IL_0235: callvirt 0x0A00010C  // Avalonia.Controls.TextBlock::set_Text
  IL_023A: leave.s IL_0248
  IL_023C: stloc.s 8
  IL_023E: ldarg.0
  IL_023F: ldloc.s 8
  IL_0241: stfld 0x04000F95  // <SaveArt_Click>d__33::<>7__wrap6
  IL_0246: leave.s IL_0248
  IL_0248: ldloc.s 7
  IL_024A: brfalse.s IL_02AF
  IL_024C: ldloc.s 7
  IL_024E: callvirt 0x0A000891  // System.IO.Stream::DisposeAsync
  IL_0253: stloc.s 10
  IL_0255: ldloca.s 10
  IL_0257: call 0x0A000892  // System.Threading.Tasks.ValueTask::GetAwaiter
  IL_025C: stloc.s 9
  IL_025E: ldloca.s 9
  IL_0260: call 0x0A000893  // System.Runtime.CompilerServices.ValueTaskAwaiter::get_IsCompleted
  IL_0265: brtrue.s IL_02A8
  IL_0267: ldarg.0
  IL_0268: ldc.i4.2
  IL_0269: dup
  IL_026A: stloc.0
  IL_026B: stfld 0x04000F8B  // <SaveArt_Click>d__33::<>1__state
  IL_0270: ldarg.0
  IL_0271: ldloc.s 9
  IL_0273: stfld 0x04000F97  // <SaveArt_Click>d__33::<>u__3
  IL_0278: ldarg.0
  IL_0279: ldflda 0x04000F8C  // <SaveArt_Click>d__33::<>t__builder
  IL_027E: ldloca.s 9
  IL_0280: ldarg.0
  IL_0281: call 0x2B0004D8  // System.Runtime.CompilerServices.AsyncVoidMethodBuilder::AwaitUnsafeOnCompleted
  IL_0286: leave IL_036B
  IL_028B: ldarg.0
  IL_028C: ldfld 0x04000F97  // <SaveArt_Click>d__33::<>u__3
  IL_0291: stloc.s 9
  IL_0293: ldarg.0
  IL_0294: ldflda 0x04000F97  // <SaveArt_Click>d__33::<>u__3
  IL_0299: initobj 0x010001AE  // System.Runtime.CompilerServices.ValueTaskAwaiter
  IL_029F: ldarg.0
  IL_02A0: ldc.i4.m1
  IL_02A1: dup
  IL_02A2: stloc.0
  IL_02A3: stfld 0x04000F8B  // <SaveArt_Click>d__33::<>1__state
  IL_02A8: ldloca.s 9
  IL_02AA: call 0x0A000894  // System.Runtime.CompilerServices.ValueTaskAwaiter::GetResult
  IL_02AF: ldarg.0
  IL_02B0: ldfld 0x04000F95  // <SaveArt_Click>d__33::<>7__wrap6
  IL_02B5: stloc.s 8
  IL_02B7: ldloc.s 8
  IL_02B9: brfalse.s IL_02D2
  IL_02BB: ldloc.s 8
  IL_02BD: isinst 0x01000059  // System.Exception
  IL_02C2: dup
  IL_02C3: brtrue.s IL_02C8
  IL_02C5: ldloc.s 8
  IL_02C7: throw
  IL_02C8: call 0x0A000563  // System.Runtime.ExceptionServices.ExceptionDispatchInfo::Capture
  IL_02CD: callvirt 0x0A000564  // System.Runtime.ExceptionServices.ExceptionDispatchInfo::Throw
  IL_02D2: ldarg.0
  IL_02D3: ldnull
  IL_02D4: stfld 0x04000F95  // <SaveArt_Click>d__33::<>7__wrap6
  IL_02D9: leave.s IL_02F3
  IL_02DB: ldloc.0
  IL_02DC: ldc.i4.0
  IL_02DD: bge.s IL_02F2
  IL_02DF: ldarg.0
  IL_02E0: ldfld 0x04000F94  // <SaveArt_Click>d__33::<data>5__6
  IL_02E5: brfalse.s IL_02F2
  IL_02E7: ldarg.0
  IL_02E8: ldfld 0x04000F94  // <SaveArt_Click>d__33::<data>5__6
  IL_02ED: callvirt 0x0A00005F  // System.IDisposable::Dispose
  IL_02F2: endfinally
  IL_02F3: leave.s IL_030D
  IL_02F5: ldloc.0
  IL_02F6: ldc.i4.0
  IL_02F7: bge.s IL_030C
  IL_02F9: ldarg.0
  IL_02FA: ldfld 0x04000F93  // <SaveArt_Click>d__33::<image>5__5
  IL_02FF: brfalse.s IL_030C
  IL_0301: ldarg.0
  IL_0302: ldfld 0x04000F93  // <SaveArt_Click>d__33::<image>5__5
  IL_0307: callvirt 0x0A00005F  // System.IDisposable::Dispose
  IL_030C: endfinally
  IL_030D: ldarg.0
  IL_030E: ldnull
  IL_030F: stfld 0x04000F93  // <SaveArt_Click>d__33::<image>5__5
  IL_0314: ldarg.0
  IL_0315: ldnull
  IL_0316: stfld 0x04000F94  // <SaveArt_Click>d__33::<data>5__6
  IL_031B: leave.s IL_033D
  IL_031D: stloc.s 11
  IL_031F: ldloc.1
  IL_0320: ldfld 0x04000F39  // RuinaModStudio.Views.V10PanelWindow::ArtStatus
  IL_0325: ldstr 0x70019D2E  // "保存失败："
  IL_032A: ldloc.s 11
  IL_032C: callvirt 0x0A0000E5  // System.Exception::get_Message
  IL_0331: call 0x0A0000DE  // System.String::Concat
  IL_0336: callvirt 0x0A00010C  // Avalonia.Controls.TextBlock::set_Text
  IL_033B: leave.s IL_033D
  IL_033D: leave.s IL_0358
  IL_033F: stloc.s 12
  IL_0341: ldarg.0
  IL_0342: ldc.i4.s -2
  IL_0344: stfld 0x04000F8B  // <SaveArt_Click>d__33::<>1__state
  IL_0349: ldarg.0
  IL_034A: ldflda 0x04000F8C  // <SaveArt_Click>d__33::<>t__builder
  IL_034F: ldloc.s 12
  IL_0351: call 0x0A000162  // System.Runtime.CompilerServices.AsyncVoidMethodBuilder::SetException
  IL_0356: leave.s IL_036B
  IL_0358: ldarg.0
  IL_0359: ldc.i4.s -2
  IL_035B: stfld 0x04000F8B  // <SaveArt_Click>d__33::<>1__state
  IL_0360: ldarg.0
  IL_0361: ldflda 0x04000F8C  // <SaveArt_Click>d__33::<>t__builder
  IL_0366: call 0x0A000163  // System.Runtime.CompilerServices.AsyncVoidMethodBuilder::SetResult
  IL_036B: ret
.eh.fat 0 535 37 572 12 16777217
.eh.fat 2 506 225 731 24 0
.eh.fat 2 481 276 757 24 0
.eh.fat 0 459 338 797 32 16777305
.eh.fat 0 14 817 831 25 16777305
.end

.method 0x06000C2F <SaveArt_Click>d__33::SetStateMachine
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldflda 0x04000F8C  // <SaveArt_Click>d__33::<>t__builder
  IL_0006: ldarg.1
  IL_0007: call 0x0A000165  // System.Runtime.CompilerServices.AsyncVoidMethodBuilder::SetStateMachine
  IL_000C: ret
.end

.method 0x06000C30 <SaveBatch_Click>d__56::MoveNext
.header 0x301b 6 0x110003b3
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04000F98  // <SaveBatch_Click>d__56::<>1__state
  IL_0006: stloc.0
  IL_0007: ldarg.0
  IL_0008: ldfld 0x04000F9A  // <SaveBatch_Click>d__56::<>4__this
  IL_000D: stloc.1
  IL_000E: ldloc.0
  IL_000F: brfalse.s IL_001E
  IL_0011: ldloc.1
  IL_0012: ldfld 0x04000F12  // RuinaModStudio.Views.V10PanelWindow::_project
  IL_0017: brtrue.s IL_001E
  IL_0019: leave IL_014A
  IL_001E: nop
  IL_001F: ldloc.0
  IL_0020: brfalse IL_00B9
  IL_0025: ldarg.0
  IL_0026: ldloc.1
  IL_0027: call 0x06000BF1  // RuinaModStudio.Views.V10PanelWindow::Edits
  IL_002C: stfld 0x04000F9B  // <SaveBatch_Click>d__56::<rows>5__2
  IL_0031: ldloc.1
  IL_0032: call 0x0A000552  // Avalonia.Controls.TopLevel::get_StorageProvider
  IL_0037: newobj 0x0A000565  // Avalonia.Platform.Storage.FilePickerSaveOptions::.ctor
  IL_003C: dup
  IL_003D: ldstr 0x70019D3A  // "保存工程批量任务"
  IL_0042: callvirt 0x0A000554  // Avalonia.Platform.Storage.PickerOptions::set_Title
  IL_0047: dup
  IL_0048: ldstr 0x70019D4C  // "批量任务.csv"
  IL_004D: callvirt 0x0A000566  // Avalonia.Platform.Storage.PickerOptions::set_SuggestedFileName
  IL_0052: dup
  IL_0053: ldstr 0x70017B14  // "csv"
  IL_0058: callvirt 0x0A000567  // Avalonia.Platform.Storage.FilePickerSaveOptions::set_DefaultExtension
  IL_005D: dup
  IL_005E: ldstr 0x70019D5E  // "任务表"
  IL_0063: newobj 0x0A000502  // Avalonia.Platform.Storage.FilePickerFileType::.ctor
  IL_0068: dup
  IL_0069: ldstr 0x7000E549  // "*.csv"
  IL_006E: newobj 0x0A000503  // ::.ctor
  IL_0073: callvirt 0x0A000504  // Avalonia.Platform.Storage.FilePickerFileType::set_Patterns
  IL_0078: newobj 0x0A000557  // ::.ctor
  IL_007D: callvirt 0x0A00072B  // Avalonia.Platform.Storage.FilePickerSaveOptions::set_FileTypeChoices
  IL_0082: callvirt 0x0A000568  // Avalonia.Platform.Storage.IStorageProvider::SaveFilePickerAsync
  IL_0087: callvirt 0x0A000569  // ::GetAwaiter
  IL_008C: stloc.3
  IL_008D: ldloca.s 3
  IL_008F: call 0x0A00056A  // ::get_IsCompleted
  IL_0094: brtrue.s IL_00D5
  IL_0096: ldarg.0
  IL_0097: ldc.i4.0
  IL_0098: dup
  IL_0099: stloc.0
  IL_009A: stfld 0x04000F98  // <SaveBatch_Click>d__56::<>1__state
  IL_009F: ldarg.0
  IL_00A0: ldloc.3
  IL_00A1: stfld 0x04000F9C  // <SaveBatch_Click>d__56::<>u__1
  IL_00A6: ldarg.0
  IL_00A7: ldflda 0x04000F99  // <SaveBatch_Click>d__56::<>t__builder
  IL_00AC: ldloca.s 3
  IL_00AE: ldarg.0
  IL_00AF: call 0x2B0004D9  // System.Runtime.CompilerServices.AsyncVoidMethodBuilder::AwaitUnsafeOnCompleted
  IL_00B4: leave IL_015D
  IL_00B9: ldarg.0
  IL_00BA: ldfld 0x04000F9C  // <SaveBatch_Click>d__56::<>u__1
  IL_00BF: stloc.3
  IL_00C0: ldarg.0
  IL_00C1: ldflda 0x04000F9C  // <SaveBatch_Click>d__56::<>u__1
  IL_00C6: initobj 0x1B000141
  IL_00CC: ldarg.0
  IL_00CD: ldc.i4.m1
  IL_00CE: dup
  IL_00CF: stloc.0
  IL_00D0: stfld 0x04000F98  // <SaveBatch_Click>d__56::<>1__state
  IL_00D5: ldloca.s 3
  IL_00D7: call 0x0A00056B  // ::GetResult
  IL_00DC: dup
  IL_00DD: brtrue.s IL_00E3
  IL_00DF: pop
  IL_00E0: ldnull
  IL_00E1: br.s IL_00E8
  IL_00E3: call 0x0A00052C  // Avalonia.Platform.Storage.StorageProviderExtensions::TryGetLocalPath
  IL_00E8: stloc.2
  IL_00E9: ldloc.2
  IL_00EA: brtrue.s IL_00EE
  IL_00EC: leave.s IL_014A
  IL_00EE: ldloc.1
  IL_00EF: ldfld 0x04000F12  // RuinaModStudio.Views.V10PanelWindow::_project
  IL_00F4: ldloc.2
  IL_00F5: ldarg.0
  IL_00F6: ldfld 0x04000F9B  // <SaveBatch_Click>d__56::<rows>5__2
  IL_00FB: call 0x06000CC1  // RuinaModStudio.Services.ModProjectService::SaveSheet
  IL_0100: ldloc.1
  IL_0101: ldfld 0x04000F29  // RuinaModStudio.Views.V10PanelWindow::BatchStatus
  IL_0106: ldstr 0x70019D66  // "已保存任务。数值公式可使用 x 表示原值，Excel 中请将列设为文本。"
  IL_010B: callvirt 0x0A00010C  // Avalonia.Controls.TextBlock::set_Text
  IL_0110: ldarg.0
  IL_0111: ldnull
  IL_0112: stfld 0x04000F9B  // <SaveBatch_Click>d__56::<rows>5__2
  IL_0117: leave.s IL_012F
  IL_0119: stloc.s 4
  IL_011B: ldloc.1
  IL_011C: ldfld 0x04000F29  // RuinaModStudio.Views.V10PanelWindow::BatchStatus
  IL_0121: ldloc.s 4
  IL_0123: callvirt 0x0A0000E5  // System.Exception::get_Message
  IL_0128: callvirt 0x0A00010C  // Avalonia.Controls.TextBlock::set_Text
  IL_012D: leave.s IL_012F
  IL_012F: leave.s IL_014A
  IL_0131: stloc.s 5
  IL_0133: ldarg.0
  IL_0134: ldc.i4.s -2
  IL_0136: stfld 0x04000F98  // <SaveBatch_Click>d__56::<>1__state
  IL_013B: ldarg.0
  IL_013C: ldflda 0x04000F99  // <SaveBatch_Click>d__56::<>t__builder
  IL_0141: ldloc.s 5
  IL_0143: call 0x0A000162  // System.Runtime.CompilerServices.AsyncVoidMethodBuilder::SetException
  IL_0148: leave.s IL_015D
  IL_014A: ldarg.0
  IL_014B: ldc.i4.s -2
  IL_014D: stfld 0x04000F98  // <SaveBatch_Click>d__56::<>1__state
  IL_0152: ldarg.0
  IL_0153: ldflda 0x04000F99  // <SaveBatch_Click>d__56::<>t__builder
  IL_0158: call 0x0A000163  // System.Runtime.CompilerServices.AsyncVoidMethodBuilder::SetResult
  IL_015D: ret
.eh.fat 0 31 250 281 22 16777305
.eh.fat 0 14 291 305 25 16777305
.end

.method 0x06000C31 <SaveBatch_Click>d__56::SetStateMachine
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldflda 0x04000F99  // <SaveBatch_Click>d__56::<>t__builder
  IL_0006: ldarg.1
  IL_0007: call 0x0A000165  // System.Runtime.CompilerServices.AsyncVoidMethodBuilder::SetStateMachine
  IL_000C: ret
.end

.method 0x06000C32 <ShowMessage>d__34::MoveNext
.header 0x301b 8 0x110003b4
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04000F9D  // <ShowMessage>d__34::<>1__state
  IL_0006: stloc.0
  IL_0007: ldarg.0
  IL_0008: ldfld 0x04000FA1  // <ShowMessage>d__34::<>4__this
  IL_000D: stloc.1
  IL_000E: ldloc.0
  IL_000F: brfalse IL_0186
  IL_0014: newobj 0x06000C0F  // <>c__DisplayClass34_0::.ctor
  IL_0019: stloc.2
  IL_001A: ldloc.2
  IL_001B: newobj 0x0A000101  // Avalonia.Controls.Window::.ctor
  IL_0020: dup
  IL_0021: ldarg.0
  IL_0022: ldfld 0x04000F9F  // <ShowMessage>d__34::title
  IL_0027: callvirt 0x0A00011C  // Avalonia.Controls.Window::set_Title
  IL_002C: dup
  IL_002D: ldc.r8 0x1.1800000000000p+9
  IL_0036: callvirt 0x0A00011D  // Avalonia.Layout.Layoutable::set_Width
  IL_003B: dup
  IL_003C: ldc.r8 0x1.6800000000000p+8
  IL_0045: callvirt 0x0A00011E  // Avalonia.Layout.Layoutable::set_Height
  IL_004A: dup
  IL_004B: ldc.i4.2
  IL_004C: callvirt 0x0A000123  // Avalonia.Controls.Window::set_WindowStartupLocation
  IL_0051: dup
  IL_0052: ldstr 0x70019DB0  // "#171A21"
  IL_0057: call 0x0A000066  // Avalonia.Media.Color::Parse
  IL_005C: ldc.r8 0x1.0000000000000p+0
  IL_0065: newobj 0x0A000067  // Avalonia.Media.SolidColorBrush::.ctor
  IL_006A: callvirt 0x0A0001C5  // Avalonia.Controls.Primitives.TemplatedControl::set_Background
  IL_006F: stfld 0x04000F4B  // <>c__DisplayClass34_0::dialog
  IL_0074: newobj 0x0A000154  // Avalonia.Controls.Button::.ctor
  IL_0079: dup
  IL_007A: ldstr 0x700035D0  // "关闭"
  IL_007F: callvirt 0x0A000125  // Avalonia.Controls.ContentControl::set_Content
  IL_0084: dup
  IL_0085: ldc.i4.3
  IL_0086: callvirt 0x0A000153  // Avalonia.Layout.Layoutable::set_HorizontalAlignment
  IL_008B: dup
  IL_008C: ldc.r8 0x1.4000000000000p+6
  IL_0095: callvirt 0x0A00011D  // Avalonia.Layout.Layoutable::set_Width
  IL_009A: dup
  IL_009B: ldc.r8 0x0.0p+0
  IL_00A4: ldc.r8 0x1.4000000000000p+3
  IL_00AD: ldc.r8 0x0.0p+0
  IL_00B6: ldc.r8 0x0.0p+0
  IL_00BF: newobj 0x0A000090  // Avalonia.Thickness::.ctor
  IL_00C4: callvirt 0x0A000126  // Avalonia.Layout.Layoutable::set_Margin
  IL_00C9: stloc.3
  IL_00CA: ldloc.3
  IL_00CB: ldloc.2
  IL_00CC: ldftn 0x06000C10  // <>c__DisplayClass34_0::<ShowMessage>b__0
  IL_00D2: newobj 0x0A000157  // ::.ctor
  IL_00D7: callvirt 0x0A000245  // Avalonia.Controls.Button::add_Click
  IL_00DC: ldloc.2
  IL_00DD: ldfld 0x04000F4B  // <>c__DisplayClass34_0::dialog
  IL_00E2: newobj 0x0A000139  // Avalonia.Controls.ScrollViewer::.ctor
  IL_00E7: dup
  IL_00E8: newobj 0x0A00012F  // Avalonia.Controls.StackPanel::.ctor
  IL_00ED: dup
  IL_00EE: ldc.r8 0x1.2000000000000p+4
  IL_00F7: newobj 0x0A0003E9  // Avalonia.Thickness::.ctor
  IL_00FC: callvirt 0x0A000126  // Avalonia.Layout.Layoutable::set_Margin
  IL_0101: dup
  IL_0102: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_0107: newobj 0x0A000132  // Avalonia.Controls.TextBlock::.ctor
  IL_010C: dup
  IL_010D: ldarg.0
  IL_010E: ldfld 0x04000FA0  // <ShowMessage>d__34::message
  IL_0113: callvirt 0x0A00010C  // Avalonia.Controls.TextBlock::set_Text
  IL_0118: dup
  IL_0119: ldc.i4.1
  IL_011A: callvirt 0x0A000136  // Avalonia.Controls.TextBlock::set_TextWrapping
  IL_011F: dup
  IL_0120: ldc.r8 0x1.a000000000000p+3
  IL_0129: callvirt 0x0A000133  // Avalonia.Controls.TextBlock::set_FontSize
  IL_012E: callvirt 0x0A000130  // ::Add
  IL_0133: dup
  IL_0134: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_0139: ldloc.3
  IL_013A: callvirt 0x0A000130  // ::Add
  IL_013F: callvirt 0x0A000125  // Avalonia.Controls.ContentControl::set_Content
  IL_0144: callvirt 0x0A000125  // Avalonia.Controls.ContentControl::set_Content
  IL_0149: ldloc.2
  IL_014A: ldfld 0x04000F4B  // <>c__DisplayClass34_0::dialog
  IL_014F: ldloc.1
  IL_0150: callvirt 0x0A0006E4  // Avalonia.Controls.Window::ShowDialog
  IL_0155: callvirt 0x0A0000D8  // System.Threading.Tasks.Task::GetAwaiter
  IL_015A: stloc.s 4
  IL_015C: ldloca.s 4
  IL_015E: call 0x0A00023C  // System.Runtime.CompilerServices.TaskAwaiter::get_IsCompleted
  IL_0163: brtrue.s IL_01A3
  IL_0165: ldarg.0
  IL_0166: ldc.i4.0
  IL_0167: dup
  IL_0168: stloc.0
  IL_0169: stfld 0x04000F9D  // <ShowMessage>d__34::<>1__state
  IL_016E: ldarg.0
  IL_016F: ldloc.s 4
  IL_0171: stfld 0x04000FA2  // <ShowMessage>d__34::<>u__1
  IL_0176: ldarg.0
  IL_0177: ldflda 0x04000F9E  // <ShowMessage>d__34::<>t__builder
  IL_017C: ldloca.s 4
  IL_017E: ldarg.0
  IL_017F: call 0x2B0004DA  // System.Runtime.CompilerServices.AsyncTaskMethodBuilder::AwaitUnsafeOnCompleted
  IL_0184: leave.s IL_01D8
  IL_0186: ldarg.0
  IL_0187: ldfld 0x04000FA2  // <ShowMessage>d__34::<>u__1
  IL_018C: stloc.s 4
  IL_018E: ldarg.0
  IL_018F: ldflda 0x04000FA2  // <ShowMessage>d__34::<>u__1
  IL_0194: initobj 0x01000070  // System.Runtime.CompilerServices.TaskAwaiter
  IL_019A: ldarg.0
  IL_019B: ldc.i4.m1
  IL_019C: dup
  IL_019D: stloc.0
  IL_019E: stfld 0x04000F9D  // <ShowMessage>d__34::<>1__state
  IL_01A3: ldloca.s 4
  IL_01A5: call 0x0A0000D9  // System.Runtime.CompilerServices.TaskAwaiter::GetResult
  IL_01AA: leave.s IL_01C5
  IL_01AC: stloc.s 5
  IL_01AE: ldarg.0
  IL_01AF: ldc.i4.s -2
  IL_01B1: stfld 0x04000F9D  // <ShowMessage>d__34::<>1__state
  IL_01B6: ldarg.0
  IL_01B7: ldflda 0x04000F9E  // <ShowMessage>d__34::<>t__builder
  IL_01BC: ldloc.s 5
  IL_01BE: call 0x0A000295  // System.Runtime.CompilerServices.AsyncTaskMethodBuilder::SetException
  IL_01C3: leave.s IL_01D8
  IL_01C5: ldarg.0
  IL_01C6: ldc.i4.s -2
  IL_01C8: stfld 0x04000F9D  // <ShowMessage>d__34::<>1__state
  IL_01CD: ldarg.0
  IL_01CE: ldflda 0x04000F9E  // <ShowMessage>d__34::<>t__builder
  IL_01D3: call 0x0A000296  // System.Runtime.CompilerServices.AsyncTaskMethodBuilder::SetResult
  IL_01D8: ret
.eh.fat 0 14 414 428 25 16777305
.end

.method 0x06000C33 <ShowMessage>d__34::SetStateMachine
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldflda 0x04000F9E  // <ShowMessage>d__34::<>t__builder
  IL_0006: ldarg.1
  IL_0007: call 0x0A000297  // System.Runtime.CompilerServices.AsyncTaskMethodBuilder::SetStateMachine
  IL_000C: ret
.end

.method 0x06000C34 <WorkspaceStartAsync>d__14::MoveNext
.header 0x301b 3 0x110003b5
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04000FA3  // <WorkspaceStartAsync>d__14::<>1__state
  IL_0006: stloc.0
  IL_0007: ldarg.0
  IL_0008: ldfld 0x04000FA5  // <WorkspaceStartAsync>d__14::<>4__this
  IL_000D: stloc.1
  IL_000E: ldloc.0
  IL_000F: brfalse.s IL_0050
  IL_0011: ldloc.1
  IL_0012: call 0x0A000552  // Avalonia.Controls.TopLevel::get_StorageProvider
  IL_0017: call 0x06001979  // RuinaModStudio.Services.UserDataFile::get_WorkspaceDirectory
  IL_001C: call 0x0A000703  // Avalonia.Platform.Storage.StorageProviderExtensions::TryGetFolderFromPathAsync
  IL_0021: callvirt 0x0A0006F5  // ::GetAwaiter
  IL_0026: stloc.3
  IL_0027: ldloca.s 3
  IL_0029: call 0x0A0006F6  // ::get_IsCompleted
  IL_002E: brtrue.s IL_006C
  IL_0030: ldarg.0
  IL_0031: ldc.i4.0
  IL_0032: dup
  IL_0033: stloc.0
  IL_0034: stfld 0x04000FA3  // <WorkspaceStartAsync>d__14::<>1__state
  IL_0039: ldarg.0
  IL_003A: ldloc.3
  IL_003B: stfld 0x04000FA6  // <WorkspaceStartAsync>d__14::<>u__1
  IL_0040: ldarg.0
  IL_0041: ldflda 0x04000FA4  // <WorkspaceStartAsync>d__14::<>t__builder
  IL_0046: ldloca.s 3
  IL_0048: ldarg.0
  IL_0049: call 0x2B0004DB  // ::AwaitUnsafeOnCompleted
  IL_004E: leave.s IL_00A3
  IL_0050: ldarg.0
  IL_0051: ldfld 0x04000FA6  // <WorkspaceStartAsync>d__14::<>u__1
  IL_0056: stloc.3
  IL_0057: ldarg.0
  IL_0058: ldflda 0x04000FA6  // <WorkspaceStartAsync>d__14::<>u__1
  IL_005D: initobj 0x1B0001F3
  IL_0063: ldarg.0
  IL_0064: ldc.i4.m1
  IL_0065: dup
  IL_0066: stloc.0
  IL_0067: stfld 0x04000FA3  // <WorkspaceStartAsync>d__14::<>1__state
  IL_006C: ldloca.s 3
  IL_006E: call 0x0A0006F7  // ::GetResult
  IL_0073: stloc.2
  IL_0074: leave.s IL_008F
  IL_0076: stloc.s 4
  IL_0078: ldarg.0
  IL_0079: ldc.i4.s -2
  IL_007B: stfld 0x04000FA3  // <WorkspaceStartAsync>d__14::<>1__state
  IL_0080: ldarg.0
  IL_0081: ldflda 0x04000FA4  // <WorkspaceStartAsync>d__14::<>t__builder
  IL_0086: ldloc.s 4
  IL_0088: call 0x0A0007EA  // ::SetException
  IL_008D: leave.s IL_00A3
  IL_008F: ldarg.0
  IL_0090: ldc.i4.s -2
  IL_0092: stfld 0x04000FA3  // <WorkspaceStartAsync>d__14::<>1__state
  IL_0097: ldarg.0
  IL_0098: ldflda 0x04000FA4  // <WorkspaceStartAsync>d__14::<>t__builder
  IL_009D: ldloc.2
  IL_009E: call 0x0A0007EB  // ::SetResult
  IL_00A3: ret
.eh.small 0 14 104 118 25 16777305
.end

.method 0x06000C35 <WorkspaceStartAsync>d__14::SetStateMachine
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldflda 0x04000FA4  // <WorkspaceStartAsync>d__14::<>t__builder
  IL_0006: ldarg.1
  IL_0007: call 0x0A0007EC  // ::SetStateMachine
  IL_000C: ret
.end

.method 0x06000C36 ________::Build_1
.header 0x3013 11 0x110003b6
  IL_0000: ldarg.0
  IL_0001: call 0x06000C37  // ________::CreateContext
  IL_0006: stloc.0
  IL_0007: ldloc.0
  IL_0008: newobj 0x0A000124  // Avalonia.Controls.Grid::.ctor
  IL_000D: stfld 0x0A000886  // ::IntermediateRoot
  IL_0012: ldloc.0
  IL_0013: ldfld 0x0A000886  // ::IntermediateRoot
  IL_0018: dup
  IL_0019: dup
  IL_001A: dup
  IL_001B: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_0020: stloc.1
  IL_0021: ldloc.0
  IL_0022: ldloc.1
  IL_0023: callvirt 0x0A000887  // ::PushParent
  IL_0028: ldloc.1
  IL_0029: dup
  IL_002A: newobj 0x0A000140  // Avalonia.Controls.ColumnDefinitions::.ctor
  IL_002F: dup
  IL_0030: ldc.i4.7
  IL_0031: callvirt 0x0A000141  // ::set_Capacity
  IL_0036: dup
  IL_0037: ldc.r8 0x1.0000000000000p+5
  IL_0040: ldc.i4.1
  IL_0041: newobj 0x0A000129  // Avalonia.Controls.GridLength::.ctor
  IL_0046: newobj 0x0A000142  // Avalonia.Controls.ColumnDefinition::.ctor
  IL_004B: callvirt 0x0A000143  // ::Add
  IL_0050: dup
  IL_0051: ldc.r8 0x1.9000000000000p+6
  IL_005A: ldc.i4.1
  IL_005B: newobj 0x0A000129  // Avalonia.Controls.GridLength::.ctor
  IL_0060: newobj 0x0A000142  // Avalonia.Controls.ColumnDefinition::.ctor
  IL_0065: callvirt 0x0A000143  // ::Add
  IL_006A: dup
  IL_006B: ldc.r8 0x1.4800000000000p+6
  IL_0074: ldc.i4.1
  IL_0075: newobj 0x0A000129  // Avalonia.Controls.GridLength::.ctor
  IL_007A: newobj 0x0A000142  // Avalonia.Controls.ColumnDefinition::.ctor
  IL_007F: callvirt 0x0A000143  // ::Add
  IL_0084: dup
  IL_0085: ldc.r8 0x1.0000000000000p+0
  IL_008E: ldc.i4.2
  IL_008F: newobj 0x0A000129  // Avalonia.Controls.GridLength::.ctor
  IL_0094: newobj 0x0A000142  // Avalonia.Controls.ColumnDefinition::.ctor
  IL_0099: callvirt 0x0A000143  // ::Add
  IL_009E: dup
  IL_009F: ldc.r8 0x1.9000000000000p+6
  IL_00A8: ldc.i4.1
  IL_00A9: newobj 0x0A000129  // Avalonia.Controls.GridLength::.ctor
  IL_00AE: newobj 0x0A000142  // Avalonia.Controls.ColumnDefinition::.ctor
  IL_00B3: callvirt 0x0A000143  // ::Add
  IL_00B8: dup
  IL_00B9: ldc.r8 0x1.4000000000000p+6
  IL_00C2: ldc.i4.1
  IL_00C3: newobj 0x0A000129  // Avalonia.Controls.GridLength::.ctor
  IL_00C8: newobj 0x0A000142  // Avalonia.Controls.ColumnDefinition::.ctor
  IL_00CD: callvirt 0x0A000143  // ::Add
  IL_00D2: dup
  IL_00D3: ldc.r8 0x1.b800000000000p+6
  IL_00DC: ldc.i4.1
  IL_00DD: newobj 0x0A000129  // Avalonia.Controls.GridLength::.ctor
  IL_00E2: newobj 0x0A000142  // Avalonia.Controls.ColumnDefinition::.ctor
  IL_00E7: callvirt 0x0A000143  // ::Add
  IL_00EC: callvirt 0x0A000144  // Avalonia.Controls.Grid::set_ColumnDefinitions
  IL_00F1: dup
  IL_00F2: ldc.r8 0x1.4000000000000p+2
  IL_00FB: callvirt 0x0A000145  // Avalonia.Controls.Grid::set_ColumnSpacing
  IL_0100: dup
  IL_0101: dup
  IL_0102: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_0107: newobj 0x0A00014A  // Avalonia.Controls.CheckBox::.ctor
  IL_010C: dup
  IL_010D: stloc.2
  IL_010E: dup
  IL_010F: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_0114: callvirt 0x0A000130  // ::Add
  IL_0119: pop
  IL_011A: ldloc.2
  IL_011B: dup
  IL_011C: stloc.3
  IL_011D: ldloc.0
  IL_011E: ldloc.3
  IL_011F: callvirt 0x0A000887  // ::PushParent
  IL_0124: ldloc.3
  IL_0125: dup
  IL_0126: ldsfld 0x0A000802  // Avalonia.Controls.Primitives.ToggleButton::IsCheckedProperty
  IL_012B: newobj 0x0A0001E1  // Avalonia.Data.CompiledBindingPathBuilder::.ctor
  IL_0130: call 0x06001BDD  // CompiledAvaloniaXaml.XamlIlHelpers::____________
  IL_0135: ldnull
  IL_0136: ldftn 0x0A0001E2  // Avalonia.Markup.Xaml.MarkupExtensions.CompiledBindings.PropertyInfoAccessorFactory::CreateInpcPropertyAccessor
  IL_013C: newobj 0x0A0001E3  // ::.ctor
  IL_0141: ldc.i4.0
  IL_0142: callvirt 0x2B0004DC  // Avalonia.Data.CompiledBindingPathBuilder::Property
  IL_0147: callvirt 0x0A0001E5  // Avalonia.Data.CompiledBindingPathBuilder::Build
  IL_014C: newobj 0x0A0001E6  // Avalonia.Markup.Xaml.MarkupExtensions.CompiledBindingExtension::.ctor
  IL_0151: dup
  IL_0152: ldc.i4.2
  IL_0153: callvirt 0x0A000895  // Avalonia.Data.CompiledBinding::set_Mode
  IL_0158: ldloc.0
  IL_0159: ldloc.0
  IL_015A: ldsfld 0x0A000802  // Avalonia.Controls.Primitives.ToggleButton::IsCheckedProperty
  IL_015F: stfld 0x0A000888  // ::ProvideTargetProperty
  IL_0164: callvirt 0x0A0001E7  // Avalonia.Markup.Xaml.MarkupExtensions.CompiledBindingExtension::ProvideValue
  IL_0169: ldloc.0
  IL_016A: ldnull
  IL_016B: stfld 0x0A000888  // ::ProvideTargetProperty
  IL_0170: callvirt 0x0A000122  // Avalonia.AvaloniaObject::Bind
  IL_0175: pop
  IL_0176: dup
  IL_0177: ldc.r8 0x1.c000000000000p+4
  IL_0180: callvirt 0x0A00011D  // Avalonia.Layout.Layoutable::set_Width
  IL_0185: dup
  IL_0186: ldc.r8 0x1.c000000000000p+4
  IL_018F: callvirt 0x0A000120  // Avalonia.Layout.Layoutable::set_MinHeight
  IL_0194: dup
  IL_0195: ldc.r8 0x0.0p+0
  IL_019E: ldc.r8 0x0.0p+0
  IL_01A7: ldc.r8 0x0.0p+0
  IL_01B0: ldc.r8 0x0.0p+0
  IL_01B9: newobj 0x0A000090  // Avalonia.Thickness::.ctor
  IL_01BE: callvirt 0x0A00024F  // Avalonia.Controls.Primitives.TemplatedControl::set_Padding
  IL_01C3: ldc.i4.2
  IL_01C4: callvirt 0x0A0001C0  // Avalonia.Layout.Layoutable::set_VerticalAlignment
  IL_01C9: ldloc.0
  IL_01CA: callvirt 0x0A00088C  // ::PopParent
  IL_01CF: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_01D4: dup
  IL_01D5: dup
  IL_01D6: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_01DB: newobj 0x0A000132  // Avalonia.Controls.TextBlock::.ctor
  IL_01E0: dup
  IL_01E1: stloc.s 4
  IL_01E3: dup
  IL_01E4: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_01E9: callvirt 0x0A000130  // ::Add
  IL_01EE: pop
  IL_01EF: ldloc.s 4
  IL_01F1: dup
  IL_01F2: stloc.s 5
  IL_01F4: ldloc.0
  IL_01F5: ldloc.s 5
  IL_01F7: callvirt 0x0A000887  // ::PushParent
  IL_01FC: ldloc.s 5
  IL_01FE: dup
  IL_01FF: ldc.i4.1
  IL_0200: call 0x0A000146  // Avalonia.Controls.Grid::SetColumn
  IL_0205: dup
  IL_0206: ldsfld 0x0A0001E0  // Avalonia.Controls.TextBlock::TextProperty
  IL_020B: newobj 0x0A0001E1  // Avalonia.Data.CompiledBindingPathBuilder::.ctor
  IL_0210: call 0x06001BDF  // CompiledAvaloniaXaml.XamlIlHelpers::_______________
  IL_0215: ldnull
  IL_0216: ldftn 0x0A0001E2  // Avalonia.Markup.Xaml.MarkupExtensions.CompiledBindings.PropertyInfoAccessorFactory::CreateInpcPropertyAccessor
  IL_021C: newobj 0x0A0001E3  // ::.ctor
  IL_0221: ldc.i4.0
  IL_0222: callvirt 0x2B0004DD  // Avalonia.Data.CompiledBindingPathBuilder::Property
  IL_0227: callvirt 0x0A0001E5  // Avalonia.Data.CompiledBindingPathBuilder::Build
  IL_022C: newobj 0x0A0001E6  // Avalonia.Markup.Xaml.MarkupExtensions.CompiledBindingExtension::.ctor
  IL_0231: dup
  IL_0232: pop
  IL_0233: ldloc.0
  IL_0234: ldloc.0
  IL_0235: ldsfld 0x0A0001E0  // Avalonia.Controls.TextBlock::TextProperty
  IL_023A: stfld 0x0A000888  // ::ProvideTargetProperty
  IL_023F: callvirt 0x0A0001E7  // Avalonia.Markup.Xaml.MarkupExtensions.CompiledBindingExtension::ProvideValue
  IL_0244: ldloc.0
  IL_0245: ldnull
  IL_0246: stfld 0x0A000888  // ::ProvideTargetProperty
  IL_024B: callvirt 0x0A000122  // Avalonia.AvaloniaObject::Bind
  IL_0250: pop
  IL_0251: dup
  IL_0252: ldc.r8 0x1.8000000000000p+3
  IL_025B: callvirt 0x0A000133  // Avalonia.Controls.TextBlock::set_FontSize
  IL_0260: ldc.i4.2
  IL_0261: callvirt 0x0A0001C0  // Avalonia.Layout.Layoutable::set_VerticalAlignment
  IL_0266: ldloc.0
  IL_0267: callvirt 0x0A00088C  // ::PopParent
  IL_026C: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_0271: dup
  IL_0272: dup
  IL_0273: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_0278: newobj 0x0A000132  // Avalonia.Controls.TextBlock::.ctor
  IL_027D: dup
  IL_027E: stloc.s 6
  IL_0280: dup
  IL_0281: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_0286: callvirt 0x0A000130  // ::Add
  IL_028B: pop
  IL_028C: ldloc.s 6
  IL_028E: dup
  IL_028F: stloc.s 5
  IL_0291: ldloc.0
  IL_0292: ldloc.s 5
  IL_0294: callvirt 0x0A000887  // ::PushParent
  IL_0299: ldloc.s 5
  IL_029B: dup
  IL_029C: ldc.i4.2
  IL_029D: call 0x0A000146  // Avalonia.Controls.Grid::SetColumn
  IL_02A2: dup
  IL_02A3: ldsfld 0x0A0001E0  // Avalonia.Controls.TextBlock::TextProperty
  IL_02A8: newobj 0x0A0001E1  // Avalonia.Data.CompiledBindingPathBuilder::.ctor
  IL_02AD: call 0x06001BE1  // CompiledAvaloniaXaml.XamlIlHelpers::__________________
  IL_02B2: ldnull
  IL_02B3: ldftn 0x0A0001E2  // Avalonia.Markup.Xaml.MarkupExtensions.CompiledBindings.PropertyInfoAccessorFactory::CreateInpcPropertyAccessor
  IL_02B9: newobj 0x0A0001E3  // ::.ctor
  IL_02BE: ldc.i4.0
  IL_02BF: callvirt 0x2B0004DD  // Avalonia.Data.CompiledBindingPathBuilder::Property
  IL_02C4: callvirt 0x0A0001E5  // Avalonia.Data.CompiledBindingPathBuilder::Build
  IL_02C9: newobj 0x0A0001E6  // Avalonia.Markup.Xaml.MarkupExtensions.CompiledBindingExtension::.ctor
  IL_02CE: dup
  IL_02CF: pop
  IL_02D0: ldloc.0
  IL_02D1: ldloc.0
  IL_02D2: ldsfld 0x0A0001E0  // Avalonia.Controls.TextBlock::TextProperty
  IL_02D7: stfld 0x0A000888  // ::ProvideTargetProperty
  IL_02DC: callvirt 0x0A0001E7  // Avalonia.Markup.Xaml.MarkupExtensions.CompiledBindingExtension::ProvideValue
  IL_02E1: ldloc.0
  IL_02E2: ldnull
  IL_02E3: stfld 0x0A000888  // ::ProvideTargetProperty
  IL_02E8: callvirt 0x0A000122  // Avalonia.AvaloniaObject::Bind
  IL_02ED: pop
  IL_02EE: dup
  IL_02EF: ldc.r8 0x1.8000000000000p+3
  IL_02F8: callvirt 0x0A000133  // Avalonia.Controls.TextBlock::set_FontSize
  IL_02FD: dup
  IL_02FE: ldc.i4.2
  IL_02FF: callvirt 0x0A0001C0  // Avalonia.Layout.Layoutable::set_VerticalAlignment
  IL_0304: call 0x0A0001CC  // Avalonia.Media.TextTrimming::get_CharacterEllipsis
  IL_0309: callvirt 0x0A0001CD  // Avalonia.Controls.TextBlock::set_TextTrimming
  IL_030E: ldloc.0
  IL_030F: callvirt 0x0A00088C  // ::PopParent
  IL_0314: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_0319: dup
  IL_031A: dup
  IL_031B: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_0320: newobj 0x0A000132  // Avalonia.Controls.TextBlock::.ctor
  IL_0325: dup
  IL_0326: stloc.s 7
  IL_0328: dup
  IL_0329: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_032E: callvirt 0x0A000130  // ::Add
  IL_0333: pop
  IL_0334: ldloc.s 7
  IL_0336: dup
  IL_0337: stloc.s 5
  IL_0339: ldloc.0
  IL_033A: ldloc.s 5
  IL_033C: callvirt 0x0A000887  // ::PushParent
  IL_0341: ldloc.s 5
  IL_0343: dup
  IL_0344: ldc.i4.3
  IL_0345: call 0x0A000146  // Avalonia.Controls.Grid::SetColumn
  IL_034A: dup
  IL_034B: ldsfld 0x0A0001E0  // Avalonia.Controls.TextBlock::TextProperty
  IL_0350: newobj 0x0A0001E1  // Avalonia.Data.CompiledBindingPathBuilder::.ctor
  IL_0355: call 0x06001BE3  // CompiledAvaloniaXaml.XamlIlHelpers::_____________________
  IL_035A: ldnull
  IL_035B: ldftn 0x0A0001E2  // Avalonia.Markup.Xaml.MarkupExtensions.CompiledBindings.PropertyInfoAccessorFactory::CreateInpcPropertyAccessor
  IL_0361: newobj 0x0A0001E3  // ::.ctor
  IL_0366: ldc.i4.0
  IL_0367: callvirt 0x2B0004DD  // Avalonia.Data.CompiledBindingPathBuilder::Property
  IL_036C: callvirt 0x0A0001E5  // Avalonia.Data.CompiledBindingPathBuilder::Build
  IL_0371: newobj 0x0A0001E6  // Avalonia.Markup.Xaml.MarkupExtensions.CompiledBindingExtension::.ctor
  IL_0376: dup
  IL_0377: pop
  IL_0378: ldloc.0
  IL_0379: ldloc.0
  IL_037A: ldsfld 0x0A0001E0  // Avalonia.Controls.TextBlock::TextProperty
  IL_037F: stfld 0x0A000888  // ::ProvideTargetProperty
  IL_0384: callvirt 0x0A0001E7  // Avalonia.Markup.Xaml.MarkupExtensions.CompiledBindingExtension::ProvideValue
  IL_0389: ldloc.0
  IL_038A: ldnull
  IL_038B: stfld 0x0A000888  // ::ProvideTargetProperty
  IL_0390: callvirt 0x0A000122  // Avalonia.AvaloniaObject::Bind
  IL_0395: pop
  IL_0396: dup
  IL_0397: ldc.r8 0x1.8000000000000p+3
  IL_03A0: callvirt 0x0A000133  // Avalonia.Controls.TextBlock::set_FontSize
  IL_03A5: dup
  IL_03A6: ldc.i4.2
  IL_03A7: callvirt 0x0A0001C0  // Avalonia.Layout.Layoutable::set_VerticalAlignment
  IL_03AC: dup
  IL_03AD: call 0x0A0001CC  // Avalonia.Media.TextTrimming::get_CharacterEllipsis
  IL_03B2: callvirt 0x0A0001CD  // Avalonia.Controls.TextBlock::set_TextTrimming
  IL_03B7: newobj 0x0A0001E1  // Avalonia.Data.CompiledBindingPathBuilder::.ctor
  IL_03BC: call 0x06001BE3  // CompiledAvaloniaXaml.XamlIlHelpers::_____________________
  IL_03C1: ldnull
  IL_03C2: ldftn 0x0A0001E2  // Avalonia.Markup.Xaml.MarkupExtensions.CompiledBindings.PropertyInfoAccessorFactory::CreateInpcPropertyAccessor
  IL_03C8: newobj 0x0A0001E3  // ::.ctor
  IL_03CD: ldc.i4.0
  IL_03CE: callvirt 0x2B0004DD  // Avalonia.Data.CompiledBindingPathBuilder::Property
  IL_03D3: callvirt 0x0A0001E5  // Avalonia.Data.CompiledBindingPathBuilder::Build
  IL_03D8: newobj 0x0A0001E6  // Avalonia.Markup.Xaml.MarkupExtensions.CompiledBindingExtension::.ctor
  IL_03DD: dup
  IL_03DE: pop
  IL_03DF: ldloc.0
  IL_03E0: ldloc.0
  IL_03E1: ldsfld 0x0A000810  // Avalonia.Controls.ToolTip::TipProperty
  IL_03E6: stfld 0x0A000888  // ::ProvideTargetProperty
  IL_03EB: callvirt 0x0A0001E7  // Avalonia.Markup.Xaml.MarkupExtensions.CompiledBindingExtension::ProvideValue
  IL_03F0: ldloc.0
  IL_03F1: ldnull
  IL_03F2: stfld 0x0A000888  // ::ProvideTargetProperty
  IL_03F7: call 0x06001BEE  // CompiledAvaloniaXaml.XamlDynamicSetters::<>XamlDynamicSetter_1
  IL_03FC: ldloc.0
  IL_03FD: callvirt 0x0A00088C  // ::PopParent
  IL_0402: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_0407: dup
  IL_0408: dup
  IL_0409: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_040E: newobj 0x0A000132  // Avalonia.Controls.TextBlock::.ctor
  IL_0413: dup
  IL_0414: stloc.s 8
  IL_0416: dup
  IL_0417: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_041C: callvirt 0x0A000130  // ::Add
  IL_0421: pop
  IL_0422: ldloc.s 8
  IL_0424: dup
  IL_0425: stloc.s 5
  IL_0427: ldloc.0
  IL_0428: ldloc.s 5
  IL_042A: callvirt 0x0A000887  // ::PushParent
  IL_042F: ldloc.s 5
  IL_0431: dup
  IL_0432: ldc.i4.4
  IL_0433: call 0x0A000146  // Avalonia.Controls.Grid::SetColumn
  IL_0438: dup
  IL_0439: ldsfld 0x0A0001E0  // Avalonia.Controls.TextBlock::TextProperty
  IL_043E: newobj 0x0A0001E1  // Avalonia.Data.CompiledBindingPathBuilder::.ctor
  IL_0443: call 0x06001BE5  // CompiledAvaloniaXaml.XamlIlHelpers::________________________
  IL_0448: ldnull
  IL_0449: ldftn 0x0A0001E2  // Avalonia.Markup.Xaml.MarkupExtensions.CompiledBindings.PropertyInfoAccessorFactory::CreateInpcPropertyAccessor
  IL_044F: newobj 0x0A0001E3  // ::.ctor
  IL_0454: ldc.i4.0
  IL_0455: callvirt 0x2B0004DD  // Avalonia.Data.CompiledBindingPathBuilder::Property
  IL_045A: callvirt 0x0A0001E5  // Avalonia.Data.CompiledBindingPathBuilder::Build
  IL_045F: newobj 0x0A0001E6  // Avalonia.Markup.Xaml.MarkupExtensions.CompiledBindingExtension::.ctor
  IL_0464: dup
  IL_0465: pop
  IL_0466: ldloc.0
  IL_0467: ldloc.0
  IL_0468: ldsfld 0x0A0001E0  // Avalonia.Controls.TextBlock::TextProperty
  IL_046D: stfld 0x0A000888  // ::ProvideTargetProperty
  IL_0472: callvirt 0x0A0001E7  // Avalonia.Markup.Xaml.MarkupExtensions.CompiledBindingExtension::ProvideValue
  IL_0477: ldloc.0
  IL_0478: ldnull
  IL_0479: stfld 0x0A000888  // ::ProvideTargetProperty
  IL_047E: callvirt 0x0A000122  // Avalonia.AvaloniaObject::Bind
  IL_0483: pop
  IL_0484: dup
  IL_0485: ldc.r8 0x1.8000000000000p+3
  IL_048E: callvirt 0x0A000133  // Avalonia.Controls.TextBlock::set_FontSize
  IL_0493: dup
  IL_0494: callvirt 0x0A000137  // Avalonia.StyledElement::get_Classes
  IL_0499: ldstr 0x700006A6  // "muted"
  IL_049E: callvirt 0x0A000138  // Avalonia.Controls.Classes::Add
  IL_04A3: ldc.i4.2
  IL_04A4: callvirt 0x0A0001C0  // Avalonia.Layout.Layoutable::set_VerticalAlignment
  IL_04A9: ldloc.0
  IL_04AA: callvirt 0x0A00088C  // ::PopParent
  IL_04AF: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_04B4: dup
  IL_04B5: dup
  IL_04B6: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_04BB: newobj 0x0A000132  // Avalonia.Controls.TextBlock::.ctor
  IL_04C0: dup
  IL_04C1: stloc.s 9
  IL_04C3: dup
  IL_04C4: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_04C9: callvirt 0x0A000130  // ::Add
  IL_04CE: pop
  IL_04CF: ldloc.s 9
  IL_04D1: dup
  IL_04D2: stloc.s 5
  IL_04D4: ldloc.0
  IL_04D5: ldloc.s 5
  IL_04D7: callvirt 0x0A000887  // ::PushParent
  IL_04DC: ldloc.s 5
  IL_04DE: dup
  IL_04DF: ldc.i4.5
  IL_04E0: call 0x0A000146  // Avalonia.Controls.Grid::SetColumn
  IL_04E5: dup
  IL_04E6: ldsfld 0x0A0001E0  // Avalonia.Controls.TextBlock::TextProperty
  IL_04EB: newobj 0x0A0001E1  // Avalonia.Data.CompiledBindingPathBuilder::.ctor
  IL_04F0: call 0x06001BE7  // CompiledAvaloniaXaml.XamlIlHelpers::___________________________
  IL_04F5: ldnull
  IL_04F6: ldftn 0x0A0001E2  // Avalonia.Markup.Xaml.MarkupExtensions.CompiledBindings.PropertyInfoAccessorFactory::CreateInpcPropertyAccessor
  IL_04FC: newobj 0x0A0001E3  // ::.ctor
  IL_0501: ldc.i4.0
  IL_0502: callvirt 0x2B0004DD  // Avalonia.Data.CompiledBindingPathBuilder::Property
  IL_0507: callvirt 0x0A0001E5  // Avalonia.Data.CompiledBindingPathBuilder::Build
  IL_050C: newobj 0x0A0001E6  // Avalonia.Markup.Xaml.MarkupExtensions.CompiledBindingExtension::.ctor
  IL_0511: dup
  IL_0512: pop
  IL_0513: ldloc.0
  IL_0514: ldloc.0
  IL_0515: ldsfld 0x0A0001E0  // Avalonia.Controls.TextBlock::TextProperty
  IL_051A: stfld 0x0A000888  // ::ProvideTargetProperty
  IL_051F: callvirt 0x0A0001E7  // Avalonia.Markup.Xaml.MarkupExtensions.CompiledBindingExtension::ProvideValue
  IL_0524: ldloc.0
  IL_0525: ldnull
  IL_0526: stfld 0x0A000888  // ::ProvideTargetProperty
  IL_052B: callvirt 0x0A000122  // Avalonia.AvaloniaObject::Bind
  IL_0530: pop
  IL_0531: dup
  IL_0532: ldc.r8 0x1.8000000000000p+3
  IL_053B: callvirt 0x0A000133  // Avalonia.Controls.TextBlock::set_FontSize
  IL_0540: ldc.i4.2
  IL_0541: callvirt 0x0A0001C0  // Avalonia.Layout.Layoutable::set_VerticalAlignment
  IL_0546: ldloc.0
  IL_0547: callvirt 0x0A00088C  // ::PopParent
  IL_054C: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_0551: dup
  IL_0552: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_0557: newobj 0x0A00013B  // Avalonia.Controls.TextBox::.ctor
  IL_055C: dup
  IL_055D: stloc.s 10
  IL_055F: dup
  IL_0560: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_0565: callvirt 0x0A000130  // ::Add
  IL_056A: pop
  IL_056B: ldloc.s 10
  IL_056D: dup
  IL_056E: stloc.s 11
  IL_0570: ldloc.0
  IL_0571: ldloc.s 11
  IL_0573: callvirt 0x0A000887  // ::PushParent
  IL_0578: ldloc.s 11
  IL_057A: dup
  IL_057B: ldc.i4.6
  IL_057C: call 0x0A000146  // Avalonia.Controls.Grid::SetColumn
  IL_0581: dup
  IL_0582: ldsfld 0x0A00049B  // Avalonia.Controls.TextBox::TextProperty
  IL_0587: newobj 0x0A0001E1  // Avalonia.Data.CompiledBindingPathBuilder::.ctor
  IL_058C: call 0x06001BEA  // CompiledAvaloniaXaml.XamlIlHelpers::_______________________________
  IL_0591: ldnull
  IL_0592: ldftn 0x0A0001E2  // Avalonia.Markup.Xaml.MarkupExtensions.CompiledBindings.PropertyInfoAccessorFactory::CreateInpcPropertyAccessor
  IL_0598: newobj 0x0A0001E3  // ::.ctor
  IL_059D: ldc.i4.0
  IL_059E: callvirt 0x2B0004DD  // Avalonia.Data.CompiledBindingPathBuilder::Property
  IL_05A3: callvirt 0x0A0001E5  // Avalonia.Data.CompiledBindingPathBuilder::Build
  IL_05A8: newobj 0x0A0001E6  // Avalonia.Markup.Xaml.MarkupExtensions.CompiledBindingExtension::.ctor
  IL_05AD: dup
  IL_05AE: ldc.i4.2
  IL_05AF: callvirt 0x0A000895  // Avalonia.Data.CompiledBinding::set_Mode
  IL_05B4: ldloc.0
  IL_05B5: ldloc.0
  IL_05B6: ldsfld 0x0A00049B  // Avalonia.Controls.TextBox::TextProperty
  IL_05BB: stfld 0x0A000888  // ::ProvideTargetProperty
  IL_05C0: callvirt 0x0A0001E7  // Avalonia.Markup.Xaml.MarkupExtensions.CompiledBindingExtension::ProvideValue
  IL_05C5: ldloc.0
  IL_05C6: ldnull
  IL_05C7: stfld 0x0A000888  // ::ProvideTargetProperty
  IL_05CC: callvirt 0x0A000122  // Avalonia.AvaloniaObject::Bind
  IL_05D1: pop
  IL_05D2: dup
  IL_05D3: ldsfld 0x0A0004C2  // Avalonia.Visual::IsVisibleProperty
  IL_05D8: newobj 0x0A0001E1  // Avalonia.Data.CompiledBindingPathBuilder::.ctor
  IL_05DD: call 0x06001BED  // CompiledAvaloniaXaml.XamlIlHelpers::___________________________________
  IL_05E2: ldnull
  IL_05E3: ldftn 0x0A0001E2  // Avalonia.Markup.Xaml.MarkupExtensions.CompiledBindings.PropertyInfoAccessorFactory::CreateInpcPropertyAccessor
  IL_05E9: newobj 0x0A0001E3  // ::.ctor
  IL_05EE: ldc.i4.0
  IL_05EF: callvirt 0x2B0004DC  // Avalonia.Data.CompiledBindingPathBuilder::Property
  IL_05F4: callvirt 0x0A0001E5  // Avalonia.Data.CompiledBindingPathBuilder::Build
  IL_05F9: newobj 0x0A0001E6  // Avalonia.Markup.Xaml.MarkupExtensions.CompiledBindingExtension::.ctor
  IL_05FE: dup
  IL_05FF: pop
  IL_0600: ldloc.0
  IL_0601: ldloc.0
  IL_0602: ldsfld 0x0A0004C2  // Avalonia.Visual::IsVisibleProperty
  IL_0607: stfld 0x0A000888  // ::ProvideTargetProperty
  IL_060C: callvirt 0x0A0001E7  // Avalonia.Markup.Xaml.MarkupExtensions.CompiledBindingExtension::ProvideValue
  IL_0611: ldloc.0
  IL_0612: ldnull
  IL_0613: stfld 0x0A000888  // ::ProvideTargetProperty
  IL_0618: callvirt 0x0A000122  // Avalonia.AvaloniaObject::Bind
  IL_061D: pop
  IL_061E: dup
  IL_061F: ldc.r8 0x1.8000000000000p+3
  IL_0628: callvirt 0x0A0002DB  // Avalonia.Controls.Primitives.TemplatedControl::set_FontSize
  IL_062D: dup
  IL_062E: ldstr 0x70019DC0  // "引用改为 ID"
  IL_0633: callvirt 0x0A00013F  // Avalonia.Controls.TextBox::set_PlaceholderText
  IL_0638: ldstr 0x70019DD0  // "将可识别的本地引用改为同表内其他 ID，保留本条记录。"
  IL_063D: call 0x0A00014B  // Avalonia.Controls.ToolTip::SetTip
  IL_0642: ldloc.0
  IL_0643: callvirt 0x0A00088C  // ::PopParent
  IL_0648: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_064D: ldloc.0
  IL_064E: callvirt 0x0A00088C  // ::PopParent
  IL_0653: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_0658: ret
.end

.method 0x06000C37 ________::CreateContext
.header 0x3013 5 0x110003b7
  IL_0000: ldarg.0
  IL_0001: ldc.i4.1
  IL_0002: newarr 0x01000001  // System.Object
  IL_0007: dup
  IL_0008: ldc.i4.0
  IL_0009: ldsfld 0x040017A5  // NamespaceInfo:/Views/V10PanelWindow.axaml::Singleton
  IL_000E: castclass 0x01000001  // System.Object
  IL_0013: stelem.ref
  IL_0014: ldstr 0x7001966A  // "avares://RuinaModStudio/Views/V10PanelWindow.axaml"
  IL_0019: newobj 0x0A000884  // ::.ctor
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
  IL_004A: castclass 0x02000285  // RuinaModStudio.Views.V10PanelWindow
  IL_004F: stfld 0x0A000885  // ::RootObject
  IL_0054: ldloc.0
  IL_0055: ret
.end
