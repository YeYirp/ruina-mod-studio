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
	private void MarkFormClean(string category)
	{
		_savedForms[category] = CaptureCurrentTemplate(category, requireActive: false).Fields;
		QueueDraftStatus();
	}

	private void QueueDraftStatus()
	{
		if (!_draftUpdateQueued)
		{
			_draftUpdateQueued = true;
			Avalonia.Threading.Dispatcher.UIThread.Post(() =>
			{
				_draftUpdateQueued = false;
				ShowDraftStatus();
			}, DispatcherPriority.Background);
		}
	}

	private void WatchForms()
	{
		Grid[] array = new Grid[3] { CardEditor, KeypageEditor, PassiveEditor };
		for (int i = 0; i < array.Length; i++)
		{
			foreach (ILogical logicalDescendant in array[i].GetLogicalDescendants())
			{
				if (!(logicalDescendant is CheckBox checkBox))
				{
					if (!(logicalDescendant is TextBox textBox))
					{
						if (!(logicalDescendant is NumericUpDown numericUpDown))
						{
							if (logicalDescendant is ComboBox comboBox)
							{
								comboBox.SelectionChanged += (object? _, SelectionChangedEventArgs _) =>
								{
									QueueDraftStatus();
								};
							}
						}
						else
						{
							numericUpDown.ValueChanged += (object? _, NumericUpDownValueChangedEventArgs _) =>
							{
								QueueDraftStatus();
							};
						}
					}
					else
					{
						textBox.TextChanged += (object? _, TextChangedEventArgs _) =>
						{
							QueueDraftStatus();
						};
					}
				}
				else
				{
					checkBox.IsCheckedChanged += (object? _, RoutedEventArgs _) =>
					{
						QueueDraftStatus();
					};
				}
			}
		}
	}

	private bool FormChanged(string category)
	{
		if (!_savedForms.TryGetValue(category, out Dictionary<string, string> baseline))
		{
			return false;
		}
		if (category == "Card" && DiceOrderChanged)
		{
			return true;
		}
		return CaptureCurrentTemplate(category, requireActive: false).Fields.Any((KeyValuePair<string, string> pair) => pair.Key != "Kind" && baseline.GetValueOrDefault(pair.Key) != pair.Value);
	}

	private Task<bool> CanDiscardFormAsync(string category)
	{
		if (FormChanged(category))
		{
			return ConfirmAsync("表单未保存", "当前表单有未写入项目的修改。放弃这些修改吗？", "放弃修改");
		}
		return Task.FromResult(result: true);
	}

	private async Task<bool> CanSelectAsync(string category, ListBox list, SelectionChangedEventArgs args)
	{
		if (_restoringSelection)
		{
			return false;
		}
		bool flag = _reloadingList;
		if (!flag)
		{
			flag = await CanDiscardFormAsync(category);
		}
		if (flag)
		{
			return true;
		}
		_restoringSelection = true;
		try
		{
			list.SelectedItem = args.RemovedItems.OfType<EditorItem>().FirstOrDefault();
		}
		finally
		{
			_restoringSelection = false;
		}
		return false;
	}

	private async void NewForm_Click(object? sender, RoutedEventArgs e)
	{
		string category = default;
		int num;
		if (sender is Button button)
		{
			object tag = button.Tag;
			category = tag as string;
			num = ((category != null) ? 1 : 0);
		}
		else
		{
			num = 0;
		}
		bool flag = num == 0;
		if (!flag)
		{
			flag = !(await CanDiscardFormAsync(category));
		}
		if (!flag)
		{
			switch (category)
			{
			case "Card":
				NewCard_Click(null, e);
				break;
			case "Keypage":
				NewKeypage_Click(null, e);
				break;
			case "Passive":
				NewPassive_Click(null, e);
				break;
			}
		}
	}
}
