-- APLICADA el 17 dic 2026. Revisión de las 45 fichas activas con content_verified = false
-- (bitácora y método: docs/datos/sin-confirmar-revision-2026-12.md). Regla de siempre: se confirma con
-- cuenta o web oficial (teléfono, dirección o web iguales a los nuestros) **y** actividad en 2026.
-- La fecha de cada publicación se sacó del dato interno de Facebook (creation_time) o del código de la
-- publicación de Instagram, y se cotejó a la vista: el texto que muestra Facebook viene revuelto.
-- Respaldo antes: /root/respaldos/places-20261217-sin-confirmar.sql

-- La Luna Terraza: Facebook de K'puchinos activo (16 nov 2026), que ofrece eventos privados en "Terraza
-- Luna" y da el 414 273 2482, el nuestro. Web: kpuchinos.com.mx/la-luna-terraza.
UPDATE places SET content_verified = true, updated_at = now()
WHERE id = '057102bf-a338-5000-82fe-22626c5d4701';

-- Rincón Austriaco: Facebook activo (15 dic 2026), Carrizal #23 igual. Teléfono nuevo: 414 231 8482
-- (Facebook, Información → Teléfono); el 414-273-4615 no aparece en ninguna de sus cuentas. Horario de
-- su web (rinconaustriaco.com.mx): lunes a domingo de 8:00 a 18:00.
UPDATE places SET content_verified = true, phone_number = '414-231-8482',
  schedule_json = '{"lunes": "8:00–18:00", "martes": "8:00–18:00", "miércoles": "8:00–18:00", "jueves": "8:00–18:00", "viernes": "8:00–18:00", "sábado": "8:00–18:00", "domingo": "8:00–18:00"}'::jsonb,
  updated_at = now()
WHERE id = 'e66b34d7-deb5-5311-a85b-8bda92b195ba';

-- Cabañas Gil: Facebook activo (28 ene 2026), teléfono 55 2955 9421 y Miguel Hidalgo 19, Los Sabinos,
-- iguales. (La revisión del 19 nov la había dado por inactiva desde dic 2023: esa vez no se vio esta
-- publicación.)
UPDATE places SET content_verified = true, updated_at = now()
WHERE id = '0b38abb1-a765-5f4b-9249-5f1a9867702b';

-- Hotel El Mirador: Facebook activo (3 nov 2026), 414 226 9996 y Potrero Gavillero 4, iguales.
UPDATE places SET content_verified = true, updated_at = now()
WHERE id = 'b2cd923b-8be6-5bed-ad5c-1ee6ed0fd3d5';

-- Río 33: Instagram rio33.tequis activo (16 dic 2026), Niños Héroes 33 igual; la web del Hotel Río
-- (hotelesriotequisquiapan.com/es/restaurantes.html) da el 414 273 0015, el nuestro. Su Instagram dice
-- "Reserva al 414 280 2343"; no dice si es WhatsApp, así que no se carga.
UPDATE places SET content_verified = true,
  website = 'https://www.hotelesriotequisquiapan.com/es/restaurantes.html', updated_at = now()
WHERE id = '331a2612-cb19-520a-94f7-bf1c34ddaeaf';

-- Hotel St. George Spa & Temazcal: Instagram hotelst.george activo (jun 2026); su web hotelstgeorge.mx
-- volvió a responder y da Paseo de Media Luna #83 y el 442 786 9986, iguales.
UPDATE places SET content_verified = true, website = 'https://hotelstgeorge.mx', updated_at = now()
WHERE id = 'e73d6ed4-1d97-5557-b289-d5eb37c2cd69';

-- Segunda tanda (búsqueda web de cuentas nuevas, cotejada en Chrome).

-- Las Brasas y La Cantina: la web del Hotel La Plaza funciona otra vez (©2026) y las describe en
-- /restaurantes-en-tequisquiapan/: Las Brasas, cortes al carbón en la segunda planta, comida y cena todos
-- los días; La Cantina, abierta hasta las 2:00 los fines de semana. Mismo teléfono (414 273 0005).
UPDATE places SET content_verified = true, updated_at = now()
WHERE id IN ('76dc5010-db6f-50e0-bbd0-6fa4d7f4abe8', '68efb9fd-d998-5fe2-b4d1-3a82dead31c3');

-- El Atorón: Instagram restaurante_el_atoron1998 ("Atorón Tequis"), con Niños Héroes #49 y menú del día
-- casi diario (17 dic 2026). Su web restauranteelatoron.com.mx abre por http (por https falla el
-- certificado) y da el 414-273-3860, el nuestro.
UPDATE places SET content_verified = true,
  instagram_url = 'https://www.instagram.com/restaurante_el_atoron1998/', updated_at = now()
WHERE id = 'c7087927-0ce3-5e73-ba3c-11810f87aa05';

-- Capricho's: Facebook nuevo "Capricho's Jorge" (facebook.com/p/Caprichos-Jorge-61586946542300), con
-- "Juárez colonia centro #27" (nuestra dirección) y publicaciones del 13 nov y 15 dic 2026. Su web
-- (webnode, 2018) da el 414 109 9328, el nuestro; el Facebook da además el 414 280 2804 (no cargado).
UPDATE places SET content_verified = true,
  facebook_url = 'https://www.facebook.com/p/Caprichos-Jorge-61586946542300/', updated_at = now()
WHERE id = 'aa2d6bd0-5a75-5c87-8bc6-cd0dc2e32843';

-- Tercera tanda: hospedaje (búsqueda web de un agente, cotejada en Chrome y con curl).

