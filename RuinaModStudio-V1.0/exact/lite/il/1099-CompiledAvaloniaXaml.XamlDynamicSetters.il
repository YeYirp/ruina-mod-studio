
.method 0x06001B66 CompiledAvaloniaXaml.XamlDynamicSetters::<>XamlDynamicSetter_1
.header 0x3013 3 0x11000587
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: dup
  IL_0003: brfalse IL_0016
  IL_0008: stloc.0
  IL_0009: ldsfld 0x0A0007ED  // Avalonia.Controls.ToolTip::TipProperty
  IL_000E: ldloc.0
  IL_000F: callvirt 0x0A000122  // Avalonia.AvaloniaObject::Bind
  IL_0014: pop
  IL_0015: ret
  IL_0016: call 0x0A00014B  // Avalonia.Controls.ToolTip::SetTip
  IL_001B: ret
.end
