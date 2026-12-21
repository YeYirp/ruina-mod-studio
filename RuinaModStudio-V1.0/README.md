# Ruina Mod Studio V1.0 可维护工程

打开 [RuinaModStudio.sln](RuinaModStudio.sln) 修改编辑器。主工程是 [RuinaModStudio.csproj](src/RuinaModStudio/RuinaModStudio.csproj)。按界面文字定位按钮时，先查 [212 个主窗口按钮的事件索引](UI-INDEX.md)。

## 复现 GitHub 上的 V1.0

双击 **[build-exact.cmd](build-exact.cmd)**，或在本目录的 PowerShell 运行 `.\build-exact.cmd`。完成后打开 `artifacts\exact-日期时间\`。只有校验通过才会输出最终 ZIP。首次使用需要 Windows x64、.NET SDK 10.0.405 和 Python 3.12（本次使用 3.12.10，zlib 1.3.1）。运行时依赖包尚未缓存时需联网还原。

| 目的 | 源文件 | 命令 |
| --- | --- | --- |
| 重建已发布的 V1.0，包括两个编辑器和美术包 | [exact 下的 IL 汇编源码、元数据和打包配置](exact/README.md)，以及共享资源和依赖 | `.\build-exact.cmd` |
| 编辑功能，测试并生成新版本 | [src 下的 C# 工程](src/RuinaModStudio/)，使用相同版本的第三方库 | `.\build.cmd -Test -Publish` |
| 单独打包修改后的美术工具 | [ruina-mod-art](ruina-mod-art/) | `python -B pack-art.py` |

**两条编译路径互相独立。** 复现入口只汇编冻结的 IL 源码，不读取 C# 业务逻辑。日常开发请改 C# 后运行 build.cmd。C# 维护版与原始 C# 源文件有差异，不能用它单独编译出相同字节。IL 源码从已发布程序还原，包含原版方法、元数据顺序、构建标识和固定布局。复现时不读取 GitHub 发行包、旧 EXE 或预编译的编辑器 DLL。

## C# 维护版的构建和运行

在 Windows x64 安装 .NET 10 SDK。本次验证使用 SDK 10.0.405。首次制作自包含便携包需要通过 NuGet 还原 Windows 运行时包。普通构建使用 lib 下的本地第三方依赖，不需要原发行 EXE、原编辑器 DLL 或游戏文件。

在本目录打开 PowerShell。双击 build.cmd 或执行第一行即可构建两个版本。

```powershell
.\build.cmd
.\build.cmd -Edition standard -Test
.\build.cmd -Edition lite -Test
.\build.cmd -Test -Publish
```

| 任务 | 从哪里开始 |
| --- | --- |
| 启动标准版 | `dotnet run --project src/RuinaModStudio -c Release` |
| 启动精简版 | `dotnet run --project src/RuinaModStudio -c Lite` |
| 常规调试 | 在解决方案中选 Debug，默认包含标准版功能 |
| 本地编译结果 | `src/RuinaModStudio/bin/Release/net10.0/` 或 `bin/Lite/net10.0/` |
| 新便携包 | 使用 `-Publish` 后，查看 `artifacts/时间戳/` 下的两个 ZIP 及 SHA256SUMS.txt |
| 美术包 | 使用 Windows x64 Python 3.12 执行 `python -B pack-art.py`，输出到新的 artifacts 子目录 |

本地运行的项目、设置和备份默认写入运行目录旁的 RuinaData。请把正式作品存放在构建目录之外。新包会生成新的时间、清单和 SHA-256，保留原 ZIP 便于回退。

## 修改入口

以下目录都在 [src/RuinaModStudio](src/RuinaModStudio/) 下。主窗口和工程服务按功能拆成 partial 类，新增功能时可以继续添加独立的 .cs 文件。

| 要改的内容 | 建议从这些文件开始 |
| --- | --- |
| 启动流程、命令行、主题 | RuinaModStudio/Program.cs、WorkspaceCommands.cs、App.cs |
| 主窗口 | RuinaModStudio.Views/MainWindow.Startup.cs、MainWindow.Navigation.cs、MainWindow.Layout.cs、MainWindow.Bindings.cs |
| 编辑卡牌和被动 | RuinaModStudio.Views/MainWindow.Cards.cs、MainWindow.CardPreview.cs、RuinaModStudio.Services/ModProjectService.Cards.cs |
| 接待、剧情 | MainWindow.Receptions.cs、MainWindow.InvitationForms.cs、MainWindow.Story.cs、ModProjectService.Invitations.cs、ModProjectService.Story.cs |
| 功能管理 | RuinaModStudio.Services/FeatureCatalog.cs 和 RuinaModStudio.Views/MainWindow.Features.cs |
| 战斗工坊和构图预览 | RuinaModStudio.StageReview 下的 Forge.cs、Squad.cs、Scenes.cs、Strategy.cs、Review.cs |
| 编辑规则与生成代码 | MainWindow.Rules.cs、MainWindow.Flow.cs、ModProjectService.Rules.cs、ModProjectService.RuleBuild.cs |
| 检查、备份、导入和发布 | MainWindow.Validation.cs、ModProjectService.Validation.cs、ModProjectService.Archives.cs、PortableUpdate.cs |
| 标准版与精简版差异 | 搜索 `#if LITE`，另看工程文件中的条件引用和 Compile Remove |
| 美术工作流 | [ruina-mod-art/SKILL.md](ruina-mod-art/SKILL.md)、scripts/art_check.py 和 scripts/study.py |

