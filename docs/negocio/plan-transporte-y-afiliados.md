# Plan: transporte, tours y afiliados (de aquí en adelante)

Documento maestro para retomar el trabajo de **ganar dinero con todo lo que la gente necesita para llegar a Tequis, moverse ahí y salir de paseo**. Junta lo que ya está hecho, lo que falta subir, lo que hay que investigar más a fondo y las páginas por hacer, con sus referencias. **Se actualiza al terminar cada paso.**

**Regla del dueño (29 nov 2026):** todo lo que hagamos tiene que dejar dinero. Cada cosa que se pueda reservar (hotel, traslado, auto, tour, boleto) va con su enlace de afiliado, medido por `/go/`. Si algo no tiene programa, se dice y se busca otro, o un trato directo con el negocio.

Escrito el 29 nov 2026. Actualizado el mismo día al desplegar la primera y la segunda tanda.

---

## 1. Dónde estamos

### Hecho y en producción (28 nov 2026)

- **`/go/` de los lugares:** cada botón de salida de una ficha se mide (sin cookies ni IP) y lleva el afiliado si lo hay. [`fase1-monetizacion-avance.md`](fase1-monetizacion-avance.md).
- **Botón "Reserva tu estancia"** en las fichas de hospedaje: 30 alojamientos con Booking o Airbnb ([`../datos/hospedaje-plataformas-2026-11.md`](../datos/hospedaje-plataformas-2026-11.md)).
- **Guía de Navidad** con "Dónde dormir".
- **Panel:** editor de plataformas por lugar y página "Clics y vistas".

### Desplegado el 29 nov 2026 (primera tanda, commit `c3a28a7`)

- **`/go/x/<clave>`**, con la tabla `affiliate_links`, para enlaces que no son de un lugar: traslados, autos, tours, autobuses.
- **Página `/traslados` (`/en/transfers`)**, con un enlace de afiliado en cada forma de llegar.
- **Guía práctica** con enlaces de reserva en cada ruta.
- **Aviso de privacidad** con la sección de afiliados.
- `AFFILIATE_GETYOURGUIDE="+partner_id=MWFKQ4L&cmp={sid}"` en `/etc/tequis/panel.env` (respaldo del archivo anterior: `panel.env.bak-2026-11-29`).
- Pasos que se siguieron: respaldo (`/srv/tequis/backups/db-antes-enlaces-afiliado.dump`), migración, carga de 11 enlaces, plantilla, `deploy.sh panel`, `deploy.sh web`. Probado: `/go/x/gyg-tequis` redirige con `partner_id=MWFKQ4L`. Los clics de prueba se borraron.

### Desplegado el 29 nov 2026 (segunda tanda)

- **33 enlaces nuevos** de tours (`database/databaseseed_enlaces_tours_2026-11-29.sql`, respaldo antes: `db-antes-enlaces-tours.dump`): 12 de GetYourGuide y 21 de Civitatis (en español y en inglés, porque Civitatis usa otras rutas en inglés; GetYourGuide redirige solo al idioma del visitante). Hay 43 en total.
- **Páginas nuevas**, todas en los dos idiomas, en el menú (Guía práctica → Antes de ir), el sitemap y el buscador:
  - **`/tours` (`/en/tours`)**: 20 tours en seis grupos (globo, saliendo de Tequis, Bernal, desde Querétaro, desde la CDMX, paseos de un día). No copia precios ni calificaciones de las plataformas.
  - **`/distancias` (`/en/distances`)**: 37 destinos con km y tiempo en auto (OSRM desde la parroquia) y cómo llegar sin auto; Hidalgo (Tolantongo, El Géiser cerrado), isla Tzibanzá, tours y renta de auto. Datos en `web/lib/distancias.ts`.
  - **`/moverse` (`/en/getting-around`)**: a pie, estacionamiento, taxis y apps, tranvía Tram 43, QroVan a San Juan del Río y a Ezequiel Montes, Bernal sin auto, la terminal, renta de auto.
  - **`/traslados/queretaro` (`/en/transfers/queretaro`)**: Flecha Azul, el último autobús (aproximado), taxi y Uber del AIQ, Uber desde la ciudad.
