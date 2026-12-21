
.method 0x06001C0B NamespaceInfo:/App.axaml::CreateNamespaceInfo
.header 0x3013 3 0x0
  IL_0000: newobj 0x0A000DCC  // Avalonia.Markup.Xaml.XamlIl.Runtime.AvaloniaXamlIlXmlNamespaceInfo::.ctor
  IL_0005: dup
  IL_0006: ldarg.0
  IL_0007: callvirt 0x0A000DCD  // Avalonia.Markup.Xaml.XamlIl.Runtime.AvaloniaXamlIlXmlNamespaceInfo::set_ClrNamespace
  IL_000C: dup
  IL_000D: ldarg.1
  IL_000E: callvirt 0x0A000DCE  // Avalonia.Markup.Xaml.XamlIl.Runtime.AvaloniaXamlIlXmlNamespaceInfo::set_ClrAssemblyName
  IL_0013: ret
.end

.method 0x06001C0C NamespaceInfo:/App.axaml::CreateNamespaces
.header 0x3013 7 0x110005a2
  IL_0000: ldc.i4.2
  IL_0001: newobj 0x0A000DCF  // ::.ctor
  IL_0006: stloc.0
  IL_0007: ldloc.0
  IL_0008: ldstr 0x700012C1  // ""
  IL_000D: ldc.i4.s 32
  IL_000F: newarr 0x0100026E  // Avalonia.Markup.Xaml.XamlIl.Runtime.AvaloniaXamlIlXmlNamespaceInfo
  IL_0014: dup
  IL_0015: ldc.i4.0
  IL_0016: ldstr 0x7002D72C  // "Avalonia"
  IL_001B: ldstr 0x7002D73E  // "Avalonia.Base"
  IL_0020: call 0x06001C0B  // NamespaceInfo:/App.axaml::CreateNamespaceInfo
  IL_0025: stelem.ref
  IL_0026: dup
  IL_0027: ldc.i4.1
  IL_0028: ldstr 0x7002D75A  // "Avalonia.Animation"
  IL_002D: ldstr 0x7002D73E  // "Avalonia.Base"
  IL_0032: call 0x06001C0B  // NamespaceInfo:/App.axaml::CreateNamespaceInfo
  IL_0037: stelem.ref
  IL_0038: dup
  IL_0039: ldc.i4.2
  IL_003A: ldstr 0x7002D780  // "Avalonia.Animation.Easings"
  IL_003F: ldstr 0x7002D73E  // "Avalonia.Base"
  IL_0044: call 0x06001C0B  // NamespaceInfo:/App.axaml::CreateNamespaceInfo
  IL_0049: stelem.ref
  IL_004A: dup
  IL_004B: ldc.i4.3
  IL_004C: ldstr 0x7002D7B6  // "Avalonia.Controls"
  IL_0051: ldstr 0x7002D73E  // "Avalonia.Base"
  IL_0056: call 0x06001C0B  // NamespaceInfo:/App.axaml::CreateNamespaceInfo
  IL_005B: stelem.ref
  IL_005C: dup
  IL_005D: ldc.i4.4
  IL_005E: ldstr 0x7002D7DA  // "Avalonia.Data"
  IL_0063: ldstr 0x7002D73E  // "Avalonia.Base"
  IL_0068: call 0x06001C0B  // NamespaceInfo:/App.axaml::CreateNamespaceInfo
  IL_006D: stelem.ref
  IL_006E: dup
  IL_006F: ldc.i4.5
  IL_0070: ldstr 0x7002D7F6  // "Avalonia.Data.Converters"
  IL_0075: ldstr 0x7002D73E  // "Avalonia.Base"
  IL_007A: call 0x06001C0B  // NamespaceInfo:/App.axaml::CreateNamespaceInfo
  IL_007F: stelem.ref
  IL_0080: dup
  IL_0081: ldc.i4.6
  IL_0082: ldstr 0x7002D828  // "Avalonia.Input"
  IL_0087: ldstr 0x7002D73E  // "Avalonia.Base"
  IL_008C: call 0x06001C0B  // NamespaceInfo:/App.axaml::CreateNamespaceInfo
  IL_0091: stelem.ref
  IL_0092: dup
  IL_0093: ldc.i4.7
  IL_0094: ldstr 0x7002D846  // "Avalonia.Input.GestureRecognizers"
  IL_0099: ldstr 0x7002D73E  // "Avalonia.Base"
  IL_009E: call 0x06001C0B  // NamespaceInfo:/App.axaml::CreateNamespaceInfo
  IL_00A3: stelem.ref
  IL_00A4: dup
  IL_00A5: ldc.i4.8
  IL_00A6: ldstr 0x7002D88A  // "Avalonia.Input.TextInput"
  IL_00AB: ldstr 0x7002D73E  // "Avalonia.Base"
  IL_00B0: call 0x06001C0B  // NamespaceInfo:/App.axaml::CreateNamespaceInfo
  IL_00B5: stelem.ref
  IL_00B6: dup
  IL_00B7: ldc.i4.s 9
  IL_00B9: ldstr 0x7002D8BC  // "Avalonia.Layout"
  IL_00BE: ldstr 0x7002D73E  // "Avalonia.Base"
  IL_00C3: call 0x06001C0B  // NamespaceInfo:/App.axaml::CreateNamespaceInfo
  IL_00C8: stelem.ref
  IL_00C9: dup
  IL_00CA: ldc.i4.s 10
  IL_00CC: ldstr 0x7002D8DC  // "Avalonia.LogicalTree"
  IL_00D1: ldstr 0x7002D73E  // "Avalonia.Base"
  IL_00D6: call 0x06001C0B  // NamespaceInfo:/App.axaml::CreateNamespaceInfo
  IL_00DB: stelem.ref
  IL_00DC: dup
  IL_00DD: ldc.i4.s 11
  IL_00DF: ldstr 0x7002D906  // "Avalonia.Media"
  IL_00E4: ldstr 0x7002D73E  // "Avalonia.Base"
  IL_00E9: call 0x06001C0B  // NamespaceInfo:/App.axaml::CreateNamespaceInfo
  IL_00EE: stelem.ref
  IL_00EF: dup
  IL_00F0: ldc.i4.s 12
  IL_00F2: ldstr 0x7002D924  // "Avalonia.Media.Imaging"
  IL_00F7: ldstr 0x7002D73E  // "Avalonia.Base"
  IL_00FC: call 0x06001C0B  // NamespaceInfo:/App.axaml::CreateNamespaceInfo
  IL_0101: stelem.ref
  IL_0102: dup
  IL_0103: ldc.i4.s 13
  IL_0105: ldstr 0x7002D952  // "Avalonia.Media.Transformation"
  IL_010A: ldstr 0x7002D73E  // "Avalonia.Base"
  IL_010F: call 0x06001C0B  // NamespaceInfo:/App.axaml::CreateNamespaceInfo
  IL_0114: stelem.ref
  IL_0115: dup
  IL_0116: ldc.i4.s 14
  IL_0118: ldstr 0x7002D98E  // "Avalonia.Styling"
  IL_011D: ldstr 0x7002D73E  // "Avalonia.Base"
  IL_0122: call 0x06001C0B  // NamespaceInfo:/App.axaml::CreateNamespaceInfo
  IL_0127: stelem.ref
  IL_0128: dup
  IL_0129: ldc.i4.s 15
  IL_012B: ldstr 0x7002D72C  // "Avalonia"
  IL_0130: ldstr 0x7002D7B6  // "Avalonia.Controls"
  IL_0135: call 0x06001C0B  // NamespaceInfo:/App.axaml::CreateNamespaceInfo
  IL_013A: stelem.ref
  IL_013B: dup
  IL_013C: ldc.i4.s 16
  IL_013E: ldstr 0x7002D9B0  // "Avalonia.Automation"
  IL_0143: ldstr 0x7002D7B6  // "Avalonia.Controls"
  IL_0148: call 0x06001C0B  // NamespaceInfo:/App.axaml::CreateNamespaceInfo
  IL_014D: stelem.ref
  IL_014E: dup
  IL_014F: ldc.i4.s 17
  IL_0151: ldstr 0x7002D7B6  // "Avalonia.Controls"
  IL_0156: ldstr 0x7002D7B6  // "Avalonia.Controls"
  IL_015B: call 0x06001C0B  // NamespaceInfo:/App.axaml::CreateNamespaceInfo
  IL_0160: stelem.ref
  IL_0161: dup
  IL_0162: ldc.i4.s 18
  IL_0164: ldstr 0x7002D9D8  // "Avalonia.Controls.Embedding"
  IL_0169: ldstr 0x7002D7B6  // "Avalonia.Controls"
  IL_016E: call 0x06001C0B  // NamespaceInfo:/App.axaml::CreateNamespaceInfo
  IL_0173: stelem.ref
  IL_0174: dup
  IL_0175: ldc.i4.s 19
  IL_0177: ldstr 0x7002DA10  // "Avalonia.Controls.Presenters"
  IL_017C: ldstr 0x7002D7B6  // "Avalonia.Controls"
  IL_0181: call 0x06001C0B  // NamespaceInfo:/App.axaml::CreateNamespaceInfo
  IL_0186: stelem.ref
  IL_0187: dup
  IL_0188: ldc.i4.s 20
  IL_018A: ldstr 0x7002DA4A  // "Avalonia.Controls.Primitives"
  IL_018F: ldstr 0x7002D7B6  // "Avalonia.Controls"
  IL_0194: call 0x06001C0B  // NamespaceInfo:/App.axaml::CreateNamespaceInfo
  IL_0199: stelem.ref
  IL_019A: dup
  IL_019B: ldc.i4.s 21
  IL_019D: ldstr 0x7002DA84  // "Avalonia.Controls.Shapes"
  IL_01A2: ldstr 0x7002D7B6  // "Avalonia.Controls"
  IL_01A7: call 0x06001C0B  // NamespaceInfo:/App.axaml::CreateNamespaceInfo
  IL_01AC: stelem.ref
  IL_01AD: dup
  IL_01AE: ldc.i4.s 22
  IL_01B0: ldstr 0x7002DAB6  // "Avalonia.Controls.Templates"
  IL_01B5: ldstr 0x7002D7B6  // "Avalonia.Controls"
  IL_01BA: call 0x06001C0B  // NamespaceInfo:/App.axaml::CreateNamespaceInfo
  IL_01BF: stelem.ref
  IL_01C0: dup
  IL_01C1: ldc.i4.s 23
  IL_01C3: ldstr 0x7002DAEE  // "Avalonia.Controls.Notifications"
  IL_01C8: ldstr 0x7002D7B6  // "Avalonia.Controls"
  IL_01CD: call 0x06001C0B  // NamespaceInfo:/App.axaml::CreateNamespaceInfo
  IL_01D2: stelem.ref
  IL_01D3: dup
  IL_01D4: ldc.i4.s 24
  IL_01D6: ldstr 0x7002DB2E  // "Avalonia.Controls.Chrome"
  IL_01DB: ldstr 0x7002D7B6  // "Avalonia.Controls"
  IL_01E0: call 0x06001C0B  // NamespaceInfo:/App.axaml::CreateNamespaceInfo
  IL_01E5: stelem.ref
  IL_01E6: dup
  IL_01E7: ldc.i4.s 25
  IL_01E9: ldstr 0x7002DB60  // "Avalonia.Controls.Documents"
  IL_01EE: ldstr 0x7002D7B6  // "Avalonia.Controls"
  IL_01F3: call 0x06001C0B  // NamespaceInfo:/App.axaml::CreateNamespaceInfo
  IL_01F8: stelem.ref
  IL_01F9: dup
  IL_01FA: ldc.i4.s 26
  IL_01FC: ldstr 0x7002D7DA  // "Avalonia.Data"
  IL_0201: ldstr 0x7002DB98  // "Avalonia.Markup"
  IL_0206: call 0x06001C0B  // NamespaceInfo:/App.axaml::CreateNamespaceInfo
  IL_020B: stelem.ref
  IL_020C: dup
  IL_020D: ldc.i4.s 27
  IL_020F: ldstr 0x7002DBB8  // "Avalonia.Markup.Data"
  IL_0214: ldstr 0x7002DB98  // "Avalonia.Markup"
  IL_0219: call 0x06001C0B  // NamespaceInfo:/App.axaml::CreateNamespaceInfo
  IL_021E: stelem.ref
  IL_021F: dup
  IL_0220: ldc.i4.s 28
  IL_0222: ldstr 0x7002DBE2  // "Avalonia.Markup.Xaml.MarkupExtensions"
  IL_0227: ldstr 0x7002DC2E  // "Avalonia.Markup.Xaml"
  IL_022C: call 0x06001C0B  // NamespaceInfo:/App.axaml::CreateNamespaceInfo
  IL_0231: stelem.ref
  IL_0232: dup
  IL_0233: ldc.i4.s 29
  IL_0235: ldstr 0x7002DC58  // "Avalonia.Markup.Xaml.Styling"
  IL_023A: ldstr 0x7002DC2E  // "Avalonia.Markup.Xaml"
  IL_023F: call 0x06001C0B  // NamespaceInfo:/App.axaml::CreateNamespaceInfo
  IL_0244: stelem.ref
  IL_0245: dup
  IL_0246: ldc.i4.s 30
  IL_0248: ldstr 0x7002DC92  // "Avalonia.Markup.Xaml.Templates"
  IL_024D: ldstr 0x7002DC2E  // "Avalonia.Markup.Xaml"
  IL_0252: call 0x06001C0B  // NamespaceInfo:/App.axaml::CreateNamespaceInfo
  IL_0257: stelem.ref
  IL_0258: dup
  IL_0259: ldc.i4.s 31
  IL_025B: ldstr 0x7002DCD0  // "Avalonia.Themes.Fluent"
  IL_0260: ldstr 0x7002DCD0  // "Avalonia.Themes.Fluent"
  IL_0265: call 0x06001C0B  // NamespaceInfo:/App.axaml::CreateNamespaceInfo
  IL_026A: stelem.ref
  IL_026B: callvirt 0x0A000DD0  // ::Add
  IL_0270: ldloc.0
  IL_0271: ldstr 0x7000E689  // "x"
  IL_0276: ldc.i4.0
  IL_0277: newarr 0x0100026E  // Avalonia.Markup.Xaml.XamlIl.Runtime.AvaloniaXamlIlXmlNamespaceInfo
  IL_027C: callvirt 0x0A000DD0  // ::Add
  IL_0281: ldloc.0
  IL_0282: ret
.end

.method 0x06001C0D NamespaceInfo:/App.axaml::get_XmlNamespaces
.header 0x3013 2 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04001790  // NamespaceInfo:/App.axaml::_xmlNamespaces
  IL_0006: brtrue IL_0016
  IL_000B: ldarg.0
  IL_000C: call 0x06001C0C  // NamespaceInfo:/App.axaml::CreateNamespaces
  IL_0011: stfld 0x04001790  // NamespaceInfo:/App.axaml::_xmlNamespaces
  IL_0016: ldarg.0
  IL_0017: ldfld 0x04001790  // NamespaceInfo:/App.axaml::_xmlNamespaces
  IL_001C: ret
.end

.method 0x06001C0E NamespaceInfo:/App.axaml::.ctor
.header 0x3013 1 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x0A000008  // System.Object::.ctor
  IL_0006: ret
.end

.method 0x06001C0F NamespaceInfo:/App.axaml::.cctor
.header 0x3013 1 0x0
  IL_0000: newobj 0x06001C0E  // NamespaceInfo:/App.axaml::.ctor
  IL_0005: stsfld 0x04001791  // NamespaceInfo:/App.axaml::Singleton
  IL_000A: ret
.end

.method 0x06001C10 NamespaceInfo:/Views/CreateProjectWindow.axaml::CreateNamespaceInfo
.header 0x3013 3 0x0
  IL_0000: newobj 0x0A000DCC  // Avalonia.Markup.Xaml.XamlIl.Runtime.AvaloniaXamlIlXmlNamespaceInfo::.ctor
  IL_0005: dup
  IL_0006: ldarg.0
  IL_0007: callvirt 0x0A000DCD  // Avalonia.Markup.Xaml.XamlIl.Runtime.AvaloniaXamlIlXmlNamespaceInfo::set_ClrNamespace
  IL_000C: dup
  IL_000D: ldarg.1
  IL_000E: callvirt 0x0A000DCE  // Avalonia.Markup.Xaml.XamlIl.Runtime.AvaloniaXamlIlXmlNamespaceInfo::set_ClrAssemblyName
  IL_0013: ret
.end

.method 0x06001C11 NamespaceInfo:/Views/CreateProjectWindow.axaml::CreateNamespaces
.header 0x3013 7 0x110005a2
  IL_0000: ldc.i4.2
  IL_0001: newobj 0x0A000DCF  // ::.ctor
  IL_0006: stloc.0
  IL_0007: ldloc.0
  IL_0008: ldstr 0x700012C1  // ""
  IL_000D: ldc.i4.s 32
  IL_000F: newarr 0x0100026E  // Avalonia.Markup.Xaml.XamlIl.Runtime.AvaloniaXamlIlXmlNamespaceInfo
  IL_0014: dup
  IL_0015: ldc.i4.0
  IL_0016: ldstr 0x7002D72C  // "Avalonia"
  IL_001B: ldstr 0x7002D73E  // "Avalonia.Base"
  IL_0020: call 0x06001C10  // NamespaceInfo:/Views/CreateProjectWindow.axaml::CreateNamespaceInfo
  IL_0025: stelem.ref
  IL_0026: dup
  IL_0027: ldc.i4.1
  IL_0028: ldstr 0x7002D75A  // "Avalonia.Animation"
  IL_002D: ldstr 0x7002D73E  // "Avalonia.Base"
  IL_0032: call 0x06001C10  // NamespaceInfo:/Views/CreateProjectWindow.axaml::CreateNamespaceInfo
  IL_0037: stelem.ref
  IL_0038: dup
  IL_0039: ldc.i4.2
  IL_003A: ldstr 0x7002D780  // "Avalonia.Animation.Easings"
  IL_003F: ldstr 0x7002D73E  // "Avalonia.Base"
  IL_0044: call 0x06001C10  // NamespaceInfo:/Views/CreateProjectWindow.axaml::CreateNamespaceInfo
  IL_0049: stelem.ref
  IL_004A: dup
  IL_004B: ldc.i4.3
  IL_004C: ldstr 0x7002D7B6  // "Avalonia.Controls"
  IL_0051: ldstr 0x7002D73E  // "Avalonia.Base"
  IL_0056: call 0x06001C10  // NamespaceInfo:/Views/CreateProjectWindow.axaml::CreateNamespaceInfo
  IL_005B: stelem.ref
  IL_005C: dup
  IL_005D: ldc.i4.4
  IL_005E: ldstr 0x7002D7DA  // "Avalonia.Data"
  IL_0063: ldstr 0x7002D73E  // "Avalonia.Base"
  IL_0068: call 0x06001C10  // NamespaceInfo:/Views/CreateProjectWindow.axaml::CreateNamespaceInfo
  IL_006D: stelem.ref
  IL_006E: dup
  IL_006F: ldc.i4.5
  IL_0070: ldstr 0x7002D7F6  // "Avalonia.Data.Converters"
  IL_0075: ldstr 0x7002D73E  // "Avalonia.Base"
  IL_007A: call 0x06001C10  // NamespaceInfo:/Views/CreateProjectWindow.axaml::CreateNamespaceInfo
  IL_007F: stelem.ref
  IL_0080: dup
  IL_0081: ldc.i4.6
  IL_0082: ldstr 0x7002D828  // "Avalonia.Input"
  IL_0087: ldstr 0x7002D73E  // "Avalonia.Base"
  IL_008C: call 0x06001C10  // NamespaceInfo:/Views/CreateProjectWindow.axaml::CreateNamespaceInfo
  IL_0091: stelem.ref
  IL_0092: dup
  IL_0093: ldc.i4.7
  IL_0094: ldstr 0x7002D846  // "Avalonia.Input.GestureRecognizers"
  IL_0099: ldstr 0x7002D73E  // "Avalonia.Base"
  IL_009E: call 0x06001C10  // NamespaceInfo:/Views/CreateProjectWindow.axaml::CreateNamespaceInfo
  IL_00A3: stelem.ref
  IL_00A4: dup
  IL_00A5: ldc.i4.8
  IL_00A6: ldstr 0x7002D88A  // "Avalonia.Input.TextInput"
  IL_00AB: ldstr 0x7002D73E  // "Avalonia.Base"
  IL_00B0: call 0x06001C10  // NamespaceInfo:/Views/CreateProjectWindow.axaml::CreateNamespaceInfo
  IL_00B5: stelem.ref
  IL_00B6: dup
  IL_00B7: ldc.i4.s 9
  IL_00B9: ldstr 0x7002D8BC  // "Avalonia.Layout"
  IL_00BE: ldstr 0x7002D73E  // "Avalonia.Base"
  IL_00C3: call 0x06001C10  // NamespaceInfo:/Views/CreateProjectWindow.axaml::CreateNamespaceInfo
  IL_00C8: stelem.ref
  IL_00C9: dup
  IL_00CA: ldc.i4.s 10
  IL_00CC: ldstr 0x7002D8DC  // "Avalonia.LogicalTree"
  IL_00D1: ldstr 0x7002D73E  // "Avalonia.Base"
  IL_00D6: call 0x06001C10  // NamespaceInfo:/Views/CreateProjectWindow.axaml::CreateNamespaceInfo
  IL_00DB: stelem.ref
  IL_00DC: dup
  IL_00DD: ldc.i4.s 11
  IL_00DF: ldstr 0x7002D906  // "Avalonia.Media"
  IL_00E4: ldstr 0x7002D73E  // "Avalonia.Base"
  IL_00E9: call 0x06001C10  // NamespaceInfo:/Views/CreateProjectWindow.axaml::CreateNamespaceInfo
  IL_00EE: stelem.ref
  IL_00EF: dup
  IL_00F0: ldc.i4.s 12
  IL_00F2: ldstr 0x7002D924  // "Avalonia.Media.Imaging"
  IL_00F7: ldstr 0x7002D73E  // "Avalonia.Base"
  IL_00FC: call 0x06001C10  // NamespaceInfo:/Views/CreateProjectWindow.axaml::CreateNamespaceInfo
  IL_0101: stelem.ref
  IL_0102: dup
  IL_0103: ldc.i4.s 13
  IL_0105: ldstr 0x7002D952  // "Avalonia.Media.Transformation"
  IL_010A: ldstr 0x7002D73E  // "Avalonia.Base"
  IL_010F: call 0x06001C10  // NamespaceInfo:/Views/CreateProjectWindow.axaml::CreateNamespaceInfo
  IL_0114: stelem.ref
  IL_0115: dup
  IL_0116: ldc.i4.s 14
  IL_0118: ldstr 0x7002D98E  // "Avalonia.Styling"
  IL_011D: ldstr 0x7002D73E  // "Avalonia.Base"
  IL_0122: call 0x06001C10  // NamespaceInfo:/Views/CreateProjectWindow.axaml::CreateNamespaceInfo
  IL_0127: stelem.ref
  IL_0128: dup
  IL_0129: ldc.i4.s 15
  IL_012B: ldstr 0x7002D72C  // "Avalonia"
  IL_0130: ldstr 0x7002D7B6  // "Avalonia.Controls"
  IL_0135: call 0x06001C10  // NamespaceInfo:/Views/CreateProjectWindow.axaml::CreateNamespaceInfo
  IL_013A: stelem.ref
  IL_013B: dup
  IL_013C: ldc.i4.s 16
  IL_013E: ldstr 0x7002D9B0  // "Avalonia.Automation"
  IL_0143: ldstr 0x7002D7B6  // "Avalonia.Controls"
  IL_0148: call 0x06001C10  // NamespaceInfo:/Views/CreateProjectWindow.axaml::CreateNamespaceInfo
  IL_014D: stelem.ref
  IL_014E: dup
  IL_014F: ldc.i4.s 17
  IL_0151: ldstr 0x7002D7B6  // "Avalonia.Controls"
  IL_0156: ldstr 0x7002D7B6  // "Avalonia.Controls"
  IL_015B: call 0x06001C10  // NamespaceInfo:/Views/CreateProjectWindow.axaml::CreateNamespaceInfo
  IL_0160: stelem.ref
  IL_0161: dup
  IL_0162: ldc.i4.s 18
  IL_0164: ldstr 0x7002D9D8  // "Avalonia.Controls.Embedding"
  IL_0169: ldstr 0x7002D7B6  // "Avalonia.Controls"
  IL_016E: call 0x06001C10  // NamespaceInfo:/Views/CreateProjectWindow.axaml::CreateNamespaceInfo
  IL_0173: stelem.ref
  IL_0174: dup
  IL_0175: ldc.i4.s 19
  IL_0177: ldstr 0x7002DA10  // "Avalonia.Controls.Presenters"
  IL_017C: ldstr 0x7002D7B6  // "Avalonia.Controls"
  IL_0181: call 0x06001C10  // NamespaceInfo:/Views/CreateProjectWindow.axaml::CreateNamespaceInfo
  IL_0186: stelem.ref
  IL_0187: dup
  IL_0188: ldc.i4.s 20
  IL_018A: ldstr 0x7002DA4A  // "Avalonia.Controls.Primitives"
  IL_018F: ldstr 0x7002D7B6  // "Avalonia.Controls"
  IL_0194: call 0x06001C10  // NamespaceInfo:/Views/CreateProjectWindow.axaml::CreateNamespaceInfo
  IL_0199: stelem.ref
  IL_019A: dup
  IL_019B: ldc.i4.s 21
  IL_019D: ldstr 0x7002DA84  // "Avalonia.Controls.Shapes"
  IL_01A2: ldstr 0x7002D7B6  // "Avalonia.Controls"
  IL_01A7: call 0x06001C10  // NamespaceInfo:/Views/CreateProjectWindow.axaml::CreateNamespaceInfo
  IL_01AC: stelem.ref
  IL_01AD: dup
  IL_01AE: ldc.i4.s 22
  IL_01B0: ldstr 0x7002DAB6  // "Avalonia.Controls.Templates"
  IL_01B5: ldstr 0x7002D7B6  // "Avalonia.Controls"
  IL_01BA: call 0x06001C10  // NamespaceInfo:/Views/CreateProjectWindow.axaml::CreateNamespaceInfo
  IL_01BF: stelem.ref
  IL_01C0: dup
  IL_01C1: ldc.i4.s 23
  IL_01C3: ldstr 0x7002DAEE  // "Avalonia.Controls.Notifications"
  IL_01C8: ldstr 0x7002D7B6  // "Avalonia.Controls"
  IL_01CD: call 0x06001C10  // NamespaceInfo:/Views/CreateProjectWindow.axaml::CreateNamespaceInfo
  IL_01D2: stelem.ref
  IL_01D3: dup
  IL_01D4: ldc.i4.s 24
  IL_01D6: ldstr 0x7002DB2E  // "Avalonia.Controls.Chrome"
  IL_01DB: ldstr 0x7002D7B6  // "Avalonia.Controls"
  IL_01E0: call 0x06001C10  // NamespaceInfo:/Views/CreateProjectWindow.axaml::CreateNamespaceInfo
  IL_01E5: stelem.ref
  IL_01E6: dup
  IL_01E7: ldc.i4.s 25
  IL_01E9: ldstr 0x7002DB60  // "Avalonia.Controls.Documents"
  IL_01EE: ldstr 0x7002D7B6  // "Avalonia.Controls"
  IL_01F3: call 0x06001C10  // NamespaceInfo:/Views/CreateProjectWindow.axaml::CreateNamespaceInfo
  IL_01F8: stelem.ref
  IL_01F9: dup
  IL_01FA: ldc.i4.s 26
  IL_01FC: ldstr 0x7002D7DA  // "Avalonia.Data"
  IL_0201: ldstr 0x7002DB98  // "Avalonia.Markup"
  IL_0206: call 0x06001C10  // NamespaceInfo:/Views/CreateProjectWindow.axaml::CreateNamespaceInfo
  IL_020B: stelem.ref
  IL_020C: dup
  IL_020D: ldc.i4.s 27
  IL_020F: ldstr 0x7002DBB8  // "Avalonia.Markup.Data"
  IL_0214: ldstr 0x7002DB98  // "Avalonia.Markup"
  IL_0219: call 0x06001C10  // NamespaceInfo:/Views/CreateProjectWindow.axaml::CreateNamespaceInfo
  IL_021E: stelem.ref
  IL_021F: dup
  IL_0220: ldc.i4.s 28
  IL_0222: ldstr 0x7002DBE2  // "Avalonia.Markup.Xaml.MarkupExtensions"
  IL_0227: ldstr 0x7002DC2E  // "Avalonia.Markup.Xaml"
  IL_022C: call 0x06001C10  // NamespaceInfo:/Views/CreateProjectWindow.axaml::CreateNamespaceInfo
  IL_0231: stelem.ref
  IL_0232: dup
  IL_0233: ldc.i4.s 29
  IL_0235: ldstr 0x7002DC58  // "Avalonia.Markup.Xaml.Styling"
  IL_023A: ldstr 0x7002DC2E  // "Avalonia.Markup.Xaml"
  IL_023F: call 0x06001C10  // NamespaceInfo:/Views/CreateProjectWindow.axaml::CreateNamespaceInfo
  IL_0244: stelem.ref
  IL_0245: dup
  IL_0246: ldc.i4.s 30
  IL_0248: ldstr 0x7002DC92  // "Avalonia.Markup.Xaml.Templates"
  IL_024D: ldstr 0x7002DC2E  // "Avalonia.Markup.Xaml"
  IL_0252: call 0x06001C10  // NamespaceInfo:/Views/CreateProjectWindow.axaml::CreateNamespaceInfo
  IL_0257: stelem.ref
  IL_0258: dup
  IL_0259: ldc.i4.s 31
  IL_025B: ldstr 0x7002DCD0  // "Avalonia.Themes.Fluent"
  IL_0260: ldstr 0x7002DCD0  // "Avalonia.Themes.Fluent"
  IL_0265: call 0x06001C10  // NamespaceInfo:/Views/CreateProjectWindow.axaml::CreateNamespaceInfo
  IL_026A: stelem.ref
  IL_026B: callvirt 0x0A000DD0  // ::Add
  IL_0270: ldloc.0
  IL_0271: ldstr 0x7000E689  // "x"
  IL_0276: ldc.i4.0
  IL_0277: newarr 0x0100026E  // Avalonia.Markup.Xaml.XamlIl.Runtime.AvaloniaXamlIlXmlNamespaceInfo
  IL_027C: callvirt 0x0A000DD0  // ::Add
  IL_0281: ldloc.0
  IL_0282: ret
