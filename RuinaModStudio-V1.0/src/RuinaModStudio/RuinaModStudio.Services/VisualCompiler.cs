using System;
using System.Collections.Generic;
using System.Diagnostics;
using System.IO;
using System.Linq;
using System.Runtime.CompilerServices;
using System.Text;
using System.Threading.Tasks;

namespace RuinaModStudio.Services;

internal static class VisualCompiler
{
	internal static async Task<byte[]> Compile(string game, string dllName, IEnumerable<VisualRule> rules)
	{
		VisualRule[] array = rules.ToArray();
		ModProjectService.ValidateRules(array);
		string[] source = array.Select((VisualRule r) => r.Generate()).ToArray();
		string script = "using LOR_DiceSystem;\npublic sealed class StudioRuleInitializer : ModInitializer { public override void OnInitializeMod() { } }\n" + string.Join("\n", source.Select((string s) => s.Substring(s.IndexOf('\n') + 1)));
		if (OfflineCompiler.Available)
		{
			return await Task.Run(() => OfflineCompiler.Compile(game, dllName, new Dictionary<string, string> { ["Rules.cs"] = script }).Success());
		}
		InlineArray5<string> buffer = default;
		buffer[0] = Environment.GetFolderPath(Environment.SpecialFolder.Windows);
		buffer[1] = "Microsoft.NET";
		buffer[2] = "Framework64";
		buffer[3] = "v4.0.30319";
		buffer[4] = "csc.exe";
		string compiler = Path.Combine(buffer);
		if (!File.Exists(compiler))
		{
			throw new FileNotFoundException("未找到 Windows .NET Framework 编译器，仍可保存规则。");
		}
		string managed = Path.Combine(game, "LibraryOfRuina_Data", "Managed");
		string cache = Path.Combine(UserDataFile.StudioDirectory, "Temp", "Rules-" + Guid.NewGuid().ToString("N"));
		Directory.CreateDirectory(cache);
		try
		{
			string file = Path.Combine(cache, "Rules.cs");
			string output = Path.Combine(cache, dllName);
			await File.WriteAllTextAsync(file, script, new UTF8Encoding(encoderShouldEmitUTF8Identifier: true));
			ProcessStartInfo processStartInfo = new ProcessStartInfo(compiler)
			{
				WorkingDirectory = cache,
				UseShellExecute = false,
				CreateNoWindow = true,
				RedirectStandardOutput = true,
				RedirectStandardError = true,
				ArgumentList = 
				{
					"/nologo",
					"/noconfig",
					"/nostdlib+",
					"/target:library",
					"/optimize+",
					"/out:" + output
				}
			};
			IDictionary<string, string?> environment = processStartInfo.Environment;
			string value = (processStartInfo.Environment["TMP"] = cache);
			environment["TEMP"] = value;
			string[] array2 = new string[7] { "mscorlib", "System", "System.Core", "Assembly-CSharp", "UnityEngine", "UnityEngine.CoreModule", "UnityEngine.UI" };
			foreach (string text2 in array2)
			{
				string text3 = Path.Combine(managed, text2 + ".dll");
				if (File.Exists(text3))
				{
					processStartInfo.ArgumentList.Add("/reference:" + text3);
				}
			}
			processStartInfo.ArgumentList.Add(file);
			using Process proc = Process.Start(processStartInfo) ?? throw new IOException("无法启动编译器。");
			Task<string> stdout = proc.StandardOutput.ReadToEndAsync();
			Task<string> stderr = proc.StandardError.ReadToEndAsync();
			await proc.WaitForExitAsync();
			if (proc.ExitCode != 0)
			{
				throw new InvalidDataException(await stdout + "\n" + await stderr);
			}
			return await File.ReadAllBytesAsync(output);
		}
		finally
		{
			if (Directory.Exists(cache))
			{
				Directory.Delete(cache, recursive: true);
			}
		}
	}
}
