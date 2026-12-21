using System;
using System.Threading.Tasks;
using Avalonia;
using Avalonia.Controls;
using Avalonia.Interactivity;
using Avalonia.Media;

namespace RuinaModStudio.Views;

internal sealed class StudioPanel : Window
{
	internal StackPanel Body { get; } = new StackPanel
	{
		Spacing = 10.0
	};

	internal WrapPanel Actions { get; } = new WrapPanel();

	internal TextBlock Status { get; } = Note("");

	internal StudioPanel(string title, string intro, double width = 740.0, double height = 610.0)
	{
		Title = title;
		Width = width;
		Height = height;
		MinHeight = 390.0;
		MinWidth = 470.0;
		WindowStartupLocation = WindowStartupLocation.CenterOwner;
		Grid grid = new Grid
		{
			RowDefinitions = new RowDefinitions("Auto,*,Auto,Auto"),
			RowSpacing = 10.0,
			Margin = new Thickness(20.0)
		};
		grid.Children.Add(new StackPanel
		{
			Spacing = 5.0,
			Children = 
			{
				(Control)new TextBlock
				{
					Text = title,
					FontSize = 20.0,
					FontWeight = FontWeight.Bold
				},
				(Control)Note(intro)
			}
		});
		ScrollViewer scrollViewer = new ScrollViewer
		{
			Content = Body
		};
		Grid.SetRow(scrollViewer, 1);
		Grid.SetRow(Status, 2);
		Grid.SetRow(Actions, 3);
		grid.Children.Add(scrollViewer);
		grid.Children.Add(Status);
		grid.Children.Add(Actions);
		Closing += (object? _, WindowClosingEventArgs args) =>
		{
			if (!Actions.IsEnabled)
			{
				args.Cancel = true;
			}
		};
		Content = grid;
	}

	internal static TextBlock Note(string text)
	{
		return new TextBlock
		{
			Text = text,
			TextWrapping = TextWrapping.Wrap,
			Classes = { "muted" }
		};
	}

	internal static Button Command(Panel panel, string label, Action action, bool primary = false)
	{
		Button button = new Button
		{
			Content = label,
			Margin = new Thickness(0.0, 0.0, 6.0, 4.0)
		};
		if (primary)
		{
			button.Classes.Add("primary");
		}
		button.Click += (object? _, RoutedEventArgs _) =>
		{
			action();
		};
		panel.Children.Add(button);
		return button;
	}

	internal Button Run(string label, Func<Task> action, bool primary = false)
	{
		return Command(Actions, label, async () =>
		{
			if (!Actions.IsEnabled)
			{
				return;
			}
			WrapPanel actions = Actions;
			bool isEnabled = (Body.IsEnabled = false);
			actions.IsEnabled = isEnabled;
			try
			{
				await action();
			}
			catch (Exception ex)
			{
				Status.Text = ex.Message;
			}
			finally
			{
				WrapPanel actions2 = Actions;
				isEnabled = (Body.IsEnabled = true);
				actions2.IsEnabled = isEnabled;
			}
		}, primary);
	}

	internal TextBox Field(string title, string value = "", string? hint = null)
	{
		Body.Children.Add(Note(title));
		TextBox textBox = new TextBox
		{
			Text = value,
			PlaceholderText = hint
		};
		Body.Children.Add(textBox);
		return textBox;
	}
}
