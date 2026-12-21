
.method 0x06000162 RuinaModStudio.Views.FeatureWindow::get_RemainingSuggestions
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x040000A0  // RuinaModStudio.Views.FeatureWindow::_pending
  IL_0006: ldarg.0
  IL_0007: ldfld 0x040000A1  // RuinaModStudio.Views.FeatureWindow::_reviewed
  IL_000C: call 0x2B00003B  // System.Linq.Enumerable::Except
  IL_0011: call 0x2B000036  // System.Linq.Enumerable::ToList
  IL_0016: ret
.end

.method 0x06000163 RuinaModStudio.Views.FeatureWindow::.ctor
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x2B00000A  // System.Array::Empty
  IL_0006: ldnull
  IL_0007: ldnull
  IL_0008: ldnull
  IL_0009: call 0x06000164  // RuinaModStudio.Views.FeatureWindow::.ctor
  IL_000E: ret
.end

.method 0x06000164 RuinaModStudio.Views.FeatureWindow::.ctor
.header 0x301b 6 0x1100003f
  IL_0000: ldarg.0
  IL_0001: newobj 0x0A00023E  // ::.ctor
  IL_0006: stfld 0x04000099  // RuinaModStudio.Views.FeatureWindow::_checks
  IL_000B: ldarg.0
  IL_000C: newobj 0x0A00023F  // ::.ctor
  IL_0011: stfld 0x0400009A  // RuinaModStudio.Views.FeatureWindow::_headers
  IL_0016: ldarg.0
  IL_0017: newobj 0x0A000240  // ::.ctor
  IL_001C: stfld 0x0400009C  // RuinaModStudio.Views.FeatureWindow::_modes
  IL_0021: ldarg.0
  IL_0022: newobj 0x0A000240  // ::.ctor
  IL_0027: stfld 0x0400009D  // RuinaModStudio.Views.FeatureWindow::_dependencies
  IL_002C: ldarg.0
  IL_002D: call 0x0A000241  // System.StringComparer::get_OrdinalIgnoreCase
  IL_0032: newobj 0x0A000242  // ::.ctor
  IL_0037: stfld 0x0400009E  // RuinaModStudio.Views.FeatureWindow::Hidden
  IL_003C: ldarg.0
  IL_003D: call 0x0A000241  // System.StringComparer::get_OrdinalIgnoreCase
  IL_0042: newobj 0x0A000242  // ::.ctor
  IL_0047: stfld 0x0400009F  // RuinaModStudio.Views.FeatureWindow::Temporary
  IL_004C: ldarg.0
  IL_004D: call 0x0A000241  // System.StringComparer::get_OrdinalIgnoreCase
  IL_0052: newobj 0x0A000242  // ::.ctor
  IL_0057: stfld 0x040000A0  // RuinaModStudio.Views.FeatureWindow::_pending
  IL_005C: ldarg.0
  IL_005D: call 0x0A000241  // System.StringComparer::get_OrdinalIgnoreCase
  IL_0062: newobj 0x0A000242  // ::.ctor
  IL_0067: stfld 0x040000A1  // RuinaModStudio.Views.FeatureWindow::_reviewed
  IL_006C: newobj 0x06000179  // <>c__DisplayClass12_0::.ctor
  IL_0071: stloc.0
  IL_0072: ldloc.0
  IL_0073: ldarg.1
  IL_0074: stfld 0x040000B7  // <>c__DisplayClass12_0::disabled
  IL_0079: ldarg.0
  IL_007A: call 0x0A000101  // Avalonia.Controls.Window::.ctor
  IL_007F: ldloc.0
  IL_0080: ldarg.0
  IL_0081: stfld 0x040000B6  // <>c__DisplayClass12_0::<>4__this
  IL_0086: ldarg.0
  IL_0087: ldc.i4.1
  IL_0088: call 0x0600016A  // RuinaModStudio.Views.FeatureWindow::InitializeComponent
  IL_008D: ldarg.0
  IL_008E: ldfld 0x0400009F  // RuinaModStudio.Views.FeatureWindow::Temporary
  IL_0093: ldarg.s 4
  IL_0095: dup
  IL_0096: brtrue.s IL_009E
  IL_0098: pop
  IL_0099: call 0x2B00000A  // System.Array::Empty
  IL_009E: callvirt 0x0A000243  // ::UnionWith
  IL_00A3: ldarg.0
  IL_00A4: ldfld 0x0400009E  // RuinaModStudio.Views.FeatureWindow::Hidden
  IL_00A9: ldarg.2
  IL_00AA: dup
  IL_00AB: brtrue.s IL_00B3
  IL_00AD: pop
  IL_00AE: call 0x2B00000A  // System.Array::Empty
  IL_00B3: callvirt 0x0A000243  // ::UnionWith
  IL_00B8: ldarg.0
  IL_00B9: ldfld 0x040000A0  // RuinaModStudio.Views.FeatureWindow::_pending
  IL_00BE: ldarg.3
  IL_00BF: dup
  IL_00C0: brtrue.s IL_00C8
  IL_00C2: pop
  IL_00C3: call 0x2B00000A  // System.Array::Empty
  IL_00C8: callvirt 0x0A000243  // ::UnionWith
  IL_00CD: ldarg.0
  IL_00CE: ldfld 0x040000A5  // RuinaModStudio.Views.FeatureWindow::Suggestions
  IL_00D3: ldarg.0
  IL_00D4: ldfld 0x040000A0  // RuinaModStudio.Views.FeatureWindow::_pending
  IL_00D9: callvirt 0x0A000244  // ::get_Count
  IL_00DE: ldc.i4.0
  IL_00DF: cgt
  IL_00E1: callvirt 0x0A00010D  // Avalonia.Visual::set_IsVisible
  IL_00E6: ldarg.0
  IL_00E7: ldfld 0x040000A5  // RuinaModStudio.Views.FeatureWindow::Suggestions
  IL_00EC: ldloca.s 1
  IL_00EE: ldc.i4.5
  IL_00EF: ldc.i4.1
  IL_00F0: call 0x0A0000C7  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::.ctor
  IL_00F5: ldloca.s 1
  IL_00F7: ldstr 0x70002414  // "新增 "
  IL_00FC: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_0101: ldloca.s 1
  IL_0103: ldarg.0
  IL_0104: ldfld 0x040000A0  // RuinaModStudio.Views.FeatureWindow::_pending
  IL_0109: callvirt 0x0A000244  // ::get_Count
  IL_010E: call 0x2B000006  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_0113: ldloca.s 1
  IL_0115: ldstr 0x7000241C  // " 项"
  IL_011A: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_011F: ldloca.s 1
  IL_0121: call 0x0A0000CE  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::ToStringAndClear
  IL_0126: callvirt 0x0A000125  // Avalonia.Controls.ContentControl::set_Content
  IL_012B: ldarg.0
  IL_012C: ldfld 0x040000A5  // RuinaModStudio.Views.FeatureWindow::Suggestions
  IL_0131: ldloc.0
  IL_0132: ldftn 0x0600017A  // <>c__DisplayClass12_0::<.ctor>b__0
  IL_0138: newobj 0x0A000157  // ::.ctor
  IL_013D: callvirt 0x0A000245  // Avalonia.Controls.Button::add_Click
  IL_0142: ldsfld 0x040013A2  // RuinaModStudio.Services.FeatureCatalog::Items
  IL_0147: ldsfld 0x040000AD  // <>c::<>9__12_7
  IL_014C: dup
  IL_014D: brtrue.s IL_0166
  IL_014F: pop
  IL_0150: ldsfld 0x040000AC  // <>c::<>9
  IL_0155: ldftn 0x06000170  // <>c::<.ctor>b__12_7
  IL_015B: newobj 0x0A000246  // ::.ctor
  IL_0160: dup
  IL_0161: stsfld 0x040000AD  // <>c::<>9__12_7
  IL_0166: call 0x2B00003C  // System.Linq.Enumerable::OrderBy
  IL_016B: callvirt 0x0A000248  // ::GetEnumerator
  IL_0170: stloc.2
  IL_0171: br IL_0507
  IL_0176: newobj 0x06000181  // <>c__DisplayClass12_1::.ctor
  IL_017B: stloc.3
  IL_017C: ldloc.3
  IL_017D: ldloc.0
  IL_017E: stfld 0x040000B9  // <>c__DisplayClass12_1::CS$<>8__locals1
  IL_0183: ldloc.3
  IL_0184: ldloc.2
  IL_0185: callvirt 0x0A000249  // ::get_Current
  IL_018A: stfld 0x040000B8  // <>c__DisplayClass12_1::f
  IL_018F: ldarg.0
  IL_0190: ldfld 0x0400009A  // RuinaModStudio.Views.FeatureWindow::_headers
  IL_0195: ldloc.3
  IL_0196: ldfld 0x040000B8  // <>c__DisplayClass12_1::f
  IL_019B: callvirt 0x060012DB  // RuinaModStudio.Services.Feature::get_Group
  IL_01A0: callvirt 0x0A00024A  // ::ContainsKey
  IL_01A5: brtrue IL_0294
  IL_01AA: newobj 0x0A000132  // Avalonia.Controls.TextBlock::.ctor
  IL_01AF: dup
  IL_01B0: ldloc.3
  IL_01B1: ldfld 0x040000B8  // <>c__DisplayClass12_1::f
  IL_01B6: callvirt 0x060012DB  // RuinaModStudio.Services.Feature::get_Group
  IL_01BB: callvirt 0x0A00010C  // Avalonia.Controls.TextBlock::set_Text
  IL_01C0: dup
  IL_01C1: ldc.i4 600
  IL_01C6: callvirt 0x0A000134  // Avalonia.Controls.TextBlock::set_FontWeight
  IL_01CB: dup
  IL_01CC: ldc.r8 0x1.0000000000000p+1
  IL_01D5: ldc.r8 0x1.4000000000000p+3
  IL_01DE: ldc.r8 0x0.0p+0
  IL_01E7: ldc.r8 0x1.8000000000000p+1
  IL_01F0: newobj 0x0A000090  // Avalonia.Thickness::.ctor
  IL_01F5: callvirt 0x0A000126  // Avalonia.Layout.Layoutable::set_Margin
  IL_01FA: dup
  IL_01FB: ldc.r8 0x1.0000000000000p+4
  IL_0204: callvirt 0x0A000133  // Avalonia.Controls.TextBlock::set_FontSize
  IL_0209: stloc.s 8
  IL_020B: newobj 0x0A00012F  // Avalonia.Controls.StackPanel::.ctor
  IL_0210: dup
  IL_0211: ldc.i4.0
  IL_0212: callvirt 0x0A000152  // Avalonia.Controls.StackPanel::set_Orientation
  IL_0217: dup
  IL_0218: ldc.r8 0x1.8000000000000p+2
  IL_0221: callvirt 0x0A000131  // Avalonia.Controls.StackPanel::set_Spacing
  IL_0226: stloc.s 9
  IL_0228: ldloc.s 9
  IL_022A: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_022F: ldloc.s 8
  IL_0231: callvirt 0x0A000130  // ::Add
  IL_0236: ldloc.s 9
  IL_0238: ldstr 0x70002422  // "启用本组"
  IL_023D: ldloc.3
  IL_023E: ldftn 0x06000183  // <>c__DisplayClass12_1::<.ctor>b__12
  IL_0244: newobj 0x0A0001A3  // System.Action::.ctor
  IL_0249: ldc.i4.0
  IL_024A: call 0x06000BC0  // RuinaModStudio.Views.StudioPanel::Command
  IL_024F: pop
  IL_0250: ldloc.s 9
  IL_0252: ldstr 0x7000242C  // "关闭本组"
  IL_0257: ldloc.3
  IL_0258: ldftn 0x06000184  // <>c__DisplayClass12_1::<.ctor>b__13
  IL_025E: newobj 0x0A0001A3  // System.Action::.ctor
  IL_0263: ldc.i4.0
  IL_0264: call 0x06000BC0  // RuinaModStudio.Views.StudioPanel::Command
  IL_0269: pop
  IL_026A: ldarg.0
  IL_026B: ldfld 0x040000A8  // RuinaModStudio.Views.FeatureWindow::Rows
  IL_0270: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_0275: ldloc.s 9
  IL_0277: callvirt 0x0A000130  // ::Add
  IL_027C: ldarg.0
  IL_027D: ldfld 0x0400009A  // RuinaModStudio.Views.FeatureWindow::_headers
  IL_0282: ldloc.3
  IL_0283: ldfld 0x040000B8  // <>c__DisplayClass12_1::f
  IL_0288: callvirt 0x060012DB  // RuinaModStudio.Services.Feature::get_Group
  IL_028D: ldloc.s 9
  IL_028F: callvirt 0x0A00024B  // ::Add
  IL_0294: newobj 0x0A00012F  // Avalonia.Controls.StackPanel::.ctor
  IL_0299: dup
  IL_029A: ldc.r8 0x1.0000000000000p+0
  IL_02A3: callvirt 0x0A000131  // Avalonia.Controls.StackPanel::set_Spacing
  IL_02A8: stloc.s 4
  IL_02AA: ldloc.s 4
  IL_02AC: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_02B1: newobj 0x0A000132  // Avalonia.Controls.TextBlock::.ctor
  IL_02B6: dup
  IL_02B7: ldarg.0
  IL_02B8: ldfld 0x040000A0  // RuinaModStudio.Views.FeatureWindow::_pending
  IL_02BD: ldloc.3
  IL_02BE: ldfld 0x040000B8  // <>c__DisplayClass12_1::f
  IL_02C3: callvirt 0x060012D9  // RuinaModStudio.Services.Feature::get_Id
  IL_02C8: callvirt 0x0A00024C  // ::Contains
  IL_02CD: brtrue.s IL_02D6
  IL_02CF: ldstr 0x700012C1  // ""
  IL_02D4: br.s IL_02DB
  IL_02D6: ldstr 0x70002436  // "新增   ·   "
  IL_02DB: ldloc.3
  IL_02DC: ldfld 0x040000B8  // <>c__DisplayClass12_1::f
  IL_02E1: callvirt 0x060012DD  // RuinaModStudio.Services.Feature::get_Title
  IL_02E6: call 0x0A0000DE  // System.String::Concat
  IL_02EB: callvirt 0x0A00010C  // Avalonia.Controls.TextBlock::set_Text
  IL_02F0: dup
  IL_02F1: ldc.i4 600
  IL_02F6: callvirt 0x0A000134  // Avalonia.Controls.TextBlock::set_FontWeight
  IL_02FB: callvirt 0x0A000130  // ::Add
  IL_0300: ldloc.s 4
  IL_0302: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_0307: newobj 0x0A000132  // Avalonia.Controls.TextBlock::.ctor
  IL_030C: dup
  IL_030D: ldloc.3
  IL_030E: ldfld 0x040000B8  // <>c__DisplayClass12_1::f
  IL_0313: callvirt 0x060012DF  // RuinaModStudio.Services.Feature::get_Description
  IL_0318: callvirt 0x0A00010C  // Avalonia.Controls.TextBlock::set_Text
  IL_031D: dup
  IL_031E: callvirt 0x0A000137  // Avalonia.StyledElement::get_Classes
  IL_0323: ldstr 0x700006A6  // "muted"
  IL_0328: callvirt 0x0A00024D  // ::Add
  IL_032D: dup
  IL_032E: ldc.r8 0x1.8000000000000p+3
  IL_0337: callvirt 0x0A000133  // Avalonia.Controls.TextBlock::set_FontSize
  IL_033C: dup
  IL_033D: ldc.i4.1
  IL_033E: callvirt 0x0A000136  // Avalonia.Controls.TextBlock::set_TextWrapping
  IL_0343: callvirt 0x0A000130  // ::Add
  IL_0348: newobj 0x0A00014A  // Avalonia.Controls.CheckBox::.ctor
  IL_034D: dup
  IL_034E: ldloc.s 4
  IL_0350: callvirt 0x0A000125  // Avalonia.Controls.ContentControl::set_Content
  IL_0355: dup
  IL_0356: ldloc.3
  IL_0357: ldfld 0x040000B8  // <>c__DisplayClass12_1::f
  IL_035C: callvirt 0x060012D9  // RuinaModStudio.Services.Feature::get_Id
  IL_0361: callvirt 0x0A00024E  // Avalonia.Controls.Control::set_Tag
  IL_0366: dup
  IL_0367: ldc.i4.0
  IL_0368: callvirt 0x0A000153  // Avalonia.Layout.Layoutable::set_HorizontalAlignment
  IL_036D: dup
  IL_036E: ldc.r8 0x1.8000000000000p+3
  IL_0377: ldc.r8 0x1.8000000000000p+2
  IL_0380: newobj 0x0A000069  // Avalonia.Thickness::.ctor
  IL_0385: callvirt 0x0A00024F  // Avalonia.Controls.Primitives.TemplatedControl::set_Padding
  IL_038A: dup
  IL_038B: ldloc.3
  IL_038C: ldfld 0x040000B9  // <>c__DisplayClass12_1::CS$<>8__locals1
  IL_0391: ldfld 0x040000B7  // <>c__DisplayClass12_0::disabled
  IL_0396: ldloc.3
  IL_0397: ldfld 0x040000B8  // <>c__DisplayClass12_1::f
  IL_039C: callvirt 0x060012D9  // RuinaModStudio.Services.Feature::get_Id
  IL_03A1: call 0x060012F0  // RuinaModStudio.Services.FeatureCatalog::Enabled
  IL_03A6: newobj 0x0A000250  // ::.ctor
  IL_03AB: callvirt 0x0A000251  // Avalonia.Controls.Primitives.ToggleButton::set_IsChecked
  IL_03B0: stloc.s 5
  IL_03B2: ldloc.s 5
  IL_03B4: ldloc.3
  IL_03B5: ldftn 0x06000185  // <>c__DisplayClass12_1::<.ctor>b__8
  IL_03BB: newobj 0x0A000157  // ::.ctor
  IL_03C0: callvirt 0x0A000252  // Avalonia.Controls.Primitives.ToggleButton::add_IsCheckedChanged
  IL_03C5: ldarg.0
  IL_03C6: ldfld 0x04000099  // RuinaModStudio.Views.FeatureWindow::_checks
  IL_03CB: ldloc.3
  IL_03CC: ldfld 0x040000B8  // <>c__DisplayClass12_1::f
  IL_03D1: ldloc.s 5
  IL_03D3: callvirt 0x0A000253  // ::Add
  IL_03D8: newobj 0x0A000124  // Avalonia.Controls.Grid::.ctor
  IL_03DD: dup
  IL_03DE: ldstr 0x7000244A  // "*,Auto,Auto"
  IL_03E3: newobj 0x0A000254  // Avalonia.Controls.ColumnDefinitions::.ctor
  IL_03E8: callvirt 0x0A000144  // Avalonia.Controls.Grid::set_ColumnDefinitions
  IL_03ED: stloc.s 6
  IL_03EF: ldloc.s 6
  IL_03F1: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_03F6: ldloc.s 5
  IL_03F8: callvirt 0x0A000130  // ::Add
  IL_03FD: newobj 0x0A000154  // Avalonia.Controls.Button::.ctor
  IL_0402: dup
  IL_0403: ldc.i4.2
  IL_0404: callvirt 0x0A0001C0  // Avalonia.Layout.Layoutable::set_VerticalAlignment
  IL_0409: dup
  IL_040A: ldc.r8 0x1.4000000000000p+2
  IL_0413: ldc.r8 0x0.0p+0
  IL_041C: newobj 0x0A000069  // Avalonia.Thickness::.ctor
  IL_0421: callvirt 0x0A000126  // Avalonia.Layout.Layoutable::set_Margin
  IL_0426: stloc.s 7
  IL_0428: ldloc.s 7
  IL_042A: ldloc.3
  IL_042B: ldftn 0x06000186  // <>c__DisplayClass12_1::<.ctor>b__9
  IL_0431: newobj 0x0A000157  // ::.ctor
  IL_0436: callvirt 0x0A000245  // Avalonia.Controls.Button::add_Click
  IL_043B: ldarg.0
  IL_043C: ldfld 0x0400009C  // RuinaModStudio.Views.FeatureWindow::_modes
  IL_0441: ldloc.3
  IL_0442: ldfld 0x040000B8  // <>c__DisplayClass12_1::f
  IL_0447: ldloc.s 7
  IL_0449: callvirt 0x0A000255  // ::Add
  IL_044E: ldloc.s 7
  IL_0450: ldc.i4.2
  IL_0451: call 0x0A000146  // Avalonia.Controls.Grid::SetColumn
  IL_0456: ldloc.s 6
  IL_0458: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_045D: ldloc.s 7
  IL_045F: callvirt 0x0A000130  // ::Add
  IL_0464: ldloc.3
  IL_0465: ldfld 0x040000B8  // <>c__DisplayClass12_1::f
  IL_046A: callvirt 0x060012D9  // RuinaModStudio.Services.Feature::get_Id
  IL_046F: call 0x060012EB  // RuinaModStudio.Services.FeatureCatalog::Parent
  IL_0474: brtrue.s IL_04A0
  IL_0476: ldloc.3
  IL_0477: ldfld 0x040000B8  // <>c__DisplayClass12_1::f
  IL_047C: callvirt 0x060012D9  // RuinaModStudio.Services.Feature::get_Id
  IL_0481: call 0x060012EE  // RuinaModStudio.Services.FeatureCatalog::ExternalRequirement
  IL_0486: brtrue.s IL_04A0
  IL_0488: ldsfld 0x040013A2  // RuinaModStudio.Services.FeatureCatalog::Items
  IL_048D: ldloc.3
  IL_048E: ldftn 0x06000187  // <>c__DisplayClass12_1::<.ctor>b__10
  IL_0494: newobj 0x0A000256  // ::.ctor
  IL_0499: call 0x2B00003D  // System.Linq.Enumerable::Any
  IL_049E: brfalse.s IL_04F5
  IL_04A0: newobj 0x0A000154  // Avalonia.Controls.Button::.ctor
  IL_04A5: dup
  IL_04A6: ldstr 0x70002462  // "依赖"
  IL_04AB: callvirt 0x0A000125  // Avalonia.Controls.ContentControl::set_Content
  IL_04B0: dup
  IL_04B1: ldc.i4.2
  IL_04B2: callvirt 0x0A0001C0  // Avalonia.Layout.Layoutable::set_VerticalAlignment
  IL_04B7: stloc.s 10
  IL_04B9: ldloc.s 10
  IL_04BB: ldloc.3
  IL_04BC: ldftn 0x06000188  // <>c__DisplayClass12_1::<.ctor>b__14
  IL_04C2: newobj 0x0A000157  // ::.ctor
  IL_04C7: callvirt 0x0A000245  // Avalonia.Controls.Button::add_Click
  IL_04CC: ldarg.0
  IL_04CD: ldfld 0x0400009D  // RuinaModStudio.Views.FeatureWindow::_dependencies
  IL_04D2: ldloc.3
  IL_04D3: ldfld 0x040000B8  // <>c__DisplayClass12_1::f
  IL_04D8: ldloc.s 10
  IL_04DA: callvirt 0x0A000255  // ::Add
  IL_04DF: ldloc.s 10
  IL_04E1: ldc.i4.1
  IL_04E2: call 0x0A000146  // Avalonia.Controls.Grid::SetColumn
  IL_04E7: ldloc.s 6
  IL_04E9: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_04EE: ldloc.s 10
  IL_04F0: callvirt 0x0A000130  // ::Add
  IL_04F5: ldarg.0
  IL_04F6: ldfld 0x040000A8  // RuinaModStudio.Views.FeatureWindow::Rows
  IL_04FB: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_0500: ldloc.s 6
  IL_0502: callvirt 0x0A000130  // ::Add
  IL_0507: ldloc.2
  IL_0508: callvirt 0x0A00005D  // System.Collections.IEnumerator::MoveNext
  IL_050D: brtrue IL_0176
  IL_0512: leave.s IL_051E
  IL_0514: ldloc.2
  IL_0515: brfalse.s IL_051D
  IL_0517: ldloc.2
  IL_0518: callvirt 0x0A00005F  // System.IDisposable::Dispose
  IL_051D: endfinally
  IL_051E: ldarg.0
  IL_051F: ldfld 0x040000A3  // RuinaModStudio.Views.FeatureWindow::Profiles
  IL_0524: ldsfld 0x040013A3  // RuinaModStudio.Services.FeatureCatalog::Profiles
  IL_0529: callvirt 0x0A000257  // ::get_Keys
  IL_052E: ldstr 0x70002468  // "自定义"
  IL_0533: call 0x2B00003E  // System.Linq.Enumerable::Append
  IL_0538: call 0x2B000003  // System.Linq.Enumerable::ToArray
  IL_053D: callvirt 0x0A000186  // Avalonia.Controls.ItemsControl::set_ItemsSource
  IL_0542: ldarg.0
  IL_0543: ldfld 0x040000A3  // RuinaModStudio.Views.FeatureWindow::Profiles
  IL_0548: ldarg.0
  IL_0549: ldfld 0x0400009E  // RuinaModStudio.Views.FeatureWindow::Hidden
  IL_054E: callvirt 0x0A000244  // ::get_Count
  IL_0553: brtrue.s IL_0562
  IL_0555: ldarg.0
  IL_0556: ldfld 0x0400009F  // RuinaModStudio.Views.FeatureWindow::Temporary
  IL_055B: callvirt 0x0A000244  // ::get_Count
  IL_0560: brfalse.s IL_0569
  IL_0562: ldstr 0x70002468  // "自定义"
  IL_0567: br.s IL_0591
  IL_0569: ldsfld 0x040013A3  // RuinaModStudio.Services.FeatureCatalog::Profiles
  IL_056E: ldloc.0
  IL_056F: ldftn 0x0600017B  // <>c__DisplayClass12_0::<.ctor>b__1
  IL_0575: newobj 0x0A000259  // ::.ctor
  IL_057A: call 0x2B00003F  // System.Linq.Enumerable::FirstOrDefault
  IL_057F: stloc.s 11
  IL_0581: ldloca.s 11
  IL_0583: call 0x0A00025B  // ::get_Key
  IL_0588: dup
  IL_0589: brtrue.s IL_0591
  IL_058B: pop
  IL_058C: ldstr 0x70002468  // "自定义"
  IL_0591: callvirt 0x0A00025C  // Avalonia.Controls.Primitives.SelectingItemsControl::set_SelectedItem
  IL_0596: ldarg.0
  IL_0597: ldfld 0x040000A3  // RuinaModStudio.Views.FeatureWindow::Profiles
  IL_059C: ldloc.0
  IL_059D: ldftn 0x0600017C  // <>c__DisplayClass12_0::<.ctor>b__2
  IL_05A3: newobj 0x0A0001C4  // ::.ctor
  IL_05A8: callvirt 0x0A00025D  // Avalonia.Controls.Primitives.SelectingItemsControl::add_SelectionChanged
  IL_05AD: ldarg.0
  IL_05AE: ldfld 0x040000A6  // RuinaModStudio.Views.FeatureWindow::RestoreDefault
  IL_05B3: ldloc.0
  IL_05B4: ldftn 0x0600017D  // <>c__DisplayClass12_0::<.ctor>b__3
  IL_05BA: newobj 0x0A000157  // ::.ctor
  IL_05BF: callvirt 0x0A000245  // Avalonia.Controls.Button::add_Click
  IL_05C4: ldarg.0
  IL_05C5: ldfld 0x040000A4  // RuinaModStudio.Views.FeatureWindow::Search
  IL_05CA: ldloc.0
  IL_05CB: ldftn 0x0600017E  // <>c__DisplayClass12_0::<.ctor>b__4
  IL_05D1: newobj 0x0A000102  // ::.ctor
  IL_05D6: callvirt 0x0A000103  // Avalonia.Controls.TextBox::add_TextChanged
  IL_05DB: ldarg.0
  IL_05DC: ldfld 0x040000A7  // RuinaModStudio.Views.FeatureWindow::HideOptional
  IL_05E1: ldloc.0
  IL_05E2: ldftn 0x0600017F  // <>c__DisplayClass12_0::<.ctor>b__5
  IL_05E8: newobj 0x0A000157  // ::.ctor
  IL_05ED: callvirt 0x0A000245  // Avalonia.Controls.Button::add_Click
  IL_05F2: ldarg.0
  IL_05F3: ldfld 0x040000AA  // RuinaModStudio.Views.FeatureWindow::Apply
  IL_05F8: ldloc.0
  IL_05F9: ldftn 0x06000180  // <>c__DisplayClass12_0::<.ctor>b__6
  IL_05FF: newobj 0x0A000157  // ::.ctor
  IL_0604: callvirt 0x0A000245  // Avalonia.Controls.Button::add_Click
  IL_0609: ldarg.0
  IL_060A: call 0x06000168  // RuinaModStudio.Views.FeatureWindow::Refresh
  IL_060F: ret
