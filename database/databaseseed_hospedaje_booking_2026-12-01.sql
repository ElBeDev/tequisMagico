-- APLICADA el 2026-12-01 en la base del VPS, con respaldo previo en /root/respaldos/places-links-20261201.sql.
-- Altas, reactivaciones y enlaces de plataformas al aprobarse Booking (CJ, 1 dic 2026). Decisión del dueño
-- del sitio (1 dic 2026): "todo sí" a la propuesta de docs/datos/hospedaje-altas-propuestas-2026-11-29.md
-- y a que Hotel Villa Florencia y "Gran Hotel Firenze" (Booking, misma dirección) son el mismo hotel.
-- Inventario y método: docs/negocio/afiliados/booking-inventario.md.
--
-- Reglas: dos fuentes independientes (plataformas = una; DENUE; Turismo = tequis.travel + PDF 2025);
-- content_verified = false (ninguno tiene web ni redes oficiales activas); foto genérica de hospedaje de
-- Commons (nada de fotos de las plataformas); amenidades solo con dos fuentes; price_range ''.
-- Cada ficha de plataforma se abrió el 1 dic 2026 en el Chrome del dueño: nombre y coordenadas coinciden.
-- Coordenadas: las de la ficha de Booking o Expedia. Distancias a la Plaza Miguel Hidalgo en línea recta.
-- Inglés: web/lib/i18n/data-en.ts (PLACES_EN), por id. Redirección: web/lib/redirects.ts.

BEGIN;

-- =====================================================================================
-- 1. Hotel Villa Florencia → Gran Hotel Firenze (mismo hotel, Nautha 6)
-- =====================================================================================
-- Booking: gran-firenze-tequisquiapan1, "Gran Hotel Firenze", Nautha 6, Col. Centro, a 7 m de nuestro pin.
-- Expedia/Hoteles.com ya ligados siguen con la ficha "Hotel Villa Florencia" (h32702557), misma dirección.
-- El slug cambia (hotel-villa-florencia → gran-hotel-firenze): redirección en web/lib/redirects.ts.
UPDATE places SET
  name = $v$Gran Hotel Firenze$v$,
  full_description = $v$Hotel en la calle Nautha 6, en el centro, a unos 500 metros de la Plaza Miguel Hidalgo; también se le conoce como Hotel Villa Florencia. Su edificio de arcos da a una alberca rodeada de palmeras y jardines, donde se celebran bodas y eventos, y tiene restaurante propio, Le Marché. Figura en el directorio de hospedaje de Turismo municipal de 2025. No tiene web propia y su Facebook casi no se actualiza: confirma tarifas y servicios por teléfono antes de reservar.$v$,
  updated_at = NOW()
WHERE id = '70c6ecf0-77ee-52ee-af28-8be3d00b2fea';

INSERT INTO place_booking_links (place_id, platform, url, notes) VALUES
  ('70c6ecf0-77ee-52ee-af28-8be3d00b2fea', 'booking', 'https://www.booking.com/hotel/mx/gran-firenze-tequisquiapan1.html',
   'Booking muestra Gran Hotel Firenze · Nautha 6, Col. Centro (487 reseñas). Mismo hotel, decisión del dueño 1 dic 2026');

-- =====================================================================================
-- 2. Reactivaciones (dados de baja el 19 nov en databasefix_sin_confirmar_2026-11-19.sql)
-- =====================================================================================
-- Hotel Villa 12. Booking villa-12-tx (140 reseñas; comentarios de nov 2026), Expedia h29673479 (pin a 20 m),
-- DENUE 8569813 (Av. Niños Héroes 63, hotelvilla12tx@gmail.com). Opera; sus redes siguen sin actualizarse.
UPDATE places SET
  is_active = true,
  full_description = $v$Hotel en Niños Héroes 63, a unos 750 metros de la Plaza Miguel Hidalgo, en un edificio de varios pisos que se presenta como el más alto de la zona. Tiene habitaciones sencillas con TV de paga y una terraza con mirador sobre Tequisquiapan, donde se permite fumar. Sus redes no se actualizan desde 2019, pero en 2026 sigue recibiendo huéspedes: confirma tarifas y disponibilidad por teléfono antes de ir.$v$,
  updated_at = NOW()
