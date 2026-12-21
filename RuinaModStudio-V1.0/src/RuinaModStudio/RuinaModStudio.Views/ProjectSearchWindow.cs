using System;
using System.CodeDom.Compiler;
using System.ComponentModel;
using System.Diagnostics.CodeAnalysis;
using System.Runtime.CompilerServices;
using System.Threading;
using Avalonia;
using Avalonia.Controls;
using Avalonia.Controls.Documents;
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
using Avalonia.Styling;
using CompiledAvaloniaXaml;
using RuinaModStudio.Models;
using RuinaModStudio.Services;

namespace RuinaModStudio.Views;

public class ProjectSearchWindow : Window
{
	[CompilerGenerated]
	private class ____________________________________0001_0001_0001_0001
	{
		public static object Build_1(IServiceProvider P_0)
		{
			XamlIlContext.Context<ProjectSearchWindow> context = CreateContext(P_0);
			context.IntermediateRoot = new Grid();
			object obj = context.IntermediateRoot;
			((ISupportInitialize)obj).BeginInit();
			Grid grid = (Grid)obj;
			context.PushParent(grid);
			Grid grid2 = grid;
			RowDefinitions rowDefinitions = new RowDefinitions();
			rowDefinitions.Capacity = 2;
			rowDefinitions.Add(new RowDefinition(new GridLength(0.0, GridUnitType.Auto)));
			rowDefinitions.Add(new RowDefinition(new GridLength(0.0, GridUnitType.Auto)));
			grid2.RowDefinitions = rowDefinitions;
			grid2.RowSpacing = 3.0;
			grid2.Margin = new Thickness(2.0, 2.0, 2.0, 2.0);
			Controls children = grid2.Children;
			Grid grid4;
			Grid grid3 = (grid4 = new Grid());
			((ISupportInitialize)grid3).BeginInit();
			children.Add(grid3);
			Grid grid5 = (grid = grid4);
			context.PushParent(grid);
			Grid grid6 = grid;
			ColumnDefinitions columnDefinitions = new ColumnDefinitions();
			columnDefinitions.Capacity = 2;
			columnDefinitions.Add(new ColumnDefinition(new GridLength(1.0, GridUnitType.Star)));
			columnDefinitions.Add(new ColumnDefinition(new GridLength(0.0, GridUnitType.Auto)));
			grid6.ColumnDefinitions = columnDefinitions;
			grid6.ColumnSpacing = 12.0;
			Controls children2 = grid6.Children;
			TextBlock textBlock2;
			TextBlock textBlock = (textBlock2 = new TextBlock());
			((ISupportInitialize)textBlock).BeginInit();
			children2.Add(textBlock);
			TextBlock textBlock4;
			TextBlock textBlock3 = (textBlock4 = textBlock2);
			context.PushParent(textBlock4);
			TextBlock textBlock5 = textBlock4;
			StyledProperty<string?> textProperty = TextBlock.TextProperty;
			CompiledBindingExtension compiledBindingExtension = new CompiledBindingExtension(new CompiledBindingPathBuilder().Property(XamlIlHelpers.________________________________________0001_0001_0001_0001(), PropertyInfoAccessorFactory.CreateInpcPropertyAccessor, acceptsNull: false).Build());
			context.ProvideTargetProperty = TextBlock.TextProperty;
			CompiledBinding binding = compiledBindingExtension.ProvideValue(context);
			context.ProvideTargetProperty = null;
			textBlock5.Bind(textProperty, binding);
			CompiledBindingExtension compiledBindingExtension2 = new CompiledBindingExtension(new CompiledBindingPathBuilder().Property(XamlIlHelpers.________________________________________0001_0001_0001_0001(), PropertyInfoAccessorFactory.CreateInpcPropertyAccessor, acceptsNull: false).Build());
			context.ProvideTargetProperty = ToolTip.TipProperty;
			CompiledBinding compiledBinding = compiledBindingExtension2.ProvideValue(context);
			context.ProvideTargetProperty = null;
			XamlDynamicSetters._003C_003EXamlDynamicSetter_1((ToolTip)(object)textBlock5, compiledBinding);
			textBlock5.FontWeight = FontWeight.DemiBold;
			textBlock5.TextTrimming = TextTrimming.CharacterEllipsis;
			context.PopParent();
			((ISupportInitialize)textBlock3).EndInit();
			Controls children3 = grid6.Children;
			TextBlock textBlock7;
			TextBlock textBlock6 = (textBlock7 = new TextBlock());
			((ISupportInitialize)textBlock6).BeginInit();
			children3.Add(textBlock6);
			TextBlock textBlock8 = (textBlock4 = textBlock7);
			context.PushParent(textBlock4);
			TextBlock textBlock9 = textBlock4;
			Grid.SetColumn(textBlock9, 1);
			textBlock9.Classes.Add("muted");
			StyledProperty<string?> textProperty2 = TextBlock.TextProperty;
			CompiledBindingExtension compiledBindingExtension3 = new CompiledBindingExtension(new CompiledBindingPathBuilder().Property(XamlIlHelpers.___________________________________________0001_0001_0001_0001(), PropertyInfoAccessorFactory.CreateInpcPropertyAccessor, acceptsNull: false).Build());
			context.ProvideTargetProperty = TextBlock.TextProperty;
			CompiledBinding binding2 = compiledBindingExtension3.ProvideValue(context);
			context.ProvideTargetProperty = null;
			textBlock9.Bind(textProperty2, binding2);
			textBlock9.FontSize = 12.0;
			context.PopParent();
			((ISupportInitialize)textBlock8).EndInit();
			context.PopParent();
			((ISupportInitialize)grid5).EndInit();
			Controls children4 = grid2.Children;
			TextBlock textBlock11;
			TextBlock textBlock10 = (textBlock11 = new TextBlock());
			((ISupportInitialize)textBlock10).BeginInit();
			children4.Add(textBlock10);
			TextBlock textBlock12 = (textBlock4 = textBlock11);
			context.PushParent(textBlock4);
			TextBlock textBlock13 = textBlock4;
			Grid.SetRow(textBlock13, 1);
			textBlock13.TextTrimming = TextTrimming.CharacterEllipsis;
			textBlock13.Classes.Add("muted");
			InlineCollection? inlines = textBlock13.Inlines;
			Run run = new Run();
			((ISupportInitialize)run).BeginInit();
			Run run2 = run;
			context.PushParent(run2);
			Run run3 = run2;
			StyledProperty<string?> textProperty3 = Run.TextProperty;
			CompiledBindingExtension compiledBindingExtension4 = new CompiledBindingExtension(new CompiledBindingPathBuilder().Property(XamlIlHelpers._______________________________________________0001_0001_0001_0001(), PropertyInfoAccessorFactory.CreateInpcPropertyAccessor, acceptsNull: false).Build());
			context.ProvideTargetProperty = Run.TextProperty;
			CompiledBinding binding3 = compiledBindingExtension4.ProvideValue(context);
			context.ProvideTargetProperty = null;
			run3.Bind(textProperty3, binding3);
			context.PopParent();
			((ISupportInitialize)run).EndInit();
			inlines.Add(run);
			InlineCollection? inlines2 = textBlock13.Inlines;
			Run run4 = new Run();
			((ISupportInitialize)run4).BeginInit();
			run2 = run4;
			context.PushParent(run2);
			Run run5 = run2;
			StyledProperty<string?> textProperty4 = Run.TextProperty;
			CompiledBindingExtension compiledBindingExtension5 = new CompiledBindingExtension(new CompiledBindingPathBuilder().Property(XamlIlHelpers.___________________________________________________0001_0001_0001_0001(), PropertyInfoAccessorFactory.CreateInpcPropertyAccessor, acceptsNull: false).Build());
			context.ProvideTargetProperty = Run.TextProperty;
			CompiledBinding binding4 = compiledBindingExtension5.ProvideValue(context);
			context.ProvideTargetProperty = null;
			run5.Bind(textProperty4, binding4);
			run5.FontWeight = FontWeight.DemiBold;
			StyledProperty<IBrush?> backgroundProperty = TextElement.BackgroundProperty;
			DynamicResourceExtension dynamicResourceExtension = new DynamicResourceExtension("AccentBrush");
			context.ProvideTargetProperty = TextElement.BackgroundProperty;
			BindingBase binding5 = dynamicResourceExtension.ProvideValue(context);
			context.ProvideTargetProperty = null;
			run5.Bind(backgroundProperty, binding5);
			AttachedProperty<IBrush?> foregroundProperty = TextElement.ForegroundProperty;
			DynamicResourceExtension dynamicResourceExtension2 = new DynamicResourceExtension("AccentForegroundBrush");
			context.ProvideTargetProperty = TextElement.ForegroundProperty;
			BindingBase binding6 = dynamicResourceExtension2.ProvideValue(context);
			context.ProvideTargetProperty = null;
			run5.Bind(foregroundProperty, binding6);
			context.PopParent();
			((ISupportInitialize)run4).EndInit();
			inlines2.Add(run4);
			InlineCollection? inlines3 = textBlock13.Inlines;
			Run run6 = new Run();
			((ISupportInitialize)run6).BeginInit();
			run2 = run6;
			context.PushParent(run2);
			Run run7 = run2;
			StyledProperty<string?> textProperty5 = Run.TextProperty;
			CompiledBindingExtension compiledBindingExtension6 = new CompiledBindingExtension(new CompiledBindingPathBuilder().Property(XamlIlHelpers._______________________________________________________0001_0001_0001_0001(), PropertyInfoAccessorFactory.CreateInpcPropertyAccessor, acceptsNull: false).Build());
			context.ProvideTargetProperty = Run.TextProperty;
			CompiledBinding binding7 = compiledBindingExtension6.ProvideValue(context);
			context.ProvideTargetProperty = null;
			run7.Bind(textProperty5, binding7);
			context.PopParent();
			((ISupportInitialize)run6).EndInit();
			inlines3.Add(run6);
			context.PopParent();
			((ISupportInitialize)textBlock12).EndInit();
			context.PopParent();
			((ISupportInitialize)obj).EndInit();
			return obj;
		}

