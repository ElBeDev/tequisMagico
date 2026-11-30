# Expedia Group: cómo sacarle todo

Guía de trabajo del programa de afiliados de Expedia Group (Travel Creator Program): qué paga, cómo están armados nuestros enlaces, **qué falta buscar y cómo buscarlo**, dónde poner cada enlace y cómo medir. Se actualiza al terminar cada paso.

Panel: https://creator.expediagroup.com/app/dash · Ayuda: https://help.creator.expediagroup.com/

---

## 1. Estado (29 nov 2026)

| Qué | Estado |
|---|---|
| Cuenta | ✅ Activa (alta del dueño, 29 nov 2026) |
| Banco | ✅ Puesto por el dueño (29 nov 2026). Paga Partnerize ("Performance Horizon" en el estado de cuenta), con autofactura |
| Plantilla Expedia | ✅ `AFFILIATE_EXPEDIA` en `/etc/tequis/panel.env` |
| Plantilla Hoteles.com | ✅ `AFFILIATE_HOTELSCOM` en `/etc/tequis/panel.env` |
| Plantilla Vrbo | ✅ `AFFILIATE_VRBO` en `/etc/tequis/panel.env` (29 nov 2026). Probada: llega a vrbo.com con `affcid=VRBO-US.DIRECT.PHG…` |
| Aviso de privacidad | ✅ Menciona a Expedia Group y Partnerize |
| Travel Shop | ✅ En vivo desde el 29 nov 2026: **expedia.mx/shop/tequismagico** (la URL ya no se puede cambiar). Perfil: "Tequis Mágico", el Globo de foto, portada de stock (montañas; Expedia no deja subir una propia), etiquetas Hidden gems · Family-friendly · Couple travel (son fijas), Instagram @tequismagicomx. **5 colecciones** (29 nov 2026), ver sección 6. Faltan videos |
| Fichas con Expedia u Hoteles.com | **28 de 58 alojamientos**, todos con las dos marcas (29 nov, `database/databaseseed_expedia_2026-11-29.sql`). El resto: ver la sección 4 |
| Enlaces `/go/x/` | ✅ `expedia-tequis` (+ `-en`), `vrbo-tequis`, `expedia-autos-qro`, `expedia-autos-mex` (sección 6) |

---

## 2. Qué paga (página "Commission terms" del panel, 29 nov 2026)

| Producto | Comisión | Nota |
|---|---|---|
| **Hotel** | **4 %** | Expedia y Hoteles.com. Lo principal para nosotros |
| **Actividad** | **4 %** | "Things to do" de Expedia |
| Casa de renta (Vrbo) | 2 % | |
| Paquete (vuelo + hotel) | 2 % | |
| Renta de auto | 1.5 % | |
| Vuelo y crucero | 0 | No pagan |

- **Base:** porcentaje del valor neto de la transacción (sin impuestos).
- **Ventana: 7 días.** Si la persona reserva al octavo día, no cuenta.
- **Solo viajes completados:** se paga cuando pasa la estancia. Las cancelaciones no comisionan. Pago de 60 a 150 días después del viaje.
- **Cuenta cualquier reserva en la misma marca**, aunque no sea lo que enlazamos: si alguien entra por nuestro enlace a un hotel de Tequis y termina reservando otro hotel u otra ciudad en Expedia dentro de los 7 días, también paga (FAQ del panel).
- **Países donde vale:** México sí, para Expedia y para Hoteles.com. **Vrbo solo vale en EE. UU., Canadá y Reino Unido**: paga si la persona reserva en vrbo.com (el sitio de EE. UU.), que es el que usan los mexicanos también.

Consecuencia: **un botón de Expedia en cada hotel vale lo mismo que uno de Booking (4 %)**, y hoy Booking todavía no está aprobado. Mientras tanto, todo hotel con Expedia u Hoteles.com cobra y todo hotel con solo Booking no.

---

## 3. Cómo están armados los enlaces

### Plantillas (en el servidor, nunca en el repo)

```
AFFILIATE_EXPEDIA="https://expedia.com/affiliate?siteid=1&landingPage={url}&camref=<camref Expedia>&creativeref=<creativeref Expedia>&pubref={sid}"
AFFILIATE_HOTELSCOM="https://www.hotels.com/affiliate?landingPage={url}&camref=<camref Hoteles.com>&creativeref=<creativeref Hoteles.com>&pubref={sid}"
```