.end

.method 0x06001C12 NamespaceInfo:/Views/CreateProjectWindow.axaml::get_XmlNamespaces
.header 0x3013 2 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04001792  // NamespaceInfo:/Views/CreateProjectWindow.axaml::_xmlNamespaces
  IL_0006: brtrue IL_0016
  IL_000B: ldarg.0
  IL_000C: call 0x06001C11  // NamespaceInfo:/Views/CreateProjectWindow.axaml::CreateNamespaces
  IL_0011: stfld 0x04001792  // NamespaceInfo:/Views/CreateProjectWindow.axaml::_xmlNamespaces
  IL_0016: ldarg.0
  IL_0017: ldfld 0x04001792  // NamespaceInfo:/Views/CreateProjectWindow.axaml::_xmlNamespaces
  IL_001C: ret
.end

.method 0x06001C13 NamespaceInfo:/Views/CreateProjectWindow.axaml::.ctor
.header 0x3013 1 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x0A000008  // System.Object::.ctor
  IL_0006: ret
.end

.method 0x06001C14 NamespaceInfo:/Views/CreateProjectWindow.axaml::.cctor
.header 0x3013 1 0x0
  IL_0000: newobj 0x06001C13  // NamespaceInfo:/Views/CreateProjectWindow.axaml::.ctor
  IL_0005: stsfld 0x04001793  // NamespaceInfo:/Views/CreateProjectWindow.axaml::Singleton
  IL_000A: ret
.end

.method 0x06001C15 NamespaceInfo:/Views/DiceEditorWindow.axaml::CreateNamespaceInfo
.header 0x3013 3 0x0
  IL_0000: newobj 0x0A000DCC  // Avalonia.Markup.Xaml.XamlIl.Runtime.AvaloniaXamlIlXmlNamespaceInfo::.ctor
  IL_0005: dup
  IL_0006: ldarg.0
  IL_0007: callvirt 0x0A000DCD  // Avalonia.Markup.Xaml.XamlIl.Runtime.AvaloniaXamlIlXmlNamespaceInfo::set_ClrNamespace
  IL_000C: dup
  IL_000D: ldarg.1
  IL_000E: callvirt 0x0A000DCE  // Avalonia.Markup.Xaml.XamlIl.Runtime.AvaloniaXamlIlXmlNamespaceInfo::set_ClrAssemblyName
  IL_0013: ret
.end

.method 0x06001C16 NamespaceInfo:/Views/DiceEditorWindow.axaml::CreateNamespaces
.header 0x3013 7 0x110005a2
  IL_0000: ldc.i4.3
  IL_0001: newobj 0x0A000DCF  // ::.ctor
  IL_0006: stloc.0
  IL_0007: ldloc.0
  IL_0008: ldstr 0x700012C1  // ""
  IL_000D: ldc.i4.s 32
  IL_000F: newarr 0x0100026E  // Avalonia.Markup.Xaml.XamlIl.Runtime.AvaloniaXamlIlXmlNamespaceInfo
  IL_0014: dup
  IL_0015: ldc.i4.0
  IL_0016: ldstr 0x7002D72C  // "Avalonia"
  IL_001B: ldstr 0x7002D73E  // "Avalonia.Base"
  IL_0020: call 0x06001C15  // NamespaceInfo:/Views/DiceEditorWindow.axaml::CreateNamespaceInfo
  IL_0025: stelem.ref
  IL_0026: dup
  IL_0027: ldc.i4.1
  IL_0028: ldstr 0x7002D75A  // "Avalonia.Animation"
  IL_002D: ldstr 0x7002D73E  // "Avalonia.Base"
  IL_0032: call 0x06001C15  // NamespaceInfo:/Views/DiceEditorWindow.axaml::CreateNamespaceInfo
  IL_0037: stelem.ref
  IL_0038: dup
  IL_0039: ldc.i4.2
  IL_003A: ldstr 0x7002D780  // "Avalonia.Animation.Easings"
  IL_003F: ldstr 0x7002D73E  // "Avalonia.Base"
  IL_0044: call 0x06001C15  // NamespaceInfo:/Views/DiceEditorWindow.axaml::CreateNamespaceInfo
  IL_0049: stelem.ref
  IL_004A: dup
  IL_004B: ldc.i4.3
  IL_004C: ldstr 0x7002D7B6  // "Avalonia.Controls"
  IL_0051: ldstr 0x7002D73E  // "Avalonia.Base"
  IL_0056: call 0x06001C15  // NamespaceInfo:/Views/DiceEditorWindow.axaml::CreateNamespaceInfo
  IL_005B: stelem.ref
  IL_005C: dup
  IL_005D: ldc.i4.4
  IL_005E: ldstr 0x7002D7DA  // "Avalonia.Data"
  IL_0063: ldstr 0x7002D73E  // "Avalonia.Base"
  IL_0068: call 0x06001C15  // NamespaceInfo:/Views/DiceEditorWindow.axaml::CreateNamespaceInfo
  IL_006D: stelem.ref
  IL_006E: dup
  IL_006F: ldc.i4.5
  IL_0070: ldstr 0x7002D7F6  // "Avalonia.Data.Converters"
  IL_0075: ldstr 0x7002D73E  // "Avalonia.Base"
  IL_007A: call 0x06001C15  // NamespaceInfo:/Views/DiceEditorWindow.axaml::CreateNamespaceInfo
  IL_007F: stelem.ref
  IL_0080: dup
  IL_0081: ldc.i4.6
  IL_0082: ldstr 0x7002D828  // "Avalonia.Input"
  IL_0087: ldstr 0x7002D73E  // "Avalonia.Base"
  IL_008C: call 0x06001C15  // NamespaceInfo:/Views/DiceEditorWindow.axaml::CreateNamespaceInfo
  IL_0091: stelem.ref
  IL_0092: dup
  IL_0093: ldc.i4.7
  IL_0094: ldstr 0x7002D846  // "Avalonia.Input.GestureRecognizers"
  IL_0099: ldstr 0x7002D73E  // "Avalonia.Base"
  IL_009E: call 0x06001C15  // NamespaceInfo:/Views/DiceEditorWindow.axaml::CreateNamespaceInfo
  IL_00A3: stelem.ref
  IL_00A4: dup
  IL_00A5: ldc.i4.8
  IL_00A6: ldstr 0x7002D88A  // "Avalonia.Input.TextInput"
  IL_00AB: ldstr 0x7002D73E  // "Avalonia.Base"
  IL_00B0: call 0x06001C15  // NamespaceInfo:/Views/DiceEditorWindow.axaml::CreateNamespaceInfo
  IL_00B5: stelem.ref
  IL_00B6: dup
  IL_00B7: ldc.i4.s 9
  IL_00B9: ldstr 0x7002D8BC  // "Avalonia.Layout"
  IL_00BE: ldstr 0x7002D73E  // "Avalonia.Base"
  IL_00C3: call 0x06001C15  // NamespaceInfo:/Views/DiceEditorWindow.axaml::CreateNamespaceInfo
  IL_00C8: stelem.ref
  IL_00C9: dup
  IL_00CA: ldc.i4.s 10
  IL_00CC: ldstr 0x7002D8DC  // "Avalonia.LogicalTree"
  IL_00D1: ldstr 0x7002D73E  // "Avalonia.Base"
  IL_00D6: call 0x06001C15  // NamespaceInfo:/Views/DiceEditorWindow.axaml::CreateNamespaceInfo
  IL_00DB: stelem.ref
  IL_00DC: dup
  IL_00DD: ldc.i4.s 11
  IL_00DF: ldstr 0x7002D906  // "Avalonia.Media"
  IL_00E4: ldstr 0x7002D73E  // "Avalonia.Base"
  IL_00E9: call 0x06001C15  // NamespaceInfo:/Views/DiceEditorWindow.axaml::CreateNamespaceInfo
  IL_00EE: stelem.ref
  IL_00EF: dup
  IL_00F0: ldc.i4.s 12
  IL_00F2: ldstr 0x7002D924  // "Avalonia.Media.Imaging"
  IL_00F7: ldstr 0x7002D73E  // "Avalonia.Base"
  IL_00FC: call 0x06001C15  // NamespaceInfo:/Views/DiceEditorWindow.axaml::CreateNamespaceInfo
  IL_0101: stelem.ref
  IL_0102: dup
  IL_0103: ldc.i4.s 13
  IL_0105: ldstr 0x7002D952  // "Avalonia.Media.Transformation"
  IL_010A: ldstr 0x7002D73E  // "Avalonia.Base"
  IL_010F: call 0x06001C15  // NamespaceInfo:/Views/DiceEditorWindow.axaml::CreateNamespaceInfo
  IL_0114: stelem.ref
  IL_0115: dup
  IL_0116: ldc.i4.s 14
  IL_0118: ldstr 0x7002D98E  // "Avalonia.Styling"
  IL_011D: ldstr 0x7002D73E  // "Avalonia.Base"
  IL_0122: call 0x06001C15  // NamespaceInfo:/Views/DiceEditorWindow.axaml::CreateNamespaceInfo
  IL_0127: stelem.ref
  IL_0128: dup
  IL_0129: ldc.i4.s 15
  IL_012B: ldstr 0x7002D72C  // "Avalonia"
  IL_0130: ldstr 0x7002D7B6  // "Avalonia.Controls"
  IL_0135: call 0x06001C15  // NamespaceInfo:/Views/DiceEditorWindow.axaml::CreateNamespaceInfo
  IL_013A: stelem.ref
  IL_013B: dup
  IL_013C: ldc.i4.s 16
  IL_013E: ldstr 0x7002D9B0  // "Avalonia.Automation"
  IL_0143: ldstr 0x7002D7B6  // "Avalonia.Controls"
  IL_0148: call 0x06001C15  // NamespaceInfo:/Views/DiceEditorWindow.axaml::CreateNamespaceInfo
  IL_014D: stelem.ref
  IL_014E: dup
  IL_014F: ldc.i4.s 17
  IL_0151: ldstr 0x7002D7B6  // "Avalonia.Controls"
  IL_0156: ldstr 0x7002D7B6  // "Avalonia.Controls"
  IL_015B: call 0x06001C15  // NamespaceInfo:/Views/DiceEditorWindow.axaml::CreateNamespaceInfo
  IL_0160: stelem.ref
  IL_0161: dup
  IL_0162: ldc.i4.s 18
  IL_0164: ldstr 0x7002D9D8  // "Avalonia.Controls.Embedding"
  IL_0169: ldstr 0x7002D7B6  // "Avalonia.Controls"
  IL_016E: call 0x06001C15  // NamespaceInfo:/Views/DiceEditorWindow.axaml::CreateNamespaceInfo
  IL_0173: stelem.ref
  IL_0174: dup
  IL_0175: ldc.i4.s 19
  IL_0177: ldstr 0x7002DA10  // "Avalonia.Controls.Presenters"
  IL_017C: ldstr 0x7002D7B6  // "Avalonia.Controls"
  IL_0181: call 0x06001C15  // NamespaceInfo:/Views/DiceEditorWindow.axaml::CreateNamespaceInfo
  IL_0186: stelem.ref
  IL_0187: dup
  IL_0188: ldc.i4.s 20
  IL_018A: ldstr 0x7002DA4A  // "Avalonia.Controls.Primitives"
  IL_018F: ldstr 0x7002D7B6  // "Avalonia.Controls"
  IL_0194: call 0x06001C15  // NamespaceInfo:/Views/DiceEditorWindow.axaml::CreateNamespaceInfo
  IL_0199: stelem.ref
  IL_019A: dup
  IL_019B: ldc.i4.s 21
  IL_019D: ldstr 0x7002DA84  // "Avalonia.Controls.Shapes"
  IL_01A2: ldstr 0x7002D7B6  // "Avalonia.Controls"
  IL_01A7: call 0x06001C15  // NamespaceInfo:/Views/DiceEditorWindow.axaml::CreateNamespaceInfo
  IL_01AC: stelem.ref
  IL_01AD: dup
  IL_01AE: ldc.i4.s 22
  IL_01B0: ldstr 0x7002DAB6  // "Avalonia.Controls.Templates"
  IL_01B5: ldstr 0x7002D7B6  // "Avalonia.Controls"
  IL_01BA: call 0x06001C15  // NamespaceInfo:/Views/DiceEditorWindow.axaml::CreateNamespaceInfo
  IL_01BF: stelem.ref
  IL_01C0: dup
  IL_01C1: ldc.i4.s 23
  IL_01C3: ldstr 0x7002DAEE  // "Avalonia.Controls.Notifications"
  IL_01C8: ldstr 0x7002D7B6  // "Avalonia.Controls"
  IL_01CD: call 0x06001C15  // NamespaceInfo:/Views/DiceEditorWindow.axaml::CreateNamespaceInfo
  IL_01D2: stelem.ref
  IL_01D3: dup
  IL_01D4: ldc.i4.s 24
  IL_01D6: ldstr 0x7002DB2E  // "Avalonia.Controls.Chrome"
  IL_01DB: ldstr 0x7002D7B6  // "Avalonia.Controls"
  IL_01E0: call 0x06001C15  // NamespaceInfo:/Views/DiceEditorWindow.axaml::CreateNamespaceInfo
  IL_01E5: stelem.ref
  IL_01E6: dup
  IL_01E7: ldc.i4.s 25
  IL_01E9: ldstr 0x7002DB60  // "Avalonia.Controls.Documents"
  IL_01EE: ldstr 0x7002D7B6  // "Avalonia.Controls"
  IL_01F3: call 0x06001C15  // NamespaceInfo:/Views/DiceEditorWindow.axaml::CreateNamespaceInfo
  IL_01F8: stelem.ref
  IL_01F9: dup
  IL_01FA: ldc.i4.s 26
  IL_01FC: ldstr 0x7002D7DA  // "Avalonia.Data"
  IL_0201: ldstr 0x7002DB98  // "Avalonia.Markup"
  IL_0206: call 0x06001C15  // NamespaceInfo:/Views/DiceEditorWindow.axaml::CreateNamespaceInfo
  IL_020B: stelem.ref
  IL_020C: dup
  IL_020D: ldc.i4.s 27
  IL_020F: ldstr 0x7002DBB8  // "Avalonia.Markup.Data"
  IL_0214: ldstr 0x7002DB98  // "Avalonia.Markup"
  IL_0219: call 0x06001C15  // NamespaceInfo:/Views/DiceEditorWindow.axaml::CreateNamespaceInfo
  IL_021E: stelem.ref
  IL_021F: dup
  IL_0220: ldc.i4.s 28
  IL_0222: ldstr 0x7002DBE2  // "Avalonia.Markup.Xaml.MarkupExtensions"
  IL_0227: ldstr 0x7002DC2E  // "Avalonia.Markup.Xaml"
  IL_022C: call 0x06001C15  // NamespaceInfo:/Views/DiceEditorWindow.axaml::CreateNamespaceInfo
  IL_0231: stelem.ref
  IL_0232: dup
  IL_0233: ldc.i4.s 29
  IL_0235: ldstr 0x7002DC58  // "Avalonia.Markup.Xaml.Styling"
  IL_023A: ldstr 0x7002DC2E  // "Avalonia.Markup.Xaml"
  IL_023F: call 0x06001C15  // NamespaceInfo:/Views/DiceEditorWindow.axaml::CreateNamespaceInfo
  IL_0244: stelem.ref
  IL_0245: dup
  IL_0246: ldc.i4.s 30
  IL_0248: ldstr 0x7002DC92  // "Avalonia.Markup.Xaml.Templates"
  IL_024D: ldstr 0x7002DC2E  // "Avalonia.Markup.Xaml"
  IL_0252: call 0x06001C15  // NamespaceInfo:/Views/DiceEditorWindow.axaml::CreateNamespaceInfo
  IL_0257: stelem.ref
  IL_0258: dup
  IL_0259: ldc.i4.s 31
  IL_025B: ldstr 0x7002DCD0  // "Avalonia.Themes.Fluent"
  IL_0260: ldstr 0x7002DCD0  // "Avalonia.Themes.Fluent"
  IL_0265: call 0x06001C15  // NamespaceInfo:/Views/DiceEditorWindow.axaml::CreateNamespaceInfo
  IL_026A: stelem.ref
  IL_026B: callvirt 0x0A000DD0  // ::Add
  IL_0270: ldloc.0
  IL_0271: ldstr 0x7000E689  // "x"
  IL_0276: ldc.i4.0
  IL_0277: newarr 0x0100026E  // Avalonia.Markup.Xaml.XamlIl.Runtime.AvaloniaXamlIlXmlNamespaceInfo
  IL_027C: callvirt 0x0A000DD0  // ::Add
  IL_0281: ldloc.0
  IL_0282: ldstr 0x7002DCFE  // "local"
  IL_0287: ldc.i4.1
  IL_0288: newarr 0x0100026E  // Avalonia.Markup.Xaml.XamlIl.Runtime.AvaloniaXamlIlXmlNamespaceInfo
  IL_028D: dup
  IL_028E: ldc.i4.0
  IL_028F: ldstr 0x7002DD0A  // "RuinaModStudio.Views"
  IL_0294: ldnull
  IL_0295: call 0x06001C15  // NamespaceInfo:/Views/DiceEditorWindow.axaml::CreateNamespaceInfo
  IL_029A: stelem.ref
  IL_029B: callvirt 0x0A000DD0  // ::Add
  IL_02A0: ldloc.0
  IL_02A1: ret
.end

.method 0x06001C17 NamespaceInfo:/Views/DiceEditorWindow.axaml::get_XmlNamespaces
.header 0x3013 2 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04001794  // NamespaceInfo:/Views/DiceEditorWindow.axaml::_xmlNamespaces
  IL_0006: brtrue IL_0016
  IL_000B: ldarg.0
  IL_000C: call 0x06001C16  // NamespaceInfo:/Views/DiceEditorWindow.axaml::CreateNamespaces
  IL_0011: stfld 0x04001794  // NamespaceInfo:/Views/DiceEditorWindow.axaml::_xmlNamespaces
  IL_0016: ldarg.0
  IL_0017: ldfld 0x04001794  // NamespaceInfo:/Views/DiceEditorWindow.axaml::_xmlNamespaces
  IL_001C: ret
.end

.method 0x06001C18 NamespaceInfo:/Views/DiceEditorWindow.axaml::.ctor
.header 0x3013 1 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x0A000008  // System.Object::.ctor
  IL_0006: ret
.end

.method 0x06001C19 NamespaceInfo:/Views/DiceEditorWindow.axaml::.cctor
.header 0x3013 1 0x0
  IL_0000: newobj 0x06001C18  // NamespaceInfo:/Views/DiceEditorWindow.axaml::.ctor
  IL_0005: stsfld 0x04001795  // NamespaceInfo:/Views/DiceEditorWindow.axaml::Singleton
  IL_000A: ret
.end

.method 0x06001C1A NamespaceInfo:/Views/EffectPresetWindow.axaml::CreateNamespaceInfo
.header 0x3013 3 0x0
  IL_0000: newobj 0x0A000DCC  // Avalonia.Markup.Xaml.XamlIl.Runtime.AvaloniaXamlIlXmlNamespaceInfo::.ctor
  IL_0005: dup
  IL_0006: ldarg.0
  IL_0007: callvirt 0x0A000DCD  // Avalonia.Markup.Xaml.XamlIl.Runtime.AvaloniaXamlIlXmlNamespaceInfo::set_ClrNamespace
  IL_000C: dup
  IL_000D: ldarg.1
  IL_000E: callvirt 0x0A000DCE  // Avalonia.Markup.Xaml.XamlIl.Runtime.AvaloniaXamlIlXmlNamespaceInfo::set_ClrAssemblyName
  IL_0013: ret
.end

