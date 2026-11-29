#!/usr/bin/env node
// Abre una página en Chrome, busca en ella los textos que se le piden, los encierra en un recuadro
// ocre con su número y guarda un recorte de cada uno. Es la "evidencia marcada" de los correos de
// la campaña (docs/negocio/campana-correos-metodo.md): lo usa deploy/enviar-correo.py.
//
//   node deploy/captura-marcada.mjs <carpeta> '<json>'
//
// <json>: { "url": "...", "marcas": [ { "n": 1, "texto": "Estamos en contruccion" }, ... ],
//           "tituloSin": "Paraíso" }   // opcional: falla si el <title> SÍ trae ese texto
//
// Imprime un JSON: { "titulo": "...", "marcas": [ { "n": 1, "archivo": "marca-1.jpg" } ] }.
// Si un texto ya no está en la página, termina con error: así el correo no sale diciendo algo
// que dejó de ser cierto. Sin dependencias: habla con Chrome por su puerto de depuración.

import { spawn } from 'node:child_process';
import { mkdtemp, readFile, rm, writeFile } from 'node:fs/promises';
import { tmpdir } from 'node:os';
import { join } from 'node:path';

const CHROME = '/Applications/Google Chrome.app/Contents/MacOS/Google Chrome';
const ANCHO = 560;          // ancho de la ventana, en px de la página: el texto queda legible en el correo
const ESCALA = 1.8;         // el recorte sale de 1008 px de ancho
const OCRE = '#d9a63e', BOSQUE = '#1f2a1a';

const [carpeta, entrada] = process.argv.slice(2);
if (!carpeta || !entrada) { console.error('Uso: captura-marcada.mjs <carpeta> <json>'); process.exit(2); }
const { url, marcas = [], tituloSin } = JSON.parse(entrada);
const espera = (ms) => new Promise((r) => setTimeout(r, ms));

const perfil = await mkdtemp(join(tmpdir(), 'marcada-'));
const chrome = spawn(CHROME, [
  '--headless=new', '--disable-gpu', '--hide-scrollbars', '--lang=es-MX', '--remote-debugging-port=0',
  '--disable-features=HttpsUpgrades,HttpsFirstBalancedModeAutoEnable,HttpsFirstModeV2',
  `--user-data-dir=${perfil}`, `--window-size=${ANCHO},900`, 'about:blank',
], { stdio: 'ignore' });

async function cerrar(codigo, mensaje) {
  chrome.kill();
  await rm(perfil, { recursive: true, force: true }).catch(() => {});
  if (mensaje) console.error(mensaje);
  process.exit(codigo);
}
setTimeout(() => cerrar(1, `Chrome tardó demasiado con ${url}`), 60000).unref();

// Chrome escribe el puerto que eligió en este archivo.
let puerto;
for (let i = 0; i < 80 && !puerto; i++) {
  await espera(125);
  puerto = (await readFile(join(perfil, 'DevToolsActivePort'), 'utf8').catch(() => '')).split('\n')[0];
}
if (!puerto) await cerrar(1, 'Chrome no abrió su puerto de depuración.');
const pestanas = await (await fetch(`http://127.0.0.1:${puerto}/json/list`)).json();
const ws = new WebSocket(pestanas.find((p) => p.type === 'page').webSocketDebuggerUrl);
await new Promise((ok, mal) => { ws.onopen = ok; ws.onerror = mal; });

let id = 0;
const pendientes = new Map(), eventos = new Map();
ws.onmessage = ({ data }) => {
  const m = JSON.parse(data);
  if (m.id) { pendientes.get(m.id)?.(m); pendientes.delete(m.id); }
  else eventos.get(m.method)?.(m.params);
};
const cdp = (method, params = {}) => new Promise((ok, mal) => {
  pendientes.set(++id, (m) => (m.error ? mal(new Error(`${method}: ${m.error.message}`)) : ok(m.result)));
  ws.send(JSON.stringify({ id, method, params }));
});

await cdp('Page.enable');
await cdp('Emulation.setDeviceMetricsOverride', { width: ANCHO, height: 900, deviceScaleFactor: ESCALA, mobile: false });
const cargada = new Promise((ok) => eventos.set('Page.loadEventFired', ok));
const nav = await cdp('Page.navigate', { url });
if (nav.errorText) await cerrar(1, `${url} no abrió: ${nav.errorText}`);
await Promise.race([cargada, espera(25000)]);
await espera(2500);     // imágenes y scripts que llegan después

