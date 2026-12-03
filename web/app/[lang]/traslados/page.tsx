import type { Metadata } from 'next';
import Link from 'next/link';
import { alternates, href, langOf, type Lang } from '@/lib/i18n';
import { linkHref, linkRel, type OutLink } from '@/lib/go';
import { JsonLd } from '@/components/Cards';
import { PageIntro } from '@/components/Section';

// Traslados de la CDMX (y de los aeropuertos) a Tequisquiapan. Existe por las búsquedas en inglés de
// "shuttle / transfer / pickup from Mexico City to Tequisquiapan" (Search Console, oct–nov 2026: 290
// apariciones en la posición 53–90, sin página dedicada): docs/web/busquedas-transporte-2026-11.md.
// Datos: docs/datos/investigacion-transporte-2026-11.md (ETN, AIQ, Uber, SICT; nov 2026). Las cifras
// van fechadas porque cambian. Cada forma de llegar lleva su enlace por /go/x/<clave> (se mide y lleva
// el afiliado cuando lo hay; tabla affiliate_links del panel). No se nombra a operadores sin programa
// ni reseñas suficientes (la nota de la investigación lo pide).

export async function generateMetadata({ params }: PageProps<'/[lang]/traslados'>): Promise<Metadata> {
  const lang = langOf(await params);
  return lang === 'en'
    ? {
        // Con las palabras que busca la gente: shuttle, pickup, drop-off, round trip (Search Console, 2 dic 2026).
        title: 'Mexico City to Tequisquiapan shuttle: private transfer, pickup and drop-off',
        description: 'Door-to-door shuttle and private transfer from Mexico City or its airport to Tequisquiapan, one way or round trip, plus the Querétaro airport taxi, a rental car and the direct ETN bus, with 2026 prices.',
        alternates: alternates(lang, '/traslados'),
      }
    : {
        title: 'Traslado de la CDMX a Tequisquiapan: privado, taxi del aeropuerto y autobús',
        description: 'Cómo ir de la CDMX o de su aeropuerto a Tequisquiapan: traslado privado puerta a puerta, taxi del aeropuerto de Querétaro, renta de auto y el autobús directo ETN, con tiempos y precios de 2026.',
        alternates: alternates(lang, '/traslados'),
      };
}

type Option = { title: string; key: string; lines: string[]; links: OutLink[] };

