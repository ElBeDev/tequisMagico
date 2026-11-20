-- APLICADA el 2026-11-19 en la base del VPS, con respaldo previo en /root/respaldos/places-20261119-babu.sql.
-- Hecho en Babu: datos y fotos de su web propia (19 nov 2026). Era el único lugar de experiencias con foto genérica.
-- Web hechoenbabu.com (redirige a /en o /fr; el título aún dice "Berlin", de la plantilla): "Paseo Del Jazmin #8,
--   Tequisquiapan", +52 414 109 1951 (el de la base), hechoenbabu@gmail.com; "proyecto que comenzó su andadura en 1989
--   en la Ciudad de México, dedicado a la creación de arte a partir del vidrio… más de diez técnicas… transformación
--   de botellas de vino"; cursos modulares, talleres de arte en grupo, piezas personalizadas, exhibiciones y tienda en
--   línea. Facebook facebook.com/hechoenbabu (2.2 mil; "transforma el vidrio de botellas de vino, licor y perfume en
--   arte… experiencias de 'Cata de vidrio'… lámparas, mesas, espejos, atrapa sueños, móviles"; catálogo por WhatsApp),
--   activo: publicó el 17 nov 2026 -> content_verified = true.
-- Fotos de su web: lámpara de hojas, atrapasueños, farol, mural de viñedo, platos, botellas aplanadas y paneles.
BEGIN;
UPDATE places SET
  website = 'https://hechoenbabu.com',
  email = 'hechoenbabu@gmail.com',
  whatsapp_number = '414-109-1951',
  facebook_url = 'https://www.facebook.com/hechoenbabu',
  short_description = $v$Taller que convierte botellas de vino en lámparas, espejos y arte, con cursos de vidrio$v$,
  full_description = $v$Taller y tienda de arte en vidrio en Paseo del Jazmín 8, en el Barrio de San Juan, a 1.1 km de la plaza. El proyecto empezó en 1989 en la Ciudad de México y trabaja con más de diez técnicas para transformar botellas de vino, licor y perfume en lámparas, mesas, espejos, atrapasueños, móviles y murales. Ofrece "catas de vidrio", cursos por módulos y talleres en grupo, y hace piezas personalizadas por pedido; el catálogo se pide por WhatsApp.$v$,
  image_urls = ARRAY[
    $v$https://panel.tequismagico.com/uploads/lugares/hecho-en-babu-lampara.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/hecho-en-babu-atrapasuenos.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/hecho-en-babu-farol.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/hecho-en-babu-mural.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/hecho-en-babu-platos.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/hecho-en-babu-botellas.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/hecho-en-babu-vitral.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/hecho-en-babu-cruz.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/hecho-en-babu-cuadro.jpg$v$]::text[],
  thumbnail_url = $v$https://panel.tequismagico.com/uploads/lugares/hecho-en-babu-lampara.jpg$v$,
  content_verified = true,
  updated_at = NOW()
WHERE id = '5ac169d9-1f02-5784-a097-8de7024cb625'; -- Hecho en Babu
COMMIT;
