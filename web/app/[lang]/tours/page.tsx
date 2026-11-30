import type { Metadata } from 'next';
import { alternates, langOf, type Lang } from '@/lib/i18n';
import type { OutLink } from '@/lib/go';
import { JsonLd } from '@/components/Cards';
import { PageIntro } from '@/components/Section';
import { AFFILIATE_NOTE, OutLinks } from '@/components/OutLinks';
import GuideText from '@/components/GuideText';

// Tours y paseos con reserva en línea: lo que vende GetYourGuide (afiliado activo) y Civitatis
// (solicitud pendiente) en Tequis, Bernal, Querétaro y la CDMX. Existe por las búsquedas "tours
// tequisquiapan", "tour tequisquiapan y bernal", "tour a tequisquiapan desde cdmx / querétaro"
// (docs/web/busquedas-transporte-2026-11.md). Datos de cada tour, leídos en su ficha el 29 nov 2026:
// docs/negocio/afiliados/investigacion-2026-11-29/tours.md.
// Reglas: no se copian precios, calificaciones ni fotos de las plataformas (contratos de afiliado);
// solo lo que hace el tour, de dónde sale y cuánto dura, con nuestras palabras. Primero los que
// tienen más opiniones. Nunca Booking junto a tours de vino.

export async function generateMetadata({ params }: PageProps<'/[lang]/tours'>): Promise<Metadata> {
  const lang = langOf(await params);
  return lang === 'en'
    ? {
        title: 'Tequisquiapan tours: hot-air balloon, wineries, Peña de Bernal and day trips',
        description: 'Tours you can book online in and around Tequisquiapan: the balloon flight, wine and cheese tours, Peña de Bernal, day trips from Querétaro and Mexico City, and excursions to San Miguel, Tolantongo and the Sierra Gorda.',
        alternates: alternates(lang, '/tours'),
      }
    : {
        title: 'Tours en Tequisquiapan: globo, viñedos, Peña de Bernal y excursiones',
        description: 'Tours que se reservan en línea en Tequisquiapan y sus alrededores: vuelo en globo, ruta del queso y el vino, Peña de Bernal, excursiones desde Querétaro y la CDMX, y paseos a San Miguel, Tolantongo y la Sierra Gorda.',
        alternates: alternates(lang, '/tours'),
      };
}

type Tour = { title: string; meta: string; text: string; link: OutLink };
type Group = { id: string; title: string; lead: string; tours: Tour[]; note?: string };

const gyg = (key: string, en: boolean): OutLink => ({ key, platform: 'getyourguide', label: en ? 'Dates and prices on GetYourGuide' : 'Fechas y precio en GetYourGuide' });
const civ = (key: string, en: boolean): OutLink => ({ key: en ? `${key}-en` : key, platform: 'civitatis', label: en ? 'Dates and prices on Civitatis' : 'Fechas y precio en Civitatis' });

