
.method 0x06000107 RuinaModStudio.Views.DiceEditorWindow::ConfigureEffects
.header 0x3013 4 0x1100000a
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04000060  // RuinaModStudio.Views.DiceEditorWindow::ActionScriptPanel
  IL_0006: ldarg.0
  IL_0007: ldfld 0x0400005E  // RuinaModStudio.Views.DiceEditorWindow::ScriptPanel
  IL_000C: ldarg.1
  IL_000D: dup
  IL_000E: stloc.0
  IL_000F: callvirt 0x0A00010D  // Avalonia.Visual::set_IsVisible
  IL_0014: ldloc.0
  IL_0015: callvirt 0x0A00010D  // Avalonia.Visual::set_IsVisible
  IL_001A: ldarg.0
  IL_001B: ldfld 0x04000062  // RuinaModStudio.Views.DiceEditorWindow::SelectDicePreset
  IL_0020: ldarg.0
  IL_0021: ldfld 0x04000063  // RuinaModStudio.Views.DiceEditorWindow::ClearDicePreset
  IL_0026: ldarg.2
  IL_0027: dup
  IL_0028: stloc.0
  IL_0029: callvirt 0x0A00010D  // Avalonia.Visual::set_IsVisible
  IL_002E: ldloc.0
  IL_002F: callvirt 0x0A00010D  // Avalonia.Visual::set_IsVisible
  IL_0034: ret
.end

.method 0x06000108 RuinaModStudio.Views.DiceEditorWindow::ChoosePreset_Click
.header 0x3013 2 0x1100001d
  IL_0000: ldloca.s 0
  IL_0002: call 0x0A00010F  // System.Runtime.CompilerServices.AsyncVoidMethodBuilder::Create
  IL_0007: stfld 0x0400006F  // <ChoosePreset_Click>d__9::<>t__builder
  IL_000C: ldloca.s 0
  IL_000E: ldarg.0
  IL_000F: stfld 0x04000070  // <ChoosePreset_Click>d__9::<>4__this
  IL_0014: ldloca.s 0
  IL_0016: ldc.i4.m1
  IL_0017: stfld 0x0400006E  // <ChoosePreset_Click>d__9::<>1__state
  IL_001C: ldloca.s 0
  IL_001E: ldflda 0x0400006F  // <ChoosePreset_Click>d__9::<>t__builder
  IL_0023: ldloca.s 0
  IL_0025: call 0x2B00001A  // System.Runtime.CompilerServices.AsyncVoidMethodBuilder::Start
  IL_002A: ret
.end

.method 0x06000109 RuinaModStudio.Views.DiceEditorWindow::ClearPreset_Click
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x0400005F  // RuinaModStudio.Views.DiceEditorWindow::Script
  IL_0006: ldstr 0x700012C1  // ""
  IL_000B: callvirt 0x0A000106  // Avalonia.Controls.TextBox::set_Text
  IL_0010: ret
.end

.method 0x0600010A RuinaModStudio.Views.DiceEditorWindow::.ctor
.header 0x3013 5 0x1100001e
  IL_0000: ldarg.0
  IL_0001: newobj 0x0A000183  // ::.ctor
  IL_0006: stfld 0x04000044  // RuinaModStudio.Views.DiceEditorWindow::_rows
  IL_000B: ldarg.0
  IL_000C: ldc.i4.s 9
  IL_000E: newarr 0x01000006  // System.String
  IL_0013: stfld 0x04000046  // RuinaModStudio.Views.DiceEditorWindow::_displayed
  IL_0018: ldarg.0
  IL_0019: ldstr 0x700012C1  // ""
  IL_001E: stfld 0x04000049  // RuinaModStudio.Views.DiceEditorWindow::_original
  IL_0023: ldarg.0
  IL_0024: ldstr 0x700012C1  // ""
  IL_0029: stfld 0x0400004A  // RuinaModStudio.Views.DiceEditorWindow::_initialFormatted
  IL_002E: ldarg.0
  IL_002F: call 0x0A000101  // Avalonia.Controls.Window::.ctor
  IL_0034: ldarg.0
  IL_0035: ldc.i4.1
  IL_0036: call 0x0600011B  // RuinaModStudio.Views.DiceEditorWindow::InitializeComponent
  IL_003B: ldarg.0
  IL_003C: ldc.i4.s 9
  IL_003E: newarr 0x0100004E  // Avalonia.Controls.TextBox
  IL_0043: dup
  IL_0044: ldc.i4.0
  IL_0045: ldarg.0
  IL_0046: ldfld 0x04000057  // RuinaModStudio.Views.DiceEditorWindow::Minimum
  IL_004B: stelem.ref
  IL_004C: dup
  IL_004D: ldc.i4.1
  IL_004E: ldarg.0
  IL_004F: ldfld 0x04000058  // RuinaModStudio.Views.DiceEditorWindow::Maximum
  IL_0054: stelem.ref
  IL_0055: dup
  IL_0056: ldc.i4.2
  IL_0057: ldarg.0
  IL_0058: ldfld 0x0400005A  // RuinaModStudio.Views.DiceEditorWindow::Kind
  IL_005D: stelem.ref
  IL_005E: dup
  IL_005F: ldc.i4.3
  IL_0060: ldarg.0
  IL_0061: ldfld 0x0400005B  // RuinaModStudio.Views.DiceEditorWindow::Detail
  IL_0066: stelem.ref
  IL_0067: dup
  IL_0068: ldc.i4.4
  IL_0069: ldarg.0
  IL_006A: ldfld 0x0400005C  // RuinaModStudio.Views.DiceEditorWindow::Motion
  IL_006F: stelem.ref
  IL_0070: dup
  IL_0071: ldc.i4.5
  IL_0072: ldarg.0
  IL_0073: ldfld 0x0400005D  // RuinaModStudio.Views.DiceEditorWindow::EffectRes
  IL_0078: stelem.ref
  IL_0079: dup
  IL_007A: ldc.i4.6
  IL_007B: ldarg.0
  IL_007C: ldfld 0x0400005F  // RuinaModStudio.Views.DiceEditorWindow::Script
  IL_0081: stelem.ref
  IL_0082: dup
  IL_0083: ldc.i4.7
  IL_0084: ldarg.0
  IL_0085: ldfld 0x04000064  // RuinaModStudio.Views.DiceEditorWindow::Description
  IL_008A: stelem.ref
  IL_008B: dup
  IL_008C: ldc.i4.8
  IL_008D: ldarg.0
  IL_008E: ldfld 0x04000061  // RuinaModStudio.Views.DiceEditorWindow::ActionScript
  IL_0093: stelem.ref
  IL_0094: stfld 0x04000045  // RuinaModStudio.Views.DiceEditorWindow::_fields
  IL_0099: ldarg.0
  IL_009A: ldfld 0x0400004D  // RuinaModStudio.Views.DiceEditorWindow::Preset
  IL_009F: ldsfld 0x04000043  // RuinaModStudio.Views.DiceEditorWindow::Presets
  IL_00A4: ldsfld 0x04000068  // <>c::<>9__11_0
  IL_00A9: dup
  IL_00AA: brtrue.s IL_00C3
  IL_00AC: pop
  IL_00AD: ldsfld 0x04000067  // <>c::<>9
  IL_00B2: ldftn 0x06000123  // <>c::<.ctor>b__11_0
  IL_00B8: newobj 0x0A000184  // ::.ctor
  IL_00BD: dup
  IL_00BE: stsfld 0x04000068  // <>c::<>9__11_0
  IL_00C3: call 0x2B00001B  // System.Linq.Enumerable::Select
  IL_00C8: call 0x2B000003  // System.Linq.Enumerable::ToArray
  IL_00CD: callvirt 0x0A000186  // Avalonia.Controls.ItemsControl::set_ItemsSource
  IL_00D2: ldarg.0
  IL_00D3: ldfld 0x0400004D  // RuinaModStudio.Views.DiceEditorWindow::Preset
  IL_00D8: ldc.i4.0
  IL_00D9: callvirt 0x0A000187  // Avalonia.Controls.Primitives.SelectingItemsControl::set_SelectedIndex
  IL_00DE: ldarg.0
  IL_00DF: ldfld 0x0400004E  // RuinaModStudio.Views.DiceEditorWindow::Order
  IL_00E4: ldarg.0
  IL_00E5: ldfld 0x04000044  // RuinaModStudio.Views.DiceEditorWindow::_rows
  IL_00EA: callvirt 0x0A000186  // Avalonia.Controls.ItemsControl::set_ItemsSource
  IL_00EF: ldarg.0
  IL_00F0: ldfld 0x04000045  // RuinaModStudio.Views.DiceEditorWindow::_fields
  IL_00F5: stloc.0
  IL_00F6: ldc.i4.0
  IL_00F7: stloc.1
  IL_00F8: br.s IL_0112
  IL_00FA: ldloc.0
  IL_00FB: ldloc.1
  IL_00FC: ldelem.ref
  IL_00FD: ldarg.0
  IL_00FE: ldftn 0x0600011D  // RuinaModStudio.Views.DiceEditorWindow::<.ctor>b__11_1
  IL_0104: newobj 0x0A000102  // ::.ctor
  IL_0109: callvirt 0x0A000103  // Avalonia.Controls.TextBox::add_TextChanged
  IL_010E: ldloc.1
  IL_010F: ldc.i4.1
  IL_0110: add
  IL_0111: stloc.1
  IL_0112: ldloc.1
  IL_0113: ldloc.0
  IL_0114: ldlen
  IL_0115: conv.i4
  IL_0116: blt.s IL_00FA
  IL_0118: ldarg.0
  IL_0119: ldc.i4.0
  IL_011A: call 0x0600010C  // RuinaModStudio.Views.DiceEditorWindow::RefreshSelection
  IL_011F: ret
.end

.method 0x0600010B RuinaModStudio.Views.DiceEditorWindow::.ctor
.header 0x3013 4 0x1100001f
  IL_0000: ldarg.0
  IL_0001: call 0x0600010A  // RuinaModStudio.Views.DiceEditorWindow::.ctor
  IL_0006: ldarg.1
  IL_0007: ldc.i4.0
  IL_0008: call 0x0600013A  // RuinaModStudio.Views.DiceRowCodec::Parse
  IL_000D: stloc.0
  IL_000E: ldarg.0
  IL_000F: ldarg.1
  IL_0010: stfld 0x04000049  // RuinaModStudio.Views.DiceEditorWindow::_original
  IL_0015: ldarg.0
  IL_0016: ldloc.0
  IL_0017: call 0x06000138  // RuinaModStudio.Views.DiceRowCodec::Format
  IL_001C: stfld 0x0400004A  // RuinaModStudio.Views.DiceEditorWindow::_initialFormatted
  IL_0021: ldc.i4.0
  IL_0022: stloc.1
  IL_0023: br.s IL_0055
  IL_0025: ldarg.0
  IL_0026: ldfld 0x04000044  // RuinaModStudio.Views.DiceEditorWindow::_rows
  IL_002B: ldloc.0
  IL_002C: ldloc.1
  IL_002D: callvirt 0x0A000188  // ::get_Item
  IL_0032: ldarg.2
  IL_0033: brtrue.s IL_0040
  IL_0035: ldloca.s 2
  IL_0037: initobj 0x1B000040
  IL_003D: ldloc.2
  IL_003E: br.s IL_0047
  IL_0040: ldarg.2
  IL_0041: ldloc.1
  IL_0042: callvirt 0x0A000189  // ::get_Item
  IL_0047: newobj 0x060000E9  // RuinaModStudio.Views.DraftDie::.ctor
  IL_004C: callvirt 0x0A00018A  // ::Add
  IL_0051: ldloc.1
  IL_0052: ldc.i4.1
  IL_0053: add
  IL_0054: stloc.1
  IL_0055: ldloc.1
  IL_0056: ldloc.0
  IL_0057: callvirt 0x0A00018B  // ::get_Count
  IL_005C: blt.s IL_0025
  IL_005E: ldarg.0
  IL_005F: ldc.i4.0
  IL_0060: call 0x0600010C  // RuinaModStudio.Views.DiceEditorWindow::RefreshSelection
  IL_0065: ret
.end

.method 0x0600010C RuinaModStudio.Views.DiceEditorWindow::RefreshSelection
.header 0x3013 5 0x11000020
  IL_0000: ldarg.0
  IL_0001: ldc.i4.1
  IL_0002: stfld 0x04000048  // RuinaModStudio.Views.DiceEditorWindow::_changing
  IL_0007: ldc.i4.0
  IL_0008: stloc.0
  IL_0009: br.s IL_0023
  IL_000B: ldarg.0
  IL_000C: ldfld 0x04000044  // RuinaModStudio.Views.DiceEditorWindow::_rows
  IL_0011: ldloc.0
  IL_0012: callvirt 0x0A00018C  // ::get_Item
  IL_0017: ldloc.0
  IL_0018: ldc.i4.1
  IL_0019: add
  IL_001A: callvirt 0x060000F6  // RuinaModStudio.Views.DraftDie::Refresh
  IL_001F: ldloc.0
  IL_0020: ldc.i4.1
  IL_0021: add
  IL_0022: stloc.0
  IL_0023: ldloc.0
  IL_0024: ldarg.0
  IL_0025: ldfld 0x04000044  // RuinaModStudio.Views.DiceEditorWindow::_rows
  IL_002A: callvirt 0x0A00018D  // ::get_Count
  IL_002F: blt.s IL_000B
  IL_0031: ldarg.0
  IL_0032: ldfld 0x0400004E  // RuinaModStudio.Views.DiceEditorWindow::Order
  IL_0037: ldarg.0
  IL_0038: ldfld 0x04000044  // RuinaModStudio.Views.DiceEditorWindow::_rows
  IL_003D: callvirt 0x0A00018D  // ::get_Count
  IL_0042: brfalse.s IL_005A
  IL_0044: ldarg.1
  IL_0045: ldc.i4.0
  IL_0046: ldarg.0
  IL_0047: ldfld 0x04000044  // RuinaModStudio.Views.DiceEditorWindow::_rows
  IL_004C: callvirt 0x0A00018D  // ::get_Count
  IL_0051: ldc.i4.1
  IL_0052: sub
  IL_0053: call 0x0A00018E  // System.Math::Clamp
  IL_0058: br.s IL_005B
  IL_005A: ldc.i4.m1
  IL_005B: callvirt 0x0A000187  // Avalonia.Controls.Primitives.SelectingItemsControl::set_SelectedIndex
  IL_0060: ldarg.0
  IL_0061: ldc.i4.0
  IL_0062: stfld 0x04000048  // RuinaModStudio.Views.DiceEditorWindow::_changing
  IL_0067: ldarg.0
  IL_0068: call 0x0600010E  // RuinaModStudio.Views.DiceEditorWindow::DisplayActive
  IL_006D: ldarg.0
  IL_006E: ldfld 0x04000047  // RuinaModStudio.Views.DiceEditorWindow::_active
  IL_0073: brfalse.s IL_0086
  IL_0075: ldarg.0
  IL_0076: ldfld 0x0400004E  // RuinaModStudio.Views.DiceEditorWindow::Order
  IL_007B: ldarg.0
  IL_007C: ldfld 0x04000047  // RuinaModStudio.Views.DiceEditorWindow::_active
  IL_0081: callvirt 0x0A00018F  // Avalonia.Controls.ItemsControl::ScrollIntoView
  IL_0086: ret
.end

.method 0x0600010D RuinaModStudio.Views.DiceEditorWindow::Order_SelectionChanged
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04000048  // RuinaModStudio.Views.DiceEditorWindow::_changing
  IL_0006: brfalse.s IL_0009
  IL_0008: ret
  IL_0009: ldarg.0
  IL_000A: call 0x0600010F  // RuinaModStudio.Views.DiceEditorWindow::Capture
  IL_000F: ldarg.0
  IL_0010: call 0x0600010E  // RuinaModStudio.Views.DiceEditorWindow::DisplayActive
  IL_0015: ret
.end

.method 0x0600010E RuinaModStudio.Views.DiceEditorWindow::DisplayActive
.header 0x301b 5 0x11000021
  IL_0000: ldarg.0
  IL_0001: ldc.i4.1
  IL_0002: stfld 0x04000048  // RuinaModStudio.Views.DiceEditorWindow::_changing
  IL_0007: ldarg.0
  IL_0008: ldarg.0
  IL_0009: ldfld 0x0400004E  // RuinaModStudio.Views.DiceEditorWindow::Order
  IL_000E: callvirt 0x0A000190  // Avalonia.Controls.Primitives.SelectingItemsControl::get_SelectedItem
  IL_0013: isinst 0x02000015  // RuinaModStudio.Views.DraftDie
  IL_0018: stfld 0x04000047  // RuinaModStudio.Views.DiceEditorWindow::_active
  IL_001D: ldarg.0
  IL_001E: ldfld 0x0400004E  // RuinaModStudio.Views.DiceEditorWindow::Order
  IL_0023: callvirt 0x0A000191  // Avalonia.Controls.Primitives.SelectingItemsControl::get_SelectedIndex
  IL_0028: stloc.0
  IL_0029: ldarg.0
  IL_002A: ldfld 0x0400004F  // RuinaModStudio.Views.DiceEditorWindow::Up
  IL_002F: ldloc.0
  IL_0030: ldc.i4.0
  IL_0031: cgt
  IL_0033: callvirt 0x0A00015B  // Avalonia.Input.InputElement::set_IsEnabled
  IL_0038: ldarg.0
  IL_0039: ldfld 0x04000050  // RuinaModStudio.Views.DiceEditorWindow::Down
  IL_003E: ldloc.0
  IL_003F: ldc.i4.0
  IL_0040: blt.s IL_0054
  IL_0042: ldloc.0
  IL_0043: ldarg.0
  IL_0044: ldfld 0x04000044  // RuinaModStudio.Views.DiceEditorWindow::_rows
  IL_0049: callvirt 0x0A00018D  // ::get_Count
  IL_004E: ldc.i4.1
  IL_004F: sub
  IL_0050: clt
  IL_0052: br.s IL_0055
  IL_0054: ldc.i4.0
  IL_0055: callvirt 0x0A00015B  // Avalonia.Input.InputElement::set_IsEnabled
  IL_005A: ldarg.0
  IL_005B: ldfld 0x04000051  // RuinaModStudio.Views.DiceEditorWindow::Copy
  IL_0060: ldarg.0
  IL_0061: ldfld 0x04000052  // RuinaModStudio.Views.DiceEditorWindow::Remove
  IL_0066: ldarg.0
  IL_0067: ldfld 0x04000055  // RuinaModStudio.Views.DiceEditorWindow::FieldsPane
  IL_006C: ldarg.0
  IL_006D: ldfld 0x04000047  // RuinaModStudio.Views.DiceEditorWindow::_active
  IL_0072: ldnull
  IL_0073: ceq
  IL_0075: ldc.i4.0
  IL_0076: ceq
  IL_0078: dup
  IL_0079: stloc.2
  IL_007A: callvirt 0x0A00010D  // Avalonia.Visual::set_IsVisible
  IL_007F: ldloc.2
  IL_0080: dup
  IL_0081: stloc.1
  IL_0082: callvirt 0x0A00015B  // Avalonia.Input.InputElement::set_IsEnabled
  IL_0087: ldloc.1
  IL_0088: callvirt 0x0A00015B  // Avalonia.Input.InputElement::set_IsEnabled
  IL_008D: ldarg.0
  IL_008E: ldfld 0x04000053  // RuinaModStudio.Views.DiceEditorWindow::EmptyState
  IL_0093: ldarg.0
  IL_0094: ldfld 0x04000047  // RuinaModStudio.Views.DiceEditorWindow::_active
  IL_0099: ldnull
  IL_009A: ceq
  IL_009C: callvirt 0x0A00010D  // Avalonia.Visual::set_IsVisible
  IL_00A1: ldarg.0
  IL_00A2: ldfld 0x04000054  // RuinaModStudio.Views.DiceEditorWindow::EmptyMessage
  IL_00A7: ldarg.0
  IL_00A8: ldfld 0x04000044  // RuinaModStudio.Views.DiceEditorWindow::_rows
  IL_00AD: callvirt 0x0A00018D  // ::get_Count
  IL_00B2: brfalse.s IL_00BB
  IL_00B4: ldstr 0x700018CF  // "请选择左侧骰子"
  IL_00B9: br.s IL_00C0
  IL_00BB: ldstr 0x700018DF  // "还没有骰子"
  IL_00C0: callvirt 0x0A00010C  // Avalonia.Controls.TextBlock::set_Text
  IL_00C5: ldarg.0
  IL_00C6: ldfld 0x0400004C  // RuinaModStudio.Views.DiceEditorWindow::DiceCount
  IL_00CB: ldc.i4.4
  IL_00CC: ldc.i4.1
  IL_00CD: newobj 0x0A0000C7  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::.ctor
  IL_00D2: stloc.3
  IL_00D3: ldloca.s 3
  IL_00D5: ldstr 0x700018EB  // "共 "
  IL_00DA: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_00DF: ldloca.s 3
  IL_00E1: ldarg.0
  IL_00E2: ldfld 0x04000044  // RuinaModStudio.Views.DiceEditorWindow::_rows
  IL_00E7: callvirt 0x0A00018D  // ::get_Count
  IL_00EC: call 0x2B000006  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_00F1: ldloca.s 3
  IL_00F3: ldstr 0x700018F1  // " 颗"
  IL_00F8: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_00FD: ldloca.s 3
  IL_00FF: call 0x0A0000CE  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::ToStringAndClear
  IL_0104: callvirt 0x0A00010C  // Avalonia.Controls.TextBlock::set_Text
  IL_0109: ldc.i4.0
  IL_010A: stloc.s 4
  IL_010C: br.s IL_0164
  IL_010E: ldarg.0
  IL_010F: ldfld 0x04000045  // RuinaModStudio.Views.DiceEditorWindow::_fields
  IL_0114: ldloc.s 4
  IL_0116: ldelem.ref
  IL_0117: ldarg.0
  IL_0118: ldfld 0x04000047  // RuinaModStudio.Views.DiceEditorWindow::_active
  IL_011D: dup
  IL_011E: brtrue.s IL_0124
  IL_0120: pop
  IL_0121: ldnull
  IL_0122: br.s IL_0130
  IL_0124: call 0x060000ED  // RuinaModStudio.Views.DraftDie::get_Values
  IL_0129: ldloc.s 4
  IL_012B: call 0x2B00001C  // System.Linq.Enumerable::ElementAtOrDefault
  IL_0130: dup
  IL_0131: brtrue.s IL_0139
  IL_0133: pop
  IL_0134: ldstr 0x700012C1  // ""
  IL_0139: callvirt 0x0A000106  // Avalonia.Controls.TextBox::set_Text
  IL_013E: ldarg.0
  IL_013F: ldfld 0x04000046  // RuinaModStudio.Views.DiceEditorWindow::_displayed
  IL_0144: ldloc.s 4
  IL_0146: ldarg.0
  IL_0147: ldfld 0x04000045  // RuinaModStudio.Views.DiceEditorWindow::_fields
  IL_014C: ldloc.s 4
  IL_014E: ldelem.ref
  IL_014F: callvirt 0x0A000107  // Avalonia.Controls.TextBox::get_Text
  IL_0154: dup
  IL_0155: brtrue.s IL_015D
  IL_0157: pop
  IL_0158: ldstr 0x700012C1  // ""
  IL_015D: stelem.ref
  IL_015E: ldloc.s 4
  IL_0160: ldc.i4.1
  IL_0161: add
  IL_0162: stloc.s 4
  IL_0164: ldloc.s 4
  IL_0166: ldarg.0
  IL_0167: ldfld 0x04000045  // RuinaModStudio.Views.DiceEditorWindow::_fields
  IL_016C: ldlen
  IL_016D: conv.i4
  IL_016E: blt.s IL_010E
  IL_0170: ldarg.0
  IL_0171: ldfld 0x04000055  // RuinaModStudio.Views.DiceEditorWindow::FieldsPane
  IL_0176: ldloca.s 5
  IL_0178: initobj 0x010000C8  // Avalonia.Vector
  IL_017E: ldloc.s 5
  IL_0180: callvirt 0x0A000193  // Avalonia.Controls.ScrollViewer::set_Offset
  IL_0185: ldarg.0
  IL_0186: call 0x06000110  // RuinaModStudio.Views.DiceEditorWindow::ShowSummary
  IL_018B: leave.s IL_0195
  IL_018D: ldarg.0
  IL_018E: ldc.i4.0
  IL_018F: stfld 0x04000048  // RuinaModStudio.Views.DiceEditorWindow::_changing
  IL_0194: endfinally
  IL_0195: ret
.eh.fat 2 7 390 397 8 0
.end

.method 0x0600010F RuinaModStudio.Views.DiceEditorWindow::Capture
.header 0x3013 3 0x11000022
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04000048  // RuinaModStudio.Views.DiceEditorWindow::_changing
  IL_0006: brtrue.s IL_0010
  IL_0008: ldarg.0
  IL_0009: ldfld 0x04000047  // RuinaModStudio.Views.DiceEditorWindow::_active
  IL_000E: brtrue.s IL_0011
  IL_0010: ret
  IL_0011: ldc.i4.0
  IL_0012: stloc.0
  IL_0013: ldc.i4.0
  IL_0014: stloc.1
  IL_0015: br.s IL_005A
  IL_0017: ldarg.0
  IL_0018: ldfld 0x04000045  // RuinaModStudio.Views.DiceEditorWindow::_fields
  IL_001D: ldloc.1
  IL_001E: ldelem.ref
  IL_001F: callvirt 0x0A000107  // Avalonia.Controls.TextBox::get_Text
  IL_0024: dup
  IL_0025: brtrue.s IL_002D
  IL_0027: pop
  IL_0028: ldstr 0x700012C1  // ""
  IL_002D: stloc.2
  IL_002E: ldarg.0
  IL_002F: ldfld 0x04000046  // RuinaModStudio.Views.DiceEditorWindow::_displayed
  IL_0034: ldloc.1
  IL_0035: ldelem.ref
  IL_0036: ldloc.2
  IL_0037: call 0x0A000062  // System.String::op_Equality
  IL_003C: brtrue.s IL_0056
  IL_003E: ldarg.0
  IL_003F: ldfld 0x04000046  // RuinaModStudio.Views.DiceEditorWindow::_displayed
  IL_0044: ldloc.1
  IL_0045: ldloc.2
  IL_0046: stelem.ref
  IL_0047: ldarg.0
  IL_0048: ldfld 0x04000047  // RuinaModStudio.Views.DiceEditorWindow::_active
  IL_004D: ldloc.1
  IL_004E: ldloc.2
  IL_004F: callvirt 0x060000EF  // RuinaModStudio.Views.DraftDie::Change
  IL_0054: ldc.i4.1
  IL_0055: stloc.0
  IL_0056: ldloc.1
  IL_0057: ldc.i4.1
  IL_0058: add
  IL_0059: stloc.1
  IL_005A: ldloc.1
  IL_005B: ldarg.0
  IL_005C: ldfld 0x04000045  // RuinaModStudio.Views.DiceEditorWindow::_fields
  IL_0061: ldlen
  IL_0062: conv.i4
  IL_0063: blt.s IL_0017
  IL_0065: ldloc.0
  IL_0066: brtrue.s IL_0069
  IL_0068: ret
  IL_0069: ldarg.0
  IL_006A: ldfld 0x04000047  // RuinaModStudio.Views.DiceEditorWindow::_active
  IL_006F: ldarg.0
  IL_0070: ldfld 0x04000044  // RuinaModStudio.Views.DiceEditorWindow::_rows
  IL_0075: ldarg.0
  IL_0076: ldfld 0x04000047  // RuinaModStudio.Views.DiceEditorWindow::_active
  IL_007B: callvirt 0x0A000194  // ::IndexOf
  IL_0080: ldc.i4.1
  IL_0081: add
  IL_0082: callvirt 0x060000F6  // RuinaModStudio.Views.DraftDie::Refresh
  IL_0087: ldarg.0
  IL_0088: call 0x06000110  // RuinaModStudio.Views.DiceEditorWindow::ShowSummary
  IL_008D: ret
.end

