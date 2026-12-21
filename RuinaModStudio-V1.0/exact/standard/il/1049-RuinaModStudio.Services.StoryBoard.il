
.method 0x060018E5 RuinaModStudio.Services.StoryBoard::Associations
.header 0x301b 4 0x11000553
  IL_0000: ldarg.0
  IL_0001: callvirt 0x0600154A  // RuinaModStudio.Services.StoryPair::Validate
  IL_0006: ldarg.0
  IL_0007: callvirt 0x0600153F  // RuinaModStudio.Services.StoryPair::get_Lines
  IL_000C: ldsfld 0x0400160B  // <>O::<0>__Id
  IL_0011: dup
  IL_0012: brtrue.s IL_0027
  IL_0014: pop
  IL_0015: ldnull
  IL_0016: ldftn 0x06001541  // RuinaModStudio.Services.StoryPair::Id
  IL_001C: newobj 0x0A00030E  // ::.ctor
  IL_0021: dup
  IL_0022: stsfld 0x0400160B  // <>O::<0>__Id
  IL_0027: call 0x2B000197  // System.Linq.Enumerable::GroupBy
  IL_002C: ldsfld 0x0400160E  // <>c::<>9__0_0
  IL_0031: dup
  IL_0032: brtrue.s IL_004B
  IL_0034: pop
  IL_0035: ldsfld 0x0400160D  // <>c::<>9
  IL_003A: ldftn 0x060018EE  // <>c::<Associations>b__0_0
  IL_0040: newobj 0x0A0007C1  // ::.ctor
  IL_0045: dup
  IL_0046: stsfld 0x0400160E  // <>c::<>9__0_0
  IL_004B: ldsfld 0x0400160F  // <>c::<>9__0_1
  IL_0050: dup
  IL_0051: brtrue.s IL_006A
  IL_0053: pop
  IL_0054: ldsfld 0x0400160D  // <>c::<>9
  IL_0059: ldftn 0x060018EF  // <>c::<Associations>b__0_1
  IL_005F: newobj 0x0A000C16  // ::.ctor
  IL_0064: dup
  IL_0065: stsfld 0x0400160F  // <>c::<>9__0_1
  IL_006A: call 0x2B0005D1  // System.Linq.Enumerable::ToDictionary
  IL_006F: stloc.0
  IL_0070: ldloc.0
  IL_0071: ldsfld 0x04001610  // <>c::<>9__0_2
  IL_0076: dup
  IL_0077: brtrue.s IL_0090
  IL_0079: pop
  IL_007A: ldsfld 0x0400160D  // <>c::<>9
  IL_007F: ldftn 0x060018F0  // <>c::<Associations>b__0_2
  IL_0085: newobj 0x0A000D3A  // ::.ctor
  IL_008A: dup
  IL_008B: stsfld 0x04001610  // <>c::<>9__0_2
  IL_0090: call 0x2B000619  // System.Linq.Enumerable::Where
  IL_0095: ldsfld 0x04001611  // <>c::<>9__0_3
  IL_009A: dup
  IL_009B: brtrue.s IL_00B4
  IL_009D: pop
  IL_009E: ldsfld 0x0400160D  // <>c::<>9
  IL_00A3: ldftn 0x060018F1  // <>c::<Associations>b__0_3
  IL_00A9: newobj 0x0A000CCD  // ::.ctor
  IL_00AE: dup
  IL_00AF: stsfld 0x04001611  // <>c::<>9__0_3
  IL_00B4: call 0x2B0005FF  // System.Linq.Enumerable::Select
  IL_00B9: call 0x2B000036  // System.Linq.Enumerable::ToList
  IL_00BE: stloc.1
  IL_00BF: ldarg.0
  IL_00C0: callvirt 0x0600153E  // RuinaModStudio.Services.StoryPair::get_Effect
  IL_00C5: ldstr 0x7000604B  // "Dialogue"
  IL_00CA: call 0x0A0001E9  // System.Xml.Linq.XName::op_Implicit
  IL_00CF: callvirt 0x0A0001EB  // System.Xml.Linq.XContainer::Elements
  IL_00D4: callvirt 0x0A0002CB  // ::GetEnumerator
  IL_00D9: stloc.2
  IL_00DA: br.s IL_010C
  IL_00DC: ldloc.2
  IL_00DD: callvirt 0x0A0002CC  // ::get_Current
  IL_00E2: stloc.3
  IL_00E3: ldloc.0
  IL_00E4: ldloc.3
  IL_00E5: call 0x06001541  // RuinaModStudio.Services.StoryPair::Id
  IL_00EA: callvirt 0x0A000D3B  // ::ContainsKey
  IL_00EF: brtrue.s IL_010C
  IL_00F1: ldloc.1
  IL_00F2: ldstr 0x7002B375  // "演出 ID "
  IL_00F7: ldloc.3
  IL_00F8: call 0x06001541  // RuinaModStudio.Services.StoryPair::Id
  IL_00FD: ldstr 0x7002B383  // " 没有关联对白，请核对。"
  IL_0102: call 0x0A00016E  // System.String::Concat
  IL_0107: callvirt 0x0A0001FA  // ::Add
  IL_010C: ldloc.2
  IL_010D: callvirt 0x0A00005D  // System.Collections.IEnumerator::MoveNext
  IL_0112: brtrue.s IL_00DC
  IL_0114: leave.s IL_0120
  IL_0116: ldloc.2
  IL_0117: brfalse.s IL_011F
  IL_0119: ldloc.2
  IL_011A: callvirt 0x0A00005F  // System.IDisposable::Dispose
  IL_011F: endfinally
  IL_0120: ldloc.1
  IL_0121: callvirt 0x0A00016D  // ::ToArray
  IL_0126: ret
.eh.small 2 218 60 278 10 0
.end

