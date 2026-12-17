#!/usr/bin/env node
// Publica una foto con texto en la página de Facebook y en el Instagram de Tequis Mágico, con el token
// del usuario del sistema `tequis-bot` (docs/negocio/redes-sociales-meta.md). Regla: nada sale sin el
// sí del dueño, publicación por publicación. Por eso, sin --publicar solo enseña lo que haría.
//
// Uso (desde la raíz del repo):
//   node deploy/meta-post.mjs --foto img.png --texto post.txt                  # ensayo: no publica
//   node deploy/meta-post.mjs --foto img.png --texto post.txt --publicar       # FB + IG
//   node deploy/meta-post.mjs --foto img.png --texto-fb fb.txt --texto-ig ig.txt --publicar
//   node deploy/meta-post.mjs ... --solo fb|ig
//   node deploy/meta-post.mjs --video reel.mp4 --portada cuadro.jpg --texto-fb … --texto-ig …  # video vertical: reel en IG
//   node deploy/meta-post.mjs --estado                                         # token, página e IG
//   Los enlaces a tequismagico.com del texto de Facebook salen con utm_source=facebook y la campaña del
//   nombre del archivo (o --campana nombre). Ver conUtm abajo.
//
// Instagram pide la foto en una URL pública y en JPEG: el script la convierte (sips, macOS), la sube por
// scp a /srv/tequis/uploads/redes/ del VPS y usa https://panel.tequismagico.com/uploads/redes/<archivo>.
// Facebook recibe el archivo directo. El token vive en ~/.config/tequis/meta-token.txt (o META_TOKEN),
// nunca en el repo. Sin dependencias.

import { readFileSync, existsSync, mkdtempSync } from 'node:fs';
import { execFileSync } from 'node:child_process';
import { homedir, tmpdir } from 'node:os';
import { basename, extname, join } from 'node:path';
import { createHash } from 'node:crypto';

const G = 'https://graph.facebook.com/v23.0';
const PAGE_ID = '1499316263258539';
const IG_ID = '17841480349945279';
const HOST = process.env.DEPLOY_HOST || 'root@72.60.173.175';
const REMOTE_DIR = '/srv/tequis/uploads/redes';
const PUBLIC_BASE = 'https://panel.tequismagico.com/uploads/redes';

const argv = process.argv.slice(2);
const flag = (name) => argv.includes(`--${name}`);
const opt = (name) => {
  const i = argv.indexOf(`--${name}`);
  return i >= 0 ? argv[i + 1] : undefined;
};
const die = (msg) => {
  console.error(msg);
  process.exit(1);
};

const tokenFile = join(homedir(), '.config/tequis/meta-token.txt');
const TOKEN = process.env.META_TOKEN || (existsSync(tokenFile) ? readFileSync(tokenFile, 'utf8').trim() : '');
if (!TOKEN) die(`Falta el token: ${tokenFile} (ver docs/negocio/redes-sociales-meta.md).`);

async function api(path, { method = 'GET', token = TOKEN, body } = {}) {
  const url = new URL(`${G}/${path}`);
  let init = { method };
  if (body instanceof FormData) {
    body.set('access_token', token);
    init.body = body;
  } else {
    url.searchParams.set('access_token', token);
    if (body) for (const [k, v] of Object.entries(body)) url.searchParams.set(k, v);
  }
  const res = await fetch(url, init);
  const json = await res.json();
  if (json.error) throw new Error(`${path}: ${json.error.message} (${json.error.code}${json.error.error_subcode ? '/' + json.error.error_subcode : ''})`);
  return json;
}

const pageToken = async () => (await api(`${PAGE_ID}`, { body: { fields: 'access_token' } })).access_token;

if (flag('estado')) {
  const me = await api('me', { body: { fields: 'id,name' } });
  const dbg = await api('debug_token', { body: { input_token: TOKEN } });
  const ig = await api(IG_ID, { body: { fields: 'username,followers_count,media_count' } });
  const page = await api(PAGE_ID, { token: await pageToken(), body: { fields: 'name,followers_count' } });
  console.log(`Token de ${me.name}: válido=${dbg.data.is_valid}, caduca=${dbg.data.expires_at || 'nunca'}`);
  console.log(`Permisos: ${dbg.data.scopes.join(', ')}`);
  console.log(`Facebook: ${page.name}, ${page.followers_count ?? 0} seguidores`);
  console.log(`Instagram: @${ig.username}, ${ig.followers_count} seguidores, ${ig.media_count} publicaciones`);
  process.exit(0);
}

