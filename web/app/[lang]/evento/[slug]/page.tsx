import type { Metadata } from 'next';
import Link from 'next/link';
import { notFound } from 'next/navigation';
import { CalendarDays, MapPin, Navigation, Repeat, Ticket, User } from 'lucide-react';
import { SITE_URL, eventKey, eventStatus, formatDateRange, getEvent, getEvents, getPlaces, mapsDirectionsUrl, todayInTequis, type PlaceCategory } from '@/lib/data';
import { StayNearby, isAlcoholRelated, staysNear } from '@/components/StayNearby';
import { dict } from '@/lib/dict';
import { LANGS, alternates, href, langOf } from '@/lib/i18n';
import { JsonLd } from '@/components/Cards';
import Gallery from '@/components/Gallery';
import DayPlan, { placesNear } from '@/components/DayPlan';
import EventProgram from '@/components/EventProgram';
import EventVideos from '@/components/EventVideos';
import { photoAttrs } from '@/lib/images';
import { itemStartISO, nextEditionFor, programFor, venueName } from '@/lib/programas';
import SaveButton from '@/components/SaveButton';
import ShareButtons from '@/components/ShareButtons';
import AddToCalendar from '@/components/AddToCalendar';
import PlacesMap from '@/components/PlacesMap';

export const revalidate = 300;

export async function generateStaticParams() {
  const events = await getEvents();
  return LANGS.flatMap((lang) => events.map((e) => ({ lang, slug: e.slug })));
}

export async function generateMetadata({ params }: PageProps<'/[lang]/evento/[slug]'>): Promise<Metadata> {
  const p = await params;
  const lang = langOf(p);
  const event = await getEvent(p.slug, lang);
  if (!event) return {};
  const en = lang === 'en';
  const year = Number(event.startDate.slice(0, 4));
  const range = formatDateRange(event.startDate, event.endDate, lang);
  // Un evento anual que ya pasó no lleva el año en el título: la gente ya busca el siguiente
  // ("feria del queso y vino 2027") y "… 2026" se ve viejo. La descripción dice cuándo fue la
  // última edición y que la siguiente fecha no se ha anunciado (lo mismo que dice la ficha). Excepción: la
  // edición que sigue, si ya la buscan y la ficha dice lo que se sabe de ella (nextEditionFor).
  const pastRecurring = event.isRecurring && eventStatus(event, todayInTequis()) === 'past';
  const town = en ? 'in Tequisquiapan' : 'en Tequisquiapan';
  const oneDay = event.startDate === event.endDate;
  const description = pastRecurring
    ? en
      ? `${event.shortDescription}. The ${year} edition ${oneDay ? 'was held on' : 'ran'} ${range}; ${year + 1} dates have not been announced yet. Tequisquiapan, Querétaro, Mexico.`
      : `${event.shortDescription}. La edición ${year} se celebró ${oneDay ? 'el' : 'del'} ${range}; las fechas de ${year + 1} aún no se anuncian. Tequisquiapan, Querétaro.`
    : `${event.shortDescription}. ${range} ${en ? 'in Tequisquiapan, Querétaro, Mexico.' : 'en Tequisquiapan, Querétaro.'}`;
  // Eventos con programa (lib/programas.ts): título y descripción con lo que la gente busca (horarios,
  // pista de hielo, programa), mientras el evento no haya pasado.
  const seo = pastRecurring ? nextEditionFor(event.id, year)?.seo[lang] : programFor(event.id)?.seo[lang];
  return {
    title: seo?.title ?? (pastRecurring ? `${event.title} ${town}` : `${event.title} ${year} ${town}`),
    description: seo?.description ?? description,
    alternates: alternates(lang, `/evento/${event.slug}`),
    openGraph: { title: seo?.title ?? event.title, description: seo?.description ?? description, images: event.thumbnailUrl ? [event.thumbnailUrl] : undefined },
  };
}

