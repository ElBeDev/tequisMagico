-- APLICADA el 2026-11-18 en la base del VPS, con respaldo previo en /root/respaldos/places-20261118-japi.sql.
-- Jäpi: datos y fotos de sus cuentas oficiales (18 nov 2026).
-- Cuentas: Facebook facebook.com/vivejapimx ("Jäpi Restaurante & Cafetería", 2.8 mil, 94 % de 13 opiniones;
--   "Restaurante · $"; 414 118 2858, igual a la base, también como WhatsApp; grupokarola@gmail.com; servicios: consumo en
--   el lugar y mesas al aire libre) e Instagram @japi.restaurante ("Restaurante & Cafetería"; "Reserva al 414 118 2858";
--   "Calle Hacienda de la Asunción 205, Fundadores de Hacienda Grande", igual a la base). Última publicación: 30 oct 2026.
-- Horario: Facebook, "NUEVO HORARIO - Jueves, Viernes, Sábado y Lunes de 8 a 9 p.m. Domingo cerramos a las 7 p.m.";
--   Instagram, "Abiertos J, V, S, D, L de 8 a.m. a 9 p.m.". Se usa el de Facebook (precisa el domingo). Martes y
--   miércoles no abre. En feb 2025 abría solo hasta las 2 o las 5; en jun 2026 anunció "nuevos platillos".
-- Menú (historia destacada "Menú", de hace unos tres años): desayunos con café, jugo o fruta incluidos — huevos al gusto
--   $140, omeletes $150, molletes $110-130, chilaquiles $110-155, hot cakes $95-110, baguettes y sándwiches $105-125;
--   también especiales de temporada (pumpkin spice y calabaza en dulce, oct 2026) -> budget, como marca Facebook ("$").
-- Fotos de su Facebook: patio con sombrillas (foto de portada, fbid 1083867117121895, 30 may 2025), terraza con jardín
--   (1083865153788758, 30 may 2025), mesa puesta en el patio (998307889011152, 1 feb 2025) y desayuno de waffles y hot
--   cakes con el patio al fondo (883947930447149, 18 ago 2024).
BEGIN;
UPDATE places SET
  email = 'grupokarola@gmail.com',
  instagram_url = 'https://www.instagram.com/japi.restaurante/',
  facebook_url = 'https://www.facebook.com/vivejapimx',
  short_description = $v$Restaurante y cafetería con patio arbolado, del desayuno a la cena$v$,
  full_description = $v$Restaurante y cafetería en la calle Hacienda de la Asunción 205, en Hacienda Grande, con un patio de grava y árboles, sombrillas y mesas al aire libre. Es conocido por sus desayunos, que incluyen café, jugo o fruta: huevos al gusto, omeletes, chilaquiles, molletes, hot cakes, waffles y baguettes, y en temporada tiene especiales como el pumpkin spice. Ahora abre también para comer y cenar. Toma reservaciones por teléfono y WhatsApp. Cierra martes y miércoles.$v$,
  schedule_json = $v${"lunes": "8:00–21:00", "martes": "cerrado", "miércoles": "cerrado", "jueves": "8:00–21:00", "viernes": "8:00–21:00", "sábado": "8:00–21:00", "domingo": "8:00–19:00"}$v$::jsonb,
  whatsapp_number = '414-118-2858',
  price_range = 'budget',
  amenities = ARRAY[$v$Desayunos$v$, $v$Terraza$v$, $v$Reservaciones$v$]::text[],
  tags = ARRAY[$v$Café$v$]::text[],
  image_urls = ARRAY[
    $v$https://panel.tequismagico.com/uploads/lugares/japi-patio.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/japi-terraza.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/japi-mesa.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/japi-desayuno.jpg$v$]::text[],
  thumbnail_url = $v$https://panel.tequismagico.com/uploads/lugares/japi-patio.jpg$v$,
  content_verified = true,
  updated_at = NOW()
WHERE id = 'e2b736b6-d82c-5de9-b825-4a12bf787bf6'; -- Jäpi
COMMIT;
