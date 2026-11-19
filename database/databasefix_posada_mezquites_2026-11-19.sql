-- APLICADA el 2026-11-19 en la base del VPS, con respaldo previo en /root/respaldos/places-20261119-lote5.sql.
-- Posada Mezquites -> "Hotel Los Mezquites": datos y fotos de su Facebook oficial (19 nov 2026).
-- Sin web. Facebook facebook.com/profile.php?id=100063723005708 ("HOTEL los mezquites - tequisquiapan", "Complejo
--   hotelero · $", 2.8 mil; "HOTEL TIPO COLONIAL, AMBIENTE FAMILIAR, UBICADO A UNA CUADRA DE LA PLAZA PRINCIPAL";
--   "centenario #12, col centro", igual a la base; el 414 273 0365 de la base lleva a esta página; WhatsApp). Última
--   publicación: 11 sep 2023 -> content_verified = false.
-- Fotos de su Facebook (2013-2018): albercas, jardín, edificio y cuatro habitaciones. Una foto de una alberca con
--   estatua (fbid 969000589859037) se parece a la de la Posada San Francisco: no se usa.
-- Revisión de todos los hoteles (docs/datos/hoteles-revision-2026-11.md).
BEGIN;
UPDATE places SET
  name = $v$Hotel Los Mezquites$v$,
  facebook_url = 'https://www.facebook.com/profile.php?id=100063723005708',
  price_range = 'budget',
  short_description = $v$Hotel colonial y familiar a una cuadra de la plaza, con alberca y jardín$v$,
  full_description = $v$Hotel de estilo colonial y ambiente familiar en Av. Centenario 12, a una cuadra de la Plaza Miguel Hidalgo. Las habitaciones, con muros de colores y nichos, dan a un jardín con alberca, camastros y sombrillas. Su Facebook no publica desde 2023: confirma tarifas y disponibilidad por teléfono o WhatsApp.$v$,
  amenities = ARRAY[$v$Alberca$v$]::text[],
  tags = ARRAY[$v$Centro$v$, $v$Familiar$v$]::text[],
  image_urls = ARRAY[
    $v$https://panel.tequismagico.com/uploads/lugares/posada-mezquites-alberca.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/posada-mezquites-alberca-2.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/posada-mezquites-jardin.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/posada-mezquites-edificio.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/posada-mezquites-alberca-noche.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/posada-mezquites-habitacion.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/posada-mezquites-habitacion-2.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/posada-mezquites-habitacion-3.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/posada-mezquites-habitacion-4.jpg$v$]::text[],
  thumbnail_url = $v$https://panel.tequismagico.com/uploads/lugares/posada-mezquites-alberca.jpg$v$,
  content_verified = false,
  updated_at = NOW()
WHERE id = '5ddf88f6-24db-5d70-9020-8a2d4babef19'; -- Hotel Los Mezquites
COMMIT;
