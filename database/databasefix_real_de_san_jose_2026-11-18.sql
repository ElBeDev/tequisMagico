-- APLICADA el 2026-11-18 en la base del VPS, con respaldo previo en /root/respaldos/places-20261118-realsj.sql.
-- Hotel Real de San José: datos y fotos de su web propia (18 nov 2026).
-- Web: realdesanjosehotel.com.mx (WordPress, dominio de ago 2020, "Copyright 2021"): "Av. Juárez Ote. #113. Barrio de
--   la Magdalena" (igual a la base), 414 273 1057, hotelrealdesanjose@hotmail.com. Inaugurado el 10 de marzo de 2011.
--   Servicios: spa, gimnasio, restaurante "Las Tejas" (parrilladas, costo por persona), salón y jardín de eventos "Las
--   Hadas" (hasta 250 personas), albercas climatizadas, jacuzzi, área de juegos infantiles, estacionamiento, lavandería y
--   transporte gratuito 24 h en el área local. Suites Master (king size, jacuzzi y chimenea), Doble (2 queen) y Junior;
--   entrada 15:00, salida 13:00. Los precios de la web (2021) no se usan.
-- Facebook facebook.com/realdesanjosetx ("Hotel Real de San José", 3.8 mil, 100 % de 26 opiniones; "Avenida Juarez,
--   113"; 414 273 1057; WhatsApp +52 1 414 231 2543, el teléfono que tenía la base; publicación del 1 nov 2026, 30 % de
--   descuento por el Buen Fin) e Instagram @realdesanjose ("Hotel 5 estrellas", salón @lashadastx, 455 publicaciones).
-- Fotos de su web (archivos originales en /realsanjose_content/uploads/2020/08/): alberca con camastros (NOSOTROS),
--   villas con jardín (habitaciones_tequisquiapan), suite junior, suite con jacuzzi, sala con chimenea, área de juegos
--   (TEQUISQUIAPAN_alberca) y la entrada del salón Las Hadas. No se usan las fotos con niños o huéspedes ni la de
--   desayuno (bed-and-breakfast-18, de banco).
BEGIN;
UPDATE places SET
  phone_number = '414-273-1057',
  whatsapp_number = '414-231-2543',
  email = 'hotelrealdesanjose@hotmail.com',
  website = 'https://www.realdesanjosehotel.com.mx',
  instagram_url = 'https://www.instagram.com/realdesanjose/',
  facebook_url = 'https://www.facebook.com/realdesanjosetx',
  short_description = $v$Hotel de villas con albercas climatizadas, spa y salón de eventos$v$,
  full_description = $v$Hotel familiar abierto en 2011 en la Av. Juárez Oriente 113, en el Barrio de la Magdalena, a 1.4 km de la Plaza Miguel Hidalgo. Sus villas blancas de techos de teja rodean jardines y albercas climatizadas con camastros, y tiene jacuzzi, spa, gimnasio, área de juegos infantiles y estacionamiento, además del restaurante Las Tejas, para parrilladas. Las suites van de la Junior a la Master, con cama king size, jacuzzi y chimenea. En el mismo terreno está el salón y jardín de eventos Las Hadas, para hasta 250 personas. Ofrece transporte gratuito dentro del pueblo y se reserva desde su web o por WhatsApp.$v$,
  amenities = ARRAY[$v$Alberca$v$, $v$Alberca climatizada$v$, $v$Jacuzzi$v$, $v$Spa$v$, $v$Restaurante$v$, $v$Estacionamiento$v$, $v$Bodas y eventos$v$]::text[],
  image_urls = ARRAY[
    $v$https://panel.tequismagico.com/uploads/lugares/real-de-san-jose-alberca.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/real-de-san-jose-villas.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/real-de-san-jose-suite-jacuzzi.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/real-de-san-jose-suite.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/real-de-san-jose-sala.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/real-de-san-jose-juegos.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/real-de-san-jose-salon-las-hadas.jpg$v$]::text[],
  thumbnail_url = $v$https://panel.tequismagico.com/uploads/lugares/real-de-san-jose-alberca.jpg$v$,
  content_verified = true,
  updated_at = NOW()
WHERE id = '28336ab8-cfd3-5463-89b3-07bc16c46a14'; -- Hotel Real de San José
COMMIT;
