-- APLICADA el 2026-11-18 en la base del VPS, con respaldo previo en /root/respaldos/places-20261118-casaroja.sql.
-- La Casa Roja: datos y fotos de sus cuentas oficiales (18 nov 2026).
-- Cuentas: Facebook facebook.com/LACASAROJATX ("La CASA ROJA", 678, "Servicio de hospedaje", 92 % de 9 opiniones;
--   "Camino Antiguo al Sauz #65" y 442 186 5514, iguales a la base; publicación del 8 oct 2026) e Instagram
--   @lacasarojatx ("¡Descubre la magia en cada uno de los espacios de esta hermosa casa de hospedaje!", reservas en
--   direct-book.com/properties/lacasarojadirect; 1.2 mil).
-- Restaurante nuevo (Instagram, ago 2026): "Jueves a sábado: 1:00 p. m. a 10:00 p. m. Domingos: 9:00 a. m. a 3:00 p. m.",
--   sábados con música en vivo y domingos de desayunos; "Reservas sólo por WhatsApp: 442 186 5514 / 442 168 8893". Ese
--   cartel está marcado "Contenido generado con IA", como otras imágenes del restaurante: no se usan.
-- Fotos de su Instagram (del hotel, 14 may 2024, sin etiqueta de IA): patio entre los edificios rojos (p/DFxp7__RtFf,
--   7 feb 2025), alberca con el mezquite (p/C69w_-KSi_P), terraza techada junto a la alberca (p/C69o9VsSmjf),
--   habitación (p/C69sWj4yy3s) y sala de billar (p/C69qOhihNdh). La foto del postre (p/Db4nfxetHZ6) no se usa: tiene
--   aspecto de IA, como los carteles del restaurante.
BEGIN;
UPDATE places SET
  whatsapp_number = '442-186-5514',
  instagram_url = 'https://www.instagram.com/lacasarojatx/',
  facebook_url = 'https://www.facebook.com/LACASAROJATX',
  short_description = $v$Casa de hospedaje de muros rojos con alberca, jardín y restaurante$v$,
  full_description = $v$Casa de hospedaje en el Camino al Sauz 65, en Hacienda Grande, a 1.6 km de la Plaza Miguel Hidalgo. Sus edificios de muros rojos rodean un patio con alberca y un jardín con un mezquite, y junto a la alberca hay una terraza techada con sala; también tiene sala de billar. En 2026 abrió su restaurante, de jueves a sábado de 1 a 10 de la noche y los domingos de 9 a 3 con desayunos, con música en vivo los sábados. Reservas por WhatsApp o en línea desde su Instagram.$v$,
  amenities = ARRAY[$v$Alberca$v$, $v$Restaurante$v$]::text[],
  image_urls = ARRAY[
    $v$https://panel.tequismagico.com/uploads/lugares/la-casa-roja-alberca.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/la-casa-roja-patio.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/la-casa-roja-terraza.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/la-casa-roja-habitacion.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/la-casa-roja-billar.jpg$v$]::text[],
  thumbnail_url = $v$https://panel.tequismagico.com/uploads/lugares/la-casa-roja-alberca.jpg$v$,
  content_verified = true,
  updated_at = NOW()
WHERE id = '94d1081f-d203-5acc-95b2-828d057a7dcf'; -- La Casa Roja
COMMIT;
