
.method 0x0600014D RuinaModStudio.Views.EffectPresetWindow::.ctor
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldnull
  IL_0002: call 0x0600014E  // RuinaModStudio.Views.EffectPresetWindow::.ctor
  IL_0007: ret
.end

.method 0x0600014E RuinaModStudio.Views.EffectPresetWindow::.ctor
.header 0x3013 3 0x1100003a
  IL_0000: ldarg.0
  IL_0001: newobj 0x0A000220  // ::.ctor
  IL_0006: stfld 0x04000084  // RuinaModStudio.Views.EffectPresetWindow::_visible
  IL_000B: ldarg.0
  IL_000C: call 0x0A000101  // Avalonia.Controls.Window::.ctor
  IL_0011: ldarg.0
  IL_0012: ldc.i4.1
  IL_0013: call 0x06000156  // RuinaModStudio.Views.EffectPresetWindow::InitializeComponent
  IL_0018: ldarg.0
  IL_0019: ldarg.1
  IL_001A: stfld 0x04000083  // RuinaModStudio.Views.EffectPresetWindow::_initialCategory
  IL_001F: ldarg.0
  IL_0020: ldfld 0x04000087  // RuinaModStudio.Views.EffectPresetWindow::CategoryBox
  IL_0025: stloc.0
  IL_0026: ldarg.1
  IL_0027: ldstr 0x70001F99  // "dice"
  IL_002C: call 0x0A000062  // System.String::op_Equality
  IL_0031: brtrue.s IL_0042
  IL_0033: ldarg.1
  IL_0034: ldstr 0x70002133  // "passive"
  IL_0039: call 0x0A000062  // System.String::op_Equality
  IL_003E: brtrue.s IL_0046
  IL_0040: br.s IL_004A
  IL_0042: ldc.i4.1
  IL_0043: stloc.1
  IL_0044: br.s IL_004C
  IL_0046: ldc.i4.2
  IL_0047: stloc.1
  IL_0048: br.s IL_004C
  IL_004A: ldc.i4.0
  IL_004B: stloc.1
  IL_004C: ldloc.0
  IL_004D: ldloc.1
  IL_004E: callvirt 0x0A000187  // Avalonia.Controls.Primitives.SelectingItemsControl::set_SelectedIndex
  IL_0053: ldarg.0
  IL_0054: ldarg.0
  IL_0055: ldftn 0x06000157  // RuinaModStudio.Views.EffectPresetWindow::<.ctor>b__5_0
  IL_005B: newobj 0x0A000157  // ::.ctor
  IL_0060: call 0x0A000221  // Avalonia.Controls.Control::add_Loaded
  IL_0065: ret
.end

.method 0x0600014F RuinaModStudio.Views.EffectPresetWindow::Refresh
.header 0x3013 4 0x1100003b
  IL_0000: newobj 0x0600015D  // <>c__DisplayClass6_0::.ctor
  IL_0005: stloc.0
  IL_0006: ldarg.0
  IL_0007: ldfld 0x04000086  // RuinaModStudio.Views.EffectPresetWindow::_loaded
  IL_000C: brfalse.s IL_0026
  IL_000E: ldarg.0
  IL_000F: ldfld 0x04000088  // RuinaModStudio.Views.EffectPresetWindow::SearchBox
  IL_0014: brfalse.s IL_0026
  IL_0016: ldarg.0
  IL_0017: ldfld 0x0400008A  // RuinaModStudio.Views.EffectPresetWindow::PresetBox
  IL_001C: brfalse.s IL_0026
  IL_001E: ldarg.0
  IL_001F: ldfld 0x04000087  // RuinaModStudio.Views.EffectPresetWindow::CategoryBox
  IL_0024: brtrue.s IL_0027
  IL_0026: ret
  IL_0027: ldloc.0
  IL_0028: ldarg.0
  IL_0029: ldfld 0x04000088  // RuinaModStudio.Views.EffectPresetWindow::SearchBox
  IL_002E: callvirt 0x0A000107  // Avalonia.Controls.TextBox::get_Text
  IL_0033: dup
  IL_0034: brtrue.s IL_003A
  IL_0036: pop
  IL_0037: ldnull
  IL_0038: br.s IL_003F
  IL_003A: call 0x0A000108  // System.String::Trim
  IL_003F: dup
  IL_0040: brtrue.s IL_0048
  IL_0042: pop
  IL_0043: ldstr 0x700012C1  // ""
  IL_0048: stfld 0x04000094  // <>c__DisplayClass6_0::q
  IL_004D: ldarg.0
  IL_004E: ldfld 0x04000087  // RuinaModStudio.Views.EffectPresetWindow::CategoryBox
  IL_0053: callvirt 0x0A000191  // Avalonia.Controls.Primitives.SelectingItemsControl::get_SelectedIndex
  IL_0058: stloc.2
  IL_0059: ldloc.2
  IL_005A: switch IL_006D,IL_0075,IL_007D
  IL_006B: br.s IL_0085
  IL_006D: ldstr 0x70002143  // "page"
  IL_0072: stloc.1
  IL_0073: br.s IL_008B
  IL_0075: ldstr 0x70001F99  // "dice"
  IL_007A: stloc.1
  IL_007B: br.s IL_008B
  IL_007D: ldstr 0x70002133  // "passive"
  IL_0082: stloc.1
  IL_0083: br.s IL_008B
  IL_0085: ldstr 0x700012C1  // ""
  IL_008A: stloc.1
  IL_008B: ldloc.0
  IL_008C: ldloc.1
  IL_008D: stfld 0x04000093  // <>c__DisplayClass6_0::category
  IL_0092: ldarg.0
  IL_0093: call 0x06001299  // RuinaModStudio.Services.EffectPresetService::get_All
  IL_0098: ldloc.0
  IL_0099: ldftn 0x0600015E  // <>c__DisplayClass6_0::<Refresh>b__0
  IL_009F: newobj 0x0A000222  // ::.ctor
  IL_00A4: call 0x2B000033  // System.Linq.Enumerable::Where
  IL_00A9: ldloc.0
  IL_00AA: ldftn 0x0600015F  // <>c__DisplayClass6_0::<Refresh>b__1
  IL_00B0: newobj 0x0A000222  // ::.ctor
  IL_00B5: call 0x2B000033  // System.Linq.Enumerable::Where
  IL_00BA: call 0x2B000034  // System.Linq.Enumerable::ToList
  IL_00BF: stfld 0x04000084  // RuinaModStudio.Views.EffectPresetWindow::_visible
  IL_00C4: ldarg.0
  IL_00C5: ldfld 0x0400008A  // RuinaModStudio.Views.EffectPresetWindow::PresetBox
  IL_00CA: ldarg.0
  IL_00CB: ldfld 0x04000084  // RuinaModStudio.Views.EffectPresetWindow::_visible
  IL_00D0: ldsfld 0x04000092  // <>c::<>9__6_2
  IL_00D5: dup
  IL_00D6: brtrue.s IL_00EF
  IL_00D8: pop
  IL_00D9: ldsfld 0x04000091  // <>c::<>9
  IL_00DE: ldftn 0x0600015C  // <>c::<Refresh>b__6_2
  IL_00E4: newobj 0x0A000224  // ::.ctor
  IL_00E9: dup
  IL_00EA: stsfld 0x04000092  // <>c::<>9__6_2
  IL_00EF: call 0x2B000035  // System.Linq.Enumerable::Select
  IL_00F4: call 0x2B000036  // System.Linq.Enumerable::ToList
  IL_00F9: callvirt 0x0A000186  // Avalonia.Controls.ItemsControl::set_ItemsSource
  IL_00FE: ret
.end

.method 0x06000150 RuinaModStudio.Views.EffectPresetWindow::CategoryBox_SelectionChanged
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x0600014F  // RuinaModStudio.Views.EffectPresetWindow::Refresh
  IL_0006: ret
.end

.method 0x06000152 RuinaModStudio.Views.EffectPresetWindow::ReloadButton_Click
.header 0x2 8 0x0
  IL_0000: call 0x0600129C  // RuinaModStudio.Services.EffectPresetService::Reload
  IL_0005: ldarg.0
  IL_0006: call 0x0600014F  // RuinaModStudio.Views.EffectPresetWindow::Refresh
  IL_000B: ret
.end

