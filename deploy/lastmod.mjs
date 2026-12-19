#!/usr/bin/env node
// Fecha del último cambio de las páginas fijas, para el <lastmod> del sitemap (web/app/sitemap.ts).
// Lo corre deploy.sh antes de subir web/, porque en el servidor no hay git. Escribe web/lib/lastmod.json.
//
// Uso (desde la raíz del repo): node deploy/lastmod.mjs
//
// La fecha sale del último commit que tocó los archivos de la página; si tienen cambios sin commit, es hoy.
// Los lugares, eventos y guías no van aquí: su fecha sale del panel (updated_at) o de la guía (updatedISO).

import { execFileSync } from 'node:child_process';
import { writeFileSync } from 'node:fs';
import { dirname, join } from 'node:path';
import { fileURLToPath } from 'node:url';

const ROOT = join(dirname(fileURLToPath(import.meta.url)), '..');
const page = (dir) => `web/app/[lang]/${dir ? `${dir}/` : ''}page.tsx`;
const FILES = {
  '/': [page(''), 'web/lib/home.ts'],
  '/mapa': [page('mapa')],
  '/rutas': [page('rutas')],
  '/app': [page('app')],
  '/por-que-tequis': [page('por-que-tequis')],
  '/guia-practica': [page('guia-practica')],
  '/traslados': [page('traslados')],
  '/tours': [page('tours')],
  '/traslados/queretaro': [page('traslados/queretaro')],
  '/moverse': [page('moverse')],
  '/distancias': [page('distancias'), 'web/lib/distancias.ts'],
  '/para-negocios': [page('para-negocios')],
  '/quienes-somos': [page('quienes-somos')],
  // Fichas de evento con programa o con lo que se sabe de la siguiente edición.
  programas: ['web/lib/programas.ts'],
};

// `:(literal)`: los corchetes de [lang] son comodines para git.
const git = (...args) => execFileSync('git', args, { cwd: ROOT, encoding: 'utf8' }).trim();
const today = new Intl.DateTimeFormat('en-CA', { timeZone: 'America/Mexico_City' }).format(new Date());

const out = {};
for (const [key, files] of Object.entries(FILES)) {
  const paths = files.map((f) => `:(literal)${f}`);
  const date = git('status', '--porcelain', '--', ...paths) ? today : git('log', '-1', '--format=%cs', '--', ...paths);
  if (!date) throw new Error(`Sin fecha para ${key}: revisa la ruta de ${files.join(', ')}`);
  out[key] = date;
}
writeFileSync(join(ROOT, 'web/lib/lastmod.json'), `${JSON.stringify(out, null, 2)}\n`);
console.log(`lastmod de ${Object.keys(out).length} páginas → web/lib/lastmod.json`);
