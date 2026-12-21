using System;
using System.Collections.Generic;
using System.Linq;
using RuinaModStudio.Models;

namespace RuinaModStudio.Services;

internal static class FeatureCatalog
{
	public static readonly Feature[] Items = new Feature[]
	{
		new Feature("diceGestures", "内容编辑", "骰子拖动与快捷菜单", "拖动排序，右键复制和粘贴当前草稿的骰子"),
		new Feature("unitGestures", "内容编辑", "阵型拖动", "从本地敌人选择器拖入，或在阵型中拖动交换位置"),
		new Feature("loadout", "内容编辑", "角色配装", "查看专属书页、同编号敌方牌组和书页故事，修改本工程专属关联"),
		new Feature("fieldGuide", "常用工具", "参数速查", "按字段查找含义、编辑器默认值、建议和已读取的原版示例"),
		new Feature("batchSheet", "常用工具", "批量编辑表", "在工具箱使用多选、公式和表格任务，一次预览并提交"),
		new Feature("appearance", "内容编辑", "外观与随机脸部", "选择项目外观或原版外观，设置随机脸部"),
		new Feature("sortPassives", "内容编辑", "被动排序", "调整被动顺序或移除单项"),
		new Feature("storyBoard", "内容编辑", "多轨时间轴", "随对白查看和选择场景、角色、音频及镜头，核对演出关联"),
		new Feature("storyCamera", "内容编辑", "预览镜头", "调节预览缩放、横移、淡入、时长及备注，参数单独保存在本机"),
		new Feature("storyCsv", "内容编辑", "剧情翻译表", "按场景和 ID 导出对白，预览并回填其他语言的译文"),
		new Feature("scriptCues", "内容编辑", "剧本演出指令", "识别 TXT 行首指令或表格扩展列，提供待匹配资源列表"),
		new Feature("artRecipes", "内容编辑", "图片用途方案", "分别保存、读取及删除各源图的编辑参数"),
		new Feature("artBatch", "内容编辑", "批量图片处理", "将当前参数应用于多张工程图片，另存同目录副本，整批撤销"),
		new Feature("artLayers", "内容编辑", "图片图层", "支持叠加图层、混合、蒙版与描边"),
		new Feature("motionParts", "内容编辑", "动作分层合成", "与身体贴图合成头部、武器、特效，导出 PNG 或独立外观副本"),
		new Feature("motionFrames", "内容编辑", "动作关键帧", "逐帧编排时长、动作与部件变化，保存和播放序列"),
		new Feature("scenes", "内容编辑", "演出面板", "逐句设置角色、音效、背景切换及音乐参数"),
		new Feature("replay", "内容编辑", "剧情回放", "从选定对白开始预览演出轨道"),
		new Feature("multiSource", "内容编辑", "多来源联合检索", "保留已读取的来源，支持筛选原版、工程及其他 MOD"),
		new Feature("logFollow", "常用工具", "日志追踪", "手动开启后，每秒读取新增日志，关闭日志窗口时停止"),
		new Feature("modSurvey", "常用工具", "本地 MOD 对照", "按需扫描所选目录的清单、占用、依赖和程序集版本"),
		new Feature("deliveryChecks", "常用工具", "交付检查", "额外核对打包结构、DLL 引用和翻译缺失"),
		new Feature("evidence", "常用工具", "验证记录", "为当前项目记录验证等级、环境、依据及未测范围，保存本地报告"),
		new Feature("deliverySets", "常用工具", "分类导出", "查看各类包的内容与排除项，导出到便携目录"),
		new Feature("runtimeZip", "常用工具", "运行 ZIP", "从总览、发布页、分类导出或本地任务生成游戏运行包"),
		new Feature("workshopFolder", "常用工具", "工坊上传目录", "仅在本机生成文件夹，由你自行上传"),
		new Feature("sourceBackup", "常用工具", "完整工程备份", "导出含源码和制作参数的工程，手动快照由独立开关控制"),
		new Feature("checkExport", "常用工具", "导出检查报告", "项目检查、分类导出与本地任务中的报告文件"),
		new Feature("deltaExport", "常用工具", "增量更新包", "与上次发布 ZIP 对比，输出变更文件和删除清单"),
		new Feature("mediaExport", "常用工具", "独立素材包", "按原目录导出工程中的媒体文件"),
		new Feature("deploy", "常用工具", "本地部署", "对比并更新本工具管理的副本，支持撤回"),
		new Feature("tasks", "常用工具", "本地任务", "保存并运行备份、检查及打包流程"),
		new Feature("logs", "常用工具", "日志分析", "手动读取、筛选和对比已有日志"),
		new Feature("official", "常用工具", "官方编辑器入口", "显示手动打开官方编辑器的按钮"),
		new Feature("ruleParams", "效果制作", "参数填空", "设置体力、概率、目标、次数和基础效果"),
		new Feature("ruleSentence", "效果制作", "中文句式", "通过可点击字段编辑规则"),
		new Feature("ruleSamples", "效果制作", "规则预设", "使用常见规则作为草稿"),
		new Feature("blueprint", "效果制作", "节点画布", "拖动节点、连接分支、自动整理"),
		new Feature("ruleStatuses", "效果制作", "自定义状态", "编辑状态定义及引用"),
		new Feature("ruleMechanics", "效果制作", "阶段与战斗机制", "在积木与画布中配置阶段、角色、地图及战斗事件"),
		new Feature("ruleApi", "效果制作", "效果能力说明", "查看可制作对象、实际接口与限制"),
		new Feature("ruleDebug", "效果制作", "单步与批量模拟", "断点、变量观察及多次模拟"),
		new Feature("ruleCodeNode", "源码与高级参数", "手写代码节点", "在规则中嵌入 C# 语句。编辑时不运行"),
		new Feature("nodes", "效果制作", "积木与分支", "设置嵌套条件、计数、阶段和状态，关闭后保留已有节点"),
		new Feature("ruleCompile", "内容编辑", "可视化规则编译", "隐藏 C# 后仍可单独编译可视化效果"),
		new Feature("simulation", "内容编辑", "效果模拟", "显示离线触发测试"),
		new Feature("help", "常用工具", "离线帮助", "按 F1 打开当前工作区的使用说明"),
		new Feature("workflowGuide", "常用工具", "制作流程对照", "在总览和帮助中查找官方功能对应的操作、输出与限制，跳到相关工作区"),
		new Feature("prefTransfer", "常用工具", "导入导出偏好", "迁移开关、主题、布局和编辑设置"),
		new Feature("diagnostics", "后台任务", "本地诊断日志", "在便携目录记录异常，限额 4 MiB，停用后不再写新记录"),
		new Feature("components", "常用工具", "离线组件", "管理本地数据包，停用后参数速查仅使用内置资料"),
		new Feature("scanPause", "常用工具", "暂停读取", "允许在建立资料索引时暂停和继续"),
		new Feature("thumbnailCache", "后台任务", "缩略图缓存", "预览时复用本地缩略图，停用后直接读取原图"),
		new Feature("deltaSnapshots", "常用工具", "增量快照", "手动快照可按内容复用未变化文件，关闭后保留已保存的快照"),
		new Feature("space", "常用工具", "空间统计", "按需统计本地目录和重复文件"),
		new Feature("layout", "常用工具", "记住侧栏布局", "保存侧栏宽度和折叠状态"),
		new Feature("images", "内容编辑", "图片处理", "裁剪、旋转、翻转、亮度、缩放、另存 PNG 或 JPEG"),
		new Feature("assetDesk", "内容编辑", "素材管理", "按标签、用途与重复内容筛选，检查工程素材引用"),
		new Feature("assetRelink", "内容编辑", "批量重命名与替换", "预览工程素材改名和引用变更，可整批撤销"),
		new Feature("assetShelf", "内容编辑", "共享素材库", "在便携目录保存副本，按原相对路径取用"),
		new Feature("waveConvert", "内容编辑", "WAV 格式转换", "选择采样率、声道与输出编码，可批量另存"),
		new Feature("audio", "内容编辑", "音频编辑", "波形、试听、裁剪、淡入淡出、循环和拼接 WAV"),
		new Feature("motion", "内容编辑", "角色动作", "调整自定义外观锚点、头部和动作，循环查看贴图"),
		new Feature("migrateProject", "常用工具", "迁移当前工程", "复制完整目录，逐文件校验，打开新位置并保留原件"),
		new Feature("portablePaths", "常用工具", "便携目录", "查看目录用途和相对位置，按需创建预留目录"),
		new Feature("offlineUpdate", "常用工具", "离线更新与回退", "核对本地 V1.0 便携包，退出后更新并保留回退副本"),
		new Feature("autoHistory", "后台任务", "自动文件历史", "保存修改前的文件，按总空间限额清理旧记录，可查看差异与恢复"),
		new Feature("manualSnapshots", "常用工具", "工程快照", "备份、查看差异、恢复单个文件或整份副本"),
		new Feature("scriptImport", "内容编辑", "剧本导入", "从 TXT、CSV、XLSX 预览并追加对白"),
		new Feature("extras", "源码与高级参数", "书页与被动详细参数", "外观变更、数量上限、装备加值和被动归属等"),
		new Feature("sounds", "内容编辑", "角色动作音效", "按动作设置胜负音效和外部资源开关"),
		new Feature("ruleTemplates", "常用工具", "规则模板迁移", "携带引用状态，检查同名冲突与手写代码"),
		new Feature("templateTools", "常用工具", "模板收藏与参数", "按标签筛选、收藏复用，应用前设置参数和检查依赖"),
		new Feature("recognizeCode", "源码与高级参数", "识别内置代码模板", "完整匹配后回填模板参数，保持代码原样"),
		new Feature("sourceDiff", "源码与高级参数", "C# 差异与快照", "比较磁盘、草稿和手动快照，可恢复为草稿"),
		new Feature("codeTrace", "源码与高级参数", "堆栈定位", "根据粘贴的调用堆栈定位本工程文件和行号"),
		new Feature("sourceIde", "源码与高级参数", "外部编辑器", "使用系统关联的编辑器打开当前脚本"),
#if LITE
#else
		new Feature("symbolTools", "源码与高级参数", "C# 符号导航", "查找定义与引用，预览并重命名局部或私有符号"),
		new Feature("compilerRefs", "源码与高级参数", "离线编译引用", "选择工程 Assemblies 下的其他 DLL，仅读取元数据"),
		new Feature("api", "源码与高级参数", "游戏 API 查询", "查询类型和成员，可独立关闭名称补全"),
		new Feature("format", "源码与高级参数", "C# 格式化", "手动整理当前代码，保留编辑器撤销"),
		new Feature("offlineBuild", "源码与高级参数", "内置编译与诊断", "只编译 Code 下的 .cs 文件，不运行外部构建脚本"),
#endif
		new Feature("projectTabs", "常用工具", "同窗工程标签", "保留工程列表、访问的页面和各自撤销记录，切换前确认未保存的修改"),
		new Feature("transferMedia", "常用工具", "随记录复制素材", "可手选图像和音频，或附带已识别的外观、剧情与素材，禁止覆盖不同内容"),
		new Feature("indexCache", "后台任务", "资料索引缓存", "复用未变化的文档，按需把只读索引副本保存到本机，支持清理"),
		new Feature("workspaces", "常用工具", "工作区布局", "任务布局、命名保存、重置与独立输出窗口"),
		new Feature("shortcuts", "常用工具", "自定义快捷键", "修改主窗口快捷键，关闭后恢复默认组合"),
		new Feature("quickFind", "常用工具", "全局跳转", "检索当前工程、已读取来源、帮助与命令"),
		new Feature("phonetic", "常用工具", "拼音匹配", "全局跳转支持中文全拼和首字母"),
		new Feature("jumpHistory", "常用工具", "跳转历史", "在本地记住最近打开的目标，可以清空"),
		new Feature("jumpStars", "常用工具", "跳转收藏", "收藏常用目标，再次选择直接打开"),
		new Feature("inspector", "常用工具", "属性检查器", "右侧或浮动查看当前记录、编辑常用属性、定位数据来源"),
		new Feature("catalogMedia", "内容编辑", "原版媒体索引", "在本机数据中检索贴图、精灵和音频信息"),
		new Feature("catalogArchive", "内容编辑", "原版备份表", "单独检索带备份标记的原版表，不作为游戏启用的依据"),
		new Feature("ruleSource", "源码与高级参数", "规则源码预览", "查看可视化规则生成的只读 C#，保留已有代码草稿"),
		new Feature("tree", "常用工具", "项目树与停靠", "Ctrl + E 切换，支持左右停靠和独立浮动"),
		new Feature("output", "常用工具", "底部输出区", "仅在当前窗口保留最近 120 条状态"),
		new Feature("multiWindow", "常用工具", "多窗口", "从总览在独立窗口打开其他工程"),
		new Feature("transfer", "常用工具", "跨工程复制", "复制记录、可选依赖及默认语言文本，预览 ID 冲突"),
		new Feature("links", "内容编辑", "关联与掉落预览", "按类型查找引用，展开接待经过敌人、掉落和牌组的关联"),
		new Feature("changeId", "内容编辑", "修改编号", "在关联面板调整战斗书页或被动编号并同步已识别引用"),
		new Feature("cards", "内容编辑", "战斗书页", "编辑书页、插图和骰子"),
		new Feature("keypages", "内容编辑", "核心书页", "编辑角色属性、抗性和被动"),
		new Feature("passives", "内容编辑", "被动能力", "制作和管理被动条目"),
		new Feature("receptions", "内容编辑", "接待编辑", "波次、敌人、牌组、掉落、台词、故事"),
		new Feature("rules", "内容编辑", "可视化效果", "组合触发条件、模拟、编译和关联效果"),
		new Feature("story", "内容编辑", "剧情工作区", "编排对白、场景音乐、角色和背景"),
		new Feature("tabs", "常用工具", "工作区标签与历史", "切换已打开的页面，保留工作草稿"),
		new Feature("formation", "内容编辑", "阵型预览", "查看接待站位，交换敌方位置"),
		new Feature("catalog", "内容编辑", "数据浏览器", "只读检索原版、当前项目与本地 MOD"),
		new Feature("assets", "内容编辑", "资源管理", "浏览插图和项目文件"),
		new Feature("library", "内容编辑", "我的模板库", "复用书页、被动等个人模板"),
		new Feature("code", "源码与高级参数", "C# 效果工坊", "显示脚本工作区、代码模板和源码入口"),
		new Feature("xml", "源码与高级参数", "XML 工作台", "打开 XML 文本与检查结果定位"),
		new Feature("scripts", "源码与高级参数", "手填脚本类名", "控制书页、被动、骰子、波次和敌人的脚本参数，隐藏后仍可选择效果预设"),
		new Feature("diceText", "源码与高级参数", "骰子原始参数", "隐藏后仍可使用可视化骰子编辑器"),
		new Feature("highlight", "源码与高级参数", "语法高亮", "按需加载 TextMate，关闭后释放编辑器高亮"),
		new Feature("toolbox", "常用工具", "工具箱", "批量编辑、引用追踪、差异对比和封面"),
		new Feature("search", "常用工具", "项目搜索", "搜索已保存文件，快捷键 Ctrl + Shift + F"),
		new Feature("translations", "常用工具", "翻译表", "导入、导出多语言 CSV"),
		new Feature("presets", "常用工具", "效果预设", "在书页、骰子和被动中选择效果"),
		new Feature("publish", "常用工具", "打包与发布", "导出 ZIP、工坊上传目录或备份"),
		new Feature("customToolbar", "工作区个性化", "工具栏与快捷入口", "调整顶部按钮的顺序和显示，在总览固定工作区"),
		new Feature("fieldHints", "辅助行为", "参数悬停提示", "显示参数含义和表单范围。仍可手动打开速查"),
		new Feature("liveReview", "辅助行为", "可视化规则实时检查", "编辑时显示规则说明或错误，保存与编译仍会检查"),
		new Feature("autoDescription", "辅助行为", "自动填写描述", "套用可视化规则时，仅为描述为空的被动填入中文说明"),
		new Feature("motionLoop", "辅助行为", "动作循环预览", "允许启动循环播放，关闭后仍可逐帧查看动作和编辑参数"),
		new Feature("wavePlayback", "辅助行为", "音频试听", "允许播放编辑中的 WAV，关闭后仍可处理波形和保存"),
		new Feature("catalogRefresh", "辅助行为", "资料刷新", "提供刷新最近读取来源的按钮，可继续手动选择新来源"),
#if LITE
#else
		new Feature("completion", "辅助行为", "API 名称补全", "支持 Ctrl + 空格和双击补全。关闭后保留手动查询"),
#endif
		new Feature("taskConditions", "本地任务", "执行条件", "按工程状态判断是否运行步骤，保留已配置的条件"),
		new Feature("taskDrag", "本地任务", "任务拖动排序", "停用后仍可使用上移和下移按钮"),
		new Feature("editorPlugins", "离线扩展", "编辑器插件", "管理本地声明式插件，停用后不再加载任何扩展"),
		new Feature("pluginChecks", "离线扩展", "扩展检查与框架", "在检查面板和报告附加已授权插件的非阻断建议"),
		new Feature("pluginNodes", "离线扩展", "扩展节点预设", "可将插件提供的基础节点加入主线"),
		new Feature("pluginFormats", "离线扩展", "扩展对白格式", "粘贴转换其他格式的对白"),
		new Feature("pluginMedia", "离线扩展", "扩展图片工具", "按预设另存图片，不覆盖原文件"),
		new Feature("pluginThemes", "离线扩展", "扩展主题", "使用已授权插件提供的强调色"),
		new Feature("uiLanguage", "离线扩展", "界面语言包", "从授权扩展中读取导航、工具栏和主要操作标签，未翻译时保留中文"),
		new Feature("glossary", "离线扩展", "翻译术语库", "检查缺失或未按术语翻译的内容"),
		new Feature("lessons", "离线扩展", "可编辑练习", "在帮助中编辑本地练习并预览结果"),
		new Feature("recovery", "离线扩展", "异常启动恢复", "识别上次未正常退出并保留可用配置，手动安全模式始终可用"),
		new Feature("snapshots", "后台任务", "自动草稿快照", "每五秒保存修改过的表单，关闭后暂停新快照"),
		new Feature("stageComposition", "内容编辑", "剧情构图预览", "在剧情页按对白查看背景、人物、遮挡区域和不同比例的构图"),
		new Feature("waveSpeech", "内容编辑", "同波台词检查", "在项目检查中提示共用唯一开场、同伴阵亡或胜利台词的来宾"),
		new Feature("guestKit", "内容编辑", "配装与发言", "在战斗工坊批量复制敌方核心、牌组，区分每位来宾的台词"),
		new Feature("motionLab", "内容编辑", "攻击演出", "在战斗工坊编排逐骰动作、位移、声效与命中时机"),
		new Feature("roundLab", "内容编辑", "跨幕模拟", "在战斗工坊观察多幕光芒、手牌、状态和触发日志"),
		new Feature("enemyPlanner", "内容编辑", "敌人 AI", "在战斗工坊预览选牌优先级和目标策略"),
		new Feature("floorLab", "内容编辑", "战斗地图", "在战斗工坊叠图、调整位置、试听三档音乐并导出")
	};

