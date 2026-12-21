using System;
using System.Collections.Generic;
using System.Runtime.CompilerServices;
using Avalonia;
using Avalonia.Controls;
using Avalonia.Controls.ApplicationLifetimes;
using Avalonia.Controls.Presenters;
using Avalonia.Controls.Primitives;
using Avalonia.Data;
using Avalonia.Layout;
using Avalonia.Markup.Xaml;
using Avalonia.Markup.Xaml.MarkupExtensions;
using Avalonia.Markup.Xaml.XamlIl.Runtime;
using Avalonia.Media;
using Avalonia.Media.Immutable;
using Avalonia.Styling;
using Avalonia.Themes.Fluent;
using CompiledAvaloniaXaml;
using RuinaModStudio.Models;
using RuinaModStudio.Services;
using RuinaModStudio.Views;

namespace RuinaModStudio;

public class App : Application
{
	[CompilerGenerated]
	private class __0001_0001_0001_0001
	{
		public static object Build_1(IServiceProvider P_0)
		{
			XamlIlContext.Context<App> context = CreateContext(P_0);
			return new SolidColorBrush
			{
				Color = Color.FromUInt32(4294244090u)
			};
		}

		public static XamlIlContext.Context<App> CreateContext(IServiceProvider P_0)
		{
			XamlIlContext.Context<App> context = new XamlIlContext.Context<App>(P_0, new object[1] { _0021AvaloniaResources.NamespaceInfo_003A_002FApp_002Eaxaml.Singleton }, "avares://RuinaModStudio/App.axaml");
			if (P_0 != null)
			{
				object service = P_0.GetService(typeof(IRootObjectProvider));
				if (service != null)
				{
					service = ((IRootObjectProvider)service).RootObject;
					context.RootObject = (App)service;
				}
			}
			return context;
		}

		public static object Build_2(IServiceProvider P_0)
		{
			XamlIlContext.Context<App> context = CreateContext(P_0);
			return new SolidColorBrush
			{
				Color = Color.FromUInt32(uint.MaxValue)
			};
		}

		public static object Build_3(IServiceProvider P_0)
		{
			XamlIlContext.Context<App> context = CreateContext(P_0);
			return new SolidColorBrush
			{
				Color = Color.FromUInt32(uint.MaxValue)
			};
		}

		public static object Build_4(IServiceProvider P_0)
		{
			XamlIlContext.Context<App> context = CreateContext(P_0);
			return new SolidColorBrush
			{
				Color = Color.FromUInt32(uint.MaxValue)
			};
		}

		public static object Build_5(IServiceProvider P_0)
		{
			XamlIlContext.Context<App> context = CreateContext(P_0);
			return new SolidColorBrush
			{
				Color = Color.FromUInt32(4293784055u)
			};
		}

		public static object Build_6(IServiceProvider P_0)
		{
			XamlIlContext.Context<App> context = CreateContext(P_0);
			return new SolidColorBrush
			{
				Color = Color.FromUInt32(4292666349u)
			};
		}

		public static object Build_7(IServiceProvider P_0)
		{
			XamlIlContext.Context<App> context = CreateContext(P_0);
			return new SolidColorBrush
			{
				Color = Color.FromUInt32(4279771696u)
			};
		}

		public static object Build_8(IServiceProvider P_0)
		{
			XamlIlContext.Context<App> context = CreateContext(P_0);
			return new SolidColorBrush
			{
				Color = Color.FromUInt32(4284773515u)
			};
		}

		public static object Build_9(IServiceProvider P_0)
		{
			XamlIlContext.Context<App> context = CreateContext(P_0);
			return new SolidColorBrush
			{
				Color = Color.FromUInt32(4286746787u)
			};
		}

		public static object Build_10(IServiceProvider P_0)
		{
			XamlIlContext.Context<App> context = CreateContext(P_0);
			return new SolidColorBrush
			{
				Color = Color.FromUInt32(4293455349u)
			};
		}

		public static object Build_11(IServiceProvider P_0)
		{
			XamlIlContext.Context<App> context = CreateContext(P_0);
			return new SolidColorBrush
			{
				Color = Color.FromUInt32(4293192435u)
			};
		}

		public static object Build_12(IServiceProvider P_0)
		{
			XamlIlContext.Context<App> context = CreateContext(P_0);
			return new SolidColorBrush
			{
				Color = Color.FromUInt32(4293389814u)
			};
		}

		public static object Build_13(IServiceProvider P_0)
		{
			XamlIlContext.Context<App> context = CreateContext(P_0);
			return new SolidColorBrush
			{
				Color = Color.FromUInt32(4292337902u)
			};
		}

		public static object Build_14(IServiceProvider P_0)
		{
			XamlIlContext.Context<App> context = CreateContext(P_0);
			return new SolidColorBrush
			{
				Color = Color.FromUInt32(4292666865u)
			};
		}

		public static object Build_15(IServiceProvider P_0)
		{
			XamlIlContext.Context<App> context = CreateContext(P_0);
			return new SolidColorBrush
			{
				Color = Color.FromUInt32(4292736230u)
			};
		}

		public static object Build_16(IServiceProvider P_0)
		{
			XamlIlContext.Context<App> context = CreateContext(P_0);
			return new SolidColorBrush
			{
				Color = Color.FromUInt32(4279722810u)
			};
		}

		public static object Build_17(IServiceProvider P_0)
		{
			XamlIlContext.Context<App> context = CreateContext(P_0);
			return new SolidColorBrush
			{
				Color = Color.FromUInt32(4285628566u)
			};
		}

		public static object Build_18(IServiceProvider P_0)
		{
			XamlIlContext.Context<App> context = CreateContext(P_0);
			return new SolidColorBrush
			{
				Color = Color.FromUInt32(4279374612u)
			};
		}

		public static object Build_19(IServiceProvider P_0)
		{
			XamlIlContext.Context<App> context = CreateContext(P_0);
			return new SolidColorBrush
			{
				Color = Color.FromUInt32(4279769370u)
			};
		}

		public static object Build_20(IServiceProvider P_0)
		{
			XamlIlContext.Context<App> context = CreateContext(P_0);
			return new SolidColorBrush
			{
				Color = Color.FromUInt32(4279769370u)
			};
		}

		public static object Build_21(IServiceProvider P_0)
		{
			XamlIlContext.Context<App> context = CreateContext(P_0);
			return new SolidColorBrush
			{
				Color = Color.FromUInt32(4280098336u)
			};
		}

		public static object Build_22(IServiceProvider P_0)
		{
			XamlIlContext.Context<App> context = CreateContext(P_0);
			return new SolidColorBrush
			{
				Color = Color.FromUInt32(4280558887u)
			};
		}

		public static object Build_23(IServiceProvider P_0)
		{
			XamlIlContext.Context<App> context = CreateContext(P_0);
			return new SolidColorBrush
			{
				Color = Color.FromUInt32(4281874746u)
			};
		}

		public static object Build_24(IServiceProvider P_0)
		{
			XamlIlContext.Context<App> context = CreateContext(P_0);
			return new SolidColorBrush
			{
				Color = Color.FromUInt32(4294045157u)
			};
		}

		public static object Build_25(IServiceProvider P_0)
		{
			XamlIlContext.Context<App> context = CreateContext(P_0);
			return new SolidColorBrush
			{
				Color = Color.FromUInt32(4290624179u)
			};
		}

		public static object Build_26(IServiceProvider P_0)
		{
			XamlIlContext.Context<App> context = CreateContext(P_0);
			return new SolidColorBrush
			{
				Color = Color.FromUInt32(4287993232u)
			};
		}

