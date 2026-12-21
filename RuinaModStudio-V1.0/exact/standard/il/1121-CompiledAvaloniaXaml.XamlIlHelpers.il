
.method 0x06001BAE CompiledAvaloniaXaml.XamlIlHelpers::___
.header 0x3013 1 0x0
  IL_0000: ldarg.0
  IL_0001: castclass 0x0100002B  // Avalonia.Styling.Setter
  IL_0006: callvirt 0x0A000DA6  // Avalonia.Styling.Setter::get_Value
  IL_000B: ret
.end

.method 0x06001BAF CompiledAvaloniaXaml.XamlIlHelpers::____
.header 0x3013 2 0x0
  IL_0000: ldarg.0
  IL_0001: castclass 0x0100002B  // Avalonia.Styling.Setter
  IL_0006: ldarg.1
  IL_0007: castclass 0x01000001  // System.Object
  IL_000C: callvirt 0x0A00008C  // Avalonia.Styling.Setter::set_Value
  IL_0011: ret
.end

.method 0x06001BB0 CompiledAvaloniaXaml.XamlIlHelpers::_____
.header 0x3013 4 0x0
  IL_0000: ldsflda 0x04001763  // CompiledAvaloniaXaml.XamlIlHelpers::__
  IL_0005: ldstr 0x700034AC  // "Value"
  IL_000A: ldftn 0x06001BAE  // CompiledAvaloniaXaml.XamlIlHelpers::___
  IL_0010: ldftn 0x06001BAF  // CompiledAvaloniaXaml.XamlIlHelpers::____
  IL_0016: call 0x2B00064B  // Avalonia.Markup.Xaml.XamlIl.Runtime.XamlIlRuntimeHelpers::GetPropertyInfoFromPointers
  IL_001B: ret
.end

.method 0x06001BB1 CompiledAvaloniaXaml.XamlIlHelpers::________
.header 0x3013 1 0x0
  IL_0000: ldarg.0
  IL_0001: callvirt 0x060000F0  // RuinaModStudio.Views.DraftDie::get_Position
  IL_0006: ret
.end

.method 0x06001BB2 CompiledAvaloniaXaml.XamlIlHelpers::_________
.header 0x3013 2 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: callvirt 0x060000F1  // RuinaModStudio.Views.DraftDie::set_Position
  IL_0007: ret
.end

.method 0x06001BB3 CompiledAvaloniaXaml.XamlIlHelpers::__________
.header 0x3013 4 0x0
  IL_0000: ldsflda 0x04001764  // CompiledAvaloniaXaml.XamlIlHelpers::_______
  IL_0005: ldstr 0x7002D674  // "Position"
  IL_000A: ldftn 0x06001BB1  // CompiledAvaloniaXaml.XamlIlHelpers::________
  IL_0010: ldftn 0x06001BB2  // CompiledAvaloniaXaml.XamlIlHelpers::_________
  IL_0016: call 0x2B00064C  // Avalonia.Markup.Xaml.XamlIl.Runtime.XamlIlRuntimeHelpers::GetTypedPropertyInfoFromPointers
  IL_001B: ret
.end

.method 0x06001BB4 CompiledAvaloniaXaml.XamlIlHelpers::____________
.header 0x3013 1 0x0
  IL_0000: ldarg.0
  IL_0001: callvirt 0x060000F2  // RuinaModStudio.Views.DraftDie::get_Heading
  IL_0006: ret
.end

.method 0x06001BB5 CompiledAvaloniaXaml.XamlIlHelpers::_____________
.header 0x3013 4 0x0
  IL_0000: ldsflda 0x04001765  // CompiledAvaloniaXaml.XamlIlHelpers::___________
  IL_0005: ldstr 0x70019EC0  // "Heading"
  IL_000A: ldftn 0x06001BB4  // CompiledAvaloniaXaml.XamlIlHelpers::____________
  IL_0010: ldc.i4.0
  IL_0011: conv.i
  IL_0012: call 0x2B00064C  // Avalonia.Markup.Xaml.XamlIl.Runtime.XamlIlRuntimeHelpers::GetTypedPropertyInfoFromPointers
  IL_0017: ret
