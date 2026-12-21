
.method 0x06000B85 RuinaModStudio.Views.StudioPanel::get_Body
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04000EB7  // RuinaModStudio.Views.StudioPanel::<Body>k__BackingField
  IL_0006: ret
.end

.method 0x06000B86 RuinaModStudio.Views.StudioPanel::get_Actions
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04000EB8  // RuinaModStudio.Views.StudioPanel::<Actions>k__BackingField
  IL_0006: ret
.end

.method 0x06000B87 RuinaModStudio.Views.StudioPanel::get_Status
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04000EB9  // RuinaModStudio.Views.StudioPanel::<Status>k__BackingField
  IL_0006: ret
.end

.method 0x06000B88 RuinaModStudio.Views.StudioPanel::.ctor
.header 0x3013 6 0x1100037a
  IL_0000: ldarg.0
  IL_0001: newobj 0x0A00012F  // Avalonia.Controls.StackPanel::.ctor
  IL_0006: dup
  IL_0007: ldc.r8 0x1.4000000000000p+3
  IL_0010: callvirt 0x0A000131  // Avalonia.Controls.StackPanel::set_Spacing
  IL_0015: stfld 0x04000EB7  // RuinaModStudio.Views.StudioPanel::<Body>k__BackingField
  IL_001A: ldarg.0
  IL_001B: newobj 0x0A00029A  // Avalonia.Controls.WrapPanel::.ctor
  IL_0020: stfld 0x04000EB8  // RuinaModStudio.Views.StudioPanel::<Actions>k__BackingField
  IL_0025: ldarg.0
  IL_0026: ldstr 0x700012C1  // ""
  IL_002B: call 0x06000B89  // RuinaModStudio.Views.StudioPanel::Note
  IL_0030: stfld 0x04000EB9  // RuinaModStudio.Views.StudioPanel::<Status>k__BackingField
  IL_0035: ldarg.0
  IL_0036: call 0x0A000101  // Avalonia.Controls.Window::.ctor
  IL_003B: ldarg.0
  IL_003C: ldarg.1
  IL_003D: call 0x0A00011C  // Avalonia.Controls.Window::set_Title
  IL_0042: ldarg.0
  IL_0043: ldarg.3
  IL_0044: call 0x0A00011D  // Avalonia.Layout.Layoutable::set_Width
  IL_0049: ldarg.0
  IL_004A: ldarg.s 4
  IL_004C: call 0x0A00011E  // Avalonia.Layout.Layoutable::set_Height
  IL_0051: ldarg.0
  IL_0052: ldc.r8 0x1.8600000000000p+8
  IL_005B: call 0x0A000120  // Avalonia.Layout.Layoutable::set_MinHeight
  IL_0060: ldarg.0
  IL_0061: ldc.r8 0x1.d600000000000p+8
  IL_006A: call 0x0A00011F  // Avalonia.Layout.Layoutable::set_MinWidth
  IL_006F: ldarg.0
  IL_0070: ldc.i4.2
  IL_0071: call 0x0A000123  // Avalonia.Controls.Window::set_WindowStartupLocation
  IL_0076: newobj 0x0A000124  // Avalonia.Controls.Grid::.ctor
  IL_007B: dup
  IL_007C: ldstr 0x70018CA4  // "Auto,*,Auto,Auto"
  IL_0081: newobj 0x0A000706  // Avalonia.Controls.RowDefinitions::.ctor
  IL_0086: callvirt 0x0A00012C  // Avalonia.Controls.Grid::set_RowDefinitions
  IL_008B: dup
  IL_008C: ldc.r8 0x1.4000000000000p+3
  IL_0095: callvirt 0x0A00012D  // Avalonia.Controls.Grid::set_RowSpacing
  IL_009A: dup
  IL_009B: ldc.r8 0x1.4000000000000p+4
  IL_00A4: newobj 0x0A0003E9  // Avalonia.Thickness::.ctor
  IL_00A9: callvirt 0x0A000126  // Avalonia.Layout.Layoutable::set_Margin
  IL_00AE: stloc.0
  IL_00AF: ldloc.0
  IL_00B0: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_00B5: newobj 0x0A00012F  // Avalonia.Controls.StackPanel::.ctor
  IL_00BA: dup
  IL_00BB: ldc.r8 0x1.4000000000000p+2
  IL_00C4: callvirt 0x0A000131  // Avalonia.Controls.StackPanel::set_Spacing
  IL_00C9: dup
  IL_00CA: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_00CF: newobj 0x0A000132  // Avalonia.Controls.TextBlock::.ctor
  IL_00D4: dup
  IL_00D5: ldarg.1
  IL_00D6: callvirt 0x0A00010C  // Avalonia.Controls.TextBlock::set_Text
  IL_00DB: dup
  IL_00DC: ldc.r8 0x1.4000000000000p+4
  IL_00E5: callvirt 0x0A000133  // Avalonia.Controls.TextBlock::set_FontSize
  IL_00EA: dup
  IL_00EB: ldc.i4 700
  IL_00F0: callvirt 0x0A000134  // Avalonia.Controls.TextBlock::set_FontWeight
  IL_00F5: callvirt 0x0A000130  // ::Add
  IL_00FA: dup
  IL_00FB: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_0100: ldarg.2
  IL_0101: call 0x06000B89  // RuinaModStudio.Views.StudioPanel::Note
  IL_0106: callvirt 0x0A000130  // ::Add
  IL_010B: callvirt 0x0A000130  // ::Add
  IL_0110: newobj 0x0A000139  // Avalonia.Controls.ScrollViewer::.ctor
  IL_0115: dup
  IL_0116: ldarg.0
  IL_0117: call 0x06000B85  // RuinaModStudio.Views.StudioPanel::get_Body
  IL_011C: callvirt 0x0A000125  // Avalonia.Controls.ContentControl::set_Content
  IL_0121: stloc.1
  IL_0122: ldloc.1
  IL_0123: ldc.i4.1
  IL_0124: call 0x0A00013A  // Avalonia.Controls.Grid::SetRow
  IL_0129: ldarg.0
  IL_012A: call 0x06000B87  // RuinaModStudio.Views.StudioPanel::get_Status
  IL_012F: ldc.i4.2
  IL_0130: call 0x0A00013A  // Avalonia.Controls.Grid::SetRow
  IL_0135: ldarg.0
  IL_0136: call 0x06000B86  // RuinaModStudio.Views.StudioPanel::get_Actions
  IL_013B: ldc.i4.3
  IL_013C: call 0x0A00013A  // Avalonia.Controls.Grid::SetRow
  IL_0141: ldloc.0
  IL_0142: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_0147: ldloc.1
  IL_0148: callvirt 0x0A000130  // ::Add
  IL_014D: ldloc.0
  IL_014E: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_0153: ldarg.0
  IL_0154: call 0x06000B87  // RuinaModStudio.Views.StudioPanel::get_Status
  IL_0159: callvirt 0x0A000130  // ::Add
  IL_015E: ldloc.0
  IL_015F: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_0164: ldarg.0
  IL_0165: call 0x06000B86  // RuinaModStudio.Views.StudioPanel::get_Actions
  IL_016A: callvirt 0x0A000130  // ::Add
  IL_016F: ldarg.0
  IL_0170: ldarg.0
  IL_0171: ldftn 0x06000B8D  // RuinaModStudio.Views.StudioPanel::<.ctor>b__9_0
  IL_0177: newobj 0x0A000104  // ::.ctor
  IL_017C: call 0x0A000105  // Avalonia.Controls.Window::add_Closing
  IL_0181: ldarg.0
  IL_0182: ldloc.0
  IL_0183: call 0x0A000125  // Avalonia.Controls.ContentControl::set_Content
  IL_0188: ret