const video = opt('video');
const portada = opt('portada'); // solo con --video: la imagen que sale en la cuadrícula de Instagram
const foto = opt('foto');
if (video ? !existsSync(video) : !foto || !existsSync(foto)) die('Falta --foto <archivo> (PNG o JPEG) o --video <archivo.mp4>.');
if (portada && !existsSync(portada)) die(`No existe la portada ${portada}.`);
const leer = (f) => (f ? readFileSync(f, 'utf8').trim() : undefined);
// Enlaces a tequismagico.com en Facebook: llevan utm_source=facebook para que Umami los cuente aparte
// (el 17 dic 2026 no había ni una visita de redes, y sin marca no se sabe si es porque nadie toca o porque
// el navegador de Facebook no manda el origen). La campaña es el nombre del archivo de texto
// ("08-villa-programa-fb.txt" → "08-villa-programa") o --campana. En Instagram no se marca: el enlace del
// texto no se puede tocar, la gente lo escribe a mano. El de la biografía se marca en la app (ver
// docs/negocio/redes-sociales-meta.md).
const campana = opt('campana') || basename(opt('texto-fb') || opt('texto') || 'post', '.txt').replace(/-(fb|ig)(-.*)?$/, '');
const conUtm = (texto) =>
  texto?.replace(/(?:https?:\/\/)?(?:www\.)?tequismagico\.com(?:\/[^\s)>\]]*)?/g, (m) => {
    const punto = m.match(/[.,;:!?]+$/)?.[0] ?? ''; // "…/villa-navidena." al final de una frase
    const limpio = m.slice(0, m.length - punto.length);
    if (/[?&]utm_/.test(limpio)) return m;
    const url = new URL(limpio.startsWith('http') ? limpio : `https://${limpio}`);
    url.searchParams.set('utm_source', 'facebook');
    url.searchParams.set('utm_medium', 'social');
    url.searchParams.set('utm_campaign', campana);
    return url.href + punto;
  });
