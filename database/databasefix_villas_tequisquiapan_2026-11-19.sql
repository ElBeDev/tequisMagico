-- APLICADA el 2026-11-19 en la base del VPS, con respaldo previo en /root/respaldos/places-20261119-lote3.sql.
-- Hotel Villas Tequisquiapan: datos y fotos de su Facebook oficial (19 nov 2026).
-- Web: villastequisquiapan.com.mx no resuelve (su Facebook la sigue enlazando).
-- Facebook facebook.com/profile.php?id=100057298906223 ("Hotel Villas Tequisquiapan", 1.5 mil; "Prolongación Francisco
--   I Madero 71" y 414 273 1796, iguales a la base; villasdetequisquiapan@gmail.com). Carteles de 2020: "Cada villa
--   contiene: 2 recámaras, sala, cocina, comedor, baño"; "Hotel pet friendly, alberca climatizada" (fbid
--   189057989266372 y 189057972599707); promoción de 2 noches por $3,000 -> moderate. Anuncia desayunos. Activo:
--   publicó el 13 jun 2026 -> content_verified = true.
-- Fotos de su Facebook (13 ago 2020): alberca entre las villas, villas, estancia con comedor, sala, dos recámaras y
--   cocina.
-- Revisión de todos los hoteles (docs/datos/hoteles-revision-2026-11.md).
BEGIN;
UPDATE places SET
  email = 'villasdetequisquiapan@gmail.com',
  facebook_url = 'https://www.facebook.com/profile.php?id=100057298906223',
  price_range = 'moderate',
  short_description = $v$Villas blancas de dos recámaras con cocina, alrededor de una alberca climatizada$v$,
  full_description = $v$Conjunto de villas de estilo colonial blanco en la Prolongación Francisco I. Madero 71, en Hacienda Grande, alrededor de una alberca climatizada con jardín. Cada villa tiene dos recámaras, sala, comedor, cocina y baño, con techos de vigas de madera. Acepta mascotas y sirve desayunos. Reserva por teléfono o mensaje en su Facebook.$v$,
  amenities = ARRAY[$v$Alberca climatizada$v$, $v$Pet Friendly$v$]::text[],
  tags = ARRAY[$v$Familiar$v$]::text[],
  image_urls = ARRAY[
    $v$https://panel.tequismagico.com/uploads/lugares/villas-tequisquiapan-alberca.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/villas-tequisquiapan-villas.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/villas-tequisquiapan-estancia.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/villas-tequisquiapan-sala.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/villas-tequisquiapan-recamara.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/villas-tequisquiapan-recamara-2.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/villas-tequisquiapan-cocina.jpg$v$]::text[],
  thumbnail_url = $v$https://panel.tequismagico.com/uploads/lugares/villas-tequisquiapan-alberca.jpg$v$,
  content_verified = true,
  updated_at = NOW()
WHERE id = '52a01acf-4e1e-509a-9f9a-443900dbe952'; -- Hotel Villas Tequisquiapan
COMMIT;
