using System;
using System.CodeDom.Compiler;
using System.Collections.Generic;
using System.ComponentModel;
using System.Diagnostics.CodeAnalysis;
using System.IO;
using System.Linq;
using System.Runtime.CompilerServices;
using System.Threading;
using System.Threading.Tasks;
using System.Xml;
using System.Xml.Linq;
using Avalonia;
using Avalonia.Controls;
using Avalonia.Controls.Primitives;
using Avalonia.Data;
using Avalonia.Input;
using Avalonia.Interactivity;
using Avalonia.Layout;
using Avalonia.Markup.Xaml;
using Avalonia.Markup.Xaml.MarkupExtensions;
using Avalonia.Markup.Xaml.MarkupExtensions.CompiledBindings;
using Avalonia.Markup.Xaml.Templates;
using Avalonia.Markup.Xaml.XamlIl.Runtime;
using Avalonia.Media;
using CompiledAvaloniaXaml;
using RuinaModStudio.Models;
using RuinaModStudio.Services;

namespace RuinaModStudio.Views;

public class QuickJumpWindow : Window
{
	[CompilerGenerated]
	private class ________________________________________________________0001_0001_0001_0001
	{
		public static object Build_1(IServiceProvider P_0)
		{
			XamlIlContext.Context<QuickJumpWindow> context = CreateContext(P_0);
			context.IntermediateRoot = new Grid();
			object obj = context.IntermediateRoot;
			((ISupportInitialize)obj).BeginInit();
			Grid grid = (Grid)obj;
			context.PushParent(grid);
			ColumnDefinitions columnDefinitions = new ColumnDefinitions();
			columnDefinitions.Capacity = 2;
			columnDefinitions.Add(new ColumnDefinition(new GridLength(90.0, GridUnitType.Pixel)));
			columnDefinitions.Add(new ColumnDefinition(new GridLength(1.0, GridUnitType.Star)));
			grid.ColumnDefinitions = columnDefinitions;
			grid.ColumnSpacing = 12.0;
			grid.Margin = new Thickness(2.0, 3.0, 2.0, 3.0);
			Controls children = grid.Children;
			TextBlock textBlock2;
			TextBlock textBlock = (textBlock2 = new TextBlock());
			((ISupportInitialize)textBlock).BeginInit();
			children.Add(textBlock);
			TextBlock textBlock4;
			TextBlock textBlock3 = (textBlock4 = textBlock2);
			context.PushParent(textBlock4);
			TextBlock textBlock5 = textBlock4;
			StyledProperty<string?> textProperty = TextBlock.TextProperty;
			CompiledBindingExtension compiledBindingExtension = new CompiledBindingExtension(new CompiledBindingPathBuilder().Property(XamlIlHelpers.____________________________________________________________0001_0001_0001_0001(), PropertyInfoAccessorFactory.CreateInpcPropertyAccessor, acceptsNull: false).Build());
			context.ProvideTargetProperty = TextBlock.TextProperty;
			CompiledBinding binding = compiledBindingExtension.ProvideValue(context);
			context.ProvideTargetProperty = null;
			textBlock5.Bind(textProperty, binding);
			textBlock5.Classes.Add("muted");
			textBlock5.FontSize = 12.0;
			textBlock5.VerticalAlignment = VerticalAlignment.Center;
			context.PopParent();
			((ISupportInitialize)textBlock3).EndInit();
			Controls children2 = grid.Children;
			StackPanel stackPanel2;
			StackPanel stackPanel = (stackPanel2 = new StackPanel());
			((ISupportInitialize)stackPanel).BeginInit();
			children2.Add(stackPanel);
			StackPanel stackPanel4;
			StackPanel stackPanel3 = (stackPanel4 = stackPanel2);
			context.PushParent(stackPanel4);
			Grid.SetColumn(stackPanel4, 1);
			stackPanel4.Spacing = 2.0;
			Controls children3 = stackPanel4.Children;
			TextBlock textBlock7;
			TextBlock textBlock6 = (textBlock7 = new TextBlock());
			((ISupportInitialize)textBlock6).BeginInit();
			children3.Add(textBlock6);
			TextBlock textBlock8 = (textBlock4 = textBlock7);
			context.PushParent(textBlock4);
			TextBlock textBlock9 = textBlock4;
			StyledProperty<string?> textProperty2 = TextBlock.TextProperty;
			CompiledBindingExtension compiledBindingExtension2 = new CompiledBindingExtension(new CompiledBindingPathBuilder().Property(XamlIlHelpers.____0001_0001_0001_0002(), PropertyInfoAccessorFactory.CreateInpcPropertyAccessor, acceptsNull: false).Build());
			context.ProvideTargetProperty = TextBlock.TextProperty;
			CompiledBinding binding2 = compiledBindingExtension2.ProvideValue(context);
			context.ProvideTargetProperty = null;
			textBlock9.Bind(textProperty2, binding2);
			textBlock9.FontWeight = FontWeight.DemiBold;
			textBlock9.TextTrimming = TextTrimming.CharacterEllipsis;
			context.PopParent();
			((ISupportInitialize)textBlock8).EndInit();
			Controls children4 = stackPanel4.Children;
			TextBlock textBlock11;
			TextBlock textBlock10 = (textBlock11 = new TextBlock());
			((ISupportInitialize)textBlock10).BeginInit();
			children4.Add(textBlock10);
			TextBlock textBlock12 = (textBlock4 = textBlock11);
			context.PushParent(textBlock4);
			TextBlock textBlock13 = textBlock4;
			StyledProperty<string?> textProperty3 = TextBlock.TextProperty;
			CompiledBindingExtension compiledBindingExtension3 = new CompiledBindingExtension(new CompiledBindingPathBuilder().Property(XamlIlHelpers.________0001_0001_0001_0002(), PropertyInfoAccessorFactory.CreateInpcPropertyAccessor, acceptsNull: false).Build());
			context.ProvideTargetProperty = TextBlock.TextProperty;
			CompiledBinding binding3 = compiledBindingExtension3.ProvideValue(context);
			context.ProvideTargetProperty = null;
			textBlock13.Bind(textProperty3, binding3);
			textBlock13.Classes.Add("muted");
			textBlock13.FontSize = 11.0;
			textBlock13.TextTrimming = TextTrimming.CharacterEllipsis;
			context.PopParent();
			((ISupportInitialize)textBlock12).EndInit();
			context.PopParent();
			((ISupportInitialize)stackPanel3).EndInit();
			context.PopParent();
			((ISupportInitialize)obj).EndInit();
			return obj;
		}

