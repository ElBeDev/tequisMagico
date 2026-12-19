import type { Lang } from '@/lib/i18n';
import { venueName, type EventProgram as Program, type ProgramDay } from '@/lib/programas';

// Horarios y programa día por día de un evento grande (lib/programas.ts). Server Component: con el
// revalidate de 5 min de la ficha, los días que ya pasaron se van solos. Se ven los próximos 3 días y el
// resto queda en un <details> (sigue en el HTML para Google).
const SHOWN_DAYS = 3;

export function dayLabel(date: string, lang: Lang): string {
  return new Intl.DateTimeFormat(lang === 'en' ? 'en-US' : 'es-MX', { timeZone: 'UTC', weekday: 'long', day: 'numeric', month: 'long' }).format(
    new Date(`${date}T00:00:00Z`),
  );
}

export function timeLabel(time: string, lang: Lang): string {
  if (time === '24:00') return lang === 'en' ? 'Midnight' : 'Medianoche';
  if (lang === 'es') return time;
  const [h, m] = time.split(':').map(Number);
  const h12 = h % 12 || 12;
  return `${h12}${m ? `:${String(m).padStart(2, '0')}` : ''} ${h < 12 ? 'a.m.' : 'p.m.'}`;
}

function Day({ day, lang, today }: { day: ProgramDay; lang: Lang; today: string }) {
  const en = lang === 'en';
  return (
    <div className="bg-surface p-6">
      <h4 className="font-display text-lead leading-tight first-letter:uppercase">
        {dayLabel(day.date, lang)}
        {day.date === today && <span className="meta ml-3 align-middle text-ok">{en ? 'today' : 'hoy'}</span>}
      </h4>
      {day.items.length ? (
        <ul className="mt-4 space-y-3">
          {day.items.map((it, n) => (
            <li key={n} className="grid grid-cols-[5.5rem_minmax(0,1fr)] gap-3">
              <span className="tabular-nums text-muted">{timeLabel(it.time, lang)}</span>
              <span>
                {it.title[lang]}
                <span className="meta block text-muted">{venueName(it.venue, lang)}</span>
              </span>
            </li>
          ))}
        </ul>
      ) : (
        <p className="mt-4 text-muted">
          {en ? 'Last day: only the local makers’ pavilion, from noon to 10 p.m.' : 'Último día: solo el pabellón de emprendedores, de 12:00 a 22:00.'}
        </p>
      )}
    </div>
  );
}

export default function EventProgram({ program, lang, today }: { program: Program; lang: Lang; today: string }) {
  const en = lang === 'en';
  const days = program.days.filter((d) => d.date >= today);
  if (!days.length) return null;
  const first = days.slice(0, SHOWN_DAYS);
  const rest = days.slice(SHOWN_DAYS);
  return (
    <section id="programa" className="mt-16 scroll-mt-28">
      <h2 className="font-display text-title leading-none tracking-[-0.01em]">
        {program.hours.length ? (en ? 'Hours and program' : 'Horarios y programa') : en ? 'Program' : 'Programa'}
      </h2>
      <p className="mt-4 max-w-[60ch] text-muted">{program.intro[lang]}</p>

      {program.hours.length > 0 && (
        <dl className="mt-8 grid grid-cols-1 gap-2 sm:grid-cols-2">
          {program.hours.map((h) => (
            <div key={h.what.es} className="bg-surface p-5">
              <dt className="font-medium">{h.what[lang]}</dt>
              <dd className="meta mt-1 text-muted">{venueName(h.venue, lang)}</dd>
              <dd className="mt-2">{h.when[lang]}</dd>
            </div>
          ))}
        </dl>
      )}

      <h3 className="mt-12 font-display text-lead leading-none">{en ? 'Day by day' : 'Día por día'}</h3>
      <div className="mt-6 grid grid-cols-1 gap-2">
        {first.map((d) => (
          <Day key={d.date} day={d} lang={lang} today={today} />
        ))}
      </div>
      {rest.length > 0 && (
        <details className="group mt-2">
          <summary className="btn-outline mt-4 cursor-pointer list-none [&::-webkit-details-marker]:hidden">
            <span className="group-open:hidden">{en ? `See the rest of the program (${rest.length} days)` : `Ver el resto del programa (${rest.length} días)`}</span>
            <span className="hidden group-open:inline">{en ? 'Hide the rest' : 'Ocultar el resto'}</span>
          </summary>
          <div className="mt-6 grid grid-cols-1 gap-2">
            {rest.map((d) => (
              <Day key={d.date} day={d} lang={lang} today={today} />
            ))}
          </div>
        </details>
      )}

      <p className="meta mt-6 max-w-[60ch] text-muted">
        {program.note[lang]} {en ? 'Source:' : 'Fuente:'}{' '}
        <a href={program.source.url} target="_blank" rel="noopener" className="underline underline-offset-4 hover:text-ink">
          {program.source.label[lang]}
        </a>
        .
      </p>
    </section>
  );
}