.eh.fat 2 369 931 1300 10 0
.end

.method 0x06000165 RuinaModStudio.Views.FeatureWindow::Disabled
.header 0x3013 3 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04000099  // RuinaModStudio.Views.FeatureWindow::_checks
  IL_0006: ldsfld 0x040000AF  // <>c::<>9__13_0
  IL_000B: dup
  IL_000C: brtrue.s IL_0025
  IL_000E: pop
  IL_000F: ldsfld 0x040000AC  // <>c::<>9
  IL_0014: ldftn 0x06000172  // <>c::<Disabled>b__13_0
  IL_001A: newobj 0x0A00025E  // ::.ctor
  IL_001F: dup
  IL_0020: stsfld 0x040000AF  // <>c::<>9__13_0
  IL_0025: call 0x2B000040  // System.Linq.Enumerable::Where
  IL_002A: ldsfld 0x040000B0  // <>c::<>9__13_1
  IL_002F: dup
  IL_0030: brtrue.s IL_0049
  IL_0032: pop
  IL_0033: ldsfld 0x040000AC  // <>c::<>9
  IL_0038: ldftn 0x06000173  // <>c::<Disabled>b__13_1
  IL_003E: newobj 0x0A00025F  // ::.ctor
  IL_0043: dup
  IL_0044: stsfld 0x040000B0  // <>c::<>9__13_1
  IL_0049: call 0x2B000041  // System.Linq.Enumerable::Select
  IL_004E: call 0x0A000241  // System.StringComparer::get_OrdinalIgnoreCase
  IL_0053: call 0x2B000042  // System.Linq.Enumerable::ToHashSet
  IL_0058: ret
.end

.method 0x06000166 RuinaModStudio.Views.FeatureWindow::SetDisabled
.header 0x301b 3 0x11000040
  IL_0000: ldarg.0
  IL_0001: ldc.i4.1
  IL_0002: stfld 0x0400009B  // RuinaModStudio.Views.FeatureWindow::_applying
  IL_0007: ldarg.0
  IL_0008: ldfld 0x040000A1  // RuinaModStudio.Views.FeatureWindow::_reviewed
  IL_000D: ldarg.0
  IL_000E: ldfld 0x040000A0  // RuinaModStudio.Views.FeatureWindow::_pending
  IL_0013: callvirt 0x0A000243  // ::UnionWith
  IL_0018: ldarg.0
  IL_0019: ldfld 0x0400009E  // RuinaModStudio.Views.FeatureWindow::Hidden
  IL_001E: ldsfld 0x040000B1  // <>c::<>9__14_0
  IL_0023: dup
  IL_0024: brtrue.s IL_003D
  IL_0026: pop
  IL_0027: ldsfld 0x040000AC  // <>c::<>9
  IL_002C: ldftn 0x06000174  // <>c::<SetDisabled>b__14_0
  IL_0032: newobj 0x0A000261  // ::.ctor
  IL_0037: dup
  IL_0038: stsfld 0x040000B1  // <>c::<>9__14_0
  IL_003D: callvirt 0x0A000262  // ::RemoveWhere
  IL_0042: pop
  IL_0043: ldarg.0
  IL_0044: ldfld 0x0400009F  // RuinaModStudio.Views.FeatureWindow::Temporary
  IL_0049: callvirt 0x0A000263  // ::Clear
  IL_004E: ldarg.1
  IL_004F: call 0x0A000241  // System.StringComparer::get_OrdinalIgnoreCase
  IL_0054: call 0x2B000042  // System.Linq.Enumerable::ToHashSet
  IL_0059: stloc.0
  IL_005A: ldarg.0
  IL_005B: ldfld 0x04000099  // RuinaModStudio.Views.FeatureWindow::_checks
  IL_0060: callvirt 0x0A000264  // ::GetEnumerator
  IL_0065: stloc.1
  IL_0066: br.s IL_0099
  IL_0068: ldloca.s 1
  IL_006A: call 0x0A000265  // ::get_Current
  IL_006F: stloc.3
  IL_0070: ldloca.s 3
  IL_0072: ldloca.s 4
  IL_0074: ldloca.s 5
  IL_0076: call 0x0A000266  // ::Deconstruct
  IL_007B: ldloc.s 4
  IL_007D: stloc.2
  IL_007E: ldloc.s 5
  IL_0080: ldloc.0
  IL_0081: ldloc.2
  IL_0082: callvirt 0x060012D9  // RuinaModStudio.Services.Feature::get_Id
  IL_0087: callvirt 0x0A00024C  // ::Contains
  IL_008C: ldc.i4.0
  IL_008D: ceq
  IL_008F: newobj 0x0A000250  // ::.ctor
  IL_0094: callvirt 0x0A000251  // Avalonia.Controls.Primitives.ToggleButton::set_IsChecked
  IL_0099: ldloca.s 1
  IL_009B: call 0x0A000267  // ::MoveNext
  IL_00A0: brtrue.s IL_0068
  IL_00A2: leave.s IL_00B2
  IL_00A4: ldloca.s 1
  IL_00A6: constrained. 0x1B00006D
  IL_00AC: callvirt 0x0A00005F  // System.IDisposable::Dispose
  IL_00B1: endfinally
  IL_00B2: ldarg.0
  IL_00B3: ldc.i4.0
  IL_00B4: stfld 0x0400009B  // RuinaModStudio.Views.FeatureWindow::_applying
  IL_00B9: ldarg.0
  IL_00BA: call 0x06000168  // RuinaModStudio.Views.FeatureWindow::Refresh
  IL_00BF: ret
.eh.small 2 102 62 164 14 0
.end

.method 0x06000167 RuinaModStudio.Views.FeatureWindow::ExplainDependency
.header 0x3013 2 0x11000041
  IL_0000: ldloca.s 0
  IL_0002: call 0x0A000268  // System.Runtime.CompilerServices.AsyncTaskMethodBuilder::Create
  IL_0007: stfld 0x040000C7  // <ExplainDependency>d__15::<>t__builder
  IL_000C: ldloca.s 0
  IL_000E: ldarg.0
  IL_000F: stfld 0x040000C9  // <ExplainDependency>d__15::<>4__this
  IL_0014: ldloca.s 0
  IL_0016: ldarg.1
  IL_0017: stfld 0x040000C8  // <ExplainDependency>d__15::child
  IL_001C: ldloca.s 0
  IL_001E: ldc.i4.m1
  IL_001F: stfld 0x040000C6  // <ExplainDependency>d__15::<>1__state
  IL_0024: ldloca.s 0
  IL_0026: ldflda 0x040000C7  // <ExplainDependency>d__15::<>t__builder
  IL_002B: ldloca.s 0
  IL_002D: call 0x2B000043  // System.Runtime.CompilerServices.AsyncTaskMethodBuilder::Start
  IL_0032: ldloca.s 0
  IL_0034: ldflda 0x040000C7  // <ExplainDependency>d__15::<>t__builder
  IL_0039: call 0x0A00026A  // System.Runtime.CompilerServices.AsyncTaskMethodBuilder::get_Task
  IL_003E: ret
.end

