-- APLICADA el 2026-11-19 en la base del VPS, con respaldo previo en /root/respaldos/places-20261119-parador.sql.
-- Soft-delete del Parador Artesanal Luis Donaldo Colosio a petición del dueño del sitio ("los que no tengan foto,
-- quítalos"): su Facebook solo tiene carteles e imágenes que parecen de banco y en Commons no hay ninguna foto suya,
-- así que seguía con la genérica de artesanías. Queda en docs/negocio/prospectos-presencia-digital.md.
BEGIN;
UPDATE places SET is_active = false, updated_at = NOW()
WHERE id = '8cf3c98a-c27c-53f8-84f2-b0873b69ab34'; -- Parador Artesanal Luis Donaldo Colosio
COMMIT;
