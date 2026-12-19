# 资源与检查

在技能目录里运行示例。需要 Python 3.12 和 Pillow，可使用随发布压缩包附带的 Windows x64 库，或在自己的 Python 环境安装 requirements.txt 中的依赖。默认只读输入，输出请指定工程外的新路径。不要在游戏或工坊目录写入任何预览。

~~~powershell
python -B scripts/study.py "D:\Projects\MyMod" --out "D:\Proofs\First"
python -B scripts/art_check.py "D:\Projects\MyMod" --proof "D:\Proofs\review.png"
~~~

## 素材统计

study.py 接受一个或多个工程根目录。报告列出卡图暗部、亮部、P10、P50、P90 以及图像尺寸和可见边界。指定 --out 生成 report.json 和 proof.png，--tiles 0 仅生成报告。联系图对照卡图原色和灰度、立绘深浅底、动作原向和镜像。可见边界按 alpha ≥ 128 计算，底部可能包含光效。脚底仍需目测。遇到缺图、全透明图或前景尺寸冲突会报告问题并返回 2。

如已有 UnityPy，可单独运行 python -B scripts/study.py --bundle "本机的 card_art.pres 路径" 统计本机卡图明度。这个选项不输出原版图片。

## 工程复核

art_check.py 检查常见布局里的 StoryStanding、StoryBgSprite、CombatPageArtwork、CharacterSkin、封面、动作配置及部分 XML 引用。读取 Data 下的常规文件和 cn_ 同名剧本。返回 1 表示存在错误，复核项需人工判断。外部包和自定义加载器按实际配置确认。

可选 --strict 适用于统一配装、全身八动作和中文双份台词的工程。该模式使用 535 × 1024 立绘、512 × 512 动作、410 × 310 卡图、1920 × 1080 背景和 y=344 动作地线作为固定预设。其他工程使用普通模式。预览线只供参考，核查 Pivot、Head、Direction 和前景分层后再判断。静态检查不能验证实机站位或 UI 裁切。
