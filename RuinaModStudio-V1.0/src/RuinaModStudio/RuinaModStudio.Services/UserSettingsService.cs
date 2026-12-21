using System;
using System.Collections.Generic;
using System.IO;
using System.IO.Compression;
using System.Linq;
using System.Security.Cryptography;
using System.Text;
using System.Text.Json;
using RuinaModStudio.Models;

namespace RuinaModStudio.Services;

public sealed class UserSettingsService
{
	private sealed record Profile(string Product, UserSettings Settings);

	private sealed record ProjectProfile(bool Enabled, UserSettings Settings);

	private readonly string _directory;

	private string SettingsPath => Path.Combine(_directory, "settings.json");

	public string RootDirectory => _directory;

	public UserSettingsService()
		: this(UserDataFile.StudioDirectory)
	{
		UserDataFile.MigrateLegacyOnce();
	}

	public UserSettingsService(string directory)
	{
		_directory = Path.GetFullPath(directory);
	}

	public UserSettings Load()
	{
		try
		{
			if (!File.Exists(SettingsPath))
			{
				return new UserSettings
				{
					DisabledFeatures = FeatureCatalog.Profiles["新手"].ToList(),
					OfferProfiles = true
				};
			}
			using FileStream fileStream = File.OpenRead(SettingsPath);
			if (fileStream.Length > 1048576)
			{
				return new UserSettings();
			}
			UserSettings userSettings = JsonSerializer.Deserialize<UserSettings>(fileStream) ?? new UserSettings();
			Normalize(userSettings);
			FeatureCatalog.DetectNew(userSettings);
			userSettings.LastProjectPath = Expand(userSettings.LastProjectPath);
			userSettings.RecentProjects = (from x in userSettings.RecentProjects.Select(Expand)
				where x.Length > 0
				select x).ToList();
			return userSettings;
		}
		catch (Exception ex) when ((ex is IOException || ex is UnauthorizedAccessException || ex is JsonException) ? true : false)
		{
			return new UserSettings();
		}
	}