.method 0x060018E6 RuinaModStudio.Services.StoryBoard::CueKey
.header 0x3013 6 0x11000554
  IL_0000: ldstr 0x7000211F  // "\n"
  IL_0005: ldloca.s 1
  IL_0007: initobj 0x1B000437
  IL_000D: ldloca.s 1
  IL_000F: ldc.i4.0
  IL_0010: call 0x2B00061A  // <PrivateImplementationDetails>::InlineArrayElementRef
  IL_0015: ldstr 0x7000E685  // "/"
  IL_001A: ldarg.0
  IL_001B: callvirt 0x0A000D3C  // System.Xml.Linq.XNode::Ancestors
  IL_0020: call 0x2B00061B  // System.Linq.Enumerable::Reverse
  IL_0025: ldsfld 0x04001612  // <>c::<>9__1_0
  IL_002A: dup
  IL_002B: brtrue.s IL_0044
  IL_002D: pop
  IL_002E: ldsfld 0x0400160D  // <>c::<>9
  IL_0033: ldftn 0x060018F2  // <>c::<CueKey>b__1_0
  IL_0039: newobj 0x0A000C10  // ::.ctor
  IL_003E: dup
  IL_003F: stsfld 0x04001612  // <>c::<>9__1_0
  IL_0044: call 0x2B0005CE  // System.Linq.Enumerable::Select
  IL_0049: call 0x2B00061C  // System.String::Join
  IL_004E: stind.ref
  IL_004F: ldloca.s 1
  IL_0051: ldc.i4.1
  IL_0052: call 0x2B00061A  // <PrivateImplementationDetails>::InlineArrayElementRef
  IL_0057: ldarg.0
  IL_0058: call 0x06001541  // RuinaModStudio.Services.StoryPair::Id
  IL_005D: stind.ref
  IL_005E: ldloca.s 1
  IL_0060: ldc.i4.2
  IL_0061: call 0x2B00061A  // <PrivateImplementationDetails>::InlineArrayElementRef
  IL_0066: ldarg.0
  IL_0067: ldstr 0x70005F13  // "Teller"
  IL_006C: call 0x0A0001E9  // System.Xml.Linq.XName::op_Implicit
  IL_0071: callvirt 0x0A0001EA  // System.Xml.Linq.XContainer::Element
  IL_0076: dup
  IL_0077: brtrue.s IL_007D
  IL_0079: pop
  IL_007A: ldnull
  IL_007B: br.s IL_0082
  IL_007D: call 0x0A0002CE  // System.Xml.Linq.XElement::get_Value
  IL_0082: stind.ref
  IL_0083: ldloca.s 1
  IL_0085: ldc.i4.3
  IL_0086: call 0x2B00061A  // <PrivateImplementationDetails>::InlineArrayElementRef
  IL_008B: ldarg.0
  IL_008C: ldstr 0x70005F21  // "Content"
  IL_0091: call 0x0A0001E9  // System.Xml.Linq.XName::op_Implicit
  IL_0096: callvirt 0x0A0001EA  // System.Xml.Linq.XContainer::Element
  IL_009B: dup
  IL_009C: brtrue.s IL_00A2
  IL_009E: pop
  IL_009F: ldnull
  IL_00A0: br.s IL_00A7
  IL_00A2: call 0x0A0002CE  // System.Xml.Linq.XElement::get_Value
  IL_00A7: stind.ref
  IL_00A8: ldloca.s 1
  IL_00AA: ldc.i4.4
  IL_00AB: call 0x2B00061D  // <PrivateImplementationDetails>::InlineArrayAsReadOnlySpan
  IL_00B0: call 0x0A000D3E  // System.String::Join
  IL_00B5: stloc.0
  IL_00B6: call 0x0A000640  // System.Text.Encoding::get_UTF8
  IL_00BB: ldloc.0
  IL_00BC: callvirt 0x0A000641  // System.Text.Encoding::GetBytes
  IL_00C1: call 0x0A000545  // System.Security.Cryptography.SHA256::HashData
  IL_00C6: call 0x0A00081F  // System.Convert::ToHexString
  IL_00CB: ret
.end

.method 0x060018E7 RuinaModStudio.Services.StoryBoard::Missing
.header 0x3013 3 0x11000555
  IL_0000: newobj 0x060018F7  // <>c__DisplayClass2_0::.ctor
  IL_0005: stloc.0
  IL_0006: ldloc.0
  IL_0007: call 0x0A000241  // System.StringComparer::get_OrdinalIgnoreCase
  IL_000C: newobj 0x0A000242  // ::.ctor
  IL_0011: stfld 0x04001617  // <>c__DisplayClass2_0::pictures
  IL_0016: ldloc.0
  IL_0017: call 0x0A000241  // System.StringComparer::get_OrdinalIgnoreCase
  IL_001C: newobj 0x0A000242  // ::.ctor
  IL_0021: stfld 0x04001618  // <>c__DisplayClass2_0::sounds
  IL_0026: ldarg.1
  IL_0027: stloc.1
  IL_0028: ldc.i4.0
  IL_0029: stloc.2
  IL_002A: br.s IL_0063
  IL_002C: ldloc.1
  IL_002D: ldloc.2
  IL_002E: ldelem.ref
  IL_002F: stloc.3
  IL_0030: ldloc.3
  IL_0031: call 0x060018B1  // RuinaModStudio.Services.ArtStore::Picture
  IL_0036: brtrue.s IL_0040
  IL_0038: ldloc.0
  IL_0039: ldfld 0x04001618  // <>c__DisplayClass2_0::sounds
  IL_003E: br.s IL_0046
  IL_0040: ldloc.0
  IL_0041: ldfld 0x04001617  // <>c__DisplayClass2_0::pictures
  IL_0046: dup
  IL_0047: ldloc.3
  IL_0048: call 0x0A0000E0  // System.IO.Path::GetFileName
  IL_004D: callvirt 0x0A00028C  // ::Add
  IL_0052: pop
  IL_0053: ldloc.3
  IL_0054: call 0x0A0002FC  // System.IO.Path::GetFileNameWithoutExtension
  IL_0059: callvirt 0x0A00028C  // ::Add
  IL_005E: pop
  IL_005F: ldloc.2
  IL_0060: ldc.i4.1
  IL_0061: add
  IL_0062: stloc.2
  IL_0063: ldloc.2
  IL_0064: ldloc.1
  IL_0065: ldlen
  IL_0066: conv.i4
  IL_0067: blt.s IL_002C
  IL_0069: ldarg.0
  IL_006A: ldsfld 0x04001613  // <>c::<>9__2_0
  IL_006F: dup
  IL_0070: brtrue.s IL_0089
  IL_0072: pop
  IL_0073: ldsfld 0x0400160D  // <>c::<>9
  IL_0078: ldftn 0x060018F3  // <>c::<Missing>b__2_0
  IL_007E: newobj 0x0A000D3F  // ::.ctor
  IL_0083: dup
  IL_0084: stsfld 0x04001613  // <>c::<>9__2_0
  IL_0089: call 0x2B00061E  // System.Linq.Enumerable::SelectMany
  IL_008E: ldloc.0
  IL_008F: ldftn 0x060018F8  // <>c__DisplayClass2_0::<Missing>b__1
  IL_0095: newobj 0x0A0005C5  // ::.ctor
  IL_009A: call 0x2B00061F  // System.Linq.Enumerable::Where
  IL_009F: ldsfld 0x04001614  // <>c::<>9__2_2
  IL_00A4: dup
  IL_00A5: brtrue.s IL_00BE
  IL_00A7: pop
  IL_00A8: ldsfld 0x0400160D  // <>c::<>9
  IL_00AD: ldftn 0x060018F4  // <>c::<Missing>b__2_2
  IL_00B3: newobj 0x0A000D40  // ::.ctor
  IL_00B8: dup
  IL_00B9: stsfld 0x04001614  // <>c::<>9__2_2
  IL_00BE: call 0x2B000620  // System.Linq.Enumerable::GroupBy
  IL_00C3: ldsfld 0x04001615  // <>c::<>9__2_3
  IL_00C8: dup
  IL_00C9: brtrue.s IL_00E2
  IL_00CB: pop
  IL_00CC: ldsfld 0x0400160D  // <>c::<>9
  IL_00D1: ldftn 0x060018F5  // <>c::<Missing>b__2_3
  IL_00D7: newobj 0x0A000D41  // ::.ctor
  IL_00DC: dup
  IL_00DD: stsfld 0x04001615  // <>c::<>9__2_3
  IL_00E2: call 0x2B000621  // System.Linq.Enumerable::Select
  IL_00E7: call 0x2B000622  // System.Linq.Enumerable::ToArray
  IL_00EC: ret
