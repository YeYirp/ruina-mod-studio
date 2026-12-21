using System.Runtime.CompilerServices;
using Avalonia;
using Avalonia.Data.Core;
using Avalonia.Markup.Xaml.XamlIl.Runtime;
using Avalonia.Styling;
using RuinaModStudio.Services;
using RuinaModStudio.Views;

namespace CompiledAvaloniaXaml;

[CompilerGenerated]
internal class XamlIlHelpers
{
	private static IPropertyInfo ___0001_0001_0001_0001;

	private static IPropertyInfo<DraftDie, string> ________0001_0001_0001_0001;

	private static IPropertyInfo<DraftDie, string> ____________0001_0001_0001_0001;

	private static IPropertyInfo<DraftDie, string> _______________0001_0001_0001_0001;

	private static IPropertyInfo<DraftDie, string> __________________0001_0001_0001_0001;

	private static IPropertyInfo _____________________0001_0001_0001_0001;

	private static IPropertyInfo<PassiveChoice, bool> _________________________0001_0001_0001_0001;

	private static IPropertyInfo<PassiveChoice, string> _____________________________0001_0001_0001_0001;

	private static IPropertyInfo<PassiveChoice, string> ________________________________0001_0001_0001_0001;

	private static IPropertyInfo<ProjectSearchHit, string> _____________________________________0001_0001_0001_0001;

	private static IPropertyInfo<ProjectSearchHit, string> _________________________________________0001_0001_0001_0001;

	private static IPropertyInfo<ProjectSearchHit, string> ____________________________________________0001_0001_0001_0001;

	private static IPropertyInfo<ProjectSearchHit, string> ________________________________________________0001_0001_0001_0001;

	private static IPropertyInfo<ProjectSearchHit, string> ____________________________________________________0001_0001_0001_0001;

	private static IPropertyInfo<QuickJumpEntry, string> _________________________________________________________0001_0001_0001_0001;

	private static IPropertyInfo<QuickJumpEntry, string> _____________________________________________________________0001_0001_0001_0001;

	private static IPropertyInfo<QuickJumpEntry, string> _____0001_0001_0001_0002;

	private static IPropertyInfo<BatchRow, bool> __________0001_0001_0001_0002;

	private static IPropertyInfo<BatchRow, string> ______________0001_0001_0001_0002;

	private static IPropertyInfo<BatchRow, string> _________________0001_0001_0001_0002;

	private static IPropertyInfo<BatchRow, string> ____________________0001_0001_0001_0002;

	private static IPropertyInfo<BatchRow, string> _______________________0001_0001_0001_0002;

	private static IPropertyInfo<BatchRow, string> __________________________0001_0001_0001_0002;

	private static IPropertyInfo<BatchRow, string> _____________________________0001_0001_0001_0002;

	private static IPropertyInfo<BatchRow, bool> _________________________________0001_0001_0001_0002;

	private static object ____0001_0001_0001_0001(object P_0)
	{
		return ((Setter)P_0).Value;
	}

	private static void _____0001_0001_0001_0001(object P_0, object P_1)
	{
		((Setter)P_0).Value = P_1;
	}

	public unsafe static IPropertyInfo ______0001_0001_0001_0001()
	{
		return XamlIlRuntimeHelpers.GetPropertyInfoFromPointers<XamlIlHelpers, object>(ref ___0001_0001_0001_0001, "Value", (nint)(delegate*<object, object>)(&____0001_0001_0001_0001), (nint)(delegate*<object, object, void>)(&_____0001_0001_0001_0001));
	}

	private static string _________0001_0001_0001_0001(DraftDie P_0)
	{
		return P_0.Position;
	}

	private static void __________0001_0001_0001_0001(DraftDie P_0, string P_1)
	{
		P_0.GetType().GetProperty(nameof(P_0.Position))!.SetValue(P_0, P_1);
	}

	public unsafe static IPropertyInfo<DraftDie, string> ___________0001_0001_0001_0001()
	{
		return XamlIlRuntimeHelpers.GetTypedPropertyInfoFromPointers<XamlIlHelpers, DraftDie, string>(ref ________0001_0001_0001_0001, "Position", (nint)(delegate*<DraftDie, string>)(&_________0001_0001_0001_0001), (nint)(delegate*<DraftDie, string, void>)(&__________0001_0001_0001_0001));
	}

