-- APLICADA el 2026-11-18 en la base del VPS, con respaldo previo en /root/respaldos/places-20261118-rafaela.sql.
-- Idearte Café: las dos fotos de su Facebook que quedaron pendientes en databasefix_idearte_cafe_2026-11-18.sql
-- (Chrome bloqueó la descarga): barra con los relojes (fbid 1705004784966765, 23 ago 2026) y letrero
-- (1777916231008953, 31 oct 2026; reducido a 1600 px).
BEGIN;
UPDATE places SET
  image_urls = ARRAY[
    $v$https://panel.tequismagico.com/uploads/lugares/idearte-interior.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/idearte-barra.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/idearte-letrero.jpg$v$]::text[],
  updated_at = NOW()
WHERE id = '5e8db98d-5729-5621-ac04-7d865e959220'; -- Idearte Café
COMMIT;