- **Guías con botones de tours** (campo nuevo `links` en `GuideSection`, con su aviso de afiliado): globo (Civitatis), Peña de Bernal, viñedos y quesos, Tequis en un día y alrededores (San Miguel, Sierra Gorda, Amealco).
- **`/traslados`**: el botón principal del traslado desde la CDMX ahora es el **taxi de Booking** (sí vende AICM → Tequis con precio fijo); Suntransfers queda como "pide una cotización" porque hoy solo cotiza a mano. El rango de precio pasó a "US$215 a 300" (Booking, Wayak, MyTransfers).
- **Guía práctica**: "Moverse sin auto" corregido (taxis con teléfono en el directorio de Turismo, horario del Tram 43) y con enlace a `/moverse`; Querétaro a 62 km / 1 h (OSRM); enlaces a `/traslados/queretaro` y `/tours`.
- **Regla aplicada:** en las páginas con el taxi de Booking (`/traslados`, `/traslados/queretaro`, guía práctica) no hay botones de tours de vino; esos van en `/tours`, `/distancias`, `/moverse` y las guías.
- Mensaje para soporte de GetYourGuide por la CLABE: enviado por el dueño el 29 nov ([`afiliados/getyourguide.md`](afiliados/getyourguide.md)).

### Desplegado el 29 nov 2026 (tercera tanda: entradas y revisión)

- **Pie del sitio:** columna nueva "Llegar y moverse" (`/traslados`, `/traslados/queretaro`, `/moverse`, `/tours`, `/distancias`) en todas las páginas.
- **Portada:** "Cerca de Tequis" enlaza a `/distancias` y `/tours`.
- **Revisión de los 43 enlaces de `/go/x/`:** todos redirigen y todos los destinos existen (GetYourGuide le contesta 403 a curl por ser robot; se comprobaron en Chrome).
- **Mientras se aprueban los programas:** los enlaces de Booking, Civitatis, Discover Cars y Suntransfers llevan a la página normal de la plataforma y cada clic se mide en "Clics y vistas". El día que se ponga su plantilla en `/etc/tequis/panel.env` empiezan a cobrar sin tocar la web.

### Programas de afiliados ([`afiliados/README.md`](afiliados/README.md))

| Programa | Para qué | Estado | Qué falta |
|---|---|---|---|
| CJ (red) | Booking, Discover Cars, Suntransfers | ✅ Cuenta activa, W-8BEN y banco | Buscar **Busbud por número de anunciante (5247616)**; pedir Vrbo y Heymondo (ver 3.6) |
| Booking LATAM (por CJ) | Hoteles, **taxi del AICM y del AIQ a Tequis**, autos | ⏳ Solicitud pendiente | Al aprobarse: plantilla → `AFFILIATE_BOOKING`; enlaces profundos de taxi AICM → Tequis y AIQ → Tequis |
| Discover Cars (por CJ) | Renta de autos en el AIQ, el AICM y el AIFA | ⏳ Solicitud pendiente | Seguir por CJ (paga en pesos). El directo paga más, pero en USD y desde 200 (ver 3.2) |
| Suntransfers (por CJ) | Traslado desde el aeropuerto de la CDMX | ⏳ Solicitud pendiente | Hoy la ruta a Tequis solo se cotiza a mano: no es el botón principal |
| GetYourGuide (directo) | Tours de Tequis, Querétaro y la CDMX | ✅ Activo, ID **MWFKQ4L**, 8 %, **ya paga en la web** | Mensaje a soporte por la CLABE enviado (29 nov): esperar respuesta |
| Civitatis (directo) | **Vuelo en globo**, los tours que salen de Tequis y paseos desde Querétaro | ✅ Aceptado (2 dic 2026) | Plantilla `AFFILIATE_CIVITATIS` puesta el 2 dic: los 24 enlaces ya pagan ([civitatis.md](afiliados/civitatis.md)) |

