namespace RuinaModStudio.Services;

internal sealed record WaveOptions(int Rate, int Channels, WaveFormat Format)
{
	internal WaveClip Convert(WaveClip clip)
	{
		return clip.ConvertTo((Rate == 0) ? clip.Rate : Rate, (Channels == 0) ? clip.Channels : Channels);
	}
}
