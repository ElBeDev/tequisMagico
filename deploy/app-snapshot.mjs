#!/usr/bin/env node
// Copia de los datos que viaja dentro de la app iOS (Tequis Magico/Tequis Magico/Seed/), para que la
// app muestre los lugares, eventos y guías de verdad la primera vez que se abre aunque no haya señal.
// En cuanto hay conexión, la app los reemplaza con lo del API. Córrelo antes de cada versión que
// subas al App Store:
//
//   node deploy/app-snapshot.mjs
//
// Lugares y eventos salen del API del panel (los mismos que lee la web); guías, rutas, portada y
// créditos, del endpoint /api/app de la web. Para probar contra la web local:
//   APP_CONTENT_URL=http://localhost:3000/api/app node deploy/app-snapshot.mjs

import { mkdir, writeFile } from 'node:fs/promises';
import { dirname, join } from 'node:path';
import { fileURLToPath } from 'node:url';

const root = join(dirname(fileURLToPath(import.meta.url)), '..');
const out = join(root, 'Tequis Magico', 'Tequis Magico', 'Seed');
const PANEL = process.env.TEQUIS_API_URL ?? 'https://panel.tequismagico.com';
const CONTENT = process.env.APP_CONTENT_URL ?? 'https://tequismagico.com/api/app';

async function get(url) {
  const res = await fetch(url, { headers: { 'User-Agent': 'TequisMagico-snapshot/1.0' } });
  if (!res.ok) throw new Error(`${url} respondió ${res.status}`);
  return res.json();
}

const [places, events, content] = await Promise.all([
  get(`${PANEL}/api/places?limit=1000`),
  get(`${PANEL}/api/events?limit=1000`),
  get(CONTENT),
]);

if (!places.places?.length) throw new Error('El API no devolvió lugares: no se sobrescribe la copia.');
if (!content.guides?.length) throw new Error('/api/app no devolvió guías: no se sobrescribe la copia.');

await mkdir(out, { recursive: true });
await writeFile(join(out, 'seed-places.json'), JSON.stringify(places));
await writeFile(join(out, 'seed-events.json'), JSON.stringify(events));
await writeFile(join(out, 'seed-content.json'), JSON.stringify(content));

console.log(`Listo: ${places.places.length} lugares, ${events.events.length} eventos, ${content.guides.length} guías → ${out}`);
