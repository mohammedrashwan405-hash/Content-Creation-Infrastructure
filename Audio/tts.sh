#!/usr/bin/env bash
# تحويل نص مكتوب لتعليق صوتي بـ Kokoro
# الاستخدام: bash tts.sh script.txt voice.wav
set -e

TEXT_FILE="${1:-script.txt}"
OUT_FILE="${2:-voice.wav}"

pip install --quiet kokoro soundfile

python3 - "$TEXT_FILE" "$OUT_FILE" <<'PY'
import sys
import numpy as np
import soundfile as sf
from kokoro import KPipeline

text_file, out_file = sys.argv[1], sys.argv[2]
text = open(text_file, encoding="utf-8").read().strip()

# lang_code="a" للإنجليزي الأمريكي. للعربي شوف صفحة الأداة، اللغات بتزيد مع التحديثات.
pipeline = KPipeline(lang_code="a")

parts = []
for _, _, audio in pipeline(text, voice="af_heart", speed=1.0):
    parts.append(audio)

sf.write(out_file, np.concatenate(parts), 24000)
print(f"تم: {out_file}")
PY
