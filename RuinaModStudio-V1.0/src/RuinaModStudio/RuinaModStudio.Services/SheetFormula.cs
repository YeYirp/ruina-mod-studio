using System;
using System.Globalization;
using System.IO;

namespace RuinaModStudio.Services;

internal static class SheetFormula
{
	internal static int Evaluate(string input, int original)
	{
		if (input.Length > 96)
		{
			throw new InvalidDataException("公式最多 96 个字符。");
		}
		int at = 0;
		try
		{
			decimal num = Sum();
			if (at != input.Length || !decimal.IsInteger(num))
			{
				throw Invalid();
			}
			return (int)num;
		}
		catch (ArithmeticException)
		{
			throw Invalid();
		}
		InvalidDataException Invalid()
		{
			return new InvalidDataException("公式「" + input + "」无效。仅支持整数、x、括号和 + - * /，结果须为整数。");
		}
		decimal Product()
		{
			decimal result = Term();
			while (true)
			{
				if (Take('*'))
				{
					result *= Term();
				}
				else
				{
					if (!Take('/'))
					{
						break;
					}
					result /= Term();
				}
			}
			return result;
		}
		decimal Sum()
		{
			decimal result = Product();
			while (true)
			{
				if (Take('+'))
				{
					result += Product();
				}
				else
				{
					if (!Take('-'))
					{
						break;
					}
					result -= Product();
				}
			}
			return result;
		}
		bool Take(char c)
		{
			for (; at < input.Length && char.IsWhiteSpace(input[at]); at++)
			{
			}
			if (at >= input.Length || input[at] != c)
			{
				return false;
			}
			at++;
			return true;
		}
		decimal Term()
		{
			if (Take('('))
			{
				decimal result = Sum();
				if (!Take(')'))
				{
					throw Invalid();
				}
				return result;
			}
			if (Take('x') || Take('X'))
			{
				return original;
			}
			if (Take('-'))
			{
				return -Term();
			}
			if (Take('+'))
			{
				return Term();
			}
			int num2 = at;
			for (; at < input.Length && char.IsAsciiDigit(input[at]); at++)
			{
			}
			if (!decimal.TryParse(input.AsSpan(num2, at - num2), NumberStyles.None, CultureInfo.InvariantCulture, out var result2))
			{
				throw Invalid();
			}
			return result2;
		}
	}
}
