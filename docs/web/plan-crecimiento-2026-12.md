# Plan de crecimiento: más gente y más regreso (dic 2026)

Qué más se puede hacer **gratis** para que llegue más gente a tequismagico.com (Google, Bing, asistentes de IA, redes) y para que regrese y lo comparta. Sale de:
- los datos de Search Console y de Bing Webmaster Tools del 2 dic 2026;
- un inventario de lo que el sitio ya tiene;
- lo que cambió en buscadores en 2026.

No repite lo que ya está hecho ni lo que ya está en [`plan-seo-2026-11.md`](plan-seo-2026-11.md).

## 1. Lo que dicen los datos

- **Google crece:** la semana del 24 al 30 nov tuvo 5,562 apariciones y 76 clics, contra 3,957 y 42 la anterior. Sube cada fin de semana y baja entre semana ([plan SEO §7](plan-seo-2026-11.md)).
- **El fin de semana manda.** Lo que más se busca el sábado y el domingo es de gente que ya está en el pueblo: restaurantes, "abierto ahora", el templo, la Villa Navideña.
- **Los eventos son lo que mejor convierte** (Villa Navideña: 3.5 % de clics; la guía de Navidad: 11 %). Pero el calendario tiene 8 eventos y **todos son de 2026**: del 7 de enero de 2027 en adelante, `/eventos` se queda sin nada próximo.
- **Bing estaba en cero** (detalle en §2).
- **En la posición 6–10 casi nadie hace clic** (0.7 %): el título y la foto que muestra Google importan tanto como la posición.

## 2. Bing (revisado y corregido el 2 dic 2026)

**Qué pasaba:**
- El sitio sí estaba dado de alta en Bing Webmaster Tools (verificado), pero **sin sitemap**.
- IndexNow sí funcionaba: 6,100 avisos desde el 25 nov (cada despliegue manda todo el sitemap otra vez).
- Aun así, Bing nunca volvió a rastrear. Su único intento fue el **31 oct 2025**, cuando el dominio todavía no era nuestro: falló por DNS y desde entonces la portada estaba como "Descubierta pero no rastreada".
- Resultado: 0 páginas en Bing, y por lo tanto 0 en Copilot, DuckDuckGo, Yahoo y en la búsqueda de ChatGPT, que usa el índice de Bing.

**Qué se hizo:**
- Se envió `https://tequismagico.com/sitemap.xml` (quedó "Processing").
- La prueba en vivo de la portada dio "URL can be indexed by Bing", y se pidió su indexación.
- Se enviaron **100 URLs** por URL Submission, el máximo diario: las páginas principales y las 80 con más apariciones en Google (se saca de Search Console con dimensión `page`, ordenado por apariciones).

**Lo que sigue:**
- En 2–3 días, revisar Sitemaps (URLs descubiertas) y la inspección de la portada.
- Mandar otras 100 URLs al día siguiente (la cuota se renueva cada día) hasta cubrir las fichas indexables.
- Cuando haya páginas indexadas, revisar el reporte **AI Performance** de Bing (beta desde feb 2026): dice cuántas veces nos cita Copilot y con qué búsquedas. Es el único reporte gratis de citas en IA que existe.
- Bing marcó en la portada **45 imágenes con `alt` vacío**. Ver B4.

