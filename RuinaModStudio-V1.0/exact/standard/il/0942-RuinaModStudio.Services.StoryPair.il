
.method 0x0600152F RuinaModStudio.Services.StoryPair::.ctor
.header 0x3013 16 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x04001489  // RuinaModStudio.Services.StoryPair::<Name>k__BackingField
  IL_0007: ldarg.0
  IL_0008: ldarg.2
  IL_0009: stfld 0x0400148A  // RuinaModStudio.Services.StoryPair::<TextPath>k__BackingField
  IL_000E: ldarg.0
  IL_000F: ldarg.3
  IL_0010: stfld 0x0400148B  // RuinaModStudio.Services.StoryPair::<EffectPath>k__BackingField
  IL_0015: ldarg.0
  IL_0016: ldarg.s 4
  IL_0018: stfld 0x0400148C  // RuinaModStudio.Services.StoryPair::<BaseText>k__BackingField
  IL_001D: ldarg.0
  IL_001E: ldarg.s 5
  IL_0020: stfld 0x0400148D  // RuinaModStudio.Services.StoryPair::<BaseEffect>k__BackingField
  IL_0025: ldarg.0
  IL_0026: ldarg.s 4
  IL_0028: brfalse.s IL_0036
  IL_002A: ldarg.s 4
  IL_002C: newobj 0x0A000325  // System.Xml.Linq.XElement::.ctor
  IL_0031: br IL_0116
  IL_0036: ldstr 0x70018262  // "ScenarioRoot"
  IL_003B: call 0x0A0001E9  // System.Xml.Linq.XName::op_Implicit
  IL_0040: ldc.i4.2
  IL_0041: newarr 0x01000001  // System.Object
  IL_0046: dup
  IL_0047: ldc.i4.0
  IL_0048: ldstr 0x7000327E  // "Chapter"
  IL_004D: call 0x0A0001E9  // System.Xml.Linq.XName::op_Implicit
  IL_0052: ldc.i4.2
  IL_0053: newarr 0x01000001  // System.Object
  IL_0058: dup
  IL_0059: ldc.i4.0
  IL_005A: ldstr 0x70003088  // "ID"
  IL_005F: call 0x0A0001E9  // System.Xml.Linq.XName::op_Implicit
  IL_0064: ldc.i4.1
  IL_0065: box 0x01000071  // System.Int32
  IL_006A: newobj 0x0A000521  // System.Xml.Linq.XAttribute::.ctor
  IL_006F: stelem.ref
  IL_0070: dup
  IL_0071: ldc.i4.1
  IL_0072: ldstr 0x70005F6D  // "Title"
  IL_0077: call 0x0A0001E9  // System.Xml.Linq.XName::op_Implicit
  IL_007C: ldstr 0x700012C1  // ""
  IL_0081: newobj 0x0A000522  // System.Xml.Linq.XElement::.ctor
  IL_0086: stelem.ref
  IL_0087: newobj 0x0A00053A  // System.Xml.Linq.XElement::.ctor
  IL_008C: stelem.ref
  IL_008D: dup
  IL_008E: ldc.i4.1
  IL_008F: ldstr 0x70020CAD  // "Group"
  IL_0094: call 0x0A0001E9  // System.Xml.Linq.XName::op_Implicit
  IL_0099: ldc.i4.2
  IL_009A: newarr 0x01000001  // System.Object
  IL_009F: dup
  IL_00A0: ldc.i4.0
  IL_00A1: ldstr 0x700272A7  // "GroupName"
  IL_00A6: call 0x0A0001E9  // System.Xml.Linq.XName::op_Implicit
  IL_00AB: ldstr 0x700012C1  // ""
  IL_00B0: newobj 0x0A000522  // System.Xml.Linq.XElement::.ctor
  IL_00B5: stelem.ref
  IL_00B6: dup
  IL_00B7: ldc.i4.1
  IL_00B8: ldstr 0x7001192B  // "Episode"
  IL_00BD: call 0x0A0001E9  // System.Xml.Linq.XName::op_Implicit
  IL_00C2: ldc.i4.2
  IL_00C3: newarr 0x01000001  // System.Object
  IL_00C8: dup
  IL_00C9: ldc.i4.0
  IL_00CA: ldstr 0x7001C4AD  // "EpisodeName"
  IL_00CF: call 0x0A0001E9  // System.Xml.Linq.XName::op_Implicit
  IL_00D4: ldstr 0x700012C1  // ""
  IL_00D9: newobj 0x0A000522  // System.Xml.Linq.XElement::.ctor
  IL_00DE: stelem.ref
  IL_00DF: dup
  IL_00E0: ldc.i4.1
  IL_00E1: ldstr 0x70020CB9  // "Place"
  IL_00E6: call 0x0A0001E9  // System.Xml.Linq.XName::op_Implicit
  IL_00EB: ldstr 0x70010D3F  // "PlaceName"
  IL_00F0: call 0x0A0001E9  // System.Xml.Linq.XName::op_Implicit
  IL_00F5: ldstr 0x700012C1  // ""
  IL_00FA: newobj 0x0A000522  // System.Xml.Linq.XElement::.ctor
  IL_00FF: newobj 0x0A000522  // System.Xml.Linq.XElement::.ctor
  IL_0104: stelem.ref
  IL_0105: newobj 0x0A00053A  // System.Xml.Linq.XElement::.ctor
  IL_010A: stelem.ref
  IL_010B: newobj 0x0A00053A  // System.Xml.Linq.XElement::.ctor
  IL_0110: stelem.ref
  IL_0111: newobj 0x0A00053A  // System.Xml.Linq.XElement::.ctor
  IL_0116: stfld 0x0400148F  // RuinaModStudio.Services.StoryPair::<Text>k__BackingField
  IL_011B: ldarg.0
  IL_011C: ldarg.s 5
  IL_011E: brfalse.s IL_0129
  IL_0120: ldarg.s 5
  IL_0122: newobj 0x0A000325  // System.Xml.Linq.XElement::.ctor
  IL_0127: br.s IL_0138
  IL_0129: ldstr 0x7001827C  // "SceneEffect"
  IL_012E: call 0x0A0001E9  // System.Xml.Linq.XName::op_Implicit
  IL_0133: newobj 0x0A0003E7  // System.Xml.Linq.XElement::.ctor
  IL_0138: stfld 0x04001490  // RuinaModStudio.Services.StoryPair::<Effect>k__BackingField
  IL_013D: ldarg.0
  IL_013E: call 0x0A000008  // System.Object::.ctor
  IL_0143: ret
.end

.method 0x06001530 RuinaModStudio.Services.StoryPair::get_EqualityContract
.header 0x2 8 0x0
  IL_0000: ldtoken 0x020003AE  // RuinaModStudio.Services.StoryPair
  IL_0005: call 0x0A000083  // System.Type::GetTypeFromHandle
  IL_000A: ret
.end

.method 0x06001531 RuinaModStudio.Services.StoryPair::get_Name
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04001489  // RuinaModStudio.Services.StoryPair::<Name>k__BackingField
  IL_0006: ret
.end

.method 0x06001532 RuinaModStudio.Services.StoryPair::set_Name
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x04001489  // RuinaModStudio.Services.StoryPair::<Name>k__BackingField
  IL_0007: ret
.end

.method 0x06001533 RuinaModStudio.Services.StoryPair::get_TextPath
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x0400148A  // RuinaModStudio.Services.StoryPair::<TextPath>k__BackingField
  IL_0006: ret
.end

.method 0x06001534 RuinaModStudio.Services.StoryPair::set_TextPath
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x0400148A  // RuinaModStudio.Services.StoryPair::<TextPath>k__BackingField
  IL_0007: ret
.end

.method 0x06001535 RuinaModStudio.Services.StoryPair::get_EffectPath
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x0400148B  // RuinaModStudio.Services.StoryPair::<EffectPath>k__BackingField
  IL_0006: ret
.end

.method 0x06001536 RuinaModStudio.Services.StoryPair::set_EffectPath
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x0400148B  // RuinaModStudio.Services.StoryPair::<EffectPath>k__BackingField
  IL_0007: ret
.end

.method 0x06001537 RuinaModStudio.Services.StoryPair::get_BaseText
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x0400148C  // RuinaModStudio.Services.StoryPair::<BaseText>k__BackingField
  IL_0006: ret
.end

.method 0x06001538 RuinaModStudio.Services.StoryPair::set_BaseText
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x0400148C  // RuinaModStudio.Services.StoryPair::<BaseText>k__BackingField
  IL_0007: ret
.end

.method 0x06001539 RuinaModStudio.Services.StoryPair::get_BaseEffect
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x0400148D  // RuinaModStudio.Services.StoryPair::<BaseEffect>k__BackingField
  IL_0006: ret
.end

.method 0x0600153A RuinaModStudio.Services.StoryPair::set_BaseEffect
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x0400148D  // RuinaModStudio.Services.StoryPair::<BaseEffect>k__BackingField
  IL_0007: ret
.end

.method 0x0600153B RuinaModStudio.Services.StoryPair::get_TranslationLanguage
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x0400148E  // RuinaModStudio.Services.StoryPair::<TranslationLanguage>k__BackingField
  IL_0006: ret
.end

.method 0x0600153C RuinaModStudio.Services.StoryPair::set_TranslationLanguage
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x0400148E  // RuinaModStudio.Services.StoryPair::<TranslationLanguage>k__BackingField
  IL_0007: ret
.end

.method 0x0600153D RuinaModStudio.Services.StoryPair::get_Text
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x0400148F  // RuinaModStudio.Services.StoryPair::<Text>k__BackingField
  IL_0006: ret
.end

.method 0x0600153E RuinaModStudio.Services.StoryPair::get_Effect
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04001490  // RuinaModStudio.Services.StoryPair::<Effect>k__BackingField
  IL_0006: ret
.end

.method 0x0600153F RuinaModStudio.Services.StoryPair::get_Lines
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x0600153D  // RuinaModStudio.Services.StoryPair::get_Text
  IL_0006: ldstr 0x70004EDA  // "Dialog"
  IL_000B: call 0x0A0001E9  // System.Xml.Linq.XName::op_Implicit
  IL_0010: callvirt 0x0A0002CA  // System.Xml.Linq.XContainer::Descendants
  IL_0015: ret
.end

.method 0x06001540 RuinaModStudio.Services.StoryPair::get_Dirty
.header 0x3013 2 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x0600153D  // RuinaModStudio.Services.StoryPair::get_Text
  IL_0006: ldarg.0
  IL_0007: call 0x06001537  // RuinaModStudio.Services.StoryPair::get_BaseText
  IL_000C: call 0x0A000437  // System.Xml.Linq.XNode::DeepEquals
  IL_0011: brfalse.s IL_003F
  IL_0013: ldarg.0
  IL_0014: call 0x06001539  // RuinaModStudio.Services.StoryPair::get_BaseEffect
  IL_0019: brtrue.s IL_0028
  IL_001B: ldarg.0
  IL_001C: call 0x0600153E  // RuinaModStudio.Services.StoryPair::get_Effect
  IL_0021: callvirt 0x0A0003DA  // System.Xml.Linq.XElement::get_HasElements
  IL_0026: brfalse.s IL_003D
  IL_0028: ldarg.0
  IL_0029: call 0x0600153E  // RuinaModStudio.Services.StoryPair::get_Effect
  IL_002E: ldarg.0
  IL_002F: call 0x06001539  // RuinaModStudio.Services.StoryPair::get_BaseEffect
  IL_0034: call 0x0A000437  // System.Xml.Linq.XNode::DeepEquals
  IL_0039: ldc.i4.0
  IL_003A: ceq
  IL_003C: ret
  IL_003D: ldc.i4.0
  IL_003E: ret
  IL_003F: ldc.i4.1
  IL_0040: ret
.end

.method 0x06001541 RuinaModStudio.Services.StoryPair::Id
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldstr 0x70003088  // "ID"
  IL_0006: call 0x0A0001E9  // System.Xml.Linq.XName::op_Implicit
  IL_000B: callvirt 0x0A000200  // System.Xml.Linq.XElement::Attribute
  IL_0010: call 0x0A000201  // System.Xml.Linq.XAttribute::op_Explicit
  IL_0015: dup
  IL_0016: brtrue.s IL_001E
  IL_0018: pop
  IL_0019: ldstr 0x700012C1  // ""
  IL_001E: ret
.end

.method 0x06001542 RuinaModStudio.Services.StoryPair::Ambiguous
.header 0x3013 3 0x110004f6
  IL_0000: newobj 0x0600157B  // <>c__DisplayClass38_0::.ctor
  IL_0005: stloc.0
  IL_0006: ldloc.0
  IL_0007: ldarg.1
  IL_0008: stfld 0x040014A3  // <>c__DisplayClass38_0::line
  IL_000D: ldarg.0
  IL_000E: call 0x0600153F  // RuinaModStudio.Services.StoryPair::get_Lines
  IL_0013: ldloc.0
  IL_0014: ldftn 0x0600157C  // <>c__DisplayClass38_0::<Ambiguous>b__0
  IL_001A: newobj 0x0A00030D  // ::.ctor
  IL_001F: call 0x2B0005CA  // System.Linq.Enumerable::Count
  IL_0024: ldc.i4.1
  IL_0025: cgt
  IL_0027: ret
.end

.method 0x06001543 RuinaModStudio.Services.StoryPair::Event
.header 0x3013 3 0x110004f7
  IL_0000: newobj 0x0600157D  // <>c__DisplayClass39_0::.ctor
  IL_0005: stloc.0
  IL_0006: ldloc.0
  IL_0007: ldarg.1
  IL_0008: stfld 0x040014A4  // <>c__DisplayClass39_0::line
  IL_000D: ldarg.0
  IL_000E: ldloc.0
  IL_000F: ldfld 0x040014A4  // <>c__DisplayClass39_0::line
  IL_0014: call 0x06001542  // RuinaModStudio.Services.StoryPair::Ambiguous
  IL_0019: brtrue.s IL_0042
  IL_001B: ldarg.0
  IL_001C: call 0x0600153E  // RuinaModStudio.Services.StoryPair::get_Effect
  IL_0021: ldstr 0x7000604B  // "Dialogue"
  IL_0026: call 0x0A0001E9  // System.Xml.Linq.XName::op_Implicit
  IL_002B: callvirt 0x0A0001EB  // System.Xml.Linq.XContainer::Elements
  IL_0030: ldloc.0
  IL_0031: ldftn 0x0600157E  // <>c__DisplayClass39_0::<Event>b__0
  IL_0037: newobj 0x0A00030D  // ::.ctor
  IL_003C: call 0x2B00055E  // System.Linq.Enumerable::SingleOrDefault
  IL_0041: ret
  IL_0042: ldnull
  IL_0043: ret
