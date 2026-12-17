# Qué busca la gente sobre transporte en Tequis (nov 2026)

Qué busca la gente para llegar a Tequisquiapan, moverse dentro del pueblo y salir de ahí a otros lugares, y qué páginas y enlaces de afiliado conviene hacer con eso. Va con el [plan SEO](plan-seo-2026-11.md) y con las [otras fuentes de ingreso](../negocio/afiliados/oportunidades-2026-11.md).

## Cómo se sacó

1. **Search Console (API)**, del 1 oct al 28 nov 2026: las búsquedas que ya nos muestran en Google, filtradas por palabras de transporte (llegar, autobús, camión, ETN, taxi, Uber, aeropuerto, shuttle, distancia…). El script quedó en el scratchpad de la sesión; usa la misma llave que `deploy/gsc-report.mjs`.
2. **Autocompletado de Google** (`suggestqueries.google.com`, México, español e inglés): lo que la gente escribe aunque no nos encuentre. Se usaron 53 frases semilla ("autobús a tequisquiapan", "taxi tequisquiapan", "de tequisquiapan a"…) más las mismas frases con cada letra del abecedario: **511 sugerencias**.

**Límite:** el autocompletado dice qué se busca, no cuánto. Para volúmenes haría falta Google Ads (Planificador de palabras clave) o Search Console con más meses de datos.

## Lo que dice Search Console

En dos meses, las búsquedas de transporte nos dieron unas 360 apariciones y **1 clic**.

| Grupo | Apariciones | Clics | Posición | Página que sale |
|---|---|---|---|---|
| **En inglés: shuttle, transfer, pickup, drop off o ride service de la Ciudad de México a Tequisquiapan** (19 variantes) | **290** | 0 | 53–90 (página 6 en adelante) | `/en/travel-tips` y `/guia-practica` |
| "como llegar a tequisquiapan desde cdmx" | 31 | 1 | 8.5 | `/guia-practica` |
| "tequisquiapan a peña de bernal" | 15 | 0 | 6.8 | `/guias/pena-de-bernal` |
| "cómo llegar a tequisquiapan" y variantes | unas 20 | 0 | 7–46 | `/guia-practica` |

**Lo más grande:** gente que busca **en inglés un traslado de la Ciudad de México a Tequis** (y de regreso), con 290 apariciones. Google nos pone en la página 6 porque no tenemos una página dedicada a eso. Tantas variantes parecidas ("door to door", "round trip", "van service", "hotel transfer") pueden venir de unas pocas personas o de una herramienta. Aun así, la necesidad es real: es el turista extranjero que llega al aeropuerto de la CDMX.

## Lo que dice el autocompletado (agrupado)

**1. Llegar desde la Ciudad de México**
- Autobús: "autobús a tequisquiapan de cdmx", "etn tequisquiapan horarios", "boletos etn tequisquiapan", "autobús tequisquiapan central del norte", "autobús taxqueña a tequisquiapan", "flecha roja tequisquiapan a cdmx", "ado cdmx a tequisquiapan", "autobús tequisquiapan tepotzotlán".
- Precio y tiempo: "cuánto cuesta el autobús a tequisquiapan", "precio camión a tequisquiapan", "cuántas horas son de cdmx a tequisquiapan", "casetas cdmx a tequisquiapan".
- Aeropuerto: "aeropuerto cdmx a tequisquiapan", "autobús tequisquiapan aeropuerto ciudad de méxico".
- En inglés: "mexico city to tequisquiapan", "bus mexico city to tequisquiapan", "how far is tequisquiapan from mexico city", "tequisquiapan to mexico city bus".
- Tours: "tour a tequisquiapan desde cdmx", "tours a tequisquiapan desde cdmx", "viaje a tequisquiapan desde cdmx".

**2. Desde Querétaro y su aeropuerto**
- "camión a tequisquiapan desde querétaro", "flecha azul tequisquiapan a querétaro", "primera plus querétaro a tequisquiapan", "horarios de autobuses de tequisquiapan a querétaro", **"último camión de tequisquiapan a querétaro"**, "salidas de tequisquiapan a querétaro", "zibatá a tequisquiapan".
- Aeropuerto: **"cuánto cobra un taxi del aeropuerto de querétaro a tequisquiapan"**, "cómo llegar del aeropuerto de querétaro a tequisquiapan", "queretaro airport to tequisquiapan", "closest airport to queretaro mexico".

