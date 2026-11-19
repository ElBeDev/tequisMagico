-- APLICADA el 2026-11-19 en la base del VPS, con respaldo previo en /root/respaldos/places-20261119-baronesa.sql.
-- Soft-delete de Hotel La Baronesa a petición del dueño del sitio: tras la revisión de hoteles
-- (docs/datos/hoteles-revision-2026-11.md) era el único sin nada propio en línea (web vencida, Facebook sin
-- publicaciones ni fotos). Sigue en docs/negocio/prospectos-presencia-digital.md para ofrecerle servicio.
BEGIN;
UPDATE places SET is_active = false, updated_at = NOW()
WHERE id = '5c063219-a2d3-52b7-a33a-3d82ad0009b6'; -- Hotel La Baronesa
COMMIT;
