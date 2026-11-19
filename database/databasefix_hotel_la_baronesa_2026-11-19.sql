-- APLICADA el 2026-11-19 en la base del VPS, con respaldo previo en /root/respaldos/places-20261119-lote6.sql.
-- Hotel La Baronesa: cuenta oficial encontrada, sin fotos (19 nov 2026). Revisión de todos los hoteles
-- (docs/datos/hoteles-revision-2026-11.md).
-- Web hotellabaronesa.com no resuelve. Facebook facebook.com/profile.php?id=100063613642402 ("Hotel La Baronesa",
--   "Hotel · $$", 31 seguidores; "centenario sur #6", igual a la base; 55 3228 8584 y hotellabaronesa@gmail.com) sin
--   ninguna publicación ni foto. TripAdvisor tiene ficha con fotos de clientes, pero como el hotel sí tiene una cuenta
--   propia (aunque vacía) no se usan sin autorización: queda en "Para decidir". Se deja la foto genérica y
--   content_verified = false.
BEGIN;
UPDATE places SET
  email = 'hotellabaronesa@gmail.com',
  facebook_url = 'https://www.facebook.com/profile.php?id=100063613642402',
  updated_at = NOW()
WHERE id = '5c063219-a2d3-52b7-a33a-3d82ad0009b6'; -- Hotel La Baronesa
COMMIT;