		public static XamlIlContext.Context<QuickJumpWindow> CreateContext(IServiceProvider P_0)
		{
			XamlIlContext.Context<QuickJumpWindow> context = new XamlIlContext.Context<QuickJumpWindow>(P_0, new object[1] { _0021AvaloniaResources.NamespaceInfo_003A_002FViews_002FQuickJumpWindow_002Eaxaml.Singleton }, "avares://RuinaModStudio/Views/QuickJumpWindow.axaml");
			if (P_0 != null)
			{
				object service = P_0.GetService(typeof(IRootObjectProvider));
				if (service != null)
				{
					service = ((IRootObjectProvider)service).RootObject;
					context.RootObject = (QuickJumpWindow)service;
				}
			}
			return context;
		}
	}

	private readonly List<QuickJumpEntry> _all = new List<QuickJumpEntry>();

	private readonly UserSettings _settings;

	private readonly bool _phonetic;

	private readonly CancellationTokenSource _closing = new CancellationTokenSource();

	private int _request;

	private string _notice = "";

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal TextBox QueryText;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal ComboBox Origin;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal ComboBox Scope;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Button Star;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Button ClearRecent;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal ListBox Results;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal TextBlock Hint;

	[CompilerGenerated]
	private static Action<object> _0021XamlIlPopulateOverride = null;

	internal bool Changed { get; private set; }

	private QuickJumpEntry? Selected => Results.SelectedItem as QuickJumpEntry;

	public QuickJumpWindow()
		: this(null)
	{
	}

