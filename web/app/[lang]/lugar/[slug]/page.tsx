import type { Metadata } from 'next';
import Link from 'next/link';
import { notFound } from 'next/navigation';
import { BadgeCheck, Globe, Info, Mail, MapPin, MessageCircle, Navigation, Phone } from 'lucide-react';
import { SITE_URL, categoryInfo, foldText, fullAddress, getPlace, getPlaces, isIndexable, localityOf, placeKey, priceInfo, type Place } from '@/lib/data';
import { PLATFORM_LABELS, bookingCtas, goHref, relFor, type Cta } from '@/lib/go';
import { dict } from '@/lib/dict';
import { LANGS, alternates, href, langOf, type Lang } from '@/lib/i18n';
import { activeTypePages, isNeedPage, placesOfType, typePageByKey } from '@/lib/tipos';
import { openingHoursSpec, scheduleEntries } from '@/lib/schedule';
import { JsonLd, Photo, PlaceCard } from '@/components/Cards';
import { SectionTitle } from '@/components/Section';
import OpenNow from '@/components/OpenNow';
import { FacebookIcon, InstagramIcon, instagramHandle } from '@/components/SocialIcons';
import SaveButton from '@/components/SaveButton';
import ShareButtons from '@/components/ShareButtons';
import PlacesMap from '@/components/PlacesMap';
import { BeaconLink, TrackView } from '@/components/Track';
import { OutLinks, AFFILIATE_NOTE } from '@/components/OutLinks';
import { StayNearby, isAlcoholRelated, staysNear } from '@/components/StayNearby';
import { toursFor } from '@/lib/placeTours';
import StayDates from '@/components/StayDates';

export const revalidate = 300;

export async function generateStaticParams() {
  const places = await getPlaces();
  return LANGS.flatMap((lang) => places.map((p) => ({ lang, slug: p.slug })));
}

export async function generateMetadata({ params }: PageProps<'/[lang]/lugar/[slug]'>): Promise<Metadata> {
  const p = await params;
  const lang = langOf(p);
  const place = await getPlace(p.slug, lang);
  if (!place) return {};
  const description = metaDescription(place, lang);
  return {
    title: metaTitle(place, lang),
    description,
    alternates: alternates(lang, `/lugar/${place.slug}`),
    // Ficha delgada (lib/data.ts): visible en el sitio, pero no en Google. `follow` para que siga los links.
    robots: isIndexable(place) ? undefined : { index: false, follow: true },
    openGraph: { title: place.name, description, images: place.thumbnailUrl ? [place.thumbnailUrl] : undefined, type: 'website' },
  };
}

// Galería de la ficha. Las fotos de los negocios vienen en cualquier proporción (horizontales,
// cuadradas, verticales), así que el bloque tiene alto fijo y cada foto se recorta a su celda: si
// cada una toma su alto natural, la columna derecha no cuadra con la principal. En pantalla ancha:
// la principal a la izquierda y hasta tres a la derecha (una arriba y dos abajo). En celular: la
// principal y las demás como miniaturas cuadradas debajo.
const SIDE_COLS = ['', 'grid-cols-1', 'grid-cols-2', 'grid-cols-3'];
// Lugar de cada foto de la derecha según cuántas hay (1, 2 o 3) en la rejilla de 2 × 2.
const SIDE_CELLS = [[], ['sm:col-span-2 sm:row-span-2'], ['sm:col-span-2', 'sm:col-span-2'], ['sm:col-span-2', '', '']];

