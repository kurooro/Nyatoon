#!/usr/bin/env bash
set -euo pipefail

bundle=$1
output=$2
: "${VERSION:?}" "${SPARKLE_FEED_URL:?}" "${SPARKLE_PRIVATE_KEY:?}"
: "${MACOS_CERTIFICATE_P12:?}" "${MACOS_SIGNING_IDENTITY:?}" "${APPLE_TEAM_ID:?}"
: "${MACOS_CERTIFICATE_PASSWORD?}" "${APPLE_ID:?}" "${APPLE_APP_PASSWORD:?}"

download_prefix=$(python3 - "$SPARKLE_FEED_URL" <<'PY'
import sys
from urllib.parse import urlsplit

url = urlsplit(sys.argv[1])
if (url.scheme != 'https' or not url.hostname or url.hostname == 'anima-vost.duckdns.org'
        or url.username or url.password
        or url.query or url.fragment or not url.path.endswith('/appcast.xml')):
    sys.exit('SPARKLE_FEED_URL doit être une URL HTTPS externe à Crunchyflix et terminée par /appcast.xml.')
print(sys.argv[1].removesuffix('appcast.xml'))
PY
)

umask 077
work=$(mktemp -d "${RUNNER_TEMP:-${TMPDIR:-/tmp}}/kanim-sign.XXXXXXXX")
keychain="$work/release.keychain-db"
previous_keychain=$(security default-keychain -d user | tr -d '"' | sed 's/^[[:space:]]*//')
cleanup() {
  security default-keychain -d user -s "$previous_keychain" >/dev/null 2>&1 || true
  security delete-keychain "$keychain" >/dev/null 2>&1 || true
  rm -f "$work/certificate.p12" "$work/sparkle.key" "$work/Sparkle.tar.xz" "$work/notarize.zip"
}
trap cleanup EXIT

sparkle_version=2.10.1
curl --fail --silent --show-error --location \
  "https://github.com/sparkle-project/Sparkle/releases/download/$sparkle_version/Sparkle-$sparkle_version.tar.xz" \
  -o "$work/Sparkle.tar.xz"
printf '%s  %s\n' 1a856d2a9edb8e628de88121d7be04cf0e2167f8641650b78fca00b14244cf27 \
  "$work/Sparkle.tar.xz" | shasum -a 256 -c
tar -xJf "$work/Sparkle.tar.xz" -C "$work" bin

keychain_password=$(openssl rand -hex 24)
security create-keychain -p "$keychain_password" "$keychain"
security set-keychain-settings -lut 3600 "$keychain"
security unlock-keychain -p "$keychain_password" "$keychain"
security default-keychain -d user -s "$keychain"
printf '%s' "$MACOS_CERTIFICATE_P12" | base64 -D > "$work/certificate.p12"
security import "$work/certificate.p12" -k "$keychain" -P "$MACOS_CERTIFICATE_PASSWORD" -T /usr/bin/codesign
security set-key-partition-list -S apple-tool:,apple:,codesign: -s -k "$keychain_password" "$keychain"

printf '%s\n' "$SPARKLE_PRIVATE_KEY" > "$work/sparkle.key"
"$work/bin/generate_keys" --account kanim-release -f "$work/sparkle.key" >/dev/null
public_key=$("$work/bin/generate_keys" --account kanim-release -p)

plist="$bundle/Contents/Info.plist"
plutil -insert SUFeedURL -string "$SPARKLE_FEED_URL" "$plist"
plutil -insert SUPublicEDKey -string "$public_key" "$plist"
plutil -insert SUVerifyUpdateBeforeExtraction -bool YES "$plist"
plutil -insert SURequireSignedFeed -bool YES "$plist"
plutil -insert SUSignedFeedFailureExpirationInterval -integer 0 "$plist"
plutil -insert SUEnableAutomaticChecks -bool YES "$plist"

sign=(codesign --force --timestamp --options runtime --sign "$MACOS_SIGNING_IDENTITY" --keychain "$keychain")
# Le helper V8 est le seul exécutable de Nyanim autorisé à compiler du code à la volée.
"${sign[@]}" --entitlements macos/Runner/Node.entitlements "$bundle/Contents/Helpers/nyanim-node-arm64"
while IFS= read -r -d '' binary; do
  "${sign[@]}" "$binary"
done < <(find "$bundle/Contents/Resources/nyanim-streamer" -type f \( -name '*.node' -o -name '*.dylib' \) -print0)
# Du code le plus profond (dylibs et exécutables d'aide) vers les bundles.
while IFS= read -r -d '' binary; do
  if file -b "$binary" | grep -q '^Mach-O'; then
    "${sign[@]}" --preserve-metadata=entitlements "$binary"
  fi
done < <(find "$bundle/Contents/Frameworks" -type f -print0)
while IFS= read -r -d '' nested; do
  "${sign[@]}" --preserve-metadata=entitlements "$nested"
done < <(find "$bundle/Contents/Frameworks" -depth -type d \( -name '*.framework' -o -name '*.xpc' -o -name '*.app' \) -print0)
"${sign[@]}" --entitlements macos/Runner/Release.entitlements "$bundle"
codesign --verify --deep --strict --verbose=2 "$bundle"

ditto -c -k --sequesterRsrc --keepParent "$bundle" "$work/notarize.zip"
xcrun notarytool submit "$work/notarize.zip" --wait --timeout 20m \
  --apple-id "$APPLE_ID" --team-id "$APPLE_TEAM_ID" --password "$APPLE_APP_PASSWORD"
xcrun stapler staple "$bundle"
xcrun stapler validate "$bundle"
spctl --assess --type execute --verbose=2 "$bundle"

mkdir -p "$output"
ditto -c -k --sequesterRsrc --keepParent "$bundle" "$output/Nyanim-$VERSION-macOS.zip"
"$work/bin/generate_appcast" --ed-key-file "$work/sparkle.key" --maximum-deltas 0 \
  --download-url-prefix "$download_prefix" -o "$output/appcast.xml" "$output"
"$work/bin/sign_update" --verify --ed-key-file "$work/sparkle.key" "$output/appcast.xml"
