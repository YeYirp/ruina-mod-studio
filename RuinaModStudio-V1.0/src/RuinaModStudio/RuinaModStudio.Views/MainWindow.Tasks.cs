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
public partial class MainWindow
{
	private async void TaskList_Click(object? sender, RoutedEventArgs e)
	{
		if (!EnabledFeature("tasks") || _busy || _pluginBuild != null)
		{
			return;
		}
		ModProject project = _project;
		if (project == null)
		{
			SetStatus("请先打开工程。");
			return;
		}
		bool allowCode = OfflineCompiler.Available && EnabledFeature("offlineBuild");
		StudioPanel panel = new StudioPanel("本地任务", "拖动步骤排序。遇错停止，条件不满足时跳过。当页有修改时，可将保存放到第一步。只会在本机生成文件。", 820.0, 650.0);
		WrapPanel wrapPanel = new WrapPanel();
		ListBox list = new ListBox
		{
			Height = 214.0
		};
		ComboBox conditions = new ComboBox
		{
			ItemsSource = LocalTask.Conditions.Where((string c) => allowCode || c != LocalTask.Conditions[3]).ToArray()
		};
		panel.Body.Children.Add(wrapPanel);
		panel.Body.Children.Add(list);
		bool allowConditions = EnabledFeature("taskConditions");
		if (allowConditions)
		{
			panel.Body.Children.Add(StudioPanel.Note("选中步骤的执行条件"));
			panel.Body.Children.Add(conditions);
		}
		List<LocalTask> steps = _settings.TaskSteps.Select(LocalTask.Parse).ToList();
		bool painting = false;
		list.SelectionChanged += (object? _, SelectionChangedEventArgs _) =>
		{
			painting = true;
			int selectedIndex = list.SelectedIndex;
			conditions.IsEnabled = selectedIndex >= 0 && selectedIndex < steps.Count && !blocked(steps[selectedIndex]) && steps[selectedIndex].Action != "保存当前页";
			conditions.SelectedItem = ((selectedIndex >= 0 && selectedIndex < steps.Count) ? steps[selectedIndex].Condition : null);
			painting = false;
		};
		conditions.SelectionChanged += (object? _, SelectionChangedEventArgs _) =>
		{
			int selectedIndex = list.SelectedIndex;
			if (!painting && selectedIndex >= 0 && conditions.SelectedItem is string condition)
			{
				steps[selectedIndex] = steps[selectedIndex] with
				{
					Condition = condition
				};
				Paint(selectedIndex);
			}
		};
		foreach (string action in LocalTask.Actions.Where(Available))
		{
			StudioPanel.Command(wrapPanel, "＋ " + action, () =>
			{
				if (steps.All((LocalTask s) => s.Action != action))
				{
					steps.Insert((!(action == "保存当前页")) ? steps.Count : 0, new LocalTask(action));
				}
				Paint(steps.FindIndex((LocalTask s) => s.Action == action));
			});
		}
		if (EnabledFeature("taskDrag"))
		{
			DraftDrag.Attach(list, Hit, Hit, Move, (int? i) =>
			{
				panel.Status.Text = ((!i.HasValue) ? "" : $"放到第 {i + 1} 步");
			}, (int i) =>
			{
				list.SelectedIndex = i;
			});
		}
		Paint(0);
		StudioPanel.Command(panel.Actions, "上移", () =>
		{
			Move(list.SelectedIndex, list.SelectedIndex - 1);
		});
		StudioPanel.Command(panel.Actions, "下移", () =>
		{
			Move(list.SelectedIndex, list.SelectedIndex + 1);
		});
		StudioPanel.Command(panel.Actions, "移除", () =>
		{
			Move(list.SelectedIndex, list.SelectedIndex);
		});
		panel.Run("保存流程", () =>
		{
			ValidateFlow();
			_settings.TaskSteps = steps.Select((LocalTask s) => s.Encode()).ToList();
			_settingsService.Save(_settings);
			panel.Status.Text = (Program.SafeMode ? "安全模式仅本次可用。" : "已保存到本机偏好设置。");
			return Task.CompletedTask;
		});
		StudioPanel.Command(panel.Actions, "运行", () =>
		{
			try
			{
				ValidateFlow();
				panel.Close(true);
			}
			catch (Exception ex2)
			{
				panel.Status.Text = ex2.Message;
			}
		}, primary: true);
		StudioPanel.Command(panel.Actions, "取消", panel.Close);
		try
		{
			if (!(await panel.ShowDialog<bool>(this)))
			{
				return;
			}
			bool flag = steps.Any((LocalTask x) => x.Action == "离线编译");
			if (flag)
			{
				flag = !(await ConfirmAsync("编译并更新 DLL", "仅编译可信工程。将使用内置编译器处理 Code 下的源码，备份并更新 Assemblies/" + OfflineCompiler.DllName(project) + "。", "继续"));
			}
			if (flag)
			{
				return;
			}
			await RunLocalTask(project, steps, allowCode);
		}
		catch (Exception ex)
		{
			await ShowErrorAsync("本地任务失败", ex.Message);
		}
		bool Available(string step)
		{
			return step switch
			{
				"工程备份" => EnabledFeature("sourceBackup"), 
				"检查并导出报告" => EnabledFeature("checkExport"), 
				"发布 ZIP" => EnabledFeature("runtimeZip"), 
				"工坊上传目录" => EnabledFeature("workshopFolder"), 
				"离线编译" => allowCode, 
				_ => true, 
			};
		}
		int? Hit(PointerEventArgs args)
		{
			if (!DraftDrag.Over(list, args))
			{
				return null;
			}
			for (int i = 0; i < steps.Count; i++)
			{
				Control control = list.ContainerFromIndex(i);
				if (control != null && DraftDrag.Over(control, args))
				{
					return i;
				}
			}
			return null;
		}
		void Move(int i, int j)
		{
			if (i >= 0 && j >= 0 && j < steps.Count)
			{
				LocalTask item = steps[i];
				steps.RemoveAt(i);
				if (i != j)
				{
					steps.Insert(j, item);
				}
				Paint(j);
			}
		}
		void Paint(int index)
		{
			painting = true;
			list.ItemsSource = steps.Select((LocalTask s, int i) => $"{i + 1:00}    " + (blocked(s) ? "已停用的步骤" : (s.Action + "    ·    " + s.Condition))).ToList();
			list.SelectedIndex = Math.Min(index, steps.Count - 1);
			if (list.SelectedIndex >= 0)
			{
				list.ScrollIntoView(list.SelectedIndex);
			}
			painting = false;
		}
		void ValidateFlow()
		{
			if (steps.Any(blocked))
			{
				throw new InvalidOperationException("含已停用的条件或步骤。请先启用对应功能，或移除该步骤。");
			}
			LocalTask.Validate(steps, allowCode);
		}
		bool blocked(LocalTask item)
		{
			if (Available(item.Action) && (allowConditions || !(item.Condition != LocalTask.Conditions[0])))
			{
				if (!allowCode)
				{
					if (!(item.Action == "离线编译"))
					{
						return item.Condition == LocalTask.Conditions[3];
					}
					return true;
				}
				return false;
			}
			return true;
		}
	}