.method 0x06000153 RuinaModStudio.Views.EffectPresetWindow::PresetBox_SelectionChanged
.header 0x3013 4 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x0400008A  // RuinaModStudio.Views.EffectPresetWindow::PresetBox
  IL_0006: callvirt 0x0A000191  // Avalonia.Controls.Primitives.SelectingItemsControl::get_SelectedIndex
  IL_000B: ldc.i4.0
  IL_000C: blt.s IL_0026
  IL_000E: ldarg.0
  IL_000F: ldfld 0x0400008A  // RuinaModStudio.Views.EffectPresetWindow::PresetBox
  IL_0014: callvirt 0x0A000191  // Avalonia.Controls.Primitives.SelectingItemsControl::get_SelectedIndex
  IL_0019: ldarg.0
  IL_001A: ldfld 0x04000084  // RuinaModStudio.Views.EffectPresetWindow::_visible
  IL_001F: callvirt 0x0A000225  // ::get_Count
  IL_0024: blt.s IL_0027
  IL_0026: ret
  IL_0027: ldarg.0
  IL_0028: ldarg.0
  IL_0029: ldfld 0x04000084  // RuinaModStudio.Views.EffectPresetWindow::_visible
  IL_002E: ldarg.0
  IL_002F: ldfld 0x0400008A  // RuinaModStudio.Views.EffectPresetWindow::PresetBox
  IL_0034: callvirt 0x0A000191  // Avalonia.Controls.Primitives.SelectingItemsControl::get_SelectedIndex
  IL_0039: callvirt 0x0A000226  // ::get_Item
  IL_003E: stfld 0x04000085  // RuinaModStudio.Views.EffectPresetWindow::_selected
  IL_0043: ldarg.0
  IL_0044: ldfld 0x0400008B  // RuinaModStudio.Views.EffectPresetWindow::DetailName
  IL_0049: ldarg.0
  IL_004A: ldfld 0x04000085  // RuinaModStudio.Views.EffectPresetWindow::_selected
  IL_004F: callvirt 0x06001A6D  // RuinaModStudio.Models.EffectPreset::get_Name
  IL_0054: callvirt 0x0A00010C  // Avalonia.Controls.TextBlock::set_Text
  IL_0059: ldarg.0
  IL_005A: ldfld 0x0400008C  // RuinaModStudio.Views.EffectPresetWindow::DetailCategory
  IL_005F: ldarg.0
  IL_0060: ldfld 0x04000085  // RuinaModStudio.Views.EffectPresetWindow::_selected
  IL_0065: callvirt 0x06001A6B  // RuinaModStudio.Models.EffectPreset::get_Category
  IL_006A: call 0x06001298  // RuinaModStudio.Services.EffectPresetService::CategoryName
  IL_006F: callvirt 0x0A00010C  // Avalonia.Controls.TextBlock::set_Text
  IL_0074: ldarg.0
  IL_0075: ldfld 0x0400008D  // RuinaModStudio.Views.EffectPresetWindow::DetailDescription
  IL_007A: ldarg.0
  IL_007B: ldfld 0x04000085  // RuinaModStudio.Views.EffectPresetWindow::_selected
  IL_0080: callvirt 0x06001A6F  // RuinaModStudio.Models.EffectPreset::get_Description
  IL_0085: callvirt 0x0A00010C  // Avalonia.Controls.TextBlock::set_Text
  IL_008A: ldarg.0
  IL_008B: ldfld 0x0400008E  // RuinaModStudio.Views.EffectPresetWindow::DetailScript
  IL_0090: ldarg.0
  IL_0091: ldfld 0x04000085  // RuinaModStudio.Views.EffectPresetWindow::_selected
  IL_0096: callvirt 0x06001A71  // RuinaModStudio.Models.EffectPreset::get_Script
  IL_009B: callvirt 0x0A000106  // Avalonia.Controls.TextBox::set_Text
  IL_00A0: ldarg.0
  IL_00A1: ldfld 0x0400008F  // RuinaModStudio.Views.EffectPresetWindow::DetailSource
  IL_00A6: ldstr 0x7000214D  // "来源："
  IL_00AB: ldarg.0
  IL_00AC: ldfld 0x04000085  // RuinaModStudio.Views.EffectPresetWindow::_selected
  IL_00B1: callvirt 0x06001A73  // RuinaModStudio.Models.EffectPreset::get_Source
  IL_00B6: ldstr 0x70002155  // "。脚本名可直接写入 CardInfo.xml / PassiveList.xml 的 Script 字段；描述需同步写入本地化文件。"
  IL_00BB: call 0x0A00016E  // System.String::Concat
  IL_00C0: callvirt 0x0A00010C  // Avalonia.Controls.TextBlock::set_Text
  IL_00C5: ret
.end

.method 0x06000154 RuinaModStudio.Views.EffectPresetWindow::Apply_Click
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.0
  IL_0002: ldfld 0x04000085  // RuinaModStudio.Views.EffectPresetWindow::_selected
  IL_0007: call 0x0A000160  // Avalonia.Controls.Window::Close
  IL_000C: ret
.end

.method 0x06000155 RuinaModStudio.Views.EffectPresetWindow::Copy_Click
.header 0x3013 2 0x1100003c
  IL_0000: ldloca.s 0
  IL_0002: call 0x0A00010F  // System.Runtime.CompilerServices.AsyncVoidMethodBuilder::Create
  IL_0007: stfld 0x04000096  // <Copy_Click>d__12::<>t__builder
  IL_000C: ldloca.s 0
  IL_000E: ldarg.0
  IL_000F: stfld 0x04000097  // <Copy_Click>d__12::<>4__this
  IL_0014: ldloca.s 0
  IL_0016: ldc.i4.m1
  IL_0017: stfld 0x04000095  // <Copy_Click>d__12::<>1__state
  IL_001C: ldloca.s 0
  IL_001E: ldflda 0x04000096  // <Copy_Click>d__12::<>t__builder
  IL_0023: ldloca.s 0
  IL_0025: call 0x2B000037  // System.Runtime.CompilerServices.AsyncVoidMethodBuilder::Start
  IL_002A: ret
.end

.method 0x06000156 RuinaModStudio.Views.EffectPresetWindow::InitializeComponent
.header 0x3013 3 0x11000018
  IL_0000: ldarg.1
  IL_0001: brfalse.s IL_0009
  IL_0003: ldarg.0
  IL_0004: call 0x06000159  // RuinaModStudio.Views.EffectPresetWindow::!XamlIlPopulateTrampoline
  IL_0009: ldarg.0
  IL_000A: call 0x0A000112  // Avalonia.Controls.NameScopeExtensions::FindNameScope
  IL_000F: stloc.0
  IL_0010: ldarg.0
  IL_0011: ldloc.0
  IL_0012: brtrue.s IL_0017
  IL_0014: ldnull
  IL_0015: br.s IL_0022
  IL_0017: ldloc.0
  IL_0018: ldstr 0x700021DC  // "CategoryBox"
  IL_001D: call 0x2B000021  // Avalonia.Controls.NameScopeExtensions::Find
  IL_0022: stfld 0x04000087  // RuinaModStudio.Views.EffectPresetWindow::CategoryBox
  IL_0027: ldarg.0
  IL_0028: ldloc.0
  IL_0029: brtrue.s IL_002E
  IL_002B: ldnull
  IL_002C: br.s IL_0039
  IL_002E: ldloc.0
  IL_002F: ldstr 0x700021F4  // "SearchBox"
  IL_0034: call 0x2B000012  // Avalonia.Controls.NameScopeExtensions::Find
  IL_0039: stfld 0x04000088  // RuinaModStudio.Views.EffectPresetWindow::SearchBox
  IL_003E: ldarg.0
  IL_003F: ldloc.0
  IL_0040: brtrue.s IL_0045
  IL_0042: ldnull
  IL_0043: br.s IL_0050
  IL_0045: ldloc.0
  IL_0046: ldstr 0x70002208  // "ReloadButton"
  IL_004B: call 0x2B000016  // Avalonia.Controls.NameScopeExtensions::Find
  IL_0050: stfld 0x04000089  // RuinaModStudio.Views.EffectPresetWindow::ReloadButton
  IL_0055: ldarg.0
  IL_0056: ldloc.0
  IL_0057: brtrue.s IL_005C
  IL_0059: ldnull
  IL_005A: br.s IL_0067
  IL_005C: ldloc.0
  IL_005D: ldstr 0x70002222  // "PresetBox"
  IL_0062: call 0x2B000022  // Avalonia.Controls.NameScopeExtensions::Find
  IL_0067: stfld 0x0400008A  // RuinaModStudio.Views.EffectPresetWindow::PresetBox
  IL_006C: ldarg.0
  IL_006D: ldloc.0
  IL_006E: brtrue.s IL_0073
  IL_0070: ldnull
  IL_0071: br.s IL_007E
  IL_0073: ldloc.0
  IL_0074: ldstr 0x70002236  // "DetailName"
  IL_0079: call 0x2B000015  // Avalonia.Controls.NameScopeExtensions::Find
  IL_007E: stfld 0x0400008B  // RuinaModStudio.Views.EffectPresetWindow::DetailName
  IL_0083: ldarg.0
  IL_0084: ldloc.0
  IL_0085: brtrue.s IL_008A
  IL_0087: ldnull
  IL_0088: br.s IL_0095
  IL_008A: ldloc.0
  IL_008B: ldstr 0x7000224C  // "DetailCategory"
  IL_0090: call 0x2B000015  // Avalonia.Controls.NameScopeExtensions::Find
  IL_0095: stfld 0x0400008C  // RuinaModStudio.Views.EffectPresetWindow::DetailCategory
  IL_009A: ldarg.0
  IL_009B: ldloc.0
  IL_009C: brtrue.s IL_00A1
  IL_009E: ldnull
  IL_009F: br.s IL_00AC
  IL_00A1: ldloc.0
  IL_00A2: ldstr 0x7000226A  // "DetailDescription"
  IL_00A7: call 0x2B000015  // Avalonia.Controls.NameScopeExtensions::Find
  IL_00AC: stfld 0x0400008D  // RuinaModStudio.Views.EffectPresetWindow::DetailDescription
  IL_00B1: ldarg.0
  IL_00B2: ldloc.0
  IL_00B3: brtrue.s IL_00B8
  IL_00B5: ldnull
  IL_00B6: br.s IL_00C3
  IL_00B8: ldloc.0
  IL_00B9: ldstr 0x7000228E  // "DetailScript"
  IL_00BE: call 0x2B000012  // Avalonia.Controls.NameScopeExtensions::Find
  IL_00C3: stfld 0x0400008E  // RuinaModStudio.Views.EffectPresetWindow::DetailScript
  IL_00C8: ldarg.0
  IL_00C9: ldloc.0
  IL_00CA: brtrue.s IL_00CF
  IL_00CC: ldnull
  IL_00CD: br.s IL_00DA
  IL_00CF: ldloc.0
  IL_00D0: ldstr 0x700022A8  // "DetailSource"
  IL_00D5: call 0x2B000015  // Avalonia.Controls.NameScopeExtensions::Find
  IL_00DA: stfld 0x0400008F  // RuinaModStudio.Views.EffectPresetWindow::DetailSource
  IL_00DF: ret
