# Bitácora del sitio web — tequismagico.com

Registro en orden de lo que se hizo para separar la web de la app, registrar y conectar el dominio, construir el sitio y dejarlo en línea. Qué es y cómo funciona hoy: [`plan-sitio-web.md`](plan-sitio-web.md).

---

## Resumen: qué tenemos (5 nov 2026)

| Pieza | Dónde | Estado |
|---|---|---|
| Sitio público | `web/` → https://tequismagico.com | En línea. Se publica con `deploy/deploy.sh web`; un push a GitHub no publica nada |
| Servidor | VPS `72.60.173.175` | Sitio, panel, API, base y fotos. Ver [`../../deploy/README.md`](../../deploy/README.md) |
| Dominio | `tequismagico.com` en Hostinger | Registrado el 1 nov 2026, **vence el 2 nov 2027** |
| DNS | Hostinger | `A @` y `A panel` al VPS, `CNAME www` a `tequismagico.com`; `www` redirige al dominio sin www |
| Datos | `GET /api/places` y `GET /api/events` del panel | Los mismos que usa la app iOS; la web se regenera cada 5 min |
| Mapas | MapLibre + OpenFreeMap | Sin API key ni costo |
| Fotos editoriales | Wikimedia Commons (`web/lib/photos.ts`) | 28 fotos con autor y licencia, listadas en `/creditos` |
| Logo | El Globo | Ver [`../marca/README.md`](../marca/README.md) |
| Diseño | Estética de turismo.gov.st, información estilo visitshropshire.co.uk, reglas de tasteskill v2 | Ver secciones 5 a 10 y `plan-sitio-web.md` §6c |

---

## 1. Separar la web de la app (1 nov 2026)

**Qué se pidió:** tener, además de la app iOS, un sitio web con el mismo nombre que muestre lo mismo, dentro del mismo proyecto.

**Qué se decidió:**
- **Mismo repo, carpeta nueva `web/`.** Es otro proyecto de Next.js, independiente del panel (`web-admin/`), con su propio `package.json` y su propio proyecto en Vercel.
- **La web no lee Neon.** Consume el mismo API público que la app. Así la web y la app muestran exactamente lo mismo, la web no necesita credenciales de la base y el panel sigue siendo el único lugar donde se edita.
- **La propuesta de negocio** (`docs/negocio/propuesta-sitio-web.md`) sugería `web-publica/` leyendo directo de Neon. Se cambió a `web/` y al API por las razones de arriba.

**Commit:** `ce7a50e` feat: sitio público tequismagico.com en web/

## 2. Registro y conexión del dominio (1 nov 2026)

1. **Registro:** `tequismagico.com` se compró en Hostinger el 1 nov 2026, por un año: vence el **2 nov 2027**. Hay que renovarlo antes de esa fecha o el sitio se cae.
2. **Proyecto en Vercel:** se creó `tequis-magico-web` con Root Directory = `web` y se le agregaron los dominios `tequismagico.com` y `www.tequismagico.com`. `www` redirige con 308 al dominio sin www.
3. **DNS en Hostinger:** se reemplazaron los registros de la página de estacionamiento de Hostinger por los que pide Vercel. El dominio no tenía correo ni otros registros.

   | Tipo | Nombre | Valor | TTL |
   |---|---|---|---|
   | A | `@` | `216.198.79.1` | 300 |
   | A | `@` | `64.29.17.1` | 300 |
   | CNAME | `www` | `5aacadb8be777d2d.vercel-dns-017.com.` | 300 |

4. **Variable de entorno:** `NEXT_PUBLIC_SITE_URL=https://tequismagico.com` en producción. Se usa en las URLs canónicas, el sitemap y las imágenes para compartir.

## 3. Problemas al desplegar (1 nov 2026)

| Problema | Causa | Arreglo | Commit |
|---|---|---|---|
| El build de la web corría `cd web-admin` | Heredaba el `vercel.json` de la raíz (el del panel) | `web/vercel.json` propio | `7c0a223` |
| El panel dejó de compilar con `NEXT_NO_VERSION` | Vercel no encontraba la versión de Next. Antes funcionaba solo por un caché de build viejo, que expiró | El `installCommand` de la raíz instala también la raíz | `e05b779` |

Por eso hay dos `vercel.json`; está explicado en `CLAUDE.md` (`290ed42`).

## 4. Plan del sitio (1 nov 2026)

Antes de diseñar se armó el plan: mapa del sitio, contenido de cada página, datos disponibles y comportamiento. Está en [`plan-sitio-web.md`](plan-sitio-web.md).

Decisiones de contenido que vienen de ahí:
- **No se publican `rating` ni `reviews_count`.** Son de la carga inicial, no son reseñas reales.
- **Teléfono y horario** solo entran a los datos estructurados de Google si `content_verified = true`.
- **Aviso "Información por confirmar"** en las fichas de los lugares sin verificar.

## 5. Diseño con referencia turismo.gov.st (1 nov 2026)

**Referencia:** https://turismo.gov.st/fr, llevada al contexto de Tequis.

**Del diseño de la referencia se tomó:**
- fondo hueso y banda verde olivo;
- las tipografías Outfit y Gilda Display;
- títulos de tres pisos;
- portada a pantalla completa;
- menú en tres grupos: ¿Por qué Tequis?, Planea tu visita y Guía práctica.

**Contenido:** salió de una investigación con fuentes (Wikipedia, tequis.travel, gob.mx/Sectur, INEGI, queretaro.travel, prensa). De tequis.travel, que es el sitio oficial del municipio, solo se tomaron datos. No se copiaron ni textos ni fotos.

**Páginas nuevas:**
- `/por-que-tequis`: nombre, historia de 1551 a 2012, patrimonio, tradiciones, sabores y alrededores.
- `/guia-practica`: cómo llegar, cuándo ir y teléfonos útiles.

**Fotos:** 16 fotos de Tequis de Wikimedia Commons, con autor y licencia revisados uno por uno.

## 6. Animaciones e interacción (1 nov 2026)

**Qué se pidió:** "no la quiero estática, debería de ser dinámica e interactiva".

**Herramientas:** GSAP (ScrollTrigger, SplitText y DrawSVG, gratis desde la versión 3.13) y Lenis para el scroll suave.

**En todo el sitio:**
- textos que entran por línea o por letra;
- fotos que se revelan como cortina;
- parallax;
- cursor con etiqueta;
- header que se esconde al bajar;
- menú que abre como cortina.

**En la portada:**
- carrusel con contador;
- foto de bienvenida que se encoge;
- palabras grandes con una foto que sigue al cursor;
- experiencias fijas que cambian con el scroll;
- carrusel que se arrastra;
- mapa animado.

El detalle está en la sección 6b del plan. Con "reducir movimiento" activado no se anima nada.

| Arreglo | Commit |
|---|---|
| Animaciones e interacción | `2ce0950` |
| La foto de las palabras grandes se quedaba en la esquina al hacer scroll | `e86b6d5` |

## 7. Fotos en arco y mapa real del pueblo (1 nov 2026)

**Qué se pidió:**
- Las fotos sueltas se veían "muy rectangulares… medio chafa".
- El mapa no se veía: "cuando se acerca la animación pues no sale".

**Fotos:**
- Las fotos sueltas usan un arco de medio punto, como los portales de cantera de la plaza, con sombra que sigue la forma y una línea desplazada detrás (`web/components/Frame.tsx`).
- La foto de bienvenida pasa de rectángulo a arco mientras bajas.
- Tarjetas, botones y filtros tienen esquinas redondeadas.

**Mapa de la portada:**
- Se dibuja México, late Tequis y se hace zoom al pueblo.
- Al terminar el zoom, el dibujo se funde con el mapa real de calles, alineado al mismo encuadre, y caen los pines. Antes, al hacer zoom, el contorno se salía de la pantalla y solo quedaban puntitos sobre un fondo liso.

**Los demás mapas:** se cambiaron de Leaflet + OpenStreetMap a MapLibre + OpenFreeMap, con la paleta del sitio, pines por categoría y ventana con foto.

**Fallas técnicas que impedían ver el mapa:**
- **Mapa de 0 px de alto:** el CSS de MapLibre le cambia la posición al contenedor.
- **Mapa en blanco:** el worker de MapLibre no se incluía en el build. Ahora se copia a `public/` antes de cada build.

| Arreglo | Commit |
|---|---|
| Fotos en arco y mapa real del pueblo | `8180bd1` |
| El primer despliegue falló porque `public/` no existe en el repo; se crea antes de copiar | `b78abf1` |

**Verificado en producción:**
- el mapa del pueblo se ve con sus 47 pines;
- no hay errores en consola;
- no hay scroll horizontal en celular (390 px);
- con "reducir movimiento" no queda nada oculto.

---

## 8. Presentación de la información estilo visitshropshire.co.uk (2 nov 2026)

Se mantuvieron la estética (hueso, verde, Outfit + Gilda, arcos de portal) y las animaciones; cambió **cómo se presenta la información**, tomando la estructura de https://www.visitshropshire.co.uk/ (estudiada en la copia del Internet Archive, porque el sitio bloquea visitas automatizadas).

**Nuevo:**
- Header en dos pisos con buscador instantáneo, "Mi viaje" y "Explorar mapa"; mega menú con subcategorías, conteos y una tarjeta destacada.
- "Mi viaje": corazón en tarjetas y fichas, página `/mi-viaje` con mapa y ruta en Google Maps. Solo en el navegador.
- Portada reorganizada: banda ocre del evento, bienvenida con tres puertas, "Explora Tequis" (lista + mapa fijo sincronizados), destacado, agenda en tarjetas, rutas en tarjeta terracota, "Cerca de Tequis" con esquema de carreteras e invitación a la app con fotos flotando. Se quitó la banda de hospedaje (ahora vive en Explora y en el menú).
- Listados con filtro por tipo (`?tipo=`) y vista de mapa.
- Footer verde bosque con banda ocre para negocios.
- Paleta ampliada: ocre (portales), terracota, salvia y verde bosque (`globals.css`).
- 4 fotos nuevas de Commons para los pueblos cercanos (salen solas en `/creditos`).

**Problemas encontrados y arreglados:**
- **La página se veía alejada en celular:** los paneles del mega menú (invisibles, pero con ancho fijo) y la fila de pestañas de Explora (dentro de un grid de una columna automática) hacían que el navegador móvil ensanchara el viewport a 529 px. Los paneles ahora solo existen en escritorio y el grid usa `grid-cols-1`.
- **Error de ScrollTrigger en celular** ("reading 'end'"): un `data-reveal` dentro de algo con `display:none` creaba un trigger `once` que se borraba a media actualización. `Reveals` ya ignora lo que no se pinta.

---

## 9. Restyle con las reglas de tasteskill (2 nov 2026)

