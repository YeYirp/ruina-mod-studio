using System;
using System.CodeDom.Compiler;
using System.ComponentModel;
using System.Diagnostics.CodeAnalysis;
using System.IO;
using System.Runtime.CompilerServices;
using System.Text.RegularExpressions;
using Avalonia;
using Avalonia.Controls;
using Avalonia.Controls.Primitives;
using Avalonia.Data;
using Avalonia.Interactivity;
using Avalonia.Layout;
using Avalonia.Markup.Xaml.MarkupExtensions;
using Avalonia.Markup.Xaml.XamlIl.Runtime;
using Avalonia.Media;
using CompiledAvaloniaXaml;
using RuinaModStudio.Models;
using RuinaModStudio.Services;

namespace RuinaModStudio.Views;

public class CreateProjectWindow : Window
{
	private readonly string _fallback = $"Mod_{Guid.NewGuid():N}".Substring(0, 12);

	private string _parent = "";

	private string _suggestion = "";

	private bool _saving;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal TextBox ModTitle;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal TextBox Identity;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal TextBox Language;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal TextBox Summary;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal CheckBox IncludeInvitation;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal CheckBox IncludeExample;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal SelectableTextBlock Destination;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal TextBlock Feedback;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Button Create;

	[CompilerGenerated]
	private static Action<object> _0021XamlIlPopulateOverride = null;

	public CreateProjectWindow()
	{
		InitializeComponent();
		ModTitle.TextChanged += (object? _, TextChangedEventArgs _) =>
		{
			UpdateSuggestion();
		};
		Opened += (object? _, EventArgs _) =>
		{
			UpdateSuggestion();
			ModTitle.Focus();
		};
		Closing += (object? _, WindowClosingEventArgs e) =>
		{
			if (_saving)
			{
				e.Cancel = true;
			}
		};
	}

	public CreateProjectWindow(string parent, string language)
		: this()
	{
		_parent = Path.GetFullPath(parent);
		Language.Text = language;
	}

	private void UpdateSuggestion()
	{
		string text = ModTitle.Text?.Trim() ?? "";
		if (string.IsNullOrWhiteSpace(Identity.Text) || Identity.Text == _suggestion)
		{
			string text2 = Regex.Replace(text, "[^a-zA-Z0-9_-]+", "_").Trim('_');
			_suggestion = ((text2.Length == 0 && text.Length > 0) ? _fallback : text2);
			Identity.Text = _suggestion;
		}
		Destination.Text = ((text.Length == 0) ? _parent : Path.Combine(_parent, ModProjectService.SafeName(text)));
		Feedback.IsVisible = false;
	}

	private void Cancel_Click(object? sender, RoutedEventArgs e)
	{
		if (!_saving)
		{
			Close();
		}
	}

