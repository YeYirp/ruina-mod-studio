
.method 0x06000065 RuinaModStudio.StageReview.Roster::get_Root
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04000030  // RuinaModStudio.StageReview.Roster::project
  IL_0006: callvirt 0x0A00005E  // RuinaModStudio.Models.ModProject::get_RootPath
  IL_000B: ret
.end

.method 0x06000066 RuinaModStudio.StageReview.Roster::Stamp
.header 0x301b 1 0x1100002a
  IL_0000: ldarg.0
  IL_0001: call 0x0A000051  // System.IO.File::OpenRead
  IL_0006: stloc.0
  IL_0007: ldloc.0
  IL_0008: call 0x0A000194  // System.Security.Cryptography.SHA256::HashData
  IL_000D: call 0x0A00014D  // System.Convert::ToHexString
  IL_0012: stloc.1
  IL_0013: leave.s IL_001F
  IL_0015: ldloc.0
  IL_0016: brfalse.s IL_001E
  IL_0018: ldloc.0
  IL_0019: callvirt 0x0A000011  // System.IDisposable::Dispose
  IL_001E: endfinally
  IL_001F: ldloc.1
  IL_0020: ret
.eh.small 2 7 14 21 10 0
.end

.method 0x06000067 RuinaModStudio.StageReview.Roster::Id
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldstr 0x700005EB  // "ID"
  IL_0006: call 0x0A000058  // System.Xml.Linq.XName::op_Implicit
  IL_000B: callvirt 0x0A000059  // System.Xml.Linq.XElement::Attribute
  IL_0010: call 0x0A00005A  // System.Xml.Linq.XAttribute::op_Explicit
  IL_0015: dup
  IL_0016: brtrue.s IL_001E
  IL_0018: pop
  IL_0019: ldstr 0x7000015F  // ""
  IL_001E: callvirt 0x0A00005B  // System.String::Trim
  IL_0023: ret
.end

.method 0x06000068 RuinaModStudio.StageReview.Roster::Positive
.header 0x3013 2 0x11000026
  IL_0000: ldarg.0
  IL_0001: ldloca.s 0
  IL_0003: call 0x0A000136  // System.Int32::TryParse
  IL_0008: brfalse.s IL_001C
  IL_000A: ldloc.0
  IL_000B: ldc.i4.0
  IL_000C: ble.s IL_001C
  IL_000E: ldloca.s 0
  IL_0010: call 0x0A00018F  // System.Int32::ToString
  IL_0015: ldarg.0
  IL_0016: call 0x0A00004A  // System.String::op_Equality
  IL_001B: ret
  IL_001C: ldc.i4.0
  IL_001D: ret
.end

.method 0x06000069 RuinaModStudio.StageReview.Roster::One
.header 0x3013 5 0x1100002b
  IL_0000: newobj 0x060001B8  // <>c__DisplayClass19_0::.ctor
  IL_0005: stloc.0
  IL_0006: ldloc.0
  IL_0007: ldarg.2
  IL_0008: stfld 0x04000170  // <>c__DisplayClass19_0::id
  IL_000D: ldarg.0
  IL_000E: ldarg.1
  IL_000F: call 0x0A000058  // System.Xml.Linq.XName::op_Implicit
  IL_0014: callvirt 0x0A000060  // System.Xml.Linq.XContainer::Elements
  IL_0019: ldloc.0
  IL_001A: ldftn 0x060001B9  // <>c__DisplayClass19_0::<One>b__0
  IL_0020: newobj 0x0A000061  // ::.ctor
  IL_0025: call 0x2B000007  // System.Linq.Enumerable::Where
  IL_002A: call 0x2B000019  // System.Linq.Enumerable::ToArray
  IL_002F: dup
  IL_0030: ldlen
  IL_0031: conv.i4
  IL_0032: ldc.i4.1
  IL_0033: beq.s IL_0051
  IL_0035: ldarg.1
  IL_0036: ldstr 0x700018F0  // " "
  IL_003B: ldloc.0
  IL_003C: ldfld 0x04000170  // <>c__DisplayClass19_0::id
  IL_0041: ldstr 0x700018F4  // " 缺失或重复，请先整理项目。"
  IL_0046: call 0x0A0000D0  // System.String::Concat
  IL_004B: newobj 0x0A000195  // System.IO.InvalidDataException::.ctor
  IL_0050: throw
  IL_0051: ldc.i4.0
  IL_0052: ldelem.ref
  IL_0053: ret
.end

.method 0x0600006A RuinaModStudio.StageReview.Roster::Load
.header 0x301b 4 0x1100002c
  IL_0000: ldarg.0
  IL_0001: newobj 0x0A000052  // System.Xml.XmlReaderSettings::.ctor
  IL_0006: dup
  IL_0007: ldc.i4.0
  IL_0008: callvirt 0x0A000053  // System.Xml.XmlReaderSettings::set_DtdProcessing
  IL_000D: dup
  IL_000E: ldnull
  IL_000F: callvirt 0x0A000054  // System.Xml.XmlReaderSettings::set_XmlResolver
  IL_0014: dup
  IL_0015: ldc.i4 16000000
  IL_001A: conv.i8
  IL_001B: callvirt 0x0A000055  // System.Xml.XmlReaderSettings::set_MaxCharactersInDocument
  IL_0020: call 0x0A000196  // System.Xml.XmlReader::Create
  IL_0025: stloc.0
  IL_0026: ldloc.0
  IL_0027: call 0x0A000197  // System.Xml.Linq.XElement::Load
  IL_002C: stloc.1
  IL_002D: leave.s IL_0039
  IL_002F: ldloc.0
  IL_0030: brfalse.s IL_0038
  IL_0032: ldloc.0
  IL_0033: callvirt 0x0A000011  // System.IDisposable::Dispose
  IL_0038: endfinally
  IL_0039: ldloc.1
  IL_003A: ret
.eh.small 2 38 9 47 10 0
.end

.method 0x0600006B RuinaModStudio.StageReview.Roster::Fetch
.header 0x301b 4 0x1100002d
  IL_0000: ldarg.0
  IL_0001: call 0x06000065  // RuinaModStudio.StageReview.Roster::get_Root
  IL_0006: ldarg.1
  IL_0007: call 0x06000012  // RuinaModStudio.StageReview.Tools::Local
  IL_000C: dup
  IL_000D: brtrue.s IL_0021
  IL_000F: pop
  IL_0010: ldstr 0x70001912  // "请先在接待编辑中建立并保存 "
  IL_0015: ldarg.1
  IL_0016: call 0x0A000088  // System.String::Concat
  IL_001B: newobj 0x0A000195  // System.IO.InvalidDataException::.ctor
  IL_0020: throw
  IL_0021: stloc.0
  IL_0022: ldarg.0
  IL_0023: ldfld 0x04000032  // RuinaModStudio.StageReview.Roster::docs
  IL_0028: ldloc.0
  IL_0029: callvirt 0x0A000104  // ::ContainsKey
  IL_002E: brfalse.s IL_0041
  IL_0030: ldstr 0x70001930  // "清单路径重复 "
  IL_0035: ldarg.1
  IL_0036: call 0x0A000088  // System.String::Concat
  IL_003B: newobj 0x0A000195  // System.IO.InvalidDataException::.ctor
  IL_0040: throw
  IL_0041: ldarg.0
  IL_0042: ldfld 0x04000033  // RuinaModStudio.StageReview.Roster::stamps
  IL_0047: ldloc.0
  IL_0048: ldloc.0
  IL_0049: call 0x06000066  // RuinaModStudio.StageReview.Roster::Stamp
  IL_004E: callvirt 0x0A000198  // ::set_Item
  IL_0053: ldarg.0
  IL_0054: ldfld 0x04000032  // RuinaModStudio.StageReview.Roster::docs
  IL_0059: ldloc.0
  IL_005A: ldloc.0
  IL_005B: call 0x0600006A  // RuinaModStudio.StageReview.Roster::Load
  IL_0060: dup
  IL_0061: stloc.1
  IL_0062: callvirt 0x0A000199  // ::set_Item
  IL_0067: ldloc.1
  IL_0068: dup
  IL_0069: callvirt 0x0A00019A  // System.Xml.Linq.XElement::get_Name
  IL_006E: ldarg.2
  IL_006F: call 0x0A000058  // System.Xml.Linq.XName::op_Implicit
  IL_0074: call 0x0A00019B  // System.Xml.Linq.XName::op_Inequality
  IL_0079: brfalse.s IL_008C
  IL_007B: ldstr 0x70001940  // "请核对文件格式 "
  IL_0080: ldarg.1
  IL_0081: call 0x0A000088  // System.String::Concat
  IL_0086: newobj 0x0A000195  // System.IO.InvalidDataException::.ctor
  IL_008B: throw
  IL_008C: callvirt 0x0A00019C  // System.Xml.Linq.XContainer::Elements
  IL_0091: callvirt 0x0A000067  // ::GetEnumerator
  IL_0096: stloc.2
  IL_0097: br.s IL_00BF
  IL_0099: ldloc.2
  IL_009A: callvirt 0x0A000068  // ::get_Current
  IL_009F: stloc.3
  IL_00A0: ldloc.3
  IL_00A1: call 0x06000067  // RuinaModStudio.StageReview.Roster::Id
  IL_00A6: call 0x06000068  // RuinaModStudio.StageReview.Roster::Positive
  IL_00AB: brfalse.s IL_00BF
  IL_00AD: ldarg.0
  IL_00AE: ldfld 0x04000034  // RuinaModStudio.StageReview.Roster::occupied
  IL_00B3: ldloc.3
  IL_00B4: call 0x06000067  // RuinaModStudio.StageReview.Roster::Id
  IL_00B9: callvirt 0x0A000081  // ::Add
  IL_00BE: pop
  IL_00BF: ldloc.2
  IL_00C0: callvirt 0x0A000012  // System.Collections.IEnumerator::MoveNext
  IL_00C5: brtrue.s IL_0099
  IL_00C7: leave.s IL_00D3
  IL_00C9: ldloc.2
  IL_00CA: brfalse.s IL_00D2
  IL_00CC: ldloc.2
  IL_00CD: callvirt 0x0A000011  // System.IDisposable::Dispose
  IL_00D2: endfinally
  IL_00D3: ldloc.0
  IL_00D4: ret
.eh.small 2 151 50 201 10 0
.end

