-- APLICADA el 2026-11-18 en la base del VPS, con respaldo previo en /root/respaldos/places-20261118-palapa.sql.
-- La Palapa Sensorial: datos y foto de sus cuentas (18 nov 2026).
-- Web propia: lapalapasensorial.weebly.com (de 2019): Ezequiel Montes #3 frente al Parque La Pila, reservaciones al
--   427 189 6771, horario de 2019 (domingo a miércoles 13-22, jueves a sábado 13-24). Sus imágenes son logos y fotos de
--   stock: no se usan.
-- Facebook facebook.com/lapalapasensorialtx ("La Palala Sensorial Restaurante Grill", 251; "Ezequiel Montes #3", igual a
--   la base; 442 374 5407 y lapalapasensorial@gmail.com; enlaza a lacienegarestaurante.com, que no es suyo). Su última
--   publicación es del 28 sep 2019 y sus fotos son carteles con imágenes de stock.
-- Instagram @palapa_reataurante (dado por el dueño del sitio; "La palapa Sensorial grill", 7 publicaciones del 4 al 9 oct
--   2026, etiquetadas en "La Palapa Sensorial"). No da teléfono ni dirección. Su cartel dice "2 PM - 11 PM, lunes a
--   domingo" y menú por QR. Publicaciones: parrillada para 2 (arrachera, pechuga de pollo, chistorra y chorizo español con
--   papas, nopal asado con queso gratinado, cebollitas cambray y chile toreado), cortes con ensalada y hamburguesa de res.
-- Fotos: Instagram marca como "Contenido generado con IA" la de los cortes (DeRpACkRVJR); la parrillada y el festín
--   (DeIDLpxvjyQ, DeIFP5Qvt7S) miden 1376x768, tamaño típico de Gemini; la hamburguesa en el asador (DeGTOuvx5DT) parece
--   de stock. Solo se usa la hamburguesa con banderita junto a la ventana (DeGS7KREamY, 4 oct 2026, 960x720, foto de
--   celular con la calle al fondo).
-- Teléfono: ninguno de los dos se puede confirmar como vigente (427 189 6771 de la web de 2019, 442 374 5407 de
--   Facebook de 2019); se deja el de la base. Se quita "Deportes" (solo había un evento del Super Bowl de 2019).
-- Se queda con content_verified = false. Pendiente: confirmar teléfono.
BEGIN;
UPDATE places SET
  instagram_url = 'https://www.instagram.com/palapa_reataurante/',
  facebook_url = 'https://www.facebook.com/lapalapasensorialtx',
  email = 'lapalapasensorial@gmail.com',
  short_description = $v$Parrilladas, cortes y hamburguesas, frente al Parque La Pila$v$,
  full_description = $v$Restaurante grill en Ezequiel Montes 3, casi esquina con Fray Junípero Serra, frente al Parque La Pila. Sirve parrillada para dos, con arrachera, pechuga de pollo, chistorra y chorizo español acompañados de papas, nopal asado con queso gratinado, cebollitas cambray y chile toreado, además de cortes con ensalada y hamburguesas de res. Abre todos los días de 2 de la tarde a 11 de la noche.$v$,
  schedule_json = $v${"lunes": "14:00–23:00", "martes": "14:00–23:00", "miércoles": "14:00–23:00", "jueves": "14:00–23:00", "viernes": "14:00–23:00", "sábado": "14:00–23:00", "domingo": "14:00–23:00"}$v$::jsonb,
  tags = ARRAY[$v$Cortes$v$, $v$Hamburguesas$v$, $v$Centro$v$]::text[],
  image_urls = ARRAY[$v$https://panel.tequismagico.com/uploads/lugares/la-palapa-hamburguesa.jpg$v$]::text[],
  thumbnail_url = $v$https://panel.tequismagico.com/uploads/lugares/la-palapa-hamburguesa.jpg$v$,
  content_verified = false,
  updated_at = NOW()
WHERE id = '5eab6b57-8046-503b-ac10-35af8d166550'; -- La Palapa Sensorial
COMMIT;
