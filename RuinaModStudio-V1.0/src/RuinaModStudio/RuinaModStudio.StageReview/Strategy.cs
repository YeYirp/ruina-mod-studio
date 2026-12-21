using System;
using System.IO;
using System.Linq;
using System.Collections.Generic;
using System.Xml.Linq;
using System.Text;
using System.Reflection;
using Avalonia;
using Avalonia.Controls;
namespace RuinaModStudio.StageReview;

public sealed record Turn(int Cost=1,int Use=1,int Draw=0,int Light=0,int Damage=0,int Mark=0,int Hits=1);
public sealed class Scenario{
    public int Light=4,MaxLight=4,Hand=4,MaxHand=8,Deck=9,HP=100,MaxHP=100,Mark=0,MaxMark=10,Every=3,Limit=1,Threshold=100,Gain=1,Draw=1,Heal=0,Stack=0,Strength=0,Condition=0,StartDraw=1,Recovery=1;
    public string Status="记录";
    public Turn[] Turns={new(),new(2,2),new(2,1,1,0,20),new(1,1,0,1)};
    public IEnumerable<string> Replay(){
        if(Hand>MaxHand||Hand>Deck||Light>MaxLight||Mark>MaxMark||HP>MaxHP||Every<1||Turns.Length<1)throw new Exception("请检查初值、牌组张数和资源上限。");
        int hp=HP,light=Light,hand=Hand,mark=Mark,pile=Deck-Hand,discard=0,total=0,history=0;
        for(int i=1;i<=Turns.Length;i++){
            var t=Turns[i-1];int count=0,newCards=0,lost=0,energy=0,power=0;
            var note=new List<string>();
            void Energy(int n){int before=light;light=Math.Clamp(light+n,0,MaxLight);energy+=light-before;if(n>light-before)note.Add("溢出光芒 "+(n-light+before));}
            void DrawN(int n){
                while(n-->0){
                    if(hand>=MaxHand){lost+=n+1;break;}
                    if(pile==0){pile=discard;discard=0;if(pile>0)note.Add("重洗 "+pile);}
                    if(pile==0){lost+=n+1;break;}
                    hand++;pile--;newCards++;
                }
            }
            void Trigger(int events){
                if(i%Every!=0){note.Add("未到间隔");return;}
                if(events==0){note.Add("无触发事件");return;}
                for(int j=0;j<events;j++){
                    if(hp*100>MaxHP*Threshold){note.Add("体力高于阈值");break;}
                    if(Limit>0&&count>=Limit){note.Add("已到本幕上限");break;}
                    count++;total++;Energy(Gain);DrawN(Draw);power+=Strength;
                    hp=Math.Clamp(hp+Heal,0,MaxHP);mark=Math.Clamp(mark+Stack,0,MaxMark);
                }
            }
            if(i>1){Energy(Recovery);DrawN(StartDraw);}
            if(Condition==0)Trigger(1);
            bool ok=t.Cost<=light&&t.Use<=hand&&t.Use>0;
            if(ok){
                hand-=t.Use;light-=t.Cost;
                if(Condition==1)Trigger(t.Use);
                if(Condition==2)Trigger(t.Hits);
                DrawN(t.Draw);Energy(t.Light);mark=Math.Clamp(mark+t.Mark,0,MaxMark);discard+=t.Use;
            }else note.Add(t.Use==0?"待机":t.Cost>light?"光芒不足，跳过整组":"手牌不足，跳过整组");
            hp=Math.Max(0,hp-t.Damage);
            if(hp>0&&Condition==3)Trigger(1);
            if(lost>0)note.Add("未抽到 "+lost);
            history+=newCards;
            yield return $"第 {i} 幕    {(ok?$"用 {t.Use} 张 / 耗 {t.Cost} 光":"未出牌")}    ·    触发 {count} 次，累计 {total}\n体力 {hp}/{MaxHP}    光芒 {light}/{MaxLight}（回 {energy}）    手牌 {hand}/{MaxHand}\n抽 {newCards}（共 {history}）    牌库 {pile}    弃牌 {discard}    {Status} {mark}/{MaxMark}    本幕力量 {power:+0;-0;0}\n"+(note.Count==0?"按条件完成":string.Join("  ·  ",note));
            if(hp==0)yield break;
        }
    }
}
public record Priority(int Card,int From,int To,int Wave,int HP,int MinLight,int Add,int Aim){
    public bool Match(int i,int w,int h,int l)=>i>=From&&(To==0||i<=To)&&(Wave==0||w==Wave)&&h<=HP&&l>=MinLight;
    public string Test(string id)=>$"{id}.id=={Card} && round>={From} && {(To==0?"true":"round<="+To)} && {(Wave==0?"true":"wave=="+Wave)} && owner.hp*100f<=owner.MaxHp*{HP}f && owner.PlayPoint>={MinLight}";
}
public sealed class Strategy {
    public string Name="RMSChoice";
    public Priority[] Rules=Array.Empty<Priority>();
    public int Round=1,Wave=1,HP=100,Light=4;
    public string Code(string package){
        var add=new StringBuilder();var aim=new StringBuilder();
        foreach(var r in Rules){
            add.AppendLine("        if ("+r.Test("id")+") score += ("+r.Add+");");
            if(r.Aim>0)aim.AppendLine("        if (mode==0 && "+r.Test("id")+") mode="+r.Aim+";");
        }
        return $$"""
using System;
public sealed class PassiveAbility_{{Name}} : PassiveAbilityBase {
    public override int GetPriorityAdder(BattleDiceCardModel card,int slot) {
        if (card==null || owner==null) return 0;
        var id=card.GetID();
        if(id.packageId!={{package}}) return 0;
        int round=Singleton<StageController>.Instance.RoundTurn, wave=Singleton<StageController>.Instance.CurrentWave, score=0;
{{add}}
        return score;
    }
    public override BattleUnitModel ChangeAttackTarget(BattleDiceCardModel card,int slot) {
        if (card==null || owner==null) return null;
        var id=card.GetID();
        if(id.packageId!={{package}}) return null;
        int round=Singleton<StageController>.Instance.RoundTurn, wave=Singleton<StageController>.Instance.CurrentWave, mode=0;
{{aim}}
        if(mode==0 || card.IsTargetableSelf() || card.IsTargetableAllUnit()) return null;
        BattleUnitModel best=null;
        foreach(var other in BattleObjectManager.instance.GetAliveList_opponent(owner.faction)) {
            if(other==null || !other.IsTargetable(owner)) continue;
            bool valid=false;
            for(int i=0;i<other.speedDiceCount;i++) {
                if(BattleUnitModel.IsTargetableUnit(card,owner,other,i)){valid=true;break;}
            }
            if(valid && (best==null || (mode==1 && other.hp<best.hp) || (mode==2 && other.hp>best.hp)
                || (mode==3 && other.PlayPoint>best.PlayPoint))) best=other;
        }
        return best;
    }
}
""";
    }
}
public sealed partial class Forge {
    static string CardName(XElement c)=>c.Attribute("ID")?.Value+"  "+c.Element("Name")?.Value;
    static int Int(string? s,int d=0)=>int.TryParse(s,out int x)?x:d;
    static int Id(XElement c)=>Int(c.Attribute("ID")?.Value);
    void Rounds(){
        var s=Load<Scenario>();
        var start=Row();var effect=Row();
        TextBox NumBox(WrapPanel g,string text,int n){var v=Txt(n.ToString(),73);Put(g,Box(text,v));return v;}
        var l=NumBox(start,"起始光芒",s.Light);var ml=NumBox(start,"光芒上限",s.MaxLight);
        var h=NumBox(start,"起始手牌",s.Hand);var mh=NumBox(start,"手牌上限",s.MaxHand);var deck=NumBox(start,"牌组总数",s.Deck);
        var hp=NumBox(start,"当前体力",s.HP);var maxhp=NumBox(start,"最大体力",s.MaxHP);
        var recovery=NumBox(start,"每幕回光",s.Recovery);var draw=NumBox(start,"每幕抽牌",s.StartDraw);
        var state=Txt(s.Status,95);Put(start,Box("状态名",state));var mark=NumBox(start,"初始层数",s.Mark);var cap=NumBox(start,"层数上限",s.MaxMark);
        var when=Combo(new[]{"幕开始","使用书页","命中","幕结束"},s.Condition,126);Put(effect,Box("时机",when));
        var period=NumBox(effect,"每几幕",s.Every);var th=NumBox(effect,"体力≤%",s.Threshold);var limit=NumBox(effect,"每幕限次",s.Limit);
        var eg=NumBox(effect,"回光",s.Gain);var ed=NumBox(effect,"抽牌",s.Draw);var eh=NumBox(effect,"恢复体力",s.Heal);var em=NumBox(effect,"状态±",s.Stack);var es=NumBox(effect,"力量±",s.Strength);
        var ruleBox=Column();
        if(Get<System.Collections.IEnumerable>(owner,"_rules") is {} items){
            var rules=items.Cast<object>().ToArray();
            object? Prop(object r,string k)=>r.GetType().GetProperty(k)?.GetValue(r);
            if(rules.Length>0){
                var select=Combo(rules.Select(r=>Prop(r,"Script")?.ToString()??"规则").ToArray(),0,194);
                Put(ruleBox,Row(select,Btn("载入数值",()=>{
                    var r=rules[select.SelectedIndex];
                    foreach(var (box,key) in new[]{(eg,"Light"),(ed,"Draw"),(eh,"Heal"),(es,"Strength"),(th,"HpBelow"),(limit,"Limit")}){
                        var n=Int(Prop(r,key)?.ToString());box.Text=(box==th&&n<=0?100:n).ToString();
                    }
                    status.Text="已取基础数值，请核对时机、条件与上限。流程、概率、目标和自定义代码需手工建模。";
                })));
            }
        }
        var list=Column();var output=Column();var rows=new List<Func<Turn>>();
        void Add(Turn t){
            if(rows.Count>=60)throw new Exception("场景最多 60 幕。");
            var g=Row();var cost=NumBox(g,"总费用",t.Cost);var use=NumBox(g,"用牌数",t.Use);var hits=NumBox(g,"命中数",t.Hits);
            var dr=NumBox(g,"额外抽",t.Draw);var gain=NumBox(g,"额外回光",t.Light);var dm=NumBox(g,"受伤",t.Damage);var st=NumBox(g,"状态±",t.Mark);
            Func<Turn> read=()=>new(Num(cost),Num(use,0,99),Num(dr,0,99),Num(gain),Num(dm),Num(st,-999,999),Num(hits,0,99));rows.Add(read);
            var title=Label("第 "+rows.Count+" 幕",16,"#FFD499");
            var card=Card(title,g);
            Put((StackPanel)card.Child!,Row(Btn("复制到末尾",()=>Add(read())),Btn("删除此幕",()=>{
                rows.Remove(read);list.Children.Remove(card);
                for(int i=0;i<rows.Count;i++)((TextBlock)((StackPanel)((Border)list.Children[i]).Child!).Children[0]).Text="第 "+(i+1)+" 幕";
            })));
            Put(list,card);
        }
        foreach(var a in s.Turns)Add(a);
        void Read(){
            s.Light=Num(l);s.MaxLight=Num(ml,1);s.Hand=Num(h);s.MaxHand=Num(mh,1);s.Deck=Num(deck,1);s.HP=Num(hp,1);s.MaxHP=Num(maxhp,1);
            s.Mark=Num(mark);s.MaxMark=Num(cap,1);s.Status=Value(state);s.Every=Num(period,1);s.Threshold=Num(th,0,100);s.Limit=Num(limit);s.Condition=when.SelectedIndex;
            s.StartDraw=Num(draw,0,99);s.Recovery=Num(recovery);s.Gain=Num(eg);s.Draw=Num(ed,0,99);s.Heal=Num(eh);s.Stack=Num(em,-999,999);s.Strength=Num(es,-999,999);
            s.Turns=rows.Select(x=>x()).ToArray();
        }
        void Run(){Read();output.Children.Clear();foreach(var a in s.Replay())Put(output,Card(Label(a)));status.Text="已重算。资源不足会跳过本幕整组出牌，受伤照常结算。";}
        save=()=>{Read();s.Replay().First();Save(s);};
        Put(left,Card(Label("初始资源",17,"#FFD499"),start),Card(Label("每次触发的效果",17,"#FFD499"),ruleBox,effect,Label("限次为 0 时不限。以第 1 幕为起点，每 3 幕表示第 3、6、9 幕。",13)),list);
        Put(right,Card(Row(Btn("重算全部",Run,"Recompute"),Btn("增加一幕",()=>Add(new Turn())),Btn("导出日志",()=>{Run();Export(d=>File.WriteAllLines(Path.Combine(d,"逐幕日志.txt"),s.Replay()));})),Label("这是可编辑的资源推演。首幕不自动回光和抽牌。以后先回光抽牌，再判幕开始、整组用牌、命中、额外收益、弃牌、受伤与幕末。力量按当幕累计。不会执行 DLL 或模拟对方拼点。",13)),output);
        Run();
    }
    static readonly string[] Targets={"游戏默认","体力最低","体力最高","光芒最多"};
    void Brain(){
        var s=Load<Strategy>();var name=Txt(s.Name,160);
        var cards=Cards().Where(c=>Id(c)>0).ToArray();
        var group=Column();var rules=new List<Func<Priority>>();
        var round=Txt(s.Round.ToString(),75);var wave=Txt(s.Wave.ToString(),75);var hp=Txt(s.HP.ToString(),75);var light=Txt(s.Light.ToString(),75);
        void Add(Priority r){
            if(rules.Count>=64)throw new Exception("最多 64 条规则。");
            var id=Txt(r.Card.ToString(),90);
            var choose=Combo(cards.Select(CardName).ToArray(),Array.FindIndex(cards,c=>Id(c)==r.Card),175);
            choose.SelectionChanged+=(_,_)=>{if(choose.SelectedIndex>=0)id.Text=Id(cards[choose.SelectedIndex]).ToString();};
            var start=Txt(r.From.ToString(),74);var end=Txt(r.To.ToString(),74);var stage=Txt(r.Wave.ToString(),74);var percent=Txt(r.HP.ToString(),74);var need=Txt(r.MinLight.ToString(),74);
            var score=Txt(r.Add.ToString(),74);var target=Combo(Targets,r.Aim,126);
            Func<Priority> read=()=>{
                var rule=new Priority(Num(id,1,int.MaxValue),Num(start,1),Num(end),Num(stage),Num(percent,0,100),Num(need),Num(score,-999,999),target.SelectedIndex);
                if(rule.To>0&&rule.To<rule.From)throw new Exception("结束幕不能早于开始幕。");
                return rule;
            };
            rules.Add(read);
            var card=Card(Row(Box("选取本包书页",choose),Box("书页 ID",id),Box("加分 ±",score)),Row(Box("从第几幕",start),Box("到第几幕",end),Box("波次",stage),Box("体力≤%",percent),Box("光芒≥",need)),Row(Box("目标偏好",target)));
            Put((WrapPanel)((StackPanel)card.Child!).Children[2],Btn("移除",()=>{rules.Remove(read);group.Children.Remove(card);}));
            Put(group,card);
        }
        Priority First()=>new(cards.Length>0?Id(cards[0]):1,1,0,0,100,0,10,0);
        if(s.Rules.Length==0)Add(First());else foreach(var r in s.Rules)Add(r);
        var output=Column();
        void Read(){
            s.Name=Ident(Value(name));s.Round=Num(round,1);s.Wave=Num(wave,0);s.HP=Num(hp,0,100);s.Light=Num(light);s.Rules=rules.Select(x=>x()).ToArray();
            if(s.Rules.Length==0)throw new Exception("请先添加一条规则。");
        }
        void Preview(){
            Read();output.Children.Clear();
            var lines=new List<(int total,string label)>();
            foreach(var i in cards.Select(Id).Concat(s.Rules.Select(r=>r.Card)).Distinct()){
                var c=cards.SingleOrDefault(x=>Id(x)==i);
                int cost=Int(c?.Element("Spec")?.Attribute("Cost")?.Value),baseScore=Int(c?.Element("Priority")?.Value);
                var active=s.Rules.Where(r=>r.Card==i&&r.Match(s.Round,s.Wave,s.HP,s.Light)).ToArray();
                int bonus=active.Sum(r=>r.Add);
                var aim=active.Select(r=>r.Aim).FirstOrDefault(n=>n!=0);
                var text=(c==null?i+"  本包未找到":CardName(c)+"    "+cost+" 费")+(cost>s.Light?"    光芒不足":"");
                lines.Add((baseScore+bonus,text+$"\n基础 {baseScore}   加分 {bonus:+0;-0;0}   合计 {baseScore+bonus}   ·   命中 {active.Length} 条   ·   {Targets[aim]}"));
            }
            foreach(var row in lines.OrderByDescending(x=>x.total))Put(output,Card(Label(row.label)));
        }
        save=()=>{Read();Save(s);};
        Put(left,Card(Label("优先级与选人",17,"#FFD499"),Row(Box("被动脚本名",name),Btn("添加规则",()=>Add(First()))),Label("到第几幕填 0 表示不限。波次填 0 表示任意，游戏内取 CurrentWave。多条命中累加分值，第一个非默认目标生效。",13)),group);
        Put(right,Card(Row(Box("模拟幕",round),Box("波次",wave),Box("体力 %",hp),Box("光芒",light)),Row(Btn("预览顺位",Preview,"Rank"),Btn("导出被动",()=>{
            Preview();
            if(s.Rules.Any(r=>!cards.Any(c=>Id(c)==r.Card)))throw new Exception("请先建立所选书页，再导出。");
            Export(d=>Source(d,"PassiveAbility_"+s.Name,s.Code(Package()),"在本包新建敌方被动，Script 填 "+s.Name+"，挂到目标敌方核心。用游戏程序集编译生成的 .cs。与其他同名类冲突时请先改名。游戏依手牌、费用、目标限制和其他 AI 再次选牌。"));
        },"SaveAI")),Label("只计算本包基础优先级与规则加分。手牌、零费修正、其他被动和目标合法性会影响实战。",13)),output);
        Preview();
    }
}
