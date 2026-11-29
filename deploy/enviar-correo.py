#!/usr/bin/env python3
"""Manda UN correo de la campaña, tal como está escrito en
docs/negocio/campana-correos-mensajes.md, desde hola@tequismagico.com.

  python3 deploy/enviar-correo.py "La Biquette" --ver            # lo arma y lo deja en un .html para verlo
  python3 deploy/enviar-correo.py "La Biquette" --a yo@correo    # prueba a otra dirección
  python3 deploy/enviar-correo.py "La Biquette" --enviar         # al negocio
  ... --texto                                                    # sin diseño, solo texto

Llega como "Tequis Mágico <hola@tequismagico.com>". El correo lleva el mismo
contenido en dos versiones: texto simple y una con diseño ligero (una columna,
sin encabezado ni botones, para que siga pareciendo un correo y no un boletín).

En el texto del mensaje se pueden poner bloques, cada uno en su propio párrafo:

  [diagnóstico: labiquette.mx]          recuadro con lo que se revisó;
  + lo que está bien                    cada renglón empieza con + o con -
  - lo que está mal
  captura: http://sitio/pagina          a partir de aquí, los renglones pueden llevar evidencia:
  - [marca: texto tal cual] lo que...   el script abre esa página, busca el texto, lo encierra en
                                        ocre con su número y pone el recorte debajo del renglón
  - [título sin: Nombre] lo que...      comprueba que el <title> NO traiga ese texto
  - [imagen: deploy/.evidencia/x.jpg] lo que...   recorte ya marcado a mano (Instagram, Facebook:
                                        se toma en el Chrome con sesión). Su número debe ser el del renglón
                                        Si un texto ya no está en la página, NO manda nada.

  [captura: https://sitio | pie]        captura de esa página, tomada con Chrome al mandar

  [medidas: pie]                        cifras grandes en fila (va pegado a una captura)
  98 Rendimiento
  > Texto extra dentro del mismo recuadro (el portafolio).

  [enlace: https://sitio | Título | renglón chico]
                                        franja oscura aparte, con el enlace a la derecha

  [portafolio: https://sitio | Título | renglón | texto del botón]
  https://proyecto | Nombre | Tipo      muestrario oscuro: una captura chica por renglón y un botón

  [muestra]                             el bloque fijo de "nuestro trabajo", que se escribe una
                                        sola vez en el archivo de mensajes, entre ```muestra y ```

Y en los datos del mensaje, "- Página caída: dominio": el script entra al
dominio en ese momento. Si ya abre, NO manda nada. Si sigue caído, el recuadro
del diagnóstico lleva la fecha y la hora de la revisión. Igual con
"- Redirige a: https://www.dominio | accounts.google.com": si esa dirección ya
no manda a un destino que contenga ese texto, no manda nada. Y con
"- Contiene: https://dominio | TEXTO": si la página ya no trae ese texto, tampoco.

La contraseña del buzón NO va en el repo. Se lee de ~/.config/tequis/smtp.env
(o de las variables SMTP_USER / SMTP_PASS).

Después de mandar, anota la fecha en la bitácora de
docs/negocio/campana-correos-2026-11.md.
"""
import argparse, hashlib, html, imaplib, json, os, re, smtplib, socket, ssl, subprocess, sys, tempfile, time, urllib.request
from datetime import datetime
from email.message import EmailMessage
from email.utils import formataddr, formatdate, make_msgid
from pathlib import Path

REPO = Path(__file__).resolve().parent.parent
MENSAJES = REPO / 'docs/negocio/campana-correos-mensajes.md'
LOGO = REPO / 'web/public/logo/icono-verde-1024.png'
CHROME = '/Applications/Google Chrome.app/Contents/MacOS/Google Chrome'
MARCADA = REPO / 'deploy/captura-marcada.mjs'
NOMBRE = 'Tequis Mágico'
BUZON = 'hola@tequismagico.com'
MESES = 'enero febrero marzo abril mayo junio julio agosto septiembre octubre noviembre diciembre'.split()
# Colores de docs/marca/README.md
BOSQUE, HUESO, GRIS, ROSA, VERDE = '#1f2a1a', '#eeedea', '#5b6353', '#b4405f', '#38492a'
SALVIA, OCRE = '#a3ad94', '#d9a63e'
# Gilda y Outfit solo cargan en Apple Mail; Gmail usa las de respaldo.
SERIF = "'Gilda Display',Georgia,'Times New Roman',serif"
SANS = "'Outfit',-apple-system,BlinkMacSystemFont,'Segoe UI',Roboto,Helvetica,Arial,sans-serif"
P = f'margin:0 0 18px;font:16px/1.55 {SANS};color:{BOSQUE}'
CHICO = f'font:14px/1.45 {SANS};color:{GRIS}'


