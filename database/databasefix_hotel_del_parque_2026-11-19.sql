-- APLICADA el 2026-11-19 en la base del VPS, con respaldo previo en /root/respaldos/places-20261119-delparque.sql.
-- Hotel del Parque: datos y fotos de su Facebook oficial (19 nov 2026).
-- Web: hoteldelparquetequis.com.mx solo muestra "SITIO EN CONSTRUCCION. REGRESA PRONTO! TEL. 4142730938": no se guarda
--   como web.
-- Cuenta: Facebook facebook.com/HotelDelParqueTX ("Hotel del Parque.", 1.9 mil, 100 % de 7 opiniones; "Hotel del Parque
--   abrió sus puertas en 1990 y desde entonces brindamos un descanso ideal en el corazón de Tequisquiapan"; 414 273 0938,
--   igual a la base y a la web; enlaza la web; publicaciones del 27 y 30 oct 2026). Un cartel suyo enumera: habitaciones
--   cómodas, TV, restaurante, ventilación, WiFi gratuito, alberca y estacionamiento. También organiza cenas en la
--   terraza y noches de música en vivo.
-- Fotos de su Facebook: alberca y edificio de noche (fbid 1504591448338669), patio con fuente y plantas
--   (1392751286189353), dos habitaciones con techo de vigas (1392751279522687, 1399034008894414), sala
--   (1392751292856019) y habitación con jacuzzi (1240770458054104).
BEGIN;
UPDATE places SET
  facebook_url = 'https://www.facebook.com/HotelDelParqueTX',
  short_description = $v$Hotel de 1990 con patio, alberca y restaurante, a 400 m de la plaza$v$,
  full_description = $v$Hotel abierto en 1990 en la Cerrada de Camelinas 1, en el centro, a unos 400 metros de la Plaza Miguel Hidalgo. Sus habitaciones, con techos de vigas de madera, rodean un patio con fuente y plantas, y tiene alberca, restaurante, WiFi y estacionamiento; algunas habitaciones tienen jacuzzi. Organiza cenas en la terraza y noches de música en vivo. Reservas por teléfono o WhatsApp.$v$,
  amenities = ARRAY[$v$Alberca$v$, $v$Jacuzzi privado$v$, $v$Restaurante$v$, $v$WiFi$v$, $v$Estacionamiento$v$]::text[],
  image_urls = ARRAY[
    $v$https://panel.tequismagico.com/uploads/lugares/hotel-del-parque-alberca.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/hotel-del-parque-patio.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/hotel-del-parque-habitacion.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/hotel-del-parque-habitacion-vigas.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/hotel-del-parque-sala.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/hotel-del-parque-jacuzzi.jpg$v$]::text[],
  thumbnail_url = $v$https://panel.tequismagico.com/uploads/lugares/hotel-del-parque-alberca.jpg$v$,
  content_verified = true,
  updated_at = NOW()
WHERE id = '180cf741-c189-5561-946f-0b05d6792ee2'; -- Hotel del Parque
COMMIT;