.end

.method 0x06001544 RuinaModStudio.Services.StoryPair::EnsureEvent
.header 0x3013 3 0x110004f8
  IL_0000: newobj 0x0600157F  // <>c__DisplayClass40_0::.ctor
  IL_0005: stloc.0
  IL_0006: ldarg.0
  IL_0007: ldarg.1
  IL_0008: call 0x06001542  // RuinaModStudio.Services.StoryPair::Ambiguous
  IL_000D: brfalse.s IL_001A
  IL_000F: ldstr 0x700272BB  // "跨场景重复的编号无法唯一定位演出。"
  IL_0014: newobj 0x0A0002E9  // System.InvalidOperationException::.ctor
  IL_0019: throw
  IL_001A: ldarg.0
  IL_001B: ldarg.1
  IL_001C: call 0x06001543  // RuinaModStudio.Services.StoryPair::Event
  IL_0021: stloc.1
  IL_0022: ldloc.1
  IL_0023: brfalse.s IL_0027
  IL_0025: ldloc.1
  IL_0026: ret
  IL_0027: ldloc.0
  IL_0028: ldarg.1
  IL_0029: call 0x06001541  // RuinaModStudio.Services.StoryPair::Id
  IL_002E: call 0x0A0007E3  // System.Int32::Parse
  IL_0033: stfld 0x040014A5  // <>c__DisplayClass40_0::n
  IL_0038: ldarg.0
  IL_0039: call 0x0600153E  // RuinaModStudio.Services.StoryPair::get_Effect
  IL_003E: ldstr 0x7000604B  // "Dialogue"
  IL_0043: call 0x0A0001E9  // System.Xml.Linq.XName::op_Implicit
  IL_0048: callvirt 0x0A0001EB  // System.Xml.Linq.XContainer::Elements
  IL_004D: ldloc.0
  IL_004E: ldftn 0x06001580  // <>c__DisplayClass40_0::<EnsureEvent>b__0
  IL_0054: newobj 0x0A00030D  // ::.ctor
  IL_0059: call 0x2B00052C  // System.Linq.Enumerable::FirstOrDefault
  IL_005E: stloc.2
  IL_005F: ldstr 0x7000604B  // "Dialogue"
  IL_0064: call 0x0A0001E9  // System.Xml.Linq.XName::op_Implicit
  IL_0069: ldstr 0x70003088  // "ID"
  IL_006E: call 0x0A0001E9  // System.Xml.Linq.XName::op_Implicit
  IL_0073: ldloc.0
  IL_0074: ldfld 0x040014A5  // <>c__DisplayClass40_0::n
  IL_0079: box 0x01000071  // System.Int32
  IL_007E: newobj 0x0A000521  // System.Xml.Linq.XAttribute::.ctor
  IL_0083: newobj 0x0A000522  // System.Xml.Linq.XElement::.ctor
  IL_0088: stloc.3
  IL_0089: ldloc.2
  IL_008A: brfalse.s IL_0095
  IL_008C: ldloc.2
  IL_008D: ldloc.3
  IL_008E: callvirt 0x0A0005AA  // System.Xml.Linq.XNode::AddBeforeSelf
  IL_0093: br.s IL_00C6
  IL_0095: ldarg.0
  IL_0096: call 0x0600153E  // RuinaModStudio.Services.StoryPair::get_Effect
  IL_009B: ldstr 0x700109CD  // "CG"
  IL_00A0: call 0x0A0001E9  // System.Xml.Linq.XName::op_Implicit
  IL_00A5: callvirt 0x0A0001EA  // System.Xml.Linq.XContainer::Element
  IL_00AA: stloc.s 4
  IL_00AC: ldloc.s 4
  IL_00AE: brfalse.s IL_00BA
  IL_00B0: ldloc.s 4
  IL_00B2: ldloc.3
  IL_00B3: callvirt 0x0A0005AA  // System.Xml.Linq.XNode::AddBeforeSelf
  IL_00B8: br.s IL_00C6
  IL_00BA: ldarg.0
  IL_00BB: call 0x0600153E  // RuinaModStudio.Services.StoryPair::get_Effect
  IL_00C0: ldloc.3
  IL_00C1: callvirt 0x0A0003DE  // System.Xml.Linq.XContainer::Add
  IL_00C6: ldloc.3
  IL_00C7: ret
.end

.method 0x06001545 RuinaModStudio.Services.StoryPair::StartDraft
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.0
  IL_0002: ldstr 0x700012C1  // ""
  IL_0007: ldstr 0x700012C1  // ""
  IL_000C: call 0x06001547  // RuinaModStudio.Services.StoryPair::Append
  IL_0011: stfld 0x04001491  // RuinaModStudio.Services.StoryPair::initialLine
  IL_0016: ret
.end

.method 0x06001546 RuinaModStudio.Services.StoryPair::get_EmptyFirstLine
.header 0x3013 5 0x110001ff
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04001491  // RuinaModStudio.Services.StoryPair::initialLine
  IL_0006: stloc.0
  IL_0007: ldloc.0
  IL_0008: brfalse IL_0131
  IL_000D: ldarg.0
  IL_000E: call 0x06001537  // RuinaModStudio.Services.StoryPair::get_BaseText
  IL_0013: brtrue IL_0131
  IL_0018: ldarg.0
  IL_0019: call 0x06001539  // RuinaModStudio.Services.StoryPair::get_BaseEffect
  IL_001E: brtrue IL_0131
  IL_0023: ldarg.0
  IL_0024: call 0x0600153E  // RuinaModStudio.Services.StoryPair::get_Effect
  IL_0029: callvirt 0x0A0003DC  // System.Xml.Linq.XContainer::Nodes
  IL_002E: call 0x2B000195  // System.Linq.Enumerable::Any
  IL_0033: brtrue IL_0131
  IL_0038: ldarg.0
  IL_0039: call 0x0600153F  // RuinaModStudio.Services.StoryPair::get_Lines
  IL_003E: ldloc.0
  IL_003F: newobj 0x0A000C0F  // ::.ctor
  IL_0044: call 0x2B0005CB  // System.Linq.Enumerable::SequenceEqual
  IL_0049: brfalse IL_0131
  IL_004E: ldloc.0
  IL_004F: call 0x06001541  // RuinaModStudio.Services.StoryPair::Id
  IL_0054: ldstr 0x70002EEE  // "0"
  IL_0059: call 0x0A000062  // System.String::op_Equality
  IL_005E: brfalse IL_0131
  IL_0063: ldloc.0
  IL_0064: callvirt 0x0A000694  // System.Xml.Linq.XElement::Attributes
  IL_0069: call 0x2B0002C3  // System.Linq.Enumerable::Count
  IL_006E: ldc.i4.2
  IL_006F: bne.un IL_0131
  IL_0074: ldloc.0
  IL_0075: ldstr 0x70005F79  // "Model"
  IL_007A: call 0x0A0001E9  // System.Xml.Linq.XName::op_Implicit
  IL_007F: callvirt 0x0A000200  // System.Xml.Linq.XElement::Attribute
  IL_0084: call 0x0A000201  // System.Xml.Linq.XAttribute::op_Explicit
  IL_0089: ldstr 0x700012C1  // ""
  IL_008E: call 0x0A000062  // System.String::op_Equality
  IL_0093: brfalse IL_0131
  IL_0098: ldloc.0
  IL_0099: callvirt 0x0A0003DC  // System.Xml.Linq.XContainer::Nodes
  IL_009E: call 0x2B0005CC  // System.Linq.Enumerable::Count
  IL_00A3: ldc.i4.4
  IL_00A4: bne.un IL_0131
  IL_00A9: ldloc.0
  IL_00AA: callvirt 0x0A00030C  // System.Xml.Linq.XContainer::Elements
  IL_00AF: ldsfld 0x0400149C  // <>c::<>9__44_0
  IL_00B4: dup
  IL_00B5: brtrue.s IL_00CE
  IL_00B7: pop
  IL_00B8: ldsfld 0x0400149B  // <>c::<>9
  IL_00BD: ldftn 0x06001574  // <>c::<get_EmptyFirstLine>b__44_0
  IL_00C3: newobj 0x0A00030E  // ::.ctor
  IL_00C8: dup
  IL_00C9: stsfld 0x0400149C  // <>c::<>9__44_0
  IL_00CE: call 0x2B000097  // System.Linq.Enumerable::Select
  IL_00D3: ldc.i4.4
  IL_00D4: newarr 0x01000006  // System.String
  IL_00D9: dup
  IL_00DA: ldc.i4.0
  IL_00DB: ldstr 0x70005F13  // "Teller"
  IL_00E0: stelem.ref
  IL_00E1: dup
  IL_00E2: ldc.i4.1
  IL_00E3: ldstr 0x70005F6D  // "Title"
  IL_00E8: stelem.ref
  IL_00E9: dup
  IL_00EA: ldc.i4.2
  IL_00EB: ldstr 0x70005F85  // "VoiceFile"
  IL_00F0: stelem.ref
  IL_00F1: dup
  IL_00F2: ldc.i4.3
  IL_00F3: ldstr 0x70005F21  // "Content"
  IL_00F8: stelem.ref
  IL_00F9: newobj 0x0A000556  // ::.ctor
  IL_00FE: call 0x2B000265  // System.Linq.Enumerable::SequenceEqual
  IL_0103: brfalse.s IL_0131
  IL_0105: ldloc.0
  IL_0106: callvirt 0x0A00030C  // System.Xml.Linq.XContainer::Elements
  IL_010B: ldsfld 0x0400149D  // <>c::<>9__44_1
  IL_0110: dup
  IL_0111: brtrue.s IL_012A
  IL_0113: pop
  IL_0114: ldsfld 0x0400149B  // <>c::<>9
  IL_0119: ldftn 0x06001575  // <>c::<get_EmptyFirstLine>b__44_1
  IL_011F: newobj 0x0A00030D  // ::.ctor
  IL_0124: dup
  IL_0125: stsfld 0x0400149D  // <>c::<>9__44_1
  IL_012A: call 0x2B0005CD  // System.Linq.Enumerable::All
  IL_012F: brtrue.s IL_0133
  IL_0131: ldnull
  IL_0132: ret
  IL_0133: ldloc.0
  IL_0134: ret
.end

.method 0x06001547 RuinaModStudio.Services.StoryPair::Append
.header 0x3013 6 0x110004f9
  IL_0000: ldarg.0
  IL_0001: call 0x0600153F  // RuinaModStudio.Services.StoryPair::get_Lines
  IL_0006: ldarg.0
  IL_0007: call 0x0600153E  // RuinaModStudio.Services.StoryPair::get_Effect
  IL_000C: ldstr 0x7000604B  // "Dialogue"
  IL_0011: call 0x0A0001E9  // System.Xml.Linq.XName::op_Implicit
  IL_0016: callvirt 0x0A0001EB  // System.Xml.Linq.XContainer::Elements
  IL_001B: call 0x2B00052D  // System.Linq.Enumerable::Concat
  IL_0020: ldsfld 0x0400149E  // <>c::<>9__45_0
  IL_0025: dup
  IL_0026: brtrue.s IL_003F
  IL_0028: pop
  IL_0029: ldsfld 0x0400149B  // <>c::<>9
  IL_002E: ldftn 0x06001576  // <>c::<Append>b__45_0
  IL_0034: newobj 0x0A000C10  // ::.ctor
  IL_0039: dup
  IL_003A: stsfld 0x0400149E  // <>c::<>9__45_0
  IL_003F: call 0x2B0005CE  // System.Linq.Enumerable::Select
  IL_0044: ldc.i4.m1
  IL_0045: call 0x2B000182  // System.Linq.Enumerable::DefaultIfEmpty
  IL_004A: call 0x0A0004E2  // System.Linq.Enumerable::Max
  IL_004F: ldc.i4.1
  IL_0050: add.ovf
  IL_0051: stloc.0
  IL_0052: ldstr 0x70004EDA  // "Dialog"
  IL_0057: call 0x0A0001E9  // System.Xml.Linq.XName::op_Implicit
  IL_005C: ldc.i4.6
  IL_005D: newarr 0x01000001  // System.Object
  IL_0062: dup
  IL_0063: ldc.i4.0
  IL_0064: ldstr 0x70003088  // "ID"
  IL_0069: call 0x0A0001E9  // System.Xml.Linq.XName::op_Implicit
  IL_006E: ldloc.0
  IL_006F: box 0x01000071  // System.Int32
  IL_0074: newobj 0x0A000521  // System.Xml.Linq.XAttribute::.ctor
  IL_0079: stelem.ref
  IL_007A: dup
  IL_007B: ldc.i4.1
  IL_007C: ldstr 0x70005F79  // "Model"
  IL_0081: call 0x0A0001E9  // System.Xml.Linq.XName::op_Implicit
  IL_0086: ldstr 0x700012C1  // ""
  IL_008B: newobj 0x0A000521  // System.Xml.Linq.XAttribute::.ctor
  IL_0090: stelem.ref
  IL_0091: dup
  IL_0092: ldc.i4.2
  IL_0093: ldstr 0x70005F13  // "Teller"
  IL_0098: call 0x0A0001E9  // System.Xml.Linq.XName::op_Implicit
  IL_009D: ldarg.1
  IL_009E: newobj 0x0A000522  // System.Xml.Linq.XElement::.ctor
  IL_00A3: stelem.ref
  IL_00A4: dup
  IL_00A5: ldc.i4.3
  IL_00A6: ldstr 0x70005F6D  // "Title"
  IL_00AB: call 0x0A0001E9  // System.Xml.Linq.XName::op_Implicit
  IL_00B0: ldstr 0x700012C1  // ""
  IL_00B5: newobj 0x0A000522  // System.Xml.Linq.XElement::.ctor
  IL_00BA: stelem.ref
  IL_00BB: dup
  IL_00BC: ldc.i4.4
  IL_00BD: ldstr 0x70005F85  // "VoiceFile"
  IL_00C2: call 0x0A0001E9  // System.Xml.Linq.XName::op_Implicit
  IL_00C7: ldstr 0x700012C1  // ""
  IL_00CC: newobj 0x0A000522  // System.Xml.Linq.XElement::.ctor
  IL_00D1: stelem.ref
  IL_00D2: dup
  IL_00D3: ldc.i4.5
  IL_00D4: ldstr 0x70005F21  // "Content"
  IL_00D9: call 0x0A0001E9  // System.Xml.Linq.XName::op_Implicit
  IL_00DE: ldarg.2
  IL_00DF: newobj 0x0A000522  // System.Xml.Linq.XElement::.ctor
  IL_00E4: stelem.ref
  IL_00E5: newobj 0x0A00053A  // System.Xml.Linq.XElement::.ctor
  IL_00EA: stloc.1
  IL_00EB: ldarg.0
  IL_00EC: call 0x0600153D  // RuinaModStudio.Services.StoryPair::get_Text
  IL_00F1: ldstr 0x70020CB9  // "Place"
  IL_00F6: call 0x0A0001E9  // System.Xml.Linq.XName::op_Implicit
  IL_00FB: callvirt 0x0A0002CA  // System.Xml.Linq.XContainer::Descendants
  IL_0100: call 0x2B0001FE  // System.Linq.Enumerable::LastOrDefault
  IL_0105: dup
  IL_0106: brtrue.s IL_0114
  IL_0108: pop
  IL_0109: ldstr 0x700272DF  // "未找到可追加对白的 Place 节点。"
  IL_010E: newobj 0x0A0001F7  // System.IO.InvalidDataException::.ctor
  IL_0113: throw
  IL_0114: ldloc.1
  IL_0115: callvirt 0x0A0003DE  // System.Xml.Linq.XContainer::Add
  IL_011A: ldloc.1
  IL_011B: ret