.end

.method 0x06000157 RuinaModStudio.Views.EffectPresetWindow::<.ctor>b__5_0
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldc.i4.1
  IL_0002: stfld 0x04000086  // RuinaModStudio.Views.EffectPresetWindow::_loaded
  IL_0007: ldarg.0
  IL_0008: call 0x0600014F  // RuinaModStudio.Views.EffectPresetWindow::Refresh
  IL_000D: ret
.end

.method 0x06000158 RuinaModStudio.Views.EffectPresetWindow::!XamlIlPopulate
.header 0x3013 14 0x1100003d
  IL_0000: ldarg.0
  IL_0001: ldc.i4.1
  IL_0002: newarr 0x01000001  // System.Object
  IL_0007: dup
  IL_0008: ldc.i4.0
  IL_0009: ldsfld 0x0400171D  // NamespaceInfo:/Views/EffectPresetWindow.axaml::Singleton
  IL_000E: castclass 0x01000001  // System.Object
  IL_0013: stelem.ref
  IL_0014: ldstr 0x700022C2  // "avares://RuinaModStudio/Views/EffectPresetWindow.axaml"
  IL_0019: newobj 0x0A000227  // ::.ctor
  IL_001E: stloc.0
  IL_001F: ldloc.0
  IL_0020: ldarg.1
  IL_0021: stfld 0x0A000228  // ::RootObject
  IL_0026: ldloc.0
  IL_0027: ldarg.1
  IL_0028: stfld 0x0A000229  // ::IntermediateRoot
  IL_002D: ldarg.1
  IL_002E: dup
  IL_002F: dup
  IL_0030: dup
  IL_0031: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_0036: stloc.1
  IL_0037: ldloc.0
  IL_0038: ldloc.1
  IL_0039: callvirt 0x0A00022A  // ::PushParent
  IL_003E: ldloc.1
  IL_003F: dup
  IL_0040: ldstr 0x70002330  // "官方效果预设库"
  IL_0045: callvirt 0x0A00011C  // Avalonia.Controls.Window::set_Title
  IL_004A: dup
  IL_004B: ldc.r8 0x1.b800000000000p+9
  IL_0054: callvirt 0x0A00011D  // Avalonia.Layout.Layoutable::set_Width
  IL_0059: dup
  IL_005A: ldc.r8 0x1.3600000000000p+9
  IL_0063: callvirt 0x0A00011E  // Avalonia.Layout.Layoutable::set_Height
  IL_0068: dup
  IL_0069: ldc.r8 0x1.5400000000000p+9
  IL_0072: callvirt 0x0A00011F  // Avalonia.Layout.Layoutable::set_MinWidth
  IL_0077: dup
  IL_0078: ldc.r8 0x1.a400000000000p+8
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
  IL_009F: stfld 0x0A00022B  // ::ProvideTargetProperty
  IL_00A4: callvirt 0x0A00008B  // Avalonia.Markup.Xaml.MarkupExtensions.DynamicResourceExtension::ProvideValue
  IL_00A9: ldloc.0
  IL_00AA: ldnull
  IL_00AB: stfld 0x0A00022B  // ::ProvideTargetProperty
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
  IL_00D6: callvirt 0x0A00022A  // ::PushParent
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
  IL_0112: ldc.i4.3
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
  IL_0166: callvirt 0x0A00012C  // Avalonia.Controls.Grid::set_RowDefinitions
  IL_016B: dup
  IL_016C: ldc.r8 0x1.4000000000000p+3
  IL_0175: callvirt 0x0A00012D  // Avalonia.Controls.Grid::set_RowSpacing
  IL_017A: dup
  IL_017B: dup
  IL_017C: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_0181: newobj 0x0A000132  // Avalonia.Controls.TextBlock::.ctor
  IL_0186: dup
  IL_0187: stloc.s 4
  IL_0189: dup
  IL_018A: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_018F: callvirt 0x0A000130  // ::Add
  IL_0194: pop
  IL_0195: ldloc.s 4
  IL_0197: dup
  IL_0198: dup
  IL_0199: ldstr 0x70002340  // "效果预设库  ·  官方风格"
  IL_019E: callvirt 0x0A00010C  // Avalonia.Controls.TextBlock::set_Text
  IL_01A3: dup
  IL_01A4: ldc.r8 0x1.1000000000000p+4
  IL_01AD: callvirt 0x0A000133  // Avalonia.Controls.TextBlock::set_FontSize
  IL_01B2: ldc.i4 600
  IL_01B7: callvirt 0x0A000134  // Avalonia.Controls.TextBlock::set_FontWeight
  IL_01BC: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_01C1: dup
  IL_01C2: dup
  IL_01C3: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_01C8: newobj 0x0A000124  // Avalonia.Controls.Grid::.ctor
  IL_01CD: dup
  IL_01CE: stloc.s 5
  IL_01D0: dup
  IL_01D1: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_01D6: callvirt 0x0A000130  // ::Add
  IL_01DB: pop
  IL_01DC: ldloc.s 5
  IL_01DE: dup
  IL_01DF: dup
  IL_01E0: ldc.i4.1
  IL_01E1: call 0x0A00013A  // Avalonia.Controls.Grid::SetRow
  IL_01E6: dup
  IL_01E7: newobj 0x0A000140  // Avalonia.Controls.ColumnDefinitions::.ctor
  IL_01EC: dup
  IL_01ED: ldc.i4.3
  IL_01EE: callvirt 0x0A000141  // ::set_Capacity
  IL_01F3: dup
  IL_01F4: ldc.r8 0x1.5400000000000p+7
  IL_01FD: ldc.i4.1
  IL_01FE: newobj 0x0A000129  // Avalonia.Controls.GridLength::.ctor
  IL_0203: newobj 0x0A000142  // Avalonia.Controls.ColumnDefinition::.ctor
  IL_0208: callvirt 0x0A000143  // ::Add
  IL_020D: dup
  IL_020E: ldc.r8 0x1.0000000000000p+0
  IL_0217: ldc.i4.2
  IL_0218: newobj 0x0A000129  // Avalonia.Controls.GridLength::.ctor
  IL_021D: newobj 0x0A000142  // Avalonia.Controls.ColumnDefinition::.ctor
  IL_0222: callvirt 0x0A000143  // ::Add
  IL_0227: dup
  IL_0228: ldc.r8 0x1.b800000000000p+6
  IL_0231: ldc.i4.1
  IL_0232: newobj 0x0A000129  // Avalonia.Controls.GridLength::.ctor
  IL_0237: newobj 0x0A000142  // Avalonia.Controls.ColumnDefinition::.ctor
  IL_023C: callvirt 0x0A000143  // ::Add
  IL_0241: callvirt 0x0A000144  // Avalonia.Controls.Grid::set_ColumnDefinitions
  IL_0246: dup
  IL_0247: ldc.r8 0x1.0000000000000p+3
  IL_0250: callvirt 0x0A000145  // Avalonia.Controls.Grid::set_ColumnSpacing
  IL_0255: dup
  IL_0256: dup
  IL_0257: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_025C: newobj 0x0A0001C1  // Avalonia.Controls.ComboBox::.ctor
  IL_0261: dup
  IL_0262: stloc.s 6
  IL_0264: dup
  IL_0265: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_026A: callvirt 0x0A000130  // ::Add
  IL_026F: pop
  IL_0270: ldloc.s 6
  IL_0272: dup
  IL_0273: dup
  IL_0274: dup
  IL_0275: ldstr 0x700021DC  // "CategoryBox"
  IL_027A: callvirt 0x0A00013C  // Avalonia.StyledElement::set_Name
  IL_027F: stloc.s 7
  IL_0281: ldloc.0
  IL_0282: ldfld 0x0A00022C  // ::AvaloniaNameScope
  IL_0287: ldstr 0x700021DC  // "CategoryBox"
  IL_028C: ldloc.s 7
  IL_028E: callvirt 0x0A00013E  // Avalonia.Controls.INameScope::Register
  IL_0293: dup
  IL_0294: ldc.i4.0
  IL_0295: callvirt 0x0A000187  // Avalonia.Controls.Primitives.SelectingItemsControl::set_SelectedIndex
  IL_029A: dup
  IL_029B: ldloc.s 8
  IL_029D: ldfld 0x0A0001C3  // Avalonia.Controls.Primitives.SelectingItemsControl::SelectionChangedEvent
  IL_02A2: ldloc.0
  IL_02A3: ldfld 0x0A000228  // ::RootObject
  IL_02A8: ldftn 0x06000150  // RuinaModStudio.Views.EffectPresetWindow::CategoryBox_SelectionChanged
  IL_02AE: newobj 0x0A0001C4  // ::.ctor
  IL_02B3: ldc.i4.5
  IL_02B4: ldc.i4.0
  IL_02B5: callvirt 0x2B000025  // Avalonia.Interactivity.Interactive::AddHandler
  IL_02BA: dup
  IL_02BB: dup
  IL_02BC: callvirt 0x0A0001A2  // Avalonia.Controls.ItemsControl::get_Items
  IL_02C1: newobj 0x0A00022D  // Avalonia.Controls.ComboBoxItem::.ctor
  IL_02C6: dup
  IL_02C7: stloc.s 9
  IL_02C9: dup
  IL_02CA: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_02CF: callvirt 0x0A0001A4  // Avalonia.Controls.ItemCollection::Add
  IL_02D4: pop
  IL_02D5: pop
  IL_02D6: ldloc.s 9
  IL_02D8: dup
  IL_02D9: ldstr 0x7000235E  // "书页使用时效果"
  IL_02DE: callvirt 0x0A000125  // Avalonia.Controls.ContentControl::set_Content
  IL_02E3: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_02E8: dup
  IL_02E9: dup
  IL_02EA: callvirt 0x0A0001A2  // Avalonia.Controls.ItemsControl::get_Items
  IL_02EF: newobj 0x0A00022D  // Avalonia.Controls.ComboBoxItem::.ctor
  IL_02F4: dup
  IL_02F5: stloc.s 10
  IL_02F7: dup
  IL_02F8: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_02FD: callvirt 0x0A0001A4  // Avalonia.Controls.ItemCollection::Add
  IL_0302: pop
  IL_0303: pop
  IL_0304: ldloc.s 10
  IL_0306: dup
  IL_0307: ldstr 0x7000236E  // "骰子效果"
  IL_030C: callvirt 0x0A000125  // Avalonia.Controls.ContentControl::set_Content
  IL_0311: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_0316: dup
  IL_0317: dup
  IL_0318: callvirt 0x0A0001A2  // Avalonia.Controls.ItemsControl::get_Items
  IL_031D: newobj 0x0A00022D  // Avalonia.Controls.ComboBoxItem::.ctor
  IL_0322: dup
  IL_0323: stloc.s 11
  IL_0325: dup
  IL_0326: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_032B: callvirt 0x0A0001A4  // Avalonia.Controls.ItemCollection::Add
  IL_0330: pop
  IL_0331: pop
  IL_0332: ldloc.s 11
  IL_0334: dup
  IL_0335: ldstr 0x70002378  // "被动能力"
  IL_033A: callvirt 0x0A000125  // Avalonia.Controls.ContentControl::set_Content
  IL_033F: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_0344: dup
  IL_0345: callvirt 0x0A0001A2  // Avalonia.Controls.ItemsControl::get_Items
  IL_034A: newobj 0x0A00022D  // Avalonia.Controls.ComboBoxItem::.ctor
  IL_034F: dup
  IL_0350: stloc.s 12
  IL_0352: dup
  IL_0353: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_0358: callvirt 0x0A0001A4  // Avalonia.Controls.ItemCollection::Add
  IL_035D: pop
  IL_035E: pop
  IL_035F: ldloc.s 12
  IL_0361: dup
  IL_0362: ldstr 0x70002382  // "全部"
  IL_0367: callvirt 0x0A000125  // Avalonia.Controls.ContentControl::set_Content
  IL_036C: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_0371: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_0376: dup
  IL_0377: dup
  IL_0378: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_037D: newobj 0x0A00013B  // Avalonia.Controls.TextBox::.ctor
  IL_0382: dup
  IL_0383: stloc.s 13
  IL_0385: dup
  IL_0386: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_038B: callvirt 0x0A000130  // ::Add
  IL_0390: pop
  IL_0391: ldloc.s 13
  IL_0393: dup
  IL_0394: dup
  IL_0395: dup
  IL_0396: ldstr 0x700021F4  // "SearchBox"
  IL_039B: callvirt 0x0A00013C  // Avalonia.StyledElement::set_Name
  IL_03A0: stloc.s 7
  IL_03A2: ldloc.0
  IL_03A3: ldfld 0x0A00022C  // ::AvaloniaNameScope
  IL_03A8: ldstr 0x700021F4  // "SearchBox"
  IL_03AD: ldloc.s 7
  IL_03AF: callvirt 0x0A00013E  // Avalonia.Controls.INameScope::Register
  IL_03B4: dup
  IL_03B5: ldc.i4.1
  IL_03B6: call 0x0A000146  // Avalonia.Controls.Grid::SetColumn
  IL_03BB: dup
  IL_03BC: ldc.i4.2
  IL_03BD: callvirt 0x0A00022E  // Avalonia.Controls.TextBox::set_VerticalContentAlignment
  IL_03C2: dup
  IL_03C3: ldstr 0x70002388  // "搜索名称 / 说明 / 脚本类名"
  IL_03C8: callvirt 0x0A00013F  // Avalonia.Controls.TextBox::set_PlaceholderText
  IL_03CD: ldloc.s 14
  IL_03CF: ldfld 0x0A00022F  // Avalonia.Controls.TextBox::TextChangedEvent
  IL_03D4: ldloc.0
  IL_03D5: ldfld 0x0A000228  // ::RootObject
  IL_03DA: ldftn 0x06000151  // RuinaModStudio.Views.EffectPresetWindow::SearchBox_TextChanged
  IL_03E0: newobj 0x0A000102  // ::.ctor
  IL_03E5: ldc.i4.5
  IL_03E6: ldc.i4.0
  IL_03E7: callvirt 0x2B000038  // Avalonia.Interactivity.Interactive::AddHandler
  IL_03EC: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_03F1: dup
  IL_03F2: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_03F7: newobj 0x0A000154  // Avalonia.Controls.Button::.ctor
  IL_03FC: dup
  IL_03FD: stloc.s 15
  IL_03FF: dup
  IL_0400: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_0405: callvirt 0x0A000130  // ::Add
  IL_040A: pop
  IL_040B: ldloc.s 15
  IL_040D: dup
  IL_040E: dup
  IL_040F: dup
  IL_0410: ldstr 0x70002208  // "ReloadButton"
  IL_0415: callvirt 0x0A00013C  // Avalonia.StyledElement::set_Name
  IL_041A: stloc.s 7
  IL_041C: ldloc.0
  IL_041D: ldfld 0x0A00022C  // ::AvaloniaNameScope
  IL_0422: ldstr 0x70002208  // "ReloadButton"
  IL_0427: ldloc.s 7
  IL_0429: callvirt 0x0A00013E  // Avalonia.Controls.INameScope::Register
  IL_042E: dup
  IL_042F: ldc.i4.2
  IL_0430: call 0x0A000146  // Avalonia.Controls.Grid::SetColumn
  IL_0435: dup
  IL_0436: ldstr 0x700023AA  // "重新载入"
  IL_043B: callvirt 0x0A000125  // Avalonia.Controls.ContentControl::set_Content
  IL_0440: ldloc.s 16
  IL_0442: ldfld 0x0A000156  // Avalonia.Controls.Button::ClickEvent
  IL_0447: ldloc.0
  IL_0448: ldfld 0x0A000228  // ::RootObject
  IL_044D: ldftn 0x06000152  // RuinaModStudio.Views.EffectPresetWindow::ReloadButton_Click
  IL_0453: newobj 0x0A000157  // ::.ctor
  IL_0458: ldc.i4.5
  IL_0459: ldc.i4.0
  IL_045A: callvirt 0x0A000158  // Avalonia.Interactivity.Interactive::AddHandler
  IL_045F: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_0464: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_0469: dup
  IL_046A: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_046F: newobj 0x0A000124  // Avalonia.Controls.Grid::.ctor
  IL_0474: dup
  IL_0475: stloc.s 17
  IL_0477: dup
  IL_0478: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_047D: callvirt 0x0A000130  // ::Add
  IL_0482: pop
  IL_0483: ldloc.s 17
  IL_0485: dup
  IL_0486: stloc.3
  IL_0487: ldloc.0
  IL_0488: ldloc.3
  IL_0489: callvirt 0x0A00022A  // ::PushParent
  IL_048E: ldloc.3
  IL_048F: dup
  IL_0490: ldc.i4.2
  IL_0491: call 0x0A00013A  // Avalonia.Controls.Grid::SetRow
  IL_0496: dup
  IL_0497: newobj 0x0A000140  // Avalonia.Controls.ColumnDefinitions::.ctor
  IL_049C: dup
  IL_049D: ldc.i4.2
  IL_049E: callvirt 0x0A000141  // ::set_Capacity
  IL_04A3: dup
  IL_04A4: ldc.r8 0x1.6800000000000p+8
  IL_04AD: ldc.i4.1
  IL_04AE: newobj 0x0A000129  // Avalonia.Controls.GridLength::.ctor
  IL_04B3: newobj 0x0A000142  // Avalonia.Controls.ColumnDefinition::.ctor
  IL_04B8: callvirt 0x0A000143  // ::Add
  IL_04BD: dup
  IL_04BE: ldc.r8 0x1.0000000000000p+0
  IL_04C7: ldc.i4.2
  IL_04C8: newobj 0x0A000129  // Avalonia.Controls.GridLength::.ctor
  IL_04CD: newobj 0x0A000142  // Avalonia.Controls.ColumnDefinition::.ctor
  IL_04D2: callvirt 0x0A000143  // ::Add
  IL_04D7: callvirt 0x0A000144  // Avalonia.Controls.Grid::set_ColumnDefinitions
  IL_04DC: dup
  IL_04DD: ldc.r8 0x1.8000000000000p+3
  IL_04E6: callvirt 0x0A000145  // Avalonia.Controls.Grid::set_ColumnSpacing
  IL_04EB: dup
  IL_04EC: dup
  IL_04ED: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_04F2: newobj 0x0A0001C2  // Avalonia.Controls.ListBox::.ctor
  IL_04F7: dup
  IL_04F8: stloc.s 18
  IL_04FA: dup
  IL_04FB: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_0500: callvirt 0x0A000130  // ::Add
  IL_0505: pop
  IL_0506: ldloc.s 18
  IL_0508: dup
  IL_0509: stloc.s 19
  IL_050B: ldloc.0
  IL_050C: ldloc.s 19
  IL_050E: callvirt 0x0A00022A  // ::PushParent
  IL_0513: ldloc.s 19
  IL_0515: dup
  IL_0516: dup
  IL_0517: ldstr 0x70002222  // "PresetBox"
  IL_051C: callvirt 0x0A00013C  // Avalonia.StyledElement::set_Name
  IL_0521: stloc.s 7
  IL_0523: ldloc.0
  IL_0524: ldfld 0x0A00022C  // ::AvaloniaNameScope
  IL_0529: ldstr 0x70002222  // "PresetBox"
  IL_052E: ldloc.s 7
  IL_0530: callvirt 0x0A00013E  // Avalonia.Controls.INameScope::Register
  IL_0535: dup
  IL_0536: ldsfld 0x0A000093  // Avalonia.Controls.Primitives.TemplatedControl::BorderBrushProperty
  IL_053B: ldstr 0x700004B6  // "PanelBorderBrush"
  IL_0540: newobj 0x0A000089  // Avalonia.Markup.Xaml.MarkupExtensions.DynamicResourceExtension::.ctor
  IL_0545: dup
  IL_0546: pop
  IL_0547: ldloc.0
  IL_0548: ldloc.0
  IL_0549: ldsfld 0x0A000093  // Avalonia.Controls.Primitives.TemplatedControl::BorderBrushProperty
  IL_054E: stfld 0x0A00022B  // ::ProvideTargetProperty
  IL_0553: callvirt 0x0A00008B  // Avalonia.Markup.Xaml.MarkupExtensions.DynamicResourceExtension::ProvideValue
  IL_0558: ldloc.0
  IL_0559: ldnull
  IL_055A: stfld 0x0A00022B  // ::ProvideTargetProperty
  IL_055F: callvirt 0x0A000122  // Avalonia.AvaloniaObject::Bind
  IL_0564: pop
  IL_0565: dup
  IL_0566: ldc.r8 0x1.0000000000000p+0
  IL_056F: ldc.r8 0x1.0000000000000p+0
  IL_0578: ldc.r8 0x1.0000000000000p+0
  IL_0581: ldc.r8 0x1.0000000000000p+0
  IL_058A: newobj 0x0A000090  // Avalonia.Thickness::.ctor
  IL_058F: callvirt 0x0A0001C6  // Avalonia.Controls.Primitives.TemplatedControl::set_BorderThickness
  IL_0594: dup
  IL_0595: ldc.r8 0x1.0000000000000p+3
  IL_059E: ldc.r8 0x1.0000000000000p+3
  IL_05A7: ldc.r8 0x1.0000000000000p+3
  IL_05B0: ldc.r8 0x1.0000000000000p+3
  IL_05B9: newobj 0x0A000095  // Avalonia.CornerRadius::.ctor
  IL_05BE: callvirt 0x0A000230  // Avalonia.Controls.Primitives.TemplatedControl::set_CornerRadius
  IL_05C3: dup
  IL_05C4: ldc.i4.0
  IL_05C5: call 0x0A000231  // Avalonia.Controls.ScrollViewer::SetHorizontalScrollBarVisibility
  IL_05CA: ldloc.s 19
  IL_05CC: ldfld 0x0A0001C3  // Avalonia.Controls.Primitives.SelectingItemsControl::SelectionChangedEvent
  IL_05D1: ldloc.0
  IL_05D2: ldfld 0x0A000228  // ::RootObject
  IL_05D7: ldftn 0x06000153  // RuinaModStudio.Views.EffectPresetWindow::PresetBox_SelectionChanged
  IL_05DD: newobj 0x0A0001C4  // ::.ctor
  IL_05E2: ldc.i4.5
  IL_05E3: ldc.i4.0
  IL_05E4: callvirt 0x2B000025  // Avalonia.Interactivity.Interactive::AddHandler
  IL_05E9: ldloc.0
  IL_05EA: callvirt 0x0A000232  // ::PopParent
  IL_05EF: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_05F4: dup
  IL_05F5: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_05FA: newobj 0x0A00014C  // Avalonia.Controls.Border::.ctor
  IL_05FF: dup
  IL_0600: stloc.s 20
  IL_0602: dup
  IL_0603: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_0608: callvirt 0x0A000130  // ::Add
  IL_060D: pop
  IL_060E: ldloc.s 20
  IL_0610: dup
  IL_0611: stloc.s 21
  IL_0613: ldloc.0
  IL_0614: ldloc.s 21
  IL_0616: callvirt 0x0A00022A  // ::PushParent
  IL_061B: ldloc.s 21
  IL_061D: dup
  IL_061E: ldsfld 0x0A0000A3  // Avalonia.Controls.Border::BorderBrushProperty
  IL_0623: ldstr 0x700004B6  // "PanelBorderBrush"
  IL_0628: newobj 0x0A000089  // Avalonia.Markup.Xaml.MarkupExtensions.DynamicResourceExtension::.ctor
  IL_062D: dup
  IL_062E: pop
  IL_062F: ldloc.0
  IL_0630: ldloc.0
  IL_0631: ldsfld 0x0A0000A3  // Avalonia.Controls.Border::BorderBrushProperty
  IL_0636: stfld 0x0A00022B  // ::ProvideTargetProperty
  IL_063B: callvirt 0x0A00008B  // Avalonia.Markup.Xaml.MarkupExtensions.DynamicResourceExtension::ProvideValue
  IL_0640: ldloc.0
  IL_0641: ldnull
  IL_0642: stfld 0x0A00022B  // ::ProvideTargetProperty
  IL_0647: callvirt 0x0A000122  // Avalonia.AvaloniaObject::Bind
  IL_064C: pop
  IL_064D: dup
  IL_064E: ldc.r8 0x1.0000000000000p+0
  IL_0657: ldc.r8 0x1.0000000000000p+0
  IL_0660: ldc.r8 0x1.0000000000000p+0
  IL_0669: ldc.r8 0x1.0000000000000p+0
  IL_0672: newobj 0x0A000090  // Avalonia.Thickness::.ctor
  IL_0677: callvirt 0x0A000233  // Avalonia.Controls.Border::set_BorderThickness
  IL_067C: dup
  IL_067D: ldc.r8 0x1.0000000000000p+3
  IL_0686: ldc.r8 0x1.0000000000000p+3
  IL_068F: ldc.r8 0x1.0000000000000p+3
  IL_0698: ldc.r8 0x1.0000000000000p+3
  IL_06A1: newobj 0x0A000095  // Avalonia.CornerRadius::.ctor
  IL_06A6: callvirt 0x0A00014D  // Avalonia.Controls.Border::set_CornerRadius
  IL_06AB: dup
  IL_06AC: ldc.r8 0x1.0000000000000p+4
  IL_06B5: ldc.r8 0x1.0000000000000p+4
  IL_06BE: ldc.r8 0x1.0000000000000p+4
  IL_06C7: ldc.r8 0x1.0000000000000p+4
  IL_06D0: newobj 0x0A000090  // Avalonia.Thickness::.ctor
  IL_06D5: callvirt 0x0A00014E  // Avalonia.Controls.Decorator::set_Padding
  IL_06DA: dup
  IL_06DB: ldsfld 0x0A0000A2  // Avalonia.Controls.Border::BackgroundProperty
  IL_06E0: ldstr 0x70000478  // "PanelBrush"
  IL_06E5: newobj 0x0A000089  // Avalonia.Markup.Xaml.MarkupExtensions.DynamicResourceExtension::.ctor
  IL_06EA: dup
  IL_06EB: pop
  IL_06EC: ldloc.0
  IL_06ED: ldloc.0
  IL_06EE: ldsfld 0x0A0000A2  // Avalonia.Controls.Border::BackgroundProperty
  IL_06F3: stfld 0x0A00022B  // ::ProvideTargetProperty
  IL_06F8: callvirt 0x0A00008B  // Avalonia.Markup.Xaml.MarkupExtensions.DynamicResourceExtension::ProvideValue
  IL_06FD: ldloc.0
  IL_06FE: ldnull
  IL_06FF: stfld 0x0A00022B  // ::ProvideTargetProperty
  IL_0704: callvirt 0x0A000122  // Avalonia.AvaloniaObject::Bind
  IL_0709: pop
  IL_070A: dup
  IL_070B: newobj 0x0A00012F  // Avalonia.Controls.StackPanel::.ctor
  IL_0710: dup
  IL_0711: stloc.s 22
  IL_0713: dup
  IL_0714: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_0719: callvirt 0x0A00014F  // Avalonia.Controls.Decorator::set_Child
  IL_071E: pop
  IL_071F: ldloc.s 22
  IL_0721: dup
  IL_0722: dup
  IL_0723: ldc.r8 0x1.4000000000000p+3
  IL_072C: callvirt 0x0A000131  // Avalonia.Controls.StackPanel::set_Spacing
  IL_0731: dup
  IL_0732: dup
  IL_0733: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_0738: newobj 0x0A000132  // Avalonia.Controls.TextBlock::.ctor
  IL_073D: dup
  IL_073E: stloc.s 23
  IL_0740: dup
  IL_0741: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_0746: callvirt 0x0A000130  // ::Add
  IL_074B: pop
  IL_074C: ldloc.s 23
  IL_074E: dup
  IL_074F: dup
  IL_0750: dup
  IL_0751: ldstr 0x70002236  // "DetailName"
  IL_0756: callvirt 0x0A00013C  // Avalonia.StyledElement::set_Name
  IL_075B: stloc.s 7
  IL_075D: ldloc.0
  IL_075E: ldfld 0x0A00022C  // ::AvaloniaNameScope
  IL_0763: ldstr 0x70002236  // "DetailName"
  IL_0768: ldloc.s 7
  IL_076A: callvirt 0x0A00013E  // Avalonia.Controls.INameScope::Register
  IL_076F: dup
  IL_0770: ldc.r8 0x1.0000000000000p+4
  IL_0779: callvirt 0x0A000133  // Avalonia.Controls.TextBlock::set_FontSize
  IL_077E: dup
  IL_077F: ldc.i4 600
  IL_0784: callvirt 0x0A000134  // Avalonia.Controls.TextBlock::set_FontWeight
  IL_0789: ldstr 0x700023B4  // "选择一个预设查看详情"
  IL_078E: callvirt 0x0A00010C  // Avalonia.Controls.TextBlock::set_Text
  IL_0793: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_0798: dup
  IL_0799: dup
  IL_079A: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_079F: newobj 0x0A000132  // Avalonia.Controls.TextBlock::.ctor
  IL_07A4: dup
  IL_07A5: stloc.s 24
  IL_07A7: dup
  IL_07A8: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_07AD: callvirt 0x0A000130  // ::Add
  IL_07B2: pop
  IL_07B3: ldloc.s 24
  IL_07B5: dup
  IL_07B6: dup
  IL_07B7: dup
  IL_07B8: ldstr 0x7000224C  // "DetailCategory"
  IL_07BD: callvirt 0x0A00013C  // Avalonia.StyledElement::set_Name
  IL_07C2: stloc.s 7
  IL_07C4: ldloc.0
  IL_07C5: ldfld 0x0A00022C  // ::AvaloniaNameScope
  IL_07CA: ldstr 0x7000224C  // "DetailCategory"
  IL_07CF: ldloc.s 7
  IL_07D1: callvirt 0x0A00013E  // Avalonia.Controls.INameScope::Register
  IL_07D6: dup
  IL_07D7: callvirt 0x0A000137  // Avalonia.StyledElement::get_Classes
  IL_07DC: ldstr 0x700006A6  // "muted"
  IL_07E1: callvirt 0x0A000138  // Avalonia.Controls.Classes::Add
  IL_07E6: callvirt 0x0A000137  // Avalonia.StyledElement::get_Classes
  IL_07EB: ldstr 0x700006B2  // "small"
  IL_07F0: callvirt 0x0A000138  // Avalonia.Controls.Classes::Add
  IL_07F5: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_07FA: dup
  IL_07FB: dup
  IL_07FC: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_0801: newobj 0x0A000132  // Avalonia.Controls.TextBlock::.ctor
  IL_0806: dup
  IL_0807: stloc.s 25
  IL_0809: dup
  IL_080A: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_080F: callvirt 0x0A000130  // ::Add
  IL_0814: pop
  IL_0815: ldloc.s 25
  IL_0817: dup
  IL_0818: dup
  IL_0819: dup
  IL_081A: ldstr 0x7000226A  // "DetailDescription"
  IL_081F: callvirt 0x0A00013C  // Avalonia.StyledElement::set_Name
  IL_0824: stloc.s 7
  IL_0826: ldloc.0
  IL_0827: ldfld 0x0A00022C  // ::AvaloniaNameScope
  IL_082C: ldstr 0x7000226A  // "DetailDescription"
  IL_0831: ldloc.s 7
  IL_0833: callvirt 0x0A00013E  // Avalonia.Controls.INameScope::Register
  IL_0838: ldc.i4.1
  IL_0839: callvirt 0x0A000136  // Avalonia.Controls.TextBlock::set_TextWrapping
  IL_083E: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_0843: dup
  IL_0844: dup
  IL_0845: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_084A: newobj 0x0A000132  // Avalonia.Controls.TextBlock::.ctor
  IL_084F: dup
  IL_0850: stloc.s 26
  IL_0852: dup
  IL_0853: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_0858: callvirt 0x0A000130  // ::Add
  IL_085D: pop
  IL_085E: ldloc.s 26
  IL_0860: dup
  IL_0861: dup
  IL_0862: ldstr 0x700023CA  // "脚本 / 本地化 ID"
  IL_0867: callvirt 0x0A00010C  // Avalonia.Controls.TextBlock::set_Text
  IL_086C: dup
  IL_086D: ldc.r8 0x1.a000000000000p+3
  IL_0876: callvirt 0x0A000133  // Avalonia.Controls.TextBlock::set_FontSize
  IL_087B: ldc.i4 600
  IL_0880: callvirt 0x0A000134  // Avalonia.Controls.TextBlock::set_FontWeight
  IL_0885: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_088A: dup
  IL_088B: dup
  IL_088C: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_0891: newobj 0x0A00013B  // Avalonia.Controls.TextBox::.ctor
  IL_0896: dup
  IL_0897: stloc.s 27
  IL_0899: dup
  IL_089A: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_089F: callvirt 0x0A000130  // ::Add
  IL_08A4: pop
  IL_08A5: ldloc.s 27
  IL_08A7: dup
  IL_08A8: dup
  IL_08A9: dup
  IL_08AA: ldstr 0x7000228E  // "DetailScript"
  IL_08AF: callvirt 0x0A00013C  // Avalonia.StyledElement::set_Name
  IL_08B4: stloc.s 7
  IL_08B6: ldloc.0
  IL_08B7: ldfld 0x0A00022C  // ::AvaloniaNameScope
  IL_08BC: ldstr 0x7000228E  // "DetailScript"
  IL_08C1: ldloc.s 7
  IL_08C3: callvirt 0x0A00013E  // Avalonia.Controls.INameScope::Register
  IL_08C8: dup
  IL_08C9: ldc.i4.1
  IL_08CA: callvirt 0x0A000234  // Avalonia.Controls.TextBox::set_IsReadOnly
  IL_08CF: dup
  IL_08D0: ldloc.0
  IL_08D1: castclass 0x010000F9  // Avalonia.Markup.Xaml.IUriContext
  IL_08D6: callvirt 0x0A000235  // Avalonia.Markup.Xaml.IUriContext::get_BaseUri
  IL_08DB: ldstr 0x700023E2  // "Consolas"
  IL_08E0: newobj 0x0A000236  // Avalonia.Media.FontFamily::.ctor
  IL_08E5: callvirt 0x0A000237  // Avalonia.Controls.Primitives.TemplatedControl::set_FontFamily
  IL_08EA: dup
  IL_08EB: ldc.i4.1
  IL_08EC: callvirt 0x0A000149  // Avalonia.Controls.TextBox::set_TextWrapping
  IL_08F1: ldc.i4.0
  IL_08F2: call 0x0A000231  // Avalonia.Controls.ScrollViewer::SetHorizontalScrollBarVisibility
  IL_08F7: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_08FC: dup
  IL_08FD: dup
  IL_08FE: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_0903: newobj 0x0A000132  // Avalonia.Controls.TextBlock::.ctor
  IL_0908: dup
  IL_0909: stloc.s 28
  IL_090B: dup
  IL_090C: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_0911: callvirt 0x0A000130  // ::Add
  IL_0916: pop
  IL_0917: ldloc.s 28
  IL_0919: dup
  IL_091A: dup
  IL_091B: dup
  IL_091C: ldstr 0x700022A8  // "DetailSource"
  IL_0921: callvirt 0x0A00013C  // Avalonia.StyledElement::set_Name
  IL_0926: stloc.s 7
  IL_0928: ldloc.0
  IL_0929: ldfld 0x0A00022C  // ::AvaloniaNameScope
  IL_092E: ldstr 0x700022A8  // "DetailSource"
  IL_0933: ldloc.s 7
  IL_0935: callvirt 0x0A00013E  // Avalonia.Controls.INameScope::Register
  IL_093A: dup
  IL_093B: dup
  IL_093C: callvirt 0x0A000137  // Avalonia.StyledElement::get_Classes
  IL_0941: ldstr 0x700006A6  // "muted"
  IL_0946: callvirt 0x0A000138  // Avalonia.Controls.Classes::Add
  IL_094B: callvirt 0x0A000137  // Avalonia.StyledElement::get_Classes
  IL_0950: ldstr 0x700006B2  // "small"
  IL_0955: callvirt 0x0A000138  // Avalonia.Controls.Classes::Add
  IL_095A: ldc.i4.1
  IL_095B: callvirt 0x0A000136  // Avalonia.Controls.TextBlock::set_TextWrapping
  IL_0960: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_0965: dup
  IL_0966: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_096B: newobj 0x0A00012F  // Avalonia.Controls.StackPanel::.ctor
  IL_0970: dup
  IL_0971: stloc.s 29
  IL_0973: dup
  IL_0974: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_0979: callvirt 0x0A000130  // ::Add
  IL_097E: pop
  IL_097F: ldloc.s 29
  IL_0981: dup
  IL_0982: dup
  IL_0983: ldc.i4.0
  IL_0984: callvirt 0x0A000152  // Avalonia.Controls.StackPanel::set_Orientation
  IL_0989: dup
  IL_098A: ldc.r8 0x1.4000000000000p+3
  IL_0993: callvirt 0x0A000131  // Avalonia.Controls.StackPanel::set_Spacing
  IL_0998: dup
  IL_0999: ldc.r8 0x0.0p+0
  IL_09A2: ldc.r8 0x1.0000000000000p+3
  IL_09AB: ldc.r8 0x0.0p+0
  IL_09B4: ldc.r8 0x0.0p+0
  IL_09BD: newobj 0x0A000090  // Avalonia.Thickness::.ctor
  IL_09C2: callvirt 0x0A000126  // Avalonia.Layout.Layoutable::set_Margin
  IL_09C7: dup
  IL_09C8: dup
  IL_09C9: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_09CE: newobj 0x0A000154  // Avalonia.Controls.Button::.ctor
  IL_09D3: dup
  IL_09D4: stloc.s 30
  IL_09D6: dup
  IL_09D7: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_09DC: callvirt 0x0A000130  // ::Add
  IL_09E1: pop
  IL_09E2: ldloc.s 30
  IL_09E4: dup
  IL_09E5: dup
  IL_09E6: callvirt 0x0A000137  // Avalonia.StyledElement::get_Classes
  IL_09EB: ldstr 0x7000068A  // "primary"
  IL_09F0: callvirt 0x0A000138  // Avalonia.Controls.Classes::Add
  IL_09F5: dup
  IL_09F6: ldstr 0x700023F4  // "应用此预设"
  IL_09FB: callvirt 0x0A000125  // Avalonia.Controls.ContentControl::set_Content
  IL_0A00: ldloc.s 16
  IL_0A02: ldfld 0x0A000156  // Avalonia.Controls.Button::ClickEvent
  IL_0A07: ldloc.0
  IL_0A08: ldfld 0x0A000228  // ::RootObject
  IL_0A0D: ldftn 0x06000154  // RuinaModStudio.Views.EffectPresetWindow::Apply_Click
  IL_0A13: newobj 0x0A000157  // ::.ctor
  IL_0A18: ldc.i4.5
  IL_0A19: ldc.i4.0
  IL_0A1A: callvirt 0x0A000158  // Avalonia.Interactivity.Interactive::AddHandler
  IL_0A1F: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_0A24: dup
  IL_0A25: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_0A2A: newobj 0x0A000154  // Avalonia.Controls.Button::.ctor
  IL_0A2F: dup
  IL_0A30: stloc.s 31
  IL_0A32: dup
  IL_0A33: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_0A38: callvirt 0x0A000130  // ::Add
  IL_0A3D: pop
  IL_0A3E: ldloc.s 31
  IL_0A40: dup
  IL_0A41: dup
  IL_0A42: ldstr 0x70002400  // "复制脚本名"
  IL_0A47: callvirt 0x0A000125  // Avalonia.Controls.ContentControl::set_Content
  IL_0A4C: ldloc.s 16
  IL_0A4E: ldfld 0x0A000156  // Avalonia.Controls.Button::ClickEvent
  IL_0A53: ldloc.0
  IL_0A54: ldfld 0x0A000228  // ::RootObject
  IL_0A59: ldftn 0x06000155  // RuinaModStudio.Views.EffectPresetWindow::Copy_Click
  IL_0A5F: newobj 0x0A000157  // ::.ctor
  IL_0A64: ldc.i4.5
  IL_0A65: ldc.i4.0
  IL_0A66: callvirt 0x0A000158  // Avalonia.Interactivity.Interactive::AddHandler
  IL_0A6B: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_0A70: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_0A75: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_0A7A: ldloc.0
  IL_0A7B: callvirt 0x0A000232  // ::PopParent
  IL_0A80: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_0A85: ldloc.0
  IL_0A86: callvirt 0x0A000232  // ::PopParent
  IL_0A8B: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_0A90: ldloc.0
  IL_0A91: callvirt 0x0A000232  // ::PopParent
  IL_0A96: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_0A9B: ldloc.0
  IL_0A9C: callvirt 0x0A000232  // ::PopParent
  IL_0AA1: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_0AA6: isinst 0x0100002C  // Avalonia.StyledElement
  IL_0AAB: dup
  IL_0AAC: stloc.s 32
  IL_0AAE: brfalse IL_0AC0
  IL_0AB3: ldloc.s 32
  IL_0AB5: ldloc.0
  IL_0AB6: ldfld 0x0A00022C  // ::AvaloniaNameScope
  IL_0ABB: call 0x0A0000AA  // Avalonia.Controls.NameScope::SetNameScope
  IL_0AC0: ldloc.0
  IL_0AC1: ldfld 0x0A00022C  // ::AvaloniaNameScope
  IL_0AC6: callvirt 0x0A0000AB  // Avalonia.Controls.INameScope::Complete
  IL_0ACB: ret
