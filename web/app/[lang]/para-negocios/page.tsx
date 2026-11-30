import type { Metadata } from 'next';
import { alternates, langOf, type Lang } from '@/lib/i18n';
import { PageIntro } from '@/components/Section';
import { InfoSections, type InfoSection } from '@/components/InfoSections';

// Página para negocios (plan de monetización, "que los negocios lleguen solos":
// docs/negocio/plan-monetizacion-hoteles.md). Qué hacemos por un negocio de Tequis y cómo escribirnos.
// Los servicios son los de docs/negocio/precios-servicios-2026-11.md; los precios no se publican aquí
// (decisión pendiente del dueño): se mandan por correo. Lo que se dice de la medición es lo que hace
// /go/ (sin cookies ni IP). El destacado pagado lleva siempre la etiqueta "Patrocinado".

export async function generateMetadata({ params }: PageProps<'/[lang]/para-negocios'>): Promise<Metadata> {
  const lang = langOf(await params);
  return lang === 'en'
    ? {
        title: 'For businesses in Tequisquiapan: listing, website and visitors',
        description: 'Your business in the Tequisquiapan Mágico guide and app for free. We measure how many people see your listing and contact you, and we can build your website, update Google and take photos.',
        alternates: alternates(lang, '/para-negocios'),
      }
    : {
        title: 'Para negocios de Tequisquiapan: ficha, página web y más clientes',
        description: 'Tu negocio en la guía y la app de Tequisquiapan Mágico, gratis. Medimos cuánta gente ve tu ficha y te contacta, y podemos hacer tu página web, dejar Google al día y tomar fotos.',
        alternates: alternates(lang, '/para-negocios'),
      };
}

const MAIL = (subject: string) => `mailto:hola@tequismagico.com?subject=${encodeURIComponent(subject)}`;

const COPY: Record<Lang, { title: string; lead: string; cta: string; subject: string; sections: InfoSection[]; rules: string }> = {
  es: {
    title: 'Para negocios',
    lead: 'Tequis Mágico es la guía de Tequisquiapan en la web, y muy pronto en el iPhone. Tu negocio puede estar en ella sin pagar, y te ayudamos a que te encuentren más.',
    cta: 'Escríbenos',
    subject: 'Mi negocio en Tequis Mágico',
    sections: [
      {
        id: 'ficha',
        title: 'Tu ficha, gratis',
        key: 'Sin costo',
        paragraphs: [
          'Cada negocio tiene su ficha con fotos, horario, teléfono, WhatsApp, web, redes y la ruta para llegar, en español y en inglés. Sale en el buscador, en el mapa, y en las páginas por tipo (por ejemplo, hoteles con alberca).',
          'Si ya estás, revisa que tus datos estén bien; si no, escríbenos y te damos de alta. Las fotos de tu ficha salen de tu web o de tus redes oficiales; si no tienes, va una foto genérica del pueblo.',
        ],
      },
      {
        id: 'medicion',
        title: 'Cuánta gente te busca',
        paragraphs: [
          'Contamos cuántas personas abren tu ficha y cuántas te escriben por WhatsApp, te llaman, entran a tu web o van a reservar. No usamos cookies ni guardamos datos de nadie: solo el número.',
          'El mensaje de WhatsApp que te llega desde la guía lleva tu código (por ejemplo, Ref: TM-H023), para que sepas que ese cliente vino de aquí. Pídenos tu reporte del mes.',
        ],
      },
      {
        id: 'servicios',
        title: 'Lo que hacemos por tu negocio',
        paragraphs: [
          'Página web propia, sencilla o completa, con tu dominio a tu nombre; en pago único o por mes.',
          'Google y Facebook al día: reclamamos tu negocio en Google y dejamos bien horario, teléfono, dirección, fotos y enlaces.',
          'Arreglos: reconectar un dominio, poner el candado (https), corregir un teléfono o un botón. Y sesiones de fotos en tu negocio.',
          'Escríbenos y te mandamos los precios. La revisión de tu página o tu dominio es gratis.',
        ],
      },
      {
        id: 'destacado',
        title: 'Salir primero',
        paragraphs: [
          'En temporada (Navidad, puentes, la feria) puedes salir primero en tu categoría y en tus páginas por tipo. Siempre va con la etiqueta «Patrocinado» y solo para negocios con datos confirmados.',
          'Las guías y las recomendaciones no se venden: nadie paga por aparecer en ellas.',
        ],
      },
    ],
    rules: 'Tequis Mágico es independiente: no es un sitio oficial del municipio ni de ningún negocio.',
  },
  en: {
    title: 'For businesses',
    lead: 'Tequis Mágico is the Tequisquiapan guide on the web, and soon on iPhone. Your business can be in it for free, and we help more people find you.',
    cta: 'Write to us',
    subject: 'My business on Tequis Mágico',
    sections: [
      {
        id: 'ficha',
        title: 'Your listing, free',
        key: 'No cost',
        paragraphs: [
          'Every business has a listing with photos, hours, phone, WhatsApp, website, social media and directions, in Spanish and English. It shows up in search, on the map, and on the type pages (for example, hotels with a pool).',
          'If you’re already listed, check that your details are right; if not, write to us and we’ll add you. Your listing’s photos come from your website or your official social media; if you have none, it gets a generic photo of the town.',
        ],
      },
      {
        id: 'medicion',
        title: 'How many people look for you',
        paragraphs: [
          'We count how many people open your listing and how many message you on WhatsApp, call you, visit your website or go to book. We don’t use cookies or keep anyone’s data: just the number.',
          'The WhatsApp message you get from the guide carries your code (for example, Ref: TM-H023), so you know that customer came from us. Ask us for your monthly report.',
        ],
      },
      {
        id: 'servicios',
        title: 'What we do for your business',
        paragraphs: [
          'Your own website, simple or complete, with the domain in your name; one-off payment or monthly.',
          'Google and Facebook up to date: we claim your business on Google and get your hours, phone, address, photos and links right.',
          'Fixes: reconnecting a domain, adding the padlock (https), correcting a phone number or a button. And photo shoots at your place.',
          'Write to us and we’ll send you prices. Reviewing your website or domain is free.',
        ],
      },
      {
        id: 'destacado',
        title: 'Show up first',
        paragraphs: [
          'In high season (Christmas, long weekends, the fair) you can show up first in your category and type pages. It always carries the “Sponsored” label and is only for businesses with confirmed details.',
          'Guides and recommendations are not for sale: nobody pays to appear in them.',
        ],
      },
    ],
    rules: 'Tequis Mágico is independent: it is not an official site of the town or of any business.',
  },
};

export default async function ParaNegociosPage({ params }: PageProps<'/[lang]/para-negocios'>) {
  const lang = langOf(await params);
  const c = COPY[lang];
  return (
    <>
      <PageIntro title={c.title} lead={c.lead}>
        <a href={MAIL(c.subject)} className="btn mt-8">{c.cta}</a>
      </PageIntro>
      <InfoSections sections={c.sections} src="para-negocios" lang={lang} />
      <section className="frame mt-28">
        <p className="max-w-[60ch] text-lead leading-snug">{c.rules}</p>
        <a href={MAIL(c.subject)} className="btn mt-8">{c.cta}</a>
        <p className="meta mt-3 text-muted">hola@tequismagico.com</p>
      </section>
    </>
  );
}
