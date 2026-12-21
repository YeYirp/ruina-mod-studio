using System;
using System.CodeDom.Compiler;
using System.Collections.Generic;
using System.ComponentModel;
using System.Diagnostics.CodeAnalysis;
using System.Linq;
using System.Runtime.CompilerServices;
using Avalonia;
using Avalonia.Controls;
using Avalonia.Controls.Primitives;
using Avalonia.Data;
using Avalonia.Input;
using Avalonia.Input.Platform;
using Avalonia.Interactivity;
using Avalonia.Layout;
using Avalonia.Markup.Xaml;
using Avalonia.Markup.Xaml.MarkupExtensions;
using Avalonia.Markup.Xaml.XamlIl.Runtime;
using Avalonia.Media;
using CompiledAvaloniaXaml;
using RuinaModStudio.Models;
using RuinaModStudio.Services;

namespace RuinaModStudio.Views;

public class EffectPresetWindow : Window
{
	private readonly string? _initialCategory;

	private List<EffectPreset> _visible = new List<EffectPreset>();

	private EffectPreset? _selected;

	private bool _loaded;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal ComboBox CategoryBox;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal TextBox SearchBox;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Button ReloadButton;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal ListBox PresetBox;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal TextBlock DetailName;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal TextBlock DetailCategory;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal TextBlock DetailDescription;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal TextBox DetailScript;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal TextBlock DetailSource;

	[CompilerGenerated]
	private static Action<object> _0021XamlIlPopulateOverride = null;

	public EffectPresetWindow()
		: this(null)
	{
	}

	public EffectPresetWindow(string? category)
	{
		InitializeComponent();
		_initialCategory = category;
		ComboBox categoryBox = CategoryBox;
		categoryBox.SelectedIndex = ((category == "dice") ? 1 : ((category == "passive") ? 2 : 0));
		Loaded += (object? _, RoutedEventArgs _) =>
		{
			_loaded = true;
			Refresh();
		};
	}

	private void Refresh()
	{
		if (_loaded && SearchBox != null && PresetBox != null && CategoryBox != null)
		{
			string q = SearchBox.Text?.Trim() ?? "";
			string category = CategoryBox.SelectedIndex switch
			{
				0 => "page", 
				1 => "dice", 
				2 => "passive", 
				_ => "", 
			};
			_visible = (from p in EffectPresetService.All
				where category.Length == 0 || p.Category == category
				where q.Length == 0 || p.Name.Contains(q, StringComparison.OrdinalIgnoreCase) || p.Description.Contains(q, StringComparison.OrdinalIgnoreCase) || p.Script.Contains(q, StringComparison.OrdinalIgnoreCase)
				select p).ToList();
			PresetBox.ItemsSource = _visible.Select((EffectPreset p) => EffectPresetService.CategoryName(p.Category) + " · " + p.Name).ToList();
		}
	}

	private void CategoryBox_SelectionChanged(object? sender, SelectionChangedEventArgs e)
	{
		Refresh();
	}

	private void SearchBox_TextChanged(object? sender, TextChangedEventArgs e)
	{
		Refresh();
	}

	private void ReloadButton_Click(object? sender, RoutedEventArgs e)
	{
		EffectPresetService.Reload();
		Refresh();
	}

	private void PresetBox_SelectionChanged(object? sender, SelectionChangedEventArgs e)
	{
		if (PresetBox.SelectedIndex >= 0 && PresetBox.SelectedIndex < _visible.Count)
		{
			_selected = _visible[PresetBox.SelectedIndex];
			DetailName.Text = _selected.Name;
			DetailCategory.Text = EffectPresetService.CategoryName(_selected.Category);
			DetailDescription.Text = _selected.Description;
			DetailScript.Text = _selected.Script;
			DetailSource.Text = "来源：" + _selected.Source + "。脚本名可直接写入 CardInfo.xml / PassiveList.xml 的 Script 字段；描述需同步写入本地化文件。";
		}
	}

	private void Apply_Click(object? sender, RoutedEventArgs e)
	{
		Close(_selected);
	}