.method 0x0600006C RuinaModStudio.StageReview.Roster::.ctor
.header 0x301b 6 0x1100002e
  IL_0000: ldarg.0
  IL_0001: newobj 0x0A00019D  // ::.ctor
  IL_0006: stfld 0x0400002D  // RuinaModStudio.StageReview.Roster::Guests
  IL_000B: ldarg.0
  IL_000C: newobj 0x0A0000A8  // ::.ctor
  IL_0011: stfld 0x0400002E  // RuinaModStudio.StageReview.Roster::Sources
  IL_0016: ldarg.0
  IL_0017: newobj 0x0A0000A8  // ::.ctor
  IL_001C: dup
  IL_001D: ldstr 0x70000267  // "START_BATTLE"
  IL_0022: callvirt 0x0A0000CF  // ::Add
  IL_0027: dup
  IL_0028: ldstr 0x70000287  // "COLLEAGUE_DEATH"
  IL_002D: callvirt 0x0A0000CF  // ::Add
  IL_0032: dup
  IL_0033: ldstr 0x700002B1  // "BATTLE_VICTORY"
  IL_0038: callvirt 0x0A0000CF  // ::Add
  IL_003D: dup
  IL_003E: ldstr 0x70001952  // "DEATH"
  IL_0043: callvirt 0x0A0000CF  // ::Add
  IL_0048: dup
  IL_0049: ldstr 0x7000195E  // "KILLS_OPPONENT"
  IL_004E: callvirt 0x0A0000CF  // ::Add
  IL_0053: stfld 0x0400002F  // RuinaModStudio.StageReview.Roster::Events
  IL_0058: ldarg.0
  IL_0059: call 0x0A000096  // System.StringComparer::get_OrdinalIgnoreCase
  IL_005E: newobj 0x0A00019E  // ::.ctor
  IL_0063: stfld 0x04000032  // RuinaModStudio.StageReview.Roster::docs
  IL_0068: ldarg.0
  IL_0069: call 0x0A000096  // System.StringComparer::get_OrdinalIgnoreCase
  IL_006E: newobj 0x0A00019F  // ::.ctor
  IL_0073: stfld 0x04000033  // RuinaModStudio.StageReview.Roster::stamps
  IL_0078: ldarg.0
  IL_0079: call 0x0A0001A0  // System.StringComparer::get_Ordinal
  IL_007E: newobj 0x0A0001A1  // ::.ctor
  IL_0083: stfld 0x04000034  // RuinaModStudio.StageReview.Roster::occupied
  IL_0088: ldarg.0
  IL_0089: newobj 0x0A0000A8  // ::.ctor
  IL_008E: stfld 0x04000035  // RuinaModStudio.StageReview.Roster::speech
  IL_0093: ldarg.0
  IL_0094: call 0x0A00001A  // System.Object::.ctor
  IL_0099: ldarg.0
  IL_009A: ldarg.1
  IL_009B: stfld 0x04000031  // RuinaModStudio.StageReview.Roster::service
  IL_00A0: ldarg.0
  IL_00A1: ldarg.2
  IL_00A2: stfld 0x04000030  // RuinaModStudio.StageReview.Roster::project
  IL_00A7: ldloca.s 0
  IL_00A9: ldarg.0
  IL_00AA: ldfld 0x04000032  // RuinaModStudio.StageReview.Roster::docs
  IL_00AF: ldarg.0
  IL_00B0: ldstr 0x70000161  // "StageModInfo.xml"
  IL_00B5: ldstr 0x7000197C  // "NormalInvitation"
  IL_00BA: call 0x0600006B  // RuinaModStudio.StageReview.Roster::Fetch
  IL_00BF: callvirt 0x0A0001A2  // ::get_Item
  IL_00C4: ldstr 0x70000183  // "InvitationFile"
  IL_00C9: call 0x0A000058  // System.Xml.Linq.XName::op_Implicit
  IL_00CE: callvirt 0x0A00005F  // System.Xml.Linq.XContainer::Element
  IL_00D3: stfld 0x04000171  // <>c__DisplayClass22_0::m
  IL_00D8: ldarg.0
  IL_00D9: ldarg.0
  IL_00DA: ldstr 0x700001C9  // "EnemyUnit"
  IL_00DF: ldstr 0x700001DD  // "EnemyUnitInfo.xml"
  IL_00E4: ldstr 0x7000199E  // "EnemyUnitClassRoot"
  IL_00E9: ldloca.s 0
  IL_00EB: call 0x06000071  // RuinaModStudio.StageReview.Roster::<.ctor>g__Get|22_0
  IL_00F0: stfld 0x04000036  // RuinaModStudio.StageReview.Roster::units
  IL_00F5: ldarg.0
  IL_00F6: ldarg.0
  IL_00F7: ldstr 0x700019C4  // "EquipPage_Enemy"
  IL_00FC: ldstr 0x700019E4  // "EquipPage_Enemy.xml"
  IL_0101: ldstr 0x70001A0C  // "BookXmlRoot"
  IL_0106: ldloca.s 0
  IL_0108: call 0x06000071  // RuinaModStudio.StageReview.Roster::<.ctor>g__Get|22_0
  IL_010D: stfld 0x04000037  // RuinaModStudio.StageReview.Roster::books
  IL_0112: ldarg.0
  IL_0113: ldarg.0
  IL_0114: ldstr 0x70001A24  // "Deck"
  IL_0119: ldstr 0x70001A2E  // "Deck_Enemy.xml"
  IL_011E: ldstr 0x70001A4C  // "DeckXmlRoot"
  IL_0123: ldloca.s 0
  IL_0125: call 0x06000071  // RuinaModStudio.StageReview.Roster::<.ctor>g__Get|22_0
  IL_012A: stfld 0x04000038  // RuinaModStudio.StageReview.Roster::decks
  IL_012F: ldarg.0
  IL_0130: ldfld 0x04000035  // RuinaModStudio.StageReview.Roster::speech
  IL_0135: ldarg.0
  IL_0136: ldstr 0x70000201  // "Dialog"
  IL_013B: ldstr 0x7000020F  // "Combat_Dialog.xml"
  IL_0140: ldstr 0x70001A64  // "BattleDialogRoot"
  IL_0145: ldloca.s 0
  IL_0147: call 0x06000071  // RuinaModStudio.StageReview.Roster::<.ctor>g__Get|22_0
  IL_014C: callvirt 0x0A0000CF  // ::Add
  IL_0151: ldloc.0
  IL_0152: ldfld 0x04000171  // <>c__DisplayClass22_0::m
  IL_0157: dup
  IL_0158: brtrue.s IL_015E
  IL_015A: pop
  IL_015B: ldnull
  IL_015C: br.s IL_0194
  IL_015E: ldstr 0x70001A86  // "EquipPage_Librarian"
  IL_0163: call 0x0A000058  // System.Xml.Linq.XName::op_Implicit
  IL_0168: call 0x0A00005F  // System.Xml.Linq.XContainer::Element
  IL_016D: dup
  IL_016E: brtrue.s IL_0174
  IL_0170: pop
  IL_0171: ldnull
  IL_0172: br.s IL_0194
  IL_0174: ldstr 0x70000E4F  // "Exist"
  IL_0179: call 0x0A000058  // System.Xml.Linq.XName::op_Implicit
  IL_017E: call 0x0A000059  // System.Xml.Linq.XElement::Attribute
  IL_0183: dup
  IL_0184: brtrue.s IL_018A
  IL_0186: pop
  IL_0187: ldnull
  IL_0188: br.s IL_0194
  IL_018A: call 0x0A00018A  // System.Xml.Linq.XAttribute::get_Value
  IL_018F: callvirt 0x0A000176  // System.String::ToLowerInvariant
  IL_0194: ldstr 0x700006A7  // "true"
  IL_0199: call 0x0A00004A  // System.String::op_Equality
  IL_019E: brfalse.s IL_01B8
  IL_01A0: ldarg.0
  IL_01A1: ldstr 0x70001A86  // "EquipPage_Librarian"
  IL_01A6: ldstr 0x70001AAE  // "EquipPage_Librarian.xml"
  IL_01AB: ldstr 0x70001A0C  // "BookXmlRoot"
  IL_01B0: ldloca.s 0
  IL_01B2: call 0x06000071  // RuinaModStudio.StageReview.Roster::<.ctor>g__Get|22_0
  IL_01B7: pop
  IL_01B8: ldarg.0
  IL_01B9: call 0x06000065  // RuinaModStudio.StageReview.Roster::get_Root
  IL_01BE: ldstr 0x70001ADE  // "LocalizeManager"
  IL_01C3: call 0x0A00004D  // System.IO.Path::Combine
  IL_01C8: stloc.1
  IL_01C9: ldloc.1
  IL_01CA: call 0x0A00004F  // System.IO.Directory::Exists
  IL_01CF: brfalse IL_03B7
  IL_01D4: ldloc.1
  IL_01D5: call 0x0A000050  // System.IO.File::GetAttributes
  IL_01DA: box 0x0100007B  // System.IO.FileAttributes
  IL_01DF: ldc.i4 1024
  IL_01E4: box 0x0100007B  // System.IO.FileAttributes
  IL_01E9: call 0x0A000180  // System.Enum::HasFlag
  IL_01EE: brtrue IL_03B7
  IL_01F3: ldloc.1
  IL_01F4: call 0x0A0001A3  // System.IO.Directory::EnumerateDirectories
  IL_01F9: callvirt 0x0A000016  // ::GetEnumerator
  IL_01FE: stloc.2
  IL_01FF: br IL_03A0
  IL_0204: ldloc.2
  IL_0205: callvirt 0x0A000013  // ::get_Current
  IL_020A: stloc.3
  IL_020B: ldloc.3
  IL_020C: ldstr 0x70001AFE  // "BattleDialogues"
  IL_0211: call 0x0A00004D  // System.IO.Path::Combine
  IL_0216: stloc.s 4
  IL_0218: ldloc.3
  IL_0219: call 0x0A000050  // System.IO.File::GetAttributes
  IL_021E: box 0x0100007B  // System.IO.FileAttributes
  IL_0223: ldc.i4 1024
  IL_0228: box 0x0100007B  // System.IO.FileAttributes
  IL_022D: call 0x0A000180  // System.Enum::HasFlag
  IL_0232: brtrue IL_03A0
  IL_0237: ldloc.s 4
  IL_0239: call 0x0A00004F  // System.IO.Directory::Exists
  IL_023E: brfalse IL_03A0
  IL_0243: ldloc.s 4
  IL_0245: call 0x0A000050  // System.IO.File::GetAttributes
  IL_024A: box 0x0100007B  // System.IO.FileAttributes
  IL_024F: ldc.i4 1024
  IL_0254: box 0x0100007B  // System.IO.FileAttributes
  IL_0259: call 0x0A000180  // System.Enum::HasFlag
  IL_025E: brtrue IL_03A0
  IL_0263: ldloc.s 4
  IL_0265: call 0x0A0001A4  // System.IO.Directory::EnumerateFiles
  IL_026A: ldsfld 0x04000165  // <>c::<>9__22_1
  IL_026F: dup
  IL_0270: brtrue.s IL_0289
  IL_0272: pop
  IL_0273: ldsfld 0x04000164  // <>c::<>9
  IL_0278: ldftn 0x060001AD  // <>c::<.ctor>b__22_1
  IL_027E: newobj 0x0A00006A  // ::.ctor
  IL_0283: dup
  IL_0284: stsfld 0x04000165  // <>c::<>9__22_1
  IL_0289: call 0x2B00000B  // System.Linq.Enumerable::Where
  IL_028E: callvirt 0x0A000016  // ::GetEnumerator
  IL_0293: stloc.s 5
  IL_0295: br IL_0386
  IL_029A: ldloc.s 5
  IL_029C: callvirt 0x0A000013  // ::get_Current
  IL_02A1: stloc.s 6
  IL_02A3: ldloc.3
  IL_02A4: call 0x0A0000CE  // System.IO.Path::GetFileName
  IL_02A9: ldstr 0x70001B1E  // "cn"
  IL_02AE: ldc.i4.5
  IL_02AF: callvirt 0x0A0001A5  // System.String::Equals
  IL_02B4: brfalse.s IL_02F7
  IL_02B6: ldarg.0
  IL_02B7: ldfld 0x04000035  // RuinaModStudio.StageReview.Roster::speech
  IL_02BC: callvirt 0x0A000120  // ::get_Count
  IL_02C1: ldc.i4.1
  IL_02C2: ble.s IL_02CF
  IL_02C4: ldstr 0x70001B24  // "存在多份中文台词文件，请先合并或手工编辑。"
  IL_02C9: newobj 0x0A000195  // System.IO.InvalidDataException::.ctor
  IL_02CE: throw
  IL_02CF: ldarg.0
  IL_02D0: ldfld 0x04000035  // RuinaModStudio.StageReview.Roster::speech
  IL_02D5: ldarg.0
  IL_02D6: ldarg.0
  IL_02D7: call 0x06000065  // RuinaModStudio.StageReview.Roster::get_Root
  IL_02DC: ldloc.s 6
  IL_02DE: call 0x0A0001A6  // System.IO.Path::GetRelativePath
  IL_02E3: ldstr 0x70001A64  // "BattleDialogRoot"
  IL_02E8: call 0x0600006B  // RuinaModStudio.StageReview.Roster::Fetch
  IL_02ED: callvirt 0x0A0000CF  // ::Add
  IL_02F2: br IL_0386
  IL_02F7: ldarg.0
  IL_02F8: call 0x06000065  // RuinaModStudio.StageReview.Roster::get_Root
  IL_02FD: ldarg.0
  IL_02FE: call 0x06000065  // RuinaModStudio.StageReview.Roster::get_Root
  IL_0303: ldloc.s 6
  IL_0305: call 0x0A0001A6  // System.IO.Path::GetRelativePath
  IL_030A: call 0x06000012  // RuinaModStudio.StageReview.Tools::Local
  IL_030F: dup
  IL_0310: brtrue.s IL_031E
  IL_0312: pop
  IL_0313: ldstr 0x70001B50  // "请检查台词目录中的链接。"
  IL_0318: newobj 0x0A000195  // System.IO.InvalidDataException::.ctor
  IL_031D: throw
  IL_031E: stloc.s 7
  IL_0320: ldarg.0
  IL_0321: ldfld 0x04000033  // RuinaModStudio.StageReview.Roster::stamps
  IL_0326: ldloc.s 7
  IL_0328: ldloc.s 7
  IL_032A: call 0x06000066  // RuinaModStudio.StageReview.Roster::Stamp
  IL_032F: callvirt 0x0A000198  // ::set_Item
  IL_0334: ldloc.s 7
  IL_0336: call 0x0600006A  // RuinaModStudio.StageReview.Roster::Load
  IL_033B: ldstr 0x7000023F  // "Character"
  IL_0340: call 0x0A000058  // System.Xml.Linq.XName::op_Implicit
  IL_0345: callvirt 0x0A000060  // System.Xml.Linq.XContainer::Elements
  IL_034A: callvirt 0x0A000067  // ::GetEnumerator
  IL_034F: stloc.s 8
  IL_0351: br.s IL_036F
  IL_0353: ldloc.s 8
  IL_0355: callvirt 0x0A000068  // ::get_Current
  IL_035A: stloc.s 9
  IL_035C: ldarg.0
  IL_035D: ldfld 0x04000034  // RuinaModStudio.StageReview.Roster::occupied
  IL_0362: ldloc.s 9
  IL_0364: call 0x06000067  // RuinaModStudio.StageReview.Roster::Id
  IL_0369: callvirt 0x0A000081  // ::Add
  IL_036E: pop
  IL_036F: ldloc.s 8
  IL_0371: callvirt 0x0A000012  // System.Collections.IEnumerator::MoveNext
  IL_0376: brtrue.s IL_0353
  IL_0378: leave.s IL_0386
  IL_037A: ldloc.s 8
  IL_037C: brfalse.s IL_0385
  IL_037E: ldloc.s 8
  IL_0380: callvirt 0x0A000011  // System.IDisposable::Dispose
  IL_0385: endfinally
  IL_0386: ldloc.s 5
  IL_0388: callvirt 0x0A000012  // System.Collections.IEnumerator::MoveNext
  IL_038D: brtrue IL_029A
  IL_0392: leave.s IL_03A0
  IL_0394: ldloc.s 5
  IL_0396: brfalse.s IL_039F
  IL_0398: ldloc.s 5
  IL_039A: callvirt 0x0A000011  // System.IDisposable::Dispose
  IL_039F: endfinally
  IL_03A0: ldloc.2
  IL_03A1: callvirt 0x0A000012  // System.Collections.IEnumerator::MoveNext
  IL_03A6: brtrue IL_0204
  IL_03AB: leave.s IL_03B7
  IL_03AD: ldloc.2
  IL_03AE: brfalse.s IL_03B6
  IL_03B0: ldloc.2
  IL_03B1: callvirt 0x0A000011  // System.IDisposable::Dispose
  IL_03B6: endfinally
  IL_03B7: ldarg.0
  IL_03B8: ldfld 0x04000032  // RuinaModStudio.StageReview.Roster::docs
  IL_03BD: ldarg.0
  IL_03BE: ldfld 0x04000036  // RuinaModStudio.StageReview.Roster::units
  IL_03C3: callvirt 0x0A0001A2  // ::get_Item
  IL_03C8: ldstr 0x70000233  // "Enemy"
  IL_03CD: call 0x0A000058  // System.Xml.Linq.XName::op_Implicit
  IL_03D2: callvirt 0x0A000060  // System.Xml.Linq.XContainer::Elements
  IL_03D7: callvirt 0x0A000067  // ::GetEnumerator
  IL_03DC: stloc.s 8
  IL_03DE: br IL_04AB
  IL_03E3: ldloc.s 8
  IL_03E5: callvirt 0x0A000068  // ::get_Current
  IL_03EA: stloc.s 10
  IL_03EC: ldloc.s 10
  IL_03EE: ldstr 0x70001B6A  // "BookId"
  IL_03F3: call 0x0A000058  // System.Xml.Linq.XName::op_Implicit
  IL_03F8: callvirt 0x0A000060  // System.Xml.Linq.XContainer::Elements
  IL_03FD: call 0x2B000019  // System.Linq.Enumerable::ToArray
  IL_0402: stloc.s 11
  IL_0404: ldloc.s 11
  IL_0406: ldlen
  IL_0407: conv.i4
  IL_0408: ldc.i4.1
  IL_0409: bne.un IL_04AB
  IL_040E: ldloc.s 11
  IL_0410: ldc.i4.0
  IL_0411: ldelem.ref
  IL_0412: callvirt 0x0A0001A7  // System.Xml.Linq.XElement::Attributes
  IL_0417: ldsfld 0x04000166  // <>c::<>9__22_2
  IL_041C: dup
  IL_041D: brtrue.s IL_0436
  IL_041F: pop
  IL_0420: ldsfld 0x04000164  // <>c::<>9
  IL_0425: ldftn 0x060001AE  // <>c::<.ctor>b__22_2
  IL_042B: newobj 0x0A0001A8  // ::.ctor
  IL_0430: dup
  IL_0431: stsfld 0x04000166  // <>c::<>9__22_2
  IL_0436: call 0x2B00003E  // System.Linq.Enumerable::Any
  IL_043B: brtrue.s IL_04AB
  IL_043D: ldloc.s 10
  IL_043F: call 0x06000067  // RuinaModStudio.StageReview.Roster::Id
  IL_0444: call 0x06000068  // RuinaModStudio.StageReview.Roster::Positive
  IL_0449: brfalse.s IL_04AB
  IL_044B: ldloc.s 11
  IL_044D: ldc.i4.0
  IL_044E: ldelem.ref
  IL_044F: callvirt 0x0A0000F5  // System.Xml.Linq.XElement::get_Value
  IL_0454: callvirt 0x0A00005B  // System.String::Trim
  IL_0459: call 0x06000068  // RuinaModStudio.StageReview.Roster::Positive
  IL_045E: brfalse.s IL_04AB
  IL_0460: ldarg.0
  IL_0461: ldfld 0x0400002D  // RuinaModStudio.StageReview.Roster::Guests
  IL_0466: ldloc.s 10
  IL_0468: call 0x06000067  // RuinaModStudio.StageReview.Roster::Id
  IL_046D: ldloc.s 11
  IL_046F: ldc.i4.0
  IL_0470: ldelem.ref
  IL_0471: callvirt 0x0A0000F5  // System.Xml.Linq.XElement::get_Value
  IL_0476: callvirt 0x0A00005B  // System.String::Trim
  IL_047B: ldloc.s 10
  IL_047D: ldstr 0x70000661  // "Name"
  IL_0482: call 0x0A000058  // System.Xml.Linq.XName::op_Implicit
  IL_0487: callvirt 0x0A00005F  // System.Xml.Linq.XContainer::Element
  IL_048C: dup
  IL_048D: brtrue.s IL_0493
  IL_048F: pop
  IL_0490: ldnull
  IL_0491: br.s IL_0498
  IL_0493: call 0x0A0000F5  // System.Xml.Linq.XElement::get_Value
  IL_0498: dup
  IL_0499: brtrue.s IL_04A1
  IL_049B: pop
  IL_049C: ldstr 0x7000015F  // ""
  IL_04A1: newobj 0x06000183  // Choice::.ctor
  IL_04A6: callvirt 0x0A0001A9  // ::Add
  IL_04AB: ldloc.s 8
  IL_04AD: callvirt 0x0A000012  // System.Collections.IEnumerator::MoveNext
  IL_04B2: brtrue IL_03E3
  IL_04B7: leave.s IL_04C5
  IL_04B9: ldloc.s 8
  IL_04BB: brfalse.s IL_04C4
  IL_04BD: ldloc.s 8
  IL_04BF: callvirt 0x0A000011  // System.IDisposable::Dispose
  IL_04C4: endfinally
  IL_04C5: ldarg.0
  IL_04C6: ldfld 0x04000032  // RuinaModStudio.StageReview.Roster::docs
  IL_04CB: ldarg.0
  IL_04CC: ldfld 0x04000037  // RuinaModStudio.StageReview.Roster::books
  IL_04D1: callvirt 0x0A0001A2  // ::get_Item
  IL_04D6: ldstr 0x70001B78  // "Book"
  IL_04DB: call 0x0A000058  // System.Xml.Linq.XName::op_Implicit
  IL_04E0: callvirt 0x0A000060  // System.Xml.Linq.XContainer::Elements
  IL_04E5: callvirt 0x0A000067  // ::GetEnumerator
  IL_04EA: stloc.s 8
  IL_04EC: br.s IL_0561
  IL_04EE: newobj 0x060001BA  // <>c__DisplayClass22_1::.ctor
  IL_04F3: stloc.s 12
  IL_04F5: ldloc.s 12
  IL_04F7: ldloc.s 8
  IL_04F9: callvirt 0x0A000068  // ::get_Current
  IL_04FE: stfld 0x04000172  // <>c__DisplayClass22_1::b
  IL_0503: ldloc.s 12
  IL_0505: ldfld 0x04000172  // <>c__DisplayClass22_1::b
  IL_050A: call 0x06000067  // RuinaModStudio.StageReview.Roster::Id
  IL_050F: call 0x06000068  // RuinaModStudio.StageReview.Roster::Positive
  IL_0514: brfalse.s IL_0561
  IL_0516: ldarg.0
  IL_0517: ldfld 0x04000032  // RuinaModStudio.StageReview.Roster::docs
  IL_051C: ldarg.0
  IL_051D: ldfld 0x04000038  // RuinaModStudio.StageReview.Roster::decks
  IL_0522: callvirt 0x0A0001A2  // ::get_Item
  IL_0527: ldstr 0x70001A24  // "Deck"
  IL_052C: call 0x0A000058  // System.Xml.Linq.XName::op_Implicit
  IL_0531: callvirt 0x0A000060  // System.Xml.Linq.XContainer::Elements
  IL_0536: ldloc.s 12
  IL_0538: ldftn 0x060001BB  // <>c__DisplayClass22_1::<.ctor>b__3
  IL_053E: newobj 0x0A000061  // ::.ctor
  IL_0543: call 0x2B00003F  // System.Linq.Enumerable::Any
  IL_0548: brfalse.s IL_0561
  IL_054A: ldarg.0
  IL_054B: ldfld 0x0400002E  // RuinaModStudio.StageReview.Roster::Sources
  IL_0550: ldloc.s 12
  IL_0552: ldfld 0x04000172  // <>c__DisplayClass22_1::b
  IL_0557: call 0x06000067  // RuinaModStudio.StageReview.Roster::Id
  IL_055C: callvirt 0x0A0000CF  // ::Add
  IL_0561: ldloc.s 8
  IL_0563: callvirt 0x0A000012  // System.Collections.IEnumerator::MoveNext
  IL_0568: brtrue.s IL_04EE
  IL_056A: leave.s IL_0578
  IL_056C: ldloc.s 8
  IL_056E: brfalse.s IL_0577
  IL_0570: ldloc.s 8
  IL_0572: callvirt 0x0A000011  // System.IDisposable::Dispose
  IL_0577: endfinally
  IL_0578: ldarg.0
  IL_0579: ldfld 0x04000032  // RuinaModStudio.StageReview.Roster::docs
  IL_057E: ldarg.0
  IL_057F: ldfld 0x04000035  // RuinaModStudio.StageReview.Roster::speech
  IL_0584: ldc.i4.0
  IL_0585: callvirt 0x0A0001AA  // ::get_Item
  IL_058A: callvirt 0x0A0001A2  // ::get_Item
  IL_058F: ldstr 0x70001B82  // "Type"
  IL_0594: call 0x0A000058  // System.Xml.Linq.XName::op_Implicit
  IL_0599: callvirt 0x0A0000AB  // System.Xml.Linq.XContainer::Descendants
  IL_059E: callvirt 0x0A000067  // ::GetEnumerator
  IL_05A3: stloc.s 8
  IL_05A5: br.s IL_05E9
  IL_05A7: ldloc.s 8
  IL_05A9: callvirt 0x0A000068  // ::get_Current
  IL_05AE: stloc.s 13
  IL_05B0: ldarg.0
  IL_05B1: ldfld 0x0400002F  // RuinaModStudio.StageReview.Roster::Events
  IL_05B6: ldloc.s 13
  IL_05B8: call 0x06000067  // RuinaModStudio.StageReview.Roster::Id
  IL_05BD: callvirt 0x0A0001AB  // ::Contains
  IL_05C2: brtrue.s IL_05E9
  IL_05C4: ldloc.s 13
  IL_05C6: call 0x06000067  // RuinaModStudio.StageReview.Roster::Id
  IL_05CB: ldstr 0x7000015F  // ""
  IL_05D0: call 0x0A00004C  // System.String::op_Inequality
  IL_05D5: brfalse.s IL_05E9
  IL_05D7: ldarg.0
  IL_05D8: ldfld 0x0400002F  // RuinaModStudio.StageReview.Roster::Events
  IL_05DD: ldloc.s 13
  IL_05DF: call 0x06000067  // RuinaModStudio.StageReview.Roster::Id
  IL_05E4: callvirt 0x0A0000CF  // ::Add
  IL_05E9: ldloc.s 8
  IL_05EB: callvirt 0x0A000012  // System.Collections.IEnumerator::MoveNext
  IL_05F0: brtrue.s IL_05A7
  IL_05F2: leave.s IL_0600
  IL_05F4: ldloc.s 8
  IL_05F6: brfalse.s IL_05FF
  IL_05F8: ldloc.s 8
  IL_05FA: callvirt 0x0A000011  // System.IDisposable::Dispose
  IL_05FF: endfinally
  IL_0600: ldarg.0
  IL_0601: ldfld 0x0400002D  // RuinaModStudio.StageReview.Roster::Guests
  IL_0606: callvirt 0x0A0001AC  // ::get_Count
  IL_060B: brfalse.s IL_061A
  IL_060D: ldarg.0
  IL_060E: ldfld 0x0400002E  // RuinaModStudio.StageReview.Roster::Sources
  IL_0613: callvirt 0x0A000120  // ::get_Count
  IL_0618: brtrue.s IL_0625
  IL_061A: ldstr 0x70001B8C  // "需要本包的单核心来宾，以及同编号的敌方核心和牌组。"
  IL_061F: newobj 0x0A000195  // System.IO.InvalidDataException::.ctor
  IL_0624: throw
  IL_0625: ret
