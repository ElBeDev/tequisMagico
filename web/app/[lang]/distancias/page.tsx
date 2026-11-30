import type { Metadata } from 'next';
import Link from 'next/link';
import { alternates, href, langOf, type Lang } from '@/lib/i18n';
import { CITY_KEYS, DESTINATIONS, driveTime, type Destination } from '@/lib/distancias';
import { JsonLd } from '@/components/Cards';
import { PageIntro } from '@/components/Section';
import { AFFILIATE_NOTE } from '@/components/OutLinks';
import { Faq, InfoSections, faqJsonLd, type InfoSection } from '@/components/InfoSections';

// Distancias desde Tequis a ~35 destinos. Existe por la cola larga de "distancia / cuántas horas /
// cómo llegar de tequisquiapan a…" (docs/web/busquedas-transporte-2026-11.md, grupo 5). Los datos
// están en lib/distancias.ts (OSRM, 29 nov 2026); las preguntas frecuentes se arman con esos mismos
// números para no escribir cifras a mano. Dinero: tours a los destinos (GetYourGuide, Civitatis) y
// renta de autos (Discover Cars).

export async function generateMetadata({ params }: PageProps<'/[lang]/distancias'>): Promise<Metadata> {
  const lang = langOf(await params);
  return lang === 'en'
    ? {
        title: 'Distances from Tequisquiapan: drive times to Bernal, San Miguel, Tolantongo and more',
        description: 'How far Tequisquiapan is from the Peña de Bernal, the wineries, Querétaro, San Miguel de Allende, the Sierra Gorda, Tolantongo, Mexico City and 30 other places, by car and by bus.',
        alternates: alternates(lang, '/distancias'),
      }
    : {
        title: 'Distancias desde Tequisquiapan: kilómetros y horas a Bernal, San Miguel, Tolantongo y más',
        description: 'A qué distancia está Tequisquiapan de la Peña de Bernal, los viñedos, Querétaro, San Miguel de Allende, la Sierra Gorda, Tolantongo, la CDMX y otros 30 lugares, en auto y en autobús.',
        alternates: alternates(lang, '/distancias'),
      };
}

const groupOf = (d: Destination) => (CITY_KEYS.has(d.key) ? 'ciudades' : d.min < 60 ? 'cerca' : d.min <= 130 ? 'un-dia' : 'lejos');
const byKey = new Map(DESTINATIONS.map((d) => [d.key, d]));