.method 0x06000110 RuinaModStudio.Views.DiceEditorWindow::ShowSummary
.header 0x3013 4 0x11000023
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04000047  // RuinaModStudio.Views.DiceEditorWindow::_active
  IL_0006: brfalse.s IL_001A
  IL_0008: ldarg.0
  IL_0009: ldfld 0x04000047  // RuinaModStudio.Views.DiceEditorWindow::_active
  IL_000E: callvirt 0x060000ED  // RuinaModStudio.Views.DraftDie::get_Values
  IL_0013: call 0x0600013C  // RuinaModStudio.Views.DiceRowCodec::Error
  IL_0018: br.s IL_001B
  IL_001A: ldnull
  IL_001B: stloc.0
  IL_001C: ldarg.0
  IL_001D: ldfld 0x04000047  // RuinaModStudio.Views.DiceEditorWindow::_active
  IL_0022: brfalse IL_00E9
  IL_0027: ldarg.0
  IL_0028: ldfld 0x04000056  // RuinaModStudio.Views.DiceEditorWindow::SelectedTitle
  IL_002D: ldloca.s 1
  IL_002F: ldc.i4.s 11
  IL_0031: ldc.i4.2
  IL_0032: call 0x0A0000C7  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::.ctor
  IL_0037: ldloca.s 1
  IL_0039: ldstr 0x700018F7  // "第 "
  IL_003E: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_0043: ldloca.s 1
  IL_0045: ldarg.0
  IL_0046: ldfld 0x0400004E  // RuinaModStudio.Views.DiceEditorWindow::Order
  IL_004B: callvirt 0x0A000191  // Avalonia.Controls.Primitives.SelectingItemsControl::get_SelectedIndex
  IL_0050: ldc.i4.1
  IL_0051: add
  IL_0052: call 0x2B000006  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_0057: ldloca.s 1
  IL_0059: ldstr 0x700018FD  // " 颗   ·   "
  IL_005E: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_0063: ldloca.s 1
  IL_0065: ldarg.0
  IL_0066: ldfld 0x04000047  // RuinaModStudio.Views.DiceEditorWindow::_active
  IL_006B: callvirt 0x060000F2  // RuinaModStudio.Views.DraftDie::get_Heading
  IL_0070: call 0x0A0000CB  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_0075: ldloca.s 1
  IL_0077: call 0x0A0000CE  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::ToStringAndClear
  IL_007C: callvirt 0x0A00010C  // Avalonia.Controls.TextBlock::set_Text
  IL_0081: ldarg.0
  IL_0082: ldfld 0x04000059  // RuinaModStudio.Views.DiceEditorWindow::Mean
  IL_0087: ldloc.0
  IL_0088: brfalse.s IL_0091
  IL_008A: ldstr 0x70001911  // "—"
  IL_008F: br.s IL_00E4
  IL_0091: ldarg.0
  IL_0092: ldfld 0x04000047  // RuinaModStudio.Views.DiceEditorWindow::_active
  IL_0097: callvirt 0x060000ED  // RuinaModStudio.Views.DraftDie::get_Values
  IL_009C: ldc.i4.0
  IL_009D: ldelem.ref
  IL_009E: call 0x0A000170  // System.Globalization.CultureInfo::get_InvariantCulture
  IL_00A3: call 0x0A000195  // System.Int32::Parse
  IL_00A8: conv.i8
  IL_00A9: ldarg.0
  IL_00AA: ldfld 0x04000047  // RuinaModStudio.Views.DiceEditorWindow::_active
  IL_00AF: callvirt 0x060000ED  // RuinaModStudio.Views.DraftDie::get_Values
  IL_00B4: ldc.i4.1
  IL_00B5: ldelem.ref
  IL_00B6: call 0x0A000170  // System.Globalization.CultureInfo::get_InvariantCulture
  IL_00BB: call 0x0A000195  // System.Int32::Parse
  IL_00C0: conv.i8
  IL_00C1: add
  IL_00C2: call 0x0A000196  // System.Decimal::op_Implicit
  IL_00C7: ldc.i4.2
  IL_00C8: newobj 0x0A000197  // System.Decimal::.ctor
  IL_00CD: call 0x0A000198  // System.Decimal::op_Division
  IL_00D2: stloc.2
  IL_00D3: ldloca.s 2
  IL_00D5: ldstr 0x70001915  // "0.#"
  IL_00DA: call 0x0A000170  // System.Globalization.CultureInfo::get_InvariantCulture
  IL_00DF: call 0x0A000199  // System.Decimal::ToString
  IL_00E4: callvirt 0x0A00010C  // Avalonia.Controls.TextBlock::set_Text
  IL_00E9: ldarg.0
  IL_00EA: ldfld 0x04000065  // RuinaModStudio.Views.DiceEditorWindow::Feedback
  IL_00EF: ldloc.0
  IL_00F0: dup
  IL_00F1: brtrue.s IL_010D
  IL_00F3: pop
  IL_00F4: ldarg.0
  IL_00F5: ldfld 0x04000044  // RuinaModStudio.Views.DiceEditorWindow::_rows
  IL_00FA: callvirt 0x0A00018D  // ::get_Count
  IL_00FF: brfalse.s IL_0108
  IL_0101: ldstr 0x7000191D  // "可保留自定义类型和动作。取消将保留打开前的书页草稿。"
  IL_0106: br.s IL_010D
  IL_0108: ldstr 0x70001953  // "应用空列表将清除当前书页的所有骰子。"
  IL_010D: callvirt 0x0A00010C  // Avalonia.Controls.TextBlock::set_Text
  IL_0112: ret
.end

.method 0x06000111 RuinaModStudio.Views.DiceEditorWindow::Insert
.header 0x3013 3 0x11000020
  IL_0000: ldarg.0
  IL_0001: call 0x0600010F  // RuinaModStudio.Views.DiceEditorWindow::Capture
  IL_0006: ldarg.0
  IL_0007: ldfld 0x0400004E  // RuinaModStudio.Views.DiceEditorWindow::Order
  IL_000C: callvirt 0x0A000191  // Avalonia.Controls.Primitives.SelectingItemsControl::get_SelectedIndex
  IL_0011: ldc.i4.0
  IL_0012: blt.s IL_0023
  IL_0014: ldarg.0
  IL_0015: ldfld 0x0400004E  // RuinaModStudio.Views.DiceEditorWindow::Order
  IL_001A: callvirt 0x0A000191  // Avalonia.Controls.Primitives.SelectingItemsControl::get_SelectedIndex
  IL_001F: ldc.i4.1
  IL_0020: add
  IL_0021: br.s IL_002E
  IL_0023: ldarg.0
  IL_0024: ldfld 0x04000044  // RuinaModStudio.Views.DiceEditorWindow::_rows
  IL_0029: callvirt 0x0A00018D  // ::get_Count
  IL_002E: stloc.0
  IL_002F: ldarg.0
  IL_0030: ldc.i4.1
  IL_0031: stfld 0x04000048  // RuinaModStudio.Views.DiceEditorWindow::_changing
  IL_0036: ldarg.0
  IL_0037: ldfld 0x04000044  // RuinaModStudio.Views.DiceEditorWindow::_rows
  IL_003C: ldloc.0
  IL_003D: ldarg.1
  IL_003E: callvirt 0x0A00019A  // ::Insert
  IL_0043: ldarg.0
  IL_0044: ldloc.0
  IL_0045: call 0x0600010C  // RuinaModStudio.Views.DiceEditorWindow::RefreshSelection
  IL_004A: ret
.end

.method 0x06000112 RuinaModStudio.Views.DiceEditorWindow::Add_Click
.header 0x3013 5 0x11000024
  IL_0000: ldsfld 0x04000043  // RuinaModStudio.Views.DiceEditorWindow::Presets
  IL_0005: ldc.i4.0
  IL_0006: ldarg.0
  IL_0007: ldfld 0x0400004D  // RuinaModStudio.Views.DiceEditorWindow::Preset
  IL_000C: callvirt 0x0A000191  // Avalonia.Controls.Primitives.SelectingItemsControl::get_SelectedIndex
  IL_0011: call 0x0A00019B  // System.Math::Max
  IL_0016: ldelem 0x1B000043
  IL_001B: stloc.0
  IL_001C: ldarg.0
  IL_001D: ldc.i4.s 9
  IL_001F: newarr 0x01000006  // System.String
  IL_0024: dup
  IL_0025: ldc.i4.0
  IL_0026: ldstr 0x70001979  // "2"
  IL_002B: stelem.ref
  IL_002C: dup
  IL_002D: ldc.i4.1
  IL_002E: ldstr 0x7000197D  // "6"
  IL_0033: stelem.ref
  IL_0034: dup
  IL_0035: ldc.i4.2
  IL_0036: ldloc.0
  IL_0037: ldfld 0x0A00019C  // ::Item2
  IL_003C: stelem.ref
  IL_003D: dup
  IL_003E: ldc.i4.3
  IL_003F: ldloc.0
  IL_0040: ldfld 0x0A00019D  // ::Item3
  IL_0045: stelem.ref
  IL_0046: dup
  IL_0047: ldc.i4.4
  IL_0048: ldloc.0
  IL_0049: ldfld 0x0A00019E  // ::Item4
  IL_004E: stelem.ref
  IL_004F: dup
  IL_0050: ldc.i4.5
  IL_0051: ldstr 0x700012C1  // ""
  IL_0056: stelem.ref
  IL_0057: dup
  IL_0058: ldc.i4.6
  IL_0059: ldstr 0x700012C1  // ""
  IL_005E: stelem.ref
  IL_005F: dup
  IL_0060: ldc.i4.7
  IL_0061: ldstr 0x700012C1  // ""
  IL_0066: stelem.ref
  IL_0067: dup
  IL_0068: ldc.i4.8
  IL_0069: ldstr 0x700012C1  // ""
  IL_006E: stelem.ref
  IL_006F: ldloca.s 1
  IL_0071: initobj 0x1B000040
  IL_0077: ldloc.1
  IL_0078: newobj 0x060000E9  // RuinaModStudio.Views.DraftDie::.ctor
  IL_007D: call 0x06000111  // RuinaModStudio.Views.DiceEditorWindow::Insert
  IL_0082: ret
.end

.method 0x06000113 RuinaModStudio.Views.DiceEditorWindow::Copy_Click
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04000047  // RuinaModStudio.Views.DiceEditorWindow::_active
  IL_0006: brtrue.s IL_0009
  IL_0008: ret
  IL_0009: ldarg.0
  IL_000A: call 0x0600010F  // RuinaModStudio.Views.DiceEditorWindow::Capture
  IL_000F: ldarg.0
  IL_0010: ldarg.0
  IL_0011: ldfld 0x04000047  // RuinaModStudio.Views.DiceEditorWindow::_active
  IL_0016: callvirt 0x060000ED  // RuinaModStudio.Views.DraftDie::get_Values
  IL_001B: call 0x2B000003  // System.Linq.Enumerable::ToArray
  IL_0020: ldarg.0
  IL_0021: ldfld 0x04000047  // RuinaModStudio.Views.DiceEditorWindow::_active
  IL_0026: callvirt 0x060000EC  // RuinaModStudio.Views.DraftDie::get_SourceIndex
  IL_002B: newobj 0x060000E9  // RuinaModStudio.Views.DraftDie::.ctor
  IL_0030: call 0x06000111  // RuinaModStudio.Views.DiceEditorWindow::Insert
  IL_0035: ret
.end

.method 0x06000114 RuinaModStudio.Views.DiceEditorWindow::Remove_Click
.header 0x3013 2 0x11000020
  IL_0000: ldarg.0
  IL_0001: ldfld 0x0400004E  // RuinaModStudio.Views.DiceEditorWindow::Order
  IL_0006: callvirt 0x0A000191  // Avalonia.Controls.Primitives.SelectingItemsControl::get_SelectedIndex
  IL_000B: stloc.0
  IL_000C: ldloc.0
  IL_000D: ldc.i4.0
  IL_000E: bge.s IL_0011
  IL_0010: ret
  IL_0011: ldarg.0
  IL_0012: ldc.i4.1
  IL_0013: stfld 0x04000048  // RuinaModStudio.Views.DiceEditorWindow::_changing
  IL_0018: ldarg.0
  IL_0019: ldfld 0x04000044  // RuinaModStudio.Views.DiceEditorWindow::_rows
  IL_001E: ldloc.0
  IL_001F: callvirt 0x0A00019F  // ::RemoveAt
  IL_0024: ldarg.0
  IL_0025: ldloc.0
  IL_0026: call 0x0600010C  // RuinaModStudio.Views.DiceEditorWindow::RefreshSelection
  IL_002B: ret
.end

.method 0x06000115 RuinaModStudio.Views.DiceEditorWindow::MoveUp_Click
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldc.i4.m1
  IL_0002: call 0x06000117  // RuinaModStudio.Views.DiceEditorWindow::Shift
  IL_0007: ret
.end

.method 0x06000116 RuinaModStudio.Views.DiceEditorWindow::MoveDown_Click
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldc.i4.1
  IL_0002: call 0x06000117  // RuinaModStudio.Views.DiceEditorWindow::Shift
  IL_0007: ret
.end

.method 0x06000117 RuinaModStudio.Views.DiceEditorWindow::Shift
.header 0x3013 3 0x11000025
  IL_0000: ldarg.0
  IL_0001: call 0x0600010F  // RuinaModStudio.Views.DiceEditorWindow::Capture
  IL_0006: ldarg.0
  IL_0007: ldfld 0x0400004E  // RuinaModStudio.Views.DiceEditorWindow::Order
  IL_000C: callvirt 0x0A000191  // Avalonia.Controls.Primitives.SelectingItemsControl::get_SelectedIndex
  IL_0011: stloc.0
  IL_0012: ldloc.0
  IL_0013: ldarg.1
  IL_0014: add
  IL_0015: stloc.1
  IL_0016: ldloc.0
  IL_0017: ldc.i4.0
  IL_0018: blt.s IL_002C
  IL_001A: ldloc.1
  IL_001B: ldc.i4.0
  IL_001C: blt.s IL_002C
  IL_001E: ldloc.1
  IL_001F: ldarg.0
  IL_0020: ldfld 0x04000044  // RuinaModStudio.Views.DiceEditorWindow::_rows
  IL_0025: callvirt 0x0A00018D  // ::get_Count
  IL_002A: blt.s IL_002D
  IL_002C: ret
  IL_002D: ldarg.0
  IL_002E: ldc.i4.1
  IL_002F: stfld 0x04000048  // RuinaModStudio.Views.DiceEditorWindow::_changing
  IL_0034: ldarg.0
  IL_0035: ldfld 0x04000044  // RuinaModStudio.Views.DiceEditorWindow::_rows
  IL_003A: ldloc.0
  IL_003B: ldloc.1
  IL_003C: callvirt 0x0A0001A0  // ::Move
  IL_0041: ldarg.0
  IL_0042: ldloc.1
  IL_0043: call 0x0600010C  // RuinaModStudio.Views.DiceEditorWindow::RefreshSelection
  IL_0048: ret
.end

.method 0x06000118 RuinaModStudio.Views.DiceEditorWindow::EnableGestures
.header 0x3013 6 0x11000026
  IL_0000: newobj 0x06000126  // <>c__DisplayClass25_0::.ctor
  IL_0005: stloc.0
  IL_0006: ldloc.0
  IL_0007: ldarg.0
  IL_0008: stfld 0x0400006B  // <>c__DisplayClass25_0::<>4__this
  IL_000D: ldloc.0
  IL_000E: ldnull
  IL_000F: stfld 0x0400006C  // <>c__DisplayClass25_0::copied
  IL_0014: ldarg.0
  IL_0015: ldfld 0x0400004E  // RuinaModStudio.Views.DiceEditorWindow::Order
  IL_001A: newobj 0x0A0001A1  // Avalonia.Controls.ContextMenu::.ctor
  IL_001F: dup
  IL_0020: callvirt 0x0A0001A2  // Avalonia.Controls.ItemsControl::get_Items
  IL_0025: ldstr 0x70001981  // "复制骰子    Ctrl + C"
  IL_002A: ldloc.0
  IL_002B: ldftn 0x06000127  // <>c__DisplayClass25_0::<EnableGestures>g__Stash|0
  IL_0031: newobj 0x0A0001A3  // System.Action::.ctor
  IL_0036: call 0x0600011E  // RuinaModStudio.Views.DiceEditorWindow::<EnableGestures>g__Item|25_2
  IL_003B: callvirt 0x0A0001A4  // Avalonia.Controls.ItemCollection::Add
  IL_0040: pop
  IL_0041: dup
  IL_0042: callvirt 0x0A0001A2  // Avalonia.Controls.ItemsControl::get_Items
  IL_0047: ldstr 0x700019A3  // "粘贴到下方    Ctrl + V"
  IL_004C: ldloc.0
  IL_004D: ldftn 0x06000128  // <>c__DisplayClass25_0::<EnableGestures>g__Paste|1
  IL_0053: newobj 0x0A0001A3  // System.Action::.ctor
  IL_0058: call 0x0600011E  // RuinaModStudio.Views.DiceEditorWindow::<EnableGestures>g__Item|25_2
  IL_005D: callvirt 0x0A0001A4  // Avalonia.Controls.ItemCollection::Add
  IL_0062: pop
  IL_0063: dup
  IL_0064: callvirt 0x0A0001A2  // Avalonia.Controls.ItemsControl::get_Items
  IL_0069: ldstr 0x700019C7  // "向上移动"
  IL_006E: ldloc.0
  IL_006F: ldftn 0x06000129  // <>c__DisplayClass25_0::<EnableGestures>b__9
  IL_0075: newobj 0x0A0001A3  // System.Action::.ctor
  IL_007A: call 0x0600011E  // RuinaModStudio.Views.DiceEditorWindow::<EnableGestures>g__Item|25_2
  IL_007F: callvirt 0x0A0001A4  // Avalonia.Controls.ItemCollection::Add
  IL_0084: pop
  IL_0085: dup
  IL_0086: callvirt 0x0A0001A2  // Avalonia.Controls.ItemsControl::get_Items
  IL_008B: ldstr 0x700019D1  // "向下移动"
  IL_0090: ldloc.0
  IL_0091: ldftn 0x0600012A  // <>c__DisplayClass25_0::<EnableGestures>b__10
  IL_0097: newobj 0x0A0001A3  // System.Action::.ctor
  IL_009C: call 0x0600011E  // RuinaModStudio.Views.DiceEditorWindow::<EnableGestures>g__Item|25_2
  IL_00A1: callvirt 0x0A0001A4  // Avalonia.Controls.ItemCollection::Add
  IL_00A6: pop
  IL_00A7: dup
  IL_00A8: callvirt 0x0A0001A2  // Avalonia.Controls.ItemsControl::get_Items
  IL_00AD: ldstr 0x700019DB  // "删除骰子"
  IL_00B2: ldloc.0
  IL_00B3: ldftn 0x0600012B  // <>c__DisplayClass25_0::<EnableGestures>b__11
  IL_00B9: newobj 0x0A0001A3  // System.Action::.ctor
  IL_00BE: call 0x0600011E  // RuinaModStudio.Views.DiceEditorWindow::<EnableGestures>g__Item|25_2
  IL_00C3: callvirt 0x0A0001A4  // Avalonia.Controls.ItemCollection::Add
  IL_00C8: pop
  IL_00C9: callvirt 0x0A0001A5  // Avalonia.Controls.Control::set_ContextMenu
  IL_00CE: ldarg.0
  IL_00CF: ldfld 0x0400004E  // RuinaModStudio.Views.DiceEditorWindow::Order
  IL_00D4: ldc.i4.1
  IL_00D5: callvirt 0x0A0001A6  // Avalonia.Input.InputElement::set_Focusable
  IL_00DA: ldarg.0
  IL_00DB: ldfld 0x0400004E  // RuinaModStudio.Views.DiceEditorWindow::Order
  IL_00E0: ldsfld 0x0A0001A7  // Avalonia.Input.InputElement::KeyDownEvent
  IL_00E5: ldloc.0
  IL_00E6: ldftn 0x0600012C  // <>c__DisplayClass25_0::<EnableGestures>b__3
  IL_00EC: newobj 0x0A0001A8  // ::.ctor
  IL_00F1: ldc.i4.2
  IL_00F2: ldc.i4.0
  IL_00F3: callvirt 0x2B00001D  // Avalonia.Interactivity.Interactive::AddHandler
  IL_00F8: ldarg.0
  IL_00F9: ldfld 0x0400004E  // RuinaModStudio.Views.DiceEditorWindow::Order
  IL_00FE: ldloc.0
  IL_00FF: ldftn 0x0600012E  // <>c__DisplayClass25_0::<EnableGestures>b__5
  IL_0105: newobj 0x0A0001AA  // ::.ctor
  IL_010A: ldloc.0
  IL_010B: ldftn 0x0600012D  // <>c__DisplayClass25_0::<EnableGestures>g__At|4
  IL_0111: newobj 0x0A0001AB  // ::.ctor
  IL_0116: ldloc.0
  IL_0117: ldftn 0x0600012F  // <>c__DisplayClass25_0::<EnableGestures>b__6
  IL_011D: newobj 0x0A0001AC  // ::.ctor
  IL_0122: ldloc.0
  IL_0123: ldftn 0x06000130  // <>c__DisplayClass25_0::<EnableGestures>b__7
  IL_0129: newobj 0x0A0001AD  // ::.ctor
  IL_012E: ldnull
  IL_012F: call 0x06000145  // RuinaModStudio.Views.DraftDrag::Attach
  IL_0134: ldarg.0
  IL_0135: ldfld 0x0400004B  // RuinaModStudio.Views.DiceEditorWindow::DiceHint
  IL_013A: ldstr 0x700019E5  // "拖动骰子排序，右键复制或粘贴。应用后返回书页草稿，保存书页时写入工程。"
  IL_013F: callvirt 0x0A00010C  // Avalonia.Controls.TextBlock::set_Text
  IL_0144: ret
.end

.method 0x06000119 RuinaModStudio.Views.DiceEditorWindow::Cancel_Click
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x0A00010E  // Avalonia.Controls.Window::Close
  IL_0006: ret
.end

.method 0x0600011A RuinaModStudio.Views.DiceEditorWindow::Apply_Click
.header 0x3013 5 0x11000027
  IL_0000: ldarg.0
  IL_0001: call 0x0600010F  // RuinaModStudio.Views.DiceEditorWindow::Capture
  IL_0006: ldc.i4.0
  IL_0007: stloc.1
  IL_0008: br.s IL_0083
  IL_000A: ldarg.0
  IL_000B: ldfld 0x04000044  // RuinaModStudio.Views.DiceEditorWindow::_rows
  IL_0010: ldloc.1
  IL_0011: callvirt 0x0A00018C  // ::get_Item
  IL_0016: callvirt 0x060000ED  // RuinaModStudio.Views.DraftDie::get_Values
  IL_001B: call 0x0600013C  // RuinaModStudio.Views.DiceRowCodec::Error
  IL_0020: stloc.2
  IL_0021: ldloc.2
  IL_0022: brfalse.s IL_007F
  IL_0024: ldarg.0
  IL_0025: ldloc.1
  IL_0026: call 0x0600010C  // RuinaModStudio.Views.DiceEditorWindow::RefreshSelection
  IL_002B: ldarg.0
  IL_002C: ldfld 0x04000065  // RuinaModStudio.Views.DiceEditorWindow::Feedback
  IL_0031: ldloca.s 3
  IL_0033: ldc.i4.5
  IL_0034: ldc.i4.2
  IL_0035: call 0x0A0000C7  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::.ctor
  IL_003A: ldloca.s 3
  IL_003C: ldstr 0x700018F7  // "第 "
  IL_0041: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_0046: ldloca.s 3
  IL_0048: ldloc.1
  IL_0049: ldc.i4.1
  IL_004A: add
  IL_004B: call 0x2B000006  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_0050: ldloca.s 3
  IL_0052: ldstr 0x70001A2D  // " 颗："
  IL_0057: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_005C: ldloca.s 3
  IL_005E: ldloc.2
  IL_005F: call 0x0A0000CB  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_0064: ldloca.s 3
  IL_0066: call 0x0A0000CE  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::ToStringAndClear
  IL_006B: callvirt 0x0A00010C  // Avalonia.Controls.TextBlock::set_Text
  IL_0070: ldarg.0
  IL_0071: ldfld 0x04000057  // RuinaModStudio.Views.DiceEditorWindow::Minimum
  IL_0076: ldc.i4.0
  IL_0077: ldc.i4.0
  IL_0078: callvirt 0x0A000115  // Avalonia.Input.InputElement::Focus
  IL_007D: pop
  IL_007E: ret
  IL_007F: ldloc.1
  IL_0080: ldc.i4.1
  IL_0081: add
  IL_0082: stloc.1
  IL_0083: ldloc.1
  IL_0084: ldarg.0
  IL_0085: ldfld 0x04000044  // RuinaModStudio.Views.DiceEditorWindow::_rows
  IL_008A: callvirt 0x0A00018D  // ::get_Count
  IL_008F: blt IL_000A
  IL_0094: ldarg.0
  IL_0095: ldfld 0x04000044  // RuinaModStudio.Views.DiceEditorWindow::_rows
  IL_009A: ldsfld 0x04000069  // <>c::<>9__27_0
  IL_009F: dup
  IL_00A0: brtrue.s IL_00B9
  IL_00A2: pop
  IL_00A3: ldsfld 0x04000067  // <>c::<>9
  IL_00A8: ldftn 0x06000124  // <>c::<Apply_Click>b__27_0
  IL_00AE: newobj 0x0A0001AE  // ::.ctor
  IL_00B3: dup
  IL_00B4: stsfld 0x04000069  // <>c::<>9__27_0
  IL_00B9: call 0x2B00001E  // System.Linq.Enumerable::Select
  IL_00BE: call 0x06000138  // RuinaModStudio.Views.DiceRowCodec::Format
  IL_00C3: stloc.0
  IL_00C4: ldarg.0
  IL_00C5: ldloc.0
  IL_00C6: ldarg.0
  IL_00C7: ldfld 0x0400004A  // RuinaModStudio.Views.DiceEditorWindow::_initialFormatted
  IL_00CC: call 0x0A000062  // System.String::op_Equality
  IL_00D1: brtrue.s IL_00D6
  IL_00D3: ldloc.0
  IL_00D4: br.s IL_00DC
  IL_00D6: ldarg.0
  IL_00D7: ldfld 0x04000049  // RuinaModStudio.Views.DiceEditorWindow::_original
  IL_00DC: ldarg.0
  IL_00DD: ldfld 0x04000044  // RuinaModStudio.Views.DiceEditorWindow::_rows
  IL_00E2: ldsfld 0x0400006A  // <>c::<>9__27_1
  IL_00E7: dup
  IL_00E8: brtrue.s IL_0101
  IL_00EA: pop
  IL_00EB: ldsfld 0x04000067  // <>c::<>9
  IL_00F0: ldftn 0x06000125  // <>c::<Apply_Click>b__27_1
  IL_00F6: newobj 0x0A0001AF  // ::.ctor
  IL_00FB: dup
  IL_00FC: stsfld 0x0400006A  // <>c::<>9__27_1
  IL_0101: call 0x2B00001F  // System.Linq.Enumerable::Select
  IL_0106: call 0x2B000020  // System.Linq.Enumerable::ToArray
  IL_010B: newobj 0x060000F7  // RuinaModStudio.Views.DiceEdit::.ctor
  IL_0110: call 0x0A000160  // Avalonia.Controls.Window::Close
  IL_0115: ret
.end

