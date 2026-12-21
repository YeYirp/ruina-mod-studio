
.method 0x060000DC RuinaModStudio.Views.CreateProjectWindow::.ctor
.header 0x3013 4 0x11000012
  IL_0000: ldarg.0
  IL_0001: ldloca.s 0
  IL_0003: ldc.i4.4
  IL_0004: ldc.i4.1
  IL_0005: call 0x0A0000C7  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::.ctor
  IL_000A: ldloca.s 0
  IL_000C: ldstr 0x700014B1  // "Mod_"
  IL_0011: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_0016: ldloca.s 0
  IL_0018: call 0x0A0000FF  // System.Guid::NewGuid
  IL_001D: ldstr 0x700014BB  // "N"
  IL_0022: call 0x2B000010  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_0027: ldloca.s 0
  IL_0029: call 0x0A0000CE  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::ToStringAndClear
  IL_002E: ldc.i4.0
  IL_002F: ldc.i4.s 12
  IL_0031: callvirt 0x0A000100  // System.String::Substring
  IL_0036: stfld 0x0400002A  // RuinaModStudio.Views.CreateProjectWindow::_fallback
  IL_003B: ldarg.0
  IL_003C: ldstr 0x700012C1  // ""
  IL_0041: stfld 0x0400002B  // RuinaModStudio.Views.CreateProjectWindow::_parent
  IL_0046: ldarg.0
  IL_0047: ldstr 0x700012C1  // ""
  IL_004C: stfld 0x0400002C  // RuinaModStudio.Views.CreateProjectWindow::_suggestion
  IL_0051: ldarg.0
  IL_0052: call 0x0A000101  // Avalonia.Controls.Window::.ctor
  IL_0057: ldarg.0
  IL_0058: ldc.i4.1
  IL_0059: call 0x060000E1  // RuinaModStudio.Views.CreateProjectWindow::InitializeComponent
  IL_005E: ldarg.0
  IL_005F: ldfld 0x0400002E  // RuinaModStudio.Views.CreateProjectWindow::ModTitle
  IL_0064: ldarg.0
  IL_0065: ldftn 0x060000E2  // RuinaModStudio.Views.CreateProjectWindow::<.ctor>b__4_0
  IL_006B: newobj 0x0A000102  // ::.ctor
  IL_0070: callvirt 0x0A000103  // Avalonia.Controls.TextBox::add_TextChanged
  IL_0075: ldarg.0
  IL_0076: ldarg.0
  IL_0077: ldftn 0x060000E3  // RuinaModStudio.Views.CreateProjectWindow::<.ctor>b__4_1
  IL_007D: newobj 0x0A00006C  // System.EventHandler::.ctor
  IL_0082: call 0x0A00006D  // Avalonia.Controls.TopLevel::add_Opened
  IL_0087: ldarg.0
  IL_0088: ldarg.0
  IL_0089: ldftn 0x060000E4  // RuinaModStudio.Views.CreateProjectWindow::<.ctor>b__4_2
  IL_008F: newobj 0x0A000104  // ::.ctor
  IL_0094: call 0x0A000105  // Avalonia.Controls.Window::add_Closing
  IL_0099: ret
.end

.method 0x060000DD RuinaModStudio.Views.CreateProjectWindow::.ctor
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x060000DC  // RuinaModStudio.Views.CreateProjectWindow::.ctor
  IL_0006: ldarg.0
  IL_0007: ldarg.1
  IL_0008: call 0x0A0000DA  // System.IO.Path::GetFullPath
  IL_000D: stfld 0x0400002B  // RuinaModStudio.Views.CreateProjectWindow::_parent
  IL_0012: ldarg.0
  IL_0013: ldfld 0x04000030  // RuinaModStudio.Views.CreateProjectWindow::Language
  IL_0018: ldarg.2
  IL_0019: callvirt 0x0A000106  // Avalonia.Controls.TextBox::set_Text
  IL_001E: ret
.end

.method 0x060000DE RuinaModStudio.Views.CreateProjectWindow::UpdateSuggestion
.header 0x3013 3 0x11000016
  IL_0000: ldarg.0
  IL_0001: ldfld 0x0400002E  // RuinaModStudio.Views.CreateProjectWindow::ModTitle
  IL_0006: callvirt 0x0A000107  // Avalonia.Controls.TextBox::get_Text
  IL_000B: dup
  IL_000C: brtrue.s IL_0012
  IL_000E: pop
  IL_000F: ldnull
  IL_0010: br.s IL_0017
  IL_0012: call 0x0A000108  // System.String::Trim
  IL_0017: dup
  IL_0018: brtrue.s IL_0020
  IL_001A: pop
  IL_001B: ldstr 0x700012C1  // ""
  IL_0020: stloc.0
  IL_0021: ldarg.0
  IL_0022: ldfld 0x0400002F  // RuinaModStudio.Views.CreateProjectWindow::Identity
  IL_0027: callvirt 0x0A000107  // Avalonia.Controls.TextBox::get_Text
  IL_002C: call 0x0A0000F8  // System.String::IsNullOrWhiteSpace
  IL_0031: brtrue.s IL_004B
  IL_0033: ldarg.0
  IL_0034: ldfld 0x0400002F  // RuinaModStudio.Views.CreateProjectWindow::Identity
  IL_0039: callvirt 0x0A000107  // Avalonia.Controls.TextBox::get_Text
  IL_003E: ldarg.0
  IL_003F: ldfld 0x0400002C  // RuinaModStudio.Views.CreateProjectWindow::_suggestion
  IL_0044: call 0x0A000062  // System.String::op_Equality
  IL_0049: brfalse.s IL_0094
  IL_004B: ldloc.0
  IL_004C: ldstr 0x700014BF  // "[^a-zA-Z0-9_-]+"
  IL_0051: ldstr 0x700014DF  // "_"
  IL_0056: call 0x0A000109  // System.Text.RegularExpressions.Regex::Replace
  IL_005B: ldc.i4.s 95
  IL_005D: callvirt 0x0A00010A  // System.String::Trim
  IL_0062: stloc.1
  IL_0063: ldarg.0
  IL_0064: ldloc.1
  IL_0065: callvirt 0x0A0000D0  // System.String::get_Length
  IL_006A: brtrue.s IL_0075
  IL_006C: ldloc.0
  IL_006D: callvirt 0x0A0000D0  // System.String::get_Length
  IL_0072: ldc.i4.0
  IL_0073: bgt.s IL_0078
  IL_0075: ldloc.1
  IL_0076: br.s IL_007E
  IL_0078: ldarg.0
  IL_0079: ldfld 0x0400002A  // RuinaModStudio.Views.CreateProjectWindow::_fallback
  IL_007E: stfld 0x0400002C  // RuinaModStudio.Views.CreateProjectWindow::_suggestion
  IL_0083: ldarg.0
  IL_0084: ldfld 0x0400002F  // RuinaModStudio.Views.CreateProjectWindow::Identity
  IL_0089: ldarg.0
  IL_008A: ldfld 0x0400002C  // RuinaModStudio.Views.CreateProjectWindow::_suggestion
  IL_008F: callvirt 0x0A000106  // Avalonia.Controls.TextBox::set_Text
  IL_0094: ldarg.0
  IL_0095: ldfld 0x04000034  // RuinaModStudio.Views.CreateProjectWindow::Destination
  IL_009A: ldloc.0
  IL_009B: callvirt 0x0A0000D0  // System.String::get_Length
  IL_00A0: brfalse.s IL_00B5
  IL_00A2: ldarg.0
  IL_00A3: ldfld 0x0400002B  // RuinaModStudio.Views.CreateProjectWindow::_parent
  IL_00A8: ldloc.0
  IL_00A9: call 0x06000CE9  // RuinaModStudio.Services.ModProjectService::SafeName
  IL_00AE: call 0x0A00010B  // System.IO.Path::Combine
  IL_00B3: br.s IL_00BB
  IL_00B5: ldarg.0
  IL_00B6: ldfld 0x0400002B  // RuinaModStudio.Views.CreateProjectWindow::_parent
  IL_00BB: callvirt 0x0A00010C  // Avalonia.Controls.TextBlock::set_Text
  IL_00C0: ldarg.0
  IL_00C1: ldfld 0x04000035  // RuinaModStudio.Views.CreateProjectWindow::Feedback
  IL_00C6: ldc.i4.0
  IL_00C7: callvirt 0x0A00010D  // Avalonia.Visual::set_IsVisible
  IL_00CC: ret
.end

