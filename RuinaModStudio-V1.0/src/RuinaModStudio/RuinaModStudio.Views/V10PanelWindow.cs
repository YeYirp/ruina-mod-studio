using System;
using System.CodeDom.Compiler;
using System.Collections.Generic;
using System.ComponentModel;
using System.Diagnostics.CodeAnalysis;
using System.IO;
using System.Linq;
using System.Runtime.CompilerServices;
using System.Threading.Tasks;
using Avalonia;
using Avalonia.Controls;
using Avalonia.Controls.Primitives;
using Avalonia.Data;
using Avalonia.Interactivity;
using Avalonia.Layout;
using Avalonia.Markup.Xaml;
using Avalonia.Markup.Xaml.MarkupExtensions;
using Avalonia.Markup.Xaml.MarkupExtensions.CompiledBindings;
using Avalonia.Markup.Xaml.Templates;
using Avalonia.Markup.Xaml.XamlIl.Runtime;
using Avalonia.Media;
using Avalonia.Media.Imaging;
using Avalonia.Platform.Storage;
using Avalonia.Styling;
using CompiledAvaloniaXaml;
using RuinaModStudio.Models;
using RuinaModStudio.Services;
using SkiaSharp;

namespace RuinaModStudio.Views;

public class V10PanelWindow : Window
{
	[CompilerGenerated]
	private class _________0001_0001_0001_0002
	{
		public static object Build_1(IServiceProvider P_0)
		{
			XamlIlContext.Context<V10PanelWindow> context = CreateContext(P_0);
			context.IntermediateRoot = new Grid();
			object obj = context.IntermediateRoot;
			((ISupportInitialize)obj).BeginInit();
			Grid grid = (Grid)obj;
			context.PushParent(grid);
			ColumnDefinitions columnDefinitions = new ColumnDefinitions();
			columnDefinitions.Capacity = 7;
			columnDefinitions.Add(new ColumnDefinition(new GridLength(32.0, GridUnitType.Pixel)));
			columnDefinitions.Add(new ColumnDefinition(new GridLength(100.0, GridUnitType.Pixel)));
			columnDefinitions.Add(new ColumnDefinition(new GridLength(82.0, GridUnitType.Pixel)));
			columnDefinitions.Add(new ColumnDefinition(new GridLength(1.0, GridUnitType.Star)));
			columnDefinitions.Add(new ColumnDefinition(new GridLength(100.0, GridUnitType.Pixel)));
			columnDefinitions.Add(new ColumnDefinition(new GridLength(80.0, GridUnitType.Pixel)));
			columnDefinitions.Add(new ColumnDefinition(new GridLength(110.0, GridUnitType.Pixel)));
			grid.ColumnDefinitions = columnDefinitions;
			grid.ColumnSpacing = 5.0;
			Controls children = grid.Children;
			CheckBox checkBox2;
			CheckBox checkBox = (checkBox2 = new CheckBox());
			((ISupportInitialize)checkBox).BeginInit();
			children.Add(checkBox);
			CheckBox checkBox4;
			CheckBox checkBox3 = (checkBox4 = checkBox2);
			context.PushParent(checkBox4);
			StyledProperty<bool?> isCheckedProperty = ToggleButton.IsCheckedProperty;
			CompiledBindingExtension compiledBindingExtension = new CompiledBindingExtension(new CompiledBindingPathBuilder().Property(XamlIlHelpers._____________0001_0001_0001_0002(), PropertyInfoAccessorFactory.CreateInpcPropertyAccessor, acceptsNull: false).Build())
			{
				Mode = BindingMode.TwoWay
			};
			context.ProvideTargetProperty = ToggleButton.IsCheckedProperty;
			CompiledBinding binding = compiledBindingExtension.ProvideValue(context);
			context.ProvideTargetProperty = null;
			checkBox4.Bind(isCheckedProperty, binding);
			checkBox4.Width = 28.0;
			checkBox4.MinHeight = 28.0;
			checkBox4.Padding = new Thickness(0.0, 0.0, 0.0, 0.0);
			checkBox4.VerticalAlignment = VerticalAlignment.Center;
			context.PopParent();
			((ISupportInitialize)checkBox3).EndInit();
			Controls children2 = grid.Children;
			TextBlock textBlock2;
			TextBlock textBlock = (textBlock2 = new TextBlock());
			((ISupportInitialize)textBlock).BeginInit();
			children2.Add(textBlock);
			TextBlock textBlock4;
			TextBlock textBlock3 = (textBlock4 = textBlock2);
			context.PushParent(textBlock4);
			TextBlock textBlock5 = textBlock4;
			Grid.SetColumn(textBlock5, 1);
			StyledProperty<string?> textProperty = TextBlock.TextProperty;
			CompiledBindingExtension compiledBindingExtension2 = new CompiledBindingExtension(new CompiledBindingPathBuilder().Property(XamlIlHelpers.________________0001_0001_0001_0002(), PropertyInfoAccessorFactory.CreateInpcPropertyAccessor, acceptsNull: false).Build());
			context.ProvideTargetProperty = TextBlock.TextProperty;
			CompiledBinding binding2 = compiledBindingExtension2.ProvideValue(context);
			context.ProvideTargetProperty = null;
			textBlock5.Bind(textProperty, binding2);
			textBlock5.FontSize = 12.0;
			textBlock5.VerticalAlignment = VerticalAlignment.Center;
			context.PopParent();
			((ISupportInitialize)textBlock3).EndInit();
			Controls children3 = grid.Children;
			TextBlock textBlock7;
			TextBlock textBlock6 = (textBlock7 = new TextBlock());
			((ISupportInitialize)textBlock6).BeginInit();
			children3.Add(textBlock6);
			TextBlock textBlock8 = (textBlock4 = textBlock7);
			context.PushParent(textBlock4);
			TextBlock textBlock9 = textBlock4;
			Grid.SetColumn(textBlock9, 2);
			StyledProperty<string?> textProperty2 = TextBlock.TextProperty;
			CompiledBindingExtension compiledBindingExtension3 = new CompiledBindingExtension(new CompiledBindingPathBuilder().Property(XamlIlHelpers.___________________0001_0001_0001_0002(), PropertyInfoAccessorFactory.CreateInpcPropertyAccessor, acceptsNull: false).Build());
			context.ProvideTargetProperty = TextBlock.TextProperty;
			CompiledBinding binding3 = compiledBindingExtension3.ProvideValue(context);
			context.ProvideTargetProperty = null;
			textBlock9.Bind(textProperty2, binding3);
			textBlock9.FontSize = 12.0;
			textBlock9.VerticalAlignment = VerticalAlignment.Center;
			textBlock9.TextTrimming = TextTrimming.CharacterEllipsis;
			context.PopParent();
			((ISupportInitialize)textBlock8).EndInit();
			Controls children4 = grid.Children;
			TextBlock textBlock11;
			TextBlock textBlock10 = (textBlock11 = new TextBlock());
			((ISupportInitialize)textBlock10).BeginInit();
			children4.Add(textBlock10);
			TextBlock textBlock12 = (textBlock4 = textBlock11);
			context.PushParent(textBlock4);
			TextBlock textBlock13 = textBlock4;
			Grid.SetColumn(textBlock13, 3);
			StyledProperty<string?> textProperty3 = TextBlock.TextProperty;
			CompiledBindingExtension compiledBindingExtension4 = new CompiledBindingExtension(new CompiledBindingPathBuilder().Property(XamlIlHelpers.______________________0001_0001_0001_0002(), PropertyInfoAccessorFactory.CreateInpcPropertyAccessor, acceptsNull: false).Build());
			context.ProvideTargetProperty = TextBlock.TextProperty;
			CompiledBinding binding4 = compiledBindingExtension4.ProvideValue(context);
			context.ProvideTargetProperty = null;
			textBlock13.Bind(textProperty3, binding4);
			textBlock13.FontSize = 12.0;
			textBlock13.VerticalAlignment = VerticalAlignment.Center;
			textBlock13.TextTrimming = TextTrimming.CharacterEllipsis;
			CompiledBindingExtension compiledBindingExtension5 = new CompiledBindingExtension(new CompiledBindingPathBuilder().Property(XamlIlHelpers.______________________0001_0001_0001_0002(), PropertyInfoAccessorFactory.CreateInpcPropertyAccessor, acceptsNull: false).Build());
			context.ProvideTargetProperty = ToolTip.TipProperty;
			CompiledBinding compiledBinding = compiledBindingExtension5.ProvideValue(context);
			context.ProvideTargetProperty = null;
			XamlDynamicSetters._003C_003EXamlDynamicSetter_1((ToolTip)(object)textBlock13, compiledBinding);
			context.PopParent();
			((ISupportInitialize)textBlock12).EndInit();
			Controls children5 = grid.Children;
			TextBlock textBlock15;
			TextBlock textBlock14 = (textBlock15 = new TextBlock());
			((ISupportInitialize)textBlock14).BeginInit();
			children5.Add(textBlock14);
			TextBlock textBlock16 = (textBlock4 = textBlock15);
			context.PushParent(textBlock4);
			TextBlock textBlock17 = textBlock4;
			Grid.SetColumn(textBlock17, 4);
			StyledProperty<string?> textProperty4 = TextBlock.TextProperty;
			CompiledBindingExtension compiledBindingExtension6 = new CompiledBindingExtension(new CompiledBindingPathBuilder().Property(XamlIlHelpers._________________________0001_0001_0001_0002(), PropertyInfoAccessorFactory.CreateInpcPropertyAccessor, acceptsNull: false).Build());
			context.ProvideTargetProperty = TextBlock.TextProperty;
			CompiledBinding binding5 = compiledBindingExtension6.ProvideValue(context);
			context.ProvideTargetProperty = null;
			textBlock17.Bind(textProperty4, binding5);
			textBlock17.FontSize = 12.0;
			textBlock17.Classes.Add("muted");
			textBlock17.VerticalAlignment = VerticalAlignment.Center;
			context.PopParent();
			((ISupportInitialize)textBlock16).EndInit();
			Controls children6 = grid.Children;
			TextBlock textBlock19;
			TextBlock textBlock18 = (textBlock19 = new TextBlock());
			((ISupportInitialize)textBlock18).BeginInit();
			children6.Add(textBlock18);
			TextBlock textBlock20 = (textBlock4 = textBlock19);
			context.PushParent(textBlock4);
			TextBlock textBlock21 = textBlock4;
			Grid.SetColumn(textBlock21, 5);
			StyledProperty<string?> textProperty5 = TextBlock.TextProperty;
			CompiledBindingExtension compiledBindingExtension7 = new CompiledBindingExtension(new CompiledBindingPathBuilder().Property(XamlIlHelpers.____________________________0001_0001_0001_0002(), PropertyInfoAccessorFactory.CreateInpcPropertyAccessor, acceptsNull: false).Build());
			context.ProvideTargetProperty = TextBlock.TextProperty;
			CompiledBinding binding6 = compiledBindingExtension7.ProvideValue(context);
			context.ProvideTargetProperty = null;
			textBlock21.Bind(textProperty5, binding6);
			textBlock21.FontSize = 12.0;
			textBlock21.VerticalAlignment = VerticalAlignment.Center;
			context.PopParent();
			((ISupportInitialize)textBlock20).EndInit();
			Controls children7 = grid.Children;
			TextBox textBox2;
			TextBox textBox = (textBox2 = new TextBox());
			((ISupportInitialize)textBox).BeginInit();
			children7.Add(textBox);
			TextBox textBox4;
			TextBox textBox3 = (textBox4 = textBox2);
			context.PushParent(textBox4);
			Grid.SetColumn(textBox4, 6);
			StyledProperty<string?> textProperty6 = TextBox.TextProperty;
			CompiledBindingExtension compiledBindingExtension8 = new CompiledBindingExtension(new CompiledBindingPathBuilder().Property(XamlIlHelpers.________________________________0001_0001_0001_0002(), PropertyInfoAccessorFactory.CreateInpcPropertyAccessor, acceptsNull: false).Build())
			{
				Mode = BindingMode.TwoWay
			};
			context.ProvideTargetProperty = TextBox.TextProperty;
			CompiledBinding binding7 = compiledBindingExtension8.ProvideValue(context);
			context.ProvideTargetProperty = null;
			textBox4.Bind(textProperty6, binding7);
			StyledProperty<bool> isVisibleProperty = Visual.IsVisibleProperty;
			CompiledBindingExtension compiledBindingExtension9 = new CompiledBindingExtension(new CompiledBindingPathBuilder().Property(XamlIlHelpers.____________________________________0001_0001_0001_0002(), PropertyInfoAccessorFactory.CreateInpcPropertyAccessor, acceptsNull: false).Build());
			context.ProvideTargetProperty = Visual.IsVisibleProperty;
			CompiledBinding binding8 = compiledBindingExtension9.ProvideValue(context);
			context.ProvideTargetProperty = null;
			textBox4.Bind(isVisibleProperty, binding8);
			textBox4.FontSize = 12.0;
			textBox4.PlaceholderText = "引用改为 ID";
			ToolTip.SetTip(textBox4, "将可识别的本地引用改为同表内其他 ID，保留本条记录。");
			context.PopParent();
			((ISupportInitialize)textBox3).EndInit();
			context.PopParent();
			((ISupportInitialize)obj).EndInit();
			return obj;
		}

