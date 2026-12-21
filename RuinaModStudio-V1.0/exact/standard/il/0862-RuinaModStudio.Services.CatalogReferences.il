
.method 0x060011B6 RuinaModStudio.Services.CatalogReferences::Key
.header 0x3013 3 0x11000016
  IL_0000: ldarg.0
  IL_0001: callvirt 0x060012FC  // RuinaModStudio.Services.CatalogItem::get_Kind
  IL_0006: stloc.1
  IL_0007: ldloc.1
  IL_0008: ldstr 0x70002AEE  // "战斗书页"
  IL_000D: call 0x0A000062  // System.String::op_Equality
  IL_0012: brtrue.s IL_0057
  IL_0014: ldloc.1
  IL_0015: ldstr 0x70003BC4  // "被动"
  IL_001A: call 0x0A000062  // System.String::op_Equality
  IL_001F: brtrue.s IL_005F
  IL_0021: ldloc.1
  IL_0022: ldstr 0x7000389C  // "接待"
  IL_0027: call 0x0A000062  // System.String::op_Equality
  IL_002C: brtrue.s IL_0067
  IL_002E: ldloc.1
  IL_002F: ldstr 0x70009F71  // "敌人"
  IL_0034: call 0x0A000062  // System.String::op_Equality
  IL_0039: brtrue.s IL_006F
  IL_003B: ldloc.1
  IL_003C: ldstr 0x7000A111  // "掉落书籍"
  IL_0041: call 0x0A000062  // System.String::op_Equality
  IL_0046: brtrue.s IL_0077
  IL_0048: ldloc.1
  IL_0049: ldstr 0x700038AC  // "核心书页"
  IL_004E: call 0x0A000062  // System.String::op_Equality
  IL_0053: brtrue.s IL_007F
  IL_0055: br.s IL_00B5
  IL_0057: ldstr 0x70004B1A  // "CardInfo"
  IL_005C: stloc.0
  IL_005D: br.s IL_00B7
  IL_005F: ldstr 0x70002DA4  // "Passive"
  IL_0064: stloc.0
  IL_0065: br.s IL_00B7
  IL_0067: ldstr 0x700043A4  // "Stage"
  IL_006C: stloc.0
  IL_006D: br.s IL_00B7
  IL_006F: ldstr 0x700043B0  // "EnemyUnit"
  IL_0074: stloc.0
  IL_0075: br.s IL_00B7
  IL_0077: ldstr 0x70004FD0  // "DropBook"
  IL_007C: stloc.0
  IL_007D: br.s IL_00B7
  IL_007F: ldarg.0
  IL_0080: callvirt 0x06001304  // RuinaModStudio.Services.CatalogItem::get_Source
  IL_0085: ldstr 0x70002F4A  // "Enemy"
  IL_008A: ldc.i4.5
  IL_008B: callvirt 0x0A000238  // System.String::Contains
  IL_0090: brfalse.s IL_009A
  IL_0092: ldstr 0x70004FB0  // "EquipPage_Enemy"
  IL_0097: stloc.0
  IL_0098: br.s IL_00B7
  IL_009A: ldarg.0
  IL_009B: callvirt 0x06001304  // RuinaModStudio.Services.CatalogItem::get_Source
  IL_00A0: ldstr 0x7000C90C  // "Librarian"
  IL_00A5: ldc.i4.5
  IL_00A6: callvirt 0x0A000238  // System.String::Contains
  IL_00AB: brfalse.s IL_00B5
  IL_00AD: ldstr 0x7000574D  // "EquipPage_Librarian"
  IL_00B2: stloc.0
  IL_00B3: br.s IL_00B7
  IL_00B5: ldnull
  IL_00B6: stloc.0
  IL_00B7: ldloc.0
  IL_00B8: ret
.end

