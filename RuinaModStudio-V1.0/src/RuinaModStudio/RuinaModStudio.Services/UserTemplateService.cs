using System;
using System.Collections.Generic;
using System.IO;
using System.IO.Compression;
using System.Linq;
using System.Text;
using System.Text.Json;
using System.Text.RegularExpressions;
using RuinaModStudio.Models;

namespace RuinaModStudio.Services;

public sealed class UserTemplateService
{
	private const int MaxTemplates = 2000;

	private const int MaxJson = 2097152;

	private const long MaxLibrary = 67108864L;

	private static readonly string[] Categories = new string[4] { "Card", "Keypage", "Passive", "Code" };

	private static readonly JsonSerializerOptions JsonOptions = new JsonSerializerOptions
	{
		WriteIndented = true
	};

	private readonly string _root;

	public string RootDirectory => _root;

	public UserTemplateService()
		: this(Path.Combine(UserDataFile.StudioDirectory, "Templates"))
	{
	}

	public UserTemplateService(string root)
	{
		_root = Path.GetFullPath(root);
	}

	private string CategoryPath(string category)
	{
		if (!Categories.Contains(category))
		{
			throw new InvalidDataException("模板分类无效：" + category);
		}
		string text = Path.Combine(_root, category);
		if (new DirectoryInfo(text).LinkTarget != null)
		{
			throw new InvalidDataException("模板目录不能是链接：" + category);
		}
		return text;
	}

	private string TemplatePath(string category, string name)
	{
		bool flag = string.IsNullOrWhiteSpace(name);
		if (!flag)
		{
			string text = name.Trim();
			bool flag2 = ((text == "." || text == "..") ? true : false);
			flag = flag2;
		}
		if (flag)
		{
			throw new InvalidDataException("请输入有效的模板名称。");
		}
		string text2 = new string((from c in name.Trim()
			select (!char.IsControl(c) && !"<>:\"/\\|?*".Contains(c)) ? c : '_').ToArray());
		if (Regex.IsMatch(text2, "^(CON|PRN|AUX|NUL|COM[1-9]|LPT[1-9])(?:\\.|$)", RegexOptions.IgnoreCase | RegexOptions.CultureInvariant))
		{
			text2 = "_" + text2;
		}
		if (text2.Length > 250)
		{
			throw new InvalidDataException("模板名称过长，请缩短后重试。");
		}
		return Path.Combine(CategoryPath(category), text2 + ".json");
	}

	public bool Exists(string category, string name)
	{
		return File.Exists(TemplatePath(category, name));
	}

	private void Validate(UserTemplate item, string? category = null)
	{
		TemplatePath(item.Category, item.Name);
		if (category != null && item.Category != category)
		{
			throw new InvalidDataException("模板分类与所在目录不一致：" + item.Name);
		}
		if (item.Fields == null || item.Fields.Count > 256 || item.Fields.Any((KeyValuePair<string, string> field) => string.IsNullOrWhiteSpace(field.Key) || field.Value == null) || item.Fields.Keys.Distinct(StringComparer.OrdinalIgnoreCase).Count() != item.Fields.Count)
		{
			throw new InvalidDataException("模板字段无效：" + item.Name);
		}
		item.Fields = new Dictionary<string, string>(item.Fields, StringComparer.OrdinalIgnoreCase);
		item.Tags = CleanLabels(item.Tags);
		item.Parameters = CleanLabels(item.Parameters).Where(item.Fields.ContainsKey).ToArray();
		item.Name = item.Name.Trim();
		if (item.Description == null)
		{
			string text = (item.Description = "");
		}
		if (string.IsNullOrWhiteSpace(item.Id))
		{
			item.Id = Guid.NewGuid().ToString("N");
		}
	}

	private static string[] CleanLabels(string[]? labels)
	{
		if (labels == null || labels.Length > 32 || labels.Any((string x) => string.IsNullOrWhiteSpace(x) || x.Length > 64 || x.Any(char.IsControl)))
		{
			throw new InvalidDataException("最多 32 项标签或参数，每项 1～64 个字符。");
		}
		return labels.Select((string x) => x.Trim()).Distinct(StringComparer.OrdinalIgnoreCase).ToArray();
	}

	internal void SaveMetadata(UserTemplate original, bool favorite, string[] tags, string[] parameters)
	{
		UserTemplate userTemplate = ReadFile(TemplatePath(original.Category, original.Name), original.Category);
		if (!Serialize(userTemplate).SequenceEqual(Serialize(original)))
		{
			throw new IOException("模板已在其他窗口修改，请刷新列表。");
		}
		userTemplate.Favorite = favorite;
		userTemplate.Tags = tags;
		userTemplate.Parameters = parameters;
		Save(userTemplate);
	}

