import Link from 'next/link';
import { SITE_NAME } from '@/lib/data';
import { href, type Lang } from '@/lib/i18n';

// Capturas reales de la app (simulador, 600 × 1304), en web/public/capturas/. Para rehacerlas: correr
// la app con `-tab explore -map YES`, `-tab trip -demoTrip YES` o sin argumentos (CLAUDE.md), tomar la
// captura con `xcrun simctl io <id> screenshot` y exportarla a WebP de 600 px de ancho. Solo pantallas
// con fotos de Commons o mapa: nada de fotos de negocios.
const SHOTS = {
  home: '/capturas/inicio.webp',
  map: '/capturas/mapa.webp',
  trip: '/capturas/mi-viaje.webp',
};

const COPY = {
  es: {
    title: 'Tequis en tu bolsillo',
    lead: `La app de ${SITE_NAME} tiene la misma información que este sitio, más lo que sirve ya estando en el pueblo.`,
    features: [
      { title: 'Cerca de mí', text: 'Lo que tienes alrededor mientras caminas por el centro.' },
      { title: 'Mi viaje', text: 'Guarda lo que quieres visitar y abre la ruta en el mapa.' },
      { title: 'Sin conexión', text: 'Todo se queda en el teléfono por si falla la señal.' },
    ],
    soon: 'Muy pronto en el App Store, para iPhone.',
    about: 'Conocer la app',
    trip: 'Ver mi viaje',
    shots: {
      home: 'Pantalla de inicio de la app Tequis Mágico',
      map: 'Mapa de lugares en la app Tequis Mágico',
      trip: 'Mi viaje en la app Tequis Mágico',
    },
  },
  en: {
    title: 'Tequis in your pocket',
    lead: `The ${SITE_NAME} app has the same information as this site, plus what helps once you’re in town.`,
    features: [
      { title: 'Near me', text: 'What’s around you as you walk through the center.' },
      { title: 'My trip', text: 'Save what you want to visit and open the route on the map.' },
      { title: 'Offline', text: 'Everything stays on your phone in case you lose signal.' },
    ],
    soon: 'Coming soon to the App Store, for iPhone.',
    about: 'About the app',
    trip: 'See my trip',
    shots: {
      home: 'Home screen of the Tequis Mágico app',
      map: 'Map of places in the Tequis Mágico app',
      trip: 'My trip in the Tequis Mágico app',
    },
  },
};

/**
 * Un iPhone con una captura de la app. El radio va en porcentaje (ancho / alto) para que el marco
 * conserve la forma del teléfono a cualquier tamaño. Es el dibujo de un objeto, no una tarjeta: por eso
 * lleva esquinas redondeadas aunque las fotos del sitio vayan rectas o en arco.
 * El parallax va afuera y el revelado adentro: los dos animan `transform`.
 */
function Phone({ src, alt, speed, className }: { src: string; alt: string; speed: string; className: string }) {
  return (
    <div data-parallax={speed} className={`absolute ${className}`}>
      <div data-reveal="up" className="rounded-[14.5%/6.7%] bg-ink p-[3.4%]">
        {/* eslint-disable-next-line @next/next/no-img-element */}
        <img src={src} alt={alt} width={600} height={1304} loading="lazy" decoding="async" className="block h-auto w-full rounded-[12%/5.5%]" />
      </div>
    </div>
  );
}

/**
 * Invitación a la app: a un lado qué suma la app, al otro tres pantallas reales que suben desde el
 * borde de la sección a distintas velocidades. Va en verde y pegada al pie (que es verde bosque).
 */
export default function AppInvite({ lang }: { lang: Lang }) {
  const t = COPY[lang];
  return (
    <section data-cursor-dark className="on-dark -mb-40 mt-40 overflow-hidden bg-green text-white" aria-labelledby="app-title">
      <div className="frame grid grid-cols-1 gap-x-20 gap-y-20 pt-28 lg:grid-cols-[minmax(0,1fr)_minmax(0,1.05fr)] lg:items-center lg:pt-0">
        <div className="lg:py-36">
          <h2 id="app-title" data-split="lines" className="heading max-w-[12ch]">{t.title}</h2>
          <p data-reveal="up" className="mt-6 max-w-[40ch] text-lead leading-snug text-white/85">{t.lead}</p>
          <dl data-reveal="stagger" className="mt-12 max-w-[44ch] space-y-7">
            {t.features.map((f) => (
              <div key={f.title}>
                <dt className="font-display text-lead leading-none tracking-[-0.01em]">{f.title}</dt>
                <dd className="mt-2 text-white/75">{f.text}</dd>
              </div>
            ))}
          </dl>
          <div data-reveal="up" className="mt-12 flex flex-wrap gap-3">
            <Link href={href(lang, '/app')} className="btn">{t.about}</Link>
            <Link href={href(lang, '/mi-viaje')} className="btn-outline">{t.trip}</Link>
          </div>
          <p data-reveal="up" className="meta mt-6 text-white/65">{t.soon}</p>
        </div>

        {/* En celular los teléfonos salen por abajo: la sección los corta (overflow-hidden). */}
        <div aria-hidden className="relative mx-auto aspect-[5/6] w-full max-w-[30rem] lg:aspect-auto lg:max-w-[42rem] lg:self-stretch">
          <Phone src={SHOTS.map} alt={t.shots.map} speed="-0.16" className="left-[-10%] top-[22%] w-[46%] lg:left-[-8%] lg:top-[32%] lg:w-[38%]" />
          <Phone src={SHOTS.trip} alt={t.shots.trip} speed="0.2" className="right-[-10%] top-[14%] w-[46%] lg:right-[-8%] lg:top-[23%] lg:w-[38%]" />
          <Phone src={SHOTS.home} alt={t.shots.home} speed="0.06" className="left-[22%] top-0 z-10 w-[56%] lg:left-[28%] lg:top-[11%] lg:w-[44%]" />
        </div>
      </div>
    </section>
  );
}
