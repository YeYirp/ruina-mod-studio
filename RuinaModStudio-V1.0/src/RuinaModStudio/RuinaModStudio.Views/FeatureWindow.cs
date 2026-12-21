using System;
using System.CodeDom.Compiler;
using System.Collections.Generic;
using System.ComponentModel;
using System.Diagnostics.CodeAnalysis;
using System.Linq;
using System.Runtime.CompilerServices;
using System.Threading.Tasks;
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
using RuinaModStudio.Services;

namespace RuinaModStudio.Views;

public class FeatureWindow : Window
{
	private readonly Dictionary<Feature, CheckBox> _checks = new Dictionary<Feature, CheckBox>();

	private readonly Dictionary<string, StackPanel> _headers = new Dictionary<string, StackPanel>();

	private bool _applying;

	private readonly Dictionary<Feature, Button> _modes = new Dictionary<Feature, Button>();

	private readonly Dictionary<Feature, Button> _dependencies = new Dictionary<Feature, Button>();

	internal readonly HashSet<string> Hidden = new HashSet<string>(StringComparer.OrdinalIgnoreCase);

	internal readonly HashSet<string> Temporary = new HashSet<string>(StringComparer.OrdinalIgnoreCase);

	private readonly HashSet<string> _pending = new HashSet<string>(StringComparer.OrdinalIgnoreCase);

	private readonly HashSet<string> _reviewed = new HashSet<string>(StringComparer.OrdinalIgnoreCase);

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal TextBlock Counter;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal ComboBox Profiles;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal TextBox Search;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Button Suggestions;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Button RestoreDefault;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Button HideOptional;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal StackPanel Rows;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal TextBlock Hint;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Button Apply;

	[CompilerGenerated]
	private static Action<object> _0021XamlIlPopulateOverride = null;

	internal List<string> RemainingSuggestions => _pending.Except(_reviewed).ToList();

	public FeatureWindow()
		: this(Array.Empty<string>())
	{
	}