.end

.method 0x06001BB6 CompiledAvaloniaXaml.XamlIlHelpers::_______________
.header 0x3013 1 0x0
  IL_0000: ldarg.0
  IL_0001: callvirt 0x060000F3  // RuinaModStudio.Views.DraftDie::get_Caption
  IL_0006: ret
.end

.method 0x06001BB7 CompiledAvaloniaXaml.XamlIlHelpers::________________
.header 0x3013 4 0x0
  IL_0000: ldsflda 0x04001766  // CompiledAvaloniaXaml.XamlIlHelpers::______________
  IL_0005: ldstr 0x7002D686  // "Caption"
  IL_000A: ldftn 0x06001BB6  // CompiledAvaloniaXaml.XamlIlHelpers::_______________
  IL_0010: ldc.i4.0
  IL_0011: conv.i
  IL_0012: call 0x2B00064C  // Avalonia.Markup.Xaml.XamlIl.Runtime.XamlIlRuntimeHelpers::GetTypedPropertyInfoFromPointers
  IL_0017: ret
.end

.method 0x06001BB8 CompiledAvaloniaXaml.XamlIlHelpers::__________________
.header 0x3013 1 0x0
  IL_0000: ldarg.0
  IL_0001: callvirt 0x060000F4  // RuinaModStudio.Views.DraftDie::get_Range
  IL_0006: ret
.end

.method 0x06001BB9 CompiledAvaloniaXaml.XamlIlHelpers::___________________
.header 0x3013 4 0x0
  IL_0000: ldsflda 0x04001767  // CompiledAvaloniaXaml.XamlIlHelpers::_________________
  IL_0005: ldstr 0x70003232  // "Range"
  IL_000A: ldftn 0x06001BB8  // CompiledAvaloniaXaml.XamlIlHelpers::__________________
  IL_0010: ldc.i4.0
  IL_0011: conv.i
  IL_0012: call 0x2B00064C  // Avalonia.Markup.Xaml.XamlIl.Runtime.XamlIlRuntimeHelpers::GetTypedPropertyInfoFromPointers
  IL_0017: ret
.end

.method 0x06001BBA CompiledAvaloniaXaml.XamlIlHelpers::_____________________
.header 0x3013 1 0x0
  IL_0000: ldarg.0
  IL_0001: unbox 0x010000F2  // Avalonia.Rect
  IL_0006: callvirt 0x0A0006A9  // Avalonia.Rect::get_Width
  IL_000B: box 0x01000023  // System.Double
  IL_0010: ret
.end

.method 0x06001BBB CompiledAvaloniaXaml.XamlIlHelpers::______________________
.header 0x3013 4 0x0
  IL_0000: ldsflda 0x04001768  // CompiledAvaloniaXaml.XamlIlHelpers::____________________
  IL_0005: ldstr 0x7002D696  // "Width"
  IL_000A: ldftn 0x06001BBA  // CompiledAvaloniaXaml.XamlIlHelpers::_____________________
  IL_0010: ldc.i4.0
  IL_0011: conv.i
  IL_0012: call 0x2B00064D  // Avalonia.Markup.Xaml.XamlIl.Runtime.XamlIlRuntimeHelpers::GetPropertyInfoFromPointers
  IL_0017: ret
.end

.method 0x06001BBC CompiledAvaloniaXaml.XamlIlHelpers::_________________________
.header 0x3013 1 0x0
  IL_0000: ldarg.0
  IL_0001: callvirt 0x06000B28  // RuinaModStudio.Views.PassiveChoice::get_Selected
  IL_0006: ret
.end

.method 0x06001BBD CompiledAvaloniaXaml.XamlIlHelpers::__________________________
.header 0x3013 2 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: callvirt 0x06000B29  // RuinaModStudio.Views.PassiveChoice::set_Selected
  IL_0007: ret
