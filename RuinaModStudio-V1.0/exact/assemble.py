"""Lossless fixed-layout ECMA-335 assembler for the three V1.0 source trees.
No input executable, compiled application DLL or binary delta is used.
"""
import json
import struct
import uuid
from pathlib import Path

BASE = Path(__file__).resolve().parent
ASSETS = BASE.parent / "src" / "RuinaModStudio"
OPCODES = json.loads((BASE / "opcodes.json").read_text("utf-8"))
FORMATS = {
    "ShortInlineI": "b", "ShortInlineVar": "B", "InlineVar": "H",
    "InlineI": "i", "InlineI8": "q", "ShortInlineR": "f", "InlineR": "d",
    "ShortInlineBrTarget": "b", "InlineBrTarget": "i",
}
pack = struct.pack


def rows(file):
    with file.open(encoding="utf-8") as stream:
        for line in stream:
            yield json.loads(line)


def length(n):
    if n < 128:
        return bytes([n])
    if n < 16384:
        return pack(">H", n | 0x8000)
    return pack(">I", n | 0xc0000000)


def metadata(folder, spec):
    tables = bytearray(pack("<IBBBBQQ", *spec["tableHeader"]))
    table_data = bytearray()
    methods = {}
    for number, name, fmt in spec["tables"]:
        records = (folder / (name + ".tsv")).read_text("utf-8").splitlines()[1:]
        tables.extend(pack("<I", len(records)))
        emit = struct.Struct(fmt).pack
        for rid, record in enumerate(records, 1):
            values = list(map(int, record.split("\t")))
            if number == 6 and values[0]:
                methods[0x06000000 + rid] = values[0]
            table_data.extend(emit(*values))
    names = b"\0".join(name.encode("utf-8") for name in rows(folder / "identifiers.jsonl"))
    literals = bytearray(1)
    for pos, value, special in rows(folder / "literals.jsonl"):
        if pos < len(literals):
            raise ValueError(f"Overlapping #US entry at {pos}")
        literals.extend(bytes(pos - len(literals)))
        data = value.encode("utf-16le", "surrogatepass") + bytes([special])
        literals.extend(length(len(data)) + data)
    blobs = bytearray(1)
    for pos, value in rows(folder / "signatures.jsonl"):
        if pos != len(blobs):
            raise ValueError(f"Bad #Blob offset at {pos}")
        data = bytes.fromhex(value)
        blobs.extend(length(len(data)) + data)
    parts = {"#~": tables + table_data, "#Strings": names, "#US": literals,
             "#GUID": uuid.UUID(spec["mvid"]).bytes_le, "#Blob": blobs}
    header = bytearray(pack("<4sHHII12sHH", b"BSJB", 1, 1, 0, 12, b"v4.0.30319", 0, len(parts)))
    start = len(header) + sum(8 + (len(k) + 4) // 4 * 4 for k in parts)
    streams = bytearray()
    for key, data in parts.items():
        size = spec["streams"][key]
        if len(data) > size:
            raise ValueError(f"Overflow in {key}")
        header.extend(pack("<II", start + len(streams), size) + key.encode("ascii") + b"\0")
        header.extend(bytes(-len(header) % 4))
        streams.extend(data.ljust(size, b"\0"))
    return header + streams, methods


def instruction(code, label, op, operand):
    if int(label[3:-1], 16) != len(code):
        raise ValueError("IL offset mismatch at " + label)
    value, kind = OPCODES[op]
    code.extend(value.to_bytes(2 if value > 255 else 1, "big"))
    if kind == "InlineNone":
        return
    if kind == "InlineSwitch":
        targets = operand.split(",") if operand else []
        code.extend(pack("<I", len(targets)))
        after = len(code) + len(targets) * 4
        for item in targets:
            code.extend(pack("<i", int(item[3:], 16) - after))
        return
    fmt = "<" + FORMATS.get(kind, "I")
    if kind.endswith("BrTarget"):
        arg = int(operand[3:], 16) - len(code) - struct.calcsize(fmt)
    elif kind in ("ShortInlineR", "InlineR"):
        arg = float.fromhex(operand)
    else:
        arg = int(operand, 0)
    code.extend(pack(fmt, arg))


def compile_il(folder, methods):
    emitted = set()
    for file in sorted(folder.glob("*.il")):
        token = None
        with file.open(encoding="utf-8") as source:
            for line_no, line in enumerate(source, 1):
                line = line.partition("//")[0].strip()
                if not line:
                    continue
                try:
                    if line.startswith(".method "):
                        if token is not None:
                            raise ValueError("Unclosed method")
                        token = int(line.split()[1], 0)
                        code, handlers = bytearray(), bytearray()
                        kind = None
                    elif line.startswith(".header "):
                        flags, stack, local = (int(s, 0) for s in line.split()[1:])
                    elif line.startswith(".eh."):
                        tag, *values = line.split()
                        kind = 65 if tag == ".eh.fat" else 1
                        handlers.extend(pack("<6I" if kind == 65 else "<HHBHBI", *map(int, values)))
                    elif line == ".end":
                        rva = methods[token]
                        if rva in emitted:
                            raise ValueError("Duplicate body")
                        emitted.add(rva)
                        if flags == 2:
                            body = bytearray([(len(code) << 2) | 2])
                        else:
                            body = bytearray(pack("<HHII", flags, stack, len(code), local))
                        body.extend(code)
                        if handlers:
                            body.extend(bytes(-len(body) % 4))
                            body.extend(bytes([kind]) + (len(handlers) + 4).to_bytes(3, "little"))
                            body.extend(handlers)
                        yield rva, body
                        token = None
                    else:
                        label, op, *operand = line.split()
                        instruction(code, label, op, operand[0] if operand else "")
                except Exception as error:
                    raise ValueError(f"{file}:{line_no} {line}") from error
    if emitted != set(methods.values()):
        raise ValueError("Missing method bodies")


def assemble(key, out):
    folder = BASE / key
    spec = json.loads((folder / "layout.json").read_text("utf-8"))
    image = bytearray(spec["size"])
    regions = []

    def put(at, data):
        if at < 0 or at + len(data) > len(image):
            raise ValueError("PE section outside image")
        regions.append((at, at + len(data)))
        image[at:at+len(data)] = data

    put(0, pack("<32H", *spec["dos"]) + bytes.fromhex(spec["dosStub"]) + b"PE\0\0")
    for name, at, fmt, fields in spec["structures"]:
        values = [v.encode("ascii") if isinstance(v, str) else v for v in fields.values()]
        put(at, pack(fmt, *values))
        if name == "IMAGE_SECTION_HEADER" and values[0] == b".text":
            delta = values[2] - values[4]
    for loc, asset in spec["sections"].values():
        put(loc, (folder / asset).read_bytes())
    for loc, asset in spec["resources"]:
        data = (ASSETS / asset).read_bytes()
        put(loc, pack("<I", len(data)) + data)
    for loc, data in spec["staticFields"]:
        put(loc, bytes.fromhex(data))
    loc, values = spec["debug"]
    put(loc, pack("<IIHHIIII", *values))
    if "iat" in spec:
        put(512, pack("<II", spec["iat"], 0))
        loc, words = spec["import"]
        put(loc, pack("<13I", *words) + b"\0\0_CorDllMain\0mscoree.dll\0")
        loc, ptr = spec["thunk"]
        put(loc, pack("<2sI", b"\xff\x25", ptr))
        loc, values = spec["reloc"]
        put(loc, pack("<IIHH", *values))
    data, methods = metadata(folder / "metadata", spec)
    put(spec["md"], data)
    for addr, code in compile_il(folder / "il", methods):
        put(addr - delta, code)
    end = 0
    for at, finish in sorted(regions):
        if at < end:
            raise ValueError(f"IL or data overlap at {at:#x}")
        end = finish
    path = out / spec["assembly"]
    path.parent.mkdir(exist_ok=True, parents=True)
    path.write_bytes(image)
    print(f"{key}: {len(set(methods.values()))} IL bodies -> {path.name}", flush=True)
    return path
