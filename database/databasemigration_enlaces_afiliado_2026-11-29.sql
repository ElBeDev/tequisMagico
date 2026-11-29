-- Enlaces de afiliado que no son de un lugar (29 nov 2026): traslados, renta de autos, tours y
-- autobuses que se enlazan desde la guía práctica, /traslados y las guías. Se sirven en
-- tequismagico.com/go/x/<clave>, que registra el clic y redirige (con afiliado si hay plantilla
-- AFFILIATE_<PLATAFORMA> en el panel). Ver docs/negocio/afiliados/oportunidades-2026-11.md.
-- Correr DESPUÉS de databasemigration_monetizacion_2026-11-28.sql. Se puede correr más de una vez.

BEGIN;

CREATE TABLE IF NOT EXISTS affiliate_links (
  key VARCHAR(60) PRIMARY KEY CHECK (key ~ '^[a-z0-9-]+$'),
  platform VARCHAR(30) NOT NULL CHECK (platform ~ '^[a-z0-9]+$'),   -- booking, getyourguide, discovercars, suntransfers, etn…
  url TEXT NOT NULL CHECK (url LIKE 'https://%'),                    -- página normal, sin parámetros de afiliado
  notes TEXT,                                                        -- qué es y cómo se comprobó
  is_active BOOLEAN NOT NULL DEFAULT true,
  checked_at DATE NOT NULL DEFAULT CURRENT_DATE,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

-- click_events ahora también guarda clics de estos enlaces: o es de un lugar, o es de un enlace.
ALTER TABLE click_events ALTER COLUMN place_id DROP NOT NULL;
-- Sin ON DELETE: un enlace con clics no se borra (se perdería su historia); se desactiva con is_active.
ALTER TABLE click_events ADD COLUMN IF NOT EXISTS link_key VARCHAR(60) REFERENCES affiliate_links(key);
ALTER TABLE click_events DROP CONSTRAINT IF EXISTS click_events_place_or_link;
ALTER TABLE click_events ADD CONSTRAINT click_events_place_or_link CHECK (place_id IS NOT NULL OR link_key IS NOT NULL);
CREATE INDEX IF NOT EXISTS click_events_link_created ON click_events (link_key, created_at) WHERE link_key IS NOT NULL;

COMMIT;
