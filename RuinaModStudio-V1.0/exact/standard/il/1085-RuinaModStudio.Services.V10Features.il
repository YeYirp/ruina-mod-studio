
.method 0x060019F2 RuinaModStudio.Services.V10Features::NextAvailableId
.header 0x301b 4 0x11000584
  IL_0000: call 0x0A000241  // System.StringComparer::get_OrdinalIgnoreCase
  IL_0005: newobj 0x0A000242  // ::.ctor
  IL_000A: stloc.0
  IL_000B: ldc.i4.4
  IL_000C: newarr 0x01000006  // System.String
  IL_0011: dup
  IL_0012: ldc.i4.0
  IL_0013: ldstr 0x70002F06  // "CardInfo.xml"
  IL_0018: stelem.ref
  IL_0019: dup
  IL_001A: ldc.i4.1
  IL_001B: ldstr 0x70002F2A  // "PassiveList.xml"
  IL_0020: stelem.ref
  IL_0021: dup
  IL_0022: ldc.i4.2
  IL_0023: ldstr 0x70002F86  // "EquipPage_Enemy.xml"
  IL_0028: stelem.ref
  IL_0029: dup
  IL_002A: ldc.i4.3
  IL_002B: ldstr 0x70002F56  // "EquipPage_Librarian.xml"
  IL_0030: stelem.ref
  IL_0031: stloc.s 4
  IL_0033: ldc.i4.0
  IL_0034: stloc.s 5
  IL_0036: br IL_0101
  IL_003B: ldloc.s 4
  IL_003D: ldloc.s 5
  IL_003F: ldelem.ref
  IL_0040: stloc.s 6
  IL_0042: ldarg.0
  IL_0043: ldloc.s 6
  IL_0045: call 0x060019F3  // RuinaModStudio.Services.V10Features::SafeDataPath
  IL_004A: stloc.s 7
  IL_004C: ldloc.s 7
  IL_004E: call 0x0A0002AC  // System.IO.File::Exists
  IL_0053: brfalse IL_00FB
  IL_0058: nop
  IL_0059: ldloc.s 6
  IL_005B: ldstr 0x70002F06  // "CardInfo.xml"
  IL_0060: call 0x0A000062  // System.String::op_Equality
  IL_0065: brtrue.s IL_0077
  IL_0067: ldloc.s 6
  IL_0069: ldstr 0x70002F2A  // "PassiveList.xml"
  IL_006E: call 0x0A000062  // System.String::op_Equality
  IL_0073: brtrue.s IL_0080
  IL_0075: br.s IL_0089
  IL_0077: ldstr 0x70002D8A  // "Card"
  IL_007C: stloc.s 9
  IL_007E: br.s IL_0090
  IL_0080: ldstr 0x70002DA4  // "Passive"
  IL_0085: stloc.s 9
  IL_0087: br.s IL_0090
  IL_0089: ldstr 0x70002F20  // "Book"
  IL_008E: stloc.s 9
  IL_0090: ldloc.s 9
  IL_0092: stloc.s 8
  IL_0094: ldloc.s 7
  IL_0096: call 0x0A0002C9  // System.Xml.Linq.XDocument::Load
  IL_009B: ldloc.s 8
  IL_009D: call 0x0A0001E9  // System.Xml.Linq.XName::op_Implicit
  IL_00A2: callvirt 0x0A0002CA  // System.Xml.Linq.XContainer::Descendants
  IL_00A7: callvirt 0x0A0002CB  // ::GetEnumerator
  IL_00AC: stloc.s 10
  IL_00AE: br.s IL_00DF
  IL_00B0: ldloc.s 10
  IL_00B2: callvirt 0x0A0002CC  // ::get_Current
  IL_00B7: ldstr 0x70003088  // "ID"
  IL_00BC: call 0x0A0001E9  // System.Xml.Linq.XName::op_Implicit
  IL_00C1: callvirt 0x0A000200  // System.Xml.Linq.XElement::Attribute
  IL_00C6: call 0x0A000201  // System.Xml.Linq.XAttribute::op_Explicit
  IL_00CB: stloc.s 11
  IL_00CD: ldloc.s 11
  IL_00CF: call 0x0A0000F8  // System.String::IsNullOrWhiteSpace
  IL_00D4: brtrue.s IL_00DF
  IL_00D6: ldloc.0
  IL_00D7: ldloc.s 11
  IL_00D9: callvirt 0x0A00028C  // ::Add
  IL_00DE: pop
  IL_00DF: ldloc.s 10
  IL_00E1: callvirt 0x0A00005D  // System.Collections.IEnumerator::MoveNext
  IL_00E6: brtrue.s IL_00B0
  IL_00E8: leave.s IL_00F6
  IL_00EA: ldloc.s 10
  IL_00EC: brfalse.s IL_00F5
  IL_00EE: ldloc.s 10
  IL_00F0: callvirt 0x0A00005F  // System.IDisposable::Dispose
  IL_00F5: endfinally
  IL_00F6: leave.s IL_00FB
  IL_00F8: pop
  IL_00F9: leave.s IL_00FB
  IL_00FB: ldloc.s 5
  IL_00FD: ldc.i4.1
  IL_00FE: add
  IL_00FF: stloc.s 5
  IL_0101: ldloc.s 5
  IL_0103: ldloc.s 4
  IL_0105: ldlen
  IL_0106: conv.i4
  IL_0107: blt IL_003B
  IL_010C: ldarg.0
  IL_010D: callvirt 0x06001AFE  // RuinaModStudio.Models.ModProject::get_RootPath
  IL_0112: ldstr 0x7001C5A1  // "LocalizeManager"
  IL_0117: call 0x0A00010B  // System.IO.Path::Combine
  IL_011C: stloc.1
  IL_011D: ldloc.1
  IL_011E: call 0x0A0000DD  // System.IO.Directory::Exists
  IL_0123: brfalse IL_01C0
  IL_0128: ldloc.1
  IL_0129: ldstr 0x7000EF1E  // "*.txt"
  IL_012E: ldc.i4.1
  IL_012F: call 0x0A000921  // System.IO.Directory::EnumerateFiles
  IL_0134: callvirt 0x0A00028A  // ::GetEnumerator
  IL_0139: stloc.s 12
  IL_013B: br.s IL_01A9
  IL_013D: ldloc.s 12
  IL_013F: callvirt 0x0A00028B  // ::get_Current
  IL_0144: stloc.s 13
  IL_0146: ldloc.s 13
  IL_0148: call 0x0A000D75  // System.IO.File::ReadLines
  IL_014D: callvirt 0x0A00028A  // ::GetEnumerator
  IL_0152: stloc.s 14
  IL_0154: br.s IL_018D
  IL_0156: ldloc.s 14
  IL_0158: callvirt 0x0A00028B  // ::get_Current
  IL_015D: ldc.i4.s 9
  IL_015F: ldc.i4.0
  IL_0160: callvirt 0x0A0001F6  // System.String::Split
  IL_0165: stloc.s 15
  IL_0167: ldloc.s 15
  IL_0169: ldlen
  IL_016A: brfalse.s IL_018D
  IL_016C: ldloc.s 15
  IL_016E: ldc.i4.0
  IL_016F: ldelem.ref
  IL_0170: callvirt 0x0A000108  // System.String::Trim
  IL_0175: callvirt 0x0A0000D0  // System.String::get_Length
  IL_017A: ldc.i4.0
  IL_017B: ble.s IL_018D
  IL_017D: ldloc.0
  IL_017E: ldloc.s 15
  IL_0180: ldc.i4.0
  IL_0181: ldelem.ref
  IL_0182: callvirt 0x0A000108  // System.String::Trim
  IL_0187: callvirt 0x0A00028C  // ::Add
  IL_018C: pop
  IL_018D: ldloc.s 14
  IL_018F: callvirt 0x0A00005D  // System.Collections.IEnumerator::MoveNext
  IL_0194: brtrue.s IL_0156
  IL_0196: leave.s IL_01A4
  IL_0198: ldloc.s 14
  IL_019A: brfalse.s IL_01A3
  IL_019C: ldloc.s 14
  IL_019E: callvirt 0x0A00005F  // System.IDisposable::Dispose
  IL_01A3: endfinally
  IL_01A4: leave.s IL_01A9
  IL_01A6: pop
  IL_01A7: leave.s IL_01A9
  IL_01A9: ldloc.s 12
  IL_01AB: callvirt 0x0A00005D  // System.Collections.IEnumerator::MoveNext
  IL_01B0: brtrue.s IL_013D
  IL_01B2: leave.s IL_01C0
  IL_01B4: ldloc.s 12
  IL_01B6: brfalse.s IL_01BF
  IL_01B8: ldloc.s 12
  IL_01BA: callvirt 0x0A00005F  // System.IDisposable::Dispose
  IL_01BF: endfinally
  IL_01C0: ldarg.1
  IL_01C1: ldstr 0x700191F2  // "card"
  IL_01C6: call 0x0A000062  // System.String::op_Equality
  IL_01CB: brtrue.s IL_01DC
  IL_01CD: ldarg.1
  IL_01CE: ldstr 0x700191E2  // "keypage"
  IL_01D3: call 0x0A000062  // System.String::op_Equality
  IL_01D8: brtrue.s IL_01E5
  IL_01DA: br.s IL_01EE
  IL_01DC: ldc.i4 100000
  IL_01E1: stloc.s 5
  IL_01E3: br.s IL_01F5
  IL_01E5: ldc.i4 600000
  IL_01EA: stloc.s 5
  IL_01EC: br.s IL_01F5
  IL_01EE: ldc.i4 900000
  IL_01F3: stloc.s 5
  IL_01F5: ldloc.s 5
  IL_01F7: stloc.2
  IL_01F8: ldarg.2
  IL_01F9: ldloca.s 2
  IL_01FB: call 0x0A0002C7  // System.Int32::ToString
  IL_0200: call 0x0A0000DE  // System.String::Concat
  IL_0205: stloc.3
  IL_0206: ldloc.2
  IL_0207: ldc.i4.1
  IL_0208: add
  IL_0209: stloc.2
  IL_020A: ldloc.0
  IL_020B: ldloc.3
  IL_020C: callvirt 0x0A00024C  // ::Contains
  IL_0211: brtrue.s IL_01F8
  IL_0213: ldloc.3
  IL_0214: ret
.eh.small 2 174 60 234 12 0
.eh.small 0 89 159 248 3 16777217
.eh.small 2 340 68 408 12 0
.eh.small 0 326 96 422 3 16777217
.eh.small 2 315 121 436 12 0
.end

.method 0x060019F3 RuinaModStudio.Services.V10Features::SafeDataPath
.header 0x301b 3 0x11000585
  IL_0000: newobj 0x06001A56  // <>c__DisplayClass1_0::.ctor
  IL_0005: stloc.0
  IL_0006: ldloc.0
  IL_0007: ldarg.1
  IL_0008: stfld 0x040016AE  // <>c__DisplayClass1_0::file
  IL_000D: ldarg.0
  IL_000E: callvirt 0x06001AFE  // RuinaModStudio.Models.ModProject::get_RootPath
  IL_0013: ldstr 0x7000645F  // "Data"
  IL_0018: ldloc.0
  IL_0019: ldfld 0x040016AE  // <>c__DisplayClass1_0::file
  IL_001E: call 0x0A000474  // System.IO.Path::Combine
  IL_0023: stloc.1
  IL_0024: ldloc.1
  IL_0025: call 0x0A0002AC  // System.IO.File::Exists
  IL_002A: brfalse.s IL_002E
  IL_002C: ldloc.1
  IL_002D: ret
  IL_002E: ldarg.0
  IL_002F: callvirt 0x06001AFE  // RuinaModStudio.Models.ModProject::get_RootPath
  IL_0034: ldstr 0x700028FE  // "StageModInfo.xml"
  IL_0039: call 0x0A00010B  // System.IO.Path::Combine
  IL_003E: stloc.2
  IL_003F: ldloc.2
  IL_0040: call 0x0A0002AC  // System.IO.File::Exists
  IL_0045: brfalse IL_00ED
  IL_004A: ldloc.2
  IL_004B: call 0x0A0002C9  // System.Xml.Linq.XDocument::Load
  IL_0050: callvirt 0x0A0002D0  // System.Xml.Linq.XDocument::get_Root
  IL_0055: dup
  IL_0056: brtrue.s IL_005C
  IL_0058: pop
  IL_0059: ldnull
  IL_005A: br.s IL_00A8
  IL_005C: ldstr 0x7001A8D1  // "InvitationFile"
  IL_0061: call 0x0A0001E9  // System.Xml.Linq.XName::op_Implicit
  IL_0066: call 0x0A0001EB  // System.Xml.Linq.XContainer::Elements
  IL_006B: call 0x2B0004EC  // System.Xml.Linq.Extensions::Elements
  IL_0070: ldloc.0
  IL_0071: ldftn 0x06001A57  // <>c__DisplayClass1_0::<SafeDataPath>b__0
  IL_0077: newobj 0x0A00030D  // ::.ctor
  IL_007C: call 0x2B00052C  // System.Linq.Enumerable::FirstOrDefault
  IL_0081: dup
  IL_0082: brtrue.s IL_0088
  IL_0084: pop
  IL_0085: ldnull
  IL_0086: br.s IL_00A8
  IL_0088: ldstr 0x7001A8EF  // "Path"
  IL_008D: call 0x0A0001E9  // System.Xml.Linq.XName::op_Implicit
  IL_0092: call 0x0A0001EA  // System.Xml.Linq.XContainer::Element
  IL_0097: dup
  IL_0098: brtrue.s IL_009E
  IL_009A: pop
  IL_009B: ldnull
  IL_009C: br.s IL_00A8
  IL_009E: call 0x0A0002CE  // System.Xml.Linq.XElement::get_Value
  IL_00A3: callvirt 0x0A000108  // System.String::Trim
  IL_00A8: stloc.3
  IL_00A9: ldloc.3
  IL_00AA: call 0x0A0000F8  // System.String::IsNullOrWhiteSpace
  IL_00AF: brtrue.s IL_00E8
  IL_00B1: ldloc.3
  IL_00B2: ldc.i4.s 92
  IL_00B4: ldc.i4.s 47
  IL_00B6: callvirt 0x0A00016F  // System.String::Replace
  IL_00BB: stloc.s 4
  IL_00BD: ldloc.s 4
  IL_00BF: ldc.i4.s 47
  IL_00C1: callvirt 0x0A0001F5  // System.String::StartsWith
  IL_00C6: brfalse.s IL_00D2
  IL_00C8: ldloc.s 4
  IL_00CA: ldc.i4.1
  IL_00CB: callvirt 0x0A0004D3  // System.String::Substring
  IL_00D0: stloc.s 4
  IL_00D2: ldarg.0
  IL_00D3: callvirt 0x06001AFE  // RuinaModStudio.Models.ModProject::get_RootPath
  IL_00D8: ldloc.s 4
  IL_00DA: call 0x0A00010B  // System.IO.Path::Combine
  IL_00DF: call 0x0A0000DA  // System.IO.Path::GetFullPath
  IL_00E4: stloc.s 5
  IL_00E6: leave.s IL_00EF
  IL_00E8: leave.s IL_00ED
  IL_00EA: pop
  IL_00EB: leave.s IL_00ED
  IL_00ED: ldloc.1
  IL_00EE: ret
  IL_00EF: ldloc.s 5
  IL_00F1: ret
.eh.small 0 74 160 234 3 16777217
.end

