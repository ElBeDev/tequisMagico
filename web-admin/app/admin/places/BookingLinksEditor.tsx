'use client';

import { useEffect, useState } from 'react';

// Plataformas de reserva del lugar (Booking, Airbnb…) y canal forzado. Se guarda aparte del
// formulario principal. Plan: docs/negocio/plan-monetizacion-hoteles.md.

const LABELS: Record<string, string> = {
  booking: 'Booking.com',
  expedia: 'Expedia',
  hotelscom: 'Hotels.com',
  vrbo: 'Vrbo',
  agoda: 'Agoda',
  tripcom: 'Trip.com',
  despegar: 'Despegar',
  airbnb: 'Airbnb',
};

const OVERRIDES = ['', 'whatsapp', 'website', 'phone', ...Object.keys(LABELS)];

type Row = { platform: string; url: string; notes: string; checked_at?: string };

export function BookingLinksEditor({ placeId }: { placeId: string }) {
  const [rows, setRows] = useState<Row[]>([]);
  const [platforms, setPlatforms] = useState<{ platform: string; affiliate: boolean }[]>([]);
  const [refCode, setRefCode] = useState<string | null>(null);
  const [override, setOverride] = useState('');
  const [status, setStatus] = useState<'loading' | 'idle' | 'saving' | 'saved' | 'error'>('loading');
  const [error, setError] = useState('');

  useEffect(() => {
    fetch(`/api/places/${placeId}/booking-links`, { cache: 'no-store' })
      .then((res) => res.json())
      .then((data) => {
        if (!data.success) throw new Error(data.error);
        setRows(data.links.map((l: Row) => ({ platform: l.platform, url: l.url, notes: l.notes ?? '', checked_at: l.checked_at })));
        setPlatforms(data.platforms);
        setRefCode(data.ref_code);
        setOverride(data.cta_override ?? '');
        setStatus('idle');
      })
      .catch((e) => {
        setError(e.message || 'Error de conexión');
        setStatus('error');
      });
  }, [placeId]);

  const free = platforms.filter((p) => !rows.some((r) => r.platform === p.platform));
  const affiliate = (platform: string) => platforms.find((p) => p.platform === platform)?.affiliate;

  async function save() {
    setStatus('saving');
    setError('');
    const res = await fetch(`/api/places/${placeId}/booking-links`, {
      method: 'PUT',
      headers: { 'Content-Type': 'application/json' },
      body: JSON.stringify({ links: rows.filter((r) => r.url.trim()), cta_override: override || null }),
    });
    const data = await res.json().catch(() => ({}));
    if (res.ok && data.success) {
      setStatus('saved');
    } else {
      setError(data.error || 'No se pudo guardar');
      setStatus('error');
    }
  }

  return (
    <section className="mt-10 bg-white rounded-lg shadow p-6 space-y-4">
      <div className="flex items-baseline justify-between gap-4">
        <h2 className="text-lg font-semibold">Plataformas de reserva</h2>
        {refCode && <span className="text-sm text-gray-500">Código del lugar: <strong>{refCode}</strong></span>}
      </div>
      <p className="text-sm text-gray-600">
        La página del lugar en cada plataforma, sin parámetros. Solo plataformas comprobadas: dirección o teléfono
        coinciden. El enlace de afiliado lo pone /go/ al redirigir.
      </p>

      {status === 'loading' && <p className="text-sm text-gray-500">Cargando…</p>}

      {rows.map((row, i) => (
        <div key={row.platform} className="space-y-2 border-t pt-4">
          <div className="flex items-center justify-between">
            <span className="font-medium">
              {LABELS[row.platform]}{' '}
              <span className={`text-xs ${affiliate(row.platform) ? 'text-green-700' : 'text-gray-500'}`}>
                {affiliate(row.platform) ? 'con afiliado' : 'sin afiliado'}
              </span>
            </span>
            <button type="button" className="text-sm text-red-600 hover:underline" onClick={() => setRows(rows.filter((_, j) => j !== i))}>
              Quitar
            </button>
          </div>
          <input
            className="w-full border rounded px-3 py-2"
            placeholder="https://www.booking.com/hotel/mx/…html"
            value={row.url}
            onChange={(e) => setRows(rows.map((r, j) => (j === i ? { ...r, url: e.target.value } : r)))}
          />
          <input
            className="w-full border rounded px-3 py-2 text-sm"
            placeholder="Notas: cómo se comprobó (dirección coincide…)"
            value={row.notes}
            onChange={(e) => setRows(rows.map((r, j) => (j === i ? { ...r, notes: e.target.value } : r)))}
          />
          {row.checked_at && <p className="text-xs text-gray-500">Comprobada el {String(row.checked_at).slice(0, 10)}</p>}
        </div>
      ))}

      {free.length > 0 && status !== 'loading' && (
        <div className="flex flex-wrap gap-2 border-t pt-4">
          {free.map((p) => (
            <button
              key={p.platform}
              type="button"
              className="rounded-full border px-3 py-1 text-sm hover:bg-gray-50"
              onClick={() => setRows([...rows, { platform: p.platform, url: '', notes: '' }])}
            >
              + {LABELS[p.platform]}
            </button>
          ))}
        </div>
      )}

      <label className="block border-t pt-4">
        <span className="text-sm font-medium">Botón principal forzado (solo si hay acuerdo con el negocio)</span>
        <select className="mt-1 w-full border rounded px-3 py-2" value={override} onChange={(e) => setOverride(e.target.value)}>
          {OVERRIDES.map((o) => (
            <option key={o} value={o}>{o ? (LABELS[o] ?? o) : 'Automático'}</option>
          ))}
        </select>
      </label>

      {error && <p className="text-sm text-red-600">{error}</p>}
      <button
        type="button"
        onClick={save}
        disabled={status === 'saving' || status === 'loading'}
        className="rounded bg-gray-900 px-4 py-2 text-white disabled:opacity-50"
      >
        {status === 'saving' ? 'Guardando…' : status === 'saved' ? 'Guardado' : 'Guardar plataformas'}
      </button>
    </section>
  );
}
