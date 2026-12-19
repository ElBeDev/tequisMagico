import type { Lang } from './i18n';

// Programas día por día de eventos grandes, para su ficha (/evento/<slug>): horarios de cada atracción y
// actividades con hora y lugar. Se llaman por el id del evento (el slug cambia si se renombra en el panel).
// Search Console (dic 2026): "villa navideña tequisquiapan" entra por la ficha del evento, no por la
// guía, y la gente busca horarios y programa. Solo datos de la fuente, tal como los publica el municipio.
//
// Fuente de la Villa Navideña 2026: programa oficial que Tequisquiapan.travel publicó en Facebook el 12 dic
// 2026 (8 carteles), cotejado con Amanecer y AlertaQro del mismo día. El municipio avisa que puede cambiar
// sin previo aviso: al cambiar, se corrige aquí y en la guía de Navidad (lib/guides.ts y guides-en.ts).

type Text = { es: string; en: string };
const same = (s: string): Text => ({ es: s, en: s });

const VENUES = {
  plaza: same('Plaza Miguel Hidalgo'),
  pila: same('Parque La Pila'),
  centroSeis: same('Calle Centro Seis'),
  auditorio: { es: 'Auditorio Municipal', en: 'Auditorio Municipal (town auditorium)' },
  centroCultural: { es: 'Rejas del Centro Cultural', en: 'Centro Cultural railings' },
  juarez: same('Calle Juárez'),
  ninosHeroes: same('Andador Niños Héroes'),
  jardinArte: same('Jardín del Arte'),
  parador: same('Parador Artesanal Luis Donaldo Colosio'),
} satisfies Record<string, Text>;
type Venue = keyof typeof VENUES;

export type ProgramItem = { time: string; title: Text; venue: Venue };
export type ProgramDay = { date: string; items: ProgramItem[] };
export type ProgramHour = { what: Text; venue: Venue; when: Text };
export type ProgramVideo = { url: string; poster: string; title: Text; date: string };
export type EventProgram = {
  seo: { es: { title: string; description: string }; en: { title: string; description: string } };
  intro: Text;
  hours: ProgramHour[];
  days: ProgramDay[];
  /** Reels públicos del organizador: se ven con el reproductor de Facebook, que carga solo al darle play. */
  videos?: ProgramVideo[];
  note: Text;
  source: { label: Text; url: string };
};

export const venueName = (v: Venue, lang: Lang) => VENUES[v][lang];

const i = (time: string, title: Text | string, venue: Venue = 'plaza'): ProgramItem => ({
  time,
  title: typeof title === 'string' ? same(title) : title,
  venue,
});

