# V1.0 的逐字节复现

项目基准为 YeYirp/ruina-mod-studio 的 GitHub Release V1.0。已核对公开发布资产的 SHA-256，校验仅适用于此版本的这三个文件。若日后作者替换了附件，既有校验值不会自动改变。

在项目根目录运行以下命令。单独重建时可选 standard、lite 或 art。

```powershell
.\build-exact.cmd
.\build-exact.cmd --edition standard
```

## 输入和编译过程

1. [assemble.py](assemble.py) 从 standard、lite、stage 子目录读取文本化的 .NET CIL 汇编源码。标准版和精简版各有自己的主程序，战斗工坊与剧情预览共用 stage。重建覆盖 6,380、6,267 和 483 个独立方法体。多个方法可共用同一方法体。
2. il 目录中的 .il 文件按类型分组，使用本项目的固定布局汇编语法。每个 .method 对应 MethodDef 令牌。.header 依次给出方法头标志、最大栈和局部变量签名令牌。操作码取自 .NET 的 System.Reflection.Emit.OpCodes。IL_ 标签是方法体内的字节偏移。跳转和 switch 由汇编器计算相对偏移，.eh.small 与 .eh.fat 表示异常处理条目。双斜线后的文字只用于阅读。字符串实际取自 metadata/literals.jsonl。
3. metadata 中的 TSV 按原行号保存 ECMA-335 元数据表，JSONL 存放标识符、字符串和签名等数据。layout.json 描述 PE 头、节表、静态字段、资源位置、MVID 和元数据流。windows.res 是 Win32 资源节。主程序的内嵌资料来自 src/RuinaModStudio 目录。自有程序集均从这些输入重新生成。
4. [Bundle.proj](Bundle.proj) 使用 .NET SDK 的 CreateAppHost 和 GenerateBundle 任务。主机来自安装的 win-x64 主机包，基础库来自还原的 10.0.16 运行时包。lib 提供其余第三方依赖，包含简体中文 AvaloniaEdit 资源与标准版 Roslyn 的 26 个本地化资源。
5. [release.py](release.py) 对本次生成的程序集执行原发行时使用的压缩流程，依据 [release.json](release.json) 的顺序、时间戳和 ZIP 属性创建便携包。构建会逐一校验程序集、EXE 和 ZIP 的 SHA-256。任一不符即返回非零退出码。所有临时产物都在新临时目录内产生。
6. 美术包按原来的 132 个路径读取项目内文件，使用原有顺序、压缩级别和时间戳。更新内容后请使用日常打包工具。

## 使用限制

这份 IL 汇编源码适合复现、审计和定位差异。它保留原始元数据行号和地址，通用 ILAsm 不能直接读取这套格式。增加代码需要调整布局，改变有效输入会触发校验错误。日常增删功能请在 [C# 解决方案](../RuinaModStudio.sln) 中完成，并执行 `build.cmd -Test -Publish`。两个入口不会互相覆盖，普通 C# 修改也不会自动转换为这里的 IL。

## 发布校验值

| 文件 | SHA-256 |
| --- | --- |
| ruina-mod-art-V1.0.zip | `972c54024cd71a9c032d254db31c370e0c81e5ed1fc8fa32473afa44428bb50b` |
| RuinaModStudio-V1.0-win-x64-lite-portable.zip | `c5115449900b91fc28a9e418a9ffee42a3dd5dbdbbee11099152cd66bf2467ef` |
| RuinaModStudio-V1.0-win-x64-portable.zip | `feee4bdf05f8655633b2b1556ee977b8ea0e46d461a5be455bb1babfa7ffc863` |
| 精简版 RuinaModStudio.exe | `9c36c15b3845adac616db7e593eb06c4aea37d38b756f0cf4f1bff5e156ff5a3` |
| 标准版 RuinaModStudio.exe | `31a094f619eb6bcfa488ad616d3402dcaed76f288f02aa7767b36d9766d6055f` |

可用 `Get-FileHash -Algorithm SHA256 .\artifacts\exact-*\*.zip` 单独查看本机构建结果。全部构建生成的 SHA256SUMS.txt 也按 GitHub 附件使用 LF 换行。
