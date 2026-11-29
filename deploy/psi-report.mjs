#!/usr/bin/env node
// Reporte de PageSpeed Insights (Lighthouse) para tequismagico.com, en Markdown.
//
// Uso (desde la raíz del repo):
//   node deploy/psi-report.mjs                      # las páginas de PAGES, en celular y escritorio
//   node deploy/psi-report.mjs --mobile             # solo celular (o --desktop)
//   node deploy/psi-report.mjs --mobile --runs 3    # mediana de tres corridas: lo que hay que usar para comparar
//   node deploy/psi-report.mjs /lugar/la-granja     # otras rutas, en vez de PAGES
//   node deploy/psi-report.mjs > /tmp/psi.md        # a un archivo
//
// Llave: clave de API del proyecto tequis-magico de Google Cloud, restringida a PageSpeed Insights API.
// Va FUERA del repo: PSI_KEY=AIza… o, por omisión, el archivo ~/.config/tequis/psi-key.txt.
// Es gratis (25,000 consultas al día). Cada medición tarda unos 30 s: se corren de tres en tres.
//
// Son mediciones de laboratorio (un Moto G simulado con red 4G lenta, o una laptop) y varían mucho de
// una corrida a otra (la misma página dio 74 y 89 con minutos de diferencia): para comparar un antes
// y un después usa --runs 3, no una sola corrida. Los datos de usuarios reales
// (CrUX) solo aparecen cuando la página tiene tráfico suficiente en Chrome.

import { readFile } from 'node:fs/promises';
import { homedir } from 'node:os';
import { join } from 'node:path';

const ORIGIN = 'https://tequismagico.com';
const KEY_PATH = join(homedir(), '.config/tequis/psi-key.txt');
const args = process.argv.slice(2);
const flags = args.filter((a) => a.startsWith('--'));
const paths = args.filter((a) => a.startsWith('/'));
const RUNS = Math.max(1, Number(args[args.indexOf('--runs') + 1]) || 1);
const STRATEGIES = flags.includes('--mobile') ? ['mobile'] : flags.includes('--desktop') ? ['desktop'] : ['mobile', 'desktop'];
const CONCURRENCY = 3;

// Una página de cada plantilla: portada, listado, página por necesidad, ficha, guía, guía práctica, eventos e inglés.
const PAGES = [
  '/', '/lugares/hospedaje', '/lugares/hospedaje/con-alberca', '/lugar/plaza-miguel-hidalgo',
  '/guias/balnearios', '/guia-practica', '/eventos', '/en',
];

const secs = (v) => `${(v / 1000).toFixed(1)} s`;
const METRICS = [
  ['first-contentful-paint', 'FCP', secs], ['largest-contentful-paint', 'LCP', secs],
  ['total-blocking-time', 'TBT', (v) => `${Math.round(v)} ms`], ['cumulative-layout-shift', 'CLS', (v) => String(Math.round(v * 1000) / 1000)],
  ['speed-index', 'SI', secs], ['total-byte-weight', 'Peso', (v) => `${Math.round(v / 1024)} kB`],
];
const CATEGORIES = [['performance', 'Rendimiento'], ['accessibility', 'Accesibilidad'], ['best-practices', 'Prácticas'], ['seo', 'SEO']];
const STRATEGY_LABEL = { mobile: 'Celular', desktop: 'Escritorio' };

async function key() {
  if (process.env.PSI_KEY) return process.env.PSI_KEY.trim();
  try {
    return (await readFile(KEY_PATH, 'utf8')).trim();
  } catch {
    console.error(`No encuentro la llave en ${KEY_PATH}. Pon PSI_KEY=AIza… (ver el encabezado del script).`);
    process.exit(1);
  }
}

const KEY = await key();

async function measure(path, strategy) {
  const q = new URLSearchParams({ url: `${ORIGIN}${path === '/' ? '' : path}`, strategy, locale: 'es', key: KEY });
  for (const [c] of CATEGORIES) q.append('category', c);
  let last;
  for (let attempt = 0; attempt < 3; attempt++) {
    try {
      const res = await fetch(`https://www.googleapis.com/pagespeedonline/v5/runPagespeed?${q}`);
      if (res.ok) {
        const json = await res.json();
        const status = json.lighthouseResult?.audits?.['http-status-code']?.score;
        if (status === 0) return { error: 'la página no respondió 200 (¿ruta mal escrita?)' };
        return json;
      }
      last = `${res.status} ${(await res.json().catch(() => ({}))).error?.message ?? ''}`.trim();
      if (res.status < 500 && res.status !== 429) break; // un 400 no mejora reintentando
    } catch (e) {
      last = e.message;
    }
    await new Promise((r) => setTimeout(r, 5000 * (attempt + 1)));
  }
  throw new Error(last);
}

// Corre las tareas de `CONCURRENCY` en `CONCURRENCY`, conservando el orden.
async function pool(tasks) {
  const out = new Array(tasks.length);
  let next = 0;
  await Promise.all(Array.from({ length: CONCURRENCY }, async () => {
    while (next < tasks.length) {
      const i = next++;
      out[i] = await tasks[i]().catch((e) => ({ error: e.message }));
    }
  }));
  return out;
}

const table = (head, rows) => [`| ${head.join(' | ')} |`, `|${head.map(() => '---').join('|')}|`, ...rows.map((r) => `| ${r.join(' | ')} |`)].join('\n');
const pct = (s) => (s == null ? '—' : String(Math.round(s * 100)));
const median = (xs) => {
  const v = xs.filter((x) => typeof x === 'number').sort((a, b) => a - b);
  return v.length ? v[Math.floor((v.length - 1) / 2)] : null;
};

