-- APLICADA el 2026-11-18 en la base del VPS, con respaldo previo en /root/respaldos/places-20261118-asuncion.sql.
-- Hotel Asunción (antes "Hotel Asunción Hacienda del Carmen"): datos y fotos de sus cuentas oficiales (18 nov 2026).
-- Cuentas: Facebook facebook.com/HotelAsuncionTx ("Hotel Asunción Tx", 1.3 mil, 94 % de 13 opiniones; "A nuestros
--   invitados: hospitalidad, comodidad, precios justos, atención personalizada"; "Calle Olivo No. 12, Colonia Hacienda
--   Grande" y 414 273 0778, iguales a la base; hotel.asuncion.tx1@gmail.com; publicación del 10 nov 2026) e Instagram
--   @hotelasunciontx (misma dirección y teléfono; publicación del 19 abr 2026).
-- Nombre: el letrero de la fachada y sus dos cuentas dicen "Hotel Asunción Tx" (el DENUE, "Hotel La Asunción"); el
--   "Hacienda del Carmen" del directorio de Turismo no aparece en ninguna. Se renombra a "Hotel Asunción"; la URL vieja
--   redirige (web/lib/redirects.ts).
-- Fotos de su Instagram: fachada con el letrero (p/CM-H5dBpnvT, 28 mar 2021), patio con jardín y arcos de ladrillo
--   (p/CoSfuPrOIfu, 5 feb 2023), alberca con arcos (p/CCZhCFhp9V7, 8 jul 2020), alberca con escalones (p/CM48CvQpw5h,
--   26 mar 2021), habitación (p/DWvbWGgif5c, 5 abr 2026) y sala de la recepción con equipales (p/CFN27GyJwfn, 16 sep 2020).
BEGIN;
UPDATE places SET
  name = $v$Hotel Asunción$v$,
  email = 'hotel.asuncion.tx1@gmail.com',
  instagram_url = 'https://www.instagram.com/hotelasunciontx/',
  facebook_url = 'https://www.facebook.com/HotelAsuncionTx',
  short_description = $v$Hotel familiar con patio, jardín y alberca, a 1 km de la plaza$v$,
  full_description = $v$Hotel en la calle Olivo 12, en Hacienda Grande, a 1 km de la Plaza Miguel Hidalgo. Sus edificios de colores rodean un patio con jardín, arcos de ladrillo y una alberca, y la recepción tiene una sala con equipales. Se presenta con atención personalizada y precios justos. Reservas por teléfono o WhatsApp.$v$,
  amenities = ARRAY[$v$Alberca$v$]::text[],
  image_urls = ARRAY[
    $v$https://panel.tequismagico.com/uploads/lugares/hotel-asuncion-patio.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/hotel-asuncion-alberca.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/hotel-asuncion-habitacion.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/hotel-asuncion-fachada.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/hotel-asuncion-alberca2.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/hotel-asuncion-sala.jpg$v$]::text[],
  thumbnail_url = $v$https://panel.tequismagico.com/uploads/lugares/hotel-asuncion-patio.jpg$v$,
  content_verified = true,
  updated_at = NOW()
WHERE id = '291f1294-fc5c-5e25-a182-0025db876cfa'; -- Hotel Asunción Hacienda del Carmen
COMMIT;
