-- APLICADA el 2026-11-18 en la base del VPS, con respaldo previo en /root/respaldos/places-20261118-crucitas.sql.
-- Gorditas Las Crucitas: datos y fotos de su cuenta oficial (18 nov 2026).
-- Cuenta: Facebook facebook.com/gorditaslascrucitas ("Gorditas Las Crucitas", 748, 22 opiniones al 100 %; "Las mejores
--   gorditas del país"; "Restaurante mexicano · $$"; "Avenida Juarez # 96 centro" y 414 105 3325, iguales a la base,
--   tequis.travel, PDF 2025 y DENUE).
-- Horario: aviso del 10 jul 2025, "A partir del 21 de julio nuevo horario: abierto viernes a lunes de 9:00 a 2:30;
--   cerrado martes, miércoles y jueves"; publicación del 24 sep 2025, "De jueves a lunes en servicio". Se usa jueves a
--   lunes de 9:00 a 14:30 (la hora sale del aviso de julio).
-- Actividad: la última publicación es del 24 sep 2025. Sin señal de 2025 en adelante: se queda con content_verified =
--   false. Pendiente: confirmar que siga abierto.
-- Menú (pizarrón, 17 abr 2022, "por si quieres ordenar vía WhatsApp o por llamada y retirar en el lugar"): gorditas de
--   migajas, queso, nopales, picadillo, rajas con crema, tinga, papas con longaniza, pollo con papas, huevo con chile,
--   champiñones, chicharrón en salsa, longaniza con queso, frijol con queso, huitlacoche y flor de calabaza; café, jugos y
--   brownie. Pago con transferencia o efectivo (aviso de 2025).
-- Fotos de su Facebook: gordita (foto de portada, fbid 497760518596059, 30 abr 2022), gorditas en el comal
--   (365078211864291, 23 oct 2021), patio (567793850270806, 9 abr 2018) y comedor (561584934225031, 26 mar 2018).
BEGIN;
UPDATE places SET
  facebook_url = 'https://www.facebook.com/gorditaslascrucitas',
  short_description = $v$Gorditas de comal con quince guisos, sobre Juárez Poniente$v$,
  full_description = $v$Gorditas y comida típica queretana en la Av. Juárez Poniente 96, a unos 600 metros de la Plaza Miguel Hidalgo, con comedor y un patio con mesas de madera. Las gorditas se hacen en el comal y se rellenan de quince guisos, como migajas, picadillo, rajas con crema, tinga, chicharrón en salsa, huitlacoche o flor de calabaza; también hay café, jugos y brownie. Se puede pedir por teléfono para recoger. Abre de jueves a lunes en la mañana.$v$,
  schedule_json = $v${"lunes": "9:00–14:30", "martes": "cerrado", "miércoles": "cerrado", "jueves": "9:00–14:30", "viernes": "9:00–14:30", "sábado": "9:00–14:30", "domingo": "9:00–14:30"}$v$::jsonb,
  price_range = 'moderate',
  amenities = ARRAY[$v$Desayunos$v$, $v$Para llevar$v$]::text[],
  tags = ARRAY[$v$Mexicana$v$, $v$Familiar$v$]::text[],
  image_urls = ARRAY[
    $v$https://panel.tequismagico.com/uploads/lugares/gorditas-las-crucitas-gordita.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/gorditas-las-crucitas-comal.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/gorditas-las-crucitas-patio.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/gorditas-las-crucitas-comedor.jpg$v$]::text[],
  thumbnail_url = $v$https://panel.tequismagico.com/uploads/lugares/gorditas-las-crucitas-gordita.jpg$v$,
  content_verified = false,
  updated_at = NOW()
WHERE id = 'f7411445-4450-5f35-acd8-98e2e5cd9e79'; -- Gorditas Las Crucitas
COMMIT;