.end

.method 0x06000159 RuinaModStudio.Views.EffectPresetWindow::!XamlIlPopulateTrampoline
.header 0x2 8 0x0
  IL_0000: ldsfld 0x04000090  // RuinaModStudio.Views.EffectPresetWindow::!XamlIlPopulateOverride
  IL_0005: brfalse IL_0016
  IL_000A: ldsfld 0x04000090  // RuinaModStudio.Views.EffectPresetWindow::!XamlIlPopulateOverride
  IL_000F: ldarg.0
  IL_0010: call 0x0A0000AC  // ::Invoke
  IL_0015: ret
  IL_0016: nop
  IL_0017: ldnull
  IL_0018: call 0x0A000080  // Avalonia.Markup.Xaml.XamlIl.Runtime.XamlIlRuntimeHelpers::CreateRootServiceProviderV3
  IL_001D: ldarg.0
  IL_001E: call 0x06000158  // RuinaModStudio.Views.EffectPresetWindow::!XamlIlPopulate
  IL_0023: ret
.end

.method 0x0600015A <>c::.cctor
.header 0x2 8 0x0
  IL_0000: newobj 0x0600015B  // <>c::.ctor
  IL_0005: stsfld 0x04000091  // <>c::<>9
  IL_000A: ret
.end

.method 0x0600015C <>c::<Refresh>b__6_2
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: callvirt 0x06001A6B  // RuinaModStudio.Models.EffectPreset::get_Category
  IL_0006: call 0x06001298  // RuinaModStudio.Services.EffectPresetService::CategoryName
  IL_000B: ldstr 0x7000240C  // " · "
  IL_0010: ldarg.1
  IL_0011: callvirt 0x06001A6D  // RuinaModStudio.Models.EffectPreset::get_Name
  IL_0016: call 0x0A00016E  // System.String::Concat
  IL_001B: ret
