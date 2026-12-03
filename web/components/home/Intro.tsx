import Link from 'next/link';
import { ArchPhoto } from '@/components/Frame';
import { MoreLink } from '@/components/Section';
import { dict } from '@/lib/dict';
import { href, type Lang } from '@/lib/i18n';

export type Door = { label: string; href: string; image: string; alt: string; count: number };

// Velocidad de parallax de cada puerta: la del centro sube más rápido que las de los lados.
const SPEEDS = ['0.15', '-0.25', '0.3'];

/**
 * Bienvenida con tres "puertas" (qué hacer, dónde comer, dónde dormir), como el bloque
 * "Whatever your joy looks like" de visitshropshire.co.uk: los arcos de portal del sitio a
 * distintas velocidades de scroll.
 */
/**
 * "Lo más buscado": las páginas que la gente busca en Google y que la portada no enlazaba (hoteles con
 * alberca estaba en posición 11.7 con 543 apariciones al mes y solo la enlazaba /lugares/hospedaje;
 * Search Console, 2 dic 2026). Del 1 dic al 6 ene va primero la guía de Navidad. Solo páginas que
 * siempre existen: las páginas por tipo dan 404 con menos de 2 lugares (lib/tipos.ts).
 */
function popularLinks(lang: Lang, today: string) {
  const en = lang === 'en';
  const md = today.slice(5);
  const christmas = md >= '12-01' || md <= '01-06';
  return [
    ...(christmas ? [{ path: '/guias/navidad', label: en ? 'Christmas and New Year' : 'Navidad y Año Nuevo' }] : []),
    { path: '/este-fin-de-semana', label: en ? 'This weekend' : 'Este fin de semana' },
    { path: '/lugares/hospedaje/con-alberca', label: en ? 'Hotels with a pool' : 'Hoteles con alberca' },
    { path: '/lugares/hospedaje/pet-friendly', label: en ? 'Pet-friendly hotels' : 'Hoteles pet friendly' },
    { path: '/lugares/experiencias/balnearios', label: en ? 'Hot springs' : 'Balnearios' },
    { path: '/guia-practica', label: en ? 'How to get here' : 'Cómo llegar' },
  ];
}

export default function Intro({ doors, lang, today }: { doors: Door[]; lang: Lang; today: string }) {
  const en = lang === 'en';
  return (
    <section id="bienvenidos" className="relative scroll-mt-24 overflow-hidden py-40" aria-labelledby="bienvenidos-title">
      <div className="frame relative grid grid-cols-1 items-center gap-16 lg:grid-cols-[0.85fr_1.15fr] lg:gap-24">
        <div>
          <h2 id="bienvenidos-title" data-split="lines" className="heading max-w-[11ch]">{en ? 'Welcome to Tequis' : 'Bienvenidos a Tequis'}</h2>
          <p data-reveal="up" className="mt-8 max-w-[40ch] text-lead leading-snug">
            {en
              ? 'Cobblestone streets, stone arcades and hot springs. Wineries and cheese makers minutes from the plaza, wicker turned into art and a festival almost every month.'
              : 'Calles empedradas, portales de cantera y aguas termales. Viñedos y queserías a minutos de la plaza, mimbre que se vuelve arte y una fiesta casi cada mes.'}
          </p>
          <div data-reveal="up" className="mt-10 flex flex-wrap items-center gap-6">
            <Link href={href(lang, '/rutas')} className="btn">{en ? 'Inspire me' : 'Inspírame'}</Link>
            <MoreLink href={href(lang, '/por-que-tequis')}>{en ? 'Why Tequis?' : '¿Por qué Tequis?'}</MoreLink>
          </div>
          <nav data-reveal="up" className="mt-10 max-w-[44ch]" aria-label={en ? 'Most searched' : 'Lo más buscado'}>
            <p className="meta text-muted">{en ? 'Most searched' : 'Lo más buscado'}</p>
            <ul className="mt-3 flex flex-wrap gap-x-5 gap-y-2">
              {popularLinks(lang, today).map((l) => (
                <li key={l.path}>
                  <Link href={href(lang, l.path)} className="underline decoration-1 underline-offset-4 hover:decoration-2">{l.label}</Link>
                </li>
              ))}
            </ul>
          </nav>
        </div>

        <div className="grid grid-cols-3 items-start gap-3 sm:gap-6">
          {doors.map((d, i) => (
            <div key={d.href} data-parallax={SPEEDS[i % SPEEDS.length]} className={i === 1 ? '' : 'mt-14 sm:mt-24'}>
              <Link href={d.href} data-cursor={dict(lang).cursorView} className="group block">
                <ArchPhoto
                  src={d.image}
                  alt={d.alt}
                />
                <p className="mt-5 font-display text-lead leading-none tracking-[-0.01em] group-hover:underline">{d.label}</p>
                <p className="meta mt-2 text-muted">{d.count} {en ? 'places' : 'lugares'}</p>
              </Link>
            </div>
          ))}
        </div>
      </div>
    </section>
  );
}