// Lo que Lighthouse marca por arreglar: avisos de rendimiento con calificación baja, del peor al mejor.
function issues(lh) {
  return lh.categories.performance.auditRefs
    .filter((r) => r.group === 'insights' || r.group === 'diagnostics')
    .map((r) => lh.audits[r.id])
    .filter((a) => a && a.score !== null && a.score < 0.9)
    .map((a) => {
      const saved = Math.max(0, ...Object.values(a.metricSavings ?? {}));
      return { title: a.title, value: a.displayValue, saved };
    })
    .sort((a, b) => b.saved - a.saved);
}

// El elemento que cuenta como LCP y en qué se le va el tiempo.
function lcp(lh) {
  const items = lh.audits['lcp-breakdown-insight']?.details?.items ?? [];
  const node = items.find((i) => i.type === 'node');
  const parts = (items.find((i) => i.type === 'table')?.items ?? []).map((p) => `${p.label.toLowerCase()} ${Math.round(p.duration)} ms`);
  if (!node) return null;
  return `\`${node.selector}\`${parts.length ? ` (${parts.join(', ')})` : ''}`;
}

// Datos de usuarios reales de Chrome, si Google tiene suficientes.
function field(r) {
  const m = r.loadingExperience?.metrics;
  if (!m) return null;
  const one = (k, label, div = 1, unit = ' ms') => (m[k] ? `${label} ${m[k].percentile / div}${unit} (${m[k].category.toLowerCase()})` : null);
  return [
    one('LARGEST_CONTENTFUL_PAINT_MS', 'LCP'), one('INTERACTION_TO_NEXT_PAINT', 'INP'),
    one('CUMULATIVE_LAYOUT_SHIFT_SCORE', 'CLS', 100, ''), one('EXPERIMENTAL_TIME_TO_FIRST_BYTE', 'TTFB'),
  ].filter(Boolean).join(', ');
}

const list = paths.length ? paths : PAGES;
const jobs = STRATEGIES.flatMap((strategy) => list.map((path) => ({ path, strategy })));
console.error(`Midiendo ${jobs.length} combinaciones${RUNS > 1 ? `, ${RUNS} veces` : ''} (unos ${Math.ceil((jobs.length * RUNS / CONCURRENCY) * 0.6)} min)…`);
// Las corridas van una ronda tras otra, no todas juntas: PageSpeed devuelve el mismo resultado si se
// le pide la misma página dos veces seguidas.
const rounds = [];
for (let r = 0; r < RUNS; r++) rounds.push(await pool(jobs.map((j) => () => measure(j.path, j.strategy))));
// Por combinación: las corridas que salieron bien y, para el detalle, la de rendimiento mediano.
const runs = jobs.map((_, i) => rounds.map((round) => round[i]).filter((r) => !r.error));
const results = jobs.map((_, i) => {
  if (!runs[i].length) return rounds[0][i];
  const byScore = [...runs[i]].sort((a, b) => a.lighthouseResult.categories.performance.score - b.lighthouseResult.categories.performance.score);
  return byScore[Math.floor((byScore.length - 1) / 2)];
});

console.log(`# PageSpeed de tequismagico.com — ${new Date().toLocaleDateString('sv')}\n`);
console.log(`Mediciones de laboratorio (Lighthouse)${RUNS > 1 ? `, mediana de ${RUNS} corridas` : ''}. Calificaciones de 0 a 100; 90 o más es "bueno".\n`);

for (const strategy of STRATEGIES) {
  console.log(`## ${STRATEGY_LABEL[strategy]}\n`);
  const rows = [];
  jobs.forEach((j, i) => {
    if (j.strategy !== strategy) return;
    const r = results[i];
    if (r.error) return rows.push([j.path, `error: ${r.error}`, ...Array(CATEGORIES.length + METRICS.length - 1).fill('—')]);
    const all = runs[i].map((x) => x.lighthouseResult);
    rows.push([
      j.path,
      ...CATEGORIES.map(([c]) => pct(median(all.map((lh) => lh.categories[c]?.score)))),
      ...METRICS.map(([id, , fmt]) => {
        const v = median(all.map((lh) => lh.audits[id]?.numericValue));
        return v == null ? '—' : fmt(v);
      }),
    ]);
  });
  console.log(table(['Página', ...CATEGORIES.map(([, l]) => l), ...METRICS.map(([, l]) => l)], rows));
  console.log();
}

console.log('## Qué marca Lighthouse por página\n');
jobs.forEach((j, i) => {
  const r = results[i];
  if (r.error) return;
  const lh = r.lighthouseResult;
  console.log(`### ${j.path} — ${STRATEGY_LABEL[j.strategy].toLowerCase()} (${pct(lh.categories.performance.score)})\n`);
  const el = lcp(lh);
  if (el) console.log(`- Elemento LCP: ${el}`);
  const real = field(r);
  if (real) console.log(`- Usuarios reales (CrUX, 28 días): ${real}`);
  const found = issues(lh);
  if (!found.length) console.log('- Sin avisos de rendimiento.');
  for (const f of found) {
    const extra = [f.value?.replace(/ /g, ' '), f.saved ? `hasta ${Math.round(f.saved)} ms` : null].filter(Boolean).join('; ');
    console.log(`- ${f.title}${extra ? ` (${extra})` : ''}`);
  }
  // Lo que no es rendimiento y no pasa: accesibilidad, prácticas y SEO.
  for (const [c, label] of CATEGORIES.slice(1)) {
    const failed = (lh.categories[c]?.auditRefs ?? []).map((ref) => lh.audits[ref.id]).filter((a) => a && a.score !== null && a.score < 0.9);
    if (failed.length) console.log(`- ${label}: ${failed.map((a) => a.title).join('; ')}`);
  }
  console.log();
});
