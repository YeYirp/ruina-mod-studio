# Ruina Mod Studio V1.0

想给《废墟图书馆》做一场自己的接待，又不知道从哪儿下手？先试着改一张战斗书页吧。用内置示例，**不用写代码，也不用先准备立绘**，就能走完从新建项目到打包的整个流程。

**[下载精简版（约 43 MiB）](https://github.com/YeYirp/ruina-mod-studio/releases/download/V1.0/RuinaModStudio-V1.0-win-x64-lite-portable.zip)　·　[下载标准版（约 56 MiB）](https://github.com/YeYirp/ruina-mod-studio/releases/download/V1.0/RuinaModStudio-V1.0-win-x64-portable.zip)　·　[查看全部下载](https://github.com/YeYirp/ruina-mod-studio/releases/tag/V1.0)**

## 《Library of Ruina》官方美术素材包（4585 张 PNG）

**[下载官方美术素材包（约 1.45 GiB）](https://github.com/YeYirp/ruina-mod-studio/releases/download/official-art-2026-12-25/ruina-official-art-4585.zip)** · [查看素材包 Release](https://github.com/YeYirp/ruina-mod-studio/releases/tag/official-art-2026-12-25)

从游戏本体 Unity 资源无损导出，按 `01_CardArt`（830 张卡图）、`02_CharacterPortraits`（3357 张角色立绘及分层部件）、`03_StoryBackgrounds`（398 张 1920×1080 剧情背景 / CG）分类，保留透明通道。ZIP 与 SHA-256 见 [downloads/SHA256SUMS.txt](downloads/SHA256SUMS.txt) 及 [downloads/official-art-manifest.json](downloads/official-art-manifest.json)。

两版都适用于 Windows x64，选一个就够了。**第一次用，选精简版**就能跟完下面的教程。需要分析 C# 工程、查找引用或预览改名，再选标准版。

下载后把整个 ZIP 解压到可写的文件夹，保留同目录的四个 DLL，双击 `RuinaModStudio.exe`。日常编辑可以离线进行，无需另装 .NET。

## 做出第一张「折纸刀」

这次给「纸桥事务所」改一张牌。把第一颗斩击骰从 **2–6** 改成 **2–8**，保留第二颗 **3–7** 的格挡骰，最后导出 `PaperBridge.zip`。下面两份教程任选一份，点标题就能展开。

<details>
<summary><strong>纯文字教程 · 跟着按钮名称一步步做</strong></summary>

### 1. 先让编辑器帮你搭好一场接待

打开左侧 **总览**，点 **新建 Mod 项目**。如果已经打开其他工程，也可以点右上角的 **新建 Mod**。选一个存放项目的文件夹，再填写下面三项。

| 窗口里的字段 | 这次填什么 | 以后怎么改 |
| --- | --- | --- |
| 项目标题 | 纸桥事务所 | 填你给作品起的名字 |
| 唯一 ID | `PaperBridge` | 这是游戏识别项目的编号。正式制作时换成自己的英文或数字组合，避免和其他 MOD 重名 |
| 默认语言 | `cn` | 做简体中文时保留这个值 |

勾选 **完整接待示例**，下方的「加入示例数据」留空即可。点 **创建项目**。这样就有了现成的敌人、牌组、掉落和台词，方便边改边看。

### 2. 改名字，再改第一颗骰子

1. 点左侧 **战斗书页**，在列表里选 **71001 · 灯下长谈**。
2. 把右侧的 **书页名称** 改为「折纸刀」。保留书页 ID，原来的牌组就能继续找到这张牌。
3. 点预览下方的 **可视化编辑骰子**，选第一颗 **斩击**。最小值保持 `2`，把最大值从 `6` 改成 `8`。第二颗格挡不用动。
4. 点 **应用到草稿**。回到书页页面，预览里应该能看到「2–8 斩击」和「3–7 格挡」。
5. 点 **保存修改**，或按 `Ctrl + S`。等左侧列表也变成 **71001 · 折纸刀**，就保存好了。

### 3. 检查并导出

1. 打开 **项目检查**，点 **执行项目检查**。有错误时，双击带文件位置的结果，修好并保存后再检查。警告可以继续打包，建议先读一下原因。
2. 打开 **打包与发布**，点 **打包 Mod ZIP**。选一个在项目文件夹之外的位置，保存为 `PaperBridge.zip`。
3. 打开 ZIP，看顶层有没有 `StageModInfo.xml`、`Data` 和 `Resource`。下次要接着做，就用 **打开项目** 选回原来的工程文件夹。

打包只收录已经保存的文件。检查能帮你发现文件和引用问题，实际出牌、动作和剧情效果还需要进游戏测试。

</details>

<details>
<summary><strong>图文教程 · 看 6 张带编号的界面截图</strong></summary>

以下截图取自 V1.0 精简版，项目路径已换成示例。按每张图里的数字顺序操作，点图片可以看大图。

### 1. 找到新建入口

点 **总览 → 新建 Mod 项目**，选择用来存放工程的文件夹。

![总览页中用编号标出左侧总览和新建 Mod 项目按钮](docs/guide/01-start.png)

### 2. 选完整接待示例

标题用「纸桥事务所」，唯一 ID 填 `PaperBridge`，默认语言填 `cn`。只勾选 **完整接待示例**，再点 **创建项目**。

![新建窗口中填好标题、唯一 ID 和语言，勾选完整接待示例并创建项目](docs/guide/02-project.png)

### 3. 给书页改名

进 **战斗书页**，选「灯下长谈」，把右侧名称改成「折纸刀」。中间预览会跟着变，接着点 **可视化编辑骰子**。

![战斗书页页面，标出示例牌、书页名称输入框和可视化编辑骰子按钮](docs/guide/03-card.png)

### 4. 把斩击的上限调到 8

选第一颗斩击，只改 **最大值**。看到左边变成 **2–8** 后，点 **应用到草稿**。

![骰子编排窗口，第一颗斩击的最小值是 2，最大值改为 8，第二颗格挡保留 3–7](docs/guide/04-dice.png)

### 5. 看看这次有没有真的保存

左图里预览已经变了，列表还叫「灯下长谈」。点 **保存修改** 或按 `Ctrl + S`，等列表像右图一样显示「折纸刀」。

![保存前后对照，保存前左侧列表仍是灯下长谈，保存后变为折纸刀](docs/guide/05-save.png)

### 6. 检查、打包，留好原工程

在 **项目检查** 里点 **执行项目检查**。处理完错误后，去 **打包与发布 → 打包 Mod ZIP**，把 `PaperBridge.zip` 存到项目文件夹外面。

![项目检查结果为零错误零警告，随后在打包与发布页面选择打包 Mod ZIP](docs/guide/06-export.png)

</details>

## 接下来想做什么？

| 想做的事 | 去哪里找 |
| --- | --- |
| 给来宾换牌、调人数、改掉落 | **接待编辑**，从敌人、敌方牌组和掉落书籍开始 |
| 让同一队来宾穿一样的衣服，说不同的台词 | **项目总览 → 战斗工坊 → 配装与发言**，先预览分配 |
| 看看几幕之后会不会缺光、没牌可用 | **战斗工坊 → 跨幕模拟**，填入每幕要出的牌数和总费用 |
| 调整攻击动作、选牌偏好或地图 | **战斗工坊**里的攻击演出、敌人 AI、战斗地图 |
| 看立绘会不会挡住对白 | **剧情编排**里选一句对白，点 **构图预览**，用左右键逐句看 |

战斗工坊的预览用于试效果。自定义动作和 AI 导出的是需编译的 C#，接入自定义地图还需要兼容的 CustomMapUtility。

<details>
<summary><strong>想画立绘、小人和卡图？展开看可选的美术技能用法</strong></summary>

[下载 ruina-mod-art 美术技能包](https://github.com/YeYirp/ruina-mod-studio/releases/download/V1.0/ruina-mod-art-V1.0.zip)。它提供画法、构图和检查流程，编辑器可单独使用。

- **只想学画法**，直接看[立绘、战斗动作和书页示例步骤](ruina-mod-art/references/atelier.md)与[动作和镜头](ruina-mod-art/references/direction.md)。
- **想让支持技能的助手帮你看图**，把解压出来的 `ruina-mod-art` 文件夹放进助手的技能目录，确认里面直接能看到 `SKILL.md`。可以试试下面这句话。

  > 用 $ruina-mod-art 检查我的接待工程。先给我看卡图缩小后的对照图，再找出脚底没对齐的动作。先别改原图。

- **想自己运行检查脚本**，按[检查脚本用法](ruina-mod-art/references/check.md)操作。技能 ZIP 附带适用于 Windows x64、Python 3.12 的 Pillow。只下载仓库里的文本版时，依赖见 [requirements.txt](ruina-mod-art/requirements.txt)。

[查看完整技能说明](ruina-mod-art/SKILL.md)。绘图模型和游戏素材需自行准备。

</details>

<details>
<summary><strong>常见问题 · 找不到按钮、改错了、换版本、备份或上传工坊</strong></summary>

**找不到教程里的按钮？**

打开「偏好设置 → 打开功能管理中心」，搜索功能名，确认它已启用并显示。首次使用的新手方案会隐藏部分代码工具。

**我想打开以前的 MOD，应该选哪一层？**

点「打开项目」，选能直接看到 `StageModInfo.xml` 的那个文件夹。第一次改旧项目，建议先到「项目检查」里点「创建项目备份」。

**刚刚保存错了，能撤回吗？**

保持项目开着，按 `Ctrl + Alt + Z` 撤销上一次项目写入，按 `Ctrl + Alt + Y` 重做。文本框里改字用 `Ctrl + Z`。手动导入的素材、编译输出等需要另作备份。

**换版本或删除软件前，要留什么？**

新装默认把工程放在软件目录的 `RuinaData/Projects`，旧版也可能使用 `Workspace`。先用左下角「显示项目目录」确认实际位置。关掉软件，把工程、素材和重要备份复制到软件目录之外。运行 ZIP 只带游戏需要的内容，想保留代码和制作稿，请用「创建项目备份」。

**点了「生成工坊上传目录」就会公开吗？**

不会。它只在本地准备文件，选择项目外的空目录接收，检查好内容后再手动上传。

</details>

更多操作见编辑器压缩包里的 `PORTABLE_README.txt`。需要核对下载文件时，可查看 [SHA-256 校验值](https://github.com/YeYirp/ruina-mod-studio/releases/download/V1.0/SHA256SUMS.txt)。

## 源码与构建

[浏览源码](RuinaModStudio-V1.0/) · [下载 V1.0 源码包](https://github.com/YeYirp/ruina-mod-studio/releases/download/V1.0/RuinaModStudio-V1.0-Source.zip) · [查看构建说明](RuinaModStudio-V1.0/README.md)

想修改功能，请打开 [C# 解决方案](RuinaModStudio-V1.0/RuinaModStudio.sln)，用 `build.cmd` 编译。这个维护工程由开发记录和发布程序重建，编译结果与原版有差异。

要逐字节复现 V1.0 的三个发布包，请运行 `build-exact.cmd`。它使用从发布程序还原的 [IL 汇编源码](RuinaModStudio-V1.0/exact/README.md)，不会编入对 C# 工程的修改。请下载上方的源码包，GitHub 自动生成的 Source code 附件对应发布时的旧标签。

Ruina Mod Studio 是玩家制作的《废墟图书馆》（Library of Ruina）非官方工具，与 Project Moon 无隶属关系。
