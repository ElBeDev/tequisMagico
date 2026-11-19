-- APLICADA el 2026-11-19 en la base del VPS, con respaldo previo en /root/respaldos/places-20261119-lote4.sql.
-- Hotel Real de TX: datos y fotos de su web propia (19 nov 2026).
-- Web hotelrealdetx.com.mx: "habitaciones pueden acomodar a 2, 4, 5 o incluso 7 personas… dos hermosas villas
--   familiares"; banner de habitaciones: Sencilla (cama queen, pantalla de plasma, aire acondicionado y terraza con
--   vista a la alberca), Jr. Doble (dos camas queen) y Master Suite (cama king y tina de hidromasaje); WhatsApp
--   442 391 8820 (el de la base). Parte de la web sigue con texto de relleno ("Lorem Ipsum", teléfono 0000000000).
-- Facebook facebook.com/RealdeTx.Hotel ("HOTEL REAL DE TX", "Hotel · $$", 2.5 mil; "POTRERO SALITRILLO No 89, COL. EL
--   PEDREGAL", igual a la base; 414 273 0084). Activo: publicó el 28 oct 2026 -> content_verified = true.
-- Fotos de su web: alberca con palapa, fachada, jardín de noche, habitaciones, mesa de billar y juegos infantiles.
-- Revisión de todos los hoteles (docs/datos/hoteles-revision-2026-11.md).
BEGIN;
UPDATE places SET
  phone_number = '414-273-0084',
  whatsapp_number = '442-391-8820',
  price_range = 'moderate',
  short_description = $v$Hotel campestre con alberca, palapa y juegos, con habitaciones para 2 a 7 personas$v$,
  full_description = $v$Hotel campestre en Potrero Salitrillo 89, en El Pedregal, a unos 700 metros de la Plaza Miguel Hidalgo. Tiene habitaciones para 2, 4, 5 y hasta 7 personas y dos villas familiares: sencillas con cama queen, dobles con dos camas queen y una master suite con cama king y tina de hidromasaje, con aire acondicionado y terraza con vista a la alberca. En el jardín hay alberca, una palapa y juegos infantiles, y una mesa de billar bajo techo. Reserva por WhatsApp.$v$,
  amenities = ARRAY[$v$Alberca$v$, $v$Jacuzzi privado$v$]::text[],
  tags = ARRAY[$v$Familiar$v$]::text[],
  image_urls = ARRAY[
    $v$https://panel.tequismagico.com/uploads/lugares/hotel-real-de-tx-alberca.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/hotel-real-de-tx-alberca-2.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/hotel-real-de-tx-fachada.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/hotel-real-de-tx-palapa.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/hotel-real-de-tx-alberca-noche.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/hotel-real-de-tx-habitacion.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/hotel-real-de-tx-habitacion-doble.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/hotel-real-de-tx-habitacion-terraza.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/hotel-real-de-tx-billar.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/hotel-real-de-tx-juegos.jpg$v$]::text[],
  thumbnail_url = $v$https://panel.tequismagico.com/uploads/lugares/hotel-real-de-tx-alberca.jpg$v$,
  content_verified = true,
  updated_at = NOW()
WHERE id = '7e47a447-116f-54f4-b1e2-f94a7ecbff92'; -- Hotel Real de TX
COMMIT;
