using System;
using System.CodeDom.Compiler;
using System.Collections;
using System.Collections.Generic;
using System.Collections.ObjectModel;
using System.ComponentModel;
using System.Diagnostics;
using System.Diagnostics.CodeAnalysis;
using System.Globalization;
using System.IO;
using System.Linq;
using System.Runtime.CompilerServices;
using System.Runtime.InteropServices;
using System.Security.Cryptography;
using System.Text;
using System.Text.Json;
using System.Text.RegularExpressions;
using System.Threading;
using System.Threading.Tasks;
using System.Xml;
using System.Xml.Linq;
using Avalonia;
using Avalonia.Controls;
using Avalonia.Controls.ApplicationLifetimes;
using Avalonia.Controls.Primitives;
using Avalonia.Controls.Shapes;
using Avalonia.Controls.Templates;
using Avalonia.Data;
using Avalonia.Input;
using Avalonia.Input.Platform;
using Avalonia.Interactivity;
using Avalonia.Layout;
using Avalonia.LogicalTree;
using Avalonia.Markup.Xaml;
using Avalonia.Markup.Xaml.MarkupExtensions;
using Avalonia.Markup.Xaml.MarkupExtensions.CompiledBindings;
using Avalonia.Markup.Xaml.XamlIl.Runtime;
using Avalonia.Media;
using Avalonia.Media.Imaging;
using Avalonia.Media.Immutable;
using Avalonia.Platform.Storage;
using Avalonia.Threading;
using AvaloniaEdit;
using AvaloniaEdit.Document;
using AvaloniaEdit.TextMate;
using CompiledAvaloniaXaml;
using RuinaModStudio.Models;
using RuinaModStudio.Services;
using RuinaModStudio.StageReview;
using SkiaSharp;
using TextMateSharp.Grammars;

namespace RuinaModStudio.Views;
public partial class MainWindow : Window
{
	private sealed record EditorItem(string Id, string Label)
	{
		public override string ToString()
		{
			return Label;
		}
	}

	private sealed record FormRevision(string DataPath, XElement Data, string LocalPath, XElement? Local, string? StoryPath, XElement? Story)
	{
		public bool Matches(FormRevision current)
		{
			if (DataPath == current.DataPath && LocalPath == current.LocalPath && StoryPath == current.StoryPath && XNode.DeepEquals(Data, current.Data) && XNode.DeepEquals(Local, current.Local))
			{
				return XNode.DeepEquals(Story, current.Story);
			}
			return false;
		}
	}

	private sealed record FieldTopic(string Page, string Kind, string Label, string Path, string Initial, string Limits, string Advice)
	{
		public string Hint => $"{Label}   ·   {Path}\n新建默认值   {Initial}     表单范围   {Limits}\n{Advice}";

		public override string ToString()
		{
			return $"{Kind}   ·   {Label}     {Path}";
		}

		public string? Sample(string xml)
		{
			XElement xElement = XElement.Parse(xml);
			string[] array = Path.Split('/');
			foreach (string text in array)
			{
				if (text.StartsWith('@'))
				{
					return (string?)xElement.Attribute(text.Substring(1));
				}
				XElement xElement2 = xElement.Element(text);
				if (xElement2 == null)
				{
					return null;
				}
				xElement = xElement2;
			}
			return xElement.Value;
		}
	}

	private sealed record InspectorTarget(string Path, RecordKey Key, XElement Row, InvitationTable? Table = null);

	private sealed class FlowDraft(FlowNode node)
	{
		internal readonly FlowNode Source = node;

		internal int Value = node.Value;

		internal int X = node.X;

		internal int Y = node.Y;

		internal string Memo = node.Note;

		internal string Arg = node.Arg;

		internal string Group = node.Group;

		internal bool Fold = node.Fold;

		internal bool Breakpoint = node.Breakpoint;

		internal readonly List<FlowDraft> Yes = (node.Yes ?? Array.Empty<FlowNode>()).Select((FlowNode x) => new FlowDraft(x)).ToList();

		internal readonly List<FlowDraft> No = (node.No ?? Array.Empty<FlowNode>()).Select((FlowNode x) => new FlowDraft(x)).ToList();

		internal int Size => 1 + Yes.Sum((FlowDraft n) => n.Size) + No.Sum((FlowDraft n) => n.Size);

		internal int Depth => 1 + (from n in Yes.Concat(No)
			select n.Depth).DefaultIfEmpty(0).Max();

		internal FlowNode Save()
		{
			return Source with
			{
				Value = Value,
				Yes = ((Yes.Count > 0) ? Yes.Select((FlowDraft x) => x.Save()).ToArray() : null),
				No = ((No.Count > 0) ? No.Select((FlowDraft x) => x.Save()).ToArray() : null),
				Note = Memo,
				Arg = Arg,
				Group = Group,
				Fold = Fold,
				Breakpoint = Breakpoint,
				X = X,
				Y = Y
			};
		}

		internal bool Contains(List<FlowDraft> target)
		{
			if (target != Yes && target != No)
			{
				return Yes.Concat(No).Any((FlowDraft n) => n.Contains(target));
			}
			return true;
		}

		internal IEnumerable<FlowDraft> Members()
		{
			yield return this;
			foreach (FlowDraft item in Yes.Concat(No))
			{
				foreach (FlowDraft item2 in item.Members())
				{
					yield return item2;
				}
			}
		}

		internal void Arrange()
		{
			X = (Y = -1);
			foreach (FlowDraft item in Yes.Concat(No))
			{
				item.Arrange();
			}
		}
	}

	private sealed record ProjectTab(ModProject Project, string Page, string[] Pages);

	private sealed record FindingItem(ValidationFinding Finding)
	{
		public override string ToString()
		{
			return CheckReport.Format(Finding);
		}
	}

