import type { MetadataRoute } from 'next';
import { CATEGORIES, PLACE_CATEGORIES, SITE_URL, THEMATIC_ROUTES, getEvents, getPlaces, isIndexable } from '@/lib/data';
import { GUIDES } from '@/lib/guides';
import { canonicalImage } from '@/lib/images';
import { LANGS, href } from '@/lib/i18n';
import { activeTypePages } from '@/lib/tipos';

export const revalidate = 3600;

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
  return [
    ...page('', 1),
    ...page('/lugares', 0.9),
    ...page('/eventos', 0.9),
    ...page('/mapa', 0.6),
    ...page('/rutas', 0.7),
    ...page('/app', 0.5),
    ...page('/por-que-tequis', 0.8),
    ...page('/guia-practica', 0.8),
    ...page('/traslados', 0.8),
    ...page('/tours', 0.8),
    ...page('/traslados/queretaro', 0.7),
    ...page('/moverse', 0.7),
    ...page('/distancias', 0.7),
    ...page('/para-negocios', 0.5),
    ...page('/quienes-somos', 0.5),
    ...page('/este-fin-de-semana', 0.8),
    ...page('/guias', 0.8),
    ...GUIDES.flatMap((g) => page(`/guias/${g.slug}`, 0.8, g.updatedISO, [g.photo.src])),
    ...PLACE_CATEGORIES.flatMap((key) => page(`/lugares/${CATEGORIES[key].slug}`, 0.8)),
    ...activeTypePages(places).flatMap((t) => page(`/lugares/${CATEGORIES[t.category].slug}/${t.slug}`, 0.8)),
    ...THEMATIC_ROUTES.flatMap((r) => page(`/rutas/${r.slug}`, 0.6)),
    // Las fichas delgadas llevan noindex (isIndexable): no van en el sitemap.
    ...places.filter(isIndexable).flatMap((p) => page(`/lugar/${p.slug}`, 0.7, p.updatedAt, p.imageUrls.slice(0, 5))),
    ...events.flatMap((e) => page(`/evento/${e.slug}`, 0.7, undefined, e.imageUrls.slice(0, 5))),
  ];
}
