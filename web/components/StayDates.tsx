'use client';

import { useEffect, useRef, useState } from 'react';
import type { Lang } from '@/lib/i18n';

// Selector de fechas del bloque "Reserva tu estancia" (ficha de hospedaje). Agrega ?ci=&co=&ad= a los
// enlaces de /go/ marcados con data-stay; el panel las pasa a la plataforma (Booking, Airbnb…) y al
// mensaje de WhatsApp (web-admin/lib/go.ts: withStay). Booking solo paga si se reserva en la misma
// sesión: con fechas, el enlace cae directo en la disponibilidad. Las fechas se recuerdan en este
// navegador (localStorage) para la siguiente ficha; si no hay localStorage, simplemente no se recuerdan.

const KEY = 'tm-stay';

function addDays(iso: string, n: number): string {
  const d = new Date(`${iso}T00:00:00Z`);
  d.setUTCDate(d.getUTCDate() + n);
  return d.toISOString().slice(0, 10);
}

function todayIso(): string {
  // El día en Tequis (America/Mexico_City), como el resto del sitio.
  return new Intl.DateTimeFormat('en-CA', { timeZone: 'America/Mexico_City' }).format(new Date());
}

export default function StayDates({ lang, children }: { lang: Lang; children: React.ReactNode }) {
  const en = lang === 'en';
  const ref = useRef<HTMLDivElement>(null);
  const [ci, setCi] = useState('');
  const [co, setCo] = useState('');
  const [ad, setAd] = useState(2);
  const [min, setMin] = useState('');

  useEffect(() => {
    const today = todayIso();
    setMin(today);
    try {
      const saved = JSON.parse(localStorage.getItem(KEY) ?? 'null') as { ci?: string; co?: string; ad?: number } | null;
      if (saved?.ci && saved.co && saved.ci >= today && saved.co > saved.ci) {
        setCi(saved.ci);
        setCo(saved.co);
        if (saved.ad) setAd(saved.ad);
      }
    } catch {
      /* sin localStorage */
    }
  }, []);

  useEffect(() => {
    const valid = ci && co && co > ci;
    ref.current?.querySelectorAll<HTMLAnchorElement>('a[data-stay]').forEach((a) => {
      const u = new URL(a.href);
      for (const k of ['ci', 'co', 'ad']) u.searchParams.delete(k);
      if (valid) {
        u.searchParams.set('ci', ci);
        u.searchParams.set('co', co);
        u.searchParams.set('ad', String(ad));
      }
      a.href = u.toString();
    });
    if (valid) {
      try {
        localStorage.setItem(KEY, JSON.stringify({ ci, co, ad }));
      } catch {
        /* sin localStorage */
      }
    }
  }, [ci, co, ad]);

  const field = 'w-full rounded-full bg-bg px-4 py-2 text-ink';
  return (
    <div ref={ref} className="space-y-4">
      <div className="grid grid-cols-2 gap-3">
        <label className="block">
          <span className="meta text-muted">{en ? 'Check-in' : 'Llegada'}</span>
          <input
            type="date"
            value={ci}
            min={min || undefined}
            onChange={(e) => {
              const v = e.target.value;
              setCi(v);
              if (v && (!co || co <= v)) setCo(addDays(v, 1));
            }}
            className={`mt-1 ${field}`}
          />
        </label>
        <label className="block">
          <span className="meta text-muted">{en ? 'Check-out' : 'Salida'}</span>
          <input type="date" value={co} min={ci ? addDays(ci, 1) : min || undefined} onChange={(e) => setCo(e.target.value)} className={`mt-1 ${field}`} />
        </label>
      </div>
      <label className="block">
        <span className="meta text-muted">{en ? 'Guests' : 'Personas'}</span>
        <select value={ad} onChange={(e) => setAd(Number(e.target.value))} className={`mt-1 ${field}`}>
          {Array.from({ length: 8 }, (_, i) => i + 1).map((n) => (
            <option key={n} value={n}>{n}</option>
          ))}
        </select>
      </label>
      {children}
    </div>
  );
}
