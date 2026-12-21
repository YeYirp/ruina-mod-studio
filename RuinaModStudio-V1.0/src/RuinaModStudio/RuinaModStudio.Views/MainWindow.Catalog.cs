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
	private void SetCatalogPause(bool paused)
	{
		if (_resumeRead != null)
		{
			if (paused)
			{
				_resumeRead.Reset();
			}
			else
			{
				_resumeRead.Set();
			}
			CatalogPause.Content = (paused ? "继续读取" : "暂停读取");
			CatalogStatus.Text = (paused ? "读取将在当前条目结束后暂停，可以继续或停止。" : "正在从本地文件读取数据…");
		}
	}

	private void ConnectCatalog()
	{
		CatalogSearch.TextChanged += (object? _, TextChangedEventArgs _) =>
		{
			_filterTimer.Stop();
			_filterTimer.Start();
		};
		_filterTimer.Tick += (object? _, EventArgs _) =>
		{
			_filterTimer.Stop();
			FilterCatalog();
		};
		CatalogOrigin.SelectionChanged += (object? _, SelectionChangedEventArgs _) =>
		{
			FilterCatalog();
		};
		CatalogKind.SelectionChanged += (object? _, SelectionChangedEventArgs _) =>
		{
			FilterCatalog();
		};
		CatalogList.SelectionChanged += (object? _, SelectionChangedEventArgs _) =>
		{
			DisplayItem();
		};
		CatalogShowImage.Click += (object? _, RoutedEventArgs _) =>
		{
			ShowCatalogImage();
		};
		CatalogCopy.Click += async (object? _, RoutedEventArgs _) =>
		{
			await CopyCatalogValue();
		};
		CatalogUsage.Click += (object? _, RoutedEventArgs _) =>
		{
			ShowCatalogUsage();
		};
		CatalogPause.Click += (object? _, RoutedEventArgs _) =>
		{
			if (EnabledFeature("scanPause") && _resumeRead != null)
			{
				SetCatalogPause(_resumeRead.IsSet);
			}
		};
		CatalogCancel.Click += (object? _, RoutedEventArgs _) =>
		{
			_scan?.Cancel();
		};
		Closed += (object? _, EventArgs _) =>
		{
			ReleaseCatalog();
		};
		CatalogViewXml.IsCheckedChanged += (object? _, RoutedEventArgs _) =>
		{
			DisplayItem();
		};
	}

	private void ReleaseCatalog()
	{
		_scan?.Cancel();
		_filterTimer.Stop();
		_catalog = null;
		_indexCache = new CatalogCache();
		_sources.Clear();
		_fromGame = false;
		CatalogOrigin.ItemsSource = null;
		_catalogFolder = null;
		CatalogList.ItemsSource = null;
		CatalogSearch.Text = "";
		CatalogKind.ItemsSource = null;
		CatalogStatus.Text = "选择一个来源，读取已保存的数据。所有来源均为只读。";
		CatalogLocation.Text = "";
		CatalogIssues.Text = "";
		_filterTimer.Stop();
		DisplayItem();
	}

	private async void CatalogSource_Click(object? sender, RoutedEventArgs e)
	{
		if (!(sender is Button button) || _scan != null || !EnabledFeature("catalog"))
		{
			return;
		}
		try
		{
			bool game = false;
			string text;
			switch (button.Tag as string)
			{
			case "game":
				game = true;
				text = await Task.Run(() => GameCatalog.Locate(_settings.GameDirectory));
				if (text == null)
				{
					text = await PickFolderAsync("选择 Library Of Ruina 安装目录");
				}
				break;
			case "manual":
				text = await PickFolderAsync("选择包含 LibraryOfRuina_Data 的游戏根目录");
				game = true;
				break;
			case "project":
				text = _project?.RootPath;
				if (text == null)
				{
					SetStatus("请先打开项目。");
				}
				break;
			case "mod":
				text = await PickFolderAsync("只读查看 MOD 或工坊目录，选择含 StageModInfo.xml 的文件夹");
				break;
			default:
				text = _catalogFolder;
				game = _lastGame;
				break;
			}
			if (!string.IsNullOrEmpty(text))
			{
				await ReadCatalogAsync(text, game);
			}
		}
		catch (Exception ex)
		{
			SetStatus("无法读取数据来源。" + ex.Message);
		}
	}

	internal async Task ReadCatalogAsync(string path, bool game)
	{
		if (_scan != null || !EnabledFeature("catalog"))
		{
			return;
		}
		CancellationTokenSource cancel = new CancellationTokenSource();
		try
		{
			_scan = cancel;
			ManualResetEventSlim resume = new ManualResetEventSlim(initialState: true);
			try
			{
				_resumeRead = resume;
				CatalogPause.Content = "暂停读取";
				CatalogPause.IsVisible = EnabledFeature("scanPause");
				CatalogButtons.IsEnabled = false;
				CatalogCancel.IsVisible = true;
				CatalogStatus.Text = "正在从本地文件读取数据…";
				try
				{
					bool includeMedia = ActiveFeature("catalogMedia");
					CatalogCache cache = (ActiveFeature("indexCache") ? _indexCache : null);
					CatalogResult catalogResult = await Task.Run(() => (cache == null) ? ((!game) ? GameCatalog.FromMod(path, cancel.Token, null, resume) : GameCatalog.Read(path, cancel.Token, resume, includeMedia)) : cache.Load(path, game, cancel.Token, resume, includeMedia));
					cancel.Token.ThrowIfCancellationRequested();
					string selected = CatalogKind.SelectedItem as string;
					_catalogFolder = path;
					_lastGame = game;
					if (!EnabledFeature("multiSource") || CatalogCombine.IsChecked != true)
					{
						_sources.Clear();
					}
					string text;
					if (game)
					{
						text = "原版";
					}
					else
					{
						text = (string.Equals(_project?.RootPath, path, StringComparison.OrdinalIgnoreCase) ? "当前项目" : System.IO.Path.GetFileName(System.IO.Path.TrimEndingDirectorySeparator(path)));
					}
					HashSet<string> hashSet = (from k in _sources
						where !k.Key.Equals(path, StringComparison.OrdinalIgnoreCase)
						select k.Value.Title).ToHashSet();
					string text2 = text;
					int num = 2;
					while (hashSet.Contains(text2))
					{
						text2 = text + " " + num;
						num++;
					}
					_sources[path] = (game, text2, catalogResult);
					_fromGame = _sources.Values.Any(((bool Game, string Title, CatalogResult Result) x) => x.Game);
					_catalog = new CatalogResult(_sources.Values.SelectMany(((bool Game, string Title, CatalogResult Result) x) => x.Result.Items.Select((CatalogItem i) => i with
					{
						Origin = x.Title
					})).ToList(), _sources.Values.Sum(((bool Game, string Title, CatalogResult Result) x) => x.Result.Files), _sources.Values.SelectMany(((bool Game, string Title, CatalogResult Result) x) => x.Result.Issues).ToList());
					_updatingCatalog = true;
					CatalogOrigin.ItemsSource = _sources.Values.Select(((bool Game, string Title, CatalogResult Result) x) => x.Title).Prepend("全部来源").ToArray();
					CatalogOrigin.SelectedIndex = 0;
					if (_invitationDraft != null && _invitationTable.Key == "Stage")
					{
						RenderInvitation();
					}
					CatalogLocation.Text = $"已加载 {_sources.Count} 个来源   ·   最近读取 {text2}   ·   {cache?.Details}   ·   {path}";
					ToolTip.SetTip(CatalogLocation, string.Join(Environment.NewLine, _sources.Select((KeyValuePair<string, (bool Game, string Title, CatalogResult Result)> k) => k.Value.Title + "    " + k.Key)));
					CatalogIssues.Text = ((catalogResult.Issues.Count > 0) ? $"跳过 {catalogResult.Issues.Count} 个非 XML 或不可解析文件。{string.Join("、", catalogResult.Issues.Take(5))}" : "");
					RefreshCatalogKinds(selected);
					_updatingCatalog = false;
					CatalogRefresh.IsEnabled = true;
					FilterCatalog();
					if (game && _settings.GameDirectory != path)
					{
						_settings.GameDirectory = path;
						if (!Program.SafeMode)
						{
							_settingsService.Save(_settings);
						}
					}
				}
				catch (OperationCanceledException)
				{
					CatalogStatus.Text = "已停止索引。";
					SetStatus("已停止索引。");
					FilterCatalog();
				}
				catch (Exception ex2)
				{
					CatalogStatus.Text = "读取失败，已保留先前结果。";
					SetStatus(ex2.Message);
				}
				finally
				{
					_updatingCatalog = false;
					_resumeRead = null;
					CatalogPause.IsVisible = false;
					_scan = null;
					CatalogCancel.IsVisible = false;
					CatalogButtons.IsEnabled = true;
				}
			}
			finally
			{
				if (resume != null)
				{
					((IDisposable)resume).Dispose();
				}
			}
		}
		finally
		{
			if (cancel != null)
			{
				((IDisposable)cancel).Dispose();
			}
		}
	}

	private async void ManageIndex_Click(object? sender, RoutedEventArgs e)
	{
		if (!EnabledFeature("indexCache") || _scan != null)
		{
			return;
		}
		StudioPanel panel = new StudioPanel("本地索引缓存", "刷新会按内容复用 MOD 文档，原版按资源文件大小与修改时间检查。可将最近来源的文本和资源清单保存为一份离线副本，覆盖上次缓存。副本可能过时，原始图片、音频和程序集不写入缓存。", 680.0, 410.0);
		panel.Body.Children.Add(StudioPanel.Note(CatalogCache.Snapshot));
		string catalogFolder = _catalogFolder;
		if (catalogFolder != null && _sources.TryGetValue(catalogFolder, out var source))
		{
			panel.Run("保存最近来源", async () =>
			{
				await Task.Run(() =>
				{
					CatalogCache.Save(source.Game, source.Title, source.Result);
				});
				panel.Status.Text = "已保存离线副本。";
			});
		}
		panel.Run("读取离线副本", async () =>
		{
			(bool Game, string Title, CatalogResult Result) copy = await Task.Run(() => CatalogCache.Open(default));
			ReleaseCatalog();
			_sources[""] = copy;
			_fromGame = copy.Game;
			_catalog = new CatalogResult(copy.Result.Items.Select((CatalogItem i) => i with
			{
				Origin = copy.Title
			}).ToList(), copy.Result.Files, copy.Result.Issues);
			CatalogOrigin.ItemsSource = new string[2] { "全部来源", copy.Title };
			CatalogOrigin.SelectedIndex = 0;
			RefreshCatalogKinds(null);
			CatalogRefresh.IsEnabled = false;
			CatalogLocation.Text = copy.Title + " · 请重新读取来源以核对最新内容";
			FilterCatalog();
			panel.Actions.IsEnabled = true;
			panel.Close();
		});
		panel.Run("清除缓存", () =>
		{
			_indexCache = new CatalogCache();
			ModProjectService.RequireWritableDestination(CatalogCache.Snapshot);
			if (File.Exists(CatalogCache.Snapshot))
			{
				File.Delete(CatalogCache.Snapshot);
			}
			if (_sources.ContainsKey(""))
			{
				ReleaseCatalog();
			}
			panel.Status.Text = "已清除复用数据和离线副本。";
			return Task.CompletedTask;
		});
		await panel.ShowDialog(this);
	}

	private void FilterCatalog()
	{
		if (_catalog == null || _updatingCatalog)
		{
			return;
		}
		string term = CatalogSearch.Text?.Trim() ?? "";
		string kind = CatalogKind.SelectedItem as string;
		string origin = CatalogOrigin.SelectedItem as string;
		HashSet<string> visibleKinds = (from i in _catalog.Items.DistinctBy((CatalogItem i) => i.Kind).Where(CatalogVisible)
			select i.Kind).ToHashSet();
		List<CatalogItem> list = _catalog.Items.Where((CatalogItem x) =>
		{
			bool flag = ((origin == null || origin == "全部来源") ? true : false);
			bool flag2 = flag || x.Origin == origin;
			if (flag2)
			{
				bool flag3 = ((kind == null || kind == "全部类型") ? true : false);
				flag2 = flag3 || x.Kind == kind;
			}
			return flag2 && visibleKinds.Contains(x.Kind) && x.Matches(term);
		}).ToList();
		if (term.Length > 0)
		{
			list = list.OrderByDescending((CatalogItem x) => x.Id == term || x.Name == term).ToList();
		}
		CatalogList.ItemsSource = list;
		CatalogList.SelectedIndex = ((list.Count <= 0) ? (-1) : 0);
		CatalogStatus.Text = $"{list.Count:N0} 条匹配   /   共 {_catalog.Items.Count:N0} 条   ·   {_catalog.Files} 份表";
		DisplayItem();
	}

	private void DisplayItem()
	{
		CatalogItem catalogItem = CatalogList.SelectedItem as CatalogItem;
		RefreshInspector();
		ResetCatalogImage();
		CatalogShowImage.IsVisible = catalogItem?.Kind == "图像" && EnabledFeature("images");
		CatalogCopy.IsVisible = catalogItem != null && catalogItem.Kind != "备份表";
		CatalogCopy.Content = ((catalogItem?.Xml == "<Asset/>") ? "复制名称" : "复制编号");
		CatalogUsage.IsVisible = catalogItem != null && CatalogReferences.Key(catalogItem) != null && EnabledFeature("links");
		CatalogTitle.Text = catalogItem?.Name ?? ((_catalog == null) ? "选择数据来源" : "没有匹配项");
		CatalogMeta.Text = ((catalogItem == null) ? "" : $"{catalogItem.Kind}   ·   ID {catalogItem.Id}   ·   {catalogItem.Origin}   ·   {catalogItem.Source}");
		CatalogSummary.Text = catalogItem?.Summary ?? "";
		CatalogRaw.IsVisible = catalogItem != null && catalogItem.Xml != "<Asset/>" && EnabledFeature("xml") && CatalogViewXml.IsChecked == true;
		CatalogRaw.Text = (CatalogRaw.IsVisible ? catalogItem.Xml : "");
		CatalogDetail.Text = "";
		CatalogDraft.IsVisible = catalogItem?.Kind == "战斗书页" && EnabledFeature("cards");
		CatalogDraft.IsEnabled = _project != null;
		if (catalogItem == null)
		{
			return;
		}
		bool flag;
		switch (catalogItem.Kind)
		{
		case "原版音频":
		case "原版贴图":
		case "原版精灵":
			flag = true;
			break;
		default:
			flag = false;
			break;
		}
		if (flag)
		{
			CatalogDetail.Text = "上方编号是该资源文件内的对象编号。复制名称可供核对，实际引用路径和显示效果需在游戏内确认。";
		}
		else
		{
			if (catalogItem.Xml == "<Asset/>" || catalogItem.Kind == "备份表")
			{
				return;
			}
			XElement xElement = XElement.Parse(catalogItem.Xml);
			IEnumerable<string> enumerable = from n in xElement.Elements()
				where !n.HasElements && n.Value.Length > 0 && n.Name != "Desc"
				select $"{n.Name}    {n.Value}";
			if (catalogItem.Kind == "战斗书页")
			{
				enumerable = from x in xElement.Descendants("Behaviour")
					select $"{DiceTypeName(((string?)x.Attribute("Detail")) ?? "")}    {(string?)x.Attribute("Min")} ~ {(string?)x.Attribute("Dice")}    {(string?)x.Attribute("Script")}";
			}
			else if (catalogItem.Kind == "接待")
			{
				enumerable = xElement.Elements("Wave").Select((XElement wave, int i) => $"第 {i + 1} 波    敌人 {string.Join("、", from x in wave.Elements("Unit")
					select x.Value)}");
			}
			else if (catalogItem.Kind == "核心书页")
			{
				enumerable = xElement.Element("EquipEffect")?.Elements().Select((XElement x) => $"{x.Name}    {x.Value}") ?? enumerable;
			}
			switch (catalogItem.Kind)
			{
			case "剧情对白":
			case "战斗台词":
			case "剧情演出":
				flag = true;
				break;
			default:
				flag = false;
				break;
			}
			if (!flag)
			{
				CatalogDetail.Text = string.Join(Environment.NewLine, enumerable.Take(60));
			}
		}
	}

	private async void CatalogDraft_Click(object? sender, RoutedEventArgs e)
	{
		if (_project == null || !EnabledFeature("cards"))
		{
			return;
		}
		object selectedItem = CatalogList.SelectedItem;
		if (!(selectedItem is CatalogItem { Kind: "战斗书页" } item) || !(await CanDiscardFormAsync("Card")))
		{
			return;
		}
		try
		{
			XElement row = XElement.Parse(item.Xml);
			XElement spec = row.Element("Spec");
			await ApplyFieldsAsync("Card", new Dictionary<string, string>
			{
				["Name"] = item.Name,
				["Id"] = "",
				["Cost"] = Attr("Cost"),
				["Range"] = Attr("Range"),
				["Affection"] = Attr("Affection"),
				["Rarity"] = Get("Rarity"),
				["Chapter"] = Get("Chapter"),
				["Priority"] = Get("Priority"),
				["OnlyPage"] = row.Elements("Option").Any((XElement x) => x.Value == "OnlyPage").ToString(),
				["ExhaustOnUse"] = row.Elements("Option").Any((XElement x) => x.Value == "ExhaustOnUse").ToString(),
				["DiceRows"] = DiceRowCodec.FromCard(row),
				["Script"] = Get("Script")
			});
			CardId.Focus();
			SetStatus("已填入基础字段与骰子。请填写新 ID，核对脚本依赖并自选插图。未写入工程。");
			string Attr(string field)
			{
				return ((string?)spec?.Attribute(field)) ?? "";
			}
			string Get(string field)
			{
				return row.Element(field)?.Value ?? "";
			}
		}
		catch (Exception ex)
		{
			await ShowErrorAsync("生成草稿失败", ex.Message);
		}
	}

	private bool CatalogVisible(CatalogItem item)
	{
		bool flag = EnabledFeature("catalog");
		if (flag)
		{
			bool flag2;
			switch (item.Kind)
			{
			case "脚本文件":
			case "程序集":
				flag2 = EnabledFeature("code");
				break;
			case "原版音频":
			case "原版贴图":
			case "原版精灵":
				flag2 = EnabledFeature("catalogMedia");
				break;
			case "备份表":
				flag2 = EnabledFeature("catalogArchive");
				break;
			default:
				flag2 = true;
				break;
			}
			flag = flag2;
		}
		return flag;
	}

	private void RefreshCatalogKinds(string? selected)
	{
		if (!(_catalog == null))
		{
			string[] array = (from i in _catalog.Items.DistinctBy((CatalogItem i) => i.Kind).Where(CatalogVisible)
				select i.Kind).Order().Prepend("全部类型").ToArray();
			CatalogKind.ItemsSource = array;
			CatalogKind.SelectedIndex = Math.Max(0, Array.IndexOf(array, selected));
		}
	}

	private void ResetCatalogImage()
	{
		IImage? source = CatalogImage.Source;
		CatalogImage.Source = null;
		CatalogImage.IsVisible = false;
		(source as IDisposable)?.Dispose();
	}

	private async void ShowCatalogImage()
	{
		object selectedItem = CatalogList.SelectedItem;
		CatalogItem item = selectedItem as CatalogItem;
		if ((object)item == null || !(item.Kind == "图像") || !CatalogVisible(item) || !EnabledFeature("images"))
		{
			return;
		}
		try
		{
			ResetCatalogImage();
			string key = _sources.Single((KeyValuePair<string, (bool Game, string Title, CatalogResult Result)> p) => p.Value.Title == item.Origin && !p.Value.Game).Key;
			if (string.IsNullOrEmpty(key))
			{
				SetStatus("离线副本只含清单，预览图片请重新读取来源。");
				return;
			}
			ModProject project = new ModProject
			{
				RootPath = key
			};
			string path = ModProjectService.ProjectPath(project, item.Source);
			bool cache = ActiveFeature("thumbnailCache");
			byte[] buffer = await Task.Run(() => PortableStorage.Thumbnail(path, cache));
			if (!ReferenceEquals(CatalogList.SelectedItem, item) || !CatalogVisible(item) || !EnabledFeature("images"))
			{
				return;
			}
			ResetCatalogImage();
			using MemoryStream stream = new MemoryStream(buffer, writable: false);
			CatalogImage.Source = new Bitmap(stream);
			CatalogImage.IsVisible = true;
		}
		catch (Exception ex)
		{
			SetStatus("无法预览图片。" + ex.Message);
		}
	}

	private async Task CopyCatalogValue()
	{
		if (!(CatalogList.SelectedItem is CatalogItem catalogItem) || !CatalogVisible(catalogItem) || catalogItem.Kind == "备份表" || Clipboard == null)
		{
			return;
		}
		try
		{
			string value = ((catalogItem.Xml == "<Asset/>") ? catalogItem.Name : catalogItem.Id);
			await Clipboard.SetValueAsync(DataFormat.Text, value);
			SetStatus("已复制 " + value + "。引用时请核对来源。");
		}
		catch (Exception ex)
		{
			SetStatus("复制失败。" + ex.Message);
		}
	}

	private async void ShowCatalogUsage()
	{
		if (!EnabledFeature("links") || _catalog == null)
		{
			return;
		}
		object selectedItem = CatalogList.SelectedItem;
		CatalogItem item = selectedItem as CatalogItem;
		if ((object)item == null || !CatalogVisible(item))
		{
			return;
		}
		List<CatalogItem> list = _catalog.Items;
		try
		{
			List<CatalogItem> list2 = await Task.Run(() => CatalogReferences.Find(list, item));
			StudioPanel dialog;
			ListBox rows;
			if (_catalog?.Items == list && ReferenceEquals(CatalogList.SelectedItem, item) && EnabledFeature("links") && CatalogVisible(item))
			{
				dialog = new StudioPanel("查找引用", $"{item.Origin}   ·   {item.Kind}   {item.Id}   {item.Name}");
				dialog.Body.Children.Add(StudioPanel.Note("检索当前来源内可识别的显式编号引用。外部包、手写脚本与运行时生成的关系未计入。"));
				rows = new ListBox
				{
					ItemsSource = list2,
					Height = 300.0
				};
				dialog.Body.Children.Add(rows);
				if (list2.Count == 0)
				{
					dialog.Status.Text = "未检出已知引用。仅凭这一结果无法判断该项是否被使用。";
				}
				rows.DoubleTapped += (object? _, TappedEventArgs _) =>
				{
					Open();
				};
				StudioPanel.Command(dialog.Actions, "查看选中项", Open, primary: true).IsEnabled = list2.Count > 0;
				StudioPanel.Command(dialog.Actions, "关闭", dialog.Close);
				CatalogItem catalogItem = await dialog.ShowDialog<CatalogItem>(this);
				if ((object)catalogItem != null && _catalog?.Items == list && CatalogVisible(catalogItem))
				{
					CatalogSearch.Text = "";
					CatalogKind.SelectedIndex = 0;
					CatalogOrigin.SelectedItem = item.Origin;
					_filterTimer.Stop();
					FilterCatalog();
					CatalogList.SelectedItem = catalogItem;
					CatalogList.ScrollIntoView(catalogItem);
				}
			}
			void Open()
			{
				if (rows.SelectedItem is CatalogItem dialogResult)
				{
					dialog.Close(dialogResult);
				}
			}
		}
		catch (Exception ex)
		{
			SetStatus("无法检索引用。" + ex.Message);
		}
	}
}
