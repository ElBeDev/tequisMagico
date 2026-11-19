-- APLICADA el 2026-11-19 en la base del VPS, con respaldo previo en /root/respaldos/places-20261119-lote3.sql.
-- Hotel del Pedregal -> "Hotel El Pedregal": datos y fotos de su Facebook oficial (19 nov 2026).
-- Sin web (su negocio.site lo cerró Google). Facebook facebook.com/hotelelpedregaltequisquiapan ("Hotel El Pedregal
--   Tequisquiapan", "Alojamiento/hotel · $$", 698; "Potrero Hacienda Grande de la Asunción esq. Potrero del Saladito,
--   col. El Pedregal" y 427 130 4343, iguales a la base; hotelpedregaltx@gmail.com; WhatsApp). Carteles de 2024:
--   "habitaciones cómodas, seguras… para pareja o familia" (1 cama king size o 2 matrimoniales), cochera, WiFi, TV
--   satelital; teléfonos (41) 4121 5467 y (427) 130 4343. Última publicación: 24 dic 2025. Sin actividad en 2026:
--   content_verified = false.
-- Fotos de su Facebook: jardín (fbid 848471048878816, 16 may 2019), pasillos (153673548358573, 119617535097508; 2016) y
--   tres habitaciones (1056553044737281, 1056552921403960, 27 ene 2020; 119616961764232, 2016).
-- Revisión de todos los hoteles (docs/datos/hoteles-revision-2026-11.md).
BEGIN;
UPDATE places SET
  name = $v$Hotel El Pedregal$v$,
  email = 'hotelpedregaltx@gmail.com',
  whatsapp_number = '427-130-4343',
  facebook_url = 'https://www.facebook.com/hotelelpedregaltequisquiapan',
  price_range = 'moderate',
  short_description = $v$Hotel tranquilo en El Pedregal, con habitaciones para pareja o familia y jardín$v$,
  full_description = $v$Hotel en la esquina de Hacienda Grande de la Asunción y Potrero del Saladito, en la colonia El Pedregal. Tiene habitaciones para pareja, con cama king size, o para familia, con dos camas matrimoniales, alrededor de pasillos con plantas, además de un jardín con mesas y sombrillas. Cuenta con cochera, WiFi y TV satelital. Su Facebook no publica desde diciembre de 2025: confirma tarifas por teléfono o WhatsApp.$v$,
  amenities = ARRAY[$v$Estacionamiento$v$, $v$WiFi$v$]::text[],
  image_urls = ARRAY[
    $v$https://panel.tequismagico.com/uploads/lugares/hotel-el-pedregal-jardin.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/hotel-el-pedregal-pasillo.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/hotel-el-pedregal-pasillo-2.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/hotel-el-pedregal-habitacion.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/hotel-el-pedregal-habitacion-2.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/hotel-el-pedregal-habitacion-3.jpg$v$]::text[],
  thumbnail_url = $v$https://panel.tequismagico.com/uploads/lugares/hotel-el-pedregal-jardin.jpg$v$,
  content_verified = false,
  updated_at = NOW()
WHERE id = '1f6a9890-b7d6-51c2-a948-a44262d6b891'; -- Hotel El Pedregal
COMMIT;
