
.method 0x06000017 RuinaModStudio.StageReview.Preview::Brush
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x0A00008A  // Avalonia.Media.Color::Parse
  IL_0006: ldc.r8 0x1.0000000000000p+0
  IL_000F: newobj 0x0A00008B  // Avalonia.Media.SolidColorBrush::.ctor
  IL_0014: ret
.end

.method 0x06000018 RuinaModStudio.StageReview.Preview::Label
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
  IL_0015: call 0x06000017  // RuinaModStudio.StageReview.Preview::Brush
  IL_001A: callvirt 0x0A00008F  // Avalonia.Controls.TextBlock::set_Foreground
  IL_001F: dup
  IL_0020: ldc.i4.1
  IL_0021: callvirt 0x0A000090  // Avalonia.Controls.TextBlock::set_TextWrapping
  IL_0026: dup
  IL_0027: ldc.i4.2
  IL_0028: callvirt 0x0A000091  // Avalonia.Layout.Layoutable::set_VerticalAlignment
  IL_002D: ret
.end

.method 0x06000019 RuinaModStudio.StageReview.Preview::Set
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: call 0x0A000092  // Avalonia.Controls.Canvas::SetLeft
  IL_0007: ldarg.0
  IL_0008: ldarg.2
  IL_0009: call 0x0A000093  // Avalonia.Controls.Canvas::SetTop
  IL_000E: ret
.end

.method 0x0600001A RuinaModStudio.StageReview.Preview::At
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: ldarg.2
  IL_0002: call 0x0A000094  // Avalonia.Controls.Grid::SetRow
  IL_0007: ldarg.1
  IL_0008: ldarg.3
  IL_0009: call 0x0A000095  // Avalonia.Controls.Grid::SetColumn
  IL_000E: ldarg.0
  IL_000F: callvirt 0x0A000031  // Avalonia.Controls.Panel::get_Children
  IL_0014: ldarg.1
  IL_0015: callvirt 0x0A00003F  // ::Add
  IL_001A: ret
.end

.method 0x0600001B RuinaModStudio.StageReview.Preview::Overlay
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: ldarg.2
  IL_0002: ldarg.3
  IL_0003: call 0x06000019  // RuinaModStudio.StageReview.Preview::Set
  IL_0008: ldarg.0
  IL_0009: ldfld 0x0400000D  // RuinaModStudio.StageReview.Preview::stage
  IL_000E: callvirt 0x0A000031  // Avalonia.Controls.Panel::get_Children
  IL_0013: ldarg.1
  IL_0014: callvirt 0x0A00003F  // ::Add
  IL_0019: ret
.end

