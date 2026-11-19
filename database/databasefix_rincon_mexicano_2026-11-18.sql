-- APLICADA el 2026-11-18 en la base del VPS, con respaldo previo en /root/respaldos/places-20261118-rincon.sql.
-- Rincón Mexicano: datos de su web y fotos de su Instagram oficial (18 nov 2026).
-- Web propia: rinconmexicano.com.mx (WordPress): "desde hace más de 30 años", menú por secciones sin precios (para
--   empezar, entradas, ensaladas, sopas, antojitos, platos fuertes, carnes como tampiqueña, rib eye o arrachera, aves,
--   mar, pastas, niños, postres, bebidas y café), "Contáctanos para reservaciones", WhatsApp. Sin fotos (solo el logo).
-- Facebook facebook.com/RinconMexicanoTx ("Somos el Restaurante mexicano con mayor tradición en Tequisquiapan", 92 % de
--   304 opiniones, "$$"; "Portal Independencia 5, Local B-Planta Alta, Centro (escaleras a un costado de BANCOMER)";
--   414 273 4678 y contacto@rinconmexicano.com.mx, iguales a la base; WhatsApp +52 1 414 187 6414; terraza o mesas al
--   aire libre y retiro en el negocio; publicación del 19 sep 2026) e Instagram @rinconmexicanotx (misma dirección y
--   teléfono; historias destacadas "TERRAZA BAR", "Menú", "Horario"; publicación del 19 sep 2026).
-- Horario: el mismo en Facebook (actualizado hace unos 4 años) y en la historia "Horario" de Instagram: domingo a jueves
--   12:00-21:00, viernes 12:00-22:00, sábado 12:00-23:00.
-- Se quita "Pet Friendly" (solo venía de México Desconocido).
-- Fotos de su Instagram: salón con arcos, fresas con crema y parrillada (carrusel con CANIRAC Querétaro, p/DX7Yf9Flr8P,
--   imágenes 1, 6 y 3, 4 may 2026), terraza bar con papel picado (portada del reel DdffK8ZNLwp, 19 sep 2026), vista desde
--   la terraza al portal (p/Dcb9yAuPlCh, 24 ago 2026) y molcajete en la terraza (p/CyED23TuSCf, 6 oct 2023, recortada
--   para quitar su logo). La bebida de fresa y piña (p/DV2L47aDek1) está marcada "Contenido generado con IA": no se usa.
BEGIN;
UPDATE places SET
  address = $v$Portal Independencia 5, local B, planta alta, Centro (escaleras junto a BBVA)$v$,
  whatsapp_number = '414-187-6414',
  short_description = $v$Cocina mexicana y fresas con crema, con terraza sobre el portal junto a la plaza$v$,
  full_description = $v$Restaurante-bar de cocina mexicana con más de 30 años en el centro de Tequis, en la planta alta del Portal Independencia 5, junto a la plaza; se sube por las escaleras a un costado del banco. Tiene salón con arcos y una terraza bar con papel picado y vista al portal. La carta va de antojitos, sopas y ensaladas a carnes como tampiqueña, rib eye o arrachera, aves, pescados, pastas, parrilladas y molcajete, con menú para niños; su postre más conocido son las fresas con crema. Toma reservaciones y pedidos por WhatsApp.$v$,
  schedule_json = $v${"lunes": "12:00–21:00", "martes": "12:00–21:00", "miércoles": "12:00–21:00", "jueves": "12:00–21:00", "viernes": "12:00–22:00", "sábado": "12:00–23:00", "domingo": "12:00–21:00"}$v$::jsonb,
  amenities = ARRAY[$v$Terraza$v$, $v$Bar$v$, $v$Reservaciones$v$, $v$Para llevar$v$]::text[],
  tags = ARRAY[$v$Mexicana$v$, $v$Postres$v$, $v$Familiar$v$, $v$Centro$v$]::text[],
  image_urls = ARRAY[
    $v$https://panel.tequismagico.com/uploads/lugares/rincon-mexicano-salon.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/rincon-mexicano-terraza.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/rincon-mexicano-fresas.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/rincon-mexicano-parrillada.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/rincon-mexicano-vista.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/rincon-mexicano-molcajete.jpg$v$]::text[],
  thumbnail_url = $v$https://panel.tequismagico.com/uploads/lugares/rincon-mexicano-salon.jpg$v$,
  content_verified = true,
  updated_at = NOW()
WHERE id = '5039f5f3-5040-549f-834e-9293413bbf6d'; -- Rincón Mexicano
COMMIT;