	internal QuickJumpWindow(ModProject? project, List<string>? disabled = null, UserSettings? settings = null, IEnumerable<CatalogItem>? catalog = null, IEnumerable<QuickJumpEntry>? chapters = null)
	{
		QuickJumpWindow quickJumpWindow = this;
		InitializeComponent();
		_settings = settings ?? new UserSettings();
		_phonetic = On("phonetic");
		Star.IsVisible = On("jumpStars");
		ClearRecent.IsVisible = On("jumpHistory");
		List<string> list = new List<string> { "所有结果" };
		if (_phonetic)
		{
			QueryText.PlaceholderText = "名称、拼音或首字母、编号、效果、文件、命令和帮助";
		}
		if (Star.IsVisible)
		{
			list.Add("我的收藏");
		}
		if (ClearRecent.IsVisible)
		{
			list.Add("最近访问");
		}
		Scope.ItemsSource = list;
		Scope.SelectedIndex = 0;
		_all.AddRange(from x in Commands()
			where On(x.Target) && (x.Target != "batch" || On("batchSheet"))
			select x);
		_all.Add(new QuickJumpEntry("设置", "功能管理中心", "关闭、隐藏或临时开启工具", "features"));
		if (On("workspaces") || On("shortcuts"))
		{
			_all.Add(new QuickJumpEntry("设置", "布局与快捷键", "工作区、停靠、按键、重置", "layouts"));
		}
		if (On("help") && chapters != null)
		{
			_all.AddRange(chapters);
		}
		foreach (Feature item in FeatureCatalog.Items.Where((Feature x) => On(x.Id)))
		{
			_all.Add(new QuickJumpEntry("设置", item.Title, item.Description, "features", item.Title, null, "功能设置"));
		}
		if (On("catalog") && catalog != null)
		{
			foreach (CatalogItem item2 in catalog)
			{
				_all.Add(new QuickJumpEntry(item2.Kind, item2.Name, $"{item2.Origin} · {item2.Id} · {item2.Summary} · {item2.Source}", "catalog", item2.Id, null, "资料 · " + item2.Origin, item2.Xml)
				{
					Item = item2
				});
			}
		}
		UpdateSources();
		QueryText.TextChanged += async (object? _, TextChangedEventArgs _) =>
		{
			quickJumpWindow.Results.SelectedIndex = -1;
			int request = ++quickJumpWindow._request;
			await Task.Delay(125);
			if (request == quickJumpWindow._request)
			{
				quickJumpWindow.ApplyFilter();
			}
		};
		Scope.SelectionChanged += (object? _, SelectionChangedEventArgs _) =>
		{
			quickJumpWindow.ApplyFilter();
		};
		Origin.SelectionChanged += (object? _, SelectionChangedEventArgs _) =>
		{
			quickJumpWindow.ApplyFilter();
		};
		Star.Click += (object? _, RoutedEventArgs _) =>
		{
			if (!(quickJumpWindow.Selected == null))
			{
				List<string> jumpFavorites = quickJumpWindow._settings.JumpFavorites;
				if (!jumpFavorites.Remove(quickJumpWindow.Selected.Key))
				{
					if (jumpFavorites.Count >= 100)
					{
						quickJumpWindow.Hint.Text = "已收藏 100 项，请先取消一项。";
						return;
					}
					jumpFavorites.Insert(0, quickJumpWindow.Selected.Key);
				}
				quickJumpWindow.Changed = true;
				if (quickJumpWindow.Scope.SelectedItem as string == "我的收藏")
				{
					quickJumpWindow.ApplyFilter();
				}
				else
				{
					quickJumpWindow.UpdateStar();
				}
			}
		};
		ClearRecent.Click += (object? _, RoutedEventArgs _) =>
		{
			quickJumpWindow._settings.JumpRecent.Clear();
			quickJumpWindow.Changed = true;
			quickJumpWindow.ApplyFilter();
		};
		Results.AddHandler(InputElement.KeyDownEvent, Results_KeyDown, RoutingStrategies.Tunnel);
		Closed += (object? _, EventArgs _) =>
		{
			quickJumpWindow._closing.Cancel();
		};
		Opened += async (object? _, EventArgs _) =>
		{
			quickJumpWindow.QueryText.Focus();
			quickJumpWindow.ApplyFilter();
			if (project == null)
			{
				return;
			}
			try
			{
				List<QuickJumpEntry> collection = await Task.Run(() => ProjectEntries(project, On, quickJumpWindow._closing.Token));
				if (!quickJumpWindow._closing.IsCancellationRequested)
				{
					int num = quickJumpWindow._all.FindIndex((QuickJumpEntry e) => e.Origin == "功能设置" || e.Item != null);
					quickJumpWindow._all.InsertRange((num < 0) ? quickJumpWindow._all.Count : num, collection);
					quickJumpWindow.UpdateSources();
					quickJumpWindow.ApplyFilter();
				}
			}
			catch (OperationCanceledException)
			{
			}
			catch (Exception ex2)
			{
				quickJumpWindow._notice = "  ·  工程索引未完成，" + ex2.Message;
				quickJumpWindow.ApplyFilter();
			}
		};
		bool On(string feature)
		{
			if (FeatureCatalog.Enabled(disabled ?? new List<string>(), feature))
			{
				return FeatureCatalog.Prerequisites(feature).All((string id) => FeatureCatalog.Enabled(disabled ?? new List<string>(), id));
			}
			return false;
		}
	}