const VILLA_DAYS: ProgramDay[] = [
  { date: '2026-12-13', items: [
    i('12:00', { es: 'Exposición “Pieza Única: Colección de invierno”, de artistas locales (hasta las 19:00)', en: '“Pieza Única: Colección de invierno” exhibition by local artists (until 7 p.m.)' }, 'centroSeis'),
    i('18:00', 'Coros de Tequisquiapan'),
    i('20:00', { es: 'Encendido del árbol navideño', en: 'Christmas tree lighting' }),
    i('20:00', 'Jazz Christmas: Lueur Quartet'),
  ] },
  { date: '2026-12-14', items: [
    i('18:00', { es: 'Canto y baile de la Escuela Centro Unión', en: 'Singing and dance by the Escuela Centro Unión' }),
    i('18:30', { es: 'Orquesta Comunitaria de Tequisquiapan', en: 'Tequisquiapan Community Orchestra' }),
    i('19:00', { es: '“Alicia y la magia de la Navidad”, espectáculo sobre hielo', en: '“Alicia y la magia de la Navidad”, a show on ice' }, 'pila'),
  ] },
  { date: '2026-12-15', items: [
    i('18:00', { es: 'Ballet del Centro Cultural de Tequisquiapan', en: 'Centro Cultural de Tequisquiapan ballet' }),
    i('19:00', { es: 'Concierto navideño del Centro Escolar Cadereyta', en: 'Christmas concert by the Centro Escolar Cadereyta' }),
    i('20:00', { es: 'Mayca, cantante versátil', en: 'Mayca, singer' }),
  ] },
  { date: '2026-12-16', items: [
    i('20:00', { es: 'Gerardo Ruiz: trova y villancicos', en: 'Gerardo Ruiz: trova and Christmas carols' }),
  ] },
  { date: '2026-12-17', items: [
    i('17:00', { es: '“Pastorela en diez cuadros”: avance del taller de teatro del Centro Cultural', en: '“Pastorela en diez cuadros”: a preview by the Centro Cultural theater workshop' }),
    i('17:30', { es: 'Inauguración de “Geometría de invierno”, fotografía de Erick Amundsen', en: 'Opening of “Geometría de invierno”, photographs by Erick Amundsen' }, 'centroCultural'),
    i('20:00', { es: 'Banda del Estado de Querétaro', en: 'Querétaro State Band' }),
  ] },
  { date: '2026-12-18', items: [
    i('17:00', { es: 'Aaron, dueto versátil', en: 'Aaron, duo' }, 'auditorio'),
    i('17:00', 'Louis Lara', 'pila'),
    i('18:00', 'Trío Armonía Queretana'),
    i('19:00', { es: 'Festival de la Alegría: desfile navideño', en: 'Festival de la Alegría: Christmas parade' }, 'juarez'),
    i('20:00', { es: 'Sonora Calle 8: cumbia y salsa', en: 'Sonora Calle 8: cumbia and salsa' }),
  ] },
  { date: '2026-12-19', items: [
    i('12:00', { es: 'Apertura del Museo del Nacimiento (a un costado del Auditorio)', en: 'Opening of the Museo del Nacimiento, a nativity museum (next to the Auditorio)' }, 'ninosHeroes'),
    i('15:00', { es: '“Memorias de la Navidad en Tequisquiapan”, con Juan Carlos Hernández Nieves', en: '“Memorias de la Navidad en Tequisquiapan” (Christmas memories), with Juan Carlos Hernández Nieves' }),
    i('16:00', { es: 'Artistas de circo', en: 'Circus artists' }, 'auditorio'),
    i('17:00', 'DJ Anubis', 'pila'),
    i('18:00', 'DJ Aesok', 'pila'),
    i('18:00', 'Lalo Díaz'),
    i('18:00', { es: 'Concierto de música de los Balcanes', en: 'Balkan music concert' }, 'centroSeis'),
    i('19:00', 'DJ Ivy', 'pila'),
    i('19:00', { es: 'Presentación del libro “Un Tequis por Descubrir”, de Samantha Santana', en: 'Launch of the book “Un Tequis por Descubrir” by Samantha Santana' }, 'pila'),
    i('20:00', 'DJ Mr Dan', 'pila'),
  ] },
  { date: '2026-12-20', items: [
    i('17:00', { es: 'Marisol Barrón, cantante versátil', en: 'Marisol Barrón, singer' }),
    i('17:00', 'Daniel Sax', 'auditorio'),
    i('17:00', 'Trío Regiones Huastecas', 'pila'),
    i('17:00', { es: 'Inauguración de la exposición “Pieza Única: Colección de invierno”, de artistas locales', en: 'Opening of the “Pieza Única: Colección de invierno” exhibition by local artists' }, 'centroSeis'),
    i('18:00', { es: 'Pastorela “Entre diablos y pastores”', en: '“Entre diablos y pastores”, a pastorela (nativity play)' }),
    i('20:00', { es: 'Litio, grupo de rock', en: 'Litio, rock band' }),
  ] },
  { date: '2026-12-21', items: [
    i('18:00', { es: 'Wilfrido Peña, cantante', en: 'Wilfrido Peña, singer' }),
    i('20:00', { es: 'Mayca, cantante versátil', en: 'Mayca, singer' }),
  ] },
  { date: '2026-12-22', items: [i('18:00', 'Kü: rock pop')] },
  { date: '2026-12-23', items: [
    i('18:00', { es: 'Thama: rock alternativo', en: 'Thama: alternative rock' }),
    i('20:00', { es: 'Goretti, cantante versátil', en: 'Goretti, singer' }),
  ] },
  { date: '2026-12-24', items: [i('18:00', { es: 'Gemah, grupo versátil', en: 'Gemah, band' })] },
  { date: '2026-12-25', items: [
    i('17:00', { es: 'Maggy Morales, cantante versátil', en: 'Maggy Morales, singer' }, 'pila'),
    i('18:00', 'Daniel Sax Quartet: jazz pop'),
    i('20:00', 'Overdrive: rock pop'),
  ] },
  { date: '2026-12-26', items: [
    i('16:00', { es: 'Artistas de circo', en: 'Circus artists' }),
    i('17:00', 'DJ Padi', 'pila'),
    i('18:00', 'Carretera 120 Blues'),
    i('18:00', 'DJ Alan Jimenez', 'pila'),
    i('19:00', 'DJ Diana Gil', 'pila'),
    i('19:00', 'Carmesí', 'centroSeis'),
    i('20:00', 'DJ Larry', 'pila'),
    i('20:00', { es: 'Tributo a José José', en: 'José José tribute' }),
  ] },
  { date: '2026-12-27', items: [
    i('17:00', { es: 'Títeres: “Una Navidad con Santa”', en: 'Puppet show: “Una Navidad con Santa”' }),
    i('17:00', 'Daniel Sax', 'auditorio'),
    i('17:00', { es: 'Trío Huasteco Sembradores del Son', en: 'Trío Huasteco Sembradores del Son (son huasteco)' }, 'pila'),
    i('18:00', { es: 'Pepe Cortés, cantante versátil', en: 'Pepe Cortés, singer' }),
    i('20:00', 'Pulso Band: rock'),
  ] },
  { date: '2026-12-28', items: [
    i('18:00', { es: 'David Escobar, cantante urbano', en: 'David Escobar, urban singer' }),
    i('20:00', { es: 'Mayca, cantante versátil', en: 'Mayca, singer' }),
  ] },
  { date: '2026-12-29', items: [i('18:00', { es: 'Thama: rock alternativo', en: 'Thama: alternative rock' })] },
  { date: '2026-12-30', items: [i('20:00', { es: 'Noche sonidera con Sótanos Club Ritmo y Sabor', en: 'Sonidero night with Sótanos Club Ritmo y Sabor' })] },
  { date: '2026-12-31', items: [
    i('13:00', { es: '“Ceremonia del poder de la gratitud”', en: '“Ceremonia del poder de la gratitud” (gratitude ceremony)' }),
    i('20:00', 'The Issues'),
    i('23:00', 'DJ Diana Gil'),
    i('24:00', { es: 'Recibimiento del Año Nuevo', en: 'New Year’s welcome' }),
  ] },
  { date: '2027-01-01', items: [
    i('17:00', 'Dueto Euforia'),
    i('17:00', { es: 'Maggy Morales, cantante versátil', en: 'Maggy Morales, singer' }, 'pila'),
    i('19:00', 'Carmesí Rock'),
  ] },
  { date: '2027-01-02', items: [
    i('16:00', { es: 'Artistas de circo', en: 'Circus artists' }, 'auditorio'),
    i('17:00', { es: 'Obra de teatro “Un Cuento de Navidad”', en: 'Play: “Un Cuento de Navidad” (A Christmas Carol)' }),
    i('17:00', 'DJ Rvro', 'pila'),
    i('18:00', 'DJ Luevanos', 'pila'),
    i('19:00', 'DJ Acvdo', 'pila'),
    i('20:00', 'DJ Alex', 'pila'),
    i('20:00', { es: 'Trío Aluna: villancicos y boleros', en: 'Trío Aluna: carols and boleros' }),
  ] },
  { date: '2027-01-03', items: [
    i('17:00', 'Dueto Euforia', 'pila'),
    i('18:00', { es: 'Pepe Cortés, cantante versátil', en: 'Pepe Cortés, singer' }),
    i('20:00', 'Babeque: rock pop'),
  ] },
  { date: '2027-01-04', items: [i('18:00', { es: 'Mayca, cantante versátil', en: 'Mayca, singer' })] },
  { date: '2027-01-05', items: [i('18:00', { es: 'Thama: rock alternativo', en: 'Thama: alternative rock' })] },
  { date: '2027-01-06', items: [] },
];