.method 0x060019F4 RuinaModStudio.Services.V10Features::FindReferences
.header 0x301b 7 0x11000586
  IL_0000: newobj 0x0A000D76  // ::.ctor
  IL_0005: stloc.0
  IL_0006: ldarg.1
  IL_0007: call 0x0A0000F8  // System.String::IsNullOrWhiteSpace
  IL_000C: brfalse.s IL_0010
  IL_000E: ldloc.0
  IL_000F: ret
  IL_0010: ldarg.0
  IL_0011: callvirt 0x06001AFE  // RuinaModStudio.Models.ModProject::get_RootPath
  IL_0016: call 0x060019F6  // RuinaModStudio.Services.V10Features::EnumerateTextFiles
  IL_001B: callvirt 0x0A00028A  // ::GetEnumerator
  IL_0020: stloc.1
  IL_0021: br IL_0101
  IL_0026: ldloc.1
  IL_0027: callvirt 0x0A00028B  // ::get_Current
  IL_002C: stloc.2
  IL_002D: ldloc.2
  IL_002E: call 0x0A000C8B  // System.IO.File::ReadAllLines
  IL_0033: stloc.3
  IL_0034: leave.s IL_003C
  IL_0036: pop
  IL_0037: leave IL_0101
  IL_003C: ldc.i4.0
  IL_003D: stloc.s 4
  IL_003F: br IL_00F7
  IL_0044: ldloc.3
  IL_0045: ldloc.s 4
  IL_0047: ldelem.ref
  IL_0048: ldarg.1
  IL_0049: ldc.i4.5
  IL_004A: callvirt 0x0A000238  // System.String::Contains
  IL_004F: brfalse IL_00F1
  IL_0054: ldloc.2
  IL_0055: call 0x0A0000E0  // System.IO.Path::GetFileName
  IL_005A: stloc.s 7
  IL_005C: ldloc.s 7
  IL_005E: ldstr 0x70002F06  // "CardInfo.xml"
  IL_0063: call 0x0A000062  // System.String::op_Equality
  IL_0068: brtrue.s IL_00A4
  IL_006A: ldloc.s 7
  IL_006C: ldstr 0x70002F86  // "EquipPage_Enemy.xml"
  IL_0071: call 0x0A000062  // System.String::op_Equality
  IL_0076: brtrue.s IL_00AD
  IL_0078: ldloc.s 7
  IL_007A: ldstr 0x70002F56  // "EquipPage_Librarian.xml"
  IL_007F: call 0x0A000062  // System.String::op_Equality
  IL_0084: brtrue.s IL_00AD
  IL_0086: ldloc.s 7
  IL_0088: ldstr 0x70002F2A  // "PassiveList.xml"
  IL_008D: call 0x0A000062  // System.String::op_Equality
  IL_0092: brtrue.s IL_00B6
  IL_0094: ldloc.s 7
  IL_0096: ldstr 0x70003A36  // "BookStory.xml"
  IL_009B: call 0x0A000062  // System.String::op_Equality
  IL_00A0: brtrue.s IL_00BF
  IL_00A2: br.s IL_00C8
  IL_00A4: ldstr 0x70002AEE  // "战斗书页"
  IL_00A9: stloc.s 6
  IL_00AB: br.s IL_00CF
  IL_00AD: ldstr 0x700038AC  // "核心书页"
  IL_00B2: stloc.s 6
  IL_00B4: br.s IL_00CF
  IL_00B6: ldstr 0x70003BC4  // "被动"
  IL_00BB: stloc.s 6
  IL_00BD: br.s IL_00CF
  IL_00BF: ldstr 0x7002C095  // "书页描述"
  IL_00C4: stloc.s 6
  IL_00C6: br.s IL_00CF
  IL_00C8: ldstr 0x7002C09F  // "脚本/其他"
  IL_00CD: stloc.s 6
  IL_00CF: ldloc.s 6
  IL_00D1: stloc.s 5
  IL_00D3: ldloc.0
  IL_00D4: ldloc.s 5
  IL_00D6: ldarg.1
  IL_00D7: ldloc.2
  IL_00D8: call 0x0A0000E0  // System.IO.Path::GetFileName
  IL_00DD: ldloc.2
  IL_00DE: call 0x0A0000E0  // System.IO.Path::GetFileName
  IL_00E3: ldloc.s 4
  IL_00E5: ldc.i4.1
  IL_00E6: add
  IL_00E7: newobj 0x06001A00  // ReferenceHit::.ctor
  IL_00EC: callvirt 0x0A000D77  // ::Add
  IL_00F1: ldloc.s 4
  IL_00F3: ldc.i4.1
  IL_00F4: add
  IL_00F5: stloc.s 4
  IL_00F7: ldloc.s 4
  IL_00F9: ldloc.3
  IL_00FA: ldlen
  IL_00FB: conv.i4
  IL_00FC: blt IL_0044
  IL_0101: ldloc.1
  IL_0102: callvirt 0x0A00005D  // System.Collections.IEnumerator::MoveNext
  IL_0107: brtrue IL_0026
  IL_010C: leave.s IL_0118
  IL_010E: ldloc.1
  IL_010F: brfalse.s IL_0117
  IL_0111: ldloc.1
  IL_0112: callvirt 0x0A00005F  // System.IDisposable::Dispose
  IL_0117: endfinally
  IL_0118: ldloc.0
  IL_0119: ret
.eh.small 0 45 9 54 6 16777217
.eh.small 2 33 237 270 10 0
.end

.method 0x060019F5 RuinaModStudio.Services.V10Features::ListReferencable
.header 0x301b 6 0x11000587
  IL_0000: newobj 0x0A000D76  // ::.ctor
  IL_0005: stloc.0
  IL_0006: ldc.i4.4
  IL_0007: newarr 0x1B0000D8
  IL_000C: dup
  IL_000D: ldc.i4.0
  IL_000E: ldstr 0x70002F06  // "CardInfo.xml"
  IL_0013: ldstr 0x70002D8A  // "Card"
  IL_0018: ldstr 0x70002AEE  // "战斗书页"
  IL_001D: newobj 0x0A000490  // ::.ctor
  IL_0022: stelem 0x1B0000D8
  IL_0027: dup
  IL_0028: ldc.i4.1
  IL_0029: ldstr 0x70002F2A  // "PassiveList.xml"
  IL_002E: ldstr 0x70002DA4  // "Passive"
  IL_0033: ldstr 0x70003BC4  // "被动"
  IL_0038: newobj 0x0A000490  // ::.ctor
  IL_003D: stelem 0x1B0000D8
  IL_0042: dup
  IL_0043: ldc.i4.2
  IL_0044: ldstr 0x70002F86  // "EquipPage_Enemy.xml"
  IL_0049: ldstr 0x70002F20  // "Book"
  IL_004E: ldstr 0x70011D23  // "核心书页(敌)"
  IL_0053: newobj 0x0A000490  // ::.ctor
  IL_0058: stelem 0x1B0000D8
  IL_005D: dup
  IL_005E: ldc.i4.3
  IL_005F: ldstr 0x70002F56  // "EquipPage_Librarian.xml"
  IL_0064: ldstr 0x70002F20  // "Book"
  IL_0069: ldstr 0x7002414A  // "核心书页(友)"
  IL_006E: newobj 0x0A000490  // ::.ctor
  IL_0073: stelem 0x1B0000D8
  IL_0078: stloc.3
  IL_0079: ldc.i4.0
  IL_007A: stloc.s 4
  IL_007C: br IL_0187
  IL_0081: ldloc.3
  IL_0082: ldloc.s 4
  IL_0084: ldelem 0x1B0000D8
  IL_0089: dup
  IL_008A: ldfld 0x0A0003FA  // ::Item1
  IL_008F: stloc.s 5
  IL_0091: dup
  IL_0092: ldfld 0x0A0003FD  // ::Item2
  IL_0097: stloc.s 6
  IL_0099: ldfld 0x0A0003FB  // ::Item3
  IL_009E: stloc.s 7
  IL_00A0: ldarg.0
  IL_00A1: ldloc.s 5
  IL_00A3: call 0x060019F3  // RuinaModStudio.Services.V10Features::SafeDataPath
  IL_00A8: stloc.s 8
  IL_00AA: ldloc.s 8
  IL_00AC: call 0x0A0002AC  // System.IO.File::Exists
  IL_00B1: brfalse IL_0181
  IL_00B6: nop
  IL_00B7: ldloc.s 8
  IL_00B9: call 0x0A0002C9  // System.Xml.Linq.XDocument::Load
  IL_00BE: ldloc.s 6
  IL_00C0: call 0x0A0001E9  // System.Xml.Linq.XName::op_Implicit
  IL_00C5: callvirt 0x0A0002CA  // System.Xml.Linq.XContainer::Descendants
  IL_00CA: callvirt 0x0A0002CB  // ::GetEnumerator
  IL_00CF: stloc.s 9
  IL_00D1: br IL_0162
  IL_00D6: ldloc.s 9
  IL_00D8: callvirt 0x0A0002CC  // ::get_Current
  IL_00DD: stloc.s 10
  IL_00DF: ldloc.s 10
  IL_00E1: ldstr 0x70003088  // "ID"
  IL_00E6: call 0x0A0001E9  // System.Xml.Linq.XName::op_Implicit
  IL_00EB: callvirt 0x0A000200  // System.Xml.Linq.XElement::Attribute
  IL_00F0: call 0x0A000201  // System.Xml.Linq.XAttribute::op_Explicit
  IL_00F5: dup
  IL_00F6: brtrue.s IL_00FE
  IL_00F8: pop
  IL_00F9: ldstr 0x700012C1  // ""
  IL_00FE: stloc.s 11
  IL_0100: ldloc.s 10
  IL_0102: ldstr 0x7000308E  // "Name"
  IL_0107: call 0x0A0001E9  // System.Xml.Linq.XName::op_Implicit
  IL_010C: callvirt 0x0A0001EA  // System.Xml.Linq.XContainer::Element
  IL_0111: dup
  IL_0112: brtrue.s IL_0118
  IL_0114: pop
  IL_0115: ldnull
  IL_0116: br.s IL_011D
  IL_0118: call 0x0A0002CE  // System.Xml.Linq.XElement::get_Value
  IL_011D: dup
  IL_011E: brtrue.s IL_0147
  IL_0120: pop
  IL_0121: ldloc.s 10
  IL_0123: ldstr 0x70003A28  // "TextId"
  IL_0128: call 0x0A0001E9  // System.Xml.Linq.XName::op_Implicit
  IL_012D: callvirt 0x0A0001EA  // System.Xml.Linq.XContainer::Element
  IL_0132: dup
  IL_0133: brtrue.s IL_0139
  IL_0135: pop
  IL_0136: ldnull
  IL_0137: br.s IL_013E
  IL_0139: call 0x0A0002CE  // System.Xml.Linq.XElement::get_Value
  IL_013E: dup
  IL_013F: brtrue.s IL_0147
  IL_0141: pop
  IL_0142: ldstr 0x700012C1  // ""
  IL_0147: stloc.s 12
  IL_0149: ldloc.0
  IL_014A: ldloc.s 7
  IL_014C: ldloc.s 11
  IL_014E: ldloc.s 12
  IL_0150: ldloc.s 8
  IL_0152: call 0x0A0000E0  // System.IO.Path::GetFileName
  IL_0157: ldc.i4.0
  IL_0158: newobj 0x06001A00  // ReferenceHit::.ctor
  IL_015D: callvirt 0x0A000D77  // ::Add
  IL_0162: ldloc.s 9
  IL_0164: callvirt 0x0A00005D  // System.Collections.IEnumerator::MoveNext
  IL_0169: brtrue IL_00D6
  IL_016E: leave.s IL_017C
  IL_0170: ldloc.s 9
  IL_0172: brfalse.s IL_017B
  IL_0174: ldloc.s 9
  IL_0176: callvirt 0x0A00005F  // System.IDisposable::Dispose
  IL_017B: endfinally
  IL_017C: leave.s IL_0181
  IL_017E: pop
  IL_017F: leave.s IL_0181
  IL_0181: ldloc.s 4
  IL_0183: ldc.i4.1
  IL_0184: add
  IL_0185: stloc.s 4
  IL_0187: ldloc.s 4
  IL_0189: ldloc.3
  IL_018A: ldlen
  IL_018B: conv.i4
  IL_018C: blt IL_0081
  IL_0191: ldarg.0
  IL_0192: callvirt 0x06001AFE  // RuinaModStudio.Models.ModProject::get_RootPath
  IL_0197: ldstr 0x70002DB4  // "Code"
  IL_019C: call 0x0A00010B  // System.IO.Path::Combine
  IL_01A1: stloc.1
  IL_01A2: ldloc.1
  IL_01A3: call 0x0A0000DD  // System.IO.Directory::Exists
  IL_01A8: brfalse.s IL_0205
  IL_01AA: ldloc.1
  IL_01AB: ldstr 0x70014C50  // "*.cs"
  IL_01B0: ldc.i4.1
  IL_01B1: call 0x0A000921  // System.IO.Directory::EnumerateFiles
  IL_01B6: callvirt 0x0A00028A  // ::GetEnumerator
  IL_01BB: stloc.s 13
  IL_01BD: br.s IL_01EE
  IL_01BF: ldloc.s 13
  IL_01C1: callvirt 0x0A00028B  // ::get_Current
  IL_01C6: stloc.s 14
  IL_01C8: ldloc.0
  IL_01C9: ldstr 0x7002415A  // "脚本"
  IL_01CE: ldloc.s 14
  IL_01D0: call 0x0A0002FC  // System.IO.Path::GetFileNameWithoutExtension
  IL_01D5: ldloc.s 14
  IL_01D7: call 0x0A0000E0  // System.IO.Path::GetFileName
  IL_01DC: ldloc.s 14
  IL_01DE: call 0x0A0000E0  // System.IO.Path::GetFileName
  IL_01E3: ldc.i4.0
  IL_01E4: newobj 0x06001A00  // ReferenceHit::.ctor
  IL_01E9: callvirt 0x0A000D77  // ::Add
  IL_01EE: ldloc.s 13
  IL_01F0: callvirt 0x0A00005D  // System.Collections.IEnumerator::MoveNext
  IL_01F5: brtrue.s IL_01BF
  IL_01F7: leave.s IL_0205
  IL_01F9: ldloc.s 13
  IL_01FB: brfalse.s IL_0204
  IL_01FD: ldloc.s 13
  IL_01FF: callvirt 0x0A00005F  // System.IDisposable::Dispose
  IL_0204: endfinally
  IL_0205: ldarg.0
  IL_0206: callvirt 0x06001AFE  // RuinaModStudio.Models.ModProject::get_RootPath
  IL_020B: ldstr 0x70004972  // "Artworks"
  IL_0210: call 0x0A00010B  // System.IO.Path::Combine
  IL_0215: stloc.2
  IL_0216: ldloc.2
  IL_0217: call 0x0A0000DD  // System.IO.Directory::Exists
  IL_021C: brfalse.s IL_029D
  IL_021E: ldloc.2
  IL_021F: ldstr 0x7002C0AB  // "*.*"
  IL_0224: ldc.i4.1
  IL_0225: call 0x0A000921  // System.IO.Directory::EnumerateFiles
  IL_022A: ldsfld 0x040016A8  // <>c::<>9__4_0
  IL_022F: dup
  IL_0230: brtrue.s IL_0249
  IL_0232: pop
  IL_0233: ldsfld 0x040016A7  // <>c::<>9
  IL_0238: ldftn 0x06001A50  // <>c::<ListReferencable>b__4_0
  IL_023E: newobj 0x0A0000B3  // ::.ctor
  IL_0243: dup
  IL_0244: stsfld 0x040016A8  // <>c::<>9__4_0
  IL_0249: call 0x2B000002  // System.Linq.Enumerable::Where
  IL_024E: callvirt 0x0A00028A  // ::GetEnumerator
  IL_0253: stloc.s 13
  IL_0255: br.s IL_0286
  IL_0257: ldloc.s 13
  IL_0259: callvirt 0x0A00028B  // ::get_Current
  IL_025E: stloc.s 15
  IL_0260: ldloc.0
  IL_0261: ldstr 0x700061B3  // "插图"
  IL_0266: ldloc.s 15
  IL_0268: call 0x0A0002FC  // System.IO.Path::GetFileNameWithoutExtension
  IL_026D: ldloc.s 15
  IL_026F: call 0x0A0000E0  // System.IO.Path::GetFileName
  IL_0274: ldloc.s 15
  IL_0276: call 0x0A0000E0  // System.IO.Path::GetFileName
  IL_027B: ldc.i4.0
  IL_027C: newobj 0x06001A00  // ReferenceHit::.ctor
  IL_0281: callvirt 0x0A000D77  // ::Add
  IL_0286: ldloc.s 13
  IL_0288: callvirt 0x0A00005D  // System.Collections.IEnumerator::MoveNext
  IL_028D: brtrue.s IL_0257
  IL_028F: leave.s IL_029D
  IL_0291: ldloc.s 13
  IL_0293: brfalse.s IL_029C
  IL_0295: ldloc.s 13
  IL_0297: callvirt 0x0A00005F  // System.IDisposable::Dispose
  IL_029C: endfinally
  IL_029D: ldloc.0
  IL_029E: ret
.eh.small 2 209 159 368 12 0
.eh.small 0 183 199 382 3 16777217
.eh.small 2 445 60 505 12 0
.eh.small 2 597 60 657 12 0
.end

.method 0x060019F6 RuinaModStudio.Services.V10Features::EnumerateTextFiles
.header 0x2 8 0x0
  IL_0000: ldc.i4.s -2
  IL_0002: newobj 0x06001A5A  // <EnumerateTextFiles>d__5::.ctor
  IL_0007: dup
  IL_0008: ldarg.0
  IL_0009: stfld 0x040016B5  // <EnumerateTextFiles>d__5::<>3__root
  IL_000E: ret
.end

