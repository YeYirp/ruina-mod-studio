using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Security.Cryptography;
using System.Text.Json;
using System.Threading;
using System.Xml;
using System.Xml.Linq;

namespace RuinaModStudio.Services;

internal sealed class CatalogCache
{
	private sealed record Saved(int Format, bool Game, string Label, DateTime SavedAt, CatalogResult Index);

	private readonly Dictionary<string, (byte[] Hash, XElement Document, int Size)> _documents = new Dictionary<string, (byte[], XElement, int)>();

	private string? _source;

	private string? _gameStamp;

	private CatalogResult? _game;

	private long _bytes;

	internal int Reused { get; private set; }

	internal string Details { get; private set; } = "";

	internal static string Snapshot => Path.Combine(UserDataFile.StudioDirectory, "Cache", "catalog-v2.json");

	internal XElement? Find(string name, byte[] data)
	{
		if (!_documents.TryGetValue(name, out (byte[], XElement, int) value) || !SHA256.HashData(data).SequenceEqual(value.Item1))
		{
			return null;
		}
		Reused++;
		return value.Item2;
	}

	internal void Keep(string name, byte[] data, XElement root)
	{
		if (_documents.Remove(name, out (byte[], XElement, int) value))
		{
			_bytes -= value.Item3;
		}
		if (_bytes + data.Length <= 25165824)
		{
			_documents[name] = (SHA256.HashData(data), root, data.Length);
			_bytes += data.Length;
		}
	}

	internal CatalogResult Load(string path, bool game, CancellationToken token = default(CancellationToken), ManualResetEventSlim? resume = null, bool includeMedia = true)
	{
		token.ThrowIfCancellationRequested();
		resume?.Wait(token);
		Reused = 0;
		path = Path.GetFullPath(path);
		if (!game)
		{
			if (_source != path || _bytes >= 25165824)
			{
				_documents.Clear();
				_bytes = 0L;
			}
			_source = path;
			CatalogResult result = GameCatalog.FromMod(path, token, this, resume);
			Details = $"复用 {Reused} 份未变化的文档";
			return result;
		}
		string dir = Path.Combine(path, "LibraryOfRuina_Data");
		string text = Stamp();
		if (_gameStamp == text && _game != null)
		{
			Details = "复用原版索引";
			return _game;
		}
		CatalogResult game2 = GameCatalog.Read(path, token, resume, includeMedia);
		token.ThrowIfCancellationRequested();
		if (text != Stamp())
		{
			throw new IOException("原版文件发生变化，请重新读取。");
		}
		Details = "已更新原版索引";
		_gameStamp = text;
		return _game = game2;
		string Stamp()
		{
			return includeMedia + "|" + string.Join("|", from p in Directory.EnumerateFiles(dir, includeMedia ? "*.assets" : "resources.assets").Order(StringComparer.OrdinalIgnoreCase)
				select new FileInfo(p) into f
				select $"{f.FullName}/{f.Length}/{f.LastWriteTimeUtc.Ticks}");
		}
	}

	internal static void Save(bool game, string label, CatalogResult result)
	{
		UserDataFile.Write(Snapshot, (Stream stream) =>
		{
			JsonSerializer.Serialize(stream, new Saved(2, game, label, DateTime.Now, result));
			if (stream.Length > 100663296)
			{
				throw new IOException("索引超过 96 MiB，保留上次副本。");
			}
		});
	}

	internal static (bool Game, string Title, CatalogResult Result) Open(CancellationToken token)
	{
		using FileStream fileStream = File.OpenRead(Snapshot);
		if (fileStream.Length <= 100663296)
		{
			Saved saved = JsonSerializer.Deserialize<Saved>(fileStream);
			if ((object)saved != null && saved.Format == 2)
			{
				CatalogResult index = saved.Index;
				if ((object)index != null && index.Items != null && index.Issues != null)
				{
					foreach (CatalogItem item in index.Items)
					{
						token.ThrowIfCancellationRequested();
						if ((object)item == null || item.Id == null || item.Kind == null || item.Name == null || item.Source == null || item.Summary == null || item.Xml == null)
						{
							throw new InvalidDataException("离线条目不完整。");
						}
						if (!(item.Xml == "<Asset/>"))
						{
							using XmlReader reader = XmlReader.Create(new StringReader(item.Xml), new XmlReaderSettings
							{
								DtdProcessing = DtdProcessing.Prohibit,
								XmlResolver = null,
								MaxCharactersInDocument = 16777216L
							});
							XElement.Load(reader);
						}
					}
					return (Game: saved.Game, Title: $"离线 · {saved.Label} · {saved.SavedAt:MM-dd HH:mm}", Result: index);
				}
			}
		}
		throw new InvalidDataException("离线索引无效，请重新保存。");
	}
}