const COPY: Record<Lang, {
  title: string;
  lead: string;
  intro: string;
  groups: Group[];
  ownTitle: string;
  own: string[];
  note: string;
  faqTitle: string;
  faq: { q: string; a: string }[];
}> = {
  es: {
    title: 'Tours desde Tequisquiapan',
    lead: 'Vuelo en globo, viñedos y queserías, la Peña de Bernal y paseos de un día. Los que salen de Tequis, de Querétaro y de la Ciudad de México.',
    intro: 'Estos son los tours que se pueden reservar en línea, revisados uno por uno en noviembre de 2026: de dónde salen, cuánto duran y si de verdad pasan por Tequis. El precio y las fechas cambian, así que los ves al abrir cada uno.',
    groups: [
      {
        id: 'globo',
        title: 'Vuelo en globo',
        lead: 'Los globos despegan al amanecer, cuando el aire está más estable, y vuelan sobre el valle.',
        tours: [
          {
            title: 'Vuelo compartido de Vuela en Globo',
            meta: 'Sale del pueblo · 2 h 30 en total',
            text: 'De 45 a 60 minutos en el aire, con desayuno y certificado de vuelo. Te citan al amanecer en la calle Jazmín, en Pedregal de Hacienda Grande.',
            link: civ('civitatis-globo', false),
          },
        ],
        note: 'Precios de los vuelos privados, qué incluye y qué pasa si hay viento: en la [guía del vuelo en globo](/guias/vuelo-en-globo).',
      },
      {
        id: 'desde-tequis',
        title: 'Saliendo de Tequis',
        lead: 'Los únicos tours en línea que salen del pueblo, todos del andador comercial de Vista Hermosa. Son nuevos y todavía tienen pocas opiniones.',
        tours: [
          {
            title: 'Excursión a Bernal, Cadereyta y Freixenet',
            meta: 'Sale de Tequis · 8 h',
            text: 'Hora y media en la Peña de Bernal, la cava de Freixenet y un invernadero de cactáceas en Cadereyta, con comida.',
            link: civ('civitatis-tequis-bernal-freixenet', false),
          },
          {
            title: 'Tour de viñedos',
            meta: 'Sale de Tequis · 6 a 7 h · mayores de 18',
            text: 'Viñedos Azteca, la vinícola San Patricio y la cava de quesos Bocanegra, con comida incluida.',
            link: civ('civitatis-tequis-vinedos', false),
          },
          {
            title: 'Cerveza y vino',
            meta: 'Sale de Tequis · 5 h · mayores de 18',
            text: 'Un viñedo familiar, una cervecería artesanal y un tasting room.',
            link: civ('civitatis-tequis-cerveza-vino', false),
          },
          {
            title: 'Tour gastronómico de noche',
            meta: 'Sale de Tequis · 5 h · mayores de 18',
            text: 'Chocolate con vino, cata de cervezas y cena.',
            link: civ('civitatis-tequis-nocturno', false),
          },
        ],
      },
      {
        id: 'bernal',
        title: 'En la Peña de Bernal',
        lead: 'Si ya vas a Bernal por tu cuenta (a unos 40 minutos), hay recorridos que empiezan en el pueblo.',
        tours: [
          {
            title: 'Bernal con degustación de vino',
            meta: 'Empieza en Bernal · 3 h 30',
            text: 'Un viñedo, una quesería con cata y tiempo al pie de la Peña.',
            link: civ('civitatis-bernal-vino', false),
          },
          {
            title: 'Peña de Bernal y cavas de Freixenet',
            meta: 'Sale de Querétaro · 6 h · no pasa por Tequis',
            text: 'Freixenet y dos horas en Bernal. Es el más corto para quien se queda en la ciudad de Querétaro.',
            link: gyg('gyg-qro-bernal-freixenet', false),
          },
        ],
        note: 'Cómo subir, a qué hora ir y qué comer: en la [guía de la Peña de Bernal](/guias/pena-de-bernal).',
      },
      {
        id: 'desde-queretaro',
        title: 'Desde Querétaro',
        lead: 'Para quien se hospeda en la ciudad de Querétaro o llega a su aeropuerto: la ruta del queso y el vino en un día, con parada en Tequis.',
        tours: [
          {
            title: 'Ruta del queso y el vino con Tequis y Bernal',
            meta: 'Sale del Museo Regional · 10 h',
            text: 'Cata de vino y queso, dos horas en Tequis con recorrido guiado, Freixenet y la Peña de Bernal. Es el que más opiniones tiene en la zona.',
            link: gyg('gyg-qro-queso-vino-tequis-bernal', false),
          },
          {
            title: 'Tour del vino y del queso',
            meta: 'Sale del Museo Regional o de tu hotel · 9 h',
            text: 'Cata en una vinícola, dos horas libres en Tequis, Freixenet y dos horas en Bernal.',
            link: civ('civitatis-qro-vino-queso', false),
          },
          {
            title: 'Queso y vino en un día',
            meta: 'Sale del Museo Regional · 10 h',
            text: 'Hora y media en Tequis, el viñedo Viña Tx, Freixenet y Bernal.',
            link: gyg('gyg-qro-queso-vino-dia', false),
          },
          {
            title: 'Bernal y Tequis con vino y queso',
            meta: 'Sale del centro de Querétaro · 10 h',
            text: 'Hora y media en Bernal, Viñedos Donato, la cava de quesos Bocanegra y hora y media en Tequis.',
            link: gyg('gyg-qro-bernal-tequis-vino', false),
          },
          {
            title: 'Haciendas, viñedos y Pueblos Mágicos',
            meta: 'Sale del centro de Querétaro · 10 h',
            text: 'Bernal, Tequis, la vinícola Vinos del Marqués y la Hacienda Atongo.',
            link: gyg('gyg-qro-haciendas-vinedos', false),
          },
          {
            title: 'Amealco, Tequis y Bernal',
            meta: 'Sale del centro de Querétaro · 8 a 10 h',
            text: 'Tres Pueblos Mágicos en un día, con la muñeca otomí de Amealco.',
            link: civ('civitatis-qro-amealco-tequis-bernal', false),
          },
        ],
      },
      {
        id: 'desde-cdmx',
        title: 'Desde la Ciudad de México',
        lead: 'Excursiones de un día con transporte de ida y vuelta. Son días largos: casi la mitad del tiempo se va en carretera.',
        tours: [
          {
            title: 'Bernal y Tequis en grupo reducido',
            meta: 'Sale de Reforma (CDMX) · 12 h',
            text: 'Tres horas en la Peña de Bernal y dos en Tequis, con guía.',
            link: gyg('gyg-cdmx-bernal-tequis', false),
          },
          {
            title: 'Excursión a Bernal y Tequisquiapan',
            meta: 'Sale de Reforma (CDMX) · 10 h',
            text: 'Bernal y tiempo libre en Tequis para pasear y comprar artesanías. Solo con chofer, sin guía, y la comida no va incluida.',
            link: civ('civitatis-cdmx-bernal-tequis', false),
          },
          {
            title: 'Querétaro con vino y queso, privado',
            meta: 'Te recogen en la CDMX · 14 h · mayores de 18',
            text: 'Una hora en Tequis con degustación y luego Bernal, con cerveza y cata de vino.',
            link: gyg('gyg-cdmx-queretaro-vino', false),
          },
        ],
        note: 'Si prefieres quedarte unos días, mira cómo llegar por tu cuenta en [traslados desde la CDMX](/traslados).',
      },
      {
        id: 'paseos',
        title: 'Paseos de un día',
        lead: 'Ninguno sale de Tequis: salen de la ciudad de Querétaro, a una hora. Las distancias desde el pueblo están en [distancias desde Tequis](/distancias).',
        tours: [
          {
            title: 'San Miguel de Allende, Dolores y Atotonilco',
            meta: 'Sale del centro de Querétaro · 9 h',
            text: 'La ruta de la Independencia en Guanajuato: el santuario de Atotonilco, Dolores Hidalgo y San Miguel.',
            link: gyg('gyg-qro-san-miguel', false),
          },
          {
            title: 'Grutas de Tolantongo',
            meta: 'Sale de Querétaro · 12 h',
            text: 'Las grutas y pozas de agua termal en Hidalgo, a unas tres horas de camino.',
            link: gyg('gyg-qro-tolantongo', false),
          },
          {
            title: 'Sierra Gorda',
            meta: 'Sale de Querétaro o de tu hotel · 11 h',
            text: 'Pinal de Amoles, Puente de Dios y la cascada de Chuveje. No llega a Jalpan ni a Xilitla.',
            link: civ('civitatis-qro-sierra-gorda', false),
          },
          {
            title: 'Amealco y las muñecas Lele',
            meta: '9 h',
            text: 'Amealco y la comunidad otomí de San Ildefonso Tultepec, donde se hacen las muñecas.',
            link: gyg('gyg-qro-amealco-lele', false),
          },
        ],
      },
    ],
    ownTitle: 'Por tu cuenta',
    own: [
      'Las vinícolas y queserías de la Ruta Arte, Queso y Vino también reciben visitas sin tour, casi siempre con reservación: están en la [guía de viñedos y queserías](/guias/vinedos-y-quesos).',
      'El tranvía turístico Tram 43 sale del Jardín del Arte y recorre el centro con guía, con una cata en una vinícola y una quesería. Lo vende [MD Turismo y Experiencias](/lugar/md-turismo-y-experiencias), también en línea. Más en [moverse en Tequis](/moverse).',
    ],
    note: 'Revisado el 29 de noviembre de 2026. Itinerarios, precios y fechas cambian: confírmalos al reservar.',
    faqTitle: 'Preguntas frecuentes',
    faq: [
      { q: '¿Hay tours que salgan de Tequisquiapan?', a: 'Sí, pocos: un tour de viñedos, uno a Bernal, Cadereyta y Freixenet, uno de cerveza y vino y uno gastronómico de noche, todos desde Vista Hermosa. La mayoría de los tours de la zona salen de la ciudad de Querétaro o de la CDMX.' },
      { q: '¿Hay tours a Tequisquiapan desde la Ciudad de México?', a: 'Sí. Hay excursiones de un día, de 10 a 14 horas, que pasan por la Peña de Bernal y Tequis con transporte de ida y vuelta desde la CDMX.' },
      { q: '¿Se puede volar en globo en Tequisquiapan?', a: 'Sí. Los vuelos salen al amanecer, duran de 45 a 60 minutos en el aire y se reservan con el operador o en línea.' },
      { q: '¿Cómo ir a la Peña de Bernal desde Tequis?', a: 'Está a unos 40 minutos en auto. Hay un tour que sale de Tequis a Bernal, Cadereyta y Freixenet, y recorridos que empiezan en el mismo Bernal.' },
    ],
  },
  en: {
    title: 'Tours from Tequisquiapan',
    lead: 'Hot-air balloon flights, wineries and cheese makers, the Peña de Bernal and day trips. Tours leaving from Tequis, Querétaro and Mexico City.',
    intro: 'These are the tours you can book online, checked one by one in November 2026: where they leave from, how long they take and whether they really stop in Tequis. Prices and dates change, so you’ll see them when you open each one.',
    groups: [
      {
        id: 'globo',
        title: 'Hot-air balloon',
        lead: 'Balloons take off at sunrise, when the air is most stable, and fly over the valley.',
        tours: [
          {
            title: 'Vuela en Globo shared flight',
            meta: 'Leaves from town · 2.5 h in all',
            text: '45 to 60 minutes in the air, with breakfast and a flight certificate. You meet at dawn on Calle Jazmín, in Pedregal de Hacienda Grande.',
            link: civ('civitatis-globo', true),
          },
        ],
        note: 'Private flight prices, what’s included and what happens if it’s windy: see the [balloon guide](/guias/vuelo-en-globo).',
      },
      {
        id: 'desde-tequis',
        title: 'Leaving from Tequis',
        lead: 'The only online tours that leave from town, all from the Vista Hermosa shopping walk. They’re new and still have few reviews.',
        tours: [
          {
            title: 'Bernal, Cadereyta and Freixenet',
            meta: 'Leaves from Tequis · 8 h',
            text: 'An hour and a half at the Peña de Bernal, the Freixenet cellars and a cactus greenhouse in Cadereyta, with lunch.',
            link: civ('civitatis-tequis-bernal-freixenet', true),
          },
          {
            title: 'Winery tour',
            meta: 'Leaves from Tequis · 6 to 7 h · 18+',
            text: 'Viñedos Azteca, the San Patricio winery and the Bocanegra cheese cellar, lunch included.',
            link: civ('civitatis-tequis-vinedos', true),
          },
          {
            title: 'Beer and wine',
            meta: 'Leaves from Tequis · 5 h · 18+',
            text: 'A family vineyard, a craft brewery and a tasting room.',
            link: civ('civitatis-tequis-cerveza-vino', true),
          },
          {
            title: 'Night food tour',
            meta: 'Leaves from Tequis · 5 h · 18+',
            text: 'Chocolate with wine, a beer tasting and dinner.',
            link: civ('civitatis-tequis-nocturno', true),
          },
        ],
      },
      {
        id: 'bernal',
        title: 'At the Peña de Bernal',
        lead: 'If you’re driving to Bernal yourself (about 40 minutes), some tours start in the village.',
        tours: [
          {
            title: 'Bernal with wine tasting',
            meta: 'Starts in Bernal · 3.5 h',
            text: 'A vineyard, a cheese tasting and time at the foot of the Peña. The page is in Spanish.',
            link: { key: 'civitatis-bernal-vino', platform: 'civitatis', label: 'Dates and prices on Civitatis' },
          },
          {
            title: 'Peña de Bernal and Freixenet cellars',
            meta: 'Leaves from Querétaro · 6 h · doesn’t stop in Tequis',
            text: 'Freixenet and two hours in Bernal. The shortest option if you’re staying in Querétaro city.',
            link: gyg('gyg-qro-bernal-freixenet', true),
          },
        ],
        note: 'How to climb it, when to go and where to eat: see the [Peña de Bernal guide](/guias/pena-de-bernal).',
      },
      {
        id: 'desde-queretaro',
        title: 'From Querétaro',
        lead: 'If you’re staying in Querétaro city or flying into its airport: the cheese and wine route in a day, with a stop in Tequis.',
        tours: [
          {
            title: 'Cheese and wine route with Tequis and Bernal',
            meta: 'Leaves from the Museo Regional · 10 h',
            text: 'A wine and cheese tasting, two hours in Tequis with a guided walk, Freixenet and the Peña de Bernal. The one with the most reviews in the area.',
            link: gyg('gyg-qro-queso-vino-tequis-bernal', true),
          },
          {
            title: 'Wine and cheese tour',
            meta: 'Leaves from the Museo Regional or your hotel · 9 h',
            text: 'A winery tasting, two free hours in Tequis, Freixenet and two hours in Bernal.',
            link: civ('civitatis-qro-vino-queso', true),
          },
          {
            title: 'Cheese and wine in a day',
            meta: 'Leaves from the Museo Regional · 10 h',
            text: 'An hour and a half in Tequis, the Viña Tx vineyard, Freixenet and Bernal.',
            link: gyg('gyg-qro-queso-vino-dia', true),
          },
          {
            title: 'Bernal and Tequis with wine and cheese',
            meta: 'Leaves from downtown Querétaro · 10 h',
            text: 'An hour and a half in Bernal, Viñedos Donato, the Bocanegra cheese cellar and an hour and a half in Tequis.',
            link: gyg('gyg-qro-bernal-tequis-vino', true),
          },
          {
            title: 'Haciendas, vineyards and Pueblos Mágicos',
            meta: 'Leaves from downtown Querétaro · 10 h',
            text: 'Bernal, Tequis, the Vinos del Marqués winery and Hacienda Atongo.',
            link: gyg('gyg-qro-haciendas-vinedos', true),
          },
          {
            title: 'Amealco, Tequis and Bernal',
            meta: 'Leaves from downtown Querétaro · 8 to 10 h',
            text: 'Three Pueblos Mágicos in a day, with Amealco’s Otomí dolls.',
            link: civ('civitatis-qro-amealco-tequis-bernal', true),
          },
        ],
      },
      {
        id: 'desde-cdmx',
        title: 'From Mexico City',
        lead: 'Day trips with round-trip transport. They’re long days: almost half the time is spent on the road.',
        tours: [
          {
            title: 'Bernal and Tequis, small group',
            meta: 'Leaves from Reforma (Mexico City) · 12 h',
            text: 'Three hours at the Peña de Bernal and two in Tequis, with a guide.',
            link: gyg('gyg-cdmx-bernal-tequis', true),
          },
          {
            title: 'Bernal & Tequisquiapan day trip',
            meta: 'Leaves from Reforma (Mexico City) · 10 h',
            text: 'Bernal and free time in Tequis to walk around and shop for crafts. Driver only, no guide, lunch not included.',
            link: civ('civitatis-cdmx-bernal-tequis', true),
          },
          {
            title: 'Querétaro wine and cheese, private',
            meta: 'Pickup in Mexico City · 14 h · 18+',
            text: 'An hour in Tequis with a tasting, then Bernal, with beer and a wine tasting.',
            link: gyg('gyg-cdmx-queretaro-vino', true),
          },
        ],
        note: 'If you’d rather stay a few days, see how to get there on your own in [transfers from Mexico City](/traslados).',
      },
      {
        id: 'paseos',
        title: 'Day trips',
        lead: 'None of these leave from Tequis: they leave from Querétaro city, an hour away. Distances from town are in [distances from Tequis](/distancias).',
        tours: [
          {
            title: 'San Miguel de Allende, Dolores and Atotonilco',
            meta: 'Leaves from downtown Querétaro · 9 h',
            text: 'The Independence route in Guanajuato: the Atotonilco sanctuary, Dolores Hidalgo and San Miguel.',
            link: gyg('gyg-qro-san-miguel', true),
          },
          {
            title: 'Tolantongo caves',
            meta: 'Leaves from Querétaro · 12 h',
            text: 'The caves and hot-spring pools in Hidalgo, about three hours’ drive away.',
            link: gyg('gyg-qro-tolantongo', true),
          },
          {
            title: 'Sierra Gorda',
            meta: 'Leaves from Querétaro or your hotel · 11 h',
            text: 'Pinal de Amoles, Puente de Dios and the Chuveje waterfall. It doesn’t reach Jalpan or Xilitla.',
            link: civ('civitatis-qro-sierra-gorda', true),
          },
          {
            title: 'Amealco and the Lele dolls',
            meta: '9 h',
            text: 'Amealco and the Otomí community of San Ildefonso Tultepec, where the dolls are made.',
            link: gyg('gyg-qro-amealco-lele', true),
          },
        ],
      },
    ],
    ownTitle: 'On your own',
    own: [
      'The wineries and cheese makers on the Art, Cheese and Wine Route also take visitors without a tour, usually by reservation: see the [wineries and cheese guide](/guias/vinedos-y-quesos).',
      'The Tram 43 tourist trolley leaves from the Jardín del Arte and tours the center with a guide, with a tasting at a winery and a cheese shop. It’s sold by [MD Turismo y Experiencias](/lugar/md-turismo-y-experiencias), online too. More in [getting around Tequis](/moverse).',
    ],
    note: 'Checked on November 29, 2026. Itineraries, prices and dates change: confirm them when you book.',
    faqTitle: 'FAQ',
    faq: [
      { q: 'Are there tours that leave from Tequisquiapan?', a: 'Yes, a few: a winery tour, a trip to Bernal, Cadereyta and Freixenet, a beer and wine tour and a night food tour, all from Vista Hermosa. Most tours in the area leave from Querétaro city or Mexico City.' },
      { q: 'Are there tours to Tequisquiapan from Mexico City?', a: 'Yes. There are 10- to 14-hour day trips that stop at the Peña de Bernal and Tequis, with round-trip transport from Mexico City.' },
      { q: 'Can you take a hot-air balloon ride in Tequisquiapan?', a: 'Yes. Flights take off at sunrise, last 45 to 60 minutes in the air and can be booked with the operator or online.' },
      { q: 'How do you get to the Peña de Bernal from Tequis?', a: 'It’s about 40 minutes by car. One tour leaves from Tequis to Bernal, Cadereyta and Freixenet, and some tours start in Bernal itself.' },
    ],
  },
};

