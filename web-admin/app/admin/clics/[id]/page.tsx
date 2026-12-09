import Link from 'next/link';
import { notFound } from 'next/navigation';
import { pool } from '@/lib/db';
import { UUID_RE } from '@/lib/go';

// Reporte de un negocio: lo que se le enseña al dueño para venderle el destacado o la comisión por
// cliente (docs/negocio/plan-monetizacion-hoteles.md, "El reporte como gancho"). Mes por mes: vistas
// de su ficha, clics por canal y páginas de origen, contra el promedio de su categoría. Se imprime o se
// guarda como PDF desde el navegador. Protegida por proxy.ts como todo /admin.

export const dynamic = 'force-dynamic';

const CHANNEL_LABELS: Record<string, string> = {
  booking: 'Booking', expedia: 'Expedia', hotelscom: 'Hotels.com', vrbo: 'Vrbo', agoda: 'Agoda',
  tripcom: 'Trip.com', despegar: 'Despegar', airbnb: 'Airbnb', whatsapp: 'WhatsApp', phone: 'Teléfono',
  website: 'Su web', maps: 'Cómo llegar', facebook: 'Facebook', instagram: 'Instagram', email: 'Correo',
  owner: '¿Es tu negocio?',
};

type Month = { month: string; views: number; clicks: number; channels: Record<string, number> };

