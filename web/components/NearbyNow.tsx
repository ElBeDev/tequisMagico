'use client';

import Link from 'next/link';
import { useMemo, useState, useSyncExternalStore } from 'react';
import { LocateFixed } from 'lucide-react';
import type { PlaceCategory } from '@/lib/data';
import { href, type Lang } from '@/lib/i18n';
import { openState } from '@/lib/schedule';
import { Photo } from './Cards';

export type NearbyPlace = {
  id: string;
  slug: string;
  name: string;
  subcategory: string;
  category: PlaceCategory;
  lat: number;
  lng: number;
  schedule: Record<string, string> | null;
  thumbnailUrl: string | null;
};

// La Plaza Miguel Hidalgo (coordenadas de su ficha): punto de partida si la persona no comparte su ubicación.
const everyMinute = (cb: () => void) => {
  const t = setInterval(cb, 15_000);
  return () => clearInterval(t);
};

const PLAZA = { lat: 20.522531, lng: -99.89164 };

function km(a: { lat: number; lng: number }, b: { lat: number; lng: number }): number {
  const r = (d: number) => (d * Math.PI) / 180;
  const h = Math.sin(r(b.lat - a.lat) / 2) ** 2 + Math.cos(r(a.lat)) * Math.cos(r(b.lat)) * Math.sin(r(b.lng - a.lng) / 2) ** 2;
  return 2 * 6371 * Math.asin(Math.sqrt(h));
}

const fmtDistance = (d: number) => (d < 1 ? `${Math.round(d * 100) * 10} m` : `${d.toFixed(1)} km`);

/**
 * "Cerca de mí": los lugares más cercanos a la persona (si comparte su ubicación; si no, a la
 * plaza), con filtro de tipo y de "abierto ahora". Todo se calcula en el navegador: la ubicación
 * no sale de su teléfono. Pensado para el fin de semana, cuando busca quien ya está en el pueblo.
 */
