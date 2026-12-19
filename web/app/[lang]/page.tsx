import type { Metadata } from 'next';
import Link from 'next/link';
import {
  SITE_ORG,
  SITE_NAME,
  SITE_URL,
  THEMATIC_ROUTES,
  eventStatus,
  getEvents,
  getPlaces,
  placesForRoute,
  routeText,
  toSummary,
  todayInTequis,
} from '@/lib/data';
import { dict } from '@/lib/dict';
import { GUIDES, guidesFor } from '@/lib/guides';
import { LOCALE, alternates, href, langOf } from '@/lib/i18n';
import { PHOTOS } from '@/lib/photos';
import { ACTIVITY_DEFS, BIG_WORD_DEFS, HERO_PHOTOS, HOME_COPY as COPY } from '@/lib/home';
import { NEARBY, TEQUIS } from '@/lib/surroundings';
import { nextEditionFor, programFor } from '@/lib/programas';
import { EventCard, EventTile, JsonLd, StoryCard } from '@/components/Cards';
import Hero from '@/components/Hero';
import Activities, { type Activity } from '@/components/Activities';
import EventStrip from '@/components/home/EventStrip';
import EventNow from '@/components/home/EventNow';
import Intro from '@/components/home/Intro';
import ExploreTequis from '@/components/home/ExploreTequis';
import Featured from '@/components/home/Featured';
import BigWords from '@/components/home/BigWords';
import ColorShift from '@/components/home/ColorShift';
import DragRow from '@/components/home/DragRow';
import MapStory from '@/components/home/MapStory';
import Surroundings from '@/components/home/Surroundings';
import AppInvite from '@/components/home/AppInvite';
import { MoreLink, SectionTitle } from '@/components/Section';

export const revalidate = 300;

export async function generateMetadata({ params }: PageProps<'/[lang]'>): Promise<Metadata> {
  return { alternates: alternates(langOf(await params), '/') };
}

/** Un destacado con información confirmada; cambia cada día entre los que haya. */
function pickFeatured<T extends { isFeatured: boolean; contentVerified: boolean; thumbnailUrl: string | null }>(places: T[], today: string): T | undefined {
  const pool = places.filter((p) => p.isFeatured && p.contentVerified && p.thumbnailUrl);
  if (!pool.length) return undefined;
  const day = Math.floor(Date.parse(`${today}T00:00:00Z`) / 86_400_000);
  return pool[day % pool.length];
}