function Gallery({ photos, name, label }: { photos: string[]; name: string; label: string }) {
  const [main = null, ...rest] = photos;
  const side = rest.slice(0, 3);
  if (side.length === 0) {
    return (
      <div className="frame">
        <div data-reveal="image" data-lcp className="overflow-hidden">
          <Photo priority src={main} alt={name} label={label} sizes="100vw" className="aspect-[16/9] w-full" />
        </div>
      </div>
    );
  }
  return (
    <div className="frame grid grid-cols-1 gap-2 sm:aspect-[16/7] sm:grid-cols-[2fr_1fr]">
      <div data-reveal="image" data-lcp className="min-h-0 overflow-hidden">
        <Photo priority src={main} alt={name} label={label} sizes="(min-width: 640px) 66vw, 100vw" className="aspect-[4/3] w-full sm:aspect-auto sm:h-full" />
      </div>
      <div className={`grid min-h-0 gap-2 ${SIDE_COLS[side.length]} sm:grid-cols-2 sm:grid-rows-2`}>
        {side.map((src, i) => (
          <div key={src} data-reveal="image" className={`aspect-square min-h-0 overflow-hidden sm:aspect-auto ${SIDE_CELLS[side.length][i]}`}>
            <Photo src={src} alt={name} sizes="(min-width: 640px) 33vw, 33vw" className="size-full" />
          </div>
        ))}
      </div>
    </div>
  );
}

// El título dice el municipio real: cuatro viñedos de la ruta están en Ezequiel Montes y Colón, y
// antes todos salían como "Viñedo en Tequisquiapan". Si el nombre ya trae el tipo ("Balneario La Vega",
// "Cabañas Gil", "Viñedos Azteca") no se repite: "Balneario La Vega en Tequisquiapan". Y si además
// trae el pueblo ("Hotel Río Tequisquiapan"), el nombre solo ya lo dice todo.
function metaTitle(place: Place, lang: Lang): string {
  const town = localityOf(place.address);
  const inTown = `${lang === 'en' ? 'in' : 'en'} ${town}`;
  const name = ` ${foldText(place.name)} `;
  const type = foldText(place.subcategory);
  const named = [type, `${type}s`, `${type}es`].some((t) => name.includes(` ${t} `));
  if (!named) return `${place.name} · ${place.subcategory} ${inTown}`;
  return name.includes(` ${foldText(town)} `) ? place.name : `${place.name} ${inTown}`;
}

// Lo que sale en Google bajo el título. Search Console (nov 2026) mostraba fichas en la posición 5–8
// sin un solo clic con "Corazón del pueblo mágico. Plaza en Tequisquiapan, Querétaro.": no decía qué
// trae la ficha. Ahora lo dice, pero solo lo que de verdad muestra: precios (si la descripción los da),
// teléfono, horario, fotos del propio negocio (no la genérica de Commons), mapa y cómo llegar.
function metaDescription(place: Place, lang: Lang): string {
  const en = lang === 'en';
  const has = [
    /\$\s?\d/.test(place.fullDescription) && (en ? 'prices' : 'precios'),
    place.phoneNumber && (en ? 'phone' : 'teléfono'),
    place.scheduleText && Object.keys(place.scheduleText).length > 0 && (en ? 'opening hours' : 'horario'),
    place.imageUrls.some((u) => !u.includes('wikimedia.org') && !u.includes('/uploads/commons/')) && (en ? 'photos' : 'fotos'),
  ].filter(Boolean) as string[];
  const list = [...has, en ? 'map and directions' : 'mapa y cómo llegar'].join(', ');
  const lead = place.shortDescription ? `${place.shortDescription}. ` : '';
  const town = localityOf(place.address);
  const where = town === 'Tequisquiapan'
    ? (en ? 'in Tequisquiapan, Querétaro, Mexico' : 'en Tequisquiapan, Querétaro')
    : (en ? `in ${town}, Querétaro, Mexico, near Tequisquiapan` : `en ${town}, Querétaro, cerca de Tequisquiapan`);
  return `${lead}${place.subcategory} ${where}: ${list}.`;
}

