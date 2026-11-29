import { NextResponse, type NextRequest } from 'next/server';
import { pool } from '@/lib/db';
import {
  UUID_RE, cleanParams, clickSid, isBot, isChannel, isPlatform, mapsUrl, platformUrl, whatsappUrl,
  type Channel,
} from '@/lib/go';

// /go/<place_id>/<canal>?src=<página>&lang=es|en&p=web|app
//   GET  → registra el clic y redirige (302) al destino: plataforma (con afiliado si hay), WhatsApp
//          con el mensaje y el código del lugar, web propia, Maps, redes.
//   POST → solo registra (sendBeacon): vistas de ficha (canal "view") y los enlaces que no se pueden
//          redirigir (tel:, mailto:).
// Caddy manda tequismagico.com/go/* aquí, así la web y la app usan la misma URL. Es pública a
// propósito (proxy.ts no la cubre). Sin cookies, sin IP, sin datos personales: ver
// docs/negocio/plan-monetizacion-hoteles.md.

export const dynamic = 'force-dynamic';

const SITE = process.env.PUBLIC_SITE_URL ?? 'https://tequismagico.com';

const NO_STORE = {
  'Cache-Control': 'no-store',
  'X-Robots-Tag': 'noindex, nofollow',
  // El valor por defecto, explícito: el siguiente salto recibe "https://tequismagico.com/" como
  // origen. CJ revisa que el clic traiga origen (docs/negocio/afiliados/booking.md).
  'Referrer-Policy': 'strict-origin-when-cross-origin',
};

type PlaceRow = {
  id: string;
  ref_code: string | null;
  website: string | null;
  whatsapp_number: string | null;
  facebook_url: string | null;
  instagram_url: string | null;
  latitude: string;
  longitude: string;
};

async function record(placeId: string, kind: 'click' | 'view', channel: string | null, params: ReturnType<typeof cleanParams>) {
  try {
    await pool.query(
      'INSERT INTO click_events (place_id, kind, channel, source, lang, platform) VALUES ($1, $2, $3, $4, $5, $6)',
      [placeId, kind, channel, params.source, params.lang, params.platform],
    );
  } catch (error) {
    // Un clic sin registrar nunca debe dejar a la persona sin llegar a su destino.
    console.error('click_events insert failed:', error);
  }
}

function destination(place: PlaceRow, channel: Channel, link: string | null, params: ReturnType<typeof cleanParams>): string | null {
  if (isPlatform(channel)) {
    return link ? platformUrl(channel, link, clickSid(place.ref_code, params.source, params.lang)) : null;
  }
  switch (channel) {
    case 'whatsapp':
      return place.whatsapp_number ? whatsappUrl(place.whatsapp_number, place.ref_code, params.lang) : null;
    case 'website':
      return place.website;
    case 'maps':
      return mapsUrl(Number(place.latitude), Number(place.longitude));
    case 'facebook':
      return place.facebook_url;
    case 'instagram':
      return place.instagram_url;
    default:
      return null; // phone, email, owner: solo POST
  }
}

export async function GET(request: NextRequest, ctx: RouteContext<'/go/[id]/[channel]'>) {
  const { id, channel } = await ctx.params;
  const params = cleanParams(request.nextUrl.searchParams);
  const home = new URL(params.lang === 'en' ? '/en' : '/', SITE);

  if (!UUID_RE.test(id) || !isChannel(channel)) {
    return NextResponse.redirect(home, { status: 302, headers: NO_STORE });
  }

  const result = await pool.query<PlaceRow & { link: string | null }>(
    `SELECT p.id, p.ref_code, p.website, p.whatsapp_number, p.facebook_url, p.instagram_url, p.latitude, p.longitude,
            b.url AS link
       FROM places p
       LEFT JOIN place_booking_links b ON b.place_id = p.id AND b.platform = $2
      WHERE p.id = $1 AND p.is_active = true`,
    [id, channel],
  );
  const place = result.rows[0];
  const target = place ? destination(place, channel, place.link, params) : null;

  // Si el dato cambió entre la caché de la web (5 min) y ahora, a la portada y sin registrar nada.
  if (!place || !target || !/^https:\/\//.test(target)) {
    return NextResponse.redirect(home, { status: 302, headers: NO_STORE });
  }

  if (!isBot(request.headers.get('user-agent'))) {
    await record(place.id, 'click', channel, params);
  }
  return NextResponse.redirect(target, { status: 302, headers: NO_STORE });
}

export async function POST(request: NextRequest, ctx: RouteContext<'/go/[id]/[channel]'>) {
  const { id, channel } = await ctx.params;
  const params = cleanParams(request.nextUrl.searchParams);
  const kind = channel === 'view' ? 'view' : 'click';

  if (UUID_RE.test(id) && (kind === 'view' || isChannel(channel)) && !isBot(request.headers.get('user-agent'))) {
    const exists = await pool.query('SELECT 1 FROM places WHERE id = $1 AND is_active = true', [id]);
    if (exists.rowCount) await record(id, kind, kind === 'view' ? null : channel, params);
  }
  return new NextResponse(null, { status: 204, headers: NO_STORE });
}
