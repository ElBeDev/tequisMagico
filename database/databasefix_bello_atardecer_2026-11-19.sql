-- APLICADA el 2026-11-19 en la base del VPS, con respaldo previo en /root/respaldos/places-20261119-bello.sql.
-- Hotel Boutique Bello Atardecer: datos y fotos de su web propia (19 nov 2026). Revisión de todos los hoteles
-- (docs/datos/hoteles-revision-2026-11.md).
-- Web propia: hotelbelloatardecer.com (WordPress, © 2026; la de Wix belloatardecerhotel.com sigue sin dominio
--   conectado). "Calle Guillermo Prieto 4, Col. Centro" y WhatsApp 41 41 12 33 49, iguales a la base. "Casa familiar
--   restaurada en estilo colonial moderno… cuatro modernas suites de hotel", "a unos cuantos pasos del andador Juárez";
--   habitaciones con A/A y calefacción, WiFi, Smart TV, estacionamiento, servicio de tours y traslados; reserva en
--   línea con 50 % de anticipo. Paquetes [FRÁGIL]: enoturismo 2 noches $3,490-4,300 p/p, romántico $5,990 p/p, globo
--   $5,790 p/p; "noche extra de hospedaje con desayuno $1,300 por persona" -> expensive (Facebook: "$$$"). Los tours
--   los opera Viajes y Enoturismo, del mismo teléfono.
-- Facebook facebook.com/hotel.belloatardecer ("Bello atardecer hotel", 1.1 mil, "Alojamiento/hotel · $$$"), activo:
--   publicó el 14 nov 2026 -> content_verified = true.
-- Se pone el tag Romántico: la web se anuncia para "escapada romántica" en pareja.
-- Fotos de su web (subidas en mar 2026): estancia, patio, sala con arco al patio y seis suites. No se usan las de
--   tours, comida, vinos, banco de imágenes (pexels, "close-up") ni las del pueblo.
BEGIN;
UPDATE places SET
  website = 'https://hotelbelloatardecer.com',
  facebook_url = 'https://www.facebook.com/hotel.belloatardecer',
  whatsapp_number = '414-112-3349',
  price_range = 'expensive',
  short_description = $v$Cuatro suites en una casona restaurada a pasos del andador Juárez, con tours de queso y vino$v$,
  full_description = $v$Hotel boutique de cuatro suites en una casa familiar restaurada en estilo colonial moderno, en Guillermo Prieto 4, a unos pasos del andador Juárez y de la Plaza Miguel Hidalgo. Las suites tienen techos de vigas, aire acondicionado y calefacción, WiFi y Smart TV, y la casa tiene una estancia y un patio con plantas. Hay estacionamiento, y el hotel organiza tours por la Ruta arte, queso y vino, traslados y paquetes románticos o con vuelo en globo. Se reserva en línea con anticipo.$v$,
  amenities = ARRAY[$v$Estacionamiento$v$, $v$WiFi$v$]::text[],
  tags = ARRAY[$v$Centro$v$, $v$Romántico$v$]::text[],
  image_urls = ARRAY[
    $v$https://panel.tequismagico.com/uploads/lugares/bello-atardecer-estancia.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/bello-atardecer-suite.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/bello-atardecer-patio.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/bello-atardecer-suite-romantica.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/bello-atardecer-sala-patio.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/bello-atardecer-suite-2.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/bello-atardecer-suite-sala.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/bello-atardecer-suite-3.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/bello-atardecer-suite-4.jpg$v$]::text[],
  thumbnail_url = $v$https://panel.tequismagico.com/uploads/lugares/bello-atardecer-estancia.jpg$v$,
  content_verified = true,
  updated_at = NOW()
WHERE id = 'cb296b5a-def1-5475-b6c8-f795d656cea6'; -- Hotel Boutique Bello Atardecer
COMMIT;
