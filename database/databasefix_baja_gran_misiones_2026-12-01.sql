-- APLICADA el 2026-12-01 en la base del VPS.
-- Gran Misiones Tequisquiapan (alta del mismo día, databaseseed_hospedaje_booking_2026-12-01.sql) se da de
-- baja: no tiene nada propio en línea (ni web ni Facebook/Instagram; el "Hotel Gran Misiones Quéretaro
-- Oficial" es de Querétaro capital) y en TripAdvisor solo hay una foto de Cadereyta. Regla del dueño (19 nov
-- 2026): sin presencia propia no va en el sitio, aunque esté en las plataformas; sigue en
-- docs/negocio/prospectos-presencia-digital.md. Sus enlaces de Expedia y Hoteles.com se quedan en
-- place_booking_links por si vuelve.
UPDATE places SET is_active = false, updated_at = NOW() WHERE id = '1f37a261-deb5-46a5-9bf8-f01fd53c2604';