.end

.method 0x060018E8 RuinaModStudio.Services.StoryBoard::Match
.header 0x3013 5 0x11000556
  IL_0000: ldloca.s 0
  IL_0002: ldarg.1
  IL_0003: stfld 0x04001619  // <>c__DisplayClass3_0::resource
  IL_0008: ldloca.s 0
  IL_000A: ldarg.2
  IL_000B: stfld 0x0400161A  // <>c__DisplayClass3_0::replacement
  IL_0010: ldarg.0
  IL_0011: callvirt 0x0600192D  // RuinaModStudio.Services.ScriptLine::<Clone>$
  IL_0016: dup
  IL_0017: ldstr 0x7000D528  // "背景"
  IL_001C: ldarg.0
  IL_001D: callvirt 0x0600190F  // RuinaModStudio.Services.ScriptLine::get_Background
  IL_0022: ldloca.s 0
  IL_0024: call 0x060018EB  // RuinaModStudio.Services.StoryBoard::<Match>g__Replace|3_0
  IL_0029: callvirt 0x06001910  // RuinaModStudio.Services.ScriptLine::set_Background
  IL_002E: dup
  IL_002F: ldstr 0x70010D85  // "语音"
  IL_0034: ldarg.0
  IL_0035: callvirt 0x0600190D  // RuinaModStudio.Services.ScriptLine::get_Voice
  IL_003A: ldloca.s 0
  IL_003C: call 0x060018EB  // RuinaModStudio.Services.StoryBoard::<Match>g__Replace|3_0
  IL_0041: callvirt 0x0600190E  // RuinaModStudio.Services.ScriptLine::set_Voice
  IL_0046: dup
  IL_0047: ldstr 0x7000D52E  // "配乐"
  IL_004C: ldarg.0
  IL_004D: callvirt 0x06001911  // RuinaModStudio.Services.ScriptLine::get_Music
  IL_0052: ldloca.s 0
  IL_0054: call 0x060018EB  // RuinaModStudio.Services.StoryBoard::<Match>g__Replace|3_0
  IL_0059: callvirt 0x06001912  // RuinaModStudio.Services.ScriptLine::set_Music
  IL_005E: dup
  IL_005F: ldstr 0x70010D8B  // "音效"
  IL_0064: ldarg.0
  IL_0065: callvirt 0x06001917  // RuinaModStudio.Services.ScriptLine::get_Sound
  IL_006A: ldloca.s 0
  IL_006C: call 0x060018EB  // RuinaModStudio.Services.StoryBoard::<Match>g__Replace|3_0
  IL_0071: callvirt 0x06001918  // RuinaModStudio.Services.ScriptLine::set_Sound
  IL_0076: dup
  IL_0077: ldstr 0x7002B36F  // "模型"
  IL_007C: ldarg.0
  IL_007D: callvirt 0x06001913  // RuinaModStudio.Services.ScriptLine::get_Model
  IL_0082: ldloca.s 0
  IL_0084: call 0x060018EB  // RuinaModStudio.Services.StoryBoard::<Match>g__Replace|3_0
  IL_0089: callvirt 0x06001914  // RuinaModStudio.Services.ScriptLine::set_Model
  IL_008E: ret
.end

.method 0x060018E9 RuinaModStudio.Services.StoryBoard::Rows
.header 0x2 8 0x0
  IL_0000: ldc.i4.s -2
  IL_0002: newobj 0x060018FB  // <Rows>d__5::.ctor
  IL_0007: dup
  IL_0008: ldarg.0
  IL_0009: stfld 0x04001621  // <Rows>d__5::<>3__root
  IL_000E: dup
  IL_000F: ldarg.1
  IL_0010: stfld 0x04001623  // <Rows>d__5::<>3__language
  IL_0015: ret
.end

.method 0x060018EA RuinaModStudio.Services.StoryBoard::Translate
.header 0x3013 3 0x11000557
  IL_0000: newobj 0x060018F9  // <>c__DisplayClass6_0::.ctor
  IL_0005: stloc.0
  IL_0006: ldloc.0
  IL_0007: ldarg.0
  IL_0008: stfld 0x0400161B  // <>c__DisplayClass6_0::pair
  IL_000D: ldloc.0
  IL_000E: ldarg.2
  IL_000F: stfld 0x0400161C  // <>c__DisplayClass6_0::language
  IL_0014: ldloc.0
  IL_0015: ldfld 0x0400161B  // <>c__DisplayClass6_0::pair
  IL_001A: callvirt 0x0600154A  // RuinaModStudio.Services.StoryPair::Validate
  IL_001F: ldarg.1
  IL_0020: ldloc.0
  IL_0021: ldftn 0x060018FA  // <>c__DisplayClass6_0::<Translate>b__0
  IL_0027: newobj 0x0A0002FE  // ::.ctor
  IL_002C: ldc.i4.0
  IL_002D: call 0x0600197C  // RuinaModStudio.Services.UserDataFile::Write
  IL_0032: ret
