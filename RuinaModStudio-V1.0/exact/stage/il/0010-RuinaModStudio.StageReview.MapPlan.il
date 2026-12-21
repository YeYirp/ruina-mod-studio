
.method 0x0600009B RuinaModStudio.StageReview.MapPlan::Code
.header 0x3013 5 0x11000038
  IL_0000: ldarg.0
  IL_0001: ldfld 0x0400004D  // RuinaModStudio.StageReview.MapPlan::Files
  IL_0006: ldc.i4.6
  IL_0007: call 0x2B000052  // System.Linq.Enumerable::Skip
  IL_000C: ldsfld 0x04000188  // <>c::<>9__4_0
  IL_0011: dup
  IL_0012: brtrue.s IL_002B
  IL_0014: pop
  IL_0015: ldsfld 0x04000187  // <>c::<>9
  IL_001A: ldftn 0x060001D7  // <>c::<Code>b__4_0
  IL_0020: newobj 0x0A00006A  // ::.ctor
  IL_0025: dup
  IL_0026: stsfld 0x04000188  // <>c::<>9__4_0
  IL_002B: call 0x2B000023  // System.Linq.Enumerable::Any
  IL_0030: brtrue.s IL_0039
  IL_0032: ldstr 0x7000015F  // ""
  IL_0037: br.s IL_006A
  IL_0039: ldstr 0x70002807  // "protected override string[] CustomBGMs { get { return new string[]{"
  IL_003E: ldstr 0x7000248C  // ","
  IL_0043: ldc.i4.1
  IL_0044: ldc.i4.3
  IL_0045: call 0x0A000188  // System.Linq.Enumerable::Range
  IL_004A: ldarg.0
  IL_004B: ldftn 0x0600009E  // RuinaModStudio.StageReview.MapPlan::<Code>b__4_1
  IL_0051: newobj 0x0A000200  // ::.ctor
  IL_0056: call 0x2B000053  // System.Linq.Enumerable::Select
  IL_005B: call 0x0A00007A  // System.String::Join
  IL_0060: ldstr 0x70002890  // "}; } }"
  IL_0065: call 0x0A000119  // System.String::Concat
  IL_006A: stloc.0
  IL_006B: ldloca.s 1
  IL_006D: ldc.i4 385
  IL_0072: ldc.i4.s 9
  IL_0074: call 0x0A00007C  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::.ctor
  IL_0079: ldloca.s 1
  IL_007B: ldstr 0x7000289E  // "using CustomMapUtility;\r\npublic sealed class RMSMap_"
  IL_0080: call 0x0A00007D  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_0085: ldloca.s 1
  IL_0087: ldarg.0
  IL_0088: ldfld 0x0400004C  // RuinaModStudio.StageReview.MapPlan::Name
  IL_008D: call 0x0A00007E  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_0092: ldloca.s 1
  IL_0094: ldstr 0x70002908  // " : CustomMapManager {\r\n    "
  IL_0099: call 0x0A00007D  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_009E: ldloca.s 1
  IL_00A0: ldloc.0
  IL_00A1: call 0x0A00007E  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_00A6: ldloca.s 1
  IL_00A8: ldstr 0x70002940  // "\r\n}\r\npublic sealed class PassiveAbility_"
  IL_00AD: call 0x0A00007D  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_00B2: ldloca.s 1
  IL_00B4: ldarg.0
  IL_00B5: ldfld 0x0400004C  // RuinaModStudio.StageReview.MapPlan::Name
  IL_00BA: call 0x0A00007E  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_00BF: ldloca.s 1
  IL_00C1: ldstr 0x70002992  // "_Stage : PassiveAbilityBase {\r\n    public override void OnWaveStart() {\r\n        base.OnWaveStart();\r\n        var handler=CustomMapHandler.GetCMU("
  IL_00C6: call 0x0A00007D  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_00CB: ldloca.s 1
  IL_00CD: ldarg.1
  IL_00CE: call 0x0A00007E  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_00D3: ldloca.s 1
  IL_00D5: ldstr 0x70002AB9  // ");\r\n        handler.InitCustomMap<RMSMap_"
  IL_00DA: call 0x0A00007D  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_00DF: ldloca.s 1
  IL_00E1: ldarg.0
  IL_00E2: ldfld 0x0400004C  // RuinaModStudio.StageReview.MapPlan::Name
  IL_00E7: call 0x0A00007E  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_00EC: ldloca.s 1
  IL_00EE: ldstr 0x70002B0D  // ">(\""
  IL_00F3: call 0x0A00007D  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_00F8: ldloca.s 1
  IL_00FA: ldarg.0
  IL_00FB: ldfld 0x0400004C  // RuinaModStudio.StageReview.MapPlan::Name
  IL_0100: call 0x0A00007E  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_0105: ldloca.s 1
  IL_0107: ldstr 0x70002B15  // "\",false,true,"
  IL_010C: call 0x0A00007D  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_0111: ldloca.s 1
  IL_0113: ldstr 0x7000248C  // ","
  IL_0118: ldarg.0
  IL_0119: ldfld 0x0400004E  // RuinaModStudio.StageReview.MapPlan::Offsets
  IL_011E: ldsfld 0x04000189  // <>c::<>9__4_2
  IL_0123: dup
  IL_0124: brtrue.s IL_013D
  IL_0126: pop
  IL_0127: ldsfld 0x04000187  // <>c::<>9
  IL_012C: ldftn 0x060001D8  // <>c::<Code>b__4_2
  IL_0132: newobj 0x0A000201  // ::.ctor
  IL_0137: dup
  IL_0138: stsfld 0x04000189  // <>c::<>9__4_2
  IL_013D: call 0x2B000054  // System.Linq.Enumerable::Select
  IL_0142: call 0x0A00007A  // System.String::Join
  IL_0147: call 0x0A00007E  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_014C: ldloca.s 1
  IL_014E: ldstr 0x70002B31  // ");\r\n        handler.StartActAsCustomMap<RMSMap_"
  IL_0153: call 0x0A00007D  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_0158: ldloca.s 1
  IL_015A: ldarg.0
  IL_015B: ldfld 0x0400004C  // RuinaModStudio.StageReview.MapPlan::Name
  IL_0160: call 0x0A00007E  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_0165: ldloca.s 1
  IL_0167: ldstr 0x70002B0D  // ">(\""
  IL_016C: call 0x0A00007D  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_0171: ldloca.s 1
  IL_0173: ldarg.0
  IL_0174: ldfld 0x0400004C  // RuinaModStudio.StageReview.MapPlan::Name
  IL_0179: call 0x0A00007E  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_017E: ldloca.s 1
  IL_0180: ldstr 0x70002B91  // "\");\r\n    }\r\n}"
  IL_0185: call 0x0A00007D  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_018A: ldloca.s 1
  IL_018C: call 0x0A000080  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::ToStringAndClear
  IL_0191: ret
