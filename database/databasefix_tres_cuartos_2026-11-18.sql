-- APLICADA el 2026-11-18 en la base del VPS, con respaldo previo en /root/respaldos/places-20261118-trescuartos.sql.
-- Tres Cuartos Cocina de Brasa: datos y fotos de sus cuentas oficiales (18 nov 2026).
-- Cuentas: Facebook facebook.com/trescuartoscocinadebrasa ("3/4 cocina de brasa", verificada, 2.6 mil; "Restaurante de
--   carnes · $$$"; "una cocina de brasa contemporáneo que mezcla lo tradicional de la parrilla con un ambiente
--   industrial, junto con una terraza inigualable"; teléfono 414 120 6545, el de la base y su ficha de tequis.travel;
--   "Morelos Norte 1C-C, Centro") e Instagram @trescuartos_cocinadebrasa (9,058; "Night Club • Sábado / Cocina de Brasa •
--   Martes a Domingo / Desayunos • Sábado & Domingo"; enlaza a ese Facebook). Activas (publicación del 16 nov 2026).
-- Su "web" trescuartosrestaurante.com es una plantilla de Wix vacía ("© 2035 Nombre del sitio"): no cuenta como web propia.
-- Dirección [CONFLICTO resuelto]: la base tenía "Andador Juárez 1" (ficha de tequis.travel); sus cuentas dan Morelos Norte
--   1C-C (igual que tt-dir). El pin se queda junto a la plaza: sus fotos muestran la terraza frente al templo.
-- Horario (Facebook, 23 ene 2026): "Martes a Domingo 1:00 pm - 10:30 pm"; desayunos sábado y domingo (sin hora) y night
--   club los sábados.
-- Lo que publican (2026): ribeye de 500 g calidad Sterling al carbón en horno Josper, aguachile de ribeye, rollos de sushi
--   y platillos de inspiración asiática, pastas; terraza con vista a la Plaza Miguel Hidalgo y al templo; cenas de Año
--   Nuevo; DJ y fiesta los sábados.
-- Fotos de su Facebook: terraza con el templo de fondo y vista de la plaza de noche (fbid 1575142747948672 y
--   1575142741282006, 18 abr 2026), aguachile de ribeye (1501867431942871, 23 ene 2026) y rollo de sushi
--   (1444159181047030, 16 nov 2025).
BEGIN;
UPDATE places SET
  address = $v$Morelos Norte 1C-C, Centro$v$,
  instagram_url = 'https://www.instagram.com/trescuartos_cocinadebrasa/',
  facebook_url = 'https://www.facebook.com/trescuartoscocinadebrasa',
  short_description = $v$Cocina de brasa con terraza frente a la plaza y club los sábados$v$,
  full_description = $v$Cocina de brasa contemporánea con terraza frente a la Plaza Miguel Hidalgo y vista al templo, en la calle Morelos Norte. Prepara cortes al carbón en horno Josper, como el ribeye de 500 g, y platillos de inspiración asiática, como rollos de sushi y un aguachile de ribeye. La cocina abre de martes a domingo de 13:00 a 22:30; los fines de semana también sirve desayunos y los sábados en la noche funciona como club con DJ.$v$,
  schedule_json = $v${"lunes": "cerrado", "martes": "13:00–22:30", "miércoles": "13:00–22:30", "jueves": "13:00–22:30", "viernes": "13:00–22:30", "sábado": "13:00–22:30", "domingo": "13:00–22:30"}$v$::jsonb,
  price_range = 'expensive',
  amenities = ARRAY[$v$Terraza$v$, $v$Desayunos$v$, $v$Bar$v$]::text[],
  tags = ARRAY[$v$Cortes$v$, $v$De noche$v$, $v$Centro$v$]::text[],
  image_urls = ARRAY[
    $v$https://panel.tequismagico.com/uploads/lugares/tres-cuartos-terraza.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/tres-cuartos-aguachile.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/tres-cuartos-vista.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/tres-cuartos-sushi.jpg$v$]::text[],
  thumbnail_url = $v$https://panel.tequismagico.com/uploads/lugares/tres-cuartos-terraza.jpg$v$,
  content_verified = true,
  updated_at = NOW()
WHERE id = 'afd3bca6-5d48-58f7-938a-e25e4629d9f9'; -- Tres Cuartos Cocina de Brasa
COMMIT;
