"""Writes resid_golden.bin: the residual blob ("GRSD", tools/logi/glitter_probe.h)
that tools/logi/test_probe.cpp builds from kResidRows, with the sequence number
zeroed (the native test ignores it). test/session/sae_capture_test.dart parses it.

    python3 test/session/fixtures/make_resid_golden.py
"""
import os
import struct

import numpy as np

ROWS = np.array([
    [0.1, -2.5, 1e-5, 65504.0],
    [70000.0, 3.14159, -0.0, 1e-8],
    [0.33333, 100.5, 2049.0, 6.1e-5],
    [-1.0, 0.5, 2.0, -1000.25],
], dtype=np.float32)

# Bits the native f32_to_f16 must produce (numpy rounds to nearest even).
for value, bits in [(0.0, 0x0000), (-0.0, 0x8000), (1.0, 0x3C00), (-2.0, 0xC000), (65504.0, 0x7BFF), (65520.0, 0x7C00),
                    (1e-8, 0x0000), (5.9604645e-08, 0x0001), (2049.0, 0x6800), (2051.0, 0x6802)]:
    got = int(np.array([value], dtype=np.float32).astype(np.float16).view(np.uint16)[0])
    assert got == bits, (value, hex(got), hex(bits))

header = struct.pack("<IIQiiiiIiiI", 0x44535247, 1, 0, 6, 4, 4, 4, 0, 1, 4, 0)
tokens = np.array([12, 13, 14, 2], dtype="<i4").tobytes()
rows = ROWS.astype("<f2").tobytes()
out = os.path.join(os.path.dirname(os.path.abspath(__file__)), "resid_golden.bin")
with open(out, "wb") as f:
    f.write(header + tokens + rows)
print(out, len(header + tokens + rows))
