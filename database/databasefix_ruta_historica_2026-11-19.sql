-- APLICADA el 2026-11-19 en la base del VPS, con respaldo previo en /root/respaldos/places-20261119-rutas.sql.
-- Ruta Histórica (/rutas/historica) tenía solo dos paradas, la plaza y la parroquia, con una foto cada una.
-- Altas (lugares públicos, no negocios: usan fotos de Wikimedia Commons del propio lugar, acreditadas en
-- web/lib/photos.ts). Datos de docs/datos/investigacion-actividades-patrimonio-2026-11.md:
-- Templo de Santa María Magdalena: Gral. José María Arteaga 15, Barrio de la Magdalena (tequis.travel, Iglesias; la
--   misma dirección en Google Maps, de donde sale el pin: 20.5242616, -99.8810108). tequis.travel: misa de fundación
--   en 1551, restauración terminada en 2022, fiesta el 24 de junio. Fotos de Commons de 2019 (antes de la restauración).
-- Monumento al Centro Geográfico de México: Niños Héroes 17, Centro, abierto 24 h (tequis.travel, Históricos); el
--   decreto de Carranza de 1916 lo confirma la Wikipedia. Pin de OpenStreetMap ("Monumento al Centro Geográfico del
--   País"), que coincide con Google Maps. Fotos de Commons de Isaacvp (oct 2022) y Abril7j99 (2019).
-- Templo de Santa María de la Asunción: la descripción de la carga inicial ("siglo XVIII", "retablos dorados y pinturas
--   coloniales") no tenía fuente; se reescribe con tequis.travel (neoclásico, de cantera, varias etapas, reloj de 1897,
--   fiesta del 15 de agosto) y la Wikipedia (la segunda etapa terminó en 1874). Más fotos de Commons.
-- Plaza Miguel Hidalgo: más fotos de Commons de la plaza, el quiosco y los portales.
BEGIN;
INSERT INTO places (id, name, category, subcategory, latitude, longitude, address, short_description, full_description, price_range, image_urls, thumbnail_url, tags, amenities, content_verified)
VALUES ('b36b8597-e86a-50d4-a653-738b5a9a5ba8', $v$Templo de Santa María Magdalena$v$, 'turistico', $v$Templo$v$, 20.5242616, -99.8810108,
  $v$Gral. José María Arteaga 15, Barrio de la Magdalena, 76750 Tequisquiapan, Qro.$v$,
  $v$El templo del barrio donde se fundó el pueblo$v$,
  $v$Templo del Barrio de la Magdalena, en la calle General José María Arteaga. Según Turismo municipal, aquí se celebró la misa de fundación de Tequisquiapan en 1551; su restauración terminó en 2022. Su fiesta es el 24 de junio, en el aniversario del pueblo. Es un templo en uso y la entrada es libre.$v$,
  'free', ARRAY[
    $v$https://upload.wikimedia.org/wikipedia/commons/e/e0/Frente_de_la_iglesia_Mar%C3%ADa_Magdalena_Tequisquiapan_Quer%C3%A9taro.jpg$v$,
    $v$https://upload.wikimedia.org/wikipedia/commons/8/8b/Fachada_de_la_iglesia_del_Barrio_de_la_Magdalena%2C_Tequisquiapan_Qro.jpg$v$,
    $v$https://upload.wikimedia.org/wikipedia/commons/3/35/Iglesia_barrio_de_la_Magdalena%2C_Tequisquiapan%2C_Quer%C3%A9taro.jpg$v$,
    $v$https://upload.wikimedia.org/wikipedia/commons/9/94/%C3%89_Interior_de_la_iglesia_de_la_Magdalena_Tequisquiapan%2C_Queretaro.jpg$v$,
    $v$https://upload.wikimedia.org/wikipedia/commons/e/ed/Fuente_de_la_fundaci%C3%B3n.jpg$v$]::text[], $v$https://upload.wikimedia.org/wikipedia/commons/e/e0/Frente_de_la_iglesia_Mar%C3%ADa_Magdalena_Tequisquiapan_Quer%C3%A9taro.jpg$v$,
  ARRAY[$v$Histórico$v$, $v$Religioso$v$]::text[], ARRAY[]::text[], true);
INSERT INTO places (id, name, category, subcategory, latitude, longitude, address, short_description, full_description, price_range, image_urls, thumbnail_url, tags, amenities, content_verified)
VALUES ('d7da441b-a41b-5e93-b26a-edc89f3df917', $v$Monumento al Centro Geográfico de México$v$, 'turistico', $v$Monumento$v$, 20.5215706, -99.8939472,
  $v$Niños Héroes 17, Centro, 76750 Tequisquiapan, Qro.$v$,
  $v$El péndulo que recuerda el decreto de 1916$v$,
  $v$Monumento en forma de péndulo en la calle Niños Héroes, en el centro. En 1916, Venustiano Carranza declaró por decreto a Tequisquiapan centro geográfico del país, y el monumento lo recuerda con una placa de 1978. Está al aire libre, abierto las 24 horas, y es gratis.$v$,
  'free', ARRAY[
    $v$https://upload.wikimedia.org/wikipedia/commons/d/d6/Centro_geogr%C3%A1fico_de_M%C3%A9xico_en_Tequisquiapan%2C_Quer%C3%A9taro_01.jpg$v$,
    $v$https://upload.wikimedia.org/wikipedia/commons/3/31/Centro_geogr%C3%A1fico_de_M%C3%A9xico_en_Tequisquiapan%2C_Quer%C3%A9taro_07.jpg$v$,
    $v$https://upload.wikimedia.org/wikipedia/commons/3/37/Centro_geogr%C3%A1fico_de_M%C3%A9xico_en_Tequisquiapan%2C_Quer%C3%A9taro_03.jpg$v$,
    $v$https://upload.wikimedia.org/wikipedia/commons/5/5c/P%C3%A9ndulo_de_Tequisquiapan.jpg$v$]::text[], $v$https://upload.wikimedia.org/wikipedia/commons/d/d6/Centro_geogr%C3%A1fico_de_M%C3%A9xico_en_Tequisquiapan%2C_Quer%C3%A9taro_01.jpg$v$,
  ARRAY[$v$Histórico$v$, $v$Centro$v$]::text[], ARRAY[]::text[], true);
UPDATE places SET
  short_description = $v$La parroquia neoclásica frente a la plaza$v$,
  full_description = $v$La parroquia de Tequis, frente a la Plaza Miguel Hidalgo: un templo neoclásico de cantera construido en varias etapas (la segunda terminó en 1874), con un reloj de 1897. La fiesta patronal es el 15 de agosto, con danzas, juegos mecánicos y castillo de fuegos artificiales. Es un templo en uso y la entrada es libre.$v$,
  image_urls = ARRAY[
    $v$https://upload.wikimedia.org/wikipedia/commons/a/a3/Parroquia_Santa_Mar%C3%ADa_de_la_Asunci%C3%B3n_en_Tequisquiapan.jpg$v$,
    $v$https://upload.wikimedia.org/wikipedia/commons/d/dd/Templo_Parroquial_Santa_Mar%C3%ADa_de_la_Asunci%C3%B3n_de_Tequisquiapan.jpg$v$,
    $v$https://upload.wikimedia.org/wikipedia/commons/d/dd/Parroquia_de_Santa_Mar%C3%ADa_de_la_Asunci%C3%B3n_iluminado.jpg$v$,
    $v$https://upload.wikimedia.org/wikipedia/commons/4/48/Presbiterio%2C_Parroquia_Santa_Mar%C3%ADa_de_la_Asunci%C3%B3n.JPG$v$,
    $v$https://upload.wikimedia.org/wikipedia/commons/a/a7/Parroquia_Santa_Mar%C3%ADa_de_la_Asunci%C3%B3n_%28Tequisquiapan%29.jpg$v$,
    $v$https://upload.wikimedia.org/wikipedia/commons/c/cd/Iglesia_Tequisquiapan.jpg$v$]::text[],
  thumbnail_url = $v$https://upload.wikimedia.org/wikipedia/commons/a/a3/Parroquia_Santa_Mar%C3%ADa_de_la_Asunci%C3%B3n_en_Tequisquiapan.jpg$v$,
  updated_at = NOW()
WHERE id = '81c5c200-1fcb-4943-a4df-8cb6395f3e50'; -- Templo de Santa María de la Asunción
UPDATE places SET
  image_urls = ARRAY[
    $v$https://upload.wikimedia.org/wikipedia/commons/4/4c/Vista_del_jardin_principal_de_Tequis.jpg$v$,
    $v$https://upload.wikimedia.org/wikipedia/commons/b/bc/Tequis_Plaza_I_%2831540630618%29.jpg$v$,
    $v$https://upload.wikimedia.org/wikipedia/commons/8/8d/Tequisquiapan_kiosco.jpg$v$,
    $v$https://upload.wikimedia.org/wikipedia/commons/0/05/TequisquiapanCentro.jpg$v$,
    $v$https://upload.wikimedia.org/wikipedia/commons/a/a6/Plaza_principal_en_Tequisquiapan.jpg$v$]::text[],
  thumbnail_url = $v$https://upload.wikimedia.org/wikipedia/commons/4/4c/Vista_del_jardin_principal_de_Tequis.jpg$v$,
  updated_at = NOW()
WHERE id = '955ec3b9-eb9e-42e9-a851-5791adf67eaa'; -- Plaza Miguel Hidalgo
COMMIT;
