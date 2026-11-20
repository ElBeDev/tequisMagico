-- APLICADA el 2026-11-19 en la base del VPS, con respaldo previo en /root/respaldos/places-20261119-compras.sql.
-- Querencia Media Luna: fotos y datos de su Facebook oficial (19 nov 2026). Revisión de compras
-- (docs/datos/compras-revision-2026-11.md).
-- Facebook facebook.com/profile.php?id=61588288184052 ("Taller Artesanal Querencia Media Luna", 177; "somos un taller
--   familiar especializado en fibras vegetales… envíos a toda la república mexicana; nuestra especialidad son las
--   canastas para picnic 100% hechas en Tequisquiapan"; "Margarita Maza…", igual a la base; el 414 226 3012 de la base
--   lleva a esta página). Activo: publicó el 7 jun 2026 -> content_verified = true.
-- Fotos de su Facebook (feb-mar 2026): canastas de picnic, su puesto en la Feria con canastas y lámparas, canastas y
--   cestos. Dos llevaban la marca de agua del celular abajo: se recortan. Su imagen de portada parece hecha con IA: no
--   se usa.
BEGIN;
UPDATE places SET
  name = $v$Taller Artesanal Querencia Media Luna$v$,
  facebook_url = 'https://www.facebook.com/profile.php?id=61588288184052',
  short_description = $v$Taller familiar de fibras vegetales especializado en canastas de picnic, con envíos$v$,
  full_description = $v$Taller familiar de cestería en fibras vegetales en Margarita Maza de Juárez 5, en el Barrio de la Magdalena, a 1.3 km de la plaza. Su especialidad son las canastas de picnic con tapa de madera, hechas por completo en Tequisquiapan, y también hace canastas, cestos altos, charolas y lámparas. Envía a toda la República y pone puesto en ferias del pueblo.$v$,
  image_urls = ARRAY[
    $v$https://panel.tequismagico.com/uploads/lugares/querencia-media-luna-canastas-picnic.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/querencia-media-luna-puesto.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/querencia-media-luna-picnic.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/querencia-media-luna-canastas.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/querencia-media-luna-canasta.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/querencia-media-luna-cestos.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/querencia-media-luna-canastas-2.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/querencia-media-luna-canasta-2.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/querencia-media-luna-picnic-2.jpg$v$]::text[],
  thumbnail_url = $v$https://panel.tequismagico.com/uploads/lugares/querencia-media-luna-canastas-picnic.jpg$v$,
  content_verified = true,
  updated_at = NOW()
WHERE id = '1fc6ed2e-b5aa-5b8f-80c9-19d89a485ddc'; -- Querencia Media Luna
COMMIT;
