# Plan SEO con datos de Search Console (16 nov 2026)

Diagnóstico de `tequismagico.com` con los datos de Google Search Console y plan de trabajo. Cada tarea dice qué se cambia, dónde y cómo comprobarlo. El estado de cada tarea se actualiza en este archivo conforme se hace.

## 0. Acceso al API

- **Cuenta de servicio:** `tequismagico@tequis-magico.iam.gserviceaccount.com`, del proyecto `tequis-magico` de Google Cloud. El API de Search Console está activado.
- **Permiso en Search Console:** propietario de la propiedad `sc-domain:tequismagico.com`.
- **Llave:** `~/.config/tequis/gsc-key.json` en la Mac de trabajo, fuera del repo y con permisos 600. **No va en el repo**, igual que el token del DENUE.
- **Qué permite:** leer rendimiento (búsquedas, páginas, países, dispositivos), inspeccionar URLs (hasta 2,000 al día) y ver o reenviar sitemaps.
- **Qué no permite:** pedir indexación ni validar correcciones del reporte "Indexación de páginas". Eso sigue siendo manual en la consola.

## 1. Diagnóstico

Los datos van del 3 al 15 de noviembre de 2026. Antes de eso Search Console no tiene nada, así que es una foto temprana.

### Números generales

| Indicador | Valor |
|---|---|
| Apariciones en Google (13 días) | 3,112 |
| Clics | 32 (CTR 1.0 %) |
| Posición promedio | 13.8 |
| Apariciones por día | de 18 (3 nov) a 706 (14 nov) |
| Posición diaria | de ~21 a 10.5 |
| Celular | 2,207 apariciones, posición 8.5 |
| Computadora | 891 apariciones, posición 27.2. La jalan hacia abajo las búsquedas de traslados en inglés |
| Países | México 90 %, Estados Unidos 4 % |

### Indexación

Se inspeccionaron 26 URLs clave con el API. Todas las que deben estar en Google están en "Enviada e indexada" y Google respeta nuestra canónica: portada, categorías, páginas por tipo y por necesidad, guías, `/eventos`, `/guia-practica`, fichas y `/en`.

El sitemap no tiene errores ni advertencias (294 URLs). El campo "indexadas: 0" que devuelve el API de sitemaps ya no lo llena Google, así que no significa nada; la inspección URL por URL es la fuente buena.

Los 404 que aparecen son esperados:
- **Spa Azteca:** lugar falso de la carga inicial, dado de baja.
- **Festival del Globo y Festival del Vino Joven:** eventos sin fuente, dados de baja el 9 nov.
- **`/lugares/experiencias/globo`:** tipo con menos de 2 lugares (`MIN_PLACES`).

### Por tema

| Tema | Apariciones | Posición media | Clics |
|---|---|---|---|
| Hoteles (alberca, pet friendly, spa, centro…) | 313 | 14.7 | 2 |
| Balnearios y aguas termales | 225 | 14.5 | 0 |
| Traslados CDMX ↔ Tequis (inglés) | 167 | 61.1 | 0 |
| Restaurantes y comida | 158 | 11.7 | 1 |
| Viñedos y vino | 112 | 17.2 | 1 |
| Plaza, mercados, artesanías | 91 | 11.2 | 0 |
| Eventos | 84 | 8.4 | 0 |

### Hallazgos

1. **Fichas en la primera página que no reciben clics.** Plaza Miguel Hidalgo (95 apariciones, posición 6.4), Balneario La Vega (77, 8.4), Mercado Guadalupano (50, 5.0), Parador Artesanal (42, 7.7) y Pizzas Don Rigo (30, 5.9) tienen cero clics. Su descripción en Google es una línea genérica: "Corazón del pueblo mágico. Plaza en Tequisquiapan, Querétaro." No dice qué trae la ficha (precios, teléfono, fotos, cómo llegar). En búsquedas del nombre de un negocio, Google enseña su ficha de Maps y el CTR siempre será bajo, pero una descripción concreta ayuda. La gente busca "fotos de balneario la vega", y la ficha sí las tiene.
2. **La Pila está duplicada.** "La Pila" (monumento) y "Parque La Pila" (parque) tienen la misma dirección (Ezequiel Montes 29) y las mismas coordenadas. Google reparte la señal y "parque la pila" se queda en la posición 13 (34 apariciones). La pila de 1567 está dentro del parque y le da su nombre: es el mismo sitio.
3. **Datos sin fuente en sitios turísticos clave.** Las descripciones de la Plaza Miguel Hidalgo y del Parque La Pila son de la carga inicial y traen cosas que ninguna fuente confirma: "WiFi gratuito", "baños públicos cercanos", "fuente ornamental", "juegos infantiles, canchas, zona de picnic" y "limpio y bien mantenido". Del parque, El Sol de San Juan del Río publicó "Parque La Pila está en ruinas" en nov 2025. `docs/datos/investigacion-guias-2026-11.md` ya tiene los datos con fuente.
4. **"Aguas termales" no aparece en la página de balnearios.** "aguas termales tequisquiapan" y "aguas termales en tequisquiapan" están en la posición 20 a 22 y caen en `/lugares/experiencias/balnearios`, que no usa esas palabras. El Oasis sí tiene agua termal a 36 °C, según su web.
5. **"Eventos en Tequisquiapan este fin de semana"** tiene 17 apariciones en la posición 8.6 y cero clics. `/eventos` agrupa "Está pasando / Próximos / Ya pasaron", pero no dice qué hay este fin de semana. Además, su descripción en Google todavía anuncia el Festival del Globo, que se dio de baja.
6. **Viñedos se reparte entre 7 páginas.** "viñedos tequisquiapan" (13 apariciones) sale en la posición 23 a 98 con la guía, la categoría, De Cote, Azteca, Norte B y la ruta. La página que debe ganar es `/lugares/experiencias/vinedos` (posición 20).
7. **"restaurantes en tequisquiapan"** está en la posición 22.9 en `/lugares/gastronomia`. Es la búsqueda más competida (TripAdvisor, Google Maps) y la que más tarda.
8. **Feria del Queso y Vino 2027: ya resuelto.** La ficha de un evento anual que ya pasó no lleva el año en el título y dice que las fechas de 2027 no se han anunciado (`generateMetadata` de `app/[lang]/evento/[slug]/page.tsx`). Google ya la pone en la posición 1 para "feria del vino y el queso 2027". Las 13 apariciones que caen en el Vino Joven (404) se irán solas. Solo hay que vigilarlo.

