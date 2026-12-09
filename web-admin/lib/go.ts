// Lógica de /go/: a dónde manda cada botón de salida de una ficha y cómo se registra el clic.
// Plan: docs/negocio/plan-monetizacion-hoteles.md. Reglas de los afiliados: docs/negocio/afiliados/.

/** Plataformas de reserva (mismas que el CHECK de place_booking_links). */
export const PLATFORMS = ['booking', 'expedia', 'hotelscom', 'vrbo', 'agoda', 'tripcom', 'despegar', 'airbnb'] as const;
export type Platform = (typeof PLATFORMS)[number];

/** Contacto directo con el negocio. phone/email/owner no se pueden redirigir (tel:, mailto:): la
 *  web deja su enlace normal y avisa del clic con un POST. */
export const DIRECT_CHANNELS = ['whatsapp', 'website', 'maps', 'facebook', 'instagram', 'phone', 'email', 'owner'] as const;
export type DirectChannel = (typeof DIRECT_CHANNELS)[number];

export type Channel = Platform | DirectChannel;

export function isPlatform(c: string): c is Platform {
  return (PLATFORMS as readonly string[]).includes(c);
}

export function isChannel(c: string): c is Channel {
  return isPlatform(c) || (DIRECT_CHANNELS as readonly string[]).includes(c);
}

export const UUID_RE = /^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$/i;

/** Variable de entorno con la plantilla de afiliado de cada plataforma. Dos formas:
 *  - Envoltura (redes como CJ): AFFILIATE_BOOKING="https://www.anrdoezrs.net/click-<PID>-<AID>?url={url}&sid={sid}".
 *    {url} va codificada.
 *  - Parámetros que se agregan a la URL (programas directos), empezando con "+":
 *    AFFILIATE_GETYOURGUIDE="+partner_id=MWFKQ4L&cmp={sid}".
 *  {sid} es nuestra etiqueta de clic. Sin variable, la plataforma va sin afiliado (enlace normal,
 *  que igual se mide). Vive en /etc/tequis/, nunca en el repo. */
function affiliateTemplate(platform: string): string | null {
  const value = process.env[`AFFILIATE_${platform.toUpperCase()}`]?.trim();
  return value && (value.includes('{url}') || value.startsWith('+')) ? value : null;
}

export function hasAffiliate(platform: string): boolean {
  return affiliateTemplate(platform) !== null;
}

export function platformUrl(platform: string, url: string, sid: string): string {
  const template = affiliateTemplate(platform);
  if (!template) return url;
  if (template.startsWith('+')) {
    const params = template.slice(1).replace('{sid}', encodeURIComponent(sid));
    return `${url}${url.includes('?') ? '&' : '?'}${params}`;
  }
  return template.replace('{url}', encodeURIComponent(url)).replace('{sid}', encodeURIComponent(sid));
}

/** Etiqueta del clic para los reportes de la plataforma: "H023_tipo-con-alberca_es". */
export function clickSid(refCode: string | null, source: string, lang: string): string {
  const ref = (refCode ?? '').replace(/^TM-/, '');
  return [ref, source.replace(/:/g, '-'), lang].filter(Boolean).join('_').slice(0, 64);
}

/** Lo que viene en la URL de /go/, saneado: nunca se guarda texto libre. */
export function cleanParams(search: URLSearchParams) {
  const source = (search.get('src') ?? 'ficha').toLowerCase().replace(/[^a-z0-9:_-]/g, '').slice(0, 80) || 'ficha';
  const lang = search.get('lang') === 'en' ? 'en' : 'es';
  const platform = search.get('p') === 'app' ? 'app' : 'web';
  return { source, lang, platform } as const;
}

const BOT_RE = /bot|crawl|spider|slurp|facebookexternalhit|whatsapp|preview|headless|lighthouse|pagespeed|curl|wget|python|node-fetch|axios|monitor|uptime/i;

export function isBot(userAgent: string | null): boolean {
  return !userAgent || BOT_RE.test(userAgent);
}

const DAY_MS = 86_400_000;

/** ¿El clic viene de una persona en la web o en la app? La web le agrega ?h=<Date.now() en base 36> a
 *  cada enlace /go/ con JavaScript justo al tocarlo (GO_STAMP en web/app/[lang]/layout.tsx; los
 *  avisos de Track.tsx también la llevan). Un rastreador que solo lee el HTML pide el enlace sin ella:
 *  así se detecta el que inflaba los clics desde el 2 dic 2026 (IPs rotativas, User-Agent normal), que
 *  isBot no puede ver. La app arma sus enlaces en Swift y va con p=app. Margen amplio para relojes
 *  desajustados y pestañas abiertas días. */
