import type { MetadataRoute } from 'next';
import { CATEGORIES, PLACE_CATEGORIES, SITE_URL, THEMATIC_ROUTES, getEvents, getPlaces, isIndexable, placesForRoute, todayInTequis } from '@/lib/data';
import { GUIDES } from '@/lib/guides';
import { canonicalImage } from '@/lib/images';
import { LANGS, href } from '@/lib/i18n';
import EDITED from '@/lib/lastmod.json';
import { nextEditionFor, programFor } from '@/lib/programas';
import { activeTypePages, placesOfType } from '@/lib/tipos';

export const revalidate = 3600;

/** La fecha más reciente (YYYY-MM-DD o ISO completa: se comparan como texto). */
const latest = (...dates: (string | undefined)[]): string | undefined => dates.filter((d): d is string => !!d).sort().at(-1);
const newest = (items: { updatedAt: string }[]) => latest(...items.map((i) => i.updatedAt));

// Cada página va dos veces (español sin prefijo e inglés en /en), y cada una declara a la otra
// como versión alterna para que Google las empareje.
export default async function sitemap(): Promise<MetadataRoute.Sitemap> {
  const [places, events] = await Promise.all([getPlaces(), getEvents()]);
  // `images`: la foto principal (y hasta otras 4 de la galería), para Google Imágenes.
  const page = (path: string, priority: number, lastModified?: string, images?: string[]): MetadataRoute.Sitemap => {
    const languages = { 'es-MX': `${SITE_URL}${path || '/'}`, en: `${SITE_URL}${href('en', path || '/')}` };
    return LANGS.map((lang) => ({
      url: `${SITE_URL}${lang === 'es' ? path : href('en', path || '/')}`,
      priority,
      lastModified,
      alternates: { languages },
      ...(images?.length ? { images: images.map(canonicalImage) } : {}),
    }));
  };
  // `lastModified` siempre con una fecha real: las páginas fijas, la de su último commit (lib/lastmod.json, que
  // escribe deploy/lastmod.mjs al desplegar); los listados, la del último lugar o evento que cambió. Sin ella,
  // Google no volvió a pasar por /distancias ni /traslados (docs/web/revision-2026-12-19.md). Nunca pongas la
  // fecha de hoy a todo: si no es cierta, Google deja de hacerle caso.
  return [
    ...page('', 1, latest(EDITED['/'], newest(places), newest(events))),
    ...page('/lugares', 0.9, newest(places)),
    ...page('/eventos', 0.9, newest(events)),
    ...page('/mapa', 0.6, latest(EDITED['/mapa'], newest(places))),
    ...page('/rutas', 0.7, EDITED['/rutas']),
    ...page('/app', 0.5, EDITED['/app']),
    ...page('/por-que-tequis', 0.8, EDITED['/por-que-tequis']),
    ...page('/guia-practica', 0.8, EDITED['/guia-practica']),
    ...page('/traslados', 0.8, EDITED['/traslados']),
    ...page('/tours', 0.8, EDITED['/tours']),
    ...page('/traslados/queretaro', 0.7, EDITED['/traslados/queretaro']),
    ...page('/moverse', 0.7, EDITED['/moverse']),
    ...page('/distancias', 0.7, EDITED['/distancias']),
    ...page('/para-negocios', 0.5, EDITED['/para-negocios']),
    ...page('/quienes-somos', 0.5, EDITED['/quienes-somos']),
    ...page('/este-fin-de-semana', 0.8, todayInTequis()),
    ...page('/guias', 0.8, latest(...GUIDES.map((g) => g.updatedISO))),
    ...GUIDES.flatMap((g) => page(`/guias/${g.slug}`, 0.8, g.updatedISO, [g.photo.src])),
    ...PLACE_CATEGORIES.flatMap((key) => page(`/lugares/${CATEGORIES[key].slug}`, 0.8, newest(places.filter((p) => p.category === key)))),
    ...activeTypePages(places).flatMap((t) => page(`/lugares/${CATEGORIES[t.category].slug}/${t.slug}`, 0.8, newest(placesOfType(t, places)))),
    ...THEMATIC_ROUTES.flatMap((r) => page(`/rutas/${r.slug}`, 0.6, newest(placesForRoute(r, places)))),
    // Las fichas delgadas llevan noindex (isIndexable): no van en el sitemap.
    ...places.filter(isIndexable).flatMap((p) => page(`/lugar/${p.slug}`, 0.7, p.updatedAt, p.imageUrls.slice(0, 5))),
    ...events.flatMap((e) => {
      const edited = programFor(e.id) || nextEditionFor(e.id, Number(e.startDate.slice(0, 4))) ? EDITED.programas : undefined;
      return page(`/evento/${e.slug}`, 0.7, latest(e.updatedAt, edited), e.imageUrls.slice(0, 5));
    }),
  ];
}
