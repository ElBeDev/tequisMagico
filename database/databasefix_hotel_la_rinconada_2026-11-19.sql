-- APLICADA el 2026-11-19 en la base del VPS, con respaldo previo en /root/respaldos/places-20261119-rinconada.sql.
-- Hotel La Rinconada: datos y fotos de su Facebook oficial (19 nov 2026).
-- Web: larinconada.com.mx (GoDaddy) solo dice "Próximo lanzamiento": no se guarda.
-- Facebook facebook.com/LaRinconadaTx ("Hotel La Rinconada Tequisquiapan", 9.7 mil, "Complejo hotelero · $$", 80 % de
--   354 opiniones; "Avenida Juarez Oriente 19", igual a la base; enlaza larinconada.com.mx; 55 5524 4008 y
--   franciscovaldes@larinconada.com.mx). Lema: "El lugar ideal para disfrutar en familia todo lo que Tequisquiapan,
--   Querétaro, tiene para ofrecer" (portada, 7 jul 2022). Última publicación: 31 dic 2020. Se deja el 414 273 0459 de
--   la base (directorio de Turismo 2025, 3 estrellas), que es local; el 55 es de la Ciudad de México.
-- Tipos de hospedaje (capturas de su motor de reservas publicadas en 2019): Habitación Doble (cama king, frigobar, baño
--   completo; unos $1,489 por noche), Sénior Suite tipo villa para 6 (dos recámaras, comedor, cocina, baño con tina de
--   hidromasaje) y Casa para 8 (villa de 2 pisos, 3 recámaras, 3 baños con tina de hidromasaje, cocina equipada, sala,
--   comedor, chimenea, mesa en el jardín para cada casa, internet inalámbrico). -> moderate, como el "$$" de Facebook.
-- Sin actividad en 2026: content_verified sigue en false.
-- Fotos de su Facebook (2019): jardín desde arriba (fbid 2475934172521865, 21 oct), alberca (2138876876227598, 13 abr),
--   palapa y alberca (2516079901840625, 9 nov), villas y jardín (2421785674603382, 27 sep), camastros (2117034161745203,
--   30 mar), sala con chimenea (2202431903205428, 25 may), recámara (2274477342667550, 6 jul), letrero de noche
--   (2181286925319926, 9 may) y juegos del jardín (2248065531975398, 21 jun). Se quita la foto genérica de Commons.
BEGIN;
UPDATE places SET
  email = 'franciscovaldes@larinconada.com.mx',
  facebook_url = 'https://www.facebook.com/LaRinconadaTx',
  price_range = 'moderate',
  short_description = $v$Villas de dos pisos con cocina y chimenea, alberca y jardín con juegos, a 500 m de la plaza$v$,
  full_description = $v$Complejo hotelero de villas de dos pisos en la Av. Juárez Oriente 19, a unos 500 metros de la Plaza Miguel Hidalgo, con alberca, palapa, camastros y un jardín amplio con juegos infantiles; se anuncia como el lugar ideal para disfrutar en familia. Según las tarifas que publicó, tiene habitaciones dobles con cama king, frigobar y baño completo; suites tipo villa para seis personas con dos recámaras, comedor, cocina y tina de hidromasaje, y casas para ocho personas con tres recámaras, tres baños con tina de hidromasaje, cocina equipada, sala con chimenea, mesa en el jardín e internet inalámbrico. Su Facebook no publica desde 2021 y su web todavía no está lista: confirma tarifas y disponibilidad por teléfono antes de reservar.$v$,
  amenities = ARRAY[$v$Alberca$v$, $v$Jacuzzi privado$v$, $v$WiFi$v$]::text[],
  tags = ARRAY[$v$Centro$v$, $v$Familiar$v$]::text[],
  image_urls = ARRAY[
    $v$https://panel.tequismagico.com/uploads/lugares/hotel-la-rinconada-jardin.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/hotel-la-rinconada-alberca.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/hotel-la-rinconada-palapa.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/hotel-la-rinconada-villas.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/hotel-la-rinconada-camastros.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/hotel-la-rinconada-sala.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/hotel-la-rinconada-recamara.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/hotel-la-rinconada-juegos.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/hotel-la-rinconada-letrero.jpg$v$]::text[],
  thumbnail_url = $v$https://panel.tequismagico.com/uploads/lugares/hotel-la-rinconada-jardin.jpg$v$,
  content_verified = false,
  updated_at = NOW()
WHERE id = '2d75097d-6da3-57a5-bb10-13a3e7a179cd'; -- Hotel La Rinconada
COMMIT;