.method 0x0600001C RuinaModStudio.StageReview.Preview::.ctor
.header 0x3013 6 0x1100000a
  IL_0000: ldarg.0
  IL_0001: call 0x0A000096  // System.StringComparer::get_OrdinalIgnoreCase
  IL_0006: newobj 0x0A000097  // ::.ctor
  IL_000B: stfld 0x0400000C  // RuinaModStudio.StageReview.Preview::cache
  IL_0010: ldarg.0
  IL_0011: newobj 0x0A000098  // Avalonia.Controls.Canvas::.ctor
  IL_0016: dup
  IL_0017: ldc.r8 0x1.c200000000000p+9
  IL_0020: callvirt 0x0A000099  // Avalonia.Layout.Layoutable::set_Height
  IL_0025: dup
  IL_0026: ldc.i4.1
  IL_0027: callvirt 0x0A00009A  // Avalonia.Visual::set_ClipToBounds
  IL_002C: dup
  IL_002D: ldstr 0x700003E5  // "#161922"
  IL_0032: call 0x06000017  // RuinaModStudio.StageReview.Preview::Brush
  IL_0037: callvirt 0x0A00009B  // Avalonia.Controls.Panel::set_Background
  IL_003C: stfld 0x0400000D  // RuinaModStudio.StageReview.Preview::stage
  IL_0041: ldarg.0
  IL_0042: ldstr 0x7000015F  // ""
  IL_0047: ldc.r8 0x1.a000000000000p+3
  IL_0050: ldstr 0x700003F5  // "#CECBC4"
  IL_0055: call 0x06000018  // RuinaModStudio.StageReview.Preview::Label
  IL_005A: stfld 0x0400000E  // RuinaModStudio.StageReview.Preview::summary
  IL_005F: ldarg.0
  IL_0060: ldstr 0x7000015F  // ""
  IL_0065: ldc.r8 0x1.e000000000000p+3
  IL_006E: ldstr 0x70000405  // "#F3CE91"
  IL_0073: call 0x06000018  // RuinaModStudio.StageReview.Preview::Label
  IL_0078: stfld 0x0400000F  // RuinaModStudio.StageReview.Preview::counter
  IL_007D: ldarg.0
  IL_007E: ldstr 0x7000015F  // ""
  IL_0083: ldc.r8 0x1.a000000000000p+3
  IL_008C: ldstr 0x70000415  // "#E8D5B4"
  IL_0091: call 0x06000018  // RuinaModStudio.StageReview.Preview::Label
  IL_0096: stfld 0x04000010  // RuinaModStudio.StageReview.Preview::detail
  IL_009B: ldarg.0
  IL_009C: newobj 0x0A00009C  // Avalonia.Controls.CheckBox::.ctor
  IL_00A1: dup
  IL_00A2: ldstr 0x70000425  // "遮挡参考"
  IL_00A7: callvirt 0x0A000037  // Avalonia.Controls.ContentControl::set_Content
  IL_00AC: dup
  IL_00AD: ldc.i4.1
  IL_00AE: newobj 0x0A00009D  // ::.ctor
  IL_00B3: callvirt 0x0A00009E  // Avalonia.Controls.Primitives.ToggleButton::set_IsChecked
  IL_00B8: dup
  IL_00B9: ldc.i4.2
  IL_00BA: callvirt 0x0A000091  // Avalonia.Layout.Layoutable::set_VerticalAlignment
  IL_00BF: stfld 0x04000011  // RuinaModStudio.StageReview.Preview::guides
  IL_00C4: ldarg.0
  IL_00C5: newobj 0x0A00009F  // Avalonia.Controls.ComboBox::.ctor
  IL_00CA: stloc.0
  IL_00CB: ldloc.0
  IL_00CC: ldc.i4.3
  IL_00CD: newarr 0x0100006A  // System.String
  IL_00D2: dup
  IL_00D3: ldc.i4.0
  IL_00D4: ldstr 0x7000042F  // "16:10"
  IL_00D9: stelem.ref
  IL_00DA: dup
  IL_00DB: ldc.i4.1
  IL_00DC: ldstr 0x7000043B  // "16:9"
  IL_00E1: stelem.ref
  IL_00E2: dup
  IL_00E3: ldc.i4.2
  IL_00E4: ldstr 0x70000445  // "4:3"
  IL_00E9: stelem.ref
  IL_00EA: callvirt 0x0A0000A0  // Avalonia.Controls.ItemsControl::set_ItemsSource
  IL_00EF: ldloc.0
  IL_00F0: ldc.i4.0
  IL_00F1: callvirt 0x0A0000A1  // Avalonia.Controls.Primitives.SelectingItemsControl::set_SelectedIndex
  IL_00F6: ldloc.0
  IL_00F7: ldc.r8 0x1.9000000000000p+6
  IL_0100: callvirt 0x0A0000A2  // Avalonia.Layout.Layoutable::set_Width
  IL_0105: ldloc.0
  IL_0106: stfld 0x04000012  // RuinaModStudio.StageReview.Preview::ratio
  IL_010B: ldarg.0
  IL_010C: newobj 0x0A000035  // Avalonia.Controls.Button::.ctor
  IL_0111: dup
  IL_0112: ldstr 0x7000044D  // "上一句"
  IL_0117: callvirt 0x0A000037  // Avalonia.Controls.ContentControl::set_Content
  IL_011C: stfld 0x04000013  // RuinaModStudio.StageReview.Preview::before
  IL_0121: ldarg.0
  IL_0122: newobj 0x0A000035  // Avalonia.Controls.Button::.ctor
  IL_0127: dup
  IL_0128: ldstr 0x70000455  // "下一句"
  IL_012D: callvirt 0x0A000037  // Avalonia.Controls.ContentControl::set_Content
  IL_0132: stfld 0x04000014  // RuinaModStudio.StageReview.Preview::next
  IL_0137: ldarg.0
  IL_0138: newobj 0x0A0000A3  // Avalonia.Controls.Slider::.ctor
  IL_013D: dup
  IL_013E: ldc.r8 0x0.0p+0
  IL_0147: callvirt 0x0A0000A4  // Avalonia.Controls.Primitives.RangeBase::set_Minimum
  IL_014C: dup
  IL_014D: ldc.r8 0x1.0000000000000p+0
  IL_0156: callvirt 0x0A0000A5  // Avalonia.Controls.Slider::set_TickFrequency
  IL_015B: dup
  IL_015C: ldc.i4.1
  IL_015D: callvirt 0x0A0000A6  // Avalonia.Controls.Slider::set_IsSnapToTickEnabled
  IL_0162: dup
  IL_0163: ldc.r8 0x1.1800000000000p+7
  IL_016C: callvirt 0x0A0000A7  // Avalonia.Layout.Layoutable::set_MinWidth
  IL_0171: dup
  IL_0172: ldc.i4.2
  IL_0173: callvirt 0x0A000091  // Avalonia.Layout.Layoutable::set_VerticalAlignment
  IL_0178: stfld 0x04000015  // RuinaModStudio.StageReview.Preview::pos
  IL_017D: ldarg.0
  IL_017E: newobj 0x0A0000A8  // ::.ctor
  IL_0183: stfld 0x04000016  // RuinaModStudio.StageReview.Preview::notes
  IL_0188: ldarg.0
  IL_0189: call 0x0A000096  // System.StringComparer::get_OrdinalIgnoreCase
  IL_018E: newobj 0x0A0000A9  // ::.ctor
  IL_0193: stfld 0x04000017  // RuinaModStudio.StageReview.Preview::tops
  IL_0198: ldarg.0
  IL_0199: call 0x0A0000AA  // Avalonia.Controls.Window::.ctor
  IL_019E: ldarg.0
  IL_019F: ldarg.1
  IL_01A0: stfld 0x04000009  // RuinaModStudio.StageReview.Preview::root
  IL_01A5: ldarg.0
  IL_01A6: ldarg.2
  IL_01A7: ldstr 0x70000201  // "Dialog"
  IL_01AC: call 0x0A000058  // System.Xml.Linq.XName::op_Implicit
  IL_01B1: callvirt 0x0A0000AB  // System.Xml.Linq.XContainer::Descendants
  IL_01B6: call 0x2B000019  // System.Linq.Enumerable::ToArray
  IL_01BB: stfld 0x0400000A  // RuinaModStudio.StageReview.Preview::lines
  IL_01C0: ldarg.0
  IL_01C1: ldarg.3
  IL_01C2: ldstr 0x7000045D  // "Dialogue"
  IL_01C7: call 0x0A000058  // System.Xml.Linq.XName::op_Implicit
  IL_01CC: callvirt 0x0A0000AB  // System.Xml.Linq.XContainer::Descendants
  IL_01D1: ldsfld 0x0400009F  // <>c::<>9__21_0
  IL_01D6: dup
  IL_01D7: brtrue.s IL_01F0
  IL_01D9: pop
  IL_01DA: ldsfld 0x0400009E  // <>c::<>9
  IL_01DF: ldftn 0x060000FF  // <>c::<.ctor>b__21_0
  IL_01E5: newobj 0x0A000063  // ::.ctor
  IL_01EA: dup
  IL_01EB: stsfld 0x0400009F  // <>c::<>9__21_0
  IL_01F0: call 0x2B00001A  // System.Linq.Enumerable::GroupBy
  IL_01F5: ldsfld 0x040000A0  // <>c::<>9__21_1
  IL_01FA: dup
  IL_01FB: brtrue.s IL_0214
  IL_01FD: pop
  IL_01FE: ldsfld 0x0400009E  // <>c::<>9
  IL_0203: ldftn 0x06000100  // <>c::<.ctor>b__21_1
  IL_0209: newobj 0x0A0000AC  // ::.ctor
  IL_020E: dup
  IL_020F: stsfld 0x040000A0  // <>c::<>9__21_1
  IL_0214: ldsfld 0x040000A1  // <>c::<>9__21_2
  IL_0219: dup
  IL_021A: brtrue.s IL_0233
  IL_021C: pop
  IL_021D: ldsfld 0x0400009E  // <>c::<>9
  IL_0222: ldftn 0x06000101  // <>c::<.ctor>b__21_2
  IL_0228: newobj 0x0A0000AD  // ::.ctor
  IL_022D: dup
  IL_022E: stsfld 0x040000A1  // <>c::<>9__21_2
  IL_0233: call 0x2B00001B  // System.Linq.Enumerable::ToDictionary
  IL_0238: stfld 0x0400000B  // RuinaModStudio.StageReview.Preview::effects
  IL_023D: ldarg.0
  IL_023E: ldstr 0x7000046F  // "剧情构图预览  ·  Ruina Mod Studio V1.0"
  IL_0243: call 0x0A0000AF  // Avalonia.Controls.Window::set_Title
  IL_0248: ldarg.0
  IL_0249: ldc.r8 0x1.fe00000000000p+9
  IL_0252: call 0x0A0000A2  // Avalonia.Layout.Layoutable::set_Width
  IL_0257: ldarg.0
  IL_0258: ldc.r8 0x1.7c00000000000p+9
  IL_0261: call 0x0A000099  // Avalonia.Layout.Layoutable::set_Height
  IL_0266: ldarg.0
  IL_0267: ldc.r8 0x1.4f00000000000p+9
  IL_0270: call 0x0A0000A7  // Avalonia.Layout.Layoutable::set_MinWidth
  IL_0275: ldarg.0
  IL_0276: ldc.r8 0x1.fe00000000000p+8
  IL_027F: call 0x0A0000B0  // Avalonia.Layout.Layoutable::set_MinHeight
  IL_0284: ldarg.0
  IL_0285: ldc.i4.2
  IL_0286: call 0x0A0000B1  // Avalonia.Controls.Window::set_WindowStartupLocation
  IL_028B: ldarg.0
  IL_028C: ldstr 0x700004B1  // "#171A21"
  IL_0291: call 0x06000017  // RuinaModStudio.StageReview.Preview::Brush
  IL_0296: call 0x0A0000B2  // Avalonia.Controls.Primitives.TemplatedControl::set_Background
  IL_029B: ldarg.0
  IL_029C: ldstr 0x700004C1  // "#EBE3D3"
  IL_02A1: call 0x06000017  // RuinaModStudio.StageReview.Preview::Brush
  IL_02A6: call 0x0A0000B3  // Avalonia.Controls.Primitives.TemplatedControl::set_Foreground
  IL_02AB: newobj 0x0A0000B4  // Avalonia.Controls.Grid::.ctor
  IL_02B0: dup
  IL_02B1: ldc.r8 0x1.2000000000000p+4
  IL_02BA: ldc.r8 0x1.c000000000000p+3
  IL_02C3: newobj 0x0A00003A  // Avalonia.Thickness::.ctor
  IL_02C8: callvirt 0x0A000039  // Avalonia.Layout.Layoutable::set_Margin
  IL_02CD: dup
  IL_02CE: ldstr 0x700004D1  // "Auto,*,Auto,Auto,Auto"
  IL_02D3: newobj 0x0A0000B5  // Avalonia.Controls.RowDefinitions::.ctor
  IL_02D8: callvirt 0x0A0000B6  // Avalonia.Controls.Grid::set_RowDefinitions
  IL_02DD: stloc.1
  IL_02DE: newobj 0x0A0000B4  // Avalonia.Controls.Grid::.ctor
  IL_02E3: dup
  IL_02E4: ldstr 0x700004FD  // "*,Auto,Auto"
  IL_02E9: newobj 0x0A0000B7  // Avalonia.Controls.ColumnDefinitions::.ctor
  IL_02EE: callvirt 0x0A0000B8  // Avalonia.Controls.Grid::set_ColumnDefinitions
  IL_02F3: dup
  IL_02F4: ldc.r8 0x0.0p+0
  IL_02FD: ldc.r8 0x0.0p+0
  IL_0306: ldc.r8 0x0.0p+0
  IL_030F: ldc.r8 0x1.8000000000000p+3
  IL_0318: newobj 0x0A000038  // Avalonia.Thickness::.ctor
  IL_031D: callvirt 0x0A000039  // Avalonia.Layout.Layoutable::set_Margin
  IL_0322: stloc.2
  IL_0323: ldloc.2
  IL_0324: ldarg.0
  IL_0325: ldfld 0x0400000F  // RuinaModStudio.StageReview.Preview::counter
  IL_032A: ldc.i4.0
  IL_032B: ldc.i4.0
  IL_032C: call 0x0600001A  // RuinaModStudio.StageReview.Preview::At
  IL_0331: ldarg.0
  IL_0332: ldfld 0x04000011  // RuinaModStudio.StageReview.Preview::guides
  IL_0337: ldc.r8 0x1.8000000000000p+3
  IL_0340: ldc.r8 0x0.0p+0
  IL_0349: ldc.r8 0x1.c000000000000p+3
  IL_0352: ldc.r8 0x0.0p+0
  IL_035B: newobj 0x0A000038  // Avalonia.Thickness::.ctor
  IL_0360: callvirt 0x0A000039  // Avalonia.Layout.Layoutable::set_Margin
  IL_0365: ldloc.2
  IL_0366: ldarg.0
  IL_0367: ldfld 0x04000011  // RuinaModStudio.StageReview.Preview::guides
  IL_036C: ldc.i4.0
  IL_036D: ldc.i4.1
  IL_036E: call 0x0600001A  // RuinaModStudio.StageReview.Preview::At
  IL_0373: ldloc.2
  IL_0374: ldarg.0
  IL_0375: ldfld 0x04000012  // RuinaModStudio.StageReview.Preview::ratio
  IL_037A: ldc.i4.0
  IL_037B: ldc.i4.2
  IL_037C: call 0x0600001A  // RuinaModStudio.StageReview.Preview::At
  IL_0381: ldloc.1
  IL_0382: ldloc.2
  IL_0383: ldc.i4.0
  IL_0384: ldc.i4.0
  IL_0385: call 0x0600001A  // RuinaModStudio.StageReview.Preview::At
  IL_038A: newobj 0x0A0000B9  // Avalonia.Controls.Border::.ctor
  IL_038F: dup
  IL_0390: ldstr 0x70000515  // "#0B0D12"
  IL_0395: call 0x06000017  // RuinaModStudio.StageReview.Preview::Brush
  IL_039A: callvirt 0x0A0000BA  // Avalonia.Controls.Border::set_Background
  IL_039F: dup
  IL_03A0: ldc.r8 0x1.8000000000000p+2
  IL_03A9: newobj 0x0A0000BB  // Avalonia.CornerRadius::.ctor
  IL_03AE: callvirt 0x0A0000BC  // Avalonia.Controls.Border::set_CornerRadius
  IL_03B3: dup
  IL_03B4: ldc.i4.1
  IL_03B5: callvirt 0x0A00009A  // Avalonia.Visual::set_ClipToBounds
  IL_03BA: dup
  IL_03BB: newobj 0x0A0000BD  // Avalonia.Controls.Viewbox::.ctor
  IL_03C0: dup
  IL_03C1: ldc.i4.2
  IL_03C2: callvirt 0x0A0000BE  // Avalonia.Controls.Viewbox::set_Stretch
  IL_03C7: dup
  IL_03C8: ldarg.0
  IL_03C9: ldfld 0x0400000D  // RuinaModStudio.StageReview.Preview::stage
  IL_03CE: callvirt 0x0A0000BF  // Avalonia.Controls.Viewbox::set_Child
  IL_03D3: callvirt 0x0A0000C0  // Avalonia.Controls.Decorator::set_Child
  IL_03D8: stloc.3
  IL_03D9: ldloc.1
  IL_03DA: ldloc.3
  IL_03DB: ldc.i4.1
  IL_03DC: ldc.i4.0
  IL_03DD: call 0x0600001A  // RuinaModStudio.StageReview.Preview::At
  IL_03E2: newobj 0x0A0000B4  // Avalonia.Controls.Grid::.ctor
  IL_03E7: dup
  IL_03E8: ldstr 0x70000525  // "Auto,*,Auto"
  IL_03ED: newobj 0x0A0000B7  // Avalonia.Controls.ColumnDefinitions::.ctor
  IL_03F2: callvirt 0x0A0000B8  // Avalonia.Controls.Grid::set_ColumnDefinitions
  IL_03F7: dup
  IL_03F8: ldc.r8 0x0.0p+0
  IL_0401: ldc.r8 0x1.8000000000000p+3
  IL_040A: ldc.r8 0x0.0p+0
  IL_0413: ldc.r8 0x1.8000000000000p+2
  IL_041C: newobj 0x0A000038  // Avalonia.Thickness::.ctor
  IL_0421: callvirt 0x0A000039  // Avalonia.Layout.Layoutable::set_Margin
  IL_0426: stloc.s 4
  IL_0428: ldarg.0
  IL_0429: ldfld 0x04000015  // RuinaModStudio.StageReview.Preview::pos
  IL_042E: ldc.i4.1
  IL_042F: ldarg.0
  IL_0430: ldfld 0x0400000A  // RuinaModStudio.StageReview.Preview::lines
  IL_0435: ldlen
  IL_0436: conv.i4
  IL_0437: ldc.i4.1
  IL_0438: sub
  IL_0439: call 0x0A0000C1  // System.Math::Max
  IL_043E: conv.r8
  IL_043F: callvirt 0x0A0000C2  // Avalonia.Controls.Primitives.RangeBase::set_Maximum
  IL_0444: ldarg.0
  IL_0445: ldfld 0x04000015  // RuinaModStudio.StageReview.Preview::pos
  IL_044A: ldarg.0
  IL_044B: ldfld 0x0400000A  // RuinaModStudio.StageReview.Preview::lines
  IL_0450: ldlen
  IL_0451: conv.i4
  IL_0452: ldc.i4.1
  IL_0453: cgt
  IL_0455: callvirt 0x0A0000C3  // Avalonia.Input.InputElement::set_IsEnabled
  IL_045A: ldarg.0
  IL_045B: ldfld 0x04000015  // RuinaModStudio.StageReview.Preview::pos
  IL_0460: ldc.r8 0x1.c000000000000p+3
  IL_0469: ldc.r8 0x0.0p+0
  IL_0472: newobj 0x0A00003A  // Avalonia.Thickness::.ctor
  IL_0477: callvirt 0x0A000039  // Avalonia.Layout.Layoutable::set_Margin
  IL_047C: ldloc.s 4
  IL_047E: ldarg.0
  IL_047F: ldfld 0x04000013  // RuinaModStudio.StageReview.Preview::before
  IL_0484: ldc.i4.0
  IL_0485: ldc.i4.0
  IL_0486: call 0x0600001A  // RuinaModStudio.StageReview.Preview::At
  IL_048B: ldloc.s 4
  IL_048D: ldarg.0
  IL_048E: ldfld 0x04000015  // RuinaModStudio.StageReview.Preview::pos
  IL_0493: ldc.i4.0
  IL_0494: ldc.i4.1
  IL_0495: call 0x0600001A  // RuinaModStudio.StageReview.Preview::At
  IL_049A: ldloc.s 4
  IL_049C: ldarg.0
  IL_049D: ldfld 0x04000014  // RuinaModStudio.StageReview.Preview::next
  IL_04A2: ldc.i4.0
  IL_04A3: ldc.i4.2
  IL_04A4: call 0x0600001A  // RuinaModStudio.StageReview.Preview::At
  IL_04A9: ldloc.1
  IL_04AA: ldloc.s 4
  IL_04AC: ldc.i4.2
  IL_04AD: ldc.i4.0
  IL_04AE: call 0x0600001A  // RuinaModStudio.StageReview.Preview::At
  IL_04B3: ldloc.1
  IL_04B4: ldarg.0
  IL_04B5: ldfld 0x0400000E  // RuinaModStudio.StageReview.Preview::summary
  IL_04BA: ldc.i4.3
  IL_04BB: ldc.i4.0
  IL_04BC: call 0x0600001A  // RuinaModStudio.StageReview.Preview::At
  IL_04C1: ldarg.0
  IL_04C2: ldfld 0x04000010  // RuinaModStudio.StageReview.Preview::detail
  IL_04C7: ldc.r8 0x0.0p+0
  IL_04D0: ldc.r8 0x1.4000000000000p+2
  IL_04D9: ldc.r8 0x0.0p+0
  IL_04E2: ldc.r8 0x0.0p+0
  IL_04EB: newobj 0x0A000038  // Avalonia.Thickness::.ctor
  IL_04F0: callvirt 0x0A000039  // Avalonia.Layout.Layoutable::set_Margin
  IL_04F5: ldloc.1
  IL_04F6: ldarg.0
  IL_04F7: ldfld 0x04000010  // RuinaModStudio.StageReview.Preview::detail
  IL_04FC: ldc.i4.4
  IL_04FD: ldc.i4.0
  IL_04FE: call 0x0600001A  // RuinaModStudio.StageReview.Preview::At
  IL_0503: ldarg.0
  IL_0504: ldloc.1
  IL_0505: call 0x0A000037  // Avalonia.Controls.ContentControl::set_Content
  IL_050A: ldarg.0
  IL_050B: ldfld 0x04000013  // RuinaModStudio.StageReview.Preview::before
  IL_0510: ldarg.0
  IL_0511: ldftn 0x06000021  // RuinaModStudio.StageReview.Preview::<.ctor>b__21_3
  IL_0517: newobj 0x0A00003D  // ::.ctor
  IL_051C: callvirt 0x0A00003E  // Avalonia.Controls.Button::add_Click
  IL_0521: ldarg.0
  IL_0522: ldfld 0x04000014  // RuinaModStudio.StageReview.Preview::next
  IL_0527: ldarg.0
  IL_0528: ldftn 0x06000022  // RuinaModStudio.StageReview.Preview::<.ctor>b__21_4
  IL_052E: newobj 0x0A00003D  // ::.ctor
  IL_0533: callvirt 0x0A00003E  // Avalonia.Controls.Button::add_Click
  IL_0538: ldarg.0
  IL_0539: ldfld 0x04000015  // RuinaModStudio.StageReview.Preview::pos
  IL_053E: ldarg.0
  IL_053F: ldftn 0x06000023  // RuinaModStudio.StageReview.Preview::<.ctor>b__21_5
  IL_0545: newobj 0x0A0000C4  // ::.ctor
  IL_054A: callvirt 0x0A0000C5  // Avalonia.Controls.Primitives.RangeBase::add_ValueChanged
  IL_054F: ldarg.0
  IL_0550: ldfld 0x04000012  // RuinaModStudio.StageReview.Preview::ratio
  IL_0555: ldarg.0
  IL_0556: ldftn 0x06000024  // RuinaModStudio.StageReview.Preview::<.ctor>b__21_6
  IL_055C: newobj 0x0A0000C6  // ::.ctor
  IL_0561: callvirt 0x0A0000C7  // Avalonia.Controls.Primitives.SelectingItemsControl::add_SelectionChanged
  IL_0566: ldarg.0
  IL_0567: ldfld 0x04000011  // RuinaModStudio.StageReview.Preview::guides
  IL_056C: ldarg.0
  IL_056D: ldftn 0x06000025  // RuinaModStudio.StageReview.Preview::<.ctor>b__21_7
  IL_0573: newobj 0x0A00003D  // ::.ctor
  IL_0578: callvirt 0x0A0000C8  // Avalonia.Controls.Primitives.ToggleButton::add_IsCheckedChanged
  IL_057D: ldarg.0
  IL_057E: ldarg.0
  IL_057F: ldftn 0x06000026  // RuinaModStudio.StageReview.Preview::<.ctor>b__21_8
  IL_0585: newobj 0x0A0000C9  // ::.ctor
  IL_058A: call 0x0A0000CA  // Avalonia.Input.InputElement::add_KeyDown
  IL_058F: ldarg.0
  IL_0590: ldarg.s 4
  IL_0592: ldc.i4.1
  IL_0593: call 0x0600001D  // RuinaModStudio.StageReview.Preview::Seek
  IL_0598: ret
