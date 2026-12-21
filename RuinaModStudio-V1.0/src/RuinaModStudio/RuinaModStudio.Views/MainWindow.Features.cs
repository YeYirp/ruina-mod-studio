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
	private IEnumerable<string> OffFeatures()
	{
		return from id in _settings.DisabledFeatures.Concat(_settings.HiddenFeatures)
			where !_temporaryFeatures.Contains(id)
			select id;
	}

	private bool AllowsFeature(string id, bool visible)
	{
		bool flag;
		switch (id)
		{
		case "dashboard":
		case "settings":
		case "check":
			flag = true;
			break;
		default:
			flag = false;
			break;
		}
		if (flag)
		{
			return true;
		}
		if (id == "ruleSource" && !AllowsFeature("code", visible))
		{
			return false;
		}
		for (string text = FeatureCatalog.Target(id); text != null; text = FeatureCatalog.Parent(text))
		{
			if (!_temporaryFeatures.Contains(text) && (!FeatureCatalog.Enabled(_settings.DisabledFeatures, text) || (visible && !FeatureCatalog.Enabled(_settings.HiddenFeatures, text))))
			{
				return false;
			}
		}
		return true;
	}

	private bool ActiveFeature(string id)
	{
		return AllowsFeature(id, visible: false);
	}

	private bool EnabledFeature(string id)
	{
		return AllowsFeature(id, visible: true);
	}

	private async void Features_Click(object? sender, RoutedEventArgs e)
	{
		FeatureWindow dialog = new FeatureWindow(_settings.DisabledFeatures, _settings.HiddenFeatures, _settings.PendingFeatures, _temporaryFeatures);
		if (sender is string text)
		{
			dialog.FindControl<TextBox>("Search").Text = text;
		}
		List<string> list = await dialog.ShowDialog<List<string>>(this);
		if (list == null)
		{
			return;
		}
		try
		{
			ApplyFeatureSelection(list, dialog.Hidden.ToList(), dialog.Temporary, dialog.RemainingSuggestions);
			SetStatus("功能配置已保存，可在偏好设置中随时调整。");
		}
		catch (Exception ex)
		{
			await ShowErrorAsync("无法应用功能配置", ex.Message);
		}
	}

	internal void ApplyFeatureSelection(List<string> disabled, List<string>? hidden = null, HashSet<string>? temporary = null, List<string>? pending = null)
	{
		if (temporary == null)
		{
			temporary = new HashSet<string>(StringComparer.OrdinalIgnoreCase);
		}
		if (hidden == null)
		{
			hidden = new List<string>();
		}
		CheckFeatureChanges((from x in disabled.Concat(hidden)
			where !temporary.Contains(x)
			select x).ToList());
		(List<string>, List<string>, List<string>, bool) tuple = (_settings.DisabledFeatures, _settings.HiddenFeatures, _settings.PendingFeatures, _settings.OfferProfiles);
		_settings.DisabledFeatures = disabled;
		_settings.HiddenFeatures = hidden;
		_settings.PendingFeatures = pending ?? new List<string>();
		_settings.OfferProfiles = false;
		try
		{
			_settingsService.Save(_settings);
		}
		catch
		{
			(_settings.DisabledFeatures, _settings.HiddenFeatures, _settings.PendingFeatures, _settings.OfferProfiles) = tuple;
			throw;
		}
		_temporaryFeatures = temporary;
		RefreshFeatureVisibility();
	}

	private void CheckFeatureChanges(List<string> disabled)
	{
		(string, bool)[] array = new (string, bool)[8]
		{
			("code", CodeDirty),
			("xml", XmlDirty),
			("cards", FormChanged("Card")),
			("keypages", FormChanged("Keypage")),
			("passives", FormChanged("Passive")),
			("rules", _ruleDirty),
			("story", StoryDirty),
			("receptions", InvitationDirty)
		};
		for (int i = 0; i < array.Length; i++)
		{
			(string, bool) tuple = array[i];
			var (id, _) = tuple;
			if (tuple.Item2 && !FeatureCatalog.Enabled(disabled, id))
			{
				throw new InvalidOperationException("请先处理「" + FeatureCatalog.Items.First((Feature f) => f.Id == id).Title + "」中的未保存草稿。");
			}
		}
	}

	private void RefreshFeatureVisibility()
	{
		foreach (Button item in Navigation.Children.OfType<Button>())
		{
			if (item.Tag is string id)
			{
				item.IsVisible = EnabledFeature(id);
			}
		}
		AppearanceOptions.IsVisible = EnabledFeature("appearance");
		KeypageLoadout.IsVisible = EnabledFeature("loadout");
		RefreshFieldHints();
		OrderPassives.IsVisible = EnabledFeature("sortPassives");
		SceneEdit.IsVisible = EnabledFeature("scenes");
		ReplayStory.IsVisible = EnabledFeature("replay");
		LocalSurvey.IsVisible = EnabledFeature("modSurvey");
		ReviewPackage.IsVisible = EnabledFeature("deliveryChecks");
		ValidationNote.IsVisible = EnabledFeature("evidence");
		ExportSets.IsVisible = EnabledFeature("deliverySets");
		Button deployLocal = DeployLocal;
		bool isVisible = (Withdraw.IsVisible = EnabledFeature("deploy"));
		deployLocal.IsVisible = isVisible;
		TaskList.IsVisible = EnabledFeature("tasks");
		ReadLog.IsVisible = EnabledFeature("logs");
		LaunchOfficial.IsVisible = EnabledFeature("official");
		RefreshRuleFeatures();
		EditNodes.IsVisible = EnabledFeature("nodes");
		RuleBuild.IsVisible = EnabledFeature("ruleCompile");
		StackPanel simulationOptions = SimulationOptions;
		isVisible = (RuleSimulate.IsVisible = EnabledFeature("simulation"));
		simulationOptions.IsVisible = isVisible;
		Button guide = Guide;
		isVisible = (QuickGuide.IsVisible = EnabledFeature("help"));
		guide.IsVisible = isVisible;
		WorkflowGuide.IsVisible = EnabledFeature("workflowGuide");
		PreferencesTransfer.IsVisible = EnabledFeature("prefTransfer");
		Program.SaveDiagnostics = ActiveFeature("diagnostics");
		ComponentManager.IsVisible = EnabledFeature("components");
		SpaceReport.IsVisible = EnabledFeature("space");
		PortablePaths.IsVisible = EnabledFeature("portablePaths");
		MigrateProject.IsVisible = EnabledFeature("migrateProject");
		OfflineUpdate.IsVisible = EnabledFeature("offlineUpdate");
		HistoryOptions.IsVisible = EnabledFeature("autoHistory");
		_service.AutoHistoryBytes = (ActiveFeature("autoHistory") ? ((long)_settings.AutoHistoryMiB * 1048576L) : 0);
		SidebarOptions.IsVisible = EnabledFeature("layout");
		ApplySidebar(Width < CollapseThreshold || (EnabledFeature("layout") && _settings.SidebarCollapsed));
		AssetDesk.IsVisible = EnabledFeature("assetDesk");
		AudioBatch.IsVisible = EnabledFeature("waveConvert");
		EditPicture.IsVisible = EnabledFeature("images");
		EditWave.IsVisible = EnabledFeature("audio");
		ProjectCover.IsVisible = EnabledFeature("images");
		FolderAssets.IsVisible = EnabledFeature("assets");
		Button createCostume = CreateCostume;
		isVisible = (EditMotion.IsVisible = EnabledFeature("motion"));
		createCostume.IsVisible = isVisible;
		ProjectSnapshots.IsVisible = EnabledFeature("manualSnapshots");
		StoryBoardButton.IsVisible = EnabledFeature("storyBoard");
		StoryCsvButton.IsVisible = EnabledFeature("storyCsv");
		ImportScript.IsVisible = EnabledFeature("scriptImport");
		ScriptInput.PlaceholderText = (EnabledFeature("scriptCues") ? "每行一句。可加指令，例如 @[背景=庭院;角色=甲;位置=L1]甲：你好。" : "粘贴剧本，每行一句。如 旁白：雨停了。");
		ToolTip.SetTip(ImportScript, EnabledFeature("scriptCues") ? ("表格字段依次为 " + string.Join("、", ScriptLine.Header) + "。TXT 可在行首写 @[字段=值;字段=值]。") : "表格按顺序填写说话人、对白、称号、语音、背景、配乐、模型。");
		Button cardExtras = CardExtras;
		Button keypageExtras = KeypageExtras;
		bool flag5 = (PassiveExtras.IsVisible = EnabledFeature("extras"));
		isVisible = (keypageExtras.IsVisible = flag5);
		cardExtras.IsVisible = isVisible;
		MotionSounds.IsVisible = EnabledFeature("sounds");
		GameApi.IsVisible = OfflineCompiler.Available && EnabledFeature("api");
		SymbolTools.IsVisible = OfflineCompiler.Available && EnabledFeature("symbolTools");
		CompilerRefs.IsVisible = OfflineCompiler.Available && EnabledFeature("compilerRefs");
		RuleTemplateTools.IsVisible = EnabledFeature("ruleTemplates");
		TemplateOptions.IsVisible = EnabledFeature("templateTools");
		RecognizeCode.IsVisible = EnabledFeature("recognizeCode");
		SourceDiff.IsVisible = EnabledFeature("sourceDiff");
		CodeTrace.IsVisible = EnabledFeature("codeTrace");
		SourceIde.IsVisible = EnabledFeature("sourceIde");
		FormatCode.IsVisible = OfflineCompiler.Available && EnabledFeature("format");
		Button compileAndSave = CompileAndSave;
		isVisible = (OfflineBuild.IsVisible = OfflineCompiler.Available && EnabledFeature("offlineBuild"));
		compileAndSave.IsVisible = isVisible;
		NewWorkspace.IsVisible = EnabledFeature("multiWindow");
		RefreshDock();
		DrawProjectTabs();
		QuickJump.IsVisible = EnabledFeature("quickFind");
		Transfer.IsVisible = EnabledFeature("transfer");
		Button cardLinks = CardLinks;
		Button passiveLinks = PassiveLinks;
		Button keypageLinks = KeypageLinks;
		bool flag9 = (ReceptionLinks.IsVisible = EnabledFeature("links"));
		flag5 = (keypageLinks.IsVisible = flag9);
		isVisible = (passiveLinks.IsVisible = flag5);
		cardLinks.IsVisible = isVisible;
		QuickCardMetric.IsVisible = EnabledFeature("cards");
		QuickKeyMetric.IsVisible = EnabledFeature("keypages");
		QuickPassiveMetric.IsVisible = EnabledFeature("passives");
		QuickAssetMetric.IsVisible = EnabledFeature("assets");
		QuickScript.IsVisible = EnabledFeature("code");
		Button quickPackage = QuickPackage;
		isVisible = (PublishZip.IsVisible = EnabledFeature("runtimeZip"));
		quickPackage.IsVisible = isVisible;
		TextBlock workshopNote = WorkshopNote;
		isVisible = (ExportWorkshop.IsVisible = EnabledFeature("workshopFolder"));
		workshopNote.IsVisible = isVisible;
		TextBlock backupNote = BackupNote;
		Button publishBackup = PublishBackup;
		flag5 = (CheckBackup.IsVisible = EnabledFeature("sourceBackup"));
		isVisible = (publishBackup.IsVisible = flag5);
		backupNote.IsVisible = isVisible;
		Button reportMarkdown = ReportMarkdown;
		isVisible = (ReportJson.IsVisible = EnabledFeature("checkExport"));
		reportMarkdown.IsVisible = isVisible;
		UseCurrentArtwork.IsVisible = EnabledFeature("cards");
		LocateXml.IsVisible = EnabledFeature("xml");
		Button searchProject = SearchProject;
		isVisible = (QuickSearch.IsVisible = EnabledFeature("search"));
		searchProject.IsVisible = isVisible;
		Button translationTable = TranslationTable;
		isVisible = (QuickTranslate.IsVisible = EnabledFeature("translations"));
		translationTable.IsVisible = isVisible;
		CatalogPause.IsVisible = _scan != null && EnabledFeature("scanPause");
		if (!CatalogPause.IsVisible)
		{
			ManualResetEventSlim resumeRead = _resumeRead;
			if (resumeRead != null && !resumeRead.IsSet)
			{
				SetCatalogPause(paused: false);
			}
		}
		ManageIndex.IsVisible = EnabledFeature("indexCache") && EnabledFeature("catalog");
		if (!ActiveFeature("indexCache"))
		{
			_indexCache = new CatalogCache();
		}
		ComboBox catalogOrigin = CatalogOrigin;
		isVisible = (CatalogCombine.IsVisible = EnabledFeature("multiSource"));
		catalogOrigin.IsVisible = isVisible;
		if (!ActiveFeature("catalog") || (!ActiveFeature("multiSource") && _sources.Count > 1))
		{
			ReleaseCatalog();
		}
		else if (EnabledFeature("catalog"))
		{
			RefreshCatalogKinds(CatalogKind.SelectedItem as string);
			FilterCatalog();
		}
		if (!ActiveFeature("rules") && !_ruleDirty)
		{
			_rules.Clear();
			_statusRules.Clear();
			_rulesFile = null;
			RuleSaved.ItemsSource = null;
			SetRule(null);
		}
		if (!ActiveFeature("story") && !StoryDirty)
		{
			SetStory(null);
			StoryFile.ItemsSource = null;
		}
		ReviewRule();
		CatalogRefresh.IsVisible = EnabledFeature("catalogRefresh");
		CatalogViewXml.IsVisible = EnabledFeature("xml");
		DisplayItem();
		ToolsV10.IsVisible = EnabledFeature("toolbox");
		TextBlock cardScriptLabel = CardScriptLabel;
		TextBlock passiveScriptLabel = PassiveScriptLabel;
		TextBox passiveScript = PassiveScript;
		flag9 = (CardScript.IsVisible = EnabledFeature("scripts"));
		flag5 = (passiveScript.IsVisible = flag9);
		isVisible = (passiveScriptLabel.IsVisible = flag5);
		cardScriptLabel.IsVisible = isVisible;
		TextBlock rawDiceLabel = RawDiceLabel;
		isVisible = (DiceRows.IsVisible = EnabledFeature("diceText"));
		rawDiceLabel.IsVisible = isVisible;
		Button clearPageEffect = ClearPageEffect;
		Button clearPassiveEffect = ClearPassiveEffect;
		Button choosePageEffect = ChoosePageEffect;
		Button choosePassiveEffect = ChoosePassiveEffect;
		bool flag25 = (PresetsFolder.IsVisible = EnabledFeature("presets"));
		flag9 = (choosePassiveEffect.IsVisible = flag25);
		flag5 = (choosePageEffect.IsVisible = flag9);
		isVisible = (clearPassiveEffect.IsVisible = flag5);
		clearPageEffect.IsVisible = isVisible;
		CardPreviewOuter.IsVisible = _settings.LiveCardPreview && EnabledFeature("cards");
		if (_settings.LiveCardPreview && ActiveFeature("cards"))
		{
			UpdateCardPreview();
		}
		else
		{
			_previewArtPath = null;
			(CardPreviewArt.Source as IDisposable)?.Dispose();
			CardPreviewArt.Source = null;
			CardPreviewDice.ItemsSource = null;
		}
		if (!ActiveFeature("highlight") || (!ActiveFeature("code") && !ActiveFeature("xml")))
		{
			ReleaseGrammars();
		}
		else
		{
			string currentPage = _currentPage;
			isVisible = ((currentPage == "code" || currentPage == "xml") ? true : false);
			if (isVisible && EnabledFeature(_currentPage))
			{
				InstallEditorGrammars();
			}
		}
		if (!ActiveFeature("output"))
		{
			_messages.Clear();
			OutputHistory.ItemsSource = null;
		}
		if (EnabledFeature("snapshots") && _project != null)
		{
			StartDraftSnapshots();
		}
		else
		{
			_draftTimer?.Stop();
		}
		if (!EnabledFeature(_currentPage))
		{
			ShowPage("dashboard");
		}
		if (!EnabledFeature(_lastEditorPage))
		{
			_lastEditorPage = "dashboard";
		}
		List<ComboBoxItem> list = LibraryCategory.Items.OfType<ComboBoxItem>().ToList();
		foreach (ComboBoxItem item2 in list)
		{
			item2.IsVisible = EnabledFeature(item2.Tag?.ToString() ?? "");
		}
		if (!(LibraryCategory.SelectedItem is ComboBoxItem { IsVisible: not false }))
		{
			LibraryCategory.SelectedItem = list.FirstOrDefault((ComboBoxItem x) => x.IsVisible);
		}
		if (EnabledFeature("library"))
		{
			RefreshTemplates();
		}
		DrawTabs();
		isVisible = _invitationDraft != null;
		if (isVisible)
		{
			string currentPage = _invitationTable.Key;
			flag5 = ((currentPage == "Stage" || currentPage == "EnemyUnit") ? true : false);
			isVisible = flag5;
		}
		if (isVisible)
		{
			RenderInvitation();
		}
		RefreshPersonalization();
		RefreshExtensions();
		FeatureCount.Text = $"已启用 {FeatureCatalog.Items.Count((Feature f) => EnabledFeature(f.Id))} / {FeatureCatalog.Items.Length} 项可选功能" + ((_settings.PendingFeatures.Count == 0) ? "" : $"   ·   {_settings.PendingFeatures.Count} 项新增待选择");
		Tools.Refresh(this, EnabledFeature("stageComposition"), ActiveFeature("waveSpeech"));
	}
}
