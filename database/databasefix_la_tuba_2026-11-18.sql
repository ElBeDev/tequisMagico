-- APLICADA el 2026-11-18 en la base del VPS, con respaldo previo en /root/respaldos/places-20261118-latuba.sql.
-- Restaurante Argentino La Tuba: se da de baja (soft-delete) a petición del dueño del sitio (18 nov 2026).
-- Se reactiva con is_active = true.
BEGIN;
UPDATE places SET is_active = false, updated_at = NOW()
WHERE id = '848836e9-16b7-5d73-ba25-94221ad59621'; -- Restaurante Argentino La Tuba
COMMIT;