.end

.method 0x0600001D RuinaModStudio.StageReview.Preview::Seek
.header 0x3013 4 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x0400000A  // RuinaModStudio.StageReview.Preview::lines
  IL_0006: ldlen
  IL_0007: brtrue.s IL_000A
  IL_0009: ret
  IL_000A: ldarg.1
  IL_000B: ldc.i4.0
  IL_000C: ldarg.0
  IL_000D: ldfld 0x0400000A  // RuinaModStudio.StageReview.Preview::lines
  IL_0012: ldlen
  IL_0013: conv.i4
  IL_0014: ldc.i4.1
  IL_0015: sub
  IL_0016: call 0x0A0000CB  // System.Math::Clamp
  IL_001B: starg.s 1
  IL_001D: ldarg.2
  IL_001E: brtrue.s IL_002A
  IL_0020: ldarg.1
  IL_0021: ldarg.0
  IL_0022: ldfld 0x04000018  // RuinaModStudio.StageReview.Preview::index
  IL_0027: bne.un.s IL_002A
  IL_0029: ret
  IL_002A: ldarg.0
  IL_002B: ldarg.1
  IL_002C: stfld 0x04000018  // RuinaModStudio.StageReview.Preview::index
  IL_0031: ldarg.0
  IL_0032: ldfld 0x04000015  // RuinaModStudio.StageReview.Preview::pos
  IL_0037: ldarg.1
  IL_0038: conv.r8
  IL_0039: callvirt 0x0A0000CC  // Avalonia.Controls.Primitives.RangeBase::set_Value
  IL_003E: ldarg.0
  IL_003F: ldfld 0x04000013  // RuinaModStudio.StageReview.Preview::before
  IL_0044: ldarg.1
  IL_0045: ldc.i4.0
  IL_0046: cgt
  IL_0048: callvirt 0x0A0000C3  // Avalonia.Input.InputElement::set_IsEnabled
  IL_004D: ldarg.0
  IL_004E: ldfld 0x04000014  // RuinaModStudio.StageReview.Preview::next
  IL_0053: ldarg.1
  IL_0054: ldarg.0
  IL_0055: ldfld 0x0400000A  // RuinaModStudio.StageReview.Preview::lines
  IL_005A: ldlen
  IL_005B: conv.i4
  IL_005C: ldc.i4.1
  IL_005D: sub
  IL_005E: clt
  IL_0060: callvirt 0x0A0000C3  // Avalonia.Input.InputElement::set_IsEnabled
  IL_0065: ldarg.0
  IL_0066: call 0x0600001F  // RuinaModStudio.StageReview.Preview::Paint
  IL_006B: ret
.end

.method 0x0600001E RuinaModStudio.StageReview.Preview::Pic
.header 0x301b 5 0x1100000b
  IL_0000: ldarg.2
  IL_0001: call 0x0A000043  // System.String::IsNullOrWhiteSpace
  IL_0006: brfalse.s IL_000A
  IL_0008: ldnull
  IL_0009: ret
  IL_000A: ldarg.2
  IL_000B: call 0x0A0000CD  // System.IO.Path::HasExtension
  IL_0010: brtrue.s IL_001F
  IL_0012: ldarg.2
  IL_0013: ldstr 0x7000053D  // ".png"
  IL_0018: call 0x0A000088  // System.String::Concat
  IL_001D: starg.s 2
  IL_001F: ldarg.2
  IL_0020: call 0x0A0000CE  // System.IO.Path::GetFileName
  IL_0025: ldarg.2
  IL_0026: call 0x0A00004C  // System.String::op_Inequality
  IL_002B: brfalse.s IL_003F
  IL_002D: ldarg.0
  IL_002E: ldfld 0x04000016  // RuinaModStudio.StageReview.Preview::notes
  IL_0033: ldstr 0x70000547  // "请核对本地资源名"
  IL_0038: callvirt 0x0A0000CF  // ::Add
  IL_003D: ldnull
  IL_003E: ret
  IL_003F: ldarg.0
  IL_0040: ldfld 0x04000009  // RuinaModStudio.StageReview.Preview::root
  IL_0045: ldstr 0x70000559  // "Resource/"
  IL_004A: ldarg.1
  IL_004B: ldstr 0x7000056D  // "/"
  IL_0050: ldarg.2
  IL_0051: call 0x0A0000D0  // System.String::Concat
  IL_0056: call 0x06000012  // RuinaModStudio.StageReview.Tools::Local
  IL_005B: stloc.0
  IL_005C: ldloc.0
  IL_005D: brtrue.s IL_0077
  IL_005F: ldarg.0
  IL_0060: ldfld 0x04000016  // RuinaModStudio.StageReview.Preview::notes
  IL_0065: ldstr 0x70000571  // "未找到本地图片 "
  IL_006A: ldarg.2
  IL_006B: call 0x0A000088  // System.String::Concat
  IL_0070: callvirt 0x0A0000CF  // ::Add
  IL_0075: ldnull
  IL_0076: ret
  IL_0077: ldarg.3
  IL_0078: brtrue.s IL_0081
  IL_007A: ldstr 0x70000583  // "lit:"
  IL_007F: br.s IL_0086
  IL_0081: ldstr 0x7000058D  // "dim:"
  IL_0086: ldloc.0
  IL_0087: call 0x0A000088  // System.String::Concat
  IL_008C: stloc.1
  IL_008D: ldarg.0
  IL_008E: ldfld 0x0400000C  // RuinaModStudio.StageReview.Preview::cache
  IL_0093: ldloc.1
  IL_0094: ldloca.s 2
  IL_0096: callvirt 0x0A0000D1  // ::TryGetValue
  IL_009B: brfalse.s IL_009F
  IL_009D: ldloc.2
  IL_009E: ret
  IL_009F: ldloc.0
  IL_00A0: call 0x0A000051  // System.IO.File::OpenRead
  IL_00A5: stloc.3
  IL_00A6: ldloc.3
  IL_00A7: callvirt 0x0A0000D2  // System.IO.Stream::get_Length
  IL_00AC: ldc.i4 33554432
  IL_00B1: conv.i8
  IL_00B2: ble.s IL_00D2
  IL_00B4: ldarg.0
  IL_00B5: ldfld 0x04000016  // RuinaModStudio.StageReview.Preview::notes
  IL_00BA: ldstr 0x70000597  // "图片超过预览限制 "
  IL_00BF: ldarg.2
  IL_00C0: call 0x0A000088  // System.String::Concat
  IL_00C5: callvirt 0x0A0000CF  // ::Add
  IL_00CA: ldnull
  IL_00CB: stloc.s 4
  IL_00CD: leave IL_02E4
  IL_00D2: ldloc.3
  IL_00D3: call 0x0A0000D3  // SkiaSharp.SKCodec::Create
  IL_00D8: stloc.s 5
  IL_00DA: ldloc.s 5
  IL_00DC: brfalse.s IL_0109
  IL_00DE: ldloc.s 5
  IL_00E0: callvirt 0x0A0000D4  // SkiaSharp.SKCodec::get_Info
  IL_00E5: stloc.s 6
  IL_00E7: ldloca.s 6
  IL_00E9: call 0x0A0000D5  // SkiaSharp.SKImageInfo::get_Width
  IL_00EE: conv.i8
  IL_00EF: ldloc.s 5
  IL_00F1: callvirt 0x0A0000D4  // SkiaSharp.SKCodec::get_Info
  IL_00F6: stloc.s 6
  IL_00F8: ldloca.s 6
  IL_00FA: call 0x0A0000D6  // SkiaSharp.SKImageInfo::get_Height
  IL_00FF: conv.i8
  IL_0100: mul
  IL_0101: ldc.i4 8388608
  IL_0106: conv.i8
  IL_0107: ble.s IL_0127
  IL_0109: ldarg.0
  IL_010A: ldfld 0x04000016  // RuinaModStudio.StageReview.Preview::notes
  IL_010F: ldstr 0x700005AB  // "图片尺寸或格式需复核 "
  IL_0114: ldarg.2
  IL_0115: call 0x0A000088  // System.String::Concat
  IL_011A: callvirt 0x0A0000CF  // ::Add
  IL_011F: ldnull
  IL_0120: stloc.s 4
  IL_0122: leave IL_02E4
  IL_0127: leave.s IL_0135
  IL_0129: ldloc.s 5
  IL_012B: brfalse.s IL_0134
  IL_012D: ldloc.s 5
  IL_012F: callvirt 0x0A000011  // System.IDisposable::Dispose
  IL_0134: endfinally
  IL_0135: ldarg.1
  IL_0136: ldstr 0x700005C3  // "StoryStanding"
  IL_013B: call 0x0A00004A  // System.String::op_Equality
  IL_0140: brfalse IL_01CB
  IL_0145: ldarg.0
  IL_0146: ldfld 0x04000017  // RuinaModStudio.StageReview.Preview::tops
  IL_014B: ldarg.2
  IL_014C: callvirt 0x0A0000D7  // ::ContainsKey
  IL_0151: brtrue.s IL_01CB
  IL_0153: ldloc.0
  IL_0154: call 0x0A0000D8  // SkiaSharp.SKBitmap::Decode
  IL_0159: stloc.s 7
  IL_015B: ldloc.s 7
  IL_015D: brfalse.s IL_01BD
  IL_015F: ldc.i4.0
  IL_0160: stloc.s 8
  IL_0162: br.s IL_01A4
  IL_0164: ldc.i4.0
  IL_0165: stloc.s 9
  IL_0167: ldc.i4.0
  IL_0168: stloc.s 10
  IL_016A: br.s IL_018F
  IL_016C: ldloc.s 7
  IL_016E: ldloc.s 10
  IL_0170: ldloc.s 8
  IL_0172: callvirt 0x0A0000D9  // SkiaSharp.SKBitmap::GetPixel
  IL_0177: stloc.s 11
  IL_0179: ldloca.s 11
  IL_017B: call 0x0A0000DA  // SkiaSharp.SKColor::get_Alpha
  IL_0180: ldc.i4.s 127
  IL_0182: ble.s IL_0189
  IL_0184: ldc.i4.1
  IL_0185: stloc.s 9
  IL_0187: br.s IL_019A
  IL_0189: ldloc.s 10
  IL_018B: ldc.i4.2
  IL_018C: add
  IL_018D: stloc.s 10
  IL_018F: ldloc.s 10
  IL_0191: ldloc.s 7
  IL_0193: callvirt 0x0A0000DB  // SkiaSharp.SKBitmap::get_Width
  IL_0198: blt.s IL_016C
  IL_019A: ldloc.s 9
  IL_019C: brtrue.s IL_01AF
  IL_019E: ldloc.s 8
  IL_01A0: ldc.i4.1
  IL_01A1: add
  IL_01A2: stloc.s 8
  IL_01A4: ldloc.s 8
  IL_01A6: ldloc.s 7
  IL_01A8: callvirt 0x0A0000DC  // SkiaSharp.SKBitmap::get_Height
  IL_01AD: blt.s IL_0164
  IL_01AF: ldarg.0
  IL_01B0: ldfld 0x04000017  // RuinaModStudio.StageReview.Preview::tops
  IL_01B5: ldarg.2
  IL_01B6: ldloc.s 8
  IL_01B8: callvirt 0x0A0000DD  // ::set_Item
  IL_01BD: leave.s IL_01CB
  IL_01BF: ldloc.s 7
  IL_01C1: brfalse.s IL_01CA
  IL_01C3: ldloc.s 7
  IL_01C5: callvirt 0x0A000011  // System.IDisposable::Dispose
  IL_01CA: endfinally
  IL_01CB: ldarg.3
  IL_01CC: brfalse IL_02BF
  IL_01D1: ldloc.0
  IL_01D2: call 0x0A0000D8  // SkiaSharp.SKBitmap::Decode
  IL_01D7: stloc.s 12
  IL_01D9: ldloc.s 12
  IL_01DB: brtrue.s IL_01FB
  IL_01DD: ldarg.0
  IL_01DE: ldfld 0x04000016  // RuinaModStudio.StageReview.Preview::notes
  IL_01E3: ldstr 0x700005DF  // "无法读取 "
  IL_01E8: ldarg.2
  IL_01E9: call 0x0A000088  // System.String::Concat
  IL_01EE: callvirt 0x0A0000CF  // ::Add
  IL_01F3: ldnull
  IL_01F4: stloc.s 4
  IL_01F6: leave IL_02E4
  IL_01FB: ldloc.s 12
  IL_01FD: callvirt 0x0A0000DB  // SkiaSharp.SKBitmap::get_Width
  IL_0202: ldloc.s 12
  IL_0204: callvirt 0x0A0000DC  // SkiaSharp.SKBitmap::get_Height
  IL_0209: ldc.i4.0
  IL_020A: newobj 0x0A0000DE  // SkiaSharp.SKBitmap::.ctor
  IL_020F: stloc.s 13
  IL_0211: ldloc.s 13
  IL_0213: newobj 0x0A0000DF  // SkiaSharp.SKCanvas::.ctor
  IL_0218: stloc.s 16
  IL_021A: ldloc.s 16
  IL_021C: ldsfld 0x0A0000E0  // SkiaSharp.SKColors::Transparent
  IL_0221: callvirt 0x0A0000E1  // SkiaSharp.SKCanvas::Clear
  IL_0226: ldloc.s 16
  IL_0228: ldloc.s 12
  IL_022A: ldc.r4 0x0.0p+0
  IL_022F: ldc.r4 0x0.0p+0
  IL_0234: ldnull
  IL_0235: callvirt 0x0A0000E2  // SkiaSharp.SKCanvas::DrawBitmap
  IL_023A: ldloc.s 16
  IL_023C: ldc.i4.0
  IL_023D: ldc.i4.0
  IL_023E: ldc.i4.0
  IL_023F: ldc.i4 184
  IL_0244: newobj 0x0A0000E3  // SkiaSharp.SKColor::.ctor
  IL_0249: ldc.i4.s 9
  IL_024B: callvirt 0x0A0000E4  // SkiaSharp.SKCanvas::DrawColor
  IL_0250: leave.s IL_025E
  IL_0252: ldloc.s 16
  IL_0254: brfalse.s IL_025D
  IL_0256: ldloc.s 16
  IL_0258: callvirt 0x0A000011  // System.IDisposable::Dispose
  IL_025D: endfinally
  IL_025E: ldloc.s 13
  IL_0260: ldc.i4.4
  IL_0261: ldc.i4.s 80
  IL_0263: callvirt 0x0A0000E5  // SkiaSharp.SKBitmap::Encode
  IL_0268: stloc.s 14
  IL_026A: ldloc.s 14
  IL_026C: callvirt 0x0A0000E6  // SkiaSharp.SKData::AsStream
  IL_0271: stloc.s 15
  IL_0273: ldarg.0
  IL_0274: ldfld 0x0400000C  // RuinaModStudio.StageReview.Preview::cache
  IL_0279: ldloc.1
  IL_027A: ldloc.s 15
  IL_027C: newobj 0x0A0000E7  // Avalonia.Media.Imaging.Bitmap::.ctor
  IL_0281: dup
  IL_0282: stloc.s 17
  IL_0284: callvirt 0x0A0000E8  // ::set_Item
  IL_0289: ldloc.s 17
  IL_028B: stloc.s 4
  IL_028D: leave.s IL_02E4
  IL_028F: ldloc.s 15
  IL_0291: brfalse.s IL_029A
  IL_0293: ldloc.s 15
  IL_0295: callvirt 0x0A000011  // System.IDisposable::Dispose
  IL_029A: endfinally
  IL_029B: ldloc.s 14
  IL_029D: brfalse.s IL_02A6
  IL_029F: ldloc.s 14
  IL_02A1: callvirt 0x0A000011  // System.IDisposable::Dispose
  IL_02A6: endfinally
  IL_02A7: ldloc.s 13
  IL_02A9: brfalse.s IL_02B2
  IL_02AB: ldloc.s 13
  IL_02AD: callvirt 0x0A000011  // System.IDisposable::Dispose
  IL_02B2: endfinally
  IL_02B3: ldloc.s 12
  IL_02B5: brfalse.s IL_02BE
  IL_02B7: ldloc.s 12
  IL_02B9: callvirt 0x0A000011  // System.IDisposable::Dispose
  IL_02BE: endfinally
  IL_02BF: ldarg.0
  IL_02C0: ldfld 0x0400000C  // RuinaModStudio.StageReview.Preview::cache
  IL_02C5: ldloc.1
  IL_02C6: ldloc.0
  IL_02C7: newobj 0x0A0000E9  // Avalonia.Media.Imaging.Bitmap::.ctor
  IL_02CC: dup
  IL_02CD: stloc.s 17
  IL_02CF: callvirt 0x0A0000E8  // ::set_Item
  IL_02D4: ldloc.s 17
  IL_02D6: stloc.s 4
  IL_02D8: leave.s IL_02E4
  IL_02DA: ldloc.3
  IL_02DB: brfalse.s IL_02E3
  IL_02DD: ldloc.3
  IL_02DE: callvirt 0x0A000011  // System.IDisposable::Dispose
  IL_02E3: endfinally
  IL_02E4: ldloc.s 4
  IL_02E6: ret
