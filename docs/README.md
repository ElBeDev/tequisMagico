# Documentación — Tequisquiapan Mágico

Todo lo del proyecto en un solo lugar. Empieza por "El proyecto hoy" y luego ve a la sección que necesites.

## Índice

| Documento | Para qué sirve |
|---|---|
| [`web/plan-sitio-web.md`](web/plan-sitio-web.md) | El sitio público `tequismagico.com` (`web/`): páginas, contenido, datos, animaciones, diseño, dónde está cada cosa en el código, despliegue y dominio |
| [`web/bitacora.md`](web/bitacora.md) | Registro de cómo se hizo la web: separación de la app, registro y DNS del dominio, despliegues, diseño, problemas y arreglos, pendientes |
| [`web/plan-seo-2026-11.md`](web/plan-seo-2026-11.md) | Diagnóstico con datos de Search Console (API), plan SEO por fases con su estado, y línea base para medir |
| [`web/busquedas-transporte-2026-11.md`](web/busquedas-transporte-2026-11.md) | Qué busca la gente sobre transporte a, dentro y desde Tequis (Search Console + autocompletado de Google), qué nos falta y qué páginas hacer |
| [`web/plan-rendimiento-2026-11.md`](web/plan-rendimiento-2026-11.md) | Rendimiento con PageSpeed (API): diagnóstico, tareas con su estado, lo que se descartó y mediciones de antes y después |
| [`web/revision-2026-12-17.md`](web/revision-2026-12-17.md) | Revisión del 17 dic 2026: PageSpeed, Search Console, Umami (con bots de Singapur y Beijing que hay que filtrar) y clics de `/go/`, con lo que sigue |
| [`marca/README.md`](marca/README.md) | El logo: qué archivo usar en cada fondo, colores y reglas |
| [`negocio/prospectos-presencia-digital.md`](negocio/prospectos-presencia-digital.md) | Negocios sin web, con la web caída o con poca presencia en línea, para ofrecerles servicios. Se agrega cada negocio al revisarlo |
| [`negocio/campana-correos-2026-11.md`](negocio/campana-correos-2026-11.md) | Campaña de primer contacto con los negocios del registro: reparto, calendario y bitácora de envíos. Los textos están en [`negocio/campana-correos-mensajes.md`](negocio/campana-correos-mensajes.md) |
| [`negocio/campana-correos-avance.md`](negocio/campana-correos-avance.md) | Avance de la campaña de correos: qué se mandó, qué sigue y preguntas abiertas. Se actualiza al cerrar cada día |
| [`negocio/guia-diagnostico-y-oferta.md`](negocio/guia-diagnostico-y-oferta.md) | Guía para revisar la presencia en internet de un negocio y decidir qué ofrecerle: los diez pasos, los casos ya vistos, de hallazgo a servicio y precio, reglas y errores cometidos |
| [`negocio/campana-correos-metodo.md`](negocio/campana-correos-metodo.md) | Cómo se hace y se manda cada correo de la campaña: formato elegido, diagnóstico previo, script de envío y lo que sigue |
| [`negocio/plan-monetizacion-hoteles.md`](negocio/plan-monetizacion-hoteles.md) | Plan para ganar con el tráfico de "Dónde dormir": botón de reservar con afiliados (Booking, Expedia, Vrbo…), medición de cada clic con `/go/`, negocios que llegan solos y fases |
| [`negocio/fase1-monetizacion-avance.md`](negocio/fase1-monetizacion-avance.md) | Avance de la fase 1 de monetización: qué está hecho, cómo quedó armado `/go/`, pruebas, pasos de despliegue y hallazgos |
| [`datos/hospedaje-plataformas-2026-11.md`](datos/hospedaje-plataformas-2026-11.md) | En qué plataformas de reserva (Booking, Airbnb, Expedia…) está cada alojamiento, con su comprobación |
| [`datos/hospedaje-altas-propuestas-2026-11-29.md`](datos/hospedaje-altas-propuestas-2026-11-29.md) | Alojamientos que están en Booking y no en el panel: fuentes, datos y si conviene darlos de alta |
| [`negocio/plan-transporte-y-afiliados.md`](negocio/plan-transporte-y-afiliados.md) | **Documento maestro** de transporte, tours y afiliados: qué está hecho, qué falta subir, qué investigar, qué páginas hacer y en qué orden, con referencias |
| [`negocio/afiliados/`](negocio/afiliados/README.md) | Redes y programas de afiliados: estado del registro de cada una, lo que dice su contrato y las reglas que salen de ellos |
| [`negocio/afiliados/investigacion-2026-11-29/`](negocio/afiliados/investigacion-2026-11-29/) | Segunda ronda de investigación de afiliados (29 nov 2026): traslados, autos y autobuses, tours concretos, redes y extras (eSIM, seguro) |
| [`negocio/redes-sociales-meta.md`](negocio/redes-sociales-meta.md) | Facebook e Instagram de Tequis Mágico: estado de la configuración en Meta, pasos que faltan, cómo se publica y cómo se les escribe a los negocios |
| [`negocio/precios-servicios-2026-11.md`](negocio/precios-servicios-2026-11.md) | Precios de páginas web, arreglos y fotos para negocios, en pago único o mensual. Aprobados el 24 nov 2026, sin IVA |
| [`negocio/propuesta-sitio-web.md`](negocio/propuesta-sitio-web.md) | Propuesta del sitio web público: mercado, competencia, modelo de negocio, arquitectura y plan por fases |
| [`app-ios/roadmap.md`](app-ios/roadmap.md) | Estado completo y roadmap de la app iOS: qué está hecho, qué falta, bugs, auditoría, legal |
| [`app-ios/app-store.md`](app-ios/app-store.md) | Subir la app al App Store: qué se dejó listo, pasos en App Store Connect, texto de la ficha, privacidad, capturas y riesgos de revisión |
| [`panel/panel-admin.md`](panel/panel-admin.md) | El panel de administración (`web-admin/`): qué hace, cómo se protege, cómo correrlo |
| [`datos/sin-confirmar-revision-2026-12.md`](datos/sin-confirmar-revision-2026-12.md) | Revisión del 17 dic 2026 de las 45 fichas sin confirmar: método para fechar publicaciones de Facebook e Instagram, resultado por ficha y bajas por decidir |
| [`datos/base-de-datos.md`](datos/base-de-datos.md) | La base PostgreSQL: archivos SQL, qué datos están verificados y cuáles no |
| [`datos/creditos-imagenes.md`](datos/creditos-imagenes.md) | Origen y licencia de cada foto (atribución obligatoria) |
| [`datos/investigacion-guias-2026-11.md`](datos/investigacion-guias-2026-11.md) | Investigación con fuentes de las guías de la web: viñedos, queserías, familia, Bernal; lugares de la base que no existen |
| [`datos/investigacion-moverse-2026-11.md`](datos/investigacion-moverse-2026-11.md) | Investigación con fuentes para "Moverse en Tequis" y "Querétaro ↔ Tequis": terminal, Flecha Azul y último autobús, taxi del AIQ, QroVan a San Juan del Río, taxis, tranvía, estacionamientos |
| [`datos/investigacion-paseos-2026-11.md`](datos/investigacion-paseos-2026-11.md) | Destinos de paseo desde Tequis con coordenadas de OpenStreetMap y transporte público; las distancias de `/distancias` salen de [`datos/distancias-osrm-2026-11.json`](datos/distancias-osrm-2026-11.json) (`node deploy/distancias-osrm.mjs`) |
| [`historico/`](historico/) | Documentos viejos (catálogo original de los 50 lugares y setup inicial). **No reflejan el estado actual** |

