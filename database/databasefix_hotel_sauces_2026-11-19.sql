-- APLICADA el 2026-11-19 en la base del VPS, con respaldo previo en /root/respaldos/places-20261119-lote5.sql.
-- Los Sauces -> "Hotel Sauces": datos y fotos de su Facebook oficial (19 nov 2026).
-- Sin web. Facebook facebook.com/profile.php?id=61557638716570 ("Hotel Sauces Tequisquiapan", 170; "Somos un Hotel a
--   unos pasos del centro de Tequisquiapan rústico, cómodo y Familiar"; "Sauces 1", igual a la base). Publicaciones:
--   "frente al hermoso Parque de la Pila"; tarjeta con "En el centro, WiFi, Piscina privada, Estacionamiento, Ambiente
--   familiar"; promociones con desayuno en su restaurante de barbacoa Xayú; habitaciones dobles y sencillas; bazares y
--   eventos en el jardín. Activo: publicó el 2 abr 2026 -> content_verified = true.
-- Fotos de su Facebook: alberca y jardín, edificio de arcos y cuatro habitaciones (3 mar 2026); alberca (3 abr 2024).
-- Revisión de todos los hoteles (docs/datos/hoteles-revision-2026-11.md).
BEGIN;
UPDATE places SET
  name = $v$Hotel Sauces$v$,
  facebook_url = 'https://www.facebook.com/profile.php?id=61557638716570',
  price_range = 'moderate',
  short_description = $v$Hotel rústico y familiar frente al Parque La Pila, con alberca y jardín$v$,
  full_description = $v$Hotel rústico y familiar en la calle de los Sauces 1, frente al Parque La Pila y a unos pasos del centro. Las habitaciones, sencillas y dobles, tienen techos de vigas o bóveda de ladrillo y ventanales al jardín, donde hay una alberca rodeada de árboles y bugambilias. Tiene WiFi, estacionamiento y su propio restaurante de barbacoa, Xayú, donde se sirve el desayuno de sus paquetes; en el jardín organiza bazares y eventos.$v$,
  amenities = ARRAY[$v$Alberca$v$, $v$Restaurante$v$, $v$Estacionamiento$v$, $v$WiFi$v$]::text[],
  tags = ARRAY[$v$Centro$v$, $v$Familiar$v$]::text[],
  image_urls = ARRAY[
    $v$https://panel.tequismagico.com/uploads/lugares/hotel-sauces-alberca-jardin.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/hotel-sauces-alberca.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/hotel-sauces-habitacion.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/hotel-sauces-edificio.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/hotel-sauces-habitacion-2.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/hotel-sauces-habitacion-3.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/hotel-sauces-habitacion-4.jpg$v$]::text[],
  thumbnail_url = $v$https://panel.tequismagico.com/uploads/lugares/hotel-sauces-alberca-jardin.jpg$v$,
  content_verified = true,
  updated_at = NOW()
WHERE id = '52ebc80f-5e8b-5bab-8846-f70df879d17e'; -- Hotel Sauces
COMMIT;