		public static XamlIlContext.Context<ProjectSearchWindow> CreateContext(IServiceProvider P_0)
		{
			XamlIlContext.Context<ProjectSearchWindow> context = new XamlIlContext.Context<ProjectSearchWindow>(P_0, new object[1] { _0021AvaloniaResources.NamespaceInfo_003A_002FViews_002FProjectSearchWindow_002Eaxaml.Singleton }, "avares://RuinaModStudio/Views/ProjectSearchWindow.axaml");
			if (P_0 != null)
			{
				object service = P_0.GetService(typeof(IRootObjectProvider));
				if (service != null)
				{
					service = ((IRootObjectProvider)service).RootObject;
					context.RootObject = (ProjectSearchWindow)service;
				}
			}
			return context;
		}
	}

	private const string Hint = "支持 XML、本地化 TXT 和 C#，每行显示首个匹配。";

	private CancellationTokenSource? _search;

	private readonly ModProject? _project;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal TextBlock ProjectTitle;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal TextBox QueryText;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal ComboBox FileType;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal CheckBox MatchCase;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Button Find;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Button Stop;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal TextBlock Summary;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal ListBox Results;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Button Open;

	[CompilerGenerated]
	private static Action<object> _0021XamlIlPopulateOverride = null;

	internal ProjectSearchQuery Query => new ProjectSearchQuery(QueryText.Text ?? "", (ProjectSearchScope)FileType.SelectedIndex, MatchCase.IsChecked == true);