.end

.method 0x0600009C RuinaModStudio.StageReview.MapPlan::.ctor
.header 0x3013 4 0x0
  IL_0000: ldarg.0
  IL_0001: ldstr 0x70002BAD  // "RMSHall"
  IL_0006: stfld 0x0400004C  // RuinaModStudio.StageReview.MapPlan::Name
  IL_000B: ldarg.0
  IL_000C: ldstr 0x7000015F  // ""
  IL_0011: ldc.i4.s 9
  IL_0013: call 0x2B000055  // System.Linq.Enumerable::Repeat
  IL_0018: call 0x2B00001C  // System.Linq.Enumerable::ToArray
  IL_001D: stfld 0x0400004D  // RuinaModStudio.StageReview.MapPlan::Files
  IL_0022: ldarg.0
  IL_0023: ldc.i4.6
  IL_0024: newarr 0x010000AE  // System.Double
  IL_0029: dup
  IL_002A: ldtoken 0x0400007C  // <PrivateImplementationDetails>::8D06A1604E85CB088954D30F2C726CFF1AC2E6697C7E3109FB0ADBBE3E43D41C
  IL_002F: call 0x0A000203  // System.Runtime.CompilerServices.RuntimeHelpers::InitializeArray
  IL_0034: stfld 0x0400004E  // RuinaModStudio.StageReview.MapPlan::Offsets
  IL_0039: ldarg.0
  IL_003A: call 0x0A00001A  // System.Object::.ctor
  IL_003F: ret