export default function NearbyNow({ places, lang }: { places: NearbyPlace[]; lang: Lang }) {
  const en = lang === 'en';
  const [origin, setOrigin] = useState<{ lat: number; lng: number } | null>(null);
  const [status, setStatus] = useState<'idle' | 'asking' | 'denied' | 'far'>('idle');
  const [kind, setKind] = useState<'all' | 'gastronomia' | 'hacer'>('gastronomia');
  const [openOnly, setOpenOnly] = useState(true);
  // "Abierto ahora" depende de la hora de quien ve la página: el minuto actual, solo en el navegador
  // (en el servidor es 0 y no se marca nada como abierto), y se actualiza cada minuto.
  const minute = useSyncExternalStore(everyMinute, () => Math.floor(Date.now() / 60_000), () => 0);
  const now = minute ? new Date(minute * 60_000) : null;

  const locate = () => {
    if (!('geolocation' in navigator)) return setStatus('denied');
    setStatus('asking');
    navigator.geolocation.getCurrentPosition(
      (pos) => {
        const here = { lat: pos.coords.latitude, lng: pos.coords.longitude };
        // A más de 30 km no tiene caso ordenar desde ahí: se queda la plaza.
        if (km(here, PLAZA) > 30) return setStatus('far');
        setOrigin(here);
        setStatus('idle');
      },
      () => setStatus('denied'),
      { enableHighAccuracy: false, timeout: 10_000, maximumAge: 300_000 },
    );
  };

  const list = useMemo(() => {
    const from = origin ?? PLAZA;
    return places
      .filter((p) => (kind === 'all' ? p.category !== 'hospedaje' : kind === 'gastronomia' ? p.category === 'gastronomia' : p.category === 'experiencias' || p.category === 'turistico' || p.category === 'compras'))
      .map((p) => ({ ...p, distance: km(from, p), state: minute ? openState(p.schedule, lang, new Date(minute * 60_000)) : null }))
      .filter((p) => !openOnly || p.state?.open)
      .sort((a, b) => a.distance - b.distance)
      .slice(0, 12);
  }, [places, origin, kind, openOnly, minute, lang]);

  const chip = (active: boolean) => `whitespace-nowrap rounded-full px-4 py-2 transition-colors ${active ? 'bg-ink text-bg' : 'bg-surface hover:bg-line'}`;

  return (
    <section className="frame mt-24" aria-labelledby="cerca-title">
      <h2 id="cerca-title" className="heading max-w-[16ch]">{en ? 'Near you, open now' : 'Cerca de ti, abierto ahora'}</h2>
      <p className="mt-6 max-w-[52ch] text-lead leading-snug">
        {origin
          ? en
            ? 'Sorted by distance from where you are. Your location stays on your phone.'
            : 'Ordenado por distancia desde donde estás. Tu ubicación no sale de tu teléfono.'
          : en
            ? 'Sorted by distance from the main plaza. Share your location to sort from where you are; it stays on your phone.'
            : 'Ordenado por distancia desde la plaza. Comparte tu ubicación para ordenar desde donde estás; no sale de tu teléfono.'}
      </p>
      <div className="mt-8 flex flex-wrap gap-2">
        <button type="button" onClick={locate} className="btn" disabled={status === 'asking'} data-umami-event="cerca-de-mi">
          <LocateFixed className="size-4" aria-hidden />
          {status === 'asking' ? (en ? 'Locating…' : 'Buscando…') : en ? 'Use my location' : 'Usar mi ubicación'}
        </button>
        <button type="button" aria-pressed={kind === 'gastronomia'} onClick={() => setKind('gastronomia')} className={chip(kind === 'gastronomia')}>{en ? 'Food & drink' : 'Comer y beber'}</button>
        <button type="button" aria-pressed={kind === 'hacer'} onClick={() => setKind('hacer')} className={chip(kind === 'hacer')}>{en ? 'Things to do' : 'Qué hacer'}</button>
        <button type="button" aria-pressed={kind === 'all'} onClick={() => setKind('all')} className={chip(kind === 'all')}>{en ? 'Everything' : 'Todo'}</button>
        <button type="button" aria-pressed={openOnly} onClick={() => setOpenOnly(!openOnly)} className={chip(openOnly)}>{en ? 'Open now' : 'Abierto ahora'}</button>
      </div>
      {status === 'denied' && <p className="meta mt-4 text-muted">{en ? 'We couldn’t get your location. Sorting from the plaza.' : 'No pudimos ver tu ubicación. Ordenamos desde la plaza.'}</p>}
      {status === 'far' && <p className="meta mt-4 text-muted">{en ? 'You seem to be far from Tequis. Sorting from the plaza.' : 'Parece que estás lejos de Tequis. Ordenamos desde la plaza.'}</p>}

      {now && list.length === 0 ? (
        <p className="mt-10 max-w-[52ch] text-muted">
          {en ? 'Nothing with confirmed hours is open right now. Turn off “Open now” to see everything nearby.' : 'Ahorita no hay nada abierto con horario confirmado. Quita «Abierto ahora» para ver todo lo cercano.'}
        </p>
      ) : (
        <ul className="mt-10 grid grid-cols-1 gap-x-10 sm:grid-cols-2 lg:grid-cols-3">
          {list.map((p) => (
            <li key={p.id}>
              <Link href={href(lang, `/lugar/${p.slug}`)} className="-mx-4 flex items-center gap-5 px-4 py-4 transition-colors duration-300 hover:bg-surface">
                <Photo src={p.thumbnailUrl} alt={p.name} label={p.subcategory} sizes="64px" className="h-20 w-16 shrink-0 rounded-t-full" />
                <span className="min-w-0 flex-1">
                  <span className="block font-display text-lead leading-[1.05]">{p.name}</span>
                  <span className="meta mt-2 block text-muted">
                    {fmtDistance(p.distance)} · {p.subcategory}
                  </span>
                  {p.state && <span className={`meta mt-1 block font-medium ${p.state.open ? 'text-ok' : 'text-muted'}`}>{p.state.label}</span>}
                </span>
              </Link>
            </li>
          ))}
        </ul>
      )}
      <p className="meta mt-6 max-w-[60ch] text-muted">
        {en ? 'Only places whose hours we could read. Hours change: call before you go.' : 'Solo lugares con un horario que pudimos leer. Los horarios cambian: llama antes de ir.'}
      </p>
    </section>
  );
}
