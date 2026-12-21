
.method 0x06000B50 RuinaModStudio.Views.QuickJumpWindow::get_Changed
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04000E8D  // RuinaModStudio.Views.QuickJumpWindow::<Changed>k__BackingField
  IL_0006: ret
.end

.method 0x06000B51 RuinaModStudio.Views.QuickJumpWindow::set_Changed
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x04000E8D  // RuinaModStudio.Views.QuickJumpWindow::<Changed>k__BackingField
  IL_0007: ret
.end

.method 0x06000B52 RuinaModStudio.Views.QuickJumpWindow::.ctor
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldnull
  IL_0002: ldnull
  IL_0003: ldnull
  IL_0004: ldnull
  IL_0005: ldnull
  IL_0006: call 0x06000B53  // RuinaModStudio.Views.QuickJumpWindow::.ctor
  IL_000B: ret
.end

.method 0x06000B53 RuinaModStudio.Views.QuickJumpWindow::.ctor
.header 0x301b 9 0x1100036d
  IL_0000: ldarg.0
  IL_0001: newobj 0x0A000803  // ::.ctor
  IL_0006: stfld 0x04000E87  // RuinaModStudio.Views.QuickJumpWindow::_all
  IL_000B: ldarg.0
  IL_000C: newobj 0x0A000645  // System.Threading.CancellationTokenSource::.ctor
  IL_0011: stfld 0x04000E8A  // RuinaModStudio.Views.QuickJumpWindow::_closing
  IL_0016: ldarg.0
  IL_0017: ldstr 0x700012C1  // ""
  IL_001C: stfld 0x04000E8C  // RuinaModStudio.Views.QuickJumpWindow::_notice
  IL_0021: newobj 0x06000B6A  // <>c__DisplayClass11_0::.ctor
  IL_0026: stloc.0
  IL_0027: ldloc.0
  IL_0028: ldarg.2
  IL_0029: stfld 0x04000E9C  // <>c__DisplayClass11_0::disabled
  IL_002E: ldloc.0
  IL_002F: ldarg.1
  IL_0030: stfld 0x04000E9E  // <>c__DisplayClass11_0::project
  IL_0035: ldarg.0
  IL_0036: call 0x0A000101  // Avalonia.Controls.Window::.ctor
  IL_003B: ldloc.0
  IL_003C: ldarg.0
  IL_003D: stfld 0x04000E9D  // <>c__DisplayClass11_0::<>4__this
  IL_0042: ldarg.0
  IL_0043: ldc.i4.1
  IL_0044: call 0x06000B60  // RuinaModStudio.Views.QuickJumpWindow::InitializeComponent
  IL_0049: ldarg.0
  IL_004A: ldarg.3
  IL_004B: dup
  IL_004C: brtrue.s IL_0054
  IL_004E: pop
  IL_004F: newobj 0x06001AE9  // RuinaModStudio.Models.UserSettings::.ctor
  IL_0054: stfld 0x04000E88  // RuinaModStudio.Views.QuickJumpWindow::_settings
  IL_0059: ldarg.0
  IL_005A: ldloc.0
  IL_005B: ldstr 0x7001880C  // "phonetic"
  IL_0060: callvirt 0x06000B6B  // <>c__DisplayClass11_0::<.ctor>g__On|0
  IL_0065: stfld 0x04000E89  // RuinaModStudio.Views.QuickJumpWindow::_phonetic
  IL_006A: ldarg.0
  IL_006B: ldfld 0x04000E91  // RuinaModStudio.Views.QuickJumpWindow::Star
  IL_0070: ldloc.0
  IL_0071: ldstr 0x7001881E  // "jumpStars"
  IL_0076: callvirt 0x06000B6B  // <>c__DisplayClass11_0::<.ctor>g__On|0
  IL_007B: callvirt 0x0A00010D  // Avalonia.Visual::set_IsVisible
  IL_0080: ldarg.0
  IL_0081: ldfld 0x04000E92  // RuinaModStudio.Views.QuickJumpWindow::ClearRecent
  IL_0086: ldloc.0
  IL_0087: ldstr 0x70018832  // "jumpHistory"
  IL_008C: callvirt 0x06000B6B  // <>c__DisplayClass11_0::<.ctor>g__On|0
  IL_0091: callvirt 0x0A00010D  // Avalonia.Visual::set_IsVisible
  IL_0096: newobj 0x0A00016A  // ::.ctor
  IL_009B: dup
  IL_009C: ldstr 0x7001884A  // "所有结果"
  IL_00A1: callvirt 0x0A0001FA  // ::Add
  IL_00A6: stloc.1
  IL_00A7: ldarg.0
  IL_00A8: ldfld 0x04000E89  // RuinaModStudio.Views.QuickJumpWindow::_phonetic
  IL_00AD: brfalse.s IL_00BF
  IL_00AF: ldarg.0
  IL_00B0: ldfld 0x04000E8E  // RuinaModStudio.Views.QuickJumpWindow::QueryText
  IL_00B5: ldstr 0x70018854  // "名称、拼音或首字母、编号、效果、文件、命令和帮助"
  IL_00BA: callvirt 0x0A00013F  // Avalonia.Controls.TextBox::set_PlaceholderText
  IL_00BF: ldarg.0
  IL_00C0: ldfld 0x04000E91  // RuinaModStudio.Views.QuickJumpWindow::Star
  IL_00C5: callvirt 0x0A00026C  // Avalonia.Visual::get_IsVisible
  IL_00CA: brfalse.s IL_00D7
  IL_00CC: ldloc.1
  IL_00CD: ldstr 0x70018886  // "我的收藏"
  IL_00D2: callvirt 0x0A0001FA  // ::Add
  IL_00D7: ldarg.0
  IL_00D8: ldfld 0x04000E92  // RuinaModStudio.Views.QuickJumpWindow::ClearRecent
  IL_00DD: callvirt 0x0A00026C  // Avalonia.Visual::get_IsVisible
  IL_00E2: brfalse.s IL_00EF
  IL_00E4: ldloc.1
  IL_00E5: ldstr 0x70018890  // "最近访问"
  IL_00EA: callvirt 0x0A0001FA  // ::Add
  IL_00EF: ldarg.0
  IL_00F0: ldfld 0x04000E90  // RuinaModStudio.Views.QuickJumpWindow::Scope
  IL_00F5: ldloc.1
  IL_00F6: callvirt 0x0A000186  // Avalonia.Controls.ItemsControl::set_ItemsSource
  IL_00FB: ldarg.0
  IL_00FC: ldfld 0x04000E90  // RuinaModStudio.Views.QuickJumpWindow::Scope
  IL_0101: ldc.i4.0
  IL_0102: callvirt 0x0A000187  // Avalonia.Controls.Primitives.SelectingItemsControl::set_SelectedIndex
  IL_0107: ldarg.0
  IL_0108: ldfld 0x04000E87  // RuinaModStudio.Views.QuickJumpWindow::_all
  IL_010D: call 0x06000B55  // RuinaModStudio.Views.QuickJumpWindow::Commands
  IL_0112: ldloc.0
  IL_0113: ldftn 0x06000B6D  // <>c__DisplayClass11_0::<.ctor>b__1
  IL_0119: newobj 0x0A000804  // ::.ctor
  IL_011E: call 0x2B00047B  // System.Linq.Enumerable::Where
  IL_0123: callvirt 0x0A000805  // ::AddRange
  IL_0128: ldarg.0
  IL_0129: ldfld 0x04000E87  // RuinaModStudio.Views.QuickJumpWindow::_all
  IL_012E: ldstr 0x7001889A  // "设置"
  IL_0133: ldstr 0x700026FC  // "功能管理中心"
  IL_0138: ldstr 0x700188A0  // "关闭、隐藏或临时开启工具"
  IL_013D: ldstr 0x70011B93  // "features"
  IL_0142: ldnull
  IL_0143: ldnull
  IL_0144: ldstr 0x70003BA6  // "命令"
  IL_0149: ldstr 0x700012C1  // ""
  IL_014E: newobj 0x06000B2E  // RuinaModStudio.Views.QuickJumpEntry::.ctor
  IL_0153: callvirt 0x0A000806  // ::Add
  IL_0158: ldloc.0
  IL_0159: ldstr 0x70003B1A  // "workspaces"
  IL_015E: callvirt 0x06000B6B  // <>c__DisplayClass11_0::<.ctor>g__On|0
  IL_0163: brtrue.s IL_0172
  IL_0165: ldloc.0
  IL_0166: ldstr 0x70003B06  // "shortcuts"
  IL_016B: callvirt 0x06000B6B  // <>c__DisplayClass11_0::<.ctor>g__On|0
  IL_0170: brfalse.s IL_01A2
  IL_0172: ldarg.0
  IL_0173: ldfld 0x04000E87  // RuinaModStudio.Views.QuickJumpWindow::_all
  IL_0178: ldstr 0x7001889A  // "设置"
  IL_017D: ldstr 0x7000DF84  // "布局与快捷键"
  IL_0182: ldstr 0x700188BA  // "工作区、停靠、按键、重置"
  IL_0187: ldstr 0x70011BB7  // "layouts"
  IL_018C: ldnull
  IL_018D: ldnull
  IL_018E: ldstr 0x70003BA6  // "命令"
  IL_0193: ldstr 0x700012C1  // ""
  IL_0198: newobj 0x06000B2E  // RuinaModStudio.Views.QuickJumpEntry::.ctor
  IL_019D: callvirt 0x0A000806  // ::Add
  IL_01A2: ldloc.0
  IL_01A3: ldstr 0x70003EC4  // "help"
  IL_01A8: callvirt 0x06000B6B  // <>c__DisplayClass11_0::<.ctor>g__On|0
  IL_01AD: brfalse.s IL_01C0
  IL_01AF: ldarg.s 5
  IL_01B1: brfalse.s IL_01C0
  IL_01B3: ldarg.0
  IL_01B4: ldfld 0x04000E87  // RuinaModStudio.Views.QuickJumpWindow::_all
  IL_01B9: ldarg.s 5
  IL_01BB: callvirt 0x0A000805  // ::AddRange
  IL_01C0: ldsfld 0x04001351  // RuinaModStudio.Services.FeatureCatalog::Items
  IL_01C5: ldloc.0
  IL_01C6: ldfld 0x04000E9F  // <>c__DisplayClass11_0::<>9__10
  IL_01CB: dup
  IL_01CC: brtrue.s IL_01E4
  IL_01CE: pop
  IL_01CF: ldloc.0
  IL_01D0: ldloc.0
  IL_01D1: ldftn 0x06000B6E  // <>c__DisplayClass11_0::<.ctor>b__10
  IL_01D7: newobj 0x0A000256  // ::.ctor
  IL_01DC: dup
  IL_01DD: stloc.3
  IL_01DE: stfld 0x04000E9F  // <>c__DisplayClass11_0::<>9__10
  IL_01E3: ldloc.3
  IL_01E4: call 0x2B00004F  // System.Linq.Enumerable::Where
  IL_01E9: callvirt 0x0A000248  // ::GetEnumerator
  IL_01EE: stloc.2
  IL_01EF: br.s IL_0233
  IL_01F1: ldloc.2
  IL_01F2: callvirt 0x0A000249  // ::get_Current
  IL_01F7: stloc.s 4
  IL_01F9: ldarg.0
  IL_01FA: ldfld 0x04000E87  // RuinaModStudio.Views.QuickJumpWindow::_all
  IL_01FF: ldstr 0x7001889A  // "设置"
  IL_0204: ldloc.s 4
  IL_0206: callvirt 0x060012A7  // RuinaModStudio.Services.Feature::get_Title
  IL_020B: ldloc.s 4
  IL_020D: callvirt 0x060012A9  // RuinaModStudio.Services.Feature::get_Description
  IL_0212: ldstr 0x70011B93  // "features"
  IL_0217: ldloc.s 4
  IL_0219: callvirt 0x060012A7  // RuinaModStudio.Services.Feature::get_Title
  IL_021E: ldnull
  IL_021F: ldstr 0x700188D4  // "功能设置"
  IL_0224: ldstr 0x700012C1  // ""
  IL_0229: newobj 0x06000B2E  // RuinaModStudio.Views.QuickJumpEntry::.ctor
  IL_022E: callvirt 0x0A000806  // ::Add
  IL_0233: ldloc.2
  IL_0234: callvirt 0x0A00005D  // System.Collections.IEnumerator::MoveNext
  IL_0239: brtrue.s IL_01F1
  IL_023B: leave.s IL_0247
  IL_023D: ldloc.2
  IL_023E: brfalse.s IL_0246
  IL_0240: ldloc.2
  IL_0241: callvirt 0x0A00005F  // System.IDisposable::Dispose
  IL_0246: endfinally
  IL_0247: ldloc.0
  IL_0248: ldstr 0x700029D0  // "catalog"
  IL_024D: callvirt 0x06000B6B  // <>c__DisplayClass11_0::<.ctor>g__On|0
  IL_0252: brfalse IL_0347
  IL_0257: ldarg.s 4
  IL_0259: brfalse IL_0347
  IL_025E: ldarg.s 4
  IL_0260: callvirt 0x0A000584  // ::GetEnumerator
  IL_0265: stloc.s 5
  IL_0267: br IL_032D
  IL_026C: ldloc.s 5
  IL_026E: callvirt 0x0A000585  // ::get_Current
  IL_0273: stloc.s 6
  IL_0275: ldarg.0
  IL_0276: ldfld 0x04000E87  // RuinaModStudio.Views.QuickJumpWindow::_all
  IL_027B: ldloc.s 6
  IL_027D: callvirt 0x060012C6  // RuinaModStudio.Services.CatalogItem::get_Kind
  IL_0282: ldloc.s 6
  IL_0284: callvirt 0x060012CA  // RuinaModStudio.Services.CatalogItem::get_Name
  IL_0289: ldc.i4.s 9
  IL_028B: ldc.i4.4
  IL_028C: newobj 0x0A0000C7  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::.ctor
  IL_0291: stloc.s 7
  IL_0293: ldloca.s 7
  IL_0295: ldloc.s 6
  IL_0297: callvirt 0x060012D2  // RuinaModStudio.Services.CatalogItem::get_Origin
  IL_029C: call 0x0A0000CB  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_02A1: ldloca.s 7
  IL_02A3: ldstr 0x7000240C  // " · "
  IL_02A8: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_02AD: ldloca.s 7
  IL_02AF: ldloc.s 6
  IL_02B1: callvirt 0x060012C8  // RuinaModStudio.Services.CatalogItem::get_Id
  IL_02B6: call 0x0A0000CB  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_02BB: ldloca.s 7
  IL_02BD: ldstr 0x7000240C  // " · "
  IL_02C2: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_02C7: ldloca.s 7
  IL_02C9: ldloc.s 6
  IL_02CB: callvirt 0x060012CC  // RuinaModStudio.Services.CatalogItem::get_Summary
  IL_02D0: call 0x0A0000CB  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_02D5: ldloca.s 7
  IL_02D7: ldstr 0x7000240C  // " · "
  IL_02DC: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_02E1: ldloca.s 7
  IL_02E3: ldloc.s 6
  IL_02E5: callvirt 0x060012CE  // RuinaModStudio.Services.CatalogItem::get_Source
  IL_02EA: call 0x0A0000CB  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_02EF: ldloca.s 7
  IL_02F1: call 0x0A0000CE  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::ToStringAndClear
  IL_02F6: ldstr 0x700029D0  // "catalog"
  IL_02FB: ldloc.s 6
  IL_02FD: callvirt 0x060012C8  // RuinaModStudio.Services.CatalogItem::get_Id
  IL_0302: ldnull
  IL_0303: ldstr 0x700188DE  // "资料 · "
  IL_0308: ldloc.s 6
  IL_030A: callvirt 0x060012D2  // RuinaModStudio.Services.CatalogItem::get_Origin
  IL_030F: call 0x0A0000DE  // System.String::Concat
  IL_0314: ldloc.s 6
  IL_0316: callvirt 0x060012D0  // RuinaModStudio.Services.CatalogItem::get_Xml
  IL_031B: newobj 0x06000B2E  // RuinaModStudio.Views.QuickJumpEntry::.ctor
  IL_0320: dup
  IL_0321: ldloc.s 6
  IL_0323: callvirt 0x06000B41  // RuinaModStudio.Views.QuickJumpEntry::set_Item
  IL_0328: callvirt 0x0A000806  // ::Add
  IL_032D: ldloc.s 5
  IL_032F: callvirt 0x0A00005D  // System.Collections.IEnumerator::MoveNext
  IL_0334: brtrue IL_026C
  IL_0339: leave.s IL_0347
  IL_033B: ldloc.s 5
  IL_033D: brfalse.s IL_0346
  IL_033F: ldloc.s 5
  IL_0341: callvirt 0x0A00005F  // System.IDisposable::Dispose
  IL_0346: endfinally
  IL_0347: ldarg.0
  IL_0348: call 0x06000B54  // RuinaModStudio.Views.QuickJumpWindow::UpdateSources
  IL_034D: ldarg.0
  IL_034E: ldfld 0x04000E8E  // RuinaModStudio.Views.QuickJumpWindow::QueryText
  IL_0353: ldloc.0
  IL_0354: ldftn 0x06000B6F  // <>c__DisplayClass11_0::<.ctor>b__2
  IL_035A: newobj 0x0A000102  // ::.ctor
  IL_035F: callvirt 0x0A000103  // Avalonia.Controls.TextBox::add_TextChanged
  IL_0364: ldarg.0
  IL_0365: ldfld 0x04000E90  // RuinaModStudio.Views.QuickJumpWindow::Scope
  IL_036A: ldloc.0
  IL_036B: ldftn 0x06000B70  // <>c__DisplayClass11_0::<.ctor>b__3
  IL_0371: newobj 0x0A0001C4  // ::.ctor
  IL_0376: callvirt 0x0A00025D  // Avalonia.Controls.Primitives.SelectingItemsControl::add_SelectionChanged
  IL_037B: ldarg.0
  IL_037C: ldfld 0x04000E8F  // RuinaModStudio.Views.QuickJumpWindow::Origin
  IL_0381: ldloc.0
  IL_0382: ldftn 0x06000B71  // <>c__DisplayClass11_0::<.ctor>b__4
  IL_0388: newobj 0x0A0001C4  // ::.ctor
  IL_038D: callvirt 0x0A00025D  // Avalonia.Controls.Primitives.SelectingItemsControl::add_SelectionChanged
  IL_0392: ldarg.0
  IL_0393: ldfld 0x04000E91  // RuinaModStudio.Views.QuickJumpWindow::Star
  IL_0398: ldloc.0
  IL_0399: ldftn 0x06000B72  // <>c__DisplayClass11_0::<.ctor>b__5
  IL_039F: newobj 0x0A000157  // ::.ctor
  IL_03A4: callvirt 0x0A000245  // Avalonia.Controls.Button::add_Click
  IL_03A9: ldarg.0
  IL_03AA: ldfld 0x04000E92  // RuinaModStudio.Views.QuickJumpWindow::ClearRecent
  IL_03AF: ldloc.0
  IL_03B0: ldftn 0x06000B73  // <>c__DisplayClass11_0::<.ctor>b__6
  IL_03B6: newobj 0x0A000157  // ::.ctor
  IL_03BB: callvirt 0x0A000245  // Avalonia.Controls.Button::add_Click
  IL_03C0: ldarg.0
  IL_03C1: ldfld 0x04000E93  // RuinaModStudio.Views.QuickJumpWindow::Results
  IL_03C6: ldsfld 0x0A0001A7  // Avalonia.Input.InputElement::KeyDownEvent
  IL_03CB: ldarg.0
  IL_03CC: ldftn 0x06000B5B  // RuinaModStudio.Views.QuickJumpWindow::Results_KeyDown
  IL_03D2: newobj 0x0A0001A8  // ::.ctor
  IL_03D7: ldc.i4.2
  IL_03D8: ldc.i4.0
  IL_03D9: callvirt 0x2B00001D  // Avalonia.Interactivity.Interactive::AddHandler
  IL_03DE: ldarg.0
  IL_03DF: ldloc.0
  IL_03E0: ldftn 0x06000B74  // <>c__DisplayClass11_0::<.ctor>b__7
  IL_03E6: newobj 0x0A00006C  // System.EventHandler::.ctor
  IL_03EB: call 0x0A000302  // Avalonia.Controls.TopLevel::add_Closed
  IL_03F0: ldarg.0
  IL_03F1: ldloc.0
  IL_03F2: ldftn 0x06000B75  // <>c__DisplayClass11_0::<.ctor>b__8
  IL_03F8: newobj 0x0A00006C  // System.EventHandler::.ctor
  IL_03FD: call 0x0A00006D  // Avalonia.Controls.TopLevel::add_Opened
  IL_0402: ret
