using System.IO;
using System.Linq;
using RuinaModStudio.Models;
using SkiaSharp;

namespace RuinaModStudio.Services;

internal sealed record MotionFrame(string Pose, int Duration, MotionPart[] Parts)
{
	internal static readonly string[] Standard = new string[8] { "Default", "Guard", "Evade", "Damaged", "Slash", "Penetrate", "Hit", "Move" };

	internal static readonly string[] Labels = new string[4] { "身体", "头部", "武器", "攻击特效" };

	internal static string PosePath(ModProject project, string modInfo, string pose)
	{
		if (pose != ModProjectService.SafeName(pose))
		{
			throw new InvalidDataException("动作名无效。");
		}
		return ModProjectService.ProjectPath(project, Path.GetRelativePath(project.RootPath, Path.GetDirectoryName(modInfo)), "ClothCustom", pose + ".png");
	}

	internal static string Inspect(ModProject project, string modInfo, string[] names)
	{
		string[] array = Standard.Except(names).ToArray();
		string[] array2 = names.Where((string n) => !File.Exists(PosePath(project, modInfo, n))).ToArray();
		return ((array.Length != 0) ? ("与示例相比未定义 " + string.Join("、", array) + "。") : "示例八种动作已定义。") + ((array2.Length != 0) ? ("  缺少贴图 " + string.Join("、", array2) + "。") : "  已定义动作均有贴图。");
	}

	internal void Check(ModProject project)
	{
		bool flag = string.IsNullOrWhiteSpace(Pose) || Pose != ModProjectService.SafeName(Pose);
		if (!flag)
		{
			int duration = Duration;
			bool flag2 = ((duration < 50 || duration > 10000) ? true : false);
			flag = flag2;
		}
		if (!flag)
		{
			MotionPart[] parts = Parts;
			if (parts != null && parts.Length == 4)
			{
				parts = Parts;
				foreach (MotionPart motionPart in parts)
				{
					flag = motionPart?.File == null;
					if (!flag)
					{
						int x = motionPart.X;
						bool flag3 = ((x < -1024 || x > 1024) ? true : false);
						flag = flag3;
					}
					bool flag2 = flag;
					if (!flag2)
					{
						int x = motionPart.Y;
						bool flag3 = ((x < -1024 || x > 1024) ? true : false);
						flag2 = flag3;
					}
					bool flag4 = flag2;
					if (!flag4)
					{
						int x = motionPart.Angle;
						bool flag3 = ((x < -360 || x > 360) ? true : false);
						flag4 = flag3;
					}
					bool flag5 = flag4;
					if (!flag5)
					{
						int x = motionPart.Scale;
						bool flag3 = ((x < 1 || x > 400) ? true : false);
						flag5 = flag3;
					}
					if (flag5)
					{
						throw new InvalidDataException("请检查部件位置、旋转和缩放。");
					}
					if (motionPart.File != "" && !File.Exists(ArtStore.ImagePath(project, motionPart.File)))
					{
						throw new InvalidDataException("缺少部件 " + motionPart.File);
					}
				}
				if (Parts.All((MotionPart p) => p.File == ""))
				{
					throw new InvalidDataException("至少选一张自定义贴图。");
				}
				return;
			}
		}
		throw new InvalidDataException("请检查动作、时长和部件。");
	}

	internal byte[] Render(ModProject project)
	{
		Check(project);
		using SKBitmap bitmap = new SKBitmap(512, 512, SKColorType.Rgba8888, SKAlphaType.Premul);
		using SKCanvas sKCanvas = new SKCanvas(bitmap);
		sKCanvas.Clear(SKColors.Transparent);
		MotionPart[] parts = Parts;
		foreach (MotionPart motionPart in parts)
		{
			if (motionPart.File == "")
			{
				continue;
			}
			using SKBitmap bitmap2 = ImageEdit.Open(ArtStore.ImagePath(project, motionPart.File));
			using SKImage sKImage = SKImage.FromBitmap(bitmap2);
			float num = (float)motionPart.Scale / 100f;
			sKCanvas.Save();
			sKCanvas.Translate(256 + motionPart.X, 256 + motionPart.Y);
			sKCanvas.RotateDegrees(motionPart.Angle);
			sKCanvas.Scale(motionPart.Flip ? (0f - num) : num, num);
			sKCanvas.DrawImage(sKImage, SKRect.Create((float)(-sKImage.Width) / 2f, (float)(-sKImage.Height) / 2f, sKImage.Width, sKImage.Height), new SKSamplingOptions(SKFilterMode.Linear));
			sKCanvas.Restore();
		}
		using SKImage sKImage2 = SKImage.FromBitmap(bitmap);
		using SKData sKData = sKImage2.Encode(SKEncodedImageFormat.Png, 100) ?? throw new InvalidDataException("无法编码合成图。");
		return sKData.ToArray();
	}

	public override string ToString()
	{
		return $"{Pose}   ·   {Duration} ms   ·   {Parts.Count((MotionPart p) => p.File != "")} 层";
	}
}
