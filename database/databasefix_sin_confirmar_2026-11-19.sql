-- APLICADA el 2026-11-19 en la base del VPS, con respaldo previo en /root/respaldos/places-events-20261119-sin-confirmar.sql.
-- A petición del dueño del sitio ("quita lo que no esté confirmado"), tras la auditoría del 19 nov 2026.
BEGIN;

-- 1. Enamórate en Tequisquiapan: la ficha mostraba "13 al 15 de febrero de 2027" como fecha firme, pero el
--    municipio no ha anunciado la edición de 2027 (docs/datos/investigacion-eventos-2027.md). Se reactiva
--    cuando haya fecha oficial.
UPDATE events SET is_active = false, updated_at = NOW()
WHERE id = '016d54df-d9ee-4e15-9235-c590b1a5daa3';

-- 2. Hoteles sin confirmar que sigan operando (redes sin publicar desde hace años; la ficha misma decía
--    "confirma que siga operando"). Siguen en docs/negocio/prospectos-presencia-digital.md.
UPDATE places SET is_active = false, updated_at = NOW()
WHERE id IN (
  'df76488d-a5f9-5b52-b25c-eb15d1d279db', -- Hotel Boutique M&F (Expedia lo lista como "Crown"; redes sin publicar desde 2023)
  '5b02edf5-2c4c-5220-80ae-9da4ad103d45', -- Hotel Villa 12 (Facebook sin publicar desde 2019; liga de reservas rota)
  '215572ec-3cf7-5235-bab8-9dee7cf81267'  -- Casa Pahpaqui (Facebook sin publicar desde mayo de 2020)
);

-- 3. Calificaciones de la carga inicial: no son reseñas reales (la web nunca las mostró, pero la app sí,
--    y el API ordena por `rating`). Antes: Globos 4.90/445, Plaza 4.80/1247, Freixenet 4.70/1534,
--    Templo de la Asunción 4.70/856, Viñedos Azteca 4.60/523, K'puchinos 4.50/654, Los Rosales 4.40/178.
UPDATE places SET rating = 0, reviews_count = 0, updated_at = NOW()
WHERE rating > 0 OR reviews_count > 0;

COMMIT;
