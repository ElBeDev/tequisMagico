#!/usr/bin/env node
// Avisa a IndexNow (Bing, Yandex, Seznam, Naver…) de las páginas de tequismagico.com, para que las
// rastreen sin esperar. Bing es el índice de la búsqueda de ChatGPT, Copilot, DuckDuckGo y Yahoo; en
// nov 2026 el sitio no tenía ni una página en Bing (docs/web/plan-seo-2026-11.md, sección 6).
//
// Uso (desde la raíz del repo):
//   node deploy/indexnow.mjs                 # todas las URLs del sitemap (lo corre deploy.sh web)
//   node deploy/indexnow.mjs /lugar/x /en    # solo esas rutas
//
// La llave no es secreta: IndexNow la comprueba en https://tequismagico.com/<llave>.txt, que vive en
// web/public/. Si se cambia, cambia también ese archivo. Sin dependencias.

const SITE = 'https://tequismagico.com';
const KEY = 'e606765f023dd63a214b3f5abbf9a76a';
const ENDPOINT = 'https://api.indexnow.org/indexnow';

const args = process.argv.slice(2);
let urls;
if (args.length) {
  urls = args.map((p) => (p.startsWith('http') ? p : SITE + (p.startsWith('/') ? p : '/' + p)));
} else {
  const xml = await (await fetch(`${SITE}/sitemap.xml`)).text();
  urls = [...xml.matchAll(/<loc>([^<]+)<\/loc>/g)].map((m) => m[1].trim());
}
urls = [...new Set(urls)].filter((u) => u.startsWith(SITE));
if (!urls.length) {
  console.error('No hay URLs que avisar.');
  process.exit(1);
}

// La llave tiene que estar publicada antes de avisar, o IndexNow rechaza el envío (403).
const keyFile = await fetch(`${SITE}/${KEY}.txt`);
if (!keyFile.ok || (await keyFile.text()).trim() !== KEY) {
  console.error(`La llave no está publicada en ${SITE}/${KEY}.txt: despliega web/ primero.`);
  process.exit(1);
}

// IndexNow acepta hasta 10,000 URLs por envío.
for (let i = 0; i < urls.length; i += 10000) {
  const urlList = urls.slice(i, i + 10000);
  const res = await fetch(ENDPOINT, {
    method: 'POST',
    headers: { 'content-type': 'application/json; charset=utf-8' },
    body: JSON.stringify({ host: new URL(SITE).host, key: KEY, keyLocation: `${SITE}/${KEY}.txt`, urlList }),
  });
  // 200 = recibido; 202 = recibido, la llave se valida después. 403/422 = llave o URLs mal.
  const ok = res.status === 200 || res.status === 202;
  console.log(`IndexNow: ${urlList.length} URLs → ${res.status}${ok ? '' : ' ' + (await res.text()).slice(0, 200)}`);
  if (!ok) process.exitCode = 1;
}
