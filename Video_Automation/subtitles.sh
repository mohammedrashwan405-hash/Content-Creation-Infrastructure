#!/usr/bin/env bash
# ترجمة تلقائية + حرقها على الفيديو
# الاستخدام: bash subtitles.sh final.mp4
set -e

VIDEO="${1:-final.mp4}"
SRT="subs.srt"
OUT="${VIDEO%.*}-sub.mp4"

pip install --quiet faster-whisper

python3 - "$VIDEO" "$SRT" <<'PY'
import sys
from faster_whisper import WhisperModel

video_file, srt_file = sys.argv[1], sys.argv[2]
model = WhisperModel("small", compute_type="int8")
segments, info = model.transcribe(video_file, language="ar")

def stamp(t):
    h, rem = divmod(int(t), 3600)
    m, s = divmod(rem, 60)
    ms = int((t - int(t)) * 1000)
    return f"{h:02d}:{m:02d}:{s:02d},{ms:03d}"

with open(srt_file, "w", encoding="utf-8") as f:
    for i, seg in enumerate(segments, 1):
        f.write(f"{i}\n{stamp(seg.start)} --> {stamp(seg.end)}\n{seg.text.strip()}\n\n")

print(f"تم: {srt_file}")
PY

ffmpeg -y -i "$VIDEO" -vf "subtitles=$SRT" -c:a copy "$OUT"
echo "تم: $OUT"
