-- APLICADA el 2026-11-18 en la base del VPS, con respaldo previo en /root/respaldos/places-20261118-donrigo-matriz.sql.
-- Pizzas Don Rigo (el local principal, en Av. Juárez Poniente 102, junto a Gorditas Las Crucitas): datos y foto de su
-- página de Facebook (18 nov 2026). El dueño del sitio dice que este es el local que funciona; la sucursal de
-- Campesinos de América también existe (databasefix_pizzas_don_rigo_sucursal_2026-11-18.sql).
-- Cuenta: Facebook facebook.com/profile.php?id=100067213985278 ("Pizzas Don Rigo", 640, "Pizzería · $$"; "Juárez # 102,
--   Tequisquiapan"; 414 273 3464, igual a la base y al DENUE; servicios: terraza o mesas al aire libre y retiro en el
--   negocio). Última publicación: 27 sep 2025. Su horario de Facebook (lunes a jueves 14-21, viernes y sábado 14-22,
--   domingo 13-21) está "actualizado hace aproximadamente 5 años": no se usa. Otra página, "Pizzas DON RIGO" (1.2 mil,
--   sin publicar desde 2012), enlaza pizzasdonrigo.com.mx, que ya no responde.
-- Foto: su foto de perfil, el interior con el cuadro de pizzas de la casa sobre el mostrador (fbid 396204195963377, 1 sep
--   2022), recortada para dejar fuera a los clientes de espaldas.
-- Sin publicaciones en el último año: se queda con content_verified = false. Pendiente: confirmar horario.
BEGIN;
UPDATE places SET
  facebook_url = 'https://www.facebook.com/profile.php?id=100067213985278',
  short_description = $v$La pizzería tradicional del pueblo, sobre Juárez Poniente$v$,
  full_description = $v$La pizzería tradicional de Tequisquiapan, en la Av. Juárez Poniente 102, junto a Gorditas Las Crucitas, a unos 600 metros de la plaza. Sirve pizzas de la casa como la mexicana, la americana, la hawaiana y la de peperoni, que en su cuadro se ofrecen mitad y mitad, y tiene mesas al aire libre; también se pide por teléfono para recoger. Tiene una sucursal en la calle Campesinos de América, con servicio a domicilio.$v$,
  amenities = ARRAY[$v$Terraza$v$, $v$Para llevar$v$]::text[],
  tags = ARRAY[$v$Pizza$v$, $v$Centro$v$]::text[],
  image_urls = ARRAY[$v$https://panel.tequismagico.com/uploads/lugares/pizzas-don-rigo-interior.jpg$v$]::text[],
  thumbnail_url = $v$https://panel.tequismagico.com/uploads/lugares/pizzas-don-rigo-interior.jpg$v$,
  content_verified = false,
  updated_at = NOW()
WHERE id = '6ba8d481-2d1b-51dd-a86e-c3f04cb5191f'; -- Pizzas Don Rigo
COMMIT;
