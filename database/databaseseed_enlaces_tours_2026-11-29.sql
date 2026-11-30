-- Tours para /tours (/en/tours), las guías y /distancias (29 nov 2026). Cada URL se abrió ese día
-- (GetYourGuide en Chrome, Civitatis con curl). Investigación y notas de cada producto:
-- docs/negocio/afiliados/investigacion-2026-11-29/tours.md.
-- GetYourGuide (activo, MWFKQ4L): una sola URL sin idioma; GYG redirige al idioma del visitante.
-- Civitatis (solicitud pendiente): una clave por idioma, porque las rutas en inglés son otras.
-- Correr DESPUÉS de databasemigration_enlaces_afiliado_2026-11-29.sql. Se puede repetir.

BEGIN;

INSERT INTO affiliate_links (key, platform, url, notes) VALUES
  -- GetYourGuide desde la CDMX
  ('gyg-cdmx-queretaro-vino', 'getyourguide', 'https://www.getyourguide.com/ciudad-de-mexico-l194/queretaro-excursion-de-1-dia-con-vino-y-queso-t759932/', 'Desde la CDMX, privado. Según el itinerario, 1 h en Tequis y luego Bernal (la lista de "qué harás" dice Bernal o Tequis)'),
  ('gyg-cdmx-bernal-tequis', 'getyourguide', 'https://www.getyourguide.com/ciudad-de-mexico-l194/las-maravillas-de-queretaro-tour-privado-desde-ciudad-de-mexico-t188307/', 'Desde la CDMX, privado: Bernal 3 h y Tequis 2 h'),
  -- GetYourGuide desde la ciudad de Querétaro
  ('gyg-qro-queso-vino-tequis-bernal', 'getyourguide', 'https://www.getyourguide.com/queretaro-l1170/queretaro-ruta-del-queso-y-el-vino-con-visita-a-tequis-y-bernal-t569419/', 'Desde Querétaro: 2 h en Tequis, Freixenet y Bernal. El más vendido (151 opiniones el 29 nov 2026)'),
  ('gyg-qro-queso-vino-dia', 'getyourguide', 'https://www.getyourguide.com/tequisquiapan-l176257/queretaro-tour-de-queso-y-vino-en-un-dia-t640458/', 'Desde Querétaro: Tequis 1.5 h, Viña Tx, Freixenet y Bernal'),
  ('gyg-qro-bernal-tequis-vino', 'getyourguide', 'https://www.getyourguide.com/queretaro-l1170/queretaro-viaje-a-bernal-y-tequisquiapan-con-vino-y-queso-t608973/', 'Desde Querétaro: Bernal, Donato, Bocanegra y Tequis 1.5 h'),
  ('gyg-qro-haciendas-vinedos', 'getyourguide', 'https://www.getyourguide.com/estado-de-queretaro-l1169/hacienda-vinedos-y-pueblos-magicos-t393038/', 'Desde Querétaro: Bernal, Tequis, Vinos del Marqués y Hacienda Atongo'),
  ('gyg-qro-amealco-tequis-bernal', 'getyourguide', 'https://www.getyourguide.com/estado-de-queretaro-l1169/excursion-a-amealco-tequisquiapan-y-bernal-t524015/', 'Desde Querétaro: Amealco, Tequis y Bernal en un día'),
  ('gyg-qro-bernal-freixenet', 'getyourguide', 'https://www.getyourguide.com/queretaro-l1170/queretaro-pena-de-bernal-y-cavas-freixenet-t1102358/', 'Desde Querétaro: Bernal y Freixenet. NO pasa por Tequis: solo para la guía de Bernal'),
  ('gyg-qro-san-miguel', 'getyourguide', 'https://www.getyourguide.com/queretaro-l1170/desde-queretaro-san-miguel-de-allende-dolores-y-atotonilco-t606853/', 'Desde Querétaro: San Miguel de Allende, Dolores y Atotonilco'),
  ('gyg-qro-tolantongo', 'getyourguide', 'https://www.getyourguide.com/queretaro-l1170/desde-queretaro-grutas-de-tolantongo-t530388/', 'Desde Querétaro a las Grutas de Tolantongo, 12 h'),
  ('gyg-qro-amealco-lele', 'getyourguide', 'https://www.getyourguide.com/amealco-l193392/amealco-ruta-de-las-munecas-lele-t1106200/', 'Amealco y la comunidad otomí de San Ildefonso, 9 h'),
  -- Civitatis, en español
  ('civitatis-tequis-vinedos', 'civitatis', 'https://www.civitatis.com/es/tequisquiapan/tour-vinedos-tequisquiapan/', 'Sale de Tequis (Vista Hermosa): Viñedos Azteca, San Patricio y Bocanegra'),
  ('civitatis-tequis-bernal-freixenet', 'civitatis', 'https://www.civitatis.com/es/tequisquiapan/excursion-bernal-cadereyta-bodega-freixenet/', 'Sale de Tequis: Bernal, Cadereyta y Freixenet, 8 h'),
  ('civitatis-tequis-cerveza-vino', 'civitatis', 'https://www.civitatis.com/es/tequisquiapan/tour-cerveza-vino-tequisquiapan/', 'Sale de Tequis: viñedo, cervecería y tasting room'),
  ('civitatis-tequis-nocturno', 'civitatis', 'https://www.civitatis.com/es/tequisquiapan/tour-gastronomico-nocturno/', 'Sale de Tequis: tour gastronómico de noche'),
  ('civitatis-bernal-vino', 'civitatis', 'https://www.civitatis.com/es/bernal/tour-bernal-degustacion-vino/', 'Empieza en Bernal: viñedo, quesos y la Peña'),
  ('civitatis-qro-vino-queso', 'civitatis', 'https://www.civitatis.com/es/santiago-queretaro/tour-vino-queso-queretaro/', 'Desde Querétaro: 2 h en Tequis, Freixenet y Bernal'),
  ('civitatis-qro-amealco-tequis-bernal', 'civitatis', 'https://www.civitatis.com/es/santiago-queretaro/excursion-amealco-tequisquiapan-bernal/', 'Desde Querétaro: Amealco, Tequis y Bernal'),
  ('civitatis-qro-sierra-gorda', 'civitatis', 'https://www.civitatis.com/es/santiago-queretaro/tour-sierra-gorda/', 'Desde Querétaro: Pinal de Amoles y Puente de Dios (no va a Jalpan ni a Xilitla)'),
  ('civitatis-qro-tolantongo', 'civitatis', 'https://www.civitatis.com/es/santiago-queretaro/excursion-grutas-tolantongo/', 'Desde Querétaro a Tolantongo, recogida en el hotel, 14 h'),
  ('civitatis-qro-independencia', 'civitatis', 'https://www.civitatis.com/es/santiago-queretaro/excursion-pueblos-independencia-mexicana/', 'Desde Querétaro: San Miguel, Dolores y Atotonilco'),
  ('civitatis-cdmx-bernal-tequis', 'civitatis', 'https://www.civitatis.com/es/ciudad-de-mexico/excursion-bernal-tequisquiapan/', 'Desde la CDMX: Bernal y Tequis, 10 h'),
  -- Civitatis, en inglés (para /en)
  ('civitatis-globo-en', 'civitatis', 'https://www.civitatis.com/en/tequisquiapan/hot-air-balloon-ride/', 'Vuelo en globo por Tequis (Vuela en Globo), página en inglés'),
  ('civitatis-tequis-vinedos-en', 'civitatis', 'https://www.civitatis.com/en/tequisquiapan/wine-tour/', 'Tour de viñedos desde Tequis, en inglés'),
  ('civitatis-tequis-bernal-freixenet-en', 'civitatis', 'https://www.civitatis.com/en/tequisquiapan/bernal-cadereyta-freixenet-winery-day-trip/', 'Bernal, Cadereyta y Freixenet desde Tequis, en inglés'),
  ('civitatis-tequis-cerveza-vino-en', 'civitatis', 'https://www.civitatis.com/en/tequisquiapan/beer-wine-tour/', 'Cerveza y vino desde Tequis, en inglés'),
  ('civitatis-tequis-nocturno-en', 'civitatis', 'https://www.civitatis.com/en/tequisquiapan/night-food-tour/', 'Tour gastronómico nocturno en Tequis, en inglés'),
  ('civitatis-qro-vino-queso-en', 'civitatis', 'https://www.civitatis.com/en/santiago-queretaro/queretaro-wine-cheese-tour/', 'Vino y queso desde Querétaro, en inglés'),
  ('civitatis-qro-amealco-tequis-bernal-en', 'civitatis', 'https://www.civitatis.com/en/santiago-queretaro/amealco-tequisquiapan-bernal-day-trip/', 'Amealco, Tequis y Bernal desde Querétaro, en inglés'),
  ('civitatis-qro-sierra-gorda-en', 'civitatis', 'https://www.civitatis.com/en/santiago-queretaro/sierra-gorda-tour/', 'Sierra Gorda desde Querétaro, en inglés'),
  ('civitatis-qro-tolantongo-en', 'civitatis', 'https://www.civitatis.com/en/santiago-queretaro/tolantongo-grottos-guided-tour/', 'Tolantongo desde Querétaro, en inglés'),
  ('civitatis-qro-independencia-en', 'civitatis', 'https://www.civitatis.com/en/santiago-queretaro/independence-towns-cities-day-trip/', 'San Miguel, Dolores y Atotonilco desde Querétaro, en inglés'),
  ('civitatis-cdmx-bernal-tequis-en', 'civitatis', 'https://www.civitatis.com/en/mexico-city/bernal-tequisquiapan-day-trip/', 'Bernal y Tequis desde la CDMX, en inglés')
ON CONFLICT (key) DO UPDATE SET platform = EXCLUDED.platform, url = EXCLUDED.url, notes = EXCLUDED.notes, checked_at = CURRENT_DATE;

COMMIT;
