-- APLICADA el 2026-11-19 en la base del VPS, con respaldo previo en /root/respaldos/places-20261119-geranios.sql.
-- Casa Geranios: datos y fotos de su Facebook oficial (19 nov 2026). Revisión de todos los hoteles
-- (docs/datos/hoteles-revision-2026-11.md).
-- Web: casageranios.com no resuelve (su Facebook la sigue enlazando).
-- Facebook facebook.com/casageranios ("Casa Geranios Tequisquiapan", "Hotel · $$", 539 seguidores; "lugar ideal para
--   tomar un descanso, en el corazón de Tequisquiapan"; "MOCTEZUMA 29" y 414 226 4008, iguales a la base; correo de
--   agencia ventas@kviajesmexico.com, no se guarda). Última publicación: 28 mar 2023; casi todo lo que comparte son
--   eventos del pueblo y del Hotel Río. Sin actividad en 2026: content_verified = false.
-- Fotos de su Facebook: recámara con techo de ladrillo (fbid 551027603535837, 6 sep 2022), otra recámara, sala con
--   escalera, comedor y estancia (1754645971419983, 1754645871419993, 1754642811420299, 1754642734753640; 13 ago 2016).
BEGIN;
UPDATE places SET
  facebook_url = 'https://www.facebook.com/casageranios',
  price_range = 'moderate',
  short_description = $v$Casa de huéspedes en la calle Moctezuma, a unas cuadras de la plaza$v$,
  full_description = $v$Casa de huéspedes en Moctezuma 29, en el centro, a unos 300 metros de la Plaza Miguel Hidalgo, que se presenta como un lugar para tomar un descanso en el corazón de Tequisquiapan. En sus fotos se ven recámaras con techo de ladrillo, una sala con escalera de azulejo, comedor de madera y una estancia con televisión. Su Facebook no publica desde 2023 y su web ya no existe: confirma tarifas y servicios por teléfono antes de reservar.$v$,
  tags = ARRAY[$v$Centro$v$]::text[],
  image_urls = ARRAY[
    $v$https://panel.tequismagico.com/uploads/lugares/casa-geranios-recamara.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/casa-geranios-sala.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/casa-geranios-comedor.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/casa-geranios-recamara-2.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/casa-geranios-estancia.jpg$v$]::text[],
  thumbnail_url = $v$https://panel.tequismagico.com/uploads/lugares/casa-geranios-recamara.jpg$v$,
  content_verified = false,
  updated_at = NOW()
WHERE id = 'e5d5a3dc-4c48-5973-b949-1aad29b8e01f'; -- Casa Geranios
COMMIT;