.eh.small 2 495 78 573 10 0
.eh.small 2 615 212 827 12 0
.end

.method 0x06000B54 RuinaModStudio.Views.QuickJumpWindow::UpdateSources
.header 0x3013 4 0x11000048
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04000E8F  // RuinaModStudio.Views.QuickJumpWindow::Origin
  IL_0006: callvirt 0x0A000190  // Avalonia.Controls.Primitives.SelectingItemsControl::get_SelectedItem
  IL_000B: isinst 0x01000006  // System.String
  IL_0010: stloc.0
  IL_0011: ldarg.0
  IL_0012: ldfld 0x04000E87  // RuinaModStudio.Views.QuickJumpWindow::_all
  IL_0017: ldsfld 0x04000E98  // <>c::<>9__12_0
  IL_001C: dup
  IL_001D: brtrue.s IL_0036
  IL_001F: pop
  IL_0020: ldsfld 0x04000E96  // <>c::<>9
  IL_0025: ldftn 0x06000B66  // <>c::<UpdateSources>b__12_0
  IL_002B: newobj 0x0A000807  // ::.ctor
  IL_0030: dup
  IL_0031: stsfld 0x04000E98  // <>c::<>9__12_0
  IL_0036: call 0x2B00047C  // System.Linq.Enumerable::Select
  IL_003B: call 0x2B00020C  // System.Linq.Enumerable::Distinct
  IL_0040: ldstr 0x7000D5D4  // "全部来源"
  IL_0045: call 0x2B00009C  // System.Linq.Enumerable::Prepend
  IL_004A: call 0x2B000003  // System.Linq.Enumerable::ToArray
  IL_004F: stloc.1
  IL_0050: ldarg.0
  IL_0051: ldfld 0x04000E8F  // RuinaModStudio.Views.QuickJumpWindow::Origin
  IL_0056: ldloc.1
  IL_0057: callvirt 0x0A000186  // Avalonia.Controls.ItemsControl::set_ItemsSource
  IL_005C: ldarg.0
  IL_005D: ldfld 0x04000E8F  // RuinaModStudio.Views.QuickJumpWindow::Origin
  IL_0062: ldc.i4.0
  IL_0063: ldloc.1
  IL_0064: ldloc.0
  IL_0065: call 0x2B00009D  // System.Array::IndexOf
  IL_006A: call 0x0A00019B  // System.Math::Max
  IL_006F: callvirt 0x0A000187  // Avalonia.Controls.Primitives.SelectingItemsControl::set_SelectedIndex
  IL_0074: ret
.end

.method 0x06000B55 RuinaModStudio.Views.QuickJumpWindow::Commands
.header 0x3013 10 0x0
  IL_0000: newobj 0x0A000803  // ::.ctor
  IL_0005: dup
  IL_0006: ldstr 0x700188EA  // "功能"
  IL_000B: ldstr 0x7000B5A6  // "总览"
  IL_0010: ldstr 0x70002AE4  // "项目总览"
  IL_0015: ldstr 0x700028DE  // "dashboard"
  IL_001A: ldnull
  IL_001B: ldnull
  IL_001C: ldstr 0x70003BA6  // "命令"
  IL_0021: ldstr 0x700012C1  // ""
  IL_0026: newobj 0x06000B2E  // RuinaModStudio.Views.QuickJumpEntry::.ctor
  IL_002B: callvirt 0x0A000806  // ::Add
  IL_0030: dup
  IL_0031: ldstr 0x700188EA  // "功能"
  IL_0036: ldstr 0x70002A1E  // "战斗书页编辑器"
  IL_003B: ldstr 0x700188F0  // "card dice · 编辑战斗书页与骰子"
  IL_0040: ldstr 0x700028F2  // "cards"
  IL_0045: ldnull
  IL_0046: ldnull
  IL_0047: ldstr 0x70003BA6  // "命令"
  IL_004C: ldstr 0x700012C1  // ""
  IL_0051: newobj 0x06000B2E  // RuinaModStudio.Views.QuickJumpEntry::.ctor
  IL_0056: callvirt 0x0A000806  // ::Add
  IL_005B: dup
  IL_005C: ldstr 0x700188EA  // "功能"
  IL_0061: ldstr 0x70002A2E  // "核心书页 / 角色编辑器"
  IL_0066: ldstr 0x7001891C  // "book keypage · 编辑核心书页、抗性与被动"
  IL_006B: ldstr 0x70002966  // "keypages"
  IL_0070: ldnull
  IL_0071: ldnull
  IL_0072: ldstr 0x70003BA6  // "命令"
  IL_0077: ldstr 0x700012C1  // ""
  IL_007C: newobj 0x06000B2E  // RuinaModStudio.Views.QuickJumpEntry::.ctor
  IL_0081: callvirt 0x0A000806  // ::Add
  IL_0086: dup
  IL_0087: ldstr 0x700188EA  // "功能"
  IL_008C: ldstr 0x70002A48  // "接待编辑器"
  IL_0091: ldstr 0x70018954  // "stage deck enemy · 接待、敌人、牌组、掉落、战斗台词与书页故事"
  IL_0096: ldstr 0x7000298A  // "receptions"
  IL_009B: ldnull
  IL_009C: ldnull
  IL_009D: ldstr 0x70003BA6  // "命令"
  IL_00A2: ldstr 0x700012C1  // ""
  IL_00A7: newobj 0x06000B2E  // RuinaModStudio.Views.QuickJumpEntry::.ctor
  IL_00AC: callvirt 0x0A000806  // ::Add
  IL_00B1: dup
  IL_00B2: ldstr 0x700188EA  // "功能"
  IL_00B7: ldstr 0x70002A54  // "被动能力编辑器"
  IL_00BC: ldstr 0x700189A6  // "passive · 编辑被动效果"
  IL_00C1: ldstr 0x70002978  // "passives"
  IL_00C6: ldnull
  IL_00C7: ldnull
  IL_00C8: ldstr 0x70003BA6  // "命令"
  IL_00CD: ldstr 0x700012C1  // ""
  IL_00D2: newobj 0x06000B2E  // RuinaModStudio.Views.QuickJumpEntry::.ctor
  IL_00D7: callvirt 0x0A000806  // ::Add
  IL_00DC: dup
  IL_00DD: ldstr 0x700188EA  // "功能"
  IL_00E2: ldstr 0x70002A64  // "C# 效果工坊"
  IL_00E7: ldstr 0x700189C8  // "生成与编辑效果脚本"
  IL_00EC: ldstr 0x700029A0  // "code"
  IL_00F1: ldnull
  IL_00F2: ldnull
  IL_00F3: ldstr 0x70003BA6  // "命令"
  IL_00F8: ldstr 0x700012C1  // ""
  IL_00FD: newobj 0x06000B2E  // RuinaModStudio.Views.QuickJumpEntry::.ctor
  IL_0102: callvirt 0x0A000806  // ::Add
  IL_0107: dup
  IL_0108: ldstr 0x700188EA  // "功能"
  IL_010D: ldstr 0x70002A74  // "XML 工作台"
  IL_0112: ldstr 0x700189DC  // "直接编辑 XML"
  IL_0117: ldstr 0x7000149B  // "xml"
  IL_011C: ldnull
  IL_011D: ldnull
  IL_011E: ldstr 0x70003BA6  // "命令"
  IL_0123: ldstr 0x700012C1  // ""
  IL_0128: newobj 0x06000B2E  // RuinaModStudio.Views.QuickJumpEntry::.ctor
  IL_012D: callvirt 0x0A000806  // ::Add
  IL_0132: dup
  IL_0133: ldstr 0x700188EA  // "功能"
  IL_0138: ldstr 0x70002A8E  // "可视化效果"
  IL_013D: ldstr 0x700189EE  // "组合规则和模拟被动"
  IL_0142: ldstr 0x700029B8  // "rules"
  IL_0147: ldnull
  IL_0148: ldnull
  IL_0149: ldstr 0x70003BA6  // "命令"
  IL_014E: ldstr 0x700012C1  // ""
  IL_0153: newobj 0x06000B2E  // RuinaModStudio.Views.QuickJumpEntry::.ctor
  IL_0158: callvirt 0x0A000806  // ::Add
  IL_015D: dup
  IL_015E: ldstr 0x700188EA  // "功能"
  IL_0163: ldstr 0x70002A9A  // "剧情编排"
  IL_0168: ldstr 0x70018A02  // "编辑对白、背景、音乐和滤镜"
  IL_016D: ldstr 0x700029C4  // "story"
  IL_0172: ldnull
  IL_0173: ldnull
  IL_0174: ldstr 0x70003BA6  // "命令"
  IL_0179: ldstr 0x700012C1  // ""
  IL_017E: newobj 0x06000B2E  // RuinaModStudio.Views.QuickJumpEntry::.ctor
  IL_0183: callvirt 0x0A000806  // ::Add
  IL_0188: dup
  IL_0189: ldstr 0x700188EA  // "功能"
  IL_018E: ldstr 0x70002AA4  // "数据浏览器"
  IL_0193: ldstr 0x70018A1E  // "检索原版与本地 MOD"
  IL_0198: ldstr 0x700029D0  // "catalog"
  IL_019D: ldnull
  IL_019E: ldnull
  IL_019F: ldstr 0x70003BA6  // "命令"
  IL_01A4: ldstr 0x700012C1  // ""
  IL_01A9: newobj 0x06000B2E  // RuinaModStudio.Views.QuickJumpEntry::.ctor
  IL_01AE: callvirt 0x0A000806  // ::Add
  IL_01B3: dup
  IL_01B4: ldstr 0x700188EA  // "功能"
  IL_01B9: ldstr 0x70002A84  // "资源管理"
  IL_01BE: ldstr 0x70018A36  // "浏览项目图片资源"
  IL_01C3: ldstr 0x700029AA  // "assets"
  IL_01C8: ldnull
  IL_01C9: ldnull
  IL_01CA: ldstr 0x70003BA6  // "命令"
  IL_01CF: ldstr 0x700012C1  // ""
  IL_01D4: newobj 0x06000B2E  // RuinaModStudio.Views.QuickJumpEntry::.ctor
  IL_01D9: callvirt 0x0A000806  // ::Add
  IL_01DE: dup
  IL_01DF: ldstr 0x700188EA  // "功能"
  IL_01E4: ldstr 0x70002AB0  // "项目检查"
  IL_01E9: ldstr 0x70018A48  // "运行静态检查"
  IL_01EE: ldstr 0x700029E0  // "check"
  IL_01F3: ldnull
  IL_01F4: ldnull
  IL_01F5: ldstr 0x70003BA6  // "命令"
  IL_01FA: ldstr 0x700012C1  // ""
  IL_01FF: newobj 0x06000B2E  // RuinaModStudio.Views.QuickJumpEntry::.ctor
  IL_0204: callvirt 0x0A000806  // ::Add
  IL_0209: dup
  IL_020A: ldstr 0x700188EA  // "功能"
  IL_020F: ldstr 0x70018A56  // "批量编辑"
  IL_0214: ldstr 0x70018A60  // "批量修改书页条目"
  IL_0219: ldstr 0x70011BF7  // "batch"
  IL_021E: ldnull
  IL_021F: ldnull
  IL_0220: ldstr 0x70003BA6  // "命令"
  IL_0225: ldstr 0x700012C1  // ""
  IL_022A: newobj 0x06000B2E  // RuinaModStudio.Views.QuickJumpEntry::.ctor
  IL_022F: callvirt 0x0A000806  // ::Add
  IL_0234: dup
  IL_0235: ldstr 0x700188EA  // "功能"
  IL_023A: ldstr 0x70018A72  // "引用追踪"
  IL_023F: ldstr 0x70018A7C  // "查看条目引用关系"
  IL_0244: ldstr 0x70011BE1  // "references"
  IL_0249: ldnull
  IL_024A: ldnull
  IL_024B: ldstr 0x70003BA6  // "命令"
  IL_0250: ldstr 0x700012C1  // ""
  IL_0255: newobj 0x06000B2E  // RuinaModStudio.Views.QuickJumpEntry::.ctor
  IL_025A: callvirt 0x0A000806  // ::Add
  IL_025F: dup
  IL_0260: ldstr 0x700188EA  // "功能"
  IL_0265: ldstr 0x70018A8E  // "项目差异对比"
  IL_026A: ldstr 0x70018A9C  // "对比项目与备份 ZIP"
  IL_026F: ldstr 0x70011BD7  // "diff"
  IL_0274: ldnull
  IL_0275: ldnull
  IL_0276: ldstr 0x70003BA6  // "命令"
  IL_027B: ldstr 0x700012C1  // ""
  IL_0280: newobj 0x06000B2E  // RuinaModStudio.Views.QuickJumpEntry::.ctor
  IL_0285: callvirt 0x0A000806  // ::Add
  IL_028A: dup
  IL_028B: ldstr 0x700188EA  // "功能"
  IL_0290: ldstr 0x70018AB4  // "封面与插图"
  IL_0295: ldstr 0x70018AC0  // "编辑封面与插图"
  IL_029A: ldstr 0x70011BC7  // "artwork"
  IL_029F: ldnull
  IL_02A0: ldnull
  IL_02A1: ldstr 0x70003BA6  // "命令"
  IL_02A6: ldstr 0x700012C1  // ""
  IL_02AB: newobj 0x06000B2E  // RuinaModStudio.Views.QuickJumpEntry::.ctor
  IL_02B0: callvirt 0x0A000806  // ::Add
  IL_02B5: dup
  IL_02B6: ldstr 0x700188EA  // "功能"
  IL_02BB: ldstr 0x70002ABA  // "打包与发布"
  IL_02C0: ldstr 0x70018AD0  // "备份与打包项目"
  IL_02C5: ldstr 0x700029EC  // "publish"
  IL_02CA: ldnull
  IL_02CB: ldnull
  IL_02CC: ldstr 0x70003BA6  // "命令"
  IL_02D1: ldstr 0x700012C1  // ""
  IL_02D6: newobj 0x06000B2E  // RuinaModStudio.Views.QuickJumpEntry::.ctor
  IL_02DB: callvirt 0x0A000806  // ::Add
  IL_02E0: dup
  IL_02E1: ldstr 0x700188EA  // "功能"
  IL_02E6: ldstr 0x70002AC6  // "我的模板库"
  IL_02EB: ldstr 0x700156B2  // "复用模板"
  IL_02F0: ldstr 0x700029FC  // "library"
  IL_02F5: ldnull
  IL_02F6: ldnull
  IL_02F7: ldstr 0x70003BA6  // "命令"
  IL_02FC: ldstr 0x700012C1  // ""
  IL_0301: newobj 0x06000B2E  // RuinaModStudio.Views.QuickJumpEntry::.ctor
  IL_0306: callvirt 0x0A000806  // ::Add
  IL_030B: dup
  IL_030C: ldstr 0x700188EA  // "功能"
  IL_0311: ldstr 0x70002AD2  // "偏好设置"
  IL_0316: ldstr 0x70018AE0  // "主题与编辑器设置"
  IL_031B: ldstr 0x70002A0C  // "settings"
  IL_0320: ldnull
  IL_0321: ldnull
  IL_0322: ldstr 0x70003BA6  // "命令"
  IL_0327: ldstr 0x700012C1  // ""
  IL_032C: newobj 0x06000B2E  // RuinaModStudio.Views.QuickJumpEntry::.ctor
  IL_0331: callvirt 0x0A000806  // ::Add
  IL_0336: ret
.end

