using System;
using System.CodeDom.Compiler;
using System.Collections.Generic;
using System.ComponentModel;
using System.Diagnostics.CodeAnalysis;
using System.IO;
using System.Linq;
using System.Runtime.CompilerServices;
using System.Text.RegularExpressions;
using System.Xml.Linq;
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
using CompiledAvaloniaXaml;
using RuinaModStudio.Models;
using RuinaModStudio.Services;

namespace RuinaModStudio.Views;

public class PassivePickerWindow : Window
{
	[CompilerGenerated]
	private class ________________________0001_0001_0001_0001
	{
		public static object Build_1(IServiceProvider P_0)
		{
			XamlIlContext.Context<PassivePickerWindow> context = CreateContext(P_0);
			context.IntermediateRoot = new CheckBox();
			object obj = context.IntermediateRoot;
			((ISupportInitialize)obj).BeginInit();
			CheckBox checkBox = (CheckBox)obj;
			context.PushParent(checkBox);
			StyledProperty<bool?> isCheckedProperty = ToggleButton.IsCheckedProperty;
			CompiledBindingExtension compiledBindingExtension = new CompiledBindingExtension(new CompiledBindingPathBuilder().Property(XamlIlHelpers.____________________________0001_0001_0001_0001(), PropertyInfoAccessorFactory.CreateInpcPropertyAccessor, acceptsNull: false).Build());
			context.ProvideTargetProperty = ToggleButton.IsCheckedProperty;
			CompiledBinding binding = compiledBindingExtension.ProvideValue(context);
			context.ProvideTargetProperty = null;
			checkBox.Bind(isCheckedProperty, binding);
			checkBox.HorizontalAlignment = HorizontalAlignment.Stretch;
			checkBox.VerticalAlignment = VerticalAlignment.Top;
			StackPanel stackPanel2;
			StackPanel stackPanel = (stackPanel2 = new StackPanel());
			((ISupportInitialize)stackPanel).BeginInit();
			checkBox.Content = stackPanel;
			StackPanel stackPanel4;
			StackPanel stackPanel3 = (stackPanel4 = stackPanel2);
			context.PushParent(stackPanel4);
			stackPanel4.Orientation = Orientation.Horizontal;
			stackPanel4.Spacing = 8.0;
			Controls children = stackPanel4.Children;
			TextBlock textBlock2;
			TextBlock textBlock = (textBlock2 = new TextBlock());
			((ISupportInitialize)textBlock).BeginInit();
			children.Add(textBlock);
			TextBlock textBlock4;
			TextBlock textBlock3 = (textBlock4 = textBlock2);
			context.PushParent(textBlock4);
			TextBlock textBlock5 = textBlock4;
			StyledProperty<string?> textProperty = TextBlock.TextProperty;
			CompiledBindingExtension compiledBindingExtension2 = new CompiledBindingExtension(new CompiledBindingPathBuilder().Property(XamlIlHelpers._______________________________0001_0001_0001_0001(), PropertyInfoAccessorFactory.CreateInpcPropertyAccessor, acceptsNull: false).Build());
			context.ProvideTargetProperty = TextBlock.TextProperty;
			CompiledBinding binding2 = compiledBindingExtension2.ProvideValue(context);
			context.ProvideTargetProperty = null;
			textBlock5.Bind(textProperty, binding2);
			textBlock5.VerticalAlignment = VerticalAlignment.Center;
			textBlock5.TextWrapping = TextWrapping.Wrap;
			context.PopParent();
			((ISupportInitialize)textBlock3).EndInit();
			Controls children2 = stackPanel4.Children;
			TextBlock textBlock7;
			TextBlock textBlock6 = (textBlock7 = new TextBlock());
			((ISupportInitialize)textBlock6).BeginInit();
			children2.Add(textBlock6);
			TextBlock textBlock8 = (textBlock4 = textBlock7);
			context.PushParent(textBlock4);
			TextBlock textBlock9 = textBlock4;
			StyledProperty<string?> textProperty2 = TextBlock.TextProperty;
			CompiledBindingExtension compiledBindingExtension3 = new CompiledBindingExtension(new CompiledBindingPathBuilder().Property(XamlIlHelpers.___________________________________0001_0001_0001_0001(), PropertyInfoAccessorFactory.CreateInpcPropertyAccessor, acceptsNull: false).Build());
			context.ProvideTargetProperty = TextBlock.TextProperty;
			CompiledBinding binding3 = compiledBindingExtension3.ProvideValue(context);
			context.ProvideTargetProperty = null;
			textBlock9.Bind(textProperty2, binding3);
			textBlock9.Classes.Add("muted");
			textBlock9.Classes.Add("small");
			textBlock9.VerticalAlignment = VerticalAlignment.Center;
			textBlock9.TextWrapping = TextWrapping.Wrap;
			textBlock9.MaxWidth = 400.0;
			context.PopParent();
			((ISupportInitialize)textBlock8).EndInit();
			context.PopParent();
			((ISupportInitialize)stackPanel3).EndInit();
			context.PopParent();
			((ISupportInitialize)obj).EndInit();
			return obj;
		}