.end

.method 0x060018EB RuinaModStudio.Services.StoryBoard::<Match>g__Replace|3_0
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.2
  IL_0002: ldfld 0x04001619  // <>c__DisplayClass3_0::resource
  IL_0007: callvirt 0x060018D4  // RuinaModStudio.Services.StoryResource::get_Kind
  IL_000C: call 0x0A000062  // System.String::op_Equality
  IL_0011: brfalse.s IL_0026
  IL_0013: ldarg.1
  IL_0014: ldarg.2
  IL_0015: ldfld 0x04001619  // <>c__DisplayClass3_0::resource
  IL_001A: callvirt 0x060018D6  // RuinaModStudio.Services.StoryResource::get_Key
  IL_001F: call 0x0A000062  // System.String::op_Equality
  IL_0024: brtrue.s IL_0028
  IL_0026: ldarg.1
  IL_0027: ret
  IL_0028: ldarg.2
  IL_0029: ldfld 0x0400161A  // <>c__DisplayClass3_0::replacement
  IL_002E: ret
.end

.method 0x060018EC <>c::.cctor
.header 0x2 8 0x0
  IL_0000: newobj 0x060018ED  // <>c::.ctor
  IL_0005: stsfld 0x0400160D  // <>c::<>9
  IL_000A: ret
.end

.method 0x060018F0 <>c::<Associations>b__0_2
.header 0x2 8 0x0
  IL_0000: ldarga.s 1
  IL_0002: call 0x0A000CD1  // ::get_Value
  IL_0007: ldc.i4.1
  IL_0008: cgt
  IL_000A: ret
.end

.method 0x060018F1 <>c::<Associations>b__0_3
.header 0x3013 3 0x11000012
  IL_0000: ldloca.s 0
  IL_0002: ldc.i4.s 22
  IL_0004: ldc.i4.2
  IL_0005: call 0x0A0000C7  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::.ctor
  IL_000A: ldloca.s 0
  IL_000C: ldstr 0x700039E6  // "ID "
  IL_0011: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_0016: ldloca.s 0
  IL_0018: ldarga.s 1
  IL_001A: call 0x0A000CD0  // ::get_Key
  IL_001F: call 0x0A0000CB  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_0024: ldloca.s 0
  IL_0026: ldstr 0x7002B39D  // " 在 "
  IL_002B: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_0030: ldloca.s 0
  IL_0032: ldarga.s 1
  IL_0034: call 0x0A000CD1  // ::get_Value
  IL_0039: call 0x2B000006  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_003E: ldloca.s 0
  IL_0040: ldstr 0x7002B3A5  // " 个场景中重复，已保护关联演出。"
  IL_0045: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_004A: ldloca.s 0
  IL_004C: call 0x0A0000CE  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::ToStringAndClear
  IL_0051: ret
.end

.method 0x060018F2 <>c::<CueKey>b__1_0
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: ldarg.1
  IL_0002: callvirt 0x0A00047D  // System.Xml.Linq.XElement::get_Name
  IL_0007: callvirt 0x0A000D42  // System.Xml.Linq.XNode::ElementsBeforeSelf
  IL_000C: call 0x2B0000A8  // System.Linq.Enumerable::Count
  IL_0011: ret
.end

.method 0x060018F3 <>c::<Missing>b__2_0
.header 0x3013 5 0x0
  IL_0000: ldc.i4.5
  IL_0001: newarr 0x1B0000D2
  IL_0006: dup
  IL_0007: ldc.i4.0
  IL_0008: ldstr 0x7000D528  // "背景"
  IL_000D: ldarg.1
  IL_000E: callvirt 0x0600190F  // RuinaModStudio.Services.ScriptLine::get_Background
  IL_0013: newobj 0x0A0003ED  // ::.ctor
  IL_0018: stelem 0x1B0000D2
  IL_001D: dup
  IL_001E: ldc.i4.1
  IL_001F: ldstr 0x70010D85  // "语音"
  IL_0024: ldarg.1
  IL_0025: callvirt 0x0600190D  // RuinaModStudio.Services.ScriptLine::get_Voice
  IL_002A: newobj 0x0A0003ED  // ::.ctor
  IL_002F: stelem 0x1B0000D2
  IL_0034: dup
  IL_0035: ldc.i4.2
  IL_0036: ldstr 0x7000D52E  // "配乐"
  IL_003B: ldarg.1
  IL_003C: callvirt 0x06001911  // RuinaModStudio.Services.ScriptLine::get_Music
  IL_0041: newobj 0x0A0003ED  // ::.ctor
  IL_0046: stelem 0x1B0000D2
  IL_004B: dup
  IL_004C: ldc.i4.3
  IL_004D: ldstr 0x70010D8B  // "音效"
  IL_0052: ldarg.1
  IL_0053: callvirt 0x06001917  // RuinaModStudio.Services.ScriptLine::get_Sound
  IL_0058: newobj 0x0A0003ED  // ::.ctor
  IL_005D: stelem 0x1B0000D2
  IL_0062: dup
  IL_0063: ldc.i4.4
  IL_0064: ldstr 0x7002B36F  // "模型"
  IL_0069: ldarg.1
  IL_006A: callvirt 0x06001913  // RuinaModStudio.Services.ScriptLine::get_Model
  IL_006F: newobj 0x0A0003ED  // ::.ctor
  IL_0074: stelem 0x1B0000D2
  IL_0079: ret
.end

.method 0x060018F5 <>c::<Missing>b__2_3
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: callvirt 0x0A000D43  // ::get_Key
  IL_0006: ldfld 0x0A00051F  // ::Item1
  IL_000B: ldarg.1
  IL_000C: callvirt 0x0A000D43  // ::get_Key
  IL_0011: ldfld 0x0A000520  // ::Item2
  IL_0016: ldarg.1
  IL_0017: call 0x2B000623  // System.Linq.Enumerable::Count
  IL_001C: newobj 0x060018D2  // RuinaModStudio.Services.StoryResource::.ctor
  IL_0021: ret
