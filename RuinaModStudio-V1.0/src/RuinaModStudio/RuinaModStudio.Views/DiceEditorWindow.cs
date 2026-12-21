using System;
using System.CodeDom.Compiler;
using System.Collections.Generic;
using System.Collections.ObjectModel;
using System.ComponentModel;
using System.Diagnostics.CodeAnalysis;
using System.Globalization;
using System.Linq;
using System.Runtime.CompilerServices;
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
using Avalonia.Media.Immutable;
using Avalonia.Styling;
using CompiledAvaloniaXaml;
using RuinaModStudio.Models;

namespace RuinaModStudio.Views;

public class DiceEditorWindow : Window
{
	[CompilerGenerated]
	private class _______0001_0001_0001_0001
	{
		public static object Build_1(IServiceProvider P_0)
		{
			XamlIlContext.Context<DiceEditorWindow> context = CreateContext(P_0);
			context.IntermediateRoot = new Grid();
			object obj = context.IntermediateRoot;
			((ISupportInitialize)obj).BeginInit();
			Grid grid = (Grid)obj;
			context.PushParent(grid);
			ColumnDefinitions columnDefinitions = new ColumnDefinitions();
			columnDefinitions.Capacity = 3;
			columnDefinitions.Add(new ColumnDefinition(new GridLength(24.0, GridUnitType.Pixel)));
			columnDefinitions.Add(new ColumnDefinition(new GridLength(1.0, GridUnitType.Star)));
			columnDefinitions.Add(new ColumnDefinition(new GridLength(0.0, GridUnitType.Auto)));
			grid.ColumnDefinitions = columnDefinitions;
			grid.ColumnSpacing = 5.0;
			grid.Margin = new Thickness(0.0, 4.0, 0.0, 4.0);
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
			CompiledBindingExtension compiledBindingExtension = new CompiledBindingExtension(new CompiledBindingPathBuilder().Property(XamlIlHelpers.___________0001_0001_0001_0001(), PropertyInfoAccessorFactory.CreateInpcPropertyAccessor, acceptsNull: false).Build());
			context.ProvideTargetProperty = TextBlock.TextProperty;
			CompiledBinding binding = compiledBindingExtension.ProvideValue(context);
			context.ProvideTargetProperty = null;
			textBlock5.Bind(textProperty, binding);
			textBlock5.VerticalAlignment = VerticalAlignment.Center;
			textBlock5.Classes.Add("label");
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
			stackPanel4.Spacing = 3.0;
			Controls children3 = stackPanel4.Children;
			TextBlock textBlock7;
			TextBlock textBlock6 = (textBlock7 = new TextBlock());
			((ISupportInitialize)textBlock6).BeginInit();
			children3.Add(textBlock6);
			TextBlock textBlock8 = (textBlock4 = textBlock7);
			context.PushParent(textBlock4);
			TextBlock textBlock9 = textBlock4;
			StyledProperty<string?> textProperty2 = TextBlock.TextProperty;
			CompiledBindingExtension compiledBindingExtension2 = new CompiledBindingExtension(new CompiledBindingPathBuilder().Property(XamlIlHelpers.______________0001_0001_0001_0001(), PropertyInfoAccessorFactory.CreateInpcPropertyAccessor, acceptsNull: false).Build());
			context.ProvideTargetProperty = TextBlock.TextProperty;
			CompiledBinding binding2 = compiledBindingExtension2.ProvideValue(context);
			context.ProvideTargetProperty = null;
			textBlock9.Bind(textProperty2, binding2);
			textBlock9.FontWeight = FontWeight.DemiBold;
			textBlock9.TextTrimming = TextTrimming.CharacterEllipsis;
			textBlock9.MaxWidth = 110.0;
			textBlock9.HorizontalAlignment = HorizontalAlignment.Left;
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
			CompiledBindingExtension compiledBindingExtension3 = new CompiledBindingExtension(new CompiledBindingPathBuilder().Property(XamlIlHelpers._________________0001_0001_0001_0001(), PropertyInfoAccessorFactory.CreateInpcPropertyAccessor, acceptsNull: false).Build());
			context.ProvideTargetProperty = TextBlock.TextProperty;
			CompiledBinding binding3 = compiledBindingExtension3.ProvideValue(context);
			context.ProvideTargetProperty = null;
			textBlock13.Bind(textProperty3, binding3);
			textBlock13.Classes.Add("label");
			textBlock13.TextTrimming = TextTrimming.CharacterEllipsis;
			textBlock13.MaxWidth = 110.0;
			textBlock13.HorizontalAlignment = HorizontalAlignment.Left;
			context.PopParent();
			((ISupportInitialize)textBlock12).EndInit();
			context.PopParent();
			((ISupportInitialize)stackPanel3).EndInit();
			Controls children5 = grid.Children;
			TextBlock textBlock15;
			TextBlock textBlock14 = (textBlock15 = new TextBlock());
			((ISupportInitialize)textBlock14).BeginInit();
			children5.Add(textBlock14);
			TextBlock textBlock16 = (textBlock4 = textBlock15);
			context.PushParent(textBlock4);
			TextBlock textBlock17 = textBlock4;
			Grid.SetColumn(textBlock17, 2);
			StyledProperty<string?> textProperty4 = TextBlock.TextProperty;
			CompiledBindingExtension compiledBindingExtension4 = new CompiledBindingExtension(new CompiledBindingPathBuilder().Property(XamlIlHelpers.____________________0001_0001_0001_0001(), PropertyInfoAccessorFactory.CreateInpcPropertyAccessor, acceptsNull: false).Build());
			context.ProvideTargetProperty = TextBlock.TextProperty;
			CompiledBinding binding4 = compiledBindingExtension4.ProvideValue(context);
			context.ProvideTargetProperty = null;
			textBlock17.Bind(textProperty4, binding4);
			textBlock17.FontWeight = FontWeight.DemiBold;
			textBlock17.VerticalAlignment = VerticalAlignment.Center;
			textBlock17.MaxWidth = 72.0;
			textBlock17.TextTrimming = TextTrimming.CharacterEllipsis;
			context.PopParent();
			((ISupportInitialize)textBlock16).EndInit();
			context.PopParent();
			((ISupportInitialize)obj).EndInit();
			return obj;
		}

		public static XamlIlContext.Context<DiceEditorWindow> CreateContext(IServiceProvider P_0)
		{
			XamlIlContext.Context<DiceEditorWindow> context = new XamlIlContext.Context<DiceEditorWindow>(P_0, new object[1] { _0021AvaloniaResources.NamespaceInfo_003A_002FViews_002FDiceEditorWindow_002Eaxaml.Singleton }, "avares://RuinaModStudio/Views/DiceEditorWindow.axaml");
			if (P_0 != null)
			{
				object service = P_0.GetService(typeof(IRootObjectProvider));
				if (service != null)
				{
					service = ((IRootObjectProvider)service).RootObject;
					context.RootObject = (DiceEditorWindow)service;
				}
			}
			return context;
		}
	}

	private static readonly (string Name, string Type, string Detail, string Motion)[] Presets = new (string, string, string, string)[5]
	{
		("攻击 · 斩击", "Atk", "Slash", "J"),
		("攻击 · 贯穿", "Atk", "Penetrate", "Z"),
		("攻击 · 打击", "Atk", "Hit", "H"),
		("防御 · 格挡", "Def", "Guard", "G"),
		("防御 · 闪避", "Def", "Evasion", "E")
	};

	private readonly ObservableCollection<DraftDie> _rows = new ObservableCollection<DraftDie>();

	private readonly TextBox[] _fields;

	private readonly string[] _displayed = new string[9];

	private DraftDie? _active;

	private bool _changing;

	private string _original = "";

	private string _initialFormatted = "";

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal TextBlock DiceHint;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal TextBlock DiceCount;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal ComboBox Preset;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal ListBox Order;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Button Up;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Button Down;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Button Copy;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Button Remove;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal StackPanel EmptyState;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal TextBlock EmptyMessage;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal ScrollViewer FieldsPane;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal TextBlock SelectedTitle;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal TextBox Minimum;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal TextBox Maximum;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal TextBlock Mean;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal TextBox Kind;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal TextBox Detail;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal TextBox Motion;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal TextBox EffectRes;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal StackPanel ScriptPanel;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal TextBox Script;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal StackPanel ActionScriptPanel;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal TextBox ActionScript;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Button SelectDicePreset;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal Button ClearDicePreset;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal TextBox Description;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal TextBlock Feedback;

