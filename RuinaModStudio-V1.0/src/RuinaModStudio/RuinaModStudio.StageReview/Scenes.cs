using System;
using System.IO;
using System.Linq;
using System.Collections.Generic;
using System.Text;
using System.Xml.Linq;
using System.Text.Json;
using Avalonia;
using Avalonia.Controls;
using Avalonia.Media;
using Avalonia.Controls.Shapes;
using Path=System.IO.Path;
namespace RuinaModStudio.StageReview;
public sealed record Beat(int Dice=1,int Pose=4,int Move=1,double Distance=1,double Delay=.25,double Speed=1,int Hit=2,int Other=3,int X=475,int Y=230,string Sound="",int Fx=1);
public sealed class ActionPlan{
    public string Name="RMSStrike",Left="",Right="";
    public Beat[] Items={new(1,7,1,.6,.25,1,0,1),new(1,4,0,0,.22,1,2,3),new(1,0,2,.5,.24,1,0,3)};
    public static readonly string[] Poses={"Default","Guard","Evade","Damaged","Slash","Penetrate","Hit","Move","Fire","Aim","Special","S1","S2","S3","S4","S5"};
    public static readonly string[] Moves={"Stop","MoveForward","MoveBack","MoveOpponent","MoveOpponent_Near","Knockback"};
    public static readonly string[] Times={"NONE","PRE","POST"};
    public string Code(){
        var sb=new StringBuilder("using System.Collections.Generic;\n");
        foreach(var dice in Items.GroupBy(b=>b.Dice)){
            if(dice.Count(b=>b.Hit!=0)!=1)throw new Exception($"第 {dice.Key} 骰需要恰好一个命中时机。");
            sb.AppendLine("public sealed class BehaviourAction_"+Name+"_D"+dice.Key+" : BehaviourActionBase {");
            sb.AppendLine(" public override List<RencounterManager.MovingAction> GetMovingAction(ref RencounterManager.ActionAfterBehaviour self,ref RencounterManager.ActionAfterBehaviour other) {");
            sb.AppendLine("  if(self.result!=Result.Win) return base.GetMovingAction(ref self,ref other);\n  var seq=new List<RencounterManager.MovingAction>();\n  other.infoList=new List<RencounterManager.MovingAction>();");
            int i=0;
            foreach(var b in dice){
                string Params(double distance)=>FormattableString.Invariant($"{distance:0.###}f,true,{b.Delay:0.###}f,{b.Speed:0.###}f");
                sb.AppendLine($"  var a{i}=new RencounterManager.MovingAction(ActionDetail.{Poses[b.Pose]},CharMoveState.{Moves[b.Move]},{Params(b.Distance)});");
                sb.AppendLine($"  var o{i}=new RencounterManager.MovingAction(ActionDetail.{Poses[b.Other]},CharMoveState.Stop,{Params(0)});");
                if(b.Hit!=0){
                    sb.AppendLine($"  a{i}.SetEffectTiming(EffectTiming.{Times[b.Hit]},EffectTiming.{Times[b.Hit]},EffectTiming.NONE);");
                    sb.AppendLine($"  o{i}.SetEffectTiming(EffectTiming.NONE,EffectTiming.NONE,EffectTiming.{Times[b.Hit]});");
                }
                sb.AppendLine($"  seq.Add(a{i}); other.infoList.Add(o{i});");i++;
            }
            sb.AppendLine("  return seq;\n }\n}");
        }
        return sb.ToString();
    }
}
public sealed class MapPlan{
    public string Name="RMSHall";
    public string[] Files=Enumerable.Repeat("",9).ToArray();
    public double[] Offsets={.5,.5,.5,.3773148,.5,.2777778};
    public static readonly string[] Layers={"Background","Floor","FloorUnder","Scratch1","Scratch2","Scratch3"};
    public string Code(string pkg){
        var bg=Files.Skip(6).Any(f=>f!="");
        string custom=bg?"protected override string[] CustomBGMs { get { return new string[]{"+string.Join(",",Enumerable.Range(1,3).Select(i=>"\""+Name+"_"+i+".wav\""))+"}; } }":"";
        return $$"""
using CustomMapUtility;
public sealed class RMSMap_{{Name}} : CustomMapManager {
    {{custom}}
}
public sealed class PassiveAbility_{{Name}}_Stage : PassiveAbilityBase {
    public override void OnWaveStart() {
        base.OnWaveStart();
        var handler=CustomMapHandler.GetCMU({{pkg}});
        handler.InitCustomMap<RMSMap_{{Name}}>("{{Name}}",false,true,{{string.Join(",",Offsets.Select(x=>x.ToString("0.#######",System.Globalization.CultureInfo.InvariantCulture)+"f"))}});
        handler.StartActAsCustomMap<RMSMap_{{Name}}>("{{Name}}");
    }
}
""";
    }
}
public sealed partial class Forge {
    string[] Skins(){
        var p=Path.Combine(project.RootPath,"Resource","CharacterSkin");
        if(!Directory.Exists(p)||File.GetAttributes(p).HasFlag(FileAttributes.ReparsePoint))return Array.Empty<string>();
        return Directory.GetDirectories(p).Select(x=>Path.GetFileName(x)!).Where(x=>Tools.Local(project.RootPath,"Resource/CharacterSkin/"+x+"/ClothCustom/Default.png")!=null).ToArray();
    }
    void Actor(Canvas c,string skin,int pose,double x,bool mirror){
        string key=ActionPlan.Poses[pose];
        string? FileFor(string k)=>Tools.Local(project.RootPath,"Resource/CharacterSkin/"+skin+"/ClothCustom/"+k+".png");
        string? path=FileFor(key);
        if(path==null){
            At(c,new Ellipse{Width=86,Height=86,Fill=B(mirror?"#C58957":"#6597AC")},x-43,194);
            At(c,new Border{Width=90,Height=88,CornerRadius=new CornerRadius(22),Background=B("#101726")},x-45,270);
            At(c,Label("缺图  "+key,18),x-58,366);return;
        }
        var pic=Pic(path);double h=394,w=394*pic.PixelSize.Width/(double)pic.PixelSize.Height;
        Paint(c,pic,x-w/2,93,w,h,mirror);
        if(FileFor(key+"_front") is {} front)Paint(c,Pic(front),x-w/2,93,w,h,mirror);
    }
    void Motion(){
        var p=Load<ActionPlan>();var skins=Skins();
        var actor=Combo(skins,Array.IndexOf(skins,p.Left),145);var rival=Combo(skins,Array.IndexOf(skins,p.Right),145);
        var name=Txt(p.Name,142);var rows=new List<Func<Beat>>();var stack=Column();
        var canvas=Stage();var info=Label("");var scrub=new Slider{Minimum=0,Maximum=1000,Value=0};var slow=Combo(new[]{"正常速度","半速","四分之一"},0,118);
        var dice=Combo(new[]{"全部骰子"},0,120);var cards=Cards();var source=Combo(cards.Select(CardName).ToArray(),0,184);
        var active=p.Items;int last=-1;double length=.1;
        void Show(){
            if(active.Length==0)return;
            double t=length*scrub.Value/1000,x=228;int idx=0;
            for(;idx<active.Length;idx++){
                var b=active[idx];
                var dx=b.Move switch{1=>105*b.Distance,2 or 5=>-105*b.Distance,3 or 4=>430-x,_=>0};
                bool here=t<=b.Delay||idx==active.Length-1;
                double ratio=Math.Clamp(t/b.Delay,0,1);
                x=Math.Clamp(x+dx*(here?ratio:1),100,510);
                if(!here){t-=b.Delay;continue;}
                canvas.Children.Clear();
                At(canvas,new Border{Width=800,Height=2,Background=B("#85745F")},0,357);
                Actor(canvas,Pick(rival),b.Other,568,false);Actor(canvas,Pick(actor),b.Pose,x,true);
                bool contact=b.Hit==1&&ratio<.48||b.Hit==2&&ratio>.52;
                if(contact&&b.Fx!=0){
                    for(int j=0;j<10;j++){
                        double a=j*.6283,r=(j%2==0?66:38);
                        At(canvas,new Line{StartPoint=new Point(0,0),EndPoint=new Point(Math.Cos(a)*r,Math.Sin(a)*r),Stroke=B(b.Fx==1?"#FFE1A0":"#8EE2FF"),StrokeThickness=j%2==0?6:3},b.X,b.Y);
                    }
                }else if(b.Hit!=0)At(canvas,new Ellipse{Width=14,Height=14,Stroke=B("#FFD389"),StrokeThickness=2},b.X-7,b.Y-7);
                if(playing&&idx!=last&&b.Sound!="")Listen(b.Sound);
                last=idx;
                info.Text=$"第 {b.Dice} 骰   ·   {idx+1}/{active.Length}   {ActionPlan.Poses[b.Pose]}   →   {ActionPlan.Poses[b.Other]}\n{N(length*scrub.Value/1000)} / {N(length)} 秒    {ActionPlan.Times[b.Hit]}    命中点 ({b.X}, {b.Y})";
                break;
            }
        }
        void Add(Beat b){
            if(rows.Count>=48)throw new Exception("最多 48 段动作。");
            var d=Txt(b.Dice.ToString(),56);var a=Combo(ActionPlan.Poses,b.Pose,126);var o=Combo(ActionPlan.Poses,b.Other,126);
            var move=Combo(new[]{"原地","向前","后退","移向对手","接近对手","击退自身"},b.Move,120);
            var dist=Txt(N(b.Distance),66);var time=Txt(N(b.Delay),64);var speed=Txt(N(b.Speed),66);
            var hit=Combo(new[]{"无","开始","结束"},b.Hit,84);var x=Txt(b.X.ToString(),62);var y=Txt(b.Y.ToString(),62);
            var sound=Txt(b.Sound,177);var fx=Combo(new[]{"无光效","火花","冷光"},b.Fx,98);
            Func<Beat> read=()=>new(Num(d,1,20),a.SelectedIndex,move.SelectedIndex,Decimal(dist,0,8),Decimal(time,.03,10),Decimal(speed,.01,100),hit.SelectedIndex,o.SelectedIndex,Num(x,0,800),Num(y,0,450),Value(sound),fx.SelectedIndex);
            rows.Add(read);
            var panel=Card(Row(Box("骰序",d),Box("我方动作",a),Box("对方动作",o)),Row(Box("我方移动",move),Box("距离比",dist),Box("秒",time),Box("速度",speed)),Row(Box("命中",hit),Box("预览 X",x),Box("预览 Y",y),Box("预览特效",fx)),Row(Box("预览 WAV",sound),Browse(sound,"wav"),Btn("试听",()=>Listen(Value(sound)))));
            void Shift(int by){
                int i=rows.IndexOf(read),j=i+by;
                if(j<0||j>=rows.Count)return;
                rows.RemoveAt(i);rows.Insert(j,read);stack.Children.Remove(panel);stack.Children.Insert(j,panel);
            }
            Put((StackPanel)panel.Child!,Row(Btn("上移",()=>Shift(-1)),Btn("下移",()=>Shift(1)),Btn("复制",()=>Add(read())),Btn("删除",()=>{stack.Children.Remove(panel);rows.Remove(read);})));
            Put(stack,panel);
        }
        foreach(var item in p.Items)Add(item);
        bool binding=false;
        void Read(){
            if(rows.Count==0)throw new Exception("请增加一段动作。");
            p.Items=rows.Select(x=>x()).OrderBy(b=>b.Dice).ToArray();
            p.Name=Ident(Value(name));p.Left=Pick(actor);p.Right=Pick(rival);
        }
        void Refresh(){
            Stop();Read();binding=true;
            var ns=p.Items.Select(x=>x.Dice).Distinct().ToArray();
            string prev=Pick(dice);
            var all=new[]{"全部骰子"}.Concat(ns.Select(x=>"第 "+x+" 骰")).ToArray();
            dice.ItemsSource=all;dice.SelectedIndex=Math.Max(0,Array.IndexOf(all,prev));binding=false;
            active=p.Items.Where(x=>dice.SelectedIndex==0||x.Dice==ns[dice.SelectedIndex-1]).ToArray();
            length=active.Sum(x=>x.Delay);last=-1;scrub.Value=0;Show();
        }
        tick=()=>{scrub.Value=Math.Min(1000,scrub.Value+33/length/Math.Pow(2,slow.SelectedIndex));if(scrub.Value>=1000){timer.Stop();playing=false;}};
        dice.SelectionChanged+=(_,_)=>{if(!binding)Safe(Refresh);};scrub.ValueChanged+=(_,_)=>Safe(Show);
        actor.SelectionChanged+=(_,_)=>Safe(Show);rival.SelectionChanged+=(_,_)=>Safe(Show);
        void Import(){
            if(source.SelectedIndex<0)throw new Exception("请先创建战斗书页。");
            var list=cards[source.SelectedIndex].Descendants("Behaviour").Take(20).ToArray();
            if(list.Length==0)throw new Exception("书页没有骰子。");
            rows.Clear();stack.Children.Clear();
            for(int i=0;i<list.Length;i++){int k=Array.IndexOf(ActionPlan.Poses,(string?)list[i].Attribute("Detail"));Add(new Beat(i+1,k<0?4:k));}
            Refresh();
        }
        save=()=>{Read();Save(p);};
        Put(left,Card(Row(Box("脚本前缀",name),Btn("添加动作",()=>Add(new Beat()))),Row(source,Btn("按书页重建序列",Import)),Label("重建会替换左侧草稿。同一骰子按上下顺序执行。每骰只设一次命中。",13)),stack);
        Put(right,Card(Row(Box("我方外观",actor),Box("对方外观",rival)),Frame(canvas),scrub,info,Row(dice,slow),Row(Btn("刷新",Refresh,"MotionRefresh"),Btn("从头播放",()=>{Refresh();playing=true;last=-1;Show();timer.Start();},"MotionPlay"),Btn("暂停 / 继续",()=>{if(playing)Stop();else{playing=true;timer.Start();}}),Btn("导出动作",()=>{
            Refresh();var code=p.Code();
            Export(dir=>Source(dir,p.Name,code,"为每个骰子填写对应的 ActionScript，按本包编译。仅拼点胜利使用自定义动作。\n"+string.Join("\n",p.Items.Select(x=>x.Dice).Distinct().Select(i=>$"第 {i} 骰   {p.Name}_D{i}"))+"\n命中坐标、光效和 WAV 仅作预览。"));
        },"SaveMotion")),Label("按统一脚线近似显示整身外观。时间轴用延时估算，实际位移、速度、换头和特效由游戏决定。命中时机与双方姿势会导出，坐标、示意光效、WAV 只用于预览。",13)));
        Refresh();
    }
    void Map(){
        var p=Load<MapPlan>();var name=Txt(p.Name,172);
        string[] titles={"背景","地面","附层","破损一","破损二","破损三","情感一","情感二","情感三"};
        var files=p.Files.Select(f=>Txt(f,214)).ToArray();
        var offsets=p.Offsets.Select(n=>Txt(n.ToString("0.#######",System.Globalization.CultureInfo.InvariantCulture),95)).ToArray();
        var canvas=Stage();var scratch=Combo(new[]{"无破损","破损一","破损二","破损三"},0,122);
        var guides=new CheckBox{Content="站位参考",IsChecked=true};
        var visible=Enumerable.Range(0,3).Select(j=>new CheckBox{Content="显示",IsChecked=true}).ToArray();
        var info=Label("");
        void Read(){
            p.Name=Ident(Value(name));p.Files=files.Select(Value).ToArray();
            p.Offsets=offsets.Select(x=>Decimal(x,0,1)).ToArray();
        }
        void Preview(){
            Read();canvas.Children.Clear();DisposeImages();
            var notes=new List<string>();
            foreach(int i in new[]{0,2,1,2+scratch.SelectedIndex}.Distinct()){
                
                if(i<3&&visible[i].IsChecked!=true||p.Files[i]=="")continue;
                var im=Pic(p.Files[i]);int k=i>=3?1:i;
                var w=i>=3?215:800;double h=w*im.PixelSize.Height/(double)im.PixelSize.Width;
                Paint(canvas,im,(i>=3?400-w/2:400-w*p.Offsets[k*2]),(i>=3?307-h/2:225-h*(1-p.Offsets[k*2+1])),w,h);
                notes.Add(titles[i]+" "+ReadWidth(p.Files[i])+" px");
            }
            if(guides.IsChecked==true){
                At(canvas,new Border{Width=800,Height=2,Background=B("#CDB789")},0,307);
                foreach(int x in new[]{208,592}){At(canvas,new Ellipse{Width=36,Height=36,Fill=B("#A5EFDBAF")},x-18,214);At(canvas,new Border{Width=38,Height=52,Background=B("#A5EFDBAF")},x-19,253);}
            }
            info.Text=notes.Count==0?"请在左侧选取 PNG 素材。":string.Join("   ·   ",notes);
        }
        void Write(){
            Preview();
            if(p.Files[0]==""||p.Files[1]=="")throw new Exception("背景和地面都需要 PNG。");
            if(p.Files.Skip(6).Count(x=>x.Length>0) is 1 or 2)throw new Exception("请指定三档音乐，也可全部留空。");
            for(int i=0;i<files.Length;i++)if(p.Files[i]!=""){
                var fi=new FileInfo(p.Files[i]);if(!fi.Exists||fi.Length==0||fi.Length>134217728)throw new Exception("素材不存在或超过 128 MiB。");
                using var f=fi.OpenRead();var head=new byte[12];f.ReadExactly(head);
                if(i<6?fi.Extension.ToLowerInvariant()!=".png"||!head.Take(8).SequenceEqual(new byte[]{137,80,78,71,13,10,26,10}):fi.Extension.ToLowerInvariant()!=".wav"||Encoding.ASCII.GetString(head,0,4)!="RIFF"||Encoding.ASCII.GetString(head,8,4)!="WAVE")throw new Exception(titles[i]+" 格式不正确。");
            }
            Export(dir=>{
                var map=Directory.CreateDirectory(Path.Combine(dir,"Resource","Stage",p.Name)).FullName;
                for(int i=0;i<files.Length;i++)if(p.Files[i]!=""){
                    string to=i<6?Path.Combine(map,MapPlan.Layers[i]+".png"):Path.Combine(Directory.CreateDirectory(Path.Combine(dir,"Resource","CustomAudio")).FullName,p.Name+"_"+(i-5)+".wav");
                    File.Copy(p.Files[i],to);
                }
                File.WriteAllText(Path.Combine(dir,"Map.json"),JsonSerializer.Serialize(new{p.Name,p.Offsets,Layers=MapPlan.Layers.Where((k,i)=>p.Files[i]!="").ToArray(),Music=p.Files[6]!=""},Json));
                Source(dir,p.Name,p.Code(Package()),"在制作副本中合并 Resource，先检查重名。编译时引用游戏程序集和 CustomMapUtility.dll，运行时需要兼容的 CustomMapUtility 及其资源依赖。新建脚本名为 "+p.Name+"_Stage 的被动，仅给本波一名敌方核心挂载，用于开幕切换。Map.json 仅供核对。");
            });
        }
        save=()=>{Read();Save(p);};
        Put(left,Card(Label("地图与素材",17,"#FFD499"),Box("唯一目录名",name)));
        for(int i=0;i<files.Length;i++){
            var box=files[i];int k=i;
            var g=Column(Row(Label(titles[k]),box,Browse(box,i<6?"png":"wav")));
            if(i<3)Put(g,Row(Box("锚点 X",offsets[2*i]),Box("锚点 Y",offsets[2*i+1]),visible[i]));
            if(i>=6)Put(g,Row(Btn("试听",()=>Listen(Value(box))),Btn("停止",Stop)));
            Put(left,Card(g));
        }
        Put(right,Card(Row(scratch,guides),Frame(canvas),info,Row(Btn("更新画面",Preview,"MapRefresh"),Btn("导出地图与接入代码",Write,"SaveMap")),Label("坐标范围 0 至 1，按左下角为原点估算。破损贴花固定在中心供对位。游戏镜头、景深与实际破损位置需实机核对。"),Label("需要 CustomMapUtility。背景和地面必选，附层与破损可选。音乐请使用三份本地 WAV 或全部留空。导出不安装运行库。",13)));
        scratch.SelectionChanged+=(_,_)=>Safe(Preview);guides.IsCheckedChanged+=(_,_)=>Safe(Preview);foreach(var check in visible)check.IsCheckedChanged+=(_,_)=>Safe(Preview);Preview();
    }
}
