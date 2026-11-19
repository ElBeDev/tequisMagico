-- APLICADA el 2026-11-18 en la base del VPS, con respaldo previo en /root/respaldos/places-20261118-charamusca.sql.
-- La Charamusca (sucursal Tequisquiapan Centro): datos de su web y de las cuentas de la cadena (18 nov 2026).
-- Web: lacharamusca.com.mx (el mismo contenido que lacharamusca.mx; una imagen con mapa de sucursales de 2014): "LA
--   CHARAMUSCA TEQUISQUIAPAN (414) 273.05.04/273.07.81", igual a la base. No trae fotos útiles.
-- Cuentas de toda la cadena: Instagram @charamuscaoficial ("Cafetería. Servicio de desayunos y comidas. El mejor pan
--   artesanal", "Tequisquiapan / Querétaro") y Facebook facebook.com/lacharamuscaqueretaro (15 mil; su ficha es la de
--   Av. Universidad 598, Querétaro). Las publicaciones del 27 y 31 ago 2026 dan "TEQUISQUIAPAN Suc. Centro: 414 273 0504
--   / Suc. Pedregal: 414 273 6390". Otras: "a partir de las 8:00 am" (jul 2025), desayunos desde $99-109 y comida
--   desde $129-149, chiles en nogada de temporada ($300 o menú de $420), pedidos de pan y pasteles con tres días de
--   anticipación, reservaciones y pedidos por mensaje -> budget. La sucursal de Pedregal no está en la base.
-- Fotos: ninguna publicación muestra el local de Tequisquiapan Centro; varias imágenes recientes de la cadena tienen
--   aspecto de IA (y Facebook marca algunas como "Contenido de IA"). Se usan dos fotos de platillos de la cadena sin
--   etiqueta de IA: hot cakes (p/DG6Ql6ARQQm, 7 mar 2025, publicación que anuncia las sucursales de Tequisquiapan Centro
--   y Pedregal; recortada para quitar su logo) y enchiladas con jugo (p/DOgkpOwEWsg, 12 sep 2025).
-- Horario: solo "a partir de las 8:00 am"; se deja vacío.
BEGIN;
UPDATE places SET
  subcategory = 'Cafetería',
  website = 'https://www.lacharamusca.com.mx',
  instagram_url = 'https://www.instagram.com/charamuscaoficial/',
  facebook_url = 'https://www.facebook.com/lacharamuscaqueretaro',
  short_description = $v$Cafetería con pan artesanal, desayunos y comida casera, a media cuadra de la plaza$v$,
  full_description = $v$La sucursal del centro de Tequisquiapan de La Charamusca, cafetería y panadería de Querétaro con varias sucursales, en Ezequiel Montes, a media cuadra de la plaza principal (hay otra en el Pedregal). Abre desde las 8 de la mañana con desayunos como hot cakes y enchiladas, comida casera, café, pan artesanal y pasteles; en temporada sirve chiles en nogada. Toma reservaciones y pedidos de pan y pasteles.$v$,
  price_range = 'budget',
  amenities = ARRAY[$v$Desayunos$v$, $v$Reservaciones$v$, $v$Para llevar$v$]::text[],
  tags = ARRAY[$v$Café$v$, $v$Postres$v$, $v$Centro$v$]::text[],
  image_urls = ARRAY[
    $v$https://panel.tequismagico.com/uploads/lugares/la-charamusca-enchiladas.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/la-charamusca-hotcakes.jpg$v$]::text[],
  thumbnail_url = $v$https://panel.tequismagico.com/uploads/lugares/la-charamusca-enchiladas.jpg$v$,
  content_verified = true,
  updated_at = NOW()
WHERE id = '448fb2aa-7d9a-505d-88c6-6b05bf31d9ac'; -- La Charamusca
COMMIT;
