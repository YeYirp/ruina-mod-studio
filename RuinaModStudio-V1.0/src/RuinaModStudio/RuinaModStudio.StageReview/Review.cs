using System;
using System.IO;
using System.Linq;
using System.Collections.Generic;
using System.Reflection;
using System.Xml;
using System.Xml.Linq;
using System.Runtime.CompilerServices;
using Avalonia;
using Avalonia.Controls;
using Avalonia.Controls.Primitives;
using Avalonia.Layout;
using Avalonia.Media;
using Avalonia.Media.Imaging;
using Avalonia.Input;
using RuinaModStudio.Models;
using RuinaModStudio.Services;
using RuinaModStudio.Views;
using AImage = Avalonia.Controls.Image;

namespace RuinaModStudio.StageReview;

public static class Tools
{
    const BindingFlags Members = BindingFlags.Instance|BindingFlags.NonPublic|BindingFlags.Public;
    static T? Field<T>(object obj,string key) where T:class => obj.GetType().GetField(key,Members)?.GetValue(obj) as T;
    static readonly ConditionalWeakTable<ModProjectService,Switch> Flags=new();
    sealed class Switch { public bool On=true; }
    public static void Refresh(MainWindow w,bool preview,bool check)
    {
        Forge.Attach(w);
        if(Field<ModProjectService>(w,"_service") is {} svc) Flags.GetOrCreateValue(svc).On=check;
        if(Field<WrapPanel>(w,"StoryOrderTools") is not {} group) return;
        var open=group.Children.OfType<Button>().FirstOrDefault(x=>x.Name=="CompositionProof");
        if(open==null) {
            if(!preview) return;
            open=new Button { Name="CompositionProof", Content="构图预览", Margin=new Thickness(2,0,2,3),Padding=new Thickness(10,5) };
            ToolTip.SetTip(open,"从选中对白查看左右站位、背景继承、人物退场与界面遮挡。可切换比例。");
            open.Click+=(_,__)=>Open(w);
            group.Children.Add(open);
        }
        open.IsVisible=preview;
    }
    static async void Open(MainWindow w)
    {
        try{
            var pair=Field<object>(w,"_story");
            if(pair!=null && Field<ModProject>(w,"_project") is {} p &&
               pair.GetType().GetProperty("Text",Members)?.GetValue(pair) is XElement lines &&
               pair.GetType().GetProperty("Effect",Members)?.GetValue(pair) is XElement fx && lines.Descendants("Dialog").Any()){
                using var proof=new Preview(p.RootPath,lines,fx,Field<ListBox>(w,"StoryLines")?.SelectedIndex??0);
                await proof.ShowDialog(w);
            } else if(Field<TextBlock>(w,"StoryNotice") is {} message)
                message.Text="先在剧情页打开剧本，选择一句对白后再预览。";
        } catch(Exception ex) { if(Field<TextBlock>(w,"StoryNotice") is {} msg)msg.Text="构图预览暂不可用。"+ex.Message; }
    }
    public static string? Local(string root,string relative)
    {
        if(string.IsNullOrWhiteSpace(relative)||Path.IsPathRooted(relative)||relative.IndexOfAny(new[]{':','\0'})>=0)return null;
        string full=Path.GetFullPath(root);
        foreach(var part in relative.Replace('\\','/').Split('/')){
            if(part.Length==0||part=="."||part==".."||part.TrimEnd(' ','.')!=part)return null;
            full=Path.Combine(full,part);
            if((!File.Exists(full)&&!Directory.Exists(full))||(File.GetAttributes(full)&FileAttributes.ReparsePoint)!=0)return null;
        }
        return File.Exists(full)? full:null;
    }
    static XElement? Read(string root,string path){
        var file=Local(root,path);if(file==null)return null;
        using var stream=File.OpenRead(file);
        using var xml=XmlReader.Create(stream,new XmlReaderSettings{DtdProcessing=DtdProcessing.Prohibit,XmlResolver=null,MaxCharactersInDocument=8*1024*1024});
        return XElement.Load(xml,LoadOptions.SetLineInfo);
    }
    static string Attr(XElement e,string k="ID")=>((string?)e.Attribute(k)??"").Trim();
    public static IReadOnlyList<ValidationFinding> Review(IReadOnlyList<ValidationFinding> previous,ModProjectService service,ModProject project)
    {
        if(Flags.TryGetValue(service,out var flag)&&!flag.On)return previous;
        var result=previous.ToList();
        try{
            var root=project.RootPath;
            var manifest=Read(root,"StageModInfo.xml")?.Element("InvitationFile");
            string Data(string key,string filename){
                var node=manifest?.Element(key);
                if(string.Equals((string?)node?.Attribute("Exist"),"false",StringComparison.OrdinalIgnoreCase))return "";
                return node?.Element("Path")?.Value.Trim().TrimStart('\\','/').Replace('\\','/')??"Data/"+filename;
            }
            var stage=Data("Stage","StageInfo.xml");var units=Data("EnemyUnit","EnemyUnitInfo.xml");var dialog=Data("Dialog","Combat_Dialog.xml");
            var stages=Read(root,stage);var enemies=Read(root,units);var groups=Read(root,dialog);
            if(stages==null||enemies==null||groups==null)return result;
            var books=enemies.Elements("Enemy").Where(x=>x.Elements("BookId").Count()==1)
                .ToLookup(x=>Attr(x),x=>x.Element("BookId")!.Value.Trim());
            var lines=groups.Elements("Character").ToLookup(x=>Attr(x));
            var reported=new HashSet<string>();
            foreach(var stageNode in stages.Elements("Stage")){
                int wave=0;
                foreach(var node in stageNode.Elements("Wave")){
                    wave++;
                    var roster=node.Elements("Unit").Where(x=>string.IsNullOrWhiteSpace(Attr(x,"Pid"))&&string.IsNullOrWhiteSpace(Attr(x,"pid")))
                        .Select(x=>x.Value.Trim()).Where(x=>books[x].Count()==1).Select(x=>(id:x,book:books[x].First())).Where(x=>x.book.Length>0).ToArray();
                    if(roster.Length<2)continue;
                    foreach(var (kind,label) in new[]{("START_BATTLE","开场"),("COLLEAGUE_DEATH","同伴阵亡"),("BATTLE_VICTORY","胜利")}) {
                        var rows=roster.Select(x=>(x.id,x.book,words:lines[x.book].SelectMany(c=>c.Elements("Type")).Where(t=>Attr(t)==kind)
                            .SelectMany(t=>t.Elements("BattleDialog")).Select(t=>t.Value.Trim()).Where(v=>v.Length>0).Distinct().Take(2).ToArray()));
                        foreach(var dup in rows.Where(x=>x.words.Length==1).GroupBy(x=>x.words[0]).Where(g=>g.Count()>1)){
                            if(kind=="COLLEAGUE_DEATH"&&roster.Length<3)continue;
                            var ids=string.Join("、",dup.Select(x=>x.book).Distinct().Take(6));
                            var reason=dup.Select(x=>x.book).Distinct().Count()==1?
                                "游戏按核心书页读取台词。要让每人说不同的话，请分别复制敌方核心和同编号牌组，再给每个核心填写独立台词。":"请为各核心改写台词，或为该时机添加不同候选句。";
                            var msg=$"接待 {Attr(stageNode,"id")} 第 {wave} 波有 {dup.Count()} 位来宾的{label}台词相同且只有一句（核心 {ids}）。{reason}";
                            if(reported.Add(msg))result.Add(new ValidationFinding("warning",msg,stage,((IXmlLineInfo)node).LineNumber));
                            if(reported.Count>=40)return result;
                        }
                    }
                }
            }
        }catch(Exception ex) when(ex is IOException or XmlException or UnauthorizedAccessException or ArgumentException or NotSupportedException) {
            result.Add(new ValidationFinding("warning","未完成同波台词复核。"+ex.Message,"StageModInfo.xml",null));
        }
        return result;
    }
}
public sealed class Preview:Window,IDisposable
{
    readonly string root;
    readonly XElement[] lines;
    readonly Dictionary<string,XElement> effects;
    readonly Dictionary<string,Bitmap> cache=new(StringComparer.OrdinalIgnoreCase);
    readonly Canvas stage=new(){Height=900,ClipToBounds=true,Background=Brush("#161922")};
    readonly TextBlock summary=Label("",13,"#CECBC4");
    readonly TextBlock counter=Label("",15,"#F3CE91");
    readonly TextBlock detail=Label("",13,"#E8D5B4");
    readonly CheckBox guides=new(){Content="遮挡参考",IsChecked=true,VerticalAlignment=VerticalAlignment.Center};
    readonly ComboBox ratio=new(){ItemsSource=new[]{"16:10","16:9","4:3"},SelectedIndex=0,Width=100};
    readonly Button before=new(){Content="上一句"},next=new(){Content="下一句"};
    readonly Slider pos=new(){Minimum=0,TickFrequency=1,IsSnapToTickEnabled=true,MinWidth=140,VerticalAlignment=VerticalAlignment.Center};
    readonly List<string> notes=new();
    readonly Dictionary<string,int> tops=new(StringComparer.OrdinalIgnoreCase);
    int index;
    static IBrush Brush(string color)=>new SolidColorBrush(Color.Parse(color));
    static TextBlock Label(string text,double size,string color)=>new(){Text=text,FontSize=size,Foreground=Brush(color),TextWrapping=TextWrapping.Wrap,VerticalAlignment=VerticalAlignment.Center};
    static void Set(Control c,double x,double y){Canvas.SetLeft(c,x); Canvas.SetTop(c,y);}
    static void At(Grid g,Control c,int row,int col){Grid.SetRow(c,row);Grid.SetColumn(c,col);g.Children.Add(c);}
    void Overlay(Control view,double x,double y){Set(view,x,y);stage.Children.Add(view);}
    public Preview(string directory,XElement doc,XElement effect,int start){
        root=directory;
        lines=doc.Descendants("Dialog").ToArray();
        effects=effect.Descendants("Dialogue").GroupBy(x=>(string?)x.Attribute("ID")??"").ToDictionary(g=>g.Key,g=>g.First());
        Title="剧情构图预览  ·  Ruina Mod Studio V1.0";
        Width=1020;Height=760;MinWidth=670;MinHeight=510;WindowStartupLocation=WindowStartupLocation.CenterOwner;
        Background=Brush("#171A21");Foreground=Brush("#EBE3D3");
        var grid=new Grid{Margin=new Thickness(18,14),RowDefinitions=new RowDefinitions("Auto,*,Auto,Auto,Auto")};
        var top=new Grid{ColumnDefinitions=new ColumnDefinitions("*,Auto,Auto"),Margin=new Thickness(0,0,0,12)};
        At(top,counter,0,0);guides.Margin=new Thickness(12,0,14,0);At(top,guides,0,1);At(top,ratio,0,2);At(grid,top,0,0);
        var frame=new Border{Background=Brush("#0B0D12"),CornerRadius=new CornerRadius(6),ClipToBounds=true,Child=new Viewbox{Stretch=Stretch.Uniform,Child=stage}};
        At(grid,frame,1,0);
        var bar=new Grid{ColumnDefinitions=new ColumnDefinitions("Auto,*,Auto"),Margin=new Thickness(0,12,0,6)};
        pos.Maximum=Math.Max(1,lines.Length-1);pos.IsEnabled=lines.Length>1;pos.Margin=new Thickness(14,0);
        At(bar,before,0,0);At(bar,pos,0,1);At(bar,next,0,2);At(grid,bar,2,0);
        At(grid,summary,3,0);detail.Margin=new Thickness(0,5,0,0);At(grid,detail,4,0);
        Content=grid;
        before.Click+=(_,_)=>Seek(index-1);next.Click+=(_,_)=>Seek(index+1);
        pos.ValueChanged+=(_,_)=>Seek((int)Math.Round(pos.Value));
        ratio.SelectionChanged+=(_,_)=>Paint();
        guides.IsCheckedChanged+=(_,_)=>Paint();
        KeyDown+=(_,e)=>{if(e.Key==Key.Escape)Close();else if(e.Key==Key.Left||e.Key==Key.Right){Seek(index+(e.Key==Key.Left?-1:1));e.Handled=true;}};
        Seek(start,true);
    }
    public void Seek(int i,bool force=false){
        if(lines.Length==0)return;
        i=Math.Clamp(i,0,lines.Length-1);
        if(!force&&i==index)return;
        index=i;pos.Value=i;before.IsEnabled=i>0;next.IsEnabled=i<lines.Length-1;Paint();
    }
    Bitmap? Pic(string group,string name,bool dim=false){
        if(string.IsNullOrWhiteSpace(name))return null;
        if(!Path.HasExtension(name))name+=".png";
        if(Path.GetFileName(name)!=name){notes.Add("请核对本地资源名");return null;}
        var path=Tools.Local(root,"Resource/"+group+"/"+name);
        if(path==null){notes.Add("未找到本地图片 "+name);return null;}
        var key=(dim?"dim:":"lit:")+path;
        if(cache.TryGetValue(key,out var b))return b;
        using var input=File.OpenRead(path);
        if(input.Length>32*1024*1024){notes.Add("图片超过预览限制 "+name);return null;}
        using(var probe=SkiaSharp.SKCodec.Create(input)){
            if(probe==null||probe.Info.Width*(long)probe.Info.Height>8388608){notes.Add("图片尺寸或格式需复核 "+name);return null;}
        }
        
        if(group=="StoryStanding" && !tops.ContainsKey(name)){
            using var raw=SkiaSharp.SKBitmap.Decode(path);
            if(raw!=null){
                var y=0;
                for(;y<raw.Height;y++){
                    bool visible=false;
                    for(int x=0;x<raw.Width;x+=2)if(raw.GetPixel(x,y).Alpha>127){visible=true;break;}
                    if(visible)break;
                }
                tops[name]=y;
            }
        }
        if(dim){
            using var src=SkiaSharp.SKBitmap.Decode(path);
            if(src==null){notes.Add("无法读取 "+name);return null;}
            using var pixels=new SkiaSharp.SKBitmap(src.Width,src.Height);
            using(var ctx=new SkiaSharp.SKCanvas(pixels)){
                ctx.Clear(SkiaSharp.SKColors.Transparent);
                ctx.DrawBitmap(src,0,0);
                ctx.DrawColor(new SkiaSharp.SKColor(0,0,0,184),SkiaSharp.SKBlendMode.SrcATop);
            }
            using var data=pixels.Encode(SkiaSharp.SKEncodedImageFormat.Png,80);
            using var stream=data.AsStream();
            return cache[key]=new Bitmap(stream);
        }
        return cache[key]=new Bitmap(path);
    }
    public void Paint(){
        if(lines.Length==0)return;
        stage.Children.Clear();notes.Clear();
        if(cache.Count>12){foreach(var old in cache.Values)old.Dispose();cache.Clear();}
        try{
            double w=stage.Width=ratio.SelectedIndex switch{1=>1600,2=>1200,_=>1440};
            var cast=new Dictionary<string,(string pos,bool speak)>();
            var line=lines[index];
            string bg="",id=(string?)line.Attribute("ID")??"",model=(string?)line.Attribute("Model")??"";
            string content=line.Element("Content")?.Value??"",teller=line.Element("Teller")?.Value??"";
            for(var i=0;i<=index;i++){
                if(i==index&&cast.Count>0)foreach(var old in cast.Keys.ToArray())cast[old]=(cast[old].pos,false);
                if(!effects.TryGetValue((string?)lines[i].Attribute("ID")??"",out var e))continue;
                var v=(string?)e.Element("Bg")?.Attribute("Src");
                if(!string.IsNullOrWhiteSpace(v)&&v!="None"&&v!="Continue")bg=v;
                foreach(var c in e.Element("CharacterList")?.Elements("Character")??Enumerable.Empty<XElement>()){
                    var k=(string?)c.Attribute("Name")??""; if(k=="")continue;
                    if(c.Element("Deactive")!=null){cast.Remove(k);continue;}
                    if(c.Element("Active")!=null||cast.ContainsKey(k))cast[k]=((string?)c.Attribute("Pos")??"C",i==index&&string.Equals((string?)c.Attribute("Telling"),"true",StringComparison.OrdinalIgnoreCase));
                }
            }
            counter.Text=$"构图预览    {index+1} / {lines.Length}    ·    ID {id}    {teller}";
            if(Pic("StoryBgSprite",bg) is {} place)Overlay(new AImage{Source=place,Width=w,Height=900,Stretch=Stretch.UniformToFill},0,0);
            if(!effects.ContainsKey(id))notes.Add("本句没有匹配到演出");
            if(model!=""&&model!="None"&&!cast.ContainsKey(model))notes.Add("说话人未登场");
            if(cast.Count>6)notes.Add("仅显示六位");
            var used=new HashSet<string>();
            foreach(var (key,person) in cast.OrderByDescending(k=>k.Key==model).Take(6).OrderBy(k=>k.Key==model)){
                var p=person.pos;
                if(!used.Add(p))notes.Add("同一站位有多人 "+p);
                bool talking=key==model||person.speak;
                if(Pic("StoryStanding",key,!talking) is not {} im)continue;
                double x=w/2+(p.Length==2&&char.IsDigit(p[1])?p[1]-'0':0)*225*(p.StartsWith("L")?-1:1);
                double px=im.PixelSize.Width*1.08,ph=im.PixelSize.Height*1.08;
                var file=Path.HasExtension(key)?key:key+".png";
                if(tops.TryGetValue(file,out var top)&&1032-(im.PixelSize.Height-top)*1.08<86)notes.Add(key+" 可能越过上沿，建议给头顶留白");
                var panel=new Canvas{Width=px,Height=ph};
                var image=new AImage{Source=im,Width=px,Height=ph,Stretch=Stretch.Fill};
                if(p.StartsWith("L")){image.RenderTransformOrigin=RelativePoint.Center;image.RenderTransform=new ScaleTransform(-1,1);}
                panel.Children.Add(image);

                Overlay(panel,x-px/2,1032-ph);
                if(guides.IsChecked==true){
                    var desc=Label(p+"   "+key,18,"#F2DAB4");desc.MaxWidth=300;
                    Overlay(desc,Math.Clamp(x-80,12,w-245),99);
                }
            }
            if(guides.IsChecked==true){
                Overlay(new Border{Width=w,Height=86,Background=Brush("#9A170F15"),BorderBrush=Brush("#BFBC935C"),BorderThickness=new Thickness(0,0,0,2)},0,0);
                Overlay(Label("顶部装饰遮挡区",22,"#D4B988"),28,30);
                Overlay(new Border{Width=205,Height=92,Background=Brush("#9F261821"),CornerRadius=new CornerRadius(16)},w-214,71);
                Overlay(Label("菜单",22,"#D4B988"),w-125,104);
                Overlay(new Border{Width=w,Height=288,Background=Brush("#D00A080D"),BorderBrush=Brush("#AFB79164"),BorderThickness=new Thickness(0,1,0,0)},0,612);
                Overlay(Label(teller,30,"#DDC191"),w*.107,635);
                var speech=Label(content,28,"#F4EBD5");speech.Width=w*.71;speech.MaxHeight=126;Overlay(speech,w*.16,715);
            }
            summary.Text="背景  "+(bg==""?"未指定":bg)+"    ·    "+(cast.Count==0?"空镜":string.Join("     ",cast.Take(6).Select(kv=>kv.Value.pos+"  "+kv.Key)));
            detail.Text=(notes.Count>0?string.Join("  ·  ",notes.Distinct().Take(3))+"    |    ":"")+"静态估算，按原尺寸底部对齐。左右键逐句，Esc 关闭。";
        }catch(Exception e){detail.Text="无法预览这句。"+e.Message;}
    }
    public void Dispose(){stage.Children.Clear();foreach(var im in cache.Values)im.Dispose();cache.Clear();}
}
