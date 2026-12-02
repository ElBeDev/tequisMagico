import type { Metadata } from 'next';
import Link from 'next/link';
import { notFound } from 'next/navigation';
import { SITE_ORG, SITE_URL, getPlaces, toSummary } from '@/lib/data';
import { GUIDES, getGuide, guidesFor } from '@/lib/guides';
import { dict } from '@/lib/dict';
import { LANGS, alternates, href, langOf } from '@/lib/i18n';
import { PageHero } from '@/components/PageHero';
import { ArchPhoto } from '@/components/Frame';
import { JsonLd, PlaceRow } from '@/components/Cards';
import GuideText from '@/components/GuideText';
import ShareButtons from '@/components/ShareButtons';
import Weather from '@/components/Weather';
import { bookingCtas, isAffiliatePlatform, linkHref, linkRel, relFor } from '@/lib/go';

export const revalidate = 300;

// `slug` es el de la carpeta interna (en español); en inglés la URL visible usa el slug de la
// guía en inglés y proxy.ts la traduce.
export function generateStaticParams() {
  return LANGS.flatMap((lang) => GUIDES.map((g) => ({ lang, slug: g.slug })));
}

export async function generateMetadata({ params }: PageProps<'/[lang]/guias/[slug]'>): Promise<Metadata> {
  const p = await params;
  const lang = langOf(p);
  const guide = getGuide(p.slug, lang);
  if (!guide) return {};
  return {
    title: guide.metaTitle ?? guide.title,
    description: guide.description,
    alternates: alternates(lang, `/guias/${p.slug}`),
    openGraph: { title: guide.metaTitle ?? guide.title, description: guide.description, type: 'article', images: [guide.photo.src] },
  };
}

