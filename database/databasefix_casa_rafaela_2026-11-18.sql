-- APLICADA el 2026-11-18 en la base del VPS, con respaldo previo en /root/respaldos/places-20261118-rafaela.sql.
-- Casa Rafaela: datos y fotos de sus cuentas oficiales (18 nov 2026).
-- Cuentas: Facebook facebook.com/p/Casa-Rafaela-Tequisquiapan-100083982361371 ("Casa Rafaela Tequisquiapan", 593;
--   "Restaurante"; "Juárez Oriente #5 Col Centro", la dirección de la base; teléfono 414 140 4767, el de la base y de
--   tequis.travel; enlaza al Instagram) e Instagram @casa.rafaela (552; 98 publicaciones; "Horario: Lu- Do de 8 am -
--   10 pm"; "Av. Juárez Oriente # 5, Col. Centro").
-- Teléfono [CONFLICTO resuelto]: 414 140 4767 (Facebook y tequis.travel) frente a 414 112 0115 (PDF 2025): gana el de
--   su Facebook.
-- Dirección: Juárez Oriente 5 en las dos cuentas; un cartel de sep 2025 dice "Av. Juárez Oriente #8" (errata o
--   número viejo); se queda el 5.
-- Actividad: la última publicación es del 3 sep 2025 en Facebook (cata con Vinícola Terra Salvador, 6 sep 2025) y del
--   20 abr 2025 en Instagram; las opiniones de Facebook llegan a ene 2024. Sin señal de cierre, pero tampoco de actividad
--   en 2026: se queda con content_verified = false. Pendiente: confirmar que siga abierto.
-- Lo que publican (2024-2025): cocina mexicana (pozole rojo, enchiladas, chilaquiles, menudo los fines de semana con
--   tortillas hechas a mano), hamburguesas al carbón, mariscos; jardín y comedor; "abiertos de lunes a domingo"
--   (2 mar 2024); música en vivo (rock, tríos, cenas concierto, may 2024-may 2025); "reserva ahora tu mesa"; buffet de
--   noche mexicana en septiembre; área infantil y festejos del Día del Niño; #petfriendly en sus publicaciones (may 2024).
--   Precios: parrillada para dos con dos copas de vino $550 (feb 2025) -> moderate.
-- Fotos de su Facebook: comedor con mural de mazorcas (fbid 374774925331917, 2 mar 2024), tortillas en el comal
--   (378191328323610, 8 mar 2024) y pozole rojo (361958819946861, 9 feb 2024). Se descartan carteles, fotos de clientes y
--   las de grupos musicales.
BEGIN;
UPDATE places SET
  instagram_url = 'https://www.instagram.com/casa.rafaela/',
  facebook_url = 'https://www.facebook.com/p/Casa-Rafaela-Tequisquiapan-100083982361371/',
  short_description = $v$Cocina mexicana con jardín, música en vivo y área infantil, cerca de la plaza$v$,
  full_description = $v$Restaurante de cocina mexicana en la Av. Juárez Oriente 5, a unos 170 metros de la Plaza Miguel Hidalgo, con comedor y jardín. Sirve pozole, enchiladas y chilaquiles, hamburguesas al carbón y, los fines de semana, menudo con tortillas hechas a mano. Tiene área infantil, acepta reservaciones y organiza tardes de música en vivo y cenas especiales. Confirma horario antes de ir.$v$,
  schedule_json = $v${"lunes": "8:00–22:00", "martes": "8:00–22:00", "miércoles": "8:00–22:00", "jueves": "8:00–22:00", "viernes": "8:00–22:00", "sábado": "8:00–22:00", "domingo": "8:00–22:00"}$v$::jsonb,
  price_range = 'moderate',
  amenities = ARRAY[$v$Música en vivo$v$, $v$Reservaciones$v$, $v$Área de juegos$v$, $v$Pet Friendly$v$]::text[],
  tags = ARRAY[$v$Mexicana$v$, $v$Familiar$v$, $v$Centro$v$]::text[],
  image_urls = ARRAY[
    $v$https://panel.tequismagico.com/uploads/lugares/casa-rafaela-comedor.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/casa-rafaela-pozole.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/casa-rafaela-tortillas.jpg$v$]::text[],
  thumbnail_url = $v$https://panel.tequismagico.com/uploads/lugares/casa-rafaela-comedor.jpg$v$,
  content_verified = false,
  updated_at = NOW()
WHERE id = 'fb8a71ab-3f14-5897-b37e-70e2db586dd2'; -- Casa Rafaela
COMMIT;
