import type { Metadata } from 'next';
import Link from 'next/link';
import { SITE_URL, formatDateRange, getEvents, getPlaces, toSummary, todayInTequis, weekendRange, type Place } from '@/lib/data';
import { opensOn } from '@/lib/schedule';
import { alternates, href, langOf, type Lang } from '@/lib/i18n';
import { guidesFor, GUIDES } from '@/lib/guides';
import { PageIntro, MoreLink } from '@/components/Section';
import { EventCard, JsonLd } from '@/components/Cards';
import { PlaceGrid } from '@/components/PlaceGrid';
import Weather from '@/components/Weather';
import ShareButtons from '@/components/ShareButtons';

// "Este fin de semana en Tequis": se arma sola con lo que hay de viernes a domingo (eventos,
// pronóstico, lugares confirmados que abren el sábado o el domingo y la guía de temporada). Existe
// porque las búsquedas suben cada fin de semana (docs/web/plan-seo-2026-11.md §7) y para tener algo
// nuevo que compartir cada jueves (docs/web/plan-crecimiento-2026-12.md, A2). Se regenera cada hora.
export const revalidate = 3600;

export async function generateMetadata({ params }: PageProps<'/[lang]/este-fin-de-semana'>): Promise<Metadata> {
  const lang = langOf(await params);
  const w = weekendRange();
  const dates = formatDateRange(w.start, w.end, lang);
  return lang === 'en'
    ? {
        title: `This weekend in Tequisquiapan (${dates}): events, weather and what’s open`,
        description: `What’s on in Tequisquiapan this weekend, ${dates}: events, the weather forecast, places open on Saturday and Sunday, and where to eat.`,
        alternates: alternates(lang, '/este-fin-de-semana'),
      }
    : {
        title: `Qué hacer este fin de semana en Tequisquiapan (${dates})`,
        description: `Lo que pasa en Tequisquiapan este fin de semana, ${dates}: eventos, el pronóstico del clima, lugares que abren sábado y domingo y dónde comer.`,
        alternates: alternates(lang, '/este-fin-de-semana'),
      };
}

const addDays = (iso: string, n: number) => new Date(Date.parse(`${iso}T00:00:00Z`) + n * 86_400_000).toISOString().slice(0, 10);

/** Confirmados que abren el sábado o el domingo (según su horario), destacados primero. */
function openThisWeekend(places: Place[], categories: Place['category'][], n: number): Place[] {
  return places
    .filter((p) => categories.includes(p.category) && p.contentVerified && (opensOn(p.schedule, 'sabado') || opensOn(p.schedule, 'domingo')))
    .sort((a, b) => Number(b.sponsored) - Number(a.sponsored) || Number(b.isFeatured) - Number(a.isFeatured) || a.name.localeCompare(b.name, 'es'))
    .slice(0, n);
}

/** Guía de temporada según la fecha (la de Navidad del 1 dic al 6 ene). */
function seasonalGuide(today: string): string | null {
  const md = today.slice(5);
  if (md >= '12-01' || md <= '01-06') return 'navidad';
  return null;
}

function copy(lang: Lang) {
  return lang === 'en'
    ? {
        title: 'This weekend in Tequis',
        lead: (d: string) => `What’s on from Friday to Sunday, ${d}: events, the forecast, and confirmed places that open on the weekend. Updated every hour.`,
        events: 'Events',
        noEvents: 'No events announced for these days. The town is still worth it: the plaza, the market and the hot springs open every weekend.',
        weather: 'The weather',
        todo: 'Open on the weekend',
        todoLead: 'Hot springs, sights and things to do with confirmed hours that open on Saturday or Sunday.',
        eat: 'Where to eat',
        eatLead: 'Restaurants with confirmed hours that open on the weekend. Hours change: call before you go.',
        plan: 'Plan it',
        stay: 'Where to stay',
        allEvents: 'All events',
        allTodo: 'All things to do',
        allFood: 'All food and drink',
      }
    : {
        title: 'Este fin de semana en Tequis',
        lead: (d: string) => `Lo que hay de viernes a domingo, ${d}: eventos, el pronóstico y lugares confirmados que abren el fin de semana. Se actualiza cada hora.`,
        events: 'Eventos',
        noEvents: 'No hay eventos anunciados para estos días. El pueblo vale la pena igual: la plaza, el mercado y los balnearios abren todos los fines de semana.',
        weather: 'El clima',
        todo: 'Abren el fin de semana',
        todoLead: 'Balnearios, sitios y cosas que hacer con horario confirmado que abren el sábado o el domingo.',
        eat: 'Dónde comer',
        eatLead: 'Restaurantes con horario confirmado que abren el fin de semana. Los horarios cambian: llama antes de ir.',
        plan: 'Para armarlo',
        stay: 'Dónde dormir',
        allEvents: 'Todos los eventos',
        allTodo: 'Todo lo que hay que hacer',
        allFood: 'Todo para comer y beber',
      };
}

