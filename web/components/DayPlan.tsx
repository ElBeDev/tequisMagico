import Link from 'next/link';
import { toSummary, type Place, type PlaceCategory } from '@/lib/data';
import { href, type Lang } from '@/lib/i18n';
import { PlaceRow } from '@/components/Cards';
import { isAlcoholRelated, km } from '@/components/StayNearby';

// "Dónde comer cerca" y "Qué más hacer ese día" en la ficha de un evento con programa: quien llega por la
// Villa Navideña casi no veía otra página (docs/web/revision-2026-12-19.md). Va junto a "Dónde dormir cerca",
// que lleva botones de Booking: por eso nada que hable de vino, cerveza o bares, ni en la descripción.

const MAX_KM = 2;

/** Lugares confirmados cerca del evento, uno por subcategoría para que haya variedad. */
export function placesNear(places: Place[], categories: PlaceCategory[], at: { lat: number; lng: number }, excludeNames: string[] = [], limit = 4): Place[] {
  const seen = new Set<string>();
  return places
    .filter(
      (p) =>
        categories.includes(p.category) &&
        p.contentVerified &&
        !excludeNames.includes(p.name) &&
        !isAlcoholRelated(p.name, p.subcategoryKey, p.shortDescription, p.fullDescription),
    )
    .map((p) => ({ p, d: km(at, { lat: p.latitude, lng: p.longitude }) }))
    .filter((x) => x.d <= MAX_KM)
    .sort((a, b) => Number(b.p.sponsored) - Number(a.p.sponsored) || a.d - b.d)
    .filter(({ p }) => !seen.has(p.subcategoryKey) && seen.add(p.subcategoryKey))
    .slice(0, limit)
    .map((x) => x.p);
}

export default function DayPlan({ eat, see, lang }: { eat: Place[]; see: Place[]; lang: Lang }) {
  const en = lang === 'en';
  const blocks = [
    { id: 'comer', title: en ? 'Where to eat nearby' : 'Dónde comer cerca', places: eat, more: { path: '/lugares/gastronomia', label: en ? 'All places to eat' : 'Todos los lugares para comer' } },
    { id: 'que-hacer', title: en ? 'What else to do that day' : 'Qué más hacer ese día', places: see, more: { path: '/guias/en-un-dia', label: en ? 'One day in Tequis, hour by hour' : 'Un día en Tequis, hora por hora' } },
  ].filter((b) => b.places.length > 0);
  return blocks.map((b) => (
    <section key={b.id} id={b.id} className="mt-16 scroll-mt-28" aria-labelledby={`${b.id}-title`}>
      <h2 id={`${b.id}-title`} className="font-display text-title leading-none tracking-[-0.01em]">{b.title}</h2>
      <ul className="mt-6 max-w-[640px]">
        {b.places.map((p) => <PlaceRow key={p.id} place={toSummary(p)} lang={lang} />)}
      </ul>
      <p className="mt-4">
        <Link href={href(lang, b.more.path)} className="font-medium underline decoration-1 underline-offset-4 hover:decoration-2">{b.more.label}</Link>
      </p>
    </section>
  ));
}
