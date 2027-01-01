import pathlib,struct,sys
src=pathlib.Path(sys.argv[1]); dst=pathlib.Path(sys.argv[2]); b=src.read_bytes()
m=b"\x00\x00\x01a"; i=b.find(m)
if i<0: raise SystemExit("Xilinx bitstream tag block not found")
i+=len(m); n=struct.unpack(">H",b[i:i+2])[0]; tag=b[i+2:i+2+n]
if not tag.endswith(b"\0"): raise SystemExit("Malformed Xilinx part tag")
if b"FwHash=412d0c65d125" not in tag:
    if b"FwHash=" in tag: raise SystemExit("Unexpected existing FwHash")
    new=tag[:-1]+b";FwHash=412d0c65d125\0"; b=b[:i]+struct.pack(">H",len(new))+new+b[i+2+n:]
dst.write_bytes(b)
if b"FwHash=412d0c65d125" not in dst.read_bytes(): raise SystemExit("FwHash validation failed")
print("Stamped rev4 FwHash:",dst,"bytes",dst.stat().st_size)
