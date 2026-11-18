-- APLICADA el 2026-11-18 en la base del VPS, con respaldo previo en /root/respaldos/places-20261118-museo.sql.
-- Museo del Queso y el Vino: datos y fotos de su cuenta oficial (18 nov 2026).
-- Cuenta: Facebook facebook.com/MuseodelQuesoydelVino ("Museo del Queso y del Vino Restaurante", 2.6 mil, 463
--   opiniones; "Bar de vinos · $$"; botón "Llamar" al 414 273 6485, el de la base, tequis.travel, PDF 2025 y DENUE;
--   enlaza a quesosvai.com; "Disfruta de platillos auténticos y sabrosas pizzas a la leña, elaboradas con quesos VAI,
--   todo esto acompañado por vinos, dulces y cerveza de la región"). No publica dirección.
-- El Instagram que se dio (@museodelquesoydelvino, 14 seguidores, 1 publicación de may 2021, "By fincavai", "Abierto de
--   10:00 am — 21:00 pm") no da dirección, teléfono ni web y su Facebook no lo enlaza: no se guarda, ni su horario.
-- Actividad: la última publicación de Facebook es del 19 feb 2023 y la última foto del 12 nov 2022; un comentario de
--   2025 dice que no contestan su número. Sin señal de 2023 en adelante: se queda con content_verified = false.
--   Pendiente: confirmar que siga abierto. El nombre se deja igual (cambiarlo movería la URL de la ficha).
-- Fotos de su Facebook, de jul 2022: patio con bugambilias (fbid 5266501033428568, 21 jul), tabla de quesos con vinos
--   (5272219412856730, 23 jul) y pizza margarita con vino Tierra de Alonso (5210286229050049, 1 jul). Casi todas las
--   demás son de clientes.
BEGIN;
UPDATE places SET
  facebook_url = 'https://www.facebook.com/MuseodelQuesoydelVino',
  short_description = $v$Restaurante y bar de vinos de Quesos VAI, con patio y pizzas a la leña$v$,
  full_description = $v$Restaurante y bar de vinos de Quesos VAI en la calle Salvador Michaus, a unos 120 metros de la Plaza Miguel Hidalgo, con mesas en un patio con bugambilias. Sirve platillos mexicanos y pizzas a la leña hechas con quesos VAI, con vinos, dulces y cerveza de la región. Confirma horario antes de ir.$v$,
  price_range = 'moderate',
  amenities = ARRAY[$v$Terraza$v$, $v$Bar$v$, $v$Vinos locales$v$]::text[],
  tags = ARRAY[$v$Pizza$v$, $v$Centro$v$]::text[],
  image_urls = ARRAY[
    $v$https://panel.tequismagico.com/uploads/lugares/museo-queso-vino-patio.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/museo-queso-vino-quesos.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/museo-queso-vino-pizza.jpg$v$]::text[],
  thumbnail_url = $v$https://panel.tequismagico.com/uploads/lugares/museo-queso-vino-patio.jpg$v$,
  content_verified = false,
  updated_at = NOW()
WHERE id = '60c6ebb2-1ff9-5f74-97e8-aa3899815dbf'; -- Museo del Queso y el Vino
COMMIT;
