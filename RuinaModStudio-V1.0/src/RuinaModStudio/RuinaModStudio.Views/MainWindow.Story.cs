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
	private static string LineLabel(XElement line)
	{
		return $"{StoryPair.Id(line)}   {line.Element("Teller")?.Value}   {line.Element("Content")?.Value}".ReplaceLineEndings(" ");
	}

	private void StoryFilesRefresh()
	{
		string value = StoryFile.SelectedItem as string;
		try
		{
			string[] array = ((_project == null) ? Array.Empty<string>() : _service.StoryFiles(_project));
			StoryFile.ItemsSource = array;
			StoryFile.SelectedIndex = ((array.Length == 0) ? (-1) : Math.Max(0, Array.IndexOf(array, value)));
		}
		catch (Exception ex)
		{
			StoryNotice.Text = ex.Message;
		}
	}

	private void SetStory(StoryPair? value, int index = 0)
	{
		_story = value;
		_loadingStory = true;
		try
		{
			StoryBody.IsVisible = value != null;
			StoryLines.ItemsSource = null;
			_storyLabels.Clear();
			if (value != null)
			{
				foreach (XElement line in value.Lines)
				{
					_storyLabels.Add(LineLabel(line));
				}
			}
			StoryLines.ItemsSource = _storyLabels;
			StoryLines.SelectedIndex = ((StoryLines.ItemCount == 0) ? (-1) : Math.Clamp(index, 0, StoryLines.ItemCount - 1));
		}
		finally
		{
			_loadingStory = false;
		}
		if (value == null)
		{
			StoryNotice.Text = "打开已有剧情，或输入新文件名创建。修改只在保存时写入项目。";
		}
		FillLine();
	}

	private void StorySelection_Changed(object? sender, SelectionChangedEventArgs e)
	{
		if (!_loadingStory && StoryBody != null)
		{
			FillLine();
		}
	}

	private void FillLine()
	{
		XElement storyLine = StoryLine;
		_loadingStory = true;
		try
		{
			StoryFields.IsVisible = storyLine != null;
			StorySpeaker.Text = storyLine?.Element("Teller")?.Value;
			StoryRole.Text = storyLine?.Element("Title")?.Value;
			StoryModel.Text = (string?)storyLine?.Attribute("Model");
			StoryVoice.Text = storyLine?.Element("VoiceFile")?.Value;
			StoryContent.Text = storyLine?.Element("Content")?.Value;
			bool flag = storyLine != null && _story.Ambiguous(storyLine);
			bool flag2 = _story?.TranslationLanguage != null;
			WrapPanel storyOrderTools = StoryOrderTools;
			Button appendScript = AppendScript;
			Button importScript = ImportScript;
			TextBox scriptInput = ScriptInput;
			TextBox storyModel = StoryModel;
			bool flag3 = (StoryCsvButton.IsEnabled = !flag2);
			bool flag5 = (storyModel.IsEnabled = flag3);
			bool flag7 = (scriptInput.IsEnabled = flag5);
			bool flag9 = (importScript.IsEnabled = flag7);
			bool isEnabled = (appendScript.IsEnabled = flag9);
			storyOrderTools.IsEnabled = isEnabled;
			Button sceneEdit = SceneEdit;
			TextBox storyBg = StoryBg;
			TextBox storyBgm = StoryBgm;
			flag7 = (StoryFilter.IsEnabled = !flag && !flag2);
			flag9 = (storyBgm.IsEnabled = flag7);
			isEnabled = (storyBg.IsEnabled = flag9);
			sceneEdit.IsEnabled = isEnabled;
			XElement xElement = ((storyLine == null) ? null : _story.Event(storyLine));
			StoryBg.Text = (string?)xElement?.Element("Bg")?.Attribute("Src");
			StoryBgm.Text = (string?)xElement?.Element("Bgm")?.Attribute("Src");
			StoryFilter.Text = (string?)xElement?.Element("Filter")?.Attribute("Src");
			TextBlock storyCast = StoryCast;
			object text;
			if (!flag)
			{
				XElement xElement2 = xElement?.Element("CharacterList");
				text = ((xElement2 != null) ? string.Join("  ·  ", from x in xElement2.Elements("Character")
					select (string?)x.Attribute("Name") + "  /  " + (string?)x.Attribute("Pos")) : "");
			}
			else
			{
				text = "多个场景共用此编号，已保护演出数据。";
			}
			storyCast.Text = (string?)text;
		}
		finally
		{
			_loadingStory = false;
		}
		UpdateStoryStatus();
	}

	private void UpdateStoryStatus()
	{
		if (_story != null)
		{
			TextBlock storyNotice = StoryNotice;
			string translationLanguage = _story.TranslationLanguage;
			storyNotice.Text = ((translationLanguage != null) ? (translationLanguage + " 译文 · 共享演出只读   ") : "") + $"{_story.Name}   ·   {_story.Lines.Count()} 句对白   ·   {_story.Effect.Elements("Dialogue").Count()} 条演出   ·   {(StoryDirty ? "草稿" : "已保存")}";
			StoryPreview.Text = $"{StorySpeaker.Text}   {StoryRole.Text}\n{StoryContent.Text}";
		}
		QueueDraftStatus();
	}

	private void ConnectStory()
	{
		TextBox[] array = new TextBox[8] { StorySpeaker, StoryRole, StoryModel, StoryVoice, StoryContent, StoryBg, StoryBgm, StoryFilter };
		foreach (TextBox field in array)
		{
			field.PropertyChanged += (object? _, AvaloniaPropertyChangedEventArgs args) =>
			{
				if (!(args.Property != TextBox.TextProperty) && !_loadingStory && !(_story == null))
				{
					XElement storyLine = StoryLine;
					if (storyLine != null)
					{
						string text = field.Text ?? "";
						if (field == StoryModel)
						{
							storyLine.SetAttributeValue("Model", text);
						}
						else if (field == StoryBg || field == StoryBgm || field == StoryFilter)
						{
							string tag = ((field == StoryBg) ? "Bg" : ((field == StoryBgm) ? "Bgm" : "Filter"));
							XElement xElement = _story.EnsureEvent(storyLine);
							XElement xElement2 = EnsureNode(xElement, tag);
							xElement2.SetAttributeValue("Src", (text.Length == 0) ? null : text);
							if (!xElement2.HasAttributes && !xElement2.Nodes().Any())
							{
								xElement2.Remove();
							}
							if (!xElement.Nodes().Any() && xElement.Attributes().Count() == 1)
							{
								xElement.Remove();
							}
						}
						else
						{
							SetLeaf(EnsureNode(storyLine, (field == StorySpeaker) ? "Teller" : ((field == StoryRole) ? "Title" : ((field == StoryVoice) ? "VoiceFile" : "Content"))), text);
						}
						int selectedIndex = StoryLines.SelectedIndex;
						if (selectedIndex >= 0 && selectedIndex < _storyLabels.Count)
						{
							_loadingStory = true;
							try
							{
								_storyLabels[selectedIndex] = LineLabel(storyLine);
								StoryLines.SelectedIndex = selectedIndex;
							}
							finally
							{
								_loadingStory = false;
							}
						}
						UpdateStoryStatus();
					}
				}
			};
		}
	}

	private async void ScriptFile_Click(object? sender, RoutedEventArgs e)
	{
		StoryPair story = _story;
		if ((object)story == null)
		{
			return;
		}
		try
		{
			string path = (await StorageProvider.OpenFilePickerAsync(new FilePickerOpenOptions
			{
				Title = "读取剧本",
				AllowMultiple = false,
				FileTypeFilter = new _003C_003Ez__ReadOnlySingleElementList<FilePickerFileType>(new FilePickerFileType("剧本")
				{
					Patterns = new _003C_003Ez__ReadOnlyArray<string>(new string[3] { "*.txt", "*.csv", "*.xlsx" })
				})
			})).FirstOrDefault()?.TryGetLocalPath();
			if (path == null)
			{
				return;
			}
			bool commands = EnabledFeature("scriptCues");
			await ShowScriptImport(story, await Task.Run(() => ScriptLine.Read(path, commands)), commands);
		}
		catch (Exception ex)
		{
			await ShowErrorAsync("剧本导入失败", ex.Message);
		}
	}

	private async void StoryAction_Click(object? sender, RoutedEventArgs e)
	{
		await StoryActionFromUiAsync(sender, e);
	}

	private async Task StoryActionFromUiAsync(object? sender, RoutedEventArgs e)
	{
		if (_project == null)
		{
			SetStatus("请先打开项目。");
			return;
		}
		int index = StoryLines.SelectedIndex;
		try
		{
			string cmd = ((sender as Button)?.Tag as string) ?? "save";
			string text = cmd;
			if ((text == "open" || text == "new") ? true : false)
			{
				bool flag = StoryDirty;
				if (flag)
				{
					flag = !(await ConfirmAsync("剧情未保存", "放弃当前剧情草稿并切换吗？", "切换"));
				}
				if (!flag)
				{
					string text2 = ((cmd == "new") ? StoryNewName.Text : (StoryFile.SelectedItem as string));
					if (string.IsNullOrWhiteSpace(text2))
					{
						SetStatus("请先指定剧情文件名。");
					}
					else
					{
						SetStory(_service.OpenStory(_project, text2, cmd == "new"));
					}
				}
				return;
			}
			if (_story == null)
			{
				SetStatus("请先打开剧情。");
				return;
			}
			if (cmd == "save")
			{
				if (XmlDirty && (_currentXmlPath == _story.TextPath || _currentXmlPath == _story.EffectPath))
				{
					throw new IOException("同一剧情在 XML 工作台也有未保存内容，请先处理该草稿。");
				}
				_service.SaveStory(_project, _story);
				string fileName = System.IO.Path.GetFileName(_story.TextPath);
				SetStory(_service.OpenStory(_project, fileName), index);
				StoryFilesRefresh();
				StoryFile.SelectedItem = fileName;
				AfterDataChange();
				SetStatus("剧情已保存，接待中可引用 " + _story.Name);
				return;
			}
			if (_story.TranslationLanguage != null)
			{
				throw new InvalidOperationException("请在原文调整剧情顺序。");
			}
			if (cmd == "add")
			{
				_story.Append();
				SetStory(_story, int.MaxValue);
				return;
			}
			if (cmd == "import")
			{
				string? obj = ScriptInput.Text ?? "";
				bool flag2 = EnabledFeature("scriptImport") && EnabledFeature("scriptCues");
				ScriptLine[] array = ScriptLine.Parse(from x in obj.ReplaceLineEndings("\n").Split('\n')
					select new string[1] { x }, plain: true, flag2);
				if (flag2)
				{
					if (await ShowScriptImport(_story, array, commands: true))
					{
						ScriptInput.Text = "";
					}
				}
				else
				{
					ScriptLine.Append(_story, array);
					ScriptInput.Text = "";
					SetStory(_story, int.MaxValue);
				}
				return;
			}
			XElement line = StoryLine;
			if (line == null)
			{
				return;
			}
			if (cmd == "remove")
			{
				if (_story.Ambiguous(line))
				{
					throw new InvalidOperationException("多个场景共用此编号，暂不允许删除。");
				}
				if (await ConfirmAsync("删除对白", "同时删除该句关联的演出记录？"))
				{
					_story.Event(line)?.Remove();
					line.Remove();
					SetStory(_story, index);
				}
				return;
			}
			int index2 = index + ((!(cmd == "up")) ? 1 : (-1));
			XElement xElement = _story.Lines.ElementAtOrDefault(index2);
			if (xElement != null)
			{
				text = cmd;
				if ((text == "up" || text == "down") ? true : false)
				{
					_story.Swap(line, xElement);
				}
				SetStory(_story, index2);
				StoryLines.ScrollIntoView(StoryLines.SelectedIndex);
			}
		}
		catch (Exception ex)
		{
			await ShowErrorAsync("剧情操作失败", ex.Message);
		}
	}

	private async Task<bool> ShowScriptImport(StoryPair story, ScriptLine[] rows, bool commands)
	{
		ModProject project = _project;
		if (project == null)
		{
			return false;
		}
		StudioPanel panel = new StudioPanel("剧本导入预览", $"{rows.Length} 句对白    ·    {(from x in rows
			select x.Speaker into x
			where x != ""
			select x).Distinct().Count()} 位说话人。追加到最后一个场景，保存剧情后写入工程。", 830.0, 675.0);
		ListBox list = new ListBox
		{
			Height = 190.0
		};
		TextBlock detail = StudioPanel.Note("");
		list.SelectionChanged += (object? _, SelectionChangedEventArgs _) =>
		{
			if (list.SelectedItem is ScriptLine scriptLine)
			{
				detail.Text = $"{scriptLine.Role}   {scriptLine.Speaker}   {scriptLine.Model}\n{scriptLine.Text}\n语音 {scriptLine.Voice}   背景 {scriptLine.Background}   配乐 {scriptLine.Music}   音效 {scriptLine.Sound}   滤镜 {scriptLine.Filter}   切换 {scriptLine.Transition}\n角色 {scriptLine.Actor}   表情 {scriptLine.Face}   位置 {scriptLine.Position}";
			}
		};
		panel.Body.Children.Add(list);
		panel.Body.Children.Add(detail);
		list.ItemsSource = rows;
		list.SelectedIndex = 0;
		string[] assets;
		ComboBox missing;
		if (commands)
		{
			assets = await Task.Run(() => ArtStore.Assets(project));
			if (_project != project || (object)_story != story)
			{
				return false;
			}
			missing = new ComboBox
			{
				MinWidth = 220.0
			};
			ComboBox target = new ComboBox
			{
				MaxWidth = 410.0,
				PlaceholderText = "选择工程素材"
			};
			WrapPanel wrapPanel = new WrapPanel
			{
				Children = 
				{
					(Control)missing,
					(Control)target
				}
			};
			panel.Body.Children.Add(StudioPanel.Note("本工程未匹配的资源可批量替换，也可保留原版或外部引用。按文件名比对，不代表游戏可加载。"));
			panel.Body.Children.Add(wrapPanel);
			missing.SelectionChanged += (object? _, SelectionChangedEventArgs _) =>
			{
				target.ItemsSource = ((missing.SelectedItem is StoryResource storyResource) ? assets.Where(storyResource.Accept).ToArray() : Array.Empty<string>());
				target.SelectedIndex = -1;
			};
			StudioPanel.Command(wrapPanel, "替换同类同名", () =>
			{
				object selectedItem = missing.SelectedItem;
				StoryResource item = selectedItem as StoryResource;
				if ((object)item == null || !(target.SelectedItem is string path))
				{
					panel.Status.Text = "请先选择资源。";
				}
				else
				{
					string key = (System.IO.Path.HasExtension(item.Key) ? System.IO.Path.GetFileName(path) : System.IO.Path.GetFileNameWithoutExtension(path));
					rows = rows.Select((ScriptLine r) => StoryBoard.Match(r, item, key)).ToArray();
					int selectedIndex = list.SelectedIndex;
					list.ItemsSource = rows;
					list.SelectedIndex = Math.Max(0, selectedIndex);
					Check();
				}
			});
			Check();
		}
		StudioPanel.Command(panel.Actions, (story.EmptyFirstLine != null) ? "从第 1 句导入" : "追加到草稿", () =>
		{
			panel.Close(true);
		}, primary: true);
		StudioPanel.Command(panel.Actions, "取消", () =>
		{
			panel.Close(false);
		});
		if (!(await panel.ShowDialog<bool>(this)) || (object)_story != story)
		{
			return false;
		}
		ScriptLine.Append(story, rows);
		SetStory(story, int.MaxValue);
		return true;
		void Check()
		{
			StoryResource[] array = StoryBoard.Missing(rows, assets);
			missing.ItemsSource = array;
			missing.SelectedIndex = ((array.Length == 0) ? (-1) : 0);
			panel.Status.Text = $"有 {array.Length} 种资源未在工程内匹配。";
		}
	}

	private async void StoryCsv_Click(object? sender, RoutedEventArgs e)
	{
		StoryPair pair = _story;
		if ((object)pair == null)
		{
			return;
		}
		ModProject project = _project;
		if (project == null || !EnabledFeature("storyCsv"))
		{
			return;
		}
		try
		{
			StudioPanel dialog = new StudioPanel("剧情翻译表 · " + System.IO.Path.GetFileNameWithoutExtension(pair.Name), $"原文 {project.DefaultLanguage}    ·    {pair.Lines.Count()} 句对白    ·    {(pair.Dirty ? "未保存草稿" : "已保存")}", 600.0, 390.0);
			dialog.Body.Children.Add(StudioPanel.Note("导出后只填写「译文」列，用 UTF-8 CSV 保存。导入前请先保存剧情。"));
			TextBox target = dialog.Field("导入到哪种语言", (project.DefaultLanguage == "en") ? "cn" : "en", "例如 en、cn、jp 或 kr");
			dialog.Body.Children.Add(StudioPanel.Note("新语言会沿用原文的场景和语音。空白行保留原文或已有译文。"));
			dialog.Body.Children.Add(StudioPanel.Note("导入前可逐句核对。替换已有译文需确认，演出文件保持原样。"));
			StudioPanel.Command(dialog.Actions, "导出原文", () =>
			{
				dialog.Close("export");
			});
			StudioPanel.Command(dialog.Actions, "导入并预览", () =>
			{
				dialog.Close("import");
			}, primary: true);
			StudioPanel.Command(dialog.Actions, "取消", () =>
			{
				dialog.Close();
			});
			string text = await dialog.ShowDialog<string>(this);
			if (text == null || (object)_story != pair || project != _project)
			{
				return;
			}
			if (text == "export")
			{
				string text2 = (await StorageProvider.SaveFilePickerAsync(new FilePickerSaveOptions
				{
					Title = "导出到工程外，请使用新文件名",
					SuggestedFileName = System.IO.Path.GetFileNameWithoutExtension(pair.Name) + "-对白.csv",
					DefaultExtension = "csv"
				}))?.TryGetLocalPath();
				if (text2 != null)
				{
					StoryBoard.Translate(pair, ModProjectService.TranslationPath(project, text2), project.DefaultLanguage);
					SetStatus("已导出当前剧情草稿翻译表 " + text2);
				}
				return;
			}
			if (XmlDirty || HasFormDrafts)
			{
				throw new InvalidDataException("请先保存当前工程的草稿，再导入对白。");
			}
			string input = await PickFileAsync("选择已填写译文的对白表", new FilePickerFileType("对白表")
			{
				Patterns = new _003C_003Ez__ReadOnlySingleElementList<string>("*.csv")
			});
			if (input == null)
			{
				return;
			}
			string code = target.Text ?? "";
			ModProjectService.TranslationPlan plan = await Task.Run(() => _service.PreviewStoryTranslations(project, pair, code, input));
			if (plan.Changes.Count == 0)
			{
				SetStatus($"没有待写入的对白。空白 {plan.Empty} 句，相同 {plan.Unchanged} 句。");
				return;
			}
			bool flag = (object)_story != pair;
			if (!flag)
			{
				flag = !(await ConfirmTranslationsAsync(plan));
			}
			if (flag)
			{
				return;
			}
			if (XmlDirty || HasFormDrafts || project != _project || (object)_story != pair || !EnabledFeature("storyCsv"))
			{
				throw new IOException("当前工程或草稿已变化，请重新预览。");
			}
			await Task.Run(() =>
			{
				_service.ApplyTranslations(project, plan, allowOverwrite: true);
			});
			RefreshAfterTranslation();
			StoryFilesRefresh();
			SetStatus($"已写入 {plan.Changes.Count} 句对白到 {plan.Changes[0].File}。");
		}
		catch (Exception ex)
		{
			await ShowErrorAsync("剧情翻译表", ex.Message);
		}
	}

	private async void StoryBoard_Click(object? sender, RoutedEventArgs e)
	{
		StoryPair story = _story;
		if ((object)story == null || StoryLine == null)
		{
			return;
		}
		ModProject project = _project;
		if (project == null || !EnabledFeature("storyBoard"))
		{
			return;
		}
		try
		{
			string[] problems = StoryBoard.Associations(story);
			XElement[] lines = story.Lines.ToArray();
			StoryPair.Frame[] frames = story.Timeline().ToArray();
			Dictionary<string, string> assets = await Task.Run(() => (from g in (from p in ArtStore.Assets(project).Where(ArtStore.Picture)
					where string.Equals(System.IO.Path.GetFileName(System.IO.Path.GetDirectoryName(p)), "StoryBgSprite", StringComparison.OrdinalIgnoreCase)
					select p).GroupBy((string p) => System.IO.Path.GetFileNameWithoutExtension(p), StringComparer.OrdinalIgnoreCase)
				where g.Count() == 1
				select g).ToDictionary((IGrouping<string, string> g) => g.Key, (IGrouping<string, string> g) => g.First(), StringComparer.OrdinalIgnoreCase));
			if ((object)story != _story || StoryLine == null || project != _project)
			{
				return;
			}
			bool camera = EnabledFeature("storyCamera");
			string file = ArtStore.PathFor(story.TextPath, "Story");
			Dictionary<string, StoryCue> cues = (camera ? (ArtStore.Load<Dictionary<string, StoryCue>>(file) ?? new Dictionary<string, StoryCue>()) : new Dictionary<string, StoryCue>());
			string[] keys = (camera ? lines.Select(StoryBoard.CueKey).ToArray() : Array.Empty<string>());
			Dictionary<string, XElement> fxById = story.Effect.Elements("Dialogue").ToDictionary(StoryPair.Id);
			HashSet<string> ambiguous = (from g in lines.GroupBy(StoryPair.Id)
				where g.Count() > 1
				select g.Key).ToHashSet();
			foreach (StoryCue value in cues.Values)
			{
				value.Validate();
			}
			StudioPanel panel = new StudioPanel("多轨时间轴", "单击任意色块定位对白。背景来自本工程 StoryBgSprite，角色与声音显示资源名。游戏内时序和第三方脚本效果未实测。", 950.0, 760.0);
			int selected = StoryLines.SelectedIndex;
			DispatcherTimer timer = new DispatcherTimer();
			DispatcherTimer fade = new DispatcherTimer
			{
				Interval = TimeSpan.FromMilliseconds(35L)
			};
			Image image = new Image
			{
				Stretch = Stretch.UniformToFill,
				RenderTransformOrigin = RelativePoint.Center
			};
			TextBlock dialog = new TextBlock
			{
				TextWrapping = TextWrapping.Wrap,
				Margin = new Thickness(14.0, 8.0),
				FontSize = 16.0,
				Foreground = Brushes.White
			};
			Grid stage = new Grid
			{
				Height = 165.0,
				ClipToBounds = true,
				Background = SolidColorBrush.Parse("#1A1918"),
				Children = 
				{
					(Control)image,
					(Control)new Border
					{
						Background = SolidColorBrush.Parse("#B8101010"),
						VerticalAlignment = VerticalAlignment.Bottom,
						Child = dialog
					}
				}
			};
			fade.Tick += (object? _, EventArgs _) =>
			{
				image.Opacity = Math.Min(1.0, image.Opacity + 0.12);
				if (image.Opacity >= 1.0)
				{
					fade.Stop();
				}
			};
			Grid track = new Grid
			{
				ColumnDefinitions = new ColumnDefinitions("70,*,*,*,*,*"),
				ColumnSpacing = 4.0,
				RowSpacing = 3.0
			};
			TextBlock detail = StudioPanel.Note("");
			Slider cursor = new Slider
			{
				Minimum = 0.0,
				Maximum = Math.Max(1, frames.Length - 1),
				TickFrequency = 1.0,
				IsSnapToTickEnabled = true,
				IsEnabled = (frames.Length > 1)
			};
			panel.Body.Children.Add(stage);
			panel.Body.Children.Add(detail);
			panel.Body.Children.Add(cursor);
			panel.Body.Children.Add(track);
			WrapPanel wrapPanel = new WrapPanel();
			NumericUpDown delay = Param(wrapPanel, "等待（毫秒）", 3000m, 60000m, 200m);
			NumericUpDown zoom = Param(wrapPanel, "镜头缩放 %", 100m, 300m, 100m);
			NumericUpDown pan = Param(wrapPanel, "左右横移 %", 0m, 100m, -100m);
			CheckBox dissolve = new CheckBox
			{
				Content = "背景淡入"
			};
			TextBox note = new TextBox
			{
				PlaceholderText = "镜头备注",
				Width = 220.0,
				MaxLength = 500
			};
			wrapPanel.Children.Add(dissolve);
			wrapPanel.Children.Add(note);
			if (camera)
			{
				panel.Body.Children.Add(StudioPanel.Note("下列镜头与等待仅供预览，单独保存至 RuinaData。切换对白前请保存本句，修改对白后需重新设置。"));
				panel.Body.Children.Add(wrapPanel);
			}
			panel.Body.Children.Add(StudioPanel.Note((problems.Length == 0) ? "已核对演出编号。无关联演出的对白沿用前一条设置。" : (string.Join("\n", problems.Take(40)) + ((problems.Length > 40) ? $"\n共 {problems.Length} 条提醒。" : ""))));
			bool closed = false;
			int revision = 0;
			string loaded = null;
			SemaphoreSlim decoder = new SemaphoreSlim(1, 1);
			cursor.ValueChanged += (object? _, RangeBaseValueChangedEventArgs _) =>
			{
				if ((int)cursor.Value != selected)
				{
					Stop();
					Show((int)cursor.Value);
				}
			};
			timer.Tick += (object? _, EventArgs _) =>
			{
				if (selected == frames.Length - 1)
				{
					Stop();
				}
				else
				{
					Show(selected + 1);
				}
			};
			if (EnabledFeature("replay"))
			{
				StudioPanel.Command(panel.Actions, "播放", () =>
				{
					Show(selected);
					timer.Start();
				});
				StudioPanel.Command(panel.Actions, "暂停", Stop);
			}
			StudioPanel.Command(panel.Actions, "上一句", () =>
			{
				Stop();
				Show(selected - 1);
			});
			StudioPanel.Command(panel.Actions, "下一句", () =>
			{
				Stop();
				Show(selected + 1);
			});
			if (camera)
			{
				panel.Run("保存本句镜头", () =>
				{
					Stop();
					StoryCue storyCue = new StoryCue((int)(delay.Value ?? 3000m), (int)(zoom.Value ?? 100m), (int)pan.Value.GetValueOrDefault(), dissolve.IsChecked == true, note.Text ?? "");
					storyCue.Validate();
					Dictionary<string, StoryCue> dictionary = ArtStore.Load<Dictionary<string, StoryCue>>(file) ?? new Dictionary<string, StoryCue>();
					dictionary[keys[selected]] = storyCue;
					ArtStore.Save(file, dictionary);
					cues[keys[selected]] = storyCue;
					Show(selected);
					panel.Status.Text = "镜头已保存，仅在本机时间轴中生效。";
					return Task.CompletedTask;
				});
			}
			StudioPanel.Command(panel.Actions, "回到本句编辑", () =>
			{
				panel.Close(selected);
			}, primary: true);
			panel.Closed += (object? _, EventArgs _) =>
			{
				closed = true;
				Stop();
				ShowBitmap(image, null);
			};
			Show(selected);
			int? num = await panel.ShowDialog<int?>(this);
			if (num.HasValue)
			{
				int valueOrDefault = num.GetValueOrDefault();
				if ((object)story == _story)
				{
					StoryLines.SelectedIndex = valueOrDefault;
					StoryLines.ScrollIntoView(valueOrDefault);
				}
			}
			StoryCue Cue(int i)
			{
				if (!camera)
				{
					return new StoryCue();
				}
				return cues.GetValueOrDefault(keys[i]) ?? new StoryCue();
			}
			async Task DrawScene(string key, StoryCue cue)
			{
				int version = ++revision;
				try
				{
					fade.Stop();
					image.Opacity = 1.0;
					string asset = assets.GetValueOrDefault(key) ?? assets.GetValueOrDefault(System.IO.Path.GetFileNameWithoutExtension(key));
					if (asset != loaded)
					{
						ShowBitmap(image, null);
						loaded = null;
						if (asset == null)
						{
							return;
						}
						await decoder.WaitAsync();
						try
						{
							if (closed || version != revision)
							{
								return;
							}
							byte[] preview = await Task.Run(() =>
							{
								using SKBitmap sKBitmap = ImageEdit.Open(ArtStore.ImagePath(project, asset));
								double num3 = Math.Min(1.0, 1280.0 / (double)Math.Max(sKBitmap.Width, sKBitmap.Height));
								int outputWidth = Math.Max(1, (int)((double)sKBitmap.Width * num3));
								int outputHeight = Math.Max(1, (int)((double)sKBitmap.Height * num3));
								return new ImageEdit(0, 0, sKBitmap.Width, sKBitmap.Height, outputWidth, outputHeight, 0, Mirror: false, Flip: false, 0).Render(sKBitmap);
							});
							if (closed || version != revision)
							{
								return;
							}
							ShowBitmap(image, preview);
							loaded = asset;
						}
						finally
						{
							decoder.Release();
						}
					}
					if (loaded != null)
					{
						double num2 = (double)cue.Zoom / 100.0;
						image.RenderTransform = new MatrixTransform(Matrix.CreateScale(num2, num2) * Matrix.CreateTranslation((1.0 - num2) * (double)cue.Pan * stage.Bounds.Width / 200.0, 0.0));
						if (cue.Fade)
						{
							image.Opacity = 0.0;
							fade.Start();
						}
					}
				}
				catch (Exception ex2)
				{
					if (!closed && version == revision)
					{
						panel.Status.Text = ex2.Message;
					}
				}
			}
			void Show(int pos)
			{
				selected = Math.Clamp(pos, 0, frames.Length - 1);
				StoryCue storyCue = Cue(selected);
				StoryPair.Frame frame = frames[selected];
				XElement xElement = lines[selected];
				cursor.Value = selected;
				delay.Value = storyCue.Delay;
				zoom.Value = storyCue.Zoom;
				pan.Value = storyCue.Pan;
				dissolve.IsChecked = storyCue.Fade;
				note.Text = storyCue.Note;
				timer.Interval = TimeSpan.FromMilliseconds(storyCue.Delay);
				dialog.Text = frame.Content;
				detail.Text = $"{xElement.Parent?.Element("PlaceName")?.Value}   {frame.Stage}\n{frame.Actors}\n{frame.Audio}";
				panel.Status.Text = $"第 {selected + 1} / {frames.Length} 句    ·    {problems.Length} 条关联提醒";
				_ = DrawScene(frame.Background, storyCue);
				track.Children.Clear();
				track.RowDefinitions.Clear();
				string[] array = new string[7] { "对白", "场景", "角色", "音乐", "语音", "音效", "镜头" };
				for (int i = 0; i < (camera ? 7 : 6); i++)
				{
					track.RowDefinitions.Add(new RowDefinition(GridLength.Auto));
					TextBlock textBlock = StudioPanel.Note(array[i]);
					textBlock.VerticalAlignment = VerticalAlignment.Center;
					Grid.SetRow(textBlock, i);
					track.Children.Add(textBlock);
				}
				int num2 = Math.Clamp(selected - 2, 0, Math.Max(0, frames.Length - 5));
				for (int j = num2; j < Math.Min(num2 + 5, frames.Length); j++)
				{
					int index = j;
					StoryPair.Frame frame2 = frames[j];
					XElement xElement2 = lines[j];
					StoryCue storyCue2 = Cue(j);
					string[] array2 = new string[7]
					{
						frame2.Label,
						frame2.Background,
						frame2.Actors,
						frame2.Music,
						xElement2.Element("VoiceFile")?.Value ?? "",
						ambiguous.Contains(StoryPair.Id(xElement2)) ? "" : (fxById.GetValueOrDefault(StoryPair.Id(xElement2))?.Element("EffectSound")?.Value ?? ""),
						$"{storyCue2.Delay} ms   ·   {storyCue2.Zoom}%"
					};
					for (int k = 0; k < track.RowDefinitions.Count; k++)
					{
						Button button = new Button
						{
							Content = new TextBlock
							{
								Text = ((array2[k] == "") ? "—" : array2[k]),
								TextTrimming = TextTrimming.CharacterEllipsis
							},
							Padding = new Thickness(7.0, 3.0),
							HorizontalAlignment = HorizontalAlignment.Stretch,
							Background = SolidColorBrush.Parse((j == selected) ? "#735729" : ((k % 2 == 0) ? "#34312E" : "#253535"))
						};
						ToolTip.SetTip(button, array2[k]);
						button.Click += (object? _, RoutedEventArgs _) =>
						{
							Stop();
							Show(index);
						};
						Grid.SetRow(button, k);
						Grid.SetColumn(button, j - num2 + 1);
						track.Children.Add(button);
					}
				}
			}
			void Stop()
			{
				timer.Stop();
				fade.Stop();
				image.Opacity = 1.0;
			}
		}
		catch (Exception ex)
		{
			await ShowErrorAsync("无法显示时间轴", ex.Message);
		}
	}
}