const COPY: Record<Lang, {
  title: string;
  lead: string;
  options: Option[];
  tableTitle: string;
  table: { head: string[]; rows: string[][] };
  backTitle: string;
  back: string;
  more: string;
  moreLink: string;
  note: string;
  faqTitle: string;
  faq: { q: string; a: string }[];
}> = {
  es: {
    title: 'Traslados a Tequisquiapan',
    lead: 'Cómo llegar de la Ciudad de México o de su aeropuerto: traslado privado, taxi desde el aeropuerto de Querétaro, auto rentado o autobús directo.',
    options: [
      {
        title: 'Traslado privado desde la CDMX',
        key: '2 h 30 min · puerta a puerta',
        lines: [
          'Un chofer te recoge en tu hotel o en el aeropuerto de la CDMX (AICM) y te deja en tu hotel en Tequis. Son unos 180 km por la autopista México–Querétaro.',
          'Se cobra por vehículo, no por persona: en noviembre de 2026, el sedán sencillo desde el aeropuerto costaba de unos 215 a 300 dólares según la empresa. Pide siempre el precio total, con casetas y tiempo de espera.',
          'Sencillo o redondo: las mismas empresas te recogen en Tequis para regresar a la CDMX o al aeropuerto.',
          'Conviene para grupos, familias con maletas o si llegas de noche.',
        ],
        links: [
          { key: 'booking-taxi', platform: 'booking', label: 'Reserva con precio fijo desde el aeropuerto' },
          { key: 'suntransfers-aicm-tequis', platform: 'suntransfers', label: 'Pide una cotización a Suntransfers' },
        ],
      },
      {
        title: 'Volando a Querétaro (AIQ)',
        key: '40 min al pueblo',
        lines: [
          'Es el aeropuerto más cercano: unos 36 km y 40 minutos por la carretera estatal 200.',
          'Taxi autorizado del aeropuerto: (442) 314 2148. Uber también funciona: en 2026 el viaje promedio rondaba los 470 pesos, sin precio fijo.',
          'Ningún autobús va directo del aeropuerto a Tequis.',
        ],
        links: [
          { key: 'booking-taxi', platform: 'booking', label: 'Reserva un taxi con precio fijo' },
          { key: 'discovercars-qro', platform: 'discovercars', label: 'Renta un auto en el aeropuerto de Querétaro' },
          { key: 'expedia-autos-qro', platform: 'expedia', label: 'O compara autos en Expedia' },
        ],
      },
      {
        title: 'Auto rentado desde la CDMX',
        key: '2 h 30 min a 3 h',
        lines: [
          'Autopista México–Querétaro (57D) hasta San Juan del Río y de ahí la federal 120 a Tequis (20 km). Unos 175 km.',
          'Dos casetas, Tepotzotlán y Palmillas: 226 pesos en auto en 2026. Si el GPS te manda por el Circuito Exterior Mexiquense, son cuatro.',
          'Rentar en el aeropuerto te ahorra cruzar la ciudad de vuelta.',
        ],
        links: [
          { key: 'discovercars-mex', platform: 'discovercars', label: 'Renta un auto en el aeropuerto de la CDMX' },
          { key: 'discovercars-nlu', platform: 'discovercars', label: 'Renta un auto en el AIFA' },
          { key: 'expedia-autos-mex', platform: 'expedia', label: 'O compara autos en Expedia' },
        ],
      },
      {
        title: 'Autobús directo ETN',
        key: '3 h · desde $420',
        lines: [
          'La única línea directa sale de la Central de Autobuses del Norte, con varias salidas al día. En 2026 el boleto costaba desde unos 420 pesos comprado con anticipación.',
          'Del aeropuerto de la CDMX no hay autobús directo: Primera Plus va a Querétaro y a San Juan del Río, y de ahí sigues en ETN o en taxi.',
          'Llega a la terminal de Tequis, a 1.3 km de la parroquia.',
        ],
        links: [{ key: 'etn-tequis', platform: 'etn', label: 'Horarios y boletos en ETN' }],
      },
    ],
    tableTitle: 'Las opciones de un vistazo',
    table: {
      head: ['Cómo', 'Desde', 'Tiempo', 'Precio (2026)'],
      rows: [
        ['Traslado privado', 'Hotel o aeropuerto de la CDMX', '~2 h 30 min', '~US$215 a 300 por vehículo'],
        ['Taxi o Uber', 'Aeropuerto de Querétaro', '~40 min', 'Uber ~$470 promedio'],
        ['Auto rentado', 'CDMX', '2 h 30 min a 3 h', '$226 de casetas + renta'],
        ['Autobús ETN', 'Central del Norte (CDMX)', '~3 h', 'desde ~$420'],
      ],
    },
    backTitle: 'De regreso a la CDMX',
    back: 'Las mismas opciones al revés: el traslado privado se puede reservar ida y vuelta, y el autobús ETN sale de la misma terminal de Tequis.',
    more: 'Más sobre cómo llegar, cuándo ir y qué saber antes de salir:',
    moreLink: 'la guía práctica',
    note: 'Tiempos y precios cambian; confírmalos al reservar.',
    faqTitle: 'Preguntas frecuentes',
    faq: [
      { q: '¿Hay shuttle o traslado de la CDMX a Tequisquiapan?', a: 'Sí, en traslado privado puerta a puerta desde tu hotel o el aeropuerto de la CDMX, cobrado por vehículo. En noviembre de 2026, de unos 215 a 300 dólares el sencillo en sedán.' },
      { q: '¿Hay autobús del aeropuerto de la CDMX a Tequisquiapan?', a: 'No directo. Primera Plus va del aeropuerto a Querétaro y a San Juan del Río, y de ahí se sigue en ETN o en taxi.' },
      { q: '¿Cuál es el aeropuerto más cercano a Tequisquiapan?', a: 'El de Querétaro (AIQ), a unos 40 minutos en taxi o Uber.' },
      { q: '¿Cuánto tarda el viaje de la CDMX a Tequisquiapan?', a: 'Unas 2 h 30 min a 3 horas en auto o traslado, y unas 3 horas en el autobús directo ETN.' },
    ],
  },
  en: {
    title: 'Transfers to Tequisquiapan',
    lead: 'From Mexico City or its airport, and back: private shuttle with pickup and drop-off, Querétaro airport taxi, rental car or the direct bus.',
    options: [
      {
        title: 'Private transfer from Mexico City',
        key: '2.5 h · door to door',
        lines: [
          'A driver picks you up at your hotel or at Mexico City airport (MEX) and drops you at your hotel in Tequis. It’s about 180 km on the Mexico–Querétaro toll road.',
          'Priced per vehicle, not per person: in November 2026, a one-way sedan from the airport cost about US$215 to 300 depending on the company. Always ask for the total price, with tolls and waiting time.',
          'One way or round trip: the same companies pick you up in Tequis for the drive back to Mexico City or the airport.',
          'Best for groups, families with luggage or late arrivals.',
        ],
        links: [
          { key: 'booking-taxi', platform: 'booking', label: 'Book a fixed-price ride from the airport' },
          { key: 'suntransfers-aicm-tequis', platform: 'suntransfers', label: 'Ask Suntransfers for a quote' },
        ],
      },
      {
        title: 'Flying into Querétaro (QRO)',
        key: '40 min to town',
        lines: [
          'The closest airport: about 36 km and 40 minutes on State Highway 200.',
          'Authorized airport taxi: +52 442 314 2148. Uber works too: in 2026 the average ride was around 470 pesos, not a fixed price.',
          'No bus runs from the airport straight to Tequis.',
        ],
        links: [
          { key: 'booking-taxi', platform: 'booking', label: 'Book a fixed-price airport taxi' },
          { key: 'discovercars-qro', platform: 'discovercars', label: 'Rent a car at Querétaro airport' },
          { key: 'expedia-autos-qro', platform: 'expedia', label: 'Or compare cars on Expedia' },
        ],
      },
      {
        title: 'Rental car from Mexico City',
        key: '2.5 to 3 h',
        lines: [
          'Mexico–Querétaro toll road (57D) to San Juan del Río, then Highway 120 to Tequis (20 km). About 175 km.',
          'Two tolls, Tepotzotlán and Palmillas: 226 pesos for a car in 2026. If your GPS routes you over the Circuito Exterior Mexiquense, you’ll pay four.',
          'Renting at the airport saves you crossing the city again.',
        ],
        links: [
          { key: 'discovercars-mex', platform: 'discovercars', label: 'Rent a car at Mexico City airport' },
          { key: 'discovercars-nlu', platform: 'discovercars', label: 'Rent a car at AIFA airport' },
          { key: 'expedia-autos-mex', platform: 'expedia', label: 'Or compare cars on Expedia' },
        ],
      },
      {
        title: 'Direct ETN bus',
        key: '3 h · from MX$420',
        lines: [
          'The only direct line leaves from Mexico City’s Central del Norte bus station, several times a day. In 2026 tickets started at around 420 pesos booked early.',
          'There’s no direct bus from Mexico City airport: Primera Plus goes to Querétaro and San Juan del Río, where you continue by ETN or taxi.',
          'It arrives at the Tequis bus terminal, 1.3 km from the main church.',
        ],
        links: [{ key: 'etn-tequis-en', platform: 'etn', label: 'ETN times and tickets' }],
      },
    ],
    tableTitle: 'Your options at a glance',
    table: {
      head: ['How', 'From', 'Time', 'Price (2026)'],
      rows: [
        ['Private transfer', 'Mexico City hotel or airport', '~2.5 h', '~US$215–300 per vehicle'],
        ['Taxi or Uber', 'Querétaro airport', '~40 min', 'Uber ~MX$470 average'],
        ['Rental car', 'Mexico City', '2.5 to 3 h', 'MX$226 tolls + rental'],
        ['ETN bus', 'Central del Norte (Mexico City)', '~3 h', 'from ~MX$420'],
      ],
    },
    backTitle: 'Back to Mexico City',
    back: 'The same options in reverse: private transfers can be booked round trip, and the ETN bus leaves from the same Tequis terminal.',
    more: 'More on getting there, when to go and what to know before you leave:',
    moreLink: 'travel tips',
    note: 'Times and prices change; check them when you book.',
    faqTitle: 'FAQ',
    faq: [
      { q: 'Is there a shuttle from Mexico City to Tequisquiapan?', a: 'Yes, as a private door-to-door transfer from your hotel or Mexico City airport, priced per vehicle. In November 2026, about US$215 to 300 one way by sedan.' },
      { q: 'Is there a bus from Mexico City airport to Tequisquiapan?', a: 'Not direct. Primera Plus goes from the airport to Querétaro and San Juan del Río, where you continue by ETN or taxi.' },
      { q: 'What is the closest airport to Tequisquiapan?', a: 'Querétaro (QRO), about 40 minutes away by taxi or Uber.' },
      { q: 'How long is the trip from Mexico City to Tequisquiapan?', a: 'About 2.5 to 3 hours by car or transfer, and about 3 hours on the direct ETN bus.' },
    ],
  },
};