.eh.fat 2 218 79 297 12 0
.eh.fat 2 347 100 447 12 0
.eh.fat 2 538 56 594 12 0
.eh.fat 2 627 28 655 12 0
.eh.fat 2 618 49 667 12 0
.eh.fat 2 529 150 679 12 0
.eh.fat 2 473 218 691 12 0
.eh.fat 2 166 564 730 10 0
.end

.method 0x0600001F RuinaModStudio.StageReview.Preview::Paint
.header 0x301b 8 0x1100000c
  IL_0000: ldarg.0
  IL_0001: ldfld 0x0400000A  // RuinaModStudio.StageReview.Preview::lines
  IL_0006: ldlen
  IL_0007: brtrue.s IL_000A
  IL_0009: ret
  IL_000A: ldarg.0
  IL_000B: ldfld 0x0400000D  // RuinaModStudio.StageReview.Preview::stage
  IL_0010: callvirt 0x0A000031  // Avalonia.Controls.Panel::get_Children
  IL_0015: callvirt 0x0A0000EA  // ::Clear
  IL_001A: ldarg.0
  IL_001B: ldfld 0x04000016  // RuinaModStudio.StageReview.Preview::notes
  IL_0020: callvirt 0x0A0000EB  // ::Clear
  IL_0025: ldarg.0
  IL_0026: ldfld 0x0400000C  // RuinaModStudio.StageReview.Preview::cache
  IL_002B: callvirt 0x0A0000EC  // ::get_Count
  IL_0030: ldc.i4.s 12
  IL_0032: ble.s IL_0077
  IL_0034: ldarg.0
  IL_0035: ldfld 0x0400000C  // RuinaModStudio.StageReview.Preview::cache
  IL_003A: callvirt 0x0A0000ED  // ::get_Values
  IL_003F: callvirt 0x0A0000EE  // ::GetEnumerator
  IL_0044: stloc.0
  IL_0045: br.s IL_0053
  IL_0047: ldloca.s 0
  IL_0049: call 0x0A0000EF  // ::get_Current
  IL_004E: callvirt 0x0A0000F0  // Avalonia.Media.Imaging.Bitmap::Dispose
  IL_0053: ldloca.s 0
  IL_0055: call 0x0A0000F1  // ::MoveNext
  IL_005A: brtrue.s IL_0047
  IL_005C: leave.s IL_006C
  IL_005E: ldloca.s 0
  IL_0060: constrained. 0x1B000032
  IL_0066: callvirt 0x0A000011  // System.IDisposable::Dispose
  IL_006B: endfinally
  IL_006C: ldarg.0
  IL_006D: ldfld 0x0400000C  // RuinaModStudio.StageReview.Preview::cache
  IL_0072: callvirt 0x0A0000F2  // ::Clear
  IL_0077: nop
  IL_0078: newobj 0x06000103  // <>c__DisplayClass24_0::.ctor
  IL_007D: stloc.1
  IL_007E: ldarg.0
  IL_007F: ldfld 0x0400000D  // RuinaModStudio.StageReview.Preview::stage
  IL_0084: stloc.s 11
  IL_0086: ldarg.0
  IL_0087: ldfld 0x04000012  // RuinaModStudio.StageReview.Preview::ratio
  IL_008C: callvirt 0x0A0000F3  // Avalonia.Controls.Primitives.SelectingItemsControl::get_SelectedIndex
  IL_0091: stloc.s 13
  IL_0093: ldloc.s 13
  IL_0095: ldc.i4.1
  IL_0096: beq.s IL_009F
  IL_0098: ldloc.s 13
  IL_009A: ldc.i4.2
  IL_009B: beq.s IL_00A8
  IL_009D: br.s IL_00B1
  IL_009F: ldc.i4 1600
  IL_00A4: stloc.s 12
  IL_00A6: br.s IL_00B8
  IL_00A8: ldc.i4 1200
  IL_00AD: stloc.s 12
  IL_00AF: br.s IL_00B8
  IL_00B1: ldc.i4 1440
  IL_00B6: stloc.s 12
  IL_00B8: ldloc.s 11
  IL_00BA: ldloc.s 12
  IL_00BC: conv.r8
  IL_00BD: dup
  IL_00BE: stloc.s 14
  IL_00C0: callvirt 0x0A0000A2  // Avalonia.Layout.Layoutable::set_Width
  IL_00C5: ldloc.s 14
  IL_00C7: stloc.2
  IL_00C8: newobj 0x0A0000F4  // ::.ctor
  IL_00CD: stloc.3
  IL_00CE: ldarg.0
  IL_00CF: ldfld 0x0400000A  // RuinaModStudio.StageReview.Preview::lines
  IL_00D4: ldarg.0
  IL_00D5: ldfld 0x04000018  // RuinaModStudio.StageReview.Preview::index
  IL_00DA: ldelem.ref
  IL_00DB: stloc.s 4
  IL_00DD: ldstr 0x7000015F  // ""
  IL_00E2: stloc.s 5
  IL_00E4: ldloc.s 4
  IL_00E6: ldstr 0x700005EB  // "ID"
  IL_00EB: call 0x0A000058  // System.Xml.Linq.XName::op_Implicit
  IL_00F0: callvirt 0x0A000059  // System.Xml.Linq.XElement::Attribute
  IL_00F5: call 0x0A00005A  // System.Xml.Linq.XAttribute::op_Explicit
  IL_00FA: dup
  IL_00FB: brtrue.s IL_0103
  IL_00FD: pop
  IL_00FE: ldstr 0x7000015F  // ""
  IL_0103: stloc.s 6
  IL_0105: ldloc.1
  IL_0106: ldloc.s 4
  IL_0108: ldstr 0x700005F1  // "Model"
  IL_010D: call 0x0A000058  // System.Xml.Linq.XName::op_Implicit
  IL_0112: callvirt 0x0A000059  // System.Xml.Linq.XElement::Attribute
  IL_0117: call 0x0A00005A  // System.Xml.Linq.XAttribute::op_Explicit
  IL_011C: dup
  IL_011D: brtrue.s IL_0125
  IL_011F: pop
  IL_0120: ldstr 0x7000015F  // ""
  IL_0125: stfld 0x040000A3  // <>c__DisplayClass24_0::model
  IL_012A: ldloc.s 4
  IL_012C: ldstr 0x700005FD  // "Content"
  IL_0131: call 0x0A000058  // System.Xml.Linq.XName::op_Implicit
  IL_0136: callvirt 0x0A00005F  // System.Xml.Linq.XContainer::Element
  IL_013B: dup
  IL_013C: brtrue.s IL_0142
  IL_013E: pop
  IL_013F: ldnull
  IL_0140: br.s IL_0147
  IL_0142: call 0x0A0000F5  // System.Xml.Linq.XElement::get_Value
  IL_0147: dup
  IL_0148: brtrue.s IL_0150
  IL_014A: pop
  IL_014B: ldstr 0x7000015F  // ""
  IL_0150: stloc.s 7
  IL_0152: ldloc.s 4
  IL_0154: ldstr 0x7000060D  // "Teller"
  IL_0159: call 0x0A000058  // System.Xml.Linq.XName::op_Implicit
  IL_015E: callvirt 0x0A00005F  // System.Xml.Linq.XContainer::Element
  IL_0163: dup
  IL_0164: brtrue.s IL_016A
  IL_0166: pop
  IL_0167: ldnull
  IL_0168: br.s IL_016F
  IL_016A: call 0x0A0000F5  // System.Xml.Linq.XElement::get_Value
  IL_016F: dup
  IL_0170: brtrue.s IL_0178
  IL_0172: pop
  IL_0173: ldstr 0x7000015F  // ""
  IL_0178: stloc.s 8
  IL_017A: ldc.i4.0
  IL_017B: stloc.s 15
  IL_017D: br IL_0392
  IL_0182: ldloc.s 15
  IL_0184: ldarg.0
  IL_0185: ldfld 0x04000018  // RuinaModStudio.StageReview.Preview::index
  IL_018A: bne.un.s IL_01D7
  IL_018C: ldloc.3
  IL_018D: callvirt 0x0A0000F6  // ::get_Count
  IL_0192: ldc.i4.0
  IL_0193: ble.s IL_01D7
  IL_0195: ldloc.3
  IL_0196: callvirt 0x0A0000F7  // ::get_Keys
  IL_019B: call 0x2B00001C  // System.Linq.Enumerable::ToArray
  IL_01A0: stloc.s 18
  IL_01A2: ldc.i4.0
  IL_01A3: stloc.s 13
  IL_01A5: br.s IL_01CF
  IL_01A7: ldloc.s 18
  IL_01A9: ldloc.s 13
  IL_01AB: ldelem.ref
  IL_01AC: stloc.s 19
  IL_01AE: ldloc.3
  IL_01AF: ldloc.s 19
  IL_01B1: ldloc.3
  IL_01B2: ldloc.s 19
  IL_01B4: callvirt 0x0A0000F8  // ::get_Item
  IL_01B9: ldfld 0x0A0000F9  // ::Item1
  IL_01BE: ldc.i4.0
  IL_01BF: newobj 0x0A0000FA  // ::.ctor
  IL_01C4: callvirt 0x0A0000FB  // ::set_Item
  IL_01C9: ldloc.s 13
  IL_01CB: ldc.i4.1
  IL_01CC: add
  IL_01CD: stloc.s 13
  IL_01CF: ldloc.s 13
  IL_01D1: ldloc.s 18
  IL_01D3: ldlen
  IL_01D4: conv.i4
  IL_01D5: blt.s IL_01A7
  IL_01D7: ldarg.0
  IL_01D8: ldfld 0x0400000B  // RuinaModStudio.StageReview.Preview::effects
  IL_01DD: ldarg.0
  IL_01DE: ldfld 0x0400000A  // RuinaModStudio.StageReview.Preview::lines
  IL_01E3: ldloc.s 15
  IL_01E5: ldelem.ref
  IL_01E6: ldstr 0x700005EB  // "ID"
  IL_01EB: call 0x0A000058  // System.Xml.Linq.XName::op_Implicit
  IL_01F0: callvirt 0x0A000059  // System.Xml.Linq.XElement::Attribute
  IL_01F5: call 0x0A00005A  // System.Xml.Linq.XAttribute::op_Explicit
  IL_01FA: dup
  IL_01FB: brtrue.s IL_0203
  IL_01FD: pop
  IL_01FE: ldstr 0x7000015F  // ""
  IL_0203: ldloca.s 16
  IL_0205: callvirt 0x0A0000FC  // ::TryGetValue
  IL_020A: brfalse IL_038C
  IL_020F: ldloc.s 16
  IL_0211: ldstr 0x7000061B  // "Bg"
  IL_0216: call 0x0A000058  // System.Xml.Linq.XName::op_Implicit
  IL_021B: callvirt 0x0A00005F  // System.Xml.Linq.XContainer::Element
  IL_0220: dup
  IL_0221: brtrue.s IL_0227
  IL_0223: pop
  IL_0224: ldnull
  IL_0225: br.s IL_0236
  IL_0227: ldstr 0x70000621  // "Src"
  IL_022C: call 0x0A000058  // System.Xml.Linq.XName::op_Implicit
  IL_0231: call 0x0A000059  // System.Xml.Linq.XElement::Attribute
  IL_0236: call 0x0A00005A  // System.Xml.Linq.XAttribute::op_Explicit
  IL_023B: stloc.s 17
  IL_023D: ldloc.s 17
  IL_023F: call 0x0A000043  // System.String::IsNullOrWhiteSpace
  IL_0244: brtrue.s IL_0266
  IL_0246: ldloc.s 17
  IL_0248: ldstr 0x70000629  // "None"
  IL_024D: call 0x0A00004C  // System.String::op_Inequality
  IL_0252: brfalse.s IL_0266
  IL_0254: ldloc.s 17
  IL_0256: ldstr 0x70000633  // "Continue"
  IL_025B: call 0x0A00004C  // System.String::op_Inequality
  IL_0260: brfalse.s IL_0266
  IL_0262: ldloc.s 17
  IL_0264: stloc.s 5
  IL_0266: ldloc.s 16
  IL_0268: ldstr 0x70000645  // "CharacterList"
  IL_026D: call 0x0A000058  // System.Xml.Linq.XName::op_Implicit
  IL_0272: callvirt 0x0A00005F  // System.Xml.Linq.XContainer::Element
  IL_0277: dup
  IL_0278: brtrue.s IL_027E
  IL_027A: pop
  IL_027B: ldnull
  IL_027C: br.s IL_028D
  IL_027E: ldstr 0x7000023F  // "Character"
  IL_0283: call 0x0A000058  // System.Xml.Linq.XName::op_Implicit
  IL_0288: call 0x0A000060  // System.Xml.Linq.XContainer::Elements
  IL_028D: dup
  IL_028E: brtrue.s IL_0296
  IL_0290: pop
  IL_0291: call 0x2B00001D  // System.Linq.Enumerable::Empty
  IL_0296: callvirt 0x0A000067  // ::GetEnumerator
  IL_029B: stloc.s 20
  IL_029D: br IL_0372
  IL_02A2: ldloc.s 20
  IL_02A4: callvirt 0x0A000068  // ::get_Current
  IL_02A9: stloc.s 21
  IL_02AB: ldloc.s 21
  IL_02AD: ldstr 0x70000661  // "Name"
  IL_02B2: call 0x0A000058  // System.Xml.Linq.XName::op_Implicit
  IL_02B7: callvirt 0x0A000059  // System.Xml.Linq.XElement::Attribute
  IL_02BC: call 0x0A00005A  // System.Xml.Linq.XAttribute::op_Explicit
  IL_02C1: dup
  IL_02C2: brtrue.s IL_02CA
  IL_02C4: pop
  IL_02C5: ldstr 0x7000015F  // ""
  IL_02CA: stloc.s 22
  IL_02CC: ldloc.s 22
  IL_02CE: ldstr 0x7000015F  // ""
  IL_02D3: call 0x0A00004A  // System.String::op_Equality
  IL_02D8: brtrue IL_0372
  IL_02DD: ldloc.s 21
  IL_02DF: ldstr 0x7000066B  // "Deactive"
  IL_02E4: call 0x0A000058  // System.Xml.Linq.XName::op_Implicit
  IL_02E9: callvirt 0x0A00005F  // System.Xml.Linq.XContainer::Element
  IL_02EE: brfalse.s IL_02FB
  IL_02F0: ldloc.3
  IL_02F1: ldloc.s 22
  IL_02F3: callvirt 0x0A0000FE  // ::Remove
  IL_02F8: pop
  IL_02F9: br.s IL_0372
  IL_02FB: ldloc.s 21
  IL_02FD: ldstr 0x7000067D  // "Active"
  IL_0302: call 0x0A000058  // System.Xml.Linq.XName::op_Implicit
  IL_0307: callvirt 0x0A00005F  // System.Xml.Linq.XContainer::Element
  IL_030C: brtrue.s IL_0318
  IL_030E: ldloc.3
  IL_030F: ldloc.s 22
  IL_0311: callvirt 0x0A0000FF  // ::ContainsKey
  IL_0316: brfalse.s IL_0372
  IL_0318: ldloc.3
  IL_0319: ldloc.s 22
  IL_031B: ldloc.s 21
  IL_031D: ldstr 0x7000068B  // "Pos"
  IL_0322: call 0x0A000058  // System.Xml.Linq.XName::op_Implicit
  IL_0327: callvirt 0x0A000059  // System.Xml.Linq.XElement::Attribute
  IL_032C: call 0x0A00005A  // System.Xml.Linq.XAttribute::op_Explicit
  IL_0331: dup
  IL_0332: brtrue.s IL_033A
  IL_0334: pop
  IL_0335: ldstr 0x70000693  // "C"
  IL_033A: ldloc.s 15
  IL_033C: ldarg.0
  IL_033D: ldfld 0x04000018  // RuinaModStudio.StageReview.Preview::index
  IL_0342: bne.un.s IL_0367
  IL_0344: ldloc.s 21
  IL_0346: ldstr 0x70000697  // "Telling"
  IL_034B: call 0x0A000058  // System.Xml.Linq.XName::op_Implicit
  IL_0350: callvirt 0x0A000059  // System.Xml.Linq.XElement::Attribute
  IL_0355: call 0x0A00005A  // System.Xml.Linq.XAttribute::op_Explicit
  IL_035A: ldstr 0x700006A7  // "true"
  IL_035F: ldc.i4.5
  IL_0360: call 0x0A000100  // System.String::Equals
  IL_0365: br.s IL_0368
  IL_0367: ldc.i4.0
  IL_0368: newobj 0x0A0000FA  // ::.ctor
  IL_036D: callvirt 0x0A0000FB  // ::set_Item
  IL_0372: ldloc.s 20
  IL_0374: callvirt 0x0A000012  // System.Collections.IEnumerator::MoveNext
  IL_0379: brtrue IL_02A2
  IL_037E: leave.s IL_038C
  IL_0380: ldloc.s 20
  IL_0382: brfalse.s IL_038B
  IL_0384: ldloc.s 20
  IL_0386: callvirt 0x0A000011  // System.IDisposable::Dispose
  IL_038B: endfinally
  IL_038C: ldloc.s 15
  IL_038E: ldc.i4.1
  IL_038F: add
  IL_0390: stloc.s 15
  IL_0392: ldloc.s 15
  IL_0394: ldarg.0
  IL_0395: ldfld 0x04000018  // RuinaModStudio.StageReview.Preview::index
  IL_039A: ble IL_0182
  IL_039F: ldarg.0
  IL_03A0: ldfld 0x0400000F  // RuinaModStudio.StageReview.Preview::counter
  IL_03A5: ldc.i4.s 27
  IL_03A7: ldc.i4.4
  IL_03A8: newobj 0x0A00007C  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::.ctor
  IL_03AD: stloc.s 23
  IL_03AF: ldloca.s 23
  IL_03B1: ldstr 0x700006B1  // "构图预览    "
  IL_03B6: call 0x0A00007D  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_03BB: ldloca.s 23
  IL_03BD: ldarg.0
  IL_03BE: ldfld 0x04000018  // RuinaModStudio.StageReview.Preview::index
  IL_03C3: ldc.i4.1
  IL_03C4: add
  IL_03C5: call 0x2B000017  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_03CA: ldloca.s 23
  IL_03CC: ldstr 0x700006C3  // " / "
  IL_03D1: call 0x0A00007D  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_03D6: ldloca.s 23
  IL_03D8: ldarg.0
  IL_03D9: ldfld 0x0400000A  // RuinaModStudio.StageReview.Preview::lines
  IL_03DE: ldlen
  IL_03DF: conv.i4
  IL_03E0: call 0x2B000017  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_03E5: ldloca.s 23
  IL_03E7: ldstr 0x700006CB  // "    ·    ID "
  IL_03EC: call 0x0A00007D  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_03F1: ldloca.s 23
  IL_03F3: ldloc.s 6
  IL_03F5: call 0x0A00007E  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_03FA: ldloca.s 23
  IL_03FC: ldstr 0x700006E5  // "    "
  IL_0401: call 0x0A00007D  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_0406: ldloca.s 23
  IL_0408: ldloc.s 8
  IL_040A: call 0x0A00007E  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_040F: ldloca.s 23
  IL_0411: call 0x0A000080  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::ToStringAndClear
  IL_0416: callvirt 0x0A00008D  // Avalonia.Controls.TextBlock::set_Text
  IL_041B: ldarg.0
  IL_041C: ldstr 0x700006EF  // "StoryBgSprite"
  IL_0421: ldloc.s 5
  IL_0423: ldc.i4.0
  IL_0424: call 0x0600001E  // RuinaModStudio.StageReview.Preview::Pic
  IL_0429: stloc.s 9
  IL_042B: ldloc.s 9
  IL_042D: brfalse.s IL_0471
  IL_042F: ldarg.0
  IL_0430: newobj 0x0A000101  // Avalonia.Controls.Image::.ctor
  IL_0435: dup
  IL_0436: ldloc.s 9
  IL_0438: callvirt 0x0A000102  // Avalonia.Controls.Image::set_Source
  IL_043D: dup
  IL_043E: ldloc.2
  IL_043F: callvirt 0x0A0000A2  // Avalonia.Layout.Layoutable::set_Width
  IL_0444: dup
  IL_0445: ldc.r8 0x1.c200000000000p+9
  IL_044E: callvirt 0x0A000099  // Avalonia.Layout.Layoutable::set_Height
  IL_0453: dup
  IL_0454: ldc.i4.3
  IL_0455: callvirt 0x0A000103  // Avalonia.Controls.Image::set_Stretch
  IL_045A: ldc.r8 0x0.0p+0
  IL_0463: ldc.r8 0x0.0p+0
  IL_046C: call 0x0600001B  // RuinaModStudio.StageReview.Preview::Overlay
  IL_0471: ldarg.0
  IL_0472: ldfld 0x0400000B  // RuinaModStudio.StageReview.Preview::effects
  IL_0477: ldloc.s 6
  IL_0479: callvirt 0x0A000104  // ::ContainsKey
  IL_047E: brtrue.s IL_0490
  IL_0480: ldarg.0
  IL_0481: ldfld 0x04000016  // RuinaModStudio.StageReview.Preview::notes
  IL_0486: ldstr 0x7000070B  // "本句没有匹配到演出"
  IL_048B: callvirt 0x0A0000CF  // ::Add
  IL_0490: ldloc.1
  IL_0491: ldfld 0x040000A3  // <>c__DisplayClass24_0::model
  IL_0496: ldstr 0x7000015F  // ""
  IL_049B: call 0x0A00004C  // System.String::op_Inequality
  IL_04A0: brfalse.s IL_04D2
  IL_04A2: ldloc.1
  IL_04A3: ldfld 0x040000A3  // <>c__DisplayClass24_0::model
  IL_04A8: ldstr 0x70000629  // "None"
  IL_04AD: call 0x0A00004C  // System.String::op_Inequality
  IL_04B2: brfalse.s IL_04D2
  IL_04B4: ldloc.3
  IL_04B5: ldloc.1
  IL_04B6: ldfld 0x040000A3  // <>c__DisplayClass24_0::model
  IL_04BB: callvirt 0x0A0000FF  // ::ContainsKey
  IL_04C0: brtrue.s IL_04D2
  IL_04C2: ldarg.0
  IL_04C3: ldfld 0x04000016  // RuinaModStudio.StageReview.Preview::notes
  IL_04C8: ldstr 0x7000071F  // "说话人未登场"
  IL_04CD: callvirt 0x0A0000CF  // ::Add
  IL_04D2: ldloc.3
  IL_04D3: callvirt 0x0A0000F6  // ::get_Count
  IL_04D8: ldc.i4.6
  IL_04D9: ble.s IL_04EB
  IL_04DB: ldarg.0
  IL_04DC: ldfld 0x04000016  // RuinaModStudio.StageReview.Preview::notes
  IL_04E1: ldstr 0x7000072D  // "仅显示六位"
  IL_04E6: callvirt 0x0A0000CF  // ::Add
  IL_04EB: newobj 0x0A000066  // ::.ctor
  IL_04F0: stloc.s 10
  IL_04F2: ldloc.3
  IL_04F3: ldloc.1
  IL_04F4: ldfld 0x040000A4  // <>c__DisplayClass24_0::<>9__1
  IL_04F9: dup
  IL_04FA: brtrue.s IL_0514
  IL_04FC: pop
  IL_04FD: ldloc.1
  IL_04FE: ldloc.1
  IL_04FF: ldftn 0x06000104  // <>c__DisplayClass24_0::<Paint>b__1
  IL_0505: newobj 0x0A000105  // ::.ctor
  IL_050A: dup
  IL_050B: stloc.s 25
  IL_050D: stfld 0x040000A4  // <>c__DisplayClass24_0::<>9__1
  IL_0512: ldloc.s 25
  IL_0514: call 0x2B00001E  // System.Linq.Enumerable::OrderByDescending
  IL_0519: ldc.i4.6
  IL_051A: call 0x2B00001F  // System.Linq.Enumerable::Take
  IL_051F: ldloc.1
  IL_0520: ldfld 0x040000A5  // <>c__DisplayClass24_0::<>9__2
  IL_0525: dup
  IL_0526: brtrue.s IL_0540
  IL_0528: pop
  IL_0529: ldloc.1
  IL_052A: ldloc.1
  IL_052B: ldftn 0x06000105  // <>c__DisplayClass24_0::<Paint>b__2
  IL_0531: newobj 0x0A000105  // ::.ctor
  IL_0536: dup
  IL_0537: stloc.s 25
  IL_0539: stfld 0x040000A5  // <>c__DisplayClass24_0::<>9__2
  IL_053E: ldloc.s 25
  IL_0540: call 0x2B000020  // System.Linq.Enumerable::OrderBy
  IL_0545: callvirt 0x0A000108  // ::GetEnumerator
  IL_054A: stloc.s 24
  IL_054C: br IL_07F2
  IL_0551: ldloc.s 24
  IL_0553: callvirt 0x0A000109  // ::get_Current
  IL_0558: stloc.s 28
  IL_055A: ldloca.s 28
  IL_055C: ldloca.s 29
  IL_055E: ldloca.s 30
  IL_0560: call 0x0A00010A  // ::Deconstruct
  IL_0565: ldloc.s 29
  IL_0567: stloc.s 26
  IL_0569: ldloc.s 30
  IL_056B: stloc.s 27
  IL_056D: ldloc.s 27
  IL_056F: ldfld 0x0A0000F9  // ::Item1
  IL_0574: stloc.s 31
  IL_0576: ldloc.s 10
  IL_0578: ldloc.s 31
  IL_057A: callvirt 0x0A000081  // ::Add
  IL_057F: brtrue.s IL_0598
  IL_0581: ldarg.0
  IL_0582: ldfld 0x04000016  // RuinaModStudio.StageReview.Preview::notes
  IL_0587: ldstr 0x70000739  // "同一站位有多人 "
  IL_058C: ldloc.s 31
  IL_058E: call 0x0A000088  // System.String::Concat
  IL_0593: callvirt 0x0A0000CF  // ::Add
  IL_0598: ldloc.s 26
  IL_059A: ldloc.1
  IL_059B: ldfld 0x040000A3  // <>c__DisplayClass24_0::model
  IL_05A0: call 0x0A00004A  // System.String::op_Equality
  IL_05A5: brtrue.s IL_05B0
  IL_05A7: ldloc.s 27
  IL_05A9: ldfld 0x0A00010B  // ::Item2
  IL_05AE: br.s IL_05B1
  IL_05B0: ldc.i4.1
  IL_05B1: stloc.s 32
  IL_05B3: ldarg.0
  IL_05B4: ldstr 0x700005C3  // "StoryStanding"
  IL_05B9: ldloc.s 26
  IL_05BB: ldloc.s 32
  IL_05BD: ldc.i4.0
  IL_05BE: ceq
  IL_05C0: call 0x0600001E  // RuinaModStudio.StageReview.Preview::Pic
  IL_05C5: stloc.s 33
  IL_05C7: ldloc.s 33
  IL_05C9: brfalse IL_07F2
  IL_05CE: ldloc.2
  IL_05CF: ldc.r8 0x1.0000000000000p+1
  IL_05D8: div
  IL_05D9: ldloc.s 31
  IL_05DB: callvirt 0x0A000049  // System.String::get_Length
  IL_05E0: ldc.i4.2
  IL_05E1: bne.un.s IL_05F2
  IL_05E3: ldloc.s 31
  IL_05E5: ldc.i4.1
  IL_05E6: callvirt 0x0A00010C  // System.String::get_Chars
  IL_05EB: call 0x0A00010D  // System.Char::IsDigit
  IL_05F0: brtrue.s IL_05F5
  IL_05F2: ldc.i4.0
  IL_05F3: br.s IL_0600
  IL_05F5: ldloc.s 31
  IL_05F7: ldc.i4.1
  IL_05F8: callvirt 0x0A00010C  // System.String::get_Chars
  IL_05FD: ldc.i4.s 48
  IL_05FF: sub
  IL_0600: ldc.i4 225
  IL_0605: mul
  IL_0606: ldloc.s 31
  IL_0608: ldstr 0x7000074B  // "L"
  IL_060D: callvirt 0x0A00010E  // System.String::StartsWith
  IL_0612: brtrue.s IL_0617
  IL_0614: ldc.i4.1
  IL_0615: br.s IL_0618
  IL_0617: ldc.i4.m1
  IL_0618: mul
  IL_0619: conv.r8
  IL_061A: add
  IL_061B: stloc.s 34
  IL_061D: ldloc.s 33
  IL_061F: callvirt 0x0A00010F  // Avalonia.Media.Imaging.Bitmap::get_PixelSize
  IL_0624: stloc.s 41
  IL_0626: ldloca.s 41
  IL_0628: call 0x0A000110  // Avalonia.PixelSize::get_Width
  IL_062D: conv.r8
  IL_062E: ldc.r8 0x1.147ae147ae148p+0
  IL_0637: mul
  IL_0638: stloc.s 35
  IL_063A: ldloc.s 33
  IL_063C: callvirt 0x0A00010F  // Avalonia.Media.Imaging.Bitmap::get_PixelSize
  IL_0641: stloc.s 41
  IL_0643: ldloca.s 41
  IL_0645: call 0x0A000111  // Avalonia.PixelSize::get_Height
  IL_064A: conv.r8
  IL_064B: ldc.r8 0x1.147ae147ae148p+0
  IL_0654: mul
  IL_0655: stloc.s 36
  IL_0657: ldloc.s 26
  IL_0659: call 0x0A0000CD  // System.IO.Path::HasExtension
  IL_065E: brtrue.s IL_066E
  IL_0660: ldloc.s 26
  IL_0662: ldstr 0x7000053D  // ".png"
  IL_0667: call 0x0A000088  // System.String::Concat
  IL_066C: br.s IL_0670
  IL_066E: ldloc.s 26
  IL_0670: stloc.s 37
  IL_0672: ldarg.0
  IL_0673: ldfld 0x04000017  // RuinaModStudio.StageReview.Preview::tops
  IL_0678: ldloc.s 37
  IL_067A: ldloca.s 38
  IL_067C: callvirt 0x0A000112  // ::TryGetValue
  IL_0681: brfalse.s IL_06CD
  IL_0683: ldc.r8 0x1.0200000000000p+10
  IL_068C: ldloc.s 33
  IL_068E: callvirt 0x0A00010F  // Avalonia.Media.Imaging.Bitmap::get_PixelSize
  IL_0693: stloc.s 41
  IL_0695: ldloca.s 41
  IL_0697: call 0x0A000111  // Avalonia.PixelSize::get_Height
  IL_069C: ldloc.s 38
  IL_069E: sub
  IL_069F: conv.r8
  IL_06A0: ldc.r8 0x1.147ae147ae148p+0
  IL_06A9: mul
  IL_06AA: sub
  IL_06AB: ldc.r8 0x1.5800000000000p+6
  IL_06B4: bge.un.s IL_06CD
  IL_06B6: ldarg.0
  IL_06B7: ldfld 0x04000016  // RuinaModStudio.StageReview.Preview::notes
  IL_06BC: ldloc.s 26
  IL_06BE: ldstr 0x7000074F  // " 可能越过上沿，建议给头顶留白"
  IL_06C3: call 0x0A000088  // System.String::Concat
  IL_06C8: callvirt 0x0A0000CF  // ::Add
  IL_06CD: newobj 0x0A000098  // Avalonia.Controls.Canvas::.ctor
  IL_06D2: dup
  IL_06D3: ldloc.s 35
  IL_06D5: callvirt 0x0A0000A2  // Avalonia.Layout.Layoutable::set_Width
  IL_06DA: dup
  IL_06DB: ldloc.s 36
  IL_06DD: callvirt 0x0A000099  // Avalonia.Layout.Layoutable::set_Height
  IL_06E2: stloc.s 39
  IL_06E4: newobj 0x0A000101  // Avalonia.Controls.Image::.ctor
  IL_06E9: dup
  IL_06EA: ldloc.s 33
  IL_06EC: callvirt 0x0A000102  // Avalonia.Controls.Image::set_Source
  IL_06F1: dup
  IL_06F2: ldloc.s 35
  IL_06F4: callvirt 0x0A0000A2  // Avalonia.Layout.Layoutable::set_Width
  IL_06F9: dup
  IL_06FA: ldloc.s 36
  IL_06FC: callvirt 0x0A000099  // Avalonia.Layout.Layoutable::set_Height
  IL_0701: dup
  IL_0702: ldc.i4.1
  IL_0703: callvirt 0x0A000103  // Avalonia.Controls.Image::set_Stretch
  IL_0708: stloc.s 40
  IL_070A: ldloc.s 31
  IL_070C: ldstr 0x7000074B  // "L"
  IL_0711: callvirt 0x0A00010E  // System.String::StartsWith
  IL_0716: brfalse.s IL_0742
  IL_0718: ldloc.s 40
  IL_071A: ldsfld 0x0A000113  // Avalonia.RelativePoint::Center
  IL_071F: callvirt 0x0A000114  // Avalonia.Visual::set_RenderTransformOrigin
  IL_0724: ldloc.s 40
  IL_0726: ldc.r8 -0x1.0000000000000p+0
  IL_072F: ldc.r8 0x1.0000000000000p+0
  IL_0738: newobj 0x0A000115  // Avalonia.Media.ScaleTransform::.ctor
  IL_073D: callvirt 0x0A000116  // Avalonia.Visual::set_RenderTransform
  IL_0742: ldloc.s 39
  IL_0744: callvirt 0x0A000031  // Avalonia.Controls.Panel::get_Children
  IL_0749: ldloc.s 40
  IL_074B: callvirt 0x0A00003F  // ::Add
  IL_0750: ldarg.0
  IL_0751: ldloc.s 39
  IL_0753: ldloc.s 34
  IL_0755: ldloc.s 35
  IL_0757: ldc.r8 0x1.0000000000000p+1
  IL_0760: div
  IL_0761: sub
  IL_0762: ldc.r8 0x1.0200000000000p+10
  IL_076B: ldloc.s 36
  IL_076D: sub
  IL_076E: call 0x0600001B  // RuinaModStudio.StageReview.Preview::Overlay
  IL_0773: ldarg.0
  IL_0774: ldfld 0x04000011  // RuinaModStudio.StageReview.Preview::guides
  IL_0779: callvirt 0x0A000117  // Avalonia.Controls.Primitives.ToggleButton::get_IsChecked
  IL_077E: stloc.s 42
  IL_0780: ldloca.s 42
  IL_0782: call 0x0A000118  // ::GetValueOrDefault
  IL_0787: brfalse.s IL_07F2
  IL_0789: ldloc.s 31
  IL_078B: ldstr 0x7000076F  // "   "
  IL_0790: ldloc.s 26
  IL_0792: call 0x0A000119  // System.String::Concat
  IL_0797: ldc.r8 0x1.2000000000000p+4
  IL_07A0: ldstr 0x70000777  // "#F2DAB4"
  IL_07A5: call 0x06000018  // RuinaModStudio.StageReview.Preview::Label
  IL_07AA: stloc.s 43
  IL_07AC: ldloc.s 43
  IL_07AE: ldc.r8 0x1.2c00000000000p+8
  IL_07B7: callvirt 0x0A00011A  // Avalonia.Layout.Layoutable::set_MaxWidth
  IL_07BC: ldarg.0
  IL_07BD: ldloc.s 43
  IL_07BF: ldloc.s 34
  IL_07C1: ldc.r8 0x1.4000000000000p+6
  IL_07CA: sub
  IL_07CB: ldc.r8 0x1.8000000000000p+3
  IL_07D4: ldloc.2
  IL_07D5: ldc.r8 0x1.ea00000000000p+7
  IL_07DE: sub
  IL_07DF: call 0x0A00011B  // System.Math::Clamp
  IL_07E4: ldc.r8 0x1.8c00000000000p+6
  IL_07ED: call 0x0600001B  // RuinaModStudio.StageReview.Preview::Overlay
  IL_07F2: ldloc.s 24
  IL_07F4: callvirt 0x0A000012  // System.Collections.IEnumerator::MoveNext
  IL_07F9: brtrue IL_0551
  IL_07FE: leave.s IL_080C
  IL_0800: ldloc.s 24
  IL_0802: brfalse.s IL_080B
  IL_0804: ldloc.s 24
  IL_0806: callvirt 0x0A000011  // System.IDisposable::Dispose
  IL_080B: endfinally
  IL_080C: ldarg.0
  IL_080D: ldfld 0x04000011  // RuinaModStudio.StageReview.Preview::guides
  IL_0812: callvirt 0x0A000117  // Avalonia.Controls.Primitives.ToggleButton::get_IsChecked
  IL_0817: stloc.s 42
  IL_0819: ldloca.s 42
  IL_081B: call 0x0A000118  // ::GetValueOrDefault
  IL_0820: brfalse IL_0A70
  IL_0825: ldarg.0
  IL_0826: newobj 0x0A0000B9  // Avalonia.Controls.Border::.ctor
  IL_082B: dup
  IL_082C: ldloc.2
  IL_082D: callvirt 0x0A0000A2  // Avalonia.Layout.Layoutable::set_Width
  IL_0832: dup
  IL_0833: ldc.r8 0x1.5800000000000p+6
  IL_083C: callvirt 0x0A000099  // Avalonia.Layout.Layoutable::set_Height
  IL_0841: dup
  IL_0842: ldstr 0x70000787  // "#9A170F15"
  IL_0847: call 0x06000017  // RuinaModStudio.StageReview.Preview::Brush
  IL_084C: callvirt 0x0A0000BA  // Avalonia.Controls.Border::set_Background
  IL_0851: dup
  IL_0852: ldstr 0x7000079B  // "#BFBC935C"
  IL_0857: call 0x06000017  // RuinaModStudio.StageReview.Preview::Brush
  IL_085C: callvirt 0x0A00011C  // Avalonia.Controls.Border::set_BorderBrush
  IL_0861: dup
  IL_0862: ldc.r8 0x0.0p+0
  IL_086B: ldc.r8 0x0.0p+0
  IL_0874: ldc.r8 0x0.0p+0
  IL_087D: ldc.r8 0x1.0000000000000p+1
  IL_0886: newobj 0x0A000038  // Avalonia.Thickness::.ctor
  IL_088B: callvirt 0x0A00011D  // Avalonia.Controls.Border::set_BorderThickness
  IL_0890: ldc.r8 0x0.0p+0
  IL_0899: ldc.r8 0x0.0p+0
  IL_08A2: call 0x0600001B  // RuinaModStudio.StageReview.Preview::Overlay
  IL_08A7: ldarg.0
  IL_08A8: ldstr 0x700007AF  // "顶部装饰遮挡区"
  IL_08AD: ldc.r8 0x1.6000000000000p+4
  IL_08B6: ldstr 0x700007BF  // "#D4B988"
  IL_08BB: call 0x06000018  // RuinaModStudio.StageReview.Preview::Label
  IL_08C0: ldc.r8 0x1.c000000000000p+4
  IL_08C9: ldc.r8 0x1.e000000000000p+4
  IL_08D2: call 0x0600001B  // RuinaModStudio.StageReview.Preview::Overlay
  IL_08D7: ldarg.0
  IL_08D8: newobj 0x0A0000B9  // Avalonia.Controls.Border::.ctor
  IL_08DD: dup
  IL_08DE: ldc.r8 0x1.9a00000000000p+7
  IL_08E7: callvirt 0x0A0000A2  // Avalonia.Layout.Layoutable::set_Width
  IL_08EC: dup
  IL_08ED: ldc.r8 0x1.7000000000000p+6
  IL_08F6: callvirt 0x0A000099  // Avalonia.Layout.Layoutable::set_Height
  IL_08FB: dup
  IL_08FC: ldstr 0x700007CF  // "#9F261821"
  IL_0901: call 0x06000017  // RuinaModStudio.StageReview.Preview::Brush
  IL_0906: callvirt 0x0A0000BA  // Avalonia.Controls.Border::set_Background
  IL_090B: dup
  IL_090C: ldc.r8 0x1.0000000000000p+4
  IL_0915: newobj 0x0A0000BB  // Avalonia.CornerRadius::.ctor
  IL_091A: callvirt 0x0A0000BC  // Avalonia.Controls.Border::set_CornerRadius
  IL_091F: ldloc.2
  IL_0920: ldc.r8 0x1.ac00000000000p+7
  IL_0929: sub
  IL_092A: ldc.r8 0x1.1c00000000000p+6
  IL_0933: call 0x0600001B  // RuinaModStudio.StageReview.Preview::Overlay
  IL_0938: ldarg.0
  IL_0939: ldstr 0x700007E3  // "菜单"
  IL_093E: ldc.r8 0x1.6000000000000p+4
  IL_0947: ldstr 0x700007BF  // "#D4B988"
  IL_094C: call 0x06000018  // RuinaModStudio.StageReview.Preview::Label
  IL_0951: ldloc.2
  IL_0952: ldc.r8 0x1.f400000000000p+6
  IL_095B: sub
  IL_095C: ldc.r8 0x1.a000000000000p+6
  IL_0965: call 0x0600001B  // RuinaModStudio.StageReview.Preview::Overlay
  IL_096A: ldarg.0
  IL_096B: newobj 0x0A0000B9  // Avalonia.Controls.Border::.ctor
  IL_0970: dup
  IL_0971: ldloc.2
  IL_0972: callvirt 0x0A0000A2  // Avalonia.Layout.Layoutable::set_Width
  IL_0977: dup
  IL_0978: ldc.r8 0x1.2000000000000p+8
  IL_0981: callvirt 0x0A000099  // Avalonia.Layout.Layoutable::set_Height
  IL_0986: dup
  IL_0987: ldstr 0x700007E9  // "#D00A080D"
  IL_098C: call 0x06000017  // RuinaModStudio.StageReview.Preview::Brush
  IL_0991: callvirt 0x0A0000BA  // Avalonia.Controls.Border::set_Background
  IL_0996: dup
  IL_0997: ldstr 0x700007FD  // "#AFB79164"
  IL_099C: call 0x06000017  // RuinaModStudio.StageReview.Preview::Brush
  IL_09A1: callvirt 0x0A00011C  // Avalonia.Controls.Border::set_BorderBrush
  IL_09A6: dup
  IL_09A7: ldc.r8 0x0.0p+0
  IL_09B0: ldc.r8 0x1.0000000000000p+0
  IL_09B9: ldc.r8 0x0.0p+0
  IL_09C2: ldc.r8 0x0.0p+0
  IL_09CB: newobj 0x0A000038  // Avalonia.Thickness::.ctor
  IL_09D0: callvirt 0x0A00011D  // Avalonia.Controls.Border::set_BorderThickness
  IL_09D5: ldc.r8 0x0.0p+0
  IL_09DE: ldc.r8 0x1.3200000000000p+9
  IL_09E7: call 0x0600001B  // RuinaModStudio.StageReview.Preview::Overlay
  IL_09EC: ldarg.0
  IL_09ED: ldloc.s 8
  IL_09EF: ldc.r8 0x1.e000000000000p+4
  IL_09F8: ldstr 0x70000811  // "#DDC191"
  IL_09FD: call 0x06000018  // RuinaModStudio.StageReview.Preview::Label
  IL_0A02: ldloc.2
  IL_0A03: ldc.r8 0x1.b645a1cac0831p-4
  IL_0A0C: mul
  IL_0A0D: ldc.r8 0x1.3d80000000000p+9
  IL_0A16: call 0x0600001B  // RuinaModStudio.StageReview.Preview::Overlay
  IL_0A1B: ldloc.s 7
  IL_0A1D: ldc.r8 0x1.c000000000000p+4
  IL_0A26: ldstr 0x70000821  // "#F4EBD5"
  IL_0A2B: call 0x06000018  // RuinaModStudio.StageReview.Preview::Label
  IL_0A30: stloc.s 44
  IL_0A32: ldloc.s 44
  IL_0A34: ldloc.2
  IL_0A35: ldc.r8 0x1.6b851eb851eb8p-1
  IL_0A3E: mul
  IL_0A3F: callvirt 0x0A0000A2  // Avalonia.Layout.Layoutable::set_Width
  IL_0A44: ldloc.s 44
  IL_0A46: ldc.r8 0x1.f800000000000p+6
  IL_0A4F: callvirt 0x0A00011E  // Avalonia.Layout.Layoutable::set_MaxHeight
  IL_0A54: ldarg.0
  IL_0A55: ldloc.s 44
  IL_0A57: ldloc.2
  IL_0A58: ldc.r8 0x1.47ae147ae147bp-3
  IL_0A61: mul
  IL_0A62: ldc.r8 0x1.6580000000000p+9
  IL_0A6B: call 0x0600001B  // RuinaModStudio.StageReview.Preview::Overlay
  IL_0A70: ldarg.0
  IL_0A71: ldfld 0x0400000E  // RuinaModStudio.StageReview.Preview::summary
  IL_0A76: ldstr 0x70000831  // "背景  "
  IL_0A7B: ldloc.s 5
  IL_0A7D: ldstr 0x7000015F  // ""
  IL_0A82: call 0x0A00004A  // System.String::op_Equality
  IL_0A87: brtrue.s IL_0A8D
  IL_0A89: ldloc.s 5
  IL_0A8B: br.s IL_0A92
  IL_0A8D: ldstr 0x7000083B  // "未指定"
  IL_0A92: ldstr 0x70000843  // "    ·    "
  IL_0A97: ldloc.3
  IL_0A98: callvirt 0x0A0000F6  // ::get_Count
  IL_0A9D: brfalse.s IL_0AD6
  IL_0A9F: ldstr 0x70000857  // "     "
  IL_0AA4: ldloc.3
  IL_0AA5: ldc.i4.6
  IL_0AA6: call 0x2B00001F  // System.Linq.Enumerable::Take
  IL_0AAB: ldsfld 0x040000A2  // <>c::<>9__24_0
  IL_0AB0: dup
  IL_0AB1: brtrue.s IL_0ACA
  IL_0AB3: pop
  IL_0AB4: ldsfld 0x0400009E  // <>c::<>9
  IL_0AB9: ldftn 0x06000102  // <>c::<Paint>b__24_0
  IL_0ABF: newobj 0x0A00011F  // ::.ctor
  IL_0AC4: dup
  IL_0AC5: stsfld 0x040000A2  // <>c::<>9__24_0
  IL_0ACA: call 0x2B000021  // System.Linq.Enumerable::Select
  IL_0ACF: call 0x0A00007A  // System.String::Join
  IL_0AD4: br.s IL_0ADB
  IL_0AD6: ldstr 0x70000863  // "空镜"
  IL_0ADB: call 0x0A0000D0  // System.String::Concat
  IL_0AE0: callvirt 0x0A00008D  // Avalonia.Controls.TextBlock::set_Text
  IL_0AE5: ldarg.0
  IL_0AE6: ldfld 0x04000010  // RuinaModStudio.StageReview.Preview::detail
  IL_0AEB: ldarg.0
  IL_0AEC: ldfld 0x04000016  // RuinaModStudio.StageReview.Preview::notes
  IL_0AF1: callvirt 0x0A000120  // ::get_Count
  IL_0AF6: ldc.i4.0
  IL_0AF7: bgt.s IL_0B00
  IL_0AF9: ldstr 0x7000015F  // ""
  IL_0AFE: br.s IL_0B25
  IL_0B00: ldstr 0x70000869  // "  ·  "
  IL_0B05: ldarg.0
  IL_0B06: ldfld 0x04000016  // RuinaModStudio.StageReview.Preview::notes
  IL_0B0B: call 0x2B000014  // System.Linq.Enumerable::Distinct
  IL_0B10: ldc.i4.3
  IL_0B11: call 0x2B000015  // System.Linq.Enumerable::Take
  IL_0B16: call 0x0A00007A  // System.String::Join
  IL_0B1B: ldstr 0x70000875  // "    |    "
  IL_0B20: call 0x0A000088  // System.String::Concat
  IL_0B25: ldstr 0x70000889  // "静态估算，按原尺寸底部对齐。左右键逐句，Esc 关闭。"
  IL_0B2A: call 0x0A000088  // System.String::Concat
  IL_0B2F: callvirt 0x0A00008D  // Avalonia.Controls.TextBlock::set_Text
  IL_0B34: leave.s IL_0B56
  IL_0B36: stloc.s 45
  IL_0B38: ldarg.0
  IL_0B39: ldfld 0x04000010  // RuinaModStudio.StageReview.Preview::detail
  IL_0B3E: ldstr 0x700008C1  // "无法预览这句。"
  IL_0B43: ldloc.s 45
  IL_0B45: callvirt 0x0A000087  // System.Exception::get_Message
  IL_0B4A: call 0x0A000088  // System.String::Concat
  IL_0B4F: callvirt 0x0A00008D  // Avalonia.Controls.TextBlock::set_Text
  IL_0B54: leave.s IL_0B56
  IL_0B56: ret
