// Botones de salida de las fichas. Todo pasa por /go/ (del panel; Caddy lo sirve en
// tequismagico.com/go/), que registra el clic y redirige: plataformas de reserva con afiliado,
// WhatsApp con el código del lugar, web propia, Maps y redes. tel: y mailto: no se pueden redirigir:
// esos se avisan con un POST (components/Track.tsx).
// Plan: docs/negocio/plan-monetizacion-hoteles.md. Reglas de afiliados: docs/negocio/afiliados/.
//
// OJO: los enlaces a /go/ nunca llevan rel="noreferrer". CJ revisa que cada clic traiga la página
// de origen y reporta los que llegan vacíos.

import type { Lang } from './i18n';
import type { Place } from './data';

/** '' en producción (misma URL que el sitio); en local, el panel: NEXT_PUBLIC_GO_BASE=http://localhost:3100 */
const GO_BASE = process.env.NEXT_PUBLIC_GO_BASE ?? '';

export function goHref(placeId: string, channel: string, src: string, lang: Lang): string {
  const params = new URLSearchParams({ src, lang });
  return `${GO_BASE}/go/${placeId}/${channel}?${params}`;
}

/** Para sendBeacon: vistas de ficha y enlaces tel:/mailto:. */
export function beaconUrl(placeId: string, channel: string, src: string, lang: Lang): string {
  return goHref(placeId, channel, src, lang);
}

export const PLATFORM_LABELS: Record<string, string> = {
  booking: 'Booking.com',
  expedia: 'Expedia',
  hotelscom: 'Hotels.com',
  vrbo: 'Vrbo',
  agoda: 'Agoda',
  tripcom: 'Trip.com',
  despegar: 'Despegar',
  airbnb: 'Airbnb',
};

// Entre plataformas con afiliado, la de más comisión esperada primero (Booking: 4 %, la más usada en
// Tequis). Se ajusta cuando haya datos de conversión.
const PLATFORM_ORDER = ['booking', 'expedia', 'hotelscom', 'vrbo', 'agoda', 'tripcom', 'despegar', 'airbnb'];

export type Cta = {
  channel: string;
  label: string;
  href: string;
  /** tel:/mailto:: enlace directo + aviso por POST, no redirección. */
  beacon: boolean;
  affiliate: boolean;
  external: boolean;
};

function platformCta(place: Place, platform: string, affiliate: boolean, src: string, lang: Lang): Cta {
  const name = PLATFORM_LABELS[platform] ?? platform;
  const label = affiliate ? (lang === 'en' ? `See prices on ${name}` : `Ver precios en ${name}`) : lang === 'en' ? `See it on ${name}` : `Ver en ${name}`;
  return { channel: platform, label, href: goHref(place.id, platform, src, lang), beacon: false, affiliate, external: true };
}

function directCtas(place: Place, src: string, lang: Lang): Cta[] {
  const en = lang === 'en';
  const out: Cta[] = [];
  if (place.whatsappNumber) {
    out.push({ channel: 'whatsapp', label: en ? 'Message on WhatsApp' : 'Escribir por WhatsApp', href: goHref(place.id, 'whatsapp', src, lang), beacon: false, affiliate: false, external: true });
  }
  if (place.website) {
    out.push({ channel: 'website', label: en ? 'Their website' : 'Su sitio web', href: goHref(place.id, 'website', src, lang), beacon: false, affiliate: false, external: true });
  }
  if (place.phoneNumber) {
    out.push({ channel: 'phone', label: en ? 'Call' : 'Llamar', href: `tel:${place.phoneNumber.replace(/[^\d+]/g, '')}`, beacon: true, affiliate: false, external: false });
  }
  return out;
}

/**
 * Botones de reserva de un alojamiento, en orden: el primero es el principal.
 *  1. Canal forzado por acuerdo (cta_override).
 *  2. Plataformas con afiliado ("Ver precios en Booking").
 *  3. Plataformas sin afiliado ("Ver en Airbnb").
 *  4. WhatsApp, web propia, teléfono.
 * Decisión del 28 nov 2026: la plataforma con afiliado va primero; el contacto directo siempre se ve.
 */
export function bookingCtas(place: Place, src: string, lang: Lang): { primary: Cta | null; direct: Cta[]; others: Cta[] } {
  const platforms = [...place.bookingLinks]
    .sort((a, b) => Number(b.affiliate) - Number(a.affiliate) || PLATFORM_ORDER.indexOf(a.platform) - PLATFORM_ORDER.indexOf(b.platform))
    .map((l) => platformCta(place, l.platform, l.affiliate, src, lang));
  const direct = directCtas(place, src, lang);
  const all = [...platforms, ...direct];
  const forced = place.ctaOverride ? all.find((c) => c.channel === place.ctaOverride) : undefined;
  const primary = forced ?? all[0] ?? null;
  return {
    primary,
    // El contacto directo siempre a la vista (decisión del 28 nov 2026), menos el que ya es principal.
    direct: direct.filter((c) => c !== primary),
    others: platforms.filter((c) => c !== primary),
  };
}

export function relFor(cta: Pick<Cta, 'affiliate' | 'external'>): string | undefined {
  if (!cta.external) return undefined;
  return cta.affiliate ? 'sponsored nofollow noopener' : 'nofollow noopener';
}

// ---------------------------------------------------------------------------------------------
// Enlaces que no son de un lugar: /go/x/<clave> (tabla affiliate_links del panel). Traslados, renta
// de autos, tours y autobuses que se enlazan desde la guía práctica, /traslados y las guías.

/** Plataformas con programa de afiliados (aprobado o pedido): sus enlaces van con rel="sponsored" y
 *  la página lleva el aviso de afiliado. ETN no tiene programa: solo se mide. Expedia, Hoteles.com y
 *  Vrbo son del Travel Creator Program de Expedia Group (docs/negocio/afiliados/expedia.md). */
const AFFILIATE_PLATFORMS = new Set(['booking', 'getyourguide', 'discovercars', 'suntransfers', 'civitatis', 'expedia', 'hotelscom', 'vrbo']);

export type OutLink = { key: string; platform: string; label: string };

export function linkHref(key: string, src: string, lang: Lang): string {
  return `${GO_BASE}/go/x/${key}?${new URLSearchParams({ src, lang })}`;
}

export function linkRel(platform: string): string {
  return AFFILIATE_PLATFORMS.has(platform) ? 'sponsored nofollow noopener' : 'nofollow noopener';
}

export function isAffiliatePlatform(platform: string): boolean {
  return AFFILIATE_PLATFORMS.has(platform);
}
