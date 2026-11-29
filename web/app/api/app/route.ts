import { SITE_URL, THEMATIC_ROUTES } from '@/lib/data';
import { GUIDES } from '@/lib/guides';
import { ACTIVITY_DEFS, HERO_PHOTOS, HOME_COPY } from '@/lib/home';
import { photoAttrs } from '@/lib/images';
import { LICENSE_URLS, PHOTOS, type Photo } from '@/lib/photos';

const bySrc = new Map(Object.values(PHOTOS).map((p) => [p.src, p]));

// Contenido editorial de la web para la app iOS: guías, rutas temáticas y créditos de fotos. Lugares y
// eventos no van aquí: la app los lee del API del panel, igual que la web. Así la app no repite texto en
// Swift y una guía nueva en lib/guides.ts sale en los dos en el siguiente despliegue de la web.
// Es estático (se arma en el build): no lee la base.
export const dynamic = 'force-static';

// Foto en la misma URL que usa la web: la copia de Commons por el optimizador (WebP/AVIF, ~1200 px) o la
// miniatura de 960 px de Wikimedia si todavía no está en la copia. Nunca el original de varios MB.
function photo(p: Photo | undefined) {
  if (!p) return null;
  const { src } = photoAttrs(p.src, '100vw');
  return {
    url: src.startsWith('/') ? `${SITE_URL}${src}` : src,
    title: p.title,
    author: p.author,
    license: p.license,
    page: p.page,
  };
}

export function GET() {
  const c = HOME_COPY.es;
  // Portada: las mismas fotos y frases que la web, y las "puertas" a cada sección con su categoría.
  const home = {
    title: 'Tequisquiapan',
    lead: c.lead,
    promisePrefix: c.promisePrefix,
    slides: HERO_PHOTOS.map((p, i) => ({ photo: photo(p), alt: c.heroAlts[i], promise: c.promises[i] })),
    thingsToDo: c.thingsToDo,
    activities: ACTIVITY_DEFS.map((a, i) => ({ ...c.activities[i], subcategory: a.subcategory, photo: photo(bySrc.get(a.image)) })),
    doors: [
      { label: c.doors[0].label, categories: ['turistico', 'experiencias'], photo: photo(PHOTOS.globoValle) },
      { label: c.doors[1].label, categories: ['gastronomia'], photo: photo(PHOTOS.cata) },
      { label: c.doors[2].label, categories: ['hospedaje'], photo: photo(PHOTOS.portalesPlaza) },
    ],
    whyTitle: c.whyTitle,
    whyText: c.whyText,
  };

  const guides = GUIDES.map((g) => ({
    slug: g.slug,
    title: g.title,
    heroTitle: g.heroTitle,
    lead: g.lead,
    subtitle: g.searchSubtitle,
    updated: g.updated,
    photo: photo(g.photo),
    photoAlt: g.photoAlt,
    intro: g.intro,
    sections: g.sections.map((s) => ({
      id: s.id,
      title: s.title,
      paragraphs: s.paragraphs,
      places: s.places ?? [],
      tip: s.tip ?? null,
      photo: photo(s.photo),
      photoAlt: s.photoAlt ?? null,
    })),
    sources: g.sources,
  }));

  const routes = THEMATIC_ROUTES.map((r) => ({
    slug: r.slug,
    title: r.title,
    subtitle: r.subtitle,
    subcategories: r.subcategories,
  }));

  const credits = Object.values(PHOTOS).map((p) => ({
    title: p.title,
    author: p.author,
    license: p.license,
    licenseUrl: LICENSE_URLS[p.license],
    page: p.page,
  }));

  return Response.json({ version: 1, home, guides, routes, credits });
}
