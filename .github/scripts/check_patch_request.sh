#!/usr/bin/env bash
# Guards a Shorebird patch before anything is built.
#
#   bash .github/scripts/check_patch_request.sh <release-version> <git-ref>
#
# Checks that the release version looks like MAJOR.MINOR.PATCH+BUILD and that
# the patch is built from master: users only get code that was released there.
set -euo pipefail
source "$(dirname "$0")/lib.sh"

version=${1:-}
ref=${2:-}

[[ $version =~ ^[0-9]+\.[0-9]+\.[0-9]+\+[0-9]+$ ]] ||
  die "Release version '${version}' must look like MAJOR.MINOR.PATCH+BUILD (e.g. 1.1.1+5)."

[ "$ref" = "refs/heads/master" ] ||
  die "Patches are built from master only, not '${ref}'. Choose master in 'Use workflow from'."

echo "OK: patching ${version} from master."
