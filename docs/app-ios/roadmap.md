# Tequisquiapan Mágico - App iOS

## Estado actual (26 nov 2026): lista para el App Store

La app se rediseñó con el diseño de la web y comparte su contenido: lugares y eventos del API del panel, y portada, guías, rutas y créditos de `tequismagico.com/api/app`. Pestañas: Inicio, Explorar (lista o mapa), Eventos, Mi viaje y Más. Se quitó lo que Apple rechazaría (premium de mentira, pantallas vacías, calificaciones inventadas, textos legales con `[placeholders]`) y se agregaron el manifiesto de privacidad, el aviso de cifrado y "solo iPhone". **Pasos para subirla y texto de la ficha: [`app-store.md`](app-store.md).**

Lo de abajo es el historial del MVP; donde choque con este resumen, manda este resumen.

## 🎉 Estado anterior: MVP Base Funcional

### ✅ Lo que ya está listo:

1. **Modelos de Datos (Swift Data)**
   - ✅ `Place` - Lugares con toda la info necesaria
   - ✅ `Event` - Eventos con fechas y categorías
   - ✅ `PlaceCategory` - Categorías con íconos y colores
   - ✅ `PriceRange` - Rangos de precios
   - ✅ `BusinessTier` - Niveles de suscripción para negocios

2. **Vistas Principales**
   - ✅ `MapView` - Mapa interactivo con anotaciones personalizadas
   - ✅ `ExploreView` - Exploración por categorías con búsqueda
   - ✅ `PlaceDetailView` - Detalle completo de lugares
   - ✅ `EventsView` - Lista de eventos (próximos, en curso, pasados)
   - ✅ `FavoritesView` - Favoritos del usuario
   - ✅ `ProfileView` - Perfil y configuración

3. **Navegación**
   - ✅ TabView principal con 5 tabs
   - ✅ Navegación entre vistas
   - ✅ Sheets y modales

4. **Features Implementados**
   - ✅ Mapa con clusters y filtros por categoría (tap en un pin abre su detalle — el bug que lo cerraba al instante ya se arregló, ver Bugs)
   - ✅ Búsqueda de lugares
   - ✅ "Cómo llegar" con opción de abrir en Apple Maps o Google Maps (si está instalado)
   - ✅ Llamadas telefónicas desde la app
   - ✅ Enlaces a WhatsApp
   - ✅ Sincronización de `Place` y `Event` contra el backend real (ver abajo), con fallback a datos locales sin conexión
   - ✅ Favoritos reales (locales, por dispositivo)
   - ✅ Fotos reales en los 50 lugares y 17 eventos (ver sección de Imágenes) + pantalla de créditos en Perfil
   - ✅ Compartir lugar (share sheet nativo, con la foto del lugar en la preview de iMessage) y deep links `tequismagico://place/<uuid>`
   - ✅ Lugares indexados en Spotlight (búsqueda del iPhone) — tocar un resultado abre su detalle
   - ✅ Fotos con reintento automático y caché en memoria (`RetryableAsyncImage` + `ImageCache`)
   - ✅ Pull to refresh, loading state inicial y aviso de "sin conexión" en Explorar/Eventos/mapa
   - ✅ Rutas temáticas (Vino y Queso, Artesanal, Histórica, Aventura) en Explorar
   - ✅ Siri/App Shortcuts: "busca lugares en Tequis Mágico", "qué eventos hay hoy en Tequis Mágico"
   - ✅ Términos, Privacidad y Contacto con contenido real (borrador, ver sección Legal)
   - ✅ Ícono de app: el Globo, en claro, oscuro y teñido (antes vacío — bloqueaba archivar para App Store)
   - ✅ Nombre en el iPhone: "Tequis Mágico", con acento (`INFOPLIST_KEY_CFBundleDisplayName`)
   - ✅ Horarios (`schedule_json`) sincronizados y mostrados en `PlaceDetailView` — 14 de 45 lugares activos ya tienen horario (13 de ellos confirmados), el resto sigue pendiente (ver sección "Datos Reales")
   - ✅ "Cerca de mí" (mapa + Explorar), activo solo si de verdad estás cerca de Tequisquiapan

