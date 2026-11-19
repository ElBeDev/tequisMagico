-- APLICADA el 2026-11-18 en la base del VPS, con respaldo previo en /root/respaldos/places-20261118-villa12.sql.
-- Hotel Villa 12: datos y fotos de su Facebook oficial (18 nov 2026).
-- Cuenta: Facebook facebook.com/profile.php?id=100063590371668 ("Hotel Villa 12 Tx", 987; "Habitaciones sencillas. TV
--   de paga. Terraza para fumar. Terraza con mirador a Tequisquiapan (Somos el hotel más alto de la zona)"; "Niños
--   Héroes No. 63", 414 273 4608 y hotelvilla12tx@gmail.com, iguales a la base). Última publicación: 9 jul 2019; foto
--   de portada del 6 sep 2022. Su liga de reservas (hotels.cloudbeds.com/es/reservation/Wv5btc) ya da "No encontramos
--   ningún hotel con ese ID de propiedad".
-- Fotos de su Facebook (chicas, recortadas para quitar los márgenes blancos y su logo): fachada con el letrero (fbid
--   501641558632186), recepción (501641561965519, 6 sep 2022), vista desde la terraza (2292092697564728), terraza
--   (2265563803550951) y habitación (2265562686884396), estas tres de 2019.
-- Sin actividad desde 2019 y sin su liga de reservas: se queda con content_verified = false. Pendiente: confirmar que
--   siga operando.
BEGIN;
UPDATE places SET
  facebook_url = 'https://www.facebook.com/profile.php?id=100063590371668',
  short_description = $v$Hotel de habitaciones sencillas con terraza mirador, a 750 m de la plaza$v$,
  full_description = $v$Hotel en Niños Héroes 63, a unos 750 metros de la Plaza Miguel Hidalgo, en un edificio de varios pisos que se presenta como el más alto de la zona. Tiene habitaciones sencillas con TV de paga y una terraza con mirador sobre Tequisquiapan, donde se puede fumar. Sus redes no se actualizan desde 2019 y su liga de reservas ya no funciona: confirma por teléfono que siga operando antes de ir.$v$,
  image_urls = ARRAY[
    $v$https://panel.tequismagico.com/uploads/lugares/hotel-villa-12-fachada.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/hotel-villa-12-recepcion.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/hotel-villa-12-vista.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/hotel-villa-12-terraza.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/hotel-villa-12-habitacion2.jpg$v$]::text[],
  thumbnail_url = $v$https://panel.tequismagico.com/uploads/lugares/hotel-villa-12-recepcion.jpg$v$,
  content_verified = false,
  updated_at = NOW()
WHERE id = '5b02edf5-2c4c-5220-80ae-9da4ad103d45'; -- Hotel Villa 12
COMMIT;