.end

.method 0x06001BBE CompiledAvaloniaXaml.XamlIlHelpers::___________________________
.header 0x3013 4 0x0
  IL_0000: ldsflda 0x04001769  // CompiledAvaloniaXaml.XamlIlHelpers::________________________
  IL_0005: ldstr 0x7002D6A2  // "Selected"
  IL_000A: ldftn 0x06001BBC  // CompiledAvaloniaXaml.XamlIlHelpers::_________________________
  IL_0010: ldftn 0x06001BBD  // CompiledAvaloniaXaml.XamlIlHelpers::__________________________
  IL_0016: call 0x2B00064E  // Avalonia.Markup.Xaml.XamlIl.Runtime.XamlIlRuntimeHelpers::GetTypedPropertyInfoFromPointers
  IL_001B: ret
.end

.method 0x06001BBF CompiledAvaloniaXaml.XamlIlHelpers::_____________________________
.header 0x3013 1 0x0
  IL_0000: ldarg.0
  IL_0001: callvirt 0x06000B2A  // RuinaModStudio.Views.PassiveChoice::get_Label
  IL_0006: ret
.end

.method 0x06001BC0 CompiledAvaloniaXaml.XamlIlHelpers::______________________________
.header 0x3013 4 0x0
  IL_0000: ldsflda 0x0400176A  // CompiledAvaloniaXaml.XamlIlHelpers::____________________________
  IL_0005: ldstr 0x7002D6B4  // "Label"
  IL_000A: ldftn 0x06001BBF  // CompiledAvaloniaXaml.XamlIlHelpers::_____________________________
  IL_0010: ldc.i4.0
  IL_0011: conv.i
  IL_0012: call 0x2B00064F  // Avalonia.Markup.Xaml.XamlIl.Runtime.XamlIlRuntimeHelpers::GetTypedPropertyInfoFromPointers
  IL_0017: ret
.end

.method 0x06001BC1 CompiledAvaloniaXaml.XamlIlHelpers::________________________________
.header 0x3013 1 0x0
  IL_0000: ldarg.0
  IL_0001: callvirt 0x06000B26  // RuinaModStudio.Views.PassiveChoice::get_Description
  IL_0006: ret
.end

.method 0x06001BC2 CompiledAvaloniaXaml.XamlIlHelpers::_________________________________
.header 0x3013 2 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: callvirt 0x06000B27  // RuinaModStudio.Views.PassiveChoice::set_Description
  IL_0007: ret
.end

.method 0x06001BC3 CompiledAvaloniaXaml.XamlIlHelpers::__________________________________
.header 0x3013 4 0x0
  IL_0000: ldsflda 0x0400176B  // CompiledAvaloniaXaml.XamlIlHelpers::_______________________________
  IL_0005: ldstr 0x70001C09  // "Description"
  IL_000A: ldftn 0x06001BC1  // CompiledAvaloniaXaml.XamlIlHelpers::________________________________
  IL_0010: ldftn 0x06001BC2  // CompiledAvaloniaXaml.XamlIlHelpers::_________________________________
  IL_0016: call 0x2B00064F  // Avalonia.Markup.Xaml.XamlIl.Runtime.XamlIlRuntimeHelpers::GetTypedPropertyInfoFromPointers
  IL_001B: ret
.end

.method 0x06001BC4 CompiledAvaloniaXaml.XamlIlHelpers::_____________________________________
.header 0x3013 1 0x0
  IL_0000: ldarg.0
  IL_0001: callvirt 0x06001719  // RuinaModStudio.Services.ProjectSearchHit::get_RelativePath
  IL_0006: ret
.end

.method 0x06001BC5 CompiledAvaloniaXaml.XamlIlHelpers::______________________________________
.header 0x3013 2 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: callvirt 0x0600171A  // RuinaModStudio.Services.ProjectSearchHit::set_RelativePath
  IL_0007: ret