.method 0x06001C1B NamespaceInfo:/Views/EffectPresetWindow.axaml::CreateNamespaces
.header 0x3013 7 0x110005a2
  IL_0000: ldc.i4.2
  IL_0001: newobj 0x0A000DCF  // ::.ctor
  IL_0006: stloc.0
  IL_0007: ldloc.0
  IL_0008: ldstr 0x700012C1  // ""
  IL_000D: ldc.i4.s 32
  IL_000F: newarr 0x0100026E  // Avalonia.Markup.Xaml.XamlIl.Runtime.AvaloniaXamlIlXmlNamespaceInfo
  IL_0014: dup
  IL_0015: ldc.i4.0
  IL_0016: ldstr 0x7002D72C  // "Avalonia"
  IL_001B: ldstr 0x7002D73E  // "Avalonia.Base"
  IL_0020: call 0x06001C1A  // NamespaceInfo:/Views/EffectPresetWindow.axaml::CreateNamespaceInfo
  IL_0025: stelem.ref
  IL_0026: dup
  IL_0027: ldc.i4.1
  IL_0028: ldstr 0x7002D75A  // "Avalonia.Animation"
  IL_002D: ldstr 0x7002D73E  // "Avalonia.Base"
  IL_0032: call 0x06001C1A  // NamespaceInfo:/Views/EffectPresetWindow.axaml::CreateNamespaceInfo
  IL_0037: stelem.ref
  IL_0038: dup
  IL_0039: ldc.i4.2
  IL_003A: ldstr 0x7002D780  // "Avalonia.Animation.Easings"
  IL_003F: ldstr 0x7002D73E  // "Avalonia.Base"
  IL_0044: call 0x06001C1A  // NamespaceInfo:/Views/EffectPresetWindow.axaml::CreateNamespaceInfo
  IL_0049: stelem.ref
  IL_004A: dup
  IL_004B: ldc.i4.3
  IL_004C: ldstr 0x7002D7B6  // "Avalonia.Controls"
  IL_0051: ldstr 0x7002D73E  // "Avalonia.Base"
  IL_0056: call 0x06001C1A  // NamespaceInfo:/Views/EffectPresetWindow.axaml::CreateNamespaceInfo
  IL_005B: stelem.ref
  IL_005C: dup
  IL_005D: ldc.i4.4
  IL_005E: ldstr 0x7002D7DA  // "Avalonia.Data"
  IL_0063: ldstr 0x7002D73E  // "Avalonia.Base"
  IL_0068: call 0x06001C1A  // NamespaceInfo:/Views/EffectPresetWindow.axaml::CreateNamespaceInfo
  IL_006D: stelem.ref
  IL_006E: dup
  IL_006F: ldc.i4.5
  IL_0070: ldstr 0x7002D7F6  // "Avalonia.Data.Converters"
  IL_0075: ldstr 0x7002D73E  // "Avalonia.Base"
  IL_007A: call 0x06001C1A  // NamespaceInfo:/Views/EffectPresetWindow.axaml::CreateNamespaceInfo
  IL_007F: stelem.ref
  IL_0080: dup
  IL_0081: ldc.i4.6
  IL_0082: ldstr 0x7002D828  // "Avalonia.Input"
  IL_0087: ldstr 0x7002D73E  // "Avalonia.Base"
  IL_008C: call 0x06001C1A  // NamespaceInfo:/Views/EffectPresetWindow.axaml::CreateNamespaceInfo
  IL_0091: stelem.ref
  IL_0092: dup
  IL_0093: ldc.i4.7
  IL_0094: ldstr 0x7002D846  // "Avalonia.Input.GestureRecognizers"
  IL_0099: ldstr 0x7002D73E  // "Avalonia.Base"
  IL_009E: call 0x06001C1A  // NamespaceInfo:/Views/EffectPresetWindow.axaml::CreateNamespaceInfo
  IL_00A3: stelem.ref
  IL_00A4: dup
  IL_00A5: ldc.i4.8
  IL_00A6: ldstr 0x7002D88A  // "Avalonia.Input.TextInput"
  IL_00AB: ldstr 0x7002D73E  // "Avalonia.Base"
  IL_00B0: call 0x06001C1A  // NamespaceInfo:/Views/EffectPresetWindow.axaml::CreateNamespaceInfo
  IL_00B5: stelem.ref
  IL_00B6: dup
  IL_00B7: ldc.i4.s 9
  IL_00B9: ldstr 0x7002D8BC  // "Avalonia.Layout"
  IL_00BE: ldstr 0x7002D73E  // "Avalonia.Base"
  IL_00C3: call 0x06001C1A  // NamespaceInfo:/Views/EffectPresetWindow.axaml::CreateNamespaceInfo
  IL_00C8: stelem.ref
  IL_00C9: dup
  IL_00CA: ldc.i4.s 10
  IL_00CC: ldstr 0x7002D8DC  // "Avalonia.LogicalTree"
  IL_00D1: ldstr 0x7002D73E  // "Avalonia.Base"
  IL_00D6: call 0x06001C1A  // NamespaceInfo:/Views/EffectPresetWindow.axaml::CreateNamespaceInfo
  IL_00DB: stelem.ref
  IL_00DC: dup
  IL_00DD: ldc.i4.s 11
  IL_00DF: ldstr 0x7002D906  // "Avalonia.Media"
  IL_00E4: ldstr 0x7002D73E  // "Avalonia.Base"
  IL_00E9: call 0x06001C1A  // NamespaceInfo:/Views/EffectPresetWindow.axaml::CreateNamespaceInfo
  IL_00EE: stelem.ref
  IL_00EF: dup
  IL_00F0: ldc.i4.s 12
  IL_00F2: ldstr 0x7002D924  // "Avalonia.Media.Imaging"
  IL_00F7: ldstr 0x7002D73E  // "Avalonia.Base"
  IL_00FC: call 0x06001C1A  // NamespaceInfo:/Views/EffectPresetWindow.axaml::CreateNamespaceInfo
  IL_0101: stelem.ref
  IL_0102: dup
  IL_0103: ldc.i4.s 13
  IL_0105: ldstr 0x7002D952  // "Avalonia.Media.Transformation"
  IL_010A: ldstr 0x7002D73E  // "Avalonia.Base"
  IL_010F: call 0x06001C1A  // NamespaceInfo:/Views/EffectPresetWindow.axaml::CreateNamespaceInfo
  IL_0114: stelem.ref
  IL_0115: dup
  IL_0116: ldc.i4.s 14
  IL_0118: ldstr 0x7002D98E  // "Avalonia.Styling"
  IL_011D: ldstr 0x7002D73E  // "Avalonia.Base"
  IL_0122: call 0x06001C1A  // NamespaceInfo:/Views/EffectPresetWindow.axaml::CreateNamespaceInfo
  IL_0127: stelem.ref
  IL_0128: dup
  IL_0129: ldc.i4.s 15
  IL_012B: ldstr 0x7002D72C  // "Avalonia"
  IL_0130: ldstr 0x7002D7B6  // "Avalonia.Controls"
  IL_0135: call 0x06001C1A  // NamespaceInfo:/Views/EffectPresetWindow.axaml::CreateNamespaceInfo
  IL_013A: stelem.ref
  IL_013B: dup
  IL_013C: ldc.i4.s 16
  IL_013E: ldstr 0x7002D9B0  // "Avalonia.Automation"
  IL_0143: ldstr 0x7002D7B6  // "Avalonia.Controls"
  IL_0148: call 0x06001C1A  // NamespaceInfo:/Views/EffectPresetWindow.axaml::CreateNamespaceInfo
  IL_014D: stelem.ref
  IL_014E: dup
  IL_014F: ldc.i4.s 17
  IL_0151: ldstr 0x7002D7B6  // "Avalonia.Controls"
  IL_0156: ldstr 0x7002D7B6  // "Avalonia.Controls"
  IL_015B: call 0x06001C1A  // NamespaceInfo:/Views/EffectPresetWindow.axaml::CreateNamespaceInfo
  IL_0160: stelem.ref
  IL_0161: dup
  IL_0162: ldc.i4.s 18
  IL_0164: ldstr 0x7002D9D8  // "Avalonia.Controls.Embedding"
  IL_0169: ldstr 0x7002D7B6  // "Avalonia.Controls"
  IL_016E: call 0x06001C1A  // NamespaceInfo:/Views/EffectPresetWindow.axaml::CreateNamespaceInfo
  IL_0173: stelem.ref
  IL_0174: dup
  IL_0175: ldc.i4.s 19
  IL_0177: ldstr 0x7002DA10  // "Avalonia.Controls.Presenters"
  IL_017C: ldstr 0x7002D7B6  // "Avalonia.Controls"
  IL_0181: call 0x06001C1A  // NamespaceInfo:/Views/EffectPresetWindow.axaml::CreateNamespaceInfo
  IL_0186: stelem.ref
  IL_0187: dup
  IL_0188: ldc.i4.s 20
  IL_018A: ldstr 0x7002DA4A  // "Avalonia.Controls.Primitives"
  IL_018F: ldstr 0x7002D7B6  // "Avalonia.Controls"
  IL_0194: call 0x06001C1A  // NamespaceInfo:/Views/EffectPresetWindow.axaml::CreateNamespaceInfo
  IL_0199: stelem.ref
  IL_019A: dup
  IL_019B: ldc.i4.s 21
  IL_019D: ldstr 0x7002DA84  // "Avalonia.Controls.Shapes"
  IL_01A2: ldstr 0x7002D7B6  // "Avalonia.Controls"
  IL_01A7: call 0x06001C1A  // NamespaceInfo:/Views/EffectPresetWindow.axaml::CreateNamespaceInfo
  IL_01AC: stelem.ref
  IL_01AD: dup
  IL_01AE: ldc.i4.s 22
  IL_01B0: ldstr 0x7002DAB6  // "Avalonia.Controls.Templates"
  IL_01B5: ldstr 0x7002D7B6  // "Avalonia.Controls"
  IL_01BA: call 0x06001C1A  // NamespaceInfo:/Views/EffectPresetWindow.axaml::CreateNamespaceInfo
  IL_01BF: stelem.ref
  IL_01C0: dup
  IL_01C1: ldc.i4.s 23
  IL_01C3: ldstr 0x7002DAEE  // "Avalonia.Controls.Notifications"
  IL_01C8: ldstr 0x7002D7B6  // "Avalonia.Controls"
  IL_01CD: call 0x06001C1A  // NamespaceInfo:/Views/EffectPresetWindow.axaml::CreateNamespaceInfo
  IL_01D2: stelem.ref
  IL_01D3: dup
  IL_01D4: ldc.i4.s 24
  IL_01D6: ldstr 0x7002DB2E  // "Avalonia.Controls.Chrome"
  IL_01DB: ldstr 0x7002D7B6  // "Avalonia.Controls"
  IL_01E0: call 0x06001C1A  // NamespaceInfo:/Views/EffectPresetWindow.axaml::CreateNamespaceInfo
  IL_01E5: stelem.ref
  IL_01E6: dup
  IL_01E7: ldc.i4.s 25
  IL_01E9: ldstr 0x7002DB60  // "Avalonia.Controls.Documents"
  IL_01EE: ldstr 0x7002D7B6  // "Avalonia.Controls"
  IL_01F3: call 0x06001C1A  // NamespaceInfo:/Views/EffectPresetWindow.axaml::CreateNamespaceInfo
  IL_01F8: stelem.ref
  IL_01F9: dup
  IL_01FA: ldc.i4.s 26
  IL_01FC: ldstr 0x7002D7DA  // "Avalonia.Data"
  IL_0201: ldstr 0x7002DB98  // "Avalonia.Markup"
  IL_0206: call 0x06001C1A  // NamespaceInfo:/Views/EffectPresetWindow.axaml::CreateNamespaceInfo
  IL_020B: stelem.ref
  IL_020C: dup
  IL_020D: ldc.i4.s 27
  IL_020F: ldstr 0x7002DBB8  // "Avalonia.Markup.Data"
  IL_0214: ldstr 0x7002DB98  // "Avalonia.Markup"
  IL_0219: call 0x06001C1A  // NamespaceInfo:/Views/EffectPresetWindow.axaml::CreateNamespaceInfo
  IL_021E: stelem.ref
  IL_021F: dup
  IL_0220: ldc.i4.s 28
  IL_0222: ldstr 0x7002DBE2  // "Avalonia.Markup.Xaml.MarkupExtensions"
  IL_0227: ldstr 0x7002DC2E  // "Avalonia.Markup.Xaml"
  IL_022C: call 0x06001C1A  // NamespaceInfo:/Views/EffectPresetWindow.axaml::CreateNamespaceInfo
  IL_0231: stelem.ref
  IL_0232: dup
  IL_0233: ldc.i4.s 29
  IL_0235: ldstr 0x7002DC58  // "Avalonia.Markup.Xaml.Styling"
  IL_023A: ldstr 0x7002DC2E  // "Avalonia.Markup.Xaml"
  IL_023F: call 0x06001C1A  // NamespaceInfo:/Views/EffectPresetWindow.axaml::CreateNamespaceInfo
  IL_0244: stelem.ref
  IL_0245: dup
  IL_0246: ldc.i4.s 30
  IL_0248: ldstr 0x7002DC92  // "Avalonia.Markup.Xaml.Templates"
  IL_024D: ldstr 0x7002DC2E  // "Avalonia.Markup.Xaml"
  IL_0252: call 0x06001C1A  // NamespaceInfo:/Views/EffectPresetWindow.axaml::CreateNamespaceInfo
  IL_0257: stelem.ref
  IL_0258: dup
  IL_0259: ldc.i4.s 31
  IL_025B: ldstr 0x7002DCD0  // "Avalonia.Themes.Fluent"
  IL_0260: ldstr 0x7002DCD0  // "Avalonia.Themes.Fluent"
  IL_0265: call 0x06001C1A  // NamespaceInfo:/Views/EffectPresetWindow.axaml::CreateNamespaceInfo
  IL_026A: stelem.ref
  IL_026B: callvirt 0x0A000DD0  // ::Add
  IL_0270: ldloc.0
  IL_0271: ldstr 0x7000E689  // "x"
  IL_0276: ldc.i4.0
  IL_0277: newarr 0x0100026E  // Avalonia.Markup.Xaml.XamlIl.Runtime.AvaloniaXamlIlXmlNamespaceInfo
  IL_027C: callvirt 0x0A000DD0  // ::Add
  IL_0281: ldloc.0
  IL_0282: ret
.end

.method 0x06001C1C NamespaceInfo:/Views/EffectPresetWindow.axaml::get_XmlNamespaces
.header 0x3013 2 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04001796  // NamespaceInfo:/Views/EffectPresetWindow.axaml::_xmlNamespaces
  IL_0006: brtrue IL_0016
  IL_000B: ldarg.0
  IL_000C: call 0x06001C1B  // NamespaceInfo:/Views/EffectPresetWindow.axaml::CreateNamespaces
  IL_0011: stfld 0x04001796  // NamespaceInfo:/Views/EffectPresetWindow.axaml::_xmlNamespaces
  IL_0016: ldarg.0
  IL_0017: ldfld 0x04001796  // NamespaceInfo:/Views/EffectPresetWindow.axaml::_xmlNamespaces
  IL_001C: ret
.end

.method 0x06001C1D NamespaceInfo:/Views/EffectPresetWindow.axaml::.ctor
.header 0x3013 1 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x0A000008  // System.Object::.ctor
  IL_0006: ret
.end

.method 0x06001C1E NamespaceInfo:/Views/EffectPresetWindow.axaml::.cctor
.header 0x3013 1 0x0
  IL_0000: newobj 0x06001C1D  // NamespaceInfo:/Views/EffectPresetWindow.axaml::.ctor
  IL_0005: stsfld 0x04001797  // NamespaceInfo:/Views/EffectPresetWindow.axaml::Singleton
  IL_000A: ret
.end

.method 0x06001C1F NamespaceInfo:/Views/FeatureWindow.axaml::CreateNamespaceInfo
.header 0x3013 3 0x0
  IL_0000: newobj 0x0A000DCC  // Avalonia.Markup.Xaml.XamlIl.Runtime.AvaloniaXamlIlXmlNamespaceInfo::.ctor
  IL_0005: dup
  IL_0006: ldarg.0
  IL_0007: callvirt 0x0A000DCD  // Avalonia.Markup.Xaml.XamlIl.Runtime.AvaloniaXamlIlXmlNamespaceInfo::set_ClrNamespace
  IL_000C: dup
  IL_000D: ldarg.1
  IL_000E: callvirt 0x0A000DCE  // Avalonia.Markup.Xaml.XamlIl.Runtime.AvaloniaXamlIlXmlNamespaceInfo::set_ClrAssemblyName
  IL_0013: ret
.end

.method 0x06001C20 NamespaceInfo:/Views/FeatureWindow.axaml::CreateNamespaces
.header 0x3013 7 0x110005a2
  IL_0000: ldc.i4.2
  IL_0001: newobj 0x0A000DCF  // ::.ctor
  IL_0006: stloc.0
  IL_0007: ldloc.0
  IL_0008: ldstr 0x700012C1  // ""
  IL_000D: ldc.i4.s 32
  IL_000F: newarr 0x0100026E  // Avalonia.Markup.Xaml.XamlIl.Runtime.AvaloniaXamlIlXmlNamespaceInfo
  IL_0014: dup
  IL_0015: ldc.i4.0
  IL_0016: ldstr 0x7002D72C  // "Avalonia"
  IL_001B: ldstr 0x7002D73E  // "Avalonia.Base"
  IL_0020: call 0x06001C1F  // NamespaceInfo:/Views/FeatureWindow.axaml::CreateNamespaceInfo
  IL_0025: stelem.ref
  IL_0026: dup
  IL_0027: ldc.i4.1
  IL_0028: ldstr 0x7002D75A  // "Avalonia.Animation"
  IL_002D: ldstr 0x7002D73E  // "Avalonia.Base"
  IL_0032: call 0x06001C1F  // NamespaceInfo:/Views/FeatureWindow.axaml::CreateNamespaceInfo
  IL_0037: stelem.ref
  IL_0038: dup
  IL_0039: ldc.i4.2
  IL_003A: ldstr 0x7002D780  // "Avalonia.Animation.Easings"
  IL_003F: ldstr 0x7002D73E  // "Avalonia.Base"
  IL_0044: call 0x06001C1F  // NamespaceInfo:/Views/FeatureWindow.axaml::CreateNamespaceInfo
  IL_0049: stelem.ref
  IL_004A: dup
  IL_004B: ldc.i4.3
  IL_004C: ldstr 0x7002D7B6  // "Avalonia.Controls"
  IL_0051: ldstr 0x7002D73E  // "Avalonia.Base"
  IL_0056: call 0x06001C1F  // NamespaceInfo:/Views/FeatureWindow.axaml::CreateNamespaceInfo
  IL_005B: stelem.ref
  IL_005C: dup
  IL_005D: ldc.i4.4
  IL_005E: ldstr 0x7002D7DA  // "Avalonia.Data"
  IL_0063: ldstr 0x7002D73E  // "Avalonia.Base"
  IL_0068: call 0x06001C1F  // NamespaceInfo:/Views/FeatureWindow.axaml::CreateNamespaceInfo
  IL_006D: stelem.ref
  IL_006E: dup
  IL_006F: ldc.i4.5
  IL_0070: ldstr 0x7002D7F6  // "Avalonia.Data.Converters"
  IL_0075: ldstr 0x7002D73E  // "Avalonia.Base"
  IL_007A: call 0x06001C1F  // NamespaceInfo:/Views/FeatureWindow.axaml::CreateNamespaceInfo
  IL_007F: stelem.ref
  IL_0080: dup
  IL_0081: ldc.i4.6
  IL_0082: ldstr 0x7002D828  // "Avalonia.Input"
  IL_0087: ldstr 0x7002D73E  // "Avalonia.Base"
  IL_008C: call 0x06001C1F  // NamespaceInfo:/Views/FeatureWindow.axaml::CreateNamespaceInfo
  IL_0091: stelem.ref
  IL_0092: dup
  IL_0093: ldc.i4.7
  IL_0094: ldstr 0x7002D846  // "Avalonia.Input.GestureRecognizers"
  IL_0099: ldstr 0x7002D73E  // "Avalonia.Base"
  IL_009E: call 0x06001C1F  // NamespaceInfo:/Views/FeatureWindow.axaml::CreateNamespaceInfo
  IL_00A3: stelem.ref
  IL_00A4: dup
  IL_00A5: ldc.i4.8
  IL_00A6: ldstr 0x7002D88A  // "Avalonia.Input.TextInput"
  IL_00AB: ldstr 0x7002D73E  // "Avalonia.Base"
  IL_00B0: call 0x06001C1F  // NamespaceInfo:/Views/FeatureWindow.axaml::CreateNamespaceInfo
  IL_00B5: stelem.ref
  IL_00B6: dup
  IL_00B7: ldc.i4.s 9
  IL_00B9: ldstr 0x7002D8BC  // "Avalonia.Layout"
  IL_00BE: ldstr 0x7002D73E  // "Avalonia.Base"
  IL_00C3: call 0x06001C1F  // NamespaceInfo:/Views/FeatureWindow.axaml::CreateNamespaceInfo
  IL_00C8: stelem.ref
  IL_00C9: dup
  IL_00CA: ldc.i4.s 10
  IL_00CC: ldstr 0x7002D8DC  // "Avalonia.LogicalTree"
  IL_00D1: ldstr 0x7002D73E  // "Avalonia.Base"
  IL_00D6: call 0x06001C1F  // NamespaceInfo:/Views/FeatureWindow.axaml::CreateNamespaceInfo
  IL_00DB: stelem.ref
  IL_00DC: dup
  IL_00DD: ldc.i4.s 11
  IL_00DF: ldstr 0x7002D906  // "Avalonia.Media"
  IL_00E4: ldstr 0x7002D73E  // "Avalonia.Base"
  IL_00E9: call 0x06001C1F  // NamespaceInfo:/Views/FeatureWindow.axaml::CreateNamespaceInfo
  IL_00EE: stelem.ref
  IL_00EF: dup
  IL_00F0: ldc.i4.s 12
  IL_00F2: ldstr 0x7002D924  // "Avalonia.Media.Imaging"
  IL_00F7: ldstr 0x7002D73E  // "Avalonia.Base"
  IL_00FC: call 0x06001C1F  // NamespaceInfo:/Views/FeatureWindow.axaml::CreateNamespaceInfo
  IL_0101: stelem.ref
  IL_0102: dup
  IL_0103: ldc.i4.s 13
  IL_0105: ldstr 0x7002D952  // "Avalonia.Media.Transformation"
  IL_010A: ldstr 0x7002D73E  // "Avalonia.Base"
  IL_010F: call 0x06001C1F  // NamespaceInfo:/Views/FeatureWindow.axaml::CreateNamespaceInfo
  IL_0114: stelem.ref
  IL_0115: dup
  IL_0116: ldc.i4.s 14
  IL_0118: ldstr 0x7002D98E  // "Avalonia.Styling"
  IL_011D: ldstr 0x7002D73E  // "Avalonia.Base"
  IL_0122: call 0x06001C1F  // NamespaceInfo:/Views/FeatureWindow.axaml::CreateNamespaceInfo
  IL_0127: stelem.ref
  IL_0128: dup
  IL_0129: ldc.i4.s 15
  IL_012B: ldstr 0x7002D72C  // "Avalonia"
  IL_0130: ldstr 0x7002D7B6  // "Avalonia.Controls"
  IL_0135: call 0x06001C1F  // NamespaceInfo:/Views/FeatureWindow.axaml::CreateNamespaceInfo
  IL_013A: stelem.ref
  IL_013B: dup
  IL_013C: ldc.i4.s 16
  IL_013E: ldstr 0x7002D9B0  // "Avalonia.Automation"
  IL_0143: ldstr 0x7002D7B6  // "Avalonia.Controls"
  IL_0148: call 0x06001C1F  // NamespaceInfo:/Views/FeatureWindow.axaml::CreateNamespaceInfo
  IL_014D: stelem.ref
  IL_014E: dup
  IL_014F: ldc.i4.s 17
  IL_0151: ldstr 0x7002D7B6  // "Avalonia.Controls"
  IL_0156: ldstr 0x7002D7B6  // "Avalonia.Controls"
  IL_015B: call 0x06001C1F  // NamespaceInfo:/Views/FeatureWindow.axaml::CreateNamespaceInfo
  IL_0160: stelem.ref
  IL_0161: dup
  IL_0162: ldc.i4.s 18
  IL_0164: ldstr 0x7002D9D8  // "Avalonia.Controls.Embedding"
  IL_0169: ldstr 0x7002D7B6  // "Avalonia.Controls"
  IL_016E: call 0x06001C1F  // NamespaceInfo:/Views/FeatureWindow.axaml::CreateNamespaceInfo
  IL_0173: stelem.ref
  IL_0174: dup
  IL_0175: ldc.i4.s 19
  IL_0177: ldstr 0x7002DA10  // "Avalonia.Controls.Presenters"
  IL_017C: ldstr 0x7002D7B6  // "Avalonia.Controls"
  IL_0181: call 0x06001C1F  // NamespaceInfo:/Views/FeatureWindow.axaml::CreateNamespaceInfo
  IL_0186: stelem.ref
  IL_0187: dup
  IL_0188: ldc.i4.s 20
  IL_018A: ldstr 0x7002DA4A  // "Avalonia.Controls.Primitives"
  IL_018F: ldstr 0x7002D7B6  // "Avalonia.Controls"
  IL_0194: call 0x06001C1F  // NamespaceInfo:/Views/FeatureWindow.axaml::CreateNamespaceInfo
  IL_0199: stelem.ref
  IL_019A: dup
  IL_019B: ldc.i4.s 21
  IL_019D: ldstr 0x7002DA84  // "Avalonia.Controls.Shapes"
  IL_01A2: ldstr 0x7002D7B6  // "Avalonia.Controls"
  IL_01A7: call 0x06001C1F  // NamespaceInfo:/Views/FeatureWindow.axaml::CreateNamespaceInfo
  IL_01AC: stelem.ref
  IL_01AD: dup
  IL_01AE: ldc.i4.s 22
  IL_01B0: ldstr 0x7002DAB6  // "Avalonia.Controls.Templates"
  IL_01B5: ldstr 0x7002D7B6  // "Avalonia.Controls"
  IL_01BA: call 0x06001C1F  // NamespaceInfo:/Views/FeatureWindow.axaml::CreateNamespaceInfo
  IL_01BF: stelem.ref
  IL_01C0: dup
  IL_01C1: ldc.i4.s 23
  IL_01C3: ldstr 0x7002DAEE  // "Avalonia.Controls.Notifications"
  IL_01C8: ldstr 0x7002D7B6  // "Avalonia.Controls"
  IL_01CD: call 0x06001C1F  // NamespaceInfo:/Views/FeatureWindow.axaml::CreateNamespaceInfo
  IL_01D2: stelem.ref
  IL_01D3: dup
  IL_01D4: ldc.i4.s 24
  IL_01D6: ldstr 0x7002DB2E  // "Avalonia.Controls.Chrome"
  IL_01DB: ldstr 0x7002D7B6  // "Avalonia.Controls"
  IL_01E0: call 0x06001C1F  // NamespaceInfo:/Views/FeatureWindow.axaml::CreateNamespaceInfo
  IL_01E5: stelem.ref
  IL_01E6: dup
  IL_01E7: ldc.i4.s 25
  IL_01E9: ldstr 0x7002DB60  // "Avalonia.Controls.Documents"
  IL_01EE: ldstr 0x7002D7B6  // "Avalonia.Controls"
  IL_01F3: call 0x06001C1F  // NamespaceInfo:/Views/FeatureWindow.axaml::CreateNamespaceInfo
  IL_01F8: stelem.ref
  IL_01F9: dup
  IL_01FA: ldc.i4.s 26
  IL_01FC: ldstr 0x7002D7DA  // "Avalonia.Data"
  IL_0201: ldstr 0x7002DB98  // "Avalonia.Markup"
  IL_0206: call 0x06001C1F  // NamespaceInfo:/Views/FeatureWindow.axaml::CreateNamespaceInfo
  IL_020B: stelem.ref
  IL_020C: dup
  IL_020D: ldc.i4.s 27
  IL_020F: ldstr 0x7002DBB8  // "Avalonia.Markup.Data"
  IL_0214: ldstr 0x7002DB98  // "Avalonia.Markup"
  IL_0219: call 0x06001C1F  // NamespaceInfo:/Views/FeatureWindow.axaml::CreateNamespaceInfo
  IL_021E: stelem.ref
  IL_021F: dup
  IL_0220: ldc.i4.s 28
  IL_0222: ldstr 0x7002DBE2  // "Avalonia.Markup.Xaml.MarkupExtensions"
  IL_0227: ldstr 0x7002DC2E  // "Avalonia.Markup.Xaml"
  IL_022C: call 0x06001C1F  // NamespaceInfo:/Views/FeatureWindow.axaml::CreateNamespaceInfo
  IL_0231: stelem.ref
  IL_0232: dup
  IL_0233: ldc.i4.s 29
  IL_0235: ldstr 0x7002DC58  // "Avalonia.Markup.Xaml.Styling"
  IL_023A: ldstr 0x7002DC2E  // "Avalonia.Markup.Xaml"
  IL_023F: call 0x06001C1F  // NamespaceInfo:/Views/FeatureWindow.axaml::CreateNamespaceInfo
  IL_0244: stelem.ref
  IL_0245: dup
  IL_0246: ldc.i4.s 30
  IL_0248: ldstr 0x7002DC92  // "Avalonia.Markup.Xaml.Templates"
  IL_024D: ldstr 0x7002DC2E  // "Avalonia.Markup.Xaml"
  IL_0252: call 0x06001C1F  // NamespaceInfo:/Views/FeatureWindow.axaml::CreateNamespaceInfo
  IL_0257: stelem.ref
  IL_0258: dup
  IL_0259: ldc.i4.s 31
  IL_025B: ldstr 0x7002DCD0  // "Avalonia.Themes.Fluent"
  IL_0260: ldstr 0x7002DCD0  // "Avalonia.Themes.Fluent"
  IL_0265: call 0x06001C1F  // NamespaceInfo:/Views/FeatureWindow.axaml::CreateNamespaceInfo
  IL_026A: stelem.ref
  IL_026B: callvirt 0x0A000DD0  // ::Add
  IL_0270: ldloc.0
  IL_0271: ldstr 0x7000E689  // "x"
  IL_0276: ldc.i4.0
  IL_0277: newarr 0x0100026E  // Avalonia.Markup.Xaml.XamlIl.Runtime.AvaloniaXamlIlXmlNamespaceInfo
  IL_027C: callvirt 0x0A000DD0  // ::Add
  IL_0281: ldloc.0
  IL_0282: ret
