-- 13 dic 2026 (2): la ficha de evento ya muestra galería (principal + 3) y el programa día por día
-- (web/lib/programas.ts). Fotos de la Villa en este orden: carrusel con la parroquia, árbol, casitas y
-- atardecer; la de los puestos (una pareja en primer plano) al final, fuera de la galería. La descripción
-- ya no manda a la guía por el programa: está en la misma ficha (y en la app, en la guía de Navidad).
UPDATE events SET
  image_urls = ARRAY[
    'https://panel.tequismagico.com/uploads/eventos/evento-villa-navidena-carrusel.jpg',
    'https://panel.tequismagico.com/uploads/eventos/evento-villa-navidena-arbol.jpg',
    'https://panel.tequismagico.com/uploads/eventos/evento-villa-navidena-casitas.jpg',
    'https://panel.tequismagico.com/uploads/eventos/evento-villa-navidena-atardecer.jpg',
    'https://panel.tequismagico.com/uploads/eventos/evento-villa-navidena-puestos.jpg'
  ]::text[],
  full_description = 'Villa navideña del municipio, del 13 de diciembre de 2026 al 6 de enero de 2027, con acceso gratuito. En la Plaza Miguel Hidalgo: carrusel de dos pisos (lunes a jueves de 15:00 a 22:00; viernes a domingo de 14:00 a 23:00), nevadas artificiales cada noche desde las 19:00 y pabellón de emprendedores locales de 12:00 a 22:00. En el Parque La Pila: pista de hielo (lunes a jueves de 15:00 a 21:00; viernes a domingo de 14:00 a 23:00). Casi todas las noches hay música en vivo en la plaza: conciertos, pastorelas, teatro y circo.',
  updated_at = now()
WHERE id = 'fce52c67-31b7-4cee-9aaa-c46bd904e382'; -- Villa Navideña
