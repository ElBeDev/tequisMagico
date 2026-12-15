import { createHash } from 'node:crypto';

// Fotos editoriales del sitio (portada, secciones de historia y guía), todas de Wikimedia
// Commons con licencia que permite uso con atribución. Cada una aparece en /creditos.
// Si agregas una aquí, agrega su autor y licencia exactos tal como vienen en su página.

export type Photo = {
  src: string;
  page: string;
  title: string;
  author: string;
  // 'Facebook del Municipio': fotos de un evento que organiza el municipio, de su Facebook oficial (las mismas
  // de la ficha del evento; origen en docs/datos/creditos-imagenes.md). No hay fotos libres de la Villa Navideña.
  license: 'CC BY-SA 4.0' | 'CC BY-SA 3.0' | 'CC BY-SA 2.0' | 'CC BY 4.0' | 'CC BY 3.0' | 'CC BY 2.0' | 'Facebook del Municipio';
};

const municipio = (file: string, origin: string, title: string): Photo => ({
  src: `https://panel.tequismagico.com/uploads/eventos/${file}`,
  // `reel/<id>`: cuadro de un video del municipio; si no, el id de la foto. El `#archivo` la hace única: varias
  // fotos salen del mismo video, y la app usa `page` como identificador de cada crédito.
  page: origin.startsWith('reel/') ? `https://www.facebook.com/${origin}/#${file.replace('.jpg', '')}` : `https://www.facebook.com/photo/?fbid=${origin}`,
  title,
  author: 'Municipio de Tequisquiapan',
  license: 'Facebook del Municipio',
});

/**
 * Wikimedia guarda cada archivo en /<md5[0]>/<md5[0..1]>/ de su nombre; con `width` pide la
 * miniatura de ese ancho (más ligera que el original, que a veces pesa varios MB).
 */
function commons(file: string, title: string, author: string, license: Photo['license'], width = 1920): Photo {
  const name = file.replace(/ /g, '_');
  const md5 = createHash('md5').update(name).digest('hex');
  const dir = `${md5[0]}/${md5.slice(0, 2)}`;
  const enc = encodeURIComponent(name);
  return {
    src: `https://upload.wikimedia.org/wikipedia/commons/thumb/${dir}/${enc}/${width}px-${enc}`,
    page: `https://commons.wikimedia.org/wiki/File:${enc}`,
    title,
    author,
    license,
  };
}

