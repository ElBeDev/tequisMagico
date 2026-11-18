-- APLICADA el 2026-11-18 en la base del VPS, con respaldo previo en /root/respaldos/places-20261118-taberna.sql.
-- La Taberna Alemana: datos y foto de sus cuentas oficiales (18 nov 2026).
-- Cuentas: Facebook facebook.com/SeckbachHaus ("Taberna.alemana", 2.1 mil; "Restaurante con Gastronomia Alemana. El
--   perfecto sazón alemán en Tequisquiapan"; "Restaurante familiar · $$"; es la página que enlaza su ficha de
--   tequis.travel) e Instagram @taberna.alemana ("Seckbach Haus", 827; 265 publicaciones; misma descripción). Ninguna da
--   teléfono ni dirección; las confirma su ubicación: "Estamos a la vuelta de la explanada, frente al sitio de taxis del
--   Mercado municipal Guadalupano" (Instagram, dic 2023), y el pin de la base (Ezequiel Montes 13D) está a 50 m del
--   mercado, en la misma calle.
-- Actividad: las dos cuentas publicaron por última vez el 10 feb 2024. Sin señal de 2024 en adelante: se queda con
--   content_verified = false. Pendiente: confirmar que siga abierto y su teléfono (414 109 2121 en tt-dir y DENUE).
-- Lo que publican (2023-2024): comida alemana y "dogos" al estilo alemán, chamorros, ensaladas, fondue de queso, tablas de
--   quesos y carnes frías, cervezas importadas y artesanales y vinos mexicanos; "para toda la familia y amigos".
-- Subcategoría: Bar -> Restaurante (se presenta como restaurante familiar y el DENUE lo registra como restaurante).
-- Foto: tabla de quesos y carnes frías (Instagram C0zNw2_g-K2, 13 dic 2023; recortada para quitar su logo). Casi todo lo
--   demás son logos, carteles o fotos de clientes.
BEGIN;
UPDATE places SET
  subcategory = $v$Restaurante$v$,
  instagram_url = 'https://www.instagram.com/taberna.alemana/',
  facebook_url = 'https://www.facebook.com/SeckbachHaus',
  short_description = $v$Taberna y restaurante familiar de comida alemana, junto al Mercado Guadalupano$v$,
  full_description = $v$Taberna y restaurante familiar de comida alemana, Seckbach Haus, en la calle Ezequiel Montes, frente al Mercado Guadalupano y a unos 120 metros de la Plaza Miguel Hidalgo. En sus redes muestra salchichas y hot dogs al estilo alemán, chamorros, ensaladas, fondue de queso y tablas de quesos y carnes frías, con cervezas importadas y artesanales y vinos mexicanos. Confirma horario antes de ir.$v$,
  price_range = 'moderate',
  amenities = ARRAY[$v$Bar$v$]::text[],
  tags = ARRAY[$v$Familiar$v$, $v$Centro$v$]::text[],
  image_urls = ARRAY[$v$https://panel.tequismagico.com/uploads/lugares/taberna-alemana-tabla.jpg$v$]::text[],
  thumbnail_url = $v$https://panel.tequismagico.com/uploads/lugares/taberna-alemana-tabla.jpg$v$,
  content_verified = false,
  updated_at = NOW()
WHERE id = '518a2985-d59e-58fe-85ef-168bc9bded15'; -- La Taberna Alemana
COMMIT;
