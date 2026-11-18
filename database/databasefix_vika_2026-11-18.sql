-- APLICADA el 2026-11-18 en la base del VPS, con respaldo previo en /root/respaldos/places-20261118-vika.sql.
-- Vika Gastrobar: datos y fotos de sus cuentas oficiales (18 nov 2026).
-- Cuentas: Facebook facebook.com/vikagastrobar.tx ("Vika Restaurante", 1.1 mil; "Restaurante de desayuno y brunch";
--   "Terraza • Cocina Contemporánea"; "Morelos 13", la dirección de la base; vikaresttx@gmail.com, el correo de su ficha de
--   Turismo; rango de precios $$; "Outdoor seating"; teléfono y WhatsApp 414 114 0090) e Instagram @vikagastrobartx
--   ("Vika Restaurante Gastrobar", 1,217; "TERRAZA. Platillos de temporada, tragos de autor"; "Morelos 13"). Activas
--   (publicación del 7 oct 2026).
-- Teléfono [CONFLICTO resuelto]: sus cuentas dan 414 114 0090 (también en sus carteles y en un reel de nov 2025); es el
--   "(414) 140090" incompleto de la ficha de tequis.travel. La base tenía 414 106 2348 (tt-dir y DENUE) y el PDF 2025 da
--   414 273 3390: se usa el de sus cuentas.
-- Lo que publican (2025-2026): cocina mexicana contemporánea y de temporada (tlacoyos, atún sellado, chile en nogada),
--   desayunos y brunch (chilaquiles, french toast, rol de canela), coctelería de autor, café; terraza techada con vista;
--   Noche Mexicana, catas de vino, música en vivo (Groove Session, nov 2025), posadas y cenas de Año Nuevo; reservas
--   por WhatsApp. Sin horario publicado (Facebook solo dice "Abierto ahora"); la carta con precios que hay es de pedidos
--   navideños por kilo (dic 2024): se usa el $$ de Facebook -> moderate.
-- Fotos de su Facebook: terraza sin gente (fbid 963729286165598, 30 mar 2026) y platillo con el mural del salón
--   (817711860767342, 20 sep 2025). Se descarta el chile en nogada del 12 ago 2025 (781721581033037): mide 1024x1536,
--   el tamaño típico de las imágenes generadas, y parece hecho con IA.
BEGIN;
UPDATE places SET
  phone_number = '414-114-0090',
  whatsapp_number = '414-114-0090',
  instagram_url = 'https://www.instagram.com/vikagastrobartx/',
  facebook_url = 'https://www.facebook.com/vikagastrobar.tx',
  short_description = $v$Gastrobar con terraza: cocina mexicana de temporada, brunch y coctelería$v$,
  full_description = $v$Gastrobar con terraza techada en el Andador Morelos 13, a unos 60 metros de la Plaza Miguel Hidalgo. Sirve cocina mexicana contemporánea con platillos de temporada, desayunos y brunch, como chilaquiles, french toast y rol de canela, café y coctelería de autor. Organiza noches con música en vivo, catas de vino y cenas especiales, y toma reservaciones por WhatsApp. Confirma horario antes de ir.$v$,
  price_range = 'moderate',
  amenities = ARRAY[$v$Terraza$v$, $v$Desayunos$v$, $v$Bar$v$, $v$Reservaciones$v$]::text[],
  tags = ARRAY[$v$Mexicana$v$, $v$De noche$v$, $v$Centro$v$]::text[],
  image_urls = ARRAY[
    $v$https://panel.tequismagico.com/uploads/lugares/vika-terraza.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/vika-platillo.jpg$v$]::text[],
  thumbnail_url = $v$https://panel.tequismagico.com/uploads/lugares/vika-terraza.jpg$v$,
  content_verified = true,
  updated_at = NOW()
WHERE id = '630a4b3d-4b9a-51b8-bcce-8b9b0f34c078'; -- Vika Gastrobar
COMMIT;
