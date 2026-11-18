-- APLICADA el 2026-11-18 en la base del VPS, con respaldo previo en /root/respaldos/places-20261118-cilantro.sql.
-- Cilantro y Perejil: nueva dirección, datos y fotos de sus cuentas oficiales (18 nov 2026).
-- Cuentas: Facebook facebook.com/cilantroyperejil ("Cilantro y Perejil", 6.9 mil, 681 opiniones; fundado el 1 ago
--   1997; rango de precios $$$; "Outdoor seating"; botón "Llamar" al 414 273 4751, el teléfono de la base, tequis.travel
--   y el DENUE; dirección "Calle 5 de Mayo # 6, Planta Alta") e Instagram @cilantroyperejiltx ("Cilantro & Perejil",
--   1,237; "Calle 5 de Mayo #6"). Activas (publicación del 17 oct 2026).
-- Dirección [CAMBIO]: la base tenía Niños Héroes 2 (DENUE de 2010 y tequis.travel). Anunciaron "¡Cambiamos!" y luego
--   "¡Abrimos nuevamente! Les esperamos a partir del 1 de abril en 5 de Mayo #6" (Facebook, 29 mar 2026), y "Estamos
--   dentro del Hotel Casa Blanca en Tequisquiapan. Calle 5 de Mayo No. 6" (11 sep 2026). Pin: el del DENUE del Hotel
--   Casa Blanca (id 6381508, "Calle 5 De Mayo Centro"), a unos 150 m de la Plaza Miguel Hidalgo.
-- Horario [CONFLICTO, no se pone]: la bio de Instagram dice viernes y sábado 12-20 h y domingo 9-20 h, pero Facebook
--   anunció "Estamos abiertos desde las 8:00 am con desayunos" (15 may 2026).
-- Lo que publican (2024-2026): comida mexicana, desayunos y brunch, chile en nogada en temporada, "la mejor vista
--   de Tequisquiapan" desde la planta alta, con balcón sobre la calle. Logo nuevo "Restaurante • Bar" (28 abr 2026).
-- Fotos de su Facebook, del local nuevo: comedor (fbid 1718027823657881) y balcón (1718027790324551), ambas del 18 sep
--   2026, y fachada del hotel con su letrero (1711068327687164, 11 sep 2026). Se descarta el desayuno del Día de las
--   Madres (Instagram DYIRvUSmFp7, 9 may 2026, y Facebook): lleva la marca ✦ de imágenes generadas con Gemini.
BEGIN;
UPDATE places SET
  address = $v$5 de Mayo 6, planta alta (Hotel Casa Blanca), Centro$v$,
  latitude = 20.5214439,
  longitude = -99.8925086,
  instagram_url = 'https://www.instagram.com/cilantroyperejiltx/',
  facebook_url = 'https://www.facebook.com/cilantroyperejil',
  short_description = $v$Restaurante bar de cocina mexicana con balcón, en el Hotel Casa Blanca$v$,
  full_description = $v$Restaurante bar de cocina mexicana, abierto desde 1997, que desde abril de 2026 está en la planta alta del Hotel Casa Blanca, en la calle 5 de Mayo 6, a unos 150 metros de la Plaza Miguel Hidalgo. Tiene comedor y un balcón con vista a la calle. Sirve desayunos y brunch, comida mexicana y, en temporada, chiles en nogada. Confirma horario antes de ir.$v$,
  price_range = 'expensive',
  amenities = ARRAY[$v$Desayunos$v$, $v$Terraza$v$, $v$Bar$v$]::text[],
  tags = ARRAY[$v$Mexicana$v$, $v$Centro$v$]::text[],
  image_urls = ARRAY[
    $v$https://panel.tequismagico.com/uploads/lugares/cilantro-y-perejil-comedor.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/cilantro-y-perejil-balcon.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/cilantro-y-perejil-fachada.jpg$v$]::text[],
  thumbnail_url = $v$https://panel.tequismagico.com/uploads/lugares/cilantro-y-perejil-comedor.jpg$v$,
  content_verified = true,
  updated_at = NOW()
WHERE id = '3916bf0d-1cb0-540c-90af-9744c61dcda0'; -- Cilantro y Perejil
COMMIT;
