using System;

namespace RuinaModStudio.Models;

public sealed class ModProject
{
	public string RootPath { get; init; } = "";

	public string Title { get; set; } = "";

	public string Id { get; set; } = "";

	public string Description { get; set; } = "";

	public string Tag { get; set; } = "Invitation";

	public string DefaultLanguage { get; set; } = "cn";

	public int CardCount { get; set; }

	public int KeypageCount { get; set; }

	public int PassiveCount { get; set; }

	public int XmlCount { get; set; }

	public int ResourceCount { get; set; }

	public DateTime LastOpened { get; set; } = DateTime.Now;
}
