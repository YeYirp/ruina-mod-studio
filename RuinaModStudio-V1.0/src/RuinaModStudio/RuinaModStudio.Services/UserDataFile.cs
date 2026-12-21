using System;
using System.IO;

namespace RuinaModStudio.Services;

internal static class UserDataFile
{
	internal static string BaseDirectory => (AppContext.GetData("RuinaModStudio.TestAppData") as string) ?? PortableExeDirectory;

	private static string PortableExeDirectory
	{
		get
		{
			try
			{
				string processPath = Environment.ProcessPath;
				if (!string.IsNullOrWhiteSpace(processPath) && string.Equals(Path.GetFileNameWithoutExtension(processPath), "RuinaModStudio", StringComparison.OrdinalIgnoreCase))
				{
					string directoryName = Path.GetDirectoryName(processPath);
					if (!string.IsNullOrWhiteSpace(directoryName))
					{
						return directoryName;
					}
				}
			}
			catch
			{
			}
			return AppContext.BaseDirectory;
		}
	}

	internal static string StudioDirectory => Path.Combine(BaseDirectory, "RuinaData");

	internal static string WorkspaceDirectory => PortableLayout.Ensure(PortableLayout.Projects);

	private static string LegacyDirectory => Path.Combine(Environment.GetFolderPath(Environment.SpecialFolder.ApplicationData, Environment.SpecialFolderOption.DoNotVerify), "RuinaModStudio");

	internal static void MigrateLegacyOnce()
	{
		if (AppContext.GetData("RuinaModStudio.TestAppData") != null)
		{
			return;
		}
		string legacyDirectory = LegacyDirectory;
		string studioDirectory = StudioDirectory;
		string path = Path.Combine(studioDirectory, ".portable-migrated");
		if (!Directory.Exists(legacyDirectory) || File.Exists(path))
		{
			return;
		}
		try
		{
			Directory.CreateDirectory(studioDirectory);
			string[] files = Directory.GetFiles(legacyDirectory, "*", SearchOption.AllDirectories);
			foreach (string text in files)
			{
				string text2 = Path.Combine(studioDirectory, Path.GetRelativePath(legacyDirectory, text));
				Directory.CreateDirectory(Path.GetDirectoryName(text2));
				if (!File.Exists(text2))
				{
					File.Copy(text, text2, overwrite: false);
				}
			}
			File.WriteAllText(path, DateTime.UtcNow.ToString("O"));
		}
		catch
		{
		}
	}

	internal static void Write(string path, Action<Stream> write, bool overwrite = true)
	{
		path = Path.GetFullPath(path);
		ModProjectService.RequireWritableDestination(path);
		string? directoryName = Path.GetDirectoryName(path);
		Directory.CreateDirectory(directoryName);
		string text = Path.Combine(directoryName, $".ruina-{Guid.NewGuid():N}.tmp");
		try
		{
			using (FileStream obj = new FileStream(text, FileMode.CreateNew, FileAccess.Write, FileShare.None))
			{
				write(obj);
			}
			File.Move(text, path, overwrite);
		}
		finally
		{
			if (File.Exists(text))
			{
				File.Delete(text);
			}
		}
	}
}
