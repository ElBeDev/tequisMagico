-- APLICADA el 2026-11-26 en la base del VPS, con respaldo previo en /root/respaldos/places-20261126-posada-del-virrey.sql.
-- Le pone a Posada del Virrey su página web actual: https://www.posadadelvirrey.com.mx
-- La ficha no tenía sitio web: en la revisión de hoteles del 19 nov se anotó "web caída" porque se revisó
-- posadadelvirrey.mx, que es su dirección anterior (un Google Sites que hoy redirige al inicio de sesión de Google)
-- y la que todavía enlaza su Facebook. La página buena la señaló el dueño del proyecto el 26 nov 2026.
-- Comprobado ese día que es del negocio: da los mismos teléfonos (414 273 0239 y 414 226 2625), la misma dirección
-- en Tequisquiapan y enlaza su Facebook (posadadelvirreytequis). Dominio creado el 29 jul 2025.
-- No se toca el correo: el de su página (contacto@posadadelvirrey.com.mx) no tiene registro MX.
BEGIN;
UPDATE places SET
  website = $v$https://www.posadadelvirrey.com.mx$v$,
  updated_at = NOW()
WHERE id = '69d3c36a-2770-560e-b894-daf5e19999a2' -- Posada del Virrey
  AND (website IS NULL OR website = '');
COMMIT;