.method 0x060019F7 RuinaModStudio.Services.V10Features::CompareDirectories
.header 0x301b 4 0x11000588
  IL_0000: newobj 0x0A000851  // ::.ctor
  IL_0005: stloc.0
  IL_0006: ldarg.0
  IL_0007: call 0x060019F8  // RuinaModStudio.Services.V10Features::RelativeFiles
  IL_000C: stloc.1
  IL_000D: ldarg.1
  IL_000E: call 0x060019F8  // RuinaModStudio.Services.V10Features::RelativeFiles
  IL_0013: stloc.2
  IL_0014: ldloc.1
  IL_0015: callvirt 0x0A000499  // ::get_Keys
  IL_001A: ldloc.2
  IL_001B: callvirt 0x0A000499  // ::get_Keys
  IL_0020: call 0x2B000639  // System.Linq.Enumerable::Union
  IL_0025: ldsfld 0x040016A9  // <>c::<>9__7_0
  IL_002A: dup
  IL_002B: brtrue.s IL_0044
  IL_002D: pop
  IL_002E: ldsfld 0x040016A7  // <>c::<>9
  IL_0033: ldftn 0x06001A51  // <>c::<CompareDirectories>b__7_0
  IL_0039: newobj 0x0A0001F0  // ::.ctor
  IL_003E: dup
  IL_003F: stsfld 0x040016A9  // <>c::<>9__7_0
  IL_0044: call 0x0A000241  // System.StringComparer::get_OrdinalIgnoreCase
  IL_0049: call 0x2B00063A  // System.Linq.Enumerable::OrderBy
  IL_004E: callvirt 0x0A00028A  // ::GetEnumerator
  IL_0053: stloc.3
  IL_0054: br.s IL_00D2
  IL_0056: ldloc.3
  IL_0057: callvirt 0x0A00028B  // ::get_Current
  IL_005C: stloc.s 4
  IL_005E: ldloc.2
  IL_005F: ldloc.s 4
  IL_0061: callvirt 0x0A000536  // ::ContainsKey
  IL_0066: brtrue.s IL_007D
  IL_0068: ldloc.0
  IL_0069: ldloc.s 4
  IL_006B: ldstr 0x7002C0B3  // "仅左侧"
  IL_0070: ldnull
  IL_0071: newobj 0x06001A16  // DiffRow::.ctor
  IL_0076: callvirt 0x0A000D7A  // ::Add
  IL_007B: br.s IL_00D2
  IL_007D: ldloc.1
  IL_007E: ldloc.s 4
  IL_0080: callvirt 0x0A000536  // ::ContainsKey
  IL_0085: brtrue.s IL_009C
  IL_0087: ldloc.0
  IL_0088: ldloc.s 4
  IL_008A: ldstr 0x7002C0BB  // "仅右侧"
  IL_008F: ldnull
  IL_0090: newobj 0x06001A16  // DiffRow::.ctor
  IL_0095: callvirt 0x0A000D7A  // ::Add
  IL_009A: br.s IL_00D2
  IL_009C: ldloc.1
  IL_009D: ldloc.s 4
  IL_009F: callvirt 0x0A00047B  // ::get_Item
  IL_00A4: ldloc.2
  IL_00A5: ldloc.s 4
  IL_00A7: callvirt 0x0A00047B  // ::get_Item
  IL_00AC: call 0x0A0002BE  // System.String::op_Inequality
  IL_00B1: brfalse.s IL_00D2
  IL_00B3: ldarg.0
  IL_00B4: ldarg.1
  IL_00B5: ldloc.s 4
  IL_00B7: call 0x060019FA  // RuinaModStudio.Services.V10Features::LineDiff
  IL_00BC: stloc.s 5
  IL_00BE: ldloc.0
  IL_00BF: ldloc.s 4
  IL_00C1: ldstr 0x7002C0C3  // "已修改"
  IL_00C6: ldloc.s 5
  IL_00C8: newobj 0x06001A16  // DiffRow::.ctor
  IL_00CD: callvirt 0x0A000D7A  // ::Add
  IL_00D2: ldloc.3
  IL_00D3: callvirt 0x0A00005D  // System.Collections.IEnumerator::MoveNext
  IL_00D8: brtrue IL_0056
  IL_00DD: leave.s IL_00E9
  IL_00DF: ldloc.3
  IL_00E0: brfalse.s IL_00E8
  IL_00E2: ldloc.3
  IL_00E3: callvirt 0x0A00005F  // System.IDisposable::Dispose
  IL_00E8: endfinally
  IL_00E9: ldloc.0
  IL_00EA: ret
.eh.small 2 84 139 223 10 0
.end

.method 0x060019F8 RuinaModStudio.Services.V10Features::RelativeFiles
.header 0x301b 3 0x11000589
  IL_0000: call 0x0A000241  // System.StringComparer::get_OrdinalIgnoreCase
  IL_0005: newobj 0x0A000918  // ::.ctor
  IL_000A: stloc.0
  IL_000B: ldarg.0
  IL_000C: call 0x0A0000DD  // System.IO.Directory::Exists
  IL_0011: brtrue.s IL_0015
  IL_0013: ldloc.0
  IL_0014: ret
  IL_0015: ldarg.0
  IL_0016: call 0x06000D23  // RuinaModStudio.Services.ModProjectService::EnumerateProjectFiles
  IL_001B: callvirt 0x0A00028A  // ::GetEnumerator
  IL_0020: stloc.1
  IL_0021: br.s IL_0048
  IL_0023: ldloc.1
  IL_0024: callvirt 0x0A00028B  // ::get_Current
  IL_0029: stloc.2
  IL_002A: ldarg.0
  IL_002B: ldloc.2
  IL_002C: call 0x0A000353  // System.IO.Path::GetRelativePath
  IL_0031: ldc.i4.s 92
  IL_0033: ldc.i4.s 47
  IL_0035: callvirt 0x0A00016F  // System.String::Replace
  IL_003A: stloc.3
  IL_003B: ldloc.0
  IL_003C: ldloc.3
  IL_003D: ldloc.2
  IL_003E: call 0x060019F9  // RuinaModStudio.Services.V10Features::ComputeHash
  IL_0043: callvirt 0x0A000471  // ::set_Item
  IL_0048: ldloc.1
  IL_0049: callvirt 0x0A00005D  // System.Collections.IEnumerator::MoveNext
  IL_004E: brtrue.s IL_0023
  IL_0050: leave.s IL_005C
  IL_0052: ldloc.1
  IL_0053: brfalse.s IL_005B
  IL_0055: ldloc.1
  IL_0056: callvirt 0x0A00005F  // System.IDisposable::Dispose
  IL_005B: endfinally
  IL_005C: ldloc.0
  IL_005D: ret
.eh.small 2 33 49 82 10 0
.end

.method 0x060019F9 RuinaModStudio.Services.V10Features::ComputeHash
.header 0x301b 2 0x1100058a
  IL_0000: call 0x0A000B46  // System.Security.Cryptography.SHA256::Create
  IL_0005: stloc.0
  IL_0006: ldarg.0
  IL_0007: call 0x0A0002FD  // System.IO.File::OpenRead
  IL_000C: stloc.1
  IL_000D: ldloc.0
  IL_000E: ldloc.1
  IL_000F: callvirt 0x0A000B47  // System.Security.Cryptography.HashAlgorithm::ComputeHash
  IL_0014: call 0x0A00081F  // System.Convert::ToHexString
  IL_0019: stloc.2
  IL_001A: leave.s IL_0046
  IL_001C: ldloc.1
  IL_001D: brfalse.s IL_0025
  IL_001F: ldloc.1
  IL_0020: callvirt 0x0A00005F  // System.IDisposable::Dispose
  IL_0025: endfinally
  IL_0026: ldloc.0
  IL_0027: brfalse.s IL_002F
  IL_0029: ldloc.0
  IL_002A: callvirt 0x0A00005F  // System.IDisposable::Dispose
  IL_002F: endfinally
  IL_0030: pop
  IL_0031: call 0x0A0000FF  // System.Guid::NewGuid
  IL_0036: stloc.3
  IL_0037: ldloca.s 3
  IL_0039: ldstr 0x700014BB  // "N"
  IL_003E: call 0x0A00045E  // System.Guid::ToString
  IL_0043: stloc.2
  IL_0044: leave.s IL_0046
  IL_0046: ldloc.2
  IL_0047: ret
.eh.small 2 13 15 28 10 0
.eh.small 2 6 32 38 10 0
.eh.small 0 0 48 48 22 16777217
.end

.method 0x060019FA RuinaModStudio.Services.V10Features::LineDiff
.header 0x301b 4 0x1100058b
  IL_0000: ldarg.0
  IL_0001: ldarg.2
  IL_0002: ldc.i4.s 47
  IL_0004: ldsfld 0x0A000477  // System.IO.Path::DirectorySeparatorChar
  IL_0009: callvirt 0x0A00016F  // System.String::Replace
  IL_000E: call 0x0A00010B  // System.IO.Path::Combine
  IL_0013: call 0x0A000C8B  // System.IO.File::ReadAllLines
  IL_0018: stloc.0
  IL_0019: ldarg.1
  IL_001A: ldarg.2
  IL_001B: ldc.i4.s 47
  IL_001D: ldsfld 0x0A000477  // System.IO.Path::DirectorySeparatorChar
  IL_0022: callvirt 0x0A00016F  // System.String::Replace
  IL_0027: call 0x0A00010B  // System.IO.Path::Combine
  IL_002C: call 0x0A000C8B  // System.IO.File::ReadAllLines
  IL_0031: stloc.1
  IL_0032: newobj 0x0A000174  // System.Text.StringBuilder::.ctor
  IL_0037: stloc.2
  IL_0038: ldloc.0
  IL_0039: ldlen
  IL_003A: conv.i4
  IL_003B: ldloc.1
  IL_003C: ldlen
  IL_003D: conv.i4
  IL_003E: call 0x0A00019B  // System.Math::Max
  IL_0043: stloc.3
  IL_0044: ldc.i4.0
  IL_0045: stloc.s 4
  IL_0047: ldc.i4.0
  IL_0048: stloc.s 5
  IL_004A: br IL_0129
  IL_004F: ldloc.s 5
  IL_0051: ldloc.0
  IL_0052: ldlen
  IL_0053: conv.i4
  IL_0054: blt.s IL_0059
  IL_0056: ldnull
  IL_0057: br.s IL_005D
  IL_0059: ldloc.0
  IL_005A: ldloc.s 5
  IL_005C: ldelem.ref
  IL_005D: stloc.s 6
  IL_005F: ldloc.s 5
  IL_0061: ldloc.1
  IL_0062: ldlen
  IL_0063: conv.i4
  IL_0064: blt.s IL_0069
  IL_0066: ldnull
  IL_0067: br.s IL_006D
  IL_0069: ldloc.1
  IL_006A: ldloc.s 5
  IL_006C: ldelem.ref
  IL_006D: stloc.s 7
  IL_006F: ldloc.s 6
  IL_0071: ldloc.s 7
  IL_0073: call 0x0A000062  // System.String::op_Equality
  IL_0078: brtrue IL_0123
  IL_007D: ldloc.s 6
  IL_007F: brfalse.s IL_00D0
  IL_0081: ldloc.2
  IL_0082: stloc.s 8
  IL_0084: ldloc.s 8
  IL_0086: ldc.i4.4
  IL_0087: ldc.i4.2
  IL_0088: ldloc.s 8
  IL_008A: newobj 0x0A000B3D  // AppendInterpolatedStringHandler::.ctor
  IL_008F: stloc.s 9
  IL_0091: ldloca.s 9
  IL_0093: ldstr 0x7002128D  // "- "
  IL_0098: call 0x0A000B3E  // AppendInterpolatedStringHandler::AppendLiteral
  IL_009D: ldloca.s 9
  IL_009F: ldloc.s 5
  IL_00A1: ldc.i4.1
  IL_00A2: add
  IL_00A3: call 0x2B000605  // AppendInterpolatedStringHandler::AppendFormatted
  IL_00A8: ldloca.s 9
  IL_00AA: ldstr 0x7002C0CB  // ": "
  IL_00AF: call 0x0A000B3E  // AppendInterpolatedStringHandler::AppendLiteral
  IL_00B4: ldloca.s 9
  IL_00B6: ldloc.s 6
  IL_00B8: call 0x060019FB  // RuinaModStudio.Services.V10Features::Trim
  IL_00BD: call 0x0A000B3F  // AppendInterpolatedStringHandler::AppendFormatted
  IL_00C2: ldloca.s 9
  IL_00C4: callvirt 0x0A000B40  // System.Text.StringBuilder::AppendLine
  IL_00C9: pop
  IL_00CA: ldloc.s 4
  IL_00CC: ldc.i4.1
  IL_00CD: add
  IL_00CE: stloc.s 4
  IL_00D0: ldloc.s 7
  IL_00D2: brfalse.s IL_0123
  IL_00D4: ldloc.2
  IL_00D5: stloc.s 8
  IL_00D7: ldloc.s 8
  IL_00D9: ldc.i4.4
  IL_00DA: ldc.i4.2
  IL_00DB: ldloc.s 8
  IL_00DD: newobj 0x0A000B3D  // AppendInterpolatedStringHandler::.ctor
  IL_00E2: stloc.s 9
  IL_00E4: ldloca.s 9
  IL_00E6: ldstr 0x7002AF47  // "+ "
  IL_00EB: call 0x0A000B3E  // AppendInterpolatedStringHandler::AppendLiteral
  IL_00F0: ldloca.s 9
  IL_00F2: ldloc.s 5
  IL_00F4: ldc.i4.1
  IL_00F5: add
  IL_00F6: call 0x2B000605  // AppendInterpolatedStringHandler::AppendFormatted
  IL_00FB: ldloca.s 9
  IL_00FD: ldstr 0x7002C0CB  // ": "
  IL_0102: call 0x0A000B3E  // AppendInterpolatedStringHandler::AppendLiteral
  IL_0107: ldloca.s 9
  IL_0109: ldloc.s 7
  IL_010B: call 0x060019FB  // RuinaModStudio.Services.V10Features::Trim
  IL_0110: call 0x0A000B3F  // AppendInterpolatedStringHandler::AppendFormatted
  IL_0115: ldloca.s 9
  IL_0117: callvirt 0x0A000B40  // System.Text.StringBuilder::AppendLine
  IL_011C: pop
  IL_011D: ldloc.s 4
  IL_011F: ldc.i4.1
  IL_0120: add
  IL_0121: stloc.s 4
  IL_0123: ldloc.s 5
  IL_0125: ldc.i4.1
  IL_0126: add
  IL_0127: stloc.s 5
  IL_0129: ldloc.s 5
  IL_012B: ldloc.3
  IL_012C: bge.s IL_0137
  IL_012E: ldloc.s 4
  IL_0130: ldc.i4.s 12
  IL_0132: blt IL_004F
  IL_0137: ldloc.2
  IL_0138: callvirt 0x0A00001C  // System.Object::ToString
  IL_013D: callvirt 0x0A000D7B  // System.String::TrimEnd
  IL_0142: stloc.s 10
  IL_0144: leave.s IL_0150
  IL_0146: pop
  IL_0147: ldstr 0x700012C1  // ""
  IL_014C: stloc.s 10
  IL_014E: leave.s IL_0150
  IL_0150: ldloc.s 10
  IL_0152: ret
.eh.fat 0 0 326 326 10 16777217
.end

.method 0x060019FB RuinaModStudio.Services.V10Features::Trim
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: callvirt 0x0A0000D0  // System.String::get_Length
  IL_0006: ldc.i4 160
  IL_000B: bgt.s IL_000F
  IL_000D: ldarg.0
  IL_000E: ret
  IL_000F: ldarg.0
  IL_0010: ldc.i4.0
  IL_0011: ldc.i4 160
  IL_0016: callvirt 0x0A000100  // System.String::Substring
  IL_001B: ldstr 0x700297CE  // "…"
  IL_0020: call 0x0A0000DE  // System.String::Concat
  IL_0025: ret
.end

