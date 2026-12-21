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
	private void ConnectCardPreview()
	{
		Hotspot(CardPreviewName, "编辑名称", () =>
		{
			CardName.Focus();
			CardName.SelectAll();
		});
		Hotspot(CardPreviewCost, "编辑光芒消耗", () =>
		{
			CardCost.Focus();
		});
		Hotspot(PreviewArtworkButton, "选择或导入插图", () =>
		{
			ChooseArtwork_Click(null, new RoutedEventArgs());
		});
		Hotspot(CardPreviewDice, "编辑骰子", () =>
		{
			EditDice_Click(null, new RoutedEventArgs());
		});
		Hotspot(CardPreviewEffect, "编辑使用时效果", () =>
		{
			if (EnabledFeature("presets"))
			{
				PickPagePreset_Click(null, new RoutedEventArgs());
			}
			else if (CardScript.IsVisible)
			{
				CardScript.Focus();
			}
			else
			{
				SetStatus("请先在功能管理中心开启效果预设或手填脚本类名。");
			}
		});
		static void Hotspot(Control target, string hint, Action click)
		{
			ToolTip.SetTip(target, hint);
			target.Cursor = new Cursor(StandardCursorType.Hand);
			target.Tapped += (object? _, TappedEventArgs _) =>
			{
				click();
			};
		}
	}

	internal static string CopyCardArtwork(ModProject project, string source)
	{
		ModProjectService.RequireWritableDestination(project.RootPath);
		string path = ModProjectService.ProjectPath(project, "Resource", "CombatPageArtwork");
		string extension = System.IO.Path.GetExtension(source);
		bool flag;
		switch (extension.ToLowerInvariant())
		{
		case ".png":
		case ".jpg":
		case ".jpeg":
		case ".webp":
		case ".bmp":
			flag = true;
			break;
		default:
			flag = false;
			break;
		}
		if (!flag)
		{
			throw new InvalidDataException("请选择 PNG、JPEG、WebP 或 BMP 图片。");
		}
		string text = ModProjectService.ProjectPath(project, "Resource", "CombatPageArtwork", System.IO.Path.GetFileName(source));
		if (string.Equals(System.IO.Path.GetFullPath(source), text, OperatingSystem.IsWindows() ? StringComparison.OrdinalIgnoreCase : StringComparison.Ordinal))
		{
			return System.IO.Path.GetFileName(text);
		}
		Directory.CreateDirectory(path);
		int num = 2;
		while (File.Exists(text) || Directory.Exists(text))
		{
			text = ModProjectService.ProjectPath(project, "Resource", "CombatPageArtwork", $"{System.IO.Path.GetFileNameWithoutExtension(source)}-{num}{extension}");
			num++;
		}
		FileStream stream = File.OpenRead(source);
		try
		{
			UserDataFile.Write(text, (Stream output) =>
			{
				stream.CopyTo(output);
			}, overwrite: false);
			return System.IO.Path.GetFileName(text);
		}
		finally
		{
			if (stream != null)
			{
				((IDisposable)stream).Dispose();
			}
		}
	}

	private async void ChooseArtwork_Click(object? sender, RoutedEventArgs e)
	{
		ModProject project = _project;
		if (project == null)
		{
			SetStatus("请先打开项目。");
		}
		else
		{
			if (_busy)
			{
				return;
			}
			try
			{
				string text = ModProjectService.ProjectPath(project, "Resource", "CombatPageArtwork");
				IStorageProvider storageProvider = StorageProvider;
				string path = (await storageProvider.OpenFilePickerAsync(new FilePickerOpenOptions
				{
					Title = "选择插图，外部图片会复制到工程，同名文件会自动改名",
					SuggestedStartLocation = await StorageProvider.TryGetFolderFromPathAsync(Directory.Exists(text) ? text : project.RootPath),
					FileTypeFilter = new _003C_003Ez__ReadOnlySingleElementList<FilePickerFileType>(new FilePickerFileType("书页插图")
					{
						Patterns = new _003C_003Ez__ReadOnlyArray<string>(new string[5] { "*.png", "*.jpg", "*.jpeg", "*.bmp", "*.webp" })
					})
				})).FirstOrDefault()?.TryGetLocalPath();
				if (path == null || project != _project)
				{
					return;
				}
				SetBusy(busy: true);
				try
				{
					string name = await Task.Run(() =>
					{
						using FileStream stream = File.OpenRead(path);
						using (Bitmap.DecodeToWidth(stream, 360))
						{
							return CopyCardArtwork(project, path);
						}
					});
					CardArtwork.Text = name;
					UpdateCardPreview();
					InvalidateChecks();
					await RefreshStatsAsync();
					SetStatus("工程插图已就绪 · " + name + "。保存书页后生效。");
				}
				finally
				{
					SetBusy(busy: false);
				}
			}
			catch (Exception ex)
			{
				await ShowErrorAsync("无法选择书页插图", ex.Message);
			}
		}
	}
}
