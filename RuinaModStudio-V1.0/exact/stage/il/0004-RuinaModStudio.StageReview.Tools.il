
.method 0x0600000F RuinaModStudio.StageReview.Tools::Field
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: callvirt 0x0A00002D  // System.Object::GetType
  IL_0006: ldarg.1
  IL_0007: ldc.i4.s 52
  IL_0009: callvirt 0x0A00002E  // System.Type::GetField
  IL_000E: dup
  IL_000F: brtrue.s IL_0015
  IL_0011: pop
  IL_0012: ldnull
  IL_0013: br.s IL_001B
  IL_0015: ldarg.0
  IL_0016: callvirt 0x0A00002F  // System.Reflection.FieldInfo::GetValue
  IL_001B: isinst 0x1B000012
  IL_0020: unbox.any 0x1B000012
  IL_0025: ret
.end

.method 0x06000010 RuinaModStudio.StageReview.Tools::Refresh
.header 0x3013 6 0x11000005
  IL_0000: newobj 0x060000F2  // <>c__DisplayClass4_0::.ctor
  IL_0005: stloc.0
  IL_0006: ldloc.0
  IL_0007: ldarg.0
  IL_0008: stfld 0x04000090  // <>c__DisplayClass4_0::w
  IL_000D: ldloc.0
  IL_000E: ldfld 0x04000090  // <>c__DisplayClass4_0::w
  IL_0013: call 0x06000029  // RuinaModStudio.StageReview.Forge::Attach
  IL_0018: ldloc.0
  IL_0019: ldfld 0x04000090  // <>c__DisplayClass4_0::w
  IL_001E: ldstr 0x700000B3  // "_service"
  IL_0023: call 0x2B000001  // RuinaModStudio.StageReview.Tools::Field
  IL_0028: stloc.1
  IL_0029: ldloc.1
  IL_002A: brfalse.s IL_003D
  IL_002C: ldsfld 0x04000008  // RuinaModStudio.StageReview.Tools::Flags
  IL_0031: ldloc.1
  IL_0032: callvirt 0x0A000030  // ::GetOrCreateValue
  IL_0037: ldarg.2
  IL_0038: stfld 0x0400007D  // Switch::On
  IL_003D: ldloc.0
  IL_003E: ldfld 0x04000090  // <>c__DisplayClass4_0::w
  IL_0043: ldstr 0x700000C5  // "StoryOrderTools"
  IL_0048: call 0x2B000002  // RuinaModStudio.StageReview.Tools::Field
  IL_004D: stloc.2
  IL_004E: ldloc.2
  IL_004F: brtrue.s IL_0052
  IL_0051: ret
  IL_0052: ldloc.2
  IL_0053: callvirt 0x0A000031  // Avalonia.Controls.Panel::get_Children
  IL_0058: call 0x2B000003  // System.Linq.Enumerable::OfType
  IL_005D: ldsfld 0x0400007F  // <>c::<>9__4_0
  IL_0062: dup
  IL_0063: brtrue.s IL_007C
  IL_0065: pop
  IL_0066: ldsfld 0x0400007E  // <>c::<>9
  IL_006B: ldftn 0x060000E1  // <>c::<Refresh>b__4_0
  IL_0071: newobj 0x0A000033  // ::.ctor
  IL_0076: dup
  IL_0077: stsfld 0x0400007F  // <>c::<>9__4_0
  IL_007C: call 0x2B000004  // System.Linq.Enumerable::FirstOrDefault
  IL_0081: stloc.3
  IL_0082: ldloc.3
  IL_0083: brtrue IL_011D
  IL_0088: ldarg.1
  IL_0089: brtrue.s IL_008C
  IL_008B: ret
  IL_008C: newobj 0x0A000035  // Avalonia.Controls.Button::.ctor
  IL_0091: dup
  IL_0092: ldstr 0x700000E5  // "CompositionProof"
  IL_0097: callvirt 0x0A000036  // Avalonia.StyledElement::set_Name
  IL_009C: dup
  IL_009D: ldstr 0x70000107  // "构图预览"
  IL_00A2: callvirt 0x0A000037  // Avalonia.Controls.ContentControl::set_Content
  IL_00A7: dup
  IL_00A8: ldc.r8 0x1.0000000000000p+1
  IL_00B1: ldc.r8 0x0.0p+0
  IL_00BA: ldc.r8 0x1.0000000000000p+1
  IL_00C3: ldc.r8 0x1.8000000000000p+1
  IL_00CC: newobj 0x0A000038  // Avalonia.Thickness::.ctor
  IL_00D1: callvirt 0x0A000039  // Avalonia.Layout.Layoutable::set_Margin
  IL_00D6: dup
  IL_00D7: ldc.r8 0x1.4000000000000p+3
  IL_00E0: ldc.r8 0x1.4000000000000p+2
  IL_00E9: newobj 0x0A00003A  // Avalonia.Thickness::.ctor
  IL_00EE: callvirt 0x0A00003B  // Avalonia.Controls.Primitives.TemplatedControl::set_Padding
  IL_00F3: stloc.3
  IL_00F4: ldloc.3
  IL_00F5: ldstr 0x70000111  // "从选中对白查看左右站位、背景继承、人物退场与界面遮挡。可切换比例。"
  IL_00FA: call 0x0A00003C  // Avalonia.Controls.ToolTip::SetTip
  IL_00FF: ldloc.3
  IL_0100: ldloc.0
  IL_0101: ldftn 0x060000F3  // <>c__DisplayClass4_0::<Refresh>b__1
  IL_0107: newobj 0x0A00003D  // ::.ctor
  IL_010C: callvirt 0x0A00003E  // Avalonia.Controls.Button::add_Click
  IL_0111: ldloc.2
  IL_0112: callvirt 0x0A000031  // Avalonia.Controls.Panel::get_Children
  IL_0117: ldloc.3
  IL_0118: callvirt 0x0A00003F  // ::Add
  IL_011D: ldloc.3
  IL_011E: ldarg.1
  IL_011F: callvirt 0x0A000040  // Avalonia.Visual::set_IsVisible
  IL_0124: ret
.end

.method 0x06000011 RuinaModStudio.StageReview.Tools::Open
.header 0x3013 2 0x11000006
  IL_0000: ldloca.s 0
  IL_0002: call 0x0A000041  // System.Runtime.CompilerServices.AsyncVoidMethodBuilder::Create
  IL_0007: stfld 0x0400009A  // <Open>d__5::<>t__builder
  IL_000C: ldloca.s 0
  IL_000E: ldarg.0
  IL_000F: stfld 0x0400009B  // <Open>d__5::w
  IL_0014: ldloca.s 0
  IL_0016: ldc.i4.m1
  IL_0017: stfld 0x04000099  // <Open>d__5::<>1__state
  IL_001C: ldloca.s 0
  IL_001E: ldflda 0x0400009A  // <Open>d__5::<>t__builder
  IL_0023: ldloca.s 0
  IL_0025: call 0x2B000005  // System.Runtime.CompilerServices.AsyncVoidMethodBuilder::Start
  IL_002A: ret
.end