		public static XamlIlContext.Context<V10PanelWindow> CreateContext(IServiceProvider P_0)
		{
			XamlIlContext.Context<V10PanelWindow> context = new XamlIlContext.Context<V10PanelWindow>(P_0, new object[1] { _0021AvaloniaResources.NamespaceInfo_003A_002FViews_002FV10PanelWindow_002Eaxaml.Singleton }, "avares://RuinaModStudio/Views/V10PanelWindow.axaml");
			if (P_0 != null)
			{
				object service = P_0.GetService(typeof(IRootObjectProvider));
				if (service != null)
				{
					service = ((IRootObjectProvider)service).RootObject;
					context.RootObject = (V10PanelWindow)service;
				}
			}
			return context;
		}
	}

	private readonly ModProject? _project;

	private readonly ModProjectService _service;

	private readonly List<V10Features.DiffRow> _diffRows = new List<V10Features.DiffRow>();

	private SKBitmap? _art;

	private string? _artPath;

	private bool _loaded;

	private readonly Func<string, bool> _enabled;

	private readonly bool _draft;

	private BatchRow[]? _batchTargets;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal TabControl ToolsTabs;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal ComboBox IdCategory;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal TextBox IdPrefix;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Button GenId;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal TextBox IdResult;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal TabItem BatchTab;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal ComboBox BatchCategory;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal TextBox BatchFilter;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal TextBox BatchNamePattern;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal ComboBox BatchRarity;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal TextBox BatchFormula;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal TextBox BatchFirstId;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal ListBox BatchGrid;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal TextBlock BatchStatus;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Button PreviewBatch;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Button ApplyBatch;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal TextBox RefQuery;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal TextBlock RefSummary;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal ListBox RefResults;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal TextBox ComparePath;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Button PickCompare;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Button RunCompare;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Button ExportDiff;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal TextBlock DiffSummary;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal ListBox DiffResults;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal TextBox ArtPath;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Button PickArt;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Image ArtPreview;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal TextBox FrameLength;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal TextBlock ArtStatus;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal ComboBox PresetCategory;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal TextBox PresetSearch;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal TextBlock PresetHint;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal ListBox PresetList;

	[CompilerGenerated]
	private static Action<object> _0021XamlIlPopulateOverride = null;

	private bool CanChangeId
	{
		get
		{
			if (_enabled("links"))
			{
				return _enabled("changeId");
			}
			return false;
		}
	}

	internal bool SheetCommitted { get; private set; }

	public V10PanelWindow()
		: this(null)
	{
	}

	internal V10PanelWindow(ModProject? project, ModProjectService? service = null, Func<string, bool>? enabled = null, bool draft = false, string? target = null)
	{
		InitializeComponent();
		_project = project;
		_service = service ?? new ModProjectService();
		_enabled = enabled ?? ((Func<string, bool>)((string _) => true));
		_draft = draft;
		BatchTab.IsVisible = _enabled("batchSheet");
		BatchFirstId.IsVisible = CanChangeId;
		TabControl toolsTabs = ToolsTabs;
		int selectedIndex;
		switch (target)
		{
		case "batch":
			if (BatchTab.IsVisible)
			{
				selectedIndex = 1;
				break;
			}
			goto default;
		case "references":
			selectedIndex = 2;
			break;
		case "diff":
			selectedIndex = 3;
			break;
		case "artwork":
			selectedIndex = 4;
			break;
		default:
			selectedIndex = 0;
			break;
		}
		toolsTabs.SelectedIndex = selectedIndex;
		FrameLength.Text = App.CurrentSettings.DefaultFrameLength.ToString();
		Title = ((project == null) ? "增强工具箱 · V1.0（未打开项目）" : ("增强工具箱 · V1.0 · " + project.Title));
		Loaded += (object? _, RoutedEventArgs _) =>
		{
			_loaded = true;
			if (ToolsTabs.SelectedIndex == 1)
			{
				RefreshBatch();
			}
			RefreshPresetList();
		};
		ToolsTabs.SelectionChanged += (object? _, SelectionChangedEventArgs _) =>
		{
			if (_loaded && ToolsTabs.SelectedIndex == 1 && _batchTargets == null)
			{
				RefreshBatch();
			}
		};
	}

	private void RefreshPresetList()
	{
		if (PresetList != null && PresetSearch != null && PresetCategory != null)
		{
			string query = PresetSearch.Text?.Trim() ?? "";
			string category = PresetCategory.SelectedIndex switch
			{
				0 => "page", 
				1 => "dice", 
				2 => "passive", 
				_ => "", 
			};
			PresetList.ItemsSource = (from p in EffectPresetService.All
				where category.Length == 0 || p.Category == category
				where query.Length == 0 || p.Name.Contains(query, StringComparison.OrdinalIgnoreCase) || p.Description.Contains(query, StringComparison.OrdinalIgnoreCase) || p.Script.Contains(query, StringComparison.OrdinalIgnoreCase)
				select $"[{EffectPresetService.CategoryName(p.Category)}] {p.Name} — {p.Description}").ToList();
		}
	}

	private async void OpenPresets_Click(object? sender, RoutedEventArgs e)
	{
		await new EffectPresetWindow().ShowDialog(this);
		RefreshPresetList();
	}

	private void PresetCategory_SelectionChanged(object? sender, SelectionChangedEventArgs e)
	{
		if (_loaded)
		{
			RefreshPresetList();
		}
	}

	private void PresetSearch_TextChanged(object? sender, TextChangedEventArgs e)
	{
		RefreshPresetList();
	}

	private void GenId_Click(object? sender, RoutedEventArgs e)
	{
		if (_project == null)
		{
			IdResult.Text = "请先打开项目。";
			return;
		}
		int selectedIndex = IdCategory.SelectedIndex;
		string text = V10Features.NextAvailableId(_project, selectedIndex switch
		{
			1 => "keypage", 
			2 => "passive", 
			_ => "card", 
		}, IdPrefix.Text?.Trim() ?? "");
		IdResult.Text = text;
	}

	private void RefFind_Click(object? sender, RoutedEventArgs e)
	{
		if (_project == null)
		{
			RefSummary.Text = "请先打开项目。";
			return;
		}
		string q = RefQuery.Text?.Trim() ?? "";
		if (q.Length == 0)
		{
			RefSummary.Text = "请输入 ID 或名称。";
			return;
		}
		List<V10Features.ReferenceHit> list = (from x in V10Features.ListReferencable(_project)
			where x.Id.Contains(q, StringComparison.OrdinalIgnoreCase) || x.Name.Contains(q, StringComparison.OrdinalIgnoreCase)
			select x).ToList();
		if (list.Count == 0)
		{
			RefResults.ItemsSource = Array.Empty<string>();
			RefSummary.Text = "没有匹配的条目。";
			return;
		}
		List<string> list2 = new List<string>();
		foreach (V10Features.ReferenceHit item in list)
		{
			list2.Add($"[{item.Kind}] {item.Name} ({item.Id})");
			foreach (V10Features.ReferenceHit item2 in V10Features.FindReferences(_project, item.Id))
			{
				list2.Add($"    ↳ 被引用：{item2.SourceFile} 第 {item2.Line} 行");
			}
		}
		RefResults.ItemsSource = list2;
		RefSummary.Text = $"找到 {list.Count} 个条目。";
	}

	private async Task<IStorageFolder?> WorkspaceStartAsync()
	{
		return await StorageProvider.TryGetFolderFromPathAsync(UserDataFile.WorkspaceDirectory);
	}

	private async void PickCompare_Click(object? sender, RoutedEventArgs e)
	{
		IStorageProvider storageProvider = StorageProvider;
		string text = (await storageProvider.OpenFolderPickerAsync(new FolderPickerOpenOptions
		{
			Title = "选择对比目录",
			AllowMultiple = false,
			SuggestedStartLocation = await WorkspaceStartAsync()
		})).FirstOrDefault()?.TryGetLocalPath();
		if (!string.IsNullOrWhiteSpace(text))
		{
			ComparePath.Text = text;
		}
	}

	private void RunCompare_Click(object? sender, RoutedEventArgs e)
	{
		if (_project == null)
		{
			DiffSummary.Text = "请先打开项目。";
			return;
		}
		string text = ComparePath.Text?.Trim() ?? "";
		if (!Directory.Exists(text))
		{
			DiffSummary.Text = "目录不存在。";
			return;
		}
		try
		{
			_diffRows.Clear();
			_diffRows.AddRange(V10Features.CompareDirectories(text, _project.RootPath));
			DiffResults.ItemsSource = _diffRows.Select((V10Features.DiffRow r) => "[" + r.Status + "] " + r.File).ToList();
			DiffSummary.Text = $"{_diffRows.Count} 个文件有差异。";
		}
		catch (Exception ex)
		{
			DiffSummary.Text = "对比失败：" + ex.Message;
		}
	}

	private async void ExportDiff_Click(object? sender, RoutedEventArgs e)
	{
		if (_diffRows.Count == 0)
		{
			DiffSummary.Text = "请先运行对比。";
			return;
		}
		IStorageProvider storageProvider = StorageProvider;
		string text = (await storageProvider.SaveFilePickerAsync(new FilePickerSaveOptions
		{
			Title = "导出差异报告",
			DefaultExtension = "md",
			SuggestedFileName = "差异报告.md",
			FileTypeChoices = new FilePickerFileType[1]
			{
				new FilePickerFileType("Markdown")
				{
					Patterns = new string[1] { "*.md" }
				}
			},
			SuggestedStartLocation = await WorkspaceStartAsync()
		}))?.TryGetLocalPath();
		if (!string.IsNullOrWhiteSpace(text))
		{
			V10Features.ExportDiffReport(_project?.Title ?? "项目", _diffRows, text);
			DiffSummary.Text = "已导出：" + text;
		}
	}

	private async void PickArt_Click(object? sender, RoutedEventArgs e)
	{
		IStorageProvider storageProvider = StorageProvider;
		string text = (await storageProvider.OpenFilePickerAsync(new FilePickerOpenOptions
		{
			Title = "选择图片",
			AllowMultiple = false,
			FileTypeFilter = new FilePickerFileType[1]
			{
				new FilePickerFileType("图片")
				{
					Patterns = new string[4] { "*.png", "*.jpg", "*.jpeg", "*.bmp" }
				}
			},
			SuggestedStartLocation = await WorkspaceStartAsync()
		})).FirstOrDefault()?.TryGetLocalPath();
		if (!string.IsNullOrWhiteSpace(text))
		{
			LoadArt(text);
		}
	}

	private void LoadArt(string path)
	{
		try
		{
			_art?.Dispose();
			_art = SKBitmap.Decode(path);
			_artPath = path;
			ArtPath.Text = path;
			ShowArt();
			ArtStatus.Text = $"{_art.Width} × {_art.Height}";
		}
		catch (Exception ex)
		{
			ArtStatus.Text = "加载失败：" + ex.Message;
		}
	}

	private void ShowArt()
	{
		if (_art == null)
		{
			ArtPreview.Source = null;
			return;
		}
		using SKImage sKImage = SKImage.FromBitmap(_art);
		using SKData sKData = sKImage.Encode(SKEncodedImageFormat.Png, 100);
		using MemoryStream stream = new MemoryStream(sKData.ToArray());
		ArtPreview.Source = new Bitmap(stream);
	}

	private void TransformArt(Func<SKBitmap, SKBitmap> transform)
	{
		if (_art == null)
		{
			ArtStatus.Text = "请先选择图片。";
			return;
		}
		try
		{
			SKBitmap art = transform(_art);
			_art.Dispose();
			_art = art;
			ShowArt();
			ArtStatus.Text = $"已处理 · {_art.Width} × {_art.Height}";
		}
		catch (Exception ex)
		{
			ArtStatus.Text = "处理失败：" + ex.Message;
		}
	}

	private void RotateLeft_Click(object? sender, RoutedEventArgs e)
	{
		TransformArt((SKBitmap b) => Rotate(b, -90f));
	}

	private void RotateRight_Click(object? sender, RoutedEventArgs e)
	{
		TransformArt((SKBitmap b) => Rotate(b, 90f));
	}

	private void FlipH_Click(object? sender, RoutedEventArgs e)
	{
		TransformArt((SKBitmap b) => Flip(b, horizontal: true));
	}

	private static SKBitmap Rotate(SKBitmap src, float degrees)
	{
		float num = degrees * (float)Math.PI / 180f;
		float num2 = (float)Math.Cos(num);
		float num3 = (float)Math.Sin(num);
		int width = src.Width;
		int height = src.Height;
		int num4 = (int)Math.Round(Math.Abs((float)width * num2) + Math.Abs((float)height * num3));
		int num5 = (int)Math.Round(Math.Abs((float)width * num3) + Math.Abs((float)height * num2));
		SKBitmap sKBitmap = new SKBitmap(num4, num5, src.ColorType, src.AlphaType);
		using SKCanvas sKCanvas = new SKCanvas(sKBitmap);
		sKCanvas.Clear(SKColors.Transparent);
		sKCanvas.Translate((float)num4 / 2f, (float)num5 / 2f);
		sKCanvas.RotateDegrees(degrees);
		sKCanvas.Translate((float)(-width) / 2f, (float)(-height) / 2f);
		sKCanvas.DrawBitmap(src, 0f, 0f);
		return sKBitmap;
	}

