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
	private IEnumerable<CatalogItem>? VisibleJumpCatalog()
	{
		if (!EnabledFeature("catalog") || _catalog == null)
		{
			return null;
		}
		HashSet<string> visible = (from i in _catalog.Items.DistinctBy((CatalogItem i) => i.Kind).Where(CatalogVisible)
			select i.Kind).ToHashSet();
		return _catalog.Items.Where((CatalogItem item) => visible.Contains(item.Kind));
	}

	private async void QuickJump_Click(object? sender, RoutedEventArgs e)
	{
		if (EnabledFeature("quickFind"))
		{
			IEnumerable<QuickJumpEntry> chapters = from x in Chapters
				where EnabledFeature(x.Page)
				select new QuickJumpEntry("帮助", x.Chapter, x.Body, "help", x.Page, null, "帮助");
			QuickJumpWindow dialog = new QuickJumpWindow(_project, OffFeatures().ToList(), _settings, VisibleJumpCatalog(), chapters);
			QuickJumpEntry quickJumpEntry = await dialog.ShowDialog<QuickJumpEntry>(this);
			if (dialog.Changed)
			{
				RememberDock();
			}
			if ((object)quickJumpEntry != null)
			{
				ApplyJump(quickJumpEntry);
			}
		}
	}

	private async void ToolsV10_Click(object? sender, RoutedEventArgs e)
	{
		await OpenToolbox();
	}

	private async Task OpenToolbox(string? target = null)
	{
		if (!EnabledFeature("toolbox") || _busy)
		{
			return;
		}
		if (target == "batch" && !EnabledFeature("batchSheet"))
		{
			SetStatus("请先开启批量编辑表。");
			return;
		}
		V10PanelWindow dialog = new V10PanelWindow(_project, _service, EnabledFeature, HasFormDrafts || CodeDirty || XmlDirty, target);
		await dialog.ShowDialog(this);
		if (dialog.SheetCommitted)
		{
			RefreshRuleLinks();
			RefreshAfterTranslation();
			UpdateProjectUi();
			if (_currentPage == "receptions")
			{
				ReloadInvitation(_invitationTable, (_invitationDraft == null) ? null : _invitationTable.Id(_invitationDraft));
			}
		}
	}

	internal async void ApplyJump(QuickJumpEntry entry)
	{
		if (!EnabledFeature((entry.Target == "entry") ? entry.Kind : entry.Target))
		{
			return;
		}
		switch (entry.Target)
		{
		case "features":
			Features_Click(entry.Id, new RoutedEventArgs());
			return;
		case "layouts":
			Layouts_Click(null, new RoutedEventArgs());
			return;
		case "help":
			Guide_Click(entry.Id, new RoutedEventArgs());
			return;
		case "catalog":
		{
			CatalogItem item = entry.Item;
			if ((object)item != null)
			{
				ShowPage("catalog");
				CatalogSearch.Text = "";
				_filterTimer.Stop();
				CatalogOrigin.SelectedItem = item.Origin;
				CatalogKind.SelectedItem = item.Kind;
				FilterCatalog();
				CatalogList.SelectedItem = item;
				CatalogList.ScrollIntoView(item);
				return;
			}
			break;
		}
		case "openFile":
		{
			string id = entry.Id;
			if (id == null)
			{
				break;
			}
			ModProject project = _project;
			if (project == null || !EnabledFeature(entry.TableKey ?? ""))
			{
				break;
			}
			try
			{
				string text = ModProjectService.ProjectPath(project, id);
				if (!File.Exists(text))
				{
					throw new IOException("文件已移动。");
				}
				switch (entry.TableKey)
				{
				case "xml":
					await OpenXmlAsync(id);
					break;
				case "code":
					if (new FileInfo(text).Length > 8388608)
					{
						throw new IOException("文件过大，跳过预览。");
					}
					await OpenCodeHitAsync(project, text, new ProjectSearchHit(id, 1, 1, "", "", ""));
					break;
				case "assets":
					_pendingAsset = id;
					ShowPage("assets");
					break;
				}
				return;
			}
			catch (Exception ex)
			{
				SetStatus("未能打开文件。" + ex.Message);
				return;
			}
		}
		case "receptions":
			if (entry.TableKey == null)
			{
				break;
			}
			if (await DiscardInvitationAsync())
			{
				InvitationTable table = InvitationTable.Tables.Single((InvitationTable t) => t.Key == entry.TableKey);
				ShowPage("receptions");
				ReloadInvitation(table, entry.Id);
			}
			return;
		case "entry":
			if (entry.Kind.StartsWith("核心书页", StringComparison.Ordinal))
			{
				string newKind = ((entry.Kind == "核心书页(敌)") ? "Enemy" : "Librarian");
				if (newKind != Selected(KeypageKind))
				{
					if (!(await CanDiscardFormAsync("Keypage")))
					{
						return;
					}
					_restoringSelection = true;
					try
					{
						SelectCombo(KeypageKind, newKind);
					}
					finally
					{
						_restoringSelection = false;
					}
					NewKeypage_Click(null, new RoutedEventArgs());
					KeypageSearch.Text = "";
					ReloadList(KeypageList, "", KeypageFile, "Book");
				}
			}
			JumpToEntry(entry.Id, FeatureCatalog.Target(entry.Kind));
			return;
		case "artwork":
		case "diff":
		case "references":
		case "batch":
			await OpenToolbox(entry.Target);
			return;
		}
		ShowPage(entry.Target);
	}

	private void JumpToEntry(string? id, string page)
	{
		if (string.IsNullOrWhiteSpace(id) || _project == null)
		{
			return;
		}
		(string, ListBox, string)[] array = new (string, ListBox, string)[3]
		{
			("cards", CardList, "CardInfo.xml"),
			("keypages", KeypageList, KeypageFile),
			("passives", PassiveList, "PassiveList.xml")
		};
		for (int i = 0; i < array.Length; i++)
		{
			(string, ListBox, string) tuple = array[i];
			if (tuple.Item1 != page)
			{
				continue;
			}
			if (!tuple.Item2.Items.OfType<EditorItem>().Any((EditorItem x) => x.Id.Equals(id, StringComparison.OrdinalIgnoreCase)))
			{
				TextBox textBox;
				if (page == "cards")
				{
					textBox = CardSearch;
				}
				else
				{
					textBox = ((page == "keypages") ? KeypageSearch : PassiveSearch);
				}
				if (!string.IsNullOrWhiteSpace(textBox.Text))
				{
					textBox.Text = "";
					ListBox item = tuple.Item2;
					string item2 = tuple.Item3;
					string tag;
					if (page == "cards")
					{
						tag = "Card";
					}
					else
					{
						tag = ((page == "keypages") ? "Book" : "Passive");
					}
					ReloadList(item, "", item2, tag);
				}
			}
			EditorItem editorItem = tuple.Item2.Items.OfType<EditorItem>().FirstOrDefault((EditorItem x) => x.Id.Equals(id, StringComparison.OrdinalIgnoreCase));
			if ((object)editorItem != null)
			{
				ShowPage(tuple.Item1);
				tuple.Item2.SelectedItem = editorItem;
				tuple.Item2.ScrollIntoView(editorItem);
				SetStatus("已定位：" + id);
				return;
			}
		}
		SetStatus("未在已加载列表中找到 " + id + "，可用项目搜索查看文件位置。");
	}
}
