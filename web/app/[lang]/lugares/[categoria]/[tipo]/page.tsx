import type { Metadata } from 'next';
import { notFound } from 'next/navigation';
import { Suspense } from 'react';
import { CATEGORIES, SITE_URL, categoryFromSlug, categoryInfo, getPlaces, subcategoriesOf, toSummary, type PlaceSummary } from '@/lib/data';
import { LANGS, alternates, href, langOf } from '@/lib/i18n';
import { MIN_PLACES, activeTypePages, isNeedPage, placesOfType, typePage, typePageByKey } from '@/lib/tipos';
import { JsonLd } from '@/components/Cards';
import { PlaceGrid, TypeTabs } from '@/components/PlaceGrid';
import PlaceExplorer from '@/components/PlaceExplorer';
import { PageIntro } from '@/components/Section';
import GuideText from '@/components/GuideText';
import { MoreStays, StayNearby, bookable, isAlcoholRelated } from '@/components/StayNearby';
import { Faq, faqJsonLd } from '@/components/InfoSections';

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
  const full = await getPlaces(lang);
  const all = full.map(toSummary);
  // Patrocinados primero (sort es estable: el resto conserva su orden).
  const places = placesOfType(type, all).sort((a, b) => Number(b.sponsored) - Number(a.sponsored));
  if (places.length < MIN_PLACES) return null;
  return { lang, category, type, all, places, full };
}

export async function generateMetadata({ params }: PageProps<'/[lang]/lugares/[categoria]/[tipo]'>): Promise<Metadata> {
  const data = await load(params);
  if (!data) return {};
  const { lang, type, places } = data;
  const path = `/lugares/${CATEGORIES[type.category].slug}/${type.slug}`;
  const has = (feature: string) => places.filter((pl) => pl.featureKeys.includes(feature)).length;
  const description = type.description[lang](places.length, has);
  // Hospedaje: el año en el título ayuda a que la gente elija el resultado (búsquedas de "hoteles con
  // alberca", "pet friendly", "en el centro": posición 9–13 y 0 clics, Search Console, nov 2026).
  const base = type.metaTitle?.[lang](places.length) ?? type.title[lang];
  return {
    title: type.category === 'hospedaje' ? `${base} (${new Date().getFullYear()})` : base,
    description,
    alternates: alternates(lang, path),
    // Sin `openGraph` propio: uno aquí reemplaza al del layout y la página se queda sin og:image.
  };
}

export default async function TipoPage({ params }: PageProps<'/[lang]/lugares/[categoria]/[tipo]'>) {
  const data = await load(params);
  if (!data) notFound();
  const { lang, category, type, all, places, full } = data;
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

  // Hospedaje: los del listado que se reservan en línea (botón medido por /go/, src `tipo:<slug>`) y
  // preguntas frecuentes armadas con los mismos datos (no se escriben cifras a mano).
  const lodging = category === 'hospedaje';
  const stays = lodging ? bookable(full, new Set(places.map((p) => p.id))) : [];
  const verifiedIds = new Set(full.filter((f) => f.contentVerified).map((f) => f.id));
  const pool = lodging && type.features?.some((f) => f.startsWith('Alberca')) ? poolFacts(lang, places, verifiedIds, type.label[lang].toLowerCase()) : null;
  const faq = lodging
    ? [...(pool?.faq ?? []), ...lodgingFaq(lang, type.title[lang], places.length, places.filter((p) => verifiedIds.has(p.id)).length, stays.map((p) => p.name))]
    : [];

  return (
    <>
      <JsonLd data={jsonLd} />
      {faq.length > 0 && <JsonLd data={faqJsonLd(faq)} />}
      <PageIntro title={title}>
        <GuideText text={type.intro[lang]} lang={lang} />
        {pool && <p className="mt-4">{pool.summary}</p>}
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
        {stays.length > 0 && (
          <div className="mt-8 max-w-[760px]">
            <StayNearby
              stays={stays}
              src={`tipo:${type.slug}`}
              lang={lang}
              title={lang === 'en' ? 'Book online' : 'Se reservan en línea'}
              lead={lang === 'en' ? 'From this list, the ones you can book on a booking site.' : 'De esta lista, los que puedes reservar en una plataforma.'}
            />
          </div>
        )}
        {lodging && !isAlcoholRelated(type.intro[lang], type.title[lang]) && <MoreStays src={`tipo:${type.slug}`} lang={lang} cabins={type.slug === 'cabanas' || type.slug === 'camping'} />}
        {faq.length > 0 && (
          <div className="mt-20 max-w-[760px]">
            <Faq title={lang === 'en' ? 'FAQ' : 'Preguntas frecuentes'} faq={faq} />
          </div>
        )}
      </div>
    </>
  );
}

/** Páginas de alberca: un resumen arriba (respuesta primero) y preguntas con lo que la gente agrega
 *  al buscar ("climatizada", "techada", "en el centro", "cabañas", "pet friendly"; Search Console, dic
 *  2026). Todo se cuenta del listado; los nombres, solo de lugares confirmados (content_verified).
 *  Una pregunta cuyo grupo es el listado entero (en la página de climatizada, "¿cuáles son
 *  climatizadas?") se omite. */