.method 0x06000168 RuinaModStudio.Views.FeatureWindow::Refresh
.header 0x301b 4 0x11000042
  IL_0000: ldarg.0
  IL_0001: ldfld 0x040000A4  // RuinaModStudio.Views.FeatureWindow::Search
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
  IL_0022: ldfld 0x04000099  // RuinaModStudio.Views.FeatureWindow::_checks
  IL_0027: callvirt 0x0A000264  // ::GetEnumerator
  IL_002C: stloc.1
  IL_002D: br IL_02C1
  IL_0032: ldloca.s 1
  IL_0034: call 0x0A000265  // ::get_Current
  IL_0039: stloc.s 4
  IL_003B: ldloca.s 4
  IL_003D: ldloca.s 5
  IL_003F: ldloca.s 6
  IL_0041: call 0x0A000266  // ::Deconstruct
  IL_0046: ldloc.s 5
  IL_0048: stloc.2
  IL_0049: ldloc.s 6
  IL_004B: stloc.3
  IL_004C: ldloc.3
  IL_004D: ldloc.0
  IL_004E: ldstr 0x70002470  // "新增"
  IL_0053: call 0x0A000062  // System.String::op_Equality
  IL_0058: brtrue.s IL_00CB
  IL_005A: ldc.i4.3
  IL_005B: ldc.i4.4
  IL_005C: newobj 0x0A0000C7  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::.ctor
  IL_0061: stloc.s 9
  IL_0063: ldloca.s 9
  IL_0065: ldloc.2
  IL_0066: callvirt 0x060012DD  // RuinaModStudio.Services.Feature::get_Title
  IL_006B: call 0x0A0000CB  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_0070: ldloca.s 9
  IL_0072: ldstr 0x70002476  // " "
  IL_0077: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_007C: ldloca.s 9
  IL_007E: ldloc.2
  IL_007F: callvirt 0x060012DF  // RuinaModStudio.Services.Feature::get_Description
  IL_0084: call 0x0A0000CB  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_0089: ldloca.s 9
  IL_008B: ldstr 0x70002476  // " "
  IL_0090: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_0095: ldloca.s 9
  IL_0097: ldloc.2
  IL_0098: callvirt 0x060012DB  // RuinaModStudio.Services.Feature::get_Group
  IL_009D: call 0x0A0000CB  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_00A2: ldloca.s 9
  IL_00A4: ldstr 0x70002476  // " "
  IL_00A9: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_00AE: ldloca.s 9
  IL_00B0: ldloc.2
  IL_00B1: callvirt 0x060012D9  // RuinaModStudio.Services.Feature::get_Id
  IL_00B6: call 0x0A0000CB  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_00BB: ldloca.s 9
  IL_00BD: call 0x0A0000CE  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::ToStringAndClear
  IL_00C2: ldloc.0
  IL_00C3: ldc.i4.5
  IL_00C4: callvirt 0x0A000238  // System.String::Contains
  IL_00C9: br.s IL_00DC
  IL_00CB: ldarg.0
  IL_00CC: ldfld 0x040000A0  // RuinaModStudio.Views.FeatureWindow::_pending
  IL_00D1: ldloc.2
  IL_00D2: callvirt 0x060012D9  // RuinaModStudio.Services.Feature::get_Id
  IL_00D7: callvirt 0x0A00024C  // ::Contains
  IL_00DC: callvirt 0x0A00010D  // Avalonia.Visual::set_IsVisible
  IL_00E1: ldloc.3
  IL_00E2: callvirt 0x0A00026B  // Avalonia.StyledElement::get_Parent
  IL_00E7: castclass 0x01000099  // Avalonia.Controls.Grid
  IL_00EC: ldloc.3
  IL_00ED: callvirt 0x0A00026C  // Avalonia.Visual::get_IsVisible
  IL_00F2: callvirt 0x0A00010D  // Avalonia.Visual::set_IsVisible
  IL_00F7: ldarg.0
  IL_00F8: ldfld 0x0400009C  // RuinaModStudio.Views.FeatureWindow::_modes
  IL_00FD: ldloc.2
  IL_00FE: callvirt 0x0A00026D  // ::get_Item
  IL_0103: stloc.s 7
  IL_0105: ldloc.s 7
  IL_0107: stloc.s 10
  IL_0109: ldloc.2
  IL_010A: callvirt 0x060012D9  // RuinaModStudio.Services.Feature::get_Id
  IL_010F: stloc.s 11
  IL_0111: ldloc.s 11
  IL_0113: brfalse IL_021C
  IL_0118: ldloc.s 11
  IL_011A: call 0x0A0000D0  // System.String::get_Length
  IL_011F: stloc.s 13
  IL_0121: ldloc.s 13
  IL_0123: ldc.i4.s 9
  IL_0125: sub
  IL_0126: switch IL_014C,IL_0167,IL_021C,IL_0209,IL_021C,IL_021C,IL_01B9
  IL_0147: br IL_021C
  IL_014C: ldloc.s 11
  IL_014E: ldc.i4.0
  IL_014F: call 0x0A0000D1  // System.String::get_Chars
  IL_0154: stloc.s 14
  IL_0156: ldloc.s 14
  IL_0158: ldc.i4.s 104
  IL_015A: beq.s IL_01A9
  IL_015C: ldloc.s 14
  IL_015E: ldc.i4.s 115
  IL_0160: beq.s IL_0199
  IL_0162: br IL_021C
  IL_0167: ldloc.s 11
  IL_0169: ldc.i4.0
  IL_016A: call 0x0A0000D1  // System.String::get_Chars
  IL_016F: stloc.s 14
  IL_0171: ldloc.s 14
  IL_0173: ldc.i4.s 102
  IL_0175: bgt.un.s IL_0188
  IL_0177: ldloc.s 14
  IL_0179: ldc.i4.s 99
  IL_017B: beq.s IL_01E9
  IL_017D: ldloc.s 14
  IL_017F: ldc.i4.s 102
  IL_0181: beq.s IL_01C9
  IL_0183: br IL_021C
  IL_0188: ldloc.s 14
  IL_018A: ldc.i4.s 108
  IL_018C: beq.s IL_01D9
  IL_018E: ldloc.s 14
  IL_0190: ldc.i4.s 109
  IL_0192: beq.s IL_01F9
  IL_0194: br IL_021C
  IL_0199: ldloc.s 11
  IL_019B: ldstr 0x7000247A  // "snapshots"
  IL_01A0: call 0x0A000062  // System.String::op_Equality
  IL_01A5: brtrue.s IL_0217
  IL_01A7: br.s IL_021C
  IL_01A9: ldloc.s 11
  IL_01AB: ldstr 0x7000248E  // "highlight"
  IL_01B0: call 0x0A000062  // System.String::op_Equality
  IL_01B5: brtrue.s IL_0217
  IL_01B7: br.s IL_021C
  IL_01B9: ldloc.s 11
  IL_01BB: ldstr 0x700024A2  // "autoDescription"
  IL_01C0: call 0x0A000062  // System.String::op_Equality
  IL_01C5: brtrue.s IL_0217
  IL_01C7: br.s IL_021C
  IL_01C9: ldloc.s 11
  IL_01CB: ldstr 0x700024C2  // "fieldHints"
  IL_01D0: call 0x0A000062  // System.String::op_Equality
  IL_01D5: brtrue.s IL_0217
  IL_01D7: br.s IL_021C
  IL_01D9: ldloc.s 11
  IL_01DB: ldstr 0x700024D8  // "liveReview"
  IL_01E0: call 0x0A000062  // System.String::op_Equality
  IL_01E5: brtrue.s IL_0217
  IL_01E7: br.s IL_021C
  IL_01E9: ldloc.s 11
  IL_01EB: ldstr 0x700024EE  // "completion"
  IL_01F0: call 0x0A000062  // System.String::op_Equality
  IL_01F5: brtrue.s IL_0217
  IL_01F7: br.s IL_021C
  IL_01F9: ldloc.s 11
  IL_01FB: ldstr 0x70002504  // "motionLoop"
  IL_0200: call 0x0A000062  // System.String::op_Equality
  IL_0205: brtrue.s IL_0217
  IL_0207: br.s IL_021C
  IL_0209: ldloc.s 11
  IL_020B: ldstr 0x7000251A  // "wavePlayback"
  IL_0210: call 0x0A000062  // System.String::op_Equality
  IL_0215: brfalse.s IL_021C
  IL_0217: ldc.i4.1
  IL_0218: stloc.s 12
  IL_021A: br.s IL_021F
  IL_021C: ldc.i4.0
  IL_021D: stloc.s 12
  IL_021F: ldloc.s 10
  IL_0221: ldloc.s 12
  IL_0223: brtrue.s IL_0236
  IL_0225: ldloc.3
  IL_0226: callvirt 0x0A00015C  // Avalonia.Controls.Primitives.ToggleButton::get_IsChecked
  IL_022B: stloc.s 15
  IL_022D: ldloca.s 15
  IL_022F: call 0x0A00015D  // ::GetValueOrDefault
  IL_0234: br.s IL_0237
  IL_0236: ldc.i4.0
  IL_0237: callvirt 0x0A00010D  // Avalonia.Visual::set_IsVisible
  IL_023C: ldloc.s 7
  IL_023E: ldarg.0
  IL_023F: ldfld 0x0400009E  // RuinaModStudio.Views.FeatureWindow::Hidden
  IL_0244: ldloc.2
  IL_0245: callvirt 0x060012D9  // RuinaModStudio.Services.Feature::get_Id
  IL_024A: callvirt 0x0A00024C  // ::Contains
  IL_024F: brtrue.s IL_0258
  IL_0251: ldstr 0x70002534  // "仅隐藏"
  IL_0256: br.s IL_025D
  IL_0258: ldstr 0x7000253C  // "恢复显示"
  IL_025D: callvirt 0x0A000125  // Avalonia.Controls.ContentControl::set_Content
  IL_0262: ldarg.0
  IL_0263: ldfld 0x0400009D  // RuinaModStudio.Views.FeatureWindow::_dependencies
  IL_0268: ldloc.2
  IL_0269: ldloca.s 8
  IL_026B: callvirt 0x0A00026E  // ::TryGetValue
  IL_0270: brfalse.s IL_02C1
  IL_0272: ldloc.2
  IL_0273: callvirt 0x060012D9  // RuinaModStudio.Services.Feature::get_Id
  IL_0278: call 0x060012ED  // RuinaModStudio.Services.FeatureCatalog::Prerequisites
  IL_027D: ldarg.0
  IL_027E: ldftn 0x0600016B  // RuinaModStudio.Views.FeatureWindow::<Refresh>b__16_1
  IL_0284: newobj 0x0A0000B3  // ::.ctor
  IL_0289: call 0x2B000044  // System.Linq.Enumerable::All
  IL_028E: stloc.s 16
  IL_0290: ldloc.s 8
  IL_0292: ldloc.s 16
  IL_0294: brfalse.s IL_02B7
  IL_0296: ldarg.0
  IL_0297: ldfld 0x0400009F  // RuinaModStudio.Views.FeatureWindow::Temporary
  IL_029C: ldloc.2
  IL_029D: callvirt 0x060012D9  // RuinaModStudio.Services.Feature::get_Id
  IL_02A2: callvirt 0x0A00024C  // ::Contains
  IL_02A7: brtrue.s IL_02B0
  IL_02A9: ldstr 0x70002546  // "查看详情"
  IL_02AE: br.s IL_02BC
  IL_02B0: ldstr 0x70002550  // "本次启用"
  IL_02B5: br.s IL_02BC
  IL_02B7: ldstr 0x7000255A  // "上级已关"
  IL_02BC: callvirt 0x0A000125  // Avalonia.Controls.ContentControl::set_Content
  IL_02C1: ldloca.s 1
  IL_02C3: call 0x0A000267  // ::MoveNext
  IL_02C8: brtrue IL_0032
  IL_02CD: leave.s IL_02DD
  IL_02CF: ldloca.s 1
  IL_02D1: constrained. 0x1B00006D
  IL_02D7: callvirt 0x0A00005F  // System.IDisposable::Dispose
  IL_02DC: endfinally
  IL_02DD: ldarg.0
  IL_02DE: ldfld 0x0400009A  // RuinaModStudio.Views.FeatureWindow::_headers
  IL_02E3: callvirt 0x0A000270  // ::GetEnumerator
  IL_02E8: stloc.s 17
  IL_02EA: br.s IL_032F
  IL_02EC: newobj 0x0600019A  // <>c__DisplayClass16_1::.ctor
  IL_02F1: stloc.s 18
  IL_02F3: ldloca.s 17
  IL_02F5: call 0x0A000271  // ::get_Current
  IL_02FA: stloc.s 19
  IL_02FC: ldloca.s 19
  IL_02FE: ldloca.s 11
  IL_0300: ldloca.s 20
  IL_0302: call 0x0A000272  // ::Deconstruct
  IL_0307: ldloc.s 18
  IL_0309: ldloc.s 11
  IL_030B: stfld 0x040000C5  // <>c__DisplayClass16_1::name
  IL_0310: ldloc.s 20
  IL_0312: ldarg.0
  IL_0313: ldfld 0x04000099  // RuinaModStudio.Views.FeatureWindow::_checks
  IL_0318: ldloc.s 18
  IL_031A: ldftn 0x0600019B  // <>c__DisplayClass16_1::<Refresh>b__3
  IL_0320: newobj 0x0A00025E  // ::.ctor
  IL_0325: call 0x2B000045  // System.Linq.Enumerable::Any
  IL_032A: callvirt 0x0A00010D  // Avalonia.Visual::set_IsVisible
  IL_032F: ldloca.s 17
  IL_0331: call 0x0A000273  // ::MoveNext
  IL_0336: brtrue.s IL_02EC
  IL_0338: leave.s IL_0348
  IL_033A: ldloca.s 17
  IL_033C: constrained. 0x1B00006F
  IL_0342: callvirt 0x0A00005F  // System.IDisposable::Dispose
  IL_0347: endfinally
  IL_0348: ldarg.0
  IL_0349: ldfld 0x040000A2  // RuinaModStudio.Views.FeatureWindow::Counter
  IL_034E: ldloca.s 21
  IL_0350: ldc.i4.8
  IL_0351: ldc.i4.2
  IL_0352: call 0x0A0000C7  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::.ctor
  IL_0357: ldloca.s 21
  IL_0359: ldstr 0x70002564  // "已勾选  "
  IL_035E: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_0363: ldloca.s 21
  IL_0365: ldarg.0
  IL_0366: ldfld 0x04000099  // RuinaModStudio.Views.FeatureWindow::_checks
  IL_036B: callvirt 0x0A000274  // ::get_Count
  IL_0370: ldarg.0
  IL_0371: call 0x06000165  // RuinaModStudio.Views.FeatureWindow::Disabled
  IL_0376: callvirt 0x0A000244  // ::get_Count
  IL_037B: sub
  IL_037C: call 0x2B000006  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_0381: ldloca.s 21
  IL_0383: ldstr 0x70002570  // " / "
  IL_0388: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_038D: ldloca.s 21
  IL_038F: ldarg.0
  IL_0390: ldfld 0x04000099  // RuinaModStudio.Views.FeatureWindow::_checks
  IL_0395: callvirt 0x0A000274  // ::get_Count
  IL_039A: call 0x2B000006  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_039F: ldloca.s 21
  IL_03A1: call 0x0A0000CE  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::ToStringAndClear
  IL_03A6: callvirt 0x0A00010C  // Avalonia.Controls.TextBlock::set_Text
  IL_03AB: ldloc.0
  IL_03AC: ldstr 0x70002470  // "新增"
  IL_03B1: call 0x0A000062  // System.String::op_Equality
  IL_03B6: brfalse.s IL_03C9
  IL_03B8: ldarg.0
  IL_03B9: ldfld 0x040000A9  // RuinaModStudio.Views.FeatureWindow::Hint
  IL_03BE: ldstr 0x70002578  // "新增项默认停用，勾选后生效。选择方案将重新配置所有功能。"
  IL_03C3: callvirt 0x0A00010C  // Avalonia.Controls.TextBlock::set_Text
  IL_03C8: ret
  IL_03C9: ldarg.0
  IL_03CA: ldfld 0x040000A9  // RuinaModStudio.Views.FeatureWindow::Hint
  IL_03CF: ldarg.0
  IL_03D0: ldfld 0x04000099  // RuinaModStudio.Views.FeatureWindow::_checks
  IL_03D5: callvirt 0x0A000275  // ::get_Values
  IL_03DA: ldsfld 0x040000B5  // <>c::<>9__16_0
  IL_03DF: dup
  IL_03E0: brtrue.s IL_03F9
  IL_03E2: pop
  IL_03E3: ldsfld 0x040000AC  // <>c::<>9
  IL_03E8: ldftn 0x06000178  // <>c::<Refresh>b__16_0
  IL_03EE: newobj 0x0A000276  // ::.ctor
  IL_03F3: dup
  IL_03F4: stsfld 0x040000B5  // <>c::<>9__16_0
  IL_03F9: call 0x2B000046  // System.Linq.Enumerable::Any
  IL_03FE: brtrue.s IL_0407
  IL_0400: ldstr 0x700025B2  // "没有匹配项，请更换关键词。"
  IL_0405: br.s IL_040C
  IL_0407: ldstr 0x700025CE  // "总览、设置、工程操作和必要检查始终可用。"
  IL_040C: callvirt 0x0A00010C  // Avalonia.Controls.TextBlock::set_Text
  IL_0411: ret
.eh.fat 2 45 674 719 14 0
.eh.fat 2 746 80 826 14 0
.end

.method 0x0600016A RuinaModStudio.Views.FeatureWindow::InitializeComponent
.header 0x3013 3 0x11000018
  IL_0000: ldarg.1
  IL_0001: brfalse.s IL_0009
  IL_0003: ldarg.0
  IL_0004: call 0x0600016D  // RuinaModStudio.Views.FeatureWindow::!XamlIlPopulateTrampoline
  IL_0009: ldarg.0
  IL_000A: call 0x0A000112  // Avalonia.Controls.NameScopeExtensions::FindNameScope
  IL_000F: stloc.0
  IL_0010: ldarg.0
  IL_0011: ldloc.0
  IL_0012: brtrue.s IL_0017
  IL_0014: ldnull
  IL_0015: br.s IL_0022
  IL_0017: ldloc.0
  IL_0018: ldstr 0x700025F8  // "Counter"
  IL_001D: call 0x2B000015  // Avalonia.Controls.NameScopeExtensions::Find
  IL_0022: stfld 0x040000A2  // RuinaModStudio.Views.FeatureWindow::Counter
  IL_0027: ldarg.0
  IL_0028: ldloc.0
  IL_0029: brtrue.s IL_002E
  IL_002B: ldnull
  IL_002C: br.s IL_0039
  IL_002E: ldloc.0
  IL_002F: ldstr 0x70002608  // "Profiles"
  IL_0034: call 0x2B000021  // Avalonia.Controls.NameScopeExtensions::Find
  IL_0039: stfld 0x040000A3  // RuinaModStudio.Views.FeatureWindow::Profiles
  IL_003E: ldarg.0
  IL_003F: ldloc.0
  IL_0040: brtrue.s IL_0045
  IL_0042: ldnull
  IL_0043: br.s IL_0050
  IL_0045: ldloc.0
  IL_0046: ldstr 0x7000261A  // "Search"
  IL_004B: call 0x2B000012  // Avalonia.Controls.NameScopeExtensions::Find
  IL_0050: stfld 0x040000A4  // RuinaModStudio.Views.FeatureWindow::Search
  IL_0055: ldarg.0
  IL_0056: ldloc.0
  IL_0057: brtrue.s IL_005C
  IL_0059: ldnull
  IL_005A: br.s IL_0067
  IL_005C: ldloc.0
  IL_005D: ldstr 0x70002628  // "Suggestions"
  IL_0062: call 0x2B000016  // Avalonia.Controls.NameScopeExtensions::Find
  IL_0067: stfld 0x040000A5  // RuinaModStudio.Views.FeatureWindow::Suggestions
  IL_006C: ldarg.0
  IL_006D: ldloc.0
  IL_006E: brtrue.s IL_0073
  IL_0070: ldnull
  IL_0071: br.s IL_007E
  IL_0073: ldloc.0
  IL_0074: ldstr 0x70002640  // "RestoreDefault"
  IL_0079: call 0x2B000016  // Avalonia.Controls.NameScopeExtensions::Find
  IL_007E: stfld 0x040000A6  // RuinaModStudio.Views.FeatureWindow::RestoreDefault
  IL_0083: ldarg.0
  IL_0084: ldloc.0
  IL_0085: brtrue.s IL_008A
  IL_0087: ldnull
  IL_0088: br.s IL_0095
  IL_008A: ldloc.0
  IL_008B: ldstr 0x7000265E  // "HideOptional"
  IL_0090: call 0x2B000016  // Avalonia.Controls.NameScopeExtensions::Find
  IL_0095: stfld 0x040000A7  // RuinaModStudio.Views.FeatureWindow::HideOptional
  IL_009A: ldarg.0
  IL_009B: ldloc.0
  IL_009C: brtrue.s IL_00A1
  IL_009E: ldnull
  IL_009F: br.s IL_00AC
  IL_00A1: ldloc.0
  IL_00A2: ldstr 0x70002678  // "Rows"
  IL_00A7: call 0x2B000023  // Avalonia.Controls.NameScopeExtensions::Find
  IL_00AC: stfld 0x040000A8  // RuinaModStudio.Views.FeatureWindow::Rows
  IL_00B1: ldarg.0
  IL_00B2: ldloc.0
  IL_00B3: brtrue.s IL_00B8
  IL_00B5: ldnull
  IL_00B6: br.s IL_00C3
  IL_00B8: ldloc.0
  IL_00B9: ldstr 0x70002682  // "Hint"
  IL_00BE: call 0x2B000015  // Avalonia.Controls.NameScopeExtensions::Find
  IL_00C3: stfld 0x040000A9  // RuinaModStudio.Views.FeatureWindow::Hint
  IL_00C8: ldarg.0
  IL_00C9: ldloc.0
  IL_00CA: brtrue.s IL_00CF
  IL_00CC: ldnull
  IL_00CD: br.s IL_00DA
  IL_00CF: ldloc.0
  IL_00D0: ldstr 0x7000268C  // "Apply"
  IL_00D5: call 0x2B000016  // Avalonia.Controls.NameScopeExtensions::Find
  IL_00DA: stfld 0x040000AA  // RuinaModStudio.Views.FeatureWindow::Apply
  IL_00DF: ret
