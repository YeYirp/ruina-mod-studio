"""Local art review. Input directories are read-only. No game or model required."""
from pathlib import Path
from collections import Counter
from statistics import median
from xml.etree import ElementTree as ET
import json, argparse, math, sys
from PIL import Image, ImageDraw, ImageOps

def pct(xs,q):
    k=(len(xs)-1)*q
    return xs[int(k)]*(1-k%1)+xs[math.ceil(k)]*(k%1)
def stats(im):
    # Keep float Y through the thresholds. Compare encoded RGB, not linear luminance.
    rgb=im.convert("RGB").resize((160,121),Image.Resampling.LANCZOS)
    y=sorted(.2126*r+.7152*g+.0722*b for r,g,b in rgb.get_flattened_data())
    return [sum(v<64 for v in y)*100/len(y),sum(v>192 for v in y)*100/len(y),*(pct(y,p) for p in (.1,.5,.9))]
def load(p):
    with Image.open(p) as a:
        if a.width*a.height>32000000: raise ValueError("oversize")
        return a.convert("RGBA")
def regular(p):
    return not p.is_symlink() and not getattr(p,"is_junction",lambda:False)()
def src(folder):
    for p in sorted(folder.glob("*")):
        if p.is_file() and regular(p) and p.suffix.lower() in (".png",".jpg",".jpeg"):yield p
def info(a):
    box=a.getchannel("A").point(lambda x:255 if x>=128 else 0).getbbox()
    return {"size":list(a.size),"bounds":box,"bottom_gap":a.height-box[3] if box else None}
