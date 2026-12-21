namespace RuinaModStudio.Services;

public sealed record ProjectHistoryState(EditHistoryStep? Undo, EditHistoryStep? Redo, int UndoCount, int RedoCount, long Bytes, string? Notice);
