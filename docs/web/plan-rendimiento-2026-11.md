# Plan de rendimiento de `web/` (noviembre 2026)

Qué hay que hacer para que tequismagico.com cargue más rápido según PageSpeed, en qué orden y cómo queda registrado. Se escribió el 20 de noviembre de 2026 a partir de la primera medición con `deploy/psi-report.mjs` y se sigue al pie de la letra: cada tarea se marca al terminarla y lo que pasó se anota en el [registro](#5-registro) del final.

## 1. Objetivo y cómo se mide

- **Objetivo:** que las plantillas que queremos posicionar (listados de hoteles, fichas) den LCP "bueno" (2.5 s o menos) y 90 o más de rendimiento en celular, sin quitar las animaciones del sitio.
- **Herramienta:** `node deploy/psi-report.mjs --mobile --runs 3` (mediana de tres corridas). Una sola corrida no sirve para comparar: la misma página dio 74 y 89, o 79 y 95, con minutos de diferencia.
- **Qué se compara:** rendimiento, LCP y peso total, antes (tarea 0) y después (tarea 11), con las mismas ocho páginas de `PAGES` más una ficha de hotel.
- Son datos de laboratorio. Todavía no hay datos de usuarios reales (CrUX) por poco tráfico.

## 2. Diagnóstico (20 nov 2026)

Lo que se encontró en la respuesta de PageSpeed, de mayor a menor efecto:

1. **El elemento más grande de la página espera a JavaScript.** En listados y eventos el LCP es el texto de introducción (`PageIntro`, `data-reveal="up"`), y en fichas y eventos la foto principal (`data-reveal="image"`). El CSS los oculta hasta que carga GSAP. En un equipo rápido son 100 a 500 ms, pero Lighthouse calcula el LCP en celular suponiendo que hay que bajar y correr todo el JavaScript antes: por eso da 5.1 y 5.7 s en listados aunque el primer pintado sea a 1.4 s. En la ficha de escritorio el retraso sí es real: 2.4 s entre el primer pintado y la foto (el recorte animado). La portada ya lo resolvió (su título y texto entran solo con movimiento, sin ocultarse) y ahí el LCP es igual al primer pintado.
2. **`Reveals` oculta todo `<main>` al hidratar y lo vuelve a mostrar** (`gsap.fromTo('main', { autoAlpha: 0 }, …)`). Está pensado para el cambio de página dentro del sitio, pero también corre en la primera carga: lo que ya se veía parpadea.
3. **En escritorio cada página baja unos 2.5 MB de fotos a 1920 px que no se ven** (peso total de 3.5 a 5.3 MB): siete fotos de Commons de 280 a 550 kB cada una. Hay que localizar de dónde salen (lo más probable: los paneles del mega menú, ocultos hasta pasar el mouse).
4. **Polyfills que ningún navegador actual necesita** (14 kB: `Array.prototype.at`, `flat`, `Object.fromEntries`…), dentro del chunk principal.
5. **Un chunk de 21 kB que no se usa en la carga** (`unused-javascript` lo marca al 99 %) y otros dos usados a medias.
6. **Dos hojas CSS que bloquean el pintado** (11 kB cada una; 150 a 450 ms estimados en celular).
7. **Los dos SVG del logo se cachean solo un día.**
8. **Accesibilidad (98 en listados):** las tarjetas usan `<h3>` directo bajo el `<h1>` (orden de encabezados), y el botón de idioma tiene `aria-label` "Read this page in English" con texto visible "EN" (el nombre accesible debe contener el texto visible).
9. **Fotos de las tarjetas:** Lighthouse dice que pesan de más (516 kB en el listado de hoteles en celular). Parte es compresión (calidad 75) y parte es que el `srcset` salta de 640 a 828.

## 3. Tareas

Se hacen en este orden. Las que dicen "localizar" terminan con una decisión escrita en el registro, aunque la decisión sea no hacer nada.

- [x] **0. Línea base.** Agregar `--runs N` a `deploy/psi-report.mjs` (mediana por métrica) y correr `--mobile --runs 3` y `--desktop` con las ocho páginas de `PAGES` más `/lugar/hotel-villa-antigua`, **antes** de tocar nada. Guardar la tabla en el registro.
- [x] **1. El LCP no espera a JavaScript.** Atributo nuevo `data-lcp` para el elemento más grande de la primera pantalla:
  - El CSS no lo oculta antes de que arranque GSAP.
  - En la primera carga, `Reveals` no lo anima (aparece de golpe, con el primer pintado).
  - Al navegar dentro del sitio se anima igual que hoy (ahí Google no mide LCP).
  - Se le pone a: el texto de introducción de `PageIntro`, la foto principal de la ficha (las dos variantes de la galería) y la foto del evento.
  - El `<h1>` se queda con su animación por renglones.
- [x] **2. Sin parpadeo en la primera carga.** El fundido de `<main>` de `Reveals` corre solo al navegar dentro del sitio, no en la primera carga.
- [x] **3. Fotos de 1920 px en escritorio.** Localizar qué componente las pide y corregirlo (`loading="lazy"` y un `sizes` real) sin cambiar lo que se ve.
- [x] **4. Polyfills.** Leer la guía de Next de esta versión sobre navegadores soportados y declarar `browserslist` en `web/package.json` con navegadores actuales, si eso los quita. Comprobar en el build que el chunk principal baja.
- [x] **5. JavaScript sin usar.** Localizar qué es el chunk de 21 kB. Si es un componente que solo se abre con un clic (buscador, mapa, Mi viaje), cargarlo con `next/dynamic` al abrirlo. Si es parte de GSAP o de Next, se deja y se anota.
- [x] **6. CSS que bloquea.** Leer en la documentación de Next de esta versión si existe `experimental.inlineCss`. Probarlo en local: se queda solo si el build pasa, las páginas se ven igual y el HTML no crece más de 25 kB comprimido. Si no, se descarta y se anota por qué.
- [x] **7. Caché del logo.** Localizar quién pone el `max-age` de un día a `/logo/*` y subirlo a 30 días si está en la configuración del repo (`next.config` o `deploy/Caddyfile`).
- [x] **8. Accesibilidad.**
  - Orden de encabezados: un `<h2 class="sr-only">` antes de la cuadrícula en los tres listados (`/lugares`, categoría, tipo).
  - Botón de idioma: que el `aria-label` empiece con el texto visible.
- [x] **9. Fotos de tarjetas.** Revisar `GRID_SIZES` y los anchos del `srcset` contra lo que mide la tarjeta en celular y escritorio. Corregir `sizes` si está mal. La calidad y el formato (AVIF) no se tocan en esta ronda (ver §4).
- [x] **10. Verificación en local y en navegador.** `npx tsc --noEmit`, `npm run lint` y `npm run build` en `web/`. Con el build corriendo en local, revisar en Chrome, en celular (390 px) y escritorio:
  - Listado, ficha, evento, guía y portada: la primera pantalla aparece completa sin esperar ni parpadear.
  - Al navegar por un link interno, las animaciones de entrada siguen.
  - `innerWidth` es 390 en celular (sin ensanchar el viewport).
  - La consola no tiene errores.
- [x] **11. Despliegue y medición final.** `deploy/deploy.sh web`, comprobar en vivo y repetir la medición de la tarea 0. Tabla de antes y después en el registro.
- [x] **12. Documentación.** `CLAUDE.md` (regla de `data-lcp` y lo que salga de las tareas 3 a 7), `docs/web/bitacora.md`, la sección 4.7 de `plan-seo-2026-11.md` (que apunte aquí) y el índice de `docs/README.md`.
- [ ] **13. Commit.** Solo con autorización de Eduardo: todo lo del 20 de noviembre sigue sin commit.

## 4. Lo que no se hace en esta ronda

- **Quitar o reducir animaciones** (GSAP, Lenis, SplitText). El aviso "redistribución forzada" (unos 380 ms en celular) viene de que SplitText y ScrollTrigger miden el texto para animarlo: es el costo de las animaciones, y son parte del diseño.
- **AVIF o bajar la calidad de las fotos.** AVIF pesa menos, pero codificarlo en el VPS es lento la primera vez que se pide cada tamaño, y bajar la calidad se nota en fotos de hoteles. Se puede medir aparte.
- **El `<h1>` sin animación.** Con el texto de introducción visible desde el primer pintado, el `<h1>` deja de ser el elemento que Lighthouse espera en celular. Si la medición final dice otra cosa, se anota como pendiente.
- **Cambiar de hosting o CDN.** El servidor responde en 30 a 70 ms; no es el problema.

## 5. Registro

Lo que pasó en cada tarea, en el orden en que se hizo.

**Estado al 20 de noviembre de 2026:** tareas 0 a 12 hechas y desplegadas. Falta la 13 (commit), que espera autorización.

### Tarea 0. Línea base

`--runs N` agregado al script (mediana por métrica, rondas una tras otra porque PageSpeed devuelve el mismo resultado si se le pide la misma página dos veces seguidas) y una columna de peso total. El script ahora avisa si una ruta no responde 200: el primer intento de línea base midió una 404 sin decir nada, porque las rutas se pasaron pegadas en un solo argumento.

La línea base se tomó con el sitio como estaba desplegado esa tarde, que ya incluía el primer arreglo del día (foto principal de fichas y eventos sin carga diferida). Las tablas están abajo, junto a la medición final.

### Tareas 1 y 2. El LCP no espera a JavaScript

- `web/app/globals.css`: el selector que oculta lo animado antes de GSAP excluye `[data-lcp]`.
- `web/components/motion/Reveals.tsx`: una variable de módulo (`landed`) distingue la primera carga de la navegación dentro del sitio. En la primera carga no se anima lo marcado con `data-lcp` ni corre el fundido de `<main>`.
- `data-lcp` en el texto de `PageIntro` (`web/components/Section.tsx`), en las dos variantes de la foto principal de la ficha y en la foto del evento.

Comprobado en local: en el listado de hoteles, la ficha y el evento, el LCP cae en el elemento con `data-lcp` y coincide con el primer pintado (o con la llegada de la foto). Al navegar por un link interno el texto sigue entrando animado (opacidad de 0 a 1 en un segundo, medida cuadro por cuadro).

### Tarea 3. Fotos de 1920 px en escritorio

No eran del mega menú: sus fotos se piden a 400 px y solo al pasar el mouse. Eran **precargas de páginas enlazadas**. React precarga toda `<img>` sin `loading="lazy"` que renderiza un Server Component (`getChildFormatContext` en `react-server-dom-turbopack`), y esa precarga viaja como pista en el payload de la página. Cuando Next hace prefetch de un link que está en pantalla, el navegador recibe la pista e inserta un `<link rel="preload" as="image" imagesizes="100vw" fetchpriority="high">`: baja la foto de portada de la página enlazada a prioridad alta y al ancho de la ventana.

- Antes de hoy lo causaba `PageHero` (guías, guía práctica, por qué Tequis): 12 fotos en un listado de escritorio, de 120 a 550 kB cada una.
- **El primer arreglo de la tarde lo empeoró:** al quitarle la carga diferida a la foto principal de fichas y eventos, cada ficha enlazada desde un listado empezó a precargar su foto conforme la tarjeta entraba a pantalla. Estuvo así en producción unas horas.
- Arreglo: `web/components/LcpImage.tsx`, un componente de cliente que pinta la foto principal. Los componentes de cliente no se renderizan en el payload, así que la pista ya no viaja; la precarga solo sale en el HTML de la propia página. Lo usan `Photo` con `priority` y `PageHero`.

Comprobado en local y en vivo: un listado queda con dos `<link rel="preload" as="image">` (el logo) y ninguna foto a 1920 px; el payload de `/guia-practica`, de una ficha, de una guía y de un evento solo trae las pistas del logo. Al probar en vivo justo después de desplegar, el navegador seguía usando los prefetch que tenía guardados (`stale-while-revalidate`); a la segunda carga ya salió limpio.

### Tarea 4. Polyfills: no se hace nada

Next ya compila para Chrome 111, Edge 111, Firefox 111 y Safari 16.4 sin configurar nada (`node_modules/next/dist/docs/03-architecture/supported-browsers.md`), así que declarar `browserslist` no cambia nada. Lo que Lighthouse marca (`Object.hasOwn`, `Array.prototype.at`, `flat`, `trimStart`…) es el módulo de polyfills del propio Next, dentro de su chunk principal. Quitarlo exigiría reemplazar un módulo interno de Next con un alias; no vale el riesgo.

### Tarea 5. JavaScript sin usar: no se hace nada

El chunk de 21 kB son los componentes de la portada (`Hero`, `Activities`, `Surroundings`, `BigWords`). No está en el HTML del listado: Next lo baja porque hace prefetch de `/` (el link del logo). Es el costo de que ir a la portada sea instantáneo. Los otros dos chunks son React con Next, y GSAP.

### Tarea 6. CSS en línea: probado y descartado

`experimental.inlineCss` existe en esta versión y el build pasa, pero el CSS (21 kB comprimido en dos archivos) viaja dos veces, en el `<style>` y en el payload de React. El HTML comprimido creció 41 kB en portada, listado y ficha (de 54 a 95 kB en el listado de hoteles) y 23 kB en la guía práctica. El criterio era no pasar de 25 kB. Quedó anotado en `web/next.config.ts`.

### Tarea 7. Caché del logo

Estaba en `headers()` de `web/next.config.ts` con un día. Ahora son 30. Los archivos no llevan hash: si el logo cambia, hay que cambiarle el nombre al archivo.

### Tarea 8. Accesibilidad

- `<h2 class="sr-only">` ("Lista de lugares" / "List of places") antes de la cuadrícula en `/lugares`, categoría y tipo.
- Botón de idioma: `aria-label="EN: Read this page in English"`.

Los listados pasaron de 98 a 100.

### Tarea 9. Fotos de tarjetas: no se cambia `sizes`

`GRID_SIZES` está bien. En el celular de Lighthouse la tarjeta mide 372 px y la pantalla es de densidad 1.75: necesita 651 px, y entre 640 y 828 el navegador elige 828. Con el `sizes` exacto elegiría lo mismo. En escritorio la tarjeta mide 395 px y baja la de 640. Lo que Lighthouse reclama es compresión (calidad 75), que quedó fuera de esta ronda.

### Tarea 10. Verificación

`tsc`, `eslint` (solo el aviso de `Logo.tsx` que ya existía) y `next build` pasaron. Con el build en local, en Chrome:

- Escritorio (1710 px): listado, ficha, evento, guía práctica y portada con la primera pantalla visible de inmediato, nada oculto en pantalla, consola sin errores.
- Celular: la ventana de Chrome no bajó de 1710 px, así que se revisó con un marco de 390 × 844 px dentro de la página. `innerWidth` 390 y ancho del documento 390 en listado, ficha, evento y página por necesidad.
- Navegación interna: las animaciones de entrada siguen.

### Tarea 11. Despliegue y medición final

Desplegado con `deploy/deploy.sh web`. En vivo: las nueve páginas de prueba responden 200, el listado trae `data-lcp`, el `<h2>` oculto, el `aria-label` nuevo y la caché del logo de 30 días.

**Celular, mediana de tres corridas:**

| Página | Rendimiento antes | después | LCP antes | después | Peso antes | después |
|---|---|---|---|---|---|---|
| `/` | 94 | 93 | 1.4 s | 1.4 s | 1003 kB | 944 kB |
| `/lugares/hospedaje` | 74 | 93 | 5.7 s | 2.5 s | 1329 kB | 1331 kB |
| `/lugares/hospedaje/con-alberca` | 96 | 97 | 2.5 s | 2.4 s | 1224 kB | 1225 kB |
| `/lugar/plaza-miguel-hidalgo` | 92 | 98 | 3.2 s | 2.3 s | 853 kB | 853 kB |
| `/lugar/hotel-villa-antigua` | 95 | 99 | 2.7 s | 1.8 s | 772 kB | 772 kB |
| `/guias/balnearios` | 88 | 88 | 3.5 s | 3.5 s | 553 kB | 553 kB |
| `/guia-practica` | 98 | 97 | 2.3 s | 2.5 s | 508 kB | 508 kB |
| `/eventos` | 98 | 100 | 2.3 s | 0.9 s | 647 kB | 454 kB |
| `/en` | 95 | 93 | 2.0 s | 1.4 s | 1006 kB | 947 kB |

**Escritorio, una corrida:**

| Página | Rendimiento antes | después | LCP antes | después | Peso antes | después |
|---|---|---|---|---|---|---|
| `/` | 100 | 96 | 0.3 s | 0.3 s | 4622 kB | 2294 kB |
| `/lugares/hospedaje` | 83 | 99 | 0.8 s | 0.5 s | 5336 kB | 2044 kB |
| `/lugares/hospedaje/con-alberca` | 100 | 99 | 0.7 s | 0.3 s | 5583 kB | 2053 kB |
| `/lugar/plaza-miguel-hidalgo` | 81 | 100 | 3.5 s | 0.7 s | 4347 kB | 1392 kB |
| `/lugar/hotel-villa-antigua` | 81 | 100 | 3.4 s | 0.4 s | 4073 kB | 1118 kB |
| `/guias/balnearios` | 99 | 99 | 0.9 s | 0.9 s | 3808 kB | 1388 kB |
| `/guia-practica` | 99 | 99 | 0.8 s | 0.8 s | 3854 kB | 1265 kB |
| `/eventos` | 57 | 100 | 1.9 s | 0.3 s | 1624 kB | 1152 kB |
| `/en` | 100 | 100 | 0.3 s | 0.3 s | 4626 kB | 2298 kB |

Accesibilidad, prácticas y SEO: 100 en las nueve páginas, en celular y escritorio.

**Lectura:**

- El objetivo se cumple en listados y fichas: 93 a 99 en celular y LCP de 1.8 a 2.5 s. El listado de hoteles queda justo en el límite de 2.5 s.
- En escritorio el peso por página bajó de 3.8–5.6 MB a 1.1–2.3 MB, y las fichas pasaron de 81 a 100.
- El peso en celular casi no cambia porque Lighthouse solo ve una o dos tarjetas en pantalla; la precarga de fichas enlazadas se habría notado al bajar por el listado.
- Las columnas de escritorio son de una sola corrida: el 57 de `/eventos` de antes y el 96 de la portada de después pueden ser ruido.

### Pendientes que deja esta ronda

- **`/guias/balnearios` no mejoró** (88, LCP 3.5 s en celular). Ahí el LCP es la foto de portada, que nunca dependió de JavaScript. Hay que ver por qué esa foto tarda más que la de la guía práctica, que usa la misma plantilla y da 2.5 s.
- **Salto de diseño en `/en`, sin reproducir.** En la medición final, la portada en inglés dio CLS 0.141 en celular (antes 0). Doce mediciones nuevas de las dos portadas dieron 0 las doce, así que no se supo qué elemento se movió. Posible explicación, sin comprobar: el fundido de `<main>` ocultaba la página justo cuando llega la tipografía, y los saltos de algo oculto no cuentan. Si vuelve a salir en un `--runs 3`, el aviso "culpables de CLS" del reporte dice qué elemento es.
- **Calidad y formato de las fotos** (AVIF, calidad menor a 75): es lo que más peso quitaría en los listados en celular. Requiere medir cuánto tarda el VPS en codificar.
- **Medir de nuevo el 7 de diciembre de 2026**, junto con la medición SEO, con `node deploy/psi-report.mjs --mobile --runs 3`.

### Medición del 4 dic 2026

`node deploy/psi-report.mjs --runs 3` (mediana de tres, celular y escritorio). Escritorio: 97–100 en las ocho páginas. Accesibilidad, prácticas y SEO: 100 en todas.

**Celular, contra la medición del 26 nov (P6 de `plan-seo-2026-11.md`) y la de la tarea 11:**

| Página | 26 nov | 4 dic | LCP 4 dic | TBT 4 dic | Peso 4 dic |
|---|---|---|---|---|---|
| `/` | 98 | 94 | 1.4 s | 151 ms | 788 kB |
| `/lugares/hospedaje` | 97 | **87** | 1.9 s | **355 ms** | 1036 kB |
| `/lugares/hospedaje/con-alberca` | 97 | 91 | 3.1 s | 225 ms | 913 kB |
| `/lugar/plaza-miguel-hidalgo` | 95 | **89** | 3.5 s | 129 ms | 684 kB |
| `/guias/balnearios` | 88 (tarea 11) | 92 | 3.2 s | 121 ms | 504 kB |
| `/guia-practica` | 97 (tarea 11) | **86** | 3.7 s | 56 ms | 492 kB |
| `/eventos` | 100 (tarea 11) | 97 | 1.2 s | 2 ms | 473 kB |
| `/en` | 93 (tarea 11) | 94 | 2.0 s | 125 ms | 791 kB |

**Lectura:**
- Bajó 4 a 11 puntos en celular desde el 26 nov, sin salir de "bueno" salvo en tres páginas (86–89). El peso no subió: no son las fotos.
- En la Plaza y la guía práctica la foto LCP baja en menos de 0.1 s, pero tarda 1.1–2.1 s en pintarse ("retraso de renderizado"): espera al CSS que bloquea (300–410 ms) y al hilo principal. En `/lugares/hospedaje` el hilo principal trabaja 3.1 s (TBT 355 ms).
- Entre el 26 nov y hoy entraron: Umami, botones de compartir, clima, "Lo más buscado" en la portada, "Dónde dormir cerca" y los botones de plataformas. Falta saber cuál pesa: medir con `--runs 3` una ficha y `/lugares/hospedaje` con el panel Performance de Chrome antes de cambiar nada.
