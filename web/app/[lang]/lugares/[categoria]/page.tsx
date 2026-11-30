import type { Metadata } from 'next';
import { notFound, permanentRedirect } from 'next/navigation';
import { Fragment, Suspense } from 'react';
import Link from 'next/link';
import { CATEGORIES, PLACE_CATEGORIES, SECTION_OF_CATEGORY, SITE_URL, categoryFromSlug, categoryInfo, getPlaces, subcategoriesOf, toSummary, type PlaceCategory } from '@/lib/data';
import { LANGS, alternates, href, langOf, type Lang } from '@/lib/i18n';
import { activeTypePages, isNeedPage, typePageByKey } from '@/lib/tipos';
import { JsonLd } from '@/components/Cards';
import { CategoryTabs, PlaceGrid } from '@/components/PlaceGrid';
import { MoreStays, StayNearby, bookable } from '@/components/StayNearby';
import PlaceExplorer from '@/components/PlaceExplorer';
import { PageIntro } from '@/components/Section';

export const revalidate = 300;

export function generateStaticParams() {
  return LANGS.flatMap((lang) => PLACE_CATEGORIES.map((key) => ({ lang, categoria: CATEGORIES[key].slug })));
}

export async function generateMetadata({ params }: PageProps<'/[lang]/lugares/[categoria]'>): Promise<Metadata> {
  const p = await params;
  const lang = langOf(p);
  const category = categoryFromSlug(p.categoria);
  if (!category) return {};
  const c = categoryInfo(lang, category);
  const seo = SEO[lang][category];
  if (seo) {
    const n = (await getPlaces(lang)).filter((pl) => pl.category === category).length;
    return { title: seo.title, description: seo.description(n), alternates: alternates(lang, `/lugares/${c.slug}`) };
  }
  return lang === 'en'
    ? {
        title: `${c.label} in Tequisquiapan`,
        description: `${c.blurb} A guide to ${c.label.toLowerCase()} in Tequisquiapan, Querétaro, Mexico.`,
        alternates: alternates(lang, `/lugares/${c.slug}`),
      }
    : {
        title: `${c.label} en Tequisquiapan`,
        description: `${c.blurb} Guía de ${c.label.toLowerCase()} en Tequisquiapan, Querétaro.`,
        alternates: alternates(lang, `/lugares/${c.slug}`),
      };
}

// El encabezado de la página con las palabras con que se busca: "hoteles en tequisquiapan" y "dónde
// comer en tequisquiapan" (Search Console, nov 2026), no "Hospedaje" ni "Gastronomía".
const H1: Record<Lang, Partial<Record<PlaceCategory, string>>> = {
  es: { hospedaje: 'Hoteles en Tequisquiapan', gastronomia: 'Dónde comer en Tequisquiapan' },
  en: { hospedaje: 'Hotels in Tequisquiapan', gastronomia: 'Where to eat in Tequisquiapan' },
};