.end

.method 0x06001BC6 CompiledAvaloniaXaml.XamlIlHelpers::_______________________________________
.header 0x3013 4 0x0
  IL_0000: ldsflda 0x0400176C  // CompiledAvaloniaXaml.XamlIlHelpers::____________________________________
  IL_0005: ldstr 0x7002D6C0  // "RelativePath"
  IL_000A: ldftn 0x06001BC4  // CompiledAvaloniaXaml.XamlIlHelpers::_____________________________________
  IL_0010: ldftn 0x06001BC5  // CompiledAvaloniaXaml.XamlIlHelpers::______________________________________
  IL_0016: call 0x2B000650  // Avalonia.Markup.Xaml.XamlIl.Runtime.XamlIlRuntimeHelpers::GetTypedPropertyInfoFromPointers
  IL_001B: ret
.end

.method 0x06001BC7 CompiledAvaloniaXaml.XamlIlHelpers::_________________________________________
.header 0x3013 1 0x0
  IL_0000: ldarg.0
  IL_0001: callvirt 0x06001725  // RuinaModStudio.Services.ProjectSearchHit::get_Location
  IL_0006: ret
.end

.method 0x06001BC8 CompiledAvaloniaXaml.XamlIlHelpers::__________________________________________
.header 0x3013 4 0x0
  IL_0000: ldsflda 0x0400176D  // CompiledAvaloniaXaml.XamlIlHelpers::________________________________________
  IL_0005: ldstr 0x70019EAE  // "Location"
  IL_000A: ldftn 0x06001BC7  // CompiledAvaloniaXaml.XamlIlHelpers::_________________________________________
  IL_0010: ldc.i4.0
  IL_0011: conv.i
  IL_0012: call 0x2B000650  // Avalonia.Markup.Xaml.XamlIl.Runtime.XamlIlRuntimeHelpers::GetTypedPropertyInfoFromPointers
  IL_0017: ret
.end

.method 0x06001BC9 CompiledAvaloniaXaml.XamlIlHelpers::____________________________________________
.header 0x3013 1 0x0
  IL_0000: ldarg.0
  IL_0001: callvirt 0x0600171F  // RuinaModStudio.Services.ProjectSearchHit::get_Before
  IL_0006: ret
.end

.method 0x06001BCA CompiledAvaloniaXaml.XamlIlHelpers::_____________________________________________
.header 0x3013 2 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: callvirt 0x06001720  // RuinaModStudio.Services.ProjectSearchHit::set_Before
  IL_0007: ret
.end

.method 0x06001BCB CompiledAvaloniaXaml.XamlIlHelpers::______________________________________________
.header 0x3013 4 0x0
  IL_0000: ldsflda 0x0400176E  // CompiledAvaloniaXaml.XamlIlHelpers::___________________________________________
  IL_0005: ldstr 0x7000641F  // "Before"
  IL_000A: ldftn 0x06001BC9  // CompiledAvaloniaXaml.XamlIlHelpers::____________________________________________
  IL_0010: ldftn 0x06001BCA  // CompiledAvaloniaXaml.XamlIlHelpers::_____________________________________________
  IL_0016: call 0x2B000650  // Avalonia.Markup.Xaml.XamlIl.Runtime.XamlIlRuntimeHelpers::GetTypedPropertyInfoFromPointers
  IL_001B: ret
.end

.method 0x06001BCC CompiledAvaloniaXaml.XamlIlHelpers::________________________________________________
.header 0x3013 1 0x0
  IL_0000: ldarg.0
  IL_0001: callvirt 0x06001721  // RuinaModStudio.Services.ProjectSearchHit::get_Match
  IL_0006: ret
.end

.method 0x06001BCD CompiledAvaloniaXaml.XamlIlHelpers::_________________________________________________
.header 0x3013 2 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: callvirt 0x06001722  // RuinaModStudio.Services.ProjectSearchHit::set_Match
  IL_0007: ret
.end

