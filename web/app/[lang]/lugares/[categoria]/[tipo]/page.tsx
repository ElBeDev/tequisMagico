import type { Metadata } from 'next';
import { notFound } from 'next/navigation';
import { Suspense } from 'react';
import { CATEGORIES, SITE_URL, categoryFromSlug, categoryInfo, getPlaces, subcategoriesOf, toSummary } from '@/lib/data';
import { LANGS, alternates, href, langOf } from '@/lib/i18n';
import { MIN_PLACES, activeTypePages, isNeedPage, placesOfType, typePage, typePageByKey } from '@/lib/tipos';
import { JsonLd } from '@/components/Cards';
import { PlaceGrid, TypeTabs } from '@/components/PlaceGrid';
import PlaceExplorer from '@/components/PlaceExplorer';
import { PageIntro } from '@/components/Section';
import GuideText from '@/components/GuideText';

// Página por tipo de lugar (lib/tipos.ts): /lugares/experiencias/balnearios. Solo existe con
// MIN_PLACES lugares o más; si un tipo baja de ahí (un lugar desactivado), da 404 y sale del sitemap.
export const revalidate = 300;

export async function generateStaticParams() {
  const places = await getPlaces();
  return LANGS.flatMap((lang) => activeTypePages(places).map((t) => ({ lang, categoria: CATEGORIES[t.category].slug, tipo: t.slug })));
}

async function load(params: PageProps<'/[lang]/lugares/[categoria]/[tipo]'>['params']) {
  const p = await params;
  const lang = langOf(p);
  const category = categoryFromSlug(p.categoria);
  const type = category ? typePage(category, p.tipo) : undefined;
  if (!category || !type) return null;
  const all = (await getPlaces(lang)).map(toSummary);
  const places = placesOfType(type, all);
  if (places.length < MIN_PLACES) return null;
  return { lang, category, type, all, places };
}

export async function generateMetadata({ params }: PageProps<'/[lang]/lugares/[categoria]/[tipo]'>): Promise<Metadata> {
  const data = await load(params);
  if (!data) return {};
  const { lang, type, places } = data;
  const path = `/lugares/${CATEGORIES[type.category].slug}/${type.slug}`;
  const has = (feature: string) => places.filter((pl) => pl.featureKeys.includes(feature)).length;
  const description = type.description[lang](places.length, has);
  return {
    title: type.metaTitle?.[lang](places.length) ?? type.title[lang],
    description,
    alternates: alternates(lang, path),
    // Sin `openGraph` propio: uno aquí reemplaza al del layout y la página se queda sin og:image.
  };
}

export default async function TipoPage({ params }: PageProps<'/[lang]/lugares/[categoria]/[tipo]'>) {
  const data = await load(params);
  if (!data) notFound();
  const { lang, category, type, all, places } = data;
  const c = categoryInfo(lang, category);
  const path = `/lugares/${c.slug}/${type.slug}`;
  // Primero los tipos de lugar y después las páginas por necesidad (con alberca, pet friendly…).
  const siblings = activeTypePages(all)
    .filter((t) => t.category === category)
    .sort((a, b) => Number(isNeedPage(a)) - Number(isNeedPage(b)));
  // Filtros con página propia (restaurantes → pizzerías) llevan a ella, no a ?tipo=. En las páginas por
  // necesidad no: "pet friendly + pizzería" no es lo mismo que la página de pizzerías.
  const byKey = isNeedPage(type) ? new Map() : typePageByKey(category, all);
  const typeLinks = Object.fromEntries(
    subcategoriesOf(places).flatMap((s) => {
      const t = byKey.get(s.key);
      return t && t.slug !== type.slug ? [[s.slug, href(lang, `/lugares/${c.slug}/${t.slug}`)]] : [];
    }),
  );
  // "Con alberca en Tequisquiapan" no se entiende solo: las páginas por necesidad usan su título completo.
  const title = isNeedPage(type)
    ? type.title[lang]
    : lang === 'en'
      ? `${type.label.en} in Tequisquiapan`
      : `${type.label.es} en Tequisquiapan`;

  // Migas y lista para Google: la página como listado de sus lugares.
  const jsonLd = [
    {
      '@context': 'https://schema.org',
      '@type': 'BreadcrumbList',
      itemListElement: [
        { '@type': 'ListItem', position: 1, name: lang === 'en' ? 'Places' : 'Lugares', item: `${SITE_URL}${href(lang, '/lugares')}` },
        { '@type': 'ListItem', position: 2, name: c.label, item: `${SITE_URL}${href(lang, `/lugares/${c.slug}`)}` },
        { '@type': 'ListItem', position: 3, name: type.label[lang], item: `${SITE_URL}${href(lang, path)}` },
      ],
    },
    {
      '@context': 'https://schema.org',
      '@type': 'ItemList',
      name: title,
      numberOfItems: places.length,
      itemListElement: places.map((p, i) => ({ '@type': 'ListItem', position: i + 1, name: p.name, url: `${SITE_URL}${href(lang, `/lugar/${p.slug}`)}` })),
    },
  ];

  return (
    <>
      <JsonLd data={jsonLd} />
      <PageIntro title={title}>
        <GuideText text={type.intro[lang]} lang={lang} />
      </PageIntro>
      <div className="frame">
        <TypeTabs types={siblings} category={category} active={type.slug} lang={lang} />
        <div className="mt-10">
          {/* Las tarjetas llevan <h3>: sin este título, saltarían del <h1> al <h3>. */}
          <h2 className="sr-only">{lang === 'en' ? 'List of places' : 'Lista de lugares'}</h2>
          <Suspense fallback={<PlaceGrid places={places} lang={lang} reveal={false} className="mt-12" />}>
            <PlaceExplorer places={places} lang={lang} subfilters={type.keys.length !== 1} typeLinks={typeLinks} />
          </Suspense>
        </div>
      </div>
    </>
  );
}