.end

.method 0x0600016B RuinaModStudio.Views.FeatureWindow::<Refresh>b__16_1
.header 0x3013 3 0x11000043
  IL_0000: newobj 0x06000198  // <>c__DisplayClass16_0::.ctor
  IL_0005: stloc.0
  IL_0006: ldloc.0
  IL_0007: ldarg.1
  IL_0008: stfld 0x040000C4  // <>c__DisplayClass16_0::id
  IL_000D: ldarg.0
  IL_000E: ldfld 0x0400009F  // RuinaModStudio.Views.FeatureWindow::Temporary
  IL_0013: ldloc.0
  IL_0014: ldfld 0x040000C4  // <>c__DisplayClass16_0::id
  IL_0019: callvirt 0x0A00024C  // ::Contains
  IL_001E: brtrue.s IL_0065
  IL_0020: ldarg.0
  IL_0021: ldfld 0x04000099  // RuinaModStudio.Views.FeatureWindow::_checks
  IL_0026: ldloc.0
  IL_0027: ldftn 0x06000199  // <>c__DisplayClass16_0::<Refresh>b__2
  IL_002D: newobj 0x0A00025E  // ::.ctor
  IL_0032: call 0x2B000047  // System.Linq.Enumerable::First
  IL_0037: stloc.1
  IL_0038: ldloca.s 1
  IL_003A: call 0x0A000278  // ::get_Value
  IL_003F: callvirt 0x0A00015C  // Avalonia.Controls.Primitives.ToggleButton::get_IsChecked
  IL_0044: stloc.2
  IL_0045: ldloca.s 2
  IL_0047: call 0x0A00015D  // ::GetValueOrDefault
  IL_004C: brfalse.s IL_0063
  IL_004E: ldarg.0
  IL_004F: ldfld 0x0400009E  // RuinaModStudio.Views.FeatureWindow::Hidden
  IL_0054: ldloc.0
  IL_0055: ldfld 0x040000C4  // <>c__DisplayClass16_0::id
  IL_005A: callvirt 0x0A00024C  // ::Contains
  IL_005F: ldc.i4.0
  IL_0060: ceq
  IL_0062: ret
  IL_0063: ldc.i4.0
  IL_0064: ret
  IL_0065: ldc.i4.1
  IL_0066: ret
.end

