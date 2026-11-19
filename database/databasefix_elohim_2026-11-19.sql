-- APLICADA el 2026-11-19 en la base del VPS, con respaldo previo en /root/respaldos/places-20261119-lote2.sql.
-- Elohim: datos y fotos de su Facebook oficial (19 nov 2026). Revisión de todos los hoteles
-- (docs/datos/hoteles-revision-2026-11.md).
-- Sin web ni Instagram. Facebook facebook.com/Elohimhotel ("HOTEL Elohim", 175 seguidores; "General Lució Blanco #49
--   esquina Constitución, Col. Adolfo López Mateos", igual a la base; 414 273 0403, el segundo teléfono de Turismo;
--   hotelelohim@gmail.com; WhatsApp). Su presentación (2020): habitación matrimonial para 2 a $700 por noche y
--   cuádruple con 2 camas matrimoniales a $1,100 -> budget [FRÁGIL, no se publica la cifra].
-- Publicaciones hasta jun 2020; última foto 25 ago 2022. Sin actividad en 2026: content_verified = false.
-- Fotos de su Facebook: alberca (fbid 496607985802334, 25 ago 2022); balcón, terraza, jardín, tres recámaras, sala y
--   comedor (131662841896102, 131656731896713, 131656611896725, 131655788563474, 131655655230154, 131652228563830,
--   131651385230581, 131651348563918; 21 jun 2020).
BEGIN;
UPDATE places SET
  name = $v$Hotel Elohim$v$,
  email = 'hotelelohim@gmail.com',
  facebook_url = 'https://www.facebook.com/Elohimhotel',
  price_range = 'budget',
  short_description = $v$Hotel sencillo con alberca, jardín y terraza en la colonia Adolfo López Mateos$v$,
  full_description = $v$Hotel en General Lucio Blanco 49, esquina con Constitución, en la colonia Adolfo López Mateos, a 1.1 km de la Plaza Miguel Hidalgo. Tiene habitaciones matrimoniales para dos y cuádruples con dos camas, algunas con mesa de comedor, además de una sala y un comedor común, una terraza con balcón, jardín y alberca. Su Facebook no publica desde 2022: confirma tarifas y disponibilidad por teléfono o WhatsApp antes de reservar.$v$,
  amenities = ARRAY[$v$Alberca$v$]::text[],
  image_urls = ARRAY[
    $v$https://panel.tequismagico.com/uploads/lugares/elohim-alberca.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/elohim-recamara.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/elohim-terraza.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/elohim-jardin.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/elohim-recamara-doble.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/elohim-sala.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/elohim-balcon.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/elohim-recamara-comedor.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/elohim-comedor.jpg$v$]::text[],
  thumbnail_url = $v$https://panel.tequismagico.com/uploads/lugares/elohim-alberca.jpg$v$,
  content_verified = false,
  updated_at = NOW()
WHERE id = '88604a35-6895-5c5d-89df-f2011009d60d'; -- Elohim
COMMIT;
