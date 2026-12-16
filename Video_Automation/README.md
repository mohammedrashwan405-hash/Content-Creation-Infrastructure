# Video_Automation: الفيديو

## الأدوات

- **FFmpeg**: العمود الفقري: قص، دمج، ضغط، حرق ترجمة، سحب صوت. https://github.com/FFmpeg/FFmpeg
- **MoviePy**: مونتاج بالكود، تقدر تعمل بيه حاجات متكررة مرة واحدة بسكريبت. https://github.com/Zulko/moviepy
- **auto-editor**: بتشيل السكتات والصمت من الفيديو لوحدها. https://github.com/WyattBlue/auto-editor
- **LosslessCut**: قص سريع جداً من غير ما تخسر جودة. https://github.com/mifi/lossless-cut
- **yt-dlp**: تحميل فيديو أو صوت من مصدر مسموح ليك. https://github.com/yt-dlp/yt-dlp

## القوالب الجاهزة

- `make-video.sh`: يحوّل مجلد صور مع ملف صوت لفيديو رأسي جاهز للنشر.
- `subtitles.sh`: يطلّع ترجمة من الفيديو ويحرقها عليه.

## التشغيل

```bash
# صور في مجلد images والصوت voice.wav
bash make-video.sh voice.wav final.mp4

# ترجمة عربي محروقة على الفيديو
bash subtitles.sh final.mp4
```

## نصيحة

لو الفيديو طلع تقيل، قلّل الجودة: غيّر `-crf 23` لـ `-crf 28`. ولو عايز الفيديو أفقي، غيّر المقاسات من `1080:1920` لـ `1920:1080`.
