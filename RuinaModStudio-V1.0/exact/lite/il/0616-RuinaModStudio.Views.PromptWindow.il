
.method 0x06000B24 RuinaModStudio.Views.PromptWindow::.ctor
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x0A000101  // Avalonia.Controls.Window::.ctor
  IL_0006: ldarg.0
  IL_0007: ldc.i4.1
  IL_0008: call 0x06000B2B  // RuinaModStudio.Views.PromptWindow::InitializeComponent
  IL_000D: ret
.end

.method 0x06000B25 RuinaModStudio.Views.PromptWindow::.ctor
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x06000B24  // RuinaModStudio.Views.PromptWindow::.ctor
  IL_0006: ldarg.0
  IL_0007: ldarg.1
  IL_0008: call 0x0A00011C  // Avalonia.Controls.Window::set_Title
  IL_000D: ldarg.0
  IL_000E: ldfld 0x04000E77  // RuinaModStudio.Views.PromptWindow::PromptText
  IL_0013: ldarg.2
  IL_0014: callvirt 0x0A00010C  // Avalonia.Controls.TextBlock::set_Text
  IL_0019: ldarg.0
  IL_001A: ldfld 0x04000E78  // RuinaModStudio.Views.PromptWindow::PromptInput
  IL_001F: ldarg.3
  IL_0020: callvirt 0x0A000106  // Avalonia.Controls.TextBox::set_Text
  IL_0025: ldarg.0
  IL_0026: ldfld 0x04000E78  // RuinaModStudio.Views.PromptWindow::PromptInput
  IL_002B: ldc.i4.0
  IL_002C: ldc.i4.0
  IL_002D: callvirt 0x0A000115  // Avalonia.Input.InputElement::Focus
  IL_0032: pop
  IL_0033: ldarg.0
  IL_0034: ldfld 0x04000E78  // RuinaModStudio.Views.PromptWindow::PromptInput
  IL_0039: callvirt 0x0A00048A  // Avalonia.Controls.TextBox::SelectAll
  IL_003E: ret
.end

.method 0x06000B26 RuinaModStudio.Views.PromptWindow::get_Result
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04000E76  // RuinaModStudio.Views.PromptWindow::<Result>k__BackingField
  IL_0006: ret
.end

.method 0x06000B27 RuinaModStudio.Views.PromptWindow::set_Result
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x04000E76  // RuinaModStudio.Views.PromptWindow::<Result>k__BackingField
  IL_0007: ret
.end

.method 0x06000B28 RuinaModStudio.Views.PromptWindow::Ok_Click
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.0
  IL_0002: ldfld 0x04000E78  // RuinaModStudio.Views.PromptWindow::PromptInput
  IL_0007: callvirt 0x0A000107  // Avalonia.Controls.TextBox::get_Text
  IL_000C: dup
  IL_000D: brtrue.s IL_0015
  IL_000F: pop
  IL_0010: ldstr 0x700012C1  // ""
  IL_0015: call 0x06000B27  // RuinaModStudio.Views.PromptWindow::set_Result
  IL_001A: ldarg.0
  IL_001B: ldarg.0
  IL_001C: call 0x06000B26  // RuinaModStudio.Views.PromptWindow::get_Result
  IL_0021: call 0x0A000160  // Avalonia.Controls.Window::Close
  IL_0026: ret
.end

.method 0x06000B2A RuinaModStudio.Views.PromptWindow::PromptInput_KeyDown
.header 0x2 8 0x0
  IL_0000: ldarg.2
  IL_0001: callvirt 0x0A0001D1  // Avalonia.Input.KeyEventArgs::get_Key
  IL_0006: ldc.i4.6
  IL_0007: bne.un.s IL_0012
  IL_0009: ldarg.0
  IL_000A: ldarg.1
  IL_000B: ldarg.2
  IL_000C: call 0x06000B28  // RuinaModStudio.Views.PromptWindow::Ok_Click
  IL_0011: ret
  IL_0012: ldarg.2
  IL_0013: callvirt 0x0A0001D1  // Avalonia.Input.KeyEventArgs::get_Key
  IL_0018: ldc.i4.s 13
  IL_001A: bne.un.s IL_0024
  IL_001C: ldarg.0
  IL_001D: ldarg.1
  IL_001E: ldarg.2
  IL_001F: call 0x06000B29  // RuinaModStudio.Views.PromptWindow::Cancel_Click
  IL_0024: ret
