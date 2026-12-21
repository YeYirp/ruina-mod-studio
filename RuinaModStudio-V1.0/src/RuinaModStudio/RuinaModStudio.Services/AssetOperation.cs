using System;
using System.Collections.Generic;

namespace RuinaModStudio.Services;

internal sealed record AssetOperation(List<string> Preview, Action Commit);
