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
	private void ConnectInspector()
	{
		ToggleInspector.Click += (object? _, RoutedEventArgs _) =>
		{
			SetInspector(!_settings.InspectorOpen);
		};
		CloseInspector.Click += (object? _, RoutedEventArgs _) =>
		{
			SetInspector(show: false);
		};
		FloatInspector.Click += (object? _, RoutedEventArgs _) =>
		{
			_settings.InspectorFloating = !_settings.InspectorFloating;
			SetInspector(show: true);
		};
		WidenInspector.Click += (object? _, RoutedEventArgs _) =>
		{
			ResizeInspector(20);
		};
		NarrowInspector.Click += (object? _, RoutedEventArgs _) =>
		{
			ResizeInspector(-20);
		};
		InspectorName.PropertyChanged += (object? _, AvaloniaPropertyChangedEventArgs e) =>
		{
			if (!_inspectorLoading && !_busy && InspectorActive && e.Property == TextBox.TextProperty)
			{
				(string, TextBox, NumericUpDown, string, string)? tuple = InspectorFields();
				if (tuple.HasValue)
				{
					tuple.GetValueOrDefault().Item2.Text = InspectorName.Text;
				}
			}
		};
		InspectorMetric.ValueChanged += (object? _, NumericUpDownValueChangedEventArgs _) =>
		{
			if (!_inspectorLoading && !_busy && InspectorActive)
			{
				(string, TextBox, NumericUpDown, string, string)? tuple = InspectorFields();
				if (tuple.HasValue)
				{
					tuple.GetValueOrDefault().Item3.Value = InspectorMetric.Value;
				}
			}
		};
		InspectDetails.Click += Advanced_Click;
		InspectLinks.Click += Links_Click;
		InspectorHelp.Click += Guide_Click;
		InspectXml.Click += async (object? _, RoutedEventArgs _) =>
		{
			await InspectSourceAsync();
		};
		InspectVisual.Click += (object? _, RoutedEventArgs _) =>
		{
			ReturnToForm();
		};
		RulePreviewSource.Click += (object? _, RoutedEventArgs _) =>
		{
			PreviewRuleSource();
		};
		InspectRule.Click += (object? _, RoutedEventArgs _) =>
		{
			PreviewRuleSource();
		};
		Opened += (object? _, EventArgs _) =>
		{
			RefreshInspectorDock();
		};
		Closed += (object? _, EventArgs _) =>
		{
			CloseInspectorWindow();
		};
	}

	private void SetInspector(bool show)
	{
		_settings.InspectorOpen = show;
		RefreshInspectorDock();
		RememberDock();
	}

	private void ResizeInspector(int delta)
	{
		_settings.InspectorWidth = Math.Clamp(_settings.InspectorWidth + delta, 240, 440);
		RefreshInspectorDock();
		RememberDock();
	}

	private void CloseInspectorWindow()
	{
		Window? inspectorWindow = _inspectorWindow;
		_inspectorWindow = null;
		inspectorWindow?.Close();
	}

	private void RefreshInspectorDock()
	{
		ToggleInspector.IsVisible = EnabledFeature("inspector");
		RulePreviewSource.IsVisible = CanPreviewRule;
		bool flag = InspectorActive && _settings.InspectorFloating;
		if (!flag)
		{
			CloseInspectorWindow();
		}
		InspectorHost.IsVisible = InspectorActive && !flag;
		InspectorHost.Width = _settings.InspectorWidth;
		Button narrowInspector = NarrowInspector;
		bool isVisible = (WidenInspector.IsVisible = !flag);
		narrowInspector.IsVisible = isVisible;
		NarrowInspector.IsEnabled = _settings.InspectorWidth > 240;
		WidenInspector.IsEnabled = _settings.InspectorWidth < 440;
		FloatInspector.Content = (flag ? "停靠" : "浮动");
		if (flag && _inspectorWindow == null && IsVisible)
		{
			InspectorHost.Child = null;
			Window window = new Window
			{
				Title = "属性检查器",
				Content = InspectorPane,
				Width = _settings.InspectorWidth + 30,
				Height = 600.0,
				MinWidth = 256.0,
				MinHeight = 325.0
			};
			_inspectorWindow = window;
			window.Closed += (object? _, EventArgs _) =>
			{
				window.Content = null;
				if (window == _inspectorWindow)
				{
					_inspectorWindow = null;
					if (!_dockClosed && IsVisible)
					{
						SetInspector(show: false);
					}
				}
			};
			window.KeyDown += (object? _, KeyEventArgs e) =>
			{
				if (MatchesShortcut("save", e))
				{
					WorkspaceKeyDown(window, e);
				}
			};
			window.Show(this);
		}
		if (!flag && InspectorHost.Child == null)
		{
			InspectorHost.Child = InspectorPane;
		}
		RefreshInspector();
	}

	private (string Category, TextBox Name, NumericUpDown Metric, string Label, string Id)? InspectorFields()
	{
		return _currentPage switch
		{
			"cards" => ((string Category, TextBox Name, NumericUpDown Metric, string Label, string Id)?)("Card", CardName, CardCost, "光芒消耗", CardId.Text ?? ""), 
			"keypages" => ("Keypage", KeypageName, KeypageHp, "体力", KeypageId.Text ?? ""), 
			"passives" => ("Passive", PassiveName, PassiveCost, "归属费用", PassiveId.Text ?? ""), 
			_ => null, 
		};
	}

	private InspectorTarget? InspectorSelection()
	{
		if (_project == null)
		{
			return null;
		}
		if (_currentPage == "receptions")
		{
			InvitationEntry invitationOriginal = _invitationOriginal;
			if ((object)invitationOriginal != null)
			{
				return new InspectorTarget(invitationOriginal.Path, new RecordKey(_invitationTable.Key, _invitationTable.Id(invitationOriginal.Data)), invitationOriginal.Data, _invitationTable);
			}
		}
		(string, TextBox, NumericUpDown, string, string)? tuple = InspectorFields();
		if (tuple.HasValue)
		{
			(string, TextBox, NumericUpDown, string, string) valueOrDefault = tuple.GetValueOrDefault();
			if (_formRevisions.TryGetValue(valueOrDefault.Item1, out FormRevision value) && !(valueOrDefault.Item5 != value.Data.Attribute("ID")?.Value.Trim()))
			{
				string dataPath = value.DataPath;
				string item = valueOrDefault.Item1;
				string table;
				if (item == "Card")
				{
					table = "CardInfo";
				}
				else
				{
					table = ((!(item == "Keypage")) ? "Passive" : System.IO.Path.GetFileNameWithoutExtension(KeypageFile));
				}
				return new InspectorTarget(dataPath, new RecordKey(table, valueOrDefault.Item5), value.Data);
			}
		}
		return null;
	}

	private void RefreshInspector()
	{
		if (!InspectorActive || _inspectorLoading)
		{
			return;
		}
		_inspectorLoading = true;
		try
		{
			InspectorTarget inspectorTarget = InspectorSelection();
			InspectorTitle.Text = PageTitle.Text;
			InspectorHelp.IsVisible = EnabledFeature("help");
			InspectDetails.IsVisible = (object)inspectorTarget != null && (object)inspectorTarget.Table == null && EnabledFeature("extras");
			InspectLinks.IsVisible = inspectorTarget != null && EnabledFeature("links");
			InspectXml.IsVisible = inspectorTarget != null && EnabledFeature("xml");
			Button inspectVisual = InspectVisual;
			int isVisible;
			if (_currentPage == "xml")
			{
				InspectorTarget inspectorReturn = _inspectorReturn;
				if ((object)inspectorReturn != null && inspectorReturn.Path == _currentXmlPath)
				{
					isVisible = (EnabledFeature((inspectorReturn.Table == null) ? inspectorReturn.Key.Kind : "receptions") ? 1 : 0);
					goto IL_0111;
				}
			}
			isVisible = 0;
			goto IL_0111;
			IL_0111:
			inspectVisual.IsVisible = (byte)isVisible != 0;
			InspectRule.IsVisible = _currentPage == "rules" && CanPreviewRule;
			InspectorForm.IsVisible = false;
			InspectorState.Text = _project?.Title ?? "尚未打开工程";
			InspectorSummary.Text = PageSubtitle.Text;
			InspectorNote.Text = "";
			(string, TextBox, NumericUpDown, string, string)? tuple = InspectorFields();
			if (tuple.HasValue)
			{
				(string, TextBox, NumericUpDown, string, string) valueOrDefault = tuple.GetValueOrDefault();
				InspectorForm.IsVisible = true;
				InspectorName.Text = valueOrDefault.Item2.Text;
				InspectorMetricLabel.Text = valueOrDefault.Item4;
				InspectorMetric.Minimum = valueOrDefault.Item3.Minimum;
				InspectorMetric.Maximum = valueOrDefault.Item3.Maximum;
				InspectorMetric.Increment = valueOrDefault.Item3.Increment;
				InspectorMetric.Value = valueOrDefault.Item3.Value;
				InspectorState.Text = State(valueOrDefault.Item5, FormChanged(valueOrDefault.Item1), inspectorTarget != null);
				SelectableTextBlock inspectorSummary = InspectorSummary;
				string item = valueOrDefault.Item1;
				string text;
				if (item == "Card")
				{
					text = $"第 {CardChapterValue()} 章   ·   优先度 {CardPriority.Value}\n插图   {CardArtwork.Text}";
				}
				else
				{
					text = ((!(item == "Keypage")) ? PassiveDescription.Text : $"混乱 {KeypageBreak.Value}   ·   速度 {SpeedMin.Value} – {SpeedMax.Value}\n速度骰 {SpeedDice.Value}   ·   初始光芒 {StartLight.Value}");
				}
				inspectorSummary.Text = text;
				InspectorNote.Text = "这里和主表单共用草稿。按 Ctrl + S 保存。";
			}
			else
			{
				if (_currentPage == "receptions")
				{
					XElement invitationDraft = _invitationDraft;
					if (invitationDraft != null)
					{
						InspectorTitle.Text = _invitationTable.Label;
						InspectorState.Text = State(_invitationTable.Id(invitationDraft), InvitationDirty, inspectorTarget != null);
						InspectorSummary.Text = _invitationName + "\n" + _invitationTable.Summary(invitationDraft);
						goto IL_0647;
					}
				}
				if (_currentPage == "catalog" && CatalogList.SelectedItem is CatalogItem catalogItem)
				{
					InspectorState.Text = catalogItem.Origin + "   ·   只读";
					InspectorTitle.Text = catalogItem.Name;
					InspectorSummary.Text = $"{catalogItem.Kind}   ·   {catalogItem.Id}\n{catalogItem.Source}\n{catalogItem.Summary}";
				}
				else if (_currentPage == "xml")
				{
					InspectorState.Text = (XmlDirty ? "未保存" : "工作台");
					InspectorSummary.Text = XmlLocation.Text;
					InspectorNote.Text = "保存后会重新读取可映射字段。返回前请先处理当前修改。";
				}
				else if (_currentPage == "code")
				{
					InspectorState.Text = (CodeDirty ? "未保存" : "工作台");
					InspectorSummary.Text = CodeLocation.Text;
					InspectorNote.Text = "手写代码独立保存，无法自动还原为规则。";
				}
				else if (_currentPage == "rules")
				{
					InspectorState.Text = (_ruleDirty ? "规则有未保存修改" : "当前规则");
					InspectorSummary.Text = RuleDescription.Text;
					InspectorNote.Text = "先保存规则，再填入书页或被动。修改后需重新编译。";
				}
			}
			goto IL_0647;
			IL_0647:
			if (inspectorTarget != null)
			{
				TextBlock inspectorNote = InspectorNote;
				inspectorNote.Text = inspectorNote.Text + "\n来自 " + System.IO.Path.GetFileName(inspectorTarget.Path) + "。";
				if (EnabledFeature("xml"))
				{
					InspectorNote.Text += "\n定位会打开已保存的数据。扩展字段可能仅在源文件中可见。";
				}
			}
		}
		finally
		{
			_inspectorLoading = false;
		}
		static string State(string id, bool dirty, bool saved)
		{
			string obj = ((id.Length == 0) ? "未编号" : ("ID  " + id));
			string text2;
			if (dirty)
			{
				text2 = "未保存";
			}
			else
			{
				text2 = (saved ? "已载入" : "新建");
			}
			return obj + "   ·   " + text2;
		}
	}

	private async Task InspectSourceAsync()
	{
		if (_busy || _project == null || !EnabledFeature("xml"))
		{
			return;
		}
		InspectorTarget target = InspectorSelection();
		if ((object)target == null)
		{
			return;
		}
		if (XmlDirty || HasFormDrafts)
		{
			SetStatus("已保留所有草稿。请先保存表单及 XML 修改，再定位到源文件。");
			return;
		}
		try
		{
			string relativePath = System.IO.Path.GetRelativePath(_project.RootPath, target.Path);
			XElement xElement = XElement.Load(ModProjectService.ProjectPath(_project, relativePath), LoadOptions.SetLineInfo);
			XElement[] array = (target.Table?.Rows(xElement) ?? xElement.Elements(target.Row.Name)).Where((XElement row) => (target.Table?.Id(row) ?? row.Attribute("ID")?.Value.Trim()) == target.Key.Id).Take(2).ToArray();
			if (array.Length != 1)
			{
				throw new InvalidDataException("未找到唯一对应项。请刷新列表并检查编号。");
			}
			_inspectorReturn = target;
			await OpenXmlAsync(relativePath, ((IXmlLineInfo)array[0]).LineNumber);
		}
		catch (Exception ex)
		{
			SetStatus("无法定位记录。" + ex.Message);
		}
	}

	private void ReturnToForm()
	{
		if (_busy)
		{
			return;
		}
		InspectorTarget target = _inspectorReturn;
		if ((object)target == null || _currentXmlPath != target.Path)
		{
			return;
		}
		if (XmlDirty || HasFormDrafts)
		{
			SetStatus("已保留当前修改。请先保存草稿，再返回可视化。");
			return;
		}
		InvitationTable table = target.Table;
		if (table != null)
		{
			if (EnabledFeature("receptions"))
			{
				ShowPage("receptions", table);
				if (_invitationItems.Any((InvitationEntry i) => table.Id(i.Data) == target.Key.Id))
				{
					ReloadInvitation(table, target.Key.Id);
				}
				else
				{
					SetStatus("原记录已删除或改号，请重新选择。");
				}
			}
		}
		else if (EnabledFeature(target.Key.Kind))
		{
			ApplyJump(new QuickJumpEntry(target.Key.Kind, "", "", "entry", target.Key.Id));
		}
	}

	private async void PreviewRuleSource()
	{
		if (!CanPreviewRule || _busy)
		{
			return;
		}
		try
		{
			string text = CurrentRule().Generate();
			StudioPanel studioPanel = new StudioPanel("规则源码预览", "根据当前规则即时生成，只读。手写代码和工程文件保持原样。", 830.0);
			studioPanel.Body.Children.Add(new TextBox
			{
				IsReadOnly = true,
				AcceptsReturn = true,
				Text = text,
				TextWrapping = TextWrapping.Wrap,
				FontFamily = CodePreviewEditor.FontFamily
			});
			StudioPanel.Command(studioPanel.Actions, "关闭", studioPanel.Close);
			await studioPanel.ShowDialog(this);
		}
		catch (Exception ex)
		{
			SetStatus("无法预览规则。" + ex.Message);
		}
	}
}