### Lo que no se persigue

- **Traslados CDMX ↔ Tequis en inglés** ("shuttle from mexico city to tequisquiapan", 167 apariciones en la posición 60 a 80): buscan una empresa que venda el viaje. `/en/travel-tips` ya explica cómo llegar; competir por esas búsquedas no tiene sentido sin un servicio real.
- **"festival del globo 2027"** (45 apariciones): la gente busca el Festival Internacional del Globo de León. En Tequis no hay festival en esas fechas (ver `docs/datos/investigacion-eventos-2027.md`). El 404 es correcto.
- **Búsquedas por nombre de negocio** (Madre Selva, Il Sapore, Cabañas Gil…): ahí gana la ficha de Google Maps del negocio. No se forzará nada.

## 2. Plan

### Fase 1: datos (SQL en el VPS + traducciones)

Archivo: `database/databasefix_seo_2026-11-16.sql`, con respaldo previo de `places` en `/root/respaldos/`.

| # | Tarea | Detalle | Estado |
|---|---|---|---|
| 1.1 | Unir La Pila con Parque La Pila | Soft-delete de "La Pila" (`7ac9dd61-…`). Redirección `la-pila → parque-la-pila` en `web/lib/redirects.ts`. Las guías que nombran "La Pila" (`guides.ts` y `guides-en.ts`, guía "fin de semana") pasan a "Parque La Pila" | Hecho (aplicado el 16 nov) |
| 1.2 | Descripción con fuente del Parque La Pila | Pila de agua de 1567 en el antiguo molino; sede tradicional de la Feria del Queso y Vino (2026 incluido); Villa Navideña 2025 y Expo Cactus; junto al río, se inundó en 2021 y 2025. Se quitan amenidades sin fuente. Fuentes: tequis.travel – Históricos, Excélsior 2026, AlertaQro, Al Minuto, Uno TV | Hecho (aplicado el 16 nov) |
| 1.3 | Descripción con fuente de la Plaza Miguel Hidalgo | Portales de cantera, quiosco de principios del siglo XX, sabinos y fresnos, dulces y nieves artesanales, abierta las 24 h; frente a la Parroquia; sede del Grito, Año Nuevo y Villa Navideña. Se quitan "WiFi gratuito", "baños cercanos" y "fuente ornamental" | Hecho (aplicado el 16 nov) |
| 1.4 | Traducciones | `web/lib/i18n/data-en.ts` con los textos nuevos de 1.2 y 1.3; se quita la entrada de La Pila | Hecho |

### Fase 2: código en `web/`

| # | Tarea | Detalle | Estado |
|---|---|---|---|
| 2.1 | Meta description de las fichas | `app/[lang]/lugar/[slug]/page.tsx`: después de la descripción corta, decir qué trae la ficha, solo si es cierto: precios (si la descripción los da), teléfono, horario, fotos propias del negocio, mapa y cómo llegar. Ejemplo: "Balneario familiar con alberca olímpica, abierto toda la semana. Balneario en Tequisquiapan, Querétaro: precios, teléfono, fotos, mapa y cómo llegar." | Hecho |
| 2.2 | Balnearios y aguas termales | `web/lib/tipos.ts` (`balnearios`): título "Balnearios y aguas termales en Tequisquiapan" y descripción que mencione el agua termal. En inglés ya dice "hot springs" | Hecho |
| 2.3 | "Este fin de semana" en `/eventos` | Grupo nuevo arriba con los eventos que caen entre el viernes y el domingo de esta semana (o del próximo fin de semana si hoy es lunes a jueves). Si no hay ninguno, lo dice y enlaza a la guía "Un fin de semana en Tequis". Título y descripción con "este fin de semana" | Hecho |
| 2.4 | Descripción de `/eventos` | Quitar el Festival del Globo (dado de baja) y nombrar eventos que sí están en el calendario | Hecho |

### Fase 3: enlaces internos (viñedos y restaurantes)

| # | Tarea | Detalle | Estado |
|---|---|---|---|
| 3.1 | Viñedos: una página principal | La introducción de la guía `vinedos-y-quesos` enlaza a `/lugares/experiencias/vinedos` con el texto "viñedos en Tequisquiapan y Ezequiel Montes", también en inglés. La ruta `vino-y-queso` no tiene texto donde ponerlo: solo lista lugares. Los títulos no compiten: la guía es "Viñedos y queserías cerca de Tequis" y la categoría, "Viñedos cerca de Tequisquiapan: recorridos y catas" | Hecho |
| 3.2 | Restaurantes | La introducción de la guía "Qué comer en Tequis" enlaza a `/lugares/gastronomia/restaurantes` con el texto "restaurantes en Tequisquiapan", también en inglés. La portada no se tocó: ya enlaza a la categoría desde el menú | Hecho |

