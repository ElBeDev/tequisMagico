'use client';

import { useEffect, useRef } from 'react';
import { gsap, isDesktop, prefersReducedMotion } from '@/lib/motion';

/**
 * Cursor propio (solo escritorio con mouse): un punto que sigue al puntero y, sobre un
 * elemento con data-cursor="Ver" (o "Arrastra", "Explorar"…), se vuelve un círculo con esa
 * etiqueta. Sobre links y botones sin etiqueta solo crece un poco.
 *
 * Sigue al puntero sin retraso (quickSetter, no quickTo): como reemplaza a la flecha del
 * sistema, cualquier suavizado se siente como lag del mouse. Tampoco pasa por el estado de
 * React: la etiqueta y el estado se escriben directo en el DOM y solo cuando cambia el
 * elemento bajo el puntero, para no redibujar en cada movimiento.
 */
export default function Cursor() {
  const dot = useRef<HTMLDivElement>(null);
  const text = useRef<HTMLSpanElement>(null);

  useEffect(() => {
    if (!isDesktop() || prefersReducedMotion()) return;
    const el = dot.current!;
    const span = text.current!;
    el.classList.replace('hidden', 'cursor');
    document.documentElement.classList.add('has-cursor');
    const xSet = gsap.quickSetter(el, 'x', 'px');
    const ySet = gsap.quickSetter(el, 'y', 'px');

    let lastTarget: EventTarget | null = null;
    const onMove = (e: PointerEvent) => {
      xSet(e.clientX);
      ySet(e.clientY);
      if (e.target === lastTarget) return;
      lastTarget = e.target;
      const target = (e.target as Element | null)?.closest<HTMLElement>('[data-cursor], a, button, [role="button"]');
      const label = target?.dataset.cursor ?? '';
      if (span.textContent !== label) span.textContent = label;
      el.dataset.state = label ? 'label' : target ? 'link' : '';
      el.dataset.dark = target?.closest('[data-cursor-dark]') ? '1' : '';
    };
    const onLeave = () => gsap.to(el, { autoAlpha: 0, duration: 0.2 });
    const onEnter = () => gsap.to(el, { autoAlpha: 1, duration: 0.2 });
    window.addEventListener('pointermove', onMove, { passive: true });
    document.addEventListener('pointerleave', onLeave);
    document.addEventListener('pointerenter', onEnter);
    return () => {
      window.removeEventListener('pointermove', onMove);
      document.removeEventListener('pointerleave', onLeave);
      document.removeEventListener('pointerenter', onEnter);
      document.documentElement.classList.remove('has-cursor');
      el.classList.replace('cursor', 'hidden');
    };
  }, []);

  // Siempre el mismo nodo (el efecto guarda la referencia); solo se muestra en escritorio.
  return (
    <div ref={dot} className="hidden" aria-hidden>
      <span ref={text} />
    </div>
  );
}