function schemaType(place: Place): string {
  const sub = place.subcategoryKey.toLowerCase();
  switch (place.category) {
    case 'gastronomia':
      if (sub.includes('caf')) return 'CafeOrCoffeeShop';
      if (sub.includes('bar')) return 'BarOrPub';
      return 'Restaurant';
    case 'hospedaje':
      return sub.includes('hotel') ? 'Hotel' : 'LodgingBusiness';
    case 'compras':
      return 'Store';
    case 'experiencias':
      if (sub.includes('viñedo')) return 'Winery';
      if (sub.includes('spa')) return 'DaySpa';
      return 'TouristAttraction';
    default:
      return 'TouristAttraction';
  }
}

/** Botón de reserva: enlace a /go/ (o tel: con aviso). Nunca rel="noreferrer": ver lib/go.ts. */
function CtaLink({ cta, placeId, lang, className, children }: { cta: Cta; placeId: string; lang: Lang; className?: string; children?: React.ReactNode }) {
  if (cta.beacon) {
    return <BeaconLink href={cta.href} placeId={placeId} channel={cta.channel} src="ficha" lang={lang} className={className}>{children ?? cta.label}</BeaconLink>;
  }
  // data-stay: StayDates le agrega las fechas del viaje (solo a los enlaces de /go/).
  return <a href={cta.href} target="_blank" rel={relFor(cta)} data-stay={cta.href.includes('/go/') ? '' : undefined} className={className}>{children ?? cta.label}</a>;
}

function distanceKm(a: Place, b: Place): number {
  const rad = (d: number) => (d * Math.PI) / 180;
  const dLat = rad(b.latitude - a.latitude);
  const dLng = rad(b.longitude - a.longitude);
  const h = Math.sin(dLat / 2) ** 2 + Math.cos(rad(a.latitude)) * Math.cos(rad(b.latitude)) * Math.sin(dLng / 2) ** 2;
  return 6371 * 2 * Math.asin(Math.sqrt(h));
}

