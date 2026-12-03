import Weather from '@/components/Weather';
import type { Metadata } from 'next';
import Link from 'next/link';
import { PHOTOS } from '@/lib/photos';
import { alternates, href, langOf, type Lang } from '@/lib/i18n';
import { JsonLd } from '@/components/Cards';
import { Feature, PageHero } from '@/components/PageHero';
import { SectionTitle } from '@/components/Section';
import { linkHref, linkRel, type OutLink } from '@/lib/go';
import GuideText from '@/components/GuideText';

export async function generateMetadata({ params }: PageProps<'/[lang]/guia-practica'>): Promise<Metadata> {
  const lang = langOf(await params);
  return lang === 'en'
    ? {
        // Las búsquedas de traslado en inglés ("shuttle / pickup / drop off from mexico city to
        // tequisquiapan") caían aquí en posición 55–90 y no en /en/transfers, que es la página para eso:
        // los dos títulos decían "Mexico City to Tequisquiapan" (Search Console, 2 dic 2026). Esta se
        // queda con "travel tips" y el traslado es de /en/transfers.
        title: 'Tequisquiapan travel tips: getting there, when to go and what to know',
        description: 'Practical tips for Tequisquiapan: the direct bus and the drive from Mexico City, the nearest airports, the best time to go, the festival calendar, money and weather.',
        alternates: alternates(lang, '/guia-practica'),
      }
    : {
        title: 'Cómo llegar a Tequisquiapan desde la CDMX y cuándo ir',
        description: 'Cómo llegar a Tequisquiapan desde la CDMX: autobús directo ETN, en auto y casetas, desde el aeropuerto, traslado privado puerta a puerta, y desde Querétaro y Bernal.',
        alternates: alternates(lang, '/guia-practica'),
      };
}

// Cómo llegar: docs/datos/investigacion-transporte-2026-11.md (ETN, SICT, AICM, AIQ; nov 2026). Las
// cifras van fechadas porque cambian. No se recomienda ninguna empresa de traslados por nombre: la
// única con web y precios tiene pocas reseñas. Clima: INEGI y la normal 1971-2000 del SMN
// (estación 22025 Presa Centenario, 17.9 °C de media); temporadas: tequis.travel y prensa
// local, corregidas con docs/datos/investigacion-eventos-2027.md.
// "Preguntas antes de ir" (seguridad, sin auto, tren, inundaciones): docs/datos/investigacion-
// destino-2026-11.md, secciones 3 a 5, con las fuentes en `faqSources`. Las cifras de delitos son
// carpetas del SESNSP (denuncias); las tasas por 100 mil son cálculo propio con el Censo 2020.
// No se publica: el nivel de EE. UU. para Querétaro (el texto oficial no abrió), que DiDi opere en
// Tequis, la ubicación de la estación de San Juan del Río ni la fecha de 2027 del tren (todo
// eso viene de fuentes que no se pudieron revisar).
// Normal 1971-2000 de la estación 22025 Presa Centenario (SMN), de docs/datos/investigacion-destino-2026-11.md.
const CLIMATE = [
  { max: 22.3, min: 4.7, rain: 11.8 },
  { max: 24.2, min: 5.9, rain: 5.6 },
  { max: 27.1, min: 8.5, rain: 7.5 },
  { max: 28.9, min: 11.3, rain: 16.6 },
  { max: 29.8, min: 13.7, rain: 39.0 },
  { max: 27.7, min: 14.5, rain: 83.1 },
  { max: 26.4, min: 13.9, rain: 100.0 },
  { max: 26.2, min: 13.7, rain: 82.3 },
  { max: 25.2, min: 13.1, rain: 75.4 },
  { max: 24.1, min: 10.2, rain: 34.3 },
  { max: 23.7, min: 7.5, rain: 8.5 },
  { max: 22.4, min: 5.6, rain: 7.2 },
];
// Enlaces de cada forma de llegar, en el mismo orden que `routes` (CDMX en autobús, CDMX en auto,
// aeropuerto, traslado privado, Querétaro, Bernal). Pasan por /go/x/<clave> (se miden y llevan el
// afiliado cuando lo hay). Plan: docs/web/busquedas-transporte-2026-11.md.
// Booking (taxi) va en esta página: nada de tours de vino junto a él (docs/negocio/afiliados/booking.md).
// Los tours se enlazan con un link interno a /tours.
const ROUTE_LINKS: Record<Lang, OutLink[][]> = {
  es: [
    [{ key: 'etn-tequis', platform: 'etn', label: 'Horarios y boletos en ETN' }],
    [{ key: 'discovercars-mex', platform: 'discovercars', label: 'Renta un auto en el aeropuerto de la CDMX' }],
    [
      { key: 'booking-taxi', platform: 'booking', label: 'Reserva un taxi desde el aeropuerto' },
      { key: 'discovercars-qro', platform: 'discovercars', label: 'Renta un auto en el aeropuerto de Querétaro' },
    ],
    [{ key: 'booking-taxi', platform: 'booking', label: 'Reserva con precio fijo desde el aeropuerto de la CDMX' }],
    [],
    [],
  ],
  en: [
    [{ key: 'etn-tequis-en', platform: 'etn', label: 'ETN times and tickets' }],
    [{ key: 'discovercars-mex', platform: 'discovercars', label: 'Rent a car at Mexico City airport' }],
    [
      { key: 'booking-taxi', platform: 'booking', label: 'Book an airport taxi' },
      { key: 'discovercars-qro', platform: 'discovercars', label: 'Rent a car at Querétaro airport' },
    ],
    [{ key: 'booking-taxi', platform: 'booking', label: 'Book a fixed-price ride from Mexico City airport' }],
    [],
    [],
  ],
};

