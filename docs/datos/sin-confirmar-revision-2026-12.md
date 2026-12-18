# Revisión de las fichas sin confirmar (17 dic 2026)

Pedido del dueño (17 dic 2026): "búscale bien esas que faltan". Son las **45 fichas activas con `content_verified = false`**. El 17 dic se había revisado solo el texto de algunas páginas de Facebook, y Facebook revuelve las fechas de las publicaciones en el texto. Esta revisión se hizo bien, una por una. Cambios en la base: [`database/databasefix_sin_confirmar_revision_2026-12-17.sql`](../../database/databasefix_sin_confirmar_revision_2026-12-17.sql).

## Método

1. **Fecha real de la última publicación:**
   - En **Facebook**, del dato interno `creation_time` que trae la página (los `<script>` de la página cargada, con la sesión iniciada en Chrome), cotejado a la vista en las dudosas. Coincidió en todas las que se cotejaron.
   - En **Instagram**, del código de cada publicación (`/p/<código>`): los primeros caracteres codifican la fecha (id >> 23 + 1314220021721 ms). Se toman las 6 primeras de la cuadrícula y se usa la más reciente, porque las fijadas pueden ser viejas.
   - **Ojo:** una publicación compartida de otra cuenta no cuenta como actividad propia (pasó con el Museo del Queso y el Vino), ni el contenido ajeno al negocio (Artesanías La Línea).
2. **Datos:** teléfono y dirección de la sección "Información" de Facebook o de la biografía de Instagram, y de la web si la tiene. Se comparan con la base.
3. **Se confirma** (`content_verified = true`) solo con cuenta o web oficial **y** actividad en 2026, como en la revisión de hoteles del 19 nov. Si el teléfono cambió, se pone el de su cuenta oficial.
4. Las que no tienen nada en 2026: búsqueda web de cuentas o webs nuevas, o de que cerraron (dos agentes en paralelo, cotejado después en Chrome).
5. **Bajas y renombres no los decido solo:** van en "Para decidir".

## Resultados

Leyenda: ✅ confirmada · ⏸ sigue sin confirmar (con la fecha de su última señal propia) · ❓ para decidir.

### Gastronomía y compras