	private static void Normalize(UserSettings settings)
	{
		bool flag;
		switch (settings.Theme)
		{
		case "Light":
		case "Dark":
		case "System":
			flag = true;
			break;
		default:
			flag = false;
			break;
		}
		if (!flag)
		{
			settings.Theme = "System";
		}
		switch (settings.Accent)
		{
		case "Gold":
		case "Blue":
		case "Purple":
		case "Green":
		case "Rose":
			flag = true;
			break;
		default:
			flag = false;
			break;
		}
		if (!flag)
		{
			settings.Accent = "Gold";
		}
		switch (settings.Density)
		{
		case "Compact":
		case "Comfortable":
		case "Spacious":
			flag = true;
			break;
		default:
			flag = false;
			break;
		}
		if (!flag)
		{
			settings.Density = "Comfortable";
		}
		switch (settings.UiFontSize)
		{
		case "Small":
		case "Normal":
		case "Large":
			flag = true;
			break;
		default:
			flag = false;
			break;
		}
		if (!flag)
		{
			settings.UiFontSize = "Normal";
		}
		switch (settings.DefaultModLanguage)
		{
		case "cn":
		case "en":
		case "jp":
		case "kr":
			flag = true;
			break;
		default:
			flag = false;
			break;
		}
		if (!flag)
		{
			settings.DefaultModLanguage = "cn";
		}
		switch (settings.EditorFont)
		{
		case "Cascadia Code":
		case "Consolas":
		case "JetBrains Mono":
		case "Courier New":
			flag = true;
			break;
		default:
			flag = false;
			break;
		}
		if (!flag)
		{
			settings.EditorFont = "Cascadia Code";
		}
		switch (settings.TreeDock)
		{
		case "hidden":
		case "left":
		case "right":
		case "float":
			flag = true;
			break;
		default:
			flag = false;
			break;
		}
		if (!flag)
		{
			settings.TreeDock = "hidden";
		}
		settings.AutoHistoryMiB = Math.Clamp(settings.AutoHistoryMiB, 1, 4096);
		settings.TreeWidth = Math.Clamp(settings.TreeWidth, 240, 460);
		settings.InspectorWidth = Math.Clamp(settings.InspectorWidth, 240, 440);
		settings.SidebarWidth = Math.Clamp(settings.SidebarWidth, 180, 300);
		settings.EditorFontSize = Math.Clamp(settings.EditorFontSize, 9, 24);
		settings.RecentProjectLimit = Math.Clamp(settings.RecentProjectLimit, 3, 50);
		settings.DisabledFeatures = (settings.DisabledFeatures ?? new List<string>()).Where((string x) => !string.IsNullOrWhiteSpace(x)).Distinct(StringComparer.OrdinalIgnoreCase).ToList();
		settings.HiddenFeatures = (settings.HiddenFeatures ?? new List<string>()).Where((string x) => !string.IsNullOrWhiteSpace(x)).Distinct(StringComparer.OrdinalIgnoreCase).ToList();
		settings.PendingFeatures = (settings.PendingFeatures ?? new List<string>()).Where((string x) => !string.IsNullOrWhiteSpace(x)).Distinct(StringComparer.OrdinalIgnoreCase).ToList();
		settings.JumpRecent = (settings.JumpRecent ?? new List<string>()).Where((string x) => x != null && x.Length == 64).Distinct().Take(30)
			.ToList();
		settings.JumpFavorites = (settings.JumpFavorites ?? new List<string>()).Where((string x) => x != null && x.Length == 64).Distinct().Take(100)
			.ToList();
		UserSettings userSettings = settings;
		if (userSettings.KeyBindings == null)
		{
			Dictionary<string, string> dictionary = (userSettings.KeyBindings = new Dictionary<string, string>());
		}
		settings.ZoomPercent = Math.Clamp(settings.ZoomPercent, 80, 150);
		settings.ToolbarOrder = Commands(settings.ToolbarOrder);
		settings.HiddenButtons = Commands(settings.HiddenButtons);
		settings.PinnedPages = Commands(settings.PinnedPages);
		settings.SavedLayouts = (settings.SavedLayouts ?? new Dictionary<string, StudioLayout>()).Where((KeyValuePair<string, StudioLayout> p) =>
		{
			int length = p.Key.Length;
			return length > 0 && length <= 32 && p.Value != null;
		}).Take(24).ToDictionary();
		settings.OutputHeight = Math.Clamp(settings.OutputHeight, 80, 320);
		settings.TaskSteps = (settings.TaskSteps ?? new List<string>()).Where((string s) =>
		{
			int? num = s?.Length;
			if (num.HasValue)
			{
				int valueOrDefault = num.GetValueOrDefault();
				if (valueOrDefault > 0)
				{
					return valueOrDefault <= 128;
				}
			}
			return false;
		}).Distinct().Take(12)
			.ToList();
		userSettings = settings;
		if (userSettings.LastProjectPath == null)
		{
			string text = (userSettings.LastProjectPath = "");
		}
		settings.RecentProjects = (settings.RecentProjects ?? new List<string>()).Where((string path) => !string.IsNullOrWhiteSpace(path)).Distinct(StringComparer.OrdinalIgnoreCase).Take(settings.RecentProjectLimit)
			.ToList();
		static List<string> Commands(List<string>? items)
		{
			return (items ?? new List<string>()).Where((string x) =>
			{
				int? num = x?.Length;
				if (num.HasValue)
				{
					int valueOrDefault = num.GetValueOrDefault();
					if (valueOrDefault > 0)
					{
						return valueOrDefault <= 64;
					}
				}
				return false;
			}).Distinct(StringComparer.OrdinalIgnoreCase).Take(128)
				.ToList();
		}
	}

	private string Expand(string value)
	{
		if (!value.StartsWith("@data/", StringComparison.Ordinal))
		{
			return value;
		}
		try
		{
			string fullPath = Path.GetFullPath(value.Substring(6), _directory);
			return Inside(fullPath) ? fullPath : "";
		}
		catch (Exception ex) when ((ex is ArgumentException || ex is NotSupportedException || ex is IOException) ? true : false)
		{
			return "";
		}
	}

	private bool Inside(string path)
	{
		return path.StartsWith(Path.TrimEndingDirectorySeparator(_directory) + Path.DirectorySeparatorChar, StringComparison.OrdinalIgnoreCase);
	}

	private string Store(string path)
	{
		if (!Inside(path))
		{
			return path;
		}
		return "@data/" + Path.GetRelativePath(_directory, path).Replace('\\', '/');
	}