		public static object Build_27(IServiceProvider P_0)
		{
			XamlIlContext.Context<App> context = CreateContext(P_0);
			return new SolidColorBrush
			{
				Color = Color.FromUInt32(4280887852u)
			};
		}

		public static object Build_28(IServiceProvider P_0)
		{
			XamlIlContext.Context<App> context = CreateContext(P_0);
			return new SolidColorBrush
			{
				Color = Color.FromUInt32(4281938211u)
			};
		}

		public static object Build_29(IServiceProvider P_0)
		{
			XamlIlContext.Context<App> context = CreateContext(P_0);
			return new SolidColorBrush
			{
				Color = Color.FromUInt32(4279970106u)
			};
		}

		public static object Build_30(IServiceProvider P_0)
		{
			XamlIlContext.Context<App> context = CreateContext(P_0);
			return new SolidColorBrush
			{
				Color = Color.FromUInt32(4280628811u)
			};
		}

		public static object Build_31(IServiceProvider P_0)
		{
			XamlIlContext.Context<App> context = CreateContext(P_0);
			return new SolidColorBrush
			{
				Color = Color.FromUInt32(4281549914u)
			};
		}

		public static object Build_32(IServiceProvider P_0)
		{
			XamlIlContext.Context<App> context = CreateContext(P_0);
			return new SolidColorBrush
			{
				Color = Color.FromUInt32(4280633914u)
			};
		}

		public static object Build_33(IServiceProvider P_0)
		{
			XamlIlContext.Context<App> context = CreateContext(P_0);
			return new SolidColorBrush
			{
				Color = Color.FromUInt32(4288340150u)
			};
		}

		public static object Build_34(IServiceProvider P_0)
		{
			XamlIlContext.Context<App> context = CreateContext(P_0);
			return new SolidColorBrush
			{
				Color = Color.FromUInt32(4290092918u)
			};
		}

		public static object Build_35(IServiceProvider P_0)
		{
			XamlIlContext.Context<App> context = CreateContext(P_0);
			return new SolidColorBrush
			{
				Color = Color.FromUInt32(4294286859u)
			};
		}

		public static object Build_36(IServiceProvider P_0)
		{
			XamlIlContext.Context<App> context = CreateContext(P_0);
			return new SolidColorBrush
			{
				Color = Color.FromUInt32(4279703839u)
			};
		}
	}

	[CompilerGenerated]
	private static Action<object> _0021XamlIlPopulateOverride = null;

	public static UserSettings CurrentSettings { get; private set; } = new UserSettings();

	public static UserSettingsService SettingsStore { get; } = new UserSettingsService();

	public override void Initialize()
	{
		_0021XamlIlPopulateTrampoline(this);
	}

	public void ApplyUserSettings(UserSettings settings)
	{
		CurrentSettings = settings;
		RequestedThemeVariant = Theme(settings);
		SetThemeResources(Resources, settings);
	}

	internal static ThemeVariant Theme(UserSettings settings)
	{
		string theme = settings.Theme;
		if (!(theme == "Light"))
		{
			if (theme == "Dark")
			{
				return ThemeVariant.Dark;
			}
			return ThemeVariant.Default;
		}
		return ThemeVariant.Light;
	}

	internal static void SetThemeResources(IResourceDictionary resources, UserSettings settings)
	{
		resources["AccentBrush"] = new SolidColorBrush(Color.Parse(settings.Accent switch
		{
			"Blue" => "#4C8DDB", 
			"Purple" => "#9270D8", 
			"Green" => "#3D9B72", 
			"Rose" => "#D36B87", 
			_ => "#D7A64B", 
		}));
		IResourceDictionary resourceDictionary = resources;
		object key = "AccentForegroundBrush";
		bool flag;
		switch (settings.Accent)
		{
		case "Blue":
		case "Purple":
		case "Green":
		case "Rose":
			flag = true;
			break;
		default:
			flag = false;
			break;
		}
		resourceDictionary[key] = new SolidColorBrush(Color.Parse(flag ? "#FFFFFF" : "#17191F"));
		resourceDictionary = resources;
		key = "UiBaseFontSize";
		string uiFontSize = settings.UiFontSize;
		double num;
		if (uiFontSize == "Small")
		{
			num = 12.0;
		}
		else
		{
			num = ((!(uiFontSize == "Large")) ? 13.0 : 15.0);
		}
		resourceDictionary[key] = num;
		resourceDictionary = resources;
		key = "ControlMinHeight";
		uiFontSize = settings.Density;
		if (uiFontSize == "Compact")
		{
			num = 30.0;
		}
		else
		{
			num = ((!(uiFontSize == "Comfortable")) ? 46.0 : 38.0);
		}
		resourceDictionary[key] = num;
		resourceDictionary = resources;
		key = "ControlPadding";
		uiFontSize = settings.Density;
		Thickness thickness;
		if (uiFontSize == "Compact")
		{
			thickness = new Thickness(10.0, 6.0);
		}
		else
		{
			thickness = ((!(uiFontSize == "Comfortable")) ? new Thickness(18.0, 12.0) : new Thickness(14.0, 9.0));
		}
		resourceDictionary[key] = thickness;
	}

	public override void OnFrameworkInitializationCompleted()
	{
		UserSettings settings = (Program.SafeMode ? new UserSettings() : SettingsStore.Load());
		try
		{
			ApplyUserSettings(settings);
		}
		catch
		{
			ApplyUserSettings(new UserSettings());
		}
		if (ApplicationLifetime is IClassicDesktopStyleApplicationLifetime classicDesktopStyleApplicationLifetime)
		{
			MainWindow window = new MainWindow();
			classicDesktopStyleApplicationLifetime.MainWindow = window;
			if (Program.SafeMode)
			{
				window.Opened += (object? _, EventArgs _) =>
				{
					window.ShowStartupRecovery();
				};
			}
		}
		base.OnFrameworkInitializationCompleted();
	}