	private readonly ModProjectService _service = new ModProjectService
	{
		HistoryEnabled = true,
		PortableBackups = true
	};

	private readonly PluginProjectService _pluginService = new PluginProjectService();

	private readonly UserTemplateService _templateService = new UserTemplateService();

	private readonly UserSettingsService _settingsService = App.SettingsStore;

	private UserSettings _settings = App.CurrentSettings;

	private UserTemplate? _selectedTemplate;

	private string _currentPage = "dashboard";

	private string _lastEditorPage = "cards";

	private string? _pluginProjectPath;

	private CancellationTokenSource? _pluginBuild;

	private string? _gameRoot;

	private ModProject? _project;

	private string? _currentXmlPath;

	private bool _grammarsInstalled;

	private IDisposable? _codeGrammar;

	private IDisposable? _xmlGrammar;

	private int _statsRequest;

	private CatalogCache _indexCache = new CatalogCache();

	private CatalogResult? _catalog;

	private CancellationTokenSource? _scan;

	private ManualResetEventSlim? _resumeRead;

	private bool _updatingCatalog;

	private string? _catalogFolder;

	private bool _fromGame;

	private readonly Dictionary<string, (bool Game, string Title, CatalogResult Result)> _sources = new Dictionary<string, (bool, string, CatalogResult)>(StringComparer.OrdinalIgnoreCase);

	private bool _lastGame;

	private readonly DispatcherTimer _filterTimer = new DispatcherTimer
	{
		Interval = TimeSpan.FromMilliseconds(150L)
	};

	private readonly Dictionary<string, FormRevision> _formRevisions = new Dictionary<string, FormRevision>();

	private DiceEdit? _diceEdit;

	private readonly Queue<string> _messages = new Queue<string>();

	private Window? _floatTree;

	private RecordGraph? _treeData;

	private int _treeRequest;

	private bool _movingTree;

	private bool _dockClosed;

	private string? _currentCodePath;

	private string _originalCode = "";

	private string _originalXml = "";

	private string[] _xmlFiles = Array.Empty<string>();

	private int _xmlScan;

	private bool _filtering;

	private bool _loadingXml;

	private readonly Dictionary<string, Dictionary<string, string>> _savedForms = new Dictionary<string, Dictionary<string, string>>();

	private bool _restoringSelection;

	private bool _reloadingList;

	private bool _draftUpdateQueued;

	private readonly Dictionary<TextBlock, string> _originalLabels = new Dictionary<TextBlock, string>();

	private readonly Dictionary<Button, string> _originalCommands = new Dictionary<Button, string>();

	private bool _accentFromPlugin;

	private HashSet<string> _temporaryFeatures = new HashSet<string>(StringComparer.OrdinalIgnoreCase);

