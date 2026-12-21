using System;
using System.Collections.Generic;
using System.IO;
using RuinaModStudio.Models;
using SkiaSharp;

namespace RuinaModStudio.Services;

internal sealed record ArtRecipe(ImageEdit Edit, int CanvasWidth = 0, int CanvasHeight = 0, int ShiftX = 0, int ShiftY = 0, int Contrast = 0, int Saturation = 0, string Overlay = "", string Mask = "", int Blend = 0, int Opacity = 100, int Outline = 0, bool Jpeg = false)
{
	internal bool UsesLayers
	{
		get
		{
			if (!(Overlay != "") && !(Mask != ""))
			{
				return Outline != 0;
			}
			return true;
		}
	}

	internal static readonly (string Name, int W, int H)[] Sizes = new (string, int, int)[5]
	{
		("自由画布", 0, 0),
		("战斗书页", 410, 310),
		("剧情背景", 1920, 1080),
		("剧情立绘", 535, 1024),
		("角色动作", 512, 512)
	};

	internal (int Width, int Height) Check(SKBitmap source)
	{
		bool flag = Edit == null || Edit.X < 0 || Edit.Y < 0 || Edit.Width < 1 || Edit.Height < 1 || Edit.X > source.Width - Edit.Width || Edit.Y > source.Height - Edit.Height;
		bool flag2;
		if (!flag)
		{
			int outputWidth = Edit.OutputWidth;
			flag2 = ((outputWidth < 1 || outputWidth > 8192) ? true : false);
			flag = flag2;
		}
		bool flag3 = flag;
		if (!flag3)
		{
			int outputWidth = Edit.OutputHeight;
			flag2 = ((outputWidth < 1 || outputWidth > 8192) ? true : false);
			flag3 = flag2;
		}
		bool flag4 = flag3 || (long)Edit.OutputWidth * (long)Edit.OutputHeight > 25000000;
		if (!flag4)
		{
			int outputWidth = Edit.Turn;
			flag2 = ((outputWidth < 0 || outputWidth > 3) ? true : false);
			flag4 = flag2;
		}
		bool flag5 = flag4;
		if (!flag5)
		{
			int outputWidth = Edit.Brightness;
			flag2 = ((outputWidth < -100 || outputWidth > 100) ? true : false);
			flag5 = flag2;
		}
		if (flag5)
		{
			throw new InvalidDataException("请检查裁剪边界、角度和输出尺寸。最大 2500 万像素。");
		}
		int num;
		if (CanvasWidth != 0)
		{
			num = CanvasWidth;
		}
		else
		{
			num = ((Edit.Turn % 2 == 0) ? Edit.OutputWidth : Edit.OutputHeight);
		}
		int num2;
		if (CanvasHeight != 0)
		{
			num2 = CanvasHeight;
		}
		else
		{
			num2 = ((Edit.Turn % 2 == 0) ? Edit.OutputHeight : Edit.OutputWidth);
		}
		flag5 = ((num < 1 || num > 8192) ? true : false);
		flag4 = flag5;
		if (!flag4)
		{
			bool flag6 = ((num2 < 1 || num2 > 8192) ? true : false);
			flag4 = flag6;
		}
		flag3 = flag4 || (long)num * (long)num2 > 25000000;
		if (!flag3)
		{
			int outputWidth = Contrast;
			bool flag6 = ((outputWidth < -100 || outputWidth > 100) ? true : false);
			flag3 = flag6;
		}
		flag = flag3;
		if (!flag)
		{
			int outputWidth = Saturation;
			bool flag6 = ((outputWidth < -100 || outputWidth > 100) ? true : false);
			flag = flag6;
		}
		flag2 = flag;
		if (!flag2)
		{
			int outputWidth = ShiftX;
			bool flag6 = ((outputWidth < -8192 || outputWidth > 8192) ? true : false);
			flag2 = flag6;
		}
		bool flag7 = flag2;
		if (!flag7)
		{
			int outputWidth = ShiftY;
			bool flag6 = ((outputWidth < -8192 || outputWidth > 8192) ? true : false);
			flag7 = flag6;
		}
		bool flag8 = flag7;
		if (!flag8)
		{
			int outputWidth = Blend;
			bool flag6 = ((outputWidth < 0 || outputWidth > 3) ? true : false);
			flag8 = flag6;
		}
		bool flag9 = flag8;
		if (!flag9)
		{
			int outputWidth = Opacity;
			bool flag6 = ((outputWidth < 0 || outputWidth > 100) ? true : false);
			flag9 = flag6;
		}
		bool flag10 = flag9;
		if (!flag10)
		{
			int outputWidth = Outline;
			bool flag6 = ((outputWidth < 0 || outputWidth > 16) ? true : false);
			flag10 = flag6;
		}
		if (flag10 || Overlay == null || Mask == null)
		{
			throw new InvalidDataException("请检查图层、调色和画布参数。最大 2500 万像素。");
		}
		return (Width: num, Height: num2);
	}

