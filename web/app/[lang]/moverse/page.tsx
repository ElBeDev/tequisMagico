import type { Metadata } from 'next';
import { alternates, langOf, type Lang } from '@/lib/i18n';
import { JsonLd } from '@/components/Cards';
import { PageIntro } from '@/components/Section';
import { AFFILIATE_NOTE } from '@/components/OutLinks';
import GuideText from '@/components/GuideText';
import { Faq, InfoSections, faqJsonLd, type InfoSection } from '@/components/InfoSections';

// Moverse en Tequis y a los pueblos de al lado (San Juan del Río, Ezequiel Montes, Bernal). Existe por
// las búsquedas "taxi / uber tequisquiapan", "tranvía turístico tequisquiapan", "estacionamiento
// público tequisquiapan", "combis de san juan del río a tequisquiapan", "central de autobuses
// tequisquiapan" (docs/web/busquedas-transporte-2026-11.md, grupos 3 y 4).
// Datos: docs/datos/investigacion-moverse-2026-11.md (29 nov 2026). Reglas de esa investigación: no
// se nombran estacionamientos privados (solo salen en directorios), la cuota del municipal no lleva
// cifra (viene de la iniciativa de ley, no de la publicada) y los taxis van con "según Turismo".

export async function generateMetadata({ params }: PageProps<'/[lang]/moverse'>): Promise<Metadata> {
  const lang = langOf(await params);
  return lang === 'en'
    ? {
        title: 'Getting around Tequisquiapan: taxis, Uber, tourist trolley, parking and buses',
        description: 'How to get around Tequisquiapan and to nearby towns: walking the center, taxis and Uber, the Tram 43 tourist trolley, parking, the bus terminal and the vans to San Juan del Río, Ezequiel Montes and the Peña de Bernal.',
        alternates: alternates(lang, '/moverse'),
      }
    : {
        title: 'Cómo moverse en Tequisquiapan: taxis, Uber, tranvía, estacionamiento y camiones',
        description: 'Cómo moverse en Tequisquiapan y a los pueblos de al lado: el centro a pie, taxis y Uber, el tranvía turístico Tram 43, dónde estacionarse, la terminal y las QroVan a San Juan del Río, Ezequiel Montes y la Peña de Bernal.',
        alternates: alternates(lang, '/moverse'),
      };
}

