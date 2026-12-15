-- 13 dic 2026: programa oficial de la Villa Navideña 2026 (Tequisquiapan.travel en Facebook, 12 dic 2026;
-- coincide con Amanecer y AlertaQro del 12 dic). Corrige la pista de hielo: está en el Parque La Pila y de
-- lunes a jueves cierra a las 21:00 (antes decía 22:00, como el carrusel). No se da un horario único de la
-- Villa: el cartel general dice 12:00 a 21:00, pero el programa trae el pabellón hasta las 22:00 y el
-- carrusel hasta las 23:00. Año Nuevo: el programa de 2026 lo pone en la Plaza Miguel Hidalgo y no
-- menciona fuegos artificiales. Respaldo antes: /srv/tequis/backups/events-antes-villa-2026-12-13.dump.
UPDATE events SET
  short_description = 'Pista de hielo, carrusel y nevadas gratis',
  full_description = 'Villa navideña del municipio, del 13 de diciembre de 2026 al 6 de enero de 2027, con acceso gratuito. En la Plaza Miguel Hidalgo: carrusel de dos pisos (lunes a jueves de 15:00 a 22:00; viernes a domingo de 14:00 a 23:00), nevadas artificiales cada noche desde las 19:00 y pabellón de emprendedores locales de 12:00 a 22:00. En el Parque La Pila: pista de hielo (lunes a jueves de 15:00 a 21:00; viernes a domingo de 14:00 a 23:00). Casi todas las noches hay música en vivo en la plaza; el programa día por día está en la guía de Navidad.',
  updated_at = now()
WHERE id = 'fce52c67-31b7-4cee-9aaa-c46bd904e382'; -- Villa Navideña

UPDATE events SET
  short_description = 'Fin de año gratis en la plaza',
  full_description = 'Fin de año gratis en la Plaza Miguel Hidalgo, dentro del programa de la Villa Navideña 2026: The Issues a las 20:00 y DJ Diana Gil a las 23:00, hasta el recibimiento de 2027 a medianoche. Ese día, a las 13:00, hay también una "Ceremonia del poder de la gratitud" en la misma plaza.',
  location_name = 'Plaza Miguel Hidalgo',
  address = 'Plaza Miguel Hidalgo, Centro',
  tags = ARRAY['Año Nuevo', 'Fiesta', 'Música'],
  updated_at = now()
WHERE id = '81d4781f-4b84-4003-885e-2cefbb70390b'; -- Año Nuevo en la Plaza
