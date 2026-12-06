#!/usr/bin/env bash
# Prints how an App Store release was built: "<release> <Xcode> <path length>".
#
#   bash .github/scripts/ios_release_record.sh 1.4.0+12
#
# Looks in ios/shorebird_releases.txt first (releases built on a Mac), then in
# the ios-release.txt that release.yml attaches to the vX.Y.Z GitHub Release
# (releases built by CI; needs the GitHub CLI, and GH_TOKEN in Actions).
# A patch must be built with that Xcode, from a folder whose path is that long.
set -euo pipefail
source "$(dirname "$0")/lib.sh"
cd "$(dirname "$0")/../.."

version=${1:-}
[[ $version =~ ^[0-9]+\.[0-9]+\.[0-9]+\+[0-9]+$ ]] ||
  die "Usage: ios_release_record.sh <release-version e.g. 1.4.0+12>"

line=$(awk -v v="$version" '$1 == v { print; exit }' ios/shorebird_releases.txt)
if [ -z "$line" ] && command -v gh >/dev/null; then
  line=$(gh release download "v${version%+*}" --pattern ios-release.txt --output - 2>/dev/null |
    awk -v v="$version" '$1 == v { print; exit }' || true)
fi
[ -n "$line" ] ||
  die "No record of how iOS ${version} was built: it is neither in ios/shorebird_releases.txt nor attached to the v${version%+*} GitHub Release."
echo "$line"
