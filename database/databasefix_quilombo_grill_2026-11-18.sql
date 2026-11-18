-- APLICADA el 2026-11-18 en la base del VPS, con respaldo previo en /root/respaldos/places-20261118-quilombo.sql.
-- Quilombo Grill: datos y fotos de sus cuentas oficiales (18 nov 2026).
-- Cuentas: Facebook facebook.com/quilombogrill ("Quilombo Grill", 1.9 mil, 23 opiniones al 100 %; "#laparrilladetequis
--   Restaurante estilo argentino"; "Bar & Grill · $$"; "Plaza la Capilla, calle Morelos #5 Col. Centro" y 414 273 0761,
--   iguales a la base, tequis.travel y PDF 2025) e Instagram @quilombogrill ("Quilombo Grill | Parrilla Argentina", 871;
--   "Cortes de carne calidad Sterling Silver"; sus reels se publican también en esa página de Facebook). Activas
--   (publicación del 16 nov 2026). No publican horario.
-- Lo que publican (2025-2026): parrilla argentina con cortes Sterling Silver, chorizo, papas, ensaladas, empanadas y
--   choripanes; terraza con sombrillas y vista a la cúpula del templo; "10 años" el 1 abr 2026 (abrió en 2016).
-- Fotos de su Facebook: cortes en la parrilla (fbid 1686817206785873, 16 sep 2026), terraza (1405112791622984, 16 nov
--   2025; con clientes, el lugar es el protagonista), parrillada con ensalada (1757132323087694, 16 nov 2026) y chorizo con
--   corte (1470946901706239, 2 feb 2026).
BEGIN;
UPDATE places SET
  address = $v$Morelos Norte 5, esquina 16 de Septiembre (Plaza La Capilla), Centro$v$,
  instagram_url = 'https://www.instagram.com/quilombogrill/',
  facebook_url = 'https://www.facebook.com/quilombogrill',
  short_description = $v$Parrilla argentina con terraza, a una cuadra de la plaza$v$,
  full_description = $v$Parrilla de estilo argentino en la Plaza La Capilla, en Morelos Norte 5, a una cuadra de la Plaza Miguel Hidalgo, abierta desde 2016. Asa cortes calidad Sterling Silver y chorizo, y sirve empanadas, choripanes, ensaladas y papas, con vino. Tiene una terraza con sombrillas y vista a la cúpula del templo, y ambiente familiar. Confirma horario antes de ir.$v$,
  price_range = 'moderate',
  amenities = ARRAY[$v$Terraza$v$, $v$Bar$v$]::text[],
  tags = ARRAY[$v$Cortes$v$, $v$Argentina$v$, $v$Familiar$v$, $v$Centro$v$]::text[],
  image_urls = ARRAY[
    $v$https://panel.tequismagico.com/uploads/lugares/quilombo-parrilla.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/quilombo-terraza.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/quilombo-parrillada.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/quilombo-chorizo.jpg$v$]::text[],
  thumbnail_url = $v$https://panel.tequismagico.com/uploads/lugares/quilombo-parrilla.jpg$v$,
  content_verified = true,
  updated_at = NOW()
WHERE id = '924d66c1-63b6-5095-9b8d-28989603ae7a'; -- Quilombo Grill
COMMIT;
