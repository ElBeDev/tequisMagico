-- APLICADA el 2026-11-19 en la base del VPS, con respaldo previo en /root/respaldos/places-20261119-geranios.sql.
-- Hostal Pahpaqui -> "Casa Pahpaqui": datos y fotos de su Facebook oficial (19 nov 2026). Revisión de todos los hoteles
-- (docs/datos/hoteles-revision-2026-11.md).
-- Sin web ni Instagram propios.
-- Facebook facebook.com/casapahpaqui ("Casa Pahpaqui", "Hospedaje · $$", 990 seguidores; "Paseo del Tepozan norte 70,
--   Barrio de San Juan" y 442 704 6537, iguales a la base; WhatsApp; casapahpaqui@gmail.com). Su logo dice "pahpaqui
--   joy living hostal". Cartel de paquetes navideños (fbid 1849695128592304, 23 nov 2016): cena navideña, desayuno,
--   hospedaje, descuento a menores de 10 años y "mascota sin costo extra" -> Pet Friendly (coincide con el "Petfrienly"
--   del PDF 2025 de Turismo). Última publicación: 17 may 2020 (COVID). Sin actividad desde entonces:
--   content_verified = false.
-- Fotos de su Facebook: alberca y edificio (fbid 1785745521653932, 14 jun 2016), jardín con alberca (2622901377938338,
--   21 abr 2020), edificio y alberca (2079586028936545, 24 abr 2018), fuente (1819922528236231), tres recámaras
--   (1819860498242434, 1819860458242438, 1819860321575785) y dormitorio con literas (1819917584903392) (15 sep 2016).
BEGIN;
UPDATE places SET
  name = $v$Casa Pahpaqui$v$,
  email = 'casapahpaqui@gmail.com',
  whatsapp_number = '442-704-6537',
  facebook_url = 'https://www.facebook.com/casapahpaqui',
  price_range = 'budget',
  short_description = $v$Hostal con alberca y jardín en el Barrio de San Juan, con recámaras y dormitorio de literas$v$,
  full_description = $v$Hostal en Paseo del Tepozán Norte 70, en el Barrio de San Juan, a 1.5 km de la Plaza Miguel Hidalgo. Es una casa de dos pisos rodeada de jardín con árboles, una fuente de cantera y una alberca, con recámaras dobles y triples y un dormitorio con literas. En sus paquetes ha aceptado mascotas sin costo extra. Su Facebook no publica desde 2020: confirma que siga abierto, tarifas y servicios por WhatsApp antes de reservar.$v$,
  amenities = ARRAY[$v$Alberca$v$, $v$Pet Friendly$v$]::text[],
  image_urls = ARRAY[
    $v$https://panel.tequismagico.com/uploads/lugares/casa-pahpaqui-alberca.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/casa-pahpaqui-jardin.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/casa-pahpaqui-edificio.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/casa-pahpaqui-recamara.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/casa-pahpaqui-fuente.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/casa-pahpaqui-recamara-triple.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/casa-pahpaqui-literas.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/casa-pahpaqui-recamara-2.jpg$v$]::text[],
  thumbnail_url = $v$https://panel.tequismagico.com/uploads/lugares/casa-pahpaqui-alberca.jpg$v$,
  content_verified = false,
  updated_at = NOW()
WHERE id = '215572ec-3cf7-5235-bab8-9dee7cf81267'; -- Hostal Pahpaqui
COMMIT;