**Revisión del 6 dic 2026:**
- **La portada ya está indexada** ("Indexed successfully", inspección en vivo). `site:tequismagico.com` en Bing da **2 resultados** (`/lugares/gastronomia/restaurantes` y `/lugar/las-brasas`); antes, 0.
- Sitemap procesado el 2 dic sin errores: 440 URLs descubiertas (880 contando el `sitemap.xml` conocido dos veces). Site Explorer sigue con datos viejos (última visita de julio 2026): no sirve todavía para medir.
- bingbot sigue rastreando poco (Caddy): 40 peticiones el 2 dic y 4–6 al día del 3 al 6. Bing va lento, pero avanza.
- Se enviaron **otras 100 URLs** (las del sitemap con más apariciones en Google que faltaban: traslados en inglés, restaurantes, spas, cabañas, fichas de hoteles y restaurantes…). Van 200 de 444.
- La inspección de la portada bajó de 45 a **15 imágenes sin `alt`**: las de la sección de actividades (solo la visible lo llevaba), las fotos que siguen al cursor en "BigWords" y las tres capturas de la app. Ya lo llevan todas (`Activities.tsx`, `BigWords.tsx`, `AppInvite.tsx`); solo quedan los cuatro logos, que van con `alt=""` porque el enlace ya lleva el nombre.
- Siguiente: otras 100 URLs (quedan 244, sobre todo fichas en inglés) y revisar el 9 dic `site:` y AI Performance.

## 3. Propuestas, en orden de impacto

Esfuerzo: S = horas, M = un día, L = varios días. "Código" lo hace Claude; "Dueño", el dueño.

### A. Que llegue más gente

| # | Qué | Por qué | Esfuerzo | Quién |
|---|---|---|---|---|
| A1 | **Eventos 2027 con fuente**: Reyes (6 ene), Candelaria (2 feb), Carnaval, Semana Santa, **Feria Nacional del Queso y el Vino** (fin de mayo–junio, la fiesta más grande del año en Tequis), vendimias, fiestas de agosto, Tejedores de Luz. Solo con fecha anunciada y foto real | Es lo que mejor convierte y en enero el calendario queda vacío. Google premia publicar con tiempo: la página de la Feria debe existir en marzo, no en mayo | M (investigar) | Código + Datos |
| A2 | **Página "Este fin de semana en Tequis"** (`/este-fin-de-semana`): se arma sola con los eventos de las fechas, lo que abre sábado y domingo, el clima del fin de semana (MET Norway, gratis también para uso comercial) y una guía | Responde a la búsqueda de cada viernes. Además da algo nuevo que compartir cada semana en redes y WhatsApp (C1) | M | Código |
| A3 | **`max-image-preview:large`** en los metadatos del layout | Sin esa etiqueta Google solo puede mostrar miniaturas chicas en Discover y en los resultados con foto. Es una línea; la regla de Discover pide fotos grandes | S | Código |
| A4 | **Respuesta primero** en guías y páginas de servicio: 2–3 renglones arriba que contesten la pregunta ("De Tequis a Bernal: 40 min, 35 km, por la 120…"), con dato y fuente | Así es como citan AI Overviews, AI Mode, Copilot y ChatGPT. Google dice que para sus funciones de IA no hace falta nada especial, solo buen SEO (mayo 2026) | M | Código |
| A5 | **"Quiénes somos"** con una persona real: quién hace la guía, desde dónde, cómo se verifica cada lugar (el método de fuentes que ya seguimos), y fecha de "revisado" en las fichas confirmadas (`dateModified`) | Hoy el autor es "la organización", sin nombre ni página. Las citas de IA y Google (E-E-A-T) favorecen autores identificables. Nuestro método de verificación es un diferenciador real | S–M | **Dueño decide** cuánto mostrar de sí; Código |
| A6 | **Enlaces de fuera** (lo que más mueve las búsquedas generales, como "tequisquiapan" o "hoteles en tequisquiapan"): ya se ofrece en la campaña el enlace "Encuéntranos en Tequis Mágico". Falta: (1) mandar la guía de Navidad y la de "Tequis gratis" a medios de Querétaro (AM Querétaro, Diario de Querétaro, Código Qro) como recurso; (2) pedir enlace a la oficina de turismo municipal y a tequis.travel; (3) enlazar desde hospedajevillacampestre.com y el portafolio | El dominio tiene un mes. Sin enlaces, las búsquedas grandes siguen en la posición 20–60 | M | Dueño manda; Claude redacta |
| A7 | **Search Console: propiedades de plataforma** (Instagram y Facebook, julio 2026) | Muestra cómo salen las publicaciones de @tequismagicomx en Google y en Discover. Gratis, 5 minutos | S | Dueño (con su cuenta de Google) |
| A8 | **Imágenes en el sitemap** (`<image:image>` de la foto principal de fichas y guías) | Google Imágenes es una entrada fuerte en turismo ("tequisquiapan fotos", "peña de bernal"). Va junto con B4 | S | Código |
| A9 | **Pinterest** (cuenta de empresa gratis), con pines de las guías y las rutas temáticas | En viajes, Pinterest sirve como buscador y manda tráfico por meses. Solo con fotos propias o de Commons con crédito (las de negocios necesitan permiso escrito) | M, luego 1 h/semana | Dueño, con ayuda |