	private void UpdateSources()
	{
		string value = Origin.SelectedItem as string;
		string[] array = _all.Select((QuickJumpEntry x) => x.Origin).Distinct().Prepend("全部来源")
			.ToArray();
		Origin.ItemsSource = array;
		Origin.SelectedIndex = Math.Max(0, Array.IndexOf(array, value));
	}

	private static List<QuickJumpEntry> Commands()
	{
		return new List<QuickJumpEntry>
		{
			new QuickJumpEntry("功能", "总览", "项目总览", "dashboard"),
			new QuickJumpEntry("功能", "战斗书页编辑器", "card dice · 编辑战斗书页与骰子", "cards"),
			new QuickJumpEntry("功能", "核心书页 / 角色编辑器", "book keypage · 编辑核心书页、抗性与被动", "keypages"),
			new QuickJumpEntry("功能", "接待编辑器", "stage deck enemy · 接待、敌人、牌组、掉落、战斗台词与书页故事", "receptions"),
			new QuickJumpEntry("功能", "被动能力编辑器", "passive · 编辑被动效果", "passives"),
			new QuickJumpEntry("功能", "C# 效果工坊", "生成与编辑效果脚本", "code"),
			new QuickJumpEntry("功能", "XML 工作台", "直接编辑 XML", "xml"),
			new QuickJumpEntry("功能", "可视化效果", "组合规则和模拟被动", "rules"),
			new QuickJumpEntry("功能", "剧情编排", "编辑对白、背景、音乐和滤镜", "story"),
			new QuickJumpEntry("功能", "数据浏览器", "检索原版与本地 MOD", "catalog"),
			new QuickJumpEntry("功能", "资源管理", "浏览项目图片资源", "assets"),
			new QuickJumpEntry("功能", "项目检查", "运行静态检查", "check"),
			new QuickJumpEntry("功能", "批量编辑", "批量修改书页条目", "batch"),
			new QuickJumpEntry("功能", "引用追踪", "查看条目引用关系", "references"),
			new QuickJumpEntry("功能", "项目差异对比", "对比项目与备份 ZIP", "diff"),
			new QuickJumpEntry("功能", "封面与插图", "编辑封面与插图", "artwork"),
			new QuickJumpEntry("功能", "打包与发布", "备份与打包项目", "publish"),
			new QuickJumpEntry("功能", "我的模板库", "复用模板", "library"),
			new QuickJumpEntry("功能", "偏好设置", "主题与编辑器设置", "settings")
		};
	}

	internal static List<QuickJumpEntry> ProjectEntries(ModProject project, Func<string, bool> on, CancellationToken token)
	{
		List<QuickJumpEntry> list = new List<QuickJumpEntry>();
		ModProjectService modProjectService = new ModProjectService();
		try
		{
			foreach (KeyValuePair<RecordKey, (string, XElement)> row in modProjectService.ReadGraph(project).Rows)
			{
				var (key, tuple2) = row;
				token.ThrowIfCancellationRequested();
				InvitationTable invitationTable = InvitationTable.Tables.FirstOrDefault((InvitationTable t) => t.Key == key.Table);
				if (on((invitationTable == null) ? key.Kind : "receptions"))
				{
					string kind = key.Kind;
					string label;
					if (!string.IsNullOrWhiteSpace(tuple2.Item1))
					{
						(label, _) = tuple2;
					}
					else
					{
						label = key.Id;
					}
					list.Add(new QuickJumpEntry(kind, label, key.Id + " · " + project.Title, (invitationTable == null) ? "entry" : "receptions", key.Id, invitationTable?.Key, "当前工程", tuple2.Item2.ToString()));
				}
			}
		}
		catch (Exception ex) when ((ex is IOException || ex is InvalidDataException || ex is XmlException || ex is UnauthorizedAccessException) ? true : false)
		{
			foreach (CatalogItem item in GameCatalog.FromMod(project.RootPath, token).Items.Where((CatalogItem x) =>
			{
				string kind2 = x.Kind;
				return (kind2 == "战斗书页" || kind2 == "被动") ? true : false;
			}))
			{
				if (on(item.Kind))
				{
					list.Add(new QuickJumpEntry(item.Kind, item.Name, item.Id, "entry", item.Id, null, "当前工程", item.Xml));
				}
			}
		}
		foreach (string item2 in ModProjectService.EnumerateProjectFiles(project.RootPath))
		{
			token.ThrowIfCancellationRequested();
			string relativePath = Path.GetRelativePath(project.RootPath, item2);
			string text;
			if (relativePath.Replace('\\', '/').StartsWith("Resource/", StringComparison.OrdinalIgnoreCase))
			{
				text = "assets";
			}
			else
			{
				string text2 = Path.GetExtension(item2).ToLowerInvariant();
				string text3;
				if (text2 == ".xml")
				{
					text3 = "xml";
				}
				else
				{
					text3 = ((!(text2 == ".cs")) ? "" : "code");
				}
				text = text3;
			}
			string text4 = text;
			if (text4.Length > 0 && on(text4))
			{
				list.Add(new QuickJumpEntry((text4 == "assets") ? "资源" : "文件", Path.GetFileName(item2), relativePath, "openFile", relativePath, text4, "工程文件"));
			}
		}
		return list.Select((QuickJumpEntry x) => x with
		{
			Context = project.Id
		}).ToList();
	}