def mensaje(negocio):
    """Datos del negocio leídos del archivo de mensajes."""
    todo = MENSAJES.read_text(encoding='utf-8')
    fijo = re.search(r'^```muestra\n(.*?)\n```', todo, re.M | re.S)
    partes = re.split(r'^### ', todo, flags=re.M)[1:]
    for p in partes:
        titulo, _, resto = p.partition('\n')
        if titulo.strip().lower() != negocio.strip().lower():
            continue
        para = re.search(r'^- Para: (\S+@\S+)', resto, re.M)
        asunto = re.search(r'^- Asunto: (.+)$', resto, re.M)
        caida = re.search(r'^- Página caída: (\S+)', resto, re.M)
        texto = re.search(r'^```\n(.*?)\n```', resto, re.M | re.S)
        if not (para and asunto and texto):
            sys.exit(f'"{titulo}" no tiene Para, Asunto y texto completos.')
        extra = {k: (re.search(rf'^- {k}: (.+)$', resto, re.M) or [None, None])[1] for k in ('Titular', 'Avance', 'Botón', 'Redirige a', 'Contiene')}
        cuerpo = texto.group(1)
        if '[muestra]' in cuerpo:
            if not fijo:
                sys.exit('El mensaje usa [muestra] y el archivo de mensajes no tiene el bloque ```muestra.')
            cuerpo = cuerpo.replace('[muestra]', fijo.group(1).strip())
        return para.group(1), asunto.group(1).strip(), cuerpo, caida.group(1) if caida else None, extra
    sys.exit(f'No hay un mensaje titulado "{negocio}" en {MENSAJES.name}.')


def bloques(texto):
    """Parte el texto en párrafos, diagnósticos, capturas y medidas."""
    out = []
    for par in texto.strip().split('\n\n'):
        lineas = par.split('\n')
        if not lineas[0].startswith('['):
            out.append(('p', par))
            continue
        i = 0
        while i < len(lineas):
            m = re.match(r'\[(diagnóstico|captura|medidas|opciones|enlace|portafolio):\s*(.*)\]$', lineas[i])
            if not m:
                sys.exit(f'No entiendo este renglón del mensaje: {lineas[i]}')
            tipo, arg = m.groups()
            j = i + 1
            while j < len(lineas) and not lineas[j].startswith('['):
                j += 1
            cuerpo = lineas[i + 1:j]
            if tipo == 'diagnóstico':
                out.append(('diag', arg, *diagnostico(cuerpo, sum(len(b[3]) for b in out if b[0] == 'diag'))))
            elif tipo == 'captura':
                url, _, pie = arg.partition('|')
                out.append(('img', url.strip(), pie.strip()))
            elif tipo == 'portafolio':
                url, titulo, sub, boton = [x.strip() for x in (arg.split('|') + ['', '', ''])[:4]]
                out.append(('port', url, titulo, sub, boton, [[x.strip() for x in l.split('|')] for l in cuerpo]))
            elif tipo == 'enlace':
                out.append(('enl', *[x.strip() for x in (arg.split('|') + ['', ''])[:3]]))
            elif tipo == 'opciones':
                out.append(('opc', arg, [[x.strip() for x in l.split('|')] for l in cuerpo]))
            else:
                out.append(('med', arg, [l.split(' ', 1) for l in cuerpo if not l.startswith('>')],
                            ' '.join(l[1:].strip() for l in cuerpo if l.startswith('>'))))
            i = j
    return out


def diagnostico(lineas, ya):
    """Renglones del recuadro. Devuelve (renglones, marcas, títulos):
    renglones [(bien, texto, número de marca o None)], marcas [{n, url, texto}], títulos [(url, texto)]."""
    renglones, marcas, titulos, url = [], [], [], None
    for l in lineas:
        if l.startswith('captura:'):
            url = l.split(':', 1)[1].strip()
            continue
        bien, resto, n = l[0] == '+', l[1:].strip(), None
        m = re.match(r'\[(marca|título sin|imagen):\s*(.+?)\]\s*(.*)$', resto)
        if m and m.group(1) == 'imagen':        # recorte ya marcado, tomado a mano (redes con sesión iniciada)
            n = ya + len(marcas) + 1
            marcas.append({'n': n, 'archivo': str(REPO / m.group(2))})
            renglones.append((bien, m.group(3), n))
            continue
        if m:
            if not url:
                sys.exit(f'Este renglón pide una marca y no hay "captura: URL" antes: {l}')
            if m.group(1) == 'marca':
                n = ya + len(marcas) + 1
                marcas.append({'n': n, 'url': url, 'texto': m.group(2)})
            else:
                titulos.append((url, m.group(2)))
            resto = m.group(3)
        renglones.append((bien, resto, n))
    return renglones, marcas, titulos