**3. San Juan del Río ↔ Tequis**
- **"combis de san juan del río a tequisquiapan"** (y de regreso), "camiones de tequisquiapan a san juan del río", "transporte de san juan del río a tequisquiapan", tiempo y kilómetros.

**4. Moverse dentro de Tequis**
- Taxis: "taxi tequisquiapan", **"radio taxi tequisquiapan teléfono"**, "taxi tequisquiapan 24 horas", "taxi vip / premium / express / plus / camioneta / mixto tequisquiapan".
- Apps: "uber tequisquiapan", "didi en tequisquiapan".
- **"tranvía turístico tequisquiapan"**.
- Estacionamientos: **"estacionamiento público tequisquiapan"**, "estacionamiento tequisquiapan centro", y por nombre: La Pila, Relox, Neptuno, El Pato, Los Pueblas.
- Bicis: "renta de bicicletas tequisquiapan" (también talleres y tiendas).
- "transporte público tequisquiapan", "rutas de transporte tequisquiapan".
- Terminal: "central de autobuses tequisquiapan horarios" (Coordinados, Flecha Azul, Flecha Roja), "terminal etn tequisquiapan", "central de autobuses tequisquiapan teléfono".

**5. De Tequis hacia otros lugares** (casi siempre "distancia", "tiempo" o "cómo llegar")
- **Cerca:** Peña de Bernal (camión, transporte, en autobús), Ezequiel Montes, Freixenet, viñedos La Redonda, Cadereyta, Colón, San Juan del Río, Querétaro, Juriquilla, Amealco.
- **Escapadas de un día o fin de semana:** San Miguel de Allende, Sierra Gorda (Jalpan, Pinal de Amoles, Xilitla), Huichapan, Tecozautla, El Géiser, Tolantongo, Ixmiquilpan, Zimapán, Huasca, Guanajuato.
- **Lejos** (la gente pregunta igual): Guadalajara, León, Morelia, Pachuca, Puebla, Toluca, Monterrey, San Luis Potosí, Aguascalientes, Veracruz, Oaxaca, Acapulco, Puerto Vallarta.

**6. Renta de autos y tours**
- "renta de autos tequisquiapan", "renta de carros tequisquiapan" (y una agencia de Querétaro por nombre).
- "tours tequisquiapan", "tours desde tequisquiapan", "tour tequisquiapan y bernal", "tour a tequisquiapan desde querétaro".

## Qué tenemos y qué falta

[`guia-practica`](../../web/app/%5Blang%5D/guia-practica/page.tsx) (y `/en/travel-tips`) ya cubre la llegada desde la CDMX (ETN, auto, casetas), Querétaro y su aeropuerto, traslados, taxis y apps, la Peña de Bernal, cómo moverse sin auto y el tren. Sale de [`../datos/investigacion-transporte-2026-11.md`](../datos/investigacion-transporte-2026-11.md). **Falta:**

| Hueco | Lo que busca la gente |
|---|---|
| Página en inglés de traslados CDMX → Tequis | El grupo más grande de Search Console (290 apariciones en la posición 60) |
| Querétaro ↔ Tequis con horarios y el último autobús | "último camión", "horarios", "Flecha Azul" |
| San Juan del Río ↔ Tequis (combis y camiones) | No lo cubrimos |
| Moverse en el pueblo | Radio taxi y teléfonos, tranvía turístico, estacionamientos públicos, renta de bicis, terminal y sus horarios |
| Distancias y tiempos desde Tequis | Bernal, viñedos, San Miguel de Allende, Sierra Gorda, Tolantongo, El Géiser… |
| Tours desde la CDMX y desde Querétaro | Justo lo que venden GetYourGuide y Civitatis |

## Propuesta (en orden)

