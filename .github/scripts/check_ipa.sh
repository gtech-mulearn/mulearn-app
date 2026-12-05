#!/usr/bin/env bash
# Checks a signed App Store .ipa before it is published.
#
#   bash .github/scripts/check_ipa.sh <file.ipa> <version> <build-number>
#
# Fails unless the app inside is org.mulearn.app at that version and build,
# is signed by team ZBXJU7MNW3 with an Apple Distribution certificate, and
# carries the production push and Sign in with Apple entitlements. A wrong
# entitlement is only caught by App Store review otherwise, or not at all
# (push quietly never arrives).
set -euo pipefail
source "$(dirname "$0")/lib.sh"

ipa=${1:-}
want_version=${2:-}
want_build=${3:-}
[ -f "$ipa" ] && [ -n "$want_version" ] && [ -n "$want_build" ] ||
  die "Usage: check_ipa.sh <file.ipa> <version> <build-number>"

work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
unzip -q "$ipa" -d "$work"
app=$(find "$work/Payload" -maxdepth 1 -name '*.app' -type d | head -n 1)
[ -n "$app" ] || die "${ipa} has no Payload/*.app."

info() { /usr/libexec/PlistBuddy -c "Print :$1" "$app/Info.plist" 2>/dev/null || true; }
[ "$(info CFBundleIdentifier)" = "org.mulearn.app" ] ||
  die "Bundle id is '$(info CFBundleIdentifier)', not org.mulearn.app."
[ "$(info CFBundleShortVersionString)" = "$want_version" ] ||
  die "Version is '$(info CFBundleShortVersionString)', expected ${want_version}."
[ "$(info CFBundleVersion)" = "$want_build" ] ||
  die "Build number is '$(info CFBundleVersion)', expected ${want_build}."

ents="$work/entitlements.plist"
codesign -d --entitlements - --xml "$app" >"$ents" 2>/dev/null ||
  die "Couldn't read the app's signature; it may be unsigned."
ent() { /usr/libexec/PlistBuddy -c "Print :$1" "$ents" 2>/dev/null || true; }
[ "$(ent com.apple.developer.team-identifier)" = "ZBXJU7MNW3" ] ||
  die "Signed for team '$(ent com.apple.developer.team-identifier)', not ZBXJU7MNW3."
[ "$(ent aps-environment)" = "production" ] ||
  die "aps-environment is '$(ent aps-environment)', not production: push would not reach App Store installs."
[ -n "$(ent com.apple.developer.applesignin)" ] ||
  die "The Sign in with Apple entitlement is missing."
[ "$(ent get-task-allow)" != "true" ] ||
  die "get-task-allow is true: this is a development build, not an App Store one."

# The signature must still match every file, frameworks included.
codesign --verify --deep --strict "$app" ||
  die "The app or its bundled code has an invalid signature."
signature=$(codesign -dvv "$app" 2>&1)
authority=$(awk -F= '/^Authority=/ { print $2; exit }' <<<"$signature")
[[ $authority == "Apple Distribution:"* ]] ||
  die "Signed by '${authority}', not an Apple Distribution certificate."

echo "OK: $(basename "$ipa") is org.mulearn.app ${want_version} (${want_build}), signed by ${authority}, with production push and Sign in with Apple."