- Se sacan del **Link builder** del panel con "Shorten links" **apagado**: pega cualquier URL de la marca y copia `camref` y `creativeref` del enlace que da. Son distintos para cada marca (Expedia, Hoteles.com, Vrbo).
- `adref` (lo pone el Link builder) es la referencia del anunciante: **se quita**.
- **`pubref` es nuestro**: ahí va la etiqueta del clic (`{sid}` = `H052_ficha_es`: código del lugar, página de origen e idioma). Sale en el reporte descargable como `publisher_reference`.
- Para cambiar una plantilla: editar `/etc/tequis/panel.env` (hay respaldo `panel.env.bak-2026-11-29b`) y `systemctl restart tequis-panel`. No hace falta desplegar.

### Lo que hace `/go/` con ellas

`tequismagico.com/go/<lugar>/expedia` → el panel toma la URL de la ficha (`place_booking_links`), le agrega las fechas del selector si las hay (`chkin`, `chkout`, `rm1=a2`) y la envuelve con la plantilla. Probado el 29 nov 2026: llega a expedia.mx con las fechas puestas y `affcid=MX.DIRECT.PHG.<nuestro id>`.

Enlaces que no son de un lugar (búsquedas, autos, actividades): `tequismagico.com/go/x/<clave>`, con la tabla `affiliate_links` y `platform = 'expedia'` o `'hotelscom'`: usan la misma plantilla.

### Orden del botón principal

`bookingCtas` (`web/lib/go.ts`) pone primero las plataformas **con afiliado**. Hoy, en un hotel con Booking y Expedia, sale "Ver precios en Expedia" y Booking queda en "También en". Cuando Booking se apruebe, Booking vuelve a ir primero (`PLATFORM_ORDER`). No hay que tocar nada.

---

## 4. Lo que hay que buscar (lo que más dinero deja)

### 4.1 Prioridad 1: los 29 alojamientos que solo tenían Booking — hecho el 29 nov 2026

**20 cargados** con Expedia y Hoteles.com (`database/databaseseed_expedia_2026-11-29.sql`, 40 fichas): cada una se abrió en Chrome y su nombre, calle y coordenadas coinciden con el panel. Notas:
- **Hacienda Tres Vidas:** la ficha vieja (`h15361740`) ya no existe; la nueva es `h30318008` ("Hacienda Tres Vidas Hotel & Spa").
- **St. George** sale como "Hotel Omenia" (misma ficha `h66413390` y dirección). **San Carlos**, como "Hecthorny San Carlos… BW Signature Collection". **Quinta Los Vela**, como "Cabañas Quinta Patricia" (Nautha 7).
- **Villas Tequisquiapan** ya no muestra el aviso de cierre.
- **Sol y Fiesta** sale con su nombre normal; el "OHMS" ya no aparece.

**9 no están en Expedia ni en Hoteles.com** (ni por nombre en el buscador ni en la lista del pueblo): Bello Atardecer, Casa Grande, Bugambilias Rooms, Casa Jasave, Elohim (su ficha de Hoteles.com `ho1850238112` ya no existe), Los Mezquites, Real de TX, Posada San Francisco y Posada San Javier. Se repiten con los de 4.2 cada tres meses.

Lista original (29):

Hotel & Spa Hacienda Tres Vidas · Hotel Boutique Bello Atardecer · Hotel Boutique Casa Grande · Hotel Boutique La Granja · Hotel Bugambilias Rooms · Hotel Casa Jasave · Hotel Casa de Vino · Hotel El Mirador · Hotel Elohim · Hotel La Plaza de Tequisquiapan · Hotel La Querencia · Hotel La Rinconada · Hotel Los Mezquites · Hotel Quinta Tequisquiapan · Hotel Real de San José · Hotel Real de TX · Hotel Río Tequisquiapan · Hotel San Carlos · Hotel Sol y Fiesta · Hotel St. George Spa & Temazcal · Hotel Villa Antigua · Hotel Villas Tequisquiapan · La Casona Tequisquiapan Hotel & Spa · Posada San Francisco · Posada San Javier · Posada del Virrey · Quinta Los Vela · Salterra Glamping · Villas Amalur.


### 4.2 Prioridad 2: los 19 alojamientos sin ninguna plataforma