	[CompilerGenerated]
	private unsafe static void _0021XamlIlPopulate(IServiceProvider P_0, App P_1)
	{
		XamlIlContext.Context<App> context = new XamlIlContext.Context<App>(P_0, new object[1] { _0021AvaloniaResources.NamespaceInfo_003A_002FApp_002Eaxaml.Singleton }, "avares://RuinaModStudio/App.axaml")
		{
			RootObject = P_1,
			IntermediateRoot = P_1
		};
		App app2;
		App app = (app2 = P_1);
		context.PushParent(app2);
		app2.RequestedThemeVariant = ThemeVariant.Default;
		ResourceDictionary resourceDictionary = new ResourceDictionary();
		if (resourceDictionary is ResourceDictionary resourceDictionary2)
		{
			resourceDictionary2.EnsureCapacity(resourceDictionary2.Count + 2);
		}
		IDictionary<ThemeVariant, IThemeVariantProvider> themeDictionaries = resourceDictionary.ThemeDictionaries;
		ThemeVariant light = ThemeVariant.Light;
		ResourceDictionary resourceDictionary3 = new ResourceDictionary();
		if (resourceDictionary3 is ResourceDictionary resourceDictionary4)
		{
			resourceDictionary4.EnsureCapacity(resourceDictionary4.Count + 17);
		}
		((IThemeVariantProvider)resourceDictionary3).Key = ThemeVariant.Light;
		resourceDictionary3.AddDeferred("AppBackgroundBrush", XamlIlRuntimeHelpers.DeferredTransformationFactoryV3<object>((nint)(delegate*<IServiceProvider, object>)(&__0001_0001_0001_0001.Build_1), context));
		resourceDictionary3.AddDeferred("SidebarBrush", XamlIlRuntimeHelpers.DeferredTransformationFactoryV3<object>((nint)(delegate*<IServiceProvider, object>)(&__0001_0001_0001_0001.Build_2), context));
		resourceDictionary3.AddDeferred("TopbarBrush", XamlIlRuntimeHelpers.DeferredTransformationFactoryV3<object>((nint)(delegate*<IServiceProvider, object>)(&__0001_0001_0001_0001.Build_3), context));
		resourceDictionary3.AddDeferred("PanelBrush", XamlIlRuntimeHelpers.DeferredTransformationFactoryV3<object>((nint)(delegate*<IServiceProvider, object>)(&__0001_0001_0001_0001.Build_4), context));
		resourceDictionary3.AddDeferred("PanelSecondaryBrush", XamlIlRuntimeHelpers.DeferredTransformationFactoryV3<object>((nint)(delegate*<IServiceProvider, object>)(&__0001_0001_0001_0001.Build_5), context));
		resourceDictionary3.AddDeferred("PanelBorderBrush", XamlIlRuntimeHelpers.DeferredTransformationFactoryV3<object>((nint)(delegate*<IServiceProvider, object>)(&__0001_0001_0001_0001.Build_6), context));
		resourceDictionary3.AddDeferred("TextPrimaryBrush", XamlIlRuntimeHelpers.DeferredTransformationFactoryV3<object>((nint)(delegate*<IServiceProvider, object>)(&__0001_0001_0001_0001.Build_7), context));
		resourceDictionary3.AddDeferred("TextSecondaryBrush", XamlIlRuntimeHelpers.DeferredTransformationFactoryV3<object>((nint)(delegate*<IServiceProvider, object>)(&__0001_0001_0001_0001.Build_8), context));
		resourceDictionary3.AddDeferred("TextTertiaryBrush", XamlIlRuntimeHelpers.DeferredTransformationFactoryV3<object>((nint)(delegate*<IServiceProvider, object>)(&__0001_0001_0001_0001.Build_9), context));
		resourceDictionary3.AddDeferred("NavHoverBrush", XamlIlRuntimeHelpers.DeferredTransformationFactoryV3<object>((nint)(delegate*<IServiceProvider, object>)(&__0001_0001_0001_0001.Build_10), context));
		resourceDictionary3.AddDeferred("NavSelectedBrush", XamlIlRuntimeHelpers.DeferredTransformationFactoryV3<object>((nint)(delegate*<IServiceProvider, object>)(&__0001_0001_0001_0001.Build_11), context));
		resourceDictionary3.AddDeferred("HeroBrush", XamlIlRuntimeHelpers.DeferredTransformationFactoryV3<object>((nint)(delegate*<IServiceProvider, object>)(&__0001_0001_0001_0001.Build_12), context));
		resourceDictionary3.AddDeferred("HeroAccentBrush", XamlIlRuntimeHelpers.DeferredTransformationFactoryV3<object>((nint)(delegate*<IServiceProvider, object>)(&__0001_0001_0001_0001.Build_13), context));
		resourceDictionary3.AddDeferred("BadgeBrush", XamlIlRuntimeHelpers.DeferredTransformationFactoryV3<object>((nint)(delegate*<IServiceProvider, object>)(&__0001_0001_0001_0001.Build_14), context));
		resourceDictionary3.AddDeferred("SuccessBrush", XamlIlRuntimeHelpers.DeferredTransformationFactoryV3<object>((nint)(delegate*<IServiceProvider, object>)(&__0001_0001_0001_0001.Build_15), context));
		resourceDictionary3.AddDeferred("SuccessTextBrush", XamlIlRuntimeHelpers.DeferredTransformationFactoryV3<object>((nint)(delegate*<IServiceProvider, object>)(&__0001_0001_0001_0001.Build_16), context));
		resourceDictionary3.AddDeferred("SectionTextBrush", XamlIlRuntimeHelpers.DeferredTransformationFactoryV3<object>((nint)(delegate*<IServiceProvider, object>)(&__0001_0001_0001_0001.Build_17), context));
		themeDictionaries.Add(light, resourceDictionary3);
		IDictionary<ThemeVariant, IThemeVariantProvider> themeDictionaries2 = resourceDictionary.ThemeDictionaries;
		ThemeVariant dark = ThemeVariant.Dark;
		ResourceDictionary resourceDictionary5 = new ResourceDictionary();
		if (resourceDictionary5 is ResourceDictionary resourceDictionary6)
		{
			resourceDictionary6.EnsureCapacity(resourceDictionary6.Count + 17);
		}
		((IThemeVariantProvider)resourceDictionary5).Key = ThemeVariant.Dark;
		resourceDictionary5.AddDeferred("AppBackgroundBrush", XamlIlRuntimeHelpers.DeferredTransformationFactoryV3<object>((nint)(delegate*<IServiceProvider, object>)(&__0001_0001_0001_0001.Build_18), context));
		resourceDictionary5.AddDeferred("SidebarBrush", XamlIlRuntimeHelpers.DeferredTransformationFactoryV3<object>((nint)(delegate*<IServiceProvider, object>)(&__0001_0001_0001_0001.Build_19), context));
		resourceDictionary5.AddDeferred("TopbarBrush", XamlIlRuntimeHelpers.DeferredTransformationFactoryV3<object>((nint)(delegate*<IServiceProvider, object>)(&__0001_0001_0001_0001.Build_20), context));
		resourceDictionary5.AddDeferred("PanelBrush", XamlIlRuntimeHelpers.DeferredTransformationFactoryV3<object>((nint)(delegate*<IServiceProvider, object>)(&__0001_0001_0001_0001.Build_21), context));
		resourceDictionary5.AddDeferred("PanelSecondaryBrush", XamlIlRuntimeHelpers.DeferredTransformationFactoryV3<object>((nint)(delegate*<IServiceProvider, object>)(&__0001_0001_0001_0001.Build_22), context));
		resourceDictionary5.AddDeferred("PanelBorderBrush", XamlIlRuntimeHelpers.DeferredTransformationFactoryV3<object>((nint)(delegate*<IServiceProvider, object>)(&__0001_0001_0001_0001.Build_23), context));
		resourceDictionary5.AddDeferred("TextPrimaryBrush", XamlIlRuntimeHelpers.DeferredTransformationFactoryV3<object>((nint)(delegate*<IServiceProvider, object>)(&__0001_0001_0001_0001.Build_24), context));
		resourceDictionary5.AddDeferred("TextSecondaryBrush", XamlIlRuntimeHelpers.DeferredTransformationFactoryV3<object>((nint)(delegate*<IServiceProvider, object>)(&__0001_0001_0001_0001.Build_25), context));
		resourceDictionary5.AddDeferred("TextTertiaryBrush", XamlIlRuntimeHelpers.DeferredTransformationFactoryV3<object>((nint)(delegate*<IServiceProvider, object>)(&__0001_0001_0001_0001.Build_26), context));
		resourceDictionary5.AddDeferred("NavHoverBrush", XamlIlRuntimeHelpers.DeferredTransformationFactoryV3<object>((nint)(delegate*<IServiceProvider, object>)(&__0001_0001_0001_0001.Build_27), context));
		resourceDictionary5.AddDeferred("NavSelectedBrush", XamlIlRuntimeHelpers.DeferredTransformationFactoryV3<object>((nint)(delegate*<IServiceProvider, object>)(&__0001_0001_0001_0001.Build_28), context));
		resourceDictionary5.AddDeferred("HeroBrush", XamlIlRuntimeHelpers.DeferredTransformationFactoryV3<object>((nint)(delegate*<IServiceProvider, object>)(&__0001_0001_0001_0001.Build_29), context));
		resourceDictionary5.AddDeferred("HeroAccentBrush", XamlIlRuntimeHelpers.DeferredTransformationFactoryV3<object>((nint)(delegate*<IServiceProvider, object>)(&__0001_0001_0001_0001.Build_30), context));
		resourceDictionary5.AddDeferred("BadgeBrush", XamlIlRuntimeHelpers.DeferredTransformationFactoryV3<object>((nint)(delegate*<IServiceProvider, object>)(&__0001_0001_0001_0001.Build_31), context));
		resourceDictionary5.AddDeferred("SuccessBrush", XamlIlRuntimeHelpers.DeferredTransformationFactoryV3<object>((nint)(delegate*<IServiceProvider, object>)(&__0001_0001_0001_0001.Build_32), context));
		resourceDictionary5.AddDeferred("SuccessTextBrush", XamlIlRuntimeHelpers.DeferredTransformationFactoryV3<object>((nint)(delegate*<IServiceProvider, object>)(&__0001_0001_0001_0001.Build_33), context));
		resourceDictionary5.AddDeferred("SectionTextBrush", XamlIlRuntimeHelpers.DeferredTransformationFactoryV3<object>((nint)(delegate*<IServiceProvider, object>)(&__0001_0001_0001_0001.Build_34), context));
		themeDictionaries2.Add(dark, resourceDictionary5);
		resourceDictionary.AddDeferred("AccentBrush", XamlIlRuntimeHelpers.DeferredTransformationFactoryV3<object>((nint)(delegate*<IServiceProvider, object>)(&__0001_0001_0001_0001.Build_35), context));
		resourceDictionary.AddDeferred("AccentForegroundBrush", XamlIlRuntimeHelpers.DeferredTransformationFactoryV3<object>((nint)(delegate*<IServiceProvider, object>)(&__0001_0001_0001_0001.Build_36), context));
		app2.Resources = resourceDictionary;
		app2.Styles.Add(new FluentTheme(context));
		app2.Styles.Add(new Avalonia.Markup.Xaml.Styling.StyleInclude(new Uri("avares://RuinaModStudio/App.axaml"))
        {
            Source = new Uri("avares://AvaloniaEdit/Themes/Fluent/AvaloniaEdit.xaml")
        });
		Styles styles = app2.Styles;
		Style style;
		Style item = (style = new Style());
		context.PushParent(style);
		Style style2 = style;
		style2.Selector = ((Selector?)null).OfType(typeof(Button));
		Setter setter2;
		Setter setter = (setter2 = new Setter());
		context.PushParent(setter2);
		Setter setter3 = setter2;
		setter3.Property = Layoutable.MinHeightProperty;
		DynamicResourceExtension dynamicResourceExtension = new DynamicResourceExtension("ControlMinHeight");
		context.ProvideTargetProperty = XamlIlHelpers.______0001_0001_0001_0001();
		BindingBase value = dynamicResourceExtension.ProvideValue(context);
		context.ProvideTargetProperty = null;
		setter3.Value = value;
		context.PopParent();
		style2.Add(setter);
		Setter setter4 = new Setter();
		setter4.Property = TemplatedControl.PaddingProperty;
		setter4.Value = new Thickness(11.0, 6.0, 11.0, 6.0);
		style2.Add(setter4);
		Setter setter5 = (setter2 = new Setter());
		context.PushParent(setter2);
		Setter setter6 = setter2;
		setter6.Property = TemplatedControl.BackgroundProperty;
		DynamicResourceExtension dynamicResourceExtension2 = new DynamicResourceExtension("PanelSecondaryBrush");
		context.ProvideTargetProperty = XamlIlHelpers.______0001_0001_0001_0001();
		BindingBase value2 = dynamicResourceExtension2.ProvideValue(context);
		context.ProvideTargetProperty = null;
		setter6.Value = value2;
		context.PopParent();
		style2.Add(setter5);
		Setter setter7 = (setter2 = new Setter());
		context.PushParent(setter2);
		Setter setter8 = setter2;
		setter8.Property = TemplatedControl.ForegroundProperty;
		DynamicResourceExtension dynamicResourceExtension3 = new DynamicResourceExtension("TextPrimaryBrush");
		context.ProvideTargetProperty = XamlIlHelpers.______0001_0001_0001_0001();
		BindingBase value3 = dynamicResourceExtension3.ProvideValue(context);
		context.ProvideTargetProperty = null;
		setter8.Value = value3;
		context.PopParent();
		style2.Add(setter7);
		Setter setter9 = (setter2 = new Setter());
		context.PushParent(setter2);
		Setter setter10 = setter2;
		setter10.Property = TemplatedControl.BorderBrushProperty;
		DynamicResourceExtension dynamicResourceExtension4 = new DynamicResourceExtension("PanelBorderBrush");
		context.ProvideTargetProperty = XamlIlHelpers.______0001_0001_0001_0001();
		BindingBase value4 = dynamicResourceExtension4.ProvideValue(context);
		context.ProvideTargetProperty = null;
		setter10.Value = value4;
		context.PopParent();
		style2.Add(setter9);
		Setter setter11 = new Setter();
		setter11.Property = TemplatedControl.CornerRadiusProperty;
		setter11.Value = new CornerRadius(8.0, 8.0, 8.0, 8.0);
		style2.Add(setter11);
		context.PopParent();
		styles.Add(item);
		Styles styles2 = app2.Styles;
		Style item2 = (style = new Style());
		context.PushParent(style);
		Style style3 = style;
		style3.Selector = ((Selector?)null).OfType(typeof(Button)).Class(":disabled").Template()
			.OfType(typeof(ContentPresenter));
		Setter setter12 = (setter2 = new Setter());
		context.PushParent(setter2);
		Setter setter13 = setter2;
		setter13.Property = ContentPresenter.BackgroundProperty;
		DynamicResourceExtension dynamicResourceExtension5 = new DynamicResourceExtension("AppBackgroundBrush");
		context.ProvideTargetProperty = XamlIlHelpers.______0001_0001_0001_0001();
		BindingBase value5 = dynamicResourceExtension5.ProvideValue(context);
		context.ProvideTargetProperty = null;
		setter13.Value = value5;
		context.PopParent();
		style3.Add(setter12);
		Setter setter14 = (setter2 = new Setter());
		context.PushParent(setter2);
		Setter setter15 = setter2;
		setter15.Property = ContentPresenter.BorderBrushProperty;
		DynamicResourceExtension dynamicResourceExtension6 = new DynamicResourceExtension("PanelBorderBrush");
		context.ProvideTargetProperty = XamlIlHelpers.______0001_0001_0001_0001();
		BindingBase value6 = dynamicResourceExtension6.ProvideValue(context);
		context.ProvideTargetProperty = null;
		setter15.Value = value6;
		context.PopParent();
		style3.Add(setter14);
		Setter setter16 = (setter2 = new Setter());
		context.PushParent(setter2);
		Setter setter17 = setter2;
		setter17.Property = ContentPresenter.ForegroundProperty;
		DynamicResourceExtension dynamicResourceExtension7 = new DynamicResourceExtension("TextTertiaryBrush");
		context.ProvideTargetProperty = XamlIlHelpers.______0001_0001_0001_0001();
		BindingBase value7 = dynamicResourceExtension7.ProvideValue(context);
		context.ProvideTargetProperty = null;
		setter17.Value = value7;
		context.PopParent();
		style3.Add(setter16);
		context.PopParent();
		styles2.Add(item2);
		Styles styles3 = app2.Styles;
		Style item3 = (style = new Style());
		context.PushParent(style);
		Style style4 = style;
		style4.Selector = ((Selector?)null).OfType(typeof(Button)).Class("onDark");
		Setter setter18 = new Setter();
		setter18.Property = TemplatedControl.ForegroundProperty;
		setter18.Value = new ImmutableSolidColorBrush(4294047226u);
		style4.Add(setter18);
		Setter setter19 = new Setter();
		setter19.Property = TemplatedControl.BackgroundProperty;
		setter19.Value = new ImmutableSolidColorBrush(4281676333u);
		style4.Add(setter19);
		Setter setter20 = new Setter();
		setter20.Property = TemplatedControl.BorderBrushProperty;
		setter20.Value = new ImmutableSolidColorBrush(4284767308u);
		style4.Add(setter20);
		Setter setter21 = new Setter();
		setter21.Property = TemplatedControl.CornerRadiusProperty;
		setter21.Value = new CornerRadius(8.0, 8.0, 8.0, 8.0);
		style4.Add(setter21);
		Setter setter22 = (setter2 = new Setter());
		context.PushParent(setter2);
		Setter setter23 = setter2;
		setter23.Property = TemplatedControl.PaddingProperty;
		DynamicResourceExtension dynamicResourceExtension8 = new DynamicResourceExtension("ControlPadding");
		context.ProvideTargetProperty = XamlIlHelpers.______0001_0001_0001_0001();
		BindingBase value8 = dynamicResourceExtension8.ProvideValue(context);
		context.ProvideTargetProperty = null;
		setter23.Value = value8;
		context.PopParent();
		style4.Add(setter22);
		context.PopParent();
		styles3.Add(item3);
		Styles styles4 = app2.Styles;
		Style style5 = new Style();
		style5.Selector = ((Selector?)null).OfType(typeof(Button)).Class("onDark").Class(":pointerover")
			.Template()
			.OfType(typeof(ContentPresenter));
		Setter setter24 = new Setter();
		setter24.Property = ContentPresenter.BackgroundProperty;
		setter24.Value = new ImmutableSolidColorBrush(4283254074u);
		style5.Add(setter24);
		Setter setter25 = new Setter();
		setter25.Property = ContentPresenter.ForegroundProperty;
		setter25.Value = new ImmutableSolidColorBrush(uint.MaxValue);
		style5.Add(setter25);
		styles4.Add(style5);
		Styles styles5 = app2.Styles;
		Style item4 = (style = new Style());
		context.PushParent(style);
		Style style6 = style;
		style6.Selector = ((Selector?)null).OfType(typeof(Button)).Class("metric");
		Setter setter26 = new Setter();
		setter26.Property = Layoutable.HorizontalAlignmentProperty;
		setter26.Value = HorizontalAlignment.Stretch;
		style6.Add(setter26);
		Setter setter27 = new Setter();
		setter27.Property = ContentControl.HorizontalContentAlignmentProperty;
		setter27.Value = HorizontalAlignment.Stretch;
		style6.Add(setter27);
		Setter setter28 = (setter2 = new Setter());
		context.PushParent(setter2);
		Setter setter29 = setter2;
		setter29.Property = TemplatedControl.BackgroundProperty;
		DynamicResourceExtension dynamicResourceExtension9 = new DynamicResourceExtension("PanelBrush");
		context.ProvideTargetProperty = XamlIlHelpers.______0001_0001_0001_0001();
		BindingBase value9 = dynamicResourceExtension9.ProvideValue(context);
		context.ProvideTargetProperty = null;
		setter29.Value = value9;
		context.PopParent();
		style6.Add(setter28);
		Setter setter30 = (setter2 = new Setter());
		context.PushParent(setter2);
		Setter setter31 = setter2;
		setter31.Property = TemplatedControl.BorderBrushProperty;
		DynamicResourceExtension dynamicResourceExtension10 = new DynamicResourceExtension("PanelBorderBrush");
		context.ProvideTargetProperty = XamlIlHelpers.______0001_0001_0001_0001();
		BindingBase value10 = dynamicResourceExtension10.ProvideValue(context);
		context.ProvideTargetProperty = null;
		setter31.Value = value10;
		context.PopParent();
		style6.Add(setter30);
		Setter setter32 = new Setter();
		setter32.Property = TemplatedControl.CornerRadiusProperty;
		setter32.Value = new CornerRadius(10.0, 10.0, 10.0, 10.0);
		style6.Add(setter32);
		Setter setter33 = new Setter();
		setter33.Property = TemplatedControl.PaddingProperty;
		setter33.Value = new Thickness(18.0, 13.0, 18.0, 13.0);
		style6.Add(setter33);
		context.PopParent();
		styles5.Add(item4);
		Styles styles6 = app2.Styles;
		Style item5 = (style = new Style());
		context.PushParent(style);
		Style style7 = style;
		style7.Selector = ((Selector?)null).OfType(typeof(Button)).Class("metric").Class(":pointerover")
			.Template()
			.OfType(typeof(ContentPresenter));
		Setter setter34 = (setter2 = new Setter());
		context.PushParent(setter2);
		Setter setter35 = setter2;
		setter35.Property = ContentPresenter.BackgroundProperty;
		DynamicResourceExtension dynamicResourceExtension11 = new DynamicResourceExtension("NavHoverBrush");
		context.ProvideTargetProperty = XamlIlHelpers.______0001_0001_0001_0001();
		BindingBase value11 = dynamicResourceExtension11.ProvideValue(context);
		context.ProvideTargetProperty = null;
		setter35.Value = value11;
		context.PopParent();
		style7.Add(setter34);
		Setter setter36 = (setter2 = new Setter());
		context.PushParent(setter2);
		Setter setter37 = setter2;
		setter37.Property = ContentPresenter.BorderBrushProperty;
		DynamicResourceExtension dynamicResourceExtension12 = new DynamicResourceExtension("AccentBrush");
		context.ProvideTargetProperty = XamlIlHelpers.______0001_0001_0001_0001();
		BindingBase value12 = dynamicResourceExtension12.ProvideValue(context);
		context.ProvideTargetProperty = null;
		setter37.Value = value12;
		context.PopParent();
		style7.Add(setter36);
		context.PopParent();
		styles6.Add(item5);
		Styles styles7 = app2.Styles;
		Style item6 = (style = new Style());
		context.PushParent(style);
		Style style8 = style;
		style8.Selector = ((Selector?)null).OfType(typeof(Button)).Class("nav");
		Setter setter38 = new Setter();
		setter38.Property = Layoutable.HorizontalAlignmentProperty;
		setter38.Value = HorizontalAlignment.Stretch;
		style8.Add(setter38);
		Setter setter39 = new Setter();
		setter39.Property = ContentControl.HorizontalContentAlignmentProperty;
		setter39.Value = HorizontalAlignment.Left;
		style8.Add(setter39);
		Setter setter40 = new Setter();
		setter40.Property = TemplatedControl.PaddingProperty;
		setter40.Value = new Thickness(11.0, 4.0, 11.0, 4.0);
		style8.Add(setter40);
		Setter setter41 = new Setter();
		setter41.Property = Layoutable.MinHeightProperty;
		setter41.Value = 31.0;
		style8.Add(setter41);
		Setter setter42 = new Setter();
		setter42.Property = TemplatedControl.CornerRadiusProperty;
		setter42.Value = new CornerRadius(6.0, 6.0, 6.0, 6.0);
		style8.Add(setter42);
		Setter setter43 = new Setter();
		setter43.Property = TemplatedControl.BackgroundProperty;
		setter43.Value = new ImmutableSolidColorBrush(16777215u);
		style8.Add(setter43);
		Setter setter44 = (setter2 = new Setter());
		context.PushParent(setter2);
		Setter setter45 = setter2;
		setter45.Property = TemplatedControl.ForegroundProperty;
		DynamicResourceExtension dynamicResourceExtension13 = new DynamicResourceExtension("TextSecondaryBrush");
		context.ProvideTargetProperty = XamlIlHelpers.______0001_0001_0001_0001();
		BindingBase value13 = dynamicResourceExtension13.ProvideValue(context);
		context.ProvideTargetProperty = null;
		setter45.Value = value13;
		context.PopParent();
		style8.Add(setter44);
		Setter setter46 = (setter2 = new Setter());
		context.PushParent(setter2);
		Setter setter47 = setter2;
		setter47.Property = TemplatedControl.FontSizeProperty;
		DynamicResourceExtension dynamicResourceExtension14 = new DynamicResourceExtension("UiBaseFontSize");
		context.ProvideTargetProperty = XamlIlHelpers.______0001_0001_0001_0001();
		BindingBase value14 = dynamicResourceExtension14.ProvideValue(context);
		context.ProvideTargetProperty = null;
		setter47.Value = value14;
		context.PopParent();
		style8.Add(setter46);
		context.PopParent();
		styles7.Add(item6);
		Styles styles8 = app2.Styles;
		Style style9 = new Style();
		style9.Selector = ((Selector?)null).OfType(typeof(Button)).Class("nav");
		Setter setter48 = new Setter();
		setter48.Property = TemplatedControl.BorderBrushProperty;
		setter48.Value = new ImmutableSolidColorBrush(16777215u);
		style9.Add(setter48);
		styles8.Add(style9);
		Styles styles9 = app2.Styles;
		Style item7 = (style = new Style());
		context.PushParent(style);
		Style style10 = style;
		style10.Selector = ((Selector?)null).OfType(typeof(Button)).Class("nav").Class("active");
		Setter setter49 = (setter2 = new Setter());
		context.PushParent(setter2);
		Setter setter50 = setter2;
		setter50.Property = TemplatedControl.BackgroundProperty;
		DynamicResourceExtension dynamicResourceExtension15 = new DynamicResourceExtension("NavSelectedBrush");
		context.ProvideTargetProperty = XamlIlHelpers.______0001_0001_0001_0001();
		BindingBase value15 = dynamicResourceExtension15.ProvideValue(context);
		context.ProvideTargetProperty = null;
		setter50.Value = value15;
		context.PopParent();
		style10.Add(setter49);
		Setter setter51 = new Setter();
		setter51.Property = TemplatedControl.FontWeightProperty;
		setter51.Value = FontWeight.DemiBold;
		style10.Add(setter51);
		context.PopParent();
		styles9.Add(item7);
		Styles styles10 = app2.Styles;
		Style item8 = (style = new Style());
		context.PushParent(style);
		Style style11 = style;
		style11.Selector = ((Selector?)null).OfType(typeof(Button)).Class("nav").Class("active")
			.Descendant()
			.OfType(typeof(TextBlock));
		Setter setter52 = (setter2 = new Setter());
		context.PushParent(setter2);
		Setter setter53 = setter2;
		setter53.Property = TextBlock.ForegroundProperty;
		DynamicResourceExtension dynamicResourceExtension16 = new DynamicResourceExtension("TextPrimaryBrush");
		context.ProvideTargetProperty = XamlIlHelpers.______0001_0001_0001_0001();
		BindingBase value16 = dynamicResourceExtension16.ProvideValue(context);
		context.ProvideTargetProperty = null;
		setter53.Value = value16;
		context.PopParent();
		style11.Add(setter52);
		context.PopParent();
		styles10.Add(item8);
		Styles styles11 = app2.Styles;
		Style item9 = (style = new Style());
		context.PushParent(style);
		Style style12 = style;
		style12.Selector = ((Selector?)null).OfType(typeof(Button)).Class("nav").Class(":pointerover");
		Setter setter54 = (setter2 = new Setter());
		context.PushParent(setter2);
		Setter setter55 = setter2;
		setter55.Property = TemplatedControl.BackgroundProperty;
		DynamicResourceExtension dynamicResourceExtension17 = new DynamicResourceExtension("NavHoverBrush");
		context.ProvideTargetProperty = XamlIlHelpers.______0001_0001_0001_0001();
		BindingBase value17 = dynamicResourceExtension17.ProvideValue(context);
		context.ProvideTargetProperty = null;
		setter55.Value = value17;
		context.PopParent();
		style12.Add(setter54);
		Setter setter56 = (setter2 = new Setter());
		context.PushParent(setter2);
		Setter setter57 = setter2;
		setter57.Property = TemplatedControl.ForegroundProperty;
		DynamicResourceExtension dynamicResourceExtension18 = new DynamicResourceExtension("TextPrimaryBrush");
		context.ProvideTargetProperty = XamlIlHelpers.______0001_0001_0001_0001();
		BindingBase value18 = dynamicResourceExtension18.ProvideValue(context);
		context.ProvideTargetProperty = null;
		setter57.Value = value18;
		context.PopParent();
		style12.Add(setter56);
		context.PopParent();
		styles11.Add(item9);
		Styles styles12 = app2.Styles;
		Style item10 = (style = new Style());
		context.PushParent(style);
		Style style13 = style;
		style13.Selector = ((Selector?)null).OfType(typeof(Button)).Class("primary");
		Setter setter58 = new Setter();
		setter58.Property = TemplatedControl.BorderBrushProperty;
		setter58.Value = new ImmutableSolidColorBrush(16777215u);
		style13.Add(setter58);
		Setter setter59 = (setter2 = new Setter());
		context.PushParent(setter2);
		Setter setter60 = setter2;
		setter60.Property = TemplatedControl.BackgroundProperty;
		DynamicResourceExtension dynamicResourceExtension19 = new DynamicResourceExtension("AccentBrush");
		context.ProvideTargetProperty = XamlIlHelpers.______0001_0001_0001_0001();
		BindingBase value19 = dynamicResourceExtension19.ProvideValue(context);
		context.ProvideTargetProperty = null;
		setter60.Value = value19;
		context.PopParent();
		style13.Add(setter59);
		Setter setter61 = (setter2 = new Setter());
		context.PushParent(setter2);
		Setter setter62 = setter2;
		setter62.Property = TemplatedControl.ForegroundProperty;
		DynamicResourceExtension dynamicResourceExtension20 = new DynamicResourceExtension("AccentForegroundBrush");
		context.ProvideTargetProperty = XamlIlHelpers.______0001_0001_0001_0001();
		BindingBase value20 = dynamicResourceExtension20.ProvideValue(context);
		context.ProvideTargetProperty = null;
		setter62.Value = value20;
		context.PopParent();
		style13.Add(setter61);
		Setter setter63 = new Setter();
		setter63.Property = TemplatedControl.FontWeightProperty;
		setter63.Value = FontWeight.DemiBold;
		style13.Add(setter63);
		Setter setter64 = new Setter();
		setter64.Property = TemplatedControl.CornerRadiusProperty;
		setter64.Value = new CornerRadius(9.0, 9.0, 9.0, 9.0);
		style13.Add(setter64);
		Setter setter65 = (setter2 = new Setter());
		context.PushParent(setter2);
		Setter setter66 = setter2;
		setter66.Property = TemplatedControl.PaddingProperty;
		DynamicResourceExtension dynamicResourceExtension21 = new DynamicResourceExtension("ControlPadding");
		context.ProvideTargetProperty = XamlIlHelpers.______0001_0001_0001_0001();
		BindingBase value21 = dynamicResourceExtension21.ProvideValue(context);
		context.ProvideTargetProperty = null;
		setter66.Value = value21;
		context.PopParent();
		style13.Add(setter65);
		context.PopParent();
		styles12.Add(item10);
		Styles styles13 = app2.Styles;
		Style item11 = (style = new Style());
		context.PushParent(style);
		Style style14 = style;
		style14.Selector = ((Selector?)null).OfType(typeof(Border)).Class("panel");
		Setter setter67 = (setter2 = new Setter());
		context.PushParent(setter2);
		Setter setter68 = setter2;
		setter68.Property = Border.BackgroundProperty;
		DynamicResourceExtension dynamicResourceExtension22 = new DynamicResourceExtension("PanelBrush");
		context.ProvideTargetProperty = XamlIlHelpers.______0001_0001_0001_0001();
		BindingBase value22 = dynamicResourceExtension22.ProvideValue(context);
		context.ProvideTargetProperty = null;
		setter68.Value = value22;
		context.PopParent();
		style14.Add(setter67);
		Setter setter69 = (setter2 = new Setter());
		context.PushParent(setter2);
		Setter setter70 = setter2;
		setter70.Property = Border.BorderBrushProperty;
		DynamicResourceExtension dynamicResourceExtension23 = new DynamicResourceExtension("PanelBorderBrush");
		context.ProvideTargetProperty = XamlIlHelpers.______0001_0001_0001_0001();
		BindingBase value23 = dynamicResourceExtension23.ProvideValue(context);
		context.ProvideTargetProperty = null;
		setter70.Value = value23;
		context.PopParent();
		style14.Add(setter69);
		Setter setter71 = new Setter();
		setter71.Property = Border.BorderThicknessProperty;
		setter71.Value = new Thickness(1.0, 1.0, 1.0, 1.0);
		style14.Add(setter71);
		Setter setter72 = new Setter();
		setter72.Property = Border.CornerRadiusProperty;
		setter72.Value = new CornerRadius(9.0, 9.0, 9.0, 9.0);
		style14.Add(setter72);
		Setter setter73 = new Setter();
		setter73.Property = Decorator.PaddingProperty;
		setter73.Value = new Thickness(18.0, 18.0, 18.0, 18.0);
		style14.Add(setter73);
		context.PopParent();
		styles13.Add(item11);
		Styles styles14 = app2.Styles;
		Style item12 = (style = new Style());
		context.PushParent(style);
		Style style15 = style;
		style15.Selector = ((Selector?)null).OfType(typeof(TextBlock)).Class("muted");
		Setter setter74 = (setter2 = new Setter());
		context.PushParent(setter2);
		Setter setter75 = setter2;
		setter75.Property = TextBlock.ForegroundProperty;
		DynamicResourceExtension dynamicResourceExtension24 = new DynamicResourceExtension("TextSecondaryBrush");
		context.ProvideTargetProperty = XamlIlHelpers.______0001_0001_0001_0001();
		BindingBase value24 = dynamicResourceExtension24.ProvideValue(context);
		context.ProvideTargetProperty = null;
		setter75.Value = value24;
		context.PopParent();
		style15.Add(setter74);
		context.PopParent();
		styles14.Add(item12);
		Styles styles15 = app2.Styles;
		Style style16 = new Style();
		style16.Selector = ((Selector?)null).OfType(typeof(TextBlock)).Class("small");
		Setter setter76 = new Setter();
		setter76.Property = TextBlock.FontSizeProperty;
		setter76.Value = 13.0;
		style16.Add(setter76);
		styles15.Add(style16);
		Styles styles16 = app2.Styles;
		Style style17 = new Style();
		style17.Selector = ((Selector?)null).OfType(typeof(ComboBoxItem)).Class("rarity-common");
		Setter setter77 = new Setter();
		setter77.Property = TemplatedControl.ForegroundProperty;
		setter77.Value = new ImmutableSolidColorBrush(4283215696u);
		style17.Add(setter77);
		styles16.Add(style17);
		Styles styles17 = app2.Styles;
		Style style18 = new Style();
		style18.Selector = ((Selector?)null).OfType(typeof(ComboBoxItem)).Class("rarity-uncommon");
		Setter setter78 = new Setter();
		setter78.Property = TemplatedControl.ForegroundProperty;
		setter78.Value = new ImmutableSolidColorBrush(4282090230u);
		style18.Add(setter78);
		styles17.Add(style18);
		Styles styles18 = app2.Styles;
		Style style19 = new Style();
		style19.Selector = ((Selector?)null).OfType(typeof(ComboBoxItem)).Class("rarity-rare");
		Setter setter79 = new Setter();
		setter79.Property = TemplatedControl.ForegroundProperty;
		setter79.Value = new ImmutableSolidColorBrush(4287323382u);
		style19.Add(setter79);
		styles18.Add(style19);
		Styles styles19 = app2.Styles;
		Style style20 = new Style();
		style20.Selector = ((Selector?)null).OfType(typeof(ComboBoxItem)).Class("rarity-unique");
		Setter setter80 = new Setter();
		setter80.Property = TemplatedControl.ForegroundProperty;
		setter80.Value = new ImmutableSolidColorBrush(4294286859u);
		style20.Add(setter80);
		styles19.Add(style20);
		Styles styles20 = app2.Styles;
		Style style21 = new Style();
		style21.Selector = ((Selector?)null).OfType(typeof(ComboBox)).Class("rarity-common");
		Setter setter81 = new Setter();
		setter81.Property = TemplatedControl.ForegroundProperty;
		setter81.Value = new ImmutableSolidColorBrush(4283215696u);
		style21.Add(setter81);
		styles20.Add(style21);
		Styles styles21 = app2.Styles;
		Style style22 = new Style();
		style22.Selector = ((Selector?)null).OfType(typeof(ComboBox)).Class("rarity-uncommon");
		Setter setter82 = new Setter();
		setter82.Property = TemplatedControl.ForegroundProperty;
		setter82.Value = new ImmutableSolidColorBrush(4282090230u);
		style22.Add(setter82);
		styles21.Add(style22);
		Styles styles22 = app2.Styles;
		Style style23 = new Style();
		style23.Selector = ((Selector?)null).OfType(typeof(ComboBox)).Class("rarity-rare");
		Setter setter83 = new Setter();
		setter83.Property = TemplatedControl.ForegroundProperty;
		setter83.Value = new ImmutableSolidColorBrush(4287323382u);
		style23.Add(setter83);
		styles22.Add(style23);
		Styles styles23 = app2.Styles;
		Style style24 = new Style();
		style24.Selector = ((Selector?)null).OfType(typeof(ComboBox)).Class("rarity-unique");
		Setter setter84 = new Setter();
		setter84.Property = TemplatedControl.ForegroundProperty;
		setter84.Value = new ImmutableSolidColorBrush(4294286859u);
		style24.Add(setter84);
		styles23.Add(style24);
		Styles styles24 = app2.Styles;
		Style item13 = (style = new Style());
		context.PushParent(style);
		Style style25 = style;
		style25.Selector = ((Selector?)null).OfType(typeof(TextBlock));
		Setter setter85 = (setter2 = new Setter());
		context.PushParent(setter2);
		Setter setter86 = setter2;
		setter86.Property = TextBlock.ForegroundProperty;
		DynamicResourceExtension dynamicResourceExtension25 = new DynamicResourceExtension("TextPrimaryBrush");
		context.ProvideTargetProperty = XamlIlHelpers.______0001_0001_0001_0001();
		BindingBase value25 = dynamicResourceExtension25.ProvideValue(context);
		context.ProvideTargetProperty = null;
		setter86.Value = value25;
		context.PopParent();
		style25.Add(setter85);
		context.PopParent();
		styles24.Add(item13);
		Styles styles25 = app2.Styles;
		Style item14 = (style = new Style());
		context.PushParent(style);
		Style style26 = style;
		style26.Selector = ((Selector?)null).OfType(typeof(TextBox));
		Setter setter87 = new Setter();
		setter87.Property = TemplatedControl.CornerRadiusProperty;
		setter87.Value = new CornerRadius(8.0, 8.0, 8.0, 8.0);
		style26.Add(setter87);
		Setter setter88 = (setter2 = new Setter());
		context.PushParent(setter2);
		Setter setter89 = setter2;
		setter89.Property = Layoutable.MinHeightProperty;
		DynamicResourceExtension dynamicResourceExtension26 = new DynamicResourceExtension("ControlMinHeight");
		context.ProvideTargetProperty = XamlIlHelpers.______0001_0001_0001_0001();
		BindingBase value26 = dynamicResourceExtension26.ProvideValue(context);
		context.ProvideTargetProperty = null;
		setter89.Value = value26;
		context.PopParent();
		style26.Add(setter88);
		context.PopParent();
		styles25.Add(item14);
		Styles styles26 = app2.Styles;
		Style item15 = (style = new Style());
		context.PushParent(style);
		Style style27 = style;
		style27.Selector = ((Selector?)null).OfType(typeof(ComboBox));
		Setter setter90 = new Setter();
		setter90.Property = Layoutable.HorizontalAlignmentProperty;
		setter90.Value = HorizontalAlignment.Stretch;
		style27.Add(setter90);
		Setter setter91 = (setter2 = new Setter());
		context.PushParent(setter2);
		Setter setter92 = setter2;
		setter92.Property = Layoutable.MinHeightProperty;
		DynamicResourceExtension dynamicResourceExtension27 = new DynamicResourceExtension("ControlMinHeight");
		context.ProvideTargetProperty = XamlIlHelpers.______0001_0001_0001_0001();
		BindingBase value27 = dynamicResourceExtension27.ProvideValue(context);
		context.ProvideTargetProperty = null;
		setter92.Value = value27;
		context.PopParent();
		style27.Add(setter91);
		context.PopParent();
		styles26.Add(item15);
		Styles styles27 = app2.Styles;
		Style item16 = (style = new Style());
		context.PushParent(style);
		Style style28 = style;
		style28.Selector = ((Selector?)null).OfType(typeof(NumericUpDown));
		Setter setter93 = (setter2 = new Setter());
		context.PushParent(setter2);
		Setter setter94 = setter2;
		setter94.Property = Layoutable.MinHeightProperty;
		DynamicResourceExtension dynamicResourceExtension28 = new DynamicResourceExtension("ControlMinHeight");
		context.ProvideTargetProperty = XamlIlHelpers.______0001_0001_0001_0001();
		BindingBase value28 = dynamicResourceExtension28.ProvideValue(context);
		context.ProvideTargetProperty = null;
		setter94.Value = value28;
		context.PopParent();
		style28.Add(setter93);
		context.PopParent();
		styles27.Add(item16);
		Styles styles28 = app2.Styles;
		Style item17 = (style = new Style());
		context.PushParent(style);
		Style style29 = style;
		style29.Selector = ((Selector?)null).OfType(typeof(ListBox));
		Setter setter95 = new Setter();
		setter95.Property = TemplatedControl.CornerRadiusProperty;
		setter95.Value = new CornerRadius(8.0, 8.0, 8.0, 8.0);
		style29.Add(setter95);
		Setter setter96 = (setter2 = new Setter());
		context.PushParent(setter2);
		Setter setter97 = setter2;
		setter97.Property = TemplatedControl.BackgroundProperty;
		DynamicResourceExtension dynamicResourceExtension29 = new DynamicResourceExtension("AppBackgroundBrush");
		context.ProvideTargetProperty = XamlIlHelpers.______0001_0001_0001_0001();
		BindingBase value29 = dynamicResourceExtension29.ProvideValue(context);
		context.ProvideTargetProperty = null;
		setter97.Value = value29;
		context.PopParent();
		style29.Add(setter96);
		Setter setter98 = (setter2 = new Setter());
		context.PushParent(setter2);
		Setter setter99 = setter2;
		setter99.Property = TemplatedControl.BorderBrushProperty;
		DynamicResourceExtension dynamicResourceExtension30 = new DynamicResourceExtension("PanelBorderBrush");
		context.ProvideTargetProperty = XamlIlHelpers.______0001_0001_0001_0001();
		BindingBase value30 = dynamicResourceExtension30.ProvideValue(context);
		context.ProvideTargetProperty = null;
		setter99.Value = value30;
		context.PopParent();
		style29.Add(setter98);
		Setter setter100 = new Setter();
		setter100.Property = TemplatedControl.BorderThicknessProperty;
		setter100.Value = new Thickness(1.0, 1.0, 1.0, 1.0);
		style29.Add(setter100);
		Setter setter101 = (setter2 = new Setter());
		context.PushParent(setter2);
		Setter setter102 = setter2;
		setter102.Property = Layoutable.MinHeightProperty;
		DynamicResourceExtension dynamicResourceExtension31 = new DynamicResourceExtension("ControlMinHeight");
		context.ProvideTargetProperty = XamlIlHelpers.______0001_0001_0001_0001();
		BindingBase value31 = dynamicResourceExtension31.ProvideValue(context);
		context.ProvideTargetProperty = null;
		setter102.Value = value31;
		context.PopParent();
		style29.Add(setter101);
		context.PopParent();
		styles28.Add(item17);
		Styles styles29 = app2.Styles;
		Style item18 = (style = new Style());
		context.PushParent(style);
		Style style30 = style;
		style30.Selector = ((Selector?)null).OfType(typeof(ListBoxItem)).Class(":selected").Template()
			.OfType(typeof(ContentPresenter));
		Setter setter103 = (setter2 = new Setter());
		context.PushParent(setter2);
		Setter setter104 = setter2;
		setter104.Property = ContentPresenter.BackgroundProperty;
		DynamicResourceExtension dynamicResourceExtension32 = new DynamicResourceExtension("NavSelectedBrush");
		context.ProvideTargetProperty = XamlIlHelpers.______0001_0001_0001_0001();
		BindingBase value32 = dynamicResourceExtension32.ProvideValue(context);
		context.ProvideTargetProperty = null;
		setter104.Value = value32;
		context.PopParent();
		style30.Add(setter103);
		Setter setter105 = (setter2 = new Setter());
		context.PushParent(setter2);
		Setter setter106 = setter2;
		setter106.Property = ContentPresenter.ForegroundProperty;
		DynamicResourceExtension dynamicResourceExtension33 = new DynamicResourceExtension("TextPrimaryBrush");
		context.ProvideTargetProperty = XamlIlHelpers.______0001_0001_0001_0001();
		BindingBase value33 = dynamicResourceExtension33.ProvideValue(context);
		context.ProvideTargetProperty = null;
		setter106.Value = value33;
		context.PopParent();
		style30.Add(setter105);
		context.PopParent();
		styles29.Add(item18);
		Styles styles30 = app2.Styles;
		Style item19 = (style = new Style());
		context.PushParent(style);
		Style style31 = style;
		style31.Selector = ((Selector?)null).OfType(typeof(CheckBox));
		Setter setter107 = (setter2 = new Setter());
		context.PushParent(setter2);
		Setter setter108 = setter2;
		setter108.Property = Layoutable.MinHeightProperty;
		DynamicResourceExtension dynamicResourceExtension34 = new DynamicResourceExtension("ControlMinHeight");
		context.ProvideTargetProperty = XamlIlHelpers.______0001_0001_0001_0001();
		BindingBase value34 = dynamicResourceExtension34.ProvideValue(context);
		context.ProvideTargetProperty = null;
		setter108.Value = value34;
		context.PopParent();
		style31.Add(setter107);
		context.PopParent();
		styles30.Add(item19);
		context.PopParent();
		context.AvaloniaNameScope.Complete();
	}

	[CompilerGenerated]
	private static void _0021XamlIlPopulateTrampoline(App P_0)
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
