-- Monetización, fase 1 (28 nov 2026). Ver docs/negocio/plan-monetizacion-hoteles.md.
--   1. places.ref_code: código corto por lugar ("TM-H023"), va en el mensaje de WhatsApp.
--   2. places.cta_override: canal principal forzado cuando hay acuerdo con el negocio.
--   3. place_booking_links: en qué plataformas de reserva está cada lugar (Booking, Airbnb…).
--   4. click_events: cada clic de salida y cada vista de ficha. Sin cookies, IP ni datos personales.
-- Se puede correr más de una vez.

BEGIN;

-- 1. Código de referencia ----------------------------------------------------------------------
ALTER TABLE places ADD COLUMN IF NOT EXISTS ref_code VARCHAR(12);

CREATE OR REPLACE FUNCTION place_ref_prefix(cat TEXT) RETURNS TEXT AS $$
  SELECT CASE cat
    WHEN 'hospedaje' THEN 'H'
    WHEN 'gastronomia' THEN 'G'
    WHEN 'experiencias' THEN 'E'
    WHEN 'turistico' THEN 'T'
    WHEN 'compras' THEN 'C'
    ELSE 'X'
  END;
$$ LANGUAGE sql IMMUTABLE;

-- Los existentes, por categoría y en orden alfabético. Solo a los que no tienen código, así el
-- código de un lugar nunca cambia (ya puede estar en un mensaje de WhatsApp de un cliente).
WITH numbered AS (
  SELECT id,
         place_ref_prefix(category) AS prefix,
         ROW_NUMBER() OVER (PARTITION BY place_ref_prefix(category) ORDER BY name, created_at) AS n
  FROM places
  WHERE ref_code IS NULL
), offsets AS (
  SELECT place_ref_prefix(category) AS prefix,
         COALESCE(MAX(SUBSTRING(ref_code FROM 5)::INT), 0) AS max_n
  FROM places
  WHERE ref_code IS NOT NULL
  GROUP BY 1
)
UPDATE places p
SET ref_code = 'TM-' || n.prefix || LPAD((n.n + COALESCE(o.max_n, 0))::TEXT, 3, '0')
FROM numbered n
LEFT JOIN offsets o ON o.prefix = n.prefix
WHERE p.id = n.id;

CREATE UNIQUE INDEX IF NOT EXISTS places_ref_code_key ON places (ref_code);

-- Los lugares nuevos (alta desde el panel) reciben el siguiente número de su categoría.
CREATE OR REPLACE FUNCTION places_set_ref_code() RETURNS TRIGGER AS $$
DECLARE
  prefix TEXT := place_ref_prefix(NEW.category);
BEGIN
  IF NEW.ref_code IS NULL THEN
    SELECT 'TM-' || prefix || LPAD((COALESCE(MAX(SUBSTRING(ref_code FROM 5)::INT), 0) + 1)::TEXT, 3, '0')
      INTO NEW.ref_code
      FROM places
      WHERE ref_code LIKE 'TM-' || prefix || '%';
  END IF;
  RETURN NEW;
END;
$$ LANGUAGE plpgsql;

DROP TRIGGER IF EXISTS places_ref_code ON places;
CREATE TRIGGER places_ref_code BEFORE INSERT ON places
  FOR EACH ROW EXECUTE FUNCTION places_set_ref_code();

-- 2. Canal forzado por acuerdo -----------------------------------------------------------------
ALTER TABLE places ADD COLUMN IF NOT EXISTS cta_override VARCHAR(20);

-- 3. Plataformas de reserva --------------------------------------------------------------------
-- La URL es la página normal del lugar en la plataforma (sin parámetros de afiliado): el panel le
-- agrega el identificador de afiliado al redirigir en /go/, así no se toca ninguna fila si cambia.
CREATE TABLE IF NOT EXISTS place_booking_links (
  place_id UUID NOT NULL REFERENCES places(id) ON DELETE CASCADE,
  platform VARCHAR(20) NOT NULL
    CHECK (platform IN ('booking', 'expedia', 'hotelscom', 'vrbo', 'agoda', 'tripcom', 'despegar', 'airbnb')),
  url TEXT NOT NULL CHECK (url LIKE 'https://%'),
  checked_at DATE NOT NULL DEFAULT CURRENT_DATE,
  notes TEXT,
  PRIMARY KEY (place_id, platform)
);

-- 4. Clics y vistas ----------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS click_events (
  id BIGSERIAL PRIMARY KEY,
  place_id UUID NOT NULL REFERENCES places(id) ON DELETE CASCADE,
  kind VARCHAR(10) NOT NULL CHECK (kind IN ('click', 'view')),
  channel VARCHAR(20),            -- booking, airbnb, whatsapp, phone, website, maps… (NULL en vistas)
  source VARCHAR(80),             -- de dónde: ficha, tipo:con-alberca, guia:navidad, app:ficha, fb…
  lang VARCHAR(2),                -- es | en
  platform VARCHAR(10) NOT NULL DEFAULT 'web' CHECK (platform IN ('web', 'app')),
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS click_events_place_created ON click_events (place_id, created_at);
CREATE INDEX IF NOT EXISTS click_events_created ON click_events (created_at);

COMMIT;
