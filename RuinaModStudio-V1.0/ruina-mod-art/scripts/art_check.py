"""Read a Ruina MOD art tree. The optional proof is created outside the project."""
import argparse
from pathlib import Path
import sys
import xml.etree.ElementTree as ET
try:
    from PIL import Image, ImageDraw, ImageOps
except ImportError:
    raise SystemExit("需要 Pillow。请选用已安装 Pillow 的 Python 环境。")

POSES = "Default Guard Evade Damaged Slash Penetrate Hit Move".split()
EXPECTED = {"StoryStanding": (535, 1024), "CharacterSkin": (512, 512),
            "CombatPageArtwork": (410, 310), "StoryBgSprite": (1920, 1080)}
EXT = {".png", ".jpg", ".jpeg"}


def check_stage(project, note, strict):
    """Follow the base game's local dialogue lookup and persistent stage state."""
    data = project / "Data"
    def read(p):
        if not p.resolve().is_relative_to(project) or not p.is_file():
            if strict:
                note(f"固定预设缺少本地文件 {p.name}")
            return ET.Element("missing")
        try:
            return ET.parse(p).getroot()
        except (ET.ParseError, OSError) as exc:
            note(str(exc))
            return ET.Element("missing")
    fxdir = data / "StoryEffect"
    if fxdir.resolve().is_relative_to(project) and fxdir.is_dir():
        for path in sorted(fxdir.glob("*.xml")):
            if not path.resolve().is_relative_to(project):
                continue
            text_path = data / "StoryText" / ("cn_" + path.name)
            if not strict and not text_path.is_file():
                continue
            lines = list(read(text_path).iter("Dialog"))
            fx = list(read(path).iter("Dialogue"))
            ids = [e.get("ID") for e in lines]
            cues = {e.get("ID"): e for e in fx}
            if len(set(ids)) != len(lines) or len(cues) != len(fx) or set(ids) != set(cues):
                note(f"{path.name} 的对白与演出 ID 有重复或缺项，请核对场景", strict)
            cast = {}
            for line in lines:
                i = line.get("ID")
                if i not in cues:
                    continue
                cue = cues[i]
                label = f"{path.name} #{i}"
                names = set()
                for actor in cue.findall("CharacterList/Character"):
                    key = actor.get("Name")
                    if not key or key in names:
                        note(f"{label} 同一立绘键重复或留空，无法独立控制", strict)
                    names.add(key)
                    if actor.find("Active") is not None or key in cast:
                        cast[key] = actor.get("Pos")
                    if actor.find("Deactive") is not None:
                        cast.pop(key, None)
                model = line.get("Model", "")
                if model and model != "None" and model not in cast:
                    note(f"{label} 说话人 {model} 未登场", strict)
                if len(set(cast.values())) != len(cast):
                    note(f"{label} 同一位置有多名角色，检查残留立绘或退场", False)
                if not model and cast and strict:
                    note(f"{label} 旁白仍保留人物，确认是否有意压暗", False)
    paths = ["StageInfo.xml", "EnemyUnitInfo.xml", "Combat_Dialog.xml"]
    if not strict and not all((data / f).is_file() for f in paths):
        return
    stage, units, dialogs = (read(data / f) for f in paths)
    books = {e.get("ID"): (e.findtext("BookId") or "").strip()
             for e in units.findall("Enemy") if len(e.findall("BookId")) == 1}
    groups = {c.get("ID"): {t.get("ID"): {(d.text or "").strip() for d in t.findall("BattleDialog")
                                          if (d.text or "").strip()} for t in c.findall("Type")}
              for c in dialogs.findall("Character")}
    for no, wave in enumerate(stage.iter("Wave"), 1):
        roster = [books.get((u.text or "").strip()) for u in wave.findall("Unit")
                  if not u.get("Pid") and not u.get("pid")]
        for event in ("START_BATTLE", "COLLEAGUE_DEATH", "BATTLE_VICTORY"):
            if event == "COLLEAGUE_DEATH" and len(roster) < 3:
                continue
            seen = {}
            for book in roster:
                if not book:
                    continue
                words = groups.get(book, {}).get(event, set())
                if strict and not words:
                    note(f"核心书页 {book} 缺少 {event} 台词")
                for phrase in words:
                    if phrase in seen and (strict or (seen[phrase][1] == len(words) == 1)):
                        note(f"第 {no} 波 {event} 可能撞词，核心 {seen[phrase][0]} 与 {book} 共用同一句", False)
                    seen[phrase] = (book, len(words))
    if strict:
        local = read(project / "LocalizeManager/cn/BattleDialogues/_BattleDialog.txt")
        def entries(doc):
            return [(c.get("ID"), t.get("ID"), d.get("ID"), d.text)
                    for c in doc.findall("Character") for t in c.findall("Type") for d in t.findall("BattleDialog")]
        if entries(dialogs) != entries(local):
            note("战斗台词与中文本地化内容不同，请核对覆盖顺序")
        for file, tag in (("EquipPage_Enemy.xml","Book"), ("Deck_Enemy.xml","Deck")):
            rows = {e.get("ID"):e for e in read(data / file).findall(tag)}
            if any(k not in rows for k in books.values()):
                note(f"{file} 有来宾缺少同编号记录")
            normalized = {tuple(ET.tostring(n, encoding="unicode").strip() for n in rows[k])
                          for k in books.values() if k in rows}
            if len(normalized) > 1:
                note(f"{file} 的配装存在差异，请核对本次是否仍需统一", False)