	public static readonly Dictionary<string, string[]> Profiles = new Dictionary<string, string[]>
	{
		["新手"] = new string[5] { "extras", "code", "xml", "scripts", "diceText" },
		["纯可视化"] = new string[8] { "extras", "code", "xml", "scripts", "diceText", "highlight", "search", "toolbox" },
		["极简"] = new string[9] { "code", "xml", "scripts", "diceText", "highlight", "search", "toolbox", "library", "translations" },
		["书页制作"] = new string[6] { "receptions", "code", "xml", "scripts", "diceText", "translations" },
		["接待制作"] = new string[5] { "code", "xml", "scripts", "diceText", "library" },
		["剧情制作"] = new string[7] { "code", "xml", "scripts", "diceText", "passives", "keypages", "cards" },
		["素材整理"] = new string[10] { "cards", "keypages", "passives", "receptions", "code", "xml", "library", "translations", "scripts", "diceText" },
		["专业开发"] = new string[1] { "translations" },
		["完整"] = Array.Empty<string>()
	};

	internal static readonly string[] Legacy = new string[22]
	{
		"cards", "keypages", "passives", "receptions", "rules", "story", "tabs", "formation", "catalog", "assets",
		"library", "code", "xml", "scripts", "diceText", "highlight", "toolbox", "search", "translations", "presets",
		"publish", "snapshots"
	};