	private UserTemplate Read(Stream stream, long length, string? category = null)
	{
		if ((length <= 0 || length > 2097152) ? true : false)
		{
			throw new InvalidDataException("模板 JSON 为空或超过 2 MiB。");
		}
		byte[] array = new byte[(int)length];
		stream.ReadExactly(array);
		if (stream.ReadByte() != -1)
		{
			throw new InvalidDataException("模板大小与声明不符。");
		}
		int start = (((ReadOnlySpan<byte>)array.AsSpan()).StartsWith(Encoding.UTF8.Preamble) ? 3 : 0);
		using JsonDocument jsonDocument = JsonDocument.Parse(array.AsMemory(start), new JsonDocumentOptions
		{
			AllowDuplicateProperties = false,
			MaxDepth = 16
		});
		JsonElement rootElement = jsonDocument.RootElement;
		if (rootElement.ValueKind != JsonValueKind.Object || !rootElement.TryGetProperty("Name", out var value) || !rootElement.TryGetProperty("Category", out value) || !rootElement.TryGetProperty("Fields", out value))
		{
			throw new InvalidDataException("模板 JSON 缺少 Name、Category 或 Fields。");
		}
		UserTemplate userTemplate = rootElement.Deserialize<UserTemplate>();
		Validate(userTemplate, category);
		return userTemplate;
	}

	private UserTemplate ReadFile(string path, string? category = null)
	{
		if (new FileInfo(path).LinkTarget != null)
		{
			throw new InvalidDataException("模板文件不能是链接：" + path);
		}
		using FileStream fileStream = File.OpenRead(path);
		try
		{
			return Read(fileStream, fileStream.Length, category);
		}
		catch (Exception ex) when ((ex is InvalidDataException || ex is JsonException) ? true : false)
		{
			throw new InvalidDataException("无法读取模板 " + path + "：" + ex.Message, ex);
		}
	}

	private static byte[] Serialize(UserTemplate item)
	{
		byte[] array = JsonSerializer.SerializeToUtf8Bytes(item, JsonOptions);
		if (array.Length > 2097152)
		{
			throw new InvalidDataException("模板超过 2 MiB：" + item.Name);
		}
		return array;
	}

	public IReadOnlyList<UserTemplate> List(string? category = null)
	{
		List<UserTemplate> list = new List<UserTemplate>();
		string[] array = (string.IsNullOrWhiteSpace(category) ? Categories : new string[1] { category });
		foreach (string category2 in array)
		{
			try
			{
				string path = CategoryPath(category2);
				if (!Directory.Exists(path))
				{
					continue;
				}
				foreach (string item in Directory.EnumerateFiles(path, "*.json"))
				{
					try
					{
						list.Add(ReadFile(item, category2));
					}
					catch (Exception ex) when ((ex is IOException || ex is UnauthorizedAccessException || ex is InvalidDataException || ex is JsonException) ? true : false)
					{
					}
				}
			}
			catch (Exception ex2) when ((ex2 is IOException || ex2 is UnauthorizedAccessException || ex2 is InvalidDataException) ? true : false)
			{
			}
		}
		return (from x in list
			orderby x.Category, x.Name
			select x).ToArray();
	}

	public UserTemplate Save(UserTemplate template, bool keepMetadata = false)
	{
		Validate(template);
		string path = TemplatePath(template.Category, template.Name);
		bool flag = File.Exists(path);
		if (flag)
		{
			UserTemplate userTemplate = ReadFile(path, template.Category);
			if (!string.Equals(userTemplate.Name, template.Name, StringComparison.OrdinalIgnoreCase))
			{
				throw new InvalidDataException("该名称与另一模板的文件名冲突，请换一个名称。");
			}
			if (keepMetadata)
			{
				template.Tags = userTemplate.Tags;
				template.Parameters = userTemplate.Parameters.Where(template.Fields.ContainsKey).ToArray();
				template.Favorite = userTemplate.Favorite;
				template.Extra = userTemplate.Extra;
				foreach (KeyValuePair<string, string> field in userTemplate.Fields)
				{
					template.Fields.TryAdd(field.Key, field.Value);
				}
				Validate(template);
			}
			template.Id = userTemplate.Id;
			template.CreatedAt = userTemplate.CreatedAt;
		}
		template.UpdatedAt = DateTime.Now;
		byte[] data = Serialize(template);
		UserDataFile.Write(path, (Stream output) =>
		{
			output.Write(data);
		}, flag);
		return template;
	}

	public void Delete(UserTemplate template)
	{
		string path = TemplatePath(template.Category, template.Name);
		if (File.Exists(path))
		{
			if (ReadFile(path, template.Category).Id != template.Id)
			{
				throw new IOException("模板已更改，请刷新后重试。");
			}
			File.Delete(path);
		}
	}

	public void Export(UserTemplate template, string path)
	{
		if (!Path.GetExtension(path).Equals(".json", StringComparison.OrdinalIgnoreCase))
		{
			throw new InvalidDataException("请将模板导出为 .json 文件。");
		}
		Validate(template);
		byte[] data = Serialize(template);
		UserDataFile.Write(path, (Stream output) =>
		{
			output.Write(data);
		});
	}