.end

.method 0x06001548 RuinaModStudio.Services.StoryPair::Swap
.header 0x3013 3 0x110004fa
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: call 0x06001542  // RuinaModStudio.Services.StoryPair::Ambiguous
  IL_0007: brtrue.s IL_0012
  IL_0009: ldarg.0
  IL_000A: ldarg.2
  IL_000B: call 0x06001542  // RuinaModStudio.Services.StoryPair::Ambiguous
  IL_0010: brfalse.s IL_001D
  IL_0012: ldstr 0x70027307  // "跨场景重复编号暂不支持移动。"
  IL_0017: newobj 0x0A0002E9  // System.InvalidOperationException::.ctor
  IL_001C: throw
  IL_001D: ldarg.1
  IL_001E: callvirt 0x0A000675  // System.Xml.Linq.XObject::get_Parent
  IL_0023: ldarg.2
  IL_0024: callvirt 0x0A000675  // System.Xml.Linq.XObject::get_Parent
  IL_0029: beq.s IL_0036
  IL_002B: ldstr 0x70027325  // "只能在同一场景内调整顺序。"
  IL_0030: newobj 0x0A0002E9  // System.InvalidOperationException::.ctor
  IL_0035: throw
  IL_0036: ldarg.0
  IL_0037: ldarg.1
  IL_0038: call 0x06001543  // RuinaModStudio.Services.StoryPair::Event
  IL_003D: stloc.0
  IL_003E: ldarg.0
  IL_003F: ldarg.2
  IL_0040: call 0x06001543  // RuinaModStudio.Services.StoryPair::Event
  IL_0045: stloc.1
  IL_0046: ldarg.1
  IL_0047: newobj 0x0A000325  // System.Xml.Linq.XElement::.ctor
  IL_004C: stloc.2
  IL_004D: ldarg.2
  IL_004E: newobj 0x0A000325  // System.Xml.Linq.XElement::.ctor
  IL_0053: stloc.3
  IL_0054: ldloc.2
  IL_0055: ldstr 0x70003088  // "ID"
  IL_005A: call 0x0A0001E9  // System.Xml.Linq.XName::op_Implicit
  IL_005F: ldarg.2
  IL_0060: call 0x06001541  // RuinaModStudio.Services.StoryPair::Id
  IL_0065: callvirt 0x0A000443  // System.Xml.Linq.XElement::SetAttributeValue
  IL_006A: ldloc.3
  IL_006B: ldstr 0x70003088  // "ID"
  IL_0070: call 0x0A0001E9  // System.Xml.Linq.XName::op_Implicit
  IL_0075: ldarg.1
  IL_0076: call 0x06001541  // RuinaModStudio.Services.StoryPair::Id
  IL_007B: callvirt 0x0A000443  // System.Xml.Linq.XElement::SetAttributeValue
  IL_0080: ldloc.0
  IL_0081: brfalse.s IL_0099
  IL_0083: ldloc.0
  IL_0084: ldstr 0x70003088  // "ID"
  IL_0089: call 0x0A0001E9  // System.Xml.Linq.XName::op_Implicit
  IL_008E: ldarg.2
  IL_008F: call 0x06001541  // RuinaModStudio.Services.StoryPair::Id
  IL_0094: callvirt 0x0A000443  // System.Xml.Linq.XElement::SetAttributeValue
  IL_0099: ldloc.1
  IL_009A: brfalse.s IL_00B2
  IL_009C: ldloc.1
  IL_009D: ldstr 0x70003088  // "ID"
  IL_00A2: call 0x0A0001E9  // System.Xml.Linq.XName::op_Implicit
  IL_00A7: ldarg.1
  IL_00A8: call 0x06001541  // RuinaModStudio.Services.StoryPair::Id
  IL_00AD: callvirt 0x0A000443  // System.Xml.Linq.XElement::SetAttributeValue
  IL_00B2: ldloc.0
  IL_00B3: brfalse.s IL_00D4
  IL_00B5: ldloc.1
  IL_00B6: brfalse.s IL_00D4
  IL_00B8: ldloc.0
  IL_00B9: newobj 0x0A000325  // System.Xml.Linq.XElement::.ctor
  IL_00BE: stloc.s 4
  IL_00C0: ldloc.0
  IL_00C1: ldloc.1
  IL_00C2: newobj 0x0A000325  // System.Xml.Linq.XElement::.ctor
  IL_00C7: callvirt 0x0A00059A  // System.Xml.Linq.XNode::ReplaceWith
  IL_00CC: ldloc.1
  IL_00CD: ldloc.s 4
  IL_00CF: callvirt 0x0A00059A  // System.Xml.Linq.XNode::ReplaceWith
  IL_00D4: ldarg.1
  IL_00D5: ldloc.3
  IL_00D6: callvirt 0x0A00059A  // System.Xml.Linq.XNode::ReplaceWith
  IL_00DB: ldarg.2
  IL_00DC: ldloc.2
  IL_00DD: callvirt 0x0A00059A  // System.Xml.Linq.XNode::ReplaceWith
  IL_00E2: ret
.end

.method 0x06001549 RuinaModStudio.Services.StoryPair::Timeline
.header 0x2 8 0x0
  IL_0000: ldc.i4.s -2
  IL_0002: newobj 0x06001581  // <Timeline>d__48::.ctor
  IL_0007: dup
  IL_0008: ldarg.0
  IL_0009: stfld 0x040014AA  // <Timeline>d__48::<>4__this
  IL_000E: ret
.end

.method 0x0600154A RuinaModStudio.Services.StoryPair::Validate
.header 0x301b 3 0x110004fb
  IL_0000: ldarg.0
  IL_0001: call 0x0600153D  // RuinaModStudio.Services.StoryPair::get_Text
  IL_0006: ldstr 0x70020CB9  // "Place"
  IL_000B: call 0x0A0001E9  // System.Xml.Linq.XName::op_Implicit
  IL_0010: callvirt 0x0A0002CA  // System.Xml.Linq.XContainer::Descendants
  IL_0015: ldsfld 0x040014A2  // <>c::<>9__49_0
  IL_001A: dup
  IL_001B: brtrue.s IL_0034
  IL_001D: pop
  IL_001E: ldsfld 0x0400149B  // <>c::<>9
  IL_0023: ldftn 0x0600157A  // <>c::<Validate>b__49_0
  IL_0029: newobj 0x0A000C11  // ::.ctor
  IL_002E: dup
  IL_002F: stsfld 0x040014A2  // <>c::<>9__49_0
  IL_0034: call 0x2B0005CF  // System.Linq.Enumerable::Select
  IL_0039: ldarg.0
  IL_003A: call 0x0600153E  // RuinaModStudio.Services.StoryPair::get_Effect
  IL_003F: ldstr 0x7000604B  // "Dialogue"
  IL_0044: call 0x0A0001E9  // System.Xml.Linq.XName::op_Implicit
  IL_0049: callvirt 0x0A0001EB  // System.Xml.Linq.XContainer::Elements
  IL_004E: call 0x2B0005D0  // System.Linq.Enumerable::Append
  IL_0053: callvirt 0x0A000C12  // ::GetEnumerator
  IL_0058: stloc.0
  IL_0059: br.s IL_00C3
  IL_005B: ldloc.0
  IL_005C: callvirt 0x0A000C13  // ::get_Current
  IL_0061: newobj 0x0A000C14  // ::.ctor
  IL_0066: stloc.1
  IL_0067: callvirt 0x0A0002CB  // ::GetEnumerator
  IL_006C: stloc.2
  IL_006D: br.s IL_00AF
  IL_006F: ldloc.2
  IL_0070: callvirt 0x0A0002CC  // ::get_Current
  IL_0075: stloc.3
  IL_0076: ldloc.3
  IL_0077: call 0x06001541  // RuinaModStudio.Services.StoryPair::Id
  IL_007C: ldloca.s 4
  IL_007E: call 0x0A0000D2  // System.Int32::TryParse
  IL_0083: brfalse.s IL_0094
  IL_0085: ldloc.s 4
  IL_0087: ldc.i4.0
  IL_0088: blt.s IL_0094
  IL_008A: ldloc.1
  IL_008B: ldloc.s 4
  IL_008D: callvirt 0x0A000C15  // ::Add
  IL_0092: brtrue.s IL_00AF
  IL_0094: ldstr 0x70027341  // "存在重复或无效的剧情 ID "
  IL_0099: ldloc.3
  IL_009A: call 0x06001541  // RuinaModStudio.Services.StoryPair::Id
  IL_009F: ldstr 0x7002735F  // "。请先检查文件。"
  IL_00A4: call 0x0A00016E  // System.String::Concat
  IL_00A9: newobj 0x0A0001F7  // System.IO.InvalidDataException::.ctor
  IL_00AE: throw
  IL_00AF: ldloc.2
  IL_00B0: callvirt 0x0A00005D  // System.Collections.IEnumerator::MoveNext
  IL_00B5: brtrue.s IL_006F
  IL_00B7: leave.s IL_00C3
  IL_00B9: ldloc.2
  IL_00BA: brfalse.s IL_00C2
  IL_00BC: ldloc.2
  IL_00BD: callvirt 0x0A00005F  // System.IDisposable::Dispose
  IL_00C2: endfinally
  IL_00C3: ldloc.0
  IL_00C4: callvirt 0x0A00005D  // System.Collections.IEnumerator::MoveNext
  IL_00C9: brtrue.s IL_005B
  IL_00CB: leave.s IL_00D7
  IL_00CD: ldloc.0
  IL_00CE: brfalse.s IL_00D6
  IL_00D0: ldloc.0
  IL_00D1: callvirt 0x0A00005F  // System.IDisposable::Dispose
  IL_00D6: endfinally
  IL_00D7: ret
.eh.small 2 109 76 185 10 0
.eh.small 2 89 116 205 10 0
.end

.method 0x0600154B RuinaModStudio.Services.StoryPair::ToString
.header 0x3013 2 0x1100001c
  IL_0000: newobj 0x0A000174  // System.Text.StringBuilder::.ctor
  IL_0005: stloc.0
  IL_0006: ldloc.0
  IL_0007: ldstr 0x70027371  // "StoryPair"
  IL_000C: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0011: pop
  IL_0012: ldloc.0
  IL_0013: ldstr 0x7000189D  // " { "
  IL_0018: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_001D: pop
  IL_001E: ldarg.0
  IL_001F: ldloc.0
  IL_0020: call 0x0600154C  // RuinaModStudio.Services.StoryPair::PrintMembers
  IL_0025: brfalse.s IL_0030
  IL_0027: ldloc.0
  IL_0028: ldc.i4.s 32
  IL_002A: callvirt 0x0A000176  // System.Text.StringBuilder::Append
  IL_002F: pop
  IL_0030: ldloc.0
  IL_0031: ldc.i4.s 125
  IL_0033: callvirt 0x0A000176  // System.Text.StringBuilder::Append
  IL_0038: pop
  IL_0039: ldloc.0
  IL_003A: callvirt 0x0A00001C  // System.Object::ToString
  IL_003F: ret
.end

.method 0x0600154C RuinaModStudio.Services.StoryPair::PrintMembers
.header 0x3013 2 0x1100000a
  IL_0000: call 0x0A000177  // System.Runtime.CompilerServices.RuntimeHelpers::EnsureSufficientExecutionStack
  IL_0005: ldarg.1
  IL_0006: ldstr 0x7001F9E0  // "Name = "
  IL_000B: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0010: pop
  IL_0011: ldarg.1
  IL_0012: ldarg.0
  IL_0013: call 0x06001531  // RuinaModStudio.Services.StoryPair::get_Name
  IL_0018: callvirt 0x0A000178  // System.Text.StringBuilder::Append
  IL_001D: pop
  IL_001E: ldarg.1
  IL_001F: ldstr 0x70027385  // ", TextPath = "
  IL_0024: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0029: pop
  IL_002A: ldarg.1
  IL_002B: ldarg.0
  IL_002C: call 0x06001533  // RuinaModStudio.Services.StoryPair::get_TextPath
  IL_0031: callvirt 0x0A000178  // System.Text.StringBuilder::Append
  IL_0036: pop
  IL_0037: ldarg.1
  IL_0038: ldstr 0x700273A1  // ", EffectPath = "
  IL_003D: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0042: pop
  IL_0043: ldarg.1
  IL_0044: ldarg.0
  IL_0045: call 0x06001535  // RuinaModStudio.Services.StoryPair::get_EffectPath
  IL_004A: callvirt 0x0A000178  // System.Text.StringBuilder::Append
  IL_004F: pop
  IL_0050: ldarg.1
  IL_0051: ldstr 0x700273C1  // ", BaseText = "
  IL_0056: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_005B: pop
  IL_005C: ldarg.1
  IL_005D: ldarg.0
  IL_005E: call 0x06001537  // RuinaModStudio.Services.StoryPair::get_BaseText
  IL_0063: callvirt 0x0A000178  // System.Text.StringBuilder::Append
  IL_0068: pop
  IL_0069: ldarg.1
  IL_006A: ldstr 0x700273DD  // ", BaseEffect = "
  IL_006F: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0074: pop
  IL_0075: ldarg.1
  IL_0076: ldarg.0
  IL_0077: call 0x06001539  // RuinaModStudio.Services.StoryPair::get_BaseEffect
  IL_007C: callvirt 0x0A000178  // System.Text.StringBuilder::Append
  IL_0081: pop
  IL_0082: ldarg.1
  IL_0083: ldstr 0x700273FD  // ", Text = "
  IL_0088: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_008D: pop
  IL_008E: ldarg.1
  IL_008F: ldarg.0
  IL_0090: call 0x0600153D  // RuinaModStudio.Services.StoryPair::get_Text
  IL_0095: callvirt 0x0A000178  // System.Text.StringBuilder::Append
  IL_009A: pop
  IL_009B: ldarg.1
  IL_009C: ldstr 0x70027411  // ", Effect = "
  IL_00A1: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_00A6: pop
  IL_00A7: ldarg.1
  IL_00A8: ldarg.0
  IL_00A9: call 0x0600153E  // RuinaModStudio.Services.StoryPair::get_Effect
  IL_00AE: callvirt 0x0A000178  // System.Text.StringBuilder::Append
  IL_00B3: pop
  IL_00B4: ldarg.1
  IL_00B5: ldstr 0x70027429  // ", Lines = "
  IL_00BA: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_00BF: pop
  IL_00C0: ldarg.1
  IL_00C1: ldarg.0
  IL_00C2: call 0x0600153F  // RuinaModStudio.Services.StoryPair::get_Lines
  IL_00C7: callvirt 0x0A000178  // System.Text.StringBuilder::Append
  IL_00CC: pop
  IL_00CD: ldarg.1
  IL_00CE: ldstr 0x7002743F  // ", Dirty = "
  IL_00D3: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_00D8: pop
  IL_00D9: ldarg.1
  IL_00DA: ldarg.0
  IL_00DB: call 0x06001540  // RuinaModStudio.Services.StoryPair::get_Dirty
  IL_00E0: stloc.0
  IL_00E1: ldloca.s 0
  IL_00E3: constrained. 0x010000D4  // System.Boolean
  IL_00E9: callvirt 0x0A00001C  // System.Object::ToString
  IL_00EE: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_00F3: pop
  IL_00F4: ldc.i4.1
  IL_00F5: ret
