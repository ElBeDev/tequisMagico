# Civitatis

Programa de afiliados directo (Civitatis Pro, https://www.civitatis.com/es/afiliados/). Por qué: es la única plataforma grande con el **vuelo en globo de Tequis** (lo opera Vuela en Globo) y tiene los tours que salen del pueblo (viñedos, Bernal + Freixenet, cerveza y vino, tour nocturno), más paseos desde Querétaro y la CDMX ([oportunidades](oportunidades-2026-11.md)).

## Cuenta

| Qué | Valor |
|---|---|
| Solicitud | 29 nov 2026 |
| Aprobación | 2 dic 2026 (correo de bienvenida) |
| Comisión | 8 % en actividades (9–10 % con más ventas) |
| Bono de bienvenida | +2 % los meses siguientes si se venden 1,000 € en los primeros 30 días. Con nuestro tráfico no es realista |
| Promoción de traslados | **12 % en traslados hasta el 31 ene 2027** (por enlace de afiliado o widget) |
| Cookie | 30 días |
| Pago | Mínimo 50 €, por transferencia en euros (la comisión del banco es nuestra). Pueden cerrar la cuenta tras 6 meses sin ventas |
| Identificador (`aid`) | Va en `/etc/tequis/panel.env` (es público: sale en cada enlace) |
| Formato del enlace | `<url>?aid=<AID>&cmp=<campaña>`, comprobado con "Generar enlace" en la página del globo (2 dic 2026). `cmp` es libre y se ve en las estadísticas del panel |
| Facturación | **Autofactura**: Civitatis la genera el día 15 de cada mes con los servicios realizados el mes anterior, si suman 50 € o más (si no, se acumulan). Solo pide los datos de facturación y de pago completos |
| Forma de pago | ⬜ **Falta**. Mi cuenta → Forma de pago: transferencia bancaria (país del banco, titular, número de cuenta y SWIFT) o PayPal. El dueño la llena: los datos del banco nunca los escribe Claude. Mi cuenta → Datos de facturación también hay que revisarlo |

## Lo que ya está hecho (29 nov 2026)

- **24 enlaces** en la tabla `affiliate_links`, con una clave por idioma (`…-en`), porque las rutas en inglés de Civitatis son otras: `database/databaseseed_enlaces_afiliado_2026-11-29.sql` y `database/databaseseed_enlaces_tours_2026-11-29.sql`.
- Se usan en:
  - la guía `vuelo-en-globo` y otras guías (campo `links` de `GuideSection` en `web/lib/guides.ts`);
  - `/tours` y `/distancias`;
  - las fichas de viñedos y queserías (`web/lib/placeTours.ts`).
- Cada clic pasa por `/go/x/<clave>` y ya se mide en el panel ("Clics y vistas"). Mientras no haya plantilla, llevan a la página normal de Civitatis, sin afiliado.
- El panel ya acepta plantillas de la forma "agregar parámetros" (`+…`), la misma que usa GetYourGuide (`web-admin/lib/go.ts`).

## Plan

1. **Activar la cuenta.** El dueño entra al panel desde el botón "Accede al panel" del correo de bienvenida y pone su contraseña.
2. **Sacar el formato del enlace.** En el panel de Civitatis Pro, generar un enlace de afiliado cualquiera y anotar:
   - el nombre del parámetro del afiliado (se espera `aid`);
   - el de campaña o subetiqueta (se espera `cmp`);
   - qué caracteres y qué largo acepta la campaña.
3. **Poner la plantilla** en `/etc/tequis/panel.env`: `AFFILIATE_CIVITATIS="+aid=<AID>&cmp={sid}"` (con los nombres que salgan en el paso 2). Reiniciar el panel.
4. **Probar en producción:**
   - `curl -sI "https://tequismagico.com/go/x/civitatis-globo?src=prueba&lang=es"` debe redirigir a Civitatis con el `aid` y la campaña;
   - lo mismo con una clave en inglés (`civitatis-globo-en`);
   - borrar los clics de prueba de `click_events`.
5. **Revisar los traslados** (promoción del 12 % hasta el 31 ene 2027). En el panel: Enlaces y recursos → Widget de traslados, o en `civitatis.com/es/santiago-queretaro/traslados/` y `/es/ciudad-de-mexico/traslados/`:
   - ¿Llegan a Tequisquiapan desde el aeropuerto de Querétaro (AIQ)?
   - ¿Y desde el aeropuerto de la CDMX (AICM)? ¿A qué precio?
   - Si llegan, darlos de alta en `affiliate_links` (`civitatis-traslado-aiq`, `civitatis-traslado-aicm` y sus `-en`) y ponerlos en `/traslados` y `/traslados/queretaro`, junto a Suntransfers (4 %) y el taxi de Booking. **Se usa el enlace, no el widget**, para que el clic pase por `/go/` y se mida.
   - Recordatorio: donde va el taxi de Booking no van tours de vino.
6. **Aviso de privacidad:** confirmar que la sección "Enlaces de reserva y afiliados" nombra a Civitatis y la duración de su cookie (30 días).
7. Actualizar [README.md](README.md) y [`../plan-transporte-y-afiliados.md`](../plan-transporte-y-afiliados.md).

## Avance

- [x] Aprobado (2 dic 2026).
- [x] 1. Cuenta activada (2 dic 2026, por el dueño).
- [x] 2. Formato del enlace: `?aid=…&cmp=…`.
- [x] 3. Plantilla en el panel (2 dic 2026): `AFFILIATE_CIVITATIS="+aid=117003&cmp={sid}"` en `/etc/tequis/panel.env` (copia del anterior: `/etc/tequis/panel.env.antes-civitatis`), y `tequis-panel` reiniciado.
- [x] 4. Probado en producción (2 dic 2026). `/go/x/civitatis-globo`, `civitatis-globo-en` y `civitatis-tequis-vinedos` redirigen con `?aid=117003&cmp=<clave>_<página>_<idioma>`. Las pruebas con curl no se registran en `click_events` (cuenta como bot), así que no hubo nada que borrar.
- [ ] Forma de pago y datos de facturación en Mi cuenta (el dueño).
- [x] 5. Traslados revisados (2 dic 2026): **no sirven para Tequis**. Ver "Traslados" abajo.
- [x] 6. Aviso de privacidad: ya nombra a Civitatis ("por sus propios programas"), en español e inglés, desde el 29 nov. No hace falta cambiarlo.
- [x] 7. Docs al día (2 dic 2026).

## Traslados (revisado el 2 dic 2026, en el formulario de civitatis.com)

| Origen | Destinos que ofrece |
|---|---|
| Aeropuerto de Querétaro (AIQ) | Solo "Querétaro" (la ciudad). Desde 84.19 € por vehículo de 3 plazas |
| CDMX | Orígenes: AICM, AIFA, Centro, Perisur y Santa Fe; todos los trayectos que muestra son dentro de la CDMX (desde 37.41 € AICM → Centro). Tequis no aparece en ninguna lista |

Ninguno llega a Tequisquiapan, así que la promoción del 12 % no nos sirve: `/traslados` sigue con Suntransfers y el taxi de Booking. Revisarlo otra vez si Civitatis amplía los destinos de Querétaro.
