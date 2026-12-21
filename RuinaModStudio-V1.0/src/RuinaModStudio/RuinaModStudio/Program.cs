using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Runtime.InteropServices;
using System.Text;
using System.Threading.Tasks;
using System.Xml;
using Avalonia;
using Avalonia.Logging;
using RuinaModStudio.Models;
using RuinaModStudio.Services;

namespace RuinaModStudio;

internal static class Program
{
	internal const string Version = "1.0.0";

	internal static volatile bool SaveDiagnostics = true;

	internal static bool SafeMode { get; private set; }

	internal static string RecoveryReason { get; private set; } = "手动安全模式。";

	[STAThread]
	public static int Main(string[] args)
	{
		ConfigureDiagnostics();
		string[] array = args.Where((string a) => !string.Equals(a, "--safe-mode", StringComparison.OrdinalIgnoreCase) && !string.Equals(a, "/safe", StringComparison.OrdinalIgnoreCase)).ToArray();
		SafeMode = array.Length != args.Length;
		if (array.Length != 0)
		{
			AttachToParentConsole();
			return RunCommand(array);
		}
		try
		{
			using StartupRecovery startupRecovery = StartupRecovery.Begin();
			SafeMode |= startupRecovery.NeedsSafeMode;
			if (startupRecovery.InvalidProfile)
			{
				RecoveryReason = "全局设置无法读取。";
			}
			else if (startupRecovery.Interrupted)
			{
				RecoveryReason = "检测到上次未正常退出。";
			}
			BuildAvaloniaApp().StartWithClassicDesktopLifetime(array);
			startupRecovery.Finish(SafeMode);
			return 0;
		}
		catch (Exception exception)
		{
			WriteDiagnostic("Fatal desktop startup error", exception);
			return 1;
		}
	}

	private static void AttachToParentConsole()
	{
		try
		{
			if (OperatingSystem.IsWindows())
			{
				if (GetStdHandle(-11) == IntPtr.Zero)
				{
					AttachConsole(uint.MaxValue);
				}
				Console.OutputEncoding = new UTF8Encoding(encoderShouldEmitUTF8Identifier: false);
				Console.SetOut(new StreamWriter(Console.OpenStandardOutput())
				{
					AutoFlush = true
				});
				Console.SetError(new StreamWriter(Console.OpenStandardError())
				{
					AutoFlush = true
				});
			}
		}
		catch
		{
		}
	}

	[DllImport("kernel32.dll", SetLastError = true)]
	[return: MarshalAs(UnmanagedType.Bool)]
	private static extern bool AttachConsole(uint processId);

	[DllImport("kernel32.dll")]
	private static extern nint GetStdHandle(int handle);

	private static void ConfigureDiagnostics()
	{
		AppDomain.CurrentDomain.UnhandledException += (object _, UnhandledExceptionEventArgs eventArgs) =>
		{
			WriteDiagnostic("Unhandled application exception", eventArgs.ExceptionObject as Exception);
		};
		TaskScheduler.UnobservedTaskException += (object? _, UnobservedTaskExceptionEventArgs eventArgs) =>
		{
			WriteDiagnostic("Unobserved task exception", eventArgs.Exception);
			eventArgs.SetObserved();
		};
	}

	private static void WriteDiagnostic(string heading, Exception? exception)
	{
		try
		{
			if (SaveDiagnostics)
			{
				PortableStorage.RecordDiagnostic($"[{DateTime.Now:O}] {heading}{Environment.NewLine}{exception}{Environment.NewLine}{Environment.NewLine}");
			}
		}
		catch
		{
		}
	}