.method 0x060019FC RuinaModStudio.Services.V10Features::ExportDiffReport
.header 0x301b 5 0x1100058c
  IL_0000: ldstr 0x7002C0D1  // "# 项目差异报告 · "
  IL_0005: ldarg.0
  IL_0006: ldstr 0x7000EE58  // "\n\n"
  IL_000B: call 0x0A00016E  // System.String::Concat
  IL_0010: newobj 0x0A00094B  // System.Text.StringBuilder::.ctor
  IL_0015: stloc.2
  IL_0016: ldloc.2
  IL_0017: ldloca.s 3
  IL_0019: ldc.i4.7
  IL_001A: ldc.i4.1
  IL_001B: ldloc.2
  IL_001C: call 0x0A000B3D  // AppendInterpolatedStringHandler::.ctor
  IL_0021: ldloca.s 3
  IL_0023: ldstr 0x7002C0E9  // "- 生成时间："
  IL_0028: call 0x0A000B3E  // AppendInterpolatedStringHandler::AppendLiteral
  IL_002D: ldloca.s 3
  IL_002F: call 0x0A000B41  // System.DateTimeOffset::get_Now
  IL_0034: ldstr 0x7002125D  // "yyyy-MM-dd HH:mm:ss zzz"
  IL_0039: call 0x2B000598  // AppendInterpolatedStringHandler::AppendFormatted
  IL_003E: ldloca.s 3
  IL_0040: callvirt 0x0A000B40  // System.Text.StringBuilder::AppendLine
  IL_0045: stloc.1
  IL_0046: ldloc.1
  IL_0047: ldloca.s 4
  IL_0049: ldc.i4.s 9
  IL_004B: ldc.i4.1
  IL_004C: ldloc.1
  IL_004D: call 0x0A000B3D  // AppendInterpolatedStringHandler::.ctor
  IL_0052: ldloca.s 4
  IL_0054: ldstr 0x7002C0F9  // "- 差异文件数："
  IL_0059: call 0x0A000B3E  // AppendInterpolatedStringHandler::AppendLiteral
  IL_005E: ldloca.s 4
  IL_0060: ldarg.1
  IL_0061: callvirt 0x0A000D7C  // ::get_Count
  IL_0066: call 0x2B000605  // AppendInterpolatedStringHandler::AppendFormatted
  IL_006B: ldloca.s 4
  IL_006D: ldstr 0x7000211F  // "\n"
  IL_0072: call 0x0A000B3E  // AppendInterpolatedStringHandler::AppendLiteral
  IL_0077: ldloca.s 4
  IL_0079: callvirt 0x0A000B40  // System.Text.StringBuilder::AppendLine
  IL_007E: stloc.0
  IL_007F: ldarg.1
  IL_0080: callvirt 0x0A000D7D  // ::GetEnumerator
  IL_0085: stloc.s 5
  IL_0087: br IL_0114
  IL_008C: ldloc.s 5
  IL_008E: callvirt 0x0A000D7E  // ::get_Current
  IL_0093: stloc.s 6
  IL_0095: ldloc.0
  IL_0096: stloc.1
  IL_0097: ldloc.1
  IL_0098: ldc.i4.6
  IL_0099: ldc.i4.2
  IL_009A: ldloc.1
  IL_009B: newobj 0x0A000B3D  // AppendInterpolatedStringHandler::.ctor
  IL_00A0: stloc.3
  IL_00A1: ldloca.s 3
  IL_00A3: ldstr 0x7002C10B  // "## ["
  IL_00A8: call 0x0A000B3E  // AppendInterpolatedStringHandler::AppendLiteral
  IL_00AD: ldloca.s 3
  IL_00AF: ldloc.s 6
  IL_00B1: callvirt 0x06001A1A  // DiffRow::get_Status
  IL_00B6: call 0x0A000B3F  // AppendInterpolatedStringHandler::AppendFormatted
  IL_00BB: ldloca.s 3
  IL_00BD: ldstr 0x700007AE  // "] "
  IL_00C2: call 0x0A000B3E  // AppendInterpolatedStringHandler::AppendLiteral
  IL_00C7: ldloca.s 3
  IL_00C9: ldloc.s 6
  IL_00CB: callvirt 0x06001A18  // DiffRow::get_File
  IL_00D0: call 0x0A000B3F  // AppendInterpolatedStringHandler::AppendFormatted
  IL_00D5: ldloca.s 3
  IL_00D7: callvirt 0x0A000B40  // System.Text.StringBuilder::AppendLine
  IL_00DC: pop
  IL_00DD: ldloc.s 6
  IL_00DF: callvirt 0x06001A1C  // DiffRow::get_Detail
  IL_00E4: call 0x0A0000F8  // System.String::IsNullOrWhiteSpace
  IL_00E9: brtrue.s IL_010D
  IL_00EB: ldloc.0
  IL_00EC: ldstr 0x7002C115  // "```diff"
  IL_00F1: callvirt 0x0A000B43  // System.Text.StringBuilder::AppendLine
  IL_00F6: ldloc.s 6
  IL_00F8: callvirt 0x06001A1C  // DiffRow::get_Detail
  IL_00FD: callvirt 0x0A000B43  // System.Text.StringBuilder::AppendLine
  IL_0102: ldstr 0x7002C125  // "```"
  IL_0107: callvirt 0x0A000B43  // System.Text.StringBuilder::AppendLine
  IL_010C: pop
  IL_010D: ldloc.0
  IL_010E: callvirt 0x0A000D7F  // System.Text.StringBuilder::AppendLine
  IL_0113: pop
  IL_0114: ldloc.s 5
  IL_0116: callvirt 0x0A00005D  // System.Collections.IEnumerator::MoveNext
  IL_011B: brtrue IL_008C
  IL_0120: leave.s IL_012E
  IL_0122: ldloc.s 5
  IL_0124: brfalse.s IL_012D
  IL_0126: ldloc.s 5
  IL_0128: callvirt 0x0A00005F  // System.IDisposable::Dispose
  IL_012D: endfinally
  IL_012E: ldarg.2
  IL_012F: call 0x06000D2C  // RuinaModStudio.Services.ModProjectService::RequireWritableDestination
  IL_0134: ldarg.2
  IL_0135: ldloc.0
  IL_0136: callvirt 0x0A00001C  // System.Object::ToString
  IL_013B: ldc.i4.0
  IL_013C: newobj 0x0A0000BA  // System.Text.UTF8Encoding::.ctor
  IL_0141: call 0x0A0009FC  // System.IO.File::WriteAllText
  IL_0146: ldarg.2
  IL_0147: ret
.eh.small 2 135 155 290 12 0
.end

.method 0x060019FD RuinaModStudio.Services.V10Features::CollectBatchTargets
.header 0x301b 5 0x1100058d
  IL_0000: newobj 0x0A000D80  // ::.ctor
  IL_0005: stloc.0
  IL_0006: ldarg.1
  IL_0007: ldstr 0x700191F2  // "card"
  IL_000C: call 0x0A000062  // System.String::op_Equality
  IL_0011: brtrue.s IL_0022
  IL_0013: ldarg.1
  IL_0014: ldstr 0x700191E2  // "keypage"
  IL_0019: call 0x0A000062  // System.String::op_Equality
  IL_001E: brtrue.s IL_0041
  IL_0020: br.s IL_0076
  IL_0022: ldc.i4.1
  IL_0023: newarr 0x1B0000D2
  IL_0028: dup
  IL_0029: ldc.i4.0
  IL_002A: ldstr 0x70002F06  // "CardInfo.xml"
  IL_002F: ldstr 0x70002D8A  // "Card"
  IL_0034: newobj 0x0A0003ED  // ::.ctor
  IL_0039: stelem 0x1B0000D2
  IL_003E: stloc.1
  IL_003F: br.s IL_0093
  IL_0041: ldc.i4.2
  IL_0042: newarr 0x1B0000D2
  IL_0047: dup
  IL_0048: ldc.i4.0
  IL_0049: ldstr 0x70002F86  // "EquipPage_Enemy.xml"
  IL_004E: ldstr 0x70002F20  // "Book"
  IL_0053: newobj 0x0A0003ED  // ::.ctor
  IL_0058: stelem 0x1B0000D2
  IL_005D: dup
  IL_005E: ldc.i4.1
  IL_005F: ldstr 0x70002F56  // "EquipPage_Librarian.xml"
  IL_0064: ldstr 0x70002F20  // "Book"
  IL_0069: newobj 0x0A0003ED  // ::.ctor
  IL_006E: stelem 0x1B0000D2
  IL_0073: stloc.1
  IL_0074: br.s IL_0093
  IL_0076: ldc.i4.1
  IL_0077: newarr 0x1B0000D2
  IL_007C: dup
  IL_007D: ldc.i4.0
  IL_007E: ldstr 0x70002F2A  // "PassiveList.xml"
  IL_0083: ldstr 0x70002DA4  // "Passive"
  IL_0088: newobj 0x0A0003ED  // ::.ctor
  IL_008D: stelem 0x1B0000D2
  IL_0092: stloc.1
  IL_0093: ldloc.1
  IL_0094: stloc.1
  IL_0095: ldc.i4.0
  IL_0096: stloc.2
  IL_0097: br IL_0164
  IL_009C: ldloc.1
  IL_009D: ldloc.2
  IL_009E: ldelem 0x1B0000D2
  IL_00A3: dup
  IL_00A4: ldfld 0x0A00051F  // ::Item1
  IL_00A9: stloc.3
  IL_00AA: ldfld 0x0A000520  // ::Item2
  IL_00AF: stloc.s 4
  IL_00B1: ldarg.0
  IL_00B2: ldloc.3
  IL_00B3: call 0x060019F3  // RuinaModStudio.Services.V10Features::SafeDataPath
  IL_00B8: stloc.s 5
  IL_00BA: ldloc.s 5
  IL_00BC: call 0x0A0002AC  // System.IO.File::Exists
  IL_00C1: brfalse IL_0160
  IL_00C6: nop
  IL_00C7: ldloc.s 5
  IL_00C9: call 0x0A0002C9  // System.Xml.Linq.XDocument::Load
  IL_00CE: ldloc.s 4
  IL_00D0: call 0x0A0001E9  // System.Xml.Linq.XName::op_Implicit
  IL_00D5: callvirt 0x0A0002CA  // System.Xml.Linq.XContainer::Descendants
  IL_00DA: callvirt 0x0A0002CB  // ::GetEnumerator
  IL_00DF: stloc.s 6
  IL_00E1: br.s IL_0144
  IL_00E3: ldloc.s 6
  IL_00E5: callvirt 0x0A0002CC  // ::get_Current
  IL_00EA: stloc.s 7
  IL_00EC: ldloc.0
  IL_00ED: ldarg.1
  IL_00EE: ldloc.s 7
  IL_00F0: ldstr 0x70003088  // "ID"
  IL_00F5: call 0x0A0001E9  // System.Xml.Linq.XName::op_Implicit
  IL_00FA: callvirt 0x0A000200  // System.Xml.Linq.XElement::Attribute
  IL_00FF: call 0x0A000201  // System.Xml.Linq.XAttribute::op_Explicit
  IL_0104: dup
  IL_0105: brtrue.s IL_010D
  IL_0107: pop
  IL_0108: ldstr 0x700012C1  // ""
  IL_010D: ldloc.s 7
  IL_010F: ldstr 0x7000308E  // "Name"
  IL_0114: call 0x0A0001E9  // System.Xml.Linq.XName::op_Implicit
  IL_0119: callvirt 0x0A0001EA  // System.Xml.Linq.XContainer::Element
  IL_011E: dup
  IL_011F: brtrue.s IL_0125
  IL_0121: pop
  IL_0122: ldnull
  IL_0123: br.s IL_012A
  IL_0125: call 0x0A0002CE  // System.Xml.Linq.XElement::get_Value
  IL_012A: dup
  IL_012B: brtrue.s IL_0133
  IL_012D: pop
  IL_012E: ldstr 0x700012C1  // ""
  IL_0133: ldloc.s 5
  IL_0135: call 0x0A0000E0  // System.IO.Path::GetFileName
  IL_013A: newobj 0x06001A28  // BatchTarget::.ctor
  IL_013F: callvirt 0x0A000D81  // ::Add
  IL_0144: ldloc.s 6
  IL_0146: callvirt 0x0A00005D  // System.Collections.IEnumerator::MoveNext
  IL_014B: brtrue.s IL_00E3
  IL_014D: leave.s IL_015B
  IL_014F: ldloc.s 6
  IL_0151: brfalse.s IL_015A
  IL_0153: ldloc.s 6
  IL_0155: callvirt 0x0A00005F  // System.IDisposable::Dispose
  IL_015A: endfinally
  IL_015B: leave.s IL_0160
  IL_015D: pop
  IL_015E: leave.s IL_0160
  IL_0160: ldloc.2
  IL_0161: ldc.i4.1
  IL_0162: add
  IL_0163: stloc.2
  IL_0164: ldloc.2
  IL_0165: ldloc.1
  IL_0166: ldlen
  IL_0167: conv.i4
  IL_0168: blt IL_009C
  IL_016D: ldloc.0
  IL_016E: ret
.eh.small 2 225 110 335 12 0
.eh.small 0 199 150 349 3 16777217
.end

.method 0x060019FE RuinaModStudio.Services.V10Features::PreviewBatchEdit
.header 0x301b 7 0x1100058e
  IL_0000: newobj 0x06001A54  // <>c__DisplayClass15_0::.ctor
  IL_0005: stloc.0
  IL_0006: newobj 0x0A000D82  // ::.ctor
  IL_000B: stloc.1
  IL_000C: ldloc.0
  IL_000D: ldarg.2
  IL_000E: call 0x0A000241  // System.StringComparer::get_OrdinalIgnoreCase
  IL_0013: newobj 0x0A0007EE  // ::.ctor
  IL_0018: stfld 0x040016AC  // <>c__DisplayClass15_0::idSet
  IL_001D: ldarg.0
  IL_001E: ldarg.1
  IL_001F: call 0x060019FD  // RuinaModStudio.Services.V10Features::CollectBatchTargets
  IL_0024: ldloc.0
  IL_0025: ldfld 0x040016AD  // <>c__DisplayClass15_0::<>9__0
  IL_002A: dup
  IL_002B: brtrue.s IL_0043
  IL_002D: pop
  IL_002E: ldloc.0
  IL_002F: ldloc.0
  IL_0030: ldftn 0x06001A55  // <>c__DisplayClass15_0::<PreviewBatchEdit>b__0
  IL_0036: newobj 0x0A000D83  // ::.ctor
  IL_003B: dup
  IL_003C: stloc.3
  IL_003D: stfld 0x040016AD  // <>c__DisplayClass15_0::<>9__0
  IL_0042: ldloc.3
  IL_0043: call 0x2B00063B  // System.Linq.Enumerable::Where
  IL_0048: callvirt 0x0A000D84  // ::GetEnumerator
  IL_004D: stloc.2
  IL_004E: br IL_00FC
  IL_0053: ldloc.2
  IL_0054: callvirt 0x0A000D85  // ::get_Current
  IL_0059: stloc.s 4
  IL_005B: ldarg.3
  IL_005C: call 0x0A0000F8  // System.String::IsNullOrWhiteSpace
  IL_0061: brtrue.s IL_00A0
  IL_0063: ldarg.3
  IL_0064: ldstr 0x7001B6B3  // "{n}"
  IL_0069: callvirt 0x0A000602  // System.String::Contains
  IL_006E: brfalse.s IL_00A0
  IL_0070: ldloc.1
  IL_0071: ldloc.s 4
  IL_0073: callvirt 0x06001A2C  // BatchTarget::get_Id
  IL_0078: ldstr 0x70006185  // "名称"
  IL_007D: ldloc.s 4
  IL_007F: callvirt 0x06001A2E  // BatchTarget::get_Name
  IL_0084: ldarg.3
  IL_0085: ldstr 0x7001B6B3  // "{n}"
  IL_008A: ldloc.s 4
  IL_008C: callvirt 0x06001A2E  // BatchTarget::get_Name
  IL_0091: callvirt 0x0A0001FF  // System.String::Replace
  IL_0096: newobj 0x0A0001B0  // ::.ctor
  IL_009B: callvirt 0x0A000D86  // ::Add
  IL_00A0: ldarg.s 4
  IL_00A2: call 0x0A0000F8  // System.String::IsNullOrWhiteSpace
  IL_00A7: brtrue.s IL_00C7
  IL_00A9: ldloc.1
  IL_00AA: ldloc.s 4
  IL_00AC: callvirt 0x06001A2C  // BatchTarget::get_Id
  IL_00B1: ldstr 0x700061A1  // "稀有度"
  IL_00B6: ldstr 0x7002C12D  // "(原值)"
  IL_00BB: ldarg.s 4
  IL_00BD: newobj 0x0A0001B0  // ::.ctor
  IL_00C2: callvirt 0x0A000D86  // ::Add
  IL_00C7: ldarga.s 5
  IL_00C9: call 0x0A0001D8  // ::get_HasValue
  IL_00CE: brfalse.s IL_00FC
  IL_00D0: ldarga.s 5
  IL_00D2: call 0x0A0001DA  // ::GetValueOrDefault
  IL_00D7: stloc.s 5
  IL_00D9: ldloc.1
  IL_00DA: ldloc.s 4
  IL_00DC: callvirt 0x06001A2C  // BatchTarget::get_Id
  IL_00E1: ldstr 0x70006195  // "费用"
  IL_00E6: ldstr 0x7002C12D  // "(原值)"
  IL_00EB: ldloca.s 5
  IL_00ED: call 0x0A0002C7  // System.Int32::ToString
  IL_00F2: newobj 0x0A0001B0  // ::.ctor
  IL_00F7: callvirt 0x0A000D86  // ::Add
  IL_00FC: ldloc.2
  IL_00FD: callvirt 0x0A00005D  // System.Collections.IEnumerator::MoveNext
  IL_0102: brtrue IL_0053
  IL_0107: leave.s IL_0113
  IL_0109: ldloc.2
  IL_010A: brfalse.s IL_0112
  IL_010C: ldloc.2
  IL_010D: callvirt 0x0A00005F  // System.IDisposable::Dispose
  IL_0112: endfinally
  IL_0113: ldloc.1
  IL_0114: ret
.eh.small 2 78 187 265 10 0
.end