.method 0x060011B7 RuinaModStudio.Services.CatalogReferences::Find
.header 0x301b 4 0x110004ac
  IL_0000: newobj 0x060011BB  // <>c__DisplayClass1_0::.ctor
  IL_0005: stloc.0
  IL_0006: ldloc.0
  IL_0007: ldarg.1
  IL_0008: stfld 0x04001325  // <>c__DisplayClass1_0::item
  IL_000D: newobj 0x0A000B35  // ::.ctor
  IL_0012: stloc.1
  IL_0013: ldloc.0
  IL_0014: ldloc.0
  IL_0015: ldfld 0x04001325  // <>c__DisplayClass1_0::item
  IL_001A: call 0x060011B6  // RuinaModStudio.Services.CatalogReferences::Key
  IL_001F: stfld 0x04001324  // <>c__DisplayClass1_0::target
  IL_0024: ldloc.0
  IL_0025: ldfld 0x04001324  // <>c__DisplayClass1_0::target
  IL_002A: brtrue.s IL_002E
  IL_002C: ldloc.1
  IL_002D: ret
  IL_002E: ldarg.0
  IL_002F: callvirt 0x0A000590  // ::GetEnumerator
  IL_0034: stloc.2
  IL_0035: br IL_0209
  IL_003A: ldloc.2
  IL_003B: callvirt 0x0A000591  // ::get_Current
  IL_0040: stloc.3
  IL_0041: newobj 0x060011BE  // <>c__DisplayClass1_1::.ctor
  IL_0046: stloc.s 4
  IL_0048: ldloc.3
  IL_0049: callvirt 0x06001308  // RuinaModStudio.Services.CatalogItem::get_Origin
  IL_004E: ldloc.0
  IL_004F: ldfld 0x04001325  // <>c__DisplayClass1_0::item
  IL_0054: callvirt 0x06001308  // RuinaModStudio.Services.CatalogItem::get_Origin
  IL_0059: call 0x0A0002BE  // System.String::op_Inequality
  IL_005E: brtrue IL_0209
  IL_0063: ldloc.3
  IL_0064: callvirt 0x06001306  // RuinaModStudio.Services.CatalogItem::get_Xml
  IL_0069: ldloc.0
  IL_006A: ldfld 0x04001325  // <>c__DisplayClass1_0::item
  IL_006F: callvirt 0x060012FE  // RuinaModStudio.Services.CatalogItem::get_Id
  IL_0074: ldc.i4.4
  IL_0075: callvirt 0x0A000238  // System.String::Contains
  IL_007A: brfalse IL_0209
  IL_007F: ldloc.3
  IL_0080: callvirt 0x060012FC  // RuinaModStudio.Services.CatalogItem::get_Kind
  IL_0085: stloc.s 7
  IL_0087: ldloc.s 7
  IL_0089: ldstr 0x7002117F  // "掉落表"
  IL_008E: call 0x0A000062  // System.String::op_Equality
  IL_0093: brtrue.s IL_00DD
  IL_0095: ldloc.s 7
  IL_0097: ldstr 0x70021187  // "牌组"
  IL_009C: call 0x0A000062  // System.String::op_Equality
  IL_00A1: brtrue.s IL_00E6
  IL_00A3: ldloc.s 7
  IL_00A5: ldstr 0x700038AC  // "核心书页"
  IL_00AA: call 0x0A000062  // System.String::op_Equality
  IL_00AF: brtrue.s IL_00EF
  IL_00B1: ldloc.s 7
  IL_00B3: ldstr 0x7000389C  // "接待"
  IL_00B8: call 0x0A000062  // System.String::op_Equality
  IL_00BD: brtrue.s IL_010A
  IL_00BF: ldloc.s 7
  IL_00C1: ldstr 0x70009F71  // "敌人"
  IL_00C6: call 0x0A000062  // System.String::op_Equality
  IL_00CB: brtrue.s IL_010A
  IL_00CD: ldloc.s 7
  IL_00CF: ldstr 0x7000A111  // "掉落书籍"
  IL_00D4: call 0x0A000062  // System.String::op_Equality
  IL_00D9: brtrue.s IL_010A
  IL_00DB: br.s IL_0114
  IL_00DD: ldstr 0x70004EE8  // "CardDropTable"
  IL_00E2: stloc.s 6
  IL_00E4: br.s IL_0117
  IL_00E6: ldstr 0x70004ED0  // "Deck"
  IL_00EB: stloc.s 6
  IL_00ED: br.s IL_0117
  IL_00EF: ldloc.0
  IL_00F0: ldfld 0x04001324  // <>c__DisplayClass1_0::target
  IL_00F5: ldstr 0x70002DA4  // "Passive"
  IL_00FA: call 0x0A000062  // System.String::op_Equality
  IL_00FF: brfalse.s IL_0114
  IL_0101: ldstr 0x70002F20  // "Book"
  IL_0106: stloc.s 6
  IL_0108: br.s IL_0117
  IL_010A: ldloc.3
  IL_010B: call 0x060011B6  // RuinaModStudio.Services.CatalogReferences::Key
  IL_0110: stloc.s 6
  IL_0112: br.s IL_0117
  IL_0114: ldnull
  IL_0115: stloc.s 6
  IL_0117: ldloc.s 4
  IL_0119: ldloc.s 6
  IL_011B: stfld 0x04001328  // <>c__DisplayClass1_1::key
  IL_0120: ldloc.s 4
  IL_0122: ldfld 0x04001328  // <>c__DisplayClass1_1::key
  IL_0127: brfalse IL_0209
  IL_012C: ldloc.3
  IL_012D: callvirt 0x06001306  // RuinaModStudio.Services.CatalogItem::get_Xml
  IL_0132: call 0x0A00030B  // System.Xml.Linq.XElement::Parse
  IL_0137: stloc.s 5
  IL_0139: ldloc.s 4
  IL_013B: ldfld 0x04001328  // <>c__DisplayClass1_1::key
  IL_0140: ldstr 0x70002F20  // "Book"
  IL_0145: call 0x0A000062  // System.String::op_Equality
  IL_014A: brtrue.s IL_01B6
  IL_014C: ldsfld 0x040013DC  // RuinaModStudio.Services.InvitationTable::Tables
  IL_0151: ldloc.s 4
  IL_0153: ldftn 0x060011BF  // <>c__DisplayClass1_1::<Find>b__0
  IL_0159: newobj 0x0A000340  // ::.ctor
  IL_015E: call 0x2B000101  // System.Linq.Enumerable::Single
  IL_0163: ldloc.s 5
  IL_0165: callvirt 0x06001362  // RuinaModStudio.Services.InvitationTable::References
  IL_016A: ldloc.0
  IL_016B: ldfld 0x04001326  // <>c__DisplayClass1_0::<>9__1
  IL_0170: dup
  IL_0171: brtrue.s IL_018B
  IL_0173: pop
  IL_0174: ldloc.0
  IL_0175: ldloc.0
  IL_0176: ldftn 0x060011BC  // <>c__DisplayClass1_0::<Find>b__1
  IL_017C: newobj 0x0A000B36  // ::.ctor
  IL_0181: dup
  IL_0182: stloc.s 8
  IL_0184: stfld 0x04001326  // <>c__DisplayClass1_0::<>9__1
  IL_0189: ldloc.s 8
  IL_018B: call 0x2B000593  // System.Linq.Enumerable::Where
  IL_0190: ldsfld 0x04001323  // <>c::<>9__1_2
  IL_0195: dup
  IL_0196: brtrue.s IL_01AF
  IL_0198: pop
  IL_0199: ldsfld 0x04001322  // <>c::<>9
  IL_019E: ldftn 0x060011BA  // <>c::<Find>b__1_2
  IL_01A4: newobj 0x0A000B37  // ::.ctor
  IL_01A9: dup
  IL_01AA: stsfld 0x04001323  // <>c::<>9__1_2
  IL_01AF: call 0x2B000594  // System.Linq.Enumerable::Select
  IL_01B4: br.s IL_01DA
  IL_01B6: ldloc.s 5
  IL_01B8: ldstr 0x700038B6  // "EquipEffect"
  IL_01BD: call 0x0A0001E9  // System.Xml.Linq.XName::op_Implicit
  IL_01C2: callvirt 0x0A0001EB  // System.Xml.Linq.XContainer::Elements
  IL_01C7: ldstr 0x70002DA4  // "Passive"
  IL_01CC: call 0x0A0001E9  // System.Xml.Linq.XName::op_Implicit
  IL_01D1: call 0x2B0000FE  // System.Xml.Linq.Extensions::Elements
  IL_01D6: stloc.s 9
  IL_01D8: ldloc.s 9
  IL_01DA: ldloc.0
  IL_01DB: ldfld 0x04001327  // <>c__DisplayClass1_0::<>9__3
  IL_01E0: dup
  IL_01E1: brtrue.s IL_01FB
  IL_01E3: pop
  IL_01E4: ldloc.0
  IL_01E5: ldloc.0
  IL_01E6: ldftn 0x060011BD  // <>c__DisplayClass1_0::<Find>b__3
  IL_01EC: newobj 0x0A00030D  // ::.ctor
  IL_01F1: dup
  IL_01F2: stloc.s 10
  IL_01F4: stfld 0x04001327  // <>c__DisplayClass1_0::<>9__3
  IL_01F9: ldloc.s 10
  IL_01FB: call 0x2B000219  // System.Linq.Enumerable::Any
  IL_0200: brfalse.s IL_0209
  IL_0202: ldloc.1
  IL_0203: ldloc.3
  IL_0204: callvirt 0x0A000B38  // ::Add
  IL_0209: ldloc.2
  IL_020A: callvirt 0x0A00005D  // System.Collections.IEnumerator::MoveNext
  IL_020F: brtrue IL_003A
  IL_0214: leave.s IL_0220
  IL_0216: ldloc.2
  IL_0217: brfalse.s IL_021F
  IL_0219: ldloc.2
  IL_021A: callvirt 0x0A00005F  // System.IDisposable::Dispose
  IL_021F: endfinally
  IL_0220: ldloc.1
  IL_0221: ret
