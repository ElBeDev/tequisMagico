-- Enlaces de transporte y tours (29 nov 2026), para la guía práctica y /traslados.
-- Cada URL se abrió ese día (curl o Chrome). Fuentes: docs/datos/investigacion-transporte-2026-11.md
-- y docs/negocio/afiliados/investigacion-2026-11/. El afiliado lo agrega /go/x/ con AFFILIATE_<PLATAFORMA>:
--   booking (CJ, pendiente), getyourguide (activo, MWFKQ4L), discovercars y suntransfers (CJ, pendientes),
--   civitatis (pendiente), etn (sin programa: solo se mide).
-- Correr DESPUÉS de databasemigration_enlaces_afiliado_2026-11-29.sql. Se puede repetir.

BEGIN;

INSERT INTO affiliate_links (key, platform, url, notes) VALUES
  ('etn-tequis', 'etn', 'https://etn.com.mx/boletos-autobus/tequisquiapan.html', 'ETN Turistar, boletos a Tequisquiapan (única línea directa desde la CDMX). Sin programa de afiliados'),
  ('etn-tequis-en', 'etn', 'https://etn.com.mx/english/bus-tickets/tequisquiapan.html', 'ETN Turistar, página en inglés'),
  ('suntransfers-aicm-tequis', 'suntransfers', 'https://www.suntransfers.com/mexico-city-airport-to-tequisquiapan', 'Traslado privado aeropuerto CDMX (AICM) → Tequisquiapan, ~186 km, precio fijo. CJ 4727627'),
  ('booking-taxi', 'booking', 'https://www.booking.com/taxi/index.html', 'Taxis de Booking (cubre el aeropuerto de Querétaro a Tequis). Programa LATAM por CJ, 4 %'),
  ('discovercars-qro', 'discovercars', 'https://www.discovercars.com/mexico/queretaro/qro', 'Renta de autos en el aeropuerto de Querétaro (AIQ). CJ 5341335'),
  ('discovercars-mex', 'discovercars', 'https://www.discovercars.com/mexico/mexico/mex', 'Renta de autos en el aeropuerto de la CDMX (AICM). CJ 5341335'),
  ('discovercars-nlu', 'discovercars', 'https://www.discovercars.com/mexico/mexico/felipe-angeles-international-airport-nlu', 'Renta de autos en el AIFA. CJ 5341335'),
  ('gyg-tequis', 'getyourguide', 'https://www.getyourguide.com/tequisquiapan-l176257/', 'Tours de Tequis y Bernal en GetYourGuide (14 el 28 nov 2026). Partner MWFKQ4L'),
  ('gyg-cdmx-queretaro-vino', 'getyourguide', 'https://www.getyourguide.com/ciudad-de-mexico-l194/queretaro-excursion-de-1-dia-con-vino-y-queso-t759932/', 'Excursión de un día desde la CDMX a Querétaro con vino y queso (3,390 MXN el 28 nov 2026)'),
  ('civitatis-tequis', 'civitatis', 'https://www.civitatis.com/es/tequisquiapan/', 'Actividades de Civitatis en Tequis (6 el 28 nov 2026). Afiliación pendiente'),
  ('civitatis-globo', 'civitatis', 'https://www.civitatis.com/es/tequisquiapan/paseo-globo-tequisquiapan/', 'Vuelo en globo por Tequis, desde 2,799 MXN, lo opera Vuela en Globo. Afiliación pendiente')
ON CONFLICT (key) DO UPDATE SET platform = EXCLUDED.platform, url = EXCLUDED.url, notes = EXCLUDED.notes, checked_at = CURRENT_DATE;

COMMIT;
