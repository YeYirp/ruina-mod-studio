using System;
using System.CodeDom.Compiler;
using System.ComponentModel;
using System.Diagnostics.CodeAnalysis;
using System.Runtime.CompilerServices;
using Avalonia;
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

namespace RuinaModStudio.Views;

public class PromptWindow : Window
{
	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal TextBlock PromptText;

	[GeneratedCode("Avalonia.Generators.NameGenerator.InitializeComponentCodeGenerator", "12.2.1.0")]
	internal TextBox PromptInput;

	[CompilerGenerated]
	private static Action<object> _0021XamlIlPopulateOverride = null;

	public string? Result { get; private set; }

	public PromptWindow()
	{
		InitializeComponent();
	}

	public PromptWindow(string title, string message, string initialValue)
		: this()
	{
		Title = title;
		PromptText.Text = message;
		PromptInput.Text = initialValue;
		PromptInput.Focus();
		PromptInput.SelectAll();
	}

	private void Ok_Click(object? sender, RoutedEventArgs e)
	{
		Result = PromptInput.Text ?? "";
		Close(Result);
	}

	private void Cancel_Click(object? sender, RoutedEventArgs e)
	{
		Close(null);
	}

	private void PromptInput_KeyDown(object? sender, KeyEventArgs e)
	{
		if (e.Key == Key.Return)
		{
			Ok_Click(sender, e);
		}
		else if (e.Key == Key.Escape)
		{
			Cancel_Click(sender, e);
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
		PromptText = ((nameScope != null) ? nameScope.Find<TextBlock>("PromptText") : null);
		PromptInput = ((nameScope != null) ? nameScope.Find<TextBox>("PromptInput") : null);
	}

	[CompilerGenerated]
	private static void _0021XamlIlPopulate(IServiceProvider P_0, PromptWindow P_1)
	{
		XamlIlContext.Context<PromptWindow> context = new XamlIlContext.Context<PromptWindow>(P_0, new object[1] { _0021AvaloniaResources.NamespaceInfo_003A_002FViews_002FPromptWindow_002Eaxaml.Singleton }, "avares://RuinaModStudio/Views/PromptWindow.axaml")
		{
			RootObject = P_1,
			IntermediateRoot = P_1
		};
		((ISupportInitialize)P_1).BeginInit();
		context.PushParent(P_1);
		P_1.Title = "输入";
		P_1.Width = 460.0;
		P_1.SizeToContent = SizeToContent.Height;
		StyledProperty<IBrush?> backgroundProperty = TemplatedControl.BackgroundProperty;
		DynamicResourceExtension dynamicResourceExtension = new DynamicResourceExtension("AppBackgroundBrush");
		context.ProvideTargetProperty = TemplatedControl.BackgroundProperty;
		BindingBase binding = dynamicResourceExtension.ProvideValue(context);
		context.ProvideTargetProperty = null;
		P_1.Bind(backgroundProperty, binding);
		P_1.WindowStartupLocation = WindowStartupLocation.CenterOwner;
		StackPanel stackPanel2;
		StackPanel stackPanel = (stackPanel2 = new StackPanel());
		((ISupportInitialize)stackPanel).BeginInit();
		P_1.Content = stackPanel;
		stackPanel2.Margin = new Thickness(20.0, 20.0, 20.0, 20.0);
		stackPanel2.Spacing = 12.0;
		Controls children = stackPanel2.Children;
		TextBlock textBlock2;
		TextBlock textBlock = (textBlock2 = new TextBlock());
		((ISupportInitialize)textBlock).BeginInit();
		children.Add(textBlock);
		textBlock2.Name = "PromptText";
		object element = textBlock2;
		context.AvaloniaNameScope.Register("PromptText", element);
		textBlock2.TextWrapping = TextWrapping.Wrap;
		((ISupportInitialize)textBlock2).EndInit();
		Controls children2 = stackPanel2.Children;
		TextBox textBox2;
		TextBox textBox = (textBox2 = new TextBox());
		((ISupportInitialize)textBox).BeginInit();
		children2.Add(textBox);
		textBox2.Name = "PromptInput";
		element = textBox2;
		context.AvaloniaNameScope.Register("PromptInput", element);
		textBox2.VerticalContentAlignment = VerticalAlignment.Center;
		textBox2.AddHandler(InputElement.KeyDownEvent, context.RootObject.PromptInput_KeyDown);
		((ISupportInitialize)textBox2).EndInit();
		Controls children3 = stackPanel2.Children;
		StackPanel stackPanel4;
		StackPanel stackPanel3 = (stackPanel4 = new StackPanel());
		((ISupportInitialize)stackPanel3).BeginInit();
		children3.Add(stackPanel3);
		stackPanel4.Orientation = Orientation.Horizontal;
		stackPanel4.HorizontalAlignment = HorizontalAlignment.Right;
		stackPanel4.Spacing = 10.0;
		Controls children4 = stackPanel4.Children;
		Button button2;
		Button button = (button2 = new Button());
		((ISupportInitialize)button).BeginInit();
		children4.Add(button);
		button2.Content = "取消";
		button2.AddHandler((RoutedEvent)Button.ClickEvent, (Delegate)new EventHandler<RoutedEventArgs>(context.RootObject.Cancel_Click), RoutingStrategies.Direct | RoutingStrategies.Bubble, false);
		((ISupportInitialize)button2).EndInit();
		Controls children5 = stackPanel4.Children;
		Button button5;
		Button button4 = (button5 = new Button());
		((ISupportInitialize)button4).BeginInit();
		children5.Add(button4);
		button5.Classes.Add("primary");
		button5.Content = "确定";
		button5.AddHandler((RoutedEvent)Button.ClickEvent, (Delegate)new EventHandler<RoutedEventArgs>(context.RootObject.Ok_Click), RoutingStrategies.Direct | RoutingStrategies.Bubble, false);
		((ISupportInitialize)button5).EndInit();
		((ISupportInitialize)stackPanel4).EndInit();
		((ISupportInitialize)stackPanel2).EndInit();
		context.PopParent();
		((ISupportInitialize)P_1).EndInit();
		if (P_1 is StyledElement styled)
		{
			NameScope.SetNameScope(styled, context.AvaloniaNameScope);
		}
		context.AvaloniaNameScope.Complete();
	}

	[CompilerGenerated]
	private static void _0021XamlIlPopulateTrampoline(PromptWindow P_0)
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