### Fase 4: reporte semanal

| # | Tarea | Detalle | Estado |
|---|---|---|---|
| 4.1 | Script de reporte | `deploy/gsc-report.mjs`, en Node y sin dependencias. Lee la llave de `GSC_KEY` o de `~/.config/tequis/gsc-key.json` y saca en Markdown: totales por semana, búsquedas top, búsquedas en posición 4–20 (las que casi llegan), páginas en la primera página sin clics y estado de indexación de una lista de URLs clave | Hecho |
| 4.2 | Documentar | Cómo correrlo en `deploy/README.md` y un punto en `CLAUDE.md` | Hecho |

### Fase 5: aplicar y desplegar

| # | Tarea | Detalle | Estado |
|---|---|---|---|
| 5.1 | Build local | `npm run build` en `web/` sin errores | Hecho |
| 5.2 | Aplicar SQL | Respaldo de `places` y luego `databasefix_seo_2026-11-16.sql` en el VPS. Primero el SQL y luego el despliegue: así el build ya no genera la ficha de La Pila | Hecho: respaldo en `/root/respaldos/places-20261116-seo.sql` |
| 5.3 | Desplegar | `deploy/deploy.sh web` | Hecho (16 nov) |
| 5.4 | Comprobar en vivo | `/lugar/la-pila` da 308 a `/lugar/parque-la-pila`; títulos y descripciones nuevos en el HTML; `/eventos` con el bloque del fin de semana | Hecho: títulos y descripciones nuevos en vivo; `/lugar/la-pila` y `/en/place/la-pila` dan 308; La Pila ya no está en el sitemap |
| 5.5 | Bitácora | Entrada en `docs/web/bitacora.md` | Hecho (sección 18) |

## 3. Cómo medir

Correr `node deploy/gsc-report.mjs` cada semana y comparar contra la línea base de abajo. Google tarda de 2 a 4 semanas en reflejar cambios de título y descripción. No se juzga nada antes del **7 de diciembre de 2026**.

| Búsqueda o página | Línea base (3–15 nov) | Meta al 7 dic |
|---|---|---|
| Sitio completo | 3,112 apariciones, 32 clics, CTR 1.0 %, posición 13.8 | CTR ≥ 2 % |
| Plaza, La Vega, Mercado, Parador | 264 apariciones, 0 clics | ≥ 5 clics |
| "parque la pila" | posición 13.0 | ≤ 8 |
| "aguas termales tequisquiapan" | posición 20–22 | ≤ 12 |
| "eventos en tequisquiapan este fin de semana" | posición 8.6, 0 clics | ≥ 1 clic |
| "viñedos tequisquiapan" | posición 23, repartida en 7 páginas | ≤ 15, en `/lugares/experiencias/vinedos` |

## 4. Revisión del 20 de noviembre de 2026

Reporte con `node deploy/gsc-report.mjs --inspect` (datos hasta el 18 nov). No es todavía la medición de la sección 3: solo hay tres días después de los cambios del 16.

### Cómo va

| Indicador | 3–15 nov | Al 18 nov |
|---|---|---|
| Apariciones por día | de 18 a 759 | 470 a 640 |
| Posición diaria | de ~21 a 9.8 | 9.3 a 10.9 |
| Acumulado | 3,112 apariciones, 32 clics | 5,464 apariciones, 49 clics, CTR 0.9 % |
| "aguas termales" | posición 19.2 | 10.8 |
| "viñedos" | posición 22.6 | 15.6 |
| "plaza miguel hidalgo" | posición 17.2 | 9.8 |
| "parque la pila" | posición 13.0 | 12.9 |

Las 24 URLs clave siguen en "Enviada e indexada" con nuestra canónica. El sitemap tiene 424 URLs, sin errores.

### Hallazgos

1. **Tres fichas con tráfico estaban dadas de baja** (19 nov, por tener la foto genérica): Parque La Pila (93 apariciones), Presa Centenario (55 apariciones y 2 de los 49 clics, en la posición 3.5 para su nombre) y el Parador Artesanal (65). `/lugar/la-pila` también acababa en 404.
2. **Los hoteles son la mayor oportunidad.** `/lugares/hospedaje/con-alberca` es la página con más apariciones (231) y no tiene un solo clic (posición 10.5). La gente agrega "climatizada" (unas 80 apariciones en la posición 8 a 11), "aguas termales" o "alberca termal" (unas 45), "jacuzzi", "pozas privadas", "spa" y "pet friendly".
3. **Búsquedas en español que caen en páginas en inglés** ("hotel spa en tequisquiapan" → `/en/places/where-to-stay/with-spa`, y varias fichas). El hreflang está bien puesto; Google lo corrige solo conforme rastrea. Solo se vigila.
4. **Los 404 con apariciones son los esperados:** "festival del globo 2027" (55, buscan el de León), Festival del Vino Joven y Spa Azteca.

### Lo que se hizo (desplegado el 20 nov)