const textoFb = conUtm(leer(opt('texto-fb') || opt('texto')));
const textoIg = leer(opt('texto-ig') || opt('texto'));
const solo = opt('solo');
const hacerFb = solo !== 'ig';
const hacerIg = solo !== 'fb';
if (hacerFb && !textoFb) die('Falta el texto de Facebook (--texto o --texto-fb).');
if (hacerIg && !textoIg) die('Falta el texto de Instagram (--texto o --texto-ig).');
if (hacerIg && textoIg.length > 2200) die(`El texto de Instagram tiene ${textoIg.length} caracteres (máximo 2,200).`);
if (hacerIg && (textoIg.match(/#[\p{L}\p{N}_]+/gu) || []).length > 30) die('Instagram acepta 30 hashtags como máximo.');

console.log(video ? `Video: ${video}${portada ? ` (portada ${portada})` : ''}` : `Foto: ${foto}`);
if (hacerFb) console.log(`\n--- Facebook ---\n${textoFb}`);
if (hacerIg) console.log(`\n--- Instagram ---\n${textoIg}`);

if (!flag('publicar')) {
  console.log('\nEnsayo: no se publicó nada. Agrega --publicar cuando el dueño dé el sí.');
  process.exit(0);
}

/** Sube un archivo al VPS con nombre por contenido y regresa su URL pública (Instagram la pide así). */
async function subirPublico(archivo) {
  const ext = extname(archivo).toLowerCase();
  const hash = createHash('sha256').update(readFileSync(archivo)).digest('hex').slice(0, 10);
  const nombre = `${basename(archivo, extname(archivo)).replace(/[^a-z0-9-]+/gi, '-').toLowerCase()}-${hash}${ext}`;
  execFileSync('ssh', [HOST, `mkdir -p ${REMOTE_DIR}`]);
  execFileSync('scp', ['-q', archivo, `${HOST}:${REMOTE_DIR}/${nombre}`]);
  const url = `${PUBLIC_BASE}/${nombre}`;
  const head = await fetch(url, { method: 'HEAD' });
  if (!head.ok) die(`El archivo no quedó público en ${url} (${head.status}).`);
  return url;
}

if (video) {
  if (hacerFb) {
    const token = await pageToken();
    const fd = new FormData();
    fd.set('source', new Blob([readFileSync(video)], { type: 'video/mp4' }), basename(video));
    fd.set('description', textoFb);
    const r = await api(`${PAGE_ID}/videos`, { method: 'POST', token, body: fd });
    const v = await api(r.id, { token, body: { fields: 'permalink_url' } }).catch(() => ({}));
    console.log(`\nFacebook: publicado ${v.permalink_url ? `https://www.facebook.com${v.permalink_url}` : r.id}`);
  }
  if (hacerIg) {
    const body = { media_type: 'REELS', video_url: await subirPublico(video), caption: textoIg, share_to_feed: 'true' };
    if (portada) body.cover_url = await subirPublico(portada);
    const { id: creation } = await api(`${IG_ID}/media`, { method: 'POST', body });
    let listo = false;
    for (let i = 0; i < 60 && !listo; i++) {
      const { status_code, status } = await api(creation, { body: { fields: 'status_code,status' } });
      listo = status_code === 'FINISHED';
      if (status_code === 'ERROR' || status_code === 'EXPIRED') die(`Instagram no aceptó el video (${status}).`);
      if (!listo) await new Promise((r) => setTimeout(r, 5000));
    }
    if (!listo) die('Instagram no terminó de procesar el video en 5 minutos. No se publicó.');
    const { id } = await api(`${IG_ID}/media_publish`, { method: 'POST', body: { creation_id: creation } });
    const media = await api(id, { body: { fields: 'permalink' } }).catch(() => ({}));
    console.log(`Instagram: publicado ${media.permalink || id}`);
  }
  process.exit(0);
}

if (hacerFb) {
  const fd = new FormData();
  fd.set('source', new Blob([readFileSync(foto)]), basename(foto));
  fd.set('message', textoFb);
  const r = await api(`${PAGE_ID}/photos`, { method: 'POST', token: await pageToken(), body: fd });
  const post = await api(r.post_id || r.id, { token: await pageToken(), body: { fields: 'permalink_url' } }).catch(() => ({}));
  console.log(`\nFacebook: publicado ${post.permalink_url || r.post_id || r.id}`);
}

if (hacerIg) {
  // JPEG con nombre por contenido: si se vuelve a correr con la misma foto, no se duplica en el VPS.
  let jpg = foto;
  if (!/\.jpe?g$/i.test(extname(foto))) {
    jpg = join(mkdtempSync(join(tmpdir(), 'meta-post-')), basename(foto, extname(foto)) + '.jpg');
    execFileSync('sips', ['-s', 'format', 'jpeg', '-s', 'formatOptions', '92', foto, '--out', jpg], { stdio: 'ignore' });
  }
  const hash = createHash('sha256').update(readFileSync(jpg)).digest('hex').slice(0, 10);
  const nombre = `${basename(jpg, extname(jpg)).replace(/[^a-z0-9-]+/gi, '-').toLowerCase()}-${hash}.jpg`;
  execFileSync('ssh', [HOST, `mkdir -p ${REMOTE_DIR}`]);
  execFileSync('scp', ['-q', jpg, `${HOST}:${REMOTE_DIR}/${nombre}`]);
  const imageUrl = `${PUBLIC_BASE}/${nombre}`;
  const head = await fetch(imageUrl, { method: 'HEAD' });
  if (!head.ok) die(`La foto no quedó pública en ${imageUrl} (${head.status}).`);

  const { id: creation } = await api(`${IG_ID}/media`, { method: 'POST', body: { image_url: imageUrl, caption: textoIg } });
  // Instagram procesa la foto antes de dejar publicarla.
  for (let i = 0; i < 20; i++) {
    const { status_code } = await api(creation, { body: { fields: 'status_code' } });
    if (status_code === 'FINISHED') break;
    if (status_code === 'ERROR' || status_code === 'EXPIRED') die(`Instagram no aceptó la foto (${status_code}).`);
    await new Promise((r) => setTimeout(r, 3000));
  }
  const { id } = await api(`${IG_ID}/media_publish`, { method: 'POST', body: { creation_id: creation } });
  const media = await api(id, { body: { fields: 'permalink' } }).catch(() => ({}));
  console.log(`Instagram: publicado ${media.permalink || id}`);
}