	[CompilerGenerated]
	private static Action<object> _0021XamlIlPopulateOverride = null;

	internal void ConfigureEffects(bool scripts, bool presets)
	{
		StackPanel actionScriptPanel = ActionScriptPanel;
		bool isVisible = (ScriptPanel.IsVisible = scripts);
		actionScriptPanel.IsVisible = isVisible;
		Button selectDicePreset = SelectDicePreset;
		isVisible = (ClearDicePreset.IsVisible = presets);
		selectDicePreset.IsVisible = isVisible;
	}

	private async void ChoosePreset_Click(object? sender, RoutedEventArgs e)
	{
		EffectPreset effectPreset = await new EffectPresetWindow("dice").ShowDialog<EffectPreset>(this);
		if (effectPreset != null)
		{
			Script.Text = effectPreset.Script;
			if (string.IsNullOrWhiteSpace(Description.Text))
			{
				Description.Text = effectPreset.Description;
			}
		}
	}

	private void ClearPreset_Click(object? sender, RoutedEventArgs e)
	{
		Script.Text = "";
	}

	public DiceEditorWindow()
	{
		InitializeComponent();
		_fields = new TextBox[9] { Minimum, Maximum, Kind, Detail, Motion, EffectRes, Script, Description, ActionScript };
		Preset.ItemsSource = Presets.Select(((string Name, string Type, string Detail, string Motion) p) => p.Name).ToArray();
		Preset.SelectedIndex = 0;
		Order.ItemsSource = _rows;
		TextBox[] fields = _fields;
		for (int num = 0; num < fields.Length; num++)
		{
			fields[num].TextChanged += (object? _, TextChangedEventArgs _) =>
			{
				Capture();
			};
		}
		RefreshSelection(0);
	}

	internal DiceEditorWindow(string original, IReadOnlyList<int?>? sources)
		: this()
	{
		List<string[]> list = DiceRowCodec.Parse(original, validate: false);
		_original = original;
		_initialFormatted = DiceRowCodec.Format(list);
		for (int i = 0; i < list.Count; i++)
		{
			_rows.Add(new DraftDie(list[i], sources?[i]));
		}
		RefreshSelection(0);
	}

	private void RefreshSelection(int index)
	{
		_changing = true;
		for (int i = 0; i < _rows.Count; i++)
		{
			_rows[i].Refresh(i + 1);
		}
		Order.SelectedIndex = ((_rows.Count == 0) ? (-1) : Math.Clamp(index, 0, _rows.Count - 1));
		_changing = false;
		DisplayActive();
		if (_active != null)
		{
			Order.ScrollIntoView(_active);
		}
	}

	private void Order_SelectionChanged(object? sender, SelectionChangedEventArgs e)
	{
		if (!_changing)
		{
			Capture();
			DisplayActive();
		}
	}

	private void DisplayActive()
	{
		_changing = true;
		try
		{
			_active = Order.SelectedItem as DraftDie;
			int selectedIndex = Order.SelectedIndex;
			Up.IsEnabled = selectedIndex > 0;
			Down.IsEnabled = selectedIndex >= 0 && selectedIndex < _rows.Count - 1;
			Button copy = Copy;
			Button remove = Remove;
			bool flag = (FieldsPane.IsVisible = _active != null);
			bool isEnabled = (remove.IsEnabled = flag);
			copy.IsEnabled = isEnabled;
			EmptyState.IsVisible = _active == null;
			EmptyMessage.Text = ((_rows.Count == 0) ? "还没有骰子" : "请选择左侧骰子");
			DiceCount.Text = $"共 {_rows.Count} 颗";
			for (int i = 0; i < _fields.Length; i++)
			{
				_fields[i].Text = _active?.Values.ElementAtOrDefault(i) ?? "";
				_displayed[i] = _fields[i].Text ?? "";
			}
			FieldsPane.Offset = default;
			ShowSummary();
		}
		finally
		{
			_changing = false;
		}
	}

	private void Capture()
	{
		if (_changing || _active == null)
		{
			return;
		}
		bool flag = false;
		for (int i = 0; i < _fields.Length; i++)
		{
			string text = _fields[i].Text ?? "";
			if (!(_displayed[i] == text))
			{
				_displayed[i] = text;
				_active.Change(i, text);
				flag = true;
			}
		}
		if (flag)
		{
			_active.Refresh(_rows.IndexOf(_active) + 1);
			ShowSummary();
		}
	}

	private void ShowSummary()
	{
		string text = ((_active == null) ? null : DiceRowCodec.Error(_active.Values));
		if (_active != null)
		{
			SelectedTitle.Text = $"第 {Order.SelectedIndex + 1} 颗   ·   {_active.Heading}";
			Mean.Text = ((text == null) ? ((decimal)((long)int.Parse(_active.Values[0], CultureInfo.InvariantCulture) + (long)int.Parse(_active.Values[1], CultureInfo.InvariantCulture)) / 2m).ToString("0.#", CultureInfo.InvariantCulture) : "—");
		}
		Feedback.Text = text ?? ((_rows.Count == 0) ? "应用空列表将清除当前书页的所有骰子。" : "可保留自定义类型和动作。取消将保留打开前的书页草稿。");
	}

	private void Insert(DraftDie row)
	{
		Capture();
		int index = ((Order.SelectedIndex < 0) ? _rows.Count : (Order.SelectedIndex + 1));
		_changing = true;
		_rows.Insert(index, row);
		RefreshSelection(index);
	}

	private void Add_Click(object? sender, RoutedEventArgs e)
	{
		(string, string, string, string) tuple = Presets[Math.Max(0, Preset.SelectedIndex)];
		Insert(new DraftDie(new string[9] { "2", "6", tuple.Item2, tuple.Item3, tuple.Item4, "", "", "", "" }, null));
	}

	private void Copy_Click(object? sender, RoutedEventArgs e)
	{
		if (_active != null)
		{
			Capture();
			Insert(new DraftDie(_active.Values.ToArray(), _active.SourceIndex));
		}
	}

	private void Remove_Click(object? sender, RoutedEventArgs e)
	{
		int selectedIndex = Order.SelectedIndex;
		if (selectedIndex >= 0)
		{
			_changing = true;
			_rows.RemoveAt(selectedIndex);
			RefreshSelection(selectedIndex);
		}
	}

	private void MoveUp_Click(object? sender, RoutedEventArgs e)
	{
		Shift(-1);
	}

	private void MoveDown_Click(object? sender, RoutedEventArgs e)
	{
		Shift(1);
	}

	private void Shift(int distance)
	{
		Capture();
		int selectedIndex = Order.SelectedIndex;
		int num = selectedIndex + distance;
		if (selectedIndex >= 0 && num >= 0 && num < _rows.Count)
		{
			_changing = true;
			_rows.Move(selectedIndex, num);
			RefreshSelection(num);
		}
	}