---

## 2. Qué busca la gente ([`../web/busquedas-transporte-2026-11.md`](../web/busquedas-transporte-2026-11.md))

- **En inglés, traslados de la CDMX a Tequis:** 290 apariciones en dos meses, en la posición 53–90. → `/traslados`.
- **"Cómo llegar a Tequisquiapan desde CDMX":** posición 8.5. → guía práctica.
- **El autocompletado de Google** dio 511 búsquedas. Las que más se repiten:
  - autobús ETN y sus horarios;
  - Querétaro ↔ Tequis y el "último camión";
  - el taxi del aeropuerto de Querétaro y su precio;
  - combis a San Juan del Río;
  - dentro del pueblo: radio taxi, tranvía turístico, estacionamientos y bicis;
  - distancias a Bernal, viñedos, San Miguel, Sierra Gorda, Tolantongo y El Géiser;
  - tours desde la CDMX y desde Querétaro.

---

## 3. Investigar más a fondo: programas y servicios de transporte

### Resultados (29 nov 2026)

Cuatro informes en [`afiliados/investigacion-2026-11-29/`](afiliados/investigacion-2026-11-29/) y dos de datos en `../datos/`. Lo que cambia las decisiones:
- **Traslados** ([`traslados.md`](afiliados/investigacion-2026-11-29/traslados.md)): el **taxi de Booking** es lo único que vende en línea AICM → Tequis (sedán 169 £) y AIQ → Tequis (142 £) y paga a México sin PayPal. No cubre el AIFA. Suntransfers hoy solo cotiza a mano. Taxi2Airport tiene precio fijo (MXN 7,442) pero va por TradeTracker o Sale Gains, sin pago a México confirmado. MyTransfers y Daytrip solo aceptan agencias. Kiwitaxi, Holiday Taxis y Hoppa no venden la ruta.
- **Autos y autobuses** ([`autos-y-autobuses.md`](afiliados/investigacion-2026-11-29/autos-y-autobuses.md)): Discover Cars directo paga 70 % + 30 %, 365 días, por transferencia en USD con mínimo de 200; **se queda por CJ** (pesos) hasta que haya reservas cada mes. Busbud: el registro lleva a CJ con `cid=5247616` (buscarlo por número). Omio no vende Tequis. ETN, Reservamos y Primera Plus no tienen programa. Mex Rent a Car es para rentadoras; Sixt no paga rentas en México.
- **Tours** ([`tours.md`](afiliados/investigacion-2026-11-29/tours.md)): GetYourGuide no tiene nada que salga de Tequis ni globo; todo sale de Querétaro o la CDMX. Lo que sale de Tequis está en Civitatis. `gyg-cdmx-queretaro-vino` sí pasa por Tequis (1 h), pero el mejor desde la CDMX es t188307. Viator también paga por banco (mínimo 50 USD), sin confirmar CLABE. Yumping no publica la comisión real. El tranvía Tram 43 se vende en línea con MD Turismo (prospecto de trato directo).
- **Redes y extras** ([`redes-y-extras.md`](afiliados/investigacion-2026-11-29/redes-y-extras.md)): **no abrir Travelpayouts** (por banco solo a cuenta en USD/EUR, mínimo 400). Impact paga en pesos a la CLABE desde 10 USD: abrirlo **solo para Airalo** (eSIM, 10 %) si se hace la parte en inglés. Seguro: World Nomads por CJ (paga por cotización; monto no publicado). En CJ vale la pena pedir **Vrbo** (casas en Tequis) y Heymondo.
- **Datos para las páginas:** [`../datos/investigacion-moverse-2026-11.md`](../datos/investigacion-moverse-2026-11.md) y [`../datos/investigacion-paseos-2026-11.md`](../datos/investigacion-paseos-2026-11.md) (El Géiser está cerrado desde octubre de 2026).

