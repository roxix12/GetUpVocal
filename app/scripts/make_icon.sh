#!/bin/sh
# Rebuild app/Resources/AppIcon.icns from the logo source app/Resources/AppIcon.svg.
# Usage (from the repo root): sh app/scripts/make_icon.sh
# Needs Google Chrome (renders the SVG with its gradients and shadow), sips and iconutil.
set -eu
ROOT="$(cd "$(dirname "$0")/../.." && pwd)"
SVG="$ROOT/app/Resources/AppIcon.svg"
OUT="$ROOT/app/Resources/AppIcon.icns"
CHROME="/Applications/Google Chrome.app/Contents/MacOS/Google Chrome"
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT
cp "$SVG" "$TMP/icon.svg"
printf '<!doctype html><style>html,body{margin:0;background:transparent}img{display:block;width:1024px;height:1024px}</style><img src="icon.svg">' > "$TMP/page.html"
"$CHROME" --headless=new --disable-gpu --hide-scrollbars --force-device-scale-factor=1 \
  --default-background-color=00000000 --window-size=1024,1024 \
  --screenshot="$TMP/icon_1024.png" "file://$TMP/page.html" >/dev/null 2>&1
mkdir "$TMP/AppIcon.iconset"
for s in 16 32 128 256 512; do
  sips -z "$s" "$s" "$TMP/icon_1024.png" --out "$TMP/AppIcon.iconset/icon_${s}x${s}.png" >/dev/null
  d=$((s * 2))
  sips -z "$d" "$d" "$TMP/icon_1024.png" --out "$TMP/AppIcon.iconset/icon_${s}x${s}@2x.png" >/dev/null
done
iconutil -c icns "$TMP/AppIcon.iconset" -o "$OUT"
echo "wrote $OUT"