	public UserTemplate Import(string path)
	{
		UserTemplate userTemplate = ReadFile(path);
		ImportCopy(userTemplate);
		return userTemplate;
	}

	private string ImportCopy(UserTemplate item)
	{
		string name = item.Name;
		string text = TemplatePath(item.Category, name);
		int num = 2;
		while (File.Exists(text))
		{
			item.Name = $"{name} ({num})";
			item.Id = Guid.NewGuid().ToString("N");
			text = TemplatePath(item.Category, item.Name);
			num++;
		}
		byte[] data = Serialize(item);
		UserDataFile.Write(text, (Stream output) =>
		{
			output.Write(data);
		}, overwrite: false);
		return text;
	}

	public void ExportAll(string zipPath)
	{
		if (!Path.GetExtension(zipPath).Equals(".zip", StringComparison.OrdinalIgnoreCase))
		{
			throw new InvalidDataException("请将模板库备份为 .zip 文件。");
		}
		UserDataFile.Write(zipPath, (Stream output) =>
		{
			using ZipArchive zipArchive = new ZipArchive(output, ZipArchiveMode.Create, leaveOpen: true);
			HashSet<string> hashSet = new HashSet<string>(StringComparer.OrdinalIgnoreCase);
			long num = 0L;
			string[] categories = Categories;
			foreach (string text in categories)
			{
				string path = CategoryPath(text);
				if (Directory.Exists(path))
				{
					foreach (string item in Directory.EnumerateFiles(path, "*.json"))
					{
						UserTemplate userTemplate = ReadFile(item, text);
						if (!hashSet.Add(TemplatePath(text, userTemplate.Name)))
						{
							throw new InvalidDataException("模板库中存在同名模板：" + userTemplate.Name);
						}
						byte[] array = Serialize(userTemplate);
						num += array.Length;
						if (hashSet.Count > 2000 || num > 67108864)
						{
							throw new InvalidDataException("模板库超过 2000 个模板或 64 MiB。");
						}
						using Stream stream = zipArchive.CreateEntry(text + "/" + Path.GetFileName(item), CompressionLevel.Optimal).Open();
						stream.Write(array);
					}
				}
			}
		});
	}

	public int ImportAll(string zipPath)
	{
		using FileStream fileStream = File.OpenRead(zipPath);
		if (fileStream.Length > 71303168)
		{
			throw new InvalidDataException("模板 ZIP 超出大小限制。");
		}
		using ZipArchive zipArchive = new ZipArchive(fileStream, ZipArchiveMode.Read);
		if (zipArchive.Entries.Count > 2000 + Categories.Length)
		{
			throw new InvalidDataException("模板 ZIP 条目过多。");
		}
		List<UserTemplate> list = new List<UserTemplate>();
		HashSet<string> hashSet = new HashSet<string>(StringComparer.OrdinalIgnoreCase);
		HashSet<string> hashSet2 = new HashSet<string>(StringComparer.OrdinalIgnoreCase);
		long num = 0L;
		foreach (ZipArchiveEntry entry in zipArchive.Entries)
		{
			string text = entry.FullName.Replace('\\', '/');
			string[] array = text.Split('/');
			if (array.Length != 2 || !Categories.Contains(array[0]) || !hashSet.Add(text) || ((entry.ExternalAttributes >> 16) & 0xF000) == 40960 || (entry.ExternalAttributes & 0x400) != 0)
			{
				throw new InvalidDataException("不支持的模板 ZIP 条目：" + text);
			}
			if (array[1].Length == 0 && entry.Length == 0L)
			{
				continue;
			}
			if (!text.EndsWith(".json", StringComparison.OrdinalIgnoreCase) || text.Contains(':'))
			{
				throw new InvalidDataException("模板库只能包含分类目录中的 JSON 文件：" + text);
			}
			if (list.Count >= 2000 || entry.Length > 67108864 - num)
			{
				throw new InvalidDataException("模板库超过 2000 个模板或 64 MiB。");
			}
			num += entry.Length;
			using Stream stream = entry.Open();
			UserTemplate userTemplate = Read(stream, entry.Length, array[0]);
			if (!hashSet2.Add(TemplatePath(userTemplate.Category, userTemplate.Name)))
			{
				throw new InvalidDataException("ZIP 中存在同名模板：" + userTemplate.Name);
			}
			list.Add(userTemplate);
		}
		List<string> list2 = new List<string>();
		try
		{
			foreach (UserTemplate item in list)
			{
				list2.Add(ImportCopy(item));
			}
			return list2.Count;
		}
		catch (Exception innerException)
		{
			List<string> list3 = new List<string>();
			foreach (string item2 in list2)
			{
				try
				{
					File.Delete(item2);
				}
				catch (Exception ex) when ((ex is IOException || ex is UnauthorizedAccessException) ? true : false)
				{
					list3.Add(item2);
				}
			}
			if (list3.Count > 0)
			{
				throw new IOException("导入失败，以下新增模板未能撤回：" + string.Join(", ", list3), innerException);
			}
			throw;
		}
	}
}
