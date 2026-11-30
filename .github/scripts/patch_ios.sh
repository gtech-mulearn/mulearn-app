#!/usr/bin/env bash
# Patches the iOS app from a Mac.
#
#   bash .github/scripts/patch_ios.sh <release-version>             # dry run
#   bash .github/scripts/patch_ios.sh <release-version> --publish   # to staging
#
# A dry run uploads nothing. --publish sends the patch to the `staging` track:
# no user gets it until it is promoted (patch_control.sh, or the "Patch
# (promote or roll back)" workflow). CI doesn't do this, because a patch needs
# the Xcode its release was built with (ios/shorebird_releases.txt).
#
# Needs SHOREBIRD_TOKEN or `shorebird login`. No Apple signing is needed.
set -euo pipefail
source "$(dirname "$0")/lib.sh"
cd "$(dirname "$0")/../.."

version=${1:-}
mode=${2:-}
[[ $version =~ ^[0-9]+\.[0-9]+\.[0-9]+\+[0-9]+$ ]] ||
  die "Usage: patch_ios.sh <release-version e.g. 1.1.0+4> [--publish]"
case "$mode" in
  '' | --publish) ;;
  *) die "Unknown option '${mode}'. Use --publish, or nothing for a dry run." ;;
esac

shorebird=$(command -v shorebird || echo "$HOME/.shorebird/bin/shorebird")
[ -x "$shorebird" ] || die "Shorebird is not installed (docs.shorebird.dev)."

wanted=$(awk -v v="$version" '$1 == v { print $2 }' ios/shorebird_releases.txt)
[ -n "$wanted" ] || die "${version} is not in ios/shorebird_releases.txt. Add the Xcode it was released with."
current=$(xcodebuild -version | awk 'NR == 1 { print $2 }')
[ "$current" = "$wanted" ] ||
  die "${version} was released with Xcode ${wanted}; this Mac has ${current}. Select ${wanted} (xcode-select)."

# Checked now: otherwise Shorebird reports "native changes" after the build.
length=$(awk -v v="$version" '$1 == v { print $3 }' ios/shorebird_releases.txt)
here=$(pwd -P)
[ -z "$length" ] || [ "${#here}" -eq "$length" ] ||
  die "${version} was built in a folder whose path is ${length} characters long; this one is ${#here}. Patch from the release's folder."

# Users get exactly what is built here, so it must be what is on master.
git fetch --quiet origin master
dirty=$(git status --porcelain -- lib ios android assets third_party pubspec.yaml pubspec.lock shorebird.yaml)
if [ "$mode" = "--publish" ]; then
  [ -z "$dirty" ] || die "Uncommitted changes in app files:"$'\n'"${dirty}"
  [ "$(git rev-parse HEAD)" = "$(git rev-parse origin/master)" ] ||
    die "Publish from an up-to-date master (this checkout is $(git rev-parse --short HEAD))."
fi

args=(
  --release-version="$version"
  -t lib/main_prod.dart
  --build-name="${version%+*}"
  --build-number="${version#*+}"
  # A patch carries only compiled Dart, so no signed .ipa is needed.
  --no-codesign
  --track=staging
)
[ "$mode" = "--publish" ] || args+=(--dry-run)

# Never add --allow-native-diffs or --allow-asset-diffs: a patch can't carry
# native code or assets.
"$shorebird" patch ios "${args[@]}"
git diff --exit-code -- pubspec.lock ios/Podfile.lock