### B. Que la gente haga más dentro del sitio y regrese

| # | Qué | Por qué | Esfuerzo | Quién |
|---|---|---|---|---|
| B1 | **Analítica propia sin cookies: Umami en el VPS** (gratis y de código abierto; no necesita aviso de cookies, pero se menciona en privacidad) | Hoy solo vemos lo que llega de Google y los clics de `/go/`. Sin esto no se puede medir nada de lo demás: de dónde llega la gente (redes, WhatsApp, Bing, ChatGPT), cuánto lee, qué busca en el buscador del sitio | M | **Dueño decide** (pendiente desde el 26 nov); Código |
| B2 | **Compartir**: botón con el menú nativo del celular (Web Share API) y "Mandar por WhatsApp" en fichas, guías y eventos | En México el viaje se arma en el grupo de WhatsApp. Cada vez que alguien comparte, llega gente nueva. Hoy no hay ningún botón | S | Código |
| B3 | **"Mi viaje" compartible**: un enlace con los lugares guardados (`/mi-viaje?l=…`) para mandarlo al grupo, más versión para imprimir | Convierte una lista privada en algo que se comparte y trae visitas. Sin cuentas ni datos personales | M | Código |
| B4 | **`alt` descriptivo en las fotos de contenido** (tarjetas, collage, portadas de guía). El logo y las decorativas se quedan con `alt=""` | Bing lo marcó (45 en la portada). Ayuda en Google Imágenes y en accesibilidad | S | Código |
| B5 | **"Agregar a mi calendario"** en eventos (archivo `.ics` y enlace a Google Calendar) | Quien lo agrega, se acuerda y va. Es lo que se espera en una página de evento | S | Código |
| B6 | **"Cerca de mí, abierto ahora"** en `/mapa` y en gastronomía (ubicación del navegador, solo si la persona la da) | Es lo que busca el fin de semana la gente que ya está en el pueblo. `OpenNow` ya existe | M | Código |
| B7 | **Clima de hoy y "qué hacer si llueve"** (MET Norway; Open-Meteo es gratis solo para uso no comercial) en la guía práctica y en la de clima | "Clima" ya está en la posición 4.8 con 87 apariciones a la semana. Un dato vivo hace que la gente vuelva a consultarlo | S | Código |
| B8 | **Banner de la app** (`apple-itunes-app`) en cuanto esté en el App Store | Lleva a la app a quien ya entró al sitio desde un iPhone | S | Código, al publicarse |

### C. Canales propios (para no depender solo de Google)

| # | Qué | Por qué | Esfuerzo | Quién |
|---|---|---|---|---|
| C1 | **Canal de WhatsApp "Tequis Mágico"**: un mensaje cada jueves con el enlace a "Este fin de semana" (A2), y avisos de eventos | Es el canal con más alcance en México y es gratis. No pide datos ni formularios. El enlace al canal va en el pie del sitio y en Instagram | S, luego 15 min/semana | Dueño (desde su WhatsApp) |
| C2 | **Correo mensual** (lo mejor del mes, eventos que vienen), con listmonk en el VPS (gratis) o el plan gratuito de un servicio | Es una lista propia, de la que nadie nos puede sacar. Va después de C1: más trabajo y menos alcance. Necesita doble confirmación y una sección en el aviso de privacidad | M | Código + Dueño |
| C3 | **Reels cortos** con lo de cada temporada (Villa Navideña, globo al amanecer, Feria) en el Instagram que ya existe, con el enlace al sitio en la bio | Hoy la cuenta está, pero no hay plan de contenido. Search Console (A7) ya mide cómo salen en Google | Continuo | Dueño |