.end

.method 0x06001C21 NamespaceInfo:/Views/FeatureWindow.axaml::get_XmlNamespaces
.header 0x3013 2 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04001798  // NamespaceInfo:/Views/FeatureWindow.axaml::_xmlNamespaces
  IL_0006: brtrue IL_0016
  IL_000B: ldarg.0
  IL_000C: call 0x06001C20  // NamespaceInfo:/Views/FeatureWindow.axaml::CreateNamespaces
  IL_0011: stfld 0x04001798  // NamespaceInfo:/Views/FeatureWindow.axaml::_xmlNamespaces
  IL_0016: ldarg.0
  IL_0017: ldfld 0x04001798  // NamespaceInfo:/Views/FeatureWindow.axaml::_xmlNamespaces
  IL_001C: ret
.end

.method 0x06001C22 NamespaceInfo:/Views/FeatureWindow.axaml::.ctor
.header 0x3013 1 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x0A000008  // System.Object::.ctor
  IL_0006: ret
.end

.method 0x06001C23 NamespaceInfo:/Views/FeatureWindow.axaml::.cctor
.header 0x3013 1 0x0
  IL_0000: newobj 0x06001C22  // NamespaceInfo:/Views/FeatureWindow.axaml::.ctor
  IL_0005: stsfld 0x04001799  // NamespaceInfo:/Views/FeatureWindow.axaml::Singleton
  IL_000A: ret
.end

.method 0x06001C24 NamespaceInfo:/Views/MainWindow.axaml::CreateNamespaceInfo
.header 0x3013 3 0x0
  IL_0000: newobj 0x0A000DCC  // Avalonia.Markup.Xaml.XamlIl.Runtime.AvaloniaXamlIlXmlNamespaceInfo::.ctor
  IL_0005: dup
  IL_0006: ldarg.0
  IL_0007: callvirt 0x0A000DCD  // Avalonia.Markup.Xaml.XamlIl.Runtime.AvaloniaXamlIlXmlNamespaceInfo::set_ClrNamespace
  IL_000C: dup
  IL_000D: ldarg.1
  IL_000E: callvirt 0x0A000DCE  // Avalonia.Markup.Xaml.XamlIl.Runtime.AvaloniaXamlIlXmlNamespaceInfo::set_ClrAssemblyName
  IL_0013: ret
.end

.method 0x06001C25 NamespaceInfo:/Views/MainWindow.axaml::CreateNamespaces
.header 0x3013 7 0x110005a2
  IL_0000: ldc.i4.3
  IL_0001: newobj 0x0A000DCF  // ::.ctor
  IL_0006: stloc.0
  IL_0007: ldloc.0
  IL_0008: ldstr 0x700012C1  // ""
  IL_000D: ldc.i4.s 32
  IL_000F: newarr 0x0100026E  // Avalonia.Markup.Xaml.XamlIl.Runtime.AvaloniaXamlIlXmlNamespaceInfo
  IL_0014: dup
  IL_0015: ldc.i4.0
  IL_0016: ldstr 0x7002D72C  // "Avalonia"
  IL_001B: ldstr 0x7002D73E  // "Avalonia.Base"
  IL_0020: call 0x06001C24  // NamespaceInfo:/Views/MainWindow.axaml::CreateNamespaceInfo
  IL_0025: stelem.ref
  IL_0026: dup
  IL_0027: ldc.i4.1
  IL_0028: ldstr 0x7002D75A  // "Avalonia.Animation"
  IL_002D: ldstr 0x7002D73E  // "Avalonia.Base"
  IL_0032: call 0x06001C24  // NamespaceInfo:/Views/MainWindow.axaml::CreateNamespaceInfo
  IL_0037: stelem.ref
  IL_0038: dup
  IL_0039: ldc.i4.2
  IL_003A: ldstr 0x7002D780  // "Avalonia.Animation.Easings"
  IL_003F: ldstr 0x7002D73E  // "Avalonia.Base"
  IL_0044: call 0x06001C24  // NamespaceInfo:/Views/MainWindow.axaml::CreateNamespaceInfo
  IL_0049: stelem.ref
  IL_004A: dup
  IL_004B: ldc.i4.3
  IL_004C: ldstr 0x7002D7B6  // "Avalonia.Controls"
  IL_0051: ldstr 0x7002D73E  // "Avalonia.Base"
  IL_0056: call 0x06001C24  // NamespaceInfo:/Views/MainWindow.axaml::CreateNamespaceInfo
  IL_005B: stelem.ref
  IL_005C: dup
  IL_005D: ldc.i4.4
  IL_005E: ldstr 0x7002D7DA  // "Avalonia.Data"
  IL_0063: ldstr 0x7002D73E  // "Avalonia.Base"
  IL_0068: call 0x06001C24  // NamespaceInfo:/Views/MainWindow.axaml::CreateNamespaceInfo
  IL_006D: stelem.ref
  IL_006E: dup
  IL_006F: ldc.i4.5
  IL_0070: ldstr 0x7002D7F6  // "Avalonia.Data.Converters"
  IL_0075: ldstr 0x7002D73E  // "Avalonia.Base"
  IL_007A: call 0x06001C24  // NamespaceInfo:/Views/MainWindow.axaml::CreateNamespaceInfo
  IL_007F: stelem.ref
  IL_0080: dup
  IL_0081: ldc.i4.6
  IL_0082: ldstr 0x7002D828  // "Avalonia.Input"
  IL_0087: ldstr 0x7002D73E  // "Avalonia.Base"
  IL_008C: call 0x06001C24  // NamespaceInfo:/Views/MainWindow.axaml::CreateNamespaceInfo
  IL_0091: stelem.ref
  IL_0092: dup
  IL_0093: ldc.i4.7
  IL_0094: ldstr 0x7002D846  // "Avalonia.Input.GestureRecognizers"
  IL_0099: ldstr 0x7002D73E  // "Avalonia.Base"
  IL_009E: call 0x06001C24  // NamespaceInfo:/Views/MainWindow.axaml::CreateNamespaceInfo
  IL_00A3: stelem.ref
  IL_00A4: dup
  IL_00A5: ldc.i4.8
  IL_00A6: ldstr 0x7002D88A  // "Avalonia.Input.TextInput"
  IL_00AB: ldstr 0x7002D73E  // "Avalonia.Base"
  IL_00B0: call 0x06001C24  // NamespaceInfo:/Views/MainWindow.axaml::CreateNamespaceInfo
  IL_00B5: stelem.ref
  IL_00B6: dup
  IL_00B7: ldc.i4.s 9
  IL_00B9: ldstr 0x7002D8BC  // "Avalonia.Layout"
  IL_00BE: ldstr 0x7002D73E  // "Avalonia.Base"
  IL_00C3: call 0x06001C24  // NamespaceInfo:/Views/MainWindow.axaml::CreateNamespaceInfo
  IL_00C8: stelem.ref
  IL_00C9: dup
  IL_00CA: ldc.i4.s 10
  IL_00CC: ldstr 0x7002D8DC  // "Avalonia.LogicalTree"
  IL_00D1: ldstr 0x7002D73E  // "Avalonia.Base"
  IL_00D6: call 0x06001C24  // NamespaceInfo:/Views/MainWindow.axaml::CreateNamespaceInfo
  IL_00DB: stelem.ref
  IL_00DC: dup
  IL_00DD: ldc.i4.s 11
  IL_00DF: ldstr 0x7002D906  // "Avalonia.Media"
  IL_00E4: ldstr 0x7002D73E  // "Avalonia.Base"
  IL_00E9: call 0x06001C24  // NamespaceInfo:/Views/MainWindow.axaml::CreateNamespaceInfo
  IL_00EE: stelem.ref
  IL_00EF: dup
  IL_00F0: ldc.i4.s 12
  IL_00F2: ldstr 0x7002D924  // "Avalonia.Media.Imaging"
  IL_00F7: ldstr 0x7002D73E  // "Avalonia.Base"
  IL_00FC: call 0x06001C24  // NamespaceInfo:/Views/MainWindow.axaml::CreateNamespaceInfo
  IL_0101: stelem.ref
  IL_0102: dup
  IL_0103: ldc.i4.s 13
  IL_0105: ldstr 0x7002D952  // "Avalonia.Media.Transformation"
  IL_010A: ldstr 0x7002D73E  // "Avalonia.Base"
  IL_010F: call 0x06001C24  // NamespaceInfo:/Views/MainWindow.axaml::CreateNamespaceInfo
  IL_0114: stelem.ref
  IL_0115: dup
  IL_0116: ldc.i4.s 14
  IL_0118: ldstr 0x7002D98E  // "Avalonia.Styling"
  IL_011D: ldstr 0x7002D73E  // "Avalonia.Base"
  IL_0122: call 0x06001C24  // NamespaceInfo:/Views/MainWindow.axaml::CreateNamespaceInfo
  IL_0127: stelem.ref
  IL_0128: dup
  IL_0129: ldc.i4.s 15
  IL_012B: ldstr 0x7002D72C  // "Avalonia"
  IL_0130: ldstr 0x7002D7B6  // "Avalonia.Controls"
  IL_0135: call 0x06001C24  // NamespaceInfo:/Views/MainWindow.axaml::CreateNamespaceInfo
  IL_013A: stelem.ref
  IL_013B: dup
  IL_013C: ldc.i4.s 16
  IL_013E: ldstr 0x7002D9B0  // "Avalonia.Automation"
  IL_0143: ldstr 0x7002D7B6  // "Avalonia.Controls"
  IL_0148: call 0x06001C24  // NamespaceInfo:/Views/MainWindow.axaml::CreateNamespaceInfo
  IL_014D: stelem.ref
  IL_014E: dup
  IL_014F: ldc.i4.s 17
  IL_0151: ldstr 0x7002D7B6  // "Avalonia.Controls"
  IL_0156: ldstr 0x7002D7B6  // "Avalonia.Controls"
  IL_015B: call 0x06001C24  // NamespaceInfo:/Views/MainWindow.axaml::CreateNamespaceInfo
  IL_0160: stelem.ref
  IL_0161: dup
  IL_0162: ldc.i4.s 18
  IL_0164: ldstr 0x7002D9D8  // "Avalonia.Controls.Embedding"
  IL_0169: ldstr 0x7002D7B6  // "Avalonia.Controls"
  IL_016E: call 0x06001C24  // NamespaceInfo:/Views/MainWindow.axaml::CreateNamespaceInfo
  IL_0173: stelem.ref
  IL_0174: dup
  IL_0175: ldc.i4.s 19
  IL_0177: ldstr 0x7002DA10  // "Avalonia.Controls.Presenters"
  IL_017C: ldstr 0x7002D7B6  // "Avalonia.Controls"
  IL_0181: call 0x06001C24  // NamespaceInfo:/Views/MainWindow.axaml::CreateNamespaceInfo
  IL_0186: stelem.ref
  IL_0187: dup
  IL_0188: ldc.i4.s 20
  IL_018A: ldstr 0x7002DA4A  // "Avalonia.Controls.Primitives"
  IL_018F: ldstr 0x7002D7B6  // "Avalonia.Controls"
  IL_0194: call 0x06001C24  // NamespaceInfo:/Views/MainWindow.axaml::CreateNamespaceInfo
  IL_0199: stelem.ref
  IL_019A: dup
  IL_019B: ldc.i4.s 21
  IL_019D: ldstr 0x7002DA84  // "Avalonia.Controls.Shapes"
  IL_01A2: ldstr 0x7002D7B6  // "Avalonia.Controls"
  IL_01A7: call 0x06001C24  // NamespaceInfo:/Views/MainWindow.axaml::CreateNamespaceInfo
  IL_01AC: stelem.ref
  IL_01AD: dup
  IL_01AE: ldc.i4.s 22
  IL_01B0: ldstr 0x7002DAB6  // "Avalonia.Controls.Templates"
  IL_01B5: ldstr 0x7002D7B6  // "Avalonia.Controls"
  IL_01BA: call 0x06001C24  // NamespaceInfo:/Views/MainWindow.axaml::CreateNamespaceInfo
  IL_01BF: stelem.ref
  IL_01C0: dup
  IL_01C1: ldc.i4.s 23
  IL_01C3: ldstr 0x7002DAEE  // "Avalonia.Controls.Notifications"
  IL_01C8: ldstr 0x7002D7B6  // "Avalonia.Controls"
  IL_01CD: call 0x06001C24  // NamespaceInfo:/Views/MainWindow.axaml::CreateNamespaceInfo
  IL_01D2: stelem.ref
  IL_01D3: dup
  IL_01D4: ldc.i4.s 24
  IL_01D6: ldstr 0x7002DB2E  // "Avalonia.Controls.Chrome"
  IL_01DB: ldstr 0x7002D7B6  // "Avalonia.Controls"
  IL_01E0: call 0x06001C24  // NamespaceInfo:/Views/MainWindow.axaml::CreateNamespaceInfo
  IL_01E5: stelem.ref
  IL_01E6: dup
  IL_01E7: ldc.i4.s 25
  IL_01E9: ldstr 0x7002DB60  // "Avalonia.Controls.Documents"
  IL_01EE: ldstr 0x7002D7B6  // "Avalonia.Controls"
  IL_01F3: call 0x06001C24  // NamespaceInfo:/Views/MainWindow.axaml::CreateNamespaceInfo
  IL_01F8: stelem.ref
  IL_01F9: dup
  IL_01FA: ldc.i4.s 26
  IL_01FC: ldstr 0x7002D7DA  // "Avalonia.Data"
  IL_0201: ldstr 0x7002DB98  // "Avalonia.Markup"
  IL_0206: call 0x06001C24  // NamespaceInfo:/Views/MainWindow.axaml::CreateNamespaceInfo
  IL_020B: stelem.ref
  IL_020C: dup
  IL_020D: ldc.i4.s 27
  IL_020F: ldstr 0x7002DBB8  // "Avalonia.Markup.Data"
  IL_0214: ldstr 0x7002DB98  // "Avalonia.Markup"
  IL_0219: call 0x06001C24  // NamespaceInfo:/Views/MainWindow.axaml::CreateNamespaceInfo
  IL_021E: stelem.ref
  IL_021F: dup
  IL_0220: ldc.i4.s 28
  IL_0222: ldstr 0x7002DBE2  // "Avalonia.Markup.Xaml.MarkupExtensions"
  IL_0227: ldstr 0x7002DC2E  // "Avalonia.Markup.Xaml"
  IL_022C: call 0x06001C24  // NamespaceInfo:/Views/MainWindow.axaml::CreateNamespaceInfo
  IL_0231: stelem.ref
  IL_0232: dup
  IL_0233: ldc.i4.s 29
  IL_0235: ldstr 0x7002DC58  // "Avalonia.Markup.Xaml.Styling"
  IL_023A: ldstr 0x7002DC2E  // "Avalonia.Markup.Xaml"
  IL_023F: call 0x06001C24  // NamespaceInfo:/Views/MainWindow.axaml::CreateNamespaceInfo
  IL_0244: stelem.ref
  IL_0245: dup
  IL_0246: ldc.i4.s 30
  IL_0248: ldstr 0x7002DC92  // "Avalonia.Markup.Xaml.Templates"
  IL_024D: ldstr 0x7002DC2E  // "Avalonia.Markup.Xaml"
  IL_0252: call 0x06001C24  // NamespaceInfo:/Views/MainWindow.axaml::CreateNamespaceInfo
  IL_0257: stelem.ref
  IL_0258: dup
  IL_0259: ldc.i4.s 31
  IL_025B: ldstr 0x7002DCD0  // "Avalonia.Themes.Fluent"
  IL_0260: ldstr 0x7002DCD0  // "Avalonia.Themes.Fluent"
  IL_0265: call 0x06001C24  // NamespaceInfo:/Views/MainWindow.axaml::CreateNamespaceInfo
  IL_026A: stelem.ref
  IL_026B: callvirt 0x0A000DD0  // ::Add
  IL_0270: ldloc.0
  IL_0271: ldstr 0x7000E689  // "x"
  IL_0276: ldc.i4.0
  IL_0277: newarr 0x0100026E  // Avalonia.Markup.Xaml.XamlIl.Runtime.AvaloniaXamlIlXmlNamespaceInfo
  IL_027C: callvirt 0x0A000DD0  // ::Add
  IL_0281: ldloc.0
  IL_0282: ldstr 0x7002DD34  // "AvaloniaEdit"
  IL_0287: ldc.i4.1
  IL_0288: newarr 0x0100026E  // Avalonia.Markup.Xaml.XamlIl.Runtime.AvaloniaXamlIlXmlNamespaceInfo
  IL_028D: dup
  IL_028E: ldc.i4.0
  IL_028F: ldstr 0x7002DD34  // "AvaloniaEdit"
  IL_0294: ldstr 0x7002DD34  // "AvaloniaEdit"
  IL_0299: call 0x06001C24  // NamespaceInfo:/Views/MainWindow.axaml::CreateNamespaceInfo
  IL_029E: stelem.ref
  IL_029F: callvirt 0x0A000DD0  // ::Add
  IL_02A4: ldloc.0
  IL_02A5: ret
.end

.method 0x06001C26 NamespaceInfo:/Views/MainWindow.axaml::get_XmlNamespaces
.header 0x3013 2 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x0400179A  // NamespaceInfo:/Views/MainWindow.axaml::_xmlNamespaces
  IL_0006: brtrue IL_0016
  IL_000B: ldarg.0
  IL_000C: call 0x06001C25  // NamespaceInfo:/Views/MainWindow.axaml::CreateNamespaces
  IL_0011: stfld 0x0400179A  // NamespaceInfo:/Views/MainWindow.axaml::_xmlNamespaces
  IL_0016: ldarg.0
  IL_0017: ldfld 0x0400179A  // NamespaceInfo:/Views/MainWindow.axaml::_xmlNamespaces
  IL_001C: ret
.end

.method 0x06001C27 NamespaceInfo:/Views/MainWindow.axaml::.ctor
.header 0x3013 1 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x0A000008  // System.Object::.ctor
  IL_0006: ret
.end

.method 0x06001C28 NamespaceInfo:/Views/MainWindow.axaml::.cctor
.header 0x3013 1 0x0
  IL_0000: newobj 0x06001C27  // NamespaceInfo:/Views/MainWindow.axaml::.ctor
  IL_0005: stsfld 0x0400179B  // NamespaceInfo:/Views/MainWindow.axaml::Singleton
  IL_000A: ret
.end

.method 0x06001C29 NamespaceInfo:/Views/PassivePickerWindow.axaml::CreateNamespaceInfo
.header 0x3013 3 0x0
  IL_0000: newobj 0x0A000DCC  // Avalonia.Markup.Xaml.XamlIl.Runtime.AvaloniaXamlIlXmlNamespaceInfo::.ctor
  IL_0005: dup
  IL_0006: ldarg.0
  IL_0007: callvirt 0x0A000DCD  // Avalonia.Markup.Xaml.XamlIl.Runtime.AvaloniaXamlIlXmlNamespaceInfo::set_ClrNamespace
  IL_000C: dup
  IL_000D: ldarg.1
  IL_000E: callvirt 0x0A000DCE  // Avalonia.Markup.Xaml.XamlIl.Runtime.AvaloniaXamlIlXmlNamespaceInfo::set_ClrAssemblyName
  IL_0013: ret
.end

