-- APLICADA el 2026-11-19 en la base del VPS, con respaldo previo en /root/respaldos/places-20261119-lote3.sql.
-- Hotel Boutique Casa Grande: datos y fotos de su Facebook oficial (19 nov 2026).
-- Sin web. Facebook facebook.com/HotelBoutiqueCasaG ("Hotel Boutique Casa Grande", "Complejo hotelero · $$", 615;
--   "Calle Hidalgo 122", igual a la base; 414 690 0787, el segundo teléfono de Turismo; contactohotelcasagrande@gmail.com;
--   "Aceptamos VISA y MASTER CARD"). Su cartel de reservaciones da el 712 174 0122 (el de la base) con ícono de
--   WhatsApp y "Calle Hidalgo #122, Barrio La Magdalena". Publica paquetes para los festivales del pueblo (vendimia,
--   queso y vino). Activo: publicó el 7 may 2026 -> content_verified = true.
-- Fotos de su Facebook (15 feb 2018; casi todas las demás llevan su logo o son carteles): patio, arcos y cuatro
--   habitaciones.
-- Revisión de todos los hoteles (docs/datos/hoteles-revision-2026-11.md).
BEGIN;
UPDATE places SET
  email = 'contactohotelcasagrande@gmail.com',
  phone_number = '414-690-0787',
  whatsapp_number = '712-174-0122',
  facebook_url = 'https://www.facebook.com/HotelBoutiqueCasaG',
  price_range = 'moderate',
  short_description = $v$Hotel boutique de muros naranjas y arcos de ladrillo en el barrio de La Magdalena$v$,
  full_description = $v$Hotel boutique en la calle Hidalgo 122, en el barrio de La Magdalena, a 1.5 km de la Plaza Miguel Hidalgo. Las habitaciones, con cabeceras de madera y colchas de telar, dan a un patio de muros naranjas con arcos de ladrillo. Arma paquetes de hospedaje para los festivales del pueblo, como la vendimia o la feria del queso y el vino, y acepta tarjetas Visa y Mastercard. Reserva por teléfono o WhatsApp.$v$,
  image_urls = ARRAY[
    $v$https://panel.tequismagico.com/uploads/lugares/casa-grande-patio.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/casa-grande-arcos.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/casa-grande-habitacion.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/casa-grande-habitacion-2.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/casa-grande-habitacion-3.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/casa-grande-habitacion-4.jpg$v$]::text[],
  thumbnail_url = $v$https://panel.tequismagico.com/uploads/lugares/casa-grande-patio.jpg$v$,
  content_verified = true,
  updated_at = NOW()
WHERE id = '582272a9-fa5a-5e60-a55f-0101a74f9de7'; -- Hotel Boutique Casa Grande
COMMIT;
