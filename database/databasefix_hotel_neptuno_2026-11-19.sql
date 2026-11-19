-- APLICADA el 2026-11-19 en la base del VPS, con respaldo previo en /root/respaldos/places-20261119-lote2.sql.
-- Hotel Neptuno: datos y fotos de su Facebook oficial (19 nov 2026). Revisión de todos los hoteles
-- (docs/datos/hoteles-revision-2026-11.md).
-- Sin web ni Instagram. Facebook facebook.com/profile.php?id=61558984299000 ("Hotel Neptuno", 245 seguidores; "Av.
--   Juárez #5 OTE" y 414 273 0224, iguales a la base). Publicaciones de 2024: fiestas infantiles y comidas en su jardín,
--   bajo una pérgola junto a la alberca, y la Junta Nacional 2024 de un club de motociclistas -> Bodas y eventos.
-- Última publicación: 29 dic 2024. Sin actividad en 2026: content_verified = false.
-- Fotos de su Facebook (sin gente ni decoración de fiesta): alberca y pérgolas (fbid 122103444740299476, 2 may 2024),
--   jardín con alberca y jardín (122114300654299476, 122114300612299476; 18 may 2024).
BEGIN;
UPDATE places SET
  facebook_url = 'https://www.facebook.com/profile.php?id=61558984299000',
  short_description = $v$Hotel en la avenida Juárez con jardín arbolado, alberca y pérgola para eventos$v$,
  full_description = $v$Hotel en Av. Juárez Oriente 5, en el centro, a unos 300 metros de la Plaza Miguel Hidalgo. Atrás tiene un jardín amplio con árboles y palmeras, una alberca y pérgolas donde organiza fiestas y reuniones. Su Facebook no publica desde diciembre de 2024: confirma tarifas y disponibilidad por teléfono antes de reservar.$v$,
  amenities = ARRAY[$v$Alberca$v$, $v$Bodas y eventos$v$]::text[],
  tags = ARRAY[$v$Centro$v$]::text[],
  image_urls = ARRAY[
    $v$https://panel.tequismagico.com/uploads/lugares/neptuno-jardin-alberca.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/neptuno-alberca.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/neptuno-jardin.jpg$v$]::text[],
  thumbnail_url = $v$https://panel.tequismagico.com/uploads/lugares/neptuno-jardin-alberca.jpg$v$,
  content_verified = false,
  updated_at = NOW()
WHERE id = '15274b9f-5c1a-56ca-965c-d98931953fdc'; -- Hotel Neptuno
COMMIT;