const C = {
  es: {
    title: 'Distancias desde Tequis',
    lead: 'Cuánto se hace en auto a los viñedos, la Peña de Bernal, los Pueblos Mágicos de alrededor y las ciudades, y si se puede llegar en autobús.',
    method: 'Kilómetros y tiempos calculados con OpenStreetMap desde la parroquia de Tequis, en auto y sin tráfico, el 29 de noviembre de 2026: en la práctica se tarda un poco más, y en la sierra bastante más. Los cambios de autobús salen de los buscadores de rutas: confirma los horarios antes de salir.',
    groups: { cerca: 'A menos de una hora', 'un-dia': 'De una a dos horas', lejos: 'Más de dos horas', ciudades: 'Ciudades' } as Record<string, string>,
    head: ['Destino', 'Km', 'En auto', 'Sin auto'],
    more: 'Más',
    sections: [
      {
        id: 'hidalgo',
        title: 'Del otro lado, en Hidalgo',
        paragraphs: [
          'Tequis está cerca de la frontera con Hidalgo: Huichapan y Tecozautla, los dos Pueblos Mágicos (desde 2012 y 2015), quedan a menos de una hora.',
          'El balneario El Géiser, en Tecozautla, cerró a fines de septiembre o principios de octubre de 2026 y al 29 de noviembre no había anunciado cuándo reabre. En el mismo municipio siguen abiertos otros balnearios de aguas termales.',
          'Las Grutas de Tolantongo son cuevas de las que sale agua termal al río, con pozas. En 2026 la entrada costaba 230 pesos por persona y por día (la mitad con INAPAM), solo en efectivo, y el boleto vale de 7 de la mañana a 8 de la noche. Sin auto se llega a Ixmiquilpan y de ahí en la camioneta del parque, que sale del estacionamiento de San Antonio.',
          'En Ixmiquilpan, el ex convento de San Miguel Arcángel tiene murales pintados hacia 1572. Zimapán es Pueblo Mágico desde 2018.',
        ],
        links: [
          { key: 'gyg-qro-tolantongo', platform: 'getyourguide', label: 'Tour a Tolantongo desde Querétaro' },
          { key: 'civitatis-qro-tolantongo', platform: 'civitatis', label: 'Otro, con recogida en tu hotel de Querétaro' },
        ],
      },
      {
        id: 'tzibanza',
        title: 'La isla Tzibanzá',
        paragraphs: [
          'Un campamento con 12 cabañas en una isla de la presa Zimapán, en el municipio de Cadereyta, que lleva una cooperativa del lugar. Hay que reservar con un mes de anticipación, y la reservación incluye el cruce en lancha. En 2026 costaba unos 2,050 pesos por persona por noche.',
        ],
      },
      {
        id: 'sin-auto',
        title: 'Sin auto',
        paragraphs: [
          'Para casi todo hay que cambiar de autobús en San Juan del Río, Querétaro o Ezequiel Montes; en [moverse en Tequis](/moverse) están las camionetas y la terminal.',
          'La otra forma es un tour de un día: los de Bernal salen del pueblo, y los de San Miguel, Tolantongo y la Sierra Gorda salen de Querétaro. Todos están en [tours desde Tequis](/tours).',
        ],
        links: [
          { key: 'civitatis-tequis-bernal-freixenet', platform: 'civitatis', label: 'Tour a Bernal desde Tequis' },
          { key: 'gyg-qro-san-miguel', platform: 'getyourguide', label: 'San Miguel, Dolores y Atotonilco desde Querétaro' },
          { key: 'civitatis-qro-sierra-gorda', platform: 'civitatis', label: 'Sierra Gorda desde Querétaro' },
        ],
      },
      {
        id: 'renta',
        title: 'Con auto rentado',
        paragraphs: [
          'En el pueblo no encontramos arrendadoras. Lo más cercano es el aeropuerto de Querétaro, a unos 40 minutos.',
        ],
        links: [
          { key: 'discovercars-qro', platform: 'discovercars', label: 'Renta un auto en el aeropuerto de Querétaro' },
          { key: 'discovercars-mex', platform: 'discovercars', label: 'O en el aeropuerto de la CDMX' },
          { key: 'expedia-autos-qro', platform: 'expedia', label: 'O compara autos en Expedia' },
        ],
      },
    ] as InfoSection[],
    faqTitle: 'Preguntas frecuentes',
    faq: (d: (k: string) => Destination) => [
      { q: '¿Qué tan lejos está Tequisquiapan de la Peña de Bernal?', a: `Unos ${Math.round(d('bernal').km)} km, unos ${driveTime(d('bernal').min)} en auto. Sin auto, se cambia de camioneta en Ezequiel Montes.` },
      { q: '¿Cuántas horas son de Tequisquiapan a la Ciudad de México?', a: `Unos ${Math.round(d('cdmx').km)} km hasta la Central del Norte, unas ${driveTime(d('cdmx').min)} en auto sin tráfico. En el autobús directo ETN, unas 3 horas.` },
      { q: '¿Qué tan lejos está San Miguel de Allende de Tequisquiapan?', a: `Unos ${Math.round(d('san-miguel-de-allende').km)} km, unas ${driveTime(d('san-miguel-de-allende').min)} en auto. Sin auto, se cambia de autobús en Querétaro.` },
      { q: '¿Qué tan lejos están las Grutas de Tolantongo?', a: `Unos ${Math.round(d('tolantongo').km)} km, unas ${driveTime(d('tolantongo').min)} en auto. Hay tours de un día desde Querétaro.` },
      { q: '¿Qué tan lejos está Querétaro de Tequisquiapan?', a: `Unos ${Math.round(d('queretaro').km)} km del centro de Querétaro, una hora en auto. El autobús Flecha Azul tarda alrededor de una hora y cuarto.` },
    ],
  },
  en: {
    title: 'Distances from Tequis',
    lead: 'How long it takes by car to the wineries, the Peña de Bernal, the Pueblos Mágicos around town and the big cities, and whether you can get there by bus.',
    method: 'Distances and times calculated with OpenStreetMap from the Tequis parish church, by car and without traffic, on November 29, 2026: in practice it takes a bit longer, and in the mountains a lot longer. Bus changes come from route planners: check times before you go.',
    groups: { cerca: 'Under an hour', 'un-dia': 'One to two hours', lejos: 'More than two hours', ciudades: 'Cities' } as Record<string, string>,
    head: ['Destination', 'Km', 'By car', 'Without a car'],
    more: 'More',
    sections: [
      {
        id: 'hidalgo',
        title: 'Across the line, in Hidalgo',
        paragraphs: [
          'Tequis is close to the Hidalgo state line: Huichapan and Tecozautla, both Pueblos Mágicos (since 2012 and 2015), are less than an hour away.',
          'The El Géiser hot-spring park in Tecozautla closed in late September or early October 2026, and as of November 29 it hadn’t announced a reopening date. Other hot-spring parks in the same municipality are still open.',
          'The Tolantongo caves pour hot spring water into the river, with pools along it. In 2026 entry cost 230 pesos per person per day (half price with an INAPAM senior card), cash only, and the ticket is valid from 7 a.m. to 8 p.m. Without a car, go to Ixmiquilpan and take the park’s van, which leaves from the San Antonio parking lot.',
          'In Ixmiquilpan, the former convent of San Miguel Arcángel has murals painted around 1572. Zimapán has been a Pueblo Mágico since 2018.',
        ],
        links: [
          { key: 'gyg-qro-tolantongo', platform: 'getyourguide', label: 'Tolantongo tour from Querétaro' },
          { key: 'civitatis-qro-tolantongo-en', platform: 'civitatis', label: 'Another, with pickup at your Querétaro hotel' },
        ],
      },
      {
        id: 'tzibanza',
        title: 'Tzibanzá island',
        paragraphs: [
          'A camp with 12 cabins on an island in the Zimapán reservoir, in the municipality of Cadereyta, run by a local cooperative. Book about a month ahead; the reservation includes the boat crossing. In 2026 it cost about 2,050 pesos per person per night.',
        ],
      },
      {
        id: 'sin-auto',
        title: 'Without a car',
        paragraphs: [
          'For almost everything you change buses in San Juan del Río, Querétaro or Ezequiel Montes; the vans and the bus terminal are in [getting around Tequis](/moverse).',
          'The other way is a day tour: the Bernal ones leave from town, and those to San Miguel, Tolantongo and the Sierra Gorda leave from Querétaro. They’re all in [tours from Tequis](/tours).',
        ],
        links: [
          { key: 'civitatis-tequis-bernal-freixenet-en', platform: 'civitatis', label: 'Bernal tour from Tequis' },
          { key: 'gyg-qro-san-miguel', platform: 'getyourguide', label: 'San Miguel, Dolores and Atotonilco from Querétaro' },
          { key: 'civitatis-qro-sierra-gorda-en', platform: 'civitatis', label: 'Sierra Gorda from Querétaro' },
        ],
      },
      {
        id: 'renta',
        title: 'With a rental car',
        paragraphs: [
          'We didn’t find rental agencies in town. The closest is Querétaro airport, about 40 minutes away.',
        ],
        links: [
          { key: 'discovercars-qro', platform: 'discovercars', label: 'Rent a car at Querétaro airport' },
          { key: 'discovercars-mex', platform: 'discovercars', label: 'Or at Mexico City airport' },
          { key: 'expedia-autos-qro', platform: 'expedia', label: 'Or compare cars on Expedia' },
        ],
      },
    ] as InfoSection[],
    faqTitle: 'FAQ',
    faq: (d: (k: string) => Destination) => [
      { q: 'How far is Tequisquiapan from the Peña de Bernal?', a: `About ${Math.round(d('bernal').km)} km, about ${driveTime(d('bernal').min)} by car. Without a car, change vans in Ezequiel Montes.` },
      { q: 'How many hours is Tequisquiapan from Mexico City?', a: `About ${Math.round(d('cdmx').km)} km to the Central del Norte bus station, about ${driveTime(d('cdmx').min)} by car without traffic. On the direct ETN bus, about 3 hours.` },
      { q: 'How far is San Miguel de Allende from Tequisquiapan?', a: `About ${Math.round(d('san-miguel-de-allende').km)} km, about ${driveTime(d('san-miguel-de-allende').min)} by car. Without a car, change buses in Querétaro.` },
      { q: 'How far are the Tolantongo caves?', a: `About ${Math.round(d('tolantongo').km)} km, about ${driveTime(d('tolantongo').min)} by car. There are day tours from Querétaro.` },
      { q: 'How far is Querétaro from Tequisquiapan?', a: `About ${Math.round(d('queretaro').km)} km to downtown Querétaro, an hour by car. The Flecha Azul bus takes about an hour and a quarter.` },
    ],
  },
};

