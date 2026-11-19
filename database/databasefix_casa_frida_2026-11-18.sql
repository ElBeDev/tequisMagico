-- APLICADA el 2026-11-18 en la base del VPS, con respaldo previo en /root/respaldos/places-20261118-frida.sql.
-- Hotel Casa Frida: datos y foto de su Facebook oficial (18 nov 2026).
-- Cuenta: Facebook facebook.com/profile.php?id=100087169790868 ("Casa Frida Hotel Boutique", 123; "Hotel Boutique en el
--   corazón de Tequisquiapan Querétaro"; 442 300 2501, igual a la base). Última publicación: 6 mar 2023. Sus fotos son
--   casi todas sesiones con modelos frente a los murales de las habitaciones (Frida Kahlo y otros personajes).
-- El anuncio de Airbnb dado por el dueño del sitio (rooms/1328279258271527086, "Casa Frida. Encanto y Comodidad en el
--   Centro TX 6p") NO se pudo ligar al hotel: es una casa entera de 3 recámaras "a unos 5 minutos a pie del Parque La
--   Pila", publicada por la administradora BbHomeMx, sin dirección ni teléfono, y su decoración no es la de las fotos
--   del hotel. No se usa.
-- Foto de su Facebook: mesa con rosas, vino y copas frente a una pared roja con mural (fbid 148208948094764, 11 feb 2023).
-- Sin publicaciones desde 2023: se queda con content_verified = false.
BEGIN;
UPDATE places SET
  subcategory = 'Hotel Boutique',
  facebook_url = 'https://www.facebook.com/profile.php?id=100087169790868',
  short_description = $v$Hotel boutique con murales de Frida Kahlo, a 130 m de la plaza$v$,
  full_description = $v$Hotel boutique en Morelos Norte 4, en el centro, a unos 130 metros de la Plaza Miguel Hidalgo. Sus habitaciones están decoradas con grandes murales de colores inspirados en Frida Kahlo y otros personajes. Figura en el directorio de hospedaje de Turismo municipal de 2025. No tiene web propia y su Facebook casi no se actualiza: confirma tarifas y disponibilidad por teléfono antes de reservar.$v$,
  image_urls = ARRAY[$v$https://panel.tequismagico.com/uploads/lugares/casa-frida-mesa.jpg$v$]::text[],
  thumbnail_url = $v$https://panel.tequismagico.com/uploads/lugares/casa-frida-mesa.jpg$v$,
  content_verified = false,
  updated_at = NOW()
WHERE id = '18962096-51ee-5d88-8f20-e663684b2440'; -- Hotel Casa Frida
COMMIT;