.method 0x06001BCE CompiledAvaloniaXaml.XamlIlHelpers::__________________________________________________
.header 0x3013 4 0x0
  IL_0000: ldsflda 0x0400176F  // CompiledAvaloniaXaml.XamlIlHelpers::_______________________________________________
  IL_0005: ldstr 0x7002D6DA  // "Match"
  IL_000A: ldftn 0x06001BCC  // CompiledAvaloniaXaml.XamlIlHelpers::________________________________________________
  IL_0010: ldftn 0x06001BCD  // CompiledAvaloniaXaml.XamlIlHelpers::_________________________________________________
  IL_0016: call 0x2B000650  // Avalonia.Markup.Xaml.XamlIl.Runtime.XamlIlRuntimeHelpers::GetTypedPropertyInfoFromPointers
  IL_001B: ret
.end

.method 0x06001BCF CompiledAvaloniaXaml.XamlIlHelpers::____________________________________________________
.header 0x3013 1 0x0
  IL_0000: ldarg.0
  IL_0001: callvirt 0x06001723  // RuinaModStudio.Services.ProjectSearchHit::get_After
  IL_0006: ret
.end

.method 0x06001BD0 CompiledAvaloniaXaml.XamlIlHelpers::_____________________________________________________
.header 0x3013 2 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: callvirt 0x06001724  // RuinaModStudio.Services.ProjectSearchHit::set_After
  IL_0007: ret
.end

.method 0x06001BD1 CompiledAvaloniaXaml.XamlIlHelpers::______________________________________________________
.header 0x3013 4 0x0
  IL_0000: ldsflda 0x04001770  // CompiledAvaloniaXaml.XamlIlHelpers::___________________________________________________
  IL_0005: ldstr 0x7002D6E6  // "After"
  IL_000A: ldftn 0x06001BCF  // CompiledAvaloniaXaml.XamlIlHelpers::____________________________________________________
  IL_0010: ldftn 0x06001BD0  // CompiledAvaloniaXaml.XamlIlHelpers::_____________________________________________________
  IL_0016: call 0x2B000650  // Avalonia.Markup.Xaml.XamlIl.Runtime.XamlIlRuntimeHelpers::GetTypedPropertyInfoFromPointers
  IL_001B: ret
.end

.method 0x06001BD2 CompiledAvaloniaXaml.XamlIlHelpers::_________________________________________________________
.header 0x3013 1 0x0
  IL_0000: ldarg.0
  IL_0001: callvirt 0x06000B66  // RuinaModStudio.Views.QuickJumpEntry::get_Kind
  IL_0006: ret
.end

.method 0x06001BD3 CompiledAvaloniaXaml.XamlIlHelpers::__________________________________________________________
.header 0x3013 2 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: callvirt 0x06000B67  // RuinaModStudio.Views.QuickJumpEntry::set_Kind
  IL_0007: ret
.end

.method 0x06001BD4 CompiledAvaloniaXaml.XamlIlHelpers::___________________________________________________________
.header 0x3013 4 0x0
  IL_0000: ldsflda 0x04001771  // CompiledAvaloniaXaml.XamlIlHelpers::________________________________________________________
  IL_0005: ldstr 0x70001B29  // "Kind"
  IL_000A: ldftn 0x06001BD2  // CompiledAvaloniaXaml.XamlIlHelpers::_________________________________________________________
  IL_0010: ldftn 0x06001BD3  // CompiledAvaloniaXaml.XamlIlHelpers::__________________________________________________________
  IL_0016: call 0x2B000651  // Avalonia.Markup.Xaml.XamlIl.Runtime.XamlIlRuntimeHelpers::GetTypedPropertyInfoFromPointers
  IL_001B: ret
.end

.method 0x06001BD5 CompiledAvaloniaXaml.XamlIlHelpers::_
.header 0x3013 1 0x0
  IL_0000: ldarg.0
  IL_0001: callvirt 0x06000B68  // RuinaModStudio.Views.QuickJumpEntry::get_Label
  IL_0006: ret
