import { NextResponse } from 'next/server';
import { pool } from '@/lib/db';
import { PLATFORMS, UUID_RE, hasAffiliate, isChannel, type Platform } from '@/lib/go';

// Plataformas de reserva de un lugar y su canal forzado (cta_override). GET es público como el
// resto de /api/places (no hay nada secreto: son las páginas públicas del lugar en cada plataforma);
// PUT lo protege proxy.ts.

export const dynamic = 'force-dynamic';

// Dominio que debe tener la URL de cada plataforma: evita pegar la de otra o un enlace acortado.
const HOSTS: Record<Platform, RegExp> = {
  booking: /(^|\.)booking\.com$/,
  expedia: /(^|\.)expedia\.(com|mx|com\.mx)$/,
  hotelscom: /(^|\.)hotels\.com$/,
  vrbo: /(^|\.)vrbo\.com$/,
  agoda: /(^|\.)agoda\.com$/,
  tripcom: /(^|\.)trip\.com$/,
  despegar: /(^|\.)despegar\.com(\.mx)?$/,
  airbnb: /(^|\.)airbnb\.(com|mx|com\.mx)$/,
};

/** La página del lugar sin parámetros (fechas, rastreo de otros): el afiliado lo agrega /go/. */
function cleanUrl(platform: Platform, raw: string): string | null {
  try {
    const url = new URL(raw.trim());
    if (url.protocol !== 'https:' || !HOSTS[platform].test(url.hostname)) return null;
    return `${url.origin}${url.pathname}`;
  } catch {
    return null;
  }
}

export async function GET(_request: Request, ctx: RouteContext<'/api/places/[id]/booking-links'>) {
  const { id } = await ctx.params;
  if (!UUID_RE.test(id)) return NextResponse.json({ success: false, error: 'id inválido' }, { status: 400 });
  const place = await pool.query('SELECT ref_code, cta_override FROM places WHERE id = $1', [id]);
  if (!place.rowCount) return NextResponse.json({ success: false, error: 'No existe' }, { status: 404 });
  const links = await pool.query(
    // checked_at como texto: es una fecha sin hora, y como Date se corría un día por la zona horaria.
    'SELECT platform, url, checked_at::text AS checked_at, notes FROM place_booking_links WHERE place_id = $1 ORDER BY platform',
    [id],
  );
  return NextResponse.json({
    success: true,
    ref_code: place.rows[0].ref_code,
    cta_override: place.rows[0].cta_override,
    links: links.rows.map((l) => ({ ...l, affiliate: hasAffiliate(l.platform) })),
    platforms: PLATFORMS.map((p) => ({ platform: p, affiliate: hasAffiliate(p) })),
  });
}

export async function PUT(request: Request, ctx: RouteContext<'/api/places/[id]/booking-links'>) {
  const { id } = await ctx.params;
  if (!UUID_RE.test(id)) return NextResponse.json({ success: false, error: 'id inválido' }, { status: 400 });

  const body = await request.json().catch(() => null);
  const links: { platform: string; url: string; notes?: string }[] = Array.isArray(body?.links) ? body.links : [];
  const override = body?.cta_override ? String(body.cta_override) : null;

  if (override && !isChannel(override)) {
    return NextResponse.json({ success: false, error: `Canal forzado inválido: ${override}` }, { status: 400 });
  }
  const clean: { platform: Platform; url: string; notes: string | null }[] = [];
  for (const l of links) {
    if (!(PLATFORMS as readonly string[]).includes(l.platform)) {
      return NextResponse.json({ success: false, error: `Plataforma desconocida: ${l.platform}` }, { status: 400 });
    }
    const url = cleanUrl(l.platform as Platform, String(l.url ?? ''));
    if (!url) {
      return NextResponse.json({ success: false, error: `La URL de ${l.platform} no es una página https de ${l.platform}` }, { status: 400 });
    }
    if (clean.some((c) => c.platform === l.platform)) {
      return NextResponse.json({ success: false, error: `${l.platform} está dos veces` }, { status: 400 });
    }
    clean.push({ platform: l.platform as Platform, url, notes: l.notes?.trim() || null });
  }

  const client = await pool.connect();
  try {
    await client.query('BEGIN');
    const exists = await client.query('UPDATE places SET cta_override = $2, updated_at = NOW() WHERE id = $1', [id, override]);
    if (!exists.rowCount) {
      await client.query('ROLLBACK');
      return NextResponse.json({ success: false, error: 'No existe' }, { status: 404 });
    }
    await client.query('DELETE FROM place_booking_links WHERE place_id = $1 AND NOT (platform = ANY($2))', [id, clean.map((c) => c.platform)]);
    for (const c of clean) {
      // checked_at solo cambia si cambió la URL: es la fecha en que se comprobó esa página.
      await client.query(
        `INSERT INTO place_booking_links (place_id, platform, url, notes) VALUES ($1, $2, $3, $4)
         ON CONFLICT (place_id, platform) DO UPDATE
           SET notes = EXCLUDED.notes,
               checked_at = CASE WHEN place_booking_links.url = EXCLUDED.url THEN place_booking_links.checked_at ELSE CURRENT_DATE END,
               url = EXCLUDED.url`,
        [id, c.platform, c.url, c.notes],
      );
    }
    await client.query('COMMIT');
  } catch (error) {
    await client.query('ROLLBACK');
    console.error('booking-links PUT failed:', error);
    return NextResponse.json({ success: false, error: 'No se pudo guardar' }, { status: 500 });
  } finally {
    client.release();
  }
  return NextResponse.json({ success: true });
}