	private static readonly FieldTopic[] FieldTopics = new FieldTopic[48]
	{
		new FieldTopic("cards", "战斗书页", "光芒消耗", "Spec/@Cost", "1", "非负整数", "使用书页需要的光芒。先从 1 开始，结合起始光芒检查能否使用。"),
		new FieldTopic("cards", "战斗书页", "射程", "Spec/@Range", "Near", "近战、远程、范围或瞬发等", "建议从近战开始，再配合目标类型确认选择范围。"),
		new FieldTopic("cards", "战斗书页", "骰子下限", "BehaviourList/Behaviour/@Min", "首颗 2", "整数，不高于上限", "建议先用 2 至 6 测试。调整上限时查看编排器给出的均值。"),
		new FieldTopic("cards", "战斗书页", "骰子上限", "BehaviourList/Behaviour/@Dice", "首颗 6", "整数，不低于下限", "与下限共同决定骰子点数范围。建议先用 6，配合动作类型调整。"),
		new FieldTopic("cards", "战斗书页", "稀有度", "Rarity", "Uncommon", "平装、精装、限定或艺术", "用于书页分级。建议按同章同类书页设置，结合费用与骰子检查。"),
		new FieldTopic("cards", "战斗书页", "优先级", "Priority", "0", "整数", "数值对 AI 的精确影响待验证。建议保留原值。"),
		new FieldTopic("keypages", "核心书页", "体力", "EquipEffect/HP", "100", "正整数", "体力基础值。建议从 100 开始，结合斩击、贯穿和打击抗性调整。"),
		new FieldTopic("keypages", "核心书页", "混乱抗性", "EquipEffect/Break", "50", "正整数", "承受混乱伤害的基础额度。可从 50 开始，与混乱伤害倍率一起调整。"),
		new FieldTopic("keypages", "核心书页", "速度下限", "EquipEffect/SpeedMin", "2", "正整数，不高于速度上限", "建议先用 2。与上限共同决定速度骰的点数范围。"),
		new FieldTopic("keypages", "核心书页", "速度上限", "EquipEffect/Speed", "7", "正整数，不低于速度下限", "建议先用 7。速度骰的数量另行设置。"),
		new FieldTopic("keypages", "核心书页", "基础速度骰", "SpeedDiceNum", "1", "正整数", "建议先用 1。装备加值和被动还可能增加实际数量。"),
		new FieldTopic("keypages", "核心书页", "初始光芒", "EquipEffect/StartPlayPoint", "3", "非负整数，不高于上限", "建议先用 3，并确认起手书页的费用。"),
		new FieldTopic("keypages", "核心书页", "最大光芒", "EquipEffect/MaxPlayPoint", "3", "非负整数，不低于初始值", "建议从 3 开始，结合恢复光芒的效果调整。"),
		new FieldTopic("keypages", "核心书页", "额外抽牌", "EquipEffect/AddedStartDraw", "0", "整数", "建议保留 0。检查起手牌和牌组数量。"),
		new FieldTopic("keypages", "核心书页", "专属书页", "EquipEffect/OnlyCard", "无", "工程书页 ID", "在角色配装中选择。配套核对战斗书页的专属选项和引用来源。"),
		new FieldTopic("passives", "被动", "被动消耗", "Cost", "2", "非负整数", "建议先用 2。结合核心书页的可归属点数和归属开关调整。"),
		new FieldTopic("receptions", "接待", "可用楼层", "FloorNum", "1", "正整数", "一次接待允许使用的楼层数量。建议先用 1，再结合波次数调整。"),
		new FieldTopic("receptions", "接待", "出场人数", "Wave/AvailableUnit", "5", "正整数", "每波可用司书数量。建议从 5 开始并核对阵型。"),
		new FieldTopic("receptions", "接待", "邀请数量", "Invitation/Num", "1", "1 至 3", "按书籍价值邀请时需要的数量。先用 1，配合所需价值核对。"),
		new FieldTopic("cards", "战斗书页", "插图文件", "Artwork", "空", "文件名", "从工程插图目录选择。分享前核对文件名与大小写，素材缺失会影响预览。"),
		new FieldTopic("cards", "战斗书页", "首颗骰子类型", "BehaviourList/Behaviour/@Type", "Atk", "类型标识", "先用进攻骰测试，并一起检查骰子细节、点数上下限和角色动作。"),
		new FieldTopic("cards", "战斗书页", "骰子细节", "BehaviourList/Behaviour/@Detail", "首颗 Slash", "与类型配套的标识", "示例首颗使用斩击，第二颗使用打击。修改后核对伤害类型和抗性。"),
		new FieldTopic("cards", "战斗书页", "骰子动作", "BehaviourList/Behaviour/@Motion", "首颗 J", "动作标识", "建议先沿用示例动作。自定义外观还应检查对应姿势的贴图。"),
		new FieldTopic("cards", "战斗书页", "骰子特效", "BehaviourList/Behaviour/@EffectRes", "空", "特效资源名", "先用空值测试基础动作，引用扩展资源时核对来源和依赖。"),
		new FieldTopic("cards", "战斗书页", "章节", "Chapter", "6", "常用 1 至 7", "与接待及核心书页的章节一起核对。6 对应都市之星。"),
		new FieldTopic("keypages", "核心书页", "角色外观", "CharacterSkin", "空", "原版或自定义名称", "先选已知外观，再核对来源类型、动作贴图和声音。"),
		new FieldTopic("keypages", "核心书页", "被动列表", "EquipEffect/Passive", "空", "可重复的被动 ID", "建议用可视化选择器添加。核对来源包，同编号的原版被动和工程被动可能不同。"),
		new FieldTopic("keypages", "核心书页", "书籍图标", "BookIcon", "空", "图标标识", "沿用同一套书页的图标，结合掉落书籍一起核对。"),
		new FieldTopic("keypages", "核心书页", "斩击体力抗性", "EquipEffect/SResist", "Normal", "致命、脆弱、一般、耐性、抵抗或免疫", "默认用一般。影响斩击造成的体力伤害，同一攻击类型的体力和混乱抗性需要分开设置。"),
		new FieldTopic("keypages", "核心书页", "贯穿体力抗性", "EquipEffect/PResist", "Normal", "致命、脆弱、一般、耐性、抵抗或免疫", "默认用一般。影响贯穿造成的体力伤害，同一攻击类型的体力和混乱抗性需要分开设置。"),
		new FieldTopic("keypages", "核心书页", "打击体力抗性", "EquipEffect/HResist", "Normal", "致命、脆弱、一般、耐性、抵抗或免疫", "默认用一般。影响打击造成的体力伤害，同一攻击类型的体力和混乱抗性需要分开设置。"),
		new FieldTopic("keypages", "核心书页", "斩击混乱抗性", "EquipEffect/SBResist", "Normal", "致命、脆弱、一般、耐性、抵抗或免疫", "默认用一般。影响斩击造成的混乱伤害，同一攻击类型的体力和混乱抗性需要分开设置。"),
		new FieldTopic("keypages", "核心书页", "贯穿混乱抗性", "EquipEffect/PBResist", "Normal", "致命、脆弱、一般、耐性、抵抗或免疫", "默认用一般。影响贯穿造成的混乱伤害，同一攻击类型的体力和混乱抗性需要分开设置。"),
		new FieldTopic("keypages", "核心书页", "打击混乱抗性", "EquipEffect/HBResist", "Normal", "致命、脆弱、一般、耐性、抵抗或免疫", "默认用一般。影响打击造成的混乱伤害，同一攻击类型的体力和混乱抗性需要分开设置。"),
		new FieldTopic("passives", "被动", "可提供归属", "CanGivePassive", "true", "是或否", "建议先保留开启，结合归属费用与可接受归属检查。"),
		new FieldTopic("passives", "被动", "可接受归属", "CanReceivePassive", "true", "是或否", "控制被动的归属设置，建议先保留原值。具体交互需进游戏确认。"),
		new FieldTopic("receptions", "接待", "阵型编号", "Wave/Formation", "1", "非负整数", "每一波单独配置。读取原版数据后可按编号预览相对站位，未匹配时使用示意图。"),
		new FieldTopic("receptions", "接待", "阵型排列", "Wave/FormationType", "Default", "默认或升序", "建议先用默认排列。检查敌人出场次序，游戏实机排列尚待验证。"),
		new FieldTopic("receptions", "接待", "邀请方式", "Invitation/@Combine", "BookValue", "书籍价值、指定书籍或特殊邀请", "建议先用书籍价值。切换到指定书籍后，检查选择的 1 至 3 本书和来源。"),
		new FieldTopic("receptions", "接待", "所需书籍价值", "Invitation/Value", "6", "非负整数", "只在按价值邀请时使用。与所需数量及掉落书籍的价值一起核对。"),
		new FieldTopic("receptions", "接待", "等级条件", "Condition/Level", "0", "非负整数", "建议先用 0 排除额外门槛。另行检查前置接待编号，避免引用自身。"),
		new FieldTopic("receptions", "敌人", "最高身高", "MaxHeight", "170", "不低于最低身高的非负整数", "建议先与最低身高设为相同，配合外观预览调整。"),
		new FieldTopic("receptions", "敌人", "敌方核心书页", "BookId", "与新建敌人同号", "非负整数", "选择本工程或指定来源的核心书页。敌方牌组默认按核心书页编号查看。"),
		new FieldTopic("receptions", "敌人", "掉落情感等级", "DropTable/@Level", "首组 0", "非负整数", "先从等级 0 建一组，逐组核对每一项书籍和权重。"),
		new FieldTopic("receptions", "敌人", "掉落权重", "DropTable/DropItem/@Prob", "1", "非负小数", "是同组中的相对权重。建议从 1 开始，不要直接当作百分数。"),
		new FieldTopic("receptions", "掉落书籍", "书籍价值", "BookValue", "6", "非负整数", "对应按价值邀请的条件，先核对书籍编号和配套奖励表。"),
		new FieldTopic("receptions", "战斗台词", "台词触发时机", "Type/@ID", "首组 START_BATTLE", "同一角色内唯一", "建议先配置战斗开始。其他时机用单独组，同组台词编号不能重复。"),
		new FieldTopic("receptions", "敌人", "最低身高", "MinHeight", "170", "非负整数，不高于最高身高", "建议先将两个身高均设为 170，预览时核对外观。")
	};

