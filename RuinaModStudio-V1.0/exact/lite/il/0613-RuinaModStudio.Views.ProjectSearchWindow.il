
.method 0x06000B0B RuinaModStudio.Views.ProjectSearchWindow::get_Query
.header 0x3013 3 0x11000045
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04000E68  // RuinaModStudio.Views.ProjectSearchWindow::QueryText
  IL_0006: callvirt 0x0A000107  // Avalonia.Controls.TextBox::get_Text
  IL_000B: dup
  IL_000C: brtrue.s IL_0014
  IL_000E: pop
  IL_000F: ldstr 0x700012C1  // ""
  IL_0014: ldarg.0
  IL_0015: ldfld 0x04000E69  // RuinaModStudio.Views.ProjectSearchWindow::FileType
  IL_001A: callvirt 0x0A000191  // Avalonia.Controls.Primitives.SelectingItemsControl::get_SelectedIndex
  IL_001F: ldarg.0
  IL_0020: ldfld 0x04000E6A  // RuinaModStudio.Views.ProjectSearchWindow::MatchCase
  IL_0025: callvirt 0x0A00015C  // Avalonia.Controls.Primitives.ToggleButton::get_IsChecked
  IL_002A: stloc.0
  IL_002B: ldloca.s 0
  IL_002D: call 0x0A00015D  // ::GetValueOrDefault
  IL_0032: newobj 0x060016B0  // RuinaModStudio.Services.ProjectSearchQuery::.ctor
  IL_0037: ret
.end

.method 0x06000B0C RuinaModStudio.Views.ProjectSearchWindow::.ctor
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x0A000101  // Avalonia.Controls.Window::.ctor
  IL_0006: ldarg.0
  IL_0007: ldc.i4.1
  IL_0008: call 0x06000B18  // RuinaModStudio.Views.ProjectSearchWindow::InitializeComponent
  IL_000D: ret
.end

.method 0x06000B0D RuinaModStudio.Views.ProjectSearchWindow::.ctor
.header 0x3013 5 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x06000B0C  // RuinaModStudio.Views.ProjectSearchWindow::.ctor
  IL_0006: ldarg.0
  IL_0007: ldarg.1
  IL_0008: stfld 0x04000E66  // RuinaModStudio.Views.ProjectSearchWindow::_project
  IL_000D: ldarg.0
  IL_000E: ldfld 0x04000E67  // RuinaModStudio.Views.ProjectSearchWindow::ProjectTitle
  IL_0013: ldarg.1
  IL_0014: callvirt 0x06001A78  // RuinaModStudio.Models.ModProject::get_Title
  IL_0019: callvirt 0x0A00010C  // Avalonia.Controls.TextBlock::set_Text
  IL_001E: ldarg.0
  IL_001F: ldfld 0x04000E68  // RuinaModStudio.Views.ProjectSearchWindow::QueryText
  IL_0024: ldarg.2
  IL_0025: callvirt 0x060016B2  // RuinaModStudio.Services.ProjectSearchQuery::get_Text
  IL_002A: callvirt 0x0A000106  // Avalonia.Controls.TextBox::set_Text
  IL_002F: ldarg.0
  IL_0030: ldfld 0x04000E6A  // RuinaModStudio.Views.ProjectSearchWindow::MatchCase
  IL_0035: ldarg.2
  IL_0036: callvirt 0x060016B6  // RuinaModStudio.Services.ProjectSearchQuery::get_CaseSensitive
  IL_003B: newobj 0x0A000250  // ::.ctor
  IL_0040: callvirt 0x0A000251  // Avalonia.Controls.Primitives.ToggleButton::set_IsChecked
  IL_0045: ldarg.0
  IL_0046: ldfld 0x04000E69  // RuinaModStudio.Views.ProjectSearchWindow::FileType
  IL_004B: ldarg.2
  IL_004C: callvirt 0x060016B4  // RuinaModStudio.Services.ProjectSearchQuery::get_Scope
  IL_0051: callvirt 0x0A000187  // Avalonia.Controls.Primitives.SelectingItemsControl::set_SelectedIndex
  IL_0056: ldarg.0
  IL_0057: ldfld 0x04000E6D  // RuinaModStudio.Views.ProjectSearchWindow::Summary
  IL_005C: ldstr 0x7001844A  // "支持 XML、本地化 TXT 和 C#，每行显示首个匹配。"
  IL_0061: callvirt 0x0A00010C  // Avalonia.Controls.TextBlock::set_Text
  IL_0066: ldarg.0
  IL_0067: ldarg.0
  IL_0068: ldftn 0x06000B19  // RuinaModStudio.Views.ProjectSearchWindow::<.ctor>b__6_0
  IL_006E: newobj 0x0A00006C  // System.EventHandler::.ctor
  IL_0073: call 0x0A00006D  // Avalonia.Controls.TopLevel::add_Opened
  IL_0078: ldarg.0
  IL_0079: ldarg.0
  IL_007A: ldftn 0x06000B1A  // RuinaModStudio.Views.ProjectSearchWindow::<.ctor>b__6_1
  IL_0080: newobj 0x0A00006C  // System.EventHandler::.ctor
  IL_0085: call 0x0A000302  // Avalonia.Controls.TopLevel::add_Closed
  IL_008A: ldarg.0
  IL_008B: ldfld 0x04000E6E  // RuinaModStudio.Views.ProjectSearchWindow::Results
  IL_0090: ldsfld 0x0A0001A7  // Avalonia.Input.InputElement::KeyDownEvent
  IL_0095: ldarg.0
  IL_0096: ldftn 0x06000B13  // RuinaModStudio.Views.ProjectSearchWindow::Results_KeyDown
  IL_009C: newobj 0x0A0001A8  // ::.ctor
  IL_00A1: ldc.i4.2
  IL_00A2: ldc.i4.0
  IL_00A3: callvirt 0x2B00001D  // Avalonia.Interactivity.Interactive::AddHandler
  IL_00A8: ldarg.0
  IL_00A9: ldfld 0x04000E68  // RuinaModStudio.Views.ProjectSearchWindow::QueryText
  IL_00AE: ldarg.0
  IL_00AF: ldftn 0x06000B1B  // RuinaModStudio.Views.ProjectSearchWindow::<.ctor>b__6_2
  IL_00B5: newobj 0x0A0007E0  // ::.ctor
  IL_00BA: callvirt 0x0A0007E1  // Avalonia.Controls.TextBox::add_TextChanging
  IL_00BF: ldarg.0
  IL_00C0: ldfld 0x04000E69  // RuinaModStudio.Views.ProjectSearchWindow::FileType
  IL_00C5: ldarg.0
  IL_00C6: ldftn 0x06000B1C  // RuinaModStudio.Views.ProjectSearchWindow::<.ctor>b__6_3
  IL_00CC: newobj 0x0A0001C4  // ::.ctor
  IL_00D1: callvirt 0x0A00025D  // Avalonia.Controls.Primitives.SelectingItemsControl::add_SelectionChanged
  IL_00D6: ldarg.0
  IL_00D7: ldfld 0x04000E6A  // RuinaModStudio.Views.ProjectSearchWindow::MatchCase
  IL_00DC: ldarg.0
  IL_00DD: ldftn 0x06000B1D  // RuinaModStudio.Views.ProjectSearchWindow::<.ctor>b__6_4
  IL_00E3: newobj 0x0A000157  // ::.ctor
  IL_00E8: callvirt 0x0A000252  // Avalonia.Controls.Primitives.ToggleButton::add_IsCheckedChanged
  IL_00ED: ret
.end

.method 0x06000B0E RuinaModStudio.Views.ProjectSearchWindow::Reset
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04000E65  // RuinaModStudio.Views.ProjectSearchWindow::_search
  IL_0006: dup
  IL_0007: brtrue.s IL_000C
  IL_0009: pop
  IL_000A: br.s IL_0011
  IL_000C: call 0x0A0002F0  // System.Threading.CancellationTokenSource::Cancel
  IL_0011: ldarg.0
  IL_0012: ldfld 0x04000E6E  // RuinaModStudio.Views.ProjectSearchWindow::Results
  IL_0017: ldnull
  IL_0018: callvirt 0x0A000186  // Avalonia.Controls.ItemsControl::set_ItemsSource
  IL_001D: ldarg.0
  IL_001E: ldfld 0x04000E6F  // RuinaModStudio.Views.ProjectSearchWindow::Open
  IL_0023: ldc.i4.0
  IL_0024: callvirt 0x0A00015B  // Avalonia.Input.InputElement::set_IsEnabled
  IL_0029: ldarg.0
  IL_002A: ldfld 0x04000E6D  // RuinaModStudio.Views.ProjectSearchWindow::Summary
  IL_002F: ldstr 0x7001844A  // "支持 XML、本地化 TXT 和 C#，每行显示首个匹配。"
  IL_0034: callvirt 0x0A00010C  // Avalonia.Controls.TextBlock::set_Text
  IL_0039: ret
.end

.method 0x06000B0F RuinaModStudio.Views.ProjectSearchWindow::Search_Click
.header 0x3013 2 0x11000363
  IL_0000: ldloca.s 0
  IL_0002: call 0x0A00010F  // System.Runtime.CompilerServices.AsyncVoidMethodBuilder::Create
  IL_0007: stfld 0x04000E72  // <Search_Click>d__8::<>t__builder
  IL_000C: ldloca.s 0
  IL_000E: ldarg.0
  IL_000F: stfld 0x04000E73  // <Search_Click>d__8::<>4__this
  IL_0014: ldloca.s 0
  IL_0016: ldc.i4.m1
  IL_0017: stfld 0x04000E71  // <Search_Click>d__8::<>1__state
  IL_001C: ldloca.s 0
  IL_001E: ldflda 0x04000E72  // <Search_Click>d__8::<>t__builder
  IL_0023: ldloca.s 0
  IL_0025: call 0x2B000476  // System.Runtime.CompilerServices.AsyncVoidMethodBuilder::Start
  IL_002A: ret
.end

.method 0x06000B10 RuinaModStudio.Views.ProjectSearchWindow::Stop_Click
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04000E65  // RuinaModStudio.Views.ProjectSearchWindow::_search
  IL_0006: dup
  IL_0007: brtrue.s IL_000C
  IL_0009: pop
  IL_000A: br.s IL_0011
  IL_000C: call 0x0A0002F0  // System.Threading.CancellationTokenSource::Cancel
  IL_0011: ldarg.0
  IL_0012: ldfld 0x04000E6D  // RuinaModStudio.Views.ProjectSearchWindow::Summary
  IL_0017: ldstr 0x70018486  // "已停止搜索。"
  IL_001C: callvirt 0x0A00010C  // Avalonia.Controls.TextBlock::set_Text
  IL_0021: ldarg.0
  IL_0022: ldfld 0x04000E68  // RuinaModStudio.Views.ProjectSearchWindow::QueryText
  IL_0027: ldc.i4.0
  IL_0028: ldc.i4.0
  IL_0029: callvirt 0x0A000115  // Avalonia.Input.InputElement::Focus
  IL_002E: pop
  IL_002F: ret
.end

.method 0x06000B11 RuinaModStudio.Views.ProjectSearchWindow::FocusResult
.header 0x3013 3 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04000E6E  // RuinaModStudio.Views.ProjectSearchWindow::Results
  IL_0006: ldarg.0
  IL_0007: ldfld 0x04000E6E  // RuinaModStudio.Views.ProjectSearchWindow::Results
  IL_000C: callvirt 0x0A000191  // Avalonia.Controls.Primitives.SelectingItemsControl::get_SelectedIndex
  IL_0011: callvirt 0x0A000332  // Avalonia.Controls.ItemsControl::ScrollIntoView
  IL_0016: ldarg.0
  IL_0017: ldfld 0x04000E6E  // RuinaModStudio.Views.ProjectSearchWindow::Results
  IL_001C: callvirt 0x0A0007E2  // Avalonia.Layout.Layoutable::UpdateLayout
  IL_0021: ldarg.0
  IL_0022: ldfld 0x04000E6E  // RuinaModStudio.Views.ProjectSearchWindow::Results
  IL_0027: ldarg.0
  IL_0028: ldfld 0x04000E6E  // RuinaModStudio.Views.ProjectSearchWindow::Results
  IL_002D: callvirt 0x0A000191  // Avalonia.Controls.Primitives.SelectingItemsControl::get_SelectedIndex
  IL_0032: callvirt 0x0A0006A3  // Avalonia.Controls.ItemsControl::ContainerFromIndex
  IL_0037: dup
  IL_0038: brtrue.s IL_003E
  IL_003A: pop
  IL_003B: ldc.i4.1
  IL_003C: br.s IL_0048
  IL_003E: ldc.i4.0
  IL_003F: ldc.i4.0
  IL_0040: call 0x0A000115  // Avalonia.Input.InputElement::Focus
  IL_0045: ldc.i4.0
  IL_0046: ceq
  IL_0048: brfalse.s IL_0058
  IL_004A: ldarg.0
  IL_004B: ldfld 0x04000E6E  // RuinaModStudio.Views.ProjectSearchWindow::Results
  IL_0050: ldc.i4.0
  IL_0051: ldc.i4.0
  IL_0052: callvirt 0x0A000115  // Avalonia.Input.InputElement::Focus
  IL_0057: pop
  IL_0058: ret
.end

.method 0x06000B12 RuinaModStudio.Views.ProjectSearchWindow::Query_KeyDown
.header 0x2 8 0x0
  IL_0000: ldarg.2
  IL_0001: callvirt 0x0A0001D1  // Avalonia.Input.KeyEventArgs::get_Key
  IL_0006: ldc.i4.s 26
  IL_0008: bne.un.s IL_0020
  IL_000A: ldarg.0
  IL_000B: ldfld 0x04000E6E  // RuinaModStudio.Views.ProjectSearchWindow::Results
  IL_0010: callvirt 0x0A000191  // Avalonia.Controls.Primitives.SelectingItemsControl::get_SelectedIndex
  IL_0015: ldc.i4.0
  IL_0016: blt.s IL_0020
  IL_0018: ldarg.0
  IL_0019: call 0x06000B11  // RuinaModStudio.Views.ProjectSearchWindow::FocusResult
  IL_001E: br.s IL_0034
  IL_0020: ldarg.2
  IL_0021: callvirt 0x0A0001D1  // Avalonia.Input.KeyEventArgs::get_Key
  IL_0026: ldc.i4.6
  IL_0027: bne.un.s IL_0033
  IL_0029: ldarg.0
  IL_002A: ldarg.1
  IL_002B: ldarg.2
  IL_002C: call 0x06000B0F  // RuinaModStudio.Views.ProjectSearchWindow::Search_Click
  IL_0031: br.s IL_0034
  IL_0033: ret
  IL_0034: ldarg.2
  IL_0035: ldc.i4.1
  IL_0036: callvirt 0x0A0001D2  // Avalonia.Interactivity.RoutedEventArgs::set_Handled
  IL_003B: ret
