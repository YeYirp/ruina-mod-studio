using System;
using System.Collections.Generic;

namespace RuinaModStudio.Services;

internal sealed record SheetPlan(IReadOnlyList<string> Changes, Action Apply);