### Lo que se sabía antes (28 nov 2026)

Lo que ya sabemos sale de [`afiliados/investigacion-2026-11/transporte.md`](afiliados/investigacion-2026-11/transporte.md) (28 nov 2026). Lo marcado "por comprobar" no se ha verificado. **Para cada candidato hay que confirmar:**
- que venda la ruta de Tequis, con la URL;
- que su programa acepte un sitio mexicano y pague a México sin PayPal (el dueño no quiere PayPal);
- cuánto paga, cuánto dura la ventana y el mínimo de pago.

### 3.1 Traslados privados y compartidos

| Candidato | Lo que sabemos | Programa | Por comprobar |
|---|---|---|---|
| **Suntransfers** | Página Aeropuerto CDMX → Tequis, ~186 km, precio fijo | CJ, 4 % (solicitado) | Si hoy hay cupo en la ruta: un extracto decía "not available" |
| **Taxi de Booking** | Probado: Aeropuerto QRO → hotel en Tequis, sedán, ~42 min, cancelación gratis | Booking LATAM, 4 % | Si cubre también el AICM y el AIFA → Tequis |
| **GetTransfer** | Subasta entre choferes; sin página para la ruta | Travelpayouts: 25 % cliente nuevo / 12.5 % recurrente (terceros) | Si consigue chofer CDMX → Tequis; Travelpayouts paga por PayPal o banco con mínimo de 400 USD |
| **Kiwitaxi** | No se encontró la ruta del AIQ | Travelpayouts: 9–11 % | Si tiene AICM → Tequis |
| **MyTransfers** | AICM → Tequis, sedán €226.98 (nov 2026) | No se revisó si tiene programa | Buscar su programa de afiliados |
| **Daytrip** | AICM → Tequis desde 37 USD por persona; Querétaro → Tequis desde 29 USD | Su enlace de afiliados ahora manda a un portal de agencias | Si acepta sitios de contenido o solo agencias |
| **Welcome Pickups** | Solo dentro de la CDMX | Travelpayouts | Descartado |
| **Mozio** | Solo B2B | — | Descartado |
| **Holiday Taxis, Hoppa, Jayride, Taxi2Airport, Intui.travel** | No revisados | Varios tienen programa | Revisar cada uno: ¿cubre la CDMX → Tequis o el AIQ → Tequis? |
| **Operadores directos** (trato propio, sin red): Wayak (CDMX ↔ Tequis, desde US$269 por vehículo), Acueductour, Turismo Sin Límites (Querétaro) | Con web y precios, pero con pocas reseñas independientes | Ninguno tiene programa | Proponerles una **comisión por cliente referido** con código propio (`TEQUISMAGICO`), medido con `/go/` |

### 3.2 Renta de autos

- **Discover Cars:** por CJ paga 54 % de su comisión por renta más 23 % del seguro, con cookie de 120 días. **El directo dice 70 % más 30 %** (o por Travelpayouts). **Comparar antes de aprobarlo:** si el directo paga a un banco de México, conviene más que CJ.
- **Hertz México:** Awin, 4 %. Otra red, mismo inventario. Baja prioridad.
- **Mex Rent a Car:** directo (affiliates@mexrentacar.com), tiene mostrador en el AIQ, tasa no publicada. Escribirles.
- **Economybookings, Rentalcars:** el mismo inventario que Booking o Discover Cars. Redundantes.
- **Localiza, Sixt, Avis o America Car Rental en Querétaro:** por revisar. La gente busca "america car rental tequisquiapan".

### 3.3 Autobuses

- **Busbud:** vende CDMX (Norte) → Tequis con ETN desde $508 y Querétaro → Tequis. **No aparece en CJ.** Otras vías: Travelpayouts o FlexOffers. **Comprobar** que FlexOffers acepte a México y pague por banco sin PayPal.
- **Omio:** no se encontró Tequis, pero existe "Omio Spain, Italy & LATAM" **en CJ**. **Comprobar** si vende ETN o Primera Plus a Tequis.
- **Reservamos, ETN, Primera Plus, Flecha Amarilla:** no tienen programa. Idea: preguntarle a ETN por un **acuerdo de agencia o un código de descuento**. Es la ruta que más busca la gente.