	public void Save(UserSettings settings)
	{
		if (Program.SafeMode)
		{
			return;
		}
		Normalize(settings);
		if (settings.KnownFeatures == null)
		{
			List<string> list = (settings.KnownFeatures = FeatureCatalog.Items.Select((Feature x) => x.Id).ToList());
		}
		if (settings.ProjectScope != null)
		{
			StoreProjectProfile(settings, enabled: true);
			return;
		}
		UserSettings disk = JsonSerializer.Deserialize<UserSettings>(JsonSerializer.Serialize(settings));
		disk.LastProjectPath = Store(settings.LastProjectPath);
		disk.RecentProjects = settings.RecentProjects.Select(Store).ToList();
		UserDataFile.Write(SettingsPath, (Stream output) =>
		{
			JsonSerializer.Serialize(output, disk, new JsonSerializerOptions
			{
				WriteIndented = true
			});
		});
	}

	public void RememberProject(UserSettings settings, string path)
	{
		settings.LastProjectPath = path;
		if (settings.ProjectScope != null)
		{
			UserSettings userSettings = Load();
			RememberProject(userSettings, path);
			settings.RecentProjects = userSettings.RecentProjects.ToList();
		}
		else
		{
			(settings.RecentProjects ?? (settings.RecentProjects = new List<string>())).Insert(0, path);
			Save(settings);
		}
	}

	public void ExportPreferences(string path, UserSettings current)
	{
		UserSettings copy = JsonSerializer.Deserialize<UserSettings>(JsonSerializer.Serialize(current));
		UserSettings userSettings = copy;
		string lastProjectPath = (copy.GameDirectory = "");
		userSettings.LastProjectPath = lastProjectPath;
		copy.RecentProjects = new List<string>();
		copy.JumpRecent = new List<string>();
		copy.OfferProfiles = false;
		if (File.Exists(path))
		{
			throw new IOException("请选择尚未使用的导出文件名。");
		}
		if (!path.EndsWith(".json", StringComparison.OrdinalIgnoreCase))
		{
			throw new IOException("请选择 JSON 文件。");
		}
		UserDataFile.Write(path, (Stream stream) =>
		{
			JsonSerializer.Serialize(stream, new Profile("RuinaModStudio", copy));
		}, overwrite: false);
	}

	public UserSettings ImportPreferences(string path, UserSettings existing)
	{
		using FileStream fileStream = File.OpenRead(path);
		if (fileStream.Length > 1048576)
		{
			throw new IOException("偏好设置文件过大。");
		}
		Profile profile = JsonSerializer.Deserialize<Profile>(fileStream);
		if ((object)profile != null && profile.Product == "RuinaModStudio")
		{
			UserSettings settings = profile.Settings;
			if (settings != null)
			{
				settings.ProjectScope = existing.ProjectScope;
				settings.OfferProfiles = false;
				settings.LastProjectPath = existing.LastProjectPath;
				settings.RecentProjects = existing.RecentProjects.ToList();
				settings.GameDirectory = existing.GameDirectory;
				settings.JumpRecent = existing.JumpRecent;
				Normalize(settings);
				FeatureCatalog.DetectNew(settings);
				return settings;
			}
		}
		throw new InvalidDataException("请使用从本工具导出的偏好文件。");
	}

	private string ProjectFile(string root)
	{
		string s = Store(Path.TrimEndingDirectorySeparator(Path.GetFullPath(root))).ToUpperInvariant();
		string text = Convert.ToHexString(SHA256.HashData(Encoding.UTF8.GetBytes(s)));
		return Path.Combine(_directory, "Preferences", "Projects", text + ".json");
	}

	internal static UserSettings Snapshot(UserSettings settings)
	{
		UserSettings? userSettings = JsonSerializer.Deserialize<UserSettings>(JsonSerializer.SerializeToUtf8Bytes(settings));
		userSettings.ProjectScope = settings.ProjectScope;
		return userSettings;
	}

	private void StoreProjectProfile(UserSettings settings, bool enabled)
	{
		UserSettings profile = Snapshot(settings);
		UserSettings userSettings = profile;
		string gameDirectory = (profile.LastProjectPath = "");
		userSettings.GameDirectory = gameDirectory;
		profile.RecentProjects = new List<string>();
		profile.OfferProfiles = false;
		UserDataFile.Write(ProjectFile(settings.ProjectScope), (Stream output) =>
		{
			JsonSerializer.Serialize(output, new ProjectProfile(enabled, profile));
		});
	}

