using System.Collections.Generic;

namespace RuinaModStudio.Services;

internal sealed record ProjectSearchReport(IReadOnlyList<ProjectSearchHit> Hits, int FilesScanned, int FilesMatched, int FilesSkipped, bool Truncated);
