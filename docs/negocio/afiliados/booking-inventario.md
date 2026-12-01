# Booking: inventario de fichas y servicios

Qué tenemos ligado a Booking, qué no, por qué, y cómo repetir la revisión. **Es la fuente de verdad para Booking**: se actualiza cada vez que se revisa, se carga o se decide algo. El contrato, los pagos y las reglas del programa están en [`booking.md`](booking.md).

**Última revisión completa:** 1 dic 2026, en el Chrome del dueño. **Siguiente:** marzo de 2027 (cada tres meses).

## Estado en una línea

Programa **Booking.com LATAM** por CJ, aprobado y cobrando desde el 1 dic 2026 (`AFFILIATE_BOOKING`, AID 17293137). **37 de 64 alojamientos** tienen su ficha de Booking ligada (30 de antes, comprobadas, más 7 del 1 dic: ver 1b). Fuera de hospedaje, solo se usa el **taxi**.

## Dónde sale Booking en el sitio

| Lugar | Cómo | Nota |
|---|---|---|
| Fichas de hospedaje | Botón principal de reserva (`bookingCtas` en `web/lib/go.ts`: primero las plataformas con afiliado y, entre ellas, Booking primero por `PLATFORM_ORDER`) | Expedia y Hoteles.com quedan como secundarios. Un `cta_override` en el panel lo cambia |
| "Dónde dormir cerca" y "Se reservan en línea" (`StayNearby`) | Solo hospedaje con `content_verified` y plataforma (21 con Booking) | Nunca en páginas de vino, cerveza o bares (`isAlcoholRelated`) |
| `/traslados`, guía práctica | Taxi de Booking (`/go/x/booking-taxi`) | Cubre los aeropuertos de la CDMX (AICM) y de Querétaro (AIQ) con precio fijo; no el AIFA |
| App iOS | Los mismos botones, por `/go/…?p=app` (página intermedia para que el clic llegue con origen) | |

Cada clic sale como `https://www.anrdoezrs.net/click-101945333-17293137?url=<página de Booking>&sid=<ref_code>_<src>_<lang>`, por ejemplo `H028_ficha_es`. **El SID dice en el reporte de CJ qué ficha y qué página dejaron la reserva.**

## 1. Alojamientos con Booking (30)

Comprobados el 1 dic 2026: la página existe (no redirige a la búsqueda) y el nombre, la calle y las coordenadas de sus datos estructurados coinciden con el panel. Las reseñas son las de Booking, solo para saber cuánto mueve cada uno; **no se publican** en el sitio.