// Las 8 fotos genéricas por categoría que ya usa la base (ver docs/datos/creditos-imagenes.md),
// más las fotos editoriales de Tequis.
export const PHOTOS = {
  plaza: commons('Plaza_principal_en_Tequisquiapan.jpg', 'Plaza principal en Tequisquiapan', 'A01651034 MaferGonzález', 'CC BY-SA 4.0'),
  iglesia: commons('Iglesia_Tequisquiapan.jpg', 'Iglesia Tequisquiapan', 'A01197141 Zuriel', 'CC BY-SA 4.0'),
  portales: commons('Portales_de_Tequisquiapan.jpg', 'Portales de Tequisquiapan', 'A01703787 Edith', 'CC BY-SA 4.0'),
  globos: commons('Globos_Querétaro.jpg', 'Globos Querétaro', 'Melissaromeroor', 'CC BY-SA 4.0'),
  cata: commons('Cata_de_quesos_y_vino.jpg', 'Cata de quesos y vino', 'Axel Ricardo Ramos Muñoz', 'CC BY-SA 4.0'),
  alberca: commons('Tequis_Hotel_Pool_(4)_-_Flickr_-_Carl_Campbell.jpg', 'Tequis Hotel Pool', 'Carl Campbell', 'CC BY 2.0'),
  gastronomia: commons('Gastronomía_mexicana.jpg', 'Gastronomía mexicana', 'Enrique Damián', 'CC BY-SA 4.0'),
  artesanias: commons('Artesanías_en_Tequisquiapan.jpg', 'Artesanías en Tequisquiapan', 'WikiMZC', 'CC BY-SA 4.0'),

  // Fotos de Tequis específicamente, revisadas una por una (autor y licencia contra la API de Commons, nov 2026).
  parroquiaAtardecer: commons('Tequis.jpg', 'Parroquia de Tequisquiapan al atardecer', 'Jjos2018', 'CC BY-SA 4.0'),
  parroquiaNoche: commons('TequisNoche.jpg', 'Parroquia de Tequisquiapan de noche', 'Jjos2018', 'CC BY-SA 4.0'),
  parroquiaTarde: commons('Una_tarde_en_la_Parroquia.JPG', 'Una tarde en la Parroquia', 'Christian Espino Cruz', 'CC BY-SA 4.0'),
  plazaLetras: commons('Tequis_Plaza_I_(31540630618).jpg', 'Tequis Plaza I', 'Carl Campbell', 'CC BY-SA 2.0'),
  // En Commons se llama "Templo de Santa María", pero es la parroquia de la Asunción (cúpula rosa), no la Magdalena.
  parroquiaAtrio: commons('TemploSantaMaríaTequis.jpg', 'Parroquia de Santa María de la Asunción', 'Thelmadatter', 'CC BY-SA 3.0'),
  quiosco: commons('PlazaKioskTequis.jpg', 'Plaza y quiosco de Tequisquiapan', 'AlejandroLinaresGarcia', 'CC BY-SA 3.0'),
  portalesPlaza: commons('PortalesTequis.jpg', 'Portales de la plaza de Tequisquiapan', 'AlejandroLinaresGarcia', 'CC BY-SA 3.0'),
  calleNinosHeroes: commons('Calle_Niños_Héroes,_Tequisquiapan.jpg', 'Calle Niños Héroes, Tequisquiapan', 'Diego Zamorano Pulido', 'CC BY-SA 4.0'),
  callejonPiojo: commons('Callejón_del_Piojo.jpg', 'Callejón del Piojo', 'Emanuel De Lucio', 'CC BY-SA 4.0'),
  globoValle: commons('Tequisquiapan,_Querétaro_(24461457671).jpg', 'Globo aerostático en Tequisquiapan', 'Comisión Mexicana de Filmaciones', 'CC BY-SA 2.0'),
  mercadoTequesquicalli: commons('Tequis009.jpg', 'Mercado de Artesanías Tequesquicalli', 'Thelmadatter', 'CC BY-SA 4.0'),
  // Mercados públicos (revisión de compras, 19 nov 2026): fotos de cada mercado que se usan en su ficha.
  mercadoTequesquicalliFachada: commons('Mercado_Tequesquicalli_Tequisquiapan.jpg', 'Fachada del Mercado Tequesquicalli', 'A01650705 Aura', 'CC BY-SA 4.0'),
  mercadoTequesquicalliEntrada: commons('Mercado_de_Artesanías_Tequisquiapan.jpg', 'Entrada del Mercado de Artesanías Tequesquicalli', 'A01337320Rosa', 'CC BY-SA 4.0'),
  mercadoTequesquicalliPasillo: commons('Tequis011.jpg', 'Pasillo del Mercado de Artesanías Tequesquicalli', 'Thelmadatter', 'CC BY-SA 4.0'),
  mercadoTelesforoTrejo: commons('Mercado_de_artesanías_de_Tequisquapan._-_panoramio.jpg', 'Interior del Mercado Artesanal Telésforo Trejo', 'ArCaRa', 'CC BY 3.0'),
  mercadoMunicipal: commons('InsideMarketTequis.jpg', 'Interior del Mercado Guadalupano Municipal', 'Thelmadatter', 'CC BY-SA 3.0'),
  mercadoMunicipalPuestos: commons('MunicipalMarketTequis.jpg', 'Puestos del Mercado Guadalupano Municipal', 'Thelmadatter', 'CC BY-SA 3.0'),
  // Parque La Pila (20 nov 2026): las tres fotos de su ficha, tomadas en el parque durante la Feria del Queso y el Vino de 2011.
  parqueLaPila: commons('FeriaQuesoVino27.jpg', 'Parque La Pila durante la Feria del Queso y el Vino (2011)', 'AlejandroLinaresGarcia', 'CC BY-SA 3.0'),
  parqueLaPilaJardin: commons('FeriaQuesoVino30.jpg', 'Jardín del Parque La Pila durante la Feria del Queso y el Vino (2011)', 'AlejandroLinaresGarcia', 'CC BY-SA 3.0'),
  parqueLaPilaAndador: commons('FeriaQuesoVino28.jpg', 'Andador del Parque La Pila durante la Feria del Queso y el Vino (2011)', 'AlejandroLinaresGarcia', 'CC BY-SA 3.0'),
  // Ruta Histórica (19 nov 2026): fotos de la plaza, la parroquia, la Magdalena y el Centro Geográfico.
  plazaJardin: commons('Vista_del_jardin_principal_de_Tequis.jpg', 'Jardín principal de Tequis', 'A00826385 Daniela', 'CC BY-SA 4.0'),
  plazaKiosco: commons('Tequisquiapan_kiosco.jpg', 'Quiosco de la Plaza Miguel Hidalgo', 'Lunita28mx', 'CC BY 4.0'),
  plazaPortales: commons('TequisquiapanCentro.jpg', 'Arcos de la plaza principal', 'Susan Mendoza', 'CC BY-SA 4.0'),
  parroquiaFachada: commons('Parroquia_Santa_María_de_la_Asunción_en_Tequisquiapan.jpg', 'Parroquia de Santa María de la Asunción', 'A01651034 MaferGonzález', 'CC BY-SA 4.0'),
  parroquiaDia: commons('Templo_Parroquial_Santa_María_de_la_Asunción_de_Tequisquiapan.jpg', 'Templo Parroquial Santa María de la Asunción', 'Salazar Lira Hanna Elizabeth', 'CC BY-SA 4.0'),
  parroquiaIluminada: commons('Parroquia_de_Santa_María_de_la_Asunción_iluminado.jpg', 'Parroquia de Santa María de la Asunción iluminada', 'Mariana Lara', 'CC BY-SA 3.0'),
  parroquiaPresbiterio: commons('Presbiterio,_Parroquia_Santa_María_de_la_Asunción.JPG', 'Presbiterio de la parroquia', 'Laura Marcela Tejada López', 'CC BY-SA 4.0'),
  parroquiaTorre: commons('Parroquia_Santa_María_de_la_Asunción_(Tequisquiapan).jpg', 'Parroquia de Santa María de la Asunción', 'WikiMZC', 'CC BY-SA 4.0'),
  magdalenaFrente: commons('Frente_de_la_iglesia_María_Magdalena_Tequisquiapan_Querétaro.jpg', 'Templo de Santa María Magdalena', 'Pabliotecario', 'CC BY-SA 4.0'),
  magdalenaFachada: commons('Fachada_de_la_iglesia_del_Barrio_de_la_Magdalena,_Tequisquiapan_Qro.jpg', 'Fachada del templo de la Magdalena', 'MariaETX', 'CC BY-SA 4.0'),
  magdalenaNave: commons('Iglesia_barrio_de_la_Magdalena,_Tequisquiapan,_Querétaro.jpg', 'Nave del templo de la Magdalena', 'Erazolo', 'CC BY-SA 4.0'),
  magdalenaInterior: commons('É_Interior_de_la_iglesia_de_la_Magdalena_Tequisquiapan,_Queretaro.jpg', 'Interior del templo de la Magdalena', 'ItzelTX', 'CC BY-SA 4.0'),
  magdalenaFuente: commons('Fuente_de_la_fundación.jpg', 'Fuente de la capilla del Barrio de la Magdalena', 'SusanViajes', 'CC BY-SA 4.0'),
  centroGeografico01: commons('Centro_geográfico_de_México_en_Tequisquiapan,_Querétaro_01.jpg', 'Monumento al Centro Geográfico de México', 'Isaacvp', 'CC BY-SA 4.0'),
  centroGeografico07: commons('Centro_geográfico_de_México_en_Tequisquiapan,_Querétaro_07.jpg', 'Base del monumento al Centro Geográfico', 'Isaacvp', 'CC BY-SA 4.0'),
  centroGeografico03: commons('Centro_geográfico_de_México_en_Tequisquiapan,_Querétaro_03.jpg', 'Placa del monumento al Centro Geográfico', 'Isaacvp', 'CC BY-SA 4.0'),
  pendulo: commons('Péndulo_de_Tequisquiapan.jpg', 'Péndulo del Centro Geográfico', 'Abril7j99', 'CC BY-SA 4.0', 1280),
  feriaQuesoVino: commons('FeriaQuesoVino01.jpg', 'Feria del Queso y el Vino', 'AlejandroLinaresGarcia', 'CC BY-SA 3.0'),
  vinedosDeCote: commons('De_Cote_-_Casa_Vitivinícola_-_Olivos_y_Viñedos.jpg', 'De Cote, Casa Vitivinícola: olivos y viñedos', 'Ruydiez', 'CC BY-SA 4.0'),
  cesteria: commons('BasketsTequis.jpg', 'Canastas a la venta en Tequisquiapan', 'AlejandroLinaresGarcia', 'CC BY-SA 3.0'),
  feriaQuesoTabla: commons('Feria_del_queso.jpg', 'Tabla de quesos en la Feria del Queso y el Vino', 'SusanViajes', 'CC BY-SA 4.0'),
  penaBernalPueblo: commons('Vista_de_la_Peña_de_Bernal.jpg', 'La Peña de Bernal desde la calle principal', 'Bastian Corelia', 'CC BY-SA 4.0'),
  penaBernal: commons('Peña_de_Bernal_(Querétaro).jpg', 'Peña de Bernal (Querétaro)', 'Juan Carlos Fonseca Mata', 'CC BY-SA 4.0'),
  penaBernalNoche: commons('Peña_de_Bernal,_Querétaro_(33184543251).jpg', 'Peña de Bernal de noche', 'Comisión Mexicana de Filmaciones', 'CC BY-SA 2.0'),

  // Pueblos cercanos (sección "Cerca de Tequis" de la portada), revisadas contra la API de Commons, nov 2026.
  cadereytaPlaza: commons('Plaza_Principal_de_Cadereyta_de_Montes,_Querétaro_(24172888469).jpg', 'Plaza principal de Cadereyta de Montes', 'Comisión Mexicana de Filmaciones', 'CC BY-SA 2.0', 960),
  ezequielMontesParroquia: commons('Parroquia_de_San_Sebastian_Martir,_Ezequiel_Montes,_Querétaro-_San_Sebastián_parish_(24457610941).jpg', 'Parroquia de San Sebastián Mártir, Ezequiel Montes', 'Comisión Mexicana de Filmaciones', 'CC BY-SA 2.0', 960),
  sanJuanDelRio: commons('Templo_de_San_Juan_de_Dios_SJR.JPG', 'Templo de San Juan de Dios, San Juan del Río', 'G2357', 'CC BY-SA 4.0', 960),
  acueductoQueretaro: commons('Acueducto_de_Querétaro_-_Santiago_de_Querétaro,_México.jpg', 'Acueducto de Querétaro', 'Juan Carlos Fonseca Mata', 'CC BY-SA 4.0', 960),
  villaCarrusel: municipio('evento-villa-navidena-carrusel.jpg', '1282230813942290', 'Villa Navideña 2025: el carrusel frente a la parroquia'),
  villaArbol: municipio('evento-villa-navidena-arbol.jpg', '1282230817275623', 'Villa Navideña 2025: el árbol y las casitas'),
  villa2026Plaza: municipio('evento-villa-navidena-2026-plaza.jpg', 'reel/2476259853114957', 'Villa Navideña 2026: la plaza con globos de papel'),
  villa2026Cupula: municipio('evento-villa-navidena-2026-cupula.jpg', 'reel/2476259853114957', 'Villa Navideña 2026: el árbol artesanal y la cúpula de la parroquia'),
  villa2026Fuegos: municipio('evento-villa-navidena-2026-fuegos.jpg', 'reel/2476259853114957', 'Villa Navideña 2026: fuegos artificiales en el encendido'),
  villa2026PapelPicado: municipio('evento-villa-navidena-2026-papel-picado.jpg', 'reel/2476259853114957', 'Villa Navideña 2026: papel picado sobre los puestos'),
  villaAtardecer: municipio('evento-villa-navidena-atardecer.jpg', '1282230810608957', 'Villa Navideña 2025 al atardecer'),
} satisfies Record<string, Photo>;