	private readonly List<Action> _waveUpdates = new List<Action>();

	private static readonly (string Page, string Chapter, string Body)[] Chapters = new (string, string, string)[15]
	{
		("dashboard", "从示例开始", "新建 Mod 时选带接待的示例。先打开战斗书页 71001，修改骰子并保存，再从接待 71006 打开关联与掉落预览。第 1 波的敌人使用核心书页 71004，牌组会引用刚才的书页。最后执行项目检查，再生成本地发布目录。\n\n默认工程和备份在 RuinaData 下。删除软件前，请把要保留的工程备份 ZIP 导出到软件目录之外。"),
		("cards", "战斗书页与骰子", "点预览中的费用、名称、插图或骰子可以定位到对应编辑项。费用表示使用所需光芒。骰子下限不能高于上限。增加或移动骰子后再检查动作与特效。\n\n修改共享书页会影响所有引用它的牌组。只想改一处时，先复制为新草稿并分配新编号，再替换对应牌组里的引用。"),
		("keypages", "角色与核心书页", "选择敌方或司书一侧。最小速度不能大于最大速度，初始光芒不能超过最大值。前三项抗性影响体力伤害，另三项影响混乱伤害。\n\n原版被动以 @origin:编号 表示。外观可来自项目文件夹或已读取的原版核心书页。随机脸部为横线时保留原值。"),
		("receptions", "接待与掉落", "按敌人、牌组、奖励、接待的顺序制作。敌方核心与牌组同编号，掉落书籍与书页掉落表同编号。重用敌人会保留多个上场位置。\n\n在阵型中点选一个敌人，再点“查看选中敌人的配装与掉落”。选择核心书页、牌组、台词或掉落可查看已保存的详情。双击跳转到编辑表单前，请先保存波次草稿。"),
		("passives", "被动与来源", "被动编号用于关联角色，脚本负责行为，描述给玩家阅读。只填写说明文字不会产生效果。可在可视化效果中配置规则并填入当前被动。"),
		("rules", "效果、分支与测试", "先选择触发时机。体力阈值与每幕次数填 0 表示不限制。基础效果先执行，然后从上到下执行节点。例子是先增加计数 1，再设计数至少 3，成立时恢复光芒 1 并消耗计数 3。\n\n模拟只跟踪自身、计数和阶段，概率使用固定随机序列。保存规则后要编译全部规则，再将标识填入书页或被动并保存。"),
		("story", "对白与演出", "选择文件并打开，或输入新名字创建。可以粘贴多行“角色：对白”。对白与演出通过 ID 配对。跨场景同号时仅调整文字，不写入有歧义的演出。\n\n回放显示资源名、角色和对白顺序。检查缺失文件后，在接待中填入对应的战前或战后剧情。"),
		("assets", "素材与外观", "导入到工程 Resource 下。插图使用文件名引用，同名时应选择新文件名。图片和音频加工结果另存为新文件。外观的动作、方向及锚点保存在 CharacterSkin 下的 ModInfo.Xml。"),
		("catalog", "原版与本地资料", "从游戏根目录只读索引原版。勾选保留其他来源，再读取项目或其他 MOD。选择来源和类型可缩小结果。套用书页只带入表单可表示的部分，请自行核对 ID、插图和脚本。\n\n原版贴图、精灵与音频只读取名称和资源头信息，文件内编号不能直接当作书页编号。备份表按文件名归类，游戏是否使用须单独验证。"),
		("check", "常见错误", "先处理阻断错误。检查重复编号、引用来源、骰子范围和缺失文件。规则过期时重新编译，缺失外部引用时检查来源包。日志分析只读取你选择的已有文件。"),
		("publish", "备份、发布与撤回", "完整工程备份保留源码以及已保存的图片方案、剧情镜头和动作序列。从 ZIP 导入到新空目录即可恢复。发布包排除根目录 Code、制作参数和构建缓存。工坊上传目录在本地生成，随后由你手动上传。\n\n部署时选择 Mods 上级容器本身。程序只管理 RMS_ 前缀的本工程副本。撤回按部署历史逆序恢复。删除 RuinaData 后会失去本地部署记录。"),
		("code", "C# 与 DLL", "先确认引用目录包含游戏 Managed 文件。生成插件工程后检查源文件和依赖再手动编译。不要编译不可信工程。可视化规则单独编译到 StudioRules_ 开头的程序集，不会从手写代码猜测节点。"),
		("xml", "原始参数与外部更改", "打开底部的属性检查器，选择已保存的书页、被动或接待条目，点定位 XML。修改并保存后，点返回可视化核对表单。扩展字段请在源文件中复核。\n\n在同一条目上使用表单和 XML 工作台前先保存修改。外部改动冲突时保留当前草稿副本，再重新读取磁盘内容。Ctrl + F 查找当前文档。"),
		("library", "个人模板", "在编辑页准备好内容，再切换到模板库保存。套用模板后核对 ID 和依赖。可单独导出模板，或用 ZIP 备份整套个人模板。"),
		("settings", "个性化与快捷键", "Ctrl + K 快速跳转，Ctrl + B 收起或显示侧栏，Ctrl + S 保存当前编辑项，Ctrl + Alt + Z / Y 撤销或重做项目写入。Alt + 左右方向键切换访问历史。\n\n功能管理中心可以关闭专业工具。隐藏某项后已有工程数据仍保留。在偏好设置中重新启用即可。")
	};