| Ref | Alojamiento (panel) | Ficha de Booking (`/hotel/mx/…`) | Nombre en Booking | Reseñas | ¿Paga otra plataforma? |
|---|---|---|---|---|---|
| H004 | Cabañas Quinta Rancho Viejo | `quinta-rancho-viejo-tequisquiapan` | Quinta RANCHO VIEJO | — | Expedia, Hoteles.com |
| H009 | Hotel & Spa Hacienda Tres Vidas | `amp-spa-hacienda-tres-vidas` | igual | 53 | Expedia, Hoteles.com |
| H011 | Hotel Boutique Bello Atardecer | `bello-atardecer-boutique` | Bello atardecer - hotel boutique | 63 | **Solo Booking** |
| H012 | Hotel Boutique Casa Grande | `boutique-casa-grande-tequisquiapan` | Hotel Casa Grande | 56 | **Solo Booking** |
| H013 | Hotel Boutique La Granja | `boutique-la-granja` | igual | 211 | Expedia, Hoteles.com |
| H016 | Hotel Bugambilias Rooms | `bugambilias-rooms` | Casa Bugambilias Rooms | 23 | **Solo Booking** |
| H018 | Hotel Casa Jasave ⚠️ | `casa-jasave` | Casa Jasave Hotel | 223 | **Solo Booking** |
| H019 | Hotel Casa de Vino | `casa-de-vino` | igual | 352 | Expedia, Hoteles.com |
| H021 | Hotel El Mirador ⚠️ | `el-mirador-tequisquiapan` | igual | 167 | Expedia, Hoteles.com |
| H023 | Hotel Elohim ⚠️ | `elohim` | Hotel Elohim | 35 | **Solo Booking** |
| H027 | Hotel La Plaza de Tequisquiapan | `la-plaza-de-tequisquiapan` | igual | 715 | Expedia, Hoteles.com |
| H028 | Hotel La Querencia | `la-querencia-tequisquiapan` | igual | 63 | Expedia, Hoteles.com |
| H029 | Hotel La Rinconada ⚠️ | `la-rinconada` | Hotel La Rinconada Tequisquiapan | 60 | Expedia, Hoteles.com |
| H031 | Hotel Los Mezquites ⚠️ | `los-mezquites-tequisquiapan` | igual | 147 | **Solo Booking** |
| H034 | Hotel Quinta Tequisquiapan | `quinta-tequisquiapan` | igual | 304 | Expedia, Hoteles.com |
| H035 | Hotel Real de San José | `real-de-san-jose` | igual | 103 | Expedia, Hoteles.com |
| H036 | Hotel Real de TX | `real-de-tx` | igual | 133 | **Solo Booking** |
| H037 | Hotel Río Tequisquiapan | `rio-tequisquiapan` | igual | 525 | Expedia, Hoteles.com |
| H038 | Hotel San Carlos | `best-western-tequisquiapan` | **Hecthorny San Carlos Tequisquiapan, BW Signature Collection** | 499 | Expedia, Hoteles.com |
| H040 | Hotel Sol y Fiesta | `sol-y-fiesta` | igual | 553 | Expedia, Hoteles.com |
| H041 | Hotel St. George Spa & Temazcal ⚠️ | `saint-george-spa-amp-temazcal` | **Hotel Omenia** | 312 | Expedia, Hoteles.com |
| H043 | Hotel Villa Antigua | `villa-antigua` | Villa Antigua | 179 | Expedia, Hoteles.com |
| H045 | Hotel Villas Tequisquiapan | `villas-tequisquipan` | Villas Tequisquipan (sic) | 236 | Expedia, Hoteles.com |
| H049 | La Casona Tequisquiapan Hotel & Spa | `la-casona-tequis` | igual | 701 | Expedia, Hoteles.com |
| H053 | Posada San Francisco ⚠️ | `posada-san-francisco-tequisquiapan` | igual | 117 | **Solo Booking** |
| H054 | Posada San Javier ⚠️ | `posada-san-javier-tequisquiapan` | igual | 137 | **Solo Booking** |
| H058 | Posada del Virrey | `posada-del-virrey-tequisquiapan` | igual | 64 | Expedia, Hoteles.com |
| H060 | Quinta Los Vela | `quinta-los-vela` | igual | 26 | Expedia, Hoteles.com |
| H062 | Salterra Glamping | `salterra-glamping` | igual | 48 | Expedia, Hoteles.com |
| H066 | Villas Amalur ⚠️ | `villas-amalu` | Villas Amalur | 371 | Expedia, Hoteles.com, Airbnb |

⚠️ = `content_verified = false` en el panel: la ficha avisa "Todavía no confirmamos…", no sale en "Dónde dormir cerca" y, si no tiene web, no se indexa en Google. **Confirmar estos 9 es lo que más ayuda a Booking**: con eso entran a "Dónde dormir cerca" y a Google.

Los 9 marcados "Solo Booking" **no ganaban nada hasta el 1 dic** (no están en Expedia ni en Hoteles.com).

### 1b. Ligados el 1 dic 2026 (`database/databaseseed_hospedaje_booking_2026-12-01.sql`)

Decisión del dueño ("todo sí"). **Fotos reales el mismo día** (`database/databasefix_fotos_altas_booking_2026-12-01.sql`, créditos en `docs/datos/creditos-imagenes.md`): Maridelfi y El Patio de su web propia (y quedan **confirmados**: la web coincide en dirección y teléfono); Casa Martha y La Herencia de su Facebook oficial (siguen sin confirmar: sin actividad en 2026 o teléfono distinto). **Gran Misiones** no tiene ninguna cuenta propia (y en TripAdvisor solo hay una foto de Cadereyta): se dio de baja, porque un negocio sin presencia propia no va en el sitio aunque esté en las plataformas. Firenze, Villa 12 y Pahpaqui conservan sus fotos de antes.

