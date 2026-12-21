
.method 0x06001696 RuinaModStudio.Services.PortableLayout::get_Projects
.header 0x3013 2 0x110000dc
  IL_0000: call 0x06001978  // RuinaModStudio.Services.UserDataFile::get_StudioDirectory
  IL_0005: ldstr 0x70028C68  // "Workspace"
  IL_000A: call 0x0A00010B  // System.IO.Path::Combine
  IL_000F: stloc.0
  IL_0010: ldloc.0
  IL_0011: call 0x0A0000DD  // System.IO.Directory::Exists
  IL_0016: brtrue.s IL_0028
  IL_0018: call 0x06001978  // RuinaModStudio.Services.UserDataFile::get_StudioDirectory
  IL_001D: ldstr 0x70028C7C  // "Projects"
  IL_0022: call 0x0A00010B  // System.IO.Path::Combine
  IL_0027: ret
  IL_0028: ldloc.0
  IL_0029: ret
.end

.method 0x06001697 RuinaModStudio.Services.PortableLayout::get_Backups
.header 0x2 8 0x0
  IL_0000: call 0x06001978  // RuinaModStudio.Services.UserDataFile::get_StudioDirectory
  IL_0005: ldstr 0x7000E97D  // "Backups"
  IL_000A: call 0x0A00010B  // System.IO.Path::Combine
  IL_000F: ret
.end

.method 0x06001698 RuinaModStudio.Services.PortableLayout::get_Exports
.header 0x2 8 0x0
  IL_0000: call 0x06001978  // RuinaModStudio.Services.UserDataFile::get_StudioDirectory
  IL_0005: ldstr 0x70028C8E  // "Exports"
  IL_000A: call 0x0A00010B  // System.IO.Path::Combine
  IL_000F: ret
.end

.method 0x06001699 RuinaModStudio.Services.PortableLayout::get_History
.header 0x2 8 0x0
  IL_0000: call 0x06001978  // RuinaModStudio.Services.UserDataFile::get_StudioDirectory
  IL_0005: ldstr 0x70008D93  // "AutoHistory"
  IL_000A: call 0x0A00010B  // System.IO.Path::Combine
  IL_000F: ret
.end

.method 0x0600169A RuinaModStudio.Services.PortableLayout::get_Releases
.header 0x2 8 0x0
  IL_0000: call 0x06001697  // RuinaModStudio.Services.PortableLayout::get_Backups
  IL_0005: ldstr 0x70028C9E  // "Releases"
  IL_000A: call 0x0A00010B  // System.IO.Path::Combine
  IL_000F: ret
.end

.method 0x0600169B RuinaModStudio.Services.PortableLayout::Ensure
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x06000D2C  // RuinaModStudio.Services.ModProjectService::RequireWritableDestination
  IL_0006: ldarg.0
  IL_0007: call 0x0A0002FB  // System.IO.Directory::CreateDirectory
  IL_000C: callvirt 0x0A000736  // System.IO.FileSystemInfo::get_FullName
  IL_0011: ret
.end

.method 0x0600169C RuinaModStudio.Services.PortableLayout::Folders
.header 0x2 8 0x0
  IL_0000: ldc.i4.s -2
  IL_0002: newobj 0x0600169D  // <Folders>d__11::.ctor
  IL_0007: ret
.end

.method 0x0600169D <Folders>d__11::.ctor
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x0A000008  // System.Object::.ctor
  IL_0006: ldarg.0
  IL_0007: ldarg.1
  IL_0008: stfld 0x04001511  // <Folders>d__11::<>1__state
  IL_000D: ldarg.0
  IL_000E: call 0x0A0004E5  // System.Environment::get_CurrentManagedThreadId
  IL_0013: stfld 0x04001513  // <Folders>d__11::<>l__initialThreadId
  IL_0018: ret
.end

.method 0x0600169E <Folders>d__11::System.IDisposable.Dispose
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldnull
  IL_0002: stfld 0x04001514  // <Folders>d__11::<exe>5__2
  IL_0007: ldarg.0
  IL_0008: ldc.i4.s -2
  IL_000A: stfld 0x04001511  // <Folders>d__11::<>1__state
  IL_000F: ret
