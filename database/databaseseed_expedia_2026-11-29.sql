-- Expedia y Hoteles.com de los alojamientos que solo tenían Booking (29 nov 2026).
-- Guía: docs/negocio/afiliados/expedia.md, sección 4.1. Registro: docs/datos/hospedaje-plataformas-2026-11.md.
-- Cada ficha se abrió el 29 nov 2026 en Chrome (expedia.mx y hoteles.com) y se leyeron sus microdatos
-- (nombre, calle y coordenadas): coinciden con los del panel. 20 alojamientos, 40 fichas. Los otros 9
-- (Bello Atardecer, Casa Grande, Bugambilias Rooms, Casa Jasave, Elohim, Los Mezquites, Real de TX,
-- Posada San Francisco y Posada San Javier) no están en Expedia ni en Hoteles.com.
-- Ambas marcas tienen afiliado (AFFILIATE_EXPEDIA, AFFILIATE_HOTELSCOM): cobran desde que se cargan.
-- Más los enlaces /go/x/ de Expedia (búsqueda de hoteles, Vrbo, autos).
-- Se puede correr más de una vez.

BEGIN;

INSERT INTO place_booking_links (place_id, platform, url, notes) VALUES
  -- Hotel & Spa Hacienda Tres Vidas (la ficha h15361740 ya no existe; esta es la nueva)
  ('d037eb70-9408-54a8-bba2-07542234cd8d', 'expedia', 'https://www.expedia.mx/Queretaro-Hoteles-Hacienda-Tres-Vidas-Hotel-Spa.h30318008.Informacion-Hotel', 'Expedia muestra Hacienda Tres Vidas Hotel & Spa · Sor Juana Inés de La Cruz #74 (Chrome, 29 nov 2026)'),
  ('d037eb70-9408-54a8-bba2-07542234cd8d', 'hotelscom', 'https://www.hoteles.com/ho971176256/hacienda-tres-vidas-hotel-spa-tequisquiapan-mexico/', 'Hoteles.com muestra Hacienda Tres Vidas Hotel & Spa · Sor Juana Inés de La Cruz #74'),
  -- Hotel Boutique La Granja
  ('25929153-27a1-526e-85d5-49d0720aea2e', 'expedia', 'https://www.expedia.mx/Queretaro-Hoteles-Hotel-Boutique-La-Granja.h42015742.Informacion-Hotel', 'Expedia muestra Hotel Boutique La Granja · Morelos No. 12'),
  ('25929153-27a1-526e-85d5-49d0720aea2e', 'hotelscom', 'https://www.hoteles.com/ho1345503744/hotel-boutique-la-granja-tequisquiapan-mexico/', 'Hoteles.com muestra Hotel Boutique La Granja · Morelos No. 12'),
  -- Hotel Casa de Vino
  ('3711e4c6-4ec7-515e-8620-d2c9de83e7dd', 'expedia', 'https://www.expedia.mx/Queretaro-Hoteles-Hotel-Casa-De-Vino.h13579284.Informacion-Hotel', 'Expedia muestra Hotel Casa de Vino · Moctezuma No 4'),
  ('3711e4c6-4ec7-515e-8620-d2c9de83e7dd', 'hotelscom', 'https://www.hoteles.com/ho573743/hotel-casa-de-vino-tequisquiapan-mexico/', 'Hoteles.com muestra Hotel Casa de Vino · Moctezuma No 4'),
  -- Hotel El Mirador
  ('b2cd923b-8be6-5bed-ad5c-1ee6ed0fd3d5', 'expedia', 'https://www.expedia.mx/Queretaro-Hoteles-Hotel-El-Mirador.h56535406.Informacion-Hotel', 'Expedia muestra Hotel El Mirador · Potrero Gavillero #4'),
  ('b2cd923b-8be6-5bed-ad5c-1ee6ed0fd3d5', 'hotelscom', 'https://www.hoteles.com/ho1810132992/hotel-el-mirador-tequisquiapan-mexico/', 'Hoteles.com muestra Hotel El Mirador · Potrero Gavillero #4'),
  -- Hotel La Plaza de Tequisquiapan
  ('cec87023-bc36-557a-ace4-ce6bc8c99525', 'expedia', 'https://www.expedia.mx/Queretaro-Hoteles-Hotel-La-Plaza-De-Tequisquiapan.h19115760.Informacion-Hotel', 'Expedia muestra Hotel La Plaza de Tequisquiapan · Calle Benito Juárez Poniente #10'),
  ('cec87023-bc36-557a-ace4-ce6bc8c99525', 'hotelscom', 'https://www.hoteles.com/ho612704320/hotel-la-plaza-de-tequisquiapan-tequisquiapan-mexico/', 'Hoteles.com muestra Hotel La Plaza de Tequisquiapan · Calle Benito Juárez Poniente #10'),
  -- Hotel La Querencia
  ('ecf921b6-b379-5d72-8364-9837f4d95648', 'expedia', 'https://www.expedia.mx/Queretaro-Hoteles-Hotel-La-Querencia.h114249837.Informacion-Hotel', 'Expedia muestra Hotel La Querencia · 62 Juárez Ote., Barrio de los Tepetates'),
  ('ecf921b6-b379-5d72-8364-9837f4d95648', 'hotelscom', 'https://www.hoteles.com/ho3656994784/', 'Hoteles.com muestra Hotel La Querencia · 62 Juárez Ote., Barrio de los Tepetates'),
  -- Hotel La Rinconada
  ('2d75097d-6da3-57a5-bb10-13a3e7a179cd', 'expedia', 'https://www.expedia.mx/Queretaro-Hoteles-La-Rinconada.h35516564.Informacion-Hotel', 'Expedia muestra La Rinconada · Avenida Juárez No. 19, Centro'),
  ('2d75097d-6da3-57a5-bb10-13a3e7a179cd', 'hotelscom', 'https://www.hoteles.com/ho1137530048/la-rinconada-tequisquiapan-mexico/', 'Hoteles.com muestra La Rinconada · Avenida Juárez No. 19, Centro'),
  -- Hotel Quinta Tequisquiapan
  ('5abee0eb-9ae6-5412-9b1b-25877f6fda1c', 'expedia', 'https://www.expedia.mx/Queretaro-Hoteles-Hotel-Quinta-Tequisquiapan.h29703487.Informacion-Hotel', 'Expedia muestra Hotel Quinta Tequisquiapan · 21 Nautha, Centro'),
  ('5abee0eb-9ae6-5412-9b1b-25877f6fda1c', 'hotelscom', 'https://www.hoteles.com/ho951511584/hotel-quinta-tequisquiapan-tequisquiapan-mexico/', 'Hoteles.com muestra Hotel Quinta Tequisquiapan · 21 Nautha, Centro'),
  -- Hotel Real de San José
  ('28336ab8-cfd3-5463-89b3-07bc16c46a14', 'expedia', 'https://www.expedia.mx/Queretaro-Hoteles-Hotel-Real-De-San-Jose.h14605065.Informacion-Hotel', 'Expedia muestra Hotel Real de San Jose · Av. Benito Juárez No. 113'),
  ('28336ab8-cfd3-5463-89b3-07bc16c46a14', 'hotelscom', 'https://www.hoteles.com/ho574105/hotel-real-de-san-jose-tequisquiapan-mexico/', 'Hoteles.com muestra Hotel Real de San Jose · Av. Benito Juárez No. 113'),
  -- Hotel Río Tequisquiapan
  ('66903af1-5db3-55fd-a72a-570eed274001', 'expedia', 'https://www.expedia.mx/Queretaro-Hoteles-Hotel-Rio-Tequisquiapan.h3748128.Informacion-Hotel', 'Expedia muestra Hotel Rio Tequisquiapan · Av. Niños Héroes 33'),
  ('66903af1-5db3-55fd-a72a-570eed274001', 'hotelscom', 'https://www.hoteles.com/ho372125/hotel-rio-tequisquiapan-tequisquiapan-mexico/', 'Hoteles.com muestra Hotel Rio Tequisquiapan · Av. Niños Héroes 33'),
  -- Hotel San Carlos (en las plataformas: Hecthorny San Carlos Tequisquiapan, BW Signature Collection)
  ('b8af5274-eaa2-51a2-95c7-f36bd866e8eb', 'expedia', 'https://www.expedia.mx/Queretaro-Hoteles-Hotel-San-Carlos-Tequisquiapan.h58075368.Informacion-Hotel', 'Expedia muestra Hecthorny San Carlos Tequisquiapan, BW Signature Collection · H. Colegio Militar 7, Centro'),
  ('b8af5274-eaa2-51a2-95c7-f36bd866e8eb', 'hotelscom', 'https://www.hoteles.com/ho1859411776/hotel-san-carlos-tequisquiapan-tequisquiapan-mexico/', 'Hoteles.com muestra Hecthorny San Carlos Tequisquiapan · H. Colegio Militar 7, Centro'),
  -- Hotel Sol y Fiesta
  ('fbfe15e1-7c2e-5d2b-a5b0-0b17c476c36b', 'expedia', 'https://www.expedia.mx/Queretaro-Hoteles-Hotel-Sol-Y-Fiesta.h16006213.Informacion-Hotel', 'Expedia muestra Hotel Sol y Fiesta · H. Colegio Militar 4, Centro'),
  ('fbfe15e1-7c2e-5d2b-a5b0-0b17c476c36b', 'hotelscom', 'https://www.hoteles.com/ho622296/hotel-sol-y-fiesta-tequisquiapan-mexico/', 'Hoteles.com muestra Hotel Sol y Fiesta · H. Colegio Militar 4, Centro'),
  -- Hotel St. George Spa & Temazcal (en las plataformas ya se llama Hotel Omenia; misma ficha y dirección)
  ('e73d6ed4-1d97-5557-b289-d5eb37c2cd69', 'expedia', 'https://www.expedia.mx/Queretaro-Hoteles-Saint-George-Hotel-Spa-Temazcal.h66413390.Informacion-Hotel', 'Expedia muestra Hotel Omenia · 83 La Media Luna, San Juan (antes Saint George Hotel Spa & Temazcal)'),
  ('e73d6ed4-1d97-5557-b289-d5eb37c2cd69', 'hotelscom', 'https://www.hoteles.com/ho2126228480/saint-george-hotel-spa-temazcal-tequisquiapan-mexico/', 'Hoteles.com muestra Hotel Omenia · 83 La Media Luna, San Juan'),
  -- Hotel Villa Antigua
  ('6c961a9d-8b84-5ee1-86b2-68419dedb3e8', 'expedia', 'https://www.expedia.mx/Queretaro-Hoteles-Villa-Antigua.h70558126.Informacion-Hotel', 'Expedia muestra Villa Antigua · Carretera San Juan del Río km 11.5'),
  ('6c961a9d-8b84-5ee1-86b2-68419dedb3e8', 'hotelscom', 'https://www.hoteles.com/ho2258860032/villa-antigua-tequisquiapan-mexico/', 'Hoteles.com muestra Villa Antigua · Carretera San Juan del Río km 11.5'),
  -- Hotel Villas Tequisquiapan (ya no muestra el aviso de cierre)
  ('52a01acf-4e1e-509a-9f9a-443900dbe952', 'expedia', 'https://www.expedia.mx/Queretaro-Hoteles-Villas-Tequisquiapan.h100473745.Informacion-Hotel', 'Expedia muestra Villas Tequisquiapan · 71 Francisco I. Madero'),
  ('52a01acf-4e1e-509a-9f9a-443900dbe952', 'hotelscom', 'https://www.hoteles.com/ho3216159840/villas-tequisquiapan-tequisquiapan-mexico/', 'Hoteles.com muestra Villas Tequisquiapan · 71 Francisco I. Madero'),
  -- La Casona Tequisquiapan Hotel & Spa
  ('dd13ffbd-dd3e-5e11-964a-229b43f59c34', 'expedia', 'https://www.expedia.mx/Queretaro-Hoteles-Collection-O-La-Casona-Tequisquiapan-Hotel-Spa.h11534490.Informacion-Hotel', 'Expedia muestra La Casona Tequisquiapan Hotel & Spa · Antiguo Camino al Sauz No. 55'),
  ('dd13ffbd-dd3e-5e11-964a-229b43f59c34', 'hotelscom', 'https://www.hoteles.com/ho531500/collection-o-la-casona-tequisquiapan-hotel-spa-tequisquiapan-mexico/', 'Hoteles.com muestra La Casona Tequisquiapan Hotel & Spa · Antiguo Camino al Sauz No. 55'),
  -- Posada del Virrey
  ('69d3c36a-2770-560e-b894-daf5e19999a2', 'expedia', 'https://www.expedia.mx/Queretaro-Hoteles-Hotel-Posada-Del-Virrey.h109892752.Informacion-Hotel', 'Expedia muestra Hotel Posada del Virrey · Guillermo Prieto 9 Nte., Centro'),
  ('69d3c36a-2770-560e-b894-daf5e19999a2', 'hotelscom', 'https://www.hoteles.com/ho3517568064/', 'Hoteles.com muestra Hotel Posada del Virrey · Guillermo Prieto 9 Nte., Centro'),
  -- Quinta Los Vela (en las plataformas: Cabañas Quinta Patricia, misma dirección y teléfono)
  ('47a75d2a-c508-58eb-9200-5d34a46b7288', 'expedia', 'https://www.expedia.mx/Queretaro-Hoteles-Cabanas-Quinta-Patricia.h44444926.Informacion-Hotel', 'Expedia muestra Cabañas Quinta Patricia · Calle Nautha #7 (mismo lugar que Quinta Los Vela)'),
  ('47a75d2a-c508-58eb-9200-5d34a46b7288', 'hotelscom', 'https://www.hoteles.com/ho1423237632/cabanas-quinta-patricia-tequisquiapan-mexico/', 'Hoteles.com muestra Cabañas Quinta Patricia · Calle Nautha #7'),
  -- Salterra Glamping
  ('3bf54533-2d98-57f9-ad69-b5edcdf12329', 'expedia', 'https://www.expedia.mx/Queretaro-Hoteles-Salterra-Glamping.h78264455.Informacion-Hotel', 'Expedia muestra Salterra Glamping · Carlo Coccioli 7'),
  ('3bf54533-2d98-57f9-ad69-b5edcdf12329', 'hotelscom', 'https://www.hoteles.com/ho2505462560/salterra-glamping-tequisquiapan-mexico/', 'Hoteles.com muestra Salterra Glamping · Carlo Coccioli 7'),
  -- Villas Amalur
  ('9d817ec8-598c-5dd2-ae41-a019800efd3f', 'expedia', 'https://www.expedia.mx/Queretaro-Hoteles-Villas-Amalur.h48291244.Informacion-Hotel', 'Expedia muestra Villas Amalur · Vicente Suárez #28'),
  ('9d817ec8-598c-5dd2-ae41-a019800efd3f', 'hotelscom', 'https://www.hoteles.com/ho1546319808/villas-amalur-tequisquiapan-mexico/', 'Hoteles.com muestra Villas Amalur · Vicente Suárez #28')
