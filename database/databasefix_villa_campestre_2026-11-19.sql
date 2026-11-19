-- APLICADA el 2026-11-19 en la base del VPS, con respaldo previo en /root/respaldos/places-20261119-lote4.sql.
-- Hotel Villa Campestre -> "Hospedaje Villa Campestre": datos y fotos de su web propia (19 nov 2026).
-- Web hospedajevillacampestre.com: "Habitaciones con baño privado en una finca rústica, a 5 km de Tequisquiapan",
--   en Santa María del Camino; nueve habitaciones (King de 25 a 40 m², una con dos matrimoniales, loft de doble altura
--   de 60 m² y loft tipo apartamento de 75 m² para 4), muros de piedra, baño privado, Wi-Fi, Smart TV, cocina
--   compartida en el patio, un cajón de estacionamiento por habitación, entrada autónoma con teclado desde las 15:00,
--   agua caliente solar, patio con fuente y áreas verdes, atención por WhatsApp de 9:00 a 20:00 (414 245 9950); se
--   puede rentar un pasillo o la finca completa (16 personas). "Frente al hospedaje está el Temazcal Tres Marías".
-- Facebook facebook.com/HospedajeVillaCampestreTX (919, "Posada · $$"; publicó el 18 nov 2026); el 427 108 3421 de la
--   base lo lleva a esa página. -> content_verified = true.
-- Fotos de su web: patio con fuente, jardín, andador con bugambilias, habitaciones, lofts y cocina compartida.
-- Revisión de todos los hoteles (docs/datos/hoteles-revision-2026-11.md).
BEGIN;
UPDATE places SET
  name = $v$Hospedaje Villa Campestre$v$,
  website = 'https://hospedajevillacampestre.com',
  email = 'contacto@hospedajevillacampestre.com',
  whatsapp_number = '414-245-9950',
  facebook_url = 'https://www.facebook.com/HospedajeVillaCampestreTX',
  price_range = 'moderate',
  short_description = $v$Finca rústica de nueve habitaciones y lofts con muros de piedra, a 5 km del centro$v$,
  full_description = $v$Hospedaje en una finca rústica en Santa María del Camino, a 5 km del centro de Tequisquiapan, con nueve habitaciones de muros de piedra: con cama king size, con dos camas matrimoniales y dos lofts, uno de doble altura y otro tipo apartamento para cuatro personas. Todas tienen baño privado, Wi-Fi y Smart TV, y comparten una cocina equipada junto al patio, que tiene fuente, rosales y bugambilias. Cada habitación tiene su cajón de estacionamiento dentro de la finca y la entrada es autónoma, con teclado. Se puede rentar un pasillo o la finca completa para grupos de hasta 16 personas. Atienden por WhatsApp de 9:00 a 20:00.$v$,
  amenities = ARRAY[$v$Estacionamiento$v$, $v$WiFi$v$]::text[],
  image_urls = ARRAY[
    $v$https://panel.tequismagico.com/uploads/lugares/villa-campestre-patio.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/villa-campestre-jardin.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/villa-campestre-bugambilias.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/villa-campestre-habitacion.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/villa-campestre-loft.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/villa-campestre-habitacion-2.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/villa-campestre-habitaciones-matrimoniales.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/villa-campestre-habitacion-3.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/villa-campestre-loft-2.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/villa-campestre-cocina.jpg$v$]::text[],
  thumbnail_url = $v$https://panel.tequismagico.com/uploads/lugares/villa-campestre-patio.jpg$v$,
  content_verified = true,
  updated_at = NOW()
WHERE id = '95f464c1-9f81-580c-bcfc-e2e88726048c'; -- Hospedaje Villa Campestre
COMMIT;
