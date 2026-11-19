-- APLICADA el 2026-11-19 en la base del VPS, con respaldo previo en /root/respaldos/places-20261119-lote5.sql.
-- Posada San Francisco: datos y fotos de su Facebook oficial (19 nov 2026).
-- Sin web. Facebook facebook.com/profile.php?id=100067192029755 ("Posada San Francisco Tequisquiapan", "Hotel · $$",
--   1.9 mil, 98 % de 31 opiniones; "Estamos una cuadra de la plaza principal… Contamos: 12 confortables h[abitaciones]";
--   "Moctezuma 2 Centro" y 414 273 0231, iguales a la base; hotelposadasanfrancisco@yahoo.com). Última publicación:
--   10 abr 2013 (fotos hasta 2016) -> content_verified = false.
-- Fotos de su Facebook (2013-2016): alberca en el jardín, portal, arcos, pasillo, tres habitaciones y terraza.
-- Revisión de todos los hoteles (docs/datos/hoteles-revision-2026-11.md).
BEGIN;
UPDATE places SET
  email = 'hotelposadasanfrancisco@yahoo.com',
  facebook_url = 'https://www.facebook.com/profile.php?id=100067192029755',
  price_range = 'moderate',
  short_description = $v$Posada colonial de 12 habitaciones con portales y alberca, a una cuadra de la plaza$v$,
  full_description = $v$Posada de doce habitaciones en Moctezuma 2, a una cuadra de la Plaza Miguel Hidalgo. Es una casona con portales de arcos alrededor de un jardín grande, con una alberca y una terraza con equipales; las habitaciones tienen muros blancos y amarillos y colchas de colores. Su Facebook no publica desde hace años: confirma tarifas y disponibilidad por teléfono.$v$,
  amenities = ARRAY[$v$Alberca$v$]::text[],
  tags = ARRAY[$v$Centro$v$]::text[],
  image_urls = ARRAY[
    $v$https://panel.tequismagico.com/uploads/lugares/posada-san-francisco-alberca.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/posada-san-francisco-portal.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/posada-san-francisco-arcos.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/posada-san-francisco-pasillo.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/posada-san-francisco-alberca-2.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/posada-san-francisco-habitacion.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/posada-san-francisco-habitacion-2.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/posada-san-francisco-habitacion-3.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/posada-san-francisco-terraza.jpg$v$]::text[],
  thumbnail_url = $v$https://panel.tequismagico.com/uploads/lugares/posada-san-francisco-alberca.jpg$v$,
  content_verified = false,
  updated_at = NOW()
WHERE id = '05327264-455e-5fbb-96e6-9492f7cf0c4b'; -- Posada San Francisco
COMMIT;