WHERE id = '5b02edf5-2c4c-5220-80ae-9da4ad103d45';

INSERT INTO place_booking_links (place_id, platform, url, notes) VALUES
  ('5b02edf5-2c4c-5220-80ae-9da4ad103d45', 'booking', 'https://www.booking.com/hotel/mx/villa-12-tx.html',
   'Booking muestra Hotel Villa 12 TX · Niños Heroes #63, Colonia Centro (140 reseñas), 1 dic 2026'),
  ('5b02edf5-2c4c-5220-80ae-9da4ad103d45', 'expedia', 'https://www.expedia.mx/Queretaro-Hoteles-Hotel-Villa-12-TX.h29673479.Informacion-Hotel',
   'Expedia muestra Hotel Villa 12 TX · pin 20.518679,-99.897237, 1 dic 2026');

-- Casa Pahpaqui. Booking hostal-pahpaqui (167 reseñas; comentarios de nov 2026), DENUE 9965807 ("Posada
-- Pahpaqui", tel. 442 704 6537, el mismo de la base), Turismo y su Facebook. Opera.
UPDATE places SET
  is_active = true,
  full_description = $v$Hostal en Paseo del Tepozán Norte 70, en el Barrio de San Juan, a 1.5 km de la Plaza Miguel Hidalgo. Es una casa de dos pisos rodeada de jardín con árboles, una fuente de cantera y una alberca, con recámaras dobles y triples y un dormitorio con literas. En sus paquetes ha aceptado mascotas sin costo extra. Su Facebook no publica desde 2020, pero en 2026 sigue recibiendo huéspedes: confirma tarifas y servicios por WhatsApp antes de reservar.$v$,
  updated_at = NOW()
WHERE id = '215572ec-3cf7-5235-bab8-9dee7cf81267';

INSERT INTO place_booking_links (place_id, platform, url, notes) VALUES
  ('215572ec-3cf7-5235-bab8-9dee7cf81267', 'booking', 'https://www.booking.com/hotel/mx/hostal-pahpaqui.html',
   'Booking muestra Casa Pahpaqui · Paseo del Tepozan Norte 70, Barrio de los Tepetates (167 reseñas), 1 dic 2026');

-- =====================================================================================
-- 3. Altas nuevas (foto genérica de hospedaje, content_verified = false)
-- =====================================================================================

-- Hotel Maridelfi. Fuentes: plataformas (Booking maridelfi, 141 reseñas, oct 2026; Expedia h133901681
-- "Hotel Maridelfi Restaurante & Bar", Andador Independencia No. 3), DENUE 6381445 y 12288898 (alta abr 2026,
-- tel. 427 191 3295), Turismo (tequis.travel: Andador Independencia 3, tels. 414 273 0052 y 427 191 3295).
-- Alberca: Booking ("piscina al aire libre") y tequis.travel ("alberca climatizada"): se pone solo "Alberca".
-- hotelmaridelfi.com está estacionada: sin web. Pin de Expedia.
INSERT INTO places (id, name, category, subcategory, latitude, longitude, address, short_description, full_description, price_range, image_urls, thumbnail_url, phone_number, email, website, whatsapp_number, schedule_json, amenities, tags, content_verified)
VALUES ('39dcf998-df82-4172-8cd2-24766c88a971', $v$Hotel Maridelfi$v$, 'hospedaje', $v$Hotel$v$, 20.5229800, -99.8911100, $v$Andador Independencia 3, Centro$v$,
  $v$Hotel con alberca, restaurante y bar a media cuadra de la plaza$v$,
  $v$Hotel con restaurante y bar en el Andador Independencia 3, en el centro, a unos 75 metros de la Plaza Miguel Hidalgo. Tiene alberca. Figura en el directorio de hospedaje de Turismo municipal y en el censo de negocios del INEGI. No tiene web propia: confirma servicios y tarifas por teléfono antes de reservar.$v$,
  '', ARRAY[$v$https://upload.wikimedia.org/wikipedia/commons/8/8f/Tequis_Hotel_Pool_%284%29_-_Flickr_-_Carl_Campbell.jpg$v$]::text[],
  $v$https://upload.wikimedia.org/wikipedia/commons/8/8f/Tequis_Hotel_Pool_%284%29_-_Flickr_-_Carl_Campbell.jpg$v$, $v$427-191-3295$v$, NULL, NULL, NULL, NULL,
  ARRAY[$v$Alberca$v$]::text[], ARRAY[$v$Centro$v$]::text[], false);

-- Gran Misiones Tequisquiapan. Fuentes: plataformas (no está en Booking; Expedia h65353207 y Hoteles.com
-- ho2092302624, 17 Guillermo Prieto), DENUE 11386466 (Guillermo Prieto 17, hotelgranmisionestx@gmail.com),
-- Turismo (tequis.travel y PDF 2025, Guillermo Prieto 17). Teléfono: Turismo da dos distintos (414 273 2017
-- y 414 104 9085) y ninguno tiene segunda fuente: va sin teléfono, con el correo del DENUE. Pin de Expedia.
INSERT INTO places (id, name, category, subcategory, latitude, longitude, address, short_description, full_description, price_range, image_urls, thumbnail_url, phone_number, email, website, whatsapp_number, schedule_json, amenities, tags, content_verified)
VALUES ('1f37a261-deb5-46a5-9bf8-f01fd53c2604', $v$Gran Misiones Tequisquiapan$v$, 'hospedaje', $v$Hotel$v$, 20.5235620, -99.8926220, $v$Guillermo Prieto 17, Centro$v$,
  $v$Hotel en la calle Guillermo Prieto, a 150 m de la plaza$v$,
  $v$Hotel en Guillermo Prieto 17, en el centro, a unos 150 metros de la Plaza Miguel Hidalgo. Figura en el directorio de hospedaje de Turismo municipal y en el censo de negocios del INEGI. No tiene web propia: confirma servicios y tarifas por correo antes de reservar.$v$,
  '', ARRAY[$v$https://upload.wikimedia.org/wikipedia/commons/8/8f/Tequis_Hotel_Pool_%284%29_-_Flickr_-_Carl_Campbell.jpg$v$]::text[],
  $v$https://upload.wikimedia.org/wikipedia/commons/8/8f/Tequis_Hotel_Pool_%284%29_-_Flickr_-_Carl_Campbell.jpg$v$, NULL, $v$hotelgranmisionestx@gmail.com$v$, NULL, NULL, NULL,
  '{}'::text[], ARRAY[$v$Centro$v$]::text[], false);

-- Hotel Boutique La Herencia. Fuentes: plataformas (Booking boutique-la-herencia, Camino al Cerrito 45, 19
-- reseñas; Expedia h31926903 y Hoteles.com ho1022660896, "Norandino Rubio 45"; dice que cierra del 22 dic al
-- 3 ene), Turismo (PDF 2025: "Noradino Rubio 45, Camino al Cerrito", tel. 55 7878 7332). Pin de Booking/Expedia.
INSERT INTO places (id, name, category, subcategory, latitude, longitude, address, short_description, full_description, price_range, image_urls, thumbnail_url, phone_number, email, website, whatsapp_number, schedule_json, amenities, tags, content_verified)
VALUES ('b373a972-ed32-40d0-972d-679ce2ec93f3', $v$Hotel Boutique La Herencia$v$, 'hospedaje', $v$Hotel Boutique$v$, 20.5054420, -99.8921350, $v$Noradino Rubio 45, Camino al Cerrito$v$,
  $v$Hotel boutique en el Camino al Cerrito, al sur del centro$v$,
  $v$Hotel boutique en Noradino Rubio 45, sobre el Camino al Cerrito, a unos 1.9 km al sur de la Plaza Miguel Hidalgo. Figura en el directorio de hospedaje de Turismo municipal de 2025. Según su ficha en las plataformas de reserva, cierra del 22 de diciembre al 3 de enero. No tiene web propia: confirma servicios y tarifas por teléfono antes de reservar.$v$,
  '', ARRAY[$v$https://upload.wikimedia.org/wikipedia/commons/8/8f/Tequis_Hotel_Pool_%284%29_-_Flickr_-_Carl_Campbell.jpg$v$]::text[],
  $v$https://upload.wikimedia.org/wikipedia/commons/8/8f/Tequis_Hotel_Pool_%284%29_-_Flickr_-_Carl_Campbell.jpg$v$, $v$55-7878-7332$v$, NULL, NULL, NULL, NULL,
  '{}'::text[], '{}'::text[], false);

-- Casa Martha hotel boutique. Fuentes: plataformas (Booking casa-martha-tequisquiapan, 30 Nogal, 114 reseñas,
-- sep 2026), Turismo (PDF 2025: "Hotel Boutique Casa Martha", Nogal 30, Vista Hermosa, tel. 442 598 5258).
-- Su página de tequis.travel trae los datos de St. George: no se usa. Instagram casamarthahotel sin
-- confirmar como oficial: no se pone. Pin de Booking.
INSERT INTO places (id, name, category, subcategory, latitude, longitude, address, short_description, full_description, price_range, image_urls, thumbnail_url, phone_number, email, website, whatsapp_number, schedule_json, amenities, tags, content_verified)
VALUES ('935aaaa2-4130-4dc1-bee2-0488de54cbe5', $v$Casa Martha Hotel Boutique$v$, 'hospedaje', $v$Hotel Boutique$v$, 20.5192100, -99.8994000, $v$Nogal 30, Vista Hermosa$v$,
  $v$Hotel boutique en la colonia Vista Hermosa, a 900 m de la plaza$v$,
  $v$Hotel boutique en Nogal 30, en la colonia Vista Hermosa, a unos 900 metros de la Plaza Miguel Hidalgo. Figura en el directorio de hospedaje de Turismo municipal de 2025. No tiene web propia: confirma servicios y tarifas por teléfono antes de reservar.$v$,
  '', ARRAY[$v$https://upload.wikimedia.org/wikipedia/commons/8/8f/Tequis_Hotel_Pool_%284%29_-_Flickr_-_Carl_Campbell.jpg$v$]::text[],
  $v$https://upload.wikimedia.org/wikipedia/commons/8/8f/Tequis_Hotel_Pool_%284%29_-_Flickr_-_Carl_Campbell.jpg$v$, $v$442-598-5258$v$, NULL, NULL, NULL, NULL,
  '{}'::text[], '{}'::text[], false);

-- Hotel El Patio. Fuentes: plataformas (Booking el-patio-tequisquiapan, Benito Juárez Poniente 67, 62 reseñas,
-- oct 2026; Expedia h57427186 y Hoteles.com ho1838669952), DENUE 11805881 (Juárez Poniente 67, tel. 442 817
-- 9804; su web hotelelpatio.com.mx no resuelve), Turismo (tequis.travel: 4 habitaciones, a 2 cuadras de la
-- plaza). Duda de hotel de paso revisada el 1 dic 2026 en Booking: se presenta como hotel normal (recepción
-- 24 h, check-in 15-16 h, salida 10-12 h; los comentarios son de estancias de una noche o más). Pin de Expedia.
INSERT INTO places (id, name, category, subcategory, latitude, longitude, address, short_description, full_description, price_range, image_urls, thumbnail_url, phone_number, email, website, whatsapp_number, schedule_json, amenities, tags, content_verified)
VALUES ('3ab500d1-e9c5-487b-b4ae-f6644be8ccbb', $v$Hotel El Patio$v$, 'hospedaje', $v$Hotel$v$, 20.5226070, -99.8954930, $v$Av. Juárez Poniente 67, Centro$v$,
  $v$Hotel pequeño en Juárez Poniente, a 400 m de la plaza$v$,
  $v$Hotel pequeño en Av. Juárez Poniente 67, en el centro, a unos 400 metros de la Plaza Miguel Hidalgo. Figura en el directorio de hospedaje de Turismo municipal y en el censo de negocios del INEGI. No tiene web propia: confirma servicios y tarifas por teléfono antes de reservar.$v$,
  '', ARRAY[$v$https://upload.wikimedia.org/wikipedia/commons/8/8f/Tequis_Hotel_Pool_%284%29_-_Flickr_-_Carl_Campbell.jpg$v$]::text[],
  $v$https://upload.wikimedia.org/wikipedia/commons/8/8f/Tequis_Hotel_Pool_%284%29_-_Flickr_-_Carl_Campbell.jpg$v$, $v$442-817-9804$v$, NULL, NULL, NULL, NULL,
  '{}'::text[], ARRAY[$v$Centro$v$]::text[], false);

-- Plataformas de las altas (todas abiertas el 1 dic 2026; nombre y pin coinciden).
INSERT INTO place_booking_links (place_id, platform, url, notes) VALUES
  ('39dcf998-df82-4172-8cd2-24766c88a971', 'booking', 'https://www.booking.com/hotel/mx/maridelfi.html', 'Booking muestra Hotel Maridelfi · Independencia 5 edificio (141 reseñas), 1 dic 2026'),
  ('39dcf998-df82-4172-8cd2-24766c88a971', 'expedia', 'https://www.expedia.mx/Queretaro-Hoteles-Hotel-Maridelfi-Restaurante-Bar.h133901681.Informacion-Hotel', 'Expedia muestra Hotel Maridelfi Restaurante & Bar · pin 20.52298,-99.89111, 1 dic 2026'),
  ('1f37a261-deb5-46a5-9bf8-f01fd53c2604', 'expedia', 'https://www.expedia.mx/Queretaro-Hoteles-Gran-Misiones-Tequisquiapan.h65353207.Informacion-Hotel', 'Expedia muestra Gran Misiones Tequisquiapan · pin 20.523562,-99.892622, 1 dic 2026'),
  ('1f37a261-deb5-46a5-9bf8-f01fd53c2604', 'hotelscom', 'https://www.hoteles.com/ho2092302624/', 'Hoteles.com muestra Gran Misiones Tequisquiapan · pin 20.523562,-99.892622, 1 dic 2026'),
  ('b373a972-ed32-40d0-972d-679ce2ec93f3', 'booking', 'https://www.booking.com/hotel/mx/boutique-la-herencia.html', 'Booking muestra Hotel Boutique La Herencia · Camino al Cerrito 45 (19 reseñas), 1 dic 2026'),
  ('b373a972-ed32-40d0-972d-679ce2ec93f3', 'expedia', 'https://www.expedia.mx/Queretaro-Hoteles-Hotel-Boutique-La-Herencia.h31926903.Informacion-Hotel', 'Expedia muestra Hotel Boutique La Herencia · pin 20.505442,-99.892135, 1 dic 2026'),
  ('b373a972-ed32-40d0-972d-679ce2ec93f3', 'hotelscom', 'https://www.hoteles.com/ho1022660896/', 'Hoteles.com muestra Hotel Boutique La Herencia · pin 20.505442,-99.892135, 1 dic 2026'),
  ('935aaaa2-4130-4dc1-bee2-0488de54cbe5', 'booking', 'https://www.booking.com/hotel/mx/casa-martha-tequisquiapan.html', 'Booking muestra Casa Martha hotel boutique · 30 Nogal (114 reseñas), 1 dic 2026'),
  ('3ab500d1-e9c5-487b-b4ae-f6644be8ccbb', 'booking', 'https://www.booking.com/hotel/mx/el-patio-tequisquiapan.html', 'Booking muestra Hotel El Patio · Benito Juarez poniente #67 (62 reseñas), 1 dic 2026'),
  ('3ab500d1-e9c5-487b-b4ae-f6644be8ccbb', 'expedia', 'https://www.expedia.mx/Queretaro-Hoteles-Hotel-El-Patio-Tequisquiapan.h57427186.Informacion-Hotel', 'Expedia muestra Hotel El Patio Tequisquiapan · pin 20.522607,-99.895493, 1 dic 2026'),
  ('3ab500d1-e9c5-487b-b4ae-f6644be8ccbb', 'hotelscom', 'https://www.hoteles.com/ho1838669952/', 'Hoteles.com muestra Hotel El Patio Tequisquiapan · pin 20.522607,-99.895493, 1 dic 2026');

COMMIT;