.eh.fat 2 53 481 534 10 0
.end

.method 0x060011B8 <>c::.cctor
.header 0x2 8 0x0
  IL_0000: newobj 0x060011B9  // <>c::.ctor
  IL_0005: stsfld 0x04001322  // <>c::<>9
  IL_000A: ret
.end

.method 0x060011BA <>c::<Find>b__1_2
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: ldfld 0x0A0009CB  // ::Item1
  IL_0006: ret
.end

.method 0x060011BC <>c__DisplayClass1_0::<Find>b__1
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: ldfld 0x0A0009CC  // ::Item2
  IL_0006: ldarg.0
  IL_0007: ldfld 0x04001324  // <>c__DisplayClass1_0::target
  IL_000C: call 0x0A000062  // System.String::op_Equality
  IL_0011: ret
.end

.method 0x060011BD <>c__DisplayClass1_0::<Find>b__3
.header 0x3013 2 0x0
  IL_0000: ldarg.1
  IL_0001: callvirt 0x0A0003DA  // System.Xml.Linq.XElement::get_HasElements
  IL_0006: brtrue.s IL_0040
  IL_0008: ldarg.1
  IL_0009: ldstr 0x70004D9E  // "Pid"
  IL_000E: call 0x0A0001E9  // System.Xml.Linq.XName::op_Implicit
  IL_0013: callvirt 0x0A000200  // System.Xml.Linq.XElement::Attribute
  IL_0018: call 0x0A000201  // System.Xml.Linq.XAttribute::op_Explicit
  IL_001D: call 0x0A0000F8  // System.String::IsNullOrWhiteSpace
  IL_0022: brfalse.s IL_0040
  IL_0024: ldarg.1
  IL_0025: callvirt 0x0A0002CE  // System.Xml.Linq.XElement::get_Value
  IL_002A: callvirt 0x0A000108  // System.String::Trim
  IL_002F: ldarg.0
  IL_0030: ldfld 0x04001325  // <>c__DisplayClass1_0::item
  IL_0035: callvirt 0x060012FE  // RuinaModStudio.Services.CatalogItem::get_Id
  IL_003A: call 0x0A000062  // System.String::op_Equality
  IL_003F: ret
  IL_0040: ldc.i4.0
  IL_0041: ret
.end

.method 0x060011BF <>c__DisplayClass1_1::<Find>b__0
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: callvirt 0x0600134A  // RuinaModStudio.Services.InvitationTable::get_Key
  IL_0006: ldarg.0
  IL_0007: ldfld 0x04001328  // <>c__DisplayClass1_1::key
  IL_000C: call 0x0A000062  // System.String::op_Equality
  IL_0011: ret
.end
