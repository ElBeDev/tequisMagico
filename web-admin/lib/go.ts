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

export function whatsappUrl(number: string, refCode: string | null, lang: string): string {
  const digits = number.replace(/\D/g, '');
  const phone = digits.length === 10 ? `52${digits}` : digits;
  const ref = refCode ? ` (Ref: ${refCode})` : '';
  const text = lang === 'en'
    ? `Hello! I found you on Tequis Mágico and I'd like some information.${ref}`
    : `¡Hola! Los vi en Tequis Mágico y quisiera información.${ref}`;
  return `https://wa.me/${phone}?text=${encodeURIComponent(text)}`;
}

export function mapsUrl(lat: number, lng: number): string {
  return `https://www.google.com/maps/dir/?api=1&destination=${lat},${lng}`;
}