.end

.method 0x0600154D RuinaModStudio.Services.StoryPair::op_Inequality
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: call 0x0600154E  // RuinaModStudio.Services.StoryPair::op_Equality
  IL_0007: ldc.i4.0
  IL_0008: ceq
  IL_000A: ret
.end

.method 0x0600154E RuinaModStudio.Services.StoryPair::op_Equality
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: beq.s IL_0011
  IL_0004: ldarg.0
  IL_0005: brfalse.s IL_000F
  IL_0007: ldarg.0
  IL_0008: ldarg.1
  IL_0009: callvirt 0x06001551  // RuinaModStudio.Services.StoryPair::Equals
  IL_000E: ret
  IL_000F: ldc.i4.0
  IL_0010: ret
  IL_0011: ldc.i4.1
  IL_0012: ret
.end

.method 0x0600154F RuinaModStudio.Services.StoryPair::GetHashCode
.header 0x3013 3 0x0
  IL_0000: call 0x0A000179  // ::get_Default
  IL_0005: ldarg.0
  IL_0006: call 0x06001530  // RuinaModStudio.Services.StoryPair::get_EqualityContract
  IL_000B: callvirt 0x0A00017A  // ::GetHashCode
  IL_0010: ldc.i4 -1521134295
  IL_0015: mul
  IL_0016: call 0x0A00017B  // ::get_Default
  IL_001B: ldarg.0
  IL_001C: ldfld 0x04001489  // RuinaModStudio.Services.StoryPair::<Name>k__BackingField
  IL_0021: callvirt 0x0A00017C  // ::GetHashCode
  IL_0026: add
  IL_0027: ldc.i4 -1521134295
  IL_002C: mul
  IL_002D: call 0x0A00017B  // ::get_Default
  IL_0032: ldarg.0
  IL_0033: ldfld 0x0400148A  // RuinaModStudio.Services.StoryPair::<TextPath>k__BackingField
  IL_0038: callvirt 0x0A00017C  // ::GetHashCode
  IL_003D: add
  IL_003E: ldc.i4 -1521134295
  IL_0043: mul
  IL_0044: call 0x0A00017B  // ::get_Default
  IL_0049: ldarg.0
  IL_004A: ldfld 0x0400148B  // RuinaModStudio.Services.StoryPair::<EffectPath>k__BackingField
  IL_004F: callvirt 0x0A00017C  // ::GetHashCode
  IL_0054: add
  IL_0055: ldc.i4 -1521134295
  IL_005A: mul
  IL_005B: call 0x0A0004D0  // ::get_Default
  IL_0060: ldarg.0
  IL_0061: ldfld 0x0400148C  // RuinaModStudio.Services.StoryPair::<BaseText>k__BackingField
  IL_0066: callvirt 0x0A0004D1  // ::GetHashCode
  IL_006B: add
  IL_006C: ldc.i4 -1521134295
  IL_0071: mul
  IL_0072: call 0x0A0004D0  // ::get_Default
  IL_0077: ldarg.0
  IL_0078: ldfld 0x0400148D  // RuinaModStudio.Services.StoryPair::<BaseEffect>k__BackingField
  IL_007D: callvirt 0x0A0004D1  // ::GetHashCode
  IL_0082: add
  IL_0083: ldc.i4 -1521134295
  IL_0088: mul
  IL_0089: call 0x0A00017B  // ::get_Default
  IL_008E: ldarg.0
  IL_008F: ldfld 0x0400148E  // RuinaModStudio.Services.StoryPair::<TranslationLanguage>k__BackingField
  IL_0094: callvirt 0x0A00017C  // ::GetHashCode
  IL_0099: add
  IL_009A: ldc.i4 -1521134295
  IL_009F: mul
  IL_00A0: call 0x0A0004D0  // ::get_Default
  IL_00A5: ldarg.0
  IL_00A6: ldfld 0x0400148F  // RuinaModStudio.Services.StoryPair::<Text>k__BackingField
  IL_00AB: callvirt 0x0A0004D1  // ::GetHashCode
  IL_00B0: add
  IL_00B1: ldc.i4 -1521134295
  IL_00B6: mul
  IL_00B7: call 0x0A0004D0  // ::get_Default
  IL_00BC: ldarg.0
  IL_00BD: ldfld 0x04001490  // RuinaModStudio.Services.StoryPair::<Effect>k__BackingField
  IL_00C2: callvirt 0x0A0004D1  // ::GetHashCode
  IL_00C7: add
  IL_00C8: ldc.i4 -1521134295
  IL_00CD: mul
  IL_00CE: call 0x0A0004D0  // ::get_Default
  IL_00D3: ldarg.0
  IL_00D4: ldfld 0x04001491  // RuinaModStudio.Services.StoryPair::initialLine
  IL_00D9: callvirt 0x0A0004D1  // ::GetHashCode
  IL_00DE: add
  IL_00DF: ret
.end

.method 0x06001550 RuinaModStudio.Services.StoryPair::Equals
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: isinst 0x020003AE  // RuinaModStudio.Services.StoryPair
  IL_0007: call 0x06001551  // RuinaModStudio.Services.StoryPair::Equals
  IL_000C: ret
.end

.method 0x06001551 RuinaModStudio.Services.StoryPair::Equals
.header 0x3013 3 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: beq IL_0105
  IL_0007: ldarg.1
  IL_0008: brfalse IL_0103
  IL_000D: ldarg.0
  IL_000E: call 0x06001530  // RuinaModStudio.Services.StoryPair::get_EqualityContract
  IL_0013: ldarg.1
  IL_0014: callvirt 0x06001530  // RuinaModStudio.Services.StoryPair::get_EqualityContract
  IL_0019: call 0x0A00017F  // System.Type::op_Equality
  IL_001E: brfalse IL_0103
  IL_0023: call 0x0A00017B  // ::get_Default
  IL_0028: ldarg.0
  IL_0029: ldfld 0x04001489  // RuinaModStudio.Services.StoryPair::<Name>k__BackingField
  IL_002E: ldarg.1
  IL_002F: ldfld 0x04001489  // RuinaModStudio.Services.StoryPair::<Name>k__BackingField
  IL_0034: callvirt 0x0A000180  // ::Equals
  IL_0039: brfalse IL_0103
  IL_003E: call 0x0A00017B  // ::get_Default
  IL_0043: ldarg.0
  IL_0044: ldfld 0x0400148A  // RuinaModStudio.Services.StoryPair::<TextPath>k__BackingField
  IL_0049: ldarg.1
  IL_004A: ldfld 0x0400148A  // RuinaModStudio.Services.StoryPair::<TextPath>k__BackingField
  IL_004F: callvirt 0x0A000180  // ::Equals
  IL_0054: brfalse IL_0103
  IL_0059: call 0x0A00017B  // ::get_Default
  IL_005E: ldarg.0
  IL_005F: ldfld 0x0400148B  // RuinaModStudio.Services.StoryPair::<EffectPath>k__BackingField
  IL_0064: ldarg.1
  IL_0065: ldfld 0x0400148B  // RuinaModStudio.Services.StoryPair::<EffectPath>k__BackingField
  IL_006A: callvirt 0x0A000180  // ::Equals
  IL_006F: brfalse IL_0103
  IL_0074: call 0x0A0004D0  // ::get_Default
  IL_0079: ldarg.0
  IL_007A: ldfld 0x0400148C  // RuinaModStudio.Services.StoryPair::<BaseText>k__BackingField
  IL_007F: ldarg.1
  IL_0080: ldfld 0x0400148C  // RuinaModStudio.Services.StoryPair::<BaseText>k__BackingField
  IL_0085: callvirt 0x0A0004D2  // ::Equals
  IL_008A: brfalse.s IL_0103
  IL_008C: call 0x0A0004D0  // ::get_Default
  IL_0091: ldarg.0
  IL_0092: ldfld 0x0400148D  // RuinaModStudio.Services.StoryPair::<BaseEffect>k__BackingField
  IL_0097: ldarg.1
  IL_0098: ldfld 0x0400148D  // RuinaModStudio.Services.StoryPair::<BaseEffect>k__BackingField
  IL_009D: callvirt 0x0A0004D2  // ::Equals
  IL_00A2: brfalse.s IL_0103
  IL_00A4: call 0x0A00017B  // ::get_Default
  IL_00A9: ldarg.0
  IL_00AA: ldfld 0x0400148E  // RuinaModStudio.Services.StoryPair::<TranslationLanguage>k__BackingField
  IL_00AF: ldarg.1
  IL_00B0: ldfld 0x0400148E  // RuinaModStudio.Services.StoryPair::<TranslationLanguage>k__BackingField
  IL_00B5: callvirt 0x0A000180  // ::Equals
  IL_00BA: brfalse.s IL_0103
  IL_00BC: call 0x0A0004D0  // ::get_Default
  IL_00C1: ldarg.0
  IL_00C2: ldfld 0x0400148F  // RuinaModStudio.Services.StoryPair::<Text>k__BackingField
  IL_00C7: ldarg.1
  IL_00C8: ldfld 0x0400148F  // RuinaModStudio.Services.StoryPair::<Text>k__BackingField
  IL_00CD: callvirt 0x0A0004D2  // ::Equals
  IL_00D2: brfalse.s IL_0103
  IL_00D4: call 0x0A0004D0  // ::get_Default
  IL_00D9: ldarg.0
  IL_00DA: ldfld 0x04001490  // RuinaModStudio.Services.StoryPair::<Effect>k__BackingField
  IL_00DF: ldarg.1
  IL_00E0: ldfld 0x04001490  // RuinaModStudio.Services.StoryPair::<Effect>k__BackingField
  IL_00E5: callvirt 0x0A0004D2  // ::Equals
  IL_00EA: brfalse.s IL_0103
  IL_00EC: call 0x0A0004D0  // ::get_Default
  IL_00F1: ldarg.0
  IL_00F2: ldfld 0x04001491  // RuinaModStudio.Services.StoryPair::initialLine
  IL_00F7: ldarg.1
  IL_00F8: ldfld 0x04001491  // RuinaModStudio.Services.StoryPair::initialLine
  IL_00FD: callvirt 0x0A0004D2  // ::Equals
  IL_0102: ret
  IL_0103: ldc.i4.0
  IL_0104: ret
  IL_0105: ldc.i4.1
  IL_0106: ret
.end

.method 0x06001552 RuinaModStudio.Services.StoryPair::<Clone>$
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: newobj 0x06001553  // RuinaModStudio.Services.StoryPair::.ctor
  IL_0006: ret
.end

.method 0x06001553 RuinaModStudio.Services.StoryPair::.ctor
.header 0x3013 2 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x0A000008  // System.Object::.ctor
  IL_0006: ldarg.0
  IL_0007: ldarg.1
  IL_0008: ldfld 0x04001489  // RuinaModStudio.Services.StoryPair::<Name>k__BackingField
  IL_000D: stfld 0x04001489  // RuinaModStudio.Services.StoryPair::<Name>k__BackingField
  IL_0012: ldarg.0
  IL_0013: ldarg.1
  IL_0014: ldfld 0x0400148A  // RuinaModStudio.Services.StoryPair::<TextPath>k__BackingField
  IL_0019: stfld 0x0400148A  // RuinaModStudio.Services.StoryPair::<TextPath>k__BackingField
  IL_001E: ldarg.0
  IL_001F: ldarg.1
  IL_0020: ldfld 0x0400148B  // RuinaModStudio.Services.StoryPair::<EffectPath>k__BackingField
  IL_0025: stfld 0x0400148B  // RuinaModStudio.Services.StoryPair::<EffectPath>k__BackingField
  IL_002A: ldarg.0
  IL_002B: ldarg.1
  IL_002C: ldfld 0x0400148C  // RuinaModStudio.Services.StoryPair::<BaseText>k__BackingField
  IL_0031: stfld 0x0400148C  // RuinaModStudio.Services.StoryPair::<BaseText>k__BackingField
  IL_0036: ldarg.0
  IL_0037: ldarg.1
  IL_0038: ldfld 0x0400148D  // RuinaModStudio.Services.StoryPair::<BaseEffect>k__BackingField
  IL_003D: stfld 0x0400148D  // RuinaModStudio.Services.StoryPair::<BaseEffect>k__BackingField
  IL_0042: ldarg.0
  IL_0043: ldarg.1
  IL_0044: ldfld 0x0400148E  // RuinaModStudio.Services.StoryPair::<TranslationLanguage>k__BackingField
  IL_0049: stfld 0x0400148E  // RuinaModStudio.Services.StoryPair::<TranslationLanguage>k__BackingField
  IL_004E: ldarg.0
  IL_004F: ldarg.1
  IL_0050: ldfld 0x0400148F  // RuinaModStudio.Services.StoryPair::<Text>k__BackingField
  IL_0055: stfld 0x0400148F  // RuinaModStudio.Services.StoryPair::<Text>k__BackingField
  IL_005A: ldarg.0
  IL_005B: ldarg.1
  IL_005C: ldfld 0x04001490  // RuinaModStudio.Services.StoryPair::<Effect>k__BackingField
  IL_0061: stfld 0x04001490  // RuinaModStudio.Services.StoryPair::<Effect>k__BackingField
  IL_0066: ldarg.0
  IL_0067: ldarg.1
  IL_0068: ldfld 0x04001491  // RuinaModStudio.Services.StoryPair::initialLine
  IL_006D: stfld 0x04001491  // RuinaModStudio.Services.StoryPair::initialLine
  IL_0072: ret