def evidencia(bl, carpeta):
    """Abre cada página citada, comprueba que diga lo que el correo afirma y guarda un recorte
    con cada cosa marcada. Devuelve {número: archivo}. Si algo ya no está, no se manda nada."""
    por_url, archivos = {}, {}
    for b in bl:
        if b[0] != 'diag':
            continue
        for m in b[3]:
            if 'archivo' in m:
                origen = Path(m['archivo'])
                if not origen.exists():
                    sys.exit(f'No está la imagen {origen}. No se mandó nada.')
                destino = carpeta / f"marca-{m['n']}{origen.suffix}"
                destino.write_bytes(origen.read_bytes())
                archivos[m['n']] = destino
                continue
            por_url.setdefault(m['url'], {'marcas': [], 'tituloSin': None})['marcas'].append({'n': m['n'], 'texto': m['texto']})
        for url, texto in b[4]:
            por_url.setdefault(url, {'marcas': [], 'tituloSin': None})['tituloSin'] = texto
    for url, pedido in por_url.items():
        r = subprocess.run(['node', str(MARCADA), str(carpeta), json.dumps({'url': url, **pedido})],
                           capture_output=True, text=True, timeout=90)
        if r.returncode:
            sys.exit(f'{r.stderr.strip() or "No se pudo abrir " + url}\nLo que dice el correo dejó de ser cierto o no se pudo comprobar. No se mandó nada.')
        for m in json.loads(r.stdout)['marcas']:
            archivos[m['n']] = carpeta / m['archivo']
    return archivos


def sigue_caida(dominio):
    """True si el dominio no resuelve, no conecta o da error de servidor."""
    try:
        socket.getaddrinfo(dominio, 443)
    except socket.gaierror:
        return True
    for esquema in ('https', 'http'):
        try:
            pet = urllib.request.Request(f'{esquema}://{dominio}', headers={'User-Agent': 'Mozilla/5.0'})
            if urllib.request.urlopen(pet, timeout=12).status < 500:
                return False
        except urllib.error.HTTPError as e:
            if e.code < 500:
                return False
        except Exception:
            pass
    return True


def redirige(url, esperado):
    """True si la dirección sigue mandando a otra que contiene `esperado` (sin seguir la redirección)."""
    class Quieto(urllib.request.HTTPRedirectHandler):
        def redirect_request(self, *a, **k):
            return None
    try:
        urllib.request.build_opener(Quieto).open(
            urllib.request.Request(url, headers={'User-Agent': 'Mozilla/5.0'}), timeout=15)
    except urllib.error.HTTPError as e:
        return e.code in (301, 302, 303, 307, 308) and esperado in (e.headers.get('Location') or '')
    except Exception:
        return False
    return False


def contiene(url, esperado):
    """True si la página abre y su HTML trae `esperado`."""
    try:
        pet = urllib.request.Request(url, headers={'User-Agent': 'Mozilla/5.0'})
        return esperado in urllib.request.urlopen(pet, timeout=20).read().decode('utf-8', 'ignore')
    except Exception:
        return False


