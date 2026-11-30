import Link from 'next/link';
import { toSummary, type Place } from '@/lib/data';
import { bookingCtas, relFor } from '@/lib/go';
import { href, type Lang } from '@/lib/i18n';
import { PlaceRow } from '@/components/Cards';
import { AFFILIATE_NOTE, OutLinks } from '@/components/OutLinks';

// "Dónde dormir cerca": los alojamientos confirmados (content_verified) con una plataforma de reserva,
// del más cercano al más lejano, con su botón principal medido por /go/ (src, p. ej. `evento:villa-navidena`).
// Va en páginas que traen tráfico y no venden nada (eventos, balnearios, sitios). **Nunca** en páginas de
// vino, cerveza o bares: Booking prohíbe su anuncio junto a alcohol (docs/negocio/afiliados/booking.md);
// usa `isAlcoholRelated` antes de ponerlo.

const ALCOHOL = /vino|viñ|vinic|vendimia|cerve|mezcal|bar\b|bares|cantina|pulque|wine|winer|beer|brew/i;

/** ¿El texto habla de alcohol? Para no poner Booking junto a él. */
export function isAlcoholRelated(...texts: (string | null | undefined)[]): boolean {
  return texts.some((t) => !!t && ALCOHOL.test(t));
}

const TEQUIS = { lat: 20.5234, lng: -99.8916 };

function km(a: { lat: number; lng: number }, b: { lat: number; lng: number }): number {
  const r = (d: number) => (d * Math.PI) / 180;
  const h = Math.sin(r(b.lat - a.lat) / 2) ** 2 + Math.cos(r(a.lat)) * Math.cos(r(b.lat)) * Math.sin(r(b.lng - a.lng) / 2) ** 2;
  return 2 * 6371 * Math.asin(Math.sqrt(h));
}

export function staysNear(places: Place[], at: { lat: number; lng: number } | null, exclude?: string, limit = 4): Place[] {
  const center = at ?? TEQUIS;
  return places
    .filter((p) => p.category === 'hospedaje' && p.contentVerified && p.bookingLinks.length > 0 && p.id !== exclude && p.latitude != null && p.longitude != null)
    .map((p) => ({ p, d: km(center, { lat: p.latitude!, lng: p.longitude! }) }))
    .sort((a, b) => a.d - b.d)
    .slice(0, limit)
    .map((x) => x.p);
}

/** Los del listado que se reservan en línea: primero los patrocinados, luego los que tienen afiliado y los destacados. */
export function bookable(places: Place[], ids?: Set<string>, limit = 10): Place[] {
  return places
    .filter((p) => p.category === 'hospedaje' && p.contentVerified && p.bookingLinks.length > 0 && (!ids || ids.has(p.id)))
    .sort(
      (a, b) =>
        Number(b.sponsored) - Number(a.sponsored) ||
        Number(b.bookingLinks.some((l) => l.affiliate)) - Number(a.bookingLinks.some((l) => l.affiliate)) ||
        Number(b.isFeatured) - Number(a.isFeatured) ||
        a.name.localeCompare(b.name, 'es'),
    )
    .slice(0, limit);
}

export function StayNearby({ stays, src, lang, title, lead, showAll = true }: { stays: Place[]; src: string; lang: Lang; title?: string; lead?: string; showAll?: boolean }) {
  if (stays.length === 0) return null;
  const en = lang === 'en';
  const anyAffiliate = stays.some((p) => p.bookingLinks.some((l) => l.affiliate));
  return (
    <section className="mt-16" aria-labelledby={`dormir-${src}`}>
      <h2 id={`dormir-${src}`} className="font-display text-title leading-none tracking-[-0.01em]">{title ?? (en ? 'Where to stay nearby' : 'Dónde dormir cerca')}</h2>
      {lead && <p className="mt-3 max-w-[60ch] text-muted">{lead}</p>}
      <ul className="mt-6 max-w-[640px]">
        {stays.map((p) => {
          const cta = bookingCtas(p, src, lang).primary;
          const action = cta && !cta.beacon ? (
            // Sin rel="noreferrer": las redes de afiliados revisan el origen del clic (lib/go.ts).
            <a href={cta.href} target="_blank" rel={relFor(cta)} className="meta underline decoration-1 underline-offset-4 hover:decoration-2">
              {cta.label}
            </a>
          ) : undefined;
          return <PlaceRow key={p.id} place={toSummary(p)} lang={lang} action={action} />;
        })}
      </ul>
      {showAll && <p className="mt-4 flex flex-wrap gap-x-6 gap-y-1">
        <Link href={href(lang, '/lugares/hospedaje')} className="font-medium underline decoration-1 underline-offset-4 hover:decoration-2">
          {en ? 'All places to stay' : 'Todo el hospedaje'}
        </Link>
      </p>}
      {anyAffiliate && <p className="meta mt-3 text-muted">{AFFILIATE_NOTE[lang]}</p>}
    </section>
  );
}

/**
 * Búsqueda completa en Expedia (hoteles) y Vrbo (casas y cabañas), por /go/x/: para quien no encuentra
 * lugar en nuestra lista. Expedia paga cualquier reserva hecha en los 7 días siguientes al clic, aunque sea
 * otro hotel (docs/negocio/afiliados/expedia.md). Solo en páginas de hospedaje, nunca junto a vino o bares.
 * `cabins`: en cabañas, Vrbo va primero.
 */
export function MoreStays({ src, lang, cabins = false }: { src: string; lang: Lang; cabins?: boolean }) {
  const en = lang === 'en';
  const expedia = { key: en ? 'expedia-tequis-en' : 'expedia-tequis', platform: 'expedia', label: en ? 'All Tequis hotels on Expedia' : 'Todos los hoteles de Tequis en Expedia' };
  const vrbo = { key: 'vrbo-tequis', platform: 'vrbo', label: en ? 'Houses and cabins on Vrbo' : 'Casas y cabañas en Vrbo' };
  return (
    <section className="mt-16 max-w-[760px]" aria-labelledby={`mas-${src}`}>
      <h2 id={`mas-${src}`} className="font-display text-title leading-none tracking-[-0.01em]">{en ? 'Looking for more options?' : '¿Buscas más opciones?'}</h2>
      <p className="mt-3 max-w-[60ch] text-muted">
        {en
          ? 'Booking sites list places that are not on our list yet, with prices for your dates.'
          : 'Las plataformas de reserva tienen alojamientos que todavía no están en nuestra lista, con precios para tus fechas.'}
      </p>
      <OutLinks links={cabins ? [vrbo, expedia] : [expedia, vrbo]} src={src} lang={lang} className="mt-6" />
      <p className="meta mt-3 text-muted">{AFFILIATE_NOTE[lang]}</p>
    </section>
  );
}