.eh.fat 2 849 41 890 12 0
.eh.fat 2 661 255 916 12 0
.eh.fat 2 511 430 941 10 0
.eh.fat 2 990 219 1209 12 0
.eh.fat 2 1260 128 1388 12 0
.eh.fat 2 1445 79 1524 12 0
.end

.method 0x0600006D RuinaModStudio.StageReview.Roster::Suggest
.header 0x3013 4 0x1100002f
  IL_0000: newobj 0x060001BC  // <>c__DisplayClass23_0::.ctor
  IL_0005: stloc.0
  IL_0006: ldloc.0
  IL_0007: ldarg.0
  IL_0008: stfld 0x04000174  // <>c__DisplayClass23_0::<>4__this
  IL_000D: ldloc.0
  IL_000E: ldarg.0
  IL_000F: ldfld 0x04000034  // RuinaModStudio.StageReview.Roster::occupied
  IL_0014: ldsfld 0x04000167  // <>c::<>9__23_0
  IL_0019: dup
  IL_001A: brtrue.s IL_0033
  IL_001C: pop
  IL_001D: ldsfld 0x04000164  // <>c::<>9
  IL_0022: ldftn 0x060001AF  // <>c::<Suggest>b__23_0
  IL_0028: newobj 0x0A0001AD  // ::.ctor
  IL_002D: dup
  IL_002E: stsfld 0x04000167  // <>c::<>9__23_0
  IL_0033: call 0x2B000040  // System.Linq.Enumerable::Select
  IL_0038: ldc.i4.0
  IL_0039: call 0x2B000041  // System.Linq.Enumerable::DefaultIfEmpty
  IL_003E: ldsfld 0x04000168  // <>c::<>9__23_1
  IL_0043: dup
  IL_0044: brtrue.s IL_005D
  IL_0046: pop
  IL_0047: ldsfld 0x04000164  // <>c::<>9
  IL_004C: ldftn 0x060001B0  // <>c::<Suggest>b__23_1
  IL_0052: newobj 0x0A0001AF  // ::.ctor
  IL_0057: dup
  IL_0058: stsfld 0x04000168  // <>c::<>9__23_1
  IL_005D: call 0x2B000042  // System.Linq.Enumerable::Where
  IL_0062: call 0x0A0001B0  // System.Linq.Enumerable::Max
  IL_0067: ldc.i4.1
  IL_0068: add
  IL_0069: stfld 0x04000173  // <>c__DisplayClass23_0::n
  IL_006E: ldarg.0
  IL_006F: ldfld 0x0400002D  // RuinaModStudio.StageReview.Roster::Guests
  IL_0074: ldloc.0
  IL_0075: ldftn 0x060001BD  // <>c__DisplayClass23_0::<Suggest>b__2
  IL_007B: newobj 0x0A0001B1  // ::.ctor
  IL_0080: call 0x2B000043  // System.Linq.Enumerable::Select
  IL_0085: call 0x2B00001C  // System.Linq.Enumerable::ToArray
  IL_008A: ret
.end

.method 0x0600006E RuinaModStudio.StageReview.Roster::Describe
.header 0x3013 7 0x11000030
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04000032  // RuinaModStudio.StageReview.Roster::docs
  IL_0006: ldarg.0
  IL_0007: ldfld 0x04000037  // RuinaModStudio.StageReview.Roster::books
  IL_000C: callvirt 0x0A0001A2  // ::get_Item
  IL_0011: ldstr 0x70001B78  // "Book"
  IL_0016: ldarg.1
  IL_0017: call 0x06000069  // RuinaModStudio.StageReview.Roster::One
  IL_001C: stloc.0
  IL_001D: ldloc.0
  IL_001E: ldstr 0x70001BC0  // "EquipEffect"
  IL_0023: call 0x0A000058  // System.Xml.Linq.XName::op_Implicit
  IL_0028: callvirt 0x0A00005F  // System.Xml.Linq.XContainer::Element
  IL_002D: stloc.1
  IL_002E: ldloca.s 2
  IL_0030: ldc.i4.s 24
  IL_0032: ldc.i4.3
  IL_0033: call 0x0A00007C  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::.ctor
  IL_0038: ldloca.s 2
  IL_003A: ldstr 0x70001BD8  // "外观 "
  IL_003F: call 0x0A00007D  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_0044: ldloca.s 2
  IL_0046: ldloc.0
  IL_0047: ldstr 0x7000103B  // "CharacterSkin"
  IL_004C: call 0x0A000058  // System.Xml.Linq.XName::op_Implicit
  IL_0051: callvirt 0x0A00005F  // System.Xml.Linq.XContainer::Element
  IL_0056: dup
  IL_0057: brtrue.s IL_005D
  IL_0059: pop
  IL_005A: ldnull
  IL_005B: br.s IL_0062
  IL_005D: call 0x0A0000F5  // System.Xml.Linq.XElement::get_Value
  IL_0062: call 0x0A00007E  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_0067: ldloca.s 2
  IL_0069: ldstr 0x70001BE0  // "     体力 "
  IL_006E: call 0x0A00007D  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_0073: ldloca.s 2
  IL_0075: ldloc.1
  IL_0076: brtrue.s IL_007B
  IL_0078: ldnull
  IL_0079: br.s IL_0097
  IL_007B: ldloc.1
  IL_007C: ldstr 0x70001BF2  // "HP"
  IL_0081: call 0x0A000058  // System.Xml.Linq.XName::op_Implicit
  IL_0086: call 0x0A00005F  // System.Xml.Linq.XContainer::Element
  IL_008B: dup
  IL_008C: brtrue.s IL_0092
  IL_008E: pop
  IL_008F: ldnull
  IL_0090: br.s IL_0097
  IL_0092: call 0x0A0000F5  // System.Xml.Linq.XElement::get_Value
  IL_0097: call 0x0A00007E  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_009C: ldloca.s 2
  IL_009E: ldstr 0x70001BF8  // "     混乱 "
  IL_00A3: call 0x0A00007D  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_00A8: ldloca.s 2
  IL_00AA: ldloc.1
  IL_00AB: brtrue.s IL_00B0
  IL_00AD: ldnull
  IL_00AE: br.s IL_00CC
  IL_00B0: ldloc.1
  IL_00B1: ldstr 0x70001C0A  // "Break"
  IL_00B6: call 0x0A000058  // System.Xml.Linq.XName::op_Implicit
  IL_00BB: call 0x0A00005F  // System.Xml.Linq.XContainer::Element
  IL_00C0: dup
  IL_00C1: brtrue.s IL_00C7
  IL_00C3: pop
  IL_00C4: ldnull
  IL_00C5: br.s IL_00CC
  IL_00C7: call 0x0A0000F5  // System.Xml.Linq.XElement::get_Value
  IL_00CC: call 0x0A00007E  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_00D1: ldloca.s 2
  IL_00D3: ldstr 0x70001C16  // "\n被动  "
  IL_00D8: call 0x0A00007D  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_00DD: ldloca.s 2
  IL_00DF: call 0x0A000080  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::ToStringAndClear
  IL_00E4: ldstr 0x70001C22  // " · "
  IL_00E9: ldloc.1
  IL_00EA: brtrue.s IL_00EF
  IL_00EC: ldnull
  IL_00ED: br.s IL_0123
  IL_00EF: ldloc.1
  IL_00F0: ldstr 0x70001C2A  // "Passive"
  IL_00F5: call 0x0A000058  // System.Xml.Linq.XName::op_Implicit
  IL_00FA: call 0x0A000060  // System.Xml.Linq.XContainer::Elements
  IL_00FF: ldsfld 0x04000169  // <>c::<>9__24_0
  IL_0104: dup
  IL_0105: brtrue.s IL_011E
  IL_0107: pop
  IL_0108: ldsfld 0x04000164  // <>c::<>9
  IL_010D: ldftn 0x060001B1  // <>c::<Describe>b__24_0
  IL_0113: newobj 0x0A000063  // ::.ctor
  IL_0118: dup
  IL_0119: stsfld 0x04000169  // <>c::<>9__24_0
  IL_011E: call 0x2B00000A  // System.Linq.Enumerable::Select
  IL_0123: dup
  IL_0124: brtrue.s IL_012C
  IL_0126: pop
  IL_0127: call 0x2B00002F  // System.Array::Empty
  IL_012C: call 0x0A00007A  // System.String::Join
  IL_0131: ldstr 0x70001C3A  // "\n牌序  "
  IL_0136: ldstr 0x70001415  // "  "
  IL_013B: ldarg.0
  IL_013C: ldfld 0x04000032  // RuinaModStudio.StageReview.Roster::docs
  IL_0141: ldarg.0
  IL_0142: ldfld 0x04000038  // RuinaModStudio.StageReview.Roster::decks
  IL_0147: callvirt 0x0A0001A2  // ::get_Item
  IL_014C: ldstr 0x70001A24  // "Deck"
  IL_0151: ldarg.1
  IL_0152: call 0x06000069  // RuinaModStudio.StageReview.Roster::One
  IL_0157: ldstr 0x70000EB5  // "Card"
  IL_015C: call 0x0A000058  // System.Xml.Linq.XName::op_Implicit
  IL_0161: callvirt 0x0A000060  // System.Xml.Linq.XContainer::Elements
  IL_0166: ldsfld 0x0400016A  // <>c::<>9__24_1
  IL_016B: dup
  IL_016C: brtrue.s IL_0185
  IL_016E: pop
  IL_016F: ldsfld 0x04000164  // <>c::<>9
  IL_0174: ldftn 0x060001B2  // <>c::<Describe>b__24_1
  IL_017A: newobj 0x0A000063  // ::.ctor
  IL_017F: dup
  IL_0180: stsfld 0x0400016A  // <>c::<>9__24_1
  IL_0185: call 0x2B00000A  // System.Linq.Enumerable::Select
  IL_018A: call 0x0A00007A  // System.String::Join
  IL_018F: call 0x0A0000D0  // System.String::Concat
  IL_0194: ret
.end

.method 0x0600006F RuinaModStudio.StageReview.Roster::Lines
.header 0x301b 4 0x11000031
  IL_0000: newobj 0x060001BE  // <>c__DisplayClass25_0::.ctor
  IL_0005: stloc.0
  IL_0006: ldloc.0
  IL_0007: ldarg.1
  IL_0008: stfld 0x04000175  // <>c__DisplayClass25_0::book
  IL_000D: ldloc.0
  IL_000E: ldarg.2
  IL_000F: stfld 0x04000176  // <>c__DisplayClass25_0::evt
  IL_0014: ldarg.0
  IL_0015: ldfld 0x04000035  // RuinaModStudio.StageReview.Roster::speech
  IL_001A: call 0x2B000044  // System.Linq.Enumerable::AsEnumerable
  IL_001F: call 0x2B000045  // System.Linq.Enumerable::Reverse
  IL_0024: callvirt 0x0A000016  // ::GetEnumerator
  IL_0029: stloc.1
  IL_002A: br IL_00F8
  IL_002F: ldloc.1
  IL_0030: callvirt 0x0A000013  // ::get_Current
  IL_0035: stloc.2
  IL_0036: ldarg.0
  IL_0037: ldfld 0x04000032  // RuinaModStudio.StageReview.Roster::docs
  IL_003C: ldloc.2
  IL_003D: callvirt 0x0A0001A2  // ::get_Item
  IL_0042: ldstr 0x7000023F  // "Character"
  IL_0047: call 0x0A000058  // System.Xml.Linq.XName::op_Implicit
  IL_004C: callvirt 0x0A000060  // System.Xml.Linq.XContainer::Elements
  IL_0051: ldloc.0
  IL_0052: ldfld 0x04000177  // <>c__DisplayClass25_0::<>9__0
  IL_0057: dup
  IL_0058: brtrue.s IL_0072
  IL_005A: pop
  IL_005B: ldloc.0
  IL_005C: ldloc.0
  IL_005D: ldftn 0x060001BF  // <>c__DisplayClass25_0::<Lines>b__0
  IL_0063: newobj 0x0A000061  // ::.ctor
  IL_0068: dup
  IL_0069: stloc.s 4
  IL_006B: stfld 0x04000177  // <>c__DisplayClass25_0::<>9__0
  IL_0070: ldloc.s 4
  IL_0072: call 0x2B000007  // System.Linq.Enumerable::Where
  IL_0077: ldstr 0x70001B82  // "Type"
  IL_007C: call 0x0A000058  // System.Xml.Linq.XName::op_Implicit
  IL_0081: call 0x2B000046  // System.Xml.Linq.Extensions::Elements
  IL_0086: ldloc.0
  IL_0087: ldfld 0x04000178  // <>c__DisplayClass25_0::<>9__1
  IL_008C: dup
  IL_008D: brtrue.s IL_00A7
  IL_008F: pop
  IL_0090: ldloc.0
  IL_0091: ldloc.0
  IL_0092: ldftn 0x060001C0  // <>c__DisplayClass25_0::<Lines>b__1
  IL_0098: newobj 0x0A000061  // ::.ctor
  IL_009D: dup
  IL_009E: stloc.s 4
  IL_00A0: stfld 0x04000178  // <>c__DisplayClass25_0::<>9__1
  IL_00A5: ldloc.s 4
  IL_00A7: call 0x2B000007  // System.Linq.Enumerable::Where
  IL_00AC: ldstr 0x70001C46  // "BattleDialog"
  IL_00B1: call 0x0A000058  // System.Xml.Linq.XName::op_Implicit
  IL_00B6: call 0x2B000046  // System.Xml.Linq.Extensions::Elements
  IL_00BB: ldsfld 0x0400016B  // <>c::<>9__25_2
  IL_00C0: dup
  IL_00C1: brtrue.s IL_00DA
  IL_00C3: pop
  IL_00C4: ldsfld 0x04000164  // <>c::<>9
  IL_00C9: ldftn 0x060001B3  // <>c::<Lines>b__25_2
  IL_00CF: newobj 0x0A000063  // ::.ctor
  IL_00D4: dup
  IL_00D5: stsfld 0x0400016B  // <>c::<>9__25_2
  IL_00DA: call 0x2B00000A  // System.Linq.Enumerable::Select
  IL_00DF: call 0x2B00001C  // System.Linq.Enumerable::ToArray
  IL_00E4: stloc.3
  IL_00E5: ldloc.3
  IL_00E6: ldlen
  IL_00E7: brfalse.s IL_00F8
  IL_00E9: ldstr 0x70001C60  // "\n"
  IL_00EE: ldloc.3
  IL_00EF: call 0x0A0001B5  // System.String::Join
  IL_00F4: stloc.s 5
  IL_00F6: leave.s IL_0115
  IL_00F8: ldloc.1
  IL_00F9: callvirt 0x0A000012  // System.Collections.IEnumerator::MoveNext
  IL_00FE: brtrue IL_002F
  IL_0103: leave.s IL_010F
  IL_0105: ldloc.1
  IL_0106: brfalse.s IL_010E
  IL_0108: ldloc.1
  IL_0109: callvirt 0x0A000011  // System.IDisposable::Dispose
  IL_010E: endfinally
  IL_010F: ldstr 0x7000015F  // ""
  IL_0114: ret
  IL_0115: ldloc.s 5
  IL_0117: ret
.eh.small 2 42 219 261 10 0
.end