	internal FeatureWindow(IEnumerable<string> disabled, IEnumerable<string>? hidden = null, IEnumerable<string>? pending = null, IEnumerable<string>? temporary = null)
	{
		FeatureWindow featureWindow = this;
		InitializeComponent();
		Temporary.UnionWith(temporary ?? Array.Empty<string>());
		Hidden.UnionWith(hidden ?? Array.Empty<string>());
		_pending.UnionWith(pending ?? Array.Empty<string>());
		Suggestions.IsVisible = _pending.Count > 0;
		Suggestions.Content = $"新增 {_pending.Count} 项";
		Suggestions.Click += (object? _, RoutedEventArgs _) =>
		{
			featureWindow.Search.Text = ((featureWindow.Search.Text == "新增") ? "" : "新增");
		};
		foreach (Feature item2 in FeatureCatalog.Items.OrderBy((Feature x) => x.Group))
		{
			Feature f = item2;
			if (!_headers.ContainsKey(f.Group))
			{
				TextBlock item = new TextBlock
				{
					Text = f.Group,
					FontWeight = FontWeight.DemiBold,
					Margin = new Thickness(2.0, 10.0, 0.0, 3.0),
					FontSize = 16.0
				};
				StackPanel stackPanel = new StackPanel
				{
					Orientation = Orientation.Horizontal,
					Spacing = 6.0
				};
				stackPanel.Children.Add(item);
				StudioPanel.Command(stackPanel, "启用本组", () =>
				{
					Toggle(on: true);
				});
				StudioPanel.Command(stackPanel, "关闭本组", () =>
				{
					Toggle(on: false);
				});
				Rows.Children.Add(stackPanel);
				_headers.Add(f.Group, stackPanel);
			}
			StackPanel stackPanel2 = new StackPanel
			{
				Spacing = 1.0
			};
			stackPanel2.Children.Add(new TextBlock
			{
				Text = (_pending.Contains(f.Id) ? "新增   ·   " : "") + f.Title,
				FontWeight = FontWeight.DemiBold
			});
			stackPanel2.Children.Add(new TextBlock
			{
				Text = f.Description,
				Classes = { "muted" },
				FontSize = 12.0,
				TextWrapping = TextWrapping.Wrap
			});
			CheckBox checkBox = new CheckBox
			{
				Content = stackPanel2,
				Tag = f.Id,
				HorizontalAlignment = HorizontalAlignment.Stretch,
				Padding = new Thickness(12.0, 6.0),
				IsChecked = FeatureCatalog.Enabled(disabled, f.Id)
			};
			checkBox.IsCheckedChanged += (object? _, RoutedEventArgs _) =>
			{
				if (!featureWindow._applying)
				{
					featureWindow._reviewed.Add(f.Id);
					featureWindow.Temporary.Remove(f.Id);
					featureWindow.Hidden.Remove(f.Id);
					featureWindow.Profiles.SelectedItem = "自定义";
					featureWindow.Refresh();
				}
			};
			_checks.Add(f, checkBox);
			Grid grid = new Grid
			{
				ColumnDefinitions = new ColumnDefinitions("*,Auto,Auto")
			};
			grid.Children.Add(checkBox);
			Button button = new Button
			{
				VerticalAlignment = VerticalAlignment.Center,
				Margin = new Thickness(5.0, 0.0)
			};
			button.Click += (object? _, RoutedEventArgs _) =>
			{
				featureWindow._reviewed.Add(f.Id);
				featureWindow.Temporary.Remove(f.Id);
				if (!featureWindow.Hidden.Remove(f.Id))
				{
					featureWindow.Hidden.Add(f.Id);
				}
				featureWindow.Profiles.SelectedItem = "自定义";
				featureWindow.Refresh();
			};
			_modes.Add(f, button);
			Grid.SetColumn(button, 2);
			grid.Children.Add(button);
			if (FeatureCatalog.Parent(f.Id) != null || FeatureCatalog.ExternalRequirement(f.Id) != null || FeatureCatalog.Items.Any((Feature other) => FeatureCatalog.Parent(other.Id) == f.Id))
			{
				Button button2 = new Button
				{
					Content = "依赖",
					VerticalAlignment = VerticalAlignment.Center
				};
				button2.Click += async (object? _, RoutedEventArgs _) =>
				{
					await featureWindow.ExplainDependency(f);
				};
				_dependencies.Add(f, button2);
				Grid.SetColumn(button2, 1);
				grid.Children.Add(button2);
			}
			Rows.Children.Add(grid);
			void Toggle(bool on)
			{
				featureWindow._applying = true;
				foreach (var (feature2, checkBox3) in featureWindow._checks)
				{
					if (feature2.Group == f.Group && checkBox3.IsVisible)
					{
						checkBox3.IsChecked = on;
						featureWindow.Hidden.Remove(feature2.Id);
						featureWindow.Temporary.Remove(feature2.Id);
						featureWindow._reviewed.Add(feature2.Id);
					}
				}
				featureWindow._applying = false;
				featureWindow.Profiles.SelectedItem = "自定义";
				featureWindow.Refresh();
			}
		}
		Profiles.ItemsSource = FeatureCatalog.Profiles.Keys.Append("自定义").ToArray();
		Profiles.SelectedItem = ((Hidden.Count == 0 && Temporary.Count == 0) ? (FeatureCatalog.Profiles.FirstOrDefault((KeyValuePair<string, string[]> p) => featureWindow.Disabled().SetEquals(p.Value)).Key ?? "自定义") : "自定义");
		Profiles.SelectionChanged += (object? _, SelectionChangedEventArgs _) =>
		{
			if (featureWindow.Profiles.SelectedItem is string key && FeatureCatalog.Profiles.TryGetValue(key, out string[] value))
			{
				featureWindow.SetDisabled(value);
			}
		};
		RestoreDefault.Click += (object? _, RoutedEventArgs _) =>
		{
			featureWindow.Profiles.SelectedItem = "新手";
			featureWindow.SetDisabled(FeatureCatalog.Profiles["新手"]);
		};
		Search.TextChanged += (object? _, TextChangedEventArgs _) =>
		{
			featureWindow.Refresh();
		};
		HideOptional.Click += (object? _, RoutedEventArgs _) =>
		{
			featureWindow.Profiles.SelectedItem = "自定义";
			featureWindow.SetDisabled(featureWindow._checks.Keys.Select((Feature feature) => feature.Id));
		};
		Apply.Click += (object? _, RoutedEventArgs _) =>
		{
			HashSet<string> hashSet = featureWindow.Disabled();
			string[] array = featureWindow.Temporary.ToArray();
			foreach (string key in array)
			{
				if (!featureWindow._checks.Keys.Any((Feature feature) => feature.Id == key))
				{
					featureWindow.Temporary.Remove(key);
				}
			}
			foreach (string id in disabled)
			{
				if (!FeatureCatalog.Items.Any((Feature feature) => feature.Id == id))
				{
					hashSet.Add(id);
				}
			}
			featureWindow.Close(hashSet.ToList());
		};
		Refresh();
	}

