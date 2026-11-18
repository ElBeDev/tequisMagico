-- APLICADA el 2026-11-18 en la base del VPS, con respaldo previo en /root/respaldos/places-20261118-vitrales.sql.
-- Los Vitrales: se da de baja (soft-delete) a petición del dueño del sitio (18 nov 2026).
-- Se reactiva con is_active = true.
BEGIN;
UPDATE places SET is_active = false, updated_at = NOW()
WHERE id = '3ad6c1e6-3c85-5936-809d-a5047e3143e4'; -- Los Vitrales
COMMIT;
