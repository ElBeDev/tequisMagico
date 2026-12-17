import type { Metadata } from 'next';
import Link from 'next/link';
import { alternates, href, langOf, type Lang } from '@/lib/i18n';
import { linkHref, linkRel, type OutLink } from '@/lib/go';
import { JsonLd } from '@/components/Cards';
import { PageIntro } from '@/components/Section';

// Traslados de la CDMX (y de los aeropuertos) a Tequisquiapan. Existe por las búsquedas en inglés de
// "shuttle / transfer / pickup from Mexico City to Tequisquiapan" (Search Console, oct–nov 2026: 290
// apariciones en la posición 53–90, sin página dedicada): docs/web/busquedas-transporte-2026-11.md.
// Datos: docs/datos/investigacion-transporte-2026-11.md (ETN, AIQ, Uber, SICT, tarifas por vehículo de
// la sección 3; nov 2026). En dic 2026 se agregó el regreso (Tequis → CDMX o aeropuerto), que era la
// búsqueda más grande, y la tabla por vehículo para las de "van service". Las cifras
// van fechadas porque cambian. Cada forma de llegar lleva su enlace por /go/x/<clave> (se mide y lleva
// el afiliado cuando lo hay; tabla affiliate_links del panel). No se nombra a operadores sin programa
// ni reseñas suficientes (la nota de la investigación lo pide).

