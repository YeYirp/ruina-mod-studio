using System;
using System.Collections.Generic;
using System.Linq;
using System.IO;
using System.Reflection;
using System.Xml;
using System.Xml.Linq;
using System.Security.Cryptography;
using System.Text;
using RuinaModStudio.Models;
using RuinaModStudio.Services;
namespace RuinaModStudio.StageReview;
public class Roster {
    public sealed record Choice(string Id,string Book,string Name);
    public sealed record Entry(string Enemy,string Id,string Event,string Line,bool Sync=false);
    public readonly List<Choice> Guests=new();
    public readonly List<string> Sources=new();
    public readonly List<string> Events=new(){"START_BATTLE","COLLEAGUE_DEATH","BATTLE_VICTORY","DEATH","KILLS_OPPONENT"};
    readonly ModProject project;
    readonly ModProjectService service;
    readonly Dictionary<string,XElement> docs=new(StringComparer.OrdinalIgnoreCase);
    readonly Dictionary<string,string> stamps=new(StringComparer.OrdinalIgnoreCase);
    readonly HashSet<string> occupied=new(StringComparer.Ordinal);
    readonly List<string> speech=new();
    readonly string units,books,decks;
    public string Root=>project.RootPath;
    static string Stamp(string path){using var file=File.OpenRead(path);return Convert.ToHexString(SHA256.HashData(file));}
    static string Id(XElement e)=>((string?)e.Attribute("ID")??"").Trim();
    static bool Positive(string s)=>int.TryParse(s,out int n)&&n>0&&n.ToString()==s;
    static XElement One(XElement e,string tag,string id){
        var a=e.Elements(tag).Where(x=>Id(x)==id).ToArray();
        if(a.Length!=1)throw new InvalidDataException($"{tag} {id} 缺失或重复，请先整理项目。");
        return a[0];
    }
    public static XElement Load(string path){
        using var xml=XmlReader.Create(path,new XmlReaderSettings{DtdProcessing=DtdProcessing.Prohibit,XmlResolver=null,MaxCharactersInDocument=16000000});
        return XElement.Load(xml);
    }
    string Fetch(string name,string expected){
        var path=Tools.Local(Root,name)??throw new InvalidDataException("请先在接待编辑中建立并保存 "+name);
        if(docs.ContainsKey(path))throw new InvalidDataException("清单路径重复 "+name);
        stamps[path]=Stamp(path);var doc=docs[path]=Load(path);
        if(doc.Name!=expected)throw new InvalidDataException("请核对文件格式 "+name);
        foreach(var e in doc.Elements())if(Positive(Id(e)))occupied.Add(Id(e));
        return path;
    }
    public Roster(ModProjectService svc,ModProject project){
        service=svc;this.project=project;
        var m=docs[Fetch("StageModInfo.xml","NormalInvitation")].Element("InvitationFile");
        string Get(string k,string f,string tag){
            var n=m?.Element(k);
            if(string.Equals((string?)n?.Attribute("Exist"),"false",StringComparison.OrdinalIgnoreCase))throw new InvalidDataException("先在清单中启用 "+k);
            return Fetch(n?.Element("Path")?.Value.Trim().TrimStart('\\','/')??"Data/"+f,tag);
        }
        units=Get("EnemyUnit","EnemyUnitInfo.xml","EnemyUnitClassRoot");
        books=Get("EquipPage_Enemy","EquipPage_Enemy.xml","BookXmlRoot");
        decks=Get("Deck","Deck_Enemy.xml","DeckXmlRoot");
        speech.Add(Get("Dialog","Combat_Dialog.xml","BattleDialogRoot"));
        if(m?.Element("EquipPage_Librarian")?.Attribute("Exist")?.Value.ToLowerInvariant()=="true")Get("EquipPage_Librarian","EquipPage_Librarian.xml","BookXmlRoot");
        var dir=Path.Combine(Root,"LocalizeManager");
        if(Directory.Exists(dir)&&!File.GetAttributes(dir).HasFlag(FileAttributes.ReparsePoint))
        foreach(var lang in Directory.EnumerateDirectories(dir)){
            var sub=Path.Combine(lang,"BattleDialogues");
            if(File.GetAttributes(lang).HasFlag(FileAttributes.ReparsePoint)||!Directory.Exists(sub)||File.GetAttributes(sub).HasFlag(FileAttributes.ReparsePoint))continue;
            foreach(var p in Directory.EnumerateFiles(sub).Where(x=>Path.GetExtension(x).ToLowerInvariant() is ".txt" or ".xml")){
                if(Path.GetFileName(lang).Equals("cn",StringComparison.OrdinalIgnoreCase)){
                    if(speech.Count>1)throw new InvalidDataException("存在多份中文台词文件，请先合并或手工编辑。");
                    speech.Add(Fetch(Path.GetRelativePath(Root,p),"BattleDialogRoot"));
                }else{
                    var f=Tools.Local(Root,Path.GetRelativePath(Root,p))??throw new InvalidDataException("请检查台词目录中的链接。");
                    stamps[f]=Stamp(f);foreach(var row in Load(f).Elements("Character"))occupied.Add(Id(row));
                }
            }
        }
        foreach(var e in docs[units].Elements("Enemy")){
            var b=e.Elements("BookId").ToArray();
            if(b.Length!=1||b[0].Attributes().Any(a=>a.Name.LocalName.Equals("pid",StringComparison.OrdinalIgnoreCase)&&a.Value.Trim()!=""))continue;
            if(!Positive(Id(e))||!Positive(b[0].Value.Trim()))continue;
            Guests.Add(new(Id(e),b[0].Value.Trim(),e.Element("Name")?.Value??""));
        }
        foreach(var b in docs[books].Elements("Book"))
            if(Positive(Id(b))&&docs[decks].Elements("Deck").Any(x=>Id(x)==Id(b)))Sources.Add(Id(b));
        foreach(var e in docs[speech[0]].Descendants("Type"))if(!Events.Contains(Id(e))&&Id(e)!="")Events.Add(Id(e));
        if(Guests.Count==0||Sources.Count==0)throw new InvalidDataException("需要本包的单核心来宾，以及同编号的敌方核心和牌组。");
    }
    public string[] Suggest(){
        int n=occupied.Select(s=>int.Parse(s)).DefaultIfEmpty(0).Where(x=>x<1000000000).Max()+1;
        return Guests.Select(g=>{while(occupied.Contains(n.ToString()))n++;return(n++).ToString();}).ToArray();
    }
    public string Describe(string id){
        var b=One(docs[books],"Book",id);var eq=b.Element("EquipEffect");
        return $"外观 {b.Element("CharacterSkin")?.Value}     体力 {eq?.Element("HP")?.Value}     混乱 {eq?.Element("Break")?.Value}\n被动  "+string.Join(" · ",eq?.Elements("Passive").Select(x=>x.Value)??Array.Empty<string>())+"\n牌序  "+string.Join("  ",One(docs[decks],"Deck",id).Elements("Card").Select(x=>x.Value));
    }
    public string Lines(string book,string evt){
        foreach(var path in speech.AsEnumerable().Reverse()){
            var a=docs[path].Elements("Character").Where(x=>Id(x)==book).Elements("Type").Where(x=>Id(x)==evt).Elements("BattleDialog").Select(x=>x.Value).ToArray();
            if(a.Length>0)return string.Join("\n",a);
        }
        return "";
    }
    public string Apply(string template,List<Entry> edits,bool commit){
        if(edits.Count==0)throw new InvalidDataException("请勾选至少一位来宾。");
        if(edits.Select(x=>x.Enemy).Distinct().Count()!=edits.Count)throw new InvalidDataException("重复来宾。");
        if(edits.Select(x=>x.Id).Distinct().Count()!=edits.Count)throw new InvalidDataException("核心 ID 重复。");
        if(!Sources.Contains(template))throw new InvalidDataException("模板不可用。");
        foreach(var kv in stamps)if(!File.Exists(kv.Key)||kv.Value!=Stamp(kv.Key))throw new IOException("文件已变动，请重开工具后再预览。"+Path.GetFileName(kv.Key));
        var changed=new[]{units,books,decks}.Concat(speech).ToArray();
        var t=typeof(ModProjectService).GetNestedType("EditBatch",BindingFlags.NonPublic|BindingFlags.Public)!;
        const BindingFlags F=BindingFlags.Public|BindingFlags.NonPublic|BindingFlags.Instance;
        object? batch=commit?Activator.CreateInstance(t,F,null,new object[]{service,project,"同步来宾配装及独立台词"},null):null;
        if(commit)t.GetProperty("RequireUndo",F)!.SetValue(batch,true);
        var dest=new Dictionary<string,XElement>();
        foreach(var p in changed){
            var x=commit?(XElement)t.GetMethod("Xml",F)!.Invoke(batch,new object?[]{p,docs[p].Name.LocalName,null})!:new XElement(docs[p]);
            if(!XNode.DeepEquals(x,docs[p]))throw new IOException("文件已变动，请重新预览。");
            dest[p]=x;
        }
        var sb=new StringBuilder(Describe(template)+"\n\n");
        foreach(var edit in edits){
            var unit=One(dest[units],"Enemy",edit.Enemy);
            var old=Guests.Single(g=>g.Id==edit.Enemy).Book;
            if(!Positive(edit.Id))throw new InvalidDataException("请填写正整数核心 ID。");
            if(edit.Sync){
                if(old!=edit.Id||docs[units].Descendants("BookId").Count(k=>k.Value.Trim()==old)!=1)throw new InvalidDataException("沿用编号只适用于此人独占的敌方核心。共享时请用新编号。");
            }else if(occupied.Contains(edit.Id))throw new InvalidDataException("编号已占用 "+edit.Id+"，请换用空闲编号。");
            foreach(var (p,tag) in new[]{(books,"Book"),(decks,"Deck")}){
                var copy=new XElement(One(docs[p],tag,template));copy.SetAttributeValue("ID",edit.Id);
                if(edit.Sync){
                    var prior=One(dest[p],tag,edit.Id);
                    if(prior.DescendantsAndSelf().Any(e=>!copy.DescendantsAndSelf(e.Name).Any(s=>e.Attributes().All(a=>s.Attribute(a.Name)!=null)))||prior.DescendantNodes().OfType<XComment>().Any()&&!XNode.DeepEquals(prior,copy))
                        throw new InvalidDataException("原记录有额外字段或批注，请改用新编号。");
                    prior.ReplaceWith(copy);
                }else dest[p].Add(copy);
            }
            unit.Element("BookId")!.Value=edit.Id;
            var lines=edit.Line.Replace("\r","").Split('\n',StringSplitOptions.TrimEntries|StringSplitOptions.RemoveEmptyEntries);
            if(lines.Length==0||!Events.Contains(edit.Event)||lines.Length>100)throw new InvalidDataException("每人需填 1 至 100 句台词。");
            foreach(var p in speech){
                XElement? Lookup(string book)=>docs[p].Elements("Character").SingleOrDefault(c=>Id(c)==book);
                var node=new XElement(Lookup(old)??Lookup(template)??docs[speech[0]].Elements("Character").SingleOrDefault(c=>Id(c)==old)??new XElement("Character"));
                node.SetAttributeValue("ID",edit.Id);
                var group=node.Elements("Type").SingleOrDefault(x=>Id(x)==edit.Event);
                if(group==null){group=new XElement("Type",new XAttribute("ID",edit.Event));node.Add(group);}
                var existing=group.Elements("BattleDialog").ToArray();
                for(int i=0;i<lines.Length;i++){
                    if(i<existing.Length){if(existing[i].HasElements)throw new InvalidDataException("台词含特殊结构，请手工编辑。");existing[i].Value=lines[i];}
                    else {int n=i;while(group.Elements("BattleDialog").Any(x=>Id(x)==n.ToString()))n++;group.Add(new XElement("BattleDialog",new XAttribute("ID",n),lines[i]));}
                }
                foreach(var extra in existing.Skip(lines.Length)){if(extra.Attributes().Any(a=>a.Name!="ID")||extra.HasElements)throw new InvalidDataException("多余台词含扩展字段，请手工整理。");extra.Remove();}
                if(edit.Sync&&Lookup(old)!=null)One(dest[p],"Character",old).ReplaceWith(node);else dest[p].Add(node);
            }
            sb.AppendLine($"来宾 {edit.Enemy}   {old} → {edit.Id}   {(edit.Sync?"同步":"新建")}   {lines.Length} 句\n{string.Join(" / ",lines)}");
        }
        sb.AppendLine("\n会同步敌方核心全部配置和同号牌序，保留原掉落。新建时原核心仍保留。台词写入 Data"+(speech.Count==2?" 和现有中文本地化":"")+"，其他语言请另行翻译。");
        if(edits.Select(x=>x.Line.Trim()).Distinct().Count()<edits.Count)sb.AppendLine("注意，有来宾的候选句完全相同。");
        if(commit){
            foreach(var kv in stamps)if(Stamp(kv.Key)!=kv.Value)throw new IOException("文件已变动，已中止。");
            t.GetMethod("Commit",F)!.Invoke(batch,null);
        }
        return sb.ToString();
    }
}
