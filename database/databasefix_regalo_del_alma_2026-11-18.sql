-- APLICADA el 2026-11-18 en la base del VPS, con respaldo previo en /root/respaldos/places-20261118-regalo.sql.
-- Hotel Boutique Regalo del Alma: datos y foto de su ficha de TripAdvisor, puestos por la gerencia (18 nov 2026).
-- La liga dada por el dueño del sitio, hotelregalodelalma.com-website.com, NO es del hotel: dice "Sitio Web de
--   información del hotel y de reservas no oficial" y es de com-hotel.com (revende con datos de Booking). No se usa ni
--   sus fotos.
-- Sin web, Facebook ni Instagram propios: la búsqueda en Facebook e Instagram no da ninguna cuenta del hotel; solo
--   agregadores (Booking, Kayak, Skyscanner, Priceline...).
-- TripAdvisor (Hotel_Review-g1101793-d12310447): 4.8 de 4 opiniones, "Hotel especializado de 4 estrellas". Texto de la
--   ficha: "Hotel boutique ubicado a 5 minutos del centro, cuenta con 11 habitaciones, restaurante, cafetería, alberca,
--   chapoteadero, jacuzzi, capilla, áreas verdes, cancha de padel, salón de usos múltiples, Internet, estacionamiento".
--   Su única foto está en "Fotos de la gerencia" (getlstd-property-photo): jardín, jacuzzi y alberca frente al edificio,
--   de noche. Es la foto del propio hotel, no de un cliente.
-- Dirección (agregadores y la ficha): Molino de la Paloma 11, esquina con Fernando de la Mora. Teléfono 414 273 3200
--   (base, DENUE y Turismo). Sigue con content_verified = false: no hay fuente propia que confirme datos actuales.
BEGIN;
UPDATE places SET
  address = $v$Privada Molino de la Paloma 11, esquina con Fernando de la Mora, Hacienda Grande$v$,
  short_description = $v$Hotel boutique de 11 habitaciones con jardín, alberca y jacuzzi$v$,
  full_description = $v$Hotel boutique de 11 habitaciones en la Privada Molino de la Paloma 11, en Hacienda Grande, a unos cinco minutos en auto del centro. Según su ficha, tiene jardines, alberca, chapoteadero y jacuzzi, restaurante y cafetería, una capilla, cancha de pádel, salón de usos múltiples, internet y estacionamiento. No tiene web propia: confirma tarifas y servicios por teléfono antes de reservar.$v$,
  amenities = ARRAY[$v$Alberca$v$, $v$Jacuzzi$v$, $v$Restaurante$v$, $v$Estacionamiento$v$, $v$WiFi$v$]::text[],
  image_urls = ARRAY[$v$https://panel.tequismagico.com/uploads/lugares/regalo-del-alma-jardin.jpg$v$]::text[],
  thumbnail_url = $v$https://panel.tequismagico.com/uploads/lugares/regalo-del-alma-jardin.jpg$v$,
  content_verified = false,
  updated_at = NOW()
WHERE id = 'e88b6910-db50-5185-ac80-f685d7874eca'; -- Hotel Boutique Regalo del Alma
COMMIT;