.method 0x0600011B RuinaModStudio.Views.DiceEditorWindow::InitializeComponent
.header 0x3013 3 0x11000018
  IL_0000: ldarg.1
  IL_0001: brfalse.s IL_0009
  IL_0003: ldarg.0
  IL_0004: call 0x06000120  // RuinaModStudio.Views.DiceEditorWindow::!XamlIlPopulateTrampoline
  IL_0009: ldarg.0
  IL_000A: call 0x0A000112  // Avalonia.Controls.NameScopeExtensions::FindNameScope
  IL_000F: stloc.0
  IL_0010: ldarg.0
  IL_0011: ldloc.0
  IL_0012: brtrue.s IL_0017
  IL_0014: ldnull
  IL_0015: br.s IL_0022
  IL_0017: ldloc.0
  IL_0018: ldstr 0x70001A35  // "DiceHint"
  IL_001D: call 0x2B000015  // Avalonia.Controls.NameScopeExtensions::Find
  IL_0022: stfld 0x0400004B  // RuinaModStudio.Views.DiceEditorWindow::DiceHint
  IL_0027: ldarg.0
  IL_0028: ldloc.0
  IL_0029: brtrue.s IL_002E
  IL_002B: ldnull
  IL_002C: br.s IL_0039
  IL_002E: ldloc.0
  IL_002F: ldstr 0x70001A47  // "DiceCount"
  IL_0034: call 0x2B000015  // Avalonia.Controls.NameScopeExtensions::Find
  IL_0039: stfld 0x0400004C  // RuinaModStudio.Views.DiceEditorWindow::DiceCount
  IL_003E: ldarg.0
  IL_003F: ldloc.0
  IL_0040: brtrue.s IL_0045
  IL_0042: ldnull
  IL_0043: br.s IL_0050
  IL_0045: ldloc.0
  IL_0046: ldstr 0x70001A5B  // "Preset"
  IL_004B: call 0x2B000021  // Avalonia.Controls.NameScopeExtensions::Find
  IL_0050: stfld 0x0400004D  // RuinaModStudio.Views.DiceEditorWindow::Preset
  IL_0055: ldarg.0
  IL_0056: ldloc.0
  IL_0057: brtrue.s IL_005C
  IL_0059: ldnull
  IL_005A: br.s IL_0067
  IL_005C: ldloc.0
  IL_005D: ldstr 0x70001A69  // "Order"
  IL_0062: call 0x2B000022  // Avalonia.Controls.NameScopeExtensions::Find
  IL_0067: stfld 0x0400004E  // RuinaModStudio.Views.DiceEditorWindow::Order
  IL_006C: ldarg.0
  IL_006D: ldloc.0
  IL_006E: brtrue.s IL_0073
  IL_0070: ldnull
  IL_0071: br.s IL_007E
  IL_0073: ldloc.0
  IL_0074: ldstr 0x70001A75  // "Up"
  IL_0079: call 0x2B000016  // Avalonia.Controls.NameScopeExtensions::Find
  IL_007E: stfld 0x0400004F  // RuinaModStudio.Views.DiceEditorWindow::Up
  IL_0083: ldarg.0
  IL_0084: ldloc.0
  IL_0085: brtrue.s IL_008A
  IL_0087: ldnull
  IL_0088: br.s IL_0095
  IL_008A: ldloc.0
  IL_008B: ldstr 0x70001A7B  // "Down"
  IL_0090: call 0x2B000016  // Avalonia.Controls.NameScopeExtensions::Find
  IL_0095: stfld 0x04000050  // RuinaModStudio.Views.DiceEditorWindow::Down
  IL_009A: ldarg.0
  IL_009B: ldloc.0
  IL_009C: brtrue.s IL_00A1
  IL_009E: ldnull
  IL_009F: br.s IL_00AC
  IL_00A1: ldloc.0
  IL_00A2: ldstr 0x70001A85  // "Copy"
  IL_00A7: call 0x2B000016  // Avalonia.Controls.NameScopeExtensions::Find
  IL_00AC: stfld 0x04000051  // RuinaModStudio.Views.DiceEditorWindow::Copy
  IL_00B1: ldarg.0
  IL_00B2: ldloc.0
  IL_00B3: brtrue.s IL_00B8
  IL_00B5: ldnull
  IL_00B6: br.s IL_00C3
  IL_00B8: ldloc.0
  IL_00B9: ldstr 0x70001A8F  // "Remove"
  IL_00BE: call 0x2B000016  // Avalonia.Controls.NameScopeExtensions::Find
  IL_00C3: stfld 0x04000052  // RuinaModStudio.Views.DiceEditorWindow::Remove
  IL_00C8: ldarg.0
  IL_00C9: ldloc.0
  IL_00CA: brtrue.s IL_00CF
  IL_00CC: ldnull
  IL_00CD: br.s IL_00DA
  IL_00CF: ldloc.0
  IL_00D0: ldstr 0x70001A9D  // "EmptyState"
  IL_00D5: call 0x2B000023  // Avalonia.Controls.NameScopeExtensions::Find
  IL_00DA: stfld 0x04000053  // RuinaModStudio.Views.DiceEditorWindow::EmptyState
  IL_00DF: ldarg.0
  IL_00E0: ldloc.0
  IL_00E1: brtrue.s IL_00E6
  IL_00E3: ldnull
  IL_00E4: br.s IL_00F1
  IL_00E6: ldloc.0
  IL_00E7: ldstr 0x70001AB3  // "EmptyMessage"
  IL_00EC: call 0x2B000015  // Avalonia.Controls.NameScopeExtensions::Find
  IL_00F1: stfld 0x04000054  // RuinaModStudio.Views.DiceEditorWindow::EmptyMessage
  IL_00F6: ldarg.0
  IL_00F7: ldloc.0
  IL_00F8: brtrue.s IL_00FD
  IL_00FA: ldnull
  IL_00FB: br.s IL_0108
  IL_00FD: ldloc.0
  IL_00FE: ldstr 0x70001ACD  // "FieldsPane"
  IL_0103: call 0x2B000024  // Avalonia.Controls.NameScopeExtensions::Find
  IL_0108: stfld 0x04000055  // RuinaModStudio.Views.DiceEditorWindow::FieldsPane
  IL_010D: ldarg.0
  IL_010E: ldloc.0
  IL_010F: brtrue.s IL_0114
  IL_0111: ldnull
  IL_0112: br.s IL_011F
  IL_0114: ldloc.0
  IL_0115: ldstr 0x70001AE3  // "SelectedTitle"
  IL_011A: call 0x2B000015  // Avalonia.Controls.NameScopeExtensions::Find
  IL_011F: stfld 0x04000056  // RuinaModStudio.Views.DiceEditorWindow::SelectedTitle
  IL_0124: ldarg.0
  IL_0125: ldloc.0
  IL_0126: brtrue.s IL_012B
  IL_0128: ldnull
  IL_0129: br.s IL_0136
  IL_012B: ldloc.0
  IL_012C: ldstr 0x70001AFF  // "Minimum"
  IL_0131: call 0x2B000012  // Avalonia.Controls.NameScopeExtensions::Find
  IL_0136: stfld 0x04000057  // RuinaModStudio.Views.DiceEditorWindow::Minimum
  IL_013B: ldarg.0
  IL_013C: ldloc.0
  IL_013D: brtrue.s IL_0142
  IL_013F: ldnull
  IL_0140: br.s IL_014D
  IL_0142: ldloc.0
  IL_0143: ldstr 0x70001B0F  // "Maximum"
  IL_0148: call 0x2B000012  // Avalonia.Controls.NameScopeExtensions::Find
  IL_014D: stfld 0x04000058  // RuinaModStudio.Views.DiceEditorWindow::Maximum
  IL_0152: ldarg.0
  IL_0153: ldloc.0
  IL_0154: brtrue.s IL_0159
  IL_0156: ldnull
  IL_0157: br.s IL_0164
  IL_0159: ldloc.0
  IL_015A: ldstr 0x70001B1F  // "Mean"
  IL_015F: call 0x2B000015  // Avalonia.Controls.NameScopeExtensions::Find
  IL_0164: stfld 0x04000059  // RuinaModStudio.Views.DiceEditorWindow::Mean
  IL_0169: ldarg.0
  IL_016A: ldloc.0
  IL_016B: brtrue.s IL_0170
  IL_016D: ldnull
  IL_016E: br.s IL_017B
  IL_0170: ldloc.0
  IL_0171: ldstr 0x70001B29  // "Kind"
  IL_0176: call 0x2B000012  // Avalonia.Controls.NameScopeExtensions::Find
  IL_017B: stfld 0x0400005A  // RuinaModStudio.Views.DiceEditorWindow::Kind
  IL_0180: ldarg.0
  IL_0181: ldloc.0
  IL_0182: brtrue.s IL_0187
  IL_0184: ldnull
  IL_0185: br.s IL_0192
  IL_0187: ldloc.0
  IL_0188: ldstr 0x70001B33  // "Detail"
  IL_018D: call 0x2B000012  // Avalonia.Controls.NameScopeExtensions::Find
  IL_0192: stfld 0x0400005B  // RuinaModStudio.Views.DiceEditorWindow::Detail
  IL_0197: ldarg.0
  IL_0198: ldloc.0
  IL_0199: brtrue.s IL_019E
  IL_019B: ldnull
  IL_019C: br.s IL_01A9
  IL_019E: ldloc.0
  IL_019F: ldstr 0x70001B41  // "Motion"
  IL_01A4: call 0x2B000012  // Avalonia.Controls.NameScopeExtensions::Find
  IL_01A9: stfld 0x0400005C  // RuinaModStudio.Views.DiceEditorWindow::Motion
  IL_01AE: ldarg.0
  IL_01AF: ldloc.0
  IL_01B0: brtrue.s IL_01B5
  IL_01B2: ldnull
  IL_01B3: br.s IL_01C0
  IL_01B5: ldloc.0
  IL_01B6: ldstr 0x70001B4F  // "EffectRes"
  IL_01BB: call 0x2B000012  // Avalonia.Controls.NameScopeExtensions::Find
  IL_01C0: stfld 0x0400005D  // RuinaModStudio.Views.DiceEditorWindow::EffectRes
  IL_01C5: ldarg.0
  IL_01C6: ldloc.0
  IL_01C7: brtrue.s IL_01CC
  IL_01C9: ldnull
  IL_01CA: br.s IL_01D7
  IL_01CC: ldloc.0
  IL_01CD: ldstr 0x70001B63  // "ScriptPanel"
  IL_01D2: call 0x2B000023  // Avalonia.Controls.NameScopeExtensions::Find
  IL_01D7: stfld 0x0400005E  // RuinaModStudio.Views.DiceEditorWindow::ScriptPanel
  IL_01DC: ldarg.0
  IL_01DD: ldloc.0
  IL_01DE: brtrue.s IL_01E3
  IL_01E0: ldnull
  IL_01E1: br.s IL_01EE
  IL_01E3: ldloc.0
  IL_01E4: ldstr 0x70001B7B  // "Script"
  IL_01E9: call 0x2B000012  // Avalonia.Controls.NameScopeExtensions::Find
  IL_01EE: stfld 0x0400005F  // RuinaModStudio.Views.DiceEditorWindow::Script
  IL_01F3: ldarg.0
  IL_01F4: ldloc.0
  IL_01F5: brtrue.s IL_01FA
  IL_01F7: ldnull
  IL_01F8: br.s IL_0205
  IL_01FA: ldloc.0
  IL_01FB: ldstr 0x70001B89  // "ActionScriptPanel"
  IL_0200: call 0x2B000023  // Avalonia.Controls.NameScopeExtensions::Find
  IL_0205: stfld 0x04000060  // RuinaModStudio.Views.DiceEditorWindow::ActionScriptPanel
  IL_020A: ldarg.0
  IL_020B: ldloc.0
  IL_020C: brtrue.s IL_0211
  IL_020E: ldnull
  IL_020F: br.s IL_021C
  IL_0211: ldloc.0
  IL_0212: ldstr 0x70001BAD  // "ActionScript"
  IL_0217: call 0x2B000012  // Avalonia.Controls.NameScopeExtensions::Find
  IL_021C: stfld 0x04000061  // RuinaModStudio.Views.DiceEditorWindow::ActionScript
  IL_0221: ldarg.0
  IL_0222: ldloc.0
  IL_0223: brtrue.s IL_0228
  IL_0225: ldnull
  IL_0226: br.s IL_0233
  IL_0228: ldloc.0
  IL_0229: ldstr 0x70001BC7  // "SelectDicePreset"
  IL_022E: call 0x2B000016  // Avalonia.Controls.NameScopeExtensions::Find
  IL_0233: stfld 0x04000062  // RuinaModStudio.Views.DiceEditorWindow::SelectDicePreset
  IL_0238: ldarg.0
  IL_0239: ldloc.0
  IL_023A: brtrue.s IL_023F
  IL_023C: ldnull
  IL_023D: br.s IL_024A
  IL_023F: ldloc.0
  IL_0240: ldstr 0x70001BE9  // "ClearDicePreset"
  IL_0245: call 0x2B000016  // Avalonia.Controls.NameScopeExtensions::Find
  IL_024A: stfld 0x04000063  // RuinaModStudio.Views.DiceEditorWindow::ClearDicePreset
  IL_024F: ldarg.0
  IL_0250: ldloc.0
  IL_0251: brtrue.s IL_0256
  IL_0253: ldnull
  IL_0254: br.s IL_0261
  IL_0256: ldloc.0
  IL_0257: ldstr 0x70001C09  // "Description"
  IL_025C: call 0x2B000012  // Avalonia.Controls.NameScopeExtensions::Find
  IL_0261: stfld 0x04000064  // RuinaModStudio.Views.DiceEditorWindow::Description
  IL_0266: ldarg.0
  IL_0267: ldloc.0
  IL_0268: brtrue.s IL_026D
  IL_026A: ldnull
  IL_026B: br.s IL_0278
  IL_026D: ldloc.0
  IL_026E: ldstr 0x70001583  // "Feedback"
  IL_0273: call 0x2B000015  // Avalonia.Controls.NameScopeExtensions::Find
  IL_0278: stfld 0x04000065  // RuinaModStudio.Views.DiceEditorWindow::Feedback
  IL_027D: ret
.end

.method 0x0600011C RuinaModStudio.Views.DiceEditorWindow::.cctor
.header 0x3013 7 0x0
  IL_0000: ldc.i4.5
  IL_0001: newarr 0x1B000043
  IL_0006: dup
  IL_0007: ldc.i4.0
  IL_0008: ldstr 0x70001C21  // "攻击 · 斩击"
  IL_000D: ldstr 0x70001C31  // "Atk"
  IL_0012: ldstr 0x70001803  // "Slash"
  IL_0017: ldstr 0x70001C39  // "J"
  IL_001C: newobj 0x0A0001B0  // ::.ctor
  IL_0021: stelem 0x1B000043
  IL_0026: dup
  IL_0027: ldc.i4.1
  IL_0028: ldstr 0x70001C3D  // "攻击 · 贯穿"
  IL_002D: ldstr 0x70001C31  // "Atk"
  IL_0032: ldstr 0x7000180F  // "Penetrate"
  IL_0037: ldstr 0x70001C4D  // "Z"
  IL_003C: newobj 0x0A0001B0  // ::.ctor
  IL_0041: stelem 0x1B000043
  IL_0046: dup
  IL_0047: ldc.i4.2
  IL_0048: ldstr 0x70001C51  // "攻击 · 打击"
  IL_004D: ldstr 0x70001C31  // "Atk"
  IL_0052: ldstr 0x70001823  // "Hit"
  IL_0057: ldstr 0x70001C61  // "H"
  IL_005C: newobj 0x0A0001B0  // ::.ctor
  IL_0061: stelem 0x1B000043
  IL_0066: dup
  IL_0067: ldc.i4.3
  IL_0068: ldstr 0x70001C65  // "防御 · 格挡"
  IL_006D: ldstr 0x70001C75  // "Def"
  IL_0072: ldstr 0x7000182B  // "Guard"
  IL_0077: ldstr 0x70001C7D  // "G"
  IL_007C: newobj 0x0A0001B0  // ::.ctor
  IL_0081: stelem 0x1B000043
  IL_0086: dup
  IL_0087: ldc.i4.4
  IL_0088: ldstr 0x70001C81  // "防御 · 闪避"
  IL_008D: ldstr 0x70001C75  // "Def"
  IL_0092: ldstr 0x70001837  // "Evasion"
  IL_0097: ldstr 0x70001C91  // "E"
  IL_009C: newobj 0x0A0001B0  // ::.ctor
  IL_00A1: stelem 0x1B000043
  IL_00A6: stsfld 0x04000043  // RuinaModStudio.Views.DiceEditorWindow::Presets
  IL_00AB: ret
.end

.method 0x0600011D RuinaModStudio.Views.DiceEditorWindow::<.ctor>b__11_1
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x0600010F  // RuinaModStudio.Views.DiceEditorWindow::Capture
  IL_0006: ret
.end

.method 0x0600011E RuinaModStudio.Views.DiceEditorWindow::<EnableGestures>g__Item|25_2
.header 0x3013 4 0x11000028
  IL_0000: newobj 0x06000131  // <>c__DisplayClass25_1::.ctor
  IL_0005: stloc.0
  IL_0006: ldloc.0
  IL_0007: ldarg.1
  IL_0008: stfld 0x0400006D  // <>c__DisplayClass25_1::action
  IL_000D: newobj 0x0A0001B1  // Avalonia.Controls.MenuItem::.ctor
  IL_0012: dup
  IL_0013: ldarg.0
  IL_0014: callvirt 0x0A0001B2  // Avalonia.Controls.Primitives.HeaderedSelectingItemsControl::set_Header
  IL_0019: dup
  IL_001A: ldloc.0
  IL_001B: ldftn 0x06000132  // <>c__DisplayClass25_1::<EnableGestures>b__8
  IL_0021: newobj 0x0A000157  // ::.ctor
  IL_0026: callvirt 0x0A0001B3  // Avalonia.Controls.MenuItem::add_Click
  IL_002B: ret
.end

