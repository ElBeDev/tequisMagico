-- APLICADA el 2026-11-19 en la base del VPS, con respaldo previo en /root/respaldos/places-20261119-lote3.sql.
-- Posada El Arrullo -> "Hotel El Arrullo": datos y fotos de su Facebook oficial (19 nov 2026).
-- Sin web. Facebook facebook.com/hotel.arrullo ("Hotel El Arrullo", "Hotel · $$", 773, 86 % de 6 opiniones;
--   "Venustiano Carranza No. 130" y 414 273 5341, iguales a la base; Instagram htl_elarrullo). Publicación de 2026:
--   "Nueva estación de carga para autos eléctricos disponible y abierta para todo el público… es necesario traer tu
--   propio cable… WhatsApp 4141045625". Activo: publicó el 7 jun 2026 -> content_verified = true.
-- Fotos de su Facebook: fachada y calle (fbid 415689847352940 y 415689840686274, 8 sep 2022; la segunda recortada para
--   quitar franjas negras), patio (2560173220702126, 16 ago 2019), terraza con mural (828247419430512, 12 ago 2024) y
--   habitación (1258569549731628, 23 mar 2026).
-- Revisión de todos los hoteles (docs/datos/hoteles-revision-2026-11.md).
BEGIN;
UPDATE places SET
  name = $v$Hotel El Arrullo$v$,
  whatsapp_number = '414-104-5625',
  instagram_url = 'https://www.instagram.com/htl_elarrullo/',
  facebook_url = 'https://www.facebook.com/hotel.arrullo',
  price_range = 'moderate',
  short_description = $v$Hotel de dos pisos con patio y plantas, con cargador para autos eléctricos$v$,
  full_description = $v$Hotel de dos pisos en Av. Venustiano Carranza 130, en la colonia Adolfo López Mateos, con habitaciones que dan a un patio y a pasillos llenos de plantas, y una terraza con un mural de cactus. Tiene una estación de carga para autos eléctricos abierta también al público (hay que traer cable propio, con contacto NEMA 14-50 o normal). Reserva por teléfono o WhatsApp.$v$,
  image_urls = ARRAY[
    $v$https://panel.tequismagico.com/uploads/lugares/el-arrullo-fachada.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/el-arrullo-patio.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/el-arrullo-terraza.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/el-arrullo-habitacion.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/el-arrullo-calle.jpg$v$]::text[],
  thumbnail_url = $v$https://panel.tequismagico.com/uploads/lugares/el-arrullo-fachada.jpg$v$,
  content_verified = true,
  updated_at = NOW()
WHERE id = 'dbec32a9-3c52-54e9-8a68-dfe25d892219'; -- Hotel El Arrullo
COMMIT;
