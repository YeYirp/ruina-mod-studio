using System;
using System.Buffers.Binary;
using System.IO;
using System.Numerics;
using System.Runtime.InteropServices;
using System.Text;
using SkiaSharp;

namespace RuinaModStudio.Services;

internal sealed record WaveClip(int Rate, int Channels, short[] Samples)
{
	public int Frames => Samples.Length / Channels;

	public decimal Duration => (decimal)Frames * 1000m / (decimal)Rate;

	internal WaveClip Edit(decimal from, decimal to, int volume, decimal fadeIn, decimal fadeOut, int loops, WaveClip? append = null)
	{
		bool flag = from < 0m || to > Duration + 0.001m || to <= from;
		if (!flag)
		{
			bool flag2 = ((volume < 0 || volume > 300) ? true : false);
			flag = flag2;
		}
		bool flag3 = flag || fadeIn < 0m || fadeOut < 0m;
		if (!flag3)
		{
			bool flag2 = ((loops < 1 || loops > 20) ? true : false);
			flag3 = flag2;
		}
		if (flag3)
		{
			throw new InvalidDataException("请核对时间范围、音量和循环次数。");
		}
		if (append != null && (append.Rate != Rate || append.Channels != Channels))
		{
			throw new InvalidDataException("拼接音频的采样率和声道数必须相同。");
		}
		int num = Frame(from);
		int num2 = Frame(to) - num;
		int num3 = Frame(fadeIn);
		int num4 = Frame(fadeOut);
		long num5 = (long)num2 * (long)Channels * loops + (append?.Samples.Length ?? 0);
		if (num2 <= 0 || num5 > 52428800)
		{
			throw new InvalidDataException("输出为空或超过 100 MiB。");
		}
		short[] array = new short[(int)num5];
		for (int i = 0; i < num2; i++)
		{
			double num6 = (double)volume / 100.0 * Math.Min(1.0, Math.Min((num3 > 0) ? ((double)i / (double)num3) : 1.0, (num4 > 0) ? ((double)(num2 - 1 - i) / (double)num4) : 1.0));
			for (int j = 0; j < Channels; j++)
			{
				array[i * Channels + j] = (short)Math.Clamp(Math.Round((double)Samples[(i + num) * Channels + j] * num6), -32768.0, 32767.0);
			}
		}
		for (int k = 1; k < loops; k++)
		{
			Array.Copy(array, 0, array, k * num2 * Channels, num2 * Channels);
		}
		if (append != null)
		{
			append.Samples.CopyTo(array, num2 * Channels * loops);
		}
		return new WaveClip(Rate, Channels, array);
		int Frame(decimal ms)
		{
			return (int)Math.Round(ms * (decimal)Rate / 1000m);
		}
	}

	internal void Write(Stream output)
	{
		using BinaryWriter binaryWriter = new BinaryWriter(output, Encoding.ASCII, leaveOpen: true);
		binaryWriter.Write("RIFF"u8);
		binaryWriter.Write(36 + Samples.Length * 2);
		binaryWriter.Write("WAVEfmt "u8);
		binaryWriter.Write(16);
		binaryWriter.Write((short)1);
		binaryWriter.Write((short)Channels);
		binaryWriter.Write(Rate);
		binaryWriter.Write(Rate * Channels * 2);
		binaryWriter.Write((short)(Channels * 2));
		binaryWriter.Write((short)16);
		binaryWriter.Write("data"u8);
		binaryWriter.Write(Samples.Length * 2);
		binaryWriter.Write(MemoryMarshal.AsBytes(Samples.AsSpan()));
	}

	internal byte[] Waveform()
	{
		using SKBitmap bitmap = new SKBitmap(690, 160);
		using SKCanvas sKCanvas = new SKCanvas(bitmap);
		sKCanvas.Clear(new SKColor(27, 28, 32));
		using SKPaint paint = new SKPaint
		{
			Color = new SKColor(219, 180, 115)
		};
		for (int i = 0; i < 690; i++)
		{
			int num = (int)((long)i * (long)Samples.Length / 690);
			int num2 = (int)((long)(i + 1) * (long)Samples.Length / 690);
			int num3 = 0;
			for (int j = num; j < num2; j++)
			{
				num3 = Math.Max(num3, Math.Abs((int)Samples[j]));
			}
			int num4 = Math.Max(1, num3 * 78 / 32768);
			sKCanvas.DrawLine(i, 80 - num4, i, 80 + num4, paint);
		}
		using SKImage sKImage = SKImage.FromBitmap(bitmap);
		using SKData sKData = sKImage.Encode(SKEncodedImageFormat.Png, 100);
		return sKData.ToArray();
	}

