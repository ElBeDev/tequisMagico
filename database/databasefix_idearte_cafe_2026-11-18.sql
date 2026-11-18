-- APLICADA el 2026-11-18 en la base del VPS, con respaldo previo en /root/respaldos/places-20261118-idearte.sql.
-- Idearte Café: datos y fotos de sus cuentas oficiales (18 nov 2026).
-- Cuentas: Facebook facebook.com/ideartecafe ("IdeArte Café Tx", 599; "Club social"; teléfono 56 2521 8569, el de la
--   base, Turismo y el DENUE; ideartecafe@gmail.com; dirección "Colegio Militar, Tequisquiapan"; WhatsApp 414 112 2560;
--   presentación: "Ofrecemos café orgánico con calidad de exportación adquirido directamente de organizaciones campe…",
--   cortada por Facebook) e Instagram @ideartecafe ("Idearte Café TX", 1,688; 339 publicaciones; "Cafetería de
--   especialidad, Expendio de café. Naturales, honey, lavados."; su Facebook enlaza a esta cuenta). Activas (16 nov 2026).
--   El enlace de Instagram a ideartecafe.mercadoshops.com.mx ya no existe (no resuelve).
-- Dirección [CONFLICTO resuelto]: la base tenía Guillermo Prieto 18 bis (tequis.travel y la primera fila del DENUE,
--   id 11015869). El cartel de su "Experiencia Sensorial" (Instagram DfK_n2YOZyk y Facebook, 31 oct 2026) da
--   "Calle Francisco I. Madero #7A esquina con Heroico Colegio Militar" y reservas al 414 187 9360: es la segunda
--   dirección de tequis.travel ("contra esquina de Quesos Quiroz, Francisco I. Madero 7a") y la segunda fila del DENUE
--   ("Cafe Idearte", id 11183503, H. Colegio Militar 7, 414 187 9360, alta 2024-11). Pin: el de esa fila del DENUE,
--   que cae en Colegio Militar a 18 m de Madero (OpenStreetMap). Unos 430 m de la Plaza Miguel Hidalgo.
-- Lo que publican (ago-nov 2026): casa tostadora ("a bloques del Jardín de los Albañiles"), café en taza (caliente y
--   frío), en grano y molido; catas "Experiencia Sensorial" de procesos lavado y honey, con reservación (8 nov 2026,
--   $150); su café también se sirve en Nuestra Rompopería (carretera San Juan del Río-Xilitla km 23.9, rumbo a Bernal,
--   oct-nov 2026). Menú de bebidas frías en ese puesto (25 oct 2026): americano $50, capuchino $60, chai latte $75,
--   dirty chai $80, cold brew $60 -> moderate. No publican horario (solo "a las 8:00 am ya está listo", 23 ago 2026).
-- Foto de su Facebook: mesa con prensa francesa y el interior (fbid 1705004788300098, 23 ago 2026, "…ya está listo en
--   Café Idearte TX"). Pendientes (Chrome bloqueó la descarga): barra con relojes (1705004784966765, misma publicación) y
--   letrero (1777916231008953, 31 oct 2026, "Halloween ya llegó a IdeArte Café"). Las del 25 oct 2026 son del puesto en
--   la Rompopería: no se usan.
BEGIN;
UPDATE places SET
  address = $v$Francisco I. Madero 7A, esq. Heroico Colegio Militar$v$,
  latitude = 20.5260865,
  longitude = -99.8932572,
  whatsapp_number = '414-112-2560',
  instagram_url = 'https://www.instagram.com/ideartecafe/',
  facebook_url = 'https://www.facebook.com/ideartecafe',
  short_description = $v$Café de especialidad y casa tostadora en Madero y Colegio Militar$v$,
  full_description = $v$Cafetería de especialidad y casa tostadora en la calle Francisco I. Madero 7A, esquina con Heroico Colegio Militar, a unos 450 metros de la Plaza Miguel Hidalgo. Trabaja café orgánico que compra directamente a organizaciones de productores, en procesos natural, honey y lavado, y lo sirve caliente o frío o lo vende en grano y molido. Organiza catas guiadas de café con reservación. Su café también se sirve en Nuestra Rompopería, en la carretera rumbo a Bernal. Confirma horario antes de ir.$v$,
  price_range = 'moderate',
  tags = ARRAY[$v$Café$v$, $v$Centro$v$]::text[],
  image_urls = ARRAY[$v$https://panel.tequismagico.com/uploads/lugares/idearte-interior.jpg$v$]::text[],
  thumbnail_url = $v$https://panel.tequismagico.com/uploads/lugares/idearte-interior.jpg$v$,
  content_verified = true,
  updated_at = NOW()
WHERE id = '5e8db98d-5729-5621-ac04-7d865e959220'; -- Idearte Café
COMMIT;
