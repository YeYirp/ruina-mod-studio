using RuinaModStudio.Services;

namespace RuinaModStudio.Views;

public sealed class BatchRow
{
	internal SheetItem Item { get; init; }

	public bool Include { get; set; }

	public string Kind => Item.Key.Kind;

	public string Id => Item.Key.Id;

	public string Name => Item.Name;

	public string Rarity => Item.Rarity;

	public string Value => (Item.Key.Table.StartsWith("EquipPage_") ? "体力 " : "费用 ") + Item.Value;

	public string ReplaceBy { get; set; } = "";

	public bool CanReplace { get; init; }
}
