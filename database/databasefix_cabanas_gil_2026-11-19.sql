-- APLICADA el 2026-11-19 en la base del VPS, con respaldo previo en /root/respaldos/places-20261119-gil.sql.
-- Cabañas Gil: datos y fotos de su Facebook oficial (19 nov 2026). Revisión de todos los hoteles
-- (docs/datos/hoteles-revision-2026-11.md).
-- Sin web propia (newalternative.com.mx, que daba Turismo, es de terceros) ni Instagram.
-- Facebook facebook.com/CabanasGilTequis ("Cabaña · $$", 4.7 mil; "Seis cabañas estilo moderno totalmente equipadas
--   ubicadas a 3 minutos del centro de Tequisquiapan"; "Miguel Hidalgo 19, Los Sabinos, Magdalena" y 55 2955 9421, iguales
--   a la base; cabanasgiltx@gmail.com). Publicación del 11 abr 2021: seis cabañas para dos, cuatro o seis personas, con
--   2 recámaras (queen o dos individuales), sala con sofá cama, comedor para seis, cocina equipada, frigobar, cafetera,
--   baño completo, toallas, WiFi, televisor de 55" con cable; área común con alberca de agua climatizada, camastros,
--   sombrillas, jardín, asadores y mesas; cochera para un auto; "No aceptamos mascotas".
-- Últimas fotos: 8 dic 2023. Sin actividad en 2026: content_verified = false.
-- Fotos de su Facebook: alberca de día (fbid 265276848837437, 12 oct 2021), cabañas y alberca de noche
--   (842806251186616, 8 dic 2023), alberca de noche (816021123865129, 30 oct 2023), jardín (842806284519946), comedor
--   (842806511186590), sala y cocina (842806484519926), recámara (842806571186584) (8 dic 2023), recámara con camas
--   individuales (816021593865082, 30 oct 2023) y cocineta (154252733273183, 11 abr 2021).
BEGIN;
UPDATE places SET
  email = 'cabanasgiltx@gmail.com',
  facebook_url = 'https://www.facebook.com/CabanasGilTequis',
  price_range = 'moderate',
  short_description = $v$Seis cabañas de madera equipadas, para hasta seis personas, con alberca climatizada$v$,
  full_description = $v$Seis cabañas de madera de estilo moderno en Miguel Hidalgo 19, en La Magdalena, a unos tres minutos en auto del centro. Son para dos, cuatro o seis personas: cada una tiene dos recámaras, sala con sofá cama, comedor para seis, cocina equipada con frigobar y cafetera, baño completo, WiFi y televisión con cable. En el área común hay una alberca de agua climatizada con camastros y sombrillas, jardín con asadores y mesas, y cada cabaña tiene cochera para un auto. No aceptan mascotas.$v$,
  amenities = ARRAY[$v$Alberca climatizada$v$, $v$Estacionamiento$v$, $v$WiFi$v$]::text[],
  tags = ARRAY[$v$Centro$v$, $v$Familiar$v$]::text[],
  image_urls = ARRAY[
    $v$https://panel.tequismagico.com/uploads/lugares/cabanas-gil-alberca.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/cabanas-gil-cabanas-noche.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/cabanas-gil-comedor.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/cabanas-gil-recamara.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/cabanas-gil-sala-cocina.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/cabanas-gil-alberca-noche.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/cabanas-gil-recamara-individuales.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/cabanas-gil-jardin.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/cabanas-gil-cocineta.jpg$v$]::text[],
  thumbnail_url = $v$https://panel.tequismagico.com/uploads/lugares/cabanas-gil-alberca.jpg$v$,
  content_verified = false,
  updated_at = NOW()
WHERE id = '0b38abb1-a765-5f4b-9249-5f1a9867702b'; -- Cabañas Gil
COMMIT;