def captura(url, destino, ancho=None):
    """Captura de una página con Chrome, en JPEG de 1112 px de ancho (o de `ancho`).
    Se guarda por un día en la carpeta temporal, para no repetirla en cada envío."""
    guardadas = Path(tempfile.gettempdir()) / 'tequis-capturas'
    guardadas.mkdir(exist_ok=True)
    clave = hashlib.sha1(f'{url}|{ancho}|{datetime.now():%Y-%m-%d}'.encode()).hexdigest()[:16]
    cache = guardadas / f'{clave}.jpg'
    if cache.exists():
        destino.write_bytes(cache.read_bytes())
        return destino
    png = destino.with_suffix('.png')
    with tempfile.TemporaryDirectory() as perfil:
        p = subprocess.Popen([CHROME, '--headless=new', '--disable-gpu', '--hide-scrollbars', '--lang=es-MX',
                              f'--user-data-dir={perfil}', '--window-size=1120,700', '--virtual-time-budget=14000',
                              f'--screenshot={png}', url], stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)
        try:
            p.wait(timeout=45)
        except subprocess.TimeoutExpired:
            p.kill()
    if not png.exists() or png.stat().st_size < 20000:
        sys.exit(f'No salió la captura de {url}. Revisa que la página abra, o manda con --texto.')
    subprocess.run(['sips', '-c', '692', '1112', str(png)], check=True, stdout=subprocess.DEVNULL)  # quita la orilla
    if ancho:
        subprocess.run(['sips', '--resampleWidth', str(ancho), str(png)], check=True, stdout=subprocess.DEVNULL)
    subprocess.run(['sips', '-s', 'format', 'jpeg', '-s', 'formatOptions', '70' if ancho else '62', str(png),
                    '--out', str(destino)], check=True, stdout=subprocess.DEVNULL)
    png.unlink()
    cache.write_bytes(destino.read_bytes())
    return destino


def logo(destino):
    subprocess.run(['sips', '-Z', '96', str(LOGO), '--out', str(destino)], check=True, stdout=subprocess.DEVNULL)
    return destino


def enlazar(parrafo):
    """Escapa el texto y vuelve enlaces la ficha y el sitio de muestra."""
    t = html.escape(parrafo).replace('\n', '<br>').replace(' %', '&nbsp;%')
    return re.sub(r'(?<![\w@/.])((?:tequismagico\.com/lugar/[\w-]+)|hospedajevillacampestre\.com|elbedev\.cloud)',
                  lambda m: f'<a href="https://{m.group(1)}" style="color:{BOSQUE};text-decoration:underline">{m.group(1)}</a>', t)


def cuando(d):
    return f'{d.day} de {MESES[d.month - 1]} a las {d.hour}:{d:%M}'


def en_texto(bl, revisado):
    """La versión de texto simple: mismos datos, sin capturas."""
    out = []
    for b in bl:
        if b[0] == 'p':
            out.append(b[1])
        elif b[0] == 'diag':
            cab = b[1] + (f' (revisado el {revisado})' if revisado else '') + ':'
            out.append('\n'.join([cab] + [('  ✓ ' if ok else '  ✕ ') + t for ok, t, _ in b[2]]))
        elif b[0] == 'med':
            out.append(' · '.join(f'{n} {l}' for n, l in b[2]) + f'\n{b[1]}' + (f'\n\n{b[3]}' if b[3] else ''))
        elif b[0] == 'opc':
            out.append('\n'.join(f'{que}: {precio}. {nota}' for precio, que, nota in b[2]))
        elif b[0] == 'enl':
            out.append(f'{b[2]}: {re.sub(r"^https?://", "", b[1])}' + (f'\n{b[3]}' if b[3] else ''))
        elif b[0] == 'port':
            out.append(f'{b[2]}: {re.sub(r"^https?://", "", b[1])}\n{b[3]}\n'
                       + '\n'.join(f'  - {nombre}: {tipo.lower()}' for _, nombre, tipo in b[5]))
    return '\n\n'.join(out) + '\n'


