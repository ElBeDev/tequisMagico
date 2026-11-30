import GuideText from '@/components/GuideText';
import { OutLinks } from '@/components/OutLinks';
import type { OutLink } from '@/lib/go';
import type { Lang } from '@/lib/i18n';

export type InfoSection = {
  id: string;
  title: string;
  /** Dato clave en grande, debajo del título (p. ej. "1 h 15 min · unos $60"). */
  key?: string;
  /** Párrafos con links `[texto](/ruta-en-español)`. */
  paragraphs: string[];
  tip?: string;
  links?: OutLink[];
};

/**
 * Secciones de las páginas prácticas (moverse, Querétaro, distancias): título a la izquierda y
 * texto a la derecha, como en las guías. `src` es la página de origen de los clics de /go/x/.
 */
export function InfoSections({ sections, src, lang }: { sections: InfoSection[]; src: string; lang: Lang }) {
  return (
    <>
      {sections.map((s) => (
        <section key={s.id} id={s.id} className="frame grid scroll-mt-28 grid-cols-1 gap-x-24 gap-y-8 pt-24 lg:grid-cols-[minmax(0,1fr)_minmax(0,1.5fr)]">
          <div>
            <h2 data-split="lines" className="heading max-w-[12ch]">{s.title}</h2>
            {s.key && <p data-reveal="up" className="mt-4 font-display text-title leading-none tracking-[-0.02em] text-green">{s.key}</p>}
          </div>
          <div>
            <div data-reveal="stagger" className="max-w-[60ch] space-y-4">
              {s.paragraphs.map((p) => (
                <p key={p}><GuideText text={p} lang={lang} /></p>
              ))}
            </div>
            {s.tip && (
              <p data-reveal="up" className="mt-8 max-w-[60ch] bg-surface p-6 sm:p-8">
                <GuideText text={s.tip} lang={lang} />
              </p>
            )}
            {s.links && s.links.length > 0 && <OutLinks links={s.links} src={src} lang={lang} className="mt-8" />}
          </div>
        </section>
      ))}
    </>
  );
}

/** Preguntas frecuentes con su JSON-LD (FAQPage). */
export function faqJsonLd(faq: { q: string; a: string }[]) {
  return {
    '@context': 'https://schema.org',
    '@type': 'FAQPage',
    mainEntity: faq.map((f) => ({ '@type': 'Question', name: f.q, acceptedAnswer: { '@type': 'Answer', text: f.a } })),
  };
}

export function Faq({ title, faq }: { title: string; faq: { q: string; a: string }[] }) {
  return (
    <div>
      <h2 data-split="lines" className="heading max-w-[14ch]">{title}</h2>
      <dl className="mt-8 space-y-6">
        {faq.map((f) => (
          <div key={f.q}>
            <dt className="font-medium">{f.q}</dt>
            <dd className="mt-1 text-muted">{f.a}</dd>
          </div>
        ))}
      </dl>
    </div>
  );
}
