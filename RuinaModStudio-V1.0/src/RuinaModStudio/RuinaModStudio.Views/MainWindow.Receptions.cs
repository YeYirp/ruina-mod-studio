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
	private void ResetInvitations()
	{
		_invitationTable = InvitationTable.Tables[0];
		_waveUpdates.Clear();
		_invitationItems.Clear();
		_invitationChoices.Clear();
		_invitationOriginal = null;
		_invitationDraft = (_invitationClean = null);
		InvitationFields.Children.Clear();
		ReceptionList.Items.Clear();
		ReceptionSearch.Text = "";
		InvitationTabs.Children.Clear();
		InvitationTable[] tables = InvitationTable.Tables;
		foreach (InvitationTable table in tables)
		{
			Button button = new Button
			{
				Content = table.Label,
				Tag = table,
				Margin = new Thickness(0.0, 0.0, 6.0, 4.0)
			};
			button.Click += async (object? _, RoutedEventArgs _) =>
			{
				bool flag = table == _invitationTable;
				if (!flag)
				{
					flag = !(await DiscardInvitationAsync());
				}
				if (!flag)
				{
					ReloadInvitation(table);
					WorkspaceScroll.Offset = default;
				}
			};
			InvitationTabs.Children.Add(button);
		}
	}

	private void ReloadInvitation(InvitationTable table, string? id = null)
	{
		_invitationTable = table;
		_invitationChoices.Clear();
		_invitationOriginal = null;
		_invitationDraft = (_invitationClean = null);
		_invitationItems = new List<InvitationEntry>();
		InvitationFields.Children.Clear();
		foreach (Button item in InvitationTabs.Children.OfType<Button>())
		{
			item.Classes.Set("primary", object.Equals(item.Tag, table));
		}
		ReceptionSearch.Text = "";
		ReceptionList.Items.Clear();
		Button newInvitation = NewInvitation;
		Button saveInvitation = SaveInvitation;
		Button copyInvitation = CopyInvitation;
		bool flag = (DeleteInvitation.IsEnabled = false);
		bool flag3 = (copyInvitation.IsEnabled = flag);
		bool isEnabled = (saveInvitation.IsEnabled = flag3);
		newInvitation.IsEnabled = isEnabled;
		InvitationSource.Text = "";
		InvitationSummary.Text = table.Label;
		InvitationFeedback.Text = "请先打开或新建 Mod。";
		QueueDraftStatus();
		if (_project == null)
		{
			return;
		}
		try
		{
			_invitationItems = _service.Invitations(_project, table);
			InvitationSource.Text = $"{_invitationItems.Count} 条记录  ·  {_project.DefaultLanguage}\n" + System.IO.Path.GetRelativePath(_project.RootPath, ModProjectService.DataPath(_project, table.File));
			NewInvitation.IsEnabled = true;
			InvitationEntry original = _invitationItems.FirstOrDefault((InvitationEntry x) => table.Id(x.Data) == id) ?? _invitationItems.FirstOrDefault();
			SelectInvitation(original);
		}
		catch (Exception ex)
		{
			InvitationFeedback.Text = "读取失败，请在 XML 工作台检查文件。" + ex.Message;
			SetStatus(InvitationFeedback.Text);
		}
	}

	private void ReceptionSearch_Changed(object? sender, TextChangedEventArgs e)
	{
		FilterInvitations();
	}

	private void FilterInvitations()
	{
		if (_filteringInvitations || ReceptionList == null)
		{
			return;
		}
		_filteringInvitations = true;
		try
		{
			string value = ReceptionSearch.Text?.Trim() ?? "";
			ReceptionList.Items.Clear();
			foreach (InvitationEntry invitationItem in _invitationItems)
			{
				string text = _invitationTable.Id(invitationItem.Data);
				string text2 = ((invitationItem.Name.Length == 0) ? text : (text + "  ·  " + invitationItem.Name));
				if (text2.Contains(value, StringComparison.OrdinalIgnoreCase) || invitationItem.Data.Value.Contains(value, StringComparison.OrdinalIgnoreCase))
				{
					ListBoxItem listBoxItem = new ListBoxItem
					{
						Tag = invitationItem,
						Content = new StackPanel
						{
							Spacing = 2.0,
							Children = 
							{
								(Control)new TextBlock
								{
									Text = text2,
									TextTrimming = TextTrimming.CharacterEllipsis,
									MaxWidth = 167.0
								},
								(Control)new TextBlock
								{
									Text = _invitationTable.Summary(invitationItem.Data),
									Classes = { "muted", "small" }
								}
							}
						}
					};
					ToolTip.SetTip(listBoxItem, text2);
					ReceptionList.Items.Add(listBoxItem);
					if ((object)invitationItem == _invitationOriginal)
					{
						ReceptionList.SelectedItem = listBoxItem;
					}
				}
			}
		}
		finally
		{
			_filteringInvitations = false;
		}
	}

	private Task<bool> DiscardInvitationAsync()
	{
		if (InvitationDirty)
		{
			return ConfirmAsync("尚未保存", "放弃当前" + _invitationTable.Label + "的修改吗？", "放弃修改");
		}
		return Task.FromResult(result: true);
	}

	private async void ReceptionList_SelectionChanged(object? sender, SelectionChangedEventArgs e)
	{
		if (_filteringInvitations || e.Source != ReceptionList || !(ReceptionList.SelectedItem is ListBoxItem listBoxItem))
		{
			return;
		}
		object tag = listBoxItem.Tag;
		if (tag is InvitationEntry entry && (object)entry != _invitationOriginal)
		{
			if (!(await DiscardInvitationAsync()))
			{
				FilterInvitations();
				return;
			}
			SelectInvitation(entry, copy: false, refreshList: false);
			WorkspaceScroll.Offset = default;
		}
	}

	private static string NextNumber(IEnumerable<string> ids, int start = 1)
	{
		HashSet<int> hashSet = ids.Select((string s) => (!int.TryParse(s, out var result)) ? (-1) : result).ToHashSet();
		while (hashSet.Contains(start))
		{
			start++;
		}
		return start.ToString();
	}

	private void SelectInvitation(InvitationEntry? original, bool copy = false, bool refreshList = true)
	{
		InvitationTable table = _invitationTable;
		string text = NextNumber(_invitationItems.Select((InvitationEntry x) => table.Id(x.Data)));
		XElement xElement = ((original == null) ? table.Create(text) : table.Draft(original.Data));
		string text2 = original?.Name ?? "";
		if (copy)
		{
			xElement.SetAttributeValue(table.IdKey, text);
			if (table.NamesKey != null)
			{
				text2 += " · 副本";
				XElement xElement2 = xElement.Element("Name");
				if (xElement2 != null && !xElement2.HasElements)
				{
					xElement2.Value = text2;
				}
			}
		}
		_invitationCopy = copy;
		_invitationOriginal = (copy ? null : original);
		_invitationDraft = xElement;
		_invitationName = text2;
		_invitationClean = new XElement(xElement);
		if (refreshList)
		{
			FilterInvitations();
		}
		Button copyInvitation = CopyInvitation;
		bool isEnabled = (DeleteInvitation.IsEnabled = _invitationOriginal != null);
		copyInvitation.IsEnabled = isEnabled;
		SaveInvitation.Content = ((_invitationOriginal == null) ? ("新增" + table.Label) : "保存修改");
		SaveInvitation.IsEnabled = true;
		RenderInvitation();
	}

	private async void RefreshReceptions_Click(object? sender, RoutedEventArgs e)
	{
		if (await DiscardInvitationAsync())
		{
			ReloadInvitation(_invitationTable, (_invitationOriginal == null) ? null : _invitationTable.Id(_invitationOriginal.Data));
		}
	}

	private async void NewReception_Click(object? sender, RoutedEventArgs e)
	{
		if (await DiscardInvitationAsync())
		{
			SelectInvitation(null);
		}
	}

	private async void CopyInvitation_Click(object? sender, RoutedEventArgs e)
	{
		bool flag = _invitationOriginal != null;
		if (flag)
		{
			flag = await DiscardInvitationAsync();
		}
		if (flag)
		{
			SelectInvitation(_invitationOriginal, copy: true);
		}
	}

	private void RefreshInvitationSummary()
	{
		XElement invitationDraft = _invitationDraft;
		if (invitationDraft == null)
		{
			return;
		}
		foreach (Action waveUpdate in _waveUpdates)
		{
			waveUpdate();
		}
		string id = _invitationTable.Id(invitationDraft);
		InvitationSummary.Text = $"{_invitationTable.Label}  {id}   ·   {_invitationTable.Summary(invitationDraft)}";
		string text = _invitationTable.Problems(invitationDraft).FirstOrDefault().Message;
		if (_invitationTable.NamesKey != null && string.IsNullOrWhiteSpace(_invitationName))
		{
			text = "填写名称后，保存时会同步默认语言的名称。";
		}
		InvitationEntry? invitationOriginal = _invitationOriginal;
		if ((object)invitationOriginal != null && invitationOriginal.Ambiguous)
		{
			text = "本地化名称 ID 重复。可修改其他字段，改名或删除前请先在 XML 工作台修复重复项。";
		}
		if (_invitationOriginal == null && _invitationItems.Any((InvitationEntry x) => _invitationTable.Id(x.Data) == id))
		{
			text = "该 ID 已存在，请换一个编号。";
		}
		bool flag = _invitationOriginal != null && !XNode.DeepEquals(_invitationOriginal.Data, _invitationClean);
		InvitationFeedback.Text = text ?? (flag ? "旧版格式将在保存时转换，可撤销。" : (InvitationDirty ? "当前有未保存的修改，按 Ctrl + S 写入项目。" : "修改将保留未编辑的扩展字段。"));
		QueueDraftStatus();
	}

	private void SaveReception_Click(object? sender, RoutedEventArgs e)
	{
		CommitInvitation(delete: false);
	}

	private async void DeleteReception_Click(object? sender, RoutedEventArgs e)
	{
		if (!(_invitationOriginal == null) && await AllowDelete(new RecordKey(_invitationTable.Key, _invitationTable.Id(_invitationOriginal.Data)), InvitationDirty))
		{
			CommitInvitation(delete: true);
		}
	}

	private void CommitInvitation(bool delete)
	{
		if (_project == null || _invitationDraft == null || _busy)
		{
			return;
		}
		try
		{
			if (XmlDirty)
			{
				throw new InvalidOperationException("XML 工作台有未保存的修改，请先保存或放弃。");
			}
			string text = _invitationTable.Id(_invitationDraft);
			_service.SaveInvitation(_project, _invitationTable, _invitationDraft, _invitationOriginal, _invitationName.Trim(), delete);
			ReloadInvitation(_invitationTable, delete ? null : text);
			AfterDataChange();
			SetStatus($"已{(delete ? "删除" : "保存")}{_invitationTable.Label} {text}。");
		}
		catch (Exception ex)
		{
			InvitationFeedback.Text = ex.Message;
			SetStatus("未写入项目。" + ex.Message);
		}
	}

	internal void ShowStartupRecovery()
	{
		RecoveryCenter_Click(null, new RoutedEventArgs());
	}

	private async void RecoveryCenter_Click(object? sender, RoutedEventArgs e)
	{
		if (!Program.SafeMode && !EnabledFeature("recovery"))
		{
			return;
		}
		StudioPanel panel = new StudioPanel("启动恢复与本地报告", Program.SafeMode ? (Program.RecoveryReason + "本次使用默认布局与主题，已跳过插件、资料组件和设置写回。打开工程后可按提示恢复草稿。") : "异常退出后下次启动将进入安全模式。也可使用 --safe-mode。可在安全模式中回滚配置，不影响工程或素材。");
		SelectableTextBlock report = new SelectableTextBlock
		{
			TextWrapping = TextWrapping.Wrap
		};
		panel.Body.Children.Add(report);
		panel.Run("重新检查", Refresh);
		panel.Run("导出本地报告", () =>
		{
			string text = System.IO.Path.Combine(PortableLayout.Exports, $"Recovery-{DateTime.Now:yyyyMMdd-HHmmss-fff}.txt");
			UserDataFile.Write(text, (Stream s) =>
			{
				s.Write(Encoding.UTF8.GetBytes(report.Text ?? ""));
			}, overwrite: false);
			panel.Status.Text = "已写入 " + text;
			return Task.CompletedTask;
		});
		if (Program.SafeMode)
		{
			bool[] array = new bool[2] { false, true };
			foreach (bool defaults in array)
			{
				if (!defaults && !StartupRecovery.HasGood)
				{
					continue;
				}
				string label = (defaults ? "重置为新手配置" : "回滚到上次正常退出");
				panel.Run(label, async () =>
				{
					StudioPanel ask = new StudioPanel(label, "会备份并替换全局设置，重新打开软件后生效。保留工程、个人模板、工程偏好及已授权的插件。", 585.0, 390.0);
					StudioPanel.Command(ask.Actions, "取消", () =>
					{
						ask.Close(false);
					});
					StudioPanel.Command(ask.Actions, "备份并确认", () =>
					{
						ask.Close(true);
					}, primary: true);
					if (await ask.ShowDialog<bool>(panel))
					{
						string text = StartupRecovery.Restore(defaults);
						panel.Status.Text = "已恢复，请重新打开软件。" + ((text == "") ? "" : ("原配置备份 " + text));
						await Refresh();
					}
				});
			}
		}
		if (Program.SafeMode)
		{
			panel.Run("撤销全部插件授权", async () =>
			{
				StudioPanel ask = new StudioPanel("撤销全部插件授权", "备份原授权记录后清空所有授权。保留已安装的编辑器插件，恢复使用时需逐个重新确认。", 565.0, 390.0);
				StudioPanel.Command(ask.Actions, "取消", () =>
				{
					ask.Close(false);
				});
				StudioPanel.Command(ask.Actions, "确认撤销", () =>
				{
					ask.Close(true);
				}, primary: true);
				if (await ask.ShowDialog<bool>(panel))
				{
					EditorExtensions.RevokeAll();
					panel.Status.Text = "已撤销插件授权。";
					await Refresh();
				}
			});
		}
		StudioPanel.Command(panel.Actions, "关闭", panel.Close);
		try
		{
			await Refresh();
			await panel.ShowDialog(this);
		}
		catch (Exception ex)
		{
			SetStatus("启动报告失败。" + ex.Message);
		}
		async Task Refresh()
		{
			SelectableTextBlock selectableTextBlock = report;
			selectableTextBlock.Text = await Task.Run(() => StartupRecovery.Report(Program.SafeMode || ActiveFeature("editorPlugins"), Program.SafeMode || ActiveFeature("components")));
		}
	}

	private async void ReviewPackage_Click(object? sender, RoutedEventArgs e)
	{
		if (!EnabledFeature("deliveryChecks"))
		{
			return;
		}
		await WithProjectAsync("交付检查", async (ModProject mod) =>
		{
			IReadOnlyList<ValidationFinding> findings = await Task.Run(() => _service.ReviewDelivery(mod));
			SetFindings(findings);
			CheckOutput.Text = "已核对已保存文件、打包路径、外观、音效、规则引用、项目 DLL 依赖和本地翻译。缺失引用可能由游戏或其他 MOD 提供。编译与游戏实测需另外执行。";
			SetStatus("交付检查完成，" + CheckReport.Summary(findings) + "。");
		});
	}

	private async void Survey_Click(object? sender, RoutedEventArgs e)
	{
		if (!EnabledFeature("modSurvey"))
		{
			return;
		}
		StudioPanel panel = new StudioPanel("本地 MOD 对照", "选择 MOD 文件夹或其上级目录。只扫描清单和工程文件，跳过链接、缓存及备份。DLL 仅读取元数据。依赖提示限选定范围，不能判定实际加载顺序。", 890.0, 730.0);
		TextBox query = panel.Field("按标题、ID、路径、程序集、版本或提示筛选");
		CheckBox warnings = new CheckBox
		{
			Content = "只看待核对项"
		};
		ListBox list = new ListBox
		{
			Height = 160.0
		};
		TextBox detail = new TextBox
		{
			Height = 200.0,
			AcceptsReturn = true,
			IsReadOnly = true,
			TextWrapping = TextWrapping.Wrap
		};
		panel.Body.Children.Add(warnings);
		panel.Body.Children.Add(list);
		panel.Body.Children.Add(detail);
		HashSet<string> roots = new HashSet<string>(StringComparer.OrdinalIgnoreCase);
		ModProjectService.LocalMod[] results = Array.Empty<ModProjectService.LocalMod>();
		list.SelectionChanged += (object? _, SelectionChangedEventArgs _) =>
		{
			detail.Text = (list.SelectedItem as ModProjectService.LocalMod)?.Description ?? "";
		};
		query.TextChanged += (object? _, TextChangedEventArgs _) =>
		{
			Filter();
		};
		warnings.IsCheckedChanged += (object? _, RoutedEventArgs _) =>
		{
			Filter();
		};
		CancellationTokenSource scanning = null;
		Button cancel = StudioPanel.Command(panel.Actions, "停止扫描", () =>
		{
			scanning?.Cancel();
		});
		cancel.IsVisible = false;
		panel.Closed += (object? _, EventArgs _) =>
		{
			scanning?.Cancel();
		};
		panel.Run("添加目录", async () =>
		{
			IReadOnlyList<IStorageFolder> readOnlyList = await panel.StorageProvider.OpenFolderPickerAsync(new FolderPickerOpenOptions
			{
				Title = "选择目录",
				AllowMultiple = true
			});
			if (readOnlyList.Count != 0)
			{
				await Scan(readOnlyList.Select((IStorageFolder x) => x.TryGetLocalPath()).OfType<string>());
			}
		}, primary: true);
		ModProject mod = _project;
		if (mod != null)
		{
			panel.Run("加入当前工程", () => Scan(new _003C_003Ez__ReadOnlySingleElementList<string>(mod.RootPath)));
		}
		panel.Run("重新扫描", () => Scan(Array.Empty<string>()));
		panel.Run("建立工作副本", async () =>
		{
			object selectedItem = list.SelectedItem;
			if (!(selectedItem is ModProjectService.LocalMod selected))
			{
				throw new InvalidOperationException("请先选中一个 MOD。");
			}
			string text = (await panel.StorageProvider.OpenFolderPickerAsync(new FolderPickerOpenOptions
			{
				Title = "选择新工作副本的存放位置，副本中会包含原 DLL",
				AllowMultiple = false
			})).FirstOrDefault()?.TryGetLocalPath();
			if (text != null)
			{
				ModProject modProject = await _service.CreateWorkingCopyAsync(selected.Folder, text);
				panel.Status.Text = "原件保持只读，已创建 " + modProject.RootPath + "。请通过打开工程继续编辑。";
			}
		});
		StudioPanel.Command(panel.Actions, "清空", () =>
		{
			roots.Clear();
			results = Array.Empty<ModProjectService.LocalMod>();
			Filter();
		});
		panel.Run("导出显示项", async () =>
		{
			ModProjectService.LocalMod[] array = list.Items.OfType<ModProjectService.LocalMod>().ToArray();
			if (array.Length == 0)
			{
				throw new InvalidOperationException("当前没有可导出的项目。");
			}
			string file = System.IO.Path.Combine(UserDataFile.StudioDirectory, "Reports", $"MOD-{DateTime.Now:yyyyMMdd-HHmmss-fff}.txt");
			string report = "选择 MOD 文件夹或其上级目录。只扫描清单和工程文件，跳过链接、缓存及备份。DLL 仅读取元数据。依赖提示限选定范围，不能判定实际加载顺序。\n\n" + string.Join("\n\n", array.Select((ModProjectService.LocalMod row) => row.Description));
			await Task.Run(() =>
			{
				ModProjectService.WriteOutput(file, report, ".txt");
			});
			panel.Status.Text = "报告含本机路径，已保存至 " + file;
		});
		Filter();
		await panel.ShowDialog(this);
		void Filter()
		{
			ModProjectService.LocalMod[] array = results.Where((ModProjectService.LocalMod row) => (warnings.IsChecked != true || row.Warnings.Count > 0) && (string.IsNullOrEmpty(query.Text) || row.Description.Contains(query.Text, StringComparison.OrdinalIgnoreCase))).ToArray();
			list.ItemsSource = array;
			list.SelectedIndex = ((array.Length == 0) ? (-1) : 0);
			panel.Status.Text = $"显示 {array.Length} / {results.Length} 个 MOD    ·    所选文件占用 {(double)results.Sum((ModProjectService.LocalMod x) => x.Bytes) / 1048576.0:F2} MiB    ·    {results.Sum((ModProjectService.LocalMod x) => x.Warnings.Count)} 项待核对";
		}
		async Task Scan(IEnumerable<string> paths)
		{
			string[] next = roots.Concat(paths).Distinct(StringComparer.OrdinalIgnoreCase).ToArray();
			if (next.Length == 0)
			{
				return;
			}
			CancellationTokenSource token = new CancellationTokenSource();
			try
			{
				scanning = token;
				panel.Actions.IsEnabled = true;
				foreach (Control child in panel.Actions.Children)
				{
					child.IsEnabled = child == cancel;
				}
				cancel.IsVisible = true;
				panel.Status.Text = "正在读取本机文件，未加载任何程序集…";
				try
				{
					results = await Task.Run(() => ModProjectService.Survey(next, token.Token));
					roots.UnionWith(next);
					Filter();
				}
				catch (OperationCanceledException)
				{
					panel.Status.Text = "已停止，保留上次结果。";
				}
				finally
				{
					scanning = null;
					foreach (Control child2 in panel.Actions.Children)
					{
						child2.IsEnabled = true;
					}
					cancel.IsVisible = false;
				}
			}
			finally
			{
				if (token != null)
				{
					((IDisposable)token).Dispose();
				}
			}
		}
	}
}
