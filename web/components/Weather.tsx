import { Cloud, CloudFog, CloudLightning, CloudRain, CloudSun, Sun } from 'lucide-react';
import { WEATHER_LABEL, getForecast, weatherCredit, type WeatherDay, type WeatherKind } from '@/lib/weather';
import { todayInTequis } from '@/lib/data';
import type { Lang } from '@/lib/i18n';

const ICON: Record<WeatherKind, typeof Sun> = { clear: Sun, fair: Sun, partly: CloudSun, cloudy: Cloud, fog: CloudFog, rain: CloudRain, storm: CloudLightning };

function dayLabel(date: string, today: string, lang: Lang): string {
  if (date === today) return lang === 'en' ? 'Today' : 'Hoy';
  const f = new Intl.DateTimeFormat(lang === 'en' ? 'en-US' : 'es-MX', { timeZone: 'UTC', weekday: 'long', day: 'numeric' });
  const s = f.format(new Date(`${date}T00:00:00Z`));
  return s.charAt(0).toUpperCase() + s.slice(1);
}

/**
 * Pronóstico de Tequis en renglones (día, cielo, máxima/mínima, lluvia). `dates` limita los días
 * (p. ej. el fin de semana); sin `dates`, de hoy a `count` días. Si MET no responde, no pinta nada.
 */
export default async function Weather({ lang, dates, count = 5, title, className = '' }: { lang: Lang; dates?: string[]; count?: number; title?: string; className?: string }) {
  const today = todayInTequis();
  const all = await getForecast();
  const days: WeatherDay[] = dates ? all.filter((d) => dates.includes(d.date)) : all.filter((d) => d.date >= today).slice(0, count);
  if (days.length === 0) return null;
  const en = lang === 'en';
  return (
    <section className={className} aria-label={title ?? (en ? 'Weather forecast' : 'Pronóstico del clima')}>
      {title && <h2 className="heading max-w-[14ch]">{title}</h2>}
      <ul className={`${title ? 'mt-8' : ''} max-w-[640px] bg-surface`}>
        {days.map((d) => {
          const Icon = ICON[d.kind];
          return (
            <li key={d.date} className="flex items-center gap-5 px-6 py-4">
              <Icon className="size-7 shrink-0 text-green" strokeWidth={1.5} aria-hidden />
              <span className="min-w-0 flex-1">
                <span className="block font-medium">{dayLabel(d.date, today, lang)}</span>
                <span className="meta block text-muted">
                  {WEATHER_LABEL[d.kind][lang]}
                  {d.rain >= 0.5 && ` · ${d.rain} mm`}
                </span>
              </span>
              <span className="font-display text-lead tabular-nums">
                {d.max}° <span className="text-muted">/ {d.min}°</span>
              </span>
            </li>
          );
        })}
      </ul>
      <p className="meta mt-3 text-muted">
        <a href="https://www.met.no/en" target="_blank" rel="noopener" className="hover:underline">{weatherCredit(lang)}</a>
      </p>
    </section>
  );
}