ON CONFLICT (place_id, platform) DO UPDATE SET url = EXCLUDED.url, notes = EXCLUDED.notes, checked_at = CURRENT_DATE;

-- Enlaces que no son de un lugar (/go/x/<clave>). Usan las plantillas AFFILIATE_EXPEDIA y AFFILIATE_VRBO.
-- La región de Tequisquiapan en Expedia y Vrbo es 6051118.
INSERT INTO affiliate_links (key, platform, url, notes) VALUES
  ('expedia-tequis', 'expedia', 'https://www.expedia.mx/Tequisquiapan-Hoteles.d6051118.Guia-Viajes-Hoteles', 'Lista de hoteles de Tequisquiapan en expedia.mx (107 alojamientos el 29 nov 2026). La ventana de 7 días cuenta cualquier reserva'),
  ('expedia-tequis-en', 'expedia', 'https://www.expedia.com/Tequisquiapan-Hotels.d6051118.Travel-Guide-Hotels', 'Hoteles de Tequisquiapan en expedia.com, en inglés'),
  ('vrbo-tequis', 'vrbo', 'https://www.vrbo.com/search?destination=Tequisquiapan&regionId=6051118', 'Casas y cabañas de Tequisquiapan en Vrbo (56 el 29 nov 2026). Vrbo paga 2 % si reservan en vrbo.com'),
  ('expedia-autos-qro', 'expedia', 'https://www.expedia.mx/carsearch?locn=QRO&loc2=QRO', 'Renta de autos en el aeropuerto de Querétaro (QRO) en Expedia, 1.5 %. Respaldo de Discover Cars mientras CJ no lo aprueba'),
  ('expedia-autos-mex', 'expedia', 'https://www.expedia.mx/carsearch?locn=MEX&loc2=MEX', 'Renta de autos en el aeropuerto de la CDMX (MEX) en Expedia, 1.5 %. Respaldo de Discover Cars')
ON CONFLICT (key) DO UPDATE SET platform = EXCLUDED.platform, url = EXCLUDED.url, notes = EXCLUDED.notes, checked_at = CURRENT_DATE;

COMMIT;