.end

.method 0x06001BD6 CompiledAvaloniaXaml.XamlIlHelpers::__
.header 0x3013 2 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: callvirt 0x06000B69  // RuinaModStudio.Views.QuickJumpEntry::set_Label
  IL_0007: ret
.end

.method 0x06001BD7 CompiledAvaloniaXaml.XamlIlHelpers::___
.header 0x3013 4 0x0
  IL_0000: ldsflda 0x04001772  // CompiledAvaloniaXaml.XamlIlHelpers::____________________________________________________________
  IL_0005: ldstr 0x7002D6B4  // "Label"
  IL_000A: ldftn 0x06001BD5  // CompiledAvaloniaXaml.XamlIlHelpers::_
  IL_0010: ldftn 0x06001BD6  // CompiledAvaloniaXaml.XamlIlHelpers::__
  IL_0016: call 0x2B000651  // Avalonia.Markup.Xaml.XamlIl.Runtime.XamlIlRuntimeHelpers::GetTypedPropertyInfoFromPointers
  IL_001B: ret
.end

.method 0x06001BD8 CompiledAvaloniaXaml.XamlIlHelpers::_____
.header 0x3013 1 0x0
  IL_0000: ldarg.0
  IL_0001: callvirt 0x06000B6A  // RuinaModStudio.Views.QuickJumpEntry::get_Detail
  IL_0006: ret
.end

.method 0x06001BD9 CompiledAvaloniaXaml.XamlIlHelpers::______
.header 0x3013 2 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: callvirt 0x06000B6B  // RuinaModStudio.Views.QuickJumpEntry::set_Detail
  IL_0007: ret
.end

.method 0x06001BDA CompiledAvaloniaXaml.XamlIlHelpers::_______
.header 0x3013 4 0x0
  IL_0000: ldsflda 0x04001773  // CompiledAvaloniaXaml.XamlIlHelpers::____
  IL_0005: ldstr 0x70001B33  // "Detail"
  IL_000A: ldftn 0x06001BD8  // CompiledAvaloniaXaml.XamlIlHelpers::_____
  IL_0010: ldftn 0x06001BD9  // CompiledAvaloniaXaml.XamlIlHelpers::______
  IL_0016: call 0x2B000651  // Avalonia.Markup.Xaml.XamlIl.Runtime.XamlIlRuntimeHelpers::GetTypedPropertyInfoFromPointers
  IL_001B: ret
.end

.method 0x06001BDB CompiledAvaloniaXaml.XamlIlHelpers::__________
.header 0x3013 1 0x0
  IL_0000: ldarg.0
  IL_0001: callvirt 0x06000C3A  // RuinaModStudio.Views.BatchRow::get_Include
  IL_0006: ret
.end

.method 0x06001BDC CompiledAvaloniaXaml.XamlIlHelpers::___________
.header 0x3013 2 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: callvirt 0x06000C3B  // RuinaModStudio.Views.BatchRow::set_Include
  IL_0007: ret
.end

.method 0x06001BDD CompiledAvaloniaXaml.XamlIlHelpers::____________
.header 0x3013 4 0x0
  IL_0000: ldsflda 0x04001774  // CompiledAvaloniaXaml.XamlIlHelpers::_________
  IL_0005: ldstr 0x7002D6F2  // "Include"
  IL_000A: ldftn 0x06001BDB  // CompiledAvaloniaXaml.XamlIlHelpers::__________
  IL_0010: ldftn 0x06001BDC  // CompiledAvaloniaXaml.XamlIlHelpers::___________
  IL_0016: call 0x2B000652  // Avalonia.Markup.Xaml.XamlIl.Runtime.XamlIlRuntimeHelpers::GetTypedPropertyInfoFromPointers
  IL_001B: ret
.end

.method 0x06001BDE CompiledAvaloniaXaml.XamlIlHelpers::______________
.header 0x3013 1 0x0
  IL_0000: ldarg.0
  IL_0001: callvirt 0x06000C3C  // RuinaModStudio.Views.BatchRow::get_Kind
  IL_0006: ret