.eh.fat 2 69 25 94 14 0
.eh.fat 2 669 227 896 12 0
.eh.fat 2 1356 692 2048 12 0
.eh.fat 0 120 2750 2870 32 16777252
.end

.method 0x06000020 RuinaModStudio.StageReview.Preview::Dispose
.header 0x301b 1 0x1100000d
  IL_0000: ldarg.0
  IL_0001: ldfld 0x0400000D  // RuinaModStudio.StageReview.Preview::stage
  IL_0006: callvirt 0x0A000031  // Avalonia.Controls.Panel::get_Children
  IL_000B: callvirt 0x0A0000EA  // ::Clear
  IL_0010: ldarg.0
  IL_0011: ldfld 0x0400000C  // RuinaModStudio.StageReview.Preview::cache
  IL_0016: callvirt 0x0A0000ED  // ::get_Values
  IL_001B: callvirt 0x0A0000EE  // ::GetEnumerator
  IL_0020: stloc.0
  IL_0021: br.s IL_002F
  IL_0023: ldloca.s 0
  IL_0025: call 0x0A0000EF  // ::get_Current
  IL_002A: callvirt 0x0A0000F0  // Avalonia.Media.Imaging.Bitmap::Dispose
  IL_002F: ldloca.s 0
  IL_0031: call 0x0A0000F1  // ::MoveNext
  IL_0036: brtrue.s IL_0023
  IL_0038: leave.s IL_0048
  IL_003A: ldloca.s 0
  IL_003C: constrained. 0x1B000032
  IL_0042: callvirt 0x0A000011  // System.IDisposable::Dispose
  IL_0047: endfinally
  IL_0048: ldarg.0
  IL_0049: ldfld 0x0400000C  // RuinaModStudio.StageReview.Preview::cache
  IL_004E: callvirt 0x0A0000F2  // ::Clear
  IL_0053: ret