.end

.method 0x06000B13 RuinaModStudio.Views.ProjectSearchWindow::Results_KeyDown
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
  IL_0012: ldarg.1
  IL_0013: ldarg.2
  IL_0014: call 0x06000B16  // RuinaModStudio.Views.ProjectSearchWindow::Open_Click
  IL_0019: ret
.end

.method 0x06000B14 RuinaModStudio.Views.ProjectSearchWindow::Results_DoubleTapped
.header 0x3013 2 0x11000364
  IL_0000: ldarg.2
  IL_0001: callvirt 0x0A000766  // Avalonia.Interactivity.RoutedEventArgs::get_Source
  IL_0006: isinst 0x0100002C  // Avalonia.StyledElement
  IL_000B: stloc.1
  IL_000C: ldloc.1
  IL_000D: brfalse.s IL_0025
  IL_000F: ldloc.1
  IL_0010: callvirt 0x0A0001D6  // Avalonia.StyledElement::get_DataContext
  IL_0015: isinst 0x020003D5  // RuinaModStudio.Services.ProjectSearchHit
  IL_001A: stloc.0
  IL_001B: ldloc.0
  IL_001C: brfalse.s IL_0025
  IL_001E: ldarg.0
  IL_001F: ldloc.0
  IL_0020: call 0x0A000160  // Avalonia.Controls.Window::Close
  IL_0025: ret
.end

.method 0x06000B15 RuinaModStudio.Views.ProjectSearchWindow::Results_SelectionChanged
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04000E6F  // RuinaModStudio.Views.ProjectSearchWindow::Open
  IL_0006: ldarg.0
  IL_0007: ldfld 0x04000E6E  // RuinaModStudio.Views.ProjectSearchWindow::Results
  IL_000C: callvirt 0x0A000190  // Avalonia.Controls.Primitives.SelectingItemsControl::get_SelectedItem
  IL_0011: isinst 0x020003D5  // RuinaModStudio.Services.ProjectSearchHit
  IL_0016: ldnull
  IL_0017: cgt.un
  IL_0019: callvirt 0x0A00015B  // Avalonia.Input.InputElement::set_IsEnabled
  IL_001E: ret
.end

.method 0x06000B16 RuinaModStudio.Views.ProjectSearchWindow::Open_Click
.header 0x3013 2 0x11000365
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04000E6E  // RuinaModStudio.Views.ProjectSearchWindow::Results
  IL_0006: callvirt 0x0A000190  // Avalonia.Controls.Primitives.SelectingItemsControl::get_SelectedItem
  IL_000B: isinst 0x020003D5  // RuinaModStudio.Services.ProjectSearchHit
  IL_0010: stloc.0
  IL_0011: ldloc.0
  IL_0012: brfalse.s IL_001B
  IL_0014: ldarg.0
  IL_0015: ldloc.0
  IL_0016: call 0x0A000160  // Avalonia.Controls.Window::Close
  IL_001B: ret
.end

.method 0x06000B18 RuinaModStudio.Views.ProjectSearchWindow::InitializeComponent
.header 0x3013 3 0x11000018
  IL_0000: ldarg.1
  IL_0001: brfalse.s IL_0009
  IL_0003: ldarg.0
  IL_0004: call 0x06000B1F  // RuinaModStudio.Views.ProjectSearchWindow::!XamlIlPopulateTrampoline
  IL_0009: ldarg.0
  IL_000A: call 0x0A000112  // Avalonia.Controls.NameScopeExtensions::FindNameScope
  IL_000F: stloc.0
  IL_0010: ldarg.0
  IL_0011: ldloc.0
  IL_0012: brtrue.s IL_0017
  IL_0014: ldnull
  IL_0015: br.s IL_0022
  IL_0017: ldloc.0
  IL_0018: ldstr 0x70006CF7  // "ProjectTitle"
  IL_001D: call 0x2B000015  // Avalonia.Controls.NameScopeExtensions::Find
  IL_0022: stfld 0x04000E67  // RuinaModStudio.Views.ProjectSearchWindow::ProjectTitle
  IL_0027: ldarg.0
  IL_0028: ldloc.0
  IL_0029: brtrue.s IL_002E
  IL_002B: ldnull
  IL_002C: br.s IL_0039
  IL_002E: ldloc.0
  IL_002F: ldstr 0x70018494  // "QueryText"
  IL_0034: call 0x2B000012  // Avalonia.Controls.NameScopeExtensions::Find
  IL_0039: stfld 0x04000E68  // RuinaModStudio.Views.ProjectSearchWindow::QueryText
  IL_003E: ldarg.0
  IL_003F: ldloc.0
  IL_0040: brtrue.s IL_0045
  IL_0042: ldnull
  IL_0043: br.s IL_0050
  IL_0045: ldloc.0
  IL_0046: ldstr 0x700184A8  // "FileType"
  IL_004B: call 0x2B000021  // Avalonia.Controls.NameScopeExtensions::Find
  IL_0050: stfld 0x04000E69  // RuinaModStudio.Views.ProjectSearchWindow::FileType
  IL_0055: ldarg.0
  IL_0056: ldloc.0
  IL_0057: brtrue.s IL_005C
  IL_0059: ldnull
  IL_005A: br.s IL_0067
  IL_005C: ldloc.0
  IL_005D: ldstr 0x700184BA  // "MatchCase"
  IL_0062: call 0x2B000013  // Avalonia.Controls.NameScopeExtensions::Find
  IL_0067: stfld 0x04000E6A  // RuinaModStudio.Views.ProjectSearchWindow::MatchCase
  IL_006C: ldarg.0
  IL_006D: ldloc.0
  IL_006E: brtrue.s IL_0073
  IL_0070: ldnull
  IL_0071: br.s IL_007E
  IL_0073: ldloc.0
  IL_0074: ldstr 0x700184CE  // "Find"
  IL_0079: call 0x2B000016  // Avalonia.Controls.NameScopeExtensions::Find
  IL_007E: stfld 0x04000E6B  // RuinaModStudio.Views.ProjectSearchWindow::Find
  IL_0083: ldarg.0
  IL_0084: ldloc.0
  IL_0085: brtrue.s IL_008A
  IL_0087: ldnull
  IL_0088: br.s IL_0095
  IL_008A: ldloc.0
  IL_008B: ldstr 0x700184D8  // "Stop"
  IL_0090: call 0x2B000016  // Avalonia.Controls.NameScopeExtensions::Find
  IL_0095: stfld 0x04000E6C  // RuinaModStudio.Views.ProjectSearchWindow::Stop
  IL_009A: ldarg.0
  IL_009B: ldloc.0
  IL_009C: brtrue.s IL_00A1
  IL_009E: ldnull
  IL_009F: br.s IL_00AC
  IL_00A1: ldloc.0
  IL_00A2: ldstr 0x70001519  // "Summary"
  IL_00A7: call 0x2B000015  // Avalonia.Controls.NameScopeExtensions::Find
  IL_00AC: stfld 0x04000E6D  // RuinaModStudio.Views.ProjectSearchWindow::Summary
  IL_00B1: ldarg.0
  IL_00B2: ldloc.0
  IL_00B3: brtrue.s IL_00B8
  IL_00B5: ldnull
  IL_00B6: br.s IL_00C3
  IL_00B8: ldloc.0
  IL_00B9: ldstr 0x700184E2  // "Results"
  IL_00BE: call 0x2B000022  // Avalonia.Controls.NameScopeExtensions::Find
  IL_00C3: stfld 0x04000E6E  // RuinaModStudio.Views.ProjectSearchWindow::Results
  IL_00C8: ldarg.0
  IL_00C9: ldloc.0
  IL_00CA: brtrue.s IL_00CF
  IL_00CC: ldnull
  IL_00CD: br.s IL_00DA
  IL_00CF: ldloc.0
  IL_00D0: ldstr 0x700184F2  // "Open"
  IL_00D5: call 0x2B000016  // Avalonia.Controls.NameScopeExtensions::Find
  IL_00DA: stfld 0x04000E6F  // RuinaModStudio.Views.ProjectSearchWindow::Open
  IL_00DF: ret
.end

.method 0x06000B19 RuinaModStudio.Views.ProjectSearchWindow::<.ctor>b__6_0
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04000E68  // RuinaModStudio.Views.ProjectSearchWindow::QueryText
  IL_0006: ldc.i4.0
  IL_0007: ldc.i4.0
  IL_0008: callvirt 0x0A000115  // Avalonia.Input.InputElement::Focus
  IL_000D: pop
  IL_000E: ldarg.0
  IL_000F: ldfld 0x04000E68  // RuinaModStudio.Views.ProjectSearchWindow::QueryText
  IL_0014: callvirt 0x0A00048A  // Avalonia.Controls.TextBox::SelectAll
  IL_0019: ret
.end

.method 0x06000B1A RuinaModStudio.Views.ProjectSearchWindow::<.ctor>b__6_1
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04000E65  // RuinaModStudio.Views.ProjectSearchWindow::_search
  IL_0006: dup
  IL_0007: brtrue.s IL_000B
  IL_0009: pop
  IL_000A: ret
  IL_000B: call 0x0A0002F0  // System.Threading.CancellationTokenSource::Cancel
  IL_0010: ret
.end

.method 0x06000B1B RuinaModStudio.Views.ProjectSearchWindow::<.ctor>b__6_2
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x06000B0E  // RuinaModStudio.Views.ProjectSearchWindow::Reset
  IL_0006: ret
.end