.method 0x060019FF RuinaModStudio.Services.V10Features::PackagePreflight
.header 0x301b 7 0x1100058f
  IL_0000: newobj 0x0A000D87  // ::.ctor
  IL_0005: stloc.0
  IL_0006: ldloc.0
  IL_0007: ldstr 0x7002C137  // "项目清单"
  IL_000C: ldarg.0
  IL_000D: callvirt 0x06001AFE  // RuinaModStudio.Models.ModProject::get_RootPath
  IL_0012: ldstr 0x700028FE  // "StageModInfo.xml"
  IL_0017: call 0x0A00010B  // System.IO.Path::Combine
  IL_001C: call 0x0A0002AC  // System.IO.File::Exists
  IL_0021: ldarg.0
  IL_0022: callvirt 0x06001AFE  // RuinaModStudio.Models.ModProject::get_RootPath
  IL_0027: ldstr 0x700028FE  // "StageModInfo.xml"
  IL_002C: call 0x0A00010B  // System.IO.Path::Combine
  IL_0031: call 0x0A0002AC  // System.IO.File::Exists
  IL_0036: brtrue.s IL_003F
  IL_0038: ldstr 0x7002C141  // "缺少 StageModInfo.xml"
  IL_003D: br.s IL_0044
  IL_003F: ldstr 0x7002C169  // "StageModInfo.xml 存在"
  IL_0044: newobj 0x06001A3C  // PreflightItem::.ctor
  IL_0049: callvirt 0x0A000D88  // ::Add
  IL_004E: ldarg.0
  IL_004F: callvirt 0x06001AFE  // RuinaModStudio.Models.ModProject::get_RootPath
  IL_0054: ldstr 0x7002C0AB  // "*.*"
  IL_0059: ldc.i4.1
  IL_005A: call 0x0A000921  // System.IO.Directory::EnumerateFiles
  IL_005F: call 0x2B000036  // System.Linq.Enumerable::ToList
  IL_0064: dup
  IL_0065: ldsfld 0x040016AA  // <>c::<>9__17_0
  IL_006A: dup
  IL_006B: brtrue.s IL_0084
  IL_006D: pop
  IL_006E: ldsfld 0x040016A7  // <>c::<>9
  IL_0073: ldftn 0x06001A52  // <>c::<PackagePreflight>b__17_0
  IL_0079: newobj 0x0A0000B3  // ::.ctor
  IL_007E: dup
  IL_007F: stsfld 0x040016AA  // <>c::<>9__17_0
  IL_0084: call 0x2B000002  // System.Linq.Enumerable::Where
  IL_0089: call 0x2B000036  // System.Linq.Enumerable::ToList
  IL_008E: stloc.1
  IL_008F: ldloc.0
  IL_0090: ldstr 0x7002C191  // "调试产物"
  IL_0095: ldloc.1
  IL_0096: callvirt 0x0A00034F  // ::get_Count
  IL_009B: ldc.i4.0
  IL_009C: ceq
  IL_009E: ldloc.1
  IL_009F: callvirt 0x0A00034F  // ::get_Count
  IL_00A4: brfalse.s IL_00DE
  IL_00A6: ldloca.s 6
  IL_00A8: ldc.i4.s 11
  IL_00AA: ldc.i4.1
  IL_00AB: call 0x0A0000C7  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::.ctor
  IL_00B0: ldloca.s 6
  IL_00B2: ldstr 0x700181A0  // "发现 "
  IL_00B7: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_00BC: ldloca.s 6
  IL_00BE: ldloc.1
  IL_00BF: callvirt 0x0A00034F  // ::get_Count
  IL_00C4: call 0x2B000006  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_00C9: ldloca.s 6
  IL_00CB: ldstr 0x7002C19B  // " 个（将被排除）"
  IL_00D0: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_00D5: ldloca.s 6
  IL_00D7: call 0x0A0000CE  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::ToStringAndClear
  IL_00DC: br.s IL_00E3
  IL_00DE: ldstr 0x70009469  // "无"
  IL_00E3: newobj 0x06001A3C  // PreflightItem::.ctor
  IL_00E8: callvirt 0x0A000D88  // ::Add
  IL_00ED: dup
  IL_00EE: ldsfld 0x040016AB  // <>c::<>9__17_1
  IL_00F3: dup
  IL_00F4: brtrue.s IL_010D
  IL_00F6: pop
  IL_00F7: ldsfld 0x040016A7  // <>c::<>9
  IL_00FC: ldftn 0x06001A53  // <>c::<PackagePreflight>b__17_1
  IL_0102: newobj 0x0A0000B3  // ::.ctor
  IL_0107: dup
  IL_0108: stsfld 0x040016AB  // <>c::<>9__17_1
  IL_010D: call 0x2B000002  // System.Linq.Enumerable::Where
  IL_0112: call 0x2B000036  // System.Linq.Enumerable::ToList
  IL_0117: stloc.2
  IL_0118: ldloc.0
  IL_0119: ldstr 0x7002C1AD  // "临时文件"
  IL_011E: ldloc.2
  IL_011F: callvirt 0x0A00034F  // ::get_Count
  IL_0124: ldc.i4.0
  IL_0125: ceq
  IL_0127: ldloc.2
  IL_0128: callvirt 0x0A00034F  // ::get_Count
  IL_012D: brfalse.s IL_0167
  IL_012F: ldloca.s 7
  IL_0131: ldc.i4.s 11
  IL_0133: ldc.i4.1
  IL_0134: call 0x0A0000C7  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::.ctor
  IL_0139: ldloca.s 7
  IL_013B: ldstr 0x700181A0  // "发现 "
  IL_0140: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_0145: ldloca.s 7
  IL_0147: ldloc.2
  IL_0148: callvirt 0x0A00034F  // ::get_Count
  IL_014D: call 0x2B000006  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_0152: ldloca.s 7
  IL_0154: ldstr 0x7002C19B  // " 个（将被排除）"
  IL_0159: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_015E: ldloca.s 7
  IL_0160: call 0x0A0000CE  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::ToStringAndClear
  IL_0165: br.s IL_016C
  IL_0167: ldstr 0x70009469  // "无"
  IL_016C: newobj 0x06001A3C  // PreflightItem::.ctor
  IL_0171: callvirt 0x0A000D88  // ::Add
  IL_0176: ldc.i4.0
  IL_0177: conv.i8
  IL_0178: stloc.3
  IL_0179: ldnull
  IL_017A: stloc.s 4
  IL_017C: ldc.i4.0
  IL_017D: conv.i8
  IL_017E: stloc.s 5
  IL_0180: callvirt 0x0A0002E1  // ::GetEnumerator
  IL_0185: stloc.s 8
  IL_0187: br.s IL_01BD
  IL_0189: ldloca.s 8
  IL_018B: call 0x0A0002E2  // ::get_Current
  IL_0190: stloc.s 9
  IL_0192: ldloc.s 9
  IL_0194: newobj 0x0A000465  // System.IO.FileInfo::.ctor
  IL_0199: call 0x0A000466  // System.IO.FileInfo::get_Length
  IL_019E: stloc.s 10
  IL_01A0: ldloc.3
  IL_01A1: ldloc.s 10
  IL_01A3: add
  IL_01A4: stloc.3
  IL_01A5: ldloc.s 10
  IL_01A7: ldloc.s 5
  IL_01A9: ble.s IL_01B8
  IL_01AB: ldloc.s 10
  IL_01AD: stloc.s 5
  IL_01AF: ldloc.s 9
  IL_01B1: call 0x0A0000E0  // System.IO.Path::GetFileName
  IL_01B6: stloc.s 4
  IL_01B8: leave.s IL_01BD
  IL_01BA: pop
  IL_01BB: leave.s IL_01BD
  IL_01BD: ldloca.s 8
  IL_01BF: call 0x0A0002E3  // ::MoveNext
  IL_01C4: brtrue.s IL_0189
  IL_01C6: leave.s IL_01D6
  IL_01C8: ldloca.s 8
  IL_01CA: constrained. 0x1B00008F
  IL_01D0: callvirt 0x0A00005F  // System.IDisposable::Dispose
  IL_01D5: endfinally
  IL_01D6: ldloc.0
  IL_01D7: ldstr 0x7002C1B7  // "文件体积"
  IL_01DC: ldloc.3
  IL_01DD: ldc.i4 -2147483648
  IL_01E2: conv.u8
  IL_01E3: cgt
  IL_01E5: ldc.i4.0
  IL_01E6: ceq
  IL_01E8: ldloca.s 11
  IL_01EA: ldc.i4.s 16
  IL_01EC: ldc.i4.3
  IL_01ED: call 0x0A0000C7  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::.ctor
  IL_01F2: ldloca.s 11
  IL_01F4: ldstr 0x7002C1C1  // "总计 "
  IL_01F9: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_01FE: ldloca.s 11
  IL_0200: ldloc.3
  IL_0201: ldc.i4 1024
  IL_0206: conv.i8
  IL_0207: div
  IL_0208: ldc.i4 1024
  IL_020D: conv.i8
  IL_020E: div
  IL_020F: call 0x2B000591  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_0214: ldloca.s 11
  IL_0216: ldstr 0x7002C1C9  // " MB，最大 "
  IL_021B: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_0220: ldloca.s 11
  IL_0222: ldloc.s 4
  IL_0224: dup
  IL_0225: brtrue.s IL_022D
  IL_0227: pop
  IL_0228: ldstr 0x700036C2  // "-"
  IL_022D: call 0x0A0000CB  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_0232: ldloca.s 11
  IL_0234: ldstr 0x70019226  // " ("
  IL_0239: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_023E: ldloca.s 11
  IL_0240: ldloc.s 5
  IL_0242: ldc.i4 1024
  IL_0247: conv.i8
  IL_0248: div
  IL_0249: ldc.i4 1024
  IL_024E: conv.i8
  IL_024F: div
  IL_0250: call 0x2B000591  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_0255: ldloca.s 11
  IL_0257: ldstr 0x7002C1D9  // " MB)"
  IL_025C: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_0261: ldloca.s 11
  IL_0263: call 0x0A0000CE  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::ToStringAndClear
  IL_0268: newobj 0x06001A3C  // PreflightItem::.ctor
  IL_026D: callvirt 0x0A000D88  // ::Add
  IL_0272: ldloc.0
  IL_0273: ret
.eh.small 0 402 40 442 3 16777217
.eh.small 2 391 65 456 14 0
.end

.method 0x06001A00 ReferenceHit::.ctor
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x04001698  // ReferenceHit::<Kind>k__BackingField
  IL_0007: ldarg.0
  IL_0008: ldarg.2
  IL_0009: stfld 0x04001699  // ReferenceHit::<Id>k__BackingField
  IL_000E: ldarg.0
  IL_000F: ldarg.3
  IL_0010: stfld 0x0400169A  // ReferenceHit::<Name>k__BackingField
  IL_0015: ldarg.0
  IL_0016: ldarg.s 4
  IL_0018: stfld 0x0400169B  // ReferenceHit::<SourceFile>k__BackingField
  IL_001D: ldarg.0
  IL_001E: ldarg.s 5
  IL_0020: stfld 0x0400169C  // ReferenceHit::<Line>k__BackingField
  IL_0025: ldarg.0
  IL_0026: call 0x0A000008  // System.Object::.ctor
  IL_002B: ret
.end

.method 0x06001A01 ReferenceHit::get_EqualityContract
.header 0x2 8 0x0
  IL_0000: ldtoken 0x0200043E  // ReferenceHit
  IL_0005: call 0x0A000083  // System.Type::GetTypeFromHandle
  IL_000A: ret
.end

.method 0x06001A02 ReferenceHit::get_Kind
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04001698  // ReferenceHit::<Kind>k__BackingField
  IL_0006: ret
.end

.method 0x06001A03 ReferenceHit::set_Kind
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x04001698  // ReferenceHit::<Kind>k__BackingField
  IL_0007: ret
.end

.method 0x06001A04 ReferenceHit::get_Id
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04001699  // ReferenceHit::<Id>k__BackingField
  IL_0006: ret
.end

.method 0x06001A05 ReferenceHit::set_Id
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x04001699  // ReferenceHit::<Id>k__BackingField
  IL_0007: ret
.end

.method 0x06001A06 ReferenceHit::get_Name
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x0400169A  // ReferenceHit::<Name>k__BackingField
  IL_0006: ret
.end

.method 0x06001A07 ReferenceHit::set_Name
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x0400169A  // ReferenceHit::<Name>k__BackingField
  IL_0007: ret
.end

.method 0x06001A08 ReferenceHit::get_SourceFile
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x0400169B  // ReferenceHit::<SourceFile>k__BackingField
  IL_0006: ret
.end

.method 0x06001A09 ReferenceHit::set_SourceFile
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x0400169B  // ReferenceHit::<SourceFile>k__BackingField
  IL_0007: ret
.end

.method 0x06001A0A ReferenceHit::get_Line
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x0400169C  // ReferenceHit::<Line>k__BackingField
  IL_0006: ret
.end

.method 0x06001A0B ReferenceHit::set_Line
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x0400169C  // ReferenceHit::<Line>k__BackingField
  IL_0007: ret
.end

.method 0x06001A0C ReferenceHit::ToString
.header 0x3013 2 0x1100001c
  IL_0000: newobj 0x0A000174  // System.Text.StringBuilder::.ctor
  IL_0005: stloc.0
  IL_0006: ldloc.0
  IL_0007: ldstr 0x7002C1E3  // "ReferenceHit"
  IL_000C: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0011: pop
  IL_0012: ldloc.0
  IL_0013: ldstr 0x7000189D  // " { "
  IL_0018: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_001D: pop
  IL_001E: ldarg.0
  IL_001F: ldloc.0
  IL_0020: call 0x06001A0D  // ReferenceHit::PrintMembers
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

.method 0x06001A0D ReferenceHit::PrintMembers
.header 0x3013 2 0x11000020
  IL_0000: call 0x0A000177  // System.Runtime.CompilerServices.RuntimeHelpers::EnsureSufficientExecutionStack
  IL_0005: ldarg.1
  IL_0006: ldstr 0x70018C46  // "Kind = "
  IL_000B: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0010: pop
  IL_0011: ldarg.1
  IL_0012: ldarg.0
  IL_0013: call 0x06001A02  // ReferenceHit::get_Kind
  IL_0018: callvirt 0x0A000178  // System.Text.StringBuilder::Append
  IL_001D: pop
  IL_001E: ldarg.1
  IL_001F: ldstr 0x70018C86  // ", Id = "
  IL_0024: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0029: pop
  IL_002A: ldarg.1
  IL_002B: ldarg.0
  IL_002C: call 0x06001A04  // ReferenceHit::get_Id
  IL_0031: callvirt 0x0A000178  // System.Text.StringBuilder::Append
  IL_0036: pop
  IL_0037: ldarg.1
  IL_0038: ldstr 0x7001F87E  // ", Name = "
  IL_003D: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0042: pop
  IL_0043: ldarg.1
  IL_0044: ldarg.0
  IL_0045: call 0x06001A06  // ReferenceHit::get_Name
  IL_004A: callvirt 0x0A000178  // System.Text.StringBuilder::Append
  IL_004F: pop
  IL_0050: ldarg.1
  IL_0051: ldstr 0x7002C1FD  // ", SourceFile = "
  IL_0056: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_005B: pop
  IL_005C: ldarg.1
  IL_005D: ldarg.0
  IL_005E: call 0x06001A08  // ReferenceHit::get_SourceFile
  IL_0063: callvirt 0x0A000178  // System.Text.StringBuilder::Append
  IL_0068: pop
  IL_0069: ldarg.1
  IL_006A: ldstr 0x70026896  // ", Line = "
  IL_006F: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0074: pop
  IL_0075: ldarg.1
  IL_0076: ldarg.0
  IL_0077: call 0x06001A0A  // ReferenceHit::get_Line
  IL_007C: stloc.0
  IL_007D: ldloca.s 0
  IL_007F: constrained. 0x01000071  // System.Int32
  IL_0085: callvirt 0x0A00001C  // System.Object::ToString
  IL_008A: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_008F: pop
  IL_0090: ldc.i4.1
  IL_0091: ret
.end

.method 0x06001A0E ReferenceHit::op_Inequality
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: call 0x06001A0F  // ReferenceHit::op_Equality
  IL_0007: ldc.i4.0
  IL_0008: ceq
  IL_000A: ret
.end

.method 0x06001A0F ReferenceHit::op_Equality
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: beq.s IL_0011
  IL_0004: ldarg.0
  IL_0005: brfalse.s IL_000F
  IL_0007: ldarg.0
  IL_0008: ldarg.1
  IL_0009: callvirt 0x06001A12  // ReferenceHit::Equals
  IL_000E: ret
  IL_000F: ldc.i4.0
  IL_0010: ret
  IL_0011: ldc.i4.1
  IL_0012: ret
.end

.method 0x06001A10 ReferenceHit::GetHashCode
.header 0x3013 3 0x0
  IL_0000: call 0x0A000179  // ::get_Default
  IL_0005: ldarg.0
  IL_0006: call 0x06001A01  // ReferenceHit::get_EqualityContract
  IL_000B: callvirt 0x0A00017A  // ::GetHashCode
  IL_0010: ldc.i4 -1521134295
  IL_0015: mul
  IL_0016: call 0x0A00017B  // ::get_Default
  IL_001B: ldarg.0
  IL_001C: ldfld 0x04001698  // ReferenceHit::<Kind>k__BackingField
  IL_0021: callvirt 0x0A00017C  // ::GetHashCode
  IL_0026: add
  IL_0027: ldc.i4 -1521134295
  IL_002C: mul
  IL_002D: call 0x0A00017B  // ::get_Default
  IL_0032: ldarg.0
  IL_0033: ldfld 0x04001699  // ReferenceHit::<Id>k__BackingField
  IL_0038: callvirt 0x0A00017C  // ::GetHashCode
  IL_003D: add
  IL_003E: ldc.i4 -1521134295
  IL_0043: mul
  IL_0044: call 0x0A00017B  // ::get_Default
  IL_0049: ldarg.0
  IL_004A: ldfld 0x0400169A  // ReferenceHit::<Name>k__BackingField
  IL_004F: callvirt 0x0A00017C  // ::GetHashCode
  IL_0054: add
  IL_0055: ldc.i4 -1521134295
  IL_005A: mul
  IL_005B: call 0x0A00017B  // ::get_Default
  IL_0060: ldarg.0
  IL_0061: ldfld 0x0400169B  // ReferenceHit::<SourceFile>k__BackingField
  IL_0066: callvirt 0x0A00017C  // ::GetHashCode
  IL_006B: add
  IL_006C: ldc.i4 -1521134295
  IL_0071: mul
  IL_0072: call 0x0A0008B6  // ::get_Default
  IL_0077: ldarg.0
  IL_0078: ldfld 0x0400169C  // ReferenceHit::<Line>k__BackingField
  IL_007D: callvirt 0x0A0008B7  // ::GetHashCode
  IL_0082: add
  IL_0083: ret
.end

.method 0x06001A11 ReferenceHit::Equals
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: isinst 0x0200043E  // ReferenceHit
  IL_0007: call 0x06001A12  // ReferenceHit::Equals
  IL_000C: ret
.end

