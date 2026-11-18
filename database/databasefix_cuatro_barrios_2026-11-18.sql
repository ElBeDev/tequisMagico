-- APLICADA el 2026-11-18 en la base del VPS, con respaldo previo en /root/respaldos/places-20261118-cuatrobarrios.sql.
-- Cuatro Barrios Bistró Kitchen: datos y fotos de sus cuentas oficiales (18 nov 2026).
-- Cuentas: Facebook facebook.com/CUATROBARRIOS.BK ("Cuatro Barrios Bistró Kitchen", 1.6 mil; "¡Así te sabe México!";
--   "Restaurante de comida saludable · $"; "Ezequiel Montes 142 Plaza Los Arcos Int. 3, 4 Centro", la dirección de la
--   base; 414 140 4531; enlaza a su Instagram) e Instagram @cuatrobarrios.bk ("Cuatro Barrios BK Tequisquiapan", 830;
--   misma dirección y teléfono). Activas (publicación del 23 oct 2026). No publican horario.
-- Teléfono [CONFLICTO resuelto]: 414 140 4531 (sus cuentas y la ficha de tequis.travel) frente a 442 818 7225 (tt-dir y
--   PDF 2025): se usa el de sus cuentas.
-- Lo que publican (2025-2026): desayunos y brunch "preparados al momento" con café, fruta o jugo; pan con aguacate y
--   huevo, hot cakes, ensaladas, torta de cochinita, chilaquiles; chiles en nogada en temporada ($249); "Miércoles de
--   brunch"; "frente al Parque La Pila". Precio $ en Facebook -> budget.
-- Fotos de su Facebook, en sus mesas con la pared de fotos antiguas: pan con aguacate y huevo y hot cakes (fbid
--   1553651516780703 y 1553651510114037, oct 2026), chile en nogada (1531144889031366, sep 2026) y torta de cochinita
--   (1455159806629875, 1 jul 2026).
BEGIN;
UPDATE places SET
  phone_number = '414-140-4531',
  instagram_url = 'https://www.instagram.com/cuatrobarrios.bk/',
  facebook_url = 'https://www.facebook.com/CUATROBARRIOS.BK',
  short_description = $v$Bistró de desayunos y brunch frente al Parque La Pila$v$,
  full_description = $v$Bistró de cocina mexicana en la Plaza Los Arcos, locales 3 y 4, frente al Parque La Pila y a unos 400 metros de la Plaza Miguel Hidalgo. Sirve desayunos y brunch preparados al momento, como pan con aguacate y huevo, hot cakes, ensaladas y tortas como la de cochinita, con café, fruta o jugo, y en temporada chiles en nogada. Los miércoles hay brunch. Confirma horario antes de ir.$v$,
  price_range = 'budget',
  amenities = ARRAY[$v$Desayunos$v$]::text[],
  tags = ARRAY[$v$Mexicana$v$, $v$Familiar$v$, $v$Centro$v$]::text[],
  image_urls = ARRAY[
    $v$https://panel.tequismagico.com/uploads/lugares/cuatro-barrios-desayuno.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/cuatro-barrios-hot-cakes.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/cuatro-barrios-torta-cochinita.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/cuatro-barrios-chile-en-nogada.jpg$v$]::text[],
  thumbnail_url = $v$https://panel.tequismagico.com/uploads/lugares/cuatro-barrios-desayuno.jpg$v$,
  content_verified = true,
  updated_at = NOW()
WHERE id = 'f0b00918-f14b-54b4-b73b-bfab4434e882'; -- Cuatro Barrios Bistró Kitchen
COMMIT;