.end

.method 0x06000B89 RuinaModStudio.Views.StudioPanel::Note
.header 0x2 8 0x0
  IL_0000: newobj 0x0A000132  // Avalonia.Controls.TextBlock::.ctor
  IL_0005: dup
  IL_0006: ldarg.0
  IL_0007: callvirt 0x0A00010C  // Avalonia.Controls.TextBlock::set_Text
  IL_000C: dup
  IL_000D: ldc.i4.1
  IL_000E: callvirt 0x0A000136  // Avalonia.Controls.TextBlock::set_TextWrapping
  IL_0013: dup
  IL_0014: callvirt 0x0A000137  // Avalonia.StyledElement::get_Classes
  IL_0019: ldstr 0x700006A6  // "muted"
  IL_001E: callvirt 0x0A00024D  // ::Add
  IL_0023: ret
.end

.method 0x06000B8A RuinaModStudio.Views.StudioPanel::Command
.header 0x3013 6 0x1100037b
  IL_0000: newobj 0x06000B8E  // <>c__DisplayClass11_0::.ctor
  IL_0005: stloc.0
  IL_0006: ldloc.0
  IL_0007: ldarg.2
  IL_0008: stfld 0x04000EBA  // <>c__DisplayClass11_0::action
  IL_000D: newobj 0x0A000154  // Avalonia.Controls.Button::.ctor
  IL_0012: dup
  IL_0013: ldarg.1
  IL_0014: callvirt 0x0A000125  // Avalonia.Controls.ContentControl::set_Content
  IL_0019: dup
  IL_001A: ldc.r8 0x0.0p+0
  IL_0023: ldc.r8 0x0.0p+0
  IL_002C: ldc.r8 0x1.8000000000000p+2
  IL_0035: ldc.r8 0x1.0000000000000p+2
  IL_003E: newobj 0x0A000090  // Avalonia.Thickness::.ctor
  IL_0043: callvirt 0x0A000126  // Avalonia.Layout.Layoutable::set_Margin
  IL_0048: stloc.1
  IL_0049: ldarg.3
  IL_004A: brfalse.s IL_005C
  IL_004C: ldloc.1
  IL_004D: callvirt 0x0A000137  // Avalonia.StyledElement::get_Classes
  IL_0052: ldstr 0x7000068A  // "primary"
  IL_0057: callvirt 0x0A00024D  // ::Add
  IL_005C: ldloc.1
  IL_005D: ldloc.0
  IL_005E: ldftn 0x06000B8F  // <>c__DisplayClass11_0::<Command>b__0
  IL_0064: newobj 0x0A000157  // ::.ctor
  IL_0069: callvirt 0x0A000245  // Avalonia.Controls.Button::add_Click
  IL_006E: ldarg.0
  IL_006F: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_0074: ldloc.1
  IL_0075: callvirt 0x0A000130  // ::Add
  IL_007A: ldloc.1
  IL_007B: ret
