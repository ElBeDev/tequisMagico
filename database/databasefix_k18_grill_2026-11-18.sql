-- APLICADA el 2026-11-18 en la base del VPS, con respaldo previo en /root/respaldos/places-20261118-k18.sql.
-- K-18 Grill: datos y fotos de sus cuentas oficiales (18 nov 2026).
-- Cuentas: Instagram @k18grill ("Kilómetro 18 Grill Restaurante", 17.1 mil; "El placer de la parrilla a tu medida";
--   "Horario: D-J 1pm-9pm, V y S 1pm-10pm"; sus carteles dan "Carr. Fed. 120 km 18" y "Reservaciones 414 291 7014") y
--   Facebook facebook.com/profile.php?id=100075862284434 ("K - 18 Grill Restaurante", 4.6 mil; "Carretera Federal 120
--   kilómetro 18", 414 291 7014 y k18grill@gmail.com, iguales a la base, tequis.travel y PDF 2025; "D-J 1pm a 9pm, V y S
--   1pm-11pm"). Activas (17 nov 2026).
-- Horario [CONFLICTO menor]: viernes y sábado cierran a las 22 h (Instagram) o 23 h (Facebook); se usa 22 h.
-- OJO: varias imágenes de Instagram están marcadas "Contenido generado con IA" (p. ej. la terraza con vista a la presa,
--   DdfG0IWCqBP) o tienen tamaños típicos de IA (832x1088, 1024x1360): no se usan.
-- Lo que publican (2025-2026): cortes (tomahawk), tuétanos, tiraditos, rabo de toro estofado, coliflor rostizada,
--   postres, coctelería y vinos; catas maridaje de tequila Don Julio (13 nov 2026); "vista a la presa" desde su terraza.
-- Amenidades: se quitan "Área de juegos" y "Música en vivo" (solo venían de la ficha de Turismo, sin confirmar en sus
--   cuentas) y se agrega "Reservaciones".
-- Fotos de su Facebook: tuétanos (foto de portada, fbid 175671874971554, 6 sep 2022; recortada para quitar su logo) y,
--   de su cata del 17 nov 2026 (fotos de celular, sin marca de IA): mesa con copas (1187580627114002), tiradito
--   (1187580620447336) y postre (1187580637114001).
BEGIN;
UPDATE places SET
  instagram_url = 'https://www.instagram.com/k18grill/',
  facebook_url = 'https://www.facebook.com/profile.php?id=100075862284434',
  short_description = $v$Cortes a la parrilla y coctelería, rumbo a San Juan del Río$v$,
  full_description = $v$Restaurante de cortes a la parrilla sobre la carretera federal 120, en el km 18, rumbo a San Juan del Río y a unos cinco minutos del centro, con terraza. Sirve cortes como el tomahawk, tuétanos, tiraditos, rabo de toro estofado y postres, con coctelería y vinos, y organiza catas maridaje de tequila. Acepta reservaciones y abre todos los días desde la 1 de la tarde.$v$,
  schedule_json = $v${"lunes": "13:00–21:00", "martes": "13:00–21:00", "miércoles": "13:00–21:00", "jueves": "13:00–21:00", "viernes": "13:00–22:00", "sábado": "13:00–22:00", "domingo": "13:00–21:00"}$v$::jsonb,
  amenities = ARRAY[$v$Bar$v$, $v$Terraza$v$, $v$Reservaciones$v$]::text[],
  tags = ARRAY[$v$Cortes$v$, $v$Familiar$v$]::text[],
  image_urls = ARRAY[
    $v$https://panel.tequismagico.com/uploads/lugares/k18-tuetanos.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/k18-tiradito.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/k18-mesa.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/k18-postre.jpg$v$]::text[],
  thumbnail_url = $v$https://panel.tequismagico.com/uploads/lugares/k18-tuetanos.jpg$v$,
  content_verified = true,
  updated_at = NOW()
WHERE id = '5b07e8a9-8fba-5c46-8459-76336345eb8a'; -- K-18 Grill
COMMIT;