Ya se buscaron el 29 nov en Expedia, Hoteles.com, Agoda, Trip.com, Vrbo y Airbnb sin resultado ([`../../datos/hospedaje-plataformas-2026-11.md`](../../datos/hospedaje-plataformas-2026-11.md)). Volver a buscar cada tres meses: los hoteles se dan de alta en Expedia sin avisar. Lista: Arantia, Bungalows Tequisquiapan, Cabañas Gil, Chalets Media Luna, Villa Campestre, Hotel Asunción, Regalo del Alma, Casa Frida, El Arrullo, El Pedregal, Las Delicias, Neptuno, La Toscana, Posada Siete Soles, Posada de Don Juan, Quinta Cobos TX, Rancho Los Venados, Suites Poza Real y Villa Bugambilia.

### 4.3 Prioridad 3: completar los que tienen una marca y no la otra — al día

Toda ficha de Expedia existe también en Hoteles.com (mismo inventario). Al 29 nov 2026 los 28 tienen las dos. Para sacar una de la otra, ver 5.1.

### 4.4 Hoteles que no están en el panel

[`../../datos/hospedaje-altas-propuestas-2026-11-29.md`](../../datos/hospedaje-altas-propuestas-2026-11-29.md): Gran Misiones (está en Expedia), Maridelfi, La Herencia, Casa Martha y El Patio. En la lista de Expedia del pueblo (29 nov) también salieron Maridelfi (`h133901681`), La Herencia (`h31926903`) y **Hotel Casa Blanca Tequisquiapan** (`h5374065`), que no está en esa lista de propuestas. Si el dueño aprueba darlos de alta, se cargan con su ficha de Expedia desde el primer día.

---

## 5. Cómo buscarlo y comprobarlo

### 5.1 Encontrar la ficha

1. En Google: `"<nombre del hotel>" Tequisquiapan site:expedia.mx` y lo mismo con `site:hoteles.com`. Si no sale, en `expedia.mx` buscar "Tequisquiapan" y recorrer la lista (filtro "Tipo de alojamiento" para cabañas y casas).
2. Expedia y Hoteles.com **bloquean a curl y WebFetch**: abrir la página en Chrome.
3. **Más rápido (29 nov 2026):** con una pestaña abierta en expedia.mx, el autocompletado da el id por nombre desde la consola: `fetch('/api/v4/typeahead/<nombre> Tequisquiapan?client=SearchForm&lob=HOTELS&locale=es_MX&siteid=27&regiontype=2047&maxresults=8&format=json')` → `sr[].hotelId`. Es difuso: confirmar siempre con la ficha.
4. **De una marca a la otra:** `https://www.hoteles.com/h<id de Expedia>.Informacion-Hotel` redirige a la ficha de Hoteles.com (`/ho<otro id>/…`), y `https://www.expedia.mx/h<id>.Informacion-Hotel` a la URL limpia de Expedia. Si la ficha ya no existe, redirige a la lista de hoteles de la ciudad.
5. La región de Tequisquiapan es `6051118` en Expedia, Hoteles.com (`/de851801/` en sus URLs) y Vrbo. La lista del pueblo (`Hotel-Search?regionId=6051118`) solo muestra lo disponible en las fechas que pone por defecto: no sirve para decir que un hotel no está.

### 5.2 Comprobar que es el mismo lugar

En la ficha, leer los **microdatos** (no hay JSON-LD del hotel): `[itemprop=name]`, `[itemprop=streetAddress]`, `[itemprop=latitude]`/`longitude` dentro del `itemtype` Hotel. Se pueden pedir con `fetch()` desde una pestaña de la misma marca y leer con `DOMParser`, unas 5 s por ficha (lanzarlo en segundo plano: la consola corta a los 45 s). **nombre y dirección (o teléfono) tienen que coincidir** con los del panel. Cuidado con:
- homónimos de otras ciudades (Querétaro capital, San Juan del Río, Ezequiel Montes);
- nombres comerciales nuevos (OHMS, Omenia): mismo lugar solo si la dirección coincide;
- fichas "no disponibles": si dice que ya no acepta reservas, no se carga.

Si no coincide, no se carga: **un enlace a la ficha equivocada es peor que no tener enlace**.

### 5.3 Limpiar la URL

| Marca | Forma limpia | Ejemplo |
|---|---|---|
| Expedia | `https://www.expedia.mx/<Ciudad>-Hoteles-<Nombre>.h<ID>.Informacion-Hotel` | `https://www.expedia.mx/Queretaro-Hoteles-Matian-Hotel-Boutique.h33348580.Informacion-Hotel` |
| Hoteles.com | `https://www.hoteles.com/ho<ID>/<nombre>/` | `https://www.hoteles.com/ho1068154560/matian-hotel-boutique-tequisquiapan-mexico/` |
| Vrbo | `https://www.vrbo.com/<ID>` | — |

