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
	private async void ValidationNote_Click(object? sender, RoutedEventArgs e)
	{
		if (!EnabledFeature("evidence"))
		{
			return;
		}
		ModProject mod = _project;
		if (mod == null)
		{
			SetStatus("请先打开工程。");
			return;
		}
		StudioPanel panel = new StudioPanel("验证记录", "按具体场景选择有证据支持的最高等级。记录由作者填写，编辑器不会把静态检查自动提升为游戏实测。每次保存生成一份独立的本地 JSON。", 790.0, 760.0);
		TextBox scope = panel.Field("验证场景或文件");
		ComboBox grade = new ComboBox
		{
			ItemsSource = VerificationEvidence.Levels,
			SelectedIndex = 0
		};
		panel.Body.Children.Add(grade);
		TextBox env = panel.Field("环境与版本", Environment.OSVersion?.ToString() + " / .NET " + Environment.Version);
		TextBox proof = panel.Field("操作、结果与证据位置");
		TextBox gaps = panel.Field("未验证范围或不适用原因");
		TextBox[] array = new TextBox[4] { scope, env, proof, gaps };
		for (int i = 0; i < array.Length; i++)
		{
			array[i].MaxLength = 8192;
		}
		ListBox list = new ListBox
		{
			Height = 100.0
		};
		TextBox text = new TextBox
		{
			Height = 90.0,
			AcceptsReturn = true,
			TextWrapping = TextWrapping.Wrap,
			IsReadOnly = true
		};
		panel.Body.Children.Add(StudioPanel.Note("当前工程最近 100 份记录"));
		panel.Body.Children.Add(list);
		panel.Body.Children.Add(text);
		list.SelectionChanged += (object? _, SelectionChangedEventArgs _) =>
		{
			text.Text = ((list.SelectedItem is VerificationEvidence verificationEvidence) ? $"{verificationEvidence.Kind}   ·   {verificationEvidence.Level}   ·   {verificationEvidence.Scope}\n{verificationEvidence.Environment}\n依据    {verificationEvidence.Evidence}\n边界    {verificationEvidence.Limitations}" : "");
		};
		panel.Run("新增记录", () =>
		{
			string text2 = VerificationEvidence.Save(mod, scope.Text ?? "", grade.SelectedIndex, env.Text ?? "", proof.Text ?? "", gaps.Text ?? "");
			Refresh();
			panel.Status.Text = "已保存至 " + text2;
			return Task.CompletedTask;
		}, primary: true);
		try
		{
			Refresh();
		}
		catch (Exception ex)
		{
			panel.Status.Text = ex.Message;
		}
		await panel.ShowDialog(this);
		void Refresh()
		{
			list.ItemsSource = VerificationEvidence.Recent(mod);
			list.SelectedIndex = ((list.ItemCount <= 0) ? (-1) : 0);
		}
	}

	private async void ExportSets_Click(object? sender, RoutedEventArgs e)
	{
		if (!EnabledFeature("deliverySets"))
		{
			return;
		}
		ModProject mod = _project;
		if (mod == null)
		{
			SetStatus("请先打开工程。");
			return;
		}
		if (HasFormDrafts || XmlDirty || CodeDirty)
		{
			SetStatus("请先保存或放弃未写入的草稿。");
			return;
		}
		StudioPanel panel = new StudioPanel("分类导出", "选择用途后先预览，再确认导出到 RuinaData/Exports 下的新位置。只处理本地文件。分享前请核对 DLL、个人信息及素材授权。", 830.0, 680.0);
		Dictionary<string, ModProjectService.DeliveryKind?> kinds = new Dictionary<string, ModProjectService.DeliveryKind?> { ["游戏运行目录"] = ModProjectService.DeliveryKind.Runtime };
		if (EnabledFeature("runtimeZip"))
		{
			kinds.Add("运行 ZIP", ModProjectService.DeliveryKind.Zip);
		}
		if (EnabledFeature("workshopFolder"))
		{
			kinds.Add("工坊上传目录", ModProjectService.DeliveryKind.Workshop);
		}
		if (EnabledFeature("sourceBackup"))
		{
			kinds.Add("完整工程备份（含源码）", ModProjectService.DeliveryKind.Source);
		}
		if (EnabledFeature("mediaExport"))
		{
			kinds.Add("独立素材包", ModProjectService.DeliveryKind.Media);
		}
		if (EnabledFeature("deltaExport"))
		{
			kinds.Add("增量更新包", ModProjectService.DeliveryKind.Delta);
		}
		if (EnabledFeature("library"))
		{
			kinds.Add("个人模板包", null);
		}
		if (EnabledFeature("checkExport"))
		{
			kinds.Add("诊断报告", null);
		}
		ComboBox select = new ComboBox
		{
			ItemsSource = kinds.Keys.ToArray(),
			SelectedIndex = 0
		};
		TextBlock note = StudioPanel.Note("");
		ListBox list = new ListBox
		{
			Height = 300.0
		};
		panel.Body.Children.Add(select);
		panel.Body.Children.Add(note);
		panel.Body.Children.Add(list);
		ModProjectService.DeliverySet plan = null;
		string name = "";
		select.SelectionChanged += (object? _, SelectionChangedEventArgs _) =>
		{
			Reset();
		};
		Reset();
		panel.Run("预览内容", async () =>
		{
			Reset();
			ModProjectService.DeliveryKind? deliveryKind = kinds[name];
			if (deliveryKind.HasValue)
			{
				ModProjectService.DeliveryKind kind = deliveryKind.GetValueOrDefault();
				string previous = null;
				if (kind == ModProjectService.DeliveryKind.Delta)
				{
					previous = (await panel.StorageProvider.OpenFilePickerAsync(new FilePickerOpenOptions
					{
						Title = "选择上次发布 ZIP",
						AllowMultiple = false,
						FileTypeFilter = new _003C_003Ez__ReadOnlySingleElementList<FilePickerFileType>(new FilePickerFileType("发布包")
						{
							Patterns = new _003C_003Ez__ReadOnlySingleElementList<string>("*.zip")
						})
					})).FirstOrDefault()?.TryGetLocalPath();
					if (previous == null)
					{
						return;
					}
				}
				plan = await Task.Run(() => _service.PreviewSet(mod, kind, previous));
			}
			else if (name == "个人模板包")
			{
				string[] array = await Task.Run(() => (from t in _templateService.List()
					select t.ToString()).ToArray());
				plan = new ModProjectService.DeliverySet(array, array.Length, _templateService.ExportAll);
			}
			else
			{
				bool extended = EnabledFeature("deliveryChecks");
				IReadOnlyList<ValidationFinding> rows = await Task.Run(() => (!extended) ? _service.Inspect(mod) : _service.ReviewDelivery(mod));
				List<string> list2 = new List<string>();
				list2.Add(CheckReport.Summary(rows));
				list2.AddRange(rows.Select(CheckReport.Format));
				plan = new ModProjectService.DeliverySet(list2.ToArray(), 1, (string path) =>
				{
					CheckReport.Export(mod, rows, path);
				});
			}
			list.ItemsSource = plan.Rows;
			panel.Status.Text = ((plan.Count == 0) ? "无可导出变化。" : $"共 {plan.Count} 项将导出或记录变化。请核对预览。");
		});
		panel.Run("确认导出", async () =>
		{
			if (plan == null || plan.Count == 0)
			{
				throw new InvalidOperationException("请先预览有内容的项目。");
			}
			bool flag;
			switch (kinds[name])
			{
			case ModProjectService.DeliveryKind.Runtime:
			case ModProjectService.DeliveryKind.Workshop:
				flag = true;
				break;
			default:
				flag = false;
				break;
			}
			string value = (flag ? "" : ((name == "诊断报告") ? ".json" : ".zip"));
			string output = System.IO.Path.Combine(PortableLayout.Exports, $"{ModProjectService.SafeName(mod.Id)}-{name}-{DateTime.Now:yyyyMMdd-HHmmss-fff}{value}");
			await Task.Run(() =>
			{
				plan.Write(output);
			});
			panel.Status.Text = "已保存至 " + output;
			plan = null;
		}, primary: true);
		await panel.ShowDialog(this);
		void Reset()
		{
			name = (select.SelectedItem as string) ?? kinds.Keys.First();
			plan = null;
			list.ItemsSource = null;
			panel.Status.Text = "";
			TextBlock textBlock = note;
			textBlock.Text = name switch
			{
				"增量更新包" => "预览时选择同一工程的上次发布 ZIP。只打包变化的文件、使用说明及校验和删除清单，需在独立副本上合并。", 
				"独立素材包" => "按原路径收录发布范围内的常用图片、音频和视频，排除脚本、数据表及其他文件。", 
				"完整工程备份（含源码）" => "含 Code、图片方案、动作序列和剧情镜头。跳过缓存、链接、旧备份和根目录 ZIP。", 
				"个人模板包" => "包含个人模板库全部模板，可能含源码。排除工程文件和偏好设置。", 
				"诊断报告" => "包含项目标识、路径、静态检查结果和定位信息，排除源码与素材原文。", 
				"工坊上传目录" => "仅生成本地目录，后续上传由你手动完成。跳过 Code、备份和构建缓存。", 
				_ => "保留资源、游戏数据和 Assemblies，排除 Code、临时文件与缓存。", 
			};
		}
	}
}
