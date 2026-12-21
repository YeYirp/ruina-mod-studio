using System.Collections.Generic;
using System.IO;

namespace RuinaModStudio.Services;

internal static class PortableLayout
{
	internal static string Projects
	{
		get
		{
			string text = Path.Combine(UserDataFile.StudioDirectory, "Workspace");
			if (!Directory.Exists(text))
			{
				return Path.Combine(UserDataFile.StudioDirectory, "Projects");
			}
			return text;
		}
	}

	internal static string Backups => Path.Combine(UserDataFile.StudioDirectory, "Backups");

	internal static string Exports => Path.Combine(UserDataFile.StudioDirectory, "Exports");

	internal static string History => Path.Combine(UserDataFile.StudioDirectory, "AutoHistory");

	internal static string Releases => Path.Combine(Backups, "Releases");

	internal static string Ensure(string path)
	{
		ModProjectService.RequireWritableDestination(path);
		return Directory.CreateDirectory(path).FullName;
	}

	internal static IEnumerable<(string Name, string Folder, string Use)> Folders()
	{
		string exe = UserDataFile.BaseDirectory;
		yield return (Name: "Data", Folder: UserDataFile.StudioDirectory, Use: "偏好、草稿、模板和本地数据");
		yield return (Name: "Projects", Folder: Projects, Use: "新建工程与工作副本");
		yield return (Name: "Backups", Folder: Backups, Use: "文件备份和便携版回退副本");
		yield return (Name: "Exports", Folder: Exports, Use: "发布包、报告和翻译表");
		yield return (Name: "Runtime", Folder: Path.Combine(exe, "Runtime"), Use: "扩展运行环境。主程序的四个 DLL 保持在根目录");
		yield return (Name: "Tools", Folder: Path.Combine(exe, "Tools"), Use: "本地工具");
		yield return (Name: "Plugins", Folder: Path.Combine(exe, "Plugins"), Use: "Editor 子目录存放已安装的声明式插件");
		yield return (Name: "Themes", Folder: Path.Combine(exe, "Themes"), Use: "自定义主题预留位置");
		yield return (Name: "Languages", Folder: Path.Combine(exe, "Languages"), Use: "界面语言包预留位置");
		yield return (Name: "Docs", Folder: Path.Combine(exe, "Docs"), Use: "本地参考资料");
	}
}
