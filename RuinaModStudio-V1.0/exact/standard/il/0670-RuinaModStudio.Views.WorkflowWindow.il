
.method 0x06000C46 RuinaModStudio.Views.WorkflowWindow::.ctor
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldstr 0x700028DE  // "dashboard"
  IL_0006: newobj 0x0A0002A5  // ::.ctor
  IL_000B: ldsfld 0x04000FC1  // <>c::<>9__3_0
  IL_0010: dup
  IL_0011: brtrue.s IL_002A
  IL_0013: pop
  IL_0014: ldsfld 0x04000FC0  // <>c::<>9
  IL_0019: ldftn 0x06000C51  // <>c::<.ctor>b__3_0
  IL_001F: newobj 0x0A0000B3  // ::.ctor
  IL_0024: dup
  IL_0025: stsfld 0x04000FC1  // <>c::<>9__3_0
  IL_002A: call 0x06000C47  // RuinaModStudio.Views.WorkflowWindow::.ctor
  IL_002F: ret
.end

.method 0x06000C47 RuinaModStudio.Views.WorkflowWindow::.ctor
.header 0x3013 4 0x110003b8
  IL_0000: newobj 0x06000C52  // <>c__DisplayClass4_0::.ctor
  IL_0005: stloc.0
  IL_0006: ldloc.0
  IL_0007: ldarg.3
  IL_0008: stfld 0x04000FC2  // <>c__DisplayClass4_0::enabled
  IL_000D: ldarg.0
  IL_000E: call 0x0A000101  // Avalonia.Controls.Window::.ctor
  IL_0013: ldloc.0
  IL_0014: ldarg.0
  IL_0015: stfld 0x04000FC3  // <>c__DisplayClass4_0::<>4__this
  IL_001A: ldarg.0
  IL_001B: ldc.i4.1
  IL_001C: call 0x06000C4C  // RuinaModStudio.Views.WorkflowWindow::InitializeComponent
  IL_0021: ldarg.0
  IL_0022: ldarg.1
  IL_0023: stfld 0x04000FAD  // RuinaModStudio.Views.WorkflowWindow::_current
  IL_0028: ldarg.0
  IL_0029: ldarg.2
  IL_002A: stfld 0x04000FAC  // RuinaModStudio.Views.WorkflowWindow::_pages
  IL_002F: ldarg.0
  IL_0030: call 0x06001ADD  // RuinaModStudio.Services.WorkflowTopic::get_All
  IL_0035: ldloc.0
  IL_0036: ldftn 0x06000C53  // <>c__DisplayClass4_0::<.ctor>b__0
  IL_003C: newobj 0x0A000896  // ::.ctor
  IL_0041: call 0x2B0004DE  // System.Linq.Enumerable::Where
  IL_0046: call 0x2B0004DF  // System.Linq.Enumerable::ToArray
  IL_004B: stfld 0x04000FAB  // RuinaModStudio.Views.WorkflowWindow::_available
  IL_0050: ldarg.0
  IL_0051: ldfld 0x04000FAF  // RuinaModStudio.Views.WorkflowWindow::Query
  IL_0056: ldloc.0
  IL_0057: ldftn 0x06000C54  // <>c__DisplayClass4_0::<.ctor>b__1
  IL_005D: newobj 0x0A000102  // ::.ctor
  IL_0062: callvirt 0x0A000103  // Avalonia.Controls.TextBox::add_TextChanged
  IL_0067: ldarg.0
  IL_0068: ldfld 0x04000FB0  // RuinaModStudio.Views.WorkflowWindow::Scope
  IL_006D: ldloc.0
  IL_006E: ldftn 0x06000C55  // <>c__DisplayClass4_0::<.ctor>b__2
  IL_0074: newobj 0x0A0001C4  // ::.ctor
  IL_0079: callvirt 0x0A00025D  // Avalonia.Controls.Primitives.SelectingItemsControl::add_SelectionChanged
  IL_007E: ldarg.0
  IL_007F: ldfld 0x04000FB2  // RuinaModStudio.Views.WorkflowWindow::Topics
  IL_0084: ldloc.0
  IL_0085: ldftn 0x06000C56  // <>c__DisplayClass4_0::<.ctor>b__3
  IL_008B: newobj 0x0A0001C4  // ::.ctor
  IL_0090: callvirt 0x0A00025D  // Avalonia.Controls.Primitives.SelectingItemsControl::add_SelectionChanged
  IL_0095: ldarg.0
  IL_0096: ldfld 0x04000FB1  // RuinaModStudio.Views.WorkflowWindow::Reset
  IL_009B: ldloc.0
  IL_009C: ldftn 0x06000C57  // <>c__DisplayClass4_0::<.ctor>b__4
  IL_00A2: newobj 0x0A000157  // ::.ctor
  IL_00A7: callvirt 0x0A000245  // Avalonia.Controls.Button::add_Click
  IL_00AC: ldarg.0
  IL_00AD: ldfld 0x04000FBD  // RuinaModStudio.Views.WorkflowWindow::Dismiss
  IL_00B2: ldloc.0
  IL_00B3: ldftn 0x06000C58  // <>c__DisplayClass4_0::<.ctor>b__5
  IL_00B9: newobj 0x0A000157  // ::.ctor
  IL_00BE: callvirt 0x0A000245  // Avalonia.Controls.Button::add_Click
  IL_00C3: ldarg.0
  IL_00C4: ldfld 0x04000FBE  // RuinaModStudio.Views.WorkflowWindow::Go
  IL_00C9: ldloc.0
  IL_00CA: ldftn 0x06000C59  // <>c__DisplayClass4_0::<.ctor>b__6
  IL_00D0: newobj 0x0A000157  // ::.ctor
  IL_00D5: callvirt 0x0A000245  // Avalonia.Controls.Button::add_Click
  IL_00DA: ldarg.0
  IL_00DB: ldfld 0x04000FB2  // RuinaModStudio.Views.WorkflowWindow::Topics
  IL_00E0: ldloc.0
  IL_00E1: ldftn 0x06000C5A  // <>c__DisplayClass4_0::<.ctor>b__7
  IL_00E7: newobj 0x0A000334  // ::.ctor
  IL_00EC: callvirt 0x0A000335  // Avalonia.Input.InputElement::add_DoubleTapped
  IL_00F1: ldarg.0
  IL_00F2: ldfld 0x04000FAF  // RuinaModStudio.Views.WorkflowWindow::Query
  IL_00F7: ldarg.0
  IL_00F8: ldftn 0x06000C48  // RuinaModStudio.Views.WorkflowWindow::OnEnter
  IL_00FE: newobj 0x0A0001A8  // ::.ctor
  IL_0103: callvirt 0x0A000336  // Avalonia.Input.InputElement::add_KeyDown
  IL_0108: ldarg.0
  IL_0109: ldfld 0x04000FB2  // RuinaModStudio.Views.WorkflowWindow::Topics
  IL_010E: ldarg.0
  IL_010F: ldftn 0x06000C48  // RuinaModStudio.Views.WorkflowWindow::OnEnter
  IL_0115: newobj 0x0A0001A8  // ::.ctor
  IL_011A: callvirt 0x0A000336  // Avalonia.Input.InputElement::add_KeyDown
  IL_011F: ldarg.0
  IL_0120: ldloc.0
  IL_0121: ldftn 0x06000C5B  // <>c__DisplayClass4_0::<.ctor>b__8
  IL_0127: newobj 0x0A00006C  // System.EventHandler::.ctor
  IL_012C: call 0x0A00006D  // Avalonia.Controls.TopLevel::add_Opened
  IL_0131: ldarg.0
  IL_0132: call 0x06000C4A  // RuinaModStudio.Views.WorkflowWindow::Filter
  IL_0137: ret
.end

.method 0x06000C48 RuinaModStudio.Views.WorkflowWindow::OnEnter
.header 0x2 8 0x0
  IL_0000: ldarg.2
  IL_0001: callvirt 0x0A0001D1  // Avalonia.Input.KeyEventArgs::get_Key
  IL_0006: ldc.i4.6
  IL_0007: beq.s IL_000A
  IL_0009: ret
  IL_000A: ldarg.2
  IL_000B: ldc.i4.1
  IL_000C: callvirt 0x0A0001D2  // Avalonia.Interactivity.RoutedEventArgs::set_Handled
  IL_0011: ldarg.0
  IL_0012: call 0x06000C49  // RuinaModStudio.Views.WorkflowWindow::Navigate
  IL_0017: ret
.end

.method 0x06000C49 RuinaModStudio.Views.WorkflowWindow::Navigate
.header 0x3013 2 0x110003b9
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04000FB2  // RuinaModStudio.Views.WorkflowWindow::Topics
  IL_0006: callvirt 0x0A000190  // Avalonia.Controls.Primitives.SelectingItemsControl::get_SelectedItem
  IL_000B: isinst 0x02000450  // RuinaModStudio.Services.WorkflowTopic
  IL_0010: stloc.0
  IL_0011: ldloc.0
  IL_0012: brfalse.s IL_001B
  IL_0014: ldarg.0
  IL_0015: ldloc.0
  IL_0016: call 0x0A000160  // Avalonia.Controls.Window::Close
  IL_001B: ret
.end

.method 0x06000C4A RuinaModStudio.Views.WorkflowWindow::Filter
.header 0x3013 4 0x110003ba
  IL_0000: newobj 0x06000C5C  // <>c__DisplayClass7_0::.ctor
  IL_0005: stloc.0
  IL_0006: ldloc.0
  IL_0007: ldarg.0
  IL_0008: stfld 0x04000FC4  // <>c__DisplayClass7_0::<>4__this
  IL_000D: ldloc.0
  IL_000E: ldarg.0
  IL_000F: ldfld 0x04000FAF  // RuinaModStudio.Views.WorkflowWindow::Query
  IL_0014: callvirt 0x0A000107  // Avalonia.Controls.TextBox::get_Text
  IL_0019: dup
  IL_001A: brtrue.s IL_0022
  IL_001C: pop
  IL_001D: ldstr 0x700012C1  // ""
  IL_0022: ldnull
  IL_0023: ldc.i4.1
  IL_0024: callvirt 0x0A00062D  // System.String::Split
  IL_0029: stfld 0x04000FC5  // <>c__DisplayClass7_0::terms
  IL_002E: ldarg.0
  IL_002F: ldfld 0x04000FAB  // RuinaModStudio.Views.WorkflowWindow::_available
  IL_0034: ldloc.0
  IL_0035: ldftn 0x06000C5D  // <>c__DisplayClass7_0::<Filter>b__0
  IL_003B: newobj 0x0A000896  // ::.ctor
  IL_0040: call 0x2B0004DE  // System.Linq.Enumerable::Where
  IL_0045: ldloc.0
  IL_0046: ldftn 0x06000C5E  // <>c__DisplayClass7_0::<Filter>b__1
  IL_004C: newobj 0x0A000897  // ::.ctor
  IL_0051: call 0x2B0004E0  // System.Linq.Enumerable::OrderByDescending
  IL_0056: ldloc.0
  IL_0057: ldftn 0x06000C5F  // <>c__DisplayClass7_0::<Filter>b__2
  IL_005D: newobj 0x0A000896  // ::.ctor
  IL_0062: call 0x2B0004E1  // System.Linq.Enumerable::ThenByDescending
  IL_0067: call 0x2B0004DF  // System.Linq.Enumerable::ToArray
  IL_006C: stloc.1
  IL_006D: ldarg.0
  IL_006E: ldfld 0x04000FAE  // RuinaModStudio.Views.WorkflowWindow::Count
  IL_0073: ldloca.s 2
  IL_0075: ldc.i4.s 18
  IL_0077: ldc.i4.2
  IL_0078: call 0x0A0000C7  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::.ctor
  IL_007D: ldloca.s 2
  IL_007F: ldstr 0x70010C0B  // "找到 "
  IL_0084: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_0089: ldloca.s 2
  IL_008B: ldloc.1
  IL_008C: ldlen
  IL_008D: conv.i4
  IL_008E: call 0x2B000006  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_0093: ldloca.s 2
  IL_0095: ldstr 0x70019E08  // " 项   /   已开启 "
  IL_009A: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_009F: ldloca.s 2
  IL_00A1: ldarg.0
  IL_00A2: ldfld 0x04000FAB  // RuinaModStudio.Views.WorkflowWindow::_available
  IL_00A7: ldlen
  IL_00A8: conv.i4
  IL_00A9: call 0x2B000006  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_00AE: ldloca.s 2
  IL_00B0: ldstr 0x7000241C  // " 项"
  IL_00B5: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_00BA: ldloca.s 2
  IL_00BC: call 0x0A0000CE  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::ToStringAndClear
  IL_00C1: callvirt 0x0A00010C  // Avalonia.Controls.TextBlock::set_Text
  IL_00C6: ldarg.0
  IL_00C7: ldfld 0x04000FB2  // RuinaModStudio.Views.WorkflowWindow::Topics
  IL_00CC: ldloc.1
  IL_00CD: callvirt 0x0A000186  // Avalonia.Controls.ItemsControl::set_ItemsSource
  IL_00D2: ldarg.0
  IL_00D3: ldfld 0x04000FB2  // RuinaModStudio.Views.WorkflowWindow::Topics
  IL_00D8: ldloc.1
  IL_00D9: call 0x2B0004E2  // System.Linq.Enumerable::FirstOrDefault
  IL_00DE: callvirt 0x0A00025C  // Avalonia.Controls.Primitives.SelectingItemsControl::set_SelectedItem
  IL_00E3: ldarg.0
  IL_00E4: ldfld 0x04000FB2  // RuinaModStudio.Views.WorkflowWindow::Topics
  IL_00E9: callvirt 0x0A000191  // Avalonia.Controls.Primitives.SelectingItemsControl::get_SelectedIndex
  IL_00EE: ldc.i4.0
  IL_00EF: blt.s IL_0107
  IL_00F1: ldarg.0
  IL_00F2: ldfld 0x04000FB2  // RuinaModStudio.Views.WorkflowWindow::Topics
  IL_00F7: ldarg.0
  IL_00F8: ldfld 0x04000FB2  // RuinaModStudio.Views.WorkflowWindow::Topics
  IL_00FD: callvirt 0x0A000191  // Avalonia.Controls.Primitives.SelectingItemsControl::get_SelectedIndex
  IL_0102: callvirt 0x0A000332  // Avalonia.Controls.ItemsControl::ScrollIntoView
  IL_0107: ldarg.0
  IL_0108: call 0x06000C4B  // RuinaModStudio.Views.WorkflowWindow::Display
  IL_010D: ret
