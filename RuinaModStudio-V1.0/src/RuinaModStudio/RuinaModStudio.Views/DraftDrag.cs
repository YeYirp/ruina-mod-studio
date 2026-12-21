using System;
using Avalonia;
using Avalonia.Controls;
using Avalonia.Input;
using Avalonia.Interactivity;

namespace RuinaModStudio.Views;

internal static class DraftDrag
{
	public static void Attach(Control surface, Func<PointerPressedEventArgs, int?> start, Func<PointerEventArgs, int?> target, Action<int, int> drop, Action<int?> feedback, Action<int>? click = null)
	{
		IPointer pointer = null;
		Point origin = default;
		int source = 0;
		bool dragging = false;
		surface.AddHandler(InputElement.PointerPressedEvent, (object? _, PointerPressedEventArgs e) =>
		{
			if (pointer == null && e.GetCurrentPoint(surface).Properties.IsLeftButtonPressed)
			{
				int? num = start(e);
				if (num.HasValue)
				{
					int valueOrDefault = num.GetValueOrDefault();
					pointer = e.Pointer;
					source = valueOrDefault;
					origin = e.GetPosition(surface);
					pointer.Capture(surface);
					e.Handled = true;
				}
			}
		}, RoutingStrategies.Tunnel);
		surface.PointerMoved += (object? _, PointerEventArgs e) =>
		{
			if (e.Pointer == pointer)
			{
				Point point = e.GetPosition(surface) - origin;
				if (dragging || !(Math.Abs(point.X) + Math.Abs(point.Y) < 6.0))
				{
					dragging = true;
					feedback(target(e));
					e.Handled = true;
				}
			}
		};
		surface.PointerReleased += (object? _, PointerReleasedEventArgs e) =>
		{
			if (e.Pointer == pointer && e.InitialPressMouseButton == MouseButton.Left)
			{
				int? num = target(e);
				bool flag = dragging;
				Clear();
				e.Pointer.Capture(null);
				e.Handled = true;
				if (flag && num.HasValue)
				{
					int valueOrDefault = num.GetValueOrDefault();
					if (valueOrDefault != source)
					{
						drop(source, valueOrDefault);
						return;
					}
				}
				if (!flag && num == source)
				{
					click?.Invoke(source);
				}
			}
		};
		surface.PointerCaptureLost += (object? _, PointerCaptureLostEventArgs e) =>
		{
			if (e.Pointer == pointer)
			{
				Clear();
			}
		};
		void Clear()
		{
			pointer = null;
			if (dragging)
			{
				feedback(null);
			}
			dragging = false;
		}
	}

	public static bool Over(Control control, PointerEventArgs e)
	{
		if (control.IsEffectivelyVisible)
		{
			return new Rect(control.Bounds.Size).Contains(e.GetPosition(control));
		}
		return false;
	}
}
