#!/usr/bin/env bash
# صور + صوت = فيديو رأسي جاهز للنشر
# الاستخدام: bash make-video.sh voice.wav final.mp4
# لازم يكون فيه مجلد اسمه images وفيه صور jpg أو png
set -e

AUDIO="${1:-voice.wav}"
OUT="${2:-final.mp4}"
IMAGES_DIR="${3:-images}"

if [ ! -d "$IMAGES_DIR" ]; then
  echo "مفيش مجلد $IMAGES_DIR: حط الصور جواه الأول"
  exit 1
fi

ffmpeg -y \
  -framerate 1/5 -pattern_type glob -i "$IMAGES_DIR/*.jpg" \
  -i "$AUDIO" \
  -c:v libx264 -pix_fmt yuv420p -crf 23 \
  -vf "scale=1080:1920:force_original_aspect_ratio=decrease,pad=1080:1920:(ow-iw)/2:(oh-ih)/2,format=yuv420p" \
  -c:a aac -b:a 192k \
  -shortest "$OUT"

echo "تم: $OUT"