	private async Task SaveTaskPage()
	{
		(string, bool)[] source = new (string, bool)[8]
		{
			("code", CodeDirty),
			("xml", XmlDirty),
			("rules", _ruleDirty),
			("receptions", InvitationDirty),
			("story", StoryDirty),
			("cards", FormChanged("Card")),
			("keypages", FormChanged("Keypage")),
			("passives", FormChanged("Passive"))
		};
		if (source.Any(((string Id, bool Dirty) x) => x.Dirty))
		{
			if (source.Any(((string Id, bool Dirty) x) => x.Dirty && x.Id != _currentPage))
			{
				throw new InvalidOperationException("其他页有未保存修改，请先处理。");
			}
			RoutedEventArgs e = new RoutedEventArgs();
			switch (_currentPage)
			{
			case "code":
				await SaveCodeAsync(saveAs: false);
				break;
			case "xml":
				await SaveXmlFromUiAsync(null, e);
				break;
			case "rules":
				await RuleActionFromUiAsync(null, e);
				break;
			case "story":
				await StoryActionFromUiAsync(null, e);
				break;
			case "receptions":
				SaveReception_Click(null, e);
				break;
			case "cards":
				await ((CardList.SelectedItem == null) ? AddCardFromUiAsync(null, e) : UpdateCardFromUiAsync(null, e));
				break;
			case "keypages":
				await ((KeypageList.SelectedItem == null) ? AddKeypageFromUiAsync(null, e) : UpdateKeypageFromUiAsync(null, e));
				break;
			case "passives":
				await ((PassiveList.SelectedItem == null) ? AddPassiveFromUiAsync(null, e) : UpdatePassiveFromUiAsync(null, e));
				break;
			}
			if (HasFormDrafts || XmlDirty || CodeDirty)
			{
				throw new InvalidOperationException("保存已取消或仍有未保存的修改。");
			}
		}
	}