def en_html(bl, revisado, plantilla=False, extra=None, asunto=''):
    """Devuelve el HTML y la lista de páginas a capturar (cid, url)."""
    firma = bl[-1][1].split('\n')               # "Saludos," / "Tequis Mágico" / correo
    out, capturas = [], []
    tabla = '<table role="presentation" cellpadding="0" cellspacing="0" width="100%"'
    for k, b in enumerate(bl[:-1]):
        if b[0] == 'p':
            out.append(f'<p style="{P}">{enlazar(b[1])}</p>')
        elif b[0] == 'diag':
            filas = ''
            for ok, t, n in b[2]:
                if n:       # renglón con evidencia: su número, y debajo el recorte de la página con ese número
                    signo = (f'<span style="display:inline-block;width:22px;height:22px;border-radius:50%;background:{OCRE};'
                             f'color:{BOSQUE};font:700 13px/22px {SANS};text-align:center">{n}</span>')
                else:
                    signo = (f'<span style="font:bold 16px/1.4 {SANS};color:{VERDE if ok else ROSA}">'
                             f'{"&#10003;" if ok else "&#10005;"}</span>')
                filas += (f'<tr><td width="32" style="vertical-align:top;padding-top:{12 if n else 10}px">{signo}</td>'
                          f'<td style="padding-top:{12 if n else 10}px;font:15px/1.45 {SANS};color:{BOSQUE}">{html.escape(t).replace(' %', '&nbsp;%')}</td></tr>')
                if n:
                    filas += (f'<tr><td></td><td style="padding:8px 0 6px"><img src="cid:marca{n}" width="470" '
                              f'alt="Recorte de su página con el punto {n} marcado" '
                              f'style="display:block;width:100%;height:auto;border:0"></td></tr>')
            fondo, tinta, tenue = (BOSQUE, HUESO, SALVIA) if plantilla else (HUESO, BOSQUE, GRIS)
            if plantilla:                       # recuadro oscuro: los colores claros de la marca
                filas = (filas.replace(f'font:15px/1.45 {SANS};color:{BOSQUE}', f'font:15px/1.45 {SANS};color:{HUESO}')
                         .replace(f'color:{VERDE}', f'color:{SALVIA}').replace(f'color:{ROSA}', f'color:{OCRE}'))
            sub = (f'<div style="font:14px/1.45 {SANS};color:{tenue};margin-top:4px">Lo revisamos el {revisado}.</div>'
                   if revisado else '')
            out.append(f'{tabla} style="margin:0 0 22px"><tr><td style="background:{fondo};padding:24px 26px 26px">'
                       f'<div style="font:{26 if plantilla else 24}px/1.2 {SERIF};color:{tinta}">{html.escape(b[1])}</div>{sub}'
                       f'{tabla} style="margin-top:6px">{filas}</table></td></tr></table>')
        elif b[0] == 'img':
            cid = f'captura{len(capturas) + 1}'
            capturas.append((cid, b[1], None))
            pegada = bl[k + 1][0] == 'med'      # las medidas van pegadas debajo de la captura
            out.append(f'<a href="{html.escape(b[1])}" style="display:block;margin:0 0 {0 if pegada else 6}px">'
                       f'<img src="cid:{cid}" width="560" alt="{html.escape(b[2] or b[1])}" '
                       f'style="display:block;width:100%;max-width:560px;height:auto;border:0"></a>')
            if b[2]:
                out.append(f'<p style="{CHICO};margin:0 0 20px">{html.escape(b[2])}</p>')
        elif b[0] == 'med':
            celdas = ''.join(
                f'<td width="{100 // len(b[2])}%" style="vertical-align:top;padding-right:8px">'
                f'<div class="num" style="font:32px/1 {SERIF};color:{BOSQUE}">{html.escape(n)}</div>'
                f'<div class="rot" style="font:13px/1.3 {SANS};color:{GRIS};margin-top:6px">{html.escape(l)}</div></td>'
                for n, l in b[2])
            out.append(f'{tabla} style="margin:0 0 20px"><tr><td class="med" style="background:{HUESO};padding:20px 24px">'
                       f'{tabla}><tr>{celdas}</tr></table>'
                       f'<div style="{CHICO};margin-top:14px">{html.escape(b[1])}</div>'
                       + (f'<div style="font:15px/1.5 {SANS};color:{BOSQUE};margin-top:18px">{enlazar(b[3])}</div>' if b[3] else '')
                       + '</td></tr></table>')
        elif b[0] == 'port':                    # muestrario: recuadro oscuro, tres trabajos y un botón
            _, url, titulo, sub, boton, obras = b
            hueco = 3.5                         # columnas iguales, separadas por celdas vacías
            ancho = (100 - hueco * (len(obras) - 1)) / len(obras)
            celdas = ''
            for n, (u, nombre, tipo) in enumerate(obras):
                cid = f'captura{len(capturas) + 1}'
                capturas.append((cid, u, 340))
                if n:
                    celdas += f'<td width="{hueco}%" style="font-size:0;line-height:0">&nbsp;</td>'
                celdas += (f'<td width="{ancho:.2f}%" style="vertical-align:top">'
                           f'<a href="{html.escape(url)}" style="text-decoration:none">'
                           f'<img src="cid:{cid}" width="160" alt="{html.escape(nombre)}" '
                           f'style="display:block;width:100%;height:auto;border:0">'
                           f'<div style="font:600 14px/1.3 {SANS};color:{HUESO};margin-top:10px">{html.escape(nombre)}</div>'
                           f'<div style="font:13px/1.35 {SANS};color:{SALVIA};margin-top:2px">{html.escape(tipo)}</div></a></td>')
            out.append(
                f'{tabla} style="margin:0 0 24px"><tr><td class="muestrario" style="background:{BOSQUE};padding:28px 26px 28px">'
                f'<div style="font:28px/1.15 {SERIF};color:{HUESO}">{html.escape(titulo)}</div>'
                f'<div style="font:15px/1.5 {SANS};color:{SALVIA};margin-top:8px">{html.escape(sub)}</div>'
                f'{tabla} style="margin-top:22px;table-layout:fixed"><tr>{celdas}</tr></table>'
                f'<table role="presentation" cellpadding="0" cellspacing="0" style="margin-top:26px"><tr>'
                f'<td style="background:{OCRE};border-radius:999px"><a href="{html.escape(url)}" '
                f'style="display:inline-block;padding:15px 30px;font:600 16px/1 {SANS};color:{BOSQUE};text-decoration:none;'
                f'white-space:nowrap">{html.escape(boton)}</a></td></tr></table>'
                f'<div style="font:14px/1 {SANS};margin-top:14px"><a href="{html.escape(url)}" style="color:{SALVIA};text-decoration:none">'
                f'{html.escape(re.sub(r"^https?://", "", url))}</a></div></td></tr></table>')
        elif b[0] == 'enl':                     # franja aparte, oscura, para que se distinga de lo demás
            visible = re.sub(r'^https?://', '', b[1])
            sub = f'<div style="font:14px/1.4 {SANS};color:{SALVIA};margin-top:4px">{html.escape(b[3])}</div>' if b[3] else ''
            out.append(f'{tabla} style="margin:0 0 22px"><tr><td style="background:{BOSQUE};padding:18px 22px">'
                       f'{tabla}><tr><td style="vertical-align:middle">'
                       f'<div style="font:20px/1.2 {SERIF};color:{HUESO}">{html.escape(b[2])}</div>{sub}</td>'
                       f'<td align="right" style="vertical-align:middle;white-space:nowrap;padding-left:14px">'
                       f'<a href="{html.escape(b[1])}" style="font:600 16px/1 {SANS};color:{OCRE};text-decoration:underline">'
                       f'{html.escape(visible)}</a></td></tr></table></td></tr></table>')
        elif b[0] == 'opc':
            celdas = ''.join(
                f'<td width="50%" style="vertical-align:top;background:{HUESO};padding:20px 22px;'
                f'border-{"right" if n == 0 else "left"}:5px solid #ffffff">'
                f'<div style="font:14px/1.3 {SANS};color:{GRIS}">{html.escape(que)}</div>'
                f'<div style="font:30px/1.15 {SERIF};color:{BOSQUE};margin-top:6px">{html.escape(precio)}</div>'
                f'<div style="font:14px/1.45 {SANS};color:{GRIS};margin-top:8px">{html.escape(nota)}</div></td>'
                for n, (precio, que, nota) in enumerate(b[2]))
            out.append(f'{tabla} style="margin:0 0 22px"><tr>{celdas}</tr></table>')
    if plantilla:
        return plantilla_html(out, firma, extra or {}, asunto), capturas
    out.append(
        f'<p style="{P};margin-bottom:12px">{html.escape(firma[0])}</p>'
        f'<table role="presentation" cellpadding="0" cellspacing="0"><tr>'
        f'<td style="padding-right:12px;vertical-align:middle"><img src="cid:logo" width="44" height="44" alt="" '
        f'style="display:block;border-radius:50%;border:0"></td>'
        f'<td style="vertical-align:middle;font:15px/1.4 {SANS};color:{BOSQUE}"><strong>{NOMBRE}</strong><br>'
        f'<span style="{CHICO}"><a href="https://tequismagico.com" style="color:{GRIS};text-decoration:none">tequismagico.com</a>'
        f' &middot; <a href="mailto:{BUZON}" style="color:{GRIS};text-decoration:none">{BUZON}</a></span></td></tr></table>')
    fuentes = ('<style>@import url("https://fonts.googleapis.com/css2?family=Gilda+Display&family=Outfit:wght@400;600&display=swap");'
               '@media (max-width:480px){.muestrario{padding:24px 18px 26px!important}}</style>')
    return (f'<!doctype html><html lang="es"><head><meta charset="utf-8">{fuentes}</head><body style="margin:0;padding:0">'
            f'<div style="max-width:560px;padding:4px 0">{"".join(out)}</div></body></html>'), capturas


