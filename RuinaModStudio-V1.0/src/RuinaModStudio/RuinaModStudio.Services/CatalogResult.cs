using System.Collections.Generic;

namespace RuinaModStudio.Services;

internal sealed record CatalogResult(List<CatalogItem> Items, int Files, List<string> Issues);
