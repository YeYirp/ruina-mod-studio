using System;
using System.Collections.Generic;
using System.Diagnostics;
using System.IO;
using System.Linq;
using System.Security;
using System.Text;
using System.Threading;
using System.Threading.Tasks;
using RuinaModStudio.Models;

namespace RuinaModStudio.Services;

public sealed class PluginProjectService
{
	internal static readonly string[] CandidateReferences = new string[13]
	{
		"Assembly-CSharp.dll", "System.dll", "System.Xml.dll", "Unity.TextMeshPro.dll", "UnityEngine.AnimationModule.dll", "UnityEngine.AudioModule.dll", "UnityEngine.CoreModule.dll", "UnityEngine.ImageConversionModule.dll", "UnityEngine.UI.dll", "UnityEngine.UIModule.dll",
		"UnityEngine.PhysicsModule.dll", "UnityEngine.ParticleSystemModule.dll", "UnityEngine.TextRenderingModule.dll"
	};

	public string CreateProject(string modRoot, string gameRoot)
	{
		ModProjectService.RequireWritableDestination(modRoot);
		string managed = ResolveManagedFolder(gameRoot);
		ModProject mod = new ModProject
		{
			RootPath = modRoot
		};
		string path = ModProjectService.ProjectPath(mod, "Assemblies");
		string path2 = ModProjectService.ProjectPath(mod, "Code");
		string text = ModProjectService.ProjectPath(mod, "Code", "RuinaModPlugin.csproj");
		string path3 = ModProjectService.ProjectPath(mod, "Code", "ModInitializer.cs");
		string[] array = CandidateReferences.Select((string name) => Path.Combine(managed, name)).Concat(new string[2] { "0Harmony.dll", "BaseMod.dll" }.Select((string name) => ModProjectService.ProjectPath(mod, "Assemblies", name))).Where(File.Exists)
			.Distinct(StringComparer.OrdinalIgnoreCase)
			.ToArray();
		if (!array.Any((string x) => Path.GetFileName(x).Equals("Assembly-CSharp.dll", StringComparison.OrdinalIgnoreCase)))
		{
			throw new FileNotFoundException("Managed 目录中没有 Assembly-CSharp.dll。");
		}
		StringBuilder stringBuilder = new StringBuilder();
		string[] array2 = array;
		foreach (string text2 in array2)
		{
			string fileNameWithoutExtension = Path.GetFileNameWithoutExtension(text2);
			StringBuilder stringBuilder2 = stringBuilder;
			StringBuilder.AppendInterpolatedStringHandler handler = new StringBuilder.AppendInterpolatedStringHandler(89, 2, stringBuilder2);
			handler.AppendLiteral("<Reference Include=\"");
			handler.AppendFormatted(SecurityElement.Escape(fileNameWithoutExtension));
			handler.AppendLiteral("\">\r\n  <HintPath>");
			handler.AppendFormatted(SecurityElement.Escape(text2));
			handler.AppendLiteral("</HintPath>\r\n  <Private>False</Private>\r\n</Reference>");
			stringBuilder2.AppendLine(ref handler);
		}
		Directory.CreateDirectory(path);
		Directory.CreateDirectory(path2);
		string xml = $"<Project Sdk=\"Microsoft.NET.Sdk\">\r\n  <PropertyGroup>\r\n    <TargetFramework>net472</TargetFramework>\r\n    <OutputType>Library</OutputType>\r\n    <LangVersion>latest</LangVersion>\r\n    <Nullable>disable</Nullable>\r\n    <ImplicitUsings>disable</ImplicitUsings>\r\n    <GenerateAssemblyInfo>false</GenerateAssemblyInfo>\r\n    <AppendTargetFrameworkToOutputPath>false</AppendTargetFrameworkToOutputPath>\r\n    <OutputPath>..\\Assemblies\\</OutputPath>\r\n    <PlatformTarget>AnyCPU</PlatformTarget>\r\n  </PropertyGroup>\r\n  <ItemGroup>\r\n    {stringBuilder}\r\n  </ItemGroup>\r\n  <ItemGroup>\r\n    <PackageReference Include=\"Microsoft.NETFramework.ReferenceAssemblies\" Version=\"1.0.3\" PrivateAssets=\"all\" />\r\n  </ItemGroup>\r\n</Project>";
		if (File.Exists(text) && File.ReadAllText(text) != xml)
		{
			throw new IOException("检测到已有且内容不同的工程文件。为保护手写依赖，请先备份并改名，或直接使用现有工程。");
		}
		if (!File.Exists(text))
		{
			UserDataFile.Write(text, (Stream output) =>
			{
				output.Write(Encoding.UTF8.GetBytes(xml));
			}, overwrite: false);
		}
		if (!File.Exists(path3))
		{
			ModProjectService.WriteOutput(path3, "// Minimal entry point based on the public LoR Mod examples.\r\n// Add your PassiveAbility / DiceCardSelfAbility / DiceCardAbility classes in separate files.\r\npublic sealed class MyModInitializer : ModInitializer\r\n{\r\n    public override void OnInitializeMod()\r\n    {\r\n        // TODO: register Harmony patches or initialize your custom systems here.\r\n    }\r\n}", ".cs");
		}
		return text;
	}

