-- APLICADA el 2026-11-18 en la base del VPS, con respaldo previo en /root/respaldos/places-20261118-madreselva.sql.
-- Madre Selva Pizza: datos, menú y fotos de sus cuentas oficiales (18 nov 2026).
-- Cuentas: Facebook facebook.com/madreselvapizza ("Madre Selva pizza", 4.6 mil; "Pizza rústica, artesanal, hecha en
--   horno de piedra. Arma tu pizza con ingredientes frescos de la región"; "Pizzería · $$"; Morelos Norte 4, Centro,
--   414 273 2880 y madreselvapizza@gmail.com, iguales a la base; servicios: consumo en el lugar, terraza o mesas al aire
--   libre y retiro en el negocio; publicó el mismo 18 nov 2026) e Instagram @madreselvapizza ("Pizza artesanal en horno
--   de piedra", "Servicio a domicilio", mismo teléfono y dirección).
-- Horario (Facebook, actualizado hace unos dos años, la página sigue activa): lunes y miércoles a viernes de 14:00 a
--   21:30, sábado de 13:30 a 21:30, domingo de 13:30 a 19:40; martes cerrado.
-- Publicaciones: "Reservaciones / Pedidos: 414 273 2880".
-- Menú (historia destacada "MENÚ" de Instagram, ~jun 2026): "arma tu pizza o calzone", pizza desde $195 o calzone desde
--   $175 con ingredientes extra de $15, $35 y $45 (básicos como albahaca, arúgula de temporada o elote; favoritos como
--   cochinita pibil, queso de cabra, rajas poblanas o salmón; premium como anchoas, camarón, jamón serrano o queso
--   azul); entradas (jocoque $125, pan salado $80); ensaladas $150; corte de carne al horno; tortas en pan rústico
--   horneado en la casa $150-170; calzone de crema de avellana $150; aguas, limonadas y refrescos -> moderate.
-- Fotos de su Facebook: pizza con albahaca (foto de portada, fbid 1784885726567241, 25 oct 2026, recortada abajo),
--   salón (1748667116855769, 23 sep 2026), patio con escalera y plantas (1703641811358300, 8 ago 2026) y mesa del
--   interior (1738609824528165, 13 sep 2026). Las tres últimas recortadas arriba para quitar su logo.
BEGIN;
UPDATE places SET
  instagram_url = 'https://www.instagram.com/madreselvapizza/',
  facebook_url = 'https://www.facebook.com/madreselvapizza',
  short_description = $v$Pizza artesanal en horno de piedra que armas a tu gusto, junto a la plaza$v$,
  full_description = $v$Pizzería en Morelos Norte 4, a unos pasos de la Plaza Miguel Hidalgo, con salón y un patio con plantas y mesas de madera. La pizza es rústica, de horno de piedra, y se arma al gusto con ingredientes de la región, desde albahaca, elote o arúgula de temporada hasta cochinita pibil, queso de cabra, rajas poblanas, jamón serrano o camarón; también hay calzones, ensaladas, jocoque, tortas en pan rústico horneado en la casa y calzone dulce de crema de avellana. Toma reservaciones y pedidos por teléfono, con servicio a domicilio. Cierra los martes.$v$,
  schedule_json = $v${"lunes": "14:00–21:30", "martes": "cerrado", "miércoles": "14:00–21:30", "jueves": "14:00–21:30", "viernes": "14:00–21:30", "sábado": "13:30–21:30", "domingo": "13:30–19:40"}$v$::jsonb,
  price_range = 'moderate',
  amenities = ARRAY[$v$Terraza$v$, $v$Reservaciones$v$, $v$Para llevar$v$, $v$Delivery$v$]::text[],
  tags = ARRAY[$v$Pizza$v$, $v$Centro$v$]::text[],
  image_urls = ARRAY[
    $v$https://panel.tequismagico.com/uploads/lugares/madre-selva-pizza.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/madre-selva-salon.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/madre-selva-terraza.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/madre-selva-mesa.jpg$v$]::text[],
  thumbnail_url = $v$https://panel.tequismagico.com/uploads/lugares/madre-selva-pizza.jpg$v$,
  content_verified = true,
  updated_at = NOW()
WHERE id = '414caac2-cf00-5165-8417-26cd3e4c8063'; -- Madre Selva Pizza
COMMIT;