| Ref | Alojamiento | Booking | Reseñas | Otras que pagan | Qué fue |
|---|---|---|---|---|---|
| H044 | **Gran Hotel Firenze** (antes "Hotel Villa Florencia") | `gran-firenze-tequisquiapan1` | 487 | Expedia, Hoteles.com | Renombrado; el dueño confirmó que es el mismo hotel. Redirección `hotel-villa-florencia → gran-hotel-firenze` |
| H042 | Hotel Villa 12 | `villa-12-tx` | 140 | Expedia | Reactivado (sí opera) |
| H006 | Casa Pahpaqui | `hostal-pahpaqui` | 167 | — | Reactivado (sí opera). Redirección `hostal-pahpaqui → casa-pahpaqui` |
| H067 | Hotel Maridelfi | `maridelfi` | 141 | Expedia | Alta (plataformas + DENUE + Turismo). Alberca |
| H069 | Hotel Boutique La Herencia | `boutique-la-herencia` | 19 | Expedia, Hoteles.com | Alta (plataformas + Turismo). Cierra del 22 dic al 3 ene |
| H070 | Casa Martha Hotel Boutique | `casa-martha-tequisquiapan` | 114 | — | Alta (plataformas + Turismo) |
| H071 | Hotel El Patio | `el-patio-tequisquiapan` | 62 | Expedia, Hoteles.com | Alta (plataformas + DENUE + Turismo). Se descartó que sea hotel de paso |
| H068 | ~~Gran Misiones Tequisquiapan~~ | **no está en Booking** | — | (Expedia, Hoteles.com) | **Dado de baja el mismo día** (`databasefix_baja_gran_misiones_2026-12-01.sql`): sin nada propio en línea; regla del dueño del 19 nov. Sigue en prospectos |

## 2. Alojamientos sin Booking (28)

Se buscaron dos veces: en la lista completa del pueblo (68 alojamientos) y con una búsqueda de Booking por las coordenadas de cada uno (radio de 1 km, lo más cercano primero). **Ninguno está en Booking con su nombre y su dirección** (Villa Florencia sí: pasó a 1b como Gran Hotel Firenze).

| Alojamiento | Qué hay en Booking | Qué hacer |
|---|---|---|
| Hotel Asunción (Olivo 12) | "Casa Gloria Tequisquiapan" (Olivo 16), a 40 m, 86 reseñas, "hostal o pensión" | Otro nombre y otro número: **no se liga**. Vale preguntar al negocio si es el mismo |
| Hospedaje Villa Campestre, Bungalows Tequisquiapan | "Tequisquiapan Encantó" (`encanto-bordo-blanco`), Camelinas 103, San Nicolás, a 300–350 m, 2 reseñas | Otro nombre y otra calle: **no se liga** |
| Hotel Sauces | Ya no tiene ficha (la de "OHMS Sauces" desapareció) | Paga por Expedia y Hoteles.com |
| Casa Geranios, Hotel Jardín del Edén, Hotel del Parque, La Casa Roja, Matian Hotel Boutique | Nada | Pagan por Expedia y Hoteles.com |
| Suites Paraíso | Nada | Solo Agoda (sin afiliado) |
| La Casona de San Juanito | Nada | Solo Airbnb (sin afiliado) |
| Hotel Las Delicias, La Toscana de Tequisquiapan, Rancho Los Venados | Nada | Reservan con motor propio o formulario |
| Arantia, Cabañas Gil, Chalets Media Luna, Hotel Boutique Regalo del Alma, Hotel Casa Frida, Hotel El Arrullo, Hotel El Pedregal, Hotel Neptuno, Posada Siete Soles, Posada de Don Juan, Quinta Cobos TX, Suites Poza Real, Villa Bugambilia | Nada | Varios parecen cerrados: ver [`../../datos/hospedaje-plataformas-2026-11.md`](../../datos/hospedaje-plataformas-2026-11.md) |

Ojo: "Casa Frida Tequisquiapan - In the Center TX 6 people" (Francisco I. Madero 34) **no es** nuestro Hotel Casa Frida (Morelos Norte 4).

## 3. Alojamientos de Booking que no están en el panel

Booking lista **68** en Tequisquiapan (1 dic 2026). 30 son nuestros; de los otros, estos son negocios con reseñas reales. Su alta se rige por las reglas de siempre (dos fuentes, `content_verified = false`, sin fotos de las plataformas). La propuesta completa, con fuentes, está en [`../../datos/hospedaje-altas-propuestas-2026-11-29.md`](../../datos/hospedaje-altas-propuestas-2026-11-29.md). **Las 6 primeras ya se dieron de alta o se reactivaron el 1 dic** (ver 1b).

