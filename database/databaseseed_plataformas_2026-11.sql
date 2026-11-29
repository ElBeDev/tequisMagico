-- Plataformas de reserva del hospedaje (fase 1 de monetización).
-- Fuente y comprobación: docs/datos/hospedaje-plataformas-2026-11.md. Cada URL de Booking se abrió el
-- 28 nov 2026 en el navegador: la página existe y su nombre y dirección coinciden con los nuestros.
-- Solo Booking (programa de afiliados solicitado) y Airbnb (sin afiliado, medido). Expedia y demás
-- se cargan cuando haya afiliado. Correr DESPUÉS de databasemigration_monetizacion_2026-11-28.sql.
-- 29 de Booking (St. George incluido: en Booking ya se llama Hotel Omenia) + 2 de Airbnb.
-- Se puede correr más de una vez (ON CONFLICT actualiza la URL y la nota).

BEGIN;

INSERT INTO place_booking_links (place_id, platform, url, checked_at, notes) VALUES
  ('e73d6ed4-1d97-5557-b289-d5eb37c2cd69', 'booking', 'https://www.booking.com/hotel/mx/saint-george-spa-amp-temazcal.html', '2026-11-28', 'Hotel St. George Spa & Temazcal: Booking muestra Hotel Omenia · La Media Luna 83. Cambio de nombre: en Expedia es la misma ficha (h66413390) con los dos nombres'),
  ('d037eb70-9408-54a8-bba2-07542234cd8d', 'booking', 'https://www.booking.com/hotel/mx/amp-spa-hacienda-tres-vidas.html', '2026-11-28', 'Hotel & Spa Hacienda Tres Vidas: Booking muestra HOTEL & SPA HACIENDA TRES VIDAS · Sor Juana Inés de la Cruz 74'),
  ('cb296b5a-def1-5475-b6c8-f795d656cea6', 'booking', 'https://www.booking.com/hotel/mx/bello-atardecer-boutique.html', '2026-11-28', 'Hotel Boutique Bello Atardecer: Booking muestra Bello atardecer - hotel boutique · Guillermo Prieto 4'),
  ('582272a9-fa5a-5e60-a55f-0101a74f9de7', 'booking', 'https://www.booking.com/hotel/mx/boutique-casa-grande-tequisquiapan.html', '2026-11-28', 'Hotel Boutique Casa Grande: Booking muestra Hotel Casa Grande · Calle Hidalgo 122'),
  ('25929153-27a1-526e-85d5-49d0720aea2e', 'booking', 'https://www.booking.com/hotel/mx/boutique-la-granja.html', '2026-11-28', 'Hotel Boutique La Granja: Booking muestra Hotel Boutique La Granja · Morelos 12'),
  ('875c0753-c911-5e22-800d-236c98b6ad6d', 'booking', 'https://www.booking.com/hotel/mx/bugambilias-rooms.html', '2026-11-28', 'Hotel Bugambilias Rooms: Booking muestra Casa Bugambilias Rooms · José María Arteaga 34B'),
  ('6e68052e-c976-56d0-83aa-268c86ffd514', 'booking', 'https://www.booking.com/hotel/mx/casa-jasave.html', '2026-11-28', 'Hotel Casa Jasave: Booking muestra Casa Jasave Hotel · Juárez 5'),
  ('3711e4c6-4ec7-515e-8620-d2c9de83e7dd', 'booking', 'https://www.booking.com/hotel/mx/casa-de-vino.html', '2026-11-28', 'Hotel Casa de Vino: Booking muestra Hotel Casa de Vino · Moctezuma 4'),
  ('b2cd923b-8be6-5bed-ad5c-1ee6ed0fd3d5', 'booking', 'https://www.booking.com/hotel/mx/el-mirador-tequisquiapan.html', '2026-11-28', 'Hotel El Mirador: Booking muestra Hotel El Mirador · Potrero Gavillero 4'),
  ('88604a35-6895-5c5d-89df-f2011009d60d', 'booking', 'https://www.booking.com/hotel/mx/elohim.html', '2026-11-28', 'Hotel Elohim: Booking muestra Hotel Elohim · Lucio Blanco 49'),
  ('cec87023-bc36-557a-ace4-ce6bc8c99525', 'booking', 'https://www.booking.com/hotel/mx/la-plaza-de-tequisquiapan.html', '2026-11-28', 'Hotel La Plaza de Tequisquiapan: Booking muestra Hotel La Plaza de Tequisquiapan · Av. Juárez 10'),
  ('ecf921b6-b379-5d72-8364-9837f4d95648', 'booking', 'https://www.booking.com/hotel/mx/la-querencia-tequisquiapan.html', '2026-11-28', 'Hotel La Querencia: Booking muestra Hotel La Querencia · Juárez Ote. s/n'),
  ('2d75097d-6da3-57a5-bb10-13a3e7a179cd', 'booking', 'https://www.booking.com/hotel/mx/la-rinconada.html', '2026-11-28', 'Hotel La Rinconada: Booking muestra Hotel La Rinconada Tequisquiapan · Av. Juárez 19'),
  ('5ddf88f6-24db-5d70-9020-8a2d4babef19', 'booking', 'https://www.booking.com/hotel/mx/los-mezquites-tequisquiapan.html', '2026-11-28', 'Hotel Los Mezquites: Booking muestra Hotel Los Mezquites · Centenario 12'),
  ('5abee0eb-9ae6-5412-9b1b-25877f6fda1c', 'booking', 'https://www.booking.com/hotel/mx/quinta-tequisquiapan.html', '2026-11-28', 'Hotel Quinta Tequisquiapan: Booking muestra Hotel Quinta Tequisquiapan · Nautha 21'),
  ('28336ab8-cfd3-5463-89b3-07bc16c46a14', 'booking', 'https://www.booking.com/hotel/mx/real-de-san-jose.html', '2026-11-28', 'Hotel Real de San José: Booking muestra Hotel Real de San José · Av. Juárez 113'),
  ('7e47a447-116f-54f4-b1e2-f94a7ecbff92', 'booking', 'https://www.booking.com/hotel/mx/real-de-tx.html', '2026-11-28', 'Hotel Real de TX: Booking muestra Hotel Real de TX · Potrero Salitrillo 89'),
  ('66903af1-5db3-55fd-a72a-570eed274001', 'booking', 'https://www.booking.com/hotel/mx/rio-tequisquiapan.html', '2026-11-28', 'Hotel Río Tequisquiapan: Booking muestra Hotel Río Tequisquiapan · Niños Héroes 33'),
  ('b8af5274-eaa2-51a2-95c7-f36bd866e8eb', 'booking', 'https://www.booking.com/hotel/mx/best-western-tequisquiapan.html', '2026-11-28', 'Hotel San Carlos: Booking muestra Hecthorny San Carlos Tequisquiapan, BW Signature Collection · H. Colegio Militar 7'),
  ('fbfe15e1-7c2e-5d2b-a5b0-0b17c476c36b', 'booking', 'https://www.booking.com/hotel/mx/sol-y-fiesta.html', '2026-11-28', 'Hotel Sol y Fiesta: Booking muestra Hotel Sol y Fiesta · H. Colegio Militar 4'),
  ('6c961a9d-8b84-5ee1-86b2-68419dedb3e8', 'booking', 'https://www.booking.com/hotel/mx/villa-antigua.html', '2026-11-28', 'Hotel Villa Antigua: Booking muestra Villa Antigua · Carr. San Juan del Río–Tequisquiapan km 11.5'),
  ('52a01acf-4e1e-509a-9f9a-443900dbe952', 'booking', 'https://www.booking.com/hotel/mx/villas-tequisquipan.html', '2026-11-28', 'Hotel Villas Tequisquiapan: Booking muestra Villas Tequisquipan · Francisco I. Madero 71'),
  ('dd13ffbd-dd3e-5e11-964a-229b43f59c34', 'booking', 'https://www.booking.com/hotel/mx/la-casona-tequis.html', '2026-11-28', 'La Casona Tequisquiapan Hotel & Spa: Booking muestra La Casona Tequisquiapan Hotel & Spa · Antiguo Camino al Sauz 55'),
  ('05327264-455e-5fbb-96e6-9492f7cf0c4b', 'booking', 'https://www.booking.com/hotel/mx/posada-san-francisco-tequisquiapan.html', '2026-11-28', 'Posada San Francisco: Booking muestra Posada San Francisco · Moctezuma 2'),
  ('a4ab2745-6bca-5f97-8a7d-65a12beba213', 'booking', 'https://www.booking.com/hotel/mx/posada-san-javier-tequisquiapan.html', '2026-11-28', 'Posada San Javier: Booking muestra Posada San Javier · Morelos 63'),
  ('69d3c36a-2770-560e-b894-daf5e19999a2', 'booking', 'https://www.booking.com/hotel/mx/posada-del-virrey-tequisquiapan.html', '2026-11-28', 'Posada del Virrey: Booking muestra Posada del Virrey · Guillermo Prieto 9'),
  ('47a75d2a-c508-58eb-9200-5d34a46b7288', 'booking', 'https://www.booking.com/hotel/mx/quinta-los-vela.html', '2026-11-28', 'Quinta Los Vela: Booking muestra Quinta Los Vela · Nautha 7'),
  ('3bf54533-2d98-57f9-ad69-b5edcdf12329', 'booking', 'https://www.booking.com/hotel/mx/salterra-glamping.html', '2026-11-28', 'Salterra Glamping: Booking muestra Salterra Glamping · Carretera 200 Querétaro–Tequisquiapan'),
  ('9d817ec8-598c-5dd2-ae41-a019800efd3f', 'booking', 'https://www.booking.com/hotel/mx/villas-amalu.html', '2026-11-28', 'Villas Amalur: Booking muestra Villas Amalur · Vicente Suárez 28'),
  ('911f7247-5fee-5e4a-93fb-7c572dbf6c76', 'airbnb', 'https://www.airbnb.mx/rooms/44568988', '2026-11-28', 'La Casona de San Juanito: Su propia web enlaza este anuncio'),
  ('9d817ec8-598c-5dd2-ae41-a019800efd3f', 'airbnb', 'https://www.airbnb.mx/rooms/42231311', '2026-11-28', 'Villas Amalur: Anfitrión: Villas Amalur')
ON CONFLICT (place_id, platform) DO UPDATE SET url = EXCLUDED.url, notes = EXCLUDED.notes, checked_at = EXCLUDED.checked_at;

COMMIT;