.method 0x06001C2A NamespaceInfo:/Views/PassivePickerWindow.axaml::CreateNamespaces
.header 0x3013 7 0x110005a2
  IL_0000: ldc.i4.3
  IL_0001: newobj 0x0A000DCF  // ::.ctor
  IL_0006: stloc.0
  IL_0007: ldloc.0
  IL_0008: ldstr 0x700012C1  // ""
  IL_000D: ldc.i4.s 32
  IL_000F: newarr 0x0100026E  // Avalonia.Markup.Xaml.XamlIl.Runtime.AvaloniaXamlIlXmlNamespaceInfo
  IL_0014: dup
  IL_0015: ldc.i4.0
  IL_0016: ldstr 0x7002D72C  // "Avalonia"
  IL_001B: ldstr 0x7002D73E  // "Avalonia.Base"
  IL_0020: call 0x06001C29  // NamespaceInfo:/Views/PassivePickerWindow.axaml::CreateNamespaceInfo
  IL_0025: stelem.ref
  IL_0026: dup
  IL_0027: ldc.i4.1
  IL_0028: ldstr 0x7002D75A  // "Avalonia.Animation"
  IL_002D: ldstr 0x7002D73E  // "Avalonia.Base"
  IL_0032: call 0x06001C29  // NamespaceInfo:/Views/PassivePickerWindow.axaml::CreateNamespaceInfo
  IL_0037: stelem.ref
  IL_0038: dup
  IL_0039: ldc.i4.2
  IL_003A: ldstr 0x7002D780  // "Avalonia.Animation.Easings"
  IL_003F: ldstr 0x7002D73E  // "Avalonia.Base"
  IL_0044: call 0x06001C29  // NamespaceInfo:/Views/PassivePickerWindow.axaml::CreateNamespaceInfo
  IL_0049: stelem.ref
  IL_004A: dup
  IL_004B: ldc.i4.3
  IL_004C: ldstr 0x7002D7B6  // "Avalonia.Controls"
  IL_0051: ldstr 0x7002D73E  // "Avalonia.Base"
  IL_0056: call 0x06001C29  // NamespaceInfo:/Views/PassivePickerWindow.axaml::CreateNamespaceInfo
  IL_005B: stelem.ref
  IL_005C: dup
  IL_005D: ldc.i4.4
  IL_005E: ldstr 0x7002D7DA  // "Avalonia.Data"
  IL_0063: ldstr 0x7002D73E  // "Avalonia.Base"
  IL_0068: call 0x06001C29  // NamespaceInfo:/Views/PassivePickerWindow.axaml::CreateNamespaceInfo
  IL_006D: stelem.ref
  IL_006E: dup
  IL_006F: ldc.i4.5
  IL_0070: ldstr 0x7002D7F6  // "Avalonia.Data.Converters"
  IL_0075: ldstr 0x7002D73E  // "Avalonia.Base"
  IL_007A: call 0x06001C29  // NamespaceInfo:/Views/PassivePickerWindow.axaml::CreateNamespaceInfo
  IL_007F: stelem.ref
  IL_0080: dup
  IL_0081: ldc.i4.6
  IL_0082: ldstr 0x7002D828  // "Avalonia.Input"
  IL_0087: ldstr 0x7002D73E  // "Avalonia.Base"
  IL_008C: call 0x06001C29  // NamespaceInfo:/Views/PassivePickerWindow.axaml::CreateNamespaceInfo
  IL_0091: stelem.ref
  IL_0092: dup
  IL_0093: ldc.i4.7
  IL_0094: ldstr 0x7002D846  // "Avalonia.Input.GestureRecognizers"
  IL_0099: ldstr 0x7002D73E  // "Avalonia.Base"
  IL_009E: call 0x06001C29  // NamespaceInfo:/Views/PassivePickerWindow.axaml::CreateNamespaceInfo
  IL_00A3: stelem.ref
  IL_00A4: dup
  IL_00A5: ldc.i4.8
  IL_00A6: ldstr 0x7002D88A  // "Avalonia.Input.TextInput"
  IL_00AB: ldstr 0x7002D73E  // "Avalonia.Base"
  IL_00B0: call 0x06001C29  // NamespaceInfo:/Views/PassivePickerWindow.axaml::CreateNamespaceInfo
  IL_00B5: stelem.ref
  IL_00B6: dup
  IL_00B7: ldc.i4.s 9
  IL_00B9: ldstr 0x7002D8BC  // "Avalonia.Layout"
  IL_00BE: ldstr 0x7002D73E  // "Avalonia.Base"
  IL_00C3: call 0x06001C29  // NamespaceInfo:/Views/PassivePickerWindow.axaml::CreateNamespaceInfo
  IL_00C8: stelem.ref
  IL_00C9: dup
  IL_00CA: ldc.i4.s 10
  IL_00CC: ldstr 0x7002D8DC  // "Avalonia.LogicalTree"
  IL_00D1: ldstr 0x7002D73E  // "Avalonia.Base"
  IL_00D6: call 0x06001C29  // NamespaceInfo:/Views/PassivePickerWindow.axaml::CreateNamespaceInfo
  IL_00DB: stelem.ref
  IL_00DC: dup
  IL_00DD: ldc.i4.s 11
  IL_00DF: ldstr 0x7002D906  // "Avalonia.Media"
  IL_00E4: ldstr 0x7002D73E  // "Avalonia.Base"
  IL_00E9: call 0x06001C29  // NamespaceInfo:/Views/PassivePickerWindow.axaml::CreateNamespaceInfo
  IL_00EE: stelem.ref
  IL_00EF: dup
  IL_00F0: ldc.i4.s 12
  IL_00F2: ldstr 0x7002D924  // "Avalonia.Media.Imaging"
  IL_00F7: ldstr 0x7002D73E  // "Avalonia.Base"
  IL_00FC: call 0x06001C29  // NamespaceInfo:/Views/PassivePickerWindow.axaml::CreateNamespaceInfo
  IL_0101: stelem.ref
  IL_0102: dup
  IL_0103: ldc.i4.s 13
  IL_0105: ldstr 0x7002D952  // "Avalonia.Media.Transformation"
  IL_010A: ldstr 0x7002D73E  // "Avalonia.Base"
  IL_010F: call 0x06001C29  // NamespaceInfo:/Views/PassivePickerWindow.axaml::CreateNamespaceInfo
  IL_0114: stelem.ref
  IL_0115: dup
  IL_0116: ldc.i4.s 14
  IL_0118: ldstr 0x7002D98E  // "Avalonia.Styling"
  IL_011D: ldstr 0x7002D73E  // "Avalonia.Base"
  IL_0122: call 0x06001C29  // NamespaceInfo:/Views/PassivePickerWindow.axaml::CreateNamespaceInfo
  IL_0127: stelem.ref
  IL_0128: dup
  IL_0129: ldc.i4.s 15
  IL_012B: ldstr 0x7002D72C  // "Avalonia"
  IL_0130: ldstr 0x7002D7B6  // "Avalonia.Controls"
  IL_0135: call 0x06001C29  // NamespaceInfo:/Views/PassivePickerWindow.axaml::CreateNamespaceInfo
  IL_013A: stelem.ref
  IL_013B: dup
  IL_013C: ldc.i4.s 16
  IL_013E: ldstr 0x7002D9B0  // "Avalonia.Automation"
  IL_0143: ldstr 0x7002D7B6  // "Avalonia.Controls"
  IL_0148: call 0x06001C29  // NamespaceInfo:/Views/PassivePickerWindow.axaml::CreateNamespaceInfo
  IL_014D: stelem.ref
  IL_014E: dup
  IL_014F: ldc.i4.s 17
  IL_0151: ldstr 0x7002D7B6  // "Avalonia.Controls"
  IL_0156: ldstr 0x7002D7B6  // "Avalonia.Controls"
  IL_015B: call 0x06001C29  // NamespaceInfo:/Views/PassivePickerWindow.axaml::CreateNamespaceInfo
  IL_0160: stelem.ref
  IL_0161: dup
  IL_0162: ldc.i4.s 18
  IL_0164: ldstr 0x7002D9D8  // "Avalonia.Controls.Embedding"
  IL_0169: ldstr 0x7002D7B6  // "Avalonia.Controls"
  IL_016E: call 0x06001C29  // NamespaceInfo:/Views/PassivePickerWindow.axaml::CreateNamespaceInfo
  IL_0173: stelem.ref
  IL_0174: dup
  IL_0175: ldc.i4.s 19
  IL_0177: ldstr 0x7002DA10  // "Avalonia.Controls.Presenters"
  IL_017C: ldstr 0x7002D7B6  // "Avalonia.Controls"
  IL_0181: call 0x06001C29  // NamespaceInfo:/Views/PassivePickerWindow.axaml::CreateNamespaceInfo
  IL_0186: stelem.ref
  IL_0187: dup
  IL_0188: ldc.i4.s 20
  IL_018A: ldstr 0x7002DA4A  // "Avalonia.Controls.Primitives"
  IL_018F: ldstr 0x7002D7B6  // "Avalonia.Controls"
  IL_0194: call 0x06001C29  // NamespaceInfo:/Views/PassivePickerWindow.axaml::CreateNamespaceInfo
  IL_0199: stelem.ref
  IL_019A: dup
  IL_019B: ldc.i4.s 21
  IL_019D: ldstr 0x7002DA84  // "Avalonia.Controls.Shapes"
  IL_01A2: ldstr 0x7002D7B6  // "Avalonia.Controls"
  IL_01A7: call 0x06001C29  // NamespaceInfo:/Views/PassivePickerWindow.axaml::CreateNamespaceInfo
  IL_01AC: stelem.ref
  IL_01AD: dup
  IL_01AE: ldc.i4.s 22
  IL_01B0: ldstr 0x7002DAB6  // "Avalonia.Controls.Templates"
  IL_01B5: ldstr 0x7002D7B6  // "Avalonia.Controls"
  IL_01BA: call 0x06001C29  // NamespaceInfo:/Views/PassivePickerWindow.axaml::CreateNamespaceInfo
  IL_01BF: stelem.ref
  IL_01C0: dup
  IL_01C1: ldc.i4.s 23
  IL_01C3: ldstr 0x7002DAEE  // "Avalonia.Controls.Notifications"
  IL_01C8: ldstr 0x7002D7B6  // "Avalonia.Controls"
  IL_01CD: call 0x06001C29  // NamespaceInfo:/Views/PassivePickerWindow.axaml::CreateNamespaceInfo
  IL_01D2: stelem.ref
  IL_01D3: dup
  IL_01D4: ldc.i4.s 24
  IL_01D6: ldstr 0x7002DB2E  // "Avalonia.Controls.Chrome"
  IL_01DB: ldstr 0x7002D7B6  // "Avalonia.Controls"
  IL_01E0: call 0x06001C29  // NamespaceInfo:/Views/PassivePickerWindow.axaml::CreateNamespaceInfo
  IL_01E5: stelem.ref
  IL_01E6: dup
  IL_01E7: ldc.i4.s 25
  IL_01E9: ldstr 0x7002DB60  // "Avalonia.Controls.Documents"
  IL_01EE: ldstr 0x7002D7B6  // "Avalonia.Controls"
  IL_01F3: call 0x06001C29  // NamespaceInfo:/Views/PassivePickerWindow.axaml::CreateNamespaceInfo
  IL_01F8: stelem.ref
  IL_01F9: dup
  IL_01FA: ldc.i4.s 26
  IL_01FC: ldstr 0x7002D7DA  // "Avalonia.Data"
  IL_0201: ldstr 0x7002DB98  // "Avalonia.Markup"
  IL_0206: call 0x06001C29  // NamespaceInfo:/Views/PassivePickerWindow.axaml::CreateNamespaceInfo
  IL_020B: stelem.ref
  IL_020C: dup
  IL_020D: ldc.i4.s 27
  IL_020F: ldstr 0x7002DBB8  // "Avalonia.Markup.Data"
  IL_0214: ldstr 0x7002DB98  // "Avalonia.Markup"
  IL_0219: call 0x06001C29  // NamespaceInfo:/Views/PassivePickerWindow.axaml::CreateNamespaceInfo
  IL_021E: stelem.ref
  IL_021F: dup
  IL_0220: ldc.i4.s 28
  IL_0222: ldstr 0x7002DBE2  // "Avalonia.Markup.Xaml.MarkupExtensions"
  IL_0227: ldstr 0x7002DC2E  // "Avalonia.Markup.Xaml"
  IL_022C: call 0x06001C29  // NamespaceInfo:/Views/PassivePickerWindow.axaml::CreateNamespaceInfo
  IL_0231: stelem.ref
  IL_0232: dup
  IL_0233: ldc.i4.s 29
  IL_0235: ldstr 0x7002DC58  // "Avalonia.Markup.Xaml.Styling"
  IL_023A: ldstr 0x7002DC2E  // "Avalonia.Markup.Xaml"
  IL_023F: call 0x06001C29  // NamespaceInfo:/Views/PassivePickerWindow.axaml::CreateNamespaceInfo
  IL_0244: stelem.ref
  IL_0245: dup
  IL_0246: ldc.i4.s 30
  IL_0248: ldstr 0x7002DC92  // "Avalonia.Markup.Xaml.Templates"
  IL_024D: ldstr 0x7002DC2E  // "Avalonia.Markup.Xaml"
  IL_0252: call 0x06001C29  // NamespaceInfo:/Views/PassivePickerWindow.axaml::CreateNamespaceInfo
  IL_0257: stelem.ref
  IL_0258: dup
  IL_0259: ldc.i4.s 31
  IL_025B: ldstr 0x7002DCD0  // "Avalonia.Themes.Fluent"
  IL_0260: ldstr 0x7002DCD0  // "Avalonia.Themes.Fluent"
  IL_0265: call 0x06001C29  // NamespaceInfo:/Views/PassivePickerWindow.axaml::CreateNamespaceInfo
  IL_026A: stelem.ref
  IL_026B: callvirt 0x0A000DD0  // ::Add
  IL_0270: ldloc.0
  IL_0271: ldstr 0x7000E689  // "x"
  IL_0276: ldc.i4.0
  IL_0277: newarr 0x0100026E  // Avalonia.Markup.Xaml.XamlIl.Runtime.AvaloniaXamlIlXmlNamespaceInfo
  IL_027C: callvirt 0x0A000DD0  // ::Add
  IL_0281: ldloc.0
  IL_0282: ldstr 0x7002DD4E  // "views"
  IL_0287: ldc.i4.1
  IL_0288: newarr 0x0100026E  // Avalonia.Markup.Xaml.XamlIl.Runtime.AvaloniaXamlIlXmlNamespaceInfo
  IL_028D: dup
  IL_028E: ldc.i4.0
  IL_028F: ldstr 0x7002DD0A  // "RuinaModStudio.Views"
  IL_0294: ldnull
  IL_0295: call 0x06001C29  // NamespaceInfo:/Views/PassivePickerWindow.axaml::CreateNamespaceInfo
  IL_029A: stelem.ref
  IL_029B: callvirt 0x0A000DD0  // ::Add
  IL_02A0: ldloc.0
  IL_02A1: ret
.end

.method 0x06001C2B NamespaceInfo:/Views/PassivePickerWindow.axaml::get_XmlNamespaces
.header 0x3013 2 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x0400179C  // NamespaceInfo:/Views/PassivePickerWindow.axaml::_xmlNamespaces
  IL_0006: brtrue IL_0016
  IL_000B: ldarg.0
  IL_000C: call 0x06001C2A  // NamespaceInfo:/Views/PassivePickerWindow.axaml::CreateNamespaces
  IL_0011: stfld 0x0400179C  // NamespaceInfo:/Views/PassivePickerWindow.axaml::_xmlNamespaces
  IL_0016: ldarg.0
  IL_0017: ldfld 0x0400179C  // NamespaceInfo:/Views/PassivePickerWindow.axaml::_xmlNamespaces
  IL_001C: ret
.end

.method 0x06001C2C NamespaceInfo:/Views/PassivePickerWindow.axaml::.ctor
.header 0x3013 1 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x0A000008  // System.Object::.ctor
  IL_0006: ret
.end

.method 0x06001C2D NamespaceInfo:/Views/PassivePickerWindow.axaml::.cctor
.header 0x3013 1 0x0
  IL_0000: newobj 0x06001C2C  // NamespaceInfo:/Views/PassivePickerWindow.axaml::.ctor
  IL_0005: stsfld 0x0400179D  // NamespaceInfo:/Views/PassivePickerWindow.axaml::Singleton
  IL_000A: ret
.end

.method 0x06001C2E NamespaceInfo:/Views/ProjectSearchWindow.axaml::CreateNamespaceInfo
.header 0x3013 3 0x0
  IL_0000: newobj 0x0A000DCC  // Avalonia.Markup.Xaml.XamlIl.Runtime.AvaloniaXamlIlXmlNamespaceInfo::.ctor
  IL_0005: dup
  IL_0006: ldarg.0
  IL_0007: callvirt 0x0A000DCD  // Avalonia.Markup.Xaml.XamlIl.Runtime.AvaloniaXamlIlXmlNamespaceInfo::set_ClrNamespace
  IL_000C: dup
  IL_000D: ldarg.1
  IL_000E: callvirt 0x0A000DCE  // Avalonia.Markup.Xaml.XamlIl.Runtime.AvaloniaXamlIlXmlNamespaceInfo::set_ClrAssemblyName
  IL_0013: ret
.end

.method 0x06001C2F NamespaceInfo:/Views/ProjectSearchWindow.axaml::CreateNamespaces
.header 0x3013 7 0x110005a2
  IL_0000: ldc.i4.3
  IL_0001: newobj 0x0A000DCF  // ::.ctor
  IL_0006: stloc.0
  IL_0007: ldloc.0
  IL_0008: ldstr 0x700012C1  // ""
  IL_000D: ldc.i4.s 32
  IL_000F: newarr 0x0100026E  // Avalonia.Markup.Xaml.XamlIl.Runtime.AvaloniaXamlIlXmlNamespaceInfo
  IL_0014: dup
  IL_0015: ldc.i4.0
  IL_0016: ldstr 0x7002D72C  // "Avalonia"
  IL_001B: ldstr 0x7002D73E  // "Avalonia.Base"
  IL_0020: call 0x06001C2E  // NamespaceInfo:/Views/ProjectSearchWindow.axaml::CreateNamespaceInfo
  IL_0025: stelem.ref
  IL_0026: dup
  IL_0027: ldc.i4.1
  IL_0028: ldstr 0x7002D75A  // "Avalonia.Animation"
  IL_002D: ldstr 0x7002D73E  // "Avalonia.Base"
  IL_0032: call 0x06001C2E  // NamespaceInfo:/Views/ProjectSearchWindow.axaml::CreateNamespaceInfo
  IL_0037: stelem.ref
  IL_0038: dup
  IL_0039: ldc.i4.2
  IL_003A: ldstr 0x7002D780  // "Avalonia.Animation.Easings"
  IL_003F: ldstr 0x7002D73E  // "Avalonia.Base"
  IL_0044: call 0x06001C2E  // NamespaceInfo:/Views/ProjectSearchWindow.axaml::CreateNamespaceInfo
  IL_0049: stelem.ref
  IL_004A: dup
  IL_004B: ldc.i4.3
  IL_004C: ldstr 0x7002D7B6  // "Avalonia.Controls"
  IL_0051: ldstr 0x7002D73E  // "Avalonia.Base"
  IL_0056: call 0x06001C2E  // NamespaceInfo:/Views/ProjectSearchWindow.axaml::CreateNamespaceInfo
  IL_005B: stelem.ref
  IL_005C: dup
  IL_005D: ldc.i4.4
  IL_005E: ldstr 0x7002D7DA  // "Avalonia.Data"
  IL_0063: ldstr 0x7002D73E  // "Avalonia.Base"
  IL_0068: call 0x06001C2E  // NamespaceInfo:/Views/ProjectSearchWindow.axaml::CreateNamespaceInfo
  IL_006D: stelem.ref
  IL_006E: dup
  IL_006F: ldc.i4.5
  IL_0070: ldstr 0x7002D7F6  // "Avalonia.Data.Converters"
  IL_0075: ldstr 0x7002D73E  // "Avalonia.Base"
  IL_007A: call 0x06001C2E  // NamespaceInfo:/Views/ProjectSearchWindow.axaml::CreateNamespaceInfo
  IL_007F: stelem.ref
  IL_0080: dup
  IL_0081: ldc.i4.6
  IL_0082: ldstr 0x7002D828  // "Avalonia.Input"
  IL_0087: ldstr 0x7002D73E  // "Avalonia.Base"
  IL_008C: call 0x06001C2E  // NamespaceInfo:/Views/ProjectSearchWindow.axaml::CreateNamespaceInfo
  IL_0091: stelem.ref
  IL_0092: dup
  IL_0093: ldc.i4.7
  IL_0094: ldstr 0x7002D846  // "Avalonia.Input.GestureRecognizers"
  IL_0099: ldstr 0x7002D73E  // "Avalonia.Base"
  IL_009E: call 0x06001C2E  // NamespaceInfo:/Views/ProjectSearchWindow.axaml::CreateNamespaceInfo
  IL_00A3: stelem.ref
  IL_00A4: dup
  IL_00A5: ldc.i4.8
  IL_00A6: ldstr 0x7002D88A  // "Avalonia.Input.TextInput"
  IL_00AB: ldstr 0x7002D73E  // "Avalonia.Base"
  IL_00B0: call 0x06001C2E  // NamespaceInfo:/Views/ProjectSearchWindow.axaml::CreateNamespaceInfo
  IL_00B5: stelem.ref
  IL_00B6: dup
  IL_00B7: ldc.i4.s 9
  IL_00B9: ldstr 0x7002D8BC  // "Avalonia.Layout"
  IL_00BE: ldstr 0x7002D73E  // "Avalonia.Base"
  IL_00C3: call 0x06001C2E  // NamespaceInfo:/Views/ProjectSearchWindow.axaml::CreateNamespaceInfo
  IL_00C8: stelem.ref
  IL_00C9: dup
  IL_00CA: ldc.i4.s 10
  IL_00CC: ldstr 0x7002D8DC  // "Avalonia.LogicalTree"
  IL_00D1: ldstr 0x7002D73E  // "Avalonia.Base"
  IL_00D6: call 0x06001C2E  // NamespaceInfo:/Views/ProjectSearchWindow.axaml::CreateNamespaceInfo
  IL_00DB: stelem.ref
  IL_00DC: dup
  IL_00DD: ldc.i4.s 11
  IL_00DF: ldstr 0x7002D906  // "Avalonia.Media"
  IL_00E4: ldstr 0x7002D73E  // "Avalonia.Base"
  IL_00E9: call 0x06001C2E  // NamespaceInfo:/Views/ProjectSearchWindow.axaml::CreateNamespaceInfo
  IL_00EE: stelem.ref
  IL_00EF: dup
  IL_00F0: ldc.i4.s 12
  IL_00F2: ldstr 0x7002D924  // "Avalonia.Media.Imaging"
  IL_00F7: ldstr 0x7002D73E  // "Avalonia.Base"
  IL_00FC: call 0x06001C2E  // NamespaceInfo:/Views/ProjectSearchWindow.axaml::CreateNamespaceInfo
  IL_0101: stelem.ref
  IL_0102: dup
  IL_0103: ldc.i4.s 13
  IL_0105: ldstr 0x7002D952  // "Avalonia.Media.Transformation"
  IL_010A: ldstr 0x7002D73E  // "Avalonia.Base"
  IL_010F: call 0x06001C2E  // NamespaceInfo:/Views/ProjectSearchWindow.axaml::CreateNamespaceInfo
  IL_0114: stelem.ref
  IL_0115: dup
  IL_0116: ldc.i4.s 14
  IL_0118: ldstr 0x7002D98E  // "Avalonia.Styling"
  IL_011D: ldstr 0x7002D73E  // "Avalonia.Base"
  IL_0122: call 0x06001C2E  // NamespaceInfo:/Views/ProjectSearchWindow.axaml::CreateNamespaceInfo
  IL_0127: stelem.ref
  IL_0128: dup
  IL_0129: ldc.i4.s 15
  IL_012B: ldstr 0x7002D72C  // "Avalonia"
  IL_0130: ldstr 0x7002D7B6  // "Avalonia.Controls"
  IL_0135: call 0x06001C2E  // NamespaceInfo:/Views/ProjectSearchWindow.axaml::CreateNamespaceInfo
  IL_013A: stelem.ref
  IL_013B: dup
  IL_013C: ldc.i4.s 16
  IL_013E: ldstr 0x7002D9B0  // "Avalonia.Automation"
  IL_0143: ldstr 0x7002D7B6  // "Avalonia.Controls"
  IL_0148: call 0x06001C2E  // NamespaceInfo:/Views/ProjectSearchWindow.axaml::CreateNamespaceInfo
  IL_014D: stelem.ref
  IL_014E: dup
  IL_014F: ldc.i4.s 17
  IL_0151: ldstr 0x7002D7B6  // "Avalonia.Controls"
  IL_0156: ldstr 0x7002D7B6  // "Avalonia.Controls"
  IL_015B: call 0x06001C2E  // NamespaceInfo:/Views/ProjectSearchWindow.axaml::CreateNamespaceInfo
  IL_0160: stelem.ref
  IL_0161: dup
  IL_0162: ldc.i4.s 18
  IL_0164: ldstr 0x7002D9D8  // "Avalonia.Controls.Embedding"
  IL_0169: ldstr 0x7002D7B6  // "Avalonia.Controls"
  IL_016E: call 0x06001C2E  // NamespaceInfo:/Views/ProjectSearchWindow.axaml::CreateNamespaceInfo
  IL_0173: stelem.ref
  IL_0174: dup
  IL_0175: ldc.i4.s 19
  IL_0177: ldstr 0x7002DA10  // "Avalonia.Controls.Presenters"
  IL_017C: ldstr 0x7002D7B6  // "Avalonia.Controls"
  IL_0181: call 0x06001C2E  // NamespaceInfo:/Views/ProjectSearchWindow.axaml::CreateNamespaceInfo
  IL_0186: stelem.ref
  IL_0187: dup
  IL_0188: ldc.i4.s 20
  IL_018A: ldstr 0x7002DA4A  // "Avalonia.Controls.Primitives"
  IL_018F: ldstr 0x7002D7B6  // "Avalonia.Controls"
  IL_0194: call 0x06001C2E  // NamespaceInfo:/Views/ProjectSearchWindow.axaml::CreateNamespaceInfo
  IL_0199: stelem.ref
  IL_019A: dup
  IL_019B: ldc.i4.s 21
  IL_019D: ldstr 0x7002DA84  // "Avalonia.Controls.Shapes"
  IL_01A2: ldstr 0x7002D7B6  // "Avalonia.Controls"
  IL_01A7: call 0x06001C2E  // NamespaceInfo:/Views/ProjectSearchWindow.axaml::CreateNamespaceInfo
  IL_01AC: stelem.ref
  IL_01AD: dup
  IL_01AE: ldc.i4.s 22
  IL_01B0: ldstr 0x7002DAB6  // "Avalonia.Controls.Templates"
  IL_01B5: ldstr 0x7002D7B6  // "Avalonia.Controls"
  IL_01BA: call 0x06001C2E  // NamespaceInfo:/Views/ProjectSearchWindow.axaml::CreateNamespaceInfo
  IL_01BF: stelem.ref
  IL_01C0: dup
  IL_01C1: ldc.i4.s 23
  IL_01C3: ldstr 0x7002DAEE  // "Avalonia.Controls.Notifications"
  IL_01C8: ldstr 0x7002D7B6  // "Avalonia.Controls"
  IL_01CD: call 0x06001C2E  // NamespaceInfo:/Views/ProjectSearchWindow.axaml::CreateNamespaceInfo
  IL_01D2: stelem.ref
  IL_01D3: dup
  IL_01D4: ldc.i4.s 24
  IL_01D6: ldstr 0x7002DB2E  // "Avalonia.Controls.Chrome"
  IL_01DB: ldstr 0x7002D7B6  // "Avalonia.Controls"
  IL_01E0: call 0x06001C2E  // NamespaceInfo:/Views/ProjectSearchWindow.axaml::CreateNamespaceInfo
  IL_01E5: stelem.ref
  IL_01E6: dup
  IL_01E7: ldc.i4.s 25
  IL_01E9: ldstr 0x7002DB60  // "Avalonia.Controls.Documents"
  IL_01EE: ldstr 0x7002D7B6  // "Avalonia.Controls"
  IL_01F3: call 0x06001C2E  // NamespaceInfo:/Views/ProjectSearchWindow.axaml::CreateNamespaceInfo
  IL_01F8: stelem.ref
  IL_01F9: dup
  IL_01FA: ldc.i4.s 26
  IL_01FC: ldstr 0x7002D7DA  // "Avalonia.Data"
  IL_0201: ldstr 0x7002DB98  // "Avalonia.Markup"
  IL_0206: call 0x06001C2E  // NamespaceInfo:/Views/ProjectSearchWindow.axaml::CreateNamespaceInfo
  IL_020B: stelem.ref
  IL_020C: dup
  IL_020D: ldc.i4.s 27
  IL_020F: ldstr 0x7002DBB8  // "Avalonia.Markup.Data"
  IL_0214: ldstr 0x7002DB98  // "Avalonia.Markup"
  IL_0219: call 0x06001C2E  // NamespaceInfo:/Views/ProjectSearchWindow.axaml::CreateNamespaceInfo
  IL_021E: stelem.ref
  IL_021F: dup
  IL_0220: ldc.i4.s 28
  IL_0222: ldstr 0x7002DBE2  // "Avalonia.Markup.Xaml.MarkupExtensions"
  IL_0227: ldstr 0x7002DC2E  // "Avalonia.Markup.Xaml"
  IL_022C: call 0x06001C2E  // NamespaceInfo:/Views/ProjectSearchWindow.axaml::CreateNamespaceInfo
  IL_0231: stelem.ref
  IL_0232: dup
  IL_0233: ldc.i4.s 29
  IL_0235: ldstr 0x7002DC58  // "Avalonia.Markup.Xaml.Styling"
  IL_023A: ldstr 0x7002DC2E  // "Avalonia.Markup.Xaml"
  IL_023F: call 0x06001C2E  // NamespaceInfo:/Views/ProjectSearchWindow.axaml::CreateNamespaceInfo
  IL_0244: stelem.ref
  IL_0245: dup
  IL_0246: ldc.i4.s 30
  IL_0248: ldstr 0x7002DC92  // "Avalonia.Markup.Xaml.Templates"
  IL_024D: ldstr 0x7002DC2E  // "Avalonia.Markup.Xaml"
  IL_0252: call 0x06001C2E  // NamespaceInfo:/Views/ProjectSearchWindow.axaml::CreateNamespaceInfo
  IL_0257: stelem.ref
  IL_0258: dup
  IL_0259: ldc.i4.s 31
  IL_025B: ldstr 0x7002DCD0  // "Avalonia.Themes.Fluent"
  IL_0260: ldstr 0x7002DCD0  // "Avalonia.Themes.Fluent"
  IL_0265: call 0x06001C2E  // NamespaceInfo:/Views/ProjectSearchWindow.axaml::CreateNamespaceInfo
  IL_026A: stelem.ref
  IL_026B: callvirt 0x0A000DD0  // ::Add
  IL_0270: ldloc.0
  IL_0271: ldstr 0x7000E689  // "x"
  IL_0276: ldc.i4.0
  IL_0277: newarr 0x0100026E  // Avalonia.Markup.Xaml.XamlIl.Runtime.AvaloniaXamlIlXmlNamespaceInfo
  IL_027C: callvirt 0x0A000DD0  // ::Add
  IL_0281: ldloc.0
  IL_0282: ldstr 0x7002DD5A  // "services"
  IL_0287: ldc.i4.1
  IL_0288: newarr 0x0100026E  // Avalonia.Markup.Xaml.XamlIl.Runtime.AvaloniaXamlIlXmlNamespaceInfo
  IL_028D: dup
  IL_028E: ldc.i4.0
  IL_028F: ldstr 0x7002DD6C  // "RuinaModStudio.Services"
  IL_0294: ldnull
  IL_0295: call 0x06001C2E  // NamespaceInfo:/Views/ProjectSearchWindow.axaml::CreateNamespaceInfo
  IL_029A: stelem.ref
  IL_029B: callvirt 0x0A000DD0  // ::Add
  IL_02A0: ldloc.0
  IL_02A1: ret