	private static string _____________0001_0001_0001_0001(DraftDie P_0)
	{
		return P_0.Heading;
	}

	public unsafe static IPropertyInfo<DraftDie, string> ______________0001_0001_0001_0001()
	{
		return XamlIlRuntimeHelpers.GetTypedPropertyInfoFromPointers<XamlIlHelpers, DraftDie, string>(ref ____________0001_0001_0001_0001, "Heading", (nint)(delegate*<DraftDie, string>)(&_____________0001_0001_0001_0001), 0);
	}

	private static string ________________0001_0001_0001_0001(DraftDie P_0)
	{
		return P_0.Caption;
	}

	public unsafe static IPropertyInfo<DraftDie, string> _________________0001_0001_0001_0001()
	{
		return XamlIlRuntimeHelpers.GetTypedPropertyInfoFromPointers<XamlIlHelpers, DraftDie, string>(ref _______________0001_0001_0001_0001, "Caption", (nint)(delegate*<DraftDie, string>)(&________________0001_0001_0001_0001), 0);
	}

	private static string ___________________0001_0001_0001_0001(DraftDie P_0)
	{
		return P_0.Range;
	}

	public unsafe static IPropertyInfo<DraftDie, string> ____________________0001_0001_0001_0001()
	{
		return XamlIlRuntimeHelpers.GetTypedPropertyInfoFromPointers<XamlIlHelpers, DraftDie, string>(ref __________________0001_0001_0001_0001, "Range", (nint)(delegate*<DraftDie, string>)(&___________________0001_0001_0001_0001), 0);
	}

	private static object ______________________0001_0001_0001_0001(object P_0)
	{
		return ((Rect)P_0).Width;
	}

	public unsafe static IPropertyInfo _______________________0001_0001_0001_0001()
	{
		return XamlIlRuntimeHelpers.GetPropertyInfoFromPointers<XamlIlHelpers, double>(ref _____________________0001_0001_0001_0001, "Width", (nint)(delegate*<object, object>)(&______________________0001_0001_0001_0001), 0);
	}

	private static bool __________________________0001_0001_0001_0001(PassiveChoice P_0)
	{
		return P_0.Selected;
	}

	private static void ___________________________0001_0001_0001_0001(PassiveChoice P_0, bool P_1)
	{
		P_0.Selected = P_1;
	}

	public unsafe static IPropertyInfo<PassiveChoice, bool> ____________________________0001_0001_0001_0001()
	{
		return XamlIlRuntimeHelpers.GetTypedPropertyInfoFromPointers<XamlIlHelpers, PassiveChoice, bool>(ref _________________________0001_0001_0001_0001, "Selected", (nint)(delegate*<PassiveChoice, bool>)(&__________________________0001_0001_0001_0001), (nint)(delegate*<PassiveChoice, bool, void>)(&___________________________0001_0001_0001_0001));
	}

	private static string ______________________________0001_0001_0001_0001(PassiveChoice P_0)
	{
		return P_0.Label;
	}

	public unsafe static IPropertyInfo<PassiveChoice, string> _______________________________0001_0001_0001_0001()
	{
		return XamlIlRuntimeHelpers.GetTypedPropertyInfoFromPointers<XamlIlHelpers, PassiveChoice, string>(ref _____________________________0001_0001_0001_0001, "Label", (nint)(delegate*<PassiveChoice, string>)(&______________________________0001_0001_0001_0001), 0);
	}

	private static string _________________________________0001_0001_0001_0001(PassiveChoice P_0)
	{
		return P_0.Description;
	}

	private static void __________________________________0001_0001_0001_0001(PassiveChoice P_0, string P_1)
	{
		P_0.Description = P_1;
	}

