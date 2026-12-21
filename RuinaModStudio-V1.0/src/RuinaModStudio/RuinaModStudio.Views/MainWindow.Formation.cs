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
	private Control FormationView(XElement wave)
	{
		StackPanel stackPanel = new StackPanel
		{
			Spacing = 5.0
		};
		if (!EnabledFeature("formation"))
		{
			return stackPanel;
		}
		Canvas field = new Canvas
		{
			Width = 550.0,
			Height = 178.0,
			Background = new SolidColorBrush(Color.Parse("#191c20"))
		};
		TextBlock hint = Guidance("");
		Dictionary<string, string> names = ChoicesFor("EnemyUnit");
		stackPanel.Children.Add(hint);
		stackPanel.Children.Add(new Viewbox
		{
			Child = field,
			Stretch = Stretch.Uniform,
			MaxHeight = 220.0
		});
		int? marked = null;
		string last = "";
		object lastCatalog = null;
		List<Button> slots = new List<Button>();
		ComboBox local;
		Button handle;
		if (EnabledFeature("unitGestures"))
		{
			local = new ComboBox
			{
				ItemsSource = names.Select((KeyValuePair<string, string> n) => new EditorItem(n.Key, n.Key + "  ·  " + n.Value)).ToList(),
				SelectedIndex = ((names.Count == 0) ? (-1) : 0),
				PlaceholderText = "暂无工程敌人",
				HorizontalAlignment = HorizontalAlignment.Stretch,
				MaxDropDownHeight = 225.0
			};
			handle = CommandButton("＋ 点按或拖入敌方", () =>
			{
				Insert(wave.Elements("Unit").Count());
			}, names.Count != 0);
			ToolTip.SetTip(handle, "拖入敌方空白区可追加，拖至敌人上可插入到它之前。");
			stackPanel.Children.Add(Columns("*,Auto", local, handle));
			TextBlock message = Guidance("拖动敌人可交换位置。将选中的本地敌人拖入左侧可加入当前波次。");
			stackPanel.Children.Add(message);
			string help = message.Text;
			bool adding = false;
			DraftDrag.Attach(stackPanel, (PointerPressedEventArgs e) =>
			{
				int? num = Start(e);
				adding = num == -1;
				return num;
			}, (PointerEventArgs e) =>
			{
				if (adding && DraftDrag.Over(handle, e))
				{
					return -1;
				}
				int? num = Slot(e);
				if (num.HasValue)
				{
					return num.GetValueOrDefault();
				}
				return (!adding || !DraftDrag.Over(field, e) || !(e.GetPosition(field).X < 274.0)) ? ((int?)null) : new int?(slots.Count);
			}, (int from, int to) =>
			{
				if (from == -1)
				{
					Insert(to);
				}
				else
				{
					Swap(from, to);
				}
			}, (int? to) =>
			{
				TextBlock textBlock = message;
				int? num = to;
				string text = ((!num.HasValue) ? help : ((num != -1) ? ((to == slots.Count) ? "松开追加至波次末尾。" : ((!adding) ? $"松开与第 {to + 1} 位交换。" : $"松开插入到第 {to + 1} 位之前。")) : "向左侧敌方区域拖动，移出取消。"));
				textBlock.Text = text;
				for (int i = 0; i < slots.Count; i++)
				{
					slots[i].Classes.Set("primary", to == i || (!to.HasValue && marked == i));
				}
			}, (int index) =>
			{
				if (index == -1)
				{
					Insert(slots.Count);
				}
				else
				{
					Choose(index);
				}
			});
		}
		if (EnabledFeature("links"))
		{
			stackPanel.Children.Add(CommandButton("查看选中敌人的配装与掉落", async () =>
			{
				if (marked.HasValue)
				{
					int valueOrDefault = marked.GetValueOrDefault();
					XElement xElement = wave.Elements("Unit").ElementAtOrDefault(valueOrDefault);
					if (xElement != null)
					{
						string text = ((string?)xElement.Attribute("Pid"))?.Trim();
						if (xElement.HasElements || (!string.IsNullOrEmpty(text) && text != _project?.Id))
						{
							SetStatus("该位置使用外部或扩展引用，请在对应来源查看。");
						}
						else
						{
							await ShowLinks(new RecordKey("EnemyUnit", xElement.Value.Trim()), fromWave: true);
						}
						return;
					}
				}
				SetStatus("请先在阵型中点选一个敌人。");
			}));
		}
		_waveUpdates.Add(Paint);
		Paint();
		return stackPanel;
		void Choose(int index)
		{
			if (marked.HasValue)
			{
				int valueOrDefault = marked.GetValueOrDefault();
				marked = null;
				if (valueOrDefault == index)
				{
					Paint();
				}
				else
				{
					Swap(valueOrDefault, index);
				}
			}
			else
			{
				marked = index;
				Paint();
			}
		}
		void Insert(int at)
		{
			if (local.SelectedItem is EditorItem editorItem)
			{
				XElement content = new XElement("Unit", editorItem.Id);
				XElement xElement = wave.Elements("Unit").ElementAtOrDefault(at);
				if (xElement != null)
				{
					xElement.AddBeforeSelf(content);
				}
				else
				{
					XElement xElement2 = wave.Elements("Unit").LastOrDefault();
					if (xElement2 != null)
					{
						xElement2.AddAfterSelf(content);
					}
					else
					{
						wave.AddFirst(content);
					}
				}
				RenderInvitation();
			}
		}
		void Paint()
		{
			XElement[] array = wave.Elements("Unit").ToArray();
			string id = wave.Element("Formation")?.Value ?? "";
			int.TryParse(wave.Element("AvailableUnit")?.Value, out var result);
			string text = $"{id}:{result}:{marked}:" + string.Join(";", array.Select((XElement u) => (string?)u.Attribute("Pid") + "/" + u.Value));
			CatalogResult catalogResult = (_fromGame ? _catalog : null);
			if (!(text == last) || !ReferenceEquals(lastCatalog, catalogResult))
			{
				lastCatalog = catalogResult;
				last = text;
				slots.Clear();
				field.Children.Clear();
				CatalogItem catalogItem = ((!_fromGame) ? null : _catalog?.Items.FirstOrDefault((CatalogItem catalogItem2) => catalogItem2.Origin == "原版" && catalogItem2.Kind == "阵型" && catalogItem2.Id == id));
				(double, double)[] array2 = ((catalogItem == null) ? Array.Empty<(double, double)>() : XElement.Parse(catalogItem.Xml).Descendants("Vector").Select((XElement vec) =>
				{
					double.TryParse((string?)vec.Attribute("x"), NumberStyles.Float, CultureInfo.InvariantCulture, out var result2);
					double.TryParse((string?)vec.Attribute("y"), NumberStyles.Float, CultureInfo.InvariantCulture, out var result3);
					return (x: result2, y: result3);
				})
					.ToArray());
				bool flag = array2.Length >= array.Length && array2.Length != 0;
				string text2;
				if (catalogResult == null)
				{
					text2 = "位置示意 · 请先读取原版阵型数据";
				}
				else
				{
					text2 = ((catalogItem == null) ? ("位置示意 · 原版数据中没有阵型 " + id) : $"位置示意 · 阵型 {id} 只有 {array2.Length} 个坐标，当前有 {array.Length} 人");
				}
				hint.Text = (flag ? ("阵型 " + id + " · 原版相对坐标") : text2) + ((!marked.HasValue) ? "    依次点选两个敌人可交换位置" : "    请再点选一个位置，重复点选可取消");
				Put(new Border
				{
					Width = 1.0,
					Height = 145.0,
					Background = Brushes.DimGray
				}, 274.0, 16.0);
				Put(new TextBlock
				{
					Text = $"敌方  ·  {array.Length}",
					Foreground = Brushes.Wheat,
					FontSize = 12.0
				}, 14.0, 7.0);
				Put(new TextBlock
				{
					Text = $"司书  ·  {result}（示意）",
					Foreground = Brushes.LightBlue,
					FontSize = 12.0
				}, 293.0, 7.0);
				int num = Math.Max(3, (Math.Max(array.Length, Math.Clamp(result, 0, 12)) + 1) / 2);
				field.Height = 36 + num * 46;
				List<Point> used = new List<Point>();
				for (int num2 = 0; num2 < array.Length; num2++)
				{
					int index = num2;
					XElement xElement = array[num2];
					double x = 10 + num2 % 2 * 130;
					double y = 32 + num2 / 2 * 46;
					if (flag)
					{
						IEnumerable<double> source = array2.Select(((double x, double y) p) => p.x);
						IEnumerable<double> source2 = array2.Select(((double x, double y) p) => p.y);
						x = 10.0 + (source.Max() - array2[num2].Item1) * 130.0 / Math.Max(1.0, source.Max() - source.Min());
						y = 32.0 + (source2.Max() - array2[num2].Item2) * (field.Height - 80.0) / Math.Max(1.0, source2.Max() - source2.Min());
						if (used.Any((Point p) => Math.Abs(p.X - x) < 122.0 && Math.Abs(p.Y - y) < 39.0))
						{
							Point point = (from i in Enumerable.Range(0, num * 2)
								select new Point(10 + i % 2 * 130, 32 + i / 2 * 46)).FirstOrDefault((Point pos) => used.All((Point p) => Math.Abs(p.X - pos.X) >= 122.0 || Math.Abs(p.Y - pos.Y) >= 39.0));
							x = point.X;
							y = point.Y;
						}
					}
					used.Add(new Point(x, y));
					string text3 = (string?)xElement.Attribute("Pid");
					string text4 = ((!string.IsNullOrWhiteSpace(text3) && text3 != _project?.Id) ? (text3 + " · " + xElement.Value) : names.GetValueOrDefault(xElement.Value, xElement.Value));
					Button button = CommandButton("", () =>
					{
						Choose(index);
					});
					slots.Add(button);
					button.Content = new TextBlock
					{
						Text = $"{index + 1}  {((text4.Length == 0) ? "未选择" : text4)}",
						TextTrimming = TextTrimming.CharacterEllipsis,
						MaxWidth = 99.0,
						FontSize = 12.0
					};
					button.Width = 120.0;
					button.Height = 38.0;
					button.Padding = new Thickness(8.0, 4.0);
					button.Classes.Set("primary", marked == index);
					ToolTip.SetTip(button, $"位置 {index + 1}  ·  {text4}  ·  ID {xElement.Value}");
					Put(button, x, y);
				}
				for (int num3 = 0; num3 < Math.Clamp(result, 0, 12); num3++)
				{
					Put(new Border
					{
						Width = 119.0,
						Height = 36.0,
						CornerRadius = new CornerRadius(5.0),
						Background = new SolidColorBrush(Color.Parse("#243344")),
						Child = new TextBlock
						{
							Text = $"司书位置  {num3 + 1}",
							Foreground = Brushes.LightBlue,
							FontSize = 12.0,
							HorizontalAlignment = HorizontalAlignment.Center,
							VerticalAlignment = VerticalAlignment.Center
						}
					}, 292 + num3 % 2 * 127, 33 + num3 / 2 * 46);
				}
			}
		}
		void Put(Control child, double x, double y)
		{
			Canvas.SetLeft(child, x);
			Canvas.SetTop(child, y);
			field.Children.Add(child);
		}
		int? Slot(PointerEventArgs e)
		{
			if (!DraftDrag.Over(field, e))
			{
				return null;
			}
			int num = slots.FindIndex((Button b) => DraftDrag.Over(b, e));
			if (num >= 0)
			{
				return num;
			}
			return null;
		}
		int? Start(PointerPressedEventArgs e)
		{
			if (!handle.IsEnabled || !DraftDrag.Over(handle, e))
			{
				return Slot(e);
			}
			return -1;
		}
		void Swap(int first, int second)
		{
			if (first != second)
			{
				XElement[] array = wave.Elements("Unit").ToArray();
				XElement content = new XElement(array[first]);
				array[first].ReplaceWith(new XElement(array[second]));
				array[second].ReplaceWith(content);
				RenderInvitation();
			}
		}
	}
}