.end

.method 0x06001C30 NamespaceInfo:/Views/ProjectSearchWindow.axaml::get_XmlNamespaces
.header 0x3013 2 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x0400179E  // NamespaceInfo:/Views/ProjectSearchWindow.axaml::_xmlNamespaces
  IL_0006: brtrue IL_0016
  IL_000B: ldarg.0
  IL_000C: call 0x06001C2F  // NamespaceInfo:/Views/ProjectSearchWindow.axaml::CreateNamespaces
  IL_0011: stfld 0x0400179E  // NamespaceInfo:/Views/ProjectSearchWindow.axaml::_xmlNamespaces
  IL_0016: ldarg.0
  IL_0017: ldfld 0x0400179E  // NamespaceInfo:/Views/ProjectSearchWindow.axaml::_xmlNamespaces
  IL_001C: ret
.end

.method 0x06001C31 NamespaceInfo:/Views/ProjectSearchWindow.axaml::.ctor
.header 0x3013 1 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x0A000008  // System.Object::.ctor
  IL_0006: ret
.end

.method 0x06001C32 NamespaceInfo:/Views/ProjectSearchWindow.axaml::.cctor
.header 0x3013 1 0x0
  IL_0000: newobj 0x06001C31  // NamespaceInfo:/Views/ProjectSearchWindow.axaml::.ctor
  IL_0005: stsfld 0x0400179F  // NamespaceInfo:/Views/ProjectSearchWindow.axaml::Singleton
  IL_000A: ret
.end

.method 0x06001C33 NamespaceInfo:/Views/PromptWindow.axaml::CreateNamespaceInfo
.header 0x3013 3 0x0
  IL_0000: newobj 0x0A000DCC  // Avalonia.Markup.Xaml.XamlIl.Runtime.AvaloniaXamlIlXmlNamespaceInfo::.ctor
  IL_0005: dup
  IL_0006: ldarg.0
  IL_0007: callvirt 0x0A000DCD  // Avalonia.Markup.Xaml.XamlIl.Runtime.AvaloniaXamlIlXmlNamespaceInfo::set_ClrNamespace
  IL_000C: dup
  IL_000D: ldarg.1
  IL_000E: callvirt 0x0A000DCE  // Avalonia.Markup.Xaml.XamlIl.Runtime.AvaloniaXamlIlXmlNamespaceInfo::set_ClrAssemblyName
  IL_0013: ret
.end

.method 0x06001C34 NamespaceInfo:/Views/PromptWindow.axaml::CreateNamespaces
.header 0x3013 7 0x110005a2
  IL_0000: ldc.i4.2
  IL_0001: newobj 0x0A000DCF  // ::.ctor
  IL_0006: stloc.0
  IL_0007: ldloc.0
  IL_0008: ldstr 0x700012C1  // ""
  IL_000D: ldc.i4.s 32
  IL_000F: newarr 0x0100026E  // Avalonia.Markup.Xaml.XamlIl.Runtime.AvaloniaXamlIlXmlNamespaceInfo
  IL_0014: dup
  IL_0015: ldc.i4.0
  IL_0016: ldstr 0x7002D72C  // "Avalonia"
  IL_001B: ldstr 0x7002D73E  // "Avalonia.Base"
  IL_0020: call 0x06001C33  // NamespaceInfo:/Views/PromptWindow.axaml::CreateNamespaceInfo
  IL_0025: stelem.ref
  IL_0026: dup
  IL_0027: ldc.i4.1
  IL_0028: ldstr 0x7002D75A  // "Avalonia.Animation"
  IL_002D: ldstr 0x7002D73E  // "Avalonia.Base"
  IL_0032: call 0x06001C33  // NamespaceInfo:/Views/PromptWindow.axaml::CreateNamespaceInfo
  IL_0037: stelem.ref
  IL_0038: dup
  IL_0039: ldc.i4.2
  IL_003A: ldstr 0x7002D780  // "Avalonia.Animation.Easings"
  IL_003F: ldstr 0x7002D73E  // "Avalonia.Base"
  IL_0044: call 0x06001C33  // NamespaceInfo:/Views/PromptWindow.axaml::CreateNamespaceInfo
  IL_0049: stelem.ref
  IL_004A: dup
  IL_004B: ldc.i4.3
  IL_004C: ldstr 0x7002D7B6  // "Avalonia.Controls"
  IL_0051: ldstr 0x7002D73E  // "Avalonia.Base"
  IL_0056: call 0x06001C33  // NamespaceInfo:/Views/PromptWindow.axaml::CreateNamespaceInfo
  IL_005B: stelem.ref
  IL_005C: dup
  IL_005D: ldc.i4.4
  IL_005E: ldstr 0x7002D7DA  // "Avalonia.Data"
  IL_0063: ldstr 0x7002D73E  // "Avalonia.Base"
  IL_0068: call 0x06001C33  // NamespaceInfo:/Views/PromptWindow.axaml::CreateNamespaceInfo
  IL_006D: stelem.ref
  IL_006E: dup
  IL_006F: ldc.i4.5
  IL_0070: ldstr 0x7002D7F6  // "Avalonia.Data.Converters"
  IL_0075: ldstr 0x7002D73E  // "Avalonia.Base"
  IL_007A: call 0x06001C33  // NamespaceInfo:/Views/PromptWindow.axaml::CreateNamespaceInfo
  IL_007F: stelem.ref
  IL_0080: dup
  IL_0081: ldc.i4.6
  IL_0082: ldstr 0x7002D828  // "Avalonia.Input"
  IL_0087: ldstr 0x7002D73E  // "Avalonia.Base"
  IL_008C: call 0x06001C33  // NamespaceInfo:/Views/PromptWindow.axaml::CreateNamespaceInfo
  IL_0091: stelem.ref
  IL_0092: dup
  IL_0093: ldc.i4.7
  IL_0094: ldstr 0x7002D846  // "Avalonia.Input.GestureRecognizers"
  IL_0099: ldstr 0x7002D73E  // "Avalonia.Base"
  IL_009E: call 0x06001C33  // NamespaceInfo:/Views/PromptWindow.axaml::CreateNamespaceInfo
  IL_00A3: stelem.ref
  IL_00A4: dup
  IL_00A5: ldc.i4.8
  IL_00A6: ldstr 0x7002D88A  // "Avalonia.Input.TextInput"
  IL_00AB: ldstr 0x7002D73E  // "Avalonia.Base"
  IL_00B0: call 0x06001C33  // NamespaceInfo:/Views/PromptWindow.axaml::CreateNamespaceInfo
  IL_00B5: stelem.ref
  IL_00B6: dup
  IL_00B7: ldc.i4.s 9
  IL_00B9: ldstr 0x7002D8BC  // "Avalonia.Layout"
  IL_00BE: ldstr 0x7002D73E  // "Avalonia.Base"
  IL_00C3: call 0x06001C33  // NamespaceInfo:/Views/PromptWindow.axaml::CreateNamespaceInfo
  IL_00C8: stelem.ref
  IL_00C9: dup
  IL_00CA: ldc.i4.s 10
  IL_00CC: ldstr 0x7002D8DC  // "Avalonia.LogicalTree"
  IL_00D1: ldstr 0x7002D73E  // "Avalonia.Base"
  IL_00D6: call 0x06001C33  // NamespaceInfo:/Views/PromptWindow.axaml::CreateNamespaceInfo
  IL_00DB: stelem.ref
  IL_00DC: dup
  IL_00DD: ldc.i4.s 11
  IL_00DF: ldstr 0x7002D906  // "Avalonia.Media"
  IL_00E4: ldstr 0x7002D73E  // "Avalonia.Base"
  IL_00E9: call 0x06001C33  // NamespaceInfo:/Views/PromptWindow.axaml::CreateNamespaceInfo
  IL_00EE: stelem.ref
  IL_00EF: dup
  IL_00F0: ldc.i4.s 12
  IL_00F2: ldstr 0x7002D924  // "Avalonia.Media.Imaging"
  IL_00F7: ldstr 0x7002D73E  // "Avalonia.Base"
  IL_00FC: call 0x06001C33  // NamespaceInfo:/Views/PromptWindow.axaml::CreateNamespaceInfo
  IL_0101: stelem.ref
  IL_0102: dup
  IL_0103: ldc.i4.s 13
  IL_0105: ldstr 0x7002D952  // "Avalonia.Media.Transformation"
  IL_010A: ldstr 0x7002D73E  // "Avalonia.Base"
  IL_010F: call 0x06001C33  // NamespaceInfo:/Views/PromptWindow.axaml::CreateNamespaceInfo
  IL_0114: stelem.ref
  IL_0115: dup
  IL_0116: ldc.i4.s 14
  IL_0118: ldstr 0x7002D98E  // "Avalonia.Styling"
  IL_011D: ldstr 0x7002D73E  // "Avalonia.Base"
  IL_0122: call 0x06001C33  // NamespaceInfo:/Views/PromptWindow.axaml::CreateNamespaceInfo
  IL_0127: stelem.ref
  IL_0128: dup
  IL_0129: ldc.i4.s 15
  IL_012B: ldstr 0x7002D72C  // "Avalonia"
  IL_0130: ldstr 0x7002D7B6  // "Avalonia.Controls"
  IL_0135: call 0x06001C33  // NamespaceInfo:/Views/PromptWindow.axaml::CreateNamespaceInfo
  IL_013A: stelem.ref
  IL_013B: dup
  IL_013C: ldc.i4.s 16
  IL_013E: ldstr 0x7002D9B0  // "Avalonia.Automation"
  IL_0143: ldstr 0x7002D7B6  // "Avalonia.Controls"
  IL_0148: call 0x06001C33  // NamespaceInfo:/Views/PromptWindow.axaml::CreateNamespaceInfo
  IL_014D: stelem.ref
  IL_014E: dup
  IL_014F: ldc.i4.s 17
  IL_0151: ldstr 0x7002D7B6  // "Avalonia.Controls"
  IL_0156: ldstr 0x7002D7B6  // "Avalonia.Controls"
  IL_015B: call 0x06001C33  // NamespaceInfo:/Views/PromptWindow.axaml::CreateNamespaceInfo
  IL_0160: stelem.ref
  IL_0161: dup
  IL_0162: ldc.i4.s 18
  IL_0164: ldstr 0x7002D9D8  // "Avalonia.Controls.Embedding"
  IL_0169: ldstr 0x7002D7B6  // "Avalonia.Controls"
  IL_016E: call 0x06001C33  // NamespaceInfo:/Views/PromptWindow.axaml::CreateNamespaceInfo
  IL_0173: stelem.ref
  IL_0174: dup
  IL_0175: ldc.i4.s 19
  IL_0177: ldstr 0x7002DA10  // "Avalonia.Controls.Presenters"
  IL_017C: ldstr 0x7002D7B6  // "Avalonia.Controls"
  IL_0181: call 0x06001C33  // NamespaceInfo:/Views/PromptWindow.axaml::CreateNamespaceInfo
  IL_0186: stelem.ref
  IL_0187: dup
  IL_0188: ldc.i4.s 20
  IL_018A: ldstr 0x7002DA4A  // "Avalonia.Controls.Primitives"
  IL_018F: ldstr 0x7002D7B6  // "Avalonia.Controls"
  IL_0194: call 0x06001C33  // NamespaceInfo:/Views/PromptWindow.axaml::CreateNamespaceInfo
  IL_0199: stelem.ref
  IL_019A: dup
  IL_019B: ldc.i4.s 21
  IL_019D: ldstr 0x7002DA84  // "Avalonia.Controls.Shapes"
  IL_01A2: ldstr 0x7002D7B6  // "Avalonia.Controls"
  IL_01A7: call 0x06001C33  // NamespaceInfo:/Views/PromptWindow.axaml::CreateNamespaceInfo
  IL_01AC: stelem.ref
  IL_01AD: dup
  IL_01AE: ldc.i4.s 22
  IL_01B0: ldstr 0x7002DAB6  // "Avalonia.Controls.Templates"
  IL_01B5: ldstr 0x7002D7B6  // "Avalonia.Controls"
  IL_01BA: call 0x06001C33  // NamespaceInfo:/Views/PromptWindow.axaml::CreateNamespaceInfo
  IL_01BF: stelem.ref
  IL_01C0: dup
  IL_01C1: ldc.i4.s 23
  IL_01C3: ldstr 0x7002DAEE  // "Avalonia.Controls.Notifications"
  IL_01C8: ldstr 0x7002D7B6  // "Avalonia.Controls"
  IL_01CD: call 0x06001C33  // NamespaceInfo:/Views/PromptWindow.axaml::CreateNamespaceInfo
  IL_01D2: stelem.ref
  IL_01D3: dup
  IL_01D4: ldc.i4.s 24
  IL_01D6: ldstr 0x7002DB2E  // "Avalonia.Controls.Chrome"
  IL_01DB: ldstr 0x7002D7B6  // "Avalonia.Controls"
  IL_01E0: call 0x06001C33  // NamespaceInfo:/Views/PromptWindow.axaml::CreateNamespaceInfo
  IL_01E5: stelem.ref
  IL_01E6: dup
  IL_01E7: ldc.i4.s 25
  IL_01E9: ldstr 0x7002DB60  // "Avalonia.Controls.Documents"
  IL_01EE: ldstr 0x7002D7B6  // "Avalonia.Controls"
  IL_01F3: call 0x06001C33  // NamespaceInfo:/Views/PromptWindow.axaml::CreateNamespaceInfo
  IL_01F8: stelem.ref
  IL_01F9: dup
  IL_01FA: ldc.i4.s 26
  IL_01FC: ldstr 0x7002D7DA  // "Avalonia.Data"
  IL_0201: ldstr 0x7002DB98  // "Avalonia.Markup"
  IL_0206: call 0x06001C33  // NamespaceInfo:/Views/PromptWindow.axaml::CreateNamespaceInfo
  IL_020B: stelem.ref
  IL_020C: dup
  IL_020D: ldc.i4.s 27
  IL_020F: ldstr 0x7002DBB8  // "Avalonia.Markup.Data"
  IL_0214: ldstr 0x7002DB98  // "Avalonia.Markup"
  IL_0219: call 0x06001C33  // NamespaceInfo:/Views/PromptWindow.axaml::CreateNamespaceInfo
  IL_021E: stelem.ref
  IL_021F: dup
  IL_0220: ldc.i4.s 28
  IL_0222: ldstr 0x7002DBE2  // "Avalonia.Markup.Xaml.MarkupExtensions"
  IL_0227: ldstr 0x7002DC2E  // "Avalonia.Markup.Xaml"
  IL_022C: call 0x06001C33  // NamespaceInfo:/Views/PromptWindow.axaml::CreateNamespaceInfo
  IL_0231: stelem.ref
  IL_0232: dup
  IL_0233: ldc.i4.s 29
  IL_0235: ldstr 0x7002DC58  // "Avalonia.Markup.Xaml.Styling"
  IL_023A: ldstr 0x7002DC2E  // "Avalonia.Markup.Xaml"
  IL_023F: call 0x06001C33  // NamespaceInfo:/Views/PromptWindow.axaml::CreateNamespaceInfo
  IL_0244: stelem.ref
  IL_0245: dup
  IL_0246: ldc.i4.s 30
  IL_0248: ldstr 0x7002DC92  // "Avalonia.Markup.Xaml.Templates"
  IL_024D: ldstr 0x7002DC2E  // "Avalonia.Markup.Xaml"
  IL_0252: call 0x06001C33  // NamespaceInfo:/Views/PromptWindow.axaml::CreateNamespaceInfo
  IL_0257: stelem.ref
  IL_0258: dup
  IL_0259: ldc.i4.s 31
  IL_025B: ldstr 0x7002DCD0  // "Avalonia.Themes.Fluent"
  IL_0260: ldstr 0x7002DCD0  // "Avalonia.Themes.Fluent"
  IL_0265: call 0x06001C33  // NamespaceInfo:/Views/PromptWindow.axaml::CreateNamespaceInfo
  IL_026A: stelem.ref
  IL_026B: callvirt 0x0A000DD0  // ::Add
  IL_0270: ldloc.0
  IL_0271: ldstr 0x7000E689  // "x"
  IL_0276: ldc.i4.0
  IL_0277: newarr 0x0100026E  // Avalonia.Markup.Xaml.XamlIl.Runtime.AvaloniaXamlIlXmlNamespaceInfo
  IL_027C: callvirt 0x0A000DD0  // ::Add
  IL_0281: ldloc.0
  IL_0282: ret
.end

.method 0x06001C35 NamespaceInfo:/Views/PromptWindow.axaml::get_XmlNamespaces
.header 0x3013 2 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x040017A0  // NamespaceInfo:/Views/PromptWindow.axaml::_xmlNamespaces
  IL_0006: brtrue IL_0016
  IL_000B: ldarg.0
  IL_000C: call 0x06001C34  // NamespaceInfo:/Views/PromptWindow.axaml::CreateNamespaces
  IL_0011: stfld 0x040017A0  // NamespaceInfo:/Views/PromptWindow.axaml::_xmlNamespaces
  IL_0016: ldarg.0
  IL_0017: ldfld 0x040017A0  // NamespaceInfo:/Views/PromptWindow.axaml::_xmlNamespaces
  IL_001C: ret
.end

.method 0x06001C36 NamespaceInfo:/Views/PromptWindow.axaml::.ctor
.header 0x3013 1 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x0A000008  // System.Object::.ctor
  IL_0006: ret
.end

.method 0x06001C37 NamespaceInfo:/Views/PromptWindow.axaml::.cctor
.header 0x3013 1 0x0
  IL_0000: newobj 0x06001C36  // NamespaceInfo:/Views/PromptWindow.axaml::.ctor
  IL_0005: stsfld 0x040017A1  // NamespaceInfo:/Views/PromptWindow.axaml::Singleton
  IL_000A: ret
.end

.method 0x06001C38 NamespaceInfo:/Views/QuickJumpWindow.axaml::CreateNamespaceInfo
.header 0x3013 3 0x0
  IL_0000: newobj 0x0A000DCC  // Avalonia.Markup.Xaml.XamlIl.Runtime.AvaloniaXamlIlXmlNamespaceInfo::.ctor
  IL_0005: dup
  IL_0006: ldarg.0
  IL_0007: callvirt 0x0A000DCD  // Avalonia.Markup.Xaml.XamlIl.Runtime.AvaloniaXamlIlXmlNamespaceInfo::set_ClrNamespace
  IL_000C: dup
  IL_000D: ldarg.1
  IL_000E: callvirt 0x0A000DCE  // Avalonia.Markup.Xaml.XamlIl.Runtime.AvaloniaXamlIlXmlNamespaceInfo::set_ClrAssemblyName
  IL_0013: ret
