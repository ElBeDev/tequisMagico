-- APLICADA el 2026-11-19 en la base del VPS, con respaldo previo en /root/respaldos/places-20261119-compras.sql.
-- Casa del Artesano: fotos y datos de su Facebook (19 nov 2026). Revisión de compras
-- (docs/datos/compras-revision-2026-11.md).
-- Facebook facebook.com/profile.php?id=100057187100397 ("Casa del Artesano Tequisquiapan", "Tienda de artesanías", 600;
--   "Tienda de artesanías de fibras naturales, hechas por artesanos 100% Tequisquiapanses"; 414 273 4543 y
--   galeriaartesanotequis@gmail.com). Hay otra página casi vacía (profile.php?id=100079545706531, "Morelos Norte s/n")
--   con el mismo teléfono. El teléfono de la base (414 122 3695, de Turismo) es otro. Última publicación: 4 ago 2020 ->
--   content_verified = false (es tienda municipal: sigue abierta según Turismo).
-- Fotos de su Facebook (abr-jun 2020): lámparas, cestos, canastas, sillón y sillas de mimbre, sombrero.
BEGIN;
UPDATE places SET
  facebook_url = 'https://www.facebook.com/profile.php?id=100057187100397',
  email = 'galeriaartesanotequis@gmail.com',
  image_urls = ARRAY[
    $v$https://panel.tequismagico.com/uploads/lugares/casa-del-artesano-lamparas.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/casa-del-artesano-cestos.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/casa-del-artesano-canastas.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/casa-del-artesano-sillon.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/casa-del-artesano-sombrero.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/casa-del-artesano-lampara.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/casa-del-artesano-canasta.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/casa-del-artesano-sillas.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/casa-del-artesano-cestos-2.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/casa-del-artesano-lampara-2.jpg$v$]::text[],
  thumbnail_url = $v$https://panel.tequismagico.com/uploads/lugares/casa-del-artesano-lamparas.jpg$v$,
  content_verified = false,
  updated_at = NOW()
WHERE id = 'af7165e4-5660-5be0-a6d3-8a173fe288c1'; -- Casa del Artesano
COMMIT;