		public static XamlIlContext.Context<PassivePickerWindow> CreateContext(IServiceProvider P_0)
		{
			XamlIlContext.Context<PassivePickerWindow> context = new XamlIlContext.Context<PassivePickerWindow>(P_0, new object[1] { _0021AvaloniaResources.NamespaceInfo_003A_002FViews_002FPassivePickerWindow_002Eaxaml.Singleton }, "avares://RuinaModStudio/Views/PassivePickerWindow.axaml");
			if (P_0 != null)
			{
				object service = P_0.GetService(typeof(IRootObjectProvider));
				if (service != null)
				{
					service = ((IRootObjectProvider)service).RootObject;
					context.RootObject = (PassivePickerWindow)service;
				}
			}
			return context;
		}
	}

	private readonly ModProject _project;

	private List<PassiveChoice> _all = new List<PassiveChoice>();

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal TextBox SearchBox;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal ListBox PassiveBox;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal TextBox ResultBox;

	[CompilerGenerated]
	private static Action<object> _0021XamlIlPopulateOverride = null;

	public PassivePickerWindow()
		: this(new ModProject(), "")
	{
	}

	public PassivePickerWindow(ModProject project, string currentIds)
	{
		InitializeComponent();
		_project = project;
		ResultBox.Text = currentIds ?? "";
		HashSet<string> chosen = new HashSet<string>((currentIds ?? "").Split(',', StringSplitOptions.RemoveEmptyEntries | StringSplitOptions.TrimEntries), StringComparer.OrdinalIgnoreCase);
		Dictionary<string, (string Name, string Description)> details = LoadDetails(project);
		List<PassiveChoice> entries = new List<PassiveChoice>();
		HashSet<string> seen = new HashSet<string>(StringComparer.OrdinalIgnoreCase);
		foreach (V10Features.BatchTarget item in V10Features.CollectBatchTargets(project, "passive"))
		{
			Add(item.Id, item.Name);
		}
		foreach (EffectPreset item2 in EffectPresetService.All.Where((EffectPreset p) => p.Category == "passive"))
		{
			Match match = Regex.Match(item2.Script, "(?<!\\d)(\\d{4,7})(?!\\d)");
			if (match.Success)
			{
				Add(match.Groups[1].Value, item2.Name);
			}
		}
		_all = entries;
		Refresh();
		void Add(string id, string fallbackName)
		{
			if (!string.IsNullOrWhiteSpace(id) && seen.Add(id))
			{
				details.TryGetValue(id, out (string, string) value);
				List<PassiveChoice> list = entries;
				PassiveChoice passiveChoice = new PassiveChoice
				{
					Id = id
				};
				string name;
				if (!string.IsNullOrWhiteSpace(value.Item1))
				{
					(name, _) = value;
				}
				else
				{
					name = fallbackName;
				}
				passiveChoice.Name = name;
				passiveChoice.Description = value.Item2;
				passiveChoice.Selected = chosen.Contains(id);
				list.Add(passiveChoice);
			}
		}
	}

	private static Dictionary<string, (string Name, string Description)> LoadDetails(ModProject project)
	{
		Dictionary<string, (string, string)> dictionary = new Dictionary<string, (string, string)>(StringComparer.OrdinalIgnoreCase);
		try
		{
			foreach (string item3 in new ModProjectService().LocalizationFiles(project, "PassiveDescInfo", "PassiveDesc", "_PassiveDesc.txt"))
			{
				if (!File.Exists(item3))
				{
					continue;
				}
				foreach (XElement item4 in XDocument.Load(item3).Descendants("PassiveDesc"))
				{
					string text = (string?)item4.Attribute("ID");
					if (string.IsNullOrWhiteSpace(text))
					{
						continue;
					}
					string text2 = item4.Element("Name")?.Value?.Trim() ?? "";
					string text3 = item4.Element("Desc")?.Value?.Trim() ?? "";
					if (text2.Length != 0 || text3.Length != 0)
					{
						(string, string) valueOrDefault = dictionary.GetValueOrDefault(text);
						string item;
						if (!string.IsNullOrWhiteSpace(valueOrDefault.Item1))
						{
							(item, _) = valueOrDefault;
						}
						else
						{
							item = text2;
						}
						dictionary[text] = (item, string.IsNullOrWhiteSpace(valueOrDefault.Item2) ? text3 : valueOrDefault.Item2);
					}
				}
			}
		}
		catch
		{
		}
		foreach (EffectPreset item5 in EffectPresetService.All.Where((EffectPreset p) => p.Category == "passive"))
		{
			Match match = Regex.Match(item5.Script, "(?<!\\d)(\\d{4,7})(?!\\d)");
			if (match.Success)
			{
				string value = match.Groups[1].Value;
				(string, string) valueOrDefault2 = dictionary.GetValueOrDefault(value);
				string item2;
				if (!string.IsNullOrWhiteSpace(valueOrDefault2.Item1))
				{
					(item2, _) = valueOrDefault2;
				}
				else
				{
					item2 = item5.Name;
				}
				dictionary[value] = (item2, string.IsNullOrWhiteSpace(valueOrDefault2.Item2) ? item5.Description : valueOrDefault2.Item2);
			}
		}
		return dictionary;
	}