.end

.method 0x060018F8 <>c__DisplayClass2_0::<Missing>b__1
.header 0x3013 2 0x11000558
  IL_0000: ldarg.1
  IL_0001: ldfld 0x0A000520  // ::Item2
  IL_0006: stloc.0
  IL_0007: ldloc.0
  IL_0008: brfalse.s IL_0012
  IL_000A: ldloc.0
  IL_000B: call 0x0A0000D0  // System.String::get_Length
  IL_0010: brfalse.s IL_002C
  IL_0012: ldloc.0
  IL_0013: ldstr 0x7001ACD1  // "None"
  IL_0018: call 0x0A000062  // System.String::op_Equality
  IL_001D: brtrue.s IL_002C
  IL_001F: ldloc.0
  IL_0020: ldstr 0x7001ACDB  // "Continue"
  IL_0025: call 0x0A000062  // System.String::op_Equality
  IL_002A: brfalse.s IL_0030
  IL_002C: ldc.i4.1
  IL_002D: stloc.1
  IL_002E: br.s IL_0032
  IL_0030: ldc.i4.0
  IL_0031: stloc.1
  IL_0032: ldloc.1
  IL_0033: ldc.i4.0
  IL_0034: ceq
  IL_0036: stloc.2
  IL_0037: ldloc.2
  IL_0038: brfalse.s IL_0084
  IL_003A: ldarg.1
  IL_003B: ldfld 0x0A00051F  // ::Item1
  IL_0040: stloc.3
  IL_0041: ldloc.3
  IL_0042: ldstr 0x7000D528  // "背景"
  IL_0047: call 0x0A000062  // System.String::op_Equality
  IL_004C: brtrue.s IL_005B
  IL_004E: ldloc.3
  IL_004F: ldstr 0x7002B36F  // "模型"
  IL_0054: call 0x0A000062  // System.String::op_Equality
  IL_0059: brfalse.s IL_0060
  IL_005B: ldc.i4.1
  IL_005C: stloc.s 4
  IL_005E: br.s IL_0063
  IL_0060: ldc.i4.0
  IL_0061: stloc.s 4
  IL_0063: ldloc.s 4
  IL_0065: brtrue.s IL_006F
  IL_0067: ldarg.0
  IL_0068: ldfld 0x04001618  // <>c__DisplayClass2_0::sounds
  IL_006D: br.s IL_0075
  IL_006F: ldarg.0
  IL_0070: ldfld 0x04001617  // <>c__DisplayClass2_0::pictures
  IL_0075: ldarg.1
  IL_0076: ldfld 0x0A000520  // ::Item2
  IL_007B: callvirt 0x0A00024C  // ::Contains
  IL_0080: ldc.i4.0
  IL_0081: ceq
  IL_0083: stloc.2
  IL_0084: ldloc.2
  IL_0085: ret
.end

.method 0x060018FA <>c__DisplayClass6_0::<Translate>b__0
.header 0x301b 5 0x11000559
  IL_0000: ldarg.1
  IL_0001: ldc.i4.1
  IL_0002: newobj 0x0A0000BA  // System.Text.UTF8Encoding::.ctor
  IL_0007: ldc.i4.m1
  IL_0008: ldc.i4.1
  IL_0009: newobj 0x0A000A81  // System.IO.StreamWriter::.ctor
  IL_000E: stloc.0
  IL_000F: ldloc.0
  IL_0010: ldstr 0x7001DEAD  // "场景序号,场景名,ID,语言,说话人,称号,原文,译文,语音,模型"
  IL_0015: callvirt 0x0A0000DC  // System.IO.TextWriter::WriteLine
  IL_001A: ldarg.0
  IL_001B: ldfld 0x0400161B  // <>c__DisplayClass6_0::pair
  IL_0020: callvirt 0x0600153D  // RuinaModStudio.Services.StoryPair::get_Text
  IL_0025: ldarg.0
  IL_0026: ldfld 0x0400161C  // <>c__DisplayClass6_0::language
  IL_002B: call 0x060018E9  // RuinaModStudio.Services.StoryBoard::Rows
  IL_0030: callvirt 0x0A000D44  // ::GetEnumerator
  IL_0035: stloc.1
  IL_0036: br.s IL_0079
  IL_0038: ldloc.1
  IL_0039: callvirt 0x0A000D45  // ::get_Current
  IL_003E: ldfld 0x0A000ADF  // ::Item2
  IL_0043: stloc.2
  IL_0044: ldloc.0
  IL_0045: ldstr 0x70013FC6  // ","
  IL_004A: ldloc.2
  IL_004B: ldsfld 0x04001616  // <>c::<>9__6_1
  IL_0050: dup
  IL_0051: brtrue.s IL_006A
  IL_0053: pop
  IL_0054: ldsfld 0x0400160D  // <>c::<>9
  IL_0059: ldftn 0x060018F6  // <>c::<Translate>b__6_1
  IL_005F: newobj 0x0A0001F0  // ::.ctor
  IL_0064: dup
  IL_0065: stsfld 0x04001616  // <>c::<>9__6_1
  IL_006A: call 0x2B00002F  // System.Linq.Enumerable::Select
  IL_006F: call 0x0A0001EE  // System.String::Join
  IL_0074: callvirt 0x0A0000DC  // System.IO.TextWriter::WriteLine
  IL_0079: ldloc.1
  IL_007A: callvirt 0x0A00005D  // System.Collections.IEnumerator::MoveNext
  IL_007F: brtrue.s IL_0038
  IL_0081: leave.s IL_0097
  IL_0083: ldloc.1
  IL_0084: brfalse.s IL_008C
  IL_0086: ldloc.1
  IL_0087: callvirt 0x0A00005F  // System.IDisposable::Dispose
  IL_008C: endfinally
  IL_008D: ldloc.0
  IL_008E: brfalse.s IL_0096
  IL_0090: ldloc.0
  IL_0091: callvirt 0x0A00005F  // System.IDisposable::Dispose
  IL_0096: endfinally
  IL_0097: ret