.end

.method 0x0600169F <Folders>d__11::MoveNext
.header 0x3013 4 0x11000020
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04001511  // <Folders>d__11::<>1__state
  IL_0006: stloc.0
  IL_0007: ldloc.0
  IL_0008: switch IL_003B,IL_0070,IL_009A,IL_00C4,IL_00EE,IL_0123,IL_0158,IL_018D,IL_01C2,IL_01F8,IL_022E
  IL_0039: ldc.i4.0
  IL_003A: ret
  IL_003B: ldarg.0
  IL_003C: ldc.i4.m1
  IL_003D: stfld 0x04001511  // <Folders>d__11::<>1__state
  IL_0042: ldarg.0
  IL_0043: call 0x06001976  // RuinaModStudio.Services.UserDataFile::get_BaseDirectory
  IL_0048: stfld 0x04001514  // <Folders>d__11::<exe>5__2
  IL_004D: ldarg.0
  IL_004E: ldstr 0x7000645F  // "Data"
  IL_0053: call 0x06001978  // RuinaModStudio.Services.UserDataFile::get_StudioDirectory
  IL_0058: ldstr 0x70028CB0  // "偏好、草稿、模板和本地数据"
  IL_005D: newobj 0x0A000490  // ::.ctor
  IL_0062: stfld 0x04001512  // <Folders>d__11::<>2__current
  IL_0067: ldarg.0
  IL_0068: ldc.i4.1
  IL_0069: stfld 0x04001511  // <Folders>d__11::<>1__state
  IL_006E: ldc.i4.1
  IL_006F: ret
  IL_0070: ldarg.0
  IL_0071: ldc.i4.m1
  IL_0072: stfld 0x04001511  // <Folders>d__11::<>1__state
  IL_0077: ldarg.0
  IL_0078: ldstr 0x70028C7C  // "Projects"
  IL_007D: call 0x06001696  // RuinaModStudio.Services.PortableLayout::get_Projects
  IL_0082: ldstr 0x70028CCC  // "新建工程与工作副本"
  IL_0087: newobj 0x0A000490  // ::.ctor
  IL_008C: stfld 0x04001512  // <Folders>d__11::<>2__current
  IL_0091: ldarg.0
  IL_0092: ldc.i4.2
  IL_0093: stfld 0x04001511  // <Folders>d__11::<>1__state
  IL_0098: ldc.i4.1
  IL_0099: ret
  IL_009A: ldarg.0
  IL_009B: ldc.i4.m1
  IL_009C: stfld 0x04001511  // <Folders>d__11::<>1__state
  IL_00A1: ldarg.0
  IL_00A2: ldstr 0x7000E97D  // "Backups"
  IL_00A7: call 0x06001697  // RuinaModStudio.Services.PortableLayout::get_Backups
  IL_00AC: ldstr 0x70028CE0  // "文件备份和便携版回退副本"
  IL_00B1: newobj 0x0A000490  // ::.ctor
  IL_00B6: stfld 0x04001512  // <Folders>d__11::<>2__current
  IL_00BB: ldarg.0
  IL_00BC: ldc.i4.3
  IL_00BD: stfld 0x04001511  // <Folders>d__11::<>1__state
  IL_00C2: ldc.i4.1
  IL_00C3: ret
  IL_00C4: ldarg.0
  IL_00C5: ldc.i4.m1
  IL_00C6: stfld 0x04001511  // <Folders>d__11::<>1__state
  IL_00CB: ldarg.0
  IL_00CC: ldstr 0x70028C8E  // "Exports"
  IL_00D1: call 0x06001698  // RuinaModStudio.Services.PortableLayout::get_Exports
  IL_00D6: ldstr 0x70028CFA  // "发布包、报告和翻译表"
  IL_00DB: newobj 0x0A000490  // ::.ctor
  IL_00E0: stfld 0x04001512  // <Folders>d__11::<>2__current
  IL_00E5: ldarg.0
  IL_00E6: ldc.i4.4
  IL_00E7: stfld 0x04001511  // <Folders>d__11::<>1__state
  IL_00EC: ldc.i4.1
  IL_00ED: ret
  IL_00EE: ldarg.0
  IL_00EF: ldc.i4.m1
  IL_00F0: stfld 0x04001511  // <Folders>d__11::<>1__state
  IL_00F5: ldarg.0
  IL_00F6: ldstr 0x70028D10  // "Runtime"
  IL_00FB: ldarg.0
  IL_00FC: ldfld 0x04001514  // <Folders>d__11::<exe>5__2
  IL_0101: ldstr 0x70028D10  // "Runtime"
  IL_0106: call 0x0A00010B  // System.IO.Path::Combine
  IL_010B: ldstr 0x70028D20  // "扩展运行环境。主程序的四个 DLL 保持在根目录"
  IL_0110: newobj 0x0A000490  // ::.ctor
  IL_0115: stfld 0x04001512  // <Folders>d__11::<>2__current
  IL_011A: ldarg.0
  IL_011B: ldc.i4.5
  IL_011C: stfld 0x04001511  // <Folders>d__11::<>1__state
  IL_0121: ldc.i4.1
  IL_0122: ret
  IL_0123: ldarg.0
  IL_0124: ldc.i4.m1
  IL_0125: stfld 0x04001511  // <Folders>d__11::<>1__state
  IL_012A: ldarg.0
  IL_012B: ldstr 0x70022878  // "Tools"
  IL_0130: ldarg.0
  IL_0131: ldfld 0x04001514  // <Folders>d__11::<exe>5__2
  IL_0136: ldstr 0x70022878  // "Tools"
  IL_013B: call 0x0A00010B  // System.IO.Path::Combine
  IL_0140: ldstr 0x70028D52  // "本地工具"
  IL_0145: newobj 0x0A000490  // ::.ctor
  IL_014A: stfld 0x04001512  // <Folders>d__11::<>2__current
  IL_014F: ldarg.0
  IL_0150: ldc.i4.6
  IL_0151: stfld 0x04001511  // <Folders>d__11::<>1__state
  IL_0156: ldc.i4.1
  IL_0157: ret
  IL_0158: ldarg.0
  IL_0159: ldc.i4.m1
  IL_015A: stfld 0x04001511  // <Folders>d__11::<>1__state
  IL_015F: ldarg.0
  IL_0160: ldstr 0x7000611F  // "Plugins"
  IL_0165: ldarg.0
  IL_0166: ldfld 0x04001514  // <Folders>d__11::<exe>5__2
  IL_016B: ldstr 0x7000611F  // "Plugins"
  IL_0170: call 0x0A00010B  // System.IO.Path::Combine
  IL_0175: ldstr 0x70028D5C  // "Editor 子目录存放已安装的声明式插件"
  IL_017A: newobj 0x0A000490  // ::.ctor
  IL_017F: stfld 0x04001512  // <Folders>d__11::<>2__current
  IL_0184: ldarg.0
  IL_0185: ldc.i4.7
  IL_0186: stfld 0x04001511  // <Folders>d__11::<>1__state
  IL_018B: ldc.i4.1
  IL_018C: ret
  IL_018D: ldarg.0
  IL_018E: ldc.i4.m1
  IL_018F: stfld 0x04001511  // <Folders>d__11::<>1__state
  IL_0194: ldarg.0
  IL_0195: ldstr 0x70028D88  // "Themes"
  IL_019A: ldarg.0
  IL_019B: ldfld 0x04001514  // <Folders>d__11::<exe>5__2
  IL_01A0: ldstr 0x70028D88  // "Themes"
  IL_01A5: call 0x0A00010B  // System.IO.Path::Combine
  IL_01AA: ldstr 0x70028D96  // "自定义主题预留位置"
  IL_01AF: newobj 0x0A000490  // ::.ctor
  IL_01B4: stfld 0x04001512  // <Folders>d__11::<>2__current
  IL_01B9: ldarg.0
  IL_01BA: ldc.i4.8
  IL_01BB: stfld 0x04001511  // <Folders>d__11::<>1__state
  IL_01C0: ldc.i4.1
  IL_01C1: ret
  IL_01C2: ldarg.0
  IL_01C3: ldc.i4.m1
  IL_01C4: stfld 0x04001511  // <Folders>d__11::<>1__state
  IL_01C9: ldarg.0
  IL_01CA: ldstr 0x70028DAA  // "Languages"
  IL_01CF: ldarg.0
  IL_01D0: ldfld 0x04001514  // <Folders>d__11::<exe>5__2
  IL_01D5: ldstr 0x70028DAA  // "Languages"
  IL_01DA: call 0x0A00010B  // System.IO.Path::Combine
  IL_01DF: ldstr 0x70028DBE  // "界面语言包预留位置"
  IL_01E4: newobj 0x0A000490  // ::.ctor
  IL_01E9: stfld 0x04001512  // <Folders>d__11::<>2__current
  IL_01EE: ldarg.0
  IL_01EF: ldc.i4.s 9
  IL_01F1: stfld 0x04001511  // <Folders>d__11::<>1__state
  IL_01F6: ldc.i4.1
  IL_01F7: ret
  IL_01F8: ldarg.0
  IL_01F9: ldc.i4.m1
  IL_01FA: stfld 0x04001511  // <Folders>d__11::<>1__state
  IL_01FF: ldarg.0
  IL_0200: ldstr 0x70028DD2  // "Docs"
  IL_0205: ldarg.0
  IL_0206: ldfld 0x04001514  // <Folders>d__11::<exe>5__2
  IL_020B: ldstr 0x70028DD2  // "Docs"
  IL_0210: call 0x0A00010B  // System.IO.Path::Combine
  IL_0215: ldstr 0x70028DDC  // "本地参考资料"
  IL_021A: newobj 0x0A000490  // ::.ctor
  IL_021F: stfld 0x04001512  // <Folders>d__11::<>2__current
  IL_0224: ldarg.0
  IL_0225: ldc.i4.s 10
  IL_0227: stfld 0x04001511  // <Folders>d__11::<>1__state
  IL_022C: ldc.i4.1
  IL_022D: ret
  IL_022E: ldarg.0
  IL_022F: ldc.i4.m1
  IL_0230: stfld 0x04001511  // <Folders>d__11::<>1__state
  IL_0235: ldc.i4.0
  IL_0236: ret
