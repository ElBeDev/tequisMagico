-- APLICADA el 2026-11-19 en la base del VPS, con respaldo previo en /root/respaldos/places-20261119-mercados.sql.
-- Mercados públicos (revisión de compras, docs/datos/compras-revision-2026-11.md). No son negocios: no tienen web y
-- usan fotos de Wikimedia Commons del propio mercado (acreditadas en web/lib/photos.ts, que alimenta /creditos) y, si
-- tienen página de Facebook, las suyas.
-- Mercado Tequesquicalli: el letrero "Mercado de Artesanías Tequesquicalli" sale en Tequis009, Mercado_de_Artesanías_
--   Tequisquiapan y Mercado_Tequesquicalli_Tequisquiapan; Tequis011 está en la misma categoría de Commons ("Mercado de
--   Artesanias, Tequisquiapan") con coordenadas del Tequesquicalli. Sin Facebook propio.
-- Mercado Artesanal Telésforo Trejo: página facebook.com/profile.php?id=100075975489031 ("Mercado Artesanal Telesforo
--   Trejo Uribe", 7 seguidores, 2021) con su fachada con el nombre y su interior de dos pisos (fbid 184503787425470 y
--   184503777425471, 17 oct 2022). El interior coincide con la foto de Commons de panoramio (2 pisos, coordenadas junto
--   al mercado), que se usa en tamaño grande.
-- Mercado Guadalupano Municipal: InsideMarketTequis y MunicipalMarketTequis ("Inside the municipal market of
--   Tequisquiapan", Thelmadatter, 2011, antes de la remodelación de 2026). Sin Facebook propio.
-- Parador Artesanal Luis Donaldo Colosio: página facebook.com/Parador.Artesanal.Y.Gastronomico.Tequisquiapan ("Mercado
--   artesanal y gastronómico… toda clase de artesanía regional y de otros estados", publicó el 5 may 2026; hay otra
--   página de 2022, PALuisDonaldoColosioTx). Sus fotos son carteles e imágenes de manos tejiendo que parecen de banco:
--   se queda con la foto genérica de artesanías. No hay fotos suyas en Commons.
BEGIN;
UPDATE places SET
  image_urls = ARRAY[
    $v$https://upload.wikimedia.org/wikipedia/commons/c/c1/Tequis009.jpg$v$,
    $v$https://upload.wikimedia.org/wikipedia/commons/3/3a/Mercado_Tequesquicalli_Tequisquiapan.jpg$v$,
    $v$https://upload.wikimedia.org/wikipedia/commons/b/be/Mercado_de_Artesan%C3%ADas_Tequisquiapan.jpg$v$,
    $v$https://upload.wikimedia.org/wikipedia/commons/b/b3/Tequis011.jpg$v$]::text[],
  thumbnail_url = $v$https://upload.wikimedia.org/wikipedia/commons/c/c1/Tequis009.jpg$v$,
  updated_at = NOW()
WHERE id = '00741d5f-5250-54de-b19c-d99f65468f6a'; -- Mercado Tequesquicalli
UPDATE places SET
  facebook_url = 'https://www.facebook.com/profile.php?id=100075975489031',
  image_urls = ARRAY[
    $v$https://upload.wikimedia.org/wikipedia/commons/2/2f/Mercado_de_artesan%C3%ADas_de_Tequisquapan._-_panoramio.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/mercado-telesforo-trejo-fachada.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/mercado-telesforo-trejo-interior.jpg$v$]::text[],
  thumbnail_url = $v$https://upload.wikimedia.org/wikipedia/commons/2/2f/Mercado_de_artesan%C3%ADas_de_Tequisquapan._-_panoramio.jpg$v$,
  updated_at = NOW()
WHERE id = '03169b97-2087-5a89-a88c-0072c7763de5'; -- Mercado Artesanal Telésforo Trejo
UPDATE places SET
  image_urls = ARRAY[
    $v$https://upload.wikimedia.org/wikipedia/commons/d/d4/InsideMarketTequis.jpg$v$,
    $v$https://upload.wikimedia.org/wikipedia/commons/6/6c/MunicipalMarketTequis.jpg$v$]::text[],
  thumbnail_url = $v$https://upload.wikimedia.org/wikipedia/commons/d/d4/InsideMarketTequis.jpg$v$,
  updated_at = NOW()
WHERE id = '20fafbc6-b72f-5792-9ac2-4daff496c70c'; -- Mercado Guadalupano Municipal
UPDATE places SET
  facebook_url = 'https://www.facebook.com/Parador.Artesanal.Y.Gastronomico.Tequisquiapan',
  updated_at = NOW()
WHERE id = '8cf3c98a-c27c-53f8-84f2-b0873b69ab34'; -- Parador Artesanal Luis Donaldo Colosio
COMMIT;
