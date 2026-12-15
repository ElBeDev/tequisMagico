import Link from 'next/link';
import type { TequisEvent } from '@/lib/data';
import { href, type Lang } from '@/lib/i18n';
import { photoAttrs } from '@/lib/images';
import { venueName, type EventProgram, type ProgramDay } from '@/lib/programas';
import { dayLabel, timeLabel } from '@/components/EventProgram';

// Portada: el evento grande que está pasando, con lo que hay hoy y mañana. Solo sale mientras dura un evento
// con programa (lib/programas.ts) y toma el lugar de la banda ocre (EventStrip); al terminar se quita sola.
const PHOTO_CELLS = ['col-span-2 aspect-[16/9]', 'aspect-square', 'aspect-square'];

export default function EventNow({ event, program, today, lang }: { event: TequisEvent; program: EventProgram; today: string; lang: Lang }) {
  const en = lang === 'en';
  const page = `/evento/${event.slug}`;
  const days = program.days.filter((d) => d.date >= today && d.items.length > 0).slice(0, 2);
  const name = (d: ProgramDay) => (d.date === today ? (en ? 'Today' : 'Hoy') : dayLabel(d.date, lang));
  const photos = [event.imageUrls[0], event.imageUrls[2], event.imageUrls[4]].filter((u): u is string => Boolean(u));
  return (
    <section aria-labelledby="ahora-title" className="bg-green py-20 text-bg lg:py-28">
      <div className="frame grid grid-cols-1 gap-12 lg:grid-cols-2 lg:gap-20">
        <div className="grid grid-cols-2 gap-2 self-start">
          {photos.map((src, i) => (
            <div key={src} data-reveal="image" className={`overflow-hidden ${PHOTO_CELLS[i]}`}>
              {/* eslint-disable-next-line @next/next/no-img-element */}
              <img {...photoAttrs(src, i === 0 ? '(min-width: 1024px) 50vw, 100vw' : '(min-width: 1024px) 25vw, 50vw')} alt={event.title} loading="lazy" className="size-full object-cover" />
            </div>
          ))}
        </div>
        <div>
          <h2 id="ahora-title" data-split="lines" className="heading max-w-[14ch]">{en ? 'The Villa Navideña is on' : 'Ya está la Villa Navideña'}</h2>
          <p data-reveal="up" className="mt-6 max-w-[44ch] text-lead leading-snug">
            {en
              ? 'Ice rink, carousel and snowfalls, all free, every day until January 6.'
              : 'Pista de hielo, carrusel y nevadas, todo gratis y todos los días hasta el 6 de enero.'}
          </p>
          <div className="mt-10 space-y-8">
            {days.map((d) => (
              <div key={d.date} data-reveal="up">
                <h3 className="font-display text-title leading-none first-letter:uppercase">{name(d)}</h3>
                <ul className="mt-4 space-y-3">
                  {d.items.map((it, n) => (
                    <li key={n} className="grid grid-cols-[5.5rem_minmax(0,1fr)] gap-3">
                      <span className="tabular-nums opacity-80">{timeLabel(it.time, lang)}</span>
                      <span>
                        {it.title[lang]}
                        <span className="meta block opacity-80">{venueName(it.venue, lang)}</span>
                      </span>
                    </li>
                  ))}
                </ul>
              </div>
            ))}
          </div>
          <div data-reveal="up" className="mt-10 flex flex-wrap gap-3">
            <Link href={href(lang, page)} data-umami-event="portada-villa" className="rounded-full bg-white px-6 py-3.5 font-medium text-ink transition-colors hover:bg-ochre">
              {en ? 'Hours, program and videos' : 'Horarios, programa y videos'}
            </Link>
            <Link href={href(lang, '/lugares/hospedaje/en-el-centro')} className="rounded-full bg-white/15 px-6 py-3.5 font-medium transition-colors hover:bg-white hover:text-ink">
              {en ? 'Where to stay nearby' : 'Dónde dormir cerca'}
            </Link>
          </div>
        </div>
      </div>
    </section>
  );
}