.end

.method 0x06000C4B RuinaModStudio.Views.WorkflowWindow::Display
.header 0x3013 4 0x110003bb
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04000FB2  // RuinaModStudio.Views.WorkflowWindow::Topics
  IL_0006: callvirt 0x0A000190  // Avalonia.Controls.Primitives.SelectingItemsControl::get_SelectedItem
  IL_000B: isinst 0x02000450  // RuinaModStudio.Services.WorkflowTopic
  IL_0010: stloc.0
  IL_0011: ldarg.0
  IL_0012: ldfld 0x04000FBE  // RuinaModStudio.Views.WorkflowWindow::Go
  IL_0017: ldarg.0
  IL_0018: ldfld 0x04000FB4  // RuinaModStudio.Views.WorkflowWindow::Detail
  IL_001D: ldloc.0
  IL_001E: ldnull
  IL_001F: call 0x06001AE4  // RuinaModStudio.Services.WorkflowTopic::op_Inequality
  IL_0024: dup
  IL_0025: stloc.2
  IL_0026: callvirt 0x0A00010D  // Avalonia.Visual::set_IsVisible
  IL_002B: ldloc.2
  IL_002C: callvirt 0x0A00015B  // Avalonia.Input.InputElement::set_IsEnabled
  IL_0031: ldarg.0
  IL_0032: ldfld 0x04000FB3  // RuinaModStudio.Views.WorkflowWindow::Empty
  IL_0037: ldloc.0
  IL_0038: ldnull
  IL_0039: call 0x06001AE5  // RuinaModStudio.Services.WorkflowTopic::op_Equality
  IL_003E: callvirt 0x0A00010D  // Avalonia.Visual::set_IsVisible
  IL_0043: ldarg.0
  IL_0044: ldfld 0x04000FBA  // RuinaModStudio.Views.WorkflowWindow::Evidence
  IL_0049: ldc.i4.0
  IL_004A: callvirt 0x0A00063B  // Avalonia.Controls.Expander::set_IsExpanded
  IL_004F: ldarg.0
  IL_0050: ldfld 0x04000FB4  // RuinaModStudio.Views.WorkflowWindow::Detail
  IL_0055: ldloca.s 3
  IL_0057: initobj 0x010000C8  // Avalonia.Vector
  IL_005D: ldloc.3
  IL_005E: callvirt 0x0A000193  // Avalonia.Controls.ScrollViewer::set_Offset
  IL_0063: ldloc.0
  IL_0064: ldnull
  IL_0065: call 0x06001AE5  // RuinaModStudio.Services.WorkflowTopic::op_Equality
  IL_006A: brfalse.s IL_006D
  IL_006C: ret
  IL_006D: ldloc.0
  IL_006E: ldarg.0
  IL_006F: ldfld 0x04000FAC  // RuinaModStudio.Views.WorkflowWindow::_pages
  IL_0074: ldloc.0
  IL_0075: callvirt 0x06001ACD  // RuinaModStudio.Services.WorkflowTopic::get_Page
  IL_007A: callvirt 0x0A000899  // ::get_Item
  IL_007F: callvirt 0x06001AE1  // RuinaModStudio.Services.WorkflowTopic::Route
  IL_0084: stloc.1
  IL_0085: ldarg.0
  IL_0086: ldfld 0x04000FB5  // RuinaModStudio.Views.WorkflowWindow::Location
  IL_008B: ldloc.0
  IL_008C: callvirt 0x06001AD5  // RuinaModStudio.Services.WorkflowTopic::get_Member
  IL_0091: brfalse.s IL_009A
  IL_0093: ldstr 0x70019E24  // "官方功能对照"
  IL_0098: br.s IL_009F
  IL_009A: ldstr 0x70019E32  // "本工具扩展"
  IL_009F: ldstr 0x70019E3E  // "    /    "
  IL_00A4: ldloc.1
  IL_00A5: call 0x0A00016E  // System.String::Concat
  IL_00AA: callvirt 0x0A00010C  // Avalonia.Controls.TextBlock::set_Text
  IL_00AF: ldarg.0
  IL_00B0: ldfld 0x04000FB6  // RuinaModStudio.Views.WorkflowWindow::Heading
  IL_00B5: ldloc.0
  IL_00B6: callvirt 0x06001ACB  // RuinaModStudio.Services.WorkflowTopic::get_Title
  IL_00BB: callvirt 0x0A00010C  // Avalonia.Controls.TextBlock::set_Text
  IL_00C0: ldarg.0
  IL_00C1: ldfld 0x04000FB7  // RuinaModStudio.Views.WorkflowWindow::Steps
  IL_00C6: ldloc.0
  IL_00C7: callvirt 0x06001ACF  // RuinaModStudio.Services.WorkflowTopic::get_Steps
  IL_00CC: callvirt 0x0A00010C  // Avalonia.Controls.TextBlock::set_Text
  IL_00D1: ldarg.0
  IL_00D2: ldfld 0x04000FB8  // RuinaModStudio.Views.WorkflowWindow::Output
  IL_00D7: ldloc.0
  IL_00D8: callvirt 0x06001AD1  // RuinaModStudio.Services.WorkflowTopic::get_Output
  IL_00DD: callvirt 0x0A00010C  // Avalonia.Controls.TextBlock::set_Text
  IL_00E2: ldarg.0
  IL_00E3: ldfld 0x04000FB9  // RuinaModStudio.Views.WorkflowWindow::Limit
  IL_00E8: ldloc.0
  IL_00E9: callvirt 0x06001AD3  // RuinaModStudio.Services.WorkflowTopic::get_Limit
  IL_00EE: callvirt 0x0A00010C  // Avalonia.Controls.TextBlock::set_Text
  IL_00F3: ldarg.0
  IL_00F4: ldfld 0x04000FBA  // RuinaModStudio.Views.WorkflowWindow::Evidence
  IL_00F9: ldloc.0
  IL_00FA: callvirt 0x06001AD5  // RuinaModStudio.Services.WorkflowTopic::get_Member
  IL_00FF: ldnull
  IL_0100: cgt.un
  IL_0102: callvirt 0x0A00010D  // Avalonia.Visual::set_IsVisible
  IL_0107: ldarg.0
  IL_0108: ldfld 0x04000FBB  // RuinaModStudio.Views.WorkflowWindow::Member
  IL_010D: ldloc.0
  IL_010E: callvirt 0x06001AD5  // RuinaModStudio.Services.WorkflowTopic::get_Member
  IL_0113: callvirt 0x0A00010C  // Avalonia.Controls.TextBlock::set_Text
  IL_0118: ldarg.0
  IL_0119: ldfld 0x04000FBC  // RuinaModStudio.Views.WorkflowWindow::Sample
  IL_011E: ldloc.0
  IL_011F: callvirt 0x06001AD7  // RuinaModStudio.Services.WorkflowTopic::get_Sample
  IL_0124: dup
  IL_0125: brtrue.s IL_012B
  IL_0127: pop
  IL_0128: ldnull
  IL_0129: br.s IL_013A
  IL_012B: ldstr 0x70019E52  // "#"
  IL_0130: ldstr 0x7000211F  // "\n"
  IL_0135: call 0x0A0001FF  // System.String::Replace
  IL_013A: dup
  IL_013B: brtrue.s IL_0143
  IL_013D: pop
  IL_013E: ldstr 0x70019E56  // "暂无直接对应的样例字段。"
  IL_0143: callvirt 0x0A00010C  // Avalonia.Controls.TextBlock::set_Text
  IL_0148: ret
.end

