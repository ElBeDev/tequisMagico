-- APLICADA el 2026-11-18 en la base del VPS, con respaldo previo en /root/respaldos/places-20261118-wings-fotos.sql.
-- Terraza Wings: fotos reales de su Facebook en lugar de la genérica (pedido del dueño del sitio, 18 nov 2026).
-- Fachada con la terraza iluminada (foto de portada, fbid 943415651135035, 26 ago 2024), salón con pantallas, barra y
--   billar (1025273879615878, 12 dic 2024), mesa de billar (1025273792949220, 12 dic 2024) y margaritas
--   (1037344318408834, 28 dic 2024). Se ven clientes, pero el protagonista es el lugar.
BEGIN;
UPDATE places SET
  image_urls = ARRAY[
    $v$https://panel.tequismagico.com/uploads/lugares/terraza-wings-fachada.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/terraza-wings-salon.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/terraza-wings-billar.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/terraza-wings-margaritas.jpg$v$]::text[],
  thumbnail_url = $v$https://panel.tequismagico.com/uploads/lugares/terraza-wings-fachada.jpg$v$,
  updated_at = NOW()
WHERE id = 'a4bfbdc1-4e54-5544-aac9-8492ec73fc4d'; -- Terraza Wings
COMMIT;
