using System.Collections.Generic;

namespace RuinaModStudio.Services;

public sealed record EditHistoryStep(string Name, IReadOnlyList<string> Paths);
