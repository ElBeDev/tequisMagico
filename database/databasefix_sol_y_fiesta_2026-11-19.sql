-- APLICADA el 2026-11-19 en la base del VPS, con respaldo previo en /root/respaldos/places-20261119-lote4.sql.
-- Hotel Sol y Fiesta: datos y fotos de su web actual (19 nov 2026).
-- Web actual solyfiestavillas.com (WordPress, 2024; "Hotel Sol y Fiesta – Hotel Boutique en Tequisquiapan"; Tel. 414
--   273 1505): villas rústicas "en el corazón del pueblo mágico", alberca climatizada, áreas verdes, WiFi gratuito,
--   restaurante, servicio a la habitación, eventos (bodas, aniversarios, reuniones de empresa) y actividades. Trae
--   restos de plantilla (un "Vineyard Harvest… Napa Valley" de $160) y algunas imágenes de banco (Unsplash, paisajes):
--   no se usan. La web anterior, hotelsolyfiesta.com.mx (© 2016, 414 273 1504, el de la base), daba 23 habitaciones,
--   temazcal, vapor y masajes, y su correo ya era @solyfiestavillas.com.
-- Facebook: perfil "Hotel Sol y Fiesta Villas" (facebook.com/profile.php?id=61581007702096, 7 seguidores) enlaza
--   solyfiestavillas.com y el Instagram sol.y.fiesta.villas; publicó el 20 ago 2026 -> content_verified = true.
-- Fotos de su web (subidas en 2024): alberca, villas, jardín, restaurante, habitaciones, estancia y recepción.
-- Revisión de todos los hoteles (docs/datos/hoteles-revision-2026-11.md).
BEGIN;
UPDATE places SET
  website = 'https://solyfiestavillas.com',
  phone_number = '414-273-1505',
  instagram_url = 'https://www.instagram.com/sol.y.fiesta.villas/',
  facebook_url = 'https://www.facebook.com/profile.php?id=61581007702096',
  short_description = $v$Hotel boutique de villas rústicas de ladrillo, con alberca climatizada y restaurante$v$,
  full_description = $v$Hotel boutique de villas rústicas de ladrillo y piedra en Av. Heroico Colegio Militar 4, a unos cinco minutos caminando del centro. Las villas, de uno y dos pisos, rodean un jardín con árboles grandes y una alberca climatizada con camastros y sombrillas; las habitaciones tienen techos de vigas y algunas estancia. Tiene restaurante con servicio a la habitación, WiFi y espacios para bodas, aniversarios y reuniones de empresa.$v$,
  amenities = ARRAY[$v$Alberca climatizada$v$, $v$Restaurante$v$, $v$WiFi$v$, $v$Bodas y eventos$v$]::text[],
  image_urls = ARRAY[
    $v$https://panel.tequismagico.com/uploads/lugares/sol-y-fiesta-alberca.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/sol-y-fiesta-villas.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/sol-y-fiesta-villas-2.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/sol-y-fiesta-alberca-jardin.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/sol-y-fiesta-alberca-2.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/sol-y-fiesta-restaurante.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/sol-y-fiesta-habitacion.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/sol-y-fiesta-habitacion-2.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/sol-y-fiesta-estancia.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/sol-y-fiesta-recepcion.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/sol-y-fiesta-villa.jpg$v$]::text[],
  thumbnail_url = $v$https://panel.tequismagico.com/uploads/lugares/sol-y-fiesta-alberca.jpg$v$,
  content_verified = true,
  updated_at = NOW()
WHERE id = 'fbfe15e1-7c2e-5d2b-a5b0-0b17c476c36b'; -- Hotel Sol y Fiesta
COMMIT;