.method 0x0600011F RuinaModStudio.Views.DiceEditorWindow::!XamlIlPopulate
.header 0x3013 19 0x11000029
  IL_0000: ldarg.0
  IL_0001: ldc.i4.1
  IL_0002: newarr 0x01000001  // System.Object
  IL_0007: dup
  IL_0008: ldc.i4.0
  IL_0009: ldsfld 0x0400171B  // NamespaceInfo:/Views/DiceEditorWindow.axaml::Singleton
  IL_000E: castclass 0x01000001  // System.Object
  IL_0013: stelem.ref
  IL_0014: ldstr 0x70001C95  // "avares://RuinaModStudio/Views/DiceEditorWindow.axaml"
  IL_0019: newobj 0x0A0001B4  // ::.ctor
  IL_001E: stloc.0
  IL_001F: ldloc.0
  IL_0020: ldarg.1
  IL_0021: stfld 0x0A0001B5  // ::RootObject
  IL_0026: ldloc.0
  IL_0027: ldarg.1
  IL_0028: stfld 0x0A0001B6  // ::IntermediateRoot
  IL_002D: ldarg.1
  IL_002E: dup
  IL_002F: dup
  IL_0030: dup
  IL_0031: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_0036: stloc.1
  IL_0037: ldloc.0
  IL_0038: ldloc.1
  IL_0039: callvirt 0x0A0001B7  // ::PushParent
  IL_003E: ldloc.1
  IL_003F: dup
  IL_0040: ldstr 0x70001CFF  // "编辑战斗骰子"
  IL_0045: callvirt 0x0A00011C  // Avalonia.Controls.Window::set_Title
  IL_004A: dup
  IL_004B: ldc.r8 0x1.c000000000000p+9
  IL_0054: callvirt 0x0A00011D  // Avalonia.Layout.Layoutable::set_Width
  IL_0059: dup
  IL_005A: ldc.r8 0x1.4c00000000000p+9
  IL_0063: callvirt 0x0A00011E  // Avalonia.Layout.Layoutable::set_Height
  IL_0068: dup
  IL_0069: ldc.r8 0x1.6800000000000p+9
  IL_0072: callvirt 0x0A00011F  // Avalonia.Layout.Layoutable::set_MinWidth
  IL_0077: dup
  IL_0078: ldc.r8 0x1.e000000000000p+8
  IL_0081: callvirt 0x0A000120  // Avalonia.Layout.Layoutable::set_MinHeight
  IL_0086: dup
  IL_0087: ldc.i4.2
  IL_0088: callvirt 0x0A000123  // Avalonia.Controls.Window::set_WindowStartupLocation
  IL_008D: dup
  IL_008E: ldc.i4.0
  IL_008F: callvirt 0x0A0001B8  // Avalonia.Controls.Window::set_ShowInTaskbar
  IL_0094: dup
  IL_0095: ldsfld 0x0A000091  // Avalonia.Controls.Primitives.TemplatedControl::BackgroundProperty
  IL_009A: ldstr 0x70000420  // "AppBackgroundBrush"
  IL_009F: newobj 0x0A000089  // Avalonia.Markup.Xaml.MarkupExtensions.DynamicResourceExtension::.ctor
  IL_00A4: dup
  IL_00A5: pop
  IL_00A6: ldloc.0
  IL_00A7: ldloc.0
  IL_00A8: ldsfld 0x0A000091  // Avalonia.Controls.Primitives.TemplatedControl::BackgroundProperty
  IL_00AD: stfld 0x0A0001B9  // ::ProvideTargetProperty
  IL_00B2: callvirt 0x0A00008B  // Avalonia.Markup.Xaml.MarkupExtensions.DynamicResourceExtension::ProvideValue
  IL_00B7: ldloc.0
  IL_00B8: ldnull
  IL_00B9: stfld 0x0A0001B9  // ::ProvideTargetProperty
  IL_00BE: callvirt 0x0A000122  // Avalonia.AvaloniaObject::Bind
  IL_00C3: pop
  IL_00C4: dup
  IL_00C5: dup
  IL_00C6: callvirt 0x0A0001BA  // Avalonia.StyledElement::get_Styles
  IL_00CB: newobj 0x0A000082  // Avalonia.Styling.Style::.ctor
  IL_00D0: dup
  IL_00D1: stloc.2
  IL_00D2: ldloc.0
  IL_00D3: ldloc.2
  IL_00D4: callvirt 0x0A0001B7  // ::PushParent
  IL_00D9: ldloc.2
  IL_00DA: dup
  IL_00DB: ldnull
  IL_00DC: ldtoken 0x01000049  // Avalonia.Controls.TextBlock
  IL_00E1: call 0x0A000083  // System.Type::GetTypeFromHandle
  IL_00E6: call 0x0A000084  // Avalonia.Styling.Selectors::OfType
  IL_00EB: ldstr 0x70001D0D  // "label"
  IL_00F0: call 0x0A000096  // Avalonia.Styling.Selectors::Class
  IL_00F5: callvirt 0x0A000085  // Avalonia.Styling.Style::set_Selector
  IL_00FA: dup
  IL_00FB: newobj 0x0A000086  // Avalonia.Styling.Setter::.ctor
  IL_0100: dup
  IL_0101: dup
  IL_0102: ldsfld 0x0A0000A7  // Avalonia.Controls.TextBlock::FontSizeProperty
  IL_0107: callvirt 0x0A000088  // Avalonia.Styling.Setter::set_Property
  IL_010C: ldc.r8 0x1.8000000000000p+3
  IL_0115: box 0x01000023  // System.Double
  IL_011A: callvirt 0x0A00008C  // Avalonia.Styling.Setter::set_Value
  IL_011F: callvirt 0x0A00008E  // Avalonia.Styling.StyleBase::Add
  IL_0124: newobj 0x0A000086  // Avalonia.Styling.Setter::.ctor
  IL_0129: dup
  IL_012A: stloc.3
  IL_012B: ldloc.0
  IL_012C: ldloc.3
  IL_012D: callvirt 0x0A0001B7  // ::PushParent
  IL_0132: ldloc.3
  IL_0133: dup
  IL_0134: ldsfld 0x0A0000A1  // Avalonia.Controls.TextBlock::ForegroundProperty
  IL_0139: callvirt 0x0A000088  // Avalonia.Styling.Setter::set_Property
  IL_013E: ldstr 0x700004FA  // "TextSecondaryBrush"
  IL_0143: newobj 0x0A000089  // Avalonia.Markup.Xaml.MarkupExtensions.DynamicResourceExtension::.ctor
  IL_0148: dup
  IL_0149: pop
  IL_014A: ldloc.0
  IL_014B: ldloc.0
  IL_014C: call 0x06001B28  // CompiledAvaloniaXaml.XamlIlHelpers::_____
  IL_0151: stfld 0x0A0001B9  // ::ProvideTargetProperty
  IL_0156: callvirt 0x0A00008B  // Avalonia.Markup.Xaml.MarkupExtensions.DynamicResourceExtension::ProvideValue
  IL_015B: ldloc.0
  IL_015C: ldnull
  IL_015D: stfld 0x0A0001B9  // ::ProvideTargetProperty
  IL_0162: callvirt 0x0A00008C  // Avalonia.Styling.Setter::set_Value
  IL_0167: ldloc.0
  IL_0168: callvirt 0x0A0001BB  // ::PopParent
  IL_016D: callvirt 0x0A00008E  // Avalonia.Styling.StyleBase::Add
  IL_0172: ldloc.0
  IL_0173: callvirt 0x0A0001BB  // ::PopParent
  IL_0178: callvirt 0x0A00007F  // Avalonia.Styling.Styles::Add
  IL_017D: dup
  IL_017E: callvirt 0x0A0001BA  // Avalonia.StyledElement::get_Styles
  IL_0183: newobj 0x0A000082  // Avalonia.Styling.Style::.ctor
  IL_0188: dup
  IL_0189: dup
  IL_018A: ldnull
  IL_018B: ldtoken 0x0100004E  // Avalonia.Controls.TextBox
  IL_0190: call 0x0A000083  // System.Type::GetTypeFromHandle
  IL_0195: call 0x0A000084  // Avalonia.Styling.Selectors::OfType
  IL_019A: ldstr 0x70001D19  // "diceText"
  IL_019F: call 0x0A000096  // Avalonia.Styling.Selectors::Class
  IL_01A4: callvirt 0x0A000085  // Avalonia.Styling.Style::set_Selector
  IL_01A9: dup
  IL_01AA: newobj 0x0A000086  // Avalonia.Styling.Setter::.ctor
  IL_01AF: dup
  IL_01B0: dup
  IL_01B1: ldsfld 0x0A0001BC  // Avalonia.Controls.TextBox::AcceptsReturnProperty
  IL_01B6: callvirt 0x0A000088  // Avalonia.Styling.Setter::set_Property
  IL_01BB: ldc.i4.1
  IL_01BC: box 0x010000D4  // System.Boolean
  IL_01C1: callvirt 0x0A00008C  // Avalonia.Styling.Setter::set_Value
  IL_01C6: callvirt 0x0A00008E  // Avalonia.Styling.StyleBase::Add
  IL_01CB: dup
  IL_01CC: newobj 0x0A000086  // Avalonia.Styling.Setter::.ctor
  IL_01D1: dup
  IL_01D2: dup
  IL_01D3: ldsfld 0x0A0001BD  // Avalonia.Layout.Layoutable::MaxHeightProperty
  IL_01D8: callvirt 0x0A000088  // Avalonia.Styling.Setter::set_Property
  IL_01DD: ldc.r8 0x1.2800000000000p+6
  IL_01E6: box 0x01000023  // System.Double
  IL_01EB: callvirt 0x0A00008C  // Avalonia.Styling.Setter::set_Value
  IL_01F0: callvirt 0x0A00008E  // Avalonia.Styling.StyleBase::Add
  IL_01F5: newobj 0x0A000086  // Avalonia.Styling.Setter::.ctor
  IL_01FA: dup
  IL_01FB: dup
  IL_01FC: ldsfld 0x0A0001BE  // Avalonia.Controls.TextBox::TextWrappingProperty
  IL_0201: callvirt 0x0A000088  // Avalonia.Styling.Setter::set_Property
  IL_0206: ldc.i4.1
  IL_0207: box 0x010000A8  // Avalonia.Media.TextWrapping
  IL_020C: callvirt 0x0A00008C  // Avalonia.Styling.Setter::set_Value
  IL_0211: callvirt 0x0A00008E  // Avalonia.Styling.StyleBase::Add
  IL_0216: callvirt 0x0A00007F  // Avalonia.Styling.Styles::Add
  IL_021B: callvirt 0x0A0001BA  // Avalonia.StyledElement::get_Styles
  IL_0220: newobj 0x0A000082  // Avalonia.Styling.Style::.ctor
  IL_0225: dup
  IL_0226: dup
  IL_0227: ldnull
  IL_0228: ldtoken 0x01000035  // Avalonia.Controls.Button
  IL_022D: call 0x0A000083  // System.Type::GetTypeFromHandle
  IL_0232: call 0x0A000084  // Avalonia.Styling.Selectors::OfType
  IL_0237: ldstr 0x70001D2B  // "rowTool"
  IL_023C: call 0x0A000096  // Avalonia.Styling.Selectors::Class
  IL_0241: callvirt 0x0A000085  // Avalonia.Styling.Style::set_Selector
  IL_0246: dup
  IL_0247: newobj 0x0A000086  // Avalonia.Styling.Setter::.ctor
  IL_024C: dup
  IL_024D: dup
  IL_024E: ldsfld 0x0A00009C  // Avalonia.Layout.Layoutable::HorizontalAlignmentProperty
  IL_0253: callvirt 0x0A000088  // Avalonia.Styling.Setter::set_Property
  IL_0258: ldc.i4.0
  IL_0259: box 0x01000046  // Avalonia.Layout.HorizontalAlignment
  IL_025E: callvirt 0x0A00008C  // Avalonia.Styling.Setter::set_Value
  IL_0263: callvirt 0x0A00008E  // Avalonia.Styling.StyleBase::Add
  IL_0268: newobj 0x0A000086  // Avalonia.Styling.Setter::.ctor
  IL_026D: dup
  IL_026E: dup
  IL_026F: ldsfld 0x0A00009D  // Avalonia.Controls.ContentControl::HorizontalContentAlignmentProperty
  IL_0274: callvirt 0x0A000088  // Avalonia.Styling.Setter::set_Property
  IL_0279: ldc.i4.2
  IL_027A: box 0x01000046  // Avalonia.Layout.HorizontalAlignment
  IL_027F: callvirt 0x0A00008C  // Avalonia.Styling.Setter::set_Value
  IL_0284: callvirt 0x0A00008E  // Avalonia.Styling.StyleBase::Add
  IL_0289: callvirt 0x0A00007F  // Avalonia.Styling.Styles::Add
  IL_028E: dup
  IL_028F: newobj 0x0A000124  // Avalonia.Controls.Grid::.ctor
  IL_0294: dup
  IL_0295: stloc.s 4
  IL_0297: dup
  IL_0298: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_029D: callvirt 0x0A000125  // Avalonia.Controls.ContentControl::set_Content
  IL_02A2: pop
  IL_02A3: ldloc.s 4
  IL_02A5: dup
  IL_02A6: stloc.s 5
  IL_02A8: ldloc.0
  IL_02A9: ldloc.s 5
  IL_02AB: callvirt 0x0A0001B7  // ::PushParent
  IL_02B0: ldloc.s 5
  IL_02B2: dup
  IL_02B3: ldc.r8 0x1.4000000000000p+4
  IL_02BC: ldc.r8 0x1.4000000000000p+4
  IL_02C5: ldc.r8 0x1.4000000000000p+4
  IL_02CE: ldc.r8 0x1.4000000000000p+4
  IL_02D7: newobj 0x0A000090  // Avalonia.Thickness::.ctor
  IL_02DC: callvirt 0x0A000126  // Avalonia.Layout.Layoutable::set_Margin
  IL_02E1: dup
  IL_02E2: newobj 0x0A000127  // Avalonia.Controls.RowDefinitions::.ctor
  IL_02E7: dup
  IL_02E8: ldc.i4.3
  IL_02E9: callvirt 0x0A000128  // ::set_Capacity
  IL_02EE: dup
  IL_02EF: ldc.r8 0x0.0p+0
  IL_02F8: ldc.i4.0
  IL_02F9: newobj 0x0A000129  // Avalonia.Controls.GridLength::.ctor
  IL_02FE: newobj 0x0A00012A  // Avalonia.Controls.RowDefinition::.ctor
  IL_0303: callvirt 0x0A00012B  // ::Add
  IL_0308: dup
  IL_0309: ldc.r8 0x1.0000000000000p+0
  IL_0312: ldc.i4.2
  IL_0313: newobj 0x0A000129  // Avalonia.Controls.GridLength::.ctor
  IL_0318: newobj 0x0A00012A  // Avalonia.Controls.RowDefinition::.ctor
  IL_031D: callvirt 0x0A00012B  // ::Add
  IL_0322: dup
  IL_0323: ldc.r8 0x0.0p+0
  IL_032C: ldc.i4.0
  IL_032D: newobj 0x0A000129  // Avalonia.Controls.GridLength::.ctor
  IL_0332: newobj 0x0A00012A  // Avalonia.Controls.RowDefinition::.ctor
  IL_0337: callvirt 0x0A00012B  // ::Add
  IL_033C: callvirt 0x0A00012C  // Avalonia.Controls.Grid::set_RowDefinitions
  IL_0341: dup
  IL_0342: ldc.r8 0x1.c000000000000p+3
  IL_034B: callvirt 0x0A00012D  // Avalonia.Controls.Grid::set_RowSpacing
  IL_0350: dup
  IL_0351: dup
  IL_0352: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_0357: newobj 0x0A000124  // Avalonia.Controls.Grid::.ctor
  IL_035C: dup
  IL_035D: stloc.s 6
  IL_035F: dup
  IL_0360: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_0365: callvirt 0x0A000130  // ::Add
  IL_036A: pop
  IL_036B: ldloc.s 6
  IL_036D: dup
  IL_036E: stloc.s 5
  IL_0370: ldloc.0
  IL_0371: ldloc.s 5
  IL_0373: callvirt 0x0A0001B7  // ::PushParent
  IL_0378: ldloc.s 5
  IL_037A: dup
  IL_037B: newobj 0x0A000140  // Avalonia.Controls.ColumnDefinitions::.ctor
  IL_0380: dup
  IL_0381: ldc.i4.2
  IL_0382: callvirt 0x0A000141  // ::set_Capacity
  IL_0387: dup
  IL_0388: ldc.r8 0x1.0000000000000p+0
  IL_0391: ldc.i4.2
  IL_0392: newobj 0x0A000129  // Avalonia.Controls.GridLength::.ctor
  IL_0397: newobj 0x0A000142  // Avalonia.Controls.ColumnDefinition::.ctor
  IL_039C: callvirt 0x0A000143  // ::Add
  IL_03A1: dup
  IL_03A2: ldc.r8 0x0.0p+0
  IL_03AB: ldc.i4.0
  IL_03AC: newobj 0x0A000129  // Avalonia.Controls.GridLength::.ctor
  IL_03B1: newobj 0x0A000142  // Avalonia.Controls.ColumnDefinition::.ctor
  IL_03B6: callvirt 0x0A000143  // ::Add
  IL_03BB: callvirt 0x0A000144  // Avalonia.Controls.Grid::set_ColumnDefinitions
  IL_03C0: dup
  IL_03C1: ldc.r8 0x1.8000000000000p+3
  IL_03CA: callvirt 0x0A000145  // Avalonia.Controls.Grid::set_ColumnSpacing
  IL_03CF: dup
  IL_03D0: dup
  IL_03D1: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_03D6: newobj 0x0A00012F  // Avalonia.Controls.StackPanel::.ctor
  IL_03DB: dup
  IL_03DC: stloc.s 7
  IL_03DE: dup
  IL_03DF: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_03E4: callvirt 0x0A000130  // ::Add
  IL_03E9: pop
  IL_03EA: ldloc.s 7
  IL_03EC: dup
  IL_03ED: dup
  IL_03EE: ldc.r8 0x1.0000000000000p+2
  IL_03F7: callvirt 0x0A000131  // Avalonia.Controls.StackPanel::set_Spacing
  IL_03FC: dup
  IL_03FD: dup
  IL_03FE: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_0403: newobj 0x0A000132  // Avalonia.Controls.TextBlock::.ctor
  IL_0408: dup
  IL_0409: stloc.s 8
  IL_040B: dup
  IL_040C: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_0411: callvirt 0x0A000130  // ::Add
  IL_0416: pop
  IL_0417: ldloc.s 8
  IL_0419: dup
  IL_041A: dup
  IL_041B: ldstr 0x70001D3B  // "骰子编排"
  IL_0420: callvirt 0x0A00010C  // Avalonia.Controls.TextBlock::set_Text
  IL_0425: dup
  IL_0426: ldc.r8 0x1.5000000000000p+4
  IL_042F: callvirt 0x0A000133  // Avalonia.Controls.TextBlock::set_FontSize
  IL_0434: ldc.i4 600
  IL_0439: callvirt 0x0A000134  // Avalonia.Controls.TextBlock::set_FontWeight
  IL_043E: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_0443: dup
  IL_0444: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_0449: newobj 0x0A000132  // Avalonia.Controls.TextBlock::.ctor
  IL_044E: dup
  IL_044F: stloc.s 9
  IL_0451: dup
  IL_0452: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_0457: callvirt 0x0A000130  // ::Add
  IL_045C: pop
  IL_045D: ldloc.s 9
  IL_045F: dup
  IL_0460: dup
  IL_0461: dup
  IL_0462: ldstr 0x70001A35  // "DiceHint"
  IL_0467: callvirt 0x0A00013C  // Avalonia.StyledElement::set_Name
  IL_046C: stloc.s 10
  IL_046E: ldloc.0
  IL_046F: ldfld 0x0A0001BF  // ::AvaloniaNameScope
  IL_0474: ldstr 0x70001A35  // "DiceHint"
  IL_0479: ldloc.s 10
  IL_047B: callvirt 0x0A00013E  // Avalonia.Controls.INameScope::Register
  IL_0480: dup
  IL_0481: ldstr 0x70001D45  // "按出骰顺序排列。应用后返回书页草稿，保存书页时写入项目。"
  IL_0486: callvirt 0x0A00010C  // Avalonia.Controls.TextBlock::set_Text
  IL_048B: dup
  IL_048C: callvirt 0x0A000137  // Avalonia.StyledElement::get_Classes
  IL_0491: ldstr 0x70001D0D  // "label"
  IL_0496: callvirt 0x0A000138  // Avalonia.Controls.Classes::Add
  IL_049B: ldc.i4.1
  IL_049C: callvirt 0x0A000136  // Avalonia.Controls.TextBlock::set_TextWrapping
  IL_04A1: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_04A6: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_04AB: dup
  IL_04AC: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_04B1: newobj 0x0A00014C  // Avalonia.Controls.Border::.ctor
  IL_04B6: dup
  IL_04B7: stloc.s 11
  IL_04B9: dup
  IL_04BA: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_04BF: callvirt 0x0A000130  // ::Add
  IL_04C4: pop
  IL_04C5: ldloc.s 11
  IL_04C7: dup
  IL_04C8: stloc.s 12
  IL_04CA: ldloc.0
  IL_04CB: ldloc.s 12
  IL_04CD: callvirt 0x0A0001B7  // ::PushParent
  IL_04D2: ldloc.s 12
  IL_04D4: dup
  IL_04D5: ldc.i4.1
  IL_04D6: call 0x0A000146  // Avalonia.Controls.Grid::SetColumn
  IL_04DB: dup
  IL_04DC: ldc.i4.2
  IL_04DD: callvirt 0x0A0001C0  // Avalonia.Layout.Layoutable::set_VerticalAlignment
  IL_04E2: dup
  IL_04E3: ldsfld 0x0A0000A2  // Avalonia.Controls.Border::BackgroundProperty
  IL_04E8: ldstr 0x700004B6  // "PanelBorderBrush"
  IL_04ED: newobj 0x0A000089  // Avalonia.Markup.Xaml.MarkupExtensions.DynamicResourceExtension::.ctor
  IL_04F2: dup
  IL_04F3: pop
  IL_04F4: ldloc.0
  IL_04F5: ldloc.0
  IL_04F6: ldsfld 0x0A0000A2  // Avalonia.Controls.Border::BackgroundProperty
  IL_04FB: stfld 0x0A0001B9  // ::ProvideTargetProperty
  IL_0500: callvirt 0x0A00008B  // Avalonia.Markup.Xaml.MarkupExtensions.DynamicResourceExtension::ProvideValue
  IL_0505: ldloc.0
  IL_0506: ldnull
  IL_0507: stfld 0x0A0001B9  // ::ProvideTargetProperty
  IL_050C: callvirt 0x0A000122  // Avalonia.AvaloniaObject::Bind
  IL_0511: pop
  IL_0512: dup
  IL_0513: ldc.r8 0x1.0000000000000p+3
  IL_051C: ldc.r8 0x1.0000000000000p+3
  IL_0525: ldc.r8 0x1.0000000000000p+3
  IL_052E: ldc.r8 0x1.0000000000000p+3
  IL_0537: newobj 0x0A000095  // Avalonia.CornerRadius::.ctor
  IL_053C: callvirt 0x0A00014D  // Avalonia.Controls.Border::set_CornerRadius
  IL_0541: dup
  IL_0542: ldc.r8 0x1.8000000000000p+3
  IL_054B: ldc.r8 0x1.c000000000000p+2
  IL_0554: ldc.r8 0x1.8000000000000p+3
  IL_055D: ldc.r8 0x1.c000000000000p+2
  IL_0566: newobj 0x0A000090  // Avalonia.Thickness::.ctor
  IL_056B: callvirt 0x0A00014E  // Avalonia.Controls.Decorator::set_Padding
  IL_0570: dup
  IL_0571: newobj 0x0A000132  // Avalonia.Controls.TextBlock::.ctor
  IL_0576: dup
  IL_0577: stloc.s 13
  IL_0579: dup
  IL_057A: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_057F: callvirt 0x0A00014F  // Avalonia.Controls.Decorator::set_Child
  IL_0584: pop
  IL_0585: ldloc.s 13
  IL_0587: dup
  IL_0588: dup
  IL_0589: dup
  IL_058A: ldstr 0x70001A47  // "DiceCount"
  IL_058F: callvirt 0x0A00013C  // Avalonia.StyledElement::set_Name
  IL_0594: stloc.s 10
  IL_0596: ldloc.0
  IL_0597: ldfld 0x0A0001BF  // ::AvaloniaNameScope
  IL_059C: ldstr 0x70001A47  // "DiceCount"
  IL_05A1: ldloc.s 10
  IL_05A3: callvirt 0x0A00013E  // Avalonia.Controls.INameScope::Register
  IL_05A8: ldc.i4 600
  IL_05AD: callvirt 0x0A000134  // Avalonia.Controls.TextBlock::set_FontWeight
  IL_05B2: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_05B7: ldloc.0
  IL_05B8: callvirt 0x0A0001BB  // ::PopParent
  IL_05BD: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_05C2: ldloc.0
  IL_05C3: callvirt 0x0A0001BB  // ::PopParent
  IL_05C8: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_05CD: dup
  IL_05CE: dup
  IL_05CF: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_05D4: newobj 0x0A000124  // Avalonia.Controls.Grid::.ctor
  IL_05D9: dup
  IL_05DA: stloc.s 14
  IL_05DC: dup
  IL_05DD: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_05E2: callvirt 0x0A000130  // ::Add
  IL_05E7: pop
  IL_05E8: ldloc.s 14
  IL_05EA: dup
  IL_05EB: stloc.s 5
  IL_05ED: ldloc.0
  IL_05EE: ldloc.s 5
  IL_05F0: callvirt 0x0A0001B7  // ::PushParent
  IL_05F5: ldloc.s 5
  IL_05F7: dup
  IL_05F8: ldc.i4.1
  IL_05F9: call 0x0A00013A  // Avalonia.Controls.Grid::SetRow
  IL_05FE: dup
  IL_05FF: newobj 0x0A000140  // Avalonia.Controls.ColumnDefinitions::.ctor
  IL_0604: dup
  IL_0605: ldc.i4.2
  IL_0606: callvirt 0x0A000141  // ::set_Capacity
  IL_060B: dup
  IL_060C: ldc.r8 0x1.0800000000000p+8
  IL_0615: ldc.i4.1
  IL_0616: newobj 0x0A000129  // Avalonia.Controls.GridLength::.ctor
  IL_061B: newobj 0x0A000142  // Avalonia.Controls.ColumnDefinition::.ctor
  IL_0620: callvirt 0x0A000143  // ::Add
  IL_0625: dup
  IL_0626: ldc.r8 0x1.0000000000000p+0
  IL_062F: ldc.i4.2
  IL_0630: newobj 0x0A000129  // Avalonia.Controls.GridLength::.ctor
  IL_0635: newobj 0x0A000142  // Avalonia.Controls.ColumnDefinition::.ctor
  IL_063A: callvirt 0x0A000143  // ::Add
  IL_063F: callvirt 0x0A000144  // Avalonia.Controls.Grid::set_ColumnDefinitions
  IL_0644: dup
  IL_0645: ldc.r8 0x1.c000000000000p+3
  IL_064E: callvirt 0x0A000145  // Avalonia.Controls.Grid::set_ColumnSpacing
  IL_0653: dup
  IL_0654: dup
  IL_0655: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_065A: newobj 0x0A00014C  // Avalonia.Controls.Border::.ctor
  IL_065F: dup
  IL_0660: stloc.s 15
  IL_0662: dup
  IL_0663: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_0668: callvirt 0x0A000130  // ::Add
  IL_066D: pop
  IL_066E: ldloc.s 15
  IL_0670: dup
  IL_0671: stloc.s 12
  IL_0673: ldloc.0
  IL_0674: ldloc.s 12
  IL_0676: callvirt 0x0A0001B7  // ::PushParent
  IL_067B: ldloc.s 12
  IL_067D: dup
  IL_067E: callvirt 0x0A000137  // Avalonia.StyledElement::get_Classes
  IL_0683: ldstr 0x7000069A  // "panel"
  IL_0688: callvirt 0x0A000138  // Avalonia.Controls.Classes::Add
  IL_068D: dup
  IL_068E: ldc.r8 0x1.8000000000000p+3
  IL_0697: ldc.r8 0x1.8000000000000p+3
  IL_06A0: ldc.r8 0x1.8000000000000p+3
  IL_06A9: ldc.r8 0x1.8000000000000p+3
  IL_06B2: newobj 0x0A000090  // Avalonia.Thickness::.ctor
  IL_06B7: callvirt 0x0A00014E  // Avalonia.Controls.Decorator::set_Padding
  IL_06BC: dup
  IL_06BD: newobj 0x0A000124  // Avalonia.Controls.Grid::.ctor
  IL_06C2: dup
  IL_06C3: stloc.s 16
  IL_06C5: dup
  IL_06C6: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_06CB: callvirt 0x0A00014F  // Avalonia.Controls.Decorator::set_Child
  IL_06D0: pop
  IL_06D1: ldloc.s 16
  IL_06D3: dup
  IL_06D4: stloc.s 5
  IL_06D6: ldloc.0
  IL_06D7: ldloc.s 5
  IL_06D9: callvirt 0x0A0001B7  // ::PushParent
  IL_06DE: ldloc.s 5
  IL_06E0: dup
  IL_06E1: newobj 0x0A000127  // Avalonia.Controls.RowDefinitions::.ctor
  IL_06E6: dup
  IL_06E7: ldc.i4.5
  IL_06E8: callvirt 0x0A000128  // ::set_Capacity
  IL_06ED: dup
  IL_06EE: ldc.r8 0x0.0p+0
  IL_06F7: ldc.i4.0
  IL_06F8: newobj 0x0A000129  // Avalonia.Controls.GridLength::.ctor
  IL_06FD: newobj 0x0A00012A  // Avalonia.Controls.RowDefinition::.ctor
  IL_0702: callvirt 0x0A00012B  // ::Add
  IL_0707: dup
  IL_0708: ldc.r8 0x0.0p+0
  IL_0711: ldc.i4.0
  IL_0712: newobj 0x0A000129  // Avalonia.Controls.GridLength::.ctor
  IL_0717: newobj 0x0A00012A  // Avalonia.Controls.RowDefinition::.ctor
  IL_071C: callvirt 0x0A00012B  // ::Add
  IL_0721: dup
  IL_0722: ldc.r8 0x1.0000000000000p+0
  IL_072B: ldc.i4.2
  IL_072C: newobj 0x0A000129  // Avalonia.Controls.GridLength::.ctor
  IL_0731: newobj 0x0A00012A  // Avalonia.Controls.RowDefinition::.ctor
  IL_0736: callvirt 0x0A00012B  // ::Add
  IL_073B: dup
  IL_073C: ldc.r8 0x0.0p+0
  IL_0745: ldc.i4.0
  IL_0746: newobj 0x0A000129  // Avalonia.Controls.GridLength::.ctor
  IL_074B: newobj 0x0A00012A  // Avalonia.Controls.RowDefinition::.ctor
  IL_0750: callvirt 0x0A00012B  // ::Add
  IL_0755: dup
  IL_0756: ldc.r8 0x0.0p+0
  IL_075F: ldc.i4.0
  IL_0760: newobj 0x0A000129  // Avalonia.Controls.GridLength::.ctor
  IL_0765: newobj 0x0A00012A  // Avalonia.Controls.RowDefinition::.ctor
  IL_076A: callvirt 0x0A00012B  // ::Add
  IL_076F: callvirt 0x0A00012C  // Avalonia.Controls.Grid::set_RowDefinitions
  IL_0774: dup
  IL_0775: ldc.r8 0x1.0000000000000p+3
  IL_077E: callvirt 0x0A00012D  // Avalonia.Controls.Grid::set_RowSpacing
  IL_0783: dup
  IL_0784: dup
  IL_0785: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_078A: newobj 0x0A000132  // Avalonia.Controls.TextBlock::.ctor
  IL_078F: dup
  IL_0790: stloc.s 17
  IL_0792: dup
  IL_0793: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_0798: callvirt 0x0A000130  // ::Add
  IL_079D: pop
  IL_079E: ldloc.s 17
  IL_07A0: dup
  IL_07A1: dup
  IL_07A2: ldstr 0x70001D7F  // "选择预设并新增"
  IL_07A7: callvirt 0x0A00010C  // Avalonia.Controls.TextBlock::set_Text
  IL_07AC: callvirt 0x0A000137  // Avalonia.StyledElement::get_Classes
  IL_07B1: ldstr 0x70001D0D  // "label"
  IL_07B6: callvirt 0x0A000138  // Avalonia.Controls.Classes::Add
  IL_07BB: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_07C0: dup
  IL_07C1: dup
  IL_07C2: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_07C7: newobj 0x0A000124  // Avalonia.Controls.Grid::.ctor
  IL_07CC: dup
  IL_07CD: stloc.s 18
  IL_07CF: dup
  IL_07D0: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_07D5: callvirt 0x0A000130  // ::Add
  IL_07DA: pop
  IL_07DB: ldloc.s 18
  IL_07DD: dup
  IL_07DE: dup
  IL_07DF: ldc.i4.1
  IL_07E0: call 0x0A00013A  // Avalonia.Controls.Grid::SetRow
  IL_07E5: dup
  IL_07E6: newobj 0x0A000140  // Avalonia.Controls.ColumnDefinitions::.ctor
  IL_07EB: dup
  IL_07EC: ldc.i4.2
  IL_07ED: callvirt 0x0A000141  // ::set_Capacity
  IL_07F2: dup
  IL_07F3: ldc.r8 0x1.0000000000000p+0
  IL_07FC: ldc.i4.2
  IL_07FD: newobj 0x0A000129  // Avalonia.Controls.GridLength::.ctor
  IL_0802: newobj 0x0A000142  // Avalonia.Controls.ColumnDefinition::.ctor
  IL_0807: callvirt 0x0A000143  // ::Add
  IL_080C: dup
  IL_080D: ldc.r8 0x0.0p+0
  IL_0816: ldc.i4.0
  IL_0817: newobj 0x0A000129  // Avalonia.Controls.GridLength::.ctor
  IL_081C: newobj 0x0A000142  // Avalonia.Controls.ColumnDefinition::.ctor
  IL_0821: callvirt 0x0A000143  // ::Add
  IL_0826: callvirt 0x0A000144  // Avalonia.Controls.Grid::set_ColumnDefinitions
  IL_082B: dup
  IL_082C: ldc.r8 0x1.8000000000000p+2
  IL_0835: callvirt 0x0A000145  // Avalonia.Controls.Grid::set_ColumnSpacing
  IL_083A: dup
  IL_083B: dup
  IL_083C: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_0841: newobj 0x0A0001C1  // Avalonia.Controls.ComboBox::.ctor
  IL_0846: dup
  IL_0847: stloc.s 19
  IL_0849: dup
  IL_084A: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_084F: callvirt 0x0A000130  // ::Add
  IL_0854: pop
  IL_0855: ldloc.s 19
  IL_0857: dup
  IL_0858: dup
  IL_0859: dup
  IL_085A: ldstr 0x70001A5B  // "Preset"
  IL_085F: callvirt 0x0A00013C  // Avalonia.StyledElement::set_Name
  IL_0864: stloc.s 10
  IL_0866: ldloc.0
  IL_0867: ldfld 0x0A0001BF  // ::AvaloniaNameScope
  IL_086C: ldstr 0x70001A5B  // "Preset"
  IL_0871: ldloc.s 10
  IL_0873: callvirt 0x0A00013E  // Avalonia.Controls.INameScope::Register
  IL_0878: ldc.i4.0
  IL_0879: callvirt 0x0A000153  // Avalonia.Layout.Layoutable::set_HorizontalAlignment
  IL_087E: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_0883: dup
  IL_0884: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_0889: newobj 0x0A000154  // Avalonia.Controls.Button::.ctor
  IL_088E: dup
  IL_088F: stloc.s 20
  IL_0891: dup
  IL_0892: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_0897: callvirt 0x0A000130  // ::Add
  IL_089C: pop
  IL_089D: ldloc.s 20
  IL_089F: dup
  IL_08A0: dup
  IL_08A1: ldc.i4.1
  IL_08A2: call 0x0A000146  // Avalonia.Controls.Grid::SetColumn
  IL_08A7: dup
  IL_08A8: ldstr 0x70001D8F  // "＋ 新增"
  IL_08AD: callvirt 0x0A000125  // Avalonia.Controls.ContentControl::set_Content
  IL_08B2: ldloc.s 21
  IL_08B4: ldfld 0x0A000156  // Avalonia.Controls.Button::ClickEvent
  IL_08B9: ldloc.0
  IL_08BA: ldfld 0x0A0001B5  // ::RootObject
  IL_08BF: ldftn 0x06000112  // RuinaModStudio.Views.DiceEditorWindow::Add_Click
  IL_08C5: newobj 0x0A000157  // ::.ctor
  IL_08CA: ldc.i4.5
  IL_08CB: ldc.i4.0
  IL_08CC: callvirt 0x0A000158  // Avalonia.Interactivity.Interactive::AddHandler
  IL_08D1: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_08D6: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_08DB: dup
  IL_08DC: dup
  IL_08DD: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_08E2: newobj 0x0A0001C2  // Avalonia.Controls.ListBox::.ctor
  IL_08E7: dup
  IL_08E8: stloc.s 22
  IL_08EA: dup
  IL_08EB: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_08F0: callvirt 0x0A000130  // ::Add
  IL_08F5: pop
  IL_08F6: ldloc.s 22
  IL_08F8: dup
  IL_08F9: stloc.s 23
  IL_08FB: ldloc.0
  IL_08FC: ldloc.s 23
  IL_08FE: callvirt 0x0A0001B7  // ::PushParent
  IL_0903: ldloc.s 23
  IL_0905: dup
  IL_0906: ldc.i4.2
  IL_0907: call 0x0A00013A  // Avalonia.Controls.Grid::SetRow
  IL_090C: dup
  IL_090D: dup
  IL_090E: ldstr 0x70001A69  // "Order"
  IL_0913: callvirt 0x0A00013C  // Avalonia.StyledElement::set_Name
  IL_0918: stloc.s 10
  IL_091A: ldloc.0
  IL_091B: ldfld 0x0A0001BF  // ::AvaloniaNameScope
  IL_0920: ldstr 0x70001A69  // "Order"
  IL_0925: ldloc.s 10
  IL_0927: callvirt 0x0A00013E  // Avalonia.Controls.INameScope::Register
  IL_092C: dup
  IL_092D: ldloc.s 23
  IL_092F: ldfld 0x0A0001C3  // Avalonia.Controls.Primitives.SelectingItemsControl::SelectionChangedEvent
  IL_0934: ldloc.0
  IL_0935: ldfld 0x0A0001B5  // ::RootObject
  IL_093A: ldftn 0x0600010D  // RuinaModStudio.Views.DiceEditorWindow::Order_SelectionChanged
  IL_0940: newobj 0x0A0001C4  // ::.ctor
  IL_0945: ldc.i4.5
  IL_0946: ldc.i4.0
  IL_0947: callvirt 0x2B000025  // Avalonia.Interactivity.Interactive::AddHandler
  IL_094C: dup
  IL_094D: ldc.i4 16777215
  IL_0952: newobj 0x0A00009B  // Avalonia.Media.Immutable.ImmutableSolidColorBrush::.ctor
  IL_0957: callvirt 0x0A0001C5  // Avalonia.Controls.Primitives.TemplatedControl::set_Background
  IL_095C: dup
  IL_095D: ldc.r8 0x0.0p+0
  IL_0966: ldc.r8 0x0.0p+0
  IL_096F: ldc.r8 0x0.0p+0
  IL_0978: ldc.r8 0x0.0p+0
  IL_0981: newobj 0x0A000090  // Avalonia.Thickness::.ctor
  IL_0986: callvirt 0x0A0001C6  // Avalonia.Controls.Primitives.TemplatedControl::set_BorderThickness
  IL_098B: dup
  IL_098C: newobj 0x0A0001C7  // Avalonia.Markup.Xaml.Templates.DataTemplate::.ctor
  IL_0991: dup
  IL_0992: stloc.s 24
  IL_0994: ldloc.0
  IL_0995: ldloc.s 24
  IL_0997: callvirt 0x0A0001B7  // ::PushParent
  IL_099C: ldloc.s 24
  IL_099E: dup
  IL_099F: ldtoken 0x02000015  // RuinaModStudio.Views.DraftDie
  IL_09A4: call 0x0A000083  // System.Type::GetTypeFromHandle
  IL_09A9: callvirt 0x0A0001C8  // Avalonia.Markup.Xaml.Templates.DataTemplate::set_DataType
  IL_09AE: ldftn 0x06000135  // ______::Build_1
  IL_09B4: ldloc.0
  IL_09B5: call 0x2B000026  // Avalonia.Markup.Xaml.XamlIl.Runtime.XamlIlRuntimeHelpers::DeferredTransformationFactoryV3
  IL_09BA: callvirt 0x0A0001C9  // Avalonia.Markup.Xaml.Templates.DataTemplate::set_Content
  IL_09BF: ldloc.0
  IL_09C0: callvirt 0x0A0001BB  // ::PopParent
  IL_09C5: callvirt 0x0A0001CA  // Avalonia.Controls.ItemsControl::set_ItemTemplate
  IL_09CA: pop
  IL_09CB: ldloc.0
  IL_09CC: callvirt 0x0A0001BB  // ::PopParent
  IL_09D1: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_09D6: dup
  IL_09D7: dup
  IL_09D8: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_09DD: newobj 0x0A000124  // Avalonia.Controls.Grid::.ctor
  IL_09E2: dup
  IL_09E3: stloc.s 25
  IL_09E5: dup
  IL_09E6: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_09EB: callvirt 0x0A000130  // ::Add
  IL_09F0: pop
  IL_09F1: ldloc.s 25
  IL_09F3: dup
  IL_09F4: dup
  IL_09F5: ldc.i4.3
  IL_09F6: call 0x0A00013A  // Avalonia.Controls.Grid::SetRow
  IL_09FB: dup
  IL_09FC: newobj 0x0A000140  // Avalonia.Controls.ColumnDefinitions::.ctor
  IL_0A01: dup
  IL_0A02: ldc.i4.2
  IL_0A03: callvirt 0x0A000141  // ::set_Capacity
  IL_0A08: dup
  IL_0A09: ldc.r8 0x1.0000000000000p+0
  IL_0A12: ldc.i4.2
  IL_0A13: newobj 0x0A000129  // Avalonia.Controls.GridLength::.ctor
  IL_0A18: newobj 0x0A000142  // Avalonia.Controls.ColumnDefinition::.ctor
  IL_0A1D: callvirt 0x0A000143  // ::Add
  IL_0A22: dup
  IL_0A23: ldc.r8 0x1.0000000000000p+0
  IL_0A2C: ldc.i4.2
  IL_0A2D: newobj 0x0A000129  // Avalonia.Controls.GridLength::.ctor
  IL_0A32: newobj 0x0A000142  // Avalonia.Controls.ColumnDefinition::.ctor
  IL_0A37: callvirt 0x0A000143  // ::Add
  IL_0A3C: callvirt 0x0A000144  // Avalonia.Controls.Grid::set_ColumnDefinitions
  IL_0A41: dup
  IL_0A42: ldc.r8 0x1.8000000000000p+2
  IL_0A4B: callvirt 0x0A000145  // Avalonia.Controls.Grid::set_ColumnSpacing
  IL_0A50: dup
  IL_0A51: dup
  IL_0A52: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_0A57: newobj 0x0A000154  // Avalonia.Controls.Button::.ctor
  IL_0A5C: dup
  IL_0A5D: stloc.s 26
  IL_0A5F: dup
  IL_0A60: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_0A65: callvirt 0x0A000130  // ::Add
  IL_0A6A: pop
  IL_0A6B: ldloc.s 26
  IL_0A6D: dup
  IL_0A6E: dup
  IL_0A6F: dup
  IL_0A70: ldstr 0x70001A75  // "Up"
  IL_0A75: callvirt 0x0A00013C  // Avalonia.StyledElement::set_Name
  IL_0A7A: stloc.s 10
  IL_0A7C: ldloc.0
  IL_0A7D: ldfld 0x0A0001BF  // ::AvaloniaNameScope
  IL_0A82: ldstr 0x70001A75  // "Up"
  IL_0A87: ldloc.s 10
  IL_0A89: callvirt 0x0A00013E  // Avalonia.Controls.INameScope::Register
  IL_0A8E: dup
  IL_0A8F: callvirt 0x0A000137  // Avalonia.StyledElement::get_Classes
  IL_0A94: ldstr 0x70001D2B  // "rowTool"
  IL_0A99: callvirt 0x0A000138  // Avalonia.Controls.Classes::Add
  IL_0A9E: dup
  IL_0A9F: ldstr 0x70001D99  // "↑ 上移"
  IL_0AA4: callvirt 0x0A000125  // Avalonia.Controls.ContentControl::set_Content
  IL_0AA9: ldloc.s 21
  IL_0AAB: ldfld 0x0A000156  // Avalonia.Controls.Button::ClickEvent
  IL_0AB0: ldloc.0
  IL_0AB1: ldfld 0x0A0001B5  // ::RootObject
  IL_0AB6: ldftn 0x06000115  // RuinaModStudio.Views.DiceEditorWindow::MoveUp_Click
  IL_0ABC: newobj 0x0A000157  // ::.ctor
  IL_0AC1: ldc.i4.5
  IL_0AC2: ldc.i4.0
  IL_0AC3: callvirt 0x0A000158  // Avalonia.Interactivity.Interactive::AddHandler
  IL_0AC8: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_0ACD: dup
  IL_0ACE: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_0AD3: newobj 0x0A000154  // Avalonia.Controls.Button::.ctor
  IL_0AD8: dup
  IL_0AD9: stloc.s 27
  IL_0ADB: dup
  IL_0ADC: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_0AE1: callvirt 0x0A000130  // ::Add
  IL_0AE6: pop
  IL_0AE7: ldloc.s 27
  IL_0AE9: dup
  IL_0AEA: dup
  IL_0AEB: ldc.i4.1
  IL_0AEC: call 0x0A000146  // Avalonia.Controls.Grid::SetColumn
  IL_0AF1: dup
  IL_0AF2: dup
  IL_0AF3: ldstr 0x70001A7B  // "Down"
  IL_0AF8: callvirt 0x0A00013C  // Avalonia.StyledElement::set_Name
  IL_0AFD: stloc.s 10
  IL_0AFF: ldloc.0
  IL_0B00: ldfld 0x0A0001BF  // ::AvaloniaNameScope
  IL_0B05: ldstr 0x70001A7B  // "Down"
  IL_0B0A: ldloc.s 10
  IL_0B0C: callvirt 0x0A00013E  // Avalonia.Controls.INameScope::Register
  IL_0B11: dup
  IL_0B12: callvirt 0x0A000137  // Avalonia.StyledElement::get_Classes
  IL_0B17: ldstr 0x70001D2B  // "rowTool"
  IL_0B1C: callvirt 0x0A000138  // Avalonia.Controls.Classes::Add
  IL_0B21: dup
  IL_0B22: ldstr 0x70001DA3  // "↓ 下移"
  IL_0B27: callvirt 0x0A000125  // Avalonia.Controls.ContentControl::set_Content
  IL_0B2C: ldloc.s 21
  IL_0B2E: ldfld 0x0A000156  // Avalonia.Controls.Button::ClickEvent
  IL_0B33: ldloc.0
  IL_0B34: ldfld 0x0A0001B5  // ::RootObject
  IL_0B39: ldftn 0x06000116  // RuinaModStudio.Views.DiceEditorWindow::MoveDown_Click
  IL_0B3F: newobj 0x0A000157  // ::.ctor
  IL_0B44: ldc.i4.5
  IL_0B45: ldc.i4.0
  IL_0B46: callvirt 0x0A000158  // Avalonia.Interactivity.Interactive::AddHandler
  IL_0B4B: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_0B50: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_0B55: dup
  IL_0B56: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_0B5B: newobj 0x0A000124  // Avalonia.Controls.Grid::.ctor
  IL_0B60: dup
  IL_0B61: stloc.s 28
  IL_0B63: dup
  IL_0B64: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_0B69: callvirt 0x0A000130  // ::Add
  IL_0B6E: pop
  IL_0B6F: ldloc.s 28
  IL_0B71: dup
  IL_0B72: dup
  IL_0B73: ldc.i4.4
  IL_0B74: call 0x0A00013A  // Avalonia.Controls.Grid::SetRow
  IL_0B79: dup
  IL_0B7A: newobj 0x0A000140  // Avalonia.Controls.ColumnDefinitions::.ctor
  IL_0B7F: dup
  IL_0B80: ldc.i4.2
  IL_0B81: callvirt 0x0A000141  // ::set_Capacity
  IL_0B86: dup
  IL_0B87: ldc.r8 0x1.0000000000000p+0
  IL_0B90: ldc.i4.2
  IL_0B91: newobj 0x0A000129  // Avalonia.Controls.GridLength::.ctor
  IL_0B96: newobj 0x0A000142  // Avalonia.Controls.ColumnDefinition::.ctor
  IL_0B9B: callvirt 0x0A000143  // ::Add
  IL_0BA0: dup
  IL_0BA1: ldc.r8 0x1.0000000000000p+0
  IL_0BAA: ldc.i4.2
  IL_0BAB: newobj 0x0A000129  // Avalonia.Controls.GridLength::.ctor
  IL_0BB0: newobj 0x0A000142  // Avalonia.Controls.ColumnDefinition::.ctor
  IL_0BB5: callvirt 0x0A000143  // ::Add
  IL_0BBA: callvirt 0x0A000144  // Avalonia.Controls.Grid::set_ColumnDefinitions
  IL_0BBF: dup
  IL_0BC0: ldc.r8 0x1.8000000000000p+2
  IL_0BC9: callvirt 0x0A000145  // Avalonia.Controls.Grid::set_ColumnSpacing
  IL_0BCE: dup
  IL_0BCF: dup
  IL_0BD0: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_0BD5: newobj 0x0A000154  // Avalonia.Controls.Button::.ctor
  IL_0BDA: dup
  IL_0BDB: stloc.s 29
  IL_0BDD: dup
  IL_0BDE: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_0BE3: callvirt 0x0A000130  // ::Add
  IL_0BE8: pop
  IL_0BE9: ldloc.s 29
  IL_0BEB: dup
  IL_0BEC: dup
  IL_0BED: dup
  IL_0BEE: ldstr 0x70001A85  // "Copy"
  IL_0BF3: callvirt 0x0A00013C  // Avalonia.StyledElement::set_Name
  IL_0BF8: stloc.s 10
  IL_0BFA: ldloc.0
  IL_0BFB: ldfld 0x0A0001BF  // ::AvaloniaNameScope
  IL_0C00: ldstr 0x70001A85  // "Copy"
  IL_0C05: ldloc.s 10
  IL_0C07: callvirt 0x0A00013E  // Avalonia.Controls.INameScope::Register
  IL_0C0C: dup
  IL_0C0D: callvirt 0x0A000137  // Avalonia.StyledElement::get_Classes
  IL_0C12: ldstr 0x70001D2B  // "rowTool"
  IL_0C17: callvirt 0x0A000138  // Avalonia.Controls.Classes::Add
  IL_0C1C: dup
  IL_0C1D: ldstr 0x70001DAD  // "复制"
  IL_0C22: callvirt 0x0A000125  // Avalonia.Controls.ContentControl::set_Content
  IL_0C27: ldloc.s 21
  IL_0C29: ldfld 0x0A000156  // Avalonia.Controls.Button::ClickEvent
  IL_0C2E: ldloc.0
  IL_0C2F: ldfld 0x0A0001B5  // ::RootObject
  IL_0C34: ldftn 0x06000113  // RuinaModStudio.Views.DiceEditorWindow::Copy_Click
  IL_0C3A: newobj 0x0A000157  // ::.ctor
  IL_0C3F: ldc.i4.5
  IL_0C40: ldc.i4.0
  IL_0C41: callvirt 0x0A000158  // Avalonia.Interactivity.Interactive::AddHandler
  IL_0C46: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_0C4B: dup
  IL_0C4C: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_0C51: newobj 0x0A000154  // Avalonia.Controls.Button::.ctor
  IL_0C56: dup
  IL_0C57: stloc.s 30
  IL_0C59: dup
  IL_0C5A: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_0C5F: callvirt 0x0A000130  // ::Add
  IL_0C64: pop
  IL_0C65: ldloc.s 30
  IL_0C67: dup
  IL_0C68: dup
  IL_0C69: ldc.i4.1
  IL_0C6A: call 0x0A000146  // Avalonia.Controls.Grid::SetColumn
  IL_0C6F: dup
  IL_0C70: dup
  IL_0C71: ldstr 0x70001A8F  // "Remove"
  IL_0C76: callvirt 0x0A00013C  // Avalonia.StyledElement::set_Name
  IL_0C7B: stloc.s 10
  IL_0C7D: ldloc.0
  IL_0C7E: ldfld 0x0A0001BF  // ::AvaloniaNameScope
  IL_0C83: ldstr 0x70001A8F  // "Remove"
  IL_0C88: ldloc.s 10
  IL_0C8A: callvirt 0x0A00013E  // Avalonia.Controls.INameScope::Register
  IL_0C8F: dup
  IL_0C90: callvirt 0x0A000137  // Avalonia.StyledElement::get_Classes
  IL_0C95: ldstr 0x70001D2B  // "rowTool"
  IL_0C9A: callvirt 0x0A000138  // Avalonia.Controls.Classes::Add
  IL_0C9F: dup
  IL_0CA0: ldstr 0x70001DB3  // "删除"
  IL_0CA5: callvirt 0x0A000125  // Avalonia.Controls.ContentControl::set_Content
  IL_0CAA: ldloc.s 21
  IL_0CAC: ldfld 0x0A000156  // Avalonia.Controls.Button::ClickEvent
  IL_0CB1: ldloc.0
  IL_0CB2: ldfld 0x0A0001B5  // ::RootObject
  IL_0CB7: ldftn 0x06000114  // RuinaModStudio.Views.DiceEditorWindow::Remove_Click
  IL_0CBD: newobj 0x0A000157  // ::.ctor
  IL_0CC2: ldc.i4.5
  IL_0CC3: ldc.i4.0
  IL_0CC4: callvirt 0x0A000158  // Avalonia.Interactivity.Interactive::AddHandler
  IL_0CC9: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_0CCE: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_0CD3: ldloc.0
  IL_0CD4: callvirt 0x0A0001BB  // ::PopParent
  IL_0CD9: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_0CDE: ldloc.0
  IL_0CDF: callvirt 0x0A0001BB  // ::PopParent
  IL_0CE4: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_0CE9: dup
  IL_0CEA: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_0CEF: newobj 0x0A00014C  // Avalonia.Controls.Border::.ctor
  IL_0CF4: dup
  IL_0CF5: stloc.s 31
  IL_0CF7: dup
  IL_0CF8: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_0CFD: callvirt 0x0A000130  // ::Add
  IL_0D02: pop
  IL_0D03: ldloc.s 31
  IL_0D05: dup
  IL_0D06: stloc.s 12
  IL_0D08: ldloc.0
  IL_0D09: ldloc.s 12
  IL_0D0B: callvirt 0x0A0001B7  // ::PushParent
  IL_0D10: ldloc.s 12
  IL_0D12: dup
  IL_0D13: ldc.i4.1
  IL_0D14: call 0x0A000146  // Avalonia.Controls.Grid::SetColumn
  IL_0D19: dup
  IL_0D1A: callvirt 0x0A000137  // Avalonia.StyledElement::get_Classes
  IL_0D1F: ldstr 0x7000069A  // "panel"
  IL_0D24: callvirt 0x0A000138  // Avalonia.Controls.Classes::Add
  IL_0D29: dup
  IL_0D2A: ldc.r8 0x1.0000000000000p+4
  IL_0D33: ldc.r8 0x1.0000000000000p+4
  IL_0D3C: ldc.r8 0x1.0000000000000p+4
  IL_0D45: ldc.r8 0x1.0000000000000p+4
  IL_0D4E: newobj 0x0A000090  // Avalonia.Thickness::.ctor
  IL_0D53: callvirt 0x0A00014E  // Avalonia.Controls.Decorator::set_Padding
  IL_0D58: dup
  IL_0D59: newobj 0x0A000124  // Avalonia.Controls.Grid::.ctor
  IL_0D5E: dup
  IL_0D5F: stloc.s 32
  IL_0D61: dup
  IL_0D62: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_0D67: callvirt 0x0A00014F  // Avalonia.Controls.Decorator::set_Child
  IL_0D6C: pop
  IL_0D6D: ldloc.s 32
  IL_0D6F: dup
  IL_0D70: stloc.s 5
  IL_0D72: ldloc.0
  IL_0D73: ldloc.s 5
  IL_0D75: callvirt 0x0A0001B7  // ::PushParent
  IL_0D7A: ldloc.s 5
  IL_0D7C: dup
  IL_0D7D: dup
  IL_0D7E: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_0D83: newobj 0x0A00012F  // Avalonia.Controls.StackPanel::.ctor
  IL_0D88: dup
  IL_0D89: stloc.s 33
  IL_0D8B: dup
  IL_0D8C: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_0D91: callvirt 0x0A000130  // ::Add
  IL_0D96: pop
  IL_0D97: ldloc.s 33
  IL_0D99: dup
  IL_0D9A: dup
  IL_0D9B: dup
  IL_0D9C: ldstr 0x70001A9D  // "EmptyState"
  IL_0DA1: callvirt 0x0A00013C  // Avalonia.StyledElement::set_Name
  IL_0DA6: stloc.s 10
  IL_0DA8: ldloc.0
  IL_0DA9: ldfld 0x0A0001BF  // ::AvaloniaNameScope
  IL_0DAE: ldstr 0x70001A9D  // "EmptyState"
  IL_0DB3: ldloc.s 10
  IL_0DB5: callvirt 0x0A00013E  // Avalonia.Controls.INameScope::Register
  IL_0DBA: dup
  IL_0DBB: ldc.i4.2
  IL_0DBC: callvirt 0x0A0001C0  // Avalonia.Layout.Layoutable::set_VerticalAlignment
  IL_0DC1: dup
  IL_0DC2: ldc.i4.2
  IL_0DC3: callvirt 0x0A000153  // Avalonia.Layout.Layoutable::set_HorizontalAlignment
  IL_0DC8: dup
  IL_0DC9: ldc.r8 0x1.0000000000000p+3
  IL_0DD2: callvirt 0x0A000131  // Avalonia.Controls.StackPanel::set_Spacing
  IL_0DD7: dup
  IL_0DD8: dup
  IL_0DD9: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_0DDE: newobj 0x0A000132  // Avalonia.Controls.TextBlock::.ctor
  IL_0DE3: dup
  IL_0DE4: stloc.s 34
  IL_0DE6: dup
  IL_0DE7: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_0DEC: callvirt 0x0A000130  // ::Add
  IL_0DF1: pop
  IL_0DF2: ldloc.s 34
  IL_0DF4: dup
  IL_0DF5: dup
  IL_0DF6: dup
  IL_0DF7: ldstr 0x70001AB3  // "EmptyMessage"
  IL_0DFC: callvirt 0x0A00013C  // Avalonia.StyledElement::set_Name
  IL_0E01: stloc.s 10
  IL_0E03: ldloc.0
  IL_0E04: ldfld 0x0A0001BF  // ::AvaloniaNameScope
  IL_0E09: ldstr 0x70001AB3  // "EmptyMessage"
  IL_0E0E: ldloc.s 10
  IL_0E10: callvirt 0x0A00013E  // Avalonia.Controls.INameScope::Register
  IL_0E15: dup
  IL_0E16: ldstr 0x700018DF  // "还没有骰子"
  IL_0E1B: callvirt 0x0A00010C  // Avalonia.Controls.TextBlock::set_Text
  IL_0E20: dup
  IL_0E21: ldc.r8 0x1.1000000000000p+4
  IL_0E2A: callvirt 0x0A000133  // Avalonia.Controls.TextBlock::set_FontSize
  IL_0E2F: dup
  IL_0E30: ldc.i4 600
  IL_0E35: callvirt 0x0A000134  // Avalonia.Controls.TextBlock::set_FontWeight
  IL_0E3A: ldc.i4.2
  IL_0E3B: callvirt 0x0A000153  // Avalonia.Layout.Layoutable::set_HorizontalAlignment
  IL_0E40: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_0E45: dup
  IL_0E46: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_0E4B: newobj 0x0A000132  // Avalonia.Controls.TextBlock::.ctor
  IL_0E50: dup
  IL_0E51: stloc.s 35
  IL_0E53: dup
  IL_0E54: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_0E59: callvirt 0x0A000130  // ::Add
  IL_0E5E: pop
  IL_0E5F: ldloc.s 35
  IL_0E61: dup
  IL_0E62: dup
  IL_0E63: ldstr 0x70001DB9  // "选择左侧预设，点击“新增”开始编排。"
  IL_0E68: callvirt 0x0A00010C  // Avalonia.Controls.TextBlock::set_Text
  IL_0E6D: dup
  IL_0E6E: callvirt 0x0A000137  // Avalonia.StyledElement::get_Classes
  IL_0E73: ldstr 0x70001D0D  // "label"
  IL_0E78: callvirt 0x0A000138  // Avalonia.Controls.Classes::Add
  IL_0E7D: ldc.i4.1
  IL_0E7E: callvirt 0x0A000136  // Avalonia.Controls.TextBlock::set_TextWrapping
  IL_0E83: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_0E88: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_0E8D: dup
  IL_0E8E: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_0E93: newobj 0x0A000139  // Avalonia.Controls.ScrollViewer::.ctor
  IL_0E98: dup
  IL_0E99: stloc.s 36
  IL_0E9B: dup
  IL_0E9C: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_0EA1: callvirt 0x0A000130  // ::Add
  IL_0EA6: pop
  IL_0EA7: ldloc.s 36
  IL_0EA9: dup
  IL_0EAA: stloc.s 37
  IL_0EAC: ldloc.0
  IL_0EAD: ldloc.s 37
  IL_0EAF: callvirt 0x0A0001B7  // ::PushParent
  IL_0EB4: ldloc.s 37
  IL_0EB6: dup
  IL_0EB7: dup
  IL_0EB8: ldstr 0x70001ACD  // "FieldsPane"
  IL_0EBD: callvirt 0x0A00013C  // Avalonia.StyledElement::set_Name
  IL_0EC2: stloc.s 10
  IL_0EC4: ldloc.0
  IL_0EC5: ldfld 0x0A0001BF  // ::AvaloniaNameScope
  IL_0ECA: ldstr 0x70001ACD  // "FieldsPane"
  IL_0ECF: ldloc.s 10
  IL_0ED1: callvirt 0x0A00013E  // Avalonia.Controls.INameScope::Register
  IL_0ED6: dup
  IL_0ED7: ldc.i4.1
  IL_0ED8: callvirt 0x0A0001CB  // Avalonia.Controls.ScrollViewer::set_VerticalScrollBarVisibility
  IL_0EDD: dup
  IL_0EDE: newobj 0x0A00012F  // Avalonia.Controls.StackPanel::.ctor
  IL_0EE3: dup
  IL_0EE4: stloc.s 38
  IL_0EE6: dup
  IL_0EE7: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_0EEC: callvirt 0x0A000125  // Avalonia.Controls.ContentControl::set_Content
  IL_0EF1: pop
  IL_0EF2: ldloc.s 38
  IL_0EF4: dup
  IL_0EF5: stloc.s 39
  IL_0EF7: ldloc.0
  IL_0EF8: ldloc.s 39
  IL_0EFA: callvirt 0x0A0001B7  // ::PushParent
  IL_0EFF: ldloc.s 39
  IL_0F01: dup
  IL_0F02: ldc.r8 0x1.8000000000000p+3
  IL_0F0B: callvirt 0x0A000131  // Avalonia.Controls.StackPanel::set_Spacing
  IL_0F10: dup
  IL_0F11: ldc.r8 0x0.0p+0
  IL_0F1A: ldc.r8 0x0.0p+0
  IL_0F23: ldc.r8 0x1.0000000000000p+3
  IL_0F2C: ldc.r8 0x0.0p+0
  IL_0F35: newobj 0x0A000090  // Avalonia.Thickness::.ctor
  IL_0F3A: callvirt 0x0A000126  // Avalonia.Layout.Layoutable::set_Margin
  IL_0F3F: dup
  IL_0F40: dup
  IL_0F41: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_0F46: newobj 0x0A000132  // Avalonia.Controls.TextBlock::.ctor
  IL_0F4B: dup
  IL_0F4C: stloc.s 40
  IL_0F4E: dup
  IL_0F4F: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_0F54: callvirt 0x0A000130  // ::Add
  IL_0F59: pop
  IL_0F5A: ldloc.s 40
  IL_0F5C: dup
  IL_0F5D: dup
  IL_0F5E: dup
  IL_0F5F: ldstr 0x70001AE3  // "SelectedTitle"
  IL_0F64: callvirt 0x0A00013C  // Avalonia.StyledElement::set_Name
  IL_0F69: stloc.s 10
  IL_0F6B: ldloc.0
  IL_0F6C: ldfld 0x0A0001BF  // ::AvaloniaNameScope
  IL_0F71: ldstr 0x70001AE3  // "SelectedTitle"
  IL_0F76: ldloc.s 10
  IL_0F78: callvirt 0x0A00013E  // Avalonia.Controls.INameScope::Register
  IL_0F7D: dup
  IL_0F7E: ldc.r8 0x1.1000000000000p+4
  IL_0F87: callvirt 0x0A000133  // Avalonia.Controls.TextBlock::set_FontSize
  IL_0F8C: dup
  IL_0F8D: ldc.i4 600
  IL_0F92: callvirt 0x0A000134  // Avalonia.Controls.TextBlock::set_FontWeight
  IL_0F97: call 0x0A0001CC  // Avalonia.Media.TextTrimming::get_CharacterEllipsis
  IL_0F9C: callvirt 0x0A0001CD  // Avalonia.Controls.TextBlock::set_TextTrimming
  IL_0FA1: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_0FA6: dup
  IL_0FA7: dup
  IL_0FA8: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_0FAD: newobj 0x0A000124  // Avalonia.Controls.Grid::.ctor
  IL_0FB2: dup
  IL_0FB3: stloc.s 41
  IL_0FB5: dup
  IL_0FB6: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_0FBB: callvirt 0x0A000130  // ::Add
  IL_0FC0: pop
  IL_0FC1: ldloc.s 41
  IL_0FC3: dup
  IL_0FC4: stloc.s 5
  IL_0FC6: ldloc.0
  IL_0FC7: ldloc.s 5
  IL_0FC9: callvirt 0x0A0001B7  // ::PushParent
  IL_0FCE: ldloc.s 5
  IL_0FD0: dup
  IL_0FD1: newobj 0x0A000140  // Avalonia.Controls.ColumnDefinitions::.ctor
  IL_0FD6: dup
  IL_0FD7: ldc.i4.3
  IL_0FD8: callvirt 0x0A000141  // ::set_Capacity
  IL_0FDD: dup
  IL_0FDE: ldc.r8 0x1.0000000000000p+0
  IL_0FE7: ldc.i4.2
  IL_0FE8: newobj 0x0A000129  // Avalonia.Controls.GridLength::.ctor
  IL_0FED: newobj 0x0A000142  // Avalonia.Controls.ColumnDefinition::.ctor
  IL_0FF2: callvirt 0x0A000143  // ::Add
  IL_0FF7: dup
  IL_0FF8: ldc.r8 0x1.0000000000000p+0
  IL_1001: ldc.i4.2
  IL_1002: newobj 0x0A000129  // Avalonia.Controls.GridLength::.ctor
  IL_1007: newobj 0x0A000142  // Avalonia.Controls.ColumnDefinition::.ctor
  IL_100C: callvirt 0x0A000143  // ::Add
  IL_1011: dup
  IL_1012: ldc.r8 0x1.0000000000000p+0
  IL_101B: ldc.i4.2
  IL_101C: newobj 0x0A000129  // Avalonia.Controls.GridLength::.ctor
  IL_1021: newobj 0x0A000142  // Avalonia.Controls.ColumnDefinition::.ctor
  IL_1026: callvirt 0x0A000143  // ::Add
  IL_102B: callvirt 0x0A000144  // Avalonia.Controls.Grid::set_ColumnDefinitions
  IL_1030: dup
  IL_1031: ldc.r8 0x1.4000000000000p+3
  IL_103A: callvirt 0x0A000145  // Avalonia.Controls.Grid::set_ColumnSpacing
  IL_103F: dup
  IL_1040: dup
  IL_1041: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_1046: newobj 0x0A00012F  // Avalonia.Controls.StackPanel::.ctor
  IL_104B: dup
  IL_104C: stloc.s 42
  IL_104E: dup
  IL_104F: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_1054: callvirt 0x0A000130  // ::Add
  IL_1059: pop
  IL_105A: ldloc.s 42
  IL_105C: dup
  IL_105D: dup
  IL_105E: ldc.r8 0x1.4000000000000p+2
  IL_1067: callvirt 0x0A000131  // Avalonia.Controls.StackPanel::set_Spacing
  IL_106C: dup
  IL_106D: dup
  IL_106E: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_1073: newobj 0x0A000132  // Avalonia.Controls.TextBlock::.ctor
  IL_1078: dup
  IL_1079: stloc.s 43
  IL_107B: dup
  IL_107C: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_1081: callvirt 0x0A000130  // ::Add
  IL_1086: pop
  IL_1087: ldloc.s 43
  IL_1089: dup
  IL_108A: dup
  IL_108B: ldstr 0x70001DDF  // "最小值 · Min"
  IL_1090: callvirt 0x0A00010C  // Avalonia.Controls.TextBlock::set_Text
  IL_1095: callvirt 0x0A000137  // Avalonia.StyledElement::get_Classes
  IL_109A: ldstr 0x70001D0D  // "label"
  IL_109F: callvirt 0x0A000138  // Avalonia.Controls.Classes::Add
  IL_10A4: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_10A9: dup
  IL_10AA: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_10AF: newobj 0x0A00013B  // Avalonia.Controls.TextBox::.ctor
  IL_10B4: dup
  IL_10B5: stloc.s 44
  IL_10B7: dup
  IL_10B8: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_10BD: callvirt 0x0A000130  // ::Add
  IL_10C2: pop
  IL_10C3: ldloc.s 44
  IL_10C5: dup
  IL_10C6: dup
  IL_10C7: ldstr 0x70001AFF  // "Minimum"
  IL_10CC: callvirt 0x0A00013C  // Avalonia.StyledElement::set_Name
  IL_10D1: stloc.s 10
  IL_10D3: ldloc.0
  IL_10D4: ldfld 0x0A0001BF  // ::AvaloniaNameScope
  IL_10D9: ldstr 0x70001AFF  // "Minimum"
  IL_10DE: ldloc.s 10
  IL_10E0: callvirt 0x0A00013E  // Avalonia.Controls.INameScope::Register
  IL_10E5: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_10EA: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_10EF: dup
  IL_10F0: dup
  IL_10F1: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_10F6: newobj 0x0A00012F  // Avalonia.Controls.StackPanel::.ctor
  IL_10FB: dup
  IL_10FC: stloc.s 45
  IL_10FE: dup
  IL_10FF: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_1104: callvirt 0x0A000130  // ::Add
  IL_1109: pop
  IL_110A: ldloc.s 45
  IL_110C: dup
  IL_110D: dup
  IL_110E: ldc.i4.1
  IL_110F: call 0x0A000146  // Avalonia.Controls.Grid::SetColumn
  IL_1114: dup
  IL_1115: ldc.r8 0x1.4000000000000p+2
  IL_111E: callvirt 0x0A000131  // Avalonia.Controls.StackPanel::set_Spacing
  IL_1123: dup
  IL_1124: dup
  IL_1125: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_112A: newobj 0x0A000132  // Avalonia.Controls.TextBlock::.ctor
  IL_112F: dup
  IL_1130: stloc.s 46
  IL_1132: dup
  IL_1133: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_1138: callvirt 0x0A000130  // ::Add
  IL_113D: pop
  IL_113E: ldloc.s 46
  IL_1140: dup
  IL_1141: dup
  IL_1142: ldstr 0x70001DF3  // "最大值 · Dice"
  IL_1147: callvirt 0x0A00010C  // Avalonia.Controls.TextBlock::set_Text
  IL_114C: callvirt 0x0A000137  // Avalonia.StyledElement::get_Classes
  IL_1151: ldstr 0x70001D0D  // "label"
  IL_1156: callvirt 0x0A000138  // Avalonia.Controls.Classes::Add
  IL_115B: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_1160: dup
  IL_1161: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_1166: newobj 0x0A00013B  // Avalonia.Controls.TextBox::.ctor
  IL_116B: dup
  IL_116C: stloc.s 47
  IL_116E: dup
  IL_116F: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_1174: callvirt 0x0A000130  // ::Add
  IL_1179: pop
  IL_117A: ldloc.s 47
  IL_117C: dup
  IL_117D: dup
  IL_117E: ldstr 0x70001B0F  // "Maximum"
  IL_1183: callvirt 0x0A00013C  // Avalonia.StyledElement::set_Name
  IL_1188: stloc.s 10
  IL_118A: ldloc.0
  IL_118B: ldfld 0x0A0001BF  // ::AvaloniaNameScope
  IL_1190: ldstr 0x70001B0F  // "Maximum"
  IL_1195: ldloc.s 10
  IL_1197: callvirt 0x0A00013E  // Avalonia.Controls.INameScope::Register
  IL_119C: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_11A1: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_11A6: dup
  IL_11A7: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_11AC: newobj 0x0A00014C  // Avalonia.Controls.Border::.ctor
  IL_11B1: dup
  IL_11B2: stloc.s 48
  IL_11B4: dup
  IL_11B5: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_11BA: callvirt 0x0A000130  // ::Add
  IL_11BF: pop
  IL_11C0: ldloc.s 48
  IL_11C2: dup
  IL_11C3: stloc.s 12
  IL_11C5: ldloc.0
  IL_11C6: ldloc.s 12
  IL_11C8: callvirt 0x0A0001B7  // ::PushParent
  IL_11CD: ldloc.s 12
  IL_11CF: dup
  IL_11D0: ldc.i4.2
  IL_11D1: call 0x0A000146  // Avalonia.Controls.Grid::SetColumn
  IL_11D6: dup
  IL_11D7: ldsfld 0x0A0000A2  // Avalonia.Controls.Border::BackgroundProperty
  IL_11DC: ldstr 0x7000048E  // "PanelSecondaryBrush"
  IL_11E1: newobj 0x0A000089  // Avalonia.Markup.Xaml.MarkupExtensions.DynamicResourceExtension::.ctor
  IL_11E6: dup
  IL_11E7: pop
  IL_11E8: ldloc.0
  IL_11E9: ldloc.0
  IL_11EA: ldsfld 0x0A0000A2  // Avalonia.Controls.Border::BackgroundProperty
  IL_11EF: stfld 0x0A0001B9  // ::ProvideTargetProperty
  IL_11F4: callvirt 0x0A00008B  // Avalonia.Markup.Xaml.MarkupExtensions.DynamicResourceExtension::ProvideValue
  IL_11F9: ldloc.0
  IL_11FA: ldnull
  IL_11FB: stfld 0x0A0001B9  // ::ProvideTargetProperty
  IL_1200: callvirt 0x0A000122  // Avalonia.AvaloniaObject::Bind
  IL_1205: pop
  IL_1206: dup
  IL_1207: ldc.r8 0x1.0000000000000p+3
  IL_1210: ldc.r8 0x1.0000000000000p+3
  IL_1219: ldc.r8 0x1.0000000000000p+3
  IL_1222: ldc.r8 0x1.0000000000000p+3
  IL_122B: newobj 0x0A000095  // Avalonia.CornerRadius::.ctor
  IL_1230: callvirt 0x0A00014D  // Avalonia.Controls.Border::set_CornerRadius
  IL_1235: dup
  IL_1236: ldc.r8 0x1.4000000000000p+3
  IL_123F: ldc.r8 0x1.8000000000000p+2
  IL_1248: ldc.r8 0x1.4000000000000p+3
  IL_1251: ldc.r8 0x1.8000000000000p+2
  IL_125A: newobj 0x0A000090  // Avalonia.Thickness::.ctor
  IL_125F: callvirt 0x0A00014E  // Avalonia.Controls.Decorator::set_Padding
  IL_1264: dup
  IL_1265: newobj 0x0A00012F  // Avalonia.Controls.StackPanel::.ctor
  IL_126A: dup
  IL_126B: stloc.s 49
  IL_126D: dup
  IL_126E: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_1273: callvirt 0x0A00014F  // Avalonia.Controls.Decorator::set_Child
  IL_1278: pop
  IL_1279: ldloc.s 49
  IL_127B: dup
  IL_127C: dup
  IL_127D: ldc.i4.2
  IL_127E: callvirt 0x0A0001C0  // Avalonia.Layout.Layoutable::set_VerticalAlignment
  IL_1283: dup
  IL_1284: ldc.r8 0x1.0000000000000p+1
  IL_128D: callvirt 0x0A000131  // Avalonia.Controls.StackPanel::set_Spacing
  IL_1292: dup
  IL_1293: dup
  IL_1294: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_1299: newobj 0x0A000132  // Avalonia.Controls.TextBlock::.ctor
  IL_129E: dup
  IL_129F: stloc.s 50
  IL_12A1: dup
  IL_12A2: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_12A7: callvirt 0x0A000130  // ::Add
  IL_12AC: pop
  IL_12AD: ldloc.s 50
  IL_12AF: dup
  IL_12B0: dup
  IL_12B1: ldstr 0x70001E09  // "点数均值"
  IL_12B6: callvirt 0x0A00010C  // Avalonia.Controls.TextBlock::set_Text
  IL_12BB: callvirt 0x0A000137  // Avalonia.StyledElement::get_Classes
  IL_12C0: ldstr 0x70001D0D  // "label"
  IL_12C5: callvirt 0x0A000138  // Avalonia.Controls.Classes::Add
  IL_12CA: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_12CF: dup
  IL_12D0: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_12D5: newobj 0x0A000132  // Avalonia.Controls.TextBlock::.ctor
  IL_12DA: dup
  IL_12DB: stloc.s 51
  IL_12DD: dup
  IL_12DE: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_12E3: callvirt 0x0A000130  // ::Add
  IL_12E8: pop
  IL_12E9: ldloc.s 51
  IL_12EB: dup
  IL_12EC: dup
  IL_12ED: dup
  IL_12EE: ldstr 0x70001B1F  // "Mean"
  IL_12F3: callvirt 0x0A00013C  // Avalonia.StyledElement::set_Name
  IL_12F8: stloc.s 10
  IL_12FA: ldloc.0
  IL_12FB: ldfld 0x0A0001BF  // ::AvaloniaNameScope
  IL_1300: ldstr 0x70001B1F  // "Mean"
  IL_1305: ldloc.s 10
  IL_1307: callvirt 0x0A00013E  // Avalonia.Controls.INameScope::Register
  IL_130C: dup
  IL_130D: ldc.r8 0x1.2000000000000p+4
  IL_1316: callvirt 0x0A000133  // Avalonia.Controls.TextBlock::set_FontSize
  IL_131B: ldc.i4 600
  IL_1320: callvirt 0x0A000134  // Avalonia.Controls.TextBlock::set_FontWeight
  IL_1325: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_132A: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_132F: ldloc.0
  IL_1330: callvirt 0x0A0001BB  // ::PopParent
  IL_1335: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_133A: ldloc.0
  IL_133B: callvirt 0x0A0001BB  // ::PopParent
  IL_1340: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_1345: dup
  IL_1346: dup
  IL_1347: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_134C: newobj 0x0A000124  // Avalonia.Controls.Grid::.ctor
  IL_1351: dup
  IL_1352: stloc.s 52
  IL_1354: dup
  IL_1355: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_135A: callvirt 0x0A000130  // ::Add
  IL_135F: pop
  IL_1360: ldloc.s 52
  IL_1362: dup
  IL_1363: dup
  IL_1364: newobj 0x0A000140  // Avalonia.Controls.ColumnDefinitions::.ctor
  IL_1369: dup
  IL_136A: ldc.i4.3
  IL_136B: callvirt 0x0A000141  // ::set_Capacity
  IL_1370: dup
  IL_1371: ldc.r8 0x1.0000000000000p+0
  IL_137A: ldc.i4.2
  IL_137B: newobj 0x0A000129  // Avalonia.Controls.GridLength::.ctor
  IL_1380: newobj 0x0A000142  // Avalonia.Controls.ColumnDefinition::.ctor
  IL_1385: callvirt 0x0A000143  // ::Add
  IL_138A: dup
  IL_138B: ldc.r8 0x1.0000000000000p+0
  IL_1394: ldc.i4.2
  IL_1395: newobj 0x0A000129  // Avalonia.Controls.GridLength::.ctor
  IL_139A: newobj 0x0A000142  // Avalonia.Controls.ColumnDefinition::.ctor
  IL_139F: callvirt 0x0A000143  // ::Add
  IL_13A4: dup
  IL_13A5: ldc.r8 0x1.0000000000000p+0
  IL_13AE: ldc.i4.2
  IL_13AF: newobj 0x0A000129  // Avalonia.Controls.GridLength::.ctor
  IL_13B4: newobj 0x0A000142  // Avalonia.Controls.ColumnDefinition::.ctor
  IL_13B9: callvirt 0x0A000143  // ::Add
  IL_13BE: callvirt 0x0A000144  // Avalonia.Controls.Grid::set_ColumnDefinitions
  IL_13C3: dup
  IL_13C4: ldc.r8 0x1.4000000000000p+3
  IL_13CD: callvirt 0x0A000145  // Avalonia.Controls.Grid::set_ColumnSpacing
  IL_13D2: dup
  IL_13D3: dup
  IL_13D4: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_13D9: newobj 0x0A00012F  // Avalonia.Controls.StackPanel::.ctor
  IL_13DE: dup
  IL_13DF: stloc.s 53
  IL_13E1: dup
  IL_13E2: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_13E7: callvirt 0x0A000130  // ::Add
  IL_13EC: pop
  IL_13ED: ldloc.s 53
  IL_13EF: dup
  IL_13F0: dup
  IL_13F1: ldc.r8 0x1.4000000000000p+2
  IL_13FA: callvirt 0x0A000131  // Avalonia.Controls.StackPanel::set_Spacing
  IL_13FF: dup
  IL_1400: dup
  IL_1401: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_1406: newobj 0x0A000132  // Avalonia.Controls.TextBlock::.ctor
  IL_140B: dup
  IL_140C: stloc.s 54
  IL_140E: dup
  IL_140F: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_1414: callvirt 0x0A000130  // ::Add
  IL_1419: pop
  IL_141A: ldloc.s 54
  IL_141C: dup
  IL_141D: dup
  IL_141E: ldstr 0x70001E13  // "类型 · Type"
  IL_1423: callvirt 0x0A00010C  // Avalonia.Controls.TextBlock::set_Text
  IL_1428: callvirt 0x0A000137  // Avalonia.StyledElement::get_Classes
  IL_142D: ldstr 0x70001D0D  // "label"
  IL_1432: callvirt 0x0A000138  // Avalonia.Controls.Classes::Add
  IL_1437: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_143C: dup
  IL_143D: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_1442: newobj 0x0A00013B  // Avalonia.Controls.TextBox::.ctor
  IL_1447: dup
  IL_1448: stloc.s 55
  IL_144A: dup
  IL_144B: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_1450: callvirt 0x0A000130  // ::Add
  IL_1455: pop
  IL_1456: ldloc.s 55
  IL_1458: dup
  IL_1459: dup
  IL_145A: dup
  IL_145B: ldstr 0x70001B29  // "Kind"
  IL_1460: callvirt 0x0A00013C  // Avalonia.StyledElement::set_Name
  IL_1465: stloc.s 10
  IL_1467: ldloc.0
  IL_1468: ldfld 0x0A0001BF  // ::AvaloniaNameScope
  IL_146D: ldstr 0x70001B29  // "Kind"
  IL_1472: ldloc.s 10
  IL_1474: callvirt 0x0A00013E  // Avalonia.Controls.INameScope::Register
  IL_1479: callvirt 0x0A000137  // Avalonia.StyledElement::get_Classes
  IL_147E: ldstr 0x70001D19  // "diceText"
  IL_1483: callvirt 0x0A000138  // Avalonia.Controls.Classes::Add
  IL_1488: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_148D: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_1492: dup
  IL_1493: dup
  IL_1494: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_1499: newobj 0x0A00012F  // Avalonia.Controls.StackPanel::.ctor
  IL_149E: dup
  IL_149F: stloc.s 56
  IL_14A1: dup
  IL_14A2: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_14A7: callvirt 0x0A000130  // ::Add
  IL_14AC: pop
  IL_14AD: ldloc.s 56
  IL_14AF: dup
  IL_14B0: dup
  IL_14B1: ldc.i4.1
  IL_14B2: call 0x0A000146  // Avalonia.Controls.Grid::SetColumn
  IL_14B7: dup
  IL_14B8: ldc.r8 0x1.4000000000000p+2
  IL_14C1: callvirt 0x0A000131  // Avalonia.Controls.StackPanel::set_Spacing
  IL_14C6: dup
  IL_14C7: dup
  IL_14C8: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_14CD: newobj 0x0A000132  // Avalonia.Controls.TextBlock::.ctor
  IL_14D2: dup
  IL_14D3: stloc.s 57
  IL_14D5: dup
  IL_14D6: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_14DB: callvirt 0x0A000130  // ::Add
  IL_14E0: pop
  IL_14E1: ldloc.s 57
  IL_14E3: dup
  IL_14E4: dup
  IL_14E5: ldstr 0x70001E27  // "细节 · Detail"
  IL_14EA: callvirt 0x0A00010C  // Avalonia.Controls.TextBlock::set_Text
  IL_14EF: callvirt 0x0A000137  // Avalonia.StyledElement::get_Classes
  IL_14F4: ldstr 0x70001D0D  // "label"
  IL_14F9: callvirt 0x0A000138  // Avalonia.Controls.Classes::Add
  IL_14FE: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_1503: dup
  IL_1504: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_1509: newobj 0x0A00013B  // Avalonia.Controls.TextBox::.ctor
  IL_150E: dup
  IL_150F: stloc.s 58
  IL_1511: dup
  IL_1512: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_1517: callvirt 0x0A000130  // ::Add
  IL_151C: pop
  IL_151D: ldloc.s 58
  IL_151F: dup
  IL_1520: dup
  IL_1521: dup
  IL_1522: ldstr 0x70001B33  // "Detail"
  IL_1527: callvirt 0x0A00013C  // Avalonia.StyledElement::set_Name
  IL_152C: stloc.s 10
  IL_152E: ldloc.0
  IL_152F: ldfld 0x0A0001BF  // ::AvaloniaNameScope
  IL_1534: ldstr 0x70001B33  // "Detail"
  IL_1539: ldloc.s 10
  IL_153B: callvirt 0x0A00013E  // Avalonia.Controls.INameScope::Register
  IL_1540: callvirt 0x0A000137  // Avalonia.StyledElement::get_Classes
  IL_1545: ldstr 0x70001D19  // "diceText"
  IL_154A: callvirt 0x0A000138  // Avalonia.Controls.Classes::Add
  IL_154F: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_1554: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_1559: dup
  IL_155A: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_155F: newobj 0x0A00012F  // Avalonia.Controls.StackPanel::.ctor
  IL_1564: dup
  IL_1565: stloc.s 59
  IL_1567: dup
  IL_1568: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_156D: callvirt 0x0A000130  // ::Add
  IL_1572: pop
  IL_1573: ldloc.s 59
  IL_1575: dup
  IL_1576: dup
  IL_1577: ldc.i4.2
  IL_1578: call 0x0A000146  // Avalonia.Controls.Grid::SetColumn
  IL_157D: dup
  IL_157E: ldc.r8 0x1.4000000000000p+2
  IL_1587: callvirt 0x0A000131  // Avalonia.Controls.StackPanel::set_Spacing
  IL_158C: dup
  IL_158D: dup
  IL_158E: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_1593: newobj 0x0A000132  // Avalonia.Controls.TextBlock::.ctor
  IL_1598: dup
  IL_1599: stloc.s 60
  IL_159B: dup
  IL_159C: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_15A1: callvirt 0x0A000130  // ::Add
  IL_15A6: pop
  IL_15A7: ldloc.s 60
  IL_15A9: dup
  IL_15AA: dup
  IL_15AB: ldstr 0x70001E3F  // "动作 · Motion"
  IL_15B0: callvirt 0x0A00010C  // Avalonia.Controls.TextBlock::set_Text
  IL_15B5: callvirt 0x0A000137  // Avalonia.StyledElement::get_Classes
  IL_15BA: ldstr 0x70001D0D  // "label"
  IL_15BF: callvirt 0x0A000138  // Avalonia.Controls.Classes::Add
  IL_15C4: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_15C9: dup
  IL_15CA: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_15CF: newobj 0x0A00013B  // Avalonia.Controls.TextBox::.ctor
  IL_15D4: dup
  IL_15D5: stloc.s 61
  IL_15D7: dup
  IL_15D8: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_15DD: callvirt 0x0A000130  // ::Add
  IL_15E2: pop
  IL_15E3: ldloc.s 61
  IL_15E5: dup
  IL_15E6: dup
  IL_15E7: dup
  IL_15E8: ldstr 0x70001B41  // "Motion"
  IL_15ED: callvirt 0x0A00013C  // Avalonia.StyledElement::set_Name
  IL_15F2: stloc.s 10
  IL_15F4: ldloc.0
  IL_15F5: ldfld 0x0A0001BF  // ::AvaloniaNameScope
  IL_15FA: ldstr 0x70001B41  // "Motion"
  IL_15FF: ldloc.s 10
  IL_1601: callvirt 0x0A00013E  // Avalonia.Controls.INameScope::Register
  IL_1606: callvirt 0x0A000137  // Avalonia.StyledElement::get_Classes
  IL_160B: ldstr 0x70001D19  // "diceText"
  IL_1610: callvirt 0x0A000138  // Avalonia.Controls.Classes::Add
  IL_1615: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_161A: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_161F: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_1624: dup
  IL_1625: dup
  IL_1626: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_162B: newobj 0x0A000124  // Avalonia.Controls.Grid::.ctor
  IL_1630: dup
  IL_1631: stloc.s 62
  IL_1633: dup
  IL_1634: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_1639: callvirt 0x0A000130  // ::Add
  IL_163E: pop
  IL_163F: ldloc.s 62
  IL_1641: dup
  IL_1642: dup
  IL_1643: newobj 0x0A000140  // Avalonia.Controls.ColumnDefinitions::.ctor
  IL_1648: dup
  IL_1649: ldc.i4.2
  IL_164A: callvirt 0x0A000141  // ::set_Capacity
  IL_164F: dup
  IL_1650: ldc.r8 0x1.0000000000000p+0
  IL_1659: ldc.i4.2
  IL_165A: newobj 0x0A000129  // Avalonia.Controls.GridLength::.ctor
  IL_165F: newobj 0x0A000142  // Avalonia.Controls.ColumnDefinition::.ctor
  IL_1664: callvirt 0x0A000143  // ::Add
  IL_1669: dup
  IL_166A: ldc.r8 0x1.0000000000000p+0
  IL_1673: ldc.i4.2
  IL_1674: newobj 0x0A000129  // Avalonia.Controls.GridLength::.ctor
  IL_1679: newobj 0x0A000142  // Avalonia.Controls.ColumnDefinition::.ctor
  IL_167E: callvirt 0x0A000143  // ::Add
  IL_1683: callvirt 0x0A000144  // Avalonia.Controls.Grid::set_ColumnDefinitions
  IL_1688: dup
  IL_1689: ldc.r8 0x1.4000000000000p+3
  IL_1692: callvirt 0x0A000145  // Avalonia.Controls.Grid::set_ColumnSpacing
  IL_1697: dup
  IL_1698: dup
  IL_1699: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_169E: newobj 0x0A00012F  // Avalonia.Controls.StackPanel::.ctor
  IL_16A3: dup
  IL_16A4: stloc.s 63
  IL_16A6: dup
  IL_16A7: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_16AC: callvirt 0x0A000130  // ::Add
  IL_16B1: pop
  IL_16B2: ldloc.s 63
  IL_16B4: dup
  IL_16B5: dup
  IL_16B6: ldc.r8 0x1.4000000000000p+2
  IL_16BF: callvirt 0x0A000131  // Avalonia.Controls.StackPanel::set_Spacing
  IL_16C4: dup
  IL_16C5: dup
  IL_16C6: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_16CB: newobj 0x0A000132  // Avalonia.Controls.TextBlock::.ctor
  IL_16D0: dup
  IL_16D1: stloc.s 64
  IL_16D3: dup
  IL_16D4: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_16D9: callvirt 0x0A000130  // ::Add
  IL_16DE: pop
  IL_16DF: ldloc.s 64
  IL_16E1: dup
  IL_16E2: dup
  IL_16E3: ldstr 0x70001E57  // "特效 · EffectRes"
  IL_16E8: callvirt 0x0A00010C  // Avalonia.Controls.TextBlock::set_Text
  IL_16ED: callvirt 0x0A000137  // Avalonia.StyledElement::get_Classes
  IL_16F2: ldstr 0x70001D0D  // "label"
  IL_16F7: callvirt 0x0A000138  // Avalonia.Controls.Classes::Add
  IL_16FC: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_1701: dup
  IL_1702: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_1707: newobj 0x0A00013B  // Avalonia.Controls.TextBox::.ctor
  IL_170C: dup
  IL_170D: stloc.s 65
  IL_170F: dup
  IL_1710: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_1715: callvirt 0x0A000130  // ::Add
  IL_171A: pop
  IL_171B: ldloc.s 65
  IL_171D: dup
  IL_171E: dup
  IL_171F: dup
  IL_1720: ldstr 0x70001B4F  // "EffectRes"
  IL_1725: callvirt 0x0A00013C  // Avalonia.StyledElement::set_Name
  IL_172A: stloc.s 10
  IL_172C: ldloc.0
  IL_172D: ldfld 0x0A0001BF  // ::AvaloniaNameScope
  IL_1732: ldstr 0x70001B4F  // "EffectRes"
  IL_1737: ldloc.s 10
  IL_1739: callvirt 0x0A00013E  // Avalonia.Controls.INameScope::Register
  IL_173E: callvirt 0x0A000137  // Avalonia.StyledElement::get_Classes
  IL_1743: ldstr 0x70001D19  // "diceText"
  IL_1748: callvirt 0x0A000138  // Avalonia.Controls.Classes::Add
  IL_174D: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_1752: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_1757: dup
  IL_1758: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_175D: newobj 0x0A00012F  // Avalonia.Controls.StackPanel::.ctor
  IL_1762: dup
  IL_1763: stloc.s 66
  IL_1765: dup
  IL_1766: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_176B: callvirt 0x0A000130  // ::Add
  IL_1770: pop
  IL_1771: ldloc.s 66
  IL_1773: dup
  IL_1774: dup
  IL_1775: dup
  IL_1776: ldstr 0x70001B63  // "ScriptPanel"
  IL_177B: callvirt 0x0A00013C  // Avalonia.StyledElement::set_Name
  IL_1780: stloc.s 10
  IL_1782: ldloc.0
  IL_1783: ldfld 0x0A0001BF  // ::AvaloniaNameScope
  IL_1788: ldstr 0x70001B63  // "ScriptPanel"
  IL_178D: ldloc.s 10
  IL_178F: callvirt 0x0A00013E  // Avalonia.Controls.INameScope::Register
  IL_1794: dup
  IL_1795: ldc.i4.1
  IL_1796: call 0x0A000146  // Avalonia.Controls.Grid::SetColumn
  IL_179B: dup
  IL_179C: ldc.r8 0x1.4000000000000p+2
  IL_17A5: callvirt 0x0A000131  // Avalonia.Controls.StackPanel::set_Spacing
  IL_17AA: dup
  IL_17AB: dup
  IL_17AC: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_17B1: newobj 0x0A000132  // Avalonia.Controls.TextBlock::.ctor
  IL_17B6: dup
  IL_17B7: stloc.s 67
  IL_17B9: dup
  IL_17BA: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_17BF: callvirt 0x0A000130  // ::Add
  IL_17C4: pop
  IL_17C5: ldloc.s 67
  IL_17C7: dup
  IL_17C8: dup
  IL_17C9: ldstr 0x70001E75  // "骰子脚本 · Script"
  IL_17CE: callvirt 0x0A00010C  // Avalonia.Controls.TextBlock::set_Text
  IL_17D3: callvirt 0x0A000137  // Avalonia.StyledElement::get_Classes
  IL_17D8: ldstr 0x70001D0D  // "label"
  IL_17DD: callvirt 0x0A000138  // Avalonia.Controls.Classes::Add
  IL_17E2: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_17E7: dup
  IL_17E8: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_17ED: newobj 0x0A00013B  // Avalonia.Controls.TextBox::.ctor
  IL_17F2: dup
  IL_17F3: stloc.s 68
  IL_17F5: dup
  IL_17F6: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_17FB: callvirt 0x0A000130  // ::Add
  IL_1800: pop
  IL_1801: ldloc.s 68
  IL_1803: dup
  IL_1804: dup
  IL_1805: dup
  IL_1806: ldstr 0x70001B7B  // "Script"
  IL_180B: callvirt 0x0A00013C  // Avalonia.StyledElement::set_Name
  IL_1810: stloc.s 10
  IL_1812: ldloc.0
  IL_1813: ldfld 0x0A0001BF  // ::AvaloniaNameScope
  IL_1818: ldstr 0x70001B7B  // "Script"
  IL_181D: ldloc.s 10
  IL_181F: callvirt 0x0A00013E  // Avalonia.Controls.INameScope::Register
  IL_1824: callvirt 0x0A000137  // Avalonia.StyledElement::get_Classes
  IL_1829: ldstr 0x70001D19  // "diceText"
  IL_182E: callvirt 0x0A000138  // Avalonia.Controls.Classes::Add
  IL_1833: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_1838: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_183D: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_1842: dup
  IL_1843: dup
  IL_1844: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_1849: newobj 0x0A00012F  // Avalonia.Controls.StackPanel::.ctor
  IL_184E: dup
  IL_184F: stloc.s 69
  IL_1851: dup
  IL_1852: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_1857: callvirt 0x0A000130  // ::Add
  IL_185C: pop
  IL_185D: ldloc.s 69
  IL_185F: dup
  IL_1860: dup
  IL_1861: dup
  IL_1862: ldstr 0x70001B89  // "ActionScriptPanel"
  IL_1867: callvirt 0x0A00013C  // Avalonia.StyledElement::set_Name
  IL_186C: stloc.s 10
  IL_186E: ldloc.0
  IL_186F: ldfld 0x0A0001BF  // ::AvaloniaNameScope
  IL_1874: ldstr 0x70001B89  // "ActionScriptPanel"
  IL_1879: ldloc.s 10
  IL_187B: callvirt 0x0A00013E  // Avalonia.Controls.INameScope::Register
  IL_1880: dup
  IL_1881: ldc.r8 0x1.4000000000000p+2
  IL_188A: callvirt 0x0A000131  // Avalonia.Controls.StackPanel::set_Spacing
  IL_188F: dup
  IL_1890: dup
  IL_1891: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_1896: newobj 0x0A000132  // Avalonia.Controls.TextBlock::.ctor
  IL_189B: dup
  IL_189C: stloc.s 70
  IL_189E: dup
  IL_189F: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_18A4: callvirt 0x0A000130  // ::Add
  IL_18A9: pop
  IL_18AA: ldloc.s 70
  IL_18AC: dup
  IL_18AD: dup
  IL_18AE: ldstr 0x70001E91  // "动作脚本 · ActionScript"
  IL_18B3: callvirt 0x0A00010C  // Avalonia.Controls.TextBlock::set_Text
  IL_18B8: callvirt 0x0A000137  // Avalonia.StyledElement::get_Classes
  IL_18BD: ldstr 0x70001D0D  // "label"
  IL_18C2: callvirt 0x0A000138  // Avalonia.Controls.Classes::Add
  IL_18C7: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_18CC: dup
  IL_18CD: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_18D2: newobj 0x0A00013B  // Avalonia.Controls.TextBox::.ctor
  IL_18D7: dup
  IL_18D8: stloc.s 71
  IL_18DA: dup
  IL_18DB: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_18E0: callvirt 0x0A000130  // ::Add
  IL_18E5: pop
  IL_18E6: ldloc.s 71
  IL_18E8: dup
  IL_18E9: dup
  IL_18EA: dup
  IL_18EB: ldstr 0x70001BAD  // "ActionScript"
  IL_18F0: callvirt 0x0A00013C  // Avalonia.StyledElement::set_Name
  IL_18F5: stloc.s 10
  IL_18F7: ldloc.0
  IL_18F8: ldfld 0x0A0001BF  // ::AvaloniaNameScope
  IL_18FD: ldstr 0x70001BAD  // "ActionScript"
  IL_1902: ldloc.s 10
  IL_1904: callvirt 0x0A00013E  // Avalonia.Controls.INameScope::Register
  IL_1909: callvirt 0x0A000137  // Avalonia.StyledElement::get_Classes
  IL_190E: ldstr 0x70001D19  // "diceText"
  IL_1913: callvirt 0x0A000138  // Avalonia.Controls.Classes::Add
  IL_1918: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_191D: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_1922: dup
  IL_1923: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_1928: newobj 0x0A00012F  // Avalonia.Controls.StackPanel::.ctor
  IL_192D: dup
  IL_192E: stloc.s 72
  IL_1930: dup
  IL_1931: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_1936: callvirt 0x0A000130  // ::Add
  IL_193B: pop
  IL_193C: ldloc.s 72
  IL_193E: dup
  IL_193F: dup
  IL_1940: ldc.r8 0x1.4000000000000p+2
  IL_1949: callvirt 0x0A000131  // Avalonia.Controls.StackPanel::set_Spacing
  IL_194E: dup
  IL_194F: dup
  IL_1950: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_1955: newobj 0x0A000154  // Avalonia.Controls.Button::.ctor
  IL_195A: dup
  IL_195B: stloc.s 73
  IL_195D: dup
  IL_195E: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_1963: callvirt 0x0A000130  // ::Add
  IL_1968: pop
  IL_1969: ldloc.s 73
  IL_196B: dup
  IL_196C: dup
  IL_196D: dup
  IL_196E: ldstr 0x70001BC7  // "SelectDicePreset"
  IL_1973: callvirt 0x0A00013C  // Avalonia.StyledElement::set_Name
  IL_1978: stloc.s 10
  IL_197A: ldloc.0
  IL_197B: ldfld 0x0A0001BF  // ::AvaloniaNameScope
  IL_1980: ldstr 0x70001BC7  // "SelectDicePreset"
  IL_1985: ldloc.s 10
  IL_1987: callvirt 0x0A00013E  // Avalonia.Controls.INameScope::Register
  IL_198C: dup
  IL_198D: ldstr 0x70001EB9  // "选择骰子效果预设"
  IL_1992: callvirt 0x0A000125  // Avalonia.Controls.ContentControl::set_Content
  IL_1997: ldloc.s 21
  IL_1999: ldfld 0x0A000156  // Avalonia.Controls.Button::ClickEvent
  IL_199E: ldloc.0
  IL_199F: ldfld 0x0A0001B5  // ::RootObject
  IL_19A4: ldftn 0x06000108  // RuinaModStudio.Views.DiceEditorWindow::ChoosePreset_Click
  IL_19AA: newobj 0x0A000157  // ::.ctor
  IL_19AF: ldc.i4.5
  IL_19B0: ldc.i4.0
  IL_19B1: callvirt 0x0A000158  // Avalonia.Interactivity.Interactive::AddHandler
  IL_19B6: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_19BB: dup
  IL_19BC: dup
  IL_19BD: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_19C2: newobj 0x0A000154  // Avalonia.Controls.Button::.ctor
  IL_19C7: dup
  IL_19C8: stloc.s 74
  IL_19CA: dup
  IL_19CB: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_19D0: callvirt 0x0A000130  // ::Add
  IL_19D5: pop
  IL_19D6: ldloc.s 74
  IL_19D8: dup
  IL_19D9: dup
  IL_19DA: dup
  IL_19DB: ldstr 0x70001BE9  // "ClearDicePreset"
  IL_19E0: callvirt 0x0A00013C  // Avalonia.StyledElement::set_Name
  IL_19E5: stloc.s 10
  IL_19E7: ldloc.0
  IL_19E8: ldfld 0x0A0001BF  // ::AvaloniaNameScope
  IL_19ED: ldstr 0x70001BE9  // "ClearDicePreset"
  IL_19F2: ldloc.s 10
  IL_19F4: callvirt 0x0A00013E  // Avalonia.Controls.INameScope::Register
  IL_19F9: dup
  IL_19FA: ldstr 0x70001ECB  // "清除骰子效果"
  IL_19FF: callvirt 0x0A000125  // Avalonia.Controls.ContentControl::set_Content
  IL_1A04: ldloc.s 21
  IL_1A06: ldfld 0x0A000156  // Avalonia.Controls.Button::ClickEvent
  IL_1A0B: ldloc.0
  IL_1A0C: ldfld 0x0A0001B5  // ::RootObject
  IL_1A11: ldftn 0x06000109  // RuinaModStudio.Views.DiceEditorWindow::ClearPreset_Click
  IL_1A17: newobj 0x0A000157  // ::.ctor
  IL_1A1C: ldc.i4.5
  IL_1A1D: ldc.i4.0
  IL_1A1E: callvirt 0x0A000158  // Avalonia.Interactivity.Interactive::AddHandler
  IL_1A23: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_1A28: dup
  IL_1A29: dup
  IL_1A2A: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_1A2F: newobj 0x0A000132  // Avalonia.Controls.TextBlock::.ctor
  IL_1A34: dup
  IL_1A35: stloc.s 75
  IL_1A37: dup
  IL_1A38: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_1A3D: callvirt 0x0A000130  // ::Add
  IL_1A42: pop
  IL_1A43: ldloc.s 75
  IL_1A45: dup
  IL_1A46: dup
  IL_1A47: ldstr 0x70001ED9  // "描述 · Desc"
  IL_1A4C: callvirt 0x0A00010C  // Avalonia.Controls.TextBlock::set_Text
  IL_1A51: callvirt 0x0A000137  // Avalonia.StyledElement::get_Classes
  IL_1A56: ldstr 0x70001D0D  // "label"
  IL_1A5B: callvirt 0x0A000138  // Avalonia.Controls.Classes::Add
  IL_1A60: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_1A65: dup
  IL_1A66: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_1A6B: newobj 0x0A00013B  // Avalonia.Controls.TextBox::.ctor
  IL_1A70: dup
  IL_1A71: stloc.s 76
  IL_1A73: dup
  IL_1A74: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_1A79: callvirt 0x0A000130  // ::Add
  IL_1A7E: pop
  IL_1A7F: ldloc.s 76
  IL_1A81: dup
  IL_1A82: dup
  IL_1A83: dup
  IL_1A84: ldstr 0x70001C09  // "Description"
  IL_1A89: callvirt 0x0A00013C  // Avalonia.StyledElement::set_Name
  IL_1A8E: stloc.s 10
  IL_1A90: ldloc.0
  IL_1A91: ldfld 0x0A0001BF  // ::AvaloniaNameScope
  IL_1A96: ldstr 0x70001C09  // "Description"
  IL_1A9B: ldloc.s 10
  IL_1A9D: callvirt 0x0A00013E  // Avalonia.Controls.INameScope::Register
  IL_1AA2: dup
  IL_1AA3: ldc.i4.1
  IL_1AA4: callvirt 0x0A000148  // Avalonia.Controls.TextBox::set_AcceptsReturn
  IL_1AA9: dup
  IL_1AAA: ldc.i4.1
  IL_1AAB: callvirt 0x0A000149  // Avalonia.Controls.TextBox::set_TextWrapping
  IL_1AB0: dup
  IL_1AB1: ldc.r8 0x1.5800000000000p+6
  IL_1ABA: callvirt 0x0A00011E  // Avalonia.Layout.Layoutable::set_Height
  IL_1ABF: ldstr 0x70001EED  // "可直接输入换行、竖线或反斜线。"
  IL_1AC4: callvirt 0x0A00013F  // Avalonia.Controls.TextBox::set_PlaceholderText
  IL_1AC9: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_1ACE: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_1AD3: ldloc.0
  IL_1AD4: callvirt 0x0A0001BB  // ::PopParent
  IL_1AD9: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_1ADE: ldloc.0
  IL_1ADF: callvirt 0x0A0001BB  // ::PopParent
  IL_1AE4: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_1AE9: ldloc.0
  IL_1AEA: callvirt 0x0A0001BB  // ::PopParent
  IL_1AEF: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_1AF4: ldloc.0
  IL_1AF5: callvirt 0x0A0001BB  // ::PopParent
  IL_1AFA: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_1AFF: ldloc.0
  IL_1B00: callvirt 0x0A0001BB  // ::PopParent
  IL_1B05: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_1B0A: dup
  IL_1B0B: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_1B10: newobj 0x0A000124  // Avalonia.Controls.Grid::.ctor
  IL_1B15: dup
  IL_1B16: stloc.s 77
  IL_1B18: dup
  IL_1B19: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_1B1E: callvirt 0x0A000130  // ::Add
  IL_1B23: pop
  IL_1B24: ldloc.s 77
  IL_1B26: dup
  IL_1B27: dup
  IL_1B28: ldc.i4.2
  IL_1B29: call 0x0A00013A  // Avalonia.Controls.Grid::SetRow
  IL_1B2E: dup
  IL_1B2F: newobj 0x0A000140  // Avalonia.Controls.ColumnDefinitions::.ctor
  IL_1B34: dup
  IL_1B35: ldc.i4.3
  IL_1B36: callvirt 0x0A000141  // ::set_Capacity
  IL_1B3B: dup
  IL_1B3C: ldc.r8 0x1.0000000000000p+0
  IL_1B45: ldc.i4.2
  IL_1B46: newobj 0x0A000129  // Avalonia.Controls.GridLength::.ctor
  IL_1B4B: newobj 0x0A000142  // Avalonia.Controls.ColumnDefinition::.ctor
  IL_1B50: callvirt 0x0A000143  // ::Add
  IL_1B55: dup
  IL_1B56: ldc.r8 0x0.0p+0
  IL_1B5F: ldc.i4.0
  IL_1B60: newobj 0x0A000129  // Avalonia.Controls.GridLength::.ctor
  IL_1B65: newobj 0x0A000142  // Avalonia.Controls.ColumnDefinition::.ctor
  IL_1B6A: callvirt 0x0A000143  // ::Add
  IL_1B6F: dup
  IL_1B70: ldc.r8 0x0.0p+0
  IL_1B79: ldc.i4.0
  IL_1B7A: newobj 0x0A000129  // Avalonia.Controls.GridLength::.ctor
  IL_1B7F: newobj 0x0A000142  // Avalonia.Controls.ColumnDefinition::.ctor
  IL_1B84: callvirt 0x0A000143  // ::Add
  IL_1B89: callvirt 0x0A000144  // Avalonia.Controls.Grid::set_ColumnDefinitions
  IL_1B8E: dup
  IL_1B8F: ldc.r8 0x1.4000000000000p+3
  IL_1B98: callvirt 0x0A000145  // Avalonia.Controls.Grid::set_ColumnSpacing
  IL_1B9D: dup
  IL_1B9E: dup
  IL_1B9F: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_1BA4: newobj 0x0A000132  // Avalonia.Controls.TextBlock::.ctor
  IL_1BA9: dup
  IL_1BAA: stloc.s 78
  IL_1BAC: dup
  IL_1BAD: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_1BB2: callvirt 0x0A000130  // ::Add
  IL_1BB7: pop
  IL_1BB8: ldloc.s 78
  IL_1BBA: dup
  IL_1BBB: dup
  IL_1BBC: dup
  IL_1BBD: ldstr 0x70001583  // "Feedback"
  IL_1BC2: callvirt 0x0A00013C  // Avalonia.StyledElement::set_Name
  IL_1BC7: stloc.s 10
  IL_1BC9: ldloc.0
  IL_1BCA: ldfld 0x0A0001BF  // ::AvaloniaNameScope
  IL_1BCF: ldstr 0x70001583  // "Feedback"
  IL_1BD4: ldloc.s 10
  IL_1BD6: callvirt 0x0A00013E  // Avalonia.Controls.INameScope::Register
  IL_1BDB: dup
  IL_1BDC: callvirt 0x0A000137  // Avalonia.StyledElement::get_Classes
  IL_1BE1: ldstr 0x70001D0D  // "label"
  IL_1BE6: callvirt 0x0A000138  // Avalonia.Controls.Classes::Add
  IL_1BEB: dup
  IL_1BEC: ldc.i4.1
  IL_1BED: callvirt 0x0A000136  // Avalonia.Controls.TextBlock::set_TextWrapping
  IL_1BF2: ldc.i4.2
  IL_1BF3: callvirt 0x0A0001C0  // Avalonia.Layout.Layoutable::set_VerticalAlignment
  IL_1BF8: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_1BFD: dup
  IL_1BFE: dup
  IL_1BFF: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_1C04: newobj 0x0A000154  // Avalonia.Controls.Button::.ctor
  IL_1C09: dup
  IL_1C0A: stloc.s 79
  IL_1C0C: dup
  IL_1C0D: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_1C12: callvirt 0x0A000130  // ::Add
  IL_1C17: pop
  IL_1C18: ldloc.s 79
  IL_1C1A: dup
  IL_1C1B: dup
  IL_1C1C: ldc.i4.1
  IL_1C1D: call 0x0A000146  // Avalonia.Controls.Grid::SetColumn
  IL_1C22: dup
  IL_1C23: ldstr 0x700017F3  // "取消"
  IL_1C28: callvirt 0x0A000125  // Avalonia.Controls.ContentControl::set_Content
  IL_1C2D: dup
  IL_1C2E: ldc.i4.1
  IL_1C2F: callvirt 0x0A000155  // Avalonia.Controls.Button::set_IsCancel
  IL_1C34: ldloc.s 21
  IL_1C36: ldfld 0x0A000156  // Avalonia.Controls.Button::ClickEvent
  IL_1C3B: ldloc.0
  IL_1C3C: ldfld 0x0A0001B5  // ::RootObject
  IL_1C41: ldftn 0x06000119  // RuinaModStudio.Views.DiceEditorWindow::Cancel_Click
  IL_1C47: newobj 0x0A000157  // ::.ctor
  IL_1C4C: ldc.i4.5
  IL_1C4D: ldc.i4.0
  IL_1C4E: callvirt 0x0A000158  // Avalonia.Interactivity.Interactive::AddHandler
  IL_1C53: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_1C58: dup
  IL_1C59: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_1C5E: newobj 0x0A000154  // Avalonia.Controls.Button::.ctor
  IL_1C63: dup
  IL_1C64: stloc.s 80
  IL_1C66: dup
  IL_1C67: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_1C6C: callvirt 0x0A000130  // ::Add
  IL_1C71: pop
  IL_1C72: ldloc.s 80
  IL_1C74: dup
  IL_1C75: dup
  IL_1C76: ldc.i4.2
  IL_1C77: call 0x0A000146  // Avalonia.Controls.Grid::SetColumn
  IL_1C7C: dup
  IL_1C7D: ldstr 0x70001F0D  // "应用到草稿"
  IL_1C82: callvirt 0x0A000125  // Avalonia.Controls.ContentControl::set_Content
  IL_1C87: dup
  IL_1C88: callvirt 0x0A000137  // Avalonia.StyledElement::get_Classes
  IL_1C8D: ldstr 0x7000068A  // "primary"
  IL_1C92: callvirt 0x0A000138  // Avalonia.Controls.Classes::Add
  IL_1C97: ldloc.s 21
  IL_1C99: ldfld 0x0A000156  // Avalonia.Controls.Button::ClickEvent
  IL_1C9E: ldloc.0
  IL_1C9F: ldfld 0x0A0001B5  // ::RootObject
  IL_1CA4: ldftn 0x0600011A  // RuinaModStudio.Views.DiceEditorWindow::Apply_Click
  IL_1CAA: newobj 0x0A000157  // ::.ctor
  IL_1CAF: ldc.i4.5
  IL_1CB0: ldc.i4.0
  IL_1CB1: callvirt 0x0A000158  // Avalonia.Interactivity.Interactive::AddHandler
  IL_1CB6: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_1CBB: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_1CC0: ldloc.0
  IL_1CC1: callvirt 0x0A0001BB  // ::PopParent
  IL_1CC6: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_1CCB: ldloc.0
  IL_1CCC: callvirt 0x0A0001BB  // ::PopParent
  IL_1CD1: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_1CD6: isinst 0x0100002C  // Avalonia.StyledElement
  IL_1CDB: dup
  IL_1CDC: stloc.s 81
  IL_1CDE: brfalse IL_1CF0
  IL_1CE3: ldloc.s 81
  IL_1CE5: ldloc.0
  IL_1CE6: ldfld 0x0A0001BF  // ::AvaloniaNameScope
  IL_1CEB: call 0x0A0000AA  // Avalonia.Controls.NameScope::SetNameScope
  IL_1CF0: ldloc.0
  IL_1CF1: ldfld 0x0A0001BF  // ::AvaloniaNameScope
  IL_1CF6: callvirt 0x0A0000AB  // Avalonia.Controls.INameScope::Complete
  IL_1CFB: ret