Fuera de esta carpeta, a propósito:
- [`../README.md`](../README.md): portada del repo en GitHub.
- [`../CLAUDE.md`](../CLAUDE.md): notas técnicas no obvias para quien programe en el proyecto (humano o IA).

---

## El proyecto hoy (noviembre 2026)

### Qué existe

| Pieza | Dónde | Estado |
|---|---|---|
| App iOS | `Tequis Magico/` (Xcode, SwiftUI + SwiftData) | Con el diseño de la web y su mismo contenido: inicio, explorar en lista o mapa, eventos, guías, rutas, "Mi viaje", "cerca de mí", Spotlight y Siri. En el iPhone se llama "Tequis Mágico", pide iOS 18 o mayor. Lista para subir; sin publicar en App Store (ver `app-ios/app-store.md`) |
| Panel de admin | `web-admin/`, https://panel.tequismagico.com/admin | En producción. Contraseña única; CRUD de lugares y eventos, fotos, analytics, etiqueta "Sin verificar" |
| API | `web-admin/app/api/` | En producción. Lectura pública (la usa la app), escritura con contraseña |
| Base de datos | PostgreSQL 18 en nuestro VPS | 45 lugares activos (17 confirmados) y 17 eventos |
| Fotos | Disco del VPS (`/srv/tequis/uploads`) + Wikimedia Commons | Genéricas por categoría con crédito; 7 negocios con fotos reales de su propia web |
| Sitio web público | `web/` → https://tequismagico.com | **En línea** desde el 1 nov 2026. Mismos datos que la app (lee el mismo API). Estética y animaciones de turismo.gov.st; desde el 2 nov, información presentada como visitshropshire.co.uk (buscador, mega menú, "Explora" con lista + mapa, "Mi viaje" con ruta, pueblos cercanos) y diseño con las reglas anti-IA de tasteskill (ver [`web/plan-sitio-web.md`](web/plan-sitio-web.md) y [`web/bitacora.md`](web/bitacora.md)) |
| App Android | — | **No existe** |

