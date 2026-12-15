# Tarjeta de marca 1080x1350 (4:5) para redes: el Globo, un título en Gilda de dos renglones, un
# subtítulo y hasta 7 filas "día · actividad · hora y lugar", sobre el verde de la marca.
# Uso, desde la raíz del repo:
#   python3 -I docs/marca/redes/gen_tarjeta_agenda.py "$PWD" docs/marca/redes/agenda.json salida.png
# agenda.json: {"titulo": ["renglón 1", "renglón 2"], "subtitulo": "...", "filas": [["lun 14", "Actividad",
# "19:00 · Lugar"], ...], "pie": "..."}. Publicaciones 08 a 10 (dic 2026).
import json, sys
from PIL import Image, ImageDraw, ImageFont

ROOT = sys.argv[1]
SPEC = json.load(open(sys.argv[2], encoding='utf8'))
OUT = sys.argv[3]
F = ROOT + '/Tequis Magico/Tequis Magico/Fonts/'
W, H = 1080, 1350
BG = (56, 73, 42)        # --green #38492a
INK = (238, 237, 234)    # --bg #eeedea
SOFT = (196, 204, 186)   # texto secundario sobre verde

gilda = lambda s: ImageFont.truetype(F + 'GildaDisplay-Regular.ttf', s)
outfit = lambda s, w='Regular': ImageFont.truetype(F + f'Outfit-{w}.ttf', s)

im = Image.new('RGB', (W, H), BG)
d = ImageDraw.Draw(im)

# Globo: del ícono verde (mismo fondo), recortado al globo.
icon = Image.open(ROOT + '/web/public/logo/icono-verde-1024.png').convert('RGB')
bbox_src = icon.copy()
# recorte: busca píxeles que no son el verde de fondo
px = bbox_src.load()
bgc = px[5, 5]
xs, ys = [], []
for y in range(0, 1024, 4):
    for x in range(0, 1024, 4):
        p = px[x, y]
        if sum(abs(p[i] - bgc[i]) for i in range(3)) > 40:
            xs.append(x); ys.append(y)
crop = icon.crop((min(xs) - 8, min(ys) - 8, max(xs) + 8, max(ys) + 8))
gh = 150
gw = round(crop.width * gh / crop.height)
crop = crop.resize((gw, gh), Image.LANCZOS)
# pega sobre el fondo de la tarjeta (el ícono ya es verde; iguala el tono)
mask = Image.new('L', crop.size, 0)
cp = crop.load(); mp = mask.load()
for y in range(crop.height):
    for x in range(crop.width):
        p = cp[x, y]
        mp[x, y] = 0 if sum(abs(p[i] - bgc[i]) for i in range(3)) < 30 else 255
im.paste(crop, ((W - gw) // 2, 64), mask)

def center(text, font, y, fill):
    w = d.textlength(text, font=font)
    d.text(((W - w) / 2, y), text, font=font, fill=fill)

center(SPEC['titulo'][0], gilda(78), 236, INK)
center(SPEC['titulo'][1], gilda(78), 322, INK)
center(SPEC['subtitulo'], outfit(32), 432, SOFT)

rows = SPEC['filas']
x0, xa = 96, 266
y = 516
maxw = W - 96 - xa
for day, act, det in rows:
    size = 34
    while d.textlength(act, font=outfit(size, 'Medium')) > maxw:
        size -= 1
    d.text((x0, y + 2), day, font=outfit(32, 'SemiBold'), fill=SOFT)
    d.text((xa, y), act, font=outfit(size, 'Medium'), fill=INK)
    d.text((xa, y + 46), det, font=outfit(28), fill=SOFT)
    y += 98

center(SPEC['pie'], outfit(30), 1226, SOFT)
center('Tequis Mágico', outfit(34, 'Medium'), 1270, INK)
im.save(OUT)
print('ok', OUT)
