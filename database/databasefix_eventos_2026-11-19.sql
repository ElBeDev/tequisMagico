-- APLICADA el 2026-11-19 en la base del VPS, con respaldo previo en /root/respaldos/events-20261119.sql.
-- Revisión de eventos (docs/datos/eventos-revision-2026-11.md). Casi todos los organiza el Municipio, así que las fotos
-- salen de su Facebook oficial (facebook.com/tequismpio) o de tequis.travel (Turismo municipal), subidas a
-- /srv/tequis/uploads/eventos/. Origen de cada una en docs/datos/creditos-imagenes.md.
-- Los eventos sin ninguna foto real del propio evento se dan de baja (soft-delete, is_active = false) a petición del
-- dueño del sitio ("los que no tengan foto, quítalos"). Antes todos tenían fotos genéricas de Commons de la parroquia
-- o la plaza.
BEGIN;
UPDATE events SET
  image_urls = ARRAY[
    $v$https://panel.tequismagico.com/uploads/eventos/evento-feria-queso-vino-quesos.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/eventos/evento-feria-queso-vino-parroquia.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/eventos/evento-feria-queso-vino-cata.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/eventos/evento-feria-queso-vino-noche.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/eventos/evento-feria-queso-vino-fuegos.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/eventos/evento-feria-queso-vino-vinos.jpg$v$]::text[],
  thumbnail_url = $v$https://panel.tequismagico.com/uploads/eventos/evento-feria-queso-vino-quesos.jpg$v$,
  updated_at = NOW()
WHERE id = 'de96a0ba-d0e4-4094-ad3a-a3974e6f2f95'; -- Feria Nacional del Queso y Vino
UPDATE events SET
  image_urls = ARRAY[
    $v$https://panel.tequismagico.com/uploads/eventos/evento-tejedores-de-luz-catrinas.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/eventos/evento-tejedores-de-luz-papel-picado.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/eventos/evento-tejedores-de-luz-parroquia.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/eventos/evento-tejedores-de-luz-catrina.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/eventos/evento-tejedores-de-luz-altar.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/eventos/evento-tejedores-de-luz-alebrije.jpg$v$]::text[],
  thumbnail_url = $v$https://panel.tequismagico.com/uploads/eventos/evento-tejedores-de-luz-catrinas.jpg$v$,
  updated_at = NOW()
WHERE id = '4ea723ab-8589-4d99-9130-00cb8391480a'; -- Día de Muertos
UPDATE events SET
  image_urls = ARRAY[
    $v$https://panel.tequismagico.com/uploads/eventos/evento-villa-navidena-carrusel.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/eventos/evento-villa-navidena-arbol.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/eventos/evento-villa-navidena-casitas.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/eventos/evento-villa-navidena-puestos.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/eventos/evento-villa-navidena-atardecer.jpg$v$]::text[],
  thumbnail_url = $v$https://panel.tequismagico.com/uploads/eventos/evento-villa-navidena-carrusel.jpg$v$,
  updated_at = NOW()
WHERE id = 'fce52c67-31b7-4cee-9aaa-c46bd904e382'; -- Villa Navideña
UPDATE events SET
  image_urls = ARRAY[
    $v$https://panel.tequismagico.com/uploads/eventos/evento-enamorate-corazon.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/eventos/evento-enamorate-feria.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/eventos/evento-enamorate-plaza.jpg$v$]::text[],
  thumbnail_url = $v$https://panel.tequismagico.com/uploads/eventos/evento-enamorate-corazon.jpg$v$,
  updated_at = NOW()
WHERE id = '016d54df-d9ee-4e15-9235-c590b1a5daa3'; -- Enamórate en Tequisquiapan
UPDATE events SET
  image_urls = ARRAY[
    $v$https://panel.tequismagico.com/uploads/eventos/evento-fiesta-del-pueblo-noche.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/eventos/evento-fiesta-del-pueblo-rueda.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/eventos/evento-fiesta-del-pueblo-parroquia.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/eventos/evento-fiesta-del-pueblo-kiosco.jpg$v$]::text[],
  thumbnail_url = $v$https://panel.tequismagico.com/uploads/eventos/evento-fiesta-del-pueblo-noche.jpg$v$,
  updated_at = NOW()
WHERE id = '9c3e4505-a859-4ac3-86b9-d3f122b58330'; -- La Fiesta del Pueblo
UPDATE events SET
  image_urls = ARRAY[
    $v$https://panel.tequismagico.com/uploads/eventos/evento-santa-cruz-castillo.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/eventos/evento-santa-cruz-castillo-2.jpg$v$]::text[],
  thumbnail_url = $v$https://panel.tequismagico.com/uploads/eventos/evento-santa-cruz-castillo.jpg$v$,
  full_description = $v$Fiesta del Barrio de San Juan, del 1 al 5 de mayo; el día principal es el 3, con la tradicional Danza de Moros y Cristianos. En 2025 cerró con castillo de fuegos artificiales.$v$,
  updated_at = NOW()
WHERE id = '0d094ed3-5ce4-4d8c-b7c2-7348b8bcc3ec'; -- Fiesta de la Santa Cruz
UPDATE events SET
  image_urls = ARRAY[
    $v$https://panel.tequismagico.com/uploads/eventos/evento-fiestas-patrias-fuegos.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/eventos/evento-fiestas-patrias-parroquia.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/eventos/evento-fiestas-patrias-antorcha.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/eventos/evento-fiestas-patrias-papel-picado.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/eventos/evento-fiestas-patrias-pabellon.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/eventos/evento-fiestas-patrias-banderas.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/eventos/evento-fiestas-patrias-banderines.jpg$v$]::text[],
  thumbnail_url = $v$https://panel.tequismagico.com/uploads/eventos/evento-fiestas-patrias-fuegos.jpg$v$,
  updated_at = NOW()
WHERE id = '0e352881-1326-4cbd-a0ad-4a09eb1c0a23'; -- Fiestas Patrias
UPDATE events SET
  image_urls = ARRAY[
    $v$https://panel.tequismagico.com/uploads/eventos/evento-asuncion-procesion.jpg$v$]::text[],
  thumbnail_url = $v$https://panel.tequismagico.com/uploads/eventos/evento-asuncion-procesion.jpg$v$,
  updated_at = NOW()
WHERE id = '22d15e1f-283f-406b-a617-87261cd55d06'; -- Fiesta de Santa María de la Asunción
UPDATE events SET
  image_urls = ARRAY[
    $v$https://panel.tequismagico.com/uploads/eventos/evento-ano-nuevo-plaza.jpg$v$]::text[],
  thumbnail_url = $v$https://panel.tequismagico.com/uploads/eventos/evento-ano-nuevo-plaza.jpg$v$,
  updated_at = NOW()
WHERE id = '81d4781f-4b84-4003-885e-2cefbb70390b'; -- Año Nuevo en la Plaza
-- Soft-delete (is_active = false) a petición del dueño del sitio: sin ninguna foto real del evento.
UPDATE events SET is_active = false, updated_at = NOW() WHERE left(id::text, 8) IN (
  '758cca0d',
  '7edfd256',
  'ceb180a5',
  '82ab91dd',
  '8005da75',
  'a0fd09dd',
  'a25e9aa4',
  'a5268b28'
); -- Fiesta de la Fundación de Tequisquiapan; Noches de Leyendas; Estrellas y Raíces; Posadas Navideñas; Festival del Artesano: El Arte de Nuestras Raíces; Espíritus de Primavera; Semana Santa; Temporada de vendimias
COMMIT;
