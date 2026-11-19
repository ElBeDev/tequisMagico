-- APLICADA el 2026-11-18 en la base del VPS, con respaldo previo en /root/respaldos/places-20261118-jasave.sql.
-- Hotel Casa Jasave: datos y fotos de su Facebook oficial (18 nov 2026).
-- Cuenta: Facebook facebook.com/casajasave ("Casa Jasave Hotel", 963; "Ubicado en el corazón de Tequisquiapan. Contamos
--   con 11 habitaciones, 3 habitaciones con balcón, camas queen & king size"; "Complejo hotelero · $"; "5 Avenida Benito
--   Juárez Oriente" y 414 108 4034, iguales a la base; hotelcasajasave@hotmail.com). Su última publicación es del 13 feb
--   2016; la foto de portada se cambió el 8 abr 2022. Enlaza casajasavehotel.net, que ya no responde.
-- Fotos de su Facebook: recepción (foto de portada, fbid 479752063856521, 8 abr 2022), vestíbulo con escalera
--   (507955752680177, 22 dic 2014) y dos habitaciones (507947532680999 y 507948072680945, 2014).
-- Sin publicaciones recientes: se queda con content_verified = false. Pendiente: confirmar que siga operando (aparece en
--   el directorio de hospedaje de Turismo 2025).
BEGIN;
UPDATE places SET
  email = 'hotelcasajasave@hotmail.com',
  facebook_url = 'https://www.facebook.com/casajasave',
  short_description = $v$Hotel de 11 habitaciones en Juárez Oriente, a 130 m de la plaza$v$,
  full_description = $v$Hotel pequeño en Av. Juárez Oriente 5, en el centro, a unos 130 metros de la Plaza Miguel Hidalgo. Tiene 11 habitaciones con camas queen y king size, tres de ellas con balcón, y un vestíbulo con sala junto a la recepción. Figura en el directorio de hospedaje de Turismo municipal de 2025. No tiene web propia y su Facebook casi no se actualiza: confirma tarifas y disponibilidad por teléfono antes de reservar.$v$,
  image_urls = ARRAY[
    $v$https://panel.tequismagico.com/uploads/lugares/casa-jasave-recepcion.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/casa-jasave-habitacion.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/casa-jasave-vestibulo.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/casa-jasave-habitacion2.jpg$v$]::text[],
  thumbnail_url = $v$https://panel.tequismagico.com/uploads/lugares/casa-jasave-recepcion.jpg$v$,
  content_verified = false,
  updated_at = NOW()
WHERE id = '6e68052e-c976-56d0-83aa-268c86ffd514'; -- Hotel Casa Jasave
COMMIT;
