namespace RuinaModStudio.Views;

public sealed class PassiveChoice
{
	public string Id { get; set; } = "";

	public string Name { get; set; } = "";

	public string Description { get; set; } = "";

	public bool Selected { get; set; }

	public string Label
	{
		get
		{
			if (!string.IsNullOrWhiteSpace(Name))
			{
				return Id + "  ·  " + Name;
			}
			return Id;
		}
	}
}
