"""Prints the code points a TrueType font maps, one hex value per line.

    python3 .github/scripts/icon_font_glyphs.py <font.ttf>

Reads the font's cmap (formats 4 and 12) with the standard library only, so
CI needs nothing installed. Used by check_icon_font.sh.
"""

import struct
import sys


def code_points(data: bytes) -> set[int]:
    num_tables = struct.unpack_from(">H", data, 4)[0]
    cmap = None
    for i in range(num_tables):
        tag, _, offset, _ = struct.unpack_from(">4sIII", data, 12 + 16 * i)
        if tag == b"cmap":
            cmap = offset
    if cmap is None:
        sys.exit("The font has no cmap table.")

    points: set[int] = set()
    count = struct.unpack_from(">H", data, cmap + 2)[0]
    for i in range(count):
        _, _, sub = struct.unpack_from(">HHI", data, cmap + 4 + 8 * i)
        at = cmap + sub
        fmt = struct.unpack_from(">H", data, at)[0]
        if fmt == 4:
            segs = struct.unpack_from(">H", data, at + 6)[0] // 2
            ends = at + 14
            starts = ends + 2 * segs + 2
            deltas = starts + 2 * segs
            ranges = deltas + 2 * segs
            for s in range(segs):
                end = struct.unpack_from(">H", data, ends + 2 * s)[0]
                start = struct.unpack_from(">H", data, starts + 2 * s)[0]
                delta = struct.unpack_from(">h", data, deltas + 2 * s)[0]
                rng = struct.unpack_from(">H", data, ranges + 2 * s)[0]
                for c in range(start, end + 1):
                    if c == 0xFFFF:
                        continue
                    if rng == 0:
                        glyph = (c + delta) & 0xFFFF
                    else:
                        where = ranges + 2 * s + rng + 2 * (c - start)
                        glyph = struct.unpack_from(">H", data, where)[0]
                        if glyph:
                            glyph = (glyph + delta) & 0xFFFF
                    if glyph:
                        points.add(c)
        elif fmt == 12:
            groups = struct.unpack_from(">I", data, at + 12)[0]
            for g in range(groups):
                start, end, first = struct.unpack_from(">III", data, at + 16 + 12 * g)
                for c in range(start, end + 1):
                    if first + (c - start):
                        points.add(c)
    return points


if __name__ == "__main__":
    if len(sys.argv) != 2:
        sys.exit("Usage: icon_font_glyphs.py <font.ttf>")
    with open(sys.argv[1], "rb") as f:
        for point in sorted(code_points(f.read())):
            print(hex(point))