export default async function DistanciasPage({ params }: PageProps<'/[lang]/distancias'>) {
  const lang = langOf(await params);
  const c = C[lang];
  const faq = c.faq((k) => byKey.get(k)!);
  const groups = ['cerca', 'un-dia', 'lejos', 'ciudades'].map((id) => ({ id, title: c.groups[id], rows: DESTINATIONS.filter((d) => groupOf(d) === id).sort((a, b) => a.min - b.min) }));

  return (
    <>
      <JsonLd data={faqJsonLd(faq)} />
      <PageIntro title={c.title} lead={c.lead}>
        <p className="meta mt-6 max-w-[60ch] text-muted">{c.method}</p>
        <p className="meta mt-2 max-w-[60ch] text-muted">{AFFILIATE_NOTE[lang]}</p>
      </PageIntro>

      {groups.map((g, gi) => (
        <section key={g.id} id={g.id} className={`frame scroll-mt-28 ${gi === 0 ? '' : 'mt-24'}`}>
          <h2 data-split="lines" className="heading max-w-[18ch]">{g.title}</h2>
          <div className="mt-10 overflow-x-auto">
            <table className="w-full min-w-[640px] text-left">
              <thead className="meta text-muted">
                <tr>
                  {c.head.map((h) => (
                    <th key={h} className="pb-3 pr-6 font-normal">{h}</th>
                  ))}
                  <th className="pb-3 pr-3 text-right font-normal">{c.more}</th>
                </tr>
              </thead>
              <tbody>
                {g.rows.map((d) => (
                  <tr key={d.key} id={`d-${d.key}`} className="odd:bg-surface">
                    <td className="py-3 pl-3 pr-6">
                      <span className="font-medium">{d.name}</span> <span className="meta text-muted">{d.state}</span>
                      {d.note && <span className="meta block text-green">{d.note[lang]}</span>}
                    </td>
                    <td className="py-3 pr-6 tabular-nums">{Math.round(d.km)}</td>
                    <td className="py-3 pr-6 whitespace-nowrap">{driveTime(d.min)}</td>
                    <td className="py-3 pr-6">{d.bus[lang]}</td>
                    <td className="py-3 pr-3 text-right">
                      {d.more && (
                        d.more.startsWith('#')
                          ? <a href={d.more} className="meta underline decoration-1 underline-offset-4 hover:decoration-2">{c.more}</a>
                          : <Link href={href(lang, d.more)} className="meta underline decoration-1 underline-offset-4 hover:decoration-2">{c.more}</Link>
                      )}
                    </td>
                  </tr>
                ))}
              </tbody>
            </table>
          </div>
        </section>
      ))}

      <InfoSections sections={c.sections} src="distancias" lang={lang} />

      <section className="frame mt-28 grid grid-cols-1 gap-12 lg:grid-cols-2">
        <Faq title={c.faqTitle} faq={faq} />
      </section>
    </>
  );
}