.end

.method 0x06000120 RuinaModStudio.Views.DiceEditorWindow::!XamlIlPopulateTrampoline
.header 0x2 8 0x0
  IL_0000: ldsfld 0x04000066  // RuinaModStudio.Views.DiceEditorWindow::!XamlIlPopulateOverride
  IL_0005: brfalse IL_0016
  IL_000A: ldsfld 0x04000066  // RuinaModStudio.Views.DiceEditorWindow::!XamlIlPopulateOverride
  IL_000F: ldarg.0
  IL_0010: call 0x0A0000AC  // ::Invoke
  IL_0015: ret
  IL_0016: nop
  IL_0017: ldnull
  IL_0018: call 0x0A000080  // Avalonia.Markup.Xaml.XamlIl.Runtime.XamlIlRuntimeHelpers::CreateRootServiceProviderV3
  IL_001D: ldarg.0
  IL_001E: call 0x0600011F  // RuinaModStudio.Views.DiceEditorWindow::!XamlIlPopulate
  IL_0023: ret
.end

.method 0x06000121 <>c::.cctor
.header 0x2 8 0x0
  IL_0000: newobj 0x06000122  // <>c::.ctor
  IL_0005: stsfld 0x04000067  // <>c::<>9
  IL_000A: ret
.end

.method 0x06000123 <>c::<.ctor>b__11_0
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: ldfld 0x0A0001CE  // ::Item1
  IL_0006: ret
