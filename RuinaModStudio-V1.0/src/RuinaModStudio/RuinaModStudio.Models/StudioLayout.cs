namespace RuinaModStudio.Models;

public sealed record StudioLayout(string Page, bool Collapse, int Sidebar, string Dock, int Width, bool Output, bool Floating = false, int Height = 122, bool Inspector = false, int InspectorWidth = 280, bool InspectorFloating = false);
