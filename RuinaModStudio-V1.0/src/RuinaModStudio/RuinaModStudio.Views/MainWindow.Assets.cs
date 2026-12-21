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
	private void ClearPreview()
	{
		Button editPicture = EditPicture;
		Button editWave = EditWave;
		bool flag = (EditMotion.IsEnabled = false);
		bool isEnabled = (editWave.IsEnabled = flag);
		editPicture.IsEnabled = isEnabled;
		AssetPreview.Source = null;
		_preview?.Dispose();
		_preview = null;
		AssetInfo.Text = "选择文件查看信息";
	}

	private async void RefreshAssets()
	{
		string selected = _pendingAsset;
		_pendingAsset = null;
		AssetList.Items.Clear();
		AssetSummary.Text = "";
		ClearPreview();
		ModProject project = _project;
		if (project == null)
		{
			return;
		}
		try
		{
			string root = ModProjectService.ProjectPath(project, "Resource");
			if (!Directory.Exists(root))
			{
				return;
			}
			string[] array = await Task.Run(() => (from x in ModProjectService.EnumerateProjectFiles(root)
				select System.IO.Path.GetRelativePath(project.RootPath, x)).Order(StringComparer.OrdinalIgnoreCase).ToArray());
			if (project == _project)
			{
				AssetList.Items.Clear();
				string[] array2 = array;
				foreach (string value in array2)
				{
					AssetList.Items.Add(value);
				}
				if (selected != null && array.Contains(selected))
				{
					AssetList.SelectedItem = selected;
					AssetList.ScrollIntoView(selected);
				}
				AssetSummary.Text = $"{array.Length} 个资源文件";
			}
		}
		catch (Exception ex)
		{
			SetStatus("扫描资源失败：" + ex.Message);
		}
	}

	private void RefreshAssets_Click(object? sender, RoutedEventArgs e)
	{
		RefreshAssets();
	}

	private void AssetList_SelectionChanged(object? sender, SelectionChangedEventArgs e)
	{
		ClearPreview();
		if (_project == null || !(AssetList.SelectedItem is string text))
		{
			return;
		}
		try
		{
			string text2 = ModProjectService.ProjectPath(_project, text);
			FileInfo fileInfo = new FileInfo(text2);
			AssetInfo.Text = $"{text}\n{(double)fileInfo.Length / 1024.0:N1} KB";
			EditMotion.IsEnabled = fileInfo.Name.Equals("ModInfo.xml", StringComparison.OrdinalIgnoreCase);
			EditWave.IsEnabled = fileInfo.Extension.Equals(".wav", StringComparison.OrdinalIgnoreCase);
			bool flag;
			switch (fileInfo.Extension.ToLowerInvariant())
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
				return;
			}
			if (fileInfo.Length > 33554432)
			{
				AssetInfo.Text += "\n超过 32 MB，已跳过预览。";
				return;
			}
			using FileStream stream = File.OpenRead(text2);
			EditPicture.IsEnabled = true;
			_preview = Bitmap.DecodeToWidth(stream, 540);
			AssetPreview.Source = _preview;
		}
		catch (Exception ex)
		{
			SetStatus("预览失败：" + ex.Message);
		}
	}

	private void UseArtwork_Click(object? sender, RoutedEventArgs e)
	{
		string text = AssetList.SelectedItem as string;
		bool flag = text == null || !string.Equals(System.IO.Path.GetDirectoryName(text), System.IO.Path.Combine("Resource", "CombatPageArtwork"), StringComparison.OrdinalIgnoreCase);
		if (!flag)
		{
			bool flag2;
			switch (System.IO.Path.GetExtension(text).ToLowerInvariant())
			{
			case ".png":
			case ".jpg":
			case ".jpeg":
			case ".webp":
			case ".bmp":
				flag2 = true;
				break;
			default:
				flag2 = false;
				break;
			}
			flag = !flag2;
		}
		if (flag)
		{
			SetStatus("请选择 Resource/CombatPageArtwork 下的插图。");
			return;
		}
		CardArtwork.Text = System.IO.Path.GetFileName(text);
		ShowPage("cards");
		SetStatus("已填入插图文件名，保存书页后生效。");
	}

	private async void ImportAssets_Click(object? sender, RoutedEventArgs e)
	{
		ModProject project = _project;
		if (project == null)
		{
			SetStatus("请先打开项目。");
			return;
		}
		try
		{
			try
			{
				string[] sources;
				if (sender == FolderAssets)
				{
					string text = await PickFolderAsync("选择素材来源，只取当前目录的图片和声音");
					if (text == null)
					{
						return;
					}
					sources = Directory.EnumerateFiles(text).Where((string f) =>
					{
						switch (System.IO.Path.GetExtension(f).ToLowerInvariant())
						{
						case ".png":
						case ".jpg":
						case ".jpeg":
						case ".wav":
						case ".ogg":
						case ".mp3":
							return true;
						default:
							return false;
						}
					}).Order()
						.ToArray();
					if (sources.Length != 0)
					{
						goto IL_0243;
					}
					SetStatus("该目录没有可导入的图片或声音。");
					return;
				}
				IReadOnlyList<IStorageFile> readOnlyList = await StorageProvider.OpenFilePickerAsync(new FilePickerOpenOptions
				{
					Title = "导入资源（同名文件将跳过）",
					AllowMultiple = true
				});
				if (readOnlyList.Count == 0)
				{
					return;
				}
				sources = readOnlyList.Select((IStorageFile f) => f.TryGetLocalPath() ?? throw new IOException("无法访问 " + f.Name + " 的本地路径。")).ToArray();
				goto IL_0243;
				IL_0243:
				string root = ModProjectService.ProjectPath(project, "Resource");
				ModProjectService.RequireWritableDestination(root);
				Directory.CreateDirectory(root);
				IStorageProvider storageProvider = StorageProvider;
				string text2 = (await storageProvider.OpenFolderPickerAsync(new FolderPickerOpenOptions
				{
					Title = $"已选 {sources.Length} 个文件。选择当前项目 Resource 或其子目录",
					SuggestedStartLocation = await StorageProvider.TryGetFolderFromPathAsync(root)
				})).FirstOrDefault()?.TryGetLocalPath();
				if (text2 == null)
				{
					goto end_IL_00a3;
				}
				string relativePath = System.IO.Path.GetRelativePath(root, text2);
				string safe = ((relativePath == ".") ? root : ModProjectService.ProjectPath(project, "Resource", relativePath));
				StudioPanel panel = new StudioPanel("核对资源", $"收到 {sources.Length} 个文件。导入到 {safe}，同名文件跳过。数量不符时请取消，改用「按文件夹导入」。", 730.0, 520.0);
				panel.Body.Children.Add(new ListBox
				{
					Height = 285.0,
					ItemsSource = sources.Select((string f) => (File.Exists(System.IO.Path.Combine(safe, System.IO.Path.GetFileName(f))) ? "[已有] " : "") + System.IO.Path.GetFileName(f)).ToArray()
				});
				StudioPanel.Command(panel.Actions, "确认导入", () =>
				{
					panel.Close(true);
				}, primary: true);
				StudioPanel.Command(panel.Actions, "取消", () =>
				{
					panel.Close(false);
				});
				if (!(await panel.ShowDialog<bool>(this)) || _project != project)
				{
					goto end_IL_00a3;
				}
				SetBusy(busy: true);
				try
				{
					(int, int) tuple = await Task.Run(() => _service.ImportFiles(project, safe, sources));
					InvalidateChecks();
					SetStatus($"选择 {sources.Length} 个资源，导入 {tuple.Item1} 个，跳过 {tuple.Item2} 个。");
				}
				finally
				{
					SetBusy(busy: false);
				}
				goto end_IL_007d;
				end_IL_00a3:;
			}
			catch (Exception ex)
			{
				await ShowErrorAsync("导入资源失败", ex.Message);
				goto end_IL_007d;
			}
			end_IL_007d:;
		}
		finally
		{
			RefreshAssets();
			await RefreshStatsAsync();
		}
	}

	private async void CreateCostume_Click(object? sender, RoutedEventArgs e)
	{
		ModProject project = _project;
		if (project == null)
		{
			SetStatus("请先打开项目。");
			return;
		}
		try
		{
			if (XmlDirty)
			{
				throw new IOException("请先处理 XML 草稿。");
			}
			StudioPanel panel = new StudioPanel("新建角色外观", "生成 ModInfo.xml 和 ClothCustom 目录。默认使用含头部的完整人物图，可在动作页调整。", 680.0, 425.0);
			TextBox name = panel.Field("外观名（核心书页的 CharacterSkin）");
			panel.Body.Children.Add(StudioPanel.Note("可选含下列 8 张 512 × 512 透明 PNG 的目录，也可以先建模板。每张以动作名命名。\n" + string.Join("、", MotionFrame.Standard)));
			StudioPanel.Command(panel.Actions, "从动作目录创建", () =>
			{
				panel.Close(1);
			}, primary: true);
			StudioPanel.Command(panel.Actions, "建空白模板", () =>
			{
				panel.Close(2);
			});
			StudioPanel.Command(panel.Actions, "取消", () =>
			{
				panel.Close(0);
			});
			int choice = await panel.ShowDialog<int>(this);
			string text;
			switch (choice)
			{
			case 0:
				return;
			case 1:
				text = await PickFolderAsync("选择含八张 PNG 的动作目录");
				break;
			default:
				text = null;
				break;
			}
			string text2 = text;
			if (choice == 1 && text2 == null)
			{
				return;
			}
			string text3 = _service.NewSkin(project, (name.Text ?? "").Trim(), text2);
			RefreshAssets();
			InvalidateChecks();
			SetStatus("已创建 " + text3);
			await MotionAsync(text3);
		}
		catch (Exception ex)
		{
			await ShowErrorAsync("新建外观失败", ex.Message);
		}
	}

	private async void ProjectCover_Click(object? sender, RoutedEventArgs e)
	{
		ModProject project = _project;
		if (project == null)
		{
			SetStatus("请先打开项目。");
			return;
		}
		try
		{
			if (XmlDirty)
			{
				throw new IOException("请先处理 XML 草稿。");
			}
			string dest = _service.CoverFile(project);
			string source = (await StorageProvider.OpenFilePickerAsync(new FilePickerOpenOptions
			{
				Title = "选择项目封面",
				AllowMultiple = false,
				FileTypeFilter = new _003C_003Ez__ReadOnlySingleElementList<FilePickerFileType>(new FilePickerFileType("封面图片")
				{
					Patterns = new _003C_003Ez__ReadOnlyArray<string>(new string[3] { "*.jpg", "*.jpeg", "*.png" })
				})
			})).FirstOrDefault()?.TryGetLocalPath();
			if (source == null || !(await ConfirmAsync("更换项目封面", $"将 {System.IO.Path.GetFileName(source)} 按目标格式写入 {dest}。已有封面可通过项目撤销恢复。", "写入封面")))
			{
				return;
			}
			_service.SetCover(project, source, dest);
			InvalidateChecks();
			RefreshAssets();
			await RefreshStatsAsync();
			SetStatus("项目封面已写入 " + dest);
		}
		catch (Exception ex)
		{
			await ShowErrorAsync("封面未更换", ex.Message);
		}
	}
}
