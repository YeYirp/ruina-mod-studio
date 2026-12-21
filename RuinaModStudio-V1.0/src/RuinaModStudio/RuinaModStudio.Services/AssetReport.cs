using System.Collections.Generic;

namespace RuinaModStudio.Services;

internal sealed record AssetReport(StudioAsset[] Files, List<string> Issues, string[] Missing);
