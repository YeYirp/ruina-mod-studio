using System;
using System.CodeDom.Compiler;
using System.Collections;
using System.Collections.Generic;
using System.Collections.ObjectModel;
using System.ComponentModel;
using System.Diagnostics;
using System.Diagnostics.CodeAnalysis;
using System.Globalization;
using System.IO;
using System.Linq;
using System.Runtime.CompilerServices;
using System.Runtime.InteropServices;
using System.Security.Cryptography;
using System.Text;
using System.Text.Json;
using System.Text.RegularExpressions;
using System.Threading;
using System.Threading.Tasks;
using System.Xml;
using System.Xml.Linq;
using Avalonia;
using Avalonia.Controls;
using Avalonia.Controls.ApplicationLifetimes;
using Avalonia.Controls.Primitives;
using Avalonia.Controls.Shapes;
using Avalonia.Controls.Templates;
using Avalonia.Data;
using Avalonia.Input;
using Avalonia.Input.Platform;
using Avalonia.Interactivity;
using Avalonia.Layout;
using Avalonia.LogicalTree;
using Avalonia.Markup.Xaml;
using Avalonia.Markup.Xaml.MarkupExtensions;
using Avalonia.Markup.Xaml.MarkupExtensions.CompiledBindings;
using Avalonia.Markup.Xaml.XamlIl.Runtime;
using Avalonia.Media;
using Avalonia.Media.Imaging;
using Avalonia.Media.Immutable;
using Avalonia.Platform.Storage;
using Avalonia.Threading;
using AvaloniaEdit;
using AvaloniaEdit.Document;
using AvaloniaEdit.TextMate;
using CompiledAvaloniaXaml;
using RuinaModStudio.Models;
using RuinaModStudio.Services;
using RuinaModStudio.StageReview;
using SkiaSharp;
using TextMateSharp.Grammars;

namespace RuinaModStudio.Views;
public partial class MainWindow
{
	private void RecordPage(string page)
	{
		if (!_browsing && page != _currentPage)
		{
			_back.Push(_currentPage);
			_forward.Clear();
		}
		if (!_workspaceTabs.Contains(page))
		{
			_workspaceTabs.Add(page);
		}
	}

	private void ResetTabs()
	{
		_back.Clear();
		_forward.Clear();
		_workspaceTabs.Clear();
		_currentPage = "dashboard";
	}

	private void BrowsePage(bool forward)
	{
		Stack<string> stack = (forward ? _forward : _back);
		string result;
		while (stack.TryPop(out result))
		{
			if (EnabledFeature(result) && !(result == _currentPage))
			{
				(forward ? _back : _forward).Push(_currentPage);
				_browsing = true;
				try
				{
					ShowPage(result);
					break;
				}
				finally
				{
					_browsing = false;
				}
			}
		}
	}

	private static string NavigationLabel(Button button)
	{
		StackPanel obj = button.Content as StackPanel;
		return ((obj == null) ? null : obj.Children.OfType<TextBlock>().FirstOrDefault()?.Text) ?? button.Tag?.ToString() ?? "";
	}

	private void DrawTabs()
	{
		_workspaceTabs.RemoveAll((string x) => !EnabledFeature(x));
		TabStrip.IsVisible = EnabledFeature("tabs");
		OpenTabs.Children.Clear();
		if (!TabStrip.IsVisible)
		{
			return;
		}
		BackPage.IsEnabled = _back.Any((string p) => p != _currentPage && EnabledFeature(p));
		ForwardPage.IsEnabled = _forward.Any((string p) => p != _currentPage && EnabledFeature(p));
		foreach (string page in _workspaceTabs)
		{
			Button button = Navigation.Children.OfType<Button>().FirstOrDefault((Button b) => page.Equals(b.Tag));
			string content = ((button == null) ? page : NavigationLabel(button));
			bool selected = page == _currentPage;
			Button select = new Button
			{
				Content = content,
				FontSize = 12.0,
				FontWeight = (selected ? FontWeight.DemiBold : FontWeight.Normal),
				Padding = new Thickness(10.0, 3.0),
				MinHeight = 29.0,
				Height = 29.0
			};
			select.Classes.Set("primary", selected);
			select.Click += (object? _, RoutedEventArgs _) =>
			{
				if (!selected)
				{
					ShowPage(page);
				}
			};
			OpenTabs.Children.Add(select);
			if (selected)
			{
				Avalonia.Threading.Dispatcher.UIThread.Post(() =>
				{
					select.BringIntoView();
				});
			}
			if (page == "dashboard")
			{
				continue;
			}
			Button button2 = new Button
			{
				Content = "×",
				MinHeight = 29.0,
				Height = 29.0,
				Padding = new Thickness(6.0, 2.0),
				Margin = new Thickness(0.0, 0.0, 5.0, 0.0)
			};
			ToolTip.SetTip(button2, "收起标签，保留未保存的草稿");
			button2.Click += (object? _, RoutedEventArgs _) =>
			{
				int num = _workspaceTabs.IndexOf(page);
				if (num >= 0)
				{
					_workspaceTabs.RemoveAt(num);
					if (selected)
					{
						ShowPage(_workspaceTabs[Math.Max(num - 1, 0)]);
					}
					else
					{
						DrawTabs();
					}
				}
			};
			OpenTabs.Children.Add(button2);
		}
	}

	private bool HandleTabKeys(KeyEventArgs e)
	{
		if (!EnabledFeature("tabs"))
		{
			return false;
		}
		bool flag = e.KeyModifiers == KeyModifiers.Alt;
		if (flag)
		{
			Key key = e.Key;
			bool flag2 = ((key == Key.Left || key == Key.Right) ? true : false);
			flag = flag2;
		}
		if (flag)
		{
			BrowsePage(e.Key == Key.Right);
			return true;
		}
		flag = e.Key == Key.Tab;
		if (flag)
		{
			KeyModifiers keyModifiers = e.KeyModifiers;
			bool flag2 = ((keyModifiers == KeyModifiers.Control || keyModifiers == (KeyModifiers.Control | KeyModifiers.Shift)) ? true : false);
			flag = flag2;
		}
		if (flag && _workspaceTabs.Count > 1)
		{
			int num = _workspaceTabs.IndexOf(_currentPage);
			int num2 = ((e.KeyModifiers == KeyModifiers.Control) ? 1 : (-1));
			ShowPage(_workspaceTabs[(num + num2 + _workspaceTabs.Count) % _workspaceTabs.Count]);
			return true;
		}
		return false;
	}
}
