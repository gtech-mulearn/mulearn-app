#!/usr/bin/env bash
# Adds the iOS build to a tag's GitHub Release (made by release.yml).
#
#   GH_TOKEN=... bash .github/scripts/attach_ios_release.sh <tag> <dir>
#
# <dir> holds mulearn-X.Y.Z.ipa and ios-release.txt (ios-build.yml's
# artifact). Uploads both, rewrites SHA256SUMS.txt from the APK, AAB and
# .ipa, and adds an iOS section to the notes. Safe to run again for the same tag: every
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

# Checksums are rebuilt from the published files, so a rerun can repair a
# SHA256SUMS.txt that an interrupted upload removed. If the Android build's
# own SHA256SUMS.txt is still there, its lines must match the files.
apk="mulearn-${version}.apk"
aab="mulearn-${version}.aab"
mkdir "$work/android"
gh release download "$tag" --pattern "$apk" --pattern "$aab" --dir "$work/android" ||
  die "Couldn't download ${apk} and ${aab} from ${tag}; the Release is unchanged. Rerun this job."
(cd "$work/android" && shasum -a 256 "$aab" "$apk") >"$work/sums"
# Repair only when the file is really gone: if it is listed but can't be
# read, stop, so the Android build's hashes are never replaced unchecked.
listed=$(gh release view "$tag" --json assets --jq '[.assets[].name] | index("SHA256SUMS.txt") != null') ||
  die "Couldn't list the files of ${tag}; the Release is unchanged. Rerun this job."
if [ "$listed" = "true" ]; then
  gh release download "$tag" --pattern SHA256SUMS.txt --output "$work/published" ||
    die "Couldn't download SHA256SUMS.txt from ${tag}; the Release is unchanged. Rerun this job."
  published=$(grep -E "[[:space:]]\*?mulearn-${version}\.(apk|aab)$" "$work/published" | tr -d '*' | sort || true)
  [ "$published" = "$(sort "$work/sums")" ] ||
    die "SHA256SUMS.txt on ${tag} doesn't match its APK and AAB; the Release is unchanged."
fi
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