	public ProjectSearchWindow()
	{
		InitializeComponent();
	}

	internal ProjectSearchWindow(ModProject project, ProjectSearchQuery initial)
		: this()
	{
		_project = project;
		ProjectTitle.Text = project.Title;
		QueryText.Text = initial.Text;
		MatchCase.IsChecked = initial.CaseSensitive;
		FileType.SelectedIndex = (int)initial.Scope;
		Summary.Text = "支持 XML、本地化 TXT 和 C#，每行显示首个匹配。";
		Opened += (object? _, EventArgs _) =>
		{
			QueryText.Focus();
			QueryText.SelectAll();
		};
		Closed += (object? _, EventArgs _) =>
		{
			_search?.Cancel();
		};
		Results.AddHandler(InputElement.KeyDownEvent, Results_KeyDown, RoutingStrategies.Tunnel);
		QueryText.TextChanging += (object? _, TextChangingEventArgs _) =>
		{
			Reset();
		};
		FileType.SelectionChanged += (object? _, SelectionChangedEventArgs _) =>
		{
			Reset();
		};
		MatchCase.IsCheckedChanged += (object? _, RoutedEventArgs _) =>
		{
			Reset();
		};
	}

	private void Reset()
	{
		_search?.Cancel();
		Results.ItemsSource = null;
		Open.IsEnabled = false;
		Summary.Text = "支持 XML、本地化 TXT 和 C#，每行显示首个匹配。";
	}

