-- APLICADA el 2026-11-18 en la base del VPS, con respaldo previo en /root/respaldos/places-20261118-delicias.sql.
-- Hotel Las Delicias: datos y fotos de su web propia (18 nov 2026).
-- Web: hotellasdelicias.com.mx (WordPress, dominio de nov 2025, fotos subidas en mar-abr 2026). "5 de Mayo 1, Centro"
--   (igual a la base), "(+52) 414 273 0180" (la base tenía el 414 273 0017, del directorio de Turismo), WhatsApp y
--   reservas en direct-book.com/properties/hotellasdelicias. "Más de 70 años"; "uno de los pocos hoteles en Tequisquiapan
--   que conserva albercas alimentadas con agua termal natural"; jardines amplios; eventos y bodas "de hasta 500
--   personas"; suites Queen ($2,500 por noche, 2 huéspedes), Doble ($3,500, 4) y Triple ($4,000, 5), cada una con "1 hora
--   de alberca privada"; desayuno con costo extra; seguridad 24/7.
-- Instagram @hotellasdelicias (enlaza la web; "Albercas de agua termal. Jardines amplios y espacios para eventos. El
--   restaurante..."; publicación del 4 jul 2026). La web enlaza por error @hotelasdelicias, que no existe.
-- Fotos de su web (archivos originales en /wp-content/uploads/2026/): alberca y jardín frente a los edificios
--   (DSC07716-HDR), alberca (DSC0690), corredor de arcos (DSC07740-HDR), habitación (DSC07755-HDR), alberca privada
--   techada (WhatsApp-Image-2026-04-21), comedor (DSC0787) y jardín (DSC0494). No se usa la imagen
--   Gemini_Generated_Image (generada con IA) ni la foto de una boda con invitados.
BEGIN;
UPDATE places SET
  phone_number = '414-273-0180',
  website = 'https://hotellasdelicias.com.mx',
  instagram_url = 'https://www.instagram.com/hotellasdelicias/',
  short_description = $v$Hotel con albercas de agua termal y jardines, a un minuto del centro$v$,
  full_description = $v$Hotel con más de 70 años en la calle 5 de Mayo 1, a un minuto caminando de la Plaza Miguel Hidalgo. Nació como balneario de agua termal y es de los pocos hoteles del pueblo que conservan albercas alimentadas con agua termal natural, rodeadas de jardines amplios y edificios con corredores de arcos. Sus suites van de la Queen para dos personas ($2,500 por noche) a la Triple para cinco ($4,000), y cada estancia incluye una hora de alberca privada techada; el desayuno se paga aparte. Sus jardines reciben bodas y eventos de hasta 500 personas. Reservas en línea desde su web.$v$,
  amenities = ARRAY[$v$Alberca$v$, $v$Pozas privadas$v$, $v$Restaurante$v$, $v$Bodas y eventos$v$]::text[],
  image_urls = ARRAY[
    $v$https://panel.tequismagico.com/uploads/lugares/las-delicias-jardin-alberca.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/las-delicias-alberca.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/las-delicias-corredor.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/las-delicias-habitacion.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/las-delicias-alberca-privada.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/las-delicias-comedor.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/las-delicias-jardin.jpg$v$]::text[],
  thumbnail_url = $v$https://panel.tequismagico.com/uploads/lugares/las-delicias-jardin-alberca.jpg$v$,
  content_verified = true,
  updated_at = NOW()
WHERE id = '54175091-a7cc-575c-984f-d2051dcdb41d'; -- Hotel Las Delicias
COMMIT;