.end

.method 0x06001554 RuinaModStudio.Services.StoryPair::Deconstruct
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: ldarg.0
  IL_0002: call 0x06001531  // RuinaModStudio.Services.StoryPair::get_Name
  IL_0007: stind.ref
  IL_0008: ldarg.2
  IL_0009: ldarg.0
  IL_000A: call 0x06001533  // RuinaModStudio.Services.StoryPair::get_TextPath
  IL_000F: stind.ref
  IL_0010: ldarg.3
  IL_0011: ldarg.0
  IL_0012: call 0x06001535  // RuinaModStudio.Services.StoryPair::get_EffectPath
  IL_0017: stind.ref
  IL_0018: ldarg.s 4
  IL_001A: ldarg.0
  IL_001B: call 0x06001537  // RuinaModStudio.Services.StoryPair::get_BaseText
  IL_0020: stind.ref
  IL_0021: ldarg.s 5
  IL_0023: ldarg.0
  IL_0024: call 0x06001539  // RuinaModStudio.Services.StoryPair::get_BaseEffect
  IL_0029: stind.ref
  IL_002A: ret
.end

.method 0x06001555 RuinaModStudio.Services.StoryPair::<Timeline>g__Track|48_2
.header 0x3013 2 0x110001a0
  IL_0000: ldarg.2
  IL_0001: ldfld 0x040014A6  // <>c__DisplayClass48_0::fx
  IL_0006: dup
  IL_0007: brtrue.s IL_000D
  IL_0009: pop
  IL_000A: ldnull
  IL_000B: br.s IL_002E
  IL_000D: ldarg.0
  IL_000E: call 0x0A0001E9  // System.Xml.Linq.XName::op_Implicit
  IL_0013: call 0x0A0001EA  // System.Xml.Linq.XContainer::Element
  IL_0018: dup
  IL_0019: brtrue.s IL_001F
  IL_001B: pop
  IL_001C: ldnull
  IL_001D: br.s IL_002E
  IL_001F: ldstr 0x70005F9F  // "Src"
  IL_0024: call 0x0A0001E9  // System.Xml.Linq.XName::op_Implicit
  IL_0029: call 0x0A000200  // System.Xml.Linq.XElement::Attribute
  IL_002E: call 0x0A000201  // System.Xml.Linq.XAttribute::op_Explicit
  IL_0033: stloc.0
  IL_0034: ldloc.0
  IL_0035: brfalse.s IL_004F
  IL_0037: ldloc.0
  IL_0038: brfalse.s IL_0042
  IL_003A: ldloc.0
  IL_003B: call 0x0A0000D0  // System.String::get_Length
  IL_0040: brfalse.s IL_004F
  IL_0042: ldloc.0
  IL_0043: ldstr 0x7001ACDB  // "Continue"
  IL_0048: call 0x0A000062  // System.String::op_Equality
  IL_004D: brfalse.s IL_0053
  IL_004F: ldc.i4.1
  IL_0050: stloc.1
  IL_0051: br.s IL_0055
  IL_0053: ldc.i4.0
  IL_0054: stloc.1
  IL_0055: ldloc.1
  IL_0056: brtrue.s IL_006D
  IL_0058: ldloc.0
  IL_0059: ldstr 0x7001ACD1  // "None"
  IL_005E: call 0x0A000062  // System.String::op_Equality
  IL_0063: brtrue.s IL_0067
  IL_0065: ldloc.0
  IL_0066: ret
  IL_0067: ldstr 0x700012C1  // ""
  IL_006C: ret
  IL_006D: ldarg.1
  IL_006E: ret
.end

.method 0x06001556 Frame::.ctor
.header 0x3013 2 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x04001492  // Frame::<Label>k__BackingField
  IL_0007: ldarg.0
  IL_0008: ldarg.2
  IL_0009: stfld 0x04001493  // Frame::<Stage>k__BackingField
  IL_000E: ldarg.0
  IL_000F: ldarg.3
  IL_0010: stfld 0x04001494  // Frame::<Actors>k__BackingField
  IL_0015: ldarg.0
  IL_0016: ldarg.s 4
  IL_0018: stfld 0x04001495  // Frame::<Content>k__BackingField
  IL_001D: ldarg.0
  IL_001E: ldarg.s 5
  IL_0020: stfld 0x04001496  // Frame::<Audio>k__BackingField
  IL_0025: ldarg.0
  IL_0026: ldarg.s 6
  IL_0028: stfld 0x04001497  // Frame::<Background>k__BackingField
  IL_002D: ldarg.0
  IL_002E: ldarg.s 7
  IL_0030: stfld 0x04001498  // Frame::<Music>k__BackingField
  IL_0035: ldarg.0
  IL_0036: ldarg.s 8
  IL_0038: stfld 0x04001499  // Frame::<Filter>k__BackingField
  IL_003D: ldarg.0
  IL_003E: call 0x0A000008  // System.Object::.ctor
  IL_0043: ret
.end

.method 0x06001557 Frame::get_EqualityContract
.header 0x2 8 0x0
  IL_0000: ldtoken 0x020003AF  // Frame
  IL_0005: call 0x0A000083  // System.Type::GetTypeFromHandle
  IL_000A: ret
.end

.method 0x06001558 Frame::get_Label
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04001492  // Frame::<Label>k__BackingField
  IL_0006: ret
.end

.method 0x06001559 Frame::set_Label
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x04001492  // Frame::<Label>k__BackingField
  IL_0007: ret
.end

.method 0x0600155A Frame::get_Stage
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04001493  // Frame::<Stage>k__BackingField
  IL_0006: ret
.end

.method 0x0600155B Frame::set_Stage
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x04001493  // Frame::<Stage>k__BackingField
  IL_0007: ret
.end

.method 0x0600155C Frame::get_Actors
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04001494  // Frame::<Actors>k__BackingField
  IL_0006: ret
.end

.method 0x0600155D Frame::set_Actors
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x04001494  // Frame::<Actors>k__BackingField
  IL_0007: ret
.end

.method 0x0600155E Frame::get_Content
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04001495  // Frame::<Content>k__BackingField
  IL_0006: ret
.end

.method 0x0600155F Frame::set_Content
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x04001495  // Frame::<Content>k__BackingField
  IL_0007: ret
.end

.method 0x06001560 Frame::get_Audio
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04001496  // Frame::<Audio>k__BackingField
  IL_0006: ret
.end

.method 0x06001561 Frame::set_Audio
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x04001496  // Frame::<Audio>k__BackingField
  IL_0007: ret
.end

.method 0x06001562 Frame::get_Background
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04001497  // Frame::<Background>k__BackingField
  IL_0006: ret
.end

.method 0x06001563 Frame::set_Background
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x04001497  // Frame::<Background>k__BackingField
  IL_0007: ret
.end

.method 0x06001564 Frame::get_Music
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04001498  // Frame::<Music>k__BackingField
  IL_0006: ret
.end

.method 0x06001565 Frame::set_Music
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x04001498  // Frame::<Music>k__BackingField
  IL_0007: ret
.end

.method 0x06001566 Frame::get_Filter
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04001499  // Frame::<Filter>k__BackingField
  IL_0006: ret
.end

.method 0x06001567 Frame::set_Filter
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x04001499  // Frame::<Filter>k__BackingField
  IL_0007: ret
.end

.method 0x06001568 Frame::ToString
.header 0x3013 2 0x1100001c
  IL_0000: newobj 0x0A000174  // System.Text.StringBuilder::.ctor
  IL_0005: stloc.0
  IL_0006: ldloc.0
  IL_0007: ldstr 0x70027455  // "Frame"
  IL_000C: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0011: pop
  IL_0012: ldloc.0
  IL_0013: ldstr 0x7000189D  // " { "
  IL_0018: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_001D: pop
  IL_001E: ldarg.0
  IL_001F: ldloc.0
  IL_0020: call 0x06001569  // Frame::PrintMembers
  IL_0025: brfalse.s IL_0030
  IL_0027: ldloc.0
  IL_0028: ldc.i4.s 32
  IL_002A: callvirt 0x0A000176  // System.Text.StringBuilder::Append
  IL_002F: pop
  IL_0030: ldloc.0
  IL_0031: ldc.i4.s 125
  IL_0033: callvirt 0x0A000176  // System.Text.StringBuilder::Append
  IL_0038: pop
  IL_0039: ldloc.0
  IL_003A: callvirt 0x0A00001C  // System.Object::ToString
  IL_003F: ret
.end

.method 0x06001569 Frame::PrintMembers
.header 0x3013 2 0x0
  IL_0000: call 0x0A000177  // System.Runtime.CompilerServices.RuntimeHelpers::EnsureSufficientExecutionStack
  IL_0005: ldarg.1
  IL_0006: ldstr 0x7002661C  // "Label = "
  IL_000B: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0010: pop
  IL_0011: ldarg.1
  IL_0012: ldarg.0
  IL_0013: call 0x06001558  // Frame::get_Label
  IL_0018: callvirt 0x0A000178  // System.Text.StringBuilder::Append
  IL_001D: pop
  IL_001E: ldarg.1
  IL_001F: ldstr 0x70027461  // ", Stage = "
  IL_0024: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0029: pop
  IL_002A: ldarg.1
  IL_002B: ldarg.0
  IL_002C: call 0x0600155A  // Frame::get_Stage
  IL_0031: callvirt 0x0A000178  // System.Text.StringBuilder::Append
  IL_0036: pop
  IL_0037: ldarg.1
  IL_0038: ldstr 0x70027477  // ", Actors = "
  IL_003D: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0042: pop
  IL_0043: ldarg.1
  IL_0044: ldarg.0
  IL_0045: call 0x0600155C  // Frame::get_Actors
  IL_004A: callvirt 0x0A000178  // System.Text.StringBuilder::Append
  IL_004F: pop
  IL_0050: ldarg.1
  IL_0051: ldstr 0x7002748F  // ", Content = "
  IL_0056: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_005B: pop
  IL_005C: ldarg.1
  IL_005D: ldarg.0
  IL_005E: call 0x0600155E  // Frame::get_Content
  IL_0063: callvirt 0x0A000178  // System.Text.StringBuilder::Append
  IL_0068: pop
  IL_0069: ldarg.1
  IL_006A: ldstr 0x7001F394  // ", Audio = "
  IL_006F: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0074: pop
  IL_0075: ldarg.1
  IL_0076: ldarg.0
  IL_0077: call 0x06001560  // Frame::get_Audio
  IL_007C: callvirt 0x0A000178  // System.Text.StringBuilder::Append
  IL_0081: pop
  IL_0082: ldarg.1
  IL_0083: ldstr 0x700274A9  // ", Background = "
  IL_0088: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_008D: pop
  IL_008E: ldarg.1
  IL_008F: ldarg.0
  IL_0090: call 0x06001562  // Frame::get_Background
  IL_0095: callvirt 0x0A000178  // System.Text.StringBuilder::Append
  IL_009A: pop
  IL_009B: ldarg.1
  IL_009C: ldstr 0x700274C9  // ", Music = "
  IL_00A1: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_00A6: pop
  IL_00A7: ldarg.1
  IL_00A8: ldarg.0
  IL_00A9: call 0x06001564  // Frame::get_Music
  IL_00AE: callvirt 0x0A000178  // System.Text.StringBuilder::Append
  IL_00B3: pop
  IL_00B4: ldarg.1
  IL_00B5: ldstr 0x700274DF  // ", Filter = "
  IL_00BA: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_00BF: pop
  IL_00C0: ldarg.1
  IL_00C1: ldarg.0
  IL_00C2: call 0x06001566  // Frame::get_Filter
  IL_00C7: callvirt 0x0A000178  // System.Text.StringBuilder::Append
  IL_00CC: pop
  IL_00CD: ldc.i4.1
  IL_00CE: ret
.end

.method 0x0600156A Frame::op_Inequality
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: call 0x0600156B  // Frame::op_Equality
  IL_0007: ldc.i4.0
  IL_0008: ceq
  IL_000A: ret
.end

.method 0x0600156B Frame::op_Equality
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: beq.s IL_0011
  IL_0004: ldarg.0
  IL_0005: brfalse.s IL_000F
  IL_0007: ldarg.0
  IL_0008: ldarg.1
  IL_0009: callvirt 0x0600156E  // Frame::Equals
  IL_000E: ret
  IL_000F: ldc.i4.0
  IL_0010: ret
  IL_0011: ldc.i4.1
  IL_0012: ret
.end

.method 0x0600156C Frame::GetHashCode
.header 0x3013 3 0x0
  IL_0000: call 0x0A000179  // ::get_Default
  IL_0005: ldarg.0
  IL_0006: call 0x06001557  // Frame::get_EqualityContract
  IL_000B: callvirt 0x0A00017A  // ::GetHashCode
  IL_0010: ldc.i4 -1521134295
  IL_0015: mul
  IL_0016: call 0x0A00017B  // ::get_Default
  IL_001B: ldarg.0
  IL_001C: ldfld 0x04001492  // Frame::<Label>k__BackingField
  IL_0021: callvirt 0x0A00017C  // ::GetHashCode
  IL_0026: add
  IL_0027: ldc.i4 -1521134295
  IL_002C: mul
  IL_002D: call 0x0A00017B  // ::get_Default
  IL_0032: ldarg.0
  IL_0033: ldfld 0x04001493  // Frame::<Stage>k__BackingField
  IL_0038: callvirt 0x0A00017C  // ::GetHashCode
  IL_003D: add
  IL_003E: ldc.i4 -1521134295
  IL_0043: mul
  IL_0044: call 0x0A00017B  // ::get_Default
  IL_0049: ldarg.0
  IL_004A: ldfld 0x04001494  // Frame::<Actors>k__BackingField
  IL_004F: callvirt 0x0A00017C  // ::GetHashCode
  IL_0054: add
  IL_0055: ldc.i4 -1521134295
  IL_005A: mul
  IL_005B: call 0x0A00017B  // ::get_Default
  IL_0060: ldarg.0
  IL_0061: ldfld 0x04001495  // Frame::<Content>k__BackingField
  IL_0066: callvirt 0x0A00017C  // ::GetHashCode
  IL_006B: add
  IL_006C: ldc.i4 -1521134295
  IL_0071: mul
  IL_0072: call 0x0A00017B  // ::get_Default
  IL_0077: ldarg.0
  IL_0078: ldfld 0x04001496  // Frame::<Audio>k__BackingField
  IL_007D: callvirt 0x0A00017C  // ::GetHashCode
  IL_0082: add
  IL_0083: ldc.i4 -1521134295
  IL_0088: mul
  IL_0089: call 0x0A00017B  // ::get_Default
  IL_008E: ldarg.0
  IL_008F: ldfld 0x04001497  // Frame::<Background>k__BackingField
  IL_0094: callvirt 0x0A00017C  // ::GetHashCode
  IL_0099: add
  IL_009A: ldc.i4 -1521134295
  IL_009F: mul
  IL_00A0: call 0x0A00017B  // ::get_Default
  IL_00A5: ldarg.0
  IL_00A6: ldfld 0x04001498  // Frame::<Music>k__BackingField
  IL_00AB: callvirt 0x0A00017C  // ::GetHashCode
  IL_00B0: add
  IL_00B1: ldc.i4 -1521134295
  IL_00B6: mul
  IL_00B7: call 0x0A00017B  // ::get_Default
  IL_00BC: ldarg.0
  IL_00BD: ldfld 0x04001499  // Frame::<Filter>k__BackingField
  IL_00C2: callvirt 0x0A00017C  // ::GetHashCode
  IL_00C7: add
  IL_00C8: ret