.eh.small 2 33 25 58 14 0
.end

.method 0x06000021 RuinaModStudio.StageReview.Preview::<.ctor>b__21_3
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.0
  IL_0002: ldfld 0x04000018  // RuinaModStudio.StageReview.Preview::index
  IL_0007: ldc.i4.1
  IL_0008: sub
  IL_0009: ldc.i4.0
  IL_000A: call 0x0600001D  // RuinaModStudio.StageReview.Preview::Seek
  IL_000F: ret
.end

.method 0x06000022 RuinaModStudio.StageReview.Preview::<.ctor>b__21_4
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.0
  IL_0002: ldfld 0x04000018  // RuinaModStudio.StageReview.Preview::index
  IL_0007: ldc.i4.1
  IL_0008: add
  IL_0009: ldc.i4.0
  IL_000A: call 0x0600001D  // RuinaModStudio.StageReview.Preview::Seek
  IL_000F: ret
.end

.method 0x06000023 RuinaModStudio.StageReview.Preview::<.ctor>b__21_5
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.0
  IL_0002: ldfld 0x04000015  // RuinaModStudio.StageReview.Preview::pos
  IL_0007: callvirt 0x0A000121  // Avalonia.Controls.Primitives.RangeBase::get_Value
  IL_000C: call 0x0A000122  // System.Math::Round
  IL_0011: conv.i4
  IL_0012: ldc.i4.0
  IL_0013: call 0x0600001D  // RuinaModStudio.StageReview.Preview::Seek
  IL_0018: ret
