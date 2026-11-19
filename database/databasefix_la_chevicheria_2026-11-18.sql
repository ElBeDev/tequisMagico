-- APLICADA el 2026-11-18 en la base del VPS, con respaldo previo en /root/respaldos/places-20261118-chevicheria.sql.
-- La Chevicheria: se da de baja (soft-delete) a petición del dueño del sitio. Quedan 3 lugares activos de Mariscos, así
-- que la página por tipo sigue publicada.
BEGIN;
UPDATE places SET is_active = false, updated_at = NOW()
WHERE id = '056270a8-94c2-529f-ac0d-917cf21cc15b'; -- La Chevicheria
COMMIT;