.method 0x06000070 RuinaModStudio.StageReview.Roster::Apply
.header 0x301b 7 0x11000032
  IL_0000: ldarg.2
  IL_0001: callvirt 0x0A0001B6  // ::get_Count
  IL_0006: brtrue.s IL_0013
  IL_0008: ldstr 0x70001C64  // "请勾选至少一位来宾。"
  IL_000D: newobj 0x0A000195  // System.IO.InvalidDataException::.ctor
  IL_0012: throw
  IL_0013: ldarg.2
  IL_0014: ldsfld 0x0400016C  // <>c::<>9__26_0
  IL_0019: dup
  IL_001A: brtrue.s IL_0033
  IL_001C: pop
  IL_001D: ldsfld 0x04000164  // <>c::<>9
  IL_0022: ldftn 0x060001B4  // <>c::<Apply>b__26_0
  IL_0028: newobj 0x0A0001B7  // ::.ctor
  IL_002D: dup
  IL_002E: stsfld 0x0400016C  // <>c::<>9__26_0
  IL_0033: call 0x2B000047  // System.Linq.Enumerable::Select
  IL_0038: call 0x2B000014  // System.Linq.Enumerable::Distinct
  IL_003D: call 0x2B000016  // System.Linq.Enumerable::Count
  IL_0042: ldarg.2
  IL_0043: callvirt 0x0A0001B6  // ::get_Count
  IL_0048: beq.s IL_0055
  IL_004A: ldstr 0x70001C7A  // "重复来宾。"
  IL_004F: newobj 0x0A000195  // System.IO.InvalidDataException::.ctor
  IL_0054: throw
  IL_0055: ldarg.2
  IL_0056: ldsfld 0x0400016D  // <>c::<>9__26_1
  IL_005B: dup
  IL_005C: brtrue.s IL_0075
  IL_005E: pop
  IL_005F: ldsfld 0x04000164  // <>c::<>9
  IL_0064: ldftn 0x060001B5  // <>c::<Apply>b__26_1
  IL_006A: newobj 0x0A0001B7  // ::.ctor
  IL_006F: dup
  IL_0070: stsfld 0x0400016D  // <>c::<>9__26_1
  IL_0075: call 0x2B000047  // System.Linq.Enumerable::Select
  IL_007A: call 0x2B000014  // System.Linq.Enumerable::Distinct
  IL_007F: call 0x2B000016  // System.Linq.Enumerable::Count
  IL_0084: ldarg.2
  IL_0085: callvirt 0x0A0001B6  // ::get_Count
  IL_008A: beq.s IL_0097
  IL_008C: ldstr 0x70001C86  // "核心 ID 重复。"
  IL_0091: newobj 0x0A000195  // System.IO.InvalidDataException::.ctor
  IL_0096: throw
  IL_0097: ldarg.0
  IL_0098: ldfld 0x0400002E  // RuinaModStudio.StageReview.Roster::Sources
  IL_009D: ldarg.1
  IL_009E: callvirt 0x0A0001AB  // ::Contains
  IL_00A3: brtrue.s IL_00B0
  IL_00A5: ldstr 0x70001C9A  // "模板不可用。"
  IL_00AA: newobj 0x0A000195  // System.IO.InvalidDataException::.ctor
  IL_00AF: throw
  IL_00B0: ldarg.0
  IL_00B1: ldfld 0x04000033  // RuinaModStudio.StageReview.Roster::stamps
  IL_00B6: callvirt 0x0A0001B8  // ::GetEnumerator
  IL_00BB: stloc.s 5
  IL_00BD: br.s IL_010C
  IL_00BF: ldloca.s 5
  IL_00C1: call 0x0A0001B9  // ::get_Current
  IL_00C6: stloc.s 6
  IL_00C8: ldloca.s 6
  IL_00CA: call 0x0A0001BA  // ::get_Key
  IL_00CF: call 0x0A00004E  // System.IO.File::Exists
  IL_00D4: brfalse.s IL_00F0
  IL_00D6: ldloca.s 6
  IL_00D8: call 0x0A0001BB  // ::get_Value
  IL_00DD: ldloca.s 6
  IL_00DF: call 0x0A0001BA  // ::get_Key
  IL_00E4: call 0x06000066  // RuinaModStudio.StageReview.Roster::Stamp
  IL_00E9: call 0x0A00004C  // System.String::op_Inequality
  IL_00EE: brfalse.s IL_010C
  IL_00F0: ldstr 0x70001CA8  // "文件已变动，请重开工具后再预览。"
  IL_00F5: ldloca.s 6
  IL_00F7: call 0x0A0001BA  // ::get_Key
  IL_00FC: call 0x0A0000CE  // System.IO.Path::GetFileName
  IL_0101: call 0x0A000088  // System.String::Concat
  IL_0106: newobj 0x0A00016C  // System.IO.IOException::.ctor
  IL_010B: throw
  IL_010C: ldloca.s 5
  IL_010E: call 0x0A0001BC  // ::MoveNext
  IL_0113: brtrue.s IL_00BF
  IL_0115: leave.s IL_0125
  IL_0117: ldloca.s 5
  IL_0119: constrained. 0x1B00004F
  IL_011F: callvirt 0x0A000011  // System.IDisposable::Dispose
  IL_0124: endfinally
  IL_0125: ldc.i4.3
  IL_0126: newarr 0x0100006A  // System.String
  IL_012B: dup
  IL_012C: ldc.i4.0
  IL_012D: ldarg.0
  IL_012E: ldfld 0x04000036  // RuinaModStudio.StageReview.Roster::units
  IL_0133: stelem.ref
  IL_0134: dup
  IL_0135: ldc.i4.1
  IL_0136: ldarg.0
  IL_0137: ldfld 0x04000037  // RuinaModStudio.StageReview.Roster::books
  IL_013C: stelem.ref
  IL_013D: dup
  IL_013E: ldc.i4.2
  IL_013F: ldarg.0
  IL_0140: ldfld 0x04000038  // RuinaModStudio.StageReview.Roster::decks
  IL_0145: stelem.ref
  IL_0146: ldarg.0
  IL_0147: ldfld 0x04000035  // RuinaModStudio.StageReview.Roster::speech
  IL_014C: call 0x2B000048  // System.Linq.Enumerable::Concat
  IL_0151: call 0x2B00001C  // System.Linq.Enumerable::ToArray
  IL_0156: stloc.0
  IL_0157: ldtoken 0x0100000F  // RuinaModStudio.Services.ModProjectService
  IL_015C: call 0x0A000126  // System.Type::GetTypeFromHandle
  IL_0161: ldstr 0x70001CCA  // "EditBatch"
  IL_0166: ldc.i4.s 48
  IL_0168: callvirt 0x0A0001BE  // System.Type::GetNestedType
  IL_016D: stloc.1
  IL_016E: ldarg.3
  IL_016F: brtrue.s IL_0174
  IL_0171: ldnull
  IL_0172: br.s IL_019E
  IL_0174: ldloc.1
  IL_0175: ldc.i4.s 52
  IL_0177: ldnull
  IL_0178: ldc.i4.3
  IL_0179: newarr 0x01000007  // System.Object
  IL_017E: dup
  IL_017F: ldc.i4.0
  IL_0180: ldarg.0
  IL_0181: ldfld 0x04000031  // RuinaModStudio.StageReview.Roster::service
  IL_0186: stelem.ref
  IL_0187: dup
  IL_0188: ldc.i4.1
  IL_0189: ldarg.0
  IL_018A: ldfld 0x04000030  // RuinaModStudio.StageReview.Roster::project
  IL_018F: stelem.ref
  IL_0190: dup
  IL_0191: ldc.i4.2
  IL_0192: ldstr 0x70001CDE  // "同步来宾配装及独立台词"
  IL_0197: stelem.ref
  IL_0198: ldnull
  IL_0199: call 0x0A0001BF  // System.Activator::CreateInstance
  IL_019E: stloc.2
  IL_019F: ldarg.3
  IL_01A0: brfalse.s IL_01BB
  IL_01A2: ldloc.1
  IL_01A3: ldstr 0x70001CF6  // "RequireUndo"
  IL_01A8: ldc.i4.s 52
  IL_01AA: callvirt 0x0A00016F  // System.Type::GetProperty
  IL_01AF: ldloc.2
  IL_01B0: ldc.i4.1
  IL_01B1: box 0x010000AB  // System.Boolean
  IL_01B6: callvirt 0x0A0001C0  // System.Reflection.PropertyInfo::SetValue
  IL_01BB: newobj 0x0A0001C1  // ::.ctor
  IL_01C0: stloc.3
  IL_01C1: ldloc.0
  IL_01C2: stloc.s 7
  IL_01C4: ldc.i4.0
  IL_01C5: stloc.s 8
  IL_01C7: br IL_025A
  IL_01CC: ldloc.s 7
  IL_01CE: ldloc.s 8
  IL_01D0: ldelem.ref
  IL_01D1: stloc.s 9
  IL_01D3: ldarg.3
  IL_01D4: brtrue.s IL_01EA
  IL_01D6: ldarg.0
  IL_01D7: ldfld 0x04000032  // RuinaModStudio.StageReview.Roster::docs
  IL_01DC: ldloc.s 9
  IL_01DE: callvirt 0x0A0001A2  // ::get_Item
  IL_01E3: newobj 0x0A0001C2  // System.Xml.Linq.XElement::.ctor
  IL_01E8: br.s IL_0227
  IL_01EA: ldloc.1
  IL_01EB: ldstr 0x70001D0E  // "Xml"
  IL_01F0: ldc.i4.s 52
  IL_01F2: callvirt 0x0A000127  // System.Type::GetMethod
  IL_01F7: ldloc.2
  IL_01F8: ldc.i4.3
  IL_01F9: newarr 0x01000007  // System.Object
  IL_01FE: dup
  IL_01FF: ldc.i4.0
  IL_0200: ldloc.s 9
  IL_0202: stelem.ref
  IL_0203: dup
  IL_0204: ldc.i4.1
  IL_0205: ldarg.0
  IL_0206: ldfld 0x04000032  // RuinaModStudio.StageReview.Roster::docs
  IL_020B: ldloc.s 9
  IL_020D: callvirt 0x0A0001A2  // ::get_Item
  IL_0212: callvirt 0x0A00019A  // System.Xml.Linq.XElement::get_Name
  IL_0217: callvirt 0x0A0001C3  // System.Xml.Linq.XName::get_LocalName
  IL_021C: stelem.ref
  IL_021D: callvirt 0x0A000128  // System.Reflection.MethodBase::Invoke
  IL_0222: castclass 0x01000016  // System.Xml.Linq.XElement
  IL_0227: stloc.s 10
  IL_0229: ldloc.s 10
  IL_022B: ldarg.0
  IL_022C: ldfld 0x04000032  // RuinaModStudio.StageReview.Roster::docs
  IL_0231: ldloc.s 9
  IL_0233: callvirt 0x0A0001A2  // ::get_Item
  IL_0238: call 0x0A0001C4  // System.Xml.Linq.XNode::DeepEquals
  IL_023D: brtrue.s IL_024A
  IL_023F: ldstr 0x70001D16  // "文件已变动，请重新预览。"
  IL_0244: newobj 0x0A00016C  // System.IO.IOException::.ctor
  IL_0249: throw
  IL_024A: ldloc.3
  IL_024B: ldloc.s 9
  IL_024D: ldloc.s 10
  IL_024F: callvirt 0x0A000199  // ::set_Item
  IL_0254: ldloc.s 8
  IL_0256: ldc.i4.1
  IL_0257: add
  IL_0258: stloc.s 8
  IL_025A: ldloc.s 8
  IL_025C: ldloc.s 7
  IL_025E: ldlen
  IL_025F: conv.i4
  IL_0260: blt IL_01CC
  IL_0265: ldarg.0
  IL_0266: ldarg.1
  IL_0267: call 0x0600006E  // RuinaModStudio.StageReview.Roster::Describe
  IL_026C: ldstr 0x70001D30  // "\n\n"
  IL_0271: call 0x0A000088  // System.String::Concat
  IL_0276: newobj 0x0A0001C5  // System.Text.StringBuilder::.ctor
  IL_027B: stloc.s 4
  IL_027D: ldarg.2
  IL_027E: callvirt 0x0A0001C6  // ::GetEnumerator
  IL_0283: stloc.s 11
  IL_0285: br IL_0962
  IL_028A: newobj 0x060001C1  // <>c__DisplayClass26_0::.ctor
  IL_028F: stloc.s 12
  IL_0291: ldloc.s 12
  IL_0293: ldloca.s 11
  IL_0295: call 0x0A0001C7  // ::get_Current
  IL_029A: stfld 0x04000179  // <>c__DisplayClass26_0::edit
  IL_029F: newobj 0x060001C4  // <>c__DisplayClass26_1::.ctor
  IL_02A4: stloc.s 13
  IL_02A6: ldloc.3
  IL_02A7: ldarg.0
  IL_02A8: ldfld 0x04000036  // RuinaModStudio.StageReview.Roster::units
  IL_02AD: callvirt 0x0A0001A2  // ::get_Item
  IL_02B2: ldstr 0x70000233  // "Enemy"
  IL_02B7: ldloc.s 12
  IL_02B9: ldfld 0x04000179  // <>c__DisplayClass26_0::edit
  IL_02BE: callvirt 0x06000197  // Entry::get_Enemy
  IL_02C3: call 0x06000069  // RuinaModStudio.StageReview.Roster::One
  IL_02C8: stloc.s 14
  IL_02CA: ldloc.s 13
  IL_02CC: ldarg.0
  IL_02CD: ldfld 0x0400002D  // RuinaModStudio.StageReview.Roster::Guests
  IL_02D2: ldloc.s 12
  IL_02D4: ldftn 0x060001C2  // <>c__DisplayClass26_0::<Apply>b__3
  IL_02DA: newobj 0x0A0001C8  // ::.ctor
  IL_02DF: call 0x2B000049  // System.Linq.Enumerable::Single
  IL_02E4: callvirt 0x06000187  // Choice::get_Book
  IL_02E9: stfld 0x0400017B  // <>c__DisplayClass26_1::old
  IL_02EE: ldloc.s 12
  IL_02F0: ldfld 0x04000179  // <>c__DisplayClass26_0::edit
  IL_02F5: callvirt 0x06000199  // Entry::get_Id
  IL_02FA: call 0x06000068  // RuinaModStudio.StageReview.Roster::Positive
  IL_02FF: brtrue.s IL_030C
  IL_0301: ldstr 0x70001D36  // "请填写正整数核心 ID。"
  IL_0306: newobj 0x0A000195  // System.IO.InvalidDataException::.ctor
  IL_030B: throw
  IL_030C: ldloc.s 12
  IL_030E: ldfld 0x04000179  // <>c__DisplayClass26_0::edit
  IL_0313: callvirt 0x0600019F  // Entry::get_Sync
  IL_0318: brfalse.s IL_0374
  IL_031A: ldloc.s 13
  IL_031C: ldfld 0x0400017B  // <>c__DisplayClass26_1::old
  IL_0321: ldloc.s 12
  IL_0323: ldfld 0x04000179  // <>c__DisplayClass26_0::edit
  IL_0328: callvirt 0x06000199  // Entry::get_Id
  IL_032D: call 0x0A00004C  // System.String::op_Inequality
  IL_0332: brtrue.s IL_0369
  IL_0334: ldarg.0
  IL_0335: ldfld 0x04000032  // RuinaModStudio.StageReview.Roster::docs
  IL_033A: ldarg.0
  IL_033B: ldfld 0x04000036  // RuinaModStudio.StageReview.Roster::units
  IL_0340: callvirt 0x0A0001A2  // ::get_Item
  IL_0345: ldstr 0x70001B6A  // "BookId"
  IL_034A: call 0x0A000058  // System.Xml.Linq.XName::op_Implicit
  IL_034F: callvirt 0x0A0000AB  // System.Xml.Linq.XContainer::Descendants
  IL_0354: ldloc.s 13
  IL_0356: ldftn 0x060001C5  // <>c__DisplayClass26_1::<Apply>b__4
  IL_035C: newobj 0x0A000061  // ::.ctor
  IL_0361: call 0x2B00004A  // System.Linq.Enumerable::Count
  IL_0366: ldc.i4.1
  IL_0367: beq.s IL_03AE
  IL_0369: ldstr 0x70001D50  // "沿用编号只适用于此人独占的敌方核心。共享时请用新编号。"
  IL_036E: newobj 0x0A000195  // System.IO.InvalidDataException::.ctor
  IL_0373: throw
  IL_0374: ldarg.0
  IL_0375: ldfld 0x04000034  // RuinaModStudio.StageReview.Roster::occupied
  IL_037A: ldloc.s 12
  IL_037C: ldfld 0x04000179  // <>c__DisplayClass26_0::edit
  IL_0381: callvirt 0x06000199  // Entry::get_Id
  IL_0386: callvirt 0x0A0001CB  // ::Contains
  IL_038B: brfalse.s IL_03AE
  IL_038D: ldstr 0x70001D88  // "编号已占用 "
  IL_0392: ldloc.s 12
  IL_0394: ldfld 0x04000179  // <>c__DisplayClass26_0::edit
  IL_0399: callvirt 0x06000199  // Entry::get_Id
  IL_039E: ldstr 0x70001D96  // "，请换用空闲编号。"
  IL_03A3: call 0x0A000119  // System.String::Concat
  IL_03A8: newobj 0x0A000195  // System.IO.InvalidDataException::.ctor
  IL_03AD: throw
  IL_03AE: ldc.i4.2
  IL_03AF: newarr 0x1B00001F
  IL_03B4: dup
  IL_03B5: ldc.i4.0
  IL_03B6: ldarg.0
  IL_03B7: ldfld 0x04000037  // RuinaModStudio.StageReview.Roster::books
  IL_03BC: ldstr 0x70001B78  // "Book"
  IL_03C1: newobj 0x0A00006E  // ::.ctor
  IL_03C6: stelem 0x1B00001F
  IL_03CB: dup
  IL_03CC: ldc.i4.1
  IL_03CD: ldarg.0
  IL_03CE: ldfld 0x04000038  // RuinaModStudio.StageReview.Roster::decks
  IL_03D3: ldstr 0x70001A24  // "Deck"
  IL_03D8: newobj 0x0A00006E  // ::.ctor
  IL_03DD: stelem 0x1B00001F
  IL_03E2: stloc.s 16
  IL_03E4: ldc.i4.0
  IL_03E5: stloc.s 8
  IL_03E7: br IL_04EC
  IL_03EC: ldloc.s 16
  IL_03EE: ldloc.s 8
  IL_03F0: ldelem 0x1B00001F
  IL_03F5: dup
  IL_03F6: ldfld 0x0A00006F  // ::Item1
  IL_03FB: stloc.s 17
  IL_03FD: ldfld 0x0A000070  // ::Item2
  IL_0402: stloc.s 18
  IL_0404: newobj 0x060001C7  // <>c__DisplayClass26_2::.ctor
  IL_0409: stloc.s 19
  IL_040B: ldloc.s 19
  IL_040D: ldarg.0
  IL_040E: ldfld 0x04000032  // RuinaModStudio.StageReview.Roster::docs
  IL_0413: ldloc.s 17
  IL_0415: callvirt 0x0A0001A2  // ::get_Item
  IL_041A: ldloc.s 18
  IL_041C: ldarg.1
  IL_041D: call 0x06000069  // RuinaModStudio.StageReview.Roster::One
  IL_0422: newobj 0x0A0001C2  // System.Xml.Linq.XElement::.ctor
  IL_0427: stfld 0x0400017D  // <>c__DisplayClass26_2::copy
  IL_042C: ldloc.s 19
  IL_042E: ldfld 0x0400017D  // <>c__DisplayClass26_2::copy
  IL_0433: ldstr 0x700005EB  // "ID"
  IL_0438: call 0x0A000058  // System.Xml.Linq.XName::op_Implicit
  IL_043D: ldloc.s 12
  IL_043F: ldfld 0x04000179  // <>c__DisplayClass26_0::edit
  IL_0444: callvirt 0x06000199  // Entry::get_Id
  IL_0449: callvirt 0x0A0001CC  // System.Xml.Linq.XElement::SetAttributeValue
  IL_044E: ldloc.s 12
  IL_0450: ldfld 0x04000179  // <>c__DisplayClass26_0::edit
  IL_0455: callvirt 0x0600019F  // Entry::get_Sync
  IL_045A: brfalse.s IL_04D2
  IL_045C: ldloc.3
  IL_045D: ldloc.s 17
  IL_045F: callvirt 0x0A0001A2  // ::get_Item
  IL_0464: ldloc.s 18
  IL_0466: ldloc.s 12
  IL_0468: ldfld 0x04000179  // <>c__DisplayClass26_0::edit
  IL_046D: callvirt 0x06000199  // Entry::get_Id
  IL_0472: call 0x06000069  // RuinaModStudio.StageReview.Roster::One
  IL_0477: stloc.s 20
  IL_0479: ldloc.s 20
  IL_047B: callvirt 0x0A0001CD  // System.Xml.Linq.XElement::DescendantsAndSelf
  IL_0480: ldloc.s 19
  IL_0482: ldftn 0x060001C8  // <>c__DisplayClass26_2::<Apply>b__5
  IL_0488: newobj 0x0A000061  // ::.ctor
  IL_048D: call 0x2B00003F  // System.Linq.Enumerable::Any
  IL_0492: brtrue.s IL_04B7
  IL_0494: ldloc.s 20
  IL_0496: callvirt 0x0A0001CE  // System.Xml.Linq.XContainer::DescendantNodes
  IL_049B: call 0x2B00004B  // System.Linq.Enumerable::OfType
  IL_04A0: call 0x2B00004C  // System.Linq.Enumerable::Any
  IL_04A5: brfalse.s IL_04C2
  IL_04A7: ldloc.s 20
  IL_04A9: ldloc.s 19
  IL_04AB: ldfld 0x0400017D  // <>c__DisplayClass26_2::copy
  IL_04B0: call 0x0A0001C4  // System.Xml.Linq.XNode::DeepEquals
  IL_04B5: brtrue.s IL_04C2
  IL_04B7: ldstr 0x70001DAA  // "原记录有额外字段或批注，请改用新编号。"
  IL_04BC: newobj 0x0A000195  // System.IO.InvalidDataException::.ctor
  IL_04C1: throw
  IL_04C2: ldloc.s 20
  IL_04C4: ldloc.s 19
  IL_04C6: ldfld 0x0400017D  // <>c__DisplayClass26_2::copy
  IL_04CB: callvirt 0x0A0001D0  // System.Xml.Linq.XNode::ReplaceWith
  IL_04D0: br.s IL_04E6
  IL_04D2: ldloc.3
  IL_04D3: ldloc.s 17
  IL_04D5: callvirt 0x0A0001A2  // ::get_Item
  IL_04DA: ldloc.s 19
  IL_04DC: ldfld 0x0400017D  // <>c__DisplayClass26_2::copy
  IL_04E1: callvirt 0x0A0001D1  // System.Xml.Linq.XContainer::Add
  IL_04E6: ldloc.s 8
  IL_04E8: ldc.i4.1
  IL_04E9: add
  IL_04EA: stloc.s 8
  IL_04EC: ldloc.s 8
  IL_04EE: ldloc.s 16
  IL_04F0: ldlen
  IL_04F1: conv.i4
  IL_04F2: blt IL_03EC
  IL_04F7: ldloc.s 14
  IL_04F9: ldstr 0x70001B6A  // "BookId"
  IL_04FE: call 0x0A000058  // System.Xml.Linq.XName::op_Implicit
  IL_0503: callvirt 0x0A00005F  // System.Xml.Linq.XContainer::Element
  IL_0508: ldloc.s 12
  IL_050A: ldfld 0x04000179  // <>c__DisplayClass26_0::edit
  IL_050F: callvirt 0x06000199  // Entry::get_Id
  IL_0514: callvirt 0x0A0001D2  // System.Xml.Linq.XElement::set_Value
  IL_0519: ldloc.s 12
  IL_051B: ldfld 0x04000179  // <>c__DisplayClass26_0::edit
  IL_0520: callvirt 0x0600019D  // Entry::get_Line
  IL_0525: ldstr 0x70001DD2  // "\r"
  IL_052A: ldstr 0x7000015F  // ""
  IL_052F: callvirt 0x0A0001D3  // System.String::Replace
  IL_0534: ldc.i4.s 10
  IL_0536: ldc.i4.3
  IL_0537: callvirt 0x0A000048  // System.String::Split
  IL_053C: stloc.s 15
  IL_053E: ldloc.s 15
  IL_0540: ldlen
  IL_0541: brfalse.s IL_0564
  IL_0543: ldarg.0
  IL_0544: ldfld 0x0400002F  // RuinaModStudio.StageReview.Roster::Events
  IL_0549: ldloc.s 12
  IL_054B: ldfld 0x04000179  // <>c__DisplayClass26_0::edit
  IL_0550: callvirt 0x0600019B  // Entry::get_Event
  IL_0555: callvirt 0x0A0001AB  // ::Contains
  IL_055A: brfalse.s IL_0564
  IL_055C: ldloc.s 15
  IL_055E: ldlen
  IL_055F: conv.i4
  IL_0560: ldc.i4.s 100
  IL_0562: ble.s IL_056F
  IL_0564: ldstr 0x70001DD6  // "每人需填 1 至 100 句台词。"
  IL_0569: newobj 0x0A000195  // System.IO.InvalidDataException::.ctor
  IL_056E: throw
  IL_056F: ldarg.0
  IL_0570: ldfld 0x04000035  // RuinaModStudio.StageReview.Roster::speech
  IL_0575: callvirt 0x0A0001D4  // ::GetEnumerator
  IL_057A: stloc.s 21
  IL_057C: br IL_0871
  IL_0581: ldloca.s 22
  IL_0583: ldloca.s 21
  IL_0585: call 0x0A0001D5  // ::get_Current
  IL_058A: stfld 0x04000180  // <>c__DisplayClass26_5::p
  IL_058F: ldarg.0
  IL_0590: ldloc.s 13
  IL_0592: ldfld 0x0400017B  // <>c__DisplayClass26_1::old
  IL_0597: ldloca.s 22
  IL_0599: call 0x06000072  // RuinaModStudio.StageReview.Roster::<Apply>g__Lookup|26_8
  IL_059E: dup
  IL_059F: brtrue.s IL_0611
  IL_05A1: pop
  IL_05A2: ldarg.0
  IL_05A3: ldarg.1
  IL_05A4: ldloca.s 22
  IL_05A6: call 0x06000072  // RuinaModStudio.StageReview.Roster::<Apply>g__Lookup|26_8
  IL_05AB: dup
  IL_05AC: brtrue.s IL_0611
  IL_05AE: pop
  IL_05AF: ldarg.0
  IL_05B0: ldfld 0x04000032  // RuinaModStudio.StageReview.Roster::docs
  IL_05B5: ldarg.0
  IL_05B6: ldfld 0x04000035  // RuinaModStudio.StageReview.Roster::speech
  IL_05BB: ldc.i4.0
  IL_05BC: callvirt 0x0A0001AA  // ::get_Item
  IL_05C1: callvirt 0x0A0001A2  // ::get_Item
  IL_05C6: ldstr 0x7000023F  // "Character"
  IL_05CB: call 0x0A000058  // System.Xml.Linq.XName::op_Implicit
  IL_05D0: callvirt 0x0A000060  // System.Xml.Linq.XContainer::Elements
  IL_05D5: ldloc.s 13
  IL_05D7: ldfld 0x0400017C  // <>c__DisplayClass26_1::<>9__9
  IL_05DC: dup
  IL_05DD: brtrue.s IL_05F9
  IL_05DF: pop
  IL_05E0: ldloc.s 13
  IL_05E2: ldloc.s 13
  IL_05E4: ldftn 0x060001C6  // <>c__DisplayClass26_1::<Apply>b__9
  IL_05EA: newobj 0x0A000061  // ::.ctor
  IL_05EF: dup
  IL_05F0: stloc.s 26
  IL_05F2: stfld 0x0400017C  // <>c__DisplayClass26_1::<>9__9
  IL_05F7: ldloc.s 26
  IL_05F9: call 0x2B00004D  // System.Linq.Enumerable::SingleOrDefault
  IL_05FE: dup
  IL_05FF: brtrue.s IL_0611
  IL_0601: pop
  IL_0602: ldstr 0x7000023F  // "Character"
  IL_0607: call 0x0A000058  // System.Xml.Linq.XName::op_Implicit
  IL_060C: newobj 0x0A0001D7  // System.Xml.Linq.XElement::.ctor
  IL_0611: newobj 0x0A0001C2  // System.Xml.Linq.XElement::.ctor
  IL_0616: stloc.s 23
  IL_0618: ldloc.s 23
  IL_061A: ldstr 0x700005EB  // "ID"
  IL_061F: call 0x0A000058  // System.Xml.Linq.XName::op_Implicit
  IL_0624: ldloc.s 12
  IL_0626: ldfld 0x04000179  // <>c__DisplayClass26_0::edit
  IL_062B: callvirt 0x06000199  // Entry::get_Id
  IL_0630: callvirt 0x0A0001CC  // System.Xml.Linq.XElement::SetAttributeValue
  IL_0635: ldloc.s 23
  IL_0637: ldstr 0x70001B82  // "Type"
  IL_063C: call 0x0A000058  // System.Xml.Linq.XName::op_Implicit
  IL_0641: callvirt 0x0A000060  // System.Xml.Linq.XContainer::Elements
  IL_0646: ldloc.s 12
  IL_0648: ldfld 0x0400017A  // <>c__DisplayClass26_0::<>9__10
  IL_064D: dup
  IL_064E: brtrue.s IL_066A
  IL_0650: pop
  IL_0651: ldloc.s 12
  IL_0653: ldloc.s 12
  IL_0655: ldftn 0x060001C3  // <>c__DisplayClass26_0::<Apply>b__10
  IL_065B: newobj 0x0A000061  // ::.ctor
  IL_0660: dup
  IL_0661: stloc.s 26
  IL_0663: stfld 0x0400017A  // <>c__DisplayClass26_0::<>9__10
  IL_0668: ldloc.s 26
  IL_066A: call 0x2B00004D  // System.Linq.Enumerable::SingleOrDefault
  IL_066F: stloc.s 24
  IL_0671: ldloc.s 24
  IL_0673: brtrue.s IL_06AA
  IL_0675: ldstr 0x70001B82  // "Type"
  IL_067A: call 0x0A000058  // System.Xml.Linq.XName::op_Implicit
  IL_067F: ldstr 0x700005EB  // "ID"
  IL_0684: call 0x0A000058  // System.Xml.Linq.XName::op_Implicit
  IL_0689: ldloc.s 12
  IL_068B: ldfld 0x04000179  // <>c__DisplayClass26_0::edit
  IL_0690: callvirt 0x0600019B  // Entry::get_Event
  IL_0695: newobj 0x0A0001D8  // System.Xml.Linq.XAttribute::.ctor
  IL_069A: newobj 0x0A0001D9  // System.Xml.Linq.XElement::.ctor
  IL_069F: stloc.s 24
  IL_06A1: ldloc.s 23
  IL_06A3: ldloc.s 24
  IL_06A5: callvirt 0x0A0001D1  // System.Xml.Linq.XContainer::Add
  IL_06AA: ldloc.s 24
  IL_06AC: ldstr 0x70001C46  // "BattleDialog"
  IL_06B1: call 0x0A000058  // System.Xml.Linq.XName::op_Implicit
  IL_06B6: callvirt 0x0A000060  // System.Xml.Linq.XContainer::Elements
  IL_06BB: call 0x2B000019  // System.Linq.Enumerable::ToArray
  IL_06C0: stloc.s 25
  IL_06C2: ldc.i4.0
  IL_06C3: stloc.s 27
  IL_06C5: br IL_0790
  IL_06CA: ldloc.s 27
  IL_06CC: ldloc.s 25
  IL_06CE: ldlen
  IL_06CF: conv.i4
  IL_06D0: bge.s IL_06FD
  IL_06D2: ldloc.s 25
  IL_06D4: ldloc.s 27
  IL_06D6: ldelem.ref
  IL_06D7: callvirt 0x0A0001DA  // System.Xml.Linq.XElement::get_HasElements
  IL_06DC: brfalse.s IL_06E9
  IL_06DE: ldstr 0x70001DFA  // "台词含特殊结构，请手工编辑。"
  IL_06E3: newobj 0x0A000195  // System.IO.InvalidDataException::.ctor
  IL_06E8: throw
  IL_06E9: ldloc.s 25
  IL_06EB: ldloc.s 27
  IL_06ED: ldelem.ref
  IL_06EE: ldloc.s 15
  IL_06F0: ldloc.s 27
  IL_06F2: ldelem.ref
  IL_06F3: callvirt 0x0A0001D2  // System.Xml.Linq.XElement::set_Value
  IL_06F8: br IL_078A
  IL_06FD: newobj 0x060001CF  // <>c__DisplayClass26_7::.ctor
  IL_0702: stloc.s 28
  IL_0704: ldloc.s 28
  IL_0706: ldloc.s 27
  IL_0708: stfld 0x04000182  // <>c__DisplayClass26_7::n
  IL_070D: br.s IL_0723
  IL_070F: ldloc.s 28
  IL_0711: ldfld 0x04000182  // <>c__DisplayClass26_7::n
  IL_0716: stloc.s 8
  IL_0718: ldloc.s 28
  IL_071A: ldloc.s 8
  IL_071C: ldc.i4.1
  IL_071D: add
  IL_071E: stfld 0x04000182  // <>c__DisplayClass26_7::n
  IL_0723: ldloc.s 24
  IL_0725: ldstr 0x70001C46  // "BattleDialog"
  IL_072A: call 0x0A000058  // System.Xml.Linq.XName::op_Implicit
  IL_072F: callvirt 0x0A000060  // System.Xml.Linq.XContainer::Elements
  IL_0734: ldloc.s 28
  IL_0736: ldftn 0x060001D0  // <>c__DisplayClass26_7::<Apply>b__12
  IL_073C: newobj 0x0A000061  // ::.ctor
  IL_0741: call 0x2B00003F  // System.Linq.Enumerable::Any
  IL_0746: brtrue.s IL_070F
  IL_0748: ldloc.s 24
  IL_074A: ldstr 0x70001C46  // "BattleDialog"
  IL_074F: call 0x0A000058  // System.Xml.Linq.XName::op_Implicit
  IL_0754: ldc.i4.2
  IL_0755: newarr 0x01000007  // System.Object
  IL_075A: dup
  IL_075B: ldc.i4.0
  IL_075C: ldstr 0x700005EB  // "ID"
  IL_0761: call 0x0A000058  // System.Xml.Linq.XName::op_Implicit
  IL_0766: ldloc.s 28
  IL_0768: ldfld 0x04000182  // <>c__DisplayClass26_7::n
  IL_076D: box 0x010000AC  // System.Int32
  IL_0772: newobj 0x0A0001D8  // System.Xml.Linq.XAttribute::.ctor
  IL_0777: stelem.ref
  IL_0778: dup
  IL_0779: ldc.i4.1
  IL_077A: ldloc.s 15
  IL_077C: ldloc.s 27
  IL_077E: ldelem.ref
  IL_077F: stelem.ref
  IL_0780: newobj 0x0A0001DB  // System.Xml.Linq.XElement::.ctor
  IL_0785: callvirt 0x0A0001D1  // System.Xml.Linq.XContainer::Add
  IL_078A: ldloc.s 27
  IL_078C: ldc.i4.1
  IL_078D: add
  IL_078E: stloc.s 27
  IL_0790: ldloc.s 27
  IL_0792: ldloc.s 15
  IL_0794: ldlen
  IL_0795: conv.i4
  IL_0796: blt IL_06CA
  IL_079B: ldloc.s 25
  IL_079D: ldloc.s 15
  IL_079F: ldlen
  IL_07A0: conv.i4
  IL_07A1: call 0x2B00004E  // System.Linq.Enumerable::Skip
  IL_07A6: callvirt 0x0A000067  // ::GetEnumerator
  IL_07AB: stloc.s 29
  IL_07AD: br.s IL_0800
  IL_07AF: ldloc.s 29
  IL_07B1: callvirt 0x0A000068  // ::get_Current
  IL_07B6: stloc.s 30
  IL_07B8: ldloc.s 30
  IL_07BA: callvirt 0x0A0001A7  // System.Xml.Linq.XElement::Attributes
  IL_07BF: ldsfld 0x0400016E  // <>c::<>9__26_13
  IL_07C4: dup
  IL_07C5: brtrue.s IL_07DE
  IL_07C7: pop
  IL_07C8: ldsfld 0x04000164  // <>c::<>9
  IL_07CD: ldftn 0x060001B6  // <>c::<Apply>b__26_13
  IL_07D3: newobj 0x0A0001A8  // ::.ctor
  IL_07D8: dup
  IL_07D9: stsfld 0x0400016E  // <>c::<>9__26_13
  IL_07DE: call 0x2B00003E  // System.Linq.Enumerable::Any
  IL_07E3: brtrue.s IL_07EE
  IL_07E5: ldloc.s 30
  IL_07E7: callvirt 0x0A0001DA  // System.Xml.Linq.XElement::get_HasElements
  IL_07EC: brfalse.s IL_07F9
  IL_07EE: ldstr 0x70001E18  // "多余台词含扩展字段，请手工整理。"
  IL_07F3: newobj 0x0A000195  // System.IO.InvalidDataException::.ctor
  IL_07F8: throw
  IL_07F9: ldloc.s 30
  IL_07FB: callvirt 0x0A0001DD  // System.Xml.Linq.XNode::Remove
  IL_0800: ldloc.s 29
  IL_0802: callvirt 0x0A000012  // System.Collections.IEnumerator::MoveNext
  IL_0807: brtrue.s IL_07AF
  IL_0809: leave.s IL_0817
  IL_080B: ldloc.s 29
  IL_080D: brfalse.s IL_0816
  IL_080F: ldloc.s 29
  IL_0811: callvirt 0x0A000011  // System.IDisposable::Dispose
  IL_0816: endfinally
  IL_0817: ldloc.s 12
  IL_0819: ldfld 0x04000179  // <>c__DisplayClass26_0::edit
  IL_081E: callvirt 0x0600019F  // Entry::get_Sync
  IL_0823: brfalse.s IL_085D
  IL_0825: ldarg.0
  IL_0826: ldloc.s 13
  IL_0828: ldfld 0x0400017B  // <>c__DisplayClass26_1::old
  IL_082D: ldloca.s 22
  IL_082F: call 0x06000072  // RuinaModStudio.StageReview.Roster::<Apply>g__Lookup|26_8
  IL_0834: brfalse.s IL_085D
  IL_0836: ldloc.3
  IL_0837: ldloc.s 22
  IL_0839: ldfld 0x04000180  // <>c__DisplayClass26_5::p
  IL_083E: callvirt 0x0A0001A2  // ::get_Item
  IL_0843: ldstr 0x7000023F  // "Character"
  IL_0848: ldloc.s 13
  IL_084A: ldfld 0x0400017B  // <>c__DisplayClass26_1::old
  IL_084F: call 0x06000069  // RuinaModStudio.StageReview.Roster::One
  IL_0854: ldloc.s 23
  IL_0856: callvirt 0x0A0001D0  // System.Xml.Linq.XNode::ReplaceWith
  IL_085B: br.s IL_0871
  IL_085D: ldloc.3
  IL_085E: ldloc.s 22
  IL_0860: ldfld 0x04000180  // <>c__DisplayClass26_5::p
  IL_0865: callvirt 0x0A0001A2  // ::get_Item
  IL_086A: ldloc.s 23
  IL_086C: callvirt 0x0A0001D1  // System.Xml.Linq.XContainer::Add
  IL_0871: ldloca.s 21
  IL_0873: call 0x0A0001DE  // ::MoveNext
  IL_0878: brtrue IL_0581
  IL_087D: leave.s IL_088D
  IL_087F: ldloca.s 21
  IL_0881: constrained. 0x1B000053
  IL_0887: callvirt 0x0A000011  // System.IDisposable::Dispose
  IL_088C: endfinally
  IL_088D: ldloc.s 4
  IL_088F: stloc.s 31
  IL_0891: ldloc.s 31
  IL_0893: ldc.i4.s 18
  IL_0895: ldc.i4.6
  IL_0896: ldloc.s 31
  IL_0898: newobj 0x0A0001DF  // AppendInterpolatedStringHandler::.ctor
  IL_089D: stloc.s 32
  IL_089F: ldloca.s 32
  IL_08A1: ldstr 0x70001E3A  // "来宾 "
  IL_08A6: call 0x0A0001E0  // AppendInterpolatedStringHandler::AppendLiteral
  IL_08AB: ldloca.s 32
  IL_08AD: ldloc.s 12
  IL_08AF: ldfld 0x04000179  // <>c__DisplayClass26_0::edit
  IL_08B4: callvirt 0x06000197  // Entry::get_Enemy
  IL_08B9: call 0x0A0001E1  // AppendInterpolatedStringHandler::AppendFormatted
  IL_08BE: ldloca.s 32
  IL_08C0: ldstr 0x7000076F  // "   "
  IL_08C5: call 0x0A0001E0  // AppendInterpolatedStringHandler::AppendLiteral
  IL_08CA: ldloca.s 32
  IL_08CC: ldloc.s 13
  IL_08CE: ldfld 0x0400017B  // <>c__DisplayClass26_1::old
  IL_08D3: call 0x0A0001E1  // AppendInterpolatedStringHandler::AppendFormatted
  IL_08D8: ldloca.s 32
  IL_08DA: ldstr 0x70001E42  // " → "
  IL_08DF: call 0x0A0001E0  // AppendInterpolatedStringHandler::AppendLiteral
  IL_08E4: ldloca.s 32
  IL_08E6: ldloc.s 12
  IL_08E8: ldfld 0x04000179  // <>c__DisplayClass26_0::edit
  IL_08ED: callvirt 0x06000199  // Entry::get_Id
  IL_08F2: call 0x0A0001E1  // AppendInterpolatedStringHandler::AppendFormatted
  IL_08F7: ldloca.s 32
  IL_08F9: ldstr 0x7000076F  // "   "
  IL_08FE: call 0x0A0001E0  // AppendInterpolatedStringHandler::AppendLiteral
  IL_0903: ldloca.s 32
  IL_0905: ldloc.s 12
  IL_0907: ldfld 0x04000179  // <>c__DisplayClass26_0::edit
  IL_090C: callvirt 0x0600019F  // Entry::get_Sync
  IL_0911: brtrue.s IL_091A
  IL_0913: ldstr 0x70001E4A  // "新建"
  IL_0918: br.s IL_091F
  IL_091A: ldstr 0x70001E50  // "同步"
  IL_091F: call 0x0A0001E1  // AppendInterpolatedStringHandler::AppendFormatted
  IL_0924: ldloca.s 32
  IL_0926: ldstr 0x7000076F  // "   "
  IL_092B: call 0x0A0001E0  // AppendInterpolatedStringHandler::AppendLiteral
  IL_0930: ldloca.s 32
  IL_0932: ldloc.s 15
  IL_0934: ldlen
  IL_0935: conv.i4
  IL_0936: call 0x2B00004F  // AppendInterpolatedStringHandler::AppendFormatted
  IL_093B: ldloca.s 32
  IL_093D: ldstr 0x70001E56  // " 句\n"
  IL_0942: call 0x0A0001E0  // AppendInterpolatedStringHandler::AppendLiteral
  IL_0947: ldloca.s 32
  IL_0949: ldstr 0x700006C3  // " / "
  IL_094E: ldloc.s 15
  IL_0950: call 0x0A0001B5  // System.String::Join
  IL_0955: call 0x0A0001E1  // AppendInterpolatedStringHandler::AppendFormatted
  IL_095A: ldloca.s 32
  IL_095C: callvirt 0x0A0001E3  // System.Text.StringBuilder::AppendLine
  IL_0961: pop
  IL_0962: ldloca.s 11
  IL_0964: call 0x0A0001E4  // ::MoveNext
  IL_0969: brtrue IL_028A
  IL_096E: leave.s IL_097E
  IL_0970: ldloca.s 11
  IL_0972: constrained. 0x1B000051
  IL_0978: callvirt 0x0A000011  // System.IDisposable::Dispose
  IL_097D: endfinally
  IL_097E: ldloc.s 4
  IL_0980: ldstr 0x70001E5E  // "\n会同步敌方核心全部配置和同号牌序，保留原掉落。新建时原核心仍保留。台词写入 Data"
  IL_0985: ldarg.0
  IL_0986: ldfld 0x04000035  // RuinaModStudio.StageReview.Roster::speech
  IL_098B: callvirt 0x0A000120  // ::get_Count
  IL_0990: ldc.i4.2
  IL_0991: beq.s IL_099A
  IL_0993: ldstr 0x7000015F  // ""
  IL_0998: br.s IL_099F
  IL_099A: ldstr 0x70001EB6  // " 和现有中文本地化"
  IL_099F: ldstr 0x70001ECA  // "，其他语言请另行翻译。"
  IL_09A4: call 0x0A000119  // System.String::Concat
  IL_09A9: callvirt 0x0A0001E5  // System.Text.StringBuilder::AppendLine
  IL_09AE: pop
  IL_09AF: ldarg.2
  IL_09B0: ldsfld 0x0400016F  // <>c::<>9__26_2
  IL_09B5: dup
  IL_09B6: brtrue.s IL_09CF
  IL_09B8: pop
  IL_09B9: ldsfld 0x04000164  // <>c::<>9
  IL_09BE: ldftn 0x060001B7  // <>c::<Apply>b__26_2
  IL_09C4: newobj 0x0A0001B7  // ::.ctor
  IL_09C9: dup
  IL_09CA: stsfld 0x0400016F  // <>c::<>9__26_2
  IL_09CF: call 0x2B000047  // System.Linq.Enumerable::Select
  IL_09D4: call 0x2B000014  // System.Linq.Enumerable::Distinct
  IL_09D9: call 0x2B000016  // System.Linq.Enumerable::Count
  IL_09DE: ldarg.2
  IL_09DF: callvirt 0x0A0001B6  // ::get_Count
  IL_09E4: bge.s IL_09F3
  IL_09E6: ldloc.s 4
  IL_09E8: ldstr 0x70001EE2  // "注意，有来宾的候选句完全相同。"
  IL_09ED: callvirt 0x0A0001E5  // System.Text.StringBuilder::AppendLine
  IL_09F2: pop
  IL_09F3: ldarg.3
  IL_09F4: brfalse.s IL_0A61
  IL_09F6: ldarg.0
  IL_09F7: ldfld 0x04000033  // RuinaModStudio.StageReview.Roster::stamps
  IL_09FC: callvirt 0x0A0001B8  // ::GetEnumerator
  IL_0A01: stloc.s 5
  IL_0A03: br.s IL_0A33
  IL_0A05: ldloca.s 5
  IL_0A07: call 0x0A0001B9  // ::get_Current
  IL_0A0C: stloc.s 33
  IL_0A0E: ldloca.s 33
  IL_0A10: call 0x0A0001BA  // ::get_Key
  IL_0A15: call 0x06000066  // RuinaModStudio.StageReview.Roster::Stamp
  IL_0A1A: ldloca.s 33
  IL_0A1C: call 0x0A0001BB  // ::get_Value
  IL_0A21: call 0x0A00004C  // System.String::op_Inequality
  IL_0A26: brfalse.s IL_0A33
  IL_0A28: ldstr 0x70001F02  // "文件已变动，已中止。"
  IL_0A2D: newobj 0x0A00016C  // System.IO.IOException::.ctor
  IL_0A32: throw
  IL_0A33: ldloca.s 5
  IL_0A35: call 0x0A0001BC  // ::MoveNext
  IL_0A3A: brtrue.s IL_0A05
  IL_0A3C: leave.s IL_0A4C
  IL_0A3E: ldloca.s 5
  IL_0A40: constrained. 0x1B00004F
  IL_0A46: callvirt 0x0A000011  // System.IDisposable::Dispose
  IL_0A4B: endfinally
  IL_0A4C: ldloc.1
  IL_0A4D: ldstr 0x70001F18  // "Commit"
  IL_0A52: ldc.i4.s 52
  IL_0A54: callvirt 0x0A000127  // System.Type::GetMethod
  IL_0A59: ldloc.2
  IL_0A5A: ldnull
  IL_0A5B: callvirt 0x0A000128  // System.Reflection.MethodBase::Invoke
  IL_0A60: pop
  IL_0A61: ldloc.s 4
  IL_0A63: callvirt 0x0A000021  // System.Object::ToString
  IL_0A68: ret
