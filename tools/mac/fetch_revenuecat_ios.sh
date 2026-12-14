#!/bin/bash
# Downloads RevenueCat.xcframework (purchases-ios release asset) into the extension's third_party folder.
# The iOS build compiles against its Objective-C headers only; the game links RevenueCat from CocoaPods
# (pod 'RevenueCat' in the extension's iOS injection), so keep both on the same version.
set -euo pipefail
VERSION="${1:-5.107.0}"
HERE="$(cd "$(dirname "$0")" && pwd)"
TP="$HERE/../../source/RevenueCat_gml/extensions/GMRevenueCat/source/third_party"
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT
URL="https://github.com/RevenueCat/purchases-ios/releases/download/$VERSION/RevenueCat.xcframework.zip"
echo "Downloading $URL"
curl -fL --retry 3 -o "$TMP/rc.zip" "$URL"
unzip -q "$TMP/rc.zip" -d "$TMP/x"
SRC="$(find "$TMP/x" -maxdepth 3 -type d -name RevenueCat.xcframework | head -1)"
[ -n "$SRC" ] || { echo "RevenueCat.xcframework not found in the zip" >&2; exit 1; }
rm -rf "$TP/RevenueCat.xcframework"
cp -R "$SRC" "$TP/RevenueCat.xcframework"
echo "RevenueCat $VERSION -> $TP/RevenueCat.xcframework"