.method 0x060000DF RuinaModStudio.Views.CreateProjectWindow::Cancel_Click
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x0400002D  // RuinaModStudio.Views.CreateProjectWindow::_saving
  IL_0006: brtrue.s IL_000E
  IL_0008: ldarg.0
  IL_0009: call 0x0A00010E  // Avalonia.Controls.Window::Close
  IL_000E: ret
.end

.method 0x060000E0 RuinaModStudio.Views.CreateProjectWindow::Create_Click
.header 0x3013 2 0x11000017
  IL_0000: ldloca.s 0
  IL_0002: call 0x0A00010F  // System.Runtime.CompilerServices.AsyncVoidMethodBuilder::Create
  IL_0007: stfld 0x04000039  // <Create_Click>d__8::<>t__builder
  IL_000C: ldloca.s 0
  IL_000E: ldarg.0
  IL_000F: stfld 0x0400003A  // <Create_Click>d__8::<>4__this
  IL_0014: ldloca.s 0
  IL_0016: ldc.i4.m1
  IL_0017: stfld 0x04000038  // <Create_Click>d__8::<>1__state
  IL_001C: ldloca.s 0
  IL_001E: ldflda 0x04000039  // <Create_Click>d__8::<>t__builder
  IL_0023: ldloca.s 0
  IL_0025: call 0x2B000011  // System.Runtime.CompilerServices.AsyncVoidMethodBuilder::Start
  IL_002A: ret
.end

.method 0x060000E1 RuinaModStudio.Views.CreateProjectWindow::InitializeComponent
.header 0x3013 3 0x11000018
  IL_0000: ldarg.1
  IL_0001: brfalse.s IL_0009
  IL_0003: ldarg.0
  IL_0004: call 0x060000E6  // RuinaModStudio.Views.CreateProjectWindow::!XamlIlPopulateTrampoline
  IL_0009: ldarg.0
  IL_000A: call 0x0A000112  // Avalonia.Controls.NameScopeExtensions::FindNameScope
  IL_000F: stloc.0
  IL_0010: ldarg.0
  IL_0011: ldloc.0
  IL_0012: brtrue.s IL_0017
  IL_0014: ldnull
  IL_0015: br.s IL_0022
  IL_0017: ldloc.0
  IL_0018: ldstr 0x700014E3  // "ModTitle"
  IL_001D: call 0x2B000012  // Avalonia.Controls.NameScopeExtensions::Find
  IL_0022: stfld 0x0400002E  // RuinaModStudio.Views.CreateProjectWindow::ModTitle
  IL_0027: ldarg.0
  IL_0028: ldloc.0
  IL_0029: brtrue.s IL_002E
  IL_002B: ldnull
  IL_002C: br.s IL_0039
  IL_002E: ldloc.0
  IL_002F: ldstr 0x700014F5  // "Identity"
  IL_0034: call 0x2B000012  // Avalonia.Controls.NameScopeExtensions::Find
  IL_0039: stfld 0x0400002F  // RuinaModStudio.Views.CreateProjectWindow::Identity
  IL_003E: ldarg.0
  IL_003F: ldloc.0
  IL_0040: brtrue.s IL_0045
  IL_0042: ldnull
  IL_0043: br.s IL_0050
  IL_0045: ldloc.0
  IL_0046: ldstr 0x70001507  // "Language"
  IL_004B: call 0x2B000012  // Avalonia.Controls.NameScopeExtensions::Find
  IL_0050: stfld 0x04000030  // RuinaModStudio.Views.CreateProjectWindow::Language
  IL_0055: ldarg.0
  IL_0056: ldloc.0
  IL_0057: brtrue.s IL_005C
  IL_0059: ldnull
  IL_005A: br.s IL_0067
  IL_005C: ldloc.0
  IL_005D: ldstr 0x70001519  // "Summary"
  IL_0062: call 0x2B000012  // Avalonia.Controls.NameScopeExtensions::Find
  IL_0067: stfld 0x04000031  // RuinaModStudio.Views.CreateProjectWindow::Summary
  IL_006C: ldarg.0
  IL_006D: ldloc.0
  IL_006E: brtrue.s IL_0073
  IL_0070: ldnull
  IL_0071: br.s IL_007E
  IL_0073: ldloc.0
  IL_0074: ldstr 0x70001529  // "IncludeInvitation"
  IL_0079: call 0x2B000013  // Avalonia.Controls.NameScopeExtensions::Find
  IL_007E: stfld 0x04000032  // RuinaModStudio.Views.CreateProjectWindow::IncludeInvitation
  IL_0083: ldarg.0
  IL_0084: ldloc.0
  IL_0085: brtrue.s IL_008A
  IL_0087: ldnull
  IL_0088: br.s IL_0095
  IL_008A: ldloc.0
  IL_008B: ldstr 0x7000154D  // "IncludeExample"
  IL_0090: call 0x2B000013  // Avalonia.Controls.NameScopeExtensions::Find
  IL_0095: stfld 0x04000033  // RuinaModStudio.Views.CreateProjectWindow::IncludeExample
  IL_009A: ldarg.0
  IL_009B: ldloc.0
  IL_009C: brtrue.s IL_00A1
  IL_009E: ldnull
  IL_009F: br.s IL_00AC
  IL_00A1: ldloc.0
  IL_00A2: ldstr 0x7000156B  // "Destination"
  IL_00A7: call 0x2B000014  // Avalonia.Controls.NameScopeExtensions::Find
  IL_00AC: stfld 0x04000034  // RuinaModStudio.Views.CreateProjectWindow::Destination
  IL_00B1: ldarg.0
  IL_00B2: ldloc.0
  IL_00B3: brtrue.s IL_00B8
  IL_00B5: ldnull
  IL_00B6: br.s IL_00C3
  IL_00B8: ldloc.0
  IL_00B9: ldstr 0x70001583  // "Feedback"
  IL_00BE: call 0x2B000015  // Avalonia.Controls.NameScopeExtensions::Find
  IL_00C3: stfld 0x04000035  // RuinaModStudio.Views.CreateProjectWindow::Feedback
  IL_00C8: ldarg.0
  IL_00C9: ldloc.0
  IL_00CA: brtrue.s IL_00CF
  IL_00CC: ldnull
  IL_00CD: br.s IL_00DA
  IL_00CF: ldloc.0
  IL_00D0: ldstr 0x70001595  // "Create"
  IL_00D5: call 0x2B000016  // Avalonia.Controls.NameScopeExtensions::Find
  IL_00DA: stfld 0x04000036  // RuinaModStudio.Views.CreateProjectWindow::Create
  IL_00DF: ret
.end

.method 0x060000E2 RuinaModStudio.Views.CreateProjectWindow::<.ctor>b__4_0
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x060000DE  // RuinaModStudio.Views.CreateProjectWindow::UpdateSuggestion
  IL_0006: ret
.end

.method 0x060000E3 RuinaModStudio.Views.CreateProjectWindow::<.ctor>b__4_1
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x060000DE  // RuinaModStudio.Views.CreateProjectWindow::UpdateSuggestion
  IL_0006: ldarg.0
  IL_0007: ldfld 0x0400002E  // RuinaModStudio.Views.CreateProjectWindow::ModTitle
  IL_000C: ldc.i4.0
  IL_000D: ldc.i4.0
  IL_000E: callvirt 0x0A000115  // Avalonia.Input.InputElement::Focus
  IL_0013: pop
  IL_0014: ret
.end

.method 0x060000E4 RuinaModStudio.Views.CreateProjectWindow::<.ctor>b__4_2
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x0400002D  // RuinaModStudio.Views.CreateProjectWindow::_saving
  IL_0006: brfalse.s IL_000F
  IL_0008: ldarg.2
  IL_0009: ldc.i4.1
  IL_000A: callvirt 0x0A000116  // System.ComponentModel.CancelEventArgs::set_Cancel
  IL_000F: ret
.end