## 4. Lo que no conviene hacer (y por qué)

- **`llms.txt`:** Google dice que no lo usa (mayo 2026) y ningún buscador grande lo exige. No perjudica, pero tampoco ayuda. Se descarta mientras no haya evidencia.
- **Cuadro de búsqueda en Google (`SearchAction`):** Google lo quitó de los resultados en 2024.
- **Botón "fuente preferida" de Google (ago 2026):** sirve para noticias (Top Stories); una guía de turismo casi no sale ahí. Revisarlo si algún día publicamos notas.
- **Perfil de búsqueda de Google ("Search profiles"):** todavía no existe en México (EE. UU., India y Canadá).
- **Perfil de Google Maps para Tequis Mágico:** Google solo lo permite a negocios que atienden en persona en un domicilio o zona; una guía en línea no califica, y forzarlo puede suspender la cuenta.
- **Microsoft Clarity o Google Analytics:** usan cookies, piden banner y mandan datos de los visitantes a terceros. Umami (B1) da lo que necesitamos sin eso.
- **Textos hechos en serie con IA, reseñas inventadas o enlaces comprados:** la actualización de Discover de feb 2026 castiga el contenido que solo resume lo que ya existe, y la regla del sitio es publicar solo con fuente.
- **Notificaciones push:** en iPhone solo funcionan si la persona instala el sitio como app. Es mucho trabajo para pocos suscriptores; el canal de WhatsApp llega a más gente.

## 5. Orden recomendado

1. **Esta semana (Código, sin decisiones pendientes):** A3, B4 + A8, B2, B5. Son cambios chicos que se despliegan juntos.
2. **Antes del 20 dic:** A2 (este fin de semana) + C1 (canal de WhatsApp) para la temporada alta de Navidad; B1 si el dueño dice que sí.
3. **Antes del 6 ene:** A1, al menos Reyes, Candelaria y la fecha de la Feria 2027 en cuanto se anuncie.
4. **Enero:** A4, A5, B3, B6, B7, A6 (enlaces de medios).
5. **Medir** con `node deploy/gsc-report.mjs` (semana contra semana), Bing Webmaster Tools (páginas indexadas y AI Performance) y, si se instala, Umami.

## Fuentes