.end

.method 0x06001BDF CompiledAvaloniaXaml.XamlIlHelpers::_______________
.header 0x3013 4 0x0
  IL_0000: ldsflda 0x04001775  // CompiledAvaloniaXaml.XamlIlHelpers::_____________
  IL_0005: ldstr 0x70001B29  // "Kind"
  IL_000A: ldftn 0x06001BDE  // CompiledAvaloniaXaml.XamlIlHelpers::______________
  IL_0010: ldc.i4.0
  IL_0011: conv.i
  IL_0012: call 0x2B000653  // Avalonia.Markup.Xaml.XamlIl.Runtime.XamlIlRuntimeHelpers::GetTypedPropertyInfoFromPointers
  IL_0017: ret
.end

.method 0x06001BE0 CompiledAvaloniaXaml.XamlIlHelpers::_________________
.header 0x3013 1 0x0
  IL_0000: ldarg.0
  IL_0001: callvirt 0x06000C3D  // RuinaModStudio.Views.BatchRow::get_Id
  IL_0006: ret
.end

.method 0x06001BE1 CompiledAvaloniaXaml.XamlIlHelpers::__________________
.header 0x3013 4 0x0
  IL_0000: ldsflda 0x04001776  // CompiledAvaloniaXaml.XamlIlHelpers::________________
  IL_0005: ldstr 0x70003214  // "Id"
  IL_000A: ldftn 0x06001BE0  // CompiledAvaloniaXaml.XamlIlHelpers::_________________
  IL_0010: ldc.i4.0
  IL_0011: conv.i
  IL_0012: call 0x2B000653  // Avalonia.Markup.Xaml.XamlIl.Runtime.XamlIlRuntimeHelpers::GetTypedPropertyInfoFromPointers
  IL_0017: ret
.end

.method 0x06001BE2 CompiledAvaloniaXaml.XamlIlHelpers::____________________
.header 0x3013 1 0x0
  IL_0000: ldarg.0
  IL_0001: callvirt 0x06000C3E  // RuinaModStudio.Views.BatchRow::get_Name
  IL_0006: ret
.end

.method 0x06001BE3 CompiledAvaloniaXaml.XamlIlHelpers::_____________________
.header 0x3013 4 0x0
  IL_0000: ldsflda 0x04001777  // CompiledAvaloniaXaml.XamlIlHelpers::___________________
  IL_0005: ldstr 0x7000308E  // "Name"
  IL_000A: ldftn 0x06001BE2  // CompiledAvaloniaXaml.XamlIlHelpers::____________________
  IL_0010: ldc.i4.0
  IL_0011: conv.i
  IL_0012: call 0x2B000653  // Avalonia.Markup.Xaml.XamlIl.Runtime.XamlIlRuntimeHelpers::GetTypedPropertyInfoFromPointers
  IL_0017: ret
.end

.method 0x06001BE4 CompiledAvaloniaXaml.XamlIlHelpers::_______________________
.header 0x3013 1 0x0
  IL_0000: ldarg.0
  IL_0001: callvirt 0x06000C3F  // RuinaModStudio.Views.BatchRow::get_Rarity
  IL_0006: ret
.end

.method 0x06001BE5 CompiledAvaloniaXaml.XamlIlHelpers::________________________
.header 0x3013 4 0x0
  IL_0000: ldsflda 0x04001778  // CompiledAvaloniaXaml.XamlIlHelpers::______________________
  IL_0005: ldstr 0x7000321A  // "Rarity"
  IL_000A: ldftn 0x06001BE4  // CompiledAvaloniaXaml.XamlIlHelpers::_______________________
  IL_0010: ldc.i4.0
  IL_0011: conv.i
  IL_0012: call 0x2B000653  // Avalonia.Markup.Xaml.XamlIl.Runtime.XamlIlRuntimeHelpers::GetTypedPropertyInfoFromPointers
  IL_0017: ret
