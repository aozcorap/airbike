# Querformat-Bilder für die App-Store-Suche (3:2, 1920x1280), Stand 03.12.2026.
# Eingabe: 1206x2622-Store-Originale aus Version 1.0 in einem Ordner 'orig' neben diesem Skript,
# Namen 1_plan.png ... 5_fortschritt.png. Ausgabe: ../querformat-N.jpg (im Ordner 'querformat').
# Der Ordner 'orig' liegt nicht im Repo. Start: cd Store - Apple und Google/app-store/querformat/orig && python3 ../querformat.py
from PIL import Image, ImageDraw, ImageFont
W, H = 1920, 1280
bold = "/System/Library/Fonts/Supplemental/Arial Black.ttf"
reg = "/System/Library/Fonts/Supplemental/Arial Bold.ttf"
MAXW = 1040
def fit(path, text, start, minsize=40):
    s = start
    while s > minsize:
        f = ImageFont.truetype(path, s)
        if f.getlength(text) <= MAXW:
            return f
        s -= 2
    return ImageFont.truetype(path, minsize)
items = [
    ("1_plan.png", "DEIN PLAN BIS ZUM KAMPF", "Woche für Woche, mit Phasen und Belastung"),
    ("2_einheit.png", "SPRINTS MIT WATT-ZIEL", "Jede Einheit zeigt dir Schritt für Schritt, was zu tun ist"),
    ("3_timer.png", "DER TIMER FÜHRT DICH", "Runde, Pause und dein Watt-Ziel auf einen Blick"),
    ("4_fitnesstest.png", "DREI SPRINTS. EIN TEST-WATT.", "Daraus berechnet die App alle Watt-Ziele"),
    ("5_fortschritt.png", "DEIN FORTSCHRITT", "Erledigte Einheiten und dein Test-Watt auf einen Blick"),
]
for i, (src, head, sub) in enumerate(items, start=1):
    bg = Image.new("RGB", (W, H), (10, 10, 14))
    d = ImageDraw.Draw(bg)
    for y in range(0, 500):
        a = max(0, 1 - y / 500) * 40
        d.line([(0, y), (W, y)], fill=(int(10 + a), 10, 14))
    phone = Image.open(src).convert("RGB")
    ph_h = 1000
    ph_w = int(phone.width * ph_h / phone.height)
    phone = phone.resize((ph_w, ph_h), Image.LANCZOS)
    bg.paste(phone, (W - ph_w - 110, (H - ph_h) // 2))
    fh = fit(bold, head, 96)
    fs = fit(reg, sub, 46)
    d.text((120, 330), "NONSTOP BOXING", font=ImageFont.truetype(reg, 44), fill=(255, 45, 70))
    d.text((120, 400), head, font=fh, fill=(245, 245, 247))
    d.text((120, 400 + fh.size + 50), sub, font=fs, fill=(160, 166, 180))
    bg.save("../querformat-%d.jpg" % i, "JPEG", quality=90)
    print(i, fh.size, fs.size)