	internal static string? Parent(string id)
	{
		switch (id)
		{
		case "taskConditions":
		case "taskDrag":
			return "tasks";
		case "glossary":
			return "translations";
		case "lessons":
			return "help";
		case "pluginChecks":
		case "pluginThemes":
		case "pluginNodes":
		case "pluginMedia":
		case "pluginFormats":
		case "uiLanguage":
			return "editorPlugins";
		case "completion":
			return "api";
		case "motionLoop":
			return "motion";
		case "wavePlayback":
			return "audio";
		case "catalogRefresh":
			return "catalog";
		case "liveReview":
		case "autoDescription":
			return "rules";
		case "fieldHints":
			return "fieldGuide";
		case "thumbnailCache":
		case "scanPause":
			return "catalog";
		case "deltaSnapshots":
			return "manualSnapshots";
		case "transferMedia":
			return "transfer";
		case "indexCache":
			return "catalog";
		case "phonetic":
		case "jumpHistory":
		case "jumpStars":
			return "quickFind";
		case "fieldGuide":
			return "help";
		case "diceGestures":
			return "cards";
		case "unitGestures":
			return "formation";
		case "loadout":
			return "keypages";
		case "batchSheet":
			return "toolbox";
		case "sortPassives":
		case "appearance":
		case "sounds":
			return "keypages";
		case "storyCsv":
		case "storyBoard":
			return "story";
		case "storyCamera":
			return "storyBoard";
		case "scriptCues":
			return "scriptImport";
		case "artBatch":
		case "artRecipes":
		case "artLayers":
			return "images";
		case "motionParts":
			return "motion";
		case "motionFrames":
			return "motionParts";
		case "scriptImport":
		case "replay":
		case "scenes":
			return "story";
		case "ruleApi":
		case "ruleStatuses":
		case "ruleSentence":
		case "ruleSamples":
		case "ruleMechanics":
		case "ruleParams":
		case "blueprint":
			return "rules";
		case "ruleDebug":
			return "simulation";
		case "ruleCodeNode":
			return "code";
		case "ruleCompile":
		case "simulation":
		case "nodes":
			return "rules";
		case "assetRelink":
		case "assetShelf":
			return "assetDesk";
		case "waveConvert":
			return "audio";
		case "assetDesk":
		case "motion":
		case "images":
		case "audio":
			return "assets";
		case "catalogArchive":
		case "catalogMedia":
			return "catalog";
		case "ruleSource":
			return "rules";
		case "logFollow":
			return "logs";
		case "deltaExport":
		case "mediaExport":
			return "deliverySets";
		case "deliverySets":
			return "publish";
		case "workshopFolder":
		case "official":
		case "runtimeZip":
		case "deploy":
		case "tasks":
			return "publish";
		case "ruleTemplates":
			return "rules";
		case "templateTools":
			return "library";
		case "compilerRefs":
		case "offlineBuild":
		case "symbolTools":
		case "recognizeCode":
		case "sourceDiff":
		case "sourceIde":
		case "codeTrace":
		case "format":
		case "api":
			return "code";
		case "changeId":
			return "links";
		case "formation":
			return "receptions";
		case "multiSource":
			return "catalog";
		case "diceText":
			return "cards";
		default:
			return null;
		}
	}

