-- 14 dic 2026: fotos reales de la Villa Navideña 2026 (cuadros de los reels públicos del Municipio, que la
-- organiza: facebook.com/reel/2476259853114957 y /1555833959641268, publicados el 14 dic). Van primero; las de
-- 2025 quedan después y la de los puestos (una pareja en primer plano) al final. Respaldo antes:
-- /srv/tequis/backups/events-antes-fotos-villa-2026-12-14.dump.
UPDATE events SET
  thumbnail_url = 'https://panel.tequismagico.com/uploads/eventos/evento-villa-navidena-2026-plaza.jpg',
  image_urls = ARRAY[
    'https://panel.tequismagico.com/uploads/eventos/evento-villa-navidena-2026-plaza.jpg',
    'https://panel.tequismagico.com/uploads/eventos/evento-villa-navidena-2026-aerea.jpg',
    'https://panel.tequismagico.com/uploads/eventos/evento-villa-navidena-2026-cupula.jpg',
    'https://panel.tequismagico.com/uploads/eventos/evento-villa-navidena-2026-papel-picado.jpg',
    'https://panel.tequismagico.com/uploads/eventos/evento-villa-navidena-2026-fuegos.jpg',
    'https://panel.tequismagico.com/uploads/eventos/evento-villa-navidena-2026-letras.jpg',
    'https://panel.tequismagico.com/uploads/eventos/evento-villa-navidena-carrusel.jpg',
    'https://panel.tequismagico.com/uploads/eventos/evento-villa-navidena-2026-arbol-luz.jpg',
    'https://panel.tequismagico.com/uploads/eventos/evento-villa-navidena-atardecer.jpg',
    'https://panel.tequismagico.com/uploads/eventos/evento-villa-navidena-puestos.jpg'
  ]::text[],
  updated_at = now()
WHERE id = 'fce52c67-31b7-4cee-9aaa-c46bd904e382';