.end

.method 0x0600156D Frame::Equals
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: isinst 0x020003AF  // Frame
  IL_0007: call 0x0600156E  // Frame::Equals
  IL_000C: ret
.end

.method 0x0600156E Frame::Equals
.header 0x3013 3 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: beq IL_00EA
  IL_0007: ldarg.1
  IL_0008: brfalse IL_00E8
  IL_000D: ldarg.0
  IL_000E: call 0x06001557  // Frame::get_EqualityContract
  IL_0013: ldarg.1
  IL_0014: callvirt 0x06001557  // Frame::get_EqualityContract
  IL_0019: call 0x0A00017F  // System.Type::op_Equality
  IL_001E: brfalse IL_00E8
  IL_0023: call 0x0A00017B  // ::get_Default
  IL_0028: ldarg.0
  IL_0029: ldfld 0x04001492  // Frame::<Label>k__BackingField
  IL_002E: ldarg.1
  IL_002F: ldfld 0x04001492  // Frame::<Label>k__BackingField
  IL_0034: callvirt 0x0A000180  // ::Equals
  IL_0039: brfalse IL_00E8
  IL_003E: call 0x0A00017B  // ::get_Default
  IL_0043: ldarg.0
  IL_0044: ldfld 0x04001493  // Frame::<Stage>k__BackingField
  IL_0049: ldarg.1
  IL_004A: ldfld 0x04001493  // Frame::<Stage>k__BackingField
  IL_004F: callvirt 0x0A000180  // ::Equals
  IL_0054: brfalse IL_00E8
  IL_0059: call 0x0A00017B  // ::get_Default
  IL_005E: ldarg.0
  IL_005F: ldfld 0x04001494  // Frame::<Actors>k__BackingField
  IL_0064: ldarg.1
  IL_0065: ldfld 0x04001494  // Frame::<Actors>k__BackingField
  IL_006A: callvirt 0x0A000180  // ::Equals
  IL_006F: brfalse.s IL_00E8
  IL_0071: call 0x0A00017B  // ::get_Default
  IL_0076: ldarg.0
  IL_0077: ldfld 0x04001495  // Frame::<Content>k__BackingField
  IL_007C: ldarg.1
  IL_007D: ldfld 0x04001495  // Frame::<Content>k__BackingField
  IL_0082: callvirt 0x0A000180  // ::Equals
  IL_0087: brfalse.s IL_00E8
  IL_0089: call 0x0A00017B  // ::get_Default
  IL_008E: ldarg.0
  IL_008F: ldfld 0x04001496  // Frame::<Audio>k__BackingField
  IL_0094: ldarg.1
  IL_0095: ldfld 0x04001496  // Frame::<Audio>k__BackingField
  IL_009A: callvirt 0x0A000180  // ::Equals
  IL_009F: brfalse.s IL_00E8
  IL_00A1: call 0x0A00017B  // ::get_Default
  IL_00A6: ldarg.0
  IL_00A7: ldfld 0x04001497  // Frame::<Background>k__BackingField
  IL_00AC: ldarg.1
  IL_00AD: ldfld 0x04001497  // Frame::<Background>k__BackingField
  IL_00B2: callvirt 0x0A000180  // ::Equals
  IL_00B7: brfalse.s IL_00E8
  IL_00B9: call 0x0A00017B  // ::get_Default
  IL_00BE: ldarg.0
  IL_00BF: ldfld 0x04001498  // Frame::<Music>k__BackingField
  IL_00C4: ldarg.1
  IL_00C5: ldfld 0x04001498  // Frame::<Music>k__BackingField
  IL_00CA: callvirt 0x0A000180  // ::Equals
  IL_00CF: brfalse.s IL_00E8
  IL_00D1: call 0x0A00017B  // ::get_Default
  IL_00D6: ldarg.0
  IL_00D7: ldfld 0x04001499  // Frame::<Filter>k__BackingField
  IL_00DC: ldarg.1
  IL_00DD: ldfld 0x04001499  // Frame::<Filter>k__BackingField
  IL_00E2: callvirt 0x0A000180  // ::Equals
  IL_00E7: ret
  IL_00E8: ldc.i4.0
  IL_00E9: ret
  IL_00EA: ldc.i4.1
  IL_00EB: ret
.end

.method 0x0600156F Frame::<Clone>$
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: newobj 0x06001570  // Frame::.ctor
  IL_0006: ret
.end

.method 0x06001570 Frame::.ctor
.header 0x3013 2 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x0A000008  // System.Object::.ctor
  IL_0006: ldarg.0
  IL_0007: ldarg.1
  IL_0008: ldfld 0x04001492  // Frame::<Label>k__BackingField
  IL_000D: stfld 0x04001492  // Frame::<Label>k__BackingField
  IL_0012: ldarg.0
  IL_0013: ldarg.1
  IL_0014: ldfld 0x04001493  // Frame::<Stage>k__BackingField
  IL_0019: stfld 0x04001493  // Frame::<Stage>k__BackingField
  IL_001E: ldarg.0
  IL_001F: ldarg.1
  IL_0020: ldfld 0x04001494  // Frame::<Actors>k__BackingField
  IL_0025: stfld 0x04001494  // Frame::<Actors>k__BackingField
  IL_002A: ldarg.0
  IL_002B: ldarg.1
  IL_002C: ldfld 0x04001495  // Frame::<Content>k__BackingField
  IL_0031: stfld 0x04001495  // Frame::<Content>k__BackingField
  IL_0036: ldarg.0
  IL_0037: ldarg.1
  IL_0038: ldfld 0x04001496  // Frame::<Audio>k__BackingField
  IL_003D: stfld 0x04001496  // Frame::<Audio>k__BackingField
  IL_0042: ldarg.0
  IL_0043: ldarg.1
  IL_0044: ldfld 0x04001497  // Frame::<Background>k__BackingField
  IL_0049: stfld 0x04001497  // Frame::<Background>k__BackingField
  IL_004E: ldarg.0
  IL_004F: ldarg.1
  IL_0050: ldfld 0x04001498  // Frame::<Music>k__BackingField
  IL_0055: stfld 0x04001498  // Frame::<Music>k__BackingField
  IL_005A: ldarg.0
  IL_005B: ldarg.1
  IL_005C: ldfld 0x04001499  // Frame::<Filter>k__BackingField
  IL_0061: stfld 0x04001499  // Frame::<Filter>k__BackingField
  IL_0066: ret
.end

.method 0x06001571 Frame::Deconstruct
.header 0x3013 2 0x0
  IL_0000: ldarg.1
  IL_0001: ldarg.0
  IL_0002: call 0x06001558  // Frame::get_Label
  IL_0007: stind.ref
  IL_0008: ldarg.2
  IL_0009: ldarg.0
  IL_000A: call 0x0600155A  // Frame::get_Stage
  IL_000F: stind.ref
  IL_0010: ldarg.3
  IL_0011: ldarg.0
  IL_0012: call 0x0600155C  // Frame::get_Actors
  IL_0017: stind.ref
  IL_0018: ldarg.s 4
  IL_001A: ldarg.0
  IL_001B: call 0x0600155E  // Frame::get_Content
  IL_0020: stind.ref
  IL_0021: ldarg.s 5
  IL_0023: ldarg.0
  IL_0024: call 0x06001560  // Frame::get_Audio
  IL_0029: stind.ref
  IL_002A: ldarg.s 6
  IL_002C: ldarg.0
  IL_002D: call 0x06001562  // Frame::get_Background
  IL_0032: stind.ref
  IL_0033: ldarg.s 7
  IL_0035: ldarg.0
  IL_0036: call 0x06001564  // Frame::get_Music
  IL_003B: stind.ref
  IL_003C: ldarg.s 8
  IL_003E: ldarg.0
  IL_003F: call 0x06001566  // Frame::get_Filter
  IL_0044: stind.ref
  IL_0045: ret
.end

.method 0x06001572 <>c::.cctor
.header 0x2 8 0x0
  IL_0000: newobj 0x06001573  // <>c::.ctor
  IL_0005: stsfld 0x0400149B  // <>c::<>9
  IL_000A: ret
.end

.method 0x06001576 <>c::<Append>b__45_0
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: call 0x06001541  // RuinaModStudio.Services.StoryPair::Id
  IL_0006: call 0x0A0007E3  // System.Int32::Parse
  IL_000B: ret
.end

.method 0x06001578 <>c::<Timeline>b__48_1
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: call 0x2B0000A8  // System.Linq.Enumerable::Count
  IL_0006: ret
.end

.method 0x06001579 <>c::<Timeline>b__48_3
.header 0x3013 3 0x11000012
  IL_0000: ldloca.s 0
  IL_0002: ldc.i4.5
  IL_0003: ldc.i4.3
  IL_0004: call 0x0A0000C7  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::.ctor
  IL_0009: ldloca.s 0
  IL_000B: ldarg.1
  IL_000C: ldstr 0x7000E777  // "Pos"
  IL_0011: call 0x0A0001E9  // System.Xml.Linq.XName::op_Implicit
  IL_0016: callvirt 0x0A000200  // System.Xml.Linq.XElement::Attribute
  IL_001B: dup
  IL_001C: brtrue.s IL_0022
  IL_001E: pop
  IL_001F: ldnull
  IL_0020: br.s IL_0027
  IL_0022: call 0x0A0002CD  // System.Xml.Linq.XAttribute::get_Value
  IL_0027: call 0x0A0000CB  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_002C: ldloca.s 0
  IL_002E: ldstr 0x70004E46  // "  "
  IL_0033: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_0038: ldloca.s 0
  IL_003A: ldarg.1
  IL_003B: ldstr 0x7000308E  // "Name"
  IL_0040: call 0x0A0001E9  // System.Xml.Linq.XName::op_Implicit
  IL_0045: callvirt 0x0A000200  // System.Xml.Linq.XElement::Attribute
  IL_004A: dup
  IL_004B: brtrue.s IL_0051
  IL_004D: pop
  IL_004E: ldnull
  IL_004F: br.s IL_0056
  IL_0051: call 0x0A0002CD  // System.Xml.Linq.XAttribute::get_Value
  IL_0056: call 0x0A0000CB  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_005B: ldloca.s 0
  IL_005D: ldstr 0x7000240C  // " · "
  IL_0062: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_0067: ldloca.s 0
  IL_0069: ldarg.1
  IL_006A: ldstr 0x7001089B  // "Face"
  IL_006F: call 0x0A0001E9  // System.Xml.Linq.XName::op_Implicit
  IL_0074: callvirt 0x0A000200  // System.Xml.Linq.XElement::Attribute
  IL_0079: dup
  IL_007A: brtrue.s IL_0080
  IL_007C: pop
  IL_007D: ldnull
  IL_007E: br.s IL_0085
  IL_0080: call 0x0A0002CD  // System.Xml.Linq.XAttribute::get_Value
  IL_0085: call 0x0A0000CB  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_008A: ldloca.s 0
  IL_008C: call 0x0A0000CE  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::ToStringAndClear
  IL_0091: ret
.end

.method 0x0600157A <>c::<Validate>b__49_0
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: ldstr 0x70004EDA  // "Dialog"
  IL_0006: call 0x0A0001E9  // System.Xml.Linq.XName::op_Implicit
  IL_000B: callvirt 0x0A0001EB  // System.Xml.Linq.XContainer::Elements
  IL_0010: ret
.end

.method 0x0600157C <>c__DisplayClass38_0::<Ambiguous>b__0
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: call 0x06001541  // RuinaModStudio.Services.StoryPair::Id
  IL_0006: ldarg.0
  IL_0007: ldfld 0x040014A3  // <>c__DisplayClass38_0::line
  IL_000C: call 0x06001541  // RuinaModStudio.Services.StoryPair::Id
  IL_0011: call 0x0A000062  // System.String::op_Equality
  IL_0016: ret
.end

.method 0x0600157E <>c__DisplayClass39_0::<Event>b__0
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: call 0x06001541  // RuinaModStudio.Services.StoryPair::Id
  IL_0006: ldarg.0
  IL_0007: ldfld 0x040014A4  // <>c__DisplayClass39_0::line
  IL_000C: call 0x06001541  // RuinaModStudio.Services.StoryPair::Id
  IL_0011: call 0x0A000062  // System.String::op_Equality
  IL_0016: ret
.end

.method 0x06001580 <>c__DisplayClass40_0::<EnsureEvent>b__0
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: call 0x06001541  // RuinaModStudio.Services.StoryPair::Id
  IL_0006: call 0x0A0007E3  // System.Int32::Parse
  IL_000B: ldarg.0
  IL_000C: ldfld 0x040014A5  // <>c__DisplayClass40_0::n
  IL_0011: cgt
  IL_0013: ret
.end

.method 0x06001581 <Timeline>d__48::.ctor
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x0A000008  // System.Object::.ctor
  IL_0006: ldarg.0
  IL_0007: ldarg.1
  IL_0008: stfld 0x040014A7  // <Timeline>d__48::<>1__state
  IL_000D: ldarg.0
  IL_000E: call 0x0A0004E5  // System.Environment::get_CurrentManagedThreadId
  IL_0013: stfld 0x040014A9  // <Timeline>d__48::<>l__initialThreadId
  IL_0018: ret
.end

