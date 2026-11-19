-- APLICADA el 2026-11-19 en la base del VPS, con respaldo previo en /root/respaldos/places-20261119-lote3.sql.
-- Hotel Bugambilias Rooms: datos y fotos de su Facebook oficial (19 nov 2026).
-- Sin web propia (su .mxhotel.site es un portal "no oficial"). Facebook facebook.com/HoteBugambilias ("Hotel
--   Bugambilias Rooms", "Alojamiento/hotel · $$", 1 mil; "Pequeño y bonito hotel ubicado en el pueblo mágico de
--   Tequisquiapan"; publicación con "Jose Maria Arteaga # 34 B. Barrio de la Magdalena", igual a la base; WhatsApp).
--   Publicación: "A 5 minutos del centro en carro, a 10 minutos de viñedos… Amplia alberca, habitaciones para parejas
--   y familias, coffee station, increíble jardín para reuniones, asadores… estacionamiento cerrado". Activo: publicó el
--   3 abr 2026 -> content_verified = true.
-- Fotos de su Facebook (2023-2025): alberca, jardín, fachada con alberca, dos habitaciones, pasillo, coffee station,
--   asador y baño.
-- Revisión de todos los hoteles (docs/datos/hoteles-revision-2026-11.md).
BEGIN;
UPDATE places SET
  facebook_url = 'https://www.facebook.com/HoteBugambilias',
  price_range = 'moderate',
  short_description = $v$Hotel pequeño con alberca, jardín con asadores y coffee station en La Magdalena$v$,
  full_description = $v$Hotel boutique pequeño en Gral. José María Arteaga 34B, en el barrio de La Magdalena, a unos cinco minutos en auto del centro y a diez de los viñedos. Tiene habitaciones para parejas y familias, una alberca rodeada de jardín con sombrillas y mesas para reuniones, asadores, una coffee station con café y pan, y estacionamiento cerrado. Reserva por WhatsApp o mensaje en su Facebook.$v$,
  amenities = ARRAY[$v$Alberca$v$, $v$Estacionamiento$v$]::text[],
  tags = ARRAY[$v$Familiar$v$]::text[],
  image_urls = ARRAY[
    $v$https://panel.tequismagico.com/uploads/lugares/bugambilias-rooms-alberca.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/bugambilias-rooms-jardin.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/bugambilias-rooms-fachada-alberca.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/bugambilias-rooms-habitacion.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/bugambilias-rooms-habitacion-2.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/bugambilias-rooms-pasillo.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/bugambilias-rooms-coffee-station.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/bugambilias-rooms-asador.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/bugambilias-rooms-bano.jpg$v$]::text[],
  thumbnail_url = $v$https://panel.tequismagico.com/uploads/lugares/bugambilias-rooms-alberca.jpg$v$,
  content_verified = true,
  updated_at = NOW()
WHERE id = '875c0753-c911-5e22-800d-236c98b6ad6d'; -- Hotel Bugambilias Rooms
COMMIT;