Sin nada después del `?` (fechas, `pwaThrottle`, `rfrr`, `semdtl`…): las fechas las pone `/go/`.

### 5.4 Cargarla

Un SQL en `database/` con fecha, como `database/databaseseed_plataformas_2026-11-29.sql`:

```sql
BEGIN;
INSERT INTO place_booking_links (place_id, platform, url, notes) VALUES
  ('<id del lugar>', 'expedia',   'https://www.expedia.mx/...h<ID>.Informacion-Hotel', 'Nombre y dirección coinciden (Chrome, <fecha>)'),
  ('<id del lugar>', 'hotelscom', 'https://www.hoteles.com/ho<ID>/<nombre>/',          'Nombre y dirección coinciden (Chrome, <fecha>)')
ON CONFLICT (place_id, platform) DO UPDATE SET url = EXCLUDED.url, notes = EXCLUDED.notes, checked_at = CURRENT_DATE;
COMMIT;
```

Pasos: respaldo (`pg_dump` a `/srv/tequis/backups/`), correr el SQL, y listo: la web lo toma del API en máximo 5 minutos, sin desplegar. También se puede cargar a mano en el panel (ficha del lugar → plataformas).

Anotar cada carga en [`../../datos/hospedaje-plataformas-2026-11.md`](../../datos/hospedaje-plataformas-2026-11.md).

### 5.5 Probar

`curl -s -o /dev/null -w "%{redirect_url}\n" "https://tequismagico.com/go/<id>/expedia?src=prueba&lang=es"` debe dar `https://expedia.com/affiliate?…landingPage=…&pubref=…`. (curl cuenta como robot: no ensucia "Clics y vistas").

---

## 6. Dónde más poner Expedia

| Qué | Dónde | Cómo | Comisión | Estado |
|---|---|---|---|---|
| Fichas de hospedaje | Botón "Reserva tu estancia" | `place_booking_links` (sección 4) | 4 % | ✅ En marcha |
| **Búsqueda de hoteles de Tequis** | `/lugares/hospedaje` y todas sus páginas por tipo (bloque "¿Buscas más opciones?", `MoreStays` en `components/StayNearby.tsx`), guía de Navidad ("Dónde dormir"). `/para-negocios` no | `/go/x/expedia-tequis` (expedia.mx) y `expedia-tequis-en` (expedia.com, para `/en`). Cubre a quien no encuentra su hotel en nuestra lista, y la ventana de 7 días cuenta cualquier reserva | 4 % | ✅ 29 nov 2026 |
| **Casas y cabañas (Vrbo)** | Mismo bloque de hospedaje; en `/lugares/hospedaje/cabanas` va primero. **No** en la guía "en familia": tiene una sección de viñedos | `/go/x/vrbo-tequis` → búsqueda de Vrbo en Tequisquiapan (56 casas el 29 nov). Muchas casas de Tequis solo están en Vrbo o Airbnb | 2 % | ✅ 29 nov 2026 |
| **Renta de autos** | `/traslados`, `/traslados/queretaro`, `/moverse`, `/distancias` | `/go/x/expedia-autos-qro` (`carsearch?locn=QRO`, abre con fechas por defecto) y `-mex` (CDMX), como enlace "O compara autos en Expedia" debajo de Discover Cars, que sigue pendiente en CJ | 1.5 % | ✅ 29 nov 2026 |
| Actividades | `/tours` | Solo si Expedia tiene algo que no esté en GetYourGuide o Civitatis (su globo de Tequis estaba "no disponible" el 28 nov) | 4 % | ⬜ Revisar cada tres meses |
| Paquetes (vuelo + hotel) | `/en/transfers`, guía práctica en inglés | Para el visitante de EE. UU. que vuela a Querétaro | 2 % | Baja prioridad |
| **Travel Shop** (expedia.mx/shop/tequismagico) | Página nuestra dentro de Expedia, para compartir en redes | 5 colecciones públicas (29 nov 2026), armadas con nuestras páginas por tipo y solo con los 22 hoteles que tienen `content_verified` y Expedia: *Hoteles en el centro de Tequis* (12), *Hoteles románticos en Tequis* (5), *Hoteles con spa en Tequis* (7), *Hoteles para ir en familia* (10) y *Con alberca, fuera del centro* (10). Cada hotel lleva su `short_description` del panel, sin inventar nada. Expedia pide además 5 videos. Se edita en expedia.mx con la sesión del Creator Hub, **que inicia el dueño**. Límites: nombre de colección ≤ 32 caracteres, descripción ≤ 250, descripción de hotel obligatoria (≤ 400). Al confirmar un hotel nuevo, agregarlo a sus colecciones | 4 % | ✅ Colecciones · ⬜ Videos |
| Widget de búsqueda | — | Es JavaScript de Expedia dentro de nuestra página: pesa, pone cookies y choca con el diseño. **No**, salvo que se mida que vende | — | Descartado por ahora |