.method 0x06000012 RuinaModStudio.StageReview.Tools::Local
.header 0x3013 5 0x11000007
  IL_0000: ldarg.1
  IL_0001: call 0x0A000043  // System.String::IsNullOrWhiteSpace
  IL_0006: brtrue.s IL_0024
  IL_0008: ldarg.1
  IL_0009: call 0x0A000044  // System.IO.Path::IsPathRooted
  IL_000E: brtrue.s IL_0024
  IL_0010: ldarg.1
  IL_0011: ldc.i4.2
  IL_0012: newarr 0x01000077  // System.Char
  IL_0017: dup
  IL_0018: ldc.i4.0
  IL_0019: ldc.i4.s 58
  IL_001B: stelem.i2
  IL_001C: callvirt 0x0A000045  // System.String::IndexOfAny
  IL_0021: ldc.i4.0
  IL_0022: blt.s IL_0026
  IL_0024: ldnull
  IL_0025: ret
  IL_0026: ldarg.0
  IL_0027: call 0x0A000046  // System.IO.Path::GetFullPath
  IL_002C: stloc.0
  IL_002D: ldarg.1
  IL_002E: ldc.i4.s 92
  IL_0030: ldc.i4.s 47
  IL_0032: callvirt 0x0A000047  // System.String::Replace
  IL_0037: ldc.i4.s 47
  IL_0039: ldc.i4.0
  IL_003A: callvirt 0x0A000048  // System.String::Split
  IL_003F: stloc.1
  IL_0040: ldc.i4.0
  IL_0041: stloc.2
  IL_0042: br.s IL_00B6
  IL_0044: ldloc.1
  IL_0045: ldloc.2
  IL_0046: ldelem.ref
  IL_0047: stloc.3
  IL_0048: ldloc.3
  IL_0049: callvirt 0x0A000049  // System.String::get_Length
  IL_004E: brfalse.s IL_0088
  IL_0050: ldloc.3
  IL_0051: ldstr 0x70000155  // "."
  IL_0056: call 0x0A00004A  // System.String::op_Equality
  IL_005B: brtrue.s IL_0088
  IL_005D: ldloc.3
  IL_005E: ldstr 0x70000159  // ".."
  IL_0063: call 0x0A00004A  // System.String::op_Equality
  IL_0068: brtrue.s IL_0088
  IL_006A: ldloc.3
  IL_006B: ldc.i4.2
  IL_006C: newarr 0x01000077  // System.Char
  IL_0071: dup
  IL_0072: ldc.i4.0
  IL_0073: ldc.i4.s 32
  IL_0075: stelem.i2
  IL_0076: dup
  IL_0077: ldc.i4.1
  IL_0078: ldc.i4.s 46
  IL_007A: stelem.i2
  IL_007B: callvirt 0x0A00004B  // System.String::TrimEnd
  IL_0080: ldloc.3
  IL_0081: call 0x0A00004C  // System.String::op_Inequality
  IL_0086: brfalse.s IL_008A
  IL_0088: ldnull
  IL_0089: ret
  IL_008A: ldloc.0
  IL_008B: ldloc.3
  IL_008C: call 0x0A00004D  // System.IO.Path::Combine
  IL_0091: stloc.0
  IL_0092: ldloc.0
  IL_0093: call 0x0A00004E  // System.IO.File::Exists
  IL_0098: brtrue.s IL_00A2
  IL_009A: ldloc.0
  IL_009B: call 0x0A00004F  // System.IO.Directory::Exists
  IL_00A0: brfalse.s IL_00B0
  IL_00A2: ldloc.0
  IL_00A3: call 0x0A000050  // System.IO.File::GetAttributes
  IL_00A8: ldc.i4 1024
  IL_00AD: and
  IL_00AE: brfalse.s IL_00B2
  IL_00B0: ldnull
  IL_00B1: ret
  IL_00B2: ldloc.2
  IL_00B3: ldc.i4.1
  IL_00B4: add
  IL_00B5: stloc.2
  IL_00B6: ldloc.2
  IL_00B7: ldloc.1
  IL_00B8: ldlen
  IL_00B9: conv.i4
  IL_00BA: blt.s IL_0044
  IL_00BC: ldloc.0
  IL_00BD: call 0x0A00004E  // System.IO.File::Exists
  IL_00C2: brtrue.s IL_00C6
  IL_00C4: ldnull
  IL_00C5: ret
  IL_00C6: ldloc.0
  IL_00C7: ret
.end

.method 0x06000013 RuinaModStudio.StageReview.Tools::Read
.header 0x301b 4 0x11000008
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: call 0x06000012  // RuinaModStudio.StageReview.Tools::Local
  IL_0007: stloc.0
  IL_0008: ldloc.0
  IL_0009: brtrue.s IL_000D
  IL_000B: ldnull
  IL_000C: ret
  IL_000D: ldloc.0
  IL_000E: call 0x0A000051  // System.IO.File::OpenRead
  IL_0013: stloc.1
  IL_0014: ldloc.1
  IL_0015: newobj 0x0A000052  // System.Xml.XmlReaderSettings::.ctor
  IL_001A: dup
  IL_001B: ldc.i4.0
  IL_001C: callvirt 0x0A000053  // System.Xml.XmlReaderSettings::set_DtdProcessing
  IL_0021: dup
  IL_0022: ldnull
  IL_0023: callvirt 0x0A000054  // System.Xml.XmlReaderSettings::set_XmlResolver
  IL_0028: dup
  IL_0029: ldc.i4 8388608
  IL_002E: conv.i8
  IL_002F: callvirt 0x0A000055  // System.Xml.XmlReaderSettings::set_MaxCharactersInDocument
  IL_0034: call 0x0A000056  // System.Xml.XmlReader::Create
  IL_0039: stloc.2
  IL_003A: ldloc.2
  IL_003B: ldc.i4.4
  IL_003C: call 0x0A000057  // System.Xml.Linq.XElement::Load
  IL_0041: stloc.3
  IL_0042: leave.s IL_0058
  IL_0044: ldloc.2
  IL_0045: brfalse.s IL_004D
  IL_0047: ldloc.2
  IL_0048: callvirt 0x0A000011  // System.IDisposable::Dispose
  IL_004D: endfinally
  IL_004E: ldloc.1
  IL_004F: brfalse.s IL_0057
  IL_0051: ldloc.1
  IL_0052: callvirt 0x0A000011  // System.IDisposable::Dispose
  IL_0057: endfinally
  IL_0058: ldloc.3
  IL_0059: ret
.eh.small 2 58 10 68 10 0
.eh.small 2 20 58 78 10 0
.end

.method 0x06000014 RuinaModStudio.StageReview.Tools::Attr
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: call 0x0A000058  // System.Xml.Linq.XName::op_Implicit
  IL_0007: callvirt 0x0A000059  // System.Xml.Linq.XElement::Attribute
  IL_000C: call 0x0A00005A  // System.Xml.Linq.XAttribute::op_Explicit
  IL_0011: dup
  IL_0012: brtrue.s IL_001A
  IL_0014: pop
  IL_0015: ldstr 0x7000015F  // ""
  IL_001A: callvirt 0x0A00005B  // System.String::Trim
  IL_001F: ret
.end

