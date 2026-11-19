-- APLICADA el 2026-11-19 en la base del VPS, con respaldo previo en /root/respaldos/places-20261119-lote5.sql.
-- Suites Paraíso: datos y fotos de su Facebook oficial (19 nov 2026).
-- Sin web propia (su .com-hotel.com es un portal no oficial). Facebook facebook.com/suitesparaisotequis ("Suites
--   Paraiso Tequisquiapan", 5.9 mil, 88 % de 25 opiniones; "Ubicado en el centro de Tequisquiapan junto al Parque la
--   Pila… hotel confortable, pintoresco y acogedor con 21 Suites, entre ellas habitaciones tipo villa con poza privada
--   en su interior"; 414 273 1035, igual a la base; Instagram suitesparaisotequis; WhatsApp 414 122 1802 en sus
--   carteles). Publicación de sep 2026: "2 albercas y jacuzzi, jardines…". Tiene restaurante (menú de desayunos
--   "Paraíso Restaurante"), bar y masajes. Activo -> content_verified = true.
-- Fotos de su Facebook (2019-2024): albercas y patio, fachada, pozas privadas, suites, bar y habitación.
-- Revisión de todos los hoteles (docs/datos/hoteles-revision-2026-11.md).
BEGIN;
UPDATE places SET
  whatsapp_number = '414-122-1802',
  instagram_url = 'https://www.instagram.com/suitesparaisotequis/',
  facebook_url = 'https://www.facebook.com/suitesparaisotequis',
  price_range = 'moderate',
  short_description = $v$21 suites junto al Parque La Pila, algunas con poza privada, con dos albercas y jacuzzi$v$,
  full_description = $v$Hotel de 21 suites en Privada de Camelinas 12, junto al Parque La Pila y a unos pasos del centro, en un edificio de ladrillo con balcones alrededor de un patio. Algunas son tipo villa con poza privada adentro. Tiene dos albercas y jacuzzi, jardines, restaurante con desayunos, un bar y servicio de masajes con cita. Reserva por WhatsApp.$v$,
  amenities = ARRAY[$v$Alberca$v$, $v$Jacuzzi$v$, $v$Pozas privadas$v$, $v$Restaurante$v$]::text[],
  tags = ARRAY[$v$Centro$v$]::text[],
  image_urls = ARRAY[
    $v$https://panel.tequismagico.com/uploads/lugares/suites-paraiso-alberca.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/suites-paraiso-patio.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/suites-paraiso-fachada.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/suites-paraiso-alberca-2.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/suites-paraiso-pozas.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/suites-paraiso-suite.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/suites-paraiso-poza.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/suites-paraiso-bar.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/suites-paraiso-patio-2.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/suites-paraiso-suite-2.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/suites-paraiso-patio-noche.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/suites-paraiso-bar-2.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/suites-paraiso-habitacion.jpg$v$]::text[],
  thumbnail_url = $v$https://panel.tequismagico.com/uploads/lugares/suites-paraiso-alberca.jpg$v$,
  content_verified = true,
  updated_at = NOW()
WHERE id = 'c90388df-515a-5e1a-afa6-48b6ec6ba05c'; -- Suites Paraíso
COMMIT;
