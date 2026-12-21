using System;
using System.Collections.Generic;
using System.Runtime.InteropServices;
using System.Text.Json.Serialization;

namespace RuinaModStudio.Models;

public sealed class UserSettings
{
	public List<string> JumpFavorites { get; set; } = new List<string>();

	public List<string> JumpRecent { get; set; } = new List<string>();

	public Dictionary<string, string> KeyBindings { get; set; } = new Dictionary<string, string>();

	public Dictionary<string, StudioLayout> SavedLayouts { get; set; } = new Dictionary<string, StudioLayout>();

	public bool FloatingOutput { get; set; }

	public int OutputHeight { get; set; } = 122;

	public int TreeWidth { get; set; } = 270;

	public string TreeDock { get; set; } = "hidden";

	public bool OutputOpen { get; set; }

	public bool InspectorOpen { get; set; }

	public bool InspectorFloating { get; set; }

	public int InspectorWidth { get; set; } = 280;

	public int SidebarWidth { get; set; } = 218;

	public bool SidebarCollapsed { get; set; }

	public List<string> TaskSteps { get; set; }

	public List<string>? KnownFeatures { get; set; }

	public List<string> HiddenFeatures { get; set; }

	public List<string> PendingFeatures { get; set; }

	public List<string> DisabledFeatures { get; set; }

	public string Theme { get; set; }

	public string Accent { get; set; }

	public string Density { get; set; }

	public string UiFontSize { get; set; }

	public string EditorFont { get; set; }

	public string DefaultModLanguage { get; set; }

	public int EditorFontSize { get; set; }

	public bool ShowEditorLineNumbers { get; set; }

	public bool EditorWordWrap { get; set; }

	public bool ConfirmDeletes { get; set; }

	public int AutoHistoryMiB { get; set; }

	public bool CreateBackups { get; set; }

	public bool ReopenLastProject { get; set; }

	public int RecentProjectLimit { get; set; }

	public bool LiveCardPreview { get; set; }

	public bool RarityColors { get; set; }

	public int DefaultFrameLength { get; set; }

	public string GameDirectory { get; set; }

	public string LastProjectPath { get; set; }

	public List<string> RecentProjects { get; set; }

	public bool OfferProfiles { get; set; }

	public int ZoomPercent { get; set; }

	public List<string> ToolbarOrder { get; set; }

	public List<string> HiddenButtons { get; set; }

	public List<string> PinnedPages { get; set; }

	[JsonIgnore]
	internal string? ProjectScope { get; set; }

	public UserSettings()
	{
		int num = 3;
		List<string> list = new List<string>(num);
		CollectionsMarshal.SetCount(list, num);
		Span<string> span = CollectionsMarshal.AsSpan(list);
		span[0] = "工程备份";
		span[1] = "检查并导出报告";
		span[2] = "发布 ZIP";
		TaskSteps = list;
		HiddenFeatures = new List<string>();
		PendingFeatures = new List<string>();
		DisabledFeatures = new List<string>();
		Theme = "Dark";
		Accent = "Gold";
		Density = "Comfortable";
		UiFontSize = "Normal";
		EditorFont = "Cascadia Code";
		DefaultModLanguage = "cn";
		EditorFontSize = 13;
		ShowEditorLineNumbers = true;
		ConfirmDeletes = true;
		AutoHistoryMiB = 128;
		CreateBackups = true;
		ReopenLastProject = true;
		RecentProjectLimit = 10;
		LiveCardPreview = true;
		RarityColors = true;
		DefaultFrameLength = 36;
		GameDirectory = "";
		LastProjectPath = "";
		RecentProjects = new List<string>();
		ZoomPercent = 100;
		ToolbarOrder = new List<string>();
		HiddenButtons = new List<string>();
		PinnedPages = new List<string>();
		
	}
}