.method 0x06000015 RuinaModStudio.StageReview.Tools::Review
.header 0x301b 5 0x11000009
  IL_0000: ldsfld 0x04000008  // RuinaModStudio.StageReview.Tools::Flags
  IL_0005: ldarg.1
  IL_0006: ldloca.s 0
  IL_0008: callvirt 0x0A00005C  // ::TryGetValue
  IL_000D: brfalse.s IL_0019
  IL_000F: ldloc.0
  IL_0010: ldfld 0x0400007D  // Switch::On
  IL_0015: brtrue.s IL_0019
  IL_0017: ldarg.0
  IL_0018: ret
  IL_0019: ldarg.0
  IL_001A: call 0x2B000006  // System.Linq.Enumerable::ToList
  IL_001F: stloc.1
  IL_0020: newobj 0x060000F4  // <>c__DisplayClass9_0::.ctor
  IL_0025: stloc.2
  IL_0026: ldarg.2
  IL_0027: callvirt 0x0A00005E  // RuinaModStudio.Models.ModProject::get_RootPath
  IL_002C: stloc.3
  IL_002D: ldloc.2
  IL_002E: ldloc.3
  IL_002F: ldstr 0x70000161  // "StageModInfo.xml"
  IL_0034: call 0x06000013  // RuinaModStudio.StageReview.Tools::Read
  IL_0039: dup
  IL_003A: brtrue.s IL_0040
  IL_003C: pop
  IL_003D: ldnull
  IL_003E: br.s IL_004F
  IL_0040: ldstr 0x70000183  // "InvitationFile"
  IL_0045: call 0x0A000058  // System.Xml.Linq.XName::op_Implicit
  IL_004A: call 0x0A00005F  // System.Xml.Linq.XContainer::Element
  IL_004F: stfld 0x04000091  // <>c__DisplayClass9_0::manifest
  IL_0054: ldloc.2
  IL_0055: ldstr 0x700001A1  // "Stage"
  IL_005A: ldstr 0x700001AD  // "StageInfo.xml"
  IL_005F: callvirt 0x060000F5  // <>c__DisplayClass9_0::<Review>g__Data|0
  IL_0064: stloc.s 4
  IL_0066: ldloc.2
  IL_0067: ldstr 0x700001C9  // "EnemyUnit"
  IL_006C: ldstr 0x700001DD  // "EnemyUnitInfo.xml"
  IL_0071: callvirt 0x060000F5  // <>c__DisplayClass9_0::<Review>g__Data|0
  IL_0076: stloc.s 5
  IL_0078: ldloc.2
  IL_0079: ldstr 0x70000201  // "Dialog"
  IL_007E: ldstr 0x7000020F  // "Combat_Dialog.xml"
  IL_0083: callvirt 0x060000F5  // <>c__DisplayClass9_0::<Review>g__Data|0
  IL_0088: stloc.s 6
  IL_008A: ldloc.3
  IL_008B: ldloc.s 4
  IL_008D: call 0x06000013  // RuinaModStudio.StageReview.Tools::Read
  IL_0092: stloc.s 7
  IL_0094: ldloc.3
  IL_0095: ldloc.s 5
  IL_0097: call 0x06000013  // RuinaModStudio.StageReview.Tools::Read
  IL_009C: stloc.s 8
  IL_009E: ldloc.3
  IL_009F: ldloc.s 6
  IL_00A1: call 0x06000013  // RuinaModStudio.StageReview.Tools::Read
  IL_00A6: stloc.s 9
  IL_00A8: ldloc.s 7
  IL_00AA: brfalse.s IL_00B4
  IL_00AC: ldloc.s 8
  IL_00AE: brfalse.s IL_00B4
  IL_00B0: ldloc.s 9
  IL_00B2: brtrue.s IL_00BC
  IL_00B4: ldloc.1
  IL_00B5: stloc.s 11
  IL_00B7: leave IL_061C
  IL_00BC: ldloc.2
  IL_00BD: ldloc.s 8
  IL_00BF: ldstr 0x70000233  // "Enemy"
  IL_00C4: call 0x0A000058  // System.Xml.Linq.XName::op_Implicit
  IL_00C9: callvirt 0x0A000060  // System.Xml.Linq.XContainer::Elements
  IL_00CE: ldsfld 0x04000080  // <>c::<>9__9_1
  IL_00D3: dup
  IL_00D4: brtrue.s IL_00ED
  IL_00D6: pop
  IL_00D7: ldsfld 0x0400007E  // <>c::<>9
  IL_00DC: ldftn 0x060000E2  // <>c::<Review>b__9_1
  IL_00E2: newobj 0x0A000061  // ::.ctor
  IL_00E7: dup
  IL_00E8: stsfld 0x04000080  // <>c::<>9__9_1
  IL_00ED: call 0x2B000007  // System.Linq.Enumerable::Where
  IL_00F2: ldsfld 0x04000081  // <>c::<>9__9_2
  IL_00F7: dup
  IL_00F8: brtrue.s IL_0111
  IL_00FA: pop
  IL_00FB: ldsfld 0x0400007E  // <>c::<>9
  IL_0100: ldftn 0x060000E3  // <>c::<Review>b__9_2
  IL_0106: newobj 0x0A000063  // ::.ctor
  IL_010B: dup
  IL_010C: stsfld 0x04000081  // <>c::<>9__9_2
  IL_0111: ldsfld 0x04000082  // <>c::<>9__9_3
  IL_0116: dup
  IL_0117: brtrue.s IL_0130
  IL_0119: pop
  IL_011A: ldsfld 0x0400007E  // <>c::<>9
  IL_011F: ldftn 0x060000E4  // <>c::<Review>b__9_3
  IL_0125: newobj 0x0A000063  // ::.ctor
  IL_012A: dup
  IL_012B: stsfld 0x04000082  // <>c::<>9__9_3
  IL_0130: call 0x2B000008  // System.Linq.Enumerable::ToLookup
  IL_0135: stfld 0x04000092  // <>c__DisplayClass9_0::books
  IL_013A: ldloc.2
  IL_013B: ldloc.s 9
  IL_013D: ldstr 0x7000023F  // "Character"
  IL_0142: call 0x0A000058  // System.Xml.Linq.XName::op_Implicit
  IL_0147: callvirt 0x0A000060  // System.Xml.Linq.XContainer::Elements
  IL_014C: ldsfld 0x04000083  // <>c::<>9__9_4
  IL_0151: dup
  IL_0152: brtrue.s IL_016B
  IL_0154: pop
  IL_0155: ldsfld 0x0400007E  // <>c::<>9
  IL_015A: ldftn 0x060000E5  // <>c::<Review>b__9_4
  IL_0160: newobj 0x0A000063  // ::.ctor
  IL_0165: dup
  IL_0166: stsfld 0x04000083  // <>c::<>9__9_4
  IL_016B: call 0x2B000009  // System.Linq.Enumerable::ToLookup
  IL_0170: stfld 0x04000093  // <>c__DisplayClass9_0::lines
  IL_0175: newobj 0x0A000066  // ::.ctor
  IL_017A: stloc.s 10
  IL_017C: ldloc.s 7
  IL_017E: ldstr 0x700001A1  // "Stage"
  IL_0183: call 0x0A000058  // System.Xml.Linq.XName::op_Implicit
  IL_0188: callvirt 0x0A000060  // System.Xml.Linq.XContainer::Elements
  IL_018D: callvirt 0x0A000067  // ::GetEnumerator
  IL_0192: stloc.s 12
  IL_0194: br IL_0581
  IL_0199: ldloc.s 12
  IL_019B: callvirt 0x0A000068  // ::get_Current
  IL_01A0: stloc.s 13
  IL_01A2: ldc.i4.0
  IL_01A3: stloc.s 14
  IL_01A5: ldloc.s 13
  IL_01A7: ldstr 0x70000253  // "Wave"
  IL_01AC: call 0x0A000058  // System.Xml.Linq.XName::op_Implicit
  IL_01B1: callvirt 0x0A000060  // System.Xml.Linq.XContainer::Elements
  IL_01B6: callvirt 0x0A000067  // ::GetEnumerator
  IL_01BB: stloc.s 15
  IL_01BD: br IL_0567
  IL_01C2: ldloc.s 15
  IL_01C4: callvirt 0x0A000068  // ::get_Current
  IL_01C9: stloc.s 16
  IL_01CB: ldloc.s 14
  IL_01CD: ldc.i4.1
  IL_01CE: add
  IL_01CF: stloc.s 14
  IL_01D1: ldloc.s 16
  IL_01D3: ldstr 0x7000025D  // "Unit"
  IL_01D8: call 0x0A000058  // System.Xml.Linq.XName::op_Implicit
  IL_01DD: callvirt 0x0A000060  // System.Xml.Linq.XContainer::Elements
  IL_01E2: ldsfld 0x04000084  // <>c::<>9__9_5
  IL_01E7: dup
  IL_01E8: brtrue.s IL_0201
  IL_01EA: pop
  IL_01EB: ldsfld 0x0400007E  // <>c::<>9
  IL_01F0: ldftn 0x060000E6  // <>c::<Review>b__9_5
  IL_01F6: newobj 0x0A000061  // ::.ctor
  IL_01FB: dup
  IL_01FC: stsfld 0x04000084  // <>c::<>9__9_5
  IL_0201: call 0x2B000007  // System.Linq.Enumerable::Where
  IL_0206: ldsfld 0x04000085  // <>c::<>9__9_6
  IL_020B: dup
  IL_020C: brtrue.s IL_0225
  IL_020E: pop
  IL_020F: ldsfld 0x0400007E  // <>c::<>9
  IL_0214: ldftn 0x060000E7  // <>c::<Review>b__9_6
  IL_021A: newobj 0x0A000063  // ::.ctor
  IL_021F: dup
  IL_0220: stsfld 0x04000085  // <>c::<>9__9_6
  IL_0225: call 0x2B00000A  // System.Linq.Enumerable::Select
  IL_022A: ldloc.2
  IL_022B: ldfld 0x04000094  // <>c__DisplayClass9_0::<>9__7
  IL_0230: dup
  IL_0231: brtrue.s IL_024B
  IL_0233: pop
  IL_0234: ldloc.2
  IL_0235: ldloc.2
  IL_0236: ldftn 0x060000F6  // <>c__DisplayClass9_0::<Review>b__7
  IL_023C: newobj 0x0A00006A  // ::.ctor
  IL_0241: dup
  IL_0242: stloc.s 18
  IL_0244: stfld 0x04000094  // <>c__DisplayClass9_0::<>9__7
  IL_0249: ldloc.s 18
  IL_024B: call 0x2B00000B  // System.Linq.Enumerable::Where
  IL_0250: ldloc.2
  IL_0251: ldfld 0x04000095  // <>c__DisplayClass9_0::<>9__8
  IL_0256: dup
  IL_0257: brtrue.s IL_0271
  IL_0259: pop
  IL_025A: ldloc.2
  IL_025B: ldloc.2
  IL_025C: ldftn 0x060000F7  // <>c__DisplayClass9_0::<Review>b__8
  IL_0262: newobj 0x0A00006B  // ::.ctor
  IL_0267: dup
  IL_0268: stloc.s 19
  IL_026A: stfld 0x04000095  // <>c__DisplayClass9_0::<>9__8
  IL_026F: ldloc.s 19
  IL_0271: call 0x2B00000C  // System.Linq.Enumerable::Select
  IL_0276: ldsfld 0x04000086  // <>c::<>9__9_9
  IL_027B: dup
  IL_027C: brtrue.s IL_0295
  IL_027E: pop
  IL_027F: ldsfld 0x0400007E  // <>c::<>9
  IL_0284: ldftn 0x060000E8  // <>c::<Review>b__9_9
  IL_028A: newobj 0x0A00006C  // ::.ctor
  IL_028F: dup
  IL_0290: stsfld 0x04000086  // <>c::<>9__9_9
  IL_0295: call 0x2B00000D  // System.Linq.Enumerable::Where
  IL_029A: call 0x2B00000E  // System.Linq.Enumerable::ToArray
  IL_029F: stloc.s 17
  IL_02A1: ldloc.s 17
  IL_02A3: ldlen
  IL_02A4: conv.i4
  IL_02A5: ldc.i4.2
  IL_02A6: blt IL_0567
  IL_02AB: ldc.i4.3
  IL_02AC: newarr 0x1B00001F
  IL_02B1: dup
  IL_02B2: ldc.i4.0
  IL_02B3: ldstr 0x70000267  // "START_BATTLE"
  IL_02B8: ldstr 0x70000281  // "开场"
  IL_02BD: newobj 0x0A00006E  // ::.ctor
  IL_02C2: stelem 0x1B00001F
  IL_02C7: dup
  IL_02C8: ldc.i4.1
  IL_02C9: ldstr 0x70000287  // "COLLEAGUE_DEATH"
  IL_02CE: ldstr 0x700002A7  // "同伴阵亡"
  IL_02D3: newobj 0x0A00006E  // ::.ctor
  IL_02D8: stelem 0x1B00001F
  IL_02DD: dup
  IL_02DE: ldc.i4.2
  IL_02DF: ldstr 0x700002B1  // "BATTLE_VICTORY"
  IL_02E4: ldstr 0x700002CF  // "胜利"
  IL_02E9: newobj 0x0A00006E  // ::.ctor
  IL_02EE: stelem 0x1B00001F
  IL_02F3: stloc.s 20
  IL_02F5: ldc.i4.0
  IL_02F6: stloc.s 21
  IL_02F8: br IL_055C
  IL_02FD: newobj 0x060000F8  // <>c__DisplayClass9_1::.ctor
  IL_0302: stloc.s 22
  IL_0304: ldloc.s 22
  IL_0306: ldloc.2
  IL_0307: stfld 0x04000097  // <>c__DisplayClass9_1::CS$<>8__locals1
  IL_030C: ldloc.s 20
  IL_030E: ldloc.s 21
  IL_0310: ldelem 0x1B00001F
  IL_0315: stloc.s 24
  IL_0317: ldloc.s 22
  IL_0319: ldloc.s 24
  IL_031B: ldfld 0x0A00006F  // ::Item1
  IL_0320: stfld 0x04000096  // <>c__DisplayClass9_1::kind
  IL_0325: ldloc.s 24
  IL_0327: ldfld 0x0A000070  // ::Item2
  IL_032C: stloc.s 23
  IL_032E: ldloc.s 17
  IL_0330: ldloc.s 22
  IL_0332: ldftn 0x060000F9  // <>c__DisplayClass9_1::<Review>b__10
  IL_0338: newobj 0x0A000071  // ::.ctor
  IL_033D: call 0x2B00000F  // System.Linq.Enumerable::Select
  IL_0342: ldsfld 0x0400008B  // <>c::<>9__9_16
  IL_0347: dup
  IL_0348: brtrue.s IL_0361
  IL_034A: pop
  IL_034B: ldsfld 0x0400007E  // <>c::<>9
  IL_0350: ldftn 0x060000ED  // <>c::<Review>b__9_16
  IL_0356: newobj 0x0A000072  // ::.ctor
  IL_035B: dup
  IL_035C: stsfld 0x0400008B  // <>c::<>9__9_16
  IL_0361: call 0x2B000010  // System.Linq.Enumerable::Where
  IL_0366: ldsfld 0x0400008C  // <>c::<>9__9_17
  IL_036B: dup
  IL_036C: brtrue.s IL_0385
  IL_036E: pop
  IL_036F: ldsfld 0x0400007E  // <>c::<>9
  IL_0374: ldftn 0x060000EE  // <>c::<Review>b__9_17
  IL_037A: newobj 0x0A000073  // ::.ctor
  IL_037F: dup
  IL_0380: stsfld 0x0400008C  // <>c::<>9__9_17
  IL_0385: call 0x2B000011  // System.Linq.Enumerable::GroupBy
  IL_038A: ldsfld 0x0400008D  // <>c::<>9__9_18
  IL_038F: dup
  IL_0390: brtrue.s IL_03A9
  IL_0392: pop
  IL_0393: ldsfld 0x0400007E  // <>c::<>9
  IL_0398: ldftn 0x060000EF  // <>c::<Review>b__9_18
  IL_039E: newobj 0x0A000075  // ::.ctor
  IL_03A3: dup
  IL_03A4: stsfld 0x0400008D  // <>c::<>9__9_18
  IL_03A9: call 0x2B000012  // System.Linq.Enumerable::Where
  IL_03AE: callvirt 0x0A000076  // ::GetEnumerator
  IL_03B3: stloc.s 25
  IL_03B5: br IL_053C
  IL_03BA: ldloc.s 25
  IL_03BC: callvirt 0x0A000077  // ::get_Current
  IL_03C1: stloc.s 26
  IL_03C3: ldloc.s 22
  IL_03C5: ldfld 0x04000096  // <>c__DisplayClass9_1::kind
  IL_03CA: ldstr 0x70000287  // "COLLEAGUE_DEATH"
  IL_03CF: call 0x0A00004A  // System.String::op_Equality
  IL_03D4: brfalse.s IL_03E0
  IL_03D6: ldloc.s 17
  IL_03D8: ldlen
  IL_03D9: conv.i4
  IL_03DA: ldc.i4.3
  IL_03DB: blt IL_053C
  IL_03E0: ldstr 0x700002D5  // "、"
  IL_03E5: ldloc.s 26
  IL_03E7: ldsfld 0x0400008E  // <>c::<>9__9_19
  IL_03EC: dup
  IL_03ED: brtrue.s IL_0406
  IL_03EF: pop
  IL_03F0: ldsfld 0x0400007E  // <>c::<>9
  IL_03F5: ldftn 0x060000F0  // <>c::<Review>b__9_19
  IL_03FB: newobj 0x0A000073  // ::.ctor
  IL_0400: dup
  IL_0401: stsfld 0x0400008E  // <>c::<>9__9_19
  IL_0406: call 0x2B000013  // System.Linq.Enumerable::Select
  IL_040B: call 0x2B000014  // System.Linq.Enumerable::Distinct
  IL_0410: ldc.i4.6
  IL_0411: call 0x2B000015  // System.Linq.Enumerable::Take
  IL_0416: call 0x0A00007A  // System.String::Join
  IL_041B: stloc.s 27
  IL_041D: ldloc.s 26
  IL_041F: ldsfld 0x0400008F  // <>c::<>9__9_20
  IL_0424: dup
  IL_0425: brtrue.s IL_043E
  IL_0427: pop
  IL_0428: ldsfld 0x0400007E  // <>c::<>9
  IL_042D: ldftn 0x060000F1  // <>c::<Review>b__9_20
  IL_0433: newobj 0x0A000073  // ::.ctor
  IL_0438: dup
  IL_0439: stsfld 0x0400008F  // <>c::<>9__9_20
  IL_043E: call 0x2B000013  // System.Linq.Enumerable::Select
  IL_0443: call 0x2B000014  // System.Linq.Enumerable::Distinct
  IL_0448: call 0x2B000016  // System.Linq.Enumerable::Count
  IL_044D: ldc.i4.1
  IL_044E: beq.s IL_0457
  IL_0450: ldstr 0x700002D9  // "请为各核心改写台词，或为该时机添加不同候选句。"
  IL_0455: br.s IL_045C
  IL_0457: ldstr 0x70000309  // "游戏按核心书页读取台词。要让每人说不同的话，请分别复制敌方核心和同编号牌组，再给每个核心填写独立台词。"
  IL_045C: stloc.s 28
  IL_045E: ldc.i4.s 30
  IL_0460: ldc.i4.6
  IL_0461: newobj 0x0A00007C  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::.ctor
  IL_0466: stloc.s 30
  IL_0468: ldloca.s 30
  IL_046A: ldstr 0x70000371  // "接待 "
  IL_046F: call 0x0A00007D  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_0474: ldloca.s 30
  IL_0476: ldloc.s 13
  IL_0478: ldstr 0x70000379  // "id"
  IL_047D: call 0x06000014  // RuinaModStudio.StageReview.Tools::Attr
  IL_0482: call 0x0A00007E  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_0487: ldloca.s 30
  IL_0489: ldstr 0x7000037F  // " 第 "
  IL_048E: call 0x0A00007D  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_0493: ldloca.s 30
  IL_0495: ldloc.s 14
  IL_0497: call 0x2B000017  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_049C: ldloca.s 30
  IL_049E: ldstr 0x70000387  // " 波有 "
  IL_04A3: call 0x0A00007D  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_04A8: ldloca.s 30
  IL_04AA: ldloc.s 26
  IL_04AC: call 0x2B000018  // System.Linq.Enumerable::Count
  IL_04B1: call 0x2B000017  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_04B6: ldloca.s 30
  IL_04B8: ldstr 0x70000391  // " 位来宾的"
  IL_04BD: call 0x0A00007D  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_04C2: ldloca.s 30
  IL_04C4: ldloc.s 23
  IL_04C6: call 0x0A00007E  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_04CB: ldloca.s 30
  IL_04CD: ldstr 0x7000039D  // "台词相同且只有一句（核心 "
  IL_04D2: call 0x0A00007D  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_04D7: ldloca.s 30
  IL_04D9: ldloc.s 27
  IL_04DB: call 0x0A00007E  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_04E0: ldloca.s 30
  IL_04E2: ldstr 0x700003B9  // "）。"
  IL_04E7: call 0x0A00007D  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_04EC: ldloca.s 30
  IL_04EE: ldloc.s 28
  IL_04F0: call 0x0A00007E  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_04F5: ldloca.s 30
  IL_04F7: call 0x0A000080  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::ToStringAndClear
  IL_04FC: stloc.s 29
  IL_04FE: ldloc.s 10
  IL_0500: ldloc.s 29
  IL_0502: callvirt 0x0A000081  // ::Add
  IL_0507: brfalse.s IL_0529
  IL_0509: ldloc.1
  IL_050A: ldstr 0x700003BF  // "warning"
  IL_050F: ldloc.s 29
  IL_0511: ldloc.s 4
  IL_0513: ldloc.s 16
  IL_0515: callvirt 0x0A000082  // System.Xml.IXmlLineInfo::get_LineNumber
  IL_051A: newobj 0x0A000083  // ::.ctor
  IL_051F: newobj 0x0A000084  // RuinaModStudio.Services.ValidationFinding::.ctor
  IL_0524: callvirt 0x0A000085  // ::Add
  IL_0529: ldloc.s 10
  IL_052B: callvirt 0x0A000086  // ::get_Count
  IL_0530: ldc.i4.s 40
  IL_0532: blt.s IL_053C
  IL_0534: ldloc.1
  IL_0535: stloc.s 11
  IL_0537: leave IL_061C
  IL_053C: ldloc.s 25
  IL_053E: callvirt 0x0A000012  // System.Collections.IEnumerator::MoveNext
  IL_0543: brtrue IL_03BA
  IL_0548: leave.s IL_0556
  IL_054A: ldloc.s 25
  IL_054C: brfalse.s IL_0555
  IL_054E: ldloc.s 25
  IL_0550: callvirt 0x0A000011  // System.IDisposable::Dispose
  IL_0555: endfinally
  IL_0556: ldloc.s 21
  IL_0558: ldc.i4.1
  IL_0559: add
  IL_055A: stloc.s 21
  IL_055C: ldloc.s 21
  IL_055E: ldloc.s 20
  IL_0560: ldlen
  IL_0561: conv.i4
  IL_0562: blt IL_02FD
  IL_0567: ldloc.s 15
  IL_0569: callvirt 0x0A000012  // System.Collections.IEnumerator::MoveNext
  IL_056E: brtrue IL_01C2
  IL_0573: leave.s IL_0581
  IL_0575: ldloc.s 15
  IL_0577: brfalse.s IL_0580
  IL_0579: ldloc.s 15
  IL_057B: callvirt 0x0A000011  // System.IDisposable::Dispose
  IL_0580: endfinally
  IL_0581: ldloc.s 12
  IL_0583: callvirt 0x0A000012  // System.Collections.IEnumerator::MoveNext
  IL_0588: brtrue IL_0199
  IL_058D: leave.s IL_059B
  IL_058F: ldloc.s 12
  IL_0591: brfalse.s IL_059A
  IL_0593: ldloc.s 12
  IL_0595: callvirt 0x0A000011  // System.IDisposable::Dispose
  IL_059A: endfinally
  IL_059B: leave.s IL_061A
  IL_059D: isinst 0x01000024  // System.Exception
  IL_05A2: dup
  IL_05A3: brtrue.s IL_05A9
  IL_05A5: pop
  IL_05A6: ldc.i4.0
  IL_05A7: br.s IL_05E5
  IL_05A9: stloc.s 31
  IL_05AB: ldloc.s 31
  IL_05AD: isinst 0x01000083  // System.IO.IOException
  IL_05B2: brtrue.s IL_05D8
  IL_05B4: ldloc.s 31
  IL_05B6: isinst 0x01000084  // System.Xml.XmlException
  IL_05BB: brtrue.s IL_05D8
  IL_05BD: ldloc.s 31
  IL_05BF: isinst 0x01000085  // System.UnauthorizedAccessException
  IL_05C4: brtrue.s IL_05D8
  IL_05C6: ldloc.s 31
  IL_05C8: isinst 0x01000086  // System.ArgumentException
  IL_05CD: brtrue.s IL_05D8
  IL_05CF: ldloc.s 31
  IL_05D1: isinst 0x01000087  // System.NotSupportedException
  IL_05D6: brfalse.s IL_05DD
  IL_05D8: ldc.i4.1
  IL_05D9: stloc.s 32
  IL_05DB: br.s IL_05E0
  IL_05DD: ldc.i4.0
  IL_05DE: stloc.s 32
  IL_05E0: ldloc.s 32
  IL_05E2: ldc.i4.0
  IL_05E3: cgt.un
  IL_05E5: endfilter
  IL_05E7: pop
  IL_05E8: ldloc.1
  IL_05E9: ldstr 0x700003BF  // "warning"
  IL_05EE: ldstr 0x700003CF  // "未完成同波台词复核。"
  IL_05F3: ldloc.s 31
  IL_05F5: callvirt 0x0A000087  // System.Exception::get_Message
  IL_05FA: call 0x0A000088  // System.String::Concat
  IL_05FF: ldstr 0x70000161  // "StageModInfo.xml"
  IL_0604: ldloca.s 33
  IL_0606: initobj 0x1B000026
  IL_060C: ldloc.s 33
  IL_060E: newobj 0x0A000084  // RuinaModStudio.Services.ValidationFinding::.ctor
  IL_0613: callvirt 0x0A000085  // ::Add
  IL_0618: leave.s IL_061A
  IL_061A: ldloc.1
  IL_061B: ret
  IL_061C: ldloc.s 11
  IL_061E: ret