.end

.method 0x06001BE6 CompiledAvaloniaXaml.XamlIlHelpers::__________________________
.header 0x3013 1 0x0
  IL_0000: ldarg.0
  IL_0001: callvirt 0x06000C40  // RuinaModStudio.Views.BatchRow::get_Value
  IL_0006: ret
.end

.method 0x06001BE7 CompiledAvaloniaXaml.XamlIlHelpers::___________________________
.header 0x3013 4 0x0
  IL_0000: ldsflda 0x04001779  // CompiledAvaloniaXaml.XamlIlHelpers::_________________________
  IL_0005: ldstr 0x700034AC  // "Value"
  IL_000A: ldftn 0x06001BE6  // CompiledAvaloniaXaml.XamlIlHelpers::__________________________
  IL_0010: ldc.i4.0
  IL_0011: conv.i
  IL_0012: call 0x2B000653  // Avalonia.Markup.Xaml.XamlIl.Runtime.XamlIlRuntimeHelpers::GetTypedPropertyInfoFromPointers
  IL_0017: ret
.end

.method 0x06001BE8 CompiledAvaloniaXaml.XamlIlHelpers::_____________________________
.header 0x3013 1 0x0
  IL_0000: ldarg.0
  IL_0001: callvirt 0x06000C41  // RuinaModStudio.Views.BatchRow::get_ReplaceBy
  IL_0006: ret
.end

.method 0x06001BE9 CompiledAvaloniaXaml.XamlIlHelpers::______________________________
.header 0x3013 2 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: callvirt 0x06000C42  // RuinaModStudio.Views.BatchRow::set_ReplaceBy
  IL_0007: ret
.end

.method 0x06001BEA CompiledAvaloniaXaml.XamlIlHelpers::_______________________________
.header 0x3013 4 0x0
  IL_0000: ldsflda 0x0400177A  // CompiledAvaloniaXaml.XamlIlHelpers::____________________________
  IL_0005: ldstr 0x7002D702  // "ReplaceBy"
  IL_000A: ldftn 0x06001BE8  // CompiledAvaloniaXaml.XamlIlHelpers::_____________________________
  IL_0010: ldftn 0x06001BE9  // CompiledAvaloniaXaml.XamlIlHelpers::______________________________
  IL_0016: call 0x2B000653  // Avalonia.Markup.Xaml.XamlIl.Runtime.XamlIlRuntimeHelpers::GetTypedPropertyInfoFromPointers
  IL_001B: ret
.end

.method 0x06001BEB CompiledAvaloniaXaml.XamlIlHelpers::_________________________________
.header 0x3013 1 0x0
  IL_0000: ldarg.0
  IL_0001: callvirt 0x06000C43  // RuinaModStudio.Views.BatchRow::get_CanReplace
  IL_0006: ret
.end

.method 0x06001BEC CompiledAvaloniaXaml.XamlIlHelpers::__________________________________
.header 0x3013 2 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: callvirt 0x06000C44  // RuinaModStudio.Views.BatchRow::set_CanReplace
  IL_0007: ret
.end

.method 0x06001BED CompiledAvaloniaXaml.XamlIlHelpers::___________________________________
.header 0x3013 4 0x0
  IL_0000: ldsflda 0x0400177B  // CompiledAvaloniaXaml.XamlIlHelpers::________________________________
  IL_0005: ldstr 0x7002D716  // "CanReplace"
  IL_000A: ldftn 0x06001BEB  // CompiledAvaloniaXaml.XamlIlHelpers::_________________________________
  IL_0010: ldftn 0x06001BEC  // CompiledAvaloniaXaml.XamlIlHelpers::__________________________________
  IL_0016: call 0x2B000652  // Avalonia.Markup.Xaml.XamlIl.Runtime.XamlIlRuntimeHelpers::GetTypedPropertyInfoFromPointers
  IL_001B: ret
.end
