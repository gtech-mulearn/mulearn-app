#!/usr/bin/env bash
# CI only: makes `pod` the CocoaPods version that ios/Podfile.lock was made
# with (its COCOAPODS: line), installing it if the runner has another one.
# A release and its patches must use the same CocoaPods: a different version
# can change the native build, and Shorebird then refuses a Dart-only patch.
# On a Mac, install that version yourself; patch_ios.sh checks it.
set -euo pipefail
source "$(dirname "$0")/lib.sh"
cd "$(dirname "$0")/../.."

export LANG=${LANG:-en_US.UTF-8}
want=$(awk '/^COCOAPODS:/ { print $2 }' ios/Podfile.lock)
[ -n "$want" ] || die "ios/Podfile.lock has no COCOAPODS: line."

pod_version() { pod --version 2>/dev/null | tail -n 1 || true; }

have=$(pod_version)
if [ "$have" = "$want" ]; then
  echo "CocoaPods ${have}, as in ios/Podfile.lock."
  exit 0
fi

echo "CocoaPods is ${have:-not installed}; installing ${want} to match ios/Podfile.lock."
gem_cmd=(gem)
[ -w "$(gem environment gemdir)" ] || gem_cmd=(sudo gem)
# Only one version may stay installed: `pod` runs the newest one present.
"${gem_cmd[@]}" uninstall cocoapods --all --executables --ignore-dependencies >/dev/null 2>&1 || true
"${gem_cmd[@]}" install cocoapods -v "$want" --no-document ||
  die "Couldn't install CocoaPods ${want}; see the gem output above."
hash -r

have=$(pod_version)
[ "$have" = "$want" ] ||
  die "pod is ${have:-missing} after installing CocoaPods ${want} ($(command -v pod || echo 'not on PATH'))."
echo "CocoaPods ${have}, as in ios/Podfile.lock."