| # | Tarea | Detalle |
|---|---|---|
| 4.1 | Reactivar Parque La Pila | Tres fotos del propio parque en Commons (Feria del Queso y el Vino, 2011). De vuelta en las guías de fin de semana y Navidad, con el redirect `la-pila → parque-la-pila`. SQL: `database/databasefix_reactiva_parque_la_pila_2026-11-20.sql` |
| 4.2 | Página "hoteles con alberca climatizada" | `web/lib/tipos.ts`, 9 hoteles. La de alberca y esta se enlazan entre sí en su introducción |
| 4.3 | Página "hoteles con pozas privadas" | 4 hoteles; la de jacuzzi la enlaza |
| 4.4 | Títulos y descripciones de hoteles | El `<title>` lleva el número ("45 hoteles con alberca en Tequisquiapan") con `metaTitle`; la descripción cuenta lo que hay ("9 con alberca climatizada y 3 techada") con `has()`. También la descripción de `/lugares/hospedaje` |
| 4.5 | Enlaces desde las fichas | Bloque "Más lugares así" con las páginas por tipo y por necesidad donde sale el lugar, y el tipo en las migas. Antes esas páginas solo se enlazaban desde la categoría |
| 4.6 | Datos estructurados | `ItemList` y `BreadcrumbList` en las categorías; `FAQPage` en `/guia-practica` con las tarjetas de cómo llegar y las preguntas; `hasMap` y `petsAllowed` en las fichas. Las fichas ya tenían horario, precio, fotos, amenidades y `sameAs` |

Sobre `FAQPage`: desde 2023 Google solo muestra el resultado enriquecido de preguntas a sitios de gobierno y de salud, así que no hay que esperar el desplegable en Google. Sirve para Bing y para los asistentes que leen datos estructurados.

### 4.7 PageSpeed por API (20 nov 2026)

Se creó una clave de API de PageSpeed Insights en el proyecto `tequis-magico` (fuera del repo, en `~/.config/tequis/psi-key.txt`) y el script `deploy/psi-report.mjs`. La primera medición encontró que el elemento más grande de cada página esperaba a JavaScript y que cada página precargaba fotos de otras. El diagnóstico, las tareas, lo que se descartó y las tablas de antes y después están en [`plan-rendimiento-2026-11.md`](plan-rendimiento-2026-11.md).

### Pendiente

- **Presa Centenario y Parador Artesanal:** no existe ninguna foto suya con licencia libre (Commons por nombre y por coordenadas, Openverse, Flickr CC), y el Facebook del Parador no tiene fotos reales. Se reactivan con una foto propia.
- **Hoteles con agua termal:** unas 45 apariciones al mes y ningún hotel marcado, porque no hay fuente. Al revisar cada hotel (`docs/datos/hoteles-revision-2026-11.md`), si su web dice que el agua es termal, marcar la amenidad; con dos hoteles se puede abrir la página.
- **Menús:** "menú de el maravillas" y "menú de quilombo grill" (unas 25 apariciones). No tenemos menús; habría que enlazar el del negocio cuando lo publique en su web.
- **PageSpeed y CrUX por API:** sin llave, la cuota compartida se agota. Hace falta una llave de API en el proyecto `tequis-magico` de Google Cloud (la cuenta de servicio solo lee Search Console).
- Las metas de la sección 3 se miden el 7 de diciembre. A la tabla se suman: `/lugares/hospedaje/con-alberca` (231 apariciones, 0 clics, posición 10.5 → al menos 3 clics) y "hotel con alberca climatizada en tequisquiapan" (posición 8.6 → 6 o mejor, en la página nueva).


## 5. Revisión del 22 de noviembre de 2026

Reportes con `node deploy/gsc-report.mjs --inspect`, `--days 7` (datos hasta el 20 nov) y `node deploy/psi-report.mjs --runs 3`. Todavía no es la medición del 7 de diciembre: los cambios del 20 nov llevan dos días.

### Cómo va

| Indicador | 7–13 nov | 14–20 nov |
|---|---|---|
| Apariciones | 1,985 | 4,111 |
| Clics | 19 | 41 |
| CTR | 1.0 % | 1.0 % |
| Posición media | 13.7 | 10.5 |

En 28 días (24 oct – 20 nov): 6,517 apariciones, 67 clics. En celular la posición es 8.6 y ahí está el 75 % de las apariciones; en escritorio, 17.6.

| Meta de la sección 3 | Al 20 nov (7 días) | Meta al 7 dic |
|---|---|---|
| CTR del sitio | 1.0 % | ≥ 2 % |
| "parque la pila" | 11.9 | ≤ 8 |
| "eventos en tequisquiapan este fin de semana" | 8.4, 0 clics | ≥ 1 clic |
| `/lugares/hospedaje/con-alberca` | 240 apariciones, 0 clics, posición 11.0 | ≥ 3 clics |
| "hotel con alberca climatizada en tequisquiapan" | 7.3, todavía en `/con-alberca` | ≤ 6, en la página nueva |

Las URLs clave siguen en "Enviada e indexada" con nuestra canónica, salvo las dos páginas nuevas del 20 nov (`/con-alberca-climatizada` y `/con-pozas-privadas`): "Descubierta: actualmente sin indexar". Las dos responden 200. Sitemap: 424 URLs, sin errores. Parque La Pila, reactivado el 20 nov, ya tuvo 52 apariciones en la semana (posición 10.5).

**PageSpeed** (mediana de 3): en celular todas las páginas dan 95 o más (hospedaje 93 → 97, guía de balnearios 88 → 97, `/en` 93 → 100) y en escritorio 99 o más; accesibilidad, prácticas y SEO en 100. La velocidad ya no es lo que frena. Lo único raro: el LCP de la portada en celular pasó de 1.4 s a 2.0 s (el párrafo de la introducción tarda 2.4 s en pintarse; en `/en`, con el mismo párrafo, 0.2 s). Con 95 de calificación no urge; confirmar con `--runs 5` antes de tocar nada.

### Hallazgos

