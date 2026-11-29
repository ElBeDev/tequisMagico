import type { MetadataRoute } from 'next';
import { SITE_URL } from '@/lib/data';

export default function robots(): MetadataRoute.Robots {
  return {
    // /go/ son redirecciones de los botones de salida (las sirve el panel): no son páginas.
    rules: { userAgent: '*', allow: '/', disallow: '/go/' },
    sitemap: `${SITE_URL}/sitemap.xml`,
  };
}