	private async void ApplyFilter()
	{
		if (_closing.IsCancellationRequested)
		{
			return;
		}
		int request = ++_request;
		Results.SelectedIndex = -1;
		string origin = Origin.SelectedItem as string;
		string text = Scope.SelectedItem as string;
		string[] terms = (QueryText.Text ?? "").Split(' ', StringSplitOptions.RemoveEmptyEntries);
		QuickJumpEntry[] data = _all.ToArray();
		string[] array;
		if (text == "我的收藏")
		{
			array = _settings.JumpFavorites.ToArray();
		}
		else
		{
			array = ((!(text == "最近访问")) ? null : _settings.JumpRecent.ToArray());
		}
		string[] keys = array;
		(int, List<QuickJumpEntry>) tuple = await Task.Run(() =>
		{
			List<(QuickJumpEntry, int)> list = new List<(QuickJumpEntry, int)>();
			QuickJumpEntry[] array2 = data;
			foreach (QuickJumpEntry quickJumpEntry in array2)
			{
				if (_closing.IsCancellationRequested || request != Volatile.Read(in _request))
				{
					break;
				}
				bool flag = ((origin == null || origin == "全部来源") ? true : false);
				if (flag || !(quickJumpEntry.Origin != origin))
				{
					int num = ((keys != null) ? Array.IndexOf(keys, quickJumpEntry.Key) : 0);
					if (num >= 0)
					{
						int num2 = quickJumpEntry.Score(terms, _phonetic);
						if (num2 >= 0)
						{
							list.Add((quickJumpEntry, num2 * 128 - num));
						}
					}
				}
			}
			return (Count: list.Count, Rows: list.OrderByDescending(((QuickJumpEntry Entry, int Score) x) => x.Score).Take(100).Select(((QuickJumpEntry Entry, int Score) x) => x.Entry)
				.ToList());
		});
		if (!_closing.IsCancellationRequested && request == _request)
		{
			Results.ItemsSource = tuple.Item2;
			Results.SelectedIndex = ((tuple.Item1 == 0) ? (-1) : 0);
			Hint.Text = $"{tuple.Item1:N0} 项{((tuple.Item1 > 100) ? "，显示前 100 项" : "")}  ·  Enter 打开  ·  Esc 关闭" + _notice;
			UpdateStar();
		}
	}

	private void UpdateStar()
	{
		Star.IsEnabled = Selected != null;
		Star.Content = ((Selected != null && _settings.JumpFavorites.Contains(Selected.Key)) ? "取消收藏" : "收藏");
	}

	private void Query_KeyDown(object? sender, KeyEventArgs e)
	{
		if (e.Key == Key.Return && (object)Selected != null)
		{
			e.Handled = true;
			Accept();
		}
		else if (e.Key == Key.Down)
		{
			e.Handled = true;
			Results.Focus();
		}
	}

	private void Results_KeyDown(object? sender, KeyEventArgs e)
	{
		if (e.Key == Key.Return)
		{
			e.Handled = true;
			Accept();
		}
	}

