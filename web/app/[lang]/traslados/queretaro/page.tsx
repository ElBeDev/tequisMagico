import type { Metadata } from 'next';
import { alternates, langOf, type Lang } from '@/lib/i18n';
import { JsonLd } from '@/components/Cards';
import { PageIntro } from '@/components/Section';
import { AFFILIATE_NOTE } from '@/components/OutLinks';
import { Faq, InfoSections, faqJsonLd, type InfoSection } from '@/components/InfoSections';
import GuideText from '@/components/GuideText';

// Querétaro (ciudad y aeropuerto) ↔ Tequisquiapan. Existe por las búsquedas "camión a tequisquiapan
// desde querétaro", "último camión de tequisquiapan a querétaro", "cuánto cobra un taxi del
// aeropuerto de querétaro a tequisquiapan" (docs/web/busquedas-transporte-2026-11.md, grupo 2).
// Datos: docs/datos/investigacion-moverse-2026-11.md (29 nov 2026). Ninguna línea publica sus
// horarios: el último autobús sale de buscadores de rutas y se presenta como aproximado. El
// aeropuerto no publica la tarifa del taxi a Tequis: no se da una cifra. Lleva el taxi de Booking, así
// que no se ponen aquí enlaces a tours de vino (docs/negocio/afiliados/booking.md); van por /tours.

export async function generateMetadata({ params }: PageProps<'/[lang]/traslados/queretaro'>): Promise<Metadata> {
  const lang = langOf(await params);
  return lang === 'en'
    ? {
        title: 'Querétaro to Tequisquiapan: bus, last bus, airport taxi and Uber',
        description: 'How to get from Querétaro city or its airport (QRO) to Tequisquiapan and back: the Flecha Azul bus, the last bus of the day, the authorized airport taxi, Uber and ETN, with 2026 times and prices.',
        alternates: alternates(lang, '/traslados/queretaro'),
      }
    : {
        title: 'De Querétaro a Tequisquiapan: camión, último autobús, taxi del aeropuerto y Uber',
        description: 'Cómo ir de la ciudad de Querétaro o de su aeropuerto (AIQ) a Tequisquiapan y de regreso: el autobús Flecha Azul, el último camión del día, el taxi autorizado del aeropuerto, Uber y ETN, con tiempos y precios de 2026.',
        alternates: alternates(lang, '/traslados/queretaro'),
      };
}

