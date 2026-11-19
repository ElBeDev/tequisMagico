-- APLICADA el 2026-11-18 en la base del VPS, con respaldo previo en /root/respaldos/places-20261118-myf.sql.
-- Hotel Boutique M&F: datos y foto de sus cuentas oficiales (18 nov 2026).
-- Cuentas: Facebook facebook.com/Hotelboutiquemyf ("Hotel boutique M&F", 194; "Somos un Hotel boutique en el centro de
--   Tequisquiapan, Qro, en donde podrás comer, divertirte y pa[sar un buen rato en nuestro Bar]"; "Av. Heroico Colegio
--   Militar #24, Col. Centro") e Instagram @hotel_boutique_mf (266 publicaciones; "Reserva al (414)104.71.41
--   (414)273.58.01", el segundo igual a la base; menciona su bar @crown.tq, "Crown Terraza Bar"). Las dos dejaron de
--   publicar el 14 dic 2023, y el bar el 10 nov 2023. El directorio de Turismo 2025 lo lista como "Hotel Boutique Crown".
-- Casi todo lo publicado son carteles, fotos de la plaza e imágenes de banco. Foto de su Facebook: habitación
--   (fbid 317884217661431, 14 nov 2023, "Vinos + alberca = Pasarla de lujo"), recortada para quitar su logo.
-- Sin actividad desde 2023: se queda con content_verified = false. Pendiente: confirmar que siga operando.
BEGIN;
UPDATE places SET
  address = $v$Av. Heroico Colegio Militar 24, Centro$v$,
  instagram_url = 'https://www.instagram.com/hotel_boutique_mf/',
  facebook_url = 'https://www.facebook.com/Hotelboutiquemyf',
  short_description = $v$Hotel boutique con terraza bar, a 500 m de la plaza$v$,
  full_description = $v$Hotel boutique en la Av. Heroico Colegio Militar 24, en el centro, a unos 500 metros de la Plaza Miguel Hidalgo. Tiene alberca y una terraza bar, Crown, con coctelería y música en vivo. El directorio de Turismo municipal de 2025 lo lista como Hotel Boutique Crown. Sus redes no se actualizan desde 2023: confirma por teléfono que siga operando antes de reservar.$v$,
  amenities = ARRAY[$v$Alberca$v$, $v$Restaurante$v$]::text[],
  image_urls = ARRAY[$v$https://panel.tequismagico.com/uploads/lugares/hotel-boutique-myf-habitacion.jpg$v$]::text[],
  thumbnail_url = $v$https://panel.tequismagico.com/uploads/lugares/hotel-boutique-myf-habitacion.jpg$v$,
  content_verified = false,
  updated_at = NOW()
WHERE id = 'df76488d-a5f9-5b52-b25c-eb15d1d279db'; -- Hotel Boutique M&F
COMMIT;
