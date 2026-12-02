import Link from 'next/link';
import { categoryInfo, eventKey, eventStatus, formatDateRange, placeKey, priceInfo, type Place, type PlaceSummary, type TequisEvent } from '@/lib/data';
import { dict } from '@/lib/dict';
import { href, type Lang } from '@/lib/i18n';
import SaveButton from './SaveButton';
import LcpImage from './LcpImage';
import { GRID_SIZES, photoAttrs } from '@/lib/images';

/**
 * Foto del lugar/evento o, si no hay, un bloque liso con el nombre de su categoría.
 * `priority` es para la foto principal de una página (la que Google mide como LCP): se pide de inmediato
 * y con prioridad alta (ver LcpImage). Todas las demás se quedan con carga diferida.
 */
export function Photo({ src, alt, label, sizes = GRID_SIZES, className = '', priority = false }: { src: string | null; alt: string; label?: string; sizes?: string; className?: string; priority?: boolean }) {
  if (!src) {
    return (
      <div className={`flex items-end bg-stone p-4 font-display text-lead text-white ${className}`} aria-hidden>
        {label}
      </div>
    );
  }
  if (priority) return <LcpImage {...photoAttrs(src, sizes)} alt={alt} className={`object-cover ${className}`} />;
  // eslint-disable-next-line @next/next/no-img-element
  return <img {...photoAttrs(src, sizes)} alt={alt} loading="lazy" className={`object-cover ${className}`} />;
}

export function CategoryPill({ category, lang, className = '' }: { category: Place['category']; lang: Lang; className?: string }) {
  return <span className={`meta ${className}`}>{categoryInfo(lang, category).label}</span>;
}

/**
 * Tarjeta de lugar: foto con esquinas rectas, el tipo encima de la foto y el corazón. `boxed` la
 * pone sobre un paso de tono (para fondos oscuros), sin sombra ni borde.
 */
export function PlaceCard({ place, lang, variant = 'plain', reveal = true }: { place: PlaceSummary; lang: Lang; variant?: 'plain' | 'boxed'; reveal?: boolean }) {
  const price = priceInfo(lang, place.priceRange);
  const boxed = variant === 'boxed';
  return (
    <article {...(reveal ? { 'data-reveal': 'up' } : {})} className="group relative h-full">
      <Link href={href(lang, `/lugar/${place.slug}`)} data-cursor={dict(lang).cursorView} className={`flex h-full flex-col ${boxed ? 'bg-bg text-ink' : ''}`}>
        <div className="relative overflow-hidden bg-surface">
          <Photo
            src={place.thumbnailUrl}
            alt={place.name}
            label={place.subcategory}
            className="aspect-[4/3] w-full transition-transform duration-700 group-hover:scale-105"
          />
          {place.subcategory && (
            <span className="meta absolute bottom-3 left-3 rounded-full bg-bg px-3 py-1 text-ink">{place.subcategory}</span>
          )}
        </div>
        <div className={`flex flex-1 flex-col ${boxed ? 'p-5 sm:p-6' : 'pt-4'}`}>
          <h3 className="font-display text-lead leading-[1.05] tracking-[-0.01em] decoration-1 group-hover:underline">{place.name}</h3>
          {place.shortDescription && <p className="mt-2 line-clamp-2 text-muted">{place.shortDescription}</p>}
          <p className="meta mt-auto pt-3 text-muted">
            {categoryInfo(lang, place.category).label}
            {price && <> · {price.symbol}</>}
            {place.sponsored && <> · {lang === 'en' ? 'Sponsored' : 'Patrocinado'}</>}
          </p>
        </div>
      </Link>
      <SaveButton id={placeKey(place.id)} name={place.name} lang={lang} className="absolute right-3 top-3" />
    </article>
  );
}

/** Renglón de índice (guías): miniatura en arco, nombre en Gilda, tipo y precio, y el corazón. */
/** `action`: un enlace extra debajo del renglón (p. ej. "Ver precios en Booking" en las guías). Va
 *  fuera del <Link> porque un enlace no puede ir dentro de otro. */
export function PlaceRow({ place, lang, action }: { place: PlaceSummary; lang: Lang; action?: React.ReactNode }) {
  const price = priceInfo(lang, place.priceRange);
  return (
    <li className="relative">
      <Link href={href(lang, `/lugar/${place.slug}`)} data-cursor={dict(lang).cursorView} className="-mx-4 flex items-center gap-5 py-4 pl-4 pr-16 transition-colors duration-300 hover:bg-surface">
        <Photo src={place.thumbnailUrl} alt={place.name} label={place.subcategory} sizes="64px" className="h-20 w-16 shrink-0 rounded-t-full" />
        <span className="min-w-0 flex-1">
          <span className="block font-display text-lead leading-[1.05] tracking-[-0.01em]">{place.name}</span>
          <span className="meta mt-2 block text-muted">
            {place.subcategory}
            {price && ` · ${price.symbol}`}
            {place.sponsored && (lang === 'en' ? ' · Sponsored' : ' · Patrocinado')}
          </span>
        </span>
      </Link>
      <SaveButton id={placeKey(place.id)} name={place.name} lang={lang} className={`absolute right-0 ${action ? 'top-12 -translate-y-1/2' : 'top-1/2 -translate-y-1/2'}`} />
      {action && <div className="-mt-2 pb-4 pl-[84px]">{action}</div>}
    </li>
  );
}

