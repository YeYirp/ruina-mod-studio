using System;
using System.CodeDom.Compiler;
using System.Collections;
using System.Collections.Generic;
using System.Collections.ObjectModel;
using System.ComponentModel;
using System.Diagnostics;
using System.Diagnostics.CodeAnalysis;
using System.Globalization;
using System.IO;
using System.Linq;
using System.Runtime.CompilerServices;
using System.Runtime.InteropServices;
using System.Security.Cryptography;
using System.Text;
using System.Text.Json;
using System.Text.RegularExpressions;
using System.Threading;
using System.Threading.Tasks;
using System.Xml;
using System.Xml.Linq;
using Avalonia;
using Avalonia.Controls;
using Avalonia.Controls.ApplicationLifetimes;
using Avalonia.Controls.Primitives;
using Avalonia.Controls.Shapes;
using Avalonia.Controls.Templates;
using Avalonia.Data;
using Avalonia.Input;
using Avalonia.Input.Platform;
using Avalonia.Interactivity;
using Avalonia.Layout;
using Avalonia.LogicalTree;
using Avalonia.Markup.Xaml;
using Avalonia.Markup.Xaml.MarkupExtensions;
using Avalonia.Markup.Xaml.MarkupExtensions.CompiledBindings;
using Avalonia.Markup.Xaml.XamlIl.Runtime;
using Avalonia.Media;
using Avalonia.Media.Imaging;
using Avalonia.Media.Immutable;
using Avalonia.Platform.Storage;
using Avalonia.Threading;
using AvaloniaEdit;
using AvaloniaEdit.Document;
using AvaloniaEdit.TextMate;
using CompiledAvaloniaXaml;
using RuinaModStudio.Models;
using RuinaModStudio.Services;
using RuinaModStudio.StageReview;
using SkiaSharp;
using TextMateSharp.Grammars;

namespace RuinaModStudio.Views;
public partial class MainWindow
{
	private void ClearSavedSnapshot()
	{
		if (_snapshotProjectKey != null)
		{
			_drafts.Clear(_snapshotProjectKey);
			_snapshotProjectKey = null;
		}
	}

	private void StartDraftSnapshots()
	{
		if (EnabledFeature("snapshots"))
		{
			if (_draftTimer == null)
			{
				_draftTimer = new DispatcherTimer
				{
					Interval = TimeSpan.FromSeconds(5L)
				};
			}
			_draftTimer.Tick -= DraftTimer_Tick;
			_draftTimer.Tick += DraftTimer_Tick;
			_draftTimer.Start();
		}
	}

	private void DraftTimer_Tick(object? sender, EventArgs e)
	{
		if (_project == null)
		{
			return;
		}
		string text = DraftSnapshotService.ProjectKey(_project.RootPath);
		Dictionary<string, Dictionary<string, string>> dictionary = new Dictionary<string, Dictionary<string, string>>();
		string[] array = new string[3] { "Card", "Keypage", "Passive" };
		foreach (string text2 in array)
		{
			if (FormChanged(text2))
			{
				try
				{
					Dictionary<string, string> fields = CaptureCurrentTemplate(text2, requireActive: false).Fields;
					fields["Editing"] = _formRevisions.ContainsKey(text2).ToString();
					dictionary[text2] = fields;
				}
				catch
				{
				}
			}
		}
		if (InvitationDirty && _invitationDraft != null)
		{
			dictionary["Invitation"] = new Dictionary<string, string>
			{
				["Table"] = _invitationTable.Key,
				["Xml"] = _invitationDraft.ToString(SaveOptions.DisableFormatting),
				["Name"] = _invitationName,
				["Original"] = _invitationOriginal?.Data.ToString(SaveOptions.DisableFormatting) ?? "",
				["Local"] = _invitationOriginal?.Local?.ToString(SaveOptions.DisableFormatting) ?? ""
			};
		}
		if (StoryDirty && _story != null)
		{
			dictionary["Story"] = new Dictionary<string, string>
			{
				["File"] = System.IO.Path.GetFileName(_story.TextPath),
				["New"] = (_story.BaseText == null).ToString(),
				["Index"] = StoryLines.SelectedIndex.ToString(),
				["Xml"] = _story.Text.ToString(SaveOptions.DisableFormatting),
				["Fx"] = _story.Effect.ToString(SaveOptions.DisableFormatting),
				["Original"] = _story.BaseText?.ToString(SaveOptions.DisableFormatting) ?? "",
				["OriginalFx"] = _story.BaseEffect?.ToString(SaveOptions.DisableFormatting) ?? ""
			};
		}
		if (_ruleDirty)
		{
			dictionary["Rule"] = new Dictionary<string, string>
			{
				["Editing"] = "True",
				["Rule"] = JsonSerializer.Serialize(CurrentRule()),
				["Before"] = JsonSerializer.Serialize(_ruleBaseline),
				["Original"] = _rulesFile ?? ""
			};
		}
		if (XmlDirty && _currentXmlPath != null)
		{
			dictionary["XmlDocument"] = SourceDraft(_project, _currentXmlPath, _originalXml, XmlSourceEditor.Text);
		}
		if (CodeDirty)
		{
			dictionary["CodeDocument"] = SourceDraft(_project, _currentCodePath, _originalCode, CodePreviewEditor.Text);
		}
		if (dictionary.Count == 0)
		{
			ClearSavedSnapshot();
			return;
		}
		List<string> list = new List<string>();
		array = new string[4] { "CardInfo.xml", "PassiveList.xml", "EquipPage_Enemy.xml", "EquipPage_Librarian.xml" };
		foreach (string path in array)
		{
			string text3 = System.IO.Path.Combine(_project.RootPath, "Data", path);
			if (File.Exists(text3))
			{
				list.Add(text3);
			}
		}
		try
		{
			_drafts.Save(text, _project.RootPath, dictionary, list);
			if (_snapshotProjectKey != null && _snapshotProjectKey != text)
			{
				_drafts.Clear(_snapshotProjectKey);
			}
			_snapshotProjectKey = text;
		}
		catch (Exception ex)
		{
			SetStatus("草稿快照写入失败。" + ex.Message);
		}
	}