Se aplicó tasteskill v2 (https://www.tasteskill.dev/), un conjunto de reglas para que una página no se vea "hecha por IA". Se usó su protocolo de restyle: se conservaron la estructura, el contenido y las animaciones, y se cambiaron tipografía, color y componentes.

**Se quitó** (el skill lo marca como señal de página generada): etiquetas pequeñas en mayúsculas arriba de cada título, títulos que mezclan negrita sans con remate en serif, sombras en tarjetas, líneas divisorias, botones de contorno de 1 px, desenfoque tipo vidrio, la terracota, el contador 01/05 de la portada, el número "01" de experiencias, el globo que giraba, los puntos que laten, la marca de agua "Bienvenidos", el radio de 22 px en todo y las tarjetas con ícono arriba (guía práctica y la app).

**Se puso en su lugar:** el h1 "Tequisquiapan" en grande en la primera pantalla; títulos en una sola cara y más grandes; cinco tamaños de letra; campos de color planos de orilla a orilla (salvia, ocre, verde, bosque) en vez de cajas redondeadas; separación por pasos de tono; el arco de los portales como la única forma de foto; la agenda como "evento principal + lista" en vez de tres tarjetas iguales; y el footer como cierre (invitación a negocios y el nombre a todo lo ancho).

**Cómo se verificó:** el inspector y el linter del skill no se pudieron correr (el entorno no permitió ejecutar código descargado), así que se revisó con capturas en 1440 y 390 px y con un verificador propio de las reglas medibles. En producción, en 6 páginas y los dos anchos: 0 etiquetas en mayúsculas, sombras, bordes ni desenfoque; h1 en la primera pantalla; ningún título de más de dos renglones; sin errores ni desborde en celular.

**Problemas encontrados en las capturas y arreglados:** una foto flotante de la invitación a la app tapaba el título en celular, las etiquetas del esquema de carreteras se encimaban, y tres títulos ocupaban tres renglones ("Rutas por Tequis", "La Peña de Bernal" y el del footer se acortaron o ensancharon).

**Autoevaluación con la rúbrica del skill:** diseño 7.5, usabilidad 8, creatividad 7.5, contenido 7 (≈ 7.6). Lo que falta pulir está en Pendientes.

---

## 10. Publicación del rediseño (2 nov 2026)

Las secciones 8 y 9 se subieron juntas en el commit `0cf3e1b` ("estructura estilo Visit Shropshire y restyle sin AI slop"), con 53 archivos: 36 modificados, 16 nuevos y 1 borrado (`Welcome.tsx`). Vercel lo publicó en unos 2 minutos; se comprobó en línea que la portada nueva sale y que `/`, `/lugares`, `/eventos`, `/mi-viaje`, `/rutas` y `/app` responden 200.

- El HTML de la portada pasó de unos 124 kB a 256 kB sin comprimir (menú, buscador y Explora traen los datos de todos los lugares).
- `web/AGENTS.md` y `web/CLAUDE.md` entraron al repo: los genera `next dev` y, si no se suben, vuelven a aparecer como cambios pendientes.
- El push a `main` también redespliega el panel (`tequis-magico`); no se tocó su código.

---

## 11. Fotos ligeras, imagen para compartir, analítica y Search Console (2 nov 2026)

**Fotos:** las fotos de Commons de la base apuntaban al archivo original. La de los portales pesaba 2.8 MB y salía 8 veces en `/lugares`. Ahora `getPlaces`/`getEvents` las piden en una versión reducida de Wikimedia: 960 px en tarjetas (160–280 kB) y 1280 px en la galería (100–470 kB). Wikimedia sirve los dos anchos de las 8 fotos de la base. Si el original es más angosto, también responde 200. Las 3 fotos de sitios de negocios (globos, cava) siguen en su tamaño original, de 440–510 kB.

**Imagen para compartir:** la portada no tenía `og:image`, así que un link en WhatsApp salía sin foto. Ahora la genera `web/app/opengraph-image.tsx` en el build, con las fuentes en `web/assets/` (Gilda Display y Outfit, licencia OFL incluida) y la foto de la parroquia embebida. Sirve para todas las páginas menos las fichas de lugar y evento, que usan su propia foto. También se agregó `twitter:card = summary_large_image`.

**Google Search Console:** el sitio se dio de alta como propiedad de tipo Dominio. El TXT de verificación está en el DNS de Hostinger. El sitemap se envió con la URL completa (`https://tequismagico.com/sitemap.xml`), porque en una propiedad de dominio no basta con la ruta. Quedó en "Correcto" con 83 páginas descubiertas.
- **El dominio ya existió antes:** hubo otro sitio de 2016 a 2019 (Internet Archive). Search Console mostró un sitemap con error 403 leído en 2018, que viene del dueño anterior. Pueden aparecer 404 de sus URLs viejas en "Páginas"; no hay que hacer nada.

**Analítica:** se agregaron `@vercel/analytics` y `@vercel/speed-insights` en el layout, y el aviso de privacidad ya lo menciona. Se activaron en el proyecto `tequis-magico-web` de Vercel. Web Analytics necesitó un redeploy después de activarla: hasta entonces `/_vercel/insights/script.js` respondía 404.

---

## 12. Rendimiento, diseño, guías y datos (2 nov 2026)

**Rendimiento** (Lighthouse en celular, portada): de 7.2 MB a 2.7 MB. Rendimiento queda entre 92 y 99 (varía de una corrida a otra), accesibilidad pasa de 96 a 100 y buenas prácticas de 79 a 96.
- Las fotos de Commons ahora llevan `srcset`, y `photoAttrs` (`web/lib/images.ts`) se usa en todas las `<img>`. Las fotos de negocios pasan por el optimizador de Vercel: la de globos bajó de 500 kB a 38 kB.
- Se quitó la cookie de terceros de Wikimedia con `crossOrigin="anonymous"`.
- Los 256 kB de HTML de la portada son 43 kB comprimidos con brotli, así que no hizo falta tocarlos.
- Se corrigieron dos fallas de accesibilidad: `aria-label` en `<span>`/`<p>` (lo ponía SplitText) y el botón "Guardar en mi viaje", cuyo nombre accesible no coincidía con su texto.

**Diseño:**
- Escala de seis tamaños (se agregó `title`).
- El mapa de la portada arranca relleno y muestra Ciudad de México y Querétaro, que se abren durante el zoom. El relleno se va al empezar el zoom porque, si no, se ve el borde del `<svg>`.
- Explora pasó de cuadrícula de tarjetas a un índice de guía con miniaturas en arco.

**Guías** (`/guias`): cuatro guías con fuentes, escritas a partir de una investigación con un agente que está guardada en `docs/datos/investigacion-guias-2026-11.md`. En la revisión se quitaron frases que no venían de ninguna fuente.

**Lo que encontró la investigación:**
- Viñedos La Redonda suspendió operaciones en dic-2025 por un conflicto legal, y sigue como destacado en la base.
- 11 lugares de la carga inicial no existen o existen con otro nombre y en otro lugar.
- Las direcciones y coordenadas de Freixenet, Azteca y La Redonda caen dentro de Tequis, pero están en Ezequiel Montes.
- La Estación Bernal no es un mirador acondicionado; ya se corrigió en `/por-que-tequis`.
- La corrección de la base está en `database/databasefix_research_2026-11.sql` (**propuesta, no aplicada**).

**Panel:** cada lugar sin confirmar dice qué le falta (teléfono, horario, sitio web, foto propia, ubicación precisa).

**Build:** `fetchJSON` reintenta, porque un 500 pasajero del API tumbó un build local.

---

## 13. Versión en inglés y correcciones de la base (2 nov 2026)

**Inglés:** todo el sitio está en `/en`, con un botón ES/EN arriba que lleva a la misma página en el otro idioma.
- **Cómo está hecho:** las páginas pasaron a `web/app/[lang]/`. `proxy.ts` deja el español en las URLs de siempre (por dentro, `/es/...`) y traduce las rutas en inglés (`/en/places/food-and-drink`) a las carpetas internas.
- **SEO:** cada página declara su canónica y su `hreflang`, el sitemap lleva las 88 páginas por partida doble (176 URLs) y la imagen para compartir tiene versión en inglés.
- **Traducción:** dos agentes tradujeron los datos del API (47 lugares, 17 eventos, 26 subcategorías y 241 términos, en `lib/i18n/data-en.ts`) y las 4 guías (`lib/i18n/guides-en.ts`). La interfaz (`lib/dict.ts`) y las páginas editoriales se tradujeron a mano. Los legales en inglés aclaran que, en caso de diferencia, vale la versión en español.
- **Verificado en local:** las 40 rutas en los dos idiomas responden 200 y las inexistentes 404. No quedó texto en español en las páginas en inglés, salvo nombres propios. Viewport de 390 px en celular. Lighthouse de `/en` en celular: rendimiento 96, accesibilidad 96 (corregido después: el `role="tabpanel"` de Explora estaba en el `<ul>`), buenas prácticas 96 y SEO 100.

**SQL de la base:** se pidió aplicar `database/databasefix_research_2026-11.sql`, pero el entorno bloqueó el acceso a la base de producción desde aquí. Se aplicó el 5 nov 2026 en la base del VPS (ver sección 15).

---

## 14. Correo del dominio (5 nov 2026)

- Se creó el buzón `hola@tequismagico.com` en Hostinger; entrada (IMAP) y salida (SMTP) probadas con inicio de sesión. Reemplaza a `contacto@`, que nunca se creó, en los legales, el footer y la app.
- **Activar el correo borró el `TXT @` de Google Search Console.** Se detectó comparando la zona con el snapshot "Hostinger mail activated" y se repuso el mismo valor junto al SPF.

---

## 15. Migración a servidor propio (5 nov 2026)

**Qué cambió:** el sitio, el panel, el API, la base y las fotos pasaron de Vercel y Neon a un VPS propio (`72.60.173.175`). Detalle en [`../../deploy/README.md`](../../deploy/README.md).

- **Código:** `pg` en lugar del driver de Neon, subida de fotos a disco en lugar de Vercel Blob, sin analítica de Vercel, y la app y la web apuntan a `panel.tequismagico.com`.
- **Incidente:** Vercel se dio de baja antes del cambio de DNS y el sitio dio `DEPLOYMENT_NOT_FOUND` durante unos minutos. No había respaldo de Neon. Los datos se recuperaron de la caché de compilación de la web, que guardaba la respuesta completa del API, y la restauración dio 0 diferencias contra esa copia en 64 filas. Lo que el API no devolvía se perdió (ver `docs/datos/base-de-datos.md`).
- **Error de la migración:** detrás de Caddy, la web daba 500 en casi todas las rutas por `X-Forwarded-Proto` (ver `deploy/Caddyfile` y `CLAUDE.md`).
- **Fotos reales:** 25 fotos de 7 negocios, sacadas de su propia web (ver `docs/datos/creditos-imagenes.md`). Se probó Yandex y se descartó porque la llave no tenía permisos; los sitios se buscaron con un buscador general. Dos resultados que parecían oficiales eran dominios secuestrados por sitios de apuestas.
- **Datos:** se aplicó `database/databasefix_research_2026-11.sql` (11 lugares desactivados, La Redonda fuera de destacados) y `database/databasefix_direcciones_2026-11-05.sql` (direcciones y pines de los lugares con fuente). Antes se guardó `/srv/tequis/backups/antes-de-sql-2026-11-05.dump`.
- **Altas:** al desactivar esos lugares, el sitio se quedó sin queserías, balnearios ni mercados. Se dieron de alta 9 reales con `database/databaseseed_lugares_reales_2026-11.sql`, con su traducción. Quedaron fuera La Biquette y Quesos Néole (sus webs ya no resuelven) y Balneario La Vega ("Paseo de la Vega" no aparece en ningún mapa).
- **Fichas nuevas:** `dynamicParams = false` en el layout `[lang]` hacía que un lugar nuevo diera 404 hasta volver a compilar. Se quitó; ahora la ficha se genera sola. `deploy.sh` también limpia la caché de datos antes de compilar.
- **Pruebas:** la app iOS compila con la nueva dirección del API, y subir una foto desde el panel funciona en un navegador real.
- **Mapas:** con los viñedos en su lugar real (20 km al norte), el mapa general amontonaba el pueblo. `PlacesMap` ahora encuadra el pueblo en listas largas, y `/mapa` se reencuadra al filtrar.

---

## 16. Logo nuevo: el Globo (5 nov 2026)

**Qué se hizo:** logo nuevo en toda la web y el panel. Ver [`../marca/README.md`](../marca/README.md).

- **Sitio:** encabezado, menú de celular, pie, páginas de error, favicon, ícono para iPhone, manifest para instalar el sitio, imagen para compartir y logo en los datos para Google.
- **Panel:** el título seguía siendo "Create Next App", con el ícono de Next y un emoji de templo. Ya lleva el logo, y se le agregó `noindex`.
- **App iOS:** ícono nuevo en sus tres apariencias (claro, oscuro y teñido). Se probó en un simulador con iOS 26.5, y la app abrió leyendo los datos del VPS.
- **Bug encontrado:** `usePathname()` devuelve `/es/...` en español. Desde que se agregó el inglés, el botón EN daba 404 en todas las páginas en español, el header nunca iba transparente sobre las fotos y los filtros de los listados arrastraban `/es`. Se corrigió con `visiblePath()`.
- **Nombre y versión mínima de la app:** en el iPhone salía "Tequis Magico", sin acento, y el proyecto pedía iOS 26.5, lo que dejaba fuera a cualquier iPhone con iOS 18 o con las primeras versiones de iOS 26. Ahora se llama "Tequis Mágico" y pide iOS 18.0. Compila sin errores ni avisos de disponibilidad y abre en un simulador con iOS 26.3, que antes rechazaba la instalación, con el Globo y los datos del VPS. No se probó corriendo en iOS 18, porque esta Mac no tiene ese simulador.
- **Header sobre fotos:** al volver a ser transparente, el texto blanco no se leía sobre fotos claras, y se le agregó una sombra arriba que desaparece al bajar.

---

## 17. Más contenido: hospedaje, comida, guías y páginas por necesidad (10 nov 2026)

**Por qué:** el autocompletado de Google da unas 780 búsquedas sobre Tequis. Las más numerosas son hoteles (~80 variantes: con alberca, jacuzzi, pozas, pet friendly, en el centro…), fechas (~80), viñedos (~67), datos del pueblo (~57) y dónde comer (~45). El sitio tenía 4 hoteles (los 4 con datos falsos) y ~20 restaurantes (13 sin rastro). tequis.travel, el portal municipal, tiene 491 fichas.

**Investigación** (con fuente por dato, en `docs/datos/`): `investigacion-hospedaje-2026-11.md` (~80 hospedajes), `investigacion-gastronomia-2026-11.md` (~115 negocios de comida), `investigacion-balnearios-globo-vinedos-2026-11.md` (precios con fecha), `investigacion-actividades-patrimonio-2026-11.md`, `investigacion-destino-2026-11.md` (clima, historia, seguridad, tren, inundaciones, alrededores) e `investigacion-agenda-2026-11.md` (Navidad 2026 y recurrentes).

**Datos:** de 50 a 114 lugares activos (ver `docs/datos/base-de-datos.md`), 72 fotos nuevas de webs propias (créditos en `creditos-imagenes.md`) y todo traducido en `data-en.ts`. Se desactivaron 19 lugares de la carga inicial sin rastro, entre ellos La Casa del Atrio, que tenía la insignia "Verificado" y es un hotel de Querétaro capital.

**Páginas por necesidad** (`web/lib/tipos.ts`): una `TypePage` con `keys: []` y `features` filtra por amenidad o etiqueta en vez de subcategoría (`Place.featureKeys` guarda las originales en español, porque en `/en` se traducen). La categoría las enlaza en "Lo que más se busca". Se publican solas con 2 lugares o más: hoy salen 24 páginas por tipo, entre ellas hoteles con alberca, en el centro, con jacuzzi, con spa, pet friendly, familiares, románticos, con desayuno y cabañas; desayunos, cortes, pizza, con niños y pet friendly en comida; camping en experiencias.

**Guías:** de 4 a 14. Nuevas: Navidad y Año Nuevo, Tequis en un día, balnearios con precios 2026, cuánto cuesta el globo, en pareja, de noche, gratis o con poco dinero, qué comer, alrededores y clima por mes. El menú muestra solo 7 (`MENU_GUIDES` en `lib/nav.ts`). `GuideText` acepta links en español también en las guías en inglés: los pasa por `href(lang, …)` (antes llevaban a la página en español).

**Correcciones de contenido:** `/por-que-tequis` sin cuatro afirmaciones sin fuente (el "centro real" en Zacatecas, Carranza asiduo a los baños, el auge de los años 50 y el nombre otomí) y con una ficha de datos (altitud, población 2020, Pueblo Mágico 2012). La guía práctica tiene ahora "Preguntas antes de ir": seguridad, moverse sin auto, el tren y las inundaciones. Se quitaron de las guías la Fiesta en el Aire de diciembre (no hay edición desde 2021), las callejoneadas mensuales y el video mapping (sin registro desde 2024) y el Festival del Vino Queretano "en Tequis" (en 2026 fue en Corregidora). La página de balnearios ya no dice que todos son termales: solo El Oasis lo publica.

## 18. Search Console por API y primer plan SEO (16 nov 2026)

**Acceso:** la cuenta de servicio `tequismagico@tequis-magico.iam.gserviceaccount.com` es propietaria de `sc-domain:tequismagico.com`. La llave vive en `~/.config/tequis/gsc-key.json`, fuera del repo. `node deploy/gsc-report.mjs` saca el reporte en Markdown, y con `--inspect` agrega la indexación de las URLs clave (ver `deploy/README.md`).

**Diagnóstico** (3 al 15 nov): 3,112 apariciones, 32 clics y posición 13.8, con las apariciones diarias de 18 a 706. Las 26 URLs clave están indexadas con nuestra canónica. El detalle, el plan por fases y la línea base para medir están en [`plan-seo-2026-11.md`](plan-seo-2026-11.md).

**Cambios publicados:**
- Las fichas dicen en Google qué traen (precios, teléfono, horario, fotos propias, mapa) en vez de solo "Plaza en Tequisquiapan".
- "La Pila" se unió a "Parque La Pila", con redirección 308. Eran el mismo sitio y Google repartía la búsqueda entre las dos fichas.
- La Plaza Miguel Hidalgo y el Parque La Pila tienen descripción con fuente. Se quitaron "WiFi gratuito", "juegos infantiles" y otros datos de la carga inicial.
- La página de balnearios se titula "Balnearios y aguas termales".
- `/eventos` abre con "Este fin de semana" y ya no anuncia el Festival del Globo.
- Las guías de viñedos y de qué comer enlazan a sus listados.

SQL en `database/databasefix_seo_2026-11-16.sql` (aplicado, con respaldo). El despliegue también publicó la guía de viñedos sin La Redonda y los créditos de Los Rosales, que estaban pendientes desde el 11 nov.

**Qué no se persigue:** las búsquedas de traslados CDMX ↔ Tequis en inglés (buscan quien venda el viaje), "festival del globo 2027" (es el de León) y las búsquedas por nombre de negocio, donde gana su ficha de Google Maps. Los cambios de título y descripción tardan de 2 a 4 semanas en verse: la primera revisión es el 7 dic 2026.


## 19. Fotos y datos de redes oficiales: Vinícola Terra Salvador (16 nov 2026)

**Regla nueva:** si un negocio no tiene web, sus cuentas oficiales de Facebook o Instagram también sirven para fotos y datos. Una cuenta es oficial si su teléfono, dirección o web coinciden con los del negocio (CLAUDE.md y `docs/datos/creditos-imagenes.md`). Se leen con Claude in Chrome usando la sesión del dueño. Muchas imágenes de estas cuentas están marcadas como "Contenido generado con IA" o son carteles: se descartan.

**Terra Salvador** (`database/databasefix_terra_salvador_2026-11-16.sql`, aplicado):
- Descripción con sus vinos de uva Salvador, recorridos, catas y tablas de queso.
- Dirección de su Facebook y WhatsApp.
- Una foto real de su terraza.
- Paso a `content_verified`, así que ya entra a Google y al sitemap.
- El horario de Facebook (10 a 18 h diario) lleva años sin actualizarse: solo se menciona con aviso.

**Vinícola Tequisquiapan** (`database/databasefix_vinicola_tequisquiapan_2026-11-16.sql`, aplicado):
- La ficha decía "no tiene web", pero sí tiene: vinicolatequisquiapanboutique.com. También tiene Facebook "Vinicola Tequisquiapan" (DeliceCatembe) e Instagram @vinicola_tequisquiapan_.
- Ahora trae su historia (familia Ochoa, 2010), sus 12 vinos y los precios de las catas: $650 y $1,300 por persona, mínimo 10 personas, según la web del hotel La Toscana, que está enfrente.
- También los desayunos de fin de semana y el horario de 12 a 17 h. Su Facebook dice que los lunes cierra.
- Cuatro fotos reales y `content_verified`.

**Viña Magal** (`database/databasefix_vina_magal_2026-11-16.sql`, aplicado):
- Datos de su Instagram y su Facebook: reservas solo al 427 229 0487, terraza para catas y bodas, y su vendimia 2026 (1 de agosto, $900).
- Horario de Facebook con aviso.
- Dos fotos reales: la terraza frente al viñedo y una tabla de quesos.
- Pasó a `content_verified`.

**Vinícola San Patricio** (`database/databasefix_vinicola_san_patricio_2026-11-16.sql`, aplicado):
- Su web vinicolasp.com.mx ya responde. De ahí salen la historia (1999, la primera vinícola de Tequis desde 2001) y los tres recorridos con precio: $299, $399 y $599, niños $90.
- Su Facebook (activo) da el horario oficial: recorridos cada hora de 11:00 a 16:30 y tienda de 11 a 18 h, todos los días. Por ser reciente y oficial, ese sí va a `schedule_json`.
- Cuatro fotos de su web y `content_verified`.

**Redes sociales en su propio campo:**
- Columnas nuevas `instagram_url` y `facebook_url` en la base (`database/databasefix_redes_2026-11-16.sql`).
- El panel las captura y las valida.
- La web las muestra en la ficha (con íconos propios en `web/components/SocialIcons.tsx`, porque lucide 1.x quitó los de marcas) y en el `sameAs` del JSON-LD.
- Ya están cargadas las de Terra Salvador, Vinícola Tequisquiapan, Viña Magal y San Patricio.
- Se cargaron 39 más, de los lugares con web propia: se tomaron de los enlaces de su propia web y se revisaron a mano (`database/databasefix_redes_webs_2026-11-16.sql`). En total, 43.
- Viñedos que faltaban (`database/databasefix_redes_vinedos_2026-11-16.sql`): el Facebook de La Revuelta, Norte B (con su horario actual, de sus bios) y Los Rosales, cuyas cuentas dan el teléfono 414 280 4939 y el km 27. Eso resuelve la dirección en conflicto, y la ficha pasó a `content_verified`. Ya todos los viñedos tienen Instagram y Facebook.
- **Norte B** (`database/databasefix_norte_b_2026-11-16.sql`): sus vinos (familias Bicharraco y Corre Que Te Pillo), sus cinco cervezas con nombre en hñähñu, las experiencias Japi, Binu y Zote con precio, cuatro fotos de su web en lugar de la tira panorámica, y `content_verified`.
- **Revisión final de los 12 viñedos** (`database/databasefix_vinedos_revision_2026-11-16.sql`):
  - Fotos, contacto, mapa y horario revisados contra sus webs y cuentas; todas las webs responden.
  - Freixenet: cambian la foto de la cabalgata y la tira panorámica por el túnel de la cava y la cata.
  - La Revuelta pasa a `content_verified`, con su horario reciente de Facebook.
  - Los Rosales: correo, y su horario de Facebook con aviso porque es viejo.
  - Norte B: pin oficial.
- **La Fromelier** (`database/databasefix_la_fromelier_2026-11-16.sql`), primera de las queserías:
  - Datos de su Facebook e Instagram: teléfono y WhatsApp 427 212 0326, correo, catas maridaje y buffet de pizzas con precio.
  - Dos fotos reales de sus tablas de queso y `content_verified`.
  - Su horario de Facebook es viejo y choca con el de un directorio, así que va con aviso.
  - bodegasdemexico.com es un directorio de terceros y no se usa. lafromelier.com, el enlace de su Facebook, no está registrado.
- **La Biquette** (`database/databasefix_la_biquette_2026-11-16.sql`):
  - Datos de su Facebook e Instagram: visitas con degustación de 5 quesos, horario diario de 9:30 a 17:30, WhatsApp y correo nuevo (el de labiquette.mx ya no sirve).
  - Tres fotos reales (cava, quesos y cabras) y `content_verified`.
- **Quesos Quiroz** (`database/databasefix_quesos_quiroz_2026-11-16.sql`):
  - Datos de sus cuentas: sus 3 tiendas en Tequis, sus quesos, y La Carreta, reabierta en dic 2025 como bar de quesos, vino y piano con música en vivo.
  - Dos fotos de producto, sin fotos del local porque no publica ninguna.
  - Redes y `content_verified`.
- **La Mexicana Olé** (`database/databasefix_la_mexicana_ole_2026-11-16.sql`):
  - La web pasa de su página de UENI (plantilla con fotos de banco) a su dominio propio, que está en construcción.
  - Sus 4 sucursales; ahora también es restaurante (desayunos, café, pizzas, cortes).
  - Instagram, Facebook (inactivo desde 2022), la fachada de Carrizal 4 como foto, y `content_verified`.
- **Finca VAI** (`database/databasefix_finca_vai_2026-11-16.sql`):
  - Su web quesosvai.com se cayó el 14 nov 2026 y ahora es una página de estacionamiento de GoDaddy, así que se quitó de la ficha. Su correo tampoco recibe (no hay MX).
  - Redes de la finca (FincaVAI / @fincavai). La marca de quesos y su WhatsApp de pedidos van en el texto.
- **Balneario La Vega** (`database/databasefix_balneario_la_vega_2026-11-16.sql`), primero de los balnearios:
  - Su web es una plantilla a medias: "Galería", "Habitaciones" y "Campamento" dan 404, y el WhatsApp y los botones de redes son de relleno. Los datos nuevos salen de su Facebook oficial.
  - Precios de sus carteles: entrada general $100 ($50 niños y adultos mayores con credencial), campamento $100, y habitaciones con entrada incluida desde $1,000 (2 personas), $1,400 (4) y $1,800 (6). No se permiten envases de vidrio ni mascotas.
  - Una foto nueva (alberca, toboganes y jardín) de su Facebook, porque la web no tiene galería. No se agregó el correo (el dominio no recibe) ni el Instagram @balneariolavega (vacío, sin nada que lo ligue al negocio).
- **Parque Acuático El Oasis** (`database/databasefix_el_oasis_2026-11-16.sql`):
  - Su web está al día: el campamento subió a $290 adultos y $250 niños (su Facebook todavía da los precios viejos). Se agregaron la Tierra de la Fantasía, los toboganes de 120 m, los campos de futbol, el minisúper y la venta de boletos en línea.
  - Pin real, de su enlace de Google Maps: el anterior era aproximado e idéntico al de Termas del Rey.
  - Facebook ElOasisTx e Instagram @eloasistequisquiapan. Su Instagram enlaza a eloasistequisquiapan.com.mx, que no está registrado.
  - Dos fotos más de la galería de su web (Tierra de la Fantasía y campamento).
- **Termas del Rey** (`database/databasefix_termas_del_rey_2026-11-16.sql`):
  - Teléfono resuelto: su Facebook y el texto de su web dan el 441 277 1525; el 442 de su botón de llamar es una errata. Ya cuenta como `content_verified`. WhatsApp nuevo de su Facebook.
  - Horario: su Facebook fijó el 17 sep 2026 "sábados y domingos de 9 a 18 h" (su web sigue diciendo viernes a domingo). La ficha pide confirmar fuera del verano.
  - Pin real, del mapa de su página de Contacto. Era el mismo aproximado que tenía El Oasis.
  - Una foto más de su web (Castillo del Rey). Su galería tiene texto encima de cada foto y hay imágenes hechas con Gemini.
- **Yoot Masajes y Bienestar** (`database/databasefix_yoot_2026-11-16.sql`):
  - Dirección corregida a Guillermo Prieto 3-A (Plaza La Capilla), la que da el propio negocio en todas sus cuentas, con el pin de Google Maps. Antes tenía Salvador Michaus 4 del DENUE.
  - Horario de su cartel fijado (19 oct 2026), servicios de sus carteles, Facebook e Instagram, y `content_verified`.
  - Fotos: sus publicaciones recientes son carteles con imágenes que parecen de IA, pero en las de 2024 hay fotos reales del local con marco o logos. Se usan dos (cabina y fachada), recortadas (`database/databasefix_yoot_fotos_2026-11-16.sql`).
- **Xantico Spa** (`database/databasefix_xantico_2026-11-16.sql`):
  - La ficha era mínima (solo DENUE y Turismo). Su Facebook e Instagram confirman el teléfono y dan la dirección real: Ezequiel Montes 142, interior 13 (el DENUE decía Camelinas 142). Pin de Google Maps.
  - Servicios de sus cuentas, masaje en su jardín, dos fotos reales (jardín y piedras calientes), redes y `content_verified`. No publica horario ni precios vigentes.
- **Espacio Sense Spa – La Casona** (`database/databasefix_espacio_sense_2026-11-16.sql`):
  - Su página del spa dice "abierto a todo público": la ficha ya no da a entender que es solo para huéspedes. Tratamientos de agave, rituales y temazcal; la lista de precios de su web es de 2018-19 y no se usa.
  - Dos fotos más de su web (temazcal y sauna) y `content_verified`.
- **Spa Studio 7** dado de baja (`is_active = false`, `database/databasefix_spa_studio_7_2026-11-16.sql`). Es el spa del Hotel San Carlos, que sigue con su ficha. Su URL da 404, como la de cualquier lugar dado de baja.
- **Temazcal Tonatiu Iquzayampa** (`database/databasefix_temazcal_tonatiu_2026-11-16.sql`):
  - Tiene web en Google Sites (la vieja en negocio.site daba 404) con menú y "precios vigentes a diciembre 2026": paquetes de temazcal, extras (barro, tinas de hierbas, vino y hielo, masajes) y una habitación. Facebook e Instagram oficiales.
  - Cuatro fotos de su web (interior del temazcal, fuego, hierbas, vapor), pin de su enlace de Google Maps y `content_verified`.
  - Las imágenes de Google Sites solo se descargan con sesión; Chrome bloquea varias descargas seguidas en el mismo sitio, así que se juntaron en una sola imagen y se separaron después.
- **Temazcal Tres Marías** (`database/databasefix_temazcal_tres_marias_2026-11-16.sql`):
  - Su Facebook oficial confirma dirección, teléfono y correo. Tres fotos reales (temazcal, alberca y jacuzzi), su descripción ("instalaciones discretas, privadas… todo con previa cita"), pin de Google y `content_verified`.
  - No se usaron: el horario de su ficha de Google sin reclamar (7 a 21 h, que Fresha copia), los precios de una agencia (tequisquiapan.com.mx) ni su página vieja de Facebook de 2015, a la que todavía lleva Google.
- **Casa Gayatri** (`database/databasefix_casa_gayatri_2026-11-16.sql`):
  - Sus cuentas confirman teléfono, correo y dirección. Temazcal cada fin de semana a $350 por persona (con fruta, té y alberca natural, oct 2026), masajes, yoga, talleres, comida saludable y hospedaje pet friendly. Cuatro fotos reales de su Facebook, redes, pin y `content_verified`.
  - Su calendario también anuncia ceremonias con plantas (ayahuasca, peyote, San Pedro): no van en la ficha.
- Con esto, ningún spa ni temazcal usa ya la foto genérica de "Cata de quesos y vino".
- **MD Turismo y Experiencias** (`database/databasefix_md_turismo_2026-11-16.sql`), primero de los tours: free tour de los sábados (10 y 16 h, desde la Plaza Miguel Hidalgo, aportación voluntaria), tour nocturno solo adultos, mina de ópalo y dos fotos más de su web. Su tienda en línea oculta los precios.
- **TX Ecotours** (`database/databasefix_tx_ecotours_2026-11-16.sql`): precios de su tienda en línea (rutas de $850 a $1,350 por persona en promoción, más IVA; Ruta del Pedernal $6,500 por vehículo), horario diario de 9 a 21 h, WhatsApp y sus cabañas en Ezequiel Montes.
- **Vino Tours** (`database/databasefix_vino_tours_2026-11-16.sql`): sus cuentas confirman dirección y correo y dan el 414 104 4801 (el DENUE daba otro). Tour diario de unas 7 horas, Noches de Leyendas, redes, una foto propia y `content_verified`. Su web vinotours.mx bloquea con Cloudflare también a navegadores normales: sigue sin website.
- **Viajes y Enoturismo** (`database/databasefix_viajes_y_enoturismo_2026-11-16.sql`): tour a las minas de ópalo, su tienda gourmet y su hotel, correo, y tres fotos reales del tour al ópalo de su web (antes tenía la genérica de quesos y vino; las de los tours de vino son carteles con fotos de banco). Sus precios siguen siendo los de 2025.
- **Manaly** dado de baja (`database/databasefix_manaly_cerrado_2026-11-16.sql`): sus propias cuentas anunciaron el cierre el 5 sep 2024. El DENUE y el directorio de Turismo 2025 lo seguían listando: los lugares del DENUE sin presencia reciente pueden estar cerrados.
- **Delicias del Mar** (`database/databasefix_delicias_del_mar_2026-11-16.sql`): su Facebook resuelve el teléfono y el pin, menú con precios de sep 2026, una foto real (sus fotos recientes de platillos tienen fondos de playa montados) y `content_verified`.
- **Chiltepín** (`database/databasefix_chiltepin_2026-11-16.sql`): sus cuentas resuelven el teléfono (414 231 0019), horario de jueves a domingo de 13 a 20 h, platillos, redes, tres fotos reales y `content_verified`.
- **Birria Los Compadres** (`database/databasefix_birria_los_compadres_2026-11-16.sql`): sus cuentas confirman los dos teléfonos y la sucursal de Bordo Blanco; menú, entrega a domicilio, una foto real y `content_verified`. Una publicación de nov 2026 menciona un local en Fernando de Tapia esquina 2 de Abril (de 8 a 17 h) que parece otra sucursal: si es un cambio de local, hay que mover la ficha.
- **La Ranchería** (`database/databasefix_la_rancheria_2026-11-16.sql`): su Facebook la confirma; pasa a Parrilla (carnes al carbón y cortes), con desayunos de fin de semana, área de juegos, tres fotos reales y `content_verified`. No publica horario ni precios.
- **Portal del Cabrito** (`database/databasefix_portal_del_cabrito_2026-11-16.sql`): tiene web propia (cabrito.mx) con menú y precios, horario diario de 13 a 19 h, teléfono y WhatsApp nuevos, redes, cuatro fotos y `content_verified`. El teléfono del directorio de Turismo no aparece en su web.
- **Bucaneros Mariscos** (`database/databasefix_bucaneros_2026-11-16.sql`): su Facebook resuelve los tres teléfonos (442 391 0412, y 414 121 8698 para pedidos) y la dirección (Andador Vista Hermosa, frente al Parador Artesanal); una foto real y `content_verified`.
- **Sr. Sol** dado de baja (`database/databasefix_sr_sol_cerrado_2026-11-16.sql`): dejó de publicar como Sr. Sol en 2024 y su página se convirtió en Ramenzilla, un ramen a domicilio en la Ciudad de México con el mismo WhatsApp.
- **Quekas TX** (`database/databasefix_quekas_tx_2026-11-16.sql`): su Facebook confirma la dirección y da otro teléfono (414 226 1373); quesadillas de guisado, gorditas, desayunos, entrega en el centro, dos fotos (fachada y quesadillas) y `content_verified`.
- **Suvlaki** dado de baja (`database/databasefix_suvlaki_cerrado_2026-11-16.sql`): el dueño del sitio confirma que ya no está funcionando.
- **Mi Cabaña** (`database/databasefix_mi_cabana_2026-11-16.sql`): sus cuentas dan el horario (jueves a martes, desayuno 9:30–13 y comida 14–18) y otro teléfono (427 195 0343); comida mexicana y cortes desde 1980, una foto y `content_verified`. Primer horario partido en `schedule_json` ("9:30–13:00 y 14:00–18:00"); `lib/schedule.ts` ya lo entiende.
- **Camino a Bremen** (`database/databasefix_camino_a_bremen_2026-11-16.sql`): pasa a Pizzería (pizza al horno de leña, pasta fresca, pan artesanal); sus cuentas resuelven el teléfono (414 273 4113), desayuno de cochinita los fines de semana, tres fotos y `content_verified`.
- **La Gallera** (`database/databasefix_la_gallera_2026-11-16.sql`): tiene web propia (lagallera.com.mx) con menú y precios actualizados en mar 2026; horario de 12 a 23 h, servicios, redes y `content_verified`. Las fotos de su web son recortes montados con logo; se usan dos de su Facebook (fachada de noche y guacamole, recortada) (`database/databasefix_la_gallera_fotos_2026-11-16.sql`).
- **Las Vegas Welcome Fast Food** dado de baja (`database/databasefix_las_vegas_welcome_2026-11-16.sql`) a petición del dueño del sitio.
- **La Antigua** (`database/databasefix_la_antigua_2026-11-16.sql`): su Facebook la confirma (teléfono en su letrero); terraza, desayunos desde las 8 h, tres fotos reales y `content_verified`. No publica horario completo ni precios.
- **La Quercia Ristorante** (`database/databasefix_la_quercia_2026-11-16.sql`): su Facebook confirma que es italiano, da el horario (miércoles a lunes, 14 a 20 h), platillos, servicio a domicilio y dos fotos reales; `content_verified`. El dominio que enlaza (laquerciatequis.com) no está registrado.
- **Santo Tomate** (`database/databasefix_santo_tomate_2026-11-16.sql`): su Instagram confirma Juárez Poniente 47 y el teléfono; restaurante bar con desayunos de martes a domingo (8:30–13, buffet en fin de semana), pizzas, música en vivo, una foto y `content_verified`.
- **Helados Rollato** (`database/databasefix_helados_rollato_2026-11-16.sql`): sus cuentas dan la dirección exacta (Juárez 3B, junto al Hotel Neptuno), el horario (diario de 12 a 19 h), helado en rollo y bubble tea con más de 70 sabores, una foto y `content_verified`. El teléfono sigue siendo el de Turismo.
- **Buenos Días, desayunos y café** dado de baja (`database/databasefix_buenos_dias_2026-11-16.sql`) a petición del dueño del sitio.
- **Cafetería Laysu** (`database/databasefix_cafeteria_laysu_2026-11-16.sql`): sus cuentas resuelven el teléfono (414 273 0383) y dan el horario (martes a domingo); pastelería, café y bistró, dos fotos recortadas y `content_verified`.
- **Sala Vivé Wine Bar** (`database/databasefix_sala_vive_wine_bar_2026-11-16.sql`): "Wine Bar Freixenet" era el wine bar de Sala Vivé (Freixenet de México); nombre real (redirect `wine-bar-freixenet`), carta 2026, tres fotos de salavive.mx y `content_verified`. Pendiente: horario (no lo publica; su carta trae el teléfono con la lada 441 por error).
- **Dudi Coffee House** (`database/databasefix_dudi_coffee_house_2026-11-16.sql`): su Facebook confirma la dirección; tres fotos de ahí y descripción con lo que vende. Sigue con `content_verified = false`: no da teléfono ni horario y no publica desde el 1 dic 2023. Pendiente: confirmar que siga abierto.
- **La Jauría** (`database/databasefix_la_jauria_cerrado_2026-11-16.sql`): dada de baja; su Instagram anunció el cierre el 25 oct 2024 ("hasta el 1 de noviembre", como pausa) y no ha vuelto a publicar.
- **La Crepe** (`database/databasefix_la_crepe_2026-11-16.sql`): sus cuentas confirman teléfono y dirección; dos sucursales (Plaza Los Arcos y Juárez 21), martes cerrado, precios de su cartel, tres fotos y `content_verified`. Sin horario: la nota de Despierta Tequis (16:00–22:00) choca con su happy hour de 15:00 a 17:00.
- **Alita Mía** (`database/databasefix_alita_mia_2026-11-16.sql`): dirección real (Laguna de Agua Brava 115, La Lagunita; la de Turismo venía mal escrita), horario, menú con precios, subcategoría Restaurante (no es bar), tres fotos sin etiqueta de IA y `content_verified`. Pendiente: afinar el pin.
- **Chocolate Molinillo** (`database/databasefix_chocolate_molinillo_2026-11-17.sql`): teléfono de sus cuentas (414 114 6943, no el de Turismo), cafetería con repostería y tienda de loza, dos fotos de su Facebook y `content_verified`. Sin horario publicado.
- **El Carbonero** (`database/databasefix_el_carbonero_2026-11-17.sql`): teléfono de su Instagram (414 107 8866), jardín, área de juegos, pet friendly, desayuno buffet de fin de semana, cuatro fotos de 2024 y `content_verified`. El Facebook "Carbonero tequis" que se nos pasó es de otro negocio (puesto de hamburguesas en Bordo Blanco). Sin horario general.
- **La Puerta** (Juárez Poniente 5, `database/databasefix_la_puerta_fotos_2026-11-17.sql`): sin web ni redes oficiales (solo TripAdvisor, no reclamado, última opinión ene 2024). Por decisión del usuario lleva tres fotos de clientes de TripAdvisor, con crédito (excepción anotada en CLAUDE.md); datos sin cambio y `content_verified = false`.
- **El Regocijo** dado de baja (`database/databasefix_el_regocijo_2026-11-18.sql`) a petición del dueño del sitio.
- **Idearte Café** (`database/databasefix_idearte_cafe_2026-11-18.sql`): sus cuentas dan la dirección actual (Francisco I. Madero 7A esq. Heroico Colegio Militar, la segunda fila del DENUE; antes Guillermo Prieto 18 bis), WhatsApp, redes, casa tostadora y catas, una foto del interior y `content_verified`. Sin horario publicado. Las otras dos fotos (barra y letrero) entraron después (`database/databasefix_idearte_fotos_2026-11-18.sql`).
- **Casa Rafaela** (`database/databasefix_casa_rafaela_2026-11-18.sql`): sus cuentas confirman Juárez Oriente 5 y el 414 140 4767 (no el 414 112 0115 del PDF), horario de lunes a domingo de 8 a 22 h, música en vivo, reservaciones, área infantil y pet friendly, tres fotos y redes. Sigue con `content_verified = false`: no publica desde septiembre de 2025. Pendiente: confirmar que siga abierto.
- **Lula's Pizza, Pasta & Salad** (`database/databasefix_lulas_pizza_2026-11-18.sql`): sus cuentas confirman Arteaga 36 y el 414 102 1949 (también su WhatsApp de pedidos), horario de martes a domingo de 13 a 21 h, menú 2026 con precios, servicio a domicilio, redes, tres fotos reales (fachada de 2019 y dos pizzas de 2018; lo que publica desde 2025 son carteles con imágenes generadas) y `content_verified`.
- **Casa Suelem** (`database/databasefix_casa_suelem_2026-11-18.sql`): sus cuentas confirman Morelos 21 y el 414 104 1425 (también WhatsApp de reservas), horario de miércoles a domingo, menú con precios desde su Linktree (carnes maduradas, barbacoa de chivo, coctelería, brunch dominical), `expensive`, redes, tres fotos y `content_verified`.
- **Sabor a Mí** (`database/databasefix_sabor_a_mi_2026-11-18.sql`): sus cuentas confirman Juárez 1 y el 414 140 5028 (no el 427 119 6516 del PDF); WhatsApp 414 118 0011, redes, desayunos y tres fotos de 2020. Sigue con `content_verified = false`: no publica desde agosto de 2022 (el DENUE lo registró en nov 2024). Sin horario ni precios vigentes. Pendiente: confirmar que siga abierto.
- **Vika Gastrobar** (`database/databasefix_vika_2026-11-18.sql`): sus cuentas confirman Morelos 13 y dan el teléfono completo, 414 114 0090 (el "(414) 140090" incompleto de Turismo), que también es su WhatsApp; terraza, desayunos y brunch, coctelería, reservaciones, `moderate` ($$ de Facebook), redes, dos fotos y `content_verified`. Sin horario publicado. Se descartó una foto con pinta de IA (1024x1536).
- **Cilantro y Perejil** (`database/databasefix_cilantro_y_perejil_2026-11-18.sql`): se mudó el 1 abr 2026 a la planta alta del Hotel Casa Blanca (5 de Mayo 6); nueva dirección y pin (el del DENUE del hotel). Su Facebook confirma el 414 273 4751. Redes, desayunos, terraza/balcón, bar, `expensive` ($$$ de Facebook), tres fotos del local nuevo y `content_verified`. Sin horario: la bio de Instagram y Facebook no coinciden. Se descartó una foto con la marca de Gemini.
- **El Rincón de Tequis** (`database/databasefix_el_rincon_de_tequis_2026-11-18.sql`): su Facebook confirma Morelos 20 esq. 5 de Mayo y da el 414 109 4153 (no el 414 688 0439 de tt-dir); desayunos a diario de 9 a 13 h menos los miércoles, comida desde la 1; terraza, `moderate`, tres fotos y `content_verified`. El Instagram @elrincondetx no se guardó: sin dirección ni teléfono, 4 seguidores, sin publicar desde 2023.
- **Mágico Tequis** (`database/databasefix_magico_tequis_2026-11-18.sql`): sus cuentas confirman Juárez 16 y el 477 670 2080; horario diario de 7 a 22 h, menú 2026 con precios (desayunos $170-275), pet friendly, servicio a domicilio, terraza, bar, `moderate`, redes, dos fotos y `content_verified`. Se quitó la etiqueta Pizza (venía de su carta vieja). Su Facebook ya publica imágenes marcadas como "Contenido de IA": no se usaron.
- **Museo del Queso y el Vino** (`database/databasefix_museo_queso_vino_2026-11-18.sql`): su Facebook confirma el 414 273 6485 y lo presenta como restaurante y bar de vinos de Quesos VAI (pizzas a la leña, vinos y cerveza de la región); patio, `moderate`, tres fotos de 2022. Sigue con `content_verified = false`: no publica desde febrero de 2023. El Instagram dado (1 publicación de 2021) no se guardó. Pendiente: confirmar que siga abierto.
- **La Taberna Alemana** (`database/databasefix_taberna_alemana_2026-11-18.sql`): Seckbach Haus, comida alemana; sus cuentas (sin teléfono ni dirección) se confirmaron por su ubicación frente al Mercado Guadalupano y porque Turismo enlaza ese Facebook. Subcategoría Bar → Restaurante, redes, `moderate`, una foto. Sigue con `content_verified = false`: no publica desde febrero de 2024. Pendiente: confirmar que siga abierto y su teléfono.
- **Piadina Beer & Kitchen** (`database/databasefix_piadina_2026-11-18.sql`): tiene web propia en Wix (lapiadinakitchen.wixsite.com/piadina) con el teléfono y la dirección de la base; se guarda como `website`, con redes, horario de miércoles a domingo, menú con precios, `moderate`, dos fotos de su web y `content_verified`.
- **Gerardo's Video Pizza** dado de baja (`database/databasefix_gerardos_video_pizza_2026-11-18.sql`) a petición del dueño del sitio.
- **Wings Bar → Terraza Wings** (`database/databasefix_terraza_wings_2026-11-18.sql`): su nombre actual, con redirect `wings-bar` → `terraza-wings`. Sus cuentas confirman el crucero y el 414 219 7095; horario diario de 13:00 a 00:30, alitas, mariscos y hamburguesas, partidos y música en vivo, `moderate`, redes y `content_verified`. Cuatro fotos reales de su Facebook (`database/databasefix_terraza_wings_fotos_2026-11-18.sql`): la portada con la fachada, el salón, el billar y unas margaritas.
- **Pozolería Kauil** (`database/databasefix_pozoleria_kauil_2026-11-18.sql`): su Facebook confirma dirección, teléfono y correo; "la casa del pozole negro", pozoles por litro, antojitos, `moderate` y cuatro fotos reales (fachada de día y de noche, pozole, pambazo). Sigue con `content_verified = false`: no publica desde marzo de 2025. Pendiente: confirmar que siga abierto.
- **Estación 31** (`database/databasefix_estacion_31_2026-11-18.sql`): sus cuentas dan los dos teléfonos que tenían en conflicto Turismo y el PDF (414 219 2310 y 414 690 1903, ambos WhatsApp); restaurante y terraza con horno de leña, desayunos, pet friendly, `moderate`, redes, cuatro fotos de la sucursal de Tequis y `content_verified`. Sin horario de Tequis (solo publican el de Bernal).
- **Tres Cuartos Cocina de Brasa** (`database/databasefix_tres_cuartos_2026-11-18.sql`): sus cuentas confirman el 414 120 6545 y dan Morelos Norte 1C-C (antes "Andador Juárez 1"); horario de martes a domingo de 13:00 a 22:30, cortes en Josper y cocina asiática, desayunos de fin de semana, club los sábados, `expensive`, redes, cuatro fotos y `content_verified`. Su web trescuartosrestaurante.com es una plantilla de Wix vacía.
- **Gorditas Las Crucitas** (`database/databasefix_gorditas_las_crucitas_2026-11-18.sql`): su Facebook confirma Juárez 96 y el 414 105 3325; horario de jueves a lunes de 9:00 a 14:30 (avisos de jul y sep 2025), menú de quince guisos, para llevar, `moderate` y cuatro fotos reales. Sigue con `content_verified = false`: no publica desde septiembre de 2025. Pendiente: confirmar que siga abierto.
- **Cuatro Barrios Bistró Kitchen** (`database/databasefix_cuatro_barrios_2026-11-18.sql`): sus cuentas confirman la Plaza Los Arcos y dan el 414 140 4531 (no el 442 818 7225 de tt-dir y el PDF); desayunos y brunch, `budget`, redes, cuatro fotos y `content_verified`. Sin horario publicado.
- **Bacha & Co** (`database/databasefix_bacha_2026-11-18.sql`): sus cuentas confirman dirección y teléfono; "Bashir & Co" (tt-dir y PDF) era su nombre anterior. Pizzas, salchichas con chucrut, cerveza artesanal, terraza, para llevar, `moderate`, redes, cuatro fotos y `content_verified`. Sin horario publicado.
- **Restaurante Gourmet La Doña** (`database/databasefix_la_dona_2026-11-18.sql`): sus cuentas confirman la carretera km 16.3 y el 414 690 3855; horario diario desde las 9 (cierra 21, 20 o 18 h según el día), desayunos y brunch, reservaciones, `moderate`, redes, tres fotos (fachada, pulpo, pescado; las dos últimas recortadas) y `content_verified`. Su Facebook publica imágenes marcadas como "Contenido de IA": no se usaron.
- **Los Vitrales** dado de baja (`database/databasefix_los_vitrales_2026-11-18.sql`) a petición del dueño del sitio.
- **Quilombo Grill** (`database/databasefix_quilombo_grill_2026-11-18.sql`): su Facebook confirma Morelos 5 (Plaza La Capilla) y el 414 273 0761; parrilla argentina desde 2016, cortes Sterling Silver, terraza, `moderate`, redes, cuatro fotos y `content_verified`. Sin horario publicado.
- **Restaurante Argentino La Tuba** dado de baja (`database/databasefix_la_tuba_2026-11-18.sql`) a petición del dueño del sitio.
- **K-18 Grill** (`database/databasefix_k18_grill_2026-11-18.sql`): Instagram y Facebook confirman km 18 y el 414 291 7014; horario diario desde las 13 h, cortes y coctelería, terraza, reservaciones, redes, cuatro fotos reales y `content_verified`. Muchas de sus imágenes están marcadas como generadas con IA: no se usaron. Se quitaron "Área de juegos" y "Música en vivo" (sin confirmar).
- **Asadero Ajúa** (`database/databasefix_asadero_ajua_2026-11-18.sql`): su Instagram confirma Bordo Blanco y el 442 300 5063; dirección de 2025 (km 16+300), parrilladas y cortes norteños, terraza, bar, reservaciones, Instagram y cuatro fotos reales. Sin Facebook ni horario publicados; última publicación del 20 may 2025, así que sigue con `content_verified = false`.
- **Madre Selva Pizza** (`database/databasefix_madre_selva_2026-11-18.sql`): Facebook e Instagram confirman Morelos Norte 4, el 414 273 2880 y el correo; horario (martes cerrado), menú de "arma tu pizza" desde $195, patio, reservaciones, pedidos y domicilio, redes, cuatro fotos reales y `content_verified`.
- **Caterin Pizzería Ristorante** (`database/databasefix_caterin_2026-11-18.sql`): Facebook e Instagram confirman km 23 y el correo; teléfono corregido a 414 219 2133 (el de la base no aparece en sus cuentas), horario de miércoles a domingo (el de Instagram; el de Facebook tiene tres años), pet friendly y para llevar, redes, cinco fotos reales del local nuevo y `content_verified`. Se quitaron "Estacionamiento" (sin fuente) y no se marcó el área de juegos, que era del local anterior.
- **El Cortijo** (`database/databasefix_el_cortijo_2026-11-18.sql`): su Instagram confirma que está dentro del Hotel La Querencia; teléfono corregido al de reservaciones (414 106 2170), buffets de barbacoa (sábado) y dominical con precios, terraza, bar, Instagram, cinco fotos reales y `content_verified`. Sin horario publicado.
- **Jäpi** (`database/databasefix_japi_2026-11-18.sql`): Facebook (vivejapimx) e Instagram confirman Hacienda de la Asunción 205 y el 414 118 2858; horario nuevo de 8 a 21 h (domingo a las 19 h, cierra martes y miércoles), desayunos con precios, patio, reservaciones y WhatsApp, correo, redes, cuatro fotos reales y `content_verified`. En la base no estaba como "Japi" sino como "Jäpi" (se encontró por el teléfono).
- **La Palapa Sensorial** (`database/databasefix_la_palapa_sensorial_2026-11-18.sql`): Instagram nuevo (oct 2026) con horario de 14 a 23 h todos los días y parrillada para dos; Facebook (sin actividad desde 2019) confirma la dirección. Casi todas sus imágenes son de IA (una con la etiqueta de Instagram) o de stock: solo se usó una foto real. Teléfono sin confirmar, sigue con `content_verified = false`; se quitó "Deportes".
- **El Atorón** (`database/databasefix_el_atoron_2026-11-18.sql`): su web ya responde por http (no por https) y da horario de 8 a 24 h todos los días; Facebook confirma dirección y teléfono, WhatsApp 414 112 1614, tres fotos reales (comedor, pancita, pozole). Se quitaron "Área de juegos", "Vinos locales" y "Familiar" (solo de tequis.travel). Sin redes activas desde 2020: sigue con `content_verified = false`.
- **La Charamusca** (`database/databasefix_la_charamusca_2026-11-18.sql`): su web (lacharamusca.com.mx) y las publicaciones de la cadena (ago 2026) confirman la Suc. Tequisquiapan Centro con el 414 273 0504; ahora como Cafetería, con desayunos, precios, redes de la cadena y `content_verified`. No hay fotos del local de Tequis en ninguna fuente: se usaron dos fotos de platillos de la cadena sin etiqueta de IA. Pendiente: la Suc. Pedregal (414 273 6390) no está en la base.
- **Il Sapore Italiano** (`database/databasefix_il_sapore_2026-11-18.sql`): su Instagram confirma Fuentesillas 63, el 414 273 0229 y las reservaciones al 414 112 8521; música en vivo sin cover, desde el 2000, Instagram, dos fotos reales y `content_verified`. Se quitaron siete amenidades que solo venían de tequis.travel o de su web vieja (local anterior en Av. Juárez). Sin horario publicado.
- **Rincón Mexicano** (`database/databasefix_rincon_mexicano_2026-11-18.sql`): Facebook e Instagram confirman Portal Independencia 5 (planta alta) y el 414 273 4678; horario, WhatsApp 414 187 6414, carta de su web, terraza bar, seis fotos reales y `content_verified`. Se quitó "Pet Friendly" (solo de México Desconocido); una bebida de su Instagram está marcada como IA y no se usó.
- **Pizzas Don Rigo Sucursal** (`database/databasefix_pizzas_don_rigo_sucursal_2026-11-18.sql`): alta nueva (otro local que el de Juárez Poniente 102). Su Facebook da Campesinos de América L3 M39 (se cambió en feb 2023), el 414 280 5379 como teléfono y WhatsApp, domicilio y para llevar; tres fotos reales y `content_verified`. Sin horario (el de Facebook tiene 6 años). La etiqueta "Pizzas" se corrigió a "Pizza" en los tres lugares que la tenían. El primer intento falló porque `price_range` no acepta NULL (va `''`).
- **Pizzas Don Rigo** (`database/databasefix_pizzas_don_rigo_2026-11-18.sql`): el local principal, en Juárez Poniente 102 junto a Las Crucitas (el dueño del sitio dice que es el que funciona). Su Facebook confirma dirección y teléfono; descripción, terraza, para llevar, Facebook y una foto real del interior. Última publicación de sep 2025 y horario de hace 5 años: sigue con `content_verified = false`.
- **Hotel Boutique Regalo del Alma** (`database/databasefix_regalo_del_alma_2026-11-18.sql`): la web hotelregalodelalma.com-website.com es de un revendedor (com-hotel.com, "no oficial") y no se usó. Sin web ni redes propias; descripción, amenidades y una foto de la gerencia de su ficha de TripAdvisor. Sigue con `content_verified = false`.
- **Hotel Casa Jasave** (`database/databasefix_casa_jasave_2026-11-18.sql`): su Facebook confirma Juárez Oriente 5 y el 414 108 4034; 11 habitaciones (3 con balcón), correo, Facebook y cuatro fotos reales. Su web (casajasavehotel.net) ya no existe y su última publicación es de 2016: sigue con `content_verified = false`.
- **Hotel Villa Florencia** (`database/databasefix_villa_florencia_2026-11-18.sql`): la web hotelvillaflorenciatequisquiapan.com no se pudo confirmar como del hotel (dominio de sep 2026 con datos ocultos, reservas por hotelratedirect.com, textos de agencia; el Facebook no la enlaza) y no se usó. Facebook (sin publicar desde 2018), restaurante Le Marché, alberca, bodas y tres fotos reales. Sigue con `content_verified = false`.
- **La Casa Roja** (`database/databasefix_la_casa_roja_2026-11-18.sql`): Facebook e Instagram confirman Camino al Sauz 65 y el 442 186 5514; alberca, restaurante nuevo (horario de 2026), WhatsApp, redes, cinco fotos reales del hotel y `content_verified`. Las imágenes del restaurante son de IA (una con la etiqueta) y no se usaron.
- **Hotel La Querencia** (`database/databasefix_la_querencia_2026-11-18.sql`): web propia laquerenciatx.com (Wix) con el 414 106 2170 y su Instagram; ahora Hotel Boutique, con dos albercas (una techada y climatizada), ruedo, salón de eventos, correo, web, Instagram, seis fotos de su web y `content_verified`. El Cortijo toma su página de reservas como web.
- **Hotel Casa Frida** (`database/databasefix_casa_frida_2026-11-18.sql`): su Facebook confirma el 442 300 2501; ahora Hotel Boutique, con murales de Frida, Facebook y una foto real (las demás son sesiones con modelos). El Airbnb "Casa Frida" es una casa de una administradora (BbHomeMx) y no se pudo ligar al hotel. Sin publicaciones desde 2023: `content_verified = false`.
- **Cabañas Quinta Rancho Viejo** (`database/databasefix_quinta_rancho_viejo_2026-11-18.sql`): su Instagram de 2018-2023 da el teléfono de la base; ahora usan el 414 122 8246 (también WhatsApp). Cinco cabañas, alberca climatizada, jardín de eventos, correo, redes, seis fotos reales y `content_verified`.
- **Hotel Asunción** (`database/databasefix_hotel_asuncion_2026-11-18.sql`): antes "Hotel Asunción Hacienda del Carmen"; su letrero y sus redes dicen "Hotel Asunción Tx", así que se renombró y `hotel-asuncion-hacienda-del-carmen` redirige a `hotel-asuncion`. Facebook e Instagram confirman Olivo 12 y el 414 273 0778; correo, redes, alberca, seis fotos reales y `content_verified`.
- **Hotel Boutique M&F** (`database/databasefix_hotel_boutique_myf_2026-11-18.sql`): Facebook e Instagram (y su bar Crown) confirman Heroico Colegio Militar 24 y el 414 273 5801, pero no publican desde dic 2023. Dirección con número, redes, alberca, terraza bar y una foto real de habitación. Sigue con `content_verified = false`.
- **Hotel Villa 12** (`database/databasefix_hotel_villa_12_2026-11-18.sql`): su Facebook confirma Niños Héroes 63, teléfono y correo; terraza mirador, Facebook y cinco fotos reales (chicas). Sin publicaciones desde 2019 y su liga de reservas en Cloudbeds ya no existe: sigue con `content_verified = false`.
- **Posada de Don Juan** (`database/databasefix_posada_don_juan_2026-11-18.sql`): Facebook e Instagram confirman Centenario 20; teléfono cambiado al de sus cuentas (414 219 6125, también WhatsApp), correo, precio desde $400 por persona, redes y cuatro fotos reales (tres sacadas de marcos tipo polaroid, enderezadas). Sin publicaciones desde 2022: `content_verified = false`.
- **Hotel Las Delicias** (`database/databasefix_las_delicias_2026-11-18.sql`): web propia hotellasdelicias.com.mx (nov 2025) con 5 de Mayo 1 y el 414 273 0180 (la base tenía otro); albercas de agua termal, alberca privada, eventos, precios de suites, web, Instagram, siete fotos de su web (sin la de Gemini) y `content_verified`.
- **Hotel Real de San José** (`database/databasefix_real_de_san_jose_2026-11-18.sql`): web propia realdesanjosehotel.com.mx (2020) con Juárez Ote. 113 y el 414 273 1057; el teléfono de la base resultó ser su WhatsApp. Albercas climatizadas, jacuzzi, spa, gimnasio, restaurante Las Tejas, salón Las Hadas, correo, web, redes, siete fotos de su web y `content_verified`.
- **Hotel del Parque** (`database/databasefix_hotel_del_parque_2026-11-19.sql`): su web es solo "en construcción" (no se guarda); su Facebook, activo en oct 2026, confirma el 414 273 0938. Desde 1990, patio con fuente, alberca, restaurante, jacuzzi en algunas habitaciones, Facebook, seis fotos reales y `content_verified`.
- **Hotel La Rinconada** (`database/databasefix_hotel_la_rinconada_2026-11-19.sql`): su web es solo "próximo lanzamiento" (no se guarda); su Facebook coincide en la dirección pero no publica desde 2020. Villas de dos pisos con cocina y chimenea, alberca y jardín con juegos (de sus tarifas de 2019), correo, Facebook y nueve fotos reales; sigue sin `content_verified`.
- **Posada Siete Soles**, antes "7 Soles" (`database/databasefix_posada_siete_soles_2026-11-19.sql`): su dominio venció; su perfil de Facebook (sin teléfono ni dirección, se reconoce por el nombre) da alberca, jardín y kiosco en La Tortuga y siete fotos reales. Sin publicar desde feb 2025: sin `content_verified`. Redirect `7-soles` → `posada-siete-soles`.
- **Bungalows Tequisquiapan** (`database/databasefix_bungalows_tequisquiapan_2026-11-19.sql`): su dominio no existe; su Facebook, activo en nov 2026, confirma el 414 231 5836 y la calle Alcatraz 5. Bungalows para 5 a 10, alberca, asador, salón para eventos, correo, siete fotos reales sin logo y `content_verified`.
- **Cabañas Gil** (`database/databasefix_cabanas_gil_2026-11-19.sql`): sin web; su Facebook confirma teléfono y dirección y detalla las seis cabañas (alberca climatizada, cocina, cochera, sin mascotas). Correo, nueve fotos reales. Sin actividad desde dic 2023: sin `content_verified`.
- **Casa Geranios** (`database/databasefix_casa_geranios_2026-11-19.sql`): su dominio venció; su Facebook confirma teléfono y calle, pero no publica desde mar 2023. Descripción con lo que muestran sus fotos, Facebook y cinco fotos reales; sin `content_verified`.
- **Casa Pahpaqui**, antes "Hostal Pahpaqui" (`database/databasefix_casa_pahpaqui_2026-11-19.sql`): sin web; su Facebook confirma teléfono y dirección, pero no publica desde may 2020. Alberca, jardín, literas, pet friendly (cartel propio), correo, WhatsApp y ocho fotos reales; sin `content_verified`. Redirect `hostal-pahpaqui` → `casa-pahpaqui`.
- **Hotel Boutique Bello Atardecer** (`database/databasefix_bello_atardecer_2026-11-19.sql`): tiene web propia nueva (hotelbelloatardecer.com, WordPress; la de Wix sigue rota) y Facebook activo. Cuatro suites, A/A, estacionamiento, tours y paquetes, WhatsApp, etiqueta Romántico, nueve fotos de su web y `content_verified`.
- **Hotel Elohim**, antes "Elohim" (`database/databasefix_elohim_2026-11-19.sql`): sin web; su Facebook confirma dirección y el segundo teléfono de Turismo. Habitaciones dobles y cuádruples, alberca, terraza, correo y nueve fotos reales. Sin actividad desde 2022: sin `content_verified`. Redirect `elohim` → `hotel-elohim`.
- **Hotel El Mirador** (`database/databasefix_hotel_el_mirador_2026-11-19.sql`): sin web; su Facebook confirma teléfono y dirección. Alberca techada, kiosco, jardín, correo, WhatsApp y siete fotos reales (dos recortadas para quitar su logo). Sin actividad desde sep 2024: sin `content_verified`.
- **Hotel Jardín del Edén** (`database/databasefix_jardin_del_eden_2026-11-19.sql`): su dominio venció; su Facebook, activo en oct 2026, confirma teléfono y dirección. Hotel y restaurante con alberca y jacuzzi, tipos de habitación, correo, WhatsApp, nueve fotos reales y `content_verified`.
- **Hotel Neptuno** (`database/databasefix_hotel_neptuno_2026-11-19.sql`): sin web; su Facebook confirma dirección y teléfono. Jardín, alberca y pérgola para eventos, tres fotos reales (las demás son de fiestas). Sin actividad desde dic 2024: sin `content_verified`.
- **Hotel Bugambilias Rooms** (`database/databasefix_bugambilias_rooms_2026-11-19.sql`): su web es un portal no oficial; su Facebook, activo en 2026, confirma la dirección. Alberca, jardín, asadores, coffee station, estacionamiento cerrado, nueve fotos reales y `content_verified`.
- **Hotel Boutique Casa Grande** (`database/databasefix_casa_grande_2026-11-19.sql`): sin web; su Facebook, activo en 2026, confirma calle y teléfonos. Patio con arcos, correo, WhatsApp, seis fotos reales (las demás llevan logo) y `content_verified`.
- **Hotel Villas Tequisquiapan** (`database/databasefix_villas_tequisquiapan_2026-11-19.sql`): su dominio venció; su Facebook, activo en 2026, confirma dirección y teléfono. Villas de dos recámaras con cocina, alberca climatizada, pet friendly (cartel propio), correo, siete fotos reales y `content_verified`.
- **Hotel El Pedregal** (`database/databasefix_hotel_el_pedregal_2026-11-19.sql`): sin web (Google cerró su negocio.site); su Facebook confirma teléfono y dirección. Habitaciones para pareja o familia, cochera, WiFi, correo, seis fotos reales. Última publicación dic 2025: sin `content_verified`. Redirect `hotel-del-pedregal` → `hotel-el-pedregal`.
- **Hotel El Arrullo** (`database/databasefix_hotel_el_arrullo_2026-11-19.sql`): sin web; su Facebook, activo en 2026, confirma dirección y teléfono. Patio, terraza, cargador de autos eléctricos, Instagram, WhatsApp, cinco fotos reales y `content_verified`. Redirect `posada-el-arrullo` → `hotel-el-arrullo`.
- **Hotel Real de TX** (`database/databasefix_hotel_real_de_tx_2026-11-19.sql`): su web propia (con partes de texto de relleno) y su Facebook, activo en oct 2026, confirman dirección y teléfonos. Tipos de habitación, alberca con palapa, juegos, diez fotos de su web y `content_verified`.
- **Hospedaje Villa Campestre** (`database/databasefix_villa_campestre_2026-11-19.sql`): tiene web propia (hospedajevillacampestre.com) con todos los datos: nueve habitaciones y lofts, cocina compartida, estacionamiento, entrada con teclado. Correo, WhatsApp, Facebook, diez fotos de su web y `content_verified`. Redirect `hotel-villa-campestre` → `hospedaje-villa-campestre`.
- **Hotel Sol y Fiesta** (`database/databasefix_sol_y_fiesta_2026-11-19.sql`): su web nueva (solyfiestavillas.com, 2024) reemplaza a la de 2016; perfil de Facebook e Instagram activos. Alberca climatizada, restaurante, eventos, once fotos de su web (sin las de banco) y `content_verified`.
- **Rancho Los Venados** (`database/databasefix_rancho_los_venados_2026-11-19.sql`): once fotos de su web (cabañas de piedra, recámaras, salones, jardines) en lugar de la genérica.
- **Hotel Sauces** (`database/databasefix_hotel_sauces_2026-11-19.sql`): sin web; su Facebook, activo en 2026, confirma la dirección. Alberca, restaurante de barbacoa Xayú, WiFi, estacionamiento, siete fotos reales y `content_verified`. Redirect `los-sauces` → `hotel-sauces`.
- **Hotel Los Mezquites** (`database/databasefix_posada_mezquites_2026-11-19.sql`): sin web; su Facebook confirma dirección y teléfono, pero no publica desde 2023. Alberca, jardín, nueve fotos reales; sin `content_verified`. Redirect `posada-mezquites` → `hotel-los-mezquites`.
- **Posada San Francisco** (`database/databasefix_posada_san_francisco_2026-11-19.sql`): sin web; su Facebook confirma dirección y teléfono, pero no publica desde 2013. Doce habitaciones, portales, alberca, correo y nueve fotos reales; sin `content_verified`.
- **Quinta Cobos TX** (`database/databasefix_quinta_cobos_2026-11-19.sql`): casa de fin de semana que se renta completa; su Facebook confirma el teléfono. Cinco recámaras, alberca, chimenea, billar, WhatsApp y nueve fotos reales; subcategoría Cabañas (renta de casa completa); sin `content_verified` (poca actividad, sin dirección propia).
- **Suites Paraíso** (`database/databasefix_suites_paraiso_2026-11-19.sql`): su web es un portal no oficial; su Facebook, activo en 2026, confirma el teléfono. 21 suites, pozas privadas, dos albercas y jacuzzi, restaurante, bar, Instagram, WhatsApp, trece fotos reales y `content_verified`.
- **Villas Amalur** (`database/databasefix_villas_amalur_2026-11-19.sql`): sus dos dominios están caídos; su Facebook confirma dirección y teléfono, pero no publica desde 2020. Alberca, correo y cinco fotos reales; sin `content_verified`. Redirect `villas-amalu` → `villas-amalur`.
- **Posada del Virrey** (`database/databasefix_posada_del_virrey_2026-11-19.sql`): su web no responde; su Facebook, activo en nov 2026, confirma dirección y teléfono. Desayuno incluido, alberca, estacionamiento, WhatsApp, nueve fotos reales y `content_verified`.
- **Posada San Javier** (`database/databasefix_posada_san_javier_2026-11-19.sql`): su dominio venció; su Facebook confirma la dirección y da sus teléfonos (el 55 de la base no era suyo). Quince habitaciones, alberca, jardín, eventos, correo y nueve fotos reales. Sin publicar desde ago 2025: sin `content_verified`.
- **Chalets Media Luna** (`database/databasefix_chalets_media_luna_2026-11-19.sql`): su web no responde; su Facebook confirma dirección y teléfono. Ocho chalets con cocina, alberca, WiFi y nueve fotos reales (sin las de banco). Sin publicar desde jul 2024: sin `content_verified`.
- **Hotel La Baronesa** (`database/databasefix_hotel_la_baronesa_2026-11-19.sql`): su Facebook confirma la dirección pero no tiene publicaciones ni fotos; se agregan Facebook y correo y se queda con la foto genérica.
- **Repaso de hoteles con fotos propias** (`database/databasefix_hoteles_repaso_2026-11-19.sql`): redes y WhatsApp de St. George, La Plaza y Quinta Los Vela (sacados de sus webs); Poza Real pierde su web (ya no existe) y gana su Facebook, con descripción sin precios viejos; La Toscana queda verificada (Facebook activo en 2026).
- **Hotel La Baronesa** dado de baja (`database/databasefix_baja_hotel_la_baronesa_2026-11-19.sql`): sin nada propio en línea. Sigue en el registro de prospectos.
- **Artesanías La Línea** (`database/databasefix_artesanias_la_linea_2026-11-19.sql`): su Facebook (fotos con el letrero «Taller La Línea») muestra su cestería; sin dirección ni teléfono iguales, se reconoce por el nombre. Correo, nueve fotos reales; sin `content_verified` (última publicación may 2025).
- **Casa del Artesano** (`database/databasefix_casa_del_artesano_2026-11-19.sql`): su Facebook (sin publicar desde 2020) muestra lo que vende: lámparas, cestos, sombreros y muebles de mimbre. Correo y diez fotos reales; sin `content_verified`.
- **Querencia Media Luna** (`database/databasefix_querencia_media_luna_2026-11-19.sql`): su Facebook, activo en 2026, confirma dirección y teléfono. Taller de canastas de picnic con envíos, nueve fotos reales y `content_verified`. Redirect `querencia-media-luna` → `taller-artesanal-querencia-media-luna`.
- **Compras: bajas** (`database/databasefix_baja_compras_sin_presencia_2026-11-19.sql`): Artesanías Peques, Taller Artesanal Clarita, Taller Artesanal Margarita, Taller Nuevo Diseño y Tienda de Artesanías Otomíes no tienen nada en línea; se dan de baja y quedan en prospectos.
- **Mercados** (`database/databasefix_mercados_2026-11-19.sql`): Tequesquicalli, Telésforo Trejo y Guadalupano con fotos de Commons del propio mercado (acreditadas en `web/lib/photos.ts`) y, el Telésforo Trejo, de su página; el Parador Colosio gana su Facebook pero sigue con la genérica.
- **Parador Artesanal Luis Donaldo Colosio** dado de baja (`database/databasefix_baja_parador_colosio_2026-11-19.sql`): sin ninguna foto real; sigue en prospectos. La página de mercados ya no lo menciona (`web/lib/tipos.ts`).
- **Hecho en Babu** (`database/databasefix_hecho_en_babu_2026-11-19.sql`): tiene web propia (con restos de plantilla) y Facebook activo; arte en vidrio reciclado, cursos y "catas de vidrio", nueve fotos de su web y `content_verified`.
- **Turísticos sin foto propia dados de baja** (`database/databasefix_baja_turisticos_sin_foto_2026-11-19.sql`): Parque La Pila, Presa Centenario, Museo ¡México me encanta! y Centro Cultural Gloria Michaus Fernández, a petición del dueño del sitio. Se quitan de las listas `places` de las guías (los textos los siguen mencionando) y el redirect `la-pila`.
- **Eventos** (`database/databasefix_eventos_2026-11-19.sql`, seguimiento en `docs/datos/eventos-revision-2026-11.md`): nueve eventos cambian la foto genérica de la parroquia o la plaza por fotos del propio evento, del Facebook oficial del Municipio (organizador de casi todos) o de tequis.travel, en `/srv/tequis/uploads/eventos/`. Se dan de baja los ocho sin ninguna foto real: Fundación, Noches de Leyendas, Estrellas y Raíces, Posadas, Festival del Artesano, Espíritus de Primavera, Semana Santa y Vendimias. La guía de Navidad ya no enlaza a las posadas y la página de eventos ya no las nombra.
- **Rutas temáticas** (`database/databasefix_ruta_historica_2026-11-19.sql`): la Ruta Histórica tenía dos paradas. Altas del Templo de Santa María Magdalena y del Monumento al Centro Geográfico de México, con fotos de Commons del propio lugar; más fotos de Commons para la Plaza Miguel Hidalgo y la parroquia, y la descripción de la parroquia reescrita con fuentes (la de la carga inicial no tenía). Las paradas ya no van por rating (no es real): salen de la plaza y siguen por cercanía (`placesForRoute` en `web/lib/data.ts`). La Ruta Artesanal suma los talleres (Hecho en Babu) y los subtítulos solo nombran lo que hay (sin dulces ni naturaleza); el mismo cambio en `ViewsRoutesView.swift`.
- **Por qué Tequis** (`web/app/[lang]/por-que-tequis/page.tsx`): la foto de "Templos, barrios y capillas" (y de la guía gratis) decía Magdalena y es la parroquia de la Asunción (`PHOTOS.parroquiaAtrio`). Fotos nuevas de Commons para cestería, queso y la Peña de Bernal (la anterior casi no mostraba la Peña), también en las tarjetas de la portada. Sin el Parador Artesanal (dado de baja). Los datos ya no repiten la línea del tiempo (quedan altitud y población) y el nombre va sin cajas.
- **Guía práctica** (`web/app/[lang]/guia-practica/page.tsx`): franja verde con cuatro cifras (175 km, 3 h, 1,870 m, 18 °C) y accesos a cada sección; "Cómo llegar" en tarjetas con su cifra clave; gráfica "El año en Tequis" con lluvia y temperaturas de la normal 1971-2000 del SMN (Presa Centenario) y las fiestas de cada mes, en lugar de la lista de temporadas; preguntas en dos columnas y teléfonos grandes para tocar. Sin el Parador Artesanal (la terminal se ubica por la distancia a la parroquia).
- **Auditoría del sitio** (19 nov 2026; rastreo de las 517 páginas, datos del API, fotos, webs de negocios y enlaces externos). Corregido en el código y desplegado: `/lugares/eventos` y `/lugares/rutas` salían vacías, indexables y en el sitemap (ahora redirigen a `/eventos` y `/rutas`; `PLACE_CATEGORIES` en `web/lib/data.ts`); el título de sitios turísticos nombraba La Pila y la presa y el de compras, dulces típicos, que ya no están en el listado; las 58 páginas por tipo no tenían `og:image` (su `openGraph` propio borraba el del layout); la ficha agregaba ", Tequisquiapan, Qro." a los viñedos de Ezequiel Montes (`fullAddress`/`localityOf`); enlaces rotos en guías (pozareal.com.mx, El Atorón por https); y `GET /api/places` sin `limit` devolvía 100 de 174 lugares (la app iOS y el panel no mandan `limit`). Datos aplicados con `database/databasefix_auditoria_2026-11-19.sql`: teléfonos con "+52", la nota "Figura en el DENUE" en Xayu y La Puerta, y el Hotel San Carlos, que sigue abierto como Hecthorny San Carlos (Best Western) aunque su web vieja diga "cierre de operaciones". Revisión del inglés (256 páginas de `/en`, traducciones de lugares, eventos, guías, horarios y diccionario): lo único en español eran los títulos de las fotos en `/en/credits`, ahora en `PHOTO_TITLES_EN` de `web/lib/photos.ts` (una foto nueva sin título en inglés no compila).
- **Sin confirmar, fuera** (`database/databasefix_sin_confirmar_2026-11-19.sql`, a petición del dueño): se desactiva el evento Enamórate en Tequisquiapan (mostraba una fecha de 2027 que el municipio no ha anunciado; reactivarlo cuando la anuncie), se dan de baja Hotel Boutique M&F, Hotel Villa 12 y Casa Pahpaqui (no se pudo confirmar que sigan operando; siguen en prospectos) y se ponen en cero las calificaciones de la carga inicial, que no eran reseñas reales. Quedan 171 lugares y 8 eventos.
- **Revisión de Search Console y segunda ronda SEO** (20 nov 2026; detalle y números en `docs/web/plan-seo-2026-11.md`, sección 4). Parque La Pila reactivado con tres fotos suyas de Commons (`database/databasefix_reactiva_parque_la_pila_2026-11-20.sql`), de vuelta en las guías y con el redirect `la-pila`; la Presa Centenario y el Parador siguen de baja porque no existe ninguna foto suya con licencia libre. Páginas por necesidad nuevas: hoteles con alberca climatizada y con pozas privadas. Las páginas de hoteles llevan el número de lugares en el `<title>` (`metaTitle` en `web/lib/tipos.ts`) y conteos en la descripción (`has`). Cada ficha enlaza las páginas por tipo y por necesidad donde sale ("Más lugares así") y su tipo en las migas. Datos estructurados: `ItemList` y migas en las categorías, `FAQPage` en la guía práctica, `hasMap` y `petsAllowed` en las fichas.
- **Rendimiento con PageSpeed** (20 nov 2026; plan, registro y mediciones en `docs/web/plan-rendimiento-2026-11.md`). Clave de API de PageSpeed fuera del repo y `deploy/psi-report.mjs` (con `--runs 3` para comparar). El elemento más grande de la primera pantalla ya no espera a JavaScript: atributo `data-lcp` (texto de `PageIntro`, foto principal de ficha y evento) y foto principal con prioridad alta (`LcpImage`); el fundido de `<main>` ya no corre en la primera carga. Se encontró que React precargaba, con el prefetch de los links, la foto de portada de las páginas enlazadas (2.5 MB de más por página en escritorio): la foto principal pasó a un componente de cliente. Accesibilidad: `<h2>` oculto antes de las cuadrículas y `aria-label` del botón de idioma. Caché del logo a 30 días. Se probó y descartó `experimental.inlineCss` (el HTML crecía 41 kB).
- **Llegar a más gente: Bing, AVIF y títulos** (26 nov 2026; datos y plan en `docs/web/plan-seo-2026-11.md`, sección 6). El sitio no tenía ni una página en Bing (índice de ChatGPT, Copilot, DuckDuckGo y Yahoo): `deploy/indexnow.mjs` avisa a IndexNow de las 424 URLs del sitemap y `deploy/deploy.sh web` lo corre al final (llave en `web/public/`); el alta en Bing Webmaster Tools queda al dueño. Las fichas habían bajado a 81 en PageSpeed celular (foto principal de 150 kB): el optimizador sirve AVIF primero (`web/next.config.ts`), la mitad de peso, y tras desplegar se generó la AVIF de la foto principal de cada página. Títulos y H1 con lo que se busca: guía de la Peña de Bernal ("De Tequisquiapan a la Peña de Bernal: 40 minutos…", con `metaTitle` opcional en `lib/guides.ts`), mercados ("…: horarios y cómo llegar"), "Hoteles en Tequisquiapan" y "Dónde comer en Tequisquiapan". En la campaña de correos, a todo negocio que conteste se le ofrece un enlace a su ficha.
- **Booking aprobado: hoteles ligados y altas** (1 dic 2026; inventario y método en `docs/negocio/afiliados/booking-inventario.md`). Plantillas `AFFILIATE_BOOKING` y `AFFILIATE_SUNTRANSFERS` en el panel (CJ): Booking pasa a ser el botón principal de reserva en las fichas que lo tienen. Revisión de las 68 fichas de Booking del pueblo: las 30 ligadas siguen vivas. Con `database/databaseseed_hospedaje_booking_2026-12-01.sql`: Hotel Villa Florencia renombrado a Gran Hotel Firenze (redirect), Villa 12 y Casa Pahpaqui reactivados (redirect `hostal-pahpaqui`), altas de Maridelfi, Gran Misiones, La Herencia, Casa Martha y El Patio, con Booking, Expedia y Hoteles.com. Fotos reales de su web o Facebook oficial para Maridelfi, El Patio, Casa Martha y La Herencia (`databasefix_fotos_altas_booking_2026-12-01.sql`); Gran Misiones, sin nada propio en línea, se dio de baja (`databasefix_baja_gran_misiones_2026-12-01.sql`). 37 de 64 alojamientos con Booking.
- **Crecimiento: Bing, compartir, este fin de semana y analítica** (2 dic 2026; plan y estado en `docs/web/plan-crecimiento-2026-12.md`). Bing tenía el sitio dado de alta pero sin sitemap, y no rastreaba desde el 31 oct 2025 (falló por DNS cuando el dominio aún no era nuestro): se envió el sitemap y 100 URLs. Nuevas páginas `/este-fin-de-semana` y `/quienes-somos`. Botones de compartir (menú del celular y WhatsApp), "Agregar a mi calendario" (`.ics` y Google), "Mi viaje" compartible por enlace e imprimible, "Cerca de ti, abierto ahora" en `/mapa`, pronóstico de MET Norway, `max-image-preview:large`, imágenes en el sitemap y `alt` en las fotos de tarjetas. Analítica propia sin cookies con Umami en el VPS (`docs/web/analitica.md`). Santa Cruz y Asunción movidas a 2027.
- **Clics del bot filtrados y alberca** (8 dic 2026; números en `docs/web/plan-seo-2026-11.md` §10). `/go/` ya distingue a las personas del rastreador que inflaba los clics: la web marca cada enlace con JavaScript al tocarlo (`GO_STAMP`), y sin marca el clic se guarda como `suspect`, no cuenta en el panel y sale sin afiliado (`database/databasemigration_clics_sospechosos_2026-12-08.sql`). Historial corregido con el log de Caddy: de 397 clics, 29 eran reales. Páginas de alberca con resumen arriba y preguntas por climatizada, techada, centro, cabañas, mascotas y familias, contadas del listado. La guía de Navidad enlaza los hoteles con alberca climatizada. Indexación pedida en Search Console para 5 URLs. Borrador del correo a medios en `docs/web/prensa-navidad-2026-12.md`.
- **Programa de la Villa Navideña 2026** (13 dic 2026; fuente: el programa oficial que Tequisquiapan.travel publicó en Facebook el 12 dic, cotejado con Amanecer y AlertaQro del mismo día). La guía de Navidad (es/en) deja de contar "cómo fue en 2025" y trae el programa de 2026 por semana: 14 al 20 dic, 21 al 27 dic, Año Nuevo y 2 al 6 ene; el título apunta a "villa navideña tequisquiapan 2026 programa". Se corrigió la pista de hielo: está en el Parque La Pila y de lunes a jueves cierra a las 21:00 (decía 22:00, como el carrusel). Ya no se da un horario único de la Villa: el cartel general dice 12:00 a 21:00, pero el programa trae el pabellón de emprendedores hasta las 22:00 y el carrusel hasta las 23:00. También se actualizaron las guías de noche y en familia, y los eventos Villa Navideña y Año Nuevo en la Plaza (`database/databasefix_villa_navidena_programa_2026-12-13.sql` y `data-en.ts`). Las actividades del programa (Alicia sobre hielo, Museo del Nacimiento, exposiciones) no se dieron de alta como eventos sueltos: no tienen fotos reales, solo carteles. Publicación 08 en redes con la agenda de la semana.
- **Ficha de la Villa Navideña con horarios y programa** (13 dic 2026, después de ver en Search Console que "villa navideña tequisquiapan" entra por la ficha del evento; números en `docs/web/plan-seo-2026-11.md` §11). Las fichas de evento ya muestran galería (`components/Gallery.tsx`, la misma de los lugares). Los eventos con programa (`web/lib/programas.ts`, por id: Villa Navideña y Año Nuevo en la Plaza) muestran horarios por atracción y el programa día por día desde hoy (`components/EventProgram.tsx`), con título y descripción propios y cada actividad como `subEvent` en el JSON-LD. La guía de Navidad cambió su título a "qué hacer" para no competir con la ficha, y su portada y dos secciones usan fotos reales de la Villa del Facebook del Municipio (`PHOTOS.villaCarrusel`, `villaArbol` y `villaAtardecer`, con la licencia nueva `'Facebook del Municipio'`, que sale en `/creditos`). Fotos de la Villa reordenadas: la de los puestos (una pareja en primer plano) al final (`database/databasefix_villa_navidena_fotos_2026-12-13.sql`).
- **La Villa Navideña en grande, con fotos y video de 2026** (14 dic 2026). Fotos reales del encendido (cuadros de los reels públicos del Municipio) como principales de la ficha y en la guía de Navidad (`database/databasefix_villa_navidena_fotos_2026-12-14.sql`, `PHOTOS.villa2026*`). La ficha tiene la sección "En fotos y video" (`components/EventVideos.tsx`): los reels se ven con el reproductor oficial de Facebook, que carga solo al darle play (lo dice el aviso de privacidad), y van como `VideoObject` en el JSON-LD. La portada, mientras dure un evento con programa, abre con la foto de la Villa y el botón "Villa Navideña: qué hay hoy", y debajo lleva `components/home/EventNow.tsx` con lo de hoy y mañana; al terminar el evento vuelve sola a la de siempre.
- **Datos estructurados de eventos corregidos** (16 dic 2026, por un aviso de Search Console). Las actividades del programa ya no llevan `superEvent` en el JSON-LD, que Google contaba como un evento incompleto, y ahora traen descripción y precio (gratis). Detalle en `docs/web/plan-seo-2026-11.md` §11.
- **Revisión del 19 dic 2026** (`docs/web/revision-2026-12-19.md`). El crecimiento de la semana es solo Navidad; las páginas de transporte desaparecieron de los resultados de Google sin error nuestro a la vista; la ficha de la Villa trae la mayoría de las visitas y casi nadie pasa al hospedaje. Ese día se subió el hospedaje y se agregó dónde comer y qué hacer en la ficha de la Villa, la ficha de la Feria ahora habla de 2027 y todo el sitemap lleva `lastmod`.
- **Revisión de velocidad, Google y analítica; traslados de regreso** (17 dic 2026; números en `docs/web/revision-2026-12-17.md`). PageSpeed 98–100 en celular y CrUX en verde; Google ×5 en 28 días; casi la mitad de Umami eran bots de Singapur y Beijing (segmento "Sin bots" creado); ChatGPT ya manda gente y las redes nada. `/traslados` y `/en/transfers` ahora atacan el regreso a la CDMX y las vans (precios por vehículo); títulos de mercados y bares; UTM automática en `meta-post.mjs`. 19 fichas en `noindex` todavía salen en Google: el dueño decidió indexar las que tienen cuenta oficial y fotos propias (33 fichas entraron al sitemap).
- **Fichas sin confirmar, revisadas a fondo** (17 dic 2026; `docs/datos/sin-confirmar-revision-2026-12.md`, `database/databasefix_sin_confirmar_revision_2026-12-17.sql`). Las 45 activas con `content_verified = false`, una por una, con la fecha real de cada publicación (dato interno de Facebook y código de Instagram; el texto de Facebook la revuelve). 12 confirmadas, webs y cuentas nuevas agregadas, teléfono de Rincón Austriaco corregido. El dueño dio de baja Asadero Ajúa, Taberna Alemana, Alux y Casa Frida (cerrados) y confirmó La Herencia como Residencia La Herencia (nuevo teléfono y redirección del slug viejo). Quedan 146 confirmados y 28 sin confirmar.
- Registro de prospectos sin web o con poca presencia en línea: `docs/negocio/prospectos-presencia-digital.md`.
- Webs que ese día no respondieron: El Atorón, hotelplazatequis.com (Hotel La Plaza, La Cantina, La Valentina y Las Brasas), hotelstgeorge.mx y pozareal.com.mx (el dominio ya no existe). Quedaron en pendientes.

---

## Pendientes

| Pendiente | Quién |
|---|---|
| quesosvai.com (Finca VAI) muestra una página de estacionamiento desde el 14 nov 2026: si vuelve, reponer el `website` en la ficha | Datos |
| Birria Los Compadres: confirmar si el local de Fernando de Tapia esquina 2 de Abril (post del 7 nov 2026) es una segunda sucursal o un cambio de domicilio | Datos |
| Revisar las webs que no respondieron el 16 nov 2026: ~~El Atorón~~ (responde por http, 18 nov), hotelplazatequis.com (4 lugares), hotelstgeorge.mx y pozareal.com.mx (el dominio ya no existe). Si siguen caídas, quitar el `website` o la ficha | Datos |
| Búsqueda de marcas antes de registrar el logo en el IMPI | Tú |
| **Renovar el dominio** antes del 2 nov 2027 (conviene activar la renovación automática en Hostinger) | Tú |
| Copiar los respaldos fuera del VPS: hoy están en el mismo disco | Tú / proveedor |
| Cambiar la contraseña de root y del correo, que son la misma, e instalar una llave SSH | Tú |
| Pin exacto de Vuela en Globo, Parque Acuático El Oasis y Termas del Rey: OSM no los tiene, así que son aproximados | Datos |
| Cambiar la contraseña de fábrica de Umami por túnel SSH y avisar para abrir el tablero (`docs/web/analitica.md`) | Tú |
| ~~Dar de alta tequismagico.com en Bing Webmaster Tools~~ Hecho; el 2 dic 2026 se envió el sitemap (faltaba) y 100 URLs, y el 6 dic otras 100 (portada ya indexada, 2 páginas en `site:`). Seguir enviando 100 al día hasta las 444 del sitemap ([`plan-crecimiento-2026-12.md`](plan-crecimiento-2026-12.md) §2) | Código |
| Pedir en Search Console la indexación de `/lugares/hospedaje/con-alberca-climatizada` | Tú |
| Agregar la base `umami` al respaldo diario (`/usr/local/bin/tequis-backup`), si las estadísticas importan | Código |
| Dar de alta las fiestas de 2027 en cuanto se anuncien (calendario de revisión en `docs/datos/investigacion-eventos-2027.md`) | Datos |
| Hora de "Año Nuevo en la Plaza": `events.start_date` no tiene zona horaria y el API la manda como UTC; arreglar en el API y la app, no en los datos (la web toma solo la fecha) | Código |
| Desfile Navideño del Festival Alegría (18 dic 2026, 19:00): falta una foto real del desfile para darlo de alta | Datos |
| Borrar los restos del scaffold y de Vercel en la raíz (ver `CLAUDE.md`) | Código |
| Verificar direcciones, horarios, teléfonos y coordenadas de los 28 lugares sin confirmar. Varios pines del centro están amontonados porque tienen coordenadas aproximadas | Llamar o visitar |
| Pedir permiso escrito para las 25 fotos de K'puchinos, Viñedos Azteca, Sala Vivé, Vuela en Globo, Cava Bocanegra, Finca VAI y De Cote, que la web ya publica | Tú |
| Revisión legal del aviso de privacidad y los términos | Abogado |
| Probar la app en un iPhone o simulador con iOS 18 antes de publicarla, incluida la ficha de un lugar: en esa versión solo se comprobó compilando | Tú / Código |
| Rehacer `web-admin/.env.local` para correr el panel en local: sigue apuntando a Neon (ver [`../panel/panel-admin.md`](../panel/panel-admin.md)) | Tú |
| Link real del App Store en `/app` cuando se publique la app | Código |
| Fotos reales para los lugares: hoy 17 restaurantes comparten la misma foto genérica | Tú / negocios |
| Dar de alta otros lugares reales de la investigación, si se confirman (Balneario La Vega, Quesos Quiroz, Granja Lavyn; lista en `docs/datos/investigacion-guias-2026-11.md`) | Tú en el panel |
| Traducir en `web/lib/i18n/data-en.ts` cada lugar o evento nuevo (si no, sale en español en `/en`) | Código |
| Dar de alta actividades y patrimonio (~17 confirmados; el Centro Geográfico y el Templo de la Magdalena ya están: Granja Lavyn, Museo ¡México me encanta!, temazcal, minas de ópalo, cabalgatas…) con `docs/datos/investigacion-actividades-patrimonio-2026-11.md`. Las guías ya los nombran: 14 nombres de guías no salen como ficha hasta que existan | Código |
| Eventos de `docs/datos/investigacion-agenda-2026-11.md`: Desfile Navideño (18 dic) y la hora del Año Nuevo en la Plaza (está guardada en UTC). Un evento nuevo solo con fotos reales del evento | Código |
| Pedir permiso escrito para las fotos de webs de negocios: ahora son 43 lugares con foto propia | Tú |