1. **El problema es el clic, no la posición ni la velocidad.** Hay una docena de páginas en la primera página de Google sin ningún clic: La Vega (120 apariciones en 28 días, posición 8.3), Quinta Los Vela, Gorditas Las Crucitas, Chiltepín, Madre Selva, Il Sapore, `/lugares/hospedaje/romanticos` y `/con-jacuzzi`. Para el nombre de un negocio, Google suele poner arriba su ficha de Maps y su web, así que parte de esto no se va a mover.
2. **La gente busca fotos de La Vega** ("balneario la vega fotos", "fotos de balneario la vega": 11 apariciones), y su ficha tiene 2. Su web propia (`balneariolavega.mx`) es fuente válida para más.
3. **Los títulos de cuatro lugares de la ruta decían un municipio que no es.** Freixenet México, Bodegas De Cote y Viñedos Azteca están en Ezequiel Montes y la quesería Finca VAI en Colón, pero el `<title>` y la descripción de la ficha decían "… en Tequisquiapan" (`lugar/[slug]/page.tsx`, `generateMetadata` y `metaDescription`). El JSON-LD sí usa `localityOf`.
4. **Hay títulos de ficha que repiten la palabra:** "Balneario La Vega · Balneario en Tequisquiapan".
5. **`/lugares/experiencias/balnearios` tiene solo 3 lugares** (La Vega, El Oasis, Termas del Rey) y es la página de "balnearios en tequisquiapan" (posición 10–12) y de "aguas termales" (18–23). Ahí está la mayor parte de lo que se busca sobre balnearios, con un listado muy corto. No es un hueco de datos: son los tres balnearios que hay en el municipio.
6. **`/en/travel-tips` sale para búsquedas de traslados en inglés** desde la CDMX ("drop off service…", "door to door shuttle…": unas 120 apariciones), pero en la posición 57–90. Quien busca eso quiere contratar un servicio; no se persigue.
7. **`/evento/festival-del-globo`** sigue con 182 apariciones y da 404, como se esperaba (buscan el de León).

### Propuestas

| # | Tarea | Tipo | Detalle |
|---|---|---|---|
| 5.1 | Municipio real en el título y la descripción de las fichas | Código | **Hecho y desplegado el 22 nov.** `metaTitle` y `metaDescription` de `lugar/[slug]/page.tsx` usan `localityOf(place.address)`: "Freixenet México · Viñedo en Ezequiel Montes", y la descripción dice "Viñedo en Ezequiel Montes, Querétaro, cerca de Tequisquiapan". Afecta a 3 viñedos y una quesería |
| 5.2 | No repetir la subcategoría en el título si el nombre ya la trae | Código | **Hecho y desplegado el 22 nov.** "Balneario La Vega en Tequisquiapan" en vez de "Balneario La Vega · Balneario en Tequisquiapan"; si el nombre también trae el pueblo ("Hotel Río Tequisquiapan"), queda solo el nombre. Cambia el título de 65 de las 172 fichas, casi todas hoteles |
| 5.3 | Más fotos de La Vega | Datos | Solo de su propia web (`balneariolavega.mx`), anotadas en `docs/datos/creditos-imagenes.md` |
| 5.4 | Más balnearios | Datos | **Descartado (22 nov):** no hay más balnearios en Tequisquiapan que los tres que ya están. La página se queda con esos |
| 5.5 | Pedir la indexación de las dos páginas nuevas | Manual | En Search Console, "Inspeccionar URL" → "Solicitar indexación" para `/con-alberca-climatizada` y `/con-pozas-privadas`. El API de la cuenta de servicio solo lee |
| 5.6 | Seguir la revisión de hoteles | Datos | Cada hotel con fotos propias y `content_verified` vuelve a entrar al índice y refuerza `/con-alberca`, la página con más apariciones (`docs/datos/hoteles-revision-2026-11.md`) |

## 6. Revisión del 26 de noviembre de 2026: cómo llegar a más gente

Reportes con `node deploy/gsc-report.mjs --inspect` (28 días, 28 oct – 24 nov), `--days 7`, consultas propias al API de Search Console, `node deploy/psi-report.mjs --mobile --runs 3` y una búsqueda `site:` en Bing.

### Cómo va

| Indicador | Valor |
|---|---|
| 28 días | 9,094 apariciones, 91 clics, CTR 1.0 %, posición 11.6 |
| Semana 18–24 nov contra la anterior | 4,100 contra 3,821 apariciones (+7 %); 45 contra 32 clics |
| Por semana (lun) | 2 nov: 833 · 9 nov: 3,038 · 16 nov: 4,010 |
| Celular / escritorio | 6,962 apariciones en posición 8.4 / 2,090 en 22.1 |
| Páginas con apariciones | 425 (177 fichas) |
| Inglés (`/en`) | 165 páginas, 857 apariciones, 6 clics |
| Indexación | Las URLs clave en "Enviada e indexada"; `/con-pozas-privadas` ya entró; `/con-alberca-climatizada` sigue "Descubierta: sin indexar" |

CTR por posición (búsquedas con datos): 1–3: 3.8 %; 4–5: 2.1 %; **6–10: 0.7 %**; 11–20: 0.1 %; 21+: 0.

### Hallazgos