	private HashSet<string> Disabled()
	{
		return (from p in _checks
			where p.Value.IsChecked != true
			select p.Key.Id).ToHashSet(StringComparer.OrdinalIgnoreCase);
	}

	private void SetDisabled(IEnumerable<string> ids)
	{
		_applying = true;
		_reviewed.UnionWith(_pending);
		Hidden.RemoveWhere((string id) => FeatureCatalog.Items.Any((Feature f) => f.Id == id));
		Temporary.Clear();
		HashSet<string> hashSet = ids.ToHashSet(StringComparer.OrdinalIgnoreCase);
		foreach (var (feature2, checkBox2) in _checks)
		{
			checkBox2.IsChecked = !hashSet.Contains(feature2.Id);
		}
		_applying = false;
		Refresh();
	}

	private async Task ExplainDependency(Feature child)
	{
		Feature[] dependencies = (from key in FeatureCatalog.Prerequisites(child.Id)
			select FeatureCatalog.Items.Single((Feature f) => f.Id == key)).ToArray();
		IEnumerable<string> enumerable = from f in FeatureCatalog.Items
			where FeatureCatalog.Prerequisites(f.Id).Contains(child.Id)
			select f.Title;
		StudioPanel dialog = new StudioPanel("功能依赖和影响", $"「{child.Title}」{child.Description}。关闭上级后，子项选择会保留。本次启用只在当前工作区有效。", 640.0, 445.0);
		if (dependencies.Length != 0)
		{
			dialog.Body.Children.Add(StudioPanel.Note("需要同时启用    " + string.Join("、", dependencies.Select((Feature x) => x.Title))));
		}
		if (enumerable.Any())
		{
			dialog.Body.Children.Add(StudioPanel.Note("关闭后不可用    " + string.Join("、", enumerable)));
		}
		string text = FeatureCatalog.ExternalRequirement(child.Id);
		if (text != null)
		{
			dialog.Body.Children.Add(StudioPanel.Note("本机要求    " + text));
		}
		StudioPanel.Command(dialog.Actions, "仅本次启用", () =>
		{
			dialog.Close(1);
		});
		StudioPanel.Command(dialog.Actions, "始终启用", () =>
		{
			dialog.Close(2);
		}, primary: true);
		StudioPanel.Command(dialog.Actions, "取消", () =>
		{
			dialog.Close(0);
		});
		int num = await dialog.ShowDialog<int>(this);
		if (num == 0)
		{
			return;
		}
		_applying = true;
		foreach (Feature item in dependencies.Append(child))
		{
			if (num == 1)
			{
				Temporary.Add(item.Id);
				continue;
			}
			_reviewed.Add(item.Id);
			Temporary.Remove(item.Id);
			Hidden.Remove(item.Id);
			_checks[item].IsChecked = true;
		}
		_applying = false;
		Profiles.SelectedItem = "自定义";
		Refresh();
	}

