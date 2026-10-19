#!/bin/bash
# Renderiza las slides a PNG 2160x2700 (2x de 1080x1350) y la historia a 2160x3840.
# Uso:  bash render.sh            -> todas
#       bash render.sh s1 s3      -> solo esas
set -e
D="$(cd "$(dirname "$0")" && pwd)"
OUT="$D/../final"; mkdir -p "$OUT"
CHROME="/Applications/Google Chrome.app/Contents/MacOS/Google Chrome"
FILES=${@:-s1 s2 s3 s4 s5 s6 s7 h1}
for n in $FILES; do
  if [ "$n" = "h1" ]; then SIZE=1080,1920; else SIZE=1080,1350; fi
  "$CHROME" --headless --disable-gpu --hide-scrollbars \
    --force-device-scale-factor=2 --window-size=$SIZE \
    --virtual-time-budget=12000 \
    --screenshot="$OUT/$n.png" "file://$D/$n.html" 2>/dev/null
  echo "$n.png listo"
done
