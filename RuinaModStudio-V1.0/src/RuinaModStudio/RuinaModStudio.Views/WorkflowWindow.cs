using System;
using System.CodeDom.Compiler;
using System.Collections.Generic;
using System.ComponentModel;
using System.Diagnostics.CodeAnalysis;
using System.Linq;
using System.Runtime.CompilerServices;
using Avalonia;
using Avalonia.Automation;
using Avalonia.Controls;
using Avalonia.Controls.Primitives;
using Avalonia.Data;
using Avalonia.Input;
using Avalonia.Interactivity;
using Avalonia.Layout;
using Avalonia.Markup.Xaml.MarkupExtensions;
using Avalonia.Markup.Xaml.XamlIl.Runtime;
using Avalonia.Media;
using CompiledAvaloniaXaml;
using RuinaModStudio.Services;

namespace RuinaModStudio.Views;

public class WorkflowWindow : Window
{
	private readonly WorkflowTopic[] _available;

	private readonly IReadOnlyDictionary<string, string> _pages;

	private readonly string _current;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal TextBlock Count;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal TextBox Query;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal ComboBox Scope;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Button Reset;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal ListBox Topics;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal TextBlock Empty;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal ScrollViewer Detail;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal TextBlock Location;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal TextBlock Heading;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal SelectableTextBlock Steps;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal SelectableTextBlock Output;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal TextBlock Limit;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Expander Evidence;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal SelectableTextBlock Member;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal SelectableTextBlock Sample;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Button Dismiss;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Button Go;

	[CompilerGenerated]
	private static Action<object> _0021XamlIlPopulateOverride = null;

	public WorkflowWindow()
		: this("dashboard", new Dictionary<string, string>(), (string _) => false)
	{
	}

	internal WorkflowWindow(string current, IReadOnlyDictionary<string, string> pages, Func<string, bool> enabled)
	{
		WorkflowWindow workflowWindow = this;
		InitializeComponent();
		_current = current;
		_pages = pages;
		_available = WorkflowTopic.All.Where((WorkflowTopic item) => item.Available(enabled)).ToArray();
		Query.TextChanged += (object? _, TextChangedEventArgs _) =>
		{
			workflowWindow.Filter();
		};
		Scope.SelectionChanged += (object? _, SelectionChangedEventArgs _) =>
		{
			workflowWindow.Filter();
		};
		Topics.SelectionChanged += (object? _, SelectionChangedEventArgs _) =>
		{
			workflowWindow.Display();
		};
		Reset.Click += (object? _, RoutedEventArgs _) =>
		{
			workflowWindow.Query.Text = "";
			workflowWindow.Scope.SelectedIndex = 0;
			workflowWindow.Query.Focus();
		};
		Dismiss.Click += (object? _, RoutedEventArgs _) =>
		{
			workflowWindow.Close();
		};
		Go.Click += (object? _, RoutedEventArgs _) =>
		{
			workflowWindow.Navigate();
		};
		Topics.DoubleTapped += (object? _, TappedEventArgs _) =>
		{
			workflowWindow.Navigate();
		};
		Query.KeyDown += OnEnter;
		Topics.KeyDown += OnEnter;
		Opened += (object? _, EventArgs _) =>
		{
			workflowWindow.Query.Focus();
		};
		Filter();
	}

	private void OnEnter(object? sender, KeyEventArgs e)
	{
		if (e.Key == Key.Return)
		{
			e.Handled = true;
			Navigate();
		}
	}

	private void Navigate()
	{
		if (Topics.SelectedItem is WorkflowTopic dialogResult)
		{
			Close(dialogResult);
		}
	}

	private void Filter()
	{
		string[] terms = (Query.Text ?? "").Split((char[]?)null, StringSplitOptions.RemoveEmptyEntries);
		WorkflowTopic[] array = (from t in _available
			where Scope.SelectedIndex switch
			{
				1 => t.Member != null, 
				2 => t.Member == null, 
				_ => true, 
			} && t.Matches(terms, _pages[t.Page])
			orderby terms.Count((string term) => t.Title.Contains(term, StringComparison.OrdinalIgnoreCase)) descending, t.Page == _current descending
			select t).ToArray();
		Count.Text = $"找到 {array.Length} 项   /   已开启 {_available.Length} 项";
		Topics.ItemsSource = array;
		Topics.SelectedItem = array.FirstOrDefault();
		if (Topics.SelectedIndex >= 0)
		{
			Topics.ScrollIntoView(Topics.SelectedIndex);
		}
		Display();
	}