	private void Refresh()
	{
		string text = Search.Text?.Trim() ?? "";
		string key;
		foreach (var (feature2, checkBox2) in _checks)
		{
			checkBox2.IsVisible = ((text == "新增") ? _pending.Contains(feature2.Id) : $"{feature2.Title} {feature2.Description} {feature2.Group} {feature2.Id}".Contains(text, StringComparison.OrdinalIgnoreCase));
			((Grid)checkBox2.Parent).IsVisible = checkBox2.IsVisible;
			Button button = _modes[feature2];
			Button button2 = button;
			key = feature2.Id;
			bool flag;
			switch (key)
			{
			case "highlight":
			case "snapshots":
			case "liveReview":
			case "motionLoop":
			case "completion":
			case "fieldHints":
			case "autoDescription":
			case "wavePlayback":
				flag = true;
				break;
			default:
				flag = false;
				break;
			}
			button2.IsVisible = !flag && checkBox2.IsChecked == true;
			button.Content = (Hidden.Contains(feature2.Id) ? "恢复显示" : "仅隐藏");
			if (!_dependencies.TryGetValue(feature2, out Button value))
			{
				continue;
			}
			bool flag2 = FeatureCatalog.Prerequisites(feature2.Id).All((string id) => Temporary.Contains(id) || (_checks.First((KeyValuePair<Feature, CheckBox> p) => p.Key.Id == id).Value.IsChecked == true && !Hidden.Contains(id)));
			Button button3 = value;
			string content;
			if (flag2)
			{
				content = (Temporary.Contains(feature2.Id) ? "本次启用" : "查看详情");
			}
			else
			{
				content = "上级已关";
			}
			button3.Content = content;
		}
		foreach (KeyValuePair<string, StackPanel> header in _headers)
		{
			header.Deconstruct(out key, out var value2);
			string name = key;
			value2.IsVisible = _checks.Any((KeyValuePair<Feature, CheckBox> p) => p.Key.Group == name && p.Value.IsVisible);
		}
		Counter.Text = $"已勾选  {_checks.Count - Disabled().Count} / {_checks.Count}";
		if (text == "新增")
		{
			Hint.Text = "新增项默认停用，勾选后生效。选择方案将重新配置所有功能。";
			return;
		}
		Hint.Text = (_checks.Values.Any((CheckBox c) => c.IsVisible) ? "总览、设置、工程操作和必要检查始终可用。" : "没有匹配项，请更换关键词。");
	}