.method 0x06000B56 RuinaModStudio.Views.QuickJumpWindow::ProjectEntries
.header 0x301b 9 0x1100036e
  IL_0000: newobj 0x06000B7B  // <>c__DisplayClass14_0::.ctor
  IL_0005: stloc.0
  IL_0006: ldloc.0
  IL_0007: ldarg.0
  IL_0008: stfld 0x04000EAA  // <>c__DisplayClass14_0::project
  IL_000D: newobj 0x0A000803  // ::.ctor
  IL_0012: stloc.1
  IL_0013: newobj 0x06000D1D  // RuinaModStudio.Services.ModProjectService::.ctor
  IL_0018: stloc.2
  IL_0019: ldloc.2
  IL_001A: ldloc.0
  IL_001B: ldfld 0x04000EAA  // <>c__DisplayClass14_0::project
  IL_0020: callvirt 0x06000CDF  // RuinaModStudio.Services.ModProjectService::ReadGraph
  IL_0025: ldfld 0x04001417  // RuinaModStudio.Services.RecordGraph::Rows
  IL_002A: callvirt 0x0A000808  // ::GetEnumerator
  IL_002F: stloc.3
  IL_0030: br IL_0141
  IL_0035: newobj 0x06000B7D  // <>c__DisplayClass14_1::.ctor
  IL_003A: stloc.s 4
  IL_003C: ldloca.s 3
  IL_003E: call 0x0A000809  // ::get_Current
  IL_0043: stloc.s 6
  IL_0045: ldloca.s 6
  IL_0047: ldloca.s 7
  IL_0049: ldloca.s 8
  IL_004B: call 0x0A00080A  // ::Deconstruct
  IL_0050: ldloc.s 4
  IL_0052: ldloc.s 7
  IL_0054: stfld 0x04000EAB  // <>c__DisplayClass14_1::key
  IL_0059: ldloc.s 8
  IL_005B: stloc.s 5
  IL_005D: ldarga.s 2
  IL_005F: call 0x0A00075C  // System.Threading.CancellationToken::ThrowIfCancellationRequested
  IL_0064: ldsfld 0x0400138B  // RuinaModStudio.Services.InvitationTable::Tables
  IL_0069: ldloc.s 4
  IL_006B: ldftn 0x06000B7E  // <>c__DisplayClass14_1::<ProjectEntries>b__1
  IL_0071: newobj 0x0A000340  // ::.ctor
  IL_0076: call 0x2B00047D  // System.Linq.Enumerable::FirstOrDefault
  IL_007B: stloc.s 9
  IL_007D: ldarg.1
  IL_007E: ldloc.s 9
  IL_0080: ldnull
  IL_0081: call 0x06001330  // RuinaModStudio.Services.InvitationTable::op_Equality
  IL_0086: brtrue.s IL_008F
  IL_0088: ldstr 0x7000298A  // "receptions"
  IL_008D: br.s IL_009B
  IL_008F: ldloc.s 4
  IL_0091: ldfld 0x04000EAB  // <>c__DisplayClass14_1::key
  IL_0096: callvirt 0x060014C7  // RuinaModStudio.Services.RecordKey::get_Kind
  IL_009B: callvirt 0x0A00080B  // ::Invoke
  IL_00A0: brfalse IL_0141
  IL_00A5: ldloc.1
  IL_00A6: ldloc.s 4
  IL_00A8: ldfld 0x04000EAB  // <>c__DisplayClass14_1::key
  IL_00AD: callvirt 0x060014C7  // RuinaModStudio.Services.RecordKey::get_Kind
  IL_00B2: ldloc.s 5
  IL_00B4: ldfld 0x0A00034A  // ::Item1
  IL_00B9: call 0x0A0000F8  // System.String::IsNullOrWhiteSpace
  IL_00BE: brtrue.s IL_00C9
  IL_00C0: ldloc.s 5
  IL_00C2: ldfld 0x0A00034A  // ::Item1
  IL_00C7: br.s IL_00D5
  IL_00C9: ldloc.s 4
  IL_00CB: ldfld 0x04000EAB  // <>c__DisplayClass14_1::key
  IL_00D0: callvirt 0x060014C5  // RuinaModStudio.Services.RecordKey::get_Id
  IL_00D5: ldloc.s 4
  IL_00D7: ldfld 0x04000EAB  // <>c__DisplayClass14_1::key
  IL_00DC: callvirt 0x060014C5  // RuinaModStudio.Services.RecordKey::get_Id
  IL_00E1: ldstr 0x7000240C  // " · "
  IL_00E6: ldloc.0
  IL_00E7: ldfld 0x04000EAA  // <>c__DisplayClass14_0::project
  IL_00EC: callvirt 0x06001A78  // RuinaModStudio.Models.ModProject::get_Title
  IL_00F1: call 0x0A00016E  // System.String::Concat
  IL_00F6: ldloc.s 9
  IL_00F8: ldnull
  IL_00F9: call 0x06001330  // RuinaModStudio.Services.InvitationTable::op_Equality
  IL_00FE: brtrue.s IL_0107
  IL_0100: ldstr 0x7000298A  // "receptions"
  IL_0105: br.s IL_010C
  IL_0107: ldstr 0x70003B9A  // "entry"
  IL_010C: ldloc.s 4
  IL_010E: ldfld 0x04000EAB  // <>c__DisplayClass14_1::key
  IL_0113: callvirt 0x060014C5  // RuinaModStudio.Services.RecordKey::get_Id
  IL_0118: ldloc.s 9
  IL_011A: brtrue.s IL_011F
  IL_011C: ldnull
  IL_011D: br.s IL_0126
  IL_011F: ldloc.s 9
  IL_0121: call 0x06001314  // RuinaModStudio.Services.InvitationTable::get_Key
  IL_0126: ldstr 0x70011D4D  // "当前工程"
  IL_012B: ldloc.s 5
  IL_012D: ldfld 0x0A00040C  // ::Item2
  IL_0132: callvirt 0x0A00001C  // System.Object::ToString
  IL_0137: newobj 0x06000B2E  // RuinaModStudio.Views.QuickJumpEntry::.ctor
  IL_013C: callvirt 0x0A000806  // ::Add
  IL_0141: ldloca.s 3
  IL_0143: call 0x0A00080C  // ::MoveNext
  IL_0148: brtrue IL_0035
  IL_014D: leave.s IL_015D
  IL_014F: ldloca.s 3
  IL_0151: constrained. 0x1B000258
  IL_0157: callvirt 0x0A00005F  // System.IDisposable::Dispose
  IL_015C: endfinally
  IL_015D: leave IL_0253
  IL_0162: isinst 0x01000059  // System.Exception
  IL_0167: dup
  IL_0168: brtrue.s IL_016E
  IL_016A: pop
  IL_016B: ldc.i4.0
  IL_016C: br.s IL_01A1
  IL_016E: stloc.s 10
  IL_0170: ldloc.s 10
  IL_0172: isinst 0x01000134  // System.IO.IOException
  IL_0177: brtrue.s IL_0194
  IL_0179: ldloc.s 10
  IL_017B: isinst 0x01000078  // System.IO.InvalidDataException
  IL_0180: brtrue.s IL_0194
  IL_0182: ldloc.s 10
  IL_0184: isinst 0x01000077  // System.Xml.XmlException
  IL_0189: brtrue.s IL_0194
  IL_018B: ldloc.s 10
  IL_018D: isinst 0x01000149  // System.UnauthorizedAccessException
  IL_0192: brfalse.s IL_0199
  IL_0194: ldc.i4.1
  IL_0195: stloc.s 11
  IL_0197: br.s IL_019C
  IL_0199: ldc.i4.0
  IL_019A: stloc.s 11
  IL_019C: ldloc.s 11
  IL_019E: ldc.i4.0
  IL_019F: cgt.un
  IL_01A1: endfilter
  IL_01A3: pop
  IL_01A4: ldloc.0
  IL_01A5: ldfld 0x04000EAA  // <>c__DisplayClass14_0::project
  IL_01AA: callvirt 0x06001A76  // RuinaModStudio.Models.ModProject::get_RootPath
  IL_01AF: ldarg.2
  IL_01B0: ldnull
  IL_01B1: ldnull
  IL_01B2: call 0x060012F5  // RuinaModStudio.Services.GameCatalog::FromMod
  IL_01B7: callvirt 0x060012E1  // RuinaModStudio.Services.CatalogResult::get_Items
  IL_01BC: ldsfld 0x04000E99  // <>c::<>9__14_2
  IL_01C1: dup
  IL_01C2: brtrue.s IL_01DB
  IL_01C4: pop
  IL_01C5: ldsfld 0x04000E96  // <>c::<>9
  IL_01CA: ldftn 0x06000B67  // <>c::<ProjectEntries>b__14_2
  IL_01D0: newobj 0x0A000307  // ::.ctor
  IL_01D5: dup
  IL_01D6: stsfld 0x04000E99  // <>c::<>9__14_2
  IL_01DB: call 0x2B000090  // System.Linq.Enumerable::Where
  IL_01E0: callvirt 0x0A000584  // ::GetEnumerator
  IL_01E5: stloc.s 12
  IL_01E7: br.s IL_023A
  IL_01E9: ldloc.s 12
  IL_01EB: callvirt 0x0A000585  // ::get_Current
  IL_01F0: stloc.s 13
  IL_01F2: ldarg.1
  IL_01F3: ldloc.s 13
  IL_01F5: callvirt 0x060012C6  // RuinaModStudio.Services.CatalogItem::get_Kind
  IL_01FA: callvirt 0x0A00080B  // ::Invoke
  IL_01FF: brfalse.s IL_023A
  IL_0201: ldloc.1
  IL_0202: ldloc.s 13
  IL_0204: callvirt 0x060012C6  // RuinaModStudio.Services.CatalogItem::get_Kind
  IL_0209: ldloc.s 13
  IL_020B: callvirt 0x060012CA  // RuinaModStudio.Services.CatalogItem::get_Name
  IL_0210: ldloc.s 13
  IL_0212: callvirt 0x060012C8  // RuinaModStudio.Services.CatalogItem::get_Id
  IL_0217: ldstr 0x70003B9A  // "entry"
  IL_021C: ldloc.s 13
  IL_021E: callvirt 0x060012C8  // RuinaModStudio.Services.CatalogItem::get_Id
  IL_0223: ldnull
  IL_0224: ldstr 0x70011D4D  // "当前工程"
  IL_0229: ldloc.s 13
  IL_022B: callvirt 0x060012D0  // RuinaModStudio.Services.CatalogItem::get_Xml
  IL_0230: newobj 0x06000B2E  // RuinaModStudio.Views.QuickJumpEntry::.ctor
  IL_0235: callvirt 0x0A000806  // ::Add
  IL_023A: ldloc.s 12
  IL_023C: callvirt 0x0A00005D  // System.Collections.IEnumerator::MoveNext
  IL_0241: brtrue.s IL_01E9
  IL_0243: leave.s IL_0251
  IL_0245: ldloc.s 12
  IL_0247: brfalse.s IL_0250
  IL_0249: ldloc.s 12
  IL_024B: callvirt 0x0A00005F  // System.IDisposable::Dispose
  IL_0250: endfinally
  IL_0251: leave.s IL_0253
  IL_0253: ldloc.0
  IL_0254: ldfld 0x04000EAA  // <>c__DisplayClass14_0::project
  IL_0259: callvirt 0x06001A76  // RuinaModStudio.Models.ModProject::get_RootPath
  IL_025E: call 0x06000CED  // RuinaModStudio.Services.ModProjectService::EnumerateProjectFiles
  IL_0263: callvirt 0x0A00028A  // ::GetEnumerator
  IL_0268: stloc.s 14
  IL_026A: br IL_0356
  IL_026F: ldloc.s 14
  IL_0271: callvirt 0x0A00028B  // ::get_Current
  IL_0276: stloc.s 15
  IL_0278: ldarga.s 2
  IL_027A: call 0x0A00075C  // System.Threading.CancellationToken::ThrowIfCancellationRequested
  IL_027F: ldloc.0
  IL_0280: ldfld 0x04000EAA  // <>c__DisplayClass14_0::project
  IL_0285: callvirt 0x06001A76  // RuinaModStudio.Models.ModProject::get_RootPath
  IL_028A: ldloc.s 15
  IL_028C: call 0x0A000353  // System.IO.Path::GetRelativePath
  IL_0291: stloc.s 16
  IL_0293: ldloc.s 16
  IL_0295: ldc.i4.s 92
  IL_0297: ldc.i4.s 47
  IL_0299: callvirt 0x0A00016F  // System.String::Replace
  IL_029E: ldstr 0x70018AF2  // "Resource/"
  IL_02A3: ldc.i4.5
  IL_02A4: callvirt 0x0A0006DB  // System.String::StartsWith
  IL_02A9: brfalse.s IL_02B4
  IL_02AB: ldstr 0x700029AA  // "assets"
  IL_02B0: stloc.s 18
  IL_02B2: br.s IL_02FD
  IL_02B4: ldloc.s 15
  IL_02B6: call 0x0A0002F9  // System.IO.Path::GetExtension
  IL_02BB: callvirt 0x0A0002FA  // System.String::ToLowerInvariant
  IL_02C0: stloc.s 20
  IL_02C2: ldloc.s 20
  IL_02C4: ldstr 0x70002928  // ".xml"
  IL_02C9: call 0x0A000062  // System.String::op_Equality
  IL_02CE: brtrue.s IL_02E0
  IL_02D0: ldloc.s 20
  IL_02D2: ldstr 0x70002920  // ".cs"
  IL_02D7: call 0x0A000062  // System.String::op_Equality
  IL_02DC: brtrue.s IL_02E9
  IL_02DE: br.s IL_02F2
  IL_02E0: ldstr 0x7000149B  // "xml"
  IL_02E5: stloc.s 19
  IL_02E7: br.s IL_02F9
  IL_02E9: ldstr 0x700029A0  // "code"
  IL_02EE: stloc.s 19
  IL_02F0: br.s IL_02F9
  IL_02F2: ldstr 0x700012C1  // ""
  IL_02F7: stloc.s 19
  IL_02F9: ldloc.s 19
  IL_02FB: stloc.s 18
  IL_02FD: ldloc.s 18
  IL_02FF: stloc.s 17
  IL_0301: ldloc.s 17
  IL_0303: callvirt 0x0A0000D0  // System.String::get_Length
  IL_0308: ldc.i4.0
  IL_0309: ble.s IL_0356
  IL_030B: ldarg.1
  IL_030C: ldloc.s 17
  IL_030E: callvirt 0x0A00080B  // ::Invoke
  IL_0313: brfalse.s IL_0356
  IL_0315: ldloc.1
  IL_0316: ldloc.s 17
  IL_0318: ldstr 0x700029AA  // "assets"
  IL_031D: call 0x0A000062  // System.String::op_Equality
  IL_0322: brtrue.s IL_032B
  IL_0324: ldstr 0x70018B06  // "文件"
  IL_0329: br.s IL_0330
  IL_032B: ldstr 0x7000B1A8  // "资源"
  IL_0330: ldloc.s 15
  IL_0332: call 0x0A0000E0  // System.IO.Path::GetFileName
  IL_0337: ldloc.s 16
  IL_0339: ldstr 0x70011BA5  // "openFile"
  IL_033E: ldloc.s 16
  IL_0340: ldloc.s 17
  IL_0342: ldstr 0x70018B0C  // "工程文件"
  IL_0347: ldstr 0x700012C1  // ""
  IL_034C: newobj 0x06000B2E  // RuinaModStudio.Views.QuickJumpEntry::.ctor
  IL_0351: callvirt 0x0A000806  // ::Add
  IL_0356: ldloc.s 14
  IL_0358: callvirt 0x0A00005D  // System.Collections.IEnumerator::MoveNext
  IL_035D: brtrue IL_026F
  IL_0362: leave.s IL_0370
  IL_0364: ldloc.s 14
  IL_0366: brfalse.s IL_036F
  IL_0368: ldloc.s 14
  IL_036A: callvirt 0x0A00005F  // System.IDisposable::Dispose
  IL_036F: endfinally
  IL_0370: ldloc.1
  IL_0371: ldloc.0
  IL_0372: ldftn 0x06000B7C  // <>c__DisplayClass14_0::<ProjectEntries>b__0
  IL_0378: newobj 0x0A00080D  // ::.ctor
  IL_037D: call 0x2B00047E  // System.Linq.Enumerable::Select
  IL_0382: call 0x2B00047F  // System.Linq.Enumerable::ToList
  IL_0387: ret
.eh.fat 2 48 287 335 14 0
.eh.fat 2 487 94 581 12 0
.eh.fat 1 25 329 419 176 354
.eh.fat 2 618 250 868 12 0
.end

.method 0x06000B57 RuinaModStudio.Views.QuickJumpWindow::ApplyFilter
.header 0x3013 2 0x1100036f
  IL_0000: ldloca.s 0
  IL_0002: call 0x0A00010F  // System.Runtime.CompilerServices.AsyncVoidMethodBuilder::Create
  IL_0007: stfld 0x04000EB3  // <ApplyFilter>d__15::<>t__builder
  IL_000C: ldloca.s 0
  IL_000E: ldarg.0
  IL_000F: stfld 0x04000EB4  // <ApplyFilter>d__15::<>4__this
  IL_0014: ldloca.s 0
  IL_0016: ldc.i4.m1
  IL_0017: stfld 0x04000EB2  // <ApplyFilter>d__15::<>1__state
  IL_001C: ldloca.s 0
  IL_001E: ldflda 0x04000EB3  // <ApplyFilter>d__15::<>t__builder
  IL_0023: ldloca.s 0
  IL_0025: call 0x2B000480  // System.Runtime.CompilerServices.AsyncVoidMethodBuilder::Start
  IL_002A: ret
.end

.method 0x06000B58 RuinaModStudio.Views.QuickJumpWindow::UpdateStar
.header 0x3013 3 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04000E91  // RuinaModStudio.Views.QuickJumpWindow::Star
  IL_0006: ldarg.0
  IL_0007: call 0x06000B59  // RuinaModStudio.Views.QuickJumpWindow::get_Selected
  IL_000C: ldnull
  IL_000D: call 0x06000B48  // RuinaModStudio.Views.QuickJumpEntry::op_Inequality
  IL_0012: callvirt 0x0A00015B  // Avalonia.Input.InputElement::set_IsEnabled
  IL_0017: ldarg.0
  IL_0018: ldfld 0x04000E91  // RuinaModStudio.Views.QuickJumpWindow::Star
  IL_001D: ldarg.0
  IL_001E: call 0x06000B59  // RuinaModStudio.Views.QuickJumpWindow::get_Selected
  IL_0023: ldnull
  IL_0024: call 0x06000B48  // RuinaModStudio.Views.QuickJumpEntry::op_Inequality
  IL_0029: brfalse.s IL_0048
  IL_002B: ldarg.0
  IL_002C: ldfld 0x04000E88  // RuinaModStudio.Views.QuickJumpWindow::_settings
  IL_0031: callvirt 0x06001A8F  // RuinaModStudio.Models.UserSettings::get_JumpFavorites
  IL_0036: ldarg.0
  IL_0037: call 0x06000B59  // RuinaModStudio.Views.QuickJumpWindow::get_Selected
  IL_003C: callvirt 0x06000B44  // RuinaModStudio.Views.QuickJumpEntry::get_Key
  IL_0041: callvirt 0x0A00042A  // ::Contains
  IL_0046: brtrue.s IL_004F
  IL_0048: ldstr 0x70011DA1  // "收藏"
  IL_004D: br.s IL_0054
  IL_004F: ldstr 0x70018B16  // "取消收藏"
  IL_0054: callvirt 0x0A000125  // Avalonia.Controls.ContentControl::set_Content
  IL_0059: ret
.end

.method 0x06000B59 RuinaModStudio.Views.QuickJumpWindow::get_Selected
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04000E93  // RuinaModStudio.Views.QuickJumpWindow::Results
  IL_0006: callvirt 0x0A000190  // Avalonia.Controls.Primitives.SelectingItemsControl::get_SelectedItem
  IL_000B: isinst 0x02000269  // RuinaModStudio.Views.QuickJumpEntry
  IL_0010: ret
.end

.method 0x06000B5A RuinaModStudio.Views.QuickJumpWindow::Query_KeyDown
.header 0x2 8 0x0
  IL_0000: ldarg.2
  IL_0001: callvirt 0x0A0001D1  // Avalonia.Input.KeyEventArgs::get_Key
  IL_0006: ldc.i4.6
  IL_0007: bne.un.s IL_001F
  IL_0009: ldarg.0
  IL_000A: call 0x06000B59  // RuinaModStudio.Views.QuickJumpWindow::get_Selected
  IL_000F: brfalse.s IL_001F
  IL_0011: ldarg.2
  IL_0012: ldc.i4.1
  IL_0013: callvirt 0x0A0001D2  // Avalonia.Interactivity.RoutedEventArgs::set_Handled
  IL_0018: ldarg.0
  IL_0019: call 0x06000B5E  // RuinaModStudio.Views.QuickJumpWindow::Accept
  IL_001E: ret
  IL_001F: ldarg.2
  IL_0020: callvirt 0x0A0001D1  // Avalonia.Input.KeyEventArgs::get_Key
  IL_0025: ldc.i4.s 26
  IL_0027: bne.un.s IL_003E
  IL_0029: ldarg.2
  IL_002A: ldc.i4.1
  IL_002B: callvirt 0x0A0001D2  // Avalonia.Interactivity.RoutedEventArgs::set_Handled
  IL_0030: ldarg.0
  IL_0031: ldfld 0x04000E93  // RuinaModStudio.Views.QuickJumpWindow::Results
  IL_0036: ldc.i4.0
  IL_0037: ldc.i4.0
  IL_0038: callvirt 0x0A000115  // Avalonia.Input.InputElement::Focus
  IL_003D: pop
  IL_003E: ret
.end

.method 0x06000B5B RuinaModStudio.Views.QuickJumpWindow::Results_KeyDown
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
  IL_0012: call 0x06000B5E  // RuinaModStudio.Views.QuickJumpWindow::Accept
  IL_0017: ret
.end

.method 0x06000B5C RuinaModStudio.Views.QuickJumpWindow::Results_DoubleTapped
.header 0x3013 1 0x11000161
  IL_0000: ldarg.2
  IL_0001: callvirt 0x0A000766  // Avalonia.Interactivity.RoutedEventArgs::get_Source
  IL_0006: isinst 0x010000A7  // Avalonia.Controls.Control
  IL_000B: stloc.0
  IL_000C: ldloc.0
  IL_000D: brfalse.s IL_0022
  IL_000F: ldloc.0
  IL_0010: callvirt 0x0A0001D6  // Avalonia.StyledElement::get_DataContext
  IL_0015: isinst 0x02000269  // RuinaModStudio.Views.QuickJumpEntry
  IL_001A: brfalse.s IL_0022
  IL_001C: ldarg.0
  IL_001D: call 0x06000B5E  // RuinaModStudio.Views.QuickJumpWindow::Accept
  IL_0022: ret
.end

.method 0x06000B5D RuinaModStudio.Views.QuickJumpWindow::Results_SelectionChanged
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x06000B58  // RuinaModStudio.Views.QuickJumpWindow::UpdateStar
  IL_0006: ret