.method 0x0600016C RuinaModStudio.Views.FeatureWindow::!XamlIlPopulate
.header 0x3013 13 0x11000044
  IL_0000: ldarg.0
  IL_0001: ldc.i4.1
  IL_0002: newarr 0x01000001  // System.Object
  IL_0007: dup
  IL_0008: ldc.i4.0
  IL_0009: ldsfld 0x04001799  // NamespaceInfo:/Views/FeatureWindow.axaml::Singleton
  IL_000E: castclass 0x01000001  // System.Object
  IL_0013: stelem.ref
  IL_0014: ldstr 0x70002698  // "avares://RuinaModStudio/Views/FeatureWindow.axaml"
  IL_0019: newobj 0x0A000279  // ::.ctor
  IL_001E: stloc.0
  IL_001F: ldloc.0
  IL_0020: ldarg.1
  IL_0021: stfld 0x0A00027A  // ::RootObject
  IL_0026: ldloc.0
  IL_0027: ldarg.1
  IL_0028: stfld 0x0A00027B  // ::IntermediateRoot
  IL_002D: ldarg.1
  IL_002E: dup
  IL_002F: dup
  IL_0030: dup
  IL_0031: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_0036: stloc.1
  IL_0037: ldloc.0
  IL_0038: ldloc.1
  IL_0039: callvirt 0x0A00027C  // ::PushParent
  IL_003E: ldloc.1
  IL_003F: dup
  IL_0040: ldstr 0x700026FC  // "功能管理中心"
  IL_0045: callvirt 0x0A00011C  // Avalonia.Controls.Window::set_Title
  IL_004A: dup
  IL_004B: ldc.r8 0x1.9f00000000000p+9
  IL_0054: callvirt 0x0A00011D  // Avalonia.Layout.Layoutable::set_Width
  IL_0059: dup
  IL_005A: ldc.r8 0x1.6300000000000p+9
  IL_0063: callvirt 0x0A00011E  // Avalonia.Layout.Layoutable::set_Height
  IL_0068: dup
  IL_0069: ldc.r8 0x1.7980000000000p+9
  IL_0072: callvirt 0x0A00011F  // Avalonia.Layout.Layoutable::set_MinWidth
  IL_0077: dup
  IL_0078: ldc.r8 0x1.e000000000000p+8
  IL_0081: callvirt 0x0A000120  // Avalonia.Layout.Layoutable::set_MinHeight
  IL_0086: dup
  IL_0087: ldc.i4.2
  IL_0088: callvirt 0x0A000123  // Avalonia.Controls.Window::set_WindowStartupLocation
  IL_008D: dup
  IL_008E: ldsfld 0x0A000091  // Avalonia.Controls.Primitives.TemplatedControl::BackgroundProperty
  IL_0093: ldstr 0x70000420  // "AppBackgroundBrush"
  IL_0098: newobj 0x0A000089  // Avalonia.Markup.Xaml.MarkupExtensions.DynamicResourceExtension::.ctor
  IL_009D: dup
  IL_009E: pop
  IL_009F: ldloc.0
  IL_00A0: ldloc.0
  IL_00A1: ldsfld 0x0A000091  // Avalonia.Controls.Primitives.TemplatedControl::BackgroundProperty
  IL_00A6: stfld 0x0A00027D  // ::ProvideTargetProperty
  IL_00AB: callvirt 0x0A00008B  // Avalonia.Markup.Xaml.MarkupExtensions.DynamicResourceExtension::ProvideValue
  IL_00B0: ldloc.0
  IL_00B1: ldnull
  IL_00B2: stfld 0x0A00027D  // ::ProvideTargetProperty
  IL_00B7: callvirt 0x0A000122  // Avalonia.AvaloniaObject::Bind
  IL_00BC: pop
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
  IL_00D6: callvirt 0x0A00027C  // ::PushParent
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
  IL_0157: ldc.r8 0x1.8000000000000p+4
  IL_0160: ldc.r8 0x1.4000000000000p+4
  IL_0169: ldc.r8 0x1.8000000000000p+4
  IL_0172: ldc.r8 0x1.4000000000000p+4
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
  IL_01B2: stloc.3
  IL_01B3: ldloc.0
  IL_01B4: ldloc.3
  IL_01B5: callvirt 0x0A00027C  // ::PushParent
  IL_01BA: ldloc.3
  IL_01BB: dup
  IL_01BC: newobj 0x0A000140  // Avalonia.Controls.ColumnDefinitions::.ctor
  IL_01C1: dup
  IL_01C2: ldc.i4.2
  IL_01C3: callvirt 0x0A000141  // ::set_Capacity
  IL_01C8: dup
  IL_01C9: ldc.r8 0x1.0000000000000p+0
  IL_01D2: ldc.i4.2
  IL_01D3: newobj 0x0A000129  // Avalonia.Controls.GridLength::.ctor
  IL_01D8: newobj 0x0A000142  // Avalonia.Controls.ColumnDefinition::.ctor
  IL_01DD: callvirt 0x0A000143  // ::Add
  IL_01E2: dup
  IL_01E3: ldc.r8 0x0.0p+0
  IL_01EC: ldc.i4.0
  IL_01ED: newobj 0x0A000129  // Avalonia.Controls.GridLength::.ctor
  IL_01F2: newobj 0x0A000142  // Avalonia.Controls.ColumnDefinition::.ctor
  IL_01F7: callvirt 0x0A000143  // ::Add
  IL_01FC: callvirt 0x0A000144  // Avalonia.Controls.Grid::set_ColumnDefinitions
  IL_0201: dup
  IL_0202: dup
  IL_0203: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_0208: newobj 0x0A00012F  // Avalonia.Controls.StackPanel::.ctor
  IL_020D: dup
  IL_020E: stloc.s 5
  IL_0210: dup
  IL_0211: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_0216: callvirt 0x0A000130  // ::Add
  IL_021B: pop
  IL_021C: ldloc.s 5
  IL_021E: dup
  IL_021F: dup
  IL_0220: ldc.r8 0x1.8000000000000p+1
  IL_0229: callvirt 0x0A000131  // Avalonia.Controls.StackPanel::set_Spacing
  IL_022E: dup
  IL_022F: dup
  IL_0230: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_0235: newobj 0x0A000132  // Avalonia.Controls.TextBlock::.ctor
  IL_023A: dup
  IL_023B: stloc.s 6
  IL_023D: dup
  IL_023E: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_0243: callvirt 0x0A000130  // ::Add
  IL_0248: pop
  IL_0249: ldloc.s 6
  IL_024B: dup
  IL_024C: dup
  IL_024D: ldstr 0x700026FC  // "功能管理中心"
  IL_0252: callvirt 0x0A00010C  // Avalonia.Controls.TextBlock::set_Text
  IL_0257: dup
  IL_0258: ldc.i4 700
  IL_025D: callvirt 0x0A000134  // Avalonia.Controls.TextBlock::set_FontWeight
  IL_0262: ldc.r8 0x1.7000000000000p+4
  IL_026B: callvirt 0x0A000133  // Avalonia.Controls.TextBlock::set_FontSize
  IL_0270: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_0275: dup
  IL_0276: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_027B: newobj 0x0A000132  // Avalonia.Controls.TextBlock::.ctor
  IL_0280: dup
  IL_0281: stloc.s 7
  IL_0283: dup
  IL_0284: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_0289: callvirt 0x0A000130  // ::Add
  IL_028E: pop
  IL_028F: ldloc.s 7
  IL_0291: dup
  IL_0292: dup
  IL_0293: ldstr 0x7000270A  // "取消勾选会停用。仅隐藏会收起入口，保留能力和数据。"
  IL_0298: callvirt 0x0A00010C  // Avalonia.Controls.TextBlock::set_Text
  IL_029D: dup
  IL_029E: callvirt 0x0A000137  // Avalonia.StyledElement::get_Classes
  IL_02A3: ldstr 0x700006A6  // "muted"
  IL_02A8: callvirt 0x0A000138  // Avalonia.Controls.Classes::Add
  IL_02AD: ldc.i4.1
  IL_02AE: callvirt 0x0A000136  // Avalonia.Controls.TextBlock::set_TextWrapping
  IL_02B3: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_02B8: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_02BD: dup
  IL_02BE: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_02C3: newobj 0x0A000132  // Avalonia.Controls.TextBlock::.ctor
  IL_02C8: dup
  IL_02C9: stloc.s 8
  IL_02CB: dup
  IL_02CC: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_02D1: callvirt 0x0A000130  // ::Add
  IL_02D6: pop
  IL_02D7: ldloc.s 8
  IL_02D9: dup
  IL_02DA: stloc.s 9
  IL_02DC: ldloc.0
  IL_02DD: ldloc.s 9
  IL_02DF: callvirt 0x0A00027C  // ::PushParent
  IL_02E4: ldloc.s 9
  IL_02E6: dup
  IL_02E7: ldc.i4.1
  IL_02E8: call 0x0A000146  // Avalonia.Controls.Grid::SetColumn
  IL_02ED: dup
  IL_02EE: dup
  IL_02EF: ldstr 0x700025F8  // "Counter"
  IL_02F4: callvirt 0x0A00013C  // Avalonia.StyledElement::set_Name
  IL_02F9: stloc.s 10
  IL_02FB: ldloc.0
  IL_02FC: ldfld 0x0A00027E  // ::AvaloniaNameScope
  IL_0301: ldstr 0x700025F8  // "Counter"
  IL_0306: ldloc.s 10
  IL_0308: callvirt 0x0A00013E  // Avalonia.Controls.INameScope::Register
  IL_030D: dup
  IL_030E: ldc.i4.2
  IL_030F: callvirt 0x0A0001C0  // Avalonia.Layout.Layoutable::set_VerticalAlignment
  IL_0314: dup
  IL_0315: ldsfld 0x0A0000A1  // Avalonia.Controls.TextBlock::ForegroundProperty
  IL_031A: ldstr 0x700002DA  // "AccentBrush"
  IL_031F: newobj 0x0A000089  // Avalonia.Markup.Xaml.MarkupExtensions.DynamicResourceExtension::.ctor
  IL_0324: dup
  IL_0325: pop
  IL_0326: ldloc.0
  IL_0327: ldloc.0
  IL_0328: ldsfld 0x0A0000A1  // Avalonia.Controls.TextBlock::ForegroundProperty
  IL_032D: stfld 0x0A00027D  // ::ProvideTargetProperty
  IL_0332: callvirt 0x0A00008B  // Avalonia.Markup.Xaml.MarkupExtensions.DynamicResourceExtension::ProvideValue
  IL_0337: ldloc.0
  IL_0338: ldnull
  IL_0339: stfld 0x0A00027D  // ::ProvideTargetProperty
  IL_033E: callvirt 0x0A000122  // Avalonia.AvaloniaObject::Bind
  IL_0343: pop
  IL_0344: dup
  IL_0345: ldc.r8 0x1.0000000000000p+4
  IL_034E: callvirt 0x0A000133  // Avalonia.Controls.TextBlock::set_FontSize
  IL_0353: ldc.i4 600
  IL_0358: callvirt 0x0A000134  // Avalonia.Controls.TextBlock::set_FontWeight
  IL_035D: ldloc.0
  IL_035E: callvirt 0x0A00027F  // ::PopParent
  IL_0363: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_0368: ldloc.0
  IL_0369: callvirt 0x0A00027F  // ::PopParent
  IL_036E: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_0373: dup
  IL_0374: dup
  IL_0375: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_037A: newobj 0x0A000124  // Avalonia.Controls.Grid::.ctor
  IL_037F: dup
  IL_0380: stloc.s 11
  IL_0382: dup
  IL_0383: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_0388: callvirt 0x0A000130  // ::Add
  IL_038D: pop
  IL_038E: ldloc.s 11
  IL_0390: dup
  IL_0391: dup
  IL_0392: ldc.i4.1
  IL_0393: call 0x0A00013A  // Avalonia.Controls.Grid::SetRow
  IL_0398: dup
  IL_0399: newobj 0x0A000140  // Avalonia.Controls.ColumnDefinitions::.ctor
  IL_039E: dup
  IL_039F: ldc.i4.5
  IL_03A0: callvirt 0x0A000141  // ::set_Capacity
  IL_03A5: dup
  IL_03A6: ldc.r8 0x0.0p+0
  IL_03AF: ldc.i4.0
  IL_03B0: newobj 0x0A000129  // Avalonia.Controls.GridLength::.ctor
  IL_03B5: newobj 0x0A000142  // Avalonia.Controls.ColumnDefinition::.ctor
  IL_03BA: callvirt 0x0A000143  // ::Add
  IL_03BF: dup
  IL_03C0: ldc.r8 0x1.0000000000000p+0
  IL_03C9: ldc.i4.2
  IL_03CA: newobj 0x0A000129  // Avalonia.Controls.GridLength::.ctor
  IL_03CF: newobj 0x0A000142  // Avalonia.Controls.ColumnDefinition::.ctor
  IL_03D4: callvirt 0x0A000143  // ::Add
  IL_03D9: dup
  IL_03DA: ldc.r8 0x0.0p+0
  IL_03E3: ldc.i4.0
  IL_03E4: newobj 0x0A000129  // Avalonia.Controls.GridLength::.ctor
  IL_03E9: newobj 0x0A000142  // Avalonia.Controls.ColumnDefinition::.ctor
  IL_03EE: callvirt 0x0A000143  // ::Add
  IL_03F3: dup
  IL_03F4: ldc.r8 0x0.0p+0
  IL_03FD: ldc.i4.0
  IL_03FE: newobj 0x0A000129  // Avalonia.Controls.GridLength::.ctor
  IL_0403: newobj 0x0A000142  // Avalonia.Controls.ColumnDefinition::.ctor
  IL_0408: callvirt 0x0A000143  // ::Add
  IL_040D: dup
  IL_040E: ldc.r8 0x0.0p+0
  IL_0417: ldc.i4.0
  IL_0418: newobj 0x0A000129  // Avalonia.Controls.GridLength::.ctor
  IL_041D: newobj 0x0A000142  // Avalonia.Controls.ColumnDefinition::.ctor
  IL_0422: callvirt 0x0A000143  // ::Add
  IL_0427: callvirt 0x0A000144  // Avalonia.Controls.Grid::set_ColumnDefinitions
  IL_042C: dup
  IL_042D: ldc.r8 0x1.4000000000000p+3
  IL_0436: callvirt 0x0A000145  // Avalonia.Controls.Grid::set_ColumnSpacing
  IL_043B: dup
  IL_043C: dup
  IL_043D: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_0442: newobj 0x0A0001C1  // Avalonia.Controls.ComboBox::.ctor
  IL_0447: dup
  IL_0448: stloc.s 12
  IL_044A: dup
  IL_044B: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_0450: callvirt 0x0A000130  // ::Add
  IL_0455: pop
  IL_0456: ldloc.s 12
  IL_0458: dup
  IL_0459: dup
  IL_045A: dup
  IL_045B: ldstr 0x70002608  // "Profiles"
  IL_0460: callvirt 0x0A00013C  // Avalonia.StyledElement::set_Name
  IL_0465: stloc.s 10
  IL_0467: ldloc.0
  IL_0468: ldfld 0x0A00027E  // ::AvaloniaNameScope
  IL_046D: ldstr 0x70002608  // "Profiles"
  IL_0472: ldloc.s 10
  IL_0474: callvirt 0x0A00013E  // Avalonia.Controls.INameScope::Register
  IL_0479: dup
  IL_047A: ldc.r8 0x1.2800000000000p+7
  IL_0483: callvirt 0x0A00011F  // Avalonia.Layout.Layoutable::set_MinWidth
  IL_0488: ldstr 0x7000273E  // "选择方案"
  IL_048D: callvirt 0x0A000280  // Avalonia.Controls.ComboBox::set_PlaceholderText
  IL_0492: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_0497: dup
  IL_0498: dup
  IL_0499: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_049E: newobj 0x0A00013B  // Avalonia.Controls.TextBox::.ctor
  IL_04A3: dup
  IL_04A4: stloc.s 13
  IL_04A6: dup
  IL_04A7: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_04AC: callvirt 0x0A000130  // ::Add
  IL_04B1: pop
  IL_04B2: ldloc.s 13
  IL_04B4: dup
  IL_04B5: dup
  IL_04B6: ldc.i4.1
  IL_04B7: call 0x0A000146  // Avalonia.Controls.Grid::SetColumn
  IL_04BC: dup
  IL_04BD: dup
  IL_04BE: ldstr 0x7000261A  // "Search"
  IL_04C3: callvirt 0x0A00013C  // Avalonia.StyledElement::set_Name
  IL_04C8: stloc.s 10
  IL_04CA: ldloc.0
  IL_04CB: ldfld 0x0A00027E  // ::AvaloniaNameScope
  IL_04D0: ldstr 0x7000261A  // "Search"
  IL_04D5: ldloc.s 10
  IL_04D7: callvirt 0x0A00013E  // Avalonia.Controls.INameScope::Register
  IL_04DC: ldstr 0x70002748  // "搜索功能或用途"
  IL_04E1: callvirt 0x0A00013F  // Avalonia.Controls.TextBox::set_PlaceholderText
  IL_04E6: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_04EB: dup
  IL_04EC: dup
  IL_04ED: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_04F2: newobj 0x0A000154  // Avalonia.Controls.Button::.ctor
  IL_04F7: dup
  IL_04F8: stloc.s 14
  IL_04FA: dup
  IL_04FB: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_0500: callvirt 0x0A000130  // ::Add
  IL_0505: pop
  IL_0506: ldloc.s 14
  IL_0508: dup
  IL_0509: dup
  IL_050A: ldc.i4.2
  IL_050B: call 0x0A000146  // Avalonia.Controls.Grid::SetColumn
  IL_0510: dup
  IL_0511: ldstr 0x70002628  // "Suggestions"
  IL_0516: callvirt 0x0A00013C  // Avalonia.StyledElement::set_Name
  IL_051B: stloc.s 10
  IL_051D: ldloc.0
  IL_051E: ldfld 0x0A00027E  // ::AvaloniaNameScope
  IL_0523: ldstr 0x70002628  // "Suggestions"
  IL_0528: ldloc.s 10
  IL_052A: callvirt 0x0A00013E  // Avalonia.Controls.INameScope::Register
  IL_052F: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_0534: dup
  IL_0535: dup
  IL_0536: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_053B: newobj 0x0A000154  // Avalonia.Controls.Button::.ctor
  IL_0540: dup
  IL_0541: stloc.s 15
  IL_0543: dup
  IL_0544: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_0549: callvirt 0x0A000130  // ::Add
  IL_054E: pop
  IL_054F: ldloc.s 15
  IL_0551: dup
  IL_0552: dup
  IL_0553: ldc.i4.4
  IL_0554: call 0x0A000146  // Avalonia.Controls.Grid::SetColumn
  IL_0559: dup
  IL_055A: dup
  IL_055B: ldstr 0x70002640  // "RestoreDefault"
  IL_0560: callvirt 0x0A00013C  // Avalonia.StyledElement::set_Name
  IL_0565: stloc.s 10
  IL_0567: ldloc.0
  IL_0568: ldfld 0x0A00027E  // ::AvaloniaNameScope
  IL_056D: ldstr 0x70002640  // "RestoreDefault"
  IL_0572: ldloc.s 10
  IL_0574: callvirt 0x0A00013E  // Avalonia.Controls.INameScope::Register
  IL_0579: ldstr 0x70002758  // "恢复新手"
  IL_057E: callvirt 0x0A000125  // Avalonia.Controls.ContentControl::set_Content
  IL_0583: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_0588: dup
  IL_0589: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_058E: newobj 0x0A000154  // Avalonia.Controls.Button::.ctor
  IL_0593: dup
  IL_0594: stloc.s 16
  IL_0596: dup
  IL_0597: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_059C: callvirt 0x0A000130  // ::Add
  IL_05A1: pop
  IL_05A2: ldloc.s 16
  IL_05A4: dup
  IL_05A5: dup
  IL_05A6: ldc.i4.3
  IL_05A7: call 0x0A000146  // Avalonia.Controls.Grid::SetColumn
  IL_05AC: dup
  IL_05AD: dup
  IL_05AE: ldstr 0x7000265E  // "HideOptional"
  IL_05B3: callvirt 0x0A00013C  // Avalonia.StyledElement::set_Name
  IL_05B8: stloc.s 10
  IL_05BA: ldloc.0
  IL_05BB: ldfld 0x0A00027E  // ::AvaloniaNameScope
  IL_05C0: ldstr 0x7000265E  // "HideOptional"
  IL_05C5: ldloc.s 10
  IL_05C7: callvirt 0x0A00013E  // Avalonia.Controls.INameScope::Register
  IL_05CC: ldstr 0x70002762  // "关闭可选功能"
  IL_05D1: callvirt 0x0A000125  // Avalonia.Controls.ContentControl::set_Content
  IL_05D6: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_05DB: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_05E0: dup
  IL_05E1: dup
  IL_05E2: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_05E7: newobj 0x0A000139  // Avalonia.Controls.ScrollViewer::.ctor
  IL_05EC: dup
  IL_05ED: stloc.s 17
  IL_05EF: dup
  IL_05F0: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_05F5: callvirt 0x0A000130  // ::Add
  IL_05FA: pop
  IL_05FB: ldloc.s 17
  IL_05FD: dup
  IL_05FE: dup
  IL_05FF: ldc.i4.2
  IL_0600: call 0x0A00013A  // Avalonia.Controls.Grid::SetRow
  IL_0605: dup
  IL_0606: ldc.i4.0
  IL_0607: callvirt 0x0A000281  // Avalonia.Controls.ScrollViewer::set_HorizontalScrollBarVisibility
  IL_060C: dup
  IL_060D: newobj 0x0A00012F  // Avalonia.Controls.StackPanel::.ctor
  IL_0612: dup
  IL_0613: stloc.s 18
  IL_0615: dup
  IL_0616: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_061B: callvirt 0x0A000125  // Avalonia.Controls.ContentControl::set_Content
  IL_0620: pop
  IL_0621: ldloc.s 18
  IL_0623: dup
  IL_0624: dup
  IL_0625: dup
  IL_0626: ldstr 0x70002678  // "Rows"
  IL_062B: callvirt 0x0A00013C  // Avalonia.StyledElement::set_Name
  IL_0630: stloc.s 10
  IL_0632: ldloc.0
  IL_0633: ldfld 0x0A00027E  // ::AvaloniaNameScope
  IL_0638: ldstr 0x70002678  // "Rows"
  IL_063D: ldloc.s 10
  IL_063F: callvirt 0x0A00013E  // Avalonia.Controls.INameScope::Register
  IL_0644: dup
  IL_0645: ldc.r8 0x1.8000000000000p+2
  IL_064E: callvirt 0x0A000131  // Avalonia.Controls.StackPanel::set_Spacing
  IL_0653: ldc.r8 0x0.0p+0
  IL_065C: ldc.r8 0x0.0p+0
  IL_0665: ldc.r8 0x1.c000000000000p+3
  IL_066E: ldc.r8 0x0.0p+0
  IL_0677: newobj 0x0A000090  // Avalonia.Thickness::.ctor
  IL_067C: callvirt 0x0A000126  // Avalonia.Layout.Layoutable::set_Margin
  IL_0681: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_0686: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_068B: dup
  IL_068C: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_0691: newobj 0x0A000124  // Avalonia.Controls.Grid::.ctor
  IL_0696: dup
  IL_0697: stloc.s 19
  IL_0699: dup
  IL_069A: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_069F: callvirt 0x0A000130  // ::Add
  IL_06A4: pop
  IL_06A5: ldloc.s 19
  IL_06A7: dup
  IL_06A8: dup
  IL_06A9: ldc.i4.3
  IL_06AA: call 0x0A00013A  // Avalonia.Controls.Grid::SetRow
  IL_06AF: dup
  IL_06B0: newobj 0x0A000140  // Avalonia.Controls.ColumnDefinitions::.ctor
  IL_06B5: dup
  IL_06B6: ldc.i4.3
  IL_06B7: callvirt 0x0A000141  // ::set_Capacity
  IL_06BC: dup
  IL_06BD: ldc.r8 0x1.0000000000000p+0
  IL_06C6: ldc.i4.2
  IL_06C7: newobj 0x0A000129  // Avalonia.Controls.GridLength::.ctor
  IL_06CC: newobj 0x0A000142  // Avalonia.Controls.ColumnDefinition::.ctor
  IL_06D1: callvirt 0x0A000143  // ::Add
  IL_06D6: dup
  IL_06D7: ldc.r8 0x0.0p+0
  IL_06E0: ldc.i4.0
  IL_06E1: newobj 0x0A000129  // Avalonia.Controls.GridLength::.ctor
  IL_06E6: newobj 0x0A000142  // Avalonia.Controls.ColumnDefinition::.ctor
  IL_06EB: callvirt 0x0A000143  // ::Add
  IL_06F0: dup
  IL_06F1: ldc.r8 0x0.0p+0
  IL_06FA: ldc.i4.0
  IL_06FB: newobj 0x0A000129  // Avalonia.Controls.GridLength::.ctor
  IL_0700: newobj 0x0A000142  // Avalonia.Controls.ColumnDefinition::.ctor
  IL_0705: callvirt 0x0A000143  // ::Add
  IL_070A: callvirt 0x0A000144  // Avalonia.Controls.Grid::set_ColumnDefinitions
  IL_070F: dup
  IL_0710: ldc.r8 0x1.4000000000000p+3
  IL_0719: callvirt 0x0A000145  // Avalonia.Controls.Grid::set_ColumnSpacing
  IL_071E: dup
  IL_071F: dup
  IL_0720: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_0725: newobj 0x0A000132  // Avalonia.Controls.TextBlock::.ctor
  IL_072A: dup
  IL_072B: stloc.s 20
  IL_072D: dup
  IL_072E: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_0733: callvirt 0x0A000130  // ::Add
  IL_0738: pop
  IL_0739: ldloc.s 20
  IL_073B: dup
  IL_073C: dup
  IL_073D: dup
  IL_073E: ldstr 0x70002682  // "Hint"
  IL_0743: callvirt 0x0A00013C  // Avalonia.StyledElement::set_Name
  IL_0748: stloc.s 10
  IL_074A: ldloc.0
  IL_074B: ldfld 0x0A00027E  // ::AvaloniaNameScope
  IL_0750: ldstr 0x70002682  // "Hint"
  IL_0755: ldloc.s 10
  IL_0757: callvirt 0x0A00013E  // Avalonia.Controls.INameScope::Register
  IL_075C: dup
  IL_075D: ldstr 0x700025CE  // "总览、设置、工程操作和必要检查始终可用。"
  IL_0762: callvirt 0x0A00010C  // Avalonia.Controls.TextBlock::set_Text
  IL_0767: dup
  IL_0768: callvirt 0x0A000137  // Avalonia.StyledElement::get_Classes
  IL_076D: ldstr 0x700006A6  // "muted"
  IL_0772: callvirt 0x0A000138  // Avalonia.Controls.Classes::Add
  IL_0777: dup
  IL_0778: ldc.i4.2
  IL_0779: callvirt 0x0A0001C0  // Avalonia.Layout.Layoutable::set_VerticalAlignment
  IL_077E: ldc.i4.1
  IL_077F: callvirt 0x0A000136  // Avalonia.Controls.TextBlock::set_TextWrapping
  IL_0784: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_0789: dup
  IL_078A: dup
  IL_078B: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_0790: newobj 0x0A000154  // Avalonia.Controls.Button::.ctor
  IL_0795: dup
  IL_0796: stloc.s 21
  IL_0798: dup
  IL_0799: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_079E: callvirt 0x0A000130  // ::Add
  IL_07A3: pop
  IL_07A4: ldloc.s 21
  IL_07A6: dup
  IL_07A7: dup
  IL_07A8: ldc.i4.1
  IL_07A9: call 0x0A000146  // Avalonia.Controls.Grid::SetColumn
  IL_07AE: dup
  IL_07AF: ldc.i4.1
  IL_07B0: callvirt 0x0A000155  // Avalonia.Controls.Button::set_IsCancel
  IL_07B5: dup
  IL_07B6: ldstr 0x700017F3  // "取消"
  IL_07BB: callvirt 0x0A000125  // Avalonia.Controls.ContentControl::set_Content
  IL_07C0: ldloc.s 22
  IL_07C2: ldfld 0x0A000156  // Avalonia.Controls.Button::ClickEvent
  IL_07C7: ldloc.0
  IL_07C8: ldfld 0x0A00027A  // ::RootObject
  IL_07CD: ldftn 0x06000169  // RuinaModStudio.Views.FeatureWindow::Cancel_Click
  IL_07D3: newobj 0x0A000157  // ::.ctor
  IL_07D8: ldc.i4.5
  IL_07D9: ldc.i4.0
  IL_07DA: callvirt 0x0A000158  // Avalonia.Interactivity.Interactive::AddHandler
  IL_07DF: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_07E4: dup
  IL_07E5: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_07EA: newobj 0x0A000154  // Avalonia.Controls.Button::.ctor
  IL_07EF: dup
  IL_07F0: stloc.s 23
  IL_07F2: dup
  IL_07F3: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_07F8: callvirt 0x0A000130  // ::Add
  IL_07FD: pop
  IL_07FE: ldloc.s 23
  IL_0800: dup
  IL_0801: dup
  IL_0802: ldc.i4.2
  IL_0803: call 0x0A000146  // Avalonia.Controls.Grid::SetColumn
  IL_0808: dup
  IL_0809: dup
  IL_080A: ldstr 0x7000268C  // "Apply"
  IL_080F: callvirt 0x0A00013C  // Avalonia.StyledElement::set_Name
  IL_0814: stloc.s 10
  IL_0816: ldloc.0
  IL_0817: ldfld 0x0A00027E  // ::AvaloniaNameScope
  IL_081C: ldstr 0x7000268C  // "Apply"
  IL_0821: ldloc.s 10
  IL_0823: callvirt 0x0A00013E  // Avalonia.Controls.INameScope::Register
  IL_0828: dup
  IL_0829: callvirt 0x0A000137  // Avalonia.StyledElement::get_Classes
  IL_082E: ldstr 0x7000068A  // "primary"
  IL_0833: callvirt 0x0A000138  // Avalonia.Controls.Classes::Add
  IL_0838: ldstr 0x70002770  // "应用并保存"
  IL_083D: callvirt 0x0A000125  // Avalonia.Controls.ContentControl::set_Content
  IL_0842: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_0847: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_084C: ldloc.0
  IL_084D: callvirt 0x0A00027F  // ::PopParent
  IL_0852: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_0857: ldloc.0
  IL_0858: callvirt 0x0A00027F  // ::PopParent
  IL_085D: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_0862: isinst 0x0100002C  // Avalonia.StyledElement
  IL_0867: dup
  IL_0868: stloc.s 24
  IL_086A: brfalse IL_087C
  IL_086F: ldloc.s 24
  IL_0871: ldloc.0
  IL_0872: ldfld 0x0A00027E  // ::AvaloniaNameScope
  IL_0877: call 0x0A0000AA  // Avalonia.Controls.NameScope::SetNameScope
  IL_087C: ldloc.0
  IL_087D: ldfld 0x0A00027E  // ::AvaloniaNameScope
  IL_0882: callvirt 0x0A0000AB  // Avalonia.Controls.INameScope::Complete
  IL_0887: ret
.end

.method 0x0600016D RuinaModStudio.Views.FeatureWindow::!XamlIlPopulateTrampoline
.header 0x2 8 0x0
  IL_0000: ldsfld 0x040000AB  // RuinaModStudio.Views.FeatureWindow::!XamlIlPopulateOverride
  IL_0005: brfalse IL_0016
  IL_000A: ldsfld 0x040000AB  // RuinaModStudio.Views.FeatureWindow::!XamlIlPopulateOverride
  IL_000F: ldarg.0
  IL_0010: call 0x0A0000AC  // ::Invoke
  IL_0015: ret
  IL_0016: nop
  IL_0017: ldnull
  IL_0018: call 0x0A000080  // Avalonia.Markup.Xaml.XamlIl.Runtime.XamlIlRuntimeHelpers::CreateRootServiceProviderV3
  IL_001D: ldarg.0
  IL_001E: call 0x0600016C  // RuinaModStudio.Views.FeatureWindow::!XamlIlPopulate
  IL_0023: ret
.end

.method 0x0600016E <>c::.cctor
.header 0x2 8 0x0
  IL_0000: newobj 0x0600016F  // <>c::.ctor
  IL_0005: stsfld 0x040000AC  // <>c::<>9
  IL_000A: ret
.end

.method 0x06000170 <>c::<.ctor>b__12_7
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: callvirt 0x060012DB  // RuinaModStudio.Services.Feature::get_Group
  IL_0006: ret
.end

.method 0x06000171 <>c::<.ctor>b__12_15
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: callvirt 0x060012D9  // RuinaModStudio.Services.Feature::get_Id
  IL_0006: ret
.end

.method 0x06000172 <>c::<Disabled>b__13_0
.header 0x3013 2 0x11000045
  IL_0000: ldarga.s 1
  IL_0002: call 0x0A000278  // ::get_Value
  IL_0007: callvirt 0x0A00015C  // Avalonia.Controls.Primitives.ToggleButton::get_IsChecked
  IL_000C: stloc.0
  IL_000D: ldloca.s 0
  IL_000F: call 0x0A00015D  // ::GetValueOrDefault
  IL_0014: ldc.i4.0
  IL_0015: ceq
  IL_0017: ret
.end

.method 0x06000173 <>c::<Disabled>b__13_1
.header 0x2 8 0x0
  IL_0000: ldarga.s 1
  IL_0002: call 0x0A000282  // ::get_Key
  IL_0007: callvirt 0x060012D9  // RuinaModStudio.Services.Feature::get_Id
  IL_000C: ret
.end

