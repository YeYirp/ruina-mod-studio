
.method 0x06001C09 CompiledAvaloniaXaml.!XamlLoader::TryLoad
.header 0x3003 3 0x0
  IL_0000: ldarg.1
  IL_0001: ldstr 0x700003DC  // "avares://RuinaModStudio/App.axaml"
  IL_0006: ldc.i4 5
  IL_000B: call 0x0A0000EA  // System.String::Equals
  IL_0010: brfalse IL_001B
  IL_0015: newobj 0x06000095  // RuinaModStudio.App::.ctor
  IL_001A: ret
  IL_001B: nop
  IL_001C: ldarg.1
  IL_001D: ldstr 0x700015A3  // "avares://RuinaModStudio/Views/CreateProjectWindow.axaml"
  IL_0022: ldc.i4 5
  IL_0027: call 0x0A0000EA  // System.String::Equals
  IL_002C: brfalse IL_0037
  IL_0031: newobj 0x060000DC  // RuinaModStudio.Views.CreateProjectWindow::.ctor
  IL_0036: ret
  IL_0037: nop
  IL_0038: ldarg.1
  IL_0039: ldstr 0x70001C95  // "avares://RuinaModStudio/Views/DiceEditorWindow.axaml"
  IL_003E: ldc.i4 5
  IL_0043: call 0x0A0000EA  // System.String::Equals
  IL_0048: brfalse IL_0053
  IL_004D: newobj 0x0600010A  // RuinaModStudio.Views.DiceEditorWindow::.ctor
  IL_0052: ret
  IL_0053: nop
  IL_0054: ldarg.1
  IL_0055: ldstr 0x700022C2  // "avares://RuinaModStudio/Views/EffectPresetWindow.axaml"
  IL_005A: ldc.i4 5
  IL_005F: call 0x0A0000EA  // System.String::Equals
  IL_0064: brfalse IL_006F
  IL_0069: newobj 0x0600014D  // RuinaModStudio.Views.EffectPresetWindow::.ctor
  IL_006E: ret
  IL_006F: nop
  IL_0070: ldarg.1
  IL_0071: ldstr 0x70002698  // "avares://RuinaModStudio/Views/FeatureWindow.axaml"
  IL_0076: ldc.i4 5
  IL_007B: call 0x0A0000EA  // System.String::Equals
  IL_0080: brfalse IL_008B
  IL_0085: newobj 0x06000163  // RuinaModStudio.Views.FeatureWindow::.ctor
  IL_008A: ret
  IL_008B: nop
  IL_008C: ldarg.1
  IL_008D: ldstr 0x7000B358  // "avares://RuinaModStudio/Views/MainWindow.axaml"
  IL_0092: ldc.i4 5
  IL_0097: call 0x0A0000EA  // System.String::Equals
  IL_009C: brfalse IL_00A7
  IL_00A1: newobj 0x060001A6  // RuinaModStudio.Views.MainWindow::.ctor
  IL_00A6: ret
  IL_00A7: nop
  IL_00A8: ldarg.1
  IL_00A9: ldstr 0x700187FC  // "avares://RuinaModStudio/Views/PassivePickerWindow.axaml"
  IL_00AE: ldc.i4 5
  IL_00B3: call 0x0A0000EA  // System.String::Equals
  IL_00B8: brfalse IL_00C3
  IL_00BD: newobj 0x06000B2C  // RuinaModStudio.Views.PassivePickerWindow::.ctor
  IL_00C2: ret
  IL_00C3: nop
  IL_00C4: ldarg.1
  IL_00C5: ldstr 0x700189D0  // "avares://RuinaModStudio/Views/ProjectSearchWindow.axaml"
  IL_00CA: ldc.i4 5
  IL_00CF: call 0x0A0000EA  // System.String::Equals
  IL_00D4: brfalse IL_00DF
  IL_00D9: newobj 0x06000B42  // RuinaModStudio.Views.ProjectSearchWindow::.ctor
  IL_00DE: ret
  IL_00DF: nop
  IL_00E0: ldarg.1
  IL_00E1: ldstr 0x70018BC0  // "avares://RuinaModStudio/Views/PromptWindow.axaml"
  IL_00E6: ldc.i4 5
  IL_00EB: call 0x0A0000EA  // System.String::Equals
  IL_00F0: brfalse IL_00FB
  IL_00F5: newobj 0x06000B5A  // RuinaModStudio.Views.PromptWindow::.ctor
  IL_00FA: ret
  IL_00FB: nop
  IL_00FC: ldarg.1
  IL_00FD: ldstr 0x70019030  // "avares://RuinaModStudio/Views/QuickJumpWindow.axaml"
  IL_0102: ldc.i4 5
  IL_0107: call 0x0A0000EA  // System.String::Equals
  IL_010C: brfalse IL_0117
  IL_0111: newobj 0x06000B88  // RuinaModStudio.Views.QuickJumpWindow::.ctor
  IL_0116: ret
  IL_0117: nop
  IL_0118: ldarg.1
  IL_0119: ldstr 0x7001966A  // "avares://RuinaModStudio/Views/V10PanelWindow.axaml"
  IL_011E: ldc.i4 5
  IL_0123: call 0x0A0000EA  // System.String::Equals
  IL_0128: brfalse IL_0133
  IL_012D: newobj 0x06000BCA  // RuinaModStudio.Views.V10PanelWindow::.ctor
  IL_0132: ret
  IL_0133: nop
  IL_0134: ldarg.1
  IL_0135: ldstr 0x70019F3A  // "avares://RuinaModStudio/Views/WorkflowWindow.axaml"
  IL_013A: ldc.i4 5
  IL_013F: call 0x0A0000EA  // System.String::Equals
  IL_0144: brfalse IL_014F
  IL_0149: newobj 0x06000C46  // RuinaModStudio.Views.WorkflowWindow::.ctor
  IL_014E: ret
  IL_014F: nop
  IL_0150: ldnull
  IL_0151: ret
.end

.method 0x06001C0A CompiledAvaloniaXaml.!XamlLoader::TryLoad
.header 0x2 8 0x0
  IL_0000: ldnull
  IL_0001: ldarg.0
  IL_0002: call 0x06001C09  // CompiledAvaloniaXaml.!XamlLoader::TryLoad
  IL_0007: ret
.end
