import { NextResponse, type NextRequest } from 'next/server';
import { pool } from '@/lib/db';
import { cleanParams, clickSid, isBot, isGenuine, platformUrl } from '@/lib/go';

// /go/x/<clave>?src=<página>&lang=es|en&p=web|app
// Enlaces de afiliado que no son de un lugar: traslados, renta de autos, tours, autobuses. La
// tabla es affiliate_links (database/databasemigration_enlaces_afiliado_2026-11-29.sql). Igual
// que /go/<id>/<canal>: registra el clic sin cookies ni IP y redirige con 302, con el afiliado
// de la plataforma si hay plantilla AFFILIATE_<PLATAFORMA>. Más específica que /go/[id]/[channel],
// así que Next la resuelve primero. Sin la marca ?h= de la web (ni p=app), el clic se guarda como
// sospechoso y redirige sin afiliado (isGenuine en lib/go.ts).

export const dynamic = 'force-dynamic';

const SITE = process.env.PUBLIC_SITE_URL ?? 'https://tequismagico.com';
const HEADERS = {
  'Cache-Control': 'no-store',
  'X-Robots-Tag': 'noindex, nofollow',
  'Referrer-Policy': 'strict-origin-when-cross-origin',
};

export async function GET(request: NextRequest, ctx: RouteContext<'/go/x/[key]'>) {
  const { key } = await ctx.params;
  const params = cleanParams(request.nextUrl.searchParams);
  const home = new URL(params.lang === 'en' ? '/en' : '/', SITE);
  if (!/^[a-z0-9-]{1,60}$/.test(key)) return NextResponse.redirect(home, { status: 302, headers: HEADERS });

  const result = await pool.query<{ key: string; platform: string; url: string }>(
    'SELECT key, platform, url FROM affiliate_links WHERE key = $1 AND is_active = true',
    [key],
  );
  const link = result.rows[0];
  if (!link) return NextResponse.redirect(home, { status: 302, headers: HEADERS });

  const genuine = isGenuine(request.nextUrl.searchParams);
  if (!isBot(request.headers.get('user-agent'))) {
    try {
      await pool.query(
        'INSERT INTO click_events (link_key, kind, channel, source, lang, platform, suspect) VALUES ($1, $2, $3, $4, $5, $6, $7)',
        [link.key, 'click', link.platform, params.source, params.lang, params.platform, !genuine],
      );
    } catch (error) {
      console.error('click_events insert (link) failed:', error);
    }
  }
  // SID: la clave del enlace en lugar del código de lugar, p. ej. "suntransfers-aicm-tequis_traslados_en".
  const target = genuine ? platformUrl(link.platform, link.url, clickSid(link.key, params.source, params.lang)) : link.url;
  return NextResponse.redirect(target, { status: 302, headers: HEADERS });
}
