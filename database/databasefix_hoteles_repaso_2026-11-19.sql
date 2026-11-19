-- APLICADA el 2026-11-19 en la base del VPS, con respaldo previo en /root/respaldos/places-20261119-repaso.sql.
-- Repaso de los hoteles que ya tenían fotos propias (tanda 2 de docs/datos/hoteles-revision-2026-11.md): se completan
-- redes y teléfonos con lo que dan sus propias webs y cuentas. No cambian las fotos.
-- Hotel St. George: su web hotelstgeorge.mx ya responde (© 2025) y enlaza Instagram hotelst.george y WhatsApp
--   414 109 6470. Sigue sin content_verified: no se vio actividad de 2026.
-- Hotel La Plaza: su web enlaza Facebook (profile.php?id=100063685118158, 1.9 mil, 86 % de 270 opiniones; última
--   publicación may 2025) e Instagram hotel_la_plaza_tequisquiapan.
-- Suites Poza Real: pozareal.com.mx ya no existe (se quita la web); su Facebook facebook.com/PozaReal ("Hotel de estilo
--   colonial con 15 habitaciones… algunas cuentan con… Poza Privada… agua de manantial"; "Manuel Mateos #5", igual a la
--   base) publicó en ago 2026.
-- Quinta Los Vela: su web enlaza Facebook (profile.php?id=100052188323970, "Cabañas completamente equipadas, alberca,
--   jardines, cancha de tenis, salón de juegos y mini golfito"; publicó en sep 2025) e Instagram quintapatricia_c_ (el
--   nombre anterior del lugar).
-- La Toscana de Tequisquiapan: su Facebook publicó el 30 jun 2026 y el teléfono de la base es el de su web ->
--   content_verified = true.
-- Poza Real: su descripción citaba precios de la web desaparecida; se reescribe con lo que dice su Facebook.
-- Sin cambios: Hotel Río (la página "Experiencias Rio" que aparece con su teléfono es de sus tours de vino, no del
--   hotel; el Instagram de su web es del restaurante Río 33), Hotel San Carlos (Facebook sin publicar desde sep 2023; sus
--   fotos sí son del hotel) y Hotel Casa de Vino (sin Instagram).
BEGIN;
UPDATE places SET instagram_url = 'https://www.instagram.com/hotelst.george/', whatsapp_number = '414-109-6470', updated_at = NOW()
WHERE id = 'e73d6ed4-1d97-5557-b289-d5eb37c2cd69'; -- Hotel St. George Spa & Temazcal
UPDATE places SET facebook_url = 'https://www.facebook.com/profile.php?id=100063685118158', instagram_url = 'https://www.instagram.com/hotel_la_plaza_tequisquiapan/', updated_at = NOW()
WHERE id = 'cec87023-bc36-557a-ace4-ce6bc8c99525'; -- Hotel La Plaza de Tequisquiapan
UPDATE places SET website = NULL, facebook_url = 'https://www.facebook.com/PozaReal', updated_at = NOW()
WHERE id = 'bfddee5f-f296-5680-a837-8f6513759870'; -- Suites Poza Real
UPDATE places SET facebook_url = 'https://www.facebook.com/profile.php?id=100052188323970', instagram_url = 'https://www.instagram.com/quintapatricia_c_/', updated_at = NOW()
WHERE id = '47a75d2a-c508-58eb-9200-5d34a46b7288'; -- Quinta Los Vela
UPDATE places SET content_verified = true, updated_at = NOW()
WHERE id = '31b8af78-e2fa-5924-9a55-2f6db72ae7f7'; -- La Toscana de Tequisquiapan

UPDATE places SET full_description = $v$Hotel de estilo colonial de 15 habitaciones, a unos pasos de la plaza principal. Algunas tienen poza privada, una pequeña alberca que se llena con agua de manantial. También hay alberca con chapoteadero y estacionamiento cubierto. Su web ya no existe: confirma tarifas por teléfono o por mensaje en su Facebook.$v$, updated_at = NOW()
WHERE id = 'bfddee5f-f296-5680-a837-8f6513759870'; -- Suites Poza Real
COMMIT;
