// Slug viejo de un lugar → slug actual. Los slugs salen del nombre (no hay columna `slug`), así
// que renombrar un lugar en el panel cambia su URL y la vieja da 404. Si Google ya la tenía,
// agrégala aquí: proxy.ts la redirige (308) en español (/lugar/…) y en inglés (/en/place/…).
// Solo para el mismo negocio con otro nombre; un lugar que no existe se queda en 404.
export const PLACE_REDIRECTS: Record<string, string> = {
  // 5 nov 2026: dados de alta de nuevo con su nombre y datos reales (databasefix_research_2026-11.sql).
  'queseria-vai': 'finca-vai',
  'balneario-el-oasis': 'parque-acuatico-el-oasis',
  // 10 nov 2026: mismo hotel con su nombre real (databaseseed_hospedaje_2026-11-10.sql).
  'hotel-posada-tequisquiapan': 'posada-tequisquiapan',
  // 16 nov 2026: "La Pila" era una ficha aparte de la pila de 1567, que está dentro del parque y le da
  // su nombre (misma dirección y coordenadas). Se unió al parque (databasefix_seo_2026-11-16.sql).
  // El parque se dio de baja el 19 nov y se reactivó el 20 con fotos suyas de Commons.
  'la-pila': 'parque-la-pila',
  // 16 nov 2026: "Wine Bar Freixenet" con su nombre real (databasefix_sala_vive_wine_bar_2026-11-16.sql).
  'wine-bar-freixenet': 'sala-vive-wine-bar',
  // 18 nov 2026: "Wings Bar" con su nombre actual (databasefix_terraza_wings_2026-11-18.sql).
  'wings-bar': 'terraza-wings',
  // 18 nov 2026: "Hotel Asunción Hacienda del Carmen" con el nombre de su letrero y sus redes (databasefix_hotel_asuncion_2026-11-18.sql).
  'hotel-asuncion-hacienda-del-carmen': 'hotel-asuncion',
  // 19 nov 2026: "7 Soles" con el nombre de su perfil, Posada Siete Soles (databasefix_posada_siete_soles_2026-11-19.sql).
  '7-soles': 'posada-siete-soles',
  // 19 nov 2026: "Elohim" con el nombre de su página, Hotel Elohim (databasefix_elohim_2026-11-19.sql).
  'elohim': 'hotel-elohim',
  // 19 nov 2026: hoteles con el nombre de sus cuentas (databasefix_hotel_el_pedregal / _hotel_el_arrullo_2026-11-19.sql).
  'hotel-del-pedregal': 'hotel-el-pedregal',
  'posada-el-arrullo': 'hotel-el-arrullo',
  'hotel-villa-campestre': 'hospedaje-villa-campestre',
  'los-sauces': 'hotel-sauces',
  'posada-mezquites': 'hotel-los-mezquites',
  // 1 dic 2026: mismo hotel con el nombre que usa en Booking (databaseseed_hospedaje_booking_2026-12-01.sql).
  'hotel-villa-florencia': 'gran-hotel-firenze',
  // 1 dic 2026: reactivado con el nombre de su Facebook y de Booking (antes "Hostal Pahpaqui").
  'hostal-pahpaqui': 'casa-pahpaqui',
  'villas-amalu': 'villas-amalur',
  // 19 nov 2026: "Querencia Media Luna" con el nombre de su página (databasefix_querencia_media_luna_2026-11-19.sql).
  'querencia-media-luna': 'taller-artesanal-querencia-media-luna',
  // 17 dic 2026: "Hotel Boutique La Herencia" con el nombre actual de su Facebook (databasefix_sin_confirmar_revision_2026-12-17.sql).
  'hotel-boutique-la-herencia': 'residencia-la-herencia',
};