const COPY: Record<Lang, { title: string; lead: string; sections: InfoSection[]; note: string; faqTitle: string; faq: { q: string; a: string }[] }> = {
  es: {
    title: 'Moverse en Tequis',
    lead: 'El centro se recorre a pie. Para lo demás hay taxis, Uber, el tranvía turístico y camionetas a los pueblos de al lado.',
    sections: [
      {
        id: 'a-pie',
        title: 'A pie por el centro',
        paragraphs: [
          'El centro es pequeño y de calles empedradas: la plaza, la parroquia, los mercados y el Jardín del Arte quedan a pocas cuadras. Lleva zapato cómodo. Todo está en el [mapa del pueblo](/mapa).',
          'No encontramos renta de bicicletas en el pueblo ni ciclovía (noviembre de 2026).',
        ],
      },
      {
        id: 'estacionarse',
        title: 'Dónde estacionarse',
        paragraphs: [
          'Las calles son angostas y el fin de semana el centro se llena: llega temprano o deja el auto en un estacionamiento público.',
          'El estacionamiento público municipal cobra una cuota fija por día, de 7 de la mañana a 8 de la noche, no por hora (Ley de Ingresos 2026). No encontramos parquímetros.',
          'Desde febrero de 2026, el Cabildo pide a las plazas comerciales dar dos horas gratis de estacionamiento a quien consuma ahí.',
        ],
      },
      {
        id: 'taxis',
        title: 'Taxis y apps',
        paragraphs: [
          'Hay taxis en el pueblo. El directorio de Turismo municipal da, por ejemplo, TaxiPlus (414 219 1039) y Taxi Express (414 119 5725).',
          'Uber funciona con UberX las 24 horas, aunque puede tardar en llegar; en 2026, un viaje de unos 20 minutos dentro de Tequis costaba unos 160 pesos. En Tequis la app no ofrece la opción de taxi.',
          'DiDi anunció servicio en la zona de San Juan del Río, que incluye Tequis: revisa en la app si hay choferes cerca.',
        ],
      },
      {
        id: 'tranvia',
        title: 'El tranvía turístico',
        key: '1 h 30 min · $225 en 2026',
        paragraphs: [
          'Es un camión con forma de tranvía que recorre el centro con guía. El Tram 43 sale del Jardín del Arte a las 12, 2 y 4 de la tarde, dura hora y media e incluye una degustación en una vinícola y en una quesería. En 2026 costaba 225 pesos, 195 los niños de 4 a 12 años.',
          'Lo vende [MD Turismo y Experiencias](/lugar/md-turismo-y-experiencias), también en línea. Turismo municipal dice que opera de viernes a domingo y en vacaciones.',
          'Otro operador, Turis TX, sale de la calle Ezequiel Montes, frente al hotel El Relox, y también tiene recorridos en cuatrimoto.',
        ],
        tip: 'Más recorridos con guía, a viñedos y a Bernal, en [tours desde Tequis](/tours).',
      },
      {
        id: 'san-juan-del-rio',
        title: 'A San Juan del Río',
        key: '20 km · 30 min',
        paragraphs: [
          'Las camionetas QroVan de la ruta 062 del transporte público estatal van de Tequis a San Juan del Río por la carretera 120. En 2023 el viaje completo costaba 20 pesos.',
          'ETN hace el trayecto en unos 40 minutos desde la terminal de Tequis. En Uber, el viaje costaba unos 200 pesos en promedio en 2026.',
        ],
      },
      {
        id: 'ezequiel-montes',
        title: 'A Ezequiel Montes, los parques acuáticos y Bernal',
        paragraphs: [
          'Desde enero de 2025, la QroVan de la ruta 023 va de Tequis a Ezequiel Montes en unos 30 minutos. Pasa por la zona de parques acuáticos, El Cardonal y La Redonda; en 2026 cobraba hasta 20 pesos y pasaba cada 5 a 10 minutos.',
          'No hay camión directo a la Peña de Bernal: se cambia en Ezequiel Montes, de donde salen camionetas a Bernal en unos 20 minutos. En auto o Uber son unos 40 minutos; en Uber, unos 280 pesos en 2026. Más en la [guía de la Peña de Bernal](/guias/pena-de-bernal).',
        ],
        links: [{ key: 'civitatis-tequis-bernal-freixenet', platform: 'civitatis', label: 'Tour a Bernal desde Tequis' }],
      },
      {
        id: 'terminal',
        title: 'La terminal de autobuses',
        paragraphs: [
          'Hay una sola: sobre la carretera a San Juan del Río, junto al Parador Artesanal, a unos 15 minutos a pie del centro. Turismo municipal da el teléfono 414 273 7875.',
          'ETN sale a la CDMX (Central del Norte), Querétaro, San Juan del Río, Guadalajara, León, Morelia, Puebla, San Luis Potosí y Monterrey. Flecha Azul y Flecha Amarilla van a la central de Querétaro, y Autotransportes Tequisquiapan a Fuentezuelas y La Trinidad.',
          'Horarios y el último autobús: [de Querétaro a Tequis](/traslados/queretaro) y [desde la CDMX](/traslados).',
        ],
        links: [{ key: 'etn-tequis', platform: 'etn', label: 'Horarios y boletos en ETN' }],
      },
      {
        id: 'renta',
        title: 'Rentar un auto',
        paragraphs: [
          'No encontramos arrendadoras en el pueblo. Lo más cercano es el aeropuerto de Querétaro, a unos 40 minutos, donde hay varias. Con auto se llega a los viñedos, a Bernal y a los pueblos de [distancias desde Tequis](/distancias).',
        ],
        links: [
          { key: 'discovercars-qro', platform: 'discovercars', label: 'Renta un auto en el aeropuerto de Querétaro' },
          { key: 'discovercars-mex', platform: 'discovercars', label: 'O en el aeropuerto de la CDMX' },
          { key: 'expedia-autos-qro', platform: 'expedia', label: 'O compara autos en Expedia' },
        ],
      },
    ],
    note: 'Revisado el 29 de noviembre de 2026. Horarios, precios y teléfonos cambian: confírmalos antes de salir.',
    faqTitle: 'Preguntas frecuentes',
    faq: [
      { q: '¿Hay Uber en Tequisquiapan?', a: 'Sí, con UberX las 24 horas, aunque puede tardar en llegar. En 2026, un viaje de unos 20 minutos dentro del pueblo costaba unos 160 pesos.' },
      { q: '¿Cuánto cuesta el tranvía turístico de Tequisquiapan?', a: 'En 2026 el Tram 43 costaba 225 pesos, 195 los niños de 4 a 12 años. Sale del Jardín del Arte, dura hora y media e incluye degustación en una vinícola y una quesería.' },
      { q: '¿Cómo ir de San Juan del Río a Tequisquiapan?', a: 'En las camionetas QroVan de la ruta 062 (20 pesos en 2023), en ETN en unos 40 minutos o en Uber en unos 30 minutos.' },
      { q: '¿Cómo ir de Tequis a la Peña de Bernal sin auto?', a: 'En QroVan hasta Ezequiel Montes y de ahí en camioneta a Bernal, unos 20 minutos más. En Uber son unos 40 minutos.' },
    ],
  },
  en: {
    title: 'Getting around Tequis',
    lead: 'The center is best on foot. For everything else there are taxis, Uber, the tourist trolley and vans to the nearby towns.',
    sections: [
      {
        id: 'a-pie',
        title: 'Walking the center',
        paragraphs: [
          'The center is small and cobbled: the plaza, the parish church, the markets and the Jardín del Arte are a few blocks apart. Wear comfortable shoes. Everything is on the [town map](/mapa).',
          'We didn’t find bike rentals or bike lanes in town (November 2026).',
        ],
      },
      {
        id: 'estacionarse',
        title: 'Parking',
        paragraphs: [
          'The streets are narrow and the center fills up on weekends: arrive early or use a public lot.',
          'The municipal public parking charges a flat daily fee from 7 a.m. to 8 p.m., not by the hour (2026 municipal revenue law). We didn’t find parking meters.',
          'Since February 2026, the town council asks shopping plazas to give two free hours of parking to customers.',
        ],
      },
      {
        id: 'taxis',
        title: 'Taxis and ride apps',
        paragraphs: [
          'Taxis are available in town. The municipal tourism directory lists, for example, TaxiPlus (+52 414 219 1039) and Taxi Express (+52 414 119 5725).',
          'Uber works with UberX around the clock, though a car can take a while to arrive; in 2026 a ride of about 20 minutes within Tequis cost around 160 pesos. The app doesn’t offer its taxi option in Tequis.',
          'DiDi announced service for the San Juan del Río area, which includes Tequis: check the app to see if drivers are nearby.',
        ],
      },
      {
        id: 'tranvia',
        title: 'The tourist trolley',
        key: '1.5 h · MX$225 in 2026',
        paragraphs: [
          'It’s a trolley-style bus that tours the center with a guide. Tram 43 leaves from the Jardín del Arte at noon, 2 and 4 p.m., takes an hour and a half and includes a tasting at a winery and a cheese shop. In 2026 it cost 225 pesos, 195 for children aged 4 to 12.',
          'It’s sold by [MD Turismo y Experiencias](/lugar/md-turismo-y-experiencias), online too. Municipal tourism says it runs Friday to Sunday and during holidays.',
          'Another operator, Turis TX, leaves from Ezequiel Montes street, outside the El Relox hotel, and also runs ATV tours.',
        ],
        tip: 'More guided tours, to wineries and to Bernal, in [tours from Tequis](/tours).',
      },
      {
        id: 'san-juan-del-rio',
        title: 'To San Juan del Río',
        key: '20 km · 30 min',
        paragraphs: [
          'The state public transit QroVan vans on route 062 run from Tequis to San Juan del Río along Highway 120. In 2023 the full ride cost 20 pesos.',
          'ETN makes the trip in about 40 minutes from the Tequis terminal. By Uber, the average ride cost about 200 pesos in 2026.',
        ],
      },
      {
        id: 'ezequiel-montes',
        title: 'To Ezequiel Montes, the water parks and Bernal',
        paragraphs: [
          'Since January 2025, QroVan route 023 runs from Tequis to Ezequiel Montes in about 30 minutes. It passes the water-park area, El Cardonal and La Redonda; in 2026 it cost up to 20 pesos and ran every 5 to 10 minutes.',
          'There’s no direct bus to the Peña de Bernal: change in Ezequiel Montes, where vans leave for Bernal, about 20 minutes more. By car or Uber it’s about 40 minutes; by Uber, about 280 pesos in 2026. More in the [Peña de Bernal guide](/guias/pena-de-bernal).',
        ],
        links: [{ key: 'civitatis-tequis-bernal-freixenet-en', platform: 'civitatis', label: 'Tour to Bernal from Tequis' }],
      },
      {
        id: 'terminal',
        title: 'The bus terminal',
        paragraphs: [
          'There’s only one: on the road to San Juan del Río, next to the Parador Artesanal crafts market, about a 15-minute walk from the center. Municipal tourism lists the phone +52 414 273 7875.',
          'ETN goes to Mexico City (Central del Norte), Querétaro, San Juan del Río, Guadalajara, León, Morelia, Puebla, San Luis Potosí and Monterrey. Flecha Azul and Flecha Amarilla go to the Querétaro bus station, and Autotransportes Tequisquiapan to Fuentezuelas and La Trinidad.',
          'Times and the last bus: [Querétaro to Tequis](/traslados/queretaro) and [from Mexico City](/traslados).',
        ],
        links: [{ key: 'etn-tequis-en', platform: 'etn', label: 'ETN times and tickets' }],
      },
      {
        id: 'renta',
        title: 'Renting a car',
        paragraphs: [
          'We didn’t find rental agencies in town. The closest is Querétaro airport, about 40 minutes away, with several. With a car you can reach the wineries, Bernal and the towns in [distances from Tequis](/distancias).',
        ],
        links: [
          { key: 'discovercars-qro', platform: 'discovercars', label: 'Rent a car at Querétaro airport' },
          { key: 'discovercars-mex', platform: 'discovercars', label: 'Or at Mexico City airport' },
          { key: 'expedia-autos-qro', platform: 'expedia', label: 'Or compare cars on Expedia' },
        ],
      },
    ],
    note: 'Checked on November 29, 2026. Times, prices and phone numbers change: confirm them before you go.',
    faqTitle: 'FAQ',
    faq: [
      { q: 'Is there Uber in Tequisquiapan?', a: 'Yes, UberX around the clock, though a car can take a while to arrive. In 2026 a ride of about 20 minutes within town cost around 160 pesos.' },
      { q: 'How much is the Tequisquiapan tourist trolley?', a: 'In 2026 Tram 43 cost 225 pesos, 195 for children aged 4 to 12. It leaves from the Jardín del Arte, takes an hour and a half and includes a tasting at a winery and a cheese shop.' },
      { q: 'How do you get from San Juan del Río to Tequisquiapan?', a: 'On the QroVan route 062 vans (20 pesos in 2023), on ETN in about 40 minutes, or by Uber in about 30 minutes.' },
      { q: 'How do you get from Tequis to the Peña de Bernal without a car?', a: 'Take the QroVan to Ezequiel Montes and a van from there to Bernal, about 20 minutes more. By Uber it’s about 40 minutes.' },
    ],
  },
};

export default async function MoversePage({ params }: PageProps<'/[lang]/moverse'>) {
  const lang = langOf(await params);
  const c = COPY[lang];
  return (
    <>
      <JsonLd data={faqJsonLd(c.faq)} />
      <PageIntro title={c.title} lead={c.lead}>
        <p className="meta mt-6 max-w-[60ch] text-muted">{AFFILIATE_NOTE[lang]}</p>
      </PageIntro>
      <InfoSections sections={c.sections} src="moverse" lang={lang} />
      <section className="frame mt-28 grid grid-cols-1 gap-12 lg:grid-cols-2">
        <Faq title={c.faqTitle} faq={c.faq} />
        <div className="lg:pt-24">
          <p className="meta max-w-[56ch] text-muted"><GuideText text={c.note} lang={lang} /></p>
        </div>
      </section>
    </>
  );
}
