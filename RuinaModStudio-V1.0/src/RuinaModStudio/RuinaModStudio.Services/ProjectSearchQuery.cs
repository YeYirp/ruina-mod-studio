namespace RuinaModStudio.Services;

internal sealed record ProjectSearchQuery(string Text, ProjectSearchScope Scope = ProjectSearchScope.All, bool CaseSensitive = false);