export async function generateMetadata({ params }: PageProps<'/[lang]/traslados'>): Promise<Metadata> {
  const lang = langOf(await params);
  return lang === 'en'
    ? {
        // Con las palabras que busca la gente: shuttle, door to door, round trip, pickup, drop-off, van, y
        // en las dos direcciones. En dic 2026 la búsqueda más grande era al revés: "door to door shuttle from
        // tequisquiapan to mexico city" (Search Console, 18 nov – 16 dic 2026).
        title: 'Tequisquiapan to Mexico City shuttle and back: door to door, round trip, van',
        description: 'Door-to-door shuttle between Mexico City (hotel or airport) and Tequisquiapan, both ways: pickup at your hotel, drop-off at MEX or AIFA, round trip, prices per vehicle from sedan to an 18-seat van, plus the direct ETN bus.',
        alternates: alternates(lang, '/traslados'),
      }
    : {
        title: 'Traslado CDMX–Tequisquiapan, ida y vuelta: puerta a puerta, van y autobús',
        description: 'Traslado puerta a puerta entre la CDMX (hotel o aeropuerto) y Tequisquiapan en las dos direcciones: precios por vehículo, de sedán a van de 18 personas, viaje redondo, regreso al AICM o al AIFA y el autobús directo ETN.',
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
  back: { title: string; lead: string; key: string; lines: string[]; links: OutLink[] };
  vehicles: { title: string; lead: string; head: string[]; rows: string[][]; note: string };
  more: string;
  moreLink: string;
  note: string;
  faqTitle: string;
  faq: { q: string; a: string }[];
}> = {
  es: {
    title: 'Traslados CDMX–Tequis',
    lead: 'De ida y de regreso: traslado puerta a puerta desde tu hotel o el aeropuerto, van para grupos, taxi desde el aeropuerto de Querétaro, auto rentado o autobús directo.',
    options: [
      {
        title: 'Traslado privado desde la CDMX',
        key: '2 h 30 min · puerta a puerta',
        lines: [
          'Un chofer te recoge en tu hotel o en el aeropuerto de la CDMX (AICM) y te deja en tu hotel en Tequis. Son unos 180 km por la autopista México–Querétaro.',
          'Se cobra por vehículo, no por persona: en noviembre de 2026, el sedán sencillo desde el aeropuerto costaba de unos 215 a 300 dólares según la empresa. Pide siempre el precio total, con casetas y tiempo de espera.',
          'Sencillo o redondo: las mismas empresas te recogen en Tequis para regresar a la CDMX o al aeropuerto.',
          'Para grupos hay vans de 9 a 18 lugares, que cuestan poco más que un sedán (ver los precios por vehículo abajo).',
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
        ['Van para grupos', 'Hotel o aeropuerto de la CDMX', '~2 h 30 min', '~US$390 a 440 por van (9 a 18 personas)'],
        ['Taxi o Uber', 'Aeropuerto de Querétaro', '~40 min', 'Uber ~$470 promedio'],
        ['Auto rentado', 'CDMX', '2 h 30 min a 3 h', '$226 de casetas + renta'],
        ['Autobús ETN', 'Central del Norte (CDMX)', '~3 h', 'desde ~$420'],
      ],
    },
    back: {
      title: 'De Tequis a la CDMX',
      lead: 'El regreso es lo que más se busca. Un chofer te recoge en tu hotel en Tequis y te deja en tu hotel en la CDMX o directo en el aeropuerto.',
      key: '2 h 30 min a 3 h · puerta a puerta',
      lines: [
        'Te dejan en el AICM (terminal 1 o 2) o en el AIFA. Algunas empresas paran en San Juan del Río o en Tepotzotlán si se los pides.',
        'Si vas a tomar un vuelo, suma al camino el tráfico de entrada a la ciudad y el tiempo que pide la aerolínea para documentar.',
        'Viaje redondo: pide la ida y la vuelta en la misma cotización, con fecha y hora de cada tramo.',
        'Sin traslado: el autobús ETN sale de la terminal de Tequis a la Central del Norte, con varias salidas al día. Hay Uber en Tequis, pero puede tardar en llegar; con Uber Reserve lo programas con anticipación.',
      ],
      links: [
        { key: 'booking-taxi', platform: 'booking', label: 'Reserva un traslado con precio fijo' },
        { key: 'etn-tequis', platform: 'etn', label: 'Horarios del autobús ETN' },
      ],
    },
    vehicles: {
      title: 'Precios por vehículo',
      lead: 'El traslado privado se cobra por vehículo, no por persona: entre más sean, menos paga cada uno. Tarifas de viaje sencillo que publicaba en noviembre de 2026 una empresa de la CDMX, con gasolina y casetas incluidas.',
      head: ['Vehículo', 'Personas', 'Sencillo (US$)', 'Por persona, lleno'],
      rows: [
        ['Sedán', '3', '269', '~90'],
        ['SUV chica', '4', '339', '~85'],
        ['SUV mediana', '5', '369', '~74'],
        ['SUV de lujo', '6', '499', '~83'],
        ['Van', '9', '389', '~43'],
        ['Van', '12', '409', '~34'],
        ['Van', '18', '439', '~24'],
      ],
      note: 'Recoger en el aeropuerto puede costar aparte. Los precios cambian según la empresa y la fecha: pide siempre el total por escrito.',
    },
    more: 'Más sobre cómo llegar, cuándo ir y qué saber antes de salir:',
    moreLink: 'la guía práctica',
    note: 'Tiempos y precios cambian; confírmalos al reservar.',
    faqTitle: 'Preguntas frecuentes',
    faq: [
      { q: '¿Hay shuttle o traslado de la CDMX a Tequisquiapan?', a: 'Sí, en traslado privado puerta a puerta desde tu hotel o el aeropuerto de la CDMX, cobrado por vehículo. En noviembre de 2026, de unos 215 a 300 dólares el sencillo en sedán.' },
      { q: '¿Hay traslado de Tequisquiapan a la CDMX o al aeropuerto?', a: 'Sí: las mismas empresas te recogen en tu hotel en Tequis y te dejan en tu hotel en la CDMX, en el AICM o en el AIFA. Son de 2 h 30 min a 3 horas, más el tráfico de la ciudad.' },
      { q: '¿Se puede reservar el traslado redondo?', a: 'Sí. Pide la ida y la vuelta en la misma cotización, con fecha y hora de cada tramo, y el precio total con casetas y espera.' },
      { q: '¿Cuánto cuesta una van para un grupo?', a: 'En noviembre de 2026, una empresa de la CDMX cobraba unos 390 dólares por una van de 9 personas y unos 440 por una de 18, el sencillo, con casetas incluidas. Llena, sale en unos 25 dólares por persona.' },
      { q: '¿Hay autobús del aeropuerto de la CDMX a Tequisquiapan?', a: 'No directo. Primera Plus va del aeropuerto a Querétaro y a San Juan del Río, y de ahí se sigue en ETN o en taxi.' },
      { q: '¿Cuál es el aeropuerto más cercano a Tequisquiapan?', a: 'El de Querétaro (AIQ), a unos 40 minutos en taxi o Uber.' },
      { q: '¿Cuánto tarda el viaje de la CDMX a Tequisquiapan?', a: 'Unas 2 h 30 min a 3 horas en auto o traslado, y unas 3 horas en el autobús directo ETN.' },
    ],
  },
  en: {
    title: 'Tequis–Mexico City shuttle',
    lead: 'Both ways: door-to-door shuttle with pickup at your hotel or the airport, vans for groups, the Querétaro airport taxi, a rental car or the direct bus.',
    options: [
      {
        title: 'Private transfer from Mexico City',
        key: '2.5 h · door to door',
        lines: [
          'A driver picks you up at your hotel or at Mexico City airport (MEX) and drops you at your hotel in Tequis. It’s about 180 km on the Mexico–Querétaro toll road.',
          'Priced per vehicle, not per person: in November 2026, a one-way sedan from the airport cost about US$215 to 300 depending on the company. Always ask for the total price, with tolls and waiting time.',
          'One way or round trip: the same companies pick you up in Tequis for the drive back to Mexico City or the airport.',
          'For groups there are 9- to 18-seat vans that cost little more than a sedan (see prices per vehicle below).',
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
        ['Group van', 'Mexico City hotel or airport', '~2.5 h', '~US$390–440 per van (9 to 18 people)'],
        ['Taxi or Uber', 'Querétaro airport', '~40 min', 'Uber ~MX$470 average'],
        ['Rental car', 'Mexico City', '2.5 to 3 h', 'MX$226 tolls + rental'],
        ['ETN bus', 'Central del Norte (Mexico City)', '~3 h', 'from ~MX$420'],
      ],
    },
    back: {
      title: 'Tequisquiapan to Mexico City',
      lead: 'The drive back is what most people look for. A driver picks you up at your hotel in Tequis and drops you off at your hotel in Mexico City or right at the airport.',
      key: '2.5 to 3 h · door to door',
      lines: [
        'Drop-off at Mexico City airport (MEX, Terminal 1 or 2) or at AIFA (NLU). Some companies stop in San Juan del Río or Tepotzotlán on request.',
        'If you have a flight, add the city traffic on the way in and the check-in time your airline asks for.',
        'Round trip: ask for both legs in one quote, with the date and time of each.',
        'Without a transfer: the ETN bus leaves the Tequis terminal for Mexico City’s Central del Norte several times a day. Uber works in Tequis but can take a while to arrive; Uber Reserve lets you book ahead.',
      ],
      links: [
        { key: 'booking-taxi', platform: 'booking', label: 'Book a fixed-price ride' },
        { key: 'etn-tequis-en', platform: 'etn', label: 'ETN bus times' },
      ],
    },
    vehicles: {
      title: 'Prices per vehicle',
      lead: 'Private shuttles are priced per vehicle, not per person: the bigger the group, the less each pays. One-way rates a Mexico City company published in November 2026, gas and tolls included.',
      head: ['Vehicle', 'People', 'One way (US$)', 'Per person, full'],
      rows: [
        ['Sedan', '3', '269', '~90'],
        ['Small SUV', '4', '339', '~85'],
        ['Midsize SUV', '5', '369', '~74'],
        ['Luxury SUV', '6', '499', '~83'],
        ['Van', '9', '389', '~43'],
        ['Van', '12', '409', '~34'],
        ['Van', '18', '439', '~24'],
      ],
      note: 'Airport pickup may cost extra. Prices vary by company and date: always get the total in writing.',
    },
    more: 'More on getting there, when to go and what to know before you leave:',
    moreLink: 'travel tips',
    note: 'Times and prices change; check them when you book.',
    faqTitle: 'FAQ',
    faq: [
      { q: 'Is there a door-to-door shuttle from Mexico City to Tequisquiapan?', a: 'Yes, as a private door-to-door transfer with pickup at your hotel or Mexico City airport, priced per vehicle. In November 2026, about US$215 to 300 one way by sedan.' },
      { q: 'Is there a shuttle from Tequisquiapan to Mexico City or the airport?', a: 'Yes: the same companies pick you up at your hotel in Tequis and drop you off at your Mexico City hotel, at MEX or at AIFA. It takes 2.5 to 3 hours, plus city traffic.' },
      { q: 'Can I book a round-trip shuttle?', a: 'Yes. Ask for both legs in one quote, with the date and time of each, and the total price with tolls and waiting time.' },
      { q: 'How much is a van for a group?', a: 'In November 2026, a Mexico City company charged about US$390 for a 9-seat van and about US$440 for an 18-seat van, one way, tolls included. Full, that’s about US$24 per person.' },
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
          <h2 data-split="lines" className="heading max-w-[16ch]">{c.back.title}</h2>
          <p data-reveal="up" className="mt-6 max-w-[52ch] text-lead leading-snug">{c.back.lead}</p>
        </div>
        <div data-reveal="up" className="flex flex-col bg-surface p-8">
          <p className="font-display text-title leading-none tracking-[-0.02em] text-green">{c.back.key}</p>
          <ul className="mt-6 space-y-3">
            {c.back.lines.map((l) => (
              <li key={l}>{l}</li>
            ))}
          </ul>
          <div className="mt-auto flex flex-col items-start gap-3 pt-8">
            {c.back.links.map((l, i) => (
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
      </section>

      <section className="frame mt-28">
        <h2 data-split="lines" className="heading max-w-[18ch]">{c.vehicles.title}</h2>
        <p data-reveal="up" className="mt-6 max-w-[60ch] text-lead leading-snug">{c.vehicles.lead}</p>
        <div className="mt-10 overflow-x-auto">
          <table className="w-full min-w-[480px] text-left">
            <thead className="meta text-muted">
              <tr>
                {c.vehicles.head.map((h) => (
                  <th key={h} className="pb-3 pr-6 font-normal">{h}</th>
                ))}
              </tr>
            </thead>
            <tbody>
              {c.vehicles.rows.map((r) => (
                <tr key={r[0] + r[1]} className="odd:bg-surface">
                  {r.map((cell, i) => (
                    <td key={i} className={`py-3 pr-6 ${i === 0 ? 'pl-3 font-medium' : ''}`}>{cell}</td>
                  ))}
                </tr>
              ))}
            </tbody>
          </table>
        </div>
        <p className="meta mt-6 text-muted">{c.vehicles.note}</p>
      </section>

      <section className="frame mt-28 grid grid-cols-1 gap-12 lg:grid-cols-2">
        <div>
          <p data-reveal="up" className="max-w-[52ch] text-lead leading-snug">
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