export default async function GuidePage({ params }: PageProps<'/[lang]/guias/[slug]'>) {
  const p = await params;
  const lang = langOf(p);
  const en = lang === 'en';
  const guide = getGuide(p.slug, lang);
  if (!guide) notFound();

  // Los lugares se nombran en la guía y se buscan en el API: si uno se desactiva o cambia de
  // nombre en el panel, simplemente deja de salir (la guía no se rompe).
  const places = await getPlaces(lang).catch(() => []);
  const byName = new Map(places.map((p) => [p.name, p]));
  const translated = guidesFor(lang);
  // Aviso de afiliado: botones de /go/x/ con afiliado, o un alojamiento de la guía cuyo botón principal
  // es una plataforma con afiliado (Expedia, Booking…).
  const hasAffiliate = guide.sections.some(
    (s) =>
      s.links?.some((l) => isAffiliatePlatform(l.platform)) ||
      s.places?.some((name) => {
        const place = byName.get(name);
        return place?.category === 'hospedaje' && !!bookingCtas(place, `guia:${guide.slug}`, lang).primary?.affiliate;
      }),
  );
  const others = GUIDES.map((g, i) => ({ esSlug: g.slug, title: translated[i].title })).filter((g) => g.esSlug !== p.slug);

  return (
    <article>
      <JsonLd
        data={{
          '@context': 'https://schema.org',
          '@type': 'Article',
          headline: guide.title,
          description: guide.description,
          image: guide.photo.src,
          inLanguage: en ? 'en' : 'es-MX',
          dateModified: guide.updatedISO,
          author: SITE_ORG,
          publisher: SITE_ORG,
          mainEntityOfPage: `${SITE_URL}${href(lang, `/guias/${p.slug}`)}`,
        }}
      />
      <JsonLd
        data={{
          '@context': 'https://schema.org',
          '@type': 'BreadcrumbList',
          itemListElement: [
            { '@type': 'ListItem', position: 1, name: en ? 'Guides' : 'Guías', item: `${SITE_URL}${href(lang, '/guias')}` },
            { '@type': 'ListItem', position: 2, name: guide.title },
          ],
        }}
      />

      <PageHero photo={guide.photo} alt={guide.photoAlt} title={guide.heroTitle} lead={guide.lead} />

      <div className="frame pt-20">
        <nav className="meta text-muted" aria-label={dict(lang).breadcrumb}>
          <Link href={href(lang, '/guias')} className="hover:text-ink">{en ? 'Guides' : 'Guías'}</Link> · {en ? 'Updated' : 'Actualizada en'} {guide.updated}
        </nav>
        <div data-reveal="stagger" className="mt-10 max-w-[60ch] space-y-4 text-lead leading-snug">
          {guide.intro.map((p) => (
            <p key={p}><GuideText text={p} lang={lang} /></p>
          ))}
        </div>
        <ShareButtons url={`${SITE_URL}${href(lang, `/guias/${p.slug}`)}`} title={guide.title} lang={lang} className="mt-8" />
        {p.slug === 'clima' && <Weather lang={lang} count={7} title={en ? 'Forecast for the next few days' : 'Pronóstico de los próximos días'} className="mt-16" />}
        {hasAffiliate && (
          <p className="meta mt-6 max-w-[60ch] text-muted">
            {en
              ? 'Some links are affiliate links: if you book, we may earn a commission at no extra cost to you.'
              : 'Algunos enlaces son de afiliado: si reservas, podemos recibir una comisión sin costo extra para ti.'}
          </p>
        )}
      </div>

      {guide.sections.map((s) => {
        const rows = (s.places ?? []).map((n) => byName.get(n)).filter((p) => p !== undefined);
        return (
          <section key={s.id} id={s.id} className="frame grid scroll-mt-28 grid-cols-1 gap-x-24 gap-y-10 pt-28 lg:grid-cols-[minmax(0,1fr)_minmax(0,1.5fr)]">
            <div>
              <h2 data-split="lines" className="heading max-w-[12ch]">{s.title}</h2>
              {s.photo && <ArchPhoto src={s.photo.src} alt={s.photoAlt ?? s.photo.title} ratio="aspect-[4/5]" className="mt-12 hidden max-w-[360px] lg:block" />}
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
              {s.links && s.links.length > 0 && (
                <div data-reveal="up" className="mt-8 flex flex-col items-start gap-3">
                  {s.links.map((l, i) => (
                    // Sin rel="noreferrer": las redes revisan el origen de cada clic (lib/go.ts).
                    <a
                      key={l.key}
                      href={linkHref(l.key, `guia:${guide.slug}`, lang)}
                      target="_blank"
                      rel={linkRel(l.platform)}
                      className={i === 0 ? 'btn' : 'font-medium underline decoration-1 underline-offset-4 hover:decoration-2'}
                    >
                      {l.label}
                    </a>
                  ))}
                </div>
              )}
              {rows.length > 0 && (
                <ul data-reveal="up" className="mt-8 max-w-[640px]">
                  {rows.map((p) => {
                    // Hospedaje: botón de reserva medido como `guia:<slug>` (plan de monetización).
                    const cta = p.category === 'hospedaje' ? bookingCtas(p, `guia:${guide.slug}`, lang).primary : null;
                    const action = cta && !cta.beacon ? (
                      <a href={cta.href} target="_blank" rel={relFor(cta)} className="meta underline decoration-1 underline-offset-4 hover:decoration-2">
                        {cta.label}
                      </a>
                    ) : undefined;
                    return <PlaceRow key={p.id} place={toSummary(p)} lang={lang} action={action} />;
                  })}
                </ul>
              )}
            </div>
          </section>
        );
      })}

      <section className="frame pt-28" aria-labelledby="fuentes-title">
        <h2 id="fuentes-title" className="font-display text-lead">{en ? 'Sources' : 'Fuentes'}</h2>
        <p className="meta mt-3 max-w-[60ch] text-muted">
          {en
            ? 'Prices, hours and requirements change: confirm them with each place before you go. This guide is independent and nobody paid to be in it.'
            : 'Precios, horarios y requisitos cambian: confírmalos con cada lugar antes de ir. Esta guía es independiente y nadie pagó por aparecer en ella.'}
        </p>
        <ul className="meta mt-5 max-w-[80ch] space-y-1.5 text-muted">
          {guide.sources.map((src) => (
            <li key={src.url}>
              <a href={src.url} target="_blank" rel="noopener noreferrer" className="hover:text-ink hover:underline">{src.label}</a>
            </li>
          ))}
        </ul>
      </section>

      <section data-cursor-dark className="on-dark -mb-40 mt-28 bg-green py-24 text-white" aria-labelledby="mas-guias-title">
        <div className="frame">
          <h2 id="mas-guias-title" data-split="lines" className="heading">{en ? 'More guides' : 'Más guías'}</h2>
          <ul className="mt-10 space-y-6">
            {others.map((g) => (
              <li key={g.esSlug} data-reveal="up">
                <Link href={href(lang, `/guias/${g.esSlug}`)} data-cursor={dict(lang).cursorRead} className="font-display text-title leading-[1.05] decoration-1 underline-offset-[6px] hover:underline">{g.title}</Link>
              </li>
            ))}
          </ul>
        </div>
      </section>
    </article>
  );
}
