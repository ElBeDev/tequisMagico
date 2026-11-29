# Subir la app al App Store

Estado al 26 nov 2026: la app está lista para archivar y mandar a revisión. Falta lo que solo se puede hacer con la cuenta de Apple Developer y en App Store Connect (pasos 3 a 7).

## Qué se dejó listo en el código

| Tema | Antes | Ahora |
|---|---|---|
| Diseño | Naranja, sombras, estrellas, tarjetas con ícono | El mismo de la web: paleta de cantera y viñedo, Gilda Display y Outfit, fotos rectas o en arco, botones redondos (`DesignTheme.swift`) |
| Datos sin conexión | 50 lugares escritos a mano en Swift, varios falsos o dados de baja, con calificaciones inventadas | Copia del API del día en `Seed/` (`node deploy/app-snapshot.mjs`) |
| Calificaciones | Estrellas y "(1247 reseñas)" de la carga inicial | Fuera, igual que en la web: no son reseñas reales (Apple rechaza reseñas inventadas) |
| Botones que no hacían nada | "Obtén Premium / Ver planes", "Notificaciones", "Idioma", "Limpiar caché", estadísticas en 0 | Fuera. Apple rechaza funciones de relleno (guía 2.1) |
| Textos legales | `[placeholders]` sin llenar y un teléfono "de ejemplo" | El mismo aviso de privacidad y los mismos términos de la web, con un párrafo de la app (ubicación y "Mi viaje" solo en el teléfono) |
| Manifiesto de privacidad | No había | `PrivacyInfo.xcprivacy`: sin rastreo, sin datos recogidos, UserDefaults con la razón CA92.1 |
| Cifrado | Apple preguntaba en cada versión | `ITSAppUsesNonExemptEncryption = NO` (solo HTTPS) |
| iPad | La app se declaraba universal y Apple habría pedido capturas de iPad | Solo iPhone, solo vertical |
| Eventos | No se podían abrir | Ficha de evento, guardar en "Mi viaje", compartir |
| Compartir | `tequismagico://place/<uuid>`, que no abre nada sin la app | La liga de la ficha en la web (`/lugar/<slug>`, mismo slug que la web) |
| Fotos | El original de hasta 3.5 MB por foto, sin caché en disco | Por el optimizador de la web (AVIF a 384, 828 o 1200 px), con caché de 300 MB en disco |
| Arranque | `fatalError` si la base del teléfono no abría | Borra y vuelve a crear la base en vez de cerrarse |

Lo que la app comparte con la web:

- **Lugares y eventos:** `GET /api/places` y `GET /api/events` del panel, como siempre.
- **Portada, guías, rutas y créditos:** `GET https://tequismagico.com/api/app` (nuevo, `web/app/api/app/route.ts`). Sale de `web/lib/home.ts`, `web/lib/guides.ts`, `THEMATIC_ROUTES` y `web/lib/photos.ts`. Una guía nueva en la web aparece en la app sin publicar otra versión.

## Pasos para subirla

### 1. Desplegar la web

`/api/app` existe en el código pero todavía no en el servidor. Mientras no se despliegue, la app usa la copia que trae adentro y funciona igual, pero no recibe guías nuevas.

```
deploy/deploy.sh web
```

Ojo: el árbol tiene otros cambios de la web sin commitear. El despliegue los publica todos.

### 2. Actualizar la copia de datos

Justo antes de archivar cada versión:

```
node deploy/app-snapshot.mjs
```

Escribe `Tequis Magico/Tequis Magico/Seed/seed-{places,events,content}.json`. Si la web no está desplegada todavía, córrela con `APP_CONTENT_URL=http://localhost:3000/api/app` y `next dev` prendido en `web/`.

### 3. Cuenta y certificados

- Membresía activa del Apple Developer Program (99 USD al año) en el equipo `R53X7496V2`, que es el que tiene el proyecto.
- En Xcode, Settings → Accounts, la sesión de esa cuenta. La firma es automática: Xcode crea el App ID `t4e.Tequis-Magico` y los perfiles al archivar.

### 4. Crear la app en App Store Connect

App Store Connect → Apps → + → Nueva app:

| Campo | Valor |
|---|---|
| Plataforma | iOS |
| Nombre | Tequisquiapan Mágico (el nombre en el iPhone sigue siendo "Tequis Mágico") |
| Idioma principal | Español (México) |
| Bundle ID | `t4e.Tequis-Magico` |
| SKU | `tequis-magico-ios` (cualquier texto único) |

### 5. Ficha

