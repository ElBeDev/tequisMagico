'use client';

import { usePathname } from 'next/navigation';
import { EASE, SPLIT_CLASSES, SPLIT_HIDDEN, ScrollTrigger, SplitText, gsap, prefersReducedMotion, useGSAP } from '@/lib/motion';

/**
 * Anima por atributos lo que traen las páginas (que siguen siendo Server Components):
 *
 *   data-reveal="up"       sube y aparece al entrar a pantalla (en lote, escalonado)
 *   data-reveal="fade"     solo aparece
 *   data-reveal="image"    se descubre de abajo hacia arriba y la foto se des-acerca
 *   data-reveal="stagger"  sus hijos aparecen uno tras otro
 *   data-split="lines|words|chars"  el texto entra por renglón/palabra/letra con máscara
 *   data-parallax="0.2"    se desplaza en vertical más lento/rápido que el scroll
 *   data-parallax-x="-0.2" igual pero en horizontal
 *   data-draw              los <path> dentro se dibujan al entrar
 *   data-lcp               junto a data-reveal, en el elemento más grande de la primera pantalla (el
 *                          LCP): en la primera carga no se oculta ni se anima, para que se pinte sin
 *                          esperar a este JS; al navegar dentro del sitio se anima como los demás
 *
 * El CSS los oculta antes del primer pintado solo si hay JS y movimiento (clase `motion`
 * en <html>, puesta por el script de layout.tsx); si algo falla, ese script los muestra.
 */
// La primera vez que corre es la carga de la página; las siguientes, navegación dentro del sitio.
let landed = false;