	internal UserSettings ForProject(string root, UserSettings global, bool includeInactive = false)
	{
		string path = ProjectFile(root);
		if (!File.Exists(path))
		{
			return global;
		}
		using FileStream fileStream = File.OpenRead(path);
		if (fileStream.Length <= 1048576)
		{
			ProjectProfile projectProfile = JsonSerializer.Deserialize<ProjectProfile>(fileStream);
			if ((object)projectProfile != null)
			{
				UserSettings settings = projectProfile.Settings;
				if (settings != null)
				{
					if (!projectProfile.Enabled && !includeInactive)
					{
						return global;
					}
					Normalize(settings);
					FeatureCatalog.DetectNew(settings);
					settings.ProjectScope = root;
					settings.GameDirectory = global.GameDirectory;
					settings.LastProjectPath = global.LastProjectPath;
					settings.RecentProjects = global.RecentProjects.ToList();
					settings.ReopenLastProject = global.ReopenLastProject;
					settings.RecentProjectLimit = global.RecentProjectLimit;
					settings.OfferProfiles = false;
					return settings;
				}
			}
		}
		throw new InvalidDataException("工程偏好无效，请恢复备份或使用全局设置。");
	}

	internal UserSettings ProjectDefaults(string root, UserSettings global)
	{
		UserSettings userSettings = ForProject(root, global, includeInactive: true);
		if (userSettings == global)
		{
			userSettings = Snapshot(global);
		}
		userSettings.ProjectScope = root;
		userSettings.OfferProfiles = false;
		return userSettings;
	}

	internal void SuspendProject(UserSettings current)
	{
		if (current.ProjectScope != null)
		{
			StoreProjectProfile(current, enabled: false);
		}
	}

	private T StagePreferences<T>(Func<string, string, T> action)
	{
		string text = Path.Combine(_directory, "Preferences", "Transfer", Guid.NewGuid().ToString("N"));
		Directory.CreateDirectory(text);
		string text2 = Path.Combine(text, "preferences.json");
		string text3 = Path.Combine(text, "templates.zip");
		try
		{
			return action(text2, text3);
		}
		finally
		{
			File.Delete(text2);
			File.Delete(text3);
			Directory.Delete(text);
		}
	}

	internal void ExportBundle(string path, UserSettings current, UserTemplateService library)
	{
		if (!path.EndsWith(".zip", StringComparison.OrdinalIgnoreCase))
		{
			throw new InvalidDataException("请选择 ZIP 文件。");
		}
		StagePreferences((string prefs, string templates) =>
		{
			ExportPreferences(prefs, current);
			library.ExportAll(templates);
			UserDataFile.Write(path, (Stream stream) =>
			{
				using ZipArchive destination = new ZipArchive(stream, ZipArchiveMode.Create, leaveOpen: true);
				destination.CreateEntryFromFile(prefs, "preferences.json");
				destination.CreateEntryFromFile(templates, "templates.zip", CompressionLevel.NoCompression);
			}, overwrite: false);
			return true;
		});
	}

	internal (UserSettings Settings, int Templates) RestoreBundle(string path, UserSettings existing, UserTemplateService library, Action<UserSettings> validate)
	{
		return StagePreferences((string prefs, string templates) =>
		{
			using FileStream fileStream = File.OpenRead(path);
			if (fileStream.Length > 73400320)
			{
				throw new InvalidDataException("偏好备份超过 70 MiB。");
			}
			ZipArchive archive = new ZipArchive(fileStream, ZipArchiveMode.Read);
			try
			{
				if (archive.Entries.Count != 2)
				{
					throw new InvalidDataException("备份应包含偏好和个人模板两项。");
				}
				Extract(prefs, 1048576);
				Extract(templates, 71303168);
				UserSettings userSettings = ImportPreferences(prefs, existing);
				validate(userSettings);
				Save(userSettings);
				try
				{
					return (next: userSettings, library.ImportAll(templates));
				}
				catch
				{
					Save(existing);
					throw;
				}
			}
			finally
			{
				if (archive != null)
				{
					((IDisposable)archive).Dispose();
				}
			}
			void Extract(string fileName, int limit)
			{
				ZipArchiveEntry entry = archive.GetEntry(Path.GetFileName(fileName));
				if (entry == null || entry.Length > limit)
				{
					throw new InvalidDataException("偏好备份缺失或超出大小限制。");
				}
				using Stream stream = entry.Open();
				using FileStream fileStream2 = new FileStream(fileName, FileMode.CreateNew, FileAccess.Write);
				byte[] array = new byte[65536];
				int num;
				while ((num = stream.Read(array)) > 0)
				{
					if (fileStream2.Length + num > entry.Length)
					{
						throw new InvalidDataException("备份长度不符。");
					}
					fileStream2.Write(array, 0, num);
				}
				if (fileStream2.Length != entry.Length)
				{
					throw new InvalidDataException("偏好备份不完整。");
				}
			}
		});
	}
}
