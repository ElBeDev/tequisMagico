-- APLICADA el 2026-11-18 en la base del VPS, con respaldo previo en /root/respaldos/places-20261118-querencia.sql.
-- Hotel La Querencia: datos y fotos de su web propia (18 nov 2026).
-- Web: laquerenciatx.com (Wix, dominio de nov 2025). "Juárez Ote-S HOTEL LA QUERENCIA, Barrio de los Tepetates", "CEL:
--   414 106 2170" (igual a la base y a la bio de su Instagram) y "TEL: 414 6906 001"; laquerenciarecepcion@gmail.com;
--   recepción las 24 h; enlaza su Instagram @hotellaquerenciatx; reservas en línea y reservas de su restaurante El
--   Cortijo (página /reservations). "Hotel Boutique". Servicios: WiFi gratuito, estacionamiento gratuito, servicio de
--   limpieza; "Alberca techada termal" (climatizada), "Alberca al aire libre", "Salón para eventos", "Terraza bar",
--   áreas verdes, "Ruedo Querencia"; habitaciones sencillas con cama king size, dobles y más.
-- Fotos de su web (archivos originales en static.wixstatic.com): alberca frente al edificio (beb44e_2fb44998…), jardín
--   (beb44e_ad042369…), el ruedo (beb44e_19c12cf3…), alberca entre jardines (beb44e_d4557383…), habitación con bóveda
--   (beb44e_03175ba8…) y habitación doble (beb44e_4762e0a8…). No se usan los logos, la foto de la parroquia ni dos
--   imágenes de banco (spa y restaurante, 1024x768).
-- El Cortijo (su restaurante, ya en la base) toma la página de reservas de esta web como su sitio.
BEGIN;
UPDATE places SET
  subcategory = 'Hotel Boutique',
  email = 'laquerenciarecepcion@gmail.com',
  website = 'https://www.laquerenciatx.com',
  instagram_url = 'https://www.instagram.com/hotellaquerenciatx/',
  short_description = $v$Hotel boutique con jardines, dos albercas y el restaurante El Cortijo$v$,
  full_description = $v$Hotel boutique en la avenida Juárez Oriente, en el Barrio de los Tepetates, a unos 1.3 km de la Plaza Miguel Hidalgo. Sus edificios rodean extensos jardines con una alberca al aire libre y una alberca techada climatizada, y tiene un ruedo, terraza bar y salón para eventos y celebraciones. Las habitaciones van de sencillas con cama king size a dobles. En el hotel está El Cortijo, su restaurante de cocina mexicana. Recepción las 24 horas, WiFi y estacionamiento gratis; se reserva en línea desde su web.$v$,
  amenities = ARRAY[$v$Alberca$v$, $v$Alberca techada$v$, $v$Alberca climatizada$v$, $v$Restaurante$v$, $v$Estacionamiento$v$, $v$WiFi$v$, $v$Bodas y eventos$v$]::text[],
  image_urls = ARRAY[
    $v$https://panel.tequismagico.com/uploads/lugares/la-querencia-alberca.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/la-querencia-jardin.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/la-querencia-alberca-jardin.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/la-querencia-ruedo.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/la-querencia-habitacion.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/la-querencia-habitacion-doble.jpg$v$]::text[],
  thumbnail_url = $v$https://panel.tequismagico.com/uploads/lugares/la-querencia-alberca.jpg$v$,
  content_verified = true,
  updated_at = NOW()
WHERE id = 'ecf921b6-b379-5d72-8364-9837f4d95648'; -- Hotel La Querencia
UPDATE places SET website = 'https://www.laquerenciatx.com/reservations', updated_at = NOW()
WHERE id = '553902ff-88c4-59b7-b1eb-9c0eccfd044e'; -- El Cortijo
COMMIT;