export default async function ToursPage({ params }: PageProps<'/[lang]/tours'>) {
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
      <PageIntro title={c.title} lead={c.lead}>
        <p data-reveal="up" className="mt-8 max-w-[60ch]">{c.intro}</p>
        <p className="meta mt-4 max-w-[60ch] text-muted">{AFFILIATE_NOTE[lang]}</p>
        <nav className="mt-8 flex flex-wrap gap-x-6 gap-y-2" aria-label={lang === 'en' ? 'On this page' : 'En esta página'}>
          {c.groups.map((g) => (
            <a key={g.id} href={`#${g.id}`} className="font-medium underline decoration-1 underline-offset-4 hover:decoration-2">{g.title}</a>
          ))}
        </nav>
      </PageIntro>

      {c.groups.map((g, gi) => (
        <section key={g.id} id={g.id} className={`frame scroll-mt-28 ${gi === 0 ? '' : 'mt-28'}`}>
          <h2 data-split="lines" className="heading max-w-[18ch]">{g.title}</h2>
          <p data-reveal="up" className="mt-6 max-w-[56ch] text-lead leading-snug"><GuideText text={g.lead} lang={lang} /></p>
          <div className="mt-10 grid grid-cols-1 gap-4 md:grid-cols-2 xl:grid-cols-3">
            {g.tours.map((t) => (
              <div key={t.link.key} data-reveal="up" className="flex flex-col bg-surface p-8">
                <h3 className="font-display text-lead leading-tight tracking-[-0.01em]">{t.title}</h3>
                <p className="meta mt-2 text-muted">{t.meta}</p>
                <p className="mt-4">{t.text}</p>
                <OutLinks links={[t.link]} src="tours" lang={lang} className="mt-auto pt-8" />
              </div>
            ))}
          </div>
          {g.note && <p data-reveal="up" className="mt-6 max-w-[60ch]"><GuideText text={g.note} lang={lang} /></p>}
        </section>
      ))}

      <section className="frame mt-28 grid grid-cols-1 gap-12 lg:grid-cols-2">
        <div>
          <h2 data-split="lines" className="heading max-w-[14ch]">{c.ownTitle}</h2>
          <div className="mt-6 max-w-[56ch] space-y-4">
            {c.own.map((p) => (
              <p key={p} data-reveal="up"><GuideText text={p} lang={lang} /></p>
            ))}
          </div>
          <p className="meta mt-8 text-muted">{c.note}</p>
          <p className="meta mt-1 text-muted">{AFFILIATE_NOTE[lang]}</p>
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