### 3.4 Tours y paseos (también son transporte para quien no tiene auto)

- **Civitatis:** globo y 5 tours de Tequis, más Bernal y Querétaro. ✅ Aceptado y cobrando (2 dic 2026).
- **GetYourGuide:** ✅ activo. Hay que localizar los productos concretos para cada página:
  - tours a Bernal desde Tequis;
  - viñedos;
  - día completo desde la CDMX (`gyg-cdmx-queretaro-vino` ya está en la base, pero **hay que confirmar si pasa por Tequis** antes de ponerlo en una página).
- **Viator:** 8 %, 30 días, pago por PayPal sin mínimo (el dueño no quiere PayPal: revisar si paga por banco). Pocos productos de Tequis.
- **Yumping:** casi toda la oferta de globo (20 de 25 ofertas en Querétaro). "Hasta el 10 %", con acuerdo aparte. Pedir condiciones.
- **El tranvía turístico de Tequis:** ¿vende en línea? ¿un acuerdo directo?

### 3.5 Lo demás del viaje (para visitantes de EE. UU., en la página en inglés)

- **eSIM:** Airalo (Impact, 10 %), Saily (15 %), Yesim (18 %, 90 días). Baja prioridad, pero encaja en `/en/transfers` y en la guía práctica en inglés.
- **Seguro de viaje:** World Nomads, en CJ, paga por cotización aunque no compren. Revisar el monto y si conviene.
- **Vuelos:** pagan 1 a 3 %. Solo si sobra tiempo.

### 3.6 Redes que juntan muchas marcas

- **Travelpayouts:** trae Busbud, Discover Cars, GetTransfer, Kiwitaxi, Omio, Airalo, Saily, Yesim, Viator, GetYourGuide y Tiqets. **El problema:** en México paga por PayPal (mínimo 50 USD) o por banco con mínimo de 400 USD, y algunas marcas piden 1,000 usuarios al mes. **Revisar** si el pago a un banco mexicano con mínimo de 400 USD es aceptable para juntar varios programas en una cuenta.
- **FlexOffers, Awin, Impact:** cada una abre marcas que no están en CJ. Revisar cómo pagan a México.
- **CJ:** buscar con calma más anunciantes de viaje que acepten México. El filtro por país del buscador no funcionó el 29 nov; probar por categoría "Viajes".

### 3.7 Tratos directos (sin red): lo que no tiene programa

Con el tráfico medido por `/go/` se les puede proponer una comisión o una cuota:
- **Operadores de traslado** de la CDMX y de Querétaro (ver 3.1).
- **Taxis de Tequis** (radio taxi) y el **tranvía turístico**: un botón de "pide tu taxi" a cambio de una cuota mensual o por viaje.
- **Estacionamientos públicos:** una ficha destacada.
- **Hoteles** que ofrezcan traslado desde la CDMX o el AIQ: un botón en su ficha, con comisión.
- Va con el plan de patrocinios de temporada ([`afiliados/oportunidades-2026-11.md`](afiliados/oportunidades-2026-11.md)).

---

## 4. Páginas por hacer (cada una con sus afiliados)