.end

.method 0x06000B8B RuinaModStudio.Views.StudioPanel::Run
.header 0x3013 4 0x1100037c
  IL_0000: newobj 0x06000B90  // <>c__DisplayClass12_0::.ctor
  IL_0005: stloc.0
  IL_0006: ldloc.0
  IL_0007: ldarg.0
  IL_0008: stfld 0x04000EBB  // <>c__DisplayClass12_0::<>4__this
  IL_000D: ldloc.0
  IL_000E: ldarg.2
  IL_000F: stfld 0x04000EBC  // <>c__DisplayClass12_0::action
  IL_0014: ldarg.0
  IL_0015: call 0x06000B86  // RuinaModStudio.Views.StudioPanel::get_Actions
  IL_001A: ldarg.1
  IL_001B: ldloc.0
  IL_001C: ldftn 0x06000B91  // <>c__DisplayClass12_0::<Run>b__0
  IL_0022: newobj 0x0A0001A3  // System.Action::.ctor
  IL_0027: ldarg.3
  IL_0028: call 0x06000B8A  // RuinaModStudio.Views.StudioPanel::Command
  IL_002D: ret
.end

.method 0x06000B8C RuinaModStudio.Views.StudioPanel::Field
.header 0x3013 3 0x1100037d
  IL_0000: ldarg.0
  IL_0001: call 0x06000B85  // RuinaModStudio.Views.StudioPanel::get_Body
  IL_0006: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_000B: ldarg.1
  IL_000C: call 0x06000B89  // RuinaModStudio.Views.StudioPanel::Note
  IL_0011: callvirt 0x0A000130  // ::Add
  IL_0016: newobj 0x0A00013B  // Avalonia.Controls.TextBox::.ctor
  IL_001B: dup
  IL_001C: ldarg.2
  IL_001D: callvirt 0x0A000106  // Avalonia.Controls.TextBox::set_Text
  IL_0022: dup
  IL_0023: ldarg.3
  IL_0024: callvirt 0x0A00013F  // Avalonia.Controls.TextBox::set_PlaceholderText
  IL_0029: stloc.0
  IL_002A: ldarg.0
  IL_002B: call 0x06000B85  // RuinaModStudio.Views.StudioPanel::get_Body
  IL_0030: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_0035: ldloc.0
  IL_0036: callvirt 0x0A000130  // ::Add
  IL_003B: ldloc.0
  IL_003C: ret
.end

