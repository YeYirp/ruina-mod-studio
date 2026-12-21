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
	private async void AssetDesk_Click(object? sender, RoutedEventArgs e)
	{
		ModProject project = _project;
		if (project == null)
		{
			SetStatus("请先打开工程。");
			return;
		}
		bool shelf = EnabledFeature("assetShelf");
		bool link = EnabledFeature("assetRelink");
		StudioPanel panel = new StudioPanel("素材管理", "按 Ctrl 多选。可查书页插图、动作音效、剧情资源、图片方案和动作序列。脚本、插件和其他工程可能另有引用。", 970.0, 780.0);
		TextBox search = new TextBox
		{
			PlaceholderText = "文件名、路径或标签",
			Width = 220.0
		};
		ComboBox source = new ComboBox
		{
			ItemsSource = new string[3] { "工程与共享库", "当前工程", "共享库" },
			SelectedIndex = 0,
			IsVisible = shelf
		};
		ComboBox type = new ComboBox
		{
			ItemsSource = new string[3] { "全部类型", "图片", "音频" },
			SelectedIndex = 0
		};
		ComboBox state = new ComboBox
		{
			ItemsSource = new string[5] { "全部状态", "已收藏", "已引用", "未识别引用", "内容重复" },
			SelectedIndex = 0
		};
		WrapPanel item = new WrapPanel
		{
			ItemSpacing = 8.0,
			LineSpacing = 6.0,
			Children = 
			{
				(Control)search,
				(Control)source,
				(Control)type,
				(Control)state
			}
		};
		panel.Body.Children.Add(item);
		ListBox items = new ListBox
		{
			Height = 210.0,
			SelectionMode = SelectionMode.Multiple
		};
		Image thumb = new Image
		{
			Height = 140.0
		};
		TextBlock info = StudioPanel.Note("");
		StackPanel detail = new StackPanel
		{
			Spacing = 4.0,
			Children = 
			{
				(Control)thumb,
				(Control)info
			}
		};
		Grid item2 = new Grid
		{
			ColumnDefinitions = new ColumnDefinitions("*,230"),
			ColumnSpacing = 10.0,
			Children = 
			{
				(Control)items,
				(Control)detail
			}
		};
		Grid.SetColumn(detail, 1);
		panel.Body.Children.Add(item2);
		TextBox uses = new TextBox
		{
			IsReadOnly = true,
			AcceptsReturn = true,
			Height = 82.0,
			TextWrapping = TextWrapping.Wrap
		};
		panel.Body.Children.Add(uses);
		CheckBox star = new CheckBox
		{
			Content = "收藏"
		};
		TextBox tags = new TextBox
		{
			Width = 300.0,
			MaxLength = 150,
			PlaceholderText = "标签按文件内容共享"
		};
		WrapPanel item3 = new WrapPanel
		{
			ItemSpacing = 10.0,
			LineSpacing = 6.0,
			Children = 
			{
				(Control)star,
				(Control)tags
			}
		};
		panel.Body.Children.Add(item3);
		TextBox stem = new TextBox
		{
			Width = 200.0,
			PlaceholderText = "单选填新名，多选填前缀"
		};
		ComboBox target = new ComboBox
		{
			Width = 310.0,
			PlaceholderText = "替换为同目录的工程素材"
		};
		WrapPanel edit = new WrapPanel
		{
			ItemSpacing = 8.0,
			LineSpacing = 6.0,
			IsVisible = link,
			Children = 
			{
				(Control)stem,
				(Control)target
			}
		};
		panel.Body.Children.Add(edit);
		if (link)
		{
			edit.Children.Add(StudioPanel.Note("将右侧素材预览拖到此处可选作替换目标"));
			DraftDrag.Attach(panel.Body, (PointerPressedEventArgs e2) => (!DraftDrag.Over(detail, e2) || !(items.SelectedItem is StudioAsset { Shared: false })) ? ((int?)null) : new int?(0), (PointerEventArgs e2) => (!DraftDrag.Over(edit, e2)) ? ((int?)null) : new int?(1), (int _, int _) =>
			{
				target.SelectedItem = items.SelectedItem;
			}, (int? i) =>
			{
				edit.Opacity = ((i == 1) ? 0.6 : 1.0);
			});
		}
		TextBox compare = new TextBox
		{
			IsReadOnly = true,
			AcceptsReturn = true,
			Height = 95.0,
			IsVisible = false,
			TextWrapping = TextWrapping.Wrap
		};
		panel.Body.Children.Add(compare);
		ComboBox missing = new ComboBox
		{
			PlaceholderText = "待匹配的文件名",
			Width = 290.0
		};
		WrapPanel locate = new WrapPanel
		{
			ItemSpacing = 8.0,
			LineSpacing = 6.0,
			Children = 
			{
				(Control)missing,
				(Control)StudioPanel.Note("选中同类素材后预览补入副本，内置资源无需处理。")
			}
		};
		panel.Body.Children.Insert(panel.Body.Children.IndexOf(compare), locate);
		AssetReport report = new AssetReport(Array.Empty<StudioAsset>(), new List<string>(), Array.Empty<string>());
		AssetOperation pending = null;
		int generation = 0;
		missing.SelectionChanged += (object? _, SelectionChangedEventArgs _) =>
		{
			Reset();
		};
		items.SelectionChanged += (object? _, SelectionChangedEventArgs _) =>
		{
			Preview();
		};
		search.TextChanged += (object? _, TextChangedEventArgs _) =>
		{
			Filter();
		};
		ComboBox[] array = new ComboBox[3] { source, type, state };
		for (int num = 0; num < array.Length; num++)
		{
			array[num].SelectionChanged += (object? _, SelectionChangedEventArgs _) =>
			{
				Filter();
			};
		}
		stem.TextChanged += (object? _, TextChangedEventArgs _) =>
		{
			Reset();
		};
		target.SelectionChanged += (object? _, SelectionChangedEventArgs _) =>
		{
			Reset();
		};
		panel.Run("刷新", Reload);
		StudioPanel.Command(panel.Actions, "核对清单", () =>
		{
			Reset();
			compare.IsVisible = true;
			compare.Text = string.Join("\n", report.Issues.DefaultIfEmpty("当前识别范围内未发现缺失或歧义。"));
			compare.BringIntoView();
		});
		panel.Run("保存收藏和标签", async () =>
		{
			StudioAsset[] files = Pick();
			AssetTag tag = new AssetTag(star.IsChecked == true, tags.Text?.Trim() ?? "");
			if (files.Length == 0)
			{
				throw new InvalidDataException("请先选择素材。");
			}
			await Task.Run(() =>
			{
				foreach (StudioAsset item4 in files.DistinctBy((StudioAsset f) => f.Hash))
				{
					ModProjectService.TagAsset(item4, tag);
				}
			});
			await Reload();
		});
		if (shelf)
		{
			panel.Run("存入共享库", async () =>
			{
				StudioAsset[] files = Pick();
				if (files.Length != 1 || files[0].Shared)
				{
					throw new IOException("请选择单个工程素材。");
				}
				await Task.Run(() =>
				{
					ModProjectService.ShareAsset(project, files[0]);
				});
				await Reload();
				panel.Status.Text = "已按原相对路径存入便携共享库。";
			});
			panel.Run("从库导入", async () =>
			{
				StudioAsset[] files = Pick();
				await Task.Run(() =>
				{
					_service.TakeAssets(project, files);
				});
				Changed();
				await Reload();
				panel.Status.Text = $"已导入 {files.Length} 项，可整批撤销。";
			});
		}
		if (link)
		{
			panel.Run("预览补入副本", async () =>
			{
				Clean();
				Reset();
				object selectedItem = missing.SelectedItem;
				string match = selectedItem as string;
				if (match != null)
				{
					StudioAsset[] array2 = Pick();
					if (array2 != null && array2.Length == 1)
					{
						StudioAsset file = array2[0];
						pending = await Task.Run(() => _service.PlanRelocateAsset(project, file, match));
						compare.Text = string.Join("\n", pending.Preview);
						compare.IsVisible = true;
						panel.Status.Text = "请核对补入副本的位置，确认后再应用。";
						compare.BringIntoView();
						return;
					}
				}
				throw new IOException("请选择一个待匹配的文件名及一项同类素材。");
			}).Bind(Visual.IsVisibleProperty, locate.GetObservable(Visual.IsVisibleProperty));
			panel.Run("预览改名", () => Plan(replace: false));
			panel.Run("预览替换引用", () => Plan(replace: true));
			panel.Run("应用预览", async () =>
			{
				Clean();
				AssetOperation assetOperation = pending ?? throw new IOException("请先生成改名或替换预览。");
				Reset();
				await Task.Run(assetOperation.Commit);
				Changed();
				if (_story != null)
				{
					SetStory(_service.OpenStory(project, System.IO.Path.GetFileName(_story.TextPath)));
					StoryFilesRefresh();
				}
				await Reload();
				panel.Status.Text = "已提交，可整批撤销。请重新选择受影响的书页后再编辑。";
			}, primary: true);
		}
		panel.Closed += (object? _, EventArgs _) =>
		{
			generation++;
			ShowBitmap(thumb, null);
		};
		panel.Opened += async (object? _, EventArgs _) =>
		{
			StackPanel body = panel.Body;
			bool isEnabled = (panel.Actions.IsEnabled = false);
			body.IsEnabled = isEnabled;
			try
			{
				await Reload();
			}
			catch (Exception ex)
			{
				panel.Status.Text = ex.Message;
			}
			finally
			{
				StackPanel body2 = panel.Body;
				isEnabled = (panel.Actions.IsEnabled = true);
				body2.IsEnabled = isEnabled;
			}
		};
		await panel.ShowDialog(this);
		void Changed()
		{
			AfterDataChange();
			RefreshAssets();
		}
		void Clean()
		{
			if (HasFormDrafts || XmlDirty || CodeDirty)
			{
				throw new InvalidOperationException("请先保存或放弃未提交的草稿。");
			}
		}
		void Filter()
		{
			Reset();
			StudioAsset[] array2 = report.Files.Where((StudioAsset x) =>
			{
				bool flag = (source.SelectedIndex == 0 || x.Shared == (source.SelectedIndex == 2)) && (type.SelectedIndex == 0 || x.Audio == (type.SelectedIndex == 2));
				if (flag)
				{
					flag = state.SelectedIndex switch
					{
						1 => x.Tag.Star, 
						2 => x.Uses.Count > 0, 
						3 => !x.Shared && x.Uses.Count == 0, 
						4 => x.Duplicate, 
						_ => true, 
					};
				}
				return flag && x.ToString().Contains(search.Text?.Trim() ?? "", StringComparison.OrdinalIgnoreCase);
			}).ToArray();
			items.ItemsSource = array2;
			items.SelectedIndex = ((array2.Length == 0) ? (-1) : 0);
			Preview();
			panel.Status.Text = $"显示 {array2.Length} / {report.Files.Length} 项   ·   待核对 {report.Issues.Count} 处";
		}
		StudioAsset[] Pick()
		{
			return items.SelectedItems.Cast<StudioAsset>().ToArray();
		}
		async Task Plan(bool replace)
		{
			Clean();
			Reset();
			StudioAsset[] files = Pick();
			string name = stem.Text?.Trim() ?? "";
			StudioAsset to = (replace ? ((target.SelectedItem as StudioAsset) ?? throw new IOException("请选择替换目标。")) : null);
			pending = await Task.Run(() => _service.PlanAssetChange(project, files, name, to));
			compare.Text = string.Join("\n", pending.Preview);
			compare.IsVisible = true;
			compare.BringIntoView();
			panel.Status.Text = (replace ? "请核对引用变化。原文件将保留。" : "请核对文件改名和引用变化。未识别的引用需手动调整。");
		}
		void Preview()
		{
			Reset();
			generation++;
			StudioAsset[] array2 = Pick();
			StudioAsset studioAsset = array2.FirstOrDefault();
			ShowBitmap(thumb, null);
			tags.Text = studioAsset?.Tag.Tags ?? "";
			star.IsChecked = studioAsset?.Tag.Star ?? false;
			uses.Text = ((studioAsset == null) ? "选择素材查看引用位置。" : string.Join("\n", array2.SelectMany((StudioAsset f) => f.Uses).DefaultIfEmpty(studioAsset.Shared ? "共享文件不计工程引用。" : "未找到可识别的引用。")));
			info.Text = ((studioAsset == null) ? "" : $"已选 {array2.Length} 项   ·   {(double)array2.Sum((StudioAsset x) => x.Size) / 1024.0:N1} KiB\n{System.IO.Path.GetFileName(studioAsset.Relative)}");
			if (!(studioAsset == null) && studioAsset.Size <= 33554432)
			{
				if (!studioAsset.Audio)
				{
					try
					{
						using FileStream stream = File.OpenRead(ModProjectService.MediaPath(project, studioAsset));
						thumb.Source = Bitmap.DecodeToWidth(stream, 204);
						return;
					}
					catch (Exception)
					{
						info.Text += "\n无法预览图片。";
						return;
					}
				}
				if (EnabledFeature("audio") && studioAsset.Relative.EndsWith(".wav", StringComparison.OrdinalIgnoreCase))
				{
					_ = WavePreview(studioAsset, generation);
				}
			}
		}
		async Task Reload()
		{
			panel.Status.Text = "正在核对引用和文件内容…";
			report = await Task.Run(() => ModProjectService.BrowseAssets(project, shelf));
			locate.IsVisible = link && report.Missing.Length != 0;
			missing.ItemsSource = report.Missing;
			target.ItemsSource = report.Files.Where((StudioAsset f) => !f.Shared).ToArray();
			Filter();
		}
		void Reset()
		{
			pending = null;
			compare.IsVisible = false;
			compare.Text = "";
		}
		async Task WavePreview(StudioAsset asset, int ticket)
		{
			try
			{
				await Task.Delay(130);
				if (ticket == generation)
				{
					byte[] preview = await Task.Run(() => WaveClip.Open(ModProjectService.MediaPath(project, asset)).Waveform());
					if (ticket == generation)
					{
						ShowBitmap(thumb, preview);
					}
				}
			}
			catch (Exception)
			{
				if (ticket == generation)
				{
					info.Text += "\n无法读取波形。";
				}
			}
		}
	}

	private static Func<WaveOptions> WaveOptions(StudioPanel panel, bool show)
	{
		if (!show)
		{
			return () => new WaveOptions(0, 0, WaveFormat.Pcm16);
		}
		int[] rates = new int[8] { 0, 8000, 16000, 22050, 32000, 44100, 48000, 96000 };
		ComboBox rate = new ComboBox
		{
			ItemsSource = rates.Select((int r) => (r != 0) ? (r + " Hz") : "原采样率").ToArray(),
			SelectedIndex = 0
		};
		ComboBox channels = new ComboBox
		{
			ItemsSource = new string[3] { "原声道", "单声道", "双声道" },
			SelectedIndex = 0
		};
		ComboBox format = new ComboBox
		{
			ItemsSource = new string[3] { "PCM 16 位", "PCM 8 位", "μ 律 8 位" },
			SelectedIndex = 0
		};
		panel.Body.Children.Add(new WrapPanel
		{
			Children = 
			{
				(Control)rate,
				(Control)channels,
				(Control)format
			}
		});
		panel.Body.Children.Add(StudioPanel.Note("仍保存为 WAV。8 位和 μ 律有损，试听为编码前效果。用于游戏时建议先用 PCM 16 位验证。"));
		return () => new WaveOptions(rates[rate.SelectedIndex], channels.SelectedIndex, (WaveFormat)format.SelectedIndex);
	}

	private async void AudioBatch_Click(object? sender, RoutedEventArgs e)
	{
		ModProject project = _project;
		if (project == null)
		{
			SetStatus("请先打开工程。");
			return;
		}
		try
		{
			string[] array = await Task.Run(() => (from x in ModProjectService.TransferMedia(project)
				where x.EndsWith(".wav", StringComparison.OrdinalIgnoreCase)
				select x).ToArray());
			if (_project != project)
			{
				return;
			}
			if (array.Length == 0)
			{
				SetStatus("Resource 中没有 WAV 文件。");
				return;
			}
			StudioPanel panel = new StudioPanel("批量转换 WAV", "按住 Ctrl 或 Shift 多选。副本保存在各自原目录，同名或单项失败将取消整批保存。最多 100 项、32 MiB，可整批撤销。");
			ListBox list = new ListBox
			{
				Height = 140.0,
				ItemsSource = array,
				SelectionMode = SelectionMode.Multiple
			};
			panel.Body.Children.Add(list);
			Func<WaveOptions> options = WaveOptions(panel, show: true);
			WrapPanel wrapPanel = new WrapPanel();
			panel.Body.Children.Add(wrapPanel);
			NumericUpDown volume = Param(wrapPanel, "音量 %", 100m, 300m);
			NumericUpDown fadeIn = Param(wrapPanel, "淡入（毫秒）", 0m, 600000m);
			NumericUpDown fadeOut = Param(wrapPanel, "淡出（毫秒）", 0m, 600000m);
			TextBox suffix = panel.Field("副本后缀", "-转换");
			StudioPanel.Command(panel.Actions, "全选", list.SelectAll);
			panel.Run("保存副本", async () =>
			{
				string[] selected = list.SelectedItems.Cast<string>().ToArray();
				WaveOptions result = options();
				string name = suffix.Text ?? "";
				int gain = (int)(volume.Value ?? 100m);
				decimal start = fadeIn.Value.GetValueOrDefault();
				decimal end = fadeOut.Value.GetValueOrDefault();
				await Task.Run(() =>
				{
					_service.ConvertWaves(project, selected, name, result, gain, start, end);
				});
				UpdateHistory();
				InvalidateChecks();
				RefreshAssets();
				await RefreshStatsAsync();
				panel.Status.Text = $"已另存 {selected.Length} 份副本，原音频保持不变。";
			}, primary: true);
			await panel.ShowDialog(this);
		}
		catch (Exception ex)
		{
			await ShowErrorAsync("批量转换失败", ex.Message);
		}
	}
}
