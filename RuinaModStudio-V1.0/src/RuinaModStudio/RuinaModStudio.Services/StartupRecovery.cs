using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Text.Json;
using RuinaModStudio.Models;

namespace RuinaModStudio.Services;

internal sealed class StartupRecovery : IDisposable
{
	private FileStream? _lease;

	private static string DirectoryName => Path.Combine(UserDataFile.StudioDirectory, "Recovery");

	private static string Settings => Path.Combine(UserDataFile.StudioDirectory, "settings.json");

	private static string Good => Path.Combine(DirectoryName, "last-good.json");

	internal bool Interrupted { get; private set; }

	internal bool InvalidProfile { get; private set; }

	internal bool NeedsSafeMode
	{
		get
		{
			if (!Interrupted)
			{
				return InvalidProfile;
			}
			return true;
		}
	}

	internal static bool HasGood => File.Exists(Good);

	private static byte[] ReadProfile(string path)
	{
		ModProjectService.RequireWritableDestination(path);
		using FileStream fileStream = File.OpenRead(path);
		if (fileStream.Length > 1048576)
		{
			throw new InvalidDataException("设置超过 1 MiB。");
		}
		byte[] array = new byte[fileStream.Length];
		fileStream.ReadExactly(array);
		if (JsonSerializer.Deserialize<UserSettings>(array) == null)
		{
			throw new InvalidDataException("无法识别设置。");
		}
		return array;
	}

	internal static StartupRecovery Begin()
	{
		StartupRecovery startupRecovery = new StartupRecovery();
		if (File.Exists(Settings))
		{
			try
			{
				List<string> disabledFeatures = JsonSerializer.Deserialize<UserSettings>(ReadProfile(Settings)).DisabledFeatures;
				if (disabledFeatures != null && disabledFeatures.Contains("recovery", StringComparer.OrdinalIgnoreCase))
				{
					return startupRecovery;
				}
			}
			catch (Exception ex) when ((ex is InvalidDataException || ex is IOException || ex is UnauthorizedAccessException || ex is JsonException) ? true : false)
			{
				startupRecovery.InvalidProfile = true;
			}
		}
		try
		{
			string text = PortableLayout.Ensure(DirectoryName);
			foreach (string item in Directory.EnumerateFiles(text, "desktop-*.lock").Take(256))
			{
				if (!Guid.TryParseExact(Path.GetFileNameWithoutExtension(item).Substring(8), "N", out var _))
				{
					continue;
				}
				try
				{
					ModProjectService.RequireWritableDestination(item);
					using FileStream fileStream = new FileStream(item, FileMode.Open, FileAccess.ReadWrite, FileShare.None);
					if (fileStream.Length == 0L)
					{
						fileStream.Dispose();
						File.Delete(item);
						startupRecovery.Interrupted = true;
					}
				}
				catch (IOException)
				{
				}
			}
			startupRecovery._lease = new FileStream(Path.Combine(text, $"desktop-{Guid.NewGuid():N}.lock"), FileMode.CreateNew, FileAccess.ReadWrite, FileShare.None);
		}
		catch (Exception ex3) when ((ex3 is IOException || ex3 is UnauthorizedAccessException) ? true : false)
		{
		}
		return startupRecovery;
	}

	internal void Finish(bool safeMode)
	{
		if (_lease == null)
		{
			return;
		}
		string name = _lease.Name;
		Dispose();
		try
		{
			File.Delete(name);
			if (safeMode || !File.Exists(Settings))
			{
				return;
			}
			byte[] bytes = ReadProfile(Settings);
			List<string> disabledFeatures = JsonSerializer.Deserialize<UserSettings>(bytes).DisabledFeatures;
			if (disabledFeatures == null || !disabledFeatures.Contains("recovery"))
			{
				UserDataFile.Write(Good, (Stream s) =>
				{
					s.Write(bytes);
				});
			}
		}
		catch (Exception ex) when ((ex is IOException || ex is UnauthorizedAccessException || ex is InvalidDataException || ex is JsonException) ? true : false)
		{
		}
	}

	public void Dispose()
	{
		_lease?.Dispose();
		_lease = null;
	}

	internal static string Restore(bool defaults)
	{
		byte[] bytes = (defaults ? JsonSerializer.SerializeToUtf8Bytes(new UserSettings
		{
			DisabledFeatures = FeatureCatalog.Profiles["新手"].ToList(),
			KnownFeatures = FeatureCatalog.Items.Select((Feature x) => x.Id).ToList()
		}) : ReadProfile(Good));
		string text = Path.Combine(DirectoryName, $"before-{Guid.NewGuid():N}.json");
		if (File.Exists(Settings))
		{
			ModProjectService.RequireWritableDestination(Settings);
			FileStream original = File.OpenRead(Settings);
			try
			{
				UserDataFile.Write(text, (Stream s) =>
				{
					original.CopyTo(s);
				}, overwrite: false);
			}
			finally
			{
				if (original != null)
				{
					((IDisposable)original).Dispose();
				}
			}
		}
		UserDataFile.Write(Settings, (Stream s) =>
		{
			s.Write(bytes);
		});
		if (!File.Exists(text))
		{
			return "";
		}
		return text;
	}

	internal static string Report(bool plugins, bool components)
	{
		string value = (plugins ? State(() => string.Join("\n", from item in EditorExtensions.List()
			select item.Id + "   " + ((item.Error != null) ? "异常" : (item.Enabled ? "已授权" : "停用")))) : "已跳过");
		string value2 = (components ? State(() => string.Join("\n", from item in OfflineComponents.List()
			select item.Id + "   " + ((item.Error != null) ? "异常" : (item.Enabled ? "启用" : "停用")))) : "已跳过");
		return $"Ruina Mod Studio V1.0   {DateTime.Now:yyyy-MM-dd HH:mm:ss}\n{Environment.OSVersion.Platform}   .NET {Environment.Version}\n安全模式   {(Program.SafeMode ? "是" : "否")}\n全局设置   {Profile(Settings)}\n上次可用配置   {Profile(Good)}\n编辑器插件（仅核对文件）\n{value}\n离线组件\n{value2}\n";
		static string Profile(string path)
		{
			if (File.Exists(path))
			{
				return State(() => "可读取 · " + ReadProfile(path).Length + " 字节");
			}
			return "尚无记录";
		}
		static string State(Func<string> check)
		{
			try
			{
				return check();
			}
			catch (Exception ex)
			{
				return "异常 " + ex.GetType().Name;
			}
		}
	}
}
