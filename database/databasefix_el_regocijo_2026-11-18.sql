-- APLICADA el 2026-11-18 en la base del VPS, con respaldo previo en /root/respaldos/places-20261118-regocijo.sql.
-- El Regocijo: se da de baja (soft-delete) a petición del dueño del sitio (18 nov 2026).
-- Se reactiva con is_active = true.
BEGIN;
UPDATE places SET is_active = false, updated_at = NOW()
WHERE id = '12f8dd77-d78f-513a-9033-58a14a6d4865'; -- El Regocijo
COMMIT;