.end

.method 0x06000124 <>c::<Apply_Click>b__27_0
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: callvirt 0x060000ED  // RuinaModStudio.Views.DraftDie::get_Values
  IL_0006: ret
.end

.method 0x06000125 <>c::<Apply_Click>b__27_1
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: callvirt 0x060000EC  // RuinaModStudio.Views.DraftDie::get_SourceIndex
  IL_0006: ret
.end

.method 0x06000127 <>c__DisplayClass25_0::<EnableGestures>g__Stash|0
.header 0x3013 3 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x0400006B  // <>c__DisplayClass25_0::<>4__this
  IL_0006: call 0x0600010F  // RuinaModStudio.Views.DiceEditorWindow::Capture
  IL_000B: ldarg.0
  IL_000C: ldfld 0x0400006B  // <>c__DisplayClass25_0::<>4__this
  IL_0011: ldfld 0x04000047  // RuinaModStudio.Views.DiceEditorWindow::_active
  IL_0016: brtrue.s IL_0019
  IL_0018: ret
  IL_0019: ldarg.0
  IL_001A: ldarg.0
  IL_001B: ldfld 0x0400006B  // <>c__DisplayClass25_0::<>4__this
  IL_0020: ldfld 0x04000047  // RuinaModStudio.Views.DiceEditorWindow::_active
  IL_0025: callvirt 0x060000ED  // RuinaModStudio.Views.DraftDie::get_Values
  IL_002A: call 0x2B000003  // System.Linq.Enumerable::ToArray
  IL_002F: ldarg.0
  IL_0030: ldfld 0x0400006B  // <>c__DisplayClass25_0::<>4__this
  IL_0035: ldfld 0x04000047  // RuinaModStudio.Views.DiceEditorWindow::_active
  IL_003A: callvirt 0x060000EC  // RuinaModStudio.Views.DraftDie::get_SourceIndex
  IL_003F: newobj 0x060000E9  // RuinaModStudio.Views.DraftDie::.ctor
  IL_0044: stfld 0x0400006C  // <>c__DisplayClass25_0::copied
  IL_0049: ldarg.0
  IL_004A: ldfld 0x0400006B  // <>c__DisplayClass25_0::<>4__this
  IL_004F: ldfld 0x04000065  // RuinaModStudio.Views.DiceEditorWindow::Feedback
  IL_0054: ldstr 0x70001F19  // "已复制骰子。选中目标后按 Ctrl + V 粘贴到下一行。"
  IL_0059: callvirt 0x0A00010C  // Avalonia.Controls.TextBlock::set_Text
  IL_005E: ret