	private async void Search_Click(object? sender, RoutedEventArgs e)
	{
		if (_project == null)
		{
			return;
		}
		Reset();
		using CancellationTokenSource search = new CancellationTokenSource();
		_search = search;
		Find.IsVisible = false;
		Stop.IsVisible = true;
		Summary.Text = "正在搜索项目文件…";
		try
		{
			ProjectSearchReport projectSearchReport = await ProjectSearchService.SearchAsync(_project, Query, search.Token);
			if (!search.IsCancellationRequested)
			{
				Results.ItemsSource = projectSearchReport.Hits;
				string text = $"已搜索 {projectSearchReport.FilesScanned} 个文件";
				if (projectSearchReport.FilesSkipped > 0)
				{
					text += $"，跳过 {projectSearchReport.FilesSkipped} 个无法读取的文件";
				}
				TextBlock summary = Summary;
				string text2;
				if (projectSearchReport.Truncated)
				{
					text2 = $"{text} · 只显示前 {projectSearchReport.Hits.Count} 行，已停止搜索，请缩小范围。";
				}
				else
				{
					text2 = ((projectSearchReport.Hits.Count == 0) ? (text + " · 没有匹配的文本。") : $"{text} · {projectSearchReport.FilesMatched} 个文件中有 {projectSearchReport.Hits.Count} 行匹配。");
				}
				summary.Text = text2;
				if (projectSearchReport.Hits.Count > 0)
				{
					Results.SelectedIndex = 0;
					FocusResult();
				}
				else
				{
					QueryText.Focus();
				}
			}
		}
		catch (OperationCanceledException) when (search.IsCancellationRequested)
		{
		}
		catch (Exception ex2)
		{
			if (!search.IsCancellationRequested)
			{
				Summary.Text = "搜索失败：" + ex2.Message;
			}
		}
		finally
		{
			if (_search == search)
			{
				_search = null;
				Find.IsVisible = true;
				Stop.IsVisible = false;
			}
		}
	}

	private void Stop_Click(object? sender, RoutedEventArgs e)
	{
		_search?.Cancel();
		Summary.Text = "已停止搜索。";
		QueryText.Focus();
	}

	private void FocusResult()
	{
		Results.ScrollIntoView(Results.SelectedIndex);
		Results.UpdateLayout();
		Control? control = Results.ContainerFromIndex(Results.SelectedIndex);
		if (control == null || !control.Focus())
		{
			Results.Focus();
		}
	}

	private void Query_KeyDown(object? sender, KeyEventArgs e)
	{
		if (e.Key == Key.Down && Results.SelectedIndex >= 0)
		{
			FocusResult();
		}
		else
		{
			if (e.Key != Key.Return)
			{
				return;
			}
			Search_Click(sender, e);
		}
		e.Handled = true;
	}

	private void Results_KeyDown(object? sender, KeyEventArgs e)
	{
		if (e.Key == Key.Return)
		{
			e.Handled = true;
			Open_Click(sender, e);
		}
	}

	private void Results_DoubleTapped(object? sender, TappedEventArgs e)
	{
		if (e.Source is StyledElement { DataContext: ProjectSearchHit dataContext })
		{
			Close(dataContext);
		}
	}

	private void Results_SelectionChanged(object? sender, SelectionChangedEventArgs e)
	{
		Open.IsEnabled = Results.SelectedItem is ProjectSearchHit;
	}