1. **El sitio no existe en Bing.** `site:tequismagico.com` en Bing no da ningún resultado. Bing es el índice de ChatGPT (búsqueda), Copilot, DuckDuckGo, Yahoo y Ecosia: hoy nadie que pregunte a un asistente "qué hacer en Tequisquiapan" puede llegar a nosotros por ahí.
2. **Salimos para lo específico y no para lo grande.** Las fichas y las páginas por tipo están en la posición 5–12, pero las búsquedas generales, que son las que traen gente, están lejos: "tequisquiapan" (portada en la 56–61), "qué hacer en tequisquiapan" (27), "hoteles en tequisquiapan" (25), "restaurantes en tequisquiapan" (23), "donde comer en tequisquiapan" (19). No es un problema de títulos: los de la portada, hospedaje y gastronomía ya dicen eso. Es autoridad: el dominio tiene un mes y casi nadie lo enlaza.
3. **En la posición 6–10 casi nadie hace clic (0.7 %).** Buena parte son búsquedas del nombre de un negocio, donde Google pone arriba su ficha de Maps y su web. Eso no se cambia. Donde sí se puede: `/lugares/hospedaje/con-alberca` (390 apariciones, posición 11.5, 0 clics), balnearios (161, 12.7, 0), `/guias/pena-de-bernal` (154, 9.3, 0) y mercados (102, 9.1, 0).
4. **Los eventos son lo que mejor convierte** (Villa Navideña 5.9 %, `/eventos` 3.1 %), y el calendario solo tiene 8.
5. **Se busca el horario del mercado** ("mercado de artesanías tequisquiapan horario", posición 11) y "tequisquiapan a peña de bernal" (posición 7): las dos páginas responden, pero el título no lo dice.
6. **No hay analítica en el sitio.** Solo vemos lo que llega desde Google; no sabemos cuánta gente entra por redes, por la app o directo, ni qué hace adentro.
7. **Las fichas se volvieron lentas en celular.** PageSpeed (mediana de 3): `/lugar/plaza-miguel-hidalgo` 81, con LCP de 4.5 s (la foto tarda 2 s en pintarse después de cargar); el 22 nov daba 98 y 2.3 s. `/lugar/chiltepin` dio 83 (4.3 s) y `/lugar/balneario-la-vega` 100 (1.9 s), una corrida cada una. Las demás plantillas siguen en 92–99. Las fichas son el 55 % de las apariciones.

### Propuestas

| # | Tarea | Quién | Detalle |
|---|---|---|---|
| 6.1 | Dar de alta el sitio en Bing | Dueño (5 min) | Bing Webmaster Tools → "Importar desde Google Search Console". Trae el sitemap y la verificación. Requiere iniciar sesión con su cuenta, por eso no lo puede hacer el asistente |
| 6.2 | IndexNow | Código | Archivo de llave en `web/public/` y un paso en `deploy/deploy.sh web` que avise a IndexNow (Bing, Yandex, Seznam, Naver) de las URLs del sitemap. Así Bing se entera de cada lugar nuevo el mismo día |
| 6.3 | Enlaces desde los negocios | Campaña | En las respuestas de la campaña de correos, ofrecer gratis un enlace "Encuéntranos en Tequis Mágico" a su ficha (para su página, su Linktree o su bio de Instagram). Es la forma más directa de ganar autoridad para las búsquedas generales. También pedir a tequis.travel y a queretaro.travel que enlacen la guía, y enlazarla desde hospedajevillacampestre.com y el portafolio |
| 6.4 | Revisar por qué las fichas tardan | Código | Comparar con lo que se hizo en [`plan-rendimiento-2026-11.md`](plan-rendimiento-2026-11.md); hay cambios sin commit en `lugar/[slug]/page.tsx` y `LcpImage.tsx` |
| 6.5 | Títulos que contesten lo que se busca | Código | `/guias/pena-de-bernal`: decir la distancia y "desde Tequisquiapan" al principio. `/lugares/compras/mercados`: "Mercados de artesanías en Tequisquiapan: horarios…". H1 de gastronomía y hospedaje alineados con lo que se busca ("Dónde comer…", "Hoteles…") |
| 6.6 | Más eventos con fuente | Datos | Son las páginas con mejor CTR. Faltan Reyes (6 ene), la Candelaria, Carnaval, Semana Santa y las vendimias de los viñedos, con fechas confirmadas |
| 6.7 | Pedir indexación de `/con-alberca-climatizada` | Dueño | Search Console → Inspeccionar URL → Solicitar indexación |
| 6.8 | Analítica propia | Decisión | Umami o Plausible en el VPS, sin cookies (no pide aviso). Para saber cuánta gente llega por redes, por la app o directo. Hay que mencionarlo en el aviso de privacidad |

Lo que se sigue sin perseguir: traslados desde la CDMX en inglés, "festival del globo 2027" y las búsquedas del nombre de un negocio, donde gana su ficha de Maps.

La medición de la sección 3 sigue el 7 de diciembre.

### Plan de trabajo (26 nov 2026)

El dueño pidió hacer todo lo que no depende de él. Lo suyo: 6.1 (Bing), 6.7 (solicitar indexación) y la decisión de 6.8 (analítica).