	private static Dictionary<string, string> SourceDraft(ModProject project, string? path, string original, string content)
	{
		string text = ((path == null) ? "" : System.IO.Path.GetRelativePath(project.RootPath, path));
		if (System.IO.Path.IsPathRooted(text) || text.StartsWith(".." + System.IO.Path.DirectorySeparatorChar))
		{
			text = "";
		}
		return new Dictionary<string, string>
		{
			["Editing"] = "True",
			["File"] = text,
			["Original"] = ((text.Length == 0) ? "" : original),
			["Text"] = content
		};
	}

	private async Task TryOfferDraftRestoreAsync()
	{
		if (_project == null || !EnabledFeature("snapshots"))
		{
			return;
		}
		string key;
		try
		{
			key = _drafts.FindKey(_project.RootPath);
		}
		catch (Exception ex)
		{
			SetStatus("无法检查恢复草稿。" + ex.Message);
			return;
		}
		if (key == null)
		{
			return;
		}
		(Dictionary<string, Dictionary<string, string>>, bool, long)? tuple = _drafts.Load(key, _project.RootPath);
		if (!tuple.HasValue)
		{
			return;
		}
		Dictionary<string, Dictionary<string, string>> forms;
		bool flag;
		long ticks;
		(forms, flag, ticks) = tuple.Value;
		if (flag)
		{
			SetStatus("检测到草稿快照，但磁盘文件已变化，已跳过自动恢复以保护外部修改。");
			return;
		}
		string text = new DateTime(ticks, DateTimeKind.Utc).ToLocalTime().ToString("MM-dd HH:mm");
		if (!forms.Values.Any((Dictionary<string, string> f) => f.ContainsKey("Editing") || f.ContainsKey("Xml")))
		{
			return;
		}
		if (await ConfirmAsync("恢复草稿", "发现 " + text + " 的未保存草稿快照。恢复并覆盖当前表单内容吗？", "恢复"))
		{
			try
			{
				foreach (KeyValuePair<string, Dictionary<string, string>> item in forms)
				{
					string text3;
					Dictionary<string, string> fields;
					(text3, fields) = item;
					if ((text3 == "CodeDocument" || text3 == "XmlDocument") ? true : false)
					{
						bool flag2 = text3 == "CodeDocument";
						if (!EnabledFeature(flag2 ? "code" : "xml"))
						{
							throw new InvalidOperationException("请先启用草稿对应的源码编辑器。");
						}
						string text4 = fields["File"];
						string text5 = (((text4.Length == 0) & flag2) ? null : ModProjectService.ProjectPath(_project, text4));
						if (text5 != null && ((flag2 ? (!text5.EndsWith(".cs", StringComparison.OrdinalIgnoreCase)) : (!IsXmlFile(text5))) || File.ReadAllText(text5) != fields["Original"]))
						{
							throw new IOException("草稿对应的源文件已变化，原件保持不变。");
						}
						if (flag2)
						{
							ShowPage("code");
							SetCode(text5, fields["Original"]);
							CodePreviewEditor.Text = fields["Text"];
						}
						else
						{
							ShowPage("xml");
							SetXml(text5, fields["Original"]);
							XmlSourceEditor.Text = fields["Text"];
						}
					}
					else
					{
						bool flag3;
						switch (text3)
						{
						case "Story":
						{
							if (!EnabledFeature("story"))
							{
								throw new InvalidOperationException("请重新启用剧情工作区再恢复草稿。");
							}
							StoryPair storyPair = _service.OpenStory(_project, fields["File"], fields["New"] == "True");
							if ((storyPair.BaseText?.ToString(SaveOptions.DisableFormatting) ?? "") != fields["Original"] || (storyPair.BaseEffect?.ToString(SaveOptions.DisableFormatting) ?? "") != fields["OriginalFx"])
							{
								throw new IOException("剧情文件已在外部变化，未覆盖。");
							}
							XElement xElement = XElement.Parse(fields["Xml"], LoadOptions.PreserveWhitespace);
							XElement xElement2 = XElement.Parse(fields["Fx"], LoadOptions.PreserveWhitespace);
							if (xElement.Name != "ScenarioRoot" || xElement2.Name != "SceneEffect")
							{
								throw new InvalidDataException("剧情草稿结构无效。");
							}
							XElement text6 = storyPair.Text;
							object[] content = xElement.Nodes().ToArray();
							text6.ReplaceNodes(content);
							XElement effect = storyPair.Effect;
							content = xElement2.Nodes().ToArray();
							effect.ReplaceNodes(content);
							storyPair.Validate();
							ShowPage("story");
							SetStory(storyPair, int.Parse(fields["Index"]));
							continue;
						}
						case "Rule":
						{
							if (!EnabledFeature("rules"))
							{
								throw new InvalidOperationException("请重新启用可视化效果再恢复草稿。");
							}
							ShowPage("rules");
							if ((_rulesFile ?? "") != fields["Original"])
							{
								throw new IOException("效果规则已有外部修改。");
							}
							VisualRule visualRule = JsonSerializer.Deserialize<VisualRule>(fields["Rule"]) ?? throw new InvalidDataException("草稿格式无效。");
							FlowNode.Read(visualRule.Flow, page: false);
							SetRule(visualRule);
							_ruleBaseline = JsonSerializer.Deserialize<VisualRule>(fields["Before"]);
							ReviewRule();
							continue;
						}
						case "Invitation":
							RestoreInvitation(fields);
							continue;
						case "Card":
						case "Keypage":
						case "Passive":
							flag3 = true;
							break;
						default:
							flag3 = false;
							break;
						}
						if (flag3)
						{
							bool flag4 = fields.GetValueOrDefault("Editing") == "True";
							if (flag4)
							{
								if (text3 == "Keypage")
								{
									SelectCombo(KeypageKind, fields.GetValueOrDefault("Kind", ""));
								}
								ListBox listBox;
								if (text3 == "Keypage")
								{
									listBox = KeypageList;
								}
								else
								{
									listBox = ((text3 == "Passive") ? PassiveList : CardList);
								}
								listBox.SelectedItem = listBox.Items.OfType<EditorItem>().Single((EditorItem x) => x.Id == fields["Id"]);
								if (!_formRevisions.ContainsKey(text3))
								{
									throw new IOException("无法重新载入原记录。");
								}
							}
							await ApplyFieldsAsync(text3, fields, flag4);
						}
					}
				}
				_snapshotProjectKey = key;
				SetStatus("已恢复草稿。核对内容后按 Ctrl + S 保存。");
				return;
			}
			catch (Exception ex2)
			{
				SetStatus("草稿恢复未完成。" + ex2.Message);
				return;
			}
		}
		_drafts.Clear(key);
	}

	private void RestoreInvitation(Dictionary<string, string> fields)
	{
		InvitationTable invitationTable = InvitationTable.Tables.Single((InvitationTable t) => t.Key == fields["Table"]);
		XElement xElement = XElement.Parse(fields["Xml"], LoadOptions.PreserveWhitespace);
		if (xElement.Name != invitationTable.Tag)
		{
			throw new InvalidDataException("快照类别不匹配。");
		}
		ShowPage("receptions");
		ReloadInvitation(invitationTable, invitationTable.Id(xElement));
		if (fields["Original"].Length == 0)
		{
			SelectInvitation(null);
		}
		else if (_invitationOriginal == null || _invitationOriginal.Data.ToString(SaveOptions.DisableFormatting) != fields["Original"] || (_invitationOriginal.Local?.ToString(SaveOptions.DisableFormatting) ?? "") != fields["Local"])
		{
			throw new IOException("接待数据或名称已有变化。");
		}
		_invitationDraft = xElement;
		_invitationName = fields["Name"];
		_invitationCopy = _invitationOriginal == null;
		RenderInvitation();
	}
}