.end

.method 0x06000024 RuinaModStudio.StageReview.Preview::<.ctor>b__21_6
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x0600001F  // RuinaModStudio.StageReview.Preview::Paint
  IL_0006: ret
.end

.method 0x06000025 RuinaModStudio.StageReview.Preview::<.ctor>b__21_7
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x0600001F  // RuinaModStudio.StageReview.Preview::Paint
  IL_0006: ret
.end

.method 0x06000026 RuinaModStudio.StageReview.Preview::<.ctor>b__21_8
.header 0x3013 4 0x0
  IL_0000: ldarg.2
  IL_0001: callvirt 0x0A000123  // Avalonia.Input.KeyEventArgs::get_Key
  IL_0006: ldc.i4.s 13
  IL_0008: bne.un.s IL_0011
  IL_000A: ldarg.0
  IL_000B: call 0x0A000124  // Avalonia.Controls.Window::Close
  IL_0010: ret
  IL_0011: ldarg.2
  IL_0012: callvirt 0x0A000123  // Avalonia.Input.KeyEventArgs::get_Key
  IL_0017: ldc.i4.s 23
  IL_0019: beq.s IL_0025
  IL_001B: ldarg.2
  IL_001C: callvirt 0x0A000123  // Avalonia.Input.KeyEventArgs::get_Key
  IL_0021: ldc.i4.s 25
  IL_0023: bne.un.s IL_0048
  IL_0025: ldarg.0
  IL_0026: ldarg.0
  IL_0027: ldfld 0x04000018  // RuinaModStudio.StageReview.Preview::index
  IL_002C: ldarg.2
  IL_002D: callvirt 0x0A000123  // Avalonia.Input.KeyEventArgs::get_Key
  IL_0032: ldc.i4.s 23
  IL_0034: beq.s IL_0039
  IL_0036: ldc.i4.1
  IL_0037: br.s IL_003A
  IL_0039: ldc.i4.m1
  IL_003A: add
  IL_003B: ldc.i4.0
  IL_003C: call 0x0600001D  // RuinaModStudio.StageReview.Preview::Seek
  IL_0041: ldarg.2
  IL_0042: ldc.i4.1
  IL_0043: callvirt 0x0A000125  // Avalonia.Interactivity.RoutedEventArgs::set_Handled
  IL_0048: ret
