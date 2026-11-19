-- APLICADA el 2026-11-18 en la base del VPS, con respaldo previo en /root/respaldos/places-20261118-ajua.sql.
-- Asadero Ajúa: datos y fotos de su cuenta oficial (18 nov 2026).
-- Cuenta: Instagram @asadero_ajua ("Asadero Ajua Restaurante Familiar", 191 publicaciones; "Asadero Ajúa
--   Boutique-Restaurante familiar. Estamos ubicados en la carretera Tequisquiapan-San Juan del Río, Bordo Blanco frente a
--   Refaccionaria Macías"). Sus carteles traen el 442 300 5063 de la base ("Ordena y recoge", 2022; "Cotiza tu evento" y
--   reservaciones de la Noche Mexicana). No enlaza Facebook (el ícono de la bio no lleva a ninguna página) y no aparece
--   una página con ese nombre en la búsqueda de Facebook.
-- Dirección: los textos de enero de 2025 dicen "Carretera federal 120 San Juan del Río–Xilitla km 16+300, Bordo Blanco,
--   Tequisquiapan"; un cartel de 2023 decía km 17.5. Se usa la de 2025. Coordenadas sin cambiar.
-- Historia: empezó como "Carnes Selectas Ajúa" (carnes marinadas para llevar, "nueva ubicación ... en Bordo Blanco frente
--   al Yonke Macías", 2022); el restaurante cumplió dos años el 18 de agosto de 2024.
-- Menú y servicios (textos y carteles): "Sabor del norte a tu paladar", parrilladas, cortes (short rib, tomahawk,
--   arrachera), discada estilo Ajúa, hamburguesa de arrachera, guacamole preparado al momento, buffet de parrillada
--   norteña, mezcalitas, carajillo y tequila; cotizan eventos y posadas. Hamburguesa con michelada $135-165 -> moderate.
-- Horario: no lo publica.
-- Actividad: la última publicación es del 20 may 2025. Sin señal de 2025 en adelante: se queda con content_verified =
--   false. Pendiente: confirmar que siga abierto.
-- Fotos de su Instagram: costillas en tabla con su letrero de mesa (p/CtR40gnptSi, 9 jun 2023), terraza techada con mesa
--   larga (portada del reel DGEUvLBsbRn, 14 feb 2025, recortada a 4:5), hamburguesa en el salón (p/Cp0jCpdJXHD, 15 mar
--   2023) y aguachile de short rib en la terraza (p/CuCZIzYOohk, 28 jun 2023). Las demás son carteles, videos con
--   clientes o fotos de producto de la carnicería.
BEGIN;
UPDATE places SET
  address = $v$Carretera federal 120 San Juan del Río–Xilitla km 16+300, Bordo Blanco$v$,
  instagram_url = 'https://www.instagram.com/asadero_ajua/',
  short_description = $v$Parrilladas y cortes al estilo del norte, con terraza, en Bordo Blanco$v$,
  full_description = $v$Asadero familiar de comida norteña sobre la carretera a San Juan del Río, en Bordo Blanco, frente a Refaccionaria Macías. Sirve parrilladas, cortes como short rib, tomahawk y arrachera, discada, hamburguesas de arrachera y guacamole preparado al momento, con buffet de parrillada norteña en algunas fechas; para tomar hay mezcalitas, carajillo y tequila. Tiene salón y terraza techada con mesas largas, y organiza eventos y posadas. Abrió en agosto de 2022.$v$,
  price_range = 'moderate',
  amenities = ARRAY[$v$Terraza$v$, $v$Bar$v$, $v$Reservaciones$v$]::text[],
  tags = ARRAY[$v$Cortes$v$, $v$Hamburguesas$v$, $v$Familiar$v$]::text[],
  image_urls = ARRAY[
    $v$https://panel.tequismagico.com/uploads/lugares/asadero-ajua-costillas.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/asadero-ajua-terraza.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/asadero-ajua-hamburguesa.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/asadero-ajua-aguachile.jpg$v$]::text[],
  thumbnail_url = $v$https://panel.tequismagico.com/uploads/lugares/asadero-ajua-costillas.jpg$v$,
  content_verified = false,
  updated_at = NOW()
WHERE id = '05b8540e-e5c6-5b03-83ef-5d7a770fac7d'; -- Asadero Ajúa
COMMIT;