	private void Results_DoubleTapped(object? sender, TappedEventArgs e)
	{
		if (e.Source is Control control && control.DataContext is QuickJumpEntry)
		{
			Accept();
		}
	}

	private void Results_SelectionChanged(object? sender, SelectionChangedEventArgs e)
	{
		UpdateStar();
	}

	private void Accept()
	{
		QuickJumpEntry selected = Selected;
		if ((object)selected != null)
		{
			if (ClearRecent.IsVisible)
			{
				_settings.JumpRecent.Remove(selected.Key);
				_settings.JumpRecent.Insert(0, selected.Key);
				_settings.JumpRecent = _settings.JumpRecent.Take(30).ToList();
				Changed = true;
			}
			Close(selected);
		}
	}

	private void Close_Click(object? sender, RoutedEventArgs e)
	{
		Close();
	}

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	[ExcludeFromCodeCoverage]
	public void InitializeComponent(bool loadXaml = true)
	{
		if (loadXaml)
		{
			_0021XamlIlPopulateTrampoline(this);
		}
		INameScope nameScope = this.FindNameScope();
		QueryText = ((nameScope != null) ? nameScope.Find<TextBox>("QueryText") : null);
		Origin = ((nameScope != null) ? nameScope.Find<ComboBox>("Origin") : null);
		Scope = ((nameScope != null) ? nameScope.Find<ComboBox>("Scope") : null);
		Star = ((nameScope != null) ? nameScope.Find<Button>("Star") : null);
		ClearRecent = ((nameScope != null) ? nameScope.Find<Button>("ClearRecent") : null);
		Results = ((nameScope != null) ? nameScope.Find<ListBox>("Results") : null);
		Hint = ((nameScope != null) ? nameScope.Find<TextBlock>("Hint") : null);
	}