.method 0x06001A12 ReferenceHit::Equals
.header 0x3013 3 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: beq IL_0099
  IL_0007: ldarg.1
  IL_0008: brfalse IL_0097
  IL_000D: ldarg.0
  IL_000E: call 0x06001A01  // ReferenceHit::get_EqualityContract
  IL_0013: ldarg.1
  IL_0014: callvirt 0x06001A01  // ReferenceHit::get_EqualityContract
  IL_0019: call 0x0A00017F  // System.Type::op_Equality
  IL_001E: brfalse.s IL_0097
  IL_0020: call 0x0A00017B  // ::get_Default
  IL_0025: ldarg.0
  IL_0026: ldfld 0x04001698  // ReferenceHit::<Kind>k__BackingField
  IL_002B: ldarg.1
  IL_002C: ldfld 0x04001698  // ReferenceHit::<Kind>k__BackingField
  IL_0031: callvirt 0x0A000180  // ::Equals
  IL_0036: brfalse.s IL_0097
  IL_0038: call 0x0A00017B  // ::get_Default
  IL_003D: ldarg.0
  IL_003E: ldfld 0x04001699  // ReferenceHit::<Id>k__BackingField
  IL_0043: ldarg.1
  IL_0044: ldfld 0x04001699  // ReferenceHit::<Id>k__BackingField
  IL_0049: callvirt 0x0A000180  // ::Equals
  IL_004E: brfalse.s IL_0097
  IL_0050: call 0x0A00017B  // ::get_Default
  IL_0055: ldarg.0
  IL_0056: ldfld 0x0400169A  // ReferenceHit::<Name>k__BackingField
  IL_005B: ldarg.1
  IL_005C: ldfld 0x0400169A  // ReferenceHit::<Name>k__BackingField
  IL_0061: callvirt 0x0A000180  // ::Equals
  IL_0066: brfalse.s IL_0097
  IL_0068: call 0x0A00017B  // ::get_Default
  IL_006D: ldarg.0
  IL_006E: ldfld 0x0400169B  // ReferenceHit::<SourceFile>k__BackingField
  IL_0073: ldarg.1
  IL_0074: ldfld 0x0400169B  // ReferenceHit::<SourceFile>k__BackingField
  IL_0079: callvirt 0x0A000180  // ::Equals
  IL_007E: brfalse.s IL_0097
  IL_0080: call 0x0A0008B6  // ::get_Default
  IL_0085: ldarg.0
  IL_0086: ldfld 0x0400169C  // ReferenceHit::<Line>k__BackingField
  IL_008B: ldarg.1
  IL_008C: ldfld 0x0400169C  // ReferenceHit::<Line>k__BackingField
  IL_0091: callvirt 0x0A0008BB  // ::Equals
  IL_0096: ret
  IL_0097: ldc.i4.0
  IL_0098: ret
  IL_0099: ldc.i4.1
  IL_009A: ret
.end

.method 0x06001A13 ReferenceHit::<Clone>$
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: newobj 0x06001A14  // ReferenceHit::.ctor
  IL_0006: ret
.end

.method 0x06001A14 ReferenceHit::.ctor
.header 0x3013 2 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x0A000008  // System.Object::.ctor
  IL_0006: ldarg.0
  IL_0007: ldarg.1
  IL_0008: ldfld 0x04001698  // ReferenceHit::<Kind>k__BackingField
  IL_000D: stfld 0x04001698  // ReferenceHit::<Kind>k__BackingField
  IL_0012: ldarg.0
  IL_0013: ldarg.1
  IL_0014: ldfld 0x04001699  // ReferenceHit::<Id>k__BackingField
  IL_0019: stfld 0x04001699  // ReferenceHit::<Id>k__BackingField
  IL_001E: ldarg.0
  IL_001F: ldarg.1
  IL_0020: ldfld 0x0400169A  // ReferenceHit::<Name>k__BackingField
  IL_0025: stfld 0x0400169A  // ReferenceHit::<Name>k__BackingField
  IL_002A: ldarg.0
  IL_002B: ldarg.1
  IL_002C: ldfld 0x0400169B  // ReferenceHit::<SourceFile>k__BackingField
  IL_0031: stfld 0x0400169B  // ReferenceHit::<SourceFile>k__BackingField
  IL_0036: ldarg.0
  IL_0037: ldarg.1
  IL_0038: ldfld 0x0400169C  // ReferenceHit::<Line>k__BackingField
  IL_003D: stfld 0x0400169C  // ReferenceHit::<Line>k__BackingField
  IL_0042: ret
.end

.method 0x06001A15 ReferenceHit::Deconstruct
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: ldarg.0
  IL_0002: call 0x06001A02  // ReferenceHit::get_Kind
  IL_0007: stind.ref
  IL_0008: ldarg.2
  IL_0009: ldarg.0
  IL_000A: call 0x06001A04  // ReferenceHit::get_Id
  IL_000F: stind.ref
  IL_0010: ldarg.3
  IL_0011: ldarg.0
  IL_0012: call 0x06001A06  // ReferenceHit::get_Name
  IL_0017: stind.ref
  IL_0018: ldarg.s 4
  IL_001A: ldarg.0
  IL_001B: call 0x06001A08  // ReferenceHit::get_SourceFile
  IL_0020: stind.ref
  IL_0021: ldarg.s 5
  IL_0023: ldarg.0
  IL_0024: call 0x06001A0A  // ReferenceHit::get_Line
  IL_0029: stind.i4
  IL_002A: ret
.end

.method 0x06001A16 DiffRow::.ctor
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x0400169D  // DiffRow::<File>k__BackingField
  IL_0007: ldarg.0
  IL_0008: ldarg.2
  IL_0009: stfld 0x0400169E  // DiffRow::<Status>k__BackingField
  IL_000E: ldarg.0
  IL_000F: ldarg.3
  IL_0010: stfld 0x0400169F  // DiffRow::<Detail>k__BackingField
  IL_0015: ldarg.0
  IL_0016: call 0x0A000008  // System.Object::.ctor
  IL_001B: ret
.end

.method 0x06001A17 DiffRow::get_EqualityContract
.header 0x2 8 0x0
  IL_0000: ldtoken 0x0200043F  // DiffRow
  IL_0005: call 0x0A000083  // System.Type::GetTypeFromHandle
  IL_000A: ret
.end

.method 0x06001A18 DiffRow::get_File
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x0400169D  // DiffRow::<File>k__BackingField
  IL_0006: ret
.end

.method 0x06001A19 DiffRow::set_File
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x0400169D  // DiffRow::<File>k__BackingField
  IL_0007: ret
.end

.method 0x06001A1A DiffRow::get_Status
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x0400169E  // DiffRow::<Status>k__BackingField
  IL_0006: ret
.end

.method 0x06001A1B DiffRow::set_Status
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x0400169E  // DiffRow::<Status>k__BackingField
  IL_0007: ret
.end

.method 0x06001A1C DiffRow::get_Detail
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x0400169F  // DiffRow::<Detail>k__BackingField
  IL_0006: ret
.end

.method 0x06001A1D DiffRow::set_Detail
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x0400169F  // DiffRow::<Detail>k__BackingField
  IL_0007: ret
.end

.method 0x06001A1E DiffRow::ToString
.header 0x3013 2 0x1100001c
  IL_0000: newobj 0x0A000174  // System.Text.StringBuilder::.ctor
  IL_0005: stloc.0
  IL_0006: ldloc.0
  IL_0007: ldstr 0x7002C21D  // "DiffRow"
  IL_000C: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0011: pop
  IL_0012: ldloc.0
  IL_0013: ldstr 0x7000189D  // " { "
  IL_0018: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_001D: pop
  IL_001E: ldarg.0
  IL_001F: ldloc.0
  IL_0020: call 0x06001A1F  // DiffRow::PrintMembers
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

.method 0x06001A1F DiffRow::PrintMembers
.header 0x3013 2 0x0
  IL_0000: call 0x0A000177  // System.Runtime.CompilerServices.RuntimeHelpers::EnsureSufficientExecutionStack
  IL_0005: ldarg.1
  IL_0006: ldstr 0x7001F3F6  // "File = "
  IL_000B: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0010: pop
  IL_0011: ldarg.1
  IL_0012: ldarg.0
  IL_0013: call 0x06001A18  // DiffRow::get_File
  IL_0018: callvirt 0x0A000178  // System.Text.StringBuilder::Append
  IL_001D: pop
  IL_001E: ldarg.1
  IL_001F: ldstr 0x7001F9F0  // ", Status = "
  IL_0024: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0029: pop
  IL_002A: ldarg.1
  IL_002B: ldarg.0
  IL_002C: call 0x06001A1A  // DiffRow::get_Status
  IL_0031: callvirt 0x0A000178  // System.Text.StringBuilder::Append
  IL_0036: pop
  IL_0037: ldarg.1
  IL_0038: ldstr 0x70018C56  // ", Detail = "
  IL_003D: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0042: pop
  IL_0043: ldarg.1
  IL_0044: ldarg.0
  IL_0045: call 0x06001A1C  // DiffRow::get_Detail
  IL_004A: callvirt 0x0A000178  // System.Text.StringBuilder::Append
  IL_004F: pop
  IL_0050: ldc.i4.1
  IL_0051: ret
.end

.method 0x06001A20 DiffRow::op_Inequality
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: call 0x06001A21  // DiffRow::op_Equality
  IL_0007: ldc.i4.0
  IL_0008: ceq
  IL_000A: ret
.end

.method 0x06001A21 DiffRow::op_Equality
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: beq.s IL_0011
  IL_0004: ldarg.0
  IL_0005: brfalse.s IL_000F
  IL_0007: ldarg.0
  IL_0008: ldarg.1
  IL_0009: callvirt 0x06001A24  // DiffRow::Equals
  IL_000E: ret
  IL_000F: ldc.i4.0
  IL_0010: ret
  IL_0011: ldc.i4.1
  IL_0012: ret
.end

.method 0x06001A22 DiffRow::GetHashCode
.header 0x3013 3 0x0
  IL_0000: call 0x0A000179  // ::get_Default
  IL_0005: ldarg.0
  IL_0006: call 0x06001A17  // DiffRow::get_EqualityContract
  IL_000B: callvirt 0x0A00017A  // ::GetHashCode
  IL_0010: ldc.i4 -1521134295
  IL_0015: mul
  IL_0016: call 0x0A00017B  // ::get_Default
  IL_001B: ldarg.0
  IL_001C: ldfld 0x0400169D  // DiffRow::<File>k__BackingField
  IL_0021: callvirt 0x0A00017C  // ::GetHashCode
  IL_0026: add
  IL_0027: ldc.i4 -1521134295
  IL_002C: mul
  IL_002D: call 0x0A00017B  // ::get_Default
  IL_0032: ldarg.0
  IL_0033: ldfld 0x0400169E  // DiffRow::<Status>k__BackingField
  IL_0038: callvirt 0x0A00017C  // ::GetHashCode
  IL_003D: add
  IL_003E: ldc.i4 -1521134295
  IL_0043: mul
  IL_0044: call 0x0A00017B  // ::get_Default
  IL_0049: ldarg.0
  IL_004A: ldfld 0x0400169F  // DiffRow::<Detail>k__BackingField
  IL_004F: callvirt 0x0A00017C  // ::GetHashCode
  IL_0054: add
  IL_0055: ret
.end

.method 0x06001A23 DiffRow::Equals
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: isinst 0x0200043F  // DiffRow
  IL_0007: call 0x06001A24  // DiffRow::Equals
  IL_000C: ret
.end

.method 0x06001A24 DiffRow::Equals
.header 0x3013 3 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: beq.s IL_0063
  IL_0004: ldarg.1
  IL_0005: brfalse.s IL_0061
  IL_0007: ldarg.0
  IL_0008: call 0x06001A17  // DiffRow::get_EqualityContract
  IL_000D: ldarg.1
  IL_000E: callvirt 0x06001A17  // DiffRow::get_EqualityContract
  IL_0013: call 0x0A00017F  // System.Type::op_Equality
  IL_0018: brfalse.s IL_0061
  IL_001A: call 0x0A00017B  // ::get_Default
  IL_001F: ldarg.0
  IL_0020: ldfld 0x0400169D  // DiffRow::<File>k__BackingField
  IL_0025: ldarg.1
  IL_0026: ldfld 0x0400169D  // DiffRow::<File>k__BackingField
  IL_002B: callvirt 0x0A000180  // ::Equals
  IL_0030: brfalse.s IL_0061
  IL_0032: call 0x0A00017B  // ::get_Default
  IL_0037: ldarg.0
  IL_0038: ldfld 0x0400169E  // DiffRow::<Status>k__BackingField
  IL_003D: ldarg.1
  IL_003E: ldfld 0x0400169E  // DiffRow::<Status>k__BackingField
  IL_0043: callvirt 0x0A000180  // ::Equals
  IL_0048: brfalse.s IL_0061
  IL_004A: call 0x0A00017B  // ::get_Default
  IL_004F: ldarg.0
  IL_0050: ldfld 0x0400169F  // DiffRow::<Detail>k__BackingField
  IL_0055: ldarg.1
  IL_0056: ldfld 0x0400169F  // DiffRow::<Detail>k__BackingField
  IL_005B: callvirt 0x0A000180  // ::Equals
  IL_0060: ret
  IL_0061: ldc.i4.0
  IL_0062: ret
  IL_0063: ldc.i4.1
  IL_0064: ret
.end

.method 0x06001A25 DiffRow::<Clone>$
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: newobj 0x06001A26  // DiffRow::.ctor
  IL_0006: ret
.end

.method 0x06001A26 DiffRow::.ctor
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x0A000008  // System.Object::.ctor
  IL_0006: ldarg.0
  IL_0007: ldarg.1
  IL_0008: ldfld 0x0400169D  // DiffRow::<File>k__BackingField
  IL_000D: stfld 0x0400169D  // DiffRow::<File>k__BackingField
  IL_0012: ldarg.0
  IL_0013: ldarg.1
  IL_0014: ldfld 0x0400169E  // DiffRow::<Status>k__BackingField
  IL_0019: stfld 0x0400169E  // DiffRow::<Status>k__BackingField
  IL_001E: ldarg.0
  IL_001F: ldarg.1
  IL_0020: ldfld 0x0400169F  // DiffRow::<Detail>k__BackingField
  IL_0025: stfld 0x0400169F  // DiffRow::<Detail>k__BackingField
  IL_002A: ret
.end

.method 0x06001A27 DiffRow::Deconstruct
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: ldarg.0
  IL_0002: call 0x06001A18  // DiffRow::get_File
  IL_0007: stind.ref
  IL_0008: ldarg.2
  IL_0009: ldarg.0
  IL_000A: call 0x06001A1A  // DiffRow::get_Status
  IL_000F: stind.ref
  IL_0010: ldarg.3
  IL_0011: ldarg.0
  IL_0012: call 0x06001A1C  // DiffRow::get_Detail
  IL_0017: stind.ref
  IL_0018: ret
.end

.method 0x06001A28 BatchTarget::.ctor
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x040016A0  // BatchTarget::<Category>k__BackingField
  IL_0007: ldarg.0
  IL_0008: ldarg.2
  IL_0009: stfld 0x040016A1  // BatchTarget::<Id>k__BackingField
  IL_000E: ldarg.0
  IL_000F: ldarg.3
  IL_0010: stfld 0x040016A2  // BatchTarget::<Name>k__BackingField
  IL_0015: ldarg.0
  IL_0016: ldarg.s 4
  IL_0018: stfld 0x040016A3  // BatchTarget::<SourceFile>k__BackingField
  IL_001D: ldarg.0
  IL_001E: call 0x0A000008  // System.Object::.ctor
  IL_0023: ret
.end

.method 0x06001A29 BatchTarget::get_EqualityContract
.header 0x2 8 0x0
  IL_0000: ldtoken 0x02000440  // BatchTarget
  IL_0005: call 0x0A000083  // System.Type::GetTypeFromHandle
  IL_000A: ret
.end

.method 0x06001A2A BatchTarget::get_Category
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x040016A0  // BatchTarget::<Category>k__BackingField
  IL_0006: ret
.end

.method 0x06001A2B BatchTarget::set_Category
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x040016A0  // BatchTarget::<Category>k__BackingField
  IL_0007: ret
.end

.method 0x06001A2C BatchTarget::get_Id
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x040016A1  // BatchTarget::<Id>k__BackingField
  IL_0006: ret
.end

.method 0x06001A2D BatchTarget::set_Id
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x040016A1  // BatchTarget::<Id>k__BackingField
  IL_0007: ret
.end

.method 0x06001A2E BatchTarget::get_Name
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x040016A2  // BatchTarget::<Name>k__BackingField
  IL_0006: ret
.end

.method 0x06001A2F BatchTarget::set_Name
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x040016A2  // BatchTarget::<Name>k__BackingField
  IL_0007: ret
.end

.method 0x06001A30 BatchTarget::get_SourceFile
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x040016A3  // BatchTarget::<SourceFile>k__BackingField
  IL_0006: ret
.end

.method 0x06001A31 BatchTarget::set_SourceFile
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x040016A3  // BatchTarget::<SourceFile>k__BackingField
  IL_0007: ret
.end