.eh.small 2 54 77 131 10 0
.eh.small 2 15 126 141 10 0
.end

.method 0x060018FB <Rows>d__5::.ctor
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x0A000008  // System.Object::.ctor
  IL_0006: ldarg.0
  IL_0007: ldarg.1
  IL_0008: stfld 0x0400161D  // <Rows>d__5::<>1__state
  IL_000D: ldarg.0
  IL_000E: call 0x0A0004E5  // System.Environment::get_CurrentManagedThreadId
  IL_0013: stfld 0x0400161F  // <Rows>d__5::<>l__initialThreadId
  IL_0018: ret
.end

.method 0x060018FC <Rows>d__5::System.IDisposable.Dispose
.header 0x301b 2 0x11000020
  IL_0000: ldarg.0
  IL_0001: ldfld 0x0400161D  // <Rows>d__5::<>1__state
  IL_0006: stloc.0
  IL_0007: ldloc.0
  IL_0008: ldc.i4.s -4
  IL_000A: sub
  IL_000B: ldc.i4.1
  IL_000C: ble.un.s IL_0012
  IL_000E: ldloc.0
  IL_000F: ldc.i4.1
  IL_0010: bne.un.s IL_002F
  IL_0012: nop
  IL_0013: ldloc.0
  IL_0014: ldc.i4.s -4
  IL_0016: beq.s IL_001E
  IL_0018: ldloc.0
  IL_0019: ldc.i4.1
  IL_001A: beq.s IL_001E
  IL_001C: leave.s IL_002F
  IL_001E: nop
  IL_001F: leave.s IL_002F
  IL_0021: ldarg.0
  IL_0022: call 0x060018FF  // <Rows>d__5::<>m__Finally2
  IL_0027: endfinally
  IL_0028: ldarg.0
  IL_0029: call 0x060018FE  // <Rows>d__5::<>m__Finally1
  IL_002E: endfinally
  IL_002F: ldarg.0
  IL_0030: ldnull
  IL_0031: stfld 0x04001625  // <Rows>d__5::<>7__wrap2
  IL_0036: ldarg.0
  IL_0037: ldnull
  IL_0038: stfld 0x04001626  // <Rows>d__5::<place>5__4
  IL_003D: ldarg.0
  IL_003E: ldnull
  IL_003F: stfld 0x04001627  // <Rows>d__5::<>7__wrap4
  IL_0044: ldarg.0
  IL_0045: ldc.i4.s -2
  IL_0047: stfld 0x0400161D  // <Rows>d__5::<>1__state
  IL_004C: ret
.eh.small 2 31 2 33 7 0
.eh.small 2 19 21 40 7 0
.end