.end

.method 0x06000B2B RuinaModStudio.Views.PromptWindow::InitializeComponent
.header 0x3013 3 0x11000018
  IL_0000: ldarg.1
  IL_0001: brfalse.s IL_0009
  IL_0003: ldarg.0
  IL_0004: call 0x06000B2D  // RuinaModStudio.Views.PromptWindow::!XamlIlPopulateTrampoline
  IL_0009: ldarg.0
  IL_000A: call 0x0A000112  // Avalonia.Controls.NameScopeExtensions::FindNameScope
  IL_000F: stloc.0
  IL_0010: ldarg.0
  IL_0011: ldloc.0
  IL_0012: brtrue.s IL_0017
  IL_0014: ldnull
  IL_0015: br.s IL_0022
  IL_0017: ldloc.0
  IL_0018: ldstr 0x700186BE  // "PromptText"
  IL_001D: call 0x2B000015  // Avalonia.Controls.NameScopeExtensions::Find
  IL_0022: stfld 0x04000E77  // RuinaModStudio.Views.PromptWindow::PromptText
  IL_0027: ldarg.0
  IL_0028: ldloc.0
  IL_0029: brtrue.s IL_002E
  IL_002B: ldnull
  IL_002C: br.s IL_0039
  IL_002E: ldloc.0
  IL_002F: ldstr 0x700186D4  // "PromptInput"
  IL_0034: call 0x2B000012  // Avalonia.Controls.NameScopeExtensions::Find
  IL_0039: stfld 0x04000E78  // RuinaModStudio.Views.PromptWindow::PromptInput
  IL_003E: ret
.end