.method 0x06000174 <>c::<SetDisabled>b__14_0
.header 0x3013 3 0x11000046
  IL_0000: newobj 0x0600018F  // <>c__DisplayClass14_0::.ctor
  IL_0005: stloc.0
  IL_0006: ldloc.0
  IL_0007: ldarg.1
  IL_0008: stfld 0x040000C0  // <>c__DisplayClass14_0::id
  IL_000D: ldsfld 0x040013A2  // RuinaModStudio.Services.FeatureCatalog::Items
  IL_0012: ldloc.0
  IL_0013: ldftn 0x06000190  // <>c__DisplayClass14_0::<SetDisabled>b__1
  IL_0019: newobj 0x0A000256  // ::.ctor
  IL_001E: call 0x2B00003D  // System.Linq.Enumerable::Any
  IL_0023: ret
.end

.method 0x06000175 <>c::<ExplainDependency>b__15_0
.header 0x3013 3 0x11000047
  IL_0000: newobj 0x06000196  // <>c__DisplayClass15_1::.ctor
  IL_0005: stloc.0
  IL_0006: ldloc.0
  IL_0007: ldarg.1
  IL_0008: stfld 0x040000C3  // <>c__DisplayClass15_1::key
  IL_000D: ldsfld 0x040013A2  // RuinaModStudio.Services.FeatureCatalog::Items
  IL_0012: ldloc.0
  IL_0013: ldftn 0x06000197  // <>c__DisplayClass15_1::<ExplainDependency>b__7
  IL_0019: newobj 0x0A000256  // ::.ctor
  IL_001E: call 0x2B000048  // System.Linq.Enumerable::Single
  IL_0023: ret
.end

.method 0x06000176 <>c::<ExplainDependency>b__15_2
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: callvirt 0x060012DD  // RuinaModStudio.Services.Feature::get_Title
  IL_0006: ret
.end

.method 0x06000178 <>c::<Refresh>b__16_0
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: callvirt 0x0A00026C  // Avalonia.Visual::get_IsVisible
  IL_0006: ret
.end

.method 0x0600017A <>c__DisplayClass12_0::<.ctor>b__0
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x040000B6  // <>c__DisplayClass12_0::<>4__this
  IL_0006: ldfld 0x040000A4  // RuinaModStudio.Views.FeatureWindow::Search
  IL_000B: ldarg.0
  IL_000C: ldfld 0x040000B6  // <>c__DisplayClass12_0::<>4__this
  IL_0011: ldfld 0x040000A4  // RuinaModStudio.Views.FeatureWindow::Search
  IL_0016: callvirt 0x0A000107  // Avalonia.Controls.TextBox::get_Text
  IL_001B: ldstr 0x70002470  // "新增"
  IL_0020: call 0x0A000062  // System.String::op_Equality
  IL_0025: brtrue.s IL_002E
  IL_0027: ldstr 0x70002470  // "新增"
  IL_002C: br.s IL_0033
  IL_002E: ldstr 0x700012C1  // ""
  IL_0033: callvirt 0x0A000106  // Avalonia.Controls.TextBox::set_Text
  IL_0038: ret
.end

.method 0x0600017B <>c__DisplayClass12_0::<.ctor>b__1
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x040000B6  // <>c__DisplayClass12_0::<>4__this
  IL_0006: call 0x06000165  // RuinaModStudio.Views.FeatureWindow::Disabled
  IL_000B: ldarga.s 1
  IL_000D: call 0x0A000284  // ::get_Value
  IL_0012: callvirt 0x0A000285  // ::SetEquals
  IL_0017: ret
.end

.method 0x0600017C <>c__DisplayClass12_0::<.ctor>b__2
.header 0x3013 3 0x11000048
  IL_0000: ldarg.0
  IL_0001: ldfld 0x040000B6  // <>c__DisplayClass12_0::<>4__this
  IL_0006: ldfld 0x040000A3  // RuinaModStudio.Views.FeatureWindow::Profiles
  IL_000B: callvirt 0x0A000190  // Avalonia.Controls.Primitives.SelectingItemsControl::get_SelectedItem
  IL_0010: isinst 0x01000006  // System.String
  IL_0015: stloc.0
  IL_0016: ldloc.0
  IL_0017: brfalse.s IL_0034
  IL_0019: ldsfld 0x040013A3  // RuinaModStudio.Services.FeatureCatalog::Profiles
  IL_001E: ldloc.0
  IL_001F: ldloca.s 1
  IL_0021: callvirt 0x0A000286  // ::TryGetValue
  IL_0026: brfalse.s IL_0034
  IL_0028: ldarg.0
  IL_0029: ldfld 0x040000B6  // <>c__DisplayClass12_0::<>4__this
  IL_002E: ldloc.1
  IL_002F: call 0x06000166  // RuinaModStudio.Views.FeatureWindow::SetDisabled
  IL_0034: ret
.end

.method 0x0600017D <>c__DisplayClass12_0::<.ctor>b__3
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x040000B6  // <>c__DisplayClass12_0::<>4__this
  IL_0006: ldfld 0x040000A3  // RuinaModStudio.Views.FeatureWindow::Profiles
  IL_000B: ldstr 0x7000277C  // "新手"
  IL_0010: callvirt 0x0A00025C  // Avalonia.Controls.Primitives.SelectingItemsControl::set_SelectedItem
  IL_0015: ldarg.0
  IL_0016: ldfld 0x040000B6  // <>c__DisplayClass12_0::<>4__this
  IL_001B: ldsfld 0x040013A3  // RuinaModStudio.Services.FeatureCatalog::Profiles
  IL_0020: ldstr 0x7000277C  // "新手"
  IL_0025: callvirt 0x0A000287  // ::get_Item
  IL_002A: call 0x06000166  // RuinaModStudio.Views.FeatureWindow::SetDisabled
  IL_002F: ret
.end

.method 0x0600017E <>c__DisplayClass12_0::<.ctor>b__4
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x040000B6  // <>c__DisplayClass12_0::<>4__this
  IL_0006: call 0x06000168  // RuinaModStudio.Views.FeatureWindow::Refresh
  IL_000B: ret
.end

.method 0x0600017F <>c__DisplayClass12_0::<.ctor>b__5
.header 0x3013 4 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x040000B6  // <>c__DisplayClass12_0::<>4__this
  IL_0006: ldfld 0x040000A3  // RuinaModStudio.Views.FeatureWindow::Profiles
  IL_000B: ldstr 0x70002468  // "自定义"
  IL_0010: callvirt 0x0A00025C  // Avalonia.Controls.Primitives.SelectingItemsControl::set_SelectedItem
  IL_0015: ldarg.0
  IL_0016: ldfld 0x040000B6  // <>c__DisplayClass12_0::<>4__this
  IL_001B: ldarg.0
  IL_001C: ldfld 0x040000B6  // <>c__DisplayClass12_0::<>4__this
  IL_0021: ldfld 0x04000099  // RuinaModStudio.Views.FeatureWindow::_checks
  IL_0026: callvirt 0x0A000288  // ::get_Keys
  IL_002B: ldsfld 0x040000AE  // <>c::<>9__12_15
  IL_0030: dup
  IL_0031: brtrue.s IL_004A
  IL_0033: pop
  IL_0034: ldsfld 0x040000AC  // <>c::<>9
  IL_0039: ldftn 0x06000171  // <>c::<.ctor>b__12_15
  IL_003F: newobj 0x0A000246  // ::.ctor
  IL_0044: dup
  IL_0045: stsfld 0x040000AE  // <>c::<>9__12_15
  IL_004A: call 0x2B000049  // System.Linq.Enumerable::Select
  IL_004F: call 0x06000166  // RuinaModStudio.Views.FeatureWindow::SetDisabled
  IL_0054: ret
.end

.method 0x06000180 <>c__DisplayClass12_0::<.ctor>b__6
.header 0x301b 3 0x11000049
  IL_0000: ldarg.0
  IL_0001: ldfld 0x040000B6  // <>c__DisplayClass12_0::<>4__this
  IL_0006: call 0x06000165  // RuinaModStudio.Views.FeatureWindow::Disabled
  IL_000B: stloc.0
  IL_000C: ldarg.0
  IL_000D: ldfld 0x040000B6  // <>c__DisplayClass12_0::<>4__this
  IL_0012: ldfld 0x0400009F  // RuinaModStudio.Views.FeatureWindow::Temporary
  IL_0017: call 0x2B000003  // System.Linq.Enumerable::ToArray
  IL_001C: stloc.1
  IL_001D: ldc.i4.0
  IL_001E: stloc.2
  IL_001F: br.s IL_006E
  IL_0021: newobj 0x0600018B  // <>c__DisplayClass12_2::.ctor
  IL_0026: stloc.3
  IL_0027: ldloc.3
  IL_0028: ldloc.1
  IL_0029: ldloc.2
  IL_002A: ldelem.ref
  IL_002B: stfld 0x040000BE  // <>c__DisplayClass12_2::key
  IL_0030: ldarg.0
  IL_0031: ldfld 0x040000B6  // <>c__DisplayClass12_0::<>4__this
  IL_0036: ldfld 0x04000099  // RuinaModStudio.Views.FeatureWindow::_checks
  IL_003B: callvirt 0x0A000288  // ::get_Keys
  IL_0040: ldloc.3
  IL_0041: ldftn 0x0600018C  // <>c__DisplayClass12_2::<.ctor>b__16
  IL_0047: newobj 0x0A000256  // ::.ctor
  IL_004C: call 0x2B00003D  // System.Linq.Enumerable::Any
  IL_0051: brtrue.s IL_006A
  IL_0053: ldarg.0
  IL_0054: ldfld 0x040000B6  // <>c__DisplayClass12_0::<>4__this
  IL_0059: ldfld 0x0400009F  // RuinaModStudio.Views.FeatureWindow::Temporary
  IL_005E: ldloc.3
  IL_005F: ldfld 0x040000BE  // <>c__DisplayClass12_2::key
  IL_0064: callvirt 0x0A000289  // ::Remove
  IL_0069: pop
  IL_006A: ldloc.2
  IL_006B: ldc.i4.1
  IL_006C: add
  IL_006D: stloc.2
  IL_006E: ldloc.2
  IL_006F: ldloc.1
  IL_0070: ldlen
  IL_0071: conv.i4
  IL_0072: blt.s IL_0021
  IL_0074: ldarg.0
  IL_0075: ldfld 0x040000B7  // <>c__DisplayClass12_0::disabled
  IL_007A: callvirt 0x0A00028A  // ::GetEnumerator
  IL_007F: stloc.s 4
  IL_0081: br.s IL_00BF
  IL_0083: newobj 0x0600018D  // <>c__DisplayClass12_3::.ctor
  IL_0088: stloc.s 5
  IL_008A: ldloc.s 5
  IL_008C: ldloc.s 4
  IL_008E: callvirt 0x0A00028B  // ::get_Current
  IL_0093: stfld 0x040000BF  // <>c__DisplayClass12_3::id
  IL_0098: ldsfld 0x040013A2  // RuinaModStudio.Services.FeatureCatalog::Items
  IL_009D: ldloc.s 5
  IL_009F: ldftn 0x0600018E  // <>c__DisplayClass12_3::<.ctor>b__17
  IL_00A5: newobj 0x0A000256  // ::.ctor
  IL_00AA: call 0x2B00003D  // System.Linq.Enumerable::Any
  IL_00AF: brtrue.s IL_00BF
  IL_00B1: ldloc.0
  IL_00B2: ldloc.s 5
  IL_00B4: ldfld 0x040000BF  // <>c__DisplayClass12_3::id
  IL_00B9: callvirt 0x0A00028C  // ::Add
  IL_00BE: pop
  IL_00BF: ldloc.s 4
  IL_00C1: callvirt 0x0A00005D  // System.Collections.IEnumerator::MoveNext
  IL_00C6: brtrue.s IL_0083
  IL_00C8: leave.s IL_00D6
  IL_00CA: ldloc.s 4
  IL_00CC: brfalse.s IL_00D5
  IL_00CE: ldloc.s 4
  IL_00D0: callvirt 0x0A00005F  // System.IDisposable::Dispose
  IL_00D5: endfinally
  IL_00D6: ldarg.0
  IL_00D7: ldfld 0x040000B6  // <>c__DisplayClass12_0::<>4__this
  IL_00DC: ldloc.0
  IL_00DD: call 0x2B000036  // System.Linq.Enumerable::ToList
  IL_00E2: call 0x0A000160  // Avalonia.Controls.Window::Close
  IL_00E7: ret
.eh.small 2 129 73 202 12 0
.end

.method 0x06000182 <>c__DisplayClass12_1::<.ctor>g__Toggle|11
.header 0x301b 3 0x1100004a
  IL_0000: ldarg.0
  IL_0001: ldfld 0x040000B9  // <>c__DisplayClass12_1::CS$<>8__locals1
  IL_0006: ldfld 0x040000B6  // <>c__DisplayClass12_0::<>4__this
  IL_000B: ldc.i4.1
  IL_000C: stfld 0x0400009B  // RuinaModStudio.Views.FeatureWindow::_applying
  IL_0011: ldarg.0
  IL_0012: ldfld 0x040000B9  // <>c__DisplayClass12_1::CS$<>8__locals1
  IL_0017: ldfld 0x040000B6  // <>c__DisplayClass12_0::<>4__this
  IL_001C: ldfld 0x04000099  // RuinaModStudio.Views.FeatureWindow::_checks
  IL_0021: callvirt 0x0A000264  // ::GetEnumerator
  IL_0026: stloc.0
  IL_0027: br IL_00C5
  IL_002C: ldloca.s 0
  IL_002E: call 0x0A000265  // ::get_Current
  IL_0033: stloc.3
  IL_0034: ldloca.s 3
  IL_0036: ldloca.s 4
  IL_0038: ldloca.s 5
  IL_003A: call 0x0A000266  // ::Deconstruct
  IL_003F: ldloc.s 4
  IL_0041: stloc.1
  IL_0042: ldloc.s 5
  IL_0044: stloc.2
  IL_0045: ldloc.1
  IL_0046: callvirt 0x060012DB  // RuinaModStudio.Services.Feature::get_Group
  IL_004B: ldarg.0
  IL_004C: ldfld 0x040000B8  // <>c__DisplayClass12_1::f
  IL_0051: callvirt 0x060012DB  // RuinaModStudio.Services.Feature::get_Group
  IL_0056: call 0x0A000062  // System.String::op_Equality
  IL_005B: brfalse.s IL_00C5
  IL_005D: ldloc.2
  IL_005E: callvirt 0x0A00026C  // Avalonia.Visual::get_IsVisible
  IL_0063: brfalse.s IL_00C5
  IL_0065: ldloc.2
  IL_0066: ldarg.1
  IL_0067: newobj 0x0A000250  // ::.ctor
  IL_006C: callvirt 0x0A000251  // Avalonia.Controls.Primitives.ToggleButton::set_IsChecked
  IL_0071: ldarg.0
  IL_0072: ldfld 0x040000B9  // <>c__DisplayClass12_1::CS$<>8__locals1
  IL_0077: ldfld 0x040000B6  // <>c__DisplayClass12_0::<>4__this
  IL_007C: ldfld 0x0400009E  // RuinaModStudio.Views.FeatureWindow::Hidden
  IL_0081: ldloc.1
  IL_0082: callvirt 0x060012D9  // RuinaModStudio.Services.Feature::get_Id
  IL_0087: callvirt 0x0A000289  // ::Remove
  IL_008C: pop
  IL_008D: ldarg.0
  IL_008E: ldfld 0x040000B9  // <>c__DisplayClass12_1::CS$<>8__locals1
  IL_0093: ldfld 0x040000B6  // <>c__DisplayClass12_0::<>4__this
  IL_0098: ldfld 0x0400009F  // RuinaModStudio.Views.FeatureWindow::Temporary
  IL_009D: ldloc.1
  IL_009E: callvirt 0x060012D9  // RuinaModStudio.Services.Feature::get_Id
  IL_00A3: callvirt 0x0A000289  // ::Remove
  IL_00A8: pop
  IL_00A9: ldarg.0
  IL_00AA: ldfld 0x040000B9  // <>c__DisplayClass12_1::CS$<>8__locals1
  IL_00AF: ldfld 0x040000B6  // <>c__DisplayClass12_0::<>4__this
  IL_00B4: ldfld 0x040000A1  // RuinaModStudio.Views.FeatureWindow::_reviewed
  IL_00B9: ldloc.1
  IL_00BA: callvirt 0x060012D9  // RuinaModStudio.Services.Feature::get_Id
  IL_00BF: callvirt 0x0A00028C  // ::Add
  IL_00C4: pop
  IL_00C5: ldloca.s 0
  IL_00C7: call 0x0A000267  // ::MoveNext
  IL_00CC: brtrue IL_002C
  IL_00D1: leave.s IL_00E1
  IL_00D3: ldloca.s 0
  IL_00D5: constrained. 0x1B00006D
  IL_00DB: callvirt 0x0A00005F  // System.IDisposable::Dispose
  IL_00E0: endfinally
  IL_00E1: ldarg.0
  IL_00E2: ldfld 0x040000B9  // <>c__DisplayClass12_1::CS$<>8__locals1
  IL_00E7: ldfld 0x040000B6  // <>c__DisplayClass12_0::<>4__this
  IL_00EC: ldc.i4.0
  IL_00ED: stfld 0x0400009B  // RuinaModStudio.Views.FeatureWindow::_applying
  IL_00F2: ldarg.0
  IL_00F3: ldfld 0x040000B9  // <>c__DisplayClass12_1::CS$<>8__locals1
  IL_00F8: ldfld 0x040000B6  // <>c__DisplayClass12_0::<>4__this
  IL_00FD: ldfld 0x040000A3  // RuinaModStudio.Views.FeatureWindow::Profiles
  IL_0102: ldstr 0x70002468  // "自定义"
  IL_0107: callvirt 0x0A00025C  // Avalonia.Controls.Primitives.SelectingItemsControl::set_SelectedItem
  IL_010C: ldarg.0
  IL_010D: ldfld 0x040000B9  // <>c__DisplayClass12_1::CS$<>8__locals1
  IL_0112: ldfld 0x040000B6  // <>c__DisplayClass12_0::<>4__this
  IL_0117: call 0x06000168  // RuinaModStudio.Views.FeatureWindow::Refresh
  IL_011C: ret
.eh.small 2 39 172 211 14 0
.end

.method 0x06000183 <>c__DisplayClass12_1::<.ctor>b__12
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldc.i4.1
  IL_0002: call 0x06000182  // <>c__DisplayClass12_1::<.ctor>g__Toggle|11
  IL_0007: ret
.end

.method 0x06000184 <>c__DisplayClass12_1::<.ctor>b__13
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldc.i4.0
  IL_0002: call 0x06000182  // <>c__DisplayClass12_1::<.ctor>g__Toggle|11
  IL_0007: ret
.end

