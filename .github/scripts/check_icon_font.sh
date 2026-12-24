#!/usr/bin/env bash
# Checks that a release APK's Lucide icon font has exactly the glyphs of the
# store release that Shorebird patches apply to.
#
#   bash .github/scripts/check_icon_font.sh <app.apk>           # check
#   bash .github/scripts/check_icon_font.sh --update <app.apk> <X.Y.Z+N>
#
# Release builds keep only the icons the code can reach (icon tree-shaking),
# and a patch on a release built before Flutter 3.50.2 can't change assets:
# Shorebird refuses any patch whose icon font differs from the release's. That
# happens without a new icon name: when code that was unreachable at release
# time (a widget's default icon, a screen nothing opened yet) starts being
# used, its icons join the font. Releases built with Flutter 3.50.2 or newer
# take the rebuilt font in the patch, so this check only matters while patches
# still go to a release built before that. CI builds releases with
# FLUTTER_VERSION (android-build.yml, ios-build.yml): every release so far is
# one, and so is each new one until that is raised.
#
# The baseline is .github/icon-font/lucide-release.txt. After a new store
# release, record its font with --update (from an APK built at the release
# commit) in the same PR that bumps the version. Flavors reach the same code,
# so a dev-flavor build checks the prod font too.
set -euo pipefail
source "$(dirname "$0")/lib.sh"

here=$(dirname "$0")
# ICON_FONT_BASELINE overrides the baseline file (for test_icon_font.py).
baseline=${ICON_FONT_BASELINE:-"${here}/../icon-font/lucide-release.txt"}
font_path=assets/flutter_assets/packages/lucide_icons/assets/lucide.ttf
icons_dart=third_party/lucide_icons/lib/lucide_icons.dart

update=false
if [ "${1:-}" = "--update" ]; then
  update=true
  shift
fi
apk=${1:-}
[ -f "$apk" ] || die "Usage: check_icon_font.sh [--update] <app.apk> [X.Y.Z+N]"

work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
unzip -p "$apk" "$font_path" >"$work/lucide.ttf" ||
  die "${apk} has no ${font_path}."
python3 -I "${here}/icon_font_glyphs.py" "$work/lucide.ttf" >"$work/built.txt"

if $update; then
  release=${2:-}
  [ -n "$release" ] || die "--update needs the release version, e.g. 1.4.0+11."
  {
    echo "# Lucide glyphs in the ${release} store release (check_icon_font.sh)."
    cat "$work/built.txt"
  } >"$baseline"
  echo "Recorded $(wc -l <"$work/built.txt" | tr -d ' ') glyphs for ${release}."
  exit 0
fi

[ -f "$baseline" ] || die "${baseline} is missing."
release=$(sed -n '1s/^# Lucide glyphs in the \([^ ]*\) store release.*/\1/p' "$baseline")
grep -v '^#' "$baseline" >"$work/release.txt"

name() {
  local cp=$1 found
  found=$(grep -oE "static const IconData [A-Za-z0-9_]+ = const IconData\(${cp}," \
    "$icons_dart" 2>/dev/null | head -n 1 | awk '{print $4}')
  echo "${cp} LucideIcons.${found:-?}"
}

added=$(comm -13 "$work/release.txt" "$work/built.txt")
removed=$(comm -23 "$work/release.txt" "$work/built.txt")
if [ -z "$added" ] && [ -z "$removed" ]; then
  echo "Icon font matches the ${release} release ($(wc -l <"$work/built.txt" | tr -d ' ') glyphs)."
  exit 0
fi

{
  echo "This build's Lucide icon font differs from the ${release} release,"
  echo "so Shorebird would refuse a patch built from it."
  if [ -n "$added" ]; then
    echo "Now in the font, not in the release (use an icon the release has):"
    for cp in $added; do echo "  + $(name "$cp")"; done
  fi
  if [ -n "$removed" ]; then
    echo "In the release, no longer reachable (keep a use of it):"
    for cp in $removed; do echo "  - $(name "$cp")"; done
  fi
  echo "If this is meant to ship as a new store release instead, record its"
  echo "font: check_icon_font.sh --update <app.apk> <X.Y.Z+N>."
} >&2
die "Icon font differs from the ${release} release (see above)."
