
.method 0x06000145 RuinaModStudio.Views.DraftDrag::Attach
.header 0x3013 5 0x11000035
  IL_0000: newobj 0x06000147  // <>c__DisplayClass0_0::.ctor
  IL_0005: stloc.0
  IL_0006: ldloc.0
  IL_0007: ldarg.s 4
  IL_0009: stfld 0x0400007B  // <>c__DisplayClass0_0::feedback
  IL_000E: ldloc.0
  IL_000F: ldarg.0
  IL_0010: stfld 0x0400007C  // <>c__DisplayClass0_0::surface
  IL_0015: ldloc.0
  IL_0016: ldarg.1
  IL_0017: stfld 0x0400007D  // <>c__DisplayClass0_0::start
  IL_001C: ldloc.0
  IL_001D: ldarg.2
  IL_001E: stfld 0x04000080  // <>c__DisplayClass0_0::target
  IL_0023: ldloc.0
  IL_0024: ldarg.3
  IL_0025: stfld 0x04000081  // <>c__DisplayClass0_0::drop
  IL_002A: ldloc.0
  IL_002B: ldarg.s 5
  IL_002D: stfld 0x04000082  // <>c__DisplayClass0_0::click
  IL_0032: ldloc.0
  IL_0033: ldnull
  IL_0034: stfld 0x04000079  // <>c__DisplayClass0_0::pointer
  IL_0039: ldloc.0
  IL_003A: ldflda 0x0400007F  // <>c__DisplayClass0_0::origin
  IL_003F: initobj 0x010000EF  // Avalonia.Point
  IL_0045: ldloc.0
  IL_0046: ldc.i4.0
  IL_0047: stfld 0x0400007E  // <>c__DisplayClass0_0::source
  IL_004C: ldloc.0
  IL_004D: ldc.i4.0
  IL_004E: stfld 0x0400007A  // <>c__DisplayClass0_0::dragging
  IL_0053: ldloc.0
  IL_0054: ldfld 0x0400007C  // <>c__DisplayClass0_0::surface
  IL_0059: ldsfld 0x0A000202  // Avalonia.Input.InputElement::PointerPressedEvent
  IL_005E: ldloc.0
  IL_005F: ldftn 0x06000149  // <>c__DisplayClass0_0::<Attach>b__1
  IL_0065: newobj 0x0A000203  // ::.ctor
  IL_006A: ldc.i4.2
  IL_006B: ldc.i4.0
  IL_006C: callvirt 0x2B000032  // Avalonia.Interactivity.Interactive::AddHandler
  IL_0071: ldloc.0
  IL_0072: ldfld 0x0400007C  // <>c__DisplayClass0_0::surface
  IL_0077: ldloc.0
  IL_0078: ldftn 0x0600014A  // <>c__DisplayClass0_0::<Attach>b__2
  IL_007E: newobj 0x0A000204  // ::.ctor
  IL_0083: callvirt 0x0A000205  // Avalonia.Input.InputElement::add_PointerMoved
  IL_0088: ldloc.0
  IL_0089: ldfld 0x0400007C  // <>c__DisplayClass0_0::surface
  IL_008E: ldloc.0
  IL_008F: ldftn 0x0600014B  // <>c__DisplayClass0_0::<Attach>b__3
  IL_0095: newobj 0x0A000206  // ::.ctor
  IL_009A: callvirt 0x0A000207  // Avalonia.Input.InputElement::add_PointerReleased
  IL_009F: ldloc.0
  IL_00A0: ldfld 0x0400007C  // <>c__DisplayClass0_0::surface
  IL_00A5: ldloc.0
  IL_00A6: ldftn 0x0600014C  // <>c__DisplayClass0_0::<Attach>b__4
  IL_00AC: newobj 0x0A000208  // ::.ctor
  IL_00B1: callvirt 0x0A000209  // Avalonia.Input.InputElement::add_PointerCaptureLost
  IL_00B6: ret
.end

