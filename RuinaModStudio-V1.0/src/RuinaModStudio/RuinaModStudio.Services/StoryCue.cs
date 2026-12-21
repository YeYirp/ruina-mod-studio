using System.IO;

namespace RuinaModStudio.Services;

internal sealed record StoryCue(int Delay = 3000, int Zoom = 100, int Pan = 0, bool Fade = false, string Note = "")
{
	internal void Validate()
	{
		int delay = Delay;
		bool flag = ((delay < 200 || delay > 60000) ? true : false);
		bool flag2 = flag;
		if (!flag2)
		{
			int zoom = Zoom;
			bool flag3 = ((zoom < 100 || zoom > 300) ? true : false);
			flag2 = flag3;
		}
		bool flag4 = flag2;
		if (!flag4)
		{
			int zoom = Pan;
			bool flag3 = ((zoom < -100 || zoom > 100) ? true : false);
			flag4 = flag3;
		}
		if (flag4 || Note == null || Note.Length > 500)
		{
			throw new InvalidDataException("镜头参数越界，预览说明最多 500 字。");
		}
	}
}