.end

.method 0x06000B5E RuinaModStudio.Views.QuickJumpWindow::Accept
.header 0x3013 3 0x11000370
  IL_0000: ldarg.0
  IL_0001: call 0x06000B59  // RuinaModStudio.Views.QuickJumpWindow::get_Selected
  IL_0006: stloc.0
  IL_0007: ldloc.0
  IL_0008: brtrue.s IL_000B
  IL_000A: ret
  IL_000B: ldarg.0
  IL_000C: ldfld 0x04000E92  // RuinaModStudio.Views.QuickJumpWindow::ClearRecent
  IL_0011: callvirt 0x0A00026C  // Avalonia.Visual::get_IsVisible
  IL_0016: brfalse.s IL_006F
  IL_0018: ldarg.0
  IL_0019: ldfld 0x04000E88  // RuinaModStudio.Views.QuickJumpWindow::_settings
  IL_001E: callvirt 0x06001A91  // RuinaModStudio.Models.UserSettings::get_JumpRecent
  IL_0023: ldloc.0
  IL_0024: callvirt 0x06000B44  // RuinaModStudio.Views.QuickJumpEntry::get_Key
  IL_0029: callvirt 0x0A000628  // ::Remove
  IL_002E: pop
  IL_002F: ldarg.0
  IL_0030: ldfld 0x04000E88  // RuinaModStudio.Views.QuickJumpWindow::_settings
  IL_0035: callvirt 0x06001A91  // RuinaModStudio.Models.UserSettings::get_JumpRecent
  IL_003A: ldc.i4.0
  IL_003B: ldloc.0
  IL_003C: callvirt 0x06000B44  // RuinaModStudio.Views.QuickJumpEntry::get_Key
  IL_0041: callvirt 0x0A00080E  // ::Insert
  IL_0046: ldarg.0
  IL_0047: ldfld 0x04000E88  // RuinaModStudio.Views.QuickJumpWindow::_settings
  IL_004C: ldarg.0
  IL_004D: ldfld 0x04000E88  // RuinaModStudio.Views.QuickJumpWindow::_settings
  IL_0052: callvirt 0x06001A91  // RuinaModStudio.Models.UserSettings::get_JumpRecent
  IL_0057: ldc.i4.s 30
  IL_0059: call 0x2B000099  // System.Linq.Enumerable::Take
  IL_005E: call 0x2B000036  // System.Linq.Enumerable::ToList
  IL_0063: callvirt 0x06001A92  // RuinaModStudio.Models.UserSettings::set_JumpRecent
  IL_0068: ldarg.0
  IL_0069: ldc.i4.1
  IL_006A: call 0x06000B51  // RuinaModStudio.Views.QuickJumpWindow::set_Changed
  IL_006F: ldarg.0
  IL_0070: ldloc.0
  IL_0071: call 0x0A000160  // Avalonia.Controls.Window::Close
  IL_0076: ret
.end

.method 0x06000B60 RuinaModStudio.Views.QuickJumpWindow::InitializeComponent
.header 0x3013 3 0x11000018
  IL_0000: ldarg.1
  IL_0001: brfalse.s IL_0009
  IL_0003: ldarg.0
  IL_0004: call 0x06000B62  // RuinaModStudio.Views.QuickJumpWindow::!XamlIlPopulateTrampoline
  IL_0009: ldarg.0
  IL_000A: call 0x0A000112  // Avalonia.Controls.NameScopeExtensions::FindNameScope
  IL_000F: stloc.0
  IL_0010: ldarg.0
  IL_0011: ldloc.0
  IL_0012: brtrue.s IL_0017
  IL_0014: ldnull
  IL_0015: br.s IL_0022
  IL_0017: ldloc.0
  IL_0018: ldstr 0x70018494  // "QueryText"
  IL_001D: call 0x2B000012  // Avalonia.Controls.NameScopeExtensions::Find
  IL_0022: stfld 0x04000E8E  // RuinaModStudio.Views.QuickJumpWindow::QueryText
  IL_0027: ldarg.0
  IL_0028: ldloc.0
  IL_0029: brtrue.s IL_002E
  IL_002B: ldnull
  IL_002C: br.s IL_0039
  IL_002E: ldloc.0
  IL_002F: ldstr 0x70018B20  // "Origin"
  IL_0034: call 0x2B000021  // Avalonia.Controls.NameScopeExtensions::Find
  IL_0039: stfld 0x04000E8F  // RuinaModStudio.Views.QuickJumpWindow::Origin
  IL_003E: ldarg.0
  IL_003F: ldloc.0
  IL_0040: brtrue.s IL_0045
  IL_0042: ldnull
  IL_0043: br.s IL_0050
  IL_0045: ldloc.0
  IL_0046: ldstr 0x70018B2E  // "Scope"
  IL_004B: call 0x2B000021  // Avalonia.Controls.NameScopeExtensions::Find
  IL_0050: stfld 0x04000E90  // RuinaModStudio.Views.QuickJumpWindow::Scope
  IL_0055: ldarg.0
  IL_0056: ldloc.0
  IL_0057: brtrue.s IL_005C
  IL_0059: ldnull
  IL_005A: br.s IL_0067
  IL_005C: ldloc.0
  IL_005D: ldstr 0x70018B3A  // "Star"
  IL_0062: call 0x2B000016  // Avalonia.Controls.NameScopeExtensions::Find
  IL_0067: stfld 0x04000E91  // RuinaModStudio.Views.QuickJumpWindow::Star
  IL_006C: ldarg.0
  IL_006D: ldloc.0
  IL_006E: brtrue.s IL_0073
  IL_0070: ldnull
  IL_0071: br.s IL_007E
  IL_0073: ldloc.0
  IL_0074: ldstr 0x70018B44  // "ClearRecent"
  IL_0079: call 0x2B000016  // Avalonia.Controls.NameScopeExtensions::Find
  IL_007E: stfld 0x04000E92  // RuinaModStudio.Views.QuickJumpWindow::ClearRecent
  IL_0083: ldarg.0
  IL_0084: ldloc.0
  IL_0085: brtrue.s IL_008A
  IL_0087: ldnull
  IL_0088: br.s IL_0095
  IL_008A: ldloc.0
  IL_008B: ldstr 0x700184E2  // "Results"
  IL_0090: call 0x2B000022  // Avalonia.Controls.NameScopeExtensions::Find
  IL_0095: stfld 0x04000E93  // RuinaModStudio.Views.QuickJumpWindow::Results
  IL_009A: ldarg.0
  IL_009B: ldloc.0
  IL_009C: brtrue.s IL_00A1
  IL_009E: ldnull
  IL_009F: br.s IL_00AC
  IL_00A1: ldloc.0
  IL_00A2: ldstr 0x70002682  // "Hint"
  IL_00A7: call 0x2B000015  // Avalonia.Controls.NameScopeExtensions::Find
  IL_00AC: stfld 0x04000E94  // RuinaModStudio.Views.QuickJumpWindow::Hint
  IL_00B1: ret
.end