	internal static void DetectNew(UserSettings settings)
	{
		HashSet<string> hashSet = (settings.KnownFeatures ?? Legacy.ToList()).ToHashSet(StringComparer.OrdinalIgnoreCase);
		hashSet.UnionWith(new _003C_003Ez__ReadOnlyArray<string>(new string[4] { "runtimeZip", "workshopFolder", "sourceBackup", "checkExport" }));
		Feature[] items = Items;
		foreach (Feature feature in items)
		{
			if (hashSet.Add(feature.Id) && !settings.DisabledFeatures.Contains(feature.Id, StringComparer.OrdinalIgnoreCase))
			{
				settings.DisabledFeatures.Add(feature.Id);
				settings.PendingFeatures.Add(feature.Id);
			}
		}
		settings.KnownFeatures = hashSet.ToList();
	}

	internal static IEnumerable<string> Prerequisites(string id)
	{
		if (id == "ruleSource")
		{
			yield return "code";
		}
		string parent = Parent(Target(id));
		int steps = 0;
		while (parent != null)
		{
			int num = steps + 1;
			steps = num;
			if (num > Items.Length)
			{
				throw new InvalidOperationException("功能依赖形成循环。");
			}
			yield return parent;
			parent = Parent(parent);
		}
	}

	internal static string? ExternalRequirement(string id)
	{
		switch (id)
		{
		case "symbolTools":
		case "offlineBuild":
		case "completion":
		case "api":
			return "需要标准版内置编译组件和本机游戏目录，仅读取程序集。";
		case "compilerRefs":
		case "format":
			return "需要标准版内置编译组件。";
		case "sourceIde":
			return "使用系统对 .cs 文件设置的默认应用。";
		case "ruleCompile":
			return "需要本机游戏目录。精简版需要 Windows 的 .NET Framework 编译器。";
		case "official":
			return "需要游戏目录中的官方 Invitation Editor。不会在选择方案时启动。";
		case "wavePlayback":
			return "需要可用的 Windows 音频输出。";
		default:
			return null;
		}
	}

	public static string Target(string id)
	{
		switch (id)
		{
		case "diff":
		case "artwork":
		case "batch":
		case "references":
			return "toolbox";
		case "战斗书页":
		case "Card":
			return "cards";
		case "核心书页(友)":
		case "核心书页(敌)":
		case "Keypage":
			return "keypages";
		case "Passive":
		case "被动":
			return "passives";
		case "Code":
		case "脚本":
			return "code";
		case "插图":
			return "assets";
		default:
			return id;
		}
	}

	public static bool Enabled(IEnumerable<string> disabled, string id)
	{
		return !disabled.Contains(Target(id), StringComparer.OrdinalIgnoreCase);
	}
}
