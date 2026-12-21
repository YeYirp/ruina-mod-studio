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
	private Task<bool> CanReplaceCodeAsync()
	{
		if (CodeDirty)
		{
			return ConfirmAsync("替换 C# 草稿", "有未保存的代码，确定替换吗？", "替换");
		}
		return Task.FromResult(result: true);
	}

	private void SetCode(string? path, string text)
	{
		_currentCodePath = path;
		_originalCode = ((path == null) ? "" : text);
		CodePreviewEditor.Text = text;
		CodeLocation.Text = path ?? "未命名草稿";
		ShowDraftStatus();
	}

	private async void GenerateCode_Click(object? sender, RoutedEventArgs e)
	{
		if (await CanReplaceCodeAsync())
		{
			var (text, text2) = CodeTemplateService.Generate(Selected(CodeTemplate), CodeClassName.Text ?? "", (int)(CodeValue.Value ?? 1m), Selected(CodeDiceType));
			SetCode(null, text2);
			SetStatus("已生成 " + text + "，未更改书页或被动表单。");
		}
	}

	private async void LinkCode_Click(object? sender, RoutedEventArgs e)
	{
		string[] array = (from match in Regex.Matches(CodePreviewEditor.Text, "(?m)^[ \\t]*(?:(?:public|sealed|internal|partial)[ \\t]+)*class[ \\t]+((?:PassiveAbility_|DiceCardSelfAbility_)\\w+)\\b")
			select match.Groups[1].Value).Distinct().ToArray();
		if (array.Length != 1)
		{
			SetStatus("代码中应有且仅有一个 PassiveAbility_ 或 DiceCardSelfAbility_ 类。");
			return;
		}
		string name = array[0];
		bool passive = name.StartsWith("PassiveAbility_", StringComparison.Ordinal);
		TextBox script = (passive ? PassiveScript : CardScript);
		string target = (passive ? "被动" : "战斗书页");
		string value = (passive ? PassiveId.Text : CardId.Text);
		bool flag = !string.IsNullOrWhiteSpace(script.Text) && script.Text != name;
		if (flag)
		{
			flag = !(await ConfirmAsync("替换脚本", $"将{target} {value} 的脚本从 {script.Text} 改为 {name}？", "替换"));
		}
		if (!flag)
		{
			script.Text = name;
			ShowPage(passive ? "passives" : "cards");
			script.Focus();
			SetStatus($"已把 {name} 填入{target}草稿，保存表单后生效。");
		}
	}

	private async void OpenCode_Click(object? sender, RoutedEventArgs e)
	{
		if (_project == null)
		{
			SetStatus("请先打开项目。");
		}
		else
		{
			if (!(await CanReplaceCodeAsync()))
			{
				return;
			}
			try
			{
				string text = await PickFileAsync("打开当前项目中的 C# 源码", new FilePickerFileType("C#")
				{
					Patterns = new _003C_003Ez__ReadOnlySingleElementList<string>("*.cs")
				});
				if (text == null)
				{
					return;
				}
				text = ModProjectService.ProjectPath(_project, System.IO.Path.GetRelativePath(_project.RootPath, text));
				if (!text.EndsWith(".cs", StringComparison.OrdinalIgnoreCase))
				{
					throw new InvalidDataException("请选择 .cs 文件。");
				}
				SetCode(text, File.ReadAllText(text));
				ShowPage("code");
			}
			catch (Exception ex)
			{
				await ShowErrorAsync("打开源码失败", ex.Message);
			}
		}
	}

	private async void SaveCode_Click(object? sender, RoutedEventArgs e)
	{
		await SaveCodeAsync(saveAs: false);
	}

	private async void SaveCodeAs_Click(object? sender, RoutedEventArgs e)
	{
		await SaveCodeAsync(saveAs: true);
	}

	private async Task SaveCodeAsync(bool saveAs)
	{
		try
		{
			string text = CodePreviewEditor.Text;
			if (string.IsNullOrWhiteSpace(text))
			{
				SetStatus("请先生成或填写 C# 源码。");
				return;
			}
			ModProject project = _project;
			string text2 = (saveAs ? null : _currentCodePath);
			if (text2 == null)
			{
				IStorageFolder suggestedStartLocation = null;
				if (project != null)
				{
					string text3 = ModProjectService.ProjectPath(project, "Code");
					ModProjectService.RequireWritableDestination(text3);
					Directory.CreateDirectory(text3);
					suggestedStartLocation = await StorageProvider.TryGetFolderFromPathAsync(text3);
				}
				string value = Regex.Match(text, "\\bclass\\s+([\\w]+)").Groups[1].Value;
				string suggestedFileName = ((_currentCodePath != null) ? System.IO.Path.GetFileName(_currentCodePath) : (((value.Length == 0) ? "CustomEffect" : ModProjectService.SafeName(value)) + ".cs"));
				text2 = (await StorageProvider.SaveFilePickerAsync(new FilePickerSaveOptions
				{
					Title = "保存 C# 源码",
					SuggestedFileName = suggestedFileName,
					SuggestedStartLocation = suggestedStartLocation,
					DefaultExtension = "cs",
					FileTypeChoices = new _003C_003Ez__ReadOnlySingleElementList<FilePickerFileType>(new FilePickerFileType("C#")
					{
						Patterns = new _003C_003Ez__ReadOnlySingleElementList<string>("*.cs")
					})
				}))?.TryGetLocalPath();
				if (text2 == null || project != _project)
				{
					return;
				}
				if (!text2.EndsWith(".cs", StringComparison.OrdinalIgnoreCase))
				{
					throw new InvalidDataException("请使用 .cs 扩展名，避免覆盖 XML 或本地化文件。");
				}
			}
			string text4 = ((project == null) ? "" : System.IO.Path.GetRelativePath(project.RootPath, text2));
			if (project != null && !System.IO.Path.IsPathRooted(text4) && !text4.StartsWith(".." + System.IO.Path.DirectorySeparatorChar))
			{
				_service.SaveText(project, text2, text, (text2 == _currentCodePath) ? _originalCode : null);
			}
			else
			{
				if (text2 == _currentCodePath && (!File.Exists(text2) || File.ReadAllText(text2) != _originalCode))
				{
					throw new IOException("磁盘文件已经改变。请另存当前草稿。");
				}
				ModProjectService.WriteOutput(text2, text, ".cs");
			}
			_currentCodePath = text2;
			_originalCode = text;
			UpdateHistory();
			CodeLocation.Text = text2;
			ShowDraftStatus();
			SetStatus("C# 代码已保存。");
		}
		catch (Exception ex)
		{
			await ShowErrorAsync("代码保存失败", ex.Message);
		}
	}
}