function poolFacts(lang: 'es' | 'en', places: PlaceSummary[], verified: Set<string>, label: string) {
  const en = lang === 'en';
  const and = en ? 'and' : 'y';
  const list = (names: string[], max = 8) => {
    const shown = names.slice(0, max);
    const rest = names.length - shown.length;
    if (rest > 0) return `${shown.join(', ')} ${and} ${rest} ${en ? 'more' : 'más'}`;
    return shown.length > 1 ? `${shown.slice(0, -1).join(', ')} ${and} ${shown[shown.length - 1]}` : shown[0];
  };
  const has = (f: string) => (p: PlaceSummary) => p.featureKeys.includes(f);
  const cabin = (p: PlaceSummary) => ['Cabañas', 'Glamping', 'Camping'].includes(p.subcategoryKey ?? '');
  const groups = {
    heated: places.filter(has('Alberca climatizada')),
    indoor: places.filter(has('Alberca techada')),
    centre: places.filter(has('Centro')),
    cabins: places.filter(cabin),
    pets: places.filter(has('Pet Friendly')),
    family: places.filter(has('Familiar')),
  };
  const names = (g: PlaceSummary[]) => g.filter((p) => verified.has(p.id)).map((p) => p.name);
  const useful = (g: PlaceSummary[]) => g.length > 0 && g.length < places.length && names(g).length > 0;

  const parts = [
    useful(groups.heated) ? (en ? `${groups.heated.length} with a heated pool` : `${groups.heated.length} con alberca climatizada`) : '',
    useful(groups.indoor) ? (en ? `${groups.indoor.length} with an indoor one` : `${groups.indoor.length} con alberca techada`) : '',
    useful(groups.centre) ? (en ? `${groups.centre.length} in the center (a few blocks from the main square)` : `${groups.centre.length} en el centro (a pocas cuadras de la plaza)`) : '',
    useful(groups.cabins) ? (en ? `${groups.cabins.length} cabins or glamping sites` : `${groups.cabins.length} son cabañas o glamping`) : '',
  ].filter(Boolean);
  const head = en ? `This list has ${places.length} places to stay ${label}` : `En este listado hay ${places.length} hospedajes ${label}`;
  const summary = parts.length ? `${head}: ${list(parts, 9)}.` : `${head}.`;

  const faq: { q: string; a: string }[] = [];
  const add = (g: PlaceSummary[], q: string, lead: string) => {
    if (useful(g)) faq.push({ q, a: `${lead} ${list(names(g))}.` });
  };
  if (en) {
    add(groups.heated, 'Which hotels in Tequisquiapan have a heated pool?', `${groups.heated.length} on our list; among the confirmed ones:`);
    add(groups.indoor, 'Are there hotels with an indoor pool?', 'Yes:');
    add(groups.centre, 'Which hotels with a pool are in the town center?', `${groups.centre.length} are within walking distance of the main square, among them`);
    add(groups.cabins, 'Are there cabins with a pool?', 'Yes:');
    add(groups.pets, 'Are there pet-friendly places with a pool?', 'Yes:');
    add(groups.family, 'Which ones are good for families?', 'The ones that welcome families include');
  } else {
    add(groups.heated, '¿Qué hoteles de Tequisquiapan tienen alberca climatizada?', `En nuestro listado, ${groups.heated.length}; de los confirmados:`);
    add(groups.indoor, '¿Hay hoteles con alberca techada?', 'Sí:');
    add(groups.centre, '¿Qué hoteles con alberca están en el centro?', `${groups.centre.length} están a pie de la plaza principal, entre ellos`);
    add(groups.cabins, '¿Hay cabañas con alberca?', 'Sí:');
    add(groups.pets, '¿Hay hospedajes con alberca que acepten mascotas?', 'Sí:');
    add(groups.family, '¿Cuáles son buenos para ir en familia?', 'Entre los que reciben familias están');
  }
  return { summary, faq };
}

/** Preguntas de las páginas de hospedaje, con las cifras del listado. Sin mencionar vino ni ferias de
 *  vino: la página lleva botones de Booking. */
function lodgingFaq(lang: 'es' | 'en', title: string, n: number, verified: number, bookableNames: string[]) {
  const out: { q: string; a: string }[] = [];
  const list = (names: string[]) => (names.length > 1 ? `${names.slice(0, -1).join(', ')} ${lang === 'en' ? 'and' : 'y'} ${names[names.length - 1]}` : names[0]);
  if (lang === 'en') {
    const m = title.match(/^(.*) in Tequisquiapan$/);
    if (m) out.push({ q: `How many ${m[1].charAt(0).toLowerCase()}${m[1].slice(1)} are there in Tequisquiapan?`, a: `Our list has ${n}; ${verified} of them with details confirmed with the business.` });
    if (bookableNames.length) out.push({ q: `Which ones can you book online?`, a: `${list(bookableNames)}. The others take bookings by phone, WhatsApp or on their own website.` });
    out.push({ q: 'When should you book?', a: 'Long weekends, school holidays and December fill the town up: book ahead.' });
  } else {
    const m = title.match(/^(.*?) (?:en|de) Tequisquiapan$/);
    if (m) out.push({ q: `¿Cuántos ${m[1].charAt(0).toLowerCase()}${m[1].slice(1)} hay en Tequisquiapan?`, a: `En nuestro listado hay ${n}; ${verified} con datos confirmados con el negocio.` });
    if (bookableNames.length) out.push({ q: '¿Cuáles se pueden reservar en línea?', a: `${list(bookableNames)}. Los demás reciben reservaciones por teléfono, WhatsApp o en su propia web.` });
    out.push({ q: '¿Cuándo conviene reservar?', a: 'En puentes, vacaciones y diciembre el pueblo se llena: reserva con tiempo.' });
  }
  return out;
}