.end

.method 0x06001C39 NamespaceInfo:/Views/QuickJumpWindow.axaml::CreateNamespaces
.header 0x3013 7 0x110005a2
  IL_0000: ldc.i4.3
  IL_0001: newobj 0x0A000DCF  // ::.ctor
  IL_0006: stloc.0
  IL_0007: ldloc.0
  IL_0008: ldstr 0x700012C1  // ""
  IL_000D: ldc.i4.s 32
  IL_000F: newarr 0x0100026E  // Avalonia.Markup.Xaml.XamlIl.Runtime.AvaloniaXamlIlXmlNamespaceInfo
  IL_0014: dup
  IL_0015: ldc.i4.0
  IL_0016: ldstr 0x7002D72C  // "Avalonia"
  IL_001B: ldstr 0x7002D73E  // "Avalonia.Base"
  IL_0020: call 0x06001C38  // NamespaceInfo:/Views/QuickJumpWindow.axaml::CreateNamespaceInfo
  IL_0025: stelem.ref
  IL_0026: dup
  IL_0027: ldc.i4.1
  IL_0028: ldstr 0x7002D75A  // "Avalonia.Animation"
  IL_002D: ldstr 0x7002D73E  // "Avalonia.Base"
  IL_0032: call 0x06001C38  // NamespaceInfo:/Views/QuickJumpWindow.axaml::CreateNamespaceInfo
  IL_0037: stelem.ref
  IL_0038: dup
  IL_0039: ldc.i4.2
  IL_003A: ldstr 0x7002D780  // "Avalonia.Animation.Easings"
  IL_003F: ldstr 0x7002D73E  // "Avalonia.Base"
  IL_0044: call 0x06001C38  // NamespaceInfo:/Views/QuickJumpWindow.axaml::CreateNamespaceInfo
  IL_0049: stelem.ref
  IL_004A: dup
  IL_004B: ldc.i4.3
  IL_004C: ldstr 0x7002D7B6  // "Avalonia.Controls"
  IL_0051: ldstr 0x7002D73E  // "Avalonia.Base"
  IL_0056: call 0x06001C38  // NamespaceInfo:/Views/QuickJumpWindow.axaml::CreateNamespaceInfo
  IL_005B: stelem.ref
  IL_005C: dup
  IL_005D: ldc.i4.4
  IL_005E: ldstr 0x7002D7DA  // "Avalonia.Data"
  IL_0063: ldstr 0x7002D73E  // "Avalonia.Base"
  IL_0068: call 0x06001C38  // NamespaceInfo:/Views/QuickJumpWindow.axaml::CreateNamespaceInfo
  IL_006D: stelem.ref
  IL_006E: dup
  IL_006F: ldc.i4.5
  IL_0070: ldstr 0x7002D7F6  // "Avalonia.Data.Converters"
  IL_0075: ldstr 0x7002D73E  // "Avalonia.Base"
  IL_007A: call 0x06001C38  // NamespaceInfo:/Views/QuickJumpWindow.axaml::CreateNamespaceInfo
  IL_007F: stelem.ref
  IL_0080: dup
  IL_0081: ldc.i4.6
  IL_0082: ldstr 0x7002D828  // "Avalonia.Input"
  IL_0087: ldstr 0x7002D73E  // "Avalonia.Base"
  IL_008C: call 0x06001C38  // NamespaceInfo:/Views/QuickJumpWindow.axaml::CreateNamespaceInfo
  IL_0091: stelem.ref
  IL_0092: dup
  IL_0093: ldc.i4.7
  IL_0094: ldstr 0x7002D846  // "Avalonia.Input.GestureRecognizers"
  IL_0099: ldstr 0x7002D73E  // "Avalonia.Base"
  IL_009E: call 0x06001C38  // NamespaceInfo:/Views/QuickJumpWindow.axaml::CreateNamespaceInfo
  IL_00A3: stelem.ref
  IL_00A4: dup
  IL_00A5: ldc.i4.8
  IL_00A6: ldstr 0x7002D88A  // "Avalonia.Input.TextInput"
  IL_00AB: ldstr 0x7002D73E  // "Avalonia.Base"
  IL_00B0: call 0x06001C38  // NamespaceInfo:/Views/QuickJumpWindow.axaml::CreateNamespaceInfo
  IL_00B5: stelem.ref
  IL_00B6: dup
  IL_00B7: ldc.i4.s 9
  IL_00B9: ldstr 0x7002D8BC  // "Avalonia.Layout"
  IL_00BE: ldstr 0x7002D73E  // "Avalonia.Base"
  IL_00C3: call 0x06001C38  // NamespaceInfo:/Views/QuickJumpWindow.axaml::CreateNamespaceInfo
  IL_00C8: stelem.ref
  IL_00C9: dup
  IL_00CA: ldc.i4.s 10
  IL_00CC: ldstr 0x7002D8DC  // "Avalonia.LogicalTree"
  IL_00D1: ldstr 0x7002D73E  // "Avalonia.Base"
  IL_00D6: call 0x06001C38  // NamespaceInfo:/Views/QuickJumpWindow.axaml::CreateNamespaceInfo
  IL_00DB: stelem.ref
  IL_00DC: dup
  IL_00DD: ldc.i4.s 11
  IL_00DF: ldstr 0x7002D906  // "Avalonia.Media"
  IL_00E4: ldstr 0x7002D73E  // "Avalonia.Base"
  IL_00E9: call 0x06001C38  // NamespaceInfo:/Views/QuickJumpWindow.axaml::CreateNamespaceInfo
  IL_00EE: stelem.ref
  IL_00EF: dup
  IL_00F0: ldc.i4.s 12
  IL_00F2: ldstr 0x7002D924  // "Avalonia.Media.Imaging"
  IL_00F7: ldstr 0x7002D73E  // "Avalonia.Base"
  IL_00FC: call 0x06001C38  // NamespaceInfo:/Views/QuickJumpWindow.axaml::CreateNamespaceInfo
  IL_0101: stelem.ref
  IL_0102: dup
  IL_0103: ldc.i4.s 13
  IL_0105: ldstr 0x7002D952  // "Avalonia.Media.Transformation"
  IL_010A: ldstr 0x7002D73E  // "Avalonia.Base"
  IL_010F: call 0x06001C38  // NamespaceInfo:/Views/QuickJumpWindow.axaml::CreateNamespaceInfo
  IL_0114: stelem.ref
  IL_0115: dup
  IL_0116: ldc.i4.s 14
  IL_0118: ldstr 0x7002D98E  // "Avalonia.Styling"
  IL_011D: ldstr 0x7002D73E  // "Avalonia.Base"
  IL_0122: call 0x06001C38  // NamespaceInfo:/Views/QuickJumpWindow.axaml::CreateNamespaceInfo
  IL_0127: stelem.ref
  IL_0128: dup
  IL_0129: ldc.i4.s 15
  IL_012B: ldstr 0x7002D72C  // "Avalonia"
  IL_0130: ldstr 0x7002D7B6  // "Avalonia.Controls"
  IL_0135: call 0x06001C38  // NamespaceInfo:/Views/QuickJumpWindow.axaml::CreateNamespaceInfo
  IL_013A: stelem.ref
  IL_013B: dup
  IL_013C: ldc.i4.s 16
  IL_013E: ldstr 0x7002D9B0  // "Avalonia.Automation"
  IL_0143: ldstr 0x7002D7B6  // "Avalonia.Controls"
  IL_0148: call 0x06001C38  // NamespaceInfo:/Views/QuickJumpWindow.axaml::CreateNamespaceInfo
  IL_014D: stelem.ref
  IL_014E: dup
  IL_014F: ldc.i4.s 17
  IL_0151: ldstr 0x7002D7B6  // "Avalonia.Controls"
  IL_0156: ldstr 0x7002D7B6  // "Avalonia.Controls"
  IL_015B: call 0x06001C38  // NamespaceInfo:/Views/QuickJumpWindow.axaml::CreateNamespaceInfo
  IL_0160: stelem.ref
  IL_0161: dup
  IL_0162: ldc.i4.s 18
  IL_0164: ldstr 0x7002D9D8  // "Avalonia.Controls.Embedding"
  IL_0169: ldstr 0x7002D7B6  // "Avalonia.Controls"
  IL_016E: call 0x06001C38  // NamespaceInfo:/Views/QuickJumpWindow.axaml::CreateNamespaceInfo
  IL_0173: stelem.ref
  IL_0174: dup
  IL_0175: ldc.i4.s 19
  IL_0177: ldstr 0x7002DA10  // "Avalonia.Controls.Presenters"
  IL_017C: ldstr 0x7002D7B6  // "Avalonia.Controls"
  IL_0181: call 0x06001C38  // NamespaceInfo:/Views/QuickJumpWindow.axaml::CreateNamespaceInfo
  IL_0186: stelem.ref
  IL_0187: dup
  IL_0188: ldc.i4.s 20
  IL_018A: ldstr 0x7002DA4A  // "Avalonia.Controls.Primitives"
  IL_018F: ldstr 0x7002D7B6  // "Avalonia.Controls"
  IL_0194: call 0x06001C38  // NamespaceInfo:/Views/QuickJumpWindow.axaml::CreateNamespaceInfo
  IL_0199: stelem.ref
  IL_019A: dup
  IL_019B: ldc.i4.s 21
  IL_019D: ldstr 0x7002DA84  // "Avalonia.Controls.Shapes"
  IL_01A2: ldstr 0x7002D7B6  // "Avalonia.Controls"
  IL_01A7: call 0x06001C38  // NamespaceInfo:/Views/QuickJumpWindow.axaml::CreateNamespaceInfo
  IL_01AC: stelem.ref
  IL_01AD: dup
  IL_01AE: ldc.i4.s 22
  IL_01B0: ldstr 0x7002DAB6  // "Avalonia.Controls.Templates"
  IL_01B5: ldstr 0x7002D7B6  // "Avalonia.Controls"
  IL_01BA: call 0x06001C38  // NamespaceInfo:/Views/QuickJumpWindow.axaml::CreateNamespaceInfo
  IL_01BF: stelem.ref
  IL_01C0: dup
  IL_01C1: ldc.i4.s 23
  IL_01C3: ldstr 0x7002DAEE  // "Avalonia.Controls.Notifications"
  IL_01C8: ldstr 0x7002D7B6  // "Avalonia.Controls"
  IL_01CD: call 0x06001C38  // NamespaceInfo:/Views/QuickJumpWindow.axaml::CreateNamespaceInfo
  IL_01D2: stelem.ref
  IL_01D3: dup
  IL_01D4: ldc.i4.s 24
  IL_01D6: ldstr 0x7002DB2E  // "Avalonia.Controls.Chrome"
  IL_01DB: ldstr 0x7002D7B6  // "Avalonia.Controls"
  IL_01E0: call 0x06001C38  // NamespaceInfo:/Views/QuickJumpWindow.axaml::CreateNamespaceInfo
  IL_01E5: stelem.ref
  IL_01E6: dup
  IL_01E7: ldc.i4.s 25
  IL_01E9: ldstr 0x7002DB60  // "Avalonia.Controls.Documents"
  IL_01EE: ldstr 0x7002D7B6  // "Avalonia.Controls"
  IL_01F3: call 0x06001C38  // NamespaceInfo:/Views/QuickJumpWindow.axaml::CreateNamespaceInfo
  IL_01F8: stelem.ref
  IL_01F9: dup
  IL_01FA: ldc.i4.s 26
  IL_01FC: ldstr 0x7002D7DA  // "Avalonia.Data"
  IL_0201: ldstr 0x7002DB98  // "Avalonia.Markup"
  IL_0206: call 0x06001C38  // NamespaceInfo:/Views/QuickJumpWindow.axaml::CreateNamespaceInfo
  IL_020B: stelem.ref
  IL_020C: dup
  IL_020D: ldc.i4.s 27
  IL_020F: ldstr 0x7002DBB8  // "Avalonia.Markup.Data"
  IL_0214: ldstr 0x7002DB98  // "Avalonia.Markup"
  IL_0219: call 0x06001C38  // NamespaceInfo:/Views/QuickJumpWindow.axaml::CreateNamespaceInfo
  IL_021E: stelem.ref
  IL_021F: dup
  IL_0220: ldc.i4.s 28
  IL_0222: ldstr 0x7002DBE2  // "Avalonia.Markup.Xaml.MarkupExtensions"
  IL_0227: ldstr 0x7002DC2E  // "Avalonia.Markup.Xaml"
  IL_022C: call 0x06001C38  // NamespaceInfo:/Views/QuickJumpWindow.axaml::CreateNamespaceInfo
  IL_0231: stelem.ref
  IL_0232: dup
  IL_0233: ldc.i4.s 29
  IL_0235: ldstr 0x7002DC58  // "Avalonia.Markup.Xaml.Styling"
  IL_023A: ldstr 0x7002DC2E  // "Avalonia.Markup.Xaml"
  IL_023F: call 0x06001C38  // NamespaceInfo:/Views/QuickJumpWindow.axaml::CreateNamespaceInfo
  IL_0244: stelem.ref
  IL_0245: dup
  IL_0246: ldc.i4.s 30
  IL_0248: ldstr 0x7002DC92  // "Avalonia.Markup.Xaml.Templates"
  IL_024D: ldstr 0x7002DC2E  // "Avalonia.Markup.Xaml"
  IL_0252: call 0x06001C38  // NamespaceInfo:/Views/QuickJumpWindow.axaml::CreateNamespaceInfo
  IL_0257: stelem.ref
  IL_0258: dup
  IL_0259: ldc.i4.s 31
  IL_025B: ldstr 0x7002DCD0  // "Avalonia.Themes.Fluent"
  IL_0260: ldstr 0x7002DCD0  // "Avalonia.Themes.Fluent"
  IL_0265: call 0x06001C38  // NamespaceInfo:/Views/QuickJumpWindow.axaml::CreateNamespaceInfo
  IL_026A: stelem.ref
  IL_026B: callvirt 0x0A000DD0  // ::Add
  IL_0270: ldloc.0
  IL_0271: ldstr 0x7000E689  // "x"
  IL_0276: ldc.i4.0
  IL_0277: newarr 0x0100026E  // Avalonia.Markup.Xaml.XamlIl.Runtime.AvaloniaXamlIlXmlNamespaceInfo
  IL_027C: callvirt 0x0A000DD0  // ::Add
  IL_0281: ldloc.0
  IL_0282: ldstr 0x7002DD4E  // "views"
  IL_0287: ldc.i4.1
  IL_0288: newarr 0x0100026E  // Avalonia.Markup.Xaml.XamlIl.Runtime.AvaloniaXamlIlXmlNamespaceInfo
  IL_028D: dup
  IL_028E: ldc.i4.0
  IL_028F: ldstr 0x7002DD0A  // "RuinaModStudio.Views"
  IL_0294: ldnull
  IL_0295: call 0x06001C38  // NamespaceInfo:/Views/QuickJumpWindow.axaml::CreateNamespaceInfo
  IL_029A: stelem.ref
  IL_029B: callvirt 0x0A000DD0  // ::Add
  IL_02A0: ldloc.0
  IL_02A1: ret
.end

.method 0x06001C3A NamespaceInfo:/Views/QuickJumpWindow.axaml::get_XmlNamespaces
.header 0x3013 2 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x040017A2  // NamespaceInfo:/Views/QuickJumpWindow.axaml::_xmlNamespaces
  IL_0006: brtrue IL_0016
  IL_000B: ldarg.0
  IL_000C: call 0x06001C39  // NamespaceInfo:/Views/QuickJumpWindow.axaml::CreateNamespaces
  IL_0011: stfld 0x040017A2  // NamespaceInfo:/Views/QuickJumpWindow.axaml::_xmlNamespaces
  IL_0016: ldarg.0
  IL_0017: ldfld 0x040017A2  // NamespaceInfo:/Views/QuickJumpWindow.axaml::_xmlNamespaces
  IL_001C: ret
.end

.method 0x06001C3B NamespaceInfo:/Views/QuickJumpWindow.axaml::.ctor
.header 0x3013 1 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x0A000008  // System.Object::.ctor
  IL_0006: ret
.end

.method 0x06001C3C NamespaceInfo:/Views/QuickJumpWindow.axaml::.cctor
.header 0x3013 1 0x0
  IL_0000: newobj 0x06001C3B  // NamespaceInfo:/Views/QuickJumpWindow.axaml::.ctor
  IL_0005: stsfld 0x040017A3  // NamespaceInfo:/Views/QuickJumpWindow.axaml::Singleton
  IL_000A: ret
.end

.method 0x06001C3D NamespaceInfo:/Views/V10PanelWindow.axaml::CreateNamespaceInfo
.header 0x3013 3 0x0
  IL_0000: newobj 0x0A000DCC  // Avalonia.Markup.Xaml.XamlIl.Runtime.AvaloniaXamlIlXmlNamespaceInfo::.ctor
  IL_0005: dup
  IL_0006: ldarg.0
  IL_0007: callvirt 0x0A000DCD  // Avalonia.Markup.Xaml.XamlIl.Runtime.AvaloniaXamlIlXmlNamespaceInfo::set_ClrNamespace
  IL_000C: dup
  IL_000D: ldarg.1
  IL_000E: callvirt 0x0A000DCE  // Avalonia.Markup.Xaml.XamlIl.Runtime.AvaloniaXamlIlXmlNamespaceInfo::set_ClrAssemblyName
  IL_0013: ret
.end

.method 0x06001C3E NamespaceInfo:/Views/V10PanelWindow.axaml::CreateNamespaces
.header 0x3013 7 0x110005a2
  IL_0000: ldc.i4.3
  IL_0001: newobj 0x0A000DCF  // ::.ctor
  IL_0006: stloc.0
  IL_0007: ldloc.0
  IL_0008: ldstr 0x700012C1  // ""
  IL_000D: ldc.i4.s 32
  IL_000F: newarr 0x0100026E  // Avalonia.Markup.Xaml.XamlIl.Runtime.AvaloniaXamlIlXmlNamespaceInfo
  IL_0014: dup
  IL_0015: ldc.i4.0
  IL_0016: ldstr 0x7002D72C  // "Avalonia"
  IL_001B: ldstr 0x7002D73E  // "Avalonia.Base"
  IL_0020: call 0x06001C3D  // NamespaceInfo:/Views/V10PanelWindow.axaml::CreateNamespaceInfo
  IL_0025: stelem.ref
  IL_0026: dup
  IL_0027: ldc.i4.1
  IL_0028: ldstr 0x7002D75A  // "Avalonia.Animation"
  IL_002D: ldstr 0x7002D73E  // "Avalonia.Base"
  IL_0032: call 0x06001C3D  // NamespaceInfo:/Views/V10PanelWindow.axaml::CreateNamespaceInfo
  IL_0037: stelem.ref
  IL_0038: dup
  IL_0039: ldc.i4.2
  IL_003A: ldstr 0x7002D780  // "Avalonia.Animation.Easings"
  IL_003F: ldstr 0x7002D73E  // "Avalonia.Base"
  IL_0044: call 0x06001C3D  // NamespaceInfo:/Views/V10PanelWindow.axaml::CreateNamespaceInfo
  IL_0049: stelem.ref
  IL_004A: dup
  IL_004B: ldc.i4.3
  IL_004C: ldstr 0x7002D7B6  // "Avalonia.Controls"
  IL_0051: ldstr 0x7002D73E  // "Avalonia.Base"
  IL_0056: call 0x06001C3D  // NamespaceInfo:/Views/V10PanelWindow.axaml::CreateNamespaceInfo
  IL_005B: stelem.ref
  IL_005C: dup
  IL_005D: ldc.i4.4
  IL_005E: ldstr 0x7002D7DA  // "Avalonia.Data"
  IL_0063: ldstr 0x7002D73E  // "Avalonia.Base"
  IL_0068: call 0x06001C3D  // NamespaceInfo:/Views/V10PanelWindow.axaml::CreateNamespaceInfo
  IL_006D: stelem.ref
  IL_006E: dup
  IL_006F: ldc.i4.5
  IL_0070: ldstr 0x7002D7F6  // "Avalonia.Data.Converters"
  IL_0075: ldstr 0x7002D73E  // "Avalonia.Base"
  IL_007A: call 0x06001C3D  // NamespaceInfo:/Views/V10PanelWindow.axaml::CreateNamespaceInfo
  IL_007F: stelem.ref
  IL_0080: dup
  IL_0081: ldc.i4.6
  IL_0082: ldstr 0x7002D828  // "Avalonia.Input"
  IL_0087: ldstr 0x7002D73E  // "Avalonia.Base"
  IL_008C: call 0x06001C3D  // NamespaceInfo:/Views/V10PanelWindow.axaml::CreateNamespaceInfo
  IL_0091: stelem.ref
  IL_0092: dup
  IL_0093: ldc.i4.7
  IL_0094: ldstr 0x7002D846  // "Avalonia.Input.GestureRecognizers"
  IL_0099: ldstr 0x7002D73E  // "Avalonia.Base"
  IL_009E: call 0x06001C3D  // NamespaceInfo:/Views/V10PanelWindow.axaml::CreateNamespaceInfo
  IL_00A3: stelem.ref
  IL_00A4: dup
  IL_00A5: ldc.i4.8
  IL_00A6: ldstr 0x7002D88A  // "Avalonia.Input.TextInput"
  IL_00AB: ldstr 0x7002D73E  // "Avalonia.Base"
  IL_00B0: call 0x06001C3D  // NamespaceInfo:/Views/V10PanelWindow.axaml::CreateNamespaceInfo
  IL_00B5: stelem.ref
  IL_00B6: dup
  IL_00B7: ldc.i4.s 9
  IL_00B9: ldstr 0x7002D8BC  // "Avalonia.Layout"
  IL_00BE: ldstr 0x7002D73E  // "Avalonia.Base"
  IL_00C3: call 0x06001C3D  // NamespaceInfo:/Views/V10PanelWindow.axaml::CreateNamespaceInfo
  IL_00C8: stelem.ref
  IL_00C9: dup
  IL_00CA: ldc.i4.s 10
  IL_00CC: ldstr 0x7002D8DC  // "Avalonia.LogicalTree"
  IL_00D1: ldstr 0x7002D73E  // "Avalonia.Base"
  IL_00D6: call 0x06001C3D  // NamespaceInfo:/Views/V10PanelWindow.axaml::CreateNamespaceInfo
  IL_00DB: stelem.ref
  IL_00DC: dup
  IL_00DD: ldc.i4.s 11
  IL_00DF: ldstr 0x7002D906  // "Avalonia.Media"
  IL_00E4: ldstr 0x7002D73E  // "Avalonia.Base"
  IL_00E9: call 0x06001C3D  // NamespaceInfo:/Views/V10PanelWindow.axaml::CreateNamespaceInfo
  IL_00EE: stelem.ref
  IL_00EF: dup
  IL_00F0: ldc.i4.s 12
  IL_00F2: ldstr 0x7002D924  // "Avalonia.Media.Imaging"
  IL_00F7: ldstr 0x7002D73E  // "Avalonia.Base"
  IL_00FC: call 0x06001C3D  // NamespaceInfo:/Views/V10PanelWindow.axaml::CreateNamespaceInfo
  IL_0101: stelem.ref
  IL_0102: dup
  IL_0103: ldc.i4.s 13
  IL_0105: ldstr 0x7002D952  // "Avalonia.Media.Transformation"
  IL_010A: ldstr 0x7002D73E  // "Avalonia.Base"
  IL_010F: call 0x06001C3D  // NamespaceInfo:/Views/V10PanelWindow.axaml::CreateNamespaceInfo
  IL_0114: stelem.ref
  IL_0115: dup
  IL_0116: ldc.i4.s 14
  IL_0118: ldstr 0x7002D98E  // "Avalonia.Styling"
  IL_011D: ldstr 0x7002D73E  // "Avalonia.Base"
  IL_0122: call 0x06001C3D  // NamespaceInfo:/Views/V10PanelWindow.axaml::CreateNamespaceInfo
  IL_0127: stelem.ref
  IL_0128: dup
  IL_0129: ldc.i4.s 15
  IL_012B: ldstr 0x7002D72C  // "Avalonia"
  IL_0130: ldstr 0x7002D7B6  // "Avalonia.Controls"
  IL_0135: call 0x06001C3D  // NamespaceInfo:/Views/V10PanelWindow.axaml::CreateNamespaceInfo
  IL_013A: stelem.ref
  IL_013B: dup
  IL_013C: ldc.i4.s 16
  IL_013E: ldstr 0x7002D9B0  // "Avalonia.Automation"
  IL_0143: ldstr 0x7002D7B6  // "Avalonia.Controls"
  IL_0148: call 0x06001C3D  // NamespaceInfo:/Views/V10PanelWindow.axaml::CreateNamespaceInfo
  IL_014D: stelem.ref
  IL_014E: dup
  IL_014F: ldc.i4.s 17
  IL_0151: ldstr 0x7002D7B6  // "Avalonia.Controls"
  IL_0156: ldstr 0x7002D7B6  // "Avalonia.Controls"
  IL_015B: call 0x06001C3D  // NamespaceInfo:/Views/V10PanelWindow.axaml::CreateNamespaceInfo
  IL_0160: stelem.ref
  IL_0161: dup
  IL_0162: ldc.i4.s 18
  IL_0164: ldstr 0x7002D9D8  // "Avalonia.Controls.Embedding"
  IL_0169: ldstr 0x7002D7B6  // "Avalonia.Controls"
  IL_016E: call 0x06001C3D  // NamespaceInfo:/Views/V10PanelWindow.axaml::CreateNamespaceInfo
  IL_0173: stelem.ref
  IL_0174: dup
  IL_0175: ldc.i4.s 19
  IL_0177: ldstr 0x7002DA10  // "Avalonia.Controls.Presenters"
  IL_017C: ldstr 0x7002D7B6  // "Avalonia.Controls"
  IL_0181: call 0x06001C3D  // NamespaceInfo:/Views/V10PanelWindow.axaml::CreateNamespaceInfo
  IL_0186: stelem.ref
  IL_0187: dup
  IL_0188: ldc.i4.s 20
  IL_018A: ldstr 0x7002DA4A  // "Avalonia.Controls.Primitives"
  IL_018F: ldstr 0x7002D7B6  // "Avalonia.Controls"
  IL_0194: call 0x06001C3D  // NamespaceInfo:/Views/V10PanelWindow.axaml::CreateNamespaceInfo
  IL_0199: stelem.ref
  IL_019A: dup
  IL_019B: ldc.i4.s 21
  IL_019D: ldstr 0x7002DA84  // "Avalonia.Controls.Shapes"
  IL_01A2: ldstr 0x7002D7B6  // "Avalonia.Controls"
  IL_01A7: call 0x06001C3D  // NamespaceInfo:/Views/V10PanelWindow.axaml::CreateNamespaceInfo
  IL_01AC: stelem.ref
  IL_01AD: dup
  IL_01AE: ldc.i4.s 22
  IL_01B0: ldstr 0x7002DAB6  // "Avalonia.Controls.Templates"
  IL_01B5: ldstr 0x7002D7B6  // "Avalonia.Controls"
  IL_01BA: call 0x06001C3D  // NamespaceInfo:/Views/V10PanelWindow.axaml::CreateNamespaceInfo
  IL_01BF: stelem.ref
  IL_01C0: dup
  IL_01C1: ldc.i4.s 23
  IL_01C3: ldstr 0x7002DAEE  // "Avalonia.Controls.Notifications"
  IL_01C8: ldstr 0x7002D7B6  // "Avalonia.Controls"
  IL_01CD: call 0x06001C3D  // NamespaceInfo:/Views/V10PanelWindow.axaml::CreateNamespaceInfo
  IL_01D2: stelem.ref
  IL_01D3: dup
  IL_01D4: ldc.i4.s 24
  IL_01D6: ldstr 0x7002DB2E  // "Avalonia.Controls.Chrome"
  IL_01DB: ldstr 0x7002D7B6  // "Avalonia.Controls"
  IL_01E0: call 0x06001C3D  // NamespaceInfo:/Views/V10PanelWindow.axaml::CreateNamespaceInfo
  IL_01E5: stelem.ref
  IL_01E6: dup
  IL_01E7: ldc.i4.s 25
  IL_01E9: ldstr 0x7002DB60  // "Avalonia.Controls.Documents"
  IL_01EE: ldstr 0x7002D7B6  // "Avalonia.Controls"
  IL_01F3: call 0x06001C3D  // NamespaceInfo:/Views/V10PanelWindow.axaml::CreateNamespaceInfo
  IL_01F8: stelem.ref
  IL_01F9: dup
  IL_01FA: ldc.i4.s 26
  IL_01FC: ldstr 0x7002D7DA  // "Avalonia.Data"
  IL_0201: ldstr 0x7002DB98  // "Avalonia.Markup"
  IL_0206: call 0x06001C3D  // NamespaceInfo:/Views/V10PanelWindow.axaml::CreateNamespaceInfo
  IL_020B: stelem.ref
  IL_020C: dup
  IL_020D: ldc.i4.s 27
  IL_020F: ldstr 0x7002DBB8  // "Avalonia.Markup.Data"
  IL_0214: ldstr 0x7002DB98  // "Avalonia.Markup"
  IL_0219: call 0x06001C3D  // NamespaceInfo:/Views/V10PanelWindow.axaml::CreateNamespaceInfo
  IL_021E: stelem.ref
  IL_021F: dup
  IL_0220: ldc.i4.s 28
  IL_0222: ldstr 0x7002DBE2  // "Avalonia.Markup.Xaml.MarkupExtensions"
  IL_0227: ldstr 0x7002DC2E  // "Avalonia.Markup.Xaml"
  IL_022C: call 0x06001C3D  // NamespaceInfo:/Views/V10PanelWindow.axaml::CreateNamespaceInfo
  IL_0231: stelem.ref
  IL_0232: dup
  IL_0233: ldc.i4.s 29
  IL_0235: ldstr 0x7002DC58  // "Avalonia.Markup.Xaml.Styling"
  IL_023A: ldstr 0x7002DC2E  // "Avalonia.Markup.Xaml"
  IL_023F: call 0x06001C3D  // NamespaceInfo:/Views/V10PanelWindow.axaml::CreateNamespaceInfo
  IL_0244: stelem.ref
  IL_0245: dup
  IL_0246: ldc.i4.s 30
  IL_0248: ldstr 0x7002DC92  // "Avalonia.Markup.Xaml.Templates"
  IL_024D: ldstr 0x7002DC2E  // "Avalonia.Markup.Xaml"
  IL_0252: call 0x06001C3D  // NamespaceInfo:/Views/V10PanelWindow.axaml::CreateNamespaceInfo
  IL_0257: stelem.ref
  IL_0258: dup
  IL_0259: ldc.i4.s 31
  IL_025B: ldstr 0x7002DCD0  // "Avalonia.Themes.Fluent"
  IL_0260: ldstr 0x7002DCD0  // "Avalonia.Themes.Fluent"
  IL_0265: call 0x06001C3D  // NamespaceInfo:/Views/V10PanelWindow.axaml::CreateNamespaceInfo
  IL_026A: stelem.ref
  IL_026B: callvirt 0x0A000DD0  // ::Add
  IL_0270: ldloc.0
  IL_0271: ldstr 0x7000E689  // "x"
  IL_0276: ldc.i4.0
  IL_0277: newarr 0x0100026E  // Avalonia.Markup.Xaml.XamlIl.Runtime.AvaloniaXamlIlXmlNamespaceInfo
  IL_027C: callvirt 0x0A000DD0  // ::Add
  IL_0281: ldloc.0
  IL_0282: ldstr 0x7002DD4E  // "views"
  IL_0287: ldc.i4.1
  IL_0288: newarr 0x0100026E  // Avalonia.Markup.Xaml.XamlIl.Runtime.AvaloniaXamlIlXmlNamespaceInfo
  IL_028D: dup
  IL_028E: ldc.i4.0
  IL_028F: ldstr 0x7002DD0A  // "RuinaModStudio.Views"
  IL_0294: ldnull
  IL_0295: call 0x06001C3D  // NamespaceInfo:/Views/V10PanelWindow.axaml::CreateNamespaceInfo
  IL_029A: stelem.ref
  IL_029B: callvirt 0x0A000DD0  // ::Add
  IL_02A0: ldloc.0
  IL_02A1: ret
