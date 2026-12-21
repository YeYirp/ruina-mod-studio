using System;
using System.Linq;
using System.IO;
using System.Reflection;
using System.Text;
using System.Text.Json;
using System.Security.Cryptography;
using System.Xml.Linq;
using System.Collections.Generic;
using System.Globalization;
using System.Runtime.InteropServices;
using Avalonia;
using Avalonia.Controls;
using Avalonia.Layout;
using Avalonia.Media;
using Avalonia.Media.Imaging;
using Avalonia.Threading;
using Avalonia.Platform.Storage;
using RuinaModStudio.Models;
using RuinaModStudio.Services;
using RuinaModStudio.Views;
namespace RuinaModStudio.StageReview;
public sealed partial class Forge:Window {
    public static readonly string[] Keys={"guestKit","motionLab","roundLab","enemyPlanner","floorLab"};
    public static readonly string[] Names={"配装与发言","攻击演出","跨幕模拟","敌人 AI","战斗地图"};
    const BindingFlags F=BindingFlags.Public|BindingFlags.NonPublic|BindingFlags.Instance;
    static T? Get<T>(object o,string name)where T:class=>o.GetType().GetField(name,F)?.GetValue(o) as T;
    static bool Enabled(MainWindow w,string id)=>(bool)typeof(MainWindow).GetMethod("EnabledFeature",F)!.Invoke(w,new object[]{id})!;
    public static void Attach(MainWindow w){
        if(Get<StackPanel>(w,"WorkspaceActions") is not {} bar)return;
        var btn=bar.Children.OfType<Button>().FirstOrDefault(x=>x.Name=="BattleForge");
        if(btn==null){
            btn=new Button{Name="BattleForge",Content="战斗工坊",Padding=new Thickness(10,6),Margin=new Thickness(2,0,2,4)};
            ToolTip.SetTip(btn,"配装、动作、跨幕推演、敌人 AI 与地图。可在功能管理中心分别关闭。");
            btn.Click+=async(_,_)=>{
                try{
                    if(Get<ModProject>(w,"_project") is not {} p)throw new Exception("请先打开一个工程。");
                    var forge=new Forge(w,p,Keys.Select(k=>Enabled(w,k)).ToArray());
                    await forge.ShowDialog(w);
                }catch(Exception ex){if(Get<TextBlock>(w,"StatusText") is {} msg)msg.Text=ex.GetBaseException().Message;}
            };
            bar.Children.Insert(0,btn);
        }
        btn.IsVisible=Keys.Any(k=>Enabled(w,k));
    }
    readonly MainWindow owner;
    readonly ModProject project;
    readonly ModProjectService svc;
    readonly TextBlock status=Label("草稿与导出在软件目录的 RuinaData 内，独立于游戏运行包。",13,"#e8c38b");
    readonly StackPanel left=Column(),right=Column();
    readonly Dictionary<string,Bitmap> pics=new();
    readonly DispatcherTimer timer=new(){Interval=TimeSpan.FromMilliseconds(33)};
    readonly List<Button> tabs=new();
    string store="";
    int page=-1;
    bool playing;
    Action? save;
    Action? tick;
    static IBrush B(string hex)=>new SolidColorBrush(Color.Parse(hex));
    static TextBlock Label(string t,double size=14,string color="#D5D8E3")=>new(){Text=t,FontSize=size,Foreground=B(color),TextWrapping=TextWrapping.Wrap,VerticalAlignment=VerticalAlignment.Center};
    static StackPanel Column(params Control[] cs){var g=new StackPanel{Spacing=10};foreach(var c in cs)g.Children.Add(c);return g;}
    static WrapPanel Row(params Control[] cs){var g=new WrapPanel();foreach(var c in cs){c.Margin=new Thickness(0,0,7,5);g.Children.Add(c);}return g;}
    static Border Card(params Control[] c)=>new(){CornerRadius=new CornerRadius(7),Background=B("#282E39"),Padding=new Thickness(13),Child=Column(c)};
    static TextBox Txt(string text,int width=88,bool many=false)=>new(){Text=text,Width=width>0?width:double.NaN,AcceptsReturn=many,MinHeight=many?65:31,TextWrapping=many?TextWrapping.Wrap:TextWrapping.NoWrap,VerticalContentAlignment=VerticalAlignment.Center};
    static ComboBox Combo(string[] items,int n=0,int width=144)=>new(){ItemsSource=items,Width=width,SelectedIndex=items.Length==0?-1:Math.Clamp(n,0,items.Length-1)};
    static string Value(TextBox t)=>t.Text?.Trim()??"";
    static int Num(TextBox t,int lo=0,int hi=9999){
        if(!int.TryParse(Value(t),out int x)||x<lo||x>hi)throw new Exception($"“{Value(t)}” 应是 {lo} 到 {hi} 的整数。");
        return x;
    }
    static double Decimal(TextBox t,double lo,double hi){
        if(!double.TryParse(Value(t),NumberStyles.Float,CultureInfo.InvariantCulture,out double x)||!double.IsFinite(x)||x<lo||x>hi)throw new Exception($"请输入 {lo} 至 {hi}，小数点用 . ");
        return x;
    }
    static string N(double v)=>v.ToString("0.###",CultureInfo.InvariantCulture);
    static StackPanel Box(string name,Control c)=>Column(Label(name,12,"#BABFCC"),c);
    static void Put(Panel p,params Control[] cs){foreach(var c in cs)p.Children.Add(c);}
    static string Pick(ComboBox c)=>c.SelectedItem?.ToString()??"";
    void Safe(Action a){try{a();}catch(Exception e){Stop();status.Text="未完成  ·  "+e.GetBaseException().Message;}}
    Button Btn(string t,Action action,string? name=null){
        var b=new Button{Content=t,Name=name,Padding=new Thickness(12,7),HorizontalContentAlignment=HorizontalAlignment.Center};
        b.Click+=(_,_)=>Safe(action);return b;
    }
    static ScrollViewer Scroll(Control c)=>new(){Content=c,HorizontalScrollBarVisibility=Avalonia.Controls.Primitives.ScrollBarVisibility.Disabled};
    public Forge(MainWindow w,ModProject p,bool[] allowed){
        owner=w;project=p;svc=Get<ModProjectService>(owner,"_service")!;
        store=Path.Combine(AppContext.BaseDirectory,"RuinaData","BattleForge",Convert.ToHexString(SHA256.HashData(Encoding.UTF8.GetBytes(Path.GetFullPath(project.RootPath).ToUpperInvariant())))[..16]);
        Width=1120;Height=790;MinWidth=860;MinHeight=570;Title="战斗工坊    ·    "+p.Title+"    /    Ruina Mod Studio V1.0";
        Background=B("#151922");Foreground=B("#EBE8DF");WindowStartupLocation=WindowStartupLocation.CenterOwner;
        var grid=new Grid{RowDefinitions=new RowDefinitions("Auto,*,Auto"),Margin=new Thickness(18)};
        var header=Row(Label("战斗工坊    ",20,"#E8C78B"));
        for(int i=0;i<Names.Length;i++){
            int ix=i;var b=Btn(Names[ix],()=>Open(ix),Keys[ix]);tabs.Add(b);b.IsVisible=allowed[ix];
            b.Margin=new Thickness(0,0,6,5);header.Children.Add(b);
        }
        var body=new Grid{ColumnDefinitions=new ColumnDefinitions("48*,14,52*"),Margin=new Thickness(0,10)};
        var rhs=Scroll(right);Grid.SetColumn(rhs,2);Put(body,Scroll(left),rhs);
        var foot=new Grid{ColumnDefinitions=new ColumnDefinitions("*,Auto")};
        var saveBtn=Btn("保存当前方案",()=>{if(save==null)throw new Exception("配装请先预览，再写入项目。");save();status.Text="已保存到 "+store;},"SavePlan");
        tabs.Add(saveBtn);Grid.SetColumn(saveBtn,1);Put(foot,status,saveBtn);Grid.SetRow(body,1);Grid.SetRow(foot,2);Put(grid,header,body,foot);Content=grid;
        timer.Tick+=(_,_)=>Safe(()=>tick?.Invoke());
        Closed+=(_,_)=>{Stop();DisposeImages();};
        Open(Array.FindIndex(allowed,x=>x));
    }
    void Stop(){playing=false;timer.Stop();if(audio)PlaySound(null,IntPtr.Zero,0);audio=false;}
    void DisposeImages(){foreach(var b in pics.Values)b.Dispose();pics.Clear();}
    void Open(int n){
        if(n<0||n>=5||!tabs[n].IsVisible)return;
        Stop();tick=null;save=null;left.Children.Clear();right.Children.Clear();DisposeImages();page=n;
        for(int i=0;i<5;i++){tabs[i].Background=B(i==page?"#865931":"#303746");tabs[i].Foreground=B("#FFFFFF");}
        tabs[5].IsVisible=n!=0;
        status.Text=n==0?"先预览。写入后可在主窗口撤销整批操作。":"请在切换工具或关闭前保存方案。导出仅创建新目录。";
        Safe(()=>{switch(n){case 0:Kit();break;case 1:Motion();break;case 2:Rounds();break;case 3:Brain();break;case 4:Map();break;}});
        if(left.Children.Count==0)Put(left,Card(Label("这个项目还缺少所需数据。"),Label(status.Text??"")));
    }
    static readonly JsonSerializerOptions Json=new(){WriteIndented=true,IncludeFields=true};
    string PathForPlan=>Path.Combine(store,Keys[page]+".json");
    T Load<T>()where T:new(){
        try{if(File.Exists(PathForPlan))return JsonSerializer.Deserialize<T>(File.ReadAllText(PathForPlan),Json)??new T();}
        catch(Exception e){status.Text="未能读取旧方案，已留存原件。"+e.Message;}
        return new T();
    }
    void Save<T>(T item){
        Directory.CreateDirectory(store);
        string tmp=PathForPlan+"."+Guid.NewGuid().ToString("N")+".tmp";
        File.WriteAllText(tmp,JsonSerializer.Serialize(item,Json));
        if(File.Exists(PathForPlan))File.Replace(tmp,PathForPlan,PathForPlan+".bak");else File.Move(tmp,PathForPlan);
    }
    string Export(Action<string> write){
        string path=Path.Combine(store,"Exports",Keys[page]+"_"+DateTime.Now.ToString("yyyyMMdd_HHmmss")+"_"+Guid.NewGuid().ToString("N")[..6]);
        if(File.Exists(path)||Directory.Exists(path))throw new IOException("请再试一次。");
        var temp=path+".pending";Directory.CreateDirectory(temp);write(temp);Directory.Move(temp,path);
        status.Text="已导出到 "+path;return path;
    }
    void EnsureClean(){
        foreach(string k in new[]{"HasFormDrafts","XmlDirty","CodeDirty"})if(typeof(MainWindow).GetProperty(k,F)?.GetValue(owner) is true)
            throw new Exception("主窗口有未保存的改动，请先保存或撤销。");
        if(!ReferenceEquals(project,Get<ModProject>(owner,"_project")))throw new Exception("项目已切换，请重新打开。");
    }
    void Kit(){
        var roster=new Roster(svc,project);
        var source=Combo(roster.Sources.ToArray(),0,115);
        var events=Combo(roster.Events.Select(x=>x switch{"START_BATTLE"=>"开场","COLLEAGUE_DEATH"=>"同伴阵亡","BATTLE_VICTORY"=>"胜利","DEATH"=>"死亡","KILLS_OPPONENT"=>"击杀",_=>x}).ToArray(),0,145);
        var panel=Column();var result=Label("");var plan=new List<Func<Roster.Entry?>>();
        var detail=Label(roster.Describe(Pick(source)));
        source.SelectionChanged+=(_,_)=>Safe(()=>detail.Text=roster.Describe(Pick(source)));
        var fresh=roster.Suggest();
        void Guests(){
            panel.Children.Clear();plan.Clear();
            int i=0;
            foreach(var g in roster.Guests){
                var on=new CheckBox{IsChecked=false,Content=g.Id+"   "+g.Name};
                var id=Txt(fresh[i++],102);var sync=new CheckBox{Content="沿用独占编号",IsChecked=false};
                var next=Value(id);sync.IsCheckedChanged+=(_,_)=>{id.IsEnabled=sync.IsChecked!=true;id.Text=id.IsEnabled?next:g.Book;};
                var ev=roster.Events[events.SelectedIndex];
                var line=Txt(roster.Lines(g.Book,ev),0,true);
                Put(panel,Card(on,Row(Label("原 "+g.Book+" →"),id,sync),line));
                plan.Add(()=>on.IsChecked==true?new Roster.Entry(g.Id,Value(id),ev,Value(line),sync.IsChecked==true):null);
            }
        }
        Guests();
        events.SelectionChanged+=(_,_)=>Safe(Guests);
        string? snapshot=null;
        void Review(bool commit){
            EnsureClean();
            var edits=plan.Select(f=>f()).OfType<Roster.Entry>().ToList();
            string now=JsonSerializer.Serialize(new{book=Pick(source),edits});
            if(commit&&snapshot!=now)throw new Exception("请按当前选择重新预览。");
            result.Text=roster.Apply(Pick(source),edits,commit);
            snapshot=now;
            if(!commit){status.Text="核对右侧变更清单后可写入。";return;}
            status.Text="已写入。主窗口可撤销。";
            try{
                foreach(string method in new[]{"AfterDataChange","RefreshEditorLists"})typeof(MainWindow).GetMethod(method,F)?.Invoke(owner,null);
                if(Get<object>(owner,"_invitationTable") is {} table)typeof(MainWindow).GetMethod("ReloadInvitation",F)?.Invoke(owner,new object?[]{table,null});
            }
            finally{Close();}
        }
        Put(left,Card(Label("01    选择模板和发言时机",17,"#FFD499"),Row(Box("敌方核心",source),Box("时机",events)),detail,Label("勾选来宾，每行一句。切换时机会重新读取已保存的台词。",13)),panel);
        Put(right,Card(Label("02    核对变更",17,"#FFD499"),Label("新编号会复制核心与牌组。沿用时将按模板更新该人的整套配置。其他时机保留原台词。"),Row(Btn("预览分配",()=>Review(false),"KitPreview"),Btn("写入并返回",()=>Review(true),"KitCommit")),result));
    }
    string? LocalData(string k,string fallback){
        var m=Tools.Local(project.RootPath,"StageModInfo.xml");
        var node=m==null?null:Roster.Load(m).Element("InvitationFile")?.Element(k);
        if((string?)node?.Attribute("Exist") is "false" or "False")return null;
        return Tools.Local(project.RootPath,node?.Element("Path")?.Value.Trim().TrimStart('\\','/')??"Data/"+fallback);
    }
    XElement[] Cards()=>LocalData("CardInfo","CardInfo.xml") is {} f?Roster.Load(f).Elements("Card").ToArray():Array.Empty<XElement>();
    bool audio;
    [DllImport("winmm.dll",CharSet=CharSet.Unicode)]
    static extern bool PlaySound(string? path,IntPtr module,int flags);
    void Listen(string f){
        if(!File.Exists(f)||Path.GetExtension(f).ToLowerInvariant()!=".wav"||new FileInfo(f).Length>128*1024*1024)throw new Exception("请选择本地 WAV 文件，限 128 MiB。");
        if(!PlaySound(Path.GetFullPath(f),IntPtr.Zero,0x20003))throw new Exception("请检查 WAV 编码。");
        audio=true;
    }
    Button Browse(TextBox box,string ext){
        var b=new Button{Content="选取"};
        b.Click+=async(_,_)=>{try{var a=await StorageProvider.OpenFilePickerAsync(new FilePickerOpenOptions{Title="选择本地素材",FileTypeFilter=new[]{new FilePickerFileType(ext){Patterns=new[]{"*."+ext}}}});if(a.FirstOrDefault()?.TryGetLocalPath() is {} f)box.Text=f;}catch(Exception e){status.Text=e.Message;}};
        return b;
    }
    Bitmap Pic(string file){
        if(pics.TryGetValue(file,out var a))return a;
        if(new FileInfo(file).Length>48*1024*1024)throw new Exception("预览单图上限为 48 MiB。");
        using(var codec=SkiaSharp.SKCodec.Create(file)){
            if(codec==null||codec.Info.Width*(long)codec.Info.Height>17000000)throw new Exception("请检查图片尺寸。");
        }
        using var s=File.OpenRead(file);
        return pics[file]=Bitmap.DecodeToWidth(s,Math.Min(1280,ReadWidth(file)));
    }
    static int ReadWidth(string file){using var c=SkiaSharp.SKCodec.Create(file);return c.Info.Width;}
    static Canvas Stage()=>new(){Width=800,Height=450,ClipToBounds=true,Background=B("#1B1F2A")};
    static Border Frame(Canvas c)=>new(){Child=new Viewbox{Stretch=Stretch.Uniform,Child=c},CornerRadius=new CornerRadius(5),ClipToBounds=true};
    static void At(Canvas c,Control v,double x,double y){Canvas.SetLeft(v,x);Canvas.SetTop(v,y);c.Children.Add(v);}
    static void Paint(Canvas c,Bitmap src,double x,double y,double w,double h,bool flip=false){
        var im=new Image{Source=src,Width=w,Height=h,Stretch=Stretch.Fill};
        if(flip){im.RenderTransformOrigin=RelativePoint.Center;im.RenderTransform=new ScaleTransform(-1,1);}
        At(c,im,x,y);
    }
    static string Ident(string s){
        if(!System.Text.RegularExpressions.Regex.IsMatch(s,@"\A[A-Za-z][A-Za-z0-9_]{0,46}\z"))throw new Exception("名称需由字母开头，仅用英文、数字和下划线。");
        return s;
    }
    string Package()=>JsonSerializer.Serialize(project.Id);
    static void Source(string dir,string name,string cs,string hints){
        File.WriteAllText(Path.Combine(dir,name+".cs"),cs,new UTF8Encoding(true));
        File.WriteAllText(Path.Combine(dir,"接入说明.txt"),hints+"\n仅导出工程外的制作文件。请在副本中编译并测试，勿将源码与说明打进运行包。",new UTF8Encoding(true));
    }
}