.method 0x06000C4C RuinaModStudio.Views.WorkflowWindow::InitializeComponent
.header 0x3013 3 0x11000018
  IL_0000: ldarg.1
  IL_0001: brfalse.s IL_0009
  IL_0003: ldarg.0
  IL_0004: call 0x06000C4E  // RuinaModStudio.Views.WorkflowWindow::!XamlIlPopulateTrampoline
  IL_0009: ldarg.0
  IL_000A: call 0x0A000112  // Avalonia.Controls.NameScopeExtensions::FindNameScope
  IL_000F: stloc.0
  IL_0010: ldarg.0
  IL_0011: ldloc.0
  IL_0012: brtrue.s IL_0017
  IL_0014: ldnull
  IL_0015: br.s IL_0022
  IL_0017: ldloc.0
  IL_0018: ldstr 0x70019E70  // "Count"
  IL_001D: call 0x2B000015  // Avalonia.Controls.NameScopeExtensions::Find
  IL_0022: stfld 0x04000FAE  // RuinaModStudio.Views.WorkflowWindow::Count
  IL_0027: ldarg.0
  IL_0028: ldloc.0
  IL_0029: brtrue.s IL_002E
  IL_002B: ldnull
  IL_002C: br.s IL_0039
  IL_002E: ldloc.0
  IL_002F: ldstr 0x70019E7C  // "Query"
  IL_0034: call 0x2B000012  // Avalonia.Controls.NameScopeExtensions::Find
  IL_0039: stfld 0x04000FAF  // RuinaModStudio.Views.WorkflowWindow::Query
  IL_003E: ldarg.0
  IL_003F: ldloc.0
  IL_0040: brtrue.s IL_0045
  IL_0042: ldnull
  IL_0043: br.s IL_0050
  IL_0045: ldloc.0
  IL_0046: ldstr 0x70019002  // "Scope"
  IL_004B: call 0x2B000021  // Avalonia.Controls.NameScopeExtensions::Find
  IL_0050: stfld 0x04000FB0  // RuinaModStudio.Views.WorkflowWindow::Scope
  IL_0055: ldarg.0
  IL_0056: ldloc.0
  IL_0057: brtrue.s IL_005C
  IL_0059: ldnull
  IL_005A: br.s IL_0067
  IL_005C: ldloc.0
  IL_005D: ldstr 0x70019E88  // "Reset"
  IL_0062: call 0x2B000016  // Avalonia.Controls.NameScopeExtensions::Find
  IL_0067: stfld 0x04000FB1  // RuinaModStudio.Views.WorkflowWindow::Reset
  IL_006C: ldarg.0
  IL_006D: ldloc.0
  IL_006E: brtrue.s IL_0073
  IL_0070: ldnull
  IL_0071: br.s IL_007E
  IL_0073: ldloc.0
  IL_0074: ldstr 0x70019E94  // "Topics"
  IL_0079: call 0x2B000022  // Avalonia.Controls.NameScopeExtensions::Find
  IL_007E: stfld 0x04000FB2  // RuinaModStudio.Views.WorkflowWindow::Topics
  IL_0083: ldarg.0
  IL_0084: ldloc.0
  IL_0085: brtrue.s IL_008A
  IL_0087: ldnull
  IL_0088: br.s IL_0095
  IL_008A: ldloc.0
  IL_008B: ldstr 0x70019EA2  // "Empty"
  IL_0090: call 0x2B000015  // Avalonia.Controls.NameScopeExtensions::Find
  IL_0095: stfld 0x04000FB3  // RuinaModStudio.Views.WorkflowWindow::Empty
  IL_009A: ldarg.0
  IL_009B: ldloc.0
  IL_009C: brtrue.s IL_00A1
  IL_009E: ldnull
  IL_009F: br.s IL_00AC
  IL_00A1: ldloc.0
  IL_00A2: ldstr 0x70001B33  // "Detail"
  IL_00A7: call 0x2B000024  // Avalonia.Controls.NameScopeExtensions::Find
  IL_00AC: stfld 0x04000FB4  // RuinaModStudio.Views.WorkflowWindow::Detail
  IL_00B1: ldarg.0
  IL_00B2: ldloc.0
  IL_00B3: brtrue.s IL_00B8
  IL_00B5: ldnull
  IL_00B6: br.s IL_00C3
  IL_00B8: ldloc.0
  IL_00B9: ldstr 0x70019EAE  // "Location"
  IL_00BE: call 0x2B000015  // Avalonia.Controls.NameScopeExtensions::Find
  IL_00C3: stfld 0x04000FB5  // RuinaModStudio.Views.WorkflowWindow::Location
  IL_00C8: ldarg.0
  IL_00C9: ldloc.0
  IL_00CA: brtrue.s IL_00CF
  IL_00CC: ldnull
  IL_00CD: br.s IL_00DA
  IL_00CF: ldloc.0
  IL_00D0: ldstr 0x70019EC0  // "Heading"
  IL_00D5: call 0x2B000015  // Avalonia.Controls.NameScopeExtensions::Find
  IL_00DA: stfld 0x04000FB6  // RuinaModStudio.Views.WorkflowWindow::Heading
  IL_00DF: ldarg.0
  IL_00E0: ldloc.0
  IL_00E1: brtrue.s IL_00E6
  IL_00E3: ldnull
  IL_00E4: br.s IL_00F1
  IL_00E6: ldloc.0
  IL_00E7: ldstr 0x70019ED0  // "Steps"
  IL_00EC: call 0x2B000014  // Avalonia.Controls.NameScopeExtensions::Find
  IL_00F1: stfld 0x04000FB7  // RuinaModStudio.Views.WorkflowWindow::Steps
  IL_00F6: ldarg.0
  IL_00F7: ldloc.0
  IL_00F8: brtrue.s IL_00FD
  IL_00FA: ldnull
  IL_00FB: br.s IL_0108
  IL_00FD: ldloc.0
  IL_00FE: ldstr 0x70019EDC  // "Output"
  IL_0103: call 0x2B000014  // Avalonia.Controls.NameScopeExtensions::Find
  IL_0108: stfld 0x04000FB8  // RuinaModStudio.Views.WorkflowWindow::Output
  IL_010D: ldarg.0
  IL_010E: ldloc.0
  IL_010F: brtrue.s IL_0114
  IL_0111: ldnull
  IL_0112: br.s IL_011F
  IL_0114: ldloc.0
  IL_0115: ldstr 0x70019EEA  // "Limit"
  IL_011A: call 0x2B000015  // Avalonia.Controls.NameScopeExtensions::Find
  IL_011F: stfld 0x04000FB9  // RuinaModStudio.Views.WorkflowWindow::Limit
  IL_0124: ldarg.0
  IL_0125: ldloc.0
  IL_0126: brtrue.s IL_012B
  IL_0128: ldnull
  IL_0129: br.s IL_0136
  IL_012B: ldloc.0
  IL_012C: ldstr 0x70019EF6  // "Evidence"
  IL_0131: call 0x2B0004E3  // Avalonia.Controls.NameScopeExtensions::Find
  IL_0136: stfld 0x04000FBA  // RuinaModStudio.Views.WorkflowWindow::Evidence
  IL_013B: ldarg.0
  IL_013C: ldloc.0
  IL_013D: brtrue.s IL_0142
  IL_013F: ldnull
  IL_0140: br.s IL_014D
  IL_0142: ldloc.0
  IL_0143: ldstr 0x70019F08  // "Member"
  IL_0148: call 0x2B000014  // Avalonia.Controls.NameScopeExtensions::Find
  IL_014D: stfld 0x04000FBB  // RuinaModStudio.Views.WorkflowWindow::Member
  IL_0152: ldarg.0
  IL_0153: ldloc.0
  IL_0154: brtrue.s IL_0159
  IL_0156: ldnull
  IL_0157: br.s IL_0164
  IL_0159: ldloc.0
  IL_015A: ldstr 0x70019F16  // "Sample"
  IL_015F: call 0x2B000014  // Avalonia.Controls.NameScopeExtensions::Find
  IL_0164: stfld 0x04000FBC  // RuinaModStudio.Views.WorkflowWindow::Sample
  IL_0169: ldarg.0
  IL_016A: ldloc.0
  IL_016B: brtrue.s IL_0170
  IL_016D: ldnull
  IL_016E: br.s IL_017B
  IL_0170: ldloc.0
  IL_0171: ldstr 0x70019F24  // "Dismiss"
  IL_0176: call 0x2B000016  // Avalonia.Controls.NameScopeExtensions::Find
  IL_017B: stfld 0x04000FBD  // RuinaModStudio.Views.WorkflowWindow::Dismiss
  IL_0180: ldarg.0
  IL_0181: ldloc.0
  IL_0182: brtrue.s IL_0187
  IL_0184: ldnull
  IL_0185: br.s IL_0192
  IL_0187: ldloc.0
  IL_0188: ldstr 0x70019F34  // "Go"
  IL_018D: call 0x2B000016  // Avalonia.Controls.NameScopeExtensions::Find
  IL_0192: stfld 0x04000FBE  // RuinaModStudio.Views.WorkflowWindow::Go
  IL_0197: ret
.end