.eh.fat 2 949 405 1354 12 0
.eh.fat 2 445 952 1397 12 0
.eh.fat 2 404 1019 1423 12 0
.eh.fat 1 32 1405 1511 51 1437
.end

.method 0x06000016 RuinaModStudio.StageReview.Tools::.cctor
.header 0x2 8 0x0
  IL_0000: newobj 0x0A000089  // ::.ctor
  IL_0005: stsfld 0x04000008  // RuinaModStudio.StageReview.Tools::Flags
  IL_000A: ret
.end

.method 0x060000DE Switch::.ctor
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldc.i4.1
  IL_0002: stfld 0x0400007D  // Switch::On
  IL_0007: ldarg.0
  IL_0008: call 0x0A00001A  // System.Object::.ctor
  IL_000D: ret
.end

.method 0x060000DF <>c::.cctor
.header 0x2 8 0x0
  IL_0000: newobj 0x060000E0  // <>c::.ctor
  IL_0005: stsfld 0x0400007E  // <>c::<>9
  IL_000A: ret
.end

.method 0x060000E0 <>c::.ctor
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x0A00001A  // System.Object::.ctor
  IL_0006: ret
.end

.method 0x060000E1 <>c::<Refresh>b__4_0
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: callvirt 0x0A000204  // Avalonia.StyledElement::get_Name
  IL_0006: ldstr 0x700000E5  // "CompositionProof"
  IL_000B: call 0x0A00004A  // System.String::op_Equality
  IL_0010: ret