const SOURCE = {
  label: { es: 'Programa oficial de la Villa Navideña 2026 (Tequisquiapan.travel)', en: 'Official 2026 Villa Navideña program (Tequisquiapan.travel)' },
  url: 'https://www.facebook.com/Tequisquiapan.travel/posts/pfbid0FcGPtNwWwu5FzCarJkKC6RMWzbD1rqGewvwj6PPbWYqxFRdHu5BcwAxjNS8nkoLEl',
};
const NOTE = {
  es: 'Todo es gratis. El municipio avisa que el programa puede cambiar sin previo aviso.',
  en: 'Everything is free. The town warns that the program may change without notice.',
};

const VILLA: EventProgram = {
  seo: {
    es: {
      title: 'Villa Navideña Tequisquiapan 2026: horarios y programa',
      description: 'Gratis del 13 de diciembre al 6 de enero: pista de hielo en el Parque La Pila, carrusel y nevadas en la plaza. Horarios y programa día por día. Tequisquiapan, Querétaro.',
    },
    en: {
      title: 'Villa Navideña Tequisquiapan 2026: hours and program',
      description: 'Free from December 13 to January 6: an ice rink in Parque La Pila, a carousel and snowfalls in the plaza. Hours and the day-by-day program. Tequisquiapan, Querétaro.',
    },
  },
  intro: {
    es: 'Horarios de cada atracción y lo que hay cada día, según el programa oficial del municipio.',
    en: 'Hours for each attraction and what is on each day, from the town’s official program.',
  },
  hours: [
    { what: { es: 'Pista de hielo', en: 'Ice rink' }, venue: 'pila', when: { es: 'Lunes a jueves de 15:00 a 21:00; viernes a domingo de 14:00 a 23:00', en: 'Monday to Thursday 3 to 9 p.m.; Friday to Sunday 2 to 11 p.m.' } },
    { what: { es: 'Carrusel de dos pisos', en: 'Two-story carousel' }, venue: 'plaza', when: { es: 'Lunes a jueves de 15:00 a 22:00; viernes a domingo de 14:00 a 23:00', en: 'Monday to Thursday 3 to 10 p.m.; Friday to Sunday 2 to 11 p.m.' } },
    { what: { es: 'Nevadas', en: 'Snowfalls' }, venue: 'plaza', when: { es: 'Lunes a jueves a las 19:00, 20:00, 21:00 y 22:00; viernes a domingo cada media hora, de 19:00 a 22:00', en: 'Monday to Thursday at 7, 8, 9 and 10 p.m.; Friday to Sunday every half hour from 7 to 10 p.m.' } },
    { what: { es: 'Pabellón de emprendedores locales', en: 'Local makers’ pavilion' }, venue: 'plaza', when: { es: 'Todos los días de 12:00 a 22:00', en: 'Every day from noon to 10 p.m.' } },
    { what: { es: 'Circuito holístico', en: 'Holistic circuit' }, venue: 'jardinArte', when: { es: '12:00 a 18:00 los días 18 a 20 y 25 a 27 de diciembre, y 1 a 3 de enero', en: 'Noon to 6 p.m. on December 18–20 and 25–27, and January 1–3' } },
    { what: { es: 'Venta navideña de artesanos', en: 'Artisans’ Christmas sale' }, venue: 'parador', when: { es: '18, 19 y 20 de diciembre, de 10:00 a 18:00', en: 'December 18, 19 and 20, 10 a.m. to 6 p.m.' } },
    { what: { es: 'Exposición “Geometría de invierno”, de Erick Amundsen', en: '“Geometría de invierno” photo exhibition by Erick Amundsen' }, venue: 'centroCultural', when: { es: 'Del 13 de diciembre al 6 de enero', en: 'December 13 to January 6' } },
  ],
  days: VILLA_DAYS,
  videos: [
    {
      url: 'https://www.facebook.com/reel/2476259853114957/',
      poster: 'https://panel.tequismagico.com/uploads/eventos/evento-villa-navidena-2026-video-encendido.jpg',
      title: { es: 'El encendido del árbol artesanal', en: 'Lighting the handcrafted tree' },
      date: '2026-12-14T08:13:02-06:00',
    },
    {
      url: 'https://www.facebook.com/reel/1555833959641268/',
      poster: 'https://panel.tequismagico.com/uploads/eventos/evento-villa-navidena-2026-video-banda.jpg',
      title: { es: 'Un paseo por la Villa', en: 'A walk through the village' },
      date: '2026-12-14T13:07:35-06:00',
    },
  ],
  note: NOTE,
  source: SOURCE,
};