.method 0x06001A32 BatchTarget::ToString
.header 0x3013 2 0x1100001c
  IL_0000: newobj 0x0A000174  // System.Text.StringBuilder::.ctor
  IL_0005: stloc.0
  IL_0006: ldloc.0
  IL_0007: ldstr 0x7002C22D  // "BatchTarget"
  IL_000C: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0011: pop
  IL_0012: ldloc.0
  IL_0013: ldstr 0x7000189D  // " { "
  IL_0018: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_001D: pop
  IL_001E: ldarg.0
  IL_001F: ldloc.0
  IL_0020: call 0x06001A33  // BatchTarget::PrintMembers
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

.method 0x06001A33 BatchTarget::PrintMembers
.header 0x3013 2 0x0
  IL_0000: call 0x0A000177  // System.Runtime.CompilerServices.RuntimeHelpers::EnsureSufficientExecutionStack
  IL_0005: ldarg.1
  IL_0006: ldstr 0x7001FB0E  // "Category = "
  IL_000B: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0010: pop
  IL_0011: ldarg.1
  IL_0012: ldarg.0
  IL_0013: call 0x06001A2A  // BatchTarget::get_Category
  IL_0018: callvirt 0x0A000178  // System.Text.StringBuilder::Append
  IL_001D: pop
  IL_001E: ldarg.1
  IL_001F: ldstr 0x70018C86  // ", Id = "
  IL_0024: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0029: pop
  IL_002A: ldarg.1
  IL_002B: ldarg.0
  IL_002C: call 0x06001A2C  // BatchTarget::get_Id
  IL_0031: callvirt 0x0A000178  // System.Text.StringBuilder::Append
  IL_0036: pop
  IL_0037: ldarg.1
  IL_0038: ldstr 0x7001F87E  // ", Name = "
  IL_003D: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0042: pop
  IL_0043: ldarg.1
  IL_0044: ldarg.0
  IL_0045: call 0x06001A2E  // BatchTarget::get_Name
  IL_004A: callvirt 0x0A000178  // System.Text.StringBuilder::Append
  IL_004F: pop
  IL_0050: ldarg.1
  IL_0051: ldstr 0x7002C1FD  // ", SourceFile = "
  IL_0056: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_005B: pop
  IL_005C: ldarg.1
  IL_005D: ldarg.0
  IL_005E: call 0x06001A30  // BatchTarget::get_SourceFile
  IL_0063: callvirt 0x0A000178  // System.Text.StringBuilder::Append
  IL_0068: pop
  IL_0069: ldc.i4.1
  IL_006A: ret
.end

.method 0x06001A34 BatchTarget::op_Inequality
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: call 0x06001A35  // BatchTarget::op_Equality
  IL_0007: ldc.i4.0
  IL_0008: ceq
  IL_000A: ret
.end

.method 0x06001A35 BatchTarget::op_Equality
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: beq.s IL_0011
  IL_0004: ldarg.0
  IL_0005: brfalse.s IL_000F
  IL_0007: ldarg.0
  IL_0008: ldarg.1
  IL_0009: callvirt 0x06001A38  // BatchTarget::Equals
  IL_000E: ret
  IL_000F: ldc.i4.0
  IL_0010: ret
  IL_0011: ldc.i4.1
  IL_0012: ret
.end

.method 0x06001A36 BatchTarget::GetHashCode
.header 0x3013 3 0x0
  IL_0000: call 0x0A000179  // ::get_Default
  IL_0005: ldarg.0
  IL_0006: call 0x06001A29  // BatchTarget::get_EqualityContract
  IL_000B: callvirt 0x0A00017A  // ::GetHashCode
  IL_0010: ldc.i4 -1521134295
  IL_0015: mul
  IL_0016: call 0x0A00017B  // ::get_Default
  IL_001B: ldarg.0
  IL_001C: ldfld 0x040016A0  // BatchTarget::<Category>k__BackingField
  IL_0021: callvirt 0x0A00017C  // ::GetHashCode
  IL_0026: add
  IL_0027: ldc.i4 -1521134295
  IL_002C: mul
  IL_002D: call 0x0A00017B  // ::get_Default
  IL_0032: ldarg.0
  IL_0033: ldfld 0x040016A1  // BatchTarget::<Id>k__BackingField
  IL_0038: callvirt 0x0A00017C  // ::GetHashCode
  IL_003D: add
  IL_003E: ldc.i4 -1521134295
  IL_0043: mul
  IL_0044: call 0x0A00017B  // ::get_Default
  IL_0049: ldarg.0
  IL_004A: ldfld 0x040016A2  // BatchTarget::<Name>k__BackingField
  IL_004F: callvirt 0x0A00017C  // ::GetHashCode
  IL_0054: add
  IL_0055: ldc.i4 -1521134295
  IL_005A: mul
  IL_005B: call 0x0A00017B  // ::get_Default
  IL_0060: ldarg.0
  IL_0061: ldfld 0x040016A3  // BatchTarget::<SourceFile>k__BackingField
  IL_0066: callvirt 0x0A00017C  // ::GetHashCode
  IL_006B: add
  IL_006C: ret
.end

.method 0x06001A37 BatchTarget::Equals
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: isinst 0x02000440  // BatchTarget
  IL_0007: call 0x06001A38  // BatchTarget::Equals
  IL_000C: ret
.end

.method 0x06001A38 BatchTarget::Equals
.header 0x3013 3 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: beq.s IL_007B
  IL_0004: ldarg.1
  IL_0005: brfalse.s IL_0079
  IL_0007: ldarg.0
  IL_0008: call 0x06001A29  // BatchTarget::get_EqualityContract
  IL_000D: ldarg.1
  IL_000E: callvirt 0x06001A29  // BatchTarget::get_EqualityContract
  IL_0013: call 0x0A00017F  // System.Type::op_Equality
  IL_0018: brfalse.s IL_0079
  IL_001A: call 0x0A00017B  // ::get_Default
  IL_001F: ldarg.0
  IL_0020: ldfld 0x040016A0  // BatchTarget::<Category>k__BackingField
  IL_0025: ldarg.1
  IL_0026: ldfld 0x040016A0  // BatchTarget::<Category>k__BackingField
  IL_002B: callvirt 0x0A000180  // ::Equals
  IL_0030: brfalse.s IL_0079
  IL_0032: call 0x0A00017B  // ::get_Default
  IL_0037: ldarg.0
  IL_0038: ldfld 0x040016A1  // BatchTarget::<Id>k__BackingField
  IL_003D: ldarg.1
  IL_003E: ldfld 0x040016A1  // BatchTarget::<Id>k__BackingField
  IL_0043: callvirt 0x0A000180  // ::Equals
  IL_0048: brfalse.s IL_0079
  IL_004A: call 0x0A00017B  // ::get_Default
  IL_004F: ldarg.0
  IL_0050: ldfld 0x040016A2  // BatchTarget::<Name>k__BackingField
  IL_0055: ldarg.1
  IL_0056: ldfld 0x040016A2  // BatchTarget::<Name>k__BackingField
  IL_005B: callvirt 0x0A000180  // ::Equals
  IL_0060: brfalse.s IL_0079
  IL_0062: call 0x0A00017B  // ::get_Default
  IL_0067: ldarg.0
  IL_0068: ldfld 0x040016A3  // BatchTarget::<SourceFile>k__BackingField
  IL_006D: ldarg.1
  IL_006E: ldfld 0x040016A3  // BatchTarget::<SourceFile>k__BackingField
  IL_0073: callvirt 0x0A000180  // ::Equals
  IL_0078: ret
  IL_0079: ldc.i4.0
  IL_007A: ret
  IL_007B: ldc.i4.1
  IL_007C: ret
.end

.method 0x06001A39 BatchTarget::<Clone>$
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: newobj 0x06001A3A  // BatchTarget::.ctor
  IL_0006: ret
.end

.method 0x06001A3A BatchTarget::.ctor
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x0A000008  // System.Object::.ctor
  IL_0006: ldarg.0
  IL_0007: ldarg.1
  IL_0008: ldfld 0x040016A0  // BatchTarget::<Category>k__BackingField
  IL_000D: stfld 0x040016A0  // BatchTarget::<Category>k__BackingField
  IL_0012: ldarg.0
  IL_0013: ldarg.1
  IL_0014: ldfld 0x040016A1  // BatchTarget::<Id>k__BackingField
  IL_0019: stfld 0x040016A1  // BatchTarget::<Id>k__BackingField
  IL_001E: ldarg.0
  IL_001F: ldarg.1
  IL_0020: ldfld 0x040016A2  // BatchTarget::<Name>k__BackingField
  IL_0025: stfld 0x040016A2  // BatchTarget::<Name>k__BackingField
  IL_002A: ldarg.0
  IL_002B: ldarg.1
  IL_002C: ldfld 0x040016A3  // BatchTarget::<SourceFile>k__BackingField
  IL_0031: stfld 0x040016A3  // BatchTarget::<SourceFile>k__BackingField
  IL_0036: ret
.end

.method 0x06001A3B BatchTarget::Deconstruct
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: ldarg.0
  IL_0002: call 0x06001A2A  // BatchTarget::get_Category
  IL_0007: stind.ref
  IL_0008: ldarg.2
  IL_0009: ldarg.0
  IL_000A: call 0x06001A2C  // BatchTarget::get_Id
  IL_000F: stind.ref
  IL_0010: ldarg.3
  IL_0011: ldarg.0
  IL_0012: call 0x06001A2E  // BatchTarget::get_Name
  IL_0017: stind.ref
  IL_0018: ldarg.s 4
  IL_001A: ldarg.0
  IL_001B: call 0x06001A30  // BatchTarget::get_SourceFile
  IL_0020: stind.ref
  IL_0021: ret
.end

.method 0x06001A3C PreflightItem::.ctor
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x040016A4  // PreflightItem::<Check>k__BackingField
  IL_0007: ldarg.0
  IL_0008: ldarg.2
  IL_0009: stfld 0x040016A5  // PreflightItem::<Passed>k__BackingField
  IL_000E: ldarg.0
  IL_000F: ldarg.3
  IL_0010: stfld 0x040016A6  // PreflightItem::<Detail>k__BackingField
  IL_0015: ldarg.0
  IL_0016: call 0x0A000008  // System.Object::.ctor
  IL_001B: ret
.end

.method 0x06001A3D PreflightItem::get_EqualityContract
.header 0x2 8 0x0
  IL_0000: ldtoken 0x02000441  // PreflightItem
  IL_0005: call 0x0A000083  // System.Type::GetTypeFromHandle
  IL_000A: ret
.end

.method 0x06001A3E PreflightItem::get_Check
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x040016A4  // PreflightItem::<Check>k__BackingField
  IL_0006: ret
.end

.method 0x06001A3F PreflightItem::set_Check
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x040016A4  // PreflightItem::<Check>k__BackingField
  IL_0007: ret
.end

.method 0x06001A40 PreflightItem::get_Passed
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x040016A5  // PreflightItem::<Passed>k__BackingField
  IL_0006: ret
.end

.method 0x06001A41 PreflightItem::set_Passed
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x040016A5  // PreflightItem::<Passed>k__BackingField
  IL_0007: ret
.end

.method 0x06001A42 PreflightItem::get_Detail
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x040016A6  // PreflightItem::<Detail>k__BackingField
  IL_0006: ret
.end

.method 0x06001A43 PreflightItem::set_Detail
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x040016A6  // PreflightItem::<Detail>k__BackingField
  IL_0007: ret
.end

.method 0x06001A44 PreflightItem::ToString
.header 0x3013 2 0x1100001c
  IL_0000: newobj 0x0A000174  // System.Text.StringBuilder::.ctor
  IL_0005: stloc.0
  IL_0006: ldloc.0
  IL_0007: ldstr 0x7002C245  // "PreflightItem"
  IL_000C: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0011: pop
  IL_0012: ldloc.0
  IL_0013: ldstr 0x7000189D  // " { "
  IL_0018: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_001D: pop
  IL_001E: ldarg.0
  IL_001F: ldloc.0
  IL_0020: call 0x06001A45  // PreflightItem::PrintMembers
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

.method 0x06001A45 PreflightItem::PrintMembers
.header 0x3013 2 0x1100000a
  IL_0000: call 0x0A000177  // System.Runtime.CompilerServices.RuntimeHelpers::EnsureSufficientExecutionStack
  IL_0005: ldarg.1
  IL_0006: ldstr 0x7002C261  // "Check = "
  IL_000B: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0010: pop
  IL_0011: ldarg.1
  IL_0012: ldarg.0
  IL_0013: call 0x06001A3E  // PreflightItem::get_Check
  IL_0018: callvirt 0x0A000178  // System.Text.StringBuilder::Append
  IL_001D: pop
  IL_001E: ldarg.1
  IL_001F: ldstr 0x7002C273  // ", Passed = "
  IL_0024: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0029: pop
  IL_002A: ldarg.1
  IL_002B: ldarg.0
  IL_002C: call 0x06001A40  // PreflightItem::get_Passed
  IL_0031: stloc.0
  IL_0032: ldloca.s 0
  IL_0034: constrained. 0x010000D4  // System.Boolean
  IL_003A: callvirt 0x0A00001C  // System.Object::ToString
  IL_003F: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0044: pop
  IL_0045: ldarg.1
  IL_0046: ldstr 0x70018C56  // ", Detail = "
  IL_004B: callvirt 0x0A000175  // System.Text.StringBuilder::Append
  IL_0050: pop
  IL_0051: ldarg.1
  IL_0052: ldarg.0
  IL_0053: call 0x06001A42  // PreflightItem::get_Detail
  IL_0058: callvirt 0x0A000178  // System.Text.StringBuilder::Append
  IL_005D: pop
  IL_005E: ldc.i4.1
  IL_005F: ret
.end

.method 0x06001A46 PreflightItem::op_Inequality
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: call 0x06001A47  // PreflightItem::op_Equality
  IL_0007: ldc.i4.0
  IL_0008: ceq
  IL_000A: ret
.end

.method 0x06001A47 PreflightItem::op_Equality
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: beq.s IL_0011
  IL_0004: ldarg.0
  IL_0005: brfalse.s IL_000F
  IL_0007: ldarg.0
  IL_0008: ldarg.1
  IL_0009: callvirt 0x06001A4A  // PreflightItem::Equals
  IL_000E: ret
  IL_000F: ldc.i4.0
  IL_0010: ret
  IL_0011: ldc.i4.1
  IL_0012: ret
.end

.method 0x06001A48 PreflightItem::GetHashCode
.header 0x3013 3 0x0
  IL_0000: call 0x0A000179  // ::get_Default
  IL_0005: ldarg.0
  IL_0006: call 0x06001A3D  // PreflightItem::get_EqualityContract
  IL_000B: callvirt 0x0A00017A  // ::GetHashCode
  IL_0010: ldc.i4 -1521134295
  IL_0015: mul
  IL_0016: call 0x0A00017B  // ::get_Default
  IL_001B: ldarg.0
  IL_001C: ldfld 0x040016A4  // PreflightItem::<Check>k__BackingField
  IL_0021: callvirt 0x0A00017C  // ::GetHashCode
  IL_0026: add
  IL_0027: ldc.i4 -1521134295
  IL_002C: mul
  IL_002D: call 0x0A0008B8  // ::get_Default
  IL_0032: ldarg.0
  IL_0033: ldfld 0x040016A5  // PreflightItem::<Passed>k__BackingField
  IL_0038: callvirt 0x0A0008B9  // ::GetHashCode
  IL_003D: add
  IL_003E: ldc.i4 -1521134295
  IL_0043: mul
  IL_0044: call 0x0A00017B  // ::get_Default
  IL_0049: ldarg.0
  IL_004A: ldfld 0x040016A6  // PreflightItem::<Detail>k__BackingField
  IL_004F: callvirt 0x0A00017C  // ::GetHashCode
  IL_0054: add
  IL_0055: ret
.end

.method 0x06001A49 PreflightItem::Equals
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: isinst 0x02000441  // PreflightItem
  IL_0007: call 0x06001A4A  // PreflightItem::Equals
  IL_000C: ret
.end

.method 0x06001A4A PreflightItem::Equals
.header 0x3013 3 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: beq.s IL_0063
  IL_0004: ldarg.1
  IL_0005: brfalse.s IL_0061
  IL_0007: ldarg.0
  IL_0008: call 0x06001A3D  // PreflightItem::get_EqualityContract
  IL_000D: ldarg.1
  IL_000E: callvirt 0x06001A3D  // PreflightItem::get_EqualityContract
  IL_0013: call 0x0A00017F  // System.Type::op_Equality
  IL_0018: brfalse.s IL_0061
  IL_001A: call 0x0A00017B  // ::get_Default
  IL_001F: ldarg.0
  IL_0020: ldfld 0x040016A4  // PreflightItem::<Check>k__BackingField
  IL_0025: ldarg.1
  IL_0026: ldfld 0x040016A4  // PreflightItem::<Check>k__BackingField
  IL_002B: callvirt 0x0A000180  // ::Equals
  IL_0030: brfalse.s IL_0061
  IL_0032: call 0x0A0008B8  // ::get_Default
  IL_0037: ldarg.0
  IL_0038: ldfld 0x040016A5  // PreflightItem::<Passed>k__BackingField
  IL_003D: ldarg.1
  IL_003E: ldfld 0x040016A5  // PreflightItem::<Passed>k__BackingField
  IL_0043: callvirt 0x0A0008BC  // ::Equals
  IL_0048: brfalse.s IL_0061
  IL_004A: call 0x0A00017B  // ::get_Default
  IL_004F: ldarg.0
  IL_0050: ldfld 0x040016A6  // PreflightItem::<Detail>k__BackingField
  IL_0055: ldarg.1
  IL_0056: ldfld 0x040016A6  // PreflightItem::<Detail>k__BackingField
  IL_005B: callvirt 0x0A000180  // ::Equals
  IL_0060: ret
  IL_0061: ldc.i4.0
  IL_0062: ret
  IL_0063: ldc.i4.1
  IL_0064: ret
