-- APLICADA el 2026-11-18 en la base del VPS, con respaldo previo en /root/respaldos/places-20261118-kauil.sql.
-- Pozolería Kauil: datos y fotos de su cuenta oficial (18 nov 2026).
-- Cuenta: Facebook facebook.com/pozoleriakauil ("Pozoleria Kauil", 1.1 mil, 27 opiniones; "Restaurante mexicano · $$";
--   "Ponemos a sus ordenes nuestra variedad de pozoles y otros antojos mexicanos"; "Guillermo Prieto #10", 414 101 0796 y
--   pozoleriakauil@gmail.com, iguales a la base, tequis.travel, PDF 2025 y DENUE). No publica horario.
-- Actividad: la última publicación es del 8 mar 2025 y la última foto del 23 dic 2024. Sin señal de 2025 en adelante:
--   se queda con content_verified = false. Pendiente: confirmar que siga abierto.
-- Lo que publica (2020-2025): "somos #LaCasadelPozoleNegro" (también en el letrero de su fachada); pozole verde, blanco y
--   rojo, pozole por litro, antojitos mexicanos (pambazos, enchiladas, tostadas), agua de horchata; "casi 7 años" en
--   jun 2023.
-- Fotos de su Facebook: fachada con su letrero (fbid 737587098366809, 12 jun 2023), fachada de noche (1129218975870284,
--   23 dic 2024), pozole con tostadas (742973447828174, 20 jun 2023) y pambazo (759071776218341, 15 jul 2023). La portada
--   es una mesa de clientes y el resto son carteles o fotos de clientes.
BEGIN;
UPDATE places SET
  facebook_url = 'https://www.facebook.com/pozoleriakauil',
  short_description = $v$La casa del pozole negro, a una cuadra de la plaza$v$,
  full_description = $v$Pozolería en la calle Guillermo Prieto 10, a una cuadra de la plaza principal, que se presenta como "la casa del pozole negro". Sirve pozole verde, blanco, rojo y negro, también por litro para llevar, y antojitos mexicanos como pambazos, enchiladas y tostadas, con aguas frescas como la de horchata. Confirma horario antes de ir.$v$,
  price_range = 'moderate',
  amenities = ARRAY[$v$Para llevar$v$]::text[],
  tags = ARRAY[$v$Mexicana$v$, $v$Centro$v$]::text[],
  image_urls = ARRAY[
    $v$https://panel.tequismagico.com/uploads/lugares/pozoleria-kauil-fachada.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/pozoleria-kauil-pozole.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/pozoleria-kauil-pambazo.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/pozoleria-kauil-fachada-noche.jpg$v$]::text[],
  thumbnail_url = $v$https://panel.tequismagico.com/uploads/lugares/pozoleria-kauil-fachada.jpg$v$,
  content_verified = false,
  updated_at = NOW()
WHERE id = 'b9c19f7d-e2aa-5772-85b6-e73ca0db6006'; -- Pozolería Kauil
COMMIT;