.method 0x06000B61 RuinaModStudio.Views.QuickJumpWindow::!XamlIlPopulate
.header 0x3013 12 0x11000371
  IL_0000: ldarg.0
  IL_0001: ldc.i4.1
  IL_0002: newarr 0x01000001  // System.Object
  IL_0007: dup
  IL_0008: ldc.i4.0
  IL_0009: ldsfld 0x04001729  // NamespaceInfo:/Views/QuickJumpWindow.axaml::Singleton
  IL_000E: castclass 0x01000001  // System.Object
  IL_0013: stelem.ref
  IL_0014: ldstr 0x70018B5C  // "avares://RuinaModStudio/Views/QuickJumpWindow.axaml"
  IL_0019: newobj 0x0A00080F  // ::.ctor
  IL_001E: stloc.0
  IL_001F: ldloc.0
  IL_0020: ldarg.1
  IL_0021: stfld 0x0A000810  // ::RootObject
  IL_0026: ldloc.0
  IL_0027: ldarg.1
  IL_0028: stfld 0x0A000811  // ::IntermediateRoot
  IL_002D: ldarg.1
  IL_002E: dup
  IL_002F: dup
  IL_0030: dup
  IL_0031: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_0036: stloc.1
  IL_0037: ldloc.0
  IL_0038: ldloc.1
  IL_0039: callvirt 0x0A000812  // ::PushParent
  IL_003E: ldloc.1
  IL_003F: dup
  IL_0040: ldstr 0x7000B1B4  // "全局跳转"
  IL_0045: callvirt 0x0A00011C  // Avalonia.Controls.Window::set_Title
  IL_004A: dup
  IL_004B: ldc.r8 0x1.7200000000000p+9
  IL_0054: callvirt 0x0A00011D  // Avalonia.Layout.Layoutable::set_Width
  IL_0059: dup
  IL_005A: ldc.r8 0x1.1080000000000p+9
  IL_0063: callvirt 0x0A00011E  // Avalonia.Layout.Layoutable::set_Height
  IL_0068: dup
  IL_0069: ldc.r8 0x1.e000000000000p+8
  IL_0072: callvirt 0x0A00011F  // Avalonia.Layout.Layoutable::set_MinWidth
  IL_0077: dup
  IL_0078: ldc.r8 0x1.4000000000000p+8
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
  IL_009F: stfld 0x0A000813  // ::ProvideTargetProperty
  IL_00A4: callvirt 0x0A00008B  // Avalonia.Markup.Xaml.MarkupExtensions.DynamicResourceExtension::ProvideValue
  IL_00A9: ldloc.0
  IL_00AA: ldnull
  IL_00AB: stfld 0x0A000813  // ::ProvideTargetProperty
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
  IL_00D6: callvirt 0x0A000812  // ::PushParent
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
  IL_01A0: ldc.r8 0x1.4000000000000p+3
  IL_01A9: callvirt 0x0A00012D  // Avalonia.Controls.Grid::set_RowSpacing
  IL_01AE: dup
  IL_01AF: dup
  IL_01B0: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_01B5: newobj 0x0A000132  // Avalonia.Controls.TextBlock::.ctor
  IL_01BA: dup
  IL_01BB: stloc.s 4
  IL_01BD: dup
  IL_01BE: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_01C3: callvirt 0x0A000130  // ::Add
  IL_01C8: pop
  IL_01C9: ldloc.s 4
  IL_01CB: dup
  IL_01CC: dup
  IL_01CD: ldstr 0x7000B1B4  // "全局跳转"
  IL_01D2: callvirt 0x0A00010C  // Avalonia.Controls.TextBlock::set_Text
  IL_01D7: dup
  IL_01D8: ldc.r8 0x1.2000000000000p+4
  IL_01E1: callvirt 0x0A000133  // Avalonia.Controls.TextBlock::set_FontSize
  IL_01E6: ldc.i4 600
  IL_01EB: callvirt 0x0A000134  // Avalonia.Controls.TextBlock::set_FontWeight
  IL_01F0: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_01F5: dup
  IL_01F6: dup
  IL_01F7: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_01FC: newobj 0x0A00013B  // Avalonia.Controls.TextBox::.ctor
  IL_0201: dup
  IL_0202: stloc.s 5
  IL_0204: dup
  IL_0205: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_020A: callvirt 0x0A000130  // ::Add
  IL_020F: pop
  IL_0210: ldloc.s 5
  IL_0212: dup
  IL_0213: dup
  IL_0214: dup
  IL_0215: ldstr 0x70018494  // "QueryText"
  IL_021A: callvirt 0x0A00013C  // Avalonia.StyledElement::set_Name
  IL_021F: stloc.s 6
  IL_0221: ldloc.0
  IL_0222: ldfld 0x0A000814  // ::AvaloniaNameScope
  IL_0227: ldstr 0x70018494  // "QueryText"
  IL_022C: ldloc.s 6
  IL_022E: callvirt 0x0A00013E  // Avalonia.Controls.INameScope::Register
  IL_0233: dup
  IL_0234: ldc.i4.1
  IL_0235: call 0x0A00013A  // Avalonia.Controls.Grid::SetRow
  IL_023A: dup
  IL_023B: ldstr 0x70018BC4  // "名称、编号、效果、文件、命令或帮助，空格分隔多个条件"
  IL_0240: callvirt 0x0A00013F  // Avalonia.Controls.TextBox::set_PlaceholderText
  IL_0245: ldloc.s 7
  IL_0247: ldfld 0x0A0001A7  // Avalonia.Input.InputElement::KeyDownEvent
  IL_024C: ldloc.0
  IL_024D: ldfld 0x0A000810  // ::RootObject
  IL_0252: ldftn 0x06000B5A  // RuinaModStudio.Views.QuickJumpWindow::Query_KeyDown
  IL_0258: newobj 0x0A0001A8  // ::.ctor
  IL_025D: ldc.i4.5
  IL_025E: ldc.i4.0
  IL_025F: callvirt 0x2B00001D  // Avalonia.Interactivity.Interactive::AddHandler
  IL_0264: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_0269: dup
  IL_026A: dup
  IL_026B: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_0270: newobj 0x0A00029A  // Avalonia.Controls.WrapPanel::.ctor
  IL_0275: dup
  IL_0276: stloc.s 8
  IL_0278: dup
  IL_0279: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_027E: callvirt 0x0A000130  // ::Add
  IL_0283: pop
  IL_0284: ldloc.s 8
  IL_0286: dup
  IL_0287: dup
  IL_0288: ldc.i4.2
  IL_0289: call 0x0A00013A  // Avalonia.Controls.Grid::SetRow
  IL_028E: dup
  IL_028F: dup
  IL_0290: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_0295: newobj 0x0A0001C1  // Avalonia.Controls.ComboBox::.ctor
  IL_029A: dup
  IL_029B: stloc.s 9
  IL_029D: dup
  IL_029E: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_02A3: callvirt 0x0A000130  // ::Add
  IL_02A8: pop
  IL_02A9: ldloc.s 9
  IL_02AB: dup
  IL_02AC: dup
  IL_02AD: dup
  IL_02AE: ldstr 0x70018B20  // "Origin"
  IL_02B3: callvirt 0x0A00013C  // Avalonia.StyledElement::set_Name
  IL_02B8: stloc.s 6
  IL_02BA: ldloc.0
  IL_02BB: ldfld 0x0A000814  // ::AvaloniaNameScope
  IL_02C0: ldstr 0x70018B20  // "Origin"
  IL_02C5: ldloc.s 6
  IL_02C7: callvirt 0x0A00013E  // Avalonia.Controls.INameScope::Register
  IL_02CC: dup
  IL_02CD: ldc.r8 0x1.5000000000000p+7
  IL_02D6: callvirt 0x0A00011D  // Avalonia.Layout.Layoutable::set_Width
  IL_02DB: ldc.r8 0x0.0p+0
  IL_02E4: ldc.r8 0x0.0p+0
  IL_02ED: ldc.r8 0x1.0000000000000p+3
  IL_02F6: ldc.r8 0x1.4000000000000p+2
  IL_02FF: newobj 0x0A000090  // Avalonia.Thickness::.ctor
  IL_0304: callvirt 0x0A000126  // Avalonia.Layout.Layoutable::set_Margin
  IL_0309: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_030E: dup
  IL_030F: dup
  IL_0310: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_0315: newobj 0x0A0001C1  // Avalonia.Controls.ComboBox::.ctor
  IL_031A: dup
  IL_031B: stloc.s 10
  IL_031D: dup
  IL_031E: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_0323: callvirt 0x0A000130  // ::Add
  IL_0328: pop
  IL_0329: ldloc.s 10
  IL_032B: dup
  IL_032C: dup
  IL_032D: dup
  IL_032E: ldstr 0x70018B2E  // "Scope"
  IL_0333: callvirt 0x0A00013C  // Avalonia.StyledElement::set_Name
  IL_0338: stloc.s 6
  IL_033A: ldloc.0
  IL_033B: ldfld 0x0A000814  // ::AvaloniaNameScope
  IL_0340: ldstr 0x70018B2E  // "Scope"
  IL_0345: ldloc.s 6
  IL_0347: callvirt 0x0A00013E  // Avalonia.Controls.INameScope::Register
  IL_034C: dup
  IL_034D: ldc.r8 0x1.0800000000000p+7
  IL_0356: callvirt 0x0A00011D  // Avalonia.Layout.Layoutable::set_Width
  IL_035B: ldc.r8 0x0.0p+0
  IL_0364: ldc.r8 0x0.0p+0
  IL_036D: ldc.r8 0x1.0000000000000p+3
  IL_0376: ldc.r8 0x1.4000000000000p+2
  IL_037F: newobj 0x0A000090  // Avalonia.Thickness::.ctor
  IL_0384: callvirt 0x0A000126  // Avalonia.Layout.Layoutable::set_Margin
  IL_0389: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_038E: dup
  IL_038F: dup
  IL_0390: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_0395: newobj 0x0A000154  // Avalonia.Controls.Button::.ctor
  IL_039A: dup
  IL_039B: stloc.s 11
  IL_039D: dup
  IL_039E: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_03A3: callvirt 0x0A000130  // ::Add
  IL_03A8: pop
  IL_03A9: ldloc.s 11
  IL_03AB: dup
  IL_03AC: dup
  IL_03AD: dup
  IL_03AE: ldstr 0x70018B3A  // "Star"
  IL_03B3: callvirt 0x0A00013C  // Avalonia.StyledElement::set_Name
  IL_03B8: stloc.s 6
  IL_03BA: ldloc.0
  IL_03BB: ldfld 0x0A000814  // ::AvaloniaNameScope
  IL_03C0: ldstr 0x70018B3A  // "Star"
  IL_03C5: ldloc.s 6
  IL_03C7: callvirt 0x0A00013E  // Avalonia.Controls.INameScope::Register
  IL_03CC: dup
  IL_03CD: ldstr 0x70011DA1  // "收藏"
  IL_03D2: callvirt 0x0A000125  // Avalonia.Controls.ContentControl::set_Content
  IL_03D7: ldc.r8 0x0.0p+0
  IL_03E0: ldc.r8 0x0.0p+0
  IL_03E9: ldc.r8 0x1.0000000000000p+3
  IL_03F2: ldc.r8 0x1.4000000000000p+2
  IL_03FB: newobj 0x0A000090  // Avalonia.Thickness::.ctor
  IL_0400: callvirt 0x0A000126  // Avalonia.Layout.Layoutable::set_Margin
  IL_0405: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_040A: dup
  IL_040B: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_0410: newobj 0x0A000154  // Avalonia.Controls.Button::.ctor
  IL_0415: dup
  IL_0416: stloc.s 12
  IL_0418: dup
  IL_0419: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_041E: callvirt 0x0A000130  // ::Add
  IL_0423: pop
  IL_0424: ldloc.s 12
  IL_0426: dup
  IL_0427: dup
  IL_0428: dup
  IL_0429: ldstr 0x70018B44  // "ClearRecent"
  IL_042E: callvirt 0x0A00013C  // Avalonia.StyledElement::set_Name
  IL_0433: stloc.s 6
  IL_0435: ldloc.0
  IL_0436: ldfld 0x0A000814  // ::AvaloniaNameScope
  IL_043B: ldstr 0x70018B44  // "ClearRecent"
  IL_0440: ldloc.s 6
  IL_0442: callvirt 0x0A00013E  // Avalonia.Controls.INameScope::Register
  IL_0447: dup
  IL_0448: ldstr 0x70018BFA  // "清空历史"
  IL_044D: callvirt 0x0A000125  // Avalonia.Controls.ContentControl::set_Content
  IL_0452: ldc.r8 0x0.0p+0
  IL_045B: ldc.r8 0x0.0p+0
  IL_0464: ldc.r8 0x1.0000000000000p+3
  IL_046D: ldc.r8 0x1.4000000000000p+2
  IL_0476: newobj 0x0A000090  // Avalonia.Thickness::.ctor
  IL_047B: callvirt 0x0A000126  // Avalonia.Layout.Layoutable::set_Margin
  IL_0480: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_0485: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_048A: dup
  IL_048B: dup
  IL_048C: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_0491: newobj 0x0A0001C2  // Avalonia.Controls.ListBox::.ctor
  IL_0496: dup
  IL_0497: stloc.s 13
  IL_0499: dup
  IL_049A: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_049F: callvirt 0x0A000130  // ::Add
  IL_04A4: pop
  IL_04A5: ldloc.s 13
  IL_04A7: dup
  IL_04A8: stloc.s 14
  IL_04AA: ldloc.0
  IL_04AB: ldloc.s 14
  IL_04AD: callvirt 0x0A000812  // ::PushParent
  IL_04B2: ldloc.s 14
  IL_04B4: dup
  IL_04B5: dup
  IL_04B6: ldstr 0x700184E2  // "Results"
  IL_04BB: callvirt 0x0A00013C  // Avalonia.StyledElement::set_Name
  IL_04C0: stloc.s 6
  IL_04C2: ldloc.0
  IL_04C3: ldfld 0x0A000814  // ::AvaloniaNameScope
  IL_04C8: ldstr 0x700184E2  // "Results"
  IL_04CD: ldloc.s 6
  IL_04CF: callvirt 0x0A00013E  // Avalonia.Controls.INameScope::Register
  IL_04D4: dup
  IL_04D5: ldc.i4.3
  IL_04D6: call 0x0A00013A  // Avalonia.Controls.Grid::SetRow
  IL_04DB: dup
  IL_04DC: ldsfld 0x0A000091  // Avalonia.Controls.Primitives.TemplatedControl::BackgroundProperty
  IL_04E1: ldstr 0x70000478  // "PanelBrush"
  IL_04E6: newobj 0x0A000089  // Avalonia.Markup.Xaml.MarkupExtensions.DynamicResourceExtension::.ctor
  IL_04EB: dup
  IL_04EC: pop
  IL_04ED: ldloc.0
  IL_04EE: ldloc.0
  IL_04EF: ldsfld 0x0A000091  // Avalonia.Controls.Primitives.TemplatedControl::BackgroundProperty
  IL_04F4: stfld 0x0A000813  // ::ProvideTargetProperty
  IL_04F9: callvirt 0x0A00008B  // Avalonia.Markup.Xaml.MarkupExtensions.DynamicResourceExtension::ProvideValue
  IL_04FE: ldloc.0
  IL_04FF: ldnull
  IL_0500: stfld 0x0A000813  // ::ProvideTargetProperty
  IL_0505: callvirt 0x0A000122  // Avalonia.AvaloniaObject::Bind
  IL_050A: pop
  IL_050B: dup
  IL_050C: ldsfld 0x0A000093  // Avalonia.Controls.Primitives.TemplatedControl::BorderBrushProperty
  IL_0511: ldstr 0x700004B6  // "PanelBorderBrush"
  IL_0516: newobj 0x0A000089  // Avalonia.Markup.Xaml.MarkupExtensions.DynamicResourceExtension::.ctor
  IL_051B: dup
  IL_051C: pop
  IL_051D: ldloc.0
  IL_051E: ldloc.0
  IL_051F: ldsfld 0x0A000093  // Avalonia.Controls.Primitives.TemplatedControl::BorderBrushProperty
  IL_0524: stfld 0x0A000813  // ::ProvideTargetProperty
  IL_0529: callvirt 0x0A00008B  // Avalonia.Markup.Xaml.MarkupExtensions.DynamicResourceExtension::ProvideValue
  IL_052E: ldloc.0
  IL_052F: ldnull
  IL_0530: stfld 0x0A000813  // ::ProvideTargetProperty
  IL_0535: callvirt 0x0A000122  // Avalonia.AvaloniaObject::Bind
  IL_053A: pop
  IL_053B: dup
  IL_053C: ldc.r8 0x1.0000000000000p+0
  IL_0545: ldc.r8 0x1.0000000000000p+0
  IL_054E: ldc.r8 0x1.0000000000000p+0
  IL_0557: ldc.r8 0x1.0000000000000p+0
  IL_0560: newobj 0x0A000090  // Avalonia.Thickness::.ctor
  IL_0565: callvirt 0x0A0001C6  // Avalonia.Controls.Primitives.TemplatedControl::set_BorderThickness
  IL_056A: dup
  IL_056B: ldc.r8 0x1.4000000000000p+3
  IL_0574: ldc.r8 0x1.4000000000000p+3
  IL_057D: ldc.r8 0x1.4000000000000p+3
  IL_0586: ldc.r8 0x1.4000000000000p+3
  IL_058F: newobj 0x0A000095  // Avalonia.CornerRadius::.ctor
  IL_0594: callvirt 0x0A000230  // Avalonia.Controls.Primitives.TemplatedControl::set_CornerRadius
  IL_0599: dup
  IL_059A: ldc.i4.0
  IL_059B: call 0x0A000231  // Avalonia.Controls.ScrollViewer::SetHorizontalScrollBarVisibility
  IL_05A0: dup
  IL_05A1: ldloc.s 14
  IL_05A3: ldfld 0x0A0007E9  // Avalonia.Input.InputElement::DoubleTappedEvent
  IL_05A8: ldloc.0
  IL_05A9: ldfld 0x0A000810  // ::RootObject
  IL_05AE: ldftn 0x06000B5C  // RuinaModStudio.Views.QuickJumpWindow::Results_DoubleTapped
  IL_05B4: newobj 0x0A000334  // ::.ctor
  IL_05B9: ldc.i4.5
  IL_05BA: ldc.i4.0
  IL_05BB: callvirt 0x2B000477  // Avalonia.Interactivity.Interactive::AddHandler
  IL_05C0: dup
  IL_05C1: ldloc.s 14
  IL_05C3: ldfld 0x0A0001C3  // Avalonia.Controls.Primitives.SelectingItemsControl::SelectionChangedEvent
  IL_05C8: ldloc.0
  IL_05C9: ldfld 0x0A000810  // ::RootObject
  IL_05CE: ldftn 0x06000B5D  // RuinaModStudio.Views.QuickJumpWindow::Results_SelectionChanged
  IL_05D4: newobj 0x0A0001C4  // ::.ctor
  IL_05D9: ldc.i4.5
  IL_05DA: ldc.i4.0
  IL_05DB: callvirt 0x2B000025  // Avalonia.Interactivity.Interactive::AddHandler
  IL_05E0: dup
  IL_05E1: newobj 0x0A0001C7  // Avalonia.Markup.Xaml.Templates.DataTemplate::.ctor
  IL_05E6: dup
  IL_05E7: stloc.s 15
  IL_05E9: ldloc.0
  IL_05EA: ldloc.s 15
  IL_05EC: callvirt 0x0A000812  // ::PushParent
  IL_05F1: ldloc.s 15
  IL_05F3: dup
  IL_05F4: ldtoken 0x02000269  // RuinaModStudio.Views.QuickJumpEntry
  IL_05F9: call 0x0A000083  // System.Type::GetTypeFromHandle
  IL_05FE: callvirt 0x0A0001C8  // Avalonia.Markup.Xaml.Templates.DataTemplate::set_DataType
  IL_0603: ldftn 0x06000B83  // _______________________________________________________::Build_1
  IL_0609: ldloc.0
  IL_060A: call 0x2B000026  // Avalonia.Markup.Xaml.XamlIl.Runtime.XamlIlRuntimeHelpers::DeferredTransformationFactoryV3
  IL_060F: callvirt 0x0A0001C9  // Avalonia.Markup.Xaml.Templates.DataTemplate::set_Content
  IL_0614: ldloc.0
  IL_0615: callvirt 0x0A000815  // ::PopParent
  IL_061A: callvirt 0x0A0001CA  // Avalonia.Controls.ItemsControl::set_ItemTemplate
  IL_061F: pop
  IL_0620: ldloc.0
  IL_0621: callvirt 0x0A000815  // ::PopParent
  IL_0626: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_062B: dup
  IL_062C: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_0631: newobj 0x0A000124  // Avalonia.Controls.Grid::.ctor
  IL_0636: dup
  IL_0637: stloc.s 16
  IL_0639: dup
  IL_063A: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_063F: callvirt 0x0A000130  // ::Add
  IL_0644: pop
  IL_0645: ldloc.s 16
  IL_0647: dup
  IL_0648: dup
  IL_0649: ldc.i4.4
  IL_064A: call 0x0A00013A  // Avalonia.Controls.Grid::SetRow
  IL_064F: dup
  IL_0650: newobj 0x0A000140  // Avalonia.Controls.ColumnDefinitions::.ctor
  IL_0655: dup
  IL_0656: ldc.i4.2
  IL_0657: callvirt 0x0A000141  // ::set_Capacity
  IL_065C: dup
  IL_065D: ldc.r8 0x1.0000000000000p+0
  IL_0666: ldc.i4.2
  IL_0667: newobj 0x0A000129  // Avalonia.Controls.GridLength::.ctor
  IL_066C: newobj 0x0A000142  // Avalonia.Controls.ColumnDefinition::.ctor
  IL_0671: callvirt 0x0A000143  // ::Add
  IL_0676: dup
  IL_0677: ldc.r8 0x0.0p+0
  IL_0680: ldc.i4.0
  IL_0681: newobj 0x0A000129  // Avalonia.Controls.GridLength::.ctor
  IL_0686: newobj 0x0A000142  // Avalonia.Controls.ColumnDefinition::.ctor
  IL_068B: callvirt 0x0A000143  // ::Add
  IL_0690: callvirt 0x0A000144  // Avalonia.Controls.Grid::set_ColumnDefinitions
  IL_0695: dup
  IL_0696: ldc.r8 0x1.4000000000000p+3
  IL_069F: callvirt 0x0A000145  // Avalonia.Controls.Grid::set_ColumnSpacing
  IL_06A4: dup
  IL_06A5: dup
  IL_06A6: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_06AB: newobj 0x0A000132  // Avalonia.Controls.TextBlock::.ctor
  IL_06B0: dup
  IL_06B1: stloc.s 17
  IL_06B3: dup
  IL_06B4: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_06B9: callvirt 0x0A000130  // ::Add
  IL_06BE: pop
  IL_06BF: ldloc.s 17
  IL_06C1: dup
  IL_06C2: dup
  IL_06C3: callvirt 0x0A000137  // Avalonia.StyledElement::get_Classes
  IL_06C8: ldstr 0x700006A6  // "muted"
  IL_06CD: callvirt 0x0A000138  // Avalonia.Controls.Classes::Add
  IL_06D2: dup
  IL_06D3: ldc.i4.2
  IL_06D4: callvirt 0x0A0001C0  // Avalonia.Layout.Layoutable::set_VerticalAlignment
  IL_06D9: dup
  IL_06DA: dup
  IL_06DB: ldstr 0x70002682  // "Hint"
  IL_06E0: callvirt 0x0A00013C  // Avalonia.StyledElement::set_Name
  IL_06E5: stloc.s 6
  IL_06E7: ldloc.0
  IL_06E8: ldfld 0x0A000814  // ::AvaloniaNameScope
  IL_06ED: ldstr 0x70002682  // "Hint"
  IL_06F2: ldloc.s 6
  IL_06F4: callvirt 0x0A00013E  // Avalonia.Controls.INameScope::Register
  IL_06F9: dup
  IL_06FA: call 0x0A0001CC  // Avalonia.Media.TextTrimming::get_CharacterEllipsis
  IL_06FF: callvirt 0x0A0001CD  // Avalonia.Controls.TextBlock::set_TextTrimming
  IL_0704: ldstr 0x70018C04  // "正在读取已保存的条目…"
  IL_0709: callvirt 0x0A00010C  // Avalonia.Controls.TextBlock::set_Text
  IL_070E: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_0713: dup
  IL_0714: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_0719: newobj 0x0A000154  // Avalonia.Controls.Button::.ctor
  IL_071E: dup
  IL_071F: stloc.s 18
  IL_0721: dup
  IL_0722: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_0727: callvirt 0x0A000130  // ::Add
  IL_072C: pop
  IL_072D: ldloc.s 18
  IL_072F: dup
  IL_0730: dup
  IL_0731: ldc.i4.1
  IL_0732: call 0x0A000146  // Avalonia.Controls.Grid::SetColumn
  IL_0737: dup
  IL_0738: ldstr 0x700035D0  // "关闭"
  IL_073D: callvirt 0x0A000125  // Avalonia.Controls.ContentControl::set_Content
  IL_0742: dup
  IL_0743: ldc.i4.1
  IL_0744: callvirt 0x0A000155  // Avalonia.Controls.Button::set_IsCancel
  IL_0749: ldloc.s 19
  IL_074B: ldfld 0x0A000156  // Avalonia.Controls.Button::ClickEvent
  IL_0750: ldloc.0
  IL_0751: ldfld 0x0A000810  // ::RootObject
  IL_0756: ldftn 0x06000B5F  // RuinaModStudio.Views.QuickJumpWindow::Close_Click
  IL_075C: newobj 0x0A000157  // ::.ctor
  IL_0761: ldc.i4.5
  IL_0762: ldc.i4.0
  IL_0763: callvirt 0x0A000158  // Avalonia.Interactivity.Interactive::AddHandler
  IL_0768: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_076D: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_0772: ldloc.0
  IL_0773: callvirt 0x0A000815  // ::PopParent
  IL_0778: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_077D: ldloc.0
  IL_077E: callvirt 0x0A000815  // ::PopParent
  IL_0783: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_0788: isinst 0x0100002C  // Avalonia.StyledElement
  IL_078D: dup
  IL_078E: stloc.s 20
  IL_0790: brfalse IL_07A2
  IL_0795: ldloc.s 20
  IL_0797: ldloc.0
  IL_0798: ldfld 0x0A000814  // ::AvaloniaNameScope
  IL_079D: call 0x0A0000AA  // Avalonia.Controls.NameScope::SetNameScope
  IL_07A2: ldloc.0
  IL_07A3: ldfld 0x0A000814  // ::AvaloniaNameScope
  IL_07A8: callvirt 0x0A0000AB  // Avalonia.Controls.INameScope::Complete
  IL_07AD: ret
.end

.method 0x06000B62 RuinaModStudio.Views.QuickJumpWindow::!XamlIlPopulateTrampoline
.header 0x2 8 0x0
  IL_0000: ldsfld 0x04000E95  // RuinaModStudio.Views.QuickJumpWindow::!XamlIlPopulateOverride
  IL_0005: brfalse IL_0016
  IL_000A: ldsfld 0x04000E95  // RuinaModStudio.Views.QuickJumpWindow::!XamlIlPopulateOverride
  IL_000F: ldarg.0
  IL_0010: call 0x0A0000AC  // ::Invoke
  IL_0015: ret
  IL_0016: nop
  IL_0017: ldnull
  IL_0018: call 0x0A000080  // Avalonia.Markup.Xaml.XamlIl.Runtime.XamlIlRuntimeHelpers::CreateRootServiceProviderV3
  IL_001D: ldarg.0
  IL_001E: call 0x06000B61  // RuinaModStudio.Views.QuickJumpWindow::!XamlIlPopulate
  IL_0023: ret
.end

.method 0x06000B63 <>c::.cctor
.header 0x2 8 0x0
  IL_0000: newobj 0x06000B64  // <>c::.ctor
  IL_0005: stsfld 0x04000E96  // <>c::<>9
  IL_000A: ret
.end

.method 0x06000B65 <>c::<.ctor>b__11_11
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: callvirt 0x06000B3C  // RuinaModStudio.Views.QuickJumpEntry::get_Origin
  IL_0006: ldstr 0x700188D4  // "功能设置"
  IL_000B: call 0x0A000062  // System.String::op_Equality
  IL_0010: brtrue.s IL_001F
  IL_0012: ldarg.1
  IL_0013: callvirt 0x06000B40  // RuinaModStudio.Views.QuickJumpEntry::get_Item
  IL_0018: ldnull
  IL_0019: call 0x060012D7  // RuinaModStudio.Services.CatalogItem::op_Inequality
  IL_001E: ret
  IL_001F: ldc.i4.1
  IL_0020: ret
.end

.method 0x06000B66 <>c::<UpdateSources>b__12_0
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: callvirt 0x06000B3C  // RuinaModStudio.Views.QuickJumpEntry::get_Origin
  IL_0006: ret
.end

.method 0x06000B67 <>c::<ProjectEntries>b__14_2
.header 0x3013 2 0x1100019f
  IL_0000: ldarg.1
  IL_0001: callvirt 0x060012C6  // RuinaModStudio.Services.CatalogItem::get_Kind
  IL_0006: stloc.0
  IL_0007: ldloc.0
  IL_0008: ldstr 0x70002AEE  // "战斗书页"
  IL_000D: call 0x0A000062  // System.String::op_Equality
  IL_0012: brtrue.s IL_0021
  IL_0014: ldloc.0
  IL_0015: ldstr 0x70003BC4  // "被动"
  IL_001A: call 0x0A000062  // System.String::op_Equality
  IL_001F: brfalse.s IL_0025
  IL_0021: ldc.i4.1
  IL_0022: stloc.1
  IL_0023: br.s IL_0027
  IL_0025: ldc.i4.0
  IL_0026: stloc.1
  IL_0027: ldloc.1
  IL_0028: ret
.end

.method 0x06000B68 <>c::<ApplyFilter>b__15_1
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: ldfld 0x0A000816  // ::Item2
  IL_0006: ret
.end

.method 0x06000B69 <>c::<ApplyFilter>b__15_2
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: ldfld 0x0A000817  // ::Item1
  IL_0006: ret
.end

.method 0x06000B6B <>c__DisplayClass11_0::<.ctor>g__On|0
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04000E9C  // <>c__DisplayClass11_0::disabled
  IL_0006: dup
  IL_0007: brtrue.s IL_000F
  IL_0009: pop
  IL_000A: newobj 0x0A00016A  // ::.ctor
  IL_000F: ldarg.1
  IL_0010: call 0x060012BA  // RuinaModStudio.Services.FeatureCatalog::Enabled
  IL_0015: brfalse.s IL_002F
  IL_0017: ldarg.1
  IL_0018: call 0x060012B7  // RuinaModStudio.Services.FeatureCatalog::Prerequisites
  IL_001D: ldarg.0
  IL_001E: ldftn 0x06000B6C  // <>c__DisplayClass11_0::<.ctor>b__9
  IL_0024: newobj 0x0A0000B3  // ::.ctor
  IL_0029: call 0x2B000044  // System.Linq.Enumerable::All
  IL_002E: ret
  IL_002F: ldc.i4.0
  IL_0030: ret
.end

.method 0x06000B6C <>c__DisplayClass11_0::<.ctor>b__9
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04000E9C  // <>c__DisplayClass11_0::disabled
  IL_0006: dup
  IL_0007: brtrue.s IL_000F
  IL_0009: pop
  IL_000A: newobj 0x0A00016A  // ::.ctor
  IL_000F: ldarg.1
  IL_0010: call 0x060012BA  // RuinaModStudio.Services.FeatureCatalog::Enabled
  IL_0015: ret
.end

.method 0x06000B6D <>c__DisplayClass11_0::<.ctor>b__1
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: callvirt 0x06000B36  // RuinaModStudio.Views.QuickJumpEntry::get_Target
  IL_0007: call 0x06000B6B  // <>c__DisplayClass11_0::<.ctor>g__On|0
  IL_000C: brfalse.s IL_002E
  IL_000E: ldarg.1
  IL_000F: callvirt 0x06000B36  // RuinaModStudio.Views.QuickJumpEntry::get_Target
  IL_0014: ldstr 0x70011BF7  // "batch"
  IL_0019: call 0x0A0002BE  // System.String::op_Inequality
  IL_001E: brtrue.s IL_002C
  IL_0020: ldarg.0
  IL_0021: ldstr 0x70014A56  // "batchSheet"
  IL_0026: call 0x06000B6B  // <>c__DisplayClass11_0::<.ctor>g__On|0
  IL_002B: ret
  IL_002C: ldc.i4.1
  IL_002D: ret
  IL_002E: ldc.i4.0
  IL_002F: ret