const ANO_NUEVO: EventProgram = {
  seo: {
    es: {
      title: 'Año Nuevo en Tequisquiapan 2026-2027: fiesta gratis en la plaza',
      description: 'El 31 de diciembre en la Plaza Miguel Hidalgo, gratis: The Issues a las 20:00 y DJ Diana Gil a las 23:00, hasta la medianoche. Programa del 31 y del 1 de enero.',
    },
    en: {
      title: 'New Year’s Eve in Tequisquiapan 2026-2027: free party on the plaza',
      description: 'December 31 in Plaza Miguel Hidalgo, free: The Issues at 8 p.m. and DJ Diana Gil at 11 p.m., until midnight. Program for the 31st and January 1.',
    },
  },
  intro: {
    es: 'Es parte de la Villa Navideña. Lo que hay el 31 y el 1 de enero, según el programa oficial del municipio.',
    en: 'It is part of the Villa Navideña. What is on December 31 and January 1, from the town’s official program.',
  },
  hours: [],
  days: VILLA_DAYS.filter((d) => d.date === '2026-12-31' || d.date === '2027-01-01'),
  note: NOTE,
  source: SOURCE,
};

const PROGRAMS: Record<string, EventProgram> = {
  'fce52c67-31b7-4cee-9aaa-c46bd904e382': VILLA, // Villa Navideña
  '81d4781f-4b84-4003-885e-2cefbb70390b': ANO_NUEVO, // Año Nuevo en la Plaza
};

