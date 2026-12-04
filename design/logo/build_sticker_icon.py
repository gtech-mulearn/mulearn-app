"""Render every app logo asset from sticker_icon.svg (Figma "05 · Community sticker",
node 26:2869 in the μLearn App file: pink μ on blue, chosen 2026-12-04).

usage (from the repo root):  python design/logo/build_sticker_icon.py
then:                        dart run flutter_launcher_icons
Needs playwright (with chromium) and pillow. Writes the same files, at the same
sizes and layouts, as build_logo.py did for the previous logo.
"""
import os
import re
import sys

from PIL import Image
from playwright.sync_api import sync_playwright

ROOT = os.path.abspath(os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', '..'))
SVG = open(os.path.join(ROOT, 'design/logo/sticker_icon.svg')).read()
BG = '#0A4BF0'


def variant(kind):
    s = SVG
    if kind in ('square', 'mark', 'mono'):
        s = s.replace('rx="16"', 'rx="0"')                     # no rounded corners
    if kind in ('mark', 'mono'):
        s = s.replace('<rect width="64" height="64" rx="0" fill="#0A4BF0"/>', '')  # no tile
        # Not cut at the tile edge: the launcher's mask trims the layer itself.
        s = s.replace(' clip-path="url(#clip0_26_2869)"', '')
        s = s.replace('<svg ', '<svg overflow="visible" ', 1)
    if kind == 'mono':
        s = s.replace('fill="#F01394"', 'fill="white"')
        s = re.sub(r' filter="url\(#filter0_d_26_2869\)"', '', s)  # no shadow
    return s


def render(page, kind, canvas, tile, out, alpha=True):
    """Draw the variant's 64-unit tile at `tile` px, centred on a `canvas` px square."""
    off = (canvas - tile) / 2
    svg = variant(kind).replace('width="64" height="64"', f'width="{tile}" height="{tile}"', 1)
    page.set_viewport_size({'width': canvas, 'height': canvas})
    page.set_content(f'<html><body style="margin:0;background:transparent">'
                     f'<div style="position:absolute;left:{off}px;top:{off}px">{svg}</div></body></html>')
    path = os.path.join(ROOT, out)
    page.screenshot(path=path, omit_background=True, clip={'x': 0, 'y': 0, 'width': canvas, 'height': canvas})
    im = Image.open(path)
    im = im.convert('RGBA') if alpha else im.convert('RGB')
    im.save(path)
    print(out, im.size, im.mode)


def solid(out, px):
    Image.new('RGB', (px, px), BG).save(os.path.join(ROOT, out)); print(out, (px, px), 'RGB')


with sync_playwright() as p:
    b = p.chromium.launch(); page = b.new_page(device_scale_factor=1)
    # Platform icon sources (flutter_launcher_icons reads these)
    render(page, 'square', 1024, 1024, 'assets/icon/app_icon.png', alpha=False)   # iOS masks corners
    render(page, 'rounded', 1024, round(1024 * 0.92), 'assets/icon/app_icon_android.png')
    solid('assets/icon/app_icon_background.png', 1024)
    adaptive = round(1024 * 72 / 108)   # the tile is the 72dp viewport of the 108dp canvas
    render(page, 'mark', 1024, adaptive, 'assets/icon/app_icon_foreground.png')
    render(page, 'mono', 1024, adaptive, 'assets/icon/app_icon_monochrome.png')
    # Flutter splash (MuLogo.appIcon)
    render(page, 'rounded', 512, 512, 'assets/images/app_logo.png')
    # Native launch surfaces: the tile at 120dp (SplashScreen.markSize)
    MARK, SPLASH = 120, 288
    for d, f in dict(mdpi=1, hdpi=1.5, xhdpi=2, xxhdpi=3, xxxhdpi=4).items():
        render(page, 'rounded', round(MARK * f), round(MARK * f), f'android/app/src/main/res/drawable-{d}/launch_mark.png')
        render(page, 'rounded', round(SPLASH * f), round(MARK * f), f'android/app/src/main/res/drawable-{d}/splash_icon.png')
    for sfx, f in (('', 1), ('@2x', 2), ('@3x', 3)):
        render(page, 'rounded', MARK * f, MARK * f, f'ios/Runner/Assets.xcassets/LaunchImage.imageset/LaunchImage{sfx}.png')
    b.close()