.method 0x06000146 RuinaModStudio.Views.DraftDrag::Over
.header 0x3013 3 0x11000036
  IL_0000: ldarg.0
  IL_0001: callvirt 0x0A00020A  // Avalonia.Visual::get_IsEffectivelyVisible
  IL_0006: brfalse.s IL_002B
  IL_0008: ldarg.0
  IL_0009: callvirt 0x0A00020B  // Avalonia.Visual::get_Bounds
  IL_000E: stloc.0
  IL_000F: ldloca.s 0
  IL_0011: call 0x0A00020C  // Avalonia.Rect::get_Size
  IL_0016: newobj 0x0A00020D  // Avalonia.Rect::.ctor
  IL_001B: stloc.0
  IL_001C: ldloca.s 0
  IL_001E: ldarg.1
  IL_001F: ldarg.0
  IL_0020: callvirt 0x0A00020E  // Avalonia.Input.PointerEventArgs::GetPosition
  IL_0025: call 0x0A00020F  // Avalonia.Rect::Contains
  IL_002A: ret
  IL_002B: ldc.i4.0
  IL_002C: ret
.end

.method 0x06000148 <>c__DisplayClass0_0::<Attach>g__Clear|0
.header 0x3013 2 0x1100002c
  IL_0000: ldarg.0
  IL_0001: ldnull
  IL_0002: stfld 0x04000079  // <>c__DisplayClass0_0::pointer
  IL_0007: ldarg.0
  IL_0008: ldfld 0x0400007A  // <>c__DisplayClass0_0::dragging
  IL_000D: brfalse.s IL_0023
  IL_000F: ldarg.0
  IL_0010: ldfld 0x0400007B  // <>c__DisplayClass0_0::feedback
  IL_0015: ldloca.s 0
  IL_0017: initobj 0x1B000040
  IL_001D: ldloc.0
  IL_001E: callvirt 0x0A000210  // ::Invoke
  IL_0023: ldarg.0
  IL_0024: ldc.i4.0
  IL_0025: stfld 0x0400007A  // <>c__DisplayClass0_0::dragging
  IL_002A: ret
.end

.method 0x06000149 <>c__DisplayClass0_0::<Attach>b__1
.header 0x3013 3 0x11000037
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04000079  // <>c__DisplayClass0_0::pointer
  IL_0006: brtrue.s IL_0046
  IL_0008: ldarg.2
  IL_0009: ldarg.0
  IL_000A: ldfld 0x0400007C  // <>c__DisplayClass0_0::surface
  IL_000F: callvirt 0x0A000211  // Avalonia.Input.PointerEventArgs::GetCurrentPoint
  IL_0014: stloc.1
  IL_0015: ldloca.s 1
  IL_0017: call 0x0A000212  // Avalonia.Input.PointerPoint::get_Properties
  IL_001C: stloc.2
  IL_001D: ldloca.s 2
  IL_001F: call 0x0A000213  // Avalonia.Input.PointerPointProperties::get_IsLeftButtonPressed
  IL_0024: brfalse.s IL_0046
  IL_0026: ldarg.0
  IL_0027: ldfld 0x0400007D  // <>c__DisplayClass0_0::start
  IL_002C: ldarg.2
  IL_002D: callvirt 0x0A000214  // ::Invoke
  IL_0032: stloc.3
  IL_0033: ldloca.s 3
  IL_0035: call 0x0A0001D8  // ::get_HasValue
  IL_003A: brfalse.s IL_0046
  IL_003C: ldloca.s 3
  IL_003E: call 0x0A0001DA  // ::GetValueOrDefault
  IL_0043: stloc.0
  IL_0044: br.s IL_0047
  IL_0046: ret
  IL_0047: ldarg.0
  IL_0048: ldarg.2
  IL_0049: callvirt 0x0A000215  // Avalonia.Input.PointerEventArgs::get_Pointer
  IL_004E: stfld 0x04000079  // <>c__DisplayClass0_0::pointer
  IL_0053: ldarg.0
  IL_0054: ldloc.0
  IL_0055: stfld 0x0400007E  // <>c__DisplayClass0_0::source
  IL_005A: ldarg.0
  IL_005B: ldarg.2
  IL_005C: ldarg.0
  IL_005D: ldfld 0x0400007C  // <>c__DisplayClass0_0::surface
  IL_0062: callvirt 0x0A00020E  // Avalonia.Input.PointerEventArgs::GetPosition
  IL_0067: stfld 0x0400007F  // <>c__DisplayClass0_0::origin
  IL_006C: ldarg.0
  IL_006D: ldfld 0x04000079  // <>c__DisplayClass0_0::pointer
  IL_0072: ldarg.0
  IL_0073: ldfld 0x0400007C  // <>c__DisplayClass0_0::surface
  IL_0078: callvirt 0x0A000216  // Avalonia.Input.IPointer::Capture
  IL_007D: ldarg.2
  IL_007E: ldc.i4.1
  IL_007F: callvirt 0x0A0001D2  // Avalonia.Interactivity.RoutedEventArgs::set_Handled
  IL_0084: ret
