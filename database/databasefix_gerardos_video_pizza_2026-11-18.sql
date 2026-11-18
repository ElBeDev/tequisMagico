-- APLICADA el 2026-11-18 en la base del VPS, con respaldo previo en /root/respaldos/places-20261118-gerardos.sql.
-- Gerardo's Video Pizza: se da de baja (soft-delete) a petición del dueño del sitio (18 nov 2026).
-- Se reactiva con is_active = true.
BEGIN;
UPDATE places SET is_active = false, updated_at = NOW()
WHERE id = '61e21d55-a3fa-5d35-befa-01700d635fb4'; -- Gerardo's Video Pizza
COMMIT;