| Paso | Tarea | Estado |
|---|---|---|
| P1 | Fichas lentas (6.4): AVIF en el optimizador de imágenes. La foto principal de la Plaza es vertical (1920×2560) y se recorta a 4:3, así que en celular baja 152 kB en WebP; en AVIF, unos 90 kB. Next ya ajusta la calidad de AVIF (×50/80) | **Hecho y desplegado el 26 nov.** `formats: ['image/avif', 'image/webp']` en `web/next.config.ts`. La foto de la Plaza en celular: 74 kB en AVIF contra 153 kB en WebP. Generar una AVIF nueva tarda de 0.5 a 1 s en el VPS (1 CPU), y 11 s la primera de esa foto grande; por eso tras el despliegue se pidió en AVIF la foto principal de cada página del sitemap |
| P2 | IndexNow (6.2): llave en `web/public/`, `deploy/indexnow.mjs` con las URLs del sitemap y llamada al final de `deploy/deploy.sh web` | **Hecho el 26 nov.** Llave `e606765f023dd63a214b3f5abbf9a76a` (pública por diseño). El primer envío dio 403 "SiteVerificationNotCompleted": IndexNow tarda en validar una llave nueva. Ver P6 |
| P3 | Títulos (6.5): Peña de Bernal con la distancia, mercados con "horarios", H1 de hospedaje y gastronomía como se busca | **Hecho y desplegado el 26 nov.** `metaTitle` opcional en las guías ("De Tequisquiapan a la Peña de Bernal: 40 minutos, cómo subir y qué comer"); mercados: "…: horarios y cómo llegar" (los tres tienen horario); H1 "Hoteles en Tequisquiapan" y "Dónde comer en Tequisquiapan", y en inglés |
| P4 | Eventos (6.6): corregir la hora de Año Nuevo en la Plaza (guardada en UTC) y dar de alta el Desfile Navideño del 18 dic si hay foto real del desfile. Reyes, Candelaria, Carnaval, Semana Santa y vendimias no tienen fecha 2027 confirmada: quedan pendientes | **No se hizo.** La hora de Año Nuevo no se arregla con datos: `events.start_date` es `timestamp` sin zona y la web toma solo la fecha; guardarla en UTC (04:00 del 1 ene) cambiaría la fecha que muestra la web. Hay que corregir cómo el API y la app manejan la zona horaria. El Desfile Navideño (18 dic, 19:00, AlertaQro) necesita una foto real del desfile del Municipio o del DIF estatal; la búsqueda dentro de la página del Municipio en Facebook no está disponible y queda revisar a mano sus publicaciones de dic 2025 |
| P5 | Enlaces (6.3): ofrecer el enlace "Encuéntranos en Tequis Mágico" en las respuestas de la campaña | **Hecho el 26 nov.** Texto y código del enlace al final de `docs/negocio/campana-correos-mensajes.md`; regla en `guia-diagnostico-y-oferta.md` |
| P6 | Compilar, desplegar, avisar a IndexNow, calentar la caché de imágenes AVIF y volver a medir con PageSpeed | **Hecho el 26 nov.** Compilado y desplegado; IndexNow respondió 200 con las 424 URLs (al segundo intento). Se generaron en AVIF 489 fotos principales (8 min). PageSpeed celular, mediana de 3, antes → después: Plaza Miguel Hidalgo 81 → 95 (LCP 4.5 → 2.9 s, 853 → 690 kB), Chiltepín 83 → 98 (4.3 → 2.4 s), Balneario La Vega 100 → 99, `/lugares/hospedaje` 92 → 97 (1,359 → 1,039 kB), `/con-alberca` 97 → 97 (1,225 → 882 kB), portada 94 → 98 (941 → 769 kB) |
| P7 | Bitácora, estados de esta tabla y notas en `CLAUDE.md` | **Hecho el 26 nov.** Bitácora (entrada y cuatro pendientes nuevos), esta tabla y dos notas en `CLAUDE.md` (IndexNow y AVIF) |


## 7. Revisión del 2 de diciembre de 2026: "está bajando"

Parecía que bajaba porque se veían los últimos días contra el fin de semana. Datos del API por día (`dataState: all`):

| Día | Apariciones | Clics | Mismo día de la semana anterior |
|---|---|---|---|
| sáb 28 nov | 942 | 15 | 706 (sáb 21) |
| dom 29 nov | 983 | 19 | 711 (dom 22) |
| lun 30 nov | 854 | 8 | 588 (lun 23) |
| mar 1 dic | 834 | 7 | 625 (mar 24) |
| mié 2 dic | 60 | 2 | día en curso, incompleto |

- **Ciclo semanal:** cada sábado y domingo sube y entre semana baja (14–15 nov, 21–22 nov y 28–29 nov). Lo que más cae el lunes son búsquedas de gente que ya está en el pueblo: restaurantes (Pizzas Don Rigo, de 63 a 5; Chiltepín, de 50 a 14), el templo y la Villa Navideña (de 300 a 200, entre semana abre menos gente).
- **La posición no cambió** en las páginas que más bajan (Villa Navideña 4.5 → 4.7, Chiltepín 6.3 → 6.3): es menos gente buscando, no que Google nos haya bajado.
- **Contra la semana anterior, sube:** el lunes 30 tuvo 45 % más apariciones que el lunes 23, y la semana del 24 al 30 nov tuvo 5,562 apariciones y 76 clics, contra 3,957 y 42 la semana anterior.
- **El último día siempre sale incompleto:** Search Console tarda uno o dos días en completar los datos. Para comparar, se usa la misma semana o el mismo día de la semana, nunca "ayer contra el fin de semana".
- **Páginas nuevas** (`/tours`, `/traslados`, `/distancias`, `/moverse`) ya aparecen: el grupo "otras páginas" pasó de unas 40 apariciones al día a 99 y 134 el 30 nov y el 1 dic.
- Para sacar la serie diaria sin el reporte completo se consultó `searchAnalytics/query` con `dimensions: ['date']` (y `['date', 'page']` por tipo de página). Vale la pena agregarlo a `deploy/gsc-report.mjs` si se vuelve a pedir.

- **Siguiente plan:** [`plan-crecimiento-2026-12.md`](plan-crecimiento-2026-12.md) (Bing corregido el 2 dic, propuestas de alcance y de regreso).

