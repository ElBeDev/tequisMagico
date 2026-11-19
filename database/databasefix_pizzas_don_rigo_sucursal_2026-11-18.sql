-- APLICADA el 2026-11-18 en la base del VPS, con respaldo previo en /root/respaldos/places-20261118-donrigo.sql.
-- Pizzas Don Rigo Sucursal: alta nueva con datos y fotos de sus cuentas oficiales (18 nov 2026). Es otro local, no el de
-- la base (Pizzas Don Rigo, Av. Juárez Poniente 102, 414 273 3464, que no se toca salvo la etiqueta).
-- Cuentas: Facebook facebook.com/pizzasdonrigosucursal ("Pizzas Don Rigo Sucursal", 2.9 mil, "Pizzería · $$";
--   "Campesinos de América L3 M39"; 414 280 5379, también WhatsApp para pedidos; servicios: entrega a domicilio, comida
--   para llevar, consumo en el lugar; publicación del 2 nov 2026) e Instagram @pizzasdonrigo.sucursaltx (sin publicar
--   desde jul 2018; "Avenida Venustiano Carranza # 4", "Horario: 8:00-21:30"; enlaza el Facebook).
-- Cambio de domicilio: comunicado del 25 feb 2023, "Amigos nos cambiamos de ubicación, ahora estaremos en la calle
--   Campesinos de América L3 M39", con los teléfonos 414 280 5379 y 414 273 3597. Pin: la esquina de Av. Venustiano
--   Carranza y Calle Campesinos de América (OpenStreetMap), en la colonia Adolfo López Mateos; el lote exacto no se sabe.
-- Horario de Facebook "actualizado hace aproximadamente 6 años" y distinto cada día: no se usa.
-- Fotos de su Facebook (las de 2019 son del local anterior y no se usan): pizza en el horno y pizza de camarón (fbid
--   788912989378813 y 788913012712144, 1 abr 2023) y rebanada servida (foto de portada, 1650320599904710, 9 abr 2026).
-- La etiqueta "Pizzas" no existe en el vocabulario: se corrige a "Pizza" en los tres lugares que la tenían.
BEGIN;
INSERT INTO places (id, name, category, subcategory, latitude, longitude, address, short_description, full_description, price_range, image_urls, thumbnail_url, phone_number, email, website, whatsapp_number, schedule_json, amenities, tags, content_verified, instagram_url, facebook_url)
VALUES ('32b6afbe-42e5-54b7-bd29-306d23922e0d', $v$Pizzas Don Rigo Sucursal$v$, 'gastronomia', $v$Pizzería$v$, 20.5211, -99.9105,
  $v$Calle Campesinos de América, lote 3, manzana 39, Adolfo López Mateos (esquina con Av. Venustiano Carranza)$v$,
  $v$La sucursal de la pizzería del pueblo, con servicio a domicilio$v$,
  $v$La sucursal de Pizzas Don Rigo, la pizzería tradicional de Tequisquiapan, en la calle Campesinos de América, en la colonia Adolfo López Mateos, donde se cambió en 2023. Prepara pizzas con queso natural, entre ellas una de camarón, y también hamburguesas. Se puede comer ahí, pedir para llevar o a domicilio por WhatsApp.$v$,
  NULL,
  ARRAY[
    $v$https://panel.tequismagico.com/uploads/lugares/pizzas-don-rigo-sucursal-horno.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/pizzas-don-rigo-sucursal-camaron.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/pizzas-don-rigo-sucursal-rebanada.jpg$v$]::text[],
  $v$https://panel.tequismagico.com/uploads/lugares/pizzas-don-rigo-sucursal-horno.jpg$v$,
  '414-280-5379', NULL, NULL, '414-280-5379', NULL,
  ARRAY[$v$Para llevar$v$, $v$Delivery$v$]::text[],
  ARRAY[$v$Pizza$v$, $v$Hamburguesas$v$]::text[],
  true,
  'https://www.instagram.com/pizzasdonrigo.sucursaltx/',
  'https://www.facebook.com/pizzasdonrigosucursal');
UPDATE places SET tags = array_replace(tags, 'Pizzas', 'Pizza'), updated_at = NOW()
WHERE 'Pizzas' = ANY(tags);
COMMIT;