const SECTIONS = [
  { id: 'como-llegar', k: 'gettingThere' },
  { id: 'cuando-ir', k: 'when' },
  { id: 'info-util', k: 'info' },
  { id: 'preguntas', k: 'faq' },
] as const;

const COPY = {
  es: {
    heroAlt: 'Calle Niños Héroes en Tequisquiapan',
    title: 'Guía práctica',
    lead: 'Cómo llegar, cuándo ir y lo que conviene saber antes de salir.',
    glance: [
      { k: '175 km', v: 'de la Ciudad de México' },
      { k: '3 h', v: 'en autobús directo desde la CDMX' },
      { k: '1,870 m', v: 'de altitud: noches frescas todo el año' },
      { k: '18 °C', v: 'de temperatura media al año' },
    ],
    jump: 'En esta guía',
    gettingThere: 'Cómo llegar',
    gettingThereLead: 'En el sureste de Querétaro, a unos 175 km de la Ciudad de México.',
    transferLink: '¿Prefieres que te lleven? Ve los [traslados de la CDMX a Tequisquiapan](/traslados): privado puerta a puerta, taxi del aeropuerto y autobús.',
    routes: [
      {
        from: 'Desde la CDMX en autobús',
        key: '3 h · desde $420',
        lines: [
          'La única línea directa es ETN Turistar: sale de la Central de Autobuses del Norte, hace unas 3 horas y tiene varias salidas al día.',
          'En 2026 el boleto costaba desde unos 420 pesos comprado con anticipación, en etn.com.mx o en taquilla.',
          'Llega a la terminal de autobuses de Tequis, a 1.3 km de la parroquia. El regreso a la CDMX sale de la misma terminal.',
        ],
      },
      {
        from: 'Desde la CDMX en auto',
        key: '2 h 30 min',
        lines: [
          'Unos 175 km, de 2 h 30 min a 3 horas según el tráfico.',
          'Autopista México–Querétaro (57D) hasta San Juan del Río y de ahí la carretera federal 120 hacia Tequisquiapan (20 km).',
          'Dos casetas, Tepotzotlán y Palmillas: 226 pesos en auto en 2026. Si el GPS te manda por el Circuito Exterior Mexiquense, son cuatro.',
        ],
      },
      {
        from: 'Desde el aeropuerto',
        key: 'AIQ a 40 min',
        lines: [
          'Ningún aeropuerto tiene autobús directo a Tequis.',
          'Del aeropuerto de la CDMX (AICM), Primera Plus va a Querétaro y a San Juan del Río; de ahí sigues en ETN o en taxi.',
          'El más cercano es el de Querétaro (AIQ), a unos 40 minutos en taxi autorizado o Uber.',
        ],
      },
      {
        from: 'Traslado privado',
        key: 'US$215 a 300',
        lines: [
          'Algunas empresas de la CDMX hacen el viaje puerta a puerta, sencillo o redondo, en sedán o camioneta, y cobran por vehículo: en noviembre de 2026, el sencillo en sedán desde el aeropuerto costaba de unos 215 a 300 dólares.',
          'Pide el precio total, con casetas y tiempo de espera.',
        ],
      },
      {
        from: 'Desde Querétaro',
        key: '62 km · 1 h',
        lines: [
          'Unos 62 km, alrededor de una hora, por la carretera estatal 200, la misma de los viñedos.',
          'En autobús: Flecha Amarilla y Flecha Azul salen de la Terminal de Autobuses (TAQ).',
        ],
      },
      {
        from: 'A la Peña de Bernal',
        key: '40 min en auto',
        lines: ['Unos 40 minutos en auto o Uber.', 'En transporte público no hay ruta directa: camioneta a Ezequiel Montes y ahí otra a Bernal.'],
      },
    ],
    routesNote: 'Tiempos y precios de casetas o autobuses cambian; confírmalos antes de salir.',
    whenAlt: 'Plaza y quiosco de Tequisquiapan',
    when: 'Cuándo ir',
    whenP1:
      'El clima es semiseco templado, con unos 18 °C de promedio anual. Llueve sobre todo de junio a septiembre; diciembre y enero son los meses más fríos y casi no llueve, así que lleva abrigo para las noches.',
    whenP2:
      'Entre semana el pueblo está tranquilo. Los fines de semana, los puentes y las fiestas se llenan, y en diciembre y enero la ocupación hotelera llega al 100%: reserva con tiempo.',
    year: 'El año en Tequis',
    yearLead: 'Lluvia, temperatura y fiestas de cada mes.',
    yearNote: 'Barras: lluvia media del mes. Temperaturas: máxima y mínima medias. Normal 1971-2000 del Servicio Meteorológico Nacional, estación Presa Centenario, en el municipio. Las fechas de las fiestas cambian cada año.',
    months: ['Ene', 'Feb', 'Mar', 'Abr', 'May', 'Jun', 'Jul', 'Ago', 'Sep', 'Oct', 'Nov', 'Dic'],
    fests: [
      'Villa Navideña, hasta el 6',
      'Enamórate en Tequisquiapan',
      'Festival del Artesano',
      'Semana Santa (o en marzo)',
      'Festival del Arte, Queso y Vino',
      'Empiezan las vendimias',
      'Vendimias en los viñedos',
      'Fiesta del Pueblo y Asunción, el 15',
      'Fiestas Patrias',
      'Tejedores de Luz, al final del mes',
      'Tejedores de Luz, hasta el 2',
      'Villa Navideña, desde mediados',
    ],
    calendar: 'Ver el calendario',
    infoAlt: 'Callejón del Piojo',
    info: 'Información útil',
    tips: [
      'El centro se recorre a pie: calles empedradas y callejones como el del Piojo. Lleva calzado cómodo.',
      'Sol fuerte y aire seco: protector solar, sombrero y agua.',
      'Los horarios pueden cambiar en temporada. En cada ficha te decimos si ya confirmamos el horario con el negocio; si no, llama antes de ir.',
      'La Presa Centenario cambia mucho de nivel de un año a otro: hay temporadas en que está casi vacía.',
    ],
    phones: 'Teléfonos',
    emergencies: 'Emergencias',
    tourism: 'Turismo municipal',
    capta: 'Atención al turista del estado (CAPTA)',
    office: 'Oficina de turismo: Andador Independencia 1, Centro.',
    faq: 'Preguntas antes de ir',
    faqLead: 'Seguridad, cómo moverse sin auto, el tren y las lluvias, con cifras oficiales y su fecha.',
    faqs: [
      {
        id: 'seguridad',
        q: '¿Es seguro Tequis?',
        lines: [
          'En 2025 se abrieron 1,483 carpetas de investigación por delitos del fuero común en el municipio, según el Secretariado Ejecutivo del Sistema Nacional de Seguridad Pública (SESNSP): 10.6% menos que en 2024.',
          'Con la población del Censo 2020, son unas 2,054 por cada 100 mil habitantes: menos que el promedio del estado de Querétaro (2,388) y que San Juan del Río (2,219), y más que Ezequiel Montes (unas 1,387). Hubo 3 homicidios dolosos.',
          'Lo más denunciado fueron robos, amenazas, lesiones y violencia familiar. Son delitos denunciados, no todos los que ocurren, y el INEGI no mide la percepción de inseguridad en el municipio.',
          'Canadá pide “un alto grado de precaución” en todo México y no incluye a Querétaro entre las regiones con aviso especial (octubre de 2026).',
          'En temporada vacacional, el Centro de Atención y Protección al Turista (CAPTA) del estado pone módulos en Tequis: 442 238 5033.',
        ],
      },
      {
        id: 'sin-auto',
        q: 'Moverse sin auto',
        lines: [
          'El centro se recorre a pie, y la terminal de autobuses queda a 1.3 km de la parroquia.',
          'Uber funciona, pero la espera puede ser larga. Hay taxis: el directorio de Turismo municipal da varios con teléfono.',
          'No pudimos confirmar que DiDi opere en Tequis.',
          'El tranvía turístico Tram 43 sale del Jardín del Arte a las 12, 2 y 4 de la tarde y dura hora y media.',
          'Taxis, tranvía, estacionamiento y camionetas a los pueblos de al lado: [moverse en Tequis](/moverse).',
        ],
      },
      {
        id: 'tren',
        q: 'El tren México–Querétaro',
        lines: [
          'Está en construcción y no tiene estación en Tequis. Según la Secretaría de Infraestructura, Comunicaciones y Transportes (SICT, diciembre de 2025), sus estaciones serán Huehuetoca, Tula, San Juan del Río, Querétaro Central, El Marqués y La Corregidora.',
          'La más cercana a Tequis será la de San Juan del Río, a unos 30 minutos en auto. La SICT calcula 1 h 20 min de la Ciudad de México a San Juan del Río y unas 2 horas a Querétaro.',
          'Todavía no funciona ni tiene tarifas publicadas. En julio de 2025, la Presidencia informó que la obra avanzaba y que la prospección arqueológica con el INAH iba en 99%.',
        ],
      },
      {
        id: 'inundaciones',
        q: '¿Se inunda Tequis?',
        lines: [
          'No cada año. Pasó del 18 al 21 de septiembre y del 1 al 3 de octubre de 2021, y el 7 de septiembre de 2025: lluvias extraordinarias en la cuenca llenaron la Presa Centenario, río arriba del pueblo, y el río San Juan se desbordó.',
          'Se afecta lo que está junto al río: el Parque La Pila, calles del centro cercanas al cauce, Los Sabinos, La Magdalena, Los Claustros y algunos hoteles y balnearios de la ribera. En los dos años, el agua llegó también al centro histórico.',
          'En 2025 se evacuaron las zonas de riesgo; según la prensa, cerca del 10% de los hoteles tomó medidas preventivas y la mayoría de los atractivos siguió abierta.',
          'En 2026 no encontramos reportes de inundaciones en el pueblo. Si viajas en septiembre o a principios de octubre y ha llovido fuerte, revisa los avisos de Protección Civil de Tequisquiapan y de la Conagua.',
        ],
      },
    ],
    sourcesLabel: 'Fuentes',
    faqSources: [
      { label: 'SESNSP: incidencia delictiva municipal (septiembre de 2026)', url: 'https://www.gob.mx/sesnsp/acciones-y-programas/datos-abiertos-de-incidencia-delictiva' },
      { label: 'INEGI: Censo 2020 en Querétaro', url: 'https://www.inegi.org.mx/contenidos/saladeprensa/boletines/2021/EstSociodemo/ResultCenso2020_Qro.pdf' },
      { label: 'INEGI: Censo 2020, localidades', url: 'https://www.inegi.org.mx/contenidos/programas/ccpv/2020/datosabiertos/iter/iter_22_cpv2020_csv.zip' },
      { label: 'Gobierno de Canadá: México (octubre de 2026)', url: 'https://travel.gc.ca/destinations/mexico' },
      { label: 'queretaro.travel: CAPTA', url: 'https://queretaro.travel/lugares/get-to-know-capture-and-improve-your-experience-in-queretaro/?lang=en' },
      { label: 'Uber: Tequisquiapan', url: 'https://www.uber.com/global/en/r/cities/tequisquiapan-qt-mx/' },
      { label: 'Directorio Tequisquiapan 2025 (PDF)', url: 'https://tequis.travel/wp-content/uploads/2025/10/Directorio-Tequisquiapan-2025.pdf' },
      { label: 'tequis.travel: Qué hacer (tranvía)', url: 'https://tequis.travel/que_hacer_tequisquiapan/' },
      { label: 'SICT: Tren Ciudad de México–Querétaro (diciembre de 2025)', url: 'http://www.gob.mx/sict/prensa/tren-ciudad-de-mexico-queretaro-beneficiara-a-10-millones-de-pasajeros-al-ano-artf' },
      { label: 'Presidencia: avance de la obra (julio de 2025)', url: 'http://www.gob.mx/presidencia/prensa/avanza-construccion-de-trenes-mexico-pachuca-y-mexico-queretaro-generaran-260-mil-empleos-este-ano' },
      { label: 'Uno TV: inundación de septiembre de 2021', url: 'https://www.unotv.com/estados/queretaro/queretaro-tequisquiapan-comienza-a-levantarse-tras-inundacion/' },
      { label: 'Uno TV: alerta roja de octubre de 2021', url: 'https://www.unotv.com/estados/queretaro/tequisquiapan-y-san-juan-del-rio-en-alerta-roja-por-posibles-inundaciones/' },
      { label: 'N+: evacuación del centro (septiembre de 2025)', url: 'https://www.nmas.com.mx/queretaro/clima/desbordamiento-de-la-presa-centenario-genero-la-evacuacion-del-centro-de-tequisquiapan/' },
      { label: 'La Verdad: desbordamiento de la Presa Centenario (septiembre de 2025)', url: 'https://laverdadnoticias.com/ultimas-noticias/mexico/inundaciones-en-tequisquiapan-viviendas-afectadas-tras-el-desbordamiento-de-la-presa-el-centenario' },
      { label: 'El Congresista: turismo tras la inundación (septiembre de 2025)', url: 'https://elcongresista.mx/politica/nacional/tequisquiapan-control-inundaciones-turismo' },
    ],
    mapTitle: 'Ya en el pueblo, todo en el mapa',
    seeMap: 'Ver el mapa',
    stay: 'Dónde dormir',
    eat: 'Dónde comer',
  },
  en: {
    heroAlt: 'Calle Niños Héroes in Tequisquiapan',
    title: 'Travel tips',
    lead: 'How to get there, when to go and what to know before you leave.',
    glance: [
      { k: '175 km', v: 'from Mexico City (110 miles)' },
      { k: '3 h', v: 'by direct bus from Mexico City' },
      { k: '1,870 m', v: 'above sea level: cool nights all year' },
      { k: '18 °C', v: 'average temperature (64 °F)' },
    ],
    jump: 'In this guide',
    gettingThere: 'Getting there',
    gettingThereLead: 'In southeastern Querétaro, about 175 km from Mexico City.',
    transferLink: 'Rather be driven? See [shuttle and private transfers from Mexico City to Tequisquiapan](/traslados), with pickup at the airport or your hotel.',
    routes: [
      {
        from: 'Mexico City by bus',
        key: '3 h · from MX$420',
        lines: [
          "The only direct line is ETN Turistar: it leaves from Mexico City's Central del Norte bus station, takes about 3 hours and runs several times a day.",
          'In 2026 tickets started at around 420 pesos when booked early, on etn.com.mx or at the counter.',
          'Buses arrive at the Tequis bus terminal, 1.3 km from the parish church. Buses back to Mexico City leave from the same terminal.',
        ],
      },
      {
        from: 'Mexico City by car',
        key: '2.5 hours',
        lines: [
          'About 175 km, 2.5 to 3 hours depending on traffic.',
          'Take the Mexico–Querétaro highway (57D) to San Juan del Río, then federal highway 120 to Tequisquiapan (20 km).',
          'Two toll booths, Tepotzotlán and Palmillas: 226 pesos for a car in 2026. If your GPS routes you over the Circuito Exterior Mexiquense, you pay four.',
        ],
      },
      {
        from: 'From the airport',
        key: 'QRO is 40 min away',
        lines: [
          'No airport has a direct bus to Tequis.',
          'From Mexico City airport (AICM), Primera Plus buses go to Querétaro and San Juan del Río; continue from there by ETN or taxi.',
          'The closest airport is Querétaro (QRO), about 40 minutes away by authorized airport taxi or Uber.',
        ],
      },
      {
        from: 'Private transfer',
        key: 'US$215–300',
        lines: [
          'Some Mexico City companies offer door-to-door transfers, one way or round trip, by sedan or van, priced per vehicle: in November 2026, a one-way sedan from the airport cost about US$215 to 300.',
          'Ask for the total price, including tolls and waiting time.',
        ],
      },
      {
        from: 'From Querétaro',
        key: '62 km · 1 h',
        lines: ['About 62 km, roughly an hour, on state highway 200, the same road as the wineries.', 'By bus: Flecha Amarilla and Flecha Azul leave from the bus terminal (TAQ).'],
      },
      {
        from: 'To the Peña de Bernal',
        key: '40 min by car',
        lines: ['About 40 minutes by car or Uber.', 'There is no direct public transport: take a van to Ezequiel Montes and change there for Bernal.'],
      },
    ],
    routesNote: 'Travel times and toll or bus prices change; check them before you leave.',
    whenAlt: 'Plaza and bandstand in Tequisquiapan',
    when: 'When to go',
    whenP1:
      'The climate is mild and semi-dry, averaging about 18 °C (64 °F) a year. Most rain falls from June to September; December and January are the coldest months and barely see any rain, so bring a jacket for the evenings.',
    whenP2: 'Weekdays are quiet. Weekends, long weekends and festivals fill up, and in December and January hotels are fully booked: book early.',
    year: 'The year in Tequis',
    yearLead: 'Rain, temperature and festivals, month by month.',
    yearNote: 'Bars: average monthly rainfall. Temperatures: average high and low. 1971–2000 normals from Mexico’s National Weather Service, Presa Centenario station, in the municipality. Festival dates change every year.',
    months: ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'],
    fests: [
      'Christmas Village, to the 6th',
      'Enamórate festival',
      'Artisan Festival',
      'Holy Week (or in March)',
      'Art, Cheese and Wine Festival',
      'Grape harvests begin',
      'Harvest festivals at the vineyards',
      'Town fair and Assumption, on the 15th',
      'Independence festivities',
      'Tejedores de Luz, late in the month',
      'Tejedores de Luz, to the 2nd',
      'Christmas Village, from mid-month',
    ],
    calendar: 'See the calendar',
    infoAlt: 'Callejón del Piojo',
    info: 'Useful info',
    tips: [
      'The center is best on foot: cobblestone streets and alleys like the Callejón del Piojo. Wear comfortable shoes.',
      'Strong sun and dry air: sunscreen, a hat and water.',
      'Hours may change in high season. Each listing says whether we’ve confirmed the hours with the business; if not, call before you go.',
      'The water level of the Presa Centenario reservoir varies a lot from year to year: some seasons it is almost empty.',
    ],
    phones: 'Phone numbers',
    emergencies: 'Emergencies',
    tourism: 'Municipal tourism office',
    capta: 'State tourist assistance (CAPTA)',
    office: 'Tourism office: Andador Independencia 1, Centro.',
    faq: 'Questions before you go',
    faqLead: 'Safety, getting around without a car, the train and the rains, with official figures and their dates.',
    faqs: [
      {
        id: 'seguridad',
        q: 'Is Tequis safe?',
        lines: [
          'In 2025, 1,483 criminal investigations into state-level (fuero común) crimes were opened in the municipality, according to the SESNSP, Mexico’s national public security system: 10.6% fewer than in 2024.',
          'Using the 2020 census population, that is about 2,054 per 100,000 residents: below the Querétaro state average (2,388) and San Juan del Río (2,219), and above Ezequiel Montes (about 1,387). There were 3 intentional homicides.',
          'The most reported crimes were theft, threats, assault and domestic violence. These are reported crimes, not every crime that happens, and INEGI does not measure perceived insecurity in the municipality.',
          'Canada advises “a high degree of caution” for all of Mexico and does not list Querétaro among the regions with a specific advisory (October 2026).',
          'During vacation periods, the state’s Tourist Assistance and Protection Center (CAPTA) sets up booths in Tequis: 442 238 5033.',
        ],
      },
      {
        id: 'sin-auto',
        q: 'Getting around without a car',
        lines: [
          'The center is walkable, and the bus terminal is 1.3 km from the parish church.',
          'Uber works, but the wait can be long. There are taxis: the municipal tourism directory lists several with phone numbers.',
          'We couldn’t confirm that DiDi operates in Tequis.',
          'The Tram 43 tourist trolley leaves from the Jardín del Arte at noon, 2 and 4 p.m. and takes an hour and a half.',
          'Taxis, the trolley, parking and vans to nearby towns: [getting around Tequis](/moverse).',
        ],
      },
      {
        id: 'tren',
        q: 'The Mexico City–Querétaro train',
        lines: [
          'It is under construction and has no station in Tequis. According to the federal transportation ministry (SICT, December 2025), its stations will be Huehuetoca, Tula, San Juan del Río, Querétaro Central, El Marqués and La Corregidora.',
          'The closest to Tequis will be San Juan del Río, about 30 minutes away by car. The SICT estimates 1 h 20 min from Mexico City to San Juan del Río and about 2 hours to Querétaro.',
          'It is not running yet and has no published fares. In July 2025, the Mexican presidency reported that construction was moving forward and that the archaeological survey with INAH was 99% complete.',
        ],
      },
      {
        id: 'inundaciones',
        q: 'Does Tequis flood?',
        lines: [
          'Not every year. It happened from September 18 to 21 and October 1 to 3, 2021, and on September 7, 2025: extraordinary rain in the watershed filled the Presa Centenario reservoir, upstream of town, and the San Juan River overflowed.',
          'What floods is what lies along the river: Parque La Pila, downtown streets near the riverbed, Los Sabinos, La Magdalena, Los Claustros and some riverside hotels and balnearios. Both years, the water also reached the historic center.',
          'In 2025 the risk areas were evacuated; according to the press, about 10% of hotels took precautions and most attractions stayed open.',
          'We found no reports of flooding in town in 2026. If you travel in September or early October after heavy rain, check the alerts from Tequisquiapan Civil Protection and Conagua, the national water authority.',
        ],
      },
    ],
    sourcesLabel: 'Sources',
    faqSources: [
      { label: 'SESNSP: crime by municipality (September 2026)', url: 'https://www.gob.mx/sesnsp/acciones-y-programas/datos-abiertos-de-incidencia-delictiva' },
      { label: 'INEGI: 2020 census in Querétaro', url: 'https://www.inegi.org.mx/contenidos/saladeprensa/boletines/2021/EstSociodemo/ResultCenso2020_Qro.pdf' },
      { label: 'INEGI: 2020 census, localities', url: 'https://www.inegi.org.mx/contenidos/programas/ccpv/2020/datosabiertos/iter/iter_22_cpv2020_csv.zip' },
      { label: 'Government of Canada: Mexico (October 2026)', url: 'https://travel.gc.ca/destinations/mexico' },
      { label: 'queretaro.travel: CAPTA', url: 'https://queretaro.travel/lugares/get-to-know-capture-and-improve-your-experience-in-queretaro/?lang=en' },
      { label: 'Uber: Tequisquiapan', url: 'https://www.uber.com/global/en/r/cities/tequisquiapan-qt-mx/' },
      { label: 'Tequisquiapan 2025 directory (PDF)', url: 'https://tequis.travel/wp-content/uploads/2025/10/Directorio-Tequisquiapan-2025.pdf' },
      { label: 'tequis.travel: What to do (trolley)', url: 'https://tequis.travel/que_hacer_tequisquiapan/' },
      { label: 'SICT: Mexico City–Querétaro train (December 2025)', url: 'http://www.gob.mx/sict/prensa/tren-ciudad-de-mexico-queretaro-beneficiara-a-10-millones-de-pasajeros-al-ano-artf' },
      { label: 'Presidency: construction progress (July 2025)', url: 'http://www.gob.mx/presidencia/prensa/avanza-construccion-de-trenes-mexico-pachuca-y-mexico-queretaro-generaran-260-mil-empleos-este-ano' },
      { label: 'Uno TV: September 2021 flood', url: 'https://www.unotv.com/estados/queretaro/queretaro-tequisquiapan-comienza-a-levantarse-tras-inundacion/' },
      { label: 'Uno TV: October 2021 red alert', url: 'https://www.unotv.com/estados/queretaro/tequisquiapan-y-san-juan-del-rio-en-alerta-roja-por-posibles-inundaciones/' },
      { label: 'N+: downtown evacuation (September 2025)', url: 'https://www.nmas.com.mx/queretaro/clima/desbordamiento-de-la-presa-centenario-genero-la-evacuacion-del-centro-de-tequisquiapan/' },
      { label: 'La Verdad: Presa Centenario overflows (September 2025)', url: 'https://laverdadnoticias.com/ultimas-noticias/mexico/inundaciones-en-tequisquiapan-viviendas-afectadas-tras-el-desbordamiento-de-la-presa-el-centenario' },
      { label: 'El Congresista: tourism after the flood (September 2025)', url: 'https://elcongresista.mx/politica/nacional/tequisquiapan-control-inundaciones-turismo' },
    ],
    mapTitle: 'Once in town, it’s all on the map',
    seeMap: 'See the map',
    stay: 'Where to stay',
    eat: 'Where to eat',
  },
};

