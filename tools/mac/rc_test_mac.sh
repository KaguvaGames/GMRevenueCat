#!/bin/bash
# Builds the RevenueCat demo with the Mac's Igor (VM) and runs its autotest in the logged-in desktop session.
#     bash rc_test_mac.sh
# Igor's .app signing fails over SSH (locked keychain), but the game data and the extension are built by then.
# On macOS the extension is a stub (RevenueCat has no desktop SDK): the autotest checks every call answers NotSupported.
set -u
REPO=$(cd "$(dirname "$0")/../.." && pwd)
YYP="$REPO/source/RevenueCat_gml/RevenueCat.yyp"
RT=$(ls -d /Users/Shared/GameMakerStudio2/Cache/runtimes/runtime-* | sort -V | tail -1)
IGOR="$RT/bin/igor/osx/arm64/Igor"
UF=$(dirname "$(ls -t "$HOME/Library/Application Support/GameMakerStudio2"/*/licence.plist | head -1)")
WORK="$REPO/_work_mac"; BIN="$WORK/bin"
rm -rf "$WORK/cache" "$WORK/temp" "$BIN"; mkdir -p "$BIN"

echo "building with $(basename "$RT") ..."
( cd "$WORK" && "$IGOR" -j=8 "--project=$YYP" --config=Default "--rp=$RT" "--uf=$UF" "--cache=$WORK/cache" "--temp=$WORK/temp" \
    "--of=$BIN/game.ios" "--tf=$BIN/game.zip" -r=VM -- mac PackageZip ) > "$WORK/igor.log" 2>&1
if [ ! -f "$BIN/game.zip" ] && [ ! -f "$BIN/assets/game.ios" ]; then echo "COMPILE FAILED"; grep -E "Error|error" "$WORK/igor.log" | head -20; tail -15 "$WORK/igor.log"; exit 1; fi
echo "build ok"
# Run it the way the IDE does: the stock YoYo Runner on the zip's assets/ folder (game.ios and the dylib side by side)
GAME="$BIN/zipx/assets"
( cd "$BIN" && rm -rf zipx && mkdir zipx && cd zipx && unzip -q ../game.zip )
xattr -cr "$GAME"
ls "$GAME" | grep -i dylib | sed 's/^/  /'

OUT="$WORK/out"; rm -rf "$OUT"; mkdir -p "$OUT"
SAVE="$HOME/Library/Application Support/com.yoyogames.macyoyorunner"
rm -f "$SAVE"/gmrevenuecat_autotest_*
open -n -W -a "$RT/mac/YoYo Runner.app" --env GMREVENUECAT_AUTOTEST=1 \
    --stdout "$OUT/runner.log" --stderr "$OUT/runner.log" --args -game "$GAME/game.ios" &
OPENPID=$!
T=0
while kill -0 $OPENPID 2>/dev/null && [ $T -lt 300 ]; do sleep 1; T=$((T + 1)); done
if kill -0 $OPENPID 2>/dev/null; then echo "TIMEOUT: killing"; pkill -f "game $GAME/game.ios"; fi
wait $OPENPID 2>/dev/null
cp "$SAVE"/gmrevenuecat_autotest_* "$OUT/" 2>/dev/null
grep -iE "error|exception" "$OUT/runner.log" | grep -v "^\[RevenueCat demo\]" | head -20
if [ -f "$OUT/gmrevenuecat_autotest_log.txt" ]; then grep -E "FAIL|done pass|autotest start" "$OUT/gmrevenuecat_autotest_log.txt"; else echo "no gmrevenuecat_autotest_log.txt (did the runner start? is someone logged in?)"; fi
