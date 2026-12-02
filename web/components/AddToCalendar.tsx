import { CalendarPlus } from 'lucide-react';
import type { TequisEvent } from '@/lib/data';
import { href, type Lang } from '@/lib/i18n';

const nextDay = (iso: string) => new Date(Date.parse(`${iso}T00:00:00Z`) + 86_400_000).toISOString().slice(0, 10);

/**
 * "Agregar a mi calendario": un <details> (sin JavaScript) con el archivo .ics, que abren Apple
 * Calendar y Outlook, y el enlace de Google Calendar. Los eventos son de días completos.
 */
export default function AddToCalendar({ event, url, lang }: { event: TequisEvent; url: string; lang: Lang }) {
  const en = lang === 'en';
  const google = new URL('https://calendar.google.com/calendar/render');
  google.searchParams.set('action', 'TEMPLATE');
  google.searchParams.set('text', event.title);
  google.searchParams.set('dates', `${event.startDate.replaceAll('-', '')}/${nextDay(event.endDate).replaceAll('-', '')}`);
  google.searchParams.set('details', [event.shortDescription, url].filter(Boolean).join('\n\n'));
  google.searchParams.set('location', [event.locationName, 'Tequisquiapan, Qro.'].filter(Boolean).join(', '));
  google.searchParams.set('ctz', 'America/Mexico_City');
  const item = 'block whitespace-nowrap px-5 py-3 transition-colors hover:bg-surface';
  return (
    <details className="group relative">
      <summary className="btn-outline cursor-pointer list-none [&::-webkit-details-marker]:hidden">
        <CalendarPlus className="size-[1.1em]" aria-hidden />
        {en ? 'Add to calendar' : 'Agregar a mi calendario'}
      </summary>
      <div className="absolute left-0 top-full z-20 mt-2 min-w-[240px] bg-bg py-2 shadow-lg">
        <a href={href(lang, `/evento/${event.slug}/calendario`)} className={item} data-umami-event="calendario" data-umami-event-via="ics">
          {en ? 'Apple Calendar, Outlook (.ics)' : 'Calendario de Apple, Outlook (.ics)'}
        </a>
        <a href={google.toString()} target="_blank" rel="noopener" className={item} data-umami-event="calendario" data-umami-event-via="google">
          Google Calendar
        </a>
      </div>
    </details>
  );
}
