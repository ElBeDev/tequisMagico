-- APLICADA el 2026-11-19 en la base del VPS, con respaldo previo en /root/respaldos/places-20261119-lote4.sql.
-- Rancho Los Venados: fotos de su web propia (19 nov 2026). Los datos ya estaban revisados el 16 nov.
-- Web rancholosvenados.com ("Rancho Los Venados — Reserva Natural en Querétaro"): cabañas de piedra con vista a la Peña
--   de Bernal, chimenea de gas y terraza privada, spa, decoración estilo safari, comida tipo bufete incluida; safari
--   fotográfico (bisontes, cebras, oryx), cabalgatas. Ya tenía content_verified = true.
-- Fotos de su web: cabañas, terraza, recámaras, salón con chimenea, comedor, estancia, sala de juegos y jardines. No se
--   usa la de cebras al atardecer (parece de banco) ni las de paisaje genérico.
-- Revisión de todos los hoteles (docs/datos/hoteles-revision-2026-11.md).
BEGIN;
UPDATE places SET
  image_urls = ARRAY[
    $v$https://panel.tequismagico.com/uploads/lugares/rancho-los-venados-cabanas.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/rancho-los-venados-terraza.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/rancho-los-venados-recamara.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/rancho-los-venados-salon.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/rancho-los-venados-comedor.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/rancho-los-venados-jardin.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/rancho-los-venados-cabanas-2.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/rancho-los-venados-recamara-2.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/rancho-los-venados-estancia.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/rancho-los-venados-juegos.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/rancho-los-venados-jardin-2.jpg$v$]::text[],
  thumbnail_url = $v$https://panel.tequismagico.com/uploads/lugares/rancho-los-venados-cabanas.jpg$v$,
  content_verified = true,
  updated_at = NOW()
WHERE id = 'acc203d5-46bd-5928-8a1c-bb0977c5496c'; -- Rancho Los Venados
COMMIT;
