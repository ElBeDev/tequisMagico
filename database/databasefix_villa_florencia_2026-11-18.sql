-- APLICADA el 2026-11-18 en la base del VPS, con respaldo previo en /root/respaldos/places-20261118-florencia.sql.
-- Hotel Villa Florencia: datos y fotos de su Facebook oficial (18 nov 2026).
-- La web dada por el dueño del sitio, hotelvillaflorenciatequisquiapan.com, NO se pudo confirmar como del hotel y no se
--   usa: el dominio se registró el 18 sep 2026 con datos ocultos (Dynadot), reserva por reserve.hotelratedirect.com,
--   sus textos repiten los de las agencias (traslado al aeropuerto con costo, "no se admiten mascotas ni animales de
--   servicio") y sus reseñas son genéricas; el Facebook del hotel no la enlaza (enlaza villaflorencia.com.mx, que ya no
--   responde). Coincide en Nautha 6 y el 414 273 3029, pero eso lo copia cualquier sitio de reservas.
-- Cuenta: Facebook facebook.com/villaflorenciahotelspa ("Hotel Villa Florencia", 4.6 mil, 86 % de 722 opiniones;
--   "Vacaciones con Clase"; "Nautha 6", igual a la base). Última publicación: 26 jun 2018 (desayuno en su restaurante
--   "Le Marché"); foto de perfil del 29 ago 2022. Casi toda su galería son bodas y eventos en el jardín.
-- Fotos de su Facebook: la alberca frente a la arquería y los jardines (fbid 1875120596071372, 30 jul 2017, recortada
--   para quitar el montaje de una boda), los guacamayos del jardín con el hotel al fondo (1891022524481179, 21 ago 2017,
--   recortada para quitar la firma del fotógrafo) y la fachada de arcos iluminada de noche (198246469438279, 29 ago 2022).
-- Sin publicaciones desde 2018: se queda con content_verified = false.
BEGIN;
UPDATE places SET
  facebook_url = 'https://www.facebook.com/villaflorenciahotelspa',
  short_description = $v$Hotel con arquería, alberca y jardines para bodas, a 500 m de la plaza$v$,
  full_description = $v$Hotel en la calle Nautha 6, en el centro, a unos 500 metros de la Plaza Miguel Hidalgo. Su edificio de arcos da a una alberca rodeada de palmeras y jardines, donde se celebran bodas y eventos, y tiene restaurante propio, Le Marché. Figura en el directorio de hospedaje de Turismo municipal de 2025. No tiene web propia y su Facebook casi no se actualiza: confirma tarifas y servicios por teléfono antes de reservar.$v$,
  amenities = ARRAY[$v$Alberca$v$, $v$Restaurante$v$, $v$Bodas y eventos$v$]::text[],
  image_urls = ARRAY[
    $v$https://panel.tequismagico.com/uploads/lugares/villa-florencia-alberca.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/villa-florencia-arcos.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/villa-florencia-jardin.jpg$v$]::text[],
  thumbnail_url = $v$https://panel.tequismagico.com/uploads/lugares/villa-florencia-alberca.jpg$v$,
  content_verified = false,
  updated_at = NOW()
WHERE id = '70c6ecf0-77ee-52ee-af28-8be3d00b2fea'; -- Hotel Villa Florencia
COMMIT;