	private async void Copy_Click(object? sender, RoutedEventArgs e)
	{
		if (_selected != null && Clipboard != null)
		{
			await Clipboard.SetValueAsync(DataFormat.Text, _selected.Script);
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
		CategoryBox = ((nameScope != null) ? nameScope.Find<ComboBox>("CategoryBox") : null);
		SearchBox = ((nameScope != null) ? nameScope.Find<TextBox>("SearchBox") : null);
		ReloadButton = ((nameScope != null) ? nameScope.Find<Button>("ReloadButton") : null);
		PresetBox = ((nameScope != null) ? nameScope.Find<ListBox>("PresetBox") : null);
		DetailName = ((nameScope != null) ? nameScope.Find<TextBlock>("DetailName") : null);
		DetailCategory = ((nameScope != null) ? nameScope.Find<TextBlock>("DetailCategory") : null);
		DetailDescription = ((nameScope != null) ? nameScope.Find<TextBlock>("DetailDescription") : null);
		DetailScript = ((nameScope != null) ? nameScope.Find<TextBox>("DetailScript") : null);
		DetailSource = ((nameScope != null) ? nameScope.Find<TextBlock>("DetailSource") : null);
	}

	[CompilerGenerated]
	private static void _0021XamlIlPopulate(IServiceProvider P_0, EffectPresetWindow P_1)
	{
		XamlIlContext.Context<EffectPresetWindow> context = new XamlIlContext.Context<EffectPresetWindow>(P_0, new object[1] { _0021AvaloniaResources.NamespaceInfo_003A_002FViews_002FEffectPresetWindow_002Eaxaml.Singleton }, "avares://RuinaModStudio/Views/EffectPresetWindow.axaml")
		{
			RootObject = P_1,
			IntermediateRoot = P_1
		};
		((ISupportInitialize)P_1).BeginInit();
		context.PushParent(P_1);
		P_1.Title = "官方效果预设库";
		P_1.Width = 880.0;
		P_1.Height = 620.0;
		P_1.MinWidth = 680.0;
		P_1.MinHeight = 420.0;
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
		rowDefinitions.Capacity = 3;
		rowDefinitions.Add(new RowDefinition(new GridLength(0.0, GridUnitType.Auto)));
		rowDefinitions.Add(new RowDefinition(new GridLength(0.0, GridUnitType.Auto)));
		rowDefinitions.Add(new RowDefinition(new GridLength(1.0, GridUnitType.Star)));
		grid5.RowDefinitions = rowDefinitions;
		grid5.RowSpacing = 10.0;
		Controls children = grid5.Children;
		TextBlock textBlock2;
		TextBlock textBlock = (textBlock2 = new TextBlock());
		((ISupportInitialize)textBlock).BeginInit();
		children.Add(textBlock);
		textBlock2.Text = "效果预设库  ·  官方风格";
		textBlock2.FontSize = 17.0;
		textBlock2.FontWeight = FontWeight.DemiBold;
		((ISupportInitialize)textBlock2).EndInit();
		Controls children2 = grid5.Children;
		Grid grid7;
		Grid grid6 = (grid7 = new Grid());
		((ISupportInitialize)grid6).BeginInit();
		children2.Add(grid6);
		Grid.SetRow(grid7, 1);
		ColumnDefinitions columnDefinitions = new ColumnDefinitions();
		columnDefinitions.Capacity = 3;
		columnDefinitions.Add(new ColumnDefinition(new GridLength(170.0, GridUnitType.Pixel)));
		columnDefinitions.Add(new ColumnDefinition(new GridLength(1.0, GridUnitType.Star)));
		columnDefinitions.Add(new ColumnDefinition(new GridLength(110.0, GridUnitType.Pixel)));
		grid7.ColumnDefinitions = columnDefinitions;
		grid7.ColumnSpacing = 8.0;
		Controls children3 = grid7.Children;
		ComboBox comboBox2;
		ComboBox comboBox = (comboBox2 = new ComboBox());
		((ISupportInitialize)comboBox).BeginInit();
		children3.Add(comboBox);
		comboBox2.Name = "CategoryBox";
		object element = comboBox2;
		context.AvaloniaNameScope.Register("CategoryBox", element);
		comboBox2.SelectedIndex = 0;
		comboBox2.AddHandler(SelectingItemsControl.SelectionChangedEvent, context.RootObject.CategoryBox_SelectionChanged);
		ItemCollection items = comboBox2.Items;
		ComboBoxItem comboBoxItem2;
		ComboBoxItem comboBoxItem = (comboBoxItem2 = new ComboBoxItem());
		((ISupportInitialize)comboBoxItem).BeginInit();
		items.Add(comboBoxItem);
		comboBoxItem2.Content = "书页使用时效果";
		((ISupportInitialize)comboBoxItem2).EndInit();
		ItemCollection items2 = comboBox2.Items;
		ComboBoxItem comboBoxItem4;
		ComboBoxItem comboBoxItem3 = (comboBoxItem4 = new ComboBoxItem());
		((ISupportInitialize)comboBoxItem3).BeginInit();
		items2.Add(comboBoxItem3);
		comboBoxItem4.Content = "骰子效果";
		((ISupportInitialize)comboBoxItem4).EndInit();
		ItemCollection items3 = comboBox2.Items;
		ComboBoxItem comboBoxItem6;
		ComboBoxItem comboBoxItem5 = (comboBoxItem6 = new ComboBoxItem());
		((ISupportInitialize)comboBoxItem5).BeginInit();
		items3.Add(comboBoxItem5);
		comboBoxItem6.Content = "被动能力";
		((ISupportInitialize)comboBoxItem6).EndInit();
		ItemCollection items4 = comboBox2.Items;
		ComboBoxItem comboBoxItem8;
		ComboBoxItem comboBoxItem7 = (comboBoxItem8 = new ComboBoxItem());
		((ISupportInitialize)comboBoxItem7).BeginInit();
		items4.Add(comboBoxItem7);
		comboBoxItem8.Content = "全部";
		((ISupportInitialize)comboBoxItem8).EndInit();
		((ISupportInitialize)comboBox2).EndInit();
		Controls children4 = grid7.Children;
		TextBox textBox2;
		TextBox textBox = (textBox2 = new TextBox());
		((ISupportInitialize)textBox).BeginInit();
		children4.Add(textBox);
		textBox2.Name = "SearchBox";
		element = textBox2;
		context.AvaloniaNameScope.Register("SearchBox", element);
		Grid.SetColumn(textBox2, 1);
		textBox2.VerticalContentAlignment = VerticalAlignment.Center;
		textBox2.PlaceholderText = "搜索名称 / 说明 / 脚本类名";
		textBox2.AddHandler(TextBox.TextChangedEvent, context.RootObject.SearchBox_TextChanged);
		((ISupportInitialize)textBox2).EndInit();
		Controls children5 = grid7.Children;
		Button button2;
		Button button = (button2 = new Button());
		((ISupportInitialize)button).BeginInit();
		children5.Add(button);
		button2.Name = "ReloadButton";
		element = button2;
		context.AvaloniaNameScope.Register("ReloadButton", element);
		Grid.SetColumn(button2, 2);
		button2.Content = "重新载入";
		button2.AddHandler((RoutedEvent)Button.ClickEvent, (Delegate)new EventHandler<RoutedEventArgs>(context.RootObject.ReloadButton_Click), RoutingStrategies.Direct | RoutingStrategies.Bubble, false);
		((ISupportInitialize)button2).EndInit();
		((ISupportInitialize)grid7).EndInit();
		Controls children6 = grid5.Children;
		Grid grid9;
		Grid grid8 = (grid9 = new Grid());
		((ISupportInitialize)grid8).BeginInit();
		children6.Add(grid8);
		Grid grid10 = (grid4 = grid9);
		context.PushParent(grid4);
		Grid grid11 = grid4;
		Grid.SetRow(grid11, 2);
		ColumnDefinitions columnDefinitions2 = new ColumnDefinitions();
		columnDefinitions2.Capacity = 2;
		columnDefinitions2.Add(new ColumnDefinition(new GridLength(360.0, GridUnitType.Pixel)));
		columnDefinitions2.Add(new ColumnDefinition(new GridLength(1.0, GridUnitType.Star)));
		grid11.ColumnDefinitions = columnDefinitions2;
		grid11.ColumnSpacing = 12.0;
		Controls children7 = grid11.Children;
		ListBox listBox2;
		ListBox listBox = (listBox2 = new ListBox());
		((ISupportInitialize)listBox).BeginInit();
		children7.Add(listBox);
		ListBox listBox4;
		ListBox listBox3 = (listBox4 = listBox2);
		context.PushParent(listBox4);
		listBox4.Name = "PresetBox";
		element = listBox4;
		context.AvaloniaNameScope.Register("PresetBox", element);
		StyledProperty<IBrush?> borderBrushProperty = TemplatedControl.BorderBrushProperty;
		DynamicResourceExtension dynamicResourceExtension2 = new DynamicResourceExtension("PanelBorderBrush");
		context.ProvideTargetProperty = TemplatedControl.BorderBrushProperty;
		BindingBase binding2 = dynamicResourceExtension2.ProvideValue(context);
		context.ProvideTargetProperty = null;
		listBox4.Bind(borderBrushProperty, binding2);
		listBox4.BorderThickness = new Thickness(1.0, 1.0, 1.0, 1.0);
		listBox4.CornerRadius = new CornerRadius(8.0, 8.0, 8.0, 8.0);
		ScrollViewer.SetHorizontalScrollBarVisibility(listBox4, ScrollBarVisibility.Disabled);
		listBox4.AddHandler(SelectingItemsControl.SelectionChangedEvent, context.RootObject.PresetBox_SelectionChanged);
		context.PopParent();
		((ISupportInitialize)listBox3).EndInit();
		Controls children8 = grid11.Children;
		Border border2;
		Border border = (border2 = new Border());
		((ISupportInitialize)border).BeginInit();
		children8.Add(border);
		Border border4;
		Border border3 = (border4 = border2);
		context.PushParent(border4);
		StyledProperty<IBrush?> borderBrushProperty2 = Border.BorderBrushProperty;
		DynamicResourceExtension dynamicResourceExtension3 = new DynamicResourceExtension("PanelBorderBrush");
		context.ProvideTargetProperty = Border.BorderBrushProperty;
		BindingBase binding3 = dynamicResourceExtension3.ProvideValue(context);
		context.ProvideTargetProperty = null;
		border4.Bind(borderBrushProperty2, binding3);
		border4.BorderThickness = new Thickness(1.0, 1.0, 1.0, 1.0);
		border4.CornerRadius = new CornerRadius(8.0, 8.0, 8.0, 8.0);
		border4.Padding = new Thickness(16.0, 16.0, 16.0, 16.0);
		StyledProperty<IBrush?> backgroundProperty2 = Border.BackgroundProperty;
		DynamicResourceExtension dynamicResourceExtension4 = new DynamicResourceExtension("PanelBrush");
		context.ProvideTargetProperty = Border.BackgroundProperty;
		BindingBase binding4 = dynamicResourceExtension4.ProvideValue(context);
		context.ProvideTargetProperty = null;
		border4.Bind(backgroundProperty2, binding4);
		StackPanel stackPanel2;
		StackPanel stackPanel = (stackPanel2 = new StackPanel());
		((ISupportInitialize)stackPanel).BeginInit();
		border4.Child = stackPanel;
		stackPanel2.Spacing = 10.0;
		Controls children9 = stackPanel2.Children;
		TextBlock textBlock4;
		TextBlock textBlock3 = (textBlock4 = new TextBlock());
		((ISupportInitialize)textBlock3).BeginInit();
		children9.Add(textBlock3);
		textBlock4.Name = "DetailName";
		element = textBlock4;
		context.AvaloniaNameScope.Register("DetailName", element);
		textBlock4.FontSize = 16.0;
		textBlock4.FontWeight = FontWeight.DemiBold;
		textBlock4.Text = "选择一个预设查看详情";
		((ISupportInitialize)textBlock4).EndInit();
		Controls children10 = stackPanel2.Children;
		TextBlock textBlock6;
		TextBlock textBlock5 = (textBlock6 = new TextBlock());
		((ISupportInitialize)textBlock5).BeginInit();
		children10.Add(textBlock5);
		textBlock6.Name = "DetailCategory";
		element = textBlock6;
		context.AvaloniaNameScope.Register("DetailCategory", element);
		textBlock6.Classes.Add("muted");
		textBlock6.Classes.Add("small");
		((ISupportInitialize)textBlock6).EndInit();
		Controls children11 = stackPanel2.Children;
		TextBlock textBlock8;
		TextBlock textBlock7 = (textBlock8 = new TextBlock());
		((ISupportInitialize)textBlock7).BeginInit();
		children11.Add(textBlock7);
		textBlock8.Name = "DetailDescription";
		element = textBlock8;
		context.AvaloniaNameScope.Register("DetailDescription", element);
		textBlock8.TextWrapping = TextWrapping.Wrap;
		((ISupportInitialize)textBlock8).EndInit();
		Controls children12 = stackPanel2.Children;
		TextBlock textBlock10;
		TextBlock textBlock9 = (textBlock10 = new TextBlock());
		((ISupportInitialize)textBlock9).BeginInit();
		children12.Add(textBlock9);
		textBlock10.Text = "脚本 / 本地化 ID";
		textBlock10.FontSize = 13.0;
		textBlock10.FontWeight = FontWeight.DemiBold;
		((ISupportInitialize)textBlock10).EndInit();
		Controls children13 = stackPanel2.Children;
		TextBox textBox5;
		TextBox textBox4 = (textBox5 = new TextBox());
		((ISupportInitialize)textBox4).BeginInit();
		children13.Add(textBox4);
		textBox5.Name = "DetailScript";
		element = textBox5;
		context.AvaloniaNameScope.Register("DetailScript", element);
		textBox5.IsReadOnly = true;
		textBox5.FontFamily = new FontFamily(((IUriContext)context).BaseUri, "Consolas");
		textBox5.TextWrapping = TextWrapping.Wrap;
		ScrollViewer.SetHorizontalScrollBarVisibility(textBox5, ScrollBarVisibility.Disabled);
		((ISupportInitialize)textBox5).EndInit();
		Controls children14 = stackPanel2.Children;
		TextBlock textBlock12;
		TextBlock textBlock11 = (textBlock12 = new TextBlock());
		((ISupportInitialize)textBlock11).BeginInit();
		children14.Add(textBlock11);
		textBlock12.Name = "DetailSource";
		element = textBlock12;
		context.AvaloniaNameScope.Register("DetailSource", element);
		textBlock12.Classes.Add("muted");
		textBlock12.Classes.Add("small");
		textBlock12.TextWrapping = TextWrapping.Wrap;
		((ISupportInitialize)textBlock12).EndInit();
		Controls children15 = stackPanel2.Children;
		StackPanel stackPanel4;
		StackPanel stackPanel3 = (stackPanel4 = new StackPanel());
		((ISupportInitialize)stackPanel3).BeginInit();
		children15.Add(stackPanel3);
		stackPanel4.Orientation = Orientation.Horizontal;
		stackPanel4.Spacing = 10.0;
		stackPanel4.Margin = new Thickness(0.0, 8.0, 0.0, 0.0);
		Controls children16 = stackPanel4.Children;
		Button button5;
		Button button4 = (button5 = new Button());
		((ISupportInitialize)button4).BeginInit();
		children16.Add(button4);
		button5.Classes.Add("primary");
		button5.Content = "应用此预设";
		button5.AddHandler((RoutedEvent)Button.ClickEvent, (Delegate)new EventHandler<RoutedEventArgs>(context.RootObject.Apply_Click), RoutingStrategies.Direct | RoutingStrategies.Bubble, false);
		((ISupportInitialize)button5).EndInit();
		Controls children17 = stackPanel4.Children;
		Button button7;
		Button button6 = (button7 = new Button());
		((ISupportInitialize)button6).BeginInit();
		children17.Add(button6);
		button7.Content = "复制脚本名";
		button7.AddHandler((RoutedEvent)Button.ClickEvent, (Delegate)new EventHandler<RoutedEventArgs>(context.RootObject.Copy_Click), RoutingStrategies.Direct | RoutingStrategies.Bubble, false);
		((ISupportInitialize)button7).EndInit();
		((ISupportInitialize)stackPanel4).EndInit();
		((ISupportInitialize)stackPanel2).EndInit();
		context.PopParent();
		((ISupportInitialize)border3).EndInit();
		context.PopParent();
		((ISupportInitialize)grid10).EndInit();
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
	private static void _0021XamlIlPopulateTrampoline(EffectPresetWindow P_0)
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