### Cuentas y servicios en uso
- **GitHub**: `ElBeDev/tequisMagico` (un solo repo para todo).
- **VPS** `72.60.173.175`: sitio, panel, API, base y fotos. Se despliega con `deploy/deploy.sh`; ver [`../deploy/README.md`](../deploy/README.md). **Vercel y Neon se dieron de baja el 5 nov 2026.**
- **Hostinger**: registro y DNS de `tequismagico.com` (vence el **2 nov 2027**) y correo `hola@tequismagico.com`.
- **Meta** (desde el 28 nov 2026): página de Facebook "Tequis Mágico", Instagram @tequismagicomx y la app `tequisMagicoPublicador`; ver [`negocio/redes-sociales-meta.md`](negocio/redes-sociales-meta.md).
- **OpenFreeMap**: teselas de los mapas de la web (gratis, sin cuenta).

### Lo más importante pendiente

1. **Verificar 28 lugares** sin confirmar: 26 sin web propia y 2 balnearios que solo salen en prensa (llamar o visitar; usar el filtro del panel). La web ya está publicada, así que esos datos ya están a la vista de Google: es lo que más pesa.
2. **Permisos de las fotos reales de negocios**: se tomaron de sus sitios sin autorización escrita, y la web ya las publica.
3. **Pendientes de la web** (detalle en [`web/bitacora.md`](web/bitacora.md#pendientes)):
   - Copiar los respaldos fuera del VPS: hoy están en el mismo disco.
   - Forma de desplegar sin llave manual, y borrar los restos de Vercel en la raíz del repo.
   - Renovar el dominio antes del 2 nov 2027.
4. **Lo que depende de tus cuentas o decisiones**:
   - Apple Developer (publicar la app, universal links, push).
   - Proveedor de push (Firebase o APNs).
   - Crear el target de Widgets en Xcode.
   - Cobro (Stripe/Conekta) y login por negocio.
   - Registro de marca en el IMPI.
   - Revisión legal de Términos y Privacidad.
5. **Técnico menor**:
   - Probar la app en un iPhone o simulador con iOS 18 antes de publicarla: en esa versión solo se ha comprobado compilando.
   - Vista para reactivar lugares desactivados en el panel.
   - Contador de vistas y favoritos que nunca se incrementa.
   - Tests.
   - Accesibilidad.

El detalle de cada punto está en [`app-ios/roadmap.md`](app-ios/roadmap.md).