const COPY: Record<Lang, { title: string; lead: string; sections: InfoSection[]; note: string; faqTitle: string; faq: { q: string; a: string }[] }> = {
  es: {
    title: 'De Querétaro a Tequis',
    lead: 'En autobús desde la central, en taxi o Uber desde el aeropuerto, y el último camión de regreso.',
    sections: [
      {
        id: 'autobus',
        title: 'En autobús desde la central',
        key: '1 h 15 min · unos $60 a $75',
        paragraphs: [
          'La línea de todos los días es Flecha Azul. Sale de la Terminal de Autobuses de Querétaro (TAQ), es un servicio económico y para donde le pidas. Tarda alrededor de una hora y cuarto, y en 2026 el boleto costaba unos 60 a 75 pesos. Hay descuento para INAPAM, estudiantes y maestros.',
          'Llega a la terminal de Tequis, sobre la carretera a San Juan del Río, junto al Parador Artesanal, a unos 15 minutos a pie del centro.',
          'ETN también va de Querétaro a Tequis, con pocas salidas al día y boleto más caro.',
        ],
        links: [{ key: 'etn-tequis', platform: 'etn', label: 'Horarios de ETN a Tequis' }],
      },
      {
        id: 'ultimo-autobus',
        title: 'El último autobús',
        key: 'hacia las 7:40 pm de Tequis',
        paragraphs: [
          'Flecha Azul no publica sus horarios. Según los buscadores de rutas, a fines de 2026 salía un autobús más o menos cada hora: de Querétaro a Tequis de las 6 de la mañana a cerca de las 9 de la noche, y de Tequis a Querétaro hasta cerca de las 7:40 de la noche.',
          'Confírmalo con Flecha Azul, al 442 223 3601 o por WhatsApp al 442 219 2024, o en la taquilla, sobre todo en domingo.',
        ],
        tip: 'Si te quedas a cenar en Tequis y ya no alcanzas el autobús, el regreso a Querétaro en Uber costaba en 2026 unos 650 a 750 pesos en promedio.',
      },
      {
        id: 'aeropuerto',
        title: 'Desde el aeropuerto (AIQ)',
        key: '40 min · 36 km',
        paragraphs: [
          'Es el aeropuerto más cercano a Tequis. Los taxis autorizados cobran una tarifa fija que se paga antes de subir; el aeropuerto no la publica, así que pregúntala en la caseta o al (442) 314 2148.',
          'En Uber, el viaje promedio costaba unos 470 pesos en 2026, o unos 350 en la opción Taxi. Los choferes de app no esperan frente a las puertas: ubícalos en la app.',
          'No hay autobús directo del aeropuerto a Tequis. Los autobuses del aeropuerto van a la central de Querétaro, y de ahí se toma el de Tequis.',
        ],
        links: [
          { key: 'booking-taxi', platform: 'booking', label: 'Reserva un taxi con precio fijo' },
          { key: 'discovercars-qro', platform: 'discovercars', label: 'Renta un auto en el aeropuerto' },
          { key: 'expedia-autos-qro', platform: 'expedia', label: 'O compara autos en Expedia' },
        ],
      },
      {
        id: 'auto',
        title: 'En auto o Uber desde la ciudad',
        key: 'unos 60 km · 1 h 15 min',
        paragraphs: [
          'Del centro de Querétaro se toma la carretera estatal 200, la misma que pasa por el aeropuerto. En Uber, el viaje costaba en 2026 entre 400 y 750 pesos según la opción.',
          'Si no quieres manejar ni cambiar de autobús, hay tours de un día desde Querétaro que paran en Tequis y en la Peña de Bernal: están en [tours desde Tequis](/tours#desde-queretaro).',
        ],
      },
    ],
    note: 'Revisado el 29 de noviembre de 2026. Horarios y precios cambian: confírmalos antes de salir. Para llegar desde la CDMX, mira [traslados desde la CDMX](/traslados).',
    faqTitle: 'Preguntas frecuentes',
    faq: [
      { q: '¿A qué hora sale el último camión de Tequisquiapan a Querétaro?', a: 'La línea no publica su horario. Según los buscadores de rutas, a fines de 2026 el último salía hacia las 7:40 de la noche. Confírmalo en la taquilla o con Flecha Azul (442 223 3601).' },
      { q: '¿Cuánto cobra un taxi del aeropuerto de Querétaro a Tequisquiapan?', a: 'El aeropuerto no publica la tarifa: los taxis autorizados cobran una tarifa fija que se paga antes de subir. En Uber, el viaje promedio costaba unos 470 pesos en 2026.' },
      { q: '¿Cuánto tarda el camión de Querétaro a Tequisquiapan?', a: 'Alrededor de una hora y cuarto en Flecha Azul, desde la central de autobuses de Querétaro.' },
      { q: '¿Hay autobús del aeropuerto de Querétaro a Tequisquiapan?', a: 'No directo. Hay que ir a la central de autobuses de Querétaro y tomar ahí el autobús a Tequis.' },
    ],
  },
  en: {
    title: 'Querétaro to Tequis',
    lead: 'By bus from the main bus station, by taxi or Uber from the airport, and the last bus back.',
    sections: [
      {
        id: 'autobus',
        title: 'By bus from the bus station',
        key: '1 h 15 min · about MX$60–75',
        paragraphs: [
          'The everyday line is Flecha Azul. It leaves from the Querétaro bus station (TAQ), it’s a basic regional service and it stops wherever you ask. The ride takes about an hour and a quarter, and in 2026 a ticket cost around 60 to 75 pesos. Seniors with an INAPAM card, students and teachers get a discount.',
          'It arrives at the Tequis bus terminal, on the road to San Juan del Río next to the Parador Artesanal crafts market, about a 15-minute walk from the center.',
          'ETN also runs between Querétaro and Tequis, with only a few departures a day and higher fares.',
        ],
        links: [{ key: 'etn-tequis-en', platform: 'etn', label: 'ETN times to Tequis' }],
      },
      {
        id: 'ultimo-autobus',
        title: 'The last bus',
        key: 'around 7:40 p.m. from Tequis',
        paragraphs: [
          'Flecha Azul doesn’t publish its timetable. According to route planners, in late 2026 buses ran about once an hour: from Querétaro to Tequis from 6 a.m. until around 9 p.m., and from Tequis to Querétaro until around 7:40 p.m.',
          'Check with Flecha Azul at +52 442 223 3601 or on WhatsApp at +52 442 219 2024, or at the ticket counter, especially on Sundays.',
        ],
        tip: 'If you stay for dinner in Tequis and miss the last bus, an Uber back to Querétaro averaged about 650 to 750 pesos in 2026.',
      },
      {
        id: 'aeropuerto',
        title: 'From the airport (QRO)',
        key: '40 min · 36 km',
        paragraphs: [
          'It’s the closest airport to Tequis. Authorized taxis charge a fixed fare that you pay before you board; the airport doesn’t publish it, so ask at the booth or call +52 442 314 2148.',
          'By Uber, the average ride cost about 470 pesos in 2026, or about 350 with the Taxi option. App drivers don’t wait in front of the doors: find yours in the app.',
          'There’s no direct bus from the airport to Tequis. Airport buses go to the Querétaro bus station, where you take the Tequis bus.',
        ],
        links: [
          { key: 'booking-taxi', platform: 'booking', label: 'Book a fixed-price taxi' },
          { key: 'discovercars-qro', platform: 'discovercars', label: 'Rent a car at the airport' },
          { key: 'expedia-autos-qro', platform: 'expedia', label: 'Or compare cars on Expedia' },
        ],
      },
      {
        id: 'auto',
        title: 'By car or Uber from the city',
        key: 'about 60 km · 1 h 15 min',
        paragraphs: [
          'From downtown Querétaro, take State Highway 200, the same road that passes the airport. By Uber, the ride cost between 400 and 750 pesos in 2026, depending on the option.',
          'If you don’t want to drive or change buses, there are day tours from Querétaro that stop in Tequis and at the Peña de Bernal: see [tours from Tequis](/tours#desde-queretaro).',
        ],
      },
    ],
    note: 'Checked on November 29, 2026. Times and prices change: confirm them before you go. Coming from Mexico City? See [transfers from Mexico City](/traslados).',
    faqTitle: 'FAQ',
    faq: [
      { q: 'What time is the last bus from Tequisquiapan to Querétaro?', a: 'The line doesn’t publish its timetable. According to route planners, in late 2026 the last one left around 7:40 p.m. Check at the ticket counter or with Flecha Azul (+52 442 223 3601).' },
      { q: 'How much is a taxi from Querétaro airport to Tequisquiapan?', a: 'The airport doesn’t publish the fare: authorized taxis charge a fixed fare paid before you board. By Uber, the average ride cost about 470 pesos in 2026.' },
      { q: 'How long is the bus from Querétaro to Tequisquiapan?', a: 'About an hour and a quarter on Flecha Azul, from the Querétaro bus station.' },
      { q: 'Is there a bus from Querétaro airport to Tequisquiapan?', a: 'Not direct. Go to the Querétaro bus station and take the Tequis bus from there.' },
    ],
  },
};

export default async function QueretaroPage({ params }: PageProps<'/[lang]/traslados/queretaro'>) {
  const lang = langOf(await params);
  const c = COPY[lang];
  return (
    <>
      <JsonLd data={faqJsonLd(c.faq)} />
      <PageIntro title={c.title} lead={c.lead}>
        <p className="meta mt-6 max-w-[60ch] text-muted">{AFFILIATE_NOTE[lang]}</p>
      </PageIntro>
      <InfoSections sections={c.sections} src="traslados-queretaro" lang={lang} />
      <section className="frame mt-28 grid grid-cols-1 gap-12 lg:grid-cols-2">
        <Faq title={c.faqTitle} faq={c.faq} />
        <div className="lg:pt-24">
          <p className="meta max-w-[56ch] text-muted"><GuideText text={c.note} lang={lang} /></p>
        </div>
      </section>
    </>
  );
}

