
.method 0x060011C8 RuinaModStudio.Services.CodeTemplateService::Generate
.header 0x3013 3 0x110004b0
  IL_0000: ldarg.1
  IL_0001: ldsfld 0x0400132E  // <>c::<>9__0_0
  IL_0006: dup
  IL_0007: brtrue.s IL_0020
  IL_0009: pop
  IL_000A: ldsfld 0x0400132D  // <>c::<>9
  IL_000F: ldftn 0x060011CB  // <>c::<Generate>b__0_0
  IL_0015: newobj 0x0A000821  // ::.ctor
  IL_001A: dup
  IL_001B: stsfld 0x0400132E  // <>c::<>9__0_0
  IL_0020: call 0x2B000599  // System.Linq.Enumerable::Where
  IL_0025: call 0x2B00059A  // System.String::Concat
  IL_002A: starg.s 1
  IL_002C: ldarg.1
  IL_002D: call 0x0A0000F8  // System.String::IsNullOrWhiteSpace
  IL_0032: brfalse.s IL_003B
  IL_0034: ldstr 0x7000CD48  // "CustomEffect"
  IL_0039: starg.s 1
  IL_003B: ldarg.0
  IL_003C: ldstr 0x7000CC92  // "Passive · 斩击骰威力增加"
  IL_0041: call 0x0A000062  // System.String::op_Equality
  IL_0046: brtrue.s IL_008D
  IL_0048: ldarg.0
  IL_0049: ldstr 0x7000CCB6  // "Passive · 速度骰槽增加"
  IL_004E: call 0x0A000062  // System.String::op_Equality
  IL_0053: brtrue IL_00FB
  IL_0058: ldarg.0
  IL_0059: ldstr 0x7000CCD8  // "Page · 使用时恢复光芒"
  IL_005E: call 0x0A000062  // System.String::op_Equality
  IL_0063: brtrue IL_0152
  IL_0068: ldarg.0
  IL_0069: ldstr 0x7000CCF6  // "Page · 使用时抽牌"
  IL_006E: call 0x0A000062  // System.String::op_Equality
  IL_0073: brtrue IL_01C0
  IL_0078: ldarg.0
  IL_0079: ldstr 0x7000CD10  // "Dice · 命中施加烧伤"
  IL_007E: call 0x0A000062  // System.String::op_Equality
  IL_0083: brtrue IL_022E
  IL_0088: br IL_0299
  IL_008D: ldstr 0x7001427B  // "PassiveAbility_"
  IL_0092: ldarg.1
  IL_0093: call 0x0A0000DE  // System.String::Concat
  IL_0098: stloc.0
  IL_0099: ldloca.s 3
  IL_009B: ldc.i4 325
  IL_00A0: ldc.i4.3
  IL_00A1: call 0x0A0000C7  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::.ctor
  IL_00A6: ldloca.s 3
  IL_00A8: ldstr 0x700212ED  // "public class "
  IL_00AD: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_00B2: ldloca.s 3
  IL_00B4: ldloc.0
  IL_00B5: call 0x0A0000CB  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_00BA: ldloca.s 3
  IL_00BC: ldstr 0x70021309  // " : PassiveAbilityBase\n{\n    public override void BeforeRollDice(BattleDiceBehavior behavior)\n    {\n        if (behavior.Detail == BehaviourDetail."
  IL_00C1: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_00C6: ldloca.s 3
  IL_00C8: ldarg.3
  IL_00C9: call 0x0A0000CB  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_00CE: ldloca.s 3
  IL_00D0: ldstr 0x70021430  // ")\n        {\n            owner.battleCardResultLog?.SetPassiveAbility(this);\n            behavior.ApplyDiceStatBonus(new DiceStatBonus { power = "
  IL_00D5: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_00DA: ldloca.s 3
  IL_00DC: ldarg.2
  IL_00DD: call 0x2B000006  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_00E2: ldloca.s 3
  IL_00E4: ldstr 0x70021553  // " });\n        }\n    }\n}"
  IL_00E9: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_00EE: ldloca.s 3
  IL_00F0: call 0x0A0000CE  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::ToStringAndClear
  IL_00F5: stloc.1
  IL_00F6: br IL_02B6
  IL_00FB: ldstr 0x7001427B  // "PassiveAbility_"
  IL_0100: ldarg.1
  IL_0101: call 0x0A0000DE  // System.String::Concat
  IL_0106: stloc.0
  IL_0107: ldloca.s 4
  IL_0109: ldc.i4.s 87
  IL_010B: ldc.i4.2
  IL_010C: call 0x0A0000C7  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::.ctor
  IL_0111: ldloca.s 4
  IL_0113: ldstr 0x700212ED  // "public class "
  IL_0118: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_011D: ldloca.s 4
  IL_011F: ldloc.0
  IL_0120: call 0x0A0000CB  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_0125: ldloca.s 4
  IL_0127: ldstr 0x70021581  // " : PassiveAbilityBase\n{\n    public override int SpeedDiceNumAdder() => "
  IL_012C: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_0131: ldloca.s 4
  IL_0133: ldarg.2
  IL_0134: call 0x2B000006  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_0139: ldloca.s 4
  IL_013B: ldstr 0x70021612  // ";\n}"
  IL_0140: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_0145: ldloca.s 4
  IL_0147: call 0x0A0000CE  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::ToStringAndClear
  IL_014C: stloc.1
  IL_014D: br IL_02B6
  IL_0152: ldstr 0x7002161A  // "DiceCardSelfAbility_"
  IL_0157: ldarg.1
  IL_0158: call 0x0A0000DE  // System.String::Concat
  IL_015D: stloc.0
  IL_015E: ldloca.s 5
  IL_0160: ldc.i4 275
  IL_0165: ldc.i4.3
  IL_0166: call 0x0A0000C7  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::.ctor
  IL_016B: ldloca.s 5
  IL_016D: ldstr 0x700212ED  // "public class "
  IL_0172: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_0177: ldloca.s 5
  IL_0179: ldloc.0
  IL_017A: call 0x0A0000CB  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_017F: ldloca.s 5
  IL_0181: ldstr 0x70021644  // " : DiceCardSelfAbilityBase\n{\n    public override string[] Keywords => new string[1] { \"Energy_Keyword\" };\n    public static string Desc = \"[使用时]恢复"
  IL_0186: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_018B: ldloca.s 5
  IL_018D: ldarg.2
  IL_018E: call 0x2B000006  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_0193: ldloca.s 5
  IL_0195: ldstr 0x7002176B  // "点光芒\";\n    public override void OnUseCard()\n    {\n        base.owner.cardSlotDetail.RecoverPlayPointByCard("
  IL_019A: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_019F: ldloca.s 5
  IL_01A1: ldarg.2
  IL_01A2: call 0x2B000006  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_01A7: ldloca.s 5
  IL_01A9: ldstr 0x70021842  // ");\n    }\n}"
  IL_01AE: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_01B3: ldloca.s 5
  IL_01B5: call 0x0A0000CE  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::ToStringAndClear
  IL_01BA: stloc.1
  IL_01BB: br IL_02B6
  IL_01C0: ldstr 0x7002161A  // "DiceCardSelfAbility_"
  IL_01C5: ldarg.1
  IL_01C6: call 0x0A0000DE  // System.String::Concat
  IL_01CB: stloc.0
  IL_01CC: ldloca.s 6
  IL_01CE: ldc.i4 264
  IL_01D3: ldc.i4.3
  IL_01D4: call 0x0A0000C7  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::.ctor
  IL_01D9: ldloca.s 6
  IL_01DB: ldstr 0x700212ED  // "public class "
  IL_01E0: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_01E5: ldloca.s 6
  IL_01E7: ldloc.0
  IL_01E8: call 0x0A0000CB  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_01ED: ldloca.s 6
  IL_01EF: ldstr 0x70021858  // " : DiceCardSelfAbilityBase\n{\n    public override string[] Keywords => new string[1] { \"DrawCard_Keyword\" };\n    public static string Desc = \"[使用时]抽取"
  IL_01F4: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_01F9: ldloca.s 6
  IL_01FB: ldarg.2
  IL_01FC: call 0x2B000006  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_0201: ldloca.s 6
  IL_0203: ldstr 0x70021983  // "张书页\";\n    public override void OnUseCard()\n    {\n        base.owner.allyCardDetail.DrawCards("
  IL_0208: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_020D: ldloca.s 6
  IL_020F: ldarg.2
  IL_0210: call 0x2B000006  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_0215: ldloca.s 6
  IL_0217: ldstr 0x70021842  // ");\n    }\n}"
  IL_021C: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_0221: ldloca.s 6
  IL_0223: call 0x0A0000CE  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::ToStringAndClear
  IL_0228: stloc.1
  IL_0229: br IL_02B6
  IL_022E: ldstr 0x70021A40  // "DiceCardAbility_"
  IL_0233: ldarg.1
  IL_0234: call 0x0A0000DE  // System.String::Concat
  IL_0239: stloc.0
  IL_023A: ldloca.s 7
  IL_023C: ldc.i4 310
  IL_0241: ldc.i4.3
  IL_0242: call 0x0A0000C7  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::.ctor
  IL_0247: ldloca.s 7
  IL_0249: ldstr 0x700212ED  // "public class "
  IL_024E: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_0253: ldloca.s 7
  IL_0255: ldloc.0
  IL_0256: call 0x0A0000CB  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_025B: ldloca.s 7
  IL_025D: ldstr 0x70021A62  // " : DiceCardAbilityBase\n{\n    public override string[] Keywords => new string[1] { \"Burn_Keyword\" };\n    public static string Desc = \"[命中时]下一幕施加"
  IL_0262: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_0267: ldloca.s 7
  IL_0269: ldarg.2
  IL_026A: call 0x2B000006  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_026F: ldloca.s 7
  IL_0271: ldstr 0x70021B83  // "层烧伤\";\n    public override void OnSucceedAttack()\n    {\n        base.card.target?.bufListDetail.AddKeywordBufByCard(KeywordBuf.Burn, "
  IL_0276: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_027B: ldloca.s 7
  IL_027D: ldarg.2
  IL_027E: call 0x2B000006  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted
  IL_0283: ldloca.s 7
  IL_0285: ldstr 0x70021C8E  // ", base.owner);\n    }\n}"
  IL_028A: call 0x0A0000C8  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral
  IL_028F: ldloca.s 7
  IL_0291: call 0x0A0000CE  // System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::ToStringAndClear
  IL_0296: stloc.1
  IL_0297: br.s IL_02B6
  IL_0299: ldstr 0x70021CBC  // "BattleUnitBuf_"
  IL_029E: ldarg.1
  IL_029F: call 0x0A0000DE  // System.String::Concat
  IL_02A4: stloc.0
  IL_02A5: ldstr 0x700212ED  // "public class "
  IL_02AA: ldloc.0
  IL_02AB: ldstr 0x70021CDA  // " : BattleUnitBuf\n{\n    public override KeywordBuf bufType => KeywordBuf.None;\n    public override void OnRoundEnd()\n    {\n        Destroy();\n    }\n}"
  IL_02B0: call 0x0A00016E  // System.String::Concat
  IL_02B5: stloc.1
  IL_02B6: ldstr 0x70021E05  // "using Battle.DiceAttackEffect;\nusing BattleCharacterProfile;\nusing LOR_BattleUnit_UI;\nusing LOR_DiceSystem;\nusing LOR_XML;\nusing Sound;\nusing System;\nusing System.Collections;\nusing System.Collections.Generic;\nusing System.Linq;\nusing System.Text;\nusing System.Threading.Tasks;\nusing TMPro;\nusing UI;\nusing UnityEngine;\nusing UnityEngine.EventSystems;\nusing UnityEngine.UI;\n\n// Generated by Ruina Mod Studio.\n// References and method signatures follow the community Wiki examples.\n// Verify against the local game assemblies before compiling.\n"
  IL_02BB: ldloc.1
  IL_02BC: call 0x0A0000CC  // System.Environment::get_NewLine
  IL_02C1: call 0x0A00016E  // System.String::Concat
  IL_02C6: stloc.2
  IL_02C7: ldloc.0
  IL_02C8: ldloc.2
  IL_02C9: newobj 0x0A0003ED  // ::.ctor
  IL_02CE: ret
.end

.method 0x060011C9 <>c::.cctor
.header 0x2 8 0x0
  IL_0000: newobj 0x060011CA  // <>c::.ctor
  IL_0005: stsfld 0x0400132D  // <>c::<>9
  IL_000A: ret
.end

.method 0x060011CB <>c::<Generate>b__0_0
.header 0x2 8 0x0
  IL_0000: ldarg.1
  IL_0001: call 0x0A000712  // System.Char::IsLetterOrDigit
  IL_0006: brtrue.s IL_000E
  IL_0008: ldarg.1
  IL_0009: ldc.i4.s 95
  IL_000B: ceq
  IL_000D: ret
  IL_000E: ldc.i4.1
  IL_000F: ret
.end