.end

.method 0x06000B6E <>c__DisplayClass11_0::<.ctor>b__10
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: callvirt 0x060012A3  // RuinaModStudio.Services.Feature::get_Id
  IL_0007: call 0x06000B6B  // <>c__DisplayClass11_0::<.ctor>g__On|0
  IL_000C: ret
.end

.method 0x06000B6F <>c__DisplayClass11_0::<.ctor>b__2
.header 0x3013 2 0x11000372
  IL_0000: ldloca.s 0
  IL_0002: call 0x0A00010F  // System.Runtime.CompilerServices.AsyncVoidMethodBuilder::Create
  IL_0007: stfld 0x04000EA2  // <<-ctor>b__2>d::<>t__builder
  IL_000C: ldloca.s 0
  IL_000E: ldarg.0
  IL_000F: stfld 0x04000EA3  // <<-ctor>b__2>d::<>4__this
  IL_0014: ldloca.s 0
  IL_0016: ldc.i4.m1
  IL_0017: stfld 0x04000EA1  // <<-ctor>b__2>d::<>1__state
  IL_001C: ldloca.s 0
  IL_001E: ldflda 0x04000EA2  // <<-ctor>b__2>d::<>t__builder
  IL_0023: ldloca.s 0
  IL_0025: call 0x2B000481  // System.Runtime.CompilerServices.AsyncVoidMethodBuilder::Start
  IL_002A: ret
.end

.method 0x06000B70 <>c__DisplayClass11_0::<.ctor>b__3
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04000E9D  // <>c__DisplayClass11_0::<>4__this
  IL_0006: call 0x06000B57  // RuinaModStudio.Views.QuickJumpWindow::ApplyFilter
  IL_000B: ret
.end

.method 0x06000B72 <>c__DisplayClass11_0::<.ctor>b__5
.header 0x3013 3 0x110000ac
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04000E9D  // <>c__DisplayClass11_0::<>4__this
  IL_0006: call 0x06000B59  // RuinaModStudio.Views.QuickJumpWindow::get_Selected
  IL_000B: ldnull
  IL_000C: call 0x06000B49  // RuinaModStudio.Views.QuickJumpEntry::op_Equality
  IL_0011: brfalse.s IL_0014
  IL_0013: ret
  IL_0014: ldarg.0
  IL_0015: ldfld 0x04000E9D  // <>c__DisplayClass11_0::<>4__this
  IL_001A: ldfld 0x04000E88  // RuinaModStudio.Views.QuickJumpWindow::_settings
  IL_001F: callvirt 0x06001A8F  // RuinaModStudio.Models.UserSettings::get_JumpFavorites
  IL_0024: stloc.0
  IL_0025: ldloc.0
  IL_0026: ldarg.0
  IL_0027: ldfld 0x04000E9D  // <>c__DisplayClass11_0::<>4__this
  IL_002C: call 0x06000B59  // RuinaModStudio.Views.QuickJumpWindow::get_Selected
  IL_0031: callvirt 0x06000B44  // RuinaModStudio.Views.QuickJumpEntry::get_Key
  IL_0036: callvirt 0x0A000628  // ::Remove
  IL_003B: brtrue.s IL_0074
  IL_003D: ldloc.0
  IL_003E: callvirt 0x0A00034F  // ::get_Count
  IL_0043: ldc.i4.s 100
  IL_0045: blt.s IL_005D
  IL_0047: ldarg.0
  IL_0048: ldfld 0x04000E9D  // <>c__DisplayClass11_0::<>4__this
  IL_004D: ldfld 0x04000E94  // RuinaModStudio.Views.QuickJumpWindow::Hint
  IL_0052: ldstr 0x70018C1C  // "已收藏 100 项，请先取消一项。"
  IL_0057: callvirt 0x0A00010C  // Avalonia.Controls.TextBlock::set_Text
  IL_005C: ret
  IL_005D: ldloc.0
  IL_005E: ldc.i4.0
  IL_005F: ldarg.0
  IL_0060: ldfld 0x04000E9D  // <>c__DisplayClass11_0::<>4__this
  IL_0065: call 0x06000B59  // RuinaModStudio.Views.QuickJumpWindow::get_Selected
  IL_006A: callvirt 0x06000B44  // RuinaModStudio.Views.QuickJumpEntry::get_Key
  IL_006F: callvirt 0x0A00080E  // ::Insert
  IL_0074: ldarg.0
  IL_0075: ldfld 0x04000E9D  // <>c__DisplayClass11_0::<>4__this
  IL_007A: ldc.i4.1
  IL_007B: call 0x06000B51  // RuinaModStudio.Views.QuickJumpWindow::set_Changed
  IL_0080: ldarg.0
  IL_0081: ldfld 0x04000E9D  // <>c__DisplayClass11_0::<>4__this
  IL_0086: ldfld 0x04000E90  // RuinaModStudio.Views.QuickJumpWindow::Scope
  IL_008B: callvirt 0x0A000190  // Avalonia.Controls.Primitives.SelectingItemsControl::get_SelectedItem
  IL_0090: isinst 0x01000006  // System.String
  IL_0095: ldstr 0x70018886  // "我的收藏"
  IL_009A: call 0x0A000062  // System.String::op_Equality
  IL_009F: brfalse.s IL_00AD
  IL_00A1: ldarg.0
  IL_00A2: ldfld 0x04000E9D  // <>c__DisplayClass11_0::<>4__this
  IL_00A7: call 0x06000B57  // RuinaModStudio.Views.QuickJumpWindow::ApplyFilter
  IL_00AC: ret
  IL_00AD: ldarg.0
  IL_00AE: ldfld 0x04000E9D  // <>c__DisplayClass11_0::<>4__this
  IL_00B3: call 0x06000B58  // RuinaModStudio.Views.QuickJumpWindow::UpdateStar
  IL_00B8: ret
.end

.method 0x06000B73 <>c__DisplayClass11_0::<.ctor>b__6
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04000E9D  // <>c__DisplayClass11_0::<>4__this
  IL_0006: ldfld 0x04000E88  // RuinaModStudio.Views.QuickJumpWindow::_settings
  IL_000B: callvirt 0x06001A91  // RuinaModStudio.Models.UserSettings::get_JumpRecent
  IL_0010: callvirt 0x0A00042E  // ::Clear
  IL_0015: ldarg.0
  IL_0016: ldfld 0x04000E9D  // <>c__DisplayClass11_0::<>4__this
  IL_001B: ldc.i4.1
  IL_001C: call 0x06000B51  // RuinaModStudio.Views.QuickJumpWindow::set_Changed
  IL_0021: ldarg.0
  IL_0022: ldfld 0x04000E9D  // <>c__DisplayClass11_0::<>4__this
  IL_0027: call 0x06000B57  // RuinaModStudio.Views.QuickJumpWindow::ApplyFilter
  IL_002C: ret
.end

.method 0x06000B74 <>c__DisplayClass11_0::<.ctor>b__7
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04000E9D  // <>c__DisplayClass11_0::<>4__this
  IL_0006: ldfld 0x04000E8A  // RuinaModStudio.Views.QuickJumpWindow::_closing
  IL_000B: callvirt 0x0A0002F0  // System.Threading.CancellationTokenSource::Cancel
  IL_0010: ret
.end

.method 0x06000B75 <>c__DisplayClass11_0::<.ctor>b__8
.header 0x3013 2 0x11000373
  IL_0000: ldloca.s 0
  IL_0002: call 0x0A00010F  // System.Runtime.CompilerServices.AsyncVoidMethodBuilder::Create
  IL_0007: stfld 0x04000EA7  // <<-ctor>b__8>d::<>t__builder
  IL_000C: ldloca.s 0
  IL_000E: ldarg.0
  IL_000F: stfld 0x04000EA8  // <<-ctor>b__8>d::<>4__this
  IL_0014: ldloca.s 0
  IL_0016: ldc.i4.m1
  IL_0017: stfld 0x04000EA6  // <<-ctor>b__8>d::<>1__state
  IL_001C: ldloca.s 0
  IL_001E: ldflda 0x04000EA7  // <<-ctor>b__8>d::<>t__builder
  IL_0023: ldloca.s 0
  IL_0025: call 0x2B000482  // System.Runtime.CompilerServices.AsyncVoidMethodBuilder::Start
  IL_002A: ret
.end

.method 0x06000B76 <>c__DisplayClass11_0::<.ctor>b__12
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04000E9E  // <>c__DisplayClass11_0::project
  IL_0006: ldarg.0
  IL_0007: ldftn 0x06000B6B  // <>c__DisplayClass11_0::<.ctor>g__On|0
  IL_000D: newobj 0x0A0000B3  // ::.ctor
  IL_0012: ldarg.0
  IL_0013: ldfld 0x04000E9D  // <>c__DisplayClass11_0::<>4__this
  IL_0018: ldfld 0x04000E8A  // RuinaModStudio.Views.QuickJumpWindow::_closing
  IL_001D: callvirt 0x0A00053C  // System.Threading.CancellationTokenSource::get_Token
  IL_0022: call 0x06000B56  // RuinaModStudio.Views.QuickJumpWindow::ProjectEntries
  IL_0027: ret
.end

.method 0x06000B77 <<-ctor>b__2>d::MoveNext
.header 0x301b 4 0x11000374
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04000EA1  // <<-ctor>b__2>d::<>1__state
  IL_0006: stloc.0
  IL_0007: ldarg.0
  IL_0008: ldfld 0x04000EA3  // <<-ctor>b__2>d::<>4__this
  IL_000D: stloc.1
  IL_000E: ldloc.0
  IL_000F: brfalse.s IL_0079
  IL_0011: ldloc.1
  IL_0012: ldfld 0x04000E9D  // <>c__DisplayClass11_0::<>4__this
  IL_0017: ldfld 0x04000E93  // RuinaModStudio.Views.QuickJumpWindow::Results
  IL_001C: ldc.i4.m1
  IL_001D: callvirt 0x0A000187  // Avalonia.Controls.Primitives.SelectingItemsControl::set_SelectedIndex
  IL_0022: ldarg.0
  IL_0023: ldloc.1
  IL_0024: ldfld 0x04000E9D  // <>c__DisplayClass11_0::<>4__this
  IL_0029: ldloc.1
  IL_002A: ldfld 0x04000E9D  // <>c__DisplayClass11_0::<>4__this
  IL_002F: ldfld 0x04000E8B  // RuinaModStudio.Views.QuickJumpWindow::_request
  IL_0034: ldc.i4.1
  IL_0035: add
  IL_0036: stloc.2
  IL_0037: ldloc.2
  IL_0038: stfld 0x04000E8B  // RuinaModStudio.Views.QuickJumpWindow::_request
  IL_003D: ldloc.2
  IL_003E: stfld 0x04000EA4  // <<-ctor>b__2>d::<request>5__2
  IL_0043: ldc.i4.s 125
  IL_0045: call 0x0A0006B9  // System.Threading.Tasks.Task::Delay
  IL_004A: callvirt 0x0A0000D8  // System.Threading.Tasks.Task::GetAwaiter
  IL_004F: stloc.3
  IL_0050: ldloca.s 3
  IL_0052: call 0x0A00023C  // System.Runtime.CompilerServices.TaskAwaiter::get_IsCompleted
  IL_0057: brtrue.s IL_0095
  IL_0059: ldarg.0
  IL_005A: ldc.i4.0
  IL_005B: dup
  IL_005C: stloc.0
  IL_005D: stfld 0x04000EA1  // <<-ctor>b__2>d::<>1__state
  IL_0062: ldarg.0
  IL_0063: ldloc.3
  IL_0064: stfld 0x04000EA5  // <<-ctor>b__2>d::<>u__1
  IL_0069: ldarg.0
  IL_006A: ldflda 0x04000EA2  // <<-ctor>b__2>d::<>t__builder
  IL_006F: ldloca.s 3
  IL_0071: ldarg.0
  IL_0072: call 0x2B000483  // System.Runtime.CompilerServices.AsyncVoidMethodBuilder::AwaitUnsafeOnCompleted
  IL_0077: leave.s IL_00E8
  IL_0079: ldarg.0
  IL_007A: ldfld 0x04000EA5  // <<-ctor>b__2>d::<>u__1
  IL_007F: stloc.3
  IL_0080: ldarg.0
  IL_0081: ldflda 0x04000EA5  // <<-ctor>b__2>d::<>u__1
  IL_0086: initobj 0x01000070  // System.Runtime.CompilerServices.TaskAwaiter
  IL_008C: ldarg.0
  IL_008D: ldc.i4.m1
  IL_008E: dup
  IL_008F: stloc.0
  IL_0090: stfld 0x04000EA1  // <<-ctor>b__2>d::<>1__state
  IL_0095: ldloca.s 3
  IL_0097: call 0x0A0000D9  // System.Runtime.CompilerServices.TaskAwaiter::GetResult
  IL_009C: ldarg.0
  IL_009D: ldfld 0x04000EA4  // <<-ctor>b__2>d::<request>5__2
  IL_00A2: ldloc.1
  IL_00A3: ldfld 0x04000E9D  // <>c__DisplayClass11_0::<>4__this
  IL_00A8: ldfld 0x04000E8B  // RuinaModStudio.Views.QuickJumpWindow::_request
  IL_00AD: bne.un.s IL_00BA
  IL_00AF: ldloc.1
  IL_00B0: ldfld 0x04000E9D  // <>c__DisplayClass11_0::<>4__this
  IL_00B5: call 0x06000B57  // RuinaModStudio.Views.QuickJumpWindow::ApplyFilter
  IL_00BA: leave.s IL_00D5
  IL_00BC: stloc.s 4
  IL_00BE: ldarg.0
  IL_00BF: ldc.i4.s -2
  IL_00C1: stfld 0x04000EA1  // <<-ctor>b__2>d::<>1__state
  IL_00C6: ldarg.0
  IL_00C7: ldflda 0x04000EA2  // <<-ctor>b__2>d::<>t__builder
  IL_00CC: ldloc.s 4
  IL_00CE: call 0x0A000162  // System.Runtime.CompilerServices.AsyncVoidMethodBuilder::SetException
  IL_00D3: leave.s IL_00E8
  IL_00D5: ldarg.0
  IL_00D6: ldc.i4.s -2
  IL_00D8: stfld 0x04000EA1  // <<-ctor>b__2>d::<>1__state
  IL_00DD: ldarg.0
  IL_00DE: ldflda 0x04000EA2  // <<-ctor>b__2>d::<>t__builder
  IL_00E3: call 0x0A000163  // System.Runtime.CompilerServices.AsyncVoidMethodBuilder::SetResult
  IL_00E8: ret
.eh.small 0 14 174 188 25 16777305
.end

.method 0x06000B78 <<-ctor>b__2>d::SetStateMachine
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldflda 0x04000EA2  // <<-ctor>b__2>d::<>t__builder
  IL_0006: ldarg.1
  IL_0007: call 0x0A000165  // System.Runtime.CompilerServices.AsyncVoidMethodBuilder::SetStateMachine
  IL_000C: ret
.end

.method 0x06000B79 <<-ctor>b__8>d::MoveNext
.header 0x301b 3 0x11000375
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04000EA6  // <<-ctor>b__8>d::<>1__state
  IL_0006: stloc.0
  IL_0007: ldarg.0
  IL_0008: ldfld 0x04000EA8  // <<-ctor>b__8>d::<>4__this
  IL_000D: stloc.1
  IL_000E: ldloc.0
  IL_000F: brfalse.s IL_003C
  IL_0011: ldloc.1
  IL_0012: ldfld 0x04000E9D  // <>c__DisplayClass11_0::<>4__this
  IL_0017: ldfld 0x04000E8E  // RuinaModStudio.Views.QuickJumpWindow::QueryText
  IL_001C: ldc.i4.0
  IL_001D: ldc.i4.0
  IL_001E: callvirt 0x0A000115  // Avalonia.Input.InputElement::Focus
  IL_0023: pop
  IL_0024: ldloc.1
  IL_0025: ldfld 0x04000E9D  // <>c__DisplayClass11_0::<>4__this
  IL_002A: call 0x06000B57  // RuinaModStudio.Views.QuickJumpWindow::ApplyFilter
  IL_002F: ldloc.1
  IL_0030: ldfld 0x04000E9E  // <>c__DisplayClass11_0::project
  IL_0035: brtrue.s IL_003C
  IL_0037: leave IL_018F
  IL_003C: nop
  IL_003D: ldloc.0
  IL_003E: brfalse.s IL_009A
  IL_0040: ldloc.1
  IL_0041: ldfld 0x04000EA0  // <>c__DisplayClass11_0::<>9__12
  IL_0046: dup
  IL_0047: brtrue.s IL_0061
  IL_0049: pop
  IL_004A: ldloc.1
  IL_004B: ldloc.1
  IL_004C: ldftn 0x06000B76  // <>c__DisplayClass11_0::<.ctor>b__12
  IL_0052: newobj 0x0A000818  // ::.ctor
  IL_0057: dup
  IL_0058: stloc.s 5
  IL_005A: stfld 0x04000EA0  // <>c__DisplayClass11_0::<>9__12
  IL_005F: ldloc.s 5
  IL_0061: call 0x2B000484  // System.Threading.Tasks.Task::Run
  IL_0066: callvirt 0x0A000819  // ::GetAwaiter
  IL_006B: stloc.s 4
  IL_006D: ldloca.s 4
  IL_006F: call 0x0A00081A  // ::get_IsCompleted
  IL_0074: brtrue.s IL_00B7
  IL_0076: ldarg.0
  IL_0077: ldc.i4.0
  IL_0078: dup
  IL_0079: stloc.0
  IL_007A: stfld 0x04000EA6  // <<-ctor>b__8>d::<>1__state
  IL_007F: ldarg.0
  IL_0080: ldloc.s 4
  IL_0082: stfld 0x04000EA9  // <<-ctor>b__8>d::<>u__1
  IL_0087: ldarg.0
  IL_0088: ldflda 0x04000EA7  // <<-ctor>b__8>d::<>t__builder
  IL_008D: ldloca.s 4
  IL_008F: ldarg.0
  IL_0090: call 0x2B000485  // System.Runtime.CompilerServices.AsyncVoidMethodBuilder::AwaitUnsafeOnCompleted
  IL_0095: leave IL_01A2
  IL_009A: ldarg.0
  IL_009B: ldfld 0x04000EA9  // <<-ctor>b__8>d::<>u__1
  IL_00A0: stloc.s 4
  IL_00A2: ldarg.0
  IL_00A3: ldflda 0x04000EA9  // <<-ctor>b__8>d::<>u__1
  IL_00A8: initobj 0x1B00025F
  IL_00AE: ldarg.0
  IL_00AF: ldc.i4.m1
  IL_00B0: dup
  IL_00B1: stloc.0
  IL_00B2: stfld 0x04000EA6  // <<-ctor>b__8>d::<>1__state
  IL_00B7: ldloca.s 4
  IL_00B9: call 0x0A00081B  // ::GetResult
  IL_00BE: stloc.2
  IL_00BF: ldloc.1
  IL_00C0: ldfld 0x04000E9D  // <>c__DisplayClass11_0::<>4__this
  IL_00C5: ldfld 0x04000E8A  // RuinaModStudio.Views.QuickJumpWindow::_closing
  IL_00CA: callvirt 0x0A0005AB  // System.Threading.CancellationTokenSource::get_IsCancellationRequested
  IL_00CF: brfalse.s IL_00D6
  IL_00D1: leave IL_018F
  IL_00D6: ldloc.1
  IL_00D7: ldfld 0x04000E9D  // <>c__DisplayClass11_0::<>4__this
  IL_00DC: ldfld 0x04000E87  // RuinaModStudio.Views.QuickJumpWindow::_all
  IL_00E1: ldsfld 0x04000E97  // <>c::<>9__11_11
  IL_00E6: dup
  IL_00E7: brtrue.s IL_0100
  IL_00E9: pop
  IL_00EA: ldsfld 0x04000E96  // <>c::<>9
  IL_00EF: ldftn 0x06000B65  // <>c::<.ctor>b__11_11
  IL_00F5: newobj 0x0A00081C  // ::.ctor
  IL_00FA: dup
  IL_00FB: stsfld 0x04000E97  // <>c::<>9__11_11
  IL_0100: callvirt 0x0A00081D  // ::FindIndex
  IL_0105: stloc.3
  IL_0106: ldloc.1
  IL_0107: ldfld 0x04000E9D  // <>c__DisplayClass11_0::<>4__this
  IL_010C: ldfld 0x04000E87  // RuinaModStudio.Views.QuickJumpWindow::_all
  IL_0111: ldloc.3
  IL_0112: ldc.i4.0
  IL_0113: blt.s IL_0118
  IL_0115: ldloc.3
  IL_0116: br.s IL_0128
  IL_0118: ldloc.1
  IL_0119: ldfld 0x04000E9D  // <>c__DisplayClass11_0::<>4__this
  IL_011E: ldfld 0x04000E87  // RuinaModStudio.Views.QuickJumpWindow::_all
  IL_0123: callvirt 0x0A00081E  // ::get_Count
  IL_0128: ldloc.2
  IL_0129: callvirt 0x0A00081F  // ::InsertRange
  IL_012E: ldloc.1
  IL_012F: ldfld 0x04000E9D  // <>c__DisplayClass11_0::<>4__this
  IL_0134: call 0x06000B54  // RuinaModStudio.Views.QuickJumpWindow::UpdateSources
  IL_0139: ldloc.1
  IL_013A: ldfld 0x04000E9D  // <>c__DisplayClass11_0::<>4__this
  IL_013F: call 0x06000B57  // RuinaModStudio.Views.QuickJumpWindow::ApplyFilter
  IL_0144: leave.s IL_0174
  IL_0146: pop
  IL_0147: leave.s IL_0174
  IL_0149: stloc.s 6
  IL_014B: ldloc.1
  IL_014C: ldfld 0x04000E9D  // <>c__DisplayClass11_0::<>4__this
  IL_0151: ldstr 0x70018C40  // "  ·  工程索引未完成，"
  IL_0156: ldloc.s 6
  IL_0158: callvirt 0x0A0000E5  // System.Exception::get_Message
  IL_015D: call 0x0A0000DE  // System.String::Concat
  IL_0162: stfld 0x04000E8C  // RuinaModStudio.Views.QuickJumpWindow::_notice
  IL_0167: ldloc.1
  IL_0168: ldfld 0x04000E9D  // <>c__DisplayClass11_0::<>4__this
  IL_016D: call 0x06000B57  // RuinaModStudio.Views.QuickJumpWindow::ApplyFilter
  IL_0172: leave.s IL_0174
  IL_0174: leave.s IL_018F
  IL_0176: stloc.s 7
  IL_0178: ldarg.0
  IL_0179: ldc.i4.s -2
  IL_017B: stfld 0x04000EA6  // <<-ctor>b__8>d::<>1__state
  IL_0180: ldarg.0
  IL_0181: ldflda 0x04000EA7  // <<-ctor>b__8>d::<>t__builder
  IL_0186: ldloc.s 7
  IL_0188: call 0x0A000162  // System.Runtime.CompilerServices.AsyncVoidMethodBuilder::SetException
  IL_018D: leave.s IL_01A2
  IL_018F: ldarg.0
  IL_0190: ldc.i4.s -2
  IL_0192: stfld 0x04000EA6  // <<-ctor>b__8>d::<>1__state
  IL_0197: ldarg.0
  IL_0198: ldflda 0x04000EA7  // <<-ctor>b__8>d::<>t__builder
  IL_019D: call 0x0A000163  // System.Runtime.CompilerServices.AsyncVoidMethodBuilder::SetResult
  IL_01A2: ret