def main():
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument("root", type=Path, help="工程目录或 Resource")
    ap.add_argument("--proof", type=Path, help="新的工程外 PNG 预览图")
    ap.add_argument("--strict", action="store_true", help="严格检查固定预设的尺寸和八动作")
    args = ap.parse_args()
    project = args.root.resolve()
    if project.name.lower() == "resource":
        project = project.parent
    res = project / "Resource"
    if not res.is_dir():
        ap.error("未找到 Resource 目录")
    if args.proof:
        proof = args.proof.resolve()
        if proof.is_relative_to(project) or proof.suffix.lower() != ".png" or proof.exists():
            ap.error("预览必须写入工程外尚不存在的 PNG 文件")
    issues = []
    if args.strict:
        for required in ("CharacterSkin", "StoryStanding", "CombatPageArtwork", "StoryBgSprite"):
            folder = res / required
            if not folder.is_dir() or not folder.resolve().is_relative_to(project) or not any(folder.iterdir()):
                issues.append((True, f"固定预设模式下缺少素材目录或目录为空 {required}"))
    items = []
    def note(msg, error=True):
        issues.append((error, msg))
    def read_xml(path):
        try:
            return ET.parse(path).getroot()
        except (OSError, ET.ParseError) as exc:
            note(str(exc))
            return ET.Element("missing")
    def inside(path):
        return path.resolve().is_relative_to(project)
    def images(directory):
        if not directory.is_dir() or not inside(directory):
            return []
        return sorted(p for p in directory.iterdir()
                      if p.suffix.lower() in EXT and p.is_file() and inside(p))
    def idset(group):
        return {p.stem.casefold() for p in images(res / group)}
    def check_ref(node, key, group, known, path):
        name = node.get(key, "") if key else node.text or ""
        name = name.strip()
        if name.casefold() in ("", "none", "default", "continue", "-1"):
            return
        base = Path(name.replace("\\", "/")).name
        if Path(base).suffix.lower() in EXT:
            base = Path(base).stem
        if base.casefold() not in known:
            note(f"{path.name} 中的 {name} 未在 {group} 找到，核对外部或原版引用", False)
    for group in ("StoryStanding", "CombatPageArtwork", "StoryBgSprite"):
        for p in images(res / group):
            items.append((group, p))
    skin_root = res / "CharacterSkin"
    if skin_root.is_dir() and inside(skin_root):
        for skin in sorted(skin_root.iterdir()):
            if not skin.is_dir() or not inside(skin):
                continue
            info = skin / "ModInfo.xml"
            frames = images(skin / "ClothCustom")
            if not info.is_file() or not inside(info):
                note(f"{skin.name} 缺少本地 ModInfo.xml", args.strict)
            else:
                cloth = read_xml(info).find("ClothInfo")
                if cloth is None:
                    note(f"{skin.name} 没有 ClothInfo，核对外观类型", args.strict)
                else:
                    defined = {n.tag for n in cloth if n.find("Pivot") is not None}
                    required = defined | (set(POSES) if args.strict else set())
                    stems = {p.stem for p in frames if p.suffix.lower()==".png"}
                    for pose in sorted(required):
                        if pose not in defined:
                            note(f"{skin.name} 缺少动作定义或 Pivot {pose}")
                        if not args.strict and pose+"_front" in stems:
                            continue
                        if pose not in stems:
                            note(f"{skin.name} 缺少 {pose}.png，核对前后分层或外部来源", args.strict)
            frames.sort(key=lambda p: (POSES.index(p.stem) if p.stem in POSES else 99, p.name))
            items.extend(("CharacterSkin", p) for p in frames)
    manifest = project / "StageModInfo.xml"
    if manifest.is_file() and inside(manifest):
        value = read_xml(manifest).findtext("Workshop/PreviewImage")
        if value:
            cover = project / value.strip().replace("\\", "/").lstrip("/")
            if cover.is_file() and inside(cover):
                items.append(("Cover", cover))
            else:
                note(f"未找到清单封面 {value}")
    if not items:
        ap.error("未发现可检查的素材")
    data = project / "Data"
    card_path = data / "CardInfo.xml"
    if card_path.is_file() and inside(card_path):
        known = idset("CombatPageArtwork")
        for node in read_xml(card_path).iter("Artwork"):
            check_ref(node, None, "CombatPageArtwork", known, card_path)
    standing, backgrounds = idset("StoryStanding"), idset("StoryBgSprite")
    for folder, tag, key, group, known in [
        ("StoryText", "Dialog", "Model", "StoryStanding", standing),
        ("StoryEffect", "Character", "Name", "StoryStanding", standing),
        ("StoryEffect", "Bg", "Src", "StoryBgSprite", backgrounds),
    ]:
        for path in (data / folder).glob("*.xml"):
            if inside(path):
                for node in read_xml(path).iter(tag):
                    check_ref(node, key, group, known, path)
    check_stage(project, note, args.strict)
    if args.proof:
        if len(items) > 400:
            ap.error("预览超过 400 项，请按工程分批检查或不使用 --proof")
        sheet = Image.new("RGB", (960, 222 * ((len(items)+3)//4)), "#27262c")
        draw = ImageDraw.Draw(sheet)
    for i, (group, path) in enumerate(items):
        name = path.relative_to(project).as_posix()
        try:
            with Image.open(path) as original:
                if original.width * original.height > 32000000:
                    note(f"{name} 超过检查脚本的 3200 万像素限制，未解码")
                    continue
                im = original.convert("RGBA")
        except (OSError, ValueError, Image.DecompressionBombError) as exc:
            note(f"{name} 无法解码 {exc}")
            continue
        size = EXPECTED.get(group)
        if size and im.size != size:
            note(f"{name} 为 {im.size}，与固定预设 {size} 不同", args.strict)
        alpha = im.getchannel("A")
        bounds = alpha.getbbox()
        if bounds is None:
            note(f"{name} 整幅透明")
        elif group in ("StoryStanding", "CharacterSkin"):
            if alpha.getextrema()[0] == 255:
                note(f"{name} 无透明边缘", args.strict)
            if 0 in bounds[:2] or bounds[2] == im.width or bounds[3] == im.height:
                note(f"{name} 主体或特效触边，请看图", False)
        solid = alpha.point(lambda v: 255 if v > 127 else 0).getbbox()
        if args.strict and solid and group == "StoryStanding":
            top = 1032 - (im.height - solid[1]) * 1.08
            if top < 86:
                note(f"{name} 人物顶部估算 y={top:.0f}，可能被上边框挡住", False)
        if args.strict and solid and group == "CharacterSkin":
            if path.stem == "Default" and solid[3]-solid[1] > 249:
                note(f"{name} 待机过高，复核战斗小人相对司书的大小", False)
            if abs(solid[3]-344) > 7:
                note(f"{name} 最低实心像素偏离参考地线，请区分刀光和支撑脚", False)
        print(f"{i+1:03} {name} {im.width}x{im.height} alpha_bbox={bounds}")
        if args.proof:
            x, y = i % 4 * 240, i // 4 * 222
            if group == "StoryStanding":
                for j, color in enumerate(("#292a35", "#e5d6bc")):
                    draw.rectangle((x+4+j*116, y+4, x+118+j*116, y+190), fill=color)
                    thumb = ImageOps.contain(im, (112, 184), Image.Resampling.LANCZOS)
                    sheet.paste(thumb, (x+6+j*116+(112-thumb.width)//2, y+188-thumb.height), thumb)
            else:
                draw.rectangle((x+4, y+4, x+235, y+190), fill="#706a6c")
                thumb = ImageOps.contain(im, (224, 184), Image.Resampling.LANCZOS)
                px, py = x+(240-thumb.width)//2, y+5+(184-thumb.height)//2
                if group == "CharacterSkin":
                    # Fixed canvas guide, not an automatic foot detection result.
                    by = py+round(thumb.height*344/512)
                    draw.line((x+5, by, x+234, by), fill="#ccae73")
                sheet.paste(thumb, (px, py), thumb)
            label = path.name.encode("ascii", "replace").decode("ascii")[:30]
            draw.text((x+6, y+196), f"{i+1:03} {label}", fill="white")
    if args.proof:
        proof.parent.mkdir(exist_ok=True, parents=True)
        with proof.open("xb") as handle:
            sheet.save(handle, format="PNG")
    for fatal, msg in sorted(set(issues)):
        print(("错误 " if fatal else "复核 ") + msg)
    errors = sum(1 for fatal, msg in set(issues) if fatal)
    print(f"图片 {len(items)}，错误 {errors}，复核 {len(set(issues))-errors}")
    return int(bool(errors))


if __name__ == "__main__":
    sys.exit(main())
