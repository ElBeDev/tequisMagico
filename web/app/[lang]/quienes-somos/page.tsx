import type { Metadata } from 'next';
import { SITE_NAME, SITE_ORG, SITE_URL, getPlaces } from '@/lib/data';
import { GUIDES } from '@/lib/guides';
import { alternates, href, langOf, type Lang } from '@/lib/i18n';
import { PageIntro } from '@/components/Section';
import { InfoSections, type InfoSection } from '@/components/InfoSections';
import { JsonLd } from '@/components/Cards';

// Quiénes somos: qué es Tequis Mágico, cómo verificamos y de qué vivimos. Sale del perfil que se
// mandó a las redes de afiliados (docs/negocio/afiliados/perfil-afiliado.md) y de las reglas de
// datos y fotos de CLAUDE.md. Sin nombre de persona (decisión del dueño, 2 dic 2026): la guía firma
// como Tequis Mágico. Las cifras salen del API, nunca escritas a mano.

export async function generateMetadata({ params }: PageProps<'/[lang]/quienes-somos'>): Promise<Metadata> {
  const lang = langOf(await params);
  return lang === 'en'
    ? {
        title: 'About Tequis Mágico: who we are and how we check every place',
        description: 'An independent, bilingual travel guide to Tequisquiapan. How we confirm phones, hours and photos, how the site makes money, and how to reach us.',
        alternates: alternates(lang, '/quienes-somos'),
      }
    : {
        title: 'Quiénes somos: cómo hacemos la guía de Tequisquiapan',
        description: 'Tequis Mágico es una guía de viaje independiente y bilingüe de Tequisquiapan. Cómo confirmamos teléfonos, horarios y fotos, de qué vive el sitio y cómo escribirnos.',
        alternates: alternates(lang, '/quienes-somos'),
      };
}

type Counts = { places: number; stays: number; confirmed: number; guides: number };