| En Booking | Ficha | Reseñas | Propuesta del 29 nov |
|---|---|---|---|
| Hotel Maridelfi | `maridelfi` | 141 | ✅ Alta 1 dic (H067) |
| Hotel Boutique La Herencia | `boutique-la-herencia` | 19 | ✅ Alta 1 dic (H069) |
| Casa Martha hotel boutique | `casa-martha-tequisquiapan` | 114 | ✅ Alta 1 dic (H070) |
| Hotel El Patio | `el-patio-tequisquiapan` | 62 | ✅ Alta 1 dic (H071) |
| Hotel Villa 12 TX | `villa-12-tx` | 140 | ✅ Reactivado 1 dic |
| Casa Pahpaqui | `hostal-pahpaqui` | 167 | ✅ Reactivado 1 dic |
| Posada Terra Santa | `posada-terra-santa` | 132 | No todavía (solo plataformas) |
| Casa Gloria Tequisquiapan | `casa-gloria-tequisquiapan` | 86 | No todavía (¿es Hotel Asunción?) |
| Hospedaje El Mezquite | `el-mezquite` | 37 | No todavía |
| Casa Love Us / Love us | `casa-love-us`, `love-us` | 39 / 22 | No todavía |
| Villas Premier | `villas-premier` | 2 | No todavía |

El resto (unas 25) son casas y departamentos de renta por noche (Casa Media Luna, Casa Limones, Casa Mer, Casa Dharma, Entre Viñedos, Granja Margarita, etc.). No son negocios con presencia propia: **no se dan de alta**. Tampoco las unidades sueltas de un conjunto que ya tenemos ("Villa 25 La Rinconada" es parte de La Rinconada).

## 4. Servicios de Booking que no son hospedaje

| Servicio | Comisión | ¿Lo usamos? | Por qué |
|---|---|---|---|
| **Taxis** | Por viaje cumplido | ✅ `booking-taxi` en `/traslados` y la guía práctica | Único que vende en línea AICM → Tequis y AIQ → Tequis con precio fijo |
| Renta de autos | 3.8 % | ⬜ No | Los botones de autos son de **Discover Cars** (CJ, pendiente de aprobación; paga más por renta). Hoy esos clics **no pagan nada**. Si Discover Cars no aprueba para enero de 2027, cambiar `discovercars-qro`/`discovercars-mex` por autos de Booking o de Expedia (`expedia-autos-qro`/`-mex`, ya cargados en `affiliate_links`) |
| Atracciones | 4 % | ❌ No | En Tequisquiapan casi todas son de vino o mezcal (prohibido junto a Booking) o de otros lugares (Aculco). GetYourGuide y Civitatis cubren los tours |
| Vuelos | Desde 2 USD | ❌ No | No aplica a un destino al que se llega por carretera |
| Banners y widgets | — | ❌ No | Las reglas de diseño del sitio no admiten banners |

## 5. Decisiones pendientes del dueño

- [x] **Villa Florencia vs Gran Hotel Firenze:** el mismo hotel (dueño, 1 dic). Ligado y renombrado.
- [x] **Altas de la sección 3:** hechas el 1 dic (5 altas + 2 reactivaciones).
- [ ] **Llamar a los 14 sin confirmar** (sección 7): es lo que más mueve Booking ahora.
- [ ] **Renombrar** St. George → Hotel Omenia y San Carlos → Hecthorny San Carlos, si se confirma (con `slug viejo → nuevo` en `web/lib/redirects.ts`).
- [ ] **Elohim:** Booking tiene dos fichas en la misma dirección, `elohim` (35 reseñas, la ligada) y `elohim-tequis` (5). Dejar la de más reseñas salvo que el hotel diga otra cosa.

## 6. Cómo repetir la revisión (no de memoria)

Booking bloquea las peticiones automáticas, así que todo se hace **en el Chrome del dueño**, con una pestaña abierta en booking.com y JavaScript desde esa misma página (mismo origen, sin bloqueo):