// Preguntas para los datos estructurados (FAQPage): las mismas tarjetas de "Cómo llegar" y de
// "Preguntas antes de ir", con el encabezado escrito como la pregunta que la gente teclea ("cómo
// llegar a tequisquiapan desde cdmx", Search Console, nov 2026). Las respuestas son el texto visible
// de cada tarjeta, sin agregar nada. Van en el mismo orden que `routes` y por `id` de `faqs`.
const SCHEMA_QUESTIONS: Record<Lang, { routes: string[]; faqs: Record<string, string> }> = {
  es: {
    routes: [
      '¿Cómo llegar a Tequisquiapan desde la CDMX en autobús?',
      '¿Cómo llegar a Tequisquiapan desde la CDMX en auto?',
      '¿Cómo llegar a Tequisquiapan desde el aeropuerto?',
      '¿Hay traslado privado de la CDMX a Tequisquiapan?',
      '¿Cómo llegar a Tequisquiapan desde Querétaro?',
      '¿Cómo ir de Tequisquiapan a la Peña de Bernal?',
    ],
    faqs: {
      seguridad: '¿Es seguro Tequisquiapan?',
      'sin-auto': '¿Cómo moverse en Tequisquiapan sin auto?',
      tren: '¿El tren México–Querétaro llega a Tequisquiapan?',
      inundaciones: '¿Se inunda Tequisquiapan?',
    },
  },
  en: {
    routes: [
      'How do I get from Mexico City to Tequisquiapan by bus?',
      'How do I drive from Mexico City to Tequisquiapan?',
      'How do I get to Tequisquiapan from the airport?',
      'Is there a private transfer from Mexico City to Tequisquiapan?',
      'How do I get to Tequisquiapan from Querétaro?',
      'How do I get from Tequisquiapan to the Peña de Bernal?',
    ],
    faqs: {
      seguridad: 'Is Tequisquiapan safe?',
      'sin-auto': 'How do I get around Tequisquiapan without a car?',
      tren: 'Does the Mexico City–Querétaro train stop in Tequisquiapan?',
      inundaciones: 'Does Tequisquiapan flood?',
    },
  },
};