.end

.method 0x0600014A <>c__DisplayClass0_0::<Attach>b__2
.header 0x3013 3 0x11000038
  IL_0000: ldarg.2
  IL_0001: callvirt 0x0A000215  // Avalonia.Input.PointerEventArgs::get_Pointer
  IL_0006: ldarg.0
  IL_0007: ldfld 0x04000079  // <>c__DisplayClass0_0::pointer
  IL_000C: beq.s IL_000F
  IL_000E: ret
  IL_000F: ldarg.2
  IL_0010: ldarg.0
  IL_0011: ldfld 0x0400007C  // <>c__DisplayClass0_0::surface
  IL_0016: callvirt 0x0A00020E  // Avalonia.Input.PointerEventArgs::GetPosition
  IL_001B: ldarg.0
  IL_001C: ldfld 0x0400007F  // <>c__DisplayClass0_0::origin
  IL_0021: call 0x0A000217  // Avalonia.Point::op_Subtraction
  IL_0026: stloc.0
  IL_0027: ldarg.0
  IL_0028: ldfld 0x0400007A  // <>c__DisplayClass0_0::dragging
  IL_002D: brtrue.s IL_0054
  IL_002F: ldloca.s 0
  IL_0031: call 0x0A000218  // Avalonia.Point::get_X
  IL_0036: call 0x0A000219  // System.Math::Abs
  IL_003B: ldloca.s 0
  IL_003D: call 0x0A00021A  // Avalonia.Point::get_Y
  IL_0042: call 0x0A000219  // System.Math::Abs
  IL_0047: add
  IL_0048: ldc.r8 0x1.8000000000000p+2
  IL_0051: bge.un.s IL_0054
  IL_0053: ret
  IL_0054: ldarg.0
  IL_0055: ldc.i4.1
  IL_0056: stfld 0x0400007A  // <>c__DisplayClass0_0::dragging
  IL_005B: ldarg.0
  IL_005C: ldfld 0x0400007B  // <>c__DisplayClass0_0::feedback
  IL_0061: ldarg.0
  IL_0062: ldfld 0x04000080  // <>c__DisplayClass0_0::target
  IL_0067: ldarg.2
  IL_0068: callvirt 0x0A00021B  // ::Invoke
  IL_006D: callvirt 0x0A000210  // ::Invoke
  IL_0072: ldarg.2
  IL_0073: ldc.i4.1
  IL_0074: callvirt 0x0A0001D2  // Avalonia.Interactivity.RoutedEventArgs::set_Handled
  IL_0079: ret
.end

