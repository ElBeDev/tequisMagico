# Alojamientos en las plataformas que no están en el panel (29 nov 2026)

Parte 2 de la revisión de plataformas ([`hospedaje-plataformas-2026-11.md`](hospedaje-plataformas-2026-11.md)). Son alojamientos que aparecen en Booking (y otras plataformas) con dirección en Tequisquiapan y que no están activos en el panel.

**Aplicada el 1 dic 2026** (el dueño aprobó todo): 5 altas (Maridelfi, Gran Misiones, La Herencia, Casa Martha, El Patio; Gran Misiones se dio de baja el mismo día por no tener nada propio en línea) y 2 reactivaciones (Villa 12, Casa Pahpaqui), en `database/databaseseed_hospedaje_booking_2026-12-01.sql`. Hotel El Patio: se revisó en Booking que no es hotel de paso. Los "No recomendados" siguen sin alta. Estado al día: [`../negocio/afiliados/booking-inventario.md`](../negocio/afiliados/booking-inventario.md).

## Reglas que se aplicaron

- **Dos fuentes independientes** para dar de alta (CLAUDE.md y [`denue-2026-11.md`](denue-2026-11.md)). Las plataformas cuentan como **una sola** fuente: Booking y Agoda son del mismo grupo, y Expedia y Hotels.com son de Expedia Group. Ninguna confirma por sí sola que el negocio exista: la ficha la sube el propio negocio. La otra fuente puede ser la web propia, sus redes oficiales, el DENUE o Turismo (tequis.travel y el [Directorio Tequisquiapan 2025](https://tequis.travel/wp-content/uploads/2025/10/Directorio-Tequisquiapan-2025.pdf), que juntos son una).
- Toda alta nueva entra con `content_verified = false`.
- **Fotos:** ninguna de las plataformas. Sin web ni redes oficiales, el lugar se queda con la foto genérica de Commons.
- Alberca y mascotas, solo si una fuente lo dice. Se anota cuál.
- Se comprobó en el Chrome del dueño el 29 nov 2026: búsqueda de Booking de Tequisquiapan (69 alojamientos), cada ficha abierta y leída (nombre, dirección, reseñas, servicios, política de mascotas) y la fecha de los comentarios más recientes. Expedia, Hotels.com, Trip.com y Agoda, igual, salvo donde se dice.
- El DENUE sale de nuestra copia: [`denue-tequisquiapan-turismo-2026-11.csv`](denue-tequisquiapan-turismo-2026-11.csv) (por su `id_denue`). Lo de Turismo, de [`investigacion-hospedaje-2026-11.md`](investigacion-hospedaje-2026-11.md).

## Resumen

| Alojamiento | Fuentes independientes | ¿Alta? |
|---|---|---|
| Hotel Maridelfi | Plataformas + DENUE + Turismo | **Sí** |
| Gran Misiones Tequisquiapan | Plataformas (no Booking) + DENUE + Turismo | **Sí** |
| Hotel Boutique La Herencia | Plataformas + Turismo (PDF 2025) | **Sí** |
| Casa Martha hotel boutique | Plataformas + Turismo (PDF 2025) | **Sí** |
| Hotel El Patio | Plataformas + DENUE + Turismo | **Sí, después de una duda** (¿hotel de paso?) |
| Hotel Villa 12 TX | Plataformas + DENUE + su Facebook | **Reactivar** (ya está en el panel, dado de baja el 19 nov) |
| Casa Pahpaqui | Plataformas + DENUE + Turismo + su Facebook | **Reactivar** (igual) |
| Hotel Spa Hacienda Real la Nogalera | Plataformas + web propia + Turismo | **No** en Tequisquiapan: está en Ezequiel Montes |
| Posada Terra Santa | Solo plataformas | **No todavía** |
| Villas Premier | Solo plataformas | **No todavía** |
| Casa Love Us / Love us | Solo plataformas | **No todavía** |
| Casa Gloria Tequisquiapan | Solo plataformas | **No todavía** |
| Hospedaje El Mezquite | Solo plataformas | **No todavía** |

**Recomiendo 5 altas nuevas y 2 reactivaciones.**

## Recomendados

### Hotel Maridelfi
- **Fuente 1 (plataformas):**
  - Booking: https://www.booking.com/hotel/mx/maridelfi.html · "Hotel Maridelfi" · Independencia 5 edificio, 76750. 141 reseñas (8.7); la más reciente, 31 oct 2026.
  - Expedia: https://www.expedia.mx/Queretaro-Hoteles-Hotel-Maridelfi-Restaurante-Bar.h133901681.Informacion-Hotel · "Hotel Maridelfi Restaurante & Bar" · Andador Independencia No. 3. 7 reseñas.
  - Agoda: https://www.agoda.com/es-mx/hotel-maridelfi/hotel/tequisquiapan-mx.html (de la lista de Agoda del pueblo; la ficha no se abrió).
- **Fuente 2 (DENUE):** dos filas: id 6381445 (Calle Juárez Oriente 3, tel. 55 4135 1248, web hotelmaridelfi.com, alta 2010) e id 12288898 (alta abr 2026, tel. 427 191 3295).
- **Fuente 3 (Turismo):** [tequis.travel](https://tequis.travel/hotel-restaurante-maridelfi/): Andador Independencia 3; tels. 414 273 0052 y 427 191 3295; 36 habitaciones. El PDF 2025 lo marcaba "en remodelación".
- **Datos para la ficha:** hotel. Dirección: Andador Independencia 3, Centro (Booking dice "Independencia 5 edificio"; Expedia, el DENUE y Turismo dicen 3). Teléfonos: 414 273 0052 y 427 191 3295. Web: no tiene (hotelmaridelfi.com está estacionada). Redes: no encontré.
- **Alberca:** sí. Booking: "piscina al aire libre"; tequis.travel: "alberca climatizada".
- **Mascotas:** no (Booking: "No se admiten"). Booking pide 18 años para hacer el check-in.
- **Por qué sí:** la duda de 2026 era si había reabierto tras la remodelación. Las reseñas de Booking de septiembre y octubre de 2026 y la fila nueva del DENUE dicen que sí.

### Gran Misiones Tequisquiapan
- **Fuente 1 (plataformas):** **no está en Booking** (no sale en la búsqueda del pueblo).
  - Expedia: https://www.expedia.mx/Queretaro-Hoteles-Gran-Misiones-Tequisquiapan.h65353207.Informacion-Hotel · 17 Guillermo Prieto, Centro. 57 reseñas.
  - Hotels.com: https://www.hoteles.com/ho2092302624/gran-misiones-tequisquiapan-tequisquiapan-mexico/ · misma dirección.
  - Trip.com: https://www.trip.com/hotels/tequisquiapan-hotel-detail-71766482/gran-misiones-tequisquiapan/ · Guillermo Prieto 17, Centro. 21 reseñas.
  - Agoda: https://www.agoda.com/es-mx/gran-misiones-tequisquiapan/hotel/tequisquiapan-mx.html (de la lista de Agoda; la ficha no se abrió).
- **Fuente 2 (DENUE):** id 11386466, "Hotel Gran Misioenes Tequisiquapan" (así, con erratas), Calle Guillermo Prieto 17, Centro, hotelgranmisionestx@gmail.com, alta nov 2024.
- **Fuente 3 (Turismo):** tequis.travel y el PDF 2025 (Guillermo Prieto 17; dan dos teléfonos distintos: 414 273 2017 y 414 104 9085).
- **Datos para la ficha:** hotel. Guillermo Prieto 17, Centro. Teléfono: sin confirmar cuál de los dos. Correo: hotelgranmisionestx@gmail.com. Web y redes: no encontré.
- **Alberca:** no lo confirmé en una ficha abierta. **Mascotas:** no (Expedia y Trip.com).
- **Ojo:** sus calificaciones son bajas (alrededor de 6 de 10 en el buscador). No es para destacarlo.

### Hotel Boutique La Herencia
- **Fuente 1 (plataformas):**
  - Booking: https://www.booking.com/hotel/mx/boutique-la-herencia.html · Camino al Cerrito 45, 76755. 19 reseñas (9.2); la más reciente, 29 mar 2026.
  - Expedia: https://www.expedia.mx/Queretaro-Hoteles-Hotel-Boutique-La-Herencia.h31926903.Informacion-Hotel · "Norandino Rubio 45". Dice que cierra del 22 dic al 3 ene. 35 reseñas.
  - Hotels.com: https://www.hoteles.com/ho1022660896/hotel-boutique-la-herencia-tequisquiapan-mexico/ · Norandino Rubio 45.
  - Trip.com: https://www.trip.com/hotels/tequisquiapan-municipality-hotel-detail-10069789/hotel-boutique-la-herencia/ · Camino al Cerrito 45. 18 reseñas.
  - Agoda: https://www.agoda.com/es-mx/hotel-boutique-la-herencia/hotel/tequisquiapan-mx.html · Camino al Cerrito 45, 76755.
- **Fuente 2 (Turismo):** PDF 2025: "Noradino Rubio 45, Camino al Cerrito", tel. 55 7878 7332. Coincide con las dos direcciones de las plataformas.
- **Datos para la ficha:** hotel boutique. Noradino Rubio 45, Camino al Cerrito (Col. Santa Fe). Teléfono: 55 7878 7332 (Turismo). Web y redes: no encontré.
- **Alberca:** ninguna fuente comprobada lo dice. Booking menciona "bañera de hidromasaje". **Mascotas:** no (Booking y Expedia).
- **Ojo:** pocas reseñas y la última es de marzo de 2026. Abierto, pero con poco movimiento.

### Casa Martha hotel boutique
- **Fuente 1 (plataformas):**
  - Booking: https://www.booking.com/hotel/mx/casa-martha-tequisquiapan.html · 30 Nogal, 76750. 114 reseñas (9.4); la más reciente, 14 sep 2026.
  - Agoda: https://www.agoda.com/es-mx/casa-martha-hotel-boutique_2/hotel/tequisquiapan-mx.html (de la lista de Agoda; la ficha no se abrió).
- **Fuente 2 (Turismo):** PDF 2025: "Hotel Boutique Casa Martha", Nogal 30, Vista Hermosa, tel. 442 598 5258, Instagram casamarthahotel; en "Wedding destinations" sale como "Vinícola y jardín". (Su página de tequis.travel no sirve: tiene los datos del Hotel St. George.) Una nota de [queretaro.travel](https://queretaro.travel/lugares/the-best-hotels-to-stay-in-tequisquiapan/?lang=en) también lo lista en 30 Nogal.
- **Datos para la ficha:** hotel boutique. Nogal 30, Vista Hermosa. Teléfono: 442 598 5258. Instagram: casamarthahotel (**sin confirmar que sea la cuenta oficial**: revisarla antes de usar fotos).
- **Alberca:** ninguna fuente lo dice. **Mascotas:** no (Booking).

### Hotel El Patio
- **Fuente 1 (plataformas):**
  - Booking: https://www.booking.com/hotel/mx/el-patio-tequisquiapan.html · Benito Juárez Poniente 67, 76750. 62 reseñas (7.9); la más reciente, 27 oct 2026.
  - Expedia: https://www.expedia.mx/Queretaro-Hoteles-Hotel-El-Patio-Tequisquiapan.h57427186.Informacion-Hotel · 67 Av. Benito Juárez, Centro. 12 reseñas.
  - Hotels.com: https://www.hoteles.com/ho1838669952/hotel-el-patio-tequisquiapan-tequisquiapan-mexico/ · misma dirección.
  - Agoda: https://www.agoda.com/es-mx/hotel-el-patio/hotel/tequisquiapan-mx.html (de la lista de Agoda; la ficha no se abrió).
- **Fuente 2 (DENUE):** id 11805881, Calle Juárez Poniente 67, Centro, tel. 442 817 9804, web hotelelpatio.com.mx (hoy no resuelve), alta abr 2025.
- **Fuente 3 (Turismo):** tequis.travel (4 habitaciones, "a solo 2 cuadras de la plaza principal") y el PDF 2025.
- **Datos para la ficha:** hotel. Av. Juárez Poniente 67, Centro. Teléfono: 442 817 9804. Web: no funciona. Redes: no encontré.
- **Alberca:** ninguna fuente lo dice. **Mascotas:** no (Booking y Expedia).
- **La duda:** la web que daba Turismo se llamaba `hotel-el-patio-love-hotel.negocio.site`. Si es hotel de paso, no va en la guía. Booking lo presenta como hotel normal (recepción 24 h, habitaciones familiares). **Confirmarlo antes del alta.**

## Reactivar (ya están en el panel)

Se dieron de baja el 19 nov 2026 en `database/databasefix_sin_confirmar_2026-11-19.sql` porque sus redes no publicaban desde hace años y no se pudo confirmar que siguieran abiertos. Booking dice que sí operan.

### Hotel Villa 12 (id `5b02edf5-2c4c-5220-80ae-9da4ad103d45`)
- Booking: https://www.booking.com/hotel/mx/villa-12-tx.html · "Hotel Villa 12 TX" · Niños Héroes #63, Centro. 139 reseñas (7.6). Comentarios del 21 nov, 27 sep, 30 jul y 18 may 2026.
- Expedia: https://www.expedia.mx/Queretaro-Hoteles-Hotel-Villa-12-TX.h29673479.Informacion-Hotel · Niños Héroes No 63.
- Agoda: https://www.agoda.com/es-mx/hotel-villa-12-tx/hotel/tequisquiapan-mx.html (de la lista de Agoda).
- DENUE: id 8569813, Av. Niños Héroes 63, hotelvilla12tx@gmail.com.
- **Mascotas:** no (Booking). **Alberca:** ninguna fuente lo dice.
- Al reactivar, cargar su Booking en `place_booking_links`. Sigue con `content_verified = false` (no hay cuenta oficial activa).

### Casa Pahpaqui (id `215572ec-3cf7-5235-bab8-9dee7cf81267`)
- Booking: https://www.booking.com/hotel/mx/hostal-pahpaqui.html · "Casa Pahpaqui" · Paseo del Tepozán Norte 70, Barrio de los Tepetates. 167 reseñas. Comentarios del 19 nov, 26 oct, 6 oct y 26 ago 2026.
- Agoda: https://www.agoda.com/es-mx/hotel-casa-pahpaqui/hotel/tequisquiapan-mx.html (de la lista de Agoda).
- DENUE: id 9965807, "Posada Pahpaqui", Paseo del Tepozán Norte, tel. 442 704 6537.
- Al reactivar, cargar su Booking. Sigue con `content_verified = false`.

## No recomendados por ahora

### Hotel Spa Hacienda Real la Nogalera
- Expedia: https://www.expedia.mx/Queretaro-Hoteles-Hotel-Spa-Hacienda-Real-La-Nogalera.h41527160.Informacion-Hotel · "Carretera Tequisquiapan-Peña de Bernal", **Ezequiel Montes**. 9 reseñas.
- Hotels.com: https://www.hoteles.com/ho1329869120/hotel-spa-hacienda-real-la-nogalera-ezequiel-montes-mexico/ · Ezequiel Montes.
- **No está en Booking** (no sale en la búsqueda del pueblo).
- Web propia: haciendareallanogalera.com (en nov 2026 decía "Hotel spa en Tequisquiapan con restaurante, alberca"); hoy no resuelve. Turismo de Tequis lo lista.
- **Por qué no:** está en la comunidad Las Rosas, municipio de **Ezequiel Montes**, a unos 16 km. Solo si el sitio quiere una sección "fuera del municipio". Mascotas: no (Expedia).

### Posada Terra Santa
- Booking: https://www.booking.com/hotel/mx/posada-terra-santa.html · Emiliano Zapata 21, Col. Santa Fe, 76750. 132 reseñas (8.2). Comentarios del 20 y 17 nov 2026: **opera**.
- Agoda: https://www.agoda.com/es-mx/posada-terra-santa/hotel/tequisquiapan-mx.html (de la lista de Agoda).
- Hay un anuncio de Airbnb "Posada Terra Santa 6" que no se abrió.
- Alberca: sí (Booking: "piscina de temporada al aire libre"). Mascotas: no (Booking).
- **Por qué no:** no aparece en el DENUE, ni en Turismo, ni tiene web o redes que yo encontrara. Falta la segunda fuente. Es buen prospecto: opera, tiene muchas reseñas y no tiene presencia propia.

### Villas Premier
- Booking: https://www.booking.com/hotel/mx/villas-premier.html · Del Arroyo, calle Bella Montaña 7. 2 reseñas (ene 2026 y ene 2025). Villa con piscina; Booking dice "Mascotas: se admiten, gratis".
- **Por qué no:** solo plataformas, casi sin reseñas. Parece una casa en renta, no un hotel.

### Casa Love Us y Love us
- Booking: https://www.booking.com/hotel/mx/casa-love-us.html (Girasoles 373 Mz 60 Lt 06, 38 reseñas, 9.4) y https://www.booking.com/hotel/mx/love-us.html (Paseo del Girasol manzana 60 lote 6, 22 reseñas). **Es la misma dirección**: casi seguro un solo lugar con dos fichas.
- Expedia tiene "Casa Love Us" (h115627498) y "Love Us" (h115406417 y h114944135), vistas solo en el buscador.
- Ambas fichas de Booking: piscina al aire libre y "Mascotas: se admiten".
- **Por qué no:** solo plataformas. Sin DENUE, Turismo, web ni redes.

### Casa Gloria Tequisquiapan
- Booking: https://www.booking.com/hotel/mx/casa-gloria-tequisquiapan.html · 16 Olivo, 76799. 86 reseñas (8.9). Mascotas: se admiten (Booking).
- **No confundir con Hotel Asunción** (Olivo 12, en el panel).
- **Por qué no:** solo plataformas.

### Hospedaje El Mezquite
- Booking: https://www.booking.com/hotel/mx/el-mezquite.html · Carretera Tequisquiapan–Ezequiel Montes km 9. 37 reseñas (9.0). Piscina de temporada; mascotas: no (Booking).
- **Por qué no:** solo plataformas (el "El Mezquite" del DENUE es un bar en otra calle). Falta saber si el km 9 cae en Tequisquiapan o en Ezequiel Montes.

## Lo demás de la búsqueda de Booking

El resto de los 69 alojamientos de Booking son, o ya están en el panel, o casas y departamentos en renta con nombre de anuncio ("Casa Limones…", "Loft tinto", "Casa Media Luna en Tequisquiapan", "Granja Margarita", "Villa 25 La Rinconada"…). No se revisaron: no son negocios con nombre propio que una guía recomiende.

## Siguientes pasos

1. El dueño decide las altas y las reactivaciones.
2. Para cada alta: confirmar el teléfono (Gran Misiones tiene dos), buscar Facebook/Instagram oficial para las fotos, y cargar su Booking/Expedia en `place_booking_links`.
3. Hotel El Patio: confirmar que no es hotel de paso.
4. Posada Terra Santa: buscar una segunda fuente (DENUE con otro nombre, o su Facebook). Anotarlo en [`../negocio/prospectos-presencia-digital.md`](../negocio/prospectos-presencia-digital.md) si se da de alta.
