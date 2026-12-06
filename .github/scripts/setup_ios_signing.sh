#!/usr/bin/env bash
# Loads the App Store signing identity on a macOS runner, and removes it again.
#
#   bash .github/scripts/setup_ios_signing.sh install
#   bash .github/scripts/setup_ios_signing.sh cleanup     # always run this last
#
# install reads, from the Production environment (docs/CI-CD.md, "iOS signing"):
#   IOS_DIST_CERT_P12          the CI Apple Distribution certificate + key, .p12, base64 on one line
#   IOS_DIST_CERT_PASSWORD     the .p12's password
#   IOS_PROVISIONING_PROFILE   the "muLearn App Store" profile, .mobileprovision, base64 on one line
#   IOS_KEYCHAIN_PASSWORD      any long random string; locks the temporary keychain
#
# It checks the profile before Xcode sees it (team, bundle id, App Store type,
# push and Sign in with Apple, the certificate is in it, not expired) so a
# wrong secret fails here with a clear message rather than deep in xcodebuild.
# Expiry within 30 days is a warning; past expiry is an error.
set -euo pipefail
source "$(dirname "$0")/lib.sh"

TEAM_ID=ZBXJU7MNW3
BUNDLE_ID=org.mulearn.app
PROFILE_NAME="muLearn App Store"
WARN_DAYS=30

tmp=${RUNNER_TEMP:-${TMPDIR:-/tmp}}
keychain="${tmp}/mulearn-signing.keychain-db"
p12="${tmp}/mulearn-dist.p12"
profile="${tmp}/mulearn.mobileprovision"
profile_dirs=(
  "$HOME/Library/MobileDevice/Provisioning Profiles"
  "$HOME/Library/Developer/Xcode/UserData/Provisioning Profiles"
)
uuid_file="${tmp}/mulearn-profile-uuid"

# Days from now until an ISO-8601 or OpenSSL-style date (negative = past).
days_left() {
  python3 - "$1" <<'PY'
import sys, datetime as dt
raw = sys.argv[1].strip()
for fmt in ("%Y-%m-%dT%H:%M:%SZ", "%b %d %H:%M:%S %Y %Z", "%b  %d %H:%M:%S %Y %Z"):
    try:
        when = dt.datetime.strptime(raw, fmt).replace(tzinfo=dt.timezone.utc)
        break
    except ValueError:
        pass
else:
    sys.exit(f"Can't read the date '{raw}'.")
print((when - dt.datetime.now(dt.timezone.utc)).days)
PY
}

check_expiry() { # <what> <date>
  local left
  left=$(days_left "$2")
  if [ "$left" -lt 0 ]; then
    die "The ${1} expired on ${2}. Make a new one (docs/CI-CD.md, 'iOS signing') and replace the secret."
  elif [ "$left" -le "$WARN_DAYS" ]; then
    echo "::warning::The ${1} expires in ${left} days (${2}). Renew it and replace the secret before then (docs/CI-CD.md, 'iOS signing')."
  else
    echo "The ${1} is valid for ${left} more days (${2})."
  fi
}