.eh.fat 2 189 90 279 14 0
.eh.fat 2 1965 94 2059 12 0
.eh.fat 2 1404 771 2175 14 0
.eh.fat 2 645 1771 2416 14 0
.eh.fat 2 2563 59 2622 14 0
.end

.method 0x06000071 RuinaModStudio.StageReview.Roster::<.ctor>g__Get|22_0
.header 0x3013 6 0x11000033
  IL_0000: ldarg.s 4
  IL_0002: ldfld 0x04000171  // <>c__DisplayClass22_0::m
  IL_0007: dup
  IL_0008: brtrue.s IL_000E
  IL_000A: pop
  IL_000B: ldnull
  IL_000C: br.s IL_0019
  IL_000E: ldarg.1
  IL_000F: call 0x0A000058  // System.Xml.Linq.XName::op_Implicit
  IL_0014: call 0x0A00005F  // System.Xml.Linq.XContainer::Element
  IL_0019: stloc.0
  IL_001A: ldloc.0
  IL_001B: brtrue.s IL_0020
  IL_001D: ldnull
  IL_001E: br.s IL_0030
  IL_0020: ldloc.0
  IL_0021: ldstr 0x70000E4F  // "Exist"
  IL_0026: call 0x0A000058  // System.Xml.Linq.XName::op_Implicit
  IL_002B: call 0x0A000059  // System.Xml.Linq.XElement::Attribute
  IL_0030: call 0x0A00005A  // System.Xml.Linq.XAttribute::op_Explicit
  IL_0035: ldstr 0x70000E5B  // "false"
  IL_003A: ldc.i4.5
  IL_003B: call 0x0A000100  // System.String::Equals
  IL_0040: brfalse.s IL_0053
  IL_0042: ldstr 0x70001F26  // "先在清单中启用 "
  IL_0047: ldarg.1
  IL_0048: call 0x0A000088  // System.String::Concat
  IL_004D: newobj 0x0A000195  // System.IO.InvalidDataException::.ctor
  IL_0052: throw
  IL_0053: ldarg.0
  IL_0054: ldloc.0
  IL_0055: brtrue.s IL_005A
  IL_0057: ldnull
  IL_0058: br.s IL_0090
  IL_005A: ldloc.0
  IL_005B: ldstr 0x70000E73  // "Path"
  IL_0060: call 0x0A000058  // System.Xml.Linq.XName::op_Implicit
  IL_0065: call 0x0A00005F  // System.Xml.Linq.XContainer::Element
  IL_006A: dup
  IL_006B: brtrue.s IL_0071
  IL_006D: pop
  IL_006E: ldnull
  IL_006F: br.s IL_0090
  IL_0071: call 0x0A0000F5  // System.Xml.Linq.XElement::get_Value
  IL_0076: callvirt 0x0A00005B  // System.String::Trim
  IL_007B: ldc.i4.2
  IL_007C: newarr 0x01000077  // System.Char
  IL_0081: dup
  IL_0082: ldc.i4.0
  IL_0083: ldc.i4.s 92
  IL_0085: stelem.i2
  IL_0086: dup
  IL_0087: ldc.i4.1
  IL_0088: ldc.i4.s 47
  IL_008A: stelem.i2
  IL_008B: callvirt 0x0A000174  // System.String::TrimStart
  IL_0090: dup
  IL_0091: brtrue.s IL_009F
  IL_0093: pop
  IL_0094: ldstr 0x70000E7D  // "Data/"
  IL_0099: ldarg.2
  IL_009A: call 0x0A000088  // System.String::Concat
  IL_009F: ldarg.3
  IL_00A0: call 0x0600006B  // RuinaModStudio.StageReview.Roster::Fetch
  IL_00A5: ret