.method 0x06000B1E RuinaModStudio.Views.ProjectSearchWindow::!XamlIlPopulate
.header 0x3013 16 0x11000366
  IL_0000: ldarg.0
  IL_0001: ldc.i4.1
  IL_0002: newarr 0x01000001  // System.Object
  IL_0007: dup
  IL_0008: ldc.i4.0
  IL_0009: ldsfld 0x04001725  // NamespaceInfo:/Views/ProjectSearchWindow.axaml::Singleton
  IL_000E: castclass 0x01000001  // System.Object
  IL_0013: stelem.ref
  IL_0014: ldstr 0x700184FC  // "avares://RuinaModStudio/Views/ProjectSearchWindow.axaml"
  IL_0019: newobj 0x0A0007E3  // ::.ctor
  IL_001E: stloc.0
  IL_001F: ldloc.0
  IL_0020: ldarg.1
  IL_0021: stfld 0x0A0007E4  // ::RootObject
  IL_0026: ldloc.0
  IL_0027: ldarg.1
  IL_0028: stfld 0x0A0007E5  // ::IntermediateRoot
  IL_002D: ldarg.1
  IL_002E: dup
  IL_002F: dup
  IL_0030: dup
  IL_0031: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_0036: stloc.1
  IL_0037: ldloc.0
  IL_0038: ldloc.1
  IL_0039: callvirt 0x0A0007E6  // ::PushParent
  IL_003E: ldloc.1
  IL_003F: dup
  IL_0040: ldstr 0x7001856C  // "项目全文搜索"
  IL_0045: callvirt 0x0A00011C  // Avalonia.Controls.Window::set_Title
  IL_004A: dup
  IL_004B: ldc.r8 0x1.a400000000000p+9
  IL_0054: callvirt 0x0A00011D  // Avalonia.Layout.Layoutable::set_Width
  IL_0059: dup
  IL_005A: ldc.r8 0x1.1300000000000p+9
  IL_0063: callvirt 0x0A00011E  // Avalonia.Layout.Layoutable::set_Height
  IL_0068: dup
  IL_0069: ldc.r8 0x1.4a00000000000p+9
  IL_0072: callvirt 0x0A00011F  // Avalonia.Layout.Layoutable::set_MinWidth
  IL_0077: dup
  IL_0078: ldc.r8 0x1.6800000000000p+8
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
  IL_009F: stfld 0x0A0007E7  // ::ProvideTargetProperty
  IL_00A4: callvirt 0x0A00008B  // Avalonia.Markup.Xaml.MarkupExtensions.DynamicResourceExtension::ProvideValue
  IL_00A9: ldloc.0
  IL_00AA: ldnull
  IL_00AB: stfld 0x0A0007E7  // ::ProvideTargetProperty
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
  IL_00D6: callvirt 0x0A0007E6  // ::PushParent
  IL_00DB: ldloc.3
  IL_00DC: dup
  IL_00DD: ldc.r8 0x1.4000000000000p+4
  IL_00E6: ldc.r8 0x1.4000000000000p+4
  IL_00EF: ldc.r8 0x1.4000000000000p+4
  IL_00F8: ldc.r8 0x1.4000000000000p+4
  IL_0101: newobj 0x0A000090  // Avalonia.Thickness::.ctor
  IL_0106: callvirt 0x0A000126  // Avalonia.Layout.Layoutable::set_Margin
  IL_010B: dup
  IL_010C: newobj 0x0A000127  // Avalonia.Controls.RowDefinitions::.ctor
  IL_0111: dup
  IL_0112: ldc.i4.5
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
  IL_014D: ldc.r8 0x0.0p+0
  IL_0156: ldc.i4.0
  IL_0157: newobj 0x0A000129  // Avalonia.Controls.GridLength::.ctor
  IL_015C: newobj 0x0A00012A  // Avalonia.Controls.RowDefinition::.ctor
  IL_0161: callvirt 0x0A00012B  // ::Add
  IL_0166: dup
  IL_0167: ldc.r8 0x1.0000000000000p+0
  IL_0170: ldc.i4.2
  IL_0171: newobj 0x0A000129  // Avalonia.Controls.GridLength::.ctor
  IL_0176: newobj 0x0A00012A  // Avalonia.Controls.RowDefinition::.ctor
  IL_017B: callvirt 0x0A00012B  // ::Add
  IL_0180: dup
  IL_0181: ldc.r8 0x0.0p+0
  IL_018A: ldc.i4.0
  IL_018B: newobj 0x0A000129  // Avalonia.Controls.GridLength::.ctor
  IL_0190: newobj 0x0A00012A  // Avalonia.Controls.RowDefinition::.ctor
  IL_0195: callvirt 0x0A00012B  // ::Add
  IL_019A: callvirt 0x0A00012C  // Avalonia.Controls.Grid::set_RowDefinitions
  IL_019F: dup
  IL_01A0: ldc.r8 0x1.8000000000000p+3
  IL_01A9: callvirt 0x0A00012D  // Avalonia.Controls.Grid::set_RowSpacing
  IL_01AE: dup
  IL_01AF: dup
  IL_01B0: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_01B5: newobj 0x0A000124  // Avalonia.Controls.Grid::.ctor
  IL_01BA: dup
  IL_01BB: stloc.s 4
  IL_01BD: dup
  IL_01BE: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_01C3: callvirt 0x0A000130  // ::Add
  IL_01C8: pop
  IL_01C9: ldloc.s 4
  IL_01CB: dup
  IL_01CC: dup
  IL_01CD: newobj 0x0A000140  // Avalonia.Controls.ColumnDefinitions::.ctor
  IL_01D2: dup
  IL_01D3: ldc.i4.2
  IL_01D4: callvirt 0x0A000141  // ::set_Capacity
  IL_01D9: dup
  IL_01DA: ldc.r8 0x0.0p+0
  IL_01E3: ldc.i4.0
  IL_01E4: newobj 0x0A000129  // Avalonia.Controls.GridLength::.ctor
  IL_01E9: newobj 0x0A000142  // Avalonia.Controls.ColumnDefinition::.ctor
  IL_01EE: callvirt 0x0A000143  // ::Add
  IL_01F3: dup
  IL_01F4: ldc.r8 0x1.0000000000000p+0
  IL_01FD: ldc.i4.2
  IL_01FE: newobj 0x0A000129  // Avalonia.Controls.GridLength::.ctor
  IL_0203: newobj 0x0A000142  // Avalonia.Controls.ColumnDefinition::.ctor
  IL_0208: callvirt 0x0A000143  // ::Add
  IL_020D: callvirt 0x0A000144  // Avalonia.Controls.Grid::set_ColumnDefinitions
  IL_0212: dup
  IL_0213: ldc.r8 0x1.c000000000000p+3
  IL_021C: callvirt 0x0A000145  // Avalonia.Controls.Grid::set_ColumnSpacing
  IL_0221: dup
  IL_0222: dup
  IL_0223: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_0228: newobj 0x0A000132  // Avalonia.Controls.TextBlock::.ctor
  IL_022D: dup
  IL_022E: stloc.s 5
  IL_0230: dup
  IL_0231: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_0236: callvirt 0x0A000130  // ::Add
  IL_023B: pop
  IL_023C: ldloc.s 5
  IL_023E: dup
  IL_023F: dup
  IL_0240: ldstr 0x7001856C  // "项目全文搜索"
  IL_0245: callvirt 0x0A00010C  // Avalonia.Controls.TextBlock::set_Text
  IL_024A: dup
  IL_024B: ldc.r8 0x1.4000000000000p+4
  IL_0254: callvirt 0x0A000133  // Avalonia.Controls.TextBlock::set_FontSize
  IL_0259: ldc.i4 600
  IL_025E: callvirt 0x0A000134  // Avalonia.Controls.TextBlock::set_FontWeight
  IL_0263: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_0268: dup
  IL_0269: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_026E: newobj 0x0A000132  // Avalonia.Controls.TextBlock::.ctor
  IL_0273: dup
  IL_0274: stloc.s 6
  IL_0276: dup
  IL_0277: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_027C: callvirt 0x0A000130  // ::Add
  IL_0281: pop
  IL_0282: ldloc.s 6
  IL_0284: dup
  IL_0285: dup
  IL_0286: dup
  IL_0287: ldstr 0x70006CF7  // "ProjectTitle"
  IL_028C: callvirt 0x0A00013C  // Avalonia.StyledElement::set_Name
  IL_0291: stloc.s 7
  IL_0293: ldloc.0
  IL_0294: ldfld 0x0A0007E8  // ::AvaloniaNameScope
  IL_0299: ldstr 0x70006CF7  // "ProjectTitle"
  IL_029E: ldloc.s 7
  IL_02A0: callvirt 0x0A00013E  // Avalonia.Controls.INameScope::Register
  IL_02A5: dup
  IL_02A6: ldc.i4.1
  IL_02A7: call 0x0A000146  // Avalonia.Controls.Grid::SetColumn
  IL_02AC: dup
  IL_02AD: callvirt 0x0A000137  // Avalonia.StyledElement::get_Classes
  IL_02B2: ldstr 0x700006A6  // "muted"
  IL_02B7: callvirt 0x0A000138  // Avalonia.Controls.Classes::Add
  IL_02BC: dup
  IL_02BD: ldc.i4.2
  IL_02BE: callvirt 0x0A0001C0  // Avalonia.Layout.Layoutable::set_VerticalAlignment
  IL_02C3: call 0x0A0001CC  // Avalonia.Media.TextTrimming::get_CharacterEllipsis
  IL_02C8: callvirt 0x0A0001CD  // Avalonia.Controls.TextBlock::set_TextTrimming
  IL_02CD: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_02D2: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_02D7: dup
  IL_02D8: dup
  IL_02D9: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_02DE: newobj 0x0A000124  // Avalonia.Controls.Grid::.ctor
  IL_02E3: dup
  IL_02E4: stloc.s 8
  IL_02E6: dup
  IL_02E7: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_02EC: callvirt 0x0A000130  // ::Add
  IL_02F1: pop
  IL_02F2: ldloc.s 8
  IL_02F4: dup
  IL_02F5: dup
  IL_02F6: ldc.i4.1
  IL_02F7: call 0x0A00013A  // Avalonia.Controls.Grid::SetRow
  IL_02FC: dup
  IL_02FD: newobj 0x0A000140  // Avalonia.Controls.ColumnDefinitions::.ctor
  IL_0302: dup
  IL_0303: ldc.i4.4
  IL_0304: callvirt 0x0A000141  // ::set_Capacity
  IL_0309: dup
  IL_030A: ldc.r8 0x1.0000000000000p+0
  IL_0313: ldc.i4.2
  IL_0314: newobj 0x0A000129  // Avalonia.Controls.GridLength::.ctor
  IL_0319: newobj 0x0A000142  // Avalonia.Controls.ColumnDefinition::.ctor
  IL_031E: callvirt 0x0A000143  // ::Add
  IL_0323: dup
  IL_0324: ldc.r8 0x0.0p+0
  IL_032D: ldc.i4.0
  IL_032E: newobj 0x0A000129  // Avalonia.Controls.GridLength::.ctor
  IL_0333: newobj 0x0A000142  // Avalonia.Controls.ColumnDefinition::.ctor
  IL_0338: callvirt 0x0A000143  // ::Add
  IL_033D: dup
  IL_033E: ldc.r8 0x0.0p+0
  IL_0347: ldc.i4.0
  IL_0348: newobj 0x0A000129  // Avalonia.Controls.GridLength::.ctor
  IL_034D: newobj 0x0A000142  // Avalonia.Controls.ColumnDefinition::.ctor
  IL_0352: callvirt 0x0A000143  // ::Add
  IL_0357: dup
  IL_0358: ldc.r8 0x0.0p+0
  IL_0361: ldc.i4.0
  IL_0362: newobj 0x0A000129  // Avalonia.Controls.GridLength::.ctor
  IL_0367: newobj 0x0A000142  // Avalonia.Controls.ColumnDefinition::.ctor
  IL_036C: callvirt 0x0A000143  // ::Add
  IL_0371: callvirt 0x0A000144  // Avalonia.Controls.Grid::set_ColumnDefinitions
  IL_0376: dup
  IL_0377: ldc.r8 0x1.4000000000000p+3
  IL_0380: callvirt 0x0A000145  // Avalonia.Controls.Grid::set_ColumnSpacing
  IL_0385: dup
  IL_0386: dup
  IL_0387: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_038C: newobj 0x0A00013B  // Avalonia.Controls.TextBox::.ctor
  IL_0391: dup
  IL_0392: stloc.s 9
  IL_0394: dup
  IL_0395: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_039A: callvirt 0x0A000130  // ::Add
  IL_039F: pop
  IL_03A0: ldloc.s 9
  IL_03A2: dup
  IL_03A3: dup
  IL_03A4: dup
  IL_03A5: ldstr 0x70018494  // "QueryText"
  IL_03AA: callvirt 0x0A00013C  // Avalonia.StyledElement::set_Name
  IL_03AF: stloc.s 7
  IL_03B1: ldloc.0
  IL_03B2: ldfld 0x0A0007E8  // ::AvaloniaNameScope
  IL_03B7: ldstr 0x70018494  // "QueryText"
  IL_03BC: ldloc.s 7
  IL_03BE: callvirt 0x0A00013E  // Avalonia.Controls.INameScope::Register
  IL_03C3: dup
  IL_03C4: ldstr 0x7001857A  // "输入名称、ID、标签或脚本"
  IL_03C9: callvirt 0x0A00013F  // Avalonia.Controls.TextBox::set_PlaceholderText
  IL_03CE: ldloc.s 10
  IL_03D0: ldfld 0x0A0001A7  // Avalonia.Input.InputElement::KeyDownEvent
  IL_03D5: ldloc.0
  IL_03D6: ldfld 0x0A0007E4  // ::RootObject
  IL_03DB: ldftn 0x06000B12  // RuinaModStudio.Views.ProjectSearchWindow::Query_KeyDown
  IL_03E1: newobj 0x0A0001A8  // ::.ctor
  IL_03E6: ldc.i4.5
  IL_03E7: ldc.i4.0
  IL_03E8: callvirt 0x2B00001D  // Avalonia.Interactivity.Interactive::AddHandler
  IL_03ED: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_03F2: dup
  IL_03F3: dup
  IL_03F4: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_03F9: newobj 0x0A0001C1  // Avalonia.Controls.ComboBox::.ctor
  IL_03FE: dup
  IL_03FF: stloc.s 11
  IL_0401: dup
  IL_0402: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_0407: callvirt 0x0A000130  // ::Add
  IL_040C: pop
  IL_040D: ldloc.s 11
  IL_040F: dup
  IL_0410: dup
  IL_0411: dup
  IL_0412: ldstr 0x700184A8  // "FileType"
  IL_0417: callvirt 0x0A00013C  // Avalonia.StyledElement::set_Name
  IL_041C: stloc.s 7
  IL_041E: ldloc.0
  IL_041F: ldfld 0x0A0007E8  // ::AvaloniaNameScope
  IL_0424: ldstr 0x700184A8  // "FileType"
  IL_0429: ldloc.s 7
  IL_042B: callvirt 0x0A00013E  // Avalonia.Controls.INameScope::Register
  IL_0430: dup
  IL_0431: ldc.i4.1
  IL_0432: call 0x0A000146  // Avalonia.Controls.Grid::SetColumn
  IL_0437: dup
  IL_0438: ldc.i4.0
  IL_0439: callvirt 0x0A000187  // Avalonia.Controls.Primitives.SelectingItemsControl::set_SelectedIndex
  IL_043E: dup
  IL_043F: ldc.r8 0x1.0000000000000p+7
  IL_0448: callvirt 0x0A00011F  // Avalonia.Layout.Layoutable::set_MinWidth
  IL_044D: dup
  IL_044E: ldc.i4.0
  IL_044F: callvirt 0x0A0001C0  // Avalonia.Layout.Layoutable::set_VerticalAlignment
  IL_0454: dup
  IL_0455: ldstr 0x70018596  // "限制文件类型"
  IL_045A: call 0x0A00014B  // Avalonia.Controls.ToolTip::SetTip
  IL_045F: dup
  IL_0460: dup
  IL_0461: callvirt 0x0A0001A2  // Avalonia.Controls.ItemsControl::get_Items
  IL_0466: newobj 0x0A00022D  // Avalonia.Controls.ComboBoxItem::.ctor
  IL_046B: dup
  IL_046C: stloc.s 12
  IL_046E: dup
  IL_046F: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_0474: callvirt 0x0A0001A4  // Avalonia.Controls.ItemCollection::Add
  IL_0479: pop
  IL_047A: pop
  IL_047B: ldloc.s 12
  IL_047D: dup
  IL_047E: ldstr 0x70003936  // "全部类型"
  IL_0483: callvirt 0x0A000125  // Avalonia.Controls.ContentControl::set_Content
  IL_0488: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_048D: dup
  IL_048E: dup
  IL_048F: callvirt 0x0A0001A2  // Avalonia.Controls.ItemsControl::get_Items
  IL_0494: newobj 0x0A00022D  // Avalonia.Controls.ComboBoxItem::.ctor
  IL_0499: dup
  IL_049A: stloc.s 13
  IL_049C: dup
  IL_049D: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_04A2: callvirt 0x0A0001A4  // Avalonia.Controls.ItemCollection::Add
  IL_04A7: pop
  IL_04A8: pop
  IL_04A9: ldloc.s 13
  IL_04AB: dup
  IL_04AC: ldstr 0x70003BD0  // "XML"
  IL_04B1: callvirt 0x0A000125  // Avalonia.Controls.ContentControl::set_Content
  IL_04B6: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_04BB: dup
  IL_04BC: dup
  IL_04BD: callvirt 0x0A0001A2  // Avalonia.Controls.ItemsControl::get_Items
  IL_04C2: newobj 0x0A00022D  // Avalonia.Controls.ComboBoxItem::.ctor
  IL_04C7: dup
  IL_04C8: stloc.s 14
  IL_04CA: dup
  IL_04CB: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_04D0: callvirt 0x0A0001A4  // Avalonia.Controls.ItemCollection::Add
  IL_04D5: pop
  IL_04D6: pop
  IL_04D7: ldloc.s 14
  IL_04D9: dup
  IL_04DA: ldstr 0x700185A4  // "本地化 TXT"
  IL_04DF: callvirt 0x0A000125  // Avalonia.Controls.ContentControl::set_Content
  IL_04E4: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_04E9: dup
  IL_04EA: callvirt 0x0A0001A2  // Avalonia.Controls.ItemsControl::get_Items
  IL_04EF: newobj 0x0A00022D  // Avalonia.Controls.ComboBoxItem::.ctor
  IL_04F4: dup
  IL_04F5: stloc.s 15
  IL_04F7: dup
  IL_04F8: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_04FD: callvirt 0x0A0001A4  // Avalonia.Controls.ItemCollection::Add
  IL_0502: pop
  IL_0503: pop
  IL_0504: ldloc.s 15
  IL_0506: dup
  IL_0507: ldstr 0x70003BD8  // "C#"
  IL_050C: callvirt 0x0A000125  // Avalonia.Controls.ContentControl::set_Content
  IL_0511: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_0516: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_051B: dup
  IL_051C: dup
  IL_051D: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_0522: newobj 0x0A00014A  // Avalonia.Controls.CheckBox::.ctor
  IL_0527: dup
  IL_0528: stloc.s 16
  IL_052A: dup
  IL_052B: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_0530: callvirt 0x0A000130  // ::Add
  IL_0535: pop
  IL_0536: ldloc.s 16
  IL_0538: dup
  IL_0539: dup
  IL_053A: dup
  IL_053B: ldstr 0x700184BA  // "MatchCase"
  IL_0540: callvirt 0x0A00013C  // Avalonia.StyledElement::set_Name
  IL_0545: stloc.s 7
  IL_0547: ldloc.0
  IL_0548: ldfld 0x0A0007E8  // ::AvaloniaNameScope
  IL_054D: ldstr 0x700184BA  // "MatchCase"
  IL_0552: ldloc.s 7
  IL_0554: callvirt 0x0A00013E  // Avalonia.Controls.INameScope::Register
  IL_0559: dup
  IL_055A: ldc.i4.2
  IL_055B: call 0x0A000146  // Avalonia.Controls.Grid::SetColumn
  IL_0560: dup
  IL_0561: ldstr 0x700185B4  // "区分大小写"
  IL_0566: callvirt 0x0A000125  // Avalonia.Controls.ContentControl::set_Content
  IL_056B: ldc.i4.2
  IL_056C: callvirt 0x0A0001C0  // Avalonia.Layout.Layoutable::set_VerticalAlignment
  IL_0571: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_0576: dup
  IL_0577: dup
  IL_0578: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_057D: newobj 0x0A000154  // Avalonia.Controls.Button::.ctor
  IL_0582: dup
  IL_0583: stloc.s 17
  IL_0585: dup
  IL_0586: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_058B: callvirt 0x0A000130  // ::Add
  IL_0590: pop
  IL_0591: ldloc.s 17
  IL_0593: dup
  IL_0594: dup
  IL_0595: dup
  IL_0596: ldstr 0x700184CE  // "Find"
  IL_059B: callvirt 0x0A00013C  // Avalonia.StyledElement::set_Name
  IL_05A0: stloc.s 7
  IL_05A2: ldloc.0
  IL_05A3: ldfld 0x0A0007E8  // ::AvaloniaNameScope
  IL_05A8: ldstr 0x700184CE  // "Find"
  IL_05AD: ldloc.s 7
  IL_05AF: callvirt 0x0A00013E  // Avalonia.Controls.INameScope::Register
  IL_05B4: dup
  IL_05B5: ldc.i4.3
  IL_05B6: call 0x0A000146  // Avalonia.Controls.Grid::SetColumn
  IL_05BB: dup
  IL_05BC: callvirt 0x0A000137  // Avalonia.StyledElement::get_Classes
  IL_05C1: ldstr 0x7000068A  // "primary"
  IL_05C6: callvirt 0x0A000138  // Avalonia.Controls.Classes::Add
  IL_05CB: dup
  IL_05CC: ldstr 0x700185C0  // "搜索"
  IL_05D1: callvirt 0x0A000125  // Avalonia.Controls.ContentControl::set_Content
  IL_05D6: ldloc.s 18
  IL_05D8: ldfld 0x0A000156  // Avalonia.Controls.Button::ClickEvent
  IL_05DD: ldloc.0
  IL_05DE: ldfld 0x0A0007E4  // ::RootObject
  IL_05E3: ldftn 0x06000B0F  // RuinaModStudio.Views.ProjectSearchWindow::Search_Click
  IL_05E9: newobj 0x0A000157  // ::.ctor
  IL_05EE: ldc.i4.5
  IL_05EF: ldc.i4.0
  IL_05F0: callvirt 0x0A000158  // Avalonia.Interactivity.Interactive::AddHandler
  IL_05F5: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_05FA: dup
  IL_05FB: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_0600: newobj 0x0A000154  // Avalonia.Controls.Button::.ctor
  IL_0605: dup
  IL_0606: stloc.s 19
  IL_0608: dup
  IL_0609: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_060E: callvirt 0x0A000130  // ::Add
  IL_0613: pop
  IL_0614: ldloc.s 19
  IL_0616: dup
  IL_0617: dup
  IL_0618: dup
  IL_0619: ldstr 0x700184D8  // "Stop"
  IL_061E: callvirt 0x0A00013C  // Avalonia.StyledElement::set_Name
  IL_0623: stloc.s 7
  IL_0625: ldloc.0
  IL_0626: ldfld 0x0A0007E8  // ::AvaloniaNameScope
  IL_062B: ldstr 0x700184D8  // "Stop"
  IL_0630: ldloc.s 7
  IL_0632: callvirt 0x0A00013E  // Avalonia.Controls.INameScope::Register
  IL_0637: dup
  IL_0638: ldc.i4.3
  IL_0639: call 0x0A000146  // Avalonia.Controls.Grid::SetColumn
  IL_063E: dup
  IL_063F: ldstr 0x70011F97  // "停止"
  IL_0644: callvirt 0x0A000125  // Avalonia.Controls.ContentControl::set_Content
  IL_0649: dup
  IL_064A: ldloc.s 18
  IL_064C: ldfld 0x0A000156  // Avalonia.Controls.Button::ClickEvent
  IL_0651: ldloc.0
  IL_0652: ldfld 0x0A0007E4  // ::RootObject
  IL_0657: ldftn 0x06000B10  // RuinaModStudio.Views.ProjectSearchWindow::Stop_Click
  IL_065D: newobj 0x0A000157  // ::.ctor
  IL_0662: ldc.i4.5
  IL_0663: ldc.i4.0
  IL_0664: callvirt 0x0A000158  // Avalonia.Interactivity.Interactive::AddHandler
  IL_0669: ldc.i4.0
  IL_066A: callvirt 0x0A00010D  // Avalonia.Visual::set_IsVisible
  IL_066F: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_0674: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_0679: dup
  IL_067A: dup
  IL_067B: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_0680: newobj 0x0A000132  // Avalonia.Controls.TextBlock::.ctor
  IL_0685: dup
  IL_0686: stloc.s 20
  IL_0688: dup
  IL_0689: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_068E: callvirt 0x0A000130  // ::Add
  IL_0693: pop
  IL_0694: ldloc.s 20
  IL_0696: dup
  IL_0697: dup
  IL_0698: ldc.i4.2
  IL_0699: call 0x0A00013A  // Avalonia.Controls.Grid::SetRow
  IL_069E: dup
  IL_069F: dup
  IL_06A0: ldstr 0x70001519  // "Summary"
  IL_06A5: callvirt 0x0A00013C  // Avalonia.StyledElement::set_Name
  IL_06AA: stloc.s 7
  IL_06AC: ldloc.0
  IL_06AD: ldfld 0x0A0007E8  // ::AvaloniaNameScope
  IL_06B2: ldstr 0x70001519  // "Summary"
  IL_06B7: ldloc.s 7
  IL_06B9: callvirt 0x0A00013E  // Avalonia.Controls.INameScope::Register
  IL_06BE: dup
  IL_06BF: callvirt 0x0A000137  // Avalonia.StyledElement::get_Classes
  IL_06C4: ldstr 0x700006A6  // "muted"
  IL_06C9: callvirt 0x0A000138  // Avalonia.Controls.Classes::Add
  IL_06CE: ldc.i4.1
  IL_06CF: callvirt 0x0A000136  // Avalonia.Controls.TextBlock::set_TextWrapping
  IL_06D4: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_06D9: dup
  IL_06DA: dup
  IL_06DB: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_06E0: newobj 0x0A0001C2  // Avalonia.Controls.ListBox::.ctor
  IL_06E5: dup
  IL_06E6: stloc.s 21
  IL_06E8: dup
  IL_06E9: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_06EE: callvirt 0x0A000130  // ::Add
  IL_06F3: pop
  IL_06F4: ldloc.s 21
  IL_06F6: dup
  IL_06F7: stloc.s 22
  IL_06F9: ldloc.0
  IL_06FA: ldloc.s 22
  IL_06FC: callvirt 0x0A0007E6  // ::PushParent
  IL_0701: ldloc.s 22
  IL_0703: dup
  IL_0704: dup
  IL_0705: ldstr 0x700184E2  // "Results"
  IL_070A: callvirt 0x0A00013C  // Avalonia.StyledElement::set_Name
  IL_070F: stloc.s 7
  IL_0711: ldloc.0
  IL_0712: ldfld 0x0A0007E8  // ::AvaloniaNameScope
  IL_0717: ldstr 0x700184E2  // "Results"
  IL_071C: ldloc.s 7
  IL_071E: callvirt 0x0A00013E  // Avalonia.Controls.INameScope::Register
  IL_0723: dup
  IL_0724: ldc.i4.1
  IL_0725: callvirt 0x0A0001A6  // Avalonia.Input.InputElement::set_Focusable
  IL_072A: dup
  IL_072B: ldc.i4.3
  IL_072C: call 0x0A00013A  // Avalonia.Controls.Grid::SetRow
  IL_0731: dup
  IL_0732: ldsfld 0x0A000091  // Avalonia.Controls.Primitives.TemplatedControl::BackgroundProperty
  IL_0737: ldstr 0x70000478  // "PanelBrush"
  IL_073C: newobj 0x0A000089  // Avalonia.Markup.Xaml.MarkupExtensions.DynamicResourceExtension::.ctor
  IL_0741: dup
  IL_0742: pop
  IL_0743: ldloc.0
  IL_0744: ldloc.0
  IL_0745: ldsfld 0x0A000091  // Avalonia.Controls.Primitives.TemplatedControl::BackgroundProperty
  IL_074A: stfld 0x0A0007E7  // ::ProvideTargetProperty
  IL_074F: callvirt 0x0A00008B  // Avalonia.Markup.Xaml.MarkupExtensions.DynamicResourceExtension::ProvideValue
  IL_0754: ldloc.0
  IL_0755: ldnull
  IL_0756: stfld 0x0A0007E7  // ::ProvideTargetProperty
  IL_075B: callvirt 0x0A000122  // Avalonia.AvaloniaObject::Bind
  IL_0760: pop
  IL_0761: dup
  IL_0762: ldsfld 0x0A000093  // Avalonia.Controls.Primitives.TemplatedControl::BorderBrushProperty
  IL_0767: ldstr 0x700004B6  // "PanelBorderBrush"
  IL_076C: newobj 0x0A000089  // Avalonia.Markup.Xaml.MarkupExtensions.DynamicResourceExtension::.ctor
  IL_0771: dup
  IL_0772: pop
  IL_0773: ldloc.0
  IL_0774: ldloc.0
  IL_0775: ldsfld 0x0A000093  // Avalonia.Controls.Primitives.TemplatedControl::BorderBrushProperty
  IL_077A: stfld 0x0A0007E7  // ::ProvideTargetProperty
  IL_077F: callvirt 0x0A00008B  // Avalonia.Markup.Xaml.MarkupExtensions.DynamicResourceExtension::ProvideValue
  IL_0784: ldloc.0
  IL_0785: ldnull
  IL_0786: stfld 0x0A0007E7  // ::ProvideTargetProperty
  IL_078B: callvirt 0x0A000122  // Avalonia.AvaloniaObject::Bind
  IL_0790: pop
  IL_0791: dup
  IL_0792: ldc.r8 0x1.0000000000000p+0
  IL_079B: ldc.r8 0x1.0000000000000p+0
  IL_07A4: ldc.r8 0x1.0000000000000p+0
  IL_07AD: ldc.r8 0x1.0000000000000p+0
  IL_07B6: newobj 0x0A000090  // Avalonia.Thickness::.ctor
  IL_07BB: callvirt 0x0A0001C6  // Avalonia.Controls.Primitives.TemplatedControl::set_BorderThickness
  IL_07C0: dup
  IL_07C1: ldc.r8 0x1.4000000000000p+3
  IL_07CA: ldc.r8 0x1.4000000000000p+3
  IL_07D3: ldc.r8 0x1.4000000000000p+3
  IL_07DC: ldc.r8 0x1.4000000000000p+3
  IL_07E5: newobj 0x0A000095  // Avalonia.CornerRadius::.ctor
  IL_07EA: callvirt 0x0A000230  // Avalonia.Controls.Primitives.TemplatedControl::set_CornerRadius
  IL_07EF: dup
  IL_07F0: ldc.i4.0
  IL_07F1: call 0x0A000231  // Avalonia.Controls.ScrollViewer::SetHorizontalScrollBarVisibility
  IL_07F6: dup
  IL_07F7: ldloc.s 22
  IL_07F9: ldfld 0x0A0007E9  // Avalonia.Input.InputElement::DoubleTappedEvent
  IL_07FE: ldloc.0
  IL_07FF: ldfld 0x0A0007E4  // ::RootObject
  IL_0804: ldftn 0x06000B14  // RuinaModStudio.Views.ProjectSearchWindow::Results_DoubleTapped
  IL_080A: newobj 0x0A000334  // ::.ctor
  IL_080F: ldc.i4.5
  IL_0810: ldc.i4.0
  IL_0811: callvirt 0x2B000477  // Avalonia.Interactivity.Interactive::AddHandler
  IL_0816: dup
  IL_0817: ldloc.s 22
  IL_0819: ldfld 0x0A0001C3  // Avalonia.Controls.Primitives.SelectingItemsControl::SelectionChangedEvent
  IL_081E: ldloc.0
  IL_081F: ldfld 0x0A0007E4  // ::RootObject
  IL_0824: ldftn 0x06000B15  // RuinaModStudio.Views.ProjectSearchWindow::Results_SelectionChanged
  IL_082A: newobj 0x0A0001C4  // ::.ctor
  IL_082F: ldc.i4.5
  IL_0830: ldc.i4.0
  IL_0831: callvirt 0x2B000025  // Avalonia.Interactivity.Interactive::AddHandler
  IL_0836: dup
  IL_0837: dup
  IL_0838: callvirt 0x0A0001BA  // Avalonia.StyledElement::get_Styles
  IL_083D: newobj 0x0A000082  // Avalonia.Styling.Style::.ctor
  IL_0842: dup
  IL_0843: dup
  IL_0844: ldnull
  IL_0845: ldtoken 0x01000051  // Avalonia.Controls.ListBoxItem
  IL_084A: call 0x0A000083  // System.Type::GetTypeFromHandle
  IL_084F: call 0x0A000084  // Avalonia.Styling.Selectors::OfType
  IL_0854: callvirt 0x0A000085  // Avalonia.Styling.Style::set_Selector
  IL_0859: newobj 0x0A000086  // Avalonia.Styling.Setter::.ctor
  IL_085E: dup
  IL_085F: dup
  IL_0860: ldsfld 0x0A00008F  // Avalonia.Controls.Primitives.TemplatedControl::PaddingProperty
  IL_0865: callvirt 0x0A000088  // Avalonia.Styling.Setter::set_Property
  IL_086A: ldc.r8 0x1.8000000000000p+3
  IL_0873: ldc.r8 0x1.0000000000000p+2
  IL_087C: ldc.r8 0x1.8000000000000p+3
  IL_0885: ldc.r8 0x1.0000000000000p+2
  IL_088E: newobj 0x0A000090  // Avalonia.Thickness::.ctor
  IL_0893: box 0x0100001F  // Avalonia.Thickness
  IL_0898: callvirt 0x0A00008C  // Avalonia.Styling.Setter::set_Value
  IL_089D: callvirt 0x0A00008E  // Avalonia.Styling.StyleBase::Add
  IL_08A2: callvirt 0x0A00007F  // Avalonia.Styling.Styles::Add
  IL_08A7: callvirt 0x0A0001BA  // Avalonia.StyledElement::get_Styles
  IL_08AC: newobj 0x0A000082  // Avalonia.Styling.Style::.ctor
  IL_08B1: dup
  IL_08B2: stloc.s 23
  IL_08B4: ldloc.0
  IL_08B5: ldloc.s 23
  IL_08B7: callvirt 0x0A0007E6  // ::PushParent
  IL_08BC: ldloc.s 23
  IL_08BE: dup
  IL_08BF: ldnull
  IL_08C0: ldtoken 0x01000051  // Avalonia.Controls.ListBoxItem
  IL_08C5: call 0x0A000083  // System.Type::GetTypeFromHandle
  IL_08CA: call 0x0A000084  // Avalonia.Styling.Selectors::OfType
  IL_08CF: ldstr 0x7000072E  // ":selected"
  IL_08D4: call 0x0A000096  // Avalonia.Styling.Selectors::Class
  IL_08D9: call 0x0A0000A0  // Avalonia.Styling.Selectors::Descendant
  IL_08DE: ldtoken 0x01000049  // Avalonia.Controls.TextBlock
  IL_08E3: call 0x0A000083  // System.Type::GetTypeFromHandle
  IL_08E8: call 0x0A000084  // Avalonia.Styling.Selectors::OfType
  IL_08ED: ldstr 0x700006A6  // "muted"
  IL_08F2: call 0x0A000096  // Avalonia.Styling.Selectors::Class
  IL_08F7: callvirt 0x0A000085  // Avalonia.Styling.Style::set_Selector
  IL_08FC: newobj 0x0A000086  // Avalonia.Styling.Setter::.ctor
  IL_0901: dup
  IL_0902: stloc.s 24
  IL_0904: ldloc.0
  IL_0905: ldloc.s 24
  IL_0907: callvirt 0x0A0007E6  // ::PushParent
  IL_090C: ldloc.s 24
  IL_090E: dup
  IL_090F: ldsfld 0x0A0000A1  // Avalonia.Controls.TextBlock::ForegroundProperty
  IL_0914: callvirt 0x0A000088  // Avalonia.Styling.Setter::set_Property
  IL_0919: ldstr 0x700004D8  // "TextPrimaryBrush"
  IL_091E: newobj 0x0A000089  // Avalonia.Markup.Xaml.MarkupExtensions.DynamicResourceExtension::.ctor
  IL_0923: dup
  IL_0924: pop
  IL_0925: ldloc.0
  IL_0926: ldloc.0
  IL_0927: call 0x06001B28  // CompiledAvaloniaXaml.XamlIlHelpers::_____
  IL_092C: stfld 0x0A0007E7  // ::ProvideTargetProperty
  IL_0931: callvirt 0x0A00008B  // Avalonia.Markup.Xaml.MarkupExtensions.DynamicResourceExtension::ProvideValue
  IL_0936: ldloc.0
  IL_0937: ldnull
  IL_0938: stfld 0x0A0007E7  // ::ProvideTargetProperty
  IL_093D: callvirt 0x0A00008C  // Avalonia.Styling.Setter::set_Value
  IL_0942: ldloc.0
  IL_0943: callvirt 0x0A0007EA  // ::PopParent
  IL_0948: callvirt 0x0A00008E  // Avalonia.Styling.StyleBase::Add
  IL_094D: ldloc.0
  IL_094E: callvirt 0x0A0007EA  // ::PopParent
  IL_0953: callvirt 0x0A00007F  // Avalonia.Styling.Styles::Add
  IL_0958: dup
  IL_0959: newobj 0x0A0001C7  // Avalonia.Markup.Xaml.Templates.DataTemplate::.ctor
  IL_095E: dup
  IL_095F: stloc.s 25
  IL_0961: ldloc.0
  IL_0962: ldloc.s 25
  IL_0964: callvirt 0x0A0007E6  // ::PushParent
  IL_0969: ldloc.s 25
  IL_096B: dup
  IL_096C: ldtoken 0x020003D5  // RuinaModStudio.Services.ProjectSearchHit
  IL_0971: call 0x0A000083  // System.Type::GetTypeFromHandle
  IL_0976: callvirt 0x0A0001C8  // Avalonia.Markup.Xaml.Templates.DataTemplate::set_DataType
  IL_097B: ldftn 0x06000B22  // ___________________________________::Build_1
  IL_0981: ldloc.0
  IL_0982: call 0x2B000026  // Avalonia.Markup.Xaml.XamlIl.Runtime.XamlIlRuntimeHelpers::DeferredTransformationFactoryV3
  IL_0987: callvirt 0x0A0001C9  // Avalonia.Markup.Xaml.Templates.DataTemplate::set_Content
  IL_098C: ldloc.0
  IL_098D: callvirt 0x0A0007EA  // ::PopParent
  IL_0992: callvirt 0x0A0001CA  // Avalonia.Controls.ItemsControl::set_ItemTemplate
  IL_0997: pop
  IL_0998: ldloc.0
  IL_0999: callvirt 0x0A0007EA  // ::PopParent
  IL_099E: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_09A3: dup
  IL_09A4: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_09A9: newobj 0x0A000124  // Avalonia.Controls.Grid::.ctor
  IL_09AE: dup
  IL_09AF: stloc.s 26
  IL_09B1: dup
  IL_09B2: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_09B7: callvirt 0x0A000130  // ::Add
  IL_09BC: pop
  IL_09BD: ldloc.s 26
  IL_09BF: dup
  IL_09C0: dup
  IL_09C1: ldc.i4.4
  IL_09C2: call 0x0A00013A  // Avalonia.Controls.Grid::SetRow
  IL_09C7: dup
  IL_09C8: newobj 0x0A000140  // Avalonia.Controls.ColumnDefinitions::.ctor
  IL_09CD: dup
  IL_09CE: ldc.i4.3
  IL_09CF: callvirt 0x0A000141  // ::set_Capacity
  IL_09D4: dup
  IL_09D5: ldc.r8 0x1.0000000000000p+0
  IL_09DE: ldc.i4.2
  IL_09DF: newobj 0x0A000129  // Avalonia.Controls.GridLength::.ctor
  IL_09E4: newobj 0x0A000142  // Avalonia.Controls.ColumnDefinition::.ctor
  IL_09E9: callvirt 0x0A000143  // ::Add
  IL_09EE: dup
  IL_09EF: ldc.r8 0x0.0p+0
  IL_09F8: ldc.i4.0
  IL_09F9: newobj 0x0A000129  // Avalonia.Controls.GridLength::.ctor
  IL_09FE: newobj 0x0A000142  // Avalonia.Controls.ColumnDefinition::.ctor
  IL_0A03: callvirt 0x0A000143  // ::Add
  IL_0A08: dup
  IL_0A09: ldc.r8 0x0.0p+0
  IL_0A12: ldc.i4.0
  IL_0A13: newobj 0x0A000129  // Avalonia.Controls.GridLength::.ctor
  IL_0A18: newobj 0x0A000142  // Avalonia.Controls.ColumnDefinition::.ctor
  IL_0A1D: callvirt 0x0A000143  // ::Add
  IL_0A22: callvirt 0x0A000144  // Avalonia.Controls.Grid::set_ColumnDefinitions
  IL_0A27: dup
  IL_0A28: ldc.r8 0x1.4000000000000p+3
  IL_0A31: callvirt 0x0A000145  // Avalonia.Controls.Grid::set_ColumnSpacing
  IL_0A36: dup
  IL_0A37: dup
  IL_0A38: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_0A3D: newobj 0x0A000132  // Avalonia.Controls.TextBlock::.ctor
  IL_0A42: dup
  IL_0A43: stloc.s 27
  IL_0A45: dup
  IL_0A46: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_0A4B: callvirt 0x0A000130  // ::Add
  IL_0A50: pop
  IL_0A51: ldloc.s 27
  IL_0A53: dup
  IL_0A54: dup
  IL_0A55: callvirt 0x0A000137  // Avalonia.StyledElement::get_Classes
  IL_0A5A: ldstr 0x700006A6  // "muted"
  IL_0A5F: callvirt 0x0A000138  // Avalonia.Controls.Classes::Add
  IL_0A64: dup
  IL_0A65: ldc.i4.2
  IL_0A66: callvirt 0x0A0001C0  // Avalonia.Layout.Layoutable::set_VerticalAlignment
  IL_0A6B: dup
  IL_0A6C: ldc.i4.1
  IL_0A6D: callvirt 0x0A000136  // Avalonia.Controls.TextBlock::set_TextWrapping
  IL_0A72: ldstr 0x700185C6  // "仅搜索已保存的文件。双击结果或按 Enter 跳转。"
  IL_0A77: callvirt 0x0A00010C  // Avalonia.Controls.TextBlock::set_Text
  IL_0A7C: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_0A81: dup
  IL_0A82: dup
  IL_0A83: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_0A88: newobj 0x0A000154  // Avalonia.Controls.Button::.ctor
  IL_0A8D: dup
  IL_0A8E: stloc.s 28
  IL_0A90: dup
  IL_0A91: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_0A96: callvirt 0x0A000130  // ::Add
  IL_0A9B: pop
  IL_0A9C: ldloc.s 28
  IL_0A9E: dup
  IL_0A9F: dup
  IL_0AA0: ldc.i4.1
  IL_0AA1: call 0x0A000146  // Avalonia.Controls.Grid::SetColumn
  IL_0AA6: dup
  IL_0AA7: ldstr 0x700035D0  // "关闭"
  IL_0AAC: callvirt 0x0A000125  // Avalonia.Controls.ContentControl::set_Content
  IL_0AB1: dup
  IL_0AB2: ldc.i4.1
  IL_0AB3: callvirt 0x0A000155  // Avalonia.Controls.Button::set_IsCancel
  IL_0AB8: ldloc.s 18
  IL_0ABA: ldfld 0x0A000156  // Avalonia.Controls.Button::ClickEvent
  IL_0ABF: ldloc.0
  IL_0AC0: ldfld 0x0A0007E4  // ::RootObject
  IL_0AC5: ldftn 0x06000B17  // RuinaModStudio.Views.ProjectSearchWindow::Close_Click
  IL_0ACB: newobj 0x0A000157  // ::.ctor
  IL_0AD0: ldc.i4.5
  IL_0AD1: ldc.i4.0
  IL_0AD2: callvirt 0x0A000158  // Avalonia.Interactivity.Interactive::AddHandler
  IL_0AD7: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_0ADC: dup
  IL_0ADD: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_0AE2: newobj 0x0A000154  // Avalonia.Controls.Button::.ctor
  IL_0AE7: dup
  IL_0AE8: stloc.s 29
  IL_0AEA: dup
  IL_0AEB: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_0AF0: callvirt 0x0A000130  // ::Add
  IL_0AF5: pop
  IL_0AF6: ldloc.s 29
  IL_0AF8: dup
  IL_0AF9: dup
  IL_0AFA: ldc.i4.2
  IL_0AFB: call 0x0A000146  // Avalonia.Controls.Grid::SetColumn
  IL_0B00: dup
  IL_0B01: dup
  IL_0B02: ldstr 0x700184F2  // "Open"
  IL_0B07: callvirt 0x0A00013C  // Avalonia.StyledElement::set_Name
  IL_0B0C: stloc.s 7
  IL_0B0E: ldloc.0
  IL_0B0F: ldfld 0x0A0007E8  // ::AvaloniaNameScope
  IL_0B14: ldstr 0x700184F2  // "Open"
  IL_0B19: ldloc.s 7
  IL_0B1B: callvirt 0x0A00013E  // Avalonia.Controls.INameScope::Register
  IL_0B20: dup
  IL_0B21: callvirt 0x0A000137  // Avalonia.StyledElement::get_Classes
  IL_0B26: ldstr 0x7000068A  // "primary"
  IL_0B2B: callvirt 0x0A000138  // Avalonia.Controls.Classes::Add
  IL_0B30: dup
  IL_0B31: ldstr 0x700185FC  // "打开结果"
  IL_0B36: callvirt 0x0A000125  // Avalonia.Controls.ContentControl::set_Content
  IL_0B3B: dup
  IL_0B3C: ldc.i4.0
  IL_0B3D: callvirt 0x0A00015B  // Avalonia.Input.InputElement::set_IsEnabled
  IL_0B42: ldloc.s 18
  IL_0B44: ldfld 0x0A000156  // Avalonia.Controls.Button::ClickEvent
  IL_0B49: ldloc.0
  IL_0B4A: ldfld 0x0A0007E4  // ::RootObject
  IL_0B4F: ldftn 0x06000B16  // RuinaModStudio.Views.ProjectSearchWindow::Open_Click
  IL_0B55: newobj 0x0A000157  // ::.ctor
  IL_0B5A: ldc.i4.5
  IL_0B5B: ldc.i4.0
  IL_0B5C: callvirt 0x0A000158  // Avalonia.Interactivity.Interactive::AddHandler
  IL_0B61: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_0B66: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_0B6B: ldloc.0
  IL_0B6C: callvirt 0x0A0007EA  // ::PopParent
  IL_0B71: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_0B76: ldloc.0
  IL_0B77: callvirt 0x0A0007EA  // ::PopParent
  IL_0B7C: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_0B81: isinst 0x0100002C  // Avalonia.StyledElement
  IL_0B86: dup
  IL_0B87: stloc.s 30
  IL_0B89: brfalse IL_0B9B
  IL_0B8E: ldloc.s 30
  IL_0B90: ldloc.0
  IL_0B91: ldfld 0x0A0007E8  // ::AvaloniaNameScope
  IL_0B96: call 0x0A0000AA  // Avalonia.Controls.NameScope::SetNameScope
  IL_0B9B: ldloc.0
  IL_0B9C: ldfld 0x0A0007E8  // ::AvaloniaNameScope
  IL_0BA1: callvirt 0x0A0000AB  // Avalonia.Controls.INameScope::Complete
  IL_0BA6: ret
