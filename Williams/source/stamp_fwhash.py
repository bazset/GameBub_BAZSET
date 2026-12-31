# Add the framework hash the Game Bub firmware expects to the bitstream header: python stamp_fwhash.py in.bit out.bit
import struct, sys
b = open(sys.argv[1], 'rb').read()
i = b.index(b'\x00\x00\x01a') + 4
n = struct.unpack('>H', b[i:i + 2])[0]
tag = b[i + 2:i + 2 + n]
assert tag.endswith(b'\0') and b'FwHash' not in tag
new = tag[:-1] + b';FwHash=412d0c65d125\0'
open(sys.argv[2], 'wb').write(b[:i] + struct.pack('>H', len(new)) + new + b[i + 2 + n:])