// Avisos de cookies: se rechazan, como haría cualquier visitante, para que no tapen lo que se marca.
// Pueden llegar tarde y vivir dentro de un shadow DOM, así que se buscan varias veces y por todos lados.
const rechazar = `(() => {
  const no = /^(rechazar todo|rechazar todas|rechazar|reject all|decline all|decline|solo las necesarias|only necessary)$/i;
  const raices = [document];
  for (let k = 0; k < raices.length; k++) {
    for (const el of raices[k].querySelectorAll('*')) {
      if (el.shadowRoot) raices.push(el.shadowRoot);
      if (/^(BUTTON|A)$/.test(el.tagName) || el.getAttribute('role') === 'button') {
        if (no.test((el.innerText || el.textContent || '').trim())) { el.click(); return true; }
      }
    }
  }
  return false;
})()`;
for (let intento = 0; intento < 6; intento++) {
  const { result: r } = await cdp('Runtime.evaluate', { expression: rechazar, returnByValue: true });
  if (r.value) { await espera(1200); break; }
  await espera(700);
}

// Dentro de la página: encuentra cada texto, lo marca y devuelve dónde quedó.
const enPagina = (marcas, OCRE, BOSQUE) => {
  const plano = (s) => s.replace(/\s+/g, ' ').trim().toLowerCase();
  const visible = (el) => { const r = el.getBoundingClientRect(); return r.width > 4 && r.height > 4; };
  const out = [];
  for (const { n, texto } of marcas) {
    const busca = plano(texto);
    let el = null;
    const w = document.createTreeWalker(document.body, NodeFilter.SHOW_TEXT);
    for (let t = w.nextNode(); t; t = w.nextNode()) {
      if (plano(t.nodeValue).includes(busca) && t.parentElement && visible(t.parentElement)) { el = t.parentElement; break; }
    }
    if (!el) {      // el texto puede estar repartido en varias etiquetas: el elemento más chico que lo contenga
      for (const c of document.body.querySelectorAll('*')) {
        if (visible(c) && plano(c.innerText || '').includes(busca) && (!el || el.contains(c))) el = c;
      }
    }
    if (!el) { out.push({ n, falta: true }); continue; }
    const r = el.getBoundingClientRect();
    const caja = { x: r.left + scrollX, y: r.top + scrollY, w: r.width, h: r.height };
    const marco = document.createElement('div');
    marco.style.cssText = `position:absolute;z-index:2147483647;pointer-events:none;box-sizing:border-box;` +
      `left:${Math.max(4, caja.x - 10)}px;top:${caja.y - 8}px;width:${Math.min(caja.w + 20, innerWidth - 8)}px;` +
      `height:${caja.h + 16}px;border:4px solid ${OCRE}`;
    const num = document.createElement('div');
    num.textContent = n;
    num.style.cssText = `position:absolute;right:8px;top:-20px;width:36px;height:36px;border-radius:50%;` +
      `background:${OCRE};color:${BOSQUE};font:700 21px/36px Helvetica,Arial,sans-serif;text-align:center`;
    marco.appendChild(num);
    document.body.appendChild(marco);
    out.push({ n, ...caja });
  }
  return { titulo: document.title, alto: document.documentElement.scrollHeight, marcas: out };
};
const { result } = await cdp('Runtime.evaluate', {
  expression: `(${enPagina})(${JSON.stringify(marcas)}, ${JSON.stringify(OCRE)}, ${JSON.stringify(BOSQUE)})`,
  returnByValue: true,
});
const info = result.value;
const faltan = info.marcas.filter((m) => m.falta).map((m) => `"${marcas.find((x) => x.n === m.n).texto}"`);
if (faltan.length) await cerrar(3, `YA NO ESTÁ en ${url}: ${faltan.join(', ')}`);
if (tituloSin && info.titulo.toLowerCase().includes(tituloSin.toLowerCase())) {
  await cerrar(3, `El título de ${url} YA trae "${tituloSin}": ${info.titulo}`);
}

const salida = { titulo: info.titulo, marcas: [] };
for (const m of info.marcas) {
  // Recorte: lo marcado, con aire arriba para que se vea de qué parte de la página es.
  const arriba = Math.max(0, m.y - 150);
  const abajo = Math.min(info.alto, m.y + m.h + 70);
  const alto = Math.max(210, Math.min(440, abajo - arriba));
  const { data } = await cdp('Page.captureScreenshot', {
    format: 'jpeg', quality: 70, captureBeyondViewport: true,
    clip: { x: 0, y: arriba, width: ANCHO, height: alto, scale: 1 },
  });
  const archivo = `marca-${m.n}.jpg`;
  await writeFile(join(carpeta, archivo), Buffer.from(data, 'base64'));
  salida.marcas.push({ n: m.n, archivo });
}
console.log(JSON.stringify(salida));
await cerrar(0);
