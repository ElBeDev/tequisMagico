-- APLICADA el 2026-11-19 en la base del VPS, con respaldo previo en /root/respaldos/places-20261119-compras.sql.
-- Soft-delete a petición del dueño del sitio de los lugares de compras sin nada propio en línea (revisión de compras,
-- docs/datos/compras-revision-2026-11.md): ni web ni Facebook/Instagram al buscar por su teléfono y por su nombre.
-- Siguen en docs/negocio/prospectos-presencia-digital.md para ofrecerles servicio.
-- "El Taller de Clarita" que aparece en Facebook es de Colombia; "Tienda de Artesanías Otomíes" no tiene teléfono ni
-- ninguna fuente que la confirme.
BEGIN;
UPDATE places SET is_active = false, updated_at = NOW()
WHERE id IN (
  '8357cece-02ff-53bb-9d72-a389cacabc95', -- Artesanías Peques
  '6b95be31-9a41-58c9-867e-50cd777ea364', -- Taller Artesanal Clarita
  'c2033f68-3aa0-576e-a2b0-c888d42b29a1', -- Taller Artesanal Margarita
  '98f7a580-682b-5907-ba02-da49f837e572', -- Taller Nuevo Diseño
  '385bd2c3-6c1e-42c9-b884-43870ee74b71'  -- Tienda de Artesanías Otomíes
);
COMMIT;