	private static SKBitmap Flip(SKBitmap src, bool horizontal)
	{
		SKBitmap sKBitmap = new SKBitmap(src.Width, src.Height, src.ColorType, src.AlphaType);
		using SKCanvas sKCanvas = new SKCanvas(sKBitmap);
		sKCanvas.Clear(SKColors.Transparent);
		sKCanvas.Save();
		if (horizontal)
		{
			sKCanvas.Translate(src.Width, 0f);
			sKCanvas.Scale(-1f, 1f);
		}
		else
		{
			sKCanvas.Translate(0f, src.Height);
			sKCanvas.Scale(1f, -1f);
		}
		sKCanvas.DrawBitmap(src, 0f, 0f);
		sKCanvas.Restore();
		return sKBitmap;
	}

	private async void AddTitle_Click(object? sender, RoutedEventArgs e)
	{
		if (_art == null)
		{
			ArtStatus.Text = "请先选择图片。";
			return;
		}
		string title = await new PromptWindow("加标题", "输入要叠加的标题文字：", "My Card")
		{
			WindowStartupLocation = WindowStartupLocation.CenterOwner
		}.ShowDialog<string>(this);
		if (!string.IsNullOrWhiteSpace(title))
		{
			TransformArt((SKBitmap b) => DrawText(b, title));
		}
	}

	private void ApplyFrame_Click(object? sender, RoutedEventArgs e)
	{
		if (_art == null)
		{
			ArtStatus.Text = "请先选择图片。";
			return;
		}
		int length = (int.TryParse(FrameLength.Text, out var result) ? result : 36);
		TransformArt((SKBitmap b) => DrawFrame(b, length));
	}

	private static SKBitmap DrawFrame(SKBitmap src, int length)
	{
		length = Math.Clamp(length, 0, Math.Min(src.Width, src.Height) / 2);
		if (length == 0)
		{
			return src.Copy();
		}
		SKBitmap sKBitmap = new SKBitmap(src.Width, src.Height, src.ColorType, src.AlphaType);
		using SKCanvas sKCanvas = new SKCanvas(sKBitmap);
		sKCanvas.Clear(SKColors.Transparent);
		sKCanvas.DrawBitmap(src, 0f, 0f);
		using SKPaint paint = new SKPaint
		{
			Style = SKPaintStyle.Fill,
			Color = SKColors.Black,
			IsAntialias = false
		};
		sKCanvas.DrawRect(new SKRect(0f, 0f, src.Width, length), paint);
		sKCanvas.DrawRect(new SKRect(0f, src.Height - length, src.Width, src.Height), paint);
		sKCanvas.DrawRect(new SKRect(0f, length, length, src.Height - length), paint);
		sKCanvas.DrawRect(new SKRect(src.Width - length, length, src.Width, src.Height - length), paint);
		return sKBitmap;
	}

	private static SKBitmap DrawText(SKBitmap src, string text)
	{
		SKBitmap sKBitmap = new SKBitmap(src.Width, src.Height, src.ColorType, src.AlphaType);
		using SKCanvas sKCanvas = new SKCanvas(sKBitmap);
		sKCanvas.DrawBitmap(src, 0f, 0f);
		float num = Math.Max(16f, (float)src.Height * 0.07f);
		using SKFont font = new SKFont
		{
			Size = num
		};
		using SKPaint paint = new SKPaint
		{
			Color = SKColors.White,
			IsAntialias = true
		};
		using SKPaint paint2 = new SKPaint
		{
			Color = SKColors.Black,
			IsAntialias = true
		};
		float num2 = 12f;
		float num3 = num + 8f;
		sKCanvas.DrawText(text, num2 + 2f, num3 + 2f, font, paint2);
		sKCanvas.DrawText(text, num2, num3, font, paint);
		return sKBitmap;
	}

	private void AddBorder_Click(object? sender, RoutedEventArgs e)
	{
		TransformArt((SKBitmap b) => DrawBorder(b, SKColors.DarkGoldenrod, Math.Max(2, b.Width / 100)));
	}

	private static SKBitmap DrawBorder(SKBitmap src, SKColor color, int thickness)
	{
		SKBitmap sKBitmap = new SKBitmap(src.Width, src.Height, src.ColorType, src.AlphaType);
		using SKCanvas sKCanvas = new SKCanvas(sKBitmap);
		sKCanvas.DrawBitmap(src, 0f, 0f);
		using SKPaint paint = new SKPaint
		{
			Style = SKPaintStyle.Stroke,
			Color = color,
			StrokeWidth = thickness,
			IsAntialias = true
		};
		float num = (float)thickness / 2f;
		sKCanvas.DrawRect(new SKRect(num, num, (float)src.Width - num, (float)src.Height - num), paint);
		return sKBitmap;
	}

	private async void SaveArt_Click(object? sender, RoutedEventArgs e)
	{
		if (_art == null)
		{
			ArtStatus.Text = "请先选择图片。";
			return;
		}
		IStorageProvider storageProvider = StorageProvider;
		string text = (await storageProvider.SaveFilePickerAsync(new FilePickerSaveOptions
		{
			Title = "保存图片",
			DefaultExtension = "png",
			SuggestedFileName = "edited.png",
			FileTypeChoices = new FilePickerFileType[1]
			{
				new FilePickerFileType("PNG")
				{
					Patterns = new string[1] { "*.png" }
				}
			},
			SuggestedStartLocation = await WorkspaceStartAsync()
		}))?.TryGetLocalPath();
		if (string.IsNullOrWhiteSpace(text))
		{
			return;
		}
		try
		{
			using SKImage image = SKImage.FromBitmap(_art);
			using SKData data = image.Encode(SKEncodedImageFormat.Png, 100);
			await using FileStream target = File.Create(text);
			data.SaveTo(target);
			ArtStatus.Text = "已保存：" + text;
		}
		catch (Exception ex)
		{
			ArtStatus.Text = "保存失败：" + ex.Message;
		}
	}

	private async Task ShowMessage(string title, string message)
	{
		Window dialog = new Window
		{
			Title = title,
			Width = 560.0,
			Height = 360.0,
			WindowStartupLocation = WindowStartupLocation.CenterOwner,
			Background = new SolidColorBrush(Color.Parse("#171A21"))
		};
		Button button = new Button
		{
			Content = "关闭",
			HorizontalAlignment = HorizontalAlignment.Right,
			Width = 80.0,
			Margin = new Thickness(0.0, 10.0, 0.0, 0.0)
		};
		button.Click += (object? _, RoutedEventArgs _) =>
		{
			dialog.Close();
		};
		dialog.Content = new ScrollViewer
		{
			Content = new StackPanel
			{
				Margin = new Thickness(18.0),
				Children = 
				{
					(Control)new TextBlock
					{
						Text = message,
						TextWrapping = TextWrapping.Wrap,
						FontSize = 13.0
					},
					(Control)button
				}
			}
		};
		await dialog.ShowDialog(this);
	}

	private void RefreshBatch()
	{
		if (_project == null || !BatchTab.IsVisible)
		{
			BatchStatus.Text = "请先打开工程。";
			return;
		}
		try
		{
			_batchTargets = (from i in _service.SheetItems(_project)
				where _enabled(i.Key.Kind)
				select new BatchRow
				{
					Item = i,
					CanReplace = CanChangeId
				}).ToArray();
			ApplyBatchFilter();
		}
		catch (Exception ex)
		{
			BatchStatus.Text = ex.Message;
		}
	}

	private void BatchCategory_SelectionChanged(object? sender, SelectionChangedEventArgs e)
	{
		ApplyBatchFilter();
	}

	private void BatchFilter_Changed(object? sender, TextChangedEventArgs e)
	{
		ApplyBatchFilter();
	}

	private void ApplyBatchFilter()
	{
		if (_loaded && _batchTargets != null)
		{
			string filter = BatchFilter.Text?.Trim() ?? "";
			BatchRow[] array = (from r in _batchTargets
				where BatchCategory.SelectedIndex switch
				{
					0 => r.Item.Key.Table == "CardInfo", 
					1 => r.Item.Key.Table.StartsWith("EquipPage_"), 
					2 => r.Item.Key.Table == "Passive", 
					_ => true, 
				}
				where r.Id.Contains(filter, StringComparison.OrdinalIgnoreCase) || r.Name.Contains(filter, StringComparison.OrdinalIgnoreCase)
				select r).ToArray();
			BatchGrid.ItemsSource = array;
			BatchStatus.Text = (_draft ? "请先处理主窗口的未保存草稿。当前仅支持预览和保存任务。" : $"当前 {array.Length} 条结果。仅处理当前结果中勾选的条目。导入任务使用表内设置。");
		}
	}

	private void SelectResults(bool value)
	{
		BatchRow[] array = BatchGrid.Items.OfType<BatchRow>().ToArray();
		BatchRow[] array2 = array;
		for (int i = 0; i < array2.Length; i++)
		{
			array2[i].Include = value;
		}
		BatchGrid.ItemsSource = array;
	}

	private void BatchSelect_Click(object? sender, RoutedEventArgs e)
	{
		SelectResults(value: true);
	}

	private void BatchClear_Click(object? sender, RoutedEventArgs e)
	{
		SelectResults(value: false);
	}

	private SheetRow[] Edits()
	{
		BatchRow[] array = (from r in BatchGrid.Items.OfType<BatchRow>()
			where r.Include
			select r).ToArray();
		if (array.Length == 0)
		{
			throw new InvalidDataException("请勾选当前结果中的条目。");
		}
		string rarity = (BatchRarity.SelectedItem as ComboBoxItem)?.Tag?.ToString() ?? "";
		string first = ((!CanChangeId) ? "" : (BatchFirstId.Text?.Trim() ?? ""));
		int start = 0;
		if (first != "" && (!int.TryParse(first, out start) || start <= 0))
		{
			throw new InvalidDataException("起始编号须为正整数。");
		}
		return array.Select((BatchRow row, int i) => new SheetRow(row.Item.Key, BatchNamePattern.Text ?? "", rarity, BatchFormula.Text?.Trim() ?? "", (first == "") ? "" : checked(start + i).ToString(), row.ReplaceBy?.Trim() ?? "")).ToArray();
	}

	private async Task PreviewSheet(bool allowApply, bool import = false)
	{
		if (_project == null)
		{
			return;
		}
		try
		{
			SheetRow[] array;
			if (import)
			{
				string text = (await StorageProvider.OpenFilePickerAsync(new FilePickerOpenOptions
				{
					Title = "选择按导出模板制作的任务表",
					FileTypeFilter = new _003C_003Ez__ReadOnlySingleElementList<FilePickerFileType>(new FilePickerFileType("批量任务")
					{
						Patterns = new _003C_003Ez__ReadOnlyArray<string>(new string[2] { "*.csv", "*.xlsx" })
					})
				})).FirstOrDefault()?.TryGetLocalPath();
				if (text == null)
				{
					return;
				}
				array = ModProjectService.LoadSheet(_project, text);
			}
			else
			{
				array = Edits();
			}
			if (array.Any((SheetRow r) => !_enabled(r.Key.Kind) || (!CanChangeId && (r.NextId != "" || r.ReplaceBy != ""))))
			{
				throw new InvalidDataException("请先启用对应内容编辑器和所需的编号功能。");
			}
			SheetPlan plan = _service.PlanSheet(_project, array);
			StudioPanel panel = new StudioPanel("核对批量改动", $"{array.Length} 条记录，{plan.Changes.Count} 组改动。仅同步识别出的本地引用，另请核对脚本和外部来源。" + (_draft ? "请先在主窗口处理草稿。" : ""));
			panel.Body.Children.Add(new SelectableTextBlock
			{
				Text = string.Join("\n\n", plan.Changes),
				TextWrapping = TextWrapping.Wrap
			});
			StudioPanel.Command(panel.Actions, "返回", () =>
			{
				panel.Close(false);
			});
			if (allowApply && !_draft)
			{
				StudioPanel.Command(panel.Actions, "确认整批写入", () =>
				{
					panel.Close(true);
				}, primary: true);
			}
			if (await panel.ShowDialog<bool>(this))
			{
				plan.Apply();
				SheetCommitted = true;
				RefreshBatch();
				BatchStatus.Text = $"已提交 {plan.Changes.Count} 组改动。返回主窗口可查看项目历史。";
			}
		}
		catch (Exception ex)
		{
			BatchStatus.Text = ex.Message;
		}
	}

	private async void PreviewBatch_Click(object? sender, RoutedEventArgs e)
	{
		await PreviewSheet(allowApply: false);
	}

	private async void ApplyBatch_Click(object? sender, RoutedEventArgs e)
	{
		await PreviewSheet(allowApply: true);
	}

	private async void LoadBatch_Click(object? sender, RoutedEventArgs e)
	{
		await PreviewSheet(allowApply: true, import: true);
	}

