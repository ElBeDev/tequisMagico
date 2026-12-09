# Fase 1 de monetización: avance

Bitácora de la fase 1 del [plan de monetización](plan-monetizacion-hoteles.md): qué se hizo, cómo se hizo, qué falta y en qué orden. **Se actualiza al terminar cada paso.** Las redes de afiliados están en [`afiliados/`](afiliados/README.md).

Empezó el 28 nov 2026. Meta: tenerla en línea antes de la temporada de la Villa Navideña (abre el 13 dic 2026).

## Estado

| Paso | Estado | Dónde |
|---|---|---|
| Migración de la base (`ref_code`, `cta_override`, `place_booking_links`, `click_events`) | ✅ Corrida en el VPS (28 nov 2026) | `database/databasemigration_monetizacion_2026-11-28.sql` |
| `/go/` en el panel: redirige y registra clics; registra vistas y tel/mailto por POST | ✅ En producción | `web-admin/app/go/[id]/[channel]/route.ts`, `web-admin/lib/go.ts` |
| API: cada lugar trae `ref_code`, `cta_override` y `booking_links` | ✅ En producción | `web-admin/app/api/places/route.ts` |
| Panel: editor de plataformas por lugar (y canal forzado) | ✅ En producción | `web-admin/app/admin/places/BookingLinksEditor.tsx`, `web-admin/app/api/places/[id]/booking-links/route.ts` |
| Panel: página "Clics y vistas" | ✅ En producción | `web-admin/app/admin/clics/page.tsx` |
| Caddy: `tequismagico.com/go/*` → panel | ✅ En producción (`handle /go/*` → 127.0.0.1:3100; el resto en su propio `handle`). Copia del anterior: `/etc/caddy/Caddyfile.antes-go` | `deploy/Caddyfile` |
| Web: todos los botones de salida de las fichas pasan por `/go/` | ✅ En producción | `web/app/[lang]/lugar/[slug]/page.tsx`, `web/lib/go.ts`, `web/components/Track.tsx` |
| Web: bloque "Reserva tu estancia" en hospedaje, con aviso de afiliado y barra fija en celular | ✅ En producción | lo mismo |
| Web: vistas de ficha (`sendBeacon`) | ✅ En producción | `web/components/Track.tsx` |
| Web: "¿Es tu negocio?" en todas las fichas | ✅ En producción | ficha |
| Web: `Disallow: /go/` en `robots.ts` | ✅ En producción | `web/app/robots.ts` |
| Guía de Navidad: sección "Dónde dormir" con 9 hoteles del centro y botón de reserva | ✅ En producción (ES y EN) | `web/lib/guides.ts`, `web/lib/i18n/guides-en.ts` |
| Revisión de plataformas de los 58 alojamientos | ✅ Investigada · ✅ Comprobada en Booking (28 activas, 12 ya no existen, 2 con otro nombre) · ✅ SQL de carga probado en local (29 Booking + 2 Airbnb) · ✅ Visto bueno del dueño (28 nov) · ✅ Cargado en el VPS | [`../datos/hospedaje-plataformas-2026-11.md`](../datos/hospedaje-plataformas-2026-11.md) |
| Aviso de privacidad: sección de afiliados | ⬜ Al aprobarse Booking (texto listo en [`afiliados/cj.md`](afiliados/cj.md)) | `web/app/[lang]/privacidad/page.tsx` |
| Plantilla de afiliado de Booking en el panel (`AFFILIATE_BOOKING`) | ⬜ Al aprobarse Booking | `/etc/tequis/` en el VPS |
| App iOS | Fase 2 | |

## Cómo quedó armado

### `/go/`

