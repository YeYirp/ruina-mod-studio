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
	private async Task MotionAsync(string path)
	{
		ModProject project = _project;
		if (project == null)
		{
			return;
		}
		if (!System.IO.Path.GetFileName(path).Equals("ModInfo.xml", StringComparison.OrdinalIgnoreCase))
		{
			throw new InvalidDataException("请选择角色外观文件夹中的 ModInfo.Xml。");
		}
		if (XmlDirty)
		{
			throw new IOException("请先处理 XML 草稿。");
		}
		string baseline = File.ReadAllText(path);
		XDocument doc = XDocument.Parse(baseline, LoadOptions.PreserveWhitespace);
		XElement[] poses = doc.Root?.Element("ClothInfo")?.Elements().Where((XElement x) => x.Element("Pivot") != null).ToArray() ?? Array.Empty<XElement>();
		if (poses.Length == 0)
		{
			throw new InvalidDataException("未找到含 Pivot 的动作。");
		}
		StudioPanel panel = new StudioPanel("角色外观与动作", "编辑身体锚点、头部位置和方向。循环依次展示现有动作贴图，位置数值以原文件为准。", 770.0, 690.0);
		ComboBox pick = new ComboBox
		{
			ItemsSource = poses.Select((XElement x) => x.Name.LocalName).ToList()
		};
		Image image = new Image
		{
			Height = 220.0
		};
		WrapPanel fields = new WrapPanel();
		DispatcherTimer timer = new DispatcherTimer
		{
			Interval = TimeSpan.FromMilliseconds(450L)
		};
		timer.Tick += (object? _, EventArgs _) =>
		{
			pick.SelectedIndex = (pick.SelectedIndex + 1) % poses.Length;
		};
		panel.Body.Children.Add(pick);
		panel.Body.Children.Add(image);
		panel.Body.Children.Add(fields);
		pick.SelectionChanged += (object? _, SelectionChangedEventArgs _) =>
		{
			if (pick.SelectedIndex < 0)
			{
				return;
			}
			XElement xElement = poses[pick.SelectedIndex];
			fields.Children.Clear();
			try
			{
				ShowBitmap(image, null);
				string path2 = ModProjectService.ProjectPath(project, System.IO.Path.GetRelativePath(project.RootPath, System.IO.Path.GetDirectoryName(path)), "ClothCustom", xElement.Name.LocalName + ".png");
				if (File.Exists(path2))
				{
					using FileStream stream = File.OpenRead(path2);
					image.Source = Bitmap.DecodeToWidth(stream, 380);
					panel.Status.Text = System.IO.Path.GetFileName(path2);
				}
				else
				{
					panel.Status.Text = "缺少贴图 " + System.IO.Path.GetFileName(path2);
				}
				decimal result2 = default;
				foreach (XAttribute attr in (from n in xElement.Elements()
					where n.Name == "Pivot" || n.Name == "Head"
					select n).Attributes())
				{
					if (attr.Name == "head_enable")
					{
						CheckBox toggle = new CheckBox
						{
							Content = "显示头部",
							IsChecked = (bool.TryParse(attr.Value, out var result) & result)
						};
						toggle.IsCheckedChanged += (object? obj, RoutedEventArgs e) =>
						{
							attr.Value = (toggle.IsChecked == true).ToString();
						};
						fields.Children.Add(toggle);
					}
					else
					{
						bool flag;
						switch (attr.Name.LocalName)
						{
						case "head_x":
						case "head_y":
						case "pivot_x":
						case "pivot_y":
						case "rotation":
							flag = true;
							break;
						default:
							flag = false;
							break;
						}
						bool flag2 = !flag || !decimal.TryParse(attr.Value, NumberStyles.Float, CultureInfo.InvariantCulture, out result2);
						if (!flag2)
						{
							bool flag3 = ((result2 < -99999m || result2 > 99999m) ? true : false);
							flag2 = flag3;
						}
						if (!flag2)
						{
							Panel panel2 = fields;
							NumericUpDown field = Param(panel2, attr.Name.LocalName switch
							{
								"rotation" => "头部旋转", 
								"head_x" => "头部 X", 
								"head_y" => "头部 Y", 
								"pivot_x" => "锚点 X", 
								_ => "锚点 Y", 
							}, result2, 99999m, -99999m);
							field.ValueChanged += (object? obj, NumericUpDownValueChangedEventArgs e) =>
							{
								if (field.Value.HasValue)
								{
									attr.Value = field.Value.Value.ToString(CultureInfo.InvariantCulture);
								}
							};
						}
					}
				}
				XElement direction = xElement.Element("Direction");
				if (direction != null)
				{
					ComboBox choice = new ComboBox
					{
						ItemsSource = new string[3] { "Front", "Side", direction.Value }.Distinct().ToArray(),
						SelectedItem = direction.Value
					};
					choice.SelectionChanged += (object? obj, SelectionChangedEventArgs e) =>
					{
						if (choice.SelectedItem is string value)
						{
							direction.Value = value;
						}
					};
					fields.Children.Add(choice);
				}
			}
			catch (Exception ex)
			{
				panel.Status.Text = ex.Message;
			}
		};
		if (EnabledFeature("motionParts"))
		{
			string[] names = poses.Select((XElement n) => n.Name.LocalName).ToArray();
			panel.Body.Children.Add(StudioPanel.Note(MotionFrame.Inspect(project, path, names)));
			panel.Run("分层合成", async () =>
			{
				timer.Stop();
				await ComposeMotion(panel, path, doc, baseline, names, pick.SelectedIndex);
			});
		}
		pick.SelectedIndex = 0;
		panel.Closed += (object? _, EventArgs _) =>
		{
			timer.Stop();
			ShowBitmap(image, null);
		};
		if (EnabledFeature("motionLoop"))
		{
			StudioPanel.Command(panel.Actions, "循环预览", () =>
			{
				timer.Start();
			});
			StudioPanel.Command(panel.Actions, "停止", () =>
			{
				timer.Stop();
			});
		}
		panel.Run("保存动作参数", () =>
		{
			timer.Stop();
			XDeclaration declaration = doc.Declaration;
			string text = ((declaration != null) ? declaration.ToString() : "") + doc.ToString(SaveOptions.DisableFormatting);
			_service.SaveText(project, path, text, baseline);
			baseline = text;
			AfterDataChange();
			panel.Status.Text = "动作已保存，可使用项目撤销。";
			return Task.CompletedTask;
		}, primary: true);
		await panel.ShowDialog(this);
	}

	private async Task ComposeMotion(StudioPanel owner, string path, XDocument doc, string baseline, string[] poses, int index)
	{
		ModProject project = _project;
		if (project == null || !EnabledFeature("motionParts"))
		{
			return;
		}
		string[] images = await Task.Run(() => ArtStore.Assets(project).Where(ArtStore.Picture).ToArray());
		if (project != _project)
		{
			return;
		}
		string[] itemsSource = new string[1] { "无贴图" }.Concat(images).ToArray();
		StudioPanel panel = new StudioPanel("动作分层合成", "画布 512 × 512。选中部件后，单击画面设置中心，或填写偏移和旋转。合成图可另存为静态动作，连续帧和动态特效仅供编辑器预览。", 920.0, 795.0);
		Grid grid = new Grid
		{
			ColumnDefinitions = new ColumnDefinitions("306,*"),
			ColumnSpacing = 18.0
		};
		Image image = new Image
		{
			Width = 300.0,
			Height = 300.0
		};
		Border canvas = new Border
		{
			Child = image,
			Background = SolidColorBrush.Parse("#171718"),
			BorderThickness = new Thickness(1.0),
			BorderBrush = SolidColorBrush.Parse("#90764B"),
			Height = 302.0
		};
		StackPanel stackPanel = new StackPanel
		{
			Spacing = 7.0
		};
		Grid.SetColumn(stackPanel, 1);
		grid.Children.Add(canvas);
		grid.Children.Add(stackPanel);
		panel.Body.Children.Add(grid);
		ComboBox pose = new ComboBox
		{
			ItemsSource = poses,
			SelectedIndex = Math.Max(index, 0)
		};
		ComboBox part = new ComboBox
		{
			ItemsSource = MotionFrame.Labels,
			SelectedIndex = 0
		};
		ComboBox file = new ComboBox
		{
			ItemsSource = itemsSource,
			MaxWidth = 500.0,
			HorizontalAlignment = HorizontalAlignment.Stretch
		};
		CheckBox flip = new CheckBox
		{
			Content = "水平翻转"
		};
		stackPanel.Children.Add(StudioPanel.Note("目标动作    /    当前部件"));
		stackPanel.Children.Add(new WrapPanel
		{
			Children = 
			{
				(Control)pose,
				(Control)part,
				(Control)flip
			}
		});
		stackPanel.Children.Add(file);
		WrapPanel wrapPanel = new WrapPanel();
		stackPanel.Children.Add(wrapPanel);
		NumericUpDown x = Param(wrapPanel, "偏移 X", 0m, 1024m, -1024m);
		NumericUpDown y = Param(wrapPanel, "偏移 Y", 0m, 1024m, -1024m);
		NumericUpDown scale = Param(wrapPanel, "缩放 %", 100m, 400m, 1m);
		NumericUpDown angle = Param(wrapPanel, "旋转 °", 0m, 360m, -360m);
		bool framesEnabled = EnabledFeature("motionFrames");
		NumericUpDown delay = Param(wrapPanel, "时长 ms", 300m, 10000m, 50m);
		if (!framesEnabled)
		{
			wrapPanel.Children.RemoveAt(wrapPanel.Children.Count - 1);
		}
		DispatcherTimer timer = new DispatcherTimer();
		MotionPart[] parts = new MotionPart[4]
		{
			new MotionPart(),
			new MotionPart(),
			new MotionPart(),
			new MotionPart()
		};
		int active = 0;
		bool loading = false;
		bool closed = false;
		bool playing = false;
		SemaphoreSlim renderer = new SemaphoreSlim(1, 1);
		int request = 0;
		await Original();
		part.SelectionChanged += (object? _, SelectionChangedEventArgs _) =>
		{
			if (part.SelectedIndex >= 0)
			{
				Store();
				LoadPart(part.SelectedIndex);
			}
		};
		pose.SelectionChanged += async (object? _, SelectionChangedEventArgs _) =>
		{
			if (!loading && pose.SelectedIndex >= 0)
			{
				Stop();
				await Original();
			}
		};
		canvas.PointerPressed += async (object? _, PointerPressedEventArgs e) =>
		{
			Stop();
			Point position = e.GetPosition(image);
			x.Value = (int)Math.Round(position.X * 512.0 / 300.0 - 256.0);
			y.Value = (int)Math.Round(position.Y * 512.0 / 300.0 - 256.0);
			await Draw();
		};
		file.SelectionChanged += async (object? _, SelectionChangedEventArgs _) =>
		{
			if (!loading)
			{
				Stop();
				await Draw();
			}
		};
		flip.IsCheckedChanged += async (object? _, RoutedEventArgs _) =>
		{
			if (!loading)
			{
				Stop();
				await Draw();
			}
		};
		panel.Run("更新合成", async () =>
		{
			Stop();
			await Draw();
		});
		panel.Run("还原身体", async () =>
		{
			Stop();
			await Original();
		});
		List<MotionFrame> steps;
		ListBox list;
		int current;
		bool changing;
		if (framesEnabled)
		{
			steps = new List<MotionFrame>();
			string key = ArtStore.PathFor(path, "Motion");
			list = new ListBox
			{
				Height = 115.0
			};
			WrapPanel wrapPanel2 = new WrapPanel();
			panel.Body.Children.Add(StudioPanel.Note("动作序列按帧依次播放。请先添加或替换关键帧，再保存序列。每套外观保留一份本机序列。"));
			panel.Body.Children.Add(list);
			panel.Body.Children.Add(wrapPanel2);
			current = -1;
			changing = false;
			list.SelectionChanged += async (object? _, SelectionChangedEventArgs _) =>
			{
				if (!changing && list.SelectedIndex >= 0)
				{
					Stop();
					await Select(list.SelectedIndex);
				}
			};
			StudioPanel.Command(wrapPanel2, "添加帧", () =>
			{
				Edit(() =>
				{
					if (steps.Count >= 240)
					{
						throw new InvalidOperationException("已达到 240 帧上限。");
					}
					MotionFrame motionFrame = Current();
					motionFrame.Check(project);
					steps.Add(motionFrame);
					Refresh(steps.Count - 1);
				});
			});
			StudioPanel.Command(wrapPanel2, "替换帧", () =>
			{
				Edit(() =>
				{
					if (current < 0)
					{
						throw new InvalidOperationException("请先选择帧。");
					}
					MotionFrame motionFrame = Current();
					motionFrame.Check(project);
					steps[current] = motionFrame;
					Refresh(current);
				});
			});
			StudioPanel.Command(wrapPanel2, "上移帧", () =>
			{
				Edit(() =>
				{
					Move(-1);
				});
			});
			StudioPanel.Command(wrapPanel2, "下移帧", () =>
			{
				Edit(() =>
				{
					Move(1);
				});
			});
			StudioPanel.Command(wrapPanel2, "移除帧", () =>
			{
				Edit(() =>
				{
					if (current >= 0)
					{
						steps.RemoveAt(current);
						Refresh(-1);
					}
				});
			});
			panel.Run("保存序列", () =>
			{
				Stop();
				if (steps.Count == 0)
				{
					throw new InvalidOperationException("请先添加关键帧。");
				}
				foreach (MotionFrame item in steps)
				{
					item.Check(project);
				}
				ArtStore.Save(key, steps);
				panel.Status.Text = $"已保存 {steps.Count} 帧。";
				return Task.CompletedTask;
			});
			panel.Run("读取序列", async () =>
			{
				Stop();
				List<MotionFrame> list2 = ArtStore.Load<List<MotionFrame>>(key);
				bool flag = list2 == null;
				if (!flag)
				{
					int count = list2.Count;
					bool flag2 = ((count > 240 || count == 0) ? true : false);
					flag = flag2;
				}
				if (flag)
				{
					throw new InvalidOperationException("没有可读取的序列。");
				}
				foreach (MotionFrame item2 in list2)
				{
					item2.Check(project);
					if (!poses.Contains(item2.Pose))
					{
						throw new InvalidDataException("该外观缺少动作 " + item2.Pose);
					}
				}
				steps = list2;
				Refresh(0);
				await Select(0);
			});
			if (EnabledFeature("motionLoop"))
			{
				timer.Tick += async (object? _, EventArgs _) =>
				{
					timer.Stop();
					if (!(!playing | closed) && steps.Count != 0)
					{
						await Select((current + 1) % steps.Count);
						if (playing && !closed && current >= 0)
						{
							timer.Interval = TimeSpan.FromMilliseconds(steps[current].Duration);
							timer.Start();
						}
					}
				};
				panel.Run("循环播放", async () =>
				{
					if (steps.Count == 0)
					{
						throw new InvalidOperationException("请先添加关键帧。");
					}
					Stop();
					playing = true;
					await Select(Math.Max(0, current));
					if (playing)
					{
						timer.Interval = TimeSpan.FromMilliseconds(steps[current].Duration);
						timer.Start();
					}
				});
				StudioPanel.Command(panel.Actions, "停止", Stop);
			}
		}
		TextBox name = panel.Field("新外观名称", System.IO.Path.GetFileName(System.IO.Path.GetDirectoryName(path)) + "-副本");
		panel.Body.Children.Add(StudioPanel.Note("从当前参数新建独立外观。仅复制 ModInfo 和 ClothCustom 的 PNG，替换这一张静态贴图。已合成头部时关闭对应动作的游戏头部。可从核心书页选择新外观。"));
		panel.Run("另存独立外观", async () =>
		{
			Stop();
			MotionFrame frame = Current();
			string folder = (name.Text ?? "").Trim();
			string text = await Task.Run(() => _service.ExportSkin(project, path, baseline, doc, folder, frame));
			AfterDataChange();
			panel.Status.Text = "已保存新外观 " + text;
		}, primary: true);
		panel.Closed += (object? _, EventArgs _) =>
		{
			closed = true;
			timer.Stop();
			ShowBitmap(image, null);
		};
		await panel.ShowDialog(owner);
		MotionFrame Current()
		{
			Store();
			return new MotionFrame((string)pose.SelectedItem, Value(delay), parts.ToArray());
		}
		async Task Draw()
		{
			if (loading | closed)
			{
				return;
			}
			int generation = ++request;
			await renderer.WaitAsync();
			try
			{
				if (!closed && generation == request)
				{
					MotionFrame frame = Current();
					byte[] preview = await Task.Run(() => frame.Render(project));
					if (!closed && generation == request)
					{
						ShowBitmap(image, preview);
						panel.Status.Text = frame.ToString();
					}
				}
			}
			catch (Exception ex)
			{
				if (!closed && generation == request)
				{
					Stop();
					ShowBitmap(image, null);
					panel.Status.Text = ex.Message;
				}
			}
			finally
			{
				renderer.Release();
			}
		}
		void Edit(Action action)
		{
			Stop();
			try
			{
				action();
			}
			catch (Exception ex)
			{
				panel.Status.Text = ex.Message;
			}
		}
		void LoadPart(int i)
		{
			loading = true;
			active = i;
			MotionPart motionPart = parts[i];
			file.SelectedIndex = Array.IndexOf(images, motionPart.File) + 1;
			x.Value = motionPart.X;
			y.Value = motionPart.Y;
			scale.Value = motionPart.Scale;
			angle.Value = motionPart.Angle;
			flip.IsChecked = motionPart.Flip;
			loading = false;
		}
		void Move(int offset)
		{
			int num = current + offset;
			if (current >= 0 && num >= 0 && num < steps.Count)
			{
				List<MotionFrame> list2 = steps;
				int index2 = current;
				List<MotionFrame> list3 = steps;
				int index3 = num;
				MotionFrame value = steps[num];
				MotionFrame value2 = steps[current];
				list2[index2] = value;
				list3[index3] = value2;
				Refresh(num);
			}
		}
		async Task Original()
		{
			Store();
			string path2 = MotionFrame.PosePath(project, path, (string)pose.SelectedItem);
			parts[0] = new MotionPart(File.Exists(path2) ? System.IO.Path.GetRelativePath(project.RootPath, path2) : "");
			LoadPart(active);
			await Draw();
		}
		void Refresh(int i)
		{
			Stop();
			changing = true;
			try
			{
				list.ItemsSource = steps.ToArray();
				list.SelectedIndex = i;
				current = i;
			}
			finally
			{
				changing = false;
			}
			if (i >= 0)
			{
				list.ScrollIntoView(i);
			}
		}
		async Task Select(int i)
		{
			if (i >= 0 && i < steps.Count)
			{
				current = i;
				MotionFrame motionFrame = steps[i];
				loading = true;
				try
				{
					parts = motionFrame.Parts.ToArray();
					pose.SelectedItem = motionFrame.Pose;
					delay.Value = motionFrame.Duration;
					changing = true;
					list.SelectedIndex = i;
					list.ScrollIntoView(i);
				}
				finally
				{
					loading = false;
					changing = false;
				}
				LoadPart(active);
				await Draw();
			}
		}
		void Stop()
		{
			timer.Stop();
			playing = false;
		}
		void Store()
		{
			if (!loading)
			{
				parts[active] = new MotionPart((file.SelectedIndex > 0) ? ((string)file.SelectedItem) : "", Value(x), Value(y), Value(scale), Value(angle), flip.IsChecked == true);
			}
		}
		static int Value(NumericUpDown item)
		{
			return (int)item.Value.GetValueOrDefault();
		}
	}
}
