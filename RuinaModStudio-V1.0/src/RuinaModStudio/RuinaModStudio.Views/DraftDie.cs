using System.Collections.Generic;
using System.ComponentModel;
using System.Globalization;
using System.Linq;

namespace RuinaModStudio.Views;

internal sealed class DraftDie(string[] values, int? sourceIndex) : INotifyPropertyChanged
{
	internal int? SourceIndex { get; } = sourceIndex;

	internal string[] Values { get; private set; } = values;

	public string Position { get; private set; } = "";

	public string Heading
	{
		get
		{
			string text = Values[3];
			switch (text)
			{
			default:
				if (text.Length != 0)
				{
					break;
				}
				return "未指定";
			case "Slash":
				return "斩击";
			case "Penetrate":
				return "贯穿";
			case "Hit":
				return "打击";
			case "Guard":
				return "格挡";
			case "Evasion":
				return "闪避";
			case null:
				break;
			}
			return Brief(Values[3]);
		}
	}

	public string Caption => Brief(Values[2]) + "  /  " + Brief(Values[4]);

	public string Range
	{
		get
		{
			if (DiceRowCodec.Error(Values) != null)
			{
				return "待修正";
			}
			return Values[0] + "–" + Values[1];
		}
	}

	public event PropertyChangedEventHandler? PropertyChanged;

	internal void Change(int index, string text)
	{
		if (index >= Values.Length)
		{
			List<string> list = new List<string>();
			list.AddRange(Values);
			list.AddRange(Enumerable.Repeat("", index + 1 - Values.Length));
			Values = list.ToArray();
		}
		Values[index] = text;
	}

	private static string Brief(string text)
	{
		return text.Replace('\r', ' ').Replace('\n', ' ');
	}

	internal void Refresh(int position)
	{
		Position = position.ToString("00", CultureInfo.InvariantCulture);
		PropertyChanged?.Invoke(this, new PropertyChangedEventArgs(null));
	}
}