// Títulos con las palabras con que la gente busca en Google ("dónde comer en tequisquiapan",
// "restaurantes en tequisquiapan", "balnearios tequisquiapan"; Search Console, nov 2026). Solo
// nombran tipos de lugar que hay en el listado: si cambia lo que hay, cámbialos (no hay museo
// activo en sitios turísticos, por ejemplo).
type Seo = { title: string; description: (n: number) => string };
const SEO: Record<'es' | 'en', Partial<Record<PlaceCategory, Seo>>> = {
  es: {
    gastronomia: {
      title: 'Dónde comer en Tequisquiapan: restaurantes, cafés y bares',
      description: (n) => `${n} lugares para comer en Tequisquiapan: restaurantes, cafeterías, antojitos, mariscos, pizzería, bares y nevería, con mapa y cómo llegar.`,
    },
    experiencias: {
      title: 'Viñedos, queserías, balnearios y globo en Tequisquiapan',
      description: (n) => `${n} experiencias en Tequisquiapan y alrededores: viñedos de la Ruta del Vino y Queso, queserías, balnearios, vuelo en globo aerostático y talleres.`,
    },
    turistico: {
      title: 'Qué ver en Tequisquiapan: plaza, templos y Centro Geográfico',
      description: (n) => `${n} sitios turísticos de Tequisquiapan: la Plaza Miguel Hidalgo, la parroquia de Santa María de la Asunción, el templo de la Magdalena y el Monumento al Centro Geográfico.`,
    },
    hospedaje: {
      title: 'Hoteles en Tequisquiapan: dónde hospedarse',
      // Nombra lo que la gente agrega al buscar hotel (Search Console, nov 2026); cada cosa tiene su página por necesidad en lib/tipos.ts.
      description: (n) => `${n} hoteles, hoteles boutique y cabañas en Tequisquiapan, Querétaro: con alberca, jacuzzi, spa, pet friendly o en el centro. Con fotos, teléfono, web y mapa.`,
    },
    compras: {
      title: 'Mercados, artesanías y cestería en Tequisquiapan',
      description: (n) => `${n} lugares de compras en Tequisquiapan: mercados, artesanías y talleres de cestería, con mapa y cómo llegar.`,
    },
  },
  en: {
    gastronomia: {
      title: 'Where to eat in Tequisquiapan: restaurants, cafés and bars',
      description: (n) => `${n} places to eat in Tequisquiapan: restaurants, cafés, street food, seafood, pizza, bars and ice cream, with a map and directions.`,
    },
    experiencias: {
      title: 'Wineries, cheese farms, hot springs and balloon rides in Tequisquiapan',
      description: (n) => `${n} experiences in and around Tequisquiapan: wineries on the Wine and Cheese Route, cheese farms, water parks, hot-air balloon flights and workshops.`,
    },
    turistico: {
      title: 'Things to see in Tequisquiapan: main square, churches and the Geographic Center',
      description: (n) => `${n} sights in Tequisquiapan: Plaza Miguel Hidalgo, the parish church of Santa María de la Asunción, the church of La Magdalena and the Geographic Center of Mexico monument.`,
    },
    hospedaje: {
      title: 'Hotels in Tequisquiapan: where to stay',
      description: (n) => `${n} hotels, boutique hotels and cabins in Tequisquiapan, Querétaro, Mexico: with a pool, hot tub, spa, pet-friendly or downtown. Photos, phone, website and map.`,
    },
    compras: {
      title: 'Markets, crafts and basketry in Tequisquiapan',
      description: (n) => `${n} places to shop in Tequisquiapan: markets, craft shops and basket-weaving workshops, with a map and directions.`,
    },
  },
};

