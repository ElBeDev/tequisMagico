-- Destacado pagado (29 nov 2026): plan de monetización, fase 2 (docs/negocio/plan-monetizacion-hoteles.md).
-- Un lugar con sponsored_until >= hoy (y content_verified = true) sale primero en su categoría y en las
-- páginas por tipo, con la etiqueta "Patrocinado". Vence solo: al pasar la fecha deja de salir así.
-- Se edita en el panel (ficha del lugar → "Patrocinado hasta"). Se puede correr más de una vez.

ALTER TABLE places ADD COLUMN IF NOT EXISTS sponsored_until DATE;