/** Tarjeta vertical con el arco de portal y el título encima de la foto (rutas, ideas de viaje). */
export function StoryCard({ href, image, title, kicker, cursor = 'Ver' }: { href: string; image: string | null; title: string; kicker?: string; cursor?: string }) {
  return (
    <Link href={href} data-cursor={cursor} className="group relative block aspect-[3/4] w-[260px] shrink-0 overflow-hidden rounded-t-[999px] bg-stone sm:w-[300px]">
      {image && (
        // eslint-disable-next-line @next/next/no-img-element
        <img {...photoAttrs(image, '(min-width: 640px) 400px, 80vw')} alt={title} loading="lazy" className="absolute inset-0 size-full object-cover transition-transform duration-700 group-hover:scale-105" />
      )}
      {/* Velo neutro solo bajo el texto. */}
      <div className="absolute inset-x-0 bottom-0 h-1/2 bg-gradient-to-t from-black/70 to-transparent" />
      <div className="absolute inset-x-0 bottom-0 p-6 text-white">
        <p className="font-display text-lead leading-[1.05]">{title}</p>
        {kicker && <p className="meta mt-2 text-white/85">{kicker}</p>}
      </div>
    </Link>
  );
}

/** Renglón de evento: la fecha grande a la izquierda, sin líneas; el paso de tono aparece al pasar el cursor. */
export function EventCard({ event, today, lang }: { event: TequisEvent; today: string; lang: Lang }) {
  const status = eventStatus(event, today);
  const start = new Date(`${event.startDate}T00:00:00Z`);
  return (
    <Link href={href(lang, `/evento/${event.slug}`)} data-cursor={dict(lang).cursorView} data-reveal="up" className="group -mx-4 flex items-center gap-6 px-4 py-5 transition-colors duration-300 hover:bg-surface">
      <div className="w-20 shrink-0">
        <p className="font-display text-title leading-none tracking-[-0.02em]">{start.getUTCDate()}</p>
        <p className="meta mt-1 text-muted">{new Intl.DateTimeFormat(dict(lang).monthLocale, { month: 'long', timeZone: 'UTC' }).format(start)}</p>
      </div>
      <div className="min-w-0 flex-1">
        <h3 className="font-display text-lead leading-[1.05]">{event.title}</h3>
        <p className="mt-1.5 text-muted">
          <span className={status === 'happening' ? 'font-medium text-ok' : ''}>{dict(lang).eventStatus[status]}</span>
          {' · '}
          {formatDateRange(event.startDate, event.endDate, lang)}
          {event.locationName && <> · {event.locationName}</>}
        </p>
      </div>
      <div className="hidden w-44 shrink-0 overflow-hidden sm:block">
        <Photo src={event.thumbnailUrl} alt={event.title} label={event.category} className="aspect-[4/3] w-full transition-transform duration-700 group-hover:scale-105" />
      </div>
    </Link>
  );
}

/** Evento con foto grande (el primero de la agenda de la portada, "Mi viaje"). */
export function EventTile({ event, today, lang, reveal = true, large = false }: { event: TequisEvent; today: string; lang: Lang; reveal?: boolean; large?: boolean }) {
  const status = eventStatus(event, today);
  return (
    <article {...(reveal ? { 'data-reveal': 'up' } : {})} className="group relative h-full">
      <Link href={href(lang, `/evento/${event.slug}`)} data-cursor={dict(lang).cursorView} className="flex h-full flex-col">
        <div className="overflow-hidden bg-surface">
          <Photo src={event.thumbnailUrl} alt={event.title} label={event.category} className={`${large ? 'aspect-[16/11]' : 'aspect-[4/3]'} w-full transition-transform duration-700 group-hover:scale-105`} />
        </div>
        <div className="pt-5">
          <p className="text-muted">
            <span className={status === 'happening' ? 'font-medium text-ok' : ''}>{status === 'happening' ? dict(lang).happeningNow : event.category}</span>
            {' · '}
            {formatDateRange(event.startDate, event.endDate, lang)}
          </p>
          <h3 className={`mt-2 font-display leading-[1.02] tracking-[-0.015em] group-hover:underline ${large ? 'text-title' : 'text-lead'}`}>{event.title}</h3>
          {event.shortDescription && <p className="mt-2 line-clamp-2 max-w-[48ch] text-muted">{event.shortDescription}</p>}
        </div>
      </Link>
      <SaveButton id={eventKey(event.id)} name={event.title} lang={lang} className="absolute right-3 top-3" />
    </article>
  );
}

export function JsonLd({ data }: { data: object }) {
  return <script type="application/ld+json" dangerouslySetInnerHTML={{ __html: JSON.stringify(data).replace(/</g, '\\u003c') }} />;
}