	private string? _detachedXml;

	private string? _detachedCode;

	private int _cardChapterRaw = 6;

	private int _keypageChapterRaw = 6;

	private static readonly string[] ChapterNames = new string[7] { "传闻", "都市怪谈", "都市传说", "都市恶疾", "都市梦魇", "都市之星", "杂质" };

	private (int Range, int Type, string RangeValue, string Affection)? _originalSpec;

	private string? _previewArtPath;

	private DateTime _previewArtStamp;

	private Dictionary<string, string> _abilityText = new Dictionary<string, string>();

	private Window? _inspectorWindow;

	private bool _inspectorLoading;

	private InspectorTarget? _inspectorReturn;

	private static readonly (string Key, string Label)[] DialogEvents = new (string, string)[5]
	{
		("START_BATTLE", "战斗开始"),
		("BATTLE_VICTORY", "战斗胜利"),
		("DEATH", "自身死亡"),
		("COLLEAGUE_DEATH", "同伴死亡"),
		("KILLS_OPPONENT", "击杀对手")
	};

	internal static readonly Dictionary<string, StudioLayout> BuiltInLayouts = new Dictionary<string, StudioLayout>
	{
		["新手"] = new StudioLayout("dashboard", Collapse: false, 228, "hidden", 270, Output: false),
		["标准"] = new StudioLayout("dashboard", Collapse: false, 218, "hidden", 270, Output: false),
		["书页"] = new StudioLayout("cards", Collapse: true, 218, "left", 260, Output: false, Floating: false, 122, Inspector: true),
		["接待"] = new StudioLayout("receptions", Collapse: true, 218, "right", 280, Output: false),
		["剧情"] = new StudioLayout("story", Collapse: true, 218, "hidden", 270, Output: false),
		["编程"] = new StudioLayout("code", Collapse: true, 218, "left", 265, Output: true),
		["资源"] = new StudioLayout("assets", Collapse: true, 218, "right", 280, Output: false),
		["调试"] = new StudioLayout("check", Collapse: false, 196, "hidden", 270, Output: true, Floating: false, 190)
	};

	private static readonly (string Id, string Title, string Default)[] ActionsMap = new (string, string, string)[9]
	{
		("jump", "全局跳转", "Ctrl+K"),
		("search", "工程搜索", "Ctrl+Shift+F"),
		("help", "离线帮助", "F1"),
		("tasks", "编排本地任务", "Ctrl+Shift+T"),
		("save", "保存当前页", "Ctrl+S"),
		("tree", "切换项目树", "Ctrl+E"),
		("sidebar", "切换侧栏", "Ctrl+B"),
		("undo", "撤销工程修改", "Ctrl+Alt+Z"),
		("redo", "重做工程修改", "Ctrl+Alt+Y")
	};

	private Dictionary<string, KeyGesture> _bindings = new Dictionary<string, KeyGesture>();

	private Window? _outputWindow;

	private string? _ruleFlow;

	private FlowNode? _copiedRuleNode;

	private readonly Dictionary<string, ProjectTab> _projects = new Dictionary<string, ProjectTab>(StringComparer.OrdinalIgnoreCase);

	private string? _activeProjectTab;

	private InvitationTable _invitationTable = InvitationTable.Tables[0];

	private List<InvitationEntry> _invitationItems = new List<InvitationEntry>();

	private InvitationEntry? _invitationOriginal;

	private XElement? _invitationDraft;

	private XElement? _invitationClean;

	private string _invitationName = "";

	private bool _filteringInvitations;

	private bool _invitationCopy;

	private readonly Dictionary<string, Dictionary<string, string>> _invitationChoices = new Dictionary<string, Dictionary<string, string>>();

	private VisualRule? _ruleBaseline;

	private string? _rulesFile;

	private List<VisualRule> _rules = new List<VisualRule>();

	private List<VisualRule> _statusRules = new List<VisualRule>();

	private Dictionary<string, JsonElement>? _ruleExtra;

	private bool _ruleLoading;

	private bool _ruleDirty;

	private (ModProject Project, ProjectSearchQuery Query)? _lastSearch;

	private StoryPair? _story;

	private bool _loadingStory;

	private readonly ObservableCollection<string> _storyLabels = new ObservableCollection<string>();

	private readonly List<string> _workspaceTabs = new List<string>();

	private readonly Stack<string> _back = new Stack<string>();