	private static void PrintHelp()
	{
		if (OfflineCompiler.Available)
		{
			Console.WriteLine("--check-code <Mod目录> <游戏根目录>             离线编译检查，不写 DLL，不执行脚本");
		}
		Console.WriteLine("Library of Ruina Mod Studio V1.0 (1.0.0)\r\nRuinaModStudio.exe                                     启动桌面程序\r\n  --version | --help                                   版本或帮助\r\n  --print-data-dir                                     打印用户数据目录（设置/模板/草稿所在位置）\r\n  --create <父目录> <标题> <ID> [语言]                新建 Mod，默认 cn\r\n  --create-invitation <父目录> <标题> <ID> [语言]     新建带接待、敌人、掉落和台词的示例\r\n  --create-example <父目录> <标题> <ID> [语言]        新建带有三条示例数据的 Mod\r\n  --import <输入.zip> <空目录>                        导入一个 Mod\r\n  --validate <Mod目录> [--report <报告.json|报告.md>] 检查，报告保存到项目外\r\n  --package <Mod目录> <输出.zip>                      检查并发布\r\n  --backup <Mod目录> <备份.zip>                       备份项目，保留 Code\r\n  --search <Mod目录> <关键词> [--scope all|xml|txt|cs] [--case-sensitive]\r\n  --translations-export <Mod目录> <目标语言> <表.csv>   导出到项目外\r\n  --translations-preview <Mod目录> <表.csv>            查看改动，不写入\r\n  --translations-import <Mod目录> <表.csv> [--overwrite] 导入，替换已有译文需明确指定\r\n  --safe-mode           以安全模式启动桌面程序（跳过用户设置，用于界面异常时恢复）\r\n搜索和翻译表命令返回 JSON。退出码 0 成功，1 文件或运行错误，2 检查未通过或缺少覆盖许可，64 参数错误。");
	}

