-- APLICADA el 2026-11-18 en la base del VPS, con respaldo previo en /root/respaldos/places-20261118-lulas.sql.
-- Lula's Pizza, Pasta & Salad: datos, menú y fotos de sus cuentas oficiales (18 nov 2026).
-- Cuentas: Facebook facebook.com/lulaspizza ("Lula's PIZZA", 1 mil; "Restaurante"; "La ruta de la Pizza, pastas y
--   ensaladas"; "Arteaga #36, Tequisquiapan" y 414 102 1949, iguales a la base, tequis.travel y el DENUE; fundada el
--   12 ene 2017) e Instagram @lulaspizzatx ("Lulas Pizza", 127; 869 publicaciones; "Pizzas delgadas, Crujientes y sin
--   Orilla… Además: Pastas, Ensaladas, Hamburguesas."; "Arteaga #36"). Activas (publicación del 17 nov 2026).
-- El pin de Facebook cae en Fuentezuelas (error de la página): se queda el del DENUE, a 7 m del de tequis.travel.
-- Teléfono [CONFLICTO resuelto]: 414 102 1949 (Facebook, tequis.travel, DENUE y sus carteles) frente a 414 273 6045
--   (PDF 2025; aparece también en un cartel navideño de dic 2025): se queda el primero. Es también su WhatsApp de
--   pedidos ("haz tu pedido al WhatsApp 414 102 1949", 25 oct 2026; "¡Ven o pide a domicilio!").
-- Horario: "Martes a Domingo de 1 a 9 pm" en sus carteles de oct-nov 2026; Facebook no lo da completo.
-- Menú ("Menu 2026", Facebook, 6 jul 2026): 15 pizzas en tamaño mediano y grande ($214/$267 las sencillas, hasta
--   $358/$412 jamón serrano y camarón), ensaladas $124-169, pastas $67-247, combos de hamburguesa $153-202, alitas $125,
--   boneless $192, fajitas y milanesa $196, empanada $87 -> moderate.
-- Fotos: casi todo lo que publican desde 2025 son carteles con imágenes generadas o de banco: no se usan. Fotos reales:
--   fachada del local (portada de su evento del 4 dic 2019, facebook.com/events/453314068709391; se ven comensales al
--   fondo) y dos pizzas del álbum "Pizza" (fbid 386512555406806 y 386512532073475, 4 jun 2018).
BEGIN;
UPDATE places SET
  whatsapp_number = '414-102-1949',
  instagram_url = 'https://www.instagram.com/lulaspizzatx/',
  facebook_url = 'https://www.facebook.com/lulaspizza',
  short_description = $v$Pizzas delgadas y sin orilla, pastas y ensaladas en La Magdalena$v$,
  full_description = $v$Pizzería en la calle General Arteaga 36, en el Barrio de la Magdalena, a poco más de un kilómetro de la Plaza Miguel Hidalgo, abierta desde 2017. Hace pizzas delgadas y crujientes, sin orilla, en tamaño mediano o grande, con quince especialidades, de la margarita a la de pastor, arrachera, jamón serrano con arándanos o camarón. También sirve pastas, ensaladas, hamburguesas, alitas, boneless, fajitas, milanesa y empanadas, y toma pedidos a domicilio por WhatsApp. Abre de martes a domingo por la tarde.$v$,
  schedule_json = $v${"lunes": "cerrado", "martes": "13:00–21:00", "miércoles": "13:00–21:00", "jueves": "13:00–21:00", "viernes": "13:00–21:00", "sábado": "13:00–21:00", "domingo": "13:00–21:00"}$v$::jsonb,
  price_range = 'moderate',
  amenities = ARRAY[$v$Delivery$v$]::text[],
  tags = ARRAY[$v$Pizza$v$, $v$Hamburguesas$v$]::text[],
  image_urls = ARRAY[
    $v$https://panel.tequismagico.com/uploads/lugares/lulas-pizza-fachada.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/lulas-pizza-pizza.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/lulas-pizza-fresas.jpg$v$]::text[],
  thumbnail_url = $v$https://panel.tequismagico.com/uploads/lugares/lulas-pizza-fachada.jpg$v$,
  content_verified = true,
  updated_at = NOW()
WHERE id = '7cc36f3b-e137-54f4-885b-670be2c9749d'; -- Lula's Pizza, Pasta & Salad
COMMIT;
