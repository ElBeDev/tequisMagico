import Link from 'next/link';
import { pool } from '@/lib/db';

// Clics de salida y vistas de ficha que registra /go/ (tabla click_events). Protegida por proxy.ts
// como todo /admin. Es la base del reporte por negocio: docs/negocio/plan-monetizacion-hoteles.md.

export const dynamic = 'force-dynamic';

const PERIODS = { '7': '7 días', '28': '28 días', '90': '90 días' } as const;
type Period = keyof typeof PERIODS;

const CHANNEL_LABELS: Record<string, string> = {
  booking: 'Booking', expedia: 'Expedia', hotelscom: 'Hotels.com', vrbo: 'Vrbo', agoda: 'Agoda',
  tripcom: 'Trip.com', despegar: 'Despegar', airbnb: 'Airbnb', whatsapp: 'WhatsApp', phone: 'Teléfono',
  website: 'Web', maps: 'Cómo llegar', facebook: 'Facebook', instagram: 'Instagram', email: 'Correo',
  owner: '¿Es tu negocio?',
};

export default async function ClicsPage({ searchParams }: PageProps<'/admin/clics'>) {
  const sp = await searchParams;
  const period: Period = (typeof sp.d === 'string' && sp.d in PERIODS ? sp.d : '28') as Period;
  const category = typeof sp.cat === 'string' ? sp.cat : '';
  const since = `NOW() - INTERVAL '${period} days'`;

  const [byChannel, byPlace, bySource, byWeek, byLink, suspects] = await Promise.all([
    pool.query<{ channel: string; clicks: string }>(
      `SELECT channel, COUNT(*) AS clicks FROM click_events WHERE kind = 'click' AND NOT suspect AND created_at > ${since}
       GROUP BY channel ORDER BY 2 DESC`,
    ),
    pool.query<{ id: string; name: string; ref_code: string | null; category: string; views: string; clicks: string; channels: Record<string, number> | null }>(
      `SELECT p.id, p.name, p.ref_code, p.category,
              COUNT(*) FILTER (WHERE e.kind = 'view') AS views,
              COUNT(*) FILTER (WHERE e.kind = 'click') AS clicks,
              (SELECT json_object_agg(channel, n) FROM (
                 SELECT channel, COUNT(*) AS n FROM click_events
                  WHERE place_id = p.id AND kind = 'click' AND NOT suspect AND created_at > ${since} GROUP BY channel) c) AS channels
         FROM click_events e JOIN places p ON p.id = e.place_id
        WHERE e.created_at > ${since} AND NOT e.suspect AND ($1 = '' OR p.category = $1)
        GROUP BY p.id ORDER BY clicks DESC, views DESC LIMIT 200`,
      [category],
    ),
    pool.query<{ source: string; clicks: string }>(
      `SELECT source, COUNT(*) AS clicks FROM click_events WHERE kind = 'click' AND NOT suspect AND created_at > ${since}
       GROUP BY source ORDER BY 2 DESC LIMIT 20`,
    ),
    pool.query<{ week: string; views: string; clicks: string }>(
      `SELECT to_char(date_trunc('week', created_at AT TIME ZONE 'America/Mexico_City'), 'DD Mon') AS week,
              COUNT(*) FILTER (WHERE kind = 'view') AS views, COUNT(*) FILTER (WHERE kind = 'click') AS clicks
         FROM click_events WHERE created_at > NOW() - INTERVAL '12 weeks' AND NOT suspect
        GROUP BY date_trunc('week', created_at AT TIME ZONE 'America/Mexico_City') ORDER BY 1 DESC`,
    ),
    // Enlaces que no son de un lugar (/go/x/<clave>): traslados, autos, tours, autobuses.
    pool.query<{ key: string; platform: string; clicks: string; sources: string | null }>(
      `SELECT a.key, a.platform, COUNT(e.id) AS clicks,
              string_agg(DISTINCT e.source, ', ') AS sources
         FROM affiliate_links a
         LEFT JOIN click_events e ON e.link_key = a.key AND NOT e.suspect AND e.created_at > ${since}
        GROUP BY a.key, a.platform ORDER BY 3 DESC, 1`,
    ),
    pool.query<{ n: string }>(`SELECT COUNT(*) AS n FROM click_events WHERE suspect AND created_at > ${since}`),
  ]);

  const link = (d: string, cat: string) => `/admin/clics?d=${d}${cat ? `&cat=${cat}` : ''}`;

  return (
    <div className="min-h-screen bg-gray-50">
      <header className="bg-white shadow">
        <div className="max-w-7xl mx-auto px-4 py-6 flex justify-between items-center">
          <h1 className="text-3xl font-bold text-gray-900">Clics y vistas</h1>
          <Link href="/admin" className="px-4 py-2 bg-gray-800 text-white rounded hover:bg-gray-700">← Dashboard</Link>
        </div>
      </header>

      <main className="max-w-7xl mx-auto px-4 py-8 space-y-6">
        <p className="text-sm text-gray-600">
          Lo que registra /go/: cada botón de salida de una ficha (Booking, WhatsApp, web…) y cada vista de ficha. Sin
          cookies ni datos personales; los bots conocidos no cuentan. Tampoco los clics que llegan sin la marca que
          pone el JavaScript de la página (rastreadores que solo leen el HTML): en este periodo,{' '}
          <strong>{suspects.rows[0]?.n ?? 0}</strong> descartados, que además salieron sin afiliado.
        </p>

        <nav className="flex flex-wrap gap-2 text-sm">
          {(Object.keys(PERIODS) as Period[]).map((d) => (
            <Link key={d} href={link(d, category)} className={`rounded-full px-3 py-1 ${d === period ? 'bg-gray-900 text-white' : 'bg-white border'}`}>
              {PERIODS[d]}
            </Link>
          ))}
          <span className="mx-2 text-gray-300">|</span>
          {['', 'hospedaje', 'gastronomia', 'experiencias', 'turistico', 'compras'].map((c) => (
            <Link key={c} href={link(period, c)} className={`rounded-full px-3 py-1 ${c === category ? 'bg-gray-900 text-white' : 'bg-white border'}`}>
              {c || 'Todas'}
            </Link>
          ))}
        </nav>

        <div className="grid gap-6 md:grid-cols-3">
          <div className="bg-white rounded-lg shadow p-6">
            <h2 className="font-semibold mb-3">Clics por canal</h2>
            {byChannel.rows.length === 0 && <p className="text-sm text-gray-500">Todavía no hay clics.</p>}
            <ul className="space-y-1 text-sm">
              {byChannel.rows.map((r) => (
                <li key={r.channel} className="flex justify-between"><span>{CHANNEL_LABELS[r.channel] ?? r.channel}</span><strong>{r.clicks}</strong></li>
              ))}
            </ul>
          </div>
          <div className="bg-white rounded-lg shadow p-6">
            <h2 className="font-semibold mb-3">Página de origen</h2>
            <ul className="space-y-1 text-sm">
              {bySource.rows.map((r) => (
                <li key={r.source} className="flex justify-between gap-4"><span className="truncate">{r.source}</span><strong>{r.clicks}</strong></li>
              ))}
            </ul>
          </div>
          <div className="bg-white rounded-lg shadow p-6">
            <h2 className="font-semibold mb-3">Por semana (12 semanas)</h2>
            <table className="w-full text-sm">
              <thead><tr className="text-left text-gray-500"><th>Semana</th><th className="text-right">Vistas</th><th className="text-right">Clics</th></tr></thead>
              <tbody>
                {byWeek.rows.map((r) => (
                  <tr key={r.week}><td>{r.week}</td><td className="text-right">{r.views}</td><td className="text-right">{r.clicks}</td></tr>
                ))}
              </tbody>
            </table>
          </div>
        </div>

        <div className="bg-white rounded-lg shadow p-6 overflow-x-auto">
          <h2 className="font-semibold mb-3">Enlaces de transporte y tours ({PERIODS[period]})</h2>
          <table className="w-full text-sm">
            <thead><tr className="text-left text-gray-500"><th className="py-2">Clave</th><th>Plataforma</th><th className="text-right">Clics</th><th className="pl-6">Desde</th></tr></thead>
            <tbody>
              {byLink.rows.map((r) => (
                <tr key={r.key} className="border-t">
                  <td className="py-2">{r.key}</td>
                  <td>{r.platform}</td>
                  <td className="text-right">{r.clicks}</td>
                  <td className="pl-6 text-gray-600">{r.sources}</td>
                </tr>
              ))}
            </tbody>
          </table>
        </div>

        <div className="bg-white rounded-lg shadow p-6 overflow-x-auto">
          <h2 className="font-semibold mb-3">Por lugar ({PERIODS[period]})</h2>
          <table className="w-full text-sm">
            <thead>
              <tr className="text-left text-gray-500">
                <th className="py-2">Lugar</th><th>Código</th><th className="text-right">Vistas</th><th className="text-right">Clics</th>
                <th className="text-right">Clics / vistas</th><th className="pl-6">Canales</th>
              </tr>
            </thead>
            <tbody>
              {byPlace.rows.map((r) => {
                const views = Number(r.views);
                const clicks = Number(r.clicks);
                return (
                  <tr key={r.id} className="border-t">
                    <td className="py-2">
                      <Link href={`/admin/places/${r.id}/edit`} className="hover:underline">{r.name}</Link>{' '}
                      <Link href={`/admin/clics/${r.id}`} className="text-xs text-gray-500 underline">reporte</Link>
                    </td>
                    <td className="text-gray-500">{r.ref_code}</td>
                    <td className="text-right">{views}</td>
                    <td className="text-right">{clicks}</td>
                    <td className="text-right">{views ? `${Math.round((clicks / views) * 100)} %` : '—'}</td>
                    <td className="pl-6 text-gray-600">
                      {Object.entries(r.channels ?? {}).sort((a, b) => b[1] - a[1]).map(([c, n]) => `${CHANNEL_LABELS[c] ?? c} ${n}`).join(' · ')}
                    </td>
                  </tr>
                );
              })}
            </tbody>
          </table>
          {byPlace.rows.length === 0 && <p className="text-sm text-gray-500">Sin datos en este periodo.</p>}
        </div>
      </main>
    </div>
  );
}
