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
	private static NumericUpDown Param(Panel group, string title, decimal value, decimal max, decimal min = 0m)
	{
		NumericUpDown numericUpDown = new NumericUpDown
		{
			Width = 136.0,
			Minimum = min,
			Maximum = max,
			Value = value
		};
		group.Children.Add(new StackPanel
		{
			Spacing = 4.0,
			Margin = new Thickness(0.0, 0.0, 10.0, 7.0),
			Children = 
			{
				(Control)StudioPanel.Note(title),
				(Control)numericUpDown
			}
		});
		return numericUpDown;
	}

	private static void ShowBitmap(Image image, byte[]? preview)
	{
		IDisposable obj = image.Source as IDisposable;
		image.Source = ((preview == null) ? null : new Bitmap(new MemoryStream(preview, writable: false)));
		obj?.Dispose();
	}

	private static string NewAsset(string original, TextBox box, string ext)
	{
		string text = (box.Text ?? "").Trim();
		if (text == "" || ModProjectService.SafeName(text) != text)
		{
			throw new InvalidOperationException("请填写有效的文件名，不含路径和扩展名。");
		}
		string text2 = System.IO.Path.Combine(System.IO.Path.GetDirectoryName(original), text + ext);
		ModProjectService.RequireWritableDestination(text2);
		if (File.Exists(text2))
		{
			throw new IOException("同名文件已存在，请给副本换一个名字。");
		}
		return text2;
	}

	private async void Media_Click(object? sender, RoutedEventArgs e)
	{
		if (_project == null || !(AssetList.SelectedItem is string text))
		{
			SetStatus("请先选择要编辑的资源。");
			return;
		}
		try
		{
			string path = ModProjectService.ProjectPath(_project, text);
			if (sender == EditPicture)
			{
				await PictureAsync(path);
			}
			else if (sender == EditWave)
			{
				await AudioAsync(path);
			}
			else if (sender == EditMotion)
			{
				await MotionAsync(path);
			}
		}
		catch (Exception ex)
		{
			await ShowErrorAsync("无法处理资源", ex.Message);
		}
	}

	[DllImport("winmm.dll", CharSet = CharSet.Unicode, EntryPoint = "PlaySoundW", ExactSpelling = true)]
	private static extern bool PlaySound(string? file, nint module, uint flags);

	private async Task AudioAsync(string path)
	{
		WaveClip source = await Task.Run(() => WaveClip.Open(path));
		WaveClip tail = null;
		StudioPanel panel = new StudioPanel("音频处理", $"{System.IO.Path.GetFileName(path)}     {source.Rate} Hz    ·    {source.Channels} 声道    ·    {source.Duration:N1} 毫秒", 780.0, 695.0);
		Image image = new Image
		{
			Height = 160.0
		};
		panel.Body.Children.Add(image);
		ShowBitmap(image, source.Waveform());
		WrapPanel wrapPanel = new WrapPanel();
		panel.Body.Children.Add(wrapPanel);
		NumericUpDown start = Param(wrapPanel, "开始（毫秒）", 0m, source.Duration);
		NumericUpDown end = Param(wrapPanel, "结束（毫秒）", source.Duration, source.Duration);
		NumericUpDown volume = Param(wrapPanel, "音量 %", 100m, 300m);
		NumericUpDown loops = Param(wrapPanel, "重复次数", 1m, 20m, 1m);
		NumericUpDown fadeIn = Param(wrapPanel, "淡入（毫秒）", 0m, source.Duration);
		NumericUpDown fadeOut = Param(wrapPanel, "淡出（毫秒）", 0m, source.Duration);
		TextBlock suffix = StudioPanel.Note("拼接片段将在尾部播放一次。");
		panel.Body.Children.Add(suffix);
		Func<WaveOptions> options = WaveOptions(panel, EnabledFeature("waveConvert"));
		TextBox name = panel.Field("另存为 WAV", System.IO.Path.GetFileNameWithoutExtension(path) + "-副本");
		string temp = System.IO.Path.Combine(UserDataFile.StudioDirectory, "Temp", Guid.NewGuid().ToString("N") + ".wav");
		bool playing = false;
		panel.Closed += (object? _, EventArgs _) =>
		{
			Stop();
			ShowBitmap(image, null);
			try
			{
				if (File.Exists(temp))
				{
					File.Delete(temp);
				}
			}
			catch (IOException)
			{
			}
		};
		panel.Run("拼接 WAV", async () =>
		{
			string file = (await panel.StorageProvider.OpenFilePickerAsync(new FilePickerOpenOptions
			{
				AllowMultiple = false,
				Title = "选择末尾拼接的 WAV"
			})).FirstOrDefault()?.TryGetLocalPath();
			if (file != null)
			{
				tail = await Task.Run(() => WaveClip.Open(file).ConvertTo(source.Rate, source.Channels));
				suffix.Text = "末尾拼接 " + System.IO.Path.GetFileName(file);
			}
		});
		StudioPanel.Command(panel.Actions, "移除拼接", () =>
		{
			suffix.Text = "不追加片段。";
			tail = null;
		});
		panel.Run("更新波形", () =>
		{
			Render();
			return Task.CompletedTask;
		});
		if (EnabledFeature("wavePlayback"))
		{
			panel.Run("试听", () =>
			{
				Stop();
				UserDataFile.Write(temp, Render().Write);
				if (!PlaySound(temp, IntPtr.Zero, 131075u))
				{
					throw new IOException("无法播放 WAV，请检查音频输出。");
				}
				playing = true;
				return Task.CompletedTask;
			});
		}
		if (EnabledFeature("wavePlayback"))
		{
			StudioPanel.Command(panel.Actions, "停止", Stop);
		}
		panel.Run("另存副本", () =>
		{
			string text = NewAsset(path, name, ".wav");
			WaveClip clip = Render();
			UserDataFile.Write(text, (Stream s) =>
			{
				clip.WriteAs(s, options().Format);
			}, overwrite: false);
			InvalidateChecks();
			panel.Status.Text = "已保存 " + text;
			RefreshAssets();
			return Task.CompletedTask;
		}, primary: true);
		await panel.ShowDialog(this);
		WaveClip Render()
		{
			WaveClip clip = source.Edit(start.Value.GetValueOrDefault(), end.Value ?? source.Duration, (int)(volume.Value ?? 100m), fadeIn.Value.GetValueOrDefault(), fadeOut.Value.GetValueOrDefault(), (int)(loops.Value ?? 1m), tail);
			clip = options().Convert(clip);
			ShowBitmap(image, clip.Waveform());
			panel.Status.Text = $"输出 {clip.Duration:N1} 毫秒";
			return clip;
		}
		void Stop()
		{
			if (playing)
			{
				PlaySound(null, IntPtr.Zero, 0u);
				playing = false;
			}
		}
	}
}
