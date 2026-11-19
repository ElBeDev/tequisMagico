-- APLICADA el 2026-11-18 en la base del VPS, con respaldo previo en /root/respaldos/places-20261118-troje.sql.
-- La Troje: se da de baja (soft-delete) a petición del dueño del sitio.
BEGIN;
UPDATE places SET is_active = false, updated_at = NOW()
WHERE id = 'a9bf8d58-771e-530d-8d08-961f729e0354'; -- La Troje
COMMIT;