.method 0x06000C4D RuinaModStudio.Views.WorkflowWindow::!XamlIlPopulate
.header 0x3013 18 0x110003bc
  IL_0000: ldarg.0
  IL_0001: ldc.i4.1
  IL_0002: newarr 0x01000001  // System.Object
  IL_0007: dup
  IL_0008: ldc.i4.0
  IL_0009: ldsfld 0x040017A7  // NamespaceInfo:/Views/WorkflowWindow.axaml::Singleton
  IL_000E: castclass 0x01000001  // System.Object
  IL_0013: stelem.ref
  IL_0014: ldstr 0x70019F3A  // "avares://RuinaModStudio/Views/WorkflowWindow.axaml"
  IL_0019: newobj 0x0A00089A  // ::.ctor
  IL_001E: stloc.0
  IL_001F: ldloc.0
  IL_0020: ldarg.1
  IL_0021: stfld 0x0A00089B  // ::RootObject
  IL_0026: ldloc.0
  IL_0027: ldarg.1
  IL_0028: stfld 0x0A00089C  // ::IntermediateRoot
  IL_002D: ldarg.1
  IL_002E: dup
  IL_002F: dup
  IL_0030: dup
  IL_0031: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_0036: stloc.1
  IL_0037: ldloc.0
  IL_0038: ldloc.1
  IL_0039: callvirt 0x0A00089D  // ::PushParent
  IL_003E: ldloc.1
  IL_003F: dup
  IL_0040: ldstr 0x7000C44A  // "制作流程对照"
  IL_0045: callvirt 0x0A00011C  // Avalonia.Controls.Window::set_Title
  IL_004A: dup
  IL_004B: ldc.r8 0x1.cc00000000000p+9
  IL_0054: callvirt 0x0A00011D  // Avalonia.Layout.Layoutable::set_Width
  IL_0059: dup
  IL_005A: ldc.r8 0x1.3600000000000p+9
  IL_0063: callvirt 0x0A00011E  // Avalonia.Layout.Layoutable::set_Height
  IL_0068: dup
  IL_0069: ldc.r8 0x1.5400000000000p+9
  IL_0072: callvirt 0x0A00011F  // Avalonia.Layout.Layoutable::set_MinWidth
  IL_0077: dup
  IL_0078: ldc.r8 0x1.c200000000000p+8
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
  IL_009F: stfld 0x0A00089E  // ::ProvideTargetProperty
  IL_00A4: callvirt 0x0A00008B  // Avalonia.Markup.Xaml.MarkupExtensions.DynamicResourceExtension::ProvideValue
  IL_00A9: ldloc.0
  IL_00AA: ldnull
  IL_00AB: stfld 0x0A00089E  // ::ProvideTargetProperty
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
  IL_00D6: callvirt 0x0A00089D  // ::PushParent
  IL_00DB: ldloc.3
  IL_00DC: dup
  IL_00DD: newobj 0x0A000127  // Avalonia.Controls.RowDefinitions::.ctor
  IL_00E2: dup
  IL_00E3: ldc.i4.4
  IL_00E4: callvirt 0x0A000128  // ::set_Capacity
  IL_00E9: dup
  IL_00EA: ldc.r8 0x0.0p+0
  IL_00F3: ldc.i4.0
  IL_00F4: newobj 0x0A000129  // Avalonia.Controls.GridLength::.ctor
  IL_00F9: newobj 0x0A00012A  // Avalonia.Controls.RowDefinition::.ctor
  IL_00FE: callvirt 0x0A00012B  // ::Add
  IL_0103: dup
  IL_0104: ldc.r8 0x0.0p+0
  IL_010D: ldc.i4.0
  IL_010E: newobj 0x0A000129  // Avalonia.Controls.GridLength::.ctor
  IL_0113: newobj 0x0A00012A  // Avalonia.Controls.RowDefinition::.ctor
  IL_0118: callvirt 0x0A00012B  // ::Add
  IL_011D: dup
  IL_011E: ldc.r8 0x1.0000000000000p+0
  IL_0127: ldc.i4.2
  IL_0128: newobj 0x0A000129  // Avalonia.Controls.GridLength::.ctor
  IL_012D: newobj 0x0A00012A  // Avalonia.Controls.RowDefinition::.ctor
  IL_0132: callvirt 0x0A00012B  // ::Add
  IL_0137: dup
  IL_0138: ldc.r8 0x0.0p+0
  IL_0141: ldc.i4.0
  IL_0142: newobj 0x0A000129  // Avalonia.Controls.GridLength::.ctor
  IL_0147: newobj 0x0A00012A  // Avalonia.Controls.RowDefinition::.ctor
  IL_014C: callvirt 0x0A00012B  // ::Add
  IL_0151: callvirt 0x0A00012C  // Avalonia.Controls.Grid::set_RowDefinitions
  IL_0156: dup
  IL_0157: ldc.r8 0x1.6000000000000p+4
  IL_0160: ldc.r8 0x1.2000000000000p+4
  IL_0169: ldc.r8 0x1.6000000000000p+4
  IL_0172: ldc.r8 0x1.2000000000000p+4
  IL_017B: newobj 0x0A000090  // Avalonia.Thickness::.ctor
  IL_0180: callvirt 0x0A000126  // Avalonia.Layout.Layoutable::set_Margin
  IL_0185: dup
  IL_0186: ldc.r8 0x1.c000000000000p+3
  IL_018F: callvirt 0x0A00012D  // Avalonia.Controls.Grid::set_RowSpacing
  IL_0194: dup
  IL_0195: dup
  IL_0196: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_019B: newobj 0x0A000124  // Avalonia.Controls.Grid::.ctor
  IL_01A0: dup
  IL_01A1: stloc.s 4
  IL_01A3: dup
  IL_01A4: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_01A9: callvirt 0x0A000130  // ::Add
  IL_01AE: pop
  IL_01AF: ldloc.s 4
  IL_01B1: dup
  IL_01B2: dup
  IL_01B3: newobj 0x0A000140  // Avalonia.Controls.ColumnDefinitions::.ctor
  IL_01B8: dup
  IL_01B9: ldc.i4.2
  IL_01BA: callvirt 0x0A000141  // ::set_Capacity
  IL_01BF: dup
  IL_01C0: ldc.r8 0x1.0000000000000p+0
  IL_01C9: ldc.i4.2
  IL_01CA: newobj 0x0A000129  // Avalonia.Controls.GridLength::.ctor
  IL_01CF: newobj 0x0A000142  // Avalonia.Controls.ColumnDefinition::.ctor
  IL_01D4: callvirt 0x0A000143  // ::Add
  IL_01D9: dup
  IL_01DA: ldc.r8 0x0.0p+0
  IL_01E3: ldc.i4.0
  IL_01E4: newobj 0x0A000129  // Avalonia.Controls.GridLength::.ctor
  IL_01E9: newobj 0x0A000142  // Avalonia.Controls.ColumnDefinition::.ctor
  IL_01EE: callvirt 0x0A000143  // ::Add
  IL_01F3: callvirt 0x0A000144  // Avalonia.Controls.Grid::set_ColumnDefinitions
  IL_01F8: dup
  IL_01F9: dup
  IL_01FA: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_01FF: newobj 0x0A000132  // Avalonia.Controls.TextBlock::.ctor
  IL_0204: dup
  IL_0205: stloc.s 5
  IL_0207: dup
  IL_0208: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_020D: callvirt 0x0A000130  // ::Add
  IL_0212: pop
  IL_0213: ldloc.s 5
  IL_0215: dup
  IL_0216: dup
  IL_0217: ldstr 0x7000C44A  // "制作流程对照"
  IL_021C: callvirt 0x0A00010C  // Avalonia.Controls.TextBlock::set_Text
  IL_0221: dup
  IL_0222: ldc.r8 0x1.6000000000000p+4
  IL_022B: callvirt 0x0A000133  // Avalonia.Controls.TextBlock::set_FontSize
  IL_0230: ldc.i4 600
  IL_0235: callvirt 0x0A000134  // Avalonia.Controls.TextBlock::set_FontWeight
  IL_023A: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_023F: dup
  IL_0240: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_0245: newobj 0x0A000132  // Avalonia.Controls.TextBlock::.ctor
  IL_024A: dup
  IL_024B: stloc.s 6
  IL_024D: dup
  IL_024E: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_0253: callvirt 0x0A000130  // ::Add
  IL_0258: pop
  IL_0259: ldloc.s 6
  IL_025B: dup
  IL_025C: dup
  IL_025D: dup
  IL_025E: ldstr 0x70019E70  // "Count"
  IL_0263: callvirt 0x0A00013C  // Avalonia.StyledElement::set_Name
  IL_0268: stloc.s 7
  IL_026A: ldloc.0
  IL_026B: ldfld 0x0A00089F  // ::AvaloniaNameScope
  IL_0270: ldstr 0x70019E70  // "Count"
  IL_0275: ldloc.s 7
  IL_0277: callvirt 0x0A00013E  // Avalonia.Controls.INameScope::Register
  IL_027C: dup
  IL_027D: ldc.i4.1
  IL_027E: call 0x0A000146  // Avalonia.Controls.Grid::SetColumn
  IL_0283: dup
  IL_0284: callvirt 0x0A000137  // Avalonia.StyledElement::get_Classes
  IL_0289: ldstr 0x700006A6  // "muted"
  IL_028E: callvirt 0x0A000138  // Avalonia.Controls.Classes::Add
  IL_0293: ldc.i4.2
  IL_0294: callvirt 0x0A0001C0  // Avalonia.Layout.Layoutable::set_VerticalAlignment
  IL_0299: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_029E: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_02A3: dup
  IL_02A4: dup
  IL_02A5: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_02AA: newobj 0x0A000124  // Avalonia.Controls.Grid::.ctor
  IL_02AF: dup
  IL_02B0: stloc.s 8
  IL_02B2: dup
  IL_02B3: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_02B8: callvirt 0x0A000130  // ::Add
  IL_02BD: pop
  IL_02BE: ldloc.s 8
  IL_02C0: dup
  IL_02C1: dup
  IL_02C2: ldc.i4.1
  IL_02C3: call 0x0A00013A  // Avalonia.Controls.Grid::SetRow
  IL_02C8: dup
  IL_02C9: newobj 0x0A000140  // Avalonia.Controls.ColumnDefinitions::.ctor
  IL_02CE: dup
  IL_02CF: ldc.i4.3
  IL_02D0: callvirt 0x0A000141  // ::set_Capacity
  IL_02D5: dup
  IL_02D6: ldc.r8 0x1.0000000000000p+0
  IL_02DF: ldc.i4.2
  IL_02E0: newobj 0x0A000129  // Avalonia.Controls.GridLength::.ctor
  IL_02E5: newobj 0x0A000142  // Avalonia.Controls.ColumnDefinition::.ctor
  IL_02EA: callvirt 0x0A000143  // ::Add
  IL_02EF: dup
  IL_02F0: ldc.r8 0x0.0p+0
  IL_02F9: ldc.i4.0
  IL_02FA: newobj 0x0A000129  // Avalonia.Controls.GridLength::.ctor
  IL_02FF: newobj 0x0A000142  // Avalonia.Controls.ColumnDefinition::.ctor
  IL_0304: callvirt 0x0A000143  // ::Add
  IL_0309: dup
  IL_030A: ldc.r8 0x0.0p+0
  IL_0313: ldc.i4.0
  IL_0314: newobj 0x0A000129  // Avalonia.Controls.GridLength::.ctor
  IL_0319: newobj 0x0A000142  // Avalonia.Controls.ColumnDefinition::.ctor
  IL_031E: callvirt 0x0A000143  // ::Add
  IL_0323: callvirt 0x0A000144  // Avalonia.Controls.Grid::set_ColumnDefinitions
  IL_0328: dup
  IL_0329: ldc.r8 0x1.4000000000000p+3
  IL_0332: callvirt 0x0A000145  // Avalonia.Controls.Grid::set_ColumnSpacing
  IL_0337: dup
  IL_0338: dup
  IL_0339: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_033E: newobj 0x0A00013B  // Avalonia.Controls.TextBox::.ctor
  IL_0343: dup
  IL_0344: stloc.s 9
  IL_0346: dup
  IL_0347: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_034C: callvirt 0x0A000130  // ::Add
  IL_0351: pop
  IL_0352: ldloc.s 9
  IL_0354: dup
  IL_0355: dup
  IL_0356: dup
  IL_0357: ldstr 0x70019E7C  // "Query"
  IL_035C: callvirt 0x0A00013C  // Avalonia.StyledElement::set_Name
  IL_0361: stloc.s 7
  IL_0363: ldloc.0
  IL_0364: ldfld 0x0A00089F  // ::AvaloniaNameScope
  IL_0369: ldstr 0x70019E7C  // "Query"
  IL_036E: ldloc.s 7
  IL_0370: callvirt 0x0A00013E  // Avalonia.Controls.INameScope::Register
  IL_0375: dup
  IL_0376: ldstr 0x70019FA0  // "搜索任务、参数或文件名，如「波次 司书」"
  IL_037B: callvirt 0x0A00013F  // Avalonia.Controls.TextBox::set_PlaceholderText
  IL_0380: ldstr 0x70019FCA  // "搜索制作流程"
  IL_0385: call 0x0A0008A0  // Avalonia.Automation.AutomationProperties::SetName
  IL_038A: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_038F: dup
  IL_0390: dup
  IL_0391: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_0396: newobj 0x0A0001C1  // Avalonia.Controls.ComboBox::.ctor
  IL_039B: dup
  IL_039C: stloc.s 10
  IL_039E: dup
  IL_039F: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_03A4: callvirt 0x0A000130  // ::Add
  IL_03A9: pop
  IL_03AA: ldloc.s 10
  IL_03AC: dup
  IL_03AD: dup
  IL_03AE: dup
  IL_03AF: ldstr 0x70019002  // "Scope"
  IL_03B4: callvirt 0x0A00013C  // Avalonia.StyledElement::set_Name
  IL_03B9: stloc.s 7
  IL_03BB: ldloc.0
  IL_03BC: ldfld 0x0A00089F  // ::AvaloniaNameScope
  IL_03C1: ldstr 0x70019002  // "Scope"
  IL_03C6: ldloc.s 7
  IL_03C8: callvirt 0x0A00013E  // Avalonia.Controls.INameScope::Register
  IL_03CD: dup
  IL_03CE: ldc.i4.1
  IL_03CF: call 0x0A000146  // Avalonia.Controls.Grid::SetColumn
  IL_03D4: dup
  IL_03D5: ldc.r8 0x1.2800000000000p+7
  IL_03DE: callvirt 0x0A00011D  // Avalonia.Layout.Layoutable::set_Width
  IL_03E3: dup
  IL_03E4: ldc.i4.0
  IL_03E5: callvirt 0x0A000187  // Avalonia.Controls.Primitives.SelectingItemsControl::set_SelectedIndex
  IL_03EA: dup
  IL_03EB: ldstr 0x70019FD8  // "对照范围"
  IL_03F0: call 0x0A0008A0  // Avalonia.Automation.AutomationProperties::SetName
  IL_03F5: dup
  IL_03F6: dup
  IL_03F7: callvirt 0x0A0001A2  // Avalonia.Controls.ItemsControl::get_Items
  IL_03FC: newobj 0x0A00022D  // Avalonia.Controls.ComboBoxItem::.ctor
  IL_0401: dup
  IL_0402: stloc.s 11
  IL_0404: dup
  IL_0405: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_040A: callvirt 0x0A0001A4  // Avalonia.Controls.ItemCollection::Add
  IL_040F: pop
  IL_0410: pop
  IL_0411: ldloc.s 11
  IL_0413: dup
  IL_0414: ldstr 0x70019FE2  // "全部流程"
  IL_0419: callvirt 0x0A000125  // Avalonia.Controls.ContentControl::set_Content
  IL_041E: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_0423: dup
  IL_0424: dup
  IL_0425: callvirt 0x0A0001A2  // Avalonia.Controls.ItemsControl::get_Items
  IL_042A: newobj 0x0A00022D  // Avalonia.Controls.ComboBoxItem::.ctor
  IL_042F: dup
  IL_0430: stloc.s 12
  IL_0432: dup
  IL_0433: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_0438: callvirt 0x0A0001A4  // Avalonia.Controls.ItemCollection::Add
  IL_043D: pop
  IL_043E: pop
  IL_043F: ldloc.s 12
  IL_0441: dup
  IL_0442: ldstr 0x70019E24  // "官方功能对照"
  IL_0447: callvirt 0x0A000125  // Avalonia.Controls.ContentControl::set_Content
  IL_044C: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_0451: dup
  IL_0452: callvirt 0x0A0001A2  // Avalonia.Controls.ItemsControl::get_Items
  IL_0457: newobj 0x0A00022D  // Avalonia.Controls.ComboBoxItem::.ctor
  IL_045C: dup
  IL_045D: stloc.s 13
  IL_045F: dup
  IL_0460: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_0465: callvirt 0x0A0001A4  // Avalonia.Controls.ItemCollection::Add
  IL_046A: pop
  IL_046B: pop
  IL_046C: ldloc.s 13
  IL_046E: dup
  IL_046F: ldstr 0x70019E32  // "本工具扩展"
  IL_0474: callvirt 0x0A000125  // Avalonia.Controls.ContentControl::set_Content
  IL_0479: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_047E: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_0483: dup
  IL_0484: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_0489: newobj 0x0A000154  // Avalonia.Controls.Button::.ctor
  IL_048E: dup
  IL_048F: stloc.s 14
  IL_0491: dup
  IL_0492: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_0497: callvirt 0x0A000130  // ::Add
  IL_049C: pop
  IL_049D: ldloc.s 14
  IL_049F: dup
  IL_04A0: dup
  IL_04A1: dup
  IL_04A2: ldstr 0x70019E88  // "Reset"
  IL_04A7: callvirt 0x0A00013C  // Avalonia.StyledElement::set_Name
  IL_04AC: stloc.s 7
  IL_04AE: ldloc.0
  IL_04AF: ldfld 0x0A00089F  // ::AvaloniaNameScope
  IL_04B4: ldstr 0x70019E88  // "Reset"
  IL_04B9: ldloc.s 7
  IL_04BB: callvirt 0x0A00013E  // Avalonia.Controls.INameScope::Register
  IL_04C0: dup
  IL_04C1: ldc.i4.2
  IL_04C2: call 0x0A000146  // Avalonia.Controls.Grid::SetColumn
  IL_04C7: ldstr 0x70019FEC  // "清除筛选"
  IL_04CC: callvirt 0x0A000125  // Avalonia.Controls.ContentControl::set_Content
  IL_04D1: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_04D6: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_04DB: dup
  IL_04DC: dup
  IL_04DD: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_04E2: newobj 0x0A000124  // Avalonia.Controls.Grid::.ctor
  IL_04E7: dup
  IL_04E8: stloc.s 15
  IL_04EA: dup
  IL_04EB: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_04F0: callvirt 0x0A000130  // ::Add
  IL_04F5: pop
  IL_04F6: ldloc.s 15
  IL_04F8: dup
  IL_04F9: stloc.3
  IL_04FA: ldloc.0
  IL_04FB: ldloc.3
  IL_04FC: callvirt 0x0A00089D  // ::PushParent
  IL_0501: ldloc.3
  IL_0502: dup
  IL_0503: ldc.i4.2
  IL_0504: call 0x0A00013A  // Avalonia.Controls.Grid::SetRow
  IL_0509: dup
  IL_050A: newobj 0x0A000140  // Avalonia.Controls.ColumnDefinitions::.ctor
  IL_050F: dup
  IL_0510: ldc.i4.2
  IL_0511: callvirt 0x0A000141  // ::set_Capacity
  IL_0516: dup
  IL_0517: ldc.r8 0x1.0000000000000p+1
  IL_0520: ldc.i4.2
  IL_0521: newobj 0x0A000129  // Avalonia.Controls.GridLength::.ctor
  IL_0526: newobj 0x0A000142  // Avalonia.Controls.ColumnDefinition::.ctor
  IL_052B: callvirt 0x0A000143  // ::Add
  IL_0530: dup
  IL_0531: ldc.r8 0x1.8000000000000p+1
  IL_053A: ldc.i4.2
  IL_053B: newobj 0x0A000129  // Avalonia.Controls.GridLength::.ctor
  IL_0540: newobj 0x0A000142  // Avalonia.Controls.ColumnDefinition::.ctor
  IL_0545: callvirt 0x0A000143  // ::Add
  IL_054A: callvirt 0x0A000144  // Avalonia.Controls.Grid::set_ColumnDefinitions
  IL_054F: dup
  IL_0550: ldc.r8 0x1.c000000000000p+3
  IL_0559: callvirt 0x0A000145  // Avalonia.Controls.Grid::set_ColumnSpacing
  IL_055E: dup
  IL_055F: dup
  IL_0560: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_0565: newobj 0x0A0001C2  // Avalonia.Controls.ListBox::.ctor
  IL_056A: dup
  IL_056B: stloc.s 16
  IL_056D: dup
  IL_056E: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_0573: callvirt 0x0A000130  // ::Add
  IL_0578: pop
  IL_0579: ldloc.s 16
  IL_057B: dup
  IL_057C: dup
  IL_057D: dup
  IL_057E: ldstr 0x70019E94  // "Topics"
  IL_0583: callvirt 0x0A00013C  // Avalonia.StyledElement::set_Name
  IL_0588: stloc.s 7
  IL_058A: ldloc.0
  IL_058B: ldfld 0x0A00089F  // ::AvaloniaNameScope
  IL_0590: ldstr 0x70019E94  // "Topics"
  IL_0595: ldloc.s 7
  IL_0597: callvirt 0x0A00013E  // Avalonia.Controls.INameScope::Register
  IL_059C: dup
  IL_059D: ldc.i4.0
  IL_059E: call 0x0A000231  // Avalonia.Controls.ScrollViewer::SetHorizontalScrollBarVisibility
  IL_05A3: ldstr 0x70019FF6  // "制作任务"
  IL_05A8: call 0x0A0008A0  // Avalonia.Automation.AutomationProperties::SetName
  IL_05AD: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_05B2: dup
  IL_05B3: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_05B8: newobj 0x0A00014C  // Avalonia.Controls.Border::.ctor
  IL_05BD: dup
  IL_05BE: stloc.s 17
  IL_05C0: dup
  IL_05C1: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_05C6: callvirt 0x0A000130  // ::Add
  IL_05CB: pop
  IL_05CC: ldloc.s 17
  IL_05CE: dup
  IL_05CF: stloc.s 18
  IL_05D1: ldloc.0
  IL_05D2: ldloc.s 18
  IL_05D4: callvirt 0x0A00089D  // ::PushParent
  IL_05D9: ldloc.s 18
  IL_05DB: dup
  IL_05DC: ldc.i4.1
  IL_05DD: call 0x0A000146  // Avalonia.Controls.Grid::SetColumn
  IL_05E2: dup
  IL_05E3: callvirt 0x0A000137  // Avalonia.StyledElement::get_Classes
  IL_05E8: ldstr 0x7000069A  // "panel"
  IL_05ED: callvirt 0x0A000138  // Avalonia.Controls.Classes::Add
  IL_05F2: dup
  IL_05F3: newobj 0x0A000124  // Avalonia.Controls.Grid::.ctor
  IL_05F8: dup
  IL_05F9: stloc.s 19
  IL_05FB: dup
  IL_05FC: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_0601: callvirt 0x0A00014F  // Avalonia.Controls.Decorator::set_Child
  IL_0606: pop
  IL_0607: ldloc.s 19
  IL_0609: dup
  IL_060A: stloc.3
  IL_060B: ldloc.0
  IL_060C: ldloc.3
  IL_060D: callvirt 0x0A00089D  // ::PushParent
  IL_0612: ldloc.3
  IL_0613: dup
  IL_0614: dup
  IL_0615: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_061A: newobj 0x0A000132  // Avalonia.Controls.TextBlock::.ctor
  IL_061F: dup
  IL_0620: stloc.s 20
  IL_0622: dup
  IL_0623: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_0628: callvirt 0x0A000130  // ::Add
  IL_062D: pop
  IL_062E: ldloc.s 20
  IL_0630: dup
  IL_0631: dup
  IL_0632: dup
  IL_0633: ldstr 0x70019EA2  // "Empty"
  IL_0638: callvirt 0x0A00013C  // Avalonia.StyledElement::set_Name
  IL_063D: stloc.s 7
  IL_063F: ldloc.0
  IL_0640: ldfld 0x0A00089F  // ::AvaloniaNameScope
  IL_0645: ldstr 0x70019EA2  // "Empty"
  IL_064A: ldloc.s 7
  IL_064C: callvirt 0x0A00013E  // Avalonia.Controls.INameScope::Register
  IL_0651: dup
  IL_0652: ldstr 0x7001A000  // "没有匹配的流程。请清除筛选，或在功能管理中心检查对应工具是否已开启。"
  IL_0657: callvirt 0x0A00010C  // Avalonia.Controls.TextBlock::set_Text
  IL_065C: dup
  IL_065D: ldc.i4.1
  IL_065E: callvirt 0x0A000136  // Avalonia.Controls.TextBlock::set_TextWrapping
  IL_0663: dup
  IL_0664: callvirt 0x0A000137  // Avalonia.StyledElement::get_Classes
  IL_0669: ldstr 0x700006A6  // "muted"
  IL_066E: callvirt 0x0A000138  // Avalonia.Controls.Classes::Add
  IL_0673: ldc.i4.2
  IL_0674: callvirt 0x0A0001C0  // Avalonia.Layout.Layoutable::set_VerticalAlignment
  IL_0679: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_067E: dup
  IL_067F: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_0684: newobj 0x0A000139  // Avalonia.Controls.ScrollViewer::.ctor
  IL_0689: dup
  IL_068A: stloc.s 21
  IL_068C: dup
  IL_068D: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_0692: callvirt 0x0A000130  // ::Add
  IL_0697: pop
  IL_0698: ldloc.s 21
  IL_069A: dup
  IL_069B: stloc.s 22
  IL_069D: ldloc.0
  IL_069E: ldloc.s 22
  IL_06A0: callvirt 0x0A00089D  // ::PushParent
  IL_06A5: ldloc.s 22
  IL_06A7: dup
  IL_06A8: dup
  IL_06A9: ldstr 0x70001B33  // "Detail"
  IL_06AE: callvirt 0x0A00013C  // Avalonia.StyledElement::set_Name
  IL_06B3: stloc.s 7
  IL_06B5: ldloc.0
  IL_06B6: ldfld 0x0A00089F  // ::AvaloniaNameScope
  IL_06BB: ldstr 0x70001B33  // "Detail"
  IL_06C0: ldloc.s 7
  IL_06C2: callvirt 0x0A00013E  // Avalonia.Controls.INameScope::Register
  IL_06C7: dup
  IL_06C8: ldc.i4.0
  IL_06C9: callvirt 0x0A000281  // Avalonia.Controls.ScrollViewer::set_HorizontalScrollBarVisibility
  IL_06CE: dup
  IL_06CF: newobj 0x0A00012F  // Avalonia.Controls.StackPanel::.ctor
  IL_06D4: dup
  IL_06D5: stloc.s 23
  IL_06D7: dup
  IL_06D8: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_06DD: callvirt 0x0A000125  // Avalonia.Controls.ContentControl::set_Content
  IL_06E2: pop
  IL_06E3: ldloc.s 23
  IL_06E5: dup
  IL_06E6: stloc.s 24
  IL_06E8: ldloc.0
  IL_06E9: ldloc.s 24
  IL_06EB: callvirt 0x0A00089D  // ::PushParent
  IL_06F0: ldloc.s 24
  IL_06F2: dup
  IL_06F3: ldc.r8 0x1.2000000000000p+3
  IL_06FC: callvirt 0x0A000131  // Avalonia.Controls.StackPanel::set_Spacing
  IL_0701: dup
  IL_0702: ldc.r8 0x0.0p+0
  IL_070B: ldc.r8 0x0.0p+0
  IL_0714: ldc.r8 0x1.4000000000000p+3
  IL_071D: ldc.r8 0x0.0p+0
  IL_0726: newobj 0x0A000090  // Avalonia.Thickness::.ctor
  IL_072B: callvirt 0x0A000126  // Avalonia.Layout.Layoutable::set_Margin
  IL_0730: dup
  IL_0731: dup
  IL_0732: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_0737: newobj 0x0A000132  // Avalonia.Controls.TextBlock::.ctor
  IL_073C: dup
  IL_073D: stloc.s 25
  IL_073F: dup
  IL_0740: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_0745: callvirt 0x0A000130  // ::Add
  IL_074A: pop
  IL_074B: ldloc.s 25
  IL_074D: dup
  IL_074E: stloc.s 26
  IL_0750: ldloc.0
  IL_0751: ldloc.s 26
  IL_0753: callvirt 0x0A00089D  // ::PushParent
  IL_0758: ldloc.s 26
  IL_075A: dup
  IL_075B: dup
  IL_075C: ldstr 0x70019EAE  // "Location"
  IL_0761: callvirt 0x0A00013C  // Avalonia.StyledElement::set_Name
  IL_0766: stloc.s 7
  IL_0768: ldloc.0
  IL_0769: ldfld 0x0A00089F  // ::AvaloniaNameScope
  IL_076E: ldstr 0x70019EAE  // "Location"
  IL_0773: ldloc.s 7
  IL_0775: callvirt 0x0A00013E  // Avalonia.Controls.INameScope::Register
  IL_077A: dup
  IL_077B: ldsfld 0x0A0000A1  // Avalonia.Controls.TextBlock::ForegroundProperty
  IL_0780: ldstr 0x70000608  // "SectionTextBrush"
  IL_0785: newobj 0x0A000089  // Avalonia.Markup.Xaml.MarkupExtensions.DynamicResourceExtension::.ctor
  IL_078A: dup
  IL_078B: pop
  IL_078C: ldloc.0
  IL_078D: ldloc.0
  IL_078E: ldsfld 0x0A0000A1  // Avalonia.Controls.TextBlock::ForegroundProperty
  IL_0793: stfld 0x0A00089E  // ::ProvideTargetProperty
  IL_0798: callvirt 0x0A00008B  // Avalonia.Markup.Xaml.MarkupExtensions.DynamicResourceExtension::ProvideValue
  IL_079D: ldloc.0
  IL_079E: ldnull
  IL_079F: stfld 0x0A00089E  // ::ProvideTargetProperty
  IL_07A4: callvirt 0x0A000122  // Avalonia.AvaloniaObject::Bind
  IL_07A9: pop
  IL_07AA: dup
  IL_07AB: ldc.i4.1
  IL_07AC: callvirt 0x0A000136  // Avalonia.Controls.TextBlock::set_TextWrapping
  IL_07B1: ldc.i4 600
  IL_07B6: callvirt 0x0A000134  // Avalonia.Controls.TextBlock::set_FontWeight
  IL_07BB: ldloc.0
  IL_07BC: callvirt 0x0A0008A1  // ::PopParent
  IL_07C1: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_07C6: dup
  IL_07C7: dup
  IL_07C8: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_07CD: newobj 0x0A000132  // Avalonia.Controls.TextBlock::.ctor
  IL_07D2: dup
  IL_07D3: stloc.s 27
  IL_07D5: dup
  IL_07D6: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_07DB: callvirt 0x0A000130  // ::Add
  IL_07E0: pop
  IL_07E1: ldloc.s 27
  IL_07E3: dup
  IL_07E4: dup
  IL_07E5: dup
  IL_07E6: ldstr 0x70019EC0  // "Heading"
  IL_07EB: callvirt 0x0A00013C  // Avalonia.StyledElement::set_Name
  IL_07F0: stloc.s 7
  IL_07F2: ldloc.0
  IL_07F3: ldfld 0x0A00089F  // ::AvaloniaNameScope
  IL_07F8: ldstr 0x70019EC0  // "Heading"
  IL_07FD: ldloc.s 7
  IL_07FF: callvirt 0x0A00013E  // Avalonia.Controls.INameScope::Register
  IL_0804: dup
  IL_0805: ldc.r8 0x1.4000000000000p+4
  IL_080E: callvirt 0x0A000133  // Avalonia.Controls.TextBlock::set_FontSize
  IL_0813: dup
  IL_0814: ldc.i4 600
  IL_0819: callvirt 0x0A000134  // Avalonia.Controls.TextBlock::set_FontWeight
  IL_081E: ldc.i4.1
  IL_081F: callvirt 0x0A000136  // Avalonia.Controls.TextBlock::set_TextWrapping
  IL_0824: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_0829: dup
  IL_082A: dup
  IL_082B: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_0830: newobj 0x0A000150  // Avalonia.Controls.SelectableTextBlock::.ctor
  IL_0835: dup
  IL_0836: stloc.s 28
  IL_0838: dup
  IL_0839: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_083E: callvirt 0x0A000130  // ::Add
  IL_0843: pop
  IL_0844: ldloc.s 28
  IL_0846: dup
  IL_0847: dup
  IL_0848: dup
  IL_0849: ldstr 0x70019ED0  // "Steps"
  IL_084E: callvirt 0x0A00013C  // Avalonia.StyledElement::set_Name
  IL_0853: stloc.s 7
  IL_0855: ldloc.0
  IL_0856: ldfld 0x0A00089F  // ::AvaloniaNameScope
  IL_085B: ldstr 0x70019ED0  // "Steps"
  IL_0860: ldloc.s 7
  IL_0862: callvirt 0x0A00013E  // Avalonia.Controls.INameScope::Register
  IL_0867: dup
  IL_0868: ldc.r8 0x1.e000000000000p+3
  IL_0871: callvirt 0x0A000133  // Avalonia.Controls.TextBlock::set_FontSize
  IL_0876: ldc.i4.1
  IL_0877: callvirt 0x0A000136  // Avalonia.Controls.TextBlock::set_TextWrapping
  IL_087C: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_0881: dup
  IL_0882: dup
  IL_0883: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_0888: newobj 0x0A000132  // Avalonia.Controls.TextBlock::.ctor
  IL_088D: dup
  IL_088E: stloc.s 29
  IL_0890: dup
  IL_0891: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_0896: callvirt 0x0A000130  // ::Add
  IL_089B: pop
  IL_089C: ldloc.s 29
  IL_089E: dup
  IL_089F: dup
  IL_08A0: ldstr 0x7001A046  // "操作结果"
  IL_08A5: callvirt 0x0A00010C  // Avalonia.Controls.TextBlock::set_Text
  IL_08AA: dup
  IL_08AB: callvirt 0x0A000137  // Avalonia.StyledElement::get_Classes
  IL_08B0: ldstr 0x700006A6  // "muted"
  IL_08B5: callvirt 0x0A000138  // Avalonia.Controls.Classes::Add
  IL_08BA: dup
  IL_08BB: ldc.i4 600
  IL_08C0: callvirt 0x0A000134  // Avalonia.Controls.TextBlock::set_FontWeight
  IL_08C5: ldc.r8 0x0.0p+0
  IL_08CE: ldc.r8 0x1.4000000000000p+3
  IL_08D7: ldc.r8 0x0.0p+0
  IL_08E0: ldc.r8 0x0.0p+0
  IL_08E9: newobj 0x0A000090  // Avalonia.Thickness::.ctor
  IL_08EE: callvirt 0x0A000126  // Avalonia.Layout.Layoutable::set_Margin
  IL_08F3: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_08F8: dup
  IL_08F9: dup
  IL_08FA: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_08FF: newobj 0x0A000150  // Avalonia.Controls.SelectableTextBlock::.ctor
  IL_0904: dup
  IL_0905: stloc.s 30
  IL_0907: dup
  IL_0908: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_090D: callvirt 0x0A000130  // ::Add
  IL_0912: pop
  IL_0913: ldloc.s 30
  IL_0915: dup
  IL_0916: dup
  IL_0917: dup
  IL_0918: ldstr 0x70019EDC  // "Output"
  IL_091D: callvirt 0x0A00013C  // Avalonia.StyledElement::set_Name
  IL_0922: stloc.s 7
  IL_0924: ldloc.0
  IL_0925: ldfld 0x0A00089F  // ::AvaloniaNameScope
  IL_092A: ldstr 0x70019EDC  // "Output"
  IL_092F: ldloc.s 7
  IL_0931: callvirt 0x0A00013E  // Avalonia.Controls.INameScope::Register
  IL_0936: ldc.i4.1
  IL_0937: callvirt 0x0A000136  // Avalonia.Controls.TextBlock::set_TextWrapping
  IL_093C: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_0941: dup
  IL_0942: dup
  IL_0943: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_0948: newobj 0x0A00014C  // Avalonia.Controls.Border::.ctor
  IL_094D: dup
  IL_094E: stloc.s 31
  IL_0950: dup
  IL_0951: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_0956: callvirt 0x0A000130  // ::Add
  IL_095B: pop
  IL_095C: ldloc.s 31
  IL_095E: dup
  IL_095F: stloc.s 18
  IL_0961: ldloc.0
  IL_0962: ldloc.s 18
  IL_0964: callvirt 0x0A00089D  // ::PushParent
  IL_0969: ldloc.s 18
  IL_096B: dup
  IL_096C: ldsfld 0x0A0000A2  // Avalonia.Controls.Border::BackgroundProperty
  IL_0971: ldstr 0x7000048E  // "PanelSecondaryBrush"
  IL_0976: newobj 0x0A000089  // Avalonia.Markup.Xaml.MarkupExtensions.DynamicResourceExtension::.ctor
  IL_097B: dup
  IL_097C: pop
  IL_097D: ldloc.0
  IL_097E: ldloc.0
  IL_097F: ldsfld 0x0A0000A2  // Avalonia.Controls.Border::BackgroundProperty
  IL_0984: stfld 0x0A00089E  // ::ProvideTargetProperty
  IL_0989: callvirt 0x0A00008B  // Avalonia.Markup.Xaml.MarkupExtensions.DynamicResourceExtension::ProvideValue
  IL_098E: ldloc.0
  IL_098F: ldnull
  IL_0990: stfld 0x0A00089E  // ::ProvideTargetProperty
  IL_0995: callvirt 0x0A000122  // Avalonia.AvaloniaObject::Bind
  IL_099A: pop
  IL_099B: dup
  IL_099C: ldc.r8 0x1.0000000000000p+3
  IL_09A5: ldc.r8 0x1.0000000000000p+3
  IL_09AE: ldc.r8 0x1.0000000000000p+3
  IL_09B7: ldc.r8 0x1.0000000000000p+3
  IL_09C0: newobj 0x0A000095  // Avalonia.CornerRadius::.ctor
  IL_09C5: callvirt 0x0A00014D  // Avalonia.Controls.Border::set_CornerRadius
  IL_09CA: dup
  IL_09CB: ldc.r8 0x1.8000000000000p+3
  IL_09D4: ldc.r8 0x1.8000000000000p+3
  IL_09DD: ldc.r8 0x1.8000000000000p+3
  IL_09E6: ldc.r8 0x1.8000000000000p+3
  IL_09EF: newobj 0x0A000090  // Avalonia.Thickness::.ctor
  IL_09F4: callvirt 0x0A00014E  // Avalonia.Controls.Decorator::set_Padding
  IL_09F9: dup
  IL_09FA: ldc.r8 0x0.0p+0
  IL_0A03: ldc.r8 0x1.8000000000000p+2
  IL_0A0C: ldc.r8 0x0.0p+0
  IL_0A15: ldc.r8 0x1.0000000000000p+1
  IL_0A1E: newobj 0x0A000090  // Avalonia.Thickness::.ctor
  IL_0A23: callvirt 0x0A000126  // Avalonia.Layout.Layoutable::set_Margin
  IL_0A28: dup
  IL_0A29: newobj 0x0A000132  // Avalonia.Controls.TextBlock::.ctor
  IL_0A2E: dup
  IL_0A2F: stloc.s 32
  IL_0A31: dup
  IL_0A32: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_0A37: callvirt 0x0A00014F  // Avalonia.Controls.Decorator::set_Child
  IL_0A3C: pop
  IL_0A3D: ldloc.s 32
  IL_0A3F: dup
  IL_0A40: dup
  IL_0A41: dup
  IL_0A42: ldstr 0x70019EEA  // "Limit"
  IL_0A47: callvirt 0x0A00013C  // Avalonia.StyledElement::set_Name
  IL_0A4C: stloc.s 7
  IL_0A4E: ldloc.0
  IL_0A4F: ldfld 0x0A00089F  // ::AvaloniaNameScope
  IL_0A54: ldstr 0x70019EEA  // "Limit"
  IL_0A59: ldloc.s 7
  IL_0A5B: callvirt 0x0A00013E  // Avalonia.Controls.INameScope::Register
  IL_0A60: ldc.i4.1
  IL_0A61: callvirt 0x0A000136  // Avalonia.Controls.TextBlock::set_TextWrapping
  IL_0A66: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_0A6B: ldloc.0
  IL_0A6C: callvirt 0x0A0008A1  // ::PopParent
  IL_0A71: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_0A76: dup
  IL_0A77: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_0A7C: newobj 0x0A000762  // Avalonia.Controls.Expander::.ctor
  IL_0A81: dup
  IL_0A82: stloc.s 33
  IL_0A84: dup
  IL_0A85: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_0A8A: callvirt 0x0A000130  // ::Add
  IL_0A8F: pop
  IL_0A90: ldloc.s 33
  IL_0A92: dup
  IL_0A93: dup
  IL_0A94: dup
  IL_0A95: ldstr 0x70019EF6  // "Evidence"
  IL_0A9A: callvirt 0x0A00013C  // Avalonia.StyledElement::set_Name
  IL_0A9F: stloc.s 7
  IL_0AA1: ldloc.0
  IL_0AA2: ldfld 0x0A00089F  // ::AvaloniaNameScope
  IL_0AA7: ldstr 0x70019EF6  // "Evidence"
  IL_0AAC: ldloc.s 7
  IL_0AAE: callvirt 0x0A00013E  // Avalonia.Controls.INameScope::Register
  IL_0AB3: dup
  IL_0AB4: ldstr 0x7001A050  // "查看官方静态资料"
  IL_0AB9: callvirt 0x0A000763  // Avalonia.Controls.Primitives.HeaderedContentControl::set_Header
  IL_0ABE: dup
  IL_0ABF: ldc.i4.0
  IL_0AC0: callvirt 0x0A000153  // Avalonia.Layout.Layoutable::set_HorizontalAlignment
  IL_0AC5: dup
  IL_0AC6: ldc.i4.0
  IL_0AC7: callvirt 0x0A0008A2  // Avalonia.Controls.ContentControl::set_HorizontalContentAlignment
  IL_0ACC: dup
  IL_0ACD: newobj 0x0A00012F  // Avalonia.Controls.StackPanel::.ctor
  IL_0AD2: dup
  IL_0AD3: stloc.s 34
  IL_0AD5: dup
  IL_0AD6: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_0ADB: callvirt 0x0A000125  // Avalonia.Controls.ContentControl::set_Content
  IL_0AE0: pop
  IL_0AE1: ldloc.s 34
  IL_0AE3: dup
  IL_0AE4: dup
  IL_0AE5: ldc.r8 0x1.c000000000000p+2
  IL_0AEE: callvirt 0x0A000131  // Avalonia.Controls.StackPanel::set_Spacing
  IL_0AF3: dup
  IL_0AF4: dup
  IL_0AF5: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_0AFA: newobj 0x0A000132  // Avalonia.Controls.TextBlock::.ctor
  IL_0AFF: dup
  IL_0B00: stloc.s 35
  IL_0B02: dup
  IL_0B03: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_0B08: callvirt 0x0A000130  // ::Add
  IL_0B0D: pop
  IL_0B0E: ldloc.s 35
  IL_0B10: dup
  IL_0B11: dup
  IL_0B12: ldstr 0x7001A062  // "程序集成员"
  IL_0B17: callvirt 0x0A00010C  // Avalonia.Controls.TextBlock::set_Text
  IL_0B1C: callvirt 0x0A000137  // Avalonia.StyledElement::get_Classes
  IL_0B21: ldstr 0x700006A6  // "muted"
  IL_0B26: callvirt 0x0A000138  // Avalonia.Controls.Classes::Add
  IL_0B2B: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_0B30: dup
  IL_0B31: dup
  IL_0B32: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_0B37: newobj 0x0A000150  // Avalonia.Controls.SelectableTextBlock::.ctor
  IL_0B3C: dup
  IL_0B3D: stloc.s 36
  IL_0B3F: dup
  IL_0B40: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_0B45: callvirt 0x0A000130  // ::Add
  IL_0B4A: pop
  IL_0B4B: ldloc.s 36
  IL_0B4D: dup
  IL_0B4E: dup
  IL_0B4F: dup
  IL_0B50: ldstr 0x70019F08  // "Member"
  IL_0B55: callvirt 0x0A00013C  // Avalonia.StyledElement::set_Name
  IL_0B5A: stloc.s 7
  IL_0B5C: ldloc.0
  IL_0B5D: ldfld 0x0A00089F  // ::AvaloniaNameScope
  IL_0B62: ldstr 0x70019F08  // "Member"
  IL_0B67: ldloc.s 7
  IL_0B69: callvirt 0x0A00013E  // Avalonia.Controls.INameScope::Register
  IL_0B6E: ldc.i4.1
  IL_0B6F: callvirt 0x0A000136  // Avalonia.Controls.TextBlock::set_TextWrapping
  IL_0B74: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_0B79: dup
  IL_0B7A: dup
  IL_0B7B: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_0B80: newobj 0x0A000132  // Avalonia.Controls.TextBlock::.ctor
  IL_0B85: dup
  IL_0B86: stloc.s 37
  IL_0B88: dup
  IL_0B89: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_0B8E: callvirt 0x0A000130  // ::Add
  IL_0B93: pop
  IL_0B94: ldloc.s 37
  IL_0B96: dup
  IL_0B97: dup
  IL_0B98: ldstr 0x7001A06E  // "样例文件与字段"
  IL_0B9D: callvirt 0x0A00010C  // Avalonia.Controls.TextBlock::set_Text
  IL_0BA2: callvirt 0x0A000137  // Avalonia.StyledElement::get_Classes
  IL_0BA7: ldstr 0x700006A6  // "muted"
  IL_0BAC: callvirt 0x0A000138  // Avalonia.Controls.Classes::Add
  IL_0BB1: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_0BB6: dup
  IL_0BB7: dup
  IL_0BB8: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_0BBD: newobj 0x0A000150  // Avalonia.Controls.SelectableTextBlock::.ctor
  IL_0BC2: dup
  IL_0BC3: stloc.s 38
  IL_0BC5: dup
  IL_0BC6: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_0BCB: callvirt 0x0A000130  // ::Add
  IL_0BD0: pop
  IL_0BD1: ldloc.s 38
  IL_0BD3: dup
  IL_0BD4: dup
  IL_0BD5: dup
  IL_0BD6: ldstr 0x70019F16  // "Sample"
  IL_0BDB: callvirt 0x0A00013C  // Avalonia.StyledElement::set_Name
  IL_0BE0: stloc.s 7
  IL_0BE2: ldloc.0
  IL_0BE3: ldfld 0x0A00089F  // ::AvaloniaNameScope
  IL_0BE8: ldstr 0x70019F16  // "Sample"
  IL_0BED: ldloc.s 7
  IL_0BEF: callvirt 0x0A00013E  // Avalonia.Controls.INameScope::Register
  IL_0BF4: ldc.i4.1
  IL_0BF5: callvirt 0x0A000136  // Avalonia.Controls.TextBlock::set_TextWrapping
  IL_0BFA: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_0BFF: dup
  IL_0C00: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_0C05: newobj 0x0A000132  // Avalonia.Controls.TextBlock::.ctor
  IL_0C0A: dup
  IL_0C0B: stloc.s 39
  IL_0C0D: dup
  IL_0C0E: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_0C13: callvirt 0x0A000130  // ::Add
  IL_0C18: pop
  IL_0C19: ldloc.s 39
  IL_0C1B: dup
  IL_0C1C: dup
  IL_0C1D: ldstr 0x7001A07E  // "官方界面操作和游戏内表现仍待验证。"
  IL_0C22: callvirt 0x0A00010C  // Avalonia.Controls.TextBlock::set_Text
  IL_0C27: dup
  IL_0C28: ldc.i4.1
  IL_0C29: callvirt 0x0A000136  // Avalonia.Controls.TextBlock::set_TextWrapping
  IL_0C2E: callvirt 0x0A000137  // Avalonia.StyledElement::get_Classes
  IL_0C33: ldstr 0x700006A6  // "muted"
  IL_0C38: callvirt 0x0A000138  // Avalonia.Controls.Classes::Add
  IL_0C3D: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_0C42: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_0C47: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_0C4C: ldloc.0
  IL_0C4D: callvirt 0x0A0008A1  // ::PopParent
  IL_0C52: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_0C57: ldloc.0
  IL_0C58: callvirt 0x0A0008A1  // ::PopParent
  IL_0C5D: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_0C62: ldloc.0
  IL_0C63: callvirt 0x0A0008A1  // ::PopParent
  IL_0C68: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_0C6D: ldloc.0
  IL_0C6E: callvirt 0x0A0008A1  // ::PopParent
  IL_0C73: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_0C78: ldloc.0
  IL_0C79: callvirt 0x0A0008A1  // ::PopParent
  IL_0C7E: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_0C83: dup
  IL_0C84: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_0C89: newobj 0x0A000124  // Avalonia.Controls.Grid::.ctor
  IL_0C8E: dup
  IL_0C8F: stloc.s 40
  IL_0C91: dup
  IL_0C92: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_0C97: callvirt 0x0A000130  // ::Add
  IL_0C9C: pop
  IL_0C9D: ldloc.s 40
  IL_0C9F: dup
  IL_0CA0: dup
  IL_0CA1: ldc.i4.3
  IL_0CA2: call 0x0A00013A  // Avalonia.Controls.Grid::SetRow
  IL_0CA7: dup
  IL_0CA8: newobj 0x0A000140  // Avalonia.Controls.ColumnDefinitions::.ctor
  IL_0CAD: dup
  IL_0CAE: ldc.i4.3
  IL_0CAF: callvirt 0x0A000141  // ::set_Capacity
  IL_0CB4: dup
  IL_0CB5: ldc.r8 0x1.0000000000000p+0
  IL_0CBE: ldc.i4.2
  IL_0CBF: newobj 0x0A000129  // Avalonia.Controls.GridLength::.ctor
  IL_0CC4: newobj 0x0A000142  // Avalonia.Controls.ColumnDefinition::.ctor
  IL_0CC9: callvirt 0x0A000143  // ::Add
  IL_0CCE: dup
  IL_0CCF: ldc.r8 0x0.0p+0
  IL_0CD8: ldc.i4.0
  IL_0CD9: newobj 0x0A000129  // Avalonia.Controls.GridLength::.ctor
  IL_0CDE: newobj 0x0A000142  // Avalonia.Controls.ColumnDefinition::.ctor
  IL_0CE3: callvirt 0x0A000143  // ::Add
  IL_0CE8: dup
  IL_0CE9: ldc.r8 0x0.0p+0
  IL_0CF2: ldc.i4.0
  IL_0CF3: newobj 0x0A000129  // Avalonia.Controls.GridLength::.ctor
  IL_0CF8: newobj 0x0A000142  // Avalonia.Controls.ColumnDefinition::.ctor
  IL_0CFD: callvirt 0x0A000143  // ::Add
  IL_0D02: callvirt 0x0A000144  // Avalonia.Controls.Grid::set_ColumnDefinitions
  IL_0D07: dup
  IL_0D08: ldc.r8 0x1.0000000000000p+3
  IL_0D11: callvirt 0x0A000145  // Avalonia.Controls.Grid::set_ColumnSpacing
  IL_0D16: dup
  IL_0D17: dup
  IL_0D18: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_0D1D: newobj 0x0A000132  // Avalonia.Controls.TextBlock::.ctor
  IL_0D22: dup
  IL_0D23: stloc.s 41
  IL_0D25: dup
  IL_0D26: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_0D2B: callvirt 0x0A000130  // ::Add
  IL_0D30: pop
  IL_0D31: ldloc.s 41
  IL_0D33: dup
  IL_0D34: dup
  IL_0D35: ldstr 0x7001A0A2  // "仅显示已开启的功能。跳转不会执行保存、部署或上传。"
  IL_0D3A: callvirt 0x0A00010C  // Avalonia.Controls.TextBlock::set_Text
  IL_0D3F: dup
  IL_0D40: callvirt 0x0A000137  // Avalonia.StyledElement::get_Classes
  IL_0D45: ldstr 0x700006A6  // "muted"
  IL_0D4A: callvirt 0x0A000138  // Avalonia.Controls.Classes::Add
  IL_0D4F: dup
  IL_0D50: ldc.i4.1
  IL_0D51: callvirt 0x0A000136  // Avalonia.Controls.TextBlock::set_TextWrapping
  IL_0D56: ldc.i4.2
  IL_0D57: callvirt 0x0A0001C0  // Avalonia.Layout.Layoutable::set_VerticalAlignment
  IL_0D5C: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_0D61: dup
  IL_0D62: dup
  IL_0D63: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_0D68: newobj 0x0A000154  // Avalonia.Controls.Button::.ctor
  IL_0D6D: dup
  IL_0D6E: stloc.s 42
  IL_0D70: dup
  IL_0D71: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_0D76: callvirt 0x0A000130  // ::Add
  IL_0D7B: pop
  IL_0D7C: ldloc.s 42
  IL_0D7E: dup
  IL_0D7F: dup
  IL_0D80: ldc.i4.1
  IL_0D81: call 0x0A000146  // Avalonia.Controls.Grid::SetColumn
  IL_0D86: dup
  IL_0D87: dup
  IL_0D88: ldstr 0x70019F24  // "Dismiss"
  IL_0D8D: callvirt 0x0A00013C  // Avalonia.StyledElement::set_Name
  IL_0D92: stloc.s 7
  IL_0D94: ldloc.0
  IL_0D95: ldfld 0x0A00089F  // ::AvaloniaNameScope
  IL_0D9A: ldstr 0x70019F24  // "Dismiss"
  IL_0D9F: ldloc.s 7
  IL_0DA1: callvirt 0x0A00013E  // Avalonia.Controls.INameScope::Register
  IL_0DA6: dup
  IL_0DA7: ldstr 0x700035D0  // "关闭"
  IL_0DAC: callvirt 0x0A000125  // Avalonia.Controls.ContentControl::set_Content
  IL_0DB1: ldc.i4.1
  IL_0DB2: callvirt 0x0A000155  // Avalonia.Controls.Button::set_IsCancel
  IL_0DB7: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_0DBC: dup
  IL_0DBD: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_0DC2: newobj 0x0A000154  // Avalonia.Controls.Button::.ctor
  IL_0DC7: dup
  IL_0DC8: stloc.s 43
  IL_0DCA: dup
  IL_0DCB: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_0DD0: callvirt 0x0A000130  // ::Add
  IL_0DD5: pop
  IL_0DD6: ldloc.s 43
  IL_0DD8: dup
  IL_0DD9: dup
  IL_0DDA: ldc.i4.2
  IL_0DDB: call 0x0A000146  // Avalonia.Controls.Grid::SetColumn
  IL_0DE0: dup
  IL_0DE1: dup
  IL_0DE2: ldstr 0x70019F34  // "Go"
  IL_0DE7: callvirt 0x0A00013C  // Avalonia.StyledElement::set_Name
  IL_0DEC: stloc.s 7
  IL_0DEE: ldloc.0
  IL_0DEF: ldfld 0x0A00089F  // ::AvaloniaNameScope
  IL_0DF4: ldstr 0x70019F34  // "Go"
  IL_0DF9: ldloc.s 7
  IL_0DFB: callvirt 0x0A00013E  // Avalonia.Controls.INameScope::Register
  IL_0E00: dup
  IL_0E01: callvirt 0x0A000137  // Avalonia.StyledElement::get_Classes
  IL_0E06: ldstr 0x7000068A  // "primary"
  IL_0E0B: callvirt 0x0A000138  // Avalonia.Controls.Classes::Add
  IL_0E10: ldstr 0x70014CF4  // "前往工作区"
  IL_0E15: callvirt 0x0A000125  // Avalonia.Controls.ContentControl::set_Content
  IL_0E1A: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_0E1F: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_0E24: ldloc.0
  IL_0E25: callvirt 0x0A0008A1  // ::PopParent
  IL_0E2A: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_0E2F: ldloc.0
  IL_0E30: callvirt 0x0A0008A1  // ::PopParent
  IL_0E35: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_0E3A: isinst 0x0100002C  // Avalonia.StyledElement
  IL_0E3F: dup
  IL_0E40: stloc.s 44
  IL_0E42: brfalse IL_0E54
  IL_0E47: ldloc.s 44
  IL_0E49: ldloc.0
  IL_0E4A: ldfld 0x0A00089F  // ::AvaloniaNameScope
  IL_0E4F: call 0x0A0000AA  // Avalonia.Controls.NameScope::SetNameScope
  IL_0E54: ldloc.0
  IL_0E55: ldfld 0x0A00089F  // ::AvaloniaNameScope
  IL_0E5A: callvirt 0x0A0000AB  // Avalonia.Controls.INameScope::Complete
  IL_0E5F: ret
