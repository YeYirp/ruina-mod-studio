# Ruina Mod Studio V1.0

《废墟图书馆》（Library of Ruina）非官方 MOD 制作工具，适用于 Windows x64。可离线编辑接待、来宾、书页、被动和剧情，检查资源引用并生成本地 MOD 或待手动上传的工坊目录。

## 下载

| 文件 | 用途 |
| --- | --- |
| [标准版 · Windows x64](downloads/RuinaModStudio-V1.0-win-x64-portable.zip?raw=true) | 包含 C# 工程符号分析、引用检查和改名预览，约 56 MiB |
| [精简版 · Windows x64](downloads/RuinaModStudio-V1.0-win-x64-lite-portable.zip?raw=true) | 适合以可视化编辑为主的工作，约 43 MiB |
| [ruina-mod-art · 技能包](downloads/ruina-mod-art-V1.0.zip?raw=true) | 独立安装的 MOD 美术工作流程与检查脚本，附 Windows x64 CPython 3.12 用的 Pillow |
| [SHA-256 校验值](downloads/SHA256SUMS.txt) | 下载后可用 PowerShell 的 Get-FileHash 核对文件 |

## 第一次使用

1. 选一个编辑器版本，完整解压到可写目录，保留同目录四个 DLL。双击 RuinaModStudio.exe，无需另装 .NET。
2. 新建项目，或在打开已有项目后先创建备份。软件默认将工程、历史和设置放在程序旁的 RuinaData 目录。删除便携版前请先另存自己的作品。
3. 从项目总览进入「战斗工坊」，可分配同配置来宾的独立台词、编排逐骰演出、推演多幕资源、调整敌人选牌偏好、预览战斗地图。按需在功能管理中心启用或关闭各项。
4. 剧情编辑中用「构图预览」检查遮挡和人物退场。打包前运行「项目检查」。详细操作见压缩包内的 PORTABLE_README.txt。

战斗演出和资源模拟用于预览，实际结果需进游戏验证。动作和 AI 可导出 C# 供编译。自定义地图接入需另备兼容的 CustomMapUtility。仅编译来自可信来源的代码。

## 美术技能

将技能包解压到支持 SKILL.md 的工具所使用的技能目录，保留 ruina-mod-art/SKILL.md 这一层结构。也可以直接阅读[技能说明](ruina-mod-art/SKILL.md)、[绘制方法](ruina-mod-art/references/atelier.md)与[检查脚本用法](ruina-mod-art/references/check.md)。脚本可独立使用。仓库中的文本版使用 requirements.txt 安装 Pillow，绘图模型与游戏素材需自行准备。

本仓库提供编辑器的便携发行包、技能文档和 Python 检查脚本。编辑器完整源码未随发行包提供。本项目与 Project Moon 无隶属关系。