	private readonly Stack<string> _forward = new Stack<string>();

	private bool _browsing;

	private Bitmap? _preview;

	private IReadOnlyList<ValidationFinding> _findings = Array.Empty<ValidationFinding>();

	private string? _pendingAsset;

	private bool _sidebarCollapsed;

	private readonly DraftSnapshotService _drafts = new DraftSnapshotService();

	private DispatcherTimer? _draftTimer;

	private string? _snapshotProjectKey;

	private bool _closingApproved;

	private bool _confirmingClose;

	private bool _busy;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal LayoutTransformControl WindowZoom;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Grid MainSurface;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Border Sidebar;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal StackPanel Navigation;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal TextBlock SidebarProjectName;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal TextBlock SidebarProjectPath;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Button RevealSidebar;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal TextBlock PageTitle;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal TextBlock PageSubtitle;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal ScrollViewer ToolbarScroll;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal StackPanel MainToolbar;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Button Guide;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Button QuickJump;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Button ToolsV10;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Button SearchProject;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Button TranslationTable;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Button UndoProject;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Button RedoProject;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Button ToolbarOpen;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Button ToolbarNew;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal ScrollViewer ProjectStrip;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal StackPanel ProjectTabs;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Border TabStrip;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Button BackPage;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Button ForwardPage;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal StackPanel OpenTabs;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Border LeftHost;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Grid TreePane;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Button CloseTree;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Button DockLeft;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Button DockRight;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Button FloatTree;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Button ReloadTree;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal TextBox TreeSearch;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal TreeView ProjectTree;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal TextBlock TreeInfo;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Border RightHost;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Border InspectorHost;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Grid InspectorPane;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Button CloseInspector;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Button FloatInspector;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Button NarrowInspector;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Button WidenInspector;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal TextBlock InspectorTitle;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal TextBlock InspectorState;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal StackPanel InspectorForm;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal TextBox InspectorName;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal TextBlock InspectorMetricLabel;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal NumericUpDown InspectorMetric;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal SelectableTextBlock InspectorSummary;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Button InspectDetails;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Button InspectLinks;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Button InspectXml;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Button InspectVisual;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Button InspectRule;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Button InspectorHelp;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal TextBlock InspectorNote;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Border OutputPane;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Grid OutputBody;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal ListBox OutputHistory;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Button ClearOutput;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Button FloatOutput;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal ScrollViewer WorkspaceScroll;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Border WorkspaceFrame;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal StackPanel DashboardPage;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Border WelcomeProfiles;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Button SkipWelcome;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal WrapPanel PinnedPages;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal TextBlock ProjectIdentity;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal TextBlock ProjectTitle;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal TextBlock ProjectDescription;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal StackPanel WorkspaceActions;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Button QuickPackage;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal StackPanel StartActions;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Button QuickCardMetric;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal TextBlock CardCount;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Button QuickKeyMetric;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal TextBlock KeypageCount;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Button QuickPassiveMetric;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal TextBlock PassiveCount;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Button QuickAssetMetric;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal TextBlock ResourceCount;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Button RecentImport;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal ListBox DashboardRecent;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal TextBlock EmptyRecent;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Button OpenRecent;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Button WorkflowGuide;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Button QuickScript;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Button QuickSearch;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Button QuickTranslate;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Button MigrateProject;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Button ProjectSnapshots;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Button Transfer;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Button NewWorkspace;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Button QuickGuide;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal TextBlock ProjectPath;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Border EditorPage;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal TextBlock EditorHeading;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal TextBlock EditorHint;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Grid CardEditor;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal TextBox CardSearch;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal ListBox CardList;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Button CardLinks;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Button CardExtras;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Border CardPreviewOuter;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Border CardPreviewFrame;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Border CardPreviewCost;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal TextBlock CardPreviewCostText;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal TextBlock CardPreviewType;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal TextBlock CardPreviewName;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Border PreviewArtworkButton;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Image CardPreviewArt;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal TextBlock CardPreviewArtHint;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal TextBlock CardPreviewMeta;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal TextBlock CardPreviewEffect;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal ItemsControl CardPreviewDice;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal TextBox CardName;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal TextBox CardId;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal ComboBox CardRarity;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal NumericUpDown CardCost;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal ComboBox CardChapter;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal NumericUpDown CardPriority;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal ComboBox CardRange;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal ComboBox CardAffection;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal CheckBox CardOnly;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal CheckBox CardExhaust;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal TextBox CardArtwork;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Button ChooseArtworkFile;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Button ChoosePageEffect;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Button ClearPageEffect;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal TextBlock CardScriptLabel;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal TextBox CardScript;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal TextBlock RawDiceLabel;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal TextBox DiceRows;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Grid KeypageEditor;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal TextBox KeypageSearch;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal ListBox KeypageList;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Button KeypageLoadout;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Button KeypageLinks;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Button KeypageExtras;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Button MotionSounds;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal ComboBox KeypageKind;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal TextBox KeypageId;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal TextBox KeypageName;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal ComboBox KeypageChapter;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal NumericUpDown KeypageHp;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal NumericUpDown KeypageBreak;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal NumericUpDown SpeedMin;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal NumericUpDown SpeedMax;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal NumericUpDown StartLight;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal NumericUpDown MaxLight;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal NumericUpDown AddedDraw;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal NumericUpDown SpeedDice;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal TextBox BookIcon;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal TextBox CharacterSkin;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal StackPanel AppearanceOptions;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal TextBox SkinSource;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal CheckBox RandomFace;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal ComboBox SResist;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal ComboBox PResist;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal ComboBox HResist;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal ComboBox SBResist;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal ComboBox PBResist;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal ComboBox HBResist;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal ComboBox KeypageRarity;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal TextBox KeypagePassives;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Button OrderPassives;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Grid PassiveEditor;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal TextBox PassiveSearch;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal ListBox PassiveList;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Button PassiveLinks;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Button PassiveExtras;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal TextBox PassiveId;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal TextBox PassiveName;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal ComboBox PassiveRarity;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal NumericUpDown PassiveCost;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal TextBlock PassiveScriptLabel;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal TextBox PassiveScript;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Button ChoosePassiveEffect;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Button ClearPassiveEffect;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal TextBox PassiveDescription;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Grid ReceptionEditor;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal WrapPanel InvitationTabs;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal TextBox ReceptionSearch;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal ListBox ReceptionList;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Button NewInvitation;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Button CopyInvitation;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal TextBlock InvitationSource;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Button ReceptionLinks;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal TextBlock InvitationSummary;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Button DeleteInvitation;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Button SaveInvitation;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal TextBlock InvitationFeedback;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal StackPanel InvitationFields;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Grid CodeEditor;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal ComboBox CodeTemplate;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal TextBox CodeClassName;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal NumericUpDown CodeValue;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal ComboBox CodeDiceType;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Button GameApi;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Button FormatCode;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Button OfflineBuild;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Button CompileAndSave;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Button SymbolTools;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Button CompilerRefs;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Button RecognizeCode;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Button SourceDiff;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Button CodeTrace;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Button SourceIde;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal TextBlock CodeLocation;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Button StartBuild;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Button CancelBuild;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal TextEditor CodePreviewEditor;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Grid XmlEditor;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal TextBox XmlQuery;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal TextBlock XmlLocation;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal TextBox XmlFileFilter;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal ListBox XmlFileList;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal TextEditor XmlSourceEditor;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Grid AssetsEditor;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Button FolderAssets;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Button CreateCostume;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Button ProjectCover;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Button AssetDesk;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Button AudioBatch;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal TextBlock AssetSummary;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal ListBox AssetList;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Image AssetPreview;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal TextBlock AssetInfo;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Button EditPicture;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Button EditWave;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Button EditMotion;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Button UseCurrentArtwork;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal StackPanel RulePage;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal WrapPanel RuleTemplateTools;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Button RuleExport;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal ComboBox RuleSaved;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Button RuleBuild;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Button RuleSamples;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Button RuleSentence;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Button EditNodes;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Button RuleBlueprint;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Button RuleStatuses;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Button RuleApi;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal TextBox RuleName;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal ComboBox RuleTrigger;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal StackPanel RuleParams;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal ComboBox RuleTarget;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal NumericUpDown RuleChance;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal NumericUpDown RuleHp;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal NumericUpDown RuleLimit;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal NumericUpDown RuleStrength;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal NumericUpDown RuleHeal;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal NumericUpDown RuleDraw;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal NumericUpDown RuleLight;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal TextBlock RuleDescription;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Button RulePreviewSource;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Button RuleApply;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal StackPanel SimulationOptions;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal NumericUpDown SimHealth;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal NumericUpDown SimMax;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal NumericUpDown SimEvents;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Button RuleSimulate;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Button RuleDebug;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal SelectableTextBlock RuleOutput;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal StackPanel StoryPage;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal ComboBox StoryFile;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal TextBox StoryNewName;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal TextBlock StoryNotice;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Grid StoryBody;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal WrapPanel StoryOrderTools;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal ListBox StoryLines;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal TextBox ScriptInput;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Button ImportScript;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Button AppendScript;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal StackPanel StoryFields;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Button SceneEdit;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Button StoryBoardButton;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Button StoryCsvButton;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Button ReplayStory;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal TextBlock StoryCast;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal TextBlock StoryPreview;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal TextBox StorySpeaker;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal TextBox StoryRole;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal TextBox StoryContent;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal TextBox StoryModel;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal TextBox StoryVoice;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal TextBox StoryBg;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal TextBox StoryBgm;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal TextBox StoryFilter;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Grid CatalogPage;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal WrapPanel CatalogButtons;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal CheckBox CatalogCombine;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Button ManageIndex;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Button CatalogRefresh;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Button CatalogPause;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Button CatalogCancel;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal TextBlock CatalogLocation;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal ComboBox CatalogOrigin;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal ComboBox CatalogKind;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal TextBox CatalogSearch;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal TextBlock CatalogStatus;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal ListBox CatalogList;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal TextBlock CatalogTitle;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal TextBlock CatalogMeta;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal TextBlock CatalogSummary;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Image CatalogImage;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal TextBlock CatalogDetail;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal SelectableTextBlock CatalogRaw;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Button CatalogDraft;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Button CatalogShowImage;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Button CatalogCopy;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Button CatalogUsage;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal CheckBox CatalogViewXml;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal TextBlock CatalogIssues;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Grid CheckEditor;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Button ReadLog;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Button ReportMarkdown;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Button ReportJson;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Button CheckBackup;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Button ReviewPackage;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Button LocalSurvey;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Button ValidationNote;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal TextBlock CheckSummary;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal CheckBox OnlyErrors;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Button LocateXml;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal ListBox FindingList;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal TextBox CheckOutput;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Grid PublishEditor;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Button PublishZip;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Button ExportWorkshop;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Button PublishBackup;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Button LaunchOfficial;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Button ExportSets;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Button DeployLocal;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Button Withdraw;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Button TaskList;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal TextBlock WorkshopNote;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal TextBlock BackupNote;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Grid LibraryEditor;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal ComboBox LibraryCategory;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal TextBox LibraryTemplateName;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal TextBox LibraryTemplateDescription;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal TextBlock LibraryPathText;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal TextBox TemplateSearch;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal WrapPanel TemplateOptions;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal CheckBox OnlyFavorites;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal ListBox TemplateList;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal TextBlock TemplateDetails;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal StackPanel SettingsEditor;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal StackPanel PreferenceSections;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Button PreferenceHome;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Button PreferenceLook;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Button PreferenceEditing;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Button PreferenceFiles;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Button PreferenceMaintenance;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Grid PreferenceOverview;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal TextBlock FeatureCount;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Button ManageFeatures;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Button CustomizeToolbar;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal TextBlock PreferenceScope;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal TextBlock PreferenceInfo;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Button SwitchScope;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal WrapPanel PreferencesTransfer;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Button ExportPreferences;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Button BackupPreferences;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Button RestorePreferences;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Grid PreferenceAppearance;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal ComboBox SettingTheme;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal ComboBox SettingAccent;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal ComboBox SettingDensity;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal ComboBox SettingUiFontSize;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal NumericUpDown PreferenceZoom;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal StackPanel SidebarOptions;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal NumericUpDown SidebarSize;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal NumericUpDown TreeSize;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Grid PreferenceEditor;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal ComboBox SettingDefaultLanguage;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal CheckBox SettingLivePreview;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal CheckBox SettingRarityColors;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal NumericUpDown SettingFrameLength;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal StackPanel SourcePreferences;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal ComboBox SettingEditorFont;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal NumericUpDown SettingEditorFontSize;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal CheckBox SettingWordWrap;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal CheckBox SettingLineNumbers;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Grid PreferenceBehavior;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal CheckBox SettingConfirmDeletes;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal CheckBox SettingBackups;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal StackPanel HistoryOptions;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal NumericUpDown HistoryBudget;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Button AutoHistory;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal CheckBox SettingReopenLastProject;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal NumericUpDown SettingRecentLimit;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal ListBox RecentProjectsList;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal StackPanel PreferenceData;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Button PluginManager;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Button RecoveryCenter;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Button ComponentManager;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Button SpaceReport;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Button PortablePaths;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Button OfflineUpdate;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Button PresetsFolder;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Button ToggleInspector;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Button Layouts;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Button ToggleTree;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Button ToggleOutput;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal TextBlock HistoryNotice;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal TextBlock StatusText;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal TextBlock DraftStatus;