.end

.method 0x060000E2 <>c::<Review>b__9_1
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: ldstr 0x70001B6A  // "BookId"
  IL_0006: call 0x0A000058  // System.Xml.Linq.XName::op_Implicit
  IL_000B: callvirt 0x0A000060  // System.Xml.Linq.XContainer::Elements
  IL_0010: call 0x2B000058  // System.Linq.Enumerable::Count
  IL_0015: ldc.i4.1
  IL_0016: ceq
  IL_0018: ret
.end

.method 0x060000E3 <>c::<Review>b__9_2
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: ldstr 0x700005EB  // "ID"
  IL_0006: call 0x06000014  // RuinaModStudio.StageReview.Tools::Attr
  IL_000B: ret
.end

.method 0x060000E4 <>c::<Review>b__9_3
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: ldstr 0x70001B6A  // "BookId"
  IL_0006: call 0x0A000058  // System.Xml.Linq.XName::op_Implicit
  IL_000B: callvirt 0x0A00005F  // System.Xml.Linq.XContainer::Element
  IL_0010: callvirt 0x0A0000F5  // System.Xml.Linq.XElement::get_Value
  IL_0015: callvirt 0x0A00005B  // System.String::Trim
  IL_001A: ret
.end

.method 0x060000E5 <>c::<Review>b__9_4
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: ldstr 0x700005EB  // "ID"
  IL_0006: call 0x06000014  // RuinaModStudio.StageReview.Tools::Attr
  IL_000B: ret