.end

.method 0x06000072 RuinaModStudio.StageReview.Roster::<Apply>g__Lookup|26_8
.header 0x3013 3 0x11000034
  IL_0000: newobj 0x060001CD  // <>c__DisplayClass26_6::.ctor
  IL_0005: stloc.0
  IL_0006: ldloc.0
  IL_0007: ldarg.1
  IL_0008: stfld 0x04000181  // <>c__DisplayClass26_6::book
  IL_000D: ldarg.0
  IL_000E: ldfld 0x04000032  // RuinaModStudio.StageReview.Roster::docs
  IL_0013: ldarg.2
  IL_0014: ldfld 0x04000180  // <>c__DisplayClass26_5::p
  IL_0019: callvirt 0x0A0001A2  // ::get_Item
  IL_001E: ldstr 0x7000023F  // "Character"
  IL_0023: call 0x0A000058  // System.Xml.Linq.XName::op_Implicit
  IL_0028: callvirt 0x0A000060  // System.Xml.Linq.XContainer::Elements
  IL_002D: ldloc.0
  IL_002E: ldftn 0x060001CE  // <>c__DisplayClass26_6::<Apply>b__11
  IL_0034: newobj 0x0A000061  // ::.ctor
  IL_0039: call 0x2B00004D  // System.Linq.Enumerable::SingleOrDefault
  IL_003E: ret
.end

.method 0x06000183 Choice::.ctor
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x0400015C  // Choice::<Id>k__BackingField
  IL_0007: ldarg.0
  IL_0008: ldarg.2
  IL_0009: stfld 0x0400015D  // Choice::<Book>k__BackingField
  IL_000E: ldarg.0
  IL_000F: ldarg.3
  IL_0010: stfld 0x0400015E  // Choice::<Name>k__BackingField
  IL_0015: ldarg.0
  IL_0016: call 0x0A00001A  // System.Object::.ctor
  IL_001B: ret
.end

.method 0x06000184 Choice::get_EqualityContract
.header 0x2 8 0x0
  IL_0000: ldtoken 0x0200002F  // Choice
  IL_0005: call 0x0A000126  // System.Type::GetTypeFromHandle
  IL_000A: ret
.end

.method 0x06000185 Choice::get_Id
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x0400015C  // Choice::<Id>k__BackingField
  IL_0006: ret
.end

.method 0x06000186 Choice::set_Id
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x0400015C  // Choice::<Id>k__BackingField
  IL_0007: ret
.end

.method 0x06000187 Choice::get_Book
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x0400015D  // Choice::<Book>k__BackingField
  IL_0006: ret
.end

.method 0x06000188 Choice::set_Book
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x0400015D  // Choice::<Book>k__BackingField
  IL_0007: ret
.end

.method 0x06000189 Choice::get_Name
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x0400015E  // Choice::<Name>k__BackingField
  IL_0006: ret
.end

.method 0x0600018A Choice::set_Name
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x0400015E  // Choice::<Name>k__BackingField
  IL_0007: ret
.end

