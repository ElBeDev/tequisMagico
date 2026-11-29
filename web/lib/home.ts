import { PHOTOS } from './photos';

// Textos y fotos de la portada (app/[lang]/page.tsx). Viven aquí y no en la página porque la app iOS
// arma su portada con lo mismo (app/api/app/route.ts).

export const HOME_COPY = {
  es: {
    lead: 'Pueblo Mágico de Querétaro, a dos horas de la Ciudad de México.',
    promisePrefix: 'La promesa de',
    photosLabel: 'Fotos de la portada',
    photoLabel: 'Foto',
    promises: ['un pueblo de cantera', 'un amanecer en globo', 'un brindis entre viñedos', 'manos que tejen mimbre', 'noches de leyenda'],
    heroAlts: [
      'Parroquia de Santa María de la Asunción al atardecer',
      'Globo aerostático sobre el valle de Tequisquiapan',
      'Viñedos y olivos cerca de Tequisquiapan',
      'Artesanías de mimbre en Tequisquiapan',
      'La parroquia iluminada de noche',
    ],
    thisMonth: '¿Qué hay este mes?',
    thingsToDo: 'Qué hacer',
    activities: [
      { title: 'Viñedos', detail: 'Catas y recorridos en la Ruta Arte, Queso y Vino. Los viñedos del municipio están a menos de 20 minutos del centro.', cta: 'Descubrir los viñedos' },
      { title: 'Queserías', detail: 'Quesos artesanales de vaca y de cabra que se prueban en el lugar donde se hacen.', cta: 'Descubrir las queserías' },
      { title: 'Globo', detail: 'Vuelos al amanecer sobre el valle. Cada diciembre, la Fiesta en el Aire llena el cielo de globos.', cta: 'Volar en globo' },
      { title: 'Balnearios', detail: 'Las aguas termales hicieron de Tequis un destino de descanso desde los años cincuenta.', cta: 'Ver balnearios' },
      { title: 'Cestería', detail: 'Canastas, muebles y figuras de vara de sauz y mimbre: por algo le dicen el Paraíso de la Cestería.', cta: 'Ver artesanías' },
    ],
    bigWords: [
      { label: 'Historia', caption: 'Fundado en 1551, casi cinco siglos alrededor del agua' },
      { label: 'Cestería', caption: 'El Paraíso de la Cestería: vara de sauz y mimbre' },
      { label: 'Queso & vino', caption: 'Más de 60 etiquetas en la zona y feria desde 1976' },
      { label: 'Peña de Bernal', caption: 'El monolito, a unos 35 km' },
    ],
    doors: [
      { label: 'Qué hacer', alt: 'Globo aerostático sobre el valle' },
      { label: 'Dónde comer', alt: 'Cata de quesos y vino' },
      { label: 'Dónde dormir', alt: 'Portales de la plaza de Tequisquiapan' },
    ],
    events: 'Fiestas y eventos',
    fullCalendar: 'Calendario completo',
    whyTitle: 'Un pueblo de agua, cantera y mimbre',
    whyText:
      'Fundado en 1551 y Pueblo Mágico desde 2012, Tequisquiapan creció alrededor de sus aguas termales. Hoy se camina entre portales de cantera, talleres de cestería, viñedos, queserías y casi cien fiestas patronales al año.',
    ideasTitle: 'Rutas y guías',
    ideasText: (routes: number, guides: number) => `${routes} rutas con paradas en orden y mapa, y ${guides} guías para planear el viaje.`,
    seeRoutes: 'Ver las rutas',
    theGuides: 'Las guías',
    stops: (n: number) => `${n} paradas`,
    guide: 'Guía',
  },
  en: {
    lead: 'A Pueblo Mágico in Querétaro, two hours from Mexico City.',
    promisePrefix: 'The promise of',
    photosLabel: 'Cover photos',
    photoLabel: 'Photo',
    promises: ['a town of carved stone', 'a sunrise balloon ride', 'a toast among the vines', 'hands that weave wicker', 'nights of legends'],
    heroAlts: [
      'Parish church of Santa María de la Asunción at sunset',
      'Hot-air balloon over the Tequisquiapan valley',
      'Vineyards and olive trees near Tequisquiapan',
      'Wicker crafts in Tequisquiapan',
      'The parish church lit up at night',
    ],
    thisMonth: 'What’s on this month?',
    thingsToDo: 'Things to do',
    activities: [
      { title: 'Wineries', detail: 'Tastings and tours on the Art, Cheese and Wine Route. The town’s vineyards are less than 20 minutes from the center.', cta: 'Discover the wineries' },
      { title: 'Cheese', detail: 'Artisanal cow and goat cheeses you taste right where they’re made.', cta: 'Discover the cheese makers' },
      { title: 'Balloons', detail: 'Sunrise flights over the valley. Every December, the Fiesta en el Aire fills the sky with balloons.', cta: 'Fly in a balloon' },
      { title: 'Hot springs', detail: 'Its thermal waters made Tequis a place to unwind since the 1950s.', cta: 'See hot springs' },
      { title: 'Basketry', detail: 'Baskets, furniture and figures of willow and wicker: there’s a reason it’s called the Paradise of Basketry.', cta: 'See crafts' },
    ],
    bigWords: [
      { label: 'History', caption: 'Founded in 1551, nearly five centuries around water' },
      { label: 'Basketry', caption: 'The Paradise of Basketry: willow and wicker' },
      { label: 'Cheese & wine', caption: 'More than 60 wine labels in the area and a fair since 1976' },
      { label: 'Peña de Bernal', caption: 'The monolith, about 35 km away' },
    ],
    doors: [
      { label: 'Things to do', alt: 'Hot-air balloon over the valley' },
      { label: 'Where to eat', alt: 'Cheese and wine tasting' },
      { label: 'Where to stay', alt: 'Arcades on the Tequisquiapan plaza' },
    ],
    events: 'Festivals and events',
    fullCalendar: 'Full calendar',
    whyTitle: 'A town of water, stone and wicker',
    whyText:
      'Founded in 1551 and a Pueblo Mágico since 2012, Tequisquiapan grew around its hot springs. Today you walk among stone arcades, basket-weaving workshops, wineries, cheese makers and nearly a hundred patron saint feasts a year.',
    ideasTitle: 'Routes and guides',
    ideasText: (routes: number, guides: number) => `${routes} routes with stops in order and a map, and ${guides} guides to plan your trip.`,
    seeRoutes: 'See the routes',
    theGuides: 'The guides',
    stops: (n: number) => `${n} stops`,
    guide: 'Guide',
  },
};

export const HERO_PHOTOS = [PHOTOS.parroquiaAtardecer, PHOTOS.globoValle, PHOTOS.vinedosDeCote, PHOTOS.artesanias, PHOTOS.parroquiaNoche];

// Experiencias de la banda verde: cada una lleva al lugar real (o a la lista) de esa subcategoría.
export const ACTIVITY_DEFS = [
  { subcategory: 'Viñedo', image: PHOTOS.vinedosDeCote.src },
  { subcategory: 'Quesería', image: PHOTOS.cata.src },
  { subcategory: 'Globo Aerostático', image: PHOTOS.globoValle.src },
  { subcategory: 'Balneario', image: PHOTOS.alberca.src },
  { subcategory: 'Artesanías', image: PHOTOS.artesanias.src },
];

export const BIG_WORD_DEFS = [
  { href: '/por-que-tequis#historia', image: PHOTOS.parroquiaTarde.src },
  { href: '/por-que-tequis#tradiciones', image: PHOTOS.cesteria.src },
  { href: '/por-que-tequis#sabores', image: PHOTOS.feriaQuesoTabla.src },
  { href: '/por-que-tequis#alrededores', image: PHOTOS.penaBernalPueblo.src },
];