- **URL:** `https://tequismagico.com/go/<place_id>/<canal>?src=<página>&lang=es|en`. Caddy la manda al panel, que es el único que lee la base.
- **GET** registra el clic (si no es un bot conocido) y redirige con un 302:
  - **Plataformas** (`booking`, `airbnb`…): a la URL guardada en `place_booking_links`. Si existe la variable `AFFILIATE_<PLATAFORMA>` en el panel, la envuelve en el enlace de afiliado con el SID `<ref>_<src>_<lang>`, por ejemplo `H012_guia-navidad_es`.
  - **WhatsApp:** `wa.me` con el mensaje ya escrito y el código del lugar: "¡Hola! Los vi en Tequis Mágico y quisiera información. (Ref: TM-H012)".
  - **Web propia, Maps, Facebook e Instagram:** su URL.
  - **Si el dato no existe** (cambió en el panel y la web aún no se entera), va a la portada y no registra nada.
- **POST** solo registra: la vista de la ficha (`/go/<id>/view`) y los enlaces que no se pueden redirigir (`phone`, `email`, `owner`).
- **Qué se guarda en `click_events`:** lugar, tipo (`click` o `view`), canal, página de origen, idioma, web o app, y fecha. **Sin cookies, sin IP y sin datos personales.**
- **Encabezados:** `Cache-Control: no-store`, `X-Robots-Tag: noindex` y `Referrer-Policy: strict-origin-when-cross-origin`. La web **nunca** pone `rel="noreferrer"` en estos enlaces, porque CJ reporta los clics sin origen ([`afiliados/booking.md`](afiliados/booking.md)).

### Qué botón sale (`web/lib/go.ts`, `bookingCtas`)

1. Canal forzado (`cta_override`), si hay acuerdo con el negocio.
2. Plataformas con afiliado ("Ver precios en Booking.com").
3. Plataformas sin afiliado ("Ver en Airbnb").
4. WhatsApp, web propia, teléfono.

Mientras Booking no apruebe, la plantilla de afiliado no existe y Booking cuenta como "sin afiliado". El botón queda "Ver en Booking.com", sin aviso de afiliado y con `rel="nofollow noopener"`. Al poner la variable en el panel, en 5 minutos todo cambia solo a "Ver precios en Booking.com", con aviso y `rel="sponsored"`.

### Códigos de lugar

`TM-` + letra de categoría + número: H hospedaje, G gastronomía, E experiencias, T turístico, C compras. Los existentes se numeraron por orden alfabético; un lugar nuevo recibe el siguiente número de su categoría (trigger `places_ref_code`). **Un código nunca cambia**: ya puede estar en un mensaje de WhatsApp de un cliente.

## Pruebas en local (28 nov 2026)

Contra una copia de los 172 lugares en una base local (`tequis_monet_prueba`), con el panel en el puerto 3100 y la web en el 3200:

- **Migración:** corre dos veces sin errores. Códigos `TM-H001` a `TM-H058`, etc., sin repetidos. Un lugar nuevo recibe `TM-H059`.
- **`/go/`:**
  - Booking redirige con la plantilla de prueba y el SID `H012_tipo-con-alberca_es`.
  - WhatsApp sale con el mensaje y el código.
  - Un canal que no existe, o un lugar sin web, manda a la portada.
  - Un bot (Googlebot) no se registra.
  - El POST de vista y el de teléfono devuelven 204 y se registran.
- **Editor de plataformas:**
  - Sin sesión: 401.
  - Una URL de otra plataforma se rechaza.
  - Una URL con parámetros se guarda limpia.
- **Ficha de La Granja:**
  - El bloque de reservar sale arriba de los datos de contacto.
  - Los enlaces llevan los `rel` correctos y ninguno lleva `noreferrer`.
  - En celular (390 px) no ensancha la página y la barra fija queda abajo.
- **Guía de Navidad:** cada hotel lleva su botón, medido como `guia:navidad`.
- **Build de producción del panel** (`next build`): pasa. La web pasa `tsc` y `eslint` en los archivos tocados.
- **SQL de carga de plataformas:** corre en la base local (28 Booking + 2 Airbnb) y se puede repetir.

## Despliegue (28 nov 2026)