	private async void Create_Click(object? sender, RoutedEventArgs e)
	{
		if (_saving)
		{
			return;
		}
		object content = Content;
		if (!(content is Control panel))
		{
			return;
		}
		try
		{
			_saving = true;
			panel.IsEnabled = false;
			ModProject dialogResult = await new ModProjectService().CreateAsync(_parent, ModTitle.Text?.Trim() ?? "", Identity.Text?.Trim() ?? "", Summary.Text ?? "", Language.Text?.Trim() ?? "", IncludeExample.IsChecked == true, IncludeInvitation.IsChecked == true);
			_saving = false;
			Close(dialogResult);
		}
		catch (Exception ex)
		{
			Feedback.Text = ex.Message;
			Feedback.IsVisible = true;
			Feedback.BringIntoView();
		}
		finally
		{
			panel.IsEnabled = true;
			_saving = false;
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
		ModTitle = ((nameScope != null) ? nameScope.Find<TextBox>("ModTitle") : null);
		Identity = ((nameScope != null) ? nameScope.Find<TextBox>("Identity") : null);
		Language = ((nameScope != null) ? nameScope.Find<TextBox>("Language") : null);
		Summary = ((nameScope != null) ? nameScope.Find<TextBox>("Summary") : null);
		IncludeInvitation = ((nameScope != null) ? nameScope.Find<CheckBox>("IncludeInvitation") : null);
		IncludeExample = ((nameScope != null) ? nameScope.Find<CheckBox>("IncludeExample") : null);
		Destination = ((nameScope != null) ? nameScope.Find<SelectableTextBlock>("Destination") : null);
		Feedback = ((nameScope != null) ? nameScope.Find<TextBlock>("Feedback") : null);
		Create = ((nameScope != null) ? nameScope.Find<Button>("Create") : null);
	}

	[CompilerGenerated]
	private static void _0021XamlIlPopulate(IServiceProvider P_0, CreateProjectWindow P_1)
	{
		XamlIlContext.Context<CreateProjectWindow> context = new XamlIlContext.Context<CreateProjectWindow>(P_0, new object[1] { _0021AvaloniaResources.NamespaceInfo_003A_002FViews_002FCreateProjectWindow_002Eaxaml.Singleton }, "avares://RuinaModStudio/Views/CreateProjectWindow.axaml")
		{
			RootObject = P_1,
			IntermediateRoot = P_1
		};
		((ISupportInitialize)P_1).BeginInit();
		context.PushParent(P_1);
		P_1.Title = "新建 Mod";
		P_1.Width = 555.0;
		P_1.Height = 610.0;
		P_1.MinWidth = 460.0;
		P_1.MinHeight = 400.0;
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
		grid4.Margin = new Thickness(24.0, 20.0, 24.0, 20.0);
		RowDefinitions rowDefinitions = new RowDefinitions();
		rowDefinitions.Capacity = 3;
		rowDefinitions.Add(new RowDefinition(new GridLength(0.0, GridUnitType.Auto)));
		rowDefinitions.Add(new RowDefinition(new GridLength(1.0, GridUnitType.Star)));
		rowDefinitions.Add(new RowDefinition(new GridLength(0.0, GridUnitType.Auto)));
		grid4.RowDefinitions = rowDefinitions;
		grid4.RowSpacing = 15.0;
		Controls children = grid4.Children;
		StackPanel stackPanel2;
		StackPanel stackPanel = (stackPanel2 = new StackPanel());
		((ISupportInitialize)stackPanel).BeginInit();
		children.Add(stackPanel);
		stackPanel2.Spacing = 5.0;
		Controls children2 = stackPanel2.Children;
		TextBlock textBlock2;
		TextBlock textBlock = (textBlock2 = new TextBlock());
		((ISupportInitialize)textBlock).BeginInit();
		children2.Add(textBlock);
		textBlock2.Text = "创建 Mod 项目";
		textBlock2.FontSize = 22.0;
		textBlock2.FontWeight = FontWeight.DemiBold;
		((ISupportInitialize)textBlock2).EndInit();
		Controls children3 = stackPanel2.Children;
		TextBlock textBlock4;
		TextBlock textBlock3 = (textBlock4 = new TextBlock());
		((ISupportInitialize)textBlock3).BeginInit();
		children3.Add(textBlock3);
		textBlock4.Text = "默认工作目录在软件文件夹内。删除软件前请把工程和备份移到其他位置。";
		textBlock4.TextWrapping = TextWrapping.Wrap;
		textBlock4.Classes.Add("muted");
		((ISupportInitialize)textBlock4).EndInit();
		((ISupportInitialize)stackPanel2).EndInit();
		Controls children4 = grid4.Children;
		ScrollViewer scrollViewer2;
		ScrollViewer scrollViewer = (scrollViewer2 = new ScrollViewer());
		((ISupportInitialize)scrollViewer).BeginInit();
		children4.Add(scrollViewer);
		ScrollViewer scrollViewer4;
		ScrollViewer scrollViewer3 = (scrollViewer4 = scrollViewer2);
		context.PushParent(scrollViewer4);
		Grid.SetRow(scrollViewer4, 1);
		StackPanel stackPanel4;
		StackPanel stackPanel3 = (stackPanel4 = new StackPanel());
		((ISupportInitialize)stackPanel3).BeginInit();
		scrollViewer4.Content = stackPanel3;
		StackPanel stackPanel6;
		StackPanel stackPanel5 = (stackPanel6 = stackPanel4);
		context.PushParent(stackPanel6);
		stackPanel6.Spacing = 7.0;
		stackPanel6.Margin = new Thickness(0.0, 0.0, 10.0, 0.0);
		Controls children5 = stackPanel6.Children;
		TextBlock textBlock6;
		TextBlock textBlock5 = (textBlock6 = new TextBlock());
		((ISupportInitialize)textBlock5).BeginInit();
		children5.Add(textBlock5);
		textBlock6.Text = "项目标题";
		((ISupportInitialize)textBlock6).EndInit();
		Controls children6 = stackPanel6.Children;
		TextBox textBox2;
		TextBox textBox = (textBox2 = new TextBox());
		((ISupportInitialize)textBox).BeginInit();
		children6.Add(textBox);
		textBox2.Name = "ModTitle";
		object element = textBox2;
		context.AvaloniaNameScope.Register("ModTitle", element);
		textBox2.PlaceholderText = "例如，月光档案";
		((ISupportInitialize)textBox2).EndInit();
		Controls children7 = stackPanel6.Children;
		Grid grid6;
		Grid grid5 = (grid6 = new Grid());
		((ISupportInitialize)grid5).BeginInit();
		children7.Add(grid5);
		ColumnDefinitions columnDefinitions = new ColumnDefinitions();
		columnDefinitions.Capacity = 2;
		columnDefinitions.Add(new ColumnDefinition(new GridLength(1.0, GridUnitType.Star)));
		columnDefinitions.Add(new ColumnDefinition(new GridLength(115.0, GridUnitType.Pixel)));
		grid6.ColumnDefinitions = columnDefinitions;
		grid6.ColumnSpacing = 12.0;
		RowDefinitions rowDefinitions2 = new RowDefinitions();
		rowDefinitions2.Capacity = 2;
		rowDefinitions2.Add(new RowDefinition(new GridLength(0.0, GridUnitType.Auto)));
		rowDefinitions2.Add(new RowDefinition(new GridLength(0.0, GridUnitType.Auto)));
		grid6.RowDefinitions = rowDefinitions2;
		grid6.RowSpacing = 7.0;
		grid6.Margin = new Thickness(0.0, 6.0, 0.0, 0.0);
		Controls children8 = grid6.Children;
		TextBlock textBlock8;
		TextBlock textBlock7 = (textBlock8 = new TextBlock());
		((ISupportInitialize)textBlock7).BeginInit();
		children8.Add(textBlock7);
		textBlock8.Text = "唯一 ID";
		((ISupportInitialize)textBlock8).EndInit();
		Controls children9 = grid6.Children;
		TextBlock textBlock10;
		TextBlock textBlock9 = (textBlock10 = new TextBlock());
		((ISupportInitialize)textBlock9).BeginInit();
		children9.Add(textBlock9);
		Grid.SetColumn(textBlock10, 1);
		textBlock10.Text = "默认语言";
		((ISupportInitialize)textBlock10).EndInit();
		Controls children10 = grid6.Children;
		TextBox textBox4;
		TextBox textBox3 = (textBox4 = new TextBox());
		((ISupportInitialize)textBox3).BeginInit();
		children10.Add(textBox3);
		Grid.SetRow(textBox4, 1);
		textBox4.Name = "Identity";
		element = textBox4;
		context.AvaloniaNameScope.Register("Identity", element);
		textBox4.PlaceholderText = "例如，MoonArchive";
		((ISupportInitialize)textBox4).EndInit();
		Controls children11 = grid6.Children;
		TextBox textBox6;
		TextBox textBox5 = (textBox6 = new TextBox());
		((ISupportInitialize)textBox5).BeginInit();
		children11.Add(textBox5);
		Grid.SetRow(textBox6, 1);
		Grid.SetColumn(textBox6, 1);
		textBox6.Name = "Language";
		element = textBox6;
		context.AvaloniaNameScope.Register("Language", element);
		textBox6.PlaceholderText = "cn";
		textBox6.MaxLength = 32;
		((ISupportInitialize)textBox6).EndInit();
		((ISupportInitialize)grid6).EndInit();
		Controls children12 = stackPanel6.Children;
		TextBlock textBlock12;
		TextBlock textBlock11 = (textBlock12 = new TextBlock());
		((ISupportInitialize)textBlock11).BeginInit();
		children12.Add(textBlock11);
		textBlock12.Classes.Add("muted");
		textBlock12.TextWrapping = TextWrapping.Wrap;
		textBlock12.FontSize = 12.0;
		textBlock12.Text = "ID 建议使用英文、数字、下划线或连字符。常用语言代码有 cn、en、jp、kr。";
		((ISupportInitialize)textBlock12).EndInit();
		Controls children13 = stackPanel6.Children;
		TextBlock textBlock14;
		TextBlock textBlock13 = (textBlock14 = new TextBlock());
		((ISupportInitialize)textBlock13).BeginInit();
		children13.Add(textBlock13);
		textBlock14.Text = "项目简介（选填）";
		textBlock14.Margin = new Thickness(0.0, 7.0, 0.0, 0.0);
		((ISupportInitialize)textBlock14).EndInit();
		Controls children14 = stackPanel6.Children;
		TextBox textBox8;
		TextBox textBox7 = (textBox8 = new TextBox());
		((ISupportInitialize)textBox7).BeginInit();
		children14.Add(textBox7);
		textBox8.Name = "Summary";
		element = textBox8;
		context.AvaloniaNameScope.Register("Summary", element);
		textBox8.AcceptsReturn = true;
		textBox8.Height = 78.0;
		textBox8.TextWrapping = TextWrapping.Wrap;
		textBox8.PlaceholderText = "简要描述这个 Mod 的内容";
		((ISupportInitialize)textBox8).EndInit();
		Controls children15 = stackPanel6.Children;
		CheckBox checkBox2;
		CheckBox checkBox = (checkBox2 = new CheckBox());
		((ISupportInitialize)checkBox).BeginInit();
		children15.Add(checkBox);
		checkBox2.Name = "IncludeInvitation";
		element = checkBox2;
		context.AvaloniaNameScope.Register("IncludeInvitation", element);
		checkBox2.Content = "完整接待示例（含基础示例、敌人、牌组、掉落和台词）";
		((ISupportInitialize)checkBox2).EndInit();
		Controls children16 = stackPanel6.Children;
		CheckBox checkBox4;
		CheckBox checkBox3 = (checkBox4 = new CheckBox());
		((ISupportInitialize)checkBox3).BeginInit();
		children16.Add(checkBox3);
		checkBox4.Name = "IncludeExample";
		element = checkBox4;
		context.AvaloniaNameScope.Register("IncludeExample", element);
		checkBox4.Content = "加入示例数据（战斗书页、核心书页、被动各一项）";
		ToolTip.SetTip(checkBox4, "提供用于练习编辑和打包的可修改记录，不含脚本和游戏资源。");
		((ISupportInitialize)checkBox4).EndInit();
		Controls children17 = stackPanel6.Children;
		Border border2;
		Border border = (border2 = new Border());
		((ISupportInitialize)border).BeginInit();
		children17.Add(border);
		Border border4;
		Border border3 = (border4 = border2);
		context.PushParent(border4);
		border4.CornerRadius = new CornerRadius(8.0, 8.0, 8.0, 8.0);
		border4.Padding = new Thickness(12.0, 12.0, 12.0, 12.0);
		StyledProperty<IBrush?> backgroundProperty2 = Border.BackgroundProperty;
		DynamicResourceExtension dynamicResourceExtension2 = new DynamicResourceExtension("PanelSecondaryBrush");
		context.ProvideTargetProperty = Border.BackgroundProperty;
		BindingBase binding2 = dynamicResourceExtension2.ProvideValue(context);
		context.ProvideTargetProperty = null;
		border4.Bind(backgroundProperty2, binding2);
		border4.Margin = new Thickness(0.0, 5.0, 0.0, 0.0);
		StackPanel stackPanel8;
		StackPanel stackPanel7 = (stackPanel8 = new StackPanel());
		((ISupportInitialize)stackPanel7).BeginInit();
		border4.Child = stackPanel7;
		stackPanel8.Spacing = 5.0;
		Controls children18 = stackPanel8.Children;
		TextBlock textBlock16;
		TextBlock textBlock15 = (textBlock16 = new TextBlock());
		((ISupportInitialize)textBlock15).BeginInit();
		children18.Add(textBlock15);
		textBlock16.Text = "项目目录";
		textBlock16.Classes.Add("muted");
		textBlock16.FontSize = 12.0;
		((ISupportInitialize)textBlock16).EndInit();
		Controls children19 = stackPanel8.Children;
		SelectableTextBlock selectableTextBlock2;
		SelectableTextBlock selectableTextBlock = (selectableTextBlock2 = new SelectableTextBlock());
		((ISupportInitialize)selectableTextBlock).BeginInit();
		children19.Add(selectableTextBlock);
		selectableTextBlock2.Name = "Destination";
		element = selectableTextBlock2;
		context.AvaloniaNameScope.Register("Destination", element);
		selectableTextBlock2.TextWrapping = TextWrapping.Wrap;
		selectableTextBlock2.FontSize = 13.0;
		((ISupportInitialize)selectableTextBlock2).EndInit();
		((ISupportInitialize)stackPanel8).EndInit();
		context.PopParent();
		((ISupportInitialize)border3).EndInit();
		Controls children20 = stackPanel6.Children;
		TextBlock textBlock18;
		TextBlock textBlock17 = (textBlock18 = new TextBlock());
		((ISupportInitialize)textBlock17).BeginInit();
		children20.Add(textBlock17);
		textBlock18.Name = "Feedback";
		element = textBlock18;
		context.AvaloniaNameScope.Register("Feedback", element);
		textBlock18.FontWeight = FontWeight.DemiBold;
		textBlock18.TextWrapping = TextWrapping.Wrap;
		textBlock18.IsVisible = false;
		((ISupportInitialize)textBlock18).EndInit();
		context.PopParent();
		((ISupportInitialize)stackPanel5).EndInit();
		context.PopParent();
		((ISupportInitialize)scrollViewer3).EndInit();
		Controls children21 = grid4.Children;
		StackPanel stackPanel10;
		StackPanel stackPanel9 = (stackPanel10 = new StackPanel());
		((ISupportInitialize)stackPanel9).BeginInit();
		children21.Add(stackPanel9);
		Grid.SetRow(stackPanel10, 2);
		stackPanel10.Spacing = 8.0;
		stackPanel10.Orientation = Orientation.Horizontal;
		stackPanel10.HorizontalAlignment = HorizontalAlignment.Right;
		Controls children22 = stackPanel10.Children;
		Button button2;
		Button button = (button2 = new Button());
		((ISupportInitialize)button).BeginInit();
		children22.Add(button);
		button2.Content = "取消";
		button2.IsCancel = true;
		button2.AddHandler((RoutedEvent)Button.ClickEvent, (Delegate)new EventHandler<RoutedEventArgs>(context.RootObject.Cancel_Click), RoutingStrategies.Direct | RoutingStrategies.Bubble, false);
		((ISupportInitialize)button2).EndInit();
		Controls children23 = stackPanel10.Children;
		Button button5;
		Button button4 = (button5 = new Button());
		((ISupportInitialize)button4).BeginInit();
		children23.Add(button4);
		button5.Content = "创建项目";
		button5.IsDefault = true;
		button5.Name = "Create";
		element = button5;
		context.AvaloniaNameScope.Register("Create", element);
		button5.Classes.Add("primary");
		button5.AddHandler((RoutedEvent)Button.ClickEvent, (Delegate)new EventHandler<RoutedEventArgs>(context.RootObject.Create_Click), RoutingStrategies.Direct | RoutingStrategies.Bubble, false);
		((ISupportInitialize)button5).EndInit();
		((ISupportInitialize)stackPanel10).EndInit();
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
	private static void _0021XamlIlPopulateTrampoline(CreateProjectWindow P_0)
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
