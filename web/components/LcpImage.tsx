'use client';

import type { ImgHTMLAttributes } from 'react';

/**
 * La foto principal de una página (la que Google mide como LCP): sin carga diferida y con
 * prioridad alta.
 *
 * Es un componente de cliente a propósito. React precarga toda `<img>` sin `loading="lazy"` que
 * renderiza un Server Component, y esa precarga viaja en el payload de la página: cuando Next hace
 * prefetch de un link, el navegador baja la foto principal de la página enlazada, a prioridad alta
 * y al ancho de la ventana, aunque nadie la vaya a abrir. En nov 2026 cada página bajaba así unos
 * 2.5 MB en escritorio (las portadas de las guías del menú), y un listado, la foto de cada ficha
 * conforme sus tarjetas entraban a pantalla. Desde un componente de cliente la precarga solo va en
 * el HTML de la propia página.
 */
export default function LcpImage({ alt, ...props }: ImgHTMLAttributes<HTMLImageElement> & { alt: string }) {
  // eslint-disable-next-line @next/next/no-img-element
  return <img {...props} alt={alt} fetchPriority="high" />;
}