.method 0x060000E5 RuinaModStudio.Views.CreateProjectWindow::!XamlIlPopulate
.header 0x3013 15 0x11000019
  IL_0000: ldarg.0
  IL_0001: ldc.i4.1
  IL_0002: newarr 0x01000001  // System.Object
  IL_0007: dup
  IL_0008: ldc.i4.0
  IL_0009: ldsfld 0x04001719  // NamespaceInfo:/Views/CreateProjectWindow.axaml::Singleton
  IL_000E: castclass 0x01000001  // System.Object
  IL_0013: stelem.ref
  IL_0014: ldstr 0x700015A3  // "avares://RuinaModStudio/Views/CreateProjectWindow.axaml"
  IL_0019: newobj 0x0A000117  // ::.ctor
  IL_001E: stloc.0
  IL_001F: ldloc.0
  IL_0020: ldarg.1
  IL_0021: stfld 0x0A000118  // ::RootObject
  IL_0026: ldloc.0
  IL_0027: ldarg.1
  IL_0028: stfld 0x0A000119  // ::IntermediateRoot
  IL_002D: ldarg.1
  IL_002E: dup
  IL_002F: dup
  IL_0030: dup
  IL_0031: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_0036: stloc.1
  IL_0037: ldloc.0
  IL_0038: ldloc.1
  IL_0039: callvirt 0x0A00011B  // ::PushParent
  IL_003E: ldloc.1
  IL_003F: dup
  IL_0040: ldstr 0x70001613  // "新建 Mod"
  IL_0045: callvirt 0x0A00011C  // Avalonia.Controls.Window::set_Title
  IL_004A: dup
  IL_004B: ldc.r8 0x1.1580000000000p+9
  IL_0054: callvirt 0x0A00011D  // Avalonia.Layout.Layoutable::set_Width
  IL_0059: dup
  IL_005A: ldc.r8 0x1.3100000000000p+9
  IL_0063: callvirt 0x0A00011E  // Avalonia.Layout.Layoutable::set_Height
  IL_0068: dup
  IL_0069: ldc.r8 0x1.cc00000000000p+8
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
  IL_009F: stfld 0x0A000121  // ::ProvideTargetProperty
  IL_00A4: callvirt 0x0A00008B  // Avalonia.Markup.Xaml.MarkupExtensions.DynamicResourceExtension::ProvideValue
  IL_00A9: ldloc.0
  IL_00AA: ldnull
  IL_00AB: stfld 0x0A000121  // ::ProvideTargetProperty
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
  IL_00D6: callvirt 0x0A00011B  // ::PushParent
  IL_00DB: ldloc.3
  IL_00DC: dup
  IL_00DD: ldc.r8 0x1.8000000000000p+4
  IL_00E6: ldc.r8 0x1.4000000000000p+4
  IL_00EF: ldc.r8 0x1.8000000000000p+4
  IL_00F8: ldc.r8 0x1.4000000000000p+4
  IL_0101: newobj 0x0A000090  // Avalonia.Thickness::.ctor
  IL_0106: callvirt 0x0A000126  // Avalonia.Layout.Layoutable::set_Margin
  IL_010B: dup
  IL_010C: newobj 0x0A000127  // Avalonia.Controls.RowDefinitions::.ctor
  IL_0111: dup
  IL_0112: ldc.i4.3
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
  IL_014C: dup
  IL_014D: ldc.r8 0x0.0p+0
  IL_0156: ldc.i4.0
  IL_0157: newobj 0x0A000129  // Avalonia.Controls.GridLength::.ctor
  IL_015C: newobj 0x0A00012A  // Avalonia.Controls.RowDefinition::.ctor
  IL_0161: callvirt 0x0A00012B  // ::Add
  IL_0166: callvirt 0x0A00012C  // Avalonia.Controls.Grid::set_RowDefinitions
  IL_016B: dup
  IL_016C: ldc.r8 0x1.e000000000000p+3
  IL_0175: callvirt 0x0A00012D  // Avalonia.Controls.Grid::set_RowSpacing
  IL_017A: dup
  IL_017B: dup
  IL_017C: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_0181: newobj 0x0A00012F  // Avalonia.Controls.StackPanel::.ctor
  IL_0186: dup
  IL_0187: stloc.s 4
  IL_0189: dup
  IL_018A: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_018F: callvirt 0x0A000130  // ::Add
  IL_0194: pop
  IL_0195: ldloc.s 4
  IL_0197: dup
  IL_0198: dup
  IL_0199: ldc.r8 0x1.4000000000000p+2
  IL_01A2: callvirt 0x0A000131  // Avalonia.Controls.StackPanel::set_Spacing
  IL_01A7: dup
  IL_01A8: dup
  IL_01A9: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_01AE: newobj 0x0A000132  // Avalonia.Controls.TextBlock::.ctor
  IL_01B3: dup
  IL_01B4: stloc.s 5
  IL_01B6: dup
  IL_01B7: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_01BC: callvirt 0x0A000130  // ::Add
  IL_01C1: pop
  IL_01C2: ldloc.s 5
  IL_01C4: dup
  IL_01C5: dup
  IL_01C6: ldstr 0x70001621  // "创建 Mod 项目"
  IL_01CB: callvirt 0x0A00010C  // Avalonia.Controls.TextBlock::set_Text
  IL_01D0: dup
  IL_01D1: ldc.r8 0x1.6000000000000p+4
  IL_01DA: callvirt 0x0A000133  // Avalonia.Controls.TextBlock::set_FontSize
  IL_01DF: ldc.i4 600
  IL_01E4: callvirt 0x0A000134  // Avalonia.Controls.TextBlock::set_FontWeight
  IL_01E9: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_01EE: dup
  IL_01EF: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_01F4: newobj 0x0A000132  // Avalonia.Controls.TextBlock::.ctor
  IL_01F9: dup
  IL_01FA: stloc.s 6
  IL_01FC: dup
  IL_01FD: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_0202: callvirt 0x0A000130  // ::Add
  IL_0207: pop
  IL_0208: ldloc.s 6
  IL_020A: dup
  IL_020B: dup
  IL_020C: ldstr 0x70001635  // "默认工作目录在软件文件夹内。删除软件前请把工程和备份移到其他位置。"
  IL_0211: callvirt 0x0A00010C  // Avalonia.Controls.TextBlock::set_Text
  IL_0216: dup
  IL_0217: ldc.i4.1
  IL_0218: callvirt 0x0A000136  // Avalonia.Controls.TextBlock::set_TextWrapping
  IL_021D: callvirt 0x0A000137  // Avalonia.StyledElement::get_Classes
  IL_0222: ldstr 0x700006A6  // "muted"
  IL_0227: callvirt 0x0A000138  // Avalonia.Controls.Classes::Add
  IL_022C: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_0231: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_0236: dup
  IL_0237: dup
  IL_0238: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_023D: newobj 0x0A000139  // Avalonia.Controls.ScrollViewer::.ctor
  IL_0242: dup
  IL_0243: stloc.s 7
  IL_0245: dup
  IL_0246: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_024B: callvirt 0x0A000130  // ::Add
  IL_0250: pop
  IL_0251: ldloc.s 7
  IL_0253: dup
  IL_0254: stloc.s 8
  IL_0256: ldloc.0
  IL_0257: ldloc.s 8
  IL_0259: callvirt 0x0A00011B  // ::PushParent
  IL_025E: ldloc.s 8
  IL_0260: dup
  IL_0261: ldc.i4.1
  IL_0262: call 0x0A00013A  // Avalonia.Controls.Grid::SetRow
  IL_0267: dup
  IL_0268: newobj 0x0A00012F  // Avalonia.Controls.StackPanel::.ctor
  IL_026D: dup
  IL_026E: stloc.s 9
  IL_0270: dup
  IL_0271: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_0276: callvirt 0x0A000125  // Avalonia.Controls.ContentControl::set_Content
  IL_027B: pop
  IL_027C: ldloc.s 9
  IL_027E: dup
  IL_027F: stloc.s 10
  IL_0281: ldloc.0
  IL_0282: ldloc.s 10
  IL_0284: callvirt 0x0A00011B  // ::PushParent
  IL_0289: ldloc.s 10
  IL_028B: dup
  IL_028C: ldc.r8 0x1.c000000000000p+2
  IL_0295: callvirt 0x0A000131  // Avalonia.Controls.StackPanel::set_Spacing
  IL_029A: dup
  IL_029B: ldc.r8 0x0.0p+0
  IL_02A4: ldc.r8 0x0.0p+0
  IL_02AD: ldc.r8 0x1.4000000000000p+3
  IL_02B6: ldc.r8 0x0.0p+0
  IL_02BF: newobj 0x0A000090  // Avalonia.Thickness::.ctor
  IL_02C4: callvirt 0x0A000126  // Avalonia.Layout.Layoutable::set_Margin
  IL_02C9: dup
  IL_02CA: dup
  IL_02CB: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_02D0: newobj 0x0A000132  // Avalonia.Controls.TextBlock::.ctor
  IL_02D5: dup
  IL_02D6: stloc.s 11
  IL_02D8: dup
  IL_02D9: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_02DE: callvirt 0x0A000130  // ::Add
  IL_02E3: pop
  IL_02E4: ldloc.s 11
  IL_02E6: dup
  IL_02E7: ldstr 0x70001679  // "项目标题"
  IL_02EC: callvirt 0x0A00010C  // Avalonia.Controls.TextBlock::set_Text
  IL_02F1: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_02F6: dup
  IL_02F7: dup
  IL_02F8: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_02FD: newobj 0x0A00013B  // Avalonia.Controls.TextBox::.ctor
  IL_0302: dup
  IL_0303: stloc.s 12
  IL_0305: dup
  IL_0306: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_030B: callvirt 0x0A000130  // ::Add
  IL_0310: pop
  IL_0311: ldloc.s 12
  IL_0313: dup
  IL_0314: dup
  IL_0315: dup
  IL_0316: ldstr 0x700014E3  // "ModTitle"
  IL_031B: callvirt 0x0A00013C  // Avalonia.StyledElement::set_Name
  IL_0320: stloc.s 13
  IL_0322: ldloc.0
  IL_0323: ldfld 0x0A00013D  // ::AvaloniaNameScope
  IL_0328: ldstr 0x700014E3  // "ModTitle"
  IL_032D: ldloc.s 13
  IL_032F: callvirt 0x0A00013E  // Avalonia.Controls.INameScope::Register
  IL_0334: ldstr 0x70001683  // "例如，月光档案"
  IL_0339: callvirt 0x0A00013F  // Avalonia.Controls.TextBox::set_PlaceholderText
  IL_033E: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_0343: dup
  IL_0344: dup
  IL_0345: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_034A: newobj 0x0A000124  // Avalonia.Controls.Grid::.ctor
  IL_034F: dup
  IL_0350: stloc.s 14
  IL_0352: dup
  IL_0353: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_0358: callvirt 0x0A000130  // ::Add
  IL_035D: pop
  IL_035E: ldloc.s 14
  IL_0360: dup
  IL_0361: dup
  IL_0362: newobj 0x0A000140  // Avalonia.Controls.ColumnDefinitions::.ctor
  IL_0367: dup
  IL_0368: ldc.i4.2
  IL_0369: callvirt 0x0A000141  // ::set_Capacity
  IL_036E: dup
  IL_036F: ldc.r8 0x1.0000000000000p+0
  IL_0378: ldc.i4.2
  IL_0379: newobj 0x0A000129  // Avalonia.Controls.GridLength::.ctor
  IL_037E: newobj 0x0A000142  // Avalonia.Controls.ColumnDefinition::.ctor
  IL_0383: callvirt 0x0A000143  // ::Add
  IL_0388: dup
  IL_0389: ldc.r8 0x1.cc00000000000p+6
  IL_0392: ldc.i4.1
  IL_0393: newobj 0x0A000129  // Avalonia.Controls.GridLength::.ctor
  IL_0398: newobj 0x0A000142  // Avalonia.Controls.ColumnDefinition::.ctor
  IL_039D: callvirt 0x0A000143  // ::Add
  IL_03A2: callvirt 0x0A000144  // Avalonia.Controls.Grid::set_ColumnDefinitions
  IL_03A7: dup
  IL_03A8: ldc.r8 0x1.8000000000000p+3
  IL_03B1: callvirt 0x0A000145  // Avalonia.Controls.Grid::set_ColumnSpacing
  IL_03B6: dup
  IL_03B7: newobj 0x0A000127  // Avalonia.Controls.RowDefinitions::.ctor
  IL_03BC: dup
  IL_03BD: ldc.i4.2
  IL_03BE: callvirt 0x0A000128  // ::set_Capacity
  IL_03C3: dup
  IL_03C4: ldc.r8 0x0.0p+0
  IL_03CD: ldc.i4.0
  IL_03CE: newobj 0x0A000129  // Avalonia.Controls.GridLength::.ctor
  IL_03D3: newobj 0x0A00012A  // Avalonia.Controls.RowDefinition::.ctor
  IL_03D8: callvirt 0x0A00012B  // ::Add
  IL_03DD: dup
  IL_03DE: ldc.r8 0x0.0p+0
  IL_03E7: ldc.i4.0
  IL_03E8: newobj 0x0A000129  // Avalonia.Controls.GridLength::.ctor
  IL_03ED: newobj 0x0A00012A  // Avalonia.Controls.RowDefinition::.ctor
  IL_03F2: callvirt 0x0A00012B  // ::Add
  IL_03F7: callvirt 0x0A00012C  // Avalonia.Controls.Grid::set_RowDefinitions
  IL_03FC: dup
  IL_03FD: ldc.r8 0x1.c000000000000p+2
  IL_0406: callvirt 0x0A00012D  // Avalonia.Controls.Grid::set_RowSpacing
  IL_040B: dup
  IL_040C: ldc.r8 0x0.0p+0
  IL_0415: ldc.r8 0x1.8000000000000p+2
  IL_041E: ldc.r8 0x0.0p+0
  IL_0427: ldc.r8 0x0.0p+0
  IL_0430: newobj 0x0A000090  // Avalonia.Thickness::.ctor
  IL_0435: callvirt 0x0A000126  // Avalonia.Layout.Layoutable::set_Margin
  IL_043A: dup
  IL_043B: dup
  IL_043C: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_0441: newobj 0x0A000132  // Avalonia.Controls.TextBlock::.ctor
  IL_0446: dup
  IL_0447: stloc.s 15
  IL_0449: dup
  IL_044A: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_044F: callvirt 0x0A000130  // ::Add
  IL_0454: pop
  IL_0455: ldloc.s 15
  IL_0457: dup
  IL_0458: ldstr 0x70001693  // "唯一 ID"
  IL_045D: callvirt 0x0A00010C  // Avalonia.Controls.TextBlock::set_Text
  IL_0462: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_0467: dup
  IL_0468: dup
  IL_0469: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_046E: newobj 0x0A000132  // Avalonia.Controls.TextBlock::.ctor
  IL_0473: dup
  IL_0474: stloc.s 16
  IL_0476: dup
  IL_0477: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_047C: callvirt 0x0A000130  // ::Add
  IL_0481: pop
  IL_0482: ldloc.s 16
  IL_0484: dup
  IL_0485: dup
  IL_0486: ldc.i4.1
  IL_0487: call 0x0A000146  // Avalonia.Controls.Grid::SetColumn
  IL_048C: ldstr 0x7000169F  // "默认语言"
  IL_0491: callvirt 0x0A00010C  // Avalonia.Controls.TextBlock::set_Text
  IL_0496: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_049B: dup
  IL_049C: dup
  IL_049D: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_04A2: newobj 0x0A00013B  // Avalonia.Controls.TextBox::.ctor
  IL_04A7: dup
  IL_04A8: stloc.s 17
  IL_04AA: dup
  IL_04AB: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_04B0: callvirt 0x0A000130  // ::Add
  IL_04B5: pop
  IL_04B6: ldloc.s 17
  IL_04B8: dup
  IL_04B9: dup
  IL_04BA: ldc.i4.1
  IL_04BB: call 0x0A00013A  // Avalonia.Controls.Grid::SetRow
  IL_04C0: dup
  IL_04C1: dup
  IL_04C2: ldstr 0x700014F5  // "Identity"
  IL_04C7: callvirt 0x0A00013C  // Avalonia.StyledElement::set_Name
  IL_04CC: stloc.s 13
  IL_04CE: ldloc.0
  IL_04CF: ldfld 0x0A00013D  // ::AvaloniaNameScope
  IL_04D4: ldstr 0x700014F5  // "Identity"
  IL_04D9: ldloc.s 13
  IL_04DB: callvirt 0x0A00013E  // Avalonia.Controls.INameScope::Register
  IL_04E0: ldstr 0x700016A9  // "例如，MoonArchive"
  IL_04E5: callvirt 0x0A00013F  // Avalonia.Controls.TextBox::set_PlaceholderText
  IL_04EA: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_04EF: dup
  IL_04F0: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_04F5: newobj 0x0A00013B  // Avalonia.Controls.TextBox::.ctor
  IL_04FA: dup
  IL_04FB: stloc.s 18
  IL_04FD: dup
  IL_04FE: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_0503: callvirt 0x0A000130  // ::Add
  IL_0508: pop
  IL_0509: ldloc.s 18
  IL_050B: dup
  IL_050C: dup
  IL_050D: ldc.i4.1
  IL_050E: call 0x0A00013A  // Avalonia.Controls.Grid::SetRow
  IL_0513: dup
  IL_0514: ldc.i4.1
  IL_0515: call 0x0A000146  // Avalonia.Controls.Grid::SetColumn
  IL_051A: dup
  IL_051B: dup
  IL_051C: ldstr 0x70001507  // "Language"
  IL_0521: callvirt 0x0A00013C  // Avalonia.StyledElement::set_Name
  IL_0526: stloc.s 13
  IL_0528: ldloc.0
  IL_0529: ldfld 0x0A00013D  // ::AvaloniaNameScope
  IL_052E: ldstr 0x70001507  // "Language"
  IL_0533: ldloc.s 13
  IL_0535: callvirt 0x0A00013E  // Avalonia.Controls.INameScope::Register
  IL_053A: dup
  IL_053B: ldstr 0x700012C3  // "cn"
  IL_0540: callvirt 0x0A00013F  // Avalonia.Controls.TextBox::set_PlaceholderText
  IL_0545: ldc.i4.s 32
  IL_0547: callvirt 0x0A000147  // Avalonia.Controls.TextBox::set_MaxLength
  IL_054C: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_0551: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_0556: dup
  IL_0557: dup
  IL_0558: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_055D: newobj 0x0A000132  // Avalonia.Controls.TextBlock::.ctor
  IL_0562: dup
  IL_0563: stloc.s 19
  IL_0565: dup
  IL_0566: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_056B: callvirt 0x0A000130  // ::Add
  IL_0570: pop
  IL_0571: ldloc.s 19
  IL_0573: dup
  IL_0574: dup
  IL_0575: callvirt 0x0A000137  // Avalonia.StyledElement::get_Classes
  IL_057A: ldstr 0x700006A6  // "muted"
  IL_057F: callvirt 0x0A000138  // Avalonia.Controls.Classes::Add
  IL_0584: dup
  IL_0585: ldc.i4.1
  IL_0586: callvirt 0x0A000136  // Avalonia.Controls.TextBlock::set_TextWrapping
  IL_058B: dup
  IL_058C: ldc.r8 0x1.8000000000000p+3
  IL_0595: callvirt 0x0A000133  // Avalonia.Controls.TextBlock::set_FontSize
  IL_059A: ldstr 0x700016C7  // "ID 建议使用英文、数字、下划线或连字符。常用语言代码有 cn、en、jp、kr。"
  IL_059F: callvirt 0x0A00010C  // Avalonia.Controls.TextBlock::set_Text
  IL_05A4: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_05A9: dup
  IL_05AA: dup
  IL_05AB: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_05B0: newobj 0x0A000132  // Avalonia.Controls.TextBlock::.ctor
  IL_05B5: dup
  IL_05B6: stloc.s 20
  IL_05B8: dup
  IL_05B9: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_05BE: callvirt 0x0A000130  // ::Add
  IL_05C3: pop
  IL_05C4: ldloc.s 20
  IL_05C6: dup
  IL_05C7: dup
  IL_05C8: ldstr 0x7000171B  // "项目简介（选填）"
  IL_05CD: callvirt 0x0A00010C  // Avalonia.Controls.TextBlock::set_Text
  IL_05D2: ldc.r8 0x0.0p+0
  IL_05DB: ldc.r8 0x1.c000000000000p+2
  IL_05E4: ldc.r8 0x0.0p+0
  IL_05ED: ldc.r8 0x0.0p+0
  IL_05F6: newobj 0x0A000090  // Avalonia.Thickness::.ctor
  IL_05FB: callvirt 0x0A000126  // Avalonia.Layout.Layoutable::set_Margin
  IL_0600: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_0605: dup
  IL_0606: dup
  IL_0607: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_060C: newobj 0x0A00013B  // Avalonia.Controls.TextBox::.ctor
  IL_0611: dup
  IL_0612: stloc.s 21
  IL_0614: dup
  IL_0615: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_061A: callvirt 0x0A000130  // ::Add
  IL_061F: pop
  IL_0620: ldloc.s 21
  IL_0622: dup
  IL_0623: dup
  IL_0624: dup
  IL_0625: ldstr 0x70001519  // "Summary"
  IL_062A: callvirt 0x0A00013C  // Avalonia.StyledElement::set_Name
  IL_062F: stloc.s 13
  IL_0631: ldloc.0
  IL_0632: ldfld 0x0A00013D  // ::AvaloniaNameScope
  IL_0637: ldstr 0x70001519  // "Summary"
  IL_063C: ldloc.s 13
  IL_063E: callvirt 0x0A00013E  // Avalonia.Controls.INameScope::Register
  IL_0643: dup
  IL_0644: ldc.i4.1
  IL_0645: callvirt 0x0A000148  // Avalonia.Controls.TextBox::set_AcceptsReturn
  IL_064A: dup
  IL_064B: ldc.r8 0x1.3800000000000p+6
  IL_0654: callvirt 0x0A00011E  // Avalonia.Layout.Layoutable::set_Height
  IL_0659: dup
  IL_065A: ldc.i4.1
  IL_065B: callvirt 0x0A000149  // Avalonia.Controls.TextBox::set_TextWrapping
  IL_0660: ldstr 0x7000172D  // "简要描述这个 Mod 的内容"
  IL_0665: callvirt 0x0A00013F  // Avalonia.Controls.TextBox::set_PlaceholderText
  IL_066A: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_066F: dup
  IL_0670: dup
  IL_0671: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_0676: newobj 0x0A00014A  // Avalonia.Controls.CheckBox::.ctor
  IL_067B: dup
  IL_067C: stloc.s 22
  IL_067E: dup
  IL_067F: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_0684: callvirt 0x0A000130  // ::Add
  IL_0689: pop
  IL_068A: ldloc.s 22
  IL_068C: dup
  IL_068D: dup
  IL_068E: dup
  IL_068F: ldstr 0x70001529  // "IncludeInvitation"
  IL_0694: callvirt 0x0A00013C  // Avalonia.StyledElement::set_Name
  IL_0699: stloc.s 13
  IL_069B: ldloc.0
  IL_069C: ldfld 0x0A00013D  // ::AvaloniaNameScope
  IL_06A1: ldstr 0x70001529  // "IncludeInvitation"
  IL_06A6: ldloc.s 13
  IL_06A8: callvirt 0x0A00013E  // Avalonia.Controls.INameScope::Register
  IL_06AD: ldstr 0x7000174B  // "完整接待示例（含基础示例、敌人、牌组、掉落和台词）"
  IL_06B2: callvirt 0x0A000125  // Avalonia.Controls.ContentControl::set_Content
  IL_06B7: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_06BC: dup
  IL_06BD: dup
  IL_06BE: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_06C3: newobj 0x0A00014A  // Avalonia.Controls.CheckBox::.ctor
  IL_06C8: dup
  IL_06C9: stloc.s 23
  IL_06CB: dup
  IL_06CC: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_06D1: callvirt 0x0A000130  // ::Add
  IL_06D6: pop
  IL_06D7: ldloc.s 23
  IL_06D9: dup
  IL_06DA: dup
  IL_06DB: dup
  IL_06DC: ldstr 0x7000154D  // "IncludeExample"
  IL_06E1: callvirt 0x0A00013C  // Avalonia.StyledElement::set_Name
  IL_06E6: stloc.s 13
  IL_06E8: ldloc.0
  IL_06E9: ldfld 0x0A00013D  // ::AvaloniaNameScope
  IL_06EE: ldstr 0x7000154D  // "IncludeExample"
  IL_06F3: ldloc.s 13
  IL_06F5: callvirt 0x0A00013E  // Avalonia.Controls.INameScope::Register
  IL_06FA: dup
  IL_06FB: ldstr 0x7000177F  // "加入示例数据（战斗书页、核心书页、被动各一项）"
  IL_0700: callvirt 0x0A000125  // Avalonia.Controls.ContentControl::set_Content
  IL_0705: ldstr 0x700017AF  // "提供用于练习编辑和打包的可修改记录，不含脚本和游戏资源。"
  IL_070A: call 0x0A00014B  // Avalonia.Controls.ToolTip::SetTip
  IL_070F: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_0714: dup
  IL_0715: dup
  IL_0716: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_071B: newobj 0x0A00014C  // Avalonia.Controls.Border::.ctor
  IL_0720: dup
  IL_0721: stloc.s 24
  IL_0723: dup
  IL_0724: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_0729: callvirt 0x0A000130  // ::Add
  IL_072E: pop
  IL_072F: ldloc.s 24
  IL_0731: dup
  IL_0732: stloc.s 25
  IL_0734: ldloc.0
  IL_0735: ldloc.s 25
  IL_0737: callvirt 0x0A00011B  // ::PushParent
  IL_073C: ldloc.s 25
  IL_073E: dup
  IL_073F: ldc.r8 0x1.0000000000000p+3
  IL_0748: ldc.r8 0x1.0000000000000p+3
  IL_0751: ldc.r8 0x1.0000000000000p+3
  IL_075A: ldc.r8 0x1.0000000000000p+3
  IL_0763: newobj 0x0A000095  // Avalonia.CornerRadius::.ctor
  IL_0768: callvirt 0x0A00014D  // Avalonia.Controls.Border::set_CornerRadius
  IL_076D: dup
  IL_076E: ldc.r8 0x1.8000000000000p+3
  IL_0777: ldc.r8 0x1.8000000000000p+3
  IL_0780: ldc.r8 0x1.8000000000000p+3
  IL_0789: ldc.r8 0x1.8000000000000p+3
  IL_0792: newobj 0x0A000090  // Avalonia.Thickness::.ctor
  IL_0797: callvirt 0x0A00014E  // Avalonia.Controls.Decorator::set_Padding
  IL_079C: dup
  IL_079D: ldsfld 0x0A0000A2  // Avalonia.Controls.Border::BackgroundProperty
  IL_07A2: ldstr 0x7000048E  // "PanelSecondaryBrush"
  IL_07A7: newobj 0x0A000089  // Avalonia.Markup.Xaml.MarkupExtensions.DynamicResourceExtension::.ctor
  IL_07AC: dup
  IL_07AD: pop
  IL_07AE: ldloc.0
  IL_07AF: ldloc.0
  IL_07B0: ldsfld 0x0A0000A2  // Avalonia.Controls.Border::BackgroundProperty
  IL_07B5: stfld 0x0A000121  // ::ProvideTargetProperty
  IL_07BA: callvirt 0x0A00008B  // Avalonia.Markup.Xaml.MarkupExtensions.DynamicResourceExtension::ProvideValue
  IL_07BF: ldloc.0
  IL_07C0: ldnull
  IL_07C1: stfld 0x0A000121  // ::ProvideTargetProperty
  IL_07C6: callvirt 0x0A000122  // Avalonia.AvaloniaObject::Bind
  IL_07CB: pop
  IL_07CC: dup
  IL_07CD: ldc.r8 0x0.0p+0
  IL_07D6: ldc.r8 0x1.4000000000000p+2
  IL_07DF: ldc.r8 0x0.0p+0
  IL_07E8: ldc.r8 0x0.0p+0
  IL_07F1: newobj 0x0A000090  // Avalonia.Thickness::.ctor
  IL_07F6: callvirt 0x0A000126  // Avalonia.Layout.Layoutable::set_Margin
  IL_07FB: dup
  IL_07FC: newobj 0x0A00012F  // Avalonia.Controls.StackPanel::.ctor
  IL_0801: dup
  IL_0802: stloc.s 26
  IL_0804: dup
  IL_0805: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_080A: callvirt 0x0A00014F  // Avalonia.Controls.Decorator::set_Child
  IL_080F: pop
  IL_0810: ldloc.s 26
  IL_0812: dup
  IL_0813: dup
  IL_0814: ldc.r8 0x1.4000000000000p+2
  IL_081D: callvirt 0x0A000131  // Avalonia.Controls.StackPanel::set_Spacing
  IL_0822: dup
  IL_0823: dup
  IL_0824: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_0829: newobj 0x0A000132  // Avalonia.Controls.TextBlock::.ctor
  IL_082E: dup
  IL_082F: stloc.s 27
  IL_0831: dup
  IL_0832: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_0837: callvirt 0x0A000130  // ::Add
  IL_083C: pop
  IL_083D: ldloc.s 27
  IL_083F: dup
  IL_0840: dup
  IL_0841: ldstr 0x700017E9  // "项目目录"
  IL_0846: callvirt 0x0A00010C  // Avalonia.Controls.TextBlock::set_Text
  IL_084B: dup
  IL_084C: callvirt 0x0A000137  // Avalonia.StyledElement::get_Classes
  IL_0851: ldstr 0x700006A6  // "muted"
  IL_0856: callvirt 0x0A000138  // Avalonia.Controls.Classes::Add
  IL_085B: ldc.r8 0x1.8000000000000p+3
  IL_0864: callvirt 0x0A000133  // Avalonia.Controls.TextBlock::set_FontSize
  IL_0869: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_086E: dup
  IL_086F: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_0874: newobj 0x0A000150  // Avalonia.Controls.SelectableTextBlock::.ctor
  IL_0879: dup
  IL_087A: stloc.s 28
  IL_087C: dup
  IL_087D: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_0882: callvirt 0x0A000130  // ::Add
  IL_0887: pop
  IL_0888: ldloc.s 28
  IL_088A: dup
  IL_088B: dup
  IL_088C: dup
  IL_088D: ldstr 0x7000156B  // "Destination"
  IL_0892: callvirt 0x0A00013C  // Avalonia.StyledElement::set_Name
  IL_0897: stloc.s 13
  IL_0899: ldloc.0
  IL_089A: ldfld 0x0A00013D  // ::AvaloniaNameScope
  IL_089F: ldstr 0x7000156B  // "Destination"
  IL_08A4: ldloc.s 13
  IL_08A6: callvirt 0x0A00013E  // Avalonia.Controls.INameScope::Register
  IL_08AB: dup
  IL_08AC: ldc.i4.1
  IL_08AD: callvirt 0x0A000136  // Avalonia.Controls.TextBlock::set_TextWrapping
  IL_08B2: ldc.r8 0x1.a000000000000p+3
  IL_08BB: callvirt 0x0A000133  // Avalonia.Controls.TextBlock::set_FontSize
  IL_08C0: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_08C5: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_08CA: ldloc.0
  IL_08CB: callvirt 0x0A000151  // ::PopParent
  IL_08D0: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_08D5: dup
  IL_08D6: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_08DB: newobj 0x0A000132  // Avalonia.Controls.TextBlock::.ctor
  IL_08E0: dup
  IL_08E1: stloc.s 29
  IL_08E3: dup
  IL_08E4: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_08E9: callvirt 0x0A000130  // ::Add
  IL_08EE: pop
  IL_08EF: ldloc.s 29
  IL_08F1: dup
  IL_08F2: dup
  IL_08F3: dup
  IL_08F4: ldstr 0x70001583  // "Feedback"
  IL_08F9: callvirt 0x0A00013C  // Avalonia.StyledElement::set_Name
  IL_08FE: stloc.s 13
  IL_0900: ldloc.0
  IL_0901: ldfld 0x0A00013D  // ::AvaloniaNameScope
  IL_0906: ldstr 0x70001583  // "Feedback"
  IL_090B: ldloc.s 13
  IL_090D: callvirt 0x0A00013E  // Avalonia.Controls.INameScope::Register
  IL_0912: dup
  IL_0913: ldc.i4 600
  IL_0918: callvirt 0x0A000134  // Avalonia.Controls.TextBlock::set_FontWeight
  IL_091D: dup
  IL_091E: ldc.i4.1
  IL_091F: callvirt 0x0A000136  // Avalonia.Controls.TextBlock::set_TextWrapping
  IL_0924: ldc.i4.0
  IL_0925: callvirt 0x0A00010D  // Avalonia.Visual::set_IsVisible
  IL_092A: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_092F: ldloc.0
  IL_0930: callvirt 0x0A000151  // ::PopParent
  IL_0935: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_093A: ldloc.0
  IL_093B: callvirt 0x0A000151  // ::PopParent
  IL_0940: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_0945: dup
  IL_0946: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_094B: newobj 0x0A00012F  // Avalonia.Controls.StackPanel::.ctor
  IL_0950: dup
  IL_0951: stloc.s 30
  IL_0953: dup
  IL_0954: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_0959: callvirt 0x0A000130  // ::Add
  IL_095E: pop
  IL_095F: ldloc.s 30
  IL_0961: dup
  IL_0962: dup
  IL_0963: ldc.i4.2
  IL_0964: call 0x0A00013A  // Avalonia.Controls.Grid::SetRow
  IL_0969: dup
  IL_096A: ldc.r8 0x1.0000000000000p+3
  IL_0973: callvirt 0x0A000131  // Avalonia.Controls.StackPanel::set_Spacing
  IL_0978: dup
  IL_0979: ldc.i4.0
  IL_097A: callvirt 0x0A000152  // Avalonia.Controls.StackPanel::set_Orientation
  IL_097F: dup
  IL_0980: ldc.i4.3
  IL_0981: callvirt 0x0A000153  // Avalonia.Layout.Layoutable::set_HorizontalAlignment
  IL_0986: dup
  IL_0987: dup
  IL_0988: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_098D: newobj 0x0A000154  // Avalonia.Controls.Button::.ctor
  IL_0992: dup
  IL_0993: stloc.s 31
  IL_0995: dup
  IL_0996: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_099B: callvirt 0x0A000130  // ::Add
  IL_09A0: pop
  IL_09A1: ldloc.s 31
  IL_09A3: dup
  IL_09A4: dup
  IL_09A5: ldstr 0x700017F3  // "取消"
  IL_09AA: callvirt 0x0A000125  // Avalonia.Controls.ContentControl::set_Content
  IL_09AF: dup
  IL_09B0: ldc.i4.1
  IL_09B1: callvirt 0x0A000155  // Avalonia.Controls.Button::set_IsCancel
  IL_09B6: ldloc.s 32
  IL_09B8: ldfld 0x0A000156  // Avalonia.Controls.Button::ClickEvent
  IL_09BD: ldloc.0
  IL_09BE: ldfld 0x0A000118  // ::RootObject
  IL_09C3: ldftn 0x060000DF  // RuinaModStudio.Views.CreateProjectWindow::Cancel_Click
  IL_09C9: newobj 0x0A000157  // ::.ctor
  IL_09CE: ldc.i4.5
  IL_09CF: ldc.i4.0
  IL_09D0: callvirt 0x0A000158  // Avalonia.Interactivity.Interactive::AddHandler
  IL_09D5: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_09DA: dup
  IL_09DB: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_09E0: newobj 0x0A000154  // Avalonia.Controls.Button::.ctor
  IL_09E5: dup
  IL_09E6: stloc.s 33
  IL_09E8: dup
  IL_09E9: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_09EE: callvirt 0x0A000130  // ::Add
  IL_09F3: pop
  IL_09F4: ldloc.s 33
  IL_09F6: dup
  IL_09F7: dup
  IL_09F8: ldstr 0x700017F9  // "创建项目"
  IL_09FD: callvirt 0x0A000125  // Avalonia.Controls.ContentControl::set_Content
  IL_0A02: dup
  IL_0A03: ldc.i4.1
  IL_0A04: callvirt 0x0A000159  // Avalonia.Controls.Button::set_IsDefault
  IL_0A09: dup
  IL_0A0A: dup
  IL_0A0B: ldstr 0x70001595  // "Create"
  IL_0A10: callvirt 0x0A00013C  // Avalonia.StyledElement::set_Name
  IL_0A15: stloc.s 13
  IL_0A17: ldloc.0
  IL_0A18: ldfld 0x0A00013D  // ::AvaloniaNameScope
  IL_0A1D: ldstr 0x70001595  // "Create"
  IL_0A22: ldloc.s 13
  IL_0A24: callvirt 0x0A00013E  // Avalonia.Controls.INameScope::Register
  IL_0A29: dup
  IL_0A2A: callvirt 0x0A000137  // Avalonia.StyledElement::get_Classes
  IL_0A2F: ldstr 0x7000068A  // "primary"
  IL_0A34: callvirt 0x0A000138  // Avalonia.Controls.Classes::Add
  IL_0A39: ldloc.s 32
  IL_0A3B: ldfld 0x0A000156  // Avalonia.Controls.Button::ClickEvent
  IL_0A40: ldloc.0
  IL_0A41: ldfld 0x0A000118  // ::RootObject
  IL_0A46: ldftn 0x060000E0  // RuinaModStudio.Views.CreateProjectWindow::Create_Click
  IL_0A4C: newobj 0x0A000157  // ::.ctor
  IL_0A51: ldc.i4.5
  IL_0A52: ldc.i4.0
  IL_0A53: callvirt 0x0A000158  // Avalonia.Interactivity.Interactive::AddHandler
  IL_0A58: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_0A5D: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_0A62: ldloc.0
  IL_0A63: callvirt 0x0A000151  // ::PopParent
  IL_0A68: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_0A6D: ldloc.0
  IL_0A6E: callvirt 0x0A000151  // ::PopParent
  IL_0A73: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_0A78: isinst 0x0100002C  // Avalonia.StyledElement
  IL_0A7D: dup
  IL_0A7E: stloc.s 34
  IL_0A80: brfalse IL_0A92
  IL_0A85: ldloc.s 34
  IL_0A87: ldloc.0
  IL_0A88: ldfld 0x0A00013D  // ::AvaloniaNameScope
  IL_0A8D: call 0x0A0000AA  // Avalonia.Controls.NameScope::SetNameScope
  IL_0A92: ldloc.0
  IL_0A93: ldfld 0x0A00013D  // ::AvaloniaNameScope
  IL_0A98: callvirt 0x0A0000AB  // Avalonia.Controls.INameScope::Complete
  IL_0A9D: ret