	private async void SaveBatch_Click(object? sender, RoutedEventArgs e)
	{
		if (_project == null)
		{
			return;
		}
		try
		{
			SheetRow[] rows = Edits();
			string text = (await StorageProvider.SaveFilePickerAsync(new FilePickerSaveOptions
			{
				Title = "保存工程批量任务",
				SuggestedFileName = "批量任务.csv",
				DefaultExtension = "csv",
				FileTypeChoices = new _003C_003Ez__ReadOnlySingleElementList<FilePickerFileType>(new FilePickerFileType("任务表")
				{
					Patterns = new _003C_003Ez__ReadOnlySingleElementList<string>("*.csv")
				})
			}))?.TryGetLocalPath();
			if (text != null)
			{
				ModProjectService.SaveSheet(_project, text, rows);
				BatchStatus.Text = "已保存任务。数值公式可使用 x 表示原值，Excel 中请将列设为文本。";
			}
		}
		catch (Exception ex)
		{
			BatchStatus.Text = ex.Message;
		}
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
		ToolsTabs = ((nameScope != null) ? nameScope.Find<TabControl>("ToolsTabs") : null);
		IdCategory = ((nameScope != null) ? nameScope.Find<ComboBox>("IdCategory") : null);
		IdPrefix = ((nameScope != null) ? nameScope.Find<TextBox>("IdPrefix") : null);
		GenId = ((nameScope != null) ? nameScope.Find<Button>("GenId") : null);
		IdResult = ((nameScope != null) ? nameScope.Find<TextBox>("IdResult") : null);
		BatchTab = ((nameScope != null) ? nameScope.Find<TabItem>("BatchTab") : null);
		BatchCategory = ((nameScope != null) ? nameScope.Find<ComboBox>("BatchCategory") : null);
		BatchFilter = ((nameScope != null) ? nameScope.Find<TextBox>("BatchFilter") : null);
		BatchNamePattern = ((nameScope != null) ? nameScope.Find<TextBox>("BatchNamePattern") : null);
		BatchRarity = ((nameScope != null) ? nameScope.Find<ComboBox>("BatchRarity") : null);
		BatchFormula = ((nameScope != null) ? nameScope.Find<TextBox>("BatchFormula") : null);
		BatchFirstId = ((nameScope != null) ? nameScope.Find<TextBox>("BatchFirstId") : null);
		BatchGrid = ((nameScope != null) ? nameScope.Find<ListBox>("BatchGrid") : null);
		BatchStatus = ((nameScope != null) ? nameScope.Find<TextBlock>("BatchStatus") : null);
		PreviewBatch = ((nameScope != null) ? nameScope.Find<Button>("PreviewBatch") : null);
		ApplyBatch = ((nameScope != null) ? nameScope.Find<Button>("ApplyBatch") : null);
		RefQuery = ((nameScope != null) ? nameScope.Find<TextBox>("RefQuery") : null);
		RefSummary = ((nameScope != null) ? nameScope.Find<TextBlock>("RefSummary") : null);
		RefResults = ((nameScope != null) ? nameScope.Find<ListBox>("RefResults") : null);
		ComparePath = ((nameScope != null) ? nameScope.Find<TextBox>("ComparePath") : null);
		PickCompare = ((nameScope != null) ? nameScope.Find<Button>("PickCompare") : null);
		RunCompare = ((nameScope != null) ? nameScope.Find<Button>("RunCompare") : null);
		ExportDiff = ((nameScope != null) ? nameScope.Find<Button>("ExportDiff") : null);
		DiffSummary = ((nameScope != null) ? nameScope.Find<TextBlock>("DiffSummary") : null);
		DiffResults = ((nameScope != null) ? nameScope.Find<ListBox>("DiffResults") : null);
		ArtPath = ((nameScope != null) ? nameScope.Find<TextBox>("ArtPath") : null);
		PickArt = ((nameScope != null) ? nameScope.Find<Button>("PickArt") : null);
		ArtPreview = ((nameScope != null) ? nameScope.Find<Image>("ArtPreview") : null);
		FrameLength = ((nameScope != null) ? nameScope.Find<TextBox>("FrameLength") : null);
		ArtStatus = ((nameScope != null) ? nameScope.Find<TextBlock>("ArtStatus") : null);
		PresetCategory = ((nameScope != null) ? nameScope.Find<ComboBox>("PresetCategory") : null);
		PresetSearch = ((nameScope != null) ? nameScope.Find<TextBox>("PresetSearch") : null);
		PresetHint = ((nameScope != null) ? nameScope.Find<TextBlock>("PresetHint") : null);
		PresetList = ((nameScope != null) ? nameScope.Find<ListBox>("PresetList") : null);
	}