`'expedia'`, `'hotelscom'` y `'vrbo'` ya están en `AFFILIATE_PLATFORMS` (`web/lib/go.ts`): llevan `rel="sponsored"` y el aviso de afiliado. Las guías también muestran el aviso cuando un hotel de la lista tiene botón con afiliado (antes solo lo hacían con los `links`). **Nunca** junto a contenido de vino o bares (la regla de Booking se aplica igual).

---

## 7. Medir

- **Panel de Expedia → Performance:** clics, reservas, viajes completados y comisión por marca, con 1–2 días de retraso. El botón **Download** baja el detalle; la columna `publisher_reference` es nuestro `pubref` (qué ficha, qué página, qué idioma).
- **Nuestro panel → Clics y vistas** (`/admin/clics`): clics por canal (`expedia`, `hotelscom`) y por página de origen. Cruzar con el reporte de Expedia por `pubref` una vez al mes.
- **Qué mirar cada mes:**
  1. Clics a Expedia contra reservas: si hay clics y nada de reservas en dos meses, revisar que los enlaces lleguen bien (sección 5.5).
  2. Qué páginas mandan las reservas (`pubref`): darle más visibilidad a esas.
  3. Hoteles con muchas vistas y sin Expedia: buscarlos primero.
- **Entrar al panel al menos una vez al mes** (regla general de afiliados: algunos programas desactivan cuentas sin movimiento).

---

## 8. Reglas de sus condiciones (Program terms, 29 nov 2026)

- No ocultar la URL de origen ni la IP (nuestro `/go/` conserva el origen: `Referrer-Policy: strict-origin-when-cross-origin`).
- No meter contenido ni anuncios en los sitios de Expedia (barras, pop-ups).
- El aviso de privacidad debe explicar qué hacen los anunciantes con los datos: hecho.
- No se encontró ninguna restricción sobre alcohol, pero se mantiene la de Booking en las mismas páginas.
- Enlaces de afiliado solo en nuestro sitio y en la app (regla general de [`README.md`](README.md)); en redes, se enlaza a nuestra ficha.

---

## 9. Lista de pendientes

- [x] Cuenta y banco (29 nov 2026).
- [x] Plantillas de Expedia y Hoteles.com en el panel, probadas con fechas.
- [x] 9 alojamientos con Expedia u Hoteles.com.
- [x] Expedia y Hoteles.com de los 29 que solo tenían Booking: 20 cargados, 9 no están (4.1). 29 nov 2026.
- [x] Completar la marca que falte (4.3): los 28 tienen las dos.
- [x] `/go/x/expedia-tequis` en `/lugares/hospedaje` (y por tipo) y la guía de Navidad.
- [x] Plantilla de Vrbo y `/go/x/vrbo-tequis` en hospedaje (primero en cabañas).
- [x] Autos de Expedia como respaldo de Discover Cars en las páginas de transporte.
- [ ] Repetir la búsqueda de los 9 de 4.1 junto con los 19 de 4.2 (febrero de 2027).
- [x] Travel Shop creada: expedia.mx/shop/tequismagico (29 nov 2026).
- [x] Travel Shop con 5 colecciones de hoteles confirmados (29 nov 2026).
- [x] Compartir la Travel Shop en el Instagram y el Facebook de Tequis Mágico: publicada el 29 nov 2026 por API (tarjeta de marca + texto con #ad; bitácora en `../redes-sociales-meta.md`). Enlace en la bio de Instagram como "Hoteles en Expedia": falta agregarle "#ad" al título desde el celular.
- [ ] Videos para la Travel Shop (Expedia pide 5).
- [ ] Proponer el alta de Hotel Casa Blanca Tequisquiapan (4.4), con las reglas de siempre.
- [ ] Revisar actividades de Expedia en Tequis (cada tres meses).
- [ ] Repetir la búsqueda de los 19 sin plataforma (cada tres meses; siguiente: febrero de 2027).
- [ ] Revisar Performance a fines de diciembre de 2026.