.end

.method 0x060000E6 <>c::<Review>b__9_5
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: ldstr 0x70003A8A  // "Pid"
  IL_0006: call 0x06000014  // RuinaModStudio.StageReview.Tools::Attr
  IL_000B: call 0x0A000043  // System.String::IsNullOrWhiteSpace
  IL_0010: brfalse.s IL_0023
  IL_0012: ldarg.1
  IL_0013: ldstr 0x70003A92  // "pid"
  IL_0018: call 0x06000014  // RuinaModStudio.StageReview.Tools::Attr
  IL_001D: call 0x0A000043  // System.String::IsNullOrWhiteSpace
  IL_0022: ret
  IL_0023: ldc.i4.0
  IL_0024: ret
.end

.method 0x060000E7 <>c::<Review>b__9_6
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: callvirt 0x0A0000F5  // System.Xml.Linq.XElement::get_Value
  IL_0006: callvirt 0x0A00005B  // System.String::Trim
  IL_000B: ret
.end

.method 0x060000E8 <>c::<Review>b__9_9
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: ldfld 0x0A000070  // ::Item2
  IL_0006: callvirt 0x0A000049  // System.String::get_Length
  IL_000B: ldc.i4.0
  IL_000C: cgt
  IL_000E: ret
.end

.method 0x060000E9 <>c::<Review>b__9_11
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: ldstr 0x70001B82  // "Type"
  IL_0006: call 0x0A000058  // System.Xml.Linq.XName::op_Implicit
  IL_000B: callvirt 0x0A000060  // System.Xml.Linq.XContainer::Elements
  IL_0010: ret
.end

.method 0x060000EA <>c::<Review>b__9_13
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: ldstr 0x70001C46  // "BattleDialog"
  IL_0006: call 0x0A000058  // System.Xml.Linq.XName::op_Implicit
  IL_000B: callvirt 0x0A000060  // System.Xml.Linq.XContainer::Elements
  IL_0010: ret
.end

.method 0x060000EB <>c::<Review>b__9_14
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: callvirt 0x0A0000F5  // System.Xml.Linq.XElement::get_Value
  IL_0006: callvirt 0x0A00005B  // System.String::Trim
  IL_000B: ret
.end

.method 0x060000EC <>c::<Review>b__9_15
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: callvirt 0x0A000049  // System.String::get_Length
  IL_0006: ldc.i4.0
  IL_0007: cgt
  IL_0009: ret
.end

.method 0x060000ED <>c::<Review>b__9_16
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: ldfld 0x0A000205  // ::Item3
  IL_0006: ldlen
  IL_0007: conv.i4
  IL_0008: ldc.i4.1
  IL_0009: ceq
  IL_000B: ret
.end

.method 0x060000EE <>c::<Review>b__9_17
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: ldfld 0x0A000205  // ::Item3
  IL_0006: ldc.i4.0
  IL_0007: ldelem.ref
  IL_0008: ret
.end

.method 0x060000EF <>c::<Review>b__9_18
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: call 0x2B000018  // System.Linq.Enumerable::Count
  IL_0006: ldc.i4.1
  IL_0007: cgt
  IL_0009: ret
.end

.method 0x060000F0 <>c::<Review>b__9_19
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: ldfld 0x0A000206  // ::Item2
  IL_0006: ret
.end

.method 0x060000F1 <>c::<Review>b__9_20
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: ldfld 0x0A000206  // ::Item2
  IL_0006: ret
.end

.method 0x060000F2 <>c__DisplayClass4_0::.ctor
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x0A00001A  // System.Object::.ctor
  IL_0006: ret
.end

.method 0x060000F3 <>c__DisplayClass4_0::<Refresh>b__1
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04000090  // <>c__DisplayClass4_0::w
  IL_0006: call 0x06000011  // RuinaModStudio.StageReview.Tools::Open
  IL_000B: ret
.end

.method 0x060000F4 <>c__DisplayClass9_0::.ctor
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x0A00001A  // System.Object::.ctor
  IL_0006: ret
.end

.method 0x060000F5 <>c__DisplayClass9_0::<Review>g__Data|0
.header 0x3013 5 0x11000033
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04000091  // <>c__DisplayClass9_0::manifest
  IL_0006: dup
  IL_0007: brtrue.s IL_000D
  IL_0009: pop
  IL_000A: ldnull
  IL_000B: br.s IL_0018
  IL_000D: ldarg.1
  IL_000E: call 0x0A000058  // System.Xml.Linq.XName::op_Implicit
  IL_0013: call 0x0A00005F  // System.Xml.Linq.XContainer::Element
  IL_0018: stloc.0
  IL_0019: ldloc.0
  IL_001A: brtrue.s IL_001F
  IL_001C: ldnull
  IL_001D: br.s IL_002F
  IL_001F: ldloc.0
  IL_0020: ldstr 0x70000E4F  // "Exist"
  IL_0025: call 0x0A000058  // System.Xml.Linq.XName::op_Implicit
  IL_002A: call 0x0A000059  // System.Xml.Linq.XElement::Attribute
  IL_002F: call 0x0A00005A  // System.Xml.Linq.XAttribute::op_Explicit
  IL_0034: ldstr 0x70000E5B  // "false"
  IL_0039: ldc.i4.5
  IL_003A: call 0x0A000100  // System.String::Equals
  IL_003F: brfalse.s IL_0047
  IL_0041: ldstr 0x7000015F  // ""
  IL_0046: ret
  IL_0047: ldloc.0
  IL_0048: brtrue.s IL_004D
  IL_004A: ldnull
  IL_004B: br.s IL_008C
  IL_004D: ldloc.0
  IL_004E: ldstr 0x70000E73  // "Path"
  IL_0053: call 0x0A000058  // System.Xml.Linq.XName::op_Implicit
  IL_0058: call 0x0A00005F  // System.Xml.Linq.XContainer::Element
  IL_005D: dup
  IL_005E: brtrue.s IL_0064
  IL_0060: pop
  IL_0061: ldnull
  IL_0062: br.s IL_008C
  IL_0064: call 0x0A0000F5  // System.Xml.Linq.XElement::get_Value
  IL_0069: callvirt 0x0A00005B  // System.String::Trim
  IL_006E: ldc.i4.2
  IL_006F: newarr 0x01000077  // System.Char
  IL_0074: dup
  IL_0075: ldc.i4.0
  IL_0076: ldc.i4.s 92
  IL_0078: stelem.i2
  IL_0079: dup
  IL_007A: ldc.i4.1
  IL_007B: ldc.i4.s 47
  IL_007D: stelem.i2
  IL_007E: callvirt 0x0A000174  // System.String::TrimStart
  IL_0083: ldc.i4.s 92
  IL_0085: ldc.i4.s 47
  IL_0087: callvirt 0x0A000047  // System.String::Replace
  IL_008C: dup
  IL_008D: brtrue.s IL_009B
  IL_008F: pop
  IL_0090: ldstr 0x70000E7D  // "Data/"
  IL_0095: ldarg.2
  IL_0096: call 0x0A000088  // System.String::Concat
  IL_009B: ret
