import { linkHref, linkRel, type OutLink } from '@/lib/go';
import type { Lang } from '@/lib/i18n';

/**
 * Botones de salida por /go/x/<clave> (tabla affiliate_links del panel): el primero va como botón y
 * los demás como enlace subrayado. `src` es la página de origen que se registra con el clic.
 * Sin rel="noreferrer": las redes de afiliados revisan el origen de cada clic (lib/go.ts).
 */
export function OutLinks({ links, src, lang, className = '' }: { links: OutLink[]; src: string; lang: Lang; className?: string }) {
  return (
    <div className={`flex flex-col items-start gap-3 ${className}`}>
      {links.map((l, i) => (
        <a
          key={l.key}
          href={linkHref(l.key, src, lang)}
          target="_blank"
          rel={linkRel(l.platform)}
          className={i === 0 ? 'btn' : 'font-medium underline decoration-1 underline-offset-4 hover:decoration-2'}
        >
          {l.label}
        </a>
      ))}
    </div>
  );
}

export const AFFILIATE_NOTE: Record<Lang, string> = {
  es: 'Algunos enlaces son de afiliado: si reservas, podemos recibir una comisión sin costo extra para ti.',
  en: 'Some links are affiliate links: if you book, we may earn a commission at no extra cost to you.',
};
