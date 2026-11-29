-- APLICADA el 2026-11-20 en la base del VPS, con respaldo previo en /root/respaldos/places-20261120-la-pila.sql.
-- Reactiva el Parque La Pila (dado de baja el 19 nov por seguir con la foto genérica de los portales): era de las
-- fichas con más apariciones en Google (93 en 28 días, "parque la pila" en la posición 13) y sí hay fotos del propio
-- parque en Wikimedia Commons: FeriaQuesoVino27, 28 y 30, "Scene at the Feria del Queso y el Vino at La Pila Park in
-- Tequisquiapan" (AlejandroLinaresGarcia, 4 jun 2011, CC BY-SA 3.0). Son de 2011 y durante la feria, que es justo lo
-- que cuenta la descripción (sede tradicional de la Feria del Queso y el Vino). Acreditadas en web/lib/photos.ts.
-- La Presa Centenario y el Parador Artesanal Luis Donaldo Colosio siguen dados de baja: no hay ninguna foto suya con
-- licencia libre (Commons por nombre y por coordenadas, Openverse y Flickr CC, 20 nov 2026) y el Facebook del Parador
-- solo tiene carteles e imágenes de banco.
BEGIN;
UPDATE places SET
  is_active = true,
  image_urls = ARRAY[
    $v$https://upload.wikimedia.org/wikipedia/commons/a/a6/FeriaQuesoVino27.jpg$v$,
    $v$https://upload.wikimedia.org/wikipedia/commons/8/83/FeriaQuesoVino30.jpg$v$,
    $v$https://upload.wikimedia.org/wikipedia/commons/5/59/FeriaQuesoVino28.jpg$v$]::text[],
  thumbnail_url = $v$https://upload.wikimedia.org/wikipedia/commons/a/a6/FeriaQuesoVino27.jpg$v$,
  updated_at = NOW()
WHERE id = '2937462c-70fa-4aff-bf91-031146e071d0'; -- Parque La Pila
COMMIT;
