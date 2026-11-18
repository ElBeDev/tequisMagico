-- APLICADA el 2026-11-18 en la base del VPS, con respaldo previo en /root/respaldos/places-20261118-suelem.sql.
-- Casa Suelem: datos, menú y fotos de sus cuentas oficiales (18 nov 2026).
-- Cuentas: Facebook facebook.com/casasuelemtequis ("Casa Suelem", 364; "Restaurante"; "C. Morelos #21, Centro",
--   la dirección de la base; 414 104 1425, igual a la base, tequis.travel, PDF 2025 y DENUE;
--   casasuelemtequisquiapan@gmail.com) e Instagram @casasuelem ("Casa Suelem", 1,056; 59 publicaciones; enlaza a
--   linktr.ee/casasuelem, que lleva a su menú, carta de vinos, Sunday Brunch, WhatsApp y Facebook). Activas
--   (publicación del 18 sep 2026).
-- Reservas por WhatsApp al mismo (414) 104 1425 (Instagram, 18 sep 2026).
-- Horario (bio de Instagram): miércoles y jueves 14-21 h, viernes 14-22 h, sábado 14-23 h, domingo 10-19 h; lunes y
--   martes no aparecen.
-- Menú (heyzine.com/flip-book/17ce689366.html, desde su Linktree): "nuestra especialidad, las carnes maduradas";
--   tostadas de pulpo y de New York madurado $200, tamal de frijol negro $120, croquetas, tiradito y calamares
--   $200-380, ensaladas $200-250, menú degustación de tres tacos $370, ravioles de barbacoa de chivo $250, salmón y
--   pesca del día $420, chamorro $410, estofado de chivo madurado $425, hamburguesa de res prime madurada $320, barbacoa
--   de chivo al estilo Hidalgo (horno de piso, pencas de maguey, tortillas hechas a mano, $1.00/g) y cortes Black Angus
--   madurados en seco 15, 30 y 71 días (Argentina, EE. UU./Canadá y México, $2.0-3.0/g) -> expensive.
--   Instagram: coctelería de autor y mocktails, brunch los domingos, café Kopi Luwak.
-- Fotos: comedor (Facebook, fbid 122151673868171069, 25 jun 2024) y barra (122151436406171069, 24 jun 2024; reducida a
--   1600 px), el mismo salón que se ve en su Instagram de 2026; interior con tres cocteles (Instagram Ddcytz4DRFj, 18 sep
--   2026, primera imagen; reducida a 1600 px).
BEGIN;
UPDATE places SET
  whatsapp_number = '414-104-1425',
  instagram_url = 'https://www.instagram.com/casasuelem/',
  facebook_url = 'https://www.facebook.com/casasuelemtequis',
  short_description = $v$Alta cocina mexicana y cortes madurados en el Andador Morelos$v$,
  full_description = $v$Restaurante de alta cocina mexicana del chef Adán Flores en el Andador Morelos 21, a unos 120 metros de la Plaza Miguel Hidalgo. Su especialidad son las carnes maduradas en seco: cortes Black Angus de Argentina, Estados Unidos y México al grill, y barbacoa de chivo al estilo Hidalgo, cocida en horno de piso con pencas de maguey y servida con tortillas hechas a mano. La carta tiene además tostadas, tamales, tacos en menú de degustación, pastas hechas en casa y pescados. Tiene barra de coctelería de autor y carta de vinos, sirve brunch los domingos y toma reservaciones por WhatsApp.$v$,
  schedule_json = $v${"lunes": "cerrado", "martes": "cerrado", "miércoles": "14:00–21:00", "jueves": "14:00–21:00", "viernes": "14:00–22:00", "sábado": "14:00–23:00", "domingo": "10:00–19:00"}$v$::jsonb,
  price_range = 'expensive',
  amenities = ARRAY[$v$Reservaciones$v$, $v$Bar$v$]::text[],
  tags = ARRAY[$v$Mexicana$v$, $v$Cortes$v$, $v$Centro$v$]::text[],
  image_urls = ARRAY[
    $v$https://panel.tequismagico.com/uploads/lugares/casa-suelem-comedor.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/casa-suelem-cocteles.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/casa-suelem-barra.jpg$v$]::text[],
  thumbnail_url = $v$https://panel.tequismagico.com/uploads/lugares/casa-suelem-comedor.jpg$v$,
  content_verified = true,
  updated_at = NOW()
WHERE id = '4d853372-3004-5594-948d-9ede7923ca4c'; -- Casa Suelem
COMMIT;