Hecho con el visto bueno del dueño, en este orden:
1. **Respaldo:** `/srv/tequis/backups/db-antes-monetizacion-2026-11-28.dump` (235 lugares, 172 activos).
2. **Migración:** códigos para los 235 lugares, activos o no, sin repetidos. Hospedaje va de `TM-H001` a `TM-H066`. **Los códigos de producción no son los de la prueba local** (La Granja es `TM-H013`), porque en producción también cuentan los lugares inactivos.
3. **Carga:** 29 de Booking y 2 de Airbnb, en 30 alojamientos (Villas Amalur tiene los dos).
4. **Panel:** desplegado. El API trae `booking_links`, y `/go/` responde.
5. **Caddy:** validado y recargado. `tequismagico.com/go/...` responde 302 al destino, y la portada, `/lugares` y `/en/places` siguen en 200.
6. **Web:** desplegada; IndexNow, 424 URLs. En producción:
   - la ficha de La Granja tiene el bloque "Reserva tu estancia" con "Ver en Booking.com" (sin afiliado todavía);
   - todos sus enlaces de salida van por `/go/` y ninguno lleva `noreferrer`;
   - `robots.txt` tiene `Disallow: /go/`;
   - la guía de Navidad muestra "Dónde dormir" con sus botones `guia:navidad`.
7. **Prueba de registro:** un clic y una vista con User-Agent de iPhone y `src=prueba` quedaron en `click_events` y después se borraron. Las pruebas con User-Agent de bot no se registran, como debe ser.

Los cambios van en los commits `7c150f2` (trabajo anterior pendiente) y `f6fd34c` (esta fase).

## Lo que sigue, en orden

