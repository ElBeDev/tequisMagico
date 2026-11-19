-- APLICADA el 2026-11-18 en la base del VPS, con respaldo previo en /root/respaldos/places-20261118-posada-tequis.sql.
-- Posada Tequisquiapan: se da de baja (soft-delete) a petición del dueño del sitio.
BEGIN;
UPDATE places SET is_active = false, updated_at = NOW()
WHERE id = 'b9a724be-e47e-4faa-9562-4b17d1fc44e8'; -- Posada Tequisquiapan
COMMIT;