---

## 🚀 Cómo Ejecutar la App

### Requisitos:
- Xcode 16.0+ (hoy se compila con Xcode 27.1)
- iOS 18.0 o mayor. Es el mínimo real desde el 5 nov 2026 (antes pedía 26.5). Compila sin avisos, pero solo se ha probado corriendo en simuladores con iOS 26.3 y 26.5: esta Mac no tiene uno de iOS 18
- Mac con macOS Sonoma o superior

### Pasos:
1. Abre el proyecto en Xcode
2. Selecciona un simulador de iPhone
3. Presiona Cmd + R para ejecutar
4. La app se abrirá y sincronizará los lugares y eventos desde `https://panel.tequismagico.com/api`

---

## 📂 Estructura del Proyecto

Los archivos son planos dentro de `Tequis Magico/Tequis Magico/` (Xcode 16 los sincroniza automáticamente vía `PBXFileSystemSynchronizedRootGroup` — no hace falta tocar el `.pbxproj` al agregar un archivo nuevo ahí). El prefijo indica su rol:

```
Tequis Magico/                        # raíz del repo interno (junto al .xcodeproj)
├── Info.plist                        # fragment con LSApplicationQueriesSchemes (detectar Google Maps) — fusionado con el generado
└── Tequis Magico/                    # carpeta que Xcode sincroniza al target
    ├── Models*.swift                 # Place, Event, PlaceCategory, PriceRange, BusinessTier
    ├── Views*.swift                  # MapView, ExploreView, PlaceDetailView, EventsView, FavoritesView, ProfileView
    ├── Services*.swift               # PlaceAPIService/EventAPIService (sync con el backend), MapsOpener
    ├── Data*.swift                   # Seed local offline (SeedData.createAllPlaces/Events)
    ├── ContentView.swift             # TabView principal + sincronización al arrancar
    ├── Tequis_MagicoApp.swift        # Entry point, ModelContainer de SwiftData
    └── Assets.xcassets
```

`Info.plist` vive fuera de esa carpeta a propósito: si se pone dentro, Xcode 16 lo suma dos veces (como recurso del bundle Y como Info.plist del target) y el build falla por "Multiple commands produce". Mismo motivo por el que `.gitignore` de este proyecto tampoco vive ahí adentro (este roadmap ahora vive en `docs/app-ios/`).

---

## 🔥 Próximos Pasos (Prioridad)

### Fase 1: Completar MVP (1-2 semanas)

#### Alta Prioridad:
1. **Sistema de Favoritos Real**
   - [x] `Place.isFavorite` en SwiftData (puramente local, no se sincroniza con el API)
   - [x] Botón toggle en PlaceDetailView
   - [x] Sincronizar con FavoritesView

2. **Imágenes Reales**
   - [x] Foto representativa por categoría/subcategoría en los 50 lugares y 17 eventos (Wikimedia Commons, con crédito — ver `docs/datos/creditos-imagenes.md` y Perfil → Créditos de fotos)
   - [x] Foto real del negocio (no genérica) para 4 de los 6 lugares destacados — revisado a mano en el sitio oficial de cada uno, nunca de Google Maps (viola sus términos de servicio) ni de redes sociales (no es escrapeable de forma confiable)
   - [x] Subida de fotos desde el formulario de editar lugar del panel, al disco del VPS desde el 5 nov 2026. Sigue faltando que cada negocio pueda subir la suya (necesita login por negocio, ver Fase 2)