1. ✅ Comprobar las URLs de Booking en el Chrome del dueño (28 nov 2026, anotado en [`../datos/hospedaje-plataformas-2026-11.md`](../datos/hospedaje-plataformas-2026-11.md#comprobación-en-booking)).
2. ✅ SQL de carga: `database/databaseseed_plataformas_2026-11.sql` (29 Booking + 2 Airbnb), probado en local.
3. ✅ Visto bueno del dueño para cargar y desplegar (28 nov 2026). St. George se carga (en Booking ya es "Hotel Omenia", misma ficha en Expedia). Villa Florencia no, hasta que contesten. Los Airbnb de confianza media quedan sin cargar.
4. ✅ **Desplegado el 28 nov 2026** (ver "Despliegue"). Los comandos, para la próxima vez. **Desplegar, con el sí del dueño**, en este orden (el API nuevo lee tablas que la migración crea). Comandos:
   ```
   # 1. respaldo
   ssh root@72.60.173.175 "sudo -u tequis pg_dump -Fc -d tequis -f /srv/tequis/backups/db-antes-monetizacion.dump"
   # 2 y 3. migración y carga
   ssh root@72.60.173.175 "sudo -u tequis psql -d tequis -v ON_ERROR_STOP=1" < database/databasemigration_monetizacion_2026-11-28.sql
   ssh root@72.60.173.175 "sudo -u tequis psql -d tequis -v ON_ERROR_STOP=1" < database/databaseseed_plataformas_2026-11.sql
   # 4. panel
   deploy/deploy.sh panel
   # 5. Caddy: subir deploy/Caddyfile a /etc/caddy/Caddyfile, validar y recargar
   # 6. web
   deploy/deploy.sh web
   ```
   Los pasos, en palabras:
   1. Respaldo de la base.
   2. Migración en el VPS.
   3. Carga de plataformas.
   4. `deploy/deploy.sh panel`.
   5. Caddy con la regla de `/go/`.
   6. `deploy/deploy.sh web`.
5. ✅ Probado en producción (ver "Despliegue"). Pendiente: revisar en unos días la página "Clics y vistas" del panel con datos reales.
6. **Cuando Booking apruebe:**
   1. Sacar la plantilla de enlace profundo de `booking.cj.com`.
   2. Ponerla como `AFFILIATE_BOOKING` en `/etc/tequis/` y reiniciar el panel.
   3. Publicar la sección de afiliados del aviso de privacidad.
   4. Revisar que el aviso de afiliado salga en las fichas.

## Lo que se encontró en el camino

- **Booking solo paga si la persona reserva en la misma sesión** del navegador. Por eso el botón lleva directo a la página del hotel, y el selector de fechas (fase 2) sube de prioridad.
- **CJ reporta los clics que llegan sin página de origen.** En la web no pasa, pero en la app sí (Safari abierto desde la app no manda origen): hay que resolverlo antes de poner enlaces de afiliado en la app.
- **Datos de la base por revisar**, salidos de la revisión de plataformas:
  - Neptuno y Casa Jasave en la misma dirección.
  - Posible cambio de nombre de Villa Florencia y de San Carlos.
  - Hotel Sauces y Sol y Fiesta con un operador nuevo ("OHMS").
  - Villas Tequisquiapan posiblemente cerrado hasta enero de 2026.
- **12 alojamientos ya no existen en Booking**, entre ellos dos del centro que recomienda la guía de Navidad (Matian y Suites Poza Real): en la guía salen con su WhatsApp o su web, que siguen bien.
- **St. George Spa & Temazcal parece llamarse ahora "Hotel Omenia"** (misma dirección en Booking).
- **Al menos 8 alojamientos de Booking no están en el panel** (lista en la tabla de plataformas): candidatos para dar de alta.
- **Revisión de clics del 3 dic 2026: casi todos son de un bot.** `click_events` tenía 116 clics (29 nov–3 dic), pero ~106 vienen de un bot que no se filtra por User-Agent: navegador completo (Chrome/Edge/Firefox normales, con `Sec-Fetch-User: ?1` y `Referer` de nuestras páginas), `Accept-Language: en-US` aun en páginas en español, **una IP distinta por petición** (proxies residenciales de todo el mundo, ninguna carga la página) y ráfagas de 2 a 4 clics al mismo botón en el mismo minuto. Le pega sobre todo a `/lugares/hospedaje/con-alberca-climatizada`, `con-pozas-privadas`, `/distancias`, `/moverse` y `/traslados/queretaro`. Clics de personas reales que no eran del dueño: 2 (WhatsApp de Il Sapore Italiano el 1 dic; llamada a Hotel Asunción el 2 dic). Ningún clic real a Booking, Expedia, Vrbo ni tours todavía. Las vistas sí son reales en su mayoría: de 84 en el log, ~39 de personas (casi todas IPs mexicanas, celular), 26 del dueño y 19 del crawler de Meta (66.220/173.252/69.63/69.171, ejecuta JS). Cómo se revisó: `/var/log/caddy/access.log` (JSON, con IP y encabezados) cruzado contra la base; una IP "humana" carga páginas antes del clic, una del bot solo pide `/go/`. **Pendiente:** filtrar ese tráfico antes de que las plataformas lo vean como clics inválidos (ideas: no registrar un clic si ya hubo uno igual de lugar/canal/origen en los últimos 2 min, o exigir un token corto que ponga la página al cargar).
- **Filtro del bot puesto (8 dic 2026).** La web le pone `?h=<hora>` a cada enlace `/go/` con JavaScript al tocarlo (`GO_STAMP` en `web/app/[lang]/layout.tsx`; `Track.tsx` también). Sin esa marca, y si no es de la app (`p=app`), el clic se guarda con `click_events.suspect = true`, no cuenta en "Clics y vistas" ni en el reporte por negocio, y redirige a la plataforma **sin** el enlace de afiliado: Booking y CJ ya no reciben esos clics con nuestro código. El panel dice cuántos se descartaron en el periodo. Historial: se cruzó cada clic con el log de Caddy, y solo quedaron como válidos los de IPs que habían cargado alguna página. Se excluyeron la IP del dueño (sus pruebas) y el rastreador `62.109.14x`, que pide solo HTML cada 20 s con una IP distinta. Resultado: de 397 clics, 29 válidos (Instagram 8, Maps 5, Booking 3, Civitatis 3, WhatsApp 3, web 3, Expedia 2, teléfono 1, "¿Es tu negocio?" 1). Probado en producción con `curl` (sin marca va directo a Booking; con marca, por CJ) y en Chrome (el HTML llega sin marca y cada enlace la recibe al tocarlo).