.method 0x06000185 <>c__DisplayClass12_1::<.ctor>b__8
.header 0x3013 2 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x040000B9  // <>c__DisplayClass12_1::CS$<>8__locals1
  IL_0006: ldfld 0x040000B6  // <>c__DisplayClass12_0::<>4__this
  IL_000B: ldfld 0x0400009B  // RuinaModStudio.Views.FeatureWindow::_applying
  IL_0010: brfalse.s IL_0013
  IL_0012: ret
  IL_0013: ldarg.0
  IL_0014: ldfld 0x040000B9  // <>c__DisplayClass12_1::CS$<>8__locals1
  IL_0019: ldfld 0x040000B6  // <>c__DisplayClass12_0::<>4__this
  IL_001E: ldfld 0x040000A1  // RuinaModStudio.Views.FeatureWindow::_reviewed
  IL_0023: ldarg.0
  IL_0024: ldfld 0x040000B8  // <>c__DisplayClass12_1::f
  IL_0029: callvirt 0x060012D9  // RuinaModStudio.Services.Feature::get_Id
  IL_002E: callvirt 0x0A00028C  // ::Add
  IL_0033: pop
  IL_0034: ldarg.0
  IL_0035: ldfld 0x040000B9  // <>c__DisplayClass12_1::CS$<>8__locals1
  IL_003A: ldfld 0x040000B6  // <>c__DisplayClass12_0::<>4__this
  IL_003F: ldfld 0x0400009F  // RuinaModStudio.Views.FeatureWindow::Temporary
  IL_0044: ldarg.0
  IL_0045: ldfld 0x040000B8  // <>c__DisplayClass12_1::f
  IL_004A: callvirt 0x060012D9  // RuinaModStudio.Services.Feature::get_Id
  IL_004F: callvirt 0x0A000289  // ::Remove
  IL_0054: pop
  IL_0055: ldarg.0
  IL_0056: ldfld 0x040000B9  // <>c__DisplayClass12_1::CS$<>8__locals1
  IL_005B: ldfld 0x040000B6  // <>c__DisplayClass12_0::<>4__this
  IL_0060: ldfld 0x0400009E  // RuinaModStudio.Views.FeatureWindow::Hidden
  IL_0065: ldarg.0
  IL_0066: ldfld 0x040000B8  // <>c__DisplayClass12_1::f
  IL_006B: callvirt 0x060012D9  // RuinaModStudio.Services.Feature::get_Id
  IL_0070: callvirt 0x0A000289  // ::Remove
  IL_0075: pop
  IL_0076: ldarg.0
  IL_0077: ldfld 0x040000B9  // <>c__DisplayClass12_1::CS$<>8__locals1
  IL_007C: ldfld 0x040000B6  // <>c__DisplayClass12_0::<>4__this
  IL_0081: ldfld 0x040000A3  // RuinaModStudio.Views.FeatureWindow::Profiles
  IL_0086: ldstr 0x70002468  // "自定义"
  IL_008B: callvirt 0x0A00025C  // Avalonia.Controls.Primitives.SelectingItemsControl::set_SelectedItem
  IL_0090: ldarg.0
  IL_0091: ldfld 0x040000B9  // <>c__DisplayClass12_1::CS$<>8__locals1
  IL_0096: ldfld 0x040000B6  // <>c__DisplayClass12_0::<>4__this
  IL_009B: call 0x06000168  // RuinaModStudio.Views.FeatureWindow::Refresh
  IL_00A0: ret
.end

.method 0x06000186 <>c__DisplayClass12_1::<.ctor>b__9
.header 0x3013 2 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x040000B9  // <>c__DisplayClass12_1::CS$<>8__locals1
  IL_0006: ldfld 0x040000B6  // <>c__DisplayClass12_0::<>4__this
  IL_000B: ldfld 0x040000A1  // RuinaModStudio.Views.FeatureWindow::_reviewed
  IL_0010: ldarg.0
  IL_0011: ldfld 0x040000B8  // <>c__DisplayClass12_1::f
  IL_0016: callvirt 0x060012D9  // RuinaModStudio.Services.Feature::get_Id
  IL_001B: callvirt 0x0A00028C  // ::Add
  IL_0020: pop
  IL_0021: ldarg.0
  IL_0022: ldfld 0x040000B9  // <>c__DisplayClass12_1::CS$<>8__locals1
  IL_0027: ldfld 0x040000B6  // <>c__DisplayClass12_0::<>4__this
  IL_002C: ldfld 0x0400009F  // RuinaModStudio.Views.FeatureWindow::Temporary
  IL_0031: ldarg.0
  IL_0032: ldfld 0x040000B8  // <>c__DisplayClass12_1::f
  IL_0037: callvirt 0x060012D9  // RuinaModStudio.Services.Feature::get_Id
  IL_003C: callvirt 0x0A000289  // ::Remove
  IL_0041: pop
  IL_0042: ldarg.0
  IL_0043: ldfld 0x040000B9  // <>c__DisplayClass12_1::CS$<>8__locals1
  IL_0048: ldfld 0x040000B6  // <>c__DisplayClass12_0::<>4__this
  IL_004D: ldfld 0x0400009E  // RuinaModStudio.Views.FeatureWindow::Hidden
  IL_0052: ldarg.0
  IL_0053: ldfld 0x040000B8  // <>c__DisplayClass12_1::f
  IL_0058: callvirt 0x060012D9  // RuinaModStudio.Services.Feature::get_Id
  IL_005D: callvirt 0x0A000289  // ::Remove
  IL_0062: brtrue.s IL_0085
  IL_0064: ldarg.0
  IL_0065: ldfld 0x040000B9  // <>c__DisplayClass12_1::CS$<>8__locals1
  IL_006A: ldfld 0x040000B6  // <>c__DisplayClass12_0::<>4__this
  IL_006F: ldfld 0x0400009E  // RuinaModStudio.Views.FeatureWindow::Hidden
  IL_0074: ldarg.0
  IL_0075: ldfld 0x040000B8  // <>c__DisplayClass12_1::f
  IL_007A: callvirt 0x060012D9  // RuinaModStudio.Services.Feature::get_Id
  IL_007F: callvirt 0x0A00028C  // ::Add
  IL_0084: pop
  IL_0085: ldarg.0
  IL_0086: ldfld 0x040000B9  // <>c__DisplayClass12_1::CS$<>8__locals1
  IL_008B: ldfld 0x040000B6  // <>c__DisplayClass12_0::<>4__this
  IL_0090: ldfld 0x040000A3  // RuinaModStudio.Views.FeatureWindow::Profiles
  IL_0095: ldstr 0x70002468  // "自定义"
  IL_009A: callvirt 0x0A00025C  // Avalonia.Controls.Primitives.SelectingItemsControl::set_SelectedItem
  IL_009F: ldarg.0
  IL_00A0: ldfld 0x040000B9  // <>c__DisplayClass12_1::CS$<>8__locals1
  IL_00A5: ldfld 0x040000B6  // <>c__DisplayClass12_0::<>4__this
  IL_00AA: call 0x06000168  // RuinaModStudio.Views.FeatureWindow::Refresh
  IL_00AF: ret
.end

.method 0x06000187 <>c__DisplayClass12_1::<.ctor>b__10
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: callvirt 0x060012D9  // RuinaModStudio.Services.Feature::get_Id
  IL_0006: call 0x060012EB  // RuinaModStudio.Services.FeatureCatalog::Parent
  IL_000B: ldarg.0
  IL_000C: ldfld 0x040000B8  // <>c__DisplayClass12_1::f
  IL_0011: callvirt 0x060012D9  // RuinaModStudio.Services.Feature::get_Id
  IL_0016: call 0x0A000062  // System.String::op_Equality
  IL_001B: ret
.end

.method 0x06000188 <>c__DisplayClass12_1::<.ctor>b__14
.header 0x3013 2 0x1100004b
  IL_0000: ldloca.s 0
  IL_0002: call 0x0A00010F  // System.Runtime.CompilerServices.AsyncVoidMethodBuilder::Create
  IL_0007: stfld 0x040000BB  // <<-ctor>b__14>d::<>t__builder
  IL_000C: ldloca.s 0
  IL_000E: ldarg.0
  IL_000F: stfld 0x040000BC  // <<-ctor>b__14>d::<>4__this
  IL_0014: ldloca.s 0
  IL_0016: ldc.i4.m1
  IL_0017: stfld 0x040000BA  // <<-ctor>b__14>d::<>1__state
  IL_001C: ldloca.s 0
  IL_001E: ldflda 0x040000BB  // <<-ctor>b__14>d::<>t__builder
  IL_0023: ldloca.s 0
  IL_0025: call 0x2B00004A  // System.Runtime.CompilerServices.AsyncVoidMethodBuilder::Start
  IL_002A: ret
.end

.method 0x06000189 <<-ctor>b__14>d::MoveNext
.header 0x301b 3 0x1100004c
  IL_0000: ldarg.0
  IL_0001: ldfld 0x040000BA  // <<-ctor>b__14>d::<>1__state
  IL_0006: stloc.0
  IL_0007: ldarg.0
  IL_0008: ldfld 0x040000BC  // <<-ctor>b__14>d::<>4__this
  IL_000D: stloc.1
  IL_000E: ldloc.0
  IL_000F: brfalse.s IL_0056
  IL_0011: ldloc.1
  IL_0012: ldfld 0x040000B9  // <>c__DisplayClass12_1::CS$<>8__locals1
  IL_0017: ldfld 0x040000B6  // <>c__DisplayClass12_0::<>4__this
  IL_001C: ldloc.1
  IL_001D: ldfld 0x040000B8  // <>c__DisplayClass12_1::f
  IL_0022: call 0x06000167  // RuinaModStudio.Views.FeatureWindow::ExplainDependency
  IL_0027: callvirt 0x0A0000D8  // System.Threading.Tasks.Task::GetAwaiter
  IL_002C: stloc.2
  IL_002D: ldloca.s 2
  IL_002F: call 0x0A00023C  // System.Runtime.CompilerServices.TaskAwaiter::get_IsCompleted
  IL_0034: brtrue.s IL_0072
  IL_0036: ldarg.0
  IL_0037: ldc.i4.0
  IL_0038: dup
  IL_0039: stloc.0
  IL_003A: stfld 0x040000BA  // <<-ctor>b__14>d::<>1__state
  IL_003F: ldarg.0
  IL_0040: ldloc.2
  IL_0041: stfld 0x040000BD  // <<-ctor>b__14>d::<>u__1
  IL_0046: ldarg.0
  IL_0047: ldflda 0x040000BB  // <<-ctor>b__14>d::<>t__builder
  IL_004C: ldloca.s 2
  IL_004E: ldarg.0
  IL_004F: call 0x2B00004B  // System.Runtime.CompilerServices.AsyncVoidMethodBuilder::AwaitUnsafeOnCompleted
  IL_0054: leave.s IL_00A5
  IL_0056: ldarg.0
  IL_0057: ldfld 0x040000BD  // <<-ctor>b__14>d::<>u__1
  IL_005C: stloc.2
  IL_005D: ldarg.0
  IL_005E: ldflda 0x040000BD  // <<-ctor>b__14>d::<>u__1
  IL_0063: initobj 0x01000070  // System.Runtime.CompilerServices.TaskAwaiter
  IL_0069: ldarg.0
  IL_006A: ldc.i4.m1
  IL_006B: dup
  IL_006C: stloc.0
  IL_006D: stfld 0x040000BA  // <<-ctor>b__14>d::<>1__state
  IL_0072: ldloca.s 2
  IL_0074: call 0x0A0000D9  // System.Runtime.CompilerServices.TaskAwaiter::GetResult
  IL_0079: leave.s IL_0092
  IL_007B: stloc.3
  IL_007C: ldarg.0
  IL_007D: ldc.i4.s -2
  IL_007F: stfld 0x040000BA  // <<-ctor>b__14>d::<>1__state
  IL_0084: ldarg.0
  IL_0085: ldflda 0x040000BB  // <<-ctor>b__14>d::<>t__builder
  IL_008A: ldloc.3
  IL_008B: call 0x0A000162  // System.Runtime.CompilerServices.AsyncVoidMethodBuilder::SetException
  IL_0090: leave.s IL_00A5
  IL_0092: ldarg.0
  IL_0093: ldc.i4.s -2
  IL_0095: stfld 0x040000BA  // <<-ctor>b__14>d::<>1__state
  IL_009A: ldarg.0
  IL_009B: ldflda 0x040000BB  // <<-ctor>b__14>d::<>t__builder
  IL_00A0: call 0x0A000163  // System.Runtime.CompilerServices.AsyncVoidMethodBuilder::SetResult
  IL_00A5: ret
.eh.small 0 14 109 123 23 16777305
.end

.method 0x0600018A <<-ctor>b__14>d::SetStateMachine
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldflda 0x040000BB  // <<-ctor>b__14>d::<>t__builder
  IL_0006: ldarg.1
  IL_0007: call 0x0A000165  // System.Runtime.CompilerServices.AsyncVoidMethodBuilder::SetStateMachine
  IL_000C: ret
.end

.method 0x0600018C <>c__DisplayClass12_2::<.ctor>b__16
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: callvirt 0x060012D9  // RuinaModStudio.Services.Feature::get_Id
  IL_0006: ldarg.0
  IL_0007: ldfld 0x040000BE  // <>c__DisplayClass12_2::key
  IL_000C: call 0x0A000062  // System.String::op_Equality
  IL_0011: ret
.end

.method 0x0600018E <>c__DisplayClass12_3::<.ctor>b__17
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: callvirt 0x060012D9  // RuinaModStudio.Services.Feature::get_Id
  IL_0006: ldarg.0
  IL_0007: ldfld 0x040000BF  // <>c__DisplayClass12_3::id
  IL_000C: call 0x0A000062  // System.String::op_Equality
  IL_0011: ret
.end

.method 0x06000190 <>c__DisplayClass14_0::<SetDisabled>b__1
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: callvirt 0x060012D9  // RuinaModStudio.Services.Feature::get_Id
  IL_0006: ldarg.0
  IL_0007: ldfld 0x040000C0  // <>c__DisplayClass14_0::id
  IL_000C: call 0x0A000062  // System.String::op_Equality
  IL_0011: ret
.end

.method 0x06000192 <>c__DisplayClass15_0::<ExplainDependency>b__1
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: callvirt 0x060012D9  // RuinaModStudio.Services.Feature::get_Id
  IL_0006: call 0x060012ED  // RuinaModStudio.Services.FeatureCatalog::Prerequisites
  IL_000B: ldarg.0
  IL_000C: ldfld 0x040000C1  // <>c__DisplayClass15_0::child
  IL_0011: callvirt 0x060012D9  // RuinaModStudio.Services.Feature::get_Id
  IL_0016: call 0x2B00004C  // System.Linq.Enumerable::Contains
  IL_001B: ret
.end

.method 0x06000193 <>c__DisplayClass15_0::<ExplainDependency>b__4
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x040000C2  // <>c__DisplayClass15_0::dialog
  IL_0006: ldc.i4.1
  IL_0007: box 0x01000071  // System.Int32
  IL_000C: callvirt 0x0A000160  // Avalonia.Controls.Window::Close
  IL_0011: ret
.end

.method 0x06000194 <>c__DisplayClass15_0::<ExplainDependency>b__5
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x040000C2  // <>c__DisplayClass15_0::dialog
  IL_0006: ldc.i4.2
  IL_0007: box 0x01000071  // System.Int32
  IL_000C: callvirt 0x0A000160  // Avalonia.Controls.Window::Close
  IL_0011: ret
.end

.method 0x06000195 <>c__DisplayClass15_0::<ExplainDependency>b__6
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x040000C2  // <>c__DisplayClass15_0::dialog
  IL_0006: ldc.i4.0
  IL_0007: box 0x01000071  // System.Int32
  IL_000C: callvirt 0x0A000160  // Avalonia.Controls.Window::Close
  IL_0011: ret
.end

.method 0x06000197 <>c__DisplayClass15_1::<ExplainDependency>b__7
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: callvirt 0x060012D9  // RuinaModStudio.Services.Feature::get_Id
  IL_0006: ldarg.0
  IL_0007: ldfld 0x040000C3  // <>c__DisplayClass15_1::key
  IL_000C: call 0x0A000062  // System.String::op_Equality
  IL_0011: ret
.end

.method 0x06000199 <>c__DisplayClass16_0::<Refresh>b__2
.header 0x2 8 0x0
  IL_0000: ldarga.s 1
  IL_0002: call 0x0A000282  // ::get_Key
  IL_0007: callvirt 0x060012D9  // RuinaModStudio.Services.Feature::get_Id
  IL_000C: ldarg.0
  IL_000D: ldfld 0x040000C4  // <>c__DisplayClass16_0::id
  IL_0012: call 0x0A000062  // System.String::op_Equality
  IL_0017: ret
.end

.method 0x0600019B <>c__DisplayClass16_1::<Refresh>b__3
.header 0x2 8 0x0
  IL_0000: ldarga.s 1
  IL_0002: call 0x0A000282  // ::get_Key
  IL_0007: callvirt 0x060012DB  // RuinaModStudio.Services.Feature::get_Group
  IL_000C: ldarg.0
  IL_000D: ldfld 0x040000C5  // <>c__DisplayClass16_1::name
  IL_0012: call 0x0A000062  // System.String::op_Equality
  IL_0017: brfalse.s IL_0026
  IL_0019: ldarga.s 1
  IL_001B: call 0x0A000278  // ::get_Value
  IL_0020: callvirt 0x0A00026C  // Avalonia.Visual::get_IsVisible
  IL_0025: ret
  IL_0026: ldc.i4.0
  IL_0027: ret
.end

