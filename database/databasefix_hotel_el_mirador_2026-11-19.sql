-- APLICADA el 2026-11-19 en la base del VPS, con respaldo previo en /root/respaldos/places-20261119-lote2.sql.
-- Hotel El Mirador: datos y fotos de su Facebook oficial (19 nov 2026). Revisión de todos los hoteles
-- (docs/datos/hoteles-revision-2026-11.md).
-- Sin web. Facebook facebook.com/elmiradortx ("El Mirador Tequisquiapan", "Hotel · $$", 788 seguidores; "Potrero
--   Gavillero 4, Colonia Pedregal" y 414 226 9996, iguales a la base; elmiradortx@gmail.com; "el lugar ideal para pasar
--   un rato de tranquilidad con tu familia o amigos"). Carteles: "Estamos a 7 minutos del centro", recepción
--   414 273 2678, noche mexicana el 15 de septiembre. Instagram elmirador.mexicotx (13 seguidores, sin usar).
-- Última publicación: 16 sep 2024. Sin actividad en 2026: content_verified = false.
-- Fotos de su Facebook: kiosco con la alberca techada (fbid 3595971313825718, 21 dic 2020), jardín y alberca
--   (3460741527348698, 31 oct 2020), jardín (3595971310492385), portal (4378709882218520, 23 sep 2021), comedor
--   (4372037652885743, 21 sep 2021) y dos de la alberca techada (4255755801180596, 14 ago 2021; 3600749503347899,
--   23 dic 2020; recortadas para quitar su logo).
BEGIN;
UPDATE places SET
  email = 'elmiradortx@gmail.com',
  whatsapp_number = '414-226-9996',
  facebook_url = 'https://www.facebook.com/elmiradortx',
  price_range = 'moderate',
  short_description = $v$Hotel con alberca techada, jardín y kiosco en El Pedregal, a siete minutos del centro$v$,
  full_description = $v$Hotel en Potrero Gavillero 4, en la colonia El Pedregal, a unos siete minutos del centro, pensado para pasar un rato tranquilo en familia o con amigos. Las habitaciones dan a portales alrededor de un jardín con kiosco y una alberca techada con cristal, y tiene un comedor donde organiza cenas de temporada, como su noche mexicana del 15 de septiembre. Su Facebook no publica desde 2024: confirma tarifas por WhatsApp antes de reservar.$v$,
  amenities = ARRAY[$v$Alberca techada$v$]::text[],
  tags = ARRAY[$v$Familiar$v$]::text[],
  image_urls = ARRAY[
    $v$https://panel.tequismagico.com/uploads/lugares/el-mirador-kiosco-alberca.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/el-mirador-alberca.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/el-mirador-jardin-alberca.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/el-mirador-portal.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/el-mirador-alberca-techada.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/el-mirador-jardin.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/el-mirador-comedor.jpg$v$]::text[],
  thumbnail_url = $v$https://panel.tequismagico.com/uploads/lugares/el-mirador-jardin-alberca.jpg$v$,
  content_verified = false,
  updated_at = NOW()
WHERE id = 'b2cd923b-8be6-5bed-ad5c-1ee6ed0fd3d5'; -- Hotel El Mirador
COMMIT;