	private void Refresh()
	{
		string q = SearchBox.Text?.Trim() ?? "";
		PassiveBox.ItemsSource = _all.Where((PassiveChoice p) => q.Length == 0 || p.Id.Contains(q, StringComparison.OrdinalIgnoreCase) || p.Name.Contains(q, StringComparison.OrdinalIgnoreCase) || p.Description.Contains(q, StringComparison.OrdinalIgnoreCase)).ToList();
	}

	private void SearchBox_TextChanged(object? sender, TextChangedEventArgs e)
	{
		Refresh();
	}

	private void Apply_Click(object? sender, RoutedEventArgs e)
	{
		List<string> values = (ResultBox.Text ?? "").Split(',', StringSplitOptions.RemoveEmptyEntries | StringSplitOptions.TrimEntries).Concat(from p in _all
			where p.Selected
			select p.Id).Distinct(StringComparer.OrdinalIgnoreCase)
			.ToList();
		Close(string.Join(",", values));
	}

	private void Cancel_Click(object? sender, RoutedEventArgs e)
	{
		Close(null);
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
		SearchBox = ((nameScope != null) ? nameScope.Find<TextBox>("SearchBox") : null);
		PassiveBox = ((nameScope != null) ? nameScope.Find<ListBox>("PassiveBox") : null);
		ResultBox = ((nameScope != null) ? nameScope.Find<TextBox>("ResultBox") : null);
	}

