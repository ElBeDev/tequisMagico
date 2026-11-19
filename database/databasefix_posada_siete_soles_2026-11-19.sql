-- APLICADA el 2026-11-19 en la base del VPS, con respaldo previo en /root/respaldos/places-20261119-sietesoles.sql.
-- 7 Soles -> "Posada Siete Soles": datos y fotos de su perfil de Facebook (19 nov 2026). Revisión de todos los hoteles
-- (docs/datos/hoteles-revision-2026-11.md).
-- Web: posadasietesoles.com no resuelve (dominio vencido). Instagram: una captura de su perfil ("Posada Siete Soles ·
--   Posada · Hola, te ofrezco una experiencia inolvidable · Alberca…") pero la cuenta no aparece en el buscador.
-- Facebook: perfil personal facebook.com/posada.siete.soles.2025 ("Posada Siete Soles", 231 seguidores, "Vive en
--   Tequisquiapan"; "Posada 7 Soles es ese oasis que buscas para relajarte"; "un lugar con plusvalía lejos del bullicio").
--   Publicaciones de jul 2021 a feb 2025. OJO: el perfil no da teléfono ni dirección, así que la propiedad se confirma
--   solo por el nombre y el municipio (no hay otra "Siete Soles" en Tequisquiapan). Se deja el 55 6967 6757 de Turismo.
-- Sin actividad en 2026 y sin coincidencia de teléfono o dirección: content_verified = false.
-- Fotos de su Facebook: alberca con sombrillas (fbid 441492704885169, 15 mar 2024), jardín y alberca
--   (626008313100273, 5 ene 2025), alberca y habitaciones (626000969767674, 5 ene 2025), camastros (661474266220344,
--   27 feb 2025), kiosco (464496405918132, 25 abr 2024), pasillo de habitaciones (464496445918128, 25 abr 2024) y globos
--   sobre la posada (429606032740503, 21 feb 2024).
BEGIN;
UPDATE places SET
  name = $v$Posada Siete Soles$v$,
  facebook_url = 'https://www.facebook.com/posada.siete.soles.2025',
  short_description = $v$Posada con alberca, jardín y kiosco en La Tortuga, sobre la carretera a Ezequiel Montes$v$,
  full_description = $v$Posada en La Tortuga, sobre la carretera 120 de Tequisquiapan a Ezequiel Montes, a unos 4 km del centro y lejos del bullicio. Tiene una alberca rodeada de jardín con camastros, sombrillas y un kiosco, y las habitaciones dan a un pasillo con arcos; en sus fotos se ven los globos aerostáticos pasar sobre el lugar. Su perfil de Facebook no publica desde febrero de 2025: confirma tarifas y disponibilidad por teléfono antes de reservar.$v$,
  amenities = ARRAY[$v$Alberca$v$]::text[],
  image_urls = ARRAY[
    $v$https://panel.tequismagico.com/uploads/lugares/7-soles-alberca.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/7-soles-jardin.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/7-soles-alberca-habitaciones.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/7-soles-camastros.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/7-soles-kiosco.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/7-soles-pasillo.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/7-soles-globos.jpg$v$]::text[],
  thumbnail_url = $v$https://panel.tequismagico.com/uploads/lugares/7-soles-alberca.jpg$v$,
  content_verified = false,
  updated_at = NOW()
WHERE id = 'f9676129-286f-52bf-93a1-86bd1493d54e'; -- 7 Soles
COMMIT;