.eh.fat 0 61 265 326 3 16777591
.eh.fat 0 61 265 329 43 16777305
.eh.fat 0 14 360 374 25 16777305
.end

.method 0x06000B7A <<-ctor>b__8>d::SetStateMachine
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldflda 0x04000EA7  // <<-ctor>b__8>d::<>t__builder
  IL_0006: ldarg.1
  IL_0007: call 0x0A000165  // System.Runtime.CompilerServices.AsyncVoidMethodBuilder::SetStateMachine
  IL_000C: ret
.end

.method 0x06000B7C <>c__DisplayClass14_0::<ProjectEntries>b__0
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: callvirt 0x06000B4D  // RuinaModStudio.Views.QuickJumpEntry::<Clone>$
  IL_0006: dup
  IL_0007: ldarg.0
  IL_0008: ldfld 0x04000EAA  // <>c__DisplayClass14_0::project
  IL_000D: callvirt 0x06001A7A  // RuinaModStudio.Models.ModProject::get_Id
  IL_0012: callvirt 0x06000B43  // RuinaModStudio.Views.QuickJumpEntry::set_Context
  IL_0017: ret
.end

.method 0x06000B7E <>c__DisplayClass14_1::<ProjectEntries>b__1
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: callvirt 0x06001314  // RuinaModStudio.Services.InvitationTable::get_Key
  IL_0006: ldarg.0
  IL_0007: ldfld 0x04000EAB  // <>c__DisplayClass14_1::key
  IL_000C: callvirt 0x060014C3  // RuinaModStudio.Services.RecordKey::get_Table
  IL_0011: call 0x0A000062  // System.String::op_Equality
  IL_0016: ret
.end

.method 0x06000B80 <>c__DisplayClass15_0::<ApplyFilter>b__0
.header 0x3013 4 0x11000376
  IL_0000: newobj 0x0A000820  // ::.ctor
  IL_0005: stloc.0
  IL_0006: ldarg.0
  IL_0007: ldfld 0x04000EAC  // <>c__DisplayClass15_0::data
  IL_000C: stloc.1
  IL_000D: ldc.i4.0
  IL_000E: stloc.2
  IL_000F: br IL_00DD
  IL_0014: ldloc.1
  IL_0015: ldloc.2
  IL_0016: ldelem.ref
  IL_0017: stloc.3
  IL_0018: ldarg.0
  IL_0019: ldfld 0x04000EAD  // <>c__DisplayClass15_0::<>4__this
  IL_001E: ldfld 0x04000E8A  // RuinaModStudio.Views.QuickJumpWindow::_closing
  IL_0023: callvirt 0x0A0005AB  // System.Threading.CancellationTokenSource::get_IsCancellationRequested
  IL_0028: brtrue IL_00E6
  IL_002D: ldarg.0
  IL_002E: ldfld 0x04000EAE  // <>c__DisplayClass15_0::request
  IL_0033: ldarg.0
  IL_0034: ldfld 0x04000EAD  // <>c__DisplayClass15_0::<>4__this
  IL_0039: ldflda 0x04000E8B  // RuinaModStudio.Views.QuickJumpWindow::_request
  IL_003E: call 0x0A000821  // System.Threading.Volatile::Read
  IL_0043: bne.un IL_00E6
  IL_0048: ldarg.0
  IL_0049: ldfld 0x04000EAF  // <>c__DisplayClass15_0::origin
  IL_004E: brfalse.s IL_0062
  IL_0050: ldarg.0
  IL_0051: ldfld 0x04000EAF  // <>c__DisplayClass15_0::origin
  IL_0056: ldstr 0x7000D5D4  // "全部来源"
  IL_005B: call 0x0A000062  // System.String::op_Equality
  IL_0060: brfalse.s IL_0067
  IL_0062: ldc.i4.1
  IL_0063: stloc.s 6
  IL_0065: br.s IL_006A
  IL_0067: ldc.i4.0
  IL_0068: stloc.s 6
  IL_006A: ldloc.s 6
  IL_006C: brtrue.s IL_0081
  IL_006E: ldloc.3
  IL_006F: callvirt 0x06000B3C  // RuinaModStudio.Views.QuickJumpEntry::get_Origin
  IL_0074: ldarg.0
  IL_0075: ldfld 0x04000EAF  // <>c__DisplayClass15_0::origin
  IL_007A: call 0x0A0002BE  // System.String::op_Inequality
  IL_007F: brtrue.s IL_00D9
  IL_0081: ldarg.0
  IL_0082: ldfld 0x04000EB0  // <>c__DisplayClass15_0::keys
  IL_0087: brfalse.s IL_009C
  IL_0089: ldarg.0
  IL_008A: ldfld 0x04000EB0  // <>c__DisplayClass15_0::keys
  IL_008F: ldloc.3
  IL_0090: callvirt 0x06000B44  // RuinaModStudio.Views.QuickJumpEntry::get_Key
  IL_0095: call 0x2B00009D  // System.Array::IndexOf
  IL_009A: br.s IL_009D
  IL_009C: ldc.i4.0
  IL_009D: stloc.s 4
  IL_009F: ldloc.s 4
  IL_00A1: ldc.i4.0
  IL_00A2: blt.s IL_00D9
  IL_00A4: ldloc.3
  IL_00A5: ldarg.0
  IL_00A6: ldfld 0x04000EB1  // <>c__DisplayClass15_0::terms
  IL_00AB: ldarg.0
  IL_00AC: ldfld 0x04000EAD  // <>c__DisplayClass15_0::<>4__this
  IL_00B1: ldfld 0x04000E89  // RuinaModStudio.Views.QuickJumpWindow::_phonetic
  IL_00B6: callvirt 0x06000B45  // RuinaModStudio.Views.QuickJumpEntry::Score
  IL_00BB: stloc.s 5
  IL_00BD: ldloc.s 5
  IL_00BF: ldc.i4.0
  IL_00C0: blt.s IL_00D9
  IL_00C2: ldloc.0
  IL_00C3: ldloc.3
  IL_00C4: ldloc.s 5
  IL_00C6: ldc.i4 128
  IL_00CB: mul
  IL_00CC: ldloc.s 4
  IL_00CE: sub
  IL_00CF: newobj 0x0A000822  // ::.ctor
  IL_00D4: callvirt 0x0A000823  // ::Add
  IL_00D9: ldloc.2
  IL_00DA: ldc.i4.1
  IL_00DB: add
  IL_00DC: stloc.2
  IL_00DD: ldloc.2
  IL_00DE: ldloc.1
  IL_00DF: ldlen
  IL_00E0: conv.i4
  IL_00E1: blt IL_0014
  IL_00E6: ldloc.0
  IL_00E7: callvirt 0x0A000824  // ::get_Count
  IL_00EC: ldloc.0
  IL_00ED: ldsfld 0x04000E9A  // <>c::<>9__15_1
  IL_00F2: dup
  IL_00F3: brtrue.s IL_010C
  IL_00F5: pop
  IL_00F6: ldsfld 0x04000E96  // <>c::<>9
  IL_00FB: ldftn 0x06000B68  // <>c::<ApplyFilter>b__15_1
  IL_0101: newobj 0x0A000825  // ::.ctor
  IL_0106: dup
  IL_0107: stsfld 0x04000E9A  // <>c::<>9__15_1
  IL_010C: call 0x2B000486  // System.Linq.Enumerable::OrderByDescending
  IL_0111: ldc.i4.s 100
  IL_0113: call 0x2B000487  // System.Linq.Enumerable::Take
  IL_0118: ldsfld 0x04000E9B  // <>c::<>9__15_2
  IL_011D: dup
  IL_011E: brtrue.s IL_0137
  IL_0120: pop
  IL_0121: ldsfld 0x04000E96  // <>c::<>9
  IL_0126: ldftn 0x06000B69  // <>c::<ApplyFilter>b__15_2
  IL_012C: newobj 0x0A000826  // ::.ctor
  IL_0131: dup
  IL_0132: stsfld 0x04000E9B  // <>c::<>9__15_2
  IL_0137: call 0x2B000488  // System.Linq.Enumerable::Select
  IL_013C: call 0x2B00047F  // System.Linq.Enumerable::ToList
  IL_0141: newobj 0x0A000827  // ::.ctor
  IL_0146: ret
.end

.method 0x06000B81 <ApplyFilter>d__15::MoveNext
.header 0x301b 4 0x11000377
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04000EB2  // <ApplyFilter>d__15::<>1__state
  IL_0006: stloc.0
  IL_0007: ldarg.0
  IL_0008: ldfld 0x04000EB4  // <ApplyFilter>d__15::<>4__this
  IL_000D: stloc.1
  IL_000E: ldloc.0
  IL_000F: brfalse IL_0174
  IL_0014: ldarg.0
  IL_0015: newobj 0x06000B7F  // <>c__DisplayClass15_0::.ctor
  IL_001A: stfld 0x04000EB5  // <ApplyFilter>d__15::<>8__1
  IL_001F: ldarg.0
  IL_0020: ldfld 0x04000EB5  // <ApplyFilter>d__15::<>8__1
  IL_0025: ldarg.0
  IL_0026: ldfld 0x04000EB4  // <ApplyFilter>d__15::<>4__this
  IL_002B: stfld 0x04000EAD  // <>c__DisplayClass15_0::<>4__this
  IL_0030: ldloc.1
  IL_0031: ldfld 0x04000E8A  // RuinaModStudio.Views.QuickJumpWindow::_closing
  IL_0036: callvirt 0x0A0005AB  // System.Threading.CancellationTokenSource::get_IsCancellationRequested
  IL_003B: brfalse.s IL_0042
  IL_003D: leave IL_027C
  IL_0042: ldarg.0
  IL_0043: ldfld 0x04000EB5  // <ApplyFilter>d__15::<>8__1
  IL_0048: ldloc.1
  IL_0049: ldloc.1
  IL_004A: ldfld 0x04000E8B  // RuinaModStudio.Views.QuickJumpWindow::_request
  IL_004F: ldc.i4.1
  IL_0050: add
  IL_0051: stloc.s 4
  IL_0053: ldloc.s 4
  IL_0055: stfld 0x04000E8B  // RuinaModStudio.Views.QuickJumpWindow::_request
  IL_005A: ldloc.s 4
  IL_005C: stfld 0x04000EAE  // <>c__DisplayClass15_0::request
  IL_0061: ldloc.1
  IL_0062: ldfld 0x04000E93  // RuinaModStudio.Views.QuickJumpWindow::Results
  IL_0067: ldc.i4.m1
  IL_0068: callvirt 0x0A000187  // Avalonia.Controls.Primitives.SelectingItemsControl::set_SelectedIndex
  IL_006D: ldarg.0
  IL_006E: ldfld 0x04000EB5  // <ApplyFilter>d__15::<>8__1
  IL_0073: ldloc.1
  IL_0074: ldfld 0x04000E8F  // RuinaModStudio.Views.QuickJumpWindow::Origin
  IL_0079: callvirt 0x0A000190  // Avalonia.Controls.Primitives.SelectingItemsControl::get_SelectedItem
  IL_007E: isinst 0x01000006  // System.String
  IL_0083: stfld 0x04000EAF  // <>c__DisplayClass15_0::origin
  IL_0088: ldloc.1
  IL_0089: ldfld 0x04000E90  // RuinaModStudio.Views.QuickJumpWindow::Scope
  IL_008E: callvirt 0x0A000190  // Avalonia.Controls.Primitives.SelectingItemsControl::get_SelectedItem
  IL_0093: isinst 0x01000006  // System.String
  IL_0098: stloc.2
  IL_0099: ldarg.0
  IL_009A: ldfld 0x04000EB5  // <ApplyFilter>d__15::<>8__1
  IL_009F: ldloc.1
  IL_00A0: ldfld 0x04000E8E  // RuinaModStudio.Views.QuickJumpWindow::QueryText
  IL_00A5: callvirt 0x0A000107  // Avalonia.Controls.TextBox::get_Text
  IL_00AA: dup
  IL_00AB: brtrue.s IL_00B3
  IL_00AD: pop
  IL_00AE: ldstr 0x700012C1  // ""
  IL_00B3: ldc.i4.s 32
  IL_00B5: ldc.i4.1
  IL_00B6: callvirt 0x0A0001F6  // System.String::Split
  IL_00BB: stfld 0x04000EB1  // <>c__DisplayClass15_0::terms
  IL_00C0: ldarg.0
  IL_00C1: ldfld 0x04000EB5  // <ApplyFilter>d__15::<>8__1
  IL_00C6: ldloc.1
  IL_00C7: ldfld 0x04000E87  // RuinaModStudio.Views.QuickJumpWindow::_all
  IL_00CC: callvirt 0x0A000828  // ::ToArray
  IL_00D1: stfld 0x04000EAC  // <>c__DisplayClass15_0::data
  IL_00D6: ldloc.2
  IL_00D7: ldstr 0x70018886  // "我的收藏"
  IL_00DC: call 0x0A000062  // System.String::op_Equality
  IL_00E1: brtrue.s IL_00F2
  IL_00E3: ldloc.2
  IL_00E4: ldstr 0x70018890  // "最近访问"
  IL_00E9: call 0x0A000062  // System.String::op_Equality
  IL_00EE: brtrue.s IL_0106
  IL_00F0: br.s IL_011A
  IL_00F2: ldloc.1
  IL_00F3: ldfld 0x04000E88  // RuinaModStudio.Views.QuickJumpWindow::_settings
  IL_00F8: callvirt 0x06001A8F  // RuinaModStudio.Models.UserSettings::get_JumpFavorites
  IL_00FD: callvirt 0x0A00016D  // ::ToArray
  IL_0102: stloc.s 5
  IL_0104: br.s IL_011D
  IL_0106: ldloc.1
  IL_0107: ldfld 0x04000E88  // RuinaModStudio.Views.QuickJumpWindow::_settings
  IL_010C: callvirt 0x06001A91  // RuinaModStudio.Models.UserSettings::get_JumpRecent
  IL_0111: callvirt 0x0A00016D  // ::ToArray
  IL_0116: stloc.s 5
  IL_0118: br.s IL_011D
  IL_011A: ldnull
  IL_011B: stloc.s 5
  IL_011D: ldarg.0
  IL_011E: ldfld 0x04000EB5  // <ApplyFilter>d__15::<>8__1
  IL_0123: ldloc.s 5
  IL_0125: stfld 0x04000EB0  // <>c__DisplayClass15_0::keys
  IL_012A: ldarg.0
  IL_012B: ldfld 0x04000EB5  // <ApplyFilter>d__15::<>8__1
  IL_0130: ldftn 0x06000B80  // <>c__DisplayClass15_0::<ApplyFilter>b__0
  IL_0136: newobj 0x0A000829  // ::.ctor
  IL_013B: call 0x2B000489  // System.Threading.Tasks.Task::Run
  IL_0140: callvirt 0x0A00082A  // ::GetAwaiter
  IL_0145: stloc.s 6
  IL_0147: ldloca.s 6
  IL_0149: call 0x0A00082B  // ::get_IsCompleted
  IL_014E: brtrue.s IL_0191
  IL_0150: ldarg.0
  IL_0151: ldc.i4.0
  IL_0152: dup
  IL_0153: stloc.0
  IL_0154: stfld 0x04000EB2  // <ApplyFilter>d__15::<>1__state
  IL_0159: ldarg.0
  IL_015A: ldloc.s 6
  IL_015C: stfld 0x04000EB6  // <ApplyFilter>d__15::<>u__1
  IL_0161: ldarg.0
  IL_0162: ldflda 0x04000EB3  // <ApplyFilter>d__15::<>t__builder
  IL_0167: ldloca.s 6
  IL_0169: ldarg.0
  IL_016A: call 0x2B00048A  // System.Runtime.CompilerServices.AsyncVoidMethodBuilder::AwaitUnsafeOnCompleted
  IL_016F: leave IL_0296
  IL_0174: ldarg.0
  IL_0175: ldfld 0x04000EB6  // <ApplyFilter>d__15::<>u__1
  IL_017A: stloc.s 6
  IL_017C: ldarg.0
  IL_017D: ldflda 0x04000EB6  // <ApplyFilter>d__15::<>u__1
  IL_0182: initobj 0x1B000267
  IL_0188: ldarg.0
  IL_0189: ldc.i4.m1
  IL_018A: dup
  IL_018B: stloc.0
  IL_018C: stfld 0x04000EB2  // <ApplyFilter>d__15::<>1__state
  IL_0191: ldloca.s 6
  IL_0193: call 0x0A00082C  // ::GetResult
  IL_0198: stloc.3
  IL_0199: ldloc.1
  IL_019A: ldfld 0x04000E8A  // RuinaModStudio.Views.QuickJumpWindow::_closing
  IL_019F: callvirt 0x0A0005AB  // System.Threading.CancellationTokenSource::get_IsCancellationRequested
  IL_01A4: brtrue.s IL_01B9
  IL_01A6: ldarg.0
  IL_01A7: ldfld 0x04000EB5  // <ApplyFilter>d__15::<>8__1
  IL_01AC: ldfld 0x04000EAE  // <>c__DisplayClass15_0::request
  IL_01B1: ldloc.1
  IL_01B2: ldfld 0x04000E8B  // RuinaModStudio.Views.QuickJumpWindow::_request
  IL_01B7: beq.s IL_01BE
  IL_01B9: leave IL_027C
  IL_01BE: ldloc.1
  IL_01BF: ldfld 0x04000E93  // RuinaModStudio.Views.QuickJumpWindow::Results
  IL_01C4: ldloc.3
  IL_01C5: ldfld 0x0A00082D  // ::Item2
  IL_01CA: callvirt 0x0A000186  // Avalonia.Controls.ItemsControl::set_ItemsSource
  IL_01CF: ldloc.1
  IL_01D0: ldfld 0x04000E93  // RuinaModStudio.Views.QuickJumpWindow::Results
  IL_01D5: ldloc.3
  IL_01D6: ldfld 0x0A00082E  // ::Item1
  IL_01DB: brfalse.s IL_01E0
  IL_01DD: ldc.i4.0
  IL_01DE: br.s IL_01E1
  IL_01E0: ldc.i4.m1
  IL_01E1: callvirt 0x0A000187  // Avalonia.Controls.Primitives.SelectingItemsControl::set_SelectedIndex
  IL_01E6: ldloc.1
  IL_01E7: ldfld 0x04000E94  // RuinaModStudio.Views.QuickJumpWindow::Hint
  IL_01EC: ldc.i4.s 26
  IL_01EE: ldc.i4.2
  IL_01EF: newobj 0x0A0000C7  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::.ctor
  IL_01F4: stloc.s 7
  IL_01F6: ldloca.s 7
  IL_01F8: ldloc.3
  IL_01F9: ldfld 0x0A00082E  // ::Item1
  IL_01FE: ldstr 0x70003756  // "N0"
  IL_0203: call 0x2B000095  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_0208: ldloca.s 7
  IL_020A: ldstr 0x7000241C  // " 项"
  IL_020F: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_0214: ldloca.s 7
  IL_0216: ldloc.3
  IL_0217: ldfld 0x0A00082E  // ::Item1
  IL_021C: ldc.i4.s 100
  IL_021E: bgt.s IL_0227
  IL_0220: ldstr 0x700012C1  // ""
  IL_0225: br.s IL_022C
  IL_0227: ldstr 0x70018C5C  // "，显示前 100 项"
  IL_022C: call 0x0A0000CB  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_0231: ldloca.s 7
  IL_0233: ldstr 0x70018C72  // "  ·  Enter 打开  ·  Esc 关闭"
  IL_0238: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_023D: ldloca.s 7
  IL_023F: call 0x0A0000CE  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::ToStringAndClear
  IL_0244: ldloc.1
  IL_0245: ldfld 0x04000E8C  // RuinaModStudio.Views.QuickJumpWindow::_notice
  IL_024A: call 0x0A0000DE  // System.String::Concat
  IL_024F: callvirt 0x0A00010C  // Avalonia.Controls.TextBlock::set_Text
  IL_0254: ldloc.1
  IL_0255: call 0x06000B58  // RuinaModStudio.Views.QuickJumpWindow::UpdateStar
  IL_025A: leave.s IL_027C
  IL_025C: stloc.s 8
  IL_025E: ldarg.0
  IL_025F: ldc.i4.s -2
  IL_0261: stfld 0x04000EB2  // <ApplyFilter>d__15::<>1__state
  IL_0266: ldarg.0
  IL_0267: ldnull
  IL_0268: stfld 0x04000EB5  // <ApplyFilter>d__15::<>8__1
  IL_026D: ldarg.0
  IL_026E: ldflda 0x04000EB3  // <ApplyFilter>d__15::<>t__builder
  IL_0273: ldloc.s 8
  IL_0275: call 0x0A000162  // System.Runtime.CompilerServices.AsyncVoidMethodBuilder::SetException
  IL_027A: leave.s IL_0296
  IL_027C: ldarg.0
  IL_027D: ldc.i4.s -2
  IL_027F: stfld 0x04000EB2  // <ApplyFilter>d__15::<>1__state
  IL_0284: ldarg.0
  IL_0285: ldnull
  IL_0286: stfld 0x04000EB5  // <ApplyFilter>d__15::<>8__1
  IL_028B: ldarg.0
  IL_028C: ldflda 0x04000EB3  // <ApplyFilter>d__15::<>t__builder
  IL_0291: call 0x0A000163  // System.Runtime.CompilerServices.AsyncVoidMethodBuilder::SetResult
  IL_0296: ret