.end

.method 0x0600009D RuinaModStudio.StageReview.MapPlan::.cctor
.header 0x2 8 0x0
  IL_0000: ldc.i4.6
  IL_0001: newarr 0x0100006A  // System.String
  IL_0006: dup
  IL_0007: ldc.i4.0
  IL_0008: ldstr 0x70002BBD  // "Background"
  IL_000D: stelem.ref
  IL_000E: dup
  IL_000F: ldc.i4.1
  IL_0010: ldstr 0x70002BD3  // "Floor"
  IL_0015: stelem.ref
  IL_0016: dup
  IL_0017: ldc.i4.2
  IL_0018: ldstr 0x70002BDF  // "FloorUnder"
  IL_001D: stelem.ref
  IL_001E: dup
  IL_001F: ldc.i4.3
  IL_0020: ldstr 0x70002BF5  // "Scratch1"
  IL_0025: stelem.ref
  IL_0026: dup
  IL_0027: ldc.i4.4
  IL_0028: ldstr 0x70002C07  // "Scratch2"
  IL_002D: stelem.ref
  IL_002E: dup
  IL_002F: ldc.i4.5
  IL_0030: ldstr 0x70002C19  // "Scratch3"
  IL_0035: stelem.ref
  IL_0036: stsfld 0x0400004F  // RuinaModStudio.StageReview.MapPlan::Layers
  IL_003B: ret
.end

.method 0x0600009E RuinaModStudio.StageReview.MapPlan::<Code>b__4_1
.header 0x2 8 0x0
  IL_0000: ldc.i4.5
  IL_0001: newarr 0x0100006A  // System.String
  IL_0006: dup
  IL_0007: ldc.i4.0
  IL_0008: ldstr 0x70002C2B  // "\""
  IL_000D: stelem.ref
  IL_000E: dup
  IL_000F: ldc.i4.1
  IL_0010: ldarg.0
  IL_0011: ldfld 0x0400004C  // RuinaModStudio.StageReview.MapPlan::Name
  IL_0016: stelem.ref
  IL_0017: dup
  IL_0018: ldc.i4.2
  IL_0019: ldstr 0x70000C4D  // "_"
  IL_001E: stelem.ref
  IL_001F: dup
  IL_0020: ldc.i4.3
  IL_0021: ldarga.s 1
  IL_0023: call 0x0A00018F  // System.Int32::ToString
  IL_0028: stelem.ref
  IL_0029: dup
  IL_002A: ldc.i4.4
  IL_002B: ldstr 0x70002C2F  // ".wav\""
  IL_0030: stelem.ref
  IL_0031: call 0x0A00016A  // System.String::Concat
  IL_0036: ret
.end

.method 0x060001D5 <>c::.cctor
.header 0x2 8 0x0
  IL_0000: newobj 0x060001D6  // <>c::.ctor
  IL_0005: stsfld 0x04000187  // <>c::<>9
  IL_000A: ret
.end

.method 0x060001D6 <>c::.ctor
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x0A00001A  // System.Object::.ctor
  IL_0006: ret
.end

.method 0x060001D7 <>c::<Code>b__4_0
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: ldstr 0x7000015F  // ""
  IL_0006: call 0x0A00004C  // System.String::op_Inequality
  IL_000B: ret
.end

.method 0x060001D8 <>c::<Code>b__4_2
.header 0x2 8 0x0
  IL_0000: ldarga.s 1
  IL_0002: ldstr 0x70003B40  // "0.#######"
  IL_0007: call 0x0A000138  // System.Globalization.CultureInfo::get_InvariantCulture
  IL_000C: call 0x0A00013B  // System.Double::ToString
  IL_0011: ldstr 0x70004500  // "f"
  IL_0016: call 0x0A000088  // System.String::Concat
  IL_001B: ret
.end
