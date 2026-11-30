#!/usr/bin/env bash
# Promotes a Shorebird patch to all users, or rolls it back.
#
#   ACTION=promote|rollback PATCH_NUMBER=1 \
#   ANDROID_RELEASE=1.1.1+5 IOS_RELEASE=1.1.0+4 \
#     bash .github/scripts/patch_control.sh
#
# Leave ANDROID_RELEASE or IOS_RELEASE empty to leave that platform alone.
# Needs SHOREBIRD_TOKEN (or `shorebird login`). Run from the repo root, where
# shorebird.yaml names the apps: Android is the `prod` flavor; iOS has no
# flavors and uses the default app id.
set -euo pipefail
source "$(dirname "$0")/lib.sh"

action=${ACTION:-}
number=${PATCH_NUMBER:-}
android=${ANDROID_RELEASE:-}
ios=${IOS_RELEASE:-}

case "$action" in
  promote | rollback) ;;
  *) die "ACTION must be promote or rollback, not '${action}'." ;;
esac
[[ $number =~ ^[1-9][0-9]*$ ]] || die "Patch number '${number}' must be a whole number from 1."
[ -n "$android$ios" ] || die "Give an Android release, an iOS release, or both."

# Check every version before changing anything, so a typo in one can't leave
# the stores half done.
for version in "$android" "$ios"; do
  [[ -z $version || $version =~ ^[0-9]+\.[0-9]+\.[0-9]+\+[0-9]+$ ]] ||
    die "Release version '${version}' must look like MAJOR.MINOR.PATCH+BUILD."
done

# Both patches must exist before either is touched.
if [ -n "$android" ]; then
  shorebird patches info --release-version="$android" --patch-number="$number" --flavor prod
fi
if [ -n "$ios" ]; then
  shorebird patches info --release-version="$ios" --patch-number="$number"
fi

if [ -n "$android" ]; then
  echo "Android ${android}: ${action} patch ${number}"
  shorebird patches "$action" --release-version="$android" --patch-number="$number" --flavor prod
fi
if [ -n "$ios" ]; then
  echo "iOS ${ios}: ${action} patch ${number}"
  shorebird patches "$action" --release-version="$ios" --patch-number="$number"
fi