	[CompilerGenerated]
	private static Action<object> _0021XamlIlPopulateOverride = null;

	private string KeypageFile
	{
		get
		{
			if (!(Selected(KeypageKind) == "Enemy"))
			{
				return "EquipPage_Librarian.xml";
			}
			return "EquipPage_Enemy.xml";
		}
	}

	private bool DiceOrderChanged
	{
		get
		{
			if (CardList.SelectedItem != null)
			{
				DiceEdit diceEdit = _diceEdit;
				if ((object)diceEdit != null)
				{
					return diceEdit.Sources.Where((int? source, int index) => source != index).Any();
				}
			}
			return false;
		}
	}

	private int?[]? DiceSourceIndices
	{
		get
		{
			if (CardList.SelectedItem != null)
			{
				DiceEdit edit = _diceEdit;
				if ((object)edit != null)
				{
					string text = DiceRows.Text ?? "";
					if (edit.Text == text)
					{
						return edit.Sources;
					}
					List<string[]> before = DiceRowCodec.Parse(edit.Text, validate: false);
					List<string[]> after = DiceRowCodec.Parse(text, validate: false);
					return ModProjectService.MatchDiceRows(before, after).Select((int? source) =>
					{
						if (!source.HasValue)
						{
							return (int?)null;
						}
						int valueOrDefault = source.GetValueOrDefault();
						return edit.Sources[valueOrDefault];
					}).ToArray();
				}
			}
			return null;
		}
	}

