# Audio: الصوت والتعليق

## الأدوات

- **Whisper**: بتحوّل أي تسجيل صوتي لنص. https://github.com/openai/whisper
- **faster-whisper**: نفس الشغل بس أسرع وأخف. https://github.com/SYSTRAN/faster-whisper
- **Kokoro**: تعليق صوتي طبيعي من نص. https://github.com/hexgrad/kokoro
- **Piper**: تعليق صوتي سريع جداً، مناسب للأجهزة الضعيفة. https://github.com/OHF-Voice/piper1-gpl
- **RVC**: تحويل الصوت لصوت تاني بعد ما تسجّل دقيقة من الصوت المطلوب.
  https://github.com/RVC-Project/Retrieval-based-Voice-Conversion-WebUI

## القوالب الجاهزة

- `tts.sh`: تحويل نص مكتوب لملف صوتي بـ Kokoro.
- `transcribe.sh`: تحويل تسجيل صوتي لنص مكتوب بـ faster-whisper.

## التشغيل

```bash
bash tts.sh script.txt voice.wav
bash transcribe.sh voice.wav
```

## نصيحة

لو الصوت طلع سريع أو بطيء، غيّر `speed` في `tts.sh`. ولو الصوت مش واضح، جرّب صوت تاني من قائمة الأصوات في صفحة Kokoro.