function copy(lang: Lang, n: Counts): { title: string; lead: string; sections: InfoSection[] } {
  if (lang === 'en') {
    return {
      title: 'About us',
      lead: `${SITE_NAME} is an independent, bilingual travel guide to Tequisquiapan, a Pueblo Mágico in Querétaro, about three hours from Mexico City. It is not the town’s official site, and it is not run by any hotel or restaurant.`,
      sections: [
        {
          id: 'what',
          title: 'What you’ll find',
          key: `${n.places} places · ${n.guides} guides`,
          paragraphs: [
            `Every place has its own page with photos, map, hours, amenities and how to reach it, in Spanish and English. There are ${n.stays} hotels, boutique hotels and cabins, plus restaurants, wineries, hot springs, shops and things to do.`,
            'You can browse [lodging by need](/lugares/hospedaje) (pool, pet friendly, romantic, family), read [itineraries and seasonal guides](/guias), check the [events calendar](/eventos) and save places to [your trip](/mi-viaje).',
          ],
        },
        {
          id: 'how',
          title: 'How we check places',
          key: `${n.confirmed} confirmed`,
          paragraphs: [
            'A place only goes in if it appears in two independent sources, such as its own website or official social accounts, the INEGI business census (DENUE) or Querétaro’s tourism directory. We mark it as confirmed once its phone, website and hours check out against an outside source.',
            'If we can’t confirm them yet, the page says so plainly (“call before you go”) and it isn’t featured on the home page. If a place closes or we can’t prove it still exists, we take it down.',
            'Photos of a place come only from its own website or its official accounts. When there are none, we use a photo of the town from Wikimedia Commons with its author and license on the [photo credits](/creditos) page.',
          ],
        },
        {
          id: 'money',
          title: 'How the site makes money',
          paragraphs: [
            'Some booking buttons (Booking.com, Expedia, GetYourGuide, Civitatis and others) are affiliate links: if you book, we may earn a commission at no extra cost to you. Every page with those links says so.',
            'A business can pay to show up first in its category during high season; it always carries the “Sponsored” label. Guides and recommendations are not for sale: nobody pays to be in them.',
            'We don’t use advertising or tracking cookies. Details are in the [privacy notice](/privacidad).',
          ],
        },
        {
          id: 'contact',
          title: 'Write to us',
          paragraphs: [
            'Found something wrong, a place that closed or a new one we’re missing? Write to hola@tequismagico.com and we’ll check it.',
            'If you run a business in Tequisquiapan, see [for businesses](/para-negocios). We are also on Instagram and Facebook as @tequismagicomx.',
          ],
        },
      ],
    };
  }
  return {
    title: 'Quiénes somos',
    lead: `${SITE_NAME} es una guía de viaje independiente y bilingüe de Tequisquiapan, Pueblo Mágico de Querétaro, a unas tres horas de la Ciudad de México. No es el sitio oficial del municipio ni la maneja ningún hotel o restaurante.`,
    sections: [
      {
        id: 'que',
        title: 'Lo que encuentras',
        key: `${n.places} lugares · ${n.guides} guías`,
        paragraphs: [
          `Cada lugar tiene su página con fotos, mapa, horario, servicios y cómo llegar, en español y en inglés. Hay ${n.stays} hoteles, hoteles boutique y cabañas, además de restaurantes, viñedos, balnearios, tiendas y cosas que hacer.`,
          'Puedes buscar [hospedaje por lo que necesitas](/lugares/hospedaje) (con alberca, pet friendly, romántico, familiar), leer [itinerarios y guías de temporada](/guias), ver el [calendario de eventos](/eventos) y guardar lugares en [tu viaje](/mi-viaje).',
        ],
      },
      {
        id: 'como',
        title: 'Cómo confirmamos cada lugar',
        key: `${n.confirmed} confirmados`,
        paragraphs: [
          'Un lugar solo entra si aparece en dos fuentes independientes, como su propia web o sus redes oficiales, el directorio de negocios del INEGI (DENUE) o el de Turismo de Querétaro. Lo marcamos como confirmado cuando su teléfono, su web y su horario coinciden con una fuente externa.',
          'Si todavía no los confirmamos, la ficha lo dice claro («llama antes de ir») y no sale destacada en la portada. Si un lugar cierra o no podemos comprobar que sigue abierto, lo quitamos.',
          'Las fotos de un lugar salen solo de su propia web o de sus cuentas oficiales. Si no tiene, va una foto del pueblo de Wikimedia Commons, con su autor y su licencia en [créditos de fotos](/creditos).',
        ],
      },
      {
        id: 'dinero',
        title: 'De qué vive el sitio',
        paragraphs: [
          'Algunos botones de reserva (Booking.com, Expedia, GetYourGuide, Civitatis y otros) son enlaces de afiliado: si reservas, podemos recibir una comisión sin costo extra para ti. Toda página con esos enlaces lo avisa.',
          'Un negocio puede pagar por salir primero en su categoría en temporada; siempre lleva la etiqueta «Patrocinado». Las guías y las recomendaciones no se venden: nadie paga por aparecer en ellas.',
          'No usamos cookies de publicidad ni de seguimiento. El detalle está en el [aviso de privacidad](/privacidad).',
        ],
      },
      {
        id: 'contacto',
        title: 'Escríbenos',
        paragraphs: [
          '¿Viste un dato mal, un lugar que cerró o uno nuevo que falta? Escribe a hola@tequismagico.com y lo revisamos.',
          'Si tienes un negocio en Tequisquiapan, mira la página [para negocios](/para-negocios). También estamos en Instagram y Facebook como @tequismagicomx.',
        ],
      },
    ],
  };
}

export default async function QuienesSomosPage({ params }: PageProps<'/[lang]/quienes-somos'>) {
  const lang = langOf(await params);
  const places = await getPlaces(lang).catch(() => []);
  const n: Counts = {
    places: places.length,
    stays: places.filter((p) => p.category === 'hospedaje').length,
    confirmed: places.filter((p) => p.contentVerified).length,
    guides: GUIDES.length,
  };
  const c = copy(lang, n);
  return (
    <>
      <JsonLd
        data={{
          '@context': 'https://schema.org',
          '@type': 'AboutPage',
          name: c.title,
          url: `${SITE_URL}${href(lang, '/quienes-somos')}`,
          inLanguage: lang === 'en' ? 'en' : 'es-MX',
          mainEntity: { ...SITE_ORG, email: 'hola@tequismagico.com', description: c.lead, areaServed: 'Tequisquiapan, Querétaro, México' },
        }}
      />
      <PageIntro title={c.title} lead={c.lead}>
        <a href="mailto:hola@tequismagico.com" className="btn mt-8">{lang === 'en' ? 'Write to us' : 'Escríbenos'}</a>
      </PageIntro>
      <InfoSections sections={c.sections} src="quienes-somos" lang={lang} />
    </>
  );
}
