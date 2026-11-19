-- APLICADA el 2026-11-19 en la base del VPS, con respaldo previo en /root/respaldos/places-20261119-lote6.sql.
-- Posada del Virrey: datos y fotos de su Facebook oficial (19 nov 2026).
-- Web: posadadelvirrey.mx, que enlaza su Facebook, no responde. Facebook facebook.com/posadadelvirreytequis ("Posada
--   del Virrey", "Hotel · $", 2.4 mil, 92 % de 19 opiniones; "Somos un hotel situado en el corazón de Tequisquiapan";
--   "Guillermo Prieto Norte #9 Centro" y 414 273 0239, iguales a la base; reservas por WhatsApp 414 226 2625). Sus
--   publicaciones: "Desayuno Americano incluido. Desayunador, alberca. Estacionamiento privado en el centro. Estamos a
--   unos pasos del mercado…"; cartel "Desayuno americano ¡incluido en tu reservación!"; "Habitaciones con identidad…
--   cada una con nombre propio"; "No tenemos intermediarios… todas las reservas… directamente con el hotel". Activo:
--   publicó el 14 nov 2026 -> content_verified = true.
-- Fotos de su Facebook (2023-2026): alberca y jardín, vestíbulo con fuente, patio con arcos, fuente con bugambilias,
--   pasillo, sala, habitación.
-- Revisión de todos los hoteles (docs/datos/hoteles-revision-2026-11.md).
BEGIN;
UPDATE places SET
  whatsapp_number = '414-226-2625',
  facebook_url = 'https://www.facebook.com/posadadelvirreytequis',
  price_range = 'budget',
  short_description = $v$Posada colonial en el centro con patios de arcos, alberca y desayuno incluido$v$,
  full_description = $v$Posada de estilo colonial en Guillermo Prieto Norte 9, en el centro, a unos pasos del mercado de artesanías y de la plaza. Las habitaciones, cada una con nombre propio, rodean un vestíbulo con fuente y patios de arcos con bugambilias, y al fondo hay un jardín con alberca, camastros y sombrillas. Incluye desayuno americano en el desayunador y tiene estacionamiento privado. Reserva directo con el hotel por WhatsApp.$v$,
  amenities = ARRAY[$v$Alberca$v$, $v$Desayuno incluido$v$, $v$Estacionamiento$v$]::text[],
  tags = ARRAY[$v$Centro$v$]::text[],
  image_urls = ARRAY[
    $v$https://panel.tequismagico.com/uploads/lugares/posada-del-virrey-alberca.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/posada-del-virrey-vestibulo.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/posada-del-virrey-patio-alberca.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/posada-del-virrey-fuente.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/posada-del-virrey-pasillo.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/posada-del-virrey-patio.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/posada-del-virrey-sala.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/posada-del-virrey-habitacion.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/posada-del-virrey-alberca-2.jpg$v$]::text[],
  thumbnail_url = $v$https://panel.tequismagico.com/uploads/lugares/posada-del-virrey-alberca.jpg$v$,
  content_verified = true,
  updated_at = NOW()
WHERE id = '69d3c36a-2770-560e-b894-daf5e19999a2'; -- Posada del Virrey
COMMIT;