.method 0x0600014B <>c__DisplayClass0_0::<Attach>b__3
.header 0x3013 3 0x11000039
  IL_0000: ldarg.2
  IL_0001: callvirt 0x0A000215  // Avalonia.Input.PointerEventArgs::get_Pointer
  IL_0006: ldarg.0
  IL_0007: ldfld 0x04000079  // <>c__DisplayClass0_0::pointer
  IL_000C: bne.un.s IL_0017
  IL_000E: ldarg.2
  IL_000F: callvirt 0x0A00021C  // Avalonia.Input.PointerReleasedEventArgs::get_InitialPressMouseButton
  IL_0014: ldc.i4.1
  IL_0015: beq.s IL_0018
  IL_0017: ret
  IL_0018: ldarg.0
  IL_0019: ldfld 0x04000080  // <>c__DisplayClass0_0::target
  IL_001E: ldarg.2
  IL_001F: callvirt 0x0A00021B  // ::Invoke
  IL_0024: stloc.0
  IL_0025: ldarg.0
  IL_0026: ldfld 0x0400007A  // <>c__DisplayClass0_0::dragging
  IL_002B: stloc.1
  IL_002C: ldarg.0
  IL_002D: call 0x06000148  // <>c__DisplayClass0_0::<Attach>g__Clear|0
  IL_0032: ldarg.2
  IL_0033: callvirt 0x0A000215  // Avalonia.Input.PointerEventArgs::get_Pointer
  IL_0038: ldnull
  IL_0039: callvirt 0x0A000216  // Avalonia.Input.IPointer::Capture
  IL_003E: ldarg.2
  IL_003F: ldc.i4.1
  IL_0040: callvirt 0x0A0001D2  // Avalonia.Interactivity.RoutedEventArgs::set_Handled
  IL_0045: ldloc.1
  IL_0046: brfalse.s IL_0075
  IL_0048: ldloca.s 0
  IL_004A: call 0x0A0001D8  // ::get_HasValue
  IL_004F: brfalse.s IL_0075
  IL_0051: ldloca.s 0
  IL_0053: call 0x0A0001DA  // ::GetValueOrDefault
  IL_0058: stloc.2
  IL_0059: ldloc.2
  IL_005A: ldarg.0
  IL_005B: ldfld 0x0400007E  // <>c__DisplayClass0_0::source
  IL_0060: beq.s IL_0075
  IL_0062: ldarg.0
  IL_0063: ldfld 0x04000081  // <>c__DisplayClass0_0::drop
  IL_0068: ldarg.0
  IL_0069: ldfld 0x0400007E  // <>c__DisplayClass0_0::source
  IL_006E: ldloc.2
  IL_006F: callvirt 0x0A00021D  // ::Invoke
  IL_0074: ret
  IL_0075: ldloc.1
  IL_0076: brtrue.s IL_00AD
  IL_0078: ldloc.0
  IL_0079: stloc.3
  IL_007A: ldarg.0
  IL_007B: ldfld 0x0400007E  // <>c__DisplayClass0_0::source
  IL_0080: stloc.s 4
  IL_0082: ldloca.s 3
  IL_0084: call 0x0A0001DA  // ::GetValueOrDefault
  IL_0089: ldloc.s 4
  IL_008B: ceq
  IL_008D: ldloca.s 3
  IL_008F: call 0x0A0001D8  // ::get_HasValue
  IL_0094: and
  IL_0095: brfalse.s IL_00AD
  IL_0097: ldarg.0
  IL_0098: ldfld 0x04000082  // <>c__DisplayClass0_0::click
  IL_009D: dup
  IL_009E: brtrue.s IL_00A2
  IL_00A0: pop
  IL_00A1: ret
  IL_00A2: ldarg.0
  IL_00A3: ldfld 0x0400007E  // <>c__DisplayClass0_0::source
  IL_00A8: callvirt 0x0A00021E  // ::Invoke
  IL_00AD: ret
.end

.method 0x0600014C <>c__DisplayClass0_0::<Attach>b__4
.header 0x2 8 0x0
  IL_0000: ldarg.2
  IL_0001: callvirt 0x0A00021F  // Avalonia.Input.PointerCaptureLostEventArgs::get_Pointer
  IL_0006: ldarg.0
  IL_0007: ldfld 0x04000079  // <>c__DisplayClass0_0::pointer
  IL_000C: bne.un.s IL_0014
  IL_000E: ldarg.0
  IL_000F: call 0x06000148  // <>c__DisplayClass0_0::<Attach>g__Clear|0
  IL_0014: ret
.end
