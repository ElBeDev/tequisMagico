import type { Metadata, Viewport } from "next";
import { Gilda_Display, Outfit } from "next/font/google";
import Link from "next/link";
import { notFound } from "next/navigation";
import { Logo } from "@/components/Logo";
import { SITE_NAME, SITE_SOCIAL, SITE_URL, getEvents, getPlaces, todayInTequis } from "@/lib/data";
import { FacebookIcon, InstagramIcon } from "@/components/SocialIcons";
import { dict } from "@/lib/dict";
import { LANGS, LOCALE, href, isLang, type Lang } from "@/lib/i18n";
import { buildNav } from "@/lib/nav";
import { buildSearchIndex } from "@/lib/search";
import SiteHeader from "@/components/SiteNav";
import SmoothScroll from "@/components/motion/SmoothScroll";
import Reveals from "@/components/motion/Reveals";
import Cursor from "@/components/motion/Cursor";
import "../globals.css";

const outfit = Outfit({ variable: "--font-outfit", subsets: ["latin"] });
const gilda = Gilda_Display({ variable: "--font-gilda", subsets: ["latin"], weight: "400" });

// Los dos idiomas se generan en el build; cualquier otro primer segmento es 404 por el notFound()
// del layout. No uses `dynamicParams = false` aquí: Next lo aplica a todas las rutas hijas, y un
// lugar nuevo del panel daría 404 hasta volver a compilar.
export function generateStaticParams() {
  return LANGS.map((lang) => ({ lang }));
}

export async function generateMetadata({ params }: LayoutProps<"/[lang]">): Promise<Metadata> {
  const { lang } = await params;
  if (!isLang(lang)) return {};
  const t = dict(lang);
  return {
    metadataBase: new URL(SITE_URL),
    title: {
      default: `${SITE_NAME} · ${t.siteTagline}`,
      template: `%s · ${SITE_NAME}`,
    },
    description: t.siteDescription,
    applicationName: SITE_NAME,
    appleWebApp: { title: "Tequis Mágico" },
    openGraph: { siteName: SITE_NAME, locale: lang === "en" ? "en_US" : "es_MX", alternateLocale: lang === "en" ? "es_MX" : "en_US", type: "website" },
    twitter: { card: "summary_large_image" },
    // Deja que Google muestre las fotos grandes (Discover, resultados con foto) y el texto completo.
    // Una página con su propio `robots` (noindex) reemplaza esto entero.
    robots: { "max-image-preview": "large", "max-snippet": -1, "max-video-preview": -1 },
  };
}

export const viewport: Viewport = {
  themeColor: "#eeedea",
};

// Corre antes del primer pintado: marca <html> para que el CSS oculte lo que va a entrar
// animado (evita el parpadeo). Si en 4 s las animaciones no arrancaron, lo muestra todo.
const MOTION_SCRIPT = `(function(){var d=document.documentElement;if(window.matchMedia('(prefers-reduced-motion: reduce)').matches)return;d.classList.add('motion');setTimeout(function(){if(!d.classList.contains('motion-ready'))d.classList.remove('motion')},4000)})()`;

// Marca cada enlace a /go/ con ?h=<hora en base 36> justo antes de abrirlo (toque, clic, clic central,
// menú contextual o foco con teclado). El panel solo cuenta, y solo pone el afiliado, a los clics que la
// traen: un rastreador que lee el HTML pide el enlace sin ella (web-admin/lib/go.ts, isGenuine).
// Va en <head> y no en un componente para que funcione aunque se toque antes de que cargue React.
const GO_STAMP = `(function(){function s(e){var t=e.target;var a=t&&t.closest&&t.closest('a[href*="/go/"]');if(!a)return;try{var u=new URL(a.href,location.href);if(u.pathname.indexOf('/go/')!==0||u.searchParams.has('h'))return;u.searchParams.set('h',Date.now().toString(36));a.href=u.toString()}catch(_){}}['pointerdown','touchstart','focusin','click','auxclick','contextmenu'].forEach(function(n){document.addEventListener(n,s,{capture:true,passive:true})})})()`;

const FOOTER_LINKS = (lang: Lang) => {
  const L = (es: string, en: string) => (lang === "en" ? en : es);
  return [
    {
      title: dict(lang).footerExplore,
      links: [
        { href: "/lugares", label: L("Qué hacer", "Things to do") },
        { href: "/lugares/gastronomia", label: L("Comer y beber", "Food & drink") },
        { href: "/lugares/hospedaje", label: L("Dónde dormir", "Where to stay") },
        { href: "/eventos", label: L("Eventos", "Events") },
        { href: "/este-fin-de-semana", label: L("Este fin de semana", "This weekend") },
        { href: "/rutas", label: L("Rutas temáticas", "Themed routes") },
        { href: "/mapa", label: L("Mapa", "Map") },
      ],
    },
    {
      title: dict(lang).footerUseful,
      links: [
        { href: "/por-que-tequis", label: L("¿Por qué Tequis?", "Why Tequis?") },
        { href: "/guia-practica", label: L("Guía práctica", "Travel tips") },
        { href: "/guias", label: L("Guías de viaje", "Travel guides") },
        { href: "/mi-viaje", label: L("Mi viaje", "My trip") },
        { href: "/app", label: L("La app", "The app") },
        { href: "/para-negocios", label: L("Para negocios", "For businesses") },
        { href: "/quienes-somos", label: L("Quiénes somos", "About us") },
        { href: "/creditos", label: L("Créditos de fotos", "Photo credits") },
      ],
    },
    {
      title: L("Llegar y moverse", "Getting here"),
      links: [
        { href: "/traslados", label: L("Traslados desde la CDMX", "Transfers from Mexico City") },
        { href: "/traslados/queretaro", label: L("Desde Querétaro", "From Querétaro") },
        { href: "/moverse", label: L("Moverse en Tequis", "Getting around") },
        { href: "/tours", label: L("Tours y excursiones", "Tours and day trips") },
        { href: "/distancias", label: L("Distancias", "Distances") },
      ],
    },
  ];
};