.end

.method 0x06001A4B PreflightItem::<Clone>$
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: newobj 0x06001A4C  // PreflightItem::.ctor
  IL_0006: ret
.end

.method 0x06001A4C PreflightItem::.ctor
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x0A000008  // System.Object::.ctor
  IL_0006: ldarg.0
  IL_0007: ldarg.1
  IL_0008: ldfld 0x040016A4  // PreflightItem::<Check>k__BackingField
  IL_000D: stfld 0x040016A4  // PreflightItem::<Check>k__BackingField
  IL_0012: ldarg.0
  IL_0013: ldarg.1
  IL_0014: ldfld 0x040016A5  // PreflightItem::<Passed>k__BackingField
  IL_0019: stfld 0x040016A5  // PreflightItem::<Passed>k__BackingField
  IL_001E: ldarg.0
  IL_001F: ldarg.1
  IL_0020: ldfld 0x040016A6  // PreflightItem::<Detail>k__BackingField
  IL_0025: stfld 0x040016A6  // PreflightItem::<Detail>k__BackingField
  IL_002A: ret
.end

.method 0x06001A4D PreflightItem::Deconstruct
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: ldarg.0
  IL_0002: call 0x06001A3E  // PreflightItem::get_Check
  IL_0007: stind.ref
  IL_0008: ldarg.2
  IL_0009: ldarg.0
  IL_000A: call 0x06001A40  // PreflightItem::get_Passed
  IL_000F: stind.i1
  IL_0010: ldarg.3
  IL_0011: ldarg.0
  IL_0012: call 0x06001A42  // PreflightItem::get_Detail
  IL_0017: stind.ref
  IL_0018: ret
.end

.method 0x06001A4E <>c::.cctor
.header 0x2 8 0x0
  IL_0000: newobj 0x06001A4F  // <>c::.ctor
  IL_0005: stsfld 0x040016A7  // <>c::<>9
  IL_000A: ret
.end

.method 0x06001A50 <>c::<ListReferencable>b__4_0
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: ldstr 0x70003654  // ".png"
  IL_0006: ldc.i4.5
  IL_0007: callvirt 0x0A000354  // System.String::EndsWith
  IL_000C: brtrue.s IL_001B
  IL_000E: ldarg.1
  IL_000F: ldstr 0x7000365E  // ".jpg"
  IL_0014: ldc.i4.5
  IL_0015: callvirt 0x0A000354  // System.String::EndsWith
  IL_001A: ret
  IL_001B: ldc.i4.1
  IL_001C: ret
.end

.method 0x06001A52 <>c::<PackagePreflight>b__17_0
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: ldstr 0x7001E963  // ".pdb"
  IL_0006: ldc.i4.5
  IL_0007: callvirt 0x0A000354  // System.String::EndsWith
  IL_000C: brtrue.s IL_002B
  IL_000E: ldarg.1
  IL_000F: ldstr 0x7001E7E1  // ".dll"
  IL_0014: ldc.i4.5
  IL_0015: callvirt 0x0A000354  // System.String::EndsWith
  IL_001A: brfalse.s IL_0029
  IL_001C: ldarg.1
  IL_001D: ldstr 0x7001E93D  // "obj"
  IL_0022: ldc.i4.5
  IL_0023: callvirt 0x0A000238  // System.String::Contains
  IL_0028: ret
  IL_0029: ldc.i4.0
  IL_002A: ret
  IL_002B: ldc.i4.1
  IL_002C: ret
.end

.method 0x06001A53 <>c::<PackagePreflight>b__17_1
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: ldstr 0x7001C609  // ".bak"
  IL_0006: ldc.i4.5
  IL_0007: callvirt 0x0A000354  // System.String::EndsWith
  IL_000C: brtrue.s IL_001B
  IL_000E: ldarg.1
  IL_000F: ldstr 0x7001A74D  // ".tmp"
  IL_0014: ldc.i4.5
  IL_0015: callvirt 0x0A000354  // System.String::EndsWith
  IL_001A: ret
  IL_001B: ldc.i4.1
  IL_001C: ret
.end

.method 0x06001A55 <>c__DisplayClass15_0::<PreviewBatchEdit>b__0
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x040016AC  // <>c__DisplayClass15_0::idSet
  IL_0006: ldarg.1
  IL_0007: callvirt 0x06001A2C  // BatchTarget::get_Id
  IL_000C: callvirt 0x0A00024C  // ::Contains
  IL_0011: ret
.end

.method 0x06001A57 <>c__DisplayClass1_0::<SafeDataPath>b__0
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: callvirt 0x0A00047D  // System.Xml.Linq.XElement::get_Name
  IL_0006: callvirt 0x0A00052A  // System.Xml.Linq.XName::get_LocalName
  IL_000B: ldarg.0
  IL_000C: ldfld 0x040016AE  // <>c__DisplayClass1_0::file
  IL_0011: ldstr 0x70002928  // ".xml"
  IL_0016: ldstr 0x700012C1  // ""
  IL_001B: callvirt 0x0A0001FF  // System.String::Replace
  IL_0020: ldc.i4.5
  IL_0021: callvirt 0x0A000238  // System.String::Contains
  IL_0026: ret
.end

.method 0x06001A59 <>c__DisplayClass5_0::<EnumerateTextFiles>b__0
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x040016AF  // <>c__DisplayClass5_0::skip
  IL_0006: ldarg.1
  IL_0007: callvirt 0x0A00024C  // ::Contains
  IL_000C: ret
.end

.method 0x06001A5A <EnumerateTextFiles>d__5::.ctor
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x0A000008  // System.Object::.ctor
  IL_0006: ldarg.0
  IL_0007: ldarg.1
  IL_0008: stfld 0x040016B1  // <EnumerateTextFiles>d__5::<>1__state
  IL_000D: ldarg.0
  IL_000E: call 0x0A0004E5  // System.Environment::get_CurrentManagedThreadId
  IL_0013: stfld 0x040016B3  // <EnumerateTextFiles>d__5::<>l__initialThreadId
  IL_0018: ret
.end

.method 0x06001A5B <EnumerateTextFiles>d__5::System.IDisposable.Dispose
.header 0x301b 2 0x11000020
  IL_0000: ldarg.0
  IL_0001: ldfld 0x040016B1  // <EnumerateTextFiles>d__5::<>1__state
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
  IL_0014: call 0x06001A5D  // <EnumerateTextFiles>d__5::<>m__Finally1
  IL_0019: endfinally
  IL_001A: ldarg.0
  IL_001B: ldnull
  IL_001C: stfld 0x040016B6  // <EnumerateTextFiles>d__5::<>8__1
  IL_0021: ldarg.0
  IL_0022: ldnull
  IL_0023: stfld 0x040016B7  // <EnumerateTextFiles>d__5::<exts>5__2
  IL_0028: ldarg.0
  IL_0029: ldnull
  IL_002A: stfld 0x040016B8  // <EnumerateTextFiles>d__5::<>7__wrap2
  IL_002F: ldarg.0
  IL_0030: ldc.i4.s -2
  IL_0032: stfld 0x040016B1  // <EnumerateTextFiles>d__5::<>1__state
  IL_0037: ret
.eh.small 2 17 2 19 7 0
.end

.method 0x06001A5C <EnumerateTextFiles>d__5::MoveNext
.header 0x301b 5 0x11000590
  IL_0000: ldarg.0
  IL_0001: ldfld 0x040016B1  // <EnumerateTextFiles>d__5::<>1__state
  IL_0006: stloc.1
  IL_0007: ldloc.1
  IL_0008: brfalse.s IL_0018
  IL_000A: ldloc.1
  IL_000B: ldc.i4.1
  IL_000C: beq IL_0127
  IL_0011: ldc.i4.0
  IL_0012: stloc.0
  IL_0013: leave IL_0157
  IL_0018: ldarg.0
  IL_0019: ldc.i4.m1
  IL_001A: stfld 0x040016B1  // <EnumerateTextFiles>d__5::<>1__state
  IL_001F: ldarg.0
  IL_0020: newobj 0x06001A58  // <>c__DisplayClass5_0::.ctor
  IL_0025: stfld 0x040016B6  // <EnumerateTextFiles>d__5::<>8__1
  IL_002A: ldarg.0
  IL_002B: ldfld 0x040016B6  // <EnumerateTextFiles>d__5::<>8__1
  IL_0030: ldc.i4.3
  IL_0031: newarr 0x01000006  // System.String
  IL_0036: dup
  IL_0037: ldc.i4.0
  IL_0038: ldstr 0x7001E91F  // ".git"
  IL_003D: stelem.ref
  IL_003E: dup
  IL_003F: ldc.i4.1
  IL_0040: ldstr 0x7001E945  // "bin"
  IL_0045: stelem.ref
  IL_0046: dup
  IL_0047: ldc.i4.2
  IL_0048: ldstr 0x7001E93D  // "obj"
  IL_004D: stelem.ref
  IL_004E: newobj 0x0A000556  // ::.ctor
  IL_0053: call 0x0A000241  // System.StringComparer::get_OrdinalIgnoreCase
  IL_0058: newobj 0x0A0007EE  // ::.ctor
  IL_005D: stfld 0x040016AF  // <>c__DisplayClass5_0::skip
  IL_0062: ldarg.0
  IL_0063: ldc.i4.3
  IL_0064: newarr 0x01000006  // System.String
  IL_0069: dup
  IL_006A: ldc.i4.0
  IL_006B: ldstr 0x70002928  // ".xml"
  IL_0070: stelem.ref
  IL_0071: dup
  IL_0072: ldc.i4.1
  IL_0073: ldstr 0x70003C70  // ".txt"
  IL_0078: stelem.ref
  IL_0079: dup
  IL_007A: ldc.i4.2
  IL_007B: ldstr 0x70002920  // ".cs"
  IL_0080: stelem.ref
  IL_0081: newobj 0x0A000556  // ::.ctor
  IL_0086: call 0x0A000241  // System.StringComparer::get_OrdinalIgnoreCase
  IL_008B: newobj 0x0A0007EE  // ::.ctor
  IL_0090: stfld 0x040016B7  // <EnumerateTextFiles>d__5::<exts>5__2
  IL_0095: ldarg.0
  IL_0096: ldarg.0
  IL_0097: ldfld 0x040016B4  // <EnumerateTextFiles>d__5::root
  IL_009C: call 0x06000D23  // RuinaModStudio.Services.ModProjectService::EnumerateProjectFiles
  IL_00A1: callvirt 0x0A00028A  // ::GetEnumerator
  IL_00A6: stfld 0x040016B8  // <EnumerateTextFiles>d__5::<>7__wrap2
  IL_00AB: ldarg.0
  IL_00AC: ldc.i4.s -3
  IL_00AE: stfld 0x040016B1  // <EnumerateTextFiles>d__5::<>1__state
  IL_00B3: br.s IL_012F
  IL_00B5: ldarg.0
  IL_00B6: ldfld 0x040016B8  // <EnumerateTextFiles>d__5::<>7__wrap2
  IL_00BB: callvirt 0x0A00028B  // ::get_Current
  IL_00C0: stloc.2
  IL_00C1: ldarg.0
  IL_00C2: ldfld 0x040016B7  // <EnumerateTextFiles>d__5::<exts>5__2
  IL_00C7: ldloc.2
  IL_00C8: call 0x0A0002F9  // System.IO.Path::GetExtension
  IL_00CD: callvirt 0x0A00024C  // ::Contains
  IL_00D2: brfalse.s IL_012F
  IL_00D4: ldloc.2
  IL_00D5: ldsfld 0x0A000477  // System.IO.Path::DirectorySeparatorChar
  IL_00DA: ldc.i4.0
  IL_00DB: callvirt 0x0A0001F6  // System.String::Split
  IL_00E0: ldarg.0
  IL_00E1: ldfld 0x040016B6  // <EnumerateTextFiles>d__5::<>8__1
  IL_00E6: ldfld 0x040016B0  // <>c__DisplayClass5_0::<>9__0
  IL_00EB: dup
  IL_00EC: brtrue.s IL_010E
  IL_00EE: pop
  IL_00EF: ldarg.0
  IL_00F0: ldfld 0x040016B6  // <EnumerateTextFiles>d__5::<>8__1
  IL_00F5: ldarg.0
  IL_00F6: ldfld 0x040016B6  // <EnumerateTextFiles>d__5::<>8__1
  IL_00FB: ldftn 0x06001A59  // <>c__DisplayClass5_0::<EnumerateTextFiles>b__0
  IL_0101: newobj 0x0A0000B3  // ::.ctor
  IL_0106: dup
  IL_0107: stloc.3
  IL_0108: stfld 0x040016B0  // <>c__DisplayClass5_0::<>9__0
  IL_010D: ldloc.3
  IL_010E: call 0x2B00002E  // System.Linq.Enumerable::Any
  IL_0113: brtrue.s IL_012F
  IL_0115: ldarg.0
  IL_0116: ldloc.2
  IL_0117: stfld 0x040016B2  // <EnumerateTextFiles>d__5::<>2__current
  IL_011C: ldarg.0
  IL_011D: ldc.i4.1
  IL_011E: stfld 0x040016B1  // <EnumerateTextFiles>d__5::<>1__state
  IL_0123: ldc.i4.1
  IL_0124: stloc.0
  IL_0125: leave.s IL_0157
  IL_0127: ldarg.0
  IL_0128: ldc.i4.s -3
  IL_012A: stfld 0x040016B1  // <EnumerateTextFiles>d__5::<>1__state
  IL_012F: ldarg.0
  IL_0130: ldfld 0x040016B8  // <EnumerateTextFiles>d__5::<>7__wrap2
  IL_0135: callvirt 0x0A00005D  // System.Collections.IEnumerator::MoveNext
  IL_013A: brtrue IL_00B5
  IL_013F: ldarg.0
  IL_0140: call 0x06001A5D  // <EnumerateTextFiles>d__5::<>m__Finally1
  IL_0145: ldarg.0
  IL_0146: ldnull
  IL_0147: stfld 0x040016B8  // <EnumerateTextFiles>d__5::<>7__wrap2
  IL_014C: ldc.i4.0
  IL_014D: stloc.0
  IL_014E: leave.s IL_0157
  IL_0150: ldarg.0
  IL_0151: call 0x06001A5B  // <EnumerateTextFiles>d__5::System.IDisposable.Dispose
  IL_0156: endfinally
  IL_0157: ldloc.0
  IL_0158: ret
.eh.fat 4 0 336 336 7 0
.end

.method 0x06001A5D <EnumerateTextFiles>d__5::<>m__Finally1
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldc.i4.m1
  IL_0002: stfld 0x040016B1  // <EnumerateTextFiles>d__5::<>1__state
  IL_0007: ldarg.0
  IL_0008: ldfld 0x040016B8  // <EnumerateTextFiles>d__5::<>7__wrap2
  IL_000D: brfalse.s IL_001A
  IL_000F: ldarg.0
  IL_0010: ldfld 0x040016B8  // <EnumerateTextFiles>d__5::<>7__wrap2
  IL_0015: callvirt 0x0A00005F  // System.IDisposable::Dispose
  IL_001A: ret
.end

.method 0x06001A5E <EnumerateTextFiles>d__5::System.Collections.Generic.IEnumerator<System.String>.get_Current
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x040016B2  // <EnumerateTextFiles>d__5::<>2__current
  IL_0006: ret
.end

.method 0x06001A61 <EnumerateTextFiles>d__5::System.Collections.Generic.IEnumerable<System.String>.GetEnumerator
.header 0x3013 2 0x11000591
  IL_0000: ldarg.0
  IL_0001: ldfld 0x040016B1  // <EnumerateTextFiles>d__5::<>1__state
  IL_0006: ldc.i4.s -2
  IL_0008: bne.un.s IL_0022
  IL_000A: ldarg.0
  IL_000B: ldfld 0x040016B3  // <EnumerateTextFiles>d__5::<>l__initialThreadId
  IL_0010: call 0x0A0004E5  // System.Environment::get_CurrentManagedThreadId
  IL_0015: bne.un.s IL_0022
  IL_0017: ldarg.0
  IL_0018: ldc.i4.0
  IL_0019: stfld 0x040016B1  // <EnumerateTextFiles>d__5::<>1__state
  IL_001E: ldarg.0
  IL_001F: stloc.0
  IL_0020: br.s IL_0029
  IL_0022: ldc.i4.0
  IL_0023: newobj 0x06001A5A  // <EnumerateTextFiles>d__5::.ctor
  IL_0028: stloc.0
  IL_0029: ldloc.0
  IL_002A: ldarg.0
  IL_002B: ldfld 0x040016B5  // <EnumerateTextFiles>d__5::<>3__root
  IL_0030: stfld 0x040016B4  // <EnumerateTextFiles>d__5::root
  IL_0035: ldloc.0
  IL_0036: ret
.end

.method 0x06001A62 <EnumerateTextFiles>d__5::System.Collections.IEnumerable.GetEnumerator
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x06001A61  // <EnumerateTextFiles>d__5::System.Collections.Generic.IEnumerable<System.String>.GetEnumerator
  IL_0006: ret
.end