.method 0x06000B8D RuinaModStudio.Views.StudioPanel::<.ctor>b__9_0
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x06000B86  // RuinaModStudio.Views.StudioPanel::get_Actions
  IL_0006: callvirt 0x0A00056F  // Avalonia.Input.InputElement::get_IsEnabled
  IL_000B: brtrue.s IL_0014
  IL_000D: ldarg.2
  IL_000E: ldc.i4.1
  IL_000F: callvirt 0x0A000116  // System.ComponentModel.CancelEventArgs::set_Cancel
  IL_0014: ret
.end

.method 0x06000B8F <>c__DisplayClass11_0::<Command>b__0
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04000EBA  // <>c__DisplayClass11_0::action
  IL_0006: callvirt 0x0A0001DB  // System.Action::Invoke
  IL_000B: ret
.end

.method 0x06000B91 <>c__DisplayClass12_0::<Run>b__0
.header 0x3013 2 0x1100037e
  IL_0000: ldloca.s 0
  IL_0002: call 0x0A00010F  // System.Runtime.CompilerServices.AsyncVoidMethodBuilder::Create
  IL_0007: stfld 0x04000EBE  // <<Run>b__0>d::<>t__builder
  IL_000C: ldloca.s 0
  IL_000E: ldarg.0
  IL_000F: stfld 0x04000EBF  // <<Run>b__0>d::<>4__this
  IL_0014: ldloca.s 0
  IL_0016: ldc.i4.m1
  IL_0017: stfld 0x04000EBD  // <<Run>b__0>d::<>1__state
  IL_001C: ldloca.s 0
  IL_001E: ldflda 0x04000EBE  // <<Run>b__0>d::<>t__builder
  IL_0023: ldloca.s 0
  IL_0025: call 0x2B00048C  // System.Runtime.CompilerServices.AsyncVoidMethodBuilder::Start
  IL_002A: ret
.end

