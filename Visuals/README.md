# Visuals: الصور

## الأدوات

- **ComfyUI**: توليد صور بالذكاء الاصطناعي، وبتديك تحكم كامل في كل خطوة. https://github.com/comfyanonymous/ComfyUI
- **Stable Diffusion WebUI**: نفس التوليد بس بواجهة أبسط لو انت لسه بتبدأ.
  https://github.com/AUTOMATIC1111/stable-diffusion-webui
- **rembg**: بتشيل خلفية الصورة وتخليها شفافة. https://github.com/danielgatis/rembg
- **GIMP**: تعديل الصور، بديل فوتوشوب. https://www.gimp.org
- **Inkscape**: رسم الفيكتور والشعارات. https://inkscape.org
- **Krita**: رسم رقمي. https://krita.org

## القوالب الجاهزة

- `remove-bg.sh`: شيل خلفية صورة أو مجلد صور كامل.

## التشغيل

```bash
bash remove-bg.sh photo.jpg
bash remove-bg.sh images/
```

## نصيحة

ComfyUI و Stable Diffusion محتاجين كارت شاشة. لو جهازك ضعيف، استخدم أي خدمة مجانية للتوليد، وبعدها rembg و GIMP شغالين على أي جهاز عادي.
