#!/usr/bin/env node
// Distancias y tiempos en auto desde la parroquia de Tequis (frente a la Plaza Miguel Hidalgo) a cada destino, con el
// servidor público de OSRM (datos de OpenStreetMap). Sin tráfico: en la práctica se tarda más.
// Uso: node deploy/distancias-osrm.mjs docs/datos/destinos-coords-2026-11.json > salida.json
// Entrada: [{ key, name, lat, lng, ... }]. Salida: la misma lista con km (1 decimal) y min.
// Va despacio (1 petición por segundo) para no cargar el servidor de demostración de OSRM.
import { readFileSync } from 'node:fs';

const TEQUIS = { lat: 20.5234, lng: -99.8916 }; // Parroquia de Santa María de la Asunción, frente a la plaza (OSM node 4190907630)
const file = process.argv[2];
if (!file) {
  console.error('Uso: node deploy/distancias-osrm.mjs <destinos.json>');
  process.exit(2);
}
const dests = JSON.parse(readFileSync(file, 'utf8'));
const sleep = (ms) => new Promise((r) => setTimeout(r, ms));
const out = [];
for (const d of dests) {
  const url = `https://router.project-osrm.org/route/v1/driving/${TEQUIS.lng},${TEQUIS.lat};${d.lng},${d.lat}?overview=false`;
  try {
    const res = await fetch(url, { headers: { 'User-Agent': 'tequismagico-distancias/1.0' } });
    const j = await res.json();
    const r = j.routes?.[0];
    out.push({ ...d, km: r ? Math.round(r.distance / 100) / 10 : null, min: r ? Math.round(r.duration / 60) : null, osrm: j.code });
  } catch (e) {
    out.push({ ...d, km: null, min: null, osrm: String(e) });
  }
  await sleep(1100);
}
console.log(JSON.stringify(out, null, 2));