	internal void EnableGestures()
	{
		DraftDie copied = null;
		Order.ContextMenu = new ContextMenu
		{
			Items = 
			{
				(object?)Item("复制骰子    Ctrl + C", Stash),
				(object?)Item("粘贴到下方    Ctrl + V", Paste),
				(object?)Item("向上移动", () =>
				{
					Shift(-1);
				}),
				(object?)Item("向下移动", () =>
				{
					Shift(1);
				}),
				(object?)Item("删除骰子", () =>
				{
					Remove_Click(null, new RoutedEventArgs());
				})
			}
		};
		Order.Focusable = true;
		Order.AddHandler(InputElement.KeyDownEvent, (object? _, KeyEventArgs e) =>
		{
			bool flag = e.KeyModifiers != KeyModifiers.Control;
			if (!flag)
			{
				Key key = e.Key;
				bool flag2 = ((key == Key.C || key == Key.V) ? true : false);
				flag = !flag2;
			}
			if (!flag)
			{
				if (e.Key == Key.C)
				{
					Stash();
				}
				else
				{
					Paste();
				}
				e.Handled = true;
			}
		}, RoutingStrategies.Tunnel);
		DraftDrag.Attach(Order, (PointerPressedEventArgs e) =>
		{
			int? result = At(e);
			if (result.HasValue)
			{
				Order.Focus();
				Order.SelectedIndex = result.Value;
			}
			return result;
		}, At, (int from, int to) =>
		{
			Shift(to - from);
		}, (int? to) =>
		{
			if (!to.HasValue)
			{
				ShowSummary();
			}
			else
			{
				Feedback.Text = $"松开鼠标移至第 {to + 1} 位，移出列表取消。";
			}
		});
		DiceHint.Text = "拖动骰子排序，右键复制或粘贴。应用后返回书页草稿，保存书页时写入工程。";
		int? At(PointerEventArgs e)
		{
			if (!DraftDrag.Over(Order, e))
			{
				return null;
			}
			foreach (Control realizedContainer in Order.GetRealizedContainers())
			{
				if (DraftDrag.Over(realizedContainer, e) && realizedContainer.DataContext is DraftDie item)
				{
					return _rows.IndexOf(item);
				}
			}
			return null;
		}
		static MenuItem Item(string label, Action action)
		{
			MenuItem menuItem = new MenuItem();
			menuItem.Header = label;
			menuItem.Click += (object? _, RoutedEventArgs _) =>
			{
				action();
			};
			return menuItem;
		}
		void Paste()
		{
			if (copied != null)
			{
				Insert(new DraftDie(copied.Values.ToArray(), copied.SourceIndex));
			}
			else
			{
				Feedback.Text = "请先复制当前草稿中的骰子。";
			}
		}
		void Stash()
		{
			Capture();
			if (_active != null)
			{
				copied = new DraftDie(_active.Values.ToArray(), _active.SourceIndex);
				Feedback.Text = "已复制骰子。选中目标后按 Ctrl + V 粘贴到下一行。";
			}
		}
	}

	private void Cancel_Click(object? sender, RoutedEventArgs e)
	{
		Close();
	}

	private void Apply_Click(object? sender, RoutedEventArgs e)
	{
		Capture();
		for (int i = 0; i < _rows.Count; i++)
		{
			string text = DiceRowCodec.Error(_rows[i].Values);
			if (text != null)
			{
				RefreshSelection(i);
				Feedback.Text = $"第 {i + 1} 颗：{text}";
				Minimum.Focus();
				return;
			}
		}
		string text2 = DiceRowCodec.Format(_rows.Select((DraftDie r) => r.Values));
		Close(new DiceEdit((text2 == _initialFormatted) ? _original : text2, _rows.Select((DraftDie r) => r.SourceIndex).ToArray()));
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
		DiceHint = ((nameScope != null) ? nameScope.Find<TextBlock>("DiceHint") : null);
		DiceCount = ((nameScope != null) ? nameScope.Find<TextBlock>("DiceCount") : null);
		Preset = ((nameScope != null) ? nameScope.Find<ComboBox>("Preset") : null);
		Order = ((nameScope != null) ? nameScope.Find<ListBox>("Order") : null);
		Up = ((nameScope != null) ? nameScope.Find<Button>("Up") : null);
		Down = ((nameScope != null) ? nameScope.Find<Button>("Down") : null);
		Copy = ((nameScope != null) ? nameScope.Find<Button>("Copy") : null);
		Remove = ((nameScope != null) ? nameScope.Find<Button>("Remove") : null);
		EmptyState = ((nameScope != null) ? nameScope.Find<StackPanel>("EmptyState") : null);
		EmptyMessage = ((nameScope != null) ? nameScope.Find<TextBlock>("EmptyMessage") : null);
		FieldsPane = ((nameScope != null) ? nameScope.Find<ScrollViewer>("FieldsPane") : null);
		SelectedTitle = ((nameScope != null) ? nameScope.Find<TextBlock>("SelectedTitle") : null);
		Minimum = ((nameScope != null) ? nameScope.Find<TextBox>("Minimum") : null);
		Maximum = ((nameScope != null) ? nameScope.Find<TextBox>("Maximum") : null);
		Mean = ((nameScope != null) ? nameScope.Find<TextBlock>("Mean") : null);
		Kind = ((nameScope != null) ? nameScope.Find<TextBox>("Kind") : null);
		Detail = ((nameScope != null) ? nameScope.Find<TextBox>("Detail") : null);
		Motion = ((nameScope != null) ? nameScope.Find<TextBox>("Motion") : null);
		EffectRes = ((nameScope != null) ? nameScope.Find<TextBox>("EffectRes") : null);
		ScriptPanel = ((nameScope != null) ? nameScope.Find<StackPanel>("ScriptPanel") : null);
		Script = ((nameScope != null) ? nameScope.Find<TextBox>("Script") : null);
		ActionScriptPanel = ((nameScope != null) ? nameScope.Find<StackPanel>("ActionScriptPanel") : null);
		ActionScript = ((nameScope != null) ? nameScope.Find<TextBox>("ActionScript") : null);
		SelectDicePreset = ((nameScope != null) ? nameScope.Find<Button>("SelectDicePreset") : null);
		ClearDicePreset = ((nameScope != null) ? nameScope.Find<Button>("ClearDicePreset") : null);
		Description = ((nameScope != null) ? nameScope.Find<TextBox>("Description") : null);
		Feedback = ((nameScope != null) ? nameScope.Find<TextBlock>("Feedback") : null);
	}