1. **Página en inglés "Mexico City to Tequisquiapan: shuttle, bus and transfers"** (y su versión en español). Responde al grupo más grande. Enlaces de dinero:
   - Suntransfers (aeropuerto de la CDMX), en CJ, solicitado;
   - taxi de Booking desde el aeropuerto de Querétaro;
   - Discover Cars (renta en los dos aeropuertos), en CJ, solicitado;
   - tours de GetYourGuide y Civitatis desde la CDMX.
   - El autobús ETN va con enlace a su sitio, sin comisión (Busbud no está en CJ).
2. **"Distancias desde Tequisquiapan"**: una tabla con kilómetros, tiempo en auto y si hay autobús, a unos 20 destinos (Bernal, viñedos, San Juan del Río, Querétaro, San Miguel, Sierra Gorda, Tolantongo, El Géiser…). Por cada uno, un renglón con cómo llegar y, donde exista, un tour (Bernal y los viñedos ya tienen guía). Cubre la larga cola de "distancia de tequisquiapan a…". **Los kilómetros y tiempos salen de una fuente** (OSRM u OpenStreetMap, como ya se hizo con el aeropuerto); nada a ojo.
3. **"Moverse en Tequis"** (sección de la guía práctica o página aparte):
   - **Estacionamientos públicos:** se podrían dar de alta en el panel, con mapa.
   - **Tranvía turístico:** horario y precio.
   - **Radio taxi:** solo con teléfonos de fuente.
   - **Combis y camiones a San Juan del Río.**
   - **La terminal**, con sus líneas y horarios.

   Todo con fuente: hoy no tenemos datos de nada de esto. Hay que investigarlo como se hizo con la guía práctica.
4. **Querétaro ↔ Tequis**: completar la guía práctica con el horario de Flecha Azul y el último autobús, desde la fuente de la línea.

**Para medir:** hoy "como llegar a tequisquiapan desde cdmx" está en la posición 8.5 y el grupo en inglés de traslados en la 53–90. Se revisa con `node deploy/gsc-report.mjs` cuatro semanas después de publicar cada página.

## Avance (29 nov 2026)

Regla del dueño: **todo lo que hagamos tiene que dejar dinero**. Por eso cada forma de llegar lleva su enlace de afiliado.

**Hecho (en local, falta desplegar):**
- **`/go/x/<clave>`** en el panel (`web-admin/app/go/x/[key]/route.ts`), con la tabla `affiliate_links`:
  - migración: `database/databasemigration_enlaces_afiliado_2026-11-29.sql`;
  - carga de 11 enlaces: `database/databaseseed_enlaces_afiliado_2026-11-29.sql`.
  - Funciona igual que `/go/` de los lugares: registra el clic sin cookies ni IP y lleva el afiliado si hay plantilla `AFFILIATE_<PLATAFORMA>`.
  - La plantilla ahora tiene dos formas: envoltura de CJ (`…?url={url}&sid={sid}`) o parámetros que se agregan a la URL (`+partner_id=…&cmp={sid}`), que es la de GetYourGuide.
- **Página `/traslados` (`/en/transfers`)**, para el grupo en inglés de "shuttle / transfer from Mexico City":
  - traslado privado desde la CDMX → Suntransfers;
  - aeropuerto de Querétaro → taxi de Booking y Discover Cars;
  - auto rentado → Discover Cars en el AICM y en el AIFA;
  - autobús → ETN (sin comisión, solo se mide).
  - Lleva tabla resumen, regreso a la CDMX, preguntas frecuentes con datos estructurados (FAQ) y aviso de afiliado. Está en el menú (Guía práctica → Antes de ir), en el sitemap y en `i18n.ts`.
- **Guía práctica:** cada forma de llegar lleva sus enlaces (ETN, Discover Cars, taxi de Booking, Suntransfers, tours de GetYourGuide a Bernal), más el aviso de afiliado y un enlace a `/traslados`.
- **Aviso de privacidad:** sección nueva "Enlaces de reserva y afiliados" en español e inglés, con lo que guardan CJ y las plataformas, y `cj.com/dsr`. Hacía falta ya porque GetYourGuide está activo.
- **Panel → Clics y vistas:** tabla nueva con los clics por enlace y la página de origen.

