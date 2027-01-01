"""Stamp a Xilinx bitstream with the hash calculated by GameBub's framework.

The hash algorithm below mirrors framework/scripts/build_core.py. It deliberately
fails if the framework checkout is missing or incomplete; never stamps a
hard-coded or guessed framework identity.
"""
import hashlib
import pathlib
import struct
import sys

FRAMEWORK_ROOT = pathlib.Path(__file__).resolve().parent / "framework"
EXTENSION_FILE_TYPES = {
    ".xdc", ".v", ".sv", ".vhd", ".vhdl", ".vh", ".vinc",
    ".inc", ".svh", ".mem", ".dat", ".hex",
}


def get_framework_hash():
    files = [
        FRAMEWORK_ROOT / "package.mill",
        FRAMEWORK_ROOT / "scripts" / "build_core.py",
        *FRAMEWORK_ROOT.joinpath("src").rglob("*.scala"),
        *(p for p in FRAMEWORK_ROOT.joinpath("verilog").rglob("*")
          if p.suffix.lower() in EXTENSION_FILE_TYPES),
    ]
    entries = sorted(
        (p.relative_to(FRAMEWORK_ROOT).as_posix(), p)
        for p in files if p.is_file()
    )
    required = ("package.mill", "scripts/build_core.py")
    present = {rel for rel, _ in entries}
    missing = [rel for rel in required if rel not in present]
    if missing:
        raise SystemExit(
            "Incomplete GameBub framework at "
            f"{FRAMEWORK_ROOT}: missing {', '.join(missing)}"
        )
    digest = hashlib.sha256()
    for rel, path in entries:
        data = path.read_bytes().replace(b"\\r\\n", b"\\n")
        digest.update(f"{rel}\\0{len(data)}\\0".encode() + data)
    return digest.hexdigest()[:12]


def stamp(src, dst):
    bitstream = pathlib.Path(src).read_bytes()
    marker = b"\\x00\\x00\\x01a"
    index = bitstream.find(marker)
    if index < 0:
        raise SystemExit("Xilinx bitstream design-name tag not found")
    index += len(marker)
    if index + 2 > len(bitstream):
        raise SystemExit("Truncated Xilinx bitstream tag length")
    length = struct.unpack(">H", bitstream[index:index + 2])[0]
    start = index + 2
    end = start + length
    if end > len(bitstream):
        raise SystemExit("Truncated Xilinx bitstream tag")
    tag = bitstream[start:end]
    if not tag.endswith(b"\\0"):
        raise SystemExit("Malformed Xilinx part tag")

    fields = [field for field in tag[:-1].split(b";")
              if not field.startswith(b"FwHash=")]
    fields.append(("FwHash=" + get_framework_hash()).encode("ascii"))
    new_tag = b";".join(fields) + b"\\0"
    if len(new_tag) > 0xFFFF:
        raise SystemExit("Xilinx bitstream metadata is too large")
    result = (bitstream[:index] + struct.pack(">H", len(new_tag))
              + new_tag + bitstream[end:])
    pathlib.Path(dst).write_bytes(result)
    print("Stamped framework-derived FwHash:", new_tag[:-1].split(b";")[-1].decode())


if __name__ == "__main__":
    if len(sys.argv) != 3:
        raise SystemExit("Usage: stamp_fwhash.py input.bit output.bit")
    stamp(sys.argv[1], sys.argv[2])