def plantilla_html(cuerpo, firma, extra, asunto):
    """Plantilla completa: marca arriba, titular, botón para contestar y pie."""
    tabla = '<table role="presentation" cellpadding="0" cellspacing="0" width="100%"'
    avance = (f'<div style="display:none;max-height:0;overflow:hidden;opacity:0;color:#ffffff">{html.escape(extra["Avance"])}</div>'
              if extra.get('Avance') else '')
    titular = ''
    if extra.get('Titular'):
        renglones = '<br>'.join(html.escape(x.strip()) for x in extra['Titular'].split('|'))
        titular = f'<h1 style="margin:0 0 22px;font:normal 36px/1.08 {SERIF};color:{BOSQUE};overflow-wrap:anywhere">{renglones}</h1>'
    boton = ''
    if extra.get('Botón'):
        from urllib.parse import quote
        boton = (f'<table role="presentation" cellpadding="0" cellspacing="0" style="margin:4px 0 30px"><tr>'
                 f'<td style="background:{BOSQUE};border-radius:999px"><a href="mailto:{BUZON}?subject={quote("Re: " + asunto)}" '
                 f'style="display:inline-block;padding:14px 28px;font:600 16px/1 {SANS};color:{HUESO};text-decoration:none">'
                 f'{html.escape(extra["Botón"])}</a></td></tr></table>')
    marca = (f'{tabla} style="margin:0 0 34px"><tr>'
             f'<td width="40" style="vertical-align:middle"><img src="cid:logo" width="40" height="40" alt="" '
             f'style="display:block;border-radius:50%;border:0"></td>'
             f'<td style="vertical-align:middle;padding-left:12px;font:20px/1 {SERIF};color:{BOSQUE}">{NOMBRE}</td>'
             f'<td class="lema" align="right" style="vertical-align:middle;{CHICO}">La guía de Tequisquiapan</td></tr></table>')
    pie = (f'<p style="{P};margin-bottom:4px">{html.escape(firma[0])}</p>'
           f'<p style="{P};margin-bottom:0"><strong>{NOMBRE}</strong></p>')
    legal = (f'<p style="{CHICO};margin:0;text-align:center">{NOMBRE} &middot; la guía de Tequisquiapan, Querétaro<br>'
             f'<a href="https://tequismagico.com" style="color:{GRIS}">tequismagico.com</a> &middot; '
             f'<a href="mailto:{BUZON}" style="color:{GRIS}">{BUZON}</a></p>')
    cabeza = ('<meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1">'
              '<meta name="color-scheme" content="light"><style>'
              '@import url("https://fonts.googleapis.com/css2?family=Gilda+Display&family=Outfit:wght@400;600&display=swap");'
              '@media (max-width:480px){.caja{padding:26px 20px 30px!important}h1{font-size:28px!important}.lema{display:none!important}.med{padding:18px 14px!important}.rot{font-size:11px!important}.num{font-size:26px!important}}</style>')
    return (f'<!doctype html><html lang="es"><head>{cabeza}</head><body style="margin:0;padding:0;background:{HUESO}">{avance}'
            f'{tabla} style="background:{HUESO}"><tr><td align="center" style="padding:28px 12px 36px">'
            f'<table role="presentation" cellpadding="0" cellspacing="0" width="600" style="width:100%;max-width:600px;table-layout:fixed">'
            f'<tr><td class="caja" style="background:#ffffff;padding:34px 38px 38px">{marca}{titular}{"".join(cuerpo)}{boton}{pie}</td></tr>'
            f'<tr><td style="padding:22px 12px 0">{legal}</td></tr></table></td></tr></table></body></html>')


