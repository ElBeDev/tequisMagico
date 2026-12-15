'use client';

import { useState } from 'react';
import { Play } from 'lucide-react';
import { photoAttrs } from '@/lib/images';
import type { Lang } from '@/lib/i18n';
import type { ProgramVideo } from '@/lib/programas';

// Reels públicos del organizador, con el reproductor oficial de Facebook (conserva su nombre y su enlace).
// Antes del play solo hay una foto nuestra: ni una petición a Facebook, ni cookies, ni peso extra. Lo dice
// el aviso de privacidad; si cambia esto, cámbialo también ahí.
const player = (url: string) =>
  `https://www.facebook.com/plugins/video.php?href=${encodeURIComponent(url)}&show_text=false&autoplay=true&width=360&height=640`;

export default function EventVideos({ videos, lang }: { videos: ProgramVideo[]; lang: Lang }) {
  const [playing, setPlaying] = useState<string | null>(null);
  const en = lang === 'en';
  return (
    <ul className="grid grid-cols-2 gap-2">
      {videos.map((v) => (
        <li key={v.url}>
          <div className="relative aspect-[9/16] overflow-hidden bg-black">
            {playing === v.url ? (
              <iframe
                src={player(v.url)}
                title={v.title[lang]}
                allow="autoplay; clipboard-write; encrypted-media; picture-in-picture; web-share"
                allowFullScreen
                className="absolute inset-0 size-full"
              />
            ) : (
              <button
                type="button"
                onClick={() => setPlaying(v.url)}
                aria-label={`${en ? 'Play video' : 'Ver video'}: ${v.title[lang]}`}
                data-umami-event="video-evento"
                data-umami-event-video={v.title.es}
                className="group absolute inset-0 size-full"
              >
                {/* eslint-disable-next-line @next/next/no-img-element */}
                <img {...photoAttrs(v.poster, '(min-width: 1024px) 30vw, 50vw')} alt="" loading="lazy" className="size-full object-cover" />
                <span className="absolute left-1/2 top-1/2 grid size-16 -translate-x-1/2 -translate-y-1/2 place-items-center rounded-full bg-white text-ink transition-colors group-hover:bg-ochre">
                  <Play className="ml-1 size-6 fill-current" aria-hidden />
                </span>
              </button>
            )}
          </div>
          <p className="mt-3 font-medium">{v.title[lang]}</p>
        </li>
      ))}
    </ul>
  );
}