	private bool XmlDirty
	{
		get
		{
			if (_currentXmlPath != null)
			{
				return XmlSourceEditor.Text != _originalXml;
			}
			return false;
		}
	}

	private bool CodeDirty => CodePreviewEditor.Text != _originalCode;

	private bool HasFormDrafts
	{
		get
		{
			if (!_ruleDirty && !StoryDirty && !InvitationDirty && !FormChanged("Card") && !FormChanged("Keypage"))
			{
				return FormChanged("Passive");
			}
			return true;
		}
	}

	private bool SameSpec
	{
		get
		{
			(int, int, string, string)? originalSpec = _originalSpec;
			if (originalSpec.HasValue)
			{
				(int, int, string, string) valueOrDefault = originalSpec.GetValueOrDefault();
				if (valueOrDefault.Item2 == CardAffection.SelectedIndex)
				{
					return valueOrDefault.Item1 == CardRange.SelectedIndex;
				}
			}
			return false;
		}
	}

	private bool InspectorActive
	{
		get
		{
			if (EnabledFeature("inspector") && _settings.InspectorOpen)
			{
				return !_dockClosed;
			}
			return false;
		}
	}

	private bool CanPreviewRule
	{
		get
		{
			if (EnabledFeature("rules") && EnabledFeature("code"))
			{
				return EnabledFeature("ruleSource");
			}
			return false;
		}
	}

	private double CollapseThreshold => (double)(1030 * _settings.ZoomPercent) / 100.0;

	private Button[] ToolbarButtons => new Button[9] { Guide, QuickJump, ToolsV10, SearchProject, TranslationTable, UndoProject, RedoProject, ToolbarOpen, ToolbarNew };

	private bool InvitationDirty
	{
		get
		{
			if (_invitationDraft != null)
			{
				if (!_invitationCopy && !(_invitationName != (_invitationOriginal?.Name ?? "")))
				{
					return !XNode.DeepEquals(_invitationClean, _invitationDraft);
				}
				return true;
			}
			return false;
		}
	}

	private bool StoryDirty => _story?.Dirty ?? false;

	private XElement? StoryLine => _story?.Lines.ElementAtOrDefault(StoryLines.SelectedIndex);
}