.method 0x0600018B Choice::ToString
.header 0x3013 2 0x11000035
  IL_0000: newobj 0x0A0001E6  // System.Text.StringBuilder::.ctor
  IL_0005: stloc.0
  IL_0006: ldloc.0
  IL_0007: ldstr 0x7000443E  // "Choice"
  IL_000C: callvirt 0x0A0001E7  // System.Text.StringBuilder::Append
  IL_0011: pop
  IL_0012: ldloc.0
  IL_0013: ldstr 0x70001F42  // " { "
  IL_0018: callvirt 0x0A0001E7  // System.Text.StringBuilder::Append
  IL_001D: pop
  IL_001E: ldarg.0
  IL_001F: ldloc.0
  IL_0020: call 0x0600018C  // Choice::PrintMembers
  IL_0025: brfalse.s IL_0030
  IL_0027: ldloc.0
  IL_0028: ldc.i4.s 32
  IL_002A: callvirt 0x0A0001E8  // System.Text.StringBuilder::Append
  IL_002F: pop
  IL_0030: ldloc.0
  IL_0031: ldc.i4.s 125
  IL_0033: callvirt 0x0A0001E8  // System.Text.StringBuilder::Append
  IL_0038: pop
  IL_0039: ldloc.0
  IL_003A: callvirt 0x0A000021  // System.Object::ToString
  IL_003F: ret
.end

.method 0x0600018C Choice::PrintMembers
.header 0x3013 2 0x0
  IL_0000: call 0x0A0001E9  // System.Runtime.CompilerServices.RuntimeHelpers::EnsureSufficientExecutionStack
  IL_0005: ldarg.1
  IL_0006: ldstr 0x7000444C  // "Id = "
  IL_000B: callvirt 0x0A0001E7  // System.Text.StringBuilder::Append
  IL_0010: pop
  IL_0011: ldarg.1
  IL_0012: ldarg.0
  IL_0013: call 0x06000185  // Choice::get_Id
  IL_0018: callvirt 0x0A0001EA  // System.Text.StringBuilder::Append
  IL_001D: pop
  IL_001E: ldarg.1
  IL_001F: ldstr 0x70004458  // ", Book = "
  IL_0024: callvirt 0x0A0001E7  // System.Text.StringBuilder::Append
  IL_0029: pop
  IL_002A: ldarg.1
  IL_002B: ldarg.0
  IL_002C: call 0x06000187  // Choice::get_Book
  IL_0031: callvirt 0x0A0001EA  // System.Text.StringBuilder::Append
  IL_0036: pop
  IL_0037: ldarg.1
  IL_0038: ldstr 0x7000446C  // ", Name = "
  IL_003D: callvirt 0x0A0001E7  // System.Text.StringBuilder::Append
  IL_0042: pop
  IL_0043: ldarg.1
  IL_0044: ldarg.0
  IL_0045: call 0x06000189  // Choice::get_Name
  IL_004A: callvirt 0x0A0001EA  // System.Text.StringBuilder::Append
  IL_004F: pop
  IL_0050: ldc.i4.1
  IL_0051: ret
.end

.method 0x0600018D Choice::op_Inequality
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: call 0x0600018E  // Choice::op_Equality
  IL_0007: ldc.i4.0
  IL_0008: ceq
  IL_000A: ret
.end

.method 0x0600018E Choice::op_Equality
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: beq.s IL_0011
  IL_0004: ldarg.0
  IL_0005: brfalse.s IL_000F
  IL_0007: ldarg.0
  IL_0008: ldarg.1
  IL_0009: callvirt 0x06000191  // Choice::Equals
  IL_000E: ret
  IL_000F: ldc.i4.0
  IL_0010: ret
  IL_0011: ldc.i4.1
  IL_0012: ret
.end

.method 0x0600018F Choice::GetHashCode
.header 0x3013 3 0x0
  IL_0000: call 0x0A0001EB  // ::get_Default
  IL_0005: ldarg.0
  IL_0006: call 0x06000184  // Choice::get_EqualityContract
  IL_000B: callvirt 0x0A0001EC  // ::GetHashCode
  IL_0010: ldc.i4 -1521134295
  IL_0015: mul
  IL_0016: call 0x0A0001F1  // ::get_Default
  IL_001B: ldarg.0
  IL_001C: ldfld 0x0400015C  // Choice::<Id>k__BackingField
  IL_0021: callvirt 0x0A0001F2  // ::GetHashCode
  IL_0026: add
  IL_0027: ldc.i4 -1521134295
  IL_002C: mul
  IL_002D: call 0x0A0001F1  // ::get_Default
  IL_0032: ldarg.0
  IL_0033: ldfld 0x0400015D  // Choice::<Book>k__BackingField
  IL_0038: callvirt 0x0A0001F2  // ::GetHashCode
  IL_003D: add
  IL_003E: ldc.i4 -1521134295
  IL_0043: mul
  IL_0044: call 0x0A0001F1  // ::get_Default
  IL_0049: ldarg.0
  IL_004A: ldfld 0x0400015E  // Choice::<Name>k__BackingField
  IL_004F: callvirt 0x0A0001F2  // ::GetHashCode
  IL_0054: add
  IL_0055: ret
.end

.method 0x06000190 Choice::Equals
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: isinst 0x0200002F  // Choice
  IL_0007: call 0x06000191  // Choice::Equals
  IL_000C: ret
.end

.method 0x06000191 Choice::Equals
.header 0x3013 3 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: beq.s IL_0063
  IL_0004: ldarg.1
  IL_0005: brfalse.s IL_0061
  IL_0007: ldarg.0
  IL_0008: call 0x06000184  // Choice::get_EqualityContract
  IL_000D: ldarg.1
  IL_000E: callvirt 0x06000184  // Choice::get_EqualityContract
  IL_0013: call 0x0A0001F3  // System.Type::op_Equality
  IL_0018: brfalse.s IL_0061
  IL_001A: call 0x0A0001F1  // ::get_Default
  IL_001F: ldarg.0
  IL_0020: ldfld 0x0400015C  // Choice::<Id>k__BackingField
  IL_0025: ldarg.1
  IL_0026: ldfld 0x0400015C  // Choice::<Id>k__BackingField
  IL_002B: callvirt 0x0A0001F6  // ::Equals
  IL_0030: brfalse.s IL_0061
  IL_0032: call 0x0A0001F1  // ::get_Default
  IL_0037: ldarg.0
  IL_0038: ldfld 0x0400015D  // Choice::<Book>k__BackingField
  IL_003D: ldarg.1
  IL_003E: ldfld 0x0400015D  // Choice::<Book>k__BackingField
  IL_0043: callvirt 0x0A0001F6  // ::Equals
  IL_0048: brfalse.s IL_0061
  IL_004A: call 0x0A0001F1  // ::get_Default
  IL_004F: ldarg.0
  IL_0050: ldfld 0x0400015E  // Choice::<Name>k__BackingField
  IL_0055: ldarg.1
  IL_0056: ldfld 0x0400015E  // Choice::<Name>k__BackingField
  IL_005B: callvirt 0x0A0001F6  // ::Equals
  IL_0060: ret
  IL_0061: ldc.i4.0
  IL_0062: ret
  IL_0063: ldc.i4.1
  IL_0064: ret
.end

.method 0x06000192 Choice::<Clone>$
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: newobj 0x06000193  // Choice::.ctor
  IL_0006: ret
.end

.method 0x06000193 Choice::.ctor
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x0A00001A  // System.Object::.ctor
  IL_0006: ldarg.0
  IL_0007: ldarg.1
  IL_0008: ldfld 0x0400015C  // Choice::<Id>k__BackingField
  IL_000D: stfld 0x0400015C  // Choice::<Id>k__BackingField
  IL_0012: ldarg.0
  IL_0013: ldarg.1
  IL_0014: ldfld 0x0400015D  // Choice::<Book>k__BackingField
  IL_0019: stfld 0x0400015D  // Choice::<Book>k__BackingField
  IL_001E: ldarg.0
  IL_001F: ldarg.1
  IL_0020: ldfld 0x0400015E  // Choice::<Name>k__BackingField
  IL_0025: stfld 0x0400015E  // Choice::<Name>k__BackingField
  IL_002A: ret
.end

.method 0x06000194 Choice::Deconstruct
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: ldarg.0
  IL_0002: call 0x06000185  // Choice::get_Id
  IL_0007: stind.ref
  IL_0008: ldarg.2
  IL_0009: ldarg.0
  IL_000A: call 0x06000187  // Choice::get_Book
  IL_000F: stind.ref
  IL_0010: ldarg.3
  IL_0011: ldarg.0
  IL_0012: call 0x06000189  // Choice::get_Name
  IL_0017: stind.ref
  IL_0018: ret
.end

.method 0x06000195 Entry::.ctor
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x0400015F  // Entry::<Enemy>k__BackingField
  IL_0007: ldarg.0
  IL_0008: ldarg.2
  IL_0009: stfld 0x04000160  // Entry::<Id>k__BackingField
  IL_000E: ldarg.0
  IL_000F: ldarg.3
  IL_0010: stfld 0x04000161  // Entry::<Event>k__BackingField
  IL_0015: ldarg.0
  IL_0016: ldarg.s 4
  IL_0018: stfld 0x04000162  // Entry::<Line>k__BackingField
  IL_001D: ldarg.0
  IL_001E: ldarg.s 5
  IL_0020: stfld 0x04000163  // Entry::<Sync>k__BackingField
  IL_0025: ldarg.0
  IL_0026: call 0x0A00001A  // System.Object::.ctor
  IL_002B: ret
.end

.method 0x06000196 Entry::get_EqualityContract
.header 0x2 8 0x0
  IL_0000: ldtoken 0x02000030  // Entry
  IL_0005: call 0x0A000126  // System.Type::GetTypeFromHandle
  IL_000A: ret
.end

.method 0x06000197 Entry::get_Enemy
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x0400015F  // Entry::<Enemy>k__BackingField
  IL_0006: ret
.end

.method 0x06000198 Entry::set_Enemy
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x0400015F  // Entry::<Enemy>k__BackingField
  IL_0007: ret
.end

.method 0x06000199 Entry::get_Id
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04000160  // Entry::<Id>k__BackingField
  IL_0006: ret
.end

.method 0x0600019A Entry::set_Id
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x04000160  // Entry::<Id>k__BackingField
  IL_0007: ret
.end

.method 0x0600019B Entry::get_Event
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04000161  // Entry::<Event>k__BackingField
  IL_0006: ret
.end

.method 0x0600019C Entry::set_Event
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x04000161  // Entry::<Event>k__BackingField
  IL_0007: ret
.end

.method 0x0600019D Entry::get_Line
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04000162  // Entry::<Line>k__BackingField
  IL_0006: ret
.end

.method 0x0600019E Entry::set_Line
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x04000162  // Entry::<Line>k__BackingField
  IL_0007: ret
.end

.method 0x0600019F Entry::get_Sync
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04000163  // Entry::<Sync>k__BackingField
  IL_0006: ret
.end

.method 0x060001A0 Entry::set_Sync
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: stfld 0x04000163  // Entry::<Sync>k__BackingField
  IL_0007: ret
.end

.method 0x060001A1 Entry::ToString
.header 0x3013 2 0x11000035
  IL_0000: newobj 0x0A0001E6  // System.Text.StringBuilder::.ctor
  IL_0005: stloc.0
  IL_0006: ldloc.0
  IL_0007: ldstr 0x70004480  // "Entry"
  IL_000C: callvirt 0x0A0001E7  // System.Text.StringBuilder::Append
  IL_0011: pop
  IL_0012: ldloc.0
  IL_0013: ldstr 0x70001F42  // " { "
  IL_0018: callvirt 0x0A0001E7  // System.Text.StringBuilder::Append
  IL_001D: pop
  IL_001E: ldarg.0
  IL_001F: ldloc.0
  IL_0020: call 0x060001A2  // Entry::PrintMembers
  IL_0025: brfalse.s IL_0030
  IL_0027: ldloc.0
  IL_0028: ldc.i4.s 32
  IL_002A: callvirt 0x0A0001E8  // System.Text.StringBuilder::Append
  IL_002F: pop
  IL_0030: ldloc.0
  IL_0031: ldc.i4.s 125
  IL_0033: callvirt 0x0A0001E8  // System.Text.StringBuilder::Append
  IL_0038: pop
  IL_0039: ldloc.0
  IL_003A: callvirt 0x0A000021  // System.Object::ToString
  IL_003F: ret
.end

.method 0x060001A2 Entry::PrintMembers
.header 0x3013 2 0x11000057
  IL_0000: call 0x0A0001E9  // System.Runtime.CompilerServices.RuntimeHelpers::EnsureSufficientExecutionStack
  IL_0005: ldarg.1
  IL_0006: ldstr 0x7000448C  // "Enemy = "
  IL_000B: callvirt 0x0A0001E7  // System.Text.StringBuilder::Append
  IL_0010: pop
  IL_0011: ldarg.1
  IL_0012: ldarg.0
  IL_0013: call 0x06000197  // Entry::get_Enemy
  IL_0018: callvirt 0x0A0001EA  // System.Text.StringBuilder::Append
  IL_001D: pop
  IL_001E: ldarg.1
  IL_001F: ldstr 0x7000449E  // ", Id = "
  IL_0024: callvirt 0x0A0001E7  // System.Text.StringBuilder::Append
  IL_0029: pop
  IL_002A: ldarg.1
  IL_002B: ldarg.0
  IL_002C: call 0x06000199  // Entry::get_Id
  IL_0031: callvirt 0x0A0001EA  // System.Text.StringBuilder::Append
  IL_0036: pop
  IL_0037: ldarg.1
  IL_0038: ldstr 0x700044AE  // ", Event = "
  IL_003D: callvirt 0x0A0001E7  // System.Text.StringBuilder::Append
  IL_0042: pop
  IL_0043: ldarg.1
  IL_0044: ldarg.0
  IL_0045: call 0x0600019B  // Entry::get_Event
  IL_004A: callvirt 0x0A0001EA  // System.Text.StringBuilder::Append
  IL_004F: pop
  IL_0050: ldarg.1
  IL_0051: ldstr 0x700044C4  // ", Line = "
  IL_0056: callvirt 0x0A0001E7  // System.Text.StringBuilder::Append
  IL_005B: pop
  IL_005C: ldarg.1
  IL_005D: ldarg.0
  IL_005E: call 0x0600019D  // Entry::get_Line
  IL_0063: callvirt 0x0A0001EA  // System.Text.StringBuilder::Append
  IL_0068: pop
  IL_0069: ldarg.1
  IL_006A: ldstr 0x700044D8  // ", Sync = "
  IL_006F: callvirt 0x0A0001E7  // System.Text.StringBuilder::Append
  IL_0074: pop
  IL_0075: ldarg.1
  IL_0076: ldarg.0
  IL_0077: call 0x0600019F  // Entry::get_Sync
  IL_007C: stloc.0
  IL_007D: ldloca.s 0
  IL_007F: constrained. 0x010000AB  // System.Boolean
  IL_0085: callvirt 0x0A000021  // System.Object::ToString
  IL_008A: callvirt 0x0A0001E7  // System.Text.StringBuilder::Append
  IL_008F: pop
  IL_0090: ldc.i4.1
  IL_0091: ret
.end

.method 0x060001A3 Entry::op_Inequality
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: call 0x060001A4  // Entry::op_Equality
  IL_0007: ldc.i4.0
  IL_0008: ceq
  IL_000A: ret
.end

.method 0x060001A4 Entry::op_Equality
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: beq.s IL_0011
  IL_0004: ldarg.0
  IL_0005: brfalse.s IL_000F
  IL_0007: ldarg.0
  IL_0008: ldarg.1
  IL_0009: callvirt 0x060001A7  // Entry::Equals
  IL_000E: ret
  IL_000F: ldc.i4.0
  IL_0010: ret
  IL_0011: ldc.i4.1
  IL_0012: ret
.end

.method 0x060001A5 Entry::GetHashCode
.header 0x3013 3 0x0
  IL_0000: call 0x0A0001EB  // ::get_Default
  IL_0005: ldarg.0
  IL_0006: call 0x06000196  // Entry::get_EqualityContract
  IL_000B: callvirt 0x0A0001EC  // ::GetHashCode
  IL_0010: ldc.i4 -1521134295
  IL_0015: mul
  IL_0016: call 0x0A0001F1  // ::get_Default
  IL_001B: ldarg.0
  IL_001C: ldfld 0x0400015F  // Entry::<Enemy>k__BackingField
  IL_0021: callvirt 0x0A0001F2  // ::GetHashCode
  IL_0026: add
  IL_0027: ldc.i4 -1521134295
  IL_002C: mul
  IL_002D: call 0x0A0001F1  // ::get_Default
  IL_0032: ldarg.0
  IL_0033: ldfld 0x04000160  // Entry::<Id>k__BackingField
  IL_0038: callvirt 0x0A0001F2  // ::GetHashCode
  IL_003D: add
  IL_003E: ldc.i4 -1521134295
  IL_0043: mul
  IL_0044: call 0x0A0001F1  // ::get_Default
  IL_0049: ldarg.0
  IL_004A: ldfld 0x04000161  // Entry::<Event>k__BackingField
  IL_004F: callvirt 0x0A0001F2  // ::GetHashCode
  IL_0054: add
  IL_0055: ldc.i4 -1521134295
  IL_005A: mul
  IL_005B: call 0x0A0001F1  // ::get_Default
  IL_0060: ldarg.0
  IL_0061: ldfld 0x04000162  // Entry::<Line>k__BackingField
  IL_0066: callvirt 0x0A0001F2  // ::GetHashCode
  IL_006B: add
  IL_006C: ldc.i4 -1521134295
  IL_0071: mul
  IL_0072: call 0x0A00026C  // ::get_Default
  IL_0077: ldarg.0
  IL_0078: ldfld 0x04000163  // Entry::<Sync>k__BackingField
  IL_007D: callvirt 0x0A00026D  // ::GetHashCode
  IL_0082: add
  IL_0083: ret
.end

.method 0x060001A6 Entry::Equals
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: isinst 0x02000030  // Entry
  IL_0007: call 0x060001A7  // Entry::Equals
  IL_000C: ret
.end

