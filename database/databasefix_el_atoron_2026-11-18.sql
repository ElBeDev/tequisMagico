-- APLICADA el 2026-11-18 en la base del VPS, con respaldo previo en /root/respaldos/places-20261118-atoron.sql.
-- El Atorón: datos de su web y fotos de su Facebook oficial (18 nov 2026).
-- Web propia: restauranteelatoron.com.mx responde por http (el 16 nov 2026 fallaba por TLS; https sigue sin
--   responder). Da "Todos los días de 08:00 a 24:00 hrs.", 414-273-3860, elatoron@live.com.mx y Niños Héroes 49
--   (entre Matamoros y Niños Héroes), iguales a la base. Menú: barbacoa y consomé de borrego, chilaquiles, huevos al
--   gusto, tortas, mixiote mixto, tampiqueña, arrachera, pancita de res y parrillada azteca; descuento de cumpleaños con
--   identificación. Su única foto (fajitas oscurecidas) es de la plantilla: no se usa.
-- Facebook facebook.com/R.Atoron ("Restaurante El Atoron Antojeria", 658, 76 % de 18 opiniones; "Calle niños héroes
--   #49"; 414 273 3860 y WhatsApp 414 112 1614; terraza o mesas al aire libre y retiro en el negocio). Horario en
--   Facebook: lunes, miércoles, jueves y domingo de 8:00 a 0:00, viernes y sábado hasta la 1:00, martes cerrado; se usa
--   el de su web. Última publicación: 23 mar 2020 (servicio a domicilio). El link de Instagram es una página de ubicación
--   con fotos de clientes, no una cuenta: no se guarda.
-- Se quitan "Área de juegos" y "Vinos locales" (solo venían de la ficha de tequis.travel) y "Familiar".
-- Fotos de su Facebook: comedor con árboles de platos y piñatas (fbid 723304181386892, 5 ene 2019, recortada para dejar
--   fuera a una clienta en primer plano), pancita (886881248362517, 2 oct 2019) y pozole (884735538577088, 29 sep 2019).
--   El chile en nogada de su galería es una foto de internet y el comedor con papel picado tiene clientes de frente.
-- Sin actividad en redes desde 2020: se queda con content_verified = false. Pendiente: confirmar que siga abierto.
BEGIN;
UPDATE places SET
  website = 'http://restauranteelatoron.com.mx',
  facebook_url = 'https://www.facebook.com/R.Atoron',
  whatsapp_number = '414-112-1614',
  short_description = $v$Barbacoa y consomé de borrego y cocina mexicana, en el centro$v$,
  full_description = $v$Restaurante de comida mexicana con más de 20 años en la calle Niños Héroes 49, entre Matamoros y Niños Héroes, a la entrada del centro. Es conocido por su barbacoa y consomé de borrego; también sirve chilaquiles, huevos al gusto, tortas, mixiote, tampiqueña, arrachera, pancita, pozole y parrillada azteca. El comedor está decorado con árboles hechos de platos. Toma reservaciones y pedidos por teléfono, y da descuento en tu cumpleaños presentando una identificación.$v$,
  schedule_json = $v${"lunes": "8:00–24:00", "martes": "8:00–24:00", "miércoles": "8:00–24:00", "jueves": "8:00–24:00", "viernes": "8:00–24:00", "sábado": "8:00–24:00", "domingo": "8:00–24:00"}$v$::jsonb,
  amenities = ARRAY[$v$Desayunos$v$, $v$Reservaciones$v$, $v$Para llevar$v$]::text[],
  tags = ARRAY[$v$Mexicana$v$, $v$Barbacoa$v$, $v$Centro$v$]::text[],
  image_urls = ARRAY[
    $v$https://panel.tequismagico.com/uploads/lugares/el-atoron-comedor.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/el-atoron-pancita.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/el-atoron-pozole.jpg$v$]::text[],
  thumbnail_url = $v$https://panel.tequismagico.com/uploads/lugares/el-atoron-comedor.jpg$v$,
  content_verified = false,
  updated_at = NOW()
WHERE id = 'c7087927-0ce3-5e73-ba3c-11810f87aa05'; -- El Atorón
COMMIT;