	internal static int RunCommand(string[] args)
	{
		try
		{
			ModProjectService modProjectService = new ModProjectService
			{
				PortableBackups = true
			};
			if (args != null)
			{
				int num = args.Length;
				if (num >= 1)
				{
					string fullPath;
					ModProject project;
					IReadOnlyList<ValidationFinding> readOnlyList;
					switch (num)
					{
					case 4:
					{
						string text3;
						switch (args[0])
						{
						case "--finish-portable":
						{
							string text2 = args[1];
							text3 = args[2];
							string text4 = args[3];
							string s = text2;
							string previous = text3;
							string next = text4;
							if (int.TryParse(s, out var result))
							{
								return PortableUpdate.Finish(result, previous, next);
							}
							goto end_IL_0029;
						}
						case "--validate":
							break;
						case "--search":
						case "--translations-export":
						case "--translations-import":
						case "--translations-preview":
							goto IL_0667;
						case "--create":
						case "--create-example":
						case "--create-invitation":
							goto IL_0675;
						default:
							goto end_IL_0029;
						}
						text3 = args[2];
						if (!(text3 == "--report"))
						{
							break;
						}
						goto IL_0724;
					}
					case 1:
						switch (args[0])
						{
						case "-v":
						case "--version":
							Console.WriteLine("Library of Ruina Mod Studio V1.0 (1.0.0)");
							return 0;
						case "--print-data-dir":
							Console.WriteLine(UserDataFile.StudioDirectory);
							return 0;
						case "/?":
						case "-h":
						case "--help":
							PrintHelp();
							return 0;
						case "--translations-export":
						case "--translations-import":
						case "--search":
						case "--translations-preview":
							break;
						default:
							goto end_IL_0029;
						}
						goto IL_0667;
					case 3:
						switch (args[0])
						{
						case "--check-code":
						{
							string text2 = args[1];
							string text3 = args[2];
							string root = text2;
							string game = text3;
							if (OfflineCompiler.Available)
							{
								CompileResult compileResult = OfflineCompiler.Build(game, modProjectService.Open(root));
								CompileIssue[] issues = compileResult.Issues;
								for (int num2 = 0; num2 < issues.Length; num2++)
								{
									Console.WriteLine(issues[num2]);
								}
								Console.WriteLine($"已读取 {compileResult.References.Length} 个引用。{compileResult.Issues.Count((CompileIssue x) => x.Error)} 个错误。");
								return (compileResult.Library == null) ? 2 : 0;
							}
							goto end_IL_0029;
						}
						case "--import":
						{
							string text2 = args[1];
							string text3 = args[2];
							string zipPath = text2;
							string text5 = text3;
							modProjectService.ExtractZipAsync(zipPath, text5).GetAwaiter().GetResult();
							Console.WriteLine(Path.GetFullPath(text5));
							return 0;
						}
						case "--search":
						case "--translations-export":
						case "--translations-import":
						case "--translations-preview":
							break;
						default:
							goto end_IL_0029;
						case "--backup":
						case "--package":
							goto IL_0724;
						}
						goto IL_0667;
					default:
						{
							string text = args[0];
							switch (text)
							{
							case "--search":
							case "--translations-export":
							case "--translations-preview":
							case "--translations-import":
								goto IL_0667;
							}
							if (num != 2)
							{
								if (num != 5)
								{
									break;
								}
								switch (text)
								{
								case "--create":
								case "--create-example":
								case "--create-invitation":
									break;
								default:
									goto end_IL_0029;
								}
								goto IL_0675;
							}
							if (!(text == "--validate"))
							{
								break;
							}
							goto IL_0724;
						}
						IL_0675:
						Console.WriteLine(modProjectService.CreateAsync(args[1], args[2], args[3], "", (args.Length == 5) ? args[4] : "cn", args[0] == "--create-example", args[0] == "--create-invitation").GetAwaiter().GetResult()
							.RootPath);
							return 0;
							IL_0724:
							fullPath = Path.GetFullPath(args[1]);
							if (!Directory.Exists(fullPath))
							{
								throw new DirectoryNotFoundException("Mod 目录不存在：" + fullPath);
							}
							try
							{
								project = modProjectService.Open(fullPath);
							}
							catch (Exception ex) when (((Func<bool>)delegate
							{
								// Could not convert BlockContainer to single expression
								string text = args[0];
								bool flag = ((text == "--validate" || text == "--package") ? true : false);
								if (flag)
								{
									flag = ((ex is XmlException || ex is InvalidDataException) ? true : false);
								}
								return flag;
							}).Invoke())
							{
								project = new ModProject
								{
									RootPath = fullPath,
									Title = Path.GetFileName(fullPath)
								};
							}
							if (args[0] == "--backup")
							{
								modProjectService.CreateProjectBackupAsync(project, args[2]).GetAwaiter().GetResult();
								Console.WriteLine(Path.GetFullPath(args[2]));
								return 0;
							}
							readOnlyList = modProjectService.Inspect(project);
							foreach (ValidationFinding item in readOnlyList)
							{
								Console.WriteLine(CheckReport.Format(item));
							}
							Console.WriteLine(CheckReport.Summary(readOnlyList));
							if (args.Length == 4)
							{
								CheckReport.Export(project, readOnlyList, args[3]);
								Console.WriteLine(Path.GetFullPath(args[3]));
							}
							if (readOnlyList.Any((ValidationFinding x) => x.IsBlocking))
							{
								return 2;
							}
							if (args[0] == "--package")
							{
								modProjectService.PackageAsync(project, args[2]).GetAwaiter().GetResult();
								Console.WriteLine(Path.GetFullPath(args[2]));
							}
							return 0;
							IL_0667:
							return WorkspaceCommands.Run(modProjectService, args);
							end_IL_0029:
							break;
						}
					}
				}
				Console.Error.WriteLine("命令或参数错误。");
				PrintHelp();
				return 64;
			}
			catch (Exception ex2)
			{
				Console.Error.WriteLine(ex2.Message);
				return 1;
			}
		}

		public static AppBuilder BuildAvaloniaApp()
		{
			return AppBuilder.Configure<App>().UsePlatformDetect().LogToTrace(LogEventLevel.Warning);
		}
	}