	internal static WaveClip Open(string path)
	{
		using FileStream fileStream = File.OpenRead(path);
		BinaryReader reader = new BinaryReader(fileStream);
		try
		{
			if (fileStream.Length > 104857600 || fileStream.Length < 12 || Magic() != "RIFF")
			{
				throw new InvalidDataException("请使用 100 MiB 以内的 WAV 音频。");
			}
			long num = (long)reader.ReadUInt32() + 8L;
			if (num > fileStream.Length || Magic() != "WAVE")
			{
				throw new InvalidDataException("WAV 文件头无效。");
			}
			int num2 = 0;
			int num3 = 0;
			int num4 = 0;
			int num5 = 0;
			int num6 = 0;
			long num7 = -1L;
			while (fileStream.Position + 8 <= num)
			{
				string text = Magic();
				int num8 = reader.ReadInt32();
				long num9 = fileStream.Position + num8;
				if (num8 < 0 || num9 > num)
				{
					throw new InvalidDataException("音频数据块不完整。");
				}
				if (text == "fmt ")
				{
					if (num2 != 0 || num8 < 16)
					{
						throw new InvalidDataException("音频格式块无效或重复。");
					}
					num5 = reader.ReadUInt16();
					num3 = reader.ReadUInt16();
					num2 = reader.ReadInt32();
					int num10 = reader.ReadInt32();
					int num11 = reader.ReadUInt16();
					num4 = reader.ReadUInt16();
					bool flag = ((num3 < 1 || num3 > 2) ? true : false);
					bool flag2 = flag;
					if (!flag2)
					{
						bool flag3 = ((num2 < 8000 || num2 > 192000) ? true : false);
						flag2 = flag3;
					}
					bool flag4 = flag2 || num10 != num2 * num11 || num11 != num3 * num4 / 8;
					if (!flag4)
					{
						bool flag3 = num5 == 1;
						if (flag3)
						{
							bool flag5;
							switch (num4)
							{
							case 8:
							case 16:
							case 24:
							case 32:
								flag5 = true;
								break;
							default:
								flag5 = false;
								break;
							}
							flag3 = flag5;
						}
						flag4 = !flag3 && (num5 != 3 || num4 != 32) && (num5 != 7 || num4 != 8);
					}
					if (flag4)
					{
						throw new InvalidDataException("支持单声道或双声道 WAV，PCM 8/16/24/32 位、32 位浮点及 μ 律。");
					}
				}
				if (text == "data")
				{
					if (num7 >= 0)
					{
						throw new InvalidDataException("请先合并多个采样块。");
					}
					num7 = fileStream.Position;
					num6 = num8;
				}
				fileStream.Position = num9 + (num8 & 1);
			}
			int num12 = num4 / 8;
			if (num2 == 0 || num6 == 0 || num6 % (num12 * num3) != 0 || num6 / num12 > 52428800)
			{
				throw new InvalidDataException("采样数据为空、不完整或解码后超过 100 MiB。");
			}
			fileStream.Position = num7;
			short[] array = new short[num6 / num12];
			if (num4 == 16)
			{
				fileStream.ReadExactly(MemoryMarshal.AsBytes(array.AsSpan()));
			}
			else
			{
				Span<byte> span = stackalloc byte[12288];
				int num13 = 0;
				while (num13 < array.Length)
				{
					Span<byte> buffer = span.Slice(0, Math.Min((array.Length - num13) * num12, span.Length));
					fileStream.ReadExactly(buffer);
					for (int i = 0; i < buffer.Length; i += num12)
					{
						short[] array2 = array;
						array2[num13++] = num5 switch
						{
							7 => Expand(buffer[i]), 
							3 => FromFloat(BinaryPrimitives.ReadSingleLittleEndian(buffer.Slice(i))), 
							_ => (num4 != 8) ? BinaryPrimitives.ReadInt16LittleEndian(buffer.Slice(i + num12 - 2)) : ((short)(buffer[i] - 128 << 8)), 
						};
					}
				}
			}
			return new WaveClip(num2, num3, array);
		}
		finally
		{
			if (reader != null)
			{
				((IDisposable)reader).Dispose();
			}
		}
		string Magic()
		{
			return Encoding.ASCII.GetString(reader.ReadBytes(4));
		}
	}