	public async Task<(int ExitCode, string Output)> BuildAsync(string projectFile, CancellationToken cancellationToken = default(CancellationToken))
	{
		ModProjectService.RequireWritableDestination(projectFile);
		ProcessStartInfo processStartInfo = new ProcessStartInfo
		{
			FileName = "dotnet",
			ArgumentList = 
			{
				"build",
				Path.GetFullPath(projectFile),
				"--configuration",
				"Release"
			},
			WorkingDirectory = Path.GetDirectoryName(projectFile),
			UseShellExecute = false,
			RedirectStandardOutput = true,
			RedirectStandardError = true,
			CreateNoWindow = true
		};
		string text = Path.Combine(UserDataFile.StudioDirectory, "Cache", "Build");
		Directory.CreateDirectory(text);
		foreach (KeyValuePair<string, string> item2 in new Dictionary<string, string>
		{
			["DOTNET_CLI_HOME"] = "Dotnet",
			["NUGET_PACKAGES"] = "Packages",
			["NUGET_HTTP_CACHE_PATH"] = "Http",
			["NUGET_PLUGINS_CACHE_PATH"] = "Plugins",
			["NUGET_SCRATCH"] = "Scratch",
			["TMP"] = "Temp",
			["TEMP"] = "Temp",
			["TMPDIR"] = "Temp"
		})
		{
			processStartInfo.Environment[item2.Key] = Directory.CreateDirectory(Path.Combine(text, item2.Value)).FullName;
		}
		processStartInfo.Environment["DOTNET_CLI_TELEMETRY_OPTOUT"] = "1";
		processStartInfo.Environment["DOTNET_NOLOGO"] = "1";
		processStartInfo.ArgumentList.Add("--disable-build-servers");
		processStartInfo.ArgumentList.Add("-p:BaseIntermediateOutputPath=" + Path.Combine(text, "obj", ModProjectService.ProjectKey(Path.GetDirectoryName(projectFile))) + "/");
		processStartInfo.ArgumentList.Add("-p:NuGetAudit=false");
		using Process process = new Process
		{
			StartInfo = processStartInfo
		};
		process.Start();
		Task<string> stdout = process.StandardOutput.ReadToEndAsync(cancellationToken);
		Task<string> stderr = process.StandardError.ReadToEndAsync(cancellationToken);
		try
		{
			await process.WaitForExitAsync(cancellationToken);
		}
		catch (OperationCanceledException)
		{
			if (!process.HasExited)
			{
				process.Kill(entireProcessTree: true);
			}
			throw;
		}
		string text2 = await stdout;
		string newLine = Environment.NewLine;
		string item = text2 + newLine + await stderr;
		return (ExitCode: process.ExitCode, Output: item);
	}

	private static string ResolveManagedFolder(string gameRoot)
	{
		string fullPath = Path.GetFullPath(gameRoot);
		if (Path.GetFileName(fullPath).Equals("Managed", StringComparison.OrdinalIgnoreCase))
		{
			return fullPath;
		}
		string text = Path.Combine(fullPath, "LibraryOfRuina_Data", "Managed");
		if (Directory.Exists(text))
		{
			return text;
		}
		throw new DirectoryNotFoundException("未找到游戏 Managed 目录：" + text);
	}
}