.end

.method 0x06000B1F RuinaModStudio.Views.ProjectSearchWindow::!XamlIlPopulateTrampoline
.header 0x2 8 0x0
  IL_0000: ldsfld 0x04000E70  // RuinaModStudio.Views.ProjectSearchWindow::!XamlIlPopulateOverride
  IL_0005: brfalse IL_0016
  IL_000A: ldsfld 0x04000E70  // RuinaModStudio.Views.ProjectSearchWindow::!XamlIlPopulateOverride
  IL_000F: ldarg.0
  IL_0010: call 0x0A0000AC  // ::Invoke
  IL_0015: ret
  IL_0016: nop
  IL_0017: ldnull
  IL_0018: call 0x0A000080  // Avalonia.Markup.Xaml.XamlIl.Runtime.XamlIlRuntimeHelpers::CreateRootServiceProviderV3
  IL_001D: ldarg.0
  IL_001E: call 0x06000B1E  // RuinaModStudio.Views.ProjectSearchWindow::!XamlIlPopulate
  IL_0023: ret
.end

.method 0x06000B20 <Search_Click>d__8::MoveNext
.header 0x301b 3 0x11000367
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04000E71  // <Search_Click>d__8::<>1__state
  IL_0006: stloc.0
  IL_0007: ldarg.0
  IL_0008: ldfld 0x04000E73  // <Search_Click>d__8::<>4__this
  IL_000D: stloc.1
  IL_000E: ldloc.0
  IL_000F: brfalse.s IL_002F
  IL_0011: ldloc.1
  IL_0012: ldfld 0x04000E66  // RuinaModStudio.Views.ProjectSearchWindow::_project
  IL_0017: brtrue.s IL_001E
  IL_0019: leave IL_033A
  IL_001E: ldloc.1
  IL_001F: call 0x06000B0E  // RuinaModStudio.Views.ProjectSearchWindow::Reset
  IL_0024: ldarg.0
  IL_0025: newobj 0x0A000645  // System.Threading.CancellationTokenSource::.ctor
  IL_002A: stfld 0x04000E74  // <Search_Click>d__8::<search>5__2
  IL_002F: nop
  IL_0030: ldloc.0
  IL_0031: brfalse.s IL_0067
  IL_0033: ldloc.1
  IL_0034: ldarg.0
  IL_0035: ldfld 0x04000E74  // <Search_Click>d__8::<search>5__2
  IL_003A: stfld 0x04000E65  // RuinaModStudio.Views.ProjectSearchWindow::_search
  IL_003F: ldloc.1
  IL_0040: ldfld 0x04000E6B  // RuinaModStudio.Views.ProjectSearchWindow::Find
  IL_0045: ldc.i4.0
  IL_0046: callvirt 0x0A00010D  // Avalonia.Visual::set_IsVisible
  IL_004B: ldloc.1
  IL_004C: ldfld 0x04000E6C  // RuinaModStudio.Views.ProjectSearchWindow::Stop
  IL_0051: ldc.i4.1
  IL_0052: callvirt 0x0A00010D  // Avalonia.Visual::set_IsVisible
  IL_0057: ldloc.1
  IL_0058: ldfld 0x04000E6D  // RuinaModStudio.Views.ProjectSearchWindow::Summary
  IL_005D: ldstr 0x70018606  // "正在搜索项目文件…"
  IL_0062: callvirt 0x0A00010C  // Avalonia.Controls.TextBlock::set_Text
  IL_0067: nop
  IL_0068: ldloc.0
  IL_0069: brfalse.s IL_00BB
  IL_006B: ldloc.1
  IL_006C: ldfld 0x04000E66  // RuinaModStudio.Views.ProjectSearchWindow::_project
  IL_0071: ldloc.1
  IL_0072: call 0x06000B0B  // RuinaModStudio.Views.ProjectSearchWindow::get_Query
  IL_0077: ldarg.0
  IL_0078: ldfld 0x04000E74  // <Search_Click>d__8::<search>5__2
  IL_007D: callvirt 0x0A00053C  // System.Threading.CancellationTokenSource::get_Token
  IL_0082: call 0x060016F1  // RuinaModStudio.Services.ProjectSearchService::SearchAsync
  IL_0087: callvirt 0x0A0000FA  // ::GetAwaiter
  IL_008C: stloc.s 4
  IL_008E: ldloca.s 4
  IL_0090: call 0x0A0007EB  // ::get_IsCompleted
  IL_0095: brtrue.s IL_00D8
  IL_0097: ldarg.0
  IL_0098: ldc.i4.0
  IL_0099: dup
  IL_009A: stloc.0
  IL_009B: stfld 0x04000E71  // <Search_Click>d__8::<>1__state
  IL_00A0: ldarg.0
  IL_00A1: ldloc.s 4
  IL_00A3: stfld 0x04000E75  // <Search_Click>d__8::<>u__1
  IL_00A8: ldarg.0
  IL_00A9: ldflda 0x04000E72  // <Search_Click>d__8::<>t__builder
  IL_00AE: ldloca.s 4
  IL_00B0: ldarg.0
  IL_00B1: call 0x2B000478  // System.Runtime.CompilerServices.AsyncVoidMethodBuilder::AwaitUnsafeOnCompleted
  IL_00B6: leave IL_0354
  IL_00BB: ldarg.0
  IL_00BC: ldfld 0x04000E75  // <Search_Click>d__8::<>u__1
  IL_00C1: stloc.s 4
  IL_00C3: ldarg.0
  IL_00C4: ldflda 0x04000E75  // <Search_Click>d__8::<>u__1
  IL_00C9: initobj 0x1B00002F
  IL_00CF: ldarg.0
  IL_00D0: ldc.i4.m1
  IL_00D1: dup
  IL_00D2: stloc.0
  IL_00D3: stfld 0x04000E71  // <Search_Click>d__8::<>1__state
  IL_00D8: ldloca.s 4
  IL_00DA: call 0x0A0000FB  // ::GetResult
  IL_00DF: stloc.2
  IL_00E0: ldarg.0
  IL_00E1: ldfld 0x04000E74  // <Search_Click>d__8::<search>5__2
  IL_00E6: callvirt 0x0A0005AB  // System.Threading.CancellationTokenSource::get_IsCancellationRequested
  IL_00EB: brfalse.s IL_00F2
  IL_00ED: leave IL_033A
  IL_00F2: ldloc.1
  IL_00F3: ldfld 0x04000E6E  // RuinaModStudio.Views.ProjectSearchWindow::Results
  IL_00F8: ldloc.2
  IL_00F9: callvirt 0x060016DD  // RuinaModStudio.Services.ProjectSearchReport::get_Hits
  IL_00FE: callvirt 0x0A000186  // Avalonia.Controls.ItemsControl::set_ItemsSource
  IL_0103: ldc.i4.8
  IL_0104: ldc.i4.1
  IL_0105: newobj 0x0A0000C7  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::.ctor
  IL_010A: stloc.s 5
  IL_010C: ldloca.s 5
  IL_010E: ldstr 0x7001861A  // "已搜索 "
  IL_0113: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_0118: ldloca.s 5
  IL_011A: ldloc.2
  IL_011B: callvirt 0x060016DF  // RuinaModStudio.Services.ProjectSearchReport::get_FilesScanned
  IL_0120: call 0x2B000006  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_0125: ldloca.s 5
  IL_0127: ldstr 0x70018624  // " 个文件"
  IL_012C: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_0131: ldloca.s 5
  IL_0133: call 0x0A0000CE  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::ToStringAndClear
  IL_0138: stloc.3
  IL_0139: ldloc.2
  IL_013A: callvirt 0x060016E3  // RuinaModStudio.Services.ProjectSearchReport::get_FilesSkipped
  IL_013F: ldc.i4.0
  IL_0140: ble.s IL_017F
  IL_0142: ldloc.3
  IL_0143: ldc.i4.s 13
  IL_0145: ldc.i4.1
  IL_0146: newobj 0x0A0000C7  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::.ctor
  IL_014B: stloc.s 6
  IL_014D: ldloca.s 6
  IL_014F: ldstr 0x7001862E  // "，跳过 "
  IL_0154: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_0159: ldloca.s 6
  IL_015B: ldloc.2
  IL_015C: callvirt 0x060016E3  // RuinaModStudio.Services.ProjectSearchReport::get_FilesSkipped
  IL_0161: call 0x2B000006  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_0166: ldloca.s 6
  IL_0168: ldstr 0x70018638  // " 个无法读取的文件"
  IL_016D: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_0172: ldloca.s 6
  IL_0174: call 0x0A0000CE  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::ToStringAndClear
  IL_0179: call 0x0A0000DE  // System.String::Concat
  IL_017E: stloc.3
  IL_017F: ldloc.1
  IL_0180: ldfld 0x04000E6D  // RuinaModStudio.Views.ProjectSearchWindow::Summary
  IL_0185: ldloc.2
  IL_0186: callvirt 0x060016E5  // RuinaModStudio.Services.ProjectSearchReport::get_Truncated
  IL_018B: brtrue.s IL_0205
  IL_018D: ldloc.2
  IL_018E: callvirt 0x060016DD  // RuinaModStudio.Services.ProjectSearchReport::get_Hits
  IL_0193: callvirt 0x0A0007EC  // ::get_Count
  IL_0198: brfalse.s IL_01F8
  IL_019A: ldc.i4.s 15
  IL_019C: ldc.i4.3
  IL_019D: newobj 0x0A0000C7  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::.ctor
  IL_01A2: stloc.s 7
  IL_01A4: ldloca.s 7
  IL_01A6: ldloc.3
  IL_01A7: call 0x0A0000CB  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_01AC: ldloca.s 7
  IL_01AE: ldstr 0x7000240C  // " · "
  IL_01B3: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_01B8: ldloca.s 7
  IL_01BA: ldloc.2
  IL_01BB: callvirt 0x060016E1  // RuinaModStudio.Services.ProjectSearchReport::get_FilesMatched
  IL_01C0: call 0x2B000006  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_01C5: ldloca.s 7
  IL_01C7: ldstr 0x7001864C  // " 个文件中有 "
  IL_01CC: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_01D1: ldloca.s 7
  IL_01D3: ldloc.2
  IL_01D4: callvirt 0x060016DD  // RuinaModStudio.Services.ProjectSearchReport::get_Hits
  IL_01D9: callvirt 0x0A0007EC  // ::get_Count
  IL_01DE: call 0x2B000006  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_01E3: ldloca.s 7
  IL_01E5: ldstr 0x7001865C  // " 行匹配。"
  IL_01EA: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_01EF: ldloca.s 7
  IL_01F1: call 0x0A0000CE  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::ToStringAndClear
  IL_01F6: br.s IL_0248
  IL_01F8: ldloc.3
  IL_01F9: ldstr 0x70018668  // " · 没有匹配的文本。"
  IL_01FE: call 0x0A0000DE  // System.String::Concat
  IL_0203: br.s IL_0248
  IL_0205: ldc.i4.s 23
  IL_0207: ldc.i4.2
  IL_0208: newobj 0x0A0000C7  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::.ctor
  IL_020D: stloc.s 8
  IL_020F: ldloca.s 8
  IL_0211: ldloc.3
  IL_0212: call 0x0A0000CB  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_0217: ldloca.s 8
  IL_0219: ldstr 0x70018680  // " · 只显示前 "
  IL_021E: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_0223: ldloca.s 8
  IL_0225: ldloc.2
  IL_0226: callvirt 0x060016DD  // RuinaModStudio.Services.ProjectSearchReport::get_Hits
  IL_022B: callvirt 0x0A0007EC  // ::get_Count
  IL_0230: call 0x2B000006  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_0235: ldloca.s 8
  IL_0237: ldstr 0x70018692  // " 行，已停止搜索，请缩小范围。"
  IL_023C: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_0241: ldloca.s 8
  IL_0243: call 0x0A0000CE  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::ToStringAndClear
  IL_0248: callvirt 0x0A00010C  // Avalonia.Controls.TextBlock::set_Text
  IL_024D: ldloc.2
  IL_024E: callvirt 0x060016DD  // RuinaModStudio.Services.ProjectSearchReport::get_Hits
  IL_0253: callvirt 0x0A0007EC  // ::get_Count
  IL_0258: ldc.i4.0
  IL_0259: ble.s IL_026F
  IL_025B: ldloc.1
  IL_025C: ldfld 0x04000E6E  // RuinaModStudio.Views.ProjectSearchWindow::Results
  IL_0261: ldc.i4.0
  IL_0262: callvirt 0x0A000187  // Avalonia.Controls.Primitives.SelectingItemsControl::set_SelectedIndex
  IL_0267: ldloc.1
  IL_0268: call 0x06000B11  // RuinaModStudio.Views.ProjectSearchWindow::FocusResult
  IL_026D: br.s IL_027D
  IL_026F: ldloc.1
  IL_0270: ldfld 0x04000E68  // RuinaModStudio.Views.ProjectSearchWindow::QueryText
  IL_0275: ldc.i4.0
  IL_0276: ldc.i4.0
  IL_0277: callvirt 0x0A000115  // Avalonia.Input.InputElement::Focus
  IL_027C: pop
  IL_027D: leave.s IL_02CC
  IL_027F: isinst 0x01000177  // System.OperationCanceledException
  IL_0284: dup
  IL_0285: brtrue.s IL_028B
  IL_0287: pop
  IL_0288: ldc.i4.0
  IL_0289: br.s IL_029A
  IL_028B: pop
  IL_028C: ldarg.0
  IL_028D: ldfld 0x04000E74  // <Search_Click>d__8::<search>5__2
  IL_0292: callvirt 0x0A0005AB  // System.Threading.CancellationTokenSource::get_IsCancellationRequested
  IL_0297: ldc.i4.0
  IL_0298: cgt.un
  IL_029A: endfilter
  IL_029C: pop
  IL_029D: leave.s IL_02CC
  IL_029F: stloc.s 9
  IL_02A1: ldarg.0
  IL_02A2: ldfld 0x04000E74  // <Search_Click>d__8::<search>5__2
  IL_02A7: callvirt 0x0A0005AB  // System.Threading.CancellationTokenSource::get_IsCancellationRequested
  IL_02AC: brtrue.s IL_02CA
  IL_02AE: ldloc.1
  IL_02AF: ldfld 0x04000E6D  // RuinaModStudio.Views.ProjectSearchWindow::Summary
  IL_02B4: ldstr 0x700186B2  // "搜索失败："
  IL_02B9: ldloc.s 9
  IL_02BB: callvirt 0x0A0000E5  // System.Exception::get_Message
  IL_02C0: call 0x0A0000DE  // System.String::Concat
  IL_02C5: callvirt 0x0A00010C  // Avalonia.Controls.TextBlock::set_Text
  IL_02CA: leave.s IL_02CC
  IL_02CC: leave.s IL_0300
  IL_02CE: ldloc.0
  IL_02CF: ldc.i4.0
  IL_02D0: bge.s IL_02FF
  IL_02D2: ldloc.1
  IL_02D3: ldfld 0x04000E65  // RuinaModStudio.Views.ProjectSearchWindow::_search
  IL_02D8: ldarg.0
  IL_02D9: ldfld 0x04000E74  // <Search_Click>d__8::<search>5__2
  IL_02DE: bne.un.s IL_02FF
  IL_02E0: ldloc.1
  IL_02E1: ldnull
  IL_02E2: stfld 0x04000E65  // RuinaModStudio.Views.ProjectSearchWindow::_search
  IL_02E7: ldloc.1
  IL_02E8: ldfld 0x04000E6B  // RuinaModStudio.Views.ProjectSearchWindow::Find
  IL_02ED: ldc.i4.1
  IL_02EE: callvirt 0x0A00010D  // Avalonia.Visual::set_IsVisible
  IL_02F3: ldloc.1
  IL_02F4: ldfld 0x04000E6C  // RuinaModStudio.Views.ProjectSearchWindow::Stop
  IL_02F9: ldc.i4.0
  IL_02FA: callvirt 0x0A00010D  // Avalonia.Visual::set_IsVisible
  IL_02FF: endfinally
  IL_0300: leave.s IL_033A
  IL_0302: ldloc.0
  IL_0303: ldc.i4.0
  IL_0304: bge.s IL_0319
  IL_0306: ldarg.0
  IL_0307: ldfld 0x04000E74  // <Search_Click>d__8::<search>5__2
  IL_030C: brfalse.s IL_0319
  IL_030E: ldarg.0
  IL_030F: ldfld 0x04000E74  // <Search_Click>d__8::<search>5__2
  IL_0314: callvirt 0x0A00005F  // System.IDisposable::Dispose
  IL_0319: endfinally
  IL_031A: stloc.s 10
  IL_031C: ldarg.0
  IL_031D: ldc.i4.s -2
  IL_031F: stfld 0x04000E71  // <Search_Click>d__8::<>1__state
  IL_0324: ldarg.0
  IL_0325: ldnull
  IL_0326: stfld 0x04000E74  // <Search_Click>d__8::<search>5__2
  IL_032B: ldarg.0
  IL_032C: ldflda 0x04000E72  // <Search_Click>d__8::<>t__builder
  IL_0331: ldloc.s 10
  IL_0333: call 0x0A000162  // System.Runtime.CompilerServices.AsyncVoidMethodBuilder::SetException
  IL_0338: leave.s IL_0354
  IL_033A: ldarg.0
  IL_033B: ldc.i4.s -2
  IL_033D: stfld 0x04000E71  // <Search_Click>d__8::<>1__state
  IL_0342: ldarg.0
  IL_0343: ldnull
  IL_0344: stfld 0x04000E74  // <Search_Click>d__8::<search>5__2
  IL_0349: ldarg.0
  IL_034A: ldflda 0x04000E72  // <Search_Click>d__8::<>t__builder
  IL_034F: call 0x0A000163  // System.Runtime.CompilerServices.AsyncVoidMethodBuilder::SetResult
  IL_0354: ret