.end

.method 0x060016A0 <Folders>d__11::System.Collections.Generic.IEnumerator<System.ValueTuple<System.String,System.String,System.String>>.get_Current
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04001512  // <Folders>d__11::<>2__current
  IL_0006: ret
.end

.method 0x060016A2 <Folders>d__11::System.Collections.IEnumerator.get_Current
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04001512  // <Folders>d__11::<>2__current
  IL_0006: box 0x1B0000D8
  IL_000B: ret
.end

.method 0x060016A3 <Folders>d__11::System.Collections.Generic.IEnumerable<System.ValueTuple<System.String,System.String,System.String>>.GetEnumerator
.header 0x3013 2 0x11000514
  IL_0000: ldarg.0
  IL_0001: ldfld 0x04001511  // <Folders>d__11::<>1__state
  IL_0006: ldc.i4.s -2
  IL_0008: bne.un.s IL_0022
  IL_000A: ldarg.0
  IL_000B: ldfld 0x04001513  // <Folders>d__11::<>l__initialThreadId
  IL_0010: call 0x0A0004E5  // System.Environment::get_CurrentManagedThreadId
  IL_0015: bne.un.s IL_0022
  IL_0017: ldarg.0
  IL_0018: ldc.i4.0
  IL_0019: stfld 0x04001511  // <Folders>d__11::<>1__state
  IL_001E: ldarg.0
  IL_001F: stloc.0
  IL_0020: br.s IL_0029
  IL_0022: ldc.i4.0
  IL_0023: newobj 0x0600169D  // <Folders>d__11::.ctor
  IL_0028: stloc.0
  IL_0029: ldloc.0
  IL_002A: ret
.end

.method 0x060016A4 <Folders>d__11::System.Collections.IEnumerable.GetEnumerator
.header 0x2 8 0x0
  IL_0000: ldarg.0
  IL_0001: call 0x060016A3  // <Folders>d__11::System.Collections.Generic.IEnumerable<System.ValueTuple<System.String,System.String,System.String>>.GetEnumerator
  IL_0006: ret
.end