export default async function CategoriaPage({ params }: PageProps<'/[lang]/lugares/[categoria]'>) {
  const p = await params;
  const lang = langOf(p);
  const category = categoryFromSlug(p.categoria);
  if (!category) notFound();
  // /lugares/eventos y /lugares/rutas no son listados de lugares: van a su sección.
  const section = SECTION_OF_CATEGORY[category];
  if (section) permanentRedirect(href(lang, section));
  const full = await getPlaces(lang);
  const all = full.map(toSummary);
  // Patrocinados primero (sort es estable: el resto conserva su orden).
  const places = all.filter((x) => x.category === category).sort((a, b) => Number(b.sponsored) - Number(a.sponsored));
  const c = categoryInfo(lang, category);
  // Hospedaje: los que se reservan en línea, con su botón medido (src `categoria:hospedaje`).
  const stays = category === 'hospedaje' ? bookable(full) : [];
  const active = activeTypePages(all).filter((t) => t.category === category);
  const types = active.filter((t) => !isNeedPage(t));
  const needs = active.filter(isNeedPage);
  // Filtros con página propia → a esa página (las que Google indexa), no a ?tipo=.
  const byKey = typePageByKey(category, places);
  const typeLinks = Object.fromEntries(
    subcategoriesOf(places).flatMap((s) => {
      const t = byKey.get(s.key);
      return t ? [[s.slug, href(lang, `/lugares/${CATEGORIES[category].slug}/${t.slug}`)]] : [];
    }),
  );

  const title = H1[lang][category] ?? (lang === 'en' ? `${c.label} in Tequisquiapan` : `${c.label} en Tequisquiapan`);
  // Migas y lista para Google, igual que en las páginas por tipo.
  const jsonLd = [
    {
      '@context': 'https://schema.org',
      '@type': 'BreadcrumbList',
      itemListElement: [
        { '@type': 'ListItem', position: 1, name: lang === 'en' ? 'Places' : 'Lugares', item: `${SITE_URL}${href(lang, '/lugares')}` },
        { '@type': 'ListItem', position: 2, name: c.label, item: `${SITE_URL}${href(lang, `/lugares/${c.slug}`)}` },
      ],
    },
    {
      '@context': 'https://schema.org',
      '@type': 'ItemList',
      name: title,
      numberOfItems: places.length,
      itemListElement: places.map((x, i) => ({ '@type': 'ListItem', position: i + 1, name: x.name, url: `${SITE_URL}${href(lang, `/lugar/${x.slug}`)}` })),
    },
  ];

  return (
    <>
      <JsonLd data={jsonLd} />
      <PageIntro title={title}>
        {c.blurb}
        {types.length > 0 && (
          // Links a las páginas por tipo (lib/tipos.ts): así Google las encuentra desde la categoría.
          <span className="mt-4 block text-body text-muted">
            {lang === 'en' ? 'By type: ' : 'Por tipo: '}
            {types.map((t, i) => (
              <Fragment key={t.slug}>
                {i > 0 && (i === types.length - 1 ? (lang === 'en' ? ' and ' : ' y ') : ', ')}
                <Link href={href(lang, `/lugares/${c.slug}/${t.slug}`)} className="text-ink underline decoration-1 underline-offset-4 hover:decoration-2">
                  {t.label[lang].toLowerCase()}
                </Link>
              </Fragment>
            ))}
            .
          </span>
        )}
        {needs.length > 0 && (
          // Páginas por necesidad (hoteles con alberca, pet friendly…), lo que más se busca en Google.
          <span className="mt-2 block text-body text-muted">
            {lang === 'en' ? 'Popular searches: ' : 'Lo que más se busca: '}
            {needs.map((t, i) => (
              <Fragment key={t.slug}>
                {i > 0 && (i === needs.length - 1 ? (lang === 'en' ? ' and ' : ' y ') : ', ')}
                <Link href={href(lang, `/lugares/${c.slug}/${t.slug}`)} className="text-ink underline decoration-1 underline-offset-4 hover:decoration-2">
                  {t.label[lang].toLowerCase()}
                </Link>
              </Fragment>
            ))}
            .
          </span>
        )}
      </PageIntro>
      <div className="frame">
        <CategoryTabs places={all} active={category} lang={lang} />
        <div className="mt-10">
          {/* Las tarjetas llevan <h3>: sin este título, saltarían del <h1> al <h3>. */}
          <h2 className="sr-only">{lang === 'en' ? 'List of places' : 'Lista de lugares'}</h2>
          {places.length > 0 ? (
            <Suspense fallback={<PlaceGrid places={places} lang={lang} reveal={false} className="mt-12" />}>
              <PlaceExplorer places={places} lang={lang} typeLinks={typeLinks} />
            </Suspense>
          ) : (
            <p className="text-center text-muted">{lang === 'en' ? 'No places in this category yet.' : 'Todavía no hay lugares en esta categoría.'}</p>
          )}
        </div>
        {stays.length > 0 && (
          <div className="mt-8 max-w-[760px]">
            <StayNearby
              stays={stays}
              src="categoria:hospedaje"
              showAll={false}
              lang={lang}
              title={lang === 'en' ? 'Book online' : 'Se reservan en línea'}
              lead={lang === 'en' ? 'Places to stay you can book on a booking site, with confirmed details.' : 'Alojamientos que puedes reservar en una plataforma, con datos confirmados.'}
            />
          </div>
        )}
        {category === 'hospedaje' && <MoreStays src="categoria:hospedaje" lang={lang} />}
      </div>
    </>
  );
}