.end

.method 0x06000C4E RuinaModStudio.Views.WorkflowWindow::!XamlIlPopulateTrampoline
.header 0x2 8 0x0
  IL_0000: ldsfld 0x04000FBF  // RuinaModStudio.Views.WorkflowWindow::!XamlIlPopulateOverride
  IL_0005: brfalse IL_0016
  IL_000A: ldsfld 0x04000FBF  // RuinaModStudio.Views.WorkflowWindow::!XamlIlPopulateOverride
  IL_000F: ldarg.0
  IL_0010: call 0x0A0000AC  // ::Invoke
  IL_0015: ret
  IL_0016: nop
  IL_0017: ldnull
  IL_0018: call 0x0A000080  // Avalonia.Markup.Xaml.XamlIl.Runtime.XamlIlRuntimeHelpers::CreateRootServiceProviderV3
  IL_001D: ldarg.0
  IL_001E: call 0x06000C4D  // RuinaModStudio.Views.WorkflowWindow::!XamlIlPopulate
  IL_0023: ret
.end

.method 0x06000C4F <>c::.cctor
.header 0x2 8 0x0
  IL_0000: newobj 0x06000C50  // <>c::.ctor
  IL_0005: stsfld 0x04000FC0  // <>c::<>9
  IL_000A: ret
