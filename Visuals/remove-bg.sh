#!/usr/bin/env bash
# شيل خلفية صورة أو مجلد صور كامل
# الاستخدام: bash remove-bg.sh photo.jpg   أو   bash remove-bg.sh images/
set -e

TARGET="${1:-photo.jpg}"

pip install --quiet rembg onnxruntime

if [ -d "$TARGET" ]; then
  mkdir -p output
  rembg p "$TARGET" output
  echo "تم: مجلد output"
else
  OUT="${TARGET%.*}.png"
  rembg i "$TARGET" "$OUT"
  echo "تم: $OUT"
fi
