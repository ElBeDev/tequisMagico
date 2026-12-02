'use client';

import { useState, useSyncExternalStore } from 'react';
import { Link2, MessageCircle, Share2 } from 'lucide-react';
import type { Lang } from '@/lib/i18n';

const noop = () => () => {};

/**
 * Compartir una ficha, guía o evento: el menú de compartir del celular (Web Share API) o, donde no
 * existe (casi todo escritorio), copiar el enlace; y un enlace directo a WhatsApp, que es donde se
 * arma el viaje en México. `url` es absoluta. Sin scripts de terceros ni contadores.
 * `data-umami-event` deja contar los clics en la analítica (si está instalada; si no, no hace nada).
 */
export default function ShareButtons({ url, title, lang, className = '' }: { url: string; title: string; lang: Lang; className?: string }) {
  const en = lang === 'en';
  // navigator.share solo existe en el navegador: en el servidor cuenta como `false`, así el HTML del
  // servidor y el del cliente coinciden y luego se ajusta.
  const canShare = useSyncExternalStore(noop, () => typeof navigator.share === 'function', () => false);
  const [copied, setCopied] = useState(false);

  const share = async () => {
    if (canShare) {
      try {
        await navigator.share({ title, url });
      } catch {
        // La persona cerró el menú: no es un error.
      }
      return;
    }
    try {
      await navigator.clipboard.writeText(url);
      setCopied(true);
      setTimeout(() => setCopied(false), 2500);
    } catch {
      window.prompt(en ? 'Copy this link' : 'Copia este enlace', url);
    }
  };

  const message = `${title} ${url}`;
  return (
    <div className={`flex flex-wrap gap-3 ${className}`}>
      <button type="button" onClick={share} className="btn-outline" data-umami-event="compartir" data-umami-event-via={canShare ? 'menu' : 'copiar'}>
        {canShare ? <Share2 className="size-[1.1em]" aria-hidden /> : <Link2 className="size-[1.1em]" aria-hidden />}
        <span aria-live="polite">{copied ? (en ? 'Link copied' : 'Enlace copiado') : canShare ? (en ? 'Share' : 'Compartir') : en ? 'Copy link' : 'Copiar enlace'}</span>
      </button>
      <a
        href={`https://wa.me/?text=${encodeURIComponent(message)}`}
        target="_blank"
        rel="noopener"
        className="btn-outline"
        data-umami-event="compartir"
        data-umami-event-via="whatsapp"
      >
        <MessageCircle className="size-[1.1em]" aria-hidden />
        {en ? 'Send on WhatsApp' : 'Mandar por WhatsApp'}
      </a>
    </div>
  );
}
