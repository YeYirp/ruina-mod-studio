"""Rebuild the frozen V1.0 release from CIL and verify the published digests."""
import argparse
import datetime
import hashlib
import io
import json
import os
import shutil
import struct
import subprocess
import tempfile
import xml.etree.ElementTree as ET
import zipfile
import zlib
from pathlib import Path
from assemble import BASE, assemble

ROOT = BASE.parent
LOCK = json.loads((BASE / "release.json").read_text("utf-8"))
RUNTIME = "10.0.16"
EXE = "RuinaModStudio.exe"
MAIN = "RuinaModStudio.dll"
STAGE = "RuinaModStudio.StageReview.dll"


def sha(data):
    return hashlib.sha256(data).hexdigest()


def verify(label, data, expected):
    actual = sha(data)
    if actual != expected:
        raise ValueError(f"{label} SHA-256 mismatch: {actual} (expected {expected})")
    print(f"PASS {label} {actual}", flush=True)


def sdk_paths():
    version = subprocess.check_output(["dotnet", "--version"], text=True).strip()
    if version != "10.0.405":
        raise RuntimeError(f"Expected SDK 10.0.405, got {version}")
    sdks = subprocess.check_output(["dotnet", "--list-sdks"], text=True).splitlines()
    install = Path(next(s.split("[", 1)[1].rstrip("]") for s in sdks if s.startswith(version + " "))).parent
    host = install / "packs/Microsoft.NETCore.App.Host.win-x64" / RUNTIME / "runtimes/win-x64/native/singlefilehost.exe"
    packages = Path(os.environ.get("NUGET_PACKAGES", Path.home() / ".nuget/packages"))
    runtime = packages / "microsoft.netcore.app.runtime.win-x64" / RUNTIME / "runtimes/win-x64/lib/net10.0"
    if not runtime.is_dir():
        subprocess.run(["dotnet", "restore", str(ROOT / "src/RuinaModStudio/RuinaModStudio.csproj"),
                        "-r", "win-x64", "-p:SelfContained=true", "-p:RuntimeFrameworkVersion=" + RUNTIME], check=True)
    if not runtime.is_dir() or not host.exists():
        raise FileNotFoundError(f"Install Windows x64 SDK 10.0.405 and restore {RUNTIME} runtime pack")
    return host, runtime


def sdk_bundle(work, variant, config):
    host, runtime = sdk_paths()
    project = ET.Element("Project")
    props = ET.SubElement(project, "PropertyGroup")
    ET.SubElement(props, "NativeHost").text = str(host)
    ET.SubElement(props, "WorkDir").text = str(work)
    items = ET.SubElement(project, "ItemGroup")
    for name in [EXE] + config["components"]:
        if name in (EXE, MAIN, STAGE):
            path = work / name
        elif name.endswith(".json"):
            path = BASE / variant / name
        elif (ROOT / "lib" / name).is_file():
            path = ROOT / "lib" / name
        else:
            path = runtime / name
        if name != EXE and not path.is_file():
            raise FileNotFoundError(path)
        ET.SubElement(items, "Component", Include=str(path), RelativePath=name)
    props_file = work / "files.props"
    ET.ElementTree(project).write(props_file, encoding="utf-8")
    subprocess.run(["dotnet", "msbuild", str(BASE / "Bundle.proj"), "-nologo",
                    "-p:InputList=" + str(props_file)], check=True)
    return (work / "bundle" / EXE).read_bytes()

def encode_string(value):
    s = value.encode("utf8")
    n = len(s)
    prefix = bytearray()
    while n >= 128:
        prefix.append(128 | (n & 127))
        n >>= 7
    prefix.append(n)
    return prefix + s