export default async function EventoPage({ params }: PageProps<'/[lang]/evento/[slug]'>) {
  const p = await params;
  const lang = langOf(p);
  const t = dict(lang);
  const en = lang === 'en';
  const event = await getEvent(p.slug, lang);
  if (!event) notFound();
  const today = todayInTequis();
  const status = eventStatus(event, today);
  const program = status !== 'past' ? programFor(event.id) : undefined;
  const next = status === 'past' ? nextEditionFor(event.id, Number(event.startDate.slice(0, 4))) : undefined;
  const hasLocation = event.latitude != null && event.longitude != null;
  const pageUrl = `${SITE_URL}${href(lang, `/evento/${event.slug}`)}`;
  const places = await getPlaces(lang).catch(() => []);
  const at = hasLocation ? { lat: event.latitude!, lng: event.longitude! } : null;
  // Dónde dormir: las búsquedas de eventos (Villa Navideña, Festival del Globo) traen gente que va a
  // viajar. Nunca en eventos de vino o cerveza (Booking no se anuncia junto a alcohol).
  const stays = isAlcoholRelated(event.title, event.category, event.shortDescription)
    ? []
    : staysNear(places, at);
  // Solo en eventos con programa. Se quitan las sedes: ya salen en los horarios.
  const venues = program ? program.days.flatMap((d) => d.items.map((it) => venueName(it.venue, 'es'))) : [];
  // Se escogen con los textos en español (el filtro de alcohol y las subcategorías son los del panel) y se
  // muestran en el idioma de la página: así salen los mismos en los dos idiomas.
  const source = program && at ? await getPlaces('es').catch(() => []) : [];
  const pick = (categories: PlaceCategory[], exclude: string[] = []) =>
    at ? placesNear(source, categories, at, exclude).flatMap((x) => places.find((pl) => pl.id === x.id) ?? []) : [];
  const eat = pick(['gastronomia']);
  const see = pick(['turistico', 'experiencias', 'compras'], venues);
  const jumps = program
    ? [
        { id: 'programa', label: en ? 'Hours and program' : 'Horarios y programa', show: true },
        { id: 'dormir', label: en ? 'Where to stay' : 'Dónde dormir', show: stays.length > 0 },
        { id: 'comer', label: en ? 'Where to eat' : 'Dónde comer', show: eat.length > 0 },
        { id: 'que-hacer', label: en ? 'What else to do' : 'Qué más hacer', show: see.length > 0 },
        { id: 'videos', label: en ? 'Photos and video' : 'Fotos y video', show: !!program.videos },
      ].filter((j) => j.show)
    : [];
  // Precio solo de la base, lo mismo que dice la ficha: gratis → 0 (como lo pide Google) y "Desde
  // $350" → 350. Sin precio ni boletos, no hay offers. No hay organizer.url, performer ni validFrom
  // porque la base no los tiene: Search Console los marca como recomendados, pero no se inventan.
  const price = event.isFree ? 0 : priceFrom(event.ticketPrice);
  const offers =
    price != null || event.ticketUrl
      ? {
          '@type': 'Offer',
          url: event.ticketUrl ?? pageUrl,
          ...(price != null && { price, priceCurrency: 'MXN' }),
          availability: 'https://schema.org/InStock',
        }
      : undefined;

  const jsonLd = {
    '@context': 'https://schema.org',
    '@type': 'Event',
    name: event.title,
    description: event.fullDescription || event.shortDescription,
    startDate: event.startDate,
    endDate: event.endDate,
    eventStatus: 'https://schema.org/EventScheduled',
    eventAttendanceMode: 'https://schema.org/OfflineEventAttendanceMode',
    url: pageUrl,
    inLanguage: lang === 'en' ? 'en' : 'es-MX',
    image: event.imageUrls.length ? event.imageUrls : undefined,
    isAccessibleForFree: event.isFree,
    location: {
      '@type': 'Place',
      name: event.locationName ?? 'Tequisquiapan',
      address: {
        '@type': 'PostalAddress',
        streetAddress: event.address ?? undefined,
        addressLocality: 'Tequisquiapan',
        addressRegion: 'Querétaro',
        addressCountry: 'MX',
      },
      geo: hasLocation ? { '@type': 'GeoCoordinates', latitude: event.latitude, longitude: event.longitude } : undefined,
    },
    organizer: event.organizerName ? { '@type': 'Organization', name: event.organizerName } : undefined,
    offers,
    // Cada actividad del programa que todavía no pasa, como evento propio (lo mismo que se ve en la ficha).
    // Sin superEvent: ya van dentro del evento, y Google valida ese Event anidado como uno más (solo con
    // nombre y url dio 73 errores de "falta location/startDate" en dic 2026). Sin endDate ni performer:
    // el programa solo trae la hora de inicio y no se inventan.
    subEvent: program
      ? program.days
          .filter((d) => d.date >= today)
          .flatMap((d) =>
            d.items.map((it) => ({
              '@type': 'Event',
              name: it.title[lang],
              description: en
                ? `${it.title.en}, at ${venueName(it.venue, lang)}. Free activity in the ${event.title} program, in Tequisquiapan, Querétaro, Mexico.`
                : `${it.title.es}, en ${venueName(it.venue, lang)}. Actividad gratuita del programa de ${event.title}, en Tequisquiapan, Querétaro.`,
              startDate: itemStartISO(d.date, it.time),
              eventStatus: 'https://schema.org/EventScheduled',
              eventAttendanceMode: 'https://schema.org/OfflineEventAttendanceMode',
              isAccessibleForFree: true,
              image: event.imageUrls.length ? event.imageUrls[0] : undefined,
              location: {
                '@type': 'Place',
                name: venueName(it.venue, lang),
                address: { '@type': 'PostalAddress', addressLocality: 'Tequisquiapan', addressRegion: 'Querétaro', addressCountry: 'MX' },
              },
              organizer: event.organizerName ? { '@type': 'Organization', name: event.organizerName } : undefined,
              offers: { '@type': 'Offer', url: pageUrl, price: 0, priceCurrency: 'MXN', availability: 'https://schema.org/InStock' },
            })),
          )
      : undefined,
  };

  const videosLd = program?.videos?.map((v) => ({
    '@context': 'https://schema.org',
    '@type': 'VideoObject',
    name: `${v.title[lang]}, ${event.title}`,
    description: `${v.title[lang]}. ${event.shortDescription ?? event.title}. Tequisquiapan, Querétaro.`,
    thumbnailUrl: v.poster,
    uploadDate: v.date,
    embedUrl: `https://www.facebook.com/plugins/video.php?href=${encodeURIComponent(v.url)}`,
    publisher: { '@type': 'Organization', name: 'Municipio de Tequisquiapan' },
  }));

  const stayBlock = (
    <StayNearby
      stays={stays}
      src={`evento:${event.slug}`}
      lang={lang}
      lead={en ? 'Places to stay close to the event, with confirmed details.' : 'Alojamientos cerca del evento, con datos confirmados.'}
    />
  );

  return (
    <article>
      <JsonLd data={jsonLd} />
      {videosLd?.map((d) => <JsonLd key={d.thumbnailUrl} data={d} />)}
      <header className="frame pb-12 pt-40 sm:pt-48">
        <nav className="meta text-muted" aria-label={t.breadcrumb}>
          <Link href={href(lang, '/eventos')} className="hover:text-ink">{en ? 'Events' : 'Eventos'}</Link> · {event.category}
        </nav>
        <h1 data-split="lines" className="display mt-6 max-w-[13ch]">{event.title}</h1>
        <p className="mt-6 text-lead">
          {status === 'happening' && <span className="font-medium text-ok">{t.happeningNow}: </span>}
          {formatDateRange(event.startDate, event.endDate, lang)}
          {event.locationName && <>, {event.locationName}</>}
        </p>
        {status === 'past' && (
          <p className="mt-3 max-w-[60ch] text-muted">
            {en
              ? `This event already happened${event.isRecurring ? '. It takes place every year; we’ll post the next date as soon as it’s announced.' : '.'}`
              : `Este evento ya pasó${event.isRecurring ? '. Se celebra cada año; publicaremos la próxima fecha en cuanto se anuncie.' : '.'}`}
          </p>
        )}
        {status !== 'past' && (
          <div className="mt-6 flex flex-wrap gap-3">
            <SaveButton id={eventKey(event.id)} name={event.title} lang={lang} variant="full" />
            <AddToCalendar event={event} url={pageUrl} lang={lang} />
            <ShareButtons url={pageUrl} title={event.title} lang={lang} />
          </div>
        )}
        {jumps.length > 0 && (
          <nav className="mt-8 flex flex-wrap gap-x-6 gap-y-3" aria-label={en ? 'On this page' : 'En esta página'}>
            {jumps.map((j) => (
              <a key={j.id} href={`#${j.id}`} data-umami-event="evento-salto" data-umami-event-a={j.id} className="font-medium underline decoration-1 underline-offset-4 hover:decoration-2">
                {j.label}
              </a>
            ))}
          </nav>
        )}
      </header>

      <Gallery photos={event.imageUrls.length ? event.imageUrls : event.thumbnailUrl ? [event.thumbnailUrl] : []} name={event.title} label={event.category} />

      <div className="frame mt-20 grid grid-cols-1 gap-16 lg:grid-cols-[minmax(0,1fr)_380px] lg:gap-24">
        <div>
          {event.shortDescription && <p className="max-w-[26ch] font-display text-title leading-[1.15] tracking-[-0.01em]">{event.shortDescription}</p>}
          {event.fullDescription && <p className="mt-6 max-w-[62ch]">{event.fullDescription}</p>}

          {next && (
            <section className="mt-16">
              <h2 className="font-display text-title leading-none tracking-[-0.01em]">{next.heading[lang]}</h2>
              <ul className="mt-6 max-w-[62ch] space-y-4">
                {next.facts.map((f) => <li key={f.es}>{f[lang]}</li>)}
              </ul>
              <p className="meta mt-6 max-w-[60ch] text-muted">
                {en ? 'Sources:' : 'Fuentes:'}{' '}
                {next.sources.map((x, n) => (
                  <span key={x.url}>
                    {n > 0 && ', '}
                    <a href={x.url} target="_blank" rel="noopener" className="underline underline-offset-4 hover:text-ink">{x.label}</a>
                  </span>
                ))}
                .
              </p>
            </section>
          )}

          {program && <EventProgram program={program} lang={lang} today={today} />}

          {program && stayBlock}
          {program && <DayPlan eat={eat} see={see} lang={lang} />}

          {program?.videos && (
            <section id="videos" className="mt-16 scroll-mt-28">
              <h2 className="font-display text-title leading-none tracking-[-0.01em]">{en ? 'Photos and video' : 'En fotos y video'}</h2>
              <div className="mt-8 max-w-[640px]">
                <EventVideos videos={program.videos} lang={lang} />
              </div>
              {event.imageUrls.length > 4 && (
                <div className="mt-8 grid max-w-[640px] grid-cols-2 gap-2">
                  {event.imageUrls.slice(4, 8).map((src) => (
                    <div key={src} data-reveal="image" className="aspect-[4/3] overflow-hidden">
                      {/* eslint-disable-next-line @next/next/no-img-element */}
                      <img {...photoAttrs(src, '(min-width: 1024px) 30vw, 50vw')} alt={event.title} loading="lazy" className="size-full object-cover" />
                    </div>
                  ))}
                </div>
              )}
              <p className="meta mt-4 max-w-[60ch] text-muted">
                {en ? 'Photos and videos: Municipality of Tequisquiapan. Videos load from Facebook when you press play.' : 'Fotos y videos: Municipio de Tequisquiapan. Los videos se cargan desde Facebook al darles play.'}
              </p>
            </section>
          )}

          {hasLocation && (
            <section className="mt-12">
              <h2 className="font-display text-lead leading-none tracking-[-0.01em]">{en ? 'Where' : 'Dónde'}</h2>
              <div className="mt-4">
                <PlacesMap
                  className="h-80"
                  zoom={16}
                  lang={lang}
                  points={[{ id: event.id, name: event.locationName ?? event.title, href: href(lang, `/evento/${event.slug}`), subtitle: event.address ?? '', lat: event.latitude!, lng: event.longitude!, color: '#38492a', image: event.thumbnailUrl }]}
                />
              </div>
            </section>
          )}

          {!program && stayBlock}
        </div>

        <aside className="lg:sticky lg:top-28 lg:self-start">
          <ul className="space-y-4 bg-surface p-6">
            <li className="flex gap-3"><CalendarDays className="mt-0.5 size-4 shrink-0" aria-hidden /> {formatDateRange(event.startDate, event.endDate, lang)}</li>
            {event.locationName && <li className="flex gap-3"><MapPin className="mt-0.5 size-4 shrink-0" aria-hidden /> {event.locationName}</li>}
            <li className="flex gap-3">
              <Ticket className="mt-0.5 size-4 shrink-0" aria-hidden />
              <span>
                {event.isFree ? (en ? 'Free entry' : 'Entrada libre') : event.ticketPrice ?? (en ? 'Paid entry' : 'Con costo')}
                {event.requiresReservation && (en ? ' · reservation required' : ' · requiere reservación')}
              </span>
            </li>
            {event.isRecurring && <li className="flex gap-3"><Repeat className="mt-0.5 size-4 shrink-0" aria-hidden /> {en ? 'Takes place every year' : 'Se celebra cada año'}</li>}
            {event.organizerName && <li className="flex gap-3"><User className="mt-0.5 size-4 shrink-0" aria-hidden /> {event.organizerName}</li>}
            {hasLocation && (
              <li>
                <a href={mapsDirectionsUrl(event.latitude!, event.longitude!)} target="_blank" rel="noopener" className="btn mt-2 w-full justify-center">
                  <Navigation className="size-4" aria-hidden /> {t.directions}
                </a>
              </li>
            )}
            {event.ticketUrl && (
              <li>
                <a href={event.ticketUrl} target="_blank" rel="noopener" className="btn-outline w-full justify-center">{en ? 'Tickets' : 'Boletos'}</a>
              </li>
            )}
          </ul>
        </aside>
      </div>
    </article>
  );
}

/** Primera cifra de un precio escrito a mano ("Desde $350", "$1,200 por persona") o null. */
function priceFrom(text: string | null): number | null {
  const m = text?.match(/\d[\d,]*(?:\.\d+)?/);
  return m ? Number(m[0].replace(/,/g, '')) : null;
}