| # | Página | Qué responde | Dónde gana | Estado |
|---|---|---|---|---|
| 1 | `/traslados` | Traslado CDMX → Tequis | Taxi de Booking, Suntransfers, Discover Cars, ETN (solo se mide) | ✅ En producción |
| 2 | `/distancias` | "distancia / tiempo / cómo llegar de Tequis a…" (37 destinos) | Tours (GetYourGuide y Civitatis), Discover Cars | ✅ En producción |
| 3 | `/tours` (paseos de un día y tours) | Lo que la gente busca después de llegar | GetYourGuide y Civitatis | ✅ En producción |
| 4 | `/moverse` | Taxis, Uber, tranvía, estacionamiento, terminal, QroVan | Tours, Discover Cars; tratos directos después (3.7) | ✅ En producción |
| 5 | `/traslados/queretaro` | Horarios, último autobús, taxi del AIQ | Taxi de Booking, Discover Cars | ✅ En producción |
| 6 | Vuelo en globo | "globo tequisquiapan precio" | Civitatis (botón en la guía `vuelo-en-globo` y en `/tours`) | ✅ Botón puesto. Yumping, pendiente de condiciones |
| 7 | En inglés: eSIM y seguro | Turista de EE. UU. | Airalo (Impact), World Nomads (CJ) | ⬜ Falta abrir Impact y pedir World Nomads |

**Reglas para escribirlas** (las de siempre):
- Solo datos con fuente y fecha. Kilómetros y tiempos de una fuente de mapas (OSRM, OpenStreetMap o SICT), nada a ojo.
- No recomendar operadores sin reseñas suficientes. Si se habla de alguien, que sea con datos.
- Cada página con su aviso de afiliado. Ningún enlace de afiliado con `noreferrer`.
- Booking no se pone junto a contenido de alcohol: en paseos a viñedos van GetYourGuide y Civitatis, no Booking ([`afiliados/booking.md`](afiliados/booking.md)).
- Diseño con tasteskill: botones redondos, sin sombras ni bordes.
- Medir con `node deploy/gsc-report.mjs` cuatro semanas después de publicar.

---

## 5. Lo que sigue (actualizado el 29 nov 2026)

Hecho: los pasos 1, 3, 4 y 5 del orden anterior (subir lo hecho, investigación, distancias, tours, moverse) y la página de Querétaro.

1. ✅ El dueño ya le escribió a soporte de GetYourGuide por la CLABE (29 nov). Falta su respuesta y guardar el banco.
2. **El dueño, en CJ:** buscar el anunciante **5247616** (Busbud) y solicitarlo si está abierto; solicitar **Vrbo** y **World Nomads** (y Heymondo).
3. **Al aprobarse Booking:** plantilla `AFFILIATE_BOOKING` y enlaces profundos del taxi (AICM → Tequis y AIQ → Tequis) en `affiliate_links`, en lugar de `booking-taxi` (la portada de taxis).
4. ✅ **Civitatis** (2 dic 2026): plantilla `AFFILIATE_CIVITATIS` puesta y panel reiniciado.
5. **Medir:** `node deploy/gsc-report.mjs` a fines de diciembre de 2026 (cuatro semanas) para `/tours`, `/distancias`, `/moverse`, `/traslados/queretaro`; y la página "Clics y vistas" del panel para ver qué botones se usan.
6. **Tratos directos** (3.7) cuando haya un mes de clics: MD Turismo (Tram 43, ya vende en línea), Wayak (AIFA), ETN (código de descuento). Los prospectos de transporte están en [`prospectos-presencia-digital.md`](prospectos-presencia-digital.md).
7. **Opcional:** abrir Impact para Airalo y poner eSIM y seguro en `/en/transfers` y la guía práctica en inglés.
8. **Por confirmar en las páginas** (cuando haya fuente): el horario oficial de Flecha Azul y el último autobús, la tarifa del taxi del AIQ a Tequis, la cuota del estacionamiento municipal (ley publicada), la reapertura de El Géiser.

## 6. Referencias

**Docs del proyecto**
- [`plan-monetizacion-hoteles.md`](plan-monetizacion-hoteles.md): el plan general de monetización.
- [`fase1-monetizacion-avance.md`](fase1-monetizacion-avance.md): `/go/`, despliegue y pruebas.
- [`afiliados/README.md`](afiliados/README.md): estado de cada programa.
  - [`afiliados/cj.md`](afiliados/cj.md), [`afiliados/booking.md`](afiliados/booking.md) y [`afiliados/getyourguide.md`](afiliados/getyourguide.md): cada programa.
  - [`afiliados/perfil-afiliado.md`](afiliados/perfil-afiliado.md): el texto de perfil para las redes.