.end

.method 0x0600015E <>c__DisplayClass6_0::<Refresh>b__0
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04000093  // <>c__DisplayClass6_0::category
  IL_0006: callvirt 0x0A0000D0  // System.String::get_Length
  IL_000B: brfalse.s IL_001F
  IL_000D: ldarg.1
  IL_000E: callvirt 0x06001A6B  // RuinaModStudio.Models.EffectPreset::get_Category
  IL_0013: ldarg.0
  IL_0014: ldfld 0x04000093  // <>c__DisplayClass6_0::category
  IL_0019: call 0x0A000062  // System.String::op_Equality
  IL_001E: ret
  IL_001F: ldc.i4.1
  IL_0020: ret
.end

.method 0x0600015F <>c__DisplayClass6_0::<Refresh>b__1
.header 0x3013 3 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04000094  // <>c__DisplayClass6_0::q
  IL_0006: callvirt 0x0A0000D0  // System.String::get_Length
  IL_000B: brfalse.s IL_0048
  IL_000D: ldarg.1
  IL_000E: callvirt 0x06001A6D  // RuinaModStudio.Models.EffectPreset::get_Name
  IL_0013: ldarg.0
  IL_0014: ldfld 0x04000094  // <>c__DisplayClass6_0::q
  IL_0019: ldc.i4.5
  IL_001A: callvirt 0x0A000238  // System.String::Contains
  IL_001F: brtrue.s IL_0048
  IL_0021: ldarg.1
  IL_0022: callvirt 0x06001A6F  // RuinaModStudio.Models.EffectPreset::get_Description
  IL_0027: ldarg.0
  IL_0028: ldfld 0x04000094  // <>c__DisplayClass6_0::q
  IL_002D: ldc.i4.5
  IL_002E: callvirt 0x0A000238  // System.String::Contains
  IL_0033: brtrue.s IL_0048
  IL_0035: ldarg.1
  IL_0036: callvirt 0x06001A71  // RuinaModStudio.Models.EffectPreset::get_Script
  IL_003B: ldarg.0
  IL_003C: ldfld 0x04000094  // <>c__DisplayClass6_0::q
  IL_0041: ldc.i4.5
  IL_0042: callvirt 0x0A000238  // System.String::Contains
  IL_0047: ret
  IL_0048: ldc.i4.1
  IL_0049: ret
