
.method 0x06000027 RuinaModStudio.StageReview.Forge::Get
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: callvirt 0x0A00002D  // System.Object::GetType
  IL_0006: ldarg.1
  IL_0007: ldc.i4.s 52
  IL_0009: callvirt 0x0A00002E  // System.Type::GetField
  IL_000E: dup
  IL_000F: brtrue.s IL_0015
  IL_0011: pop
  IL_0012: ldnull
  IL_0013: br.s IL_001B
  IL_0015: ldarg.0
  IL_0016: callvirt 0x0A00002F  // System.Reflection.FieldInfo::GetValue
  IL_001B: isinst 0x1B000012
  IL_0020: unbox.any 0x1B000012
  IL_0025: ret
.end

.method 0x06000028 RuinaModStudio.StageReview.Forge::Enabled
.header 0x2 8 0x0
  IL_0000: ldtoken 0x01000011  // RuinaModStudio.Views.MainWindow
  IL_0005: call 0x0A000126  // System.Type::GetTypeFromHandle
  IL_000A: ldstr 0x700008D1  // "EnabledFeature"
  IL_000F: ldc.i4.s 52
  IL_0011: call 0x0A000127  // System.Type::GetMethod
  IL_0016: ldarg.0
  IL_0017: ldc.i4.1
  IL_0018: newarr 0x01000007  // System.Object
  IL_001D: dup
  IL_001E: ldc.i4.0
  IL_001F: ldarg.1
  IL_0020: stelem.ref
  IL_0021: callvirt 0x0A000128  // System.Reflection.MethodBase::Invoke
  IL_0026: unbox.any 0x010000AB  // System.Boolean
  IL_002B: ret
.end

.method 0x06000029 RuinaModStudio.StageReview.Forge::Attach
.header 0x3013 6 0x1100000e
  IL_0000: newobj 0x06000134  // <>c__DisplayClass5_0::.ctor
  IL_0005: stloc.0
  IL_0006: ldloc.0
  IL_0007: ldarg.0
  IL_0008: stfld 0x040000DE  // <>c__DisplayClass5_0::w
  IL_000D: ldloc.0
  IL_000E: ldfld 0x040000DE  // <>c__DisplayClass5_0::w
  IL_0013: ldstr 0x700008EF  // "WorkspaceActions"
  IL_0018: call 0x2B000022  // RuinaModStudio.StageReview.Forge::Get
  IL_001D: stloc.1
  IL_001E: ldloc.1
  IL_001F: brtrue.s IL_0022
  IL_0021: ret
  IL_0022: ldloc.1
  IL_0023: callvirt 0x0A000031  // Avalonia.Controls.Panel::get_Children
  IL_0028: call 0x2B000003  // System.Linq.Enumerable::OfType
  IL_002D: ldsfld 0x040000AA  // <>c::<>9__5_0
  IL_0032: dup
  IL_0033: brtrue.s IL_004C
  IL_0035: pop
  IL_0036: ldsfld 0x040000A9  // <>c::<>9
  IL_003B: ldftn 0x06000108  // <>c::<Attach>b__5_0
  IL_0041: newobj 0x0A000033  // ::.ctor
  IL_0046: dup
  IL_0047: stsfld 0x040000AA  // <>c::<>9__5_0
  IL_004C: call 0x2B000004  // System.Linq.Enumerable::FirstOrDefault
  IL_0051: stloc.2
  IL_0052: ldloc.2
  IL_0053: brtrue IL_00EA
  IL_0058: newobj 0x0A000035  // Avalonia.Controls.Button::.ctor
  IL_005D: dup
  IL_005E: ldstr 0x70000911  // "BattleForge"
  IL_0063: callvirt 0x0A000036  // Avalonia.StyledElement::set_Name
  IL_0068: dup
  IL_0069: ldstr 0x70000929  // "战斗工坊"
  IL_006E: callvirt 0x0A000037  // Avalonia.Controls.ContentControl::set_Content
  IL_0073: dup
  IL_0074: ldc.r8 0x1.4000000000000p+3
  IL_007D: ldc.r8 0x1.8000000000000p+2
  IL_0086: newobj 0x0A00003A  // Avalonia.Thickness::.ctor
  IL_008B: callvirt 0x0A00003B  // Avalonia.Controls.Primitives.TemplatedControl::set_Padding
  IL_0090: dup
  IL_0091: ldc.r8 0x1.0000000000000p+1
  IL_009A: ldc.r8 0x0.0p+0
  IL_00A3: ldc.r8 0x1.0000000000000p+1
  IL_00AC: ldc.r8 0x1.0000000000000p+2
  IL_00B5: newobj 0x0A000038  // Avalonia.Thickness::.ctor
  IL_00BA: callvirt 0x0A000039  // Avalonia.Layout.Layoutable::set_Margin
  IL_00BF: stloc.2
  IL_00C0: ldloc.2
  IL_00C1: ldstr 0x70000933  // "配装、动作、跨幕推演、敌人 AI 与地图。可在功能管理中心分别关闭。"
  IL_00C6: call 0x0A00003C  // Avalonia.Controls.ToolTip::SetTip
  IL_00CB: ldloc.2
  IL_00CC: ldloc.0
  IL_00CD: ldftn 0x06000135  // <>c__DisplayClass5_0::<Attach>b__1
  IL_00D3: newobj 0x0A00003D  // ::.ctor
  IL_00D8: callvirt 0x0A00003E  // Avalonia.Controls.Button::add_Click
  IL_00DD: ldloc.1
  IL_00DE: callvirt 0x0A000031  // Avalonia.Controls.Panel::get_Children
  IL_00E3: ldc.i4.0
  IL_00E4: ldloc.2
  IL_00E5: callvirt 0x0A000129  // ::Insert
  IL_00EA: ldloc.2
  IL_00EB: ldsfld 0x04000019  // RuinaModStudio.StageReview.Forge::Keys
  IL_00F0: ldloc.0
  IL_00F1: ldftn 0x06000137  // <>c__DisplayClass5_0::<Attach>b__2
  IL_00F7: newobj 0x0A00006A  // ::.ctor
  IL_00FC: call 0x2B000023  // System.Linq.Enumerable::Any
  IL_0101: callvirt 0x0A000040  // Avalonia.Visual::set_IsVisible
  IL_0106: ret
.end

.method 0x0600002A RuinaModStudio.StageReview.Forge::B
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x0A00008A  // Avalonia.Media.Color::Parse
  IL_0006: ldc.r8 0x1.0000000000000p+0
  IL_000F: newobj 0x0A00008B  // Avalonia.Media.SolidColorBrush::.ctor
  IL_0014: ret
.end

.method 0x0600002B RuinaModStudio.StageReview.Forge::Label
.header 0x2 8 0x0
  IL_0000: newobj 0x0A00008C  // Avalonia.Controls.TextBlock::.ctor
  IL_0005: dup
  IL_0006: ldarg.0
  IL_0007: callvirt 0x0A00008D  // Avalonia.Controls.TextBlock::set_Text
  IL_000C: dup
  IL_000D: ldarg.1
  IL_000E: callvirt 0x0A00008E  // Avalonia.Controls.TextBlock::set_FontSize
  IL_0013: dup
  IL_0014: ldarg.2
  IL_0015: call 0x0600002A  // RuinaModStudio.StageReview.Forge::B
  IL_001A: callvirt 0x0A00008F  // Avalonia.Controls.TextBlock::set_Foreground
  IL_001F: dup
  IL_0020: ldc.i4.1
  IL_0021: callvirt 0x0A000090  // Avalonia.Controls.TextBlock::set_TextWrapping
  IL_0026: dup
  IL_0027: ldc.i4.2
  IL_0028: callvirt 0x0A000091  // Avalonia.Layout.Layoutable::set_VerticalAlignment
  IL_002D: ret
.end

.method 0x0600002C RuinaModStudio.StageReview.Forge::Column
.header 0x3013 3 0x1100000f
  IL_0000: newobj 0x0A00012B  // Avalonia.Controls.StackPanel::.ctor
  IL_0005: dup
  IL_0006: ldc.r8 0x1.4000000000000p+3
  IL_000F: callvirt 0x0A00012C  // Avalonia.Controls.StackPanel::set_Spacing
  IL_0014: stloc.0
  IL_0015: ldarg.0
  IL_0016: stloc.1
  IL_0017: ldc.i4.0
  IL_0018: stloc.2
  IL_0019: br.s IL_002F
  IL_001B: ldloc.1
  IL_001C: ldloc.2
  IL_001D: ldelem.ref
  IL_001E: stloc.3
  IL_001F: ldloc.0
  IL_0020: callvirt 0x0A000031  // Avalonia.Controls.Panel::get_Children
  IL_0025: ldloc.3
  IL_0026: callvirt 0x0A00003F  // ::Add
  IL_002B: ldloc.2
  IL_002C: ldc.i4.1
  IL_002D: add
  IL_002E: stloc.2
  IL_002F: ldloc.2
  IL_0030: ldloc.1
  IL_0031: ldlen
  IL_0032: conv.i4
  IL_0033: blt.s IL_001B
  IL_0035: ldloc.0
  IL_0036: ret
.end

.method 0x0600002D RuinaModStudio.StageReview.Forge::Row
.header 0x3013 5 0x11000010
  IL_0000: newobj 0x0A00012D  // Avalonia.Controls.WrapPanel::.ctor
  IL_0005: stloc.0
  IL_0006: ldarg.0
  IL_0007: stloc.1
  IL_0008: ldc.i4.0
  IL_0009: stloc.2
  IL_000A: br.s IL_004F
  IL_000C: ldloc.1
  IL_000D: ldloc.2
  IL_000E: ldelem.ref
  IL_000F: stloc.3
  IL_0010: ldloc.3
  IL_0011: ldc.r8 0x0.0p+0
  IL_001A: ldc.r8 0x0.0p+0
  IL_0023: ldc.r8 0x1.c000000000000p+2
  IL_002C: ldc.r8 0x1.4000000000000p+2
  IL_0035: newobj 0x0A000038  // Avalonia.Thickness::.ctor
  IL_003A: callvirt 0x0A000039  // Avalonia.Layout.Layoutable::set_Margin
  IL_003F: ldloc.0
  IL_0040: callvirt 0x0A000031  // Avalonia.Controls.Panel::get_Children
  IL_0045: ldloc.3
  IL_0046: callvirt 0x0A00003F  // ::Add
  IL_004B: ldloc.2
  IL_004C: ldc.i4.1
  IL_004D: add
  IL_004E: stloc.2
  IL_004F: ldloc.2
  IL_0050: ldloc.1
  IL_0051: ldlen
  IL_0052: conv.i4
  IL_0053: blt.s IL_000C
  IL_0055: ldloc.0
  IL_0056: ret
.end

.method 0x0600002E RuinaModStudio.StageReview.Forge::Card
.header 0x3013 3 0x0
  IL_0000: newobj 0x0A0000B9  // Avalonia.Controls.Border::.ctor
  IL_0005: dup
  IL_0006: ldc.r8 0x1.c000000000000p+2
  IL_000F: newobj 0x0A0000BB  // Avalonia.CornerRadius::.ctor
  IL_0014: callvirt 0x0A0000BC  // Avalonia.Controls.Border::set_CornerRadius
  IL_0019: dup
  IL_001A: ldstr 0x70000979  // "#282E39"
  IL_001F: call 0x0600002A  // RuinaModStudio.StageReview.Forge::B
  IL_0024: callvirt 0x0A0000BA  // Avalonia.Controls.Border::set_Background
  IL_0029: dup
  IL_002A: ldc.r8 0x1.a000000000000p+3
  IL_0033: newobj 0x0A00012E  // Avalonia.Thickness::.ctor
  IL_0038: callvirt 0x0A00012F  // Avalonia.Controls.Decorator::set_Padding
  IL_003D: dup
  IL_003E: ldarg.0
  IL_003F: call 0x0600002C  // RuinaModStudio.StageReview.Forge::Column
  IL_0044: callvirt 0x0A0000C0  // Avalonia.Controls.Decorator::set_Child
  IL_0049: ret
.end

.method 0x0600002F RuinaModStudio.StageReview.Forge::Txt
.header 0x3013 4 0x0
  IL_0000: newobj 0x0A000130  // Avalonia.Controls.TextBox::.ctor
  IL_0005: dup
  IL_0006: ldarg.0
  IL_0007: callvirt 0x0A000131  // Avalonia.Controls.TextBox::set_Text
  IL_000C: dup
  IL_000D: ldarg.1
  IL_000E: ldc.i4.0
  IL_000F: bgt.s IL_001C
  IL_0011: ldc.r8 -nan
  IL_001A: br.s IL_001E
  IL_001C: ldarg.1
  IL_001D: conv.r8
  IL_001E: callvirt 0x0A0000A2  // Avalonia.Layout.Layoutable::set_Width
  IL_0023: dup
  IL_0024: ldarg.2
  IL_0025: callvirt 0x0A000132  // Avalonia.Controls.TextBox::set_AcceptsReturn
  IL_002A: dup
  IL_002B: ldarg.2
  IL_002C: brtrue.s IL_0032
  IL_002E: ldc.i4.s 31
  IL_0030: br.s IL_0034
  IL_0032: ldc.i4.s 65
  IL_0034: conv.r8
  IL_0035: callvirt 0x0A0000B0  // Avalonia.Layout.Layoutable::set_MinHeight
  IL_003A: dup
  IL_003B: ldarg.2
  IL_003C: brtrue.s IL_0041
  IL_003E: ldc.i4.0
  IL_003F: br.s IL_0042
  IL_0041: ldc.i4.1
  IL_0042: callvirt 0x0A000133  // Avalonia.Controls.TextBox::set_TextWrapping
  IL_0047: dup
  IL_0048: ldc.i4.2
  IL_0049: callvirt 0x0A000134  // Avalonia.Controls.TextBox::set_VerticalContentAlignment
  IL_004E: ret
.end

.method 0x06000030 RuinaModStudio.StageReview.Forge::Combo
.header 0x2 8 0x0
  IL_0000: newobj 0x0A00009F  // Avalonia.Controls.ComboBox::.ctor
  IL_0005: dup
  IL_0006: ldarg.0
  IL_0007: callvirt 0x0A0000A0  // Avalonia.Controls.ItemsControl::set_ItemsSource
  IL_000C: dup
  IL_000D: ldarg.2
  IL_000E: conv.r8
  IL_000F: callvirt 0x0A0000A2  // Avalonia.Layout.Layoutable::set_Width
  IL_0014: dup
  IL_0015: ldarg.0
  IL_0016: ldlen
  IL_0017: brfalse.s IL_0027
  IL_0019: ldarg.1
  IL_001A: ldc.i4.0
  IL_001B: ldarg.0
  IL_001C: ldlen
  IL_001D: conv.i4
  IL_001E: ldc.i4.1
  IL_001F: sub
  IL_0020: call 0x0A0000CB  // System.Math::Clamp
  IL_0025: br.s IL_0028
  IL_0027: ldc.i4.m1
  IL_0028: callvirt 0x0A0000A1  // Avalonia.Controls.Primitives.SelectingItemsControl::set_SelectedIndex
  IL_002D: ret
.end

.method 0x06000031 RuinaModStudio.StageReview.Forge::Value
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: callvirt 0x0A000135  // Avalonia.Controls.TextBox::get_Text
  IL_0006: dup
  IL_0007: brtrue.s IL_000D
  IL_0009: pop
  IL_000A: ldnull
  IL_000B: br.s IL_0012
  IL_000D: call 0x0A00005B  // System.String::Trim
  IL_0012: dup
  IL_0013: brtrue.s IL_001B
  IL_0015: pop
  IL_0016: ldstr 0x7000015F  // ""
  IL_001B: ret
.end

.method 0x06000032 RuinaModStudio.StageReview.Forge::Num
.header 0x3013 3 0x11000011
  IL_0000: ldarg.0
  IL_0001: call 0x06000031  // RuinaModStudio.StageReview.Forge::Value
  IL_0006: ldloca.s 0
  IL_0008: call 0x0A000136  // System.Int32::TryParse
  IL_000D: brfalse.s IL_0017
  IL_000F: ldloc.0
  IL_0010: ldarg.1
  IL_0011: blt.s IL_0017
  IL_0013: ldloc.0
  IL_0014: ldarg.2
  IL_0015: ble.s IL_007B
  IL_0017: ldloca.s 1
  IL_0019: ldc.i4.s 14
  IL_001B: ldc.i4.3
  IL_001C: call 0x0A00007C  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::.ctor
  IL_0021: ldloca.s 1
  IL_0023: ldstr 0x70000989  // "“"
  IL_0028: call 0x0A00007D  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_002D: ldloca.s 1
  IL_002F: ldarg.0
  IL_0030: call 0x06000031  // RuinaModStudio.StageReview.Forge::Value
  IL_0035: call 0x0A00007E  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_003A: ldloca.s 1
  IL_003C: ldstr 0x7000098D  // "” 应是 "
  IL_0041: call 0x0A00007D  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_0046: ldloca.s 1
  IL_0048: ldarg.1
  IL_0049: call 0x2B000017  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_004E: ldloca.s 1
  IL_0050: ldstr 0x70000999  // " 到 "
  IL_0055: call 0x0A00007D  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_005A: ldloca.s 1
  IL_005C: ldarg.2
  IL_005D: call 0x2B000017  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_0062: ldloca.s 1
  IL_0064: ldstr 0x700009A1  // " 的整数。"
  IL_0069: call 0x0A00007D  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_006E: ldloca.s 1
  IL_0070: call 0x0A000080  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::ToStringAndClear
  IL_0075: newobj 0x0A000137  // System.Exception::.ctor
  IL_007A: throw
  IL_007B: ldloc.0
  IL_007C: ret
.end

.method 0x06000033 RuinaModStudio.StageReview.Forge::Decimal
.header 0x3013 4 0x11000012
  IL_0000: ldarg.0
  IL_0001: call 0x06000031  // RuinaModStudio.StageReview.Forge::Value
  IL_0006: ldc.i4 167
  IL_000B: call 0x0A000138  // System.Globalization.CultureInfo::get_InvariantCulture
  IL_0010: ldloca.s 0
  IL_0012: call 0x0A000139  // System.Double::TryParse
  IL_0017: brfalse.s IL_0029
  IL_0019: ldloc.0
  IL_001A: call 0x0A00013A  // System.Double::IsFinite
  IL_001F: brfalse.s IL_0029
  IL_0021: ldloc.0
  IL_0022: ldarg.1
  IL_0023: blt.s IL_0029
  IL_0025: ldloc.0
  IL_0026: ldarg.2
  IL_0027: ble.un.s IL_0074
  IL_0029: ldloca.s 1
  IL_002B: ldc.i4.s 15
  IL_002D: ldc.i4.2
  IL_002E: call 0x0A00007C  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::.ctor
  IL_0033: ldloca.s 1
  IL_0035: ldstr 0x700009AD  // "请输入 "
  IL_003A: call 0x0A00007D  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_003F: ldloca.s 1
  IL_0041: ldarg.1
  IL_0042: call 0x2B000024  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_0047: ldloca.s 1
  IL_0049: ldstr 0x700009B7  // " 至 "
  IL_004E: call 0x0A00007D  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_0053: ldloca.s 1
  IL_0055: ldarg.2
  IL_0056: call 0x2B000024  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_005B: ldloca.s 1
  IL_005D: ldstr 0x700009BF  // "，小数点用 . "
  IL_0062: call 0x0A00007D  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_0067: ldloca.s 1
  IL_0069: call 0x0A000080  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::ToStringAndClear
  IL_006E: newobj 0x0A000137  // System.Exception::.ctor
  IL_0073: throw
  IL_0074: ldloc.0
  IL_0075: ret
.end

.method 0x06000034 RuinaModStudio.StageReview.Forge::N
.header 0x2 8 0x0
  IL_0000: ldarga.s 0
  IL_0002: ldstr 0x700009D1  // "0.###"
  IL_0007: call 0x0A000138  // System.Globalization.CultureInfo::get_InvariantCulture
  IL_000C: call 0x0A00013B  // System.Double::ToString
  IL_0011: ret
.end

.method 0x06000035 RuinaModStudio.StageReview.Forge::Box
.header 0x2 8 0x0
  IL_0000: ldc.i4.2
  IL_0001: newarr 0x01000038  // Avalonia.Controls.Control
  IL_0006: dup
  IL_0007: ldc.i4.0
  IL_0008: ldarg.0
  IL_0009: ldc.r8 0x1.8000000000000p+3
  IL_0012: ldstr 0x700009DD  // "#BABFCC"
  IL_0017: call 0x0600002B  // RuinaModStudio.StageReview.Forge::Label
  IL_001C: stelem.ref
  IL_001D: dup
  IL_001E: ldc.i4.1
  IL_001F: ldarg.1
  IL_0020: stelem.ref
  IL_0021: call 0x0600002C  // RuinaModStudio.StageReview.Forge::Column
  IL_0026: ret
.end

.method 0x06000036 RuinaModStudio.StageReview.Forge::Put
.header 0x3013 2 0x11000013
  IL_0000: ldarg.1
  IL_0001: stloc.0
  IL_0002: ldc.i4.0
  IL_0003: stloc.1
  IL_0004: br.s IL_001A
  IL_0006: ldloc.0
  IL_0007: ldloc.1
  IL_0008: ldelem.ref
  IL_0009: stloc.2
  IL_000A: ldarg.0
  IL_000B: callvirt 0x0A000031  // Avalonia.Controls.Panel::get_Children
  IL_0010: ldloc.2
  IL_0011: callvirt 0x0A00003F  // ::Add
  IL_0016: ldloc.1
  IL_0017: ldc.i4.1
  IL_0018: add
  IL_0019: stloc.1
  IL_001A: ldloc.1
  IL_001B: ldloc.0
  IL_001C: ldlen
  IL_001D: conv.i4
  IL_001E: blt.s IL_0006
  IL_0020: ret
.end

.method 0x06000037 RuinaModStudio.StageReview.Forge::Pick
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: callvirt 0x0A00013C  // Avalonia.Controls.Primitives.SelectingItemsControl::get_SelectedItem
  IL_0006: dup
  IL_0007: brtrue.s IL_000D
  IL_0009: pop
  IL_000A: ldnull
  IL_000B: br.s IL_0012
  IL_000D: callvirt 0x0A000021  // System.Object::ToString
  IL_0012: dup
  IL_0013: brtrue.s IL_001B
  IL_0015: pop
  IL_0016: ldstr 0x7000015F  // ""
  IL_001B: ret
.end

.method 0x06000038 RuinaModStudio.StageReview.Forge::Safe
.header 0x301b 3 0x11000014
  IL_0000: ldarg.1
  IL_0001: callvirt 0x0A00013D  // System.Action::Invoke
  IL_0006: leave.s IL_0031
  IL_0008: stloc.0
  IL_0009: ldarg.0
  IL_000A: call 0x0600003C  // RuinaModStudio.StageReview.Forge::Stop
  IL_000F: ldarg.0
  IL_0010: ldfld 0x0400001F  // RuinaModStudio.StageReview.Forge::status
  IL_0015: ldstr 0x700009ED  // "未完成  ·  "
  IL_001A: ldloc.0
  IL_001B: callvirt 0x0A00013E  // System.Exception::GetBaseException
  IL_0020: callvirt 0x0A000087  // System.Exception::get_Message
  IL_0025: call 0x0A000088  // System.String::Concat
  IL_002A: callvirt 0x0A00008D  // Avalonia.Controls.TextBlock::set_Text
  IL_002F: leave.s IL_0031
  IL_0031: ret
.eh.small 0 0 8 8 41 16777252
.end

.method 0x06000039 RuinaModStudio.StageReview.Forge::Btn
.header 0x3013 4 0x11000015
  IL_0000: newobj 0x06000121  // <>c__DisplayClass35_0::.ctor
  IL_0005: stloc.0
  IL_0006: ldloc.0
  IL_0007: ldarg.0
  IL_0008: stfld 0x040000C3  // <>c__DisplayClass35_0::<>4__this
  IL_000D: ldloc.0
  IL_000E: ldarg.2
  IL_000F: stfld 0x040000C4  // <>c__DisplayClass35_0::action
  IL_0014: newobj 0x0A000035  // Avalonia.Controls.Button::.ctor
  IL_0019: dup
  IL_001A: ldarg.1
  IL_001B: callvirt 0x0A000037  // Avalonia.Controls.ContentControl::set_Content
  IL_0020: dup
  IL_0021: ldarg.3
  IL_0022: callvirt 0x0A000036  // Avalonia.StyledElement::set_Name
  IL_0027: dup
  IL_0028: ldc.r8 0x1.8000000000000p+3
  IL_0031: ldc.r8 0x1.c000000000000p+2
  IL_003A: newobj 0x0A00003A  // Avalonia.Thickness::.ctor
  IL_003F: callvirt 0x0A00003B  // Avalonia.Controls.Primitives.TemplatedControl::set_Padding
  IL_0044: dup
  IL_0045: ldc.i4.2
  IL_0046: callvirt 0x0A00013F  // Avalonia.Controls.ContentControl::set_HorizontalContentAlignment
  IL_004B: dup
  IL_004C: ldloc.0
  IL_004D: ldftn 0x06000122  // <>c__DisplayClass35_0::<Btn>b__0
  IL_0053: newobj 0x0A00003D  // ::.ctor
  IL_0058: callvirt 0x0A00003E  // Avalonia.Controls.Button::add_Click
  IL_005D: ret
.end

.method 0x0600003A RuinaModStudio.StageReview.Forge::Scroll
.header 0x2 8 0x0
  IL_0000: newobj 0x0A000140  // Avalonia.Controls.ScrollViewer::.ctor
  IL_0005: dup
  IL_0006: ldarg.0
  IL_0007: callvirt 0x0A000037  // Avalonia.Controls.ContentControl::set_Content
  IL_000C: dup
  IL_000D: ldc.i4.0
  IL_000E: callvirt 0x0A000141  // Avalonia.Controls.ScrollViewer::set_HorizontalScrollBarVisibility
  IL_0013: ret
.end

.method 0x0600003B RuinaModStudio.StageReview.Forge::.ctor
.header 0x3013 7 0x11000016
  IL_0000: ldarg.0
  IL_0001: ldstr 0x700009FF  // "草稿与导出在软件目录的 RuinaData 内，独立于游戏运行包。"
  IL_0006: ldc.r8 0x1.a000000000000p+3
  IL_000F: ldstr 0x70000A43  // "#e8c38b"
  IL_0014: call 0x0600002B  // RuinaModStudio.StageReview.Forge::Label
  IL_0019: stfld 0x0400001F  // RuinaModStudio.StageReview.Forge::status
  IL_001E: ldarg.0
  IL_001F: call 0x2B000025  // System.Array::Empty
  IL_0024: call 0x0600002C  // RuinaModStudio.StageReview.Forge::Column
  IL_0029: stfld 0x04000020  // RuinaModStudio.StageReview.Forge::left
  IL_002E: ldarg.0
  IL_002F: call 0x2B000025  // System.Array::Empty
  IL_0034: call 0x0600002C  // RuinaModStudio.StageReview.Forge::Column
  IL_0039: stfld 0x04000021  // RuinaModStudio.StageReview.Forge::right
  IL_003E: ldarg.0
  IL_003F: newobj 0x0A000143  // ::.ctor
  IL_0044: stfld 0x04000022  // RuinaModStudio.StageReview.Forge::pics
  IL_0049: ldarg.0
  IL_004A: newobj 0x0A000144  // Avalonia.Threading.DispatcherTimer::.ctor
  IL_004F: dup
  IL_0050: ldc.i4.s 33
  IL_0052: conv.i8
  IL_0053: call 0x0A000145  // System.TimeSpan::FromMilliseconds
  IL_0058: callvirt 0x0A000146  // Avalonia.Threading.DispatcherTimer::set_Interval
  IL_005D: stfld 0x04000023  // RuinaModStudio.StageReview.Forge::timer
  IL_0062: ldarg.0
  IL_0063: newobj 0x0A000147  // ::.ctor
  IL_0068: stfld 0x04000024  // RuinaModStudio.StageReview.Forge::tabs
  IL_006D: ldarg.0
  IL_006E: ldstr 0x7000015F  // ""
  IL_0073: stfld 0x04000025  // RuinaModStudio.StageReview.Forge::store
  IL_0078: ldarg.0
  IL_0079: ldc.i4.m1
  IL_007A: stfld 0x04000026  // RuinaModStudio.StageReview.Forge::page
  IL_007F: ldarg.0
  IL_0080: call 0x0A0000AA  // Avalonia.Controls.Window::.ctor
  IL_0085: ldarg.0
  IL_0086: ldarg.1
  IL_0087: stfld 0x0400001C  // RuinaModStudio.StageReview.Forge::owner
  IL_008C: ldarg.0
  IL_008D: ldarg.2
  IL_008E: stfld 0x0400001D  // RuinaModStudio.StageReview.Forge::project
  IL_0093: ldarg.0
  IL_0094: ldarg.0
  IL_0095: ldfld 0x0400001C  // RuinaModStudio.StageReview.Forge::owner
  IL_009A: ldstr 0x700000B3  // "_service"
  IL_009F: call 0x2B000026  // RuinaModStudio.StageReview.Forge::Get
  IL_00A4: stfld 0x0400001E  // RuinaModStudio.StageReview.Forge::svc
  IL_00A9: ldarg.0
  IL_00AA: call 0x0A000148  // System.AppContext::get_BaseDirectory
  IL_00AF: ldstr 0x70000A53  // "RuinaData"
  IL_00B4: ldstr 0x70000911  // "BattleForge"
  IL_00B9: call 0x0A000149  // System.Text.Encoding::get_UTF8
  IL_00BE: ldarg.0
  IL_00BF: ldfld 0x0400001D  // RuinaModStudio.StageReview.Forge::project
  IL_00C4: callvirt 0x0A00005E  // RuinaModStudio.Models.ModProject::get_RootPath
  IL_00C9: call 0x0A000046  // System.IO.Path::GetFullPath
  IL_00CE: callvirt 0x0A00014A  // System.String::ToUpperInvariant
  IL_00D3: callvirt 0x0A00014B  // System.Text.Encoding::GetBytes
  IL_00D8: call 0x0A00014C  // System.Security.Cryptography.SHA256::HashData
  IL_00DD: call 0x0A00014D  // System.Convert::ToHexString
  IL_00E2: ldc.i4.0
  IL_00E3: ldc.i4.s 16
  IL_00E5: callvirt 0x0A00014E  // System.String::Substring
  IL_00EA: call 0x0A00014F  // System.IO.Path::Combine
  IL_00EF: stfld 0x04000025  // RuinaModStudio.StageReview.Forge::store
  IL_00F4: ldarg.0
  IL_00F5: ldc.r8 0x1.1800000000000p+10
  IL_00FE: call 0x0A0000A2  // Avalonia.Layout.Layoutable::set_Width
  IL_0103: ldarg.0
  IL_0104: ldc.r8 0x1.8b00000000000p+9
  IL_010D: call 0x0A000099  // Avalonia.Layout.Layoutable::set_Height
  IL_0112: ldarg.0
  IL_0113: ldc.r8 0x1.ae00000000000p+9
  IL_011C: call 0x0A0000A7  // Avalonia.Layout.Layoutable::set_MinWidth
  IL_0121: ldarg.0
  IL_0122: ldc.r8 0x1.1d00000000000p+9
  IL_012B: call 0x0A0000B0  // Avalonia.Layout.Layoutable::set_MinHeight
  IL_0130: ldarg.0
  IL_0131: ldstr 0x70000A67  // "战斗工坊    ·    "
  IL_0136: ldarg.2
  IL_0137: callvirt 0x0A000150  // RuinaModStudio.Models.ModProject::get_Title
  IL_013C: ldstr 0x70000A83  // "    /    Ruina Mod Studio V1.0"
  IL_0141: call 0x0A000119  // System.String::Concat
  IL_0146: call 0x0A0000AF  // Avalonia.Controls.Window::set_Title
  IL_014B: ldarg.0
  IL_014C: ldstr 0x70000AC1  // "#151922"
  IL_0151: call 0x0600002A  // RuinaModStudio.StageReview.Forge::B
  IL_0156: call 0x0A0000B2  // Avalonia.Controls.Primitives.TemplatedControl::set_Background
  IL_015B: ldarg.0
  IL_015C: ldstr 0x70000AD1  // "#EBE8DF"
  IL_0161: call 0x0600002A  // RuinaModStudio.StageReview.Forge::B
  IL_0166: call 0x0A0000B3  // Avalonia.Controls.Primitives.TemplatedControl::set_Foreground
  IL_016B: ldarg.0
  IL_016C: ldc.i4.2
  IL_016D: call 0x0A0000B1  // Avalonia.Controls.Window::set_WindowStartupLocation
  IL_0172: newobj 0x0A0000B4  // Avalonia.Controls.Grid::.ctor
  IL_0177: dup
  IL_0178: ldstr 0x70000525  // "Auto,*,Auto"
  IL_017D: newobj 0x0A0000B5  // Avalonia.Controls.RowDefinitions::.ctor
  IL_0182: callvirt 0x0A0000B6  // Avalonia.Controls.Grid::set_RowDefinitions
  IL_0187: dup
  IL_0188: ldc.r8 0x1.2000000000000p+4
  IL_0191: newobj 0x0A00012E  // Avalonia.Thickness::.ctor
  IL_0196: callvirt 0x0A000039  // Avalonia.Layout.Layoutable::set_Margin
  IL_019B: stloc.0
  IL_019C: ldc.i4.1
  IL_019D: newarr 0x01000038  // Avalonia.Controls.Control
  IL_01A2: dup
  IL_01A3: ldc.i4.0
  IL_01A4: ldstr 0x70000AE1  // "战斗工坊    "
  IL_01A9: ldc.r8 0x1.4000000000000p+4
  IL_01B2: ldstr 0x70000AF3  // "#E8C78B"
  IL_01B7: call 0x0600002B  // RuinaModStudio.StageReview.Forge::Label
  IL_01BC: stelem.ref
  IL_01BD: call 0x0600002D  // RuinaModStudio.StageReview.Forge::Row
  IL_01C2: stloc.1
  IL_01C3: ldc.i4.0
  IL_01C4: stloc.s 6
  IL_01C6: br IL_0272
  IL_01CB: newobj 0x06000123  // <>c__DisplayClass37_0::.ctor
  IL_01D0: stloc.s 7
  IL_01D2: ldloc.s 7
  IL_01D4: ldarg.0
  IL_01D5: stfld 0x040000C6  // <>c__DisplayClass37_0::<>4__this
  IL_01DA: ldloc.s 7
  IL_01DC: ldloc.s 6
  IL_01DE: stfld 0x040000C5  // <>c__DisplayClass37_0::ix
  IL_01E3: ldarg.0
  IL_01E4: ldsfld 0x0400001A  // RuinaModStudio.StageReview.Forge::Names
  IL_01E9: ldloc.s 7
  IL_01EB: ldfld 0x040000C5  // <>c__DisplayClass37_0::ix
  IL_01F0: ldelem.ref
  IL_01F1: ldloc.s 7
  IL_01F3: ldftn 0x06000124  // <>c__DisplayClass37_0::<.ctor>b__4
  IL_01F9: newobj 0x0A000151  // System.Action::.ctor
  IL_01FE: ldsfld 0x04000019  // RuinaModStudio.StageReview.Forge::Keys
  IL_0203: ldloc.s 7
  IL_0205: ldfld 0x040000C5  // <>c__DisplayClass37_0::ix
  IL_020A: ldelem.ref
  IL_020B: call 0x06000039  // RuinaModStudio.StageReview.Forge::Btn
  IL_0210: stloc.s 8
  IL_0212: ldarg.0
  IL_0213: ldfld 0x04000024  // RuinaModStudio.StageReview.Forge::tabs
  IL_0218: ldloc.s 8
  IL_021A: callvirt 0x0A000152  // ::Add
  IL_021F: ldloc.s 8
  IL_0221: ldarg.3
  IL_0222: ldloc.s 7
  IL_0224: ldfld 0x040000C5  // <>c__DisplayClass37_0::ix
  IL_0229: ldelem.u1
  IL_022A: callvirt 0x0A000040  // Avalonia.Visual::set_IsVisible
  IL_022F: ldloc.s 8
  IL_0231: ldc.r8 0x0.0p+0
  IL_023A: ldc.r8 0x0.0p+0
  IL_0243: ldc.r8 0x1.8000000000000p+2
  IL_024C: ldc.r8 0x1.4000000000000p+2
  IL_0255: newobj 0x0A000038  // Avalonia.Thickness::.ctor
  IL_025A: callvirt 0x0A000039  // Avalonia.Layout.Layoutable::set_Margin
  IL_025F: ldloc.1
  IL_0260: callvirt 0x0A000031  // Avalonia.Controls.Panel::get_Children
  IL_0265: ldloc.s 8
  IL_0267: callvirt 0x0A00003F  // ::Add
  IL_026C: ldloc.s 6
  IL_026E: ldc.i4.1
  IL_026F: add
  IL_0270: stloc.s 6
  IL_0272: ldloc.s 6
  IL_0274: ldsfld 0x0400001A  // RuinaModStudio.StageReview.Forge::Names
  IL_0279: ldlen
  IL_027A: conv.i4
  IL_027B: blt IL_01CB
  IL_0280: newobj 0x0A0000B4  // Avalonia.Controls.Grid::.ctor
  IL_0285: dup
  IL_0286: ldstr 0x70000B03  // "48*,14,52*"
  IL_028B: newobj 0x0A0000B7  // Avalonia.Controls.ColumnDefinitions::.ctor
  IL_0290: callvirt 0x0A0000B8  // Avalonia.Controls.Grid::set_ColumnDefinitions
  IL_0295: dup
  IL_0296: ldc.r8 0x0.0p+0
  IL_029F: ldc.r8 0x1.4000000000000p+3
  IL_02A8: newobj 0x0A00003A  // Avalonia.Thickness::.ctor
  IL_02AD: callvirt 0x0A000039  // Avalonia.Layout.Layoutable::set_Margin
  IL_02B2: stloc.2
  IL_02B3: ldarg.0
  IL_02B4: ldfld 0x04000021  // RuinaModStudio.StageReview.Forge::right
  IL_02B9: call 0x0600003A  // RuinaModStudio.StageReview.Forge::Scroll
  IL_02BE: stloc.3
  IL_02BF: ldloc.3
  IL_02C0: ldc.i4.2
  IL_02C1: call 0x0A000095  // Avalonia.Controls.Grid::SetColumn
  IL_02C6: ldloc.2
  IL_02C7: ldc.i4.2
  IL_02C8: newarr 0x01000038  // Avalonia.Controls.Control
  IL_02CD: dup
  IL_02CE: ldc.i4.0
  IL_02CF: ldarg.0
  IL_02D0: ldfld 0x04000020  // RuinaModStudio.StageReview.Forge::left
  IL_02D5: call 0x0600003A  // RuinaModStudio.StageReview.Forge::Scroll
  IL_02DA: stelem.ref
  IL_02DB: dup
  IL_02DC: ldc.i4.1
  IL_02DD: ldloc.3
  IL_02DE: stelem.ref
  IL_02DF: call 0x06000036  // RuinaModStudio.StageReview.Forge::Put
  IL_02E4: newobj 0x0A0000B4  // Avalonia.Controls.Grid::.ctor
  IL_02E9: dup
  IL_02EA: ldstr 0x70000B19  // "*,Auto"
  IL_02EF: newobj 0x0A0000B7  // Avalonia.Controls.ColumnDefinitions::.ctor
  IL_02F4: callvirt 0x0A0000B8  // Avalonia.Controls.Grid::set_ColumnDefinitions
  IL_02F9: stloc.s 4
  IL_02FB: ldarg.0
  IL_02FC: ldstr 0x70000B27  // "保存当前方案"
  IL_0301: ldarg.0
  IL_0302: ldftn 0x0600005D  // RuinaModStudio.StageReview.Forge::<.ctor>b__37_0
  IL_0308: newobj 0x0A000151  // System.Action::.ctor
  IL_030D: ldstr 0x70000B35  // "SavePlan"
  IL_0312: call 0x06000039  // RuinaModStudio.StageReview.Forge::Btn
  IL_0317: stloc.s 5
  IL_0319: ldarg.0
  IL_031A: ldfld 0x04000024  // RuinaModStudio.StageReview.Forge::tabs
  IL_031F: ldloc.s 5
  IL_0321: callvirt 0x0A000152  // ::Add
  IL_0326: ldloc.s 5
  IL_0328: ldc.i4.1
  IL_0329: call 0x0A000095  // Avalonia.Controls.Grid::SetColumn
  IL_032E: ldloc.s 4
  IL_0330: ldc.i4.2
  IL_0331: newarr 0x01000038  // Avalonia.Controls.Control
  IL_0336: dup
  IL_0337: ldc.i4.0
  IL_0338: ldarg.0
  IL_0339: ldfld 0x0400001F  // RuinaModStudio.StageReview.Forge::status
  IL_033E: stelem.ref
  IL_033F: dup
  IL_0340: ldc.i4.1
  IL_0341: ldloc.s 5
  IL_0343: stelem.ref
  IL_0344: call 0x06000036  // RuinaModStudio.StageReview.Forge::Put
  IL_0349: ldloc.2
  IL_034A: ldc.i4.1
  IL_034B: call 0x0A000094  // Avalonia.Controls.Grid::SetRow
  IL_0350: ldloc.s 4
  IL_0352: ldc.i4.2
  IL_0353: call 0x0A000094  // Avalonia.Controls.Grid::SetRow
  IL_0358: ldloc.0
  IL_0359: ldc.i4.3
  IL_035A: newarr 0x01000038  // Avalonia.Controls.Control
  IL_035F: dup
  IL_0360: ldc.i4.0
  IL_0361: ldloc.1
  IL_0362: stelem.ref
  IL_0363: dup
  IL_0364: ldc.i4.1
  IL_0365: ldloc.2
  IL_0366: stelem.ref
  IL_0367: dup
  IL_0368: ldc.i4.2
  IL_0369: ldloc.s 4
  IL_036B: stelem.ref
  IL_036C: call 0x06000036  // RuinaModStudio.StageReview.Forge::Put
  IL_0371: ldarg.0
  IL_0372: ldloc.0
  IL_0373: call 0x0A000037  // Avalonia.Controls.ContentControl::set_Content
  IL_0378: ldarg.0
  IL_0379: ldfld 0x04000023  // RuinaModStudio.StageReview.Forge::timer
  IL_037E: ldarg.0
  IL_037F: ldftn 0x0600005E  // RuinaModStudio.StageReview.Forge::<.ctor>b__37_1
  IL_0385: newobj 0x0A000153  // System.EventHandler::.ctor
  IL_038A: callvirt 0x0A000154  // Avalonia.Threading.DispatcherTimer::add_Tick
  IL_038F: ldarg.0
  IL_0390: ldarg.0
  IL_0391: ldftn 0x06000060  // RuinaModStudio.StageReview.Forge::<.ctor>b__37_2
  IL_0397: newobj 0x0A000153  // System.EventHandler::.ctor
  IL_039C: call 0x0A000155  // Avalonia.Controls.TopLevel::add_Closed
  IL_03A1: ldarg.0
  IL_03A2: ldarg.3
  IL_03A3: ldsfld 0x040000AB  // <>c::<>9__37_3
  IL_03A8: dup
  IL_03A9: brtrue.s IL_03C2
  IL_03AB: pop
  IL_03AC: ldsfld 0x040000A9  // <>c::<>9
  IL_03B1: ldftn 0x06000109  // <>c::<.ctor>b__37_3
  IL_03B7: newobj 0x0A000156  // ::.ctor
  IL_03BC: dup
  IL_03BD: stsfld 0x040000AB  // <>c::<>9__37_3
  IL_03C2: call 0x2B000027  // System.Array::FindIndex
  IL_03C7: call 0x0600003E  // RuinaModStudio.StageReview.Forge::Open
  IL_03CC: ret
.end

.method 0x0600003C RuinaModStudio.StageReview.Forge::Stop
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldc.i4.0
  IL_0002: stfld 0x04000027  // RuinaModStudio.StageReview.Forge::playing
  IL_0007: ldarg.0
  IL_0008: ldfld 0x04000023  // RuinaModStudio.StageReview.Forge::timer
  IL_000D: callvirt 0x0A000158  // Avalonia.Threading.DispatcherTimer::Stop
  IL_0012: ldarg.0
  IL_0013: ldfld 0x0400002B  // RuinaModStudio.StageReview.Forge::audio
  IL_0018: brfalse.s IL_0027
  IL_001A: ldnull
  IL_001B: ldsfld 0x0A000159  // System.IntPtr::Zero
  IL_0020: ldc.i4.0
  IL_0021: call 0x06000047  // RuinaModStudio.StageReview.Forge::PlaySound
  IL_0026: pop
  IL_0027: ldarg.0
  IL_0028: ldc.i4.0
  IL_0029: stfld 0x0400002B  // RuinaModStudio.StageReview.Forge::audio
  IL_002E: ret
.end

.method 0x0600003D RuinaModStudio.StageReview.Forge::DisposeImages
.header 0x301b 1 0x1100000d
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04000022  // RuinaModStudio.StageReview.Forge::pics
  IL_0006: callvirt 0x0A0000ED  // ::get_Values
  IL_000B: callvirt 0x0A0000EE  // ::GetEnumerator
  IL_0010: stloc.0
  IL_0011: br.s IL_001F
  IL_0013: ldloca.s 0
  IL_0015: call 0x0A0000EF  // ::get_Current
  IL_001A: callvirt 0x0A0000F0  // Avalonia.Media.Imaging.Bitmap::Dispose
  IL_001F: ldloca.s 0
  IL_0021: call 0x0A0000F1  // ::MoveNext
  IL_0026: brtrue.s IL_0013
  IL_0028: leave.s IL_0038
  IL_002A: ldloca.s 0
  IL_002C: constrained. 0x1B000032
  IL_0032: callvirt 0x0A000011  // System.IDisposable::Dispose
  IL_0037: endfinally
  IL_0038: ldarg.0
  IL_0039: ldfld 0x04000022  // RuinaModStudio.StageReview.Forge::pics
  IL_003E: callvirt 0x0A0000F2  // ::Clear
  IL_0043: ret
.eh.small 2 17 25 42 14 0
.end

.method 0x0600003E RuinaModStudio.StageReview.Forge::Open
.header 0x3013 10 0x11000017
  IL_0000: newobj 0x06000125  // <>c__DisplayClass40_0::.ctor
  IL_0005: stloc.0
  IL_0006: ldloc.0
  IL_0007: ldarg.1
  IL_0008: stfld 0x040000C7  // <>c__DisplayClass40_0::n
  IL_000D: ldloc.0
  IL_000E: ldarg.0
  IL_000F: stfld 0x040000C8  // <>c__DisplayClass40_0::<>4__this
  IL_0014: ldloc.0
  IL_0015: ldfld 0x040000C7  // <>c__DisplayClass40_0::n
  IL_001A: ldc.i4.0
  IL_001B: blt.s IL_003E
  IL_001D: ldloc.0
  IL_001E: ldfld 0x040000C7  // <>c__DisplayClass40_0::n
  IL_0023: ldc.i4.5
  IL_0024: bge.s IL_003E
  IL_0026: ldarg.0
  IL_0027: ldfld 0x04000024  // RuinaModStudio.StageReview.Forge::tabs
  IL_002C: ldloc.0
  IL_002D: ldfld 0x040000C7  // <>c__DisplayClass40_0::n
  IL_0032: callvirt 0x0A00015A  // ::get_Item
  IL_0037: callvirt 0x0A00015B  // Avalonia.Visual::get_IsVisible
  IL_003C: brtrue.s IL_003F
  IL_003E: ret
  IL_003F: ldarg.0
  IL_0040: call 0x0600003C  // RuinaModStudio.StageReview.Forge::Stop
  IL_0045: ldarg.0
  IL_0046: ldnull
  IL_0047: stfld 0x04000029  // RuinaModStudio.StageReview.Forge::tick
  IL_004C: ldarg.0
  IL_004D: ldnull
  IL_004E: stfld 0x04000028  // RuinaModStudio.StageReview.Forge::save
  IL_0053: ldarg.0
  IL_0054: ldfld 0x04000020  // RuinaModStudio.StageReview.Forge::left
  IL_0059: callvirt 0x0A000031  // Avalonia.Controls.Panel::get_Children
  IL_005E: callvirt 0x0A0000EA  // ::Clear
  IL_0063: ldarg.0
  IL_0064: ldfld 0x04000021  // RuinaModStudio.StageReview.Forge::right
  IL_0069: callvirt 0x0A000031  // Avalonia.Controls.Panel::get_Children
  IL_006E: callvirt 0x0A0000EA  // ::Clear
  IL_0073: ldarg.0
  IL_0074: call 0x0600003D  // RuinaModStudio.StageReview.Forge::DisposeImages
  IL_0079: ldarg.0
  IL_007A: ldloc.0
  IL_007B: ldfld 0x040000C7  // <>c__DisplayClass40_0::n
  IL_0080: stfld 0x04000026  // RuinaModStudio.StageReview.Forge::page
  IL_0085: ldc.i4.0
  IL_0086: stloc.1
  IL_0087: br.s IL_00D3
  IL_0089: ldarg.0
  IL_008A: ldfld 0x04000024  // RuinaModStudio.StageReview.Forge::tabs
  IL_008F: ldloc.1
  IL_0090: callvirt 0x0A00015A  // ::get_Item
  IL_0095: ldloc.1
  IL_0096: ldarg.0
  IL_0097: ldfld 0x04000026  // RuinaModStudio.StageReview.Forge::page
  IL_009C: beq.s IL_00A5
  IL_009E: ldstr 0x70000B47  // "#303746"
  IL_00A3: br.s IL_00AA
  IL_00A5: ldstr 0x70000B57  // "#865931"
  IL_00AA: call 0x0600002A  // RuinaModStudio.StageReview.Forge::B
  IL_00AF: callvirt 0x0A0000B2  // Avalonia.Controls.Primitives.TemplatedControl::set_Background
  IL_00B4: ldarg.0
  IL_00B5: ldfld 0x04000024  // RuinaModStudio.StageReview.Forge::tabs
  IL_00BA: ldloc.1
  IL_00BB: callvirt 0x0A00015A  // ::get_Item
  IL_00C0: ldstr 0x70000B67  // "#FFFFFF"
  IL_00C5: call 0x0600002A  // RuinaModStudio.StageReview.Forge::B
  IL_00CA: callvirt 0x0A0000B3  // Avalonia.Controls.Primitives.TemplatedControl::set_Foreground
  IL_00CF: ldloc.1
  IL_00D0: ldc.i4.1
  IL_00D1: add
  IL_00D2: stloc.1
  IL_00D3: ldloc.1
  IL_00D4: ldc.i4.5
  IL_00D5: blt.s IL_0089
  IL_00D7: ldarg.0
  IL_00D8: ldfld 0x04000024  // RuinaModStudio.StageReview.Forge::tabs
  IL_00DD: ldc.i4.5
  IL_00DE: callvirt 0x0A00015A  // ::get_Item
  IL_00E3: ldloc.0
  IL_00E4: ldfld 0x040000C7  // <>c__DisplayClass40_0::n
  IL_00E9: ldc.i4.0
  IL_00EA: cgt.un
  IL_00EC: callvirt 0x0A000040  // Avalonia.Visual::set_IsVisible
  IL_00F1: ldarg.0
  IL_00F2: ldfld 0x0400001F  // RuinaModStudio.StageReview.Forge::status
  IL_00F7: ldloc.0
  IL_00F8: ldfld 0x040000C7  // <>c__DisplayClass40_0::n
  IL_00FD: brfalse.s IL_0106
  IL_00FF: ldstr 0x70000B77  // "请在切换工具或关闭前保存方案。导出仅创建新目录。"
  IL_0104: br.s IL_010B
  IL_0106: ldstr 0x70000BA9  // "先预览。写入后可在主窗口撤销整批操作。"
  IL_010B: callvirt 0x0A00008D  // Avalonia.Controls.TextBlock::set_Text
  IL_0110: ldarg.0
  IL_0111: ldloc.0
  IL_0112: ldftn 0x06000126  // <>c__DisplayClass40_0::<Open>b__0
  IL_0118: newobj 0x0A000151  // System.Action::.ctor
  IL_011D: call 0x06000038  // RuinaModStudio.StageReview.Forge::Safe
  IL_0122: ldarg.0
  IL_0123: ldfld 0x04000020  // RuinaModStudio.StageReview.Forge::left
  IL_0128: callvirt 0x0A000031  // Avalonia.Controls.Panel::get_Children
  IL_012D: callvirt 0x0A00015C  // ::get_Count
  IL_0132: brtrue.s IL_0198
  IL_0134: ldarg.0
  IL_0135: ldfld 0x04000020  // RuinaModStudio.StageReview.Forge::left
  IL_013A: ldc.i4.1
  IL_013B: newarr 0x01000038  // Avalonia.Controls.Control
  IL_0140: dup
  IL_0141: ldc.i4.0
  IL_0142: ldc.i4.2
  IL_0143: newarr 0x01000038  // Avalonia.Controls.Control
  IL_0148: dup
  IL_0149: ldc.i4.0
  IL_014A: ldstr 0x70000BD1  // "这个项目还缺少所需数据。"
  IL_014F: ldc.r8 0x1.c000000000000p+3
  IL_0158: ldstr 0x70000BEB  // "#D5D8E3"
  IL_015D: call 0x0600002B  // RuinaModStudio.StageReview.Forge::Label
  IL_0162: stelem.ref
  IL_0163: dup
  IL_0164: ldc.i4.1
  IL_0165: ldarg.0
  IL_0166: ldfld 0x0400001F  // RuinaModStudio.StageReview.Forge::status
  IL_016B: callvirt 0x0A00015D  // Avalonia.Controls.TextBlock::get_Text
  IL_0170: dup
  IL_0171: brtrue.s IL_0179
  IL_0173: pop
  IL_0174: ldstr 0x7000015F  // ""
  IL_0179: ldc.r8 0x1.c000000000000p+3
  IL_0182: ldstr 0x70000BEB  // "#D5D8E3"
  IL_0187: call 0x0600002B  // RuinaModStudio.StageReview.Forge::Label
  IL_018C: stelem.ref
  IL_018D: call 0x0600002E  // RuinaModStudio.StageReview.Forge::Card
  IL_0192: stelem.ref
  IL_0193: call 0x06000036  // RuinaModStudio.StageReview.Forge::Put
  IL_0198: ret
.end

.method 0x0600003F RuinaModStudio.StageReview.Forge::get_PathForPlan
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04000025  // RuinaModStudio.StageReview.Forge::store
  IL_0006: ldsfld 0x04000019  // RuinaModStudio.StageReview.Forge::Keys
  IL_000B: ldarg.0
  IL_000C: ldfld 0x04000026  // RuinaModStudio.StageReview.Forge::page
  IL_0011: ldelem.ref
  IL_0012: ldstr 0x70000BFB  // ".json"
  IL_0017: call 0x0A000088  // System.String::Concat
  IL_001C: call 0x0A00004D  // System.IO.Path::Combine
  IL_0021: ret
.end

.method 0x06000040 RuinaModStudio.StageReview.Forge::Load
.header 0x301b 3 0x11000018
  IL_0000: ldarg.0
  IL_0001: call 0x0600003F  // RuinaModStudio.StageReview.Forge::get_PathForPlan
  IL_0006: call 0x0A00004E  // System.IO.File::Exists
  IL_000B: brfalse.s IL_0036
  IL_000D: ldarg.0
  IL_000E: call 0x0600003F  // RuinaModStudio.StageReview.Forge::get_PathForPlan
  IL_0013: call 0x0A00015E  // System.IO.File::ReadAllText
  IL_0018: ldsfld 0x0400002A  // RuinaModStudio.StageReview.Forge::Json
  IL_001D: call 0x2B000028  // System.Text.Json.JsonSerializer::Deserialize
  IL_0022: stloc.0
  IL_0023: ldloc.0
  IL_0024: box 0x1B000012
  IL_0029: brtrue.s IL_0032
  IL_002B: call 0x2B000029  // System.Activator::CreateInstance
  IL_0030: br.s IL_0033
  IL_0032: ldloc.0
  IL_0033: stloc.0
  IL_0034: leave.s IL_005C
  IL_0036: leave.s IL_0056
  IL_0038: stloc.1
  IL_0039: ldarg.0
  IL_003A: ldfld 0x0400001F  // RuinaModStudio.StageReview.Forge::status
  IL_003F: ldstr 0x70000C07  // "未能读取旧方案，已留存原件。"
  IL_0044: ldloc.1
  IL_0045: callvirt 0x0A000087  // System.Exception::get_Message
  IL_004A: call 0x0A000088  // System.String::Concat
  IL_004F: callvirt 0x0A00008D  // Avalonia.Controls.TextBlock::set_Text
  IL_0054: leave.s IL_0056
  IL_0056: call 0x2B000029  // System.Activator::CreateInstance
  IL_005B: ret
  IL_005C: ldloc.0
  IL_005D: ret
.eh.small 0 0 56 56 30 16777252
.end

.method 0x06000041 RuinaModStudio.StageReview.Forge::Save
.header 0x3013 4 0x11000019
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04000025  // RuinaModStudio.StageReview.Forge::store
  IL_0006: call 0x0A000161  // System.IO.Directory::CreateDirectory
  IL_000B: pop
  IL_000C: ldarg.0
  IL_000D: call 0x0600003F  // RuinaModStudio.StageReview.Forge::get_PathForPlan
  IL_0012: ldstr 0x70000155  // "."
  IL_0017: call 0x0A000162  // System.Guid::NewGuid
  IL_001C: stloc.1
  IL_001D: ldloca.s 1
  IL_001F: ldstr 0x70000C25  // "N"
  IL_0024: call 0x0A000163  // System.Guid::ToString
  IL_0029: ldstr 0x70000C29  // ".tmp"
  IL_002E: call 0x0A0000D0  // System.String::Concat
  IL_0033: stloc.0
  IL_0034: ldloc.0
  IL_0035: ldarg.1
  IL_0036: ldsfld 0x0400002A  // RuinaModStudio.StageReview.Forge::Json
  IL_003B: call 0x2B00002A  // System.Text.Json.JsonSerializer::Serialize
  IL_0040: call 0x0A000165  // System.IO.File::WriteAllText
  IL_0045: ldarg.0
  IL_0046: call 0x0600003F  // RuinaModStudio.StageReview.Forge::get_PathForPlan
  IL_004B: call 0x0A00004E  // System.IO.File::Exists
  IL_0050: brfalse.s IL_006F
  IL_0052: ldloc.0
  IL_0053: ldarg.0
  IL_0054: call 0x0600003F  // RuinaModStudio.StageReview.Forge::get_PathForPlan
  IL_0059: ldarg.0
  IL_005A: call 0x0600003F  // RuinaModStudio.StageReview.Forge::get_PathForPlan
  IL_005F: ldstr 0x70000C33  // ".bak"
  IL_0064: call 0x0A000088  // System.String::Concat
  IL_0069: call 0x0A000166  // System.IO.File::Replace
  IL_006E: ret
  IL_006F: ldloc.0
  IL_0070: ldarg.0
  IL_0071: call 0x0600003F  // RuinaModStudio.StageReview.Forge::get_PathForPlan
  IL_0076: call 0x0A000167  // System.IO.File::Move
  IL_007B: ret
.end

.method 0x06000042 RuinaModStudio.StageReview.Forge::Export
.header 0x3013 8 0x1100001a
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04000025  // RuinaModStudio.StageReview.Forge::store
  IL_0006: ldstr 0x70000C3D  // "Exports"
  IL_000B: ldc.i4.5
  IL_000C: newarr 0x0100006A  // System.String
  IL_0011: dup
  IL_0012: ldc.i4.0
  IL_0013: ldsfld 0x04000019  // RuinaModStudio.StageReview.Forge::Keys
  IL_0018: ldarg.0
  IL_0019: ldfld 0x04000026  // RuinaModStudio.StageReview.Forge::page
  IL_001E: ldelem.ref
  IL_001F: stelem.ref
  IL_0020: dup
  IL_0021: ldc.i4.1
  IL_0022: ldstr 0x70000C4D  // "_"
  IL_0027: stelem.ref
  IL_0028: dup
  IL_0029: ldc.i4.2
  IL_002A: call 0x0A000168  // System.DateTime::get_Now
  IL_002F: stloc.2
  IL_0030: ldloca.s 2
  IL_0032: ldstr 0x70000C51  // "yyyyMMdd_HHmmss"
  IL_0037: call 0x0A000169  // System.DateTime::ToString
  IL_003C: stelem.ref
  IL_003D: dup
  IL_003E: ldc.i4.3
  IL_003F: ldstr 0x70000C4D  // "_"
  IL_0044: stelem.ref
  IL_0045: dup
  IL_0046: ldc.i4.4
  IL_0047: call 0x0A000162  // System.Guid::NewGuid
  IL_004C: stloc.3
  IL_004D: ldloca.s 3
  IL_004F: ldstr 0x70000C25  // "N"
  IL_0054: call 0x0A000163  // System.Guid::ToString
  IL_0059: ldc.i4.0
  IL_005A: ldc.i4.6
  IL_005B: callvirt 0x0A00014E  // System.String::Substring
  IL_0060: stelem.ref
  IL_0061: call 0x0A00016A  // System.String::Concat
  IL_0066: call 0x0A00016B  // System.IO.Path::Combine
  IL_006B: stloc.0
  IL_006C: ldloc.0
  IL_006D: call 0x0A00004E  // System.IO.File::Exists
  IL_0072: brtrue.s IL_007C
  IL_0074: ldloc.0
  IL_0075: call 0x0A00004F  // System.IO.Directory::Exists
  IL_007A: brfalse.s IL_0087
  IL_007C: ldstr 0x70000C71  // "请再试一次。"
  IL_0081: newobj 0x0A00016C  // System.IO.IOException::.ctor
  IL_0086: throw
  IL_0087: ldloc.0
  IL_0088: ldstr 0x70000C7F  // ".pending"
  IL_008D: call 0x0A000088  // System.String::Concat
  IL_0092: stloc.1
  IL_0093: ldloc.1
  IL_0094: call 0x0A000161  // System.IO.Directory::CreateDirectory
  IL_0099: pop
  IL_009A: ldarg.1
  IL_009B: ldloc.1
  IL_009C: callvirt 0x0A00016D  // ::Invoke
  IL_00A1: ldloc.1
  IL_00A2: ldloc.0
  IL_00A3: call 0x0A00016E  // System.IO.Directory::Move
  IL_00A8: ldarg.0
  IL_00A9: ldfld 0x0400001F  // RuinaModStudio.StageReview.Forge::status
  IL_00AE: ldstr 0x70000C91  // "已导出到 "
  IL_00B3: ldloc.0
  IL_00B4: call 0x0A000088  // System.String::Concat
  IL_00B9: callvirt 0x0A00008D  // Avalonia.Controls.TextBlock::set_Text
  IL_00BE: ldloc.0
  IL_00BF: ret
.end

.method 0x06000043 RuinaModStudio.StageReview.Forge::EnsureClean
.header 0x3013 4 0x1100001b
  IL_0000: ldc.i4.3
  IL_0001: newarr 0x0100006A  // System.String
  IL_0006: dup
  IL_0007: ldc.i4.0
  IL_0008: ldstr 0x70000C9D  // "HasFormDrafts"
  IL_000D: stelem.ref
  IL_000E: dup
  IL_000F: ldc.i4.1
  IL_0010: ldstr 0x70000CB9  // "XmlDirty"
  IL_0015: stelem.ref
  IL_0016: dup
  IL_0017: ldc.i4.2
  IL_0018: ldstr 0x70000CCB  // "CodeDirty"
  IL_001D: stelem.ref
  IL_001E: stloc.0
  IL_001F: ldc.i4.0
  IL_0020: stloc.1
  IL_0021: br.s IL_006B
  IL_0023: ldloc.0
  IL_0024: ldloc.1
  IL_0025: ldelem.ref
  IL_0026: stloc.2
  IL_0027: ldtoken 0x01000011  // RuinaModStudio.Views.MainWindow
  IL_002C: call 0x0A000126  // System.Type::GetTypeFromHandle
  IL_0031: ldloc.2
  IL_0032: ldc.i4.s 52
  IL_0034: call 0x0A00016F  // System.Type::GetProperty
  IL_0039: dup
  IL_003A: brtrue.s IL_0040
  IL_003C: pop
  IL_003D: ldnull
  IL_003E: br.s IL_004B
  IL_0040: ldarg.0
  IL_0041: ldfld 0x0400001C  // RuinaModStudio.StageReview.Forge::owner
  IL_0046: call 0x0A000170  // System.Reflection.PropertyInfo::GetValue
  IL_004B: stloc.3
  IL_004C: ldloc.3
  IL_004D: isinst 0x010000AB  // System.Boolean
  IL_0052: brfalse.s IL_0067
  IL_0054: ldloc.3
  IL_0055: unbox.any 0x010000AB  // System.Boolean
  IL_005A: brfalse.s IL_0067
  IL_005C: ldstr 0x70000CDF  // "主窗口有未保存的改动，请先保存或撤销。"
  IL_0061: newobj 0x0A000137  // System.Exception::.ctor
  IL_0066: throw
  IL_0067: ldloc.1
  IL_0068: ldc.i4.1
  IL_0069: add
  IL_006A: stloc.1
  IL_006B: ldloc.1
  IL_006C: ldloc.0
  IL_006D: ldlen
  IL_006E: conv.i4
  IL_006F: blt.s IL_0023
  IL_0071: ldarg.0
  IL_0072: ldfld 0x0400001D  // RuinaModStudio.StageReview.Forge::project
  IL_0077: ldarg.0
  IL_0078: ldfld 0x0400001C  // RuinaModStudio.StageReview.Forge::owner
  IL_007D: ldstr 0x70000D07  // "_project"
  IL_0082: call 0x2B00002B  // RuinaModStudio.StageReview.Forge::Get
  IL_0087: beq.s IL_0094
  IL_0089: ldstr 0x70000D19  // "项目已切换，请重新打开。"
  IL_008E: newobj 0x0A000137  // System.Exception::.ctor
  IL_0093: throw
  IL_0094: ret
.end

.method 0x06000044 RuinaModStudio.StageReview.Forge::Kit
.header 0x3013 14 0x1100001c
  IL_0000: newobj 0x06000127  // <>c__DisplayClass48_0::.ctor
  IL_0005: stloc.0
  IL_0006: ldloc.0
  IL_0007: ldarg.0
  IL_0008: stfld 0x040000C9  // <>c__DisplayClass48_0::<>4__this
  IL_000D: ldloc.0
  IL_000E: ldarg.0
  IL_000F: ldfld 0x0400001E  // RuinaModStudio.StageReview.Forge::svc
  IL_0014: ldarg.0
  IL_0015: ldfld 0x0400001D  // RuinaModStudio.StageReview.Forge::project
  IL_001A: newobj 0x0600006C  // RuinaModStudio.StageReview.Roster::.ctor
  IL_001F: stfld 0x040000CB  // <>c__DisplayClass48_0::roster
  IL_0024: ldloc.0
  IL_0025: ldloc.0
  IL_0026: ldfld 0x040000CB  // <>c__DisplayClass48_0::roster
  IL_002B: ldfld 0x0400002E  // RuinaModStudio.StageReview.Roster::Sources
  IL_0030: callvirt 0x0A000171  // ::ToArray
  IL_0035: ldc.i4.0
  IL_0036: ldc.i4.s 115
  IL_0038: call 0x06000030  // RuinaModStudio.StageReview.Forge::Combo
  IL_003D: stfld 0x040000CC  // <>c__DisplayClass48_0::source
  IL_0042: ldloc.0
  IL_0043: ldloc.0
  IL_0044: ldfld 0x040000CB  // <>c__DisplayClass48_0::roster
  IL_0049: ldfld 0x0400002F  // RuinaModStudio.StageReview.Roster::Events
  IL_004E: ldsfld 0x040000AC  // <>c::<>9__48_0
  IL_0053: dup
  IL_0054: brtrue.s IL_006D
  IL_0056: pop
  IL_0057: ldsfld 0x040000A9  // <>c::<>9
  IL_005C: ldftn 0x0600010A  // <>c::<Kit>b__48_0
  IL_0062: newobj 0x0A000172  // ::.ctor
  IL_0067: dup
  IL_0068: stsfld 0x040000AC  // <>c::<>9__48_0
  IL_006D: call 0x2B00002C  // System.Linq.Enumerable::Select
  IL_0072: call 0x2B00001C  // System.Linq.Enumerable::ToArray
  IL_0077: ldc.i4.0
  IL_0078: ldc.i4 145
  IL_007D: call 0x06000030  // RuinaModStudio.StageReview.Forge::Combo
  IL_0082: stfld 0x040000D0  // <>c__DisplayClass48_0::events
  IL_0087: ldloc.0
  IL_0088: call 0x2B000025  // System.Array::Empty
  IL_008D: call 0x0600002C  // RuinaModStudio.StageReview.Forge::Column
  IL_0092: stfld 0x040000CD  // <>c__DisplayClass48_0::panel
  IL_0097: ldloc.0
  IL_0098: ldstr 0x7000015F  // ""
  IL_009D: ldc.r8 0x1.c000000000000p+3
  IL_00A6: ldstr 0x70000BEB  // "#D5D8E3"
  IL_00AB: call 0x0600002B  // RuinaModStudio.StageReview.Forge::Label
  IL_00B0: stfld 0x040000D2  // <>c__DisplayClass48_0::result
  IL_00B5: ldloc.0
  IL_00B6: newobj 0x0A000173  // ::.ctor
  IL_00BB: stfld 0x040000CE  // <>c__DisplayClass48_0::plan
  IL_00C0: ldloc.0
  IL_00C1: ldloc.0
  IL_00C2: ldfld 0x040000CB  // <>c__DisplayClass48_0::roster
  IL_00C7: ldloc.0
  IL_00C8: ldfld 0x040000CC  // <>c__DisplayClass48_0::source
  IL_00CD: call 0x06000037  // RuinaModStudio.StageReview.Forge::Pick
  IL_00D2: callvirt 0x0600006E  // RuinaModStudio.StageReview.Roster::Describe
  IL_00D7: ldc.r8 0x1.c000000000000p+3
  IL_00E0: ldstr 0x70000BEB  // "#D5D8E3"
  IL_00E5: call 0x0600002B  // RuinaModStudio.StageReview.Forge::Label
  IL_00EA: stfld 0x040000CA  // <>c__DisplayClass48_0::detail
  IL_00EF: ldloc.0
  IL_00F0: ldfld 0x040000CC  // <>c__DisplayClass48_0::source
  IL_00F5: ldloc.0
  IL_00F6: ldftn 0x06000128  // <>c__DisplayClass48_0::<Kit>b__1
  IL_00FC: newobj 0x0A0000C6  // ::.ctor
  IL_0101: callvirt 0x0A0000C7  // Avalonia.Controls.Primitives.SelectingItemsControl::add_SelectionChanged
  IL_0106: ldloc.0
  IL_0107: ldloc.0
  IL_0108: ldfld 0x040000CB  // <>c__DisplayClass48_0::roster
  IL_010D: callvirt 0x0600006D  // RuinaModStudio.StageReview.Roster::Suggest
  IL_0112: stfld 0x040000CF  // <>c__DisplayClass48_0::fresh
  IL_0117: ldloc.0
  IL_0118: callvirt 0x0600012A  // <>c__DisplayClass48_0::<Kit>g__Guests|2
  IL_011D: ldloc.0
  IL_011E: ldfld 0x040000D0  // <>c__DisplayClass48_0::events
  IL_0123: ldloc.0
  IL_0124: ldftn 0x0600012B  // <>c__DisplayClass48_0::<Kit>b__3
  IL_012A: newobj 0x0A0000C6  // ::.ctor
  IL_012F: callvirt 0x0A0000C7  // Avalonia.Controls.Primitives.SelectingItemsControl::add_SelectionChanged
  IL_0134: ldloc.0
  IL_0135: ldnull
  IL_0136: stfld 0x040000D1  // <>c__DisplayClass48_0::snapshot
  IL_013B: ldarg.0
  IL_013C: ldfld 0x04000020  // RuinaModStudio.StageReview.Forge::left
  IL_0141: ldc.i4.2
  IL_0142: newarr 0x01000038  // Avalonia.Controls.Control
  IL_0147: dup
  IL_0148: ldc.i4.0
  IL_0149: ldc.i4.4
  IL_014A: newarr 0x01000038  // Avalonia.Controls.Control
  IL_014F: dup
  IL_0150: ldc.i4.0
  IL_0151: ldstr 0x70000D33  // "01    选择模板和发言时机"
  IL_0156: ldc.r8 0x1.1000000000000p+4
  IL_015F: ldstr 0x70000D53  // "#FFD499"
  IL_0164: call 0x0600002B  // RuinaModStudio.StageReview.Forge::Label
  IL_0169: stelem.ref
  IL_016A: dup
  IL_016B: ldc.i4.1
  IL_016C: ldc.i4.2
  IL_016D: newarr 0x01000038  // Avalonia.Controls.Control
  IL_0172: dup
  IL_0173: ldc.i4.0
  IL_0174: ldstr 0x70000D63  // "敌方核心"
  IL_0179: ldloc.0
  IL_017A: ldfld 0x040000CC  // <>c__DisplayClass48_0::source
  IL_017F: call 0x06000035  // RuinaModStudio.StageReview.Forge::Box
  IL_0184: stelem.ref
  IL_0185: dup
  IL_0186: ldc.i4.1
  IL_0187: ldstr 0x70000D6D  // "时机"
  IL_018C: ldloc.0
  IL_018D: ldfld 0x040000D0  // <>c__DisplayClass48_0::events
  IL_0192: call 0x06000035  // RuinaModStudio.StageReview.Forge::Box
  IL_0197: stelem.ref
  IL_0198: call 0x0600002D  // RuinaModStudio.StageReview.Forge::Row
  IL_019D: stelem.ref
  IL_019E: dup
  IL_019F: ldc.i4.2
  IL_01A0: ldloc.0
  IL_01A1: ldfld 0x040000CA  // <>c__DisplayClass48_0::detail
  IL_01A6: stelem.ref
  IL_01A7: dup
  IL_01A8: ldc.i4.3
  IL_01A9: ldstr 0x70000D73  // "勾选来宾，每行一句。切换时机会重新读取已保存的台词。"
  IL_01AE: ldc.r8 0x1.a000000000000p+3
  IL_01B7: ldstr 0x70000BEB  // "#D5D8E3"
  IL_01BC: call 0x0600002B  // RuinaModStudio.StageReview.Forge::Label
  IL_01C1: stelem.ref
  IL_01C2: call 0x0600002E  // RuinaModStudio.StageReview.Forge::Card
  IL_01C7: stelem.ref
  IL_01C8: dup
  IL_01C9: ldc.i4.1
  IL_01CA: ldloc.0
  IL_01CB: ldfld 0x040000CD  // <>c__DisplayClass48_0::panel
  IL_01D0: stelem.ref
  IL_01D1: call 0x06000036  // RuinaModStudio.StageReview.Forge::Put
  IL_01D6: ldarg.0
  IL_01D7: ldfld 0x04000021  // RuinaModStudio.StageReview.Forge::right
  IL_01DC: ldc.i4.1
  IL_01DD: newarr 0x01000038  // Avalonia.Controls.Control
  IL_01E2: dup
  IL_01E3: ldc.i4.0
  IL_01E4: ldc.i4.4
  IL_01E5: newarr 0x01000038  // Avalonia.Controls.Control
  IL_01EA: dup
  IL_01EB: ldc.i4.0
  IL_01EC: ldstr 0x70000DA9  // "02    核对变更"
  IL_01F1: ldc.r8 0x1.1000000000000p+4
  IL_01FA: ldstr 0x70000D53  // "#FFD499"
  IL_01FF: call 0x0600002B  // RuinaModStudio.StageReview.Forge::Label
  IL_0204: stelem.ref
  IL_0205: dup
  IL_0206: ldc.i4.1
  IL_0207: ldstr 0x70000DBF  // "新编号会复制核心与牌组。沿用时将按模板更新该人的整套配置。其他时机保留原台词。"
  IL_020C: ldc.r8 0x1.c000000000000p+3
  IL_0215: ldstr 0x70000BEB  // "#D5D8E3"
  IL_021A: call 0x0600002B  // RuinaModStudio.StageReview.Forge::Label
  IL_021F: stelem.ref
  IL_0220: dup
  IL_0221: ldc.i4.2
  IL_0222: ldc.i4.2
  IL_0223: newarr 0x01000038  // Avalonia.Controls.Control
  IL_0228: dup
  IL_0229: ldc.i4.0
  IL_022A: ldarg.0
  IL_022B: ldstr 0x70000E0F  // "预览分配"
  IL_0230: ldloc.0
  IL_0231: ldftn 0x0600012D  // <>c__DisplayClass48_0::<Kit>b__5
  IL_0237: newobj 0x0A000151  // System.Action::.ctor
  IL_023C: ldstr 0x70000E19  // "KitPreview"
  IL_0241: call 0x06000039  // RuinaModStudio.StageReview.Forge::Btn
  IL_0246: stelem.ref
  IL_0247: dup
  IL_0248: ldc.i4.1
  IL_0249: ldarg.0
  IL_024A: ldstr 0x70000E2F  // "写入并返回"
  IL_024F: ldloc.0
  IL_0250: ldftn 0x0600012E  // <>c__DisplayClass48_0::<Kit>b__6
  IL_0256: newobj 0x0A000151  // System.Action::.ctor
  IL_025B: ldstr 0x70000E3B  // "KitCommit"
  IL_0260: call 0x06000039  // RuinaModStudio.StageReview.Forge::Btn
  IL_0265: stelem.ref
  IL_0266: call 0x0600002D  // RuinaModStudio.StageReview.Forge::Row
  IL_026B: stelem.ref
  IL_026C: dup
  IL_026D: ldc.i4.3
  IL_026E: ldloc.0
  IL_026F: ldfld 0x040000D2  // <>c__DisplayClass48_0::result
  IL_0274: stelem.ref
  IL_0275: call 0x0600002E  // RuinaModStudio.StageReview.Forge::Card
  IL_027A: stelem.ref
  IL_027B: call 0x06000036  // RuinaModStudio.StageReview.Forge::Put
  IL_0280: ret
.end

.method 0x06000045 RuinaModStudio.StageReview.Forge::LocalData
.header 0x3013 6 0x1100001d
  IL_0000: ldarg.0
  IL_0001: ldfld 0x0400001D  // RuinaModStudio.StageReview.Forge::project
  IL_0006: callvirt 0x0A00005E  // RuinaModStudio.Models.ModProject::get_RootPath
  IL_000B: ldstr 0x70000161  // "StageModInfo.xml"
  IL_0010: call 0x06000012  // RuinaModStudio.StageReview.Tools::Local
  IL_0015: stloc.0
  IL_0016: ldloc.0
  IL_0017: brfalse.s IL_0042
  IL_0019: ldloc.0
  IL_001A: call 0x0600006A  // RuinaModStudio.StageReview.Roster::Load
  IL_001F: ldstr 0x70000183  // "InvitationFile"
  IL_0024: call 0x0A000058  // System.Xml.Linq.XName::op_Implicit
  IL_0029: callvirt 0x0A00005F  // System.Xml.Linq.XContainer::Element
  IL_002E: dup
  IL_002F: brtrue.s IL_0035
  IL_0031: pop
  IL_0032: ldnull
  IL_0033: br.s IL_0043
  IL_0035: ldarg.1
  IL_0036: call 0x0A000058  // System.Xml.Linq.XName::op_Implicit
  IL_003B: call 0x0A00005F  // System.Xml.Linq.XContainer::Element
  IL_0040: br.s IL_0043
  IL_0042: ldnull
  IL_0043: stloc.1
  IL_0044: ldloc.1
  IL_0045: brtrue.s IL_004A
  IL_0047: ldnull
  IL_0048: br.s IL_005A
  IL_004A: ldloc.1
  IL_004B: ldstr 0x70000E4F  // "Exist"
  IL_0050: call 0x0A000058  // System.Xml.Linq.XName::op_Implicit
  IL_0055: call 0x0A000059  // System.Xml.Linq.XElement::Attribute
  IL_005A: call 0x0A00005A  // System.Xml.Linq.XAttribute::op_Explicit
  IL_005F: stloc.2
  IL_0060: ldloc.2
  IL_0061: ldstr 0x70000E5B  // "false"
  IL_0066: call 0x0A00004A  // System.String::op_Equality
  IL_006B: brtrue.s IL_007A
  IL_006D: ldloc.2
  IL_006E: ldstr 0x70000E67  // "False"
  IL_0073: call 0x0A00004A  // System.String::op_Equality
  IL_0078: brfalse.s IL_007E
  IL_007A: ldc.i4.1
  IL_007B: stloc.3
  IL_007C: br.s IL_0080
  IL_007E: ldc.i4.0
  IL_007F: stloc.3
  IL_0080: ldloc.3
  IL_0081: brfalse.s IL_0085
  IL_0083: ldnull
  IL_0084: ret
  IL_0085: ldarg.0
  IL_0086: ldfld 0x0400001D  // RuinaModStudio.StageReview.Forge::project
  IL_008B: callvirt 0x0A00005E  // RuinaModStudio.Models.ModProject::get_RootPath
  IL_0090: ldloc.1
  IL_0091: brtrue.s IL_0096
  IL_0093: ldnull
  IL_0094: br.s IL_00CC
  IL_0096: ldloc.1
  IL_0097: ldstr 0x70000E73  // "Path"
  IL_009C: call 0x0A000058  // System.Xml.Linq.XName::op_Implicit
  IL_00A1: call 0x0A00005F  // System.Xml.Linq.XContainer::Element
  IL_00A6: dup
  IL_00A7: brtrue.s IL_00AD
  IL_00A9: pop
  IL_00AA: ldnull
  IL_00AB: br.s IL_00CC
  IL_00AD: call 0x0A0000F5  // System.Xml.Linq.XElement::get_Value
  IL_00B2: callvirt 0x0A00005B  // System.String::Trim
  IL_00B7: ldc.i4.2
  IL_00B8: newarr 0x01000077  // System.Char
  IL_00BD: dup
  IL_00BE: ldc.i4.0
  IL_00BF: ldc.i4.s 92
  IL_00C1: stelem.i2
  IL_00C2: dup
  IL_00C3: ldc.i4.1
  IL_00C4: ldc.i4.s 47
  IL_00C6: stelem.i2
  IL_00C7: callvirt 0x0A000174  // System.String::TrimStart
  IL_00CC: dup
  IL_00CD: brtrue.s IL_00DB
  IL_00CF: pop
  IL_00D0: ldstr 0x70000E7D  // "Data/"
  IL_00D5: ldarg.2
  IL_00D6: call 0x0A000088  // System.String::Concat
  IL_00DB: call 0x06000012  // RuinaModStudio.StageReview.Tools::Local
  IL_00E0: ret
.end

.method 0x06000046 RuinaModStudio.StageReview.Forge::Cards
.header 0x3013 3 0x1100001e
  IL_0000: ldarg.0
  IL_0001: ldstr 0x70000E89  // "CardInfo"
  IL_0006: ldstr 0x70000E9B  // "CardInfo.xml"
  IL_000B: call 0x06000045  // RuinaModStudio.StageReview.Forge::LocalData
  IL_0010: stloc.0
  IL_0011: ldloc.0
  IL_0012: brtrue.s IL_001A
  IL_0014: call 0x2B00002D  // System.Array::Empty
  IL_0019: ret
  IL_001A: ldloc.0
  IL_001B: call 0x0600006A  // RuinaModStudio.StageReview.Roster::Load
  IL_0020: ldstr 0x70000EB5  // "Card"
  IL_0025: call 0x0A000058  // System.Xml.Linq.XName::op_Implicit
  IL_002A: callvirt 0x0A000060  // System.Xml.Linq.XContainer::Elements
  IL_002F: call 0x2B000019  // System.Linq.Enumerable::ToArray
  IL_0034: ret
.end

.method 0x06000048 RuinaModStudio.StageReview.Forge::Listen
.header 0x3013 3 0x0
  IL_0000: ldarg.1
  IL_0001: call 0x0A00004E  // System.IO.File::Exists
  IL_0006: brfalse.s IL_0032
  IL_0008: ldarg.1
  IL_0009: call 0x0A000175  // System.IO.Path::GetExtension
  IL_000E: callvirt 0x0A000176  // System.String::ToLowerInvariant
  IL_0013: ldstr 0x70000EBF  // ".wav"
  IL_0018: call 0x0A00004C  // System.String::op_Inequality
  IL_001D: brtrue.s IL_0032
  IL_001F: ldarg.1
  IL_0020: newobj 0x0A000177  // System.IO.FileInfo::.ctor
  IL_0025: call 0x0A000178  // System.IO.FileInfo::get_Length
  IL_002A: ldc.i4 134217728
  IL_002F: conv.i8
  IL_0030: ble.s IL_003D
  IL_0032: ldstr 0x70000EC9  // "请选择本地 WAV 文件，限 128 MiB。"
  IL_0037: newobj 0x0A000137  // System.Exception::.ctor
  IL_003C: throw
  IL_003D: ldarg.1
  IL_003E: call 0x0A000046  // System.IO.Path::GetFullPath
  IL_0043: ldsfld 0x0A000159  // System.IntPtr::Zero
  IL_0048: ldc.i4 131075
  IL_004D: call 0x06000047  // RuinaModStudio.StageReview.Forge::PlaySound
  IL_0052: brtrue.s IL_005F
  IL_0054: ldstr 0x70000EF9  // "请检查 WAV 编码。"
  IL_0059: newobj 0x0A000137  // System.Exception::.ctor
  IL_005E: throw
  IL_005F: ldarg.0
  IL_0060: ldc.i4.1
  IL_0061: stfld 0x0400002B  // RuinaModStudio.StageReview.Forge::audio
  IL_0066: ret
.end

.method 0x06000049 RuinaModStudio.StageReview.Forge::Browse
.header 0x3013 4 0x1100001f
  IL_0000: newobj 0x06000132  // <>c__DisplayClass54_0::.ctor
  IL_0005: stloc.0
  IL_0006: ldloc.0
  IL_0007: ldarg.0
  IL_0008: stfld 0x040000DB  // <>c__DisplayClass54_0::<>4__this
  IL_000D: ldloc.0
  IL_000E: ldarg.2
  IL_000F: stfld 0x040000DC  // <>c__DisplayClass54_0::ext
  IL_0014: ldloc.0
  IL_0015: ldarg.1
  IL_0016: stfld 0x040000DD  // <>c__DisplayClass54_0::box
  IL_001B: newobj 0x0A000035  // Avalonia.Controls.Button::.ctor
  IL_0020: dup
  IL_0021: ldstr 0x70000F11  // "选取"
  IL_0026: callvirt 0x0A000037  // Avalonia.Controls.ContentControl::set_Content
  IL_002B: dup
  IL_002C: ldloc.0
  IL_002D: ldftn 0x06000133  // <>c__DisplayClass54_0::<Browse>b__0
  IL_0033: newobj 0x0A00003D  // ::.ctor
  IL_0038: callvirt 0x0A00003E  // Avalonia.Controls.Button::add_Click
  IL_003D: ret
.end

.method 0x0600004A RuinaModStudio.StageReview.Forge::Pic
.header 0x301b 5 0x11000020
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04000022  // RuinaModStudio.StageReview.Forge::pics
  IL_0006: ldarg.1
  IL_0007: ldloca.s 0
  IL_0009: callvirt 0x0A0000D1  // ::TryGetValue
  IL_000E: brfalse.s IL_0012
  IL_0010: ldloc.0
  IL_0011: ret
  IL_0012: ldarg.1
  IL_0013: newobj 0x0A000177  // System.IO.FileInfo::.ctor
  IL_0018: call 0x0A000178  // System.IO.FileInfo::get_Length
  IL_001D: ldc.i4 50331648
  IL_0022: conv.i8
  IL_0023: ble.s IL_0030
  IL_0025: ldstr 0x70000F17  // "预览单图上限为 48 MiB。"
  IL_002A: newobj 0x0A000137  // System.Exception::.ctor
  IL_002F: throw
  IL_0030: ldarg.1
  IL_0031: call 0x0A000179  // SkiaSharp.SKCodec::Create
  IL_0036: stloc.2
  IL_0037: ldloc.2
  IL_0038: brfalse.s IL_0061
  IL_003A: ldloc.2
  IL_003B: callvirt 0x0A0000D4  // SkiaSharp.SKCodec::get_Info
  IL_0040: stloc.3
  IL_0041: ldloca.s 3
  IL_0043: call 0x0A0000D5  // SkiaSharp.SKImageInfo::get_Width
  IL_0048: conv.i8
  IL_0049: ldloc.2
  IL_004A: callvirt 0x0A0000D4  // SkiaSharp.SKCodec::get_Info
  IL_004F: stloc.3
  IL_0050: ldloca.s 3
  IL_0052: call 0x0A0000D6  // SkiaSharp.SKImageInfo::get_Height
  IL_0057: conv.i8
  IL_0058: mul
  IL_0059: ldc.i4 17000000
  IL_005E: conv.i8
  IL_005F: ble.s IL_006C
  IL_0061: ldstr 0x70000F37  // "请检查图片尺寸。"
  IL_0066: newobj 0x0A000137  // System.Exception::.ctor
  IL_006B: throw
  IL_006C: leave.s IL_0078
  IL_006E: ldloc.2
  IL_006F: brfalse.s IL_0077
  IL_0071: ldloc.2
  IL_0072: callvirt 0x0A000011  // System.IDisposable::Dispose
  IL_0077: endfinally
  IL_0078: ldarg.1
  IL_0079: call 0x0A000051  // System.IO.File::OpenRead
  IL_007E: stloc.1
  IL_007F: ldarg.0
  IL_0080: ldfld 0x04000022  // RuinaModStudio.StageReview.Forge::pics
  IL_0085: ldarg.1
  IL_0086: ldloc.1
  IL_0087: ldc.i4 1280
  IL_008C: ldarg.1
  IL_008D: call 0x0600004B  // RuinaModStudio.StageReview.Forge::ReadWidth
  IL_0092: call 0x0A00017A  // System.Math::Min
  IL_0097: ldc.i4.4
  IL_0098: call 0x0A00017B  // Avalonia.Media.Imaging.Bitmap::DecodeToWidth
  IL_009D: dup
  IL_009E: stloc.s 4
  IL_00A0: callvirt 0x0A0000E8  // ::set_Item
  IL_00A5: ldloc.s 4
  IL_00A7: stloc.s 4
  IL_00A9: leave.s IL_00B5
  IL_00AB: ldloc.1
  IL_00AC: brfalse.s IL_00B4
  IL_00AE: ldloc.1
  IL_00AF: callvirt 0x0A000011  // System.IDisposable::Dispose
  IL_00B4: endfinally
  IL_00B5: ldloc.s 4
  IL_00B7: ret
.eh.small 2 55 55 110 10 0
.eh.small 2 127 44 171 10 0
.end

.method 0x0600004B RuinaModStudio.StageReview.Forge::ReadWidth
.header 0x301b 1 0x11000021
  IL_0000: ldarg.0
  IL_0001: call 0x0A000179  // SkiaSharp.SKCodec::Create
  IL_0006: stloc.0
  IL_0007: ldloc.0
  IL_0008: callvirt 0x0A0000D4  // SkiaSharp.SKCodec::get_Info
  IL_000D: stloc.1
  IL_000E: ldloca.s 1
  IL_0010: call 0x0A0000D5  // SkiaSharp.SKImageInfo::get_Width
  IL_0015: stloc.2
  IL_0016: leave.s IL_0022
  IL_0018: ldloc.0
  IL_0019: brfalse.s IL_0021
  IL_001B: ldloc.0
  IL_001C: callvirt 0x0A000011  // System.IDisposable::Dispose
  IL_0021: endfinally
  IL_0022: ldloc.2
  IL_0023: ret
.eh.small 2 7 17 24 10 0
.end

.method 0x0600004C RuinaModStudio.StageReview.Forge::Stage
.header 0x2 8 0x0
  IL_0000: newobj 0x0A000098  // Avalonia.Controls.Canvas::.ctor
  IL_0005: dup
  IL_0006: ldc.r8 0x1.9000000000000p+9
  IL_000F: callvirt 0x0A0000A2  // Avalonia.Layout.Layoutable::set_Width
  IL_0014: dup
  IL_0015: ldc.r8 0x1.c200000000000p+8
  IL_001E: callvirt 0x0A000099  // Avalonia.Layout.Layoutable::set_Height
  IL_0023: dup
  IL_0024: ldc.i4.1
  IL_0025: callvirt 0x0A00009A  // Avalonia.Visual::set_ClipToBounds
  IL_002A: dup
  IL_002B: ldstr 0x70000F49  // "#1B1F2A"
  IL_0030: call 0x0600002A  // RuinaModStudio.StageReview.Forge::B
  IL_0035: callvirt 0x0A00009B  // Avalonia.Controls.Panel::set_Background
  IL_003A: ret
.end

.method 0x0600004D RuinaModStudio.StageReview.Forge::Frame
.header 0x2 8 0x0
  IL_0000: newobj 0x0A0000B9  // Avalonia.Controls.Border::.ctor
  IL_0005: dup
  IL_0006: newobj 0x0A0000BD  // Avalonia.Controls.Viewbox::.ctor
  IL_000B: dup
  IL_000C: ldc.i4.2
  IL_000D: callvirt 0x0A0000BE  // Avalonia.Controls.Viewbox::set_Stretch
  IL_0012: dup
  IL_0013: ldarg.0
  IL_0014: callvirt 0x0A0000BF  // Avalonia.Controls.Viewbox::set_Child
  IL_0019: callvirt 0x0A0000C0  // Avalonia.Controls.Decorator::set_Child
  IL_001E: dup
  IL_001F: ldc.r8 0x1.4000000000000p+2
  IL_0028: newobj 0x0A0000BB  // Avalonia.CornerRadius::.ctor
  IL_002D: callvirt 0x0A0000BC  // Avalonia.Controls.Border::set_CornerRadius
  IL_0032: dup
  IL_0033: ldc.i4.1
  IL_0034: callvirt 0x0A00009A  // Avalonia.Visual::set_ClipToBounds
  IL_0039: ret
.end

.method 0x0600004E RuinaModStudio.StageReview.Forge::At
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: ldarg.2
  IL_0002: call 0x0A000092  // Avalonia.Controls.Canvas::SetLeft
  IL_0007: ldarg.1
  IL_0008: ldarg.3
  IL_0009: call 0x0A000093  // Avalonia.Controls.Canvas::SetTop
  IL_000E: ldarg.0
  IL_000F: callvirt 0x0A000031  // Avalonia.Controls.Panel::get_Children
  IL_0014: ldarg.1
  IL_0015: callvirt 0x0A00003F  // ::Add
  IL_001A: ret
.end

.method 0x0600004F RuinaModStudio.StageReview.Forge::Paint
.header 0x3013 4 0x11000022
  IL_0000: newobj 0x0A000101  // Avalonia.Controls.Image::.ctor
  IL_0005: dup
  IL_0006: ldarg.1
  IL_0007: callvirt 0x0A000102  // Avalonia.Controls.Image::set_Source
  IL_000C: dup
  IL_000D: ldarg.s 4
  IL_000F: callvirt 0x0A0000A2  // Avalonia.Layout.Layoutable::set_Width
  IL_0014: dup
  IL_0015: ldarg.s 5
  IL_0017: callvirt 0x0A000099  // Avalonia.Layout.Layoutable::set_Height
  IL_001C: dup
  IL_001D: ldc.i4.1
  IL_001E: callvirt 0x0A000103  // Avalonia.Controls.Image::set_Stretch
  IL_0023: stloc.0
  IL_0024: ldarg.s 6
  IL_0026: brfalse.s IL_0050
  IL_0028: ldloc.0
  IL_0029: ldsfld 0x0A000113  // Avalonia.RelativePoint::Center
  IL_002E: callvirt 0x0A000114  // Avalonia.Visual::set_RenderTransformOrigin
  IL_0033: ldloc.0
  IL_0034: ldc.r8 -0x1.0000000000000p+0
  IL_003D: ldc.r8 0x1.0000000000000p+0
  IL_0046: newobj 0x0A000115  // Avalonia.Media.ScaleTransform::.ctor
  IL_004B: callvirt 0x0A000116  // Avalonia.Visual::set_RenderTransform
  IL_0050: ldarg.0
  IL_0051: ldloc.0
  IL_0052: ldarg.2
  IL_0053: ldarg.3
  IL_0054: call 0x0600004E  // RuinaModStudio.StageReview.Forge::At
  IL_0059: ret
.end

.method 0x06000050 RuinaModStudio.StageReview.Forge::Ident
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldstr 0x70000F59  // "\\A[A-Za-z][A-Za-z0-9_]{0,46}\\z"
  IL_0006: call 0x0A00017C  // System.Text.RegularExpressions.Regex::IsMatch
  IL_000B: brtrue.s IL_0018
  IL_000D: ldstr 0x70000F97  // "名称需由字母开头，仅用英文、数字和下划线。"
  IL_0012: newobj 0x0A000137  // System.Exception::.ctor
  IL_0017: throw
  IL_0018: ldarg.0
  IL_0019: ret
.end

.method 0x06000051 RuinaModStudio.StageReview.Forge::Package
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x0400001D  // RuinaModStudio.StageReview.Forge::project
  IL_0006: callvirt 0x0A00017D  // RuinaModStudio.Models.ModProject::get_Id
  IL_000B: ldnull
  IL_000C: call 0x2B00002E  // System.Text.Json.JsonSerializer::Serialize
  IL_0011: ret
.end

.method 0x06000052 RuinaModStudio.StageReview.Forge::Source
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: ldstr 0x70000FC3  // ".cs"
  IL_0007: call 0x0A000088  // System.String::Concat
  IL_000C: call 0x0A00004D  // System.IO.Path::Combine
  IL_0011: ldarg.2
  IL_0012: ldc.i4.1
  IL_0013: newobj 0x0A00017E  // System.Text.UTF8Encoding::.ctor
  IL_0018: call 0x0A00017F  // System.IO.File::WriteAllText
  IL_001D: ldarg.0
  IL_001E: ldstr 0x70000FCB  // "接入说明.txt"
  IL_0023: call 0x0A00004D  // System.IO.Path::Combine
  IL_0028: ldarg.3
  IL_0029: ldstr 0x70000FDD  // "\n仅导出工程外的制作文件。请在副本中编译并测试，勿将源码与说明打进运行包。"
  IL_002E: call 0x0A000088  // System.String::Concat
  IL_0033: ldc.i4.1
  IL_0034: newobj 0x0A00017E  // System.Text.UTF8Encoding::.ctor
  IL_0039: call 0x0A00017F  // System.IO.File::WriteAllText
  IL_003E: ret
.end

.method 0x06000053 RuinaModStudio.StageReview.Forge::Skins
.header 0x3013 3 0x1100001e
  IL_0000: ldarg.0
  IL_0001: ldfld 0x0400001D  // RuinaModStudio.StageReview.Forge::project
  IL_0006: callvirt 0x0A00005E  // RuinaModStudio.Models.ModProject::get_RootPath
  IL_000B: ldstr 0x70001029  // "Resource"
  IL_0010: ldstr 0x7000103B  // "CharacterSkin"
  IL_0015: call 0x0A00016B  // System.IO.Path::Combine
  IL_001A: stloc.0
  IL_001B: ldloc.0
  IL_001C: call 0x0A00004F  // System.IO.Directory::Exists
  IL_0021: brfalse.s IL_003F
  IL_0023: ldloc.0
  IL_0024: call 0x0A000050  // System.IO.File::GetAttributes
  IL_0029: box 0x0100007B  // System.IO.FileAttributes
  IL_002E: ldc.i4 1024
  IL_0033: box 0x0100007B  // System.IO.FileAttributes
  IL_0038: call 0x0A000180  // System.Enum::HasFlag
  IL_003D: brfalse.s IL_0045
  IL_003F: call 0x2B00002F  // System.Array::Empty
  IL_0044: ret
  IL_0045: ldloc.0
  IL_0046: call 0x0A000181  // System.IO.Directory::GetDirectories
  IL_004B: ldsfld 0x040000AE  // <>c::<>9__64_0
  IL_0050: dup
  IL_0051: brtrue.s IL_006A
  IL_0053: pop
  IL_0054: ldsfld 0x040000A9  // <>c::<>9
  IL_0059: ldftn 0x0600010C  // <>c::<Skins>b__64_0
  IL_005F: newobj 0x0A000172  // ::.ctor
  IL_0064: dup
  IL_0065: stsfld 0x040000AE  // <>c::<>9__64_0
  IL_006A: call 0x2B00002C  // System.Linq.Enumerable::Select
  IL_006F: ldarg.0
  IL_0070: ldftn 0x06000061  // RuinaModStudio.StageReview.Forge::<Skins>b__64_1
  IL_0076: newobj 0x0A00006A  // ::.ctor
  IL_007B: call 0x2B00000B  // System.Linq.Enumerable::Where
  IL_0080: call 0x2B00001C  // System.Linq.Enumerable::ToArray
  IL_0085: ret
.end

.method 0x06000054 RuinaModStudio.StageReview.Forge::Actor
.header 0x3013 7 0x11000023
  IL_0000: ldloca.s 0
  IL_0002: ldarg.0
  IL_0003: stfld 0x040000E0  // <>c__DisplayClass65_0::<>4__this
  IL_0008: ldloca.s 0
  IL_000A: ldarg.2
  IL_000B: stfld 0x040000E1  // <>c__DisplayClass65_0::skin
  IL_0010: ldsfld 0x04000049  // RuinaModStudio.StageReview.ActionPlan::Poses
  IL_0015: ldarg.3
  IL_0016: ldelem.ref
  IL_0017: stloc.1
  IL_0018: ldarg.0
  IL_0019: ldloc.1
  IL_001A: ldloca.s 0
  IL_001C: call 0x06000062  // RuinaModStudio.StageReview.Forge::<Actor>g__FileFor|65_0
  IL_0021: stloc.2
  IL_0022: ldloc.2
  IL_0023: brtrue IL_011D
  IL_0028: ldarg.1
  IL_0029: newobj 0x0A000182  // Avalonia.Controls.Shapes.Ellipse::.ctor
  IL_002E: dup
  IL_002F: ldc.r8 0x1.5800000000000p+6
  IL_0038: callvirt 0x0A0000A2  // Avalonia.Layout.Layoutable::set_Width
  IL_003D: dup
  IL_003E: ldc.r8 0x1.5800000000000p+6
  IL_0047: callvirt 0x0A000099  // Avalonia.Layout.Layoutable::set_Height
  IL_004C: dup
  IL_004D: ldarg.s 5
  IL_004F: brtrue.s IL_0058
  IL_0051: ldstr 0x70001057  // "#6597AC"
  IL_0056: br.s IL_005D
  IL_0058: ldstr 0x70001067  // "#C58957"
  IL_005D: call 0x0600002A  // RuinaModStudio.StageReview.Forge::B
  IL_0062: callvirt 0x0A000183  // Avalonia.Controls.Shapes.Shape::set_Fill
  IL_0067: ldarg.s 4
  IL_0069: ldc.r8 0x1.5800000000000p+5
  IL_0072: sub
  IL_0073: ldc.r8 0x1.8400000000000p+7
  IL_007C: call 0x0600004E  // RuinaModStudio.StageReview.Forge::At
  IL_0081: ldarg.1
  IL_0082: newobj 0x0A0000B9  // Avalonia.Controls.Border::.ctor
  IL_0087: dup
  IL_0088: ldc.r8 0x1.6800000000000p+6
  IL_0091: callvirt 0x0A0000A2  // Avalonia.Layout.Layoutable::set_Width
  IL_0096: dup
  IL_0097: ldc.r8 0x1.6000000000000p+6
  IL_00A0: callvirt 0x0A000099  // Avalonia.Layout.Layoutable::set_Height
  IL_00A5: dup
  IL_00A6: ldc.r8 0x1.6000000000000p+4
  IL_00AF: newobj 0x0A0000BB  // Avalonia.CornerRadius::.ctor
  IL_00B4: callvirt 0x0A0000BC  // Avalonia.Controls.Border::set_CornerRadius
  IL_00B9: dup
  IL_00BA: ldstr 0x70001077  // "#101726"
  IL_00BF: call 0x0600002A  // RuinaModStudio.StageReview.Forge::B
  IL_00C4: callvirt 0x0A0000BA  // Avalonia.Controls.Border::set_Background
  IL_00C9: ldarg.s 4
  IL_00CB: ldc.r8 0x1.6800000000000p+5
  IL_00D4: sub
  IL_00D5: ldc.r8 0x1.0e00000000000p+8
  IL_00DE: call 0x0600004E  // RuinaModStudio.StageReview.Forge::At
  IL_00E3: ldarg.1
  IL_00E4: ldstr 0x70001087  // "缺图  "
  IL_00E9: ldloc.1
  IL_00EA: call 0x0A000088  // System.String::Concat
  IL_00EF: ldc.r8 0x1.2000000000000p+4
  IL_00F8: ldstr 0x70000BEB  // "#D5D8E3"
  IL_00FD: call 0x0600002B  // RuinaModStudio.StageReview.Forge::Label
  IL_0102: ldarg.s 4
  IL_0104: ldc.r8 0x1.d000000000000p+5
  IL_010D: sub
  IL_010E: ldc.r8 0x1.6e00000000000p+8
  IL_0117: call 0x0600004E  // RuinaModStudio.StageReview.Forge::At
  IL_011C: ret
  IL_011D: ldarg.0
  IL_011E: ldloc.2
  IL_011F: call 0x0600004A  // RuinaModStudio.StageReview.Forge::Pic
  IL_0124: stloc.3
  IL_0125: ldc.r8 0x1.8a00000000000p+8
  IL_012E: stloc.s 4
  IL_0130: ldc.i4 394
  IL_0135: ldloc.3
  IL_0136: callvirt 0x0A00010F  // Avalonia.Media.Imaging.Bitmap::get_PixelSize
  IL_013B: stloc.s 7
  IL_013D: ldloca.s 7
  IL_013F: call 0x0A000110  // Avalonia.PixelSize::get_Width
  IL_0144: mul
  IL_0145: conv.r8
  IL_0146: ldloc.3
  IL_0147: callvirt 0x0A00010F  // Avalonia.Media.Imaging.Bitmap::get_PixelSize
  IL_014C: stloc.s 7
  IL_014E: ldloca.s 7
  IL_0150: call 0x0A000111  // Avalonia.PixelSize::get_Height
  IL_0155: conv.r8
  IL_0156: div
  IL_0157: stloc.s 5
  IL_0159: ldarg.1
  IL_015A: ldloc.3
  IL_015B: ldarg.s 4
  IL_015D: ldloc.s 5
  IL_015F: ldc.r8 0x1.0000000000000p+1
  IL_0168: div
  IL_0169: sub
  IL_016A: ldc.r8 0x1.7400000000000p+6
  IL_0173: ldloc.s 5
  IL_0175: ldloc.s 4
  IL_0177: ldarg.s 5
  IL_0179: call 0x0600004F  // RuinaModStudio.StageReview.Forge::Paint
  IL_017E: ldarg.0
  IL_017F: ldloc.1
  IL_0180: ldstr 0x70001091  // "_front"
  IL_0185: call 0x0A000088  // System.String::Concat
  IL_018A: ldloca.s 0
  IL_018C: call 0x06000062  // RuinaModStudio.StageReview.Forge::<Actor>g__FileFor|65_0
  IL_0191: stloc.s 6
  IL_0193: ldloc.s 6
  IL_0195: brfalse.s IL_01C3
  IL_0197: ldarg.1
  IL_0198: ldarg.0
  IL_0199: ldloc.s 6
  IL_019B: call 0x0600004A  // RuinaModStudio.StageReview.Forge::Pic
  IL_01A0: ldarg.s 4
  IL_01A2: ldloc.s 5
  IL_01A4: ldc.r8 0x1.0000000000000p+1
  IL_01AD: div
  IL_01AE: sub
  IL_01AF: ldc.r8 0x1.7400000000000p+6
  IL_01B8: ldloc.s 5
  IL_01BA: ldloc.s 4
  IL_01BC: ldarg.s 5
  IL_01BE: call 0x0600004F  // RuinaModStudio.StageReview.Forge::Paint
  IL_01C3: ret
.end

.method 0x06000055 RuinaModStudio.StageReview.Forge::Motion
.header 0x3013 14 0x11000024
  IL_0000: newobj 0x06000138  // <>c__DisplayClass66_0::.ctor
  IL_0005: stloc.0
  IL_0006: ldloc.0
  IL_0007: ldarg.0
  IL_0008: stfld 0x040000E6  // <>c__DisplayClass66_0::<>4__this
  IL_000D: ldloc.0
  IL_000E: ldarg.0
  IL_000F: call 0x2B000030  // RuinaModStudio.StageReview.Forge::Load
  IL_0014: stfld 0x040000ED  // <>c__DisplayClass66_0::p
  IL_0019: ldarg.0
  IL_001A: call 0x06000053  // RuinaModStudio.StageReview.Forge::Skins
  IL_001F: stloc.1
  IL_0020: ldloc.0
  IL_0021: ldloc.1
  IL_0022: ldloc.1
  IL_0023: ldloc.0
  IL_0024: ldfld 0x040000ED  // <>c__DisplayClass66_0::p
  IL_0029: ldfld 0x04000046  // RuinaModStudio.StageReview.ActionPlan::Left
  IL_002E: call 0x2B000031  // System.Array::IndexOf
  IL_0033: ldc.i4 145
  IL_0038: call 0x06000030  // RuinaModStudio.StageReview.Forge::Combo
  IL_003D: stfld 0x040000E8  // <>c__DisplayClass66_0::actor
  IL_0042: ldloc.0
  IL_0043: ldloc.1
  IL_0044: ldloc.1
  IL_0045: ldloc.0
  IL_0046: ldfld 0x040000ED  // <>c__DisplayClass66_0::p
  IL_004B: ldfld 0x04000047  // RuinaModStudio.StageReview.ActionPlan::Right
  IL_0050: call 0x2B000031  // System.Array::IndexOf
  IL_0055: ldc.i4 145
  IL_005A: call 0x06000030  // RuinaModStudio.StageReview.Forge::Combo
  IL_005F: stfld 0x040000E7  // <>c__DisplayClass66_0::rival
  IL_0064: ldloc.0
  IL_0065: ldloc.0
  IL_0066: ldfld 0x040000ED  // <>c__DisplayClass66_0::p
  IL_006B: ldfld 0x04000045  // RuinaModStudio.StageReview.ActionPlan::Name
  IL_0070: ldc.i4 142
  IL_0075: ldc.i4.0
  IL_0076: call 0x0600002F  // RuinaModStudio.StageReview.Forge::Txt
  IL_007B: stfld 0x040000EE  // <>c__DisplayClass66_0::name
  IL_0080: ldloc.0
  IL_0081: newobj 0x0A000185  // ::.ctor
  IL_0086: stfld 0x040000EB  // <>c__DisplayClass66_0::rows
  IL_008B: ldloc.0
  IL_008C: call 0x2B000025  // System.Array::Empty
  IL_0091: call 0x0600002C  // RuinaModStudio.StageReview.Forge::Column
  IL_0096: stfld 0x040000EC  // <>c__DisplayClass66_0::stack
  IL_009B: ldloc.0
  IL_009C: call 0x0600004C  // RuinaModStudio.StageReview.Forge::Stage
  IL_00A1: stfld 0x040000E5  // <>c__DisplayClass66_0::canvas
  IL_00A6: ldloc.0
  IL_00A7: ldstr 0x7000015F  // ""
  IL_00AC: ldc.r8 0x1.c000000000000p+3
  IL_00B5: ldstr 0x70000BEB  // "#D5D8E3"
  IL_00BA: call 0x0600002B  // RuinaModStudio.StageReview.Forge::Label
  IL_00BF: stfld 0x040000EA  // <>c__DisplayClass66_0::info
  IL_00C4: ldloc.0
  IL_00C5: newobj 0x0A0000A3  // Avalonia.Controls.Slider::.ctor
  IL_00CA: dup
  IL_00CB: ldc.r8 0x0.0p+0
  IL_00D4: callvirt 0x0A0000A4  // Avalonia.Controls.Primitives.RangeBase::set_Minimum
  IL_00D9: dup
  IL_00DA: ldc.r8 0x1.f400000000000p+9
  IL_00E3: callvirt 0x0A0000C2  // Avalonia.Controls.Primitives.RangeBase::set_Maximum
  IL_00E8: dup
  IL_00E9: ldc.r8 0x0.0p+0
  IL_00F2: callvirt 0x0A0000CC  // Avalonia.Controls.Primitives.RangeBase::set_Value
  IL_00F7: stfld 0x040000E4  // <>c__DisplayClass66_0::scrub
  IL_00FC: ldloc.0
  IL_00FD: ldc.i4.3
  IL_00FE: newarr 0x0100006A  // System.String
  IL_0103: dup
  IL_0104: ldc.i4.0
  IL_0105: ldstr 0x7000109F  // "正常速度"
  IL_010A: stelem.ref
  IL_010B: dup
  IL_010C: ldc.i4.1
  IL_010D: ldstr 0x700010A9  // "半速"
  IL_0112: stelem.ref
  IL_0113: dup
  IL_0114: ldc.i4.2
  IL_0115: ldstr 0x700010AF  // "四分之一"
  IL_011A: stelem.ref
  IL_011B: ldc.i4.0
  IL_011C: ldc.i4.s 118
  IL_011E: call 0x06000030  // RuinaModStudio.StageReview.Forge::Combo
  IL_0123: stfld 0x040000F1  // <>c__DisplayClass66_0::slow
  IL_0128: ldloc.0
  IL_0129: ldc.i4.1
  IL_012A: newarr 0x0100006A  // System.String
  IL_012F: dup
  IL_0130: ldc.i4.0
  IL_0131: ldstr 0x700010B9  // "全部骰子"
  IL_0136: stelem.ref
  IL_0137: ldc.i4.0
  IL_0138: ldc.i4.s 120
  IL_013A: call 0x06000030  // RuinaModStudio.StageReview.Forge::Combo
  IL_013F: stfld 0x040000F0  // <>c__DisplayClass66_0::dice
  IL_0144: ldloc.0
  IL_0145: ldarg.0
  IL_0146: call 0x06000046  // RuinaModStudio.StageReview.Forge::Cards
  IL_014B: stfld 0x040000F3  // <>c__DisplayClass66_0::cards
  IL_0150: ldloc.0
  IL_0151: ldloc.0
  IL_0152: ldfld 0x040000F3  // <>c__DisplayClass66_0::cards
  IL_0157: ldsfld 0x040000A6  // <>O::<0>__CardName
  IL_015C: dup
  IL_015D: brtrue.s IL_0172
  IL_015F: pop
  IL_0160: ldnull
  IL_0161: ldftn 0x06000057  // RuinaModStudio.StageReview.Forge::CardName
  IL_0167: newobj 0x0A000063  // ::.ctor
  IL_016C: dup
  IL_016D: stsfld 0x040000A6  // <>O::<0>__CardName
  IL_0172: call 0x2B00000A  // System.Linq.Enumerable::Select
  IL_0177: call 0x2B00001C  // System.Linq.Enumerable::ToArray
  IL_017C: ldc.i4.0
  IL_017D: ldc.i4 184
  IL_0182: call 0x06000030  // RuinaModStudio.StageReview.Forge::Combo
  IL_0187: stfld 0x040000F2  // <>c__DisplayClass66_0::source
  IL_018C: ldloc.0
  IL_018D: ldloc.0
  IL_018E: ldfld 0x040000ED  // <>c__DisplayClass66_0::p
  IL_0193: ldfld 0x04000048  // RuinaModStudio.StageReview.ActionPlan::Items
  IL_0198: stfld 0x040000E2  // <>c__DisplayClass66_0::active
  IL_019D: ldloc.0
  IL_019E: ldc.i4.m1
  IL_019F: stfld 0x040000E9  // <>c__DisplayClass66_0::last
  IL_01A4: ldloc.0
  IL_01A5: ldc.r8 0x1.999999999999ap-4
  IL_01AE: stfld 0x040000E3  // <>c__DisplayClass66_0::length
  IL_01B3: ldloc.0
  IL_01B4: ldfld 0x040000ED  // <>c__DisplayClass66_0::p
  IL_01B9: ldfld 0x04000048  // RuinaModStudio.StageReview.ActionPlan::Items
  IL_01BE: stloc.2
  IL_01BF: ldc.i4.0
  IL_01C0: stloc.3
  IL_01C1: br.s IL_01D4
  IL_01C3: ldloc.2
  IL_01C4: ldloc.3
  IL_01C5: ldelem.ref
  IL_01C6: stloc.s 4
  IL_01C8: ldloc.0
  IL_01C9: ldloc.s 4
  IL_01CB: callvirt 0x0600013A  // <>c__DisplayClass66_0::<Motion>g__Add|1
  IL_01D0: ldloc.3
  IL_01D1: ldc.i4.1
  IL_01D2: add
  IL_01D3: stloc.3
  IL_01D4: ldloc.3
  IL_01D5: ldloc.2
  IL_01D6: ldlen
  IL_01D7: conv.i4
  IL_01D8: blt.s IL_01C3
  IL_01DA: ldloc.0
  IL_01DB: ldc.i4.0
  IL_01DC: stfld 0x040000EF  // <>c__DisplayClass66_0::binding
  IL_01E1: ldarg.0
  IL_01E2: ldloc.0
  IL_01E3: ldftn 0x0600013D  // <>c__DisplayClass66_0::<Motion>b__4
  IL_01E9: newobj 0x0A000151  // System.Action::.ctor
  IL_01EE: stfld 0x04000029  // RuinaModStudio.StageReview.Forge::tick
  IL_01F3: ldloc.0
  IL_01F4: ldfld 0x040000F0  // <>c__DisplayClass66_0::dice
  IL_01F9: ldloc.0
  IL_01FA: ldftn 0x0600013E  // <>c__DisplayClass66_0::<Motion>b__5
  IL_0200: newobj 0x0A0000C6  // ::.ctor
  IL_0205: callvirt 0x0A0000C7  // Avalonia.Controls.Primitives.SelectingItemsControl::add_SelectionChanged
  IL_020A: ldloc.0
  IL_020B: ldfld 0x040000E4  // <>c__DisplayClass66_0::scrub
  IL_0210: ldloc.0
  IL_0211: ldftn 0x0600013F  // <>c__DisplayClass66_0::<Motion>b__6
  IL_0217: newobj 0x0A0000C4  // ::.ctor
  IL_021C: callvirt 0x0A0000C5  // Avalonia.Controls.Primitives.RangeBase::add_ValueChanged
  IL_0221: ldloc.0
  IL_0222: ldfld 0x040000E8  // <>c__DisplayClass66_0::actor
  IL_0227: ldloc.0
  IL_0228: ldftn 0x06000140  // <>c__DisplayClass66_0::<Motion>b__7
  IL_022E: newobj 0x0A0000C6  // ::.ctor
  IL_0233: callvirt 0x0A0000C7  // Avalonia.Controls.Primitives.SelectingItemsControl::add_SelectionChanged
  IL_0238: ldloc.0
  IL_0239: ldfld 0x040000E7  // <>c__DisplayClass66_0::rival
  IL_023E: ldloc.0
  IL_023F: ldftn 0x06000141  // <>c__DisplayClass66_0::<Motion>b__8
  IL_0245: newobj 0x0A0000C6  // ::.ctor
  IL_024A: callvirt 0x0A0000C7  // Avalonia.Controls.Primitives.SelectingItemsControl::add_SelectionChanged
  IL_024F: ldarg.0
  IL_0250: ldloc.0
  IL_0251: ldftn 0x06000143  // <>c__DisplayClass66_0::<Motion>b__10
  IL_0257: newobj 0x0A000151  // System.Action::.ctor
  IL_025C: stfld 0x04000028  // RuinaModStudio.StageReview.Forge::save
  IL_0261: ldarg.0
  IL_0262: ldfld 0x04000020  // RuinaModStudio.StageReview.Forge::left
  IL_0267: ldc.i4.2
  IL_0268: newarr 0x01000038  // Avalonia.Controls.Control
  IL_026D: dup
  IL_026E: ldc.i4.0
  IL_026F: ldc.i4.3
  IL_0270: newarr 0x01000038  // Avalonia.Controls.Control
  IL_0275: dup
  IL_0276: ldc.i4.0
  IL_0277: ldc.i4.2
  IL_0278: newarr 0x01000038  // Avalonia.Controls.Control
  IL_027D: dup
  IL_027E: ldc.i4.0
  IL_027F: ldstr 0x700010C3  // "脚本前缀"
  IL_0284: ldloc.0
  IL_0285: ldfld 0x040000EE  // <>c__DisplayClass66_0::name
  IL_028A: call 0x06000035  // RuinaModStudio.StageReview.Forge::Box
  IL_028F: stelem.ref
  IL_0290: dup
  IL_0291: ldc.i4.1
  IL_0292: ldarg.0
  IL_0293: ldstr 0x700010CD  // "添加动作"
  IL_0298: ldloc.0
  IL_0299: ldftn 0x06000144  // <>c__DisplayClass66_0::<Motion>b__11
  IL_029F: newobj 0x0A000151  // System.Action::.ctor
  IL_02A4: ldnull
  IL_02A5: call 0x06000039  // RuinaModStudio.StageReview.Forge::Btn
  IL_02AA: stelem.ref
  IL_02AB: call 0x0600002D  // RuinaModStudio.StageReview.Forge::Row
  IL_02B0: stelem.ref
  IL_02B1: dup
  IL_02B2: ldc.i4.1
  IL_02B3: ldc.i4.2
  IL_02B4: newarr 0x01000038  // Avalonia.Controls.Control
  IL_02B9: dup
  IL_02BA: ldc.i4.0
  IL_02BB: ldloc.0
  IL_02BC: ldfld 0x040000F2  // <>c__DisplayClass66_0::source
  IL_02C1: stelem.ref
  IL_02C2: dup
  IL_02C3: ldc.i4.1
  IL_02C4: ldarg.0
  IL_02C5: ldstr 0x700010D7  // "按书页重建序列"
  IL_02CA: ldloc.0
  IL_02CB: ldftn 0x06000142  // <>c__DisplayClass66_0::<Motion>g__Import|9
  IL_02D1: newobj 0x0A000151  // System.Action::.ctor
  IL_02D6: ldnull
  IL_02D7: call 0x06000039  // RuinaModStudio.StageReview.Forge::Btn
  IL_02DC: stelem.ref
  IL_02DD: call 0x0600002D  // RuinaModStudio.StageReview.Forge::Row
  IL_02E2: stelem.ref
  IL_02E3: dup
  IL_02E4: ldc.i4.2
  IL_02E5: ldstr 0x700010E7  // "重建会替换左侧草稿。同一骰子按上下顺序执行。每骰只设一次命中。"
  IL_02EA: ldc.r8 0x1.a000000000000p+3
  IL_02F3: ldstr 0x70000BEB  // "#D5D8E3"
  IL_02F8: call 0x0600002B  // RuinaModStudio.StageReview.Forge::Label
  IL_02FD: stelem.ref
  IL_02FE: call 0x0600002E  // RuinaModStudio.StageReview.Forge::Card
  IL_0303: stelem.ref
  IL_0304: dup
  IL_0305: ldc.i4.1
  IL_0306: ldloc.0
  IL_0307: ldfld 0x040000EC  // <>c__DisplayClass66_0::stack
  IL_030C: stelem.ref
  IL_030D: call 0x06000036  // RuinaModStudio.StageReview.Forge::Put
  IL_0312: ldarg.0
  IL_0313: ldfld 0x04000021  // RuinaModStudio.StageReview.Forge::right
  IL_0318: ldc.i4.1
  IL_0319: newarr 0x01000038  // Avalonia.Controls.Control
  IL_031E: dup
  IL_031F: ldc.i4.0
  IL_0320: ldc.i4.7
  IL_0321: newarr 0x01000038  // Avalonia.Controls.Control
  IL_0326: dup
  IL_0327: ldc.i4.0
  IL_0328: ldc.i4.2
  IL_0329: newarr 0x01000038  // Avalonia.Controls.Control
  IL_032E: dup
  IL_032F: ldc.i4.0
  IL_0330: ldstr 0x70001127  // "我方外观"
  IL_0335: ldloc.0
  IL_0336: ldfld 0x040000E8  // <>c__DisplayClass66_0::actor
  IL_033B: call 0x06000035  // RuinaModStudio.StageReview.Forge::Box
  IL_0340: stelem.ref
  IL_0341: dup
  IL_0342: ldc.i4.1
  IL_0343: ldstr 0x70001131  // "对方外观"
  IL_0348: ldloc.0
  IL_0349: ldfld 0x040000E7  // <>c__DisplayClass66_0::rival
  IL_034E: call 0x06000035  // RuinaModStudio.StageReview.Forge::Box
  IL_0353: stelem.ref
  IL_0354: call 0x0600002D  // RuinaModStudio.StageReview.Forge::Row
  IL_0359: stelem.ref
  IL_035A: dup
  IL_035B: ldc.i4.1
  IL_035C: ldloc.0
  IL_035D: ldfld 0x040000E5  // <>c__DisplayClass66_0::canvas
  IL_0362: call 0x0600004D  // RuinaModStudio.StageReview.Forge::Frame
  IL_0367: stelem.ref
  IL_0368: dup
  IL_0369: ldc.i4.2
  IL_036A: ldloc.0
  IL_036B: ldfld 0x040000E4  // <>c__DisplayClass66_0::scrub
  IL_0370: stelem.ref
  IL_0371: dup
  IL_0372: ldc.i4.3
  IL_0373: ldloc.0
  IL_0374: ldfld 0x040000EA  // <>c__DisplayClass66_0::info
  IL_0379: stelem.ref
  IL_037A: dup
  IL_037B: ldc.i4.4
  IL_037C: ldc.i4.2
  IL_037D: newarr 0x01000038  // Avalonia.Controls.Control
  IL_0382: dup
  IL_0383: ldc.i4.0
  IL_0384: ldloc.0
  IL_0385: ldfld 0x040000F0  // <>c__DisplayClass66_0::dice
  IL_038A: stelem.ref
  IL_038B: dup
  IL_038C: ldc.i4.1
  IL_038D: ldloc.0
  IL_038E: ldfld 0x040000F1  // <>c__DisplayClass66_0::slow
  IL_0393: stelem.ref
  IL_0394: call 0x0600002D  // RuinaModStudio.StageReview.Forge::Row
  IL_0399: stelem.ref
  IL_039A: dup
  IL_039B: ldc.i4.5
  IL_039C: ldc.i4.4
  IL_039D: newarr 0x01000038  // Avalonia.Controls.Control
  IL_03A2: dup
  IL_03A3: ldc.i4.0
  IL_03A4: ldarg.0
  IL_03A5: ldstr 0x7000113B  // "刷新"
  IL_03AA: ldloc.0
  IL_03AB: ldftn 0x0600013C  // <>c__DisplayClass66_0::<Motion>g__Refresh|3
  IL_03B1: newobj 0x0A000151  // System.Action::.ctor
  IL_03B6: ldstr 0x70001141  // "MotionRefresh"
  IL_03BB: call 0x06000039  // RuinaModStudio.StageReview.Forge::Btn
  IL_03C0: stelem.ref
  IL_03C1: dup
  IL_03C2: ldc.i4.1
  IL_03C3: ldarg.0
  IL_03C4: ldstr 0x7000115D  // "从头播放"
  IL_03C9: ldloc.0
  IL_03CA: ldftn 0x06000145  // <>c__DisplayClass66_0::<Motion>b__12
  IL_03D0: newobj 0x0A000151  // System.Action::.ctor
  IL_03D5: ldstr 0x70001167  // "MotionPlay"
  IL_03DA: call 0x06000039  // RuinaModStudio.StageReview.Forge::Btn
  IL_03DF: stelem.ref
  IL_03E0: dup
  IL_03E1: ldc.i4.2
  IL_03E2: ldarg.0
  IL_03E3: ldstr 0x7000117D  // "暂停 / 继续"
  IL_03E8: ldloc.0
  IL_03E9: ldftn 0x06000146  // <>c__DisplayClass66_0::<Motion>b__13
  IL_03EF: newobj 0x0A000151  // System.Action::.ctor
  IL_03F4: ldnull
  IL_03F5: call 0x06000039  // RuinaModStudio.StageReview.Forge::Btn
  IL_03FA: stelem.ref
  IL_03FB: dup
  IL_03FC: ldc.i4.3
  IL_03FD: ldarg.0
  IL_03FE: ldstr 0x7000118D  // "导出动作"
  IL_0403: ldloc.0
  IL_0404: ldftn 0x06000147  // <>c__DisplayClass66_0::<Motion>b__14
  IL_040A: newobj 0x0A000151  // System.Action::.ctor
  IL_040F: ldstr 0x70001197  // "SaveMotion"
  IL_0414: call 0x06000039  // RuinaModStudio.StageReview.Forge::Btn
  IL_0419: stelem.ref
  IL_041A: call 0x0600002D  // RuinaModStudio.StageReview.Forge::Row
  IL_041F: stelem.ref
  IL_0420: dup
  IL_0421: ldc.i4.6
  IL_0422: ldstr 0x700011AD  // "按统一脚线近似显示整身外观。时间轴用延时估算，实际位移、速度、换头和特效由游戏决定。命中时机与双方姿势会导出，坐标、示意光效、WAV 只用于预览。"
  IL_0427: ldc.r8 0x1.a000000000000p+3
  IL_0430: ldstr 0x70000BEB  // "#D5D8E3"
  IL_0435: call 0x0600002B  // RuinaModStudio.StageReview.Forge::Label
  IL_043A: stelem.ref
  IL_043B: call 0x0600002E  // RuinaModStudio.StageReview.Forge::Card
  IL_0440: stelem.ref
  IL_0441: call 0x06000036  // RuinaModStudio.StageReview.Forge::Put
  IL_0446: ldloc.0
  IL_0447: callvirt 0x0600013C  // <>c__DisplayClass66_0::<Motion>g__Refresh|3
  IL_044C: ret
.end

.method 0x06000056 RuinaModStudio.StageReview.Forge::Map
.header 0x3013 14 0x11000025
  IL_0000: newobj 0x06000155  // <>c__DisplayClass67_0::.ctor
  IL_0005: stloc.0
  IL_0006: ldloc.0
  IL_0007: ldarg.0
  IL_0008: stfld 0x0400010D  // <>c__DisplayClass67_0::<>4__this
  IL_000D: ldloc.0
  IL_000E: ldarg.0
  IL_000F: call 0x2B000032  // RuinaModStudio.StageReview.Forge::Load
  IL_0014: stfld 0x04000108  // <>c__DisplayClass67_0::p
  IL_0019: ldloc.0
  IL_001A: ldloc.0
  IL_001B: ldfld 0x04000108  // <>c__DisplayClass67_0::p
  IL_0020: ldfld 0x0400004C  // RuinaModStudio.StageReview.MapPlan::Name
  IL_0025: ldc.i4 172
  IL_002A: ldc.i4.0
  IL_002B: call 0x0600002F  // RuinaModStudio.StageReview.Forge::Txt
  IL_0030: stfld 0x04000109  // <>c__DisplayClass67_0::name
  IL_0035: ldloc.0
  IL_0036: ldc.i4.s 9
  IL_0038: newarr 0x0100006A  // System.String
  IL_003D: dup
  IL_003E: ldc.i4.0
  IL_003F: ldstr 0x70001242  // "背景"
  IL_0044: stelem.ref
  IL_0045: dup
  IL_0046: ldc.i4.1
  IL_0047: ldstr 0x70001248  // "地面"
  IL_004C: stelem.ref
  IL_004D: dup
  IL_004E: ldc.i4.2
  IL_004F: ldstr 0x7000124E  // "附层"
  IL_0054: stelem.ref
  IL_0055: dup
  IL_0056: ldc.i4.3
  IL_0057: ldstr 0x70001254  // "破损一"
  IL_005C: stelem.ref
  IL_005D: dup
  IL_005E: ldc.i4.4
  IL_005F: ldstr 0x7000125C  // "破损二"
  IL_0064: stelem.ref
  IL_0065: dup
  IL_0066: ldc.i4.5
  IL_0067: ldstr 0x70001264  // "破损三"
  IL_006C: stelem.ref
  IL_006D: dup
  IL_006E: ldc.i4.6
  IL_006F: ldstr 0x7000126C  // "情感一"
  IL_0074: stelem.ref
  IL_0075: dup
  IL_0076: ldc.i4.7
  IL_0077: ldstr 0x70001274  // "情感二"
  IL_007C: stelem.ref
  IL_007D: dup
  IL_007E: ldc.i4.8
  IL_007F: ldstr 0x7000127C  // "情感三"
  IL_0084: stelem.ref
  IL_0085: stfld 0x04000110  // <>c__DisplayClass67_0::titles
  IL_008A: ldloc.0
  IL_008B: ldloc.0
  IL_008C: ldfld 0x04000108  // <>c__DisplayClass67_0::p
  IL_0091: ldfld 0x0400004D  // RuinaModStudio.StageReview.MapPlan::Files
  IL_0096: ldsfld 0x040000B5  // <>c::<>9__67_0
  IL_009B: dup
  IL_009C: brtrue.s IL_00B5
  IL_009E: pop
  IL_009F: ldsfld 0x040000A9  // <>c::<>9
  IL_00A4: ldftn 0x06000113  // <>c::<Map>b__67_0
  IL_00AA: newobj 0x0A000186  // ::.ctor
  IL_00AF: dup
  IL_00B0: stsfld 0x040000B5  // <>c::<>9__67_0
  IL_00B5: call 0x2B000033  // System.Linq.Enumerable::Select
  IL_00BA: call 0x2B000034  // System.Linq.Enumerable::ToArray
  IL_00BF: stfld 0x0400010A  // <>c__DisplayClass67_0::files
  IL_00C4: ldloc.0
  IL_00C5: ldloc.0
  IL_00C6: ldfld 0x04000108  // <>c__DisplayClass67_0::p
  IL_00CB: ldfld 0x0400004E  // RuinaModStudio.StageReview.MapPlan::Offsets
  IL_00D0: ldsfld 0x040000B6  // <>c::<>9__67_1
  IL_00D5: dup
  IL_00D6: brtrue.s IL_00EF
  IL_00D8: pop
  IL_00D9: ldsfld 0x040000A9  // <>c::<>9
  IL_00DE: ldftn 0x06000114  // <>c::<Map>b__67_1
  IL_00E4: newobj 0x0A000187  // ::.ctor
  IL_00E9: dup
  IL_00EA: stsfld 0x040000B6  // <>c::<>9__67_1
  IL_00EF: call 0x2B000035  // System.Linq.Enumerable::Select
  IL_00F4: call 0x2B000034  // System.Linq.Enumerable::ToArray
  IL_00F9: stfld 0x0400010B  // <>c__DisplayClass67_0::offsets
  IL_00FE: ldloc.0
  IL_00FF: call 0x0600004C  // RuinaModStudio.StageReview.Forge::Stage
  IL_0104: stfld 0x0400010C  // <>c__DisplayClass67_0::canvas
  IL_0109: ldloc.0
  IL_010A: ldc.i4.4
  IL_010B: newarr 0x0100006A  // System.String
  IL_0110: dup
  IL_0111: ldc.i4.0
  IL_0112: ldstr 0x70001284  // "无破损"
  IL_0117: stelem.ref
  IL_0118: dup
  IL_0119: ldc.i4.1
  IL_011A: ldstr 0x70001254  // "破损一"
  IL_011F: stelem.ref
  IL_0120: dup
  IL_0121: ldc.i4.2
  IL_0122: ldstr 0x7000125C  // "破损二"
  IL_0127: stelem.ref
  IL_0128: dup
  IL_0129: ldc.i4.3
  IL_012A: ldstr 0x70001264  // "破损三"
  IL_012F: stelem.ref
  IL_0130: ldc.i4.0
  IL_0131: ldc.i4.s 122
  IL_0133: call 0x06000030  // RuinaModStudio.StageReview.Forge::Combo
  IL_0138: stfld 0x0400010E  // <>c__DisplayClass67_0::scratch
  IL_013D: ldloc.0
  IL_013E: newobj 0x0A00009C  // Avalonia.Controls.CheckBox::.ctor
  IL_0143: dup
  IL_0144: ldstr 0x7000128C  // "站位参考"
  IL_0149: callvirt 0x0A000037  // Avalonia.Controls.ContentControl::set_Content
  IL_014E: dup
  IL_014F: ldc.i4.1
  IL_0150: newobj 0x0A00009D  // ::.ctor
  IL_0155: callvirt 0x0A00009E  // Avalonia.Controls.Primitives.ToggleButton::set_IsChecked
  IL_015A: stfld 0x04000111  // <>c__DisplayClass67_0::guides
  IL_015F: ldloc.0
  IL_0160: ldc.i4.0
  IL_0161: ldc.i4.3
  IL_0162: call 0x0A000188  // System.Linq.Enumerable::Range
  IL_0167: ldsfld 0x040000B7  // <>c::<>9__67_2
  IL_016C: dup
  IL_016D: brtrue.s IL_0186
  IL_016F: pop
  IL_0170: ldsfld 0x040000A9  // <>c::<>9
  IL_0175: ldftn 0x06000115  // <>c::<Map>b__67_2
  IL_017B: newobj 0x0A000189  // ::.ctor
  IL_0180: dup
  IL_0181: stsfld 0x040000B7  // <>c::<>9__67_2
  IL_0186: call 0x2B000036  // System.Linq.Enumerable::Select
  IL_018B: call 0x2B000037  // System.Linq.Enumerable::ToArray
  IL_0190: stfld 0x0400010F  // <>c__DisplayClass67_0::visible
  IL_0195: ldloc.0
  IL_0196: ldstr 0x7000015F  // ""
  IL_019B: ldc.r8 0x1.c000000000000p+3
  IL_01A4: ldstr 0x70000BEB  // "#D5D8E3"
  IL_01A9: call 0x0600002B  // RuinaModStudio.StageReview.Forge::Label
  IL_01AE: stfld 0x04000112  // <>c__DisplayClass67_0::info
  IL_01B3: ldarg.0
  IL_01B4: ldloc.0
  IL_01B5: ldftn 0x0600015B  // <>c__DisplayClass67_0::<Map>b__6
  IL_01BB: newobj 0x0A000151  // System.Action::.ctor
  IL_01C0: stfld 0x04000028  // RuinaModStudio.StageReview.Forge::save
  IL_01C5: ldarg.0
  IL_01C6: ldfld 0x04000020  // RuinaModStudio.StageReview.Forge::left
  IL_01CB: ldc.i4.1
  IL_01CC: newarr 0x01000038  // Avalonia.Controls.Control
  IL_01D1: dup
  IL_01D2: ldc.i4.0
  IL_01D3: ldc.i4.2
  IL_01D4: newarr 0x01000038  // Avalonia.Controls.Control
  IL_01D9: dup
  IL_01DA: ldc.i4.0
  IL_01DB: ldstr 0x70001296  // "地图与素材"
  IL_01E0: ldc.r8 0x1.1000000000000p+4
  IL_01E9: ldstr 0x70000D53  // "#FFD499"
  IL_01EE: call 0x0600002B  // RuinaModStudio.StageReview.Forge::Label
  IL_01F3: stelem.ref
  IL_01F4: dup
  IL_01F5: ldc.i4.1
  IL_01F6: ldstr 0x700012A2  // "唯一目录名"
  IL_01FB: ldloc.0
  IL_01FC: ldfld 0x04000109  // <>c__DisplayClass67_0::name
  IL_0201: call 0x06000035  // RuinaModStudio.StageReview.Forge::Box
  IL_0206: stelem.ref
  IL_0207: call 0x0600002E  // RuinaModStudio.StageReview.Forge::Card
  IL_020C: stelem.ref
  IL_020D: call 0x06000036  // RuinaModStudio.StageReview.Forge::Put
  IL_0212: ldc.i4.0
  IL_0213: stloc.1
  IL_0214: br IL_0387
  IL_0219: newobj 0x0600015F  // <>c__DisplayClass67_1::.ctor
  IL_021E: stloc.2
  IL_021F: ldloc.2
  IL_0220: ldloc.0
  IL_0221: stfld 0x04000116  // <>c__DisplayClass67_1::CS$<>8__locals1
  IL_0226: ldloc.2
  IL_0227: ldloc.2
  IL_0228: ldfld 0x04000116  // <>c__DisplayClass67_1::CS$<>8__locals1
  IL_022D: ldfld 0x0400010A  // <>c__DisplayClass67_0::files
  IL_0232: ldloc.1
  IL_0233: ldelem.ref
  IL_0234: stfld 0x04000115  // <>c__DisplayClass67_1::box
  IL_0239: ldloc.1
  IL_023A: stloc.3
  IL_023B: ldc.i4.1
  IL_023C: newarr 0x01000038  // Avalonia.Controls.Control
  IL_0241: dup
  IL_0242: ldc.i4.0
  IL_0243: ldc.i4.3
  IL_0244: newarr 0x01000038  // Avalonia.Controls.Control
  IL_0249: dup
  IL_024A: ldc.i4.0
  IL_024B: ldloc.2
  IL_024C: ldfld 0x04000116  // <>c__DisplayClass67_1::CS$<>8__locals1
  IL_0251: ldfld 0x04000110  // <>c__DisplayClass67_0::titles
  IL_0256: ldloc.3
  IL_0257: ldelem.ref
  IL_0258: ldc.r8 0x1.c000000000000p+3
  IL_0261: ldstr 0x70000BEB  // "#D5D8E3"
  IL_0266: call 0x0600002B  // RuinaModStudio.StageReview.Forge::Label
  IL_026B: stelem.ref
  IL_026C: dup
  IL_026D: ldc.i4.1
  IL_026E: ldloc.2
  IL_026F: ldfld 0x04000115  // <>c__DisplayClass67_1::box
  IL_0274: stelem.ref
  IL_0275: dup
  IL_0276: ldc.i4.2
  IL_0277: ldarg.0
  IL_0278: ldloc.2
  IL_0279: ldfld 0x04000115  // <>c__DisplayClass67_1::box
  IL_027E: ldloc.1
  IL_027F: ldc.i4.6
  IL_0280: blt.s IL_0289
  IL_0282: ldstr 0x700012AE  // "wav"
  IL_0287: br.s IL_028E
  IL_0289: ldstr 0x700012B6  // "png"
  IL_028E: call 0x06000049  // RuinaModStudio.StageReview.Forge::Browse
  IL_0293: stelem.ref
  IL_0294: call 0x0600002D  // RuinaModStudio.StageReview.Forge::Row
  IL_0299: stelem.ref
  IL_029A: call 0x0600002C  // RuinaModStudio.StageReview.Forge::Column
  IL_029F: stloc.s 4
  IL_02A1: ldloc.1
  IL_02A2: ldc.i4.3
  IL_02A3: bge.s IL_030A
  IL_02A5: ldloc.s 4
  IL_02A7: ldc.i4.1
  IL_02A8: newarr 0x01000038  // Avalonia.Controls.Control
  IL_02AD: dup
  IL_02AE: ldc.i4.0
  IL_02AF: ldc.i4.3
  IL_02B0: newarr 0x01000038  // Avalonia.Controls.Control
  IL_02B5: dup
  IL_02B6: ldc.i4.0
  IL_02B7: ldstr 0x700012BE  // "锚点 X"
  IL_02BC: ldloc.2
  IL_02BD: ldfld 0x04000116  // <>c__DisplayClass67_1::CS$<>8__locals1
  IL_02C2: ldfld 0x0400010B  // <>c__DisplayClass67_0::offsets
  IL_02C7: ldc.i4.2
  IL_02C8: ldloc.1
  IL_02C9: mul
  IL_02CA: ldelem.ref
  IL_02CB: call 0x06000035  // RuinaModStudio.StageReview.Forge::Box
  IL_02D0: stelem.ref
  IL_02D1: dup
  IL_02D2: ldc.i4.1
  IL_02D3: ldstr 0x700012C8  // "锚点 Y"
  IL_02D8: ldloc.2
  IL_02D9: ldfld 0x04000116  // <>c__DisplayClass67_1::CS$<>8__locals1
  IL_02DE: ldfld 0x0400010B  // <>c__DisplayClass67_0::offsets
  IL_02E3: ldc.i4.2
  IL_02E4: ldloc.1
  IL_02E5: mul
  IL_02E6: ldc.i4.1
  IL_02E7: add
  IL_02E8: ldelem.ref
  IL_02E9: call 0x06000035  // RuinaModStudio.StageReview.Forge::Box
  IL_02EE: stelem.ref
  IL_02EF: dup
  IL_02F0: ldc.i4.2
  IL_02F1: ldloc.2
  IL_02F2: ldfld 0x04000116  // <>c__DisplayClass67_1::CS$<>8__locals1
  IL_02F7: ldfld 0x0400010F  // <>c__DisplayClass67_0::visible
  IL_02FC: ldloc.1
  IL_02FD: ldelem.ref
  IL_02FE: stelem.ref
  IL_02FF: call 0x0600002D  // RuinaModStudio.StageReview.Forge::Row
  IL_0304: stelem.ref
  IL_0305: call 0x06000036  // RuinaModStudio.StageReview.Forge::Put
  IL_030A: ldloc.1
  IL_030B: ldc.i4.6
  IL_030C: blt.s IL_035F
  IL_030E: ldloc.s 4
  IL_0310: ldc.i4.1
  IL_0311: newarr 0x01000038  // Avalonia.Controls.Control
  IL_0316: dup
  IL_0317: ldc.i4.0
  IL_0318: ldc.i4.2
  IL_0319: newarr 0x01000038  // Avalonia.Controls.Control
  IL_031E: dup
  IL_031F: ldc.i4.0
  IL_0320: ldarg.0
  IL_0321: ldstr 0x700012D2  // "试听"
  IL_0326: ldloc.2
  IL_0327: ldftn 0x06000160  // <>c__DisplayClass67_1::<Map>b__13
  IL_032D: newobj 0x0A000151  // System.Action::.ctor
  IL_0332: ldnull
  IL_0333: call 0x06000039  // RuinaModStudio.StageReview.Forge::Btn
  IL_0338: stelem.ref
  IL_0339: dup
  IL_033A: ldc.i4.1
  IL_033B: ldarg.0
  IL_033C: ldstr 0x700012D8  // "停止"
  IL_0341: ldarg.0
  IL_0342: ldftn 0x0600003C  // RuinaModStudio.StageReview.Forge::Stop
  IL_0348: newobj 0x0A000151  // System.Action::.ctor
  IL_034D: ldnull
  IL_034E: call 0x06000039  // RuinaModStudio.StageReview.Forge::Btn
  IL_0353: stelem.ref
  IL_0354: call 0x0600002D  // RuinaModStudio.StageReview.Forge::Row
  IL_0359: stelem.ref
  IL_035A: call 0x06000036  // RuinaModStudio.StageReview.Forge::Put
  IL_035F: ldarg.0
  IL_0360: ldfld 0x04000020  // RuinaModStudio.StageReview.Forge::left
  IL_0365: ldc.i4.1
  IL_0366: newarr 0x01000038  // Avalonia.Controls.Control
  IL_036B: dup
  IL_036C: ldc.i4.0
  IL_036D: ldc.i4.1
  IL_036E: newarr 0x01000038  // Avalonia.Controls.Control
  IL_0373: dup
  IL_0374: ldc.i4.0
  IL_0375: ldloc.s 4
  IL_0377: stelem.ref
  IL_0378: call 0x0600002E  // RuinaModStudio.StageReview.Forge::Card
  IL_037D: stelem.ref
  IL_037E: call 0x06000036  // RuinaModStudio.StageReview.Forge::Put
  IL_0383: ldloc.1
  IL_0384: ldc.i4.1
  IL_0385: add
  IL_0386: stloc.1
  IL_0387: ldloc.1
  IL_0388: ldloc.0
  IL_0389: ldfld 0x0400010A  // <>c__DisplayClass67_0::files
  IL_038E: ldlen
  IL_038F: conv.i4
  IL_0390: blt IL_0219
  IL_0395: ldarg.0
  IL_0396: ldfld 0x04000021  // RuinaModStudio.StageReview.Forge::right
  IL_039B: ldc.i4.1
  IL_039C: newarr 0x01000038  // Avalonia.Controls.Control
  IL_03A1: dup
  IL_03A2: ldc.i4.0
  IL_03A3: ldc.i4.6
  IL_03A4: newarr 0x01000038  // Avalonia.Controls.Control
  IL_03A9: dup
  IL_03AA: ldc.i4.0
  IL_03AB: ldc.i4.2
  IL_03AC: newarr 0x01000038  // Avalonia.Controls.Control
  IL_03B1: dup
  IL_03B2: ldc.i4.0
  IL_03B3: ldloc.0
  IL_03B4: ldfld 0x0400010E  // <>c__DisplayClass67_0::scratch
  IL_03B9: stelem.ref
  IL_03BA: dup
  IL_03BB: ldc.i4.1
  IL_03BC: ldloc.0
  IL_03BD: ldfld 0x04000111  // <>c__DisplayClass67_0::guides
  IL_03C2: stelem.ref
  IL_03C3: call 0x0600002D  // RuinaModStudio.StageReview.Forge::Row
  IL_03C8: stelem.ref
  IL_03C9: dup
  IL_03CA: ldc.i4.1
  IL_03CB: ldloc.0
  IL_03CC: ldfld 0x0400010C  // <>c__DisplayClass67_0::canvas
  IL_03D1: call 0x0600004D  // RuinaModStudio.StageReview.Forge::Frame
  IL_03D6: stelem.ref
  IL_03D7: dup
  IL_03D8: ldc.i4.2
  IL_03D9: ldloc.0
  IL_03DA: ldfld 0x04000112  // <>c__DisplayClass67_0::info
  IL_03DF: stelem.ref
  IL_03E0: dup
  IL_03E1: ldc.i4.3
  IL_03E2: ldc.i4.2
  IL_03E3: newarr 0x01000038  // Avalonia.Controls.Control
  IL_03E8: dup
  IL_03E9: ldc.i4.0
  IL_03EA: ldarg.0
  IL_03EB: ldstr 0x700012DE  // "更新画面"
  IL_03F0: ldloc.0
  IL_03F1: ldftn 0x06000157  // <>c__DisplayClass67_0::<Map>g__Preview|4
  IL_03F7: newobj 0x0A000151  // System.Action::.ctor
  IL_03FC: ldstr 0x700012E8  // "MapRefresh"
  IL_0401: call 0x06000039  // RuinaModStudio.StageReview.Forge::Btn
  IL_0406: stelem.ref
  IL_0407: dup
  IL_0408: ldc.i4.1
  IL_0409: ldarg.0
  IL_040A: ldstr 0x700012FE  // "导出地图与接入代码"
  IL_040F: ldloc.0
  IL_0410: ldftn 0x06000158  // <>c__DisplayClass67_0::<Map>g__Write|5
  IL_0416: newobj 0x0A000151  // System.Action::.ctor
  IL_041B: ldstr 0x70001312  // "SaveMap"
  IL_0420: call 0x06000039  // RuinaModStudio.StageReview.Forge::Btn
  IL_0425: stelem.ref
  IL_0426: call 0x0600002D  // RuinaModStudio.StageReview.Forge::Row
  IL_042B: stelem.ref
  IL_042C: dup
  IL_042D: ldc.i4.4
  IL_042E: ldstr 0x70001322  // "坐标范围 0 至 1，按左下角为原点估算。破损贴花固定在中心供对位。游戏镜头、景深与实际破损位置需实机核对。"
  IL_0433: ldc.r8 0x1.c000000000000p+3
  IL_043C: ldstr 0x70000BEB  // "#D5D8E3"
  IL_0441: call 0x0600002B  // RuinaModStudio.StageReview.Forge::Label
  IL_0446: stelem.ref
  IL_0447: dup
  IL_0448: ldc.i4.5
  IL_0449: ldstr 0x70001390  // "需要 CustomMapUtility。背景和地面必选，附层与破损可选。音乐请使用三份本地 WAV 或全部留空。导出不安装运行库。"
  IL_044E: ldc.r8 0x1.a000000000000p+3
  IL_0457: ldstr 0x70000BEB  // "#D5D8E3"
  IL_045C: call 0x0600002B  // RuinaModStudio.StageReview.Forge::Label
  IL_0461: stelem.ref
  IL_0462: call 0x0600002E  // RuinaModStudio.StageReview.Forge::Card
  IL_0467: stelem.ref
  IL_0468: call 0x06000036  // RuinaModStudio.StageReview.Forge::Put
  IL_046D: ldloc.0
  IL_046E: ldfld 0x0400010E  // <>c__DisplayClass67_0::scratch
  IL_0473: ldloc.0
  IL_0474: ldftn 0x0600015C  // <>c__DisplayClass67_0::<Map>b__7
  IL_047A: newobj 0x0A0000C6  // ::.ctor
  IL_047F: callvirt 0x0A0000C7  // Avalonia.Controls.Primitives.SelectingItemsControl::add_SelectionChanged
  IL_0484: ldloc.0
  IL_0485: ldfld 0x04000111  // <>c__DisplayClass67_0::guides
  IL_048A: ldloc.0
  IL_048B: ldftn 0x0600015D  // <>c__DisplayClass67_0::<Map>b__8
  IL_0491: newobj 0x0A00003D  // ::.ctor
  IL_0496: callvirt 0x0A0000C8  // Avalonia.Controls.Primitives.ToggleButton::add_IsCheckedChanged
  IL_049B: ldloc.0
  IL_049C: ldfld 0x0400010F  // <>c__DisplayClass67_0::visible
  IL_04A1: stloc.s 5
  IL_04A3: ldc.i4.0
  IL_04A4: stloc.s 6
  IL_04A6: br.s IL_04D9
  IL_04A8: ldloc.s 5
  IL_04AA: ldloc.s 6
  IL_04AC: ldelem.ref
  IL_04AD: ldloc.0
  IL_04AE: ldfld 0x04000114  // <>c__DisplayClass67_0::<>9__14
  IL_04B3: dup
  IL_04B4: brtrue.s IL_04CE
  IL_04B6: pop
  IL_04B7: ldloc.0
  IL_04B8: ldloc.0
  IL_04B9: ldftn 0x0600015E  // <>c__DisplayClass67_0::<Map>b__14
  IL_04BF: newobj 0x0A00003D  // ::.ctor
  IL_04C4: dup
  IL_04C5: stloc.s 7
  IL_04C7: stfld 0x04000114  // <>c__DisplayClass67_0::<>9__14
  IL_04CC: ldloc.s 7
  IL_04CE: callvirt 0x0A0000C8  // Avalonia.Controls.Primitives.ToggleButton::add_IsCheckedChanged
  IL_04D3: ldloc.s 6
  IL_04D5: ldc.i4.1
  IL_04D6: add
  IL_04D7: stloc.s 6
  IL_04D9: ldloc.s 6
  IL_04DB: ldloc.s 5
  IL_04DD: ldlen
  IL_04DE: conv.i4
  IL_04DF: blt.s IL_04A8
  IL_04E1: ldloc.0
  IL_04E2: callvirt 0x06000157  // <>c__DisplayClass67_0::<Map>g__Preview|4
  IL_04E7: ret
.end

.method 0x06000057 RuinaModStudio.StageReview.Forge::CardName
.header 0x3013 4 0x0
  IL_0000: ldarg.0
  IL_0001: ldstr 0x700005EB  // "ID"
  IL_0006: call 0x0A000058  // System.Xml.Linq.XName::op_Implicit
  IL_000B: callvirt 0x0A000059  // System.Xml.Linq.XElement::Attribute
  IL_0010: dup
  IL_0011: brtrue.s IL_0017
  IL_0013: pop
  IL_0014: ldnull
  IL_0015: br.s IL_001C
  IL_0017: call 0x0A00018A  // System.Xml.Linq.XAttribute::get_Value
  IL_001C: ldstr 0x70001415  // "  "
  IL_0021: ldarg.0
  IL_0022: ldstr 0x70000661  // "Name"
  IL_0027: call 0x0A000058  // System.Xml.Linq.XName::op_Implicit
  IL_002C: callvirt 0x0A00005F  // System.Xml.Linq.XContainer::Element
  IL_0031: dup
  IL_0032: brtrue.s IL_0038
  IL_0034: pop
  IL_0035: ldnull
  IL_0036: br.s IL_003D
  IL_0038: call 0x0A0000F5  // System.Xml.Linq.XElement::get_Value
  IL_003D: call 0x0A000119  // System.String::Concat
  IL_0042: ret
.end

.method 0x06000058 RuinaModStudio.StageReview.Forge::Int
.header 0x3013 2 0x11000026
  IL_0000: ldarg.0
  IL_0001: ldloca.s 0
  IL_0003: call 0x0A000136  // System.Int32::TryParse
  IL_0008: brtrue.s IL_000C
  IL_000A: ldarg.1
  IL_000B: ret
  IL_000C: ldloc.0
  IL_000D: ret
.end

.method 0x06000059 RuinaModStudio.StageReview.Forge::Id
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldstr 0x700005EB  // "ID"
  IL_0006: call 0x0A000058  // System.Xml.Linq.XName::op_Implicit
  IL_000B: callvirt 0x0A000059  // System.Xml.Linq.XElement::Attribute
  IL_0010: dup
  IL_0011: brtrue.s IL_0017
  IL_0013: pop
  IL_0014: ldnull
  IL_0015: br.s IL_001C
  IL_0017: call 0x0A00018A  // System.Xml.Linq.XAttribute::get_Value
  IL_001C: ldc.i4.0
  IL_001D: call 0x06000058  // RuinaModStudio.StageReview.Forge::Int
  IL_0022: ret
.end

.method 0x0600005A RuinaModStudio.StageReview.Forge::Rounds
.header 0x3013 14 0x11000027
  IL_0000: newobj 0x06000161  // <>c__DisplayClass71_0::.ctor
  IL_0005: stloc.0
  IL_0006: ldloc.0
  IL_0007: ldarg.0
  IL_0008: stfld 0x0400011D  // <>c__DisplayClass71_0::<>4__this
  IL_000D: ldloc.0
  IL_000E: ldarg.0
  IL_000F: call 0x2B000038  // RuinaModStudio.StageReview.Forge::Load
  IL_0014: stfld 0x04000120  // <>c__DisplayClass71_0::s
  IL_0019: call 0x2B000025  // System.Array::Empty
  IL_001E: call 0x0600002D  // RuinaModStudio.StageReview.Forge::Row
  IL_0023: stloc.1
  IL_0024: call 0x2B000025  // System.Array::Empty
  IL_0029: call 0x0600002D  // RuinaModStudio.StageReview.Forge::Row
  IL_002E: stloc.2
  IL_002F: ldloc.0
  IL_0030: ldloc.1
  IL_0031: ldstr 0x7000141B  // "起始光芒"
  IL_0036: ldloc.0
  IL_0037: ldfld 0x04000120  // <>c__DisplayClass71_0::s
  IL_003C: ldfld 0x04000057  // RuinaModStudio.StageReview.Scenario::Light
  IL_0041: call 0x06000063  // RuinaModStudio.StageReview.Forge::<Rounds>g__NumBox|71_0
  IL_0046: stfld 0x04000121  // <>c__DisplayClass71_0::l
  IL_004B: ldloc.0
  IL_004C: ldloc.1
  IL_004D: ldstr 0x70001425  // "光芒上限"
  IL_0052: ldloc.0
  IL_0053: ldfld 0x04000120  // <>c__DisplayClass71_0::s
  IL_0058: ldfld 0x04000058  // RuinaModStudio.StageReview.Scenario::MaxLight
  IL_005D: call 0x06000063  // RuinaModStudio.StageReview.Forge::<Rounds>g__NumBox|71_0
  IL_0062: stfld 0x04000122  // <>c__DisplayClass71_0::ml
  IL_0067: ldloc.0
  IL_0068: ldloc.1
  IL_0069: ldstr 0x7000142F  // "起始手牌"
  IL_006E: ldloc.0
  IL_006F: ldfld 0x04000120  // <>c__DisplayClass71_0::s
  IL_0074: ldfld 0x04000059  // RuinaModStudio.StageReview.Scenario::Hand
  IL_0079: call 0x06000063  // RuinaModStudio.StageReview.Forge::<Rounds>g__NumBox|71_0
  IL_007E: stfld 0x04000123  // <>c__DisplayClass71_0::h
  IL_0083: ldloc.0
  IL_0084: ldloc.1
  IL_0085: ldstr 0x70001439  // "手牌上限"
  IL_008A: ldloc.0
  IL_008B: ldfld 0x04000120  // <>c__DisplayClass71_0::s
  IL_0090: ldfld 0x0400005A  // RuinaModStudio.StageReview.Scenario::MaxHand
  IL_0095: call 0x06000063  // RuinaModStudio.StageReview.Forge::<Rounds>g__NumBox|71_0
  IL_009A: stfld 0x04000124  // <>c__DisplayClass71_0::mh
  IL_009F: ldloc.0
  IL_00A0: ldloc.1
  IL_00A1: ldstr 0x70001443  // "牌组总数"
  IL_00A6: ldloc.0
  IL_00A7: ldfld 0x04000120  // <>c__DisplayClass71_0::s
  IL_00AC: ldfld 0x0400005B  // RuinaModStudio.StageReview.Scenario::Deck
  IL_00B1: call 0x06000063  // RuinaModStudio.StageReview.Forge::<Rounds>g__NumBox|71_0
  IL_00B6: stfld 0x04000125  // <>c__DisplayClass71_0::deck
  IL_00BB: ldloc.0
  IL_00BC: ldloc.1
  IL_00BD: ldstr 0x7000144D  // "当前体力"
  IL_00C2: ldloc.0
  IL_00C3: ldfld 0x04000120  // <>c__DisplayClass71_0::s
  IL_00C8: ldfld 0x0400005C  // RuinaModStudio.StageReview.Scenario::HP
  IL_00CD: call 0x06000063  // RuinaModStudio.StageReview.Forge::<Rounds>g__NumBox|71_0
  IL_00D2: stfld 0x04000126  // <>c__DisplayClass71_0::hp
  IL_00D7: ldloc.0
  IL_00D8: ldloc.1
  IL_00D9: ldstr 0x70001457  // "最大体力"
  IL_00DE: ldloc.0
  IL_00DF: ldfld 0x04000120  // <>c__DisplayClass71_0::s
  IL_00E4: ldfld 0x0400005D  // RuinaModStudio.StageReview.Scenario::MaxHP
  IL_00E9: call 0x06000063  // RuinaModStudio.StageReview.Forge::<Rounds>g__NumBox|71_0
  IL_00EE: stfld 0x04000127  // <>c__DisplayClass71_0::maxhp
  IL_00F3: ldloc.0
  IL_00F4: ldloc.1
  IL_00F5: ldstr 0x70001461  // "每幕回光"
  IL_00FA: ldloc.0
  IL_00FB: ldfld 0x04000120  // <>c__DisplayClass71_0::s
  IL_0100: ldfld 0x0400006A  // RuinaModStudio.StageReview.Scenario::Recovery
  IL_0105: call 0x06000063  // RuinaModStudio.StageReview.Forge::<Rounds>g__NumBox|71_0
  IL_010A: stfld 0x0400012E  // <>c__DisplayClass71_0::recovery
  IL_010F: ldloc.0
  IL_0110: ldloc.1
  IL_0111: ldstr 0x7000146B  // "每幕抽牌"
  IL_0116: ldloc.0
  IL_0117: ldfld 0x04000120  // <>c__DisplayClass71_0::s
  IL_011C: ldfld 0x04000069  // RuinaModStudio.StageReview.Scenario::StartDraw
  IL_0121: call 0x06000063  // RuinaModStudio.StageReview.Forge::<Rounds>g__NumBox|71_0
  IL_0126: stfld 0x0400012D  // <>c__DisplayClass71_0::draw
  IL_012B: ldloc.0
  IL_012C: ldloc.0
  IL_012D: ldfld 0x04000120  // <>c__DisplayClass71_0::s
  IL_0132: ldfld 0x0400006B  // RuinaModStudio.StageReview.Scenario::Status
  IL_0137: ldc.i4.s 95
  IL_0139: ldc.i4.0
  IL_013A: call 0x0600002F  // RuinaModStudio.StageReview.Forge::Txt
  IL_013F: stfld 0x0400012A  // <>c__DisplayClass71_0::state
  IL_0144: ldloc.1
  IL_0145: ldc.i4.1
  IL_0146: newarr 0x01000038  // Avalonia.Controls.Control
  IL_014B: dup
  IL_014C: ldc.i4.0
  IL_014D: ldstr 0x70001475  // "状态名"
  IL_0152: ldloc.0
  IL_0153: ldfld 0x0400012A  // <>c__DisplayClass71_0::state
  IL_0158: call 0x06000035  // RuinaModStudio.StageReview.Forge::Box
  IL_015D: stelem.ref
  IL_015E: call 0x06000036  // RuinaModStudio.StageReview.Forge::Put
  IL_0163: ldloc.0
  IL_0164: ldloc.1
  IL_0165: ldstr 0x7000147D  // "初始层数"
  IL_016A: ldloc.0
  IL_016B: ldfld 0x04000120  // <>c__DisplayClass71_0::s
  IL_0170: ldfld 0x0400005E  // RuinaModStudio.StageReview.Scenario::Mark
  IL_0175: call 0x06000063  // RuinaModStudio.StageReview.Forge::<Rounds>g__NumBox|71_0
  IL_017A: stfld 0x04000128  // <>c__DisplayClass71_0::mark
  IL_017F: ldloc.0
  IL_0180: ldloc.1
  IL_0181: ldstr 0x70001487  // "层数上限"
  IL_0186: ldloc.0
  IL_0187: ldfld 0x04000120  // <>c__DisplayClass71_0::s
  IL_018C: ldfld 0x0400005F  // RuinaModStudio.StageReview.Scenario::MaxMark
  IL_0191: call 0x06000063  // RuinaModStudio.StageReview.Forge::<Rounds>g__NumBox|71_0
  IL_0196: stfld 0x04000129  // <>c__DisplayClass71_0::cap
  IL_019B: ldloc.0
  IL_019C: ldc.i4.4
  IL_019D: newarr 0x0100006A  // System.String
  IL_01A2: dup
  IL_01A3: ldc.i4.0
  IL_01A4: ldstr 0x70001491  // "幕开始"
  IL_01A9: stelem.ref
  IL_01AA: dup
  IL_01AB: ldc.i4.1
  IL_01AC: ldstr 0x70001499  // "使用书页"
  IL_01B1: stelem.ref
  IL_01B2: dup
  IL_01B3: ldc.i4.2
  IL_01B4: ldstr 0x700014A3  // "命中"
  IL_01B9: stelem.ref
  IL_01BA: dup
  IL_01BB: ldc.i4.3
  IL_01BC: ldstr 0x700014A9  // "幕结束"
  IL_01C1: stelem.ref
  IL_01C2: ldloc.0
  IL_01C3: ldfld 0x04000120  // <>c__DisplayClass71_0::s
  IL_01C8: ldfld 0x04000068  // RuinaModStudio.StageReview.Scenario::Condition
  IL_01CD: ldc.i4.s 126
  IL_01CF: call 0x06000030  // RuinaModStudio.StageReview.Forge::Combo
  IL_01D4: stfld 0x0400012C  // <>c__DisplayClass71_0::when
  IL_01D9: ldloc.2
  IL_01DA: ldc.i4.1
  IL_01DB: newarr 0x01000038  // Avalonia.Controls.Control
  IL_01E0: dup
  IL_01E1: ldc.i4.0
  IL_01E2: ldstr 0x70000D6D  // "时机"
  IL_01E7: ldloc.0
  IL_01E8: ldfld 0x0400012C  // <>c__DisplayClass71_0::when
  IL_01ED: call 0x06000035  // RuinaModStudio.StageReview.Forge::Box
  IL_01F2: stelem.ref
  IL_01F3: call 0x06000036  // RuinaModStudio.StageReview.Forge::Put
  IL_01F8: ldloc.0
  IL_01F9: ldloc.2
  IL_01FA: ldstr 0x700014B1  // "每几幕"
  IL_01FF: ldloc.0
  IL_0200: ldfld 0x04000120  // <>c__DisplayClass71_0::s
  IL_0205: ldfld 0x04000060  // RuinaModStudio.StageReview.Scenario::Every
  IL_020A: call 0x06000063  // RuinaModStudio.StageReview.Forge::<Rounds>g__NumBox|71_0
  IL_020F: stfld 0x0400012B  // <>c__DisplayClass71_0::period
  IL_0214: ldloc.0
  IL_0215: ldloc.2
  IL_0216: ldstr 0x700014B9  // "体力≤%"
  IL_021B: ldloc.0
  IL_021C: ldfld 0x04000120  // <>c__DisplayClass71_0::s
  IL_0221: ldfld 0x04000062  // RuinaModStudio.StageReview.Scenario::Threshold
  IL_0226: call 0x06000063  // RuinaModStudio.StageReview.Forge::<Rounds>g__NumBox|71_0
  IL_022B: stfld 0x0400011B  // <>c__DisplayClass71_0::th
  IL_0230: ldloc.0
  IL_0231: ldloc.2
  IL_0232: ldstr 0x700014C3  // "每幕限次"
  IL_0237: ldloc.0
  IL_0238: ldfld 0x04000120  // <>c__DisplayClass71_0::s
  IL_023D: ldfld 0x04000061  // RuinaModStudio.StageReview.Scenario::Limit
  IL_0242: call 0x06000063  // RuinaModStudio.StageReview.Forge::<Rounds>g__NumBox|71_0
  IL_0247: stfld 0x0400011C  // <>c__DisplayClass71_0::limit
  IL_024C: ldloc.0
  IL_024D: ldloc.2
  IL_024E: ldstr 0x700014CD  // "回光"
  IL_0253: ldloc.0
  IL_0254: ldfld 0x04000120  // <>c__DisplayClass71_0::s
  IL_0259: ldfld 0x04000063  // RuinaModStudio.StageReview.Scenario::Gain
  IL_025E: call 0x06000063  // RuinaModStudio.StageReview.Forge::<Rounds>g__NumBox|71_0
  IL_0263: stfld 0x04000117  // <>c__DisplayClass71_0::eg
  IL_0268: ldloc.0
  IL_0269: ldloc.2
  IL_026A: ldstr 0x700014D3  // "抽牌"
  IL_026F: ldloc.0
  IL_0270: ldfld 0x04000120  // <>c__DisplayClass71_0::s
  IL_0275: ldfld 0x04000064  // RuinaModStudio.StageReview.Scenario::Draw
  IL_027A: call 0x06000063  // RuinaModStudio.StageReview.Forge::<Rounds>g__NumBox|71_0
  IL_027F: stfld 0x04000118  // <>c__DisplayClass71_0::ed
  IL_0284: ldloc.0
  IL_0285: ldloc.2
  IL_0286: ldstr 0x700014D9  // "恢复体力"
  IL_028B: ldloc.0
  IL_028C: ldfld 0x04000120  // <>c__DisplayClass71_0::s
  IL_0291: ldfld 0x04000065  // RuinaModStudio.StageReview.Scenario::Heal
  IL_0296: call 0x06000063  // RuinaModStudio.StageReview.Forge::<Rounds>g__NumBox|71_0
  IL_029B: stfld 0x04000119  // <>c__DisplayClass71_0::eh
  IL_02A0: ldloc.0
  IL_02A1: ldloc.2
  IL_02A2: ldstr 0x700014E3  // "状态±"
  IL_02A7: ldloc.0
  IL_02A8: ldfld 0x04000120  // <>c__DisplayClass71_0::s
  IL_02AD: ldfld 0x04000066  // RuinaModStudio.StageReview.Scenario::Stack
  IL_02B2: call 0x06000063  // RuinaModStudio.StageReview.Forge::<Rounds>g__NumBox|71_0
  IL_02B7: stfld 0x0400012F  // <>c__DisplayClass71_0::em
  IL_02BC: ldloc.0
  IL_02BD: ldloc.2
  IL_02BE: ldstr 0x700014EB  // "力量±"
  IL_02C3: ldloc.0
  IL_02C4: ldfld 0x04000120  // <>c__DisplayClass71_0::s
  IL_02C9: ldfld 0x04000067  // RuinaModStudio.StageReview.Scenario::Strength
  IL_02CE: call 0x06000063  // RuinaModStudio.StageReview.Forge::<Rounds>g__NumBox|71_0
  IL_02D3: stfld 0x0400011A  // <>c__DisplayClass71_0::es
  IL_02D8: call 0x2B000025  // System.Array::Empty
  IL_02DD: call 0x0600002C  // RuinaModStudio.StageReview.Forge::Column
  IL_02E2: stloc.3
  IL_02E3: ldarg.0
  IL_02E4: ldfld 0x0400001C  // RuinaModStudio.StageReview.Forge::owner
  IL_02E9: ldstr 0x700014F3  // "_rules"
  IL_02EE: call 0x2B000039  // RuinaModStudio.StageReview.Forge::Get
  IL_02F3: stloc.s 4
  IL_02F5: ldloc.s 4
  IL_02F7: brfalse IL_03AD
  IL_02FC: newobj 0x06000169  // <>c__DisplayClass71_1::.ctor
  IL_0301: stloc.s 5
  IL_0303: ldloc.s 5
  IL_0305: ldloc.0
  IL_0306: stfld 0x04000134  // <>c__DisplayClass71_1::CS$<>8__locals1
  IL_030B: ldloc.s 5
  IL_030D: ldloc.s 4
  IL_030F: call 0x2B00003A  // System.Linq.Enumerable::Cast
  IL_0314: call 0x2B00003B  // System.Linq.Enumerable::ToArray
  IL_0319: stfld 0x04000132  // <>c__DisplayClass71_1::rules
  IL_031E: ldloc.s 5
  IL_0320: ldfld 0x04000132  // <>c__DisplayClass71_1::rules
  IL_0325: ldlen
  IL_0326: brfalse IL_03AD
  IL_032B: ldloc.s 5
  IL_032D: ldloc.s 5
  IL_032F: ldfld 0x04000132  // <>c__DisplayClass71_1::rules
  IL_0334: ldsfld 0x040000BA  // <>c::<>9__71_8
  IL_0339: dup
  IL_033A: brtrue.s IL_0353
  IL_033C: pop
  IL_033D: ldsfld 0x040000A9  // <>c::<>9
  IL_0342: ldftn 0x06000118  // <>c::<Rounds>b__71_8
  IL_0348: newobj 0x0A00018C  // ::.ctor
  IL_034D: dup
  IL_034E: stsfld 0x040000BA  // <>c::<>9__71_8
  IL_0353: call 0x2B00003C  // System.Linq.Enumerable::Select
  IL_0358: call 0x2B00001C  // System.Linq.Enumerable::ToArray
  IL_035D: ldc.i4.0
  IL_035E: ldc.i4 194
  IL_0363: call 0x06000030  // RuinaModStudio.StageReview.Forge::Combo
  IL_0368: stfld 0x04000133  // <>c__DisplayClass71_1::select
  IL_036D: ldloc.3
  IL_036E: ldc.i4.1
  IL_036F: newarr 0x01000038  // Avalonia.Controls.Control
  IL_0374: dup
  IL_0375: ldc.i4.0
  IL_0376: ldc.i4.2
  IL_0377: newarr 0x01000038  // Avalonia.Controls.Control
  IL_037C: dup
  IL_037D: ldc.i4.0
  IL_037E: ldloc.s 5
  IL_0380: ldfld 0x04000133  // <>c__DisplayClass71_1::select
  IL_0385: stelem.ref
  IL_0386: dup
  IL_0387: ldc.i4.1
  IL_0388: ldarg.0
  IL_0389: ldstr 0x70001501  // "载入数值"
  IL_038E: ldloc.s 5
  IL_0390: ldftn 0x0600016A  // <>c__DisplayClass71_1::<Rounds>b__9
  IL_0396: newobj 0x0A000151  // System.Action::.ctor
  IL_039B: ldnull
  IL_039C: call 0x06000039  // RuinaModStudio.StageReview.Forge::Btn
  IL_03A1: stelem.ref
  IL_03A2: call 0x0600002D  // RuinaModStudio.StageReview.Forge::Row
  IL_03A7: stelem.ref
  IL_03A8: call 0x06000036  // RuinaModStudio.StageReview.Forge::Put
  IL_03AD: ldloc.0
  IL_03AE: call 0x2B000025  // System.Array::Empty
  IL_03B3: call 0x0600002C  // RuinaModStudio.StageReview.Forge::Column
  IL_03B8: stfld 0x0400011F  // <>c__DisplayClass71_0::list
  IL_03BD: ldloc.0
  IL_03BE: call 0x2B000025  // System.Array::Empty
  IL_03C3: call 0x0600002C  // RuinaModStudio.StageReview.Forge::Column
  IL_03C8: stfld 0x04000130  // <>c__DisplayClass71_0::output
  IL_03CD: ldloc.0
  IL_03CE: newobj 0x0A00018D  // ::.ctor
  IL_03D3: stfld 0x0400011E  // <>c__DisplayClass71_0::rows
  IL_03D8: ldloc.0
  IL_03D9: ldfld 0x04000120  // <>c__DisplayClass71_0::s
  IL_03DE: ldfld 0x0400006C  // RuinaModStudio.StageReview.Scenario::Turns
  IL_03E3: stloc.s 6
  IL_03E5: ldc.i4.0
  IL_03E6: stloc.s 7
  IL_03E8: br.s IL_03FF
  IL_03EA: ldloc.s 6
  IL_03EC: ldloc.s 7
  IL_03EE: ldelem.ref
  IL_03EF: stloc.s 8
  IL_03F1: ldloc.0
  IL_03F2: ldloc.s 8
  IL_03F4: callvirt 0x06000162  // <>c__DisplayClass71_0::<Rounds>g__Add|1
  IL_03F9: ldloc.s 7
  IL_03FB: ldc.i4.1
  IL_03FC: add
  IL_03FD: stloc.s 7
  IL_03FF: ldloc.s 7
  IL_0401: ldloc.s 6
  IL_0403: ldlen
  IL_0404: conv.i4
  IL_0405: blt.s IL_03EA
  IL_0407: ldarg.0
  IL_0408: ldloc.0
  IL_0409: ldftn 0x06000165  // <>c__DisplayClass71_0::<Rounds>b__4
  IL_040F: newobj 0x0A000151  // System.Action::.ctor
  IL_0414: stfld 0x04000028  // RuinaModStudio.StageReview.Forge::save
  IL_0419: ldarg.0
  IL_041A: ldfld 0x04000020  // RuinaModStudio.StageReview.Forge::left
  IL_041F: ldc.i4.3
  IL_0420: newarr 0x01000038  // Avalonia.Controls.Control
  IL_0425: dup
  IL_0426: ldc.i4.0
  IL_0427: ldc.i4.2
  IL_0428: newarr 0x01000038  // Avalonia.Controls.Control
  IL_042D: dup
  IL_042E: ldc.i4.0
  IL_042F: ldstr 0x7000150B  // "初始资源"
  IL_0434: ldc.r8 0x1.1000000000000p+4
  IL_043D: ldstr 0x70000D53  // "#FFD499"
  IL_0442: call 0x0600002B  // RuinaModStudio.StageReview.Forge::Label
  IL_0447: stelem.ref
  IL_0448: dup
  IL_0449: ldc.i4.1
  IL_044A: ldloc.1
  IL_044B: stelem.ref
  IL_044C: call 0x0600002E  // RuinaModStudio.StageReview.Forge::Card
  IL_0451: stelem.ref
  IL_0452: dup
  IL_0453: ldc.i4.1
  IL_0454: ldc.i4.4
  IL_0455: newarr 0x01000038  // Avalonia.Controls.Control
  IL_045A: dup
  IL_045B: ldc.i4.0
  IL_045C: ldstr 0x70001515  // "每次触发的效果"
  IL_0461: ldc.r8 0x1.1000000000000p+4
  IL_046A: ldstr 0x70000D53  // "#FFD499"
  IL_046F: call 0x0600002B  // RuinaModStudio.StageReview.Forge::Label
  IL_0474: stelem.ref
  IL_0475: dup
  IL_0476: ldc.i4.1
  IL_0477: ldloc.3
  IL_0478: stelem.ref
  IL_0479: dup
  IL_047A: ldc.i4.2
  IL_047B: ldloc.2
  IL_047C: stelem.ref
  IL_047D: dup
  IL_047E: ldc.i4.3
  IL_047F: ldstr 0x70001525  // "限次为 0 时不限。以第 1 幕为起点，每 3 幕表示第 3、6、9 幕。"
  IL_0484: ldc.r8 0x1.a000000000000p+3
  IL_048D: ldstr 0x70000BEB  // "#D5D8E3"
  IL_0492: call 0x0600002B  // RuinaModStudio.StageReview.Forge::Label
  IL_0497: stelem.ref
  IL_0498: call 0x0600002E  // RuinaModStudio.StageReview.Forge::Card
  IL_049D: stelem.ref
  IL_049E: dup
  IL_049F: ldc.i4.2
  IL_04A0: ldloc.0
  IL_04A1: ldfld 0x0400011F  // <>c__DisplayClass71_0::list
  IL_04A6: stelem.ref
  IL_04A7: call 0x06000036  // RuinaModStudio.StageReview.Forge::Put
  IL_04AC: ldarg.0
  IL_04AD: ldfld 0x04000021  // RuinaModStudio.StageReview.Forge::right
  IL_04B2: ldc.i4.2
  IL_04B3: newarr 0x01000038  // Avalonia.Controls.Control
  IL_04B8: dup
  IL_04B9: ldc.i4.0
  IL_04BA: ldc.i4.2
  IL_04BB: newarr 0x01000038  // Avalonia.Controls.Control
  IL_04C0: dup
  IL_04C1: ldc.i4.0
  IL_04C2: ldc.i4.3
  IL_04C3: newarr 0x01000038  // Avalonia.Controls.Control
  IL_04C8: dup
  IL_04C9: ldc.i4.0
  IL_04CA: ldarg.0
  IL_04CB: ldstr 0x70001571  // "重算全部"
  IL_04D0: ldloc.0
  IL_04D1: ldftn 0x06000164  // <>c__DisplayClass71_0::<Rounds>g__Run|3
  IL_04D7: newobj 0x0A000151  // System.Action::.ctor
  IL_04DC: ldstr 0x7000157B  // "Recompute"
  IL_04E1: call 0x06000039  // RuinaModStudio.StageReview.Forge::Btn
  IL_04E6: stelem.ref
  IL_04E7: dup
  IL_04E8: ldc.i4.1
  IL_04E9: ldarg.0
  IL_04EA: ldstr 0x7000158F  // "增加一幕"
  IL_04EF: ldloc.0
  IL_04F0: ldftn 0x06000166  // <>c__DisplayClass71_0::<Rounds>b__5
  IL_04F6: newobj 0x0A000151  // System.Action::.ctor
  IL_04FB: ldnull
  IL_04FC: call 0x06000039  // RuinaModStudio.StageReview.Forge::Btn
  IL_0501: stelem.ref
  IL_0502: dup
  IL_0503: ldc.i4.2
  IL_0504: ldarg.0
  IL_0505: ldstr 0x70001599  // "导出日志"
  IL_050A: ldloc.0
  IL_050B: ldftn 0x06000167  // <>c__DisplayClass71_0::<Rounds>b__6
  IL_0511: newobj 0x0A000151  // System.Action::.ctor
  IL_0516: ldnull
  IL_0517: call 0x06000039  // RuinaModStudio.StageReview.Forge::Btn
  IL_051C: stelem.ref
  IL_051D: call 0x0600002D  // RuinaModStudio.StageReview.Forge::Row
  IL_0522: stelem.ref
  IL_0523: dup
  IL_0524: ldc.i4.1
  IL_0525: ldstr 0x700015A3  // "这是可编辑的资源推演。首幕不自动回光和抽牌。以后先回光抽牌，再判幕开始、整组用牌、命中、额外收益、弃牌、受伤与幕末。力量按当幕累计。不会执行 DLL 或模拟对方拼点。"
  IL_052A: ldc.r8 0x1.a000000000000p+3
  IL_0533: ldstr 0x70000BEB  // "#D5D8E3"
  IL_0538: call 0x0600002B  // RuinaModStudio.StageReview.Forge::Label
  IL_053D: stelem.ref
  IL_053E: call 0x0600002E  // RuinaModStudio.StageReview.Forge::Card
  IL_0543: stelem.ref
  IL_0544: dup
  IL_0545: ldc.i4.1
  IL_0546: ldloc.0
  IL_0547: ldfld 0x04000130  // <>c__DisplayClass71_0::output
  IL_054C: stelem.ref
  IL_054D: call 0x06000036  // RuinaModStudio.StageReview.Forge::Put
  IL_0552: ldloc.0
  IL_0553: callvirt 0x06000164  // <>c__DisplayClass71_0::<Rounds>g__Run|3
  IL_0558: ret
.end

.method 0x0600005B RuinaModStudio.StageReview.Forge::Brain
.header 0x3013 14 0x11000028
  IL_0000: newobj 0x0600016F  // <>c__DisplayClass73_0::.ctor
  IL_0005: stloc.0
  IL_0006: ldloc.0
  IL_0007: ldarg.0
  IL_0008: stfld 0x04000141  // <>c__DisplayClass73_0::<>4__this
  IL_000D: ldloc.0
  IL_000E: ldarg.0
  IL_000F: call 0x2B00003D  // RuinaModStudio.StageReview.Forge::Load
  IL_0014: stfld 0x04000143  // <>c__DisplayClass73_0::s
  IL_0019: ldloc.0
  IL_001A: ldloc.0
  IL_001B: ldfld 0x04000143  // <>c__DisplayClass73_0::s
  IL_0020: ldfld 0x04000075  // RuinaModStudio.StageReview.Strategy::Name
  IL_0025: ldc.i4 160
  IL_002A: ldc.i4.0
  IL_002B: call 0x0600002F  // RuinaModStudio.StageReview.Forge::Txt
  IL_0030: stfld 0x04000144  // <>c__DisplayClass73_0::name
  IL_0035: ldloc.0
  IL_0036: ldarg.0
  IL_0037: call 0x06000046  // RuinaModStudio.StageReview.Forge::Cards
  IL_003C: ldsfld 0x040000BC  // <>c::<>9__73_0
  IL_0041: dup
  IL_0042: brtrue.s IL_005B
  IL_0044: pop
  IL_0045: ldsfld 0x040000A9  // <>c::<>9
  IL_004A: ldftn 0x0600011A  // <>c::<Brain>b__73_0
  IL_0050: newobj 0x0A000061  // ::.ctor
  IL_0055: dup
  IL_0056: stsfld 0x040000BC  // <>c::<>9__73_0
  IL_005B: call 0x2B000007  // System.Linq.Enumerable::Where
  IL_0060: call 0x2B000019  // System.Linq.Enumerable::ToArray
  IL_0065: stfld 0x04000140  // <>c__DisplayClass73_0::cards
  IL_006A: ldloc.0
  IL_006B: call 0x2B000025  // System.Array::Empty
  IL_0070: call 0x0600002C  // RuinaModStudio.StageReview.Forge::Column
  IL_0075: stfld 0x04000142  // <>c__DisplayClass73_0::group
  IL_007A: ldloc.0
  IL_007B: newobj 0x0A00018E  // ::.ctor
  IL_0080: stfld 0x0400013F  // <>c__DisplayClass73_0::rules
  IL_0085: ldloc.0
  IL_0086: ldloc.0
  IL_0087: ldfld 0x04000143  // <>c__DisplayClass73_0::s
  IL_008C: ldflda 0x04000077  // RuinaModStudio.StageReview.Strategy::Round
  IL_0091: call 0x0A00018F  // System.Int32::ToString
  IL_0096: ldc.i4.s 75
  IL_0098: ldc.i4.0
  IL_0099: call 0x0600002F  // RuinaModStudio.StageReview.Forge::Txt
  IL_009E: stfld 0x04000145  // <>c__DisplayClass73_0::round
  IL_00A3: ldloc.0
  IL_00A4: ldloc.0
  IL_00A5: ldfld 0x04000143  // <>c__DisplayClass73_0::s
  IL_00AA: ldflda 0x04000078  // RuinaModStudio.StageReview.Strategy::Wave
  IL_00AF: call 0x0A00018F  // System.Int32::ToString
  IL_00B4: ldc.i4.s 75
  IL_00B6: ldc.i4.0
  IL_00B7: call 0x0600002F  // RuinaModStudio.StageReview.Forge::Txt
  IL_00BC: stfld 0x04000146  // <>c__DisplayClass73_0::wave
  IL_00C1: ldloc.0
  IL_00C2: ldloc.0
  IL_00C3: ldfld 0x04000143  // <>c__DisplayClass73_0::s
  IL_00C8: ldflda 0x04000079  // RuinaModStudio.StageReview.Strategy::HP
  IL_00CD: call 0x0A00018F  // System.Int32::ToString
  IL_00D2: ldc.i4.s 75
  IL_00D4: ldc.i4.0
  IL_00D5: call 0x0600002F  // RuinaModStudio.StageReview.Forge::Txt
  IL_00DA: stfld 0x04000147  // <>c__DisplayClass73_0::hp
  IL_00DF: ldloc.0
  IL_00E0: ldloc.0
  IL_00E1: ldfld 0x04000143  // <>c__DisplayClass73_0::s
  IL_00E6: ldflda 0x0400007A  // RuinaModStudio.StageReview.Strategy::Light
  IL_00EB: call 0x0A00018F  // System.Int32::ToString
  IL_00F0: ldc.i4.s 75
  IL_00F2: ldc.i4.0
  IL_00F3: call 0x0600002F  // RuinaModStudio.StageReview.Forge::Txt
  IL_00F8: stfld 0x04000148  // <>c__DisplayClass73_0::light
  IL_00FD: ldloc.0
  IL_00FE: ldfld 0x04000143  // <>c__DisplayClass73_0::s
  IL_0103: ldfld 0x04000076  // RuinaModStudio.StageReview.Strategy::Rules
  IL_0108: ldlen
  IL_0109: brtrue.s IL_0119
  IL_010B: ldloc.0
  IL_010C: ldloc.0
  IL_010D: callvirt 0x06000171  // <>c__DisplayClass73_0::<Brain>g__First|2
  IL_0112: callvirt 0x06000170  // <>c__DisplayClass73_0::<Brain>g__Add|1
  IL_0117: br.s IL_013E
  IL_0119: ldloc.0
  IL_011A: ldfld 0x04000143  // <>c__DisplayClass73_0::s
  IL_011F: ldfld 0x04000076  // RuinaModStudio.StageReview.Strategy::Rules
  IL_0124: stloc.1
  IL_0125: ldc.i4.0
  IL_0126: stloc.2
  IL_0127: br.s IL_0138
  IL_0129: ldloc.1
  IL_012A: ldloc.2
  IL_012B: ldelem.ref
  IL_012C: stloc.3
  IL_012D: ldloc.0
  IL_012E: ldloc.3
  IL_012F: callvirt 0x06000170  // <>c__DisplayClass73_0::<Brain>g__Add|1
  IL_0134: ldloc.2
  IL_0135: ldc.i4.1
  IL_0136: add
  IL_0137: stloc.2
  IL_0138: ldloc.2
  IL_0139: ldloc.1
  IL_013A: ldlen
  IL_013B: conv.i4
  IL_013C: blt.s IL_0129
  IL_013E: ldloc.0
  IL_013F: call 0x2B000025  // System.Array::Empty
  IL_0144: call 0x0600002C  // RuinaModStudio.StageReview.Forge::Column
  IL_0149: stfld 0x04000149  // <>c__DisplayClass73_0::output
  IL_014E: ldarg.0
  IL_014F: ldloc.0
  IL_0150: ldftn 0x06000174  // <>c__DisplayClass73_0::<Brain>b__5
  IL_0156: newobj 0x0A000151  // System.Action::.ctor
  IL_015B: stfld 0x04000028  // RuinaModStudio.StageReview.Forge::save
  IL_0160: ldarg.0
  IL_0161: ldfld 0x04000020  // RuinaModStudio.StageReview.Forge::left
  IL_0166: ldc.i4.2
  IL_0167: newarr 0x01000038  // Avalonia.Controls.Control
  IL_016C: dup
  IL_016D: ldc.i4.0
  IL_016E: ldc.i4.3
  IL_016F: newarr 0x01000038  // Avalonia.Controls.Control
  IL_0174: dup
  IL_0175: ldc.i4.0
  IL_0176: ldstr 0x7000164C  // "优先级与选人"
  IL_017B: ldc.r8 0x1.1000000000000p+4
  IL_0184: ldstr 0x70000D53  // "#FFD499"
  IL_0189: call 0x0600002B  // RuinaModStudio.StageReview.Forge::Label
  IL_018E: stelem.ref
  IL_018F: dup
  IL_0190: ldc.i4.1
  IL_0191: ldc.i4.2
  IL_0192: newarr 0x01000038  // Avalonia.Controls.Control
  IL_0197: dup
  IL_0198: ldc.i4.0
  IL_0199: ldstr 0x7000165A  // "被动脚本名"
  IL_019E: ldloc.0
  IL_019F: ldfld 0x04000144  // <>c__DisplayClass73_0::name
  IL_01A4: call 0x06000035  // RuinaModStudio.StageReview.Forge::Box
  IL_01A9: stelem.ref
  IL_01AA: dup
  IL_01AB: ldc.i4.1
  IL_01AC: ldarg.0
  IL_01AD: ldstr 0x70001666  // "添加规则"
  IL_01B2: ldloc.0
  IL_01B3: ldftn 0x06000175  // <>c__DisplayClass73_0::<Brain>b__6
  IL_01B9: newobj 0x0A000151  // System.Action::.ctor
  IL_01BE: ldnull
  IL_01BF: call 0x06000039  // RuinaModStudio.StageReview.Forge::Btn
  IL_01C4: stelem.ref
  IL_01C5: call 0x0600002D  // RuinaModStudio.StageReview.Forge::Row
  IL_01CA: stelem.ref
  IL_01CB: dup
  IL_01CC: ldc.i4.2
  IL_01CD: ldstr 0x70001670  // "到第几幕填 0 表示不限。波次填 0 表示任意，游戏内取 CurrentWave。多条命中累加分值，第一个非默认目标生效。"
  IL_01D2: ldc.r8 0x1.a000000000000p+3
  IL_01DB: ldstr 0x70000BEB  // "#D5D8E3"
  IL_01E0: call 0x0600002B  // RuinaModStudio.StageReview.Forge::Label
  IL_01E5: stelem.ref
  IL_01E6: call 0x0600002E  // RuinaModStudio.StageReview.Forge::Card
  IL_01EB: stelem.ref
  IL_01EC: dup
  IL_01ED: ldc.i4.1
  IL_01EE: ldloc.0
  IL_01EF: ldfld 0x04000142  // <>c__DisplayClass73_0::group
  IL_01F4: stelem.ref
  IL_01F5: call 0x06000036  // RuinaModStudio.StageReview.Forge::Put
  IL_01FA: ldarg.0
  IL_01FB: ldfld 0x04000021  // RuinaModStudio.StageReview.Forge::right
  IL_0200: ldc.i4.2
  IL_0201: newarr 0x01000038  // Avalonia.Controls.Control
  IL_0206: dup
  IL_0207: ldc.i4.0
  IL_0208: ldc.i4.3
  IL_0209: newarr 0x01000038  // Avalonia.Controls.Control
  IL_020E: dup
  IL_020F: ldc.i4.0
  IL_0210: ldc.i4.4
  IL_0211: newarr 0x01000038  // Avalonia.Controls.Control
  IL_0216: dup
  IL_0217: ldc.i4.0
  IL_0218: ldstr 0x700016EC  // "模拟幕"
  IL_021D: ldloc.0
  IL_021E: ldfld 0x04000145  // <>c__DisplayClass73_0::round
  IL_0223: call 0x06000035  // RuinaModStudio.StageReview.Forge::Box
  IL_0228: stelem.ref
  IL_0229: dup
  IL_022A: ldc.i4.1
  IL_022B: ldstr 0x700016F4  // "波次"
  IL_0230: ldloc.0
  IL_0231: ldfld 0x04000146  // <>c__DisplayClass73_0::wave
  IL_0236: call 0x06000035  // RuinaModStudio.StageReview.Forge::Box
  IL_023B: stelem.ref
  IL_023C: dup
  IL_023D: ldc.i4.2
  IL_023E: ldstr 0x700016FA  // "体力 %"
  IL_0243: ldloc.0
  IL_0244: ldfld 0x04000147  // <>c__DisplayClass73_0::hp
  IL_0249: call 0x06000035  // RuinaModStudio.StageReview.Forge::Box
  IL_024E: stelem.ref
  IL_024F: dup
  IL_0250: ldc.i4.3
  IL_0251: ldstr 0x70001704  // "光芒"
  IL_0256: ldloc.0
  IL_0257: ldfld 0x04000148  // <>c__DisplayClass73_0::light
  IL_025C: call 0x06000035  // RuinaModStudio.StageReview.Forge::Box
  IL_0261: stelem.ref
  IL_0262: call 0x0600002D  // RuinaModStudio.StageReview.Forge::Row
  IL_0267: stelem.ref
  IL_0268: dup
  IL_0269: ldc.i4.1
  IL_026A: ldc.i4.2
  IL_026B: newarr 0x01000038  // Avalonia.Controls.Control
  IL_0270: dup
  IL_0271: ldc.i4.0
  IL_0272: ldarg.0
  IL_0273: ldstr 0x7000170A  // "预览顺位"
  IL_0278: ldloc.0
  IL_0279: ldftn 0x06000173  // <>c__DisplayClass73_0::<Brain>g__Preview|4
  IL_027F: newobj 0x0A000151  // System.Action::.ctor
  IL_0284: ldstr 0x70001714  // "Rank"
  IL_0289: call 0x06000039  // RuinaModStudio.StageReview.Forge::Btn
  IL_028E: stelem.ref
  IL_028F: dup
  IL_0290: ldc.i4.1
  IL_0291: ldarg.0
  IL_0292: ldstr 0x7000171E  // "导出被动"
  IL_0297: ldloc.0
  IL_0298: ldftn 0x06000176  // <>c__DisplayClass73_0::<Brain>b__7
  IL_029E: newobj 0x0A000151  // System.Action::.ctor
  IL_02A3: ldstr 0x70001728  // "SaveAI"
  IL_02A8: call 0x06000039  // RuinaModStudio.StageReview.Forge::Btn
  IL_02AD: stelem.ref
  IL_02AE: call 0x0600002D  // RuinaModStudio.StageReview.Forge::Row
  IL_02B3: stelem.ref
  IL_02B4: dup
  IL_02B5: ldc.i4.2
  IL_02B6: ldstr 0x70001736  // "只计算本包基础优先级与规则加分。手牌、零费修正、其他被动和目标合法性会影响实战。"
  IL_02BB: ldc.r8 0x1.a000000000000p+3
  IL_02C4: ldstr 0x70000BEB  // "#D5D8E3"
  IL_02C9: call 0x0600002B  // RuinaModStudio.StageReview.Forge::Label
  IL_02CE: stelem.ref
  IL_02CF: call 0x0600002E  // RuinaModStudio.StageReview.Forge::Card
  IL_02D4: stelem.ref
  IL_02D5: dup
  IL_02D6: ldc.i4.1
  IL_02D7: ldloc.0
  IL_02D8: ldfld 0x04000149  // <>c__DisplayClass73_0::output
  IL_02DD: stelem.ref
  IL_02DE: call 0x06000036  // RuinaModStudio.StageReview.Forge::Put
  IL_02E3: ldloc.0
  IL_02E4: callvirt 0x06000173  // <>c__DisplayClass73_0::<Brain>g__Preview|4
  IL_02E9: ret
.end

.method 0x0600005C RuinaModStudio.StageReview.Forge::.cctor
.header 0x3013 4 0x0
  IL_0000: ldc.i4.5
  IL_0001: newarr 0x0100006A  // System.String
  IL_0006: dup
  IL_0007: ldc.i4.0
  IL_0008: ldstr 0x70001788  // "guestKit"
  IL_000D: stelem.ref
  IL_000E: dup
  IL_000F: ldc.i4.1
  IL_0010: ldstr 0x7000179A  // "motionLab"
  IL_0015: stelem.ref
  IL_0016: dup
  IL_0017: ldc.i4.2
  IL_0018: ldstr 0x700017AE  // "roundLab"
  IL_001D: stelem.ref
  IL_001E: dup
  IL_001F: ldc.i4.3
  IL_0020: ldstr 0x700017C0  // "enemyPlanner"
  IL_0025: stelem.ref
  IL_0026: dup
  IL_0027: ldc.i4.4
  IL_0028: ldstr 0x700017DA  // "floorLab"
  IL_002D: stelem.ref
  IL_002E: stsfld 0x04000019  // RuinaModStudio.StageReview.Forge::Keys
  IL_0033: ldc.i4.5
  IL_0034: newarr 0x0100006A  // System.String
  IL_0039: dup
  IL_003A: ldc.i4.0
  IL_003B: ldstr 0x700017EC  // "配装与发言"
  IL_0040: stelem.ref
  IL_0041: dup
  IL_0042: ldc.i4.1
  IL_0043: ldstr 0x700017F8  // "攻击演出"
  IL_0048: stelem.ref
  IL_0049: dup
  IL_004A: ldc.i4.2
  IL_004B: ldstr 0x70001802  // "跨幕模拟"
  IL_0050: stelem.ref
  IL_0051: dup
  IL_0052: ldc.i4.3
  IL_0053: ldstr 0x7000180C  // "敌人 AI"
  IL_0058: stelem.ref
  IL_0059: dup
  IL_005A: ldc.i4.4
  IL_005B: ldstr 0x70001818  // "战斗地图"
  IL_0060: stelem.ref
  IL_0061: stsfld 0x0400001A  // RuinaModStudio.StageReview.Forge::Names
  IL_0066: newobj 0x0A000190  // System.Text.Json.JsonSerializerOptions::.ctor
  IL_006B: dup
  IL_006C: ldc.i4.1
  IL_006D: callvirt 0x0A000191  // System.Text.Json.JsonSerializerOptions::set_WriteIndented
  IL_0072: dup
  IL_0073: ldc.i4.1
  IL_0074: callvirt 0x0A000192  // System.Text.Json.JsonSerializerOptions::set_IncludeFields
  IL_0079: stsfld 0x0400002A  // RuinaModStudio.StageReview.Forge::Json
  IL_007E: ldc.i4.4
  IL_007F: newarr 0x0100006A  // System.String
  IL_0084: dup
  IL_0085: ldc.i4.0
  IL_0086: ldstr 0x70001822  // "游戏默认"
  IL_008B: stelem.ref
  IL_008C: dup
  IL_008D: ldc.i4.1
  IL_008E: ldstr 0x7000182C  // "体力最低"
  IL_0093: stelem.ref
  IL_0094: dup
  IL_0095: ldc.i4.2
  IL_0096: ldstr 0x70001836  // "体力最高"
  IL_009B: stelem.ref
  IL_009C: dup
  IL_009D: ldc.i4.3
  IL_009E: ldstr 0x70001840  // "光芒最多"
  IL_00A3: stelem.ref
  IL_00A4: stsfld 0x0400002C  // RuinaModStudio.StageReview.Forge::Targets
  IL_00A9: ret
.end

.method 0x0600005D RuinaModStudio.StageReview.Forge::<.ctor>b__37_0
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04000028  // RuinaModStudio.StageReview.Forge::save
  IL_0006: brtrue.s IL_0013
  IL_0008: ldstr 0x7000184A  // "配装请先预览，再写入项目。"
  IL_000D: newobj 0x0A000137  // System.Exception::.ctor
  IL_0012: throw
  IL_0013: ldarg.0
  IL_0014: ldfld 0x04000028  // RuinaModStudio.StageReview.Forge::save
  IL_0019: callvirt 0x0A00013D  // System.Action::Invoke
  IL_001E: ldarg.0
  IL_001F: ldfld 0x0400001F  // RuinaModStudio.StageReview.Forge::status
  IL_0024: ldstr 0x70001866  // "已保存到 "
  IL_0029: ldarg.0
  IL_002A: ldfld 0x04000025  // RuinaModStudio.StageReview.Forge::store
  IL_002F: call 0x0A000088  // System.String::Concat
  IL_0034: callvirt 0x0A00008D  // Avalonia.Controls.TextBlock::set_Text
  IL_0039: ret
.end

.method 0x0600005E RuinaModStudio.StageReview.Forge::<.ctor>b__37_1
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.0
  IL_0002: ldftn 0x0600005F  // RuinaModStudio.StageReview.Forge::<.ctor>b__37_5
  IL_0008: newobj 0x0A000151  // System.Action::.ctor
  IL_000D: call 0x06000038  // RuinaModStudio.StageReview.Forge::Safe
  IL_0012: ret
.end

.method 0x0600005F RuinaModStudio.StageReview.Forge::<.ctor>b__37_5
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04000029  // RuinaModStudio.StageReview.Forge::tick
  IL_0006: dup
  IL_0007: brtrue.s IL_000B
  IL_0009: pop
  IL_000A: ret
  IL_000B: callvirt 0x0A00013D  // System.Action::Invoke
  IL_0010: ret
.end

.method 0x06000060 RuinaModStudio.StageReview.Forge::<.ctor>b__37_2
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x0600003C  // RuinaModStudio.StageReview.Forge::Stop
  IL_0006: ldarg.0
  IL_0007: call 0x0600003D  // RuinaModStudio.StageReview.Forge::DisposeImages
  IL_000C: ret
.end

.method 0x06000061 RuinaModStudio.StageReview.Forge::<Skins>b__64_1
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x0400001D  // RuinaModStudio.StageReview.Forge::project
  IL_0006: callvirt 0x0A00005E  // RuinaModStudio.Models.ModProject::get_RootPath
  IL_000B: ldstr 0x70001872  // "Resource/CharacterSkin/"
  IL_0010: ldarg.1
  IL_0011: ldstr 0x700018A2  // "/ClothCustom/Default.png"
  IL_0016: call 0x0A000119  // System.String::Concat
  IL_001B: call 0x06000012  // RuinaModStudio.StageReview.Tools::Local
  IL_0020: ldnull
  IL_0021: cgt.un
  IL_0023: ret
.end

.method 0x06000062 RuinaModStudio.StageReview.Forge::<Actor>g__FileFor|65_0
.header 0x3013 5 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x0400001D  // RuinaModStudio.StageReview.Forge::project
  IL_0006: callvirt 0x0A00005E  // RuinaModStudio.Models.ModProject::get_RootPath
  IL_000B: ldc.i4.5
  IL_000C: newarr 0x0100006A  // System.String
  IL_0011: dup
  IL_0012: ldc.i4.0
  IL_0013: ldstr 0x70001872  // "Resource/CharacterSkin/"
  IL_0018: stelem.ref
  IL_0019: dup
  IL_001A: ldc.i4.1
  IL_001B: ldarg.2
  IL_001C: ldfld 0x040000E1  // <>c__DisplayClass65_0::skin
  IL_0021: stelem.ref
  IL_0022: dup
  IL_0023: ldc.i4.2
  IL_0024: ldstr 0x700018D4  // "/ClothCustom/"
  IL_0029: stelem.ref
  IL_002A: dup
  IL_002B: ldc.i4.3
  IL_002C: ldarg.1
  IL_002D: stelem.ref
  IL_002E: dup
  IL_002F: ldc.i4.4
  IL_0030: ldstr 0x7000053D  // ".png"
  IL_0035: stelem.ref
  IL_0036: call 0x0A00016A  // System.String::Concat
  IL_003B: call 0x06000012  // RuinaModStudio.StageReview.Tools::Local
  IL_0040: ret
.end

.method 0x06000063 RuinaModStudio.StageReview.Forge::<Rounds>g__NumBox|71_0
.header 0x3013 6 0x11000029
  IL_0000: ldarga.s 2
  IL_0002: call 0x0A00018F  // System.Int32::ToString
  IL_0007: ldc.i4.s 73
  IL_0009: ldc.i4.0
  IL_000A: call 0x0600002F  // RuinaModStudio.StageReview.Forge::Txt
  IL_000F: stloc.0
  IL_0010: ldarg.0
  IL_0011: ldc.i4.1
  IL_0012: newarr 0x01000038  // Avalonia.Controls.Control
  IL_0017: dup
  IL_0018: ldc.i4.0
  IL_0019: ldarg.1
  IL_001A: ldloc.0
  IL_001B: call 0x06000035  // RuinaModStudio.StageReview.Forge::Box
  IL_0020: stelem.ref
  IL_0021: call 0x06000036  // RuinaModStudio.StageReview.Forge::Put
  IL_0026: ldloc.0
  IL_0027: ret
.end

.method 0x06000064 RuinaModStudio.StageReview.Forge::<Rounds>g__Prop|71_7
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: callvirt 0x0A00002D  // System.Object::GetType
  IL_0006: ldarg.1
  IL_0007: callvirt 0x0A000193  // System.Type::GetProperty
  IL_000C: dup
  IL_000D: brtrue.s IL_0012
  IL_000F: pop
  IL_0010: ldnull
  IL_0011: ret
  IL_0012: ldarg.0
  IL_0013: call 0x0A000170  // System.Reflection.PropertyInfo::GetValue
  IL_0018: ret
.end

.method 0x06000106 <>c::.cctor
.header 0x2 8 0x0
  IL_0000: newobj 0x06000107  // <>c::.ctor
  IL_0005: stsfld 0x040000A9  // <>c::<>9
  IL_000A: ret
.end

.method 0x06000107 <>c::.ctor
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x0A00001A  // System.Object::.ctor
  IL_0006: ret
.end

.method 0x06000108 <>c::<Attach>b__5_0
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: callvirt 0x0A000204  // Avalonia.StyledElement::get_Name
  IL_0006: ldstr 0x70000911  // "BattleForge"
  IL_000B: call 0x0A00004A  // System.String::op_Equality
  IL_0010: ret
.end

.method 0x06000109 <>c::<.ctor>b__37_3
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: ret
.end

.method 0x0600010A <>c::<Kit>b__48_0
.header 0x3013 2 0x1100001e
  IL_0000: ldarg.1
  IL_0001: ldstr 0x70000267  // "START_BATTLE"
  IL_0006: call 0x0A00004A  // System.String::op_Equality
  IL_000B: brtrue.s IL_0043
  IL_000D: ldarg.1
  IL_000E: ldstr 0x70000287  // "COLLEAGUE_DEATH"
  IL_0013: call 0x0A00004A  // System.String::op_Equality
  IL_0018: brtrue.s IL_004B
  IL_001A: ldarg.1
  IL_001B: ldstr 0x700002B1  // "BATTLE_VICTORY"
  IL_0020: call 0x0A00004A  // System.String::op_Equality
  IL_0025: brtrue.s IL_0053
  IL_0027: ldarg.1
  IL_0028: ldstr 0x70001952  // "DEATH"
  IL_002D: call 0x0A00004A  // System.String::op_Equality
  IL_0032: brtrue.s IL_005B
  IL_0034: ldarg.1
  IL_0035: ldstr 0x7000195E  // "KILLS_OPPONENT"
  IL_003A: call 0x0A00004A  // System.String::op_Equality
  IL_003F: brtrue.s IL_0063
  IL_0041: br.s IL_006B
  IL_0043: ldstr 0x70000281  // "开场"
  IL_0048: stloc.0
  IL_0049: br.s IL_006D
  IL_004B: ldstr 0x700002A7  // "同伴阵亡"
  IL_0050: stloc.0
  IL_0051: br.s IL_006D
  IL_0053: ldstr 0x700002CF  // "胜利"
  IL_0058: stloc.0
  IL_0059: br.s IL_006D
  IL_005B: ldstr 0x70003B2E  // "死亡"
  IL_0060: stloc.0
  IL_0061: br.s IL_006D
  IL_0063: ldstr 0x70003B34  // "击杀"
  IL_0068: stloc.0
  IL_0069: br.s IL_006D
  IL_006B: ldarg.1
  IL_006C: stloc.0
  IL_006D: ldloc.0
  IL_006E: ret
.end

.method 0x0600010B <>c::<Kit>b__48_10
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: callvirt 0x0A000218  // ::Invoke
  IL_0006: ret
.end

.method 0x0600010C <>c::<Skins>b__64_0
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: call 0x0A0000CE  // System.IO.Path::GetFileName
  IL_0006: ret
.end

.method 0x0600010D <>c::<Motion>b__66_22
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: callvirt 0x0A000219  // ::Invoke
  IL_0006: ret
.end

.method 0x0600010E <>c::<Motion>b__66_23
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: callvirt 0x06000075  // RuinaModStudio.StageReview.Beat::get_Dice
  IL_0006: ret
.end

.method 0x0600010F <>c::<Motion>b__66_24
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: callvirt 0x06000075  // RuinaModStudio.StageReview.Beat::get_Dice
  IL_0006: ret
.end

.method 0x06000110 <>c::<Motion>b__66_25
.header 0x2 8 0x0
  IL_0000: ldstr 0x7000207A  // "第 "
  IL_0005: ldarga.s 1
  IL_0007: call 0x0A00018F  // System.Int32::ToString
  IL_000C: ldstr 0x70003B3A  // " 骰"
  IL_0011: call 0x0A000119  // System.String::Concat
  IL_0016: ret
.end

.method 0x06000111 <>c::<Motion>b__66_27
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: callvirt 0x0600007D  // RuinaModStudio.StageReview.Beat::get_Delay
  IL_0006: ret
.end

.method 0x06000112 <>c::<Motion>b__66_29
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: callvirt 0x06000075  // RuinaModStudio.StageReview.Beat::get_Dice
  IL_0006: ret
.end

.method 0x06000113 <>c::<Map>b__67_0
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: ldc.i4 214
  IL_0006: ldc.i4.0
  IL_0007: call 0x0600002F  // RuinaModStudio.StageReview.Forge::Txt
  IL_000C: ret
.end

.method 0x06000114 <>c::<Map>b__67_1
.header 0x2 8 0x0
  IL_0000: ldarga.s 1
  IL_0002: ldstr 0x70003B40  // "0.#######"
  IL_0007: call 0x0A000138  // System.Globalization.CultureInfo::get_InvariantCulture
  IL_000C: call 0x0A00013B  // System.Double::ToString
  IL_0011: ldc.i4.s 95
  IL_0013: ldc.i4.0
  IL_0014: call 0x0600002F  // RuinaModStudio.StageReview.Forge::Txt
  IL_0019: ret
.end

.method 0x06000115 <>c::<Map>b__67_2
.header 0x2 8 0x0
  IL_0000: newobj 0x0A00009C  // Avalonia.Controls.CheckBox::.ctor
  IL_0005: dup
  IL_0006: ldstr 0x70003B54  // "显示"
  IL_000B: callvirt 0x0A000037  // Avalonia.Controls.ContentControl::set_Content
  IL_0010: dup
  IL_0011: ldc.i4.1
  IL_0012: newobj 0x0A00009D  // ::.ctor
  IL_0017: callvirt 0x0A00009E  // Avalonia.Controls.Primitives.ToggleButton::set_IsChecked
  IL_001C: ret
.end

.method 0x06000116 <>c::<Map>b__67_9
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: ldc.r8 0x0.0p+0
  IL_000A: ldc.r8 0x1.0000000000000p+0
  IL_0013: call 0x06000033  // RuinaModStudio.StageReview.Forge::Decimal
  IL_0018: ret
.end

.method 0x06000117 <>c::<Map>b__67_11
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: callvirt 0x0A000049  // System.String::get_Length
  IL_0006: ldc.i4.0
  IL_0007: cgt
  IL_0009: ret
.end

.method 0x06000118 <>c::<Rounds>b__71_8
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: ldstr 0x70003B5A  // "Script"
  IL_0006: call 0x06000064  // RuinaModStudio.StageReview.Forge::<Rounds>g__Prop|71_7
  IL_000B: dup
  IL_000C: brtrue.s IL_0012
  IL_000E: pop
  IL_000F: ldnull
  IL_0010: br.s IL_0017
  IL_0012: callvirt 0x0A000021  // System.Object::ToString
  IL_0017: dup
  IL_0018: brtrue.s IL_0020
  IL_001A: pop
  IL_001B: ldstr 0x70003B68  // "规则"
  IL_0020: ret
.end

.method 0x06000119 <>c::<Rounds>b__71_13
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: callvirt 0x0A00021A  // ::Invoke
  IL_0006: ret
.end

.method 0x0600011A <>c::<Brain>b__73_0
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: call 0x06000059  // RuinaModStudio.StageReview.Forge::Id
  IL_0006: ldc.i4.0
  IL_0007: cgt
  IL_0009: ret
.end

.method 0x0600011B <>c::<Brain>b__73_12
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: callvirt 0x0A00021B  // ::Invoke
  IL_0006: ret
.end

.method 0x0600011C <>c::<Brain>b__73_13
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: callvirt 0x060000C0  // RuinaModStudio.StageReview.Priority::get_Card
  IL_0006: ret
.end

.method 0x0600011D <>c::<Brain>b__73_16
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: callvirt 0x060000CC  // RuinaModStudio.StageReview.Priority::get_Add
  IL_0006: ret
.end

.method 0x0600011E <>c::<Brain>b__73_17
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: callvirt 0x060000CE  // RuinaModStudio.StageReview.Priority::get_Aim
  IL_0006: ret
.end

.method 0x0600011F <>c::<Brain>b__73_18
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: ldc.i4.0
  IL_0002: cgt.un
  IL_0004: ret
.end

.method 0x06000120 <>c::<Brain>b__73_19
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: ldfld 0x0A00021C  // ::Item1
  IL_0006: ret
.end

.method 0x06000121 <>c__DisplayClass35_0::.ctor
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x0A00001A  // System.Object::.ctor
  IL_0006: ret
.end

.method 0x06000122 <>c__DisplayClass35_0::<Btn>b__0
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x040000C3  // <>c__DisplayClass35_0::<>4__this
  IL_0006: ldarg.0
  IL_0007: ldfld 0x040000C4  // <>c__DisplayClass35_0::action
  IL_000C: call 0x06000038  // RuinaModStudio.StageReview.Forge::Safe
  IL_0011: ret
.end

.method 0x06000123 <>c__DisplayClass37_0::.ctor
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x0A00001A  // System.Object::.ctor
  IL_0006: ret
.end

.method 0x06000124 <>c__DisplayClass37_0::<.ctor>b__4
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x040000C6  // <>c__DisplayClass37_0::<>4__this
  IL_0006: ldarg.0
  IL_0007: ldfld 0x040000C5  // <>c__DisplayClass37_0::ix
  IL_000C: call 0x0600003E  // RuinaModStudio.StageReview.Forge::Open
  IL_0011: ret
.end

.method 0x06000125 <>c__DisplayClass40_0::.ctor
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x0A00001A  // System.Object::.ctor
  IL_0006: ret
.end

.method 0x06000126 <>c__DisplayClass40_0::<Open>b__0
.header 0x3013 1 0x11000026
  IL_0000: ldarg.0
  IL_0001: ldfld 0x040000C7  // <>c__DisplayClass40_0::n
  IL_0006: stloc.0
  IL_0007: ldloc.0
  IL_0008: switch IL_0022,IL_002E,IL_003A,IL_0046,IL_0052
  IL_0021: ret
  IL_0022: ldarg.0
  IL_0023: ldfld 0x040000C8  // <>c__DisplayClass40_0::<>4__this
  IL_0028: call 0x06000044  // RuinaModStudio.StageReview.Forge::Kit
  IL_002D: ret
  IL_002E: ldarg.0
  IL_002F: ldfld 0x040000C8  // <>c__DisplayClass40_0::<>4__this
  IL_0034: call 0x06000055  // RuinaModStudio.StageReview.Forge::Motion
  IL_0039: ret
  IL_003A: ldarg.0
  IL_003B: ldfld 0x040000C8  // <>c__DisplayClass40_0::<>4__this
  IL_0040: call 0x0600005A  // RuinaModStudio.StageReview.Forge::Rounds
  IL_0045: ret
  IL_0046: ldarg.0
  IL_0047: ldfld 0x040000C8  // <>c__DisplayClass40_0::<>4__this
  IL_004C: call 0x0600005B  // RuinaModStudio.StageReview.Forge::Brain
  IL_0051: ret
  IL_0052: ldarg.0
  IL_0053: ldfld 0x040000C8  // <>c__DisplayClass40_0::<>4__this
  IL_0058: call 0x06000056  // RuinaModStudio.StageReview.Forge::Map
  IL_005D: ret
.end

.method 0x06000127 <>c__DisplayClass48_0::.ctor
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x0A00001A  // System.Object::.ctor
  IL_0006: ret
.end

.method 0x06000128 <>c__DisplayClass48_0::<Kit>b__1
.header 0x3013 4 0x1100003e
  IL_0000: ldarg.0
  IL_0001: ldfld 0x040000C9  // <>c__DisplayClass48_0::<>4__this
  IL_0006: ldarg.0
  IL_0007: ldfld 0x040000D3  // <>c__DisplayClass48_0::<>9__7
  IL_000C: dup
  IL_000D: brtrue.s IL_0025
  IL_000F: pop
  IL_0010: ldarg.0
  IL_0011: ldarg.0
  IL_0012: ldftn 0x06000129  // <>c__DisplayClass48_0::<Kit>b__7
  IL_0018: newobj 0x0A000151  // System.Action::.ctor
  IL_001D: dup
  IL_001E: stloc.0
  IL_001F: stfld 0x040000D3  // <>c__DisplayClass48_0::<>9__7
  IL_0024: ldloc.0
  IL_0025: call 0x06000038  // RuinaModStudio.StageReview.Forge::Safe
  IL_002A: ret
.end

.method 0x06000129 <>c__DisplayClass48_0::<Kit>b__7
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x040000CA  // <>c__DisplayClass48_0::detail
  IL_0006: ldarg.0
  IL_0007: ldfld 0x040000CB  // <>c__DisplayClass48_0::roster
  IL_000C: ldarg.0
  IL_000D: ldfld 0x040000CC  // <>c__DisplayClass48_0::source
  IL_0012: call 0x06000037  // RuinaModStudio.StageReview.Forge::Pick
  IL_0017: callvirt 0x0600006E  // RuinaModStudio.StageReview.Roster::Describe
  IL_001C: callvirt 0x0A00008D  // Avalonia.Controls.TextBlock::set_Text
  IL_0021: ret
.end

.method 0x0600012A <>c__DisplayClass48_0::<Kit>g__Guests|2
.header 0x301b 13 0x1100003f
  IL_0000: ldarg.0
  IL_0001: ldfld 0x040000CD  // <>c__DisplayClass48_0::panel
  IL_0006: callvirt 0x0A000031  // Avalonia.Controls.Panel::get_Children
  IL_000B: callvirt 0x0A0000EA  // ::Clear
  IL_0010: ldarg.0
  IL_0011: ldfld 0x040000CE  // <>c__DisplayClass48_0::plan
  IL_0016: callvirt 0x0A00021D  // ::Clear
  IL_001B: ldc.i4.0
  IL_001C: stloc.0
  IL_001D: ldarg.0
  IL_001E: ldfld 0x040000CB  // <>c__DisplayClass48_0::roster
  IL_0023: ldfld 0x0400002D  // RuinaModStudio.StageReview.Roster::Guests
  IL_0028: callvirt 0x0A00021E  // ::GetEnumerator
  IL_002D: stloc.1
  IL_002E: br IL_01C9
  IL_0033: newobj 0x0600012F  // <>c__DisplayClass48_1::.ctor
  IL_0038: stloc.2
  IL_0039: ldloc.2
  IL_003A: ldloca.s 1
  IL_003C: call 0x0A00021F  // ::get_Current
  IL_0041: stfld 0x040000D4  // <>c__DisplayClass48_1::g
  IL_0046: ldloc.2
  IL_0047: newobj 0x0A00009C  // Avalonia.Controls.CheckBox::.ctor
  IL_004C: dup
  IL_004D: ldc.i4.0
  IL_004E: newobj 0x0A00009D  // ::.ctor
  IL_0053: callvirt 0x0A00009E  // Avalonia.Controls.Primitives.ToggleButton::set_IsChecked
  IL_0058: dup
  IL_0059: ldloc.2
  IL_005A: ldfld 0x040000D4  // <>c__DisplayClass48_1::g
  IL_005F: callvirt 0x06000185  // Choice::get_Id
  IL_0064: ldstr 0x7000076F  // "   "
  IL_0069: ldloc.2
  IL_006A: ldfld 0x040000D4  // <>c__DisplayClass48_1::g
  IL_006F: callvirt 0x06000189  // Choice::get_Name
  IL_0074: call 0x0A000119  // System.String::Concat
  IL_0079: callvirt 0x0A000037  // Avalonia.Controls.ContentControl::set_Content
  IL_007E: stfld 0x040000D8  // <>c__DisplayClass48_1::on
  IL_0083: ldloc.2
  IL_0084: ldarg.0
  IL_0085: ldfld 0x040000CF  // <>c__DisplayClass48_0::fresh
  IL_008A: ldloc.0
  IL_008B: dup
  IL_008C: ldc.i4.1
  IL_008D: add
  IL_008E: stloc.0
  IL_008F: ldelem.ref
  IL_0090: ldc.i4.s 102
  IL_0092: ldc.i4.0
  IL_0093: call 0x0600002F  // RuinaModStudio.StageReview.Forge::Txt
  IL_0098: stfld 0x040000D5  // <>c__DisplayClass48_1::id
  IL_009D: ldloc.2
  IL_009E: newobj 0x0A00009C  // Avalonia.Controls.CheckBox::.ctor
  IL_00A3: dup
  IL_00A4: ldstr 0x70003B6E  // "沿用独占编号"
  IL_00A9: callvirt 0x0A000037  // Avalonia.Controls.ContentControl::set_Content
  IL_00AE: dup
  IL_00AF: ldc.i4.0
  IL_00B0: newobj 0x0A00009D  // ::.ctor
  IL_00B5: callvirt 0x0A00009E  // Avalonia.Controls.Primitives.ToggleButton::set_IsChecked
  IL_00BA: stfld 0x040000D6  // <>c__DisplayClass48_1::sync
  IL_00BF: ldloc.2
  IL_00C0: ldloc.2
  IL_00C1: ldfld 0x040000D5  // <>c__DisplayClass48_1::id
  IL_00C6: call 0x06000031  // RuinaModStudio.StageReview.Forge::Value
  IL_00CB: stfld 0x040000D7  // <>c__DisplayClass48_1::next
  IL_00D0: ldloc.2
  IL_00D1: ldfld 0x040000D6  // <>c__DisplayClass48_1::sync
  IL_00D6: ldloc.2
  IL_00D7: ldftn 0x06000130  // <>c__DisplayClass48_1::<Kit>b__8
  IL_00DD: newobj 0x0A00003D  // ::.ctor
  IL_00E2: callvirt 0x0A0000C8  // Avalonia.Controls.Primitives.ToggleButton::add_IsCheckedChanged
  IL_00E7: ldloc.2
  IL_00E8: ldarg.0
  IL_00E9: ldfld 0x040000CB  // <>c__DisplayClass48_0::roster
  IL_00EE: ldfld 0x0400002F  // RuinaModStudio.StageReview.Roster::Events
  IL_00F3: ldarg.0
  IL_00F4: ldfld 0x040000D0  // <>c__DisplayClass48_0::events
  IL_00F9: callvirt 0x0A0000F3  // Avalonia.Controls.Primitives.SelectingItemsControl::get_SelectedIndex
  IL_00FE: callvirt 0x0A0001AA  // ::get_Item
  IL_0103: stfld 0x040000D9  // <>c__DisplayClass48_1::ev
  IL_0108: ldloc.2
  IL_0109: ldarg.0
  IL_010A: ldfld 0x040000CB  // <>c__DisplayClass48_0::roster
  IL_010F: ldloc.2
  IL_0110: ldfld 0x040000D4  // <>c__DisplayClass48_1::g
  IL_0115: callvirt 0x06000187  // Choice::get_Book
  IL_011A: ldloc.2
  IL_011B: ldfld 0x040000D9  // <>c__DisplayClass48_1::ev
  IL_0120: callvirt 0x0600006F  // RuinaModStudio.StageReview.Roster::Lines
  IL_0125: ldc.i4.0
  IL_0126: ldc.i4.1
  IL_0127: call 0x0600002F  // RuinaModStudio.StageReview.Forge::Txt
  IL_012C: stfld 0x040000DA  // <>c__DisplayClass48_1::line
  IL_0131: ldarg.0
  IL_0132: ldfld 0x040000CD  // <>c__DisplayClass48_0::panel
  IL_0137: ldc.i4.1
  IL_0138: newarr 0x01000038  // Avalonia.Controls.Control
  IL_013D: dup
  IL_013E: ldc.i4.0
  IL_013F: ldc.i4.3
  IL_0140: newarr 0x01000038  // Avalonia.Controls.Control
  IL_0145: dup
  IL_0146: ldc.i4.0
  IL_0147: ldloc.2
  IL_0148: ldfld 0x040000D8  // <>c__DisplayClass48_1::on
  IL_014D: stelem.ref
  IL_014E: dup
  IL_014F: ldc.i4.1
  IL_0150: ldc.i4.3
  IL_0151: newarr 0x01000038  // Avalonia.Controls.Control
  IL_0156: dup
  IL_0157: ldc.i4.0
  IL_0158: ldstr 0x70003B7C  // "原 "
  IL_015D: ldloc.2
  IL_015E: ldfld 0x040000D4  // <>c__DisplayClass48_1::g
  IL_0163: callvirt 0x06000187  // Choice::get_Book
  IL_0168: ldstr 0x70003B82  // " →"
  IL_016D: call 0x0A000119  // System.String::Concat
  IL_0172: ldc.r8 0x1.c000000000000p+3
  IL_017B: ldstr 0x70000BEB  // "#D5D8E3"
  IL_0180: call 0x0600002B  // RuinaModStudio.StageReview.Forge::Label
  IL_0185: stelem.ref
  IL_0186: dup
  IL_0187: ldc.i4.1
  IL_0188: ldloc.2
  IL_0189: ldfld 0x040000D5  // <>c__DisplayClass48_1::id
  IL_018E: stelem.ref
  IL_018F: dup
  IL_0190: ldc.i4.2
  IL_0191: ldloc.2
  IL_0192: ldfld 0x040000D6  // <>c__DisplayClass48_1::sync
  IL_0197: stelem.ref
  IL_0198: call 0x0600002D  // RuinaModStudio.StageReview.Forge::Row
  IL_019D: stelem.ref
  IL_019E: dup
  IL_019F: ldc.i4.2
  IL_01A0: ldloc.2
  IL_01A1: ldfld 0x040000DA  // <>c__DisplayClass48_1::line
  IL_01A6: stelem.ref
  IL_01A7: call 0x0600002E  // RuinaModStudio.StageReview.Forge::Card
  IL_01AC: stelem.ref
  IL_01AD: call 0x06000036  // RuinaModStudio.StageReview.Forge::Put
  IL_01B2: ldarg.0
  IL_01B3: ldfld 0x040000CE  // <>c__DisplayClass48_0::plan
  IL_01B8: ldloc.2
  IL_01B9: ldftn 0x06000131  // <>c__DisplayClass48_1::<Kit>b__9
  IL_01BF: newobj 0x0A000220  // ::.ctor
  IL_01C4: callvirt 0x0A000221  // ::Add
  IL_01C9: ldloca.s 1
  IL_01CB: call 0x0A000222  // ::MoveNext
  IL_01D0: brtrue IL_0033
  IL_01D5: leave.s IL_01E5
  IL_01D7: ldloca.s 1
  IL_01D9: constrained. 0x1B00006B
  IL_01DF: callvirt 0x0A000011  // System.IDisposable::Dispose
  IL_01E4: endfinally
  IL_01E5: ret
.eh.fat 2 46 425 471 14 0
.end

.method 0x0600012B <>c__DisplayClass48_0::<Kit>b__3
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x040000C9  // <>c__DisplayClass48_0::<>4__this
  IL_0006: ldarg.0
  IL_0007: ldftn 0x0600012A  // <>c__DisplayClass48_0::<Kit>g__Guests|2
  IL_000D: newobj 0x0A000151  // System.Action::.ctor
  IL_0012: call 0x06000038  // RuinaModStudio.StageReview.Forge::Safe
  IL_0017: ret
.end

.method 0x0600012C <>c__DisplayClass48_0::<Kit>g__Review|4
.header 0x301b 6 0x11000040
  IL_0000: ldarg.0
  IL_0001: ldfld 0x040000C9  // <>c__DisplayClass48_0::<>4__this
  IL_0006: call 0x06000043  // RuinaModStudio.StageReview.Forge::EnsureClean
  IL_000B: ldarg.0
  IL_000C: ldfld 0x040000CE  // <>c__DisplayClass48_0::plan
  IL_0011: ldsfld 0x040000AD  // <>c::<>9__48_10
  IL_0016: dup
  IL_0017: brtrue.s IL_0030
  IL_0019: pop
  IL_001A: ldsfld 0x040000A9  // <>c::<>9
  IL_001F: ldftn 0x0600010B  // <>c::<Kit>b__48_10
  IL_0025: newobj 0x0A000223  // ::.ctor
  IL_002A: dup
  IL_002B: stsfld 0x040000AD  // <>c::<>9__48_10
  IL_0030: call 0x2B000062  // System.Linq.Enumerable::Select
  IL_0035: call 0x2B000063  // System.Linq.Enumerable::OfType
  IL_003A: call 0x2B000064  // System.Linq.Enumerable::ToList
  IL_003F: stloc.0
  IL_0040: ldarg.0
  IL_0041: ldfld 0x040000CC  // <>c__DisplayClass48_0::source
  IL_0046: call 0x06000037  // RuinaModStudio.StageReview.Forge::Pick
  IL_004B: ldloc.0
  IL_004C: newobj 0x0A000224  // ::.ctor
  IL_0051: ldnull
  IL_0052: call 0x2B000065  // System.Text.Json.JsonSerializer::Serialize
  IL_0057: stloc.1
  IL_0058: ldarg.1
  IL_0059: brfalse.s IL_0074
  IL_005B: ldarg.0
  IL_005C: ldfld 0x040000D1  // <>c__DisplayClass48_0::snapshot
  IL_0061: ldloc.1
  IL_0062: call 0x0A00004C  // System.String::op_Inequality
  IL_0067: brfalse.s IL_0074
  IL_0069: ldstr 0x70003B88  // "请按当前选择重新预览。"
  IL_006E: newobj 0x0A000137  // System.Exception::.ctor
  IL_0073: throw
  IL_0074: ldarg.0
  IL_0075: ldfld 0x040000D2  // <>c__DisplayClass48_0::result
  IL_007A: ldarg.0
  IL_007B: ldfld 0x040000CB  // <>c__DisplayClass48_0::roster
  IL_0080: ldarg.0
  IL_0081: ldfld 0x040000CC  // <>c__DisplayClass48_0::source
  IL_0086: call 0x06000037  // RuinaModStudio.StageReview.Forge::Pick
  IL_008B: ldloc.0
  IL_008C: ldarg.1
  IL_008D: callvirt 0x06000070  // RuinaModStudio.StageReview.Roster::Apply
  IL_0092: callvirt 0x0A00008D  // Avalonia.Controls.TextBlock::set_Text
  IL_0097: ldarg.0
  IL_0098: ldloc.1
  IL_0099: stfld 0x040000D1  // <>c__DisplayClass48_0::snapshot
  IL_009E: ldarg.1
  IL_009F: brtrue.s IL_00B7
  IL_00A1: ldarg.0
  IL_00A2: ldfld 0x040000C9  // <>c__DisplayClass48_0::<>4__this
  IL_00A7: ldfld 0x0400001F  // RuinaModStudio.StageReview.Forge::status
  IL_00AC: ldstr 0x70003BA0  // "核对右侧变更清单后可写入。"
  IL_00B1: callvirt 0x0A00008D  // Avalonia.Controls.TextBlock::set_Text
  IL_00B6: ret
  IL_00B7: ldarg.0
  IL_00B8: ldfld 0x040000C9  // <>c__DisplayClass48_0::<>4__this
  IL_00BD: ldfld 0x0400001F  // RuinaModStudio.StageReview.Forge::status
  IL_00C2: ldstr 0x70003BBC  // "已写入。主窗口可撤销。"
  IL_00C7: callvirt 0x0A00008D  // Avalonia.Controls.TextBlock::set_Text
  IL_00CC: ldc.i4.2
  IL_00CD: newarr 0x0100006A  // System.String
  IL_00D2: dup
  IL_00D3: ldc.i4.0
  IL_00D4: ldstr 0x70003BD4  // "AfterDataChange"
  IL_00D9: stelem.ref
  IL_00DA: dup
  IL_00DB: ldc.i4.1
  IL_00DC: ldstr 0x70003BF4  // "RefreshEditorLists"
  IL_00E1: stelem.ref
  IL_00E2: stloc.3
  IL_00E3: ldc.i4.0
  IL_00E4: stloc.s 4
  IL_00E6: br.s IL_011F
  IL_00E8: ldloc.3
  IL_00E9: ldloc.s 4
  IL_00EB: ldelem.ref
  IL_00EC: stloc.s 5
  IL_00EE: ldtoken 0x01000011  // RuinaModStudio.Views.MainWindow
  IL_00F3: call 0x0A000126  // System.Type::GetTypeFromHandle
  IL_00F8: ldloc.s 5
  IL_00FA: ldc.i4.s 52
  IL_00FC: call 0x0A000127  // System.Type::GetMethod
  IL_0101: dup
  IL_0102: brtrue.s IL_0107
  IL_0104: pop
  IL_0105: br.s IL_0119
  IL_0107: ldarg.0
  IL_0108: ldfld 0x040000C9  // <>c__DisplayClass48_0::<>4__this
  IL_010D: ldfld 0x0400001C  // RuinaModStudio.StageReview.Forge::owner
  IL_0112: ldnull
  IL_0113: call 0x0A000128  // System.Reflection.MethodBase::Invoke
  IL_0118: pop
  IL_0119: ldloc.s 4
  IL_011B: ldc.i4.1
  IL_011C: add
  IL_011D: stloc.s 4
  IL_011F: ldloc.s 4
  IL_0121: ldloc.3
  IL_0122: ldlen
  IL_0123: conv.i4
  IL_0124: blt.s IL_00E8
  IL_0126: ldarg.0
  IL_0127: ldfld 0x040000C9  // <>c__DisplayClass48_0::<>4__this
  IL_012C: ldfld 0x0400001C  // RuinaModStudio.StageReview.Forge::owner
  IL_0131: ldstr 0x70003C1A  // "_invitationTable"
  IL_0136: call 0x2B000066  // RuinaModStudio.StageReview.Forge::Get
  IL_013B: stloc.2
  IL_013C: ldloc.2
  IL_013D: brfalse.s IL_0176
  IL_013F: ldtoken 0x01000011  // RuinaModStudio.Views.MainWindow
  IL_0144: call 0x0A000126  // System.Type::GetTypeFromHandle
  IL_0149: ldstr 0x70003C3C  // "ReloadInvitation"
  IL_014E: ldc.i4.s 52
  IL_0150: call 0x0A000127  // System.Type::GetMethod
  IL_0155: dup
  IL_0156: brtrue.s IL_015B
  IL_0158: pop
  IL_0159: leave.s IL_0184
  IL_015B: ldarg.0
  IL_015C: ldfld 0x040000C9  // <>c__DisplayClass48_0::<>4__this
  IL_0161: ldfld 0x0400001C  // RuinaModStudio.StageReview.Forge::owner
  IL_0166: ldc.i4.2
  IL_0167: newarr 0x01000007  // System.Object
  IL_016C: dup
  IL_016D: ldc.i4.0
  IL_016E: ldloc.2
  IL_016F: stelem.ref
  IL_0170: call 0x0A000128  // System.Reflection.MethodBase::Invoke
  IL_0175: pop
  IL_0176: leave.s IL_0184
  IL_0178: ldarg.0
  IL_0179: ldfld 0x040000C9  // <>c__DisplayClass48_0::<>4__this
  IL_017E: call 0x0A000124  // Avalonia.Controls.Window::Close
  IL_0183: endfinally
  IL_0184: ret
.eh.small 2 204 172 376 12 0
.end

.method 0x0600012D <>c__DisplayClass48_0::<Kit>b__5
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldc.i4.0
  IL_0002: call 0x0600012C  // <>c__DisplayClass48_0::<Kit>g__Review|4
  IL_0007: ret
.end

.method 0x0600012E <>c__DisplayClass48_0::<Kit>b__6
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldc.i4.1
  IL_0002: call 0x0600012C  // <>c__DisplayClass48_0::<Kit>g__Review|4
  IL_0007: ret
.end

.method 0x0600012F <>c__DisplayClass48_1::.ctor
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x0A00001A  // System.Object::.ctor
  IL_0006: ret
.end

.method 0x06000130 <>c__DisplayClass48_1::<Kit>b__8
.header 0x3013 3 0x11000041
  IL_0000: ldarg.0
  IL_0001: ldfld 0x040000D5  // <>c__DisplayClass48_1::id
  IL_0006: ldarg.0
  IL_0007: ldfld 0x040000D6  // <>c__DisplayClass48_1::sync
  IL_000C: callvirt 0x0A000117  // Avalonia.Controls.Primitives.ToggleButton::get_IsChecked
  IL_0011: stloc.0
  IL_0012: ldloca.s 0
  IL_0014: call 0x0A000118  // ::GetValueOrDefault
  IL_0019: ldc.i4.0
  IL_001A: ceq
  IL_001C: callvirt 0x0A0000C3  // Avalonia.Input.InputElement::set_IsEnabled
  IL_0021: ldarg.0
  IL_0022: ldfld 0x040000D5  // <>c__DisplayClass48_1::id
  IL_0027: ldarg.0
  IL_0028: ldfld 0x040000D5  // <>c__DisplayClass48_1::id
  IL_002D: callvirt 0x0A000225  // Avalonia.Input.InputElement::get_IsEnabled
  IL_0032: brtrue.s IL_0041
  IL_0034: ldarg.0
  IL_0035: ldfld 0x040000D4  // <>c__DisplayClass48_1::g
  IL_003A: callvirt 0x06000187  // Choice::get_Book
  IL_003F: br.s IL_0047
  IL_0041: ldarg.0
  IL_0042: ldfld 0x040000D7  // <>c__DisplayClass48_1::next
  IL_0047: callvirt 0x0A000131  // Avalonia.Controls.TextBox::set_Text
  IL_004C: ret
.end

.method 0x06000131 <>c__DisplayClass48_1::<Kit>b__9
.header 0x3013 5 0x11000041
  IL_0000: ldarg.0
  IL_0001: ldfld 0x040000D8  // <>c__DisplayClass48_1::on
  IL_0006: callvirt 0x0A000117  // Avalonia.Controls.Primitives.ToggleButton::get_IsChecked
  IL_000B: stloc.0
  IL_000C: ldloca.s 0
  IL_000E: call 0x0A000118  // ::GetValueOrDefault
  IL_0013: brtrue.s IL_0017
  IL_0015: ldnull
  IL_0016: ret
  IL_0017: ldarg.0
  IL_0018: ldfld 0x040000D4  // <>c__DisplayClass48_1::g
  IL_001D: callvirt 0x06000185  // Choice::get_Id
  IL_0022: ldarg.0
  IL_0023: ldfld 0x040000D5  // <>c__DisplayClass48_1::id
  IL_0028: call 0x06000031  // RuinaModStudio.StageReview.Forge::Value
  IL_002D: ldarg.0
  IL_002E: ldfld 0x040000D9  // <>c__DisplayClass48_1::ev
  IL_0033: ldarg.0
  IL_0034: ldfld 0x040000DA  // <>c__DisplayClass48_1::line
  IL_0039: call 0x06000031  // RuinaModStudio.StageReview.Forge::Value
  IL_003E: ldarg.0
  IL_003F: ldfld 0x040000D6  // <>c__DisplayClass48_1::sync
  IL_0044: callvirt 0x0A000117  // Avalonia.Controls.Primitives.ToggleButton::get_IsChecked
  IL_0049: stloc.0
  IL_004A: ldloca.s 0
  IL_004C: call 0x0A000118  // ::GetValueOrDefault
  IL_0051: newobj 0x06000195  // Entry::.ctor
  IL_0056: ret
.end

.method 0x06000132 <>c__DisplayClass54_0::.ctor
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x0A00001A  // System.Object::.ctor
  IL_0006: ret
.end

.method 0x06000133 <>c__DisplayClass54_0::<Browse>b__0
.header 0x3013 2 0x11000042
  IL_0000: ldloca.s 0
  IL_0002: call 0x0A000041  // System.Runtime.CompilerServices.AsyncVoidMethodBuilder::Create
  IL_0007: stfld 0x040001A1  // <<Browse>b__0>d::<>t__builder
  IL_000C: ldloca.s 0
  IL_000E: ldarg.0
  IL_000F: stfld 0x040001A2  // <<Browse>b__0>d::<>4__this
  IL_0014: ldloca.s 0
  IL_0016: ldc.i4.m1
  IL_0017: stfld 0x040001A0  // <<Browse>b__0>d::<>1__state
  IL_001C: ldloca.s 0
  IL_001E: ldflda 0x040001A1  // <<Browse>b__0>d::<>t__builder
  IL_0023: ldloca.s 0
  IL_0025: call 0x2B000067  // System.Runtime.CompilerServices.AsyncVoidMethodBuilder::Start
  IL_002A: ret
.end

.method 0x06000134 <>c__DisplayClass5_0::.ctor
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x0A00001A  // System.Object::.ctor
  IL_0006: ret
.end

.method 0x06000135 <>c__DisplayClass5_0::<Attach>b__1
.header 0x3013 2 0x11000043
  IL_0000: ldloca.s 0
  IL_0002: call 0x0A000041  // System.Runtime.CompilerServices.AsyncVoidMethodBuilder::Create
  IL_0007: stfld 0x040001A5  // <<Attach>b__1>d::<>t__builder
  IL_000C: ldloca.s 0
  IL_000E: ldarg.0
  IL_000F: stfld 0x040001A6  // <<Attach>b__1>d::<>4__this
  IL_0014: ldloca.s 0
  IL_0016: ldc.i4.m1
  IL_0017: stfld 0x040001A4  // <<Attach>b__1>d::<>1__state
  IL_001C: ldloca.s 0
  IL_001E: ldflda 0x040001A5  // <<Attach>b__1>d::<>t__builder
  IL_0023: ldloca.s 0
  IL_0025: call 0x2B000068  // System.Runtime.CompilerServices.AsyncVoidMethodBuilder::Start
  IL_002A: ret
.end

.method 0x06000136 <>c__DisplayClass5_0::<Attach>b__3
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x040000DE  // <>c__DisplayClass5_0::w
  IL_0006: ldarg.1
  IL_0007: call 0x06000028  // RuinaModStudio.StageReview.Forge::Enabled
  IL_000C: ret
.end

.method 0x06000137 <>c__DisplayClass5_0::<Attach>b__2
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x040000DE  // <>c__DisplayClass5_0::w
  IL_0006: ldarg.1
  IL_0007: call 0x06000028  // RuinaModStudio.StageReview.Forge::Enabled
  IL_000C: ret
.end

.method 0x06000138 <>c__DisplayClass66_0::.ctor
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x0A00001A  // System.Object::.ctor
  IL_0006: ret
.end

.method 0x06000139 <>c__DisplayClass66_0::<Motion>g__Show|0
.header 0x3013 6 0x11000044
  IL_0000: ldarg.0
  IL_0001: ldfld 0x040000E2  // <>c__DisplayClass66_0::active
  IL_0006: ldlen
  IL_0007: brtrue.s IL_000A
  IL_0009: ret
  IL_000A: ldarg.0
  IL_000B: ldfld 0x040000E3  // <>c__DisplayClass66_0::length
  IL_0010: ldarg.0
  IL_0011: ldfld 0x040000E4  // <>c__DisplayClass66_0::scrub
  IL_0016: callvirt 0x0A000121  // Avalonia.Controls.Primitives.RangeBase::get_Value
  IL_001B: mul
  IL_001C: ldc.r8 0x1.f400000000000p+9
  IL_0025: div
  IL_0026: stloc.0
  IL_0027: ldc.r8 0x1.c800000000000p+7
  IL_0030: stloc.1
  IL_0031: ldc.i4.0
  IL_0032: stloc.2
  IL_0033: br IL_04DE
  IL_0038: ldarg.0
  IL_0039: ldfld 0x040000E2  // <>c__DisplayClass66_0::active
  IL_003E: ldloc.2
  IL_003F: ldelem.ref
  IL_0040: stloc.3
  IL_0041: ldloc.3
  IL_0042: callvirt 0x06000079  // RuinaModStudio.StageReview.Beat::get_Move
  IL_0047: stloc.s 8
  IL_0049: ldloc.s 8
  IL_004B: ldc.i4.1
  IL_004C: sub
  IL_004D: switch IL_0068,IL_007C,IL_0090,IL_0090,IL_007C
  IL_0066: br.s IL_009F
  IL_0068: ldc.r8 0x1.a400000000000p+6
  IL_0071: ldloc.3
  IL_0072: callvirt 0x0600007B  // RuinaModStudio.StageReview.Beat::get_Distance
  IL_0077: mul
  IL_0078: stloc.s 7
  IL_007A: br.s IL_00AA
  IL_007C: ldc.r8 -0x1.a400000000000p+6
  IL_0085: ldloc.3
  IL_0086: callvirt 0x0600007B  // RuinaModStudio.StageReview.Beat::get_Distance
  IL_008B: mul
  IL_008C: stloc.s 7
  IL_008E: br.s IL_00AA
  IL_0090: ldc.r8 0x1.ae00000000000p+8
  IL_0099: ldloc.1
  IL_009A: sub
  IL_009B: stloc.s 7
  IL_009D: br.s IL_00AA
  IL_009F: ldc.r8 0x0.0p+0
  IL_00A8: stloc.s 7
  IL_00AA: ldloc.s 7
  IL_00AC: stloc.s 4
  IL_00AE: ldloc.0
  IL_00AF: ldloc.3
  IL_00B0: callvirt 0x0600007D  // RuinaModStudio.StageReview.Beat::get_Delay
  IL_00B5: ble.s IL_00C6
  IL_00B7: ldloc.2
  IL_00B8: ldarg.0
  IL_00B9: ldfld 0x040000E2  // <>c__DisplayClass66_0::active
  IL_00BE: ldlen
  IL_00BF: conv.i4
  IL_00C0: ldc.i4.1
  IL_00C1: sub
  IL_00C2: ceq
  IL_00C4: br.s IL_00C7
  IL_00C6: ldc.i4.1
  IL_00C7: stloc.s 5
  IL_00C9: ldloc.0
  IL_00CA: ldloc.3
  IL_00CB: callvirt 0x0600007D  // RuinaModStudio.StageReview.Beat::get_Delay
  IL_00D0: div
  IL_00D1: ldc.r8 0x0.0p+0
  IL_00DA: ldc.r8 0x1.0000000000000p+0
  IL_00E3: call 0x0A00011B  // System.Math::Clamp
  IL_00E8: stloc.s 6
  IL_00EA: ldloc.1
  IL_00EB: ldloc.s 4
  IL_00ED: ldloc.s 5
  IL_00EF: brtrue.s IL_00FC
  IL_00F1: ldc.r8 0x1.0000000000000p+0
  IL_00FA: br.s IL_00FE
  IL_00FC: ldloc.s 6
  IL_00FE: mul
  IL_00FF: add
  IL_0100: ldc.r8 0x1.9000000000000p+6
  IL_0109: ldc.r8 0x1.fe00000000000p+8
  IL_0112: call 0x0A00011B  // System.Math::Clamp
  IL_0117: stloc.1
  IL_0118: ldloc.s 5
  IL_011A: brtrue.s IL_012A
  IL_011C: ldloc.0
  IL_011D: ldloc.3
  IL_011E: callvirt 0x0600007D  // RuinaModStudio.StageReview.Beat::get_Delay
  IL_0123: sub
  IL_0124: stloc.0
  IL_0125: br IL_04DA
  IL_012A: ldarg.0
  IL_012B: ldfld 0x040000E5  // <>c__DisplayClass66_0::canvas
  IL_0130: callvirt 0x0A000031  // Avalonia.Controls.Panel::get_Children
  IL_0135: callvirt 0x0A0000EA  // ::Clear
  IL_013A: ldarg.0
  IL_013B: ldfld 0x040000E5  // <>c__DisplayClass66_0::canvas
  IL_0140: newobj 0x0A0000B9  // Avalonia.Controls.Border::.ctor
  IL_0145: dup
  IL_0146: ldc.r8 0x1.9000000000000p+9
  IL_014F: callvirt 0x0A0000A2  // Avalonia.Layout.Layoutable::set_Width
  IL_0154: dup
  IL_0155: ldc.r8 0x1.0000000000000p+1
  IL_015E: callvirt 0x0A000099  // Avalonia.Layout.Layoutable::set_Height
  IL_0163: dup
  IL_0164: ldstr 0x70003C5E  // "#85745F"
  IL_0169: call 0x0600002A  // RuinaModStudio.StageReview.Forge::B
  IL_016E: callvirt 0x0A0000BA  // Avalonia.Controls.Border::set_Background
  IL_0173: ldc.r8 0x0.0p+0
  IL_017C: ldc.r8 0x1.6500000000000p+8
  IL_0185: call 0x0600004E  // RuinaModStudio.StageReview.Forge::At
  IL_018A: ldarg.0
  IL_018B: ldfld 0x040000E6  // <>c__DisplayClass66_0::<>4__this
  IL_0190: ldarg.0
  IL_0191: ldfld 0x040000E5  // <>c__DisplayClass66_0::canvas
  IL_0196: ldarg.0
  IL_0197: ldfld 0x040000E7  // <>c__DisplayClass66_0::rival
  IL_019C: call 0x06000037  // RuinaModStudio.StageReview.Forge::Pick
  IL_01A1: ldloc.3
  IL_01A2: callvirt 0x06000083  // RuinaModStudio.StageReview.Beat::get_Other
  IL_01A7: ldc.r8 0x1.1c00000000000p+9
  IL_01B0: ldc.i4.0
  IL_01B1: call 0x06000054  // RuinaModStudio.StageReview.Forge::Actor
  IL_01B6: ldarg.0
  IL_01B7: ldfld 0x040000E6  // <>c__DisplayClass66_0::<>4__this
  IL_01BC: ldarg.0
  IL_01BD: ldfld 0x040000E5  // <>c__DisplayClass66_0::canvas
  IL_01C2: ldarg.0
  IL_01C3: ldfld 0x040000E8  // <>c__DisplayClass66_0::actor
  IL_01C8: call 0x06000037  // RuinaModStudio.StageReview.Forge::Pick
  IL_01CD: ldloc.3
  IL_01CE: callvirt 0x06000077  // RuinaModStudio.StageReview.Beat::get_Pose
  IL_01D3: ldloc.1
  IL_01D4: ldc.i4.1
  IL_01D5: call 0x06000054  // RuinaModStudio.StageReview.Forge::Actor
  IL_01DA: ldloc.3
  IL_01DB: callvirt 0x06000081  // RuinaModStudio.StageReview.Beat::get_Hit
  IL_01E0: ldc.i4.1
  IL_01E1: bne.un.s IL_01F0
  IL_01E3: ldloc.s 6
  IL_01E5: ldc.r8 0x1.eb851eb851eb8p-2
  IL_01EE: blt.s IL_020B
  IL_01F0: ldloc.3
  IL_01F1: callvirt 0x06000081  // RuinaModStudio.StageReview.Beat::get_Hit
  IL_01F6: ldc.i4.2
  IL_01F7: bne.un.s IL_0208
  IL_01F9: ldloc.s 6
  IL_01FB: ldc.r8 0x1.0a3d70a3d70a4p-1
  IL_0204: cgt
  IL_0206: br.s IL_020C
  IL_0208: ldc.i4.0
  IL_0209: br.s IL_020C
  IL_020B: ldc.i4.1
  IL_020C: brfalse IL_02DE
  IL_0211: ldloc.3
  IL_0212: callvirt 0x0600008B  // RuinaModStudio.StageReview.Beat::get_Fx
  IL_0217: brfalse IL_02DE
  IL_021C: ldc.i4.0
  IL_021D: stloc.s 9
  IL_021F: br IL_02D3
  IL_0224: ldloc.s 9
  IL_0226: conv.r8
  IL_0227: ldc.r8 0x1.41b089a027525p-1
  IL_0230: mul
  IL_0231: stloc.s 10
  IL_0233: ldloc.s 9
  IL_0235: ldc.i4.2
  IL_0236: rem
  IL_0237: brfalse.s IL_023D
  IL_0239: ldc.i4.s 38
  IL_023B: br.s IL_023F
  IL_023D: ldc.i4.s 66
  IL_023F: conv.r8
  IL_0240: stloc.s 11
  IL_0242: ldarg.0
  IL_0243: ldfld 0x040000E5  // <>c__DisplayClass66_0::canvas
  IL_0248: newobj 0x0A000226  // Avalonia.Controls.Shapes.Line::.ctor
  IL_024D: dup
  IL_024E: ldc.r8 0x0.0p+0
  IL_0257: ldc.r8 0x0.0p+0
  IL_0260: newobj 0x0A000227  // Avalonia.Point::.ctor
  IL_0265: callvirt 0x0A000228  // Avalonia.Controls.Shapes.Line::set_StartPoint
  IL_026A: dup
  IL_026B: ldloc.s 10
  IL_026D: call 0x0A000229  // System.Math::Cos
  IL_0272: ldloc.s 11
  IL_0274: mul
  IL_0275: ldloc.s 10
  IL_0277: call 0x0A00022A  // System.Math::Sin
  IL_027C: ldloc.s 11
  IL_027E: mul
  IL_027F: newobj 0x0A000227  // Avalonia.Point::.ctor
  IL_0284: callvirt 0x0A00022B  // Avalonia.Controls.Shapes.Line::set_EndPoint
  IL_0289: dup
  IL_028A: ldloc.3
  IL_028B: callvirt 0x0600008B  // RuinaModStudio.StageReview.Beat::get_Fx
  IL_0290: ldc.i4.1
  IL_0291: beq.s IL_029A
  IL_0293: ldstr 0x70003C6E  // "#8EE2FF"
  IL_0298: br.s IL_029F
  IL_029A: ldstr 0x70003C7E  // "#FFE1A0"
  IL_029F: call 0x0600002A  // RuinaModStudio.StageReview.Forge::B
  IL_02A4: callvirt 0x0A00022C  // Avalonia.Controls.Shapes.Shape::set_Stroke
  IL_02A9: dup
  IL_02AA: ldloc.s 9
  IL_02AC: ldc.i4.2
  IL_02AD: rem
  IL_02AE: brfalse.s IL_02B3
  IL_02B0: ldc.i4.3
  IL_02B1: br.s IL_02B4
  IL_02B3: ldc.i4.6
  IL_02B4: conv.r8
  IL_02B5: callvirt 0x0A00022D  // Avalonia.Controls.Shapes.Shape::set_StrokeThickness
  IL_02BA: ldloc.3
  IL_02BB: callvirt 0x06000085  // RuinaModStudio.StageReview.Beat::get_X
  IL_02C0: conv.r8
  IL_02C1: ldloc.3
  IL_02C2: callvirt 0x06000087  // RuinaModStudio.StageReview.Beat::get_Y
  IL_02C7: conv.r8
  IL_02C8: call 0x0600004E  // RuinaModStudio.StageReview.Forge::At
  IL_02CD: ldloc.s 9
  IL_02CF: ldc.i4.1
  IL_02D0: add
  IL_02D1: stloc.s 9
  IL_02D3: ldloc.s 9
  IL_02D5: ldc.i4.s 10
  IL_02D7: blt IL_0224
  IL_02DC: br.s IL_0345
  IL_02DE: ldloc.3
  IL_02DF: callvirt 0x06000081  // RuinaModStudio.StageReview.Beat::get_Hit
  IL_02E4: brfalse.s IL_0345
  IL_02E6: ldarg.0
  IL_02E7: ldfld 0x040000E5  // <>c__DisplayClass66_0::canvas
  IL_02EC: newobj 0x0A000182  // Avalonia.Controls.Shapes.Ellipse::.ctor
  IL_02F1: dup
  IL_02F2: ldc.r8 0x1.c000000000000p+3
  IL_02FB: callvirt 0x0A0000A2  // Avalonia.Layout.Layoutable::set_Width
  IL_0300: dup
  IL_0301: ldc.r8 0x1.c000000000000p+3
  IL_030A: callvirt 0x0A000099  // Avalonia.Layout.Layoutable::set_Height
  IL_030F: dup
  IL_0310: ldstr 0x70003C8E  // "#FFD389"
  IL_0315: call 0x0600002A  // RuinaModStudio.StageReview.Forge::B
  IL_031A: callvirt 0x0A00022C  // Avalonia.Controls.Shapes.Shape::set_Stroke
  IL_031F: dup
  IL_0320: ldc.r8 0x1.0000000000000p+1
  IL_0329: callvirt 0x0A00022D  // Avalonia.Controls.Shapes.Shape::set_StrokeThickness
  IL_032E: ldloc.3
  IL_032F: callvirt 0x06000085  // RuinaModStudio.StageReview.Beat::get_X
  IL_0334: ldc.i4.7
  IL_0335: sub
  IL_0336: conv.r8
  IL_0337: ldloc.3
  IL_0338: callvirt 0x06000087  // RuinaModStudio.StageReview.Beat::get_Y
  IL_033D: ldc.i4.7
  IL_033E: sub
  IL_033F: conv.r8
  IL_0340: call 0x0600004E  // RuinaModStudio.StageReview.Forge::At
  IL_0345: ldarg.0
  IL_0346: ldfld 0x040000E6  // <>c__DisplayClass66_0::<>4__this
  IL_034B: ldfld 0x04000027  // RuinaModStudio.StageReview.Forge::playing
  IL_0350: brfalse.s IL_037E
  IL_0352: ldloc.2
  IL_0353: ldarg.0
  IL_0354: ldfld 0x040000E9  // <>c__DisplayClass66_0::last
  IL_0359: beq.s IL_037E
  IL_035B: ldloc.3
  IL_035C: callvirt 0x06000089  // RuinaModStudio.StageReview.Beat::get_Sound
  IL_0361: ldstr 0x7000015F  // ""
  IL_0366: call 0x0A00004C  // System.String::op_Inequality
  IL_036B: brfalse.s IL_037E
  IL_036D: ldarg.0
  IL_036E: ldfld 0x040000E6  // <>c__DisplayClass66_0::<>4__this
  IL_0373: ldloc.3
  IL_0374: callvirt 0x06000089  // RuinaModStudio.StageReview.Beat::get_Sound
  IL_0379: call 0x06000048  // RuinaModStudio.StageReview.Forge::Listen
  IL_037E: ldarg.0
  IL_037F: ldloc.2
  IL_0380: stfld 0x040000E9  // <>c__DisplayClass66_0::last
  IL_0385: ldarg.0
  IL_0386: ldfld 0x040000EA  // <>c__DisplayClass66_0::info
  IL_038B: ldloca.s 12
  IL_038D: ldc.i4.s 44
  IL_038F: ldc.i4.s 10
  IL_0391: call 0x0A00007C  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::.ctor
  IL_0396: ldloca.s 12
  IL_0398: ldstr 0x7000207A  // "第 "
  IL_039D: call 0x0A00007D  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_03A2: ldloca.s 12
  IL_03A4: ldloc.3
  IL_03A5: callvirt 0x06000075  // RuinaModStudio.StageReview.Beat::get_Dice
  IL_03AA: call 0x2B000017  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_03AF: ldloca.s 12
  IL_03B1: ldstr 0x70003C9E  // " 骰   ·   "
  IL_03B6: call 0x0A00007D  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_03BB: ldloca.s 12
  IL_03BD: ldloc.2
  IL_03BE: ldc.i4.1
  IL_03BF: add
  IL_03C0: call 0x2B000017  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_03C5: ldloca.s 12
  IL_03C7: ldstr 0x7000056D  // "/"
  IL_03CC: call 0x0A00007D  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_03D1: ldloca.s 12
  IL_03D3: ldarg.0
  IL_03D4: ldfld 0x040000E2  // <>c__DisplayClass66_0::active
  IL_03D9: ldlen
  IL_03DA: conv.i4
  IL_03DB: call 0x2B000017  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_03E0: ldloca.s 12
  IL_03E2: ldstr 0x7000076F  // "   "
  IL_03E7: call 0x0A00007D  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_03EC: ldloca.s 12
  IL_03EE: ldsfld 0x04000049  // RuinaModStudio.StageReview.ActionPlan::Poses
  IL_03F3: ldloc.3
  IL_03F4: callvirt 0x06000077  // RuinaModStudio.StageReview.Beat::get_Pose
  IL_03F9: ldelem.ref
  IL_03FA: call 0x0A00007E  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_03FF: ldloca.s 12
  IL_0401: ldstr 0x70003CB2  // "   →   "
  IL_0406: call 0x0A00007D  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_040B: ldloca.s 12
  IL_040D: ldsfld 0x04000049  // RuinaModStudio.StageReview.ActionPlan::Poses
  IL_0412: ldloc.3
  IL_0413: callvirt 0x06000083  // RuinaModStudio.StageReview.Beat::get_Other
  IL_0418: ldelem.ref
  IL_0419: call 0x0A00007E  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_041E: ldloca.s 12
  IL_0420: ldstr 0x70001C60  // "\n"
  IL_0425: call 0x0A00007D  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_042A: ldloca.s 12
  IL_042C: ldarg.0
  IL_042D: ldfld 0x040000E3  // <>c__DisplayClass66_0::length
  IL_0432: ldarg.0
  IL_0433: ldfld 0x040000E4  // <>c__DisplayClass66_0::scrub
  IL_0438: callvirt 0x0A000121  // Avalonia.Controls.Primitives.RangeBase::get_Value
  IL_043D: mul
  IL_043E: ldc.r8 0x1.f400000000000p+9
  IL_0447: div
  IL_0448: call 0x06000034  // RuinaModStudio.StageReview.Forge::N
  IL_044D: call 0x0A00007E  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_0452: ldloca.s 12
  IL_0454: ldstr 0x700006C3  // " / "
  IL_0459: call 0x0A00007D  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_045E: ldloca.s 12
  IL_0460: ldarg.0
  IL_0461: ldfld 0x040000E3  // <>c__DisplayClass66_0::length
  IL_0466: call 0x06000034  // RuinaModStudio.StageReview.Forge::N
  IL_046B: call 0x0A00007E  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_0470: ldloca.s 12
  IL_0472: ldstr 0x70003CC2  // " 秒    "
  IL_0477: call 0x0A00007D  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_047C: ldloca.s 12
  IL_047E: ldsfld 0x0400004B  // RuinaModStudio.StageReview.ActionPlan::Times
  IL_0483: ldloc.3
  IL_0484: callvirt 0x06000081  // RuinaModStudio.StageReview.Beat::get_Hit
  IL_0489: ldelem.ref
  IL_048A: call 0x0A00007E  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_048F: ldloca.s 12
  IL_0491: ldstr 0x70003CD0  // "    命中点 ("
  IL_0496: call 0x0A00007D  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_049B: ldloca.s 12
  IL_049D: ldloc.3
  IL_049E: callvirt 0x06000085  // RuinaModStudio.StageReview.Beat::get_X
  IL_04A3: call 0x2B000017  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_04A8: ldloca.s 12
  IL_04AA: ldstr 0x70003CE4  // ", "
  IL_04AF: call 0x0A00007D  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_04B4: ldloca.s 12
  IL_04B6: ldloc.3
  IL_04B7: callvirt 0x06000087  // RuinaModStudio.StageReview.Beat::get_Y
  IL_04BC: call 0x2B000017  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_04C1: ldloca.s 12
  IL_04C3: ldstr 0x70003CEA  // ")"
  IL_04C8: call 0x0A00007D  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_04CD: ldloca.s 12
  IL_04CF: call 0x0A000080  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::ToStringAndClear
  IL_04D4: callvirt 0x0A00008D  // Avalonia.Controls.TextBlock::set_Text
  IL_04D9: ret
  IL_04DA: ldloc.2
  IL_04DB: ldc.i4.1
  IL_04DC: add
  IL_04DD: stloc.2
  IL_04DE: ldloc.2
  IL_04DF: ldarg.0
  IL_04E0: ldfld 0x040000E2  // <>c__DisplayClass66_0::active
  IL_04E5: ldlen
  IL_04E6: conv.i4
  IL_04E7: blt IL_0038
  IL_04EC: ret
.end

.method 0x0600013A <>c__DisplayClass66_0::<Motion>g__Add|1
.header 0x3013 11 0x11000045
  IL_0000: newobj 0x06000149  // <>c__DisplayClass66_1::.ctor
  IL_0005: stloc.0
  IL_0006: ldloc.0
  IL_0007: ldarg.0
  IL_0008: stfld 0x04000103  // <>c__DisplayClass66_1::CS$<>8__locals1
  IL_000D: ldarg.0
  IL_000E: ldfld 0x040000EB  // <>c__DisplayClass66_0::rows
  IL_0013: callvirt 0x0A00022E  // ::get_Count
  IL_0018: ldc.i4.s 48
  IL_001A: blt.s IL_0027
  IL_001C: ldstr 0x70003CEE  // "最多 48 段动作。"
  IL_0021: newobj 0x0A000137  // System.Exception::.ctor
  IL_0026: throw
  IL_0027: ldloc.0
  IL_0028: ldarg.1
  IL_0029: callvirt 0x06000075  // RuinaModStudio.StageReview.Beat::get_Dice
  IL_002E: stloc.1
  IL_002F: ldloca.s 1
  IL_0031: call 0x0A00018F  // System.Int32::ToString
  IL_0036: ldc.i4.s 56
  IL_0038: ldc.i4.0
  IL_0039: call 0x0600002F  // RuinaModStudio.StageReview.Forge::Txt
  IL_003E: stfld 0x040000F5  // <>c__DisplayClass66_1::d
  IL_0043: ldloc.0
  IL_0044: ldsfld 0x04000049  // RuinaModStudio.StageReview.ActionPlan::Poses
  IL_0049: ldarg.1
  IL_004A: callvirt 0x06000077  // RuinaModStudio.StageReview.Beat::get_Pose
  IL_004F: ldc.i4.s 126
  IL_0051: call 0x06000030  // RuinaModStudio.StageReview.Forge::Combo
  IL_0056: stfld 0x040000F6  // <>c__DisplayClass66_1::a
  IL_005B: ldloc.0
  IL_005C: ldsfld 0x04000049  // RuinaModStudio.StageReview.ActionPlan::Poses
  IL_0061: ldarg.1
  IL_0062: callvirt 0x06000083  // RuinaModStudio.StageReview.Beat::get_Other
  IL_0067: ldc.i4.s 126
  IL_0069: call 0x06000030  // RuinaModStudio.StageReview.Forge::Combo
  IL_006E: stfld 0x040000FC  // <>c__DisplayClass66_1::o
  IL_0073: ldloc.0
  IL_0074: ldc.i4.6
  IL_0075: newarr 0x0100006A  // System.String
  IL_007A: dup
  IL_007B: ldc.i4.0
  IL_007C: ldstr 0x70003D04  // "原地"
  IL_0081: stelem.ref
  IL_0082: dup
  IL_0083: ldc.i4.1
  IL_0084: ldstr 0x70003D0A  // "向前"
  IL_0089: stelem.ref
  IL_008A: dup
  IL_008B: ldc.i4.2
  IL_008C: ldstr 0x70003D10  // "后退"
  IL_0091: stelem.ref
  IL_0092: dup
  IL_0093: ldc.i4.3
  IL_0094: ldstr 0x70003D16  // "移向对手"
  IL_0099: stelem.ref
  IL_009A: dup
  IL_009B: ldc.i4.4
  IL_009C: ldstr 0x70003D20  // "接近对手"
  IL_00A1: stelem.ref
  IL_00A2: dup
  IL_00A3: ldc.i4.5
  IL_00A4: ldstr 0x70003D2A  // "击退自身"
  IL_00A9: stelem.ref
  IL_00AA: ldarg.1
  IL_00AB: callvirt 0x06000079  // RuinaModStudio.StageReview.Beat::get_Move
  IL_00B0: ldc.i4.s 120
  IL_00B2: call 0x06000030  // RuinaModStudio.StageReview.Forge::Combo
  IL_00B7: stfld 0x040000F7  // <>c__DisplayClass66_1::move
  IL_00BC: ldloc.0
  IL_00BD: ldarg.1
  IL_00BE: callvirt 0x0600007B  // RuinaModStudio.StageReview.Beat::get_Distance
  IL_00C3: call 0x06000034  // RuinaModStudio.StageReview.Forge::N
  IL_00C8: ldc.i4.s 66
  IL_00CA: ldc.i4.0
  IL_00CB: call 0x0600002F  // RuinaModStudio.StageReview.Forge::Txt
  IL_00D0: stfld 0x040000F8  // <>c__DisplayClass66_1::dist
  IL_00D5: ldloc.0
  IL_00D6: ldarg.1
  IL_00D7: callvirt 0x0600007D  // RuinaModStudio.StageReview.Beat::get_Delay
  IL_00DC: call 0x06000034  // RuinaModStudio.StageReview.Forge::N
  IL_00E1: ldc.i4.s 64
  IL_00E3: ldc.i4.0
  IL_00E4: call 0x0600002F  // RuinaModStudio.StageReview.Forge::Txt
  IL_00E9: stfld 0x040000F9  // <>c__DisplayClass66_1::time
  IL_00EE: ldloc.0
  IL_00EF: ldarg.1
  IL_00F0: callvirt 0x0600007F  // RuinaModStudio.StageReview.Beat::get_Speed
  IL_00F5: call 0x06000034  // RuinaModStudio.StageReview.Forge::N
  IL_00FA: ldc.i4.s 66
  IL_00FC: ldc.i4.0
  IL_00FD: call 0x0600002F  // RuinaModStudio.StageReview.Forge::Txt
  IL_0102: stfld 0x040000FA  // <>c__DisplayClass66_1::speed
  IL_0107: ldloc.0
  IL_0108: ldc.i4.3
  IL_0109: newarr 0x0100006A  // System.String
  IL_010E: dup
  IL_010F: ldc.i4.0
  IL_0110: ldstr 0x70003D34  // "无"
  IL_0115: stelem.ref
  IL_0116: dup
  IL_0117: ldc.i4.1
  IL_0118: ldstr 0x70003D38  // "开始"
  IL_011D: stelem.ref
  IL_011E: dup
  IL_011F: ldc.i4.2
  IL_0120: ldstr 0x70003D3E  // "结束"
  IL_0125: stelem.ref
  IL_0126: ldarg.1
  IL_0127: callvirt 0x06000081  // RuinaModStudio.StageReview.Beat::get_Hit
  IL_012C: ldc.i4.s 84
  IL_012E: call 0x06000030  // RuinaModStudio.StageReview.Forge::Combo
  IL_0133: stfld 0x040000FB  // <>c__DisplayClass66_1::hit
  IL_0138: ldloc.0
  IL_0139: ldarg.1
  IL_013A: callvirt 0x06000085  // RuinaModStudio.StageReview.Beat::get_X
  IL_013F: stloc.1
  IL_0140: ldloca.s 1
  IL_0142: call 0x0A00018F  // System.Int32::ToString
  IL_0147: ldc.i4.s 62
  IL_0149: ldc.i4.0
  IL_014A: call 0x0600002F  // RuinaModStudio.StageReview.Forge::Txt
  IL_014F: stfld 0x040000FD  // <>c__DisplayClass66_1::x
  IL_0154: ldloc.0
  IL_0155: ldarg.1
  IL_0156: callvirt 0x06000087  // RuinaModStudio.StageReview.Beat::get_Y
  IL_015B: stloc.1
  IL_015C: ldloca.s 1
  IL_015E: call 0x0A00018F  // System.Int32::ToString
  IL_0163: ldc.i4.s 62
  IL_0165: ldc.i4.0
  IL_0166: call 0x0600002F  // RuinaModStudio.StageReview.Forge::Txt
  IL_016B: stfld 0x040000FE  // <>c__DisplayClass66_1::y
  IL_0170: ldloc.0
  IL_0171: ldarg.1
  IL_0172: callvirt 0x06000089  // RuinaModStudio.StageReview.Beat::get_Sound
  IL_0177: ldc.i4 177
  IL_017C: ldc.i4.0
  IL_017D: call 0x0600002F  // RuinaModStudio.StageReview.Forge::Txt
  IL_0182: stfld 0x040000FF  // <>c__DisplayClass66_1::sound
  IL_0187: ldloc.0
  IL_0188: ldc.i4.3
  IL_0189: newarr 0x0100006A  // System.String
  IL_018E: dup
  IL_018F: ldc.i4.0
  IL_0190: ldstr 0x70003D44  // "无光效"
  IL_0195: stelem.ref
  IL_0196: dup
  IL_0197: ldc.i4.1
  IL_0198: ldstr 0x70003D4C  // "火花"
  IL_019D: stelem.ref
  IL_019E: dup
  IL_019F: ldc.i4.2
  IL_01A0: ldstr 0x70003D52  // "冷光"
  IL_01A5: stelem.ref
  IL_01A6: ldarg.1
  IL_01A7: callvirt 0x0600008B  // RuinaModStudio.StageReview.Beat::get_Fx
  IL_01AC: ldc.i4.s 98
  IL_01AE: call 0x06000030  // RuinaModStudio.StageReview.Forge::Combo
  IL_01B3: stfld 0x04000100  // <>c__DisplayClass66_1::fx
  IL_01B8: ldloc.0
  IL_01B9: ldloc.0
  IL_01BA: ldftn 0x0600014A  // <>c__DisplayClass66_1::<Motion>b__15
  IL_01C0: newobj 0x0A00022F  // ::.ctor
  IL_01C5: stfld 0x04000101  // <>c__DisplayClass66_1::read
  IL_01CA: ldarg.0
  IL_01CB: ldfld 0x040000EB  // <>c__DisplayClass66_0::rows
  IL_01D0: ldloc.0
  IL_01D1: ldfld 0x04000101  // <>c__DisplayClass66_1::read
  IL_01D6: callvirt 0x0A000230  // ::Add
  IL_01DB: ldloc.0
  IL_01DC: ldc.i4.4
  IL_01DD: newarr 0x01000038  // Avalonia.Controls.Control
  IL_01E2: dup
  IL_01E3: ldc.i4.0
  IL_01E4: ldc.i4.3
  IL_01E5: newarr 0x01000038  // Avalonia.Controls.Control
  IL_01EA: dup
  IL_01EB: ldc.i4.0
  IL_01EC: ldstr 0x70003D58  // "骰序"
  IL_01F1: ldloc.0
  IL_01F2: ldfld 0x040000F5  // <>c__DisplayClass66_1::d
  IL_01F7: call 0x06000035  // RuinaModStudio.StageReview.Forge::Box
  IL_01FC: stelem.ref
  IL_01FD: dup
  IL_01FE: ldc.i4.1
  IL_01FF: ldstr 0x70003D5E  // "我方动作"
  IL_0204: ldloc.0
  IL_0205: ldfld 0x040000F6  // <>c__DisplayClass66_1::a
  IL_020A: call 0x06000035  // RuinaModStudio.StageReview.Forge::Box
  IL_020F: stelem.ref
  IL_0210: dup
  IL_0211: ldc.i4.2
  IL_0212: ldstr 0x70003D68  // "对方动作"
  IL_0217: ldloc.0
  IL_0218: ldfld 0x040000FC  // <>c__DisplayClass66_1::o
  IL_021D: call 0x06000035  // RuinaModStudio.StageReview.Forge::Box
  IL_0222: stelem.ref
  IL_0223: call 0x0600002D  // RuinaModStudio.StageReview.Forge::Row
  IL_0228: stelem.ref
  IL_0229: dup
  IL_022A: ldc.i4.1
  IL_022B: ldc.i4.4
  IL_022C: newarr 0x01000038  // Avalonia.Controls.Control
  IL_0231: dup
  IL_0232: ldc.i4.0
  IL_0233: ldstr 0x70003D72  // "我方移动"
  IL_0238: ldloc.0
  IL_0239: ldfld 0x040000F7  // <>c__DisplayClass66_1::move
  IL_023E: call 0x06000035  // RuinaModStudio.StageReview.Forge::Box
  IL_0243: stelem.ref
  IL_0244: dup
  IL_0245: ldc.i4.1
  IL_0246: ldstr 0x70003D7C  // "距离比"
  IL_024B: ldloc.0
  IL_024C: ldfld 0x040000F8  // <>c__DisplayClass66_1::dist
  IL_0251: call 0x06000035  // RuinaModStudio.StageReview.Forge::Box
  IL_0256: stelem.ref
  IL_0257: dup
  IL_0258: ldc.i4.2
  IL_0259: ldstr 0x70003D84  // "秒"
  IL_025E: ldloc.0
  IL_025F: ldfld 0x040000F9  // <>c__DisplayClass66_1::time
  IL_0264: call 0x06000035  // RuinaModStudio.StageReview.Forge::Box
  IL_0269: stelem.ref
  IL_026A: dup
  IL_026B: ldc.i4.3
  IL_026C: ldstr 0x70003D88  // "速度"
  IL_0271: ldloc.0
  IL_0272: ldfld 0x040000FA  // <>c__DisplayClass66_1::speed
  IL_0277: call 0x06000035  // RuinaModStudio.StageReview.Forge::Box
  IL_027C: stelem.ref
  IL_027D: call 0x0600002D  // RuinaModStudio.StageReview.Forge::Row
  IL_0282: stelem.ref
  IL_0283: dup
  IL_0284: ldc.i4.2
  IL_0285: ldc.i4.4
  IL_0286: newarr 0x01000038  // Avalonia.Controls.Control
  IL_028B: dup
  IL_028C: ldc.i4.0
  IL_028D: ldstr 0x700014A3  // "命中"
  IL_0292: ldloc.0
  IL_0293: ldfld 0x040000FB  // <>c__DisplayClass66_1::hit
  IL_0298: call 0x06000035  // RuinaModStudio.StageReview.Forge::Box
  IL_029D: stelem.ref
  IL_029E: dup
  IL_029F: ldc.i4.1
  IL_02A0: ldstr 0x70003D8E  // "预览 X"
  IL_02A5: ldloc.0
  IL_02A6: ldfld 0x040000FD  // <>c__DisplayClass66_1::x
  IL_02AB: call 0x06000035  // RuinaModStudio.StageReview.Forge::Box
  IL_02B0: stelem.ref
  IL_02B1: dup
  IL_02B2: ldc.i4.2
  IL_02B3: ldstr 0x70003D98  // "预览 Y"
  IL_02B8: ldloc.0
  IL_02B9: ldfld 0x040000FE  // <>c__DisplayClass66_1::y
  IL_02BE: call 0x06000035  // RuinaModStudio.StageReview.Forge::Box
  IL_02C3: stelem.ref
  IL_02C4: dup
  IL_02C5: ldc.i4.3
  IL_02C6: ldstr 0x70003DA2  // "预览特效"
  IL_02CB: ldloc.0
  IL_02CC: ldfld 0x04000100  // <>c__DisplayClass66_1::fx
  IL_02D1: call 0x06000035  // RuinaModStudio.StageReview.Forge::Box
  IL_02D6: stelem.ref
  IL_02D7: call 0x0600002D  // RuinaModStudio.StageReview.Forge::Row
  IL_02DC: stelem.ref
  IL_02DD: dup
  IL_02DE: ldc.i4.3
  IL_02DF: ldc.i4.3
  IL_02E0: newarr 0x01000038  // Avalonia.Controls.Control
  IL_02E5: dup
  IL_02E6: ldc.i4.0
  IL_02E7: ldstr 0x70003DAC  // "预览 WAV"
  IL_02EC: ldloc.0
  IL_02ED: ldfld 0x040000FF  // <>c__DisplayClass66_1::sound
  IL_02F2: call 0x06000035  // RuinaModStudio.StageReview.Forge::Box
  IL_02F7: stelem.ref
  IL_02F8: dup
  IL_02F9: ldc.i4.1
  IL_02FA: ldarg.0
  IL_02FB: ldfld 0x040000E6  // <>c__DisplayClass66_0::<>4__this
  IL_0300: ldloc.0
  IL_0301: ldfld 0x040000FF  // <>c__DisplayClass66_1::sound
  IL_0306: ldstr 0x700012AE  // "wav"
  IL_030B: call 0x06000049  // RuinaModStudio.StageReview.Forge::Browse
  IL_0310: stelem.ref
  IL_0311: dup
  IL_0312: ldc.i4.2
  IL_0313: ldarg.0
  IL_0314: ldfld 0x040000E6  // <>c__DisplayClass66_0::<>4__this
  IL_0319: ldstr 0x700012D2  // "试听"
  IL_031E: ldloc.0
  IL_031F: ldftn 0x0600014B  // <>c__DisplayClass66_1::<Motion>b__16
  IL_0325: newobj 0x0A000151  // System.Action::.ctor
  IL_032A: ldnull
  IL_032B: call 0x06000039  // RuinaModStudio.StageReview.Forge::Btn
  IL_0330: stelem.ref
  IL_0331: call 0x0600002D  // RuinaModStudio.StageReview.Forge::Row
  IL_0336: stelem.ref
  IL_0337: call 0x0600002E  // RuinaModStudio.StageReview.Forge::Card
  IL_033C: stfld 0x04000102  // <>c__DisplayClass66_1::panel
  IL_0341: ldloc.0
  IL_0342: ldfld 0x04000102  // <>c__DisplayClass66_1::panel
  IL_0347: callvirt 0x0A000231  // Avalonia.Controls.Decorator::get_Child
  IL_034C: castclass 0x01000049  // Avalonia.Controls.StackPanel
  IL_0351: ldc.i4.1
  IL_0352: newarr 0x01000038  // Avalonia.Controls.Control
  IL_0357: dup
  IL_0358: ldc.i4.0
  IL_0359: ldc.i4.4
  IL_035A: newarr 0x01000038  // Avalonia.Controls.Control
  IL_035F: dup
  IL_0360: ldc.i4.0
  IL_0361: ldarg.0
  IL_0362: ldfld 0x040000E6  // <>c__DisplayClass66_0::<>4__this
  IL_0367: ldstr 0x70003DBA  // "上移"
  IL_036C: ldloc.0
  IL_036D: ldftn 0x0600014D  // <>c__DisplayClass66_1::<Motion>b__18
  IL_0373: newobj 0x0A000151  // System.Action::.ctor
  IL_0378: ldnull
  IL_0379: call 0x06000039  // RuinaModStudio.StageReview.Forge::Btn
  IL_037E: stelem.ref
  IL_037F: dup
  IL_0380: ldc.i4.1
  IL_0381: ldarg.0
  IL_0382: ldfld 0x040000E6  // <>c__DisplayClass66_0::<>4__this
  IL_0387: ldstr 0x70003DC0  // "下移"
  IL_038C: ldloc.0
  IL_038D: ldftn 0x0600014E  // <>c__DisplayClass66_1::<Motion>b__19
  IL_0393: newobj 0x0A000151  // System.Action::.ctor
  IL_0398: ldnull
  IL_0399: call 0x06000039  // RuinaModStudio.StageReview.Forge::Btn
  IL_039E: stelem.ref
  IL_039F: dup
  IL_03A0: ldc.i4.2
  IL_03A1: ldarg.0
  IL_03A2: ldfld 0x040000E6  // <>c__DisplayClass66_0::<>4__this
  IL_03A7: ldstr 0x70003DC6  // "复制"
  IL_03AC: ldloc.0
  IL_03AD: ldftn 0x0600014F  // <>c__DisplayClass66_1::<Motion>b__20
  IL_03B3: newobj 0x0A000151  // System.Action::.ctor
  IL_03B8: ldnull
  IL_03B9: call 0x06000039  // RuinaModStudio.StageReview.Forge::Btn
  IL_03BE: stelem.ref
  IL_03BF: dup
  IL_03C0: ldc.i4.3
  IL_03C1: ldarg.0
  IL_03C2: ldfld 0x040000E6  // <>c__DisplayClass66_0::<>4__this
  IL_03C7: ldstr 0x70003DCC  // "删除"
  IL_03CC: ldloc.0
  IL_03CD: ldftn 0x06000150  // <>c__DisplayClass66_1::<Motion>b__21
  IL_03D3: newobj 0x0A000151  // System.Action::.ctor
  IL_03D8: ldnull
  IL_03D9: call 0x06000039  // RuinaModStudio.StageReview.Forge::Btn
  IL_03DE: stelem.ref
  IL_03DF: call 0x0600002D  // RuinaModStudio.StageReview.Forge::Row
  IL_03E4: stelem.ref
  IL_03E5: call 0x06000036  // RuinaModStudio.StageReview.Forge::Put
  IL_03EA: ldarg.0
  IL_03EB: ldfld 0x040000EC  // <>c__DisplayClass66_0::stack
  IL_03F0: ldc.i4.1
  IL_03F1: newarr 0x01000038  // Avalonia.Controls.Control
  IL_03F6: dup
  IL_03F7: ldc.i4.0
  IL_03F8: ldloc.0
  IL_03F9: ldfld 0x04000102  // <>c__DisplayClass66_1::panel
  IL_03FE: stelem.ref
  IL_03FF: call 0x06000036  // RuinaModStudio.StageReview.Forge::Put
  IL_0404: ret
.end

.method 0x0600013B <>c__DisplayClass66_0::<Motion>g__Read|2
.header 0x3013 4 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x040000EB  // <>c__DisplayClass66_0::rows
  IL_0006: callvirt 0x0A00022E  // ::get_Count
  IL_000B: brtrue.s IL_0018
  IL_000D: ldstr 0x70003DD2  // "请增加一段动作。"
  IL_0012: newobj 0x0A000137  // System.Exception::.ctor
  IL_0017: throw
  IL_0018: ldarg.0
  IL_0019: ldfld 0x040000ED  // <>c__DisplayClass66_0::p
  IL_001E: ldarg.0
  IL_001F: ldfld 0x040000EB  // <>c__DisplayClass66_0::rows
  IL_0024: ldsfld 0x040000AF  // <>c::<>9__66_22
  IL_0029: dup
  IL_002A: brtrue.s IL_0043
  IL_002C: pop
  IL_002D: ldsfld 0x040000A9  // <>c::<>9
  IL_0032: ldftn 0x0600010D  // <>c::<Motion>b__66_22
  IL_0038: newobj 0x0A000232  // ::.ctor
  IL_003D: dup
  IL_003E: stsfld 0x040000AF  // <>c::<>9__66_22
  IL_0043: call 0x2B000069  // System.Linq.Enumerable::Select
  IL_0048: ldsfld 0x040000B0  // <>c::<>9__66_23
  IL_004D: dup
  IL_004E: brtrue.s IL_0067
  IL_0050: pop
  IL_0051: ldsfld 0x040000A9  // <>c::<>9
  IL_0056: ldftn 0x0600010E  // <>c::<Motion>b__66_23
  IL_005C: newobj 0x0A0001F7  // ::.ctor
  IL_0061: dup
  IL_0062: stsfld 0x040000B0  // <>c::<>9__66_23
  IL_0067: call 0x2B00006A  // System.Linq.Enumerable::OrderBy
  IL_006C: call 0x2B00006B  // System.Linq.Enumerable::ToArray
  IL_0071: stfld 0x04000048  // RuinaModStudio.StageReview.ActionPlan::Items
  IL_0076: ldarg.0
  IL_0077: ldfld 0x040000ED  // <>c__DisplayClass66_0::p
  IL_007C: ldarg.0
  IL_007D: ldfld 0x040000EE  // <>c__DisplayClass66_0::name
  IL_0082: call 0x06000031  // RuinaModStudio.StageReview.Forge::Value
  IL_0087: call 0x06000050  // RuinaModStudio.StageReview.Forge::Ident
  IL_008C: stfld 0x04000045  // RuinaModStudio.StageReview.ActionPlan::Name
  IL_0091: ldarg.0
  IL_0092: ldfld 0x040000ED  // <>c__DisplayClass66_0::p
  IL_0097: ldarg.0
  IL_0098: ldfld 0x040000E8  // <>c__DisplayClass66_0::actor
  IL_009D: call 0x06000037  // RuinaModStudio.StageReview.Forge::Pick
  IL_00A2: stfld 0x04000046  // RuinaModStudio.StageReview.ActionPlan::Left
  IL_00A7: ldarg.0
  IL_00A8: ldfld 0x040000ED  // <>c__DisplayClass66_0::p
  IL_00AD: ldarg.0
  IL_00AE: ldfld 0x040000E7  // <>c__DisplayClass66_0::rival
  IL_00B3: call 0x06000037  // RuinaModStudio.StageReview.Forge::Pick
  IL_00B8: stfld 0x04000047  // RuinaModStudio.StageReview.ActionPlan::Right
  IL_00BD: ret
.end

.method 0x0600013C <>c__DisplayClass66_0::<Motion>g__Refresh|3
.header 0x3013 4 0x11000046
  IL_0000: newobj 0x06000151  // <>c__DisplayClass66_2::.ctor
  IL_0005: stloc.0
  IL_0006: ldloc.0
  IL_0007: ldarg.0
  IL_0008: stfld 0x04000105  // <>c__DisplayClass66_2::CS$<>8__locals2
  IL_000D: ldarg.0
  IL_000E: ldfld 0x040000E6  // <>c__DisplayClass66_0::<>4__this
  IL_0013: call 0x0600003C  // RuinaModStudio.StageReview.Forge::Stop
  IL_0018: ldarg.0
  IL_0019: call 0x0600013B  // <>c__DisplayClass66_0::<Motion>g__Read|2
  IL_001E: ldarg.0
  IL_001F: ldc.i4.1
  IL_0020: stfld 0x040000EF  // <>c__DisplayClass66_0::binding
  IL_0025: ldloc.0
  IL_0026: ldarg.0
  IL_0027: ldfld 0x040000ED  // <>c__DisplayClass66_0::p
  IL_002C: ldfld 0x04000048  // RuinaModStudio.StageReview.ActionPlan::Items
  IL_0031: ldsfld 0x040000B1  // <>c::<>9__66_24
  IL_0036: dup
  IL_0037: brtrue.s IL_0050
  IL_0039: pop
  IL_003A: ldsfld 0x040000A9  // <>c::<>9
  IL_003F: ldftn 0x0600010F  // <>c::<Motion>b__66_24
  IL_0045: newobj 0x0A0001F7  // ::.ctor
  IL_004A: dup
  IL_004B: stsfld 0x040000B1  // <>c::<>9__66_24
  IL_0050: call 0x2B00006C  // System.Linq.Enumerable::Select
  IL_0055: call 0x2B00006D  // System.Linq.Enumerable::Distinct
  IL_005A: call 0x2B00006E  // System.Linq.Enumerable::ToArray
  IL_005F: stfld 0x04000104  // <>c__DisplayClass66_2::ns
  IL_0064: ldarg.0
  IL_0065: ldfld 0x040000F0  // <>c__DisplayClass66_0::dice
  IL_006A: call 0x06000037  // RuinaModStudio.StageReview.Forge::Pick
  IL_006F: stloc.1
  IL_0070: ldc.i4.1
  IL_0071: newarr 0x0100006A  // System.String
  IL_0076: dup
  IL_0077: ldc.i4.0
  IL_0078: ldstr 0x700010B9  // "全部骰子"
  IL_007D: stelem.ref
  IL_007E: ldloc.0
  IL_007F: ldfld 0x04000104  // <>c__DisplayClass66_2::ns
  IL_0084: ldsfld 0x040000B2  // <>c::<>9__66_25
  IL_0089: dup
  IL_008A: brtrue.s IL_00A3
  IL_008C: pop
  IL_008D: ldsfld 0x040000A9  // <>c::<>9
  IL_0092: ldftn 0x06000110  // <>c::<Motion>b__66_25
  IL_0098: newobj 0x0A000200  // ::.ctor
  IL_009D: dup
  IL_009E: stsfld 0x040000B2  // <>c::<>9__66_25
  IL_00A3: call 0x2B000053  // System.Linq.Enumerable::Select
  IL_00A8: call 0x2B000048  // System.Linq.Enumerable::Concat
  IL_00AD: call 0x2B00001C  // System.Linq.Enumerable::ToArray
  IL_00B2: stloc.2
  IL_00B3: ldarg.0
  IL_00B4: ldfld 0x040000F0  // <>c__DisplayClass66_0::dice
  IL_00B9: ldloc.2
  IL_00BA: callvirt 0x0A0000A0  // Avalonia.Controls.ItemsControl::set_ItemsSource
  IL_00BF: ldarg.0
  IL_00C0: ldfld 0x040000F0  // <>c__DisplayClass66_0::dice
  IL_00C5: ldc.i4.0
  IL_00C6: ldloc.2
  IL_00C7: ldloc.1
  IL_00C8: call 0x2B000031  // System.Array::IndexOf
  IL_00CD: call 0x0A0000C1  // System.Math::Max
  IL_00D2: callvirt 0x0A0000A1  // Avalonia.Controls.Primitives.SelectingItemsControl::set_SelectedIndex
  IL_00D7: ldarg.0
  IL_00D8: ldc.i4.0
  IL_00D9: stfld 0x040000EF  // <>c__DisplayClass66_0::binding
  IL_00DE: ldarg.0
  IL_00DF: ldarg.0
  IL_00E0: ldfld 0x040000ED  // <>c__DisplayClass66_0::p
  IL_00E5: ldfld 0x04000048  // RuinaModStudio.StageReview.ActionPlan::Items
  IL_00EA: ldloc.0
  IL_00EB: ldftn 0x06000152  // <>c__DisplayClass66_2::<Motion>b__26
  IL_00F1: newobj 0x0A0001FA  // ::.ctor
  IL_00F6: call 0x2B00006F  // System.Linq.Enumerable::Where
  IL_00FB: call 0x2B00006B  // System.Linq.Enumerable::ToArray
  IL_0100: stfld 0x040000E2  // <>c__DisplayClass66_0::active
  IL_0105: ldarg.0
  IL_0106: ldarg.0
  IL_0107: ldfld 0x040000E2  // <>c__DisplayClass66_0::active
  IL_010C: ldsfld 0x040000B3  // <>c::<>9__66_27
  IL_0111: dup
  IL_0112: brtrue.s IL_012B
  IL_0114: pop
  IL_0115: ldsfld 0x040000A9  // <>c::<>9
  IL_011A: ldftn 0x06000111  // <>c::<Motion>b__66_27
  IL_0120: newobj 0x0A000233  // ::.ctor
  IL_0125: dup
  IL_0126: stsfld 0x040000B3  // <>c::<>9__66_27
  IL_012B: call 0x2B000070  // System.Linq.Enumerable::Sum
  IL_0130: stfld 0x040000E3  // <>c__DisplayClass66_0::length
  IL_0135: ldarg.0
  IL_0136: ldc.i4.m1
  IL_0137: stfld 0x040000E9  // <>c__DisplayClass66_0::last
  IL_013C: ldarg.0
  IL_013D: ldfld 0x040000E4  // <>c__DisplayClass66_0::scrub
  IL_0142: ldc.r8 0x0.0p+0
  IL_014B: callvirt 0x0A0000CC  // Avalonia.Controls.Primitives.RangeBase::set_Value
  IL_0150: ldarg.0
  IL_0151: call 0x06000139  // <>c__DisplayClass66_0::<Motion>g__Show|0
  IL_0156: ret
.end

.method 0x0600013D <>c__DisplayClass66_0::<Motion>b__4
.header 0x3013 6 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x040000E4  // <>c__DisplayClass66_0::scrub
  IL_0006: ldc.r8 0x1.f400000000000p+9
  IL_000F: ldarg.0
  IL_0010: ldfld 0x040000E4  // <>c__DisplayClass66_0::scrub
  IL_0015: callvirt 0x0A000121  // Avalonia.Controls.Primitives.RangeBase::get_Value
  IL_001A: ldc.r8 0x1.0800000000000p+5
  IL_0023: ldarg.0
  IL_0024: ldfld 0x040000E3  // <>c__DisplayClass66_0::length
  IL_0029: div
  IL_002A: ldc.r8 0x1.0000000000000p+1
  IL_0033: ldarg.0
  IL_0034: ldfld 0x040000F1  // <>c__DisplayClass66_0::slow
  IL_0039: callvirt 0x0A0000F3  // Avalonia.Controls.Primitives.SelectingItemsControl::get_SelectedIndex
  IL_003E: conv.r8
  IL_003F: call 0x0A000235  // System.Math::Pow
  IL_0044: div
  IL_0045: add
  IL_0046: call 0x0A000236  // System.Math::Min
  IL_004B: callvirt 0x0A0000CC  // Avalonia.Controls.Primitives.RangeBase::set_Value
  IL_0050: ldarg.0
  IL_0051: ldfld 0x040000E4  // <>c__DisplayClass66_0::scrub
  IL_0056: callvirt 0x0A000121  // Avalonia.Controls.Primitives.RangeBase::get_Value
  IL_005B: ldc.r8 0x1.f400000000000p+9
  IL_0064: blt.un.s IL_0082
  IL_0066: ldarg.0
  IL_0067: ldfld 0x040000E6  // <>c__DisplayClass66_0::<>4__this
  IL_006C: ldfld 0x04000023  // RuinaModStudio.StageReview.Forge::timer
  IL_0071: callvirt 0x0A000158  // Avalonia.Threading.DispatcherTimer::Stop
  IL_0076: ldarg.0
  IL_0077: ldfld 0x040000E6  // <>c__DisplayClass66_0::<>4__this
  IL_007C: ldc.i4.0
  IL_007D: stfld 0x04000027  // RuinaModStudio.StageReview.Forge::playing
  IL_0082: ret
.end

.method 0x0600013E <>c__DisplayClass66_0::<Motion>b__5
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x040000EF  // <>c__DisplayClass66_0::binding
  IL_0006: brtrue.s IL_001F
  IL_0008: ldarg.0
  IL_0009: ldfld 0x040000E6  // <>c__DisplayClass66_0::<>4__this
  IL_000E: ldarg.0
  IL_000F: ldftn 0x0600013C  // <>c__DisplayClass66_0::<Motion>g__Refresh|3
  IL_0015: newobj 0x0A000151  // System.Action::.ctor
  IL_001A: call 0x06000038  // RuinaModStudio.StageReview.Forge::Safe
  IL_001F: ret
.end

.method 0x0600013F <>c__DisplayClass66_0::<Motion>b__6
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x040000E6  // <>c__DisplayClass66_0::<>4__this
  IL_0006: ldarg.0
  IL_0007: ldftn 0x06000139  // <>c__DisplayClass66_0::<Motion>g__Show|0
  IL_000D: newobj 0x0A000151  // System.Action::.ctor
  IL_0012: call 0x06000038  // RuinaModStudio.StageReview.Forge::Safe
  IL_0017: ret
.end

.method 0x06000140 <>c__DisplayClass66_0::<Motion>b__7
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x040000E6  // <>c__DisplayClass66_0::<>4__this
  IL_0006: ldarg.0
  IL_0007: ldftn 0x06000139  // <>c__DisplayClass66_0::<Motion>g__Show|0
  IL_000D: newobj 0x0A000151  // System.Action::.ctor
  IL_0012: call 0x06000038  // RuinaModStudio.StageReview.Forge::Safe
  IL_0017: ret
.end

.method 0x06000141 <>c__DisplayClass66_0::<Motion>b__8
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x040000E6  // <>c__DisplayClass66_0::<>4__this
  IL_0006: ldarg.0
  IL_0007: ldftn 0x06000139  // <>c__DisplayClass66_0::<Motion>g__Show|0
  IL_000D: newobj 0x0A000151  // System.Action::.ctor
  IL_0012: call 0x06000038  // RuinaModStudio.StageReview.Forge::Safe
  IL_0017: ret
.end

.method 0x06000142 <>c__DisplayClass66_0::<Motion>g__Import|9
.header 0x3013 13 0x11000047
  IL_0000: ldarg.0
  IL_0001: ldfld 0x040000F2  // <>c__DisplayClass66_0::source
  IL_0006: callvirt 0x0A0000F3  // Avalonia.Controls.Primitives.SelectingItemsControl::get_SelectedIndex
  IL_000B: ldc.i4.0
  IL_000C: bge.s IL_0019
  IL_000E: ldstr 0x70003DE4  // "请先创建战斗书页。"
  IL_0013: newobj 0x0A000137  // System.Exception::.ctor
  IL_0018: throw
  IL_0019: ldarg.0
  IL_001A: ldfld 0x040000F3  // <>c__DisplayClass66_0::cards
  IL_001F: ldarg.0
  IL_0020: ldfld 0x040000F2  // <>c__DisplayClass66_0::source
  IL_0025: callvirt 0x0A0000F3  // Avalonia.Controls.Primitives.SelectingItemsControl::get_SelectedIndex
  IL_002A: ldelem.ref
  IL_002B: ldstr 0x70003DF8  // "Behaviour"
  IL_0030: call 0x0A000058  // System.Xml.Linq.XName::op_Implicit
  IL_0035: callvirt 0x0A0000AB  // System.Xml.Linq.XContainer::Descendants
  IL_003A: ldc.i4.s 20
  IL_003C: call 0x2B000071  // System.Linq.Enumerable::Take
  IL_0041: call 0x2B000019  // System.Linq.Enumerable::ToArray
  IL_0046: stloc.0
  IL_0047: ldloc.0
  IL_0048: ldlen
  IL_0049: brtrue.s IL_0056
  IL_004B: ldstr 0x70003E0C  // "书页没有骰子。"
  IL_0050: newobj 0x0A000137  // System.Exception::.ctor
  IL_0055: throw
  IL_0056: ldarg.0
  IL_0057: ldfld 0x040000EB  // <>c__DisplayClass66_0::rows
  IL_005C: callvirt 0x0A000237  // ::Clear
  IL_0061: ldarg.0
  IL_0062: ldfld 0x040000EC  // <>c__DisplayClass66_0::stack
  IL_0067: callvirt 0x0A000031  // Avalonia.Controls.Panel::get_Children
  IL_006C: callvirt 0x0A0000EA  // ::Clear
  IL_0071: ldc.i4.0
  IL_0072: stloc.1
  IL_0073: br.s IL_00DF
  IL_0075: ldsfld 0x04000049  // RuinaModStudio.StageReview.ActionPlan::Poses
  IL_007A: ldloc.0
  IL_007B: ldloc.1
  IL_007C: ldelem.ref
  IL_007D: ldstr 0x70003E1C  // "Detail"
  IL_0082: call 0x0A000058  // System.Xml.Linq.XName::op_Implicit
  IL_0087: callvirt 0x0A000059  // System.Xml.Linq.XElement::Attribute
  IL_008C: call 0x0A00005A  // System.Xml.Linq.XAttribute::op_Explicit
  IL_0091: call 0x2B000031  // System.Array::IndexOf
  IL_0096: stloc.2
  IL_0097: ldarg.0
  IL_0098: ldloc.1
  IL_0099: ldc.i4.1
  IL_009A: add
  IL_009B: ldloc.2
  IL_009C: ldc.i4.0
  IL_009D: blt.s IL_00A2
  IL_009F: ldloc.2
  IL_00A0: br.s IL_00A3
  IL_00A2: ldc.i4.4
  IL_00A3: ldc.i4.1
  IL_00A4: ldc.r8 0x1.0000000000000p+0
  IL_00AD: ldc.r8 0x1.0000000000000p-2
  IL_00B6: ldc.r8 0x1.0000000000000p+0
  IL_00BF: ldc.i4.2
  IL_00C0: ldc.i4.3
  IL_00C1: ldc.i4 475
  IL_00C6: ldc.i4 230
  IL_00CB: ldstr 0x7000015F  // ""
  IL_00D0: ldc.i4.1
  IL_00D1: newobj 0x06000073  // RuinaModStudio.StageReview.Beat::.ctor
  IL_00D6: call 0x0600013A  // <>c__DisplayClass66_0::<Motion>g__Add|1
  IL_00DB: ldloc.1
  IL_00DC: ldc.i4.1
  IL_00DD: add
  IL_00DE: stloc.1
  IL_00DF: ldloc.1
  IL_00E0: ldloc.0
  IL_00E1: ldlen
  IL_00E2: conv.i4
  IL_00E3: blt.s IL_0075
  IL_00E5: ldarg.0
  IL_00E6: call 0x0600013C  // <>c__DisplayClass66_0::<Motion>g__Refresh|3
  IL_00EB: ret
.end

.method 0x06000143 <>c__DisplayClass66_0::<Motion>b__10
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x0600013B  // <>c__DisplayClass66_0::<Motion>g__Read|2
  IL_0006: ldarg.0
  IL_0007: ldfld 0x040000E6  // <>c__DisplayClass66_0::<>4__this
  IL_000C: ldarg.0
  IL_000D: ldfld 0x040000ED  // <>c__DisplayClass66_0::p
  IL_0012: call 0x2B000072  // RuinaModStudio.StageReview.Forge::Save
  IL_0017: ret
.end

.method 0x06000144 <>c__DisplayClass66_0::<Motion>b__11
.header 0x3013 13 0x0
  IL_0000: ldarg.0
  IL_0001: ldc.i4.1
  IL_0002: ldc.i4.4
  IL_0003: ldc.i4.1
  IL_0004: ldc.r8 0x1.0000000000000p+0
  IL_000D: ldc.r8 0x1.0000000000000p-2
  IL_0016: ldc.r8 0x1.0000000000000p+0
  IL_001F: ldc.i4.2
  IL_0020: ldc.i4.3
  IL_0021: ldc.i4 475
  IL_0026: ldc.i4 230
  IL_002B: ldstr 0x7000015F  // ""
  IL_0030: ldc.i4.1
  IL_0031: newobj 0x06000073  // RuinaModStudio.StageReview.Beat::.ctor
  IL_0036: call 0x0600013A  // <>c__DisplayClass66_0::<Motion>g__Add|1
  IL_003B: ret
.end

.method 0x06000145 <>c__DisplayClass66_0::<Motion>b__12
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x0600013C  // <>c__DisplayClass66_0::<Motion>g__Refresh|3
  IL_0006: ldarg.0
  IL_0007: ldfld 0x040000E6  // <>c__DisplayClass66_0::<>4__this
  IL_000C: ldc.i4.1
  IL_000D: stfld 0x04000027  // RuinaModStudio.StageReview.Forge::playing
  IL_0012: ldarg.0
  IL_0013: ldc.i4.m1
  IL_0014: stfld 0x040000E9  // <>c__DisplayClass66_0::last
  IL_0019: ldarg.0
  IL_001A: call 0x06000139  // <>c__DisplayClass66_0::<Motion>g__Show|0
  IL_001F: ldarg.0
  IL_0020: ldfld 0x040000E6  // <>c__DisplayClass66_0::<>4__this
  IL_0025: ldfld 0x04000023  // RuinaModStudio.StageReview.Forge::timer
  IL_002A: callvirt 0x0A000238  // Avalonia.Threading.DispatcherTimer::Start
  IL_002F: ret
.end

.method 0x06000146 <>c__DisplayClass66_0::<Motion>b__13
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x040000E6  // <>c__DisplayClass66_0::<>4__this
  IL_0006: ldfld 0x04000027  // RuinaModStudio.StageReview.Forge::playing
  IL_000B: brfalse.s IL_0019
  IL_000D: ldarg.0
  IL_000E: ldfld 0x040000E6  // <>c__DisplayClass66_0::<>4__this
  IL_0013: call 0x0600003C  // RuinaModStudio.StageReview.Forge::Stop
  IL_0018: ret
  IL_0019: ldarg.0
  IL_001A: ldfld 0x040000E6  // <>c__DisplayClass66_0::<>4__this
  IL_001F: ldc.i4.1
  IL_0020: stfld 0x04000027  // RuinaModStudio.StageReview.Forge::playing
  IL_0025: ldarg.0
  IL_0026: ldfld 0x040000E6  // <>c__DisplayClass66_0::<>4__this
  IL_002B: ldfld 0x04000023  // RuinaModStudio.StageReview.Forge::timer
  IL_0030: callvirt 0x0A000238  // Avalonia.Threading.DispatcherTimer::Start
  IL_0035: ret
.end

.method 0x06000147 <>c__DisplayClass66_0::<Motion>b__14
.header 0x3013 3 0x11000048
  IL_0000: newobj 0x06000153  // <>c__DisplayClass66_3::.ctor
  IL_0005: stloc.0
  IL_0006: ldloc.0
  IL_0007: ldarg.0
  IL_0008: stfld 0x04000107  // <>c__DisplayClass66_3::CS$<>8__locals3
  IL_000D: ldarg.0
  IL_000E: call 0x0600013C  // <>c__DisplayClass66_0::<Motion>g__Refresh|3
  IL_0013: ldloc.0
  IL_0014: ldarg.0
  IL_0015: ldfld 0x040000ED  // <>c__DisplayClass66_0::p
  IL_001A: callvirt 0x06000097  // RuinaModStudio.StageReview.ActionPlan::Code
  IL_001F: stfld 0x04000106  // <>c__DisplayClass66_3::code
  IL_0024: ldarg.0
  IL_0025: ldfld 0x040000E6  // <>c__DisplayClass66_0::<>4__this
  IL_002A: ldloc.0
  IL_002B: ldftn 0x06000154  // <>c__DisplayClass66_3::<Motion>b__28
  IL_0031: newobj 0x0A000239  // ::.ctor
  IL_0036: call 0x06000042  // RuinaModStudio.StageReview.Forge::Export
  IL_003B: pop
  IL_003C: ret
.end

.method 0x06000148 <>c__DisplayClass66_0::<Motion>b__30
.header 0x3013 3 0x11000049
  IL_0000: ldloca.s 0
  IL_0002: ldc.i4.s 9
  IL_0004: ldc.i4.3
  IL_0005: call 0x0A00007C  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::.ctor
  IL_000A: ldloca.s 0
  IL_000C: ldstr 0x7000207A  // "第 "
  IL_0011: call 0x0A00007D  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_0016: ldloca.s 0
  IL_0018: ldarg.1
  IL_0019: call 0x2B000017  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_001E: ldloca.s 0
  IL_0020: ldstr 0x70003E2A  // " 骰   "
  IL_0025: call 0x0A00007D  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_002A: ldloca.s 0
  IL_002C: ldarg.0
  IL_002D: ldfld 0x040000ED  // <>c__DisplayClass66_0::p
  IL_0032: ldfld 0x04000045  // RuinaModStudio.StageReview.ActionPlan::Name
  IL_0037: call 0x0A00007E  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_003C: ldloca.s 0
  IL_003E: ldstr 0x700020E6  // "_D"
  IL_0043: call 0x0A00007D  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_0048: ldloca.s 0
  IL_004A: ldarg.1
  IL_004B: call 0x2B000017  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_0050: ldloca.s 0
  IL_0052: call 0x0A000080  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::ToStringAndClear
  IL_0057: ret
.end

.method 0x06000149 <>c__DisplayClass66_1::.ctor
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x0A00001A  // System.Object::.ctor
  IL_0006: ret
.end

.method 0x0600014A <>c__DisplayClass66_1::<Motion>b__15
.header 0x3013 12 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x040000F5  // <>c__DisplayClass66_1::d
  IL_0006: ldc.i4.1
  IL_0007: ldc.i4.s 20
  IL_0009: call 0x06000032  // RuinaModStudio.StageReview.Forge::Num
  IL_000E: ldarg.0
  IL_000F: ldfld 0x040000F6  // <>c__DisplayClass66_1::a
  IL_0014: callvirt 0x0A0000F3  // Avalonia.Controls.Primitives.SelectingItemsControl::get_SelectedIndex
  IL_0019: ldarg.0
  IL_001A: ldfld 0x040000F7  // <>c__DisplayClass66_1::move
  IL_001F: callvirt 0x0A0000F3  // Avalonia.Controls.Primitives.SelectingItemsControl::get_SelectedIndex
  IL_0024: ldarg.0
  IL_0025: ldfld 0x040000F8  // <>c__DisplayClass66_1::dist
  IL_002A: ldc.r8 0x0.0p+0
  IL_0033: ldc.r8 0x1.0000000000000p+3
  IL_003C: call 0x06000033  // RuinaModStudio.StageReview.Forge::Decimal
  IL_0041: ldarg.0
  IL_0042: ldfld 0x040000F9  // <>c__DisplayClass66_1::time
  IL_0047: ldc.r8 0x1.eb851eb851eb8p-6
  IL_0050: ldc.r8 0x1.4000000000000p+3
  IL_0059: call 0x06000033  // RuinaModStudio.StageReview.Forge::Decimal
  IL_005E: ldarg.0
  IL_005F: ldfld 0x040000FA  // <>c__DisplayClass66_1::speed
  IL_0064: ldc.r8 0x1.47ae147ae147bp-7
  IL_006D: ldc.r8 0x1.9000000000000p+6
  IL_0076: call 0x06000033  // RuinaModStudio.StageReview.Forge::Decimal
  IL_007B: ldarg.0
  IL_007C: ldfld 0x040000FB  // <>c__DisplayClass66_1::hit
  IL_0081: callvirt 0x0A0000F3  // Avalonia.Controls.Primitives.SelectingItemsControl::get_SelectedIndex
  IL_0086: ldarg.0
  IL_0087: ldfld 0x040000FC  // <>c__DisplayClass66_1::o
  IL_008C: callvirt 0x0A0000F3  // Avalonia.Controls.Primitives.SelectingItemsControl::get_SelectedIndex
  IL_0091: ldarg.0
  IL_0092: ldfld 0x040000FD  // <>c__DisplayClass66_1::x
  IL_0097: ldc.i4.0
  IL_0098: ldc.i4 800
  IL_009D: call 0x06000032  // RuinaModStudio.StageReview.Forge::Num
  IL_00A2: ldarg.0
  IL_00A3: ldfld 0x040000FE  // <>c__DisplayClass66_1::y
  IL_00A8: ldc.i4.0
  IL_00A9: ldc.i4 450
  IL_00AE: call 0x06000032  // RuinaModStudio.StageReview.Forge::Num
  IL_00B3: ldarg.0
  IL_00B4: ldfld 0x040000FF  // <>c__DisplayClass66_1::sound
  IL_00B9: call 0x06000031  // RuinaModStudio.StageReview.Forge::Value
  IL_00BE: ldarg.0
  IL_00BF: ldfld 0x04000100  // <>c__DisplayClass66_1::fx
  IL_00C4: callvirt 0x0A0000F3  // Avalonia.Controls.Primitives.SelectingItemsControl::get_SelectedIndex
  IL_00C9: newobj 0x06000073  // RuinaModStudio.StageReview.Beat::.ctor
  IL_00CE: ret
.end

.method 0x0600014B <>c__DisplayClass66_1::<Motion>b__16
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04000103  // <>c__DisplayClass66_1::CS$<>8__locals1
  IL_0006: ldfld 0x040000E6  // <>c__DisplayClass66_0::<>4__this
  IL_000B: ldarg.0
  IL_000C: ldfld 0x040000FF  // <>c__DisplayClass66_1::sound
  IL_0011: call 0x06000031  // RuinaModStudio.StageReview.Forge::Value
  IL_0016: call 0x06000048  // RuinaModStudio.StageReview.Forge::Listen
  IL_001B: ret
.end

.method 0x0600014C <>c__DisplayClass66_1::<Motion>g__Shift|17
.header 0x3013 3 0x11000039
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04000103  // <>c__DisplayClass66_1::CS$<>8__locals1
  IL_0006: ldfld 0x040000EB  // <>c__DisplayClass66_0::rows
  IL_000B: ldarg.0
  IL_000C: ldfld 0x04000101  // <>c__DisplayClass66_1::read
  IL_0011: callvirt 0x0A00023A  // ::IndexOf
  IL_0016: stloc.0
  IL_0017: ldloc.0
  IL_0018: ldarg.1
  IL_0019: add
  IL_001A: stloc.1
  IL_001B: ldloc.1
  IL_001C: ldc.i4.0
  IL_001D: blt.s IL_0032
  IL_001F: ldloc.1
  IL_0020: ldarg.0
  IL_0021: ldfld 0x04000103  // <>c__DisplayClass66_1::CS$<>8__locals1
  IL_0026: ldfld 0x040000EB  // <>c__DisplayClass66_0::rows
  IL_002B: callvirt 0x0A00022E  // ::get_Count
  IL_0030: blt.s IL_0033
  IL_0032: ret
  IL_0033: ldarg.0
  IL_0034: ldfld 0x04000103  // <>c__DisplayClass66_1::CS$<>8__locals1
  IL_0039: ldfld 0x040000EB  // <>c__DisplayClass66_0::rows
  IL_003E: ldloc.0
  IL_003F: callvirt 0x0A00023B  // ::RemoveAt
  IL_0044: ldarg.0
  IL_0045: ldfld 0x04000103  // <>c__DisplayClass66_1::CS$<>8__locals1
  IL_004A: ldfld 0x040000EB  // <>c__DisplayClass66_0::rows
  IL_004F: ldloc.1
  IL_0050: ldarg.0
  IL_0051: ldfld 0x04000101  // <>c__DisplayClass66_1::read
  IL_0056: callvirt 0x0A00023C  // ::Insert
  IL_005B: ldarg.0
  IL_005C: ldfld 0x04000103  // <>c__DisplayClass66_1::CS$<>8__locals1
  IL_0061: ldfld 0x040000EC  // <>c__DisplayClass66_0::stack
  IL_0066: callvirt 0x0A000031  // Avalonia.Controls.Panel::get_Children
  IL_006B: ldarg.0
  IL_006C: ldfld 0x04000102  // <>c__DisplayClass66_1::panel
  IL_0071: callvirt 0x0A00023D  // ::Remove
  IL_0076: pop
  IL_0077: ldarg.0
  IL_0078: ldfld 0x04000103  // <>c__DisplayClass66_1::CS$<>8__locals1
  IL_007D: ldfld 0x040000EC  // <>c__DisplayClass66_0::stack
  IL_0082: callvirt 0x0A000031  // Avalonia.Controls.Panel::get_Children
  IL_0087: ldloc.1
  IL_0088: ldarg.0
  IL_0089: ldfld 0x04000102  // <>c__DisplayClass66_1::panel
  IL_008E: callvirt 0x0A000129  // ::Insert
  IL_0093: ret
.end

.method 0x0600014D <>c__DisplayClass66_1::<Motion>b__18
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldc.i4.m1
  IL_0002: call 0x0600014C  // <>c__DisplayClass66_1::<Motion>g__Shift|17
  IL_0007: ret
.end

.method 0x0600014E <>c__DisplayClass66_1::<Motion>b__19
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldc.i4.1
  IL_0002: call 0x0600014C  // <>c__DisplayClass66_1::<Motion>g__Shift|17
  IL_0007: ret
.end

.method 0x0600014F <>c__DisplayClass66_1::<Motion>b__20
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04000103  // <>c__DisplayClass66_1::CS$<>8__locals1
  IL_0006: ldarg.0
  IL_0007: ldfld 0x04000101  // <>c__DisplayClass66_1::read
  IL_000C: callvirt 0x0A000219  // ::Invoke
  IL_0011: callvirt 0x0600013A  // <>c__DisplayClass66_0::<Motion>g__Add|1
  IL_0016: ret
.end

.method 0x06000150 <>c__DisplayClass66_1::<Motion>b__21
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04000103  // <>c__DisplayClass66_1::CS$<>8__locals1
  IL_0006: ldfld 0x040000EC  // <>c__DisplayClass66_0::stack
  IL_000B: callvirt 0x0A000031  // Avalonia.Controls.Panel::get_Children
  IL_0010: ldarg.0
  IL_0011: ldfld 0x04000102  // <>c__DisplayClass66_1::panel
  IL_0016: callvirt 0x0A00023D  // ::Remove
  IL_001B: pop
  IL_001C: ldarg.0
  IL_001D: ldfld 0x04000103  // <>c__DisplayClass66_1::CS$<>8__locals1
  IL_0022: ldfld 0x040000EB  // <>c__DisplayClass66_0::rows
  IL_0027: ldarg.0
  IL_0028: ldfld 0x04000101  // <>c__DisplayClass66_1::read
  IL_002D: callvirt 0x0A00023E  // ::Remove
  IL_0032: pop
  IL_0033: ret
.end

.method 0x06000151 <>c__DisplayClass66_2::.ctor
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x0A00001A  // System.Object::.ctor
  IL_0006: ret
.end

.method 0x06000152 <>c__DisplayClass66_2::<Motion>b__26
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04000105  // <>c__DisplayClass66_2::CS$<>8__locals2
  IL_0006: ldfld 0x040000F0  // <>c__DisplayClass66_0::dice
  IL_000B: callvirt 0x0A0000F3  // Avalonia.Controls.Primitives.SelectingItemsControl::get_SelectedIndex
  IL_0010: brfalse.s IL_0034
  IL_0012: ldarg.1
  IL_0013: callvirt 0x06000075  // RuinaModStudio.StageReview.Beat::get_Dice
  IL_0018: ldarg.0
  IL_0019: ldfld 0x04000104  // <>c__DisplayClass66_2::ns
  IL_001E: ldarg.0
  IL_001F: ldfld 0x04000105  // <>c__DisplayClass66_2::CS$<>8__locals2
  IL_0024: ldfld 0x040000F0  // <>c__DisplayClass66_0::dice
  IL_0029: callvirt 0x0A0000F3  // Avalonia.Controls.Primitives.SelectingItemsControl::get_SelectedIndex
  IL_002E: ldc.i4.1
  IL_002F: sub
  IL_0030: ldelem.i4
  IL_0031: ceq
  IL_0033: ret
  IL_0034: ldc.i4.1
  IL_0035: ret
.end

.method 0x06000153 <>c__DisplayClass66_3::.ctor
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x0A00001A  // System.Object::.ctor
  IL_0006: ret
.end

.method 0x06000154 <>c__DisplayClass66_3::<Motion>b__28
.header 0x3013 9 0x1100004a
  IL_0000: ldarg.1
  IL_0001: ldarg.0
  IL_0002: ldfld 0x04000107  // <>c__DisplayClass66_3::CS$<>8__locals3
  IL_0007: ldfld 0x040000ED  // <>c__DisplayClass66_0::p
  IL_000C: ldfld 0x04000045  // RuinaModStudio.StageReview.ActionPlan::Name
  IL_0011: ldarg.0
  IL_0012: ldfld 0x04000106  // <>c__DisplayClass66_3::code
  IL_0017: ldstr 0x70003E36  // "为每个骰子填写对应的 ActionScript，按本包编译。仅拼点胜利使用自定义动作。\n"
  IL_001C: ldstr 0x70001C60  // "\n"
  IL_0021: ldarg.0
  IL_0022: ldfld 0x04000107  // <>c__DisplayClass66_3::CS$<>8__locals3
  IL_0027: ldfld 0x040000ED  // <>c__DisplayClass66_0::p
  IL_002C: ldfld 0x04000048  // RuinaModStudio.StageReview.ActionPlan::Items
  IL_0031: ldsfld 0x040000B4  // <>c::<>9__66_29
  IL_0036: dup
  IL_0037: brtrue.s IL_0050
  IL_0039: pop
  IL_003A: ldsfld 0x040000A9  // <>c::<>9
  IL_003F: ldftn 0x06000112  // <>c::<Motion>b__66_29
  IL_0045: newobj 0x0A0001F7  // ::.ctor
  IL_004A: dup
  IL_004B: stsfld 0x040000B4  // <>c::<>9__66_29
  IL_0050: call 0x2B00006C  // System.Linq.Enumerable::Select
  IL_0055: call 0x2B00006D  // System.Linq.Enumerable::Distinct
  IL_005A: ldarg.0
  IL_005B: ldfld 0x04000107  // <>c__DisplayClass66_3::CS$<>8__locals3
  IL_0060: ldfld 0x040000F4  // <>c__DisplayClass66_0::<>9__30
  IL_0065: dup
  IL_0066: brtrue.s IL_0088
  IL_0068: pop
  IL_0069: ldarg.0
  IL_006A: ldfld 0x04000107  // <>c__DisplayClass66_3::CS$<>8__locals3
  IL_006F: ldarg.0
  IL_0070: ldfld 0x04000107  // <>c__DisplayClass66_3::CS$<>8__locals3
  IL_0075: ldftn 0x06000148  // <>c__DisplayClass66_0::<Motion>b__30
  IL_007B: newobj 0x0A000200  // ::.ctor
  IL_0080: dup
  IL_0081: stloc.0
  IL_0082: stfld 0x040000F4  // <>c__DisplayClass66_0::<>9__30
  IL_0087: ldloc.0
  IL_0088: call 0x2B000053  // System.Linq.Enumerable::Select
  IL_008D: call 0x0A00007A  // System.String::Join
  IL_0092: ldstr 0x70003E90  // "\n命中坐标、光效和 WAV 仅作预览。"
  IL_0097: call 0x0A000119  // System.String::Concat
  IL_009C: call 0x06000052  // RuinaModStudio.StageReview.Forge::Source
  IL_00A1: ret
.end

.method 0x06000155 <>c__DisplayClass67_0::.ctor
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x0A00001A  // System.Object::.ctor
  IL_0006: ret
.end

.method 0x06000156 <>c__DisplayClass67_0::<Map>g__Read|3
.header 0x3013 4 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04000108  // <>c__DisplayClass67_0::p
  IL_0006: ldarg.0
  IL_0007: ldfld 0x04000109  // <>c__DisplayClass67_0::name
  IL_000C: call 0x06000031  // RuinaModStudio.StageReview.Forge::Value
  IL_0011: call 0x06000050  // RuinaModStudio.StageReview.Forge::Ident
  IL_0016: stfld 0x0400004C  // RuinaModStudio.StageReview.MapPlan::Name
  IL_001B: ldarg.0
  IL_001C: ldfld 0x04000108  // <>c__DisplayClass67_0::p
  IL_0021: ldarg.0
  IL_0022: ldfld 0x0400010A  // <>c__DisplayClass67_0::files
  IL_0027: ldsfld 0x040000A7  // <>O::<1>__Value
  IL_002C: dup
  IL_002D: brtrue.s IL_0042
  IL_002F: pop
  IL_0030: ldnull
  IL_0031: ldftn 0x06000031  // RuinaModStudio.StageReview.Forge::Value
  IL_0037: newobj 0x0A00023F  // ::.ctor
  IL_003C: dup
  IL_003D: stsfld 0x040000A7  // <>O::<1>__Value
  IL_0042: call 0x2B000073  // System.Linq.Enumerable::Select
  IL_0047: call 0x2B00001C  // System.Linq.Enumerable::ToArray
  IL_004C: stfld 0x0400004D  // RuinaModStudio.StageReview.MapPlan::Files
  IL_0051: ldarg.0
  IL_0052: ldfld 0x04000108  // <>c__DisplayClass67_0::p
  IL_0057: ldarg.0
  IL_0058: ldfld 0x0400010B  // <>c__DisplayClass67_0::offsets
  IL_005D: ldsfld 0x040000B8  // <>c::<>9__67_9
  IL_0062: dup
  IL_0063: brtrue.s IL_007C
  IL_0065: pop
  IL_0066: ldsfld 0x040000A9  // <>c::<>9
  IL_006B: ldftn 0x06000116  // <>c::<Map>b__67_9
  IL_0071: newobj 0x0A000240  // ::.ctor
  IL_0076: dup
  IL_0077: stsfld 0x040000B8  // <>c::<>9__67_9
  IL_007C: call 0x2B000074  // System.Linq.Enumerable::Select
  IL_0081: call 0x2B000075  // System.Linq.Enumerable::ToArray
  IL_0086: stfld 0x0400004E  // RuinaModStudio.StageReview.MapPlan::Offsets
  IL_008B: ret
.end

.method 0x06000157 <>c__DisplayClass67_0::<Map>g__Preview|4
.header 0x301b 9 0x1100004b
  IL_0000: ldarg.0
  IL_0001: call 0x06000156  // <>c__DisplayClass67_0::<Map>g__Read|3
  IL_0006: ldarg.0
  IL_0007: ldfld 0x0400010C  // <>c__DisplayClass67_0::canvas
  IL_000C: callvirt 0x0A000031  // Avalonia.Controls.Panel::get_Children
  IL_0011: callvirt 0x0A0000EA  // ::Clear
  IL_0016: ldarg.0
  IL_0017: ldfld 0x0400010D  // <>c__DisplayClass67_0::<>4__this
  IL_001C: call 0x0600003D  // RuinaModStudio.StageReview.Forge::DisposeImages
  IL_0021: newobj 0x0A0000A8  // ::.ctor
  IL_0026: stloc.0
  IL_0027: ldc.i4.4
  IL_0028: newarr 0x010000AC  // System.Int32
  IL_002D: dup
  IL_002E: ldc.i4.1
  IL_002F: ldc.i4.2
  IL_0030: stelem.i4
  IL_0031: dup
  IL_0032: ldc.i4.2
  IL_0033: ldc.i4.1
  IL_0034: stelem.i4
  IL_0035: dup
  IL_0036: ldc.i4.3
  IL_0037: ldc.i4.2
  IL_0038: ldarg.0
  IL_0039: ldfld 0x0400010E  // <>c__DisplayClass67_0::scratch
  IL_003E: callvirt 0x0A0000F3  // Avalonia.Controls.Primitives.SelectingItemsControl::get_SelectedIndex
  IL_0043: add
  IL_0044: stelem.i4
  IL_0045: call 0x2B00006D  // System.Linq.Enumerable::Distinct
  IL_004A: callvirt 0x0A000241  // ::GetEnumerator
  IL_004F: stloc.1
  IL_0050: br IL_01B0
  IL_0055: ldloc.1
  IL_0056: callvirt 0x0A000242  // ::get_Current
  IL_005B: stloc.2
  IL_005C: ldloc.2
  IL_005D: ldc.i4.3
  IL_005E: bge.s IL_007B
  IL_0060: ldarg.0
  IL_0061: ldfld 0x0400010F  // <>c__DisplayClass67_0::visible
  IL_0066: ldloc.2
  IL_0067: ldelem.ref
  IL_0068: callvirt 0x0A000117  // Avalonia.Controls.Primitives.ToggleButton::get_IsChecked
  IL_006D: stloc.s 7
  IL_006F: ldloca.s 7
  IL_0071: call 0x0A000118  // ::GetValueOrDefault
  IL_0076: brfalse IL_01B0
  IL_007B: ldarg.0
  IL_007C: ldfld 0x04000108  // <>c__DisplayClass67_0::p
  IL_0081: ldfld 0x0400004D  // RuinaModStudio.StageReview.MapPlan::Files
  IL_0086: ldloc.2
  IL_0087: ldelem.ref
  IL_0088: ldstr 0x7000015F  // ""
  IL_008D: call 0x0A00004A  // System.String::op_Equality
  IL_0092: brtrue IL_01B0
  IL_0097: ldarg.0
  IL_0098: ldfld 0x0400010D  // <>c__DisplayClass67_0::<>4__this
  IL_009D: ldarg.0
  IL_009E: ldfld 0x04000108  // <>c__DisplayClass67_0::p
  IL_00A3: ldfld 0x0400004D  // RuinaModStudio.StageReview.MapPlan::Files
  IL_00A8: ldloc.2
  IL_00A9: ldelem.ref
  IL_00AA: call 0x0600004A  // RuinaModStudio.StageReview.Forge::Pic
  IL_00AF: stloc.3
  IL_00B0: ldloc.2
  IL_00B1: ldc.i4.3
  IL_00B2: bge.s IL_00B7
  IL_00B4: ldloc.2
  IL_00B5: br.s IL_00B8
  IL_00B7: ldc.i4.1
  IL_00B8: stloc.s 4
  IL_00BA: ldloc.2
  IL_00BB: ldc.i4.3
  IL_00BC: bge.s IL_00C5
  IL_00BE: ldc.i4 800
  IL_00C3: br.s IL_00CA
  IL_00C5: ldc.i4 215
  IL_00CA: stloc.s 5
  IL_00CC: ldloc.s 5
  IL_00CE: ldloc.3
  IL_00CF: callvirt 0x0A00010F  // Avalonia.Media.Imaging.Bitmap::get_PixelSize
  IL_00D4: stloc.s 8
  IL_00D6: ldloca.s 8
  IL_00D8: call 0x0A000111  // Avalonia.PixelSize::get_Height
  IL_00DD: mul
  IL_00DE: conv.r8
  IL_00DF: ldloc.3
  IL_00E0: callvirt 0x0A00010F  // Avalonia.Media.Imaging.Bitmap::get_PixelSize
  IL_00E5: stloc.s 8
  IL_00E7: ldloca.s 8
  IL_00E9: call 0x0A000110  // Avalonia.PixelSize::get_Width
  IL_00EE: conv.r8
  IL_00EF: div
  IL_00F0: stloc.s 6
  IL_00F2: ldarg.0
  IL_00F3: ldfld 0x0400010C  // <>c__DisplayClass67_0::canvas
  IL_00F8: ldloc.3
  IL_00F9: ldloc.2
  IL_00FA: ldc.i4.3
  IL_00FB: bge.s IL_011D
  IL_00FD: ldc.r8 0x1.9000000000000p+8
  IL_0106: ldloc.s 5
  IL_0108: conv.r8
  IL_0109: ldarg.0
  IL_010A: ldfld 0x04000108  // <>c__DisplayClass67_0::p
  IL_010F: ldfld 0x0400004E  // RuinaModStudio.StageReview.MapPlan::Offsets
  IL_0114: ldloc.s 4
  IL_0116: ldc.i4.2
  IL_0117: mul
  IL_0118: ldelem.r8
  IL_0119: mul
  IL_011A: sub
  IL_011B: br.s IL_0128
  IL_011D: ldc.i4 400
  IL_0122: ldloc.s 5
  IL_0124: ldc.i4.2
  IL_0125: div
  IL_0126: sub
  IL_0127: conv.r8
  IL_0128: ldloc.2
  IL_0129: ldc.i4.3
  IL_012A: bge.s IL_0157
  IL_012C: ldc.r8 0x1.c200000000000p+7
  IL_0135: ldloc.s 6
  IL_0137: ldc.r8 0x1.0000000000000p+0
  IL_0140: ldarg.0
  IL_0141: ldfld 0x04000108  // <>c__DisplayClass67_0::p
  IL_0146: ldfld 0x0400004E  // RuinaModStudio.StageReview.MapPlan::Offsets
  IL_014B: ldloc.s 4
  IL_014D: ldc.i4.2
  IL_014E: mul
  IL_014F: ldc.i4.1
  IL_0150: add
  IL_0151: ldelem.r8
  IL_0152: sub
  IL_0153: mul
  IL_0154: sub
  IL_0155: br.s IL_016D
  IL_0157: ldc.r8 0x1.3300000000000p+8
  IL_0160: ldloc.s 6
  IL_0162: ldc.r8 0x1.0000000000000p+1
  IL_016B: div
  IL_016C: sub
  IL_016D: ldloc.s 5
  IL_016F: conv.r8
  IL_0170: ldloc.s 6
  IL_0172: ldc.i4.0
  IL_0173: call 0x0600004F  // RuinaModStudio.StageReview.Forge::Paint
  IL_0178: ldloc.0
  IL_0179: ldarg.0
  IL_017A: ldfld 0x04000110  // <>c__DisplayClass67_0::titles
  IL_017F: ldloc.2
  IL_0180: ldelem.ref
  IL_0181: ldstr 0x700018F0  // " "
  IL_0186: ldarg.0
  IL_0187: ldfld 0x04000108  // <>c__DisplayClass67_0::p
  IL_018C: ldfld 0x0400004D  // RuinaModStudio.StageReview.MapPlan::Files
  IL_0191: ldloc.2
  IL_0192: ldelem.ref
  IL_0193: call 0x0600004B  // RuinaModStudio.StageReview.Forge::ReadWidth
  IL_0198: stloc.s 9
  IL_019A: ldloca.s 9
  IL_019C: call 0x0A00018F  // System.Int32::ToString
  IL_01A1: ldstr 0x70003EB8  // " px"
  IL_01A6: call 0x0A0000D0  // System.String::Concat
  IL_01AB: callvirt 0x0A0000CF  // ::Add
  IL_01B0: ldloc.1
  IL_01B1: callvirt 0x0A000012  // System.Collections.IEnumerator::MoveNext
  IL_01B6: brtrue IL_0055
  IL_01BB: leave.s IL_01C7
  IL_01BD: ldloc.1
  IL_01BE: brfalse.s IL_01C6
  IL_01C0: ldloc.1
  IL_01C1: callvirt 0x0A000011  // System.IDisposable::Dispose
  IL_01C6: endfinally
  IL_01C7: ldarg.0
  IL_01C8: ldfld 0x04000111  // <>c__DisplayClass67_0::guides
  IL_01CD: callvirt 0x0A000117  // Avalonia.Controls.Primitives.ToggleButton::get_IsChecked
  IL_01D2: stloc.s 7
  IL_01D4: ldloca.s 7
  IL_01D6: call 0x0A000118  // ::GetValueOrDefault
  IL_01DB: brfalse IL_0302
  IL_01E0: ldarg.0
  IL_01E1: ldfld 0x0400010C  // <>c__DisplayClass67_0::canvas
  IL_01E6: newobj 0x0A0000B9  // Avalonia.Controls.Border::.ctor
  IL_01EB: dup
  IL_01EC: ldc.r8 0x1.9000000000000p+9
  IL_01F5: callvirt 0x0A0000A2  // Avalonia.Layout.Layoutable::set_Width
  IL_01FA: dup
  IL_01FB: ldc.r8 0x1.0000000000000p+1
  IL_0204: callvirt 0x0A000099  // Avalonia.Layout.Layoutable::set_Height
  IL_0209: dup
  IL_020A: ldstr 0x70003EC0  // "#CDB789"
  IL_020F: call 0x0600002A  // RuinaModStudio.StageReview.Forge::B
  IL_0214: callvirt 0x0A0000BA  // Avalonia.Controls.Border::set_Background
  IL_0219: ldc.r8 0x0.0p+0
  IL_0222: ldc.r8 0x1.3300000000000p+8
  IL_022B: call 0x0600004E  // RuinaModStudio.StageReview.Forge::At
  IL_0230: ldc.i4.2
  IL_0231: newarr 0x010000AC  // System.Int32
  IL_0236: dup
  IL_0237: ldc.i4.0
  IL_0238: ldc.i4 208
  IL_023D: stelem.i4
  IL_023E: dup
  IL_023F: ldc.i4.1
  IL_0240: ldc.i4 592
  IL_0245: stelem.i4
  IL_0246: stloc.s 10
  IL_0248: ldc.i4.0
  IL_0249: stloc.s 9
  IL_024B: br IL_02F7
  IL_0250: ldloc.s 10
  IL_0252: ldloc.s 9
  IL_0254: ldelem.i4
  IL_0255: stloc.s 11
  IL_0257: ldarg.0
  IL_0258: ldfld 0x0400010C  // <>c__DisplayClass67_0::canvas
  IL_025D: newobj 0x0A000182  // Avalonia.Controls.Shapes.Ellipse::.ctor
  IL_0262: dup
  IL_0263: ldc.r8 0x1.2000000000000p+5
  IL_026C: callvirt 0x0A0000A2  // Avalonia.Layout.Layoutable::set_Width
  IL_0271: dup
  IL_0272: ldc.r8 0x1.2000000000000p+5
  IL_027B: callvirt 0x0A000099  // Avalonia.Layout.Layoutable::set_Height
  IL_0280: dup
  IL_0281: ldstr 0x70003ED0  // "#A5EFDBAF"
  IL_0286: call 0x0600002A  // RuinaModStudio.StageReview.Forge::B
  IL_028B: callvirt 0x0A000183  // Avalonia.Controls.Shapes.Shape::set_Fill
  IL_0290: ldloc.s 11
  IL_0292: ldc.i4.s 18
  IL_0294: sub
  IL_0295: conv.r8
  IL_0296: ldc.r8 0x1.ac00000000000p+7
  IL_029F: call 0x0600004E  // RuinaModStudio.StageReview.Forge::At
  IL_02A4: ldarg.0
  IL_02A5: ldfld 0x0400010C  // <>c__DisplayClass67_0::canvas
  IL_02AA: newobj 0x0A0000B9  // Avalonia.Controls.Border::.ctor
  IL_02AF: dup
  IL_02B0: ldc.r8 0x1.3000000000000p+5
  IL_02B9: callvirt 0x0A0000A2  // Avalonia.Layout.Layoutable::set_Width
  IL_02BE: dup
  IL_02BF: ldc.r8 0x1.a000000000000p+5
  IL_02C8: callvirt 0x0A000099  // Avalonia.Layout.Layoutable::set_Height
  IL_02CD: dup
  IL_02CE: ldstr 0x70003ED0  // "#A5EFDBAF"
  IL_02D3: call 0x0600002A  // RuinaModStudio.StageReview.Forge::B
  IL_02D8: callvirt 0x0A0000BA  // Avalonia.Controls.Border::set_Background
  IL_02DD: ldloc.s 11
  IL_02DF: ldc.i4.s 19
  IL_02E1: sub
  IL_02E2: conv.r8
  IL_02E3: ldc.r8 0x1.fa00000000000p+7
  IL_02EC: call 0x0600004E  // RuinaModStudio.StageReview.Forge::At
  IL_02F1: ldloc.s 9
  IL_02F3: ldc.i4.1
  IL_02F4: add
  IL_02F5: stloc.s 9
  IL_02F7: ldloc.s 9
  IL_02F9: ldloc.s 10
  IL_02FB: ldlen
  IL_02FC: conv.i4
  IL_02FD: blt IL_0250
  IL_0302: ldarg.0
  IL_0303: ldfld 0x04000112  // <>c__DisplayClass67_0::info
  IL_0308: ldloc.0
  IL_0309: callvirt 0x0A000120  // ::get_Count
  IL_030E: brfalse.s IL_031D
  IL_0310: ldstr 0x70003EE4  // "   ·   "
  IL_0315: ldloc.0
  IL_0316: call 0x0A00007A  // System.String::Join
  IL_031B: br.s IL_0322
  IL_031D: ldstr 0x70003EF4  // "请在左侧选取 PNG 素材。"
  IL_0322: callvirt 0x0A00008D  // Avalonia.Controls.TextBlock::set_Text
  IL_0327: ret
.eh.fat 2 80 365 445 10 0
.end

.method 0x06000158 <>c__DisplayClass67_0::<Map>g__Write|5
.header 0x301b 4 0x1100004c
  IL_0000: ldarg.0
  IL_0001: call 0x06000157  // <>c__DisplayClass67_0::<Map>g__Preview|4
  IL_0006: ldarg.0
  IL_0007: ldfld 0x04000108  // <>c__DisplayClass67_0::p
  IL_000C: ldfld 0x0400004D  // RuinaModStudio.StageReview.MapPlan::Files
  IL_0011: ldc.i4.0
  IL_0012: ldelem.ref
  IL_0013: ldstr 0x7000015F  // ""
  IL_0018: call 0x0A00004A  // System.String::op_Equality
  IL_001D: brtrue.s IL_0038
  IL_001F: ldarg.0
  IL_0020: ldfld 0x04000108  // <>c__DisplayClass67_0::p
  IL_0025: ldfld 0x0400004D  // RuinaModStudio.StageReview.MapPlan::Files
  IL_002A: ldc.i4.1
  IL_002B: ldelem.ref
  IL_002C: ldstr 0x7000015F  // ""
  IL_0031: call 0x0A00004A  // System.String::op_Equality
  IL_0036: brfalse.s IL_0043
  IL_0038: ldstr 0x70003F12  // "背景和地面都需要 PNG。"
  IL_003D: newobj 0x0A000137  // System.Exception::.ctor
  IL_0042: throw
  IL_0043: ldarg.0
  IL_0044: ldfld 0x04000108  // <>c__DisplayClass67_0::p
  IL_0049: ldfld 0x0400004D  // RuinaModStudio.StageReview.MapPlan::Files
  IL_004E: ldc.i4.6
  IL_004F: call 0x2B000052  // System.Linq.Enumerable::Skip
  IL_0054: ldsfld 0x040000B9  // <>c::<>9__67_11
  IL_0059: dup
  IL_005A: brtrue.s IL_0073
  IL_005C: pop
  IL_005D: ldsfld 0x040000A9  // <>c::<>9
  IL_0062: ldftn 0x06000117  // <>c::<Map>b__67_11
  IL_0068: newobj 0x0A00006A  // ::.ctor
  IL_006D: dup
  IL_006E: stsfld 0x040000B9  // <>c::<>9__67_11
  IL_0073: call 0x2B000076  // System.Linq.Enumerable::Count
  IL_0078: stloc.0
  IL_0079: ldloc.0
  IL_007A: ldc.i4.1
  IL_007B: sub
  IL_007C: ldc.i4.1
  IL_007D: bgt.un.s IL_0083
  IL_007F: ldc.i4.1
  IL_0080: stloc.1
  IL_0081: br.s IL_0085
  IL_0083: ldc.i4.0
  IL_0084: stloc.1
  IL_0085: ldloc.1
  IL_0086: brfalse.s IL_0093
  IL_0088: ldstr 0x70003F2E  // "请指定三档音乐，也可全部留空。"
  IL_008D: newobj 0x0A000137  // System.Exception::.ctor
  IL_0092: throw
  IL_0093: ldc.i4.0
  IL_0094: stloc.2
  IL_0095: br IL_01CA
  IL_009A: ldarg.0
  IL_009B: ldfld 0x04000108  // <>c__DisplayClass67_0::p
  IL_00A0: ldfld 0x0400004D  // RuinaModStudio.StageReview.MapPlan::Files
  IL_00A5: ldloc.2
  IL_00A6: ldelem.ref
  IL_00A7: ldstr 0x7000015F  // ""
  IL_00AC: call 0x0A00004C  // System.String::op_Inequality
  IL_00B1: brfalse IL_01C6
  IL_00B6: ldarg.0
  IL_00B7: ldfld 0x04000108  // <>c__DisplayClass67_0::p
  IL_00BC: ldfld 0x0400004D  // RuinaModStudio.StageReview.MapPlan::Files
  IL_00C1: ldloc.2
  IL_00C2: ldelem.ref
  IL_00C3: newobj 0x0A000177  // System.IO.FileInfo::.ctor
  IL_00C8: stloc.3
  IL_00C9: ldloc.3
  IL_00CA: callvirt 0x0A000243  // System.IO.FileSystemInfo::get_Exists
  IL_00CF: brfalse.s IL_00E7
  IL_00D1: ldloc.3
  IL_00D2: callvirt 0x0A000178  // System.IO.FileInfo::get_Length
  IL_00D7: brfalse.s IL_00E7
  IL_00D9: ldloc.3
  IL_00DA: callvirt 0x0A000178  // System.IO.FileInfo::get_Length
  IL_00DF: ldc.i4 134217728
  IL_00E4: conv.i8
  IL_00E5: ble.s IL_00F2
  IL_00E7: ldstr 0x70003F4E  // "素材不存在或超过 128 MiB。"
  IL_00EC: newobj 0x0A000137  // System.Exception::.ctor
  IL_00F1: throw
  IL_00F2: ldloc.3
  IL_00F3: callvirt 0x0A000244  // System.IO.FileInfo::OpenRead
  IL_00F8: stloc.s 4
  IL_00FA: ldc.i4.s 12
  IL_00FC: newarr 0x010000D3  // System.Byte
  IL_0101: stloc.s 5
  IL_0103: ldloc.s 4
  IL_0105: ldloc.s 5
  IL_0107: call 0x0A000245  // ::op_Implicit
  IL_010C: callvirt 0x0A000246  // System.IO.Stream::ReadExactly
  IL_0111: ldloc.2
  IL_0112: ldc.i4.6
  IL_0113: blt.s IL_0163
  IL_0115: ldloc.3
  IL_0116: callvirt 0x0A000247  // System.IO.FileSystemInfo::get_Extension
  IL_011B: callvirt 0x0A000176  // System.String::ToLowerInvariant
  IL_0120: ldstr 0x70000EBF  // ".wav"
  IL_0125: call 0x0A00004C  // System.String::op_Inequality
  IL_012A: brtrue.s IL_0160
  IL_012C: call 0x0A000248  // System.Text.Encoding::get_ASCII
  IL_0131: ldloc.s 5
  IL_0133: ldc.i4.0
  IL_0134: ldc.i4.4
  IL_0135: callvirt 0x0A000249  // System.Text.Encoding::GetString
  IL_013A: ldstr 0x70003F72  // "RIFF"
  IL_013F: call 0x0A00004C  // System.String::op_Inequality
  IL_0144: brtrue.s IL_0160
  IL_0146: call 0x0A000248  // System.Text.Encoding::get_ASCII
  IL_014B: ldloc.s 5
  IL_014D: ldc.i4.8
  IL_014E: ldc.i4.4
  IL_014F: callvirt 0x0A000249  // System.Text.Encoding::GetString
  IL_0154: ldstr 0x70003F7C  // "WAVE"
  IL_0159: call 0x0A00004C  // System.String::op_Inequality
  IL_015E: br.s IL_019E
  IL_0160: ldc.i4.1
  IL_0161: br.s IL_019E
  IL_0163: ldloc.3
  IL_0164: callvirt 0x0A000247  // System.IO.FileSystemInfo::get_Extension
  IL_0169: callvirt 0x0A000176  // System.String::ToLowerInvariant
  IL_016E: ldstr 0x7000053D  // ".png"
  IL_0173: call 0x0A00004C  // System.String::op_Inequality
  IL_0178: brtrue.s IL_019D
  IL_017A: ldloc.s 5
  IL_017C: ldc.i4.8
  IL_017D: call 0x2B000077  // System.Linq.Enumerable::Take
  IL_0182: ldc.i4.8
  IL_0183: newarr 0x010000D3  // System.Byte
  IL_0188: dup
  IL_0189: ldtoken 0x0400007B  // <PrivateImplementationDetails>::4C4B6A3BE1314AB86138BEF4314DDE022E600960D8689A2C8F8631802D20DAB6
  IL_018E: call 0x0A000203  // System.Runtime.CompilerServices.RuntimeHelpers::InitializeArray
  IL_0193: call 0x2B000078  // System.Linq.Enumerable::SequenceEqual
  IL_0198: ldc.i4.0
  IL_0199: ceq
  IL_019B: br.s IL_019E
  IL_019D: ldc.i4.1
  IL_019E: brfalse.s IL_01B8
  IL_01A0: ldarg.0
  IL_01A1: ldfld 0x04000110  // <>c__DisplayClass67_0::titles
  IL_01A6: ldloc.2
  IL_01A7: ldelem.ref
  IL_01A8: ldstr 0x70003F86  // " 格式不正确。"
  IL_01AD: call 0x0A000088  // System.String::Concat
  IL_01B2: newobj 0x0A000137  // System.Exception::.ctor
  IL_01B7: throw
  IL_01B8: leave.s IL_01C6
  IL_01BA: ldloc.s 4
  IL_01BC: brfalse.s IL_01C5
  IL_01BE: ldloc.s 4
  IL_01C0: callvirt 0x0A000011  // System.IDisposable::Dispose
  IL_01C5: endfinally
  IL_01C6: ldloc.2
  IL_01C7: ldc.i4.1
  IL_01C8: add
  IL_01C9: stloc.2
  IL_01CA: ldloc.2
  IL_01CB: ldarg.0
  IL_01CC: ldfld 0x0400010A  // <>c__DisplayClass67_0::files
  IL_01D1: ldlen
  IL_01D2: conv.i4
  IL_01D3: blt IL_009A
  IL_01D8: ldarg.0
  IL_01D9: ldfld 0x0400010D  // <>c__DisplayClass67_0::<>4__this
  IL_01DE: ldarg.0
  IL_01DF: ldftn 0x06000159  // <>c__DisplayClass67_0::<Map>b__10
  IL_01E5: newobj 0x0A000239  // ::.ctor
  IL_01EA: call 0x06000042  // RuinaModStudio.StageReview.Forge::Export
  IL_01EF: pop
  IL_01F0: ret
.eh.small 2 250 192 442 12 0
.end

.method 0x06000159 <>c__DisplayClass67_0::<Map>b__10
.header 0x3013 7 0x1100004d
  IL_0000: ldarg.1
  IL_0001: ldstr 0x70001029  // "Resource"
  IL_0006: ldstr 0x700001A1  // "Stage"
  IL_000B: ldarg.0
  IL_000C: ldfld 0x04000108  // <>c__DisplayClass67_0::p
  IL_0011: ldfld 0x0400004C  // RuinaModStudio.StageReview.MapPlan::Name
  IL_0016: call 0x0A00014F  // System.IO.Path::Combine
  IL_001B: call 0x0A000161  // System.IO.Directory::CreateDirectory
  IL_0020: callvirt 0x0A00024B  // System.IO.FileSystemInfo::get_FullName
  IL_0025: stloc.0
  IL_0026: ldc.i4.0
  IL_0027: stloc.1
  IL_0028: br IL_00BF
  IL_002D: ldarg.0
  IL_002E: ldfld 0x04000108  // <>c__DisplayClass67_0::p
  IL_0033: ldfld 0x0400004D  // RuinaModStudio.StageReview.MapPlan::Files
  IL_0038: ldloc.1
  IL_0039: ldelem.ref
  IL_003A: ldstr 0x7000015F  // ""
  IL_003F: call 0x0A00004C  // System.String::op_Inequality
  IL_0044: brfalse.s IL_00BB
  IL_0046: ldloc.1
  IL_0047: ldc.i4.6
  IL_0048: blt.s IL_0090
  IL_004A: ldarg.1
  IL_004B: ldstr 0x70001029  // "Resource"
  IL_0050: ldstr 0x70003F96  // "CustomAudio"
  IL_0055: call 0x0A00016B  // System.IO.Path::Combine
  IL_005A: call 0x0A000161  // System.IO.Directory::CreateDirectory
  IL_005F: callvirt 0x0A00024B  // System.IO.FileSystemInfo::get_FullName
  IL_0064: ldarg.0
  IL_0065: ldfld 0x04000108  // <>c__DisplayClass67_0::p
  IL_006A: ldfld 0x0400004C  // RuinaModStudio.StageReview.MapPlan::Name
  IL_006F: ldstr 0x70000C4D  // "_"
  IL_0074: ldloc.1
  IL_0075: ldc.i4.5
  IL_0076: sub
  IL_0077: stloc.3
  IL_0078: ldloca.s 3
  IL_007A: call 0x0A00018F  // System.Int32::ToString
  IL_007F: ldstr 0x70000EBF  // ".wav"
  IL_0084: call 0x0A0000D0  // System.String::Concat
  IL_0089: call 0x0A00004D  // System.IO.Path::Combine
  IL_008E: br.s IL_00A7
  IL_0090: ldloc.0
  IL_0091: ldsfld 0x0400004F  // RuinaModStudio.StageReview.MapPlan::Layers
  IL_0096: ldloc.1
  IL_0097: ldelem.ref
  IL_0098: ldstr 0x7000053D  // ".png"
  IL_009D: call 0x0A000088  // System.String::Concat
  IL_00A2: call 0x0A00004D  // System.IO.Path::Combine
  IL_00A7: stloc.2
  IL_00A8: ldarg.0
  IL_00A9: ldfld 0x04000108  // <>c__DisplayClass67_0::p
  IL_00AE: ldfld 0x0400004D  // RuinaModStudio.StageReview.MapPlan::Files
  IL_00B3: ldloc.1
  IL_00B4: ldelem.ref
  IL_00B5: ldloc.2
  IL_00B6: call 0x0A00024C  // System.IO.File::Copy
  IL_00BB: ldloc.1
  IL_00BC: ldc.i4.1
  IL_00BD: add
  IL_00BE: stloc.1
  IL_00BF: ldloc.1
  IL_00C0: ldarg.0
  IL_00C1: ldfld 0x0400010A  // <>c__DisplayClass67_0::files
  IL_00C6: ldlen
  IL_00C7: conv.i4
  IL_00C8: blt IL_002D
  IL_00CD: ldarg.1
  IL_00CE: ldstr 0x70003FAE  // "Map.json"
  IL_00D3: call 0x0A00004D  // System.IO.Path::Combine
  IL_00D8: ldarg.0
  IL_00D9: ldfld 0x04000108  // <>c__DisplayClass67_0::p
  IL_00DE: ldfld 0x0400004C  // RuinaModStudio.StageReview.MapPlan::Name
  IL_00E3: ldarg.0
  IL_00E4: ldfld 0x04000108  // <>c__DisplayClass67_0::p
  IL_00E9: ldfld 0x0400004E  // RuinaModStudio.StageReview.MapPlan::Offsets
  IL_00EE: ldsfld 0x0400004F  // RuinaModStudio.StageReview.MapPlan::Layers
  IL_00F3: ldarg.0
  IL_00F4: ldfld 0x04000113  // <>c__DisplayClass67_0::<>9__12
  IL_00F9: dup
  IL_00FA: brtrue.s IL_0114
  IL_00FC: pop
  IL_00FD: ldarg.0
  IL_00FE: ldarg.0
  IL_00FF: ldftn 0x0600015A  // <>c__DisplayClass67_0::<Map>b__12
  IL_0105: newobj 0x0A00024D  // ::.ctor
  IL_010A: dup
  IL_010B: stloc.s 4
  IL_010D: stfld 0x04000113  // <>c__DisplayClass67_0::<>9__12
  IL_0112: ldloc.s 4
  IL_0114: call 0x2B000079  // System.Linq.Enumerable::Where
  IL_0119: call 0x2B00001C  // System.Linq.Enumerable::ToArray
  IL_011E: ldarg.0
  IL_011F: ldfld 0x04000108  // <>c__DisplayClass67_0::p
  IL_0124: ldfld 0x0400004D  // RuinaModStudio.StageReview.MapPlan::Files
  IL_0129: ldc.i4.6
  IL_012A: ldelem.ref
  IL_012B: ldstr 0x7000015F  // ""
  IL_0130: call 0x0A00004C  // System.String::op_Inequality
  IL_0135: newobj 0x0A00024F  // ::.ctor
  IL_013A: ldsfld 0x0400002A  // RuinaModStudio.StageReview.Forge::Json
  IL_013F: call 0x2B00007A  // System.Text.Json.JsonSerializer::Serialize
  IL_0144: call 0x0A000165  // System.IO.File::WriteAllText
  IL_0149: ldarg.1
  IL_014A: ldarg.0
  IL_014B: ldfld 0x04000108  // <>c__DisplayClass67_0::p
  IL_0150: ldfld 0x0400004C  // RuinaModStudio.StageReview.MapPlan::Name
  IL_0155: ldarg.0
  IL_0156: ldfld 0x04000108  // <>c__DisplayClass67_0::p
  IL_015B: ldarg.0
  IL_015C: ldfld 0x0400010D  // <>c__DisplayClass67_0::<>4__this
  IL_0161: call 0x06000051  // RuinaModStudio.StageReview.Forge::Package
  IL_0166: callvirt 0x0600009B  // RuinaModStudio.StageReview.MapPlan::Code
  IL_016B: ldstr 0x70003FC0  // "在制作副本中合并 Resource，先检查重名。编译时引用游戏程序集和 CustomMapUtility.dll，运行时需要兼容的 CustomMapUtility 及其资源依赖。新建脚本名为 "
  IL_0170: ldarg.0
  IL_0171: ldfld 0x04000108  // <>c__DisplayClass67_0::p
  IL_0176: ldfld 0x0400004C  // RuinaModStudio.StageReview.MapPlan::Name
  IL_017B: ldstr 0x70004085  // "_Stage 的被动，仅给本波一名敌方核心挂载，用于开幕切换。Map.json 仅供核对。"
  IL_0180: call 0x0A000119  // System.String::Concat
  IL_0185: call 0x06000052  // RuinaModStudio.StageReview.Forge::Source
  IL_018A: ret
.end

.method 0x0600015A <>c__DisplayClass67_0::<Map>b__12
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04000108  // <>c__DisplayClass67_0::p
  IL_0006: ldfld 0x0400004D  // RuinaModStudio.StageReview.MapPlan::Files
  IL_000B: ldarg.2
  IL_000C: ldelem.ref
  IL_000D: ldstr 0x7000015F  // ""
  IL_0012: call 0x0A00004C  // System.String::op_Inequality
  IL_0017: ret
.end

.method 0x0600015B <>c__DisplayClass67_0::<Map>b__6
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x06000156  // <>c__DisplayClass67_0::<Map>g__Read|3
  IL_0006: ldarg.0
  IL_0007: ldfld 0x0400010D  // <>c__DisplayClass67_0::<>4__this
  IL_000C: ldarg.0
  IL_000D: ldfld 0x04000108  // <>c__DisplayClass67_0::p
  IL_0012: call 0x2B00007B  // RuinaModStudio.StageReview.Forge::Save
  IL_0017: ret
.end

.method 0x0600015C <>c__DisplayClass67_0::<Map>b__7
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x0400010D  // <>c__DisplayClass67_0::<>4__this
  IL_0006: ldarg.0
  IL_0007: ldftn 0x06000157  // <>c__DisplayClass67_0::<Map>g__Preview|4
  IL_000D: newobj 0x0A000151  // System.Action::.ctor
  IL_0012: call 0x06000038  // RuinaModStudio.StageReview.Forge::Safe
  IL_0017: ret
.end

.method 0x0600015D <>c__DisplayClass67_0::<Map>b__8
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x0400010D  // <>c__DisplayClass67_0::<>4__this
  IL_0006: ldarg.0
  IL_0007: ldftn 0x06000157  // <>c__DisplayClass67_0::<Map>g__Preview|4
  IL_000D: newobj 0x0A000151  // System.Action::.ctor
  IL_0012: call 0x06000038  // RuinaModStudio.StageReview.Forge::Safe
  IL_0017: ret
.end

.method 0x0600015E <>c__DisplayClass67_0::<Map>b__14
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x0400010D  // <>c__DisplayClass67_0::<>4__this
  IL_0006: ldarg.0
  IL_0007: ldftn 0x06000157  // <>c__DisplayClass67_0::<Map>g__Preview|4
  IL_000D: newobj 0x0A000151  // System.Action::.ctor
  IL_0012: call 0x06000038  // RuinaModStudio.StageReview.Forge::Safe
  IL_0017: ret
.end

.method 0x0600015F <>c__DisplayClass67_1::.ctor
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x0A00001A  // System.Object::.ctor
  IL_0006: ret
.end

.method 0x06000160 <>c__DisplayClass67_1::<Map>b__13
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04000116  // <>c__DisplayClass67_1::CS$<>8__locals1
  IL_0006: ldfld 0x0400010D  // <>c__DisplayClass67_0::<>4__this
  IL_000B: ldarg.0
  IL_000C: ldfld 0x04000115  // <>c__DisplayClass67_1::box
  IL_0011: call 0x06000031  // RuinaModStudio.StageReview.Forge::Value
  IL_0016: call 0x06000048  // RuinaModStudio.StageReview.Forge::Listen
  IL_001B: ret
.end

.method 0x06000161 <>c__DisplayClass71_0::.ctor
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x0A00001A  // System.Object::.ctor
  IL_0006: ret
.end

.method 0x06000162 <>c__DisplayClass71_0::<Rounds>g__Add|1
.header 0x3013 11 0x1100004e
  IL_0000: newobj 0x0600016B  // <>c__DisplayClass71_2::.ctor
  IL_0005: stloc.0
  IL_0006: ldloc.0
  IL_0007: ldarg.0
  IL_0008: stfld 0x0400013E  // <>c__DisplayClass71_2::CS$<>8__locals2
  IL_000D: ldarg.0
  IL_000E: ldfld 0x0400011E  // <>c__DisplayClass71_0::rows
  IL_0013: callvirt 0x0A000250  // ::get_Count
  IL_0018: ldc.i4.s 60
  IL_001A: blt.s IL_0027
  IL_001C: ldstr 0x700040E1  // "场景最多 60 幕。"
  IL_0021: newobj 0x0A000137  // System.Exception::.ctor
  IL_0026: throw
  IL_0027: call 0x2B000025  // System.Array::Empty
  IL_002C: call 0x0600002D  // RuinaModStudio.StageReview.Forge::Row
  IL_0031: stloc.1
  IL_0032: ldloc.0
  IL_0033: ldloc.1
  IL_0034: ldstr 0x700040F7  // "总费用"
  IL_0039: ldarg.1
  IL_003A: callvirt 0x060000A1  // RuinaModStudio.StageReview.Turn::get_Cost
  IL_003F: call 0x06000063  // RuinaModStudio.StageReview.Forge::<Rounds>g__NumBox|71_0
  IL_0044: stfld 0x04000135  // <>c__DisplayClass71_2::cost
  IL_0049: ldloc.0
  IL_004A: ldloc.1
  IL_004B: ldstr 0x700040FF  // "用牌数"
  IL_0050: ldarg.1
  IL_0051: callvirt 0x060000A3  // RuinaModStudio.StageReview.Turn::get_Use
  IL_0056: call 0x06000063  // RuinaModStudio.StageReview.Forge::<Rounds>g__NumBox|71_0
  IL_005B: stfld 0x04000136  // <>c__DisplayClass71_2::use
  IL_0060: ldloc.0
  IL_0061: ldloc.1
  IL_0062: ldstr 0x70004107  // "命中数"
  IL_0067: ldarg.1
  IL_0068: callvirt 0x060000AD  // RuinaModStudio.StageReview.Turn::get_Hits
  IL_006D: call 0x06000063  // RuinaModStudio.StageReview.Forge::<Rounds>g__NumBox|71_0
  IL_0072: stfld 0x0400013B  // <>c__DisplayClass71_2::hits
  IL_0077: ldloc.0
  IL_0078: ldloc.1
  IL_0079: ldstr 0x7000410F  // "额外抽"
  IL_007E: ldarg.1
  IL_007F: callvirt 0x060000A5  // RuinaModStudio.StageReview.Turn::get_Draw
  IL_0084: call 0x06000063  // RuinaModStudio.StageReview.Forge::<Rounds>g__NumBox|71_0
  IL_0089: stfld 0x04000137  // <>c__DisplayClass71_2::dr
  IL_008E: ldloc.0
  IL_008F: ldloc.1
  IL_0090: ldstr 0x70004117  // "额外回光"
  IL_0095: ldarg.1
  IL_0096: callvirt 0x060000A7  // RuinaModStudio.StageReview.Turn::get_Light
  IL_009B: call 0x06000063  // RuinaModStudio.StageReview.Forge::<Rounds>g__NumBox|71_0
  IL_00A0: stfld 0x04000138  // <>c__DisplayClass71_2::gain
  IL_00A5: ldloc.0
  IL_00A6: ldloc.1
  IL_00A7: ldstr 0x70004121  // "受伤"
  IL_00AC: ldarg.1
  IL_00AD: callvirt 0x060000A9  // RuinaModStudio.StageReview.Turn::get_Damage
  IL_00B2: call 0x06000063  // RuinaModStudio.StageReview.Forge::<Rounds>g__NumBox|71_0
  IL_00B7: stfld 0x04000139  // <>c__DisplayClass71_2::dm
  IL_00BC: ldloc.0
  IL_00BD: ldloc.1
  IL_00BE: ldstr 0x700014E3  // "状态±"
  IL_00C3: ldarg.1
  IL_00C4: callvirt 0x060000AB  // RuinaModStudio.StageReview.Turn::get_Mark
  IL_00C9: call 0x06000063  // RuinaModStudio.StageReview.Forge::<Rounds>g__NumBox|71_0
  IL_00CE: stfld 0x0400013A  // <>c__DisplayClass71_2::st
  IL_00D3: ldloc.0
  IL_00D4: ldloc.0
  IL_00D5: ldftn 0x0600016C  // <>c__DisplayClass71_2::<Rounds>b__10
  IL_00DB: newobj 0x0A000251  // ::.ctor
  IL_00E0: stfld 0x0400013C  // <>c__DisplayClass71_2::read
  IL_00E5: ldarg.0
  IL_00E6: ldfld 0x0400011E  // <>c__DisplayClass71_0::rows
  IL_00EB: ldloc.0
  IL_00EC: ldfld 0x0400013C  // <>c__DisplayClass71_2::read
  IL_00F1: callvirt 0x0A000252  // ::Add
  IL_00F6: ldstr 0x7000207A  // "第 "
  IL_00FB: ldarg.0
  IL_00FC: ldfld 0x0400011E  // <>c__DisplayClass71_0::rows
  IL_0101: callvirt 0x0A000250  // ::get_Count
  IL_0106: stloc.3
  IL_0107: ldloca.s 3
  IL_0109: call 0x0A00018F  // System.Int32::ToString
  IL_010E: ldstr 0x70004127  // " 幕"
  IL_0113: call 0x0A000119  // System.String::Concat
  IL_0118: ldc.r8 0x1.0000000000000p+4
  IL_0121: ldstr 0x70000D53  // "#FFD499"
  IL_0126: call 0x0600002B  // RuinaModStudio.StageReview.Forge::Label
  IL_012B: stloc.2
  IL_012C: ldloc.0
  IL_012D: ldc.i4.2
  IL_012E: newarr 0x01000038  // Avalonia.Controls.Control
  IL_0133: dup
  IL_0134: ldc.i4.0
  IL_0135: ldloc.2
  IL_0136: stelem.ref
  IL_0137: dup
  IL_0138: ldc.i4.1
  IL_0139: ldloc.1
  IL_013A: stelem.ref
  IL_013B: call 0x0600002E  // RuinaModStudio.StageReview.Forge::Card
  IL_0140: stfld 0x0400013D  // <>c__DisplayClass71_2::card
  IL_0145: ldloc.0
  IL_0146: ldfld 0x0400013D  // <>c__DisplayClass71_2::card
  IL_014B: callvirt 0x0A000231  // Avalonia.Controls.Decorator::get_Child
  IL_0150: castclass 0x01000049  // Avalonia.Controls.StackPanel
  IL_0155: ldc.i4.1
  IL_0156: newarr 0x01000038  // Avalonia.Controls.Control
  IL_015B: dup
  IL_015C: ldc.i4.0
  IL_015D: ldc.i4.2
  IL_015E: newarr 0x01000038  // Avalonia.Controls.Control
  IL_0163: dup
  IL_0164: ldc.i4.0
  IL_0165: ldarg.0
  IL_0166: ldfld 0x0400011D  // <>c__DisplayClass71_0::<>4__this
  IL_016B: ldstr 0x7000412D  // "复制到末尾"
  IL_0170: ldloc.0
  IL_0171: ldftn 0x0600016D  // <>c__DisplayClass71_2::<Rounds>b__11
  IL_0177: newobj 0x0A000151  // System.Action::.ctor
  IL_017C: ldnull
  IL_017D: call 0x06000039  // RuinaModStudio.StageReview.Forge::Btn
  IL_0182: stelem.ref
  IL_0183: dup
  IL_0184: ldc.i4.1
  IL_0185: ldarg.0
  IL_0186: ldfld 0x0400011D  // <>c__DisplayClass71_0::<>4__this
  IL_018B: ldstr 0x70004139  // "删除此幕"
  IL_0190: ldloc.0
  IL_0191: ldftn 0x0600016E  // <>c__DisplayClass71_2::<Rounds>b__12
  IL_0197: newobj 0x0A000151  // System.Action::.ctor
  IL_019C: ldnull
  IL_019D: call 0x06000039  // RuinaModStudio.StageReview.Forge::Btn
  IL_01A2: stelem.ref
  IL_01A3: call 0x0600002D  // RuinaModStudio.StageReview.Forge::Row
  IL_01A8: stelem.ref
  IL_01A9: call 0x06000036  // RuinaModStudio.StageReview.Forge::Put
  IL_01AE: ldarg.0
  IL_01AF: ldfld 0x0400011F  // <>c__DisplayClass71_0::list
  IL_01B4: ldc.i4.1
  IL_01B5: newarr 0x01000038  // Avalonia.Controls.Control
  IL_01BA: dup
  IL_01BB: ldc.i4.0
  IL_01BC: ldloc.0
  IL_01BD: ldfld 0x0400013D  // <>c__DisplayClass71_2::card
  IL_01C2: stelem.ref
  IL_01C3: call 0x06000036  // RuinaModStudio.StageReview.Forge::Put
  IL_01C8: ret
.end

.method 0x06000163 <>c__DisplayClass71_0::<Rounds>g__Read|2
.header 0x3013 4 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04000120  // <>c__DisplayClass71_0::s
  IL_0006: ldarg.0
  IL_0007: ldfld 0x04000121  // <>c__DisplayClass71_0::l
  IL_000C: ldc.i4.0
  IL_000D: ldc.i4 9999
  IL_0012: call 0x06000032  // RuinaModStudio.StageReview.Forge::Num
  IL_0017: stfld 0x04000057  // RuinaModStudio.StageReview.Scenario::Light
  IL_001C: ldarg.0
  IL_001D: ldfld 0x04000120  // <>c__DisplayClass71_0::s
  IL_0022: ldarg.0
  IL_0023: ldfld 0x04000122  // <>c__DisplayClass71_0::ml
  IL_0028: ldc.i4.1
  IL_0029: ldc.i4 9999
  IL_002E: call 0x06000032  // RuinaModStudio.StageReview.Forge::Num
  IL_0033: stfld 0x04000058  // RuinaModStudio.StageReview.Scenario::MaxLight
  IL_0038: ldarg.0
  IL_0039: ldfld 0x04000120  // <>c__DisplayClass71_0::s
  IL_003E: ldarg.0
  IL_003F: ldfld 0x04000123  // <>c__DisplayClass71_0::h
  IL_0044: ldc.i4.0
  IL_0045: ldc.i4 9999
  IL_004A: call 0x06000032  // RuinaModStudio.StageReview.Forge::Num
  IL_004F: stfld 0x04000059  // RuinaModStudio.StageReview.Scenario::Hand
  IL_0054: ldarg.0
  IL_0055: ldfld 0x04000120  // <>c__DisplayClass71_0::s
  IL_005A: ldarg.0
  IL_005B: ldfld 0x04000124  // <>c__DisplayClass71_0::mh
  IL_0060: ldc.i4.1
  IL_0061: ldc.i4 9999
  IL_0066: call 0x06000032  // RuinaModStudio.StageReview.Forge::Num
  IL_006B: stfld 0x0400005A  // RuinaModStudio.StageReview.Scenario::MaxHand
  IL_0070: ldarg.0
  IL_0071: ldfld 0x04000120  // <>c__DisplayClass71_0::s
  IL_0076: ldarg.0
  IL_0077: ldfld 0x04000125  // <>c__DisplayClass71_0::deck
  IL_007C: ldc.i4.1
  IL_007D: ldc.i4 9999
  IL_0082: call 0x06000032  // RuinaModStudio.StageReview.Forge::Num
  IL_0087: stfld 0x0400005B  // RuinaModStudio.StageReview.Scenario::Deck
  IL_008C: ldarg.0
  IL_008D: ldfld 0x04000120  // <>c__DisplayClass71_0::s
  IL_0092: ldarg.0
  IL_0093: ldfld 0x04000126  // <>c__DisplayClass71_0::hp
  IL_0098: ldc.i4.1
  IL_0099: ldc.i4 9999
  IL_009E: call 0x06000032  // RuinaModStudio.StageReview.Forge::Num
  IL_00A3: stfld 0x0400005C  // RuinaModStudio.StageReview.Scenario::HP
  IL_00A8: ldarg.0
  IL_00A9: ldfld 0x04000120  // <>c__DisplayClass71_0::s
  IL_00AE: ldarg.0
  IL_00AF: ldfld 0x04000127  // <>c__DisplayClass71_0::maxhp
  IL_00B4: ldc.i4.1
  IL_00B5: ldc.i4 9999
  IL_00BA: call 0x06000032  // RuinaModStudio.StageReview.Forge::Num
  IL_00BF: stfld 0x0400005D  // RuinaModStudio.StageReview.Scenario::MaxHP
  IL_00C4: ldarg.0
  IL_00C5: ldfld 0x04000120  // <>c__DisplayClass71_0::s
  IL_00CA: ldarg.0
  IL_00CB: ldfld 0x04000128  // <>c__DisplayClass71_0::mark
  IL_00D0: ldc.i4.0
  IL_00D1: ldc.i4 9999
  IL_00D6: call 0x06000032  // RuinaModStudio.StageReview.Forge::Num
  IL_00DB: stfld 0x0400005E  // RuinaModStudio.StageReview.Scenario::Mark
  IL_00E0: ldarg.0
  IL_00E1: ldfld 0x04000120  // <>c__DisplayClass71_0::s
  IL_00E6: ldarg.0
  IL_00E7: ldfld 0x04000129  // <>c__DisplayClass71_0::cap
  IL_00EC: ldc.i4.1
  IL_00ED: ldc.i4 9999
  IL_00F2: call 0x06000032  // RuinaModStudio.StageReview.Forge::Num
  IL_00F7: stfld 0x0400005F  // RuinaModStudio.StageReview.Scenario::MaxMark
  IL_00FC: ldarg.0
  IL_00FD: ldfld 0x04000120  // <>c__DisplayClass71_0::s
  IL_0102: ldarg.0
  IL_0103: ldfld 0x0400012A  // <>c__DisplayClass71_0::state
  IL_0108: call 0x06000031  // RuinaModStudio.StageReview.Forge::Value
  IL_010D: stfld 0x0400006B  // RuinaModStudio.StageReview.Scenario::Status
  IL_0112: ldarg.0
  IL_0113: ldfld 0x04000120  // <>c__DisplayClass71_0::s
  IL_0118: ldarg.0
  IL_0119: ldfld 0x0400012B  // <>c__DisplayClass71_0::period
  IL_011E: ldc.i4.1
  IL_011F: ldc.i4 9999
  IL_0124: call 0x06000032  // RuinaModStudio.StageReview.Forge::Num
  IL_0129: stfld 0x04000060  // RuinaModStudio.StageReview.Scenario::Every
  IL_012E: ldarg.0
  IL_012F: ldfld 0x04000120  // <>c__DisplayClass71_0::s
  IL_0134: ldarg.0
  IL_0135: ldfld 0x0400011B  // <>c__DisplayClass71_0::th
  IL_013A: ldc.i4.0
  IL_013B: ldc.i4.s 100
  IL_013D: call 0x06000032  // RuinaModStudio.StageReview.Forge::Num
  IL_0142: stfld 0x04000062  // RuinaModStudio.StageReview.Scenario::Threshold
  IL_0147: ldarg.0
  IL_0148: ldfld 0x04000120  // <>c__DisplayClass71_0::s
  IL_014D: ldarg.0
  IL_014E: ldfld 0x0400011C  // <>c__DisplayClass71_0::limit
  IL_0153: ldc.i4.0
  IL_0154: ldc.i4 9999
  IL_0159: call 0x06000032  // RuinaModStudio.StageReview.Forge::Num
  IL_015E: stfld 0x04000061  // RuinaModStudio.StageReview.Scenario::Limit
  IL_0163: ldarg.0
  IL_0164: ldfld 0x04000120  // <>c__DisplayClass71_0::s
  IL_0169: ldarg.0
  IL_016A: ldfld 0x0400012C  // <>c__DisplayClass71_0::when
  IL_016F: callvirt 0x0A0000F3  // Avalonia.Controls.Primitives.SelectingItemsControl::get_SelectedIndex
  IL_0174: stfld 0x04000068  // RuinaModStudio.StageReview.Scenario::Condition
  IL_0179: ldarg.0
  IL_017A: ldfld 0x04000120  // <>c__DisplayClass71_0::s
  IL_017F: ldarg.0
  IL_0180: ldfld 0x0400012D  // <>c__DisplayClass71_0::draw
  IL_0185: ldc.i4.0
  IL_0186: ldc.i4.s 99
  IL_0188: call 0x06000032  // RuinaModStudio.StageReview.Forge::Num
  IL_018D: stfld 0x04000069  // RuinaModStudio.StageReview.Scenario::StartDraw
  IL_0192: ldarg.0
  IL_0193: ldfld 0x04000120  // <>c__DisplayClass71_0::s
  IL_0198: ldarg.0
  IL_0199: ldfld 0x0400012E  // <>c__DisplayClass71_0::recovery
  IL_019E: ldc.i4.0
  IL_019F: ldc.i4 9999
  IL_01A4: call 0x06000032  // RuinaModStudio.StageReview.Forge::Num
  IL_01A9: stfld 0x0400006A  // RuinaModStudio.StageReview.Scenario::Recovery
  IL_01AE: ldarg.0
  IL_01AF: ldfld 0x04000120  // <>c__DisplayClass71_0::s
  IL_01B4: ldarg.0
  IL_01B5: ldfld 0x04000117  // <>c__DisplayClass71_0::eg
  IL_01BA: ldc.i4.0
  IL_01BB: ldc.i4 9999
  IL_01C0: call 0x06000032  // RuinaModStudio.StageReview.Forge::Num
  IL_01C5: stfld 0x04000063  // RuinaModStudio.StageReview.Scenario::Gain
  IL_01CA: ldarg.0
  IL_01CB: ldfld 0x04000120  // <>c__DisplayClass71_0::s
  IL_01D0: ldarg.0
  IL_01D1: ldfld 0x04000118  // <>c__DisplayClass71_0::ed
  IL_01D6: ldc.i4.0
  IL_01D7: ldc.i4.s 99
  IL_01D9: call 0x06000032  // RuinaModStudio.StageReview.Forge::Num
  IL_01DE: stfld 0x04000064  // RuinaModStudio.StageReview.Scenario::Draw
  IL_01E3: ldarg.0
  IL_01E4: ldfld 0x04000120  // <>c__DisplayClass71_0::s
  IL_01E9: ldarg.0
  IL_01EA: ldfld 0x04000119  // <>c__DisplayClass71_0::eh
  IL_01EF: ldc.i4.0
  IL_01F0: ldc.i4 9999
  IL_01F5: call 0x06000032  // RuinaModStudio.StageReview.Forge::Num
  IL_01FA: stfld 0x04000065  // RuinaModStudio.StageReview.Scenario::Heal
  IL_01FF: ldarg.0
  IL_0200: ldfld 0x04000120  // <>c__DisplayClass71_0::s
  IL_0205: ldarg.0
  IL_0206: ldfld 0x0400012F  // <>c__DisplayClass71_0::em
  IL_020B: ldc.i4 -999
  IL_0210: ldc.i4 999
  IL_0215: call 0x06000032  // RuinaModStudio.StageReview.Forge::Num
  IL_021A: stfld 0x04000066  // RuinaModStudio.StageReview.Scenario::Stack
  IL_021F: ldarg.0
  IL_0220: ldfld 0x04000120  // <>c__DisplayClass71_0::s
  IL_0225: ldarg.0
  IL_0226: ldfld 0x0400011A  // <>c__DisplayClass71_0::es
  IL_022B: ldc.i4 -999
  IL_0230: ldc.i4 999
  IL_0235: call 0x06000032  // RuinaModStudio.StageReview.Forge::Num
  IL_023A: stfld 0x04000067  // RuinaModStudio.StageReview.Scenario::Strength
  IL_023F: ldarg.0
  IL_0240: ldfld 0x04000120  // <>c__DisplayClass71_0::s
  IL_0245: ldarg.0
  IL_0246: ldfld 0x0400011E  // <>c__DisplayClass71_0::rows
  IL_024B: ldsfld 0x040000BB  // <>c::<>9__71_13
  IL_0250: dup
  IL_0251: brtrue.s IL_026A
  IL_0253: pop
  IL_0254: ldsfld 0x040000A9  // <>c::<>9
  IL_0259: ldftn 0x06000119  // <>c::<Rounds>b__71_13
  IL_025F: newobj 0x0A000253  // ::.ctor
  IL_0264: dup
  IL_0265: stsfld 0x040000BB  // <>c::<>9__71_13
  IL_026A: call 0x2B00007C  // System.Linq.Enumerable::Select
  IL_026F: call 0x2B00007D  // System.Linq.Enumerable::ToArray
  IL_0274: stfld 0x0400006C  // RuinaModStudio.StageReview.Scenario::Turns
  IL_0279: ret
.end

.method 0x06000164 <>c__DisplayClass71_0::<Rounds>g__Run|3
.header 0x301b 10 0x1100004f
  IL_0000: ldarg.0
  IL_0001: call 0x06000163  // <>c__DisplayClass71_0::<Rounds>g__Read|2
  IL_0006: ldarg.0
  IL_0007: ldfld 0x04000130  // <>c__DisplayClass71_0::output
  IL_000C: callvirt 0x0A000031  // Avalonia.Controls.Panel::get_Children
  IL_0011: callvirt 0x0A0000EA  // ::Clear
  IL_0016: ldarg.0
  IL_0017: ldfld 0x04000120  // <>c__DisplayClass71_0::s
  IL_001C: callvirt 0x060000B9  // RuinaModStudio.StageReview.Scenario::Replay
  IL_0021: callvirt 0x0A000016  // ::GetEnumerator
  IL_0026: stloc.0
  IL_0027: br.s IL_0066
  IL_0029: ldloc.0
  IL_002A: callvirt 0x0A000013  // ::get_Current
  IL_002F: stloc.1
  IL_0030: ldarg.0
  IL_0031: ldfld 0x04000130  // <>c__DisplayClass71_0::output
  IL_0036: ldc.i4.1
  IL_0037: newarr 0x01000038  // Avalonia.Controls.Control
  IL_003C: dup
  IL_003D: ldc.i4.0
  IL_003E: ldc.i4.1
  IL_003F: newarr 0x01000038  // Avalonia.Controls.Control
  IL_0044: dup
  IL_0045: ldc.i4.0
  IL_0046: ldloc.1
  IL_0047: ldc.r8 0x1.c000000000000p+3
  IL_0050: ldstr 0x70000BEB  // "#D5D8E3"
  IL_0055: call 0x0600002B  // RuinaModStudio.StageReview.Forge::Label
  IL_005A: stelem.ref
  IL_005B: call 0x0600002E  // RuinaModStudio.StageReview.Forge::Card
  IL_0060: stelem.ref
  IL_0061: call 0x06000036  // RuinaModStudio.StageReview.Forge::Put
  IL_0066: ldloc.0
  IL_0067: callvirt 0x0A000012  // System.Collections.IEnumerator::MoveNext
  IL_006C: brtrue.s IL_0029
  IL_006E: leave.s IL_007A
  IL_0070: ldloc.0
  IL_0071: brfalse.s IL_0079
  IL_0073: ldloc.0
  IL_0074: callvirt 0x0A000011  // System.IDisposable::Dispose
  IL_0079: endfinally
  IL_007A: ldarg.0
  IL_007B: ldfld 0x0400011D  // <>c__DisplayClass71_0::<>4__this
  IL_0080: ldfld 0x0400001F  // RuinaModStudio.StageReview.Forge::status
  IL_0085: ldstr 0x70004143  // "已重算。资源不足会跳过本幕整组出牌，受伤照常结算。"
  IL_008A: callvirt 0x0A00008D  // Avalonia.Controls.TextBlock::set_Text
  IL_008F: ret
.eh.small 2 39 73 112 10 0
.end

.method 0x06000165 <>c__DisplayClass71_0::<Rounds>b__4
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x06000163  // <>c__DisplayClass71_0::<Rounds>g__Read|2
  IL_0006: ldarg.0
  IL_0007: ldfld 0x04000120  // <>c__DisplayClass71_0::s
  IL_000C: callvirt 0x060000B9  // RuinaModStudio.StageReview.Scenario::Replay
  IL_0011: call 0x2B000059  // System.Linq.Enumerable::First
  IL_0016: pop
  IL_0017: ldarg.0
  IL_0018: ldfld 0x0400011D  // <>c__DisplayClass71_0::<>4__this
  IL_001D: ldarg.0
  IL_001E: ldfld 0x04000120  // <>c__DisplayClass71_0::s
  IL_0023: call 0x2B00007E  // RuinaModStudio.StageReview.Forge::Save
  IL_0028: ret
.end

.method 0x06000166 <>c__DisplayClass71_0::<Rounds>b__5
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldc.i4.1
  IL_0002: ldc.i4.1
  IL_0003: ldc.i4.0
  IL_0004: ldc.i4.0
  IL_0005: ldc.i4.0
  IL_0006: ldc.i4.0
  IL_0007: ldc.i4.1
  IL_0008: newobj 0x0600009F  // RuinaModStudio.StageReview.Turn::.ctor
  IL_000D: call 0x06000162  // <>c__DisplayClass71_0::<Rounds>g__Add|1
  IL_0012: ret
.end

.method 0x06000167 <>c__DisplayClass71_0::<Rounds>b__6
.header 0x3013 4 0x11000050
  IL_0000: ldarg.0
  IL_0001: call 0x06000164  // <>c__DisplayClass71_0::<Rounds>g__Run|3
  IL_0006: ldarg.0
  IL_0007: ldfld 0x0400011D  // <>c__DisplayClass71_0::<>4__this
  IL_000C: ldarg.0
  IL_000D: ldfld 0x04000131  // <>c__DisplayClass71_0::<>9__14
  IL_0012: dup
  IL_0013: brtrue.s IL_002B
  IL_0015: pop
  IL_0016: ldarg.0
  IL_0017: ldarg.0
  IL_0018: ldftn 0x06000168  // <>c__DisplayClass71_0::<Rounds>b__14
  IL_001E: newobj 0x0A000239  // ::.ctor
  IL_0023: dup
  IL_0024: stloc.0
  IL_0025: stfld 0x04000131  // <>c__DisplayClass71_0::<>9__14
  IL_002A: ldloc.0
  IL_002B: call 0x06000042  // RuinaModStudio.StageReview.Forge::Export
  IL_0030: pop
  IL_0031: ret
.end

.method 0x06000168 <>c__DisplayClass71_0::<Rounds>b__14
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: ldstr 0x70004177  // "逐幕日志.txt"
  IL_0006: call 0x0A00004D  // System.IO.Path::Combine
  IL_000B: ldarg.0
  IL_000C: ldfld 0x04000120  // <>c__DisplayClass71_0::s
  IL_0011: callvirt 0x060000B9  // RuinaModStudio.StageReview.Scenario::Replay
  IL_0016: call 0x0A000254  // System.IO.File::WriteAllLines
  IL_001B: ret
.end

.method 0x06000169 <>c__DisplayClass71_1::.ctor
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x0A00001A  // System.Object::.ctor
  IL_0006: ret
.end

.method 0x0600016A <>c__DisplayClass71_1::<Rounds>b__9
.header 0x3013 5 0x11000051
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04000132  // <>c__DisplayClass71_1::rules
  IL_0006: ldarg.0
  IL_0007: ldfld 0x04000133  // <>c__DisplayClass71_1::select
  IL_000C: callvirt 0x0A0000F3  // Avalonia.Controls.Primitives.SelectingItemsControl::get_SelectedIndex
  IL_0011: ldelem.ref
  IL_0012: stloc.0
  IL_0013: ldc.i4.6
  IL_0014: newarr 0x1B000078
  IL_0019: dup
  IL_001A: ldc.i4.0
  IL_001B: ldarg.0
  IL_001C: ldfld 0x04000134  // <>c__DisplayClass71_1::CS$<>8__locals1
  IL_0021: ldfld 0x04000117  // <>c__DisplayClass71_0::eg
  IL_0026: ldstr 0x70004189  // "Light"
  IL_002B: newobj 0x0A000255  // ::.ctor
  IL_0030: stelem 0x1B000078
  IL_0035: dup
  IL_0036: ldc.i4.1
  IL_0037: ldarg.0
  IL_0038: ldfld 0x04000134  // <>c__DisplayClass71_1::CS$<>8__locals1
  IL_003D: ldfld 0x04000118  // <>c__DisplayClass71_0::ed
  IL_0042: ldstr 0x70004195  // "Draw"
  IL_0047: newobj 0x0A000255  // ::.ctor
  IL_004C: stelem 0x1B000078
  IL_0051: dup
  IL_0052: ldc.i4.2
  IL_0053: ldarg.0
  IL_0054: ldfld 0x04000134  // <>c__DisplayClass71_1::CS$<>8__locals1
  IL_0059: ldfld 0x04000119  // <>c__DisplayClass71_0::eh
  IL_005E: ldstr 0x7000419F  // "Heal"
  IL_0063: newobj 0x0A000255  // ::.ctor
  IL_0068: stelem 0x1B000078
  IL_006D: dup
  IL_006E: ldc.i4.3
  IL_006F: ldarg.0
  IL_0070: ldfld 0x04000134  // <>c__DisplayClass71_1::CS$<>8__locals1
  IL_0075: ldfld 0x0400011A  // <>c__DisplayClass71_0::es
  IL_007A: ldstr 0x700041A9  // "Strength"
  IL_007F: newobj 0x0A000255  // ::.ctor
  IL_0084: stelem 0x1B000078
  IL_0089: dup
  IL_008A: ldc.i4.4
  IL_008B: ldarg.0
  IL_008C: ldfld 0x04000134  // <>c__DisplayClass71_1::CS$<>8__locals1
  IL_0091: ldfld 0x0400011B  // <>c__DisplayClass71_0::th
  IL_0096: ldstr 0x700041BB  // "HpBelow"
  IL_009B: newobj 0x0A000255  // ::.ctor
  IL_00A0: stelem 0x1B000078
  IL_00A5: dup
  IL_00A6: ldc.i4.5
  IL_00A7: ldarg.0
  IL_00A8: ldfld 0x04000134  // <>c__DisplayClass71_1::CS$<>8__locals1
  IL_00AD: ldfld 0x0400011C  // <>c__DisplayClass71_0::limit
  IL_00B2: ldstr 0x700041CB  // "Limit"
  IL_00B7: newobj 0x0A000255  // ::.ctor
  IL_00BC: stelem 0x1B000078
  IL_00C1: stloc.1
  IL_00C2: ldc.i4.0
  IL_00C3: stloc.2
  IL_00C4: br.s IL_0123
  IL_00C6: ldloc.1
  IL_00C7: ldloc.2
  IL_00C8: ldelem 0x1B000078
  IL_00CD: dup
  IL_00CE: ldfld 0x0A000256  // ::Item1
  IL_00D3: stloc.3
  IL_00D4: ldfld 0x0A000257  // ::Item2
  IL_00D9: stloc.s 4
  IL_00DB: ldloc.0
  IL_00DC: ldloc.s 4
  IL_00DE: call 0x06000064  // RuinaModStudio.StageReview.Forge::<Rounds>g__Prop|71_7
  IL_00E3: dup
  IL_00E4: brtrue.s IL_00EA
  IL_00E6: pop
  IL_00E7: ldnull
  IL_00E8: br.s IL_00EF
  IL_00EA: callvirt 0x0A000021  // System.Object::ToString
  IL_00EF: ldc.i4.0
  IL_00F0: call 0x06000058  // RuinaModStudio.StageReview.Forge::Int
  IL_00F5: stloc.s 5
  IL_00F7: ldloc.3
  IL_00F8: ldloc.3
  IL_00F9: ldarg.0
  IL_00FA: ldfld 0x04000134  // <>c__DisplayClass71_1::CS$<>8__locals1
  IL_00FF: ldfld 0x0400011B  // <>c__DisplayClass71_0::th
  IL_0104: bne.un.s IL_010B
  IL_0106: ldloc.s 5
  IL_0108: ldc.i4.0
  IL_0109: ble.s IL_010F
  IL_010B: ldloc.s 5
  IL_010D: br.s IL_0111
  IL_010F: ldc.i4.s 100
  IL_0111: stloc.s 6
  IL_0113: ldloca.s 6
  IL_0115: call 0x0A00018F  // System.Int32::ToString
  IL_011A: callvirt 0x0A000131  // Avalonia.Controls.TextBox::set_Text
  IL_011F: ldloc.2
  IL_0120: ldc.i4.1
  IL_0121: add
  IL_0122: stloc.2
  IL_0123: ldloc.2
  IL_0124: ldloc.1
  IL_0125: ldlen
  IL_0126: conv.i4
  IL_0127: blt.s IL_00C6
  IL_0129: ldarg.0
  IL_012A: ldfld 0x04000134  // <>c__DisplayClass71_1::CS$<>8__locals1
  IL_012F: ldfld 0x0400011D  // <>c__DisplayClass71_0::<>4__this
  IL_0134: ldfld 0x0400001F  // RuinaModStudio.StageReview.Forge::status
  IL_0139: ldstr 0x700041D7  // "已取基础数值，请核对时机、条件与上限。流程、概率、目标和自定义代码需手工建模。"
  IL_013E: callvirt 0x0A00008D  // Avalonia.Controls.TextBlock::set_Text
  IL_0143: ret
.end

.method 0x0600016B <>c__DisplayClass71_2::.ctor
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x0A00001A  // System.Object::.ctor
  IL_0006: ret
.end

.method 0x0600016C <>c__DisplayClass71_2::<Rounds>b__10
.header 0x3013 9 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04000135  // <>c__DisplayClass71_2::cost
  IL_0006: ldc.i4.0
  IL_0007: ldc.i4 9999
  IL_000C: call 0x06000032  // RuinaModStudio.StageReview.Forge::Num
  IL_0011: ldarg.0
  IL_0012: ldfld 0x04000136  // <>c__DisplayClass71_2::use
  IL_0017: ldc.i4.0
  IL_0018: ldc.i4.s 99
  IL_001A: call 0x06000032  // RuinaModStudio.StageReview.Forge::Num
  IL_001F: ldarg.0
  IL_0020: ldfld 0x04000137  // <>c__DisplayClass71_2::dr
  IL_0025: ldc.i4.0
  IL_0026: ldc.i4.s 99
  IL_0028: call 0x06000032  // RuinaModStudio.StageReview.Forge::Num
  IL_002D: ldarg.0
  IL_002E: ldfld 0x04000138  // <>c__DisplayClass71_2::gain
  IL_0033: ldc.i4.0
  IL_0034: ldc.i4 9999
  IL_0039: call 0x06000032  // RuinaModStudio.StageReview.Forge::Num
  IL_003E: ldarg.0
  IL_003F: ldfld 0x04000139  // <>c__DisplayClass71_2::dm
  IL_0044: ldc.i4.0
  IL_0045: ldc.i4 9999
  IL_004A: call 0x06000032  // RuinaModStudio.StageReview.Forge::Num
  IL_004F: ldarg.0
  IL_0050: ldfld 0x0400013A  // <>c__DisplayClass71_2::st
  IL_0055: ldc.i4 -999
  IL_005A: ldc.i4 999
  IL_005F: call 0x06000032  // RuinaModStudio.StageReview.Forge::Num
  IL_0064: ldarg.0
  IL_0065: ldfld 0x0400013B  // <>c__DisplayClass71_2::hits
  IL_006A: ldc.i4.0
  IL_006B: ldc.i4.s 99
  IL_006D: call 0x06000032  // RuinaModStudio.StageReview.Forge::Num
  IL_0072: newobj 0x0600009F  // RuinaModStudio.StageReview.Turn::.ctor
  IL_0077: ret
.end

.method 0x0600016D <>c__DisplayClass71_2::<Rounds>b__11
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x0400013E  // <>c__DisplayClass71_2::CS$<>8__locals2
  IL_0006: ldarg.0
  IL_0007: ldfld 0x0400013C  // <>c__DisplayClass71_2::read
  IL_000C: callvirt 0x0A00021A  // ::Invoke
  IL_0011: callvirt 0x06000162  // <>c__DisplayClass71_0::<Rounds>g__Add|1
  IL_0016: ret
.end

.method 0x0600016E <>c__DisplayClass71_2::<Rounds>b__12
.header 0x3013 4 0x11000039
  IL_0000: ldarg.0
  IL_0001: ldfld 0x0400013E  // <>c__DisplayClass71_2::CS$<>8__locals2
  IL_0006: ldfld 0x0400011E  // <>c__DisplayClass71_0::rows
  IL_000B: ldarg.0
  IL_000C: ldfld 0x0400013C  // <>c__DisplayClass71_2::read
  IL_0011: callvirt 0x0A000258  // ::Remove
  IL_0016: pop
  IL_0017: ldarg.0
  IL_0018: ldfld 0x0400013E  // <>c__DisplayClass71_2::CS$<>8__locals2
  IL_001D: ldfld 0x0400011F  // <>c__DisplayClass71_0::list
  IL_0022: callvirt 0x0A000031  // Avalonia.Controls.Panel::get_Children
  IL_0027: ldarg.0
  IL_0028: ldfld 0x0400013D  // <>c__DisplayClass71_2::card
  IL_002D: callvirt 0x0A00023D  // ::Remove
  IL_0032: pop
  IL_0033: ldc.i4.0
  IL_0034: stloc.0
  IL_0035: br.s IL_008F
  IL_0037: ldarg.0
  IL_0038: ldfld 0x0400013E  // <>c__DisplayClass71_2::CS$<>8__locals2
  IL_003D: ldfld 0x0400011F  // <>c__DisplayClass71_0::list
  IL_0042: callvirt 0x0A000031  // Avalonia.Controls.Panel::get_Children
  IL_0047: ldloc.0
  IL_0048: callvirt 0x0A000259  // ::get_Item
  IL_004D: castclass 0x0100003A  // Avalonia.Controls.Border
  IL_0052: callvirt 0x0A000231  // Avalonia.Controls.Decorator::get_Child
  IL_0057: castclass 0x01000049  // Avalonia.Controls.StackPanel
  IL_005C: callvirt 0x0A000031  // Avalonia.Controls.Panel::get_Children
  IL_0061: ldc.i4.0
  IL_0062: callvirt 0x0A000259  // ::get_Item
  IL_0067: castclass 0x0100002D  // Avalonia.Controls.TextBlock
  IL_006C: ldstr 0x7000207A  // "第 "
  IL_0071: ldloc.0
  IL_0072: ldc.i4.1
  IL_0073: add
  IL_0074: stloc.1
  IL_0075: ldloca.s 1
  IL_0077: call 0x0A00018F  // System.Int32::ToString
  IL_007C: ldstr 0x70004127  // " 幕"
  IL_0081: call 0x0A000119  // System.String::Concat
  IL_0086: callvirt 0x0A00008D  // Avalonia.Controls.TextBlock::set_Text
  IL_008B: ldloc.0
  IL_008C: ldc.i4.1
  IL_008D: add
  IL_008E: stloc.0
  IL_008F: ldloc.0
  IL_0090: ldarg.0
  IL_0091: ldfld 0x0400013E  // <>c__DisplayClass71_2::CS$<>8__locals2
  IL_0096: ldfld 0x0400011E  // <>c__DisplayClass71_0::rows
  IL_009B: callvirt 0x0A000250  // ::get_Count
  IL_00A0: blt.s IL_0037
  IL_00A2: ret
.end

.method 0x0600016F <>c__DisplayClass73_0::.ctor
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x0A00001A  // System.Object::.ctor
  IL_0006: ret
.end

.method 0x06000170 <>c__DisplayClass73_0::<Brain>g__Add|1
.header 0x3013 9 0x11000052
  IL_0000: newobj 0x06000179  // <>c__DisplayClass73_1::.ctor
  IL_0005: stloc.0
  IL_0006: ldloc.0
  IL_0007: ldarg.0
  IL_0008: stfld 0x04000158  // <>c__DisplayClass73_1::CS$<>8__locals1
  IL_000D: ldloc.0
  IL_000E: ldarg.1
  IL_000F: stfld 0x0400014C  // <>c__DisplayClass73_1::r
  IL_0014: ldarg.0
  IL_0015: ldfld 0x0400013F  // <>c__DisplayClass73_0::rules
  IL_001A: callvirt 0x0A00025A  // ::get_Count
  IL_001F: ldc.i4.s 64
  IL_0021: blt.s IL_002E
  IL_0023: ldstr 0x70004227  // "最多 64 条规则。"
  IL_0028: newobj 0x0A000137  // System.Exception::.ctor
  IL_002D: throw
  IL_002E: ldloc.0
  IL_002F: ldloc.0
  IL_0030: ldfld 0x0400014C  // <>c__DisplayClass73_1::r
  IL_0035: callvirt 0x060000C0  // RuinaModStudio.StageReview.Priority::get_Card
  IL_003A: stloc.1
  IL_003B: ldloca.s 1
  IL_003D: call 0x0A00018F  // System.Int32::ToString
  IL_0042: ldc.i4.s 90
  IL_0044: ldc.i4.0
  IL_0045: call 0x0600002F  // RuinaModStudio.StageReview.Forge::Txt
  IL_004A: stfld 0x0400014E  // <>c__DisplayClass73_1::id
  IL_004F: ldloc.0
  IL_0050: ldarg.0
  IL_0051: ldfld 0x04000140  // <>c__DisplayClass73_0::cards
  IL_0056: ldsfld 0x040000A6  // <>O::<0>__CardName
  IL_005B: dup
  IL_005C: brtrue.s IL_0071
  IL_005E: pop
  IL_005F: ldnull
  IL_0060: ldftn 0x06000057  // RuinaModStudio.StageReview.Forge::CardName
  IL_0066: newobj 0x0A000063  // ::.ctor
  IL_006B: dup
  IL_006C: stsfld 0x040000A6  // <>O::<0>__CardName
  IL_0071: call 0x2B00000A  // System.Linq.Enumerable::Select
  IL_0076: call 0x2B00001C  // System.Linq.Enumerable::ToArray
  IL_007B: ldarg.0
  IL_007C: ldfld 0x04000140  // <>c__DisplayClass73_0::cards
  IL_0081: ldloc.0
  IL_0082: ldftn 0x0600017A  // <>c__DisplayClass73_1::<Brain>b__8
  IL_0088: newobj 0x0A00025B  // ::.ctor
  IL_008D: call 0x2B00007F  // System.Array::FindIndex
  IL_0092: ldc.i4 175
  IL_0097: call 0x06000030  // RuinaModStudio.StageReview.Forge::Combo
  IL_009C: stfld 0x0400014D  // <>c__DisplayClass73_1::choose
  IL_00A1: ldloc.0
  IL_00A2: ldfld 0x0400014D  // <>c__DisplayClass73_1::choose
  IL_00A7: ldloc.0
  IL_00A8: ldftn 0x0600017B  // <>c__DisplayClass73_1::<Brain>b__9
  IL_00AE: newobj 0x0A0000C6  // ::.ctor
  IL_00B3: callvirt 0x0A0000C7  // Avalonia.Controls.Primitives.SelectingItemsControl::add_SelectionChanged
  IL_00B8: ldloc.0
  IL_00B9: ldloc.0
  IL_00BA: ldfld 0x0400014C  // <>c__DisplayClass73_1::r
  IL_00BF: callvirt 0x060000C2  // RuinaModStudio.StageReview.Priority::get_From
  IL_00C4: stloc.1
  IL_00C5: ldloca.s 1
  IL_00C7: call 0x0A00018F  // System.Int32::ToString
  IL_00CC: ldc.i4.s 74
  IL_00CE: ldc.i4.0
  IL_00CF: call 0x0600002F  // RuinaModStudio.StageReview.Forge::Txt
  IL_00D4: stfld 0x0400014F  // <>c__DisplayClass73_1::start
  IL_00D9: ldloc.0
  IL_00DA: ldloc.0
  IL_00DB: ldfld 0x0400014C  // <>c__DisplayClass73_1::r
  IL_00E0: callvirt 0x060000C4  // RuinaModStudio.StageReview.Priority::get_To
  IL_00E5: stloc.1
  IL_00E6: ldloca.s 1
  IL_00E8: call 0x0A00018F  // System.Int32::ToString
  IL_00ED: ldc.i4.s 74
  IL_00EF: ldc.i4.0
  IL_00F0: call 0x0600002F  // RuinaModStudio.StageReview.Forge::Txt
  IL_00F5: stfld 0x04000150  // <>c__DisplayClass73_1::end
  IL_00FA: ldloc.0
  IL_00FB: ldloc.0
  IL_00FC: ldfld 0x0400014C  // <>c__DisplayClass73_1::r
  IL_0101: callvirt 0x060000C6  // RuinaModStudio.StageReview.Priority::get_Wave
  IL_0106: stloc.1
  IL_0107: ldloca.s 1
  IL_0109: call 0x0A00018F  // System.Int32::ToString
  IL_010E: ldc.i4.s 74
  IL_0110: ldc.i4.0
  IL_0111: call 0x0600002F  // RuinaModStudio.StageReview.Forge::Txt
  IL_0116: stfld 0x04000151  // <>c__DisplayClass73_1::stage
  IL_011B: ldloc.0
  IL_011C: ldloc.0
  IL_011D: ldfld 0x0400014C  // <>c__DisplayClass73_1::r
  IL_0122: callvirt 0x060000C8  // RuinaModStudio.StageReview.Priority::get_HP
  IL_0127: stloc.1
  IL_0128: ldloca.s 1
  IL_012A: call 0x0A00018F  // System.Int32::ToString
  IL_012F: ldc.i4.s 74
  IL_0131: ldc.i4.0
  IL_0132: call 0x0600002F  // RuinaModStudio.StageReview.Forge::Txt
  IL_0137: stfld 0x04000152  // <>c__DisplayClass73_1::percent
  IL_013C: ldloc.0
  IL_013D: ldloc.0
  IL_013E: ldfld 0x0400014C  // <>c__DisplayClass73_1::r
  IL_0143: callvirt 0x060000CA  // RuinaModStudio.StageReview.Priority::get_MinLight
  IL_0148: stloc.1
  IL_0149: ldloca.s 1
  IL_014B: call 0x0A00018F  // System.Int32::ToString
  IL_0150: ldc.i4.s 74
  IL_0152: ldc.i4.0
  IL_0153: call 0x0600002F  // RuinaModStudio.StageReview.Forge::Txt
  IL_0158: stfld 0x04000153  // <>c__DisplayClass73_1::need
  IL_015D: ldloc.0
  IL_015E: ldloc.0
  IL_015F: ldfld 0x0400014C  // <>c__DisplayClass73_1::r
  IL_0164: callvirt 0x060000CC  // RuinaModStudio.StageReview.Priority::get_Add
  IL_0169: stloc.1
  IL_016A: ldloca.s 1
  IL_016C: call 0x0A00018F  // System.Int32::ToString
  IL_0171: ldc.i4.s 74
  IL_0173: ldc.i4.0
  IL_0174: call 0x0600002F  // RuinaModStudio.StageReview.Forge::Txt
  IL_0179: stfld 0x04000154  // <>c__DisplayClass73_1::score
  IL_017E: ldloc.0
  IL_017F: ldsfld 0x0400002C  // RuinaModStudio.StageReview.Forge::Targets
  IL_0184: ldloc.0
  IL_0185: ldfld 0x0400014C  // <>c__DisplayClass73_1::r
  IL_018A: callvirt 0x060000CE  // RuinaModStudio.StageReview.Priority::get_Aim
  IL_018F: ldc.i4.s 126
  IL_0191: call 0x06000030  // RuinaModStudio.StageReview.Forge::Combo
  IL_0196: stfld 0x04000155  // <>c__DisplayClass73_1::target
  IL_019B: ldloc.0
  IL_019C: ldloc.0
  IL_019D: ldftn 0x0600017C  // <>c__DisplayClass73_1::<Brain>b__10
  IL_01A3: newobj 0x0A00025C  // ::.ctor
  IL_01A8: stfld 0x04000156  // <>c__DisplayClass73_1::read
  IL_01AD: ldarg.0
  IL_01AE: ldfld 0x0400013F  // <>c__DisplayClass73_0::rules
  IL_01B3: ldloc.0
  IL_01B4: ldfld 0x04000156  // <>c__DisplayClass73_1::read
  IL_01B9: callvirt 0x0A00025D  // ::Add
  IL_01BE: ldloc.0
  IL_01BF: ldc.i4.3
  IL_01C0: newarr 0x01000038  // Avalonia.Controls.Control
  IL_01C5: dup
  IL_01C6: ldc.i4.0
  IL_01C7: ldc.i4.3
  IL_01C8: newarr 0x01000038  // Avalonia.Controls.Control
  IL_01CD: dup
  IL_01CE: ldc.i4.0
  IL_01CF: ldstr 0x7000423D  // "选取本包书页"
  IL_01D4: ldloc.0
  IL_01D5: ldfld 0x0400014D  // <>c__DisplayClass73_1::choose
  IL_01DA: call 0x06000035  // RuinaModStudio.StageReview.Forge::Box
  IL_01DF: stelem.ref
  IL_01E0: dup
  IL_01E1: ldc.i4.1
  IL_01E2: ldstr 0x7000424B  // "书页 ID"
  IL_01E7: ldloc.0
  IL_01E8: ldfld 0x0400014E  // <>c__DisplayClass73_1::id
  IL_01ED: call 0x06000035  // RuinaModStudio.StageReview.Forge::Box
  IL_01F2: stelem.ref
  IL_01F3: dup
  IL_01F4: ldc.i4.2
  IL_01F5: ldstr 0x70004257  // "加分 ±"
  IL_01FA: ldloc.0
  IL_01FB: ldfld 0x04000154  // <>c__DisplayClass73_1::score
  IL_0200: call 0x06000035  // RuinaModStudio.StageReview.Forge::Box
  IL_0205: stelem.ref
  IL_0206: call 0x0600002D  // RuinaModStudio.StageReview.Forge::Row
  IL_020B: stelem.ref
  IL_020C: dup
  IL_020D: ldc.i4.1
  IL_020E: ldc.i4.5
  IL_020F: newarr 0x01000038  // Avalonia.Controls.Control
  IL_0214: dup
  IL_0215: ldc.i4.0
  IL_0216: ldstr 0x70004261  // "从第几幕"
  IL_021B: ldloc.0
  IL_021C: ldfld 0x0400014F  // <>c__DisplayClass73_1::start
  IL_0221: call 0x06000035  // RuinaModStudio.StageReview.Forge::Box
  IL_0226: stelem.ref
  IL_0227: dup
  IL_0228: ldc.i4.1
  IL_0229: ldstr 0x7000426B  // "到第几幕"
  IL_022E: ldloc.0
  IL_022F: ldfld 0x04000150  // <>c__DisplayClass73_1::end
  IL_0234: call 0x06000035  // RuinaModStudio.StageReview.Forge::Box
  IL_0239: stelem.ref
  IL_023A: dup
  IL_023B: ldc.i4.2
  IL_023C: ldstr 0x700016F4  // "波次"
  IL_0241: ldloc.0
  IL_0242: ldfld 0x04000151  // <>c__DisplayClass73_1::stage
  IL_0247: call 0x06000035  // RuinaModStudio.StageReview.Forge::Box
  IL_024C: stelem.ref
  IL_024D: dup
  IL_024E: ldc.i4.3
  IL_024F: ldstr 0x700014B9  // "体力≤%"
  IL_0254: ldloc.0
  IL_0255: ldfld 0x04000152  // <>c__DisplayClass73_1::percent
  IL_025A: call 0x06000035  // RuinaModStudio.StageReview.Forge::Box
  IL_025F: stelem.ref
  IL_0260: dup
  IL_0261: ldc.i4.4
  IL_0262: ldstr 0x70004275  // "光芒≥"
  IL_0267: ldloc.0
  IL_0268: ldfld 0x04000153  // <>c__DisplayClass73_1::need
  IL_026D: call 0x06000035  // RuinaModStudio.StageReview.Forge::Box
  IL_0272: stelem.ref
  IL_0273: call 0x0600002D  // RuinaModStudio.StageReview.Forge::Row
  IL_0278: stelem.ref
  IL_0279: dup
  IL_027A: ldc.i4.2
  IL_027B: ldc.i4.1
  IL_027C: newarr 0x01000038  // Avalonia.Controls.Control
  IL_0281: dup
  IL_0282: ldc.i4.0
  IL_0283: ldstr 0x7000427D  // "目标偏好"
  IL_0288: ldloc.0
  IL_0289: ldfld 0x04000155  // <>c__DisplayClass73_1::target
  IL_028E: call 0x06000035  // RuinaModStudio.StageReview.Forge::Box
  IL_0293: stelem.ref
  IL_0294: call 0x0600002D  // RuinaModStudio.StageReview.Forge::Row
  IL_0299: stelem.ref
  IL_029A: call 0x0600002E  // RuinaModStudio.StageReview.Forge::Card
  IL_029F: stfld 0x04000157  // <>c__DisplayClass73_1::card
  IL_02A4: ldloc.0
  IL_02A5: ldfld 0x04000157  // <>c__DisplayClass73_1::card
  IL_02AA: callvirt 0x0A000231  // Avalonia.Controls.Decorator::get_Child
  IL_02AF: castclass 0x01000049  // Avalonia.Controls.StackPanel
  IL_02B4: callvirt 0x0A000031  // Avalonia.Controls.Panel::get_Children
  IL_02B9: ldc.i4.2
  IL_02BA: callvirt 0x0A000259  // ::get_Item
  IL_02BF: castclass 0x01000012  // Avalonia.Controls.WrapPanel
  IL_02C4: ldc.i4.1
  IL_02C5: newarr 0x01000038  // Avalonia.Controls.Control
  IL_02CA: dup
  IL_02CB: ldc.i4.0
  IL_02CC: ldarg.0
  IL_02CD: ldfld 0x04000141  // <>c__DisplayClass73_0::<>4__this
  IL_02D2: ldstr 0x70004287  // "移除"
  IL_02D7: ldloc.0
  IL_02D8: ldftn 0x0600017D  // <>c__DisplayClass73_1::<Brain>b__11
  IL_02DE: newobj 0x0A000151  // System.Action::.ctor
  IL_02E3: ldnull
  IL_02E4: call 0x06000039  // RuinaModStudio.StageReview.Forge::Btn
  IL_02E9: stelem.ref
  IL_02EA: call 0x06000036  // RuinaModStudio.StageReview.Forge::Put
  IL_02EF: ldarg.0
  IL_02F0: ldfld 0x04000142  // <>c__DisplayClass73_0::group
  IL_02F5: ldc.i4.1
  IL_02F6: newarr 0x01000038  // Avalonia.Controls.Control
  IL_02FB: dup
  IL_02FC: ldc.i4.0
  IL_02FD: ldloc.0
  IL_02FE: ldfld 0x04000157  // <>c__DisplayClass73_1::card
  IL_0303: stelem.ref
  IL_0304: call 0x06000036  // RuinaModStudio.StageReview.Forge::Put
  IL_0309: ret
.end

.method 0x06000171 <>c__DisplayClass73_0::<Brain>g__First|2
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04000140  // <>c__DisplayClass73_0::cards
  IL_0006: ldlen
  IL_0007: brtrue.s IL_000C
  IL_0009: ldc.i4.1
  IL_000A: br.s IL_0019
  IL_000C: ldarg.0
  IL_000D: ldfld 0x04000140  // <>c__DisplayClass73_0::cards
  IL_0012: ldc.i4.0
  IL_0013: ldelem.ref
  IL_0014: call 0x06000059  // RuinaModStudio.StageReview.Forge::Id
  IL_0019: ldc.i4.1
  IL_001A: ldc.i4.0
  IL_001B: ldc.i4.0
  IL_001C: ldc.i4.s 100
  IL_001E: ldc.i4.0
  IL_001F: ldc.i4.s 10
  IL_0021: ldc.i4.0
  IL_0022: newobj 0x060000BE  // RuinaModStudio.StageReview.Priority::.ctor
  IL_0027: ret
.end

.method 0x06000172 <>c__DisplayClass73_0::<Brain>g__Read|3
.header 0x3013 4 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04000143  // <>c__DisplayClass73_0::s
  IL_0006: ldarg.0
  IL_0007: ldfld 0x04000144  // <>c__DisplayClass73_0::name
  IL_000C: call 0x06000031  // RuinaModStudio.StageReview.Forge::Value
  IL_0011: call 0x06000050  // RuinaModStudio.StageReview.Forge::Ident
  IL_0016: stfld 0x04000075  // RuinaModStudio.StageReview.Strategy::Name
  IL_001B: ldarg.0
  IL_001C: ldfld 0x04000143  // <>c__DisplayClass73_0::s
  IL_0021: ldarg.0
  IL_0022: ldfld 0x04000145  // <>c__DisplayClass73_0::round
  IL_0027: ldc.i4.1
  IL_0028: ldc.i4 9999
  IL_002D: call 0x06000032  // RuinaModStudio.StageReview.Forge::Num
  IL_0032: stfld 0x04000077  // RuinaModStudio.StageReview.Strategy::Round
  IL_0037: ldarg.0
  IL_0038: ldfld 0x04000143  // <>c__DisplayClass73_0::s
  IL_003D: ldarg.0
  IL_003E: ldfld 0x04000146  // <>c__DisplayClass73_0::wave
  IL_0043: ldc.i4.0
  IL_0044: ldc.i4 9999
  IL_0049: call 0x06000032  // RuinaModStudio.StageReview.Forge::Num
  IL_004E: stfld 0x04000078  // RuinaModStudio.StageReview.Strategy::Wave
  IL_0053: ldarg.0
  IL_0054: ldfld 0x04000143  // <>c__DisplayClass73_0::s
  IL_0059: ldarg.0
  IL_005A: ldfld 0x04000147  // <>c__DisplayClass73_0::hp
  IL_005F: ldc.i4.0
  IL_0060: ldc.i4.s 100
  IL_0062: call 0x06000032  // RuinaModStudio.StageReview.Forge::Num
  IL_0067: stfld 0x04000079  // RuinaModStudio.StageReview.Strategy::HP
  IL_006C: ldarg.0
  IL_006D: ldfld 0x04000143  // <>c__DisplayClass73_0::s
  IL_0072: ldarg.0
  IL_0073: ldfld 0x04000148  // <>c__DisplayClass73_0::light
  IL_0078: ldc.i4.0
  IL_0079: ldc.i4 9999
  IL_007E: call 0x06000032  // RuinaModStudio.StageReview.Forge::Num
  IL_0083: stfld 0x0400007A  // RuinaModStudio.StageReview.Strategy::Light
  IL_0088: ldarg.0
  IL_0089: ldfld 0x04000143  // <>c__DisplayClass73_0::s
  IL_008E: ldarg.0
  IL_008F: ldfld 0x0400013F  // <>c__DisplayClass73_0::rules
  IL_0094: ldsfld 0x040000BD  // <>c::<>9__73_12
  IL_0099: dup
  IL_009A: brtrue.s IL_00B3
  IL_009C: pop
  IL_009D: ldsfld 0x040000A9  // <>c::<>9
  IL_00A2: ldftn 0x0600011B  // <>c::<Brain>b__73_12
  IL_00A8: newobj 0x0A00025E  // ::.ctor
  IL_00AD: dup
  IL_00AE: stsfld 0x040000BD  // <>c::<>9__73_12
  IL_00B3: call 0x2B000080  // System.Linq.Enumerable::Select
  IL_00B8: call 0x2B000081  // System.Linq.Enumerable::ToArray
  IL_00BD: stfld 0x04000076  // RuinaModStudio.StageReview.Strategy::Rules
  IL_00C2: ldarg.0
  IL_00C3: ldfld 0x04000143  // <>c__DisplayClass73_0::s
  IL_00C8: ldfld 0x04000076  // RuinaModStudio.StageReview.Strategy::Rules
  IL_00CD: ldlen
  IL_00CE: brtrue.s IL_00DB
  IL_00D0: ldstr 0x7000428D  // "请先添加一条规则。"
  IL_00D5: newobj 0x0A000137  // System.Exception::.ctor
  IL_00DA: throw
  IL_00DB: ret
.end

.method 0x06000173 <>c__DisplayClass73_0::<Brain>g__Preview|4
.header 0x301b 10 0x11000053
  IL_0000: ldarg.0
  IL_0001: call 0x06000172  // <>c__DisplayClass73_0::<Brain>g__Read|3
  IL_0006: ldarg.0
  IL_0007: ldfld 0x04000149  // <>c__DisplayClass73_0::output
  IL_000C: callvirt 0x0A000031  // Avalonia.Controls.Panel::get_Children
  IL_0011: callvirt 0x0A0000EA  // ::Clear
  IL_0016: newobj 0x0A00025F  // ::.ctor
  IL_001B: stloc.0
  IL_001C: ldarg.0
  IL_001D: ldfld 0x04000140  // <>c__DisplayClass73_0::cards
  IL_0022: ldsfld 0x040000A8  // <>O::<2>__Id
  IL_0027: dup
  IL_0028: brtrue.s IL_003D
  IL_002A: pop
  IL_002B: ldnull
  IL_002C: ldftn 0x06000059  // RuinaModStudio.StageReview.Forge::Id
  IL_0032: newobj 0x0A000260  // ::.ctor
  IL_0037: dup
  IL_0038: stsfld 0x040000A8  // <>O::<2>__Id
  IL_003D: call 0x2B000082  // System.Linq.Enumerable::Select
  IL_0042: ldarg.0
  IL_0043: ldfld 0x04000143  // <>c__DisplayClass73_0::s
  IL_0048: ldfld 0x04000076  // RuinaModStudio.StageReview.Strategy::Rules
  IL_004D: ldsfld 0x040000BE  // <>c::<>9__73_13
  IL_0052: dup
  IL_0053: brtrue.s IL_006C
  IL_0055: pop
  IL_0056: ldsfld 0x040000A9  // <>c::<>9
  IL_005B: ldftn 0x0600011C  // <>c::<Brain>b__73_13
  IL_0061: newobj 0x0A000261  // ::.ctor
  IL_0066: dup
  IL_0067: stsfld 0x040000BE  // <>c::<>9__73_13
  IL_006C: call 0x2B000083  // System.Linq.Enumerable::Select
  IL_0071: call 0x2B000084  // System.Linq.Enumerable::Concat
  IL_0076: call 0x2B00006D  // System.Linq.Enumerable::Distinct
  IL_007B: callvirt 0x0A000241  // ::GetEnumerator
  IL_0080: stloc.1
  IL_0081: br IL_02B1
  IL_0086: newobj 0x0600017E  // <>c__DisplayClass73_2::.ctor
  IL_008B: stloc.2
  IL_008C: ldloc.2
  IL_008D: ldarg.0
  IL_008E: stfld 0x0400015A  // <>c__DisplayClass73_2::CS$<>8__locals2
  IL_0093: ldloc.2
  IL_0094: ldloc.1
  IL_0095: callvirt 0x0A000242  // ::get_Current
  IL_009A: stfld 0x04000159  // <>c__DisplayClass73_2::i
  IL_009F: ldarg.0
  IL_00A0: ldfld 0x04000140  // <>c__DisplayClass73_0::cards
  IL_00A5: ldloc.2
  IL_00A6: ldftn 0x0600017F  // <>c__DisplayClass73_2::<Brain>b__14
  IL_00AC: newobj 0x0A000061  // ::.ctor
  IL_00B1: call 0x2B00004D  // System.Linq.Enumerable::SingleOrDefault
  IL_00B6: stloc.3
  IL_00B7: ldloc.3
  IL_00B8: brtrue.s IL_00BD
  IL_00BA: ldnull
  IL_00BB: br.s IL_00EF
  IL_00BD: ldloc.3
  IL_00BE: ldstr 0x700042A1  // "Spec"
  IL_00C3: call 0x0A000058  // System.Xml.Linq.XName::op_Implicit
  IL_00C8: call 0x0A00005F  // System.Xml.Linq.XContainer::Element
  IL_00CD: dup
  IL_00CE: brtrue.s IL_00D4
  IL_00D0: pop
  IL_00D1: ldnull
  IL_00D2: br.s IL_00EF
  IL_00D4: ldstr 0x700042AB  // "Cost"
  IL_00D9: call 0x0A000058  // System.Xml.Linq.XName::op_Implicit
  IL_00DE: call 0x0A000059  // System.Xml.Linq.XElement::Attribute
  IL_00E3: dup
  IL_00E4: brtrue.s IL_00EA
  IL_00E6: pop
  IL_00E7: ldnull
  IL_00E8: br.s IL_00EF
  IL_00EA: call 0x0A00018A  // System.Xml.Linq.XAttribute::get_Value
  IL_00EF: ldc.i4.0
  IL_00F0: call 0x06000058  // RuinaModStudio.StageReview.Forge::Int
  IL_00F5: stloc.s 4
  IL_00F7: ldloc.3
  IL_00F8: brtrue.s IL_00FD
  IL_00FA: ldnull
  IL_00FB: br.s IL_0119
  IL_00FD: ldloc.3
  IL_00FE: ldstr 0x70002DD7  // "Priority"
  IL_0103: call 0x0A000058  // System.Xml.Linq.XName::op_Implicit
  IL_0108: call 0x0A00005F  // System.Xml.Linq.XContainer::Element
  IL_010D: dup
  IL_010E: brtrue.s IL_0114
  IL_0110: pop
  IL_0111: ldnull
  IL_0112: br.s IL_0119
  IL_0114: call 0x0A0000F5  // System.Xml.Linq.XElement::get_Value
  IL_0119: ldc.i4.0
  IL_011A: call 0x06000058  // RuinaModStudio.StageReview.Forge::Int
  IL_011F: stloc.s 5
  IL_0121: ldarg.0
  IL_0122: ldfld 0x04000143  // <>c__DisplayClass73_0::s
  IL_0127: ldfld 0x04000076  // RuinaModStudio.StageReview.Strategy::Rules
  IL_012C: ldloc.2
  IL_012D: ldftn 0x06000180  // <>c__DisplayClass73_2::<Brain>b__15
  IL_0133: newobj 0x0A000262  // ::.ctor
  IL_0138: call 0x2B000085  // System.Linq.Enumerable::Where
  IL_013D: call 0x2B000081  // System.Linq.Enumerable::ToArray
  IL_0142: stloc.s 6
  IL_0144: ldloc.s 6
  IL_0146: ldsfld 0x040000BF  // <>c::<>9__73_16
  IL_014B: dup
  IL_014C: brtrue.s IL_0165
  IL_014E: pop
  IL_014F: ldsfld 0x040000A9  // <>c::<>9
  IL_0154: ldftn 0x0600011D  // <>c::<Brain>b__73_16
  IL_015A: newobj 0x0A000261  // ::.ctor
  IL_015F: dup
  IL_0160: stsfld 0x040000BF  // <>c::<>9__73_16
  IL_0165: call 0x2B000086  // System.Linq.Enumerable::Sum
  IL_016A: stloc.s 7
  IL_016C: ldloc.s 6
  IL_016E: ldsfld 0x040000C0  // <>c::<>9__73_17
  IL_0173: dup
  IL_0174: brtrue.s IL_018D
  IL_0176: pop
  IL_0177: ldsfld 0x040000A9  // <>c::<>9
  IL_017C: ldftn 0x0600011E  // <>c::<Brain>b__73_17
  IL_0182: newobj 0x0A000261  // ::.ctor
  IL_0187: dup
  IL_0188: stsfld 0x040000C0  // <>c::<>9__73_17
  IL_018D: call 0x2B000083  // System.Linq.Enumerable::Select
  IL_0192: ldsfld 0x040000C1  // <>c::<>9__73_18
  IL_0197: dup
  IL_0198: brtrue.s IL_01B1
  IL_019A: pop
  IL_019B: ldsfld 0x040000A9  // <>c::<>9
  IL_01A0: ldftn 0x0600011F  // <>c::<Brain>b__73_18
  IL_01A6: newobj 0x0A0001AF  // ::.ctor
  IL_01AB: dup
  IL_01AC: stsfld 0x040000C1  // <>c::<>9__73_18
  IL_01B1: call 0x2B000087  // System.Linq.Enumerable::FirstOrDefault
  IL_01B6: stloc.s 8
  IL_01B8: ldloc.3
  IL_01B9: brfalse.s IL_01D9
  IL_01BB: ldloc.3
  IL_01BC: call 0x06000057  // RuinaModStudio.StageReview.Forge::CardName
  IL_01C1: ldstr 0x700006E5  // "    "
  IL_01C6: ldloca.s 4
  IL_01C8: call 0x0A00018F  // System.Int32::ToString
  IL_01CD: ldstr 0x700042B5  // " 费"
  IL_01D2: call 0x0A0000D0  // System.String::Concat
  IL_01D7: br.s IL_01EE
  IL_01D9: ldloc.2
  IL_01DA: ldflda 0x04000159  // <>c__DisplayClass73_2::i
  IL_01DF: call 0x0A00018F  // System.Int32::ToString
  IL_01E4: ldstr 0x700042BB  // "  本包未找到"
  IL_01E9: call 0x0A000088  // System.String::Concat
  IL_01EE: ldloc.s 4
  IL_01F0: ldarg.0
  IL_01F1: ldfld 0x04000143  // <>c__DisplayClass73_0::s
  IL_01F6: ldfld 0x0400007A  // RuinaModStudio.StageReview.Strategy::Light
  IL_01FB: bgt.s IL_0204
  IL_01FD: ldstr 0x7000015F  // ""
  IL_0202: br.s IL_0209
  IL_0204: ldstr 0x700042CB  // "    光芒不足"
  IL_0209: call 0x0A000088  // System.String::Concat
  IL_020E: stloc.s 9
  IL_0210: ldloc.0
  IL_0211: ldloc.s 5
  IL_0213: ldloc.s 7
  IL_0215: add
  IL_0216: ldloc.s 9
  IL_0218: ldc.i4.s 35
  IL_021A: ldc.i4.5
  IL_021B: newobj 0x0A00007C  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::.ctor
  IL_0220: stloc.s 10
  IL_0222: ldloca.s 10
  IL_0224: ldstr 0x700042DD  // "\n基础 "
  IL_0229: call 0x0A00007D  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_022E: ldloca.s 10
  IL_0230: ldloc.s 5
  IL_0232: call 0x2B000017  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_0237: ldloca.s 10
  IL_0239: ldstr 0x700042E7  // "   加分 "
  IL_023E: call 0x0A00007D  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_0243: ldloca.s 10
  IL_0245: ldloc.s 7
  IL_0247: ldstr 0x700042F5  // "+0;-0;0"
  IL_024C: call 0x2B000088  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_0251: ldloca.s 10
  IL_0253: ldstr 0x70004305  // "   合计 "
  IL_0258: call 0x0A00007D  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_025D: ldloca.s 10
  IL_025F: ldloc.s 5
  IL_0261: ldloc.s 7
  IL_0263: add
  IL_0264: call 0x2B000017  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_0269: ldloca.s 10
  IL_026B: ldstr 0x70004313  // "   ·   命中 "
  IL_0270: call 0x0A00007D  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_0275: ldloca.s 10
  IL_0277: ldloc.s 6
  IL_0279: ldlen
  IL_027A: conv.i4
  IL_027B: call 0x2B000017  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_0280: ldloca.s 10
  IL_0282: ldstr 0x70004329  // " 条   ·   "
  IL_0287: call 0x0A00007D  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_028C: ldloca.s 10
  IL_028E: ldsfld 0x0400002C  // RuinaModStudio.StageReview.Forge::Targets
  IL_0293: ldloc.s 8
  IL_0295: ldelem.ref
  IL_0296: call 0x0A00007E  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_029B: ldloca.s 10
  IL_029D: call 0x0A000080  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::ToStringAndClear
  IL_02A2: call 0x0A000088  // System.String::Concat
  IL_02A7: newobj 0x0A000265  // ::.ctor
  IL_02AC: callvirt 0x0A000266  // ::Add
  IL_02B1: ldloc.1
  IL_02B2: callvirt 0x0A000012  // System.Collections.IEnumerator::MoveNext
  IL_02B7: brtrue IL_0086
  IL_02BC: leave.s IL_02C8
  IL_02BE: ldloc.1
  IL_02BF: brfalse.s IL_02C7
  IL_02C1: ldloc.1
  IL_02C2: callvirt 0x0A000011  // System.IDisposable::Dispose
  IL_02C7: endfinally
  IL_02C8: ldloc.0
  IL_02C9: ldsfld 0x040000C2  // <>c::<>9__73_19
  IL_02CE: dup
  IL_02CF: brtrue.s IL_02E8
  IL_02D1: pop
  IL_02D2: ldsfld 0x040000A9  // <>c::<>9
  IL_02D7: ldftn 0x06000120  // <>c::<Brain>b__73_19
  IL_02DD: newobj 0x0A000267  // ::.ctor
  IL_02E2: dup
  IL_02E3: stsfld 0x040000C2  // <>c::<>9__73_19
  IL_02E8: call 0x2B000089  // System.Linq.Enumerable::OrderByDescending
  IL_02ED: callvirt 0x0A000268  // ::GetEnumerator
  IL_02F2: stloc.s 11
  IL_02F4: br.s IL_033B
  IL_02F6: ldloc.s 11
  IL_02F8: callvirt 0x0A000269  // ::get_Current
  IL_02FD: stloc.s 12
  IL_02FF: ldarg.0
  IL_0300: ldfld 0x04000149  // <>c__DisplayClass73_0::output
  IL_0305: ldc.i4.1
  IL_0306: newarr 0x01000038  // Avalonia.Controls.Control
  IL_030B: dup
  IL_030C: ldc.i4.0
  IL_030D: ldc.i4.1
  IL_030E: newarr 0x01000038  // Avalonia.Controls.Control
  IL_0313: dup
  IL_0314: ldc.i4.0
  IL_0315: ldloc.s 12
  IL_0317: ldfld 0x0A00026A  // ::Item2
  IL_031C: ldc.r8 0x1.c000000000000p+3
  IL_0325: ldstr 0x70000BEB  // "#D5D8E3"
  IL_032A: call 0x0600002B  // RuinaModStudio.StageReview.Forge::Label
  IL_032F: stelem.ref
  IL_0330: call 0x0600002E  // RuinaModStudio.StageReview.Forge::Card
  IL_0335: stelem.ref
  IL_0336: call 0x06000036  // RuinaModStudio.StageReview.Forge::Put
  IL_033B: ldloc.s 11
  IL_033D: callvirt 0x0A000012  // System.Collections.IEnumerator::MoveNext
  IL_0342: brtrue.s IL_02F6
  IL_0344: leave.s IL_0352
  IL_0346: ldloc.s 11
  IL_0348: brfalse.s IL_0351
  IL_034A: ldloc.s 11
  IL_034C: callvirt 0x0A000011  // System.IDisposable::Dispose
  IL_0351: endfinally
  IL_0352: ret
.eh.fat 2 129 573 702 10 0
.eh.fat 2 756 82 838 12 0
.end

.method 0x06000174 <>c__DisplayClass73_0::<Brain>b__5
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x06000172  // <>c__DisplayClass73_0::<Brain>g__Read|3
  IL_0006: ldarg.0
  IL_0007: ldfld 0x04000141  // <>c__DisplayClass73_0::<>4__this
  IL_000C: ldarg.0
  IL_000D: ldfld 0x04000143  // <>c__DisplayClass73_0::s
  IL_0012: call 0x2B00008A  // RuinaModStudio.StageReview.Forge::Save
  IL_0017: ret
.end

.method 0x06000175 <>c__DisplayClass73_0::<Brain>b__6
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.0
  IL_0002: call 0x06000171  // <>c__DisplayClass73_0::<Brain>g__First|2
  IL_0007: call 0x06000170  // <>c__DisplayClass73_0::<Brain>g__Add|1
  IL_000C: ret
.end

.method 0x06000176 <>c__DisplayClass73_0::<Brain>b__7
.header 0x3013 4 0x11000054
  IL_0000: ldarg.0
  IL_0001: call 0x06000173  // <>c__DisplayClass73_0::<Brain>g__Preview|4
  IL_0006: ldarg.0
  IL_0007: ldfld 0x04000143  // <>c__DisplayClass73_0::s
  IL_000C: ldfld 0x04000076  // RuinaModStudio.StageReview.Strategy::Rules
  IL_0011: ldarg.0
  IL_0012: ldfld 0x0400014A  // <>c__DisplayClass73_0::<>9__20
  IL_0017: dup
  IL_0018: brtrue.s IL_0030
  IL_001A: pop
  IL_001B: ldarg.0
  IL_001C: ldarg.0
  IL_001D: ldftn 0x06000177  // <>c__DisplayClass73_0::<Brain>b__20
  IL_0023: newobj 0x0A000262  // ::.ctor
  IL_0028: dup
  IL_0029: stloc.0
  IL_002A: stfld 0x0400014A  // <>c__DisplayClass73_0::<>9__20
  IL_002F: ldloc.0
  IL_0030: call 0x2B00008B  // System.Linq.Enumerable::Any
  IL_0035: brfalse.s IL_0042
  IL_0037: ldstr 0x7000433D  // "请先建立所选书页，再导出。"
  IL_003C: newobj 0x0A000137  // System.Exception::.ctor
  IL_0041: throw
  IL_0042: ldarg.0
  IL_0043: ldfld 0x04000141  // <>c__DisplayClass73_0::<>4__this
  IL_0048: ldarg.0
  IL_0049: ldfld 0x0400014B  // <>c__DisplayClass73_0::<>9__21
  IL_004E: dup
  IL_004F: brtrue.s IL_0067
  IL_0051: pop
  IL_0052: ldarg.0
  IL_0053: ldarg.0
  IL_0054: ldftn 0x06000178  // <>c__DisplayClass73_0::<Brain>b__21
  IL_005A: newobj 0x0A000239  // ::.ctor
  IL_005F: dup
  IL_0060: stloc.1
  IL_0061: stfld 0x0400014B  // <>c__DisplayClass73_0::<>9__21
  IL_0066: ldloc.1
  IL_0067: call 0x06000042  // RuinaModStudio.StageReview.Forge::Export
  IL_006C: pop
  IL_006D: ret
.end

.method 0x06000177 <>c__DisplayClass73_0::<Brain>b__20
.header 0x3013 3 0x11000055
  IL_0000: newobj 0x06000181  // <>c__DisplayClass73_3::.ctor
  IL_0005: stloc.0
  IL_0006: ldloc.0
  IL_0007: ldarg.1
  IL_0008: stfld 0x0400015B  // <>c__DisplayClass73_3::r
  IL_000D: ldarg.0
  IL_000E: ldfld 0x04000140  // <>c__DisplayClass73_0::cards
  IL_0013: ldloc.0
  IL_0014: ldftn 0x06000182  // <>c__DisplayClass73_3::<Brain>b__22
  IL_001A: newobj 0x0A000061  // ::.ctor
  IL_001F: call 0x2B00003F  // System.Linq.Enumerable::Any
  IL_0024: ldc.i4.0
  IL_0025: ceq
  IL_0027: ret
.end

.method 0x06000178 <>c__DisplayClass73_0::<Brain>b__21
.header 0x3013 6 0x0
  IL_0000: ldarg.1
  IL_0001: ldstr 0x70004359  // "PassiveAbility_"
  IL_0006: ldarg.0
  IL_0007: ldfld 0x04000143  // <>c__DisplayClass73_0::s
  IL_000C: ldfld 0x04000075  // RuinaModStudio.StageReview.Strategy::Name
  IL_0011: call 0x0A000088  // System.String::Concat
  IL_0016: ldarg.0
  IL_0017: ldfld 0x04000143  // <>c__DisplayClass73_0::s
  IL_001C: ldarg.0
  IL_001D: ldfld 0x04000141  // <>c__DisplayClass73_0::<>4__this
  IL_0022: call 0x06000051  // RuinaModStudio.StageReview.Forge::Package
  IL_0027: callvirt 0x060000DC  // RuinaModStudio.StageReview.Strategy::Code
  IL_002C: ldstr 0x70004379  // "在本包新建敌方被动，Script 填 "
  IL_0031: ldarg.0
  IL_0032: ldfld 0x04000143  // <>c__DisplayClass73_0::s
  IL_0037: ldfld 0x04000075  // RuinaModStudio.StageReview.Strategy::Name
  IL_003C: ldstr 0x700043A1  // "，挂到目标敌方核心。用游戏程序集编译生成的 .cs。与其他同名类冲突时请先改名。游戏依手牌、费用、目标限制和其他 AI 再次选牌。"
  IL_0041: call 0x0A000119  // System.String::Concat
  IL_0046: call 0x06000052  // RuinaModStudio.StageReview.Forge::Source
  IL_004B: ret
.end

.method 0x06000179 <>c__DisplayClass73_1::.ctor
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x0A00001A  // System.Object::.ctor
  IL_0006: ret
.end

.method 0x0600017A <>c__DisplayClass73_1::<Brain>b__8
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: call 0x06000059  // RuinaModStudio.StageReview.Forge::Id
  IL_0006: ldarg.0
  IL_0007: ldfld 0x0400014C  // <>c__DisplayClass73_1::r
  IL_000C: callvirt 0x060000C0  // RuinaModStudio.StageReview.Priority::get_Card
  IL_0011: ceq
  IL_0013: ret
.end

.method 0x0600017B <>c__DisplayClass73_1::<Brain>b__9
.header 0x3013 3 0x11000026
  IL_0000: ldarg.0
  IL_0001: ldfld 0x0400014D  // <>c__DisplayClass73_1::choose
  IL_0006: callvirt 0x0A0000F3  // Avalonia.Controls.Primitives.SelectingItemsControl::get_SelectedIndex
  IL_000B: ldc.i4.0
  IL_000C: blt.s IL_003D
  IL_000E: ldarg.0
  IL_000F: ldfld 0x0400014E  // <>c__DisplayClass73_1::id
  IL_0014: ldarg.0
  IL_0015: ldfld 0x04000158  // <>c__DisplayClass73_1::CS$<>8__locals1
  IL_001A: ldfld 0x04000140  // <>c__DisplayClass73_0::cards
  IL_001F: ldarg.0
  IL_0020: ldfld 0x0400014D  // <>c__DisplayClass73_1::choose
  IL_0025: callvirt 0x0A0000F3  // Avalonia.Controls.Primitives.SelectingItemsControl::get_SelectedIndex
  IL_002A: ldelem.ref
  IL_002B: call 0x06000059  // RuinaModStudio.StageReview.Forge::Id
  IL_0030: stloc.0
  IL_0031: ldloca.s 0
  IL_0033: call 0x0A00018F  // System.Int32::ToString
  IL_0038: callvirt 0x0A000131  // Avalonia.Controls.TextBox::set_Text
  IL_003D: ret
.end

.method 0x0600017C <>c__DisplayClass73_1::<Brain>b__10
.header 0x3013 9 0x11000056
  IL_0000: ldarg.0
  IL_0001: ldfld 0x0400014E  // <>c__DisplayClass73_1::id
  IL_0006: ldc.i4.1
  IL_0007: ldc.i4 2147483647
  IL_000C: call 0x06000032  // RuinaModStudio.StageReview.Forge::Num
  IL_0011: ldarg.0
  IL_0012: ldfld 0x0400014F  // <>c__DisplayClass73_1::start
  IL_0017: ldc.i4.1
  IL_0018: ldc.i4 9999
  IL_001D: call 0x06000032  // RuinaModStudio.StageReview.Forge::Num
  IL_0022: ldarg.0
  IL_0023: ldfld 0x04000150  // <>c__DisplayClass73_1::end
  IL_0028: ldc.i4.0
  IL_0029: ldc.i4 9999
  IL_002E: call 0x06000032  // RuinaModStudio.StageReview.Forge::Num
  IL_0033: ldarg.0
  IL_0034: ldfld 0x04000151  // <>c__DisplayClass73_1::stage
  IL_0039: ldc.i4.0
  IL_003A: ldc.i4 9999
  IL_003F: call 0x06000032  // RuinaModStudio.StageReview.Forge::Num
  IL_0044: ldarg.0
  IL_0045: ldfld 0x04000152  // <>c__DisplayClass73_1::percent
  IL_004A: ldc.i4.0
  IL_004B: ldc.i4.s 100
  IL_004D: call 0x06000032  // RuinaModStudio.StageReview.Forge::Num
  IL_0052: ldarg.0
  IL_0053: ldfld 0x04000153  // <>c__DisplayClass73_1::need
  IL_0058: ldc.i4.0
  IL_0059: ldc.i4 9999
  IL_005E: call 0x06000032  // RuinaModStudio.StageReview.Forge::Num
  IL_0063: ldarg.0
  IL_0064: ldfld 0x04000154  // <>c__DisplayClass73_1::score
  IL_0069: ldc.i4 -999
  IL_006E: ldc.i4 999
  IL_0073: call 0x06000032  // RuinaModStudio.StageReview.Forge::Num
  IL_0078: ldarg.0
  IL_0079: ldfld 0x04000155  // <>c__DisplayClass73_1::target
  IL_007E: callvirt 0x0A0000F3  // Avalonia.Controls.Primitives.SelectingItemsControl::get_SelectedIndex
  IL_0083: newobj 0x060000BE  // RuinaModStudio.StageReview.Priority::.ctor
  IL_0088: stloc.0
  IL_0089: ldloc.0
  IL_008A: callvirt 0x060000C4  // RuinaModStudio.StageReview.Priority::get_To
  IL_008F: ldc.i4.0
  IL_0090: ble.s IL_00AB
  IL_0092: ldloc.0
  IL_0093: callvirt 0x060000C4  // RuinaModStudio.StageReview.Priority::get_To
  IL_0098: ldloc.0
  IL_0099: callvirt 0x060000C2  // RuinaModStudio.StageReview.Priority::get_From
  IL_009E: bge.s IL_00AB
  IL_00A0: ldstr 0x70004426  // "结束幕不能早于开始幕。"
  IL_00A5: newobj 0x0A000137  // System.Exception::.ctor
  IL_00AA: throw
  IL_00AB: ldloc.0
  IL_00AC: ret
.end

.method 0x0600017D <>c__DisplayClass73_1::<Brain>b__11
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04000158  // <>c__DisplayClass73_1::CS$<>8__locals1
  IL_0006: ldfld 0x0400013F  // <>c__DisplayClass73_0::rules
  IL_000B: ldarg.0
  IL_000C: ldfld 0x04000156  // <>c__DisplayClass73_1::read
  IL_0011: callvirt 0x0A00026B  // ::Remove
  IL_0016: pop
  IL_0017: ldarg.0
  IL_0018: ldfld 0x04000158  // <>c__DisplayClass73_1::CS$<>8__locals1
  IL_001D: ldfld 0x04000142  // <>c__DisplayClass73_0::group
  IL_0022: callvirt 0x0A000031  // Avalonia.Controls.Panel::get_Children
  IL_0027: ldarg.0
  IL_0028: ldfld 0x04000157  // <>c__DisplayClass73_1::card
  IL_002D: callvirt 0x0A00023D  // ::Remove
  IL_0032: pop
  IL_0033: ret
.end

.method 0x0600017E <>c__DisplayClass73_2::.ctor
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x0A00001A  // System.Object::.ctor
  IL_0006: ret
.end

.method 0x0600017F <>c__DisplayClass73_2::<Brain>b__14
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: call 0x06000059  // RuinaModStudio.StageReview.Forge::Id
  IL_0006: ldarg.0
  IL_0007: ldfld 0x04000159  // <>c__DisplayClass73_2::i
  IL_000C: ceq
  IL_000E: ret
.end

.method 0x06000180 <>c__DisplayClass73_2::<Brain>b__15
.header 0x3013 5 0x0
  IL_0000: ldarg.1
  IL_0001: callvirt 0x060000C0  // RuinaModStudio.StageReview.Priority::get_Card
  IL_0006: ldarg.0
  IL_0007: ldfld 0x04000159  // <>c__DisplayClass73_2::i
  IL_000C: bne.un.s IL_0055
  IL_000E: ldarg.1
  IL_000F: ldarg.0
  IL_0010: ldfld 0x0400015A  // <>c__DisplayClass73_2::CS$<>8__locals2
  IL_0015: ldfld 0x04000143  // <>c__DisplayClass73_0::s
  IL_001A: ldfld 0x04000077  // RuinaModStudio.StageReview.Strategy::Round
  IL_001F: ldarg.0
  IL_0020: ldfld 0x0400015A  // <>c__DisplayClass73_2::CS$<>8__locals2
  IL_0025: ldfld 0x04000143  // <>c__DisplayClass73_0::s
  IL_002A: ldfld 0x04000078  // RuinaModStudio.StageReview.Strategy::Wave
  IL_002F: ldarg.0
  IL_0030: ldfld 0x0400015A  // <>c__DisplayClass73_2::CS$<>8__locals2
  IL_0035: ldfld 0x04000143  // <>c__DisplayClass73_0::s
  IL_003A: ldfld 0x04000079  // RuinaModStudio.StageReview.Strategy::HP
  IL_003F: ldarg.0
  IL_0040: ldfld 0x0400015A  // <>c__DisplayClass73_2::CS$<>8__locals2
  IL_0045: ldfld 0x04000143  // <>c__DisplayClass73_0::s
  IL_004A: ldfld 0x0400007A  // RuinaModStudio.StageReview.Strategy::Light
  IL_004F: callvirt 0x060000D0  // RuinaModStudio.StageReview.Priority::Match
  IL_0054: ret
  IL_0055: ldc.i4.0
  IL_0056: ret
.end

.method 0x06000181 <>c__DisplayClass73_3::.ctor
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x0A00001A  // System.Object::.ctor
  IL_0006: ret
.end

.method 0x06000182 <>c__DisplayClass73_3::<Brain>b__22
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: call 0x06000059  // RuinaModStudio.StageReview.Forge::Id
  IL_0006: ldarg.0
  IL_0007: ldfld 0x0400015B  // <>c__DisplayClass73_3::r
  IL_000C: callvirt 0x060000C0  // RuinaModStudio.StageReview.Priority::get_Card
  IL_0011: ceq
  IL_0013: ret
.end

.method 0x060001E1 <<Browse>b__0>d::MoveNext
.header 0x301b 11 0x1100005d
  IL_0000: ldarg.0
  IL_0001: ldfld 0x040001A0  // <<Browse>b__0>d::<>1__state
  IL_0006: stloc.0
  IL_0007: ldarg.0
  IL_0008: ldfld 0x040001A2  // <<Browse>b__0>d::<>4__this
  IL_000D: stloc.1
  IL_000E: ldloc.0
  IL_000F: pop
  IL_0010: nop
  IL_0011: ldloc.0
  IL_0012: brfalse IL_00AD
  IL_0017: ldloc.1
  IL_0018: ldfld 0x040000DB  // <>c__DisplayClass54_0::<>4__this
  IL_001D: call 0x0A000275  // Avalonia.Controls.TopLevel::get_StorageProvider
  IL_0022: newobj 0x0A000276  // Avalonia.Platform.Storage.FilePickerOpenOptions::.ctor
  IL_0027: stloc.s 4
  IL_0029: ldloc.s 4
  IL_002B: ldstr 0x7000463E  // "选择本地素材"
  IL_0030: callvirt 0x0A000277  // Avalonia.Platform.Storage.PickerOptions::set_Title
  IL_0035: ldloc.s 4
  IL_0037: ldc.i4.1
  IL_0038: newarr 0x0100005E  // Avalonia.Platform.Storage.FilePickerFileType
  IL_003D: dup
  IL_003E: ldc.i4.0
  IL_003F: ldloc.1
  IL_0040: ldfld 0x040000DC  // <>c__DisplayClass54_0::ext
  IL_0045: newobj 0x0A000278  // Avalonia.Platform.Storage.FilePickerFileType::.ctor
  IL_004A: stloc.s 5
  IL_004C: ldloc.s 5
  IL_004E: ldc.i4.1
  IL_004F: newarr 0x0100006A  // System.String
  IL_0054: dup
  IL_0055: ldc.i4.0
  IL_0056: ldstr 0x7000464C  // "*."
  IL_005B: ldloc.1
  IL_005C: ldfld 0x040000DC  // <>c__DisplayClass54_0::ext
  IL_0061: call 0x0A000088  // System.String::Concat
  IL_0066: stelem.ref
  IL_0067: callvirt 0x0A000279  // Avalonia.Platform.Storage.FilePickerFileType::set_Patterns
  IL_006C: ldloc.s 5
  IL_006E: stelem.ref
  IL_006F: callvirt 0x0A00027A  // Avalonia.Platform.Storage.FilePickerOpenOptions::set_FileTypeFilter
  IL_0074: ldloc.s 4
  IL_0076: callvirt 0x0A00027B  // Avalonia.Platform.Storage.IStorageProvider::OpenFilePickerAsync
  IL_007B: callvirt 0x0A00027C  // ::GetAwaiter
  IL_0080: stloc.3
  IL_0081: ldloca.s 3
  IL_0083: call 0x0A00027D  // ::get_IsCompleted
  IL_0088: brtrue.s IL_00C9
  IL_008A: ldarg.0
  IL_008B: ldc.i4.0
  IL_008C: dup
  IL_008D: stloc.0
  IL_008E: stfld 0x040001A0  // <<Browse>b__0>d::<>1__state
  IL_0093: ldarg.0
  IL_0094: ldloc.3
  IL_0095: stfld 0x040001A3  // <<Browse>b__0>d::<>u__1
  IL_009A: ldarg.0
  IL_009B: ldflda 0x040001A1  // <<Browse>b__0>d::<>t__builder
  IL_00A0: ldloca.s 3
  IL_00A2: ldarg.0
  IL_00A3: call 0x2B00008D  // System.Runtime.CompilerServices.AsyncVoidMethodBuilder::AwaitUnsafeOnCompleted
  IL_00A8: leave IL_013C
  IL_00AD: ldarg.0
  IL_00AE: ldfld 0x040001A3  // <<Browse>b__0>d::<>u__1
  IL_00B3: stloc.3
  IL_00B4: ldarg.0
  IL_00B5: ldflda 0x040001A3  // <<Browse>b__0>d::<>u__1
  IL_00BA: initobj 0x1B000084
  IL_00C0: ldarg.0
  IL_00C1: ldc.i4.m1
  IL_00C2: dup
  IL_00C3: stloc.0
  IL_00C4: stfld 0x040001A0  // <<Browse>b__0>d::<>1__state
  IL_00C9: ldloca.s 3
  IL_00CB: call 0x0A00027E  // ::GetResult
  IL_00D0: call 0x2B00008E  // System.Linq.Enumerable::FirstOrDefault
  IL_00D5: dup
  IL_00D6: brtrue.s IL_00DC
  IL_00D8: pop
  IL_00D9: ldnull
  IL_00DA: br.s IL_00E1
  IL_00DC: call 0x0A000280  // Avalonia.Platform.Storage.StorageProviderExtensions::TryGetLocalPath
  IL_00E1: stloc.2
  IL_00E2: ldloc.2
  IL_00E3: brfalse.s IL_00F1
  IL_00E5: ldloc.1
  IL_00E6: ldfld 0x040000DD  // <>c__DisplayClass54_0::box
  IL_00EB: ldloc.2
  IL_00EC: callvirt 0x0A000131  // Avalonia.Controls.TextBox::set_Text
  IL_00F1: leave.s IL_010E
  IL_00F3: stloc.s 6
  IL_00F5: ldloc.1
  IL_00F6: ldfld 0x040000DB  // <>c__DisplayClass54_0::<>4__this
  IL_00FB: ldfld 0x0400001F  // RuinaModStudio.StageReview.Forge::status
  IL_0100: ldloc.s 6
  IL_0102: callvirt 0x0A000087  // System.Exception::get_Message
  IL_0107: callvirt 0x0A00008D  // Avalonia.Controls.TextBlock::set_Text
  IL_010C: leave.s IL_010E
  IL_010E: leave.s IL_0129
  IL_0110: stloc.s 7
  IL_0112: ldarg.0
  IL_0113: ldc.i4.s -2
  IL_0115: stfld 0x040001A0  // <<Browse>b__0>d::<>1__state
  IL_011A: ldarg.0
  IL_011B: ldflda 0x040001A1  // <<Browse>b__0>d::<>t__builder
  IL_0120: ldloc.s 7
  IL_0122: call 0x0A000212  // System.Runtime.CompilerServices.AsyncVoidMethodBuilder::SetException
  IL_0127: leave.s IL_013C
  IL_0129: ldarg.0
  IL_012A: ldc.i4.s -2
  IL_012C: stfld 0x040001A0  // <<Browse>b__0>d::<>1__state
  IL_0131: ldarg.0
  IL_0132: ldflda 0x040001A1  // <<Browse>b__0>d::<>t__builder
  IL_0137: call 0x0A000213  // System.Runtime.CompilerServices.AsyncVoidMethodBuilder::SetResult
  IL_013C: ret
.eh.fat 0 17 226 243 27 16777252
.eh.fat 0 14 258 272 25 16777252
.end

.method 0x060001E2 <<Browse>b__0>d::SetStateMachine
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldflda 0x040001A1  // <<Browse>b__0>d::<>t__builder
  IL_0006: ldarg.1
  IL_0007: call 0x0A000214  // System.Runtime.CompilerServices.AsyncVoidMethodBuilder::SetStateMachine
  IL_000C: ret
.end

.method 0x060001E3 <<Attach>b__1>d::MoveNext
.header 0x301b 6 0x1100005e
  IL_0000: ldarg.0
  IL_0001: ldfld 0x040001A4  // <<Attach>b__1>d::<>1__state
  IL_0006: stloc.0
  IL_0007: ldarg.0
  IL_0008: ldfld 0x040001A6  // <<Attach>b__1>d::<>4__this
  IL_000D: stloc.1
  IL_000E: ldloc.0
  IL_000F: pop
  IL_0010: nop
  IL_0011: ldloc.0
  IL_0012: brfalse IL_00AF
  IL_0017: ldloc.1
  IL_0018: ldfld 0x040000DE  // <>c__DisplayClass5_0::w
  IL_001D: ldstr 0x70000D07  // "_project"
  IL_0022: call 0x2B00002B  // RuinaModStudio.StageReview.Forge::Get
  IL_0027: stloc.2
  IL_0028: ldloc.2
  IL_0029: brtrue.s IL_0036
  IL_002B: ldstr 0x70004652  // "请先打开一个工程。"
  IL_0030: newobj 0x0A000137  // System.Exception::.ctor
  IL_0035: throw
  IL_0036: ldloc.1
  IL_0037: ldfld 0x040000DE  // <>c__DisplayClass5_0::w
  IL_003C: ldloc.2
  IL_003D: ldsfld 0x04000019  // RuinaModStudio.StageReview.Forge::Keys
  IL_0042: ldloc.1
  IL_0043: ldfld 0x040000DF  // <>c__DisplayClass5_0::<>9__3
  IL_0048: dup
  IL_0049: brtrue.s IL_0061
  IL_004B: pop
  IL_004C: ldloc.1
  IL_004D: ldloc.1
  IL_004E: ldftn 0x06000136  // <>c__DisplayClass5_0::<Attach>b__3
  IL_0054: newobj 0x0A00006A  // ::.ctor
  IL_0059: dup
  IL_005A: stloc.3
  IL_005B: stfld 0x040000DF  // <>c__DisplayClass5_0::<>9__3
  IL_0060: ldloc.3
  IL_0061: call 0x2B00008F  // System.Linq.Enumerable::Select
  IL_0066: call 0x2B000090  // System.Linq.Enumerable::ToArray
  IL_006B: newobj 0x0600003B  // RuinaModStudio.StageReview.Forge::.ctor
  IL_0070: ldloc.1
  IL_0071: ldfld 0x040000DE  // <>c__DisplayClass5_0::w
  IL_0076: callvirt 0x0A00020D  // Avalonia.Controls.Window::ShowDialog
  IL_007B: callvirt 0x0A00020E  // System.Threading.Tasks.Task::GetAwaiter
  IL_0080: stloc.s 4
  IL_0082: ldloca.s 4
  IL_0084: call 0x0A00020F  // System.Runtime.CompilerServices.TaskAwaiter::get_IsCompleted
  IL_0089: brtrue.s IL_00CC
  IL_008B: ldarg.0
  IL_008C: ldc.i4.0
  IL_008D: dup
  IL_008E: stloc.0
  IL_008F: stfld 0x040001A4  // <<Attach>b__1>d::<>1__state
  IL_0094: ldarg.0
  IL_0095: ldloc.s 4
  IL_0097: stfld 0x040001A7  // <<Attach>b__1>d::<>u__1
  IL_009C: ldarg.0
  IL_009D: ldflda 0x040001A5  // <<Attach>b__1>d::<>t__builder
  IL_00A2: ldloca.s 4
  IL_00A4: ldarg.0
  IL_00A5: call 0x2B000091  // System.Runtime.CompilerServices.AsyncVoidMethodBuilder::AwaitUnsafeOnCompleted
  IL_00AA: leave IL_0130
  IL_00AF: ldarg.0
  IL_00B0: ldfld 0x040001A7  // <<Attach>b__1>d::<>u__1
  IL_00B5: stloc.s 4
  IL_00B7: ldarg.0
  IL_00B8: ldflda 0x040001A7  // <<Attach>b__1>d::<>u__1
  IL_00BD: initobj 0x0100002C  // System.Runtime.CompilerServices.TaskAwaiter
  IL_00C3: ldarg.0
  IL_00C4: ldc.i4.m1
  IL_00C5: dup
  IL_00C6: stloc.0
  IL_00C7: stfld 0x040001A4  // <<Attach>b__1>d::<>1__state
  IL_00CC: ldloca.s 4
  IL_00CE: call 0x0A000211  // System.Runtime.CompilerServices.TaskAwaiter::GetResult
  IL_00D3: leave.s IL_0102
  IL_00D5: stloc.s 5
  IL_00D7: ldloc.1
  IL_00D8: ldfld 0x040000DE  // <>c__DisplayClass5_0::w
  IL_00DD: ldstr 0x70004666  // "StatusText"
  IL_00E2: call 0x2B000092  // RuinaModStudio.StageReview.Forge::Get
  IL_00E7: stloc.s 6
  IL_00E9: ldloc.s 6
  IL_00EB: brfalse.s IL_0100
  IL_00ED: ldloc.s 6
  IL_00EF: ldloc.s 5
  IL_00F1: callvirt 0x0A00013E  // System.Exception::GetBaseException
  IL_00F6: callvirt 0x0A000087  // System.Exception::get_Message
  IL_00FB: callvirt 0x0A00008D  // Avalonia.Controls.TextBlock::set_Text
  IL_0100: leave.s IL_0102
  IL_0102: leave.s IL_011D
  IL_0104: stloc.s 7
  IL_0106: ldarg.0
  IL_0107: ldc.i4.s -2
  IL_0109: stfld 0x040001A4  // <<Attach>b__1>d::<>1__state
  IL_010E: ldarg.0
  IL_010F: ldflda 0x040001A5  // <<Attach>b__1>d::<>t__builder
  IL_0114: ldloc.s 7
  IL_0116: call 0x0A000212  // System.Runtime.CompilerServices.AsyncVoidMethodBuilder::SetException
  IL_011B: leave.s IL_0130
  IL_011D: ldarg.0
  IL_011E: ldc.i4.s -2
  IL_0120: stfld 0x040001A4  // <<Attach>b__1>d::<>1__state
  IL_0125: ldarg.0
  IL_0126: ldflda 0x040001A5  // <<Attach>b__1>d::<>t__builder
  IL_012B: call 0x0A000213  // System.Runtime.CompilerServices.AsyncVoidMethodBuilder::SetResult
  IL_0130: ret
.eh.small 0 17 196 213 45 16777252
.eh.small 0 14 246 260 25 16777252
.end

.method 0x060001E4 <<Attach>b__1>d::SetStateMachine
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldflda 0x040001A5  // <<Attach>b__1>d::<>t__builder
  IL_0006: ldarg.1
  IL_0007: call 0x0A000214  // System.Runtime.CompilerServices.AsyncVoidMethodBuilder::SetStateMachine
  IL_000C: ret
.end
