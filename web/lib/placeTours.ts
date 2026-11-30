import type { OutLink } from './go';
import type { Lang } from './i18n';

// Tours en línea que visitan un lugar del panel (por su nombre exacto), para el bloque "Visítalo con un
// tour" de la ficha. Solo tours cuyo itinerario nombra el lugar (docs/negocio/afiliados/
// investigacion-2026-11-29/tours.md). Las claves están en affiliate_links; Civitatis lleva su versión
// `-en`. Nunca Booking aquí: casi todos son de vino.

type TourRef = { key: string; platform: 'getyourguide' | 'civitatis'; es: string; en: string };

const civ = (key: string, es: string, en: string): TourRef => ({ key, platform: 'civitatis', es, en });
const gyg = (key: string, es: string, en: string): TourRef => ({ key, platform: 'getyourguide', es, en });

const GLOBO = civ('civitatis-globo', 'Reserva el vuelo en Civitatis', 'Book the flight on Civitatis');
const VINEDOS = civ('civitatis-tequis-vinedos', 'Tour de viñedos desde Tequis', 'Winery tour from Tequis');
const BERNAL_FREIXENET = civ('civitatis-tequis-bernal-freixenet', 'Excursión a Bernal, Cadereyta y Freixenet desde Tequis', 'Bernal, Cadereyta and Freixenet from Tequis');
const QRO_QUESO_VINO = gyg('gyg-qro-queso-vino-tequis-bernal', 'Ruta del queso y el vino desde Querétaro', 'Cheese and wine route from Querétaro');

const PLACE_TOURS: Record<string, TourRef[]> = {
  'Globos Aerostáticos Tequisquiapan': [GLOBO],
  'Freixenet México': [BERNAL_FREIXENET, QRO_QUESO_VINO],
  'Viñedos Azteca': [VINEDOS, civ('civitatis-bernal-vino', 'Recorrido con cata desde Bernal', 'Tour with tasting from Bernal')],
  'Vinícola San Patricio': [VINEDOS],
  'Cava de Quesos Bocanegra': [VINEDOS, gyg('gyg-qro-bernal-tequis-vino', 'Bernal y Tequis con vino y queso, desde Querétaro', 'Bernal and Tequis with wine and cheese, from Querétaro')],
  'Queserías La Mexicana Olé': [civ('civitatis-qro-vino-queso', 'Tour del vino y del queso desde Querétaro', 'Wine and cheese tour from Querétaro')],
};

/** Civitatis con página en inglés (clave `-en` en affiliate_links). */
const CIVITATIS_EN = new Set(['civitatis-globo', 'civitatis-tequis-vinedos', 'civitatis-tequis-bernal-freixenet', 'civitatis-qro-vino-queso']);

export function toursFor(placeName: string, lang: Lang): OutLink[] {
  return (PLACE_TOURS[placeName] ?? []).map((t) => ({
    key: lang === 'en' && t.platform === 'civitatis' && CIVITATIS_EN.has(t.key) ? `${t.key}-en` : t.key,
    platform: t.platform,
    label: t[lang],
  }));
}
