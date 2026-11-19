-- APLICADA el 2026-11-18 en la base del VPS, con respaldo previo en /root/respaldos/places-20261118-ilsapore.sql.
-- Il Sapore Italiano: datos y fotos de su cuenta oficial (18 nov 2026).
-- Cuenta: Instagram @ilsapore_tequis ("Il Sapore Italiano Tequisquiapan", 651 publicaciones; "Primer restaurante
--   Italiano establecido en Tequisquiapan. Desde 2000"; "Fuentesillas, 63 Colonia Centro"; 4142730229), igual a la base.
--   Publicó el mismo 18 nov 2026. Sus publicaciones dan "Reservaciones al 414 112.85.21" (el WhatsApp de la base) y
--   "26 años en Tequis" (nov 2026). Música en vivo sin cover casi todos los fines de semana (agenda de noviembre: rock
--   clásico, trova, boleros, sax, guitarra) y eventos como una noche de Halloween (preventa $180, $250 el día).
--   Platillos en sus publicaciones: pizzas, pastas, ensalada caprese, tablas de quesos y carnes frías, vino y coctelería.
-- Web: ilsaporeitalianotequis.amawebs.com (AiYellow, vieja): "12 años", "Av. Juárez Ote. No. 5-A" (la dirección
--   anterior) y 414 273 0229; sin fotos del local actual.
-- No publica horario: se deja vacío.
-- Amenidades: se quitan Pet Friendly, Área de juegos, Para llevar, Estacionamiento, Jardín, Accesible y Eventos
--   privados (salían de la ficha de tequis.travel y del área de juegos de la web vieja, en el local anterior); quedan las
--   que aparecen en su cuenta: música en vivo, reservaciones, bar (coctelería) y terraza (mesas en el jardín).
-- Fotos de su Instagram: tabla de quesos y carnes frías con vino en el jardín (segunda imagen de p/DfssgJwjSUt, 13 nov
--   2026) y pan, caprese y vino (p/DfvAVCaAdZq, 14 nov 2026, recortada para quitar el texto, el logo y el marco). Casi
--   todas sus demás publicaciones son carteles de música en vivo.
BEGIN;
UPDATE places SET
  instagram_url = 'https://www.instagram.com/ilsapore_tequis/',
  short_description = $v$Cocina italiana casera desde el 2000, con música en vivo los fines de semana$v$,
  full_description = $v$El primer restaurante italiano de Tequisquiapan, abierto desde el año 2000, en la calle Fuentesillas 63, en el centro, con mesas en un jardín. Sirve cocina italiana casera: pizzas, pastas, ensalada caprese y tablas de quesos y carnes frías, con vino y coctelería. Casi todos los fines de semana hay música en vivo sin cover, de rock clásico y trova a boleros y jazz. Toma reservaciones por teléfono y WhatsApp.$v$,
  amenities = ARRAY[$v$Terraza$v$, $v$Bar$v$, $v$Música en vivo$v$, $v$Reservaciones$v$]::text[],
  tags = ARRAY[$v$Italiana$v$, $v$Pizza$v$, $v$Centro$v$]::text[],
  image_urls = ARRAY[
    $v$https://panel.tequismagico.com/uploads/lugares/il-sapore-tabla.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/il-sapore-caprese.jpg$v$]::text[],
  thumbnail_url = $v$https://panel.tequismagico.com/uploads/lugares/il-sapore-tabla.jpg$v$,
  content_verified = true,
  updated_at = NOW()
WHERE id = '1f7952e7-9184-5a67-a98c-a564150a6a53'; -- Il Sapore Italiano
COMMIT;