export default async function GuiaPracticaPage({ params }: PageProps<'/[lang]/guia-practica'>) {
  const lang = langOf(await params);
  const c = COPY[lang];
  const q = SCHEMA_QUESTIONS[lang];
  const answer = (name: string | undefined, lines: string[]) =>
    name ? [{ '@type': 'Question', name, acceptedAnswer: { '@type': 'Answer', text: lines.join(' ').replace(/\[([^\]]+)\]\([^)]+\)/g, '$1') } }] : [];
  const faqJsonLd = {
    '@context': 'https://schema.org',
    '@type': 'FAQPage',
    inLanguage: lang === 'en' ? 'en' : 'es-MX',
    mainEntity: [
      ...c.routes.flatMap((r, i) => answer(q.routes[i], r.lines)),
      ...c.faqs.flatMap((f) => answer(q.faqs[f.id], f.lines)),
    ],
  };
  return (
    <>
      <JsonLd data={faqJsonLd} />
      <PageHero photo={PHOTOS.calleNinosHeroes} alt={c.heroAlt} title={c.title} lead={c.lead} />

      <section data-cursor-dark className="on-dark bg-green py-20 text-white" aria-label={c.jump}>
        <div className="frame">
          <dl data-reveal="stagger" className="grid grid-cols-2 gap-x-6 gap-y-10 lg:grid-cols-4">
            {c.glance.map((g) => (
              <div key={g.k}>
                <dt className="font-display text-head leading-none tracking-[-0.02em]">{g.k}</dt>
                <dd className="mt-3 max-w-[22ch] text-white/80">{g.v}</dd>
              </div>
            ))}
          </dl>
          <nav data-reveal="up" className="mt-14 flex flex-wrap gap-2" aria-label={c.jump}>
            {SECTIONS.map((x) => (
              <a key={x.id} href={`#${x.id}`} className="btn-outline">{c[x.k]}</a>
            ))}
          </nav>
        </div>
      </section>

      <section id="como-llegar" className="frame scroll-mt-28 pt-32">
        <SectionTitle title={c.gettingThere} lead={c.gettingThereLead} />
        <p className="mt-6 max-w-[60ch]"><GuideText text={c.transferLink} lang={lang} /></p>
        <div data-reveal="stagger" className="mt-14 grid grid-cols-1 gap-2 md:grid-cols-2 lg:grid-cols-3">
          {c.routes.map(({ from, key, lines }, i) => (
            <div key={from} className="flex flex-col bg-surface p-8">
              <h3 className="font-display text-lead leading-tight tracking-[-0.01em]">{from}</h3>
              <p className="mt-3 font-display text-title leading-none tracking-[-0.02em] text-green">{key}</p>
              <ul className="mt-6 space-y-3">
                {lines.map((l) => (
                  <li key={l}><GuideText text={l} lang={lang} /></li>
                ))}
              </ul>
              {(ROUTE_LINKS[lang][i] ?? []).length > 0 && (
                <ul className="mt-auto space-y-2 pt-6">
                  {ROUTE_LINKS[lang][i].map((l) => (
                    <li key={l.key}>
                      {/* Sin rel="noreferrer": lib/go.ts. */}
                      <a href={linkHref(l.key, 'guia-practica', lang)} target="_blank" rel={linkRel(l.platform)} className="font-medium underline decoration-1 underline-offset-4 hover:decoration-2">
                        {l.label}
                      </a>
                    </li>
                  ))}
                </ul>
              )}
              {i === 3 && (
                <Link href={href(lang, '/traslados')} className="mt-2 font-medium underline decoration-1 underline-offset-4 hover:decoration-2">
                  {lang === 'en' ? 'All transfer options' : 'Todas las opciones de traslado'}
                </Link>
              )}
              {i === 4 && (
                <Link href={href(lang, '/traslados/queretaro')} className="mt-2 font-medium underline decoration-1 underline-offset-4 hover:decoration-2">
                  {lang === 'en' ? 'Buses, last bus and airport taxi' : 'Camiones, último autobús y taxi del aeropuerto'}
                </Link>
              )}
              {i === 5 && (
                <Link href={href(lang, '/tours')} className="mt-2 font-medium underline decoration-1 underline-offset-4 hover:decoration-2">
                  {lang === 'en' ? 'All tours' : 'Todos los tours'}
                </Link>
              )}
            </div>
          ))}
        </div>
        <p className="meta mt-6 text-muted">{c.routesNote}</p>
      </section>

      <Feature id="cuando-ir" photo={PHOTOS.quiosco} alt={c.whenAlt} title={c.when}>
        <p>{c.whenP1}</p>
        <p>{c.whenP2}</p>
        <Link href={href(lang, '/eventos')} className="btn-outline">{c.calendar}</Link>
      </Feature>

      <section className="frame pb-16" aria-labelledby="anio-title">
        <SectionTitle id="anio-title" title={c.year} lead={c.yearLead} />
        <ol data-reveal="stagger" className="mt-14 grid grid-cols-3 gap-x-2 gap-y-10 sm:grid-cols-4 lg:grid-cols-12">
          {CLIMATE.map((m, i) => (
            <li key={c.months[i]} className="flex flex-col">
              <div className="flex h-32 items-end bg-surface" aria-hidden="true">
                <div className="w-full bg-sage" style={{ height: `${Math.max(4, m.rain)}%` }} />
              </div>
              <p className="mt-3 font-display text-lead leading-none">{c.months[i]}</p>
              <p className="meta mt-2 text-muted">
                {Math.round(m.rain)} mm · {Math.round(m.max)}° / {Math.round(m.min)}°
              </p>
              <p className="meta mt-2 leading-snug text-green">{c.fests[i]}</p>
            </li>
          ))}
        </ol>
        <p className="meta mt-8 max-w-[80ch] text-muted">{c.yearNote}</p>
      </section>

      <Weather lang={lang} title={lang === 'en' ? 'The next few days' : 'Los próximos días'} className="frame pb-16 pt-12" />

      <Feature id="info-util" photo={PHOTOS.callejonPiojo} alt={c.infoAlt} title={c.info} reverse>
        <ul className="list-disc space-y-3 pl-5">
          {c.tips.map((tip) => (
            <li key={tip}>{tip}</li>
          ))}
        </ul>
        <div className="bg-surface p-8">
          <h3 className="font-display text-lead leading-none">{c.phones}</h3>
          <ul className="mt-6 space-y-5">
            {[
              { label: c.emergencies, tel: '911', shown: '911' },
              { label: c.tourism, tel: '+524142651999', shown: '414 265 1999' },
              { label: c.capta, tel: '+524422385033', shown: '442 238 5033' },
            ].map((t) => (
              <li key={t.tel}>
                <p className="meta text-muted">{t.label}</p>
                <a href={`tel:${t.tel}`} className="font-display text-title leading-tight tracking-[-0.01em] hover:underline">{t.shown}</a>
              </li>
            ))}
          </ul>
          <p className="meta mt-6 text-muted">{c.office}</p>
        </div>
      </Feature>

      <section id="preguntas" className="frame scroll-mt-28 pt-16">
        <SectionTitle title={c.faq} lead={c.faqLead} />
        <div data-reveal="stagger" className="mt-14 grid grid-cols-1 gap-2 lg:grid-cols-2">
          {c.faqs.map(({ id, q, lines }) => (
            <div key={id} id={id} className="scroll-mt-28 bg-surface p-8 sm:p-10">
              <h3 className="font-display text-title leading-tight tracking-[-0.01em]">{q}</h3>
              <ul className="mt-6 max-w-[60ch] space-y-3">
                {lines.map((l) => (
                  <li key={l}>{l}</li>
                ))}
              </ul>
            </div>
          ))}
        </div>
        <p className="meta mt-6 max-w-[80ch] text-muted">
          {c.sourcesLabel}:{' '}
          {c.faqSources.map((s, i) => (
            <span key={s.url}>
              {i > 0 && ' · '}
              <a href={s.url} target="_blank" rel="noopener noreferrer" className="hover:text-ink hover:underline">{s.label}</a>
            </span>
          ))}
        </p>
      </section>

      <section data-cursor-dark className="on-dark -mb-40 mt-16 bg-green py-28 text-white" aria-labelledby="mapa-title">
        <div className="frame">
          <h2 id="mapa-title" data-split="lines" className="heading max-w-[14ch]">{c.mapTitle}</h2>
          <div data-reveal="up" className="mt-10 flex flex-wrap gap-3">
            <Link href={href(lang, '/mapa')} className="btn">{c.seeMap}</Link>
            <Link href={href(lang, '/lugares/hospedaje')} className="btn-outline">{c.stay}</Link>
            <Link href={href(lang, '/lugares/gastronomia')} className="btn-outline">{c.eat}</Link>
          </div>
        </div>
      </section>
    </>
  );
}