def finalize(data, work, config):
    """Apply the historical release's DEFLATE level and single-file directory order."""
    pointer = data.index(bytes.fromhex("8b1202b96a612038727b930214d7a032")) - 8
    stream = io.BytesIO(data)
    stream.seek(struct.unpack_from("<Q", data, pointer)[0])

    def read(fmt):
        return struct.unpack(fmt, stream.read(struct.calcsize(fmt)))

    def string():
        length = shift = 0
        while True:
            byte = stream.read(1)[0]
            length |= (byte & 127) << shift
            if byte < 128:
                return stream.read(length).decode("utf8")
            shift += 7

    major, minor, count = read("<III")
    if (major, minor) != (6, 0):
        raise ValueError("Expected NET bundle format 6.0")
    string()
    ext = list(read("<5q"))
    files = {}
    for _ in range(count):
        row = read("<qqqB")
        files[string()] = row
    if set(files) != set(config["components"]) or len(files) != count:
        raise ValueError("Unexpected bundle members")
    result = bytearray(data[:min(row[0] for row in files.values())])
    directory = bytearray()
    for name in config["components"]:
        at, size, compressed, kind = files[name]
        payload = data[at:at+(compressed or size)]
        if name in (MAIN, STAGE):
            source = (work / name).read_bytes()
            if (zlib.decompress(payload, -15) if compressed else payload) != source:
                raise ValueError("SDK bundle did not include the freshly assembled " + name)
            payload = zlib.compress(source, 7, wbits=-15)
            compressed = len(payload)
        if kind == 1 and not compressed:
            result.extend(bytes(-len(result) % 4096))
        if kind == 3:
            ext[:2] = [len(result), size]
        if kind == 4:
            ext[2:4] = [len(result), size]
        directory.extend(struct.pack("<qqqB", len(result), size, compressed, kind))
        directory.extend(encode_string(name))
        result.extend(payload)
    struct.pack_into("<Q", result, pointer, len(result))
    identifier = sha(result)[:config["idLength"]]
    result.extend(struct.pack("<III", major, minor, count))
    result.extend(encode_string(identifier))
    result.extend(struct.pack("<5q", *ext))
    result.extend(directory)
    return result


def package(out, config, members, level):
    archive = out / config["name"]
    with zipfile.ZipFile(archive, "x") as z:
        for name, date, attr in config["entries"]:
            info = zipfile.ZipInfo(name, tuple(date))
            info.create_system = 0
            info.external_attr = attr
            z.writestr(info, members[name], compress_type=zipfile.ZIP_DEFLATED, compresslevel=level)
    verify(archive.name, archive.read_bytes(), config["sha256"])
    return archive


def editor(out, variant, config):
    work = out / ("obj-" + variant)
    for source, name in [(variant, MAIN), ("stage", STAGE)]:
        assembled = assemble(source, work)
        verify(variant + "/" + name, assembled.read_bytes(), config["assemblies"][name])
    exe = finalize(sdk_bundle(work, variant, config), work, config)
    verify(variant + "/" + EXE, exe, config["exe"])
    members = {EXE: bytes(exe)}
    for name, _, _ in config["entries"]:
        if name.endswith(".dll"):
            members[name] = (ROOT / "lib/native" / name).read_bytes()
    members["PORTABLE_README.txt"] = (ROOT / (variant + ".txt")).read_bytes()
    manifest = ["ProductVersion=1.0.0", "Runtime=Self-contained", "RID=win-x64",
                "Executable=" + EXE, "Edition=" + variant, "DataFormat=1", "BuildUtc=" + config["utc"]]
    for name, data in members.items():
        key = "SHA256" if name == EXE else "SHA256." + name
        manifest.append(key + "=" + sha(data).upper())
    members["RELEASE-MANIFEST.txt"] = ("\r\n".join(manifest) + "\r\n").encode("ascii")
    return package(out, config, members, 6)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--edition", choices=["standard", "lite", "art", "all"], default="all")
    args = parser.parse_args()
    os.chdir(BASE)
    if zlib.ZLIB_RUNTIME_VERSION != "1.3.1":
        print("The reference toolchain uses zlib 1.3.1")
    dest = ROOT / "artifacts" / ("exact-" + datetime.datetime.now().strftime("%Y%m%d-%H%M%S-%f"))
    dest.parent.mkdir(parents=True, exist_ok=True)
    with tempfile.TemporaryDirectory(prefix="rms-v1-") as temp:
        out = Path(temp)
        archives = []
        for key in ("art", "lite", "standard"):
            if args.edition not in ("all", key):
                continue
            config = LOCK[key]
            if key == "art":
                members = {name: (ROOT / name).read_bytes() for name, _, _ in config["entries"]}
                archives.append(package(out, config, members, 7))
            else:
                archives.append(editor(out, key, config))
        dest.mkdir()
        checks = []
        for archive in archives:
            saved = Path(shutil.copyfile(archive, dest / archive.name))
            checks.append(sha(saved.read_bytes()) + "  " + archive.name)
        sums = ("\n".join(checks) + "\n").encode("ascii")
        if args.edition == "all":
            verify("SHA256SUMS.txt", sums, "94a1b5f8288127378b32f409c307ca422111577b8659881636f8bc2fc480987a")
        (dest / "SHA256SUMS.txt").write_bytes(sums)
    print("Verified release:", dest)


if __name__ == "__main__":
    main()