	[CompilerGenerated]
	private unsafe static void _0021XamlIlPopulate(IServiceProvider P_0, DiceEditorWindow P_1)
	{
		XamlIlContext.Context<DiceEditorWindow> context = new XamlIlContext.Context<DiceEditorWindow>(P_0, new object[1] { _0021AvaloniaResources.NamespaceInfo_003A_002FViews_002FDiceEditorWindow_002Eaxaml.Singleton }, "avares://RuinaModStudio/Views/DiceEditorWindow.axaml")
		{
			RootObject = P_1,
			IntermediateRoot = P_1
		};
		((ISupportInitialize)P_1).BeginInit();
		context.PushParent(P_1);
		P_1.Title = "编辑战斗骰子";
		P_1.Width = 896.0;
		P_1.Height = 664.0;
		P_1.MinWidth = 720.0;
		P_1.MinHeight = 480.0;
		P_1.WindowStartupLocation = WindowStartupLocation.CenterOwner;
		P_1.ShowInTaskbar = false;
		StyledProperty<IBrush?> backgroundProperty = TemplatedControl.BackgroundProperty;
		DynamicResourceExtension dynamicResourceExtension = new DynamicResourceExtension("AppBackgroundBrush");
		context.ProvideTargetProperty = TemplatedControl.BackgroundProperty;
		BindingBase binding = dynamicResourceExtension.ProvideValue(context);
		context.ProvideTargetProperty = null;
		P_1.Bind(backgroundProperty, binding);
		Styles styles = P_1.Styles;
		Style style;
		Style item = (style = new Style());
		context.PushParent(style);
		style.Selector = ((Selector?)null).OfType(typeof(TextBlock)).Class("label");
		Setter setter = new Setter();
		setter.Property = TextBlock.FontSizeProperty;
		setter.Value = 12.0;
		style.Add(setter);
		Setter setter3;
		Setter setter2 = (setter3 = new Setter());
		context.PushParent(setter3);
		setter3.Property = TextBlock.ForegroundProperty;
		DynamicResourceExtension dynamicResourceExtension2 = new DynamicResourceExtension("TextSecondaryBrush");
		context.ProvideTargetProperty = XamlIlHelpers.______0001_0001_0001_0001();
		BindingBase value = dynamicResourceExtension2.ProvideValue(context);
		context.ProvideTargetProperty = null;
		setter3.Value = value;
		context.PopParent();
		style.Add(setter2);
		context.PopParent();
		styles.Add(item);
		Styles styles2 = P_1.Styles;
		Style style2 = new Style();
		style2.Selector = ((Selector?)null).OfType(typeof(TextBox)).Class("diceText");
		Setter setter4 = new Setter();
		setter4.Property = TextBox.AcceptsReturnProperty;
		setter4.Value = true;
		style2.Add(setter4);
		Setter setter5 = new Setter();
		setter5.Property = Layoutable.MaxHeightProperty;
		setter5.Value = 74.0;
		style2.Add(setter5);
		Setter setter6 = new Setter();
		setter6.Property = TextBox.TextWrappingProperty;
		setter6.Value = TextWrapping.Wrap;
		style2.Add(setter6);
		styles2.Add(style2);
		Styles styles3 = P_1.Styles;
		Style style3 = new Style();
		style3.Selector = ((Selector?)null).OfType(typeof(Button)).Class("rowTool");
		Setter setter7 = new Setter();
		setter7.Property = Layoutable.HorizontalAlignmentProperty;
		setter7.Value = HorizontalAlignment.Stretch;
		style3.Add(setter7);
		Setter setter8 = new Setter();
		setter8.Property = ContentControl.HorizontalContentAlignmentProperty;
		setter8.Value = HorizontalAlignment.Center;
		style3.Add(setter8);
		styles3.Add(style3);
		Grid grid2;
		Grid grid = (grid2 = new Grid());
		((ISupportInitialize)grid).BeginInit();
		P_1.Content = grid;
		Grid grid4;
		Grid grid3 = (grid4 = grid2);
		context.PushParent(grid4);
		Grid grid5 = grid4;
		grid5.Margin = new Thickness(20.0, 20.0, 20.0, 20.0);
		RowDefinitions rowDefinitions = new RowDefinitions();
		rowDefinitions.Capacity = 3;
		rowDefinitions.Add(new RowDefinition(new GridLength(0.0, GridUnitType.Auto)));
		rowDefinitions.Add(new RowDefinition(new GridLength(1.0, GridUnitType.Star)));
		rowDefinitions.Add(new RowDefinition(new GridLength(0.0, GridUnitType.Auto)));
		grid5.RowDefinitions = rowDefinitions;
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
		grid9.ColumnSpacing = 12.0;
		Controls children2 = grid9.Children;
		StackPanel stackPanel2;
		StackPanel stackPanel = (stackPanel2 = new StackPanel());
		((ISupportInitialize)stackPanel).BeginInit();
		children2.Add(stackPanel);
		stackPanel2.Spacing = 4.0;
		Controls children3 = stackPanel2.Children;
		TextBlock textBlock2;
		TextBlock textBlock = (textBlock2 = new TextBlock());
		((ISupportInitialize)textBlock).BeginInit();
		children3.Add(textBlock);
		textBlock2.Text = "骰子编排";
		textBlock2.FontSize = 21.0;
		textBlock2.FontWeight = FontWeight.DemiBold;
		((ISupportInitialize)textBlock2).EndInit();
		Controls children4 = stackPanel2.Children;
		TextBlock textBlock4;
		TextBlock textBlock3 = (textBlock4 = new TextBlock());
		((ISupportInitialize)textBlock3).BeginInit();
		children4.Add(textBlock3);
		textBlock4.Name = "DiceHint";
		object element = textBlock4;
		context.AvaloniaNameScope.Register("DiceHint", element);
		textBlock4.Text = "按出骰顺序排列。应用后返回书页草稿，保存书页时写入项目。";
		textBlock4.Classes.Add("label");
		textBlock4.TextWrapping = TextWrapping.Wrap;
		((ISupportInitialize)textBlock4).EndInit();
		((ISupportInitialize)stackPanel2).EndInit();
		Controls children5 = grid9.Children;
		Border border2;
		Border border = (border2 = new Border());
		((ISupportInitialize)border).BeginInit();
		children5.Add(border);
		Border border4;
		Border border3 = (border4 = border2);
		context.PushParent(border4);
		Border border5 = border4;
		Grid.SetColumn(border5, 1);
		border5.VerticalAlignment = VerticalAlignment.Center;
		StyledProperty<IBrush?> backgroundProperty2 = Border.BackgroundProperty;
		DynamicResourceExtension dynamicResourceExtension3 = new DynamicResourceExtension("PanelBorderBrush");
		context.ProvideTargetProperty = Border.BackgroundProperty;
		BindingBase binding2 = dynamicResourceExtension3.ProvideValue(context);
		context.ProvideTargetProperty = null;
		border5.Bind(backgroundProperty2, binding2);
		border5.CornerRadius = new CornerRadius(8.0, 8.0, 8.0, 8.0);
		border5.Padding = new Thickness(12.0, 7.0, 12.0, 7.0);
		TextBlock textBlock6;
		TextBlock textBlock5 = (textBlock6 = new TextBlock());
		((ISupportInitialize)textBlock5).BeginInit();
		border5.Child = textBlock5;
		textBlock6.Name = "DiceCount";
		element = textBlock6;
		context.AvaloniaNameScope.Register("DiceCount", element);
		textBlock6.FontWeight = FontWeight.DemiBold;
		((ISupportInitialize)textBlock6).EndInit();
		context.PopParent();
		((ISupportInitialize)border3).EndInit();
		context.PopParent();
		((ISupportInitialize)grid8).EndInit();
		Controls children6 = grid5.Children;
		Grid grid11;
		Grid grid10 = (grid11 = new Grid());
		((ISupportInitialize)grid10).BeginInit();
		children6.Add(grid10);
		Grid grid12 = (grid4 = grid11);
		context.PushParent(grid4);
		Grid grid13 = grid4;
		Grid.SetRow(grid13, 1);
		ColumnDefinitions columnDefinitions2 = new ColumnDefinitions();
		columnDefinitions2.Capacity = 2;
		columnDefinitions2.Add(new ColumnDefinition(new GridLength(264.0, GridUnitType.Pixel)));
		columnDefinitions2.Add(new ColumnDefinition(new GridLength(1.0, GridUnitType.Star)));
		grid13.ColumnDefinitions = columnDefinitions2;
		grid13.ColumnSpacing = 14.0;
		Controls children7 = grid13.Children;
		Border border7;
		Border border6 = (border7 = new Border());
		((ISupportInitialize)border6).BeginInit();
		children7.Add(border6);
		Border border8 = (border4 = border7);
		context.PushParent(border4);
		Border border9 = border4;
		border9.Classes.Add("panel");
		border9.Padding = new Thickness(12.0, 12.0, 12.0, 12.0);
		Grid grid15;
		Grid grid14 = (grid15 = new Grid());
		((ISupportInitialize)grid14).BeginInit();
		border9.Child = grid14;
		Grid grid16 = (grid4 = grid15);
		context.PushParent(grid4);
		Grid grid17 = grid4;
		RowDefinitions rowDefinitions2 = new RowDefinitions();
		rowDefinitions2.Capacity = 5;
		rowDefinitions2.Add(new RowDefinition(new GridLength(0.0, GridUnitType.Auto)));
		rowDefinitions2.Add(new RowDefinition(new GridLength(0.0, GridUnitType.Auto)));
		rowDefinitions2.Add(new RowDefinition(new GridLength(1.0, GridUnitType.Star)));
		rowDefinitions2.Add(new RowDefinition(new GridLength(0.0, GridUnitType.Auto)));
		rowDefinitions2.Add(new RowDefinition(new GridLength(0.0, GridUnitType.Auto)));
		grid17.RowDefinitions = rowDefinitions2;
		grid17.RowSpacing = 8.0;
		Controls children8 = grid17.Children;
		TextBlock textBlock8;
		TextBlock textBlock7 = (textBlock8 = new TextBlock());
		((ISupportInitialize)textBlock7).BeginInit();
		children8.Add(textBlock7);
		textBlock8.Text = "选择预设并新增";
		textBlock8.Classes.Add("label");
		((ISupportInitialize)textBlock8).EndInit();
		Controls children9 = grid17.Children;
		Grid grid19;
		Grid grid18 = (grid19 = new Grid());
		((ISupportInitialize)grid18).BeginInit();
		children9.Add(grid18);
		Grid.SetRow(grid19, 1);
		ColumnDefinitions columnDefinitions3 = new ColumnDefinitions();
		columnDefinitions3.Capacity = 2;
		columnDefinitions3.Add(new ColumnDefinition(new GridLength(1.0, GridUnitType.Star)));
		columnDefinitions3.Add(new ColumnDefinition(new GridLength(0.0, GridUnitType.Auto)));
		grid19.ColumnDefinitions = columnDefinitions3;
		grid19.ColumnSpacing = 6.0;
		Controls children10 = grid19.Children;
		ComboBox comboBox2;
		ComboBox comboBox = (comboBox2 = new ComboBox());
		((ISupportInitialize)comboBox).BeginInit();
		children10.Add(comboBox);
		comboBox2.Name = "Preset";
		element = comboBox2;
		context.AvaloniaNameScope.Register("Preset", element);
		comboBox2.HorizontalAlignment = HorizontalAlignment.Stretch;
		((ISupportInitialize)comboBox2).EndInit();
		Controls children11 = grid19.Children;
		Button button2;
		Button button = (button2 = new Button());
		((ISupportInitialize)button).BeginInit();
		children11.Add(button);
		Grid.SetColumn(button2, 1);
		button2.Content = "＋ 新增";
		button2.AddHandler((RoutedEvent)Button.ClickEvent, (Delegate)new EventHandler<RoutedEventArgs>(context.RootObject.Add_Click), RoutingStrategies.Direct | RoutingStrategies.Bubble, false);
		((ISupportInitialize)button2).EndInit();
		((ISupportInitialize)grid19).EndInit();
		Controls children12 = grid17.Children;
		ListBox listBox2;
		ListBox listBox = (listBox2 = new ListBox());
		((ISupportInitialize)listBox).BeginInit();
		children12.Add(listBox);
		ListBox listBox4;
		ListBox listBox3 = (listBox4 = listBox2);
		context.PushParent(listBox4);
		Grid.SetRow(listBox4, 2);
		listBox4.Name = "Order";
		element = listBox4;
		context.AvaloniaNameScope.Register("Order", element);
		listBox4.AddHandler(SelectingItemsControl.SelectionChangedEvent, context.RootObject.Order_SelectionChanged);
		listBox4.Background = new ImmutableSolidColorBrush(16777215u);
		listBox4.BorderThickness = new Thickness(0.0, 0.0, 0.0, 0.0);
		DataTemplate dataTemplate;
		DataTemplate itemTemplate = (dataTemplate = new DataTemplate());
		context.PushParent(dataTemplate);
		dataTemplate.DataType = typeof(DraftDie);
		dataTemplate.Content = XamlIlRuntimeHelpers.DeferredTransformationFactoryV3<Control>((nint)(delegate*<IServiceProvider, object>)(&_______0001_0001_0001_0001.Build_1), context);
		context.PopParent();
		listBox4.ItemTemplate = itemTemplate;
		context.PopParent();
		((ISupportInitialize)listBox3).EndInit();
		Controls children13 = grid17.Children;
		Grid grid21;
		Grid grid20 = (grid21 = new Grid());
		((ISupportInitialize)grid20).BeginInit();
		children13.Add(grid20);
		Grid.SetRow(grid21, 3);
		ColumnDefinitions columnDefinitions4 = new ColumnDefinitions();
		columnDefinitions4.Capacity = 2;
		columnDefinitions4.Add(new ColumnDefinition(new GridLength(1.0, GridUnitType.Star)));
		columnDefinitions4.Add(new ColumnDefinition(new GridLength(1.0, GridUnitType.Star)));
		grid21.ColumnDefinitions = columnDefinitions4;
		grid21.ColumnSpacing = 6.0;
		Controls children14 = grid21.Children;
		Button button5;
		Button button4 = (button5 = new Button());
		((ISupportInitialize)button4).BeginInit();
		children14.Add(button4);
		button5.Name = "Up";
		element = button5;
		context.AvaloniaNameScope.Register("Up", element);
		button5.Classes.Add("rowTool");
		button5.Content = "↑ 上移";
		button5.AddHandler((RoutedEvent)Button.ClickEvent, (Delegate)new EventHandler<RoutedEventArgs>(context.RootObject.MoveUp_Click), RoutingStrategies.Direct | RoutingStrategies.Bubble, false);
		((ISupportInitialize)button5).EndInit();
		Controls children15 = grid21.Children;
		Button button7;
		Button button6 = (button7 = new Button());
		((ISupportInitialize)button6).BeginInit();
		children15.Add(button6);
		Grid.SetColumn(button7, 1);
		button7.Name = "Down";
		element = button7;
		context.AvaloniaNameScope.Register("Down", element);
		button7.Classes.Add("rowTool");
		button7.Content = "↓ 下移";
		button7.AddHandler((RoutedEvent)Button.ClickEvent, (Delegate)new EventHandler<RoutedEventArgs>(context.RootObject.MoveDown_Click), RoutingStrategies.Direct | RoutingStrategies.Bubble, false);
		((ISupportInitialize)button7).EndInit();
		((ISupportInitialize)grid21).EndInit();
		Controls children16 = grid17.Children;
		Grid grid23;
		Grid grid22 = (grid23 = new Grid());
		((ISupportInitialize)grid22).BeginInit();
		children16.Add(grid22);
		Grid.SetRow(grid23, 4);
		ColumnDefinitions columnDefinitions5 = new ColumnDefinitions();
		columnDefinitions5.Capacity = 2;
		columnDefinitions5.Add(new ColumnDefinition(new GridLength(1.0, GridUnitType.Star)));
		columnDefinitions5.Add(new ColumnDefinition(new GridLength(1.0, GridUnitType.Star)));
		grid23.ColumnDefinitions = columnDefinitions5;
		grid23.ColumnSpacing = 6.0;
		Controls children17 = grid23.Children;
		Button button9;
		Button button8 = (button9 = new Button());
		((ISupportInitialize)button8).BeginInit();
		children17.Add(button8);
		button9.Name = "Copy";
		element = button9;
		context.AvaloniaNameScope.Register("Copy", element);
		button9.Classes.Add("rowTool");
		button9.Content = "复制";
		button9.AddHandler((RoutedEvent)Button.ClickEvent, (Delegate)new EventHandler<RoutedEventArgs>(context.RootObject.Copy_Click), RoutingStrategies.Direct | RoutingStrategies.Bubble, false);
		((ISupportInitialize)button9).EndInit();
		Controls children18 = grid23.Children;
		Button button11;
		Button button10 = (button11 = new Button());
		((ISupportInitialize)button10).BeginInit();
		children18.Add(button10);
		Grid.SetColumn(button11, 1);
		button11.Name = "Remove";
		element = button11;
		context.AvaloniaNameScope.Register("Remove", element);
		button11.Classes.Add("rowTool");
		button11.Content = "删除";
		button11.AddHandler((RoutedEvent)Button.ClickEvent, (Delegate)new EventHandler<RoutedEventArgs>(context.RootObject.Remove_Click), RoutingStrategies.Direct | RoutingStrategies.Bubble, false);
		((ISupportInitialize)button11).EndInit();
		((ISupportInitialize)grid23).EndInit();
		context.PopParent();
		((ISupportInitialize)grid16).EndInit();
		context.PopParent();
		((ISupportInitialize)border8).EndInit();
		Controls children19 = grid13.Children;
		Border border11;
		Border border10 = (border11 = new Border());
		((ISupportInitialize)border10).BeginInit();
		children19.Add(border10);
		Border border12 = (border4 = border11);
		context.PushParent(border4);
		Border border13 = border4;
		Grid.SetColumn(border13, 1);
		border13.Classes.Add("panel");
		border13.Padding = new Thickness(16.0, 16.0, 16.0, 16.0);
		Grid grid25;
		Grid grid24 = (grid25 = new Grid());
		((ISupportInitialize)grid24).BeginInit();
		border13.Child = grid24;
		Grid grid26 = (grid4 = grid25);
		context.PushParent(grid4);
		Grid grid27 = grid4;
		Controls children20 = grid27.Children;
		StackPanel stackPanel4;
		StackPanel stackPanel3 = (stackPanel4 = new StackPanel());
		((ISupportInitialize)stackPanel3).BeginInit();
		children20.Add(stackPanel3);
		stackPanel4.Name = "EmptyState";
		element = stackPanel4;
		context.AvaloniaNameScope.Register("EmptyState", element);
		stackPanel4.VerticalAlignment = VerticalAlignment.Center;
		stackPanel4.HorizontalAlignment = HorizontalAlignment.Center;
		stackPanel4.Spacing = 8.0;
		Controls children21 = stackPanel4.Children;
		TextBlock textBlock10;
		TextBlock textBlock9 = (textBlock10 = new TextBlock());
		((ISupportInitialize)textBlock9).BeginInit();
		children21.Add(textBlock9);
		textBlock10.Name = "EmptyMessage";
		element = textBlock10;
		context.AvaloniaNameScope.Register("EmptyMessage", element);
		textBlock10.Text = "还没有骰子";
		textBlock10.FontSize = 17.0;
		textBlock10.FontWeight = FontWeight.DemiBold;
		textBlock10.HorizontalAlignment = HorizontalAlignment.Center;
		((ISupportInitialize)textBlock10).EndInit();
		Controls children22 = stackPanel4.Children;
		TextBlock textBlock12;
		TextBlock textBlock11 = (textBlock12 = new TextBlock());
		((ISupportInitialize)textBlock11).BeginInit();
		children22.Add(textBlock11);
		textBlock12.Text = "选择左侧预设，点击“新增”开始编排。";
		textBlock12.Classes.Add("label");
		textBlock12.TextWrapping = TextWrapping.Wrap;
		((ISupportInitialize)textBlock12).EndInit();
		((ISupportInitialize)stackPanel4).EndInit();
		Controls children23 = grid27.Children;
		ScrollViewer scrollViewer2;
		ScrollViewer scrollViewer = (scrollViewer2 = new ScrollViewer());
		((ISupportInitialize)scrollViewer).BeginInit();
		children23.Add(scrollViewer);
		ScrollViewer scrollViewer4;
		ScrollViewer scrollViewer3 = (scrollViewer4 = scrollViewer2);
		context.PushParent(scrollViewer4);
		scrollViewer4.Name = "FieldsPane";
		element = scrollViewer4;
		context.AvaloniaNameScope.Register("FieldsPane", element);
		scrollViewer4.VerticalScrollBarVisibility = ScrollBarVisibility.Auto;
		StackPanel stackPanel6;
		StackPanel stackPanel5 = (stackPanel6 = new StackPanel());
		((ISupportInitialize)stackPanel5).BeginInit();
		scrollViewer4.Content = stackPanel5;
		StackPanel stackPanel8;
		StackPanel stackPanel7 = (stackPanel8 = stackPanel6);
		context.PushParent(stackPanel8);
		stackPanel8.Spacing = 12.0;
		stackPanel8.Margin = new Thickness(0.0, 0.0, 8.0, 0.0);
		Controls children24 = stackPanel8.Children;
		TextBlock textBlock14;
		TextBlock textBlock13 = (textBlock14 = new TextBlock());
		((ISupportInitialize)textBlock13).BeginInit();
		children24.Add(textBlock13);
		textBlock14.Name = "SelectedTitle";
		element = textBlock14;
		context.AvaloniaNameScope.Register("SelectedTitle", element);
		textBlock14.FontSize = 17.0;
		textBlock14.FontWeight = FontWeight.DemiBold;
		textBlock14.TextTrimming = TextTrimming.CharacterEllipsis;
		((ISupportInitialize)textBlock14).EndInit();
		Controls children25 = stackPanel8.Children;
		Grid grid29;
		Grid grid28 = (grid29 = new Grid());
		((ISupportInitialize)grid28).BeginInit();
		children25.Add(grid28);
		Grid grid30 = (grid4 = grid29);
		context.PushParent(grid4);
		Grid grid31 = grid4;
		ColumnDefinitions columnDefinitions6 = new ColumnDefinitions();
		columnDefinitions6.Capacity = 3;
		columnDefinitions6.Add(new ColumnDefinition(new GridLength(1.0, GridUnitType.Star)));
		columnDefinitions6.Add(new ColumnDefinition(new GridLength(1.0, GridUnitType.Star)));
		columnDefinitions6.Add(new ColumnDefinition(new GridLength(1.0, GridUnitType.Star)));
		grid31.ColumnDefinitions = columnDefinitions6;
		grid31.ColumnSpacing = 10.0;
		Controls children26 = grid31.Children;
		StackPanel stackPanel10;
		StackPanel stackPanel9 = (stackPanel10 = new StackPanel());
		((ISupportInitialize)stackPanel9).BeginInit();
		children26.Add(stackPanel9);
		stackPanel10.Spacing = 5.0;
		Controls children27 = stackPanel10.Children;
		TextBlock textBlock16;
		TextBlock textBlock15 = (textBlock16 = new TextBlock());
		((ISupportInitialize)textBlock15).BeginInit();
		children27.Add(textBlock15);
		textBlock16.Text = "最小值 · Min";
		textBlock16.Classes.Add("label");
		((ISupportInitialize)textBlock16).EndInit();
		Controls children28 = stackPanel10.Children;
		TextBox textBox2;
		TextBox textBox = (textBox2 = new TextBox());
		((ISupportInitialize)textBox).BeginInit();
		children28.Add(textBox);
		textBox2.Name = "Minimum";
		element = textBox2;
		context.AvaloniaNameScope.Register("Minimum", element);
		((ISupportInitialize)textBox2).EndInit();
		((ISupportInitialize)stackPanel10).EndInit();
		Controls children29 = grid31.Children;
		StackPanel stackPanel12;
		StackPanel stackPanel11 = (stackPanel12 = new StackPanel());
		((ISupportInitialize)stackPanel11).BeginInit();
		children29.Add(stackPanel11);
		Grid.SetColumn(stackPanel12, 1);
		stackPanel12.Spacing = 5.0;
		Controls children30 = stackPanel12.Children;
		TextBlock textBlock18;
		TextBlock textBlock17 = (textBlock18 = new TextBlock());
		((ISupportInitialize)textBlock17).BeginInit();
		children30.Add(textBlock17);
		textBlock18.Text = "最大值 · Dice";
		textBlock18.Classes.Add("label");
		((ISupportInitialize)textBlock18).EndInit();
		Controls children31 = stackPanel12.Children;
		TextBox textBox4;
		TextBox textBox3 = (textBox4 = new TextBox());
		((ISupportInitialize)textBox3).BeginInit();
		children31.Add(textBox3);
		textBox4.Name = "Maximum";
		element = textBox4;
		context.AvaloniaNameScope.Register("Maximum", element);
		((ISupportInitialize)textBox4).EndInit();
		((ISupportInitialize)stackPanel12).EndInit();
		Controls children32 = grid31.Children;
		Border border15;
		Border border14 = (border15 = new Border());
		((ISupportInitialize)border14).BeginInit();
		children32.Add(border14);
		Border border16 = (border4 = border15);
		context.PushParent(border4);
		Border border17 = border4;
		Grid.SetColumn(border17, 2);
		StyledProperty<IBrush?> backgroundProperty3 = Border.BackgroundProperty;
		DynamicResourceExtension dynamicResourceExtension4 = new DynamicResourceExtension("PanelSecondaryBrush");
		context.ProvideTargetProperty = Border.BackgroundProperty;
		BindingBase binding3 = dynamicResourceExtension4.ProvideValue(context);
		context.ProvideTargetProperty = null;
		border17.Bind(backgroundProperty3, binding3);
		border17.CornerRadius = new CornerRadius(8.0, 8.0, 8.0, 8.0);
		border17.Padding = new Thickness(10.0, 6.0, 10.0, 6.0);
		StackPanel stackPanel14;
		StackPanel stackPanel13 = (stackPanel14 = new StackPanel());
		((ISupportInitialize)stackPanel13).BeginInit();
		border17.Child = stackPanel13;
		stackPanel14.VerticalAlignment = VerticalAlignment.Center;
		stackPanel14.Spacing = 2.0;
		Controls children33 = stackPanel14.Children;
		TextBlock textBlock20;
		TextBlock textBlock19 = (textBlock20 = new TextBlock());
		((ISupportInitialize)textBlock19).BeginInit();
		children33.Add(textBlock19);
		textBlock20.Text = "点数均值";
		textBlock20.Classes.Add("label");
		((ISupportInitialize)textBlock20).EndInit();
		Controls children34 = stackPanel14.Children;
		TextBlock textBlock22;
		TextBlock textBlock21 = (textBlock22 = new TextBlock());
		((ISupportInitialize)textBlock21).BeginInit();
		children34.Add(textBlock21);
		textBlock22.Name = "Mean";
		element = textBlock22;
		context.AvaloniaNameScope.Register("Mean", element);
		textBlock22.FontSize = 18.0;
		textBlock22.FontWeight = FontWeight.DemiBold;
		((ISupportInitialize)textBlock22).EndInit();
		((ISupportInitialize)stackPanel14).EndInit();
		context.PopParent();
		((ISupportInitialize)border16).EndInit();
		context.PopParent();
		((ISupportInitialize)grid30).EndInit();
		Controls children35 = stackPanel8.Children;
		Grid grid33;
		Grid grid32 = (grid33 = new Grid());
		((ISupportInitialize)grid32).BeginInit();
		children35.Add(grid32);
		ColumnDefinitions columnDefinitions7 = new ColumnDefinitions();
		columnDefinitions7.Capacity = 3;
		columnDefinitions7.Add(new ColumnDefinition(new GridLength(1.0, GridUnitType.Star)));
		columnDefinitions7.Add(new ColumnDefinition(new GridLength(1.0, GridUnitType.Star)));
		columnDefinitions7.Add(new ColumnDefinition(new GridLength(1.0, GridUnitType.Star)));
		grid33.ColumnDefinitions = columnDefinitions7;
		grid33.ColumnSpacing = 10.0;
		Controls children36 = grid33.Children;
		StackPanel stackPanel16;
		StackPanel stackPanel15 = (stackPanel16 = new StackPanel());
		((ISupportInitialize)stackPanel15).BeginInit();
		children36.Add(stackPanel15);
		stackPanel16.Spacing = 5.0;
		Controls children37 = stackPanel16.Children;
		TextBlock textBlock24;
		TextBlock textBlock23 = (textBlock24 = new TextBlock());
		((ISupportInitialize)textBlock23).BeginInit();
		children37.Add(textBlock23);
		textBlock24.Text = "类型 · Type";
		textBlock24.Classes.Add("label");
		((ISupportInitialize)textBlock24).EndInit();
		Controls children38 = stackPanel16.Children;
		TextBox textBox6;
		TextBox textBox5 = (textBox6 = new TextBox());
		((ISupportInitialize)textBox5).BeginInit();
		children38.Add(textBox5);
		textBox6.Name = "Kind";
		element = textBox6;
		context.AvaloniaNameScope.Register("Kind", element);
		textBox6.Classes.Add("diceText");
		((ISupportInitialize)textBox6).EndInit();
		((ISupportInitialize)stackPanel16).EndInit();
		Controls children39 = grid33.Children;
		StackPanel stackPanel18;
		StackPanel stackPanel17 = (stackPanel18 = new StackPanel());
		((ISupportInitialize)stackPanel17).BeginInit();
		children39.Add(stackPanel17);
		Grid.SetColumn(stackPanel18, 1);
		stackPanel18.Spacing = 5.0;
		Controls children40 = stackPanel18.Children;
		TextBlock textBlock26;
		TextBlock textBlock25 = (textBlock26 = new TextBlock());
		((ISupportInitialize)textBlock25).BeginInit();
		children40.Add(textBlock25);
		textBlock26.Text = "细节 · Detail";
		textBlock26.Classes.Add("label");
		((ISupportInitialize)textBlock26).EndInit();
		Controls children41 = stackPanel18.Children;
		TextBox textBox8;
		TextBox textBox7 = (textBox8 = new TextBox());
		((ISupportInitialize)textBox7).BeginInit();
		children41.Add(textBox7);
		textBox8.Name = "Detail";
		element = textBox8;
		context.AvaloniaNameScope.Register("Detail", element);
		textBox8.Classes.Add("diceText");
		((ISupportInitialize)textBox8).EndInit();
		((ISupportInitialize)stackPanel18).EndInit();
		Controls children42 = grid33.Children;
		StackPanel stackPanel20;
		StackPanel stackPanel19 = (stackPanel20 = new StackPanel());
		((ISupportInitialize)stackPanel19).BeginInit();
		children42.Add(stackPanel19);
		Grid.SetColumn(stackPanel20, 2);
		stackPanel20.Spacing = 5.0;
		Controls children43 = stackPanel20.Children;
		TextBlock textBlock28;
		TextBlock textBlock27 = (textBlock28 = new TextBlock());
		((ISupportInitialize)textBlock27).BeginInit();
		children43.Add(textBlock27);
		textBlock28.Text = "动作 · Motion";
		textBlock28.Classes.Add("label");
		((ISupportInitialize)textBlock28).EndInit();
		Controls children44 = stackPanel20.Children;
		TextBox textBox10;
		TextBox textBox9 = (textBox10 = new TextBox());
		((ISupportInitialize)textBox9).BeginInit();
		children44.Add(textBox9);
		textBox10.Name = "Motion";
		element = textBox10;
		context.AvaloniaNameScope.Register("Motion", element);
		textBox10.Classes.Add("diceText");
		((ISupportInitialize)textBox10).EndInit();
		((ISupportInitialize)stackPanel20).EndInit();
		((ISupportInitialize)grid33).EndInit();
		Controls children45 = stackPanel8.Children;
		Grid grid35;
		Grid grid34 = (grid35 = new Grid());
		((ISupportInitialize)grid34).BeginInit();
		children45.Add(grid34);
		ColumnDefinitions columnDefinitions8 = new ColumnDefinitions();
		columnDefinitions8.Capacity = 2;
		columnDefinitions8.Add(new ColumnDefinition(new GridLength(1.0, GridUnitType.Star)));
		columnDefinitions8.Add(new ColumnDefinition(new GridLength(1.0, GridUnitType.Star)));
		grid35.ColumnDefinitions = columnDefinitions8;
		grid35.ColumnSpacing = 10.0;
		Controls children46 = grid35.Children;
		StackPanel stackPanel22;
		StackPanel stackPanel21 = (stackPanel22 = new StackPanel());
		((ISupportInitialize)stackPanel21).BeginInit();
		children46.Add(stackPanel21);
		stackPanel22.Spacing = 5.0;
		Controls children47 = stackPanel22.Children;
		TextBlock textBlock30;
		TextBlock textBlock29 = (textBlock30 = new TextBlock());
		((ISupportInitialize)textBlock29).BeginInit();
		children47.Add(textBlock29);
		textBlock30.Text = "特效 · EffectRes";
		textBlock30.Classes.Add("label");
		((ISupportInitialize)textBlock30).EndInit();
		Controls children48 = stackPanel22.Children;
		TextBox textBox12;
		TextBox textBox11 = (textBox12 = new TextBox());
		((ISupportInitialize)textBox11).BeginInit();
		children48.Add(textBox11);
		textBox12.Name = "EffectRes";
		element = textBox12;
		context.AvaloniaNameScope.Register("EffectRes", element);
		textBox12.Classes.Add("diceText");
		((ISupportInitialize)textBox12).EndInit();
		((ISupportInitialize)stackPanel22).EndInit();
		Controls children49 = grid35.Children;
		StackPanel stackPanel24;
		StackPanel stackPanel23 = (stackPanel24 = new StackPanel());
		((ISupportInitialize)stackPanel23).BeginInit();
		children49.Add(stackPanel23);
		stackPanel24.Name = "ScriptPanel";
		element = stackPanel24;
		context.AvaloniaNameScope.Register("ScriptPanel", element);
		Grid.SetColumn(stackPanel24, 1);
		stackPanel24.Spacing = 5.0;
		Controls children50 = stackPanel24.Children;
		TextBlock textBlock32;
		TextBlock textBlock31 = (textBlock32 = new TextBlock());
		((ISupportInitialize)textBlock31).BeginInit();
		children50.Add(textBlock31);
		textBlock32.Text = "骰子脚本 · Script";
		textBlock32.Classes.Add("label");
		((ISupportInitialize)textBlock32).EndInit();
		Controls children51 = stackPanel24.Children;
		TextBox textBox14;
		TextBox textBox13 = (textBox14 = new TextBox());
		((ISupportInitialize)textBox13).BeginInit();
		children51.Add(textBox13);
		textBox14.Name = "Script";
		element = textBox14;
		context.AvaloniaNameScope.Register("Script", element);
		textBox14.Classes.Add("diceText");
		((ISupportInitialize)textBox14).EndInit();
		((ISupportInitialize)stackPanel24).EndInit();
		((ISupportInitialize)grid35).EndInit();
		Controls children52 = stackPanel8.Children;
		StackPanel stackPanel26;
		StackPanel stackPanel25 = (stackPanel26 = new StackPanel());
		((ISupportInitialize)stackPanel25).BeginInit();
		children52.Add(stackPanel25);
		stackPanel26.Name = "ActionScriptPanel";
		element = stackPanel26;
		context.AvaloniaNameScope.Register("ActionScriptPanel", element);
		stackPanel26.Spacing = 5.0;
		Controls children53 = stackPanel26.Children;
		TextBlock textBlock34;
		TextBlock textBlock33 = (textBlock34 = new TextBlock());
		((ISupportInitialize)textBlock33).BeginInit();
		children53.Add(textBlock33);
		textBlock34.Text = "动作脚本 · ActionScript";
		textBlock34.Classes.Add("label");
		((ISupportInitialize)textBlock34).EndInit();
		Controls children54 = stackPanel26.Children;
		TextBox textBox16;
		TextBox textBox15 = (textBox16 = new TextBox());
		((ISupportInitialize)textBox15).BeginInit();
		children54.Add(textBox15);
		textBox16.Name = "ActionScript";
		element = textBox16;
		context.AvaloniaNameScope.Register("ActionScript", element);
		textBox16.Classes.Add("diceText");
		((ISupportInitialize)textBox16).EndInit();
		((ISupportInitialize)stackPanel26).EndInit();
		Controls children55 = stackPanel8.Children;
		StackPanel stackPanel28;
		StackPanel stackPanel27 = (stackPanel28 = new StackPanel());
		((ISupportInitialize)stackPanel27).BeginInit();
		children55.Add(stackPanel27);
		stackPanel28.Spacing = 5.0;
		Controls children56 = stackPanel28.Children;
		Button button13;
		Button button12 = (button13 = new Button());
		((ISupportInitialize)button12).BeginInit();
		children56.Add(button12);
		button13.Name = "SelectDicePreset";
		element = button13;
		context.AvaloniaNameScope.Register("SelectDicePreset", element);
		button13.Content = "选择骰子效果预设";
		button13.AddHandler((RoutedEvent)Button.ClickEvent, (Delegate)new EventHandler<RoutedEventArgs>(context.RootObject.ChoosePreset_Click), RoutingStrategies.Direct | RoutingStrategies.Bubble, false);
		((ISupportInitialize)button13).EndInit();
		Controls children57 = stackPanel28.Children;
		Button button15;
		Button button14 = (button15 = new Button());
		((ISupportInitialize)button14).BeginInit();
		children57.Add(button14);
		button15.Name = "ClearDicePreset";
		element = button15;
		context.AvaloniaNameScope.Register("ClearDicePreset", element);
		button15.Content = "清除骰子效果";
		button15.AddHandler((RoutedEvent)Button.ClickEvent, (Delegate)new EventHandler<RoutedEventArgs>(context.RootObject.ClearPreset_Click), RoutingStrategies.Direct | RoutingStrategies.Bubble, false);
		((ISupportInitialize)button15).EndInit();
		Controls children58 = stackPanel28.Children;
		TextBlock textBlock36;
		TextBlock textBlock35 = (textBlock36 = new TextBlock());
		((ISupportInitialize)textBlock35).BeginInit();
		children58.Add(textBlock35);
		textBlock36.Text = "描述 · Desc";
		textBlock36.Classes.Add("label");
		((ISupportInitialize)textBlock36).EndInit();
		Controls children59 = stackPanel28.Children;
		TextBox textBox18;
		TextBox textBox17 = (textBox18 = new TextBox());
		((ISupportInitialize)textBox17).BeginInit();
		children59.Add(textBox17);
		textBox18.Name = "Description";
		element = textBox18;
		context.AvaloniaNameScope.Register("Description", element);
		textBox18.AcceptsReturn = true;
		textBox18.TextWrapping = TextWrapping.Wrap;
		textBox18.Height = 86.0;
		textBox18.PlaceholderText = "可直接输入换行、竖线或反斜线。";
		((ISupportInitialize)textBox18).EndInit();
		((ISupportInitialize)stackPanel28).EndInit();
		context.PopParent();
		((ISupportInitialize)stackPanel7).EndInit();
		context.PopParent();
		((ISupportInitialize)scrollViewer3).EndInit();
		context.PopParent();
		((ISupportInitialize)grid26).EndInit();
		context.PopParent();
		((ISupportInitialize)border12).EndInit();
		context.PopParent();
		((ISupportInitialize)grid12).EndInit();
		Controls children60 = grid5.Children;
		Grid grid37;
		Grid grid36 = (grid37 = new Grid());
		((ISupportInitialize)grid36).BeginInit();
		children60.Add(grid36);
		Grid.SetRow(grid37, 2);
		ColumnDefinitions columnDefinitions9 = new ColumnDefinitions();
		columnDefinitions9.Capacity = 3;
		columnDefinitions9.Add(new ColumnDefinition(new GridLength(1.0, GridUnitType.Star)));
		columnDefinitions9.Add(new ColumnDefinition(new GridLength(0.0, GridUnitType.Auto)));
		columnDefinitions9.Add(new ColumnDefinition(new GridLength(0.0, GridUnitType.Auto)));
		grid37.ColumnDefinitions = columnDefinitions9;
		grid37.ColumnSpacing = 10.0;
		Controls children61 = grid37.Children;
		TextBlock textBlock38;
		TextBlock textBlock37 = (textBlock38 = new TextBlock());
		((ISupportInitialize)textBlock37).BeginInit();
		children61.Add(textBlock37);
		textBlock38.Name = "Feedback";
		element = textBlock38;
		context.AvaloniaNameScope.Register("Feedback", element);
		textBlock38.Classes.Add("label");
		textBlock38.TextWrapping = TextWrapping.Wrap;
		textBlock38.VerticalAlignment = VerticalAlignment.Center;
		((ISupportInitialize)textBlock38).EndInit();
		Controls children62 = grid37.Children;
		Button button17;
		Button button16 = (button17 = new Button());
		((ISupportInitialize)button16).BeginInit();
		children62.Add(button16);
		Grid.SetColumn(button17, 1);
		button17.Content = "取消";
		button17.IsCancel = true;
		button17.AddHandler((RoutedEvent)Button.ClickEvent, (Delegate)new EventHandler<RoutedEventArgs>(context.RootObject.Cancel_Click), RoutingStrategies.Direct | RoutingStrategies.Bubble, false);
		((ISupportInitialize)button17).EndInit();
		Controls children63 = grid37.Children;
		Button button19;
		Button button18 = (button19 = new Button());
		((ISupportInitialize)button18).BeginInit();
		children63.Add(button18);
		Grid.SetColumn(button19, 2);
		button19.Content = "应用到草稿";
		button19.Classes.Add("primary");
		button19.AddHandler((RoutedEvent)Button.ClickEvent, (Delegate)new EventHandler<RoutedEventArgs>(context.RootObject.Apply_Click), RoutingStrategies.Direct | RoutingStrategies.Bubble, false);
		((ISupportInitialize)button19).EndInit();
		((ISupportInitialize)grid37).EndInit();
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
	private static void _0021XamlIlPopulateTrampoline(DiceEditorWindow P_0)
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