	private void Cancel_Click(object? sender, RoutedEventArgs e)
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
		Counter = ((nameScope != null) ? nameScope.Find<TextBlock>("Counter") : null);
		Profiles = ((nameScope != null) ? nameScope.Find<ComboBox>("Profiles") : null);
		Search = ((nameScope != null) ? nameScope.Find<TextBox>("Search") : null);
		Suggestions = ((nameScope != null) ? nameScope.Find<Button>("Suggestions") : null);
		RestoreDefault = ((nameScope != null) ? nameScope.Find<Button>("RestoreDefault") : null);
		HideOptional = ((nameScope != null) ? nameScope.Find<Button>("HideOptional") : null);
		Rows = ((nameScope != null) ? nameScope.Find<StackPanel>("Rows") : null);
		Hint = ((nameScope != null) ? nameScope.Find<TextBlock>("Hint") : null);
		Apply = ((nameScope != null) ? nameScope.Find<Button>("Apply") : null);
	}

	[CompilerGenerated]
	private static void _0021XamlIlPopulate(IServiceProvider P_0, FeatureWindow P_1)
	{
		XamlIlContext.Context<FeatureWindow> context = new XamlIlContext.Context<FeatureWindow>(P_0, new object[1] { _0021AvaloniaResources.NamespaceInfo_003A_002FViews_002FFeatureWindow_002Eaxaml.Singleton }, "avares://RuinaModStudio/Views/FeatureWindow.axaml")
		{
			RootObject = P_1,
			IntermediateRoot = P_1
		};
		((ISupportInitialize)P_1).BeginInit();
		context.PushParent(P_1);
		P_1.Title = "功能管理中心";
		P_1.Width = 830.0;
		P_1.Height = 710.0;
		P_1.MinWidth = 755.0;
		P_1.MinHeight = 480.0;
		P_1.WindowStartupLocation = WindowStartupLocation.CenterOwner;
		StyledProperty<IBrush?> backgroundProperty = TemplatedControl.BackgroundProperty;
		DynamicResourceExtension dynamicResourceExtension = new DynamicResourceExtension("AppBackgroundBrush");
		context.ProvideTargetProperty = TemplatedControl.BackgroundProperty;
		BindingBase binding = dynamicResourceExtension.ProvideValue(context);
		context.ProvideTargetProperty = null;
		P_1.Bind(backgroundProperty, binding);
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
		grid5.Margin = new Thickness(24.0, 20.0, 24.0, 20.0);
		grid5.RowSpacing = 14.0;
		Controls children = grid5.Children;
		Grid grid7;
		Grid grid6 = (grid7 = new Grid());
		((ISupportInitialize)grid6).BeginInit();
		children.Add(grid6);
		Grid grid8 = (grid4 = grid7);
		context.PushParent(grid4);
		Grid grid9 = grid4;
		ColumnDefinitions columnDefinitions = new ColumnDefinitions();
		columnDefinitions.Capacity = 2;
		columnDefinitions.Add(new ColumnDefinition(new GridLength(1.0, GridUnitType.Star)));
		columnDefinitions.Add(new ColumnDefinition(new GridLength(0.0, GridUnitType.Auto)));
		grid9.ColumnDefinitions = columnDefinitions;
		Controls children2 = grid9.Children;
		StackPanel stackPanel2;
		StackPanel stackPanel = (stackPanel2 = new StackPanel());
		((ISupportInitialize)stackPanel).BeginInit();
		children2.Add(stackPanel);
		stackPanel2.Spacing = 3.0;
		Controls children3 = stackPanel2.Children;
		TextBlock textBlock2;
		TextBlock textBlock = (textBlock2 = new TextBlock());
		((ISupportInitialize)textBlock).BeginInit();
		children3.Add(textBlock);
		textBlock2.Text = "功能管理中心";
		textBlock2.FontWeight = FontWeight.Bold;
		textBlock2.FontSize = 23.0;
		((ISupportInitialize)textBlock2).EndInit();
		Controls children4 = stackPanel2.Children;
		TextBlock textBlock4;
		TextBlock textBlock3 = (textBlock4 = new TextBlock());
		((ISupportInitialize)textBlock3).BeginInit();
		children4.Add(textBlock3);
		textBlock4.Text = "取消勾选会停用。仅隐藏会收起入口，保留能力和数据。";
		textBlock4.Classes.Add("muted");
		textBlock4.TextWrapping = TextWrapping.Wrap;
		((ISupportInitialize)textBlock4).EndInit();
		((ISupportInitialize)stackPanel2).EndInit();
		Controls children5 = grid9.Children;
		TextBlock textBlock6;
		TextBlock textBlock5 = (textBlock6 = new TextBlock());
		((ISupportInitialize)textBlock5).BeginInit();
		children5.Add(textBlock5);
		TextBlock textBlock8;
		TextBlock textBlock7 = (textBlock8 = textBlock6);
		context.PushParent(textBlock8);
		Grid.SetColumn(textBlock8, 1);
		textBlock8.Name = "Counter";
		object element = textBlock8;
		context.AvaloniaNameScope.Register("Counter", element);
		textBlock8.VerticalAlignment = VerticalAlignment.Center;
		StyledProperty<IBrush?> foregroundProperty = TextBlock.ForegroundProperty;
		DynamicResourceExtension dynamicResourceExtension2 = new DynamicResourceExtension("AccentBrush");
		context.ProvideTargetProperty = TextBlock.ForegroundProperty;
		BindingBase binding2 = dynamicResourceExtension2.ProvideValue(context);
		context.ProvideTargetProperty = null;
		textBlock8.Bind(foregroundProperty, binding2);
		textBlock8.FontSize = 16.0;
		textBlock8.FontWeight = FontWeight.DemiBold;
		context.PopParent();
		((ISupportInitialize)textBlock7).EndInit();
		context.PopParent();
		((ISupportInitialize)grid8).EndInit();
		Controls children6 = grid5.Children;
		Grid grid11;
		Grid grid10 = (grid11 = new Grid());
		((ISupportInitialize)grid10).BeginInit();
		children6.Add(grid10);
		Grid.SetRow(grid11, 1);
		ColumnDefinitions columnDefinitions2 = new ColumnDefinitions();
		columnDefinitions2.Capacity = 5;
		columnDefinitions2.Add(new ColumnDefinition(new GridLength(0.0, GridUnitType.Auto)));
		columnDefinitions2.Add(new ColumnDefinition(new GridLength(1.0, GridUnitType.Star)));
		columnDefinitions2.Add(new ColumnDefinition(new GridLength(0.0, GridUnitType.Auto)));
		columnDefinitions2.Add(new ColumnDefinition(new GridLength(0.0, GridUnitType.Auto)));
		columnDefinitions2.Add(new ColumnDefinition(new GridLength(0.0, GridUnitType.Auto)));
		grid11.ColumnDefinitions = columnDefinitions2;
		grid11.ColumnSpacing = 10.0;
		Controls children7 = grid11.Children;
		ComboBox comboBox2;
		ComboBox comboBox = (comboBox2 = new ComboBox());
		((ISupportInitialize)comboBox).BeginInit();
		children7.Add(comboBox);
		comboBox2.Name = "Profiles";
		element = comboBox2;
		context.AvaloniaNameScope.Register("Profiles", element);
		comboBox2.MinWidth = 148.0;
		comboBox2.PlaceholderText = "选择方案";
		((ISupportInitialize)comboBox2).EndInit();
		Controls children8 = grid11.Children;
		TextBox textBox2;
		TextBox textBox = (textBox2 = new TextBox());
		((ISupportInitialize)textBox).BeginInit();
		children8.Add(textBox);
		Grid.SetColumn(textBox2, 1);
		textBox2.Name = "Search";
		element = textBox2;
		context.AvaloniaNameScope.Register("Search", element);
		textBox2.PlaceholderText = "搜索功能或用途";
		((ISupportInitialize)textBox2).EndInit();
		Controls children9 = grid11.Children;
		Button button2;
		Button button = (button2 = new Button());
		((ISupportInitialize)button).BeginInit();
		children9.Add(button);
		Grid.SetColumn(button2, 2);
		button2.Name = "Suggestions";
		element = button2;
		context.AvaloniaNameScope.Register("Suggestions", element);
		((ISupportInitialize)button2).EndInit();
		Controls children10 = grid11.Children;
		Button button4;
		Button button3 = (button4 = new Button());
		((ISupportInitialize)button3).BeginInit();
		children10.Add(button3);
		Grid.SetColumn(button4, 4);
		button4.Name = "RestoreDefault";
		element = button4;
		context.AvaloniaNameScope.Register("RestoreDefault", element);
		button4.Content = "恢复新手";
		((ISupportInitialize)button4).EndInit();
		Controls children11 = grid11.Children;
		Button button6;
		Button button5 = (button6 = new Button());
		((ISupportInitialize)button5).BeginInit();
		children11.Add(button5);
		Grid.SetColumn(button6, 3);
		button6.Name = "HideOptional";
		element = button6;
		context.AvaloniaNameScope.Register("HideOptional", element);
		button6.Content = "关闭可选功能";
		((ISupportInitialize)button6).EndInit();
		((ISupportInitialize)grid11).EndInit();
		Controls children12 = grid5.Children;
		ScrollViewer scrollViewer2;
		ScrollViewer scrollViewer = (scrollViewer2 = new ScrollViewer());
		((ISupportInitialize)scrollViewer).BeginInit();
		children12.Add(scrollViewer);
		Grid.SetRow(scrollViewer2, 2);
		scrollViewer2.HorizontalScrollBarVisibility = ScrollBarVisibility.Disabled;
		StackPanel stackPanel4;
		StackPanel stackPanel3 = (stackPanel4 = new StackPanel());
		((ISupportInitialize)stackPanel3).BeginInit();
		scrollViewer2.Content = stackPanel3;
		stackPanel4.Name = "Rows";
		element = stackPanel4;
		context.AvaloniaNameScope.Register("Rows", element);
		stackPanel4.Spacing = 6.0;
		stackPanel4.Margin = new Thickness(0.0, 0.0, 14.0, 0.0);
		((ISupportInitialize)stackPanel4).EndInit();
		((ISupportInitialize)scrollViewer2).EndInit();
		Controls children13 = grid5.Children;
		Grid grid13;
		Grid grid12 = (grid13 = new Grid());
		((ISupportInitialize)grid12).BeginInit();
		children13.Add(grid12);
		Grid.SetRow(grid13, 3);
		ColumnDefinitions columnDefinitions3 = new ColumnDefinitions();
		columnDefinitions3.Capacity = 3;
		columnDefinitions3.Add(new ColumnDefinition(new GridLength(1.0, GridUnitType.Star)));
		columnDefinitions3.Add(new ColumnDefinition(new GridLength(0.0, GridUnitType.Auto)));
		columnDefinitions3.Add(new ColumnDefinition(new GridLength(0.0, GridUnitType.Auto)));
		grid13.ColumnDefinitions = columnDefinitions3;
		grid13.ColumnSpacing = 10.0;
		Controls children14 = grid13.Children;
		TextBlock textBlock10;
		TextBlock textBlock9 = (textBlock10 = new TextBlock());
		((ISupportInitialize)textBlock9).BeginInit();
		children14.Add(textBlock9);
		textBlock10.Name = "Hint";
		element = textBlock10;
		context.AvaloniaNameScope.Register("Hint", element);
		textBlock10.Text = "总览、设置、工程操作和必要检查始终可用。";
		textBlock10.Classes.Add("muted");
		textBlock10.VerticalAlignment = VerticalAlignment.Center;
		textBlock10.TextWrapping = TextWrapping.Wrap;
		((ISupportInitialize)textBlock10).EndInit();
		Controls children15 = grid13.Children;
		Button button8;
		Button button7 = (button8 = new Button());
		((ISupportInitialize)button7).BeginInit();
		children15.Add(button7);
		Grid.SetColumn(button8, 1);
		button8.IsCancel = true;
		button8.Content = "取消";
		button8.AddHandler((RoutedEvent)Button.ClickEvent, (Delegate)new EventHandler<RoutedEventArgs>(context.RootObject.Cancel_Click), RoutingStrategies.Direct | RoutingStrategies.Bubble, false);
		((ISupportInitialize)button8).EndInit();
		Controls children16 = grid13.Children;
		Button button11;
		Button button10 = (button11 = new Button());
		((ISupportInitialize)button10).BeginInit();
		children16.Add(button10);
		Grid.SetColumn(button11, 2);
		button11.Name = "Apply";
		element = button11;
		context.AvaloniaNameScope.Register("Apply", element);
		button11.Classes.Add("primary");
		button11.Content = "应用并保存";
		((ISupportInitialize)button11).EndInit();
		((ISupportInitialize)grid13).EndInit();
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
	private static void _0021XamlIlPopulateTrampoline(FeatureWindow P_0)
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
