"""重新压缩随附的美术工作流与 Pillow，不收录本机缓存。"""
from pathlib import Path
from zipfile import ZipFile, ZIP_DEFLATED
import hashlib
import datetime

root = Path(__file__).resolve().parent
art = root / "ruina-mod-art"
output = root / "artifacts" / datetime.datetime.now().strftime("%Y%m%d-%H%M%S-%f")
for name in ["SKILL.md", "scripts/art_check.py", "scripts/study.py", "scripts/PIL/Image.py"]:
    if not (art / name).is_file():
        raise FileNotFoundError(name)
output.mkdir(parents=True)
archive = output / "ruina-mod-art-V1.0.zip"
with ZipFile(archive, "x", ZIP_DEFLATED) as z:
    for p in sorted(art.rglob("*")):
        if not p.is_file() or "__pycache__" in p.parts or p.suffix in (".pyc", ".pyo"):
            continue
        if not p.resolve().is_relative_to(art.resolve()):
            raise ValueError(p)
        z.write(p, p.relative_to(root).as_posix())
print(archive, hashlib.sha256(archive.read_bytes()).hexdigest())