export default function Reveals() {
  const pathname = usePathname();

  useGSAP(
    () => {
      const html = document.documentElement;
      if (prefersReducedMotion()) {
        html.classList.remove('motion');
        return;
      }
      const inView = (el: Element) => el.getBoundingClientRect().top < window.innerHeight * 0.92;
      const above = (el: Element) => el.getBoundingClientRect().bottom < 0;
      // Lo que no se pinta (display:none, p. ej. `hidden md:block` en el celular) se muestra sin
      // animar: un ScrollTrigger `once` ahí mide 0, se dispara y se borra a media actualización
      // de ScrollTrigger, que entonces truena con "Cannot read properties of undefined (reading 'end')".
      const rendered = (el: Element) => el.getClientRects().length > 0;
      const firstLoad = !landed;
      landed = true;
      // En la primera carga, lo marcado con data-lcp ya está pintado: no se toca.
      const settled = (el: Element) => firstLoad && el.hasAttribute('data-lcp');

      // Entrada suave del contenido nuevo al navegar. En la primera carga no: ocultaría un momento
      // lo que ya se veía (el texto y la foto con data-lcp, las pestañas, las tarjetas).
      if (!firstLoad) gsap.fromTo('main', { autoAlpha: 0 }, { autoAlpha: 1, duration: 0.6, ease: 'power1.out' });

      // up / fade: en lotes, para que una cuadrícula entre escalonada.
      for (const kind of ['up', 'fade'] as const) {
        const all = gsap.utils.toArray<HTMLElement>(`[data-reveal="${kind}"]`).filter((el) => !settled(el));
        const els = all.filter(rendered);
        // `fade` solo toca la opacidad: si GSAP anima `y`, borra el `translate` de Tailwind del
        // elemento (p. ej. el contorno desplazado de los marcos en arco).
        const from = kind === 'up' ? { y: 50, autoAlpha: 0 } : { autoAlpha: 0 };
        const to = kind === 'up' ? { y: 0, autoAlpha: 1 } : { autoAlpha: 1 };
        all.filter((el) => !rendered(el) || above(el)).forEach((el) => gsap.set(el, to));
        ScrollTrigger.batch(els.filter((el) => !above(el)), {
          start: 'top 92%',
          once: true,
          onEnter: (batch) => gsap.fromTo(batch, from, { ...to, duration: 1.1, ease: EASE, stagger: 0.09, overwrite: true }),
        });
      }

      gsap.utils.toArray<HTMLElement>('[data-reveal="stagger"]').forEach((el) => {
        gsap.set(el, { autoAlpha: 1 });
        if (!rendered(el)) return;
        gsap.fromTo(el.children, { y: 40, autoAlpha: 0 }, {
          y: 0, autoAlpha: 1, duration: 1, ease: EASE, stagger: 0.08,
          scrollTrigger: { trigger: el, start: 'top 90%', once: true },
        });
      });

      gsap.utils.toArray<HTMLElement>('[data-reveal="image"]').forEach((el) => {
        const img = el.querySelector('img');
        if (settled(el)) return;
        gsap.set(el, { autoAlpha: 1 });
        if (!rendered(el)) return;
        const tl = gsap.timeline({ scrollTrigger: { trigger: el, start: 'top 90%', once: true } });
        tl.fromTo(el, { clipPath: 'inset(100% 0% 0% 0%)' }, { clipPath: 'inset(0% 0% 0% 0%)', duration: 1.4, ease: 'expo.out' });
        if (img) tl.fromTo(img, { scale: 1.3 }, { scale: 1, duration: 1.8, ease: 'expo.out' }, 0);
      });

      gsap.utils.toArray<HTMLElement>('[data-split]').forEach((el) => {
        const type = (el.dataset.split as 'lines' | 'words' | 'chars') || 'lines';
        gsap.set(el, { autoAlpha: 1 });
        if (!rendered(el)) return;
        SplitText.create(el, {
          type: type === 'lines' ? 'lines' : `lines,${type}`,
          mask: type,
          ...SPLIT_CLASSES,
          autoSplit: true,
          // SplitText pone aria-label en el elemento y esconde los pedazos; en un <p> o <span>
          // aria-label no está permitido, así que ahí se deja el texto partido tal cual.
          aria: /^H[1-6]$/.test(el.tagName) ? 'auto' : 'none',
          onSplit: (self) => {
            const parts = type === 'chars' ? self.chars : type === 'words' ? self.words : self.lines;
            const anim = { yPercent: 0, duration: type === 'chars' ? 1 : 1.2, ease: 'expo.out', stagger: type === 'chars' ? 0.025 : 0.08 };
            if (inView(el)) {
              return gsap.fromTo(parts, { yPercent: SPLIT_HIDDEN }, { ...anim, delay: Number(el.dataset.delay ?? 0.1) });
            }
            // clamp(): la palabra gigante del pie queda en el último 10 % de la pantalla del celular y
            // nunca cruzaba la línea del 90 %; con clamp se dispara al llegar al final de la página.
            return gsap.fromTo(parts, { yPercent: SPLIT_HIDDEN }, { ...anim, scrollTrigger: { trigger: el, start: 'clamp(top 90%)', once: true } });
          },
        });
      });

      gsap.utils.toArray<HTMLElement>('[data-parallax]').forEach((el) => {
        const speed = Number(el.dataset.parallax) || 0.2;
        gsap.fromTo(el, { yPercent: -speed * 50 }, {
          yPercent: speed * 50, ease: 'none',
          scrollTrigger: { trigger: el.parentElement ?? el, start: 'top bottom', end: 'bottom top', scrub: true },
        });
      });

      gsap.utils.toArray<HTMLElement>('[data-parallax-x]').forEach((el) => {
        const speed = Number(el.dataset.parallaxX) || 0.2;
        gsap.fromTo(el, { xPercent: -speed * 50 }, {
          xPercent: speed * 50, ease: 'none',
          scrollTrigger: { trigger: el, start: 'top bottom', end: 'bottom top', scrub: true },
        });
      });

      gsap.utils.toArray<SVGElement>('[data-draw]').forEach((el) => {
        gsap.fromTo(el.querySelectorAll('path'), { drawSVG: '0%' }, {
          drawSVG: '100%', duration: 2.4, ease: 'power2.inOut',
          scrollTrigger: { trigger: el, start: 'top 80%', once: true },
        });
      });

      html.classList.add('motion-ready');
      // Las fotos cambian la altura de la página al cargar: recalcular posiciones.
      const refresh = () => ScrollTrigger.refresh();
      window.addEventListener('load', refresh);
      const t = setTimeout(refresh, 800);
      return () => {
        window.removeEventListener('load', refresh);
        clearTimeout(t);
      };
    },
    { dependencies: [pathname], revertOnUpdate: true },
  );

  return null;
}