.method 0x060001A7 Entry::Equals
.header 0x3013 3 0x0
  IL_0000: ldarg.0
  IL_0001: ldarg.1
  IL_0002: beq IL_0099
  IL_0007: ldarg.1
  IL_0008: brfalse IL_0097
  IL_000D: ldarg.0
  IL_000E: call 0x06000196  // Entry::get_EqualityContract
  IL_0013: ldarg.1
  IL_0014: callvirt 0x06000196  // Entry::get_EqualityContract
  IL_0019: call 0x0A0001F3  // System.Type::op_Equality
  IL_001E: brfalse.s IL_0097
  IL_0020: call 0x0A0001F1  // ::get_Default
  IL_0025: ldarg.0
  IL_0026: ldfld 0x0400015F  // Entry::<Enemy>k__BackingField
  IL_002B: ldarg.1
  IL_002C: ldfld 0x0400015F  // Entry::<Enemy>k__BackingField
  IL_0031: callvirt 0x0A0001F6  // ::Equals
  IL_0036: brfalse.s IL_0097
  IL_0038: call 0x0A0001F1  // ::get_Default
  IL_003D: ldarg.0
  IL_003E: ldfld 0x04000160  // Entry::<Id>k__BackingField
  IL_0043: ldarg.1
  IL_0044: ldfld 0x04000160  // Entry::<Id>k__BackingField
  IL_0049: callvirt 0x0A0001F6  // ::Equals
  IL_004E: brfalse.s IL_0097
  IL_0050: call 0x0A0001F1  // ::get_Default
  IL_0055: ldarg.0
  IL_0056: ldfld 0x04000161  // Entry::<Event>k__BackingField
  IL_005B: ldarg.1
  IL_005C: ldfld 0x04000161  // Entry::<Event>k__BackingField
  IL_0061: callvirt 0x0A0001F6  // ::Equals
  IL_0066: brfalse.s IL_0097
  IL_0068: call 0x0A0001F1  // ::get_Default
  IL_006D: ldarg.0
  IL_006E: ldfld 0x04000162  // Entry::<Line>k__BackingField
  IL_0073: ldarg.1
  IL_0074: ldfld 0x04000162  // Entry::<Line>k__BackingField
  IL_0079: callvirt 0x0A0001F6  // ::Equals
  IL_007E: brfalse.s IL_0097
  IL_0080: call 0x0A00026C  // ::get_Default
  IL_0085: ldarg.0
  IL_0086: ldfld 0x04000163  // Entry::<Sync>k__BackingField
  IL_008B: ldarg.1
  IL_008C: ldfld 0x04000163  // Entry::<Sync>k__BackingField
  IL_0091: callvirt 0x0A00026E  // ::Equals
  IL_0096: ret
  IL_0097: ldc.i4.0
  IL_0098: ret
  IL_0099: ldc.i4.1
  IL_009A: ret
.end

.method 0x060001A8 Entry::<Clone>$
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: newobj 0x060001A9  // Entry::.ctor
  IL_0006: ret
.end

.method 0x060001A9 Entry::.ctor
.header 0x3013 2 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x0A00001A  // System.Object::.ctor
  IL_0006: ldarg.0
  IL_0007: ldarg.1
  IL_0008: ldfld 0x0400015F  // Entry::<Enemy>k__BackingField
  IL_000D: stfld 0x0400015F  // Entry::<Enemy>k__BackingField
  IL_0012: ldarg.0
  IL_0013: ldarg.1
  IL_0014: ldfld 0x04000160  // Entry::<Id>k__BackingField
  IL_0019: stfld 0x04000160  // Entry::<Id>k__BackingField
  IL_001E: ldarg.0
  IL_001F: ldarg.1
  IL_0020: ldfld 0x04000161  // Entry::<Event>k__BackingField
  IL_0025: stfld 0x04000161  // Entry::<Event>k__BackingField
  IL_002A: ldarg.0
  IL_002B: ldarg.1
  IL_002C: ldfld 0x04000162  // Entry::<Line>k__BackingField
  IL_0031: stfld 0x04000162  // Entry::<Line>k__BackingField
  IL_0036: ldarg.0
  IL_0037: ldarg.1
  IL_0038: ldfld 0x04000163  // Entry::<Sync>k__BackingField
  IL_003D: stfld 0x04000163  // Entry::<Sync>k__BackingField
  IL_0042: ret
.end

.method 0x060001AA Entry::Deconstruct
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: ldarg.0
  IL_0002: call 0x06000197  // Entry::get_Enemy
  IL_0007: stind.ref
  IL_0008: ldarg.2
  IL_0009: ldarg.0
  IL_000A: call 0x06000199  // Entry::get_Id
  IL_000F: stind.ref
  IL_0010: ldarg.3
  IL_0011: ldarg.0
  IL_0012: call 0x0600019B  // Entry::get_Event
  IL_0017: stind.ref
  IL_0018: ldarg.s 4
  IL_001A: ldarg.0
  IL_001B: call 0x0600019D  // Entry::get_Line
  IL_0020: stind.ref
  IL_0021: ldarg.s 5
  IL_0023: ldarg.0
  IL_0024: call 0x0600019F  // Entry::get_Sync
  IL_0029: stind.i1
  IL_002A: ret
.end

.method 0x060001AB <>c::.cctor
.header 0x2 8 0x0
  IL_0000: newobj 0x060001AC  // <>c::.ctor
  IL_0005: stsfld 0x04000164  // <>c::<>9
  IL_000A: ret
.end

.method 0x060001AC <>c::.ctor
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x0A00001A  // System.Object::.ctor
  IL_0006: ret
.end

.method 0x060001AD <>c::<.ctor>b__22_1
.header 0x3013 2 0x11000058
  IL_0000: ldarg.1
  IL_0001: call 0x0A000175  // System.IO.Path::GetExtension
  IL_0006: callvirt 0x0A000176  // System.String::ToLowerInvariant
  IL_000B: stloc.0
  IL_000C: ldloc.0
  IL_000D: ldstr 0x700044EC  // ".txt"
  IL_0012: call 0x0A00004A  // System.String::op_Equality
  IL_0017: brtrue.s IL_0026
  IL_0019: ldloc.0
  IL_001A: ldstr 0x700044F6  // ".xml"
  IL_001F: call 0x0A00004A  // System.String::op_Equality
  IL_0024: brfalse.s IL_002A
  IL_0026: ldc.i4.1
  IL_0027: stloc.1
  IL_0028: br.s IL_002C
  IL_002A: ldc.i4.0
  IL_002B: stloc.1
  IL_002C: ldloc.1
  IL_002D: ret
.end

.method 0x060001AE <>c::<.ctor>b__22_2
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: callvirt 0x0A00026F  // System.Xml.Linq.XAttribute::get_Name
  IL_0006: callvirt 0x0A0001C3  // System.Xml.Linq.XName::get_LocalName
  IL_000B: ldstr 0x70003A92  // "pid"
  IL_0010: ldc.i4.5
  IL_0011: callvirt 0x0A0001A5  // System.String::Equals
  IL_0016: brfalse.s IL_002E
  IL_0018: ldarg.1
  IL_0019: callvirt 0x0A00018A  // System.Xml.Linq.XAttribute::get_Value
  IL_001E: callvirt 0x0A00005B  // System.String::Trim
  IL_0023: ldstr 0x7000015F  // ""
  IL_0028: call 0x0A00004C  // System.String::op_Inequality
  IL_002D: ret
  IL_002E: ldc.i4.0
  IL_002F: ret
.end

.method 0x060001AF <>c::<Suggest>b__23_0
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: call 0x0A000270  // System.Int32::Parse
  IL_0006: ret
.end

.method 0x060001B0 <>c::<Suggest>b__23_1
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: ldc.i4 1000000000
  IL_0006: clt
  IL_0008: ret
.end

.method 0x060001B1 <>c::<Describe>b__24_0
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: callvirt 0x0A0000F5  // System.Xml.Linq.XElement::get_Value
  IL_0006: ret
.end

.method 0x060001B2 <>c::<Describe>b__24_1
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: callvirt 0x0A0000F5  // System.Xml.Linq.XElement::get_Value
  IL_0006: ret
.end

.method 0x060001B3 <>c::<Lines>b__25_2
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: callvirt 0x0A0000F5  // System.Xml.Linq.XElement::get_Value
  IL_0006: ret
.end

.method 0x060001B4 <>c::<Apply>b__26_0
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: callvirt 0x06000197  // Entry::get_Enemy
  IL_0006: ret
.end

.method 0x060001B5 <>c::<Apply>b__26_1
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: callvirt 0x06000199  // Entry::get_Id
  IL_0006: ret
.end

.method 0x060001B6 <>c::<Apply>b__26_13
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: callvirt 0x0A00026F  // System.Xml.Linq.XAttribute::get_Name
  IL_0006: ldstr 0x700005EB  // "ID"
  IL_000B: call 0x0A000058  // System.Xml.Linq.XName::op_Implicit
  IL_0010: call 0x0A00019B  // System.Xml.Linq.XName::op_Inequality
  IL_0015: ret
.end

.method 0x060001B7 <>c::<Apply>b__26_2
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: callvirt 0x0600019D  // Entry::get_Line
  IL_0006: callvirt 0x0A00005B  // System.String::Trim
  IL_000B: ret
.end

.method 0x060001B8 <>c__DisplayClass19_0::.ctor
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x0A00001A  // System.Object::.ctor
  IL_0006: ret
.end

.method 0x060001B9 <>c__DisplayClass19_0::<One>b__0
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: call 0x06000067  // RuinaModStudio.StageReview.Roster::Id
  IL_0006: ldarg.0
  IL_0007: ldfld 0x04000170  // <>c__DisplayClass19_0::id
  IL_000C: call 0x0A00004A  // System.String::op_Equality
  IL_0011: ret
.end

.method 0x060001BA <>c__DisplayClass22_1::.ctor
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x0A00001A  // System.Object::.ctor
  IL_0006: ret
.end

.method 0x060001BB <>c__DisplayClass22_1::<.ctor>b__3
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: call 0x06000067  // RuinaModStudio.StageReview.Roster::Id
  IL_0006: ldarg.0
  IL_0007: ldfld 0x04000172  // <>c__DisplayClass22_1::b
  IL_000C: call 0x06000067  // RuinaModStudio.StageReview.Roster::Id
  IL_0011: call 0x0A00004A  // System.String::op_Equality
  IL_0016: ret
.end

.method 0x060001BC <>c__DisplayClass23_0::.ctor
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x0A00001A  // System.Object::.ctor
  IL_0006: ret
.end

.method 0x060001BD <>c__DisplayClass23_0::<Suggest>b__2
.header 0x3013 3 0x11000026
  IL_0000: br.s IL_0012
  IL_0002: ldarg.0
  IL_0003: ldfld 0x04000173  // <>c__DisplayClass23_0::n
  IL_0008: stloc.0
  IL_0009: ldarg.0
  IL_000A: ldloc.0
  IL_000B: ldc.i4.1
  IL_000C: add
  IL_000D: stfld 0x04000173  // <>c__DisplayClass23_0::n
  IL_0012: ldarg.0
  IL_0013: ldfld 0x04000174  // <>c__DisplayClass23_0::<>4__this
  IL_0018: ldfld 0x04000034  // RuinaModStudio.StageReview.Roster::occupied
  IL_001D: ldarg.0
  IL_001E: ldflda 0x04000173  // <>c__DisplayClass23_0::n
  IL_0023: call 0x0A00018F  // System.Int32::ToString
  IL_0028: callvirt 0x0A0001CB  // ::Contains
  IL_002D: brtrue.s IL_0002
  IL_002F: ldarg.0
  IL_0030: ldfld 0x04000173  // <>c__DisplayClass23_0::n
  IL_0035: stloc.0
  IL_0036: ldarg.0
  IL_0037: ldloc.0
  IL_0038: ldc.i4.1
  IL_0039: add
  IL_003A: stfld 0x04000173  // <>c__DisplayClass23_0::n
  IL_003F: ldloca.s 0
  IL_0041: call 0x0A00018F  // System.Int32::ToString
  IL_0046: ret
.end

.method 0x060001BE <>c__DisplayClass25_0::.ctor
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x0A00001A  // System.Object::.ctor
  IL_0006: ret
.end

.method 0x060001BF <>c__DisplayClass25_0::<Lines>b__0
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: call 0x06000067  // RuinaModStudio.StageReview.Roster::Id
  IL_0006: ldarg.0
  IL_0007: ldfld 0x04000175  // <>c__DisplayClass25_0::book
  IL_000C: call 0x0A00004A  // System.String::op_Equality
  IL_0011: ret
.end

.method 0x060001C0 <>c__DisplayClass25_0::<Lines>b__1
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: call 0x06000067  // RuinaModStudio.StageReview.Roster::Id
  IL_0006: ldarg.0
  IL_0007: ldfld 0x04000176  // <>c__DisplayClass25_0::evt
  IL_000C: call 0x0A00004A  // System.String::op_Equality
  IL_0011: ret
.end

.method 0x060001C1 <>c__DisplayClass26_0::.ctor
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x0A00001A  // System.Object::.ctor
  IL_0006: ret
.end

.method 0x060001C2 <>c__DisplayClass26_0::<Apply>b__3
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: callvirt 0x06000185  // Choice::get_Id
  IL_0006: ldarg.0
  IL_0007: ldfld 0x04000179  // <>c__DisplayClass26_0::edit
  IL_000C: callvirt 0x06000197  // Entry::get_Enemy
  IL_0011: call 0x0A00004A  // System.String::op_Equality
  IL_0016: ret
.end

.method 0x060001C3 <>c__DisplayClass26_0::<Apply>b__10
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: call 0x06000067  // RuinaModStudio.StageReview.Roster::Id
  IL_0006: ldarg.0
  IL_0007: ldfld 0x04000179  // <>c__DisplayClass26_0::edit
  IL_000C: callvirt 0x0600019B  // Entry::get_Event
  IL_0011: call 0x0A00004A  // System.String::op_Equality
  IL_0016: ret
.end

.method 0x060001C4 <>c__DisplayClass26_1::.ctor
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x0A00001A  // System.Object::.ctor
  IL_0006: ret
.end

.method 0x060001C5 <>c__DisplayClass26_1::<Apply>b__4
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: callvirt 0x0A0000F5  // System.Xml.Linq.XElement::get_Value
  IL_0006: callvirt 0x0A00005B  // System.String::Trim
  IL_000B: ldarg.0
  IL_000C: ldfld 0x0400017B  // <>c__DisplayClass26_1::old
  IL_0011: call 0x0A00004A  // System.String::op_Equality
  IL_0016: ret
.end

.method 0x060001C6 <>c__DisplayClass26_1::<Apply>b__9
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: call 0x06000067  // RuinaModStudio.StageReview.Roster::Id
  IL_0006: ldarg.0
  IL_0007: ldfld 0x0400017B  // <>c__DisplayClass26_1::old
  IL_000C: call 0x0A00004A  // System.String::op_Equality
  IL_0011: ret
.end

.method 0x060001C7 <>c__DisplayClass26_2::.ctor
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x0A00001A  // System.Object::.ctor
  IL_0006: ret
.end

.method 0x060001C8 <>c__DisplayClass26_2::<Apply>b__5
.header 0x3013 3 0x11000059
  IL_0000: newobj 0x060001C9  // <>c__DisplayClass26_3::.ctor
  IL_0005: stloc.0
  IL_0006: ldloc.0
  IL_0007: ldarg.1
  IL_0008: stfld 0x0400017E  // <>c__DisplayClass26_3::e
  IL_000D: ldarg.0
  IL_000E: ldfld 0x0400017D  // <>c__DisplayClass26_2::copy
  IL_0013: ldloc.0
  IL_0014: ldfld 0x0400017E  // <>c__DisplayClass26_3::e
  IL_0019: callvirt 0x0A00019A  // System.Xml.Linq.XElement::get_Name
  IL_001E: callvirt 0x0A000271  // System.Xml.Linq.XElement::DescendantsAndSelf
  IL_0023: ldloc.0
  IL_0024: ldftn 0x060001CA  // <>c__DisplayClass26_3::<Apply>b__6
  IL_002A: newobj 0x0A000061  // ::.ctor
  IL_002F: call 0x2B00003F  // System.Linq.Enumerable::Any
  IL_0034: ldc.i4.0
  IL_0035: ceq
  IL_0037: ret
.end

.method 0x060001C9 <>c__DisplayClass26_3::.ctor
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x0A00001A  // System.Object::.ctor
  IL_0006: ret
.end

.method 0x060001CA <>c__DisplayClass26_3::<Apply>b__6
.header 0x3013 3 0x1100005a
  IL_0000: newobj 0x060001CB  // <>c__DisplayClass26_4::.ctor
  IL_0005: stloc.0
  IL_0006: ldloc.0
  IL_0007: ldarg.1
  IL_0008: stfld 0x0400017F  // <>c__DisplayClass26_4::s
  IL_000D: ldarg.0
  IL_000E: ldfld 0x0400017E  // <>c__DisplayClass26_3::e
  IL_0013: callvirt 0x0A0001A7  // System.Xml.Linq.XElement::Attributes
  IL_0018: ldloc.0
  IL_0019: ldftn 0x060001CC  // <>c__DisplayClass26_4::<Apply>b__7
  IL_001F: newobj 0x0A0001A8  // ::.ctor
  IL_0024: call 0x2B00008C  // System.Linq.Enumerable::All
  IL_0029: ret
.end

.method 0x060001CB <>c__DisplayClass26_4::.ctor
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x0A00001A  // System.Object::.ctor
  IL_0006: ret
.end

.method 0x060001CC <>c__DisplayClass26_4::<Apply>b__7
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x0400017F  // <>c__DisplayClass26_4::s
  IL_0006: ldarg.1
  IL_0007: callvirt 0x0A00026F  // System.Xml.Linq.XAttribute::get_Name
  IL_000C: callvirt 0x0A000059  // System.Xml.Linq.XElement::Attribute
  IL_0011: ldnull
  IL_0012: cgt.un
  IL_0014: ret
.end

.method 0x060001CD <>c__DisplayClass26_6::.ctor
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x0A00001A  // System.Object::.ctor
  IL_0006: ret
.end

.method 0x060001CE <>c__DisplayClass26_6::<Apply>b__11
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: call 0x06000067  // RuinaModStudio.StageReview.Roster::Id
  IL_0006: ldarg.0
  IL_0007: ldfld 0x04000181  // <>c__DisplayClass26_6::book
  IL_000C: call 0x0A00004A  // System.String::op_Equality
  IL_0011: ret
.end

.method 0x060001CF <>c__DisplayClass26_7::.ctor
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x0A00001A  // System.Object::.ctor
  IL_0006: ret
.end

.method 0x060001D0 <>c__DisplayClass26_7::<Apply>b__12
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: call 0x06000067  // RuinaModStudio.StageReview.Roster::Id
  IL_0006: ldarg.0
  IL_0007: ldflda 0x04000182  // <>c__DisplayClass26_7::n
  IL_000C: call 0x0A00018F  // System.Int32::ToString
  IL_0011: call 0x0A00004A  // System.String::op_Equality
  IL_0016: ret
.end
