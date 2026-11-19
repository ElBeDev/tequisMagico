-- APLICADA el 2026-11-19 en la base del VPS, con respaldo previo en /root/respaldos/places-20261119-bungalows.sql.
-- Bungalows Tequisquiapan: datos y fotos de su Facebook oficial (19 nov 2026). Revisión de todos los hoteles
-- (docs/datos/hoteles-revision-2026-11.md).
-- Web: bungalowstequisquiapan.com no resuelve (NXDOMAIN), aunque su Facebook la sigue enlazando.
-- Facebook facebook.com/BungalowsTequisquiapan ("Alquiler de casas de vacaciones · $", 2.9 mil, 96 % de 27 opiniones;
--   "Calle Alcatraz 5, 76775"; 414 231 5836, igual a la base; bungalowstequisquiapan@gmail.com). Activo: publicó el
--   18 nov 2026. Sus publicaciones: "Bungalows con un estilo rústico y espacio confortable", "sin horarios de check-in y
--   check-out, a 5 minutos de Tequisquiapan", "tardes de sol en el jardín", reuniones y festejos ("la promoción es por
--   30 personas"); carteles de 2019: "Contamos con: WiFi, Piscina, Capacidad de 5 a 10 personas" y bungalow para 5 a
--   $1,500 por noche -> budget, como el "$" de Facebook.
-- Varias publicaciones recientes están marcadas "Contenido de IA" y casi todas sus imágenes son collages con logo: no
--   se usan. Fotos sin logo: jardín con alberca redonda, alberca, alberca y asador (fbid 3848594878551950,
--   3848594711885300, 3848595121885259; 3 feb 2021), patio (960566944739791, 7 abr 2022), recámara (2564446376966813,
--   12 sep 2019, recortada para quitar el marco y el logo), patio con carpa para evento y salón (3848613705216734,
--   3848613505216754; 3 feb 2021).
BEGIN;
UPDATE places SET
  email = 'bungalowstequisquiapan@gmail.com',
  facebook_url = 'https://www.facebook.com/BungalowsTequisquiapan',
  price_range = 'budget',
  short_description = $v$Bungalows rústicos de piedra para 5 a 10 personas, con alberca, jardín y asador$v$,
  full_description = $v$Bungalows de estilo rústico, con muros de piedra, en la calle Alcatraz 5, en La Ermita, a unos cinco minutos del centro por la carretera 120. Hay bungalows para cinco y hasta diez personas, alrededor de un patio empedrado con estacionamiento, y un jardín con alberca redonda, sombrillas y asador. No manejan horario fijo de entrada y salida, y rentan el patio y un salón para reuniones y festejos. Tiene WiFi; reserva por teléfono o por mensaje en su Facebook.$v$,
  amenities = ARRAY[$v$Alberca$v$, $v$Estacionamiento$v$, $v$Bodas y eventos$v$, $v$WiFi$v$]::text[],
  tags = ARRAY[$v$Familiar$v$]::text[],
  image_urls = ARRAY[
    $v$https://panel.tequismagico.com/uploads/lugares/bungalows-tequisquiapan-jardin.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/bungalows-tequisquiapan-alberca.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/bungalows-tequisquiapan-recamara.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/bungalows-tequisquiapan-patio.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/bungalows-tequisquiapan-alberca-asador.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/bungalows-tequisquiapan-eventos.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/bungalows-tequisquiapan-salon.jpg$v$]::text[],
  thumbnail_url = $v$https://panel.tequismagico.com/uploads/lugares/bungalows-tequisquiapan-jardin.jpg$v$,
  content_verified = true,
  updated_at = NOW()
WHERE id = 'fe244dcb-eb77-5fe8-9c34-e94a72f45a02'; -- Bungalows Tequisquiapan
COMMIT;