export function isGenuine(search: URLSearchParams, now = Date.now()): boolean {
  if (search.get('p') === 'app') return true;
  const h = search.get('h') ?? '';
  if (!/^[0-9a-z]{6,12}$/.test(h)) return false;
  const t = parseInt(h, 36);
  return t > now - 30 * DAY_MS && t < now + DAY_MS;
}

// Fechas del viaje (selector de la ficha de hospedaje): ?ci=AAAA-MM-DD&co=AAAA-MM-DD&ad=2. Booking solo
// paga si la persona reserva en la misma sesión; con fechas, el enlace cae directo en la disponibilidad.
// No se guardan en click_events.
export type Stay = { checkin: string; checkout: string; adults: number };

const ISO_DAY = /^\d{4}-\d{2}-\d{2}$/;

export function cleanStay(search: URLSearchParams, now = new Date()): Stay | null {
  const ci = search.get('ci') ?? '';
  const co = search.get('co') ?? '';
  if (!ISO_DAY.test(ci) || !ISO_DAY.test(co)) return null;
  const a = Date.parse(`${ci}T00:00:00Z`);
  const b = Date.parse(`${co}T00:00:00Z`);
  const today = Date.UTC(now.getUTCFullYear(), now.getUTCMonth(), now.getUTCDate());
  const day = 86_400_000;
  if (Number.isNaN(a) || Number.isNaN(b) || b <= a || b - a > 30 * day || a < today - day || a > today + 500 * day) return null;
  const ad = Number(search.get('ad') ?? 2);
  return { checkin: ci, checkout: co, adults: Number.isInteger(ad) && ad >= 1 && ad <= 10 ? ad : 2 };
}

/** Agrega las fechas a la URL de la plataforma (antes de la plantilla de afiliado). Los parámetros que una
 *  plataforma no reconoce se ignoran: en el peor caso la página abre sin fechas. */
export function withStay(platform: string, url: string, stay: Stay | null): string {
  if (!stay) return url;
  const nights = Math.round((Date.parse(stay.checkout) - Date.parse(stay.checkin)) / 86_400_000);
  const byPlatform: Record<string, Record<string, string>> = {
    booking: { checkin: stay.checkin, checkout: stay.checkout, group_adults: String(stay.adults), no_rooms: '1', group_children: '0' },
    airbnb: { check_in: stay.checkin, check_out: stay.checkout, adults: String(stay.adults) },
    expedia: { chkin: stay.checkin, chkout: stay.checkout, rm1: `a${stay.adults}` },
    hotelscom: { chkin: stay.checkin, chkout: stay.checkout, rm1: `a${stay.adults}` },
    vrbo: { startDate: stay.checkin, endDate: stay.checkout, adults: String(stay.adults) },
    agoda: { checkIn: stay.checkin, los: String(nights), adults: String(stay.adults), rooms: '1' },
    tripcom: { checkIn: stay.checkin, checkOut: stay.checkout, adult: String(stay.adults) },
  };
  const params = byPlatform[platform];
  if (!params) return url;
  const u = new URL(url);
  for (const [k, v] of Object.entries(params)) u.searchParams.set(k, v);
  return u.toString();
}

function stayText(stay: Stay, lang: string): string {
  const fmt = (d: string) =>
    new Intl.DateTimeFormat(lang === 'en' ? 'en-US' : 'es-MX', { day: 'numeric', month: 'long', timeZone: 'UTC' }).format(new Date(`${d}T00:00:00Z`));
  return lang === 'en'
    ? ` from ${fmt(stay.checkin)} to ${fmt(stay.checkout)}, ${stay.adults} ${stay.adults === 1 ? 'person' : 'people'}`
    : ` del ${fmt(stay.checkin)} al ${fmt(stay.checkout)}, ${stay.adults} ${stay.adults === 1 ? 'persona' : 'personas'}`;
}

export function whatsappUrl(number: string, refCode: string | null, lang: string, stay: Stay | null = null): string {
  const digits = number.replace(/\D/g, '');
  const phone = digits.length === 10 ? `52${digits}` : digits;
  const ref = refCode ? ` (Ref: ${refCode})` : '';
  const dates = stay ? stayText(stay, lang) : '';
  const text = lang === 'en'
    ? `Hello! I found you on Tequis Mágico and I'd like some information${dates}.${ref}`
    : `¡Hola! Los vi en Tequis Mágico y quisiera información${dates}.${ref}`;
  return `https://wa.me/${phone}?text=${encodeURIComponent(text)}`;
}

export function mapsUrl(lat: number, lng: number): string {
  return `https://www.google.com/maps/dir/?api=1&destination=${lat},${lng}`;
}
