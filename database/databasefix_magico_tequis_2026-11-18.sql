-- APLICADA el 2026-11-18 en la base del VPS, con respaldo previo en /root/respaldos/places-20261118-magico.sql.
-- Mágico Tequis: datos, menú y fotos de sus cuentas oficiales (18 nov 2026).
-- Cuentas: Facebook facebook.com/magicotequis ("Magico Tequis", 3.5 mil, 27 opiniones; "Restaurante Bar, Menú Urbano
--   Gourmet"; "Restaurante familiar · $$"; "JUAREZ #16 COLONIA CENTRO", la dirección de la base; "In-store pickup ·
--   Outdoor seating · Dine-in") e Instagram @magico.tequis (1,285; 365 publicaciones; "Abrimos todos los días de
--   7am-10pm. Pet friendly"; sus publicaciones repiten "Av Juarez #16" y "Servicio a domicilio al 4776702080", el
--   teléfono de la base, tequis.travel y el DENUE). Activas (publicación del 1 nov 2026, marcada por Facebook como
--   "Contenido de IA": no se usa).
-- Menú 2026 (historia destacada de Instagram): "Est. 2013", "cocina de autor"; desayunos en paquete de 7:00 a 12:00
--   ($170-265: huevos al gusto, molletes, enchiladas, entomatadas, enfrijoladas, chilaquiles, gorditas, con café refill
--   y jugo o fruta) y desayunos gourmet ($245-275: huevos cazuela con camarones, benedictinos, omelet de salmón, hot
--   cakes y waffles) -> moderate (también el $$ de Facebook). Publicaciones: "más de 100 platillos", "100 % familiar y
--   100 % petfriendly", parrilladas, carnes, camarones, pasta, fondue, micheladas, mojitos y malteadas.
-- Fotos de su Facebook, del 28 y 31 ago 2024: fachada al atardecer con su toldo y mesas afuera (fbid
--   1129628638551374) y chile en nogada (1131669655013939). Casi todo lo demás son fotos de clientes o carteles.
-- Etiqueta "Pizza" quitada: venía de su carta vieja en mybakarta y el menú 2026 que se revisó no la muestra.
BEGIN;
UPDATE places SET
  instagram_url = 'https://www.instagram.com/magico.tequis/',
  facebook_url = 'https://www.facebook.com/magicotequis',
  short_description = $v$Restaurante bar familiar con más de 100 platillos, sobre Juárez$v$,
  full_description = $v$Restaurante bar familiar en la Av. Juárez 16, a unos 100 metros de la Plaza Miguel Hidalgo, con mesas afuera bajo su toldo. Abierto desde 2013, presume más de 100 platillos de cocina de autor: desayunos en paquete de 7 a 12 h, como chilaquiles, enfrijoladas y molletes, y otros más elaborados, como huevos benedictinos o en cazuela con camarones; además parrilladas, carnes, camarones, pastas y fondue, con micheladas, mojitos y malteadas. Es pet friendly, tiene servicio a domicilio y abre todos los días de 7 a 22 h.$v$,
  schedule_json = $v${"lunes": "7:00–22:00", "martes": "7:00–22:00", "miércoles": "7:00–22:00", "jueves": "7:00–22:00", "viernes": "7:00–22:00", "sábado": "7:00–22:00", "domingo": "7:00–22:00"}$v$::jsonb,
  price_range = 'moderate',
  amenities = ARRAY[$v$Desayunos$v$, $v$Terraza$v$, $v$Pet Friendly$v$, $v$Delivery$v$, $v$Para llevar$v$, $v$Bar$v$]::text[],
  tags = ARRAY[$v$Familiar$v$, $v$Centro$v$]::text[],
  image_urls = ARRAY[
    $v$https://panel.tequismagico.com/uploads/lugares/magico-tequis-fachada.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/magico-tequis-chile-en-nogada.jpg$v$]::text[],
  thumbnail_url = $v$https://panel.tequismagico.com/uploads/lugares/magico-tequis-fachada.jpg$v$,
  content_verified = true,
  updated_at = NOW()
WHERE id = 'c14f7db9-0727-51c2-b58f-89c39f7b571d'; -- Mágico Tequis
COMMIT;