	private void Open_Click(object? sender, RoutedEventArgs e)
	{
		if (Results.SelectedItem is ProjectSearchHit dialogResult)
		{
			Close(dialogResult);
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
		ProjectTitle = ((nameScope != null) ? nameScope.Find<TextBlock>("ProjectTitle") : null);
		QueryText = ((nameScope != null) ? nameScope.Find<TextBox>("QueryText") : null);
		FileType = ((nameScope != null) ? nameScope.Find<ComboBox>("FileType") : null);
		MatchCase = ((nameScope != null) ? nameScope.Find<CheckBox>("MatchCase") : null);
		Find = ((nameScope != null) ? nameScope.Find<Button>("Find") : null);
		Stop = ((nameScope != null) ? nameScope.Find<Button>("Stop") : null);
		Summary = ((nameScope != null) ? nameScope.Find<TextBlock>("Summary") : null);
		Results = ((nameScope != null) ? nameScope.Find<ListBox>("Results") : null);
		Open = ((nameScope != null) ? nameScope.Find<Button>("Open") : null);
	}

	[CompilerGenerated]
	private unsafe static void _0021XamlIlPopulate(IServiceProvider P_0, ProjectSearchWindow P_1)
	{
		XamlIlContext.Context<ProjectSearchWindow> context = new XamlIlContext.Context<ProjectSearchWindow>(P_0, new object[1] { _0021AvaloniaResources.NamespaceInfo_003A_002FViews_002FProjectSearchWindow_002Eaxaml.Singleton }, "avares://RuinaModStudio/Views/ProjectSearchWindow.axaml")
		{
			RootObject = P_1,
			IntermediateRoot = P_1
		};
		((ISupportInitialize)P_1).BeginInit();
		context.PushParent(P_1);
		P_1.Title = "项目全文搜索";
		P_1.Width = 840.0;
		P_1.Height = 550.0;
		P_1.MinWidth = 660.0;
		P_1.MinHeight = 360.0;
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
		grid4.Margin = new Thickness(20.0, 20.0, 20.0, 20.0);
		RowDefinitions rowDefinitions = new RowDefinitions();
		rowDefinitions.Capacity = 5;
		rowDefinitions.Add(new RowDefinition(new GridLength(0.0, GridUnitType.Auto)));
		rowDefinitions.Add(new RowDefinition(new GridLength(0.0, GridUnitType.Auto)));
		rowDefinitions.Add(new RowDefinition(new GridLength(0.0, GridUnitType.Auto)));
		rowDefinitions.Add(new RowDefinition(new GridLength(1.0, GridUnitType.Star)));
		rowDefinitions.Add(new RowDefinition(new GridLength(0.0, GridUnitType.Auto)));
		grid4.RowDefinitions = rowDefinitions;
		grid4.RowSpacing = 12.0;
		Controls children = grid4.Children;
		Grid grid6;
		Grid grid5 = (grid6 = new Grid());
		((ISupportInitialize)grid5).BeginInit();
		children.Add(grid5);
		ColumnDefinitions columnDefinitions = new ColumnDefinitions();
		columnDefinitions.Capacity = 2;
		columnDefinitions.Add(new ColumnDefinition(new GridLength(0.0, GridUnitType.Auto)));
		columnDefinitions.Add(new ColumnDefinition(new GridLength(1.0, GridUnitType.Star)));
		grid6.ColumnDefinitions = columnDefinitions;
		grid6.ColumnSpacing = 14.0;
		Controls children2 = grid6.Children;
		TextBlock textBlock2;
		TextBlock textBlock = (textBlock2 = new TextBlock());
		((ISupportInitialize)textBlock).BeginInit();
		children2.Add(textBlock);
		textBlock2.Text = "项目全文搜索";
		textBlock2.FontSize = 20.0;
		textBlock2.FontWeight = FontWeight.DemiBold;
		((ISupportInitialize)textBlock2).EndInit();
		Controls children3 = grid6.Children;
		TextBlock textBlock4;
		TextBlock textBlock3 = (textBlock4 = new TextBlock());
		((ISupportInitialize)textBlock3).BeginInit();
		children3.Add(textBlock3);
		textBlock4.Name = "ProjectTitle";
		object element = textBlock4;
		context.AvaloniaNameScope.Register("ProjectTitle", element);
		Grid.SetColumn(textBlock4, 1);
		textBlock4.Classes.Add("muted");
		textBlock4.VerticalAlignment = VerticalAlignment.Center;
		textBlock4.TextTrimming = TextTrimming.CharacterEllipsis;
		((ISupportInitialize)textBlock4).EndInit();
		((ISupportInitialize)grid6).EndInit();
		Controls children4 = grid4.Children;
		Grid grid8;
		Grid grid7 = (grid8 = new Grid());
		((ISupportInitialize)grid7).BeginInit();
		children4.Add(grid7);
		Grid.SetRow(grid8, 1);
		ColumnDefinitions columnDefinitions2 = new ColumnDefinitions();
		columnDefinitions2.Capacity = 4;
		columnDefinitions2.Add(new ColumnDefinition(new GridLength(1.0, GridUnitType.Star)));
		columnDefinitions2.Add(new ColumnDefinition(new GridLength(0.0, GridUnitType.Auto)));
		columnDefinitions2.Add(new ColumnDefinition(new GridLength(0.0, GridUnitType.Auto)));
		columnDefinitions2.Add(new ColumnDefinition(new GridLength(0.0, GridUnitType.Auto)));
		grid8.ColumnDefinitions = columnDefinitions2;
		grid8.ColumnSpacing = 10.0;
		Controls children5 = grid8.Children;
		TextBox textBox2;
		TextBox textBox = (textBox2 = new TextBox());
		((ISupportInitialize)textBox).BeginInit();
		children5.Add(textBox);
		textBox2.Name = "QueryText";
		element = textBox2;
		context.AvaloniaNameScope.Register("QueryText", element);
		textBox2.PlaceholderText = "输入名称、ID、标签或脚本";
		textBox2.AddHandler(InputElement.KeyDownEvent, context.RootObject.Query_KeyDown);
		((ISupportInitialize)textBox2).EndInit();
		Controls children6 = grid8.Children;
		ComboBox comboBox2;
		ComboBox comboBox = (comboBox2 = new ComboBox());
		((ISupportInitialize)comboBox).BeginInit();
		children6.Add(comboBox);
		comboBox2.Name = "FileType";
		element = comboBox2;
		context.AvaloniaNameScope.Register("FileType", element);
		Grid.SetColumn(comboBox2, 1);
		comboBox2.SelectedIndex = 0;
		comboBox2.MinWidth = 128.0;
		comboBox2.VerticalAlignment = VerticalAlignment.Stretch;
		ToolTip.SetTip(comboBox2, "限制文件类型");
		ItemCollection items = comboBox2.Items;
		ComboBoxItem comboBoxItem2;
		ComboBoxItem comboBoxItem = (comboBoxItem2 = new ComboBoxItem());
		((ISupportInitialize)comboBoxItem).BeginInit();
		items.Add(comboBoxItem);
		comboBoxItem2.Content = "全部类型";
		((ISupportInitialize)comboBoxItem2).EndInit();
		ItemCollection items2 = comboBox2.Items;
		ComboBoxItem comboBoxItem4;
		ComboBoxItem comboBoxItem3 = (comboBoxItem4 = new ComboBoxItem());
		((ISupportInitialize)comboBoxItem3).BeginInit();
		items2.Add(comboBoxItem3);
		comboBoxItem4.Content = "XML";
		((ISupportInitialize)comboBoxItem4).EndInit();
		ItemCollection items3 = comboBox2.Items;
		ComboBoxItem comboBoxItem6;
		ComboBoxItem comboBoxItem5 = (comboBoxItem6 = new ComboBoxItem());
		((ISupportInitialize)comboBoxItem5).BeginInit();
		items3.Add(comboBoxItem5);
		comboBoxItem6.Content = "本地化 TXT";
		((ISupportInitialize)comboBoxItem6).EndInit();
		ItemCollection items4 = comboBox2.Items;
		ComboBoxItem comboBoxItem8;
		ComboBoxItem comboBoxItem7 = (comboBoxItem8 = new ComboBoxItem());
		((ISupportInitialize)comboBoxItem7).BeginInit();
		items4.Add(comboBoxItem7);
		comboBoxItem8.Content = "C#";
		((ISupportInitialize)comboBoxItem8).EndInit();
		((ISupportInitialize)comboBox2).EndInit();
		Controls children7 = grid8.Children;
		CheckBox checkBox2;
		CheckBox checkBox = (checkBox2 = new CheckBox());
		((ISupportInitialize)checkBox).BeginInit();
		children7.Add(checkBox);
		checkBox2.Name = "MatchCase";
		element = checkBox2;
		context.AvaloniaNameScope.Register("MatchCase", element);
		Grid.SetColumn(checkBox2, 2);
		checkBox2.Content = "区分大小写";
		checkBox2.VerticalAlignment = VerticalAlignment.Center;
		((ISupportInitialize)checkBox2).EndInit();
		Controls children8 = grid8.Children;
		Button button2;
		Button button = (button2 = new Button());
		((ISupportInitialize)button).BeginInit();
		children8.Add(button);
		button2.Name = "Find";
		element = button2;
		context.AvaloniaNameScope.Register("Find", element);
		Grid.SetColumn(button2, 3);
		button2.Classes.Add("primary");
		button2.Content = "搜索";
		button2.AddHandler((RoutedEvent)Button.ClickEvent, (Delegate)new EventHandler<RoutedEventArgs>(context.RootObject.Search_Click), RoutingStrategies.Direct | RoutingStrategies.Bubble, false);
		((ISupportInitialize)button2).EndInit();
		Controls children9 = grid8.Children;
		Button button5;
		Button button4 = (button5 = new Button());
		((ISupportInitialize)button4).BeginInit();
		children9.Add(button4);
		button5.Name = "Stop";
		element = button5;
		context.AvaloniaNameScope.Register("Stop", element);
		Grid.SetColumn(button5, 3);
		button5.Content = "停止";
		button5.AddHandler((RoutedEvent)Button.ClickEvent, (Delegate)new EventHandler<RoutedEventArgs>(context.RootObject.Stop_Click), RoutingStrategies.Direct | RoutingStrategies.Bubble, false);
		button5.IsVisible = false;
		((ISupportInitialize)button5).EndInit();
		((ISupportInitialize)grid8).EndInit();
		Controls children10 = grid4.Children;
		TextBlock textBlock6;
		TextBlock textBlock5 = (textBlock6 = new TextBlock());
		((ISupportInitialize)textBlock5).BeginInit();
		children10.Add(textBlock5);
		Grid.SetRow(textBlock6, 2);
		textBlock6.Name = "Summary";
		element = textBlock6;
		context.AvaloniaNameScope.Register("Summary", element);
		textBlock6.Classes.Add("muted");
		textBlock6.TextWrapping = TextWrapping.Wrap;
		((ISupportInitialize)textBlock6).EndInit();
		Controls children11 = grid4.Children;
		ListBox listBox2;
		ListBox listBox = (listBox2 = new ListBox());
		((ISupportInitialize)listBox).BeginInit();
		children11.Add(listBox);
		ListBox listBox4;
		ListBox listBox3 = (listBox4 = listBox2);
		context.PushParent(listBox4);
		listBox4.Name = "Results";
		element = listBox4;
		context.AvaloniaNameScope.Register("Results", element);
		listBox4.Focusable = true;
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
		Styles styles = listBox4.Styles;
		Style style = new Style();
		style.Selector = ((Selector?)null).OfType(typeof(ListBoxItem));
		Setter setter = new Setter();
		setter.Property = TemplatedControl.PaddingProperty;
		setter.Value = new Thickness(12.0, 4.0, 12.0, 4.0);
		style.Add(setter);
		styles.Add(style);
		Styles styles2 = listBox4.Styles;
		Style style2;
		Style item = (style2 = new Style());
		context.PushParent(style2);
		style2.Selector = ((Selector?)null).OfType(typeof(ListBoxItem)).Class(":selected").Descendant()
			.OfType(typeof(TextBlock))
			.Class("muted");
		Setter setter3;
		Setter setter2 = (setter3 = new Setter());
		context.PushParent(setter3);
		setter3.Property = TextBlock.ForegroundProperty;
		DynamicResourceExtension dynamicResourceExtension4 = new DynamicResourceExtension("TextPrimaryBrush");
		context.ProvideTargetProperty = XamlIlHelpers.______0001_0001_0001_0001();
		BindingBase value = dynamicResourceExtension4.ProvideValue(context);
		context.ProvideTargetProperty = null;
		setter3.Value = value;
		context.PopParent();
		style2.Add(setter2);
		context.PopParent();
		styles2.Add(item);
		DataTemplate dataTemplate;
		DataTemplate itemTemplate = (dataTemplate = new DataTemplate());
		context.PushParent(dataTemplate);
		dataTemplate.DataType = typeof(ProjectSearchHit);
		dataTemplate.Content = XamlIlRuntimeHelpers.DeferredTransformationFactoryV3<Control>((nint)(delegate*<IServiceProvider, object>)(&____________________________________0001_0001_0001_0001.Build_1), context);
		context.PopParent();
		listBox4.ItemTemplate = itemTemplate;
		context.PopParent();
		((ISupportInitialize)listBox3).EndInit();
		Controls children12 = grid4.Children;
		Grid grid10;
		Grid grid9 = (grid10 = new Grid());
		((ISupportInitialize)grid9).BeginInit();
		children12.Add(grid9);
		Grid.SetRow(grid10, 4);
		ColumnDefinitions columnDefinitions3 = new ColumnDefinitions();
		columnDefinitions3.Capacity = 3;
		columnDefinitions3.Add(new ColumnDefinition(new GridLength(1.0, GridUnitType.Star)));
		columnDefinitions3.Add(new ColumnDefinition(new GridLength(0.0, GridUnitType.Auto)));
		columnDefinitions3.Add(new ColumnDefinition(new GridLength(0.0, GridUnitType.Auto)));
		grid10.ColumnDefinitions = columnDefinitions3;
		grid10.ColumnSpacing = 10.0;
		Controls children13 = grid10.Children;
		TextBlock textBlock8;
		TextBlock textBlock7 = (textBlock8 = new TextBlock());
		((ISupportInitialize)textBlock7).BeginInit();
		children13.Add(textBlock7);
		textBlock8.Classes.Add("muted");
		textBlock8.VerticalAlignment = VerticalAlignment.Center;
		textBlock8.TextWrapping = TextWrapping.Wrap;
		textBlock8.Text = "仅搜索已保存的文件。双击结果或按 Enter 跳转。";
		((ISupportInitialize)textBlock8).EndInit();
		Controls children14 = grid10.Children;
		Button button7;
		Button button6 = (button7 = new Button());
		((ISupportInitialize)button6).BeginInit();
		children14.Add(button6);
		Grid.SetColumn(button7, 1);
		button7.Content = "关闭";
		button7.IsCancel = true;
		button7.AddHandler((RoutedEvent)Button.ClickEvent, (Delegate)new EventHandler<RoutedEventArgs>(context.RootObject.Close_Click), RoutingStrategies.Direct | RoutingStrategies.Bubble, false);
		((ISupportInitialize)button7).EndInit();
		Controls children15 = grid10.Children;
		Button button9;
		Button button8 = (button9 = new Button());
		((ISupportInitialize)button8).BeginInit();
		children15.Add(button8);
		Grid.SetColumn(button9, 2);
		button9.Name = "Open";
		element = button9;
		context.AvaloniaNameScope.Register("Open", element);
		button9.Classes.Add("primary");
		button9.Content = "打开结果";
		button9.IsEnabled = false;
		button9.AddHandler((RoutedEvent)Button.ClickEvent, (Delegate)new EventHandler<RoutedEventArgs>(context.RootObject.Open_Click), RoutingStrategies.Direct | RoutingStrategies.Bubble, false);
		((ISupportInitialize)button9).EndInit();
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
	private static void _0021XamlIlPopulateTrampoline(ProjectSearchWindow P_0)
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
