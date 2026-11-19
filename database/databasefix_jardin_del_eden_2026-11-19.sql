-- APLICADA el 2026-11-19 en la base del VPS, con respaldo previo en /root/respaldos/places-20261119-lote2.sql.
-- Hotel Jardín del Edén: datos y fotos de su Facebook oficial (19 nov 2026). Revisión de todos los hoteles
-- (docs/datos/hoteles-revision-2026-11.md).
-- Web: jardindeledentx.com no resuelve (su Facebook la sigue enlazando).
-- Facebook facebook.com/profile.php?id=61550617333096 ("Hotel Jardín del Edén", 64 seguidores; "Plan de Ayala 72 Col.
--   Adolfo López Mateos" y 414 114 8318, iguales a la base; hoteljardindeledentequis@gmail.com; WhatsApp; "Lugar
--   familiar y de amigos que brinda calidez, confort, amabilidad"). Se presenta como "Hotel y Restaurante". Carteles:
--   "Habitaciones confortables, Estacionamiento, Alberca / Jacuzzi, Restaurante" (fbid 122167125458020577); habitación
--   de lujo para parejas con servicio de té y café, closet, TV con cable y balcón (122214498638020577, 31 oct 2024);
--   tipos estándar, junior plus, premium plus y suite. Activo: publicó el 22 oct 2026 -> content_verified = true.
-- Fotos de su Facebook: fachada, alberca con jacuzzi, patio con fuente y escaleras, tres habitaciones (9 mar 2024:
--   122167125788020577, 122167125716020577, 122167125524020577, 122167126124020577, 122167126046020577,
--   122167125992020577) y habitación, restaurante y comedor (15 oct 2024: 122212156424020577, 122212156334020577,
--   122212156292020577).
BEGIN;
UPDATE places SET
  email = 'hoteljardindeledentequis@gmail.com',
  whatsapp_number = '414-114-8318',
  facebook_url = 'https://www.facebook.com/profile.php?id=61550617333096',
  short_description = $v$Hotel y restaurante con alberca y jacuzzi en la colonia Adolfo López Mateos$v$,
  full_description = $v$Hotel y restaurante en Plan de Ayala 72, en la colonia Adolfo López Mateos, a 1.4 km de la Plaza Miguel Hidalgo, que se presenta como un lugar familiar y para ir con amigos. Las habitaciones (estándar, junior, premium y suite) rodean un patio interior con fuente y escaleras de herrería; hay una habitación para parejas con balcón y servicio de té y café. Tiene alberca con jacuzzi, estacionamiento y un restaurante que sirve desayunos.$v$,
  amenities = ARRAY[$v$Alberca$v$, $v$Jacuzzi$v$, $v$Restaurante$v$, $v$Estacionamiento$v$]::text[],
  tags = ARRAY[$v$Familiar$v$]::text[],
  image_urls = ARRAY[
    $v$https://panel.tequismagico.com/uploads/lugares/jardin-del-eden-fachada.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/jardin-del-eden-alberca.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/jardin-del-eden-patio.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/jardin-del-eden-habitacion.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/jardin-del-eden-restaurante.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/jardin-del-eden-habitacion-2.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/jardin-del-eden-habitacion-3.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/jardin-del-eden-comedor.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/jardin-del-eden-habitacion-4.jpg$v$]::text[],
  thumbnail_url = $v$https://panel.tequismagico.com/uploads/lugares/jardin-del-eden-fachada.jpg$v$,
  content_verified = true,
  updated_at = NOW()
WHERE id = 'eedad335-01c3-52e3-a74d-a333ac42817f'; -- Hotel Jardín del Edén
COMMIT;