.end

.method 0x06000C53 <>c__DisplayClass4_0::<.ctor>b__0
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: ldarg.0
  IL_0002: ldfld 0x04000FC2  // <>c__DisplayClass4_0::enabled
  IL_0007: callvirt 0x06001ADF  // RuinaModStudio.Services.WorkflowTopic::Available
  IL_000C: ret
.end

.method 0x06000C54 <>c__DisplayClass4_0::<.ctor>b__1
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04000FC3  // <>c__DisplayClass4_0::<>4__this
  IL_0006: call 0x06000C4A  // RuinaModStudio.Views.WorkflowWindow::Filter
  IL_000B: ret
.end

.method 0x06000C56 <>c__DisplayClass4_0::<.ctor>b__3
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04000FC3  // <>c__DisplayClass4_0::<>4__this
  IL_0006: call 0x06000C4B  // RuinaModStudio.Views.WorkflowWindow::Display
  IL_000B: ret
.end

.method 0x06000C57 <>c__DisplayClass4_0::<.ctor>b__4
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04000FC3  // <>c__DisplayClass4_0::<>4__this
  IL_0006: ldfld 0x04000FAF  // RuinaModStudio.Views.WorkflowWindow::Query
  IL_000B: ldstr 0x700012C1  // ""
  IL_0010: callvirt 0x0A000106  // Avalonia.Controls.TextBox::set_Text
  IL_0015: ldarg.0
  IL_0016: ldfld 0x04000FC3  // <>c__DisplayClass4_0::<>4__this
  IL_001B: ldfld 0x04000FB0  // RuinaModStudio.Views.WorkflowWindow::Scope
  IL_0020: ldc.i4.0
  IL_0021: callvirt 0x0A000187  // Avalonia.Controls.Primitives.SelectingItemsControl::set_SelectedIndex
  IL_0026: ldarg.0
  IL_0027: ldfld 0x04000FC3  // <>c__DisplayClass4_0::<>4__this
  IL_002C: ldfld 0x04000FAF  // RuinaModStudio.Views.WorkflowWindow::Query
  IL_0031: ldc.i4.0
  IL_0032: ldc.i4.0
  IL_0033: callvirt 0x0A000115  // Avalonia.Input.InputElement::Focus
  IL_0038: pop
  IL_0039: ret
