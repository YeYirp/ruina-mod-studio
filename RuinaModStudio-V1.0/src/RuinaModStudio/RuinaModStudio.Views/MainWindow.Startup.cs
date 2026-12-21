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
	private void ReleaseGrammars()
	{
		_codeGrammar?.Dispose();
		_xmlGrammar?.Dispose();
		_codeGrammar = (_xmlGrammar = null);
		_grammarsInstalled = false;
	}

	public MainWindow()
		: this(reopen: true)
	{
	}

	private MainWindow(bool reopen)
	{
		InitializeComponent();
		_service.CreateBackups = _settings.CreateBackups;
		LoadSettingsIntoUi();
		ApplyEditorPreferences();
		LibraryPathText.Text = _templateService.RootDirectory;
		if (reopen && _settings.ReopenLastProject && Directory.Exists(_settings.LastProjectPath) && !ModProjectService.IsProtectedSource(_settings.LastProjectPath) && File.Exists(System.IO.Path.Combine(_settings.LastProjectPath, "StageModInfo.xml")))
		{
			try
			{
				_project = _service.Open(_settings.LastProjectPath);
			}
			catch
			{
			}
		}
		ConnectCardPreview();
		ConnectRules();
		ConnectStory();
		ConnectCatalog();
		ConnectWorkspace();
		Activated += (object? _, EventArgs _) =>
		{
			if (_originalCommands.Count > 0 || _originalLabels.Count > 0 || _accentFromPlugin)
			{
				RefreshExtensions();
			}
		};
		ConnectDock();
		ResetWorkspace();
		RefreshFeatureVisibility();
		if (_project != null)
		{
			Loaded += (object? _, RoutedEventArgs _) =>
			{
				_ = TryOfferDraftRestoreAsync();
			};
		}
	}

	private void InstallEditorGrammars()
	{
		if (_grammarsInstalled || !EnabledFeature("highlight"))
		{
			return;
		}
		_grammarsInstalled = true;
		try
		{
			XmlSourceEditor.Options.EnableHyperlinks = false;
			RegistryOptions registryOptions = new RegistryOptions(ThemeName.DarkPlus);
			((TextMate.Installation)(_codeGrammar = CodePreviewEditor.InstallTextMate(registryOptions))).SetGrammar(registryOptions.GetScopeByLanguageId(registryOptions.GetLanguageByExtension(".cs").Id));
			RegistryOptions registryOptions2 = new RegistryOptions(ThemeName.DarkPlus);
			((TextMate.Installation)(_xmlGrammar = XmlSourceEditor.InstallTextMate(registryOptions2))).SetGrammar(registryOptions2.GetScopeByLanguageId(registryOptions2.GetLanguageByExtension(".xml").Id));
		}
		catch
		{
			ReleaseGrammars();
		}
	}

	private async Task<IStorageFolder?> WorkspaceStartAsync()
	{
		return await StorageProvider.TryGetFolderFromPathAsync(UserDataFile.WorkspaceDirectory);
	}

	private async Task<string?> PickFolderAsync(string title)
	{
		IStorageProvider storageProvider = StorageProvider;
		return (await storageProvider.OpenFolderPickerAsync(new FolderPickerOpenOptions
		{
			Title = title,
			AllowMultiple = false,
			SuggestedStartLocation = await WorkspaceStartAsync()
		})).FirstOrDefault()?.TryGetLocalPath();
	}

	private async Task<string?> PickFileAsync(string title, params FilePickerFileType[] types)
	{
		IStorageProvider storageProvider = StorageProvider;
		return (await storageProvider.OpenFilePickerAsync(new FilePickerOpenOptions
		{
			Title = title,
			AllowMultiple = false,
			FileTypeFilter = types,
			SuggestedStartLocation = await WorkspaceStartAsync()
		})).FirstOrDefault()?.TryGetLocalPath();
	}

	private async Task<string?> SaveFileAsync(string title, string suggested, string extension, bool backup = false)
	{
		IStorageProvider storageProvider = StorageProvider;
		return (await storageProvider.SaveFilePickerAsync(new FilePickerSaveOptions
		{
			Title = title,
			SuggestedFileName = suggested + extension,
			DefaultExtension = extension.TrimStart('.'),
			FileTypeChoices = new _003C_003Ez__ReadOnlySingleElementList<FilePickerFileType>(new FilePickerFileType(extension)
			{
				Patterns = new _003C_003Ez__ReadOnlySingleElementList<string>("*" + extension)
			}),
			SuggestedStartLocation = await StorageProvider.TryGetFolderFromPathAsync(PortableLayout.Ensure(backup ? PortableLayout.Backups : PortableLayout.Exports))
		}))?.TryGetLocalPath();
	}

	private async void NewProject_Click(object? sender, RoutedEventArgs e)
	{
		if (!(await CanReplaceWorkspaceAsync()))
		{
			return;
		}
		string text = await PickFolderAsync("选择新 Mod 的存放位置");
		if (text == null)
		{
			return;
		}
		try
		{
			ModProjectService.RequireWritableDestination(text);
			ModProject modProject = await new CreateProjectWindow(text, _settings.DefaultModLanguage).ShowDialog<ModProject>(this);
			if (modProject == null)
			{
				return;
			}
			_project = modProject;
			ResetWorkspace();
			SetStatus("项目已创建。");
		}
		catch (Exception ex)
		{
			await ShowErrorAsync("创建项目失败", ex.Message);
		}
	}

	private async void OpenProject_Click(object? sender, RoutedEventArgs e)
	{
		if (!(await CanReplaceWorkspaceAsync()))
		{
			return;
		}
		string text = await PickFolderAsync("选择 Mod 根目录（包含 StageModInfo.xml）");
		if (text != null)
		{
			try
			{
				await OpenForEditingAsync(text);
			}
			catch (Exception ex)
			{
				await ShowErrorAsync("打开项目失败", ex.Message);
			}
		}
	}

	private async Task OpenForEditingAsync(string folder)
	{
		if (ModProjectService.IsProtectedSource(folder))
		{
			string parent = UserDataFile.WorkspaceDirectory;
			if (!(await ConfirmAsync("保护原始 MOD", "这是工坊文件或官方示例。将在以下位置创建独立工作副本，原件保持不变。\n" + parent, "创建副本")))
			{
				return;
			}
			SetBusy(busy: true);
			try
			{
				SetStatus("正在创建独立工作副本…");
				_project = await _service.CreateWorkingCopyAsync(folder, parent);
				ResetWorkspace();
				SetStatus("正在编辑独立副本 · " + _project.RootPath);
				return;
			}
			finally
			{
				SetBusy(busy: false);
			}
		}
		try
		{
			ModProject modProject = _service.Open(folder);
			if (string.Equals(_project?.RootPath, modProject.RootPath, StringComparison.OrdinalIgnoreCase))
			{
				_service.ClearHistory(modProject);
			}
			_project = modProject;
			ResetWorkspace();
			SetStatus("项目已打开。");
			_ = TryOfferDraftRestoreAsync();
		}
		catch (XmlException)
		{
			_project = new ModProject
			{
				RootPath = System.IO.Path.GetFullPath(folder),
				Title = System.IO.Path.GetFileName(folder)
			};
			ResetWorkspace();
			RunChecks_Click(null, new RoutedEventArgs());
		}
	}

	private async void ImportZip_Click(object? sender, RoutedEventArgs e)
	{
		if (!(await CanReplaceWorkspaceAsync()))
		{
			return;
		}
		string zip = await PickFileAsync("选择 Mod ZIP", new FilePickerFileType("ZIP archive")
		{
			Patterns = new _003C_003Ez__ReadOnlySingleElementList<string>("*.zip")
		});
		if (zip == null)
		{
			return;
		}
		string folder = await PickFolderAsync("选择空文件夹作为 ZIP 导入位置");
		if (folder == null)
		{
			return;
		}
		try
		{
			SetBusy(busy: true);
			SetStatus("正在检查并导入 ZIP…");
			await _service.ExtractZipAsync(zip, folder);
			_project = _service.Open(folder);
			ResetWorkspace();
			SetStatus("Mod ZIP 导入完成。");
		}
		catch (Exception ex)
		{
			SetStatus("导入失败。");
			await ShowErrorAsync("导入失败", ex.Message);
		}
		finally
		{
			SetBusy(busy: false);
		}
	}
}