- Google, "AI features and your website" (guía de mayo 2026, según la cobertura de buscadores): optimizar para AI Overviews y AI Mode es SEO normal; no hace falta un esquema especial ni `llms.txt`.
- Bing: [AI Performance en Webmaster Tools](https://blogs.bing.com/webmaster/February-2026/Introducing-AI-Performance-in-Bing-Webmaster-Tools-Public-Preview) (feb 2026) y [nuevas vistas de junio 2026](https://blogs.bing.com/search/June-2026/New-AI-Visibility-Insights-in-Bing-Webmaster-Tools-Intents-Topics-Citation-Share-Compare).
- Google: [propiedades de plataforma en Search Console](https://developers.google.com/search/blog/2026/07/platform-properties-social-video-guide) (jul 2026); [actualización de Discover](https://developers.google.com/search/blog/2026/02/discover-core-update) (feb 2026); [fuentes preferidas](https://developers.google.com/search/docs/appearance/preferred-sources).
- Search profiles: [Search Engine Roundtable](https://seroundtable.com/google-search-profiles-india-canada-brazil-42245.html) (India y Canadá; México no).

## Avance (2 dic 2026, desplegado el mismo día)

El dueño dijo "haz todo". Para "Quiénes somos" pidió usar lo mismo que se mandó a Booking y a las otras redes, sin nombre de persona. El canal de WhatsApp queda para después.

| # | Estado | Dónde |
|---|---|---|
| A1 Eventos 2027 | **En parte.** Investigación en [`../datos/investigacion-eventos-2027.md`](../datos/investigacion-eventos-2027.md) (revisión del 2 dic): al 2 dic **ninguna fiesta de Tequis tiene fecha 2027 anunciada**. Se movieron a 2027 las dos de fecha fija que ya tenían foto: Santa Cruz (3 may) y Asunción (15 ago) (`database/databasefix_eventos_2027_2026-12-02.sql`). Falta: dar de alta la Feria, Enamórate, Papalotes, etc. en cuanto se anuncien (calendario de revisión en ese documento) | Panel / SQL |
| A2 Este fin de semana | ✅ `/este-fin-de-semana` (`/en/this-weekend`): eventos de viernes a domingo, pronóstico, lugares confirmados que abren sábado o domingo, guías y hospedaje. Se regenera cada hora. En el pie, en el sitemap e IndexNow | `web/app/[lang]/este-fin-de-semana/page.tsx` |
| A3 Fotos grandes | ✅ `robots: max-image-preview:large, max-snippet:-1` en el layout | `web/app/[lang]/layout.tsx` |
| A4 Respuesta primero | ✅ Revisado: los primeros párrafos de las 14 guías ya contestan con datos y fuentes. No se reescribieron | — |
| A5 Quiénes somos | ✅ `/quienes-somos` (`/en/about`): qué es, cómo confirmamos (método real: dos fuentes para entrar, fuente externa para "confirmado"), de qué vive el sitio, contacto. Cifras del API. `AboutPage` en JSON-LD. Las fichas dicen "Ficha actualizada en <mes>" con un enlace al método | `web/app/[lang]/quienes-somos/page.tsx` |
| A8 Imágenes en el sitemap | ✅ 1,020 `<image:image>` (foto de guías, hasta 5 por ficha y evento; Commons por nuestra copia, `canonicalImage`) | `web/app/sitemap.ts`, `web/lib/images.ts` |
| B1 Umami | ✅ Instalado y contando. **Falta que el dueño cambie la contraseña de fábrica** para abrir el tablero | [`analitica.md`](analitica.md) |
| B2 Compartir | ✅ Menú del celular (o copiar enlace en escritorio) y "Mandar por WhatsApp" en fichas, guías, eventos y "Este fin de semana" | `web/components/ShareButtons.tsx` |
| B3 Mi viaje compartible | ✅ Enlace `/mi-viaje?v=p.1a2b3c4d,…` (prefijos de 8 caracteres del id), aviso "Te compartieron este viaje" con "Guardar en mi viaje", e Imprimir (CSS de impresión sin menú, pie ni mapa) | `web/components/TripPlanner.tsx`, `web/app/globals.css` |
| B4 `alt` | ✅ Tarjetas, renglones, rutas, mega menú y portada con el nombre del lugar. Se quedan con `alt=""` solo el logo; desde el 6 dic también llevan `alt` las capturas de la app, todas las fotos de actividades y las que siguen al cursor | Varios |
| B5 Calendario | ✅ "Agregar a mi calendario": `.ics` en `/evento/<slug>/calendario` (sin extensión: `proxy.ts` no reescribe rutas con extensión) y Google Calendar | `web/components/AddToCalendar.tsx`, `web/app/[lang]/evento/[slug]/calendario/route.ts` |
| B6 Cerca de ti, abierto ahora | ✅ En `/mapa`: los 12 más cercanos a la plaza o a la ubicación de la persona (solo en su navegador), filtro de tipo y "abierto ahora" | `web/components/NearbyNow.tsx` |
| B7 Clima | ✅ Pronóstico de MET Norway (caché de 1 h, crédito CC BY 4.0) en la guía de clima, la guía práctica y "Este fin de semana" | `web/lib/weather.ts`, `web/components/Weather.tsx` |
| Bing | ✅ Sitemap y 100 URLs enviados (§2). ✅ 6 dic: portada indexada, 2 páginas en `site:`, otras 100 URLs (200 de 444). ⬜ Seguir con 100 al día | Bing Webmaster Tools |
| A6, A7, A9, C1–C3 | ⬜ Dependen del dueño (medios, Search Console de redes, Pinterest, WhatsApp, Reels) | — |

## 6. Revisión del 4 dic 2026: qué sigue para llegar a más gente

El dueño pidió llegar a más gente y "ser los número 1 en todos los buscadores". Sale de la revisión general del 4 dic ([plan SEO §9](plan-seo-2026-11.md)). Casi todo lo que se puede hacer dentro del sitio ya está hecho (§5). Lo que frena el crecimiento ahora está **fuera** del sitio.

**Meta realista:**
- **Número 1 en cientos de búsquedas concretas:** eventos, "hoteles con alberca", "pet friendly", "balnearios", "cómo llegar". Ya estamos en la posición 3–12 en muchas.
- **Primera página en las grandes** ("que hacer en tequisquiapan", hoy 27; "hoteles en tequisquiapan", 14–25; "tequisquiapan", 21–61): pide autoridad, es decir enlaces de otros sitios. Tarda de 6 a 12 meses.
- **Ser los primeros en "tequisquiapan" a secas** es difícil: compiten Wikipedia, el municipio, TripAdvisor y México Desconocido.

| # | Palanca | Por qué (dato del 4 dic) | Quién |
|---|---|---|---|
| G1 | **Enlaces de otros sitios** (A6): sello "Encuéntranos en Tequis Mágico" para los 133 negocios confirmados, medios de Querétaro con la guía de Navidad antes del 13 dic, municipio y tequis.travel, blogs de viaje | Sin enlaces, escritorio se queda en posición 20.8 y las búsquedas grandes en 20–60 | Dueño manda; Claude redacta y hace el sello |
| G2 | **Que hagan clic los que ya nos ven:** títulos y descripciones de las páginas en posición 5–10 con 0 clics (mercados 180 apariciones, compras, jacuzzi, románticos, fichas de restaurantes): horario, "abierto hoy", precio, número de opciones | 15,580 apariciones y 1.1 % de CTR. Pasar al 3 % triplica las visitas sin subir de posición | Código |
| G3 | **Que Google vuelva a pasar:** solicitar indexación (S4) y más enlaces internos a las páginas de hospedaje que no rastrea desde el 11 nov | "Con alberca" tiene 601 apariciones y está en la posición 11.6, justo antes de la primera página | Dueño (S4) + Código |
| G4 | **Calendario lleno y publicado antes:** Reyes, Candelaria, Feria del Queso y el Vino 2027 (la página tiene que existir en marzo), Festival del Globo 2027 (ya en la posición 7 con 61 búsquedas) | Los eventos son lo que mejor convierte, y después del 6 ene el calendario queda vacío | Datos + Código |
| G5 | **Bing y ChatGPT:** mandar 100 URLs al día a Bing (o automatizarlo con una llave del API de Bing Webmaster) | bingbot hizo 46 peticiones en 3 días. OAI-SearchBot ya nos lee completo (17,645 peticiones) | Dueño (llave) + Código |
| G6 | **Canales propios** (C1–C3): canal de WhatsApp con "Este fin de semana" cada jueves; Reels de temporada; grupos de Facebook de Tequis y Querétaro | Umami: 0 visitas de redes. No depender solo de Google | Dueño |
| G7 | **Recuperar la velocidad en celular** (87–89 en hoteles, Plaza y guía práctica; ver `plan-rendimiento-2026-11.md`) | Es secundario para la posición, pero ayuda en celular, que es el 65 % de las visitas | ✅ 98–100 en celular el 17 dic ([revisión](revision-2026-12-17.md)) |