.end

.method 0x060000FD <>c::.cctor
.header 0x2 8 0x0
  IL_0000: newobj 0x060000FE  // <>c::.ctor
  IL_0005: stsfld 0x0400009E  // <>c::<>9
  IL_000A: ret
.end

.method 0x060000FE <>c::.ctor
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x0A00001A  // System.Object::.ctor
  IL_0006: ret
.end

.method 0x060000FF <>c::<.ctor>b__21_0
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: ldstr 0x700005EB  // "ID"
  IL_0006: call 0x0A000058  // System.Xml.Linq.XName::op_Implicit
  IL_000B: callvirt 0x0A000059  // System.Xml.Linq.XElement::Attribute
  IL_0010: call 0x0A00005A  // System.Xml.Linq.XAttribute::op_Explicit
  IL_0015: dup
  IL_0016: brtrue.s IL_001E
  IL_0018: pop
  IL_0019: ldstr 0x7000015F  // ""
  IL_001E: ret
.end

.method 0x06000100 <>c::<.ctor>b__21_1
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: callvirt 0x0A000215  // ::get_Key
  IL_0006: ret
.end

.method 0x06000101 <>c::<.ctor>b__21_2
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: call 0x2B000061  // System.Linq.Enumerable::First
  IL_0006: ret
.end

.method 0x06000102 <>c::<Paint>b__24_0
.header 0x2 8 0x0
  IL_0000: ldarga.s 1
  IL_0002: call 0x0A000216  // ::get_Value
  IL_0007: ldfld 0x0A0000F9  // ::Item1
  IL_000C: ldstr 0x70001415  // "  "
  IL_0011: ldarga.s 1
  IL_0013: call 0x0A000217  // ::get_Key
  IL_0018: call 0x0A000119  // System.String::Concat
  IL_001D: ret
.end

.method 0x06000103 <>c__DisplayClass24_0::.ctor
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x0A00001A  // System.Object::.ctor
  IL_0006: ret
.end

.method 0x06000104 <>c__DisplayClass24_0::<Paint>b__1
.header 0x2 8 0x0
  IL_0000: ldarga.s 1
  IL_0002: call 0x0A000217  // ::get_Key
  IL_0007: ldarg.0
  IL_0008: ldfld 0x040000A3  // <>c__DisplayClass24_0::model
  IL_000D: call 0x0A00004A  // System.String::op_Equality
  IL_0012: ret
.end

.method 0x06000105 <>c__DisplayClass24_0::<Paint>b__2
.header 0x2 8 0x0
  IL_0000: ldarga.s 1
  IL_0002: call 0x0A000217  // ::get_Key
  IL_0007: ldarg.0
  IL_0008: ldfld 0x040000A3  // <>c__DisplayClass24_0::model
  IL_000D: call 0x0A00004A  // System.String::op_Equality
  IL_0012: ret
.end
