-- APLICADA el 2026-11-18 en la base del VPS, con respaldo previo en /root/respaldos/places-20261118-bacha.sql.
-- Bacha & Co: datos y fotos de sus cuentas oficiales (18 nov 2026).
-- Cuentas: Facebook facebook.com/Bachapizza ("Bacha & Co", 2.8 mil, 380 opiniones al 90 %; "Pizzería · $$"; "20 de
--   Noviembre 2a centro" y 414 280 8099, iguales a la base, tequis.travel, PDF 2025 y DENUE; "Outdoor seating · Dine-in ·
--   In-store pickup") e Instagram @bachapizza ("Bacha & Co", 1,165; misma dirección). Activas (publicación del 16 nov
--   2026). No publican horario.
-- Nombre [CONFLICTO resuelto]: sus carteles viejos en el mismo Facebook dicen "Bashir… pizza & beer house": "Bashir & Co"
--   (tt-dir y PDF 2025) es el nombre anterior del mismo lugar. Se queda "Bacha & Co".
-- Lo que publican (2023-2026): pizzas (de vegetales, de jamón serrano con aceitunas y otras), salchichas a la parrilla y
--   su chucrut "Bachamama", cervezas artesanales y vino; terraza techada y mesas en el andador; música en vivo y catas
--   ocasionales. La "pizza de masa árabe" y las "más de 40 cervezas artesanales mexicanas" son de su ficha de Turismo.
-- Fotos de su Facebook: andador con sus sombrillas (fbid 1033613081525956, 16 jun 2024), terraza techada
--   (748848743335726, 2 abr 2023; con clientes, el lugar es el protagonista), pizza de vegetales (830848725135727, 6 ago
--   2023) y pizza de jamón serrano y aceitunas (812399136980686, 9 jul 2023).
BEGIN;
UPDATE places SET
  instagram_url = 'https://www.instagram.com/bachapizza/',
  facebook_url = 'https://www.facebook.com/Bachapizza',
  short_description = $v$Pizzas y cerveza artesanal con terraza, a una cuadra de la plaza$v$,
  full_description = $v$Pizzería y cervecería en la calle 20 de Noviembre 2A, a unos 70 metros de la Plaza Miguel Hidalgo, con mesas en el andador y una terraza techada. Hace pizzas de masa estilo árabe, como la de vegetales o la de jamón serrano con aceitunas, y salchichas a la parrilla con su propio chucrut; según su ficha de Turismo, tiene más de 40 cervezas artesanales mexicanas para acompañarlas, y también sirve vino. Antes se llamaba Bashir & Co. Confirma horario antes de ir.$v$,
  price_range = 'moderate',
  amenities = ARRAY[$v$Terraza$v$, $v$Para llevar$v$, $v$Bar$v$]::text[],
  tags = ARRAY[$v$Pizza$v$, $v$Centro$v$]::text[],
  image_urls = ARRAY[
    $v$https://panel.tequismagico.com/uploads/lugares/bacha-andador.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/bacha-pizza-vegetales.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/bacha-terraza.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/bacha-pizza.jpg$v$]::text[],
  thumbnail_url = $v$https://panel.tequismagico.com/uploads/lugares/bacha-andador.jpg$v$,
  content_verified = true,
  updated_at = NOW()
WHERE id = 'a7e10cf4-d15a-50b2-9b37-d5dfbd3034b6'; -- Bacha & Co
COMMIT;