.end

.method 0x060000F6 <>c__DisplayClass9_0::<Review>b__7
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04000092  // <>c__DisplayClass9_0::books
  IL_0006: ldarg.1
  IL_0007: callvirt 0x0A000207  // ::get_Item
  IL_000C: call 0x2B000016  // System.Linq.Enumerable::Count
  IL_0011: ldc.i4.1
  IL_0012: ceq
  IL_0014: ret
.end

.method 0x060000F7 <>c__DisplayClass9_0::<Review>b__8
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: ldarg.0
  IL_0002: ldfld 0x04000092  // <>c__DisplayClass9_0::books
  IL_0007: ldarg.1
  IL_0008: callvirt 0x0A000207  // ::get_Item
  IL_000D: call 0x2B000059  // System.Linq.Enumerable::First
  IL_0012: newobj 0x0A00006E  // ::.ctor
  IL_0017: ret
.end

.method 0x060000F8 <>c__DisplayClass9_1::.ctor
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x0A00001A  // System.Object::.ctor
  IL_0006: ret
.end

.method 0x060000F9 <>c__DisplayClass9_1::<Review>b__10
.header 0x3013 6 0x1100003c
  IL_0000: ldarg.1
  IL_0001: ldfld 0x0A00006F  // ::Item1
  IL_0006: ldarg.1
  IL_0007: ldfld 0x0A000070  // ::Item2
  IL_000C: ldarg.0
  IL_000D: ldfld 0x04000097  // <>c__DisplayClass9_1::CS$<>8__locals1
  IL_0012: ldfld 0x04000093  // <>c__DisplayClass9_0::lines
  IL_0017: ldarg.1
  IL_0018: ldfld 0x0A000070  // ::Item2
  IL_001D: callvirt 0x0A000209  // ::get_Item
  IL_0022: ldsfld 0x04000087  // <>c::<>9__9_11
  IL_0027: dup
  IL_0028: brtrue.s IL_0041
  IL_002A: pop
  IL_002B: ldsfld 0x0400007E  // <>c::<>9
  IL_0030: ldftn 0x060000E9  // <>c::<Review>b__9_11
  IL_0036: newobj 0x0A00020A  // ::.ctor
  IL_003B: dup
  IL_003C: stsfld 0x04000087  // <>c::<>9__9_11
  IL_0041: call 0x2B00005A  // System.Linq.Enumerable::SelectMany
  IL_0046: ldarg.0
  IL_0047: ldfld 0x04000098  // <>c__DisplayClass9_1::<>9__12
  IL_004C: dup
  IL_004D: brtrue.s IL_0065
  IL_004F: pop
  IL_0050: ldarg.0
  IL_0051: ldarg.0
  IL_0052: ldftn 0x060000FA  // <>c__DisplayClass9_1::<Review>b__12
  IL_0058: newobj 0x0A000061  // ::.ctor
  IL_005D: dup
  IL_005E: stloc.0
  IL_005F: stfld 0x04000098  // <>c__DisplayClass9_1::<>9__12
  IL_0064: ldloc.0
  IL_0065: call 0x2B000007  // System.Linq.Enumerable::Where
  IL_006A: ldsfld 0x04000088  // <>c::<>9__9_13
  IL_006F: dup
  IL_0070: brtrue.s IL_0089
  IL_0072: pop
  IL_0073: ldsfld 0x0400007E  // <>c::<>9
  IL_0078: ldftn 0x060000EA  // <>c::<Review>b__9_13
  IL_007E: newobj 0x0A00020A  // ::.ctor
  IL_0083: dup
  IL_0084: stsfld 0x04000088  // <>c::<>9__9_13
  IL_0089: call 0x2B00005A  // System.Linq.Enumerable::SelectMany
  IL_008E: ldsfld 0x04000089  // <>c::<>9__9_14
  IL_0093: dup
  IL_0094: brtrue.s IL_00AD
  IL_0096: pop
  IL_0097: ldsfld 0x0400007E  // <>c::<>9
  IL_009C: ldftn 0x060000EB  // <>c::<Review>b__9_14
  IL_00A2: newobj 0x0A000063  // ::.ctor
  IL_00A7: dup
  IL_00A8: stsfld 0x04000089  // <>c::<>9__9_14
  IL_00AD: call 0x2B00000A  // System.Linq.Enumerable::Select
  IL_00B2: ldsfld 0x0400008A  // <>c::<>9__9_15
  IL_00B7: dup
  IL_00B8: brtrue.s IL_00D1
  IL_00BA: pop
  IL_00BB: ldsfld 0x0400007E  // <>c::<>9
  IL_00C0: ldftn 0x060000EC  // <>c::<Review>b__9_15
  IL_00C6: newobj 0x0A00006A  // ::.ctor
  IL_00CB: dup
  IL_00CC: stsfld 0x0400008A  // <>c::<>9__9_15
  IL_00D1: call 0x2B00000B  // System.Linq.Enumerable::Where
  IL_00D6: call 0x2B000014  // System.Linq.Enumerable::Distinct
  IL_00DB: ldc.i4.2
  IL_00DC: call 0x2B000015  // System.Linq.Enumerable::Take
  IL_00E1: call 0x2B00001C  // System.Linq.Enumerable::ToArray
  IL_00E6: newobj 0x0A00020C  // ::.ctor
  IL_00EB: ret
.end

.method 0x060000FA <>c__DisplayClass9_1::<Review>b__12
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: ldstr 0x700005EB  // "ID"
  IL_0006: call 0x06000014  // RuinaModStudio.StageReview.Tools::Attr
  IL_000B: ldarg.0
  IL_000C: ldfld 0x04000096  // <>c__DisplayClass9_1::kind
  IL_0011: call 0x0A00004A  // System.String::op_Equality
  IL_0016: ret
.end