.eh.fat 1 104 535 668 3 639
.eh.fat 0 104 535 671 45 16777305
.eh.fat 2 104 614 718 50 0
.eh.fat 2 48 722 770 24 0
.eh.fat 0 14 780 794 32 16777305
.end

.method 0x06000B21 <Search_Click>d__8::SetStateMachine
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldflda 0x04000E72  // <Search_Click>d__8::<>t__builder
  IL_0006: ldarg.1
  IL_0007: call 0x0A000165  // System.Runtime.CompilerServices.AsyncVoidMethodBuilder::SetStateMachine
  IL_000C: ret
.end

.method 0x06000B22 ___________________________________::Build_1
.header 0x3013 14 0x11000368
  IL_0000: ldarg.0
  IL_0001: call 0x06000B23  // ___________________________________::CreateContext
  IL_0006: stloc.0
  IL_0007: ldloc.0
  IL_0008: newobj 0x0A000124  // Avalonia.Controls.Grid::.ctor
  IL_000D: stfld 0x0A0007E5  // ::IntermediateRoot
  IL_0012: ldloc.0
  IL_0013: ldfld 0x0A0007E5  // ::IntermediateRoot
  IL_0018: dup
  IL_0019: dup
  IL_001A: dup
  IL_001B: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_0020: stloc.1
  IL_0021: ldloc.0
  IL_0022: ldloc.1
  IL_0023: callvirt 0x0A0007E6  // ::PushParent
  IL_0028: ldloc.1
  IL_0029: dup
  IL_002A: newobj 0x0A000127  // Avalonia.Controls.RowDefinitions::.ctor
  IL_002F: dup
  IL_0030: ldc.i4.2
  IL_0031: callvirt 0x0A000128  // ::set_Capacity
  IL_0036: dup
  IL_0037: ldc.r8 0x0.0p+0
  IL_0040: ldc.i4.0
  IL_0041: newobj 0x0A000129  // Avalonia.Controls.GridLength::.ctor
  IL_0046: newobj 0x0A00012A  // Avalonia.Controls.RowDefinition::.ctor
  IL_004B: callvirt 0x0A00012B  // ::Add
  IL_0050: dup
  IL_0051: ldc.r8 0x0.0p+0
  IL_005A: ldc.i4.0
  IL_005B: newobj 0x0A000129  // Avalonia.Controls.GridLength::.ctor
  IL_0060: newobj 0x0A00012A  // Avalonia.Controls.RowDefinition::.ctor
  IL_0065: callvirt 0x0A00012B  // ::Add
  IL_006A: callvirt 0x0A00012C  // Avalonia.Controls.Grid::set_RowDefinitions
  IL_006F: dup
  IL_0070: ldc.r8 0x1.8000000000000p+1
  IL_0079: callvirt 0x0A00012D  // Avalonia.Controls.Grid::set_RowSpacing
  IL_007E: dup
  IL_007F: ldc.r8 0x1.0000000000000p+1
  IL_0088: ldc.r8 0x1.0000000000000p+1
  IL_0091: ldc.r8 0x1.0000000000000p+1
  IL_009A: ldc.r8 0x1.0000000000000p+1
  IL_00A3: newobj 0x0A000090  // Avalonia.Thickness::.ctor
  IL_00A8: callvirt 0x0A000126  // Avalonia.Layout.Layoutable::set_Margin
  IL_00AD: dup
  IL_00AE: dup
  IL_00AF: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_00B4: newobj 0x0A000124  // Avalonia.Controls.Grid::.ctor
  IL_00B9: dup
  IL_00BA: stloc.2
  IL_00BB: dup
  IL_00BC: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_00C1: callvirt 0x0A000130  // ::Add
  IL_00C6: pop
  IL_00C7: ldloc.2
  IL_00C8: dup
  IL_00C9: stloc.1
  IL_00CA: ldloc.0
  IL_00CB: ldloc.1
  IL_00CC: callvirt 0x0A0007E6  // ::PushParent
  IL_00D1: ldloc.1
  IL_00D2: dup
  IL_00D3: newobj 0x0A000140  // Avalonia.Controls.ColumnDefinitions::.ctor
  IL_00D8: dup
  IL_00D9: ldc.i4.2
  IL_00DA: callvirt 0x0A000141  // ::set_Capacity
  IL_00DF: dup
  IL_00E0: ldc.r8 0x1.0000000000000p+0
  IL_00E9: ldc.i4.2
  IL_00EA: newobj 0x0A000129  // Avalonia.Controls.GridLength::.ctor
  IL_00EF: newobj 0x0A000142  // Avalonia.Controls.ColumnDefinition::.ctor
  IL_00F4: callvirt 0x0A000143  // ::Add
  IL_00F9: dup
  IL_00FA: ldc.r8 0x0.0p+0
  IL_0103: ldc.i4.0
  IL_0104: newobj 0x0A000129  // Avalonia.Controls.GridLength::.ctor
  IL_0109: newobj 0x0A000142  // Avalonia.Controls.ColumnDefinition::.ctor
  IL_010E: callvirt 0x0A000143  // ::Add
  IL_0113: callvirt 0x0A000144  // Avalonia.Controls.Grid::set_ColumnDefinitions
  IL_0118: dup
  IL_0119: ldc.r8 0x1.8000000000000p+3
  IL_0122: callvirt 0x0A000145  // Avalonia.Controls.Grid::set_ColumnSpacing
  IL_0127: dup
  IL_0128: dup
  IL_0129: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_012E: newobj 0x0A000132  // Avalonia.Controls.TextBlock::.ctor
  IL_0133: dup
  IL_0134: stloc.3
  IL_0135: dup
  IL_0136: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_013B: callvirt 0x0A000130  // ::Add
  IL_0140: pop
  IL_0141: ldloc.3
  IL_0142: dup
  IL_0143: stloc.s 4
  IL_0145: ldloc.0
  IL_0146: ldloc.s 4
  IL_0148: callvirt 0x0A0007E6  // ::PushParent
  IL_014D: ldloc.s 4
  IL_014F: dup
  IL_0150: ldsfld 0x0A0001E0  // Avalonia.Controls.TextBlock::TextProperty
  IL_0155: newobj 0x0A0001E1  // Avalonia.Data.CompiledBindingPathBuilder::.ctor
  IL_015A: call 0x06001B3E  // CompiledAvaloniaXaml.XamlIlHelpers::_______________________________________
  IL_015F: ldnull
  IL_0160: ldftn 0x0A0001E2  // Avalonia.Markup.Xaml.MarkupExtensions.CompiledBindings.PropertyInfoAccessorFactory::CreateInpcPropertyAccessor
  IL_0166: newobj 0x0A0001E3  // ::.ctor
  IL_016B: ldc.i4.0
  IL_016C: callvirt 0x2B000479  // Avalonia.Data.CompiledBindingPathBuilder::Property
  IL_0171: callvirt 0x0A0001E5  // Avalonia.Data.CompiledBindingPathBuilder::Build
  IL_0176: newobj 0x0A0001E6  // Avalonia.Markup.Xaml.MarkupExtensions.CompiledBindingExtension::.ctor
  IL_017B: dup
  IL_017C: pop
  IL_017D: ldloc.0
  IL_017E: ldloc.0
  IL_017F: ldsfld 0x0A0001E0  // Avalonia.Controls.TextBlock::TextProperty
  IL_0184: stfld 0x0A0007E7  // ::ProvideTargetProperty
  IL_0189: callvirt 0x0A0001E7  // Avalonia.Markup.Xaml.MarkupExtensions.CompiledBindingExtension::ProvideValue
  IL_018E: ldloc.0
  IL_018F: ldnull
  IL_0190: stfld 0x0A0007E7  // ::ProvideTargetProperty
  IL_0195: callvirt 0x0A000122  // Avalonia.AvaloniaObject::Bind
  IL_019A: pop
  IL_019B: dup
  IL_019C: newobj 0x0A0001E1  // Avalonia.Data.CompiledBindingPathBuilder::.ctor
  IL_01A1: call 0x06001B3E  // CompiledAvaloniaXaml.XamlIlHelpers::_______________________________________
  IL_01A6: ldnull
  IL_01A7: ldftn 0x0A0001E2  // Avalonia.Markup.Xaml.MarkupExtensions.CompiledBindings.PropertyInfoAccessorFactory::CreateInpcPropertyAccessor
  IL_01AD: newobj 0x0A0001E3  // ::.ctor
  IL_01B2: ldc.i4.0
  IL_01B3: callvirt 0x2B000479  // Avalonia.Data.CompiledBindingPathBuilder::Property
  IL_01B8: callvirt 0x0A0001E5  // Avalonia.Data.CompiledBindingPathBuilder::Build
  IL_01BD: newobj 0x0A0001E6  // Avalonia.Markup.Xaml.MarkupExtensions.CompiledBindingExtension::.ctor
  IL_01C2: dup
  IL_01C3: pop
  IL_01C4: ldloc.0
  IL_01C5: ldloc.0
  IL_01C6: ldsfld 0x0A0007ED  // Avalonia.Controls.ToolTip::TipProperty
  IL_01CB: stfld 0x0A0007E7  // ::ProvideTargetProperty
  IL_01D0: callvirt 0x0A0001E7  // Avalonia.Markup.Xaml.MarkupExtensions.CompiledBindingExtension::ProvideValue
  IL_01D5: ldloc.0
  IL_01D6: ldnull
  IL_01D7: stfld 0x0A0007E7  // ::ProvideTargetProperty
  IL_01DC: call 0x06001B66  // CompiledAvaloniaXaml.XamlDynamicSetters::<>XamlDynamicSetter_1
  IL_01E1: dup
  IL_01E2: ldc.i4 600
  IL_01E7: callvirt 0x0A000134  // Avalonia.Controls.TextBlock::set_FontWeight
  IL_01EC: call 0x0A0001CC  // Avalonia.Media.TextTrimming::get_CharacterEllipsis
  IL_01F1: callvirt 0x0A0001CD  // Avalonia.Controls.TextBlock::set_TextTrimming
  IL_01F6: ldloc.0
  IL_01F7: callvirt 0x0A0007EA  // ::PopParent
  IL_01FC: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_0201: dup
  IL_0202: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_0207: newobj 0x0A000132  // Avalonia.Controls.TextBlock::.ctor
  IL_020C: dup
  IL_020D: stloc.s 5
  IL_020F: dup
  IL_0210: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_0215: callvirt 0x0A000130  // ::Add
  IL_021A: pop
  IL_021B: ldloc.s 5
  IL_021D: dup
  IL_021E: stloc.s 4
  IL_0220: ldloc.0
  IL_0221: ldloc.s 4
  IL_0223: callvirt 0x0A0007E6  // ::PushParent
  IL_0228: ldloc.s 4
  IL_022A: dup
  IL_022B: ldc.i4.1
  IL_022C: call 0x0A000146  // Avalonia.Controls.Grid::SetColumn
  IL_0231: dup
  IL_0232: callvirt 0x0A000137  // Avalonia.StyledElement::get_Classes
  IL_0237: ldstr 0x700006A6  // "muted"
  IL_023C: callvirt 0x0A000138  // Avalonia.Controls.Classes::Add
  IL_0241: dup
  IL_0242: ldsfld 0x0A0001E0  // Avalonia.Controls.TextBlock::TextProperty
  IL_0247: newobj 0x0A0001E1  // Avalonia.Data.CompiledBindingPathBuilder::.ctor
  IL_024C: call 0x06001B40  // CompiledAvaloniaXaml.XamlIlHelpers::__________________________________________
  IL_0251: ldnull
  IL_0252: ldftn 0x0A0001E2  // Avalonia.Markup.Xaml.MarkupExtensions.CompiledBindings.PropertyInfoAccessorFactory::CreateInpcPropertyAccessor
  IL_0258: newobj 0x0A0001E3  // ::.ctor
  IL_025D: ldc.i4.0
  IL_025E: callvirt 0x2B000479  // Avalonia.Data.CompiledBindingPathBuilder::Property
  IL_0263: callvirt 0x0A0001E5  // Avalonia.Data.CompiledBindingPathBuilder::Build
  IL_0268: newobj 0x0A0001E6  // Avalonia.Markup.Xaml.MarkupExtensions.CompiledBindingExtension::.ctor
  IL_026D: dup
  IL_026E: pop
  IL_026F: ldloc.0
  IL_0270: ldloc.0
  IL_0271: ldsfld 0x0A0001E0  // Avalonia.Controls.TextBlock::TextProperty
  IL_0276: stfld 0x0A0007E7  // ::ProvideTargetProperty
  IL_027B: callvirt 0x0A0001E7  // Avalonia.Markup.Xaml.MarkupExtensions.CompiledBindingExtension::ProvideValue
  IL_0280: ldloc.0
  IL_0281: ldnull
  IL_0282: stfld 0x0A0007E7  // ::ProvideTargetProperty
  IL_0287: callvirt 0x0A000122  // Avalonia.AvaloniaObject::Bind
  IL_028C: pop
  IL_028D: ldc.r8 0x1.8000000000000p+3
  IL_0296: callvirt 0x0A000133  // Avalonia.Controls.TextBlock::set_FontSize
  IL_029B: ldloc.0
  IL_029C: callvirt 0x0A0007EA  // ::PopParent
  IL_02A1: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_02A6: ldloc.0
  IL_02A7: callvirt 0x0A0007EA  // ::PopParent
  IL_02AC: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_02B1: dup
  IL_02B2: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_02B7: newobj 0x0A000132  // Avalonia.Controls.TextBlock::.ctor
  IL_02BC: dup
  IL_02BD: stloc.s 6
  IL_02BF: dup
  IL_02C0: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_02C5: callvirt 0x0A000130  // ::Add
  IL_02CA: pop
  IL_02CB: ldloc.s 6
  IL_02CD: dup
  IL_02CE: stloc.s 4
  IL_02D0: ldloc.0
  IL_02D1: ldloc.s 4
  IL_02D3: callvirt 0x0A0007E6  // ::PushParent
  IL_02D8: ldloc.s 4
  IL_02DA: dup
  IL_02DB: ldc.i4.1
  IL_02DC: call 0x0A00013A  // Avalonia.Controls.Grid::SetRow
  IL_02E1: dup
  IL_02E2: call 0x0A0001CC  // Avalonia.Media.TextTrimming::get_CharacterEllipsis
  IL_02E7: callvirt 0x0A0001CD  // Avalonia.Controls.TextBlock::set_TextTrimming
  IL_02EC: dup
  IL_02ED: callvirt 0x0A000137  // Avalonia.StyledElement::get_Classes
  IL_02F2: ldstr 0x700006A6  // "muted"
  IL_02F7: callvirt 0x0A000138  // Avalonia.Controls.Classes::Add
  IL_02FC: dup
  IL_02FD: callvirt 0x0A0007EE  // Avalonia.Controls.TextBlock::get_Inlines
  IL_0302: newobj 0x0A0007EF  // Avalonia.Controls.Documents.Run::.ctor
  IL_0307: dup
  IL_0308: dup
  IL_0309: dup
  IL_030A: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_030F: stloc.s 7
  IL_0311: ldloc.0
  IL_0312: ldloc.s 7
  IL_0314: callvirt 0x0A0007E6  // ::PushParent
  IL_0319: ldloc.s 7
  IL_031B: ldsfld 0x0A0007F0  // Avalonia.Controls.Documents.Run::TextProperty
  IL_0320: newobj 0x0A0001E1  // Avalonia.Data.CompiledBindingPathBuilder::.ctor
  IL_0325: call 0x06001B43  // CompiledAvaloniaXaml.XamlIlHelpers::______________________________________________
  IL_032A: ldnull
  IL_032B: ldftn 0x0A0001E2  // Avalonia.Markup.Xaml.MarkupExtensions.CompiledBindings.PropertyInfoAccessorFactory::CreateInpcPropertyAccessor
  IL_0331: newobj 0x0A0001E3  // ::.ctor
  IL_0336: ldc.i4.0
  IL_0337: callvirt 0x2B000479  // Avalonia.Data.CompiledBindingPathBuilder::Property
  IL_033C: callvirt 0x0A0001E5  // Avalonia.Data.CompiledBindingPathBuilder::Build
  IL_0341: newobj 0x0A0001E6  // Avalonia.Markup.Xaml.MarkupExtensions.CompiledBindingExtension::.ctor
  IL_0346: dup
  IL_0347: pop
  IL_0348: ldloc.0
  IL_0349: ldloc.0
  IL_034A: ldsfld 0x0A0007F0  // Avalonia.Controls.Documents.Run::TextProperty
  IL_034F: stfld 0x0A0007E7  // ::ProvideTargetProperty
  IL_0354: callvirt 0x0A0001E7  // Avalonia.Markup.Xaml.MarkupExtensions.CompiledBindingExtension::ProvideValue
  IL_0359: ldloc.0
  IL_035A: ldnull
  IL_035B: stfld 0x0A0007E7  // ::ProvideTargetProperty
  IL_0360: callvirt 0x0A000122  // Avalonia.AvaloniaObject::Bind
  IL_0365: pop
  IL_0366: ldloc.0
  IL_0367: callvirt 0x0A0007EA  // ::PopParent
  IL_036C: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_0371: callvirt 0x0A0007F1  // Avalonia.Controls.Documents.InlineCollection::Add
  IL_0376: dup
  IL_0377: callvirt 0x0A0007EE  // Avalonia.Controls.TextBlock::get_Inlines
  IL_037C: newobj 0x0A0007EF  // Avalonia.Controls.Documents.Run::.ctor
  IL_0381: dup
  IL_0382: dup
  IL_0383: dup
  IL_0384: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_0389: stloc.s 7
  IL_038B: ldloc.0
  IL_038C: ldloc.s 7
  IL_038E: callvirt 0x0A0007E6  // ::PushParent
  IL_0393: ldloc.s 7
  IL_0395: dup
  IL_0396: ldsfld 0x0A0007F0  // Avalonia.Controls.Documents.Run::TextProperty
  IL_039B: newobj 0x0A0001E1  // Avalonia.Data.CompiledBindingPathBuilder::.ctor
  IL_03A0: call 0x06001B46  // CompiledAvaloniaXaml.XamlIlHelpers::__________________________________________________
  IL_03A5: ldnull
  IL_03A6: ldftn 0x0A0001E2  // Avalonia.Markup.Xaml.MarkupExtensions.CompiledBindings.PropertyInfoAccessorFactory::CreateInpcPropertyAccessor
  IL_03AC: newobj 0x0A0001E3  // ::.ctor
  IL_03B1: ldc.i4.0
  IL_03B2: callvirt 0x2B000479  // Avalonia.Data.CompiledBindingPathBuilder::Property
  IL_03B7: callvirt 0x0A0001E5  // Avalonia.Data.CompiledBindingPathBuilder::Build
  IL_03BC: newobj 0x0A0001E6  // Avalonia.Markup.Xaml.MarkupExtensions.CompiledBindingExtension::.ctor
  IL_03C1: dup
  IL_03C2: pop
  IL_03C3: ldloc.0
  IL_03C4: ldloc.0
  IL_03C5: ldsfld 0x0A0007F0  // Avalonia.Controls.Documents.Run::TextProperty
  IL_03CA: stfld 0x0A0007E7  // ::ProvideTargetProperty
  IL_03CF: callvirt 0x0A0001E7  // Avalonia.Markup.Xaml.MarkupExtensions.CompiledBindingExtension::ProvideValue
  IL_03D4: ldloc.0
  IL_03D5: ldnull
  IL_03D6: stfld 0x0A0007E7  // ::ProvideTargetProperty
  IL_03DB: callvirt 0x0A000122  // Avalonia.AvaloniaObject::Bind
  IL_03E0: pop
  IL_03E1: dup
  IL_03E2: ldc.i4 600
  IL_03E7: callvirt 0x0A0007F2  // Avalonia.Controls.Documents.TextElement::set_FontWeight
  IL_03EC: dup
  IL_03ED: ldsfld 0x0A0007F3  // Avalonia.Controls.Documents.TextElement::BackgroundProperty
  IL_03F2: ldstr 0x700002DA  // "AccentBrush"
  IL_03F7: newobj 0x0A000089  // Avalonia.Markup.Xaml.MarkupExtensions.DynamicResourceExtension::.ctor
  IL_03FC: dup
  IL_03FD: pop
  IL_03FE: ldloc.0
  IL_03FF: ldloc.0
  IL_0400: ldsfld 0x0A0007F3  // Avalonia.Controls.Documents.TextElement::BackgroundProperty
  IL_0405: stfld 0x0A0007E7  // ::ProvideTargetProperty
  IL_040A: callvirt 0x0A00008B  // Avalonia.Markup.Xaml.MarkupExtensions.DynamicResourceExtension::ProvideValue
  IL_040F: ldloc.0
  IL_0410: ldnull
  IL_0411: stfld 0x0A0007E7  // ::ProvideTargetProperty
  IL_0416: callvirt 0x0A000122  // Avalonia.AvaloniaObject::Bind
  IL_041B: pop
  IL_041C: ldsfld 0x0A0007F4  // Avalonia.Controls.Documents.TextElement::ForegroundProperty
  IL_0421: ldstr 0x700002F2  // "AccentForegroundBrush"
  IL_0426: newobj 0x0A000089  // Avalonia.Markup.Xaml.MarkupExtensions.DynamicResourceExtension::.ctor
  IL_042B: dup
  IL_042C: pop
  IL_042D: ldloc.0
  IL_042E: ldloc.0
  IL_042F: ldsfld 0x0A0007F4  // Avalonia.Controls.Documents.TextElement::ForegroundProperty
  IL_0434: stfld 0x0A0007E7  // ::ProvideTargetProperty
  IL_0439: callvirt 0x0A00008B  // Avalonia.Markup.Xaml.MarkupExtensions.DynamicResourceExtension::ProvideValue
  IL_043E: ldloc.0
  IL_043F: ldnull
  IL_0440: stfld 0x0A0007E7  // ::ProvideTargetProperty
  IL_0445: callvirt 0x0A000122  // Avalonia.AvaloniaObject::Bind
  IL_044A: pop
  IL_044B: ldloc.0
  IL_044C: callvirt 0x0A0007EA  // ::PopParent
  IL_0451: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_0456: callvirt 0x0A0007F1  // Avalonia.Controls.Documents.InlineCollection::Add
  IL_045B: callvirt 0x0A0007EE  // Avalonia.Controls.TextBlock::get_Inlines
  IL_0460: newobj 0x0A0007EF  // Avalonia.Controls.Documents.Run::.ctor
  IL_0465: dup
  IL_0466: dup
  IL_0467: dup
  IL_0468: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_046D: stloc.s 7
  IL_046F: ldloc.0
  IL_0470: ldloc.s 7
  IL_0472: callvirt 0x0A0007E6  // ::PushParent
  IL_0477: ldloc.s 7
  IL_0479: ldsfld 0x0A0007F0  // Avalonia.Controls.Documents.Run::TextProperty
  IL_047E: newobj 0x0A0001E1  // Avalonia.Data.CompiledBindingPathBuilder::.ctor
  IL_0483: call 0x06001B49  // CompiledAvaloniaXaml.XamlIlHelpers::______________________________________________________
  IL_0488: ldnull
  IL_0489: ldftn 0x0A0001E2  // Avalonia.Markup.Xaml.MarkupExtensions.CompiledBindings.PropertyInfoAccessorFactory::CreateInpcPropertyAccessor
  IL_048F: newobj 0x0A0001E3  // ::.ctor
  IL_0494: ldc.i4.0
  IL_0495: callvirt 0x2B000479  // Avalonia.Data.CompiledBindingPathBuilder::Property
  IL_049A: callvirt 0x0A0001E5  // Avalonia.Data.CompiledBindingPathBuilder::Build
  IL_049F: newobj 0x0A0001E6  // Avalonia.Markup.Xaml.MarkupExtensions.CompiledBindingExtension::.ctor
  IL_04A4: dup
  IL_04A5: pop
  IL_04A6: ldloc.0
  IL_04A7: ldloc.0
  IL_04A8: ldsfld 0x0A0007F0  // Avalonia.Controls.Documents.Run::TextProperty
  IL_04AD: stfld 0x0A0007E7  // ::ProvideTargetProperty
  IL_04B2: callvirt 0x0A0001E7  // Avalonia.Markup.Xaml.MarkupExtensions.CompiledBindingExtension::ProvideValue
  IL_04B7: ldloc.0
  IL_04B8: ldnull
  IL_04B9: stfld 0x0A0007E7  // ::ProvideTargetProperty
  IL_04BE: callvirt 0x0A000122  // Avalonia.AvaloniaObject::Bind
  IL_04C3: pop
  IL_04C4: ldloc.0
  IL_04C5: callvirt 0x0A0007EA  // ::PopParent
  IL_04CA: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_04CF: callvirt 0x0A0007F1  // Avalonia.Controls.Documents.InlineCollection::Add
  IL_04D4: ldloc.0
  IL_04D5: callvirt 0x0A0007EA  // ::PopParent
  IL_04DA: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_04DF: ldloc.0
  IL_04E0: callvirt 0x0A0007EA  // ::PopParent
  IL_04E5: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_04EA: ret
.end

.method 0x06000B23 ___________________________________::CreateContext
.header 0x3013 5 0x11000369
  IL_0000: ldarg.0
  IL_0001: ldc.i4.1
  IL_0002: newarr 0x01000001  // System.Object
  IL_0007: dup
  IL_0008: ldc.i4.0
  IL_0009: ldsfld 0x04001725  // NamespaceInfo:/Views/ProjectSearchWindow.axaml::Singleton
  IL_000E: castclass 0x01000001  // System.Object
  IL_0013: stelem.ref
  IL_0014: ldstr 0x700184FC  // "avares://RuinaModStudio/Views/ProjectSearchWindow.axaml"
  IL_0019: newobj 0x0A0007E3  // ::.ctor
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
  IL_004A: castclass 0x02000265  // RuinaModStudio.Views.ProjectSearchWindow
  IL_004F: stfld 0x0A0007E4  // ::RootObject
  IL_0054: ldloc.0
  IL_0055: ret
.end