export default async function ReportePage({ params }: PageProps<'/admin/clics/[id]'>) {
  const { id } = await params;
  if (!UUID_RE.test(id)) notFound();

  const placeRes = await pool.query<{ name: string; category: string; ref_code: string | null; sponsored_until: Date | null }>(
    'SELECT name, category, ref_code, sponsored_until FROM places WHERE id = $1',
    [id],
  );
  const place = placeRes.rows[0];
  if (!place) notFound();

  const [months, sources, category] = await Promise.all([
    pool.query<{ month: string; views: string; clicks: string; channels: Record<string, number> | null }>(
      `SELECT to_char(m, 'YYYY-MM') AS month,
              COUNT(*) FILTER (WHERE kind = 'view') AS views,
              COUNT(*) FILTER (WHERE kind = 'click') AS clicks,
              (SELECT json_object_agg(channel, n) FROM (
                 SELECT channel, COUNT(*) AS n FROM click_events c2
                  WHERE c2.place_id = $1 AND c2.kind = 'click' AND NOT c2.suspect
                    AND date_trunc('month', c2.created_at AT TIME ZONE 'America/Mexico_City') = m
                  GROUP BY channel) x) AS channels
         FROM (SELECT date_trunc('month', created_at AT TIME ZONE 'America/Mexico_City') AS m, kind
                 FROM click_events WHERE place_id = $1 AND NOT suspect AND created_at > NOW() - INTERVAL '6 months') e
        GROUP BY m ORDER BY m DESC`,
      [id],
    ),
    pool.query<{ source: string; n: string }>(
      `SELECT source, COUNT(*) AS n FROM click_events
        WHERE place_id = $1 AND NOT suspect AND created_at > NOW() - INTERVAL '90 days'
        GROUP BY source ORDER BY 2 DESC LIMIT 10`,
      [id],
    ),
    // Promedio por lugar de su categoría en los últimos 30 días (solo lugares activos).
    pool.query<{ places: string; views: string; clicks: string; mine_views: string; mine_clicks: string }>(
      `SELECT (SELECT COUNT(*) FROM places WHERE category = $2 AND is_active) AS places,
              COUNT(*) FILTER (WHERE e.kind = 'view') AS views,
              COUNT(*) FILTER (WHERE e.kind = 'click') AS clicks,
              COUNT(*) FILTER (WHERE e.kind = 'view' AND e.place_id = $1) AS mine_views,
              COUNT(*) FILTER (WHERE e.kind = 'click' AND e.place_id = $1) AS mine_clicks
         FROM click_events e JOIN places p ON p.id = e.place_id
        WHERE p.category = $2 AND NOT e.suspect AND e.created_at > NOW() - INTERVAL '30 days'`,
      [id, place.category],
    ),
  ]);

  const rows: Month[] = months.rows.map((r) => ({ month: r.month, views: Number(r.views), clicks: Number(r.clicks), channels: r.channels ?? {} }));
  const cat = category.rows[0];
  const n = Math.max(1, Number(cat.places));
  const avgViews = Number(cat.views) / n;
  const avgClicks = Number(cat.clicks) / n;
  const monthName = (m: string) => new Intl.DateTimeFormat('es-MX', { month: 'long', year: 'numeric', timeZone: 'UTC' }).format(new Date(`${m}-01T00:00:00Z`));
  const sponsoredUntil = place.sponsored_until ? new Date(place.sponsored_until).toISOString().slice(0, 10) : null;

  return (
    <div className="min-h-screen bg-gray-50 print:bg-white">
      <header className="bg-white shadow print:shadow-none">
        <div className="max-w-4xl mx-auto px-4 py-6 flex justify-between items-center">
          <div>
            <p className="text-sm text-gray-500">Reporte de Tequis Mágico · tequismagico.com</p>
            <h1 className="text-3xl font-bold text-gray-900">{place.name}</h1>
            <p className="text-sm text-gray-500">
              {place.category}{place.ref_code && ` · código ${place.ref_code}`}{sponsoredUntil && ` · patrocinado hasta ${sponsoredUntil}`}
            </p>
          </div>
          <Link href="/admin/clics" className="px-4 py-2 bg-gray-800 text-white rounded hover:bg-gray-700 print:hidden">← Clics</Link>
        </div>
      </header>

      <main className="max-w-4xl mx-auto px-4 py-8 space-y-6">
        <div className="grid gap-6 sm:grid-cols-2">
          <div className="bg-white rounded-lg shadow p-6 print:shadow-none print:border">
            <p className="text-sm text-gray-500">Últimos 30 días: vistas de la ficha</p>
            <p className="text-4xl font-bold">{Number(cat.mine_views)}</p>
            <p className="text-sm text-gray-500">Promedio de su categoría: {avgViews.toFixed(1)} por lugar</p>
          </div>
          <div className="bg-white rounded-lg shadow p-6 print:shadow-none print:border">
            <p className="text-sm text-gray-500">Últimos 30 días: clientes que lo contactaron o fueron a reservar</p>
            <p className="text-4xl font-bold">{Number(cat.mine_clicks)}</p>
            <p className="text-sm text-gray-500">Promedio de su categoría: {avgClicks.toFixed(1)} por lugar</p>
          </div>
        </div>

        <div className="bg-white rounded-lg shadow p-6 overflow-x-auto print:shadow-none print:border">
          <h2 className="font-semibold mb-3">Mes por mes (6 meses)</h2>
          <table className="w-full text-sm">
            <thead>
              <tr className="text-left text-gray-500">
                <th className="py-2">Mes</th><th className="text-right">Vistas</th><th className="text-right">Contactos y reservas</th><th className="pl-6">Por dónde</th>
              </tr>
            </thead>
            <tbody>
              {rows.map((r) => (
                <tr key={r.month} className="border-t">
                  <td className="py-2 capitalize">{monthName(r.month)}</td>
                  <td className="text-right">{r.views}</td>
                  <td className="text-right">{r.clicks}</td>
                  <td className="pl-6 text-gray-600">
                    {Object.entries(r.channels).sort((a, b) => b[1] - a[1]).map(([c, k]) => `${CHANNEL_LABELS[c] ?? c} ${k}`).join(' · ') || '—'}
                  </td>
                </tr>
              ))}
            </tbody>
          </table>
          {rows.length === 0 && <p className="text-sm text-gray-500">Todavía no hay datos de este lugar.</p>}
        </div>

        <div className="bg-white rounded-lg shadow p-6 print:shadow-none print:border">
          <h2 className="font-semibold mb-3">Desde qué páginas llegan (90 días)</h2>
          <ul className="text-sm space-y-1">
            {sources.rows.map((s) => (
              <li key={s.source} className="flex justify-between"><span>{s.source}</span><span>{s.n}</span></li>
            ))}
          </ul>
          {sources.rows.length === 0 && <p className="text-sm text-gray-500">Sin datos.</p>}
        </div>

        <p className="text-xs text-gray-500">
          Cuenta las vistas de la ficha en tequismagico.com y los clics a sus botones (WhatsApp, teléfono, web, plataformas de
          reserva, cómo llegar). Sin cookies ni datos personales; los bots conocidos no cuentan. Los mensajes de WhatsApp desde la
          guía llevan su código ({place.ref_code ?? 'sin código'}).
        </p>
      </main>
    </div>
  );
}