	private async Task RunLocalTask(ModProject source, IReadOnlyList<LocalTask> steps, bool allowCode)
	{
		if ((HasFormDrafts || XmlDirty || CodeDirty) && steps[0].Action != "保存当前页")
		{
			throw new InvalidOperationException("有未保存的修改。请把保存当前页放到第一步，或先自行处理。");
		}
		string dir = System.IO.Path.Combine(PortableLayout.Exports, $"{ModProjectService.SafeName(source.Title)}-{DateTime.Now:yyyyMMdd-HHmmss-fff}-{Guid.NewGuid().ToString("N").Substring(0, 6)}");
		List<string> log = new List<string>();
		ModProject project = source;
		bool stopped = false;
		SetBusy(busy: true);
		try
		{
			await LocalTask.Run(steps, allowCode, async (string condition) => await Task.Run(() =>
			{
				ModProject modProject = _service.Open(project.RootPath);
				return condition switch
				{
					"有战斗书页" => modProject.CardCount > 0, 
					"有素材" => modProject.ResourceCount > 0, 
					"有 C# 源码" => Directory.Exists(ModProjectService.ProjectPath(modProject, "Code")) && ModProjectService.EnumerateProjectFiles(ModProjectService.ProjectPath(modProject, "Code")).Any((string p) => p.EndsWith(".cs", StringComparison.OrdinalIgnoreCase)), 
					"检查无警告或错误" => InspectForEditor(modProject).Count == 0, 
					_ => false, 
				};
			}), async (string step) =>
			{
				switch (step)
				{
				case "保存当前页":
					await SaveTaskPage();
					if (_project == null || _project.RootPath != source.RootPath)
					{
						throw new InvalidOperationException("工程已变更，请重新运行。");
					}
					project = _project;
					break;
				case "工程备份":
					await _service.CreateProjectBackupAsync(project, System.IO.Path.Combine(dir, "Source.zip"));
					break;
				case "离线编译":
					await Task.Run(() =>
					{
						CompileTask(project);
					});
					InvalidateChecks();
					Record("写入   Assemblies/" + OfflineCompiler.DllName(project));
					break;
				default:
				{
					IReadOnlyList<ValidationFinding> readOnlyList = await Task.Run(() => InspectForEditor(project));
					if (step == "检查并导出报告")
					{
						CheckReport.Export(project, readOnlyList, System.IO.Path.Combine(dir, "Check.md"));
					}
					if (readOnlyList.Any((ValidationFinding x) => x.IsBlocking))
					{
						throw new InvalidOperationException(CheckReport.Summary(readOnlyList) + "，请查看项目检查。");
					}
					if (step == "发布 ZIP")
					{
						await _service.PackageAsync(project, System.IO.Path.Combine(dir, "Mod.zip"));
					}
					if (step == "工坊上传目录")
					{
						await _service.ExportWorkshopAsync(project, System.IO.Path.Combine(dir, "Workshop"));
					}
					break;
				}
				}
			}, Record);
		}
		catch (Exception ex)
		{
			stopped = true;
			if (log.Count == 0 || !log.Last().Contains(ex.Message))
			{
				log.Add(ex.Message);
			}
		}
		finally
		{
			SetBusy(busy: false);
		}
		StudioPanel studioPanel = new StudioPanel(stopped ? "任务已停止" : "任务完成", dir, 800.0, 530.0);
		studioPanel.Body.Children.Add(new SelectableTextBlock
		{
			Text = string.Join("\n", log),
			TextWrapping = TextWrapping.Wrap
		});
		StudioPanel.Command(studioPanel.Actions, "关闭", studioPanel.Close, primary: true);
		await studioPanel.ShowDialog(this);
		void Record(string text)
		{
			log.Add($"{DateTime.Now:HH:mm:ss}    {text}");
			SetStatus(text);
			UserDataFile.Write(System.IO.Path.Combine(dir, "Run.txt"), (Stream s) =>
			{
				s.Write(Encoding.UTF8.GetBytes(string.Join("\n", log)));
			});
		}
	}

	private void CompileTask(ModProject project)
	{
		string game = GameCatalog.Locate(_settings.GameDirectory) ?? throw new InvalidOperationException("请先设置本机游戏目录。");
		string text = OfflineCompiler.DllName(project);
		string path = ModProjectService.ProjectPath(project, "Assemblies", text);
		byte[] before = (File.Exists(path) ? File.ReadAllBytes(path) : null);
		byte[] bytes = OfflineCompiler.Build(game, project).Success();
		if (!OfflineCompiler.Build(game, project).Success().SequenceEqual(bytes))
		{
			throw new IOException("源码或依赖已变化，请重新检查。");
		}
		if (before != null)
		{
			if (!File.Exists(path) || !File.ReadAllBytes(path).SequenceEqual(before))
			{
				throw new IOException("目标 DLL 已发生变化，请重新检查。");
			}
			UserDataFile.Write(System.IO.Path.Combine(PortableLayout.Backups, "Plugins", Guid.NewGuid().ToString("N"), text), (Stream s) =>
			{
				s.Write(before);
			}, overwrite: false);
		}
		UserDataFile.Write(path, (Stream s) =>
		{
			s.Write(bytes);
		}, before != null);
	}
}