class Study:
    def __init__(self,n):
        self.n=n
        self.rows=[]
        self.errors=[]
        self.tiles=[]
        self.counts=Counter()
    def add(self,name,a,kind,extra=None):
        row=dict(name=name,kind=kind,**info(a))
        if not row["bounds"]:self.errors.append(name+" fully transparent")
        if kind=="card":
            if a.getchannel("A").getextrema()[0]<255:row["alpha_warning"]="Y ignores alpha, inspect composite"
            row["Y"]=stats(a)
        if extra:row.update(extra)
        self.rows.append(row)
        self.counts[kind]+=1
        if self.counts[kind]>self.n:return
        tile=Image.new("RGB",(364,186),"#22212b")
        d=ImageDraw.Draw(tile)
        for j,bg in enumerate(("#37323c","#d4cdc2")):
            x=6+j*179
            d.rectangle((x,5,x+171,149),fill=bg)
            v=ImageOps.contain(a,(160,121) if kind=="card" else (172,144))
            if j==1 and kind=="card":
                grey=ImageOps.grayscale(v);grey.putalpha(v.getchannel("A"));v=grey
            elif j==1 and kind=="pose":
                v=ImageOps.mirror(v)
            tile.paste(v,(x+(172-v.width)//2,5+(144-v.height)//2),v)
        d.text((8,156),"%03d  %s  %s x %s"%(len(self.rows),kind,*a.size),fill="#ffda98")
        if kind=="card":d.text((187,156),"Y  %d / %d / %d"%tuple(row["Y"][2:]),fill="#eeeeee")
        self.tiles.append(tile)
    def folder(self,root):
        base=root/"Resource" if (root/"Resource").is_dir() else root
        def safe(p):
            return p.resolve().is_relative_to(root) and regular(p)
        def images(folder,kind):
            if not safe(folder):return
            for f in src(folder):
                try:self.add(str(f.relative_to(root)),load(f),kind)
                except Exception as e:self.errors.append(f.name+" "+str(e))
        images(base/"CombatPageArtwork","card")
        images(base/"StoryStanding","portrait")
        if base.name in ["CombatPageArtwork","StoryStanding"]:images(base,"card" if base.name=="CombatPageArtwork" else "portrait")
        for skin in sorted((base/"CharacterSkin").glob("*")) if base.name!="ClothCustom" and not (base/"ClothCustom").exists() else [base.parent if base.name=="ClothCustom" else base]:
            if not skin.is_dir() or not safe(skin/"ClothCustom"):continue
            path=skin/"ModInfo.xml"
            meta={}
            try:
                if not safe(path) or path.stat().st_size>1000000:raise ValueError("invalid ModInfo")
                raw=path.read_bytes()
                if b"<!DOCTYPE" in raw.upper():raise ValueError("DTD")
                node=ET.fromstring(raw).find(".//ClothInfo")
                if node is None:raise ValueError("ClothInfo missing")
                meta={e.tag:{k.tag:k.attrib or k.text for k in e} for e in node if e.tag!="Name"}
            except Exception as e:self.errors.append(skin.name+" "+str(e))
            files={f.stem:f for f in src(skin/"ClothCustom")}
            for key in sorted(set(meta)-set(files)):self.errors.append(skin.name+" check motion "+key)
            for key,f in files.items():
                if key.endswith("_front") and key[:-6] in files:continue
                try:
                    a=load(f);extra={"config":meta.get(key,{}),"base":info(a)}
                    front=files.get(key+"_front")
                    if front:
                        b=load(front);extra["front"]=info(b)
                        if a.size!=b.size:self.errors.append(key+" front size mismatch")
                        else:a.alpha_composite(b)
                    self.add(skin.name+"/"+key,a,"pose",extra)
                except Exception as e:self.errors.append(f.name+" "+str(e))
    def bundle(self,p):
        try:import UnityPy
        except ImportError:raise SystemExit("Optional UnityPy required for --bundle. Use PNG folders without it.")
        data=UnityPy.load(str(p))
        for o in data.objects:
            if o.type.name=="Texture2D":
                t=o.read();self.add(t.m_Name,t.image.convert("RGBA"),"card")
    def finish(self,output):
        y=[r["Y"] for r in self.rows if "Y" in r]
        report={"counts":dict(self.counts),"Y_columns":["dark_pct","light_pct","P10","P50","P90"],"median":[round(median(c),1) for c in zip(*y)],"issues":self.errors,"items":self.rows}
        for r in self.rows:
            if "Y" in r:r["Y"]=[round(v,1) for v in r["Y"]]
        if not self.rows:self.errors.append("No readable samples")
        print(json.dumps({k:v for k,v in report.items() if k!="items"},ensure_ascii=False)[:1600])
        if output:
            output.mkdir(exist_ok=False,parents=True)
            (output/"report.json").write_text(json.dumps(report,ensure_ascii=False,indent=2),encoding="utf-8")
            if self.tiles:
                pic=Image.new("RGB",(1092,186*math.ceil(len(self.tiles)/3)),"#17161b")
                for i,t in enumerate(self.tiles):pic.paste(t,(364*(i%3),186*(i//3)))
                pic.save(output/"proof.png")
        return 2 if self.errors else 0
if __name__=="__main__":
    ap=argparse.ArgumentParser(description=__doc__)
    ap.add_argument("roots",nargs="*",type=Path)
    ap.add_argument("--bundle",type=Path,help="original card_art.pres, metrics only")
    ap.add_argument("--out",type=Path,help="new private directory outside input trees")
    ap.add_argument("--tiles",type=int,default=12)
    a=ap.parse_args()
    if not 0<=a.tiles<=60 or not (a.roots or a.bundle):ap.error("choose an input and 0..60 tiles")
    if a.bundle and a.roots:ap.error("measure original and mods separately")
    if a.out and (a.out.exists() or any(a.out.resolve().is_relative_to(x.resolve()) for x in a.roots+([a.bundle.parent] if a.bundle else []))):ap.error("choose a NEW directory outside input")
    s=Study(0 if a.bundle else a.tiles)
    for p in a.roots:
        if not p.is_dir():ap.error("missing input: "+str(p))
        s.folder(p.resolve())
    if a.bundle:s.bundle(a.bundle)
    sys.exit(s.finish(a.out))