	[CompilerGenerated]
	private unsafe static void _0021XamlIlPopulate(IServiceProvider P_0, QuickJumpWindow P_1)
	{
		XamlIlContext.Context<QuickJumpWindow> context = new XamlIlContext.Context<QuickJumpWindow>(P_0, new object[1] { _0021AvaloniaResources.NamespaceInfo_003A_002FViews_002FQuickJumpWindow_002Eaxaml.Singleton }, "avares://RuinaModStudio/Views/QuickJumpWindow.axaml")
		{
			RootObject = P_1,
			IntermediateRoot = P_1
		};
		((ISupportInitialize)P_1).BeginInit();
		context.PushParent(P_1);
		P_1.Title = "全局跳转";
		P_1.Width = 740.0;
		P_1.Height = 545.0;
		P_1.MinWidth = 480.0;
		P_1.MinHeight = 320.0;
		StyledProperty<IBrush?> backgroundProperty = TemplatedControl.BackgroundProperty;
		DynamicResourceExtension dynamicResourceExtension = new DynamicResourceExtension("AppBackgroundBrush");
		context.ProvideTargetProperty = TemplatedControl.BackgroundProperty;
		BindingBase binding = dynamicResourceExtension.ProvideValue(context);
		context.ProvideTargetProperty = null;
		P_1.Bind(backgroundProperty, binding);
		P_1.WindowStartupLocation = WindowStartupLocation.CenterOwner;
		Grid grid2;
		Grid grid = (grid2 = new Grid());
		((ISupportInitialize)grid).BeginInit();
		P_1.Content = grid;
		Grid grid4;
		Grid grid3 = (grid4 = grid2);
		context.PushParent(grid4);
		grid4.Margin = new Thickness(18.0, 18.0, 18.0, 18.0);
		RowDefinitions rowDefinitions = new RowDefinitions();
		rowDefinitions.Capacity = 5;
		rowDefinitions.Add(new RowDefinition(new GridLength(0.0, GridUnitType.Auto)));
		rowDefinitions.Add(new RowDefinition(new GridLength(0.0, GridUnitType.Auto)));
		rowDefinitions.Add(new RowDefinition(new GridLength(0.0, GridUnitType.Auto)));
		rowDefinitions.Add(new RowDefinition(new GridLength(1.0, GridUnitType.Star)));
		rowDefinitions.Add(new RowDefinition(new GridLength(0.0, GridUnitType.Auto)));
		grid4.RowDefinitions = rowDefinitions;
		grid4.RowSpacing = 10.0;
		Controls children = grid4.Children;
		TextBlock textBlock2;
		TextBlock textBlock = (textBlock2 = new TextBlock());
		((ISupportInitialize)textBlock).BeginInit();
		children.Add(textBlock);
		textBlock2.Text = "全局跳转";
		textBlock2.FontSize = 18.0;
		textBlock2.FontWeight = FontWeight.DemiBold;
		((ISupportInitialize)textBlock2).EndInit();
		Controls children2 = grid4.Children;
		TextBox textBox2;
		TextBox textBox = (textBox2 = new TextBox());
		((ISupportInitialize)textBox).BeginInit();
		children2.Add(textBox);
		textBox2.Name = "QueryText";
		object element = textBox2;
		context.AvaloniaNameScope.Register("QueryText", element);
		Grid.SetRow(textBox2, 1);
		textBox2.PlaceholderText = "名称、编号、效果、文件、命令或帮助，空格分隔多个条件";
		textBox2.AddHandler(InputElement.KeyDownEvent, context.RootObject.Query_KeyDown);
		((ISupportInitialize)textBox2).EndInit();
		Controls children3 = grid4.Children;
		WrapPanel wrapPanel2;
		WrapPanel wrapPanel = (wrapPanel2 = new WrapPanel());
		((ISupportInitialize)wrapPanel).BeginInit();
		children3.Add(wrapPanel);
		Grid.SetRow(wrapPanel2, 2);
		Controls children4 = wrapPanel2.Children;
		ComboBox comboBox2;
		ComboBox comboBox = (comboBox2 = new ComboBox());
		((ISupportInitialize)comboBox).BeginInit();
		children4.Add(comboBox);
		comboBox2.Name = "Origin";
		element = comboBox2;
		context.AvaloniaNameScope.Register("Origin", element);
		comboBox2.Width = 168.0;
		comboBox2.Margin = new Thickness(0.0, 0.0, 8.0, 5.0);
		((ISupportInitialize)comboBox2).EndInit();
		Controls children5 = wrapPanel2.Children;
		ComboBox comboBox4;
		ComboBox comboBox3 = (comboBox4 = new ComboBox());
		((ISupportInitialize)comboBox3).BeginInit();
		children5.Add(comboBox3);
		comboBox4.Name = "Scope";
		element = comboBox4;
		context.AvaloniaNameScope.Register("Scope", element);
		comboBox4.Width = 132.0;
		comboBox4.Margin = new Thickness(0.0, 0.0, 8.0, 5.0);
		((ISupportInitialize)comboBox4).EndInit();
		Controls children6 = wrapPanel2.Children;
		Button button2;
		Button button = (button2 = new Button());
		((ISupportInitialize)button).BeginInit();
		children6.Add(button);
		button2.Name = "Star";
		element = button2;
		context.AvaloniaNameScope.Register("Star", element);
		button2.Content = "收藏";
		button2.Margin = new Thickness(0.0, 0.0, 8.0, 5.0);
		((ISupportInitialize)button2).EndInit();
		Controls children7 = wrapPanel2.Children;
		Button button4;
		Button button3 = (button4 = new Button());
		((ISupportInitialize)button3).BeginInit();
		children7.Add(button3);
		button4.Name = "ClearRecent";
		element = button4;
		context.AvaloniaNameScope.Register("ClearRecent", element);
		button4.Content = "清空历史";
		button4.Margin = new Thickness(0.0, 0.0, 8.0, 5.0);
		((ISupportInitialize)button4).EndInit();
		((ISupportInitialize)wrapPanel2).EndInit();
		Controls children8 = grid4.Children;
		ListBox listBox2;
		ListBox listBox = (listBox2 = new ListBox());
		((ISupportInitialize)listBox).BeginInit();
		children8.Add(listBox);
		ListBox listBox4;
		ListBox listBox3 = (listBox4 = listBox2);
		context.PushParent(listBox4);
		listBox4.Name = "Results";
		element = listBox4;
		context.AvaloniaNameScope.Register("Results", element);
		Grid.SetRow(listBox4, 3);
		StyledProperty<IBrush?> backgroundProperty2 = TemplatedControl.BackgroundProperty;
		DynamicResourceExtension dynamicResourceExtension2 = new DynamicResourceExtension("PanelBrush");
		context.ProvideTargetProperty = TemplatedControl.BackgroundProperty;
		BindingBase binding2 = dynamicResourceExtension2.ProvideValue(context);
		context.ProvideTargetProperty = null;
		listBox4.Bind(backgroundProperty2, binding2);
		StyledProperty<IBrush?> borderBrushProperty = TemplatedControl.BorderBrushProperty;
		DynamicResourceExtension dynamicResourceExtension3 = new DynamicResourceExtension("PanelBorderBrush");
		context.ProvideTargetProperty = TemplatedControl.BorderBrushProperty;
		BindingBase binding3 = dynamicResourceExtension3.ProvideValue(context);
		context.ProvideTargetProperty = null;
		listBox4.Bind(borderBrushProperty, binding3);
		listBox4.BorderThickness = new Thickness(1.0, 1.0, 1.0, 1.0);
		listBox4.CornerRadius = new CornerRadius(10.0, 10.0, 10.0, 10.0);
		ScrollViewer.SetHorizontalScrollBarVisibility(listBox4, ScrollBarVisibility.Disabled);
		listBox4.AddHandler(InputElement.DoubleTappedEvent, context.RootObject.Results_DoubleTapped);
		listBox4.AddHandler(SelectingItemsControl.SelectionChangedEvent, context.RootObject.Results_SelectionChanged);
		DataTemplate dataTemplate;
		DataTemplate itemTemplate = (dataTemplate = new DataTemplate());
		context.PushParent(dataTemplate);
		dataTemplate.DataType = typeof(QuickJumpEntry);
		dataTemplate.Content = XamlIlRuntimeHelpers.DeferredTransformationFactoryV3<Control>((nint)(delegate*<IServiceProvider, object>)(&________________________________________________________0001_0001_0001_0001.Build_1), context);
		context.PopParent();
		listBox4.ItemTemplate = itemTemplate;
		context.PopParent();
		((ISupportInitialize)listBox3).EndInit();
		Controls children9 = grid4.Children;
		Grid grid6;
		Grid grid5 = (grid6 = new Grid());
		((ISupportInitialize)grid5).BeginInit();
		children9.Add(grid5);
		Grid.SetRow(grid6, 4);
		ColumnDefinitions columnDefinitions = new ColumnDefinitions();
		columnDefinitions.Capacity = 2;
		columnDefinitions.Add(new ColumnDefinition(new GridLength(1.0, GridUnitType.Star)));
		columnDefinitions.Add(new ColumnDefinition(new GridLength(0.0, GridUnitType.Auto)));
		grid6.ColumnDefinitions = columnDefinitions;
		grid6.ColumnSpacing = 10.0;
		Controls children10 = grid6.Children;
		TextBlock textBlock4;
		TextBlock textBlock3 = (textBlock4 = new TextBlock());
		((ISupportInitialize)textBlock3).BeginInit();
		children10.Add(textBlock3);
		textBlock4.Classes.Add("muted");
		textBlock4.VerticalAlignment = VerticalAlignment.Center;
		textBlock4.Name = "Hint";
		element = textBlock4;
		context.AvaloniaNameScope.Register("Hint", element);
		textBlock4.TextTrimming = TextTrimming.CharacterEllipsis;
		textBlock4.Text = "正在读取已保存的条目…";
		((ISupportInitialize)textBlock4).EndInit();
		Controls children11 = grid6.Children;
		Button button6;
		Button button5 = (button6 = new Button());
		((ISupportInitialize)button5).BeginInit();
		children11.Add(button5);
		Grid.SetColumn(button6, 1);
		button6.Content = "关闭";
		button6.IsCancel = true;
		button6.AddHandler((RoutedEvent)Button.ClickEvent, (Delegate)new EventHandler<RoutedEventArgs>(context.RootObject.Close_Click), RoutingStrategies.Direct | RoutingStrategies.Bubble, false);
		((ISupportInitialize)button6).EndInit();
		((ISupportInitialize)grid6).EndInit();
		context.PopParent();
		((ISupportInitialize)grid3).EndInit();
		context.PopParent();
		((ISupportInitialize)P_1).EndInit();
		if (P_1 is StyledElement styled)
		{
			NameScope.SetNameScope(styled, context.AvaloniaNameScope);
		}
		context.AvaloniaNameScope.Complete();
	}

	[CompilerGenerated]
	private static void _0021XamlIlPopulateTrampoline(QuickJumpWindow P_0)
	{
		if (_0021XamlIlPopulateOverride != null)
		{
			_0021XamlIlPopulateOverride(P_0);
		}
		else
		{
			_0021XamlIlPopulate(XamlIlRuntimeHelpers.CreateRootServiceProviderV3(null), P_0);
		}
	}
}
