"""Tests for icon_font_glyphs.py and check_icon_font.sh.

    python3 -I -m unittest discover -s .github/scripts -p 'test_*.py'

Builds tiny TrueType fonts in memory (cmap formats 4 and 12) and fake APKs
holding them, so nothing needs a real build.
"""

import os
import struct
import subprocess
import tempfile
import unittest
import zipfile

import icon_font_glyphs

HERE = os.path.dirname(os.path.abspath(__file__))
CHECK = os.path.join(HERE, "check_icon_font.sh")
FONT_IN_APK = "assets/flutter_assets/packages/lucide_icons/assets/lucide.ttf"


def format4(segments):
    """A cmap format 4 subtable. segments: (start, end, delta, glyphs), where
    glyphs is None for delta mapping or a list of glyph ids (0 = no glyph)
    read through idRangeOffset."""
    segments = list(segments) + [(0xFFFF, 0xFFFF, 1, None)]
    count = len(segments)
    ends = b"".join(struct.pack(">H", s[1]) for s in segments)
    starts = b"".join(struct.pack(">H", s[0]) for s in segments)
    # idDelta is modulo 65536.
    deltas = b"".join(struct.pack(">H", s[2] & 0xFFFF) for s in segments)
    glyph_array = b""
    offsets = b""
    for i, (_, _, _, glyphs) in enumerate(segments):
        if glyphs is None:
            offsets += struct.pack(">H", 0)
        else:
            # From this idRangeOffset entry to its glyphs in the array.
            to_array = 2 * (count - i) + len(glyph_array)
            offsets += struct.pack(">H", to_array)
            glyph_array += b"".join(struct.pack(">H", g) for g in glyphs)
    body = ends + b"\0\0" + starts + deltas + offsets + glyph_array
    head = struct.pack(">HHHHHHH", 4, 14 + len(body), 0, 2 * count, 0, 0, 0)
    return head + body


def format12(groups):
    """A cmap format 12 subtable. groups: (start, end, first glyph)."""
    body = b"".join(struct.pack(">III", *g) for g in groups)
    return struct.pack(">HHIII", 12, 0, 16 + len(body), 0, len(groups)) + body


def font(*subtables):
    """A font holding only a cmap with these subtables."""
    records = b""
    data = b""
    start = 4 + 8 * len(subtables)
    for i, sub in enumerate(subtables):
        records += struct.pack(">HHI", 3, 1 if i == 0 else 10, start + len(data))
        data += sub
    cmap = struct.pack(">HH", 0, len(subtables)) + records + data
    header = struct.pack(">IHHHH", 0x00010000, 1, 16, 0, 0)
    record = struct.pack(">4sIII", b"cmap", 0, 12 + 16, len(cmap))
    return header + record + cmap


class CodePointsTest(unittest.TestCase):
    def test_format4_delta_segments(self):
        f = font(format4([(0xF101, 0xF103, 1 - 0xF101, None)]))
        self.assertEqual(icon_font_glyphs.code_points(f), {0xF101, 0xF102, 0xF103})

    def test_format4_range_offsets_skip_missing_glyphs(self):
        f = font(format4([(0xF200, 0xF203, 0, [5, 0, 7, 0])]))
        self.assertEqual(icon_font_glyphs.code_points(f), {0xF200, 0xF202})

    def test_format4_several_segments(self):
        f = font(format4([
            (0xF101, 0xF101, 1 - 0xF101, None),
            (0xF1FB, 0xF1FB, 2 - 0xF1FB, None),
            (0xF203, 0xF204, 0, [3, 4]),
        ]))
        self.assertEqual(
            icon_font_glyphs.code_points(f), {0xF101, 0xF1FB, 0xF203, 0xF204}
        )

    def test_format12_groups_skip_glyph_zero(self):
        f = font(format12([(0x1F600, 0x1F602, 10), (0x41, 0x42, 0)]))
        self.assertEqual(icon_font_glyphs.code_points(f), {0x1F600, 0x1F601, 0x1F602, 0x42})

    def test_both_formats_together(self):
        f = font(
            format4([(0xF101, 0xF101, 1 - 0xF101, None)]),
            format12([(0xF500, 0xF500, 9)]),
        )
        self.assertEqual(icon_font_glyphs.code_points(f), {0xF101, 0xF500})


class CheckIconFontTest(unittest.TestCase):
    def setUp(self):
        self.dir = tempfile.TemporaryDirectory()
        self.addCleanup(self.dir.cleanup)
        self.baseline = os.path.join(self.dir.name, "baseline.txt")
        with open(self.baseline, "w") as f:
            f.write("# Lucide glyphs in the 9.9.9+99 store release (test).\n")
            f.write("0xf101\n0xf1fb\n")

    def apk(self, points):
        path = os.path.join(self.dir.name, "app.apk")
        segments = [(p, p, 1 - p, None) for p in sorted(points)]
        with zipfile.ZipFile(path, "w") as z:
            z.writestr(FONT_IN_APK, font(format4(segments)))
        return path

    def check(self, *args):
        env = dict(os.environ, ICON_FONT_BASELINE=self.baseline)
        return subprocess.run(
            ["bash", CHECK, *args], env=env, capture_output=True, text=True
        )

    def test_matching_font_passes(self):
        result = self.check(self.apk([0xF101, 0xF1FB]))
        self.assertEqual(result.returncode, 0, result.stderr)
        self.assertIn("matches the 9.9.9+99 release (2 glyphs)", result.stdout)

    def test_added_glyph_fails_and_names_it(self):
        result = self.check(self.apk([0xF101, 0xF1FB, 0xF203]))
        self.assertEqual(result.returncode, 1)
        self.assertIn("+ 0xf203", result.stderr)
        self.assertNotIn("- 0x", result.stderr)

    def test_removed_glyph_fails_and_names_it(self):
        result = self.check(self.apk([0xF101]))
        self.assertEqual(result.returncode, 1)
        self.assertIn("- 0xf1fb", result.stderr)
        self.assertNotIn("+ 0x", result.stderr)

    def test_apk_without_the_font_fails(self):
        path = os.path.join(self.dir.name, "empty.apk")
        with zipfile.ZipFile(path, "w") as z:
            z.writestr("classes.dex", b"")
        result = self.check(path)
        self.assertEqual(result.returncode, 1)
        self.assertIn("has no", result.stderr)

    def test_update_records_the_built_font(self):
        result = self.check("--update", self.apk([0xF203, 0xF101]), "1.5.0+12")
        self.assertEqual(result.returncode, 0, result.stderr)
        with open(self.baseline) as f:
            self.assertEqual(
                f.read(),
                "# Lucide glyphs in the 1.5.0+12 store release (check_icon_font.sh).\n"
                "0xf101\n0xf203\n",
            )
        self.assertEqual(self.check(self.apk([0xF101, 0xF203])).returncode, 0)


if __name__ == "__main__":
    unittest.main()