.end

.method 0x06000128 <>c__DisplayClass25_0::<EnableGestures>g__Paste|1
.header 0x3013 3 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x0400006C  // <>c__DisplayClass25_0::copied
  IL_0006: brfalse.s IL_0034
  IL_0008: ldarg.0
  IL_0009: ldfld 0x0400006B  // <>c__DisplayClass25_0::<>4__this
  IL_000E: ldarg.0
  IL_000F: ldfld 0x0400006C  // <>c__DisplayClass25_0::copied
  IL_0014: callvirt 0x060000ED  // RuinaModStudio.Views.DraftDie::get_Values
  IL_0019: call 0x2B000003  // System.Linq.Enumerable::ToArray
  IL_001E: ldarg.0
  IL_001F: ldfld 0x0400006C  // <>c__DisplayClass25_0::copied
  IL_0024: callvirt 0x060000EC  // RuinaModStudio.Views.DraftDie::get_SourceIndex
  IL_0029: newobj 0x060000E9  // RuinaModStudio.Views.DraftDie::.ctor
  IL_002E: call 0x06000111  // RuinaModStudio.Views.DiceEditorWindow::Insert
  IL_0033: ret
  IL_0034: ldarg.0
  IL_0035: ldfld 0x0400006B  // <>c__DisplayClass25_0::<>4__this
  IL_003A: ldfld 0x04000065  // RuinaModStudio.Views.DiceEditorWindow::Feedback
  IL_003F: ldstr 0x70001F55  // "请先复制当前草稿中的骰子。"
  IL_0044: callvirt 0x0A00010C  // Avalonia.Controls.TextBlock::set_Text
  IL_0049: ret
.end

.method 0x06000129 <>c__DisplayClass25_0::<EnableGestures>b__9
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x0400006B  // <>c__DisplayClass25_0::<>4__this
  IL_0006: ldc.i4.m1
  IL_0007: call 0x06000117  // RuinaModStudio.Views.DiceEditorWindow::Shift
  IL_000C: ret
.end

.method 0x0600012A <>c__DisplayClass25_0::<EnableGestures>b__10
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x0400006B  // <>c__DisplayClass25_0::<>4__this
  IL_0006: ldc.i4.1
  IL_0007: call 0x06000117  // RuinaModStudio.Views.DiceEditorWindow::Shift
  IL_000C: ret
.end

.method 0x0600012B <>c__DisplayClass25_0::<EnableGestures>b__11
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x0400006B  // <>c__DisplayClass25_0::<>4__this
  IL_0006: ldnull
  IL_0007: newobj 0x0A0001CF  // Avalonia.Interactivity.RoutedEventArgs::.ctor
  IL_000C: call 0x06000114  // RuinaModStudio.Views.DiceEditorWindow::Remove_Click
  IL_0011: ret
.end

.method 0x0600012C <>c__DisplayClass25_0::<EnableGestures>b__3
.header 0x3013 2 0x1100002a
  IL_0000: ldarg.2
  IL_0001: callvirt 0x0A0001D0  // Avalonia.Input.KeyEventArgs::get_KeyModifiers
  IL_0006: ldc.i4.2
  IL_0007: ceq
  IL_0009: ldc.i4.0
  IL_000A: ceq
  IL_000C: stloc.0
  IL_000D: ldloc.0
  IL_000E: brtrue.s IL_002C
  IL_0010: ldarg.2
  IL_0011: callvirt 0x0A0001D1  // Avalonia.Input.KeyEventArgs::get_Key
  IL_0016: stloc.1
  IL_0017: ldloc.1
  IL_0018: ldc.i4.s 46
  IL_001A: beq.s IL_0021
  IL_001C: ldloc.1
  IL_001D: ldc.i4.s 65
  IL_001F: bne.un.s IL_0025
  IL_0021: ldc.i4.1
  IL_0022: stloc.2
  IL_0023: br.s IL_0027
  IL_0025: ldc.i4.0
  IL_0026: stloc.2
  IL_0027: ldloc.2
  IL_0028: ldc.i4.0
  IL_0029: ceq
  IL_002B: stloc.0
  IL_002C: ldloc.0
  IL_002D: brfalse.s IL_0030
  IL_002F: ret
  IL_0030: ldarg.2
  IL_0031: callvirt 0x0A0001D1  // Avalonia.Input.KeyEventArgs::get_Key
  IL_0036: ldc.i4.s 46
  IL_0038: bne.un.s IL_0042
  IL_003A: ldarg.0
  IL_003B: call 0x06000127  // <>c__DisplayClass25_0::<EnableGestures>g__Stash|0
  IL_0040: br.s IL_0048
  IL_0042: ldarg.0
  IL_0043: call 0x06000128  // <>c__DisplayClass25_0::<EnableGestures>g__Paste|1
  IL_0048: ldarg.2
  IL_0049: ldc.i4.1
  IL_004A: callvirt 0x0A0001D2  // Avalonia.Interactivity.RoutedEventArgs::set_Handled
  IL_004F: ret
.end

.method 0x0600012D <>c__DisplayClass25_0::<EnableGestures>g__At|4
.header 0x301b 2 0x1100002b
  IL_0000: ldarg.0
  IL_0001: ldfld 0x0400006B  // <>c__DisplayClass25_0::<>4__this
  IL_0006: ldfld 0x0400004E  // RuinaModStudio.Views.DiceEditorWindow::Order
  IL_000B: ldarg.1
  IL_000C: call 0x06000146  // RuinaModStudio.Views.DraftDrag::Over
  IL_0011: brtrue.s IL_001D
  IL_0013: ldloca.s 0
  IL_0015: initobj 0x1B000040
  IL_001B: ldloc.0
  IL_001C: ret
  IL_001D: ldarg.0
  IL_001E: ldfld 0x0400006B  // <>c__DisplayClass25_0::<>4__this
  IL_0023: ldfld 0x0400004E  // RuinaModStudio.Views.DiceEditorWindow::Order
  IL_0028: callvirt 0x0A0001D3  // Avalonia.Controls.ItemsControl::GetRealizedContainers
  IL_002D: callvirt 0x0A0001D4  // ::GetEnumerator
  IL_0032: stloc.1
  IL_0033: br.s IL_006D
  IL_0035: ldloc.1
  IL_0036: callvirt 0x0A0001D5  // ::get_Current
  IL_003B: stloc.2
  IL_003C: ldloc.2
  IL_003D: ldarg.1
  IL_003E: call 0x06000146  // RuinaModStudio.Views.DraftDrag::Over
  IL_0043: brfalse.s IL_006D
  IL_0045: ldloc.2
  IL_0046: callvirt 0x0A0001D6  // Avalonia.StyledElement::get_DataContext
  IL_004B: isinst 0x02000015  // RuinaModStudio.Views.DraftDie
  IL_0050: stloc.3
  IL_0051: ldloc.3
  IL_0052: brfalse.s IL_006D
  IL_0054: ldarg.0
  IL_0055: ldfld 0x0400006B  // <>c__DisplayClass25_0::<>4__this
  IL_005A: ldfld 0x04000044  // RuinaModStudio.Views.DiceEditorWindow::_rows
  IL_005F: ldloc.3
  IL_0060: callvirt 0x0A000194  // ::IndexOf
  IL_0065: newobj 0x0A0001D7  // ::.ctor
  IL_006A: stloc.0
  IL_006B: leave.s IL_008C
  IL_006D: ldloc.1
  IL_006E: callvirt 0x0A00005D  // System.Collections.IEnumerator::MoveNext
  IL_0073: brtrue.s IL_0035
  IL_0075: leave.s IL_0081
  IL_0077: ldloc.1
  IL_0078: brfalse.s IL_0080
  IL_007A: ldloc.1
  IL_007B: callvirt 0x0A00005F  // System.IDisposable::Dispose
  IL_0080: endfinally
  IL_0081: ldloca.s 4
  IL_0083: initobj 0x1B000040
  IL_0089: ldloc.s 4
  IL_008B: ret
  IL_008C: ldloc.0
  IL_008D: ret
