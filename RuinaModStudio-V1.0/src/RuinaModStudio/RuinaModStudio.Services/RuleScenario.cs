namespace RuinaModStudio.Services;

internal sealed record RuleScenario(int Health, int Max, int Events, int Other = 80, int Seed = 100, int Counter = 0, int Phase = 1, string InitialStatus = "", int Stacks = 1, int Damage = 0, bool NewRound = false, int InitialTarget = 0, int OtherMax = 100);
