#!/usr/bin/env bash
# تحويل تسجيل صوتي لنص مكتوب
# الاستخدام: bash transcribe.sh voice.wav
set -e

AUDIO_FILE="${1:-voice.wav}"

pip install --quiet faster-whisper

python3 - "$AUDIO_FILE" <<'PY'
import sys
from faster_whisper import WhisperModel

audio_file = sys.argv[1]
# small = خفيف وسريع. لو عايز دقة أعلى استخدم medium (أبطأ وأكبر)
model = WhisperModel("small", compute_type="int8")
segments, info = model.transcribe(audio_file, language="ar")

with open("transcript.txt", "w", encoding="utf-8") as f:
    for s in segments:
        f.write(s.text.strip() + "\n")

print("تم: transcript.txt")
PY