export default async function Home({ params }: PageProps<'/[lang]'>) {
  const lang = langOf(await params);
  const c = COPY[lang];
  const t = dict(lang);
  const h = (path: string) => href(lang, path);
  const [places, events] = await Promise.all([getPlaces(lang), getEvents(lang)]);
  const today = todayInTequis();
  const current = events.filter((e) => eventStatus(e, today) !== 'past');
  const nextEvent = current[0];
  // Temporada: mientras dura un evento con programa (la Villa Navideña, dic 2026), abre la portada con su foto
  // y su botón, y lo que hay hoy va en grande debajo. Al terminar, la portada vuelve sola a la de siempre.
  const nowProgram = nextEvent && eventStatus(nextEvent, today) === 'happening' ? programFor(nextEvent.id) : undefined;
  // Un evento anual que ya pasó y cuya siguiente edición ya buscan (la Feria del Queso y el Vino 2027).
  const soon = events
    .filter((e) => eventStatus(e, today) === 'past')
    .flatMap((e) => {
      const next = nextEditionFor(e.id, Number(e.startDate.slice(0, 4)));
      return next ? [{ slug: e.slug, ...next.teaser }] : [];
    });
  const en = lang === 'en';
  const featured = pickFeatured(places, today);
  const guides = guidesFor(lang);

  const activities: Activity[] = ACTIVITY_DEFS.flatMap((a, i) => {
    const matches = places.filter((p) => p.subcategoryKey === a.subcategory);
    if (!matches.length) return [];
    return [{
      ...c.activities[i],
      image: a.image,
      href: h(matches.length === 1 ? `/lugar/${matches[0].slug}` : `/lugares/${matches[0].category === 'compras' ? 'compras' : 'experiencias'}`),
    }];
  });

  const count = (...cats: string[]) => places.filter((p) => cats.includes(p.category)).length;
  const doors = [
    { href: h('/lugares'), image: PHOTOS.globoValle.src, count: count('turistico', 'experiencias') },
    { href: h('/lugares/gastronomia'), image: PHOTOS.cata.src, count: count('gastronomia') },
    { href: h('/lugares/hospedaje'), image: PHOTOS.portalesPlaza.src, count: count('hospedaje') },
  ].map((d, i) => ({ ...d, ...c.doors[i] }));

  const routeCards = THEMATIC_ROUTES.map((r) => ({ r, stops: placesForRoute(r, places) })).filter((x) => x.stops.length > 0);

  return (
    <>
      <JsonLd data={{ '@context': 'https://schema.org', '@type': 'WebSite', name: SITE_NAME, url: `${SITE_URL}${h('/')}`, inLanguage: LOCALE[lang], publisher: SITE_ORG }} />

      <Hero
        title="Tequisquiapan"
        lead={c.lead}
        promisePrefix={c.promisePrefix}
        photosLabel={c.photosLabel}
        photoLabel={c.photoLabel}
        slides={[
          ...(nowProgram
            ? [{
                src: PHOTOS.villaCarrusel.src,
                alt: en ? 'The Villa Navideña carousel in front of the parish church' : 'El carrusel de la Villa Navideña frente a la parroquia',
                promise: en ? 'Christmas on the plaza' : 'una Navidad en la plaza',
              }]
            : []),
          ...HERO_PHOTOS.map((p, i) => ({ src: p.src, alt: c.heroAlts[i], promise: c.promises[i] })),
        ]}
        actions={[
          nowProgram ? { label: en ? 'Villa Navideña: what’s on today' : 'Villa Navideña: qué hay hoy', href: h(`/evento/${nextEvent.slug}`) } : { label: c.thisMonth, href: h('/eventos') },
          { label: c.thingsToDo, href: h('/lugares') },
        ]}
      />

      {nowProgram ? (
        <EventNow event={nextEvent} program={nowProgram} today={today} lang={lang} />
      ) : (
        nextEvent && <EventStrip event={nextEvent} today={today} lang={lang} />
      )}

      <Intro doors={doors} lang={lang} today={today} />

      <ExploreTequis places={places.map(toSummary)} lang={lang} />

      {featured && <Featured place={featured} lang={lang} />}

      {/* Agenda: el evento más cercano en grande y los siguientes en lista */}
      {current.length > 0 && (
        <section className="frame pt-40" aria-labelledby="agenda-title">
          <div className="flex flex-wrap items-end justify-between gap-6">
            <SectionTitle id="agenda-title" title={c.events} />
            <MoreLink href={h('/eventos')}>{c.fullCalendar}</MoreLink>
          </div>
          <div className="mt-14 grid grid-cols-1 gap-12 lg:grid-cols-[1.1fr_1fr] lg:gap-20">
            <EventTile event={current[0]} today={today} lang={lang} large />
            {current.length > 1 && (
              <div className="self-start">
                {current.slice(1, 5).map((e) => (
                  <EventCard key={e.id} event={e} today={today} lang={lang} />
                ))}
              </div>
            )}
          </div>
          {soon.map((s) => (
            <p key={s.slug} data-reveal="up" className="mt-12 max-w-[60ch] text-lead leading-snug">
              {s.text[lang]}{' '}
              <Link href={h(`/evento/${s.slug}`)} className="underline decoration-1 underline-offset-4 hover:decoration-2">{s.link[lang]}</Link>
            </p>
          ))}
        </section>
      )}

      {/* Por qué Tequis: palabras gigantes; el fondo se vuelve verde salvia al salir */}
      <ColorShift to="#a3ad94" className="pb-40 pt-40">
        <section className="frame" aria-labelledby="porque-title">
          <div className="grid grid-cols-1 gap-8 lg:grid-cols-2 lg:items-end">
            <SectionTitle id="porque-title" title={c.whyTitle} />
            <p data-reveal="up" className="max-w-[48ch] text-lead leading-snug">
              {c.whyText}
            </p>
          </div>
          <div className="mt-16">
            <BigWords items={BIG_WORD_DEFS.map((w, i) => ({ ...w, ...c.bigWords[i], href: h(w.href) }))} cursor={t.cursorView} />
          </div>
        </section>
      </ColorShift>

      {activities.length > 0 && <Activities items={activities} lang={lang} />}

      {/* Ideas de viaje: campo ocre de orilla a orilla con las rutas y las guías para arrastrar */}
      <section className="overflow-hidden bg-ochre py-28" aria-labelledby="ideas-title">
        <div className="frame grid grid-cols-1 items-center gap-12 lg:grid-cols-[0.7fr_1.3fr]">
          <div>
            <h2 id="ideas-title" data-split="lines" className="heading max-w-[12ch]">{c.ideasTitle}</h2>
            <p data-reveal="up" className="mt-6 max-w-[40ch] text-lead leading-snug">
              {c.ideasText(routeCards.length, GUIDES.length)}
            </p>
            <div data-reveal="up" className="mt-8 flex flex-wrap gap-3">
              <Link href={h('/rutas')} className="btn">{c.seeRoutes}</Link>
              <Link href={h('/guias')} className="btn-outline">{c.theGuides}</Link>
            </div>
          </div>
          <DragRow cursor={t.cursorDrag} className="-mr-[var(--margin)] gap-5 pr-[var(--margin)]">
            {routeCards.map(({ r, stops }) => (
              <StoryCard
                key={r.slug}
                href={h(`/rutas/${r.slug}`)}
                image={stops[0].thumbnailUrl}
                title={routeText(lang, r).title}
                kicker={c.stops(stops.length)}
                cursor={t.cursorDrag}
              />
            ))}
            {GUIDES.map((g, i) => (
              <StoryCard key={g.slug} href={h(`/guias/${g.slug}`)} image={g.photo.src} title={guides[i].title} kicker={c.guide} cursor={t.cursorDrag} />
            ))}
          </DragRow>
        </div>
      </section>

      <div>
        <MapStory
          count={places.length}
          lang={lang}
          places={places.map((p) => ({ slug: p.slug, name: p.name, subcategory: p.subcategory, lat: p.latitude, lng: p.longitude, image: p.thumbnailUrl }))}
        />
      </div>

      <Surroundings center={TEQUIS} places={NEARBY} lang={lang} />

      <AppInvite lang={lang} />
    </>
  );
}