.end

.method 0x06001C3F NamespaceInfo:/Views/V10PanelWindow.axaml::get_XmlNamespaces
.header 0x3013 2 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x040017A4  // NamespaceInfo:/Views/V10PanelWindow.axaml::_xmlNamespaces
  IL_0006: brtrue IL_0016
  IL_000B: ldarg.0
  IL_000C: call 0x06001C3E  // NamespaceInfo:/Views/V10PanelWindow.axaml::CreateNamespaces
  IL_0011: stfld 0x040017A4  // NamespaceInfo:/Views/V10PanelWindow.axaml::_xmlNamespaces
  IL_0016: ldarg.0
  IL_0017: ldfld 0x040017A4  // NamespaceInfo:/Views/V10PanelWindow.axaml::_xmlNamespaces
  IL_001C: ret
.end

.method 0x06001C40 NamespaceInfo:/Views/V10PanelWindow.axaml::.ctor
.header 0x3013 1 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x0A000008  // System.Object::.ctor
  IL_0006: ret
.end

.method 0x06001C41 NamespaceInfo:/Views/V10PanelWindow.axaml::.cctor
.header 0x3013 1 0x0
  IL_0000: newobj 0x06001C40  // NamespaceInfo:/Views/V10PanelWindow.axaml::.ctor
  IL_0005: stsfld 0x040017A5  // NamespaceInfo:/Views/V10PanelWindow.axaml::Singleton
  IL_000A: ret
.end

.method 0x06001C42 NamespaceInfo:/Views/WorkflowWindow.axaml::CreateNamespaceInfo
.header 0x3013 3 0x0
  IL_0000: newobj 0x0A000DCC  // Avalonia.Markup.Xaml.XamlIl.Runtime.AvaloniaXamlIlXmlNamespaceInfo::.ctor
  IL_0005: dup
  IL_0006: ldarg.0
  IL_0007: callvirt 0x0A000DCD  // Avalonia.Markup.Xaml.XamlIl.Runtime.AvaloniaXamlIlXmlNamespaceInfo::set_ClrNamespace
  IL_000C: dup
  IL_000D: ldarg.1
  IL_000E: callvirt 0x0A000DCE  // Avalonia.Markup.Xaml.XamlIl.Runtime.AvaloniaXamlIlXmlNamespaceInfo::set_ClrAssemblyName
  IL_0013: ret
.end

.method 0x06001C43 NamespaceInfo:/Views/WorkflowWindow.axaml::CreateNamespaces
.header 0x3013 7 0x110005a2
  IL_0000: ldc.i4.2
  IL_0001: newobj 0x0A000DCF  // ::.ctor
  IL_0006: stloc.0
  IL_0007: ldloc.0
  IL_0008: ldstr 0x700012C1  // ""
  IL_000D: ldc.i4.s 32
  IL_000F: newarr 0x0100026E  // Avalonia.Markup.Xaml.XamlIl.Runtime.AvaloniaXamlIlXmlNamespaceInfo
  IL_0014: dup
  IL_0015: ldc.i4.0
  IL_0016: ldstr 0x7002D72C  // "Avalonia"
  IL_001B: ldstr 0x7002D73E  // "Avalonia.Base"
  IL_0020: call 0x06001C42  // NamespaceInfo:/Views/WorkflowWindow.axaml::CreateNamespaceInfo
  IL_0025: stelem.ref
  IL_0026: dup
  IL_0027: ldc.i4.1
  IL_0028: ldstr 0x7002D75A  // "Avalonia.Animation"
  IL_002D: ldstr 0x7002D73E  // "Avalonia.Base"
  IL_0032: call 0x06001C42  // NamespaceInfo:/Views/WorkflowWindow.axaml::CreateNamespaceInfo
  IL_0037: stelem.ref
  IL_0038: dup
  IL_0039: ldc.i4.2
  IL_003A: ldstr 0x7002D780  // "Avalonia.Animation.Easings"
  IL_003F: ldstr 0x7002D73E  // "Avalonia.Base"
  IL_0044: call 0x06001C42  // NamespaceInfo:/Views/WorkflowWindow.axaml::CreateNamespaceInfo
  IL_0049: stelem.ref
  IL_004A: dup
  IL_004B: ldc.i4.3
  IL_004C: ldstr 0x7002D7B6  // "Avalonia.Controls"
  IL_0051: ldstr 0x7002D73E  // "Avalonia.Base"
  IL_0056: call 0x06001C42  // NamespaceInfo:/Views/WorkflowWindow.axaml::CreateNamespaceInfo
  IL_005B: stelem.ref
  IL_005C: dup
  IL_005D: ldc.i4.4
  IL_005E: ldstr 0x7002D7DA  // "Avalonia.Data"
  IL_0063: ldstr 0x7002D73E  // "Avalonia.Base"
  IL_0068: call 0x06001C42  // NamespaceInfo:/Views/WorkflowWindow.axaml::CreateNamespaceInfo
  IL_006D: stelem.ref
  IL_006E: dup
  IL_006F: ldc.i4.5
  IL_0070: ldstr 0x7002D7F6  // "Avalonia.Data.Converters"
  IL_0075: ldstr 0x7002D73E  // "Avalonia.Base"
  IL_007A: call 0x06001C42  // NamespaceInfo:/Views/WorkflowWindow.axaml::CreateNamespaceInfo
  IL_007F: stelem.ref
  IL_0080: dup
  IL_0081: ldc.i4.6
  IL_0082: ldstr 0x7002D828  // "Avalonia.Input"
  IL_0087: ldstr 0x7002D73E  // "Avalonia.Base"
  IL_008C: call 0x06001C42  // NamespaceInfo:/Views/WorkflowWindow.axaml::CreateNamespaceInfo
  IL_0091: stelem.ref
  IL_0092: dup
  IL_0093: ldc.i4.7
  IL_0094: ldstr 0x7002D846  // "Avalonia.Input.GestureRecognizers"
  IL_0099: ldstr 0x7002D73E  // "Avalonia.Base"
  IL_009E: call 0x06001C42  // NamespaceInfo:/Views/WorkflowWindow.axaml::CreateNamespaceInfo
  IL_00A3: stelem.ref
  IL_00A4: dup
  IL_00A5: ldc.i4.8
  IL_00A6: ldstr 0x7002D88A  // "Avalonia.Input.TextInput"
  IL_00AB: ldstr 0x7002D73E  // "Avalonia.Base"
  IL_00B0: call 0x06001C42  // NamespaceInfo:/Views/WorkflowWindow.axaml::CreateNamespaceInfo
  IL_00B5: stelem.ref
  IL_00B6: dup
  IL_00B7: ldc.i4.s 9
  IL_00B9: ldstr 0x7002D8BC  // "Avalonia.Layout"
  IL_00BE: ldstr 0x7002D73E  // "Avalonia.Base"
  IL_00C3: call 0x06001C42  // NamespaceInfo:/Views/WorkflowWindow.axaml::CreateNamespaceInfo
  IL_00C8: stelem.ref
  IL_00C9: dup
  IL_00CA: ldc.i4.s 10
  IL_00CC: ldstr 0x7002D8DC  // "Avalonia.LogicalTree"
  IL_00D1: ldstr 0x7002D73E  // "Avalonia.Base"
  IL_00D6: call 0x06001C42  // NamespaceInfo:/Views/WorkflowWindow.axaml::CreateNamespaceInfo
  IL_00DB: stelem.ref
  IL_00DC: dup
  IL_00DD: ldc.i4.s 11
  IL_00DF: ldstr 0x7002D906  // "Avalonia.Media"
  IL_00E4: ldstr 0x7002D73E  // "Avalonia.Base"
  IL_00E9: call 0x06001C42  // NamespaceInfo:/Views/WorkflowWindow.axaml::CreateNamespaceInfo
  IL_00EE: stelem.ref
  IL_00EF: dup
  IL_00F0: ldc.i4.s 12
  IL_00F2: ldstr 0x7002D924  // "Avalonia.Media.Imaging"
  IL_00F7: ldstr 0x7002D73E  // "Avalonia.Base"
  IL_00FC: call 0x06001C42  // NamespaceInfo:/Views/WorkflowWindow.axaml::CreateNamespaceInfo
  IL_0101: stelem.ref
  IL_0102: dup
  IL_0103: ldc.i4.s 13
  IL_0105: ldstr 0x7002D952  // "Avalonia.Media.Transformation"
  IL_010A: ldstr 0x7002D73E  // "Avalonia.Base"
  IL_010F: call 0x06001C42  // NamespaceInfo:/Views/WorkflowWindow.axaml::CreateNamespaceInfo
  IL_0114: stelem.ref
  IL_0115: dup
  IL_0116: ldc.i4.s 14
  IL_0118: ldstr 0x7002D98E  // "Avalonia.Styling"
  IL_011D: ldstr 0x7002D73E  // "Avalonia.Base"
  IL_0122: call 0x06001C42  // NamespaceInfo:/Views/WorkflowWindow.axaml::CreateNamespaceInfo
  IL_0127: stelem.ref
  IL_0128: dup
  IL_0129: ldc.i4.s 15
  IL_012B: ldstr 0x7002D72C  // "Avalonia"
  IL_0130: ldstr 0x7002D7B6  // "Avalonia.Controls"
  IL_0135: call 0x06001C42  // NamespaceInfo:/Views/WorkflowWindow.axaml::CreateNamespaceInfo
  IL_013A: stelem.ref
  IL_013B: dup
  IL_013C: ldc.i4.s 16
  IL_013E: ldstr 0x7002D9B0  // "Avalonia.Automation"
  IL_0143: ldstr 0x7002D7B6  // "Avalonia.Controls"
  IL_0148: call 0x06001C42  // NamespaceInfo:/Views/WorkflowWindow.axaml::CreateNamespaceInfo
  IL_014D: stelem.ref
  IL_014E: dup
  IL_014F: ldc.i4.s 17
  IL_0151: ldstr 0x7002D7B6  // "Avalonia.Controls"
  IL_0156: ldstr 0x7002D7B6  // "Avalonia.Controls"
  IL_015B: call 0x06001C42  // NamespaceInfo:/Views/WorkflowWindow.axaml::CreateNamespaceInfo
  IL_0160: stelem.ref
  IL_0161: dup
  IL_0162: ldc.i4.s 18
  IL_0164: ldstr 0x7002D9D8  // "Avalonia.Controls.Embedding"
  IL_0169: ldstr 0x7002D7B6  // "Avalonia.Controls"
  IL_016E: call 0x06001C42  // NamespaceInfo:/Views/WorkflowWindow.axaml::CreateNamespaceInfo
  IL_0173: stelem.ref
  IL_0174: dup
  IL_0175: ldc.i4.s 19
  IL_0177: ldstr 0x7002DA10  // "Avalonia.Controls.Presenters"
  IL_017C: ldstr 0x7002D7B6  // "Avalonia.Controls"
  IL_0181: call 0x06001C42  // NamespaceInfo:/Views/WorkflowWindow.axaml::CreateNamespaceInfo
  IL_0186: stelem.ref
  IL_0187: dup
  IL_0188: ldc.i4.s 20
  IL_018A: ldstr 0x7002DA4A  // "Avalonia.Controls.Primitives"
  IL_018F: ldstr 0x7002D7B6  // "Avalonia.Controls"
  IL_0194: call 0x06001C42  // NamespaceInfo:/Views/WorkflowWindow.axaml::CreateNamespaceInfo
  IL_0199: stelem.ref
  IL_019A: dup
  IL_019B: ldc.i4.s 21
  IL_019D: ldstr 0x7002DA84  // "Avalonia.Controls.Shapes"
  IL_01A2: ldstr 0x7002D7B6  // "Avalonia.Controls"
  IL_01A7: call 0x06001C42  // NamespaceInfo:/Views/WorkflowWindow.axaml::CreateNamespaceInfo
  IL_01AC: stelem.ref
  IL_01AD: dup
  IL_01AE: ldc.i4.s 22
  IL_01B0: ldstr 0x7002DAB6  // "Avalonia.Controls.Templates"
  IL_01B5: ldstr 0x7002D7B6  // "Avalonia.Controls"
  IL_01BA: call 0x06001C42  // NamespaceInfo:/Views/WorkflowWindow.axaml::CreateNamespaceInfo
  IL_01BF: stelem.ref
  IL_01C0: dup
  IL_01C1: ldc.i4.s 23
  IL_01C3: ldstr 0x7002DAEE  // "Avalonia.Controls.Notifications"
  IL_01C8: ldstr 0x7002D7B6  // "Avalonia.Controls"
  IL_01CD: call 0x06001C42  // NamespaceInfo:/Views/WorkflowWindow.axaml::CreateNamespaceInfo
  IL_01D2: stelem.ref
  IL_01D3: dup
  IL_01D4: ldc.i4.s 24
  IL_01D6: ldstr 0x7002DB2E  // "Avalonia.Controls.Chrome"
  IL_01DB: ldstr 0x7002D7B6  // "Avalonia.Controls"
  IL_01E0: call 0x06001C42  // NamespaceInfo:/Views/WorkflowWindow.axaml::CreateNamespaceInfo
  IL_01E5: stelem.ref
  IL_01E6: dup
  IL_01E7: ldc.i4.s 25
  IL_01E9: ldstr 0x7002DB60  // "Avalonia.Controls.Documents"
  IL_01EE: ldstr 0x7002D7B6  // "Avalonia.Controls"
  IL_01F3: call 0x06001C42  // NamespaceInfo:/Views/WorkflowWindow.axaml::CreateNamespaceInfo
  IL_01F8: stelem.ref
  IL_01F9: dup
  IL_01FA: ldc.i4.s 26
  IL_01FC: ldstr 0x7002D7DA  // "Avalonia.Data"
  IL_0201: ldstr 0x7002DB98  // "Avalonia.Markup"
  IL_0206: call 0x06001C42  // NamespaceInfo:/Views/WorkflowWindow.axaml::CreateNamespaceInfo
  IL_020B: stelem.ref
  IL_020C: dup
  IL_020D: ldc.i4.s 27
  IL_020F: ldstr 0x7002DBB8  // "Avalonia.Markup.Data"
  IL_0214: ldstr 0x7002DB98  // "Avalonia.Markup"
  IL_0219: call 0x06001C42  // NamespaceInfo:/Views/WorkflowWindow.axaml::CreateNamespaceInfo
  IL_021E: stelem.ref
  IL_021F: dup
  IL_0220: ldc.i4.s 28
  IL_0222: ldstr 0x7002DBE2  // "Avalonia.Markup.Xaml.MarkupExtensions"
  IL_0227: ldstr 0x7002DC2E  // "Avalonia.Markup.Xaml"
  IL_022C: call 0x06001C42  // NamespaceInfo:/Views/WorkflowWindow.axaml::CreateNamespaceInfo
  IL_0231: stelem.ref
  IL_0232: dup
  IL_0233: ldc.i4.s 29
  IL_0235: ldstr 0x7002DC58  // "Avalonia.Markup.Xaml.Styling"
  IL_023A: ldstr 0x7002DC2E  // "Avalonia.Markup.Xaml"
  IL_023F: call 0x06001C42  // NamespaceInfo:/Views/WorkflowWindow.axaml::CreateNamespaceInfo
  IL_0244: stelem.ref
  IL_0245: dup
  IL_0246: ldc.i4.s 30
  IL_0248: ldstr 0x7002DC92  // "Avalonia.Markup.Xaml.Templates"
  IL_024D: ldstr 0x7002DC2E  // "Avalonia.Markup.Xaml"
  IL_0252: call 0x06001C42  // NamespaceInfo:/Views/WorkflowWindow.axaml::CreateNamespaceInfo
  IL_0257: stelem.ref
  IL_0258: dup
  IL_0259: ldc.i4.s 31
  IL_025B: ldstr 0x7002DCD0  // "Avalonia.Themes.Fluent"
  IL_0260: ldstr 0x7002DCD0  // "Avalonia.Themes.Fluent"
  IL_0265: call 0x06001C42  // NamespaceInfo:/Views/WorkflowWindow.axaml::CreateNamespaceInfo
  IL_026A: stelem.ref
  IL_026B: callvirt 0x0A000DD0  // ::Add
  IL_0270: ldloc.0
  IL_0271: ldstr 0x7000E689  // "x"
  IL_0276: ldc.i4.0
  IL_0277: newarr 0x0100026E  // Avalonia.Markup.Xaml.XamlIl.Runtime.AvaloniaXamlIlXmlNamespaceInfo
  IL_027C: callvirt 0x0A000DD0  // ::Add
  IL_0281: ldloc.0
  IL_0282: ret
.end

.method 0x06001C44 NamespaceInfo:/Views/WorkflowWindow.axaml::get_XmlNamespaces
.header 0x3013 2 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x040017A6  // NamespaceInfo:/Views/WorkflowWindow.axaml::_xmlNamespaces
  IL_0006: brtrue IL_0016
  IL_000B: ldarg.0
  IL_000C: call 0x06001C43  // NamespaceInfo:/Views/WorkflowWindow.axaml::CreateNamespaces
  IL_0011: stfld 0x040017A6  // NamespaceInfo:/Views/WorkflowWindow.axaml::_xmlNamespaces
  IL_0016: ldarg.0
  IL_0017: ldfld 0x040017A6  // NamespaceInfo:/Views/WorkflowWindow.axaml::_xmlNamespaces
  IL_001C: ret
.end

.method 0x06001C45 NamespaceInfo:/Views/WorkflowWindow.axaml::.ctor
.header 0x3013 1 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x0A000008  // System.Object::.ctor
  IL_0006: ret
.end

.method 0x06001C46 NamespaceInfo:/Views/WorkflowWindow.axaml::.cctor
.header 0x3013 1 0x0
  IL_0000: newobj 0x06001C45  // NamespaceInfo:/Views/WorkflowWindow.axaml::.ctor
  IL_0005: stsfld 0x040017A7  // NamespaceInfo:/Views/WorkflowWindow.axaml::Singleton
  IL_000A: ret
.end
