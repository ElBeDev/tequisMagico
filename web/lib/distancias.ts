// Distancias desde Tequis (/distancias). Kilómetros y minutos en auto calculados con OSRM
// (OpenStreetMap) desde la parroquia, el 29 nov 2026, sin tráfico: `node deploy/distancias-osrm.mjs
// docs/datos/destinos-coords-2026-11.json` → docs/datos/distancias-osrm-2026-11.json. Coordenadas,
// transporte público y notas de cada destino: docs/datos/investigacion-paseos-2026-11.md y
// docs/datos/investigacion-moverse-2026-11.md. Para cambiar un destino, cambia la coordenada en el
// JSON, vuelve a correr el script y copia aquí km y min: nada a ojo.

type T = { es: string; en: string };

export type Destination = {
  key: string;
  name: string;
  state: string;
  km: number;
  min: number;
  /** Cómo llegar sin auto desde Tequis. */
  bus: T;
  /** Aviso corto (cerrado, con reservación…). */
  note?: T;
  /** Página nuestra con más (ruta en español). */
  more?: string;
};

const DIRECT_ETN: T = { es: 'Directo en ETN', en: 'Direct on ETN' };
const NONE: T = { es: 'No encontramos ruta', en: 'No route found' };
const via = (es: string, en = es): T => ({ es: `Cambiando en ${es}`, en: `Change in ${en}` });