export default async function TrasladosPage({ params }: PageProps<'/[lang]/traslados'>) {
  const lang = langOf(await params);
  const c = COPY[lang];
  const faqJsonLd = {
    '@context': 'https://schema.org',
    '@type': 'FAQPage',
    mainEntity: c.faq.map((f) => ({ '@type': 'Question', name: f.q, acceptedAnswer: { '@type': 'Answer', text: f.a } })),
  };

  return (
    <>
      <JsonLd data={faqJsonLd} />
      <PageIntro title={c.title} lead={c.lead} />

      <section className="frame">
        <div className="grid grid-cols-1 gap-4 md:grid-cols-2">
          {c.options.map((o) => (
            <div key={o.title} data-reveal="up" className="flex flex-col bg-surface p-8">
              <h2 className="font-display text-lead leading-tight tracking-[-0.01em]">{o.title}</h2>
              <p className="mt-3 font-display text-title leading-none tracking-[-0.02em] text-green">{o.key}</p>
              <ul className="mt-6 space-y-3">
                {o.lines.map((l) => (
                  <li key={l}>{l}</li>
                ))}
              </ul>
              <div className="mt-auto flex flex-col items-start gap-3 pt-8">
                {o.links.map((l, i) => (
                  // Sin rel="noreferrer": CJ revisa el origen de cada clic (lib/go.ts).
                  <a
                    key={l.key}
                    href={linkHref(l.key, 'traslados', lang)}
                    target="_blank"
                    rel={linkRel(l.platform)}
                    className={i === 0 ? 'btn' : 'font-medium underline decoration-1 underline-offset-4 hover:decoration-2'}
                  >
                    {l.label}
                  </a>
                ))}
              </div>
            </div>
          ))}
        </div>
        <p className="meta mt-6 text-muted">{c.note}</p>
      </section>

      <section className="frame mt-28">
        <h2 data-split="lines" className="heading max-w-[18ch]">{c.tableTitle}</h2>
        <div className="mt-10 overflow-x-auto">
          <table className="w-full min-w-[560px] text-left">
            <thead className="meta text-muted">
              <tr>
                {c.table.head.map((h) => (
                  <th key={h} className="pb-3 pr-6 font-normal">{h}</th>
                ))}
              </tr>
            </thead>
            <tbody>
              {c.table.rows.map((r) => (
                <tr key={r[0]} className="odd:bg-surface">
                  {r.map((cell, i) => (
                    <td key={i} className={`py-3 pr-6 ${i === 0 ? 'pl-3 font-medium' : ''}`}>{cell}</td>
                  ))}
                </tr>
              ))}
            </tbody>
          </table>
        </div>
      </section>

      <section className="frame mt-28 grid grid-cols-1 gap-12 lg:grid-cols-2">
        <div>
          <h2 data-split="lines" className="heading max-w-[14ch]">{c.backTitle}</h2>
          <p data-reveal="up" className="mt-6 max-w-[52ch] text-lead leading-snug">{c.back}</p>
          <p data-reveal="up" className="mt-6 max-w-[52ch]">
            {c.more}{' '}
            <Link href={href(lang, '/guia-practica')} className="underline decoration-1 underline-offset-4 hover:decoration-2">{c.moreLink}</Link>.
          </p>
        </div>
        <div>
          <h2 data-split="lines" className="heading max-w-[14ch]">{c.faqTitle}</h2>
          <dl className="mt-8 space-y-6">
            {c.faq.map((f) => (
              <div key={f.q}>
                <dt className="font-medium">{f.q}</dt>
                <dd className="mt-1 text-muted">{f.a}</dd>
              </div>
            ))}
          </dl>
        </div>
      </section>
    </>
  );
}