3. **Datos Reales**
   - [x] 50 lugares en la carga inicial (`database/databaseseed_part*.sql`); hoy son 45 activos y 17 confirmados (ver `docs/datos/base-de-datos.md`)
   - [x] 17 eventos reales cargados en la base (ver `database/databaseseed_events*.sql`, incluye info tomada de tequis.travel)
   - [x] Fotos representativas por categoría en los 50 lugares y 17 eventos (Wikimedia Commons, ver `docs/datos/creditos-imagenes.md`)
   - [x] `schedule_json` (horarios) ya se sincroniza y se muestra en la app; el panel ya tiene el campo para capturarlo
   - [x] Investigación en internet (teléfono/sitio web/horario) para los 50 lugares — workflow de agentes con research + validación cruzada por lugar. Resultado: 7 lugares con datos nuevos confirmados y ya aplicados en Neon (Viñedos La Redonda, Freixenet México, Templo de Santa María de la Asunción, Viñedos Azteca, La Pila, Parque La Pila, K'puchinos — este último con teléfono corregido, el que había en la BD no era el del sitio oficial)
   - [x] **Corrección de datos equivocados** (6 negocios reales con dirección/teléfono mal capturados, verificado contra su sitio oficial). Aplicado directo en Neon:
     - Viñedos Puerta del Lobo y Grutas Los Herrera → **desactivados** (`is_active = false`): son reales pero están en El Marqués y San Joaquín, a 60+ km — no pertenecen a una app de un solo destino
     - Hotel El Relox → **desactivado**: su propio sitio (relox.com.mx) lo marca como "próximamente", todavía no opera. Reactivarlo cuando abra (dirección real: Morelos 8, Centro)
     - Los Rosales Viñedos → dirección y coordenadas corregidas (Carretera Tequisquiapan–Ezequiel Montes km 27, no a San Juan del Río); teléfono borrado porque 3 fuentes dan 3 números distintos y el sitio oficial no publica ninguno
     - La Casa del Atrio → se borró el sitio web y se regresó a la foto genérica de hospedaje (ambos eran de un hotel homónimo en Querétaro capital); dirección y teléfono se dejaron igual, sin confirmar
   - [x] Columna `content_verified` en `places` + etiqueta "Sin verificar", filtro y checkbox en el panel (ver Fase 2 → Panel). 11 lugares marcados como verificados; el resto queda sin verificar
   - [ ] **Verificar a mano los lugares sin verificar** (~36 activos): no tienen ninguna presencia web indexada (ni sitio, ni redes, ni directorio turístico), ni siquiera tras dos pasadas de research. Puede ser normal en negocios chicos sin página propia, pero también es compatible con que parte de la carga inicial (`database/databaseseed_part*.sql`) haya sido contenido de relleno, no negocios verificados uno por uno. Hay que llamar o visitar; usar el filtro "Mostrar solo sin verificar" del panel y marcar la casilla al confirmar cada uno
   - [ ] **Hotel Posada Tequisquiapan**: existe una "Posada Tequisquiapan" indexada pero en Moctezuma 6 (no 8) y con teléfono 414-273-0010 (no 414-273-0021). No se tocó porque no es seguro que sea el mismo negocio — confirmar llamando

4. **Backend Básico**
   - [x] API REST en `web-admin/app/api/places` y `web-admin/app/api/events` (Next.js + PostgreSQL), consumida por la app
   - [x] Sincronización de `Place` y `Event` al abrir la app (`ContentView.swift`), con upsert por `id`
   - [x] Manejo de lugares/eventos eliminados: si el API deja de devolverlos (soft-delete con `is_active`), la app borra su copia local
   - [x] Validación server-side en `POST`/`PUT` de `places`/`events` (`web-admin/lib/validation.ts`) — antes solo se checaba que existieran unos cuantos campos, no que fueran válidos (categoría real, lat/lng en rango, fechas coherentes)

#### Media Prioridad:
5. **Mejoras UX**
   - [x] Animaciones de transición básicas (lista de Explorar al filtrar, overlay de carga) — falta pulir más si se quiere algo más elaborado
   - [x] Pull to refresh en Explorar y Eventos (`SyncService`)
   - [x] Loading state en el primer arranque sin datos locales
   - [x] Error handling: banner "sin conexión" cuando el sync inicial falla y cae al seed offline

6. **Search Mejorado**
   - [x] Búsqueda por tags (además de nombre/descripción/dirección)
   - [x] Autocompletado (`.searchSuggestions`, sugiere nombres y tags mientras se escribe)
   - [x] Historial de búsquedas (últimas 5, en `UserDefaults` vía `SearchHistory`)

7. **Share Functionality**
   - [x] Share sheet nativo (`ShareLink`) en PlaceDetailView
   - [x] Deep links `tequismagico://place/<uuid>` — registrados en Info.plist, manejados en `ContentView.onOpenURL`, abren la hoja de detalle del lugar
   - [x] Preview en iMessage con imagen — `SharePreview(place.name, image:)` con la miniatura ya cacheada por `ImageCache`; si no hay foto o aún no cargó, cae al ícono de categoría

---

## 🛠️ Fase 2: Monetización (1-2 semanas)

> ⏸️ **Diferido a propósito**: todo lo de cobro (StoreKit, Stripe/Conekta) y login por negocio se deja para el final — necesitan cuentas/decisiones externas (Apple Developer, procesador de pagos, proveedor de auth) que le tocan al dueño del proyecto, no son solo código.

### StoreKit 2 Integration:
- [ ] Configurar productos en App Store Connect
- [ ] Implementar paywall para Premium
- [ ] Suscripción mensual y anual
- [ ] Features Premium:
  - [ ] Modo offline con mapas descargables
  - [ ] Rutas personalizadas
  - [ ] Cupones exclusivos
  - [ ] Sin límite de favoritos

### Panel de Negocios (Web):
- [x] Portal web (`web-admin`, Next.js) — hoy es panel de admin único, no self-service por negocio
- [x] Autenticación: `/admin` y las escrituras del API (`POST`/`PUT`/`DELETE`) están protegidas con contraseña compartida (`ADMIN_PASSWORD`, ver `web-admin/proxy.ts`). **No** hay todavía login por negocio individual — es un solo admin operando todo.
- [x] CRUD real de lugares **y eventos**: crear y editar con formulario para ambos (antes eventos solo tenía API, había que usar curl)
- [x] Upload de **varias** imágenes por lugar/evento al disco del VPS (`POST /api/upload`) — galería con opción de elegir portada
- [x] Bug fix: `POST /api/places` nunca guardaba `thumbnail_url` (solo `image_urls`) — los lugares creados desde el panel salían sin foto en el mapa/lista de la app aunque sí tuvieran `image_urls`
- [x] Dashboard de analytics básico: por categoría, por nivel de negocio, mejor calificados
- [x] Validación server-side + delay fijo en login contra fuerza bruta (ver Bugs Conocidos)
- [x] Campo de horarios (`schedule_json`) en el formulario de lugares
- [x] "Info de contacto verificada" (`content_verified`): etiqueta "Sin verificar" en la lista de lugares, filtro "Mostrar solo sin verificar" y checkbox en el formulario. Es **distinto** de "Verificado" (`is_verified`), que es la insignia de confianza que el usuario ve en la app
- [ ] Ver y reactivar lugares desactivados — hoy el panel usa `GET /api/places`, que solo devuelve `is_active = true`, así que un lugar desactivado (o "eliminado" desde el panel) desaparece del panel y solo se puede reactivar por SQL directo en Neon
- [ ] Autenticación **por negocio** (que cada dueño solo vea/edite su propio lugar) — necesita decidir proveedor de auth (Next-Auth, Clerk, etc.) antes de construirlo
- [ ] Sistema de suscripción con Stripe/Conekta — necesita que el negocio real (dueño del proyecto) tenga cuenta con el procesador antes de integrar pagos reales

---

## 🌐 Sitio web público

- [x] Sitio web público a la par de la app: captar turistas desde Google antes del viaje, cubrir Android y darle a cada negocio una página indexable (lo que hace que pague un plan). **En línea en https://tequismagico.com desde el 1 nov 2026** (`web/`). Lee el mismo API que la app. Ver [`../web/plan-sitio-web.md`](../web/plan-sitio-web.md) y [`../web/bitacora.md`](../web/bitacora.md); la propuesta de negocio original está en [`../negocio/propuesta-sitio-web.md`](../negocio/propuesta-sitio-web.md)
- [ ] Link del App Store en `/app` cuando se publique la app
- [x] Rediseño de la web (2 nov 2026): buscador, mega menú, "Explora" con lista + mapa, "Mi viaje" (favoritos en el navegador con ruta a Google Maps), pueblos cercanos y diseño con las reglas de tasteskill. Ver [`../web/bitacora.md`](../web/bitacora.md) §8–10
- [x] Quitar `rating`/`reviews_count` también de la app (26 nov 2026)

---

## 🎨 Fase 3: Polish & Features Premium (2-3 semanas)

### Features Avanzados:
- [ ] **Widgets** (WidgetKit) — **bloqueado, necesita acción tuya**: hay que crear el target de la extensión desde Xcode (File → New → Target → Widget Extension). Editar el `.pbxproj` a mano para esto es demasiado riesgoso (ya vimos lo delicado que es ese archivo con el grupo sincronizado); en cuanto exista el target vacío, le pongo el código.
  - [ ] Widget de evento próximo
  - [ ] Widget de lugar destacado
  - [ ] Widget de ruta del día

- [x] **App Intents & Siri**
  - [x] "Busca lugares/restaurantes en Tequis Mágico" (`SearchPlacesIntent`, con parámetro de categoría opcional)
  - [x] "Qué eventos hay hoy en Tequis Mágico" (`TodayEventsIntent`)
  - [x] Registrados como `AppShortcut` (`TequisMagicoShortcuts`) — verificado con un build limpio que Xcode extrae y entrena las frases (`ExtractAppIntentsMetadata`/`AppIntentsSSUTraining`)
  - [x] Integración con Spotlight — `SpotlightIndexer` reindexa los lugares activos (título, descripción, tags, dirección, miniatura) tras cada sync exitoso; tocar un resultado de búsqueda del sistema abre la hoja de detalle vía `CSSearchableItemActionType` en `ContentView`, misma ruta que el deep link

- [ ] **Visual Intelligence** — diferido indefinidamente. Reconocer edificios/AR overlay necesita un modelo de reconocimiento de imágenes real (Core ML entrenado o un servicio externo); no es algo razonable de improvisar, requeriría su propio proyecto.

- [x] **Rutas Temáticas** (versión realista de "Rutas Personalizadas")
  - [x] Agrupación de lugares existentes por subcategoría en rutas curadas (Vino y Queso, Artesanal, Histórica, Aventura) — sección nueva en Explorar
  - [ ] Algoritmo de rutas optimizadas — no implementado, el orden es solo por rating
  - [ ] Navegación turn-by-turn propia — se sigue usando "Cómo llegar" (Apple/Google Maps) lugar por lugar, no hay ruteo multi-parada

- [ ] **Notificaciones Push** — **necesita una decisión tuya**: Firebase Cloud Messaging (cuenta de Google/Firebase nueva) o APNs directo (necesita capacidad de Push en el Apple Developer account). No lo armé todavía porque implica crear infraestructura externa nueva, igual que StoreKit/Stripe.
  - [ ] Notificaciones de eventos próximos
  - [ ] Ofertas de negocios premium

- [x] **"Cerca de mí" / ubicación del usuario** — no estaba en el roadmap original, salió de la auditoría. Implementado con una condición clave: como la app es de un solo destino, solo se activa si el usuario de verdad está a ≤25km de Tequisquiapan (`LocationService.isNearTequisquiapan`); si está lejos, muestra una alerta en vez de un mapa/lista vacíos o irrelevantes. Permiso de ubicación se pide solo al tocar el botón, nunca al abrir la app.
  - [x] Botón de ubicación en `MapView` — centra el mapa y muestra el punto azul del usuario
  - [x] Chip "Cerca de mí" en `ExploreView` — ordena por distancia y muestra "X km" por lugar
  - [x] Verificado con `simctl location set`: caso "cerca" confirmado visualmente en el simulador (el mapa se centró y mostró lugares reales alrededor); caso "lejos" usa la misma ruta de código, pendiente confirmación visual

---

## 🐛 Bugs Conocidos y TODOs

### Bugs:
- [x] ~~Tap en un pin del mapa abría el detalle y se cerraba solo casi al instante~~ — el `Map` tenía `selection: $selectedPlace` Y un `.onTapGesture` manual peleando por el mismo estado; se quitó el binding de `selection` (`ViewsMapView.swift`)
- [x] ~~`POST /api/places` nunca guardaba `thumbnail_url`~~ — corregido, ver Fase 2
- [ ] FlowLayout puede no funcionar bien en dispositivos pequeños
- [x] ~~AsyncImage no tiene retry logic~~ — reemplazado por `RetryableAsyncImage` (2 reintentos con backoff, cache compartido vía `ImageCache`) en las 4 vistas que mostraban fotos (Mapa, Explorar, Eventos, Detalle)
- [x] ~~No había manejo de errores visible al usuario si fallaba el sync~~ — banner de "sin conexión" agregado (Fase 1, Mejoras UX)

### 🔍 Auditoría (hallazgos sin código todavía):
- **Sin tests**: no hay target de Unit/UI Tests en Xcode ni `jest`/`vitest` en `web-admin/package.json`. Cero cobertura automatizada en todo el proyecto.
- **Sin accesibilidad**: 0 usos de `accessibilityLabel`/`accessibilityHint` en toda la app, no se ha considerado Dynamic Type ni VoiceOver.
- **`views_count`/`favorites_count` nunca se incrementan** (ni la app ni el panel) — confirmado, ya señalado con un aviso visible en `/admin/analytics`.
- **Rate limiting real pendiente**: el delay fijo en el login (Fase 2) sube el costo de fuerza bruta pero no es rate-limiting de verdad (en el VPS se puede con `fail2ban` leyendo el log de Caddy; falta configurarlo).

### TODOs en el Código:
```swift
// Busca "TODO:" en el código para encontrar:
- TODO: Implementar share sheet
- TODO: Mostrar paywall de StoreKit
- TODO: Limpiar caché
```

---

## 📊 Arquitectura de Datos

### Swift Data (Local):
- Cache offline de `Place` y `Event`
- Favoritos y datos del usuario

### Backend propio (no CloudKit)

> Desde el 5 nov 2026 todo esto vive en nuestro VPS (`deploy/README.md`), con el API en `https://panel.tequismagico.com/api`. Antes estaba en Vercel y Neon.

- PostgreSQL en el VPS es la base de datos principal (ver `database/databaseschema.sql`)
- `web-admin/app/api/` (Next.js en el VPS) expone `GET/POST /api/places`, `GET/PUT/DELETE /api/places/[id]`, `GET/POST /api/events` y `GET/PUT/DELETE /api/events/[id]` (el `DELETE` es soft-delete: pone `is_active = false`)
- La app sincroniza `Place` y `Event` desde ahí en cada arranque (`ServicesPlaceAPIService.swift`, `ServicesEventAPIService.swift` + `ContentView.swift`)
- Los códigos de `category`/`price_range`/`business_tier` que da el API son cortos (`"turistico"`, `"moderate"`, `"premium"`) y no el `rawValue` de despliegue de los enums — por eso existen los `init?(dbValue:)` en `ModelsPlaceCategory.swift`, `ModelsPriceRange.swift` y `ModelsBusinessTier.swift`

### Storage de imágenes:
- Disco del VPS (`/srv/tequis/uploads`): `POST /api/upload` guarda lo que se sube desde `web-admin/app/admin/places/PlaceForm.tsx`, y Caddy lo sirve en `panel.tequismagico.com/uploads/`

---

## 🎯 Métricas a Trackear

### App Store Connect:
- Descargas
- Conversión a Premium
- Retención (D1, D7, D30)
- Crashes

### Analytics Custom:
- Lugares más visitados
- Búsquedas más comunes
- Eventos más populares
- Conversión de negocios

---

## 📝 Notas Importantes

### Para el Portal Web:
- Vive en `web-admin/` (Next.js), en el mismo repo que esta app, y se despliega aparte con `deploy/deploy.sh panel`
- Comparte el backend real (PostgreSQL en el VPS) con esta app a través de `/api/places`
- Convención de trabajo: los cambios de la app iOS se hacen directo en estos archivos de Xcode; los del panel se manejan como cualquier proyecto Next.js normal en `web-admin/`

### Para Producción:
1. **Cuenta de Apple Developer** ($99/año) — pasos completos en [`app-store.md`](app-store.md)
2. **Certificados y provisioning profiles**
3. **App Store Connect setup**
4. [x] **Privacy Policy y Terms of Service** — el mismo texto que la web (`/privacidad`, `/terminos`), sin placeholders. Conviene que lo revise un abogado
5. **App Review guidelines compliance**
6. Revisar que el VPS aguante el tráfico real (hoy es la única fuente de datos de la app)
7. [x] Ícono de app: el Globo, en sus tres apariencias (ver [`../marca/README.md`](../marca/README.md))
8. Probar en un iPhone o simulador con iOS 18: el mínimo bajó a 18.0 y en esa versión solo se ha comprobado compilando
9. Sin tests ni accesibilidad (VoiceOver/Dynamic Type) — no bloquea un MVP/TestFlight con pocos usuarios, pero sí conviene antes de un lanzamiento público más grande

### Legal:
- [x] Términos de uso — `ViewsLegalViews.swift` (`LegalTermsView`), en Más, con el mismo texto que `/terminos` de la web.
- [x] Aviso de privacidad (LFPDPPP México) — mismo archivo, `LegalPrivacyView`, con el texto de `/privacidad` de la web.
- [ ] Contrato de suscripción para negocios — pendiente hasta que exista el cobro real (Fase 2, al final)
- [ ] Registrar marca "Tequisquiapan Mágico" — esto es un trámite ante el IMPI, no es algo que se resuelva con código; te toca a ti directamente

---

## 🤝 Contribuir

### Branch Strategy:
- `main` - Producción
- `develop` - Desarrollo
- `feature/*` - Features nuevas
- `bugfix/*` - Correcciones

### Commit Convention:
```
feat: Nueva funcionalidad
fix: Corrección de bug
docs: Documentación
style: Formato de código
refactor: Refactorización
test: Tests
chore: Tareas de mantenimiento
```

---

## 📞 Contacto

**Developer**: Bernardo Ramírez
**Proyecto**: Tequisquiapan Mágico
**Versión**: 1.0.0 (MVP)
**Fecha**: 02/09/2026

---

## 🚀 Quick Start Commands

```bash
# Abrir proyecto
open "Tequis Magico.xcodeproj"

# Limpiar build
Cmd + Shift + K

# Ejecutar
Cmd + R

# Ejecutar tests
Cmd + U
```

---

## 📚 Recursos

- [SwiftUI Documentation](https://developer.apple.com/documentation/swiftui)
- [Swift Data Guide](https://developer.apple.com/documentation/swiftdata)
- [MapKit Documentation](https://developer.apple.com/documentation/mapkit)
- [StoreKit 2 Guide](https://developer.apple.com/documentation/storekit)
- [CloudKit Documentation](https://developer.apple.com/documentation/cloudkit)

---

**¡A darle con todo! 🎉🇲🇽**
