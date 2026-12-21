using System.Runtime.CompilerServices;
using Avalonia.Controls;
using Avalonia.Data;

namespace CompiledAvaloniaXaml;

[CompilerGenerated]
internal class XamlDynamicSetters
{
	public static void _003C_003EXamlDynamicSetter_1(ToolTip P_0, CompiledBinding P_1)
	{
		if (P_1 != null)
		{
			BindingBase binding = P_1;
			P_0.Bind(ToolTip.TipProperty, binding);
		}
		else
		{
			ToolTip.SetTip(P_0, P_1);
		}
	}
}
