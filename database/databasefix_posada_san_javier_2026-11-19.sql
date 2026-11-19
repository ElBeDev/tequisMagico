-- APLICADA el 2026-11-19 en la base del VPS, con respaldo previo en /root/respaldos/places-20261119-lote6.sql.
-- Posada San Javier: datos y fotos de su Facebook oficial (19 nov 2026).
-- Web: tequisquiapanposadasanjavier.com venció. Facebook facebook.com/profile.php?id=100063930098124 ("Tequisquiapan
--   Posada San Javier", "Complejo hotelero · $$$", 5 mil; "MORELOS 63 COLONIA CENTRO", igual a la base;
--   tequisquiapanposadasanjavier@gmail.com; WhatsApp). Carteles: "15 habitaciones", "Alberca, Jardín, Estacionamiento",
--   teléfonos 442 230 3413 y 442 239 7597; cenas buffet del 15 de septiembre y fiestas de graduación. El 55 3184 5583 de
--   la base no es suyo (da páginas de rentas de la CDMX): se cambia por el 442 239 7597 de sus carteles.
-- Última publicación: 15 ago 2025 -> content_verified = false.
-- Fotos de su Facebook (28 jul 2023): albercas, fachada, edificio, patio, tres habitaciones y sala.
-- Revisión de todos los hoteles (docs/datos/hoteles-revision-2026-11.md).
BEGIN;
UPDATE places SET
  phone_number = '442-239-7597',
  email = 'tequisquiapanposadasanjavier@gmail.com',
  facebook_url = 'https://www.facebook.com/profile.php?id=100063930098124',
  short_description = $v$Posada de 15 habitaciones en el centro con alberca, jardín y estacionamiento$v$,
  full_description = $v$Posada de quince habitaciones en Morelos 63, en el centro, a unos 400 metros de la plaza. Tiene un edificio blanco de dos pisos alrededor de un patio con estacionamiento, y atrás un jardín con alberca y chapoteadero frente a un salón de fachada con arco de cristal, donde organiza cenas y fiestas. Su Facebook no publica desde agosto de 2025: confirma tarifas por teléfono o WhatsApp.$v$,
  amenities = ARRAY[$v$Alberca$v$, $v$Estacionamiento$v$, $v$Bodas y eventos$v$]::text[],
  tags = ARRAY[$v$Centro$v$]::text[],
  image_urls = ARRAY[
    $v$https://panel.tequismagico.com/uploads/lugares/posada-san-javier-alberca.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/posada-san-javier-alberca-2.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/posada-san-javier-fachada.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/posada-san-javier-edificio.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/posada-san-javier-patio.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/posada-san-javier-habitacion.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/posada-san-javier-habitacion-2.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/posada-san-javier-habitacion-3.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/posada-san-javier-sala.jpg$v$]::text[],
  thumbnail_url = $v$https://panel.tequismagico.com/uploads/lugares/posada-san-javier-alberca.jpg$v$,
  content_verified = false,
  updated_at = NOW()
WHERE id = 'a4ab2745-6bca-5f97-8a7d-65a12beba213'; -- Posada San Javier
COMMIT;