.end

.method 0x06000C58 <>c__DisplayClass4_0::<.ctor>b__5
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04000FC3  // <>c__DisplayClass4_0::<>4__this
  IL_0006: call 0x0A00010E  // Avalonia.Controls.Window::Close
  IL_000B: ret
.end

.method 0x06000C59 <>c__DisplayClass4_0::<.ctor>b__6
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04000FC3  // <>c__DisplayClass4_0::<>4__this
  IL_0006: call 0x06000C49  // RuinaModStudio.Views.WorkflowWindow::Navigate
  IL_000B: ret
.end

.method 0x06000C5B <>c__DisplayClass4_0::<.ctor>b__8
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04000FC3  // <>c__DisplayClass4_0::<>4__this
  IL_0006: ldfld 0x04000FAF  // RuinaModStudio.Views.WorkflowWindow::Query
  IL_000B: ldc.i4.0
  IL_000C: ldc.i4.0
  IL_000D: callvirt 0x0A000115  // Avalonia.Input.InputElement::Focus
  IL_0012: pop
  IL_0013: ret
.end

.method 0x06000C5D <>c__DisplayClass7_0::<Filter>b__0
.header 0x3013 4 0x110003ab
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04000FC4  // <>c__DisplayClass7_0::<>4__this
  IL_0006: ldfld 0x04000FB0  // RuinaModStudio.Views.WorkflowWindow::Scope
  IL_000B: callvirt 0x0A000191  // Avalonia.Controls.Primitives.SelectingItemsControl::get_SelectedIndex
  IL_0010: stloc.1
  IL_0011: ldloc.1
  IL_0012: ldc.i4.1
  IL_0013: beq.s IL_001B
  IL_0015: ldloc.1
  IL_0016: ldc.i4.2
  IL_0017: beq.s IL_0027
  IL_0019: br.s IL_0033
  IL_001B: ldarg.1
  IL_001C: callvirt 0x06001AD5  // RuinaModStudio.Services.WorkflowTopic::get_Member
  IL_0021: ldnull
  IL_0022: cgt.un
  IL_0024: stloc.0
  IL_0025: br.s IL_0035
  IL_0027: ldarg.1
  IL_0028: callvirt 0x06001AD5  // RuinaModStudio.Services.WorkflowTopic::get_Member
  IL_002D: ldnull
  IL_002E: ceq
  IL_0030: stloc.0
  IL_0031: br.s IL_0035
  IL_0033: ldc.i4.1
  IL_0034: stloc.0
  IL_0035: ldloc.0
  IL_0036: brfalse.s IL_005B
  IL_0038: ldarg.1
  IL_0039: ldarg.0
  IL_003A: ldfld 0x04000FC5  // <>c__DisplayClass7_0::terms
  IL_003F: ldarg.0
  IL_0040: ldfld 0x04000FC4  // <>c__DisplayClass7_0::<>4__this
  IL_0045: ldfld 0x04000FAC  // RuinaModStudio.Views.WorkflowWindow::_pages
  IL_004A: ldarg.1
  IL_004B: callvirt 0x06001ACD  // RuinaModStudio.Services.WorkflowTopic::get_Page
  IL_0050: callvirt 0x0A000899  // ::get_Item
  IL_0055: callvirt 0x06001AE2  // RuinaModStudio.Services.WorkflowTopic::Matches
  IL_005A: ret
  IL_005B: ldc.i4.0
  IL_005C: ret
