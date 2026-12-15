import { Photo } from '@/components/Cards';

// Galería de la ficha. Las fotos de los negocios vienen en cualquier proporción (horizontales,
// cuadradas, verticales), así que el bloque tiene alto fijo y cada foto se recorta a su celda: si
// cada una toma su alto natural, la columna derecha no cuadra con la principal. En pantalla ancha:
// la principal a la izquierda y hasta tres a la derecha (una arriba y dos abajo). En celular: la
// principal y las demás como miniaturas cuadradas debajo.
const SIDE_COLS = ['', 'grid-cols-1', 'grid-cols-2', 'grid-cols-3'];
// Lugar de cada foto de la derecha según cuántas hay (1, 2 o 3) en la rejilla de 2 × 2.
const SIDE_CELLS = [[], ['sm:col-span-2 sm:row-span-2'], ['sm:col-span-2', 'sm:col-span-2'], ['sm:col-span-2', '', '']];

export default function Gallery({ photos, name, label }: { photos: string[]; name: string; label: string }) {
  const [main = null, ...rest] = photos;
  const side = rest.slice(0, 3);
  if (side.length === 0) {
    return (
      <div className="frame">
        <div data-reveal="image" data-lcp className="overflow-hidden">
          <Photo priority src={main} alt={name} label={label} sizes="100vw" className="aspect-[16/9] w-full" />
        </div>
      </div>
    );
  }
  return (
    <div className="frame grid grid-cols-1 gap-2 sm:aspect-[16/7] sm:grid-cols-[2fr_1fr]">
      <div data-reveal="image" data-lcp className="min-h-0 overflow-hidden">
        <Photo priority src={main} alt={name} label={label} sizes="(min-width: 640px) 66vw, 100vw" className="aspect-[4/3] w-full sm:aspect-auto sm:h-full" />
      </div>
      <div className={`grid min-h-0 gap-2 ${SIDE_COLS[side.length]} sm:grid-cols-2 sm:grid-rows-2`}>
        {side.map((src, i) => (
          <div key={src} data-reveal="image" className={`aspect-square min-h-0 overflow-hidden sm:aspect-auto ${SIDE_CELLS[side.length][i]}`}>
            <Photo src={src} alt={name} sizes="(min-width: 640px) 33vw, 33vw" className="size-full" />
          </div>
        ))}
      </div>
    </div>
  );
}