.method 0x06000B2C RuinaModStudio.Views.PromptWindow::!XamlIlPopulate
.header 0x3013 11 0x1100036a
  IL_0000: ldarg.0
  IL_0001: ldc.i4.1
  IL_0002: newarr 0x01000001  // System.Object
  IL_0007: dup
  IL_0008: ldc.i4.0
  IL_0009: ldsfld 0x04001727  // NamespaceInfo:/Views/PromptWindow.axaml::Singleton
  IL_000E: castclass 0x01000001  // System.Object
  IL_0013: stelem.ref
  IL_0014: ldstr 0x700186EC  // "avares://RuinaModStudio/Views/PromptWindow.axaml"
  IL_0019: newobj 0x0A0007F5  // ::.ctor
  IL_001E: stloc.0
  IL_001F: ldloc.0
  IL_0020: ldarg.1
  IL_0021: stfld 0x0A0007F6  // ::RootObject
  IL_0026: ldloc.0
  IL_0027: ldarg.1
  IL_0028: stfld 0x0A0007F7  // ::IntermediateRoot
  IL_002D: ldarg.1
  IL_002E: dup
  IL_002F: dup
  IL_0030: dup
  IL_0031: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_0036: stloc.1
  IL_0037: ldloc.0
  IL_0038: ldloc.1
  IL_0039: callvirt 0x0A0007F8  // ::PushParent
  IL_003E: ldloc.1
  IL_003F: dup
  IL_0040: ldstr 0x7001874E  // "输入"
  IL_0045: callvirt 0x0A00011C  // Avalonia.Controls.Window::set_Title
  IL_004A: dup
  IL_004B: ldc.r8 0x1.cc00000000000p+8
  IL_0054: callvirt 0x0A00011D  // Avalonia.Layout.Layoutable::set_Width
  IL_0059: dup
  IL_005A: ldc.i4.2
  IL_005B: callvirt 0x0A0006F8  // Avalonia.Controls.Window::set_SizeToContent
  IL_0060: dup
  IL_0061: ldsfld 0x0A000091  // Avalonia.Controls.Primitives.TemplatedControl::BackgroundProperty
  IL_0066: ldstr 0x70000420  // "AppBackgroundBrush"
  IL_006B: newobj 0x0A000089  // Avalonia.Markup.Xaml.MarkupExtensions.DynamicResourceExtension::.ctor
  IL_0070: dup
  IL_0071: pop
  IL_0072: ldloc.0
  IL_0073: ldloc.0
  IL_0074: ldsfld 0x0A000091  // Avalonia.Controls.Primitives.TemplatedControl::BackgroundProperty
  IL_0079: stfld 0x0A0007F9  // ::ProvideTargetProperty
  IL_007E: callvirt 0x0A00008B  // Avalonia.Markup.Xaml.MarkupExtensions.DynamicResourceExtension::ProvideValue
  IL_0083: ldloc.0
  IL_0084: ldnull
  IL_0085: stfld 0x0A0007F9  // ::ProvideTargetProperty
  IL_008A: callvirt 0x0A000122  // Avalonia.AvaloniaObject::Bind
  IL_008F: pop
  IL_0090: dup
  IL_0091: ldc.i4.2
  IL_0092: callvirt 0x0A000123  // Avalonia.Controls.Window::set_WindowStartupLocation
  IL_0097: dup
  IL_0098: newobj 0x0A00012F  // Avalonia.Controls.StackPanel::.ctor
  IL_009D: dup
  IL_009E: stloc.2
  IL_009F: dup
  IL_00A0: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_00A5: callvirt 0x0A000125  // Avalonia.Controls.ContentControl::set_Content
  IL_00AA: pop
  IL_00AB: ldloc.2
  IL_00AC: dup
  IL_00AD: dup
  IL_00AE: ldc.r8 0x1.4000000000000p+4
  IL_00B7: ldc.r8 0x1.4000000000000p+4
  IL_00C0: ldc.r8 0x1.4000000000000p+4
  IL_00C9: ldc.r8 0x1.4000000000000p+4
  IL_00D2: newobj 0x0A000090  // Avalonia.Thickness::.ctor
  IL_00D7: callvirt 0x0A000126  // Avalonia.Layout.Layoutable::set_Margin
  IL_00DC: dup
  IL_00DD: ldc.r8 0x1.8000000000000p+3
  IL_00E6: callvirt 0x0A000131  // Avalonia.Controls.StackPanel::set_Spacing
  IL_00EB: dup
  IL_00EC: dup
  IL_00ED: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_00F2: newobj 0x0A000132  // Avalonia.Controls.TextBlock::.ctor
  IL_00F7: dup
  IL_00F8: stloc.3
  IL_00F9: dup
  IL_00FA: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_00FF: callvirt 0x0A000130  // ::Add
  IL_0104: pop
  IL_0105: ldloc.3
  IL_0106: dup
  IL_0107: dup
  IL_0108: dup
  IL_0109: ldstr 0x700186BE  // "PromptText"
  IL_010E: callvirt 0x0A00013C  // Avalonia.StyledElement::set_Name
  IL_0113: stloc.s 4
  IL_0115: ldloc.0
  IL_0116: ldfld 0x0A0007FA  // ::AvaloniaNameScope
  IL_011B: ldstr 0x700186BE  // "PromptText"
  IL_0120: ldloc.s 4
  IL_0122: callvirt 0x0A00013E  // Avalonia.Controls.INameScope::Register
  IL_0127: ldc.i4.1
  IL_0128: callvirt 0x0A000136  // Avalonia.Controls.TextBlock::set_TextWrapping
  IL_012D: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_0132: dup
  IL_0133: dup
  IL_0134: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_0139: newobj 0x0A00013B  // Avalonia.Controls.TextBox::.ctor
  IL_013E: dup
  IL_013F: stloc.s 5
  IL_0141: dup
  IL_0142: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_0147: callvirt 0x0A000130  // ::Add
  IL_014C: pop
  IL_014D: ldloc.s 5
  IL_014F: dup
  IL_0150: dup
  IL_0151: dup
  IL_0152: ldstr 0x700186D4  // "PromptInput"
  IL_0157: callvirt 0x0A00013C  // Avalonia.StyledElement::set_Name
  IL_015C: stloc.s 4
  IL_015E: ldloc.0
  IL_015F: ldfld 0x0A0007FA  // ::AvaloniaNameScope
  IL_0164: ldstr 0x700186D4  // "PromptInput"
  IL_0169: ldloc.s 4
  IL_016B: callvirt 0x0A00013E  // Avalonia.Controls.INameScope::Register
  IL_0170: dup
  IL_0171: ldc.i4.2
  IL_0172: callvirt 0x0A00022E  // Avalonia.Controls.TextBox::set_VerticalContentAlignment
  IL_0177: ldloc.s 6
  IL_0179: ldfld 0x0A0001A7  // Avalonia.Input.InputElement::KeyDownEvent
  IL_017E: ldloc.0
  IL_017F: ldfld 0x0A0007F6  // ::RootObject
  IL_0184: ldftn 0x06000B2A  // RuinaModStudio.Views.PromptWindow::PromptInput_KeyDown
  IL_018A: newobj 0x0A0001A8  // ::.ctor
  IL_018F: ldc.i4.5
  IL_0190: ldc.i4.0
  IL_0191: callvirt 0x2B00001D  // Avalonia.Interactivity.Interactive::AddHandler
  IL_0196: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_019B: dup
  IL_019C: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_01A1: newobj 0x0A00012F  // Avalonia.Controls.StackPanel::.ctor
  IL_01A6: dup
  IL_01A7: stloc.s 7
  IL_01A9: dup
  IL_01AA: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_01AF: callvirt 0x0A000130  // ::Add
  IL_01B4: pop
  IL_01B5: ldloc.s 7
  IL_01B7: dup
  IL_01B8: dup
  IL_01B9: ldc.i4.0
  IL_01BA: callvirt 0x0A000152  // Avalonia.Controls.StackPanel::set_Orientation
  IL_01BF: dup
  IL_01C0: ldc.i4.3
  IL_01C1: callvirt 0x0A000153  // Avalonia.Layout.Layoutable::set_HorizontalAlignment
  IL_01C6: dup
  IL_01C7: ldc.r8 0x1.4000000000000p+3
  IL_01D0: callvirt 0x0A000131  // Avalonia.Controls.StackPanel::set_Spacing
  IL_01D5: dup
  IL_01D6: dup
  IL_01D7: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_01DC: newobj 0x0A000154  // Avalonia.Controls.Button::.ctor
  IL_01E1: dup
  IL_01E2: stloc.s 8
  IL_01E4: dup
  IL_01E5: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_01EA: callvirt 0x0A000130  // ::Add
  IL_01EF: pop
  IL_01F0: ldloc.s 8
  IL_01F2: dup
  IL_01F3: dup
  IL_01F4: ldstr 0x700017F3  // "取消"
  IL_01F9: callvirt 0x0A000125  // Avalonia.Controls.ContentControl::set_Content
  IL_01FE: ldloc.s 9
  IL_0200: ldfld 0x0A000156  // Avalonia.Controls.Button::ClickEvent
  IL_0205: ldloc.0
  IL_0206: ldfld 0x0A0007F6  // ::RootObject
  IL_020B: ldftn 0x06000B29  // RuinaModStudio.Views.PromptWindow::Cancel_Click
  IL_0211: newobj 0x0A000157  // ::.ctor
  IL_0216: ldc.i4.5
  IL_0217: ldc.i4.0
  IL_0218: callvirt 0x0A000158  // Avalonia.Interactivity.Interactive::AddHandler
  IL_021D: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_0222: dup
  IL_0223: callvirt 0x0A00012E  // Avalonia.Controls.Panel::get_Children
  IL_0228: newobj 0x0A000154  // Avalonia.Controls.Button::.ctor
  IL_022D: dup
  IL_022E: stloc.s 10
  IL_0230: dup
  IL_0231: callvirt 0x0A00011A  // System.ComponentModel.ISupportInitialize::BeginInit
  IL_0236: callvirt 0x0A000130  // ::Add
  IL_023B: pop
  IL_023C: ldloc.s 10
  IL_023E: dup
  IL_023F: dup
  IL_0240: callvirt 0x0A000137  // Avalonia.StyledElement::get_Classes
  IL_0245: ldstr 0x7000068A  // "primary"
  IL_024A: callvirt 0x0A000138  // Avalonia.Controls.Classes::Add
  IL_024F: dup
  IL_0250: ldstr 0x700035D6  // "确定"
  IL_0255: callvirt 0x0A000125  // Avalonia.Controls.ContentControl::set_Content
  IL_025A: ldloc.s 9
  IL_025C: ldfld 0x0A000156  // Avalonia.Controls.Button::ClickEvent
  IL_0261: ldloc.0
  IL_0262: ldfld 0x0A0007F6  // ::RootObject
  IL_0267: ldftn 0x06000B28  // RuinaModStudio.Views.PromptWindow::Ok_Click
  IL_026D: newobj 0x0A000157  // ::.ctor
  IL_0272: ldc.i4.5
  IL_0273: ldc.i4.0
  IL_0274: callvirt 0x0A000158  // Avalonia.Interactivity.Interactive::AddHandler
  IL_0279: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_027E: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_0283: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_0288: ldloc.0
  IL_0289: callvirt 0x0A0007FB  // ::PopParent
  IL_028E: callvirt 0x0A000135  // System.ComponentModel.ISupportInitialize::EndInit
  IL_0293: isinst 0x0100002C  // Avalonia.StyledElement
  IL_0298: dup
  IL_0299: stloc.s 11
  IL_029B: brfalse IL_02AD
  IL_02A0: ldloc.s 11
  IL_02A2: ldloc.0
  IL_02A3: ldfld 0x0A0007FA  // ::AvaloniaNameScope
  IL_02A8: call 0x0A0000AA  // Avalonia.Controls.NameScope::SetNameScope
  IL_02AD: ldloc.0
  IL_02AE: ldfld 0x0A0007FA  // ::AvaloniaNameScope
  IL_02B3: callvirt 0x0A0000AB  // Avalonia.Controls.INameScope::Complete
  IL_02B8: ret
.end

.method 0x06000B2D RuinaModStudio.Views.PromptWindow::!XamlIlPopulateTrampoline
.header 0x2 8 0x0
  IL_0000: ldsfld 0x04000E79  // RuinaModStudio.Views.PromptWindow::!XamlIlPopulateOverride
  IL_0005: brfalse IL_0016
  IL_000A: ldsfld 0x04000E79  // RuinaModStudio.Views.PromptWindow::!XamlIlPopulateOverride
  IL_000F: ldarg.0
  IL_0010: call 0x0A0000AC  // ::Invoke
  IL_0015: ret
  IL_0016: nop
  IL_0017: ldnull
  IL_0018: call 0x0A000080  // Avalonia.Markup.Xaml.XamlIl.Runtime.XamlIlRuntimeHelpers::CreateRootServiceProviderV3
  IL_001D: ldarg.0
  IL_001E: call 0x06000B2C  // RuinaModStudio.Views.PromptWindow::!XamlIlPopulate
  IL_0023: ret
.end