	[CompilerGenerated]
	private unsafe static void _0021XamlIlPopulate(IServiceProvider P_0, PassivePickerWindow P_1)
	{
		XamlIlContext.Context<PassivePickerWindow> context = new XamlIlContext.Context<PassivePickerWindow>(P_0, new object[1] { _0021AvaloniaResources.NamespaceInfo_003A_002FViews_002FPassivePickerWindow_002Eaxaml.Singleton }, "avares://RuinaModStudio/Views/PassivePickerWindow.axaml")
		{
			RootObject = P_1,
			IntermediateRoot = P_1
		};
		((ISupportInitialize)P_1).BeginInit();
		context.PushParent(P_1);
		P_1.Title = "可视化选择被动";
		P_1.Width = 620.0;
		P_1.Height = 560.0;
		P_1.MinWidth = 480.0;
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
		grid4.Margin = new Thickness(18.0, 18.0, 18.0, 18.0);
		RowDefinitions rowDefinitions = new RowDefinitions();
		rowDefinitions.Capacity = 4;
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
		textBlock2.TextWrapping = TextWrapping.Wrap;
		textBlock2.Classes.Add("muted");
		textBlock2.Text = "勾选被动能力或官方预设，按名称与效果筛选后自动生成逗号分隔的被动 ID 列表。也可手动编辑下方文本框。";
		((ISupportInitialize)textBlock2).EndInit();
		Controls children2 = grid4.Children;
		TextBox textBox2;
		TextBox textBox = (textBox2 = new TextBox());
		((ISupportInitialize)textBox).BeginInit();
		children2.Add(textBox);
		textBox2.Name = "SearchBox";
		object element = textBox2;
		context.AvaloniaNameScope.Register("SearchBox", element);
		Grid.SetRow(textBox2, 1);
		textBox2.VerticalContentAlignment = VerticalAlignment.Center;
		textBox2.PlaceholderText = "搜索被动 ID 或名称";
		textBox2.AddHandler(TextBox.TextChangedEvent, context.RootObject.SearchBox_TextChanged);
		((ISupportInitialize)textBox2).EndInit();
		Controls children3 = grid4.Children;
		ListBox listBox2;
		ListBox listBox = (listBox2 = new ListBox());
		((ISupportInitialize)listBox).BeginInit();
		children3.Add(listBox);
		ListBox listBox4;
		ListBox listBox3 = (listBox4 = listBox2);
		context.PushParent(listBox4);
		listBox4.Name = "PassiveBox";
		element = listBox4;
		context.AvaloniaNameScope.Register("PassiveBox", element);
		Grid.SetRow(listBox4, 2);
		listBox4.SelectionMode = SelectionMode.Multiple;
		StyledProperty<IBrush?> borderBrushProperty = TemplatedControl.BorderBrushProperty;
		DynamicResourceExtension dynamicResourceExtension2 = new DynamicResourceExtension("PanelBorderBrush");
		context.ProvideTargetProperty = TemplatedControl.BorderBrushProperty;
		BindingBase binding2 = dynamicResourceExtension2.ProvideValue(context);
		context.ProvideTargetProperty = null;
		listBox4.Bind(borderBrushProperty, binding2);
		listBox4.BorderThickness = new Thickness(1.0, 1.0, 1.0, 1.0);
		listBox4.CornerRadius = new CornerRadius(8.0, 8.0, 8.0, 8.0);
		ScrollViewer.SetHorizontalScrollBarVisibility(listBox4, ScrollBarVisibility.Disabled);
		DataTemplate dataTemplate;
		DataTemplate itemTemplate = (dataTemplate = new DataTemplate());
		context.PushParent(dataTemplate);
		dataTemplate.DataType = typeof(PassiveChoice);
		dataTemplate.Content = XamlIlRuntimeHelpers.DeferredTransformationFactoryV3<Control>((nint)(delegate*<IServiceProvider, object>)(&________________________0001_0001_0001_0001.Build_1), context);
		context.PopParent();
		listBox4.ItemTemplate = itemTemplate;
		context.PopParent();
		((ISupportInitialize)listBox3).EndInit();
		Controls children4 = grid4.Children;
		StackPanel stackPanel2;
		StackPanel stackPanel = (stackPanel2 = new StackPanel());
		((ISupportInitialize)stackPanel).BeginInit();
		children4.Add(stackPanel);
		Grid.SetRow(stackPanel2, 3);
		stackPanel2.Spacing = 8.0;
		Controls children5 = stackPanel2.Children;
		TextBlock textBlock4;
		TextBlock textBlock3 = (textBlock4 = new TextBlock());
		((ISupportInitialize)textBlock3).BeginInit();
		children5.Add(textBlock3);
		textBlock4.Text = "被动 ID 列表";
		textBlock4.FontSize = 13.0;
		textBlock4.FontWeight = FontWeight.DemiBold;
		((ISupportInitialize)textBlock4).EndInit();
		Controls children6 = stackPanel2.Children;
		TextBox textBox5;
		TextBox textBox4 = (textBox5 = new TextBox());
		((ISupportInitialize)textBox4).BeginInit();
		children6.Add(textBox4);
		textBox5.Name = "ResultBox";
		element = textBox5;
		context.AvaloniaNameScope.Register("ResultBox", element);
		textBox5.TextWrapping = TextWrapping.Wrap;
		ScrollViewer.SetHorizontalScrollBarVisibility(textBox5, ScrollBarVisibility.Disabled);
		textBox5.MinHeight = 60.0;
		((ISupportInitialize)textBox5).EndInit();
		Controls children7 = stackPanel2.Children;
		StackPanel stackPanel4;
		StackPanel stackPanel3 = (stackPanel4 = new StackPanel());
		((ISupportInitialize)stackPanel3).BeginInit();
		children7.Add(stackPanel3);
		stackPanel4.Orientation = Orientation.Horizontal;
		stackPanel4.HorizontalAlignment = HorizontalAlignment.Right;
		stackPanel4.Spacing = 10.0;
		Controls children8 = stackPanel4.Children;
		Button button2;
		Button button = (button2 = new Button());
		((ISupportInitialize)button).BeginInit();
		children8.Add(button);
		button2.Content = "取消";
		button2.AddHandler((RoutedEvent)Button.ClickEvent, (Delegate)new EventHandler<RoutedEventArgs>(context.RootObject.Cancel_Click), RoutingStrategies.Direct | RoutingStrategies.Bubble, false);
		((ISupportInitialize)button2).EndInit();
		Controls children9 = stackPanel4.Children;
		Button button5;
		Button button4 = (button5 = new Button());
		((ISupportInitialize)button4).BeginInit();
		children9.Add(button4);
		button5.Classes.Add("primary");
		button5.Content = "应用到核心书页";
		button5.AddHandler((RoutedEvent)Button.ClickEvent, (Delegate)new EventHandler<RoutedEventArgs>(context.RootObject.Apply_Click), RoutingStrategies.Direct | RoutingStrategies.Bubble, false);
		((ISupportInitialize)button5).EndInit();
		((ISupportInitialize)stackPanel4).EndInit();
		((ISupportInitialize)stackPanel2).EndInit();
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
	private static void _0021XamlIlPopulateTrampoline(PassivePickerWindow P_0)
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