	internal byte[] Render(SKBitmap source, ModProject? project = null, SKEncodedImageFormat? format = null)
	{
		var (w, h) = Check(source);
		SKCanvas canvas;
		SKSamplingOptions sampling;
		using (SKBitmap bitmap = new SKBitmap(w, h, SKColorType.Rgba8888, SKAlphaType.Premul))
		{
			canvas = new SKCanvas(bitmap);
			try
			{
				SKEncodedImageFormat sKEncodedImageFormat = (SKEncodedImageFormat)(((int?)format) ?? (Jpeg ? 3 : 4));
				canvas.Clear(SKColors.Transparent);
				canvas.Save();
				canvas.Translate((float)w / 2f + (float)ShiftX, (float)h / 2f + (float)ShiftY);
				canvas.RotateDegrees(90 * Edit.Turn);
				canvas.Scale((!Edit.Mirror) ? 1 : (-1), (!Edit.Flip) ? 1 : (-1));
				sampling = new SKSamplingOptions(SKFilterMode.Linear);
				using (SKImage image = SKImage.FromBitmap(source))
				{
					float num = 1f + (float)Contrast / 100f;
					float num2 = 1f + (float)Saturation / 100f;
					float num3 = (1f - num) * 127.5f + (float)Edit.Brightness * 2.55f;
					float num4 = 0.2126f * (1f - num2);
					float num5 = 0.7152f * (1f - num2);
					float num6 = 0.0722f * (1f - num2);
					_003C_003Ey__InlineArray20<float> buffer = default;
					buffer[0] = num * (num4 + num2);
					buffer[1] = num * num5;
					buffer[2] = num * num6;
					buffer[3] = 0f;
					buffer[4] = num3;
					buffer[5] = num * num4;
					buffer[6] = num * (num5 + num2);
					buffer[7] = num * num6;
					buffer[8] = 0f;
					buffer[9] = num3;
					buffer[10] = num * num4;
					buffer[11] = num * num5;
					buffer[12] = num * (num6 + num2);
					buffer[13] = 0f;
					buffer[14] = num3;
					buffer[15] = 0f;
					buffer[16] = 0f;
					buffer[17] = 0f;
					buffer[18] = 1f;
					buffer[19] = 0f;
					using SKColorFilter colorFilter = SKColorFilter.CreateColorMatrix(buffer);
					using SKPaint paint = new SKPaint
					{
						ColorFilter = colorFilter
					};
					SKRect source2 = SKRect.Create(Edit.X, Edit.Y, Edit.Width, Edit.Height);
					SKRect sKRect = SKRect.Create((float)(-Edit.OutputWidth) / 2f, (float)(-Edit.OutputHeight) / 2f, Edit.OutputWidth, Edit.OutputHeight);
					if (Outline > 0)
					{
						using SKColorFilter colorFilter2 = SKColorFilter.CreateBlendMode(SKColors.Black, SKBlendMode.SrcIn);
						using SKPaint paint2 = new SKPaint
						{
							ColorFilter = colorFilter2
						};
						for (int i = 0; i < 16; i++)
						{
							float x = (float)Math.PI * (float)i / 8f;
							SKRect dest = sKRect;
							dest.Offset(MathF.Cos(x) * (float)Outline, MathF.Sin(x) * (float)Outline);
							canvas.DrawImage(image, source2, dest, sampling, paint2);
						}
					}
					canvas.DrawImage(image, source2, sKRect, sampling, paint);
				}
				canvas.Restore();
				string overlay = Overlay;
				Draw(overlay, Blend switch
				{
					1 => SKBlendMode.Multiply, 
					2 => SKBlendMode.Screen, 
					3 => SKBlendMode.Overlay, 
					_ => SKBlendMode.SrcOver, 
				}, Opacity);
				Draw(Mask, SKBlendMode.DstIn, 100);
				if (sKEncodedImageFormat == SKEncodedImageFormat.Jpeg)
				{
					using SKPaint paint3 = new SKPaint
					{
						Color = SKColors.White,
						BlendMode = SKBlendMode.DstOver
					};
					canvas.DrawRect(SKRect.Create(w, h), paint3);
				}
				using SKImage sKImage = SKImage.FromBitmap(bitmap);
				using SKData sKData = sKImage.Encode(sKEncodedImageFormat, 96) ?? throw new InvalidDataException("无法编码图像。");
				return sKData.ToArray();
			}
			finally
			{
				if (canvas != null)
				{
					((IDisposable)canvas).Dispose();
				}
			}
		}
		void Draw(string text, SKBlendMode blend, int opacity)
		{
			if (text == "")
			{
				return;
			}
			if (project == null)
			{
				throw new InvalidDataException("需要工程图层。");
			}
			using SKBitmap bitmap2 = ImageEdit.Open(ArtStore.ImagePath(project, text));
			using SKImage image2 = SKImage.FromBitmap(bitmap2);
			using SKPaint paint4 = new SKPaint
			{
				BlendMode = blend,
				Color = SKColors.White.WithAlpha((byte)(255 * opacity / 100))
			};
			canvas.DrawImage(image2, SKRect.Create(w, h), sampling, paint4);
		}
	}

	internal static Dictionary<string, ArtRecipe> Read(string source)
	{
		return ArtStore.Load<Dictionary<string, ArtRecipe>>(ArtStore.PathFor(source, "Recipes")) ?? new Dictionary<string, ArtRecipe>();
	}

	internal static void Update(string source, string name, ArtRecipe? value, bool allowLayers)
	{
		name = name.Trim();
		int length = name.Length;
		if ((length < 1 || length > 64) ? true : false)
		{
			throw new InvalidDataException("请填写 1～64 个字符的用途名称。");
		}
		Dictionary<string, ArtRecipe> dictionary = Read(source);
		if (!allowLayers)
		{
			if ((object)value == null || !value.UsesLayers)
			{
				ArtRecipe? valueOrDefault = dictionary.GetValueOrDefault(name);
				if ((object)valueOrDefault == null || !valueOrDefault.UsesLayers)
				{
					goto IL_0061;
				}
			}
			throw new InvalidOperationException("该方案含图层，请先开启图片图层，或改用新名称。");
		}
		goto IL_0061;
		IL_0061:
		if (value == null)
		{
			if (!dictionary.Remove(name))
			{
				throw new InvalidDataException("该用途未保存。");
			}
		}
		else
		{
			dictionary[name] = value;
		}
		ArtStore.Save(ArtStore.PathFor(source, "Recipes"), dictionary);
	}
}