.method 0x060018FD <Rows>d__5::MoveNext
.header 0x301b 5 0x1100055a
  IL_0000: ldarg.0
  IL_0001: ldfld 0x0400161D  // <Rows>d__5::<>1__state
  IL_0006: stloc.1
  IL_0007: ldloc.1
  IL_0008: brfalse.s IL_0018
  IL_000A: ldloc.1
  IL_000B: ldc.i4.1
  IL_000C: beq IL_0212
  IL_0011: ldc.i4.0
  IL_0012: stloc.0
  IL_0013: leave IL_0266
  IL_0018: ldarg.0
  IL_0019: ldc.i4.m1
  IL_001A: stfld 0x0400161D  // <Rows>d__5::<>1__state
  IL_001F: ldarg.0
  IL_0020: ldc.i4.0
  IL_0021: stfld 0x04001624  // <Rows>d__5::<index>5__2
  IL_0026: ldarg.0
  IL_0027: ldarg.0
  IL_0028: ldfld 0x04001620  // <Rows>d__5::root
  IL_002D: ldstr 0x70020CB9  // "Place"
  IL_0032: call 0x0A0001E9  // System.Xml.Linq.XName::op_Implicit
  IL_0037: callvirt 0x0A0002CA  // System.Xml.Linq.XContainer::Descendants
  IL_003C: callvirt 0x0A0002CB  // ::GetEnumerator
  IL_0041: stfld 0x04001625  // <Rows>d__5::<>7__wrap2
  IL_0046: ldarg.0
  IL_0047: ldc.i4.s -3
  IL_0049: stfld 0x0400161D  // <Rows>d__5::<>1__state
  IL_004E: br IL_023E
  IL_0053: ldarg.0
  IL_0054: ldarg.0
  IL_0055: ldfld 0x04001625  // <Rows>d__5::<>7__wrap2
  IL_005A: callvirt 0x0A0002CC  // ::get_Current
  IL_005F: stfld 0x04001626  // <Rows>d__5::<place>5__4
  IL_0064: ldarg.0
  IL_0065: ldfld 0x04001624  // <Rows>d__5::<index>5__2
  IL_006A: stloc.2
  IL_006B: ldarg.0
  IL_006C: ldloc.2
  IL_006D: ldc.i4.1
  IL_006E: add
  IL_006F: stfld 0x04001624  // <Rows>d__5::<index>5__2
  IL_0074: ldarg.0
  IL_0075: ldarg.0
  IL_0076: ldfld 0x04001626  // <Rows>d__5::<place>5__4
  IL_007B: ldstr 0x70004EDA  // "Dialog"
  IL_0080: call 0x0A0001E9  // System.Xml.Linq.XName::op_Implicit
  IL_0085: callvirt 0x0A0001EB  // System.Xml.Linq.XContainer::Elements
  IL_008A: callvirt 0x0A0002CB  // ::GetEnumerator
  IL_008F: stfld 0x04001627  // <Rows>d__5::<>7__wrap4
  IL_0094: ldarg.0
  IL_0095: ldc.i4.s -4
  IL_0097: stfld 0x0400161D  // <Rows>d__5::<>1__state
  IL_009C: br IL_021A
  IL_00A1: ldarg.0
  IL_00A2: ldfld 0x04001627  // <Rows>d__5::<>7__wrap4
  IL_00A7: callvirt 0x0A0002CC  // ::get_Current
  IL_00AC: stloc.3
  IL_00AD: ldc.i4.s 10
  IL_00AF: newarr 0x01000006  // System.String
  IL_00B4: dup
  IL_00B5: ldc.i4.0
  IL_00B6: ldarg.0
  IL_00B7: ldflda 0x04001624  // <Rows>d__5::<index>5__2
  IL_00BC: call 0x0A0002C7  // System.Int32::ToString
  IL_00C1: stelem.ref
  IL_00C2: dup
  IL_00C3: ldc.i4.1
  IL_00C4: ldarg.0
  IL_00C5: ldfld 0x04001626  // <Rows>d__5::<place>5__4
  IL_00CA: ldstr 0x70010D3F  // "PlaceName"
  IL_00CF: call 0x0A0001E9  // System.Xml.Linq.XName::op_Implicit
  IL_00D4: callvirt 0x0A0001EA  // System.Xml.Linq.XContainer::Element
  IL_00D9: dup
  IL_00DA: brtrue.s IL_00E0
  IL_00DC: pop
  IL_00DD: ldnull
  IL_00DE: br.s IL_00E5
  IL_00E0: call 0x0A0002CE  // System.Xml.Linq.XElement::get_Value
  IL_00E5: dup
  IL_00E6: brtrue.s IL_00EE
  IL_00E8: pop
  IL_00E9: ldstr 0x700012C1  // ""
  IL_00EE: stelem.ref
  IL_00EF: dup
  IL_00F0: ldc.i4.2
  IL_00F1: ldloc.3
  IL_00F2: call 0x06001541  // RuinaModStudio.Services.StoryPair::Id
  IL_00F7: stelem.ref
  IL_00F8: dup
  IL_00F9: ldc.i4.3
  IL_00FA: ldarg.0
  IL_00FB: ldfld 0x04001622  // <Rows>d__5::language
  IL_0100: stelem.ref
  IL_0101: dup
  IL_0102: ldc.i4.4
  IL_0103: ldloc.3
  IL_0104: ldstr 0x70005F13  // "Teller"
  IL_0109: call 0x0A0001E9  // System.Xml.Linq.XName::op_Implicit
  IL_010E: callvirt 0x0A0001EA  // System.Xml.Linq.XContainer::Element
  IL_0113: dup
  IL_0114: brtrue.s IL_011A
  IL_0116: pop
  IL_0117: ldnull
  IL_0118: br.s IL_011F
  IL_011A: call 0x0A0002CE  // System.Xml.Linq.XElement::get_Value
  IL_011F: dup
  IL_0120: brtrue.s IL_0128
  IL_0122: pop
  IL_0123: ldstr 0x700012C1  // ""
  IL_0128: stelem.ref
  IL_0129: dup
  IL_012A: ldc.i4.5
  IL_012B: ldloc.3
  IL_012C: ldstr 0x70005F6D  // "Title"
  IL_0131: call 0x0A0001E9  // System.Xml.Linq.XName::op_Implicit
  IL_0136: callvirt 0x0A0001EA  // System.Xml.Linq.XContainer::Element
  IL_013B: dup
  IL_013C: brtrue.s IL_0142
  IL_013E: pop
  IL_013F: ldnull
  IL_0140: br.s IL_0147
  IL_0142: call 0x0A0002CE  // System.Xml.Linq.XElement::get_Value
  IL_0147: dup
  IL_0148: brtrue.s IL_0150
  IL_014A: pop
  IL_014B: ldstr 0x700012C1  // ""
  IL_0150: stelem.ref
  IL_0151: dup
  IL_0152: ldc.i4.6
  IL_0153: ldloc.3
  IL_0154: ldstr 0x70005F21  // "Content"
  IL_0159: call 0x0A0001E9  // System.Xml.Linq.XName::op_Implicit
  IL_015E: callvirt 0x0A0001EA  // System.Xml.Linq.XContainer::Element
  IL_0163: dup
  IL_0164: brtrue.s IL_016A
  IL_0166: pop
  IL_0167: ldnull
  IL_0168: br.s IL_016F
  IL_016A: call 0x0A0002CE  // System.Xml.Linq.XElement::get_Value
  IL_016F: dup
  IL_0170: brtrue.s IL_0178
  IL_0172: pop
  IL_0173: ldstr 0x700012C1  // ""
  IL_0178: stelem.ref
  IL_0179: dup
  IL_017A: ldc.i4.7
  IL_017B: ldstr 0x700012C1  // ""
  IL_0180: stelem.ref
  IL_0181: dup
  IL_0182: ldc.i4.8
  IL_0183: ldloc.3
  IL_0184: ldstr 0x70005F85  // "VoiceFile"
  IL_0189: call 0x0A0001E9  // System.Xml.Linq.XName::op_Implicit
  IL_018E: callvirt 0x0A0001EA  // System.Xml.Linq.XContainer::Element
  IL_0193: dup
  IL_0194: brtrue.s IL_019A
  IL_0196: pop
  IL_0197: ldnull
  IL_0198: br.s IL_019F
  IL_019A: call 0x0A0002CE  // System.Xml.Linq.XElement::get_Value
  IL_019F: dup
  IL_01A0: brtrue.s IL_01A8
  IL_01A2: pop
  IL_01A3: ldstr 0x700012C1  // ""
  IL_01A8: stelem.ref
  IL_01A9: dup
  IL_01AA: ldc.i4.s 9
  IL_01AC: ldloc.3
  IL_01AD: ldstr 0x70005F79  // "Model"
  IL_01B2: call 0x0A0001E9  // System.Xml.Linq.XName::op_Implicit
  IL_01B7: callvirt 0x0A000200  // System.Xml.Linq.XElement::Attribute
  IL_01BC: dup
  IL_01BD: brtrue.s IL_01C3
  IL_01BF: pop
  IL_01C0: ldnull
  IL_01C1: br.s IL_01C8
  IL_01C3: call 0x0A0002CD  // System.Xml.Linq.XAttribute::get_Value
  IL_01C8: dup
  IL_01C9: brtrue.s IL_01D1
  IL_01CB: pop
  IL_01CC: ldstr 0x700012C1  // ""
  IL_01D1: stelem.ref
  IL_01D2: stloc.s 4
  IL_01D4: ldarg.0
  IL_01D5: ldloc.3
  IL_01D6: ldloc.s 4
  IL_01D8: ldsfld 0x0400160C  // <>O::<1>__CsvSafe
  IL_01DD: dup
  IL_01DE: brtrue.s IL_01F3
  IL_01E0: pop
  IL_01E1: ldnull
  IL_01E2: ldftn 0x06000D3D  // RuinaModStudio.Services.ModProjectService::CsvSafe
  IL_01E8: newobj 0x0A0001F0  // ::.ctor
  IL_01ED: dup
  IL_01EE: stsfld 0x0400160C  // <>O::<1>__CsvSafe
  IL_01F3: call 0x2B00002F  // System.Linq.Enumerable::Select
  IL_01F8: call 0x2B000003  // System.Linq.Enumerable::ToArray
  IL_01FD: newobj 0x0A000D46  // ::.ctor
  IL_0202: stfld 0x0400161E  // <Rows>d__5::<>2__current
  IL_0207: ldarg.0
  IL_0208: ldc.i4.1
  IL_0209: stfld 0x0400161D  // <Rows>d__5::<>1__state
  IL_020E: ldc.i4.1
  IL_020F: stloc.0
  IL_0210: leave.s IL_0266
  IL_0212: ldarg.0
  IL_0213: ldc.i4.s -4
  IL_0215: stfld 0x0400161D  // <Rows>d__5::<>1__state
  IL_021A: ldarg.0
  IL_021B: ldfld 0x04001627  // <Rows>d__5::<>7__wrap4
  IL_0220: callvirt 0x0A00005D  // System.Collections.IEnumerator::MoveNext
  IL_0225: brtrue IL_00A1
  IL_022A: ldarg.0
  IL_022B: call 0x060018FF  // <Rows>d__5::<>m__Finally2
  IL_0230: ldarg.0
  IL_0231: ldnull
  IL_0232: stfld 0x04001627  // <Rows>d__5::<>7__wrap4
  IL_0237: ldarg.0
  IL_0238: ldnull
  IL_0239: stfld 0x04001626  // <Rows>d__5::<place>5__4
  IL_023E: ldarg.0
  IL_023F: ldfld 0x04001625  // <Rows>d__5::<>7__wrap2
  IL_0244: callvirt 0x0A00005D  // System.Collections.IEnumerator::MoveNext
  IL_0249: brtrue IL_0053
  IL_024E: ldarg.0
  IL_024F: call 0x060018FE  // <Rows>d__5::<>m__Finally1
  IL_0254: ldarg.0
  IL_0255: ldnull
  IL_0256: stfld 0x04001625  // <Rows>d__5::<>7__wrap2
  IL_025B: ldc.i4.0
  IL_025C: stloc.0
  IL_025D: leave.s IL_0266
  IL_025F: ldarg.0
  IL_0260: call 0x060018FC  // <Rows>d__5::System.IDisposable.Dispose
  IL_0265: endfinally
  IL_0266: ldloc.0
  IL_0267: ret
