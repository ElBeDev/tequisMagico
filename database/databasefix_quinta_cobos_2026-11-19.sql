-- APLICADA el 2026-11-19 en la base del VPS, con respaldo previo en /root/respaldos/places-20261119-lote5.sql.
-- Quinta Cobos TX: datos y fotos de su Facebook oficial (19 nov 2026).
-- Sin web. Facebook facebook.com/QuintaCobosTX ("Quinta Cobos", "Alojamiento/hotel", 133; "Una Quinta que te hará
--   sentir como en casa. Totalmente privada para disfrutar en familia o con amigos"; 414 101 1930, igual a la base;
--   WhatsApp). Carteles: "Casa de fin de semana: 5 baños, 5 recámaras, cocina equipada, estacionamiento; informes al
--   414-101-1930 / 414-1006775" (fbid 523664690189640, ago 2024) y "salas y comedores, chimenea y mesa de billar"
--   (316870660869045). Última publicación: nov 2021; fotos hasta ago 2024 -> content_verified = false. La calle de la
--   base (Mariano Matamoros 10) no aparece en sus cuentas.
-- Fotos de su Facebook (2022-2024): alberca, terraza con asador, portal, chimenea, jardín con juegos, entrada y tres
--   recámaras.
-- Revisión de todos los hoteles (docs/datos/hoteles-revision-2026-11.md).
BEGIN;
UPDATE places SET
  whatsapp_number = '414-101-1930',
  facebook_url = 'https://www.facebook.com/QuintaCobosTX',
  subcategory = $v$Cabañas$v$,
  short_description = $v$Casa de fin de semana privada con alberca, chimenea y cinco recámaras$v$,
  full_description = $v$Quinta que se renta completa, de forma privada, para familias o grupos de amigos. Tiene cinco recámaras y cinco baños, salas y comedores, cocina equipada, chimenea, mesa de billar y estacionamiento, y afuera una alberca con terraza, asador, portal y jardín con juegos infantiles. Su Facebook casi no publica: confirma disponibilidad y la dirección exacta por teléfono o WhatsApp.$v$,
  amenities = ARRAY[$v$Alberca$v$, $v$Estacionamiento$v$]::text[],
  tags = ARRAY[$v$Familiar$v$]::text[],
  image_urls = ARRAY[
    $v$https://panel.tequismagico.com/uploads/lugares/quinta-cobos-alberca.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/quinta-cobos-terraza.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/quinta-cobos-portal.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/quinta-cobos-chimenea.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/quinta-cobos-recamara.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/quinta-cobos-jardin.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/quinta-cobos-entrada.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/quinta-cobos-recamara-2.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/quinta-cobos-recamara-3.jpg$v$]::text[],
  thumbnail_url = $v$https://panel.tequismagico.com/uploads/lugares/quinta-cobos-alberca.jpg$v$,
  content_verified = false,
  updated_at = NOW()
WHERE id = '8d6de3f5-bb4f-554f-ad09-01e1a4946123'; -- Quinta Cobos TX
COMMIT;
