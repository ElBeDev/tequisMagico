-- APLICADA el 2026-11-19 en la base del VPS, con respaldo previo en /root/respaldos/places-20261119-lote5.sql.
-- Villas Amalu -> "Villas Amalur": datos y fotos de su Facebook oficial (19 nov 2026).
-- Web: amaluvillas.com.mx no resuelve; su Facebook enlaza villasamalur.com, que tampoco. Facebook
--   facebook.com/profile.php?id=100063654921273 ("Villas Amalur", "Alojamiento/hotel · $$$", 513; "es un espacio diseñado
--   para alojar y reunir a familias y amigos en un entorno tranquilo"; "Vicente Suarez #28, Barrio de la Magdalena" y
--   414 273 0390, iguales a la base; amaluvillas@gmail.com; WhatsApp). Hay otra página vieja (facebook.com/villasamalu,
--   última publicación 2019). Última publicación: 2020; última foto, sep 2022 -> content_verified = false.
-- Fotos de su Facebook (feb 2020): alberca y cuatro recámaras. La panorámica con su logo encima no se usa.
-- Revisión de todos los hoteles (docs/datos/hoteles-revision-2026-11.md).
BEGIN;
UPDATE places SET
  name = $v$Villas Amalur$v$,
  email = 'amaluvillas@gmail.com',
  facebook_url = 'https://www.facebook.com/profile.php?id=100063654921273',
  price_range = 'expensive',
  short_description = $v$Villas para familias y grupos con alberca en el barrio de La Magdalena$v$,
  full_description = $v$Villas en Vicente Suárez 28, en el barrio de La Magdalena, pensadas para alojar y reunir a familias y grupos de amigos en un entorno tranquilo. Las villas, de una planta y techos de ladrillo, rodean una alberca grande con jardín. Su Facebook no publica desde 2020 y su web ya no existe: confirma tarifas y disponibilidad por teléfono o WhatsApp.$v$,
  amenities = ARRAY[$v$Alberca$v$]::text[],
  tags = ARRAY[$v$Familiar$v$]::text[],
  image_urls = ARRAY[
    $v$https://panel.tequismagico.com/uploads/lugares/villas-amalur-alberca.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/villas-amalur-recamara.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/villas-amalur-recamara-2.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/villas-amalur-recamara-3.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/villas-amalur-recamara-4.jpg$v$]::text[],
  thumbnail_url = $v$https://panel.tequismagico.com/uploads/lugares/villas-amalur-alberca.jpg$v$,
  content_verified = false,
  updated_at = NOW()
WHERE id = '9d817ec8-598c-5dd2-ae41-a019800efd3f'; -- Villas Amalur
COMMIT;