.end

.method 0x060000E6 RuinaModStudio.Views.CreateProjectWindow::!XamlIlPopulateTrampoline
.header 0x2 8 0x0
  IL_0000: ldsfld 0x04000037  // RuinaModStudio.Views.CreateProjectWindow::!XamlIlPopulateOverride
  IL_0005: brfalse IL_0016
  IL_000A: ldsfld 0x04000037  // RuinaModStudio.Views.CreateProjectWindow::!XamlIlPopulateOverride
  IL_000F: ldarg.0
  IL_0010: call 0x0A0000AC  // ::Invoke
  IL_0015: ret
  IL_0016: nop
  IL_0017: ldnull
  IL_0018: call 0x0A000080  // Avalonia.Markup.Xaml.XamlIl.Runtime.XamlIlRuntimeHelpers::CreateRootServiceProviderV3
  IL_001D: ldarg.0
  IL_001E: call 0x060000E5  // RuinaModStudio.Views.CreateProjectWindow::!XamlIlPopulate
  IL_0023: ret
.end

.method 0x060000E7 <Create_Click>d__8::MoveNext
.header 0x301b 8 0x1100001a
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04000038  // <Create_Click>d__8::<>1__state
  IL_0006: stloc.0
  IL_0007: ldarg.0
  IL_0008: ldfld 0x0400003A  // <Create_Click>d__8::<>4__this
  IL_000D: stloc.1
  IL_000E: ldloc.0
  IL_000F: brfalse.s IL_0039
  IL_0011: ldloc.1
  IL_0012: ldfld 0x0400002D  // RuinaModStudio.Views.CreateProjectWindow::_saving
  IL_0017: brtrue.s IL_0034
  IL_0019: ldloc.1
  IL_001A: call 0x0A00015A  // Avalonia.Controls.ContentControl::get_Content
  IL_001F: stloc.2
  IL_0020: ldarg.0
  IL_0021: ldloc.2
  IL_0022: isinst 0x010000A7  // Avalonia.Controls.Control
  IL_0027: stfld 0x0400003B  // <Create_Click>d__8::<panel>5__2
  IL_002C: ldarg.0
  IL_002D: ldfld 0x0400003B  // <Create_Click>d__8::<panel>5__2
  IL_0032: brtrue.s IL_0039
  IL_0034: leave IL_01D1
  IL_0039: nop
  IL_003A: ldloc.0
  IL_003B: brfalse IL_0133
  IL_0040: ldloc.1
  IL_0041: ldc.i4.1
  IL_0042: stfld 0x0400002D  // RuinaModStudio.Views.CreateProjectWindow::_saving
  IL_0047: ldarg.0
  IL_0048: ldfld 0x0400003B  // <Create_Click>d__8::<panel>5__2
  IL_004D: ldc.i4.0
  IL_004E: callvirt 0x0A00015B  // Avalonia.Input.InputElement::set_IsEnabled
  IL_0053: newobj 0x06000D1D  // RuinaModStudio.Services.ModProjectService::.ctor
  IL_0058: ldloc.1
  IL_0059: ldfld 0x0400002B  // RuinaModStudio.Views.CreateProjectWindow::_parent
  IL_005E: ldloc.1
  IL_005F: ldfld 0x0400002E  // RuinaModStudio.Views.CreateProjectWindow::ModTitle
  IL_0064: callvirt 0x0A000107  // Avalonia.Controls.TextBox::get_Text
  IL_0069: dup
  IL_006A: brtrue.s IL_0070
  IL_006C: pop
  IL_006D: ldnull
  IL_006E: br.s IL_0075
  IL_0070: call 0x0A000108  // System.String::Trim
  IL_0075: dup
  IL_0076: brtrue.s IL_007E
  IL_0078: pop
  IL_0079: ldstr 0x700012C1  // ""
  IL_007E: ldloc.1
  IL_007F: ldfld 0x0400002F  // RuinaModStudio.Views.CreateProjectWindow::Identity
  IL_0084: callvirt 0x0A000107  // Avalonia.Controls.TextBox::get_Text
  IL_0089: dup
  IL_008A: brtrue.s IL_0090
  IL_008C: pop
  IL_008D: ldnull
  IL_008E: br.s IL_0095
  IL_0090: call 0x0A000108  // System.String::Trim
  IL_0095: dup
  IL_0096: brtrue.s IL_009E
  IL_0098: pop
  IL_0099: ldstr 0x700012C1  // ""
  IL_009E: ldloc.1
  IL_009F: ldfld 0x04000031  // RuinaModStudio.Views.CreateProjectWindow::Summary
  IL_00A4: callvirt 0x0A000107  // Avalonia.Controls.TextBox::get_Text
  IL_00A9: dup
  IL_00AA: brtrue.s IL_00B2
  IL_00AC: pop
  IL_00AD: ldstr 0x700012C1  // ""
  IL_00B2: ldloc.1
  IL_00B3: ldfld 0x04000030  // RuinaModStudio.Views.CreateProjectWindow::Language
  IL_00B8: callvirt 0x0A000107  // Avalonia.Controls.TextBox::get_Text
  IL_00BD: dup
  IL_00BE: brtrue.s IL_00C4
  IL_00C0: pop
  IL_00C1: ldnull
  IL_00C2: br.s IL_00C9
  IL_00C4: call 0x0A000108  // System.String::Trim
  IL_00C9: dup
  IL_00CA: brtrue.s IL_00D2
  IL_00CC: pop
  IL_00CD: ldstr 0x700012C1  // ""
  IL_00D2: ldloc.1
  IL_00D3: ldfld 0x04000033  // RuinaModStudio.Views.CreateProjectWindow::IncludeExample
  IL_00D8: callvirt 0x0A00015C  // Avalonia.Controls.Primitives.ToggleButton::get_IsChecked
  IL_00DD: stloc.s 5
  IL_00DF: ldloca.s 5
  IL_00E1: call 0x0A00015D  // ::GetValueOrDefault
  IL_00E6: ldloc.1
  IL_00E7: ldfld 0x04000032  // RuinaModStudio.Views.CreateProjectWindow::IncludeInvitation
  IL_00EC: callvirt 0x0A00015C  // Avalonia.Controls.Primitives.ToggleButton::get_IsChecked
  IL_00F1: stloc.s 5
  IL_00F3: ldloca.s 5
  IL_00F5: call 0x0A00015D  // ::GetValueOrDefault
  IL_00FA: call 0x06000C93  // RuinaModStudio.Services.ModProjectService::CreateAsync
  IL_00FF: callvirt 0x0A0000D6  // ::GetAwaiter
  IL_0104: stloc.s 4
  IL_0106: ldloca.s 4
  IL_0108: call 0x0A00015E  // ::get_IsCompleted
  IL_010D: brtrue.s IL_0150
  IL_010F: ldarg.0
  IL_0110: ldc.i4.0
  IL_0111: dup
  IL_0112: stloc.0
  IL_0113: stfld 0x04000038  // <Create_Click>d__8::<>1__state
  IL_0118: ldarg.0
  IL_0119: ldloc.s 4
  IL_011B: stfld 0x0400003C  // <Create_Click>d__8::<>u__1
  IL_0120: ldarg.0
  IL_0121: ldflda 0x04000039  // <Create_Click>d__8::<>t__builder
  IL_0126: ldloca.s 4
  IL_0128: ldarg.0
  IL_0129: call 0x2B000017  // System.Runtime.CompilerServices.AsyncVoidMethodBuilder::AwaitUnsafeOnCompleted
  IL_012E: leave IL_01EB
  IL_0133: ldarg.0
  IL_0134: ldfld 0x0400003C  // <Create_Click>d__8::<>u__1
  IL_0139: stloc.s 4
  IL_013B: ldarg.0
  IL_013C: ldflda 0x0400003C  // <Create_Click>d__8::<>u__1
  IL_0141: initobj 0x1B000025
  IL_0147: ldarg.0
  IL_0148: ldc.i4.m1
  IL_0149: dup
  IL_014A: stloc.0
  IL_014B: stfld 0x04000038  // <Create_Click>d__8::<>1__state
  IL_0150: ldloca.s 4
  IL_0152: call 0x0A0000D7  // ::GetResult
  IL_0157: stloc.3
  IL_0158: ldloc.1
  IL_0159: ldc.i4.0
  IL_015A: stfld 0x0400002D  // RuinaModStudio.Views.CreateProjectWindow::_saving
  IL_015F: ldloc.1
  IL_0160: ldloc.3
  IL_0161: call 0x0A000160  // Avalonia.Controls.Window::Close
  IL_0166: leave.s IL_0195
  IL_0168: stloc.s 6
  IL_016A: ldloc.1
  IL_016B: ldfld 0x04000035  // RuinaModStudio.Views.CreateProjectWindow::Feedback
  IL_0170: ldloc.s 6
  IL_0172: callvirt 0x0A0000E5  // System.Exception::get_Message
  IL_0177: callvirt 0x0A00010C  // Avalonia.Controls.TextBlock::set_Text
  IL_017C: ldloc.1
  IL_017D: ldfld 0x04000035  // RuinaModStudio.Views.CreateProjectWindow::Feedback
  IL_0182: ldc.i4.1
  IL_0183: callvirt 0x0A00010D  // Avalonia.Visual::set_IsVisible
  IL_0188: ldloc.1
  IL_0189: ldfld 0x04000035  // RuinaModStudio.Views.CreateProjectWindow::Feedback
  IL_018E: call 0x0A000161  // Avalonia.Controls.ControlExtensions::BringIntoView
  IL_0193: leave.s IL_0195
  IL_0195: leave.s IL_01AF
  IL_0197: ldloc.0
  IL_0198: ldc.i4.0
  IL_0199: bge.s IL_01AE
  IL_019B: ldarg.0
  IL_019C: ldfld 0x0400003B  // <Create_Click>d__8::<panel>5__2
  IL_01A1: ldc.i4.1
  IL_01A2: callvirt 0x0A00015B  // Avalonia.Input.InputElement::set_IsEnabled
  IL_01A7: ldloc.1
  IL_01A8: ldc.i4.0
  IL_01A9: stfld 0x0400002D  // RuinaModStudio.Views.CreateProjectWindow::_saving
  IL_01AE: endfinally
  IL_01AF: leave.s IL_01D1
  IL_01B1: stloc.s 7
  IL_01B3: ldarg.0
  IL_01B4: ldc.i4.s -2
  IL_01B6: stfld 0x04000038  // <Create_Click>d__8::<>1__state
  IL_01BB: ldarg.0
  IL_01BC: ldnull
  IL_01BD: stfld 0x0400003B  // <Create_Click>d__8::<panel>5__2
  IL_01C2: ldarg.0
  IL_01C3: ldflda 0x04000039  // <Create_Click>d__8::<>t__builder
  IL_01C8: ldloc.s 7
  IL_01CA: call 0x0A000162  // System.Runtime.CompilerServices.AsyncVoidMethodBuilder::SetException
  IL_01CF: leave.s IL_01EB
  IL_01D1: ldarg.0
  IL_01D2: ldc.i4.s -2
  IL_01D4: stfld 0x04000038  // <Create_Click>d__8::<>1__state
  IL_01D9: ldarg.0
  IL_01DA: ldnull
  IL_01DB: stfld 0x0400003B  // <Create_Click>d__8::<panel>5__2
  IL_01E0: ldarg.0
  IL_01E1: ldflda 0x04000039  // <Create_Click>d__8::<>t__builder
  IL_01E6: call 0x0A000163  // System.Runtime.CompilerServices.AsyncVoidMethodBuilder::SetResult
  IL_01EB: ret
.eh.fat 0 58 302 360 45 16777305
.eh.fat 2 58 349 407 24 0
.eh.fat 0 14 419 433 32 16777305
.end

.method 0x060000E8 <Create_Click>d__8::SetStateMachine
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldflda 0x04000039  // <Create_Click>d__8::<>t__builder
  IL_0006: ldarg.1
  IL_0007: call 0x0A000165  // System.Runtime.CompilerServices.AsyncVoidMethodBuilder::SetStateMachine
  IL_000C: ret
.end