export const programFor = (eventId: string): EventProgram | undefined => PROGRAMS[eventId];

// La siguiente edición de un evento anual que ya pasó, cuando la gente ya la busca por año. Search Console
// (dic 2026): "feria del queso y el vino tequisquiapan 2027", posición 8.8. Solo lo que está en una fuente;
// nunca una fecha sin anunciar. `after` es el año de la última edición: al poner la de 2027 en el panel se
// quita solo. Investigación: docs/datos/investigacion-eventos-2027.md §2.
export type NextEdition = {
  after: number;
  seo: EventProgram['seo'];
  heading: Text;
  /** Invitación corta para la portada. */
  teaser: { text: Text; link: Text };
  facts: Text[];
  sources: { label: string; url: string }[];
};

const FERIA_2027: NextEdition = {
  after: 2026,
  seo: {
    es: {
      title: 'Feria del Queso y el Vino Tequisquiapan 2027: fechas por anunciar',
      description: 'Las fechas de 2027 aún no se anuncian. Cuándo suele ser, dónde se hace y cómo fueron las ediciones de 2025 y 2026, con entrada libre. Tequisquiapan, Querétaro.',
    },
    en: {
      title: 'Tequisquiapan Cheese and Wine Fair 2027: dates to be announced',
      description: 'The 2027 dates have not been announced yet. When it is usually held, where it takes place and how the 2025 and 2026 editions went, with free admission. Querétaro, Mexico.',
    },
  },
  heading: { es: 'Feria del Queso y el Vino 2027: lo que se sabe', en: 'Cheese and Wine Fair 2027: what we know' },
  teaser: {
    text: { es: 'La Feria del Queso y el Vino 2027 todavía no tiene fechas.', en: 'The 2027 Cheese and Wine Fair has no dates yet.' },
    link: { es: 'Cuándo suele ser y dónde', en: 'When and where it is usually held' },
  },
  facts: [
    { es: 'El municipio todavía no anuncia las fechas de 2027. Si ves un día exacto en otro sitio, confírmalo antes de reservar.', en: 'The town has not announced the 2027 dates yet. If you see exact days on another site, confirm them before you book.' },
    { es: 'Las dos últimas ediciones empezaron en jueves: la de 2025 fue del 22 de mayo al 8 de junio y la de 2026, del 7 al 24 de mayo.', en: 'The last two editions started on a Thursday: May 22 to June 8 in 2025, and May 7 to 24 in 2026.' },
    { es: 'La de 2026 se presentó el 14 de abril, unas tres semanas antes de empezar.', en: 'The 2026 edition was presented on April 14, about three weeks before it started.' },
    { es: 'En 2025 y 2026 la entrada fue libre, en el Parque La Pila, la plaza principal y el Jardín del Arte.', en: 'In 2025 and 2026 admission was free, at Parque La Pila, the main square and the Jardín del Arte.' },
  ],
  sources: [
    { label: 'Secretaría de Turismo (2026)', url: 'https://www.gob.mx/sectur/articulos/tequisquiapan-celebra-50-anos-del-festival-internacional-del-arte-queso-y-vino-2026' },
    { label: 'El Universal Querétaro (2025)', url: 'https://www.eluniversalqueretaro.mx/vida-q/tequisquiapan-se-prepara-para-el-festival-internacional-del-arte-queso-y-vino-2025/' },
  ],
};

const NEXT_EDITIONS: Record<string, NextEdition> = {
  'de96a0ba-d0e4-4094-ad3a-a3974e6f2f95': FERIA_2027, // Feria Nacional del Queso y Vino
};

export const nextEditionFor = (eventId: string, lastYear: number): NextEdition | undefined =>
  NEXT_EDITIONS[eventId]?.after === lastYear ? NEXT_EDITIONS[eventId] : undefined;

/** "24:00" es la medianoche del día anterior en el cartel: en datos estructurados va como 00:00 del día siguiente. */
export function itemStartISO(date: string, time: string): string {
  if (time === '24:00') {
    const d = new Date(`${date}T00:00:00Z`);
    d.setUTCDate(d.getUTCDate() + 1);
    return `${d.toISOString().slice(0, 10)}T00:00:00-06:00`;
  }
  return `${date}T${time}:00-06:00`;
}
