# Analítica del sitio (Umami)

Desde el 2 dic 2026, tequismagico.com cuenta visitas con **Umami 3.5.0**, de código abierto e instalado en nuestro VPS. Por qué Umami y no Google Analytics ni Microsoft Clarity:
- no usa cookies, así que no hace falta banner;
- no guarda la IP;
- los datos se quedan en nuestro servidor.

Plan: [`plan-crecimiento-2026-12.md`](plan-crecimiento-2026-12.md) (B1).

## Cómo está armado

| Qué | Dónde |
|---|---|
| Código | `/srv/umami` (clonado del tag `v3.5.0` de github.com/umami-software/umami) |
| Base | Base `umami` y usuario `umami` en el mismo Postgres del VPS |
| Variables | `/etc/tequis/umami.env` (root:tequis, 640): `DATABASE_URL`, `APP_SECRET`, `BASE_PATH=/stats`, `PORT=3300`. Nunca en el repo |
| Servicio | `tequis-umami` (systemd), `next start -H 127.0.0.1 -p 3300`, usuario `tequis` |
| URL | `https://panel.tequismagico.com/stats/…` (Caddy, ver `deploy/Caddyfile`). No hizo falta DNS nuevo |
| Sitio en Umami | "Tequis Mágico", `website_id` `f6fe8b85-d7a2-4a0d-9df7-540468c836bf` (es público: va en el HTML) |
| Script | En `<head>` de `web/app/[lang]/layout.tsx`, con `data-domains="tequismagico.com"` (no cuenta en local) y `data-do-not-track="true"` |
| Eventos | Botones con `data-umami-event`: `compartir` (vía `menu`, `copiar` o `whatsapp`), `calendario` (`ics` o `google`), `cerca-de-mi`, `viaje-imprimir`, `viaje-compartido-guardado` |
| Aviso de privacidad | Sección "Datos que recopilamos" (ES y EN) |

Los clics de salida (Booking, WhatsApp, web…) se siguen contando aparte, en `/go/` y en la página "Clics y vistas" del panel. Umami cuenta las visitas y lo que pasa dentro del sitio.

## Tablero

En `https://panel.tequismagico.com/stats/login`, con el usuario `admin` y la contraseña que puso el dueño el 2 dic 2026 (la de fábrica, `umami`, ya da 401). Caddy pasa todo `/stats*` a Umami (`deploy/Caddyfile`). La contraseña no va en el repo ni la guarda Claude.

## Actualizar Umami

```
ssh root@72.60.173.175
cd /srv/umami && sudo -u tequis git fetch --depth 1 origin tag vX.Y.Z && sudo -u tequis git checkout vX.Y.Z
sudo -u tequis -H corepack pnpm@<versión de "engines" en package.json> install --frozen-lockfile
sudo -u tequis -H bash -c 'set -a; . /etc/tequis/umami.env; set +a; pnpm run build'
systemctl restart tequis-umami
```

Dos trampas de la instalación del 2 dic 2026:
- El `package.json` exige una versión exacta de pnpm (`engines`). Corepack baja la más nueva y falla con `ERR_PNPM_UNSUPPORTED_ENGINE`. Se arregla con `corepack install -g pnpm@12.3.4` como usuario `tequis`, porque el build vuelve a llamar a `pnpm` por dentro.
- El build corre las migraciones de la base y baja la base GeoLite2 (país y ciudad aproximados). Tarda unos 5 minutos en este VPS de 1 CPU.

## Respaldo

Desde el 2 dic 2026, `deploy/tequis-backup` (en el VPS, `/usr/local/bin/tequis-backup`) guarda también `umami-<fecha>.dump` cada día, con el usuario de Umami (lee `DATABASE_URL` de `/etc/tequis/umami.env`, que el grupo `tequis` puede leer). Se borran a los 14 días, como los demás.

## Bots en el tablero

Desde el 7 dic 2026 llegan ~25 sesiones diarias de **Singapur y Beijing** (idioma `zh-CN`, sin referente, una página, pantallas de laptop con tamaños distintos cada vez): un rastreador con navegador real. Son casi la mitad de los visitantes. Para ver lo real, elige el segmento **"Sin bots (sin Singapur ni China)"** arriba del tablero (creado el 17 dic 2026 directo en la tabla `segment` de Umami: país distinto de SG y de CN). Detalle en [`revision-2026-12-17.md`](revision-2026-12-17.md).
