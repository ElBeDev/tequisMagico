-- APLICADA el 2026-11-19 en la base del VPS, con respaldo previo en /root/respaldos/places-20261119-compras.sql.
-- Artesanías La Línea: fotos y datos de su Facebook (19 nov 2026). Revisión de compras
-- (docs/datos/compras-revision-2026-11.md).
-- Facebook facebook.com/artesaniaslalinea ("Artesanias La Linea", "Tienda de artesanías", 212; "Calidad y buena
--   atención"; 414 273 2443 y artesaniaslaliena@gmail.com; WhatsApp). No da dirección y su teléfono no es el de la base
--   (414 231 7942, de Turismo): se reconoce por el nombre y porque sus fotos llevan el letrero "Taller La Línea" junto a
--   piezas de vara y mimbre, lo mismo que dice Turismo del taller. Última publicación: 20 may 2025 ->
--   content_verified = false.
-- Fotos de su Facebook (2020-2023): repisas del taller, canastas de picnic, moisés, letrero, canastas y tortilleros.
BEGIN;
UPDATE places SET
  facebook_url = 'https://www.facebook.com/artesaniaslalinea',
  email = 'artesaniaslaliena@gmail.com',
  short_description = $v$Taller familiar de cestería de vara y mimbre: canastas, moisés, tortilleros y cestos$v$,
  full_description = $v$Taller de cestería de vara y mimbre en Fernando Montes de Oca 45, esquina con Juan de la Barrera, en el Barrio de la Magdalena, a 1.5 km de la plaza. Hace canastas de picnic con tapa, moisés para bebé, cestos con forro de tela, tortilleros, alhajeros y canastas de regalo, en color natural o teñidas. Es uno de los talleres artesanales que lista Turismo municipal: conviene avisar por teléfono o por mensaje en su Facebook antes de ir.$v$,
  image_urls = ARRAY[
    $v$https://panel.tequismagico.com/uploads/lugares/artesanias-la-linea-taller.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/artesanias-la-linea-canastas-picnic.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/artesanias-la-linea-moises.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/artesanias-la-linea-letrero.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/artesanias-la-linea-canasta.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/artesanias-la-linea-moises-2.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/artesanias-la-linea-canastas.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/artesanias-la-linea-canastas-2.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/artesanias-la-linea-tortilleros.jpg$v$]::text[],
  thumbnail_url = $v$https://panel.tequismagico.com/uploads/lugares/artesanias-la-linea-taller.jpg$v$,
  content_verified = false,
  updated_at = NOW()
WHERE id = '1ab0773a-9bb3-5154-8c62-ee31c3e2b150'; -- Artesanías La Línea
COMMIT;
