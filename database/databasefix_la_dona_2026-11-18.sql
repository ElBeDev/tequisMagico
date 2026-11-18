-- APLICADA el 2026-11-18 en la base del VPS, con respaldo previo en /root/respaldos/places-20261118-ladona.sql.
-- Restaurante Gourmet La Doña: datos y fotos de sus cuentas oficiales (18 nov 2026).
-- Cuentas: Facebook facebook.com/LaDonaRestaurantTx ("La Doña Restaurant", 2.5 mil, 8 opiniones al 100 %; "La cocina
--   mexicana… a otro nivel. Fusionamos lo mejor de México con un toque gourmet internacional"; "Lun–Vie 9AM–9PM | Sáb
--   9AM–8PM | Dom 9AM–6P"; "Restaurante · $$"; "Carr. San Juan Del Río-Xilitla km 16.3" y 414 690 3855, iguales a la base,
--   tequis.travel, PDF 2025 y DENUE; enlaza a su Instagram) e Instagram @ladonarestauranttx (637; misma bio). Activas
--   (publicación del 14 nov 2026, marcada por Facebook como "Contenido de IA": no se usa).
-- Nombre: el letrero dice "La Doña Restaurant Gourmet"; se deja "Restaurante Gourmet La Doña" (cambiarlo movería la URL).
-- Lo que publican (2026): desayunos y "Brunch & Chill" con mimosas y spritz, pulpo, pescado en costra de ajonjolí,
--   coctelería, chiles en nogada en temporada, menús de temporada (Thanksgiving); "Haz tu reservación 414 690 3855".
-- Fotos de su Facebook: fachada con su letrero (fbid 1509789861165430, 23 jul 2026), pulpo (1602916691852746, 29 oct 2026;
--   recortada para quitar su logo) y pescado con espárragos (1495238052620611, 6 jul 2026; recortada para quitar sus
--   logos). Se descartó la del salón: tiene un velo de pasto borroso y su logo encima.
BEGIN;
UPDATE places SET
  instagram_url = 'https://www.instagram.com/ladonarestauranttx/',
  facebook_url = 'https://www.facebook.com/LaDonaRestaurantTx',
  short_description = $v$Cocina mexicana con toque gourmet, sobre la carretera a San Juan del Río$v$,
  full_description = $v$Restaurante familiar de cocina mexicana con toque gourmet internacional en la carretera San Juan del Río–Xilitla km 16.3, en Bordo Blanco, a unos 10 minutos del centro, en una casona de madera y piedra. Sirve desayunos y brunch con mimosas, platillos como pulpo o pescado en costra de ajonjolí, coctelería y, en temporada, chiles en nogada. Acepta reservaciones y abre todos los días desde las 9 de la mañana.$v$,
  schedule_json = $v${"lunes": "9:00–21:00", "martes": "9:00–21:00", "miércoles": "9:00–21:00", "jueves": "9:00–21:00", "viernes": "9:00–21:00", "sábado": "9:00–20:00", "domingo": "9:00–18:00"}$v$::jsonb,
  price_range = 'moderate',
  amenities = ARRAY[$v$Desayunos$v$, $v$Reservaciones$v$, $v$Bar$v$]::text[],
  tags = ARRAY[$v$Mexicana$v$, $v$Familiar$v$]::text[],
  image_urls = ARRAY[
    $v$https://panel.tequismagico.com/uploads/lugares/la-dona-fachada.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/la-dona-pulpo.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/la-dona-platillo.jpg$v$]::text[],
  thumbnail_url = $v$https://panel.tequismagico.com/uploads/lugares/la-dona-fachada.jpg$v$,
  content_verified = true,
  updated_at = NOW()
WHERE id = '7c0e8fd6-6315-57a0-a669-b174f4cca683'; -- Restaurante Gourmet La Doña
COMMIT;
