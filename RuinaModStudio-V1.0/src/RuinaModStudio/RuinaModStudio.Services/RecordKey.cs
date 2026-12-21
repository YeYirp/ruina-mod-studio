using System.Linq;

namespace RuinaModStudio.Services;

internal sealed record RecordKey(string Table, string Id)
{
	public string Kind => Table switch
	{
		"CardInfo" => "战斗书页", 
		"Passive" => "被动", 
		"EquipPage_Enemy" => "核心书页(敌)", 
		"EquipPage_Librarian" => "核心书页(友)", 
		_ => InvitationTable.Tables.Single((InvitationTable t) => t.Key == Table).Label, 
	};

	public override string ToString()
	{
		return Kind + "  " + Id;
	}
}