.method 0x0600019C <ExplainDependency>d__15::MoveNext
.header 0x301b 6 0x1100004d
  IL_0000: ldarg.0
  IL_0001: ldfld 0x040000C6  // <ExplainDependency>d__15::<>1__state
  IL_0006: stloc.0
  IL_0007: ldarg.0
  IL_0008: ldfld 0x040000C9  // <ExplainDependency>d__15::<>4__this
  IL_000D: stloc.1
  IL_000E: ldloc.0
  IL_000F: brfalse IL_02EF
  IL_0014: ldarg.0
  IL_0015: newobj 0x06000191  // <>c__DisplayClass15_0::.ctor
  IL_001A: stfld 0x040000CA  // <ExplainDependency>d__15::<>8__1
  IL_001F: ldarg.0
  IL_0020: ldfld 0x040000CA  // <ExplainDependency>d__15::<>8__1
  IL_0025: ldarg.0
  IL_0026: ldfld 0x040000C8  // <ExplainDependency>d__15::child
  IL_002B: stfld 0x040000C1  // <>c__DisplayClass15_0::child
  IL_0030: ldarg.0
  IL_0031: ldarg.0
  IL_0032: ldfld 0x040000CA  // <ExplainDependency>d__15::<>8__1
  IL_0037: ldfld 0x040000C1  // <>c__DisplayClass15_0::child
  IL_003C: callvirt 0x060012D9  // RuinaModStudio.Services.Feature::get_Id
  IL_0041: call 0x060012ED  // RuinaModStudio.Services.FeatureCatalog::Prerequisites
  IL_0046: ldsfld 0x040000B2  // <>c::<>9__15_0
  IL_004B: dup
  IL_004C: brtrue.s IL_0065
  IL_004E: pop
  IL_004F: ldsfld 0x040000AC  // <>c::<>9
  IL_0054: ldftn 0x06000175  // <>c::<ExplainDependency>b__15_0
  IL_005A: newobj 0x0A00028E  // ::.ctor
  IL_005F: dup
  IL_0060: stsfld 0x040000B2  // <>c::<>9__15_0
  IL_0065: call 0x2B00004D  // System.Linq.Enumerable::Select
  IL_006A: call 0x2B00004E  // System.Linq.Enumerable::ToArray
  IL_006F: stfld 0x040000CB  // <ExplainDependency>d__15::<dependencies>5__2
  IL_0074: ldsfld 0x040013A2  // RuinaModStudio.Services.FeatureCatalog::Items
  IL_0079: ldarg.0
  IL_007A: ldfld 0x040000CA  // <ExplainDependency>d__15::<>8__1
  IL_007F: ldftn 0x06000192  // <>c__DisplayClass15_0::<ExplainDependency>b__1
  IL_0085: newobj 0x0A000256  // ::.ctor
  IL_008A: call 0x2B00004F  // System.Linq.Enumerable::Where
  IL_008F: ldsfld 0x040000B3  // <>c::<>9__15_2
  IL_0094: dup
  IL_0095: brtrue.s IL_00AE
  IL_0097: pop
  IL_0098: ldsfld 0x040000AC  // <>c::<>9
  IL_009D: ldftn 0x06000176  // <>c::<ExplainDependency>b__15_2
  IL_00A3: newobj 0x0A000246  // ::.ctor
  IL_00A8: dup
  IL_00A9: stsfld 0x040000B3  // <>c::<>9__15_2
  IL_00AE: call 0x2B000049  // System.Linq.Enumerable::Select
  IL_00B3: stloc.2
  IL_00B4: ldarg.0
  IL_00B5: ldfld 0x040000CA  // <ExplainDependency>d__15::<>8__1
  IL_00BA: ldstr 0x70002782  // "功能依赖和影响"
  IL_00BF: ldc.i4.s 31
  IL_00C1: ldc.i4.2
  IL_00C2: newobj 0x0A0000C7  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::.ctor
  IL_00C7: stloc.s 5
  IL_00C9: ldloca.s 5
  IL_00CB: ldstr 0x70002792  // "「"
  IL_00D0: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_00D5: ldloca.s 5
  IL_00D7: ldarg.0
  IL_00D8: ldfld 0x040000CA  // <ExplainDependency>d__15::<>8__1
  IL_00DD: ldfld 0x040000C1  // <>c__DisplayClass15_0::child
  IL_00E2: callvirt 0x060012DD  // RuinaModStudio.Services.Feature::get_Title
  IL_00E7: call 0x0A0000CB  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_00EC: ldloca.s 5
  IL_00EE: ldstr 0x70002796  // "」"
  IL_00F3: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_00F8: ldloca.s 5
  IL_00FA: ldarg.0
  IL_00FB: ldfld 0x040000CA  // <ExplainDependency>d__15::<>8__1
  IL_0100: ldfld 0x040000C1  // <>c__DisplayClass15_0::child
  IL_0105: callvirt 0x060012DF  // RuinaModStudio.Services.Feature::get_Description
  IL_010A: call 0x0A0000CB  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_010F: ldloca.s 5
  IL_0111: ldstr 0x7000279A  // "。关闭上级后，子项选择会保留。本次启用只在当前工作区有效。"
  IL_0116: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_011B: ldloca.s 5
  IL_011D: call 0x0A0000CE  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::ToStringAndClear
  IL_0122: ldc.r8 0x1.4000000000000p+9
  IL_012B: ldc.r8 0x1.bd00000000000p+8
  IL_0134: newobj 0x06000BBE  // RuinaModStudio.Views.StudioPanel::.ctor
  IL_0139: stfld 0x040000C2  // <>c__DisplayClass15_0::dialog
  IL_013E: ldarg.0
  IL_013F: ldfld 0x040000CB  // <ExplainDependency>d__15::<dependencies>5__2
  IL_0144: ldlen
  IL_0145: brfalse.s IL_01A4
  IL_0147: ldarg.0
  IL_0148: ldfld 0x040000CA  // <ExplainDependency>d__15::<>8__1
  IL_014D: ldfld 0x040000C2  // <>c__DisplayClass15_0::dialog
  IL_0152: callvirt 0x06000BBB  // RuinaModStudio.Views.StudioPanel::get_Body
  IL_0157: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_015C: ldstr 0x700027D6  // "需要同时启用    "
  IL_0161: ldstr 0x700027EC  // "、"
  IL_0166: ldarg.0
  IL_0167: ldfld 0x040000CB  // <ExplainDependency>d__15::<dependencies>5__2
  IL_016C: ldsfld 0x040000B4  // <>c::<>9__15_3
  IL_0171: dup
  IL_0172: brtrue.s IL_018B
  IL_0174: pop
  IL_0175: ldsfld 0x040000AC  // <>c::<>9
  IL_017A: ldftn 0x06000177  // <>c::<ExplainDependency>b__15_3
  IL_0180: newobj 0x0A000246  // ::.ctor
  IL_0185: dup
  IL_0186: stsfld 0x040000B4  // <>c::<>9__15_3
  IL_018B: call 0x2B000049  // System.Linq.Enumerable::Select
  IL_0190: call 0x0A0001EE  // System.String::Join
  IL_0195: call 0x0A0000DE  // System.String::Concat
  IL_019A: call 0x06000BBF  // RuinaModStudio.Views.StudioPanel::Note
  IL_019F: callvirt 0x0A000130  // ::Add
  IL_01A4: ldloc.2
  IL_01A5: call 0x2B000050  // System.Linq.Enumerable::Any
  IL_01AA: brfalse.s IL_01E0
  IL_01AC: ldarg.0
  IL_01AD: ldfld 0x040000CA  // <ExplainDependency>d__15::<>8__1
  IL_01B2: ldfld 0x040000C2  // <>c__DisplayClass15_0::dialog
  IL_01B7: callvirt 0x06000BBB  // RuinaModStudio.Views.StudioPanel::get_Body
  IL_01BC: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_01C1: ldstr 0x700027F0  // "关闭后不可用    "
  IL_01C6: ldstr 0x700027EC  // "、"
  IL_01CB: ldloc.2
  IL_01CC: call 0x0A0001EE  // System.String::Join
  IL_01D1: call 0x0A0000DE  // System.String::Concat
  IL_01D6: call 0x06000BBF  // RuinaModStudio.Views.StudioPanel::Note
  IL_01DB: callvirt 0x0A000130  // ::Add
  IL_01E0: ldarg.0
  IL_01E1: ldfld 0x040000CA  // <ExplainDependency>d__15::<>8__1
  IL_01E6: ldfld 0x040000C1  // <>c__DisplayClass15_0::child
  IL_01EB: callvirt 0x060012D9  // RuinaModStudio.Services.Feature::get_Id
  IL_01F0: call 0x060012EE  // RuinaModStudio.Services.FeatureCatalog::ExternalRequirement
  IL_01F5: stloc.3
  IL_01F6: ldloc.3
  IL_01F7: brfalse.s IL_0223
  IL_01F9: ldarg.0
  IL_01FA: ldfld 0x040000CA  // <ExplainDependency>d__15::<>8__1
  IL_01FF: ldfld 0x040000C2  // <>c__DisplayClass15_0::dialog
  IL_0204: callvirt 0x06000BBB  // RuinaModStudio.Views.StudioPanel::get_Body
  IL_0209: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_020E: ldstr 0x70002806  // "本机要求    "
  IL_0213: ldloc.3
  IL_0214: call 0x0A0000DE  // System.String::Concat
  IL_0219: call 0x06000BBF  // RuinaModStudio.Views.StudioPanel::Note
  IL_021E: callvirt 0x0A000130  // ::Add
  IL_0223: ldarg.0
  IL_0224: ldfld 0x040000CA  // <ExplainDependency>d__15::<>8__1
  IL_0229: ldfld 0x040000C2  // <>c__DisplayClass15_0::dialog
  IL_022E: callvirt 0x06000BBC  // RuinaModStudio.Views.StudioPanel::get_Actions
  IL_0233: ldstr 0x70002818  // "仅本次启用"
  IL_0238: ldarg.0
  IL_0239: ldfld 0x040000CA  // <ExplainDependency>d__15::<>8__1
  IL_023E: ldftn 0x06000193  // <>c__DisplayClass15_0::<ExplainDependency>b__4
  IL_0244: newobj 0x0A0001A3  // System.Action::.ctor
  IL_0249: ldc.i4.0
  IL_024A: call 0x06000BC0  // RuinaModStudio.Views.StudioPanel::Command
  IL_024F: pop
  IL_0250: ldarg.0
  IL_0251: ldfld 0x040000CA  // <ExplainDependency>d__15::<>8__1
  IL_0256: ldfld 0x040000C2  // <>c__DisplayClass15_0::dialog
  IL_025B: callvirt 0x06000BBC  // RuinaModStudio.Views.StudioPanel::get_Actions
  IL_0260: ldstr 0x70002824  // "始终启用"
  IL_0265: ldarg.0
  IL_0266: ldfld 0x040000CA  // <ExplainDependency>d__15::<>8__1
  IL_026B: ldftn 0x06000194  // <>c__DisplayClass15_0::<ExplainDependency>b__5
  IL_0271: newobj 0x0A0001A3  // System.Action::.ctor
  IL_0276: ldc.i4.1
  IL_0277: call 0x06000BC0  // RuinaModStudio.Views.StudioPanel::Command
  IL_027C: pop
  IL_027D: ldarg.0
  IL_027E: ldfld 0x040000CA  // <ExplainDependency>d__15::<>8__1
  IL_0283: ldfld 0x040000C2  // <>c__DisplayClass15_0::dialog
  IL_0288: callvirt 0x06000BBC  // RuinaModStudio.Views.StudioPanel::get_Actions
  IL_028D: ldstr 0x700017F3  // "取消"
  IL_0292: ldarg.0
  IL_0293: ldfld 0x040000CA  // <ExplainDependency>d__15::<>8__1
  IL_0298: ldftn 0x06000195  // <>c__DisplayClass15_0::<ExplainDependency>b__6
  IL_029E: newobj 0x0A0001A3  // System.Action::.ctor
  IL_02A3: ldc.i4.0
  IL_02A4: call 0x06000BC0  // RuinaModStudio.Views.StudioPanel::Command
  IL_02A9: pop
  IL_02AA: ldarg.0
  IL_02AB: ldfld 0x040000CA  // <ExplainDependency>d__15::<>8__1
  IL_02B0: ldfld 0x040000C2  // <>c__DisplayClass15_0::dialog
  IL_02B5: ldloc.1
  IL_02B6: callvirt 0x2B000051  // Avalonia.Controls.Window::ShowDialog
  IL_02BB: callvirt 0x0A000290  // ::GetAwaiter
  IL_02C0: stloc.s 6
  IL_02C2: ldloca.s 6
  IL_02C4: call 0x0A000291  // ::get_IsCompleted
  IL_02C9: brtrue.s IL_030C
  IL_02CB: ldarg.0
  IL_02CC: ldc.i4.0
  IL_02CD: dup
  IL_02CE: stloc.0
  IL_02CF: stfld 0x040000C6  // <ExplainDependency>d__15::<>1__state
  IL_02D4: ldarg.0
  IL_02D5: ldloc.s 6
  IL_02D7: stfld 0x040000CC  // <ExplainDependency>d__15::<>u__1
  IL_02DC: ldarg.0
  IL_02DD: ldflda 0x040000C7  // <ExplainDependency>d__15::<>t__builder
  IL_02E2: ldloca.s 6
  IL_02E4: ldarg.0
  IL_02E5: call 0x2B000052  // System.Runtime.CompilerServices.AsyncTaskMethodBuilder::AwaitUnsafeOnCompleted
  IL_02EA: leave IL_043A
  IL_02EF: ldarg.0
  IL_02F0: ldfld 0x040000CC  // <ExplainDependency>d__15::<>u__1
  IL_02F5: stloc.s 6
  IL_02F7: ldarg.0
  IL_02F8: ldflda 0x040000CC  // <ExplainDependency>d__15::<>u__1
  IL_02FD: initobj 0x1B000077
  IL_0303: ldarg.0
  IL_0304: ldc.i4.m1
  IL_0305: dup
  IL_0306: stloc.0
  IL_0307: stfld 0x040000C6  // <ExplainDependency>d__15::<>1__state
  IL_030C: ldloca.s 6
  IL_030E: call 0x0A000293  // ::GetResult
  IL_0313: stloc.s 4
  IL_0315: ldloc.s 4
  IL_0317: brtrue.s IL_031E
  IL_0319: leave IL_0419
  IL_031E: ldloc.1
  IL_031F: ldc.i4.1
  IL_0320: stfld 0x0400009B  // RuinaModStudio.Views.FeatureWindow::_applying
  IL_0325: ldarg.0
  IL_0326: ldfld 0x040000CB  // <ExplainDependency>d__15::<dependencies>5__2
  IL_032B: ldarg.0
  IL_032C: ldfld 0x040000CA  // <ExplainDependency>d__15::<>8__1
  IL_0331: ldfld 0x040000C1  // <>c__DisplayClass15_0::child
  IL_0336: call 0x2B000053  // System.Linq.Enumerable::Append
  IL_033B: callvirt 0x0A000248  // ::GetEnumerator
  IL_0340: stloc.s 7
  IL_0342: br.s IL_03B8
  IL_0344: ldloc.s 7
  IL_0346: callvirt 0x0A000249  // ::get_Current
  IL_034B: stloc.s 8
  IL_034D: ldloc.s 4
  IL_034F: ldc.i4.1
  IL_0350: bne.un.s IL_0367
  IL_0352: ldloc.1
  IL_0353: ldfld 0x0400009F  // RuinaModStudio.Views.FeatureWindow::Temporary
  IL_0358: ldloc.s 8
  IL_035A: callvirt 0x060012D9  // RuinaModStudio.Services.Feature::get_Id
  IL_035F: callvirt 0x0A00028C  // ::Add
  IL_0364: pop
  IL_0365: br.s IL_03B8
  IL_0367: ldloc.1
  IL_0368: ldfld 0x040000A1  // RuinaModStudio.Views.FeatureWindow::_reviewed
  IL_036D: ldloc.s 8
  IL_036F: callvirt 0x060012D9  // RuinaModStudio.Services.Feature::get_Id
  IL_0374: callvirt 0x0A00028C  // ::Add
  IL_0379: pop
  IL_037A: ldloc.1
  IL_037B: ldfld 0x0400009F  // RuinaModStudio.Views.FeatureWindow::Temporary
  IL_0380: ldloc.s 8
  IL_0382: callvirt 0x060012D9  // RuinaModStudio.Services.Feature::get_Id
  IL_0387: callvirt 0x0A000289  // ::Remove
  IL_038C: pop
  IL_038D: ldloc.1
  IL_038E: ldfld 0x0400009E  // RuinaModStudio.Views.FeatureWindow::Hidden
  IL_0393: ldloc.s 8
  IL_0395: callvirt 0x060012D9  // RuinaModStudio.Services.Feature::get_Id
  IL_039A: callvirt 0x0A000289  // ::Remove
  IL_039F: pop
  IL_03A0: ldloc.1
  IL_03A1: ldfld 0x04000099  // RuinaModStudio.Views.FeatureWindow::_checks
  IL_03A6: ldloc.s 8
  IL_03A8: callvirt 0x0A000294  // ::get_Item
  IL_03AD: ldc.i4.1
  IL_03AE: newobj 0x0A000250  // ::.ctor
  IL_03B3: callvirt 0x0A000251  // Avalonia.Controls.Primitives.ToggleButton::set_IsChecked
  IL_03B8: ldloc.s 7
  IL_03BA: callvirt 0x0A00005D  // System.Collections.IEnumerator::MoveNext
  IL_03BF: brtrue.s IL_0344
  IL_03C1: leave.s IL_03D3
  IL_03C3: ldloc.0
  IL_03C4: ldc.i4.0
  IL_03C5: bge.s IL_03D2
  IL_03C7: ldloc.s 7
  IL_03C9: brfalse.s IL_03D2
  IL_03CB: ldloc.s 7
  IL_03CD: callvirt 0x0A00005F  // System.IDisposable::Dispose
  IL_03D2: endfinally
  IL_03D3: ldloc.1
  IL_03D4: ldc.i4.0
  IL_03D5: stfld 0x0400009B  // RuinaModStudio.Views.FeatureWindow::_applying
  IL_03DA: ldloc.1
  IL_03DB: ldfld 0x040000A3  // RuinaModStudio.Views.FeatureWindow::Profiles
  IL_03E0: ldstr 0x70002468  // "自定义"
  IL_03E5: callvirt 0x0A00025C  // Avalonia.Controls.Primitives.SelectingItemsControl::set_SelectedItem
  IL_03EA: ldloc.1
  IL_03EB: call 0x06000168  // RuinaModStudio.Views.FeatureWindow::Refresh
  IL_03F0: leave.s IL_0419
  IL_03F2: stloc.s 9
  IL_03F4: ldarg.0
  IL_03F5: ldc.i4.s -2
  IL_03F7: stfld 0x040000C6  // <ExplainDependency>d__15::<>1__state
  IL_03FC: ldarg.0
  IL_03FD: ldnull
  IL_03FE: stfld 0x040000CA  // <ExplainDependency>d__15::<>8__1
  IL_0403: ldarg.0
  IL_0404: ldnull
  IL_0405: stfld 0x040000CB  // <ExplainDependency>d__15::<dependencies>5__2
  IL_040A: ldarg.0
  IL_040B: ldflda 0x040000C7  // <ExplainDependency>d__15::<>t__builder
  IL_0410: ldloc.s 9
  IL_0412: call 0x0A000295  // System.Runtime.CompilerServices.AsyncTaskMethodBuilder::SetException
  IL_0417: leave.s IL_043A
  IL_0419: ldarg.0
  IL_041A: ldc.i4.s -2
  IL_041C: stfld 0x040000C6  // <ExplainDependency>d__15::<>1__state
  IL_0421: ldarg.0
  IL_0422: ldnull
  IL_0423: stfld 0x040000CA  // <ExplainDependency>d__15::<>8__1
  IL_0428: ldarg.0
  IL_0429: ldnull
  IL_042A: stfld 0x040000CB  // <ExplainDependency>d__15::<dependencies>5__2
  IL_042F: ldarg.0
  IL_0430: ldflda 0x040000C7  // <ExplainDependency>d__15::<>t__builder
  IL_0435: call 0x0A000296  // System.Runtime.CompilerServices.AsyncTaskMethodBuilder::SetResult
  IL_043A: ret
.eh.fat 2 834 129 963 16 0
.eh.fat 0 14 996 1010 39 16777305
.end

.method 0x0600019D <ExplainDependency>d__15::SetStateMachine
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldflda 0x040000C7  // <ExplainDependency>d__15::<>t__builder
  IL_0006: ldarg.1
  IL_0007: call 0x0A000297  // System.Runtime.CompilerServices.AsyncTaskMethodBuilder::SetStateMachine
  IL_000C: ret
.end
