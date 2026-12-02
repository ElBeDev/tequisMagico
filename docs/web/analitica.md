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

## Pendiente: abrir el tablero (lo hace el dueño)

Umami se instala con un usuario `admin` y una contraseña de fábrica que es pública (`umami`). Por eso Caddy solo deja pasar `/stats/script.js` y `/stats/api/send`, y el resto de `/stats/` da 404. La contraseña la cambia el dueño, no Claude:

1. En la Terminal de la Mac: `ssh -L 3300:127.0.0.1:3300 root@72.60.173.175` y dejarla abierta.
2. En el navegador: `http://localhost:3300/stats/login`, entrar con `admin` / `umami`.
3. Settings → Profile → Change password. Guardar la nueva en el gestor de contraseñas.
4. Avisar a Claude para quitar el `respond 404` de `/stats/*` en `deploy/Caddyfile`. Así el tablero queda en `https://panel.tequismagico.com/stats`.

Desde el 2 dic 2026 el tablero ya abre en `https://panel.tequismagico.com/stats/login`, pero solo desde la IP del dueño (`@stats_dueno` en `deploy/Caddyfile`, `remote_ip`), para que cambie la contraseña sin túnel. Desde cualquier otra IP sigue dando 404. Cuando la cambie, se quitan `@stats_dueno` y el `respond 404` y el tablero queda abierto con su login.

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

La base `umami` no entra en el respaldo diario de `tequis`, que es solo esa base. Si las estadísticas importan, agregar `pg_dump -d umami` a `tequis-backup.service`.