	public unsafe static IPropertyInfo<PassiveChoice, string> ___________________________________0001_0001_0001_0001()
	{
		return XamlIlRuntimeHelpers.GetTypedPropertyInfoFromPointers<XamlIlHelpers, PassiveChoice, string>(ref ________________________________0001_0001_0001_0001, "Description", (nint)(delegate*<PassiveChoice, string>)(&_________________________________0001_0001_0001_0001), (nint)(delegate*<PassiveChoice, string, void>)(&__________________________________0001_0001_0001_0001));
	}

	private static string ______________________________________0001_0001_0001_0001(ProjectSearchHit P_0)
	{
		return P_0.RelativePath;
	}

	private static void _______________________________________0001_0001_0001_0001(ProjectSearchHit P_0, string P_1)
	{
		P_0.GetType().GetProperty(nameof(P_0.RelativePath))!.SetValue(P_0, P_1);
	}

	public unsafe static IPropertyInfo<ProjectSearchHit, string> ________________________________________0001_0001_0001_0001()
	{
		return XamlIlRuntimeHelpers.GetTypedPropertyInfoFromPointers<XamlIlHelpers, ProjectSearchHit, string>(ref _____________________________________0001_0001_0001_0001, "RelativePath", (nint)(delegate*<ProjectSearchHit, string>)(&______________________________________0001_0001_0001_0001), (nint)(delegate*<ProjectSearchHit, string, void>)(&_______________________________________0001_0001_0001_0001));
	}

	private static string __________________________________________0001_0001_0001_0001(ProjectSearchHit P_0)
	{
		return P_0.Location;
	}

	public unsafe static IPropertyInfo<ProjectSearchHit, string> ___________________________________________0001_0001_0001_0001()
	{
		return XamlIlRuntimeHelpers.GetTypedPropertyInfoFromPointers<XamlIlHelpers, ProjectSearchHit, string>(ref _________________________________________0001_0001_0001_0001, "Location", (nint)(delegate*<ProjectSearchHit, string>)(&__________________________________________0001_0001_0001_0001), 0);
	}

	private static string _____________________________________________0001_0001_0001_0001(ProjectSearchHit P_0)
	{
		return P_0.Before;
	}

	private static void ______________________________________________0001_0001_0001_0001(ProjectSearchHit P_0, string P_1)
	{
		P_0.GetType().GetProperty(nameof(P_0.Before))!.SetValue(P_0, P_1);
	}

	public unsafe static IPropertyInfo<ProjectSearchHit, string> _______________________________________________0001_0001_0001_0001()
	{
		return XamlIlRuntimeHelpers.GetTypedPropertyInfoFromPointers<XamlIlHelpers, ProjectSearchHit, string>(ref ____________________________________________0001_0001_0001_0001, "Before", (nint)(delegate*<ProjectSearchHit, string>)(&_____________________________________________0001_0001_0001_0001), (nint)(delegate*<ProjectSearchHit, string, void>)(&______________________________________________0001_0001_0001_0001));
	}

	private static string _________________________________________________0001_0001_0001_0001(ProjectSearchHit P_0)
	{
		return P_0.Match;
	}

	private static void __________________________________________________0001_0001_0001_0001(ProjectSearchHit P_0, string P_1)
	{
		P_0.GetType().GetProperty(nameof(P_0.Match))!.SetValue(P_0, P_1);
	}

	public unsafe static IPropertyInfo<ProjectSearchHit, string> ___________________________________________________0001_0001_0001_0001()
	{
		return XamlIlRuntimeHelpers.GetTypedPropertyInfoFromPointers<XamlIlHelpers, ProjectSearchHit, string>(ref ________________________________________________0001_0001_0001_0001, "Match", (nint)(delegate*<ProjectSearchHit, string>)(&_________________________________________________0001_0001_0001_0001), (nint)(delegate*<ProjectSearchHit, string, void>)(&__________________________________________________0001_0001_0001_0001));
	}

	private static string _____________________________________________________0001_0001_0001_0001(ProjectSearchHit P_0)
	{
		return P_0.After;
	}

	private static void ______________________________________________________0001_0001_0001_0001(ProjectSearchHit P_0, string P_1)
	{
		P_0.GetType().GetProperty(nameof(P_0.After))!.SetValue(P_0, P_1);
	}