**Qué ya paga** (1 dic 2026): **GetYourGuide** (`AFFILIATE_GETYOURGUIDE="+partner_id=MWFKQ4L&cmp={sid}"`), **Booking** (taxi y hospedaje, `AFFILIATE_BOOKING`, CJ AID 17293137) y **Suntransfers** (`AFFILIATE_SUNTRANSFERS`, CJ AID 17183471), todas en `/etc/tequis/panel.env`; **Civitatis** desde el 2 dic (`AFFILIATE_CIVITATIS="+aid=117003&cmp={sid}"`). Discover Cars ya se mide y empieza a pagar en cuanto se ponga su plantilla, al aprobarse.

## Avance (17 dic 2026): el regreso y las vans

Search Console (18 nov – 16 dic): `/en/transfers` tuvo 900 apariciones y 0 clics, en la posición 36.8. La búsqueda más grande era **al revés**, de Tequis a la CDMX: "door to door shuttle from tequisquiapan to mexico city" (44, posición 14.6), "round trip shuttle from tequisquiapan to mexico city" (35), "private shuttle service…" (34), "drop off / pickup / ride service from tequisquiapan to mexico city" y "hotel transfer from tequisquiapan to mexico city". En `/traslados` (español) salían las de "van service" y "transportation service". La página solo tenía un párrafo de regreso.

Cambios en `web/app/[lang]/traslados/page.tsx`:
- **Título** en las dos direcciones: "Tequisquiapan to Mexico City shuttle and back: door to door, round trip, van" / "Traslado CDMX–Tequisquiapan, ida y vuelta: puerta a puerta, van y autobús". H1: "Tequis–Mexico City shuttle" / "Traslados CDMX–Tequis".
- **Sección propia del regreso** (Tequis → hotel en la CDMX, AICM o AIFA, paradas, vuelo, viaje redondo, ETN y Uber Reserve).
- **Tabla de precios por vehículo** (sedán a van de 18, con el costo por persona lleno): son las tarifas de la sección 3 de [`investigacion-transporte-2026-11.md`](../datos/investigacion-transporte-2026-11.md), sin nombrar a la empresa (la nota de esa investigación lo pide).
- Fila "Van para grupos" en la tabla resumen y tres preguntas nuevas (regreso, redondo, van), que entran al FAQ de datos estructurados.

También salen búsquedas "Mexico City to Querétaro" y "to Val'Quirico" (posición 40–57): no son nuestro tema y no se atacan.

## Pendiente

- [ ] **Medir a mediados de enero de 2027** el efecto del cambio del 17 dic en `/en/transfers` (línea base: 900 apariciones, 0 clics, posición 36.8; "door to door shuttle from tequisquiapan to mexico city" en la 14.6).

- [x] Punto 1 hecho (29 nov): `/traslados` y enlaces en la guía práctica. Falta desplegar.
- [x] Desplegado el 29 nov: `/traslados`, la guía práctica y `/go/x/`.
- [x] Puntos 2 a 4 (29 nov, en producción): `/distancias` (`/en/distances`), `/moverse` (`/en/getting-around`), `/traslados/queretaro` (`/en/transfers/queretaro`) y, además, `/tours` (`/en/tours`) para "tours tequisquiapan / desde cdmx / desde querétaro".
- [x] Investigación del punto 3 con fuentes: [`../datos/investigacion-moverse-2026-11.md`](../datos/investigacion-moverse-2026-11.md) y [`../datos/investigacion-paseos-2026-11.md`](../datos/investigacion-paseos-2026-11.md).
- [ ] Medir a fines de diciembre de 2026 con `node deploy/gsc-report.mjs` (línea base: "como llegar a tequisquiapan desde cdmx" en la posición 8.5; traslados en inglés en la 53–90).
- [ ] Sin fuente todavía: horario oficial de Flecha Azul y último autobús, tarifa del taxi del AIQ a Tequis, cuota del estacionamiento municipal (ley publicada).
- [x] `/go/x/<clave>` hecho (29 nov).
