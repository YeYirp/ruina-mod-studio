using System;
using System.ComponentModel;
using System.Runtime.CompilerServices;
using RuinaModStudio;
using RuinaModStudio.Views;

namespace CompiledAvaloniaXaml;

[EditorBrowsable(EditorBrowsableState.Never)]
[CompilerGenerated]
public class _0021XamlLoader
{
	public static object TryLoad(IServiceProvider P_0, string P_1)
	{
		if (string.Equals(P_1, "avares://RuinaModStudio/App.axaml", StringComparison.OrdinalIgnoreCase))
		{
			return new App();
		}
		if (string.Equals(P_1, "avares://RuinaModStudio/Views/CreateProjectWindow.axaml", StringComparison.OrdinalIgnoreCase))
		{
			return new CreateProjectWindow();
		}
		if (string.Equals(P_1, "avares://RuinaModStudio/Views/DiceEditorWindow.axaml", StringComparison.OrdinalIgnoreCase))
		{
			return new DiceEditorWindow();
		}
		if (string.Equals(P_1, "avares://RuinaModStudio/Views/EffectPresetWindow.axaml", StringComparison.OrdinalIgnoreCase))
		{
			return new EffectPresetWindow();
		}
		if (string.Equals(P_1, "avares://RuinaModStudio/Views/FeatureWindow.axaml", StringComparison.OrdinalIgnoreCase))
		{
			return new FeatureWindow();
		}
		if (string.Equals(P_1, "avares://RuinaModStudio/Views/MainWindow.axaml", StringComparison.OrdinalIgnoreCase))
		{
			return new MainWindow();
		}
		if (string.Equals(P_1, "avares://RuinaModStudio/Views/PassivePickerWindow.axaml", StringComparison.OrdinalIgnoreCase))
		{
			return new PassivePickerWindow();
		}
		if (string.Equals(P_1, "avares://RuinaModStudio/Views/ProjectSearchWindow.axaml", StringComparison.OrdinalIgnoreCase))
		{
			return new ProjectSearchWindow();
		}
		if (string.Equals(P_1, "avares://RuinaModStudio/Views/PromptWindow.axaml", StringComparison.OrdinalIgnoreCase))
		{
			return new PromptWindow();
		}
		if (string.Equals(P_1, "avares://RuinaModStudio/Views/QuickJumpWindow.axaml", StringComparison.OrdinalIgnoreCase))
		{
			return new QuickJumpWindow();
		}
		if (string.Equals(P_1, "avares://RuinaModStudio/Views/V10PanelWindow.axaml", StringComparison.OrdinalIgnoreCase))
		{
			return new V10PanelWindow();
		}
		if (string.Equals(P_1, "avares://RuinaModStudio/Views/WorkflowWindow.axaml", StringComparison.OrdinalIgnoreCase))
		{
			return new WorkflowWindow();
		}
		return null;
	}

	public static object TryLoad(string P_0)
	{
		return TryLoad(null, P_0);
	}
}