| Ficha | Estado | Notas |
|---|---|---|
| La Luna Terraza | ✅ | Facebook de K'puchinos, 16 nov 2026; 414 273 2482 igual |
| Rincón Austriaco | ✅ | Facebook 15 dic 2026; dirección igual; **teléfono corregido a 414 231 8482**; horario de su web (lun–dom 8–18) |
| Río 33 | ✅ | Instagram 16 dic 2026; la web del Hotel Río da el 414 273 0015, igual. Reservas por Instagram al 414 280 2343 (no cargado: no dice si es WhatsApp) |
| Artesanías La Línea | ❓ | Su Facebook publica (4 dic 2026), pero contenido religioso ajeno a la tienda, y da el 414 273 2443 (nosotros: 414-231-7942). ¿Cuenta comprometida? |
| Museo del Queso y el Vino | ⏸ | Lo de nov 2026 son publicaciones compartidas de Tierra de Alonso; las suyas son de ene–feb 2023. Facebook sin teléfono; un cliente comenta que no contestan. **Nuestro 414 273 6485 es el de la Finca VAI en Colón** (quesosvai.com/contacto.html); la página vieja del museo en quesosvai.com (©2018) daba Salvador Michaus #3 y ya da 404. Google Maps lo da abierto |
| Gorditas Las Crucitas | ⏸ sep 2025 | Teléfono y dirección iguales. Aviso de jul 2025: abre viernes a lunes de 9:00 a 14:30, cierra martes a jueves |
| Pizzas Don Rigo | ⏸ sep 2025 | Una sola publicación (pizza móvil "El Tejocote", WhatsApp 414 119 9686) |
| Casa Rafaela | ⏸ sep 2025 | Instagram abr 2025. Su Facebook dice Juárez Oriente **#8**; nosotros y su Instagram, #5 |
| Pozolería Kauil | ⏸ mar 2025 | Hay además un Instagram oficial (`pozoleria_kauil`, Guillermo Prieto #10 y 414 101 0796), también de mar 2025 |
| Asadero Ajúa | ❓ **cerró** | Instagram may 2025. Google Maps: "cerrado temporalmente". En el grupo de Facebook "Tequisquiapan venta y compra" (20 ago 2025), Birria Los Compadres respondió que ya ocupa el local y que el Ajúa cerró porque el dueño se enfermó |
| Dudi Coffee House | ⏸ dic 2023 | Su teléfono sale en grupos de Facebook de otras ciudades ofreciendo mudanzas: dudoso |
| La Taberna Alemana | ❓ **cerró** | Facebook e Instagram (Seckbach Haus) sin publicar desde feb 2024; Google Maps la marca "cerrado permanentemente"; su dominio no responde |
| Sabor a Mí | ⏸ 2022 | Instagram sep 2020 |
| El Atorón | ✅ | Instagram nuevo `restaurante_el_atoron1998`, Niños Héroes #49, menú del día casi diario (17 dic 2026). Su web abre por http (por https falla el certificado) y da nuestro teléfono |
| La Palapa Sensorial | ⏸ | Facebook 2019. Tiene web propia vieja (lapalapasensorial.weebly.com, con nuestro teléfono y dirección). Hay un Instagram nuevo (`palapa_reataurante`, oct 2026) sin teléfono ni dirección y con textos "Contenido de IA": no se puede decir que sea oficial |
| Casa del Artesano | ⏸ ago 2020 | La opera el **Municipio**: su Facebook (tequismpio) dio el 414 122 3695 (el nuestro) el 28 ene 2025. Maps y el Municipio la ponen en **Andador Morelos 10**, no en Morelos Sur 20: falta cotejar la dirección |
| Alux Resto Café | ❓ **posible cierre** | Su Facebook y su Instagram ya no existen; Google Maps: "cerrado temporalmente". Su web de Wix sigue arriba pero enlaza a esas cuentas borradas |
| Capricho's | ✅ | Facebook nuevo "Capricho's Jorge" con nuestra dirección (Juárez 27), 15 dic 2026. Da también el 414 280 2804 |
| Las Brasas y La Cantina | ✅ | La web del Hotel La Plaza volvió (©2026) y las describe; mismo teléfono |
| La Puerta | ⏸ | Nada propio en línea (sigue con fotos de TripAdvisor, excepción del 17 nov) |

### Hospedaje

| Ficha | Estado | Notas |
|---|---|---|
| Cabañas Gil | ✅ | Facebook 28 ene 2026; teléfono y dirección iguales |
| Hotel El Mirador | ✅ | Facebook 3 nov 2026; teléfono y dirección iguales |
| Hotel St. George Spa & Temazcal | ✅ | Instagram jun 2026; su web hotelstgeorge.mx volvió y da dirección y teléfono iguales |
| Hotel Boutique La Herencia | ❓ | Su Facebook de siempre (con reseñas de hace 9 años) ahora se llama **Residencia La Herencia**, publica el 19 ene 2026, enlaza a Airbnb y da el 55 8804 3636 (nosotros: 55-7878-7332). El código postal coincide, la calle no aparece. uhlalab.com es una agencia de publicidad |
| Casa Martha Hotel Boutique | ⏸ dic 2025 | Instagram y Facebook 2 dic 2025; teléfono igual. **Su dominio casamarthahotel.com venció** (ya no está registrado), aunque sus redes lo siguen enlazando |
| Hotel El Pedregal | ⏸ dic 2025 | **Web propia en Wix** (dirección y teléfono iguales): agregada a la ficha. Instagram `hotelpedregaltx` hasta el 10 dic 2025 |
| Posada San Javier | ⏸ oct 2025 | En TripAdvisor sale como "Capital O Posada San Javier" (OYO). Su Facebook da el WhatsApp +52 55 3184 5583 |
| Posada Siete Soles | ⏸ may 2025 | Instagram `posadasiete.soles` sin nada desde 2021 |
| Hotel Neptuno | ⏸ dic 2024 | Instagram `hotelneptuno_tequisquiapan` hasta el 30 dic 2024. El TikTok @hotelneptuno es de otro hotel, en Venezuela |
| Quinta Cobos TX | ⏸ ago 2024 | Google da el 414 273 1102 (nosotros: 414-101-1930) |
| Casa Pahpaqui | ✅ | **Instagram nuevo** `casapahpaqui` ("Hotel inmersivo", slow living), dirección igual, 8 nov 2026. Su descripción en el sitio (hostal con literas) puede estar vieja |
| Hotel Los Mezquites | ⏸ nov 2024 | Instagram `hotellosmezquites` hasta el 22 nov 2024. "Mezquites Tequis" (Facebook, oct 2026) es otro negocio, un jardín de eventos |
| Casa Geranios | ⏸ nov 2023 | |
| Posada de Don Juan | ⏸ 2022 | Facebook e Instagram |
| Hotel Elohim | ✅ | **TikTok** `@hotel_elohim` con nuestra dirección en la biografía, videos hasta el 17 dic 2026 |
| Hotel La Rinconada | ⏸ 2020 | **Está en venta** (EasyBroker, ago 2026, "actualmente en operación"). `hotellarinconada.com` no es suyo: es un sitio de un tercero registrado el 17 sep 2026 |
| Villas Amalur | ⏸ 2020 | Instagram `villasamalur` hasta mar 2021 |
| Hotel Villa 12 | ⏸ 2019 | Reactivado el 1 dic a propósito: Booking con reseñas de nov 2026 (`databaseseed_hospedaje_booking_2026-12-01.sql`). Opera |
| Gran Hotel Firenze | ❓ | El hotel se llamaba Villa Florencia. El Instagram `villaflorencia_tx` se llama "Gran Hotel Firenze" y publica en 2026 (bodas en "Hotel Villa Florencia" el 31 oct), pero su biografía habla de renta de mobiliario para eventos y no vi el teléfono. `hotelvillaflorenciatequisquiapan.com` es un sitio de un tercero (registrado el 18 sep 2026) |
| Posada San Francisco | ⏸ 2017 | **Web propia** posada-sf.com (teléfono y dirección iguales, precios desde $2,400): agregada a la ficha. Sin fecha de 2026 |
| Hotel Casa Jasave | ⏸ 2016 | Sus dominios casajasavehotel.com.mx y .net vencieron. Google da el 414 273 4032 (nosotros: 414-108-4034) |
| Hotel Casa Frida | ❓ | Facebook mar 2023; Google Maps: **"cerrado temporalmente"** |
| Chalets Media Luna | ⏸ | **Su Facebook ya no existe** ("este contenido no está disponible"). Google no lo marca cerrado |
| Hotel Boutique Regalo del Alma | ⏸ | `regalodelalma.com.mx` funciona con nuestros datos, pero el dominio se volvió a registrar el 19 feb 2026 con privacidad y es una copia del sitio de 2014: no se usa |

## Resultado

- **12 confirmadas** (`content_verified = true`): La Luna Terraza, Rincón Austriaco, Río 33, El Atorón, Capricho's, Las Brasas, La Cantina, Cabañas Gil, Hotel El Mirador, St. George, Casa Pahpaqui y Hotel Elohim. Quedan 33 sin confirmar.
- Datos corregidos o agregados: teléfono y horario de Rincón Austriaco; Instagram de El Atorón y de Casa Pahpaqui; Facebook nuevo de Capricho's; webs de Río 33, St. George, Posada San Francisco y El Pedregal.
- Las 33 restantes ya se indexan si tienen cuenta oficial y fotos propias (regla del 17 dic), con el aviso "llama antes de ir".

## Decidido por el dueño (17 dic 2026)

- **Dados de baja** (soft-delete, siguen en prospectos): Asadero Ajúa, La Taberna Alemana, Alux Resto Café y Hotel Casa Frida.
- **La Herencia confirmada** como **Residencia La Herencia**, con el teléfono 55 8804 3636; redirección `hotel-boutique-la-herencia` → `residencia-la-herencia`. Se le agregó el Airbnb que enlaza su Facebook (`airbnb.mx/rooms/46491800`): es la casa entera para 14 con 5 recámaras, sin la suite con jacuzzi. Descripción (es/en) reescrita como casa en renta y sin «Jacuzzi» en amenidades (sale de `/con-jacuzzi`); subcategoría nueva «Casa de renta» (plural y traducción en web y app).
- Tras esto: 146 lugares activos confirmados y 28 sin confirmar.

## Para decidir (dueño)

Puntos 1 y 2: resueltos arriba.


1. **Bajas probables** (la regla: el dueño decide):
   - **Asadero Ajúa:** cerró (otro negocio, Birria Los Compadres, ocupa el local desde ago 2025).
   - **La Taberna Alemana:** Google Maps la marca "cerrado permanentemente"; nada desde feb 2024.
   - **Alux Resto Café:** borró su Facebook y su Instagram; Maps la marca "cerrado temporalmente".
   - **Hotel Casa Frida:** Maps "cerrado temporalmente"; nada desde mar 2023.
2. **Hotel Boutique La Herencia → "Residencia La Herencia"**: ¿se renombra, se cambia el teléfono al 55 8804 3636 y se confirma? Ahora parece renta por Airbnb administrada por una agencia.
3. **Gran Hotel Firenze / Villa Florencia:** ¿el Instagram `villaflorencia_tx` es del hotel o de un negocio de eventos en el mismo lugar?
4. **Artesanías La Línea:** su Facebook publica contenido ajeno; ¿se quita el enlace de la ficha? (Radio Fórmula, 16 oct 2026, dice que el taller sigue tomando pedidos al 414 273 2443, que es el de su Facebook.)
5. **Teléfonos que no coinciden** (sin fuente propia para cambiarlos): Museo del Queso y el Vino (el nuestro es el de la Finca VAI), Casa del Artesano (dirección: ¿Andador Morelos 10?), Casa Jasave, Quinta Cobos, Hotel Los Mezquites.
