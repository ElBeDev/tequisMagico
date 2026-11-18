-- APLICADA el 2026-11-18 en la base del VPS, con respaldo previo en /root/respaldos/places-20261118-rincon.sql.
-- El Rincón de Tequis: datos y fotos de su cuenta oficial (18 nov 2026).
-- Cuenta: Facebook facebook.com/p/El-Rincón-de-Tequis-100090605695858 ("El Rincón de Tequis", 240; "Un lugar de
--   tradición, gastronomía mexicana"; "Restaurante · $$"; "Andador Morelos #20 esq. 5 de Mayo", la dirección de la base;
--   "Dine-in · Outdoor seating"; teléfono 414 109 4153). Activa (publicación del 17 oct 2026).
-- El Instagram que se dio (@elrincondetx, 4 seguidores, 18 publicaciones, la última de jul 2023) no muestra dirección,
--   teléfono ni web y su Facebook no lo enlaza: no se puede confirmar como oficial, no se guarda.
-- Teléfono [CONFLICTO resuelto]: la base tenía 414 688 0439 (tt-dir y un renglón del PDF 2025); su Facebook y sus
--   carteles dan 414 109 4153, el otro renglón del PDF ("Rincón de Tequis"). Se usa el de su Facebook.
-- Lo que publica (17 oct 2026): "desayunos, ya sea en paquete o a la carta… enchiladas queretanas, omelet's, huevos al
--   gusto, chilaquiles, machaca con huevo, fruta, jugos, café, chocolate caliente. Los esperamos todos los días de 9:00am
--   a 1:00pm (miércoles cerramos). La comida inicia a la 1:00pm." No dice a qué hora cierra: no se llena schedule_json.
--   Sus carteles lo presentan como "Restaurant familiar".
-- Fotos de su Facebook, del 5 may 2026: sopa azteca (fbid 925900863773428; recortada para quitar el rótulo "Sopa
--   Azteca"), plato de fruta (925900520440129) y mesa puesta (925900430440138). El resto son carteles.
BEGIN;
UPDATE places SET
  phone_number = '414-109-4153',
  facebook_url = 'https://www.facebook.com/p/El-Rinc%C3%B3n-de-Tequis-100090605695858/',
  short_description = $v$Desayunos y comida mexicana en la esquina de Morelos y 5 de Mayo$v$,
  full_description = $v$Restaurante familiar de cocina mexicana en la esquina del Andador Morelos 20 con 5 de Mayo, a unos 130 metros de la Plaza Miguel Hidalgo, con mesas adentro y al aire libre. Sirve desayunos en paquete o a la carta, como enchiladas queretanas, omelettes, huevos al gusto, chilaquiles y machaca con huevo, con fruta, jugos, café y chocolate caliente, y a mediodía comida mexicana, como la sopa azteca. Abre todos los días menos los miércoles: desayunos de 9 a 13 h y comida desde la 1 de la tarde.$v$,
  price_range = 'moderate',
  amenities = ARRAY[$v$Desayunos$v$, $v$Terraza$v$]::text[],
  tags = ARRAY[$v$Mexicana$v$, $v$Familiar$v$, $v$Centro$v$]::text[],
  image_urls = ARRAY[
    $v$https://panel.tequismagico.com/uploads/lugares/el-rincon-de-tequis-sopa-azteca.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/el-rincon-de-tequis-fruta.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/el-rincon-de-tequis-mesa.jpg$v$]::text[],
  thumbnail_url = $v$https://panel.tequismagico.com/uploads/lugares/el-rincon-de-tequis-sopa-azteca.jpg$v$,
  content_verified = true,
  updated_at = NOW()
WHERE id = '6a55e6e8-3157-5406-8be6-966da5449be2'; -- El Rincón de Tequis
COMMIT;