.method 0x06001582 <Timeline>d__48::System.IDisposable.Dispose
.header 0x301b 2 0x11000020
  IL_0000: ldarg.0
  IL_0001: ldfld 0x040014A7  // <Timeline>d__48::<>1__state
  IL_0006: stloc.0
  IL_0007: ldloc.0
  IL_0008: ldc.i4.s -3
  IL_000A: beq.s IL_0010
  IL_000C: ldloc.0
  IL_000D: ldc.i4.1
  IL_000E: bne.un.s IL_001A
  IL_0010: nop
  IL_0011: leave.s IL_001A
  IL_0013: ldarg.0
  IL_0014: call 0x06001584  // <Timeline>d__48::<>m__Finally1
  IL_0019: endfinally
  IL_001A: ldarg.0
  IL_001B: ldnull
  IL_001C: stfld 0x040014AB  // <Timeline>d__48::<groups>5__2
  IL_0021: ldarg.0
  IL_0022: ldnull
  IL_0023: stfld 0x040014AC  // <Timeline>d__48::<effects>5__3
  IL_0028: ldarg.0
  IL_0029: ldnull
  IL_002A: stfld 0x040014AD  // <Timeline>d__48::<bg>5__4
  IL_002F: ldarg.0
  IL_0030: ldnull
  IL_0031: stfld 0x040014AE  // <Timeline>d__48::<filter>5__5
  IL_0036: ldarg.0
  IL_0037: ldnull
  IL_0038: stfld 0x040014AF  // <Timeline>d__48::<music>5__6
  IL_003D: ldarg.0
  IL_003E: ldnull
  IL_003F: stfld 0x040014B0  // <Timeline>d__48::<actors>5__7
  IL_0044: ldarg.0
  IL_0045: ldnull
  IL_0046: stfld 0x040014B1  // <Timeline>d__48::<place>5__8
  IL_004B: ldarg.0
  IL_004C: ldnull
  IL_004D: stfld 0x040014B2  // <Timeline>d__48::<>7__wrap8
  IL_0052: ldarg.0
  IL_0053: ldc.i4.s -2
  IL_0055: stfld 0x040014A7  // <Timeline>d__48::<>1__state
  IL_005A: ret
.eh.small 2 17 2 19 7 0
.end

.method 0x06001583 <Timeline>d__48::MoveNext
.header 0x301b 9 0x110004fc
  IL_0000: ldarg.0
  IL_0001: ldfld 0x040014A7  // <Timeline>d__48::<>1__state
  IL_0006: stloc.1
  IL_0007: ldarg.0
  IL_0008: ldfld 0x040014AA  // <Timeline>d__48::<>4__this
  IL_000D: stloc.2
  IL_000E: ldloc.1
  IL_000F: brfalse.s IL_001F
  IL_0011: ldloc.1
  IL_0012: ldc.i4.1
  IL_0013: beq IL_0541
  IL_0018: ldc.i4.0
  IL_0019: stloc.0
  IL_001A: leave IL_0571
  IL_001F: ldarg.0
  IL_0020: ldc.i4.m1
  IL_0021: stfld 0x040014A7  // <Timeline>d__48::<>1__state
  IL_0026: ldarg.0
  IL_0027: ldloc.2
  IL_0028: call 0x0600153F  // RuinaModStudio.Services.StoryPair::get_Lines
  IL_002D: ldsfld 0x0400149A  // <>O::<0>__Id
  IL_0032: dup
  IL_0033: brtrue.s IL_0048
  IL_0035: pop
  IL_0036: ldnull
  IL_0037: ldftn 0x06001541  // RuinaModStudio.Services.StoryPair::Id
  IL_003D: newobj 0x0A00030E  // ::.ctor
  IL_0042: dup
  IL_0043: stsfld 0x0400149A  // <>O::<0>__Id
  IL_0048: call 0x2B000197  // System.Linq.Enumerable::GroupBy
  IL_004D: ldsfld 0x0400149F  // <>c::<>9__48_0
  IL_0052: dup
  IL_0053: brtrue.s IL_006C
  IL_0055: pop
  IL_0056: ldsfld 0x0400149B  // <>c::<>9
  IL_005B: ldftn 0x06001577  // <>c::<Timeline>b__48_0
  IL_0061: newobj 0x0A0007C1  // ::.ctor
  IL_0066: dup
  IL_0067: stsfld 0x0400149F  // <>c::<>9__48_0
  IL_006C: ldsfld 0x040014A0  // <>c::<>9__48_1
  IL_0071: dup
  IL_0072: brtrue.s IL_008B
  IL_0074: pop
  IL_0075: ldsfld 0x0400149B  // <>c::<>9
  IL_007A: ldftn 0x06001578  // <>c::<Timeline>b__48_1
  IL_0080: newobj 0x0A000C16  // ::.ctor
  IL_0085: dup
  IL_0086: stsfld 0x040014A0  // <>c::<>9__48_1
  IL_008B: call 0x2B0005D1  // System.Linq.Enumerable::ToDictionary
  IL_0090: stfld 0x040014AB  // <Timeline>d__48::<groups>5__2
  IL_0095: ldarg.0
  IL_0096: ldloc.2
  IL_0097: call 0x0600153E  // RuinaModStudio.Services.StoryPair::get_Effect
  IL_009C: ldstr 0x7000604B  // "Dialogue"
  IL_00A1: call 0x0A0001E9  // System.Xml.Linq.XName::op_Implicit
  IL_00A6: callvirt 0x0A0001EB  // System.Xml.Linq.XContainer::Elements
  IL_00AB: ldsfld 0x0400149A  // <>O::<0>__Id
  IL_00B0: dup
  IL_00B1: brtrue.s IL_00C8
  IL_00B3: pop
  IL_00B4: ldnull
  IL_00B5: ldftn 0x06001541  // RuinaModStudio.Services.StoryPair::Id
  IL_00BB: newobj 0x0A00030E  // ::.ctor
  IL_00C0: dup
  IL_00C1: stsfld 0x0400149A  // <>O::<0>__Id
  IL_00C6: stloc.3
  IL_00C7: ldloc.3
  IL_00C8: call 0x2B000462  // System.Linq.Enumerable::ToDictionary
  IL_00CD: stfld 0x040014AC  // <Timeline>d__48::<effects>5__3
  IL_00D2: ldarg.0
  IL_00D3: ldstr 0x700012C1  // ""
  IL_00D8: stfld 0x040014AD  // <Timeline>d__48::<bg>5__4
  IL_00DD: ldarg.0
  IL_00DE: ldstr 0x700012C1  // ""
  IL_00E3: stfld 0x040014AE  // <Timeline>d__48::<filter>5__5
  IL_00E8: ldarg.0
  IL_00E9: ldstr 0x700012C1  // ""
  IL_00EE: stfld 0x040014AF  // <Timeline>d__48::<music>5__6
  IL_00F3: ldarg.0
  IL_00F4: ldstr 0x700012C1  // ""
  IL_00F9: stfld 0x040014B0  // <Timeline>d__48::<actors>5__7
  IL_00FE: ldarg.0
  IL_00FF: ldnull
  IL_0100: stfld 0x040014B1  // <Timeline>d__48::<place>5__8
  IL_0105: ldarg.0
  IL_0106: ldloc.2
  IL_0107: call 0x0600153F  // RuinaModStudio.Services.StoryPair::get_Lines
  IL_010C: callvirt 0x0A0002CB  // ::GetEnumerator
  IL_0111: stfld 0x040014B2  // <Timeline>d__48::<>7__wrap8
  IL_0116: ldarg.0
  IL_0117: ldc.i4.s -3
  IL_0119: stfld 0x040014A7  // <Timeline>d__48::<>1__state
  IL_011E: br IL_0549
  IL_0123: ldarg.0
  IL_0124: ldfld 0x040014B2  // <Timeline>d__48::<>7__wrap8
  IL_0129: callvirt 0x0A0002CC  // ::get_Current
  IL_012E: stloc.s 4
  IL_0130: ldarg.0
  IL_0131: ldfld 0x040014B1  // <Timeline>d__48::<place>5__8
  IL_0136: ldloc.s 4
  IL_0138: callvirt 0x0A000675  // System.Xml.Linq.XObject::get_Parent
  IL_013D: beq.s IL_0178
  IL_013F: ldarg.0
  IL_0140: ldarg.0
  IL_0141: ldarg.0
  IL_0142: ldarg.0
  IL_0143: ldstr 0x700012C1  // ""
  IL_0148: dup
  IL_0149: stloc.s 11
  IL_014B: stfld 0x040014B0  // <Timeline>d__48::<actors>5__7
  IL_0150: ldloc.s 11
  IL_0152: dup
  IL_0153: stloc.s 11
  IL_0155: stfld 0x040014AF  // <Timeline>d__48::<music>5__6
  IL_015A: ldloc.s 11
  IL_015C: dup
  IL_015D: stloc.s 11
  IL_015F: stfld 0x040014AE  // <Timeline>d__48::<filter>5__5
  IL_0164: ldloc.s 11
  IL_0166: stfld 0x040014AD  // <Timeline>d__48::<bg>5__4
  IL_016B: ldarg.0
  IL_016C: ldloc.s 4
  IL_016E: callvirt 0x0A000675  // System.Xml.Linq.XObject::get_Parent
  IL_0173: stfld 0x040014B1  // <Timeline>d__48::<place>5__8
  IL_0178: ldloc.s 4
  IL_017A: call 0x06001541  // RuinaModStudio.Services.StoryPair::Id
  IL_017F: stloc.s 6
  IL_0181: ldarg.0
  IL_0182: ldfld 0x040014AB  // <Timeline>d__48::<groups>5__2
  IL_0187: ldloc.s 6
  IL_0189: callvirt 0x0A000C17  // ::get_Item
  IL_018E: ldc.i4.1
  IL_018F: cgt
  IL_0191: stloc.s 7
  IL_0193: ldloca.s 5
  IL_0195: ldloc.s 7
  IL_0197: brtrue.s IL_01A8
  IL_0199: ldarg.0
  IL_019A: ldfld 0x040014AC  // <Timeline>d__48::<effects>5__3
  IL_019F: ldloc.s 6
  IL_01A1: call 0x2B0002CB  // System.Collections.Generic.CollectionExtensions::GetValueOrDefault
  IL_01A6: br.s IL_01A9
  IL_01A8: ldnull
  IL_01A9: stfld 0x040014A6  // <>c__DisplayClass48_0::fx
  IL_01AE: ldarg.0
  IL_01AF: ldstr 0x70005F99  // "Bg"
  IL_01B4: ldarg.0
  IL_01B5: ldfld 0x040014AD  // <Timeline>d__48::<bg>5__4
  IL_01BA: ldloca.s 5
  IL_01BC: call 0x06001555  // RuinaModStudio.Services.StoryPair::<Timeline>g__Track|48_2
  IL_01C1: stfld 0x040014AD  // <Timeline>d__48::<bg>5__4
  IL_01C6: ldarg.0
  IL_01C7: ldstr 0x70005FAF  // "Filter"
  IL_01CC: ldarg.0
  IL_01CD: ldfld 0x040014AE  // <Timeline>d__48::<filter>5__5
  IL_01D2: ldloca.s 5
  IL_01D4: call 0x06001555  // RuinaModStudio.Services.StoryPair::<Timeline>g__Track|48_2
  IL_01D9: stfld 0x040014AE  // <Timeline>d__48::<filter>5__5
  IL_01DE: ldloc.s 5
  IL_01E0: ldfld 0x040014A6  // <>c__DisplayClass48_0::fx
  IL_01E5: dup
  IL_01E6: brtrue.s IL_01EC
  IL_01E8: pop
  IL_01E9: ldnull
  IL_01EA: br.s IL_0211
  IL_01EC: ldstr 0x70005FA7  // "Bgm"
  IL_01F1: call 0x0A0001E9  // System.Xml.Linq.XName::op_Implicit
  IL_01F6: call 0x0A0001EA  // System.Xml.Linq.XContainer::Element
  IL_01FB: dup
  IL_01FC: brtrue.s IL_0202
  IL_01FE: pop
  IL_01FF: ldnull
  IL_0200: br.s IL_0211
  IL_0202: ldstr 0x70016C40  // "PrevBgm"
  IL_0207: call 0x0A0001E9  // System.Xml.Linq.XName::op_Implicit
  IL_020C: call 0x0A000200  // System.Xml.Linq.XElement::Attribute
  IL_0211: call 0x0A000201  // System.Xml.Linq.XAttribute::op_Explicit
  IL_0216: ldstr 0x700274F7  // "Off"
  IL_021B: call 0x0A000062  // System.String::op_Equality
  IL_0220: brfalse.s IL_022D
  IL_0222: ldarg.0
  IL_0223: ldstr 0x700012C1  // ""
  IL_0228: stfld 0x040014AF  // <Timeline>d__48::<music>5__6
  IL_022D: ldarg.0
  IL_022E: ldstr 0x70005FA7  // "Bgm"
  IL_0233: ldarg.0
  IL_0234: ldfld 0x040014AF  // <Timeline>d__48::<music>5__6
  IL_0239: ldloca.s 5
  IL_023B: call 0x06001555  // RuinaModStudio.Services.StoryPair::<Timeline>g__Track|48_2
  IL_0240: stfld 0x040014AF  // <Timeline>d__48::<music>5__6
  IL_0245: ldloc.s 5
  IL_0247: ldfld 0x040014A6  // <>c__DisplayClass48_0::fx
  IL_024C: dup
  IL_024D: brtrue.s IL_0253
  IL_024F: pop
  IL_0250: ldnull
  IL_0251: br.s IL_0262
  IL_0253: ldstr 0x70005FBD  // "CharacterList"
  IL_0258: call 0x0A0001E9  // System.Xml.Linq.XName::op_Implicit
  IL_025D: call 0x0A0001EA  // System.Xml.Linq.XContainer::Element
  IL_0262: stloc.s 8
  IL_0264: ldloc.s 8
  IL_0266: brfalse.s IL_02AD
  IL_0268: ldarg.0
  IL_0269: ldstr 0x7000E09E  // "     "
  IL_026E: ldloc.s 8
  IL_0270: ldstr 0x70005FD9  // "Character"
  IL_0275: call 0x0A0001E9  // System.Xml.Linq.XName::op_Implicit
  IL_027A: callvirt 0x0A0001EB  // System.Xml.Linq.XContainer::Elements
  IL_027F: ldsfld 0x040014A1  // <>c::<>9__48_3
  IL_0284: dup
  IL_0285: brtrue.s IL_029E
  IL_0287: pop
  IL_0288: ldsfld 0x0400149B  // <>c::<>9
  IL_028D: ldftn 0x06001579  // <>c::<Timeline>b__48_3
  IL_0293: newobj 0x0A00030E  // ::.ctor
  IL_0298: dup
  IL_0299: stsfld 0x040014A1  // <>c::<>9__48_3
  IL_029E: call 0x2B000097  // System.Linq.Enumerable::Select
  IL_02A3: call 0x0A0001EE  // System.String::Join
  IL_02A8: stfld 0x040014B0  // <Timeline>d__48::<actors>5__7
  IL_02AD: ldloc.s 4
  IL_02AF: ldstr 0x70005F13  // "Teller"
  IL_02B4: call 0x0A0001E9  // System.Xml.Linq.XName::op_Implicit
  IL_02B9: callvirt 0x0A0001EA  // System.Xml.Linq.XContainer::Element
  IL_02BE: dup
  IL_02BF: brtrue.s IL_02C5
  IL_02C1: pop
  IL_02C2: ldnull
  IL_02C3: br.s IL_02CA
  IL_02C5: call 0x0A0002CE  // System.Xml.Linq.XElement::get_Value
  IL_02CA: dup
  IL_02CB: brtrue.s IL_02D3
  IL_02CD: pop
  IL_02CE: ldstr 0x700012C1  // ""
  IL_02D3: stloc.s 9
  IL_02D5: ldloc.s 4
  IL_02D7: ldstr 0x70005F21  // "Content"
  IL_02DC: call 0x0A0001E9  // System.Xml.Linq.XName::op_Implicit
  IL_02E1: callvirt 0x0A0001EA  // System.Xml.Linq.XContainer::Element
  IL_02E6: dup
  IL_02E7: brtrue.s IL_02ED
  IL_02E9: pop
  IL_02EA: ldnull
  IL_02EB: br.s IL_02F2
  IL_02ED: call 0x0A0002CE  // System.Xml.Linq.XElement::get_Value
  IL_02F2: dup
  IL_02F3: brtrue.s IL_02FB
  IL_02F5: pop
  IL_02F6: ldstr 0x700012C1  // ""
  IL_02FB: stloc.s 10
  IL_02FD: ldarg.0
  IL_02FE: ldc.i4.8
  IL_02FF: ldc.i4.3
  IL_0300: newobj 0x0A0000C7  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::.ctor
  IL_0305: stloc.s 12
  IL_0307: ldloca.s 12
  IL_0309: ldloc.s 6
  IL_030B: call 0x0A0000CB  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_0310: ldloca.s 12
  IL_0312: ldstr 0x70003AF2  // "    "
  IL_0317: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_031C: ldloca.s 12
  IL_031E: ldloc.s 9
  IL_0320: call 0x0A0000CB  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_0325: ldloca.s 12
  IL_0327: ldstr 0x70003AF2  // "    "
  IL_032C: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_0331: ldloca.s 12
  IL_0333: ldloc.s 10
  IL_0335: ldstr 0x70002476  // " "
  IL_033A: callvirt 0x0A000452  // System.String::ReplaceLineEndings
  IL_033F: call 0x0A0000CB  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_0344: ldloca.s 12
  IL_0346: call 0x0A0000CE  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::ToStringAndClear
  IL_034B: ldloc.s 7
  IL_034D: brtrue IL_03E1
  IL_0352: ldc.i4.s 37
  IL_0354: ldc.i4.3
  IL_0355: newobj 0x0A0000C7  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::.ctor
  IL_035A: stloc.s 13
  IL_035C: ldloca.s 13
  IL_035E: ldstr 0x700274FF  // "背景   "
  IL_0363: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_0368: ldloca.s 13
  IL_036A: ldarg.0
  IL_036B: ldfld 0x040014AD  // <Timeline>d__48::<bg>5__4
  IL_0370: call 0x0A0000CB  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_0375: ldloca.s 13
  IL_0377: ldstr 0x7002750B  // "     /     滤镜   "
  IL_037C: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_0381: ldloca.s 13
  IL_0383: ldarg.0
  IL_0384: ldfld 0x040014AE  // <Timeline>d__48::<filter>5__5
  IL_0389: call 0x0A0000CB  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_038E: ldloca.s 13
  IL_0390: ldstr 0x7002752D  // "     /     CG   "
  IL_0395: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_039A: ldloca.s 13
  IL_039C: ldloc.2
  IL_039D: call 0x0600153E  // RuinaModStudio.Services.StoryPair::get_Effect
  IL_03A2: ldstr 0x700109CD  // "CG"
  IL_03A7: call 0x0A0001E9  // System.Xml.Linq.XName::op_Implicit
  IL_03AC: callvirt 0x0A0001EA  // System.Xml.Linq.XContainer::Element
  IL_03B1: dup
  IL_03B2: brtrue.s IL_03B8
  IL_03B4: pop
  IL_03B5: ldnull
  IL_03B6: br.s IL_03D3
  IL_03B8: ldstr 0x70005F9F  // "Src"
  IL_03BD: call 0x0A0001E9  // System.Xml.Linq.XName::op_Implicit
  IL_03C2: call 0x0A000200  // System.Xml.Linq.XElement::Attribute
  IL_03C7: dup
  IL_03C8: brtrue.s IL_03CE
  IL_03CA: pop
  IL_03CB: ldnull
  IL_03CC: br.s IL_03D3
  IL_03CE: call 0x0A0002CD  // System.Xml.Linq.XAttribute::get_Value
  IL_03D3: call 0x0A0000CB  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_03D8: ldloca.s 13
  IL_03DA: call 0x0A0000CE  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::ToStringAndClear
  IL_03DF: br.s IL_03E6
  IL_03E1: ldstr 0x7002754F  // "跨场景同号，本句仅显示对白"
  IL_03E6: ldloc.s 7
  IL_03E8: brtrue.s IL_03F2
  IL_03EA: ldarg.0
  IL_03EB: ldfld 0x040014B0  // <Timeline>d__48::<actors>5__7
  IL_03F0: br.s IL_03F7
  IL_03F2: ldstr 0x700012C1  // ""
  IL_03F7: ldc.i4.4
  IL_03F8: ldc.i4.3
  IL_03F9: newobj 0x0A0000C7  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::.ctor
  IL_03FE: stloc.s 14
  IL_0400: ldloca.s 14
  IL_0402: ldloc.s 9
  IL_0404: call 0x0A0000CB  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_0409: ldloca.s 14
  IL_040B: ldstr 0x70003B68  // "   "
  IL_0410: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_0415: ldloca.s 14
  IL_0417: ldloc.s 4
  IL_0419: ldstr 0x70005F6D  // "Title"
  IL_041E: call 0x0A0001E9  // System.Xml.Linq.XName::op_Implicit
  IL_0423: callvirt 0x0A0001EA  // System.Xml.Linq.XContainer::Element
  IL_0428: dup
  IL_0429: brtrue.s IL_042F
  IL_042B: pop
  IL_042C: ldnull
  IL_042D: br.s IL_0434
  IL_042F: call 0x0A0002CE  // System.Xml.Linq.XElement::get_Value
  IL_0434: call 0x0A0000CB  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_0439: ldloca.s 14
  IL_043B: ldstr 0x7000211F  // "\n"
  IL_0440: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_0445: ldloca.s 14
  IL_0447: ldloc.s 10
  IL_0449: call 0x0A0000CB  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_044E: ldloca.s 14
  IL_0450: call 0x0A0000CE  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::ToStringAndClear
  IL_0455: ldloc.s 7
  IL_0457: brtrue IL_04F4
  IL_045C: ldc.i4.s 33
  IL_045E: ldc.i4.3
  IL_045F: newobj 0x0A0000C7  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::.ctor
  IL_0464: stloc.s 15
  IL_0466: ldloca.s 15
  IL_0468: ldstr 0x7002756B  // "配乐   "
  IL_046D: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_0472: ldloca.s 15
  IL_0474: ldarg.0
  IL_0475: ldfld 0x040014AF  // <Timeline>d__48::<music>5__6
  IL_047A: call 0x0A0000CB  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_047F: ldloca.s 15
  IL_0481: ldstr 0x70027577  // "    /    音效   "
  IL_0486: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_048B: ldloca.s 15
  IL_048D: ldloc.s 5
  IL_048F: ldfld 0x040014A6  // <>c__DisplayClass48_0::fx
  IL_0494: dup
  IL_0495: brtrue.s IL_049B
  IL_0497: pop
  IL_0498: ldnull
  IL_0499: br.s IL_04B6
  IL_049B: ldstr 0x70010999  // "EffectSound"
  IL_04A0: call 0x0A0001E9  // System.Xml.Linq.XName::op_Implicit
  IL_04A5: call 0x0A0001EA  // System.Xml.Linq.XContainer::Element
  IL_04AA: dup
  IL_04AB: brtrue.s IL_04B1
  IL_04AD: pop
  IL_04AE: ldnull
  IL_04AF: br.s IL_04B6
  IL_04B1: call 0x0A0002CE  // System.Xml.Linq.XElement::get_Value
  IL_04B6: call 0x0A0000CB  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_04BB: ldloca.s 15
  IL_04BD: ldstr 0x70027595  // "    /    语音   "
  IL_04C2: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_04C7: ldloca.s 15
  IL_04C9: ldloc.s 4
  IL_04CB: ldstr 0x70005F85  // "VoiceFile"
  IL_04D0: call 0x0A0001E9  // System.Xml.Linq.XName::op_Implicit
  IL_04D5: callvirt 0x0A0001EA  // System.Xml.Linq.XContainer::Element
  IL_04DA: dup
  IL_04DB: brtrue.s IL_04E1
  IL_04DD: pop
  IL_04DE: ldnull
  IL_04DF: br.s IL_04E6
  IL_04E1: call 0x0A0002CE  // System.Xml.Linq.XElement::get_Value
  IL_04E6: call 0x0A0000CB  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_04EB: ldloca.s 15
  IL_04ED: call 0x0A0000CE  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::ToStringAndClear
  IL_04F2: br.s IL_04F9
  IL_04F4: ldstr 0x700012C1  // ""
  IL_04F9: ldloc.s 7
  IL_04FB: brtrue.s IL_0505
  IL_04FD: ldarg.0
  IL_04FE: ldfld 0x040014AD  // <Timeline>d__48::<bg>5__4
  IL_0503: br.s IL_050A
  IL_0505: ldstr 0x700012C1  // ""
  IL_050A: ldloc.s 7
  IL_050C: brtrue.s IL_0516
  IL_050E: ldarg.0
  IL_050F: ldfld 0x040014AF  // <Timeline>d__48::<music>5__6
  IL_0514: br.s IL_051B
  IL_0516: ldstr 0x700012C1  // ""
  IL_051B: ldloc.s 7
  IL_051D: brtrue.s IL_0527
  IL_051F: ldarg.0
  IL_0520: ldfld 0x040014AE  // <Timeline>d__48::<filter>5__5
  IL_0525: br.s IL_052C
  IL_0527: ldstr 0x700012C1  // ""
  IL_052C: newobj 0x06001556  // Frame::.ctor
  IL_0531: stfld 0x040014A8  // <Timeline>d__48::<>2__current
  IL_0536: ldarg.0
  IL_0537: ldc.i4.1
  IL_0538: stfld 0x040014A7  // <Timeline>d__48::<>1__state
  IL_053D: ldc.i4.1
  IL_053E: stloc.0
  IL_053F: leave.s IL_0571
  IL_0541: ldarg.0
  IL_0542: ldc.i4.s -3
  IL_0544: stfld 0x040014A7  // <Timeline>d__48::<>1__state
  IL_0549: ldarg.0
  IL_054A: ldfld 0x040014B2  // <Timeline>d__48::<>7__wrap8
  IL_054F: callvirt 0x0A00005D  // System.Collections.IEnumerator::MoveNext
  IL_0554: brtrue IL_0123
  IL_0559: ldarg.0
  IL_055A: call 0x06001584  // <Timeline>d__48::<>m__Finally1
  IL_055F: ldarg.0
  IL_0560: ldnull
  IL_0561: stfld 0x040014B2  // <Timeline>d__48::<>7__wrap8
  IL_0566: ldc.i4.0
  IL_0567: stloc.0
  IL_0568: leave.s IL_0571
  IL_056A: ldarg.0
  IL_056B: call 0x06001582  // <Timeline>d__48::System.IDisposable.Dispose
  IL_0570: endfinally
  IL_0571: ldloc.0
  IL_0572: ret