	private static short FromFloat(float f)
	{
		if (!float.IsFinite(f))
		{
			throw new InvalidDataException("音频含有无效浮点值。");
		}
		return (short)Math.Clamp(Math.Round((double)f * 32768.0), -32768.0, 32767.0);
	}

	private static short Expand(byte encoded)
	{
		int num = ~encoded & 0xFF;
		int num2 = ((num & 0xF) * 8 + 132 << ((num >> 4) & 7)) - 132;
		return (short)(((num & 0x80) == 0) ? num2 : (-num2));
	}

	private static byte Compress(short sample)
	{
		int num = Math.Min(32635, Math.Abs((int)sample)) + 132;
		int num2 = BitOperations.Log2((uint)num) - 7;
		return (byte)(~(((sample < 0) ? 128 : 0) | (num2 << 4) | ((num >> num2 + 3) & 0xF)));
	}

	internal void WriteAs(Stream stream, WaveFormat format)
	{
		if (format == WaveFormat.Pcm16)
		{
			Write(stream);
			return;
		}
		using BinaryWriter binaryWriter = new BinaryWriter(stream, Encoding.ASCII, leaveOpen: true);
		bool flag = format == WaveFormat.MuLaw;
		int num = Samples.Length & 1;
		binaryWriter.Write("RIFF"u8);
		binaryWriter.Write((flag ? 50 : 36) + Samples.Length + num);
		binaryWriter.Write("WAVEfmt "u8);
		binaryWriter.Write(flag ? 18 : 16);
		binaryWriter.Write((short)((!flag) ? 1 : 7));
		binaryWriter.Write((short)Channels);
		binaryWriter.Write(Rate);
		binaryWriter.Write(Rate * Channels);
		binaryWriter.Write((short)Channels);
		binaryWriter.Write((short)8);
		if (flag)
		{
			binaryWriter.Write((short)0);
			binaryWriter.Write("fact"u8);
			binaryWriter.Write(4);
			binaryWriter.Write(Frames);
		}
		binaryWriter.Write("data"u8);
		binaryWriter.Write(Samples.Length);
		Span<byte> span = stackalloc byte[8192];
		for (int i = 0; i < Samples.Length; i += span.Length)
		{
			Span<byte> span2 = span.Slice(0, Math.Min(span.Length, Samples.Length - i));
			for (int j = 0; j < span2.Length; j++)
			{
				short num2 = Samples[i + j];
				span2[j] = (flag ? Compress(num2) : ((byte)((num2 >> 8) + 128)));
			}
			stream.Write(span2);
		}
		if (num != 0)
		{
			binaryWriter.Write((byte)0);
		}
	}

	internal WaveClip ConvertTo(int rate, int channels)
	{
		if (Rate == rate && Channels == channels)
		{
			return this;
		}
		bool flag = ((rate < 8000 || rate > 192000) ? true : false);
		bool flag2 = flag;
		if (!flag2)
		{
			bool flag3 = ((channels < 1 || channels > 2) ? true : false);
			flag2 = flag3;
		}
		if (flag2)
		{
			throw new InvalidDataException("采样率或声道数无效。");
		}
		long num = ((long)Frames * (long)rate + Rate / 2) / Rate;
		if (num < 1 || num * channels > 52428800)
		{
			throw new InvalidDataException("转换后为空或超过 100 MiB。");
		}
		short[] array = new short[num * channels];
		for (int i = 0; i < num; i++)
		{
			double num2 = (double)i * (double)Rate / (double)rate;
			int num3 = Math.Min(Frames - 1, (int)num2);
			int frame = Math.Min(Frames - 1, num3 + 1);
			for (int j = 0; j < channels; j++)
			{
				double num4 = Sample(num3, j);
				array[i * channels + j] = (short)Math.Round(num4 + (Sample(frame, j) - num4) * (num2 - (double)num3));
			}
		}
		return new WaveClip(rate, channels, array);
		double Sample(int num5, int channel)
		{
			if (Channels != 1)
			{
				if (channels != 1)
				{
					return Samples[num5 * 2 + channel];
				}
				return (double)(Samples[num5 * 2] + Samples[num5 * 2 + 1]) / 2.0;
			}
			return Samples[num5];
		}
	}
}