1. **Lista de los alojamientos que tenemos ligados:** en el VPS, `sudo -u tequis psql tequis` → `place_booking_links` con `platform = 'booking'` y el `ref_code` y nombre de `places` activos.
2. **Lista del pueblo:** abrir `https://www.booking.com/searchresults.es.html?ss=Tequisquiapan%2C+Quer%C3%A9taro%2C+M%C3%A9xico&dest_type=city`, cerrar el aviso de Genius, bajar hasta el final y pulsar "Cargar más resultados" hasta que salgan todos (el `<h1>` dice cuántos). Cada tarjeta es `[data-testid="property-card"]`, el enlace `a[data-testid="title-link"]`.
3. **Cada ficha:** `fetch('/hotel/mx/<slug>.es.html')`, parsear con `DOMParser` y leer `script[type="application/ld+json"]` (nombre, `address.streetAddress`, `aggregateRating.reviewCount`) y `[data-atlas-latlng]` (coordenadas). Si `response.url` ya no contiene `/hotel/`, la ficha dejó de existir. Booking tarda unos 4 s por ficha: correrlo en segundo plano dentro de la página y consultar el avance.
4. **Los que no tienen Booking:** `fetch('/searchresults.es.html?dest_type=latlong&latitude=<lat>&longitude=<lng>&radius=1&order=distance_from_search')` con las coordenadas del panel, y mirar los 3 más cercanos. Esto encuentra los que Booking tiene en otro municipio.
5. **Cruce:** un resultado solo se liga si **nombre y dirección** coinciden con el panel (o la dirección y un nombre que el negocio ya usa). Distancia sola no basta.
6. **Carga:** `INSERT INTO place_booking_links (place_id, platform, url, notes) VALUES (…, 'booking', 'https://www.booking.com/hotel/mx/<slug>.html', '<qué se comprobó y cuándo>')`, la URL **sin parámetros ni idioma**. Respaldo antes (`pg_dump`). La web lo toma sola en 5 min (ISR); no hay que desplegar.
7. **Probar:** `curl -s -o /dev/null -w "%{redirect_url}" "https://tequismagico.com/go/<place_id>/booking?src=prueba&lang=es"` debe dar `anrdoezrs.net/click-101945333-17293137?url=…`.
8. **Anotar aquí** la fecha, lo que cambió y lo que quedó pendiente.

Herramientas de CJ: los enlaces se arman en members.cj.com → Links → buscar "Booking.com LATAM" (7864342). **Usar siempre el "Evergreen Link" (17293137)**: los AID de banners tienen fecha de fin (Black Friday, Late Escape, 2030) y dejarían de funcionar.

## 7. Lista de llamadas: alojamientos con Booking sin confirmar (14)

`content_verified = false` quiere decir que nadie ha confirmado el teléfono contra una fuente externa en 2026. Mientras sigan así, su ficha avisa "Llama antes de ir", **no salen en "Dónde dormir cerca"** y los que no tienen web **no entran a Google**. Todos operan (tienen reseñas recientes en Booking), pero sus cuentas oficiales no publican desde hace años, así que la regla no deja marcarlos. **La forma rápida es una llamada o un WhatsApp de 1 minuto por hotel.**

Qué confirmar en la llamada: que contestan con ese nombre, la dirección y, si se puede, el horario de recepción. Si contestan: `UPDATE places SET content_verified = true WHERE ref_code = 'TM-H0XX';` (y anotarlo aquí). Si el número no existe: buscar otro en el DENUE o Turismo.

| Ref | Hotel | Teléfono | WhatsApp | Resultado |
|---|---|---|---|---|
| H044 | Gran Hotel Firenze | 414 273 3029 | | ⬜ |
| H018 | Hotel Casa Jasave | 414 108 4034 | | ⬜ |
| H021 | Hotel El Mirador | 414 226 9996 | 414 226 9996 | ⬜ |
| H023 | Hotel Elohim | 414 226 7272 | | ⬜ |
| H029 | Hotel La Rinconada | 414 273 0459 | | ⬜ |
| H031 | Hotel Los Mezquites | 414 273 0365 | | ⬜ |
| H041 | Hotel St. George Spa & Temazcal (Omenia) | 442 786 9986 | 414 109 6470 | ⬜ (preguntar también si ya se llama Hotel Omenia) |
| H042 | Hotel Villa 12 | 414 273 4608 | | ⬜ |
| H006 | Casa Pahpaqui | 442 704 6537 | 442 704 6537 | ⬜ |
| H053 | Posada San Francisco | 414 273 0231 | | ⬜ |
| H054 | Posada San Javier | 442 239 7597 | | ⬜ |
| H066 | Villas Amalur | 414 273 0390 | | ⬜ |
| H069 | Hotel Boutique La Herencia | 55 7878 7332 | | ⬜ |
| H070 | Casa Martha Hotel Boutique | 442 598 5258 | | ⬜ (preguntar si el Instagram casamarthahotel es suyo: así podríamos usar sus fotos) |

## Bitácora

- **1 dic 2026:** programa aprobado; plantilla puesta y probada. Revisión completa: 30/30 fichas vivas y coinciden; ninguno de los 28 sin Booking aparece en Booking (salvo Villa Florencia = Gran Hotel Firenze); atracciones descartadas.
- **1 dic 2026 (tarde):** con el "todo sí" del dueño: Gran Hotel Firenze ligado y renombrado, Villa 12 y Casa Pahpaqui reactivados, 5 altas (Maridelfi, Gran Misiones, La Herencia, Casa Martha, El Patio). Respaldo: `/root/respaldos/places-links-20261201.sql`. Queda la lista de llamadas (sección 7).
