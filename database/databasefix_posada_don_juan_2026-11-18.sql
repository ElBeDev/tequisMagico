-- APLICADA el 2026-11-18 en la base del VPS, con respaldo previo en /root/respaldos/places-20261118-donjuan.sql.
-- Posada de Don Juan: datos y fotos de sus cuentas oficiales (18 nov 2026).
-- Cuentas: Facebook facebook.com/HotelTequisDonJuan ("Posada Don Juan Tequis", 360; "Tenemos la mejor ubicación en el
--   centro de Tequisquiapan, cerca de museos y de los principales atra[ctivos]"; "Av centenario #20", igual a la base;
--   414 219 6125, también WhatsApp; posadadonjuan57@gmail.com; última publicación: 12 sep 2022) e Instagram
--   @posadadonjuantx ("Habitaciones desde $400 x persona a una cuadra del Centro"; "Centenario #20, Col. Centro").
-- Teléfono: sus cuentas dan el 414 219 6125; el 414 273 0178 de la base (directorio de Turismo) no aparece en ellas.
--   Se reemplaza.
-- Casi todo lo publicado son carteles con imágenes de banco del pueblo. Fotos del lugar: tres de su Facebook dentro de
--   un marco tipo polaroid con texto (fbid 367615485207008 "Dos camas", 365253215443235 "Descansa", 368787648423125
--   "Familiar", feb 2022), enderezadas 4.2° y recortadas al interior del marco, sin el texto; y la recepción de su
--   Instagram (p/CXo7Coes8_h, 18 dic 2021), recortada para quitar el texto "Reserva".
-- Sin publicaciones desde 2022: se queda con content_verified = false.
BEGIN;
UPDATE places SET
  phone_number = '414-219-6125',
  whatsapp_number = '414-219-6125',
  email = 'posadadonjuan57@gmail.com',
  instagram_url = 'https://www.instagram.com/posadadonjuantx/',
  facebook_url = 'https://www.facebook.com/HotelTequisDonJuan',
  short_description = $v$Posada sencilla a una cuadra del centro, desde $400 por persona$v$,
  full_description = $v$Posada en Av. Centenario Norte 20, a una cuadra del centro y a unos 300 metros de la Plaza Miguel Hidalgo. Tiene habitaciones sencillas, dobles y familiares, y una recepción con sala y plantas. Sus redes anunciaban habitaciones desde 400 pesos por persona. Sus redes no se actualizan desde 2022: confirma tarifas y disponibilidad por teléfono o WhatsApp.$v$,
  price_range = 'budget',
  image_urls = ARRAY[
    $v$https://panel.tequismagico.com/uploads/lugares/posada-don-juan-habitacion.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/posada-don-juan-sala.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/posada-don-juan-recepcion.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/posada-don-juan-habitacion-familiar.jpg$v$]::text[],
  thumbnail_url = $v$https://panel.tequismagico.com/uploads/lugares/posada-don-juan-habitacion.jpg$v$,
  content_verified = false,
  updated_at = NOW()
WHERE id = '21ee43b5-b4de-5724-a5f3-e734645751b9'; -- Posada de Don Juan
COMMIT;