.eh.fat 4 0 1386 1386 7 0
.end

.method 0x06001584 <Timeline>d__48::<>m__Finally1
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldc.i4.m1
  IL_0002: stfld 0x040014A7  // <Timeline>d__48::<>1__state
  IL_0007: ldarg.0
  IL_0008: ldfld 0x040014B2  // <Timeline>d__48::<>7__wrap8
  IL_000D: brfalse.s IL_001A
  IL_000F: ldarg.0
  IL_0010: ldfld 0x040014B2  // <Timeline>d__48::<>7__wrap8
  IL_0015: callvirt 0x0A00005F  // System.IDisposable::Dispose
  IL_001A: ret
.end

.method 0x06001585 <Timeline>d__48::System.Collections.Generic.IEnumerator<RuinaModStudio.Services.StoryPair.Frame>.get_Current
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x040014A8  // <Timeline>d__48::<>2__current
  IL_0006: ret
.end

.method 0x06001588 <Timeline>d__48::System.Collections.Generic.IEnumerable<RuinaModStudio.Services.StoryPair.Frame>.GetEnumerator
.header 0x3013 2 0x110004fd
  IL_0000: ldarg.0
  IL_0001: ldfld 0x040014A7  // <Timeline>d__48::<>1__state
  IL_0006: ldc.i4.s -2
  IL_0008: bne.un.s IL_0022
  IL_000A: ldarg.0
  IL_000B: ldfld 0x040014A9  // <Timeline>d__48::<>l__initialThreadId
  IL_0010: call 0x0A0004E5  // System.Environment::get_CurrentManagedThreadId
  IL_0015: bne.un.s IL_0022
  IL_0017: ldarg.0
  IL_0018: ldc.i4.0
  IL_0019: stfld 0x040014A7  // <Timeline>d__48::<>1__state
  IL_001E: ldarg.0
  IL_001F: stloc.0
  IL_0020: br.s IL_0035
  IL_0022: ldc.i4.0
  IL_0023: newobj 0x06001581  // <Timeline>d__48::.ctor
  IL_0028: stloc.0
  IL_0029: ldloc.0
  IL_002A: ldarg.0
  IL_002B: ldfld 0x040014AA  // <Timeline>d__48::<>4__this
  IL_0030: stfld 0x040014AA  // <Timeline>d__48::<>4__this
  IL_0035: ldloc.0
  IL_0036: ret
.end

.method 0x06001589 <Timeline>d__48::System.Collections.IEnumerable.GetEnumerator
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x06001588  // <Timeline>d__48::System.Collections.Generic.IEnumerable<RuinaModStudio.Services.StoryPair.Frame>.GetEnumerator
  IL_0006: ret
.end