	[CompilerGenerated]
	private unsafe static void _0021XamlIlPopulate(IServiceProvider P_0, V10PanelWindow P_1)
	{
		XamlIlContext.Context<V10PanelWindow> context = new XamlIlContext.Context<V10PanelWindow>(P_0, new object[1] { _0021AvaloniaResources.NamespaceInfo_003A_002FViews_002FV10PanelWindow_002Eaxaml.Singleton }, "avares://RuinaModStudio/Views/V10PanelWindow.axaml")
		{
			RootObject = P_1,
			IntermediateRoot = P_1
		};
		((ISupportInitialize)P_1).BeginInit();
		context.PushParent(P_1);
		P_1.Title = "增强工具箱";
		P_1.Width = 900.0;
		P_1.Height = 620.0;
		P_1.MinWidth = 720.0;
		P_1.MinHeight = 460.0;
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
		Grid grid5 = grid4;
		grid5.Margin = new Thickness(18.0, 18.0, 18.0, 18.0);
		RowDefinitions rowDefinitions = new RowDefinitions();
		rowDefinitions.Capacity = 2;
		rowDefinitions.Add(new RowDefinition(new GridLength(0.0, GridUnitType.Auto)));
		rowDefinitions.Add(new RowDefinition(new GridLength(1.0, GridUnitType.Star)));
		grid5.RowDefinitions = rowDefinitions;
		grid5.RowSpacing = 12.0;
		Controls children = grid5.Children;
		TextBlock textBlock2;
		TextBlock textBlock = (textBlock2 = new TextBlock());
		((ISupportInitialize)textBlock).BeginInit();
		children.Add(textBlock);
		textBlock2.Text = "增强工具箱  ·  V1.0";
		textBlock2.FontSize = 18.0;
		textBlock2.FontWeight = FontWeight.DemiBold;
		((ISupportInitialize)textBlock2).EndInit();
		Controls children2 = grid5.Children;
		TabControl tabControl2;
		TabControl tabControl = (tabControl2 = new TabControl());
		((ISupportInitialize)tabControl).BeginInit();
		children2.Add(tabControl);
		TabControl tabControl4;
		TabControl tabControl3 = (tabControl4 = tabControl2);
		context.PushParent(tabControl4);
		tabControl4.Name = "ToolsTabs";
		object element = tabControl4;
		context.AvaloniaNameScope.Register("ToolsTabs", element);
		Grid.SetRow(tabControl4, 1);
		ItemCollection items = tabControl4.Items;
		TabItem tabItem2;
		TabItem tabItem = (tabItem2 = new TabItem());
		((ISupportInitialize)tabItem).BeginInit();
		items.Add(tabItem);
		tabItem2.Header = "可用 ID";
		Grid grid7;
		Grid grid6 = (grid7 = new Grid());
		((ISupportInitialize)grid6).BeginInit();
		tabItem2.Content = grid6;
		grid7.Margin = new Thickness(12.0, 12.0, 12.0, 12.0);
		RowDefinitions rowDefinitions2 = new RowDefinitions();
		rowDefinitions2.Capacity = 3;
		rowDefinitions2.Add(new RowDefinition(new GridLength(0.0, GridUnitType.Auto)));
		rowDefinitions2.Add(new RowDefinition(new GridLength(0.0, GridUnitType.Auto)));
		rowDefinitions2.Add(new RowDefinition(new GridLength(1.0, GridUnitType.Star)));
		grid7.RowDefinitions = rowDefinitions2;
		grid7.RowSpacing = 10.0;
		Controls children3 = grid7.Children;
		TextBlock textBlock4;
		TextBlock textBlock3 = (textBlock4 = new TextBlock());
		((ISupportInitialize)textBlock3).BeginInit();
		children3.Add(textBlock3);
		textBlock4.TextWrapping = TextWrapping.Wrap;
		textBlock4.Classes.Add("muted");
		textBlock4.Text = "自动生成未被占用的条目 ID，避开已有条目和本地化文件里的占用编号。";
		((ISupportInitialize)textBlock4).EndInit();
		Controls children4 = grid7.Children;
		StackPanel stackPanel2;
		StackPanel stackPanel = (stackPanel2 = new StackPanel());
		((ISupportInitialize)stackPanel).BeginInit();
		children4.Add(stackPanel);
		Grid.SetRow(stackPanel2, 1);
		stackPanel2.Orientation = Orientation.Horizontal;
		stackPanel2.Spacing = 10.0;
		Controls children5 = stackPanel2.Children;
		ComboBox comboBox2;
		ComboBox comboBox = (comboBox2 = new ComboBox());
		((ISupportInitialize)comboBox).BeginInit();
		children5.Add(comboBox);
		comboBox2.Name = "IdCategory";
		element = comboBox2;
		context.AvaloniaNameScope.Register("IdCategory", element);
		comboBox2.SelectedIndex = 0;
		comboBox2.Width = 160.0;
		ItemCollection items2 = comboBox2.Items;
		ComboBoxItem comboBoxItem2;
		ComboBoxItem comboBoxItem = (comboBoxItem2 = new ComboBoxItem());
		((ISupportInitialize)comboBoxItem).BeginInit();
		items2.Add(comboBoxItem);
		comboBoxItem2.Content = "战斗书页";
		((ISupportInitialize)comboBoxItem2).EndInit();
		ItemCollection items3 = comboBox2.Items;
		ComboBoxItem comboBoxItem4;
		ComboBoxItem comboBoxItem3 = (comboBoxItem4 = new ComboBoxItem());
		((ISupportInitialize)comboBoxItem3).BeginInit();
		items3.Add(comboBoxItem3);
		comboBoxItem4.Content = "核心书页";
		((ISupportInitialize)comboBoxItem4).EndInit();
		ItemCollection items4 = comboBox2.Items;
		ComboBoxItem comboBoxItem6;
		ComboBoxItem comboBoxItem5 = (comboBoxItem6 = new ComboBoxItem());
		((ISupportInitialize)comboBoxItem5).BeginInit();
		items4.Add(comboBoxItem5);
		comboBoxItem6.Content = "被动能力";
		((ISupportInitialize)comboBoxItem6).EndInit();
		((ISupportInitialize)comboBox2).EndInit();
		Controls children6 = stackPanel2.Children;
		TextBox textBox2;
		TextBox textBox = (textBox2 = new TextBox());
		((ISupportInitialize)textBox).BeginInit();
		children6.Add(textBox);
		textBox2.Name = "IdPrefix";
		element = textBox2;
		context.AvaloniaNameScope.Register("IdPrefix", element);
		textBox2.Width = 120.0;
		textBox2.PlaceholderText = "前缀(可选)";
		((ISupportInitialize)textBox2).EndInit();
		Controls children7 = stackPanel2.Children;
		Button button2;
		Button button = (button2 = new Button());
		((ISupportInitialize)button).BeginInit();
		children7.Add(button);
		button2.Name = "GenId";
		element = button2;
		context.AvaloniaNameScope.Register("GenId", element);
		button2.Classes.Add("primary");
		button2.Content = "生成 ID";
		button2.AddHandler((RoutedEvent)Button.ClickEvent, (Delegate)new EventHandler<RoutedEventArgs>(context.RootObject.GenId_Click), RoutingStrategies.Direct | RoutingStrategies.Bubble, false);
		((ISupportInitialize)button2).EndInit();
		((ISupportInitialize)stackPanel2).EndInit();
		Controls children8 = grid7.Children;
		TextBox textBox4;
		TextBox textBox3 = (textBox4 = new TextBox());
		((ISupportInitialize)textBox3).BeginInit();
		children8.Add(textBox3);
		textBox4.Name = "IdResult";
		element = textBox4;
		context.AvaloniaNameScope.Register("IdResult", element);
		Grid.SetRow(textBox4, 2);
		textBox4.IsReadOnly = true;
		textBox4.FontFamily = new FontFamily(((IUriContext)context).BaseUri, "Consolas");
		textBox4.FontSize = 16.0;
		textBox4.VerticalAlignment = VerticalAlignment.Top;
		textBox4.PlaceholderText = "生成的 ID 显示在这里";
		((ISupportInitialize)textBox4).EndInit();
		((ISupportInitialize)grid7).EndInit();
		((ISupportInitialize)tabItem2).EndInit();
		ItemCollection items5 = tabControl4.Items;
		TabItem tabItem4;
		TabItem tabItem3 = (tabItem4 = new TabItem());
		((ISupportInitialize)tabItem3).BeginInit();
		items5.Add(tabItem3);
		TabItem tabItem6;
		TabItem tabItem5 = (tabItem6 = tabItem4);
		context.PushParent(tabItem6);
		TabItem tabItem7 = tabItem6;
		tabItem7.Name = "BatchTab";
		element = tabItem7;
		context.AvaloniaNameScope.Register("BatchTab", element);
		tabItem7.Header = "批量编辑";
		Grid grid9;
		Grid grid8 = (grid9 = new Grid());
		((ISupportInitialize)grid8).BeginInit();
		tabItem7.Content = grid8;
		Grid grid10 = (grid4 = grid9);
		context.PushParent(grid4);
		Grid grid11 = grid4;
		grid11.Margin = new Thickness(12.0, 12.0, 12.0, 12.0);
		RowDefinitions rowDefinitions3 = new RowDefinitions();
		rowDefinitions3.Capacity = 6;
		rowDefinitions3.Add(new RowDefinition(new GridLength(0.0, GridUnitType.Auto)));
		rowDefinitions3.Add(new RowDefinition(new GridLength(0.0, GridUnitType.Auto)));
		rowDefinitions3.Add(new RowDefinition(new GridLength(0.0, GridUnitType.Auto)));
		rowDefinitions3.Add(new RowDefinition(new GridLength(1.0, GridUnitType.Star)));
		rowDefinitions3.Add(new RowDefinition(new GridLength(0.0, GridUnitType.Auto)));
		rowDefinitions3.Add(new RowDefinition(new GridLength(0.0, GridUnitType.Auto)));
		grid11.RowDefinitions = rowDefinitions3;
		grid11.RowSpacing = 9.0;
		Controls children9 = grid11.Children;
		TextBlock textBlock6;
		TextBlock textBlock5 = (textBlock6 = new TextBlock());
		((ISupportInitialize)textBlock5).BeginInit();
		children9.Add(textBlock5);
		textBlock6.Classes.Add("muted");
		textBlock6.TextWrapping = TextWrapping.Wrap;
		textBlock6.Text = "勾选条目后填写改动。名称中 {n} 代表原名，{id} 代表旧编号。数值为战斗书页或被动的费用、核心书页的体力。用 x 表示原值，如 (x+1)*2。留空不改。";
		((ISupportInitialize)textBlock6).EndInit();
		Controls children10 = grid11.Children;
		Grid grid13;
		Grid grid12 = (grid13 = new Grid());
		((ISupportInitialize)grid12).BeginInit();
		children10.Add(grid12);
		Grid.SetRow(grid13, 1);
		ColumnDefinitions columnDefinitions = new ColumnDefinitions();
		columnDefinitions.Capacity = 4;
		columnDefinitions.Add(new ColumnDefinition(new GridLength(128.0, GridUnitType.Pixel)));
		columnDefinitions.Add(new ColumnDefinition(new GridLength(1.0, GridUnitType.Star)));
		columnDefinitions.Add(new ColumnDefinition(new GridLength(1.0, GridUnitType.Star)));
		columnDefinitions.Add(new ColumnDefinition(new GridLength(124.0, GridUnitType.Pixel)));
		grid13.ColumnDefinitions = columnDefinitions;
		grid13.ColumnSpacing = 8.0;
		Controls children11 = grid13.Children;
		ComboBox comboBox4;
		ComboBox comboBox3 = (comboBox4 = new ComboBox());
		((ISupportInitialize)comboBox3).BeginInit();
		children11.Add(comboBox3);
		comboBox4.Name = "BatchCategory";
		element = comboBox4;
		context.AvaloniaNameScope.Register("BatchCategory", element);
		comboBox4.SelectedIndex = 0;
		comboBox4.HorizontalAlignment = HorizontalAlignment.Stretch;
		comboBox4.AddHandler(SelectingItemsControl.SelectionChangedEvent, context.RootObject.BatchCategory_SelectionChanged);
		ItemCollection items6 = comboBox4.Items;
		ComboBoxItem comboBoxItem8;
		ComboBoxItem comboBoxItem7 = (comboBoxItem8 = new ComboBoxItem());
		((ISupportInitialize)comboBoxItem7).BeginInit();
		items6.Add(comboBoxItem7);
		comboBoxItem8.Content = "战斗书页";
		((ISupportInitialize)comboBoxItem8).EndInit();
		ItemCollection items7 = comboBox4.Items;
		ComboBoxItem comboBoxItem10;
		ComboBoxItem comboBoxItem9 = (comboBoxItem10 = new ComboBoxItem());
		((ISupportInitialize)comboBoxItem9).BeginInit();
		items7.Add(comboBoxItem9);
		comboBoxItem10.Content = "核心书页";
		((ISupportInitialize)comboBoxItem10).EndInit();
		ItemCollection items8 = comboBox4.Items;
		ComboBoxItem comboBoxItem12;
		ComboBoxItem comboBoxItem11 = (comboBoxItem12 = new ComboBoxItem());
		((ISupportInitialize)comboBoxItem11).BeginInit();
		items8.Add(comboBoxItem11);
		comboBoxItem12.Content = "被动能力";
		((ISupportInitialize)comboBoxItem12).EndInit();
		ItemCollection items9 = comboBox4.Items;
		ComboBoxItem comboBoxItem14;
		ComboBoxItem comboBoxItem13 = (comboBoxItem14 = new ComboBoxItem());
		((ISupportInitialize)comboBoxItem13).BeginInit();
		items9.Add(comboBoxItem13);
		comboBoxItem14.Content = "全部类型";
		((ISupportInitialize)comboBoxItem14).EndInit();
		((ISupportInitialize)comboBox4).EndInit();
		Controls children12 = grid13.Children;
		TextBox textBox6;
		TextBox textBox5 = (textBox6 = new TextBox());
		((ISupportInitialize)textBox5).BeginInit();
		children12.Add(textBox5);
		Grid.SetColumn(textBox6, 1);
		textBox6.Name = "BatchFilter";
		element = textBox6;
		context.AvaloniaNameScope.Register("BatchFilter", element);
		textBox6.PlaceholderText = "筛选名称或 ID";
		textBox6.AddHandler(TextBox.TextChangedEvent, context.RootObject.BatchFilter_Changed);
		((ISupportInitialize)textBox6).EndInit();
		Controls children13 = grid13.Children;
		TextBox textBox9;
		TextBox textBox8 = (textBox9 = new TextBox());
		((ISupportInitialize)textBox8).BeginInit();
		children13.Add(textBox8);
		Grid.SetColumn(textBox9, 2);
		textBox9.Name = "BatchNamePattern";
		element = textBox9;
		context.AvaloniaNameScope.Register("BatchNamePattern", element);
		textBox9.PlaceholderText = "新名 {n}";
		((ISupportInitialize)textBox9).EndInit();
		Controls children14 = grid13.Children;
		ComboBox comboBox7;
		ComboBox comboBox6 = (comboBox7 = new ComboBox());
		((ISupportInitialize)comboBox6).BeginInit();
		children14.Add(comboBox6);
		Grid.SetColumn(comboBox7, 3);
		comboBox7.Name = "BatchRarity";
		element = comboBox7;
		context.AvaloniaNameScope.Register("BatchRarity", element);
		comboBox7.SelectedIndex = 0;
		comboBox7.HorizontalAlignment = HorizontalAlignment.Stretch;
		ItemCollection items10 = comboBox7.Items;
		ComboBoxItem comboBoxItem16;
		ComboBoxItem comboBoxItem15 = (comboBoxItem16 = new ComboBoxItem());
		((ISupportInitialize)comboBoxItem15).BeginInit();
		items10.Add(comboBoxItem15);
		comboBoxItem16.Content = "保留稀有度";
		((ISupportInitialize)comboBoxItem16).EndInit();
		ItemCollection items11 = comboBox7.Items;
		ComboBoxItem comboBoxItem18;
		ComboBoxItem comboBoxItem17 = (comboBoxItem18 = new ComboBoxItem());
		((ISupportInitialize)comboBoxItem17).BeginInit();
		items11.Add(comboBoxItem17);
		comboBoxItem18.Content = "平装";
		comboBoxItem18.Tag = "Common";
		((ISupportInitialize)comboBoxItem18).EndInit();
		ItemCollection items12 = comboBox7.Items;
		ComboBoxItem comboBoxItem20;
		ComboBoxItem comboBoxItem19 = (comboBoxItem20 = new ComboBoxItem());
		((ISupportInitialize)comboBoxItem19).BeginInit();
		items12.Add(comboBoxItem19);
		comboBoxItem20.Content = "精装";
		comboBoxItem20.Tag = "Uncommon";
		((ISupportInitialize)comboBoxItem20).EndInit();
		ItemCollection items13 = comboBox7.Items;
		ComboBoxItem comboBoxItem22;
		ComboBoxItem comboBoxItem21 = (comboBoxItem22 = new ComboBoxItem());
		((ISupportInitialize)comboBoxItem21).BeginInit();
		items13.Add(comboBoxItem21);
		comboBoxItem22.Content = "限定";
		comboBoxItem22.Tag = "Rare";
		((ISupportInitialize)comboBoxItem22).EndInit();
		ItemCollection items14 = comboBox7.Items;
		ComboBoxItem comboBoxItem24;
		ComboBoxItem comboBoxItem23 = (comboBoxItem24 = new ComboBoxItem());
		((ISupportInitialize)comboBoxItem23).BeginInit();
		items14.Add(comboBoxItem23);
		comboBoxItem24.Content = "艺术";
		comboBoxItem24.Tag = "Unique";
		((ISupportInitialize)comboBoxItem24).EndInit();
		((ISupportInitialize)comboBox7).EndInit();
		((ISupportInitialize)grid13).EndInit();
		Controls children15 = grid11.Children;
		Grid grid15;
		Grid grid14 = (grid15 = new Grid());
		((ISupportInitialize)grid14).BeginInit();
		children15.Add(grid14);
		Grid.SetRow(grid15, 2);
		ColumnDefinitions columnDefinitions2 = new ColumnDefinitions();
		columnDefinitions2.Capacity = 4;
		columnDefinitions2.Add(new ColumnDefinition(new GridLength(1.0, GridUnitType.Star)));
		columnDefinitions2.Add(new ColumnDefinition(new GridLength(1.0, GridUnitType.Star)));
		columnDefinitions2.Add(new ColumnDefinition(new GridLength(0.0, GridUnitType.Auto)));
		columnDefinitions2.Add(new ColumnDefinition(new GridLength(0.0, GridUnitType.Auto)));
		grid15.ColumnDefinitions = columnDefinitions2;
		grid15.ColumnSpacing = 8.0;
		Controls children16 = grid15.Children;
		TextBox textBox11;
		TextBox textBox10 = (textBox11 = new TextBox());
		((ISupportInitialize)textBox10).BeginInit();
		children16.Add(textBox10);
		textBox11.Name = "BatchFormula";
		element = textBox11;
		context.AvaloniaNameScope.Register("BatchFormula", element);
		textBox11.PlaceholderText = "数值公式，如 x+1";
		((ISupportInitialize)textBox11).EndInit();
		Controls children17 = grid15.Children;
		TextBox textBox13;
		TextBox textBox12 = (textBox13 = new TextBox());
		((ISupportInitialize)textBox12).BeginInit();
		children17.Add(textBox12);
		Grid.SetColumn(textBox13, 1);
		textBox13.Name = "BatchFirstId";
		element = textBox13;
		context.AvaloniaNameScope.Register("BatchFirstId", element);
		textBox13.PlaceholderText = "起始新 ID（战斗书页、被动）";
		ToolTip.SetTip(textBox13, "按勾选结果依次分配正整数。遇到占用将取消整批。");
		((ISupportInitialize)textBox13).EndInit();
		Controls children18 = grid15.Children;
		Button button5;
		Button button4 = (button5 = new Button());
		((ISupportInitialize)button4).BeginInit();
		children18.Add(button4);
		Grid.SetColumn(button5, 2);
		button5.Content = "全选结果";
		button5.AddHandler((RoutedEvent)Button.ClickEvent, (Delegate)new EventHandler<RoutedEventArgs>(context.RootObject.BatchSelect_Click), RoutingStrategies.Direct | RoutingStrategies.Bubble, false);
		((ISupportInitialize)button5).EndInit();
		Controls children19 = grid15.Children;
		Button button7;
		Button button6 = (button7 = new Button());
		((ISupportInitialize)button6).BeginInit();
		children19.Add(button6);
		Grid.SetColumn(button7, 3);
		button7.Content = "取消全选";
		button7.AddHandler((RoutedEvent)Button.ClickEvent, (Delegate)new EventHandler<RoutedEventArgs>(context.RootObject.BatchClear_Click), RoutingStrategies.Direct | RoutingStrategies.Bubble, false);
		((ISupportInitialize)button7).EndInit();
		((ISupportInitialize)grid15).EndInit();
		Controls children20 = grid11.Children;
		ListBox listBox2;
		ListBox listBox = (listBox2 = new ListBox());
		((ISupportInitialize)listBox).BeginInit();
		children20.Add(listBox);
		ListBox listBox4;
		ListBox listBox3 = (listBox4 = listBox2);
		context.PushParent(listBox4);
		ListBox listBox5 = listBox4;
		listBox5.Name = "BatchGrid";
		element = listBox5;
		context.AvaloniaNameScope.Register("BatchGrid", element);
		Grid.SetRow(listBox5, 3);
		StyledProperty<IBrush?> borderBrushProperty = TemplatedControl.BorderBrushProperty;
		DynamicResourceExtension dynamicResourceExtension2 = new DynamicResourceExtension("PanelBorderBrush");
		context.ProvideTargetProperty = TemplatedControl.BorderBrushProperty;
		BindingBase binding2 = dynamicResourceExtension2.ProvideValue(context);
		context.ProvideTargetProperty = null;
		listBox5.Bind(borderBrushProperty, binding2);
		listBox5.BorderThickness = new Thickness(1.0, 1.0, 1.0, 1.0);
		listBox5.CornerRadius = new CornerRadius(8.0, 8.0, 8.0, 8.0);
		ScrollViewer.SetHorizontalScrollBarVisibility(listBox5, ScrollBarVisibility.Disabled);
		Styles styles = listBox5.Styles;
		Style style = new Style();
		style.Selector = ((Selector?)null).OfType(typeof(ListBoxItem));
		Setter setter = new Setter();
		setter.Property = ContentControl.HorizontalContentAlignmentProperty;
		setter.Value = HorizontalAlignment.Stretch;
		style.Add(setter);
		Setter setter2 = new Setter();
		setter2.Property = TemplatedControl.PaddingProperty;
		setter2.Value = new Thickness(8.0, 4.0, 8.0, 4.0);
		style.Add(setter2);
		styles.Add(style);
		DataTemplate dataTemplate;
		DataTemplate itemTemplate = (dataTemplate = new DataTemplate());
		context.PushParent(dataTemplate);
		dataTemplate.DataType = typeof(BatchRow);
		dataTemplate.Content = XamlIlRuntimeHelpers.DeferredTransformationFactoryV3<Control>((nint)(delegate*<IServiceProvider, object>)(&_________0001_0001_0001_0002.Build_1), context);
		context.PopParent();
		listBox5.ItemTemplate = itemTemplate;
		context.PopParent();
		((ISupportInitialize)listBox3).EndInit();
		Controls children21 = grid11.Children;
		TextBlock textBlock8;
		TextBlock textBlock7 = (textBlock8 = new TextBlock());
		((ISupportInitialize)textBlock7).BeginInit();
		children21.Add(textBlock7);
		Grid.SetRow(textBlock8, 4);
		textBlock8.Name = "BatchStatus";
		element = textBlock8;
		context.AvaloniaNameScope.Register("BatchStatus", element);
		textBlock8.TextWrapping = TextWrapping.Wrap;
		textBlock8.Classes.Add("muted");
		((ISupportInitialize)textBlock8).EndInit();
		Controls children22 = grid11.Children;
		WrapPanel wrapPanel2;
		WrapPanel wrapPanel = (wrapPanel2 = new WrapPanel());
		((ISupportInitialize)wrapPanel).BeginInit();
		children22.Add(wrapPanel);
		Grid.SetRow(wrapPanel2, 5);
		wrapPanel2.HorizontalAlignment = HorizontalAlignment.Right;
		Controls children23 = wrapPanel2.Children;
		Button button9;
		Button button8 = (button9 = new Button());
		((ISupportInitialize)button8).BeginInit();
		children23.Add(button8);
		button9.Content = "保存任务 CSV";
		button9.AddHandler((RoutedEvent)Button.ClickEvent, (Delegate)new EventHandler<RoutedEventArgs>(context.RootObject.SaveBatch_Click), RoutingStrategies.Direct | RoutingStrategies.Bubble, false);
		button9.Margin = new Thickness(0.0, 0.0, 8.0, 5.0);
		((ISupportInitialize)button9).EndInit();
		Controls children24 = wrapPanel2.Children;
		Button button11;
		Button button10 = (button11 = new Button());
		((ISupportInitialize)button10).BeginInit();
		children24.Add(button10);
		button11.Content = "导入 CSV / XLSX";
		button11.AddHandler((RoutedEvent)Button.ClickEvent, (Delegate)new EventHandler<RoutedEventArgs>(context.RootObject.LoadBatch_Click), RoutingStrategies.Direct | RoutingStrategies.Bubble, false);
		button11.Margin = new Thickness(0.0, 0.0, 8.0, 5.0);
		((ISupportInitialize)button11).EndInit();
		Controls children25 = wrapPanel2.Children;
		Button button13;
		Button button12 = (button13 = new Button());
		((ISupportInitialize)button12).BeginInit();
		children25.Add(button12);
		button13.Name = "PreviewBatch";
		element = button13;
		context.AvaloniaNameScope.Register("PreviewBatch", element);
		button13.Content = "预览改动";
		button13.AddHandler((RoutedEvent)Button.ClickEvent, (Delegate)new EventHandler<RoutedEventArgs>(context.RootObject.PreviewBatch_Click), RoutingStrategies.Direct | RoutingStrategies.Bubble, false);
		button13.Margin = new Thickness(0.0, 0.0, 8.0, 5.0);
		((ISupportInitialize)button13).EndInit();
		Controls children26 = wrapPanel2.Children;
		Button button15;
		Button button14 = (button15 = new Button());
		((ISupportInitialize)button14).BeginInit();
		children26.Add(button14);
		button15.Name = "ApplyBatch";
		element = button15;
		context.AvaloniaNameScope.Register("ApplyBatch", element);
		button15.Classes.Add("primary");
		button15.Content = "预览并提交";
		button15.AddHandler((RoutedEvent)Button.ClickEvent, (Delegate)new EventHandler<RoutedEventArgs>(context.RootObject.ApplyBatch_Click), RoutingStrategies.Direct | RoutingStrategies.Bubble, false);
		button15.Margin = new Thickness(0.0, 0.0, 0.0, 5.0);
		((ISupportInitialize)button15).EndInit();
		((ISupportInitialize)wrapPanel2).EndInit();
		context.PopParent();
		((ISupportInitialize)grid10).EndInit();
		context.PopParent();
		((ISupportInitialize)tabItem5).EndInit();
		ItemCollection items15 = tabControl4.Items;
		TabItem tabItem9;
		TabItem tabItem8 = (tabItem9 = new TabItem());
		((ISupportInitialize)tabItem8).BeginInit();
		items15.Add(tabItem8);
		TabItem tabItem10 = (tabItem6 = tabItem9);
		context.PushParent(tabItem6);
		TabItem tabItem11 = tabItem6;
		tabItem11.Header = "引用追踪";
		Grid grid17;
		Grid grid16 = (grid17 = new Grid());
		((ISupportInitialize)grid16).BeginInit();
		tabItem11.Content = grid16;
		Grid grid18 = (grid4 = grid17);
		context.PushParent(grid4);
		Grid grid19 = grid4;
		grid19.Margin = new Thickness(12.0, 12.0, 12.0, 12.0);
		RowDefinitions rowDefinitions4 = new RowDefinitions();
		rowDefinitions4.Capacity = 3;
		rowDefinitions4.Add(new RowDefinition(new GridLength(0.0, GridUnitType.Auto)));
		rowDefinitions4.Add(new RowDefinition(new GridLength(0.0, GridUnitType.Auto)));
		rowDefinitions4.Add(new RowDefinition(new GridLength(1.0, GridUnitType.Star)));
		grid19.RowDefinitions = rowDefinitions4;
		grid19.RowSpacing = 10.0;
		Controls children27 = grid19.Children;
		Grid grid21;
		Grid grid20 = (grid21 = new Grid());
		((ISupportInitialize)grid20).BeginInit();
		children27.Add(grid20);
		ColumnDefinitions columnDefinitions3 = new ColumnDefinitions();
		columnDefinitions3.Capacity = 2;
		columnDefinitions3.Add(new ColumnDefinition(new GridLength(1.0, GridUnitType.Star)));
		columnDefinitions3.Add(new ColumnDefinition(new GridLength(0.0, GridUnitType.Auto)));
		grid21.ColumnDefinitions = columnDefinitions3;
		grid21.ColumnSpacing = 8.0;
		Controls children28 = grid21.Children;
		TextBox textBox15;
		TextBox textBox14 = (textBox15 = new TextBox());
		((ISupportInitialize)textBox14).BeginInit();
		children28.Add(textBox14);
		textBox15.Name = "RefQuery";
		element = textBox15;
		context.AvaloniaNameScope.Register("RefQuery", element);
		textBox15.PlaceholderText = "输入 ID 或名称查找引用";
		((ISupportInitialize)textBox15).EndInit();
		Controls children29 = grid21.Children;
		Button button17;
		Button button16 = (button17 = new Button());
		((ISupportInitialize)button16).BeginInit();
		children29.Add(button16);
		Grid.SetColumn(button17, 1);
		button17.Classes.Add("primary");
		button17.Content = "查找";
		button17.AddHandler((RoutedEvent)Button.ClickEvent, (Delegate)new EventHandler<RoutedEventArgs>(context.RootObject.RefFind_Click), RoutingStrategies.Direct | RoutingStrategies.Bubble, false);
		((ISupportInitialize)button17).EndInit();
		((ISupportInitialize)grid21).EndInit();
		Controls children30 = grid19.Children;
		TextBlock textBlock10;
		TextBlock textBlock9 = (textBlock10 = new TextBlock());
		((ISupportInitialize)textBlock9).BeginInit();
		children30.Add(textBlock9);
		textBlock10.Name = "RefSummary";
		element = textBlock10;
		context.AvaloniaNameScope.Register("RefSummary", element);
		Grid.SetRow(textBlock10, 1);
		textBlock10.Classes.Add("muted");
		((ISupportInitialize)textBlock10).EndInit();
		Controls children31 = grid19.Children;
		ListBox listBox7;
		ListBox listBox6 = (listBox7 = new ListBox());
		((ISupportInitialize)listBox6).BeginInit();
		children31.Add(listBox6);
		ListBox listBox8 = (listBox4 = listBox7);
		context.PushParent(listBox4);
		ListBox listBox9 = listBox4;
		listBox9.Name = "RefResults";
		element = listBox9;
		context.AvaloniaNameScope.Register("RefResults", element);
		Grid.SetRow(listBox9, 2);
		StyledProperty<IBrush?> borderBrushProperty2 = TemplatedControl.BorderBrushProperty;
		DynamicResourceExtension dynamicResourceExtension3 = new DynamicResourceExtension("PanelBorderBrush");
		context.ProvideTargetProperty = TemplatedControl.BorderBrushProperty;
		BindingBase binding3 = dynamicResourceExtension3.ProvideValue(context);
		context.ProvideTargetProperty = null;
		listBox9.Bind(borderBrushProperty2, binding3);
		listBox9.BorderThickness = new Thickness(1.0, 1.0, 1.0, 1.0);
		listBox9.CornerRadius = new CornerRadius(8.0, 8.0, 8.0, 8.0);
		context.PopParent();
		((ISupportInitialize)listBox8).EndInit();
		context.PopParent();
		((ISupportInitialize)grid18).EndInit();
		context.PopParent();
		((ISupportInitialize)tabItem10).EndInit();
		ItemCollection items16 = tabControl4.Items;
		TabItem tabItem13;
		TabItem tabItem12 = (tabItem13 = new TabItem());
		((ISupportInitialize)tabItem12).BeginInit();
		items16.Add(tabItem12);
		TabItem tabItem14 = (tabItem6 = tabItem13);
		context.PushParent(tabItem6);
		TabItem tabItem15 = tabItem6;
		tabItem15.Header = "项目差异对比";
		Grid grid23;
		Grid grid22 = (grid23 = new Grid());
		((ISupportInitialize)grid22).BeginInit();
		tabItem15.Content = grid22;
		Grid grid24 = (grid4 = grid23);
		context.PushParent(grid4);
		Grid grid25 = grid4;
		grid25.Margin = new Thickness(12.0, 12.0, 12.0, 12.0);
		RowDefinitions rowDefinitions5 = new RowDefinitions();
		rowDefinitions5.Capacity = 4;
		rowDefinitions5.Add(new RowDefinition(new GridLength(0.0, GridUnitType.Auto)));
		rowDefinitions5.Add(new RowDefinition(new GridLength(0.0, GridUnitType.Auto)));
		rowDefinitions5.Add(new RowDefinition(new GridLength(0.0, GridUnitType.Auto)));
		rowDefinitions5.Add(new RowDefinition(new GridLength(1.0, GridUnitType.Star)));
		grid25.RowDefinitions = rowDefinitions5;
		grid25.RowSpacing = 10.0;
		Controls children32 = grid25.Children;
		TextBlock textBlock12;
		TextBlock textBlock11 = (textBlock12 = new TextBlock());
		((ISupportInitialize)textBlock11).BeginInit();
		children32.Add(textBlock11);
		textBlock12.TextWrapping = TextWrapping.Wrap;
		textBlock12.Classes.Add("muted");
		textBlock12.Text = "把旧版本项目目录或备份 ZIP 解压后的目录填进来，与当前项目逐文件比对，可导出差异报告。";
		((ISupportInitialize)textBlock12).EndInit();
		Controls children33 = grid25.Children;
		Grid grid27;
		Grid grid26 = (grid27 = new Grid());
		((ISupportInitialize)grid26).BeginInit();
		children33.Add(grid26);
		Grid.SetRow(grid27, 1);
		ColumnDefinitions columnDefinitions4 = new ColumnDefinitions();
		columnDefinitions4.Capacity = 3;
		columnDefinitions4.Add(new ColumnDefinition(new GridLength(80.0, GridUnitType.Pixel)));
		columnDefinitions4.Add(new ColumnDefinition(new GridLength(1.0, GridUnitType.Star)));
		columnDefinitions4.Add(new ColumnDefinition(new GridLength(90.0, GridUnitType.Pixel)));
		grid27.ColumnDefinitions = columnDefinitions4;
		grid27.ColumnSpacing = 8.0;
		Controls children34 = grid27.Children;
		TextBlock textBlock14;
		TextBlock textBlock13 = (textBlock14 = new TextBlock());
		((ISupportInitialize)textBlock13).BeginInit();
		children34.Add(textBlock13);
		Grid.SetColumn(textBlock14, 0);
		textBlock14.Text = "对比目录";
		textBlock14.VerticalAlignment = VerticalAlignment.Center;
		((ISupportInitialize)textBlock14).EndInit();
		Controls children35 = grid27.Children;
		TextBox textBox17;
		TextBox textBox16 = (textBox17 = new TextBox());
		((ISupportInitialize)textBox16).BeginInit();
		children35.Add(textBox16);
		textBox17.Name = "ComparePath";
		element = textBox17;
		context.AvaloniaNameScope.Register("ComparePath", element);
		Grid.SetColumn(textBox17, 1);
		textBox17.VerticalContentAlignment = VerticalAlignment.Center;
		textBox17.PlaceholderText = "旧项目目录或备份解压目录";
		((ISupportInitialize)textBox17).EndInit();
		Controls children36 = grid27.Children;
		Button button19;
		Button button18 = (button19 = new Button());
		((ISupportInitialize)button18).BeginInit();
		children36.Add(button18);
		button19.Name = "PickCompare";
		element = button19;
		context.AvaloniaNameScope.Register("PickCompare", element);
		Grid.SetColumn(button19, 2);
		button19.Content = "选择…";
		button19.AddHandler((RoutedEvent)Button.ClickEvent, (Delegate)new EventHandler<RoutedEventArgs>(context.RootObject.PickCompare_Click), RoutingStrategies.Direct | RoutingStrategies.Bubble, false);
		((ISupportInitialize)button19).EndInit();
		((ISupportInitialize)grid27).EndInit();
		Controls children37 = grid25.Children;
		StackPanel stackPanel4;
		StackPanel stackPanel3 = (stackPanel4 = new StackPanel());
		((ISupportInitialize)stackPanel3).BeginInit();
		children37.Add(stackPanel3);
		Grid.SetRow(stackPanel4, 2);
		stackPanel4.Orientation = Orientation.Horizontal;
		stackPanel4.Spacing = 10.0;
		Controls children38 = stackPanel4.Children;
		Button button21;
		Button button20 = (button21 = new Button());
		((ISupportInitialize)button20).BeginInit();
		children38.Add(button20);
		button21.Name = "RunCompare";
		element = button21;
		context.AvaloniaNameScope.Register("RunCompare", element);
		button21.Classes.Add("primary");
		button21.Content = "开始对比";
		button21.AddHandler((RoutedEvent)Button.ClickEvent, (Delegate)new EventHandler<RoutedEventArgs>(context.RootObject.RunCompare_Click), RoutingStrategies.Direct | RoutingStrategies.Bubble, false);
		((ISupportInitialize)button21).EndInit();
		Controls children39 = stackPanel4.Children;
		Button button23;
		Button button22 = (button23 = new Button());
		((ISupportInitialize)button22).BeginInit();
		children39.Add(button22);
		button23.Name = "ExportDiff";
		element = button23;
		context.AvaloniaNameScope.Register("ExportDiff", element);
		button23.Content = "导出差异报告";
		button23.AddHandler((RoutedEvent)Button.ClickEvent, (Delegate)new EventHandler<RoutedEventArgs>(context.RootObject.ExportDiff_Click), RoutingStrategies.Direct | RoutingStrategies.Bubble, false);
		((ISupportInitialize)button23).EndInit();
		Controls children40 = stackPanel4.Children;
		TextBlock textBlock16;
		TextBlock textBlock15 = (textBlock16 = new TextBlock());
		((ISupportInitialize)textBlock15).BeginInit();
		children40.Add(textBlock15);
		textBlock16.Name = "DiffSummary";
		element = textBlock16;
		context.AvaloniaNameScope.Register("DiffSummary", element);
		textBlock16.Classes.Add("muted");
		textBlock16.VerticalAlignment = VerticalAlignment.Center;
		((ISupportInitialize)textBlock16).EndInit();
		((ISupportInitialize)stackPanel4).EndInit();
		Controls children41 = grid25.Children;
		ListBox listBox11;
		ListBox listBox10 = (listBox11 = new ListBox());
		((ISupportInitialize)listBox10).BeginInit();
		children41.Add(listBox10);
		ListBox listBox12 = (listBox4 = listBox11);
		context.PushParent(listBox4);
		ListBox listBox13 = listBox4;
		listBox13.Name = "DiffResults";
		element = listBox13;
		context.AvaloniaNameScope.Register("DiffResults", element);
		Grid.SetRow(listBox13, 3);
		StyledProperty<IBrush?> borderBrushProperty3 = TemplatedControl.BorderBrushProperty;
		DynamicResourceExtension dynamicResourceExtension4 = new DynamicResourceExtension("PanelBorderBrush");
		context.ProvideTargetProperty = TemplatedControl.BorderBrushProperty;
		BindingBase binding4 = dynamicResourceExtension4.ProvideValue(context);
		context.ProvideTargetProperty = null;
		listBox13.Bind(borderBrushProperty3, binding4);
		listBox13.BorderThickness = new Thickness(1.0, 1.0, 1.0, 1.0);
		listBox13.CornerRadius = new CornerRadius(8.0, 8.0, 8.0, 8.0);
		context.PopParent();
		((ISupportInitialize)listBox12).EndInit();
		context.PopParent();
		((ISupportInitialize)grid24).EndInit();
		context.PopParent();
		((ISupportInitialize)tabItem14).EndInit();
		ItemCollection items17 = tabControl4.Items;
		TabItem tabItem17;
		TabItem tabItem16 = (tabItem17 = new TabItem());
		((ISupportInitialize)tabItem16).BeginInit();
		items17.Add(tabItem16);
		TabItem tabItem18 = (tabItem6 = tabItem17);
		context.PushParent(tabItem6);
		TabItem tabItem19 = tabItem6;
		tabItem19.Header = "封面与插图";
		Grid grid29;
		Grid grid28 = (grid29 = new Grid());
		((ISupportInitialize)grid28).BeginInit();
		tabItem19.Content = grid28;
		Grid grid30 = (grid4 = grid29);
		context.PushParent(grid4);
		Grid grid31 = grid4;
		grid31.Margin = new Thickness(12.0, 12.0, 12.0, 12.0);
		RowDefinitions rowDefinitions6 = new RowDefinitions();
		rowDefinitions6.Capacity = 3;
		rowDefinitions6.Add(new RowDefinition(new GridLength(0.0, GridUnitType.Auto)));
		rowDefinitions6.Add(new RowDefinition(new GridLength(1.0, GridUnitType.Star)));
		rowDefinitions6.Add(new RowDefinition(new GridLength(0.0, GridUnitType.Auto)));
		grid31.RowDefinitions = rowDefinitions6;
		grid31.RowSpacing = 10.0;
		Controls children42 = grid31.Children;
		Grid grid33;
		Grid grid32 = (grid33 = new Grid());
		((ISupportInitialize)grid32).BeginInit();
		children42.Add(grid32);
		ColumnDefinitions columnDefinitions5 = new ColumnDefinitions();
		columnDefinitions5.Capacity = 3;
		columnDefinitions5.Add(new ColumnDefinition(new GridLength(80.0, GridUnitType.Pixel)));
		columnDefinitions5.Add(new ColumnDefinition(new GridLength(1.0, GridUnitType.Star)));
		columnDefinitions5.Add(new ColumnDefinition(new GridLength(90.0, GridUnitType.Pixel)));
		grid33.ColumnDefinitions = columnDefinitions5;
		grid33.ColumnSpacing = 8.0;
		Controls children43 = grid33.Children;
		TextBlock textBlock18;
		TextBlock textBlock17 = (textBlock18 = new TextBlock());
		((ISupportInitialize)textBlock17).BeginInit();
		children43.Add(textBlock17);
		Grid.SetColumn(textBlock18, 0);
		textBlock18.Text = "资源文件";
		textBlock18.VerticalAlignment = VerticalAlignment.Center;
		((ISupportInitialize)textBlock18).EndInit();
		Controls children44 = grid33.Children;
		TextBox textBox19;
		TextBox textBox18 = (textBox19 = new TextBox());
		((ISupportInitialize)textBox18).BeginInit();
		children44.Add(textBox18);
		textBox19.Name = "ArtPath";
		element = textBox19;
		context.AvaloniaNameScope.Register("ArtPath", element);
		Grid.SetColumn(textBox19, 1);
		textBox19.VerticalContentAlignment = VerticalAlignment.Center;
		textBox19.PlaceholderText = "项目中的图片文件（PNG/JPG）";
		((ISupportInitialize)textBox19).EndInit();
		Controls children45 = grid33.Children;
		Button button25;
		Button button24 = (button25 = new Button());
		((ISupportInitialize)button24).BeginInit();
		children45.Add(button24);
		button25.Name = "PickArt";
		element = button25;
		context.AvaloniaNameScope.Register("PickArt", element);
		Grid.SetColumn(button25, 2);
		button25.Content = "选择…";
		button25.AddHandler((RoutedEvent)Button.ClickEvent, (Delegate)new EventHandler<RoutedEventArgs>(context.RootObject.PickArt_Click), RoutingStrategies.Direct | RoutingStrategies.Bubble, false);
		((ISupportInitialize)button25).EndInit();
		((ISupportInitialize)grid33).EndInit();
		Controls children46 = grid31.Children;
		Border border2;
		Border border = (border2 = new Border());
		((ISupportInitialize)border).BeginInit();
		children46.Add(border);
		Border border4;
		Border border3 = (border4 = border2);
		context.PushParent(border4);
		Grid.SetRow(border4, 1);
		StyledProperty<IBrush?> borderBrushProperty4 = Border.BorderBrushProperty;
		DynamicResourceExtension dynamicResourceExtension5 = new DynamicResourceExtension("PanelBorderBrush");
		context.ProvideTargetProperty = Border.BorderBrushProperty;
		BindingBase binding5 = dynamicResourceExtension5.ProvideValue(context);
		context.ProvideTargetProperty = null;
		border4.Bind(borderBrushProperty4, binding5);
		border4.BorderThickness = new Thickness(1.0, 1.0, 1.0, 1.0);
		border4.CornerRadius = new CornerRadius(6.0, 6.0, 6.0, 6.0);
		Image image2;
		Image image = (image2 = new Image());
		((ISupportInitialize)image).BeginInit();
		border4.Child = image;
		image2.Name = "ArtPreview";
		element = image2;
		context.AvaloniaNameScope.Register("ArtPreview", element);
		image2.Stretch = Stretch.Uniform;
		((ISupportInitialize)image2).EndInit();
		context.PopParent();
		((ISupportInitialize)border3).EndInit();
		Controls children47 = grid31.Children;
		WrapPanel wrapPanel4;
		WrapPanel wrapPanel3 = (wrapPanel4 = new WrapPanel());
		((ISupportInitialize)wrapPanel3).BeginInit();
		children47.Add(wrapPanel3);
		Grid.SetRow(wrapPanel4, 2);
		wrapPanel4.Orientation = Orientation.Horizontal;
		Controls children48 = wrapPanel4.Children;
		Button button27;
		Button button26 = (button27 = new Button());
		((ISupportInitialize)button26).BeginInit();
		children48.Add(button26);
		button27.Content = "左转 90°";
		button27.AddHandler((RoutedEvent)Button.ClickEvent, (Delegate)new EventHandler<RoutedEventArgs>(context.RootObject.RotateLeft_Click), RoutingStrategies.Direct | RoutingStrategies.Bubble, false);
		button27.Margin = new Thickness(0.0, 0.0, 8.0, 0.0);
		((ISupportInitialize)button27).EndInit();
		Controls children49 = wrapPanel4.Children;
		Button button29;
		Button button28 = (button29 = new Button());
		((ISupportInitialize)button28).BeginInit();
		children49.Add(button28);
		button29.Content = "右转 90°";
		button29.AddHandler((RoutedEvent)Button.ClickEvent, (Delegate)new EventHandler<RoutedEventArgs>(context.RootObject.RotateRight_Click), RoutingStrategies.Direct | RoutingStrategies.Bubble, false);
		button29.Margin = new Thickness(0.0, 0.0, 8.0, 0.0);
		((ISupportInitialize)button29).EndInit();
		Controls children50 = wrapPanel4.Children;
		Button button31;
		Button button30 = (button31 = new Button());
		((ISupportInitialize)button30).BeginInit();
		children50.Add(button30);
		button31.Content = "水平翻转";
		button31.AddHandler((RoutedEvent)Button.ClickEvent, (Delegate)new EventHandler<RoutedEventArgs>(context.RootObject.FlipH_Click), RoutingStrategies.Direct | RoutingStrategies.Bubble, false);
		button31.Margin = new Thickness(0.0, 0.0, 8.0, 0.0);
		((ISupportInitialize)button31).EndInit();
		Controls children51 = wrapPanel4.Children;
		Button button33;
		Button button32 = (button33 = new Button());
		((ISupportInitialize)button32).BeginInit();
		children51.Add(button32);
		button33.Content = "加标题…";
		button33.AddHandler((RoutedEvent)Button.ClickEvent, (Delegate)new EventHandler<RoutedEventArgs>(context.RootObject.AddTitle_Click), RoutingStrategies.Direct | RoutingStrategies.Bubble, false);
		button33.Margin = new Thickness(0.0, 0.0, 8.0, 0.0);
		((ISupportInitialize)button33).EndInit();
		Controls children52 = wrapPanel4.Children;
		Button button35;
		Button button34 = (button35 = new Button());
		((ISupportInitialize)button34).BeginInit();
		children52.Add(button34);
		button35.Content = "加边框";
		button35.AddHandler((RoutedEvent)Button.ClickEvent, (Delegate)new EventHandler<RoutedEventArgs>(context.RootObject.AddBorder_Click), RoutingStrategies.Direct | RoutingStrategies.Bubble, false);
		button35.Margin = new Thickness(0.0, 0.0, 8.0, 0.0);
		((ISupportInitialize)button35).EndInit();
		Controls children53 = wrapPanel4.Children;
		TextBlock textBlock20;
		TextBlock textBlock19 = (textBlock20 = new TextBlock());
		((ISupportInitialize)textBlock19).BeginInit();
		children53.Add(textBlock19);
		textBlock20.Text = "黑框长度(px)";
		textBlock20.VerticalAlignment = VerticalAlignment.Center;
		textBlock20.Margin = new Thickness(0.0, 0.0, 4.0, 0.0);
		((ISupportInitialize)textBlock20).EndInit();
		Controls children54 = wrapPanel4.Children;
		TextBox textBox21;
		TextBox textBox20 = (textBox21 = new TextBox());
		((ISupportInitialize)textBox20).BeginInit();
		children54.Add(textBox20);
		textBox21.Name = "FrameLength";
		element = textBox21;
		context.AvaloniaNameScope.Register("FrameLength", element);
		textBox21.Width = 80.0;
		textBox21.VerticalContentAlignment = VerticalAlignment.Center;
		textBox21.Text = "36";
		textBox21.Margin = new Thickness(0.0, 0.0, 8.0, 0.0);
		((ISupportInitialize)textBox21).EndInit();
		Controls children55 = wrapPanel4.Children;
		Button button37;
		Button button36 = (button37 = new Button());
		((ISupportInitialize)button36).BeginInit();
		children55.Add(button36);
		button37.Content = "应用黑框";
		button37.AddHandler((RoutedEvent)Button.ClickEvent, (Delegate)new EventHandler<RoutedEventArgs>(context.RootObject.ApplyFrame_Click), RoutingStrategies.Direct | RoutingStrategies.Bubble, false);
		button37.Margin = new Thickness(0.0, 0.0, 8.0, 0.0);
		((ISupportInitialize)button37).EndInit();
		Controls children56 = wrapPanel4.Children;
		Button button39;
		Button button38 = (button39 = new Button());
		((ISupportInitialize)button38).BeginInit();
		children56.Add(button38);
		button39.Classes.Add("primary");
		button39.Content = "保存为新图片";
		button39.AddHandler((RoutedEvent)Button.ClickEvent, (Delegate)new EventHandler<RoutedEventArgs>(context.RootObject.SaveArt_Click), RoutingStrategies.Direct | RoutingStrategies.Bubble, false);
		button39.Margin = new Thickness(0.0, 0.0, 8.0, 0.0);
		((ISupportInitialize)button39).EndInit();
		Controls children57 = wrapPanel4.Children;
		TextBlock textBlock22;
		TextBlock textBlock21 = (textBlock22 = new TextBlock());
		((ISupportInitialize)textBlock21).BeginInit();
		children57.Add(textBlock21);
		textBlock22.Name = "ArtStatus";
		element = textBlock22;
		context.AvaloniaNameScope.Register("ArtStatus", element);
		textBlock22.Classes.Add("muted");
		textBlock22.VerticalAlignment = VerticalAlignment.Center;
		((ISupportInitialize)textBlock22).EndInit();
		((ISupportInitialize)wrapPanel4).EndInit();
		context.PopParent();
		((ISupportInitialize)grid30).EndInit();
		context.PopParent();
		((ISupportInitialize)tabItem18).EndInit();
		ItemCollection items18 = tabControl4.Items;
		TabItem tabItem21;
		TabItem tabItem20 = (tabItem21 = new TabItem());
		((ISupportInitialize)tabItem20).BeginInit();
		items18.Add(tabItem20);
		TabItem tabItem22 = (tabItem6 = tabItem21);
		context.PushParent(tabItem6);
		TabItem tabItem23 = tabItem6;
		tabItem23.Header = "效果预设库";
		Grid grid35;
		Grid grid34 = (grid35 = new Grid());
		((ISupportInitialize)grid34).BeginInit();
		tabItem23.Content = grid34;
		Grid grid36 = (grid4 = grid35);
		context.PushParent(grid4);
		Grid grid37 = grid4;
		grid37.Margin = new Thickness(12.0, 12.0, 12.0, 12.0);
		RowDefinitions rowDefinitions7 = new RowDefinitions();
		rowDefinitions7.Capacity = 4;
		rowDefinitions7.Add(new RowDefinition(new GridLength(0.0, GridUnitType.Auto)));
		rowDefinitions7.Add(new RowDefinition(new GridLength(0.0, GridUnitType.Auto)));
		rowDefinitions7.Add(new RowDefinition(new GridLength(0.0, GridUnitType.Auto)));
		rowDefinitions7.Add(new RowDefinition(new GridLength(1.0, GridUnitType.Star)));
		grid37.RowDefinitions = rowDefinitions7;
		grid37.RowSpacing = 10.0;
		Controls children58 = grid37.Children;
		TextBlock textBlock24;
		TextBlock textBlock23 = (textBlock24 = new TextBlock());
		((ISupportInitialize)textBlock23).BeginInit();
		children58.Add(textBlock23);
		textBlock24.TextWrapping = TextWrapping.Wrap;
		textBlock24.Classes.Add("muted");
		textBlock24.Text = "内置官方书页使用时效果、骰子效果与被动能力预设，随程序保存在 RuinaData/Presets。可检索、查看说明，并快速写入当前编辑的书页或被动。";
		((ISupportInitialize)textBlock24).EndInit();
		Controls children59 = grid37.Children;
		StackPanel stackPanel6;
		StackPanel stackPanel5 = (stackPanel6 = new StackPanel());
		((ISupportInitialize)stackPanel5).BeginInit();
		children59.Add(stackPanel5);
		Grid.SetRow(stackPanel6, 1);
		stackPanel6.Orientation = Orientation.Horizontal;
		stackPanel6.Spacing = 10.0;
		Controls children60 = stackPanel6.Children;
		ComboBox comboBox9;
		ComboBox comboBox8 = (comboBox9 = new ComboBox());
		((ISupportInitialize)comboBox8).BeginInit();
		children60.Add(comboBox8);
		comboBox9.Name = "PresetCategory";
		element = comboBox9;
		context.AvaloniaNameScope.Register("PresetCategory", element);
		comboBox9.Width = 180.0;
		comboBox9.SelectedIndex = 0;
		comboBox9.AddHandler(SelectingItemsControl.SelectionChangedEvent, context.RootObject.PresetCategory_SelectionChanged);
		ItemCollection items19 = comboBox9.Items;
		ComboBoxItem comboBoxItem26;
		ComboBoxItem comboBoxItem25 = (comboBoxItem26 = new ComboBoxItem());
		((ISupportInitialize)comboBoxItem25).BeginInit();
		items19.Add(comboBoxItem25);
		comboBoxItem26.Content = "书页使用时效果";
		((ISupportInitialize)comboBoxItem26).EndInit();
		ItemCollection items20 = comboBox9.Items;
		ComboBoxItem comboBoxItem28;
		ComboBoxItem comboBoxItem27 = (comboBoxItem28 = new ComboBoxItem());
		((ISupportInitialize)comboBoxItem27).BeginInit();
		items20.Add(comboBoxItem27);
		comboBoxItem28.Content = "骰子效果";
		((ISupportInitialize)comboBoxItem28).EndInit();
		ItemCollection items21 = comboBox9.Items;
		ComboBoxItem comboBoxItem30;
		ComboBoxItem comboBoxItem29 = (comboBoxItem30 = new ComboBoxItem());
		((ISupportInitialize)comboBoxItem29).BeginInit();
		items21.Add(comboBoxItem29);
		comboBoxItem30.Content = "被动能力";
		((ISupportInitialize)comboBoxItem30).EndInit();
		ItemCollection items22 = comboBox9.Items;
		ComboBoxItem comboBoxItem32;
		ComboBoxItem comboBoxItem31 = (comboBoxItem32 = new ComboBoxItem());
		((ISupportInitialize)comboBoxItem31).BeginInit();
		items22.Add(comboBoxItem31);
		comboBoxItem32.Content = "全部";
		((ISupportInitialize)comboBoxItem32).EndInit();
		((ISupportInitialize)comboBox9).EndInit();
		Controls children61 = stackPanel6.Children;
		TextBox textBox23;
		TextBox textBox22 = (textBox23 = new TextBox());
		((ISupportInitialize)textBox22).BeginInit();
		children61.Add(textBox22);
		textBox23.Name = "PresetSearch";
		element = textBox23;
		context.AvaloniaNameScope.Register("PresetSearch", element);
		textBox23.Width = 260.0;
		textBox23.VerticalContentAlignment = VerticalAlignment.Center;
		textBox23.PlaceholderText = "搜索名称、说明或脚本类名";
		textBox23.AddHandler(TextBox.TextChangedEvent, context.RootObject.PresetSearch_TextChanged);
		((ISupportInitialize)textBox23).EndInit();
		Controls children62 = stackPanel6.Children;
		Button button41;
		Button button40 = (button41 = new Button());
		((ISupportInitialize)button40).BeginInit();
		children62.Add(button40);
		button41.Classes.Add("primary");
		button41.Content = "打开预设库";
		button41.AddHandler((RoutedEvent)Button.ClickEvent, (Delegate)new EventHandler<RoutedEventArgs>(context.RootObject.OpenPresets_Click), RoutingStrategies.Direct | RoutingStrategies.Bubble, false);
		((ISupportInitialize)button41).EndInit();
		((ISupportInitialize)stackPanel6).EndInit();
		Controls children63 = grid37.Children;
		TextBlock textBlock26;
		TextBlock textBlock25 = (textBlock26 = new TextBlock());
		((ISupportInitialize)textBlock25).BeginInit();
		children63.Add(textBlock25);
		textBlock26.Name = "PresetHint";
		element = textBlock26;
		context.AvaloniaNameScope.Register("PresetHint", element);
		Grid.SetRow(textBlock26, 2);
		textBlock26.Classes.Add("muted");
		textBlock26.Text = "预设库窗口可把条目应用到当前编辑的书页脚本、骰子说明或被动描述。";
		((ISupportInitialize)textBlock26).EndInit();
		Controls children64 = grid37.Children;
		ListBox listBox15;
		ListBox listBox14 = (listBox15 = new ListBox());
		((ISupportInitialize)listBox14).BeginInit();
		children64.Add(listBox14);
		ListBox listBox16 = (listBox4 = listBox15);
		context.PushParent(listBox4);
		ListBox listBox17 = listBox4;
		listBox17.Name = "PresetList";
		element = listBox17;
		context.AvaloniaNameScope.Register("PresetList", element);
		Grid.SetRow(listBox17, 3);
		StyledProperty<IBrush?> borderBrushProperty5 = TemplatedControl.BorderBrushProperty;
		DynamicResourceExtension dynamicResourceExtension6 = new DynamicResourceExtension("PanelBorderBrush");
		context.ProvideTargetProperty = TemplatedControl.BorderBrushProperty;
		BindingBase binding6 = dynamicResourceExtension6.ProvideValue(context);
		context.ProvideTargetProperty = null;
		listBox17.Bind(borderBrushProperty5, binding6);
		listBox17.BorderThickness = new Thickness(1.0, 1.0, 1.0, 1.0);
		listBox17.CornerRadius = new CornerRadius(8.0, 8.0, 8.0, 8.0);
		ScrollViewer.SetHorizontalScrollBarVisibility(listBox17, ScrollBarVisibility.Disabled);
		context.PopParent();
		((ISupportInitialize)listBox16).EndInit();
		context.PopParent();
		((ISupportInitialize)grid36).EndInit();
		context.PopParent();
		((ISupportInitialize)tabItem22).EndInit();
		context.PopParent();
		((ISupportInitialize)tabControl3).EndInit();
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
	private static void _0021XamlIlPopulateTrampoline(V10PanelWindow P_0)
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