	private void Display()
	{
		WorkflowTopic workflowTopic = Topics.SelectedItem as WorkflowTopic;
		Button go = Go;
		bool isEnabled = (Detail.IsVisible = workflowTopic != null);
		go.IsEnabled = isEnabled;
		Empty.IsVisible = workflowTopic == null;
		Evidence.IsExpanded = false;
		Detail.Offset = default;
		if (!(workflowTopic == null))
		{
			string text = workflowTopic.Route(_pages[workflowTopic.Page]);
			Location.Text = ((workflowTopic.Member == null) ? "本工具扩展" : "官方功能对照") + "    /    " + text;
			Heading.Text = workflowTopic.Title;
			Steps.Text = workflowTopic.Steps;
			Output.Text = workflowTopic.Output;
			Limit.Text = workflowTopic.Limit;
			Evidence.IsVisible = workflowTopic.Member != null;
			Member.Text = workflowTopic.Member;
			Sample.Text = workflowTopic.Sample?.Replace("#", "\n") ?? "暂无直接对应的样例字段。";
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
		Count = ((nameScope != null) ? nameScope.Find<TextBlock>("Count") : null);
		Query = ((nameScope != null) ? nameScope.Find<TextBox>("Query") : null);
		Scope = ((nameScope != null) ? nameScope.Find<ComboBox>("Scope") : null);
		Reset = ((nameScope != null) ? nameScope.Find<Button>("Reset") : null);
		Topics = ((nameScope != null) ? nameScope.Find<ListBox>("Topics") : null);
		Empty = ((nameScope != null) ? nameScope.Find<TextBlock>("Empty") : null);
		Detail = ((nameScope != null) ? nameScope.Find<ScrollViewer>("Detail") : null);
		Location = ((nameScope != null) ? nameScope.Find<TextBlock>("Location") : null);
		Heading = ((nameScope != null) ? nameScope.Find<TextBlock>("Heading") : null);
		Steps = ((nameScope != null) ? nameScope.Find<SelectableTextBlock>("Steps") : null);
		Output = ((nameScope != null) ? nameScope.Find<SelectableTextBlock>("Output") : null);
		Limit = ((nameScope != null) ? nameScope.Find<TextBlock>("Limit") : null);
		Evidence = ((nameScope != null) ? nameScope.Find<Expander>("Evidence") : null);
		Member = ((nameScope != null) ? nameScope.Find<SelectableTextBlock>("Member") : null);
		Sample = ((nameScope != null) ? nameScope.Find<SelectableTextBlock>("Sample") : null);
		Dismiss = ((nameScope != null) ? nameScope.Find<Button>("Dismiss") : null);
		Go = ((nameScope != null) ? nameScope.Find<Button>("Go") : null);
	}

	[CompilerGenerated]
	private static void _0021XamlIlPopulate(IServiceProvider P_0, WorkflowWindow P_1)
	{
		XamlIlContext.Context<WorkflowWindow> context = new XamlIlContext.Context<WorkflowWindow>(P_0, new object[1] { _0021AvaloniaResources.NamespaceInfo_003A_002FViews_002FWorkflowWindow_002Eaxaml.Singleton }, "avares://RuinaModStudio/Views/WorkflowWindow.axaml")
		{
			RootObject = P_1,
			IntermediateRoot = P_1
		};
		((ISupportInitialize)P_1).BeginInit();
		context.PushParent(P_1);
		P_1.Title = "制作流程对照";
		P_1.Width = 920.0;
		P_1.Height = 620.0;
		P_1.MinWidth = 680.0;
		P_1.MinHeight = 450.0;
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
		RowDefinitions rowDefinitions = new RowDefinitions();
		rowDefinitions.Capacity = 4;
		rowDefinitions.Add(new RowDefinition(new GridLength(0.0, GridUnitType.Auto)));
		rowDefinitions.Add(new RowDefinition(new GridLength(0.0, GridUnitType.Auto)));
		rowDefinitions.Add(new RowDefinition(new GridLength(1.0, GridUnitType.Star)));
		rowDefinitions.Add(new RowDefinition(new GridLength(0.0, GridUnitType.Auto)));
		grid5.RowDefinitions = rowDefinitions;
		grid5.Margin = new Thickness(22.0, 18.0, 22.0, 18.0);
		grid5.RowSpacing = 14.0;
		Controls children = grid5.Children;
		Grid grid7;
		Grid grid6 = (grid7 = new Grid());
		((ISupportInitialize)grid6).BeginInit();
		children.Add(grid6);
		ColumnDefinitions columnDefinitions = new ColumnDefinitions();
		columnDefinitions.Capacity = 2;
		columnDefinitions.Add(new ColumnDefinition(new GridLength(1.0, GridUnitType.Star)));
		columnDefinitions.Add(new ColumnDefinition(new GridLength(0.0, GridUnitType.Auto)));
		grid7.ColumnDefinitions = columnDefinitions;
		Controls children2 = grid7.Children;
		TextBlock textBlock2;
		TextBlock textBlock = (textBlock2 = new TextBlock());
		((ISupportInitialize)textBlock).BeginInit();
		children2.Add(textBlock);
		textBlock2.Text = "制作流程对照";
		textBlock2.FontSize = 22.0;
		textBlock2.FontWeight = FontWeight.DemiBold;
		((ISupportInitialize)textBlock2).EndInit();
		Controls children3 = grid7.Children;
		TextBlock textBlock4;
		TextBlock textBlock3 = (textBlock4 = new TextBlock());
		((ISupportInitialize)textBlock3).BeginInit();
		children3.Add(textBlock3);
		textBlock4.Name = "Count";
		object element = textBlock4;
		context.AvaloniaNameScope.Register("Count", element);
		Grid.SetColumn(textBlock4, 1);
		textBlock4.Classes.Add("muted");
		textBlock4.VerticalAlignment = VerticalAlignment.Center;
		((ISupportInitialize)textBlock4).EndInit();
		((ISupportInitialize)grid7).EndInit();
		Controls children4 = grid5.Children;
		Grid grid9;
		Grid grid8 = (grid9 = new Grid());
		((ISupportInitialize)grid8).BeginInit();
		children4.Add(grid8);
		Grid.SetRow(grid9, 1);
		ColumnDefinitions columnDefinitions2 = new ColumnDefinitions();
		columnDefinitions2.Capacity = 3;
		columnDefinitions2.Add(new ColumnDefinition(new GridLength(1.0, GridUnitType.Star)));
		columnDefinitions2.Add(new ColumnDefinition(new GridLength(0.0, GridUnitType.Auto)));
		columnDefinitions2.Add(new ColumnDefinition(new GridLength(0.0, GridUnitType.Auto)));
		grid9.ColumnDefinitions = columnDefinitions2;
		grid9.ColumnSpacing = 10.0;
		Controls children5 = grid9.Children;
		TextBox textBox2;
		TextBox textBox = (textBox2 = new TextBox());
		((ISupportInitialize)textBox).BeginInit();
		children5.Add(textBox);
		textBox2.Name = "Query";
		element = textBox2;
		context.AvaloniaNameScope.Register("Query", element);
		textBox2.PlaceholderText = "搜索任务、参数或文件名，如「波次 司书」";
		AutomationProperties.SetName(textBox2, "搜索制作流程");
		((ISupportInitialize)textBox2).EndInit();
		Controls children6 = grid9.Children;
		ComboBox comboBox2;
		ComboBox comboBox = (comboBox2 = new ComboBox());
		((ISupportInitialize)comboBox).BeginInit();
		children6.Add(comboBox);
		comboBox2.Name = "Scope";
		element = comboBox2;
		context.AvaloniaNameScope.Register("Scope", element);
		Grid.SetColumn(comboBox2, 1);
		comboBox2.Width = 148.0;
		comboBox2.SelectedIndex = 0;
		AutomationProperties.SetName(comboBox2, "对照范围");
		ItemCollection items = comboBox2.Items;
		ComboBoxItem comboBoxItem2;
		ComboBoxItem comboBoxItem = (comboBoxItem2 = new ComboBoxItem());
		((ISupportInitialize)comboBoxItem).BeginInit();
		items.Add(comboBoxItem);
		comboBoxItem2.Content = "全部流程";
		((ISupportInitialize)comboBoxItem2).EndInit();
		ItemCollection items2 = comboBox2.Items;
		ComboBoxItem comboBoxItem4;
		ComboBoxItem comboBoxItem3 = (comboBoxItem4 = new ComboBoxItem());
		((ISupportInitialize)comboBoxItem3).BeginInit();
		items2.Add(comboBoxItem3);
		comboBoxItem4.Content = "官方功能对照";
		((ISupportInitialize)comboBoxItem4).EndInit();
		ItemCollection items3 = comboBox2.Items;
		ComboBoxItem comboBoxItem6;
		ComboBoxItem comboBoxItem5 = (comboBoxItem6 = new ComboBoxItem());
		((ISupportInitialize)comboBoxItem5).BeginInit();
		items3.Add(comboBoxItem5);
		comboBoxItem6.Content = "本工具扩展";
		((ISupportInitialize)comboBoxItem6).EndInit();
		((ISupportInitialize)comboBox2).EndInit();
		Controls children7 = grid9.Children;
		Button button2;
		Button button = (button2 = new Button());
		((ISupportInitialize)button).BeginInit();
		children7.Add(button);
		button2.Name = "Reset";
		element = button2;
		context.AvaloniaNameScope.Register("Reset", element);
		Grid.SetColumn(button2, 2);
		button2.Content = "清除筛选";
		((ISupportInitialize)button2).EndInit();
		((ISupportInitialize)grid9).EndInit();
		Controls children8 = grid5.Children;
		Grid grid11;
		Grid grid10 = (grid11 = new Grid());
		((ISupportInitialize)grid10).BeginInit();
		children8.Add(grid10);
		Grid grid12 = (grid4 = grid11);
		context.PushParent(grid4);
		Grid grid13 = grid4;
		Grid.SetRow(grid13, 2);
		ColumnDefinitions columnDefinitions3 = new ColumnDefinitions();
		columnDefinitions3.Capacity = 2;
		columnDefinitions3.Add(new ColumnDefinition(new GridLength(2.0, GridUnitType.Star)));
		columnDefinitions3.Add(new ColumnDefinition(new GridLength(3.0, GridUnitType.Star)));
		grid13.ColumnDefinitions = columnDefinitions3;
		grid13.ColumnSpacing = 14.0;
		Controls children9 = grid13.Children;
		ListBox listBox2;
		ListBox listBox = (listBox2 = new ListBox());
		((ISupportInitialize)listBox).BeginInit();
		children9.Add(listBox);
		listBox2.Name = "Topics";
		element = listBox2;
		context.AvaloniaNameScope.Register("Topics", element);
		ScrollViewer.SetHorizontalScrollBarVisibility(listBox2, ScrollBarVisibility.Disabled);
		AutomationProperties.SetName(listBox2, "制作任务");
		((ISupportInitialize)listBox2).EndInit();
		Controls children10 = grid13.Children;
		Border border2;
		Border border = (border2 = new Border());
		((ISupportInitialize)border).BeginInit();
		children10.Add(border);
		Border border4;
		Border border3 = (border4 = border2);
		context.PushParent(border4);
		Border border5 = border4;
		Grid.SetColumn(border5, 1);
		border5.Classes.Add("panel");
		Grid grid15;
		Grid grid14 = (grid15 = new Grid());
		((ISupportInitialize)grid14).BeginInit();
		border5.Child = grid14;
		Grid grid16 = (grid4 = grid15);
		context.PushParent(grid4);
		Grid grid17 = grid4;
		Controls children11 = grid17.Children;
		TextBlock textBlock6;
		TextBlock textBlock5 = (textBlock6 = new TextBlock());
		((ISupportInitialize)textBlock5).BeginInit();
		children11.Add(textBlock5);
		textBlock6.Name = "Empty";
		element = textBlock6;
		context.AvaloniaNameScope.Register("Empty", element);
		textBlock6.Text = "没有匹配的流程。请清除筛选，或在功能管理中心检查对应工具是否已开启。";
		textBlock6.TextWrapping = TextWrapping.Wrap;
		textBlock6.Classes.Add("muted");
		textBlock6.VerticalAlignment = VerticalAlignment.Center;
		((ISupportInitialize)textBlock6).EndInit();
		Controls children12 = grid17.Children;
		ScrollViewer scrollViewer2;
		ScrollViewer scrollViewer = (scrollViewer2 = new ScrollViewer());
		((ISupportInitialize)scrollViewer).BeginInit();
		children12.Add(scrollViewer);
		ScrollViewer scrollViewer4;
		ScrollViewer scrollViewer3 = (scrollViewer4 = scrollViewer2);
		context.PushParent(scrollViewer4);
		scrollViewer4.Name = "Detail";
		element = scrollViewer4;
		context.AvaloniaNameScope.Register("Detail", element);
		scrollViewer4.HorizontalScrollBarVisibility = ScrollBarVisibility.Disabled;
		StackPanel stackPanel2;
		StackPanel stackPanel = (stackPanel2 = new StackPanel());
		((ISupportInitialize)stackPanel).BeginInit();
		scrollViewer4.Content = stackPanel;
		StackPanel stackPanel4;
		StackPanel stackPanel3 = (stackPanel4 = stackPanel2);
		context.PushParent(stackPanel4);
		stackPanel4.Spacing = 9.0;
		stackPanel4.Margin = new Thickness(0.0, 0.0, 10.0, 0.0);
		Controls children13 = stackPanel4.Children;
		TextBlock textBlock8;
		TextBlock textBlock7 = (textBlock8 = new TextBlock());
		((ISupportInitialize)textBlock7).BeginInit();
		children13.Add(textBlock7);
		TextBlock textBlock10;
		TextBlock textBlock9 = (textBlock10 = textBlock8);
		context.PushParent(textBlock10);
		textBlock10.Name = "Location";
		element = textBlock10;
		context.AvaloniaNameScope.Register("Location", element);
		StyledProperty<IBrush?> foregroundProperty = TextBlock.ForegroundProperty;
		DynamicResourceExtension dynamicResourceExtension2 = new DynamicResourceExtension("SectionTextBrush");
		context.ProvideTargetProperty = TextBlock.ForegroundProperty;
		BindingBase binding2 = dynamicResourceExtension2.ProvideValue(context);
		context.ProvideTargetProperty = null;
		textBlock10.Bind(foregroundProperty, binding2);
		textBlock10.TextWrapping = TextWrapping.Wrap;
		textBlock10.FontWeight = FontWeight.DemiBold;
		context.PopParent();
		((ISupportInitialize)textBlock9).EndInit();
		Controls children14 = stackPanel4.Children;
		TextBlock textBlock12;
		TextBlock textBlock11 = (textBlock12 = new TextBlock());
		((ISupportInitialize)textBlock11).BeginInit();
		children14.Add(textBlock11);
		textBlock12.Name = "Heading";
		element = textBlock12;
		context.AvaloniaNameScope.Register("Heading", element);
		textBlock12.FontSize = 20.0;
		textBlock12.FontWeight = FontWeight.DemiBold;
		textBlock12.TextWrapping = TextWrapping.Wrap;
		((ISupportInitialize)textBlock12).EndInit();
		Controls children15 = stackPanel4.Children;
		SelectableTextBlock selectableTextBlock2;
		SelectableTextBlock selectableTextBlock = (selectableTextBlock2 = new SelectableTextBlock());
		((ISupportInitialize)selectableTextBlock).BeginInit();
		children15.Add(selectableTextBlock);
		selectableTextBlock2.Name = "Steps";
		element = selectableTextBlock2;
		context.AvaloniaNameScope.Register("Steps", element);
		selectableTextBlock2.FontSize = 15.0;
		selectableTextBlock2.TextWrapping = TextWrapping.Wrap;
		((ISupportInitialize)selectableTextBlock2).EndInit();
		Controls children16 = stackPanel4.Children;
		TextBlock textBlock14;
		TextBlock textBlock13 = (textBlock14 = new TextBlock());
		((ISupportInitialize)textBlock13).BeginInit();
		children16.Add(textBlock13);
		textBlock14.Text = "操作结果";
		textBlock14.Classes.Add("muted");
		textBlock14.FontWeight = FontWeight.DemiBold;
		textBlock14.Margin = new Thickness(0.0, 10.0, 0.0, 0.0);
		((ISupportInitialize)textBlock14).EndInit();
		Controls children17 = stackPanel4.Children;
		SelectableTextBlock selectableTextBlock4;
		SelectableTextBlock selectableTextBlock3 = (selectableTextBlock4 = new SelectableTextBlock());
		((ISupportInitialize)selectableTextBlock3).BeginInit();
		children17.Add(selectableTextBlock3);
		selectableTextBlock4.Name = "Output";
		element = selectableTextBlock4;
		context.AvaloniaNameScope.Register("Output", element);
		selectableTextBlock4.TextWrapping = TextWrapping.Wrap;
		((ISupportInitialize)selectableTextBlock4).EndInit();
		Controls children18 = stackPanel4.Children;
		Border border7;
		Border border6 = (border7 = new Border());
		((ISupportInitialize)border6).BeginInit();
		children18.Add(border6);
		Border border8 = (border4 = border7);
		context.PushParent(border4);
		Border border9 = border4;
		StyledProperty<IBrush?> backgroundProperty2 = Border.BackgroundProperty;
		DynamicResourceExtension dynamicResourceExtension3 = new DynamicResourceExtension("PanelSecondaryBrush");
		context.ProvideTargetProperty = Border.BackgroundProperty;
		BindingBase binding3 = dynamicResourceExtension3.ProvideValue(context);
		context.ProvideTargetProperty = null;
		border9.Bind(backgroundProperty2, binding3);
		border9.CornerRadius = new CornerRadius(8.0, 8.0, 8.0, 8.0);
		border9.Padding = new Thickness(12.0, 12.0, 12.0, 12.0);
		border9.Margin = new Thickness(0.0, 6.0, 0.0, 2.0);
		TextBlock textBlock16;
		TextBlock textBlock15 = (textBlock16 = new TextBlock());
		((ISupportInitialize)textBlock15).BeginInit();
		border9.Child = textBlock15;
		textBlock16.Name = "Limit";
		element = textBlock16;
		context.AvaloniaNameScope.Register("Limit", element);
		textBlock16.TextWrapping = TextWrapping.Wrap;
		((ISupportInitialize)textBlock16).EndInit();
		context.PopParent();
		((ISupportInitialize)border8).EndInit();
		Controls children19 = stackPanel4.Children;
		Expander expander2;
		Expander expander = (expander2 = new Expander());
		((ISupportInitialize)expander).BeginInit();
		children19.Add(expander);
		expander2.Name = "Evidence";
		element = expander2;
		context.AvaloniaNameScope.Register("Evidence", element);
		expander2.Header = "查看官方静态资料";
		expander2.HorizontalAlignment = HorizontalAlignment.Stretch;
		expander2.HorizontalContentAlignment = HorizontalAlignment.Stretch;
		StackPanel stackPanel6;
		StackPanel stackPanel5 = (stackPanel6 = new StackPanel());
		((ISupportInitialize)stackPanel5).BeginInit();
		expander2.Content = stackPanel5;
		stackPanel6.Spacing = 7.0;
		Controls children20 = stackPanel6.Children;
		TextBlock textBlock18;
		TextBlock textBlock17 = (textBlock18 = new TextBlock());
		((ISupportInitialize)textBlock17).BeginInit();
		children20.Add(textBlock17);
		textBlock18.Text = "程序集成员";
		textBlock18.Classes.Add("muted");
		((ISupportInitialize)textBlock18).EndInit();
		Controls children21 = stackPanel6.Children;
		SelectableTextBlock selectableTextBlock6;
		SelectableTextBlock selectableTextBlock5 = (selectableTextBlock6 = new SelectableTextBlock());
		((ISupportInitialize)selectableTextBlock5).BeginInit();
		children21.Add(selectableTextBlock5);
		selectableTextBlock6.Name = "Member";
		element = selectableTextBlock6;
		context.AvaloniaNameScope.Register("Member", element);
		selectableTextBlock6.TextWrapping = TextWrapping.Wrap;
		((ISupportInitialize)selectableTextBlock6).EndInit();
		Controls children22 = stackPanel6.Children;
		TextBlock textBlock20;
		TextBlock textBlock19 = (textBlock20 = new TextBlock());
		((ISupportInitialize)textBlock19).BeginInit();
		children22.Add(textBlock19);
		textBlock20.Text = "样例文件与字段";
		textBlock20.Classes.Add("muted");
		((ISupportInitialize)textBlock20).EndInit();
		Controls children23 = stackPanel6.Children;
		SelectableTextBlock selectableTextBlock8;
		SelectableTextBlock selectableTextBlock7 = (selectableTextBlock8 = new SelectableTextBlock());
		((ISupportInitialize)selectableTextBlock7).BeginInit();
		children23.Add(selectableTextBlock7);
		selectableTextBlock8.Name = "Sample";
		element = selectableTextBlock8;
		context.AvaloniaNameScope.Register("Sample", element);
		selectableTextBlock8.TextWrapping = TextWrapping.Wrap;
		((ISupportInitialize)selectableTextBlock8).EndInit();
		Controls children24 = stackPanel6.Children;
		TextBlock textBlock22;
		TextBlock textBlock21 = (textBlock22 = new TextBlock());
		((ISupportInitialize)textBlock21).BeginInit();
		children24.Add(textBlock21);
		textBlock22.Text = "官方界面操作和游戏内表现仍待验证。";
		textBlock22.TextWrapping = TextWrapping.Wrap;
		textBlock22.Classes.Add("muted");
		((ISupportInitialize)textBlock22).EndInit();
		((ISupportInitialize)stackPanel6).EndInit();
		((ISupportInitialize)expander2).EndInit();
		context.PopParent();
		((ISupportInitialize)stackPanel3).EndInit();
		context.PopParent();
		((ISupportInitialize)scrollViewer3).EndInit();
		context.PopParent();
		((ISupportInitialize)grid16).EndInit();
		context.PopParent();
		((ISupportInitialize)border3).EndInit();
		context.PopParent();
		((ISupportInitialize)grid12).EndInit();
		Controls children25 = grid5.Children;
		Grid grid19;
		Grid grid18 = (grid19 = new Grid());
		((ISupportInitialize)grid18).BeginInit();
		children25.Add(grid18);
		Grid.SetRow(grid19, 3);
		ColumnDefinitions columnDefinitions4 = new ColumnDefinitions();
		columnDefinitions4.Capacity = 3;
		columnDefinitions4.Add(new ColumnDefinition(new GridLength(1.0, GridUnitType.Star)));
		columnDefinitions4.Add(new ColumnDefinition(new GridLength(0.0, GridUnitType.Auto)));
		columnDefinitions4.Add(new ColumnDefinition(new GridLength(0.0, GridUnitType.Auto)));
		grid19.ColumnDefinitions = columnDefinitions4;
		grid19.ColumnSpacing = 8.0;
		Controls children26 = grid19.Children;
		TextBlock textBlock24;
		TextBlock textBlock23 = (textBlock24 = new TextBlock());
		((ISupportInitialize)textBlock23).BeginInit();
		children26.Add(textBlock23);
		textBlock24.Text = "仅显示已开启的功能。跳转不会执行保存、部署或上传。";
		textBlock24.Classes.Add("muted");
		textBlock24.TextWrapping = TextWrapping.Wrap;
		textBlock24.VerticalAlignment = VerticalAlignment.Center;
		((ISupportInitialize)textBlock24).EndInit();
		Controls children27 = grid19.Children;
		Button button4;
		Button button3 = (button4 = new Button());
		((ISupportInitialize)button3).BeginInit();
		children27.Add(button3);
		Grid.SetColumn(button4, 1);
		button4.Name = "Dismiss";
		element = button4;
		context.AvaloniaNameScope.Register("Dismiss", element);
		button4.Content = "关闭";
		button4.IsCancel = true;
		((ISupportInitialize)button4).EndInit();
		Controls children28 = grid19.Children;
		Button button6;
		Button button5 = (button6 = new Button());
		((ISupportInitialize)button5).BeginInit();
		children28.Add(button5);
		Grid.SetColumn(button6, 2);
		button6.Name = "Go";
		element = button6;
		context.AvaloniaNameScope.Register("Go", element);
		button6.Classes.Add("primary");
		button6.Content = "前往工作区";
		((ISupportInitialize)button6).EndInit();
		((ISupportInitialize)grid19).EndInit();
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
	private static void _0021XamlIlPopulateTrampoline(WorkflowWindow P_0)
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
