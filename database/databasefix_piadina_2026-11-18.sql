-- APLICADA el 2026-11-18 en la base del VPS, con respaldo previo en /root/respaldos/places-20261118-piadina.sql.
-- Piadina Beer & Kitchen: datos, menú y fotos de su web propia y sus cuentas oficiales (18 nov 2026).
-- Web propia: lapiadinakitchen.wixsite.com/piadina (Wix gratuito; la enlaza su Facebook y ella enlaza a su Facebook e
--   Instagram). Da "TEL. 55 1011 8296" y "Av. Juárez Poniente 8, Colonia Centro", iguales a la base, el PDF 2025 y el
--   DENUE; correo lapiadinakitchen@gmail.com. El dominio del DENUE, piadinabeerykitchen.com.mx, sigue sin resolver.
-- Cuentas: Facebook facebook.com/Piadinabeer ("Piadina Beer & Kitchen", 1.3 mil, 24 opiniones; "Restaurante · $$";
--   "Av. Juárez No. 8"; botón "Reservar"; publicación del 19 jul 2026) e Instagram @piadinabeerandkitchen.
-- Web, "Acerca de nosotros": "un concepto único inspirado en los sabores de Italia y creado por la Chef Samantha
--   Aguirre"; la piadina es una masa fina de harina de trigo, aceite de oliva, sal y agua que se cocina al momento en la
--   plancha y se rellena. "Contáctanos": reservaciones al 551 011 8296; horario miércoles, jueves y domingo de 14:00 a
--   22:30, viernes y sábado de 14:00 a 23:30 (lunes y martes no aparecen; Facebook marcaba "Abre pronto" un miércoles a
--   mediodía).
-- Menú (web): entradas $65-310 (aceitunas, patatas bravas, croquetas de jamón serrano, tapas, pinchos, camarones,
--   tabla mixta de quesos de la región y carnes frías), ensaladas $130-155, piadinas desde $150 (una vegetariana), pizzas
--   tradicionales de 45 y 25 cm (margarita $190), emparedados, postres; cervezas nacionales $45-55, micheladas y
--   cervezas artesanales e importadas -> moderate.
-- Fotos de su web (galería, archivos originales en static.wixstatic.com): pizza margarita (3acc4c_8c5fd3f3…, recortada
--   para quitar la marca "PIADINA") y cerveza Salvajita en la barra con su letrero al fondo (3acc4c_4a82e7e8…). Las demás
--   de la galería son carteles o tienen clientes.
BEGIN;
UPDATE places SET
  website = 'https://lapiadinakitchen.wixsite.com/piadina',
  instagram_url = 'https://www.instagram.com/piadinabeerandkitchen/',
  facebook_url = 'https://www.facebook.com/Piadinabeer',
  short_description = $v$Piadinas, pizzas y cerveza artesanal de inspiración italiana, junto a la plaza$v$,
  full_description = $v$Restaurante de inspiración italiana de la chef Samantha Aguirre en la Av. Juárez Poniente 8, a unos 80 metros de la Plaza Miguel Hidalgo. Su especialidad es la piadina, un pan plano de harina de trigo y aceite de oliva que se cocina al momento en la plancha y se rellena; también sirve entradas para compartir, como patatas bravas, croquetas de jamón serrano y tablas de quesos de la región y carnes frías, ensaladas, pizzas y emparedados, con cervezas nacionales, artesanales e importadas. Tiene opciones vegetarianas y toma reservaciones por teléfono. Abre de miércoles a domingo desde las 2 de la tarde.$v$,
  schedule_json = $v${"lunes": "cerrado", "martes": "cerrado", "miércoles": "14:00–22:30", "jueves": "14:00–22:30", "viernes": "14:00–23:30", "sábado": "14:00–23:30", "domingo": "14:00–22:30"}$v$::jsonb,
  price_range = 'moderate',
  amenities = ARRAY[$v$Reservaciones$v$, $v$Bar$v$]::text[],
  tags = ARRAY[$v$Italiana$v$, $v$Pizza$v$, $v$Centro$v$]::text[],
  image_urls = ARRAY[
    $v$https://panel.tequismagico.com/uploads/lugares/piadina-pizza.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/piadina-cerveza.jpg$v$]::text[],
  thumbnail_url = $v$https://panel.tequismagico.com/uploads/lugares/piadina-pizza.jpg$v$,
  content_verified = true,
  updated_at = NOW()
WHERE id = 'a523851f-5b74-5f79-bde5-bc11a60d8e58'; -- Piadina Beer & Kitchen
COMMIT;