.method 0x06000B92 <<Run>b__0>d::MoveNext
.header 0x301b 4 0x1100037f
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04000EBD  // <<Run>b__0>d::<>1__state
  IL_0006: stloc.0
  IL_0007: ldarg.0
  IL_0008: ldfld 0x04000EBF  // <<Run>b__0>d::<>4__this
  IL_000D: stloc.1
  IL_000E: ldloc.0
  IL_000F: brfalse.s IL_004C
  IL_0011: ldloc.1
  IL_0012: ldfld 0x04000EBB  // <>c__DisplayClass12_0::<>4__this
  IL_0017: call 0x06000B86  // RuinaModStudio.Views.StudioPanel::get_Actions
  IL_001C: callvirt 0x0A00056F  // Avalonia.Input.InputElement::get_IsEnabled
  IL_0021: brtrue.s IL_0028
  IL_0023: leave IL_0113
  IL_0028: ldloc.1
  IL_0029: ldfld 0x04000EBB  // <>c__DisplayClass12_0::<>4__this
  IL_002E: call 0x06000B86  // RuinaModStudio.Views.StudioPanel::get_Actions
  IL_0033: ldloc.1
  IL_0034: ldfld 0x04000EBB  // <>c__DisplayClass12_0::<>4__this
  IL_0039: call 0x06000B85  // RuinaModStudio.Views.StudioPanel::get_Body
  IL_003E: ldc.i4.0
  IL_003F: dup
  IL_0040: stloc.2
  IL_0041: callvirt 0x0A00015B  // Avalonia.Input.InputElement::set_IsEnabled
  IL_0046: ldloc.2
  IL_0047: callvirt 0x0A00015B  // Avalonia.Input.InputElement::set_IsEnabled
  IL_004C: nop
  IL_004D: ldloc.0
  IL_004E: brfalse.s IL_008D
  IL_0050: ldloc.1
  IL_0051: ldfld 0x04000EBC  // <>c__DisplayClass12_0::action
  IL_0056: callvirt 0x0A000569  // ::Invoke
  IL_005B: callvirt 0x0A0000D8  // System.Threading.Tasks.Task::GetAwaiter
  IL_0060: stloc.3
  IL_0061: ldloca.s 3
  IL_0063: call 0x0A00023C  // System.Runtime.CompilerServices.TaskAwaiter::get_IsCompleted
  IL_0068: brtrue.s IL_00A9
  IL_006A: ldarg.0
  IL_006B: ldc.i4.0
  IL_006C: dup
  IL_006D: stloc.0
  IL_006E: stfld 0x04000EBD  // <<Run>b__0>d::<>1__state
  IL_0073: ldarg.0
  IL_0074: ldloc.3
  IL_0075: stfld 0x04000EC0  // <<Run>b__0>d::<>u__1
  IL_007A: ldarg.0
  IL_007B: ldflda 0x04000EBE  // <<Run>b__0>d::<>t__builder
  IL_0080: ldloca.s 3
  IL_0082: ldarg.0
  IL_0083: call 0x2B00048D  // System.Runtime.CompilerServices.AsyncVoidMethodBuilder::AwaitUnsafeOnCompleted
  IL_0088: leave IL_0126
  IL_008D: ldarg.0
  IL_008E: ldfld 0x04000EC0  // <<Run>b__0>d::<>u__1
  IL_0093: stloc.3
  IL_0094: ldarg.0
  IL_0095: ldflda 0x04000EC0  // <<Run>b__0>d::<>u__1
  IL_009A: initobj 0x01000070  // System.Runtime.CompilerServices.TaskAwaiter
  IL_00A0: ldarg.0
  IL_00A1: ldc.i4.m1
  IL_00A2: dup
  IL_00A3: stloc.0
  IL_00A4: stfld 0x04000EBD  // <<Run>b__0>d::<>1__state
  IL_00A9: ldloca.s 3
  IL_00AB: call 0x0A0000D9  // System.Runtime.CompilerServices.TaskAwaiter::GetResult
  IL_00B0: leave.s IL_00CD
  IL_00B2: stloc.s 4
  IL_00B4: ldloc.1
  IL_00B5: ldfld 0x04000EBB  // <>c__DisplayClass12_0::<>4__this
  IL_00BA: call 0x06000B87  // RuinaModStudio.Views.StudioPanel::get_Status
  IL_00BF: ldloc.s 4
  IL_00C1: callvirt 0x0A0000E5  // System.Exception::get_Message
  IL_00C6: callvirt 0x0A00010C  // Avalonia.Controls.TextBlock::set_Text
  IL_00CB: leave.s IL_00CD
  IL_00CD: leave.s IL_00F8
  IL_00CF: ldloc.0
  IL_00D0: ldc.i4.0
  IL_00D1: bge.s IL_00F7
  IL_00D3: ldloc.1
  IL_00D4: ldfld 0x04000EBB  // <>c__DisplayClass12_0::<>4__this
  IL_00D9: call 0x06000B86  // RuinaModStudio.Views.StudioPanel::get_Actions
  IL_00DE: ldloc.1
  IL_00DF: ldfld 0x04000EBB  // <>c__DisplayClass12_0::<>4__this
  IL_00E4: call 0x06000B85  // RuinaModStudio.Views.StudioPanel::get_Body
  IL_00E9: ldc.i4.1
  IL_00EA: dup
  IL_00EB: stloc.2
  IL_00EC: callvirt 0x0A00015B  // Avalonia.Input.InputElement::set_IsEnabled
  IL_00F1: ldloc.2
  IL_00F2: callvirt 0x0A00015B  // Avalonia.Input.InputElement::set_IsEnabled
  IL_00F7: endfinally
  IL_00F8: leave.s IL_0113
  IL_00FA: stloc.s 5
  IL_00FC: ldarg.0
  IL_00FD: ldc.i4.s -2
  IL_00FF: stfld 0x04000EBD  // <<Run>b__0>d::<>1__state
  IL_0104: ldarg.0
  IL_0105: ldflda 0x04000EBE  // <<Run>b__0>d::<>t__builder
  IL_010A: ldloc.s 5
  IL_010C: call 0x0A000162  // System.Runtime.CompilerServices.AsyncVoidMethodBuilder::SetException
  IL_0111: leave.s IL_0126
  IL_0113: ldarg.0
  IL_0114: ldc.i4.s -2
  IL_0116: stfld 0x04000EBD  // <<Run>b__0>d::<>1__state
  IL_011B: ldarg.0
  IL_011C: ldflda 0x04000EBE  // <<Run>b__0>d::<>t__builder
  IL_0121: call 0x0A000163  // System.Runtime.CompilerServices.AsyncVoidMethodBuilder::SetResult
  IL_0126: ret
.eh.small 0 77 101 178 27 16777305
.eh.small 2 77 130 207 41 0
.eh.small 0 14 236 250 25 16777305
.end

.method 0x06000B93 <<Run>b__0>d::SetStateMachine
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldflda 0x04000EBE  // <<Run>b__0>d::<>t__builder
  IL_0006: ldarg.1
  IL_0007: call 0x0A000165  // System.Runtime.CompilerServices.AsyncVoidMethodBuilder::SetStateMachine
  IL_000C: ret
.end
