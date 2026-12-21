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
	private async Task PictureAsync(string path)
	{
		ModProject project = _project;
		if (project == null || !EnabledFeature("images"))
		{
			return;
		}
		bool layers = EnabledFeature("artLayers");
		bool recipes = EnabledFeature("artRecipes");
		SKBitmap source = await Task.Run(() => ImageEdit.Open(path));
		string[] pictures;
		StudioPanel panel;
		Image image;
		NumericUpDown x;
		NumericUpDown y;
		NumericUpDown w;
		NumericUpDown h;
		NumericUpDown ow;
		NumericUpDown oh;
		NumericUpDown cw;
		NumericUpDown ch;
		NumericUpDown sx;
		NumericUpDown sy;
		NumericUpDown b;
		NumericUpDown c;
		NumericUpDown sat;
		ComboBox turn;
		CheckBox mirror;
		CheckBox flip;
		ComboBox format;
		ComboBox overlay;
		ComboBox mask;
		ComboBox blend;
		NumericUpDown opacity;
		NumericUpDown stroke;
		try
		{
			bool batch = EnabledFeature("artBatch");
			string[] array = ((!(layers | batch)) ? Array.Empty<string>() : (await Task.Run(() => ArtStore.Assets(project).Where(ArtStore.Picture).ToArray())));
			pictures = array;
			if (_project != project)
			{
				return;
			}
			panel = new StudioPanel("图片处理", $"{System.IO.Path.GetFileName(path)}   ·   {source.Width} × {source.Height}    /    裁剪、缩放、旋转后居中放入画布。边框内为输出范围。", 875.0, 775.0);
			image = new Image
			{
				Stretch = Stretch.Uniform,
				MaxWidth = 760.0,
				MaxHeight = 222.0
			};
			Border item = new Border
			{
				Child = image,
				BorderBrush = SolidColorBrush.Parse("#D9B77A"),
				BorderThickness = new Thickness(1.0),
				HorizontalAlignment = HorizontalAlignment.Center
			};
			WrapPanel wrapPanel = new WrapPanel();
			panel.Body.Children.Add(item);
			ComboBox guides = new ComboBox
			{
				ItemsSource = ArtRecipe.Sizes.Select(((string Name, int W, int H) s) => (s.W != 0) ? $"{s.Name}    {s.W} × {s.H}" : s.Name).ToArray(),
				SelectedIndex = 0
			};
			WrapPanel wrapPanel2 = new WrapPanel
			{
				Children = { (Control)guides }
			};
			panel.Body.Children.Add(wrapPanel2);
			panel.Body.Children.Add(wrapPanel);
			x = Param(wrapPanel, "裁剪 X", 0m, source.Width - 1);
			y = Param(wrapPanel, "裁剪 Y", 0m, source.Height - 1);
			w = Param(wrapPanel, "裁剪宽", source.Width, source.Width, 1m);
			h = Param(wrapPanel, "裁剪高", source.Height, source.Height, 1m);
			ow = Param(wrapPanel, "缩放宽", Math.Min(8192, source.Width), 8192m, 1m);
			oh = Param(wrapPanel, "缩放高", Math.Min(8192, source.Height), 8192m, 1m);
			cw = Param(wrapPanel, "画布宽 · 0 自动", 0m, 8192m);
			ch = Param(wrapPanel, "画布高 · 0 自动", 0m, 8192m);
			sx = Param(wrapPanel, "画布偏移 X", 0m, 8192m, -8192m);
			sy = Param(wrapPanel, "画布偏移 Y", 0m, 8192m, -8192m);
			b = Param(wrapPanel, "亮度 %", 0m, 100m, -100m);
			c = Param(wrapPanel, "对比度 %", 0m, 100m, -100m);
			sat = Param(wrapPanel, "饱和度 %", 0m, 100m, -100m);
			turn = new ComboBox
			{
				ItemsSource = new string[4] { "原方向", "顺时针 90°", "180°", "逆时针 90°" },
				SelectedIndex = 0
			};
			mirror = new CheckBox
			{
				Content = "左右翻转"
			};
			flip = new CheckBox
			{
				Content = "上下翻转"
			};
			format = new ComboBox
			{
				ItemsSource = new string[2] { "PNG", "JPEG" },
				SelectedIndex = 0
			};
			panel.Body.Children.Add(new WrapPanel
			{
				Children = 
				{
					(Control)turn,
					(Control)mirror,
					(Control)flip,
					(Control)format
				}
			});
			StudioPanel.Command(wrapPanel2, "按示例尺寸完整放入", () =>
			{
				(string, int, int) tuple = ArtRecipe.Sizes[Math.Max(0, guides.SelectedIndex)];
				cw.Value = tuple.Item2;
				ch.Value = tuple.Item3;
				NumericUpDown numericUpDown = sx;
				decimal? value = (sy.Value = 0m);
				numericUpDown.Value = value;
				if (tuple.Item2 != 0 && N(w) != 0 && N(h) != 0)
				{
					bool flag = turn.SelectedIndex % 2 == 1;
					double num2 = Math.Min((double)(flag ? tuple.Item3 : tuple.Item2) / (double)N(w), (double)(flag ? tuple.Item2 : tuple.Item3) / (double)N(h));
					ow.Value = Math.Max(1, (int)Math.Round((double)N(w) * num2));
					oh.Value = Math.Max(1, (int)Math.Round((double)N(h) * num2));
				}
			});
			overlay = Picker("无叠加图");
			mask = Picker("无透明蒙版");
			blend = new ComboBox
			{
				ItemsSource = new string[4] { "正常", "正片叠底", "滤色", "叠加" },
				SelectedIndex = 0
			};
			WrapPanel wrapPanel3 = new WrapPanel
			{
				Children = 
				{
					(Control)overlay,
					(Control)mask,
					(Control)blend
				}
			};
			opacity = Param(wrapPanel3, "叠加不透明度 %", 100m, 100m);
			stroke = Param(wrapPanel3, "黑色描边 px", 0m, 16m);
			if (layers)
			{
				panel.Body.Children.Add(new Expander
				{
					Header = "叠加图与透明蒙版 · 铺满画布，取蒙版 Alpha 通道",
					Content = wrapPanel3
				});
			}
			TextBox name = panel.Field("另存到原图所在目录", System.IO.Path.GetFileNameWithoutExtension(path) + "-副本");
			ComboBox saved;
			if (recipes)
			{
				saved = new ComboBox
				{
					Width = 190.0,
					PlaceholderText = "已保存的用途"
				};
				TextBox title = new TextBox
				{
					Width = 190.0,
					PlaceholderText = "用途名称",
					MaxLength = 64
				};
				WrapPanel wrapPanel4 = new WrapPanel
				{
					Children = 
					{
						(Control)saved,
						(Control)title
					}
				};
				panel.Body.Children.Insert(1, wrapPanel4);
				Refresh();
				saved.SelectionChanged += (object? _, SelectionChangedEventArgs _) =>
				{
					if (saved.SelectedItem is string text)
					{
						title.Text = text;
					}
				};
				panel.Run("读取用途", async () =>
				{
					ArtRecipe artRecipe = ArtRecipe.Read(path).GetValueOrDefault((title.Text ?? "").Trim()) ?? throw new InvalidDataException("请先选择已保存的用途。");
					artRecipe.Check(source);
					if (artRecipe.UsesLayers && !layers)
					{
						throw new InvalidDataException("需要先开启图片图层。");
					}
					if (new string[2] { artRecipe.Mask, artRecipe.Overlay }.Any((string file) => file != "" && !pictures.Contains(file)))
					{
						throw new InvalidDataException("该方案引用的蒙版或叠加图已移动，请先还原素材。");
					}
					ImageEdit edit = artRecipe.Edit;
					x.Value = edit.X;
					y.Value = edit.Y;
					w.Value = edit.Width;
					h.Value = edit.Height;
					ow.Value = edit.OutputWidth;
					oh.Value = edit.OutputHeight;
					b.Value = edit.Brightness;
					c.Value = artRecipe.Contrast;
					sat.Value = artRecipe.Saturation;
					turn.SelectedIndex = edit.Turn;
					cw.Value = artRecipe.CanvasWidth;
					ch.Value = artRecipe.CanvasHeight;
					sx.Value = artRecipe.ShiftX;
					sy.Value = artRecipe.ShiftY;
					format.SelectedIndex = (artRecipe.Jpeg ? 1 : 0);
					mirror.IsChecked = edit.Mirror;
					flip.IsChecked = edit.Flip;
					overlay.SelectedIndex = Array.IndexOf(pictures, artRecipe.Overlay) + 1;
					mask.SelectedIndex = Array.IndexOf(pictures, artRecipe.Mask) + 1;
					blend.SelectedIndex = artRecipe.Blend;
					opacity.Value = artRecipe.Opacity;
					stroke.Value = artRecipe.Outline;
					await Preview();
				});
				panel.Run("保存用途", () =>
				{
					ArtRecipe artRecipe = Get();
					artRecipe.Check(source);
					ArtRecipe.Update(path, title.Text ?? "", artRecipe, layers);
					Refresh();
					panel.Status.Text = "用途已保存至 RuinaData。同名用途更新，其他用途不变。";
					return Task.CompletedTask;
				});
				CheckBox remove = new CheckBox
				{
					Content = "允许删除选中用途"
				};
				wrapPanel4.Children.Add(remove);
				panel.Run("删除用途", () =>
				{
					if (remove.IsChecked != true || !(saved.SelectedItem is string text) || text != title.Text)
					{
						throw new InvalidOperationException("请先选定用途，再勾选允许删除。");
					}
					ArtRecipe.Update(path, text, null, layers);
					remove.IsChecked = false;
					Refresh();
					title.Text = "";
					panel.Status.Text = "已移除所选用途，原图保持不变。";
					return Task.CompletedTask;
				});
			}
			if (batch)
			{
				ListBox selection = new ListBox
				{
					ItemsSource = pictures,
					SelectionMode = (SelectionMode.Multiple | SelectionMode.Toggle),
					Height = 155.0
				};
				TextBox suffix = new TextBox
				{
					Text = "-处理",
					MaxLength = 40
				};
				StackPanel content = new StackPanel
				{
					Spacing = 8.0,
					Children = 
					{
						(Control)StudioPanel.Note("点击选择 1～64 张图片。所有副本保存在各自原图旁，采用相同的裁剪坐标和输出参数，文件重名或尺寸不符时整批取消。"),
						(Control)selection,
						(Control)StudioPanel.Note("文件名后缀"),
						(Control)suffix
					}
				};
				Expander expand = new Expander
				{
					Header = "批量另存图片",
					Content = content
				};
				panel.Body.Children.Add(expand);
				panel.Run("批量另存", async () =>
				{
					IList? selectedItems = selection.SelectedItems;
					string[] files = ((selectedItems != null) ? selectedItems.OfType<string>().ToArray() : null) ?? Array.Empty<string>();
					if (files.Length == 0)
					{
						expand.IsExpanded = true;
						panel.Status.Text = "请在批量另存图片区域选择图片。";
					}
					else
					{
						string end = (suffix.Text ?? "").Trim();
						ArtRecipe settings = Get();
						string[] array2 = await Task.Run(() => _service.ExportArtworkBatch(project, settings, files, end));
						panel.Status.Text = $"已另存 {array2.Length} 张副本，可整批撤销。";
						AfterDataChange();
					}
				});
			}
			panel.Run("更新预览", Preview);
			panel.Run("另存副本", async () =>
			{
				string file = NewAsset(path, name, (format.SelectedIndex == 0) ? ".png" : ".jpg");
				ArtRecipe recipe = Get();
				await Task.Run(() =>
				{
					byte[] bytes = recipe.Render(source, project);
					UserDataFile.Write(file, (Stream s) =>
					{
						s.Write(bytes);
					}, overwrite: false);
				});
				panel.Status.Text = "已保存 " + file;
				RefreshAssets();
			}, primary: true);
			if ((long)source.Width * (long)source.Height <= 12000000 && source.Width <= 8192 && source.Height <= 8192)
			{
				await Preview();
			}
			panel.Closed += (object? _, EventArgs _) =>
			{
				ShowBitmap(image, null);
			};
			if (_project == project)
			{
				await panel.ShowDialog(this);
			}
			else
			{
				ShowBitmap(image, null);
			}
			void Refresh()
			{
				try
				{
					saved.ItemsSource = ArtRecipe.Read(path).Keys.Order().ToArray();
				}
				catch (Exception ex)
				{
					panel.Status.Text = ex.Message;
				}
			}
		}
		finally
		{
			if (source != null)
			{
				((IDisposable)source).Dispose();
			}
		}
		ArtRecipe Get()
		{
			return new ArtRecipe(new ImageEdit(N(x), N(y), N(w), N(h), N(ow), N(oh), turn.SelectedIndex, mirror.IsChecked == true, flip.IsChecked == true, N(b)), N(cw), N(ch), N(sx), N(sy), N(c), N(sat), Picked(overlay), Picked(mask), blend.SelectedIndex, N(opacity), N(stroke), format.SelectedIndex == 1);
		}
		static int N(NumericUpDown num)
		{
			return (int)num.Value.GetValueOrDefault();
		}
		static string Picked(ComboBox pick)
		{
			if (pick.SelectedIndex <= 0)
			{
				return "";
			}
			return (pick.SelectedItem as string) ?? "";
		}
		ComboBox Picker(string text)
		{
			return new ComboBox
			{
				ItemsSource = new string[1] { text }.Concat(pictures).ToArray(),
				SelectedIndex = 0,
				MaxWidth = 350.0
			};
		}
		async Task Preview()
		{
			ArtRecipe recipe = Get();
			(int Width, int Height) size = recipe.Check(source);
			byte[] preview = await Task.Run(() => recipe.Render(source, project));
			ShowBitmap(image, preview);
			double num = Math.Min(760.0 / (double)size.Width, 222.0 / (double)size.Height);
			image.Width = (double)size.Width * num;
			image.Height = (double)size.Height * num;
			panel.Status.Text = $"预览 {size.Width} × {size.Height}。原图保持不变。";
		}
	}
}
