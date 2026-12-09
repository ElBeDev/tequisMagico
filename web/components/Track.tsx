'use client';

import { useEffect, type ReactNode } from 'react';
import type { Lang } from '@/lib/i18n';
import { beaconUrl } from '@/lib/go';

// Avisos a /go/ que no son redirecciones: la vista de una ficha y los enlaces tel:/mailto:.
// sendBeacon no espera respuesta ni bloquea la navegación; sin cookies ni datos personales.

// La misma marca que GO_STAMP (app/[lang]/layout.tsx): sin ella, el panel lo toma por un bot.
function send(raw: string) {
  const url = `${raw}&h=${Date.now().toString(36)}`;
  try {
    if (navigator.sendBeacon) navigator.sendBeacon(url);
    else void fetch(url, { method: 'POST', keepalive: true });
  } catch {
    // Medir nunca debe romper la página.
  }
}

/** Una vista por carga de la ficha. */
export function TrackView({ placeId, lang }: { placeId: string; lang: Lang }) {
  useEffect(() => {
    send(beaconUrl(placeId, 'view', 'ficha', lang));
  }, [placeId, lang]);
  return null;
}

/** Enlace normal (tel:, mailto:) que además avisa del clic. */
export function BeaconLink({
  href, placeId, channel, src, lang, className, children,
}: { href: string; placeId: string; channel: string; src: string; lang: Lang; className?: string; children: ReactNode }) {
  return (
    <a href={href} className={className} onClick={() => send(beaconUrl(placeId, channel, src, lang))}>
      {children}
    </a>
  );
}