.eh.small 2 51 68 119 10 0
.end

.method 0x0600012E <>c__DisplayClass25_0::<EnableGestures>b__5
.header 0x3013 3 0x1100002c
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: call 0x0600012D  // <>c__DisplayClass25_0::<EnableGestures>g__At|4
  IL_0007: stloc.0
  IL_0008: ldloca.s 0
  IL_000A: call 0x0A0001D8  // ::get_HasValue
  IL_000F: brfalse.s IL_003B
  IL_0011: ldarg.0
  IL_0012: ldfld 0x0400006B  // <>c__DisplayClass25_0::<>4__this
  IL_0017: ldfld 0x0400004E  // RuinaModStudio.Views.DiceEditorWindow::Order
  IL_001C: ldc.i4.0
  IL_001D: ldc.i4.0
  IL_001E: callvirt 0x0A000115  // Avalonia.Input.InputElement::Focus
  IL_0023: pop
  IL_0024: ldarg.0
  IL_0025: ldfld 0x0400006B  // <>c__DisplayClass25_0::<>4__this
  IL_002A: ldfld 0x0400004E  // RuinaModStudio.Views.DiceEditorWindow::Order
  IL_002F: ldloca.s 0
  IL_0031: call 0x0A0001D9  // ::get_Value
  IL_0036: callvirt 0x0A000187  // Avalonia.Controls.Primitives.SelectingItemsControl::set_SelectedIndex
  IL_003B: ldloc.0
  IL_003C: ret
.end

.method 0x0600012F <>c__DisplayClass25_0::<EnableGestures>b__6
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x0400006B  // <>c__DisplayClass25_0::<>4__this
  IL_0006: ldarg.2
  IL_0007: ldarg.1
  IL_0008: sub
  IL_0009: call 0x06000117  // RuinaModStudio.Views.DiceEditorWindow::Shift
  IL_000E: ret
.end

.method 0x06000130 <>c__DisplayClass25_0::<EnableGestures>b__7
.header 0x3013 4 0x1100002d
  IL_0000: ldarga.s 1
  IL_0002: call 0x0A0001D8  // ::get_HasValue
  IL_0007: brtrue.s IL_0015
  IL_0009: ldarg.0
  IL_000A: ldfld 0x0400006B  // <>c__DisplayClass25_0::<>4__this
  IL_000F: call 0x06000110  // RuinaModStudio.Views.DiceEditorWindow::ShowSummary
  IL_0014: ret
  IL_0015: ldarg.0
  IL_0016: ldfld 0x0400006B  // <>c__DisplayClass25_0::<>4__this
  IL_001B: ldfld 0x04000065  // RuinaModStudio.Views.DiceEditorWindow::Feedback
  IL_0020: ldloca.s 0
  IL_0022: ldc.i4.s 18
  IL_0024: ldc.i4.1
  IL_0025: call 0x0A0000C7  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::.ctor
  IL_002A: ldloca.s 0
  IL_002C: ldstr 0x70001F71  // "松开鼠标移至第 "
  IL_0031: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_0036: ldloca.s 0
  IL_0038: ldarg.1
  IL_0039: stloc.1
  IL_003A: ldloca.s 1
  IL_003C: call 0x0A0001D8  // ::get_HasValue
  IL_0041: brtrue.s IL_004E
  IL_0043: ldloca.s 2
  IL_0045: initobj 0x1B000040
  IL_004B: ldloc.2
  IL_004C: br.s IL_005C
  IL_004E: ldloca.s 1
  IL_0050: call 0x0A0001DA  // ::GetValueOrDefault
  IL_0055: ldc.i4.1
  IL_0056: add
  IL_0057: newobj 0x0A0001D7  // ::.ctor
  IL_005C: call 0x2B000027  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_0061: ldloca.s 0
  IL_0063: ldstr 0x70001F83  // " 位，移出列表取消。"
  IL_0068: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_006D: ldloca.s 0
  IL_006F: call 0x0A0000CE  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::ToStringAndClear
  IL_0074: callvirt 0x0A00010C  // Avalonia.Controls.TextBlock::set_Text
  IL_0079: ret
.end

.method 0x06000132 <>c__DisplayClass25_1::<EnableGestures>b__8
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x0400006D  // <>c__DisplayClass25_1::action
  IL_0006: callvirt 0x0A0001DB  // System.Action::Invoke
  IL_000B: ret
.end

.method 0x06000133 <ChoosePreset_Click>d__9::MoveNext
.header 0x301b 3 0x1100002e
  IL_0000: ldarg.0
  IL_0001: ldfld 0x0400006E  // <ChoosePreset_Click>d__9::<>1__state
  IL_0006: stloc.0
  IL_0007: ldarg.0
  IL_0008: ldfld 0x04000070  // <ChoosePreset_Click>d__9::<>4__this
  IL_000D: stloc.1
  IL_000E: ldloc.0
  IL_000F: brfalse.s IL_0053
  IL_0011: ldstr 0x70001F99  // "dice"
  IL_0016: newobj 0x0600014E  // RuinaModStudio.Views.EffectPresetWindow::.ctor
  IL_001B: ldloc.1
  IL_001C: call 0x2B000028  // Avalonia.Controls.Window::ShowDialog
  IL_0021: callvirt 0x0A0001DD  // ::GetAwaiter
  IL_0026: stloc.3
  IL_0027: ldloca.s 3
  IL_0029: call 0x0A0001DE  // ::get_IsCompleted
  IL_002E: brtrue.s IL_006F
  IL_0030: ldarg.0
  IL_0031: ldc.i4.0
  IL_0032: dup
  IL_0033: stloc.0
  IL_0034: stfld 0x0400006E  // <ChoosePreset_Click>d__9::<>1__state
  IL_0039: ldarg.0
  IL_003A: ldloc.3
  IL_003B: stfld 0x04000071  // <ChoosePreset_Click>d__9::<>u__1
  IL_0040: ldarg.0
  IL_0041: ldflda 0x0400006F  // <ChoosePreset_Click>d__9::<>t__builder
  IL_0046: ldloca.s 3
  IL_0048: ldarg.0
  IL_0049: call 0x2B000029  // System.Runtime.CompilerServices.AsyncVoidMethodBuilder::AwaitUnsafeOnCompleted
  IL_004E: leave IL_00DE
  IL_0053: ldarg.0
  IL_0054: ldfld 0x04000071  // <ChoosePreset_Click>d__9::<>u__1
  IL_0059: stloc.3
  IL_005A: ldarg.0
  IL_005B: ldflda 0x04000071  // <ChoosePreset_Click>d__9::<>u__1
  IL_0060: initobj 0x1B000050
  IL_0066: ldarg.0
  IL_0067: ldc.i4.m1
  IL_0068: dup
  IL_0069: stloc.0
  IL_006A: stfld 0x0400006E  // <ChoosePreset_Click>d__9::<>1__state
  IL_006F: ldloca.s 3
  IL_0071: call 0x0A0001DF  // ::GetResult
  IL_0076: stloc.2
  IL_0077: ldloc.2
  IL_0078: brtrue.s IL_007C
  IL_007A: leave.s IL_00CB
  IL_007C: ldloc.1
  IL_007D: ldfld 0x0400005F  // RuinaModStudio.Views.DiceEditorWindow::Script
  IL_0082: ldloc.2
  IL_0083: callvirt 0x06001A71  // RuinaModStudio.Models.EffectPreset::get_Script
  IL_0088: callvirt 0x0A000106  // Avalonia.Controls.TextBox::set_Text
  IL_008D: ldloc.1
  IL_008E: ldfld 0x04000064  // RuinaModStudio.Views.DiceEditorWindow::Description
  IL_0093: callvirt 0x0A000107  // Avalonia.Controls.TextBox::get_Text
  IL_0098: call 0x0A0000F8  // System.String::IsNullOrWhiteSpace
  IL_009D: brfalse.s IL_00B0
  IL_009F: ldloc.1
  IL_00A0: ldfld 0x04000064  // RuinaModStudio.Views.DiceEditorWindow::Description
  IL_00A5: ldloc.2
  IL_00A6: callvirt 0x06001A6F  // RuinaModStudio.Models.EffectPreset::get_Description
  IL_00AB: callvirt 0x0A000106  // Avalonia.Controls.TextBox::set_Text
  IL_00B0: leave.s IL_00CB
  IL_00B2: stloc.s 4
  IL_00B4: ldarg.0
  IL_00B5: ldc.i4.s -2
  IL_00B7: stfld 0x0400006E  // <ChoosePreset_Click>d__9::<>1__state
  IL_00BC: ldarg.0
  IL_00BD: ldflda 0x0400006F  // <ChoosePreset_Click>d__9::<>t__builder
  IL_00C2: ldloc.s 4
  IL_00C4: call 0x0A000162  // System.Runtime.CompilerServices.AsyncVoidMethodBuilder::SetException
  IL_00C9: leave.s IL_00DE
  IL_00CB: ldarg.0
  IL_00CC: ldc.i4.s -2
  IL_00CE: stfld 0x0400006E  // <ChoosePreset_Click>d__9::<>1__state
  IL_00D3: ldarg.0
  IL_00D4: ldflda 0x0400006F  // <ChoosePreset_Click>d__9::<>t__builder
  IL_00D9: call 0x0A000163  // System.Runtime.CompilerServices.AsyncVoidMethodBuilder::SetResult
  IL_00DE: ret
.eh.small 0 14 164 178 25 16777305
.end

.method 0x06000134 <ChoosePreset_Click>d__9::SetStateMachine
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldflda 0x0400006F  // <ChoosePreset_Click>d__9::<>t__builder
  IL_0006: ldarg.1
  IL_0007: call 0x0A000165  // System.Runtime.CompilerServices.AsyncVoidMethodBuilder::SetStateMachine
  IL_000C: ret
.end

.method 0x06000135 ______::Build_1
.header 0x3013 13 0x1100002f
  IL_0000: ldarg.0
  IL_0001: call 0x06000136  // ______::CreateContext
  IL_0006: stloc.0
  IL_0007: ldloc.0
  IL_0008: newobj 0x0A000124  // Avalonia.Controls.Grid::.ctor
  IL_000D: stfld 0x0A0001B6  // ::IntermediateRoot
  IL_0012: ldloc.0
  IL_0013: ldfld 0x0A0001B6  // ::IntermediateRoot
  IL_0018: dup
  IL_0019: dup
  IL_001A: dup
  IL_001B: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_0020: stloc.1
  IL_0021: ldloc.0
  IL_0022: ldloc.1
  IL_0023: callvirt 0x0A0001B7  // ::PushParent
  IL_0028: ldloc.1
  IL_0029: dup
  IL_002A: newobj 0x0A000140  // Avalonia.Controls.ColumnDefinitions::.ctor
  IL_002F: dup
  IL_0030: ldc.i4.3
  IL_0031: callvirt 0x0A000141  // ::set_Capacity
  IL_0036: dup
  IL_0037: ldc.r8 0x1.8000000000000p+4
  IL_0040: ldc.i4.1
  IL_0041: newobj 0x0A000129  // Avalonia.Controls.GridLength::.ctor
  IL_0046: newobj 0x0A000142  // Avalonia.Controls.ColumnDefinition::.ctor
  IL_004B: callvirt 0x0A000143  // ::Add
  IL_0050: dup
  IL_0051: ldc.r8 0x1.0000000000000p+0
  IL_005A: ldc.i4.2
  IL_005B: newobj 0x0A000129  // Avalonia.Controls.GridLength::.ctor
  IL_0060: newobj 0x0A000142  // Avalonia.Controls.ColumnDefinition::.ctor
  IL_0065: callvirt 0x0A000143  // ::Add
  IL_006A: dup
  IL_006B: ldc.r8 0x0.0p+0
  IL_0074: ldc.i4.0
  IL_0075: newobj 0x0A000129  // Avalonia.Controls.GridLength::.ctor
  IL_007A: newobj 0x0A000142  // Avalonia.Controls.ColumnDefinition::.ctor
  IL_007F: callvirt 0x0A000143  // ::Add
  IL_0084: callvirt 0x0A000144  // Avalonia.Controls.Grid::set_ColumnDefinitions
  IL_0089: dup
  IL_008A: ldc.r8 0x1.4000000000000p+2
  IL_0093: callvirt 0x0A000145  // Avalonia.Controls.Grid::set_ColumnSpacing
  IL_0098: dup
  IL_0099: ldc.r8 0x0.0p+0
  IL_00A2: ldc.r8 0x1.0000000000000p+2
  IL_00AB: ldc.r8 0x0.0p+0
  IL_00B4: ldc.r8 0x1.0000000000000p+2
  IL_00BD: newobj 0x0A000090  // Avalonia.Thickness::.ctor
  IL_00C2: callvirt 0x0A000126  // Avalonia.Layout.Layoutable::set_Margin
  IL_00C7: dup
  IL_00C8: dup
  IL_00C9: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_00CE: newobj 0x0A000132  // Avalonia.Controls.TextBlock::.ctor
  IL_00D3: dup
  IL_00D4: stloc.2
  IL_00D5: dup
  IL_00D6: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_00DB: callvirt 0x0A000130  // ::Add
  IL_00E0: pop
  IL_00E1: ldloc.2
  IL_00E2: dup
  IL_00E3: stloc.3
  IL_00E4: ldloc.0
  IL_00E5: ldloc.3
  IL_00E6: callvirt 0x0A0001B7  // ::PushParent
  IL_00EB: ldloc.3
  IL_00EC: dup
  IL_00ED: ldsfld 0x0A0001E0  // Avalonia.Controls.TextBlock::TextProperty
  IL_00F2: newobj 0x0A0001E1  // Avalonia.Data.CompiledBindingPathBuilder::.ctor
  IL_00F7: call 0x06001B2B  // CompiledAvaloniaXaml.XamlIlHelpers::__________
  IL_00FC: ldnull
  IL_00FD: ldftn 0x0A0001E2  // Avalonia.Markup.Xaml.MarkupExtensions.CompiledBindings.PropertyInfoAccessorFactory::CreateInpcPropertyAccessor
  IL_0103: newobj 0x0A0001E3  // ::.ctor
  IL_0108: ldc.i4.0
  IL_0109: callvirt 0x2B00002A  // Avalonia.Data.CompiledBindingPathBuilder::Property
  IL_010E: callvirt 0x0A0001E5  // Avalonia.Data.CompiledBindingPathBuilder::Build
  IL_0113: newobj 0x0A0001E6  // Avalonia.Markup.Xaml.MarkupExtensions.CompiledBindingExtension::.ctor
  IL_0118: dup
  IL_0119: pop
  IL_011A: ldloc.0
  IL_011B: ldloc.0
  IL_011C: ldsfld 0x0A0001E0  // Avalonia.Controls.TextBlock::TextProperty
  IL_0121: stfld 0x0A0001B9  // ::ProvideTargetProperty
  IL_0126: callvirt 0x0A0001E7  // Avalonia.Markup.Xaml.MarkupExtensions.CompiledBindingExtension::ProvideValue
  IL_012B: ldloc.0
  IL_012C: ldnull
  IL_012D: stfld 0x0A0001B9  // ::ProvideTargetProperty
  IL_0132: callvirt 0x0A000122  // Avalonia.AvaloniaObject::Bind
  IL_0137: pop
  IL_0138: dup
  IL_0139: ldc.i4.2
  IL_013A: callvirt 0x0A0001C0  // Avalonia.Layout.Layoutable::set_VerticalAlignment
  IL_013F: callvirt 0x0A000137  // Avalonia.StyledElement::get_Classes
  IL_0144: ldstr 0x70001D0D  // "label"
  IL_0149: callvirt 0x0A000138  // Avalonia.Controls.Classes::Add
  IL_014E: ldloc.0
  IL_014F: callvirt 0x0A0001BB  // ::PopParent
  IL_0154: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_0159: dup
  IL_015A: dup
  IL_015B: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_0160: newobj 0x0A00012F  // Avalonia.Controls.StackPanel::.ctor
  IL_0165: dup
  IL_0166: stloc.s 4
  IL_0168: dup
  IL_0169: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_016E: callvirt 0x0A000130  // ::Add
  IL_0173: pop
  IL_0174: ldloc.s 4
  IL_0176: dup
  IL_0177: stloc.s 5
  IL_0179: ldloc.0
  IL_017A: ldloc.s 5
  IL_017C: callvirt 0x0A0001B7  // ::PushParent
  IL_0181: ldloc.s 5
  IL_0183: dup
  IL_0184: ldc.i4.1
  IL_0185: call 0x0A000146  // Avalonia.Controls.Grid::SetColumn
  IL_018A: dup
  IL_018B: ldc.r8 0x1.8000000000000p+1
  IL_0194: callvirt 0x0A000131  // Avalonia.Controls.StackPanel::set_Spacing
  IL_0199: dup
  IL_019A: dup
  IL_019B: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_01A0: newobj 0x0A000132  // Avalonia.Controls.TextBlock::.ctor
  IL_01A5: dup
  IL_01A6: stloc.s 6
  IL_01A8: dup
  IL_01A9: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_01AE: callvirt 0x0A000130  // ::Add
  IL_01B3: pop
  IL_01B4: ldloc.s 6
  IL_01B6: dup
  IL_01B7: stloc.3
  IL_01B8: ldloc.0
  IL_01B9: ldloc.3
  IL_01BA: callvirt 0x0A0001B7  // ::PushParent
  IL_01BF: ldloc.3
  IL_01C0: dup
  IL_01C1: ldsfld 0x0A0001E0  // Avalonia.Controls.TextBlock::TextProperty
  IL_01C6: newobj 0x0A0001E1  // Avalonia.Data.CompiledBindingPathBuilder::.ctor
  IL_01CB: call 0x06001B2D  // CompiledAvaloniaXaml.XamlIlHelpers::_____________
  IL_01D0: ldnull
  IL_01D1: ldftn 0x0A0001E2  // Avalonia.Markup.Xaml.MarkupExtensions.CompiledBindings.PropertyInfoAccessorFactory::CreateInpcPropertyAccessor
  IL_01D7: newobj 0x0A0001E3  // ::.ctor
  IL_01DC: ldc.i4.0
  IL_01DD: callvirt 0x2B00002A  // Avalonia.Data.CompiledBindingPathBuilder::Property
  IL_01E2: callvirt 0x0A0001E5  // Avalonia.Data.CompiledBindingPathBuilder::Build
  IL_01E7: newobj 0x0A0001E6  // Avalonia.Markup.Xaml.MarkupExtensions.CompiledBindingExtension::.ctor
  IL_01EC: dup
  IL_01ED: pop
  IL_01EE: ldloc.0
  IL_01EF: ldloc.0
  IL_01F0: ldsfld 0x0A0001E0  // Avalonia.Controls.TextBlock::TextProperty
  IL_01F5: stfld 0x0A0001B9  // ::ProvideTargetProperty
  IL_01FA: callvirt 0x0A0001E7  // Avalonia.Markup.Xaml.MarkupExtensions.CompiledBindingExtension::ProvideValue
  IL_01FF: ldloc.0
  IL_0200: ldnull
  IL_0201: stfld 0x0A0001B9  // ::ProvideTargetProperty
  IL_0206: callvirt 0x0A000122  // Avalonia.AvaloniaObject::Bind
  IL_020B: pop
  IL_020C: dup
  IL_020D: ldc.i4 600
  IL_0212: callvirt 0x0A000134  // Avalonia.Controls.TextBlock::set_FontWeight
  IL_0217: dup
  IL_0218: call 0x0A0001CC  // Avalonia.Media.TextTrimming::get_CharacterEllipsis
  IL_021D: callvirt 0x0A0001CD  // Avalonia.Controls.TextBlock::set_TextTrimming
  IL_0222: dup
  IL_0223: ldc.r8 0x1.b800000000000p+6
  IL_022C: callvirt 0x0A0001E8  // Avalonia.Layout.Layoutable::set_MaxWidth
  IL_0231: ldc.i4.1
  IL_0232: callvirt 0x0A000153  // Avalonia.Layout.Layoutable::set_HorizontalAlignment
  IL_0237: ldloc.0
  IL_0238: callvirt 0x0A0001BB  // ::PopParent
  IL_023D: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_0242: dup
  IL_0243: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_0248: newobj 0x0A000132  // Avalonia.Controls.TextBlock::.ctor
  IL_024D: dup
  IL_024E: stloc.s 7
  IL_0250: dup
  IL_0251: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_0256: callvirt 0x0A000130  // ::Add
  IL_025B: pop
  IL_025C: ldloc.s 7
  IL_025E: dup
  IL_025F: stloc.3
  IL_0260: ldloc.0
  IL_0261: ldloc.3
  IL_0262: callvirt 0x0A0001B7  // ::PushParent
  IL_0267: ldloc.3
  IL_0268: dup
  IL_0269: ldsfld 0x0A0001E0  // Avalonia.Controls.TextBlock::TextProperty
  IL_026E: newobj 0x0A0001E1  // Avalonia.Data.CompiledBindingPathBuilder::.ctor
  IL_0273: call 0x06001B2F  // CompiledAvaloniaXaml.XamlIlHelpers::________________
  IL_0278: ldnull
  IL_0279: ldftn 0x0A0001E2  // Avalonia.Markup.Xaml.MarkupExtensions.CompiledBindings.PropertyInfoAccessorFactory::CreateInpcPropertyAccessor
  IL_027F: newobj 0x0A0001E3  // ::.ctor
  IL_0284: ldc.i4.0
  IL_0285: callvirt 0x2B00002A  // Avalonia.Data.CompiledBindingPathBuilder::Property
  IL_028A: callvirt 0x0A0001E5  // Avalonia.Data.CompiledBindingPathBuilder::Build
  IL_028F: newobj 0x0A0001E6  // Avalonia.Markup.Xaml.MarkupExtensions.CompiledBindingExtension::.ctor
  IL_0294: dup
  IL_0295: pop
  IL_0296: ldloc.0
  IL_0297: ldloc.0
  IL_0298: ldsfld 0x0A0001E0  // Avalonia.Controls.TextBlock::TextProperty
  IL_029D: stfld 0x0A0001B9  // ::ProvideTargetProperty
  IL_02A2: callvirt 0x0A0001E7  // Avalonia.Markup.Xaml.MarkupExtensions.CompiledBindingExtension::ProvideValue
  IL_02A7: ldloc.0
  IL_02A8: ldnull
  IL_02A9: stfld 0x0A0001B9  // ::ProvideTargetProperty
  IL_02AE: callvirt 0x0A000122  // Avalonia.AvaloniaObject::Bind
  IL_02B3: pop
  IL_02B4: dup
  IL_02B5: callvirt 0x0A000137  // Avalonia.StyledElement::get_Classes
  IL_02BA: ldstr 0x70001D0D  // "label"
  IL_02BF: callvirt 0x0A000138  // Avalonia.Controls.Classes::Add
  IL_02C4: dup
  IL_02C5: call 0x0A0001CC  // Avalonia.Media.TextTrimming::get_CharacterEllipsis
  IL_02CA: callvirt 0x0A0001CD  // Avalonia.Controls.TextBlock::set_TextTrimming
  IL_02CF: dup
  IL_02D0: ldc.r8 0x1.b800000000000p+6
  IL_02D9: callvirt 0x0A0001E8  // Avalonia.Layout.Layoutable::set_MaxWidth
  IL_02DE: ldc.i4.1
  IL_02DF: callvirt 0x0A000153  // Avalonia.Layout.Layoutable::set_HorizontalAlignment
  IL_02E4: ldloc.0
  IL_02E5: callvirt 0x0A0001BB  // ::PopParent
  IL_02EA: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_02EF: ldloc.0
  IL_02F0: callvirt 0x0A0001BB  // ::PopParent
  IL_02F5: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_02FA: dup
  IL_02FB: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_0300: newobj 0x0A000132  // Avalonia.Controls.TextBlock::.ctor
  IL_0305: dup
  IL_0306: stloc.s 8
  IL_0308: dup
  IL_0309: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_030E: callvirt 0x0A000130  // ::Add
  IL_0313: pop
  IL_0314: ldloc.s 8
  IL_0316: dup
  IL_0317: stloc.3
  IL_0318: ldloc.0
  IL_0319: ldloc.3
  IL_031A: callvirt 0x0A0001B7  // ::PushParent
  IL_031F: ldloc.3
  IL_0320: dup
  IL_0321: ldc.i4.2
  IL_0322: call 0x0A000146  // Avalonia.Controls.Grid::SetColumn
  IL_0327: dup
  IL_0328: ldsfld 0x0A0001E0  // Avalonia.Controls.TextBlock::TextProperty
  IL_032D: newobj 0x0A0001E1  // Avalonia.Data.CompiledBindingPathBuilder::.ctor
  IL_0332: call 0x06001B31  // CompiledAvaloniaXaml.XamlIlHelpers::___________________
  IL_0337: ldnull
  IL_0338: ldftn 0x0A0001E2  // Avalonia.Markup.Xaml.MarkupExtensions.CompiledBindings.PropertyInfoAccessorFactory::CreateInpcPropertyAccessor
  IL_033E: newobj 0x0A0001E3  // ::.ctor
  IL_0343: ldc.i4.0
  IL_0344: callvirt 0x2B00002A  // Avalonia.Data.CompiledBindingPathBuilder::Property
  IL_0349: callvirt 0x0A0001E5  // Avalonia.Data.CompiledBindingPathBuilder::Build
  IL_034E: newobj 0x0A0001E6  // Avalonia.Markup.Xaml.MarkupExtensions.CompiledBindingExtension::.ctor
  IL_0353: dup
  IL_0354: pop
  IL_0355: ldloc.0
  IL_0356: ldloc.0
  IL_0357: ldsfld 0x0A0001E0  // Avalonia.Controls.TextBlock::TextProperty
  IL_035C: stfld 0x0A0001B9  // ::ProvideTargetProperty
  IL_0361: callvirt 0x0A0001E7  // Avalonia.Markup.Xaml.MarkupExtensions.CompiledBindingExtension::ProvideValue
  IL_0366: ldloc.0
  IL_0367: ldnull
  IL_0368: stfld 0x0A0001B9  // ::ProvideTargetProperty
  IL_036D: callvirt 0x0A000122  // Avalonia.AvaloniaObject::Bind
  IL_0372: pop
  IL_0373: dup
  IL_0374: ldc.i4 600
  IL_0379: callvirt 0x0A000134  // Avalonia.Controls.TextBlock::set_FontWeight
  IL_037E: dup
  IL_037F: ldc.i4.2
  IL_0380: callvirt 0x0A0001C0  // Avalonia.Layout.Layoutable::set_VerticalAlignment
  IL_0385: dup
  IL_0386: ldc.r8 0x1.2000000000000p+6
  IL_038F: callvirt 0x0A0001E8  // Avalonia.Layout.Layoutable::set_MaxWidth
  IL_0394: call 0x0A0001CC  // Avalonia.Media.TextTrimming::get_CharacterEllipsis
  IL_0399: callvirt 0x0A0001CD  // Avalonia.Controls.TextBlock::set_TextTrimming
  IL_039E: ldloc.0
  IL_039F: callvirt 0x0A0001BB  // ::PopParent
  IL_03A4: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_03A9: ldloc.0
  IL_03AA: callvirt 0x0A0001BB  // ::PopParent
  IL_03AF: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_03B4: ret
.end

.method 0x06000136 ______::CreateContext
.header 0x3013 5 0x11000030
  IL_0000: ldarg.0
  IL_0001: ldc.i4.1
  IL_0002: newarr 0x01000001  // System.Object
  IL_0007: dup
  IL_0008: ldc.i4.0
  IL_0009: ldsfld 0x0400171B  // NamespaceInfo:/Views/DiceEditorWindow.axaml::Singleton
  IL_000E: castclass 0x01000001  // System.Object
  IL_0013: stelem.ref
  IL_0014: ldstr 0x70001C95  // "avares://RuinaModStudio/Views/DiceEditorWindow.axaml"
  IL_0019: newobj 0x0A0001B4  // ::.ctor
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
  IL_004A: castclass 0x02000017  // RuinaModStudio.Views.DiceEditorWindow
  IL_004F: stfld 0x0A0001B5  // ::RootObject
  IL_0054: ldloc.0
  IL_0055: ret
.end