例如，要改“项目检查”按钮的文字，在 MainWindow.Layout.cs 搜索该文字。要改它执行的操作，定位 MainWindow.Validation.cs 中的 RunChecks_Click。新增按钮也可以在 MainWindow.Startup.cs 的 InitializeComponent() 后用 C# 添加，参考 Forge.Attach 的实现。部分工具通过反射按名称访问控件或方法，改名时请同步查找字符串引用。

## C# 维护版的来源与边界

- 基于 GitHub 仓库 YeYirp/ruina-mod-studio 的 V1.0 标签，提交 680a53c514732afad78238019253f34843e5ea77。两个编辑器发行包和美术包的 SHA-256 均已与该提交的清单核对。
- 编辑器主体来自两个便携版中自有 .NET 程序集的反编译重建。已修复无法编译的代码，合并两版共同逻辑，整理工程结构，并补写构建脚本和测试。战斗工坊与构图预览的五个 C# 文件由开发会话的源码及补丁恢复，已合并到主工程。
- 原始 AXAML、全部注释、局部变量名和文件划分没有完整恢复。主要界面保留为可编辑的 Avalonia C# 布局和控件绑定代码。CompiledAvaloniaXaml 以及 _AvaloniaResources 负责生成的辅助逻辑与内嵌资源。历史快照中的旧 AXAML 不参与构建。
- lib 只含原发行版所用的第三方依赖，包括 Avalonia、AvaloniaEdit、SkiaSharp、TextMate 和标准版所用的 Roslyn。美术包保留了发布时的 Pillow 依赖。第三方库按各自许可使用。
- 本次重建的目标是可继续修改与编译。生成包与原包的字节和校验值不同。尚未逐一验证所有交互、外部插件和游戏内表现。

## C# 维护版的回归验证

`build.cmd -Test` 在系统临时目录创建全新的示例项目，依次执行接待创建、项目检查、翻译导出与预览、备份、打包、重新导入和复检。[GuiSmoke](tests/GuiSmoke/Program.cs) 会在不显示窗口的情况下初始化主窗口和战斗工坊，检查控件绑定、五个工坊页面，以及标准版 150 项和精简版 144 项功能的配置。若你有意增删功能，请同时更新测试中的预期数量。

重建后两版的编译与这些检查已通过。分别解压新便携 ZIP 后，独立运行了版本查询、接待创建、校验及打包。标准版还通过了本机游戏引用下的简单 C# 编译检查。美术 ZIP 的 132 个文件与发行包逐项比对一致，两个 Python 脚本的帮助入口均能运行。