	public unsafe static IPropertyInfo<ProjectSearchHit, string> _______________________________________________________0001_0001_0001_0001()
	{
		return XamlIlRuntimeHelpers.GetTypedPropertyInfoFromPointers<XamlIlHelpers, ProjectSearchHit, string>(ref ____________________________________________________0001_0001_0001_0001, "After", (nint)(delegate*<ProjectSearchHit, string>)(&_____________________________________________________0001_0001_0001_0001), (nint)(delegate*<ProjectSearchHit, string, void>)(&______________________________________________________0001_0001_0001_0001));
	}

	private static string __________________________________________________________0001_0001_0001_0001(QuickJumpEntry P_0)
	{
		return P_0.Kind;
	}

	private static void ___________________________________________________________0001_0001_0001_0001(QuickJumpEntry P_0, string P_1)
	{
		P_0.GetType().GetProperty(nameof(P_0.Kind))!.SetValue(P_0, P_1);
	}

	public unsafe static IPropertyInfo<QuickJumpEntry, string> ____________________________________________________________0001_0001_0001_0001()
	{
		return XamlIlRuntimeHelpers.GetTypedPropertyInfoFromPointers<XamlIlHelpers, QuickJumpEntry, string>(ref _________________________________________________________0001_0001_0001_0001, "Kind", (nint)(delegate*<QuickJumpEntry, string>)(&__________________________________________________________0001_0001_0001_0001), (nint)(delegate*<QuickJumpEntry, string, void>)(&___________________________________________________________0001_0001_0001_0001));
	}

	private static string __0001_0001_0001_0002(QuickJumpEntry P_0)
	{
		return P_0.Label;
	}

	private static void ___0001_0001_0001_0002(QuickJumpEntry P_0, string P_1)
	{
		P_0.GetType().GetProperty(nameof(P_0.Label))!.SetValue(P_0, P_1);
	}

	public unsafe static IPropertyInfo<QuickJumpEntry, string> ____0001_0001_0001_0002()
	{
		return XamlIlRuntimeHelpers.GetTypedPropertyInfoFromPointers<XamlIlHelpers, QuickJumpEntry, string>(ref _____________________________________________________________0001_0001_0001_0001, "Label", (nint)(delegate*<QuickJumpEntry, string>)(&__0001_0001_0001_0002), (nint)(delegate*<QuickJumpEntry, string, void>)(&___0001_0001_0001_0002));
	}

	private static string ______0001_0001_0001_0002(QuickJumpEntry P_0)
	{
		return P_0.Detail;
	}

	private static void _______0001_0001_0001_0002(QuickJumpEntry P_0, string P_1)
	{
		P_0.GetType().GetProperty(nameof(P_0.Detail))!.SetValue(P_0, P_1);
	}

	public unsafe static IPropertyInfo<QuickJumpEntry, string> ________0001_0001_0001_0002()
	{
		return XamlIlRuntimeHelpers.GetTypedPropertyInfoFromPointers<XamlIlHelpers, QuickJumpEntry, string>(ref _____0001_0001_0001_0002, "Detail", (nint)(delegate*<QuickJumpEntry, string>)(&______0001_0001_0001_0002), (nint)(delegate*<QuickJumpEntry, string, void>)(&_______0001_0001_0001_0002));
	}

	private static bool ___________0001_0001_0001_0002(BatchRow P_0)
	{
		return P_0.Include;
	}

	private static void ____________0001_0001_0001_0002(BatchRow P_0, bool P_1)
	{
		P_0.Include = P_1;
	}

	public unsafe static IPropertyInfo<BatchRow, bool> _____________0001_0001_0001_0002()
	{
		return XamlIlRuntimeHelpers.GetTypedPropertyInfoFromPointers<XamlIlHelpers, BatchRow, bool>(ref __________0001_0001_0001_0002, "Include", (nint)(delegate*<BatchRow, bool>)(&___________0001_0001_0001_0002), (nint)(delegate*<BatchRow, bool, void>)(&____________0001_0001_0001_0002));
	}

	private static string _______________0001_0001_0001_0002(BatchRow P_0)
	{
		return P_0.Kind;
	}

