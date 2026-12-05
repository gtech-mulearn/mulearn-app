#!/usr/bin/env bash
# Adds the iOS build to a tag's GitHub Release (made by release.yml).
#
#   GH_TOKEN=... bash .github/scripts/attach_ios_release.sh <tag> <dir>
#
# <dir> holds mulearn-X.Y.Z.ipa and ios-release.txt (ios-build.yml's
# artifact). Uploads both, rewrites SHA256SUMS.txt with the .ipa's line, and
# adds an iOS section to the notes. Safe to run again for the same tag: every
# step replaces what an earlier run added.
set -euo pipefail
source "$(dirname "$0")/lib.sh"

tag=${1:-}
dir=${2:-}
[[ $tag =~ ^v[0-9]+\.[0-9]+\.[0-9]+$ ]] && [ -d "$dir" ] ||
  die "Usage: attach_ios_release.sh <vX.Y.Z> <dir>"
version=${tag#v}
ipa="${dir}/mulearn-${version}.ipa"
record="${dir}/ios-release.txt"
[ -f "$ipa" ] || die "${ipa} is missing."
[ -f "$record" ] || die "${record} is missing."

gh release view "$tag" --json tagName >/dev/null 2>&1 ||
  die "There is no GitHub Release for ${tag} yet. The Android half of release.yml creates it; run that first."

work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT

# Checksums: keep the Android lines, replace any earlier .ipa line. The
# Android half always publishes SHA256SUMS.txt, so stop rather than replace
# it with a file that has only the .ipa line.
gh release download "$tag" --pattern SHA256SUMS.txt --dir "$work" ||
  die "Couldn't download SHA256SUMS.txt from ${tag}; the Release is unchanged. Rerun this job."
grep -v -E '[[:space:]]\*?mulearn-.*\.ipa$' "$work/SHA256SUMS.txt" >"$work/sums" || true
(cd "$dir" && shasum -a 256 "mulearn-${version}.ipa") >>"$work/sums"
mv "$work/sums" "$work/SHA256SUMS.txt"
cat "$work/SHA256SUMS.txt"

gh release upload "$tag" --clobber "$ipa" "$record" "$work/SHA256SUMS.txt"

# Notes: drop an earlier iOS section, then add this one.
gh release view "$tag" --json body --jq .body >"$work/body"
kept=$(awk '/^<!-- ios -->$/ { skip = 1 } /^<!-- \/ios -->$/ { skip = 0; next } !skip' "$work/body")
# $(...) drops trailing newlines, so reruns don't pile up blank lines.
printf '%s\n' "$kept" >"$work/notes"
line=$(cat "$record")
{
  echo
  echo "<!-- ios -->"
  echo "### iOS"
  echo
  echo "\`mulearn-${version}.ipa\` is the signed App Store build (Shorebird release \`${line%% *}\`). Upload it to App Store Connect with Transporter; it can't be installed directly."
  echo
  echo "Release record (\`ios/shorebird_releases.txt\`): \`${line}\`"
  echo "<!-- /ios -->"
} >>"$work/notes"
gh release edit "$tag" --notes-file "$work/notes" >/dev/null
echo "Attached mulearn-${version}.ipa and ios-release.txt to ${tag}."
