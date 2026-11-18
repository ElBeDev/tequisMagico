-- APLICADA el 2026-11-18 en la base del VPS, con respaldo previo en /root/respaldos/places-20261118-saborami.sql.
-- Sabor a Mí: datos y fotos de sus cuentas oficiales (18 nov 2026).
-- Cuentas: Facebook facebook.com/saboramitequisquiapan ("Sabor a Mí Cocina Mexicana", 685; categoría "Aeropuerto",
--   error de la página; "Juarez #1 Col. Centro", la dirección de la base; 414 140 5028, igual a la base, tequis.travel y
--   el DENUE; botón de WhatsApp al 414 118 0011) e Instagram @saboramitequisquiapan ("Sabor a Mí", 408; 27
--   publicaciones; "Juarez #1 Col. Centro").
-- Teléfono [CONFLICTO resuelto]: 414 140 5028 (Facebook, tequis.travel y DENUE) frente a 427 119 6516 (PDF 2025).
-- Actividad: la última publicación de Facebook es del 30 ago 2022 (menú de Noche Mexicana) y la de Instagram del 4 sep
--   2020. El DENUE lo tiene con alta 2024-11 ("Saborami"), así que operaba a fines de 2024, pero no hay nada de 2026: se
--   queda con content_verified = false. Pendiente: confirmar que siga abierto.
-- Lo que publican (2020-2022): desayunos (hot cakes, chilaquiles), pozole (2x1 martes y jueves en 2020), tacos de
--   arrachera, guacamole en molcajete, gorditas, menú ejecutivo y chiles en nogada en temporada. Precios de 2020-2022
--   (menú ejecutivo "desde $69", Noche Mexicana $890): demasiado viejos, no se pone price_range. Sin horario publicado.
-- Fotos de su Facebook, del 4 sep 2020 (sesión propia: la tabla y la servilleta llevan su logo): pozole verde (fbid
--   645188836126487), tacos de arrachera (645190352793002) y guacamole (645189519459752).
BEGIN;
UPDATE places SET
  whatsapp_number = '414-118-0011',
  instagram_url = 'https://www.instagram.com/saboramitequisquiapan/',
  facebook_url = 'https://www.facebook.com/saboramitequisquiapan',
  short_description = $v$Cocina mexicana, desayunos y pozole a unos pasos de la plaza$v$,
  full_description = $v$Restaurante de cocina mexicana en la Av. Juárez Poniente 1, a unos 40 metros de la Plaza Miguel Hidalgo, con ambiente familiar. En sus redes muestra desayunos como hot cakes y chilaquiles, pozole, tacos de arrachera, guacamole en molcajete, gorditas y, en temporada, chiles en nogada. Confirma horario antes de ir.$v$,
  amenities = ARRAY[$v$Desayunos$v$]::text[],
  image_urls = ARRAY[
    $v$https://panel.tequismagico.com/uploads/lugares/sabor-a-mi-pozole.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/sabor-a-mi-tacos.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/sabor-a-mi-guacamole.jpg$v$]::text[],
  thumbnail_url = $v$https://panel.tequismagico.com/uploads/lugares/sabor-a-mi-pozole.jpg$v$,
  content_verified = false,
  updated_at = NOW()
WHERE id = '8f1db728-d1ad-518d-9fb7-bdd1af0deb06'; -- Sabor a Mí
COMMIT;