	public unsafe static IPropertyInfo<BatchRow, string> ________________0001_0001_0001_0002()
	{
		return XamlIlRuntimeHelpers.GetTypedPropertyInfoFromPointers<XamlIlHelpers, BatchRow, string>(ref ______________0001_0001_0001_0002, "Kind", (nint)(delegate*<BatchRow, string>)(&_______________0001_0001_0001_0002), 0);
	}

	private static string __________________0001_0001_0001_0002(BatchRow P_0)
	{
		return P_0.Id;
	}

	public unsafe static IPropertyInfo<BatchRow, string> ___________________0001_0001_0001_0002()
	{
		return XamlIlRuntimeHelpers.GetTypedPropertyInfoFromPointers<XamlIlHelpers, BatchRow, string>(ref _________________0001_0001_0001_0002, "Id", (nint)(delegate*<BatchRow, string>)(&__________________0001_0001_0001_0002), 0);
	}

	private static string _____________________0001_0001_0001_0002(BatchRow P_0)
	{
		return P_0.Name;
	}

	public unsafe static IPropertyInfo<BatchRow, string> ______________________0001_0001_0001_0002()
	{
		return XamlIlRuntimeHelpers.GetTypedPropertyInfoFromPointers<XamlIlHelpers, BatchRow, string>(ref ____________________0001_0001_0001_0002, "Name", (nint)(delegate*<BatchRow, string>)(&_____________________0001_0001_0001_0002), 0);
	}

	private static string ________________________0001_0001_0001_0002(BatchRow P_0)
	{
		return P_0.Rarity;
	}

	public unsafe static IPropertyInfo<BatchRow, string> _________________________0001_0001_0001_0002()
	{
		return XamlIlRuntimeHelpers.GetTypedPropertyInfoFromPointers<XamlIlHelpers, BatchRow, string>(ref _______________________0001_0001_0001_0002, "Rarity", (nint)(delegate*<BatchRow, string>)(&________________________0001_0001_0001_0002), 0);
	}

	private static string ___________________________0001_0001_0001_0002(BatchRow P_0)
	{
		return P_0.Value;
	}

	public unsafe static IPropertyInfo<BatchRow, string> ____________________________0001_0001_0001_0002()
	{
		return XamlIlRuntimeHelpers.GetTypedPropertyInfoFromPointers<XamlIlHelpers, BatchRow, string>(ref __________________________0001_0001_0001_0002, "Value", (nint)(delegate*<BatchRow, string>)(&___________________________0001_0001_0001_0002), 0);
	}

	private static string ______________________________0001_0001_0001_0002(BatchRow P_0)
	{
		return P_0.ReplaceBy;
	}

	private static void _______________________________0001_0001_0001_0002(BatchRow P_0, string P_1)
	{
		P_0.ReplaceBy = P_1;
	}

	public unsafe static IPropertyInfo<BatchRow, string> ________________________________0001_0001_0001_0002()
	{
		return XamlIlRuntimeHelpers.GetTypedPropertyInfoFromPointers<XamlIlHelpers, BatchRow, string>(ref _____________________________0001_0001_0001_0002, "ReplaceBy", (nint)(delegate*<BatchRow, string>)(&______________________________0001_0001_0001_0002), (nint)(delegate*<BatchRow, string, void>)(&_______________________________0001_0001_0001_0002));
	}

	private static bool __________________________________0001_0001_0001_0002(BatchRow P_0)
	{
		return P_0.CanReplace;
	}

	private static void ___________________________________0001_0001_0001_0002(BatchRow P_0, bool P_1)
	{
		P_0.GetType().GetProperty(nameof(P_0.CanReplace))!.SetValue(P_0, P_1);
	}

	public unsafe static IPropertyInfo<BatchRow, bool> ____________________________________0001_0001_0001_0002()
	{
		return XamlIlRuntimeHelpers.GetTypedPropertyInfoFromPointers<XamlIlHelpers, BatchRow, bool>(ref _________________________________0001_0001_0001_0002, "CanReplace", (nint)(delegate*<BatchRow, bool>)(&__________________________________0001_0001_0001_0002), (nint)(delegate*<BatchRow, bool, void>)(&___________________________________0001_0001_0001_0002));
	}
}