def credenciales():
    env = dict(os.environ)
    f = Path.home() / '.config/tequis/smtp.env'
    if f.exists():
        for linea in f.read_text().splitlines():
            if '=' in linea and not linea.lstrip().startswith('#'):
                k, _, v = linea.partition('=')
                env.setdefault(k.strip(), v.strip())
    if not env.get('SMTP_PASS'):
        sys.exit(f'Falta la contraseña del buzón: ponla en {f} (SMTP_USER y SMTP_PASS).')
    return env.get('SMTP_USER', BUZON), env['SMTP_PASS']


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument('negocio', help='título del mensaje, como en el archivo de mensajes')
    ap.add_argument('--a', help='mandarlo a esta dirección en vez de al negocio (prueba)')
    ap.add_argument('--ver', action='store_true', help='armarlo y dejarlo en un .html, sin mandar')
    ap.add_argument('--enviar', action='store_true', help='mandarlo al negocio')
    ap.add_argument('--texto', action='store_true', help='solo texto, sin diseño ni imágenes')
    ap.add_argument('--plantilla', action='store_true', help='plantilla completa: marca arriba, titular, botón y pie')
    a = ap.parse_args()

    para, asunto, texto, caida, extra = mensaje(a.negocio)
    destino = a.a or para
    ahora = datetime.now()

    if caida and not sigue_caida(caida):
        sys.exit(f'{caida} YA ABRE: lo que dice el correo dejó de ser cierto. No se mandó nada.')
    if extra.get('Redirige a'):
        url, _, esperado = (x.strip() for x in extra['Redirige a'].partition('|'))
        if not redirige(url, esperado):
            sys.exit(f'{url} YA NO manda a {esperado}: lo que dice el correo dejó de ser cierto. No se mandó nada.')
    if extra.get('Contiene'):
        url, _, esperado = (x.strip() for x in extra['Contiene'].partition('|'))
        if not contiene(url, esperado):
            sys.exit(f'{url} YA NO trae "{esperado}": lo que dice el correo dejó de ser cierto. No se mandó nada.')
    revisado = cuando(ahora) if (caida or extra.get('Redirige a') or extra.get('Contiene')) else None
    bl = bloques(texto)
    tmp = Path(tempfile.mkdtemp(prefix='correo-'))
    marcadas = evidencia(bl, tmp)
    if marcadas or any(b[0] == 'diag' for b in bl):     # todo diagnóstico lleva la hora de la revisión
        revisado = revisado or cuando(ahora)
    plano = en_texto(bl, revisado)

    m = EmailMessage()
    m['From'] = formataddr((NOMBRE, BUZON))
    m['To'] = destino
    m['Subject'] = asunto
    m['Date'] = formatdate(localtime=True)
    m['Message-ID'] = make_msgid(domain='tequismagico.com')
    m.set_content(plano, charset='utf-8', cte='quoted-printable')

    print(f'De:     {NOMBRE} <{BUZON}>\nPara:   {destino}' + (f'   (prueba; el negocio es {para})' if a.a else ''))
    print(f'Asunto: {asunto}' + (f'\nPágina: {caida} sigue caída, revisada el {revisado}' if caida else ''))
    print(f'\n{plano}')

    if not a.texto:
        cuerpo, capturas = en_html(bl, revisado, a.plantilla, extra, asunto)
        m.add_alternative(cuerpo, subtype='html', charset='utf-8', cte='quoted-printable')
        parte = m.get_payload()[1]
        imgs = {'logo': logo(tmp / 'logo.png'), **{f'marca{n}': ruta for n, ruta in marcadas.items()}}
        for cid, url, ancho in capturas:
            imgs[cid] = captura(url, tmp / f'{cid}.jpg', ancho)
        for cid, ruta in imgs.items():
            parte.add_related(ruta.read_bytes(), 'image', 'png' if ruta.suffix == '.png' else 'jpeg',
                              cid=f'<{cid}>', disposition='inline', filename=ruta.name)
            cuerpo = cuerpo.replace(f'cid:{cid}', ruta.name)
        (tmp / 'vista.html').write_text(cuerpo, encoding='utf-8')
        print(f'Vista:  {tmp / "vista.html"}   ({len(m.as_bytes()) // 1024} kB en total)')

    if a.ver or not (a.a or a.enviar):
        print('No se mandó. Usa --a <correo> para una prueba o --enviar para mandarlo al negocio.')
        return

    usuario, clave = credenciales()
    with smtplib.SMTP_SSL('smtp.hostinger.com', 465, context=ssl.create_default_context(), timeout=30) as s:
        s.login(usuario, clave)
        rechazados = s.send_message(m)
    if rechazados:
        sys.exit(f'El servidor rechazó: {rechazados}')
    print(f'Enviado a {destino}.')

    # Copia en "Enviados", para que el seguimiento salga en el mismo hilo desde el buzón.
    try:
        with imaplib.IMAP4_SSL('imap.hostinger.com', 993) as i:
            i.login(usuario, clave)
            i.append('INBOX.Sent', '\\Seen', imaplib.Time2Internaldate(time.time()), m.as_bytes())
        print('Copia guardada en Enviados.')
    except Exception as e:  # el correo ya salió; esto solo es la copia
        print(f'Salió, pero no se pudo guardar la copia en Enviados: {e}')


if __name__ == '__main__':
    main()
