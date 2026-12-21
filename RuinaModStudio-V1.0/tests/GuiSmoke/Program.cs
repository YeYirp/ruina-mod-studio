using Avalonia;
using Avalonia.Controls;
using Avalonia.Threading;
using RuinaModStudio.Views;
using RuinaModStudio.Services;
using RuinaModStudio.StageReview;

internal static class Smoke
{
    [STAThread]
    private static int Main(string[] args)
    {
        if (args.Length != 2) throw new ArgumentException("Expected edition and sample project path");
        bool lite = args[0] == "lite";
        var features = FeatureCatalog.Items;
        if (features.Length != (lite ? 144 : 150) || OfflineCompiler.Available == lite ||
            features.Any(x => x.Id == "symbolTools") == lite ||
            Forge.Keys.Any(key => !features.Any(f => f.Id == key)))
            throw new InvalidOperationException("Wrong edition or incomplete feature set");
        RuinaModStudio.Program.BuildAvaloniaApp().SetupWithoutStarting();
        var main = new MainWindow();
        main.ApplyTemplate();
        main.Measure(new Size(1440, 900));
        main.Arrange(new Rect(0, 0, 1440, 900));
        Dispatcher.UIThread.RunJobs();
        if (main.XmlSourceEditor == null || main.CodePreviewEditor == null ||
            !main.WorkspaceActions.Children.OfType<Button>().Any(b => b.Name == "BattleForge") ||
            !main.StoryOrderTools.Children.OfType<Button>().Any(b => b.Name == "CompositionProof"))
            throw new InvalidOperationException("Main window control binding failed");
        var project = new ModProjectService().Open(args[1]);
        var forge = new Forge(main, project, Forge.Keys.Select(_ => true).ToArray());
        var flags = System.Reflection.BindingFlags.Instance | System.Reflection.BindingFlags.NonPublic;
        var open = typeof(Forge).GetMethod("Open", flags)!;
        var status = (TextBlock)typeof(Forge).GetField("status", flags)!.GetValue(forge)!;
        for (int i = 0; i < Forge.Keys.Length; i++)
        {
            open.Invoke(forge, new object[] { i });
            if (status.Text?.StartsWith("未完成") == true)
                throw new InvalidOperationException(Forge.Keys[i] + " " + status.Text);
        }
        forge.ApplyTemplate();
        forge.Measure(new Size(1280, 800));
        forge.Arrange(new Rect(0, 0, 1280, 800));
        Console.WriteLine($"PASS {args[0]} | {features.Length} features | {main.Title} | {forge.Title}");
        return 0;
    }
}