.end

.method 0x06000160 <Copy_Click>d__12::MoveNext
.header 0x301b 3 0x1100003e
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04000095  // <Copy_Click>d__12::<>1__state
  IL_0006: stloc.0
  IL_0007: ldarg.0
  IL_0008: ldfld 0x04000097  // <Copy_Click>d__12::<>4__this
  IL_000D: stloc.1
  IL_000E: ldloc.0
  IL_000F: brfalse.s IL_0070
  IL_0011: ldloc.1
  IL_0012: ldfld 0x04000085  // RuinaModStudio.Views.EffectPresetWindow::_selected
  IL_0017: brtrue.s IL_001E
  IL_0019: leave IL_00AC
  IL_001E: ldloc.1
  IL_001F: call 0x0A000239  // Avalonia.Controls.TopLevel::get_Clipboard
  IL_0024: brfalse.s IL_0093
  IL_0026: ldloc.1
  IL_0027: call 0x0A000239  // Avalonia.Controls.TopLevel::get_Clipboard
  IL_002C: call 0x0A00023A  // Avalonia.Input.DataFormat::get_Text
  IL_0031: ldloc.1
  IL_0032: ldfld 0x04000085  // RuinaModStudio.Views.EffectPresetWindow::_selected
  IL_0037: callvirt 0x06001A71  // RuinaModStudio.Models.EffectPreset::get_Script
  IL_003C: call 0x2B000039  // Avalonia.Input.Platform.ClipboardExtensions::SetValueAsync
  IL_0041: callvirt 0x0A0000D8  // System.Threading.Tasks.Task::GetAwaiter
  IL_0046: stloc.2
  IL_0047: ldloca.s 2
  IL_0049: call 0x0A00023C  // System.Runtime.CompilerServices.TaskAwaiter::get_IsCompleted
  IL_004E: brtrue.s IL_008C
  IL_0050: ldarg.0
  IL_0051: ldc.i4.0
  IL_0052: dup
  IL_0053: stloc.0
  IL_0054: stfld 0x04000095  // <Copy_Click>d__12::<>1__state
  IL_0059: ldarg.0
  IL_005A: ldloc.2
  IL_005B: stfld 0x04000098  // <Copy_Click>d__12::<>u__1
  IL_0060: ldarg.0
  IL_0061: ldflda 0x04000096  // <Copy_Click>d__12::<>t__builder
  IL_0066: ldloca.s 2
  IL_0068: ldarg.0
  IL_0069: call 0x2B00003A  // System.Runtime.CompilerServices.AsyncVoidMethodBuilder::AwaitUnsafeOnCompleted
  IL_006E: leave.s IL_00BF
  IL_0070: ldarg.0
  IL_0071: ldfld 0x04000098  // <Copy_Click>d__12::<>u__1
  IL_0076: stloc.2
  IL_0077: ldarg.0
  IL_0078: ldflda 0x04000098  // <Copy_Click>d__12::<>u__1
  IL_007D: initobj 0x01000070  // System.Runtime.CompilerServices.TaskAwaiter
  IL_0083: ldarg.0
  IL_0084: ldc.i4.m1
  IL_0085: dup
  IL_0086: stloc.0
  IL_0087: stfld 0x04000095  // <Copy_Click>d__12::<>1__state
  IL_008C: ldloca.s 2
  IL_008E: call 0x0A0000D9  // System.Runtime.CompilerServices.TaskAwaiter::GetResult
  IL_0093: leave.s IL_00AC
  IL_0095: stloc.3
  IL_0096: ldarg.0
  IL_0097: ldc.i4.s -2
  IL_0099: stfld 0x04000095  // <Copy_Click>d__12::<>1__state
  IL_009E: ldarg.0
  IL_009F: ldflda 0x04000096  // <Copy_Click>d__12::<>t__builder
  IL_00A4: ldloc.3
  IL_00A5: call 0x0A000162  // System.Runtime.CompilerServices.AsyncVoidMethodBuilder::SetException
  IL_00AA: leave.s IL_00BF
  IL_00AC: ldarg.0
  IL_00AD: ldc.i4.s -2
  IL_00AF: stfld 0x04000095  // <Copy_Click>d__12::<>1__state
  IL_00B4: ldarg.0
  IL_00B5: ldflda 0x04000096  // <Copy_Click>d__12::<>t__builder
  IL_00BA: call 0x0A000163  // System.Runtime.CompilerServices.AsyncVoidMethodBuilder::SetResult
  IL_00BF: ret
.eh.small 0 14 135 149 23 16777305
.end

.method 0x06000161 <Copy_Click>d__12::SetStateMachine
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldflda 0x04000096  // <Copy_Click>d__12::<>t__builder
  IL_0006: ldarg.1
  IL_0007: call 0x0A000165  // System.Runtime.CompilerServices.AsyncVoidMethodBuilder::SetStateMachine
  IL_000C: ret
.end