| Campo | Propuesta |
|---|---|
| Subtítulo (30) | Guía de viaje de Tequis |
| Categoría | Viajes. Secundaria: Navegación |
| Precio | Gratis |
| Clasificación por edad | 4+ (en el cuestionario, todo "No") |
| URL de privacidad | https://tequismagico.com/privacidad |
| URL de soporte | https://tequismagico.com (el pie tiene el correo hola@tequismagico.com) |
| Copyright | 2026 Tequisquiapan Mágico |
| Palabras clave (100) | `tequis,queretaro,pueblo magico,viñedos,queso,vino,globo,balnearios,hoteles,restaurantes,bernal` |

Descripción:

> Tequisquiapan Mágico es la guía de viaje de Tequisquiapan, Pueblo Mágico de Querétaro, a dos horas de la Ciudad de México.
>
> • Más de 170 lugares: qué hacer, dónde comer y dónde dormir, con fotos, horarios, teléfono y "Cómo llegar".
> • Explora en lista o en el mapa, filtra por tipo (viñedos, queserías, balnearios, hoteles boutique…) y ordena por distancia con "Cerca de mí" cuando ya estés en el pueblo.
> • Fiestas y eventos del año, con fechas y lugar.
> • Rutas con las paradas en orden y guías para un fin de semana, en pareja, en familia o para ver los viñedos.
> • "Mi viaje": guarda lugares y eventos con el corazón y abre la ruta completa en Google Maps.
> • Funciona sin señal con lo último que se descargó.
>
> Sin cuenta y sin anuncios. Lo que guardas se queda en tu teléfono.

Capturas (6.9 pulgadas, 1320 × 2868): [`app-store/capturas/`](app-store/capturas/). Se generan con el simulador del iPhone 17 Pro Max y los argumentos de depuración de `ContentView.swift` (`-tab`, `-place`, `-guide`, `-map YES`, `-demoTrip YES`). Apple acepta solo el tamaño de 6.9" y lo escala a los demás iPhone.

### 6. Privacidad de la app (la "etiqueta nutricional")

Responder **"No, no recopilamos datos de esta app"**. La app no tiene cuentas, analítica, anuncios ni rastreo. La ubicación se usa solo en el teléfono y "Mi viaje" y las búsquedas se guardan solo ahí. El servidor registra la IP de cada petición para operar y protegerse (bitácora de Caddy, 30 días), igual que cualquier servidor web; eso no se considera datos recopilados por la app mientras no se use para otra cosa.

### 7. Archivar y mandar a revisión

1. En Xcode, destino **Any iOS Device (arm64)**.
2. Product → Archive → Distribute App → App Store Connect → Upload.
3. En App Store Connect, cuando el build termine de procesarse (unos 15 minutos), agrégalo a la versión 1.0 y manda a revisión.

Notas para el revisor (campo "Notas" de la revisión):

> La app no requiere cuenta. "Cerca de mí" solo ordena por distancia si el dispositivo está a menos de 25 km de Tequisquiapan, Querétaro, México. Desde otro lugar muestra un aviso que lo explica, y el resto de la app funciona normal. La ubicación nunca sale del teléfono.

## Riesgos en la revisión

- **Fotos de negocios (guía 5.2).** Las fotos de los negocios vienen de su propia web o de sus redes oficiales, y en un caso (La Puerta) de clientes en TripAdvisor. Si Apple pide pruebas de derechos, hay que tener permiso de los negocios o cambiar esas fotos por las genéricas de Commons. Los créditos están en Más → Créditos de fotos.
- **Datos sin confirmar.** Hay lugares con `content_verified = false`. La ficha avisa "Todavía no confirmamos el teléfono y el horario… Llama antes de ir", igual que la web.
- **Funcionalidad mínima (4.2).** No es una web metida en una app: tiene mapa nativo, "Cerca de mí", "Mi viaje" sin conexión, Spotlight y Siri. Si la rechazan por esto, es lo que hay que señalar en la respuesta.

## Pendiente, sin bloquear la publicación

- Probar en iOS 18: es el mínimo, compila sin avisos, pero esta Mac solo tiene simuladores de iOS 26.3, 26.5 y 27.
- Universal links (que `tequismagico.com/lugar/…` abra la app): necesita la capacidad Associated Domains en el App ID, un `.entitlements` fuera de la carpeta sincronizada y el archivo `apple-app-site-association` en la web.
- Inglés: la web ya tiene `/en`, pero la app solo está en español.
- Link del App Store en `/app` de la web cuando se publique.