// Título de cada foto en inglés, para /en/credits. Es `Record` de todas las claves a propósito:
// una foto nueva sin su título en inglés no compila.
export const PHOTO_TITLES_EN: Record<keyof typeof PHOTOS, string> = {
  plaza: 'Main plaza of Tequisquiapan',
  iglesia: 'Church in Tequisquiapan',
  portales: 'Arcades of Tequisquiapan',
  globos: 'Hot-air balloons in Querétaro',
  cata: 'Cheese and wine tasting',
  alberca: 'Tequis hotel pool',
  gastronomia: 'Mexican food',
  artesanias: 'Crafts in Tequisquiapan',
  parroquiaAtardecer: 'Tequisquiapan parish church at sunset',
  parroquiaNoche: 'Tequisquiapan parish church at night',
  parroquiaTarde: 'An afternoon at the parish church',
  plazaLetras: 'Tequis Plaza I',
  parroquiaAtrio: 'Parish church of Santa María de la Asunción',
  quiosco: 'Plaza and bandstand of Tequisquiapan',
  portalesPlaza: 'Arcades on the Tequisquiapan plaza',
  calleNinosHeroes: 'Calle Niños Héroes, Tequisquiapan',
  callejonPiojo: 'Callejón del Piojo',
  globoValle: 'Hot-air balloon in Tequisquiapan',
  mercadoTequesquicalli: 'Tequesquicalli crafts market',
  mercadoTequesquicalliFachada: 'Front of the Tequesquicalli market',
  mercadoTequesquicalliEntrada: 'Entrance to the Tequesquicalli crafts market',
  mercadoTequesquicalliPasillo: 'Aisle in the Tequesquicalli crafts market',
  mercadoTelesforoTrejo: 'Inside the Telésforo Trejo crafts market',
  mercadoMunicipal: 'Inside the Guadalupano municipal market',
  mercadoMunicipalPuestos: 'Stalls at the Guadalupano municipal market',
  parqueLaPila: 'Parque La Pila during the Cheese and Wine Fair (2011)',
  parqueLaPilaJardin: 'Lawn at Parque La Pila during the Cheese and Wine Fair (2011)',
  parqueLaPilaAndador: 'Walkway at Parque La Pila during the Cheese and Wine Fair (2011)',
  plazaJardin: 'Main garden of Tequis',
  plazaKiosco: 'Bandstand in Plaza Miguel Hidalgo',
  plazaPortales: 'Arches on the main plaza',
  parroquiaFachada: 'Parish church of Santa María de la Asunción',
  parroquiaDia: 'Parish church of Santa María de la Asunción',
  parroquiaIluminada: 'Parish church of Santa María de la Asunción lit up',
  parroquiaPresbiterio: 'Chancel of the parish church',
  parroquiaTorre: 'Parish church of Santa María de la Asunción',
  magdalenaFrente: 'Church of Santa María Magdalena',
  magdalenaFachada: 'Facade of the church of La Magdalena',
  magdalenaNave: 'Nave of the church of La Magdalena',
  magdalenaInterior: 'Inside the church of La Magdalena',
  magdalenaFuente: 'Fountain at the chapel in the Barrio de la Magdalena',
  centroGeografico01: 'Geographic Center of Mexico monument',
  centroGeografico07: 'Base of the Geographic Center monument',
  centroGeografico03: 'Plaque on the Geographic Center monument',
  pendulo: 'Pendulum at the Geographic Center',
  feriaQuesoVino: 'Cheese and Wine Fair',
  vinedosDeCote: 'De Cote winery: olive trees and vineyards',
  cesteria: 'Baskets for sale in Tequisquiapan',
  feriaQuesoTabla: 'Cheese board at the Cheese and Wine Fair',
  penaBernalPueblo: 'The Peña de Bernal from the main street',
  penaBernal: 'Peña de Bernal (Querétaro)',
  penaBernalNoche: 'Peña de Bernal at night',
  cadereytaPlaza: 'Main plaza of Cadereyta de Montes',
  ezequielMontesParroquia: 'Parish church of San Sebastián Mártir, Ezequiel Montes',
  sanJuanDelRio: 'Church of San Juan de Dios, San Juan del Río',
  acueductoQueretaro: 'Querétaro aqueduct',
  villaCarrusel: '2025 Villa Navideña: the carousel in front of the parish church',
  villaArbol: '2025 Villa Navideña: the tree and the little houses',
  villa2026Plaza: '2026 Villa Navideña: the plaza under paper lanterns',
  villa2026Cupula: '2026 Villa Navideña: the handcrafted tree and the church dome',
  villa2026Fuegos: '2026 Villa Navideña: fireworks at the tree lighting',
  villa2026PapelPicado: '2026 Villa Navideña: papel picado over the stalls',
  villaAtardecer: '2025 Villa Navideña at sunset',
};

export const LICENSE_URLS: Record<Photo['license'], string> = {
  'CC BY-SA 4.0': 'https://creativecommons.org/licenses/by-sa/4.0/deed.es',
  'CC BY-SA 3.0': 'https://creativecommons.org/licenses/by-sa/3.0/deed.es',
  'CC BY-SA 2.0': 'https://creativecommons.org/licenses/by-sa/2.0/deed.es',
  'CC BY 4.0': 'https://creativecommons.org/licenses/by/4.0/deed.es',
  'CC BY 3.0': 'https://creativecommons.org/licenses/by/3.0/deed.es',
  'CC BY 2.0': 'https://creativecommons.org/licenses/by/2.0/deed.es',
  'Facebook del Municipio': 'https://www.facebook.com/tequismpio',
};