export const DESTINATIONS: Destination[] = [
  // Cerca
  { key: 'la-redonda', name: 'Viñedos La Redonda', state: 'Qro.', km: 15.3, min: 19, bus: { es: 'QroVan a Ezequiel Montes', en: 'QroVan to Ezequiel Montes' }, more: '/guias/vinedos-y-quesos' },
  { key: 'ezequiel-montes', name: 'Ezequiel Montes', state: 'Qro.', km: 17.5, min: 20, bus: { es: 'Directo en QroVan', en: 'Direct on QroVan' }, more: '/guias/alrededores#ezequiel-montes' },
  { key: 'freixenet', name: 'Freixenet (Finca Sala Vivé)', state: 'Qro.', km: 22, min: 28, bus: NONE, more: '/guias/vinedos-y-quesos#freixenet' },
  { key: 'san-juan-del-rio', name: 'San Juan del Río', state: 'Qro.', km: 22.2, min: 26, bus: { es: 'Directo en QroVan o ETN', en: 'Direct on QroVan or ETN' }, more: '/guias/alrededores#san-juan-del-rio' },
  { key: 'cadereyta', name: 'Cadereyta de Montes', state: 'Qro.', km: 29.7, min: 38, bus: { es: 'Por confirmar', en: 'Not confirmed' }, more: '/guias/alrededores#cadereyta' },
  { key: 'bernal', name: 'Peña de Bernal', state: 'Qro.', km: 30.1, min: 38, bus: via('Ezequiel Montes'), more: '/guias/pena-de-bernal' },
  { key: 'el-geiser', name: 'El Géiser', state: 'Hgo.', km: 37.1, min: 41, bus: NONE, note: { es: 'Cerrado desde octubre de 2026', en: 'Closed since October 2026' }, more: '#hidalgo' },
  { key: 'huichapan', name: 'Huichapan', state: 'Hgo.', km: 38.6, min: 47, bus: via('San Juan del Río'), more: '#hidalgo' },
  { key: 'tecozautla', name: 'Tecozautla', state: 'Hgo.', km: 38.9, min: 43, bus: NONE, more: '#hidalgo' },
  { key: 'colon', name: 'Colón y Soriano', state: 'Qro.', km: 42.9, min: 48, bus: via('Querétaro o San Juan del Río', 'Querétaro or San Juan del Río'), more: '/guias/alrededores#colon' },
  { key: 'tzibanza', name: 'Isla Tzibanzá', state: 'Qro.', km: 51.1, min: 75, bus: NONE, note: { es: 'Solo con reservación', en: 'Reservation only' }, more: '#tzibanza' },
  { key: 'amealco', name: 'Amealco de Bonfil', state: 'Qro.', km: 52.8, min: 59, bus: via('San Juan del Río'), more: '/guias/alrededores#amealco' },
  // De una a dos horas
  { key: 'queretaro', name: 'Querétaro', state: 'Qro.', km: 62, min: 62, bus: { es: 'Directo en Flecha Azul o ETN', en: 'Direct on Flecha Azul or ETN' }, more: '/traslados/queretaro' },
  { key: 'juriquilla', name: 'Juriquilla', state: 'Qro.', km: 74.8, min: 75, bus: via('Querétaro') },
  { key: 'san-joaquin', name: 'San Joaquín', state: 'Qro.', km: 85.9, min: 114, bus: via('Querétaro'), more: '/guias/alrededores#san-joaquin' },
  { key: 'penamiller', name: 'Peñamiller y Cañón del Paraíso', state: 'Qro.', km: 89.3, min: 114, bus: via('Querétaro'), more: '/guias/alrededores#sierra-gorda' },
  { key: 'ixmiquilpan', name: 'Ixmiquilpan', state: 'Hgo.', km: 90.6, min: 100, bus: via('Querétaro o San Juan del Río', 'Querétaro or San Juan del Río'), more: '#hidalgo' },
  { key: 'zimapan', name: 'Zimapán', state: 'Hgo.', km: 106.4, min: 116, bus: via('Querétaro'), more: '#hidalgo' },
  { key: 'pinal-de-amoles', name: 'Pinal de Amoles', state: 'Qro.', km: 113.8, min: 129, bus: { es: 'Por confirmar', en: 'Not confirmed' }, more: '/guias/alrededores#sierra-gorda' },
  { key: 'san-miguel-de-allende', name: 'San Miguel de Allende', state: 'Gto.', km: 114.9, min: 114, bus: via('Querétaro'), more: '/guias/alrededores#san-miguel-de-allende' },
  { key: 'mineral-de-pozos', name: 'Mineral de Pozos', state: 'Gto.', km: 134.9, min: 123, bus: via('Querétaro y San Luis de la Paz', 'Querétaro and San Luis de la Paz') },
  // Más de dos horas
  { key: 'tolantongo', name: 'Grutas de Tolantongo', state: 'Hgo.', km: 132.4, min: 154, bus: via('Querétaro e Ixmiquilpan', 'Querétaro and Ixmiquilpan'), more: '#hidalgo' },
  { key: 'jalpan', name: 'Jalpan de Serra', state: 'Qro.', km: 153, min: 169, bus: { es: 'Por confirmar', en: 'Not confirmed' }, more: '/guias/alrededores#sierra-gorda' },
  { key: 'dolores-hidalgo', name: 'Dolores Hidalgo', state: 'Gto.', km: 158.6, min: 154, bus: via('Querétaro') },
  { key: 'guanajuato', name: 'Guanajuato', state: 'Gto.', km: 207.7, min: 177, bus: via('Querétaro') },
  { key: 'huasca', name: 'Huasca de Ocampo', state: 'Hgo.', km: 224.8, min: 185, bus: via('la CDMX o Pachuca', 'Mexico City or Pachuca') },
  { key: 'xilitla', name: 'Xilitla y Las Pozas', state: 'SLP', km: 236.4, min: 276, bus: { es: 'Por confirmar', en: 'Not confirmed' }, more: '/guias/alrededores#xilitla' },
  // Ciudades
  { key: 'cdmx', name: 'Ciudad de México (Central del Norte)', state: 'CDMX', km: 172.3, min: 146, bus: DIRECT_ETN, more: '/traslados' },
  { key: 'toluca', name: 'Toluca', state: 'Edomex', km: 164.1, min: 143, bus: NONE },
  { key: 'pachuca', name: 'Pachuca', state: 'Hgo.', km: 196.5, min: 158, bus: NONE },
  { key: 'leon', name: 'León', state: 'Gto.', km: 229.6, min: 182, bus: DIRECT_ETN },
  { key: 'morelia', name: 'Morelia', state: 'Mich.', km: 250.2, min: 200, bus: DIRECT_ETN },
  { key: 'san-luis-potosi', name: 'San Luis Potosí', state: 'SLP', km: 255.9, min: 206, bus: DIRECT_ETN },
  { key: 'puebla', name: 'Puebla', state: 'Pue.', km: 301, min: 232, bus: DIRECT_ETN },
  { key: 'aguascalientes', name: 'Aguascalientes', state: 'Ags.', km: 343.7, min: 263, bus: NONE },
  { key: 'guadalajara', name: 'Guadalajara', state: 'Jal.', km: 407.8, min: 319, bus: DIRECT_ETN },
  { key: 'monterrey', name: 'Monterrey', state: 'N.L.', km: 751, min: 577, bus: DIRECT_ETN },
];

export const CITY_KEYS = new Set(['cdmx', 'toluca', 'pachuca', 'leon', 'morelia', 'san-luis-potosi', 'puebla', 'aguascalientes', 'guadalajara', 'monterrey']);

/** "38 min", "1 h 55 min" (redondeado a 5 minutos). */
export function driveTime(min: number): string {
  const m = Math.max(5, Math.round(min / 5) * 5);
  if (m < 60) return `${m} min`;
  const h = Math.floor(m / 60);
  const r = m % 60;
  return r ? `${h} h ${r} min` : `${h} h`;
}
