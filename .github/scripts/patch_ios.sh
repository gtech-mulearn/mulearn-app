#!/usr/bin/env bash
# Patches the iOS app, on a Mac or in Actions (patch-ios.yml).
#
#   bash .github/scripts/patch_ios.sh <release-version>             # dry run
#   bash .github/scripts/patch_ios.sh <release-version> --publish   # to staging
#
# A dry run uploads nothing. --publish sends the patch to the `staging` track:
# no user gets it until it is promoted (patch_control.sh, or the "Patch
# (promote or roll back)" workflow). A patch needs the Xcode its release was
# built with and a checkout path of the same length (ios_release_record.sh):
# releases built on a Mac are patched from that Mac's folder, releases built
# by release.yml are patched by patch-ios.yml.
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

# shorebird.yaml's `assets:` limits need 1.6.159: 1.6.157 and older reject
# the key, and 1.6.158 ignores the limits.
min_cli=1.6.159
cli_banner=$("$shorebird" --version 2>&1 || true)
cli=$(printf '%s\n' "$cli_banner" |
  sed -nE 's/^Shorebird ([0-9]+\.[0-9]+\.[0-9]+).*/\1/p' | head -n 1 || true)
[ -n "$cli" ] ||
  die "Couldn't read the version from \`shorebird --version\`, which said: $cli_banner"
IFS=. read -r have_major have_minor have_patch <<<"$cli"
IFS=. read -r min_major min_minor min_patch <<<"$min_cli"
(( have_major > min_major ||
  (have_major == min_major && (have_minor > min_minor ||
    (have_minor == min_minor && have_patch >= min_patch))) )) ||
  die "Shorebird $cli is too old; this app needs ${min_cli} or newer. Run: shorebird upgrade"

record=$(bash .github/scripts/ios_release_record.sh "$version")
wanted=$(awk '{ print $2 }' <<<"$record")
current=$(xcodebuild -version | awk 'NR == 1 { print $2 }')
[ "$current" = "$wanted" ] ||
  die "${version} was released with Xcode ${wanted}; this machine has ${current}. Select ${wanted} (xcode-select)."

# Checked now: otherwise Shorebird reports "native changes" after the build.
# Releases built by CI can only be patched by CI (Actions → Patch (iOS)):
# the runner's checkout path differs from any Mac folder.
length=$(awk '{ print $3 }' <<<"$record")
here=$(pwd -P)
[ -z "$length" ] || [ "${#here}" -eq "$length" ] ||
  die "${version} was built in a folder whose path is ${length} characters long; this one is ${#here}. Patch from the release's folder (or, for a release built by CI, with Actions → Patch (iOS))."

# A different CocoaPods also shows up as "native changes".
pods=$(awk '/^COCOAPODS:/ { print $2 }' ios/Podfile.lock)
have_pods=$(LANG=${LANG:-en_US.UTF-8} pod --version 2>/dev/null | tail -n 1 || true)
[ -z "$pods" ] || [ "$have_pods" = "$pods" ] ||
  die "ios/Podfile.lock was made with CocoaPods ${pods}; this machine has ${have_pods:-none}. Install ${pods} (gem install cocoapods -v ${pods})."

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
  # A patch carries compiled Dart and changed Flutter assets, never native
  # code, so no signed .ipa is needed.
  --no-codesign
  --track=staging
)
[ "$mode" = "--publish" ] || args+=(--dry-run)

# Never add --allow-native-diffs or --allow-asset-diffs. A patch can't carry
# native code. It carries changed Flutter assets only on releases built with
# Flutter 3.50.2 or newer; the flag would just hide the ones it
# can't carry, so the patch would ship without them.
"$shorebird" patch ios "${args[@]}"
git diff --exit-code -- pubspec.lock ios/Podfile.lock