- [`afiliados/oportunidades-2026-11.md`](afiliados/oportunidades-2026-11.md): otras fuentes de ingreso, y sus informes en [`afiliados/investigacion-2026-11/`](afiliados/investigacion-2026-11/):
  - [tours](afiliados/investigacion-2026-11/tours.md);
  - [transporte](afiliados/investigacion-2026-11/transporte.md);
  - [productos y anuncios](afiliados/investigacion-2026-11/productos-anuncios.md).
- [`../web/busquedas-transporte-2026-11.md`](../web/busquedas-transporte-2026-11.md): qué busca la gente y el avance de `/traslados`.
- [`../datos/investigacion-transporte-2026-11.md`](../datos/investigacion-transporte-2026-11.md): datos con fuente para llegar a Tequis (ETN, AIQ, Uber, SICT, traslados).
- [`../datos/hospedaje-plataformas-2026-11.md`](../datos/hospedaje-plataformas-2026-11.md): los alojamientos en Booking, Airbnb y Expedia.

**Código**
- Panel:
  - `web-admin/lib/go.ts`: plantillas de afiliado.
  - `web-admin/app/go/[id]/[channel]/route.ts`: `/go/` de los lugares.
  - `web-admin/app/go/x/[key]/route.ts`: `/go/x/` de los enlaces sueltos.
  - `web-admin/app/admin/clics/page.tsx`: la página "Clics y vistas".
- Web:
  - `web/lib/go.ts`: `bookingCtas`, `linkHref` y `linkRel`.
  - `web/app/[lang]/traslados/page.tsx` y `web/app/[lang]/guia-practica/page.tsx`.
  - `web/components/Track.tsx`: vistas de ficha y clics de tel/mailto.
  - Páginas del 29 nov: `web/app/[lang]/tours/`, `distancias/`, `moverse/` y `traslados/queretaro/`; datos de distancias en `web/lib/distancias.ts`.
  - `web/components/OutLinks.tsx` (botones de `/go/x/` y el aviso de afiliado) e `InfoSections.tsx` (secciones y preguntas frecuentes de las páginas prácticas).
  - Botones de tours en las guías: campo `links` de `GuideSection` (`web/lib/guides.ts`).
- Script de distancias: `node deploy/distancias-osrm.mjs docs/datos/destinos-coords-2026-11.json` (OSRM, desde la parroquia).
- Base:
  - `database/databasemigration_monetizacion_2026-11-28.sql` y `database/databasemigration_enlaces_afiliado_2026-11-29.sql`;
  - cargas: `database/databaseseed_plataformas_2026-11.sql`, `database/databaseseed_enlaces_afiliado_2026-11-29.sql` y `database/databaseseed_enlaces_tours_2026-11-29.sql`.

**Portales y programas**
- CJ: https://members.cj.com · Booking por CJ: https://booking.cj.com
- GetYourGuide Partner: https://partner.getyourguide.com/es-es (ID MWFKQ4L)
- Civitatis afiliados: https://www.civitatis.com/es/afiliados/
- Discover Cars: https://www.discovercars.com (AIQ: `/mexico/queretaro/qro`; AICM: `/mexico/mexico/mex`; AIFA: `/mexico/mexico/felipe-angeles-international-airport-nlu`)
- Suntransfers AICM → Tequis: https://www.suntransfers.com/mexico-city-airport-to-tequisquiapan
- Travelpayouts: https://www.travelpayouts.com · FlexOffers: https://www.flexoffers.com
- ETN Tequis: https://etn.com.mx/boletos-autobus/tequisquiapan.html
- Search Console (API): `node deploy/gsc-report.mjs`. Autocompletado: `suggestqueries.google.com` (`client=firefox&hl=es&gl=mx`).