.end

.method 0x06000C5E <>c__DisplayClass7_0::<Filter>b__1
.header 0x3013 3 0x110003bd
  IL_0000: newobj 0x06000C60  // <>c__DisplayClass7_1::.ctor
  IL_0005: stloc.0
  IL_0006: ldloc.0
  IL_0007: ldarg.1
  IL_0008: stfld 0x04000FC6  // <>c__DisplayClass7_1::t
  IL_000D: ldarg.0
  IL_000E: ldfld 0x04000FC5  // <>c__DisplayClass7_0::terms
  IL_0013: ldloc.0
  IL_0014: ldftn 0x06000C61  // <>c__DisplayClass7_1::<Filter>b__3
  IL_001A: newobj 0x0A0000B3  // ::.ctor
  IL_001F: call 0x2B0004E4  // System.Linq.Enumerable::Count
  IL_0024: ret
.end

.method 0x06000C5F <>c__DisplayClass7_0::<Filter>b__2
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: callvirt 0x06001ACD  // RuinaModStudio.Services.WorkflowTopic::get_Page
  IL_0006: ldarg.0
  IL_0007: ldfld 0x04000FC4  // <>c__DisplayClass7_0::<>4__this
  IL_000C: ldfld 0x04000FAD  // RuinaModStudio.Views.WorkflowWindow::_current
  IL_0011: call 0x0A000062  // System.String::op_Equality
  IL_0016: ret
.end

.method 0x06000C61 <>c__DisplayClass7_1::<Filter>b__3
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04000FC6  // <>c__DisplayClass7_1::t
  IL_0006: callvirt 0x06001ACB  // RuinaModStudio.Services.WorkflowTopic::get_Title
  IL_000B: ldarg.1
  IL_000C: ldc.i4.5
  IL_000D: callvirt 0x0A000238  // System.String::Contains
  IL_0012: ret
.end