.eh.fat 0 14 590 604 32 16777305
.end

.method 0x06000B82 <ApplyFilter>d__15::SetStateMachine
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldflda 0x04000EB3  // <ApplyFilter>d__15::<>t__builder
  IL_0006: ldarg.1
  IL_0007: call 0x0A000165  // System.Runtime.CompilerServices.AsyncVoidMethodBuilder::SetStateMachine
  IL_000C: ret
.end

.method 0x06000B83 _______________________________________________________::Build_1
.header 0x3013 12 0x11000378
  IL_0000: ldarg.0
  IL_0001: call 0x06000B84  // _______________________________________________________::CreateContext
  IL_0006: stloc.0
  IL_0007: ldloc.0
  IL_0008: newobj 0x0A000124  // Avalonia.Controls.Grid::.ctor
  IL_000D: stfld 0x0A000811  // ::IntermediateRoot
  IL_0012: ldloc.0
  IL_0013: ldfld 0x0A000811  // ::IntermediateRoot
  IL_0018: dup
  IL_0019: dup
  IL_001A: dup
  IL_001B: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_0020: stloc.1
  IL_0021: ldloc.0
  IL_0022: ldloc.1
  IL_0023: callvirt 0x0A000812  // ::PushParent
  IL_0028: ldloc.1
  IL_0029: dup
  IL_002A: newobj 0x0A000140  // Avalonia.Controls.ColumnDefinitions::.ctor
  IL_002F: dup
  IL_0030: ldc.i4.2
  IL_0031: callvirt 0x0A000141  // ::set_Capacity
  IL_0036: dup
  IL_0037: ldc.r8 0x1.6800000000000p+6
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
  IL_006A: callvirt 0x0A000144  // Avalonia.Controls.Grid::set_ColumnDefinitions
  IL_006F: dup
  IL_0070: ldc.r8 0x1.8000000000000p+3
  IL_0079: callvirt 0x0A000145  // Avalonia.Controls.Grid::set_ColumnSpacing
  IL_007E: dup
  IL_007F: ldc.r8 0x1.0000000000000p+1
  IL_0088: ldc.r8 0x1.8000000000000p+1
  IL_0091: ldc.r8 0x1.0000000000000p+1
  IL_009A: ldc.r8 0x1.8000000000000p+1
  IL_00A3: newobj 0x0A000090  // Avalonia.Thickness::.ctor
  IL_00A8: callvirt 0x0A000126  // Avalonia.Layout.Layoutable::set_Margin
  IL_00AD: dup
  IL_00AE: dup
  IL_00AF: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_00B4: newobj 0x0A000132  // Avalonia.Controls.TextBlock::.ctor
  IL_00B9: dup
  IL_00BA: stloc.2
  IL_00BB: dup
  IL_00BC: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_00C1: callvirt 0x0A000130  // ::Add
  IL_00C6: pop
  IL_00C7: ldloc.2
  IL_00C8: dup
  IL_00C9: stloc.3
  IL_00CA: ldloc.0
  IL_00CB: ldloc.3
  IL_00CC: callvirt 0x0A000812  // ::PushParent
  IL_00D1: ldloc.3
  IL_00D2: dup
  IL_00D3: ldsfld 0x0A0001E0  // Avalonia.Controls.TextBlock::TextProperty
  IL_00D8: newobj 0x0A0001E1  // Avalonia.Data.CompiledBindingPathBuilder::.ctor
  IL_00DD: call 0x06001B4C  // CompiledAvaloniaXaml.XamlIlHelpers::___________________________________________________________
  IL_00E2: ldnull
  IL_00E3: ldftn 0x0A0001E2  // Avalonia.Markup.Xaml.MarkupExtensions.CompiledBindings.PropertyInfoAccessorFactory::CreateInpcPropertyAccessor
  IL_00E9: newobj 0x0A0001E3  // ::.ctor
  IL_00EE: ldc.i4.0
  IL_00EF: callvirt 0x2B00048B  // Avalonia.Data.CompiledBindingPathBuilder::Property
  IL_00F4: callvirt 0x0A0001E5  // Avalonia.Data.CompiledBindingPathBuilder::Build
  IL_00F9: newobj 0x0A0001E6  // Avalonia.Markup.Xaml.MarkupExtensions.CompiledBindingExtension::.ctor
  IL_00FE: dup
  IL_00FF: pop
  IL_0100: ldloc.0
  IL_0101: ldloc.0
  IL_0102: ldsfld 0x0A0001E0  // Avalonia.Controls.TextBlock::TextProperty
  IL_0107: stfld 0x0A000813  // ::ProvideTargetProperty
  IL_010C: callvirt 0x0A0001E7  // Avalonia.Markup.Xaml.MarkupExtensions.CompiledBindingExtension::ProvideValue
  IL_0111: ldloc.0
  IL_0112: ldnull
  IL_0113: stfld 0x0A000813  // ::ProvideTargetProperty
  IL_0118: callvirt 0x0A000122  // Avalonia.AvaloniaObject::Bind
  IL_011D: pop
  IL_011E: dup
  IL_011F: callvirt 0x0A000137  // Avalonia.StyledElement::get_Classes
  IL_0124: ldstr 0x700006A6  // "muted"
  IL_0129: callvirt 0x0A000138  // Avalonia.Controls.Classes::Add
  IL_012E: dup
  IL_012F: ldc.r8 0x1.8000000000000p+3
  IL_0138: callvirt 0x0A000133  // Avalonia.Controls.TextBlock::set_FontSize
  IL_013D: ldc.i4.2
  IL_013E: callvirt 0x0A0001C0  // Avalonia.Layout.Layoutable::set_VerticalAlignment
  IL_0143: ldloc.0
  IL_0144: callvirt 0x0A000815  // ::PopParent
  IL_0149: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_014E: dup
  IL_014F: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_0154: newobj 0x0A00012F  // Avalonia.Controls.StackPanel::.ctor
  IL_0159: dup
  IL_015A: stloc.s 4
  IL_015C: dup
  IL_015D: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_0162: callvirt 0x0A000130  // ::Add
  IL_0167: pop
  IL_0168: ldloc.s 4
  IL_016A: dup
  IL_016B: stloc.s 5
  IL_016D: ldloc.0
  IL_016E: ldloc.s 5
  IL_0170: callvirt 0x0A000812  // ::PushParent
  IL_0175: ldloc.s 5
  IL_0177: dup
  IL_0178: ldc.i4.1
  IL_0179: call 0x0A000146  // Avalonia.Controls.Grid::SetColumn
  IL_017E: dup
  IL_017F: ldc.r8 0x1.0000000000000p+1
  IL_0188: callvirt 0x0A000131  // Avalonia.Controls.StackPanel::set_Spacing
  IL_018D: dup
  IL_018E: dup
  IL_018F: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_0194: newobj 0x0A000132  // Avalonia.Controls.TextBlock::.ctor
  IL_0199: dup
  IL_019A: stloc.s 6
  IL_019C: dup
  IL_019D: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_01A2: callvirt 0x0A000130  // ::Add
  IL_01A7: pop
  IL_01A8: ldloc.s 6
  IL_01AA: dup
  IL_01AB: stloc.3
  IL_01AC: ldloc.0
  IL_01AD: ldloc.3
  IL_01AE: callvirt 0x0A000812  // ::PushParent
  IL_01B3: ldloc.3
  IL_01B4: dup
  IL_01B5: ldsfld 0x0A0001E0  // Avalonia.Controls.TextBlock::TextProperty
  IL_01BA: newobj 0x0A0001E1  // Avalonia.Data.CompiledBindingPathBuilder::.ctor
  IL_01BF: call 0x06001B4F  // CompiledAvaloniaXaml.XamlIlHelpers::___
  IL_01C4: ldnull
  IL_01C5: ldftn 0x0A0001E2  // Avalonia.Markup.Xaml.MarkupExtensions.CompiledBindings.PropertyInfoAccessorFactory::CreateInpcPropertyAccessor
  IL_01CB: newobj 0x0A0001E3  // ::.ctor
  IL_01D0: ldc.i4.0
  IL_01D1: callvirt 0x2B00048B  // Avalonia.Data.CompiledBindingPathBuilder::Property
  IL_01D6: callvirt 0x0A0001E5  // Avalonia.Data.CompiledBindingPathBuilder::Build
  IL_01DB: newobj 0x0A0001E6  // Avalonia.Markup.Xaml.MarkupExtensions.CompiledBindingExtension::.ctor
  IL_01E0: dup
  IL_01E1: pop
  IL_01E2: ldloc.0
  IL_01E3: ldloc.0
  IL_01E4: ldsfld 0x0A0001E0  // Avalonia.Controls.TextBlock::TextProperty
  IL_01E9: stfld 0x0A000813  // ::ProvideTargetProperty
  IL_01EE: callvirt 0x0A0001E7  // Avalonia.Markup.Xaml.MarkupExtensions.CompiledBindingExtension::ProvideValue
  IL_01F3: ldloc.0
  IL_01F4: ldnull
  IL_01F5: stfld 0x0A000813  // ::ProvideTargetProperty
  IL_01FA: callvirt 0x0A000122  // Avalonia.AvaloniaObject::Bind
  IL_01FF: pop
  IL_0200: dup
  IL_0201: ldc.i4 600
  IL_0206: callvirt 0x0A000134  // Avalonia.Controls.TextBlock::set_FontWeight
  IL_020B: call 0x0A0001CC  // Avalonia.Media.TextTrimming::get_CharacterEllipsis
  IL_0210: callvirt 0x0A0001CD  // Avalonia.Controls.TextBlock::set_TextTrimming
  IL_0215: ldloc.0
  IL_0216: callvirt 0x0A000815  // ::PopParent
  IL_021B: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_0220: dup
  IL_0221: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_0226: newobj 0x0A000132  // Avalonia.Controls.TextBlock::.ctor
  IL_022B: dup
  IL_022C: stloc.s 7
  IL_022E: dup
  IL_022F: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_0234: callvirt 0x0A000130  // ::Add
  IL_0239: pop
  IL_023A: ldloc.s 7
  IL_023C: dup
  IL_023D: stloc.3
  IL_023E: ldloc.0
  IL_023F: ldloc.3
  IL_0240: callvirt 0x0A000812  // ::PushParent
  IL_0245: ldloc.3
  IL_0246: dup
  IL_0247: ldsfld 0x0A0001E0  // Avalonia.Controls.TextBlock::TextProperty
  IL_024C: newobj 0x0A0001E1  // Avalonia.Data.CompiledBindingPathBuilder::.ctor
  IL_0251: call 0x06001B52  // CompiledAvaloniaXaml.XamlIlHelpers::_______
  IL_0256: ldnull
  IL_0257: ldftn 0x0A0001E2  // Avalonia.Markup.Xaml.MarkupExtensions.CompiledBindings.PropertyInfoAccessorFactory::CreateInpcPropertyAccessor
  IL_025D: newobj 0x0A0001E3  // ::.ctor
  IL_0262: ldc.i4.0
  IL_0263: callvirt 0x2B00048B  // Avalonia.Data.CompiledBindingPathBuilder::Property
  IL_0268: callvirt 0x0A0001E5  // Avalonia.Data.CompiledBindingPathBuilder::Build
  IL_026D: newobj 0x0A0001E6  // Avalonia.Markup.Xaml.MarkupExtensions.CompiledBindingExtension::.ctor
  IL_0272: dup
  IL_0273: pop
  IL_0274: ldloc.0
  IL_0275: ldloc.0
  IL_0276: ldsfld 0x0A0001E0  // Avalonia.Controls.TextBlock::TextProperty
  IL_027B: stfld 0x0A000813  // ::ProvideTargetProperty
  IL_0280: callvirt 0x0A0001E7  // Avalonia.Markup.Xaml.MarkupExtensions.CompiledBindingExtension::ProvideValue
  IL_0285: ldloc.0
  IL_0286: ldnull
  IL_0287: stfld 0x0A000813  // ::ProvideTargetProperty
  IL_028C: callvirt 0x0A000122  // Avalonia.AvaloniaObject::Bind
  IL_0291: pop
  IL_0292: dup
  IL_0293: callvirt 0x0A000137  // Avalonia.StyledElement::get_Classes
  IL_0298: ldstr 0x700006A6  // "muted"
  IL_029D: callvirt 0x0A000138  // Avalonia.Controls.Classes::Add
  IL_02A2: dup
  IL_02A3: ldc.r8 0x1.6000000000000p+3
  IL_02AC: callvirt 0x0A000133  // Avalonia.Controls.TextBlock::set_FontSize
  IL_02B1: call 0x0A0001CC  // Avalonia.Media.TextTrimming::get_CharacterEllipsis
  IL_02B6: callvirt 0x0A0001CD  // Avalonia.Controls.TextBlock::set_TextTrimming
  IL_02BB: ldloc.0
  IL_02BC: callvirt 0x0A000815  // ::PopParent
  IL_02C1: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_02C6: ldloc.0
  IL_02C7: callvirt 0x0A000815  // ::PopParent
  IL_02CC: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_02D1: ldloc.0
  IL_02D2: callvirt 0x0A000815  // ::PopParent
  IL_02D7: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_02DC: ret
.end

.method 0x06000B84 _______________________________________________________::CreateContext
.header 0x3013 5 0x11000379
  IL_0000: ldarg.0
  IL_0001: ldc.i4.1
  IL_0002: newarr 0x01000001  // System.Object
  IL_0007: dup
  IL_0008: ldc.i4.0
  IL_0009: ldsfld 0x04001729  // NamespaceInfo:/Views/QuickJumpWindow.axaml::Singleton
  IL_000E: castclass 0x01000001  // System.Object
  IL_0013: stelem.ref
  IL_0014: ldstr 0x70018B5C  // "avares://RuinaModStudio/Views/QuickJumpWindow.axaml"
  IL_0019: newobj 0x0A00080F  // ::.ctor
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
  IL_004A: castclass 0x0200026B  // RuinaModStudio.Views.QuickJumpWindow
  IL_004F: stfld 0x0A000810  // ::RootObject
  IL_0054: ldloc.0
  IL_0055: ret
.end
