-- APLICADA el 2026-11-18 en la base del VPS, con respaldo previo en /root/respaldos/places-20261118-estacion31.sql.
-- Estación 31: datos y fotos de sus cuentas oficiales (18 nov 2026).
-- Cuentas: Facebook facebook.com/estacion31tequis ("Estación 31", 2.2 mil; "Restaurante familiar · $$"; "Calle Ezequiel
--   montes, colonia centro"; "WhatsApp 4142192310/4146901903", los dos teléfonos que tenían en conflicto tequis.travel
--   y el PDF 2025; teléfono principal 414 219 2310) e Instagram @estacion31tx (3,185; misma bio). Activas (publicación del
--   17 nov 2026). Tienen otra sucursal en la Peña de Bernal (y una en San Juan del Río "en pausa").
-- Teléfono [CONFLICTO resuelto]: los dos son suyos; se usa 414 219 2310 (el de Facebook) y 414 690 1903 como WhatsApp.
-- Horario: su historia destacada "Horario" solo trae el de Bernal; el de Tequis no se publica: no se llena schedule_json.
-- Lo que publican (2026): "Restaurante & Terraza", "Del horno a tu mesa desde el 2021"; pizzas y pan en horno de leña,
--   desayunos y brunch (chilaquiles, conchas, café, jugos), hamburguesas, pastas, molcajetes; terraza con vista al Parque
--   La Pila; "Miércoles de buffet" de pizza, pasta y ensalada ($189); partidos de futbol; historia destacada "Mascotas"
--   con perros en la terraza.
-- Fotos de su Facebook, etiquetadas "en Parque La Pila, Tequisquiapan": letrero "Estación 31 Tequisquiapan" (fbid
--   1464725952374550, 7 oct 2026), pasillo de la entrada (1464725949041217, 7 oct 2026), terraza (1455260903321055,
--   27 sep 2026); y desayunos (1501063322074146, 13 nov 2026; recortada para quitar su logo). Reducidas a 1600 px.
BEGIN;
UPDATE places SET
  phone_number = '414-219-2310',
  whatsapp_number = '414-690-1903',
  instagram_url = 'https://www.instagram.com/estacion31tx/',
  facebook_url = 'https://www.facebook.com/estacion31tequis',
  short_description = $v$Restaurante y terraza con horno de leña, desayunos y pizzas, junto al Parque La Pila$v$,
  full_description = $v$Restaurante y terraza familiar en la calle Ezequiel Montes, a unos 300 metros de la Plaza Miguel Hidalgo, con vista al Parque La Pila. Desde 2021 hornea pizzas y pan en horno de leña; sirve desayunos y brunch, como chilaquiles y conchas con café, además de hamburguesas, pastas y molcajetes. Los miércoles hay bufet de pizza, pasta y ensalada, transmite partidos y recibe mascotas en la terraza. Tiene otra sucursal en la Peña de Bernal. Confirma horario antes de ir.$v$,
  price_range = 'moderate',
  amenities = ARRAY[$v$Desayunos$v$, $v$Terraza$v$, $v$Pet Friendly$v$]::text[],
  tags = ARRAY[$v$Pizza$v$, $v$Familiar$v$, $v$Centro$v$]::text[],
  image_urls = ARRAY[
    $v$https://panel.tequismagico.com/uploads/lugares/estacion-31-terraza.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/estacion-31-desayunos.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/estacion-31-letrero.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/estacion-31-entrada.jpg$v$]::text[],
  thumbnail_url = $v$https://panel.tequismagico.com/uploads/lugares/estacion-31-terraza.jpg$v$,
  content_verified = true,
  updated_at = NOW()
WHERE id = 'f45cea0b-b303-5a75-9090-975e85c3a0b6'; -- Estación 31
COMMIT;
