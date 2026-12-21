using System.IO;
using SkiaSharp;

namespace RuinaModStudio.Services;

internal sealed record ImageEdit(int X, int Y, int Width, int Height, int OutputWidth, int OutputHeight, int Turn, bool Mirror, bool Flip, int Brightness)
{
	internal static SKBitmap Open(string path)
	{
		using FileStream fileStream = File.OpenRead(path);
		if (fileStream.Length > 67108864)
		{
			throw new InvalidDataException("图片超过 64 MiB。");
		}
		using SKCodec sKCodec = SKCodec.Create(fileStream) ?? throw new InvalidDataException("无法解码图片。");
		if ((long)sKCodec.Info.Width * (long)sKCodec.Info.Height > 25000000)
		{
			throw new InvalidDataException("像素数超过 2500 万。");
		}
		return SKBitmap.Decode(sKCodec) ?? throw new InvalidDataException("图片内容无效。");
	}

	internal byte[] Render(SKBitmap original, SKEncodedImageFormat format = SKEncodedImageFormat.Png)
	{
		return new ArtRecipe(this).Render(original, null, format);
	}
}
