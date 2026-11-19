-- APLICADA el 2026-11-19 en la base del VPS, con respaldo previo en /root/respaldos/places-20261119-lote6.sql.
-- Chalets Media Luna: datos y fotos de su Facebook oficial (19 nov 2026).
-- Web: chaletsmedialuna.com, que su Facebook sigue enlazando, no responde. Facebook facebook.com/chaletsmedialuna
--   ("Chalets Media Luna", "Complejo hotelero · $$", 2.2 mil; "Un espacio familiar para hospedarse y disfrutar de la
--   tranquilidad. A solo 5 min…"; "Abasolo esq. con Arteaga. Barrio de la Magdalena" y 414 119 0468, iguales a la base;
--   hola@chaletsmedialuna.com). Cartel de servicios: 8 chalets, alberca, WiFi, cocina equipada y comedor, TV, terraza y
--   áreas verdes, vigilancia. Última publicación: 11 jul 2024 -> content_verified = false.
-- Fotos de su Facebook (2022-2023): alberca, chalets, terraza, alberca de noche, recámaras, loft y entrada. No se usan
--   las de banco de imágenes (niños en alberca, copas de vino, globos, cuatrimotos).
-- Revisión de todos los hoteles (docs/datos/hoteles-revision-2026-11.md).
BEGIN;
UPDATE places SET
  facebook_url = 'https://www.facebook.com/chaletsmedialuna',
  price_range = 'moderate',
  short_description = $v$Ocho chalets con cocina y terraza alrededor de una alberca, en La Magdalena$v$,
  full_description = $v$Ocho chalets blancos de techo de teja en Abasolo esquina con Arteaga, en el barrio de La Magdalena, a unos cinco minutos del centro. Cada chalet tiene cocina equipada con comedor, TV y una terraza con sillones frente al jardín y a una alberca de formas irregulares; algunos son de dos niveles. Hay WiFi y vigilancia. Su Facebook no publica desde 2024 y su web no responde: confirma tarifas por teléfono o WhatsApp.$v$,
  amenities = ARRAY[$v$Alberca$v$, $v$WiFi$v$]::text[],
  tags = ARRAY[$v$Familiar$v$]::text[],
  image_urls = ARRAY[
    $v$https://panel.tequismagico.com/uploads/lugares/chalets-media-luna-alberca.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/chalets-media-luna-chalets.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/chalets-media-luna-terraza.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/chalets-media-luna-noche.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/chalets-media-luna-recamara.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/chalets-media-luna-loft.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/chalets-media-luna-recamara-2.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/chalets-media-luna-entrada.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/chalets-media-luna-alberca-2.jpg$v$]::text[],
  thumbnail_url = $v$https://panel.tequismagico.com/uploads/lugares/chalets-media-luna-alberca.jpg$v$,
  content_verified = false,
  updated_at = NOW()
WHERE id = '561f2a98-aadc-5154-a3f8-f884246be40a'; -- Chalets Media Luna
COMMIT;