.method 0x060000FB <Open>d__5::MoveNext
.header 0x301b 6 0x1100003d
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04000099  // <Open>d__5::<>1__state
  IL_0006: stloc.0
  IL_0007: ldloc.0
  IL_0008: pop
  IL_0009: nop
  IL_000A: ldloc.0
  IL_000B: brfalse IL_00E0
  IL_0010: ldarg.0
  IL_0011: ldfld 0x0400009B  // <Open>d__5::w
  IL_0016: ldstr 0x70003A9A  // "_story"
  IL_001B: call 0x2B00005B  // RuinaModStudio.StageReview.Tools::Field
  IL_0020: stloc.1
  IL_0021: ldloc.1
  IL_0022: brfalse IL_0170
  IL_0027: ldarg.0
  IL_0028: ldfld 0x0400009B  // <Open>d__5::w
  IL_002D: ldstr 0x70000D07  // "_project"
  IL_0032: call 0x2B00005C  // RuinaModStudio.StageReview.Tools::Field
  IL_0037: stloc.2
  IL_0038: ldloc.2
  IL_0039: brfalse IL_0170
  IL_003E: ldloc.1
  IL_003F: callvirt 0x0A00002D  // System.Object::GetType
  IL_0044: ldstr 0x70003AA8  // "Text"
  IL_0049: ldc.i4.s 52
  IL_004B: callvirt 0x0A00016F  // System.Type::GetProperty
  IL_0050: dup
  IL_0051: brtrue.s IL_0057
  IL_0053: pop
  IL_0054: ldnull
  IL_0055: br.s IL_005D
  IL_0057: ldloc.1
  IL_0058: call 0x0A000170  // System.Reflection.PropertyInfo::GetValue
  IL_005D: isinst 0x01000016  // System.Xml.Linq.XElement
  IL_0062: stloc.3
  IL_0063: ldloc.3
  IL_0064: brfalse IL_0170
  IL_0069: ldloc.1
  IL_006A: callvirt 0x0A00002D  // System.Object::GetType
  IL_006F: ldstr 0x70003AB2  // "Effect"
  IL_0074: ldc.i4.s 52
  IL_0076: callvirt 0x0A00016F  // System.Type::GetProperty
  IL_007B: dup
  IL_007C: brtrue.s IL_0082
  IL_007E: pop
  IL_007F: ldnull
  IL_0080: br.s IL_0088
  IL_0082: ldloc.1
  IL_0083: call 0x0A000170  // System.Reflection.PropertyInfo::GetValue
  IL_0088: isinst 0x01000016  // System.Xml.Linq.XElement
  IL_008D: stloc.s 4
  IL_008F: ldloc.s 4
  IL_0091: brfalse IL_0170
  IL_0096: ldloc.3
  IL_0097: ldstr 0x70000201  // "Dialog"
  IL_009C: call 0x0A000058  // System.Xml.Linq.XName::op_Implicit
  IL_00A1: callvirt 0x0A0000AB  // System.Xml.Linq.XContainer::Descendants
  IL_00A6: call 0x2B00005D  // System.Linq.Enumerable::Any
  IL_00AB: brfalse IL_0170
  IL_00B0: ldarg.0
  IL_00B1: ldloc.2
  IL_00B2: callvirt 0x0A00005E  // RuinaModStudio.Models.ModProject::get_RootPath
  IL_00B7: ldloc.3
  IL_00B8: ldloc.s 4
  IL_00BA: ldarg.0
  IL_00BB: ldfld 0x0400009B  // <Open>d__5::w
  IL_00C0: ldstr 0x70003AC0  // "StoryLines"
  IL_00C5: call 0x2B00005E  // RuinaModStudio.StageReview.Tools::Field
  IL_00CA: dup
  IL_00CB: brtrue.s IL_00D1
  IL_00CD: pop
  IL_00CE: ldc.i4.0
  IL_00CF: br.s IL_00D6
  IL_00D1: call 0x0A0000F3  // Avalonia.Controls.Primitives.SelectingItemsControl::get_SelectedIndex
  IL_00D6: newobj 0x0600001C  // RuinaModStudio.StageReview.Preview::.ctor
  IL_00DB: stfld 0x0400009C  // <Open>d__5::<proof>5__2
  IL_00E0: nop
  IL_00E1: ldloc.0
  IL_00E2: brfalse.s IL_0129
  IL_00E4: ldarg.0
  IL_00E5: ldfld 0x0400009C  // <Open>d__5::<proof>5__2
  IL_00EA: ldarg.0
  IL_00EB: ldfld 0x0400009B  // <Open>d__5::w
  IL_00F0: callvirt 0x0A00020D  // Avalonia.Controls.Window::ShowDialog
  IL_00F5: callvirt 0x0A00020E  // System.Threading.Tasks.Task::GetAwaiter
  IL_00FA: stloc.s 5
  IL_00FC: ldloca.s 5
  IL_00FE: call 0x0A00020F  // System.Runtime.CompilerServices.TaskAwaiter::get_IsCompleted
  IL_0103: brtrue.s IL_0146
  IL_0105: ldarg.0
  IL_0106: ldc.i4.0
  IL_0107: dup
  IL_0108: stloc.0
  IL_0109: stfld 0x04000099  // <Open>d__5::<>1__state
  IL_010E: ldarg.0
  IL_010F: ldloc.s 5
  IL_0111: stfld 0x0400009D  // <Open>d__5::<>u__1
  IL_0116: ldarg.0
  IL_0117: ldflda 0x0400009A  // <Open>d__5::<>t__builder
  IL_011C: ldloca.s 5
  IL_011E: ldarg.0
  IL_011F: call 0x2B00005F  // System.Runtime.CompilerServices.AsyncVoidMethodBuilder::AwaitUnsafeOnCompleted
  IL_0124: leave IL_01F4
  IL_0129: ldarg.0
  IL_012A: ldfld 0x0400009D  // <Open>d__5::<>u__1
  IL_012F: stloc.s 5
  IL_0131: ldarg.0
  IL_0132: ldflda 0x0400009D  // <Open>d__5::<>u__1
  IL_0137: initobj 0x0100002C  // System.Runtime.CompilerServices.TaskAwaiter
  IL_013D: ldarg.0
  IL_013E: ldc.i4.m1
  IL_013F: dup
  IL_0140: stloc.0
  IL_0141: stfld 0x04000099  // <Open>d__5::<>1__state
  IL_0146: ldloca.s 5
  IL_0148: call 0x0A000211  // System.Runtime.CompilerServices.TaskAwaiter::GetResult
  IL_014D: leave.s IL_0167
  IL_014F: ldloc.0
  IL_0150: ldc.i4.0
  IL_0151: bge.s IL_0166
  IL_0153: ldarg.0
  IL_0154: ldfld 0x0400009C  // <Open>d__5::<proof>5__2
  IL_0159: brfalse.s IL_0166
  IL_015B: ldarg.0
  IL_015C: ldfld 0x0400009C  // <Open>d__5::<proof>5__2
  IL_0161: callvirt 0x0A000011  // System.IDisposable::Dispose
  IL_0166: endfinally
  IL_0167: ldarg.0
  IL_0168: ldnull
  IL_0169: stfld 0x0400009C  // <Open>d__5::<proof>5__2
  IL_016E: br.s IL_0192
  IL_0170: ldarg.0
  IL_0171: ldfld 0x0400009B  // <Open>d__5::w
  IL_0176: ldstr 0x70003AD6  // "StoryNotice"
  IL_017B: call 0x2B000060  // RuinaModStudio.StageReview.Tools::Field
  IL_0180: stloc.s 6
  IL_0182: ldloc.s 6
  IL_0184: brfalse.s IL_0192
  IL_0186: ldloc.s 6
  IL_0188: ldstr 0x70003AEE  // "先在剧情页打开剧本，选择一句对白后再预览。"
  IL_018D: callvirt 0x0A00008D  // Avalonia.Controls.TextBlock::set_Text
  IL_0192: leave.s IL_01C6
  IL_0194: stloc.s 7
  IL_0196: ldarg.0
  IL_0197: ldfld 0x0400009B  // <Open>d__5::w
  IL_019C: ldstr 0x70003AD6  // "StoryNotice"
  IL_01A1: call 0x2B000060  // RuinaModStudio.StageReview.Tools::Field
  IL_01A6: stloc.s 8
  IL_01A8: ldloc.s 8
  IL_01AA: brfalse.s IL_01C4
  IL_01AC: ldloc.s 8
  IL_01AE: ldstr 0x70003B1A  // "构图预览暂不可用。"
  IL_01B3: ldloc.s 7
  IL_01B5: callvirt 0x0A000087  // System.Exception::get_Message
  IL_01BA: call 0x0A000088  // System.String::Concat
  IL_01BF: callvirt 0x0A00008D  // Avalonia.Controls.TextBlock::set_Text
  IL_01C4: leave.s IL_01C6
  IL_01C6: leave.s IL_01E1
  IL_01C8: stloc.s 9
  IL_01CA: ldarg.0
  IL_01CB: ldc.i4.s -2
  IL_01CD: stfld 0x04000099  // <Open>d__5::<>1__state
  IL_01D2: ldarg.0
  IL_01D3: ldflda 0x0400009A  // <Open>d__5::<>t__builder
  IL_01D8: ldloc.s 9
  IL_01DA: call 0x0A000212  // System.Runtime.CompilerServices.AsyncVoidMethodBuilder::SetException
  IL_01DF: leave.s IL_01F4
  IL_01E1: ldarg.0
  IL_01E2: ldc.i4.s -2
  IL_01E4: stfld 0x04000099  // <Open>d__5::<>1__state
  IL_01E9: ldarg.0
  IL_01EA: ldflda 0x0400009A  // <Open>d__5::<>t__builder
  IL_01EF: call 0x0A000213  // System.Runtime.CompilerServices.AsyncVoidMethodBuilder::SetResult
  IL_01F4: ret
.eh.fat 2 225 110 335 24 0
.eh.fat 0 10 394 404 50 16777252
.eh.fat 0 7 449 456 25 16777252
.end

.method 0x060000FC <Open>d__5::SetStateMachine
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldflda 0x0400009A  // <Open>d__5::<>t__builder
  IL_0006: ldarg.1
  IL_0007: call 0x0A000214  // System.Runtime.CompilerServices.AsyncVoidMethodBuilder::SetStateMachine
  IL_000C: ret
.end
