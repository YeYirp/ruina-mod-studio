# 主窗口按钮与源码对照

按界面创建顺序列出主窗口的静态按钮。第一列优先使用按钮文字，没有文字时使用控件名或导航标识。末列是 [MainWindow.Layout.cs](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.Layout.cs) 中的事件绑定行号。行号对应本次重建，修改后可搜索事件名。战斗工坊和构图预览的入口在 [Forge.cs](src/RuinaModStudio/RuinaModStudio.StageReview/Forge.cs) 和 [Review.cs](src/RuinaModStudio/RuinaModStudio.StageReview/Review.cs) 中动态添加。

| 按钮或标识 | Tag | 事件方法 | 处理逻辑 | 布局行 |
| --- | --- | --- | --- | ---: |
| dashboard | dashboard | `Navigate_Click` | [MainWindow.Navigation.cs:56](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.Navigation.cs#L56) | 272 |
| cards | cards | `Navigate_Click` | [MainWindow.Navigation.cs:56](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.Navigation.cs#L56) | 350 |
| keypages | keypages | `Navigate_Click` | [MainWindow.Navigation.cs:56](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.Navigation.cs#L56) | 425 |
| receptions | receptions | `Navigate_Click` | [MainWindow.Navigation.cs:56](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.Navigation.cs#L56) | 500 |
| passives | passives | `Navigate_Click` | [MainWindow.Navigation.cs:56](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.Navigation.cs#L56) | 575 |
| code | code | `Navigate_Click` | [MainWindow.Navigation.cs:56](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.Navigation.cs#L56) | 650 |
| xml | xml | `Navigate_Click` | [MainWindow.Navigation.cs:56](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.Navigation.cs#L56) | 725 |
| rules | rules | `Navigate_Click` | [MainWindow.Navigation.cs:56](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.Navigation.cs#L56) | 800 |
| story | story | `Navigate_Click` | [MainWindow.Navigation.cs:56](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.Navigation.cs#L56) | 851 |
| catalog | catalog | `Navigate_Click` | [MainWindow.Navigation.cs:56](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.Navigation.cs#L56) | 902 |
| assets | assets | `Navigate_Click` | [MainWindow.Navigation.cs:56](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.Navigation.cs#L56) | 953 |
| check | check | `Navigate_Click` | [MainWindow.Navigation.cs:56](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.Navigation.cs#L56) | 1066 |
| publish | publish | `Navigate_Click` | [MainWindow.Navigation.cs:56](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.Navigation.cs#L56) | 1141 |
| library | library | `Navigate_Click` | [MainWindow.Navigation.cs:56](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.Navigation.cs#L56) | 1254 |
| settings | settings | `Navigate_Click` | [MainWindow.Navigation.cs:56](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.Navigation.cs#L56) | 1329 |
| 显示项目目录 |  | `RevealProject_Click` | [MainWindow.Workspace.cs:485](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.Workspace.cs#L485) | 1483 |
| 导航 |  | `RevealSidebar_Click` | [MainWindow.Preferences.cs:56](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.Preferences.cs#L56) | 1556 |
| 帮助 |  | `Guide_Click` | [MainWindow.Guide.cs:56](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.Guide.cs#L56) | 1645 |
| 跳转 |  | `QuickJump_Click` | [MainWindow.QuickJump.cs:67](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.QuickJump.cs#L67) | 1657 |
| 工具箱 |  | `ToolsV10_Click` | [MainWindow.QuickJump.cs:87](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.QuickJump.cs#L87) | 1669 |
| 项目搜索 |  | `ProjectSearch_Click` | [MainWindow.Search.cs:56](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.Search.cs#L56) | 1681 |
| 翻译表 |  | `Translations_Click` | [MainWindow.Translations.cs:56](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.Translations.cs#L56) | 1693 |
| 撤销 |  | `History_Click` | [MainWindow.History.cs:87](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.History.cs#L87) | 1722 |
| 重做 |  | `History_Click` | [MainWindow.History.cs:87](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.History.cs#L87) | 1733 |
| 打开项目 |  | `OpenProject_Click` | [MainWindow.Startup.cs:204](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.Startup.cs#L204) | 1762 |
| 新建 Mod |  | `NewProject_Click` | [MainWindow.Startup.cs:175](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.Startup.cs#L175) | 1774 |
| 选择方案 |  | `Features_Click` | [MainWindow.Features.cs:105](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.Features.cs#L105) | 2615 |
| 跳过 |  | `SkipWelcome_Click` | [MainWindow.Preferences.cs:147](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.Preferences.cs#L147) | 2629 |
| 编辑资料 |  | `EditMetadata_Click` | [MainWindow.Workspace.cs:509](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.Workspace.cs#L509) | 2726 |
| 项目检查 |  | `RunChecks_Click` | [MainWindow.Validation.cs:128](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.Validation.cs#L128) | 2735 |
| 打包 ZIP |  | `Package_Click` | [MainWindow.Validation.cs:194](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.Validation.cs#L194) | 2747 |
| 新建 Mod 项目 |  | `NewProject_Click` | [MainWindow.Startup.cs:175](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.Startup.cs#L175) | 2768 |
| 从 ZIP 导入 |  | `ImportZip_Click` | [MainWindow.Startup.cs:271](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.Startup.cs#L271) | 2777 |
| QuickCardMetric |  | `QuickCards_Click` | [MainWindow.Navigation.cs:249](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.Navigation.cs#L249) | 2908 |
| QuickKeyMetric |  | `QuickKeypages_Click` | [MainWindow.Navigation.cs:254](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.Navigation.cs#L254) | 3029 |
| QuickPassiveMetric |  | `QuickPassives_Click` | [MainWindow.Navigation.cs:259](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.Navigation.cs#L259) | 3150 |
| QuickAssetMetric |  | `QuickAssets_Click` | [MainWindow.Navigation.cs:244](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.Navigation.cs#L244) | 3271 |
| 从 ZIP 导入 |  | `ImportZip_Click` | [MainWindow.Startup.cs:271](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.Startup.cs#L271) | 3442 |
| 打开选中项目 |  | `OpenRecentProject_Click` | [MainWindow.Settings.cs:178](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.Settings.cs#L178) | 3482 |
| 制作流程对照 |  | `WorkflowGuide_Click` | [MainWindow.Guide.cs:156](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.Guide.cs#L156) | 3524 |
| 生成或编辑 C# 效果脚本 |  | `QuickCode_Click` | [MainWindow.Navigation.cs:264](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.Navigation.cs#L264) | 3537 |
| 搜索项目文件     Ctrl + Shift + F |  | `ProjectSearch_Click` | [MainWindow.Search.cs:56](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.Search.cs#L56) | 3549 |
| 导入或导出 CSV 翻译表 |  | `Translations_Click` | [MainWindow.Translations.cs:56](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.Translations.cs#L56) | 3561 |
| 迁移当前工程 |  | `MigrateProject_Click` | [MainWindow.Portable.cs:95](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.Portable.cs#L95) | 3573 |
| 工程快照与恢复 |  | `Snapshots_Click` | [MainWindow.Snapshots.cs:56](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.Snapshots.cs#L56) | 3585 |
| 查看可撤销或重做的更改 |  | `ViewHistory_Click` | [MainWindow.History.cs:76](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.History.cs#L76) | 3594 |
| 自定义功能与工作区 |  | `Features_Click` | [MainWindow.Features.cs:105](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.Features.cs#L105) | 3604 |
| 从其他工程复制记录 |  | `Transfer_Click` | [MainWindow.Transfer.cs:56](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.Transfer.cs#L56) | 3616 |
| 在新窗口编辑其他工程 |  | `NewWorkspace_Click` | [MainWindow.Dock.cs:403](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.Dock.cs#L403) | 3628 |
| 上手指南与快捷键 |  | `Guide_Click` | [MainWindow.Guide.cs:56](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.Guide.cs#L56) | 3639 |
| 筛选列表 |  | `RefreshEditorLists_Click` | [MainWindow.Cards.cs:249](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.Cards.cs#L249) | 3794 |
| ＋ 新建空白书页 | Card | `NewForm_Click` | [MainWindow.Forms.cs:172](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.Forms.cs#L172) | 3803 |
| 复制选中项为新草稿 | Card | `Duplicate_Click` | [MainWindow.Workspace.cs:464](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.Workspace.cs#L464) | 3822 |
| 查看关联 |  | `Links_Click` | [MainWindow.References.cs:56](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.References.cs#L56) | 3837 |
| 详细参数 |  | `Advanced_Click` | [MainWindow.Advanced.cs:56](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.Advanced.cs#L56) | 3859 |
| 可视化编辑骰子 |  | `EditDice_Click` | [MainWindow.Dock.cs:63](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.Dock.cs#L63) | 4161 |
| 新增 |  | `AddCard_Click` | [MainWindow.Cards.cs:56](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.Cards.cs#L56) | 4189 |
| 保存修改 |  | `UpdateCard_Click` | [MainWindow.Cards.cs:366](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.Cards.cs#L366) | 4210 |
| 删除 |  | `DeleteCard_Click` | [MainWindow.Cards.cs:394](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.Cards.cs#L394) | 4229 |
| 选择插图 |  | `ChooseArtwork_Click` | [MainWindow.CardArtwork.cs:154](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.CardArtwork.cs#L154) | 4672 |
| 从官方预设选择使用时效果 |  | `PickPagePreset_Click` | [MainWindow.CardPreview.cs:511](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.CardPreview.cs#L511) | 4690 |
| 清除使用时效果 |  | `ClearEffect_Click` | [MainWindow.CardPreview.cs:207](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.CardPreview.cs#L207) | 4702 |
| 筛选列表 |  | `RefreshEditorLists_Click` | [MainWindow.Cards.cs:249](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.Cards.cs#L249) | 4823 |
| ＋ 新建空白核心书页 | Keypage | `NewForm_Click` | [MainWindow.Forms.cs:172](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.Forms.cs#L172) | 4832 |
| 复制选中项为新草稿 | Keypage | `Duplicate_Click` | [MainWindow.Workspace.cs:464](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.Workspace.cs#L464) | 4851 |
| 角色配装与专属书页 |  | `Loadout_Click` | [MainWindow.References.cs:309](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.References.cs#L309) | 4866 |
| 查看关联 |  | `Links_Click` | [MainWindow.References.cs:56](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.References.cs#L56) | 4888 |
| 详细参数 |  | `Advanced_Click` | [MainWindow.Advanced.cs:56](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.Advanced.cs#L56) | 4910 |
| 动作音效 |  | `Advanced_Click` | [MainWindow.Advanced.cs:56](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.Advanced.cs#L56) | 4932 |
| 浏览原版与项目外观 |  | `ChooseSkin_Click` | [MainWindow.Advanced.cs:399](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.Advanced.cs#L399) | 5308 |
| 调整顺序 / 移除 |  | `OrderPassives_Click` | [MainWindow.Advanced.cs:340](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.Advanced.cs#L340) | 5789 |
| ＋ 可视化选择被动 |  | `PickPassives_Click` | [MainWindow.CardPreview.cs:535](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.CardPreview.cs#L535) | 5797 |
| 新增 |  | `AddKeypage_Click` | [MainWindow.Cards.cs:95](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.Cards.cs#L95) | 5826 |
| 保存修改 |  | `UpdateKeypage_Click` | [MainWindow.Cards.cs:507](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.Cards.cs#L507) | 5846 |
| 删除 |  | `DeleteKeypage_Click` | [MainWindow.Cards.cs:534](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.Cards.cs#L534) | 5865 |
| 筛选列表 |  | `RefreshEditorLists_Click` | [MainWindow.Cards.cs:249](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.Cards.cs#L249) | 5940 |
| ＋ 新建空白被动 | Passive | `NewForm_Click` | [MainWindow.Forms.cs:172](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.Forms.cs#L172) | 5949 |
| 复制选中项为新草稿 | Passive | `Duplicate_Click` | [MainWindow.Workspace.cs:464](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.Workspace.cs#L464) | 5968 |
| 查看关联 |  | `Links_Click` | [MainWindow.References.cs:56](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.References.cs#L56) | 5983 |
| 详细参数 |  | `Advanced_Click` | [MainWindow.Advanced.cs:56](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.Advanced.cs#L56) | 6005 |
| 从官方预设选择被动效果 |  | `PickPassivePreset_Click` | [MainWindow.CardPreview.cs:521](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.CardPreview.cs#L521) | 6157 |
| 清除被动脚本 |  | `ClearEffect_Click` | [MainWindow.CardPreview.cs:207](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.CardPreview.cs#L207) | 6168 |
| 新增 |  | `AddPassive_Click` | [MainWindow.Cards.cs:126](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.Cards.cs#L126) | 6229 |
| 保存修改 |  | `UpdatePassive_Click` | [MainWindow.Cards.cs:606](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.Cards.cs#L606) | 6249 |
| 删除 |  | `DeletePassive_Click` | [MainWindow.Cards.cs:633](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.Cards.cs#L633) | 6268 |
| 刷新 |  | `RefreshReceptions_Click` | [MainWindow.Receptions.cs:271](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.Receptions.cs#L271) | 6349 |
| ＋ 新建 |  | `NewReception_Click` | [MainWindow.Receptions.cs:279](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.Receptions.cs#L279) | 6385 |
| 复制为新项 |  | `CopyInvitation_Click` | [MainWindow.Receptions.cs:287](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.Receptions.cs#L287) | 6398 |
| 关联与掉落预览 |  | `Links_Click` | [MainWindow.References.cs:56](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.References.cs#L56) | 6422 |
| 删除 |  | `DeleteReception_Click` | [MainWindow.Receptions.cs:337](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.Receptions.cs#L337) | 6467 |
| 保存修改 |  | `SaveReception_Click` | [MainWindow.Receptions.cs:332](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.Receptions.cs#L332) | 6480 |
| 打开项目中的 .cs 文件 |  | `OpenCode_Click` | [MainWindow.Code.cs:112](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.Code.cs#L112) | 6671 |
| 生成代码预览 |  | `GenerateCode_Click` | [MainWindow.Code.cs:74](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.Code.cs#L74) | 6686 |
| 填入当前表单 |  | `LinkCode_Click` | [MainWindow.Code.cs:84](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.Code.cs#L84) | 6694 |
| 保存 .cs |  | `SaveCode_Click` | [MainWindow.Code.cs:149](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.Code.cs#L149) | 6712 |
| 另存为 |  | `SaveCodeAs_Click` | [MainWindow.Code.cs:154](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.Code.cs#L154) | 6720 |
| 游戏 API |  | `Compiler_Click` | [MainWindow.Compiler.cs:56](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.Compiler.cs#L56) | 6737 |
| 格式化 |  | `Compiler_Click` | [MainWindow.Compiler.cs:56](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.Compiler.cs#L56) | 6750 |
| 离线检查 |  | `Compiler_Click` | [MainWindow.Compiler.cs:56](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.Compiler.cs#L56) | 6762 |
| 编译并写入 DLL |  | `Compiler_Click` | [MainWindow.Compiler.cs:56](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.Compiler.cs#L56) | 6775 |
| 定义与引用 |  | `SourceTools_Click` | [MainWindow.SourceTools.cs:56](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.SourceTools.cs#L56) | 6793 |
| 引用 DLL |  | `SourceTools_Click` | [MainWindow.SourceTools.cs:56](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.SourceTools.cs#L56) | 6806 |
| 识别模板 |  | `RecognizeCode_Click` | [MainWindow.TemplateReview.cs:56](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.TemplateReview.cs#L56) | 6818 |
| 差异与快照 |  | `SourceTools_Click` | [MainWindow.SourceTools.cs:56](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.SourceTools.cs#L56) | 6830 |
| 堆栈定位 |  | `SourceTools_Click` | [MainWindow.SourceTools.cs:56](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.SourceTools.cs#L56) | 6842 |
| 外部打开 |  | `SourceTools_Click` | [MainWindow.SourceTools.cs:56](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.SourceTools.cs#L56) | 6854 |
| 生成游戏 DLL 工程 |  | `GeneratePluginProject_Click` | [MainWindow.PluginBuild.cs:56](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.PluginBuild.cs#L56) | 6876 |
| 编译 DLL |  | `BuildPlugin_Click` | [MainWindow.PluginBuild.cs:89](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.PluginBuild.cs#L89) | 6887 |
| 取消编译 |  | `CancelBuild_Click` | [MainWindow.PluginBuild.cs:171](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.PluginBuild.cs#L171) | 6899 |
| 刷新列表 |  | `RefreshXml_Click` | [MainWindow.Xml.cs:206](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.Xml.cs#L206) | 6951 |
| 保存 XML |  | `SaveXml_Click` | [MainWindow.Xml.cs:219](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.Xml.cs#L219) | 6960 |
| 语法检查 |  | `ValidateXml_Click` | [MainWindow.Xml.cs:267](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.Xml.cs#L267) | 6968 |
| 格式化 |  | `FormatXml_Click` | [MainWindow.Xml.cs:280](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.Xml.cs#L280) | 6976 |
| 重新读取 |  | `ReloadXml_Click` | [MainWindow.Xml.cs:211](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.Xml.cs#L211) | 6984 |
| 下一处 |  | `FindXml_Click` | [MainWindow.Xml.cs:299](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.Xml.cs#L299) | 7003 |
| 刷新资源 |  | `RefreshAssets_Click` | [MainWindow.Assets.cs:112](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.Assets.cs#L112) | 7119 |
| 导入资源 |  | `ImportAssets_Click` | [MainWindow.Assets.cs:197](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.Assets.cs#L197) | 7128 |
| 按文件夹导入 |  | `ImportAssets_Click` | [MainWindow.Assets.cs:197](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.Assets.cs#L197) | 7139 |
| 新建外观 |  | `CreateCostume_Click` | [MainWindow.Assets.cs:313](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.Assets.cs#L313) | 7150 |
| 更换项目封面 |  | `ProjectCover_Click` | [MainWindow.Assets.cs:372](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.Assets.cs#L372) | 7161 |
| 素材管理 |  | `AssetDesk_Click` | [MainWindow.AssetDesk.cs:56](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.AssetDesk.cs#L56) | 7172 |
| 批量转换 WAV |  | `AudioBatch_Click` | [MainWindow.AssetDesk.cs:531](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.AssetDesk.cs#L531) | 7183 |
| 处理图片 |  | `Media_Click` | [MainWindow.Media.cs:101](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.Media.cs#L101) | 7300 |
| 编辑 WAV |  | `Media_Click` | [MainWindow.Media.cs:101](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.Media.cs#L101) | 7312 |
| 外观动作 |  | `Media_Click` | [MainWindow.Media.cs:101](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.Media.cs#L101) | 7324 |
| 用作当前战斗书页的插图 |  | `UseArtwork_Click` | [MainWindow.Assets.cs:165](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.Assets.cs#L165) | 7336 |
| 导出当前规则模板 |  | `RuleTemplate_Click` | [MainWindow.Rules.cs:948](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.Rules.cs#L948) | 7371 |
| 导入规则模板 |  | `RuleTemplate_Click` | [MainWindow.Rules.cs:948](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.Rules.cs#L948) | 7380 |
| 载入 | loadRule | `RuleAction_Click` | [MainWindow.Rules.cs:205](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.Rules.cs#L205) | 7415 |
| 新规则 | newRule | `RuleAction_Click` | [MainWindow.Rules.cs:205](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.Rules.cs#L205) | 7425 |
| 保存规则 | saveRule | `RuleAction_Click` | [MainWindow.Rules.cs:205](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.Rules.cs#L205) | 7436 |
| 编译全部规则 | compileRules | `RuleAction_Click` | [MainWindow.Rules.cs:205](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.Rules.cs#L205) | 7449 |
| 预设 |  | `RuleSamples_Click` | [MainWindow.Rules.cs:459](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.Rules.cs#L459) | 7484 |
| 中文句式 |  | `RuleSentence_Click` | [MainWindow.Rules.cs:515](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.Rules.cs#L515) | 7496 |
| 积木 |  | `Nodes_Click` | [MainWindow.Flow.cs:217](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.Flow.cs#L217) | 7508 |
| 节点画布 |  | `Nodes_Click` | [MainWindow.Flow.cs:217](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.Flow.cs#L217) | 7520 |
| 自定义状态 |  | `RuleStatuses_Click` | [MainWindow.Rules.cs:627](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.Rules.cs#L627) | 7532 |
| 能力说明 |  | `RuleApi_Click` | [MainWindow.Rules.cs:932](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.Rules.cs#L932) | 7544 |
| 填入当前被动 | linkRule | `RuleAction_Click` | [MainWindow.Rules.cs:205](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.Rules.cs#L205) | 7932 |
| 运行模拟 | simulate | `RuleAction_Click` | [MainWindow.Rules.cs:205](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.Rules.cs#L205) | 8071 |
| 单步与批量模拟 |  | `RuleDebug_Click` | [MainWindow.Rules.cs:799](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.Rules.cs#L799) | 8084 |
| 打开 | open | `StoryAction_Click` | [MainWindow.Story.cs:271](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.Story.cs#L271) | 8149 |
| 新建剧情 | new | `StoryAction_Click` | [MainWindow.Story.cs:271](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.Story.cs#L271) | 8170 |
| 保存剧情 | save | `StoryAction_Click` | [MainWindow.Story.cs:271](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.Story.cs#L271) | 8180 |
| 加一句 | add | `StoryAction_Click` | [MainWindow.Story.cs:271](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.Story.cs#L271) | 8231 |
| 上移 | up | `StoryAction_Click` | [MainWindow.Story.cs:271](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.Story.cs#L271) | 8240 |
| 下移 | down | `StoryAction_Click` | [MainWindow.Story.cs:271](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.Story.cs#L271) | 8249 |
| 删除 | remove | `StoryAction_Click` | [MainWindow.Story.cs:271](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.Story.cs#L271) | 8258 |
| 从 TXT、CSV、Excel 导入 |  | `ScriptFile_Click` | [MainWindow.Story.cs:240](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.Story.cs#L240) | 8295 |
| 将剧本追加到末尾 | import | `StoryAction_Click` | [MainWindow.Story.cs:271](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.Story.cs#L271) | 8308 |
| 编辑角色与演出 |  | `Scene_Click` | [MainWindow.Rules.cs:1067](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.Rules.cs#L1067) | 8350 |
| 多轨时间轴 |  | `StoryBoard_Click` | [MainWindow.Story.cs:599](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.Story.cs#L599) | 8362 |
| 翻译表 |  | `StoryCsv_Click` | [MainWindow.Story.cs:502](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.Story.cs#L502) | 8373 |
| 从本句回放 |  | `Replay_Click` | [MainWindow.Rules.cs:1242](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.Rules.cs#L1242) | 8384 |
| 读取原版 | game | `CatalogSource_Click` | [MainWindow.Catalog.cs:150](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.Catalog.cs#L150) | 8702 |
| 选择游戏目录 | manual | `CatalogSource_Click` | [MainWindow.Catalog.cs:150](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.Catalog.cs#L150) | 8712 |
| 当前项目 | project | `CatalogSource_Click` | [MainWindow.Catalog.cs:150](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.Catalog.cs#L150) | 8722 |
| 本地 / 工坊 MOD | mod | `CatalogSource_Click` | [MainWindow.Catalog.cs:150](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.Catalog.cs#L150) | 8732 |
| 索引缓存 |  | `ManageIndex_Click` | [MainWindow.Catalog.cs:318](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.Catalog.cs#L318) | 8755 |
| 刷新最近来源 |  | `CatalogSource_Click` | [MainWindow.Catalog.cs:150](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.Catalog.cs#L150) | 8768 |
| 套用基础属性和骰子 |  | `CatalogDraft_Click` | [MainWindow.Catalog.cs:486](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.Catalog.cs#L486) | 9049 |
| 日志分析 |  | `Log_Click` | [MainWindow.Deployment.cs:107](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.Deployment.cs#L107) | 9152 |
| 执行项目检查 |  | `RunChecks_Click` | [MainWindow.Validation.cs:128](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.Validation.cs#L128) | 9161 |
| 导出 Markdown | .md | `ExportCheckReport_Click` | [MainWindow.Validation.cs:139](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.Validation.cs#L139) | 9173 |
| 导出 JSON | .json | `ExportCheckReport_Click` | [MainWindow.Validation.cs:139](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.Validation.cs#L139) | 9185 |
| 创建项目备份 |  | `BackupProject_Click` | [MainWindow.Validation.cs:163](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.Validation.cs#L163) | 9196 |
| 交付检查 |  | `ReviewPackage_Click` | [MainWindow.Receptions.cs:466](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.Receptions.cs#L466) | 9207 |
| 本地 MOD 对照 |  | `Survey_Click` | [MainWindow.Receptions.cs:481](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.Receptions.cs#L481) | 9218 |
| 验证记录 |  | `ValidationNote_Click` | [MainWindow.Delivery.cs:56](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.Delivery.cs#L56) | 9229 |
| 定位到文件 |  | `GoToFinding_Click` | [MainWindow.Validation.cs:72](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.Validation.cs#L72) | 9270 |
| 打包 Mod ZIP |  | `Package_Click` | [MainWindow.Validation.cs:194](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.Validation.cs#L194) | 9347 |
| 生成工坊上传目录 |  | `Package_Click` | [MainWindow.Validation.cs:194](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.Validation.cs#L194) | 9359 |
| 创建项目备份 |  | `BackupProject_Click` | [MainWindow.Validation.cs:163](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.Validation.cs#L163) | 9371 |
| 打开官方 Invitation Editor |  | `LaunchInvitationEditor_Click` | [MainWindow.PluginBuild.cs:176](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.PluginBuild.cs#L176) | 9382 |
| 分类导出 |  | `ExportSets_Click` | [MainWindow.Delivery.cs:125](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.Delivery.cs#L125) | 9399 |
| 预览本地部署 |  | `Deployment_Click` | [MainWindow.Deployment.cs:56](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.Deployment.cs#L56) | 9411 |
| 撤回部署 |  | `Deployment_Click` | [MainWindow.Deployment.cs:56](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.Deployment.cs#L56) | 9423 |
| 本地任务 |  | `TaskList_Click` | [MainWindow.Tasks.cs:56](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.Tasks.cs#L56) | 9435 |
| 从当前编辑器保存模板 |  | `SaveCurrentTemplate_Click` | [MainWindow.Templates.cs:260](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.Templates.cs#L260) | 9603 |
| 刷新模板列表 |  | `RefreshTemplates_Click` | [MainWindow.Templates.cs:64](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.Templates.cs#L64) | 9611 |
| 导入模板 JSON |  | `ImportTemplate_Click` | [MainWindow.Templates.cs:440](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.Templates.cs#L440) | 9619 |
| 导出选中模板 |  | `ExportTemplate_Click` | [MainWindow.Templates.cs:463](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.Templates.cs#L463) | 9627 |
| 备份整个模板库 ZIP |  | `ExportAllTemplates_Click` | [MainWindow.Templates.cs:100](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.Templates.cs#L100) | 9635 |
| 从 ZIP 恢复模板库 |  | `ImportAllTemplates_Click` | [MainWindow.Templates.cs:132](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.Templates.cs#L132) | 9643 |
| 收藏、标签与参数 |  | `TemplateOptions_Click` | [MainWindow.TemplateReview.cs:85](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.TemplateReview.cs#L85) | 9709 |
| 应用到当前编辑器 |  | `ApplyTemplate_Click` | [MainWindow.Templates.cs:288](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.Templates.cs#L288) | 9737 |
| 删除模板 |  | `DeleteTemplate_Click` | [MainWindow.Templates.cs:423](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.Templates.cs#L423) | 9745 |
| 功能与方案 |  | `PreferenceSection_Click` | [MainWindow.Preferences.cs:69](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.Preferences.cs#L69) | 9791 |
| 外观与布局 |  | `PreferenceSection_Click` | [MainWindow.Preferences.cs:69](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.Preferences.cs#L69) | 9802 |
| 编辑器 |  | `PreferenceSection_Click` | [MainWindow.Preferences.cs:69](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.Preferences.cs#L69) | 9813 |
| 行为与数据 |  | `PreferenceSection_Click` | [MainWindow.Preferences.cs:69](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.Preferences.cs#L69) | 9824 |
| 本机管理 |  | `PreferenceSection_Click` | [MainWindow.Preferences.cs:69](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.Preferences.cs#L69) | 9835 |
| 打开功能管理中心 |  | `Features_Click` | [MainWindow.Features.cs:105](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.Features.cs#L105) | 9891 |
| 自定义工具栏与快捷入口 |  | `CustomizeToolbar_Click` | [MainWindow.Preferences.cs:338](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.Preferences.cs#L338) | 9903 |
| SwitchScope |  | `SwitchScope_Click` | [MainWindow.Preferences.cs:162](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.Preferences.cs#L162) | 9959 |
| 导出偏好 |  | `PreferencesTransfer_Click` | [MainWindow.Guide.cs:201](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.Guide.cs#L201) | 9978 |
| 导入偏好 |  | `PreferencesTransfer_Click` | [MainWindow.Guide.cs:201](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.Guide.cs#L201) | 9987 |
| 备份偏好与个人模板 |  | `BackupPreferences_Click` | [MainWindow.Preferences.cs:203](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.Preferences.cs#L203) | 9999 |
| 恢复偏好与个人模板 |  | `BackupPreferences_Click` | [MainWindow.Preferences.cs:203](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.Preferences.cs#L203) | 10010 |
| 查看当前工程的自动历史 |  | `Snapshots_Click` | [MainWindow.Snapshots.cs:56](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.Snapshots.cs#L56) | 10614 |
| 打开选中的最近项目 |  | `OpenRecentProject_Click` | [MainWindow.Settings.cs:178](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.Settings.cs#L178) | 10681 |
| 编辑器插件与语言包 |  | `PluginManager_Click` | [MainWindow.Extensions.cs:148](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.Extensions.cs#L148) | 10710 |
| 启动恢复与本地报告 |  | `RecoveryCenter_Click` | [MainWindow.Receptions.cs:375](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.Receptions.cs#L375) | 10722 |
| 离线组件 |  | `ComponentManager_Click` | [MainWindow.Components.cs:56](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.Components.cs#L56) | 10734 |
| 统计本地空间与重复文件 |  | `Space_Click` | [MainWindow.Guide.cs:255](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.Guide.cs#L255) | 10746 |
| 便携目录 |  | `PortablePaths_Click` | [MainWindow.Portable.cs:56](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.Portable.cs#L56) | 10758 |
| 离线更新与回退 |  | `OfflineUpdate_Click` | [MainWindow.Portable.cs:164](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.Portable.cs#L164) | 10770 |
| 打开效果预设目录 |  | `OpenPresetsFolder_Click` | [MainWindow.CardPreview.cs:272](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.CardPreview.cs#L272) | 10792 |
| 应用并保存设置 |  | `SaveSettings_Click` | [MainWindow.Settings.cs:96](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.Settings.cs#L96) | 10811 |
| 恢复默认设置 |  | `ResetSettings_Click` | [MainWindow.Settings.cs:134](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.Settings.cs#L134) | 10819 |
| 布局与快捷键 |  | `Layouts_Click` | [MainWindow.Layouts.cs:198](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.Layouts.cs#L198) | 10901 |
| 输出 |  | `ToggleOutput_Click` | [MainWindow.Dock.cs:137](src/RuinaModStudio/RuinaModStudio.Views/MainWindow.Dock.cs#L137) | 10928 |