install() {
  local name
  for name in IOS_DIST_CERT_P12 IOS_DIST_CERT_PASSWORD IOS_PROVISIONING_PROFILE IOS_KEYCHAIN_PASSWORD; do
    [ -n "${!name:-}" ] || die "${name} is missing from the Production environment (docs/CI-CD.md, 'iOS signing')."
  done

  printf '%s' "$IOS_DIST_CERT_P12" | base64 --decode >"$p12" ||
    die "IOS_DIST_CERT_P12 is not valid base64."
  printf '%s' "$IOS_PROVISIONING_PROFILE" | base64 --decode >"$profile" ||
    die "IOS_PROVISIONING_PROFILE is not valid base64."

  # --- the profile ---------------------------------------------------------
  local plist="${tmp}/mulearn-profile.plist"
  security cms -D -i "$profile" >"$plist" 2>/dev/null ||
    die "IOS_PROVISIONING_PROFILE is not a provisioning profile."
  pval() { /usr/libexec/PlistBuddy -c "Print :$1" "$plist" 2>/dev/null || true; }

  [ "$(pval Name)" = "$PROFILE_NAME" ] ||
    die "The profile is named '$(pval Name)'; the project expects '${PROFILE_NAME}'."
  [ "$(pval TeamIdentifier:0)" = "$TEAM_ID" ] ||
    die "The profile belongs to team '$(pval TeamIdentifier:0)', not ${TEAM_ID}."
  [ "$(pval Entitlements:application-identifier)" = "${TEAM_ID}.${BUNDLE_ID}" ] ||
    die "The profile is for '$(pval Entitlements:application-identifier)', not ${TEAM_ID}.${BUNDLE_ID}."
  # Development and Ad Hoc profiles list devices; App Store profiles don't.
  [ -z "$(pval ProvisionedDevices)" ] ||
    die "The profile lists devices, so it isn't an App Store profile. Make an 'App Store Connect' distribution profile."
  [ "$(pval Entitlements:aps-environment)" = "production" ] ||
    die "The profile has no production push entitlement. Turn on Push Notifications for ${BUNDLE_ID}, then regenerate the profile."
  [ -n "$(pval Entitlements:com.apple.developer.applesignin)" ] ||
    die "The profile lacks Sign in with Apple. Turn it on for ${BUNDLE_ID}, then regenerate the profile."
  check_expiry "provisioning profile '${PROFILE_NAME}'" "$(plutil -extract ExpirationDate raw "$plist")"

  local uuid dir
  uuid=$(pval UUID)
  for dir in "${profile_dirs[@]}"; do
    mkdir -p "$dir"
    cp "$profile" "${dir}/${uuid}.mobileprovision"
  done
  echo "$uuid" >"$uuid_file"

  # --- the certificate -----------------------------------------------------
  security create-keychain -p "$IOS_KEYCHAIN_PASSWORD" "$keychain"
  # Locks again after 6 hours, never on sleep; a release takes well under that.
  security set-keychain-settings -lut 21600 "$keychain"
  security unlock-keychain -p "$IOS_KEYCHAIN_PASSWORD" "$keychain"
  security import "$p12" -k "$keychain" -f pkcs12 -P "$IOS_DIST_CERT_PASSWORD" \
    -T /usr/bin/codesign -T /usr/bin/security >/dev/null ||
    die "Couldn't import the .p12. Check IOS_DIST_CERT_PASSWORD."
  rm -f "$p12"
  # Lets codesign use the key without a prompt.
  security set-key-partition-list -S apple-tool:,apple:,codesign: -s \
    -k "$IOS_KEYCHAIN_PASSWORD" "$keychain" >/dev/null
  # Search this keychain first, keeping the runner's own.
  local existing
  existing=$(security list-keychains -d user | tr -d '"' | xargs)
  # shellcheck disable=SC2086 # one path per word
  security list-keychains -d user -s "$keychain" $existing

  local identity cert_pem cert_sha profile_shas
  identity=$(security find-identity -v -p codesigning "$keychain" |
    awk -F'"' -v t="(${TEAM_ID})" '/Apple Distribution/ && index($2, t) { print $2; exit }')
  [ -n "$identity" ] ||
    die "The .p12 holds no 'Apple Distribution' identity for team ${TEAM_ID} (it needs the private key too)."
  echo "Signing identity: ${identity}"

  cert_pem="${tmp}/mulearn-dist.pem"
  security find-certificate -c "$identity" -p "$keychain" >"$cert_pem"
  check_expiry "certificate '${identity}'" "$(openssl x509 -in "$cert_pem" -noout -enddate | cut -d= -f2)"

  # The profile must include this certificate, or signing fails late.
  cert_sha=$(openssl x509 -in "$cert_pem" -noout -fingerprint -sha1 | cut -d= -f2 | tr -d ':')
  profile_shas=$(python3 - "$plist" <<'PY2'
import hashlib, plistlib, sys
with open(sys.argv[1], "rb") as f:
    for der in plistlib.load(f).get("DeveloperCertificates", []):
        print(hashlib.sha1(der).hexdigest().upper())
PY2
)
  rm -f "$cert_pem" "$plist"
  grep -qx "$cert_sha" <<<"$profile_shas" ||
    die "The profile '${PROFILE_NAME}' doesn't include this certificate. Edit the profile, tick the CI certificate, download it again and replace IOS_PROVISIONING_PROFILE."
}

cleanup() {
  security delete-keychain "$keychain" 2>/dev/null || true
  if [ -f "$uuid_file" ]; then
    local uuid dir
    uuid=$(cat "$uuid_file")
    for dir in "${profile_dirs[@]}"; do rm -f "${dir}/${uuid}.mobileprovision"; done
  fi
  rm -f "$p12" "$profile" "$uuid_file" "${tmp}/mulearn-profile.plist" "${tmp}/mulearn-dist.pem"
}

case "${1:-}" in
  install) install ;;
  cleanup) cleanup ;;
  *) die "Usage: setup_ios_signing.sh install|cleanup" ;;
esac