-- Casa Pahpaqui: Instagram nuevo casapahpaqui ("Hotel inmersivo", slow living), con Paseo del Tepozán Norte
-- 70, Barrio de San Juan, igual al nuestro; publicaciones de oct y 8 nov 2026. Ojo: su descripción en el
-- sitio (hostal con literas) puede haber quedado vieja.
UPDATE places SET content_verified = true,
  instagram_url = 'https://www.instagram.com/casapahpaqui/', updated_at = now()
WHERE id = '215572ec-3cf7-5235-bab8-9dee7cf81267';

-- Hotel Elohim: TikTok @hotel_elohim con "Lucio Blanco #49, esquina Constitución, Col. Adolfo López
-- Mateos" en la biografía, igual al nuestro; videos del 18 nov al 17 dic 2026. (No hay columna para TikTok.)
UPDATE places SET content_verified = true, updated_at = now()
WHERE id = '88604a35-6895-5c5d-89df-f2011009d60d';

-- Posada San Francisco: web propia posada-sf.com, con "414 27 302 31" y Moctezuma 2, Centro (iguales) y
-- precios desde 2,400 pesos. Sin fecha de 2026: se agrega la web, pero no se confirma.
UPDATE places SET website = 'https://posada-sf.com', updated_at = now()
WHERE id = '05327264-455e-5fbb-96e6-9492f7cf0c4b';

-- Hotel El Pedregal: web propia en Wix (hotelelpedregal3.wixsite.com/hotel-el-pedregal), con Hacienda
-- Grande de La Asunción, Col. El Pedregal, y el 427-130-4343 (iguales). Sus redes publicaron por última vez
-- en dic 2025: se agrega la web, pero no se confirma.
UPDATE places SET website = 'https://hotelelpedregal3.wixsite.com/hotel-el-pedregal', updated_at = now()
WHERE id = '1f6a9890-b7d6-51c2-a948-a44262d6b891';

-- Decisiones del dueño (17 dic 2026).

-- Bajas (soft-delete; siguen en docs/negocio/prospectos-presencia-digital.md):
-- Asadero Ajúa: cerró; Birria Los Compadres ocupa el local desde ago 2025.
-- La Taberna Alemana: Google Maps "cerrado permanentemente"; nada desde feb 2024.
-- Alux Resto Café: borró su Facebook y su Instagram; Maps "cerrado temporalmente".
-- Hotel Casa Frida: Maps "cerrado temporalmente"; nada desde mar 2023.
UPDATE places SET is_active = false, updated_at = now()
WHERE id IN ('05b8540e-e5c6-5b03-83ef-5d7a770fac7d', '518a2985-d59e-58fe-85ef-168bc9bded15',
             '793e71e8-82a3-5e04-8767-231bbea49167', '18962096-51ee-5d88-8f20-e663684b2440');

-- Hotel Boutique La Herencia → Residencia La Herencia: su Facebook de siempre (facebook.com/hotellaherencia)
-- ahora lleva ese nombre, publicó el 19 ene 2026 y da el 55 8804 3636 (ya era su WhatsApp). Cambia el slug:
-- redirección hotel-boutique-la-herencia → residencia-la-herencia en web/lib/redirects.ts.
UPDATE places SET name = 'Residencia La Herencia', phone_number = '55-8804-3636',
  content_verified = true, updated_at = now()
WHERE id = 'b373a972-ed32-40d0-972d-679ce2ec93f3';

-- Residencia La Herencia: el anuncio de Airbnb que enlaza su Facebook (sección Enlaces). Es la casa entera
-- ("Casa para 14 con jardín privado y 5 recámaras", 4.5 con 4 evaluaciones) y no incluye la suite con jacuzzi.
INSERT INTO place_booking_links (place_id, platform, url, checked_at, notes)
VALUES ('b373a972-ed32-40d0-972d-679ce2ec93f3', 'airbnb', 'https://www.airbnb.mx/rooms/46491800', '2026-12-17',
  'Residencia La Herencia: su Facebook (hotellaherencia) enlaza este anuncio. Casa entera para 14, 5 recámaras, 17 dic 2026')
ON CONFLICT (place_id, platform) DO UPDATE SET url = EXCLUDED.url, checked_at = EXCLUDED.checked_at, notes = EXCLUDED.notes;

-- Residencia La Herencia: descripción de casa en renta (decisión del dueño, 17 dic 2026), con los datos del
-- anuncio de Airbnb (14 huéspedes, 5 recámaras, 8 camas, 5 baños; no incluye la suite con jacuzzi) y lo que
-- ya teníamos del jardín. Sin Jacuzzi en amenidades: no se renta con la casa. Se quita la fecha de cierre
-- del 22 dic al 3 ene, que era de su ficha de hotel en Booking.
UPDATE places SET
  short_description = 'Casa entera para 14 personas, con 5 recámaras y jardín, al sur del centro',
  full_description = 'Casa en renta en Noradino Rubio 45, sobre el Camino al Cerrito, a unos 1.9 km al sur de la Plaza Miguel Hidalgo. Se renta entera, para hasta 14 personas: 5 recámaras, 8 camas y 5 baños, con cocina equipada, comedor para 10, cantina, comedor al aire libre y fogata. Los edificios son de ladrillo y dan a un jardín con lavanda, cipreses y una fuente de cantera. La renta no incluye la suite con jacuzzi. Se reserva por Airbnb o por WhatsApp.',
  amenities = array_remove(amenities, 'Jacuzzi'), updated_at = now()
WHERE id = 'b373a972-ed32-40d0-972d-679ce2ec93f3';

-- Subcategoría nueva "Casa de renta" (decisión del dueño, 17 dic 2026): la casa se renta entera. Plural y
-- traducción en web/lib/data.ts, web/lib/i18n/data-en.ts y ModelsPlaceCategory.swift.
UPDATE places SET subcategory = 'Casa de renta', updated_at = now()
WHERE id = 'b373a972-ed32-40d0-972d-679ce2ec93f3';