// Menú y buscador se arman con los mismos datos del API (con el mismo caché de 5 min que las
// páginas). Si el API falla, el header sale con las secciones fijas y el buscador sin lugares.
async function loadHeaderData(lang: Lang) {
  const [places, events] = await Promise.all([getPlaces(lang).catch(() => []), getEvents(lang).catch(() => [])]);
  return { nav: buildNav(places, events, todayInTequis(), lang), search: buildSearchIndex(places, events, lang) };
}

export default async function RootLayout({ children, params }: LayoutProps<"/[lang]">) {
  const { lang } = await params;
  if (!isLang(lang)) notFound();
  const t = dict(lang);
  const { nav, search } = await loadHeaderData(lang);
  return (
    <html lang={LOCALE[lang]} className={`${outfit.variable} ${gilda.variable} h-full antialiased`} suppressHydrationWarning>
      <head>
        <script dangerouslySetInnerHTML={{ __html: MOTION_SCRIPT }} />
        <script dangerouslySetInnerHTML={{ __html: GO_STAMP }} />
        {/* Analítica propia sin cookies (Umami en nuestro VPS, docs/web/analitica.md). data-domains: solo
            cuenta en tequismagico.com (no en local). Respeta "No rastrear". Los botones con
            data-umami-event se cuentan como eventos. */}
        <script
          defer
          src="https://panel.tequismagico.com/stats/script.js"
          data-website-id="f6fe8b85-d7a2-4a0d-9df7-540468c836bf"
          data-domains="tequismagico.com"
          data-do-not-track="true"
        />
      </head>
      <body className="flex min-h-full flex-col font-sans">
        <SmoothScroll />
        <Reveals />
        <Cursor />
        <SiteHeader nav={nav} search={search} lang={lang} />

        <main className="flex-1">{children}</main>

        <footer data-cursor-dark className="on-dark mt-40 overflow-hidden bg-forest pt-28 text-white">
          <div className="frame grid grid-cols-1 gap-16 lg:grid-cols-[1.2fr_1fr]">
            <div data-reveal="up">
              <p className="heading max-w-[17ch]">{t.footerBusinessTitle}</p>
              <p className="mt-6 max-w-[40ch] text-lead leading-snug text-white/85">
                {t.footerBusinessText}
              </p>
              <a href={`mailto:hola@tequismagico.com?subject=${encodeURIComponent(t.footerBusinessSubject)}`} className="btn mt-10">
                {t.footerBusinessCta}
              </a>
            </div>
            <div className="grid grid-cols-2 gap-10 sm:grid-cols-3">
              {FOOTER_LINKS(lang).map((col) => (
                <nav key={col.title} aria-label={col.title} data-reveal="up">
                  <p className="font-medium text-white/60">{col.title}</p>
                  <ul className="mt-5 space-y-3">
                    {col.links.map((l) => (
                      <li key={l.href}>
                        <Link href={href(lang, l.href)} className="hover:underline">{l.label}</Link>
                      </li>
                    ))}
                  </ul>
                </nav>
              ))}
              <div data-reveal="up" className="col-span-2 sm:col-span-1">
                <p className="font-medium text-white/60">{t.footerApp}</p>
                <p className="mt-5 max-w-[24ch]">{t.footerAppText}</p>
                <Link href={href(lang, "/app")} className="mt-3 inline-block underline">{t.footerAppLink}</Link>
              </div>
            </div>
          </div>
          <div className="frame mt-24">
            <Link href={href(lang, "/")} aria-label={t.logoLabel} className="inline-block">
              <Logo tone="dark" />
            </Link>
          </div>
          <div className="frame mt-8 flex flex-col gap-3 text-white/65 sm:flex-row sm:items-center sm:justify-between">
            <p className="meta">© {new Date().getFullYear()} {SITE_NAME}. {t.footerIndependent}</p>
            <ul className="meta flex flex-wrap items-center gap-x-6 gap-y-3">
              {/* rel="me": le dice a buscadores que estas cuentas son del sitio (igual que el sameAs). */}
              <li>
                <a href={SITE_SOCIAL.instagram} target="_blank" rel="me noopener" aria-label="Instagram @tequismagicomx" className="flex items-center gap-2 hover:text-white">
                  <InstagramIcon className="size-5" /> Instagram
                </a>
              </li>
              <li>
                <a href={SITE_SOCIAL.facebook} target="_blank" rel="me noopener" aria-label="Facebook Tequis Mágico" className="flex items-center gap-2 hover:text-white">
                  <FacebookIcon className="size-5" /> Facebook
                </a>
              </li>
              <li>
                <Link href={href(lang, "/privacidad")} className="hover:text-white hover:underline">{t.privacy}</Link>
              </li>
              <li>
                <Link href={href(lang, "/terminos")} className="hover:text-white hover:underline">{t.terms}</Link>
              </li>
            </ul>
          </div>
          <p
            aria-hidden
            data-split="chars"
            className="mt-10 select-none whitespace-nowrap pb-[0.28em] text-center font-display uppercase leading-[0.8] tracking-[-0.02em] text-sage"
            style={{ fontSize: "clamp(3rem, 12.4vw, 13rem)" }}
          >
            Tequisquiapan
          </p>
        </footer>
      </body>
    </html>
  );
}
