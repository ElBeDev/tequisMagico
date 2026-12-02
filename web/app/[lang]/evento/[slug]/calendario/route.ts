import { SITE_NAME, SITE_URL, getEvent } from '@/lib/data';
import { href, langOf } from '@/lib/i18n';

// "Agregar a mi calendario": el evento como archivo .ics (Apple, Outlook, Google al importarlo).
// La ruta no lleva extensión porque proxy.ts no reescribe las que terminan en `.algo` y en español
// daría 404. Los eventos son de días completos (la web y el API solo manejan fechas), así que va
// como evento de todo el día: DTEND es el día siguiente al último, como pide el estándar.

const esc = (s: string) => s.replace(/\\/g, '\\\\').replace(/;/g, '\;').replace(/,/g, '\\,').replace(/\r?\n/g, '\\n');
const day = (iso: string) => iso.replaceAll('-', '');
const nextDay = (iso: string) => new Date(Date.parse(`${iso}T00:00:00Z`) + 86_400_000).toISOString().slice(0, 10);

/** Las líneas de un .ics no deben pasar de 75 octetos: se doblan con un espacio al inicio. */
function fold(line: string): string {
  const out: string[] = [];
  let cur = '';
  for (const ch of line) {
    if (new TextEncoder().encode(cur + ch).length > 74) {
      out.push(cur);
      cur = ` ${ch}`;
    } else cur += ch;
  }
  out.push(cur);
  return out.join('\r\n');
}

export async function GET(_req: Request, { params }: { params: Promise<{ lang: string; slug: string }> }) {
  const p = await params;
  const lang = langOf(p);
  const event = await getEvent(p.slug, lang).catch(() => null);
  if (!event) return new Response('Not found', { status: 404 });
  const url = `${SITE_URL}${href(lang, `/evento/${event.slug}`)}`;
  const location = [event.locationName, event.address, 'Tequisquiapan, Qro.'].filter(Boolean).join(', ');
  const description = [event.shortDescription, url].filter(Boolean).join('\n\n');
  const stamp = new Date().toISOString().replace(/[-:]/g, '').replace(/\.\d+Z$/, 'Z');
  const lines = [
    'BEGIN:VCALENDAR',
    'VERSION:2.0',
    `PRODID:-//${SITE_NAME}//${lang.toUpperCase()}`,
    'CALSCALE:GREGORIAN',
    'METHOD:PUBLISH',
    'BEGIN:VEVENT',
    `UID:${event.id}@tequismagico.com`,
    `DTSTAMP:${stamp}`,
    `DTSTART;VALUE=DATE:${day(event.startDate)}`,
    `DTEND;VALUE=DATE:${day(nextDay(event.endDate))}`,
    `SUMMARY:${esc(event.title)}`,
    `DESCRIPTION:${esc(description)}`,
    `LOCATION:${esc(location)}`,
    `URL:${url}`,
    ...(event.latitude != null && event.longitude != null ? [`GEO:${event.latitude};${event.longitude}`] : []),
    'END:VEVENT',
    'END:VCALENDAR',
  ].map(fold);
  return new Response(lines.join('\r\n') + '\r\n', {
    headers: {
      'Content-Type': 'text/calendar; charset=utf-8',
      'Content-Disposition': `attachment; filename="${event.slug}.ics"`,
      'X-Robots-Tag': 'noindex',
      'Cache-Control': 'public, max-age=300',
    },
  });
}