## 8. Revisión del 2 de diciembre de 2026 (noche): qué sigue

Datos del 3 nov al 1 dic (`gsc-report.mjs` y consultas `query × page`): 14,031 apariciones, 159 clics, CTR 1.1 %, posición 11. México 92 %, EE. UU. 3 %. Celular en posición 8.5, escritorio en 20.9. Umami lleva 8 horas (7 visitas): sin datos de comportamiento todavía.

### Hallazgos

1. **Traslados en inglés, en la página equivocada.** Unas 400 apariciones al mes de búsquedas como "shuttle / pickup / drop off / transportation service from Mexico City to Tequisquiapan" caen en `/en/travel-tips` o en `/guia-practica` (en español), en posición 53–90. La página hecha para eso, `/en/transfers`, no sale: Google la indexó apenas el 30 nov. `/en/travel-tips` (rastreada por última vez el 3 nov) tiene casi el mismo título que `/en/transfers` ("Mexico City to Tequisquiapan: …"), así que compiten. Son las búsquedas que más pagan (Suntransfers).
2. **Navidad es lo que trae gente ahora.** `/evento/villa-navidena`: 699 apariciones, 26 clics, posición 4.7. `/guias/navidad`: 123 apariciones, 11 clics (9 % de CTR, el mejor del sitio), posición 5.6, pero su título dice "Tequis" y no "Tequisquiapan", que es como se busca. `/evento/ano-nuevo-en-la-plaza`: 77 apariciones, posición 6.5. La temporada dura hasta el 6 de enero.
3. **Hoteles con alberca, a un paso de la primera página.** `/lugares/hospedaje/con-alberca`: 543 apariciones, 0 clics, posición 11.7 (siete variantes de la búsqueda). Solo la enlaza `/lugares/hospedaje` (y las fichas, en "Más lugares así"). Google no la rastrea desde el 11 nov.
4. **Las búsquedas grandes no llegan.** "tequisquiapan" (portada en posición 61), "que hacer en tequisquiapan" (27), "hoteles en tequisquiapan" (14–25). Lo que falta son enlaces de otros sitios (A6 del plan de crecimiento), no cambios en el sitio.
5. **Fichas de restaurantes por nombre** (Pizzas Don Rigo, Chiltepín, Madre Selva, Quilombo): posición 6–9, casi sin clics. Para el nombre de un negocio, Google pone antes el mapa y las redes del negocio. No se persigue.

### Propuestas

| # | Qué | Quién |
|---|---|---|
| S1 | Separar traslados de consejos en inglés: `/en/travel-tips` con título de guía práctica (cuándo ir, clima, dinero, cómo llegar), `/en/transfers` con las palabras que usa la gente (shuttle, pickup, drop-off, round trip). Enlace a traslados en el primer párrafo de las dos guías prácticas. IndexNow | Código |
| S2 | Título de `/guias/navidad` con "Tequisquiapan" y el año. Enlace a la guía y a Año Nuevo desde la portada mientras dure la temporada | Código |
| S3 | Enlazar "hoteles con alberca" desde la portada y las guías de familia, balnearios y pareja | Código |
| S4 | Pedir indexación en Search Console (botón "Solicitar indexación") de `/en/travel-tips`, `/en/transfers`, `/guias/navidad` y `/lugares/hospedaje/con-alberca` tras desplegar S1–S3. El API no puede hacerlo | Dueño |
| S5 | Mandar la guía de Navidad a medios de Querétaro antes de que abra la Villa (13 dic): un enlace desde AM Querétaro o Diario de Querétaro mueve las búsquedas grandes | Dueño manda; Claude redacta |
| E1 | Cambiar la contraseña de Umami para tener datos de comportamiento (de dónde llegan, cuánto leen, qué botones usan; los botones ya están marcados) | Dueño |
| E2 | Canal de WhatsApp con "Este fin de semana" cada jueves, empezando el 10 dic | Dueño |

### Avance (2 dic 2026, desplegado el mismo día)

| # | Estado |
|---|---|
| S1 | ✅ `/en/travel-tips` se llama "Tequisquiapan travel tips: getting there, when to go and what to know"; `/en/transfers`, "Mexico City to Tequisquiapan shuttle: private transfer, pickup and drop-off", con "one way or round trip" en la descripción y en el texto (es y en). Las dos guías prácticas enlazan a traslados arriba de las rutas |
| S2 | ✅ `metaTitle` de la guía de Navidad con "Tequisquiapan 2026" (es y en). La portada la enlaza del 1 dic al 6 ene |
| S3 | ✅ Portada: "Lo más buscado" (`components/home/Intro.tsx`) con Navidad en temporada, este fin de semana, hoteles con alberca, pet friendly, balnearios y cómo llegar. Las guías de balnearios y de niños enlazan "hoteles con alberca" |
| S4 | ⬜ Dueño: "Solicitar indexación" en Search Console de `/en/travel-tips`, `/en/transfers`, `/guias/navidad` y `/lugares/hospedaje/con-alberca`. IndexNow ya se avisó |
| S5 | ⬜ Correo a medios con la guía de Navidad (antes del 13 dic) |
| E1 | ✅ El dueño cambió la contraseña de Umami (la de fábrica da 401). Tablero abierto con login en `panel.tequismagico.com/stats`; su base entra al respaldo diario |
| E2 | ⬜ Canal de WhatsApp |

Medir el 9 y el 16 dic: posición de las búsquedas de traslado en inglés (hoy 53–90) y de "hoteles con alberca" (hoy 11.7).