export default async function EsteFinDeSemanaPage({ params }: PageProps<'/[lang]/este-fin-de-semana'>) {
  const lang = langOf(await params);
  const c = copy(lang);
  const today = todayInTequis();
  const w = weekendRange(today);
  const [events, places] = await Promise.all([getEvents(lang).catch(() => []), getPlaces(lang).catch(() => [])]);
  const weekendEvents = events.filter((e) => e.startDate <= w.end && e.endDate >= w.start);
  const todo = openThisWeekend(places, ['experiencias', 'turistico'], 6);
  const eat = openThisWeekend(places, ['gastronomia'], 6);
  const days = [w.start, addDays(w.start, 1), w.end].filter((d) => d >= today);
  const dates = formatDateRange(w.start, w.end, lang);
  const guides = guidesFor(lang);
  const guideLinks = ['fin-de-semana', 'en-un-dia', seasonalGuide(today)]
    .filter((s): s is string => !!s)
    .map((slug) => ({ slug, title: guides[GUIDES.findIndex((g) => g.slug === slug)]?.title }))
    .filter((g) => g.title);
  const url = `${SITE_URL}${href(lang, '/este-fin-de-semana')}`;

  return (
    <>
      <JsonLd
        data={{
          '@context': 'https://schema.org',
          '@type': 'CollectionPage',
          name: c.title,
          url,
          dateModified: new Date().toISOString(),
          about: { '@type': 'TouristDestination', name: 'Tequisquiapan', address: { '@type': 'PostalAddress', addressLocality: 'Tequisquiapan', addressRegion: 'Querétaro', addressCountry: 'MX' } },
          ...(weekendEvents.length > 0 && {
            mainEntity: {
              '@type': 'ItemList',
              itemListElement: weekendEvents.map((e, i) => ({ '@type': 'ListItem', position: i + 1, url: `${SITE_URL}${href(lang, `/evento/${e.slug}`)}`, name: e.title })),
            },
          }),
        }}
      />
      <PageIntro title={c.title} lead={c.lead(dates)}>
        <ShareButtons url={url} title={c.title} lang={lang} className="mt-8" />
      </PageIntro>

      <div className="frame grid grid-cols-1 gap-x-24 gap-y-16 lg:grid-cols-[minmax(0,1.3fr)_minmax(0,1fr)]">
        <section aria-labelledby="eventos-title">
          <h2 id="eventos-title" className="heading">{c.events}</h2>
          {weekendEvents.length === 0 ? (
            <p className="mt-6 max-w-[52ch] text-muted">{c.noEvents}</p>
          ) : (
            <div className="mt-6">
              {weekendEvents.map((e) => (
                <EventCard key={e.id} event={e} today={today} lang={lang} />
              ))}
            </div>
          )}
          <MoreLink href={href(lang, '/eventos')} className="mt-8">{c.allEvents}</MoreLink>
        </section>
        <Weather lang={lang} dates={days} title={c.weather} />
      </div>

      {todo.length > 0 && (
        <section className="frame mt-28" aria-labelledby="hacer-title">
          <h2 id="hacer-title" data-split="lines" className="heading max-w-[18ch]">{c.todo}</h2>
          <p className="mt-6 max-w-[52ch] text-lead leading-snug">{c.todoLead}</p>
          <PlaceGrid places={todo.map(toSummary)} lang={lang} className="mt-10" />
          <MoreLink href={href(lang, '/lugares/experiencias')} className="mt-10">{c.allTodo}</MoreLink>
        </section>
      )}

      {eat.length > 0 && (
        <section className="frame mt-28" aria-labelledby="comer-title">
          <h2 id="comer-title" data-split="lines" className="heading max-w-[18ch]">{c.eat}</h2>
          <p className="mt-6 max-w-[52ch] text-lead leading-snug">{c.eatLead}</p>
          <PlaceGrid places={eat.map(toSummary)} lang={lang} className="mt-10" />
          <MoreLink href={href(lang, '/lugares/gastronomia')} className="mt-10">{c.allFood}</MoreLink>
        </section>
      )}

      <section className="frame mt-28" aria-labelledby="plan-title">
        <h2 id="plan-title" className="heading">{c.plan}</h2>
        <ul className="mt-8 space-y-4">
          {guideLinks.map((g) => (
            <li key={g.slug}>
              <Link href={href(lang, `/guias/${g.slug}`)} className="font-display text-title leading-[1.05] decoration-1 underline-offset-[6px] hover:underline">{g.title}</Link>
            </li>
          ))}
          <li>
            <Link href={href(lang, '/lugares/hospedaje')} className="font-display text-title leading-[1.05] decoration-1 underline-offset-[6px] hover:underline">{c.stay}</Link>
          </li>
        </ul>
      </section>
    </>
  );
}
