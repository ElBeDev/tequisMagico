-- APLICADA el 2026-11-19 en la base del VPS, con respaldo previo en /root/respaldos/places-20261119-turisticos.sql.
-- Soft-delete a petición del dueño del sitio ("quítalos y súbelo a web") de los lugares turísticos que seguían con la
-- foto genérica de los portales, sin ninguna foto propia: Parque La Pila, Presa Centenario, Museo ¡México me encanta! y
-- Centro Cultural Gloria Michaus Fernández. Las guías que los nombraban (`places`) ya no los listan; sus textos los siguen
-- mencionando como referencia. El Museo queda en docs/negocio/prospectos-presencia-digital.md.
BEGIN;
UPDATE places SET is_active = false, updated_at = NOW()
WHERE id IN (
  '2937462c-70fa-4aff-bf91-031146e071d0', -- Parque La Pila
  'c147e79e-74a9-4cdf-995f-0960e8d53ef4', -- Presa Centenario
  '16820788-258a-5f1b-b601-f4026f6938b8', -- Museo ¡México me encanta!
  '384630c1-4f90-522e-b5a9-86878ace4aca'  -- Centro Cultural Gloria Michaus Fernández
);
COMMIT;