export default async function LugarPage({ params }: PageProps<'/[lang]/lugar/[slug]'>) {
  const { slug, lang: rawLang } = await params;
  const lang = langOf({ lang: rawLang });
  const t = dict(lang);
  const en = lang === 'en';
  const places = await getPlaces(lang);
  const place = places.find((p) => p.slug === slug);
  if (!place) notFound();

  const c = categoryInfo(lang, place.category);
  // Reservar (solo hospedaje): plataforma con afiliado primero, contacto directo siempre a la vista.
  // Plan: docs/negocio/plan-monetizacion-hoteles.md.
  const booking = place.category === 'hospedaje' ? bookingCtas(place, 'ficha', lang) : null;
  const hasAffiliate = !!booking && [booking.primary, ...booking.others].some((x) => x?.affiliate);
  const go = (channel: string) => goHref(place.id, channel, 'ficha', lang);
  // Tours en línea que visitan este lugar (lib/placeTours.ts) y, en fichas que no son de hospedaje ni
  // de alcohol, dónde dormir cerca (Booking no se anuncia junto a vino, cerveza o bares).
  const tours = toursFor(place.name, lang);
  const stays =
    place.category === 'hospedaje' || isAlcoholRelated(place.name, place.subcategoryKey, place.subcategory, place.shortDescription, ...place.tags)
      ? []
      : staysNear(places, { lat: place.latitude, lng: place.longitude }, place.id, 3);
  const price = priceInfo(lang, place.priceRange);
  const schedule = scheduleEntries(place.scheduleText, lang);
  const photos = place.imageUrls.length ? place.imageUrls : place.thumbnailUrl ? [place.thumbnailUrl] : [];
  // Páginas por tipo y por necesidad (lib/tipos.ts) en las que sale este lugar: "Cabañas", "Hoteles con
  // alberca"… La ficha las enlaza para que quien llegó por un hotel vea los demás, y para que Google
  // llegue a esas páginas desde cada ficha y no solo desde la categoría. Primero el tipo de lugar.
  const mainType = typePageByKey(place.category, places).get(place.subcategoryKey);
  const related = activeTypePages(places)
    .filter((tp) => placesOfType(tp, [place]).length > 0)
    .sort((a, b) => Number(isNeedPage(a)) - Number(isNeedPage(b)))
    .map((tp) => ({
      slug: tp.slug,
      path: href(lang, `/lugares/${c.slug}/${tp.slug}`),
      text: isNeedPage(tp) ? tp.title[lang] : en ? `${tp.label.en} in Tequisquiapan` : `${tp.label.es} en Tequisquiapan`,
    }));
  const nearby = places
    .filter((p) => p.id !== place.id)
    .map((p) => ({ p, d: distanceKm(place, p) }))
    .sort((a, b) => a.d - b.d)
    .slice(0, 3)
    .map(({ p }) => p);

  // A Google solo se le pasan teléfono y horario cuando están confirmados (content_verified):
  // lo que Google muestra en sus resultados se replica mucho más que la página misma.
  const hours = place.contentVerified ? openingHoursSpec(place.schedule) : null;
  const jsonLd = {
    '@context': 'https://schema.org',
    '@type': schemaType(place),
    name: place.name,
    description: place.fullDescription || place.shortDescription,
    url: `${SITE_URL}${href(lang, `/lugar/${place.slug}`)}`,
    inLanguage: lang === 'en' ? 'en' : 'es-MX',
    image: photos.length ? photos : undefined,
    address: {
      '@type': 'PostalAddress',
      streetAddress: place.address || undefined,
      addressLocality: localityOf(place.address),
      addressRegion: 'Querétaro',
      addressCountry: 'MX',
    },
    geo: { '@type': 'GeoCoordinates', latitude: place.latitude, longitude: place.longitude },
    telephone: place.contentVerified && place.phoneNumber ? place.phoneNumber : undefined,
    // Web y cuentas oficiales: Google las usa para unir la ficha con el perfil del negocio.
    sameAs: [place.website, place.instagramUrl, place.facebookUrl].some(Boolean) ? [place.website, place.instagramUrl, place.facebookUrl].filter(Boolean) : undefined,
    priceRange: place.priceRange !== 'free' ? price?.symbol : undefined,
    isAccessibleForFree: place.priceRange === 'free' ? true : undefined,
    openingHours: hours ?? undefined,
    hasMap: `https://www.google.com/maps/search/?api=1&query=${place.latitude},${place.longitude}`,
    // Solo cuando el lugar está marcado pet friendly (se marca con fuente: la web del negocio).
    petsAllowed: place.featureKeys.includes('Pet Friendly') ? true : undefined,
    amenityFeature: place.amenities.length
      ? place.amenities.map((a) => ({ '@type': 'LocationFeatureSpecification', name: a, value: true }))
      : undefined,
  };

  return (
    <article>
      <JsonLd data={jsonLd} />
      <TrackView placeId={place.id} lang={lang} />
      <JsonLd
        data={{
          '@context': 'https://schema.org',
          '@type': 'BreadcrumbList',
          itemListElement: [
            { '@type': 'ListItem', position: 1, name: en ? 'Places' : 'Lugares', item: `${SITE_URL}${href(lang, '/lugares')}` },
            { '@type': 'ListItem', position: 2, name: c.label, item: `${SITE_URL}${href(lang, `/lugares/${c.slug}`)}` },
            ...(mainType ? [{ '@type': 'ListItem', position: 3, name: mainType.label[lang], item: `${SITE_URL}${href(lang, `/lugares/${c.slug}/${mainType.slug}`)}` }] : []),
            { '@type': 'ListItem', position: mainType ? 4 : 3, name: place.name },
          ],
        }}
      />

      <header className="frame pb-12 pt-40 sm:pt-48">
        <nav className="meta text-muted" aria-label={t.breadcrumb}>
          <Link href={href(lang, '/lugares')} className="hover:text-ink">{en ? 'Places' : 'Lugares'}</Link> ·{' '}
          <Link href={href(lang, `/lugares/${c.slug}`)} className="hover:text-ink">{c.label}</Link>
          {mainType && (
            <>
              {' '}·{' '}
              <Link href={href(lang, `/lugares/${c.slug}/${mainType.slug}`)} className="hover:text-ink">{mainType.label[lang]}</Link>
            </>
          )}
        </nav>
        <h1 data-split="lines" className="display mt-6 max-w-[13ch]">{place.name}</h1>
        <div className="mt-6 flex flex-wrap items-center gap-x-3 gap-y-2 text-lead text-muted">
          <span>{place.subcategory}</span>
          {price && <span>· {price.symbol}{price.symbol !== price.label && ` · ${price.label}`}</span>}
          {place.isVerified && (
            <span className="inline-flex items-center gap-1 font-medium text-ink">
              <BadgeCheck className="size-4" aria-hidden /> {en ? 'Verified' : 'Verificado'}
            </span>
          )}
          <OpenNow schedule={place.schedule} lang={lang} />
        </div>
        <div className="mt-6 flex flex-wrap gap-3">
          <SaveButton id={placeKey(place.id)} name={place.name} lang={lang} variant="full" />
          <ShareButtons url={`${SITE_URL}${href(lang, `/lugar/${place.slug}`)}`} title={place.name} lang={lang} />
        </div>
      </header>

      <Gallery photos={photos} name={place.name} label={place.subcategory} />

      <div className="frame mt-20 grid grid-cols-1 gap-16 lg:grid-cols-[minmax(0,1fr)_380px] lg:gap-24">
        <div>
          {place.shortDescription && <p data-split="lines" className="max-w-[26ch] font-display text-title leading-[1.15] tracking-[-0.01em]">{place.shortDescription}</p>}
          {place.fullDescription && <p data-reveal="up" className="mt-6 max-w-[62ch]">{place.fullDescription}</p>}

          {place.amenities.length > 0 && (
            <section className="mt-12">
              <h2 className="font-display text-lead leading-none tracking-[-0.01em]">{en ? 'Amenities' : 'Servicios'}</h2>
              <ul className="mt-4 flex flex-wrap gap-2">
                {place.amenities.map((a) => (
                  <li key={a} className="rounded-full bg-surface px-4 py-1.5">{a}</li>
                ))}
              </ul>
            </section>
          )}

          {schedule.length > 0 && (
            <section className="mt-12">
              <h2 className="font-display text-lead leading-none tracking-[-0.01em]">{en ? 'Hours' : 'Horarios'}</h2>
              <dl className="mt-4 space-y-1">
                {schedule.map((s) => (
                  <div key={s.day} className="flex max-w-md justify-between gap-4 py-2">
                    <dt className="font-medium">{s.day}</dt>
                    <dd className="text-right text-muted">{s.hours}</dd>
                  </div>
                ))}
              </dl>
            </section>
          )}

          {related.length > 0 && (
            <section className="mt-12">
              <h2 className="font-display text-lead leading-none tracking-[-0.01em]">{en ? 'More like this' : 'Más lugares así'}</h2>
              <ul className="mt-4 flex flex-wrap gap-x-6 gap-y-2">
                {related.map((r) => (
                  <li key={r.slug}>
                    <Link href={r.path} className="underline decoration-1 underline-offset-4 hover:decoration-2">{r.text}</Link>
                  </li>
                ))}
              </ul>
            </section>
          )}

          {tours.length > 0 && (
            <section className="mt-12">
              <h2 className="font-display text-lead leading-none tracking-[-0.01em]">{en ? 'Visit it on a tour' : 'Visítalo con un tour'}</h2>
              <p className="mt-3 max-w-[60ch] text-muted">
                {en ? 'Tours you can book online that stop here, according to their itinerary.' : 'Tours que se reservan en línea y pasan por aquí, según su itinerario.'}
              </p>
              <OutLinks links={tours} src="ficha-tour" lang={lang} className="mt-5" />
              <p className="meta mt-4 text-muted">{AFFILIATE_NOTE[lang]}</p>
            </section>
          )}

          <section className="mt-12">
            <h2 className="font-display text-lead leading-none tracking-[-0.01em]">{en ? 'Location' : 'Ubicación'}</h2>
            <div className="mt-4">
              <PlacesMap
                className="h-80"
                zoom={16}
                lang={lang}
                points={[{ id: place.id, name: place.name, href: href(lang, `/lugar/${place.slug}`), subtitle: place.address, lat: place.latitude, lng: place.longitude, color: '#38492a', image: place.thumbnailUrl }]}
              />
            </div>
          </section>

          <StayNearby stays={stays} src="ficha-cerca" lang={lang} />
        </div>

        <aside className="space-y-5 lg:sticky lg:top-28 lg:self-start">
          {booking?.primary && (
            <div id="reservar" data-reveal="up" className="space-y-4 bg-surface p-6">
              <h2 className="font-display text-lead leading-none tracking-[-0.01em]">{en ? 'Book your stay' : 'Reserva tu estancia'}</h2>
              <StayDates lang={lang}>
              <CtaLink cta={booking.primary} placeId={place.id} lang={lang} className="btn w-full justify-center" />
              {booking.others.length > 0 && (
                <p className="text-muted">
                  {en ? 'Also on ' : 'También en '}
                  {booking.others.map((o, i) => (
                    <span key={o.channel}>
                      {i > 0 && ' · '}
                      <CtaLink cta={o} placeId={place.id} lang={lang} className="underline decoration-1 underline-offset-4 hover:decoration-2">{PLATFORM_LABELS[o.channel] ?? o.channel}</CtaLink>
                    </span>
                  ))}
                </p>
              )}
              </StayDates>
              {booking.primary.external && booking.direct.length > 0 && (
                <p className="text-muted">
                  {en ? 'Or ask the hotel directly: it may have a better rate.' : 'O pregúntale directo al hotel: puede tener mejor precio.'}
                </p>
              )}
              {hasAffiliate && (
                <p className="meta text-muted">
                  {en
                    ? 'Some links are affiliate links: if you book, we may earn a commission at no extra cost to you.'
                    : 'Algunos enlaces son de afiliado: si reservas, podemos recibir una comisión sin costo extra para ti.'}
                </p>
              )}
            </div>
          )}
          <div data-reveal="up" className="space-y-4 bg-surface p-6">
            {place.address && (
              <p className="flex gap-3"><MapPin className="mt-0.5 size-4 shrink-0" aria-hidden /> {fullAddress(place.address)}</p>
            )}
            {place.phoneNumber && (
              <BeaconLink href={`tel:${place.phoneNumber.replace(/[^\d+]/g, '')}`} placeId={place.id} channel="phone" src="ficha" lang={lang} className="flex gap-3 hover:underline">
                <Phone className="mt-0.5 size-4 shrink-0" aria-hidden /> {place.phoneNumber}
              </BeaconLink>
            )}
            {/* Todo lo que sale del sitio pasa por /go/ (registra el clic). Sin rel="noreferrer": lib/go.ts. */}
            {place.whatsappNumber && (
              <a href={go('whatsapp')} target="_blank" rel="nofollow noopener" className="flex gap-3 hover:underline">
                <MessageCircle className="mt-0.5 size-4 shrink-0" aria-hidden /> WhatsApp
              </a>
            )}
            {place.website && (
              <a href={go('website')} target="_blank" rel="nofollow noopener" className="flex gap-3 break-all hover:underline">
                <Globe className="mt-0.5 size-4 shrink-0" aria-hidden /> {place.website.replace(/^https?:\/\/(www\.)?/, '').replace(/\/$/, '')}
              </a>
            )}
            {place.instagramUrl && (
              <a href={go('instagram')} target="_blank" rel="nofollow noopener" className="flex gap-3 break-all hover:underline">
                <InstagramIcon className="mt-0.5 size-4 shrink-0" /> {instagramHandle(place.instagramUrl)}
              </a>
            )}
            {place.facebookUrl && (
              <a href={go('facebook')} target="_blank" rel="nofollow noopener" className="flex gap-3 hover:underline">
                <FacebookIcon className="mt-0.5 size-4 shrink-0" /> Facebook
              </a>
            )}
            {place.email && (
              <BeaconLink href={`mailto:${place.email}`} placeId={place.id} channel="email" src="ficha" lang={lang} className="flex gap-3 break-all hover:underline">
                <Mail className="mt-0.5 size-4 shrink-0" aria-hidden /> {place.email}
              </BeaconLink>
            )}
            <a href={go('maps')} target="_blank" rel="nofollow noopener" className="btn mt-2 w-full justify-center">
              <Navigation className="size-4" aria-hidden /> {t.directions}
            </a>
          </div>

          {!place.contentVerified && (
            <p className="flex gap-3 bg-ochre/40 p-5">
              <Info className="size-4 shrink-0" aria-hidden />
              {en
                ? 'We haven’t confirmed this place’s phone number and hours with the business yet. Call before you go.'
                : 'Todavía no confirmamos el teléfono y el horario de este lugar con el negocio. Llama antes de ir.'}
            </p>
          )}

          {place.tags.length > 0 && (
            <ul className="meta flex flex-wrap gap-x-3 gap-y-1 text-muted">
              {place.tags.map((t) => (
                <li key={t}>#{t}</li>
              ))}
            </ul>
          )}

          {place.updatedAt && (
            <p className="meta text-muted">
              {en ? 'Listing updated in ' : 'Ficha actualizada en '}
              {new Intl.DateTimeFormat(en ? 'en-US' : 'es-MX', { month: 'long', year: 'numeric', timeZone: 'America/Mexico_City' }).format(new Date(place.updatedAt))}
              {' · '}
              <Link href={href(lang, '/quienes-somos#' + (en ? 'how' : 'como'))} className="underline decoration-1 underline-offset-4 hover:text-ink">
                {en ? 'How we check places' : 'Cómo confirmamos los datos'}
              </Link>
            </p>
          )}

          {/* Para que los negocios lleguen solos (plan de monetización). */}
          <p className="meta text-muted">
            {en ? 'Is this your business? ' : '¿Es tu negocio? '}
            <BeaconLink
              href={`mailto:hola@tequismagico.com?subject=${encodeURIComponent(`${place.name} (${place.refCode ?? place.slug})`)}`}
              placeId={place.id}
              channel="owner"
              src="ficha"
              lang={lang}
              className="underline decoration-1 underline-offset-4 hover:text-ink"
            >
              {en ? 'Write to us to update it or to get more visitors.' : 'Escríbenos para actualizar sus datos o atraer más clientes.'}
            </BeaconLink>{' '}
            <Link href={href(lang, '/para-negocios')} className="underline decoration-1 underline-offset-4 hover:text-ink">
              {en ? 'What we offer' : 'Lo que ofrecemos'}
            </Link>
          </p>
        </aside>
      </div>

      {/* En celular el botón de reservar queda siempre a mano, abajo. Sin sombra (tasteskill): fondo sólido. */}
      {booking?.primary && (
        <div className="fixed inset-x-0 bottom-0 z-40 bg-bg px-4 pb-[max(0.75rem,env(safe-area-inset-bottom))] pt-3 lg:hidden">
          <CtaLink cta={booking.primary} placeId={place.id} lang={lang} className="btn w-full justify-center" />
        </div>
      )}

      {nearby.length > 0 && (
        <section className="frame mt-40">
          <SectionTitle title={en ? 'Nearby' : 'Cerca de aquí'} />
          <div className="mt-14 grid gap-x-8 gap-y-14 sm:grid-cols-2 lg:grid-cols-3">
            {nearby.map((p) => (
              <PlaceCard key={p.id} place={p} lang={lang} />
            ))}
          </div>
        </section>
      )}
      {/* Espacio para que la barra fija de reservar no tape el final de la página en celular. */}
      {booking?.primary && <div aria-hidden className="h-24 lg:hidden" />}
    </article>
  );
}