.eh.fat 4 0 607 607 7 0
.end

.method 0x060018FE <Rows>d__5::<>m__Finally1
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldc.i4.m1
  IL_0002: stfld 0x0400161D  // <Rows>d__5::<>1__state
  IL_0007: ldarg.0
  IL_0008: ldfld 0x04001625  // <Rows>d__5::<>7__wrap2
  IL_000D: brfalse.s IL_001A
  IL_000F: ldarg.0
  IL_0010: ldfld 0x04001625  // <Rows>d__5::<>7__wrap2
  IL_0015: callvirt 0x0A00005F  // System.IDisposable::Dispose
  IL_001A: ret
.end

.method 0x060018FF <Rows>d__5::<>m__Finally2
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldc.i4.s -3
  IL_0003: stfld 0x0400161D  // <Rows>d__5::<>1__state
  IL_0008: ldarg.0
  IL_0009: ldfld 0x04001627  // <Rows>d__5::<>7__wrap4
  IL_000E: brfalse.s IL_001B
  IL_0010: ldarg.0
  IL_0011: ldfld 0x04001627  // <Rows>d__5::<>7__wrap4
  IL_0016: callvirt 0x0A00005F  // System.IDisposable::Dispose
  IL_001B: ret
.end

.method 0x06001900 <Rows>d__5::System.Collections.Generic.IEnumerator<System.ValueTuple<System.Xml.Linq.XElement,System.String[]>>.get_Current
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x0400161E  // <Rows>d__5::<>2__current
  IL_0006: ret
.end

.method 0x06001902 <Rows>d__5::System.Collections.IEnumerator.get_Current
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x0400161E  // <Rows>d__5::<>2__current
  IL_0006: box 0x1B000303
  IL_000B: ret
.end

.method 0x06001903 <Rows>d__5::System.Collections.Generic.IEnumerable<System.ValueTuple<System.Xml.Linq.XElement,System.String[]>>.GetEnumerator
.header 0x3013 2 0x1100055b
  IL_0000: ldarg.0
  IL_0001: ldfld 0x0400161D  // <Rows>d__5::<>1__state
  IL_0006: ldc.i4.s -2
  IL_0008: bne.un.s IL_0022
  IL_000A: ldarg.0
  IL_000B: ldfld 0x0400161F  // <Rows>d__5::<>l__initialThreadId
  IL_0010: call 0x0A0004E5  // System.Environment::get_CurrentManagedThreadId
  IL_0015: bne.un.s IL_0022
  IL_0017: ldarg.0
  IL_0018: ldc.i4.0
  IL_0019: stfld 0x0400161D  // <Rows>d__5::<>1__state
  IL_001E: ldarg.0
  IL_001F: stloc.0
  IL_0020: br.s IL_0029
  IL_0022: ldc.i4.0
  IL_0023: newobj 0x060018FB  // <Rows>d__5::.ctor
  IL_0028: stloc.0
  IL_0029: ldloc.0
  IL_002A: ldarg.0
  IL_002B: ldfld 0x04001621  // <Rows>d__5::<>3__root
  IL_0030: stfld 0x04001620  // <Rows>d__5::root
  IL_0035: ldloc.0
  IL_0036: ldarg.0
  IL_0037: ldfld 0x04001623  // <Rows>d__5::<>3__language
  IL_003C: stfld 0x04001622  // <Rows>d__5::language
  IL_0041: ldloc.0
  IL_0042: ret
.end

.method 0x06001904 <Rows>d__5::System.Collections.IEnumerable.GetEnumerator
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x06001903  // <Rows>d__5::System.Collections.Generic.IEnumerable<System.ValueTuple<System.Xml.Linq.XElement,System.String[]>>.GetEnumerator
  IL_0006: ret
.end
